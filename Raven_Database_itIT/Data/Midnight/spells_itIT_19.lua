local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Tempesta Silenziante"] = {
1228161,
1228166,
1228168,
1228188,
},
["Soffio Dimensionale"] = {
1228163,
1228164,
1228196,
1228197,
1236872,
1236874,
1237068,
},
["Scossa Cosmica"] = {
1228167,
},
["Parassita Brulicante"] = {
1228172,
},
["[DNT] Dummy Aura - Brew Obtained"] = {
1228175,
1240301,
},
["Campana Antica dei Rintocchi Perpetui"] = {
1228177,
1228183,
},
["Vuoto Vorace"] = {
1228179,
1228181,
1228182,
1228184,
1228194,
1258585,
1258586,
1267104,
1267105,
1267111,
},
["Servizio Bevanda"] = {
1228185,
1240300,
},
["Campana Maledetta dei Rintocchi Infiniti"] = {
1228199,
1228200,
},
["Torba Viola"] = {
1228204,
},
["Iniezione Velenosa"] = {
1228205,
},
["Gravità Collettiva"] = {
1228207,
1247217,
1247218,
},
["Mietitura Astrale"] = {
1228209,
1228210,
1228212,
1228213,
1228214,
1229049,
1229051,
1229177,
1229346,
1229347,
1229348,
1231015,
1231390,
1233979,
1233997,
1244998,
},
["Manifestazione Arcana"] = {
1228211,
1229160,
},
["Marchio Astrale"] = {
1228219,
},
["IT Test"] = {
1228221,
},
["NG Test"] = {
1228222,
},
["[DNT] Wrapper Viewed"] = {
1228227,
},
["Apertura Forziere Etereo"] = {
1228235,
},
["[DNT] Hidden: Winds of Mysterious Fortune - Rep"] = {
1228236,
},
["[DNT] Hidden: Winds of Mysterious Fortune - XP"] = {
1228239,
},
["Ping Guardian - Mel [DNT]"] = {
1228240,
},
["Ping Guardian - Arator [DNT]"] = {
1228241,
},
["Construct Name Override [DNT]"] = {
1228244,
},
["Collector Energy Progress 02"] = {
1228247,
},
["Collector Energy Progress 03"] = {
1228254,
},
["[DNT] Fishing Channel"] = {
1228261,
1303846,
},
["Fame del Re"] = {
1228265,
1228280,
1228293,
1228317,
1231101,
1231142,
1231150,
},
["[DNT] Update Preferences"] = {
1228272,
1228377,
1228378,
1241615,
1241616,
1241617,
1241618,
1241619,
1241620,
1241621,
1241622,
1241623,
1241634,
1241635,
1241636,
1241637,
1241638,
1241639,
},
["Posizionamento Frammento"] = {
1228273,
},
["Pietra di Transito"] = {
1228297,
},
["Set: Completo del Foriero dello Spirito"] = {
1228299,
},
["Pesceplosione"] = {
1228301,
},
["Nascosto in Piena Vista"] = {
1228305,
},
["Risintonizzazione"] = {
1228306,
},
["Richiamo dell'Aquila Gigante"] = {
1228313,
},
["Faglia Tettonica"] = {
1228314,
1228316,
1228318,
1228319,
},
["Set: Completo del Foriero dell'Anima"] = {
1228320,
},
["Void Cosmetic - Stage 1"] = {
1228322,
},
["Set: Completo della Runa dello Spirito"] = {
1228323,
},
["Event send if Condition Met [DNT]"] = {
1228324,
1229389,
1230280,
1230585,
1245764,
1247418,
1270435,
1270678,
1270699,
},
["Set: Completo della Runa dell'Anima"] = {
1228326,
},
["Scenario del Tramonto"] = {
1228329,
},
["Arsenale: Collezione Toccata dallo Spirito"] = {
1228332,
},
["Divinazione Liquida"] = {
1228333,
1229230,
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
["Follia del Vuoto"] = {
1228345,
},
["Assalto Inafferrabile"] = {
1228347,
1228348,
1228354,
},
["11.1 Character Cleanup Action  - Brann Bronzebeard Season 1 -> Season 2 Faction Standing Rollover"] = {
1228350,
},
["Assalti Inafferrabili"] = {
1228351,
},
["Indicatore della Caccia alla Preda"] = {
1228352,
1228508,
1228524,
1230208,
1230212,
1230256,
1230257,
1231136,
1231641,
1231676,
},
["Conversation: Accept [DNT]"] = {
1228353,
1270543,
},
["Pugno d'Elementio"] = {
1228356,
1228357,
1228358,
},
["[DNT] [AUTOGEN] Add Decor 837 To Storage"] = {
1228359,
},
["[DNT] [AUTOGEN] Add Decor 838 To Storage"] = {
1228360,
},
["[DNT] [AUTOGEN] Add Decor 839 To Storage"] = {
1228361,
},
["[DNT] [AUTOGEN] Add Decor 840 To Storage"] = {
1228362,
},
["Zaino di Ve'sto"] = {
1228383,
},
["Zaino di Om'sto"] = {
1228384,
},
["(WIP) Channel: Ogre, Cosmic Void Hands [DNT]"] = {
1228432,
},
["Marchio del Potere"] = {
1228450,
1228454,
},
["Vulnerabilità alla Risonanza"] = {
1228458,
},
["Indicatore della Preda"] = {
1228461,
1231638,
},
["Void Cosmetic - Stage 2"] = {
1228464,
},
["Void Cosmetic - Stage 3"] = {
1228469,
},
["Equipaggiamento Lame"] = {
1228474,
},
["PvP - Racial + PvP Trinket Shared Trigger (Healers)"] = {
1228476,
},
["Apertura Portale del Vuoto"] = {
1228477,
1251202,
1280018,
},
["[DNT] Maintain Invis Vehicle Summon"] = {
1228481,
},
["[DNT] Invis Vehicle Summon"] = {
1228482,
1229688,
},
["[DNT] Ride Vehicle - Current Target"] = {
1228485,
},
["Teletrasporto Ovest"] = {
1228488,
},
["[DNT] Wagon Bot Aura (Founder's Point)"] = {
1228491,
},
["[DNT] Terminas Grab Visual"] = {
1228494,
1234910,
},
["Evocazione: Scrocchietta"] = {
1228496,
},
["Localizzazione Preda"] = {
1228498,
1228499,
1289356,
},
["Colpo della Tempesta Titanico"] = {
1228504,
1228507,
1228511,
1228512,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["[DNT] Material Collection - Small"] = {
1228515,
},
["Ombre Sottomesse"] = {
1228516,
},
["Protettore della Fenditura"] = {
1228518,
},
["[DNT] Material Collection - Medium"] = {
1228519,
},
["[DNT] Material Collection - Large"] = {
1228520,
},
["[DNT] Material Collection - Tiny"] = {
1228521,
},
["[DNT] Machine visual"] = {
1228523,
},
["[DNT] Play Scene - Adarus kicked through Portal"] = {
1228527,
},
["Teletrasporto Est"] = {
1228530,
},
["Ping Adarus - Calciato!"] = {
1228731,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Bonus (on player)"] = {
1228797,
},
["Lince Sfregiata dal Vuoto"] = {
1228865,
},
["Rotolo di Lino Brillante"] = {
1228939,
},
["Rotolo di Lino Brillante Infuso"] = {
1228940,
},
["Benda di Lino Brillante"] = {
1228941,
},
["Corona del Martire"] = {
1228942,
},
["Guanti del Martire"] = {
1228943,
},
["Fusciacca del Martire"] = {
1228944,
},
["Manette del Martire"] = {
1228945,
},
["Veste del Martire"] = {
1228946,
},
["Gambiere del Martire"] = {
1228947,
},
["Pianelle del Martire"] = {
1228948,
},
["Coprispalle del Martire"] = {
1228949,
},
["Manto di Seta del Proselito"] = {
1228950,
},
["Elmo di Corte"] = {
1228951,
},
["Guanti di Corte"] = {
1228952,
},
["Cintura di Corte"] = {
1228953,
},
["Polsiere di Corte"] = {
1228954,
},
["Vesti di Corte"] = {
1228955,
},
["Pantaloni di Corte"] = {
1228956,
},
["Pianelle di Corte"] = {
1228957,
},
["Mantello di Corte"] = {
1228958,
},
["Spallacci di Corte"] = {
1228959,
},
["Imbottitura di Seta del Fuoco Solare"] = {
1228960,
1230364,
1241711,
1286623,
},
["Imbottitura di Tramarcana"] = {
1228961,
1229511,
1230205,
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
["Grembiule da Alchimista di Lino Brillante"] = {
1228968,
},
["Cappello da Cuoco di Lino Brillante dello Chef"] = {
1228969,
},
["Cappello da Incantatore di Lino Brillante"] = {
1228970,
},
["Cappello da Pesca di Lino Brillante"] = {
1228971,
},
["Cappello da Erbalista di Lino Brillante"] = {
1228972,
},
["Tonaca da Sarto di Lino Brillante"] = {
1228973,
},
["Ornamento Magico di Seta del Fuoco Solare"] = {
1228974,
1229437,
1229442,
},
["Ornamento Magico di Tramarcana"] = {
1228975,
1229450,
1229452,
1229453,
1229454,
},
["Ornamento Magico di Lino Brillante"] = {
1228976,
1229456,
1229457,
},
["Zaino di Lino Brillante Infuso"] = {
1228977,
},
["Borsa dei Reagenti di Lino Brillante"] = {
1228978,
},
["Zaino dei Reagenti di Tramarcana"] = {
1228979,
},
["Zaino di Seta del Fuoco Solare"] = {
1228980,
},
["Bracciali del Fuoco Solare"] = {
1228981,
},
["Mantello del Fuoco Solare"] = {
1228982,
},
["Stivaletti del Fuoco Solare"] = {
1228983,
},
["Mantello di Tramarcana"] = {
1228985,
},
["Stivaletti di Tramarcana"] = {
1228986,
},
["Fascia del Fuoco Solare"] = {
1228987,
1241503,
1241522,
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
["[DNT] Material Creation - Medium"] = {
1229014,
1229015,
1229024,
1229026,
1251528,
1258045,
1258054,
1258242,
1258243,
},
["Spezzaguardia"] = {
1229017,
1229018,
1229019,
1229020,
1229021,
},
["[DNT] Material Creation - Large"] = {
1229028,
1229029,
1229030,
1229031,
1258046,
1258055,
1258244,
1258245,
},
["Splat!"] = {
1229032,
},
["Holy Fire Funeral Rites [DNT]"] = {
1229034,
},
["Visible Credit [DNT]"] = {
1229035,
},
["[DNT] Kill Credit: Garrison Mission"] = {
1229042,
},
["[DNT] Distance Tracker (Periodic)/Detector Quest"] = {
1229046,
},
["[DNT] [AUTOGEN] Add Decor 848 To Storage"] = {
1229048,
},
["Guardia Attivata"] = {
1229055,
1229244,
1231892,
},
["[DNT] [AUTOGEN] Add Decor 854 To Storage"] = {
1229056,
},
["[DNT] [AUTOGEN] Add Decor 855 To Storage"] = {
1229057,
},
["[DNT] [AUTOGEN] Add Decor 856 To Storage"] = {
1229058,
},
["[DNT] [AUTOGEN] Add Decor 857 To Storage"] = {
1229059,
},
["[DNT] [AUTOGEN] Add Decor 858 To Storage"] = {
1229060,
},
["[DNT] [AUTOGEN] Add Decor 859 To Storage"] = {
1229061,
},
["[DNT] [AUTOGEN] Add Decor 860 To Storage"] = {
1229062,
},
["[DNT] [AUTOGEN] Add Decor 861 To Storage"] = {
1229063,
},
["[DNT] [AUTOGEN] Add Decor 862 To Storage"] = {
1229064,
},
["[DNT] [AUTOGEN] Add Decor 863 To Storage"] = {
1229065,
},
["[DNT] [AUTOGEN] Add Decor 864 To Storage"] = {
1229066,
},
["Raccolta Tappeto Rotondo dei Reietti"] = {
1229067,
},
["[DNT] Tracker Ping"] = {
1229072,
},
["[DNT] Ping From Player - 30yd"] = {
1229082,
},
["[DNT] In My Neighborhood (Maintain Aura)"] = {
1229083,
},
["[DNT] [AUTOGEN] Add Decor 866 To Storage"] = {
1229117,
},
["[DNT] Scrying Vehicle Flight Aura"] = {
1229168,
},
["Offerta Pugnale Rituale"] = {
1229174,
},
["[DNT] Scoreboard - End - UIToast"] = {
1229176,
1253233,
1273114,
1273115,
1273116,
1280008,
1280009,
1280010,
1283455,
1283462,
1283464,
1283466,
},
["Teletrasporto Effettutato"] = {
1229178,
},
["[DNT] Void Teleport Out"] = {
1229179,
1250252,
},
["Trasformazione Teletrasporto"] = {
1229183,
},
["Convertitore d'Energia Eterea"] = {
1229185,
1229186,
1229187,
1229188,
1230900,
1230912,
1230935,
1233899,
1233940,
1233949,
},
["Occhiali Tinti di Mana"] = {
1229189,
1229190,
1229191,
1229192,
1232121,
1232205,
1232228,
1233377,
1233455,
1233456,
1233457,
1233458,
1233654,
1233655,
1233656,
},
["Dispositivo Interrogativo"] = {
1229193,
1229194,
1229195,
1229196,
1231109,
1233898,
1233938,
1233948,
},
["Cappello-boomerang"] = {
1229197,
1229198,
1229199,
1229200,
1233109,
1233111,
1233141,
1233146,
1233148,
1233155,
1233224,
1233270,
1233271,
1233273,
1233659,
1233660,
1233661,
},
["Matrice di Sovrapposizione Fatua"] = {
1229201,
1229202,
1229203,
1229204,
1231216,
1231218,
1231219,
1231263,
1234847,
1234848,
1234849,
},
["Sabbie di K'aresh"] = {
1229205,
1229206,
1229207,
1229208,
1230698,
1230706,
1230708,
1230709,
1230710,
1233693,
1233694,
1233695,
1242469,
},
["Cristallo di Decelerazione Temporale"] = {
1229209,
1229210,
1229211,
1229212,
1230309,
1230586,
1230588,
1233897,
1233937,
1233947,
},
["Egida Rovinata"] = {
1229213,
1229214,
1229215,
1229216,
1230148,
1230151,
1230166,
1233896,
1233936,
1233946,
},
["Cristallo d'Amplificazione Audio"] = {
1229217,
1229218,
1229219,
1229220,
1229461,
1233895,
1233935,
1233945,
},
["Condotto del Vento a Favore"] = {
1229221,
1229222,
1229223,
1229224,
1229261,
1233894,
1233933,
1233942,
1315490,
1315491,
1315493,
1315495,
},
["[DNT] Scrying Vehicle Departure Teleport"] = {
1229227,
1258273,
},
["Nuvola d'Inchiostro"] = {
1229229,
},
["Ping Leona - Q02 - Conversazione Accettazione Missione 2. Ping"] = {
1229231,
},
["Ping Leona - Q02 - Conversazione Accettazione Missione 1. Copertura Ritardo"] = {
1229232,
},
["Override [DNT]"] = {
1229234,
1231814,
1231818,
1231821,
1231824,
1232113,
1256891,
1257059,
1257061,
1270966,
1271686,
},
["Esaurimento Spezzaguardia"] = {
1229235,
1232114,
},
["[DNT] Ping - Close to Large Traveler"] = {
1229237,
},
["[DNT] Scoreboard - Points - Basic Nodes"] = {
1229238,
},
["[DNT] Ping - Closer to Large Traveler"] = {
1229239,
},
["[DNT] Scoreboard - Points - Large Materials"] = {
1229240,
},
["[DNT] Ping - Closest to Large Traveler"] = {
1229242,
},
["Già Sazio"] = {
1229243,
},
["Ping Leona - Q02 - Boss Area Conversation - Ping (SMART)"] = {
1229245,
},
["Rune Visual [DNT]"] = {
1229256,
},
["[DNT] RESET - Points, Player Scores"] = {
1229258,
},
["[DNT] Avoid The Road"] = {
1229260,
},
["Burrasca Eterica"] = {
1229262,
},
["[DNT] RESET - Points, Public Contribution Trackers"] = {
1229263,
1243538,
},
["Vilpipistrello Guardia del Sangue"] = {
1229264,
},
["Benedizione dell'Abbondanza"] = {
1229266,
1229501,
1229681,
1289575,
},
["[DNT] Apply large traveler triggers"] = {
1229267,
},
["Zefiro Eterico"] = {
1229270,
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
["[DNT] Arathi Armor"] = {
1229285,
},
["Vilpipistrello Dimenticato"] = {
1229286,
},
["Thief Appears [DNT]"] = {
1229287,
},
["Vilpipistrello Miserabile"] = {
1229288,
},
["Stopped [DNT]"] = {
1229290,
},
["[DNT] Brain Channel - Wave Anim - 3 sec"] = {
1229292,
},
["Stopping [DNT]"] = {
1229294,
},
["Lince Corriera"] = {
1229295,
},
["Ricompensa della Radiosità della Fiamma"] = {
1229302,
1229303,
1229304,
},
["[DNT]Ethereal Spawn anim"] = {
1229309,
},
["Rumbling Ground Visual"] = {
1229314,
},
["[DNT] Doomhammer Kills Lothar RTC"] = {
1229315,
},
["[DNT] Void Missile"] = {
1229362,
},
["A Caccia di Prede"] = {
1229363,
},
["Odore di Preda"] = {
1229364,
1300152,
1300157,
1300163,
},
["[DNT] Target Check Ping"] = {
1229365,
},
["[DNT] Accept Wrapper"] = {
1229367,
},
["[DNT] Abandon Wrapper"] = {
1229368,
},
["Summon Track [DNT]"] = {
1229373,
},
["Assistente Monotasto"] = {
1229376,
},
["Cerchio di Luce"] = {
1229377,
1256029,
},
["Ghiottolo"] = {
1229381,
},
["Bocconcino"] = {
1229382,
},
["Canalizzazione: Stordicibo"] = {
1229386,
},
["Prey Teleport - Zul Aman - Bear Loa Shrine [DNT]"] = {
1229388,
},
["Brann"] = {
1229390,
},
["Stabilizzazione Assimilante"] = {
1229394,
1242143,
},
["[DNT] Remix Credit - Garrison"] = {
1229408,
},
["Tracking Aura - Serving [DNT]"] = {
1229414,
1240298,
},
["Al Centro dell'Attenzione"] = {
1229421,
},
["Centro dell'Attenzione (Grado 2)"] = {
1229422,
},
["Centro dell'Attenzione (Grado 3)"] = {
1229424,
},
["[DNT] 12.0 Blacksmithing Recipe Spell Template"] = {
1229427,
},
["Fatti per Camminare"] = {
1229445,
},
["Fatti per Camminare (Grado 2)"] = {
1229447,
},
["Fatti per Camminare (Grado 3)"] = {
1229448,
},
["Fatti per Camminare (Grado 4)"] = {
1229449,
},
["Imbattibile"] = {
1229455,
},
["Imbattibile (2 volte)"] = {
1229458,
},
["Imbattibile (3 volte)"] = {
1229459,
},
["Raggio di Scheggia della Caverna"] = {
1229460,
},
["Travelling Merchant [DNT]"] = {
1229464,
},
["Meglio Di Così!"] = {
1229467,
},
["Stopped - Blocker Aura [DNT]"] = {
1229470,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest - Yards"] = {
1229477,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Yards"] = {
1229478,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest - Spotlight Time"] = {
1229479,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Spotlight Time"] = {
1229480,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest - Score per ilvl"] = {
1229481,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest Survival Run"] = {
1229482,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Survival Run"] = {
1229483,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest Score per ilvl"] = {
1229484,
},
["Ping Leona - Q07 - Adarus Kicked - Ritual Complete 1. Delay Cover"] = {
1229486,
},
["Ping Leona - Q07 - Adarus Kicked - Ritual Complete 2. Ping"] = {
1229489,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest - Score per ilvl"] = {
1229490,
},
["[DNT] Remix Credit - Troops"] = {
1229491,
},
["Evento Ripetibile - Compari Ignobili - Podio - Scelta Misurazione - Record Lunghezza"] = {
1229492,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Time in Spotlight"] = {
1229493,
},
["Evento Ripetibile - Compari Ignobili - Podio - Scelta Misurazione - Record Metri"] = {
1229494,
},
["[DNT] Remix Credit - Turn In Wrapper"] = {
1229495,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Time in Spotlight"] = {
1229496,
},
["Evento Ripetibile - Compari Ignobili - Podio - Scelta Misurazione - Ultimi Metri"] = {
1229497,
},
["[DNT] Remix Credit - Tech Tree"] = {
1229498,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Survival Length"] = {
1229499,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Score per ilvl"] = {
1229500,
},
["Comparsa Rapida"] = {
1229502,
1230088,
1230094,
},
["Uovo di Ragno Esplosivo"] = {
1229507,
},
["Beneficio Abbondanza - Controllo"] = {
1229514,
},
["Martello da Fabbro Benedetto dal Sole"] = {
1229598,
},
["Coltello da Conciatore Benedetto dal Sole"] = {
1229599,
},
["Coltello da Scuoiatore Benedetto dal Sole"] = {
1229600,
},
["Piccone Benedetto dal Sole"] = {
1229601,
},
["Falcetto Benedetto dal Sole"] = {
1229602,
},
["Attrezzi da Fabbro Benedetti dal Sole"] = {
1229603,
},
["Attrezzi da Conciatore Benedetti dal Sole"] = {
1229604,
},
["Set di Aghi Benedetti dal Sole"] = {
1229605,
},
["Martello da Fabbro Thalassiano"] = {
1229606,
},
["Coltello da Conciatore Thalassiano"] = {
1229607,
},
["Coltello da Scuoiatore Thalassiano"] = {
1229608,
},
["Piccone Thalassiano"] = {
1229609,
},
["Falcetto Thalassiano"] = {
1229610,
},
["Attrezzi da Fabbro Thalassiani"] = {
1229611,
},
["Attrezzi da Conciatore Thalassiani"] = {
1229612,
},
["Set di Aghi Thalassiano"] = {
1229613,
},
["Ascia Pesante Forgiata dal Primordiale"] = {
1229614,
},
["Spezzaossa Albaforgiata"] = {
1229615,
},
["Mazza da Guerra Albaforgiata"] = {
1229616,
},
["Paranocche Forgiato dal Primordiale"] = {
1229617,
},
["Lama Lunga Albaforgiata"] = {
1229618,
},
["Lama Albaforgiata"] = {
1229619,
},
["Coltello Rituale Albaforgiato"] = {
1229620,
},
["Guanti Lunghi Temprati nel Sangue"] = {
1229621,
},
["Paraspalle Temprati nel Sangue"] = {
1229622,
},
["Bracciali Temprati nel Sangue"] = {
1229623,
},
["Gambiere Temprate nel Sangue"] = {
1229624,
},
["Bacinetto Temprato nel Sangue"] = {
1229625,
},
["Baluardo Temprato nel Sangue"] = {
1229626,
},
["Grancintura Temprata nel Sangue"] = {
1229627,
},
["Cotta Temprata nel Sangue"] = {
1229628,
},
["Schinieri Temprati nel Sangue"] = {
1229629,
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
["Scure dei Lungopasso"] = {
1229646,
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
["Ultimatum dello Spezzamagie"] = {
1229656,
},
["Lame da Guerra dello Spezzamagie"] = {
1229657,
},
["Lama dello Spezzamagie"] = {
1229658,
},
["Pietà dei Lungopasso"] = {
1229659,
},
["Risolutezza dello Spezzamagie"] = {
1229660,
},
["Coprispalle dello Spezzamagie"] = {
1229661,
},
["Bracciali dello Spezzamagie"] = {
1229662,
},
["Gambali Foderati dello Spezzamagie"] = {
1229663,
},
["Copertura dello Spezzamagie"] = {
1229664,
},
["Predica dello Spezzamagie"] = {
1229665,
},
["Cinturone dello Spezzamagie"] = {
1229666,
},
["Rifugio dello Spezzamagie"] = {
1229667,
},
["Marcia dello Spezzamagie"] = {
1229668,
},
["Random Cone Missiles [DNT]"] = {
1229669,
},
["[DNT] Key Consumed Cosmetic"] = {
1229675,
},
["[DNT] Material Orb - Invis Aura"] = {
1229676,
1251544,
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
["[DNT] Debug Out Of Intermission"] = {
1229687,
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
["[DNT] Arena Phase Transition - IN - Active"] = {
1229703,
},
["Evento Ripetibile - Compari Ignobili - Podio - Scelta Misurazione - Ultimo - ilvl"] = {
1229706,
},
["[DNT] Phase Transition - Pt 03d - AICast Conversation"] = {
1229711,
},
["[DNT] Bonus Obj C - Runaway Squash"] = {
1229721,
1242525,
1242559,
1243511,
},
["[DNT] Boss Taunt"] = {
1229722,
},
["[DNT] Exit - Kick Out Sequence"] = {
1229723,
1229724,
1229725,
1229726,
1242706,
1242707,
1242708,
1242872,
1242873,
1243531,
1243532,
1243533,
1251346,
1251347,
1251348,
1279079,
1285955,
1286199,
1289572,
1292060,
1312193,
1312194,
1312196,
1312197,
},
["[DNT] Bubble Attack Missile"] = {
1229727,
},
["[DNT] Bone Bunny Visual"] = {
1229731,
},
["[DNT] AoE Taunt"] = {
1229732,
},
["Infestazione della Fioritura di Luce"] = {
1229735,
1229943,
1253826,
1254038,
},
["Block [DNT]"] = {
1229740,
},
["Consapevolezza di Tramarcana"] = {
1229746,
},
["Ping (DNT)"] = {
1229747,
1234019,
1246333,
1246505,
1249191,
},
["[DNT] Energy Color"] = {
1229749,
},
["Manutenzione del Portale Tempestiva"] = {
1229751,
},
["[DNT] 12.0 Inscription Recipe Spell Template"] = {
1229752,
},
["Arnese Melodico"] = {
1229755,
},
["Pignone dell'Anima"] = {
1229853,
},
["Lumiflusso"] = {
1229855,
},
["Ingranaggio Perfezionato"] = {
1229856,
},
["Ingranaggio Oliato"] = {
1229857,
},
["Ingranaggio Compatibile"] = {
1229858,
},
["Ingranaggio di Flusso"] = {
1229859,
},
["Mantolampo di Nucleterno"] = {
1229862,
},
["Occhiali da Sole di Nucleterno"] = {
1229863,
},
["Ricognizione di Nucleterno"] = {
1229864,
},
["Visiera di Nucleterno"] = {
1229865,
},
["Lacci da Polso di Nucleterno"] = {
1229866,
},
["Vincoli di Nucleterno"] = {
1229867,
},
["Catene di Maglia di Nucleterno"] = {
1229868,
},
["Zavorre di Nucleterno"] = {
1229869,
},
["Benda per Occhio di Eterlume"] = {
1229870,
},
["Ottiche di Eterlume"] = {
1229871,
},
["Manto della Visione di Eterlume"] = {
1229872,
},
["Guardia Solare di Eterlume"] = {
1229873,
},
["Polsiere di Seta di Eterlume"] = {
1229874,
},
["Fasce di Eterlume"] = {
1229875,
},
["Braccialetti di Eterlume"] = {
1229876,
},
["Parapolsi di Eterlume"] = {
1229877,
},
["Suole Soffici di Eterlume"] = {
1229878,
},
["Calzature di Eterlume"] = {
1229879,
},
["Piombatori di Eterlume"] = {
1229880,
},
["Stivalacci di Eterlume"] = {
1229881,
},
["Occhiali di Stoffa dei Quel'dorei"] = {
1229882,
},
["Ottiche di Cuoio dei Quel'dorei"] = {
1229883,
},
["Cappuccio di Maglia dei Quel'dorei"] = {
1229884,
},
["Visiera dei Quel'dorei"] = {
1229885,
},
["Polsiere di Seta dei Quel'dorei"] = {
1229886,
},
["Fasce dei Quel'dorei"] = {
1229887,
},
["Braccialetti dei Quel'dorei"] = {
1229888,
},
["Parapolsi dei Quel'dorei"] = {
1229889,
},
["Suole Soffici dei Quel'dorei"] = {
1229890,
},
["Calzature dei Quel'dorei"] = {
1229891,
},
["Piombatori dei Quel'dorei"] = {
1229892,
},
["Stivalacci dei Quel'dorei"] = {
1229893,
},
["Luce Frontale dei Sin'dorei"] = {
1229894,
},
["Canna da Pesca Amatoriale dei Lungopasso"] = {
1229895,
},
["Strumento Multiuso del Rottamatore"] = {
1229896,
},
["Casco Protettivo Dorato dei Sin'dorei"] = {
1229897,
},
["Morsetti dei Lungopasso"] = {
1229898,
},
["Sacchetto di Rocce dei Lungopasso"] = {
1229899,
},
["Forbici per Tessuto dei Lungopasso"] = {
1229900,
},
["Visori di Rottami del Rottamatore"] = {
1229901,
},
["Canna da Pesca dei Sin'dorei"] = {
1229902,
},
["Strumento Multiuso del Turborottamatore"] = {
1229903,
},
["Casco Protettivo dei Lungopasso"] = {
1229904,
},
["Morsetti dei Sin'dorei"] = {
1229905,
},
["Vecchia Borsa del Rottamatore"] = {
1229906,
},
["Forbicine dei Sin'dorei"] = {
1229907,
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
1229916,
1246298,
1246299,
},
["M3DDY, Tascabile"] = {
1229917,
},
["Inneschi Cinetici da Caviglia"] = {
1229919,
1246302,
1246303,
1246304,
1246305,
1246306,
1246307,
1246308,
},
["SSSHHH, Cucciolo Imperturbabile"] = {
1229921,
1259648,
},
["B1P, il Bruciatore d'Anime"] = {
1229922,
1246309,
1279407,
},
["Vincolo d'Anima d'Emergenza"] = {
1229923,
1247510,
1259644,
1259645,
1259646,
},
["M3DDY"] = {
1229924,
1286390,
},
["C4N3 D4 GU4RD14"] = {
1229926,
1259647,
},
["Bottone Rosso Strano"] = {
1229927,
},
["Generatore di Tunnel Spaziotemporali: Quel'Thalas"] = {
1229928,
},
["[DNT] 12.0 Engineering Recipe Spell Template"] = {
1229931,
},
["Pieveloce di Nucleterno"] = {
1229935,
},
["Nastri Cuciti di Nucleterno"] = {
1229936,
},
["Turbocatene di Nucleterno"] = {
1229937,
},
["Stivali Unti di Nucleterno"] = {
1229938,
},
["Inchiostro Terra di Siena"] = {
1230016,
},
["Inchiostro di Munsell"] = {
1230017,
},
["Azeradice Codificata"] = {
1230018,
},
["Codice dell'Anima"] = {
1230019,
},
["Mattarello Amatoriale"] = {
1230020,
},
["Verga da Mescolatura dell'Alchimista Amatoriale"] = {
1230021,
},
["Penna dello Scriba Amatoriale"] = {
1230022,
},
["Mattarello dei Sin'dorei"] = {
1230023,
},
["Verga da Mescolatura dell'Alchimista Sin'dorei"] = {
1230024,
},
["Penna dei Sin'dorei"] = {
1230025,
},
["Trattato Thalassiano sulla Forgiatura"] = {
1230026,
},
["Trattato Thalassiano sull'Estrazione"] = {
1230027,
},
["Trattato Thalassiano sull'Erbalismo"] = {
1230028,
},
["Trattato Thalassiano sull'Oreficeria"] = {
1230029,
},
["Trattato Thalassiano sull'Incantamento"] = {
1230030,
},
["Trattato Thalassiano sulla Conciatura"] = {
1230031,
},
["Trattato Thalassiano sulla Runografia"] = {
1230032,
},
["Trattato Thalassiano sulla Sartoria"] = {
1230033,
},
["Trattato Thalassiano sull'Alchimia"] = {
1230034,
},
["Trattato Thalassiano sulla Scuoiatura"] = {
1230035,
},
["Trattato Thalassiano sull'Ingegneria"] = {
1230036,
},
["Missiva della Lama Veloce Thalassiana"] = {
1230037,
},
["Missiva dell'Impareggiabile Thalassiana"] = {
1230038,
},
["Missiva dell'Armonia Thalassiana"] = {
1230039,
},
["Missiva della Folgore Thalassiana"] = {
1230040,
},
["Missiva della Bramosia Thalassiana"] = {
1230041,
},
["Missiva dell'Aurora Thalassiana"] = {
1230042,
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
1230050,
1276340,
1276471,
1276718,
1277389,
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
["Randello del Curafauna"] = {
1230055,
},
["Stampella del Curaflora"] = {
1230056,
},
["Lampada del Guardaradici"] = {
1230057,
},
["Fiducia del Curafauna"] = {
1230058,
},
["Picca di Aln'hara"] = {
1230059,
},
["Bastone di Aln'hara"] = {
1230060,
},
["Lanterna di Aln'hara"] = {
1230061,
},
["Scoccaramo di Aln'hara"] = {
1230062,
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
["Dominio di Lunacupa: Sangue"] = {
1230070,
},
["Dominio di Lunacupa: Marciume"] = {
1230071,
},
["Dominio di Lunacupa: Caccia"] = {
1230072,
},
["Dominio di Lunacupa: Vuoto"] = {
1230073,
},
["Sigillo di Lunacupa: Sangue"] = {
1230074,
},
["Sigillo di Lunacupa: Marciume"] = {
1230075,
},
["Sigillo di Lunacupa: Caccia"] = {
1230076,
},
["Sigillo di Lunacupa: Vuoto"] = {
1230077,
},
["Trascrizione: Vuoto"] = {
1230078,
},
["Iscrizione: Vuoto"] = {
1230079,
},
["Trascrizione: Marciume"] = {
1230080,
},
["Iscrizione: Marciume"] = {
1230081,
},
["Trascrizione: Caccia"] = {
1230082,
},
["Iscrizione: Caccia"] = {
1230083,
},
["Trascrizione: Sangue"] = {
1230084,
},
["Iscrizione: Sangue"] = {
1230085,
},
["Lancio d'Incantesimi dal Taccuino Ripristinato"] = {
1230096,
1240764,
},
["11.1.7 Lorewalking - Elves - Mind Flay"] = {
1230101,
},
["[DNT] Hold Loop High Priority"] = {
1230103,
},
["Zampettante Ladruncolo"] = {
1230104,
},
["Rivalutazione"] = {
1230111,
},
["Fine Evento"] = {
1230112,
},
["Void Portal Visual [DNT]"] = {
1230114,
1240461,
1240462,
1240650,
1240681,
},
["[DNT] Material Creation - Tiny"] = {
1230118,
1230119,
1230120,
1230121,
1258043,
1258050,
1258236,
1258237,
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
["Test Aura [DNT]"] = {
1230141,
},
["Evocazione: Destien"] = {
1230149,
},
["[DNT] Scoreboard - End - Calculation"] = {
1230152,
1253231,
},
["Serie Omicida"] = {
1230153,
1230916,
},
["Void Beam - Between Wards 1 and 2 [DNT]"] = {
1230159,
},
["Fragilità Mortale"] = {
1230168,
},
["Aura Guardiana Destien"] = {
1230175,
},
["Aura Guardiana Filiberto"] = {
1230176,
},
["Aura Guardiana Scrocchietta"] = {
1230177,
},
["Aura Guardiana Kitzy"] = {
1230178,
},
["Evocazione: Filiberto"] = {
1230182,
},
["Evocazione: Kitzy"] = {
1230184,
},
["[DNT] Periodic Summon Siphoid"] = {
1230192,
},
["[DNT] Summon Siphoid"] = {
1230193,
},
["[DNT] Update Phase"] = {
1230195,
},
["[DNT] Void Precast"] = {
1230204,
1234281,
1259632,
},
["[DNT] Dead Berserker Cosmetic"] = {
1230207,
},
["Create Trait Config"] = {
1230209,
1230210,
},
["[DNT] Void Frayed Hand"] = {
1230211,
},
["Consumo Sigillo di Severum"] = {
1230214,
},
["Evocazione: Cacciatore Goblin"] = {
1230220,
},
["Lame Ululanti"] = {
1230223,
1231082,
1231083,
},
["Campione Sperimentale"] = {
1230227,
},
["[DNT] Alleria Kill Arena Combatant"] = {
1230232,
},
["Raccolta Informazioni"] = {
1230233,
},
["Transizione di Fase P2 -> P1B"] = {
1230234,
},
["[DNT] Kill Arena Combatant - Periodic"] = {
1230235,
},
["[Do not use]Soulflare Sacrifice"] = {
1230236,
},
["Sacrificio della Vampa d'Anima"] = {
1230237,
1230240,
},
["Traslocatore della Manaforgia"] = {
1230238,
1230253,
1230274,
1230789,
1230790,
1230791,
1230792,
1232613,
1232614,
1235017,
1235018,
1243137,
1243138,
1244638,
1244640,
1248963,
1248965,
},
["Allineamento Protezioni"] = {
1230244,
},
["[DNT] Kill Arena Combatant - Damage"] = {
1230246,
},
["[DNT] Missile Impact Pt 01"] = {
1230248,
},
["[DNT] Alleria Kill Arena Combatant - Area"] = {
1230250,
},
["<DNT> Cancel Ward Aura"] = {
1230251,
},
["Evocazione: Evocatore Dracthyr"] = {
1230260,
},
["[DNT] Torentia Phase Aura"] = {
1230262,
},
["[Do not use]Mega Arcane Transformation"] = {
1230265,
1230369,
},
["Massacro Gelido"] = {
1230272,
1230273,
},
["Catene d'Anima dell'Osservatore"] = {
1230281,
1230285,
1231065,
},
["[DNT] Summon Beast"] = {
1230282,
1270252,
},
["Estrazione Feromone"] = {
1230286,
},
["[DNT] Start Run"] = {
1230299,
},
["[DNT] Detective Mode"] = {
1230318,
},
["Void Beam - Between Wards 2 and 3 [DNT]"] = {
1230332,
},
["Consegna Urgente"] = {
1230335,
},
["[DNT] Scry Ping Vehicle Visual"] = {
1230350,
},
["[DNT] Dummy Passenger Visual"] = {
1230354,
},
["[DNT] Vehicle Takeoff Leap"] = {
1230355,
},
["Civili in Fuga"] = {
1230356,
1230363,
},
["[DNT] Face Random Direction"] = {
1230359,
},
["Acume Radioso"] = {
1230366,
},
["[DNT] Pseudopod Cosmetic"] = {
1230368,
},
["Olivina Rapida"] = {
1230437,
},
["Olivina Mortale"] = {
1230439,
},
["Olivina Magistrale"] = {
1230440,
},
["Olivina Versatile"] = {
1230441,
},
["Olivina Rapida Perfetta"] = {
1230442,
},
["Olivina Mortale Perfetta"] = {
1230443,
},
["Olivina Magistrale Perfetta"] = {
1230444,
},
["Olivina Versatile Perfetta"] = {
1230445,
},
["Lapislazzuli Rapido"] = {
1230446,
},
["Lapislazzuli Mortale"] = {
1230447,
},
["Lapislazzuli Magistrale"] = {
1230448,
},
["Lapislazzuli Versatile"] = {
1230449,
},
["Lapislazzuli Rapido Perfetto"] = {
1230450,
},
["Lapislazzuli Mortale Perfetto"] = {
1230451,
},
["Lapislazzuli Magistrale Perfetto"] = {
1230452,
},
["Lapislazzuli Versatile Perfetto"] = {
1230453,
},
["Ametista Rapida"] = {
1230454,
},
["Ametista Mortale"] = {
1230455,
},
["Ametista Magistrale"] = {
1230456,
},
["Ametista Versatile"] = {
1230457,
},
["Ametista Rapida Perfetta"] = {
1230458,
},
["Ametista Mortale Perfetta"] = {
1230459,
},
["Ametista Magistrale Perfetta"] = {
1230460,
},
["Ametista Versatile Perfetta"] = {
1230461,
},
["Granato Rapido"] = {
1230462,
},
["Granato Mortale"] = {
1230463,
},
["Granato Magistrale"] = {
1230464,
},
["Granato Versatile"] = {
1230465,
},
["Granato Rapido Perfetto"] = {
1230466,
},
["Granato Mortale Perfetto"] = {
1230467,
},
["Granato Magistrale Perfetto"] = {
1230468,
},
["Granato Versatile Perfetto"] = {
1230469,
},
["Diamante di Cantoeterno Potente"] = {
1230470,
1258209,
},
["Diamante di Cantoeterno Tellurico"] = {
1230471,
1258210,
},
["Diamante di Cantoeterno Stoico"] = {
1230472,
},
["Diamante di Cantoeterno Indecifrabile"] = {
1230473,
},
["Prisma Caleidoscopico"] = {
1230474,
},
["Lenti dei Sin'dorei"] = {
1230475,
},
["Fiala di Vetro Solare"] = {
1230476,
},
["Iride Focalizzante Prismatica"] = {
1230477,
1251906,
1252383,
1252389,
1252411,
},
["Bandoliera di Gemme Stabilizzante"] = {
1230478,
1251905,
},
["Vera degli Adoratori dei Loa"] = {
1230479,
1251904,
},
["Prisma di Olivina di Harandar"] = {
1230481,
},
["Prisma di Lapislazzuli degli Amani"] = {
1230482,
},
["Prisma di Ametista Tenebrosa"] = {
1230483,
},
["Prisma di Granato Rosso Sangue"] = {
1230484,
},
["Vera Capolavoro dei Sin'dorei"] = {
1230485,
},
["Amuleto Capolavoro dei Sin'dorei"] = {
1230486,
},
["Anello con Sigillo delle Benedizioni Azerothiane"] = {
1230487,
1251902,
},
["Collare di Fenice Thalassiano"] = {
1230488,
1251815,
},
["Vera di Rame Lucente"] = {
1230489,
},
["Talismano Notturno"] = {
1230490,
},
["Scheggia della Concentrazione di Lunargenta"] = {
1230491,
},
["Lenti d'Ingrandimento di Lunargenta"] = {
1230492,
},
["Canalizzatore di Caratteri Chimerico"] = {
1230493,
},
["Bifocali del Biografo Ardito"] = {
1230494,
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
1230499,
1235258,
1235264,
1235266,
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
["[DNT] Pseudopod Eject"] = {
1230508,
},
["Sacrificio di Mana"] = {
1230513,
1230529,
},
["11.1.5 Evento Ripetibile - Compari Ignobili - Tracciamento - Boss Sconfitto - Glubtok"] = {
1230514,
},
["11.1.5 Evento Ripetibile - Compari Ignobili - Tracciamento - Boss Sconfitto - Walden"] = {
1230516,
},
["11.1.5 Evento Ripetibile - Compari Ignobili - Tracciamento - Boss Sconfitto - Argenius"] = {
1230518,
},
["11.1.5 Evento Ripetibile - Compari Ignobili - Tracciamento - Boss Sconfitto - Gargolmar"] = {
1230519,
},
["11.1.5 Evento Ripetibile - Compari Ignobili - Tracciamento - Boss Sconfitto - Thespia"] = {
1230520,
},
["11.1.5 Evento Ripetibile - Compari Ignobili - Tracciamento - Boss Sconfitto - Vaporlesto"] = {
1230521,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Foe Reaper"] = {
1230522,
},
["11.1.5 Evento Ripetibile - Compari Ignobili - Tracciamento - Boss Sconfitto - Cronosignore"] = {
1230523,
},
["11.1.5 Evento Ripetibile - Compari Ignobili - Tracciamento - Boss Sconfitto - Broggok"] = {
1230524,
},
["11.1.5 Evento Ripetibile - Compari Ignobili - Tracciamento - Boss Sconfitto - Scuotiossa"] = {
1230525,
},
["Increment Quest Objective (DNT)"] = {
1230528,
},
["Rommath Anim [DNT]"] = {
1230540,
},
["Contro l'Orda Oscura"] = {
1230541,
1230542,
},
["Raccolta Proiettore"] = {
1230543,
},
["Punteggiato di Spore"] = {
1230544,
},
["[DNT] Fungal Feast"] = {
1230546,
},
["[DNT] Void Gate Destroyed"] = {
1230547,
},
["Affilatino"] = {
1230550,
1230555,
},
["Carne del Vuoto"] = {
1230553,
1230556,
},
["Hot Dog \"Impegnativo\""] = {
1230570,
},
["[DNT] Stalker Corpse Arrow"] = {
1230582,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["[DNT] Accept Quest"] = {
1230594,
1231260,
1251493,
},
["Tempi della Corsa: Sovraccelerata dell'Oasi"] = {
1230599,
},
["Nucleo Etereo"] = {
1230600,
1230648,
},
["Portal Set [DNT]"] = {
1230602,
},
["Libro nella Bocca del Cane"] = {
1230607,
},
["Guanto Disorientante"] = {
1230608,
},
["Assign Portal World States [DNT]"] = {
1230618,
},
["Bombavuota - Annullamento"] = {
1230622,
1230627,
},
["Tracking Aura - Cooking [DNT]"] = {
1230629,
1240295,
},
["Strana Infezione"] = {
1230631,
},
["[DNT] Frayed Thread Acquired Aura"] = {
1230644,
},
["Pacchetto di Emblemi Eterei Runici"] = {
1230660,
},
["Borsa di Emblemi Eterei Intagliati"] = {
1230662,
1245639,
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
["DUMMY - You're in a Dome! [DNT]"] = {
1230672,
},
["Spaghettificazione"] = {
1230674,
1230675,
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
["[DNT] Scrying End Summon"] = {
1230682,
},
["[DNT] Monstrous Voidscythe Attack"] = {
1230684,
},
["Fede Virtuosa"] = {
1230685,
},
["[DNT] Gorging - Anim"] = {
1230687,
},
["Vigilanza Ordinata"] = {
1230688,
},
["[DNT] Gorging - Meat"] = {
1230689,
},
["Schiacciamento Cosmico"] = {
1230690,
1230691,
1230692,
},
["[DNT] Fear Area"] = {
1230694,
},
["DUMMY - You're Crossing a Dome Threshold! [DNT]"] = {
1230701,
},
["Rimpinzato di Vuoto"] = {
1230707,
},
["Diavolo di Rena"] = {
1230713,
1230714,
},
["[DNT] Gorged with Strife Proc Aura"] = {
1230715,
},
["Distribuzione Mucchio di Volantini"] = {
1230718,
},
["Lingotto di Rame Rifulgente"] = {
1230761,
},
["Lega Crepuscolare"] = {
1230762,
},
["Lega Eccellente"] = {
1230763,
},
["Martello per Riparazioni del Maestro Thalassiano"] = {
1230765,
},
["Scarpe Veloci della Traversa degli Intrighi"] = {
1230766,
1237361,
1237362,
},
["Palizzata del Cavalier Comandante"] = {
1230767,
1237608,
1239399,
},
["Pugnale ad Amo della Traversa degli Intrighi"] = {
1230768,
1237874,
1237882,
1250528,
1250529,
},
["Martello del Fabbro di Forgiasole"] = {
1230769,
},
["[DNT] Phase Fatestealer Cosmetic"] = {
1230771,
},
["Hammer of Perdition [DNT]"] = {
1230774,
},
["[DNT] Kill Karion"] = {
1230776,
},
["Evocazione: Draco Bronzeo"] = {
1230777,
},
["[DNT] Kill Karion Missile"] = {
1230778,
},
["[DNT] Kill Karion Target Finder"] = {
1230785,
},
["test test test (Hufton)"] = {
1230787,
},
["[DNT] Kill Karion Periodic Aura"] = {
1230788,
},
["[DNT] [AUTOGEN] Add Decor 916 To Storage"] = {
1230793,
},
["[DNT] Lothraxion Fire Fists"] = {
1230803,
},
["Camberon Spiega il Suo Calderone"] = {
1230805,
},
["Armamenti Sacri"] = {
1230810,
1230813,
1289728,
1289890,
1289892,
},
["Estratto Entropico"] = {
1230854,
},
["Flora Composita"] = {
1230855,
1248781,
},
["Sinergico Meraviglioso"] = {
1230856,
},
["Calderone di Pozioni di Lucevuota"] = {
1230857,
},
["Conservazione della Luce"] = {
1230858,
1235568,
},
["Pozione dell'Avventatezza"] = {
1230859,
1236994,
1248832,
},
["Fiasca dell'Abbandono Selvaggio"] = {
1230860,
1236998,
1237154,
1248834,
},
["Pietra Filosofale Primordiale"] = {
1230861,
1244876,
},
["Pozione dei Sogni Divorati"] = {
1230862,
1239479,
1248831,
},
["Pozione del Fanatismo"] = {
1230863,
1238443,
1248796,
},
["Estratto degli Amani"] = {
1230864,
1263074,
},
["Pozione di Mana Lucefusa"] = {
1230865,
1236648,
1244942,
},
["Pozione di Cura di Lunargenta"] = {
1230866,
1234768,
},
["Tintura Ammantata di Vuoto"] = {
1230867,
1248839,
},
["Siero Rinfrescante"] = {
1230868,
},
["Potenziale della Luce"] = {
1230869,
1236616,
1243219,
},
["Fiala della Precisione degli Haranir"] = {
1230870,
1236767,
},
["Fiala d'Ingegno degli Haranir"] = {
1230872,
1239755,
1248848,
},
["Fiala della Percezione degli Haranir"] = {
1230873,
1236763,
1248849,
},
["Calderone di Tonici dei Sin'dorei"] = {
1230874,
},
["Tonico della Resistenza Thalassiana"] = {
1230875,
1235057,
},
["Tonico dei Magistri"] = {
1230876,
1235108,
1248845,
},
["Tonico dei Cavalieri del Sangue"] = {
1230877,
1235110,
1248842,
},
["Tonico del Sole Infranto"] = {
1230878,
1235111,
1248840,
},
["Tonico Malvagio dell'Onore Thalassiano"] = {
1230883,
1239355,
},
["Pietra Alchemica del Magistro"] = {
1230885,
1280591,
},
["Tonico dell'Illuminazione"] = {
1230886,
},
["Trasmutazione: Granulo di Magia Selvaggia"] = {
1230887,
},
["Trasmutazione: Granulo di Vuoto Puro"] = {
1230888,
},
["Trasmutazione: Granulo di Energia Primordiale"] = {
1230889,
},
["Trasmutazione: Granulo di Luce"] = {
1230890,
},
["Scatola di Rocce"] = {
1230891,
},
["Bouquet di Erbe"] = {
1230892,
1248784,
},
["Banco di Gemme"] = {
1230893,
1248787,
},
["[DNT] Sacred Armament"] = {
1230894,
},
["Fiamma Sacra di Lothraxion"] = {
1230898,
1231784,
},
["[DNT] Arena Override 01"] = {
1230904,
},
["[DNT] Arena Override 02"] = {
1230905,
},
["[DNT] Arena Override 03"] = {
1230906,
},
["Abundance - Phase 1 Aura"] = {
1230909,
},
["Cosmetic Orbs"] = {
1230910,
},
["[DNT] Powered Up"] = {
1230911,
1230913,
1231303,
},
["Cosmetic - SitGround - Breakable"] = {
1230919,
},
["Ingresso GM3"] = {
1230920,
},
["Nova d'Etere"] = {
1230921,
1233699,
1233700,
1233701,
},
["Detonazione del Nexus"] = {
1230923,
1232115,
1232129,
1232208,
1232209,
1232212,
},
["Awakening Runes"] = {
1230925,
},
["Stato in Progresso"] = {
1230928,
},
["Onda d'Etere"] = {
1230929,
},
["Esplosione del Nexus"] = {
1230932,
},
["Roccaforte dei Domanaar"] = {
1230934,
},
["[DNT] Void Orb - Power Node - Interact"] = {
1230936,
},
["[DNT] [AUTOGEN] Add Decor 922 To Storage"] = {
1230949,
},
["[DNT] [AUTOGEN] Add Decor 923 To Storage"] = {
1230950,
},
["[DNT] [AUTOGEN] Add Decor 924 To Storage"] = {
1230951,
},
["Raccolta Barile di Elodor"] = {
1230952,
},
["Raccolta Cassa Argussiana"] = {
1230953,
},
["[DNT] [AUTOGEN] Add Decor 927 To Storage"] = {
1230954,
},
["[DNT] [AUTOGEN] Add Decor 928 To Storage"] = {
1230955,
},
["[DNT] [AUTOGEN] Add Decor 929 To Storage"] = {
1230956,
},
["[DNT] [AUTOGEN] Add Decor 930 To Storage"] = {
1230957,
},
["[DNT] [AUTOGEN] Add Decor 931 To Storage"] = {
1230958,
},
["[DNT] [AUTOGEN] Add Decor 932 To Storage"] = {
1230960,
},
["[DNT] [AUTOGEN] Add Decor 933 To Storage"] = {
1230961,
},
["[DNT] [AUTOGEN] Add Decor 934 To Storage"] = {
1230962,
},
["[DNT] [AUTOGEN] Add Decor 935 To Storage"] = {
1230963,
},
["[DNT] [AUTOGEN] Add Decor 936 To Storage"] = {
1230964,
},
["[DNT] [AUTOGEN] Add Decor 937 To Storage"] = {
1230965,
},
["[DNT] [AUTOGEN] Add Decor 938 To Storage"] = {
1230966,
},
["[DNT] [AUTOGEN] Add Decor 939 To Storage"] = {
1230967,
},
["[DNT] [AUTOGEN] Add Decor 940 To Storage"] = {
1230968,
},
["[DNT] [AUTOGEN] Add Decor 941 To Storage"] = {
1230969,
},
["[DNT] [AUTOGEN] Add Decor 942 To Storage"] = {
1230970,
},
["[DNT] [AUTOGEN] Add Decor 943 To Storage"] = {
1230971,
},
["Raccolta Tappeto Rettangolare di Lordaeron"] = {
1230972,
},
["[DNT] [AUTOGEN] Add Decor 945 To Storage"] = {
1230973,
},
["[DNT] [AUTOGEN] Add Decor 946 To Storage"] = {
1230974,
},
["[DNT] [AUTOGEN] Add Decor 947 To Storage"] = {
1230975,
},
["Raccolta Braciere Chiodato dei Reietti"] = {
1230976,
},
["Raccolta Braciere Chiodato dei Reietti Grande"] = {
1230977,
},
["Installazione Motore"] = {
1230981,
},
["Installazione Scarico"] = {
1230982,
},
["Installazione Batteria"] = {
1230983,
},
["Installazione Sedile"] = {
1230984,
},
["Installazione Ruote"] = {
1230985,
},
["Installazione Manubrio"] = {
1230986,
},
["Apprendimento Incantesimo: Mortociclo a Fuocovuoto"] = {
1230987,
1231019,
},
["Manifestazione Generica"] = {
1230993,
1230994,
1230995,
},
["Fissione"] = {
1231004,
1231005,
1231194,
},
["Evocazione: Manifestazione Arcana"] = {
1231006,
1231007,
1231008,
},
["Impeto Astrale"] = {
1231009,
1236207,
},
["[DNT] Scrying Vehicle Departure Teleport - Demon Creator"] = {
1231017,
},
["[DNT] Holy Cone"] = {
1231018,
1232069,
1232083,
},
["[DNT] Holy Dissolve + transform invis stalker"] = {
1231020,
1253460,
},
["[DNT] Corpse Holy Fire"] = {
1231021,
},
["Abundance Buff - TEST"] = {
1231031,
},
["Esplosione del Motore del Vuoto"] = {
1231033,
},
["Tracking Aura - Gathering [DNT]"] = {
1231034,
1240296,
},
["Scala 105-130%"] = {
1231038,
},
["[DNT] Phase Rampager"] = {
1231039,
},
["Spostamento?"] = {
1231041,
},
["Armi!"] = {
1231042,
},
["Energia Slegata"] = {
1231043,
},
["Offerta Giocattolo Artigianale"] = {
1231045,
},
["[DNT] Scry Departure Teleport Cover"] = {
1231052,
},
["[DNT] Scrying Cancel Stalker"] = {
1231055,
},
["[DNT] Scry Arrive Teleport Cover"] = {
1231056,
},
["[DNT] Arathi Helmet"] = {
1231058,
},
["Avvio Abbondante"] = {
1231062,
},
["Marchiato per l'Estrazione"] = {
1231063,
},
["Torna in Battaglia!"] = {
1231064,
},
["Campione di Azmerloth"] = {
1231072,
},
["Vehicle [DNT]"] = {
1231074,
1231075,
1231178,
1231179,
1231181,
1231182,
1266129,
},
["[DNT] Copy Appearance"] = {
1231076,
1261931,
},
["[DNT] Power Dissipating"] = {
1231081,
},
["Enemy Aura Test"] = {
1231089,
},
["Esca per Divorastelle a Spirale"] = {
1231090,
},
["HOUSING WOODCUTTER ANIM TEST - ZGS"] = {
1231096,
},
["Batteria K'areshi Esaurita"] = {
1231099,
1231104,
1231107,
},
["Zampasvelta"] = {
1231110,
},
["Aiuto Interrogativo"] = {
1231115,
},
["Evocazione: Esercito"] = {
1231116,
},
["Vita Interrogativa"] = {
1231117,
},
["Potenziamento Interrogativo"] = {
1231118,
},
["[DNT] Interact Buffer"] = {
1231125,
},
["Prospezione di Midnight"] = {
1231127,
},
["Frantumazione di Midnight"] = {
1231132,
},
["Fiato Nullo"] = {
1231144,
1231146,
1238892,
1238895,
1247555,
1247556,
1247565,
1261355,
1277199,
1277214,
},
["[DNT] Velf Carry Box"] = {
1231145,
},
["Artigli dell'Oblio"] = {
1231165,
1231166,
1231174,
},
["[DNT] Devour on Death"] = {
1231210,
1233365,
1234063,
1270867,
1283092,
1283106,
},
["[DNT] Consumptor Summon"] = {
1231213,
},
["[DNT] Consumptor Summon - Periodic Aura"] = {
1231214,
1234061,
1270863,
1270870,
},
["Manto di Mana Velato"] = {
1231217,
1231221,
},
["Guardia di Mana Velata"] = {
1231220,
},
["[DNT] Chance to Devour on Death"] = {
1231225,
1234062,
1270871,
1271312,
},
["Soffiatore di Sangue Nero"] = {
1231232,
1231240,
1231243,
},
["[DNT] Blood Dissolve Out"] = {
1231241,
},
["[DNT] Worm Chomp"] = {
1231253,
1250062,
},
["Pressione del Pulsante!"] = {
1231257,
},
["Nucleo di Vilfuoco"] = {
1231262,
1231353,
},
["[DNT] Worm Chomp - Emerge"] = {
1231265,
1250065,
},
["[DNT] On Approach"] = {
1231268,
1241504,
1242098,
1282852,
},
["AI Brains - WALean Upper, Stand Lower - Breakable (DNT)"] = {
1231290,
},
["Inoculazione Fetida"] = {
1231291,
},
["Evocazione: Brulicatore"] = {
1231294,
1231320,
},
["[DNT] Remix Credit - Collect/Other"] = {
1231295,
1256845,
},
["Elena Test Cover"] = {
1231296,
},
["Ping Umbric - Summon Scryer"] = {
1231298,
},
["Evocazione: Veggente del Vuoto"] = {
1231300,
},
["Assassino della Guardia dell'Ombra"] = {
1231307,
},
["Equipaggiamento Arma Slegata"] = {
1231308,
1231354,
},
["Stretta del Vento"] = {
1231318,
1231319,
},
["Pull Down Statue Creature Effect [DNT]"] = {
1231325,
},
["Controllo Volatile"] = {
1231331,
},
["Adunata del Branco"] = {
1231333,
1241599,
},
["Reliquia del Potere"] = {
1231340,
1232265,
},
["Evocazione: Reliquia"] = {
1231344,
1231345,
},
["Follia Antica"] = {
1231346,
1304485,
},
["[DNT] Node and Wires Visibility"] = {
1231348,
},
["Abbuffata di Mana"] = {
1231352,
1231363,
},
["Fotocamera S.E.L.F.I.E. Appropriata"] = {
1231357,
},
["Banchetto di Mana"] = {
1231360,
1231361,
1242628,
1242629,
1244644,
},
["Segui Periodico"] = {
1231364,
},
["Segnale per Kuri"] = {
1231367,
1231371,
1231459,
1231460,
1231462,
1231463,
1231465,
1231467,
},
["Portal: Infinite Bazaar - Dalaran"] = {
1231368,
},
["Ottenimento Maschera"] = {
1231372,
},
["[DNT] Accept Quest Credit - Legion Remix - Paladin Craft Barding Cover"] = {
1231373,
},
["Spostamento alla Console"] = {
1231391,
1231392,
1231393,
},
["[DNT] Demoralizing Shout - Cosmetic"] = {
1231395,
},
["Indurito dalla Fase"] = {
1231396,
},
["Detonazione di Seta"] = {
1231403,
},
["[DNT] 11.2 - Karesh - Eco Dome - Sound Squisher"] = {
1231410,
},
["Vuoto Turbolento"] = {
1231412,
},
["Mina Terrestre Scartata"] = {
1231413,
},
["[DNT] Gomphusta Decay"] = {
1231415,
},
["Devozione Infuocata"] = {
1231437,
},
["Smaltimento Esplosivi"] = {
1231440,
1231627,
},
["Nessuna Circospezione"] = {
1231442,
1235117,
},
["Esplosione Vagante"] = {
1231443,
1231446,
1231478,
1231496,
},
["Urto Ombrale"] = {
1231445,
},
["Carteggiamento"] = {
1231447,
},
["Scry Highlight [DNT]"] = {
1231450,
},
["Ping Bunny for Objective"] = {
1231452,
},
["Ottenimento Testa di Zarat"] = {
1231454,
},
["[DNT] Scry Ping Vehicle - Objective 1 Complete"] = {
1231480,
},
["[DNT] Scry Ping Vehicle - Objective 2 Complete"] = {
1231485,
},
["[DNT] Scry Ping Vehicle - Objective 3 Complete"] = {
1231486,
},
["Cancel Scry Highlight [DNT]"] = {
1231495,
},
["Estremamente Rigonfio"] = {
1231497,
},
["Folgoratore del Folgoratore"] = {
1231499,
1238945,
},
["Furia Vendicativa"] = {
1231506,
},
["[DNT] Dummy Ping - Entered Trigger"] = {
1231522,
},
["Raccolta Sedia Foderata Elegante"] = {
1231527,
},
["Raccolta Poggiapiedi Foderato Elegante"] = {
1231528,
},
["[DNT] [AUTOGEN] Add Decor 986 To Storage"] = {
1231529,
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
["[DNT] [AUTOGEN] Add Decor 991 To Storage"] = {
1231535,
},
["Raccolta Cassa di Legno Elfica Aperta"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["[DNT] [AUTOGEN] Add Decor 994 To Storage"] = {
1231539,
},
["Sequenza Primaria"] = {
1231567,
1231568,
1231569,
1237322,
},
["Avvio Console"] = {
1231571,
},
["[DNT] Worm Chomp - Trigger Aura"] = {
1231572,
1250064,
},
["[DNT] Worm Chomp - Ping Vehicle"] = {
1231573,
1250063,
},
["AI Brains - Void Elf - Play Music Breakable [DNT]"] = {
1231574,
},
["[DNT] You Clone Cosmetic Aura"] = {
1231575,
1261937,
},
["Marchio col Bengala"] = {
1231576,
},
["[DNT] Ping Stormrider"] = {
1231577,
},
["Lancio della Tempesta"] = {
1231584,
},
["[DNT] Destroy Ping"] = {
1231606,
},
["Sciame del Vuoto"] = {
1231610,
1231680,
1272955,
1272957,
1273027,
1273033,
1301511,
1301668,
1301787,
1301793,
1301794,
1302096,
1302098,
1310729,
},
["Vuoto Sciamante"] = {
1231613,
1231679,
},
["Cancel Tether [DNT]"] = {
1231619,
},
["Insporata"] = {
1231626,
},
["Ammirate!"] = {
1231630,
1231649,
1231655,
1231659,
1231660,
1231880,
1236428,
1243991,
1269949,
1278228,
1285957,
1285958,
},
["Calciobomba"] = {
1231631,
1231749,
},
["[DNT] Maintain Scry Highlight Aura"] = {
1231640,
},
["Sabbie Frementi"] = {
1231664,
},
["Giardino di Sabbia Reshi in Miniatura"] = {
1231665,
},
["Calpestamento Alga"] = {
1231670,
1231672,
1266435,
1266746,
1266747,
1266749,
},
["Scarica di Iperluce"] = {
1231674,
},
["[DNT] Hammer Throw"] = {
1231684,
},
["Recupero Calcolato"] = {
1231690,
},
["Carica Slegata"] = {
1231691,
},
["Prey Teleport - Eversong - Suncrown [DNT]"] = {
1231693,
},
["Fendifasce"] = {
1231701,
},
["Spegnimento Stellare"] = {
1231716,
1231717,
1232391,
},
["Activate Manaforge 01"] = {
1231718,
},
["Invocazione del Collettore"] = {
1231719,
1231720,
1254321,
},
["Attivazione Collettore dalla Console"] = {
1231721,
1231722,
1231723,
},
["Energizzazione Boss"] = {
1231724,
1254022,
},
["Defeated Aura"] = {
1231725,
},
["[DNT] Maella Backflip"] = {
1231727,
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
["Assaggio"] = {
1231747,
1266884,
},
["[DNT] Anims: AdvFly Replacements to Fly"] = {
1231756,
},
["Madre di Tutte le Bombe"] = {
1231757,
1231762,
},
["Groviglio di Mana"] = {
1231760,
1231761,
1233160,
1233372,
1233792,
},
["Evento Ripetibile - Compari Ignobili - Impresa Lapidi Sufficienti Create"] = {
1231766,
},
["Volo: Terrazza di Krasus"] = {
1231771,
},
["Chest Credit [DNT]"] = {
1231786,
},
["Runestone Credit [DNT]"] = {
1231788,
},
["[DNT] Portal to Dalaran - Krasus' Landing"] = {
1231793,
},
["[DNT] Ping Stalker Clone"] = {
1231795,
},
["[DNT] Ping Stalker Clone - Objective"] = {
1231800,
},
["Alacrità Oscura"] = {
1231804,
},
["Luce del Redentore"] = {
1231808,
},
["Veicolo Distrutto - Teletrasporto"] = {
1231812,
1232471,
1232629,
},
["Apparizione Driade"] = {
1231815,
},
["Ispezione della Protezione"] = {
1231816,
1231819,
1231820,
1231823,
},
["[DNT] Sit on Crate"] = {
1231825,
1231832,
},
["[DNT] Hold Arathi Plans"] = {
1231827,
},
["Chiamare i Cattivi"] = {
1231828,
},
["Chiamare i Cattivi 2"] = {
1231829,
},
["[DNT] Lamplighter's Torch"] = {
1231830,
},
["Chiamare i Cattivi 3"] = {
1231831,
},
["Posizionamento Manacella"] = {
1231846,
},
["Sguardo Divorante"] = {
1231847,
},
["[DNT] Hold Chest"] = {
1231848,
},
["Sferzata Fantasma"] = {
1231849,
},
["Chiave del Potere Frammentata"] = {
1231856,
},
["Dissolvenza in Entrata/in Uscita"] = {
1231857,
1232472,
1232630,
1232750,
},
["Ping Ethereal Game Object [DNT]"] = {
1231861,
},
["Sintonizzazione Spezzaguardia"] = {
1231862,
1231864,
},
["Absorb Test"] = {
1231870,
},
["Contusione dell'Onda d'Urto"] = {
1231871,
1240005,
},
["Teletrasporto dal Futuro"] = {
1231876,
},
["[DNT] Accept Quest Credit - Legion Remix - Rogue Mathias Missions Accept Cover"] = {
1231877,
},
["[DNT] Dummy - Pact Backup"] = {
1231878,
1231879,
},
["Ritorno al Futuro"] = {
1231881,
},
["[DNT] Cave Condition"] = {
1231889,
},
["Raccolta Tappeto da Sala di Roccavento"] = {
1231895,
},
["Pronto Disarmato"] = {
1231907,
},
["Impalamento di Scintinucleo"] = {
1231915,
1231917,
1231919,
1231923,
1257112,
1257113,
1257114,
1257115,
},
["[DNT] Push Item Template"] = {
1231926,
},
["[DNT] Give Khaz Algar Orphan Whistle"] = {
1231927,
},
["Rimozione Aura Guardiana Scrocchietta"] = {
1231928,
},
["Arsenale: Armi da Bambini della Guardia di Roccavento"] = {
1231936,
},
["Arsenale: Armi da Bambini della Guardia di Orgrimmar"] = {
1231938,
},
["Spada di Scrocchietta"] = {
1231943,
},
["Gocciolio di Seta"] = {
1231944,
},
["Occhiali di Destien"] = {
1231945,
1234028,
},
["Scambio di Barriera"] = {
1231949,
},
["Sintonizzazione Fasce"] = {
1231954,
1231955,
1237240,
},
["Incantamento di Seta"] = {
1231956,
},
["Write Letter Sound + Work emote [DNT]"] = {
1231959,
},
["Robot di Filiberto"] = {
1231965,
},
["Immagine della Trivella Razzo di Filiberto"] = {
1231966,
},
["Lancio Ragnatela di Filiberto"] = {
1231967,
},
["Appunti della Sicurezza"] = {
1231968,
1263159,
},
["Incartamento Cibo!"] = {
1231970,
},
["Tessitura della Seta dei Nerubiani"] = {
1231971,
},
["Complete Wonderous Weave Puzzle [DNT]"] = {
1231972,
},
["Rimozione Aura Guardiana Destien"] = {
1231974,
},
["Rimozione Aura Guardiana Filiberto"] = {
1231975,
},
["Rimozione Aura Guardiana Kitzy"] = {
1231976,
1234241,
},
["Formazione di Arcanocristalli Versatile"] = {
1231978,
},
["Marea di Azshara"] = {
1231979,
1231980,
},
["[DNT] Alleria Line Attack"] = {
1231983,
},
["[DNT] Alleria Directed Attack"] = {
1231988,
1231989,
1231990,
1231994,
},
["Colpo Dichiarato"] = {
1231995,
},
["Xy'bucha Slegata"] = {
1231999,
1232001,
1232002,
1232003,
1232006,
1232007,
},
["[DNT] Void Elf Arrival"] = {
1232000,
},
["[DNT] Blood Elf Painting"] = {
1232008,
1303844,
},
["[DNT] Entropic Embrace NPC"] = {
1232010,
},
["Visioni"] = {
1232011,
},
["Pugni Serrati"] = {
1232012,
},
["[DNT] Water Pool"] = {
1232016,
},
["Nastro Preferito di Chowdar"] = {
1232024,
},
["Modificatore Preda: A Terra!"] = {
1232035,
},
["[DNT] Astre Void Transform"] = {
1232042,
},
["Pergamena nella Bocca del Gatto"] = {
1232061,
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
["[DNT] Alleria Cool Move"] = {
1232098,
},
["[DNT] Terminas Trap - Jump - Vehicle"] = {
1232099,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms - Buff Only (DAS)"] = {
1232109,
},
["Peccato di Moda"] = {
1232110,
},
["Scalata del Pinnacolo"] = {
1232123,
1232124,
1232174,
},
["Scheggia del Nexus"] = {
1232130,
},
["Combat Phase Aura [DNT]"] = {
1232131,
},
["Lancio Salvavita"] = {
1232147,
},
["Abbraccio della Tempesta"] = {
1232189,
},
["Guardaspalle del Primo Satiro"] = {
1232194,
},
["[DNT] Highlight Scout Ping - Cancel"] = {
1232195,
},
["[DNT] Alleria Shoot Cosmetic"] = {
1232196,
},
["[DNT] Arator Shield Cover"] = {
1232197,
},
["[DNT] Arator Shield Bash Ping"] = {
1232198,
},
["Allarator Kill Credit (DNT)"] = {
1232199,
},
["[DNT] Cancel Arena Auras by Label"] = {
1232201,
},
["[DNT] Cancel Arena Auras by Label - EXTRA BUTTONS"] = {
1232204,
},
["Eco del Predatore"] = {
1232206,
},
["[DNT] Arena Transition Stumble"] = {
1232210,
},
["Manifestazioni del Risveglio"] = {
1232213,
1232215,
1232219,
1232255,
1232293,
1232301,
1232303,
1232305,
},
["[DNT] Override Aura"] = {
1232214,
1251550,
},
["[DNT] Bubble Attack Impact"] = {
1232220,
},
["Eco della Possenza"] = {
1232223,
},
["[DNT] Bubble Attack Target Finder"] = {
1232224,
},
["[DNT] Bubble Attack Periodic Aura"] = {
1232226,
},
["Importazioni del Commercio dell'Ombra"] = {
1232229,
1232258,
1232261,
1232267,
1232276,
1232278,
1232587,
1232589,
1232654,
1232655,
1232664,
},
["Importazione del Commercio dell'Ombra"] = {
1232231,
1232652,
1232659,
1232665,
},
["[DNT] Override Aura - Bear"] = {
1232233,
},
["Consumo Tè"] = {
1232236,
1232264,
1246810,
1249583,
1249586,
1282991,
},
["Ritorsione Temporale"] = {
1232259,
1232262,
1234417,
1234418,
1234419,
1234420,
1234421,
1257172,
},
["Libro Fluttuante"] = {
1232266,
},
["[DNT] Void Dissolve In - Quick 1s"] = {
1232277,
},
["1 - Wave 1 Spawn Event"] = {
1232288,
},
["Estrazione Guaritrice"] = {
1232290,
1232298,
},
["[DNT] Repeatable Event - Dastardly Duos - Push Key"] = {
1232292,
},
["Fuoco Amico"] = {
1232294,
},
["[DNT] Summon Arator"] = {
1232296,
1232297,
1232347,
},
["Gioco Pulito"] = {
1232299,
1234016,
},
["Combat Anim [DNT]"] = {
1232304,
},
["Invio alla Selezione"] = {
1232314,
},
["Manto Nullo"] = {
1232315,
1263269,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Sigillo della Forgia"] = {
1232327,
1232329,
1232388,
1232392,
1234728,
1234732,
1234746,
},
["Rimozione Energizzazione Collettore"] = {
1232342,
},
["Strillo del Vuoto"] = {
1232343,
1232348,
1232359,
},
["Dragofalco di Dama Liadrin"] = {
1232344,
},
["[DNT] Cancell All"] = {
1232350,
},
["Apparizione Ladro"] = {
1232357,
},
["Vuoto Soffocante"] = {
1232360,
1232366,
1232376,
1239706,
1243576,
1243583,
1254288,
1254289,
1271417,
1287398,
1291939,
1292754,
1294552,
},
["[DNT] Cosmetic - Kneel Emote (Loop)"] = {
1232361,
},
["Set: Tuta di Mezzanotte"] = {
1232362,
},
["Lounge + Wine [DNT]"] = {
1232363,
},
["Lounge + Wine (Blended) [DNT]"] = {
1232365,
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
["Mortaio del Terrore"] = {
1232399,
1232403,
1232404,
1232405,
1285636,
},
["Impeto Instabile"] = {
1232407,
1232408,
1232409,
1232410,
1240434,
1240437,
1240440,
},
["Formazione di Arcanocristalli Rapida"] = {
1232416,
},
["[DNT] Umbric Create Portal"] = {
1232417,
},
["Formazione di Arcanocristalli Mortale"] = {
1232418,
},
["Formazione di Arcanocristalli Magistrale"] = {
1232419,
},
["Scheggia Famelica di Mana Antico"] = {
1232420,
},
["Cristallo di Faglia Energizzato"] = {
1232421,
},
["Bocciolo del Sogno di Smeraldo"] = {
1232422,
},
["Gemma di Mana del Kirin Tor"] = {
1232423,
},
["Argunite Benedetta"] = {
1232424,
},
["Scheggia di Arcanocristallo Fortificata"] = {
1232425,
},
["Scheggia di Arcanocristallo Potente"] = {
1232426,
},
["Variazione Temporale"] = {
1232427,
1236723,
},
["Trasferimento Set d'Azioni su Guardia"] = {
1232428,
},
["[PH] Placeholder"] = {
1232430,
},
["[DNT] Torentia Death Cosmetic"] = {
1232431,
},
["Logorato"] = {
1232434,
},
["Deposito Risorse"] = {
1232437,
1235665,
1240498,
1240499,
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
["Deposit Resources [DNT]"] = {
1232442,
1235666,
1240497,
1240500,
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
["Apparizione Gabbiano della Cala"] = {
1232451,
},
["[DNT] Lock Conversation Ping - Delay"] = {
1232452,
},
["Reset Visual"] = {
1232453,
},
["Brewgarden Ingredient removal - pretzel [DNT]"] = {
1232456,
1240508,
},
["Brewgarden Ingredient removal - soup [DNT]"] = {
1232457,
1240509,
},
["Brewgarden Ingredient removal - brew [DNT]"] = {
1232458,
1240510,
},
["Collettore Vivo"] = {
1232460,
},
["Cosmetic - Void Breath"] = {
1232461,
},
["Stretta della Vacuità"] = {
1232467,
1232470,
1232798,
1233118,
1233243,
1233248,
1260007,
1260026,
1260027,
1260061,
1260062,
1260063,
1260064,
1260081,
1260082,
1280872,
},
["Disattivazione Manaforgia"] = {
1232468,
},
["Paura dei Gabbiani"] = {
1232469,
},
["Kal'shin"] = {
1232474,
1232475,
1232635,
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
1257554,
},
["[DNT] Scrying Screen Effect"] = {
1232495,
},
["[DNT] Cling"] = {
1232505,
1232510,
1232515,
1232517,
1253662,
},
["[DNT] Cancel Q07 Spells"] = {
1232511,
},
["Brewgarden - Cooking aura - Pretzels [DNT]"] = {
1232512,
},
["Collettore Arcano"] = {
1232518,
},
["[DNT] Summon Lothraxion"] = {
1232523,
1232530,
},
["[DNT] Lorewalker Cho Reading"] = {
1232526,
},
["Segnale ad Arator: Supporto Elfi del Vuoto"] = {
1232531,
},
["Posizionamento Mongolfiera Festiva"] = {
1232532,
1232535,
},
["Segnale ad Arator: Interruzione Supporto Elfi del Vuoto"] = {
1232537,
},
["Potenza Radiante"] = {
1232544,
1232547,
1232566,
},
["[DNT] Summon Alleria"] = {
1232546,
1232548,
},
["[DNT] Kill Shot - Root"] = {
1232561,
},
["Cleanup After Cutscene COE [DNT]"] = {
1232570,
},
["Knockback Trigger"] = {
1232573,
1242372,
1250184,
1250196,
1250198,
},
["Channel: Eat Grape (SitGround) [DNT]"] = {
1232580,
},
["[DNT] Scry Outline Friendly"] = {
1232588,
},
["[DNT] Scry Missile"] = {
1232593,
},
["Doppia Sofferenza"] = {
1232618,
},
["Wierd summon test thing [DNT]"] = {
1232631,
},
["[DNT] Ping Arriving Elf"] = {
1232647,
},
["[DNT] Scry Missile Outline"] = {
1232650,
},
["Frenesia dell'Aia"] = {
1232660,
1232661,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Fade Away (Hufton)"] = {
1232662,
},
["Scialuppa di Mare Azzurra"] = {
1232666,
1232668,
1232669,
},
["Cosmetic - Nod Off Standing Sleep Zzz"] = {
1232672,
},
["Aligned Views - Combat Phase"] = {
1232675,
},
["Deviazione di Luce"] = {
1232688,
},
["[DNT] Summon Holy Charge On Hit"] = {
1232694,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Kill Credit"] = {
1232695,
},
["[DNT] Stay a While - DoD"] = {
1232698,
},
["[DNT] Launch Friend of the Grummles"] = {
1232699,
},
["Mongolfiera Festiva"] = {
1232700,
1232729,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Apply (Hufton)"] = {
1232708,
},
["[DNT] Cancel Stay a While"] = {
1232712,
1251240,
1264472,
},
["Egida Rotta"] = {
1232714,
1243705,
},
["[DNT] Aegis Tracker"] = {
1232715,
},
["[DNT] Stay A while - AAD Begin"] = {
1232716,
},
["Seta Vivente di Loom'ithar"] = {
1232719,
1232721,
},
["[DNT] Name and Weapon Override: Voidwalker Baleguard"] = {
1232722,
},
["Evocazione: Xy'guts"] = {
1232723,
},
["Energia Sfuggente"] = {
1232724,
},
["[DNT] Meta Jump Up"] = {
1232725,
1232727,
1232728,
1234717,
1234718,
1234719,
},
["Aiuto di Lindormi"] = {
1232726,
},
["Brewgarden - Cooking vehicle - Pretzels [DNT]"] = {
1232730,
},
["Fischietto dell'Eremita"] = {
1232731,
},
["Mantenimento Xy'guts"] = {
1232732,
},
["Brewfest pretzels - leave vehicle [DNT]"] = {
1232733,
},
["Voce della Natura"] = {
1232739,
},
["12.0 Z4 - Bladeburrows - Void Touched Creature (DAS)"] = {
1232746,
},
["[DNT] [AUTOGEN] Add Decor 1080 To Storage"] = {
1232747,
},
["Trasporto Barile Etereo"] = {
1232748,
1246884,
1278226,
1279058,
},
["[DNT] Mod Speed Flight 0 - 20%"] = {
1232752,
},
["Tracking Quest Flag [DNT]"] = {
1232759,
1315796,
},
["Lacerazioni di Cristallo"] = {
1232760,
},
["[DNT] Shrouding Allies"] = {
1232763,
},
["Richiamo Terrificante della Stirpe"] = {
1232765,
1232766,
1232767,
},
["[DNT] Void Dissolve Out/In 1 Second"] = {
1232768,
},
["Ferite Persistenti"] = {
1232774,
},
["Comando del Re del Nexus"] = {
1232776,
},
["Manto sugli Alleati"] = {
1232777,
},
["Richiamo Ombrale"] = {
1232778,
1232779,
1232780,
1232787,
1232789,
1232790,
},
["Puntura Oscura"] = {
1232781,
1244874,
1244879,
1244902,
},
["Vacuità Dirompente"] = {
1232784,
1255378,
1255392,
1255402,
1260055,
1260057,
1260059,
1260060,
1260094,
},
["[DNT] Meditation Orb"] = {
1232786,
},
["[DNT] Meditation Missile"] = {
1232788,
},
["Sovraccarico d'Infusione"] = {
1232792,
},
["Forgia Rituale di Araz"] = {
1232797,
1232802,
},
["Mucchio di Metallo"] = {
1232804,
},
["[DNT] Unraveling Sands Override"] = {
1232809,
},
["[DNT] Check Remove Extra Legion Trash"] = {
1232811,
},
["Portale dell'Obliterum"] = {
1232812,
1232813,
},
["[DNT]Flaming Wreckage"] = {
1232821,
},
["Artefatto \"Preso in Prestito\""] = {
1232822,
},
["[DNT] Force Equip"] = {
1232823,
1232849,
1232850,
1232851,
1232852,
1232853,
1232854,
1232855,
1232856,
1232857,
1232858,
1232859,
1232860,
1232861,
1232862,
1232863,
1232864,
1232865,
1232866,
1232867,
1232868,
1232869,
1232870,
1232871,
1232872,
1232873,
1232874,
1232875,
1232876,
1232877,
1232878,
1232879,
1232880,
1232881,
1232882,
1232883,
},
["[DNT] On Endeavor Aura (RPS)"] = {
1232826,
},
["[DNT] Portal Open Visual"] = {
1232828,
},
["[DNT] Hide Portal"] = {
1232830,
},
["[DNT] Hide Portal - Cancel"] = {
1232831,
},
["[DNT] Show Portal Bunny"] = {
1232832,
1273019,
},
["[DNT] Show Portal Bunny - Cancel"] = {
1232833,
},
["Iniziativa del Vicinato"] = {
1232834,
},
["[DNT] Vehicle Fade to Black"] = {
1232835,
},
["[DNT] Terminas Scry - Push Actionset"] = {
1232841,
},
["[DNT] Terminas Scry Blast - Ping Vehicle"] = {
1232844,
},
["[DNT] Hieron Read Idle"] = {
1232887,
},
["Potere Cosmico Fenomenale"] = {
1232888,
},
["Ispirazione di Lycara"] = {
1232897,
},
["[DNT] AI Brain - Musician"] = {
1232911,
},
["[DNT] Ping Portal Clone"] = {
1232923,
},
["Squarciafasce"] = {
1232929,
},
["<DNT> Searing Light Aura [Unused]"] = {
1232930,
},
["Sangue di K'aresh"] = {
1232935,
1232940,
},
["[DNT] [AUTOGEN] Add Decor 1081 To Storage"] = {
1232936,
},
["[DNT] Shredclaw Collar"] = {
1232937,
},
["[DNT] Loot Bronze Simulacrum"] = {
1232939,
},
["Anima Echeggiante"] = {
1232941,
},
["Reliquia"] = {
1232943,
1234292,
1234293,
1272675,
},
["[DNT] Jump Forward"] = {
1232949,
},
["Scudo di Kourth"] = {
1232950,
},
["12.0 Max Campaign - Ch 1 - Dissolve out cosmetic aura"] = {
1232951,
},
["[DNT] [AUTOGEN] Add Decor 1083 To Storage"] = {
1232954,
},
["Precisione Ineguagliata"] = {
1232955,
},
["[DNT] Quest Cancelled"] = {
1232956,
},
["Purificazione della Brigata"] = {
1232960,
1232961,
},
["Scudo di Pugnomontano"] = {
1232962,
},
["Immagine Fasica"] = {
1232964,
1232966,
1232968,
1232970,
1232972,
1239901,
1239902,
1239920,
1239924,
1239925,
},
["Recupero Tecnologia Rubata"] = {
1232984,
1233169,
1248988,
1249000,
},
["Riporto: Aquila"] = {
1232995,
},
["Detonazione di Morte"] = {
1233014,
},
["[DNT] Emote State - Sit"] = {
1233024,
},
["[DNT] Emote State - Sleep"] = {
1233026,
},
["Contaminazione dell'Eruzione del Vuoto"] = {
1233030,
},
["Phase Transition P2 -> P3"] = {
1233072,
},
["Singolarità Oscura"] = {
1233073,
1233075,
1233076,
1233299,
1233300,
1233301,
1241296,
1243628,
},
["In Sella a un Corvo"] = {
1233082,
},
["[DNT] I'm Busy (Moving Cancels)"] = {
1233090,
},
["Q07a - Gossip Controller Aura + Send Event + Drone Kill Credit [DNT]"] = {
1233094,
},
["Sussurri del Vuoto"] = {
1233099,
1233343,
1233436,
1233628,
1233630,
1233639,
},
["[DNT] Shredclaw Leash"] = {
1233101,
},
["Disattivazione Manaforgia - Fase Finale"] = {
1233102,
},
["[DNT] Ping Alleria Gossip 1"] = {
1233106,
},
["Fulmine Epurante"] = {
1233110,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Summon (Hufton)"] = {
1233114,
},
["Trasporto Dadi e Bulloni"] = {
1233115,
},
["[DNT] Void Orb Cosmetic"] = {
1233117,
1255240,
},
["Riciclo Pozioni"] = {
1233129,
},
["Riciclo Tonici"] = {
1233130,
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
["[DNT] Void Debuff"] = {
1233140,
},
["Vessillo della Leggenda Astrale"] = {
1233142,
},
["[DNT] Black Hole"] = {
1233143,
},
["[DNT] Can Pickup Light Orbs"] = {
1233149,
},
["[DNT] Cosmetic Void Missile Channel Periodic"] = {
1233150,
1298513,
},
["[DNT] Cosmetic Void Missile"] = {
1233153,
1269315,
1269316,
},
["[DNT]  Cosmetic Void Missile Channel - Target Finder"] = {
1233154,
1298514,
},
["[DNT] Lothraxion Yanked"] = {
1233166,
},
["Sfioramento Fasico"] = {
1233167,
},
["[DNT] Pull Fighters Visual and Ping"] = {
1233172,
},
["[DNT] Decimus Yanked"] = {
1233176,
},
["Collera della Tempesta"] = {
1233179,
1233181,
1233196,
1242225,
},
["[DNT] Show Torentia Attention Widget"] = {
1233183,
},
["Soppressione della Protezione dell'Adescamento"] = {
1233189,
},
["Protezione dell'Adescamento"] = {
1233190,
1233193,
},
["11.2 Ka'resh - Quest \"Stealing What is Ours\" - Packed Blue Berry (MDE)"] = {
1233192,
},
["Ira Ancorata"] = {
1233194,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q2Q3 Accepted (DAS)"] = {
1233200,
},
["Sinergia della Sintesi"] = {
1233201,
1233203,
1233205,
1233206,
},
["Imballaggio"] = {
1233208,
1289052,
},
["Evocazione: Barry il Blu"] = {
1233210,
1233211,
},
["Completo Comune"] = {
1233212,
},
["Completo Pregiato"] = {
1233213,
},
["Strega Comune"] = {
1233215,
},
["Strega Rara"] = {
1233216,
},
["Strega Pregiata"] = {
1233217,
},
["Strega Epica"] = {
1233219,
},
["Strega Leggendaria"] = {
1233221,
},
["Runa Superiore della Devastazione del Crepuscolo"] = {
1233223,
},
["Carnefice Raro"] = {
1233228,
},
["Carnefice Pregiato"] = {
1233229,
},
["Carnefice Leggendario"] = {
1233234,
},
["Carnefice Epico"] = {
1233235,
},
["Carnefice Comune"] = {
1233236,
},
["Adescamento a Terra"] = {
1233239,
},
["Evocazione: Merce Importata Sfuggita"] = {
1233240,
1233241,
1233244,
1233245,
},
["Apparizione Druido Elfo della Notte"] = {
1233242,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q4Q5 Accepted (DAS)"] = {
1233246,
},
["[DNT] Claim Mantle Cosmetic Explosion"] = {
1233251,
},
["Apparizione Paladino Elfo del Sangue"] = {
1233252,
},
["[DNT] Reveal Decimus with Alleria"] = {
1233254,
},
["Bolla Rovente"] = {
1233256,
1233264,
1243000,
1243016,
1243748,
1259184,
1259186,
1259225,
1259234,
1259455,
1269301,
1269302,
1272787,
1272790,
1275571,
1275572,
1290250,
1307375,
1307376,
},
["Start Conversation if conditions are tru e[DNT]"] = {
1233258,
},
["Caricamento Esplosivo"] = {
1233259,
},
["Activate Manaforge 02"] = {
1233260,
},
["Deposito Informazioni Sicure a Controllo Ottimale"] = {
1233261,
1233262,
1233515,
1233642,
1233644,
1236137,
1236138,
1236280,
1236281,
1236282,
1236283,
1236284,
1236285,
1236286,
},
["Q03 - Stay a While [DNT]"] = {
1233263,
},
["Disco d'Accrescimento"] = {
1233266,
1233292,
1233397,
1252456,
},
["Evocazione: Topi"] = {
1233274,
1233437,
1233439,
1233462,
},
["[DNT] Made by elves"] = {
1233277,
},
["RP Chat Bubble on Lothraxion [DNT]"] = {
1233281,
},
["[DNT] Start SAW"] = {
1233295,
},
["Arco del Vuoto"] = {
1233305,
},
["[DNT] Alleria Arrow Cone"] = {
1233306,
},
["Offerta di Kafaccino"] = {
1233320,
},
["Kill Credit: Stay a while (DNT)"] = {
1233321,
},
["[DNT] Play Scene - DBU"] = {
1233338,
},
["[DNT] End Metamorphosis"] = {
1233340,
1233341,
},
["[DNT] Kill Credit: Mantle Claimed"] = {
1233342,
},
["Eclissi Solare"] = {
1233346,
},
["Strappo delle Fasciature"] = {
1233352,
},
["Prevalenza Eclissi Lunare"] = {
1233353,
},
["Runa Inferiore del Vuoto Riecheggiante"] = {
1233355,
},
["[DNT] Name and Weapon Override: Seething Ultradon"] = {
1233356,
},
["Birra Guaritrice"] = {
1233357,
},
["Bruciatore Animato"] = {
1233360,
1234084,
1234087,
},
["Marea di Birra"] = {
1233364,
1233366,
1233367,
1233368,
1233370,
},
["Runa Inferiore delle Stelle Infinite"] = {
1233375,
},
["Arcanucleo Eradicante"] = {
1233384,
1240896,
1241847,
1241899,
},
["Runa Inferiore della Ferita Zampillante"] = {
1233385,
},
["[DNT] Force React: Force Reaction 2 Hostile"] = {
1233386,
},
["[DNT] Meta Land"] = {
1233387,
1233388,
1233393,
1234694,
1234695,
1234696,
1234724,
1234726,
1234727,
},
["Runa Inferiore dell'Appendice Distorta"] = {
1233392,
},
["Runa Inferiore del Rituale del Vuoto"] = {
1233394,
},
["Grido Folle"] = {
1233398,
},
["[DNT] Hold Paraso/Umbrellal - Random Color"] = {
1233413,
},
["Scheggia di Mana"] = {
1233415,
1233422,
1233423,
},
["Test Spell (BJS)"] = {
1233420,
},
["11.2 Delves - Fungarians01 - V04 - Final Boss: Squish (Hufton)"] = {
1233440,
},
["Test Cone [DNT]"] = {
1233441,
},
["Possesso Topo"] = {
1233446,
1233449,
1234003,
},
["Essenza Arcana"] = {
1233450,
1233477,
},
["Void Beam to Bunny [DNT]"] = {
1233469,
},
["Legame Ombrale"] = {
1233470,
1233482,
1233953,
1235862,
1237844,
},
["Squarcia e Affetta"] = {
1233471,
1233472,
1233474,
1233485,
1269413,
1311778,
},
["Locus-Walker Gives [DNT]"] = {
1233473,
},
["[DNT] Arcane Essence Visual"] = {
1233488,
},
["[DNT] Void Essence Visual"] = {
1233489,
},
["[DNT] Spirit Essence Visual"] = {
1233490,
},
["Kobold Child - Mount Spell"] = {
1233495,
},
["Housing - Carry Crate"] = {
1233496,
},
["Pasta di Topo"] = {
1233499,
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
["[DNT] Cosmetic Relic Aura"] = {
1233522,
},
["[DNT] Relic Channel"] = {
1233524,
},
["Dissoluzione Sacra"] = {
1233527,
1233824,
1278134,
},
["Creazione Equipaggiamento Essenziale"] = {
1233528,
},
["Nerubian Child - Mount Spell"] = {
1233530,
1234581,
},
["[DNT] Cancel Lothraxion"] = {
1233531,
1233532,
},
["Difesa Artigliata"] = {
1233535,
},
["[DNT] Cancel Alleria"] = {
1233536,
1233537,
},
["Evocazione: Tappeto"] = {
1233538,
},
["[DNT] Cancel Arator"] = {
1233540,
1233541,
},
["Evocazione: Tappeto delle Storie"] = {
1233544,
},
["Strisciante del Vuoto di Rubino"] = {
1233546,
},
["Strisciante del Vuoto Acido"] = {
1233547,
},
["Congedo Tappeto delle Storie"] = {
1233548,
},
["Prisma Fatuo Inflessibile"] = {
1233553,
1233556,
1239674,
},
["Furto di Rifornimenti"] = {
1233555,
},
["Densità"] = {
1233557,
},
["Barry il Blu"] = {
1233559,
},
["Scistodorso Strano"] = {
1233561,
},
["[DNT] Cosmetic Fog"] = {
1233565,
1235240,
},
["Inquisitore Pregiato"] = {
1233568,
},
["[DNT] 12.0 - Housing - NI - Friend of the Grummles - Global Credit"] = {
1233574,
},
["Lavorazione Legname"] = {
1233580,
},
["[DNT] Cancel Endeavor Auras"] = {
1233581,
},
["Cosmetic - ZZZ above head"] = {
1233597,
},
["[DNT] Meta Takeoff"] = {
1233598,
1233599,
1234315,
},
["Freccia Argentea"] = {
1233602,
1233617,
1233649,
1235356,
1257540,
1257544,
1257574,
1257575,
1259870,
1259872,
1278954,
},
["Pubblico dell'Ora della Storia"] = {
1233604,
},
["Creazione Zona dell'Ora della Storia"] = {
1233611,
},
["Scambio Bacche"] = {
1233612,
},
["Abbraccio di Xe'ra"] = {
1233613,
1233616,
1253136,
},
["Cosmetic - Sleep Zzz - Breath - (JKM)"] = {
1233626,
},
["[DNT] Missile Test"] = {
1233634,
},
["Apparizione Legno"] = {
1233635,
1233638,
},
["Teletrasporto alla Casa"] = {
1233637,
},
["Zuppa di Funghi Saporita"] = {
1233641,
},
["Prisma Fatuo"] = {
1233657,
},
["[DNT] Ping Carrion Consumptors"] = {
1233664,
},
["Ping Alleria Hold Portal Open [DNT]"] = {
1233665,
},
["Wall Visual Stalker 6 Visual"] = {
1233667,
1233676,
},
["[DNT] Void Portal Teleport"] = {
1233668,
},
["Wall Visual Stalker 7 Visual"] = {
1233669,
},
["Wall Visual Stalker 8 Visual"] = {
1233671,
},
["Wall Visual Stalker 9 Visual"] = {
1233673,
},
["Wall Visual Stalker 10 Visual"] = {
1233675,
},
["[DNT] Generic - Cosmetic Blue Circle"] = {
1233677,
1251323,
},
["[DNT] Collect Ritual"] = {
1233680,
1233681,
},
["[DNT] Drop it!!"] = {
1233682,
},
["[DNT] Ping Dead Voidwalker for Dissolve"] = {
1233683,
},
["Completo Leggendario"] = {
1233686,
},
["Completo Raro"] = {
1233687,
},
["[DNT] Collector Channel"] = {
1233688,
},
["Residuo Argenteo"] = {
1233689,
1235013,
1235014,
1235015,
1239647,
},
["11.2 Delves - Fungarians01 - V04 - Power Pylon: Summon Collision (Hufton)"] = {
1233692,
},
["Scorta di Nadia"] = {
1233697,
},
["Evocazione: Nadia"] = {
1233698,
},
["Ombra Perfida"] = {
1233773,
},
["Disco Eterno di Naran"] = {
1233775,
1233783,
1234283,
},
["[DNT] Cosmetic - Sleeping Frog"] = {
1233776,
},
["Oscurità Echeggiante"] = {
1233778,
1239279,
1243870,
1281706,
1281707,
},
["Occhio Vigile di Nadia"] = {
1233779,
},
["Wall Visual Stalker 6 Beam"] = {
1233780,
},
["Segnale per Nadia: Cura"] = {
1233781,
},
["[DNT] Cancel SAW"] = {
1233785,
},
["Mano Oscura"] = {
1233787,
1233789,
1233790,
},
["Wall Visual Stalker 7 Beam"] = {
1233796,
},
["Arco Etereo Fasico"] = {
1233800,
1233803,
1233807,
1235082,
},
["Wall Visual Stalker 8 Beam"] = {
1233801,
},
["Wall Visual Stalker 9 Beam"] = {
1233802,
},
["Wall Visual Stalker 10 Beam"] = {
1233804,
},
["Trappola per Lince"] = {
1233806,
1233821,
},
["Benedizione di Naran"] = {
1233808,
},
["In Battaglia!"] = {
1233817,
},
["Espulsione del Vuoto"] = {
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
["Resti del Vuoto"] = {
1233825,
1242553,
},
["Cammino della Fenditura"] = {
1233833,
1233843,
1248003,
1248004,
},
["[DNT] Override Name: Ravenous Predator"] = {
1233836,
},
["Repeatable Event - Dastardly Duos - Toy - Banner - In Dome - Threat"] = {
1233838,
},
["Void Beam to Ward Focus [DNT]"] = {
1233845,
},
["11.2 Delves - Fungarians01 - V04 - Scenario: Set Step (Hufton)"] = {
1233856,
},
["[DNT] Burning Spectator"] = {
1233858,
},
["[DNT] Summon Legion Portal"] = {
1233859,
},
["Corona del Nulla"] = {
1233865,
1233867,
1233887,
1238183,
1242567,
},
["Segnale per Nadia: Caduta Lenta"] = {
1233874,
},
["Wind Visual"] = {
1233875,
},
["12.0 Max Campagn - Ch 1 - Q07 - COSMETIC - Void Ambiance"] = {
1233879,
},
["Segnale per Nadia: Destinazione Vicina ad Alleria"] = {
1233885,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - Area POI - Set Widget"] = {
1233888,
},
["Wall Visual Stalker Enrage Visual"] = {
1233891,
},
["Wall Visual Stalker Enrage Beam"] = {
1233893,
},
["Stato Difensivo"] = {
1233902,
1233957,
},
["Rifugiato"] = {
1233904,
},
["[DNT] Override Name: Training Dummy + Chained"] = {
1233907,
},
["12.0 Max Campaign - Q09 - Alleria Confronts Turalyon (ACT) - Placeholder Scrolling Text TLS [DNT]"] = {
1233910,
},
["[DNT] Equip Artifact"] = {
1233913,
1245110,
1265482,
},
["Avanzata Lenta"] = {
1233916,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
1250213,
},
["Cascata Cremisi di Lana'thel"] = {
1233925,
},
["Vuoto Furente"] = {
1233929,
1233931,
1233941,
},
["Dal Futuro"] = {
1233932,
},
["Segnale Elfo del Vuoto Liberato"] = {
1233944,
},
["[DNT] Penumbral Attendant"] = {
1233950,
},
["Void Beam - Between Wards 3 and Focus [DNT]"] = {
1233952,
},
["Void Beam - Between Focus and Ward 1 [DNT]"] = {
1233954,
},
["Protezione del Vuoto"] = {
1233960,
1259118,
1296408,
},
["[DNT] Where we're going, we don't need plot"] = {
1233963,
},
["Bandaging Ping (DNT)"] = {
1233966,
},
["Cosmetic - ZZZ with Delay"] = {
1233973,
},
["Cover {DNT}"] = {
1233974,
},
["Cosmetic - Eat Meat Breakable"] = {
1233976,
1233977,
},
["Affondo degli Acquanera"] = {
1233980,
},
["Stop"] = {
1233982,
},
["Segnale Carne Eterea"] = {
1233985,
},
["[DNT]Fall Damage Reduction Aura"] = {
1233994,
},
["Ruggito della Lince"] = {
1233995,
},
["Possesso Attrezzo per Estrazione"] = {
1234001,
},
["Vento dell'Aquila"] = {
1234004,
},
["Raggio Stabilizzatore"] = {
1234009,
},
["Ariete Sacro"] = {
1234010,
},
["WA Carry Hay (Upper Body Anim Kit)"] = {
1234013,
},
["[DNT] Coin"] = {
1234017,
1248481,
1273125,
1317324,
1328246,
1328688,
},
["Contusione Spezzaterra"] = {
1234021,
1235123,
1253268,
1270428,
},
["Environment Test"] = {
1234023,
},
["Portale: Ritorno a Dalaran"] = {
1234038,
},
["DNT Repeatable Event - Dastardly Duos - Firework Tank (Pyro Machine) Death"] = {
1234043,
},
["[DNT] Beam Origin"] = {
1234045,
},
["Terremoto d'Ombra"] = {
1234053,
1234054,
},
["Rivitalizzazione di Mana"] = {
1234059,
1234311,
},
["Urto della Birra"] = {
1234060,
},
["Prole della Birra"] = {
1234064,
1234065,
},
["Cumulo d'Ossa"] = {
1234068,
1276319,
1276498,
1276502,
1276504,
1276506,
1276510,
1278748,
1278749,
1278994,
},
["Mucchio di Carne"] = {
1234070,
},
["Persuasione alla Copertura per Mascotte"] = {
1234072,
},
["Coax Pet Ping (DNT)"] = {
1234075,
1234080,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Teleport (RPS)"] = {
1234076,
},
["Trasparenza del Vuoto"] = {
1234079,
},
["Give Keystone [DNT]"] = {
1234088,
1255973,
},
["[DNT] Cancel Auras + Cancel Convos"] = {
1234092,
},
["[DNT] [AUTOGEN] Add Decor 1118 To Storage"] = {
1234093,
},
["Raccolta Tappeto di Pelle d'Orso di Loch Modan"] = {
1234094,
},
["[DNT] [AUTOGEN] Add Decor 1120 To Storage"] = {
1234095,
},
["[DNT] [AUTOGEN] Add Decor 1121 To Storage"] = {
1234096,
},
["Raccolta Panca di Legno Robusta"] = {
1234097,
},
["[DNT] [AUTOGEN] Add Decor 1123 To Storage"] = {
1234098,
},
["[DNT] Scrying Outline Effect"] = {
1234103,
},
["[DNT] Scrying Outline Target - Friendly"] = {
1234104,
},
["Trasporto Candela Divertente"] = {
1234107,
},
["Candela Divertente"] = {
1234108,
},
["[DNT] Scry Outline Hostile"] = {
1234111,
},
["[DNT] Scrying Outline Target - Hostile"] = {
1234112,
},
["Apparizione Guerriero Worgen"] = {
1234115,
},
["Cupola dell'Avanguardia (Piccola)"] = {
1234122,
},
["Evocazioni del Vuoto"] = {
1234124,
},
["Cupola dell'Avanguardia (Grande)"] = {
1234125,
},
["Raccolta Manta del Mana Completata"] = {
1234190,
},
["Abbandono Raccolta Manta del Mana"] = {
1234191,
},
["Uscita dalla Casa"] = {
1234193,
},
["Mucchio di Funghi"] = {
1234216,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["Calciobomba in Faccia"] = {
1234219,
},
["[DNT] Summon Plants"] = {
1234221,
1234224,
},
["Apparizione Mago Nano"] = {
1234222,
},
["Sacchi Posteriori"] = {
1234223,
},
["Rifornimenti Avariati"] = {
1234233,
1234730,
1234734,
1234738,
1234843,
},
["Distorsione Gravitazionale"] = {
1234242,
},
["Gravità Schiacciante"] = {
1234243,
1234248,
},
["Gravità Negativa"] = {
1234244,
1234249,
1234252,
1248483,
},
["Repeatable Event - Dastardly Duos - Animatronic - Gear Grabbed"] = {
1234245,
},
["Repeatable Event - Dastardly Duos - Animatronic - create gear"] = {
1234246,
},
["Repeatable Event - Dastardly Duos - Animatronic - lose gear"] = {
1234247,
},
["Bonus Multi-Boss"] = {
1234250,
},
["Schiacciato"] = {
1234251,
1244367,
1251019,
1285405,
1285909,
1293730,
},
["Mantenimento Portale"] = {
1234257,
1241593,
},
["Rituale dei Nobili Oscuri"] = {
1234258,
1234259,
1234260,
1247803,
},
["Indicatore Obiettivo"] = {
1234262,
1234302,
},
["Fragilità Cosmica"] = {
1234266,
},
["Smascheramento Illusione"] = {
1234272,
1248257,
},
["Navigazione verso Bel'ameth"] = {
1234276,
},
["[DNT] Artifact Weapon"] = {
1234277,
1263415,
},
["Presentazione Arco"] = {
1234278,
1234280,
1234285,
1248263,
1248264,
},
["Offerta al Pozzo Lunare"] = {
1234279,
1234288,
1248262,
},
["Presentazione Thas'alann"] = {
1234282,
},
["[DNT] Arena Phase Transition - Begin - Transition Blocker"] = {
1234284,
},
["Fermezza degli Alto Monte"] = {
1234286,
1234432,
1234433,
1234434,
1234435,
1234683,
},
["Evocazione: Imperatus"] = {
1234289,
},
["Mantenimento Imperatus"] = {
1234291,
},
["[DNT] Phase Transition - Pt 02c - Fog of War"] = {
1234294,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Pulse (Hufton)"] = {
1234295,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Spell Visual (Hufton)"] = {
1234296,
},
["Intrappolamento del Vuoto"] = {
1234297,
},
["Blaa"] = {
1234300,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Port relative"] = {
1234301,
},
["Dragofalco Ala del Vuoto"] = {
1234303,
},
["Dragofalco Ala di Luce"] = {
1234305,
},
["Disposizione Sprezzante"] = {
1234308,
},
["Detonazione Fotonica"] = {
1234310,
1234316,
1234324,
1234328,
1234579,
1235346,
},
["[DNT] Battlefield Portal Cosmetic"] = {
1234322,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static (Hufton)"] = {
1234330,
},
["Eruzione Mentale"] = {
1234348,
},
["Ispirazione Arcana"] = {
1234351,
1242146,
},
["Io Sono le Mie Cicatrici!"] = {
1234357,
1234358,
1234359,
1234360,
1234361,
1241996,
1242022,
},
["Tocco di Malizia"] = {
1234362,
1234363,
1234364,
1234365,
1234366,
1242992,
1245385,
},
["Accumulo della Tempesta"] = {
1234372,
1234373,
1234374,
1234375,
1234376,
1241854,
1241867,
1241874,
1242524,
1242563,
1242627,
},
["Fuoco dei Drogbar"] = {
1234377,
1234378,
1234379,
1234380,
1234381,
},
["Fiamma del Valhalla"] = {
1234387,
1234388,
1234389,
1234390,
1234391,
},
["Collera di Azshara"] = {
1234392,
1234393,
1234394,
1234395,
1234396,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234407,
1234408,
1234409,
1234410,
1234411,
},
["Magie Instabili"] = {
1234412,
1234413,
1234414,
1234415,
1234416,
1234774,
1234775,
},
["Anime Aquiline"] = {
1234427,
1234428,
1234429,
1234430,
1234431,
1235159,
1235164,
1235209,
1241938,
1242102,
1256316,
},
["Risveglio Catastrofico"] = {
1234438,
},
["Cosmetic - EmoteTalkSubdued"] = {
1234523,
},
["Varco Etereo Vincolato dal Mana"] = {
1234526,
1234692,
},
["[DNT] Arator Attack"] = {
1234528,
},
["Fauce Cosmica"] = {
1234529,
1234533,
1234902,
},
["[DNT] Arator Shield"] = {
1234530,
},
["Eterizzazione"] = {
1234535,
},
["Balzo del Vuoto"] = {
1234538,
1234555,
1248206,
1248207,
},
["Bagliore Dimensionale"] = {
1234539,
1234541,
1234543,
},
["Tormentor Presence [DNT]"] = {
1234544,
},
["Catastrofe Spaccargento"] = {
1234546,
1234550,
1234551,
1235329,
1235332,
1235334,
1235342,
1235343,
1275797,
1275798,
},
["Puntura Fiammante"] = {
1234558,
},
["Raffica Argentea"] = {
1234564,
1235553,
1235617,
1243981,
1243982,
1276210,
1276211,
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
["[DNT] Cancel DoD Stay a While"] = {
1234599,
},
["[DNT] [AUTOGEN] Add Decor 1135 To Storage"] = {
1234600,
},
["[DNT] [AUTOGEN] Add Decor 1136 To Storage"] = {
1234601,
},
["[DNT] [AUTOGEN] Add Decor 1137 To Storage"] = {
1234602,
},
["[DNT] [AUTOGEN] Add Decor 1138 To Storage"] = {
1234603,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bench01.m2 - DUPLICATE do not use"] = {
1234604,
},
["[DNT] [AUTOGEN] Add Decor 1140 To Storage"] = {
1234605,
},
["[DNT] [AUTOGEN] Add Decor 1141 To Storage"] = {
1234606,
},
["[DNT] [AUTOGEN] Add Decor 1142 To Storage"] = {
1234607,
},
["[DNT] [AUTOGEN] Add Decor 1143 To Storage"] = {
1234608,
},
["[DNT] [AUTOGEN] Add Decor 1144 To Storage"] = {
1234609,
},
["[DNT] [AUTOGEN] Add Decor 1145 To Storage"] = {
1234610,
},
["[DNT] [AUTOGEN] Add Decor 1146 To Storage"] = {
1234611,
},
["[DNT] [AUTOGEN] Add Decor 1147 To Storage"] = {
1234612,
},
["[DNT] [AUTOGEN] Add Decor 1148 To Storage"] = {
1234613,
},
["[DNT] [AUTOGEN] Add Decor 1149 To Storage"] = {
1234614,
},
["[DNT] [AUTOGEN] Add Decor 1150 To Storage"] = {
1234615,
},
["[DNT] [AUTOGEN] Add Decor 1151 To Storage"] = {
1234616,
},
["[DNT] [AUTOGEN] Add Decor 1152 To Storage"] = {
1234617,
},
["[DNT] [AUTOGEN] Add Decor 1153 To Storage"] = {
1234619,
},
["[DNT] [AUTOGEN] Add Decor 1154 To Storage"] = {
1234620,
},
["Raccolta Rastrelliera delle Armi Adornata da Terra"] = {
1234621,
},
["[DNT] [AUTOGEN] Add Decor 1156 To Storage"] = {
1234622,
},
["Raccolta Sedia degli Haranir Robusta"] = {
1234623,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Chair01_SitMedium.m2"] = {
1234624,
},
["[DNT] [AUTOGEN] Add Decor 1159 To Storage"] = {
1234625,
},
["[DNT] [AUTOGEN] Add Decor 1160 To Storage"] = {
1234626,
},
["[DNT] [AUTOGEN] Add Decor 1161 To Storage"] = {
1234627,
},
["[DNT] [AUTOGEN] Add Decor 1162 To Storage"] = {
1234628,
},
["[DNT] [AUTOGEN] Add Decor 1163 To Storage"] = {
1234629,
},
["[DNT] [AUTOGEN] Add Decor 1164 To Storage"] = {
1234630,
},
["[DNT] [AUTOGEN] Add Decor 1165 To Storage"] = {
1234631,
},
["[DNT] [AUTOGEN] Add Decor 1166 To Storage"] = {
1234632,
},
["[DNT] [AUTOGEN] Add Decor 1167 To Storage"] = {
1234633,
},
["Raccolta Tappeto di Dazar'alor Rosso"] = {
1234634,
},
["[DNT] [AUTOGEN] Add Decor 1169 To Storage"] = {
1234635,
},
["[DNT] [AUTOGEN] Add Decor 1170 To Storage"] = {
1234636,
},
["[DNT] [AUTOGEN] Add Decor 1171 To Storage"] = {
1234637,
},
["[DNT] [AUTOGEN] Add Decor 1172 To Storage"] = {
1234638,
},
["Raccolta Lanterna di Cantoeterno Gemmata"] = {
1234639,
},
["[DNT] [AUTOGEN] Add Decor 1174 To Storage"] = {
1234640,
},
["[DNT] [AUTOGEN] Add Decor 1175 To Storage"] = {
1234641,
},
["[DNT] [AUTOGEN] Add Decor 1176 To Storage"] = {
1234642,
},
["[DNT] [AUTOGEN] Add Decor 1177 To Storage"] = {
1234643,
},
["[DNT] [AUTOGEN] Add Decor 1178 To Storage"] = {
1234644,
},
["[DNT] [AUTOGEN] Add Decor 1179 To Storage"] = {
1234645,
},
["Raccolta Tappeto di Dazar'alor Blu"] = {
1234646,
},
["[DNT] [AUTOGEN] Add Decor 1181 To Storage"] = {
1234647,
},
["[DNT] [AUTOGEN] Add Decor 1182 To Storage"] = {
1234648,
},
["[DNT] [AUTOGEN] Add Decor 1183 To Storage"] = {
1234649,
},
["[DNT] [AUTOGEN] Add Decor 1184 To Storage"] = {
1234650,
},
["[DNT] [AUTOGEN] Add Decor 1185 To Storage"] = {
1234651,
},
["[DNT] [AUTOGEN] Add Decor 1186 To Storage"] = {
1234652,
},
["[DNT] [AUTOGEN] Add Decor 1187 To Storage"] = {
1234653,
},
["[DNT] [AUTOGEN] Add Decor 1188 To Storage"] = {
1234654,
},
["[DNT] [AUTOGEN] Add Decor 1189 To Storage"] = {
1234655,
},
["[DNT] [AUTOGEN] Add Decor 1190 To Storage"] = {
1234656,
},
["[DNT] [AUTOGEN] Add Decor 1191 To Storage"] = {
1234657,
},
["[DNT] [AUTOGEN] Add Decor 1192 To Storage"] = {
1234658,
},
["[DNT] [AUTOGEN] Add Decor 1193 To Storage"] = {
1234659,
},
["[DNT] [AUTOGEN] Add Decor 1194 To Storage"] = {
1234660,
},
["[DNT] [AUTOGEN] Add Decor 1195 To Storage"] = {
1234661,
},
["[DNT] [AUTOGEN] Add Decor 1196 To Storage"] = {
1234662,
},
["Raccolta Rastrelliera delle Armi degli Zandalari"] = {
1234663,
},
["[DNT] [AUTOGEN] Add Decor 1198 To Storage"] = {
1234664,
},
["[DNT] [AUTOGEN] Add Decor 1199 To Storage"] = {
1234665,
},
["[DNT] [AUTOGEN] Add Decor 1200 To Storage"] = {
1234666,
},
["[DNT] [AUTOGEN] Add Decor 1201 To Storage"] = {
1234667,
},
["[DNT] [AUTOGEN] Add Decor 1202 To Storage"] = {
1234668,
},
["[DNT] [AUTOGEN] Add Decor 1203 To Storage"] = {
1234669,
},
["[DNT] Reset Relics"] = {
1234670,
},
["[DNT] [AUTOGEN] Add Decor 1204 To Storage"] = {
1234672,
},
["[DNT] [AUTOGEN] Add Decor 1205 To Storage"] = {
1234673,
},
["Pilone d'Attacco Etereo"] = {
1234674,
1235599,
},
["[DNT] Alleria + Lothraxion Arrive - Conditional Event"] = {
1234676,
},
["Pilone di Difesa Etereo"] = {
1234678,
1238119,
},
["Brewgarden - Cooking vehicle - Brew [DNT]"] = {
1234679,
1240479,
},
["Brewgarden - Cooking aura - Brew [DNT]"] = {
1234680,
1240480,
},
["Grido Vorace"] = {
1234681,
1235118,
},
["Frammenti del Cristallo Reshii"] = {
1234687,
},
["Lancia del Vincolo d'Ombra"] = {
1234688,
1234705,
1234777,
1234786,
1237877,
},
["Armonizzazione Reshii"] = {
1234690,
},
["Boss Root [DNT]"] = {
1234693,
},
["Schiacciagrano"] = {
1234697,
1240481,
},
["Cieli Avversi"] = {
1234707,
1320787,
},
["Sforzo dei Ren'dorei"] = {
1234710,
},
["Purificazione della Sala"] = {
1234713,
1234733,
1235510,
},
["Antenna Astrale"] = {
1234714,
1239640,
1239641,
},
["Scomparto Reliquia del Gelo Vuoto"] = {
1234716,
},
["No Stealth"] = {
1234721,
},
["Contusione Primordiale"] = {
1234729,
},
["Osmosi del Vuoto"] = {
1234735,
},
["Manovra della Balista"] = {
1234739,
1237386,
1238884,
1238885,
},
["Fungo Marcio"] = {
1234740,
1245569,
},
["Lancio Dardo di Chiarolegno"] = {
1234742,
1238911,
1277655,
1277765,
},
["Apparizione Cesto di Pesci"] = {
1234748,
},
["Contusione Rocciosa"] = {
1234753,
1234773,
1234778,
},
["Boss Body Connection [DNT]"] = {
1234757,
},
["[DNT] Screenshake and Kill Credit"] = {
1234764,
},
["Specializzazione d'Armatura"] = {
1234769,
},
["Schianto Abissale"] = {
1234771,
1234783,
1234787,
1240352,
},
["[DNT] Teleport To Ethereal"] = {
1234776,
},
["Cancel All EABs by Label"] = {
1234779,
},
["[DNT] Phase Transition - Pt 00 - Cover"] = {
1234781,
},
["Terriccio Fertile"] = {
1234782,
1234802,
1253657,
1253669,
},
["Start Trail 01 (DNT)"] = {
1234784,
1305205,
},
["Rinforzo Barriera"] = {
1234788,
},
["[DNT] Phase Transition - Pt 01 - Stun + Sanctuary"] = {
1234789,
},
["Potere dalle Avversità"] = {
1234791,
},
["[DNT] Phase Transition - Pt 02a - Screen Fade + Teleport"] = {
1234794,
},
["[DNT] summon grain"] = {
1234795,
1240482,
},
["Start Talking Head Convo [DNT]"] = {
1234797,
1235021,
1235276,
1235427,
1235660,
1235990,
1236757,
1247599,
1261422,
1261429,
1261437,
},
["[DNT] Phase Transition - Pt 02b - Teleport"] = {
1234798,
},
["[DNT] Phase Transition - Pt 03a - Maintain Vehicle Summon"] = {
1234799,
},
["[DNT] Phase Transition - Pt 03b - Vehicle Summon"] = {
1234801,
},
["Ira Palustre"] = {
1234810,
},
["Strisciante del Vuoto Malvagio"] = {
1234820,
1234821,
},
["Ixthal il Piccolo Osservatore"] = {
1234822,
},
["Follow Trail 02 (DNT)"] = {
1234828,
},
["Cancel Scene 02 (DNT)"] = {
1234829,
},
["[DNT] Salhadaar Random Lines"] = {
1234830,
},
["Housing - Carry Fish Basket"] = {
1234832,
},
["Follow Trail 03 (DNT)"] = {
1234837,
},
["Cancel Scene 03 (DNT)"] = {
1234838,
},
["Sblocco Adeguamento Contenuti"] = {
1234839,
1234840,
},
["[DNT] Warp Stalker Clone"] = {
1234844,
},
["Slancio Seminaluce"] = {
1234850,
1234851,
1234858,
1235373,
1235542,
1235546,
},
["Aspirazione Gravitazionale"] = {
1234853,
1234919,
1234920,
1234923,
},
["Aura Insidiosa"] = {
1234855,
1250695,
},
["Gran Destriero Raggelante della Banshee"] = {
1234859,
},
["Controllo del Vuoto"] = {
1234867,
1234868,
1234869,
1287503,
},
["Motivazione di Mana"] = {
1234871,
},
["[DNT] [AUTOGEN] Add Decor 1216 To Storage"] = {
1234873,
},
["[DNT] [AUTOGEN] Add Decor 1217 To Storage"] = {
1234874,
},
["[DNT] [AUTOGEN] Add Decor 1218 To Storage"] = {
1234875,
},
["[DNT] [AUTOGEN] Add Decor 1219 To Storage"] = {
1234876,
},
["[DNT] [AUTOGEN] Add Decor 1220 To Storage"] = {
1234877,
},
["[DNT] [AUTOGEN] Add Decor 1221 To Storage"] = {
1234878,
},
["[DNT] [AUTOGEN] Add Decor 1222 To Storage"] = {
1234879,
},
["[DNT] [AUTOGEN] Add Decor 1223 To Storage"] = {
1234880,
},
["[DNT] [AUTOGEN] Add Decor 1224 To Storage"] = {
1234881,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Fountain01.m2 - DUPLICATE do not use"] = {
1234882,
},
["[DNT] [AUTOGEN] Add Decor 1226 To Storage"] = {
1234883,
},
["[DNT] [AUTOGEN] Add Decor 1227 To Storage"] = {
1234884,
},
["[DNT] [AUTOGEN] Add Decor 1228 To Storage"] = {
1234885,
},
["[DNT] [AUTOGEN] Add Decor 1229 To Storage"] = {
1234886,
},
["[DNT] [AUTOGEN] Add Decor 1230 To Storage"] = {
1234887,
},
["Collasso del Nexus"] = {
1234906,
},
["Squartamento Dimensionale"] = {
1234907,
},
["[DNT] Traits Changed"] = {
1234909,
},
["[DNT] Phase Transition - Alleria - Jump Charge"] = {
1234911,
},
["Scomparto Reliquia Vile Vuoto"] = {
1234912,
},
["Scomparto Reliquia di Ferro Vuoto"] = {
1234913,
},
["Scomparto Reliquia Fuoco Vuoto"] = {
1234914,
},
["[DNT] Phase Transition Bunny Cosmetiic"] = {
1234916,
},
["Il Vuoto: Creazione"] = {
1234921,
1234925,
},
["Mandato"] = {
1234922,
},
["[DNT]Grain Smash Aura Stacks"] = {
1234926,
1240476,
},
["Brewgarden - Cooking vehicle - Brew - Stove [DNT]"] = {
1234928,
1240475,
},
["Brewgarden - Cooking aura - Brew - Stove [DNT]"] = {
1234929,
1240474,
},
["[DNT] [AUTOGEN] Add Decor 1231 To Storage"] = {
1234930,
},
["[DNT] [AUTOGEN] Add Decor 1232 To Storage"] = {
1234931,
},
["[DNT] [AUTOGEN] Add Decor 1233 To Storage"] = {
1234932,
},
["[DNT] [AUTOGEN] Add Decor 1234 To Storage"] = {
1234933,
},
["[DNT] [AUTOGEN] Add Decor 1235 To Storage"] = {
1234934,
},
["[DNT] [AUTOGEN] Add Decor 1236 To Storage"] = {
1234935,
},
["Essenza Feroce"] = {
1234939,
},
["Stove - Red [DNT]"] = {
1234943,
1240469,
},
["Stove - Yellow [DNT]"] = {
1234944,
1240470,
},
["Stove - Green [DNT]"] = {
1234945,
1240471,
},
["Presenza Putrida"] = {
1234947,
},
["Stove - Neutral / off [DNT]"] = {
1234950,
1240472,
},
["[DNT] I'm a Leader"] = {
1234953,
},
["[DNT] Arator Anim Replacement"] = {
1234956,
},
["[DNT] Arcane Javelin"] = {
1234966,
},
["Fortificazione Eterea"] = {
1234969,
},
["Cancel Unfriendly Skies [DNT]"] = {
1234970,
},
["Grrloc Grandioso"] = {
1234971,
},
["[DNT] Work"] = {
1234974,
},
["[DNT] Run In Progress"] = {
1234982,
},
["[DNT] Summon Followers - Tourist (default)"] = {
1234986,
},
["Nucleo del Vuoto Adamantino"] = {
1234996,
1239221,
1239233,
1239234,
},
["Bind"] = {
1235008,
},
["[DNT] Legion Remix Start"] = {
1235009,
},
["Aggiunta Punticina di Luppolo"] = {
1235019,
1240484,
},
["Trinceramento"] = {
1235022,
},
["[DNT] End Run"] = {
1235025,
1315703,
},
["Cosmetic Portal Back Piece [DNT]"] = {
1235036,
},
["Misure Ingegnose"] = {
1235037,
1235065,
1235066,
1235067,
1235072,
1235075,
1235076,
1253185,
1253193,
1253194,
},
["Mano Destra Insanguinata"] = {
1235038,
},
["[DNT] Return to Sagehold"] = {
1235039,
},
["Leave NPE Confirm (DNT)"] = {
1235040,
},
["Play Movie, Load (DNT)"] = {
1235041,
1235059,
1238030,
1238031,
},
["Postura Inflessibile"] = {
1235047,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Lama dalla Punta d'Animum"] = {
1235055,
},
["Armatura Contaminata d'Animum"] = {
1235060,
},
["[DNT] Shatter Fates"] = {
1235069,
},
["Navale"] = {
1235081,
},
["[DNT] Ability Cover"] = {
1235098,
},
["Forniture Traboccanti"] = {
1235105,
},
["[DNT]Soulfire Convergence"] = {
1235112,
1245008,
},
["Volteggio Reshii"] = {
1235114,
1238981,
1238982,
},
["Grido Vigoroso"] = {
1235125,
1235127,
},
["Contusione Trafiggiossa"] = {
1235129,
1235192,
},
["Schegge del Vuoto"] = {
1235130,
1235136,
1266647,
1266648,
},
["Terremoto Radicale"] = {
1235131,
1235135,
1235142,
},
["Eruzione Radicale"] = {
1235134,
},
["Clava da Guerra"] = {
1235144,
1235177,
1235199,
1276514,
},
["[DNT] [AUTOGEN] Add Decor 1241 To Storage"] = {
1235145,
},
["[DNT] [AUTOGEN] Add Decor 1242 To Storage"] = {
1235146,
},
["[DNT] [AUTOGEN] Add Decor 1243 To Storage"] = {
1235147,
},
["Deposito Pretzel"] = {
1235482,
1236218,
1240520,
1240523,
},
["[DNT] [AUTOGEN] Add Decor 1244 To Storage"] = {
1235148,
},
["Manipolazione dell'Oblio"] = {
1235149,
},
["Glasses Test [DNT]"] = {
1235160,
},
["Start Conversation: Ch 2 Q01 Innkeeper [DNT]"] = {
1235166,
},
["Evocazione: Granchi Radicali"] = {
1235168,
},
["1237974"] = {
1235169,
},
["Benedizione di Jan'alai"] = {
1235170,
1235186,
1235508,
},
["Crescita Antica"] = {
1235171,
1235175,
},
["Radigranchio"] = {
1235172,
},
["[DNT] Light Barrier Aura"] = {
1235174,
},
["Stato Etereo"] = {
1235176,
},
["Colpito dal Vuoto"] = {
1235182,
},
["Abbandono Veicolo (0,3 s)"] = {
1235184,
},
["<DNT> Fire Particles"] = {
1235185,
},
["Assimilazione di Mana"] = {
1235189,
1235191,
1235222,
1235223,
1235233,
1235235,
1247156,
},
["Tracking Aura - Participating In Scenario [DNT]"] = {
1235194,
1240297,
},
["[DNT] Ethereal Sparks"] = {
1235195,
},
["Raccolta Tappeto da Pavimento Elfico Circolare"] = {
1235196,
},
["Raccolta Tappeto da Pavimento Elfico Rettangolare"] = {
1235197,
},
["[DNT] [AUTOGEN] Add Decor 1247 To Storage"] = {
1235198,
},
["Cometa del Vuoto"] = {
1235200,
1235201,
1235202,
1249141,
1270866,
1270868,
1270869,
},
["Scelta dell'Ombra"] = {
1235211,
},
["[DNT] Warping Wise Teleport"] = {
1235215,
1251219,
1251220,
1251221,
1251222,
1251223,
1251224,
1251225,
1251226,
1251227,
},
["Abbraccio della Vincolatrice d'Anime"] = {
1235218,
1235425,
1235633,
},
["[DNT] Landing Slowfall"] = {
1235220,
},
["Filamento dell'Anomalia"] = {
1235221,
1235238,
1235239,
1235485,
},
["Amuleto dell'Ira Incessante"] = {
1235225,
1235946,
},
["Evocazione: Anomalia del Pescatore"] = {
1235228,
},
["Dissoluzione nel Vuoto Cosmico"] = {
1235229,
},
["Sorpresa del Pacchetto dell'Avventuriero di Khaz Algar"] = {
1235243,
},
["Start Conversation: Q02 Quest Accept [DNT]"] = {
1235247,
},
["<DNT> Target of Halazzi"] = {
1235248,
1235588,
},
["Assalto della Lince"] = {
1235250,
},
["Scatto Fasico"] = {
1235256,
1235259,
1235260,
1235267,
1235268,
1235269,
1235281,
},
["Set: Completo Profetico del Grande Maestro"] = {
1235265,
},
["Grida di un Cielo Dimenticato"] = {
1235272,
},
["[DNT] Falling"] = {
1235274,
1235275,
1320228,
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
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] [AUTOGEN] Add Decor 1251 To Storage"] = {
1235287,
},
["Raccolta Ruota Idraulica dei Tauren"] = {
1235288,
},
["[DNT] Frayed Thread Burst"] = {
1235289,
},
["Simulacro della Creazione"] = {
1235290,
},
["Bag of Brewfest Merchandise [PH]"] = {
1235292,
1235293,
1235294,
1266436,
1266437,
1266438,
},
["[DNT] Void Portal"] = {
1235295,
1237041,
1239565,
},
["Spine dei Drust"] = {
1235297,
1235298,
1242781,
1242791,
},
["Anima Purificata di Dalaran"] = {
1235300,
},
["Peso della Colpa"] = {
1235301,
1269937,
},
["Cancello Ombroso"] = {
1235302,
1235463,
1235466,
1235467,
},
["Abbraccio dell'Aralda"] = {
1235303,
1235468,
1243348,
},
["Servizio Zuppa"] = {
1235314,
1240306,
},
["Servizio Pretzel"] = {
1235315,
1235668,
1240303,
1240545,
},
["Il Cliente Vuole una Zuppa"] = {
1235319,
1240308,
},
["Il Cliente Vuole un Pretzel"] = {
1235323,
1235667,
1240309,
1240544,
},
["Strillo Distraente"] = {
1235326,
},
["Bocciolo di Aquarius"] = {
1235333,
},
["Phase Transition None"] = {
1235338,
},
["Hagar Stay Awhile Heard [DNT]"] = {
1235350,
},
["RP Chat Bubble on Hagar [DNT]"] = {
1235352,
},
["Sigillo della Caccia Cosmica"] = {
1235360,
},
["Missione Esplosiva - Mappa di Scelta della Zona"] = {
1235365,
},
["Prigione Cosmica"] = {
1235370,
},
["Trasporto Scheggia di Beladar"] = {
1235374,
},
["[DNT] Conditional Test"] = {
1235375,
},
["[DNT] Treasure Spawn"] = {
1235376,
1235377,
1269523,
1269524,
},
["Pazienza Ricompensata"] = {
1235378,
1269521,
},
["[DNT] Patiently Rewarded"] = {
1235380,
1269522,
},
["[DNT] Test Cancel"] = {
1235381,
},
["Frusta Mistica di Naazindhri"] = {
1235387,
1239809,
1239810,
},
["Ethereal Seamless Transfer Screen Effect (DNT)"] = {
1235389,
1249575,
},
["Portata Ombrale"] = {
1235397,
},
["Visuali Slegate"] = {
1235398,
},
["Pupazzo di Neve Gioioso"] = {
1235401,
},
["Ossa Trafitte"] = {
1235405,
},
["Evocazione: Regalo"] = {
1235406,
},
["Grazia Reshii"] = {
1235409,
1254904,
1254905,
1254906,
},
["Silkworm Phase Transition Trigger [DNT]"] = {
1235410,
},
["Posizionamento Stella Polare"] = {
1235412,
},
["Evocazione: Regalo Dispettoso"] = {
1235417,
},
["Silkworm Body Anim Override [DNT]"] = {
1235418,
},
["Pozzo Tetro"] = {
1235419,
1282027,
1282028,
},
["[DNT] [AUTOGEN] Add Decor 1255 To Storage"] = {
1235428,
},
["[DNT] [AUTOGEN] Add Decor 1256 To Storage"] = {
1235429,
},
["[DNT] [AUTOGEN] Add Decor 1257 To Storage"] = {
1235430,
},
["Raccolta Tavolo Rettangolare di Cavafonda"] = {
1235431,
},
["[DNT] [AUTOGEN] Add Decor 1259 To Storage"] = {
1235432,
},
["[DNT] [AUTOGEN] Add Decor 1260 To Storage"] = {
1235433,
},
["[DNT] [AUTOGEN] Add Decor 1261 To Storage"] = {
1235434,
},
["[DNT] [AUTOGEN] Add Decor 1262 To Storage"] = {
1235435,
},
["[DNT] [AUTOGEN] Add Decor 1263 To Storage"] = {
1235436,
},
["[DNT] [AUTOGEN] Add Decor 1264 To Storage"] = {
1235437,
},
["[DNT] [AUTOGEN] Add Decor 1265 To Storage"] = {
1235438,
},
["[DNT] [AUTOGEN] Add Decor 1266 To Storage"] = {
1235439,
},
["Raccolta Scrivania Sfarzosa del Capo del Cartello"] = {
1235440,
},
["[DNT] [AUTOGEN] Add Decor 1268 To Storage"] = {
1235441,
},
["[DNT] [AUTOGEN] Add Decor 1269 To Storage"] = {
1235442,
},
["[DNT] [AUTOGEN] Add Decor 1270 To Storage"] = {
1235443,
},
["[DNT] [AUTOGEN] Add Decor 1271 To Storage"] = {
1235444,
},
["[DNT] [AUTOGEN] Add Decor 1272 To Storage"] = {
1235445,
},
["Raccolta Tappeto Zebrato"] = {
1235446,
},
["[DNT] [AUTOGEN] Add Decor 1274 To Storage"] = {
1235447,
},
["[DNT] [AUTOGEN] Add Decor 1275 To Storage"] = {
1235448,
},
["[DNT] [AUTOGEN] Add Decor 1276 To Storage"] = {
1235449,
},
["[DNT] [AUTOGEN] Add Decor 1277 To Storage"] = {
1235450,
},
["[DNT] [AUTOGEN] Add Decor 1278 To Storage"] = {
1235451,
},
["[DNT] [AUTOGEN] Add Decor 1279 To Storage"] = {
1235452,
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
["Trigger for Liadrin Moment [DNT]"] = {
1235458,
},
["Trigger for Shandris Moment [DNT]"] = {
1235459,
},
["Trigger for Thalyssra Moment [DNT]"] = {
1235460,
},
["Trigger for Umbric Moment [DNT]"] = {
1235461,
},
["Void Beam to Arator + Umbric [DNT]"] = {
1235462,
},
["Deposito Birra"] = {
1235475,
1236298,
1240541,
1240543,
},
["Deposito Zuppa"] = {
1235478,
1236295,
1240516,
1240518,
},
["Zuppa"] = {
1235479,
1236296,
1240517,
1240519,
},
["[DNT] Dummy Aura - Soup Obtained"] = {
1235480,
1240305,
},
["[DNT] Dummy Aura - Pretzel Obtained"] = {
1235481,
1235669,
1240304,
1240547,
},
["Pretzel"] = {
1235483,
1236219,
1240521,
1240522,
},
["Bolla in Bocciolo"] = {
1235484,
},
["Brewgarden Completed [DNT]"] = {
1235489,
1239873,
},
["Getto Astrofisico"] = {
1235490,
1235491,
1237089,
1237097,
1237098,
},
["[DNT] Remix Intro Complete"] = {
1235495,
},
["Nascosto nel Cespuglio"] = {
1235496,
},
["Nucleo del Divoratore"] = {
1235500,
1236691,
},
["Seamless Transfer (DNT)"] = {
1235501,
1235502,
},
["<DNT> Jan'alai visibility"] = {
1235505,
},
["Chiome Folte"] = {
1235509,
1265395,
},
["Aquila delle Nevi di Alto Monte"] = {
1235513,
},
["[DNT] [AUTOGEN] Add Decor 1286 To Storage"] = {
1235515,
},
["[DNT] [AUTOGEN] Add Decor 1287 To Storage"] = {
1235516,
},
["[DNT] [AUTOGEN] Add Decor 1288 To Storage"] = {
1235517,
},
["[DNT] [AUTOGEN] Add Decor 1289 To Storage"] = {
1235518,
},
["[DNT] [AUTOGEN] Add Decor 1290 To Storage"] = {
1235519,
},
["[DNT] [AUTOGEN] Add Decor 1291 To Storage"] = {
1235520,
},
["Raccolta Mulino a Vento dei Tauren"] = {
1235521,
},
["[DNT] [AUTOGEN] Add Decor 1293 To Storage"] = {
1235522,
},
["[DNT] [AUTOGEN] Add Decor 1294 To Storage"] = {
1235523,
},
["[DNT] [AUTOGEN] Add Decor 1295 To Storage"] = {
1235524,
},
["[DNT] [AUTOGEN] Add Decor 1296 To Storage"] = {
1235525,
},
["[DNT] [AUTOGEN] Add Decor 1297 To Storage"] = {
1235526,
},
["Marchio dell'Ira"] = {
1235527,
},
["Aggiunta Luppolo"] = {
1235528,
1235547,
1240483,
1240488,
},
["Interruzione Aggiunta Luppolo"] = {
1235532,
1240486,
},
["[DNT] Devour Broker"] = {
1235533,
1235558,
1235559,
},
["Stacks of Hops [DNT]"] = {
1235534,
1240485,
},
["Modulazione Fase"] = {
1235535,
1235578,
1235580,
1246807,
1249482,
1249679,
},
["Aggiunta Pizzico di Luppolo"] = {
1235540,
1240493,
},
["Regolazione Fase"] = {
1235541,
1235543,
1235573,
1235575,
1246329,
},
["Tormento Glaciale"] = {
1235548,
1235549,
},
["Proiettore Perfido"] = {
1235557,
1235566,
1244444,
1244636,
},
["Select Chip [DNT]"] = {
1235560,
},
["Select Candy [DNT]"] = {
1235561,
},
["Reset Selection [DNT]"] = {
1235562,
},
["Raggio di Fiordiluce"] = {
1235564,
1235574,
1235577,
},
["Phase Conduit - Phase"] = {
1235569,
},
["Portale: Distretto degli Alloggi dell'Orda"] = {
1235590,
1288632,
},
["Portale: Distretto degli Alloggi dell'Alleanza"] = {
1235595,
1288631,
},
["Benedizione di Akil'zon"] = {
1235600,
1235602,
1235605,
},
["Trigger for Lor'themar Moment [DNT]"] = {
1235603,
},
["Canalizzazione Vigore di Akil'zon"] = {
1235609,
},
["[DNT] Broker Glow"] = {
1235612,
},
["Caccia Implacabile"] = {
1235614,
},
["Dardo di Luce"] = {
1235616,
1238063,
1263697,
},
["Canalizzazione Vigore di Halazzi"] = {
1235618,
},
["Canalizzazione Vigore di Jan'alai"] = {
1235619,
},
["Eruzione della Singolarità"] = {
1235622,
1235624,
1235631,
},
["Burrasca Furente"] = {
1235623,
1235625,
1235635,
1235638,
1235641,
1270809,
1296649,
},
["Occhio Nero"] = {
1235630,
1236654,
},
["Cosmetic Boxes [DNT]"] = {
1235637,
1235661,
1236665,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Sound Squisher"] = {
1235639,
},
["Lamarovo"] = {
1235640,
1235642,
1235865,
1238066,
1238071,
1238076,
1261276,
1261301,
},
["[DNT] [AUTOGEN] Add Decor 1307 To Storage"] = {
1235647,
},
["[DNT] [AUTOGEN] Add Decor 1308 To Storage"] = {
1235648,
},
["[DNT] [AUTOGEN] Add Decor 1309 To Storage"] = {
1235649,
},
["[DNT] [AUTOGEN] Add Decor 1310 To Storage"] = {
1235650,
},
["[DNT] [AUTOGEN] Add Decor 1311 To Storage"] = {
1235651,
},
["[DNT] [AUTOGEN] Add Decor 1312 To Storage"] = {
1235652,
},
["[DNT] [AUTOGEN] Add Decor 1313 To Storage"] = {
1235653,
},
["[DNT] [AUTOGEN] Add Decor 1314 To Storage"] = {
1235654,
},
["[DNT] [AUTOGEN] Add Decor 1315 To Storage"] = {
1235655,
},
["Fanatismo Accecante"] = {
1235659,
},
["[DNT] Guide"] = {
1235662,
},
["Alliance Wagon Decoration [DNT]"] = {
1235663,
},
["Rilascio Pretzel"] = {
1235671,
1236300,
1240546,
},
["Serving Tutorial - Plate Visual [DNT]"] = {
1235672,
},
["Mondo Spezzato"] = {
1235674,
1236617,
1237080,
1238165,
1238303,
1242647,
1242650,
},
["[DNT] Space Weather"] = {
1235676,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static, Large (Hufton)"] = {
1235679,
},
["Gloria della Caccia Interminabile"] = {
1235683,
1235685,
},
["Presenza del Domanaar"] = {
1235686,
1235691,
},
["[DNT] Dummy Aura - Pretzel Cooking Table"] = {
1235687,
1240502,
},
["Fatica del Domanaar"] = {
1235688,
},
["Phase Diving - Tutorial - On Quest Accept - Event"] = {
1235690,
},
["Set: Collezione Piumata dell'Arcimago"] = {
1235693,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Set: Collezione Piumata del Profeta"] = {
1235696,
},
["Impostazione Energia 10%"] = {
1235701,
},
["Caricamento Avviso"] = {
1235709,
},
["Lavorazione dell'Impasto"] = {
1235710,
},
["Interruzione Lavorazione Impasto"] = {
1235711,
},
["[DNT] [AUTOGEN] Add Decor 1317 To Storage"] = {
1235712,
},
["[DNT] [AUTOGEN] Add Decor 1318 To Storage"] = {
1235713,
},
["[DNT] [AUTOGEN] Add Decor 1319 To Storage"] = {
1235714,
},
["[DNT] [AUTOGEN] Add Decor 1320 To Storage"] = {
1235715,
},
["[DNT] [AUTOGEN] Add Decor 1321 To Storage"] = {
1235716,
},
["[DNT] [AUTOGEN] Add Decor 1322 To Storage"] = {
1235717,
},
["[DNT] [AUTOGEN] Add Decor 1323 To Storage"] = {
1235718,
},
["[DNT] [AUTOGEN] Add Decor 1324 To Storage"] = {
1235719,
},
["[DNT] [AUTOGEN] Add Decor 1325 To Storage"] = {
1235720,
},
["[DNT] [AUTOGEN] Add Decor 1326 To Storage"] = {
1235721,
},
["La Vacuità"] = {
1235722,
1235746,
1235747,
},
["[DNT] [AUTOGEN] Add Decor 1327 To Storage"] = {
1235723,
},
["[DNT] [AUTOGEN] Add Decor 1328 To Storage"] = {
1235724,
},
["Raccolta Dormeuse Foderata Elegante"] = {
1235725,
},
["Adding Hops [DNT]"] = {
1235727,
},
["Gonfio di Luce"] = {
1235729,
},
["Orweyna Stay Awhile Heard [DNT]"] = {
1235732,
},
["Caduta dall'Asteroide"] = {
1235740,
1235742,
},
["Magister Token Turn-In [DNT]"] = {
1235741,
},
["Crescita Eccessiva della Fioritura di Luce"] = {
1235751,
1235752,
},
["Blood Knight Token Turn-In [DNT]"] = {
1235753,
},
["Farstrider Token Turn-In [DNT]"] = {
1235754,
},
["Shadow Token Turn-In [DNT]"] = {
1235755,
},
["Spedizione delle Corse nel Tempo casuale (Legion)"] = {
1235756,
},
["Pressione Galattica"] = {
1235757,
1235760,
1235761,
1235776,
1235813,
},
["[DNT] Loot"] = {
1235758,
1295268,
},
["Tavola Profonda del Grande Maestro"] = {
1235763,
},
["Arcane Bombardment - Ping Bridge Enemy [DNT]"] = {
1235768,
},
["Pilone Eterico"] = {
1235778,
1235780,
1235821,
1235835,
},
["Aggiunta Manciata di Luppolo"] = {
1235781,
1240494,
},
["Spinafredda Frantumante"] = {
1235783,
1235786,
1235792,
1235795,
},
["Innesto d'Ombra"] = {
1235785,
1250729,
1258365,
1259176,
1264202,
1280558,
1281835,
1281836,
1281844,
1281848,
1281849,
1281853,
1281885,
1281886,
1281888,
1281889,
1281890,
1281891,
1281896,
1281899,
1281902,
1281903,
1281953,
1281956,
1281958,
1287191,
1287221,
1294504,
1310314,
},
["[DNT]Generic Power Bar Color - Revendreth/Anima"] = {
1235789,
},
["11.2 Delves - Kobolds01 - V04 - Funny Candle: Cancel Aura (Hufton)"] = {
1235791,
},
["[DNT] Defeat Devourers"] = {
1235794,
},
["Fenditura di Plasma"] = {
1235798,
},
["Anello della Difesa"] = {
1235799,
},
["Vitalità Arcana"] = {
1235801,
1235804,
},
["Tavola Regale del Grande Maestro"] = {
1235803,
},
["Tavola Fumosa del Grande Maestro"] = {
1235806,
},
["Terra Bruciata dalla Luce"] = {
1235814,
1235828,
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
["Add Load Need [DNT]"] = {
1235824,
},
["Comando dello Squadrone"] = {
1235843,
1237036,
1237081,
1252613,
1260745,
1261393,
1261395,
},
["Impastamento"] = {
1235845,
1240514,
},
["Lavorazione Impasto"] = {
1235846,
1240507,
},
["[DNT] Dummy Aura - Kneading complete"] = {
1235847,
1240506,
},
["Torcia del Desertico"] = {
1235848,
},
["[DNT] Sleep"] = {
1235850,
1235855,
1319415,
},
["[DNT] SitGround"] = {
1235852,
},
["Aggiunta Sale"] = {
1235857,
1240505,
},
["Cottura Impasto"] = {
1235860,
1240504,
},
["Schieramento Difesa"] = {
1235861,
1236102,
1236104,
1236106,
1236107,
1244474,
1246183,
1246186,
1246188,
1246191,
1246192,
1246193,
1246194,
1246195,
1246196,
1246197,
1246198,
1246199,
1246200,
1246201,
1248298,
1248299,
1248300,
1248301,
1248302,
1251496,
1251521,
1251527,
1272166,
1272167,
1272168,
1272169,
1272170,
1272171,
1272172,
1272173,
1272174,
1272456,
1272457,
1272465,
1272467,
1272469,
1272470,
1272697,
1272738,
1272740,
1272759,
1272760,
1282442,
},
["[DNT] - Destroy Item & remove auras - Pretzel Bag"] = {
1235863,
1240503,
},
["Mescolatura Pentola"] = {
1235866,
1235867,
1240525,
1240529,
},
["Interruzione Mescolatura"] = {
1235868,
1240535,
},
["Caos Melmoso"] = {
1235872,
1235874,
1235876,
},
["Stacks of Stirs [DNT]"] = {
1235873,
1240524,
},
["Mescolatura in Senso Antiorario"] = {
1235875,
1240526,
},
["[DNT] Dummy Aura - Blue"] = {
1235877,
1240527,
},
["[DNT] Dummy Aura - Red"] = {
1235878,
1240528,
},
["Mescolatura in Senso Orario"] = {
1235881,
1240534,
},
["[DNT] Artifact Choice Simulacrum Conversation"] = {
1235933,
},
["Condensed Void Energy [DNT]"] = {
1235942,
},
["[DNT] Lobotomize Followers"] = {
1235947,
},
["Cancel Condensed Void Energy [DNT]"] = {
1235953,
},
["Mage Spellslinger 11.2 Class Set 2pc"] = {
1235959,
},
["Void Lure EAB - For Boss Summon [DNT]"] = {
1235961,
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
["Barricata della Luce"] = {
1235968,
1244096,
},
["Barriera del Vuoto Vendicativa"] = {
1235973,
},
["Cane nel Cestino"] = {
1235978,
},
["Movimento dello Schermo (Entro 40 m)"] = {
1235979,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Dome - Sound Squisher"] = {
1235984,
1329330,
1329371,
1329377,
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
["Schieramento Difese"] = {
1236096,
1236113,
1236114,
1236117,
},
["Incantamento Arma - Maestria Arcana"] = {
1236097,
},
["Ornamento Illusorio - Luce Fiorente"] = {
1236098,
1236743,
1291455,
1291459,
},
["Ornamento Illusorio - Abbraccio della Natura"] = {
1236099,
1236744,
1291464,
1291466,
},
["Ornamento Illusorio - Toccato dal Vuoto"] = {
1236100,
1236745,
1291460,
1291465,
},
["Dardi Caricati"] = {
1236108,
1236109,
1236110,
1241244,
},
["Dardi Cauterizzanti"] = {
1236115,
1236118,
1236122,
1241245,
},
["[DNT] - Destroy Item & remove auras - Soup Bag"] = {
1236120,
1236293,
1240531,
1240532,
},
["Catena Critica"] = {
1236123,
1236142,
1236272,
1241246,
},
["Scoppio di Scintille"] = {
1236124,
1236144,
1236273,
1236936,
1241251,
},
["Espulsione dell'Anima"] = {
1236127,
},
["Corrente Elettrica"] = {
1236129,
1236148,
1236276,
1236937,
1236961,
1241243,
},
["Lingue di Sanctuarium"] = {
1236133,
},
["Light Portal Visual [DNT]"] = {
1236171,
},
["Schiacciamento Galattico"] = {
1236178,
1236184,
1236187,
1236199,
1236202,
1236203,
1236206,
},
["Trasferimento Seme"] = {
1236180,
},
["Runa della Forza Esplosiva"] = {
1236192,
1236201,
},
["Brewgarden Cooking Tutorial Ingredient removal - pretzel [DNT]"] = {
1236195,
1240511,
},
["Brewgarden Cooking Tutorial Ingredient removal - soup [DNT]"] = {
1236197,
1240512,
},
["Brewgarden Cooking Tutorial Ingredient removal - brew [DNT]"] = {
1236198,
1240513,
},
["Character Set Up (DNT)"] = {
1236208,
},
["Ride Wagon [DNT]"] = {
1236210,
},
["Volo Galattico"] = {
1236213,
1236230,
1239538,
1252823,
1260268,
1260355,
},
["Alleria Ventolesto"] = {
1236216,
1241842,
1279163,
1279170,
1279171,
1282498,
},
["Repulsore Arcano"] = {
1236228,
1236229,
},
["Distorsione Temporale Inferiore"] = {
1236231,
1260277,
},
["Balzo Frangidune"] = {
1236244,
1236247,
1236251,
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
1236992,
},
["Fendente Vorpal"] = {
1236256,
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
["Scivolamento e Slittamento"] = {
1236274,
},
["Step 3 Cancel Auras for Boss Fight [DNT]"] = {
1236288,
1252660,
},
["Rilascio Zuppa"] = {
1236301,
},
["Kill Credit - puzzle 1 - solved [DNT]"] = {
1236303,
},
["Set: Completo dei Contrabbandieri Bracescura"] = {
1236309,
},
["Apply RPE Walking (DNT)"] = {
1236321,
},
["Runa della Stasi"] = {
1236322,
1236575,
},
["Canalizzazione Vigore di Nalorakk"] = {
1236325,
},
["Visualizza l'Avventura Successiva"] = {
1236329,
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
["[DNT]Frost Cosmetic Missiles"] = {
1236341,
1236344,
},
["Preparazione all'Assalto"] = {
1236342,
},
["Aggancio Investigatore Portuale"] = {
1236346,
},
["Benedizione di Nalorakk"] = {
1236349,
1236351,
},
["Void Power Shard Released Visuals - COSMETIC"] = {
1236350,
1237242,
},
["Q04a - Distance Tracker (Periodic)/Detector Quest - Area Aura [DNT]"] = {
1236352,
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
1237201,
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
["Rinvigorimento Alleato"] = {
1236386,
},
["Protezione della Barriera"] = {
1236388,
1236561,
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
1238285,
},
["Shaman Farseer 11.2 Class Set 4pc"] = {
1236407,
},
["Shaman Stormbringer 11.2 Class Set 2pc"] = {
1236408,
},
["Shaman Stormbringer 11.2 Class Set 4pc"] = {
1236409,
1238156,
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
["Verga Runica di Rame Rifulgente"] = {
1236486,
},
["Verga Runica d'Argento Brillante"] = {
1236487,
},
["Verga Runica di Torio Abbagliante"] = {
1236488,
},
["Bacchetta del Plasmamagie Thalassiano"] = {
1236489,
},
["Granfocus del Magistro"] = {
1236490,
},
["Olio di Fenice Thalassiano"] = {
1236491,
1237006,
1237008,
},
["Olio dell'Alba"] = {
1236492,
1237001,
1237002,
1237014,
1237016,
},
["Affinatura Incantata da Contrabbandiere"] = {
1236493,
1237003,
1237004,
1237009,
1237010,
1237012,
1237013,
},
["Soffio Cosmico"] = {
1236497,
1236548,
1251624,
},
["Cittadella Buferion"] = {
1236498,
},
["[DNT] [AUTOGEN] Add Decor 1351 To Storage"] = {
1236500,
},
["[DNT] [AUTOGEN] Add Decor 1352 To Storage"] = {
1236501,
},
["[DNT] [AUTOGEN] Add Decor 1353 To Storage"] = {
1236502,
},
["[DNT] [AUTOGEN] Add Decor 1354 To Storage"] = {
1236503,
},
["[DNT] [AUTOGEN] Add Decor 1355 To Storage"] = {
1236504,
},
["Raccolta Tavolo in Mandorlo Elegante"] = {
1236505,
},
["Aggancio Investigatore Portuale 2"] = {
1236506,
},
["Blood Elf - Hold Scroll [DNT]"] = {
1236507,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["[DNT] Add to Scenario Defense"] = {
1236535,
},
["Vilindividuazione"] = {
1236550,
1238072,
},
["Ammantato nel Vuoto"] = {
1236551,
},
["[DNT] Cosmic Void Warning"] = {
1236552,
},
["Vilsensi"] = {
1236553,
},
["[DNT] Ping Weak Spot"] = {
1236554,
},
["Dissoluzione nel Vuoto Cosmico + Puf"] = {
1236555,
1247918,
},
["<DNT> Explosion Visual"] = {
1236562,
},
["Pelliccia Brizzolata"] = {
1236564,
},
["Zoccoli Celeri"] = {
1236565,
},
["Possesso Anim"] = {
1236569,
},
["Baluardo Arcano"] = {
1236572,
1260783,
1293661,
1293677,
},
["Q04a - Area - Rift of Aln - Summon En'liahn [DNT]"] = {
1236577,
},
["[DNT] Phase Diving Interactible"] = {
1236585,
},
["Eruzione Ingorda"] = {
1236586,
1236638,
1239791,
1239794,
1243310,
},
["[DNT]Container Spawn Visual"] = {
1236588,
},
["Pozione del Rinvigorimento di Base"] = {
1236590,
},
["Apparizione Armadio Piccolo 1"] = {
1236595,
1236596,
},
["Rigenerazione Arcana"] = {
1236600,
},
["Generic - Test Mount - Gearglider Player Standing Position"] = {
1236604,
},
["Generic - Test Mount - Kah, Legend of the Deep Player Position"] = {
1236606,
},
["Trasporto Libri"] = {
1236611,
},
["Argento e Vuoto"] = {
1236612,
1236621,
},
["Dimostrazione di Potere"] = {
1236614,
1236615,
},
["Summon Bruvk (DNT)"] = {
1236619,
1236620,
},
["Mini R4D4R D3L T3S0R-0"] = {
1236623,
1236625,
},
["Lancio Zucche"] = {
1236628,
1236629,
},
["[DNT] Wind Tunnel - Marker 01"] = {
1236630,
},
["[DNT] Wind Tunnel - Marker 02"] = {
1236632,
},
["[DNT] Wind Tunnel - Marker 03"] = {
1236633,
},
["[DNT] Wind Tunnel - Marker 04"] = {
1236634,
},
["[DNT] Wind Tunnel - Marker 05"] = {
1236635,
},
["[DNT] Wind Tunnel - Marker 06"] = {
1236636,
},
["[DNT] Wind Tunnel - Marker 07"] = {
1236637,
},
["[DNT]Telekinetic Toss"] = {
1236639,
},
["Dono di Elune"] = {
1236644,
1249464,
},
["Reliquia della Liberazione"] = {
1236645,
},
["Collector Energy Progress 01"] = {
1236646,
},
["[DNT]Telekinetic Onslaught"] = {
1236649,
1236682,
1236751,
1236752,
1236753,
1236755,
},
["Radici di Spinarossa"] = {
1236650,
1236658,
1236695,
1236696,
1236717,
1236987,
1237021,
1237330,
1258814,
1259362,
1259364,
1259365,
},
["Set: Completo dei Contrabbandieri Velerosse"] = {
1236651,
},
["[DNT] Health Tracker Aura"] = {
1236653,
},
["Collasso dello Squarcio"] = {
1236657,
},
["Invio a Casa"] = {
1236659,
1237589,
1299512,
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
["Horde Wagon Decoration [DNT]"] = {
1236664,
},
["Summon Pumpkin (DNT)"] = {
1236666,
},
["Fatto Prigioniero"] = {
1236668,
1239676,
},
["Devastazione Furente"] = {
1236671,
},
["[DNT]Erupting Torment"] = {
1236674,
},
["Set: Completo da Pescatore di Acquaferma"] = {
1236676,
},
["Push Loot - Sermon Item [DNT]"] = {
1236679,
},
["Push Loot - Guard Schedule Item [DNT]"] = {
1236680,
},
["Push Loot - Scout Report Item [DNT]"] = {
1236683,
},
["Ricostruzione del Vuoto"] = {
1236692,
},
["Ombre Stabilizzate"] = {
1236694,
},
["Pezzi Infranti"] = {
1236699,
},
["Tessitura Eterna"] = {
1236703,
1236705,
1236710,
1236910,
},
["Marchio del Magistro"] = {
1236707,
1236708,
},
["Ruggito dell'Invocatore delle Spine"] = {
1236709,
1236715,
1236731,
},
["Frammento di Singolarità"] = {
1236714,
1236716,
},
["Apparizione Armadio Piccolo 2"] = {
1236718,
1236719,
},
["Potenziato dal Nucleo"] = {
1236720,
1266014,
1272071,
},
["Precisione di Jan'alai"] = {
1236724,
1236725,
1241722,
},
["Tenacia dell'Anima del Mondo"] = {
1236729,
1236730,
1241727,
},
["[DNT] Material Collection - Orb Follow"] = {
1236732,
1236806,
1236809,
1236810,
},
["Forza di Halazzi"] = {
1236733,
1236734,
1241721,
},
["Culla dell'Anima del Mondo"] = {
1236735,
1236736,
1241724,
1242003,
},
["Egida dell'Anima del Mondo"] = {
1236737,
1236738,
1241725,
1242032,
1242035,
1261443,
},
["Fiamme dei Sin'dorei"] = {
1236739,
1236740,
1241728,
},
["Acutezza dei Ren'dorei"] = {
1236741,
1236742,
1241710,
},
["Urto Verdeggiante"] = {
1236746,
1236747,
},
["Paladin Templar 11.2 Class Set 4pc Driver"] = {
1236748,
},
["[DNT] Farstrider Shoots Bow - Missile"] = {
1236756,
1238861,
1238943,
1239059,
},
["[DNT] Glide Suppression"] = {
1236758,
},
["Arcane Bombardment - Ping Boss or Boss Support Enemy [DNT]"] = {
1236762,
},
["[DNT] Hey look free bronze"] = {
1236764,
},
["[DNT] I Have the Power!"] = {
1236765,
},
["[DNT] Summoning Shader"] = {
1236766,
},
["Geyser Arcano"] = {
1236770,
1236774,
1236778,
1236779,
1236780,
1236782,
},
["Fiamma Interiore"] = {
1236776,
1242745,
1242747,
},
["Nexus Friabile"] = {
1236784,
},
["Nexus Infuso di Vuoto"] = {
1236785,
},
["Eruzione del Globo del Vuoto"] = {
1236788,
},
["Comportamento Insospettabile"] = {
1236796,
1236797,
1236798,
},
["Furia del Vuoto"] = {
1236802,
1236953,
},
["Potere dei Domanaar"] = {
1236804,
},
["Ingegno dei Domanaar"] = {
1236805,
},
["Favore della Driade"] = {
1236807,
1236851,
1236853,
1252024,
},
["[DNT] Gain Power"] = {
1236812,
},
["Cover Credit [DNT]"] = {
1236820,
1237130,
},
["Nucleo Potenziato"] = {
1236824,
},
["Set: Completo da Vela della Flotta d'Oro"] = {
1236826,
},
["Preparazione al Salto"] = {
1236829,
},
["[DNT] Preparing to Jump"] = {
1236832,
},
["Nucleo Esaurito"] = {
1236835,
1237766,
1259146,
1259147,
},
["Scheda di Memoria del Deposito Informazioni Sicure a Controllo Ottimale"] = {
1236836,
},
["Assalto Esperto"] = {
1236849,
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
["[Do not use][DNT]Become Tank"] = {
1236876,
},
["[Do not use]Arcane Armor"] = {
1236882,
},
["Carezza...?"] = {
1236883,
},
["Runa Vantus - Manaforgia Omega"] = {
1236886,
1236887,
1236888,
1236889,
1236890,
1236891,
1236908,
},
["Runa Vantus - Sentinella del Plesso"] = {
1236892,
1236900,
},
["Runa Vantus - Loom'ithar"] = {
1236893,
1236901,
},
["Runa Vantus - Vincolatrice d'Anime Naazindhri"] = {
1236894,
1236902,
},
["Runa Vantus - Tessiforgia Araz"] = {
1236895,
1236903,
},
["Runa Vantus - I Cacciatori d'Anime"] = {
1236896,
1236904,
},
["Runa Vantus - Fractillus"] = {
1236897,
1236905,
},
["Runa Vantus - Re del Nexus Salhadaar"] = {
1236898,
1236906,
},
["Runa Vantus - Dimensius il Divoratore"] = {
1236899,
1236907,
},
["Stormwind Prompt (DNT)"] = {
1236911,
1236912,
1277530,
1277532,
},
["Apply RPE (DNT)"] = {
1236914,
},
["Legion Remix"] = {
1236916,
},
["Orgrimmar Prompt (DNT)"] = {
1236918,
1236920,
},
["RPE Generic Return Text (DNT)"] = {
1236919,
},
["Dragonflight Prompt (DNT)"] = {
1236923,
1236924,
1236926,
1236927,
1236928,
},
["Cremazione dei Caduti"] = {
1236934,
},
["Sovraccarico Critico"] = {
1236935,
1236940,
},
["<DNT> Ping Ultradon"] = {
1236946,
},
["<DNT> Damage Self"] = {
1236947,
},
["<DNT> Kill Credit"] = {
1236948,
1242269,
1244945,
},
["Start Private Convo [DNT]"] = {
1236950,
},
["Potere Assorbito"] = {
1236951,
},
["Scialuppa"] = {
1236952,
},
["Saliva Divorante"] = {
1236958,
1236959,
},
["[DNT]Statue Collision"] = {
1236960,
},
["[DNT] Emote Replacement - Duck"] = {
1236963,
},
["Scintilla Vibrante"] = {
1236974,
1236983,
},
["Faretra Ammorbata"] = {
1236975,
1236976,
1264291,
},
["[DNT]Anti-Exploit Area Trigger"] = {
1236977,
1241143,
},
["[DNT] Test Sound Void Channel Beam"] = {
1236980,
},
["Cucciolo di Zampalesta"] = {
1236986,
},
["Raccolta del Chiaro di Luna"] = {
1236989,
},
["Soffusione del Chiaro di Luna"] = {
1236990,
},
["Anima Potenziata"] = {
1236996,
},
["Crystal [DNT]"] = {
1236999,
},
["Ondata d'Energia"] = {
1237011,
},
["Protezione dell'Alba"] = {
1237015,
1237017,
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
["[DNT] Test Sound Void Channel Omni"] = {
1237026,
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
["Puntura dell'Inseguitore del Vuoto"] = {
1237035,
1237038,
1237040,
1238180,
1258403,
1271226,
},
["[DNT] Test Sound Void Bolt Large"] = {
1237037,
},
["[DNT] Test Sound Void Bolt Medium"] = {
1237042,
},
["[DNT] Test Sound Void Bolt Small"] = {
1237043,
},
["Infusione di Violenza"] = {
1237044,
1239595,
1239597,
},
["Comando dei Domanaar"] = {
1237050,
1237053,
1237070,
},
["Kneel (DNT)"] = {
1237057,
},
["Fall to Void [DNT]"] = {
1237066,
},
["Frenesia Luminosa"] = {
1237073,
1237075,
1263420,
},
["Contusione Vorace"] = {
1237079,
1331742,
},
["Potenziamento Etereo"] = {
1237082,
1237142,
1237202,
1237208,
1245763,
1251149,
},
["Repulsione della Protezione"] = {
1237085,
},
["Trasporto Arma di Chiarolegno"] = {
1237087,
1263750,
},
["Impeto di Sguardo Nullo"] = {
1237088,
1237226,
},
["Sguardo Assetato di Sangue"] = {
1237090,
1237091,
1237092,
1253410,
1253418,
1257310,
1317906,
},
["Calzari Schiaccianti"] = {
1237093,
},
["Energia di Fase"] = {
1237094,
1237095,
1237096,
1238017,
},
["Consumo dell'Anima del Mondo"] = {
1237102,
1237111,
},
["[DNT] Ping Roots"] = {
1237112,
},
["Detonazione Scatenata"] = {
1237113,
},
["[DNT] Ping Followers - Chat"] = {
1237115,
},
["Casting (DNT)"] = {
1237118,
},
["[DNT] Don't run! Walk! Slowly!"] = {
1237121,
},
["Teletrasporto: Ecosfera Al'dani"] = {
1237124,
},
["Idolo dell'Orso"] = {
1237132,
1237133,
},
["[DNT] Ping Nearby Summon"] = {
1237136,
},
["Sovraccarico Vorpal"] = {
1237137,
1237140,
},
["Raccolta Nucleo"] = {
1237139,
},
["[DNT] Ping Followers - Photo Spot"] = {
1237141,
},
["[DNT] Match Leader's Facing"] = {
1237143,
},
["Impostazione Mappa Chiave del Potere: Ecosfera Al'dani"] = {
1237145,
},
["Pozza di Radiazione"] = {
1237146,
1237160,
},
["Vuoto Prosciugante"] = {
1237153,
},
["Scarica del Fanatismo"] = {
1237158,
},
["Simulacro della Fenditura"] = {
1237163,
1237192,
1237194,
1237206,
1237214,
1261016,
1261017,
1261342,
1261343,
1261344,
},
["[DNT] Scoreboard - Points - Token Used"] = {
1237169,
},
["Attivazione Idolo dell'Orso"] = {
1237170,
},
["Destini Frantumati"] = {
1237186,
},
["Destino Frantumato"] = {
1237188,
},
["Sete Insopportabile"] = {
1237193,
},
["[DNT] Dummy Aura - Table Interact complete"] = {
1237209,
1240501,
},
["Q04a - En'liahn Image Visibility Area Trigger [DNT]"] = {
1237213,
},
["Via dell'Ecosfera"] = {
1237215,
},
["Spora Rallentante"] = {
1237219,
},
["Tempesta di Sabbia Pungente"] = {
1237220,
1237224,
},
["[DNT] Ain't No Rest..."] = {
1237222,
},
["Rigenerazione del Fiume"] = {
1237225,
},
["Spora Velocizzante"] = {
1237227,
},
["[DNT] Cast Random Aura"] = {
1237228,
},
["[dnt] Eth Barrel applies extra action aura"] = {
1237230,
},
["Spore Scintillanti"] = {
1237231,
},
["Used Skyward Ascent (DNT)"] = {
1237234,
},
["Ispirazione Draconica"] = {
1237241,
},
["Forza Torrenziale"] = {
1237246,
},
["Veggenza Attraverso i Mondi"] = {
1237247,
},
["Bombardamento del Vuoto"] = {
1237253,
1254853,
1254854,
1254858,
1255176,
1299891,
},
["Lancio Disabilitante"] = {
1237256,
},
["Pozza Corrosiva"] = {
1237257,
1237258,
},
["Potenziamento Zona"] = {
1237259,
},
["Ritirata Slegata"] = {
1237261,
1237288,
},
["Totem Torrenziale"] = {
1237262,
},
["Cancel Aura - Tutorial Pretzel Deposit [DNT]"] = {
1237264,
1240549,
},
["Cancel Aura - Tutorial Soup Deposit [DNT]"] = {
1237265,
1240550,
},
["Cancel Aura - Tutorial Brew Deposit [DNT]"] = {
1237266,
1240551,
},
["Trama della Tana"] = {
1237272,
1237285,
1237286,
1237307,
1237309,
1237310,
1237339,
1237903,
},
["Used Skyward Ascent For Real  (DNT)"] = {
1237290,
},
["Used Surge Forward  (DNT)"] = {
1237292,
},
["Potere in Prestito"] = {
1237293,
1237294,
1237298,
1237299,
},
["Scarica Gamma"] = {
1237318,
1237319,
1237320,
1237321,
1237325,
1248337,
},
["Equip Glaive Conditioned [DNT]"] = {
1237326,
},
["Equip Glaive [DNT]"] = {
1237327,
},
["[DNT] Test Sound Holy Retribution Bolt Stereo"] = {
1237329,
},
["Aggiunta Modificatore Chiave del Potere: Sabbie del Tempo"] = {
1237331,
},
["<DNT> Stun Ultradon"] = {
1237332,
},
["[DNT] Test Sound Holy Retribution Bolt"] = {
1237333,
1237341,
1237343,
},
["<DNT> Summon Wound 2"] = {
1237334,
},
["<DNT> Summon Wound"] = {
1237335,
1237336,
1237337,
},
["Mount Up (DNTT)"] = {
1237338,
},
["<DNT> Ride Vehicle"] = {
1237340,
},
["Haranir - Razza Alleata"] = {
1237342,
},
["Morte Apparente Permanente (Fioritura di Luce, Lince)"] = {
1237346,
},
["[DNT] Test Sound Holy Retribution Channel Omni"] = {
1237349,
},
["Q05 - Ritual of Severing - Summon Vehicle [DNT]"] = {
1237350,
},
["Q05 - Ritual of Severing - Kill Credit + Maintain Auras + Summons [DNT]"] = {
1237351,
},
["<DNT> Clean Up All Weak Spots"] = {
1237353,
},
["Morte Apparente Permanente (Fioritura di Luce, Dragofalco)"] = {
1237354,
},
["[DNT] Test Sound Holy Retribution Nova Heavy"] = {
1237356,
},
["CONVERSATION 03 - ON SENTRY DEATH"] = {
1237357,
},
["<DNT> Personal Phase for Ballista (LQM)"] = {
1237365,
},
["Cancel - Haranir - Allied Race"] = {
1237366,
},
["Apparizione Funghi"] = {
1237371,
},
["Cucciolo di Volpe di K'aresh - Arancione"] = {
1237372,
},
["Alliance Turn In Visual [DNT]"] = {
1237373,
},
["Tangle Cosmetic Despawn [DNT]"] = {
1237374,
},
["Codaspina Veridiana"] = {
1237377,
},
["Horde Turn In Visual [DNT]"] = {
1237378,
},
["Codaspina Attaccabrighe"] = {
1237379,
},
["Salva dell'Arcanocostrutto"] = {
1237381,
1237598,
1237600,
},
["[DNT] Exit - Countdown Timer"] = {
1237382,
1247298,
1251340,
1251341,
1276975,
1276976,
1292059,
},
["<DNT> Summon Nalorakk"] = {
1237387,
},
["[DNT] Summon Angry Voidwalker"] = {
1237389,
},
["<DNT> Summon Ultradon"] = {
1237391,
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
["Giubba di Cuoio del Contrabbandiere"] = {
1237499,
},
["Calzature di Cuoio del Contrabbandiere"] = {
1237500,
},
["Guanti Rinforzati del Contrabbandiere"] = {
1237501,
},
["Cappuccio Rinforzato del Contrabbandiere"] = {
1237502,
},
["Pantaloni Rinforzati del Contrabbandiere"] = {
1237503,
},
["Spallacci Foderati Rinforzati del Contrabbandiere"] = {
1237504,
},
["Fascia Rinforzata del Contrabbandiere"] = {
1237505,
},
["Polsiere di Cuoio del Contrabbandiere"] = {
1237506,
},
["Soprabito dell'Agente di Lunargenta"] = {
1237507,
},
["Calzature dell'Agente di Lunargenta"] = {
1237508,
},
["Mitene dell'Agente di Lunargenta"] = {
1237509,
},
["Copricapo dell'Agente di Lunargenta"] = {
1237510,
},
["Gambiere dell'Agente di Lunargenta"] = {
1237511,
},
["Coprispalle dell'Agente di Lunargenta"] = {
1237512,
},
["Cintura Multiuso dell'Agente di Lunargenta"] = {
1237513,
},
["Deflettori dell'Agente di Lunargenta"] = {
1237514,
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
["Stivali di Scaglie dell'Esploratore"] = {
1237529,
},
["Guanti Lunghi Lucidati dell'Esploratore"] = {
1237530,
},
["Zucchetto Lucidato dell'Esploratore"] = {
1237531,
},
["Gambali Foderati Lucidati dell'Esploratore"] = {
1237532,
},
["Guardaspalle Lucidato dell'Esploratore"] = {
1237533,
},
["Fascia Lucidata dell'Esploratore"] = {
1237534,
},
["Bracciali di Scaglie dell'Esploratore"] = {
1237535,
},
["Giubba da Ricognizione dei Lungopasso"] = {
1237536,
},
["Artigli Affilati dei Lungopasso"] = {
1237537,
},
["Branche Appuntite dei Lungopasso"] = {
1237538,
},
["Volto Risoluto dei Lungopasso"] = {
1237539,
},
["Falde Rinforzate dei Lungopasso"] = {
1237540,
},
["Pennacchi Brillanti dei Lungopasso"] = {
1237541,
},
["Cintura Celebrativa dei Lungopasso"] = {
1237542,
},
["Bracciali a Piastre dei Lungopasso"] = {
1237543,
},
["Potenziamento d'Armatura del Cacciatore Silvano"] = {
1237544,
},
["Potenziamento d'Armatura del Cavaliere del Sangue"] = {
1237545,
},
["Potenziamento d'Armatura dell'Esploratore Thalassiano"] = {
1237546,
},
["Tamburi Toccati dal Vuoto"] = {
1237547,
1243972,
},
["Copricapo dell'Alchimista"] = {
1237548,
},
["Cappello dell'Alchimista Sin'dorei"] = {
1237549,
},
["Cappello con Livrea dell'Alchimista Thalassiano"] = {
1237550,
},
["Grembiule dell'Apprendista Fabbro"] = {
1237551,
},
["Grembiule del Mastro Forgiatore Sin'dorei"] = {
1237552,
},
["Vessillo del Torciferro Thalassiano"] = {
1237553,
},
["Guardamani Foderati del Meccanista"] = {
1237554,
},
["Guanti dell'Ingegnere Sin'dorei"] = {
1237555,
},
["Guanti Lunghi del Signore degli Scarti Thalassiano"] = {
1237556,
},
["Borsa del Botanico di Cantoeterno"] = {
1237557,
},
["Zaino dell'Erbalista Sin'dorei"] = {
1237558,
},
["Culla dell'Erbaiolo Thalassiano"] = {
1237559,
},
["Grembiule dell'Apprendista Gioielliere"] = {
1237560,
},
["Grembiule del Gioielliere Sin'dorei"] = {
1237561,
},
["Gran Grembiule del Plasmagemme Thalassiano"] = {
1237562,
},
["Grembiule del Conciatore"] = {
1237563,
},
["Camice del Plasmacuoio Sin'dorei"] = {
1237564,
},
["Vessillo del Plasmapelli Thalassiano"] = {
1237565,
},
["Zaino dello Scuoiatore"] = {
1237566,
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
["Pelle Intessuta a Scaglie"] = {
1237572,
},
["Pelle Intessuta a Scaglie Infusa"] = {
1237573,
},
["Legatura d'Armatura dei Sin'dorei"] = {
1237574,
},
["Fascia per Arma di Lunargenta"] = {
1237575,
},
["Talismano di Pango Benedetto"] = {
1237577,
1244243,
1259060,
},
["Vincolo di Spore Primordiali"] = {
1237578,
1244276,
1259124,
1259127,
},
["Legatura Divorante"] = {
1237579,
1244238,
1259213,
1259216,
1259229,
},
["Protezione dello Shul'ka"] = {
1237583,
1237587,
},
["Vittoria Eterica"] = {
1237584,
1237613,
},
["<DNT> Stun Cover Spell"] = {
1237585,
},
["Velo del Vuoto"] = {
1237586,
1237588,
1237594,
1237595,
1270779,
},
["[DNT] Ping Nearby Monster"] = {
1237590,
},
["Q05 - Summon Coalesced Spirit 000 [DNT]"] = {
1237596,
},
["Test Missiles"] = {
1237597,
},
["Artigli Seghettati"] = {
1237601,
1269908,
},
["Template - Character Data Elements (DNT)"] = {
1237604,
},
["Vincolato alla Realtà"] = {
1237610,
1237620,
},
["Protezione della Palizzata"] = {
1237611,
},
["Q05 - Summon Rift Shade 000 [DNT]"] = {
1237612,
},
["Marchio della Capitana dei Guardaboschi"] = {
1237614,
1237623,
1237625,
1259856,
1259861,
1259863,
1260010,
1260100,
},
["Vuoto Traboccante"] = {
1237615,
},
["[DNT] Ping Weak Spot Demon Creator"] = {
1237616,
},
["Q05 - Summon Decaying Essence 000 [DNT]"] = {
1237617,
},
["Q05 - Summon Ectoplasmic Ooze 000 [DNT]"] = {
1237619,
},
["Carbone di Jan'alai"] = {
1237621,
1239454,
1239455,
1255269,
},
["Q05 - Summon Ectoplasmic Ooze 001 [DNT]"] = {
1237622,
},
["Q05 - Ritual of Severing completed - Kill Credit with Label to Player Only [DNT]"] = {
1237626,
},
["Loombeast Walk anim replacement [DNT]"] = {
1237630,
},
["Fiera della Notte Lunare"] = {
1237631,
},
["<DNT> Shrink"] = {
1237633,
},
["Q05 - Summon Coalesced Spirit 001 [DNT]"] = {
1237637,
},
["Q05 - Summon Decaying Essence 001 [DNT]"] = {
1237641,
},
["Q05 - Summon Ectoplasmic Ooze 002 [DNT]"] = {
1237644,
},
["Q05 - Summon Rift Shade 001 [DNT]"] = {
1237646,
},
["Q05 - Summon Coalesced Spirit 002 [DNT]"] = {
1237648,
},
["Q05 - Summon Ectoplasmic Ooze 003 [DNT]"] = {
1237649,
},
["Q05 - Summon Ectoplasmic Ooze 004 [DNT]"] = {
1237650,
},
["Q05 - Summon Ectoplasmic Ooze 005 [DNT]"] = {
1237651,
},
["Q05 - Summon Decaying Essence 002 [DNT]"] = {
1237653,
},
["Q05 - Summon Rift Shade 002 [DNT]"] = {
1237655,
},
["Q05 - Summon En'liahn [DNT]"] = {
1237658,
},
["Teletrasporto: Pozzo Tetro"] = {
1237675,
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
["Start Conversation - Truth Response [DNT]"] = {
1237685,
},
["Start Conversation - Lie Response [DNT]"] = {
1237686,
},
["Collect [DNT] Small String of Schmancy Goblin Lights - DO NOT USE - duplicate"] = {
1237692,
},
["Raccolta Meridiana di Lunargenta"] = {
1237693,
},
["Espulsione di Massa"] = {
1237694,
},
["Nova di Polvere Stellare"] = {
1237695,
},
["Campo di Detriti"] = {
1237696,
},
["Ira Entropica"] = {
1237697,
1237698,
1237699,
1237700,
},
["Crineferoce d'Avorio"] = {
1237703,
},
["[DNT] Put on a raincloak (random color)"] = {
1237709,
},
["Crociata Distorta"] = {
1237711,
1242247,
1257606,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Explosion (Hufton)"] = {
1237714,
},
["[DNT] Test Sound Holy Retribution Channel Beam"] = {
1237715,
},
["Freccia di Rimbalzo Argentea"] = {
1237716,
1237727,
1237729,
1241148,
1259864,
1259866,
1259867,
1259869,
1259998,
},
["[DNT] HUB - SPAWN TEST"] = {
1237717,
},
["Mana Sovraccaricato"] = {
1237718,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["L'Unione fa la Forza!"] = {
1237723,
},
["[PH] Pitlord Finisher"] = {
1237724,
},
["CONVERSATION 07 - ON SENTRY APPROACH - Rommath Spawn"] = {
1237732,
},
["Anima di Velaryn"] = {
1237735,
1237743,
1237750,
},
["Contrizione della Palizzata"] = {
1237736,
},
["Perforazioni Nulle"] = {
1237737,
},
["Emersione dalla Distorsione Fatua"] = {
1237738,
},
["Consumato dal Mana"] = {
1237739,
1237740,
1237753,
1238243,
},
["Echi di Shattrath"] = {
1237741,
1237744,
},
["[DNT] Soul Stacking"] = {
1237742,
},
["Torretta d'Assedio"] = {
1237746,
},
["Anima di Adarus"] = {
1237754,
1237765,
1237767,
},
["Anima di Ilyssa"] = {
1237756,
1237758,
1237760,
},
["[DNT] Spawn 8 mythic Unbound Soul"] = {
1237757,
},
["Evocazione del Vuoto"] = {
1237761,
},
["<DNT> Ping Bosses on Quest Accept"] = {
1237768,
},
["Invocazione Echeggiante"] = {
1237769,
1237770,
1238867,
},
["[DNT] Spawn Rifts"] = {
1237771,
},
["Tiro ad Alta Tensione"] = {
1237772,
},
["Frenesia della Lince"] = {
1237774,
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
["[DNT] Test Sound Holy Retribution State Large Stereo"] = {
1237806,
},
["[DNT] Spawn 4 Unbound Soul"] = {
1237807,
},
["CONVERSATION 08 - GUARDS ARRIVE"] = {
1237808,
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
["[DNT] Test Sound Holy Retribution State Large"] = {
1237813,
},
["[DNT] Test Sound Holy Retribution State Medium"] = {
1237814,
},
["CONVERSATION 09 - BOSS 2: ERASIUS SUNLASH"] = {
1237815,
},
["[DNT] Test Sound Holy Retribution State Small"] = {
1237816,
},
["[DNT] Draenei Home Portal"] = {
1237818,
},
["Shield Strength [DNT]"] = {
1237839,
},
["[DNT] Ping Nearby Cave Draenei"] = {
1237840,
1239602,
},
["Risucchio Scudo"] = {
1237842,
1251306,
1254246,
},
["La Fame"] = {
1237847,
},
["Rassicurazioni"] = {
1237851,
},
["Manifestazione del Cardine"] = {
1237852,
},
["Assalto Spaccaterra"] = {
1237855,
1237856,
},
["Abbraccio dell'Anima Infranta"] = {
1237859,
},
["CONVERSATION 13: BOSS 4 - DEGENTRIUS - ON DEATH"] = {
1237867,
},
["[Do not use]Precast missile from tubes"] = {
1237870,
},
["Cosmetic - Arcane Teleport"] = {
1237871,
},
["[Do not use]Precast missile"] = {
1237872,
1240059,
},
["[DNT] Override Name: Tul'amar, Thrice-Exiled"] = {
1237873,
},
["NPE Mode Completed (DNT)"] = {
1237876,
},
["Sovraccarico Remoto"] = {
1237881,
},
["[DNT] Phased Enraged Lapbug"] = {
1237883,
},
["Rintanamento..."] = {
1237884,
},
["Fioritura di Spine"] = {
1237885,
1238467,
1238474,
},
["[DNT] Phased Creatures"] = {
1237890,
1237892,
},
["Ruggito Squarciavelo"] = {
1237893,
1238078,
1238079,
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
["Trasporto Cassa degli Amani"] = {
1237908,
},
["Lancio Inverso Immagine Speculare Evocata"] = {
1237909,
},
["Oltre le Linee Nemiche"] = {
1237913,
1237915,
1237916,
},
["Send Event and Private Conversation, conditioned [DNT]"] = {
1237917,
},
["[DNT] Timewalker's Might"] = {
1237921,
},
["[DNT] Add Need + Advert - Remove Weather Equipment"] = {
1237923,
},
["[DNT] Remove Weather Equipment"] = {
1237924,
},
["[DNT] Cancel \"Cosmetic Aura - Weather-Dependent\" auras"] = {
1237925,
},
["Disable DR Tracker"] = {
1237926,
},
["[DNT] Phased Souls"] = {
1237927,
},
["[DNT] Phase Flier Cosmetic"] = {
1237928,
},
["[DNT] Remix Intro Alt Skip"] = {
1237930,
},
["Brannformatore Eterico"] = {
1237944,
1237975,
1240273,
},
["Costume di Brann Barbabronzea"] = {
1237945,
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
["Esca per Granchio Radicale"] = {
1237963,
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
["Tempo Caricato"] = {
1237978,
},
["Apparizione Fiori"] = {
1237981,
},
["Brannformatore Etereo"] = {
1237983,
1237984,
},
["Brannformato"] = {
1237986,
},
["Foschia Mistica"] = {
1237990,
1238023,
1238029,
1284993,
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
["Ethereal Control Zone 01 Visual [DNT]"] = {
1238001,
1319510,
},
["Perdita Arcana"] = {
1238002,
1262630,
1264042,
},
["Collect [DNT] Silvermoon Round Interior Pillar - DO NOT USE - duplicate"] = {
1238004,
},
["Ethereal Control Zone 02 Visual [DNT]"] = {
1238005,
},
["Ethereal Control Zone 03 Visual [DNT]"] = {
1238006,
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
["Q05 - Ritual of Severing Vehicle - Shul'ka Warding 03 - Ward VFX [DNT]"] = {
1238012,
},
["Bruciatura della Lama Incantata"] = {
1238015,
1238016,
},
["Summon Portal [DNT]"] = {
1238018,
1247186,
},
["[DNT] 11.2 - Karesh - Tazavesh - Dome - Sound Squisher"] = {
1238021,
},
["Follia della Fenditura"] = {
1238024,
1245007,
1264756,
1264757,
1264780,
1264782,
1264975,
1268901,
1268905,
1268994,
1268995,
1275637,
},
["Con le Mani nel Sacco"] = {
1238027,
},
["Si torna in azione!"] = {
1238028,
},
["Tieni duro!"] = {
1238034,
},
["Potrei... non farcela..."] = {
1238035,
},
["Sistemerò quel tuo problemino."] = {
1238036,
},
["[DNT] Snack"] = {
1238037,
},
["Ehi! Fa' attenzione."] = {
1238038,
},
["Non restare lì!"] = {
1238040,
},
["Assalto Ionizzante"] = {
1238042,
},
["Dono di Aln"] = {
1238045,
},
["Ci sono andato troppo vicino per i miei gusti!"] = {
1238046,
},
["È ora di scatenarsi!"] = {
1238048,
},
["Ti copre le spalle il vecchio Brann!"] = {
1238049,
},
["Cosmetic - Submerged/Emerge"] = {
1238051,
},
["Ira della Madre"] = {
1238053,
1287244,
1287248,
1298367,
1298369,
1301120,
1301122,
1302337,
1302338,
1302339,
1302340,
1302364,
1302365,
1302366,
1302367,
1302368,
1307505,
1307510,
1307537,
1311037,
1318608,
},
["Pick Event [DNT]"] = {
1238054,
},
["Guardiano Distratto"] = {
1238055,
},
["Rituale della Separazione"] = {
1238056,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Spine di Spore"] = {
1238084,
1238085,
},
["Q1 Indicator [DNT]"] = {
1238086,
},
["Q2 Indicator [DNT]"] = {
1238087,
},
["Q01 - See En'liahn's Rift Madness Aura [DNT]"] = {
1238093,
},
["Bestiale"] = {
1238100,
},
["Adunante"] = {
1238101,
},
["Bracconiere"] = {
1238102,
},
["Ricco"] = {
1238103,
},
["Lancio Oggetto"] = {
1238113,
},
["[DNT] Affix Placard"] = {
1238136,
},
["Bobina Energetica"] = {
1238137,
},
["Push Loot Arcane Transfer Staff (DNT)"] = {
1238138,
},
["Impollinazione della Fioritura di Luce"] = {
1238158,
},
["Raccolta Testa della Madre della Stirpe"] = {
1238162,
},
["Piromaestria"] = {
1238171,
1238187,
},
["Impeto di Polline"] = {
1238173,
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
1247416,
1247417,
1270338,
1270345,
1270397,
1289955,
1290050,
1290051,
1290067,
1290068,
1290072,
1290074,
1290076,
1290603,
1291704,
1292237,
1292240,
1292241,
},
["[DNT] Teleport to Freehold"] = {
1238188,
1238191,
},
["Terra Penetrante"] = {
1238189,
1238231,
},
["Fioritura Frenetica"] = {
1238190,
1238200,
1238203,
1255420,
},
["Fessura Instabile"] = {
1238206,
1238210,
1238228,
},
["[DNT] Cancel Aura - Need/Advert - Weather Equip Removal"] = {
1238208,
},
["[DNT] Cancel Need/Advert aura on removal (timed)"] = {
1238209,
},
["PH"] = {
1238211,
1238212,
},
["Scorribandiere Guerrigliero"] = {
1238213,
},
["Trasporto Botti di Arcan'dor"] = {
1238227,
},
["Tiro di Semi"] = {
1238232,
},
["Summon Guardians [DNT]"] = {
1238245,
},
["Evocazione: Zul'jarra"] = {
1238246,
},
["Encounter Done (DNT)"] = {
1238253,
},
["Pozzo dell'Alba"] = {
1238254,
1242592,
},
["Spirito Turbinante"] = {
1238255,
1320845,
},
["Eco di Xal'atath, Lama dell'Impero Nero"] = {
1238260,
},
["Balzo Sfregiaspine"] = {
1238261,
1238262,
1238263,
1269123,
1269126,
},
["Richiamo degli Antenati"] = {
1238269,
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
["Saggezza Ancestrale"] = {
1238279,
},
["Arma Intagliata di Rune"] = {
1238281,
1238673,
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
["Fine Rapida"] = {
1238286,
},
["Trasporto Scodella Vuota"] = {
1238288,
1249993,
},
["Intento Letale"] = {
1238295,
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
["[DNT] [AUTOGEN] Add Decor 1696 To Storage"] = {
1238344,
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
["Furia Barilesca"] = {
1238362,
},
["Raccolta Quadro \"Aspetti tra le Nubi\""] = {
1238364,
},
["[DNT] Cosmetic - Use (flying compat)"] = {
1238365,
},
["Raggi di Lucefauce"] = {
1238368,
1238463,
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
["[DNT] Put on a raincloak (neighborhood watch)"] = {
1238383,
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
["Picchiata Tagliente"] = {
1238439,
1238440,
},
["[DNT] Channel: Infuse Area With Void"] = {
1238441,
},
["[DNT] Hydra Head 1 Cosmetic Channel"] = {
1238452,
},
["How to Train Your Protegee Path Decision - 1 (Farstrider) (DNT)"] = {
1238455,
},
["How to Train Your Protegee Path Decision - 2 (Blood Knight) (DNT)"] = {
1238456,
},
["How to Train Your Protegee Path Decision - 3 (Magister) (DNT)"] = {
1238457,
},
["[DNT] Hydra Head 2 Cosmetic Channel"] = {
1238458,
},
["11.2 Delves - Ethereals - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1238459,
},
["Tether Pull Trigger [DNT]"] = {
1238460,
1245954,
},
["[DNT] Hydra Head 3 Cosmetic Channel"] = {
1238461,
},
["Assalti Sfregiati"] = {
1238462,
},
["Livello del Mondo Eroico"] = {
1238465,
1238841,
1238853,
1238860,
1238870,
1241193,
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
["Momento di Fame"] = {
1238488,
1238495,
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
["Protezione Intrecciata"] = {
1238502,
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
["Inoculazione della Polvere di Aln"] = {
1238538,
1239029,
1285991,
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
["Scudo di Spine"] = {
1238581,
1238588,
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
["Semi Proiettile"] = {
1238626,
1238630,
1238638,
1238642,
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
["Tutt'Uno con la Natura"] = {
1238648,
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
["Furia Coagulata"] = {
1238672,
},
["Generic - Root Self: 30 seconds (Hufton)"] = {
1238674,
},
["Predatore Sotterraneo"] = {
1238677,
},
["Volontà Vincolagelo"] = {
1238680,
},
["Passo Etereo"] = {
1238684,
},
["Banchetto della Miseria"] = {
1238687,
1238725,
1249737,
},
["Schegge di Vuotovitreo"] = {
1238693,
},
["Passo Radicante: Ritorno"] = {
1238695,
},
["Barriera di Vuotovitreo"] = {
1238697,
},
["Coltivazione Invasiva"] = {
1238698,
},
["Rapporto di Leona su Adarus a Verana"] = {
1238707,
},
["Inquisitore Epico"] = {
1238717,
},
["Inquisitore Raro"] = {
1238718,
},
["Inquisitore Leggendario"] = {
1238722,
},
["Completo Epico"] = {
1238723,
},
["Inquisitore Comune"] = {
1238724,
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
["Fendente dell'Essenza"] = {
1238737,
},
["[DNT] Vote To Abandon Stun Visual - LSH"] = {
1238738,
},
["Frammentanime"] = {
1238739,
},
["Danza Eterea"] = {
1238741,
1238745,
1238748,
},
["Spezzacaviglie"] = {
1238744,
},
["[DNT] Cosmetic Rutaani Holy Missile"] = {
1238746,
},
["Perforazione del Rene"] = {
1238747,
},
["Pugnalata al Fegato"] = {
1238749,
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
["Effige della Fame"] = {
1238760,
},
["Scarica Sifonica"] = {
1238761,
1238762,
1238763,
},
["Lancia Frantumaterra"] = {
1238779,
1238780,
1238781,
1238782,
},
["[DNT] Ping Sheep"] = {
1238783,
},
["11.2 Delves - Ethereals - AI Behavior: Levitate (Hufton)"] = {
1238786,
},
["Calderone degli Echi"] = {
1238789,
},
["Scorribande Sovraccaricate"] = {
1238795,
},
["Leggende Perdute - Completamento"] = {
1238797,
},
["[DNT] Cosmetic Rutaani Holy Missile Area Units"] = {
1238800,
},
["[DNT] Cosmetic Rutaani Missile Area Lashers Only"] = {
1238802,
},
["[DNT] Sound - Sound Bus Override - Open World Player Sound Reduction"] = {
1238806,
},
["[DNT] Cosmetic Rutaani Use With Channel Hands Aura"] = {
1238808,
},
["Oculus Demoniaco"] = {
1238810,
},
["[DNT] Ping Sheep Dog"] = {
1238812,
},
["Tipologia Nemico e Controllo Creature"] = {
1238815,
},
["[DNT] Azerite Shader"] = {
1238822,
},
["Dragofalco Spettrale Rapido"] = {
1238827,
},
["Raffica dell'Eco"] = {
1238834,
1238838,
1238844,
1238869,
1238872,
1238906,
},
["[DNT] Transparent VFX Ghostly Cosmetic"] = {
1238839,
},
["Assalto Frantumato"] = {
1238840,
},
["Inno della Partenza"] = {
1238846,
1238848,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - FIXUP  Reset Stats and Scores"] = {
1238850,
},
["Maestria: Mostro Interiore"] = {
1238855,
},
["Livello del Mondo Normale"] = {
1238856,
1238862,
1305100,
},
["Radici Frenetiche"] = {
1238857,
},
["[DNT] Cosmetic Saptor Jump Charge"] = {
1238863,
},
["Tempesta Echeggiante"] = {
1238873,
1238874,
1238875,
1238878,
},
["[DNT] Cosmetic Grovecrawler Spit Missile Dest"] = {
1238877,
},
["Calanebbia Concentrata"] = {
1238883,
},
["Tell Player Send Farstrider Event (DNT)"] = {
1238887,
},
["Send Farstrider Defeat Event (DNT)"] = {
1238888,
},
["[DNT] Cosmetic Hydra Beam Channel"] = {
1238889,
},
["Send Blood Knight Defeat Event (DNT)"] = {
1238893,
},
["Tell Player Send Blood Knight Event (DNT)"] = {
1238894,
},
["Protezioni"] = {
1238899,
},
["Maestria Tombale"] = {
1238900,
1238902,
},
["Capolavoro"] = {
1238903,
1271387,
},
["[DNT] Emote WorkNoSheathe + Cloud"] = {
1238905,
},
["Devastazione Ombrale"] = {
1238909,
},
["Raccoglitore di Detriti"] = {
1238913,
},
["Piccolo Pulsante Rosso"] = {
1238914,
1238939,
1238940,
1246977,
},
["Amichetto di Neve"] = {
1238915,
},
["[DNT] Flying Enabled"] = {
1238916,
},
["Utilizzo Condotto"] = {
1238924,
1238928,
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
["Evocazione: Trappola Goblin"] = {
1238941,
},
["Missile del Bracconiere"] = {
1238942,
1238952,
1238953,
},
["Ira di Aln'hara"] = {
1238946,
1239054,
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
["Sciogliossa"] = {
1238954,
1238956,
1238960,
1238964,
1238968,
},
["Apparizione Visitatore!"] = {
1238961,
1238966,
1238967,
1239693,
1241045,
1241046,
1241047,
},
["Rinforzi nelle Vicinanze!"] = {
1238963,
1241048,
},
["DNT Rally Portal"] = {
1238965,
},
["Giuramento Vendicativo"] = {
1238975,
1238976,
1238977,
1238980,
1238984,
1238985,
1239135,
1239136,
},
["Eagle Event [DNT]"] = {
1238986,
},
["[DNT] Wayward Sheep"] = {
1238988,
},
["Raccolta Bacche"] = {
1239001,
1247920,
1247941,
1255266,
},
["[dnt] Cosmetic - Fly and Use"] = {
1239005,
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
["<DNT> Transform Scale"] = {
1239025,
},
["<DNT> Transform Scale Large"] = {
1239026,
},
["Ricaduta del Vuoto"] = {
1239036,
1239037,
1239039,
},
["Conseguenze"] = {
1239041,
1239044,
},
["Channeling (DNT)"] = {
1239042,
1239043,
},
["Pozza di Salmoni"] = {
1239051,
1239053,
1239214,
1239218,
},
["Sesto Senso"] = {
1239058,
1239120,
1239121,
1239122,
1239151,
},
["Siphoned Already! [DNT]"] = {
1239063,
},
["Bouquet Gustoso"] = {
1239067,
},
["Captured Cultist (DNT)"] = {
1239070,
1239071,
1239163,
},
["Apprendi Giocattolo: Eco di Xal'atath, Lama dell'Impero Nero"] = {
1239072,
1239110,
},
["Determine Targets for Kill Credit [DNT]"] = {
1239076,
1270482,
1289060,
},
["Tiro alla Caviglia"] = {
1239079,
},
["Aspetto della Fine"] = {
1239080,
1239111,
1239112,
1239119,
1239128,
1239129,
1239167,
1239183,
},
["Crollo Gravitazionale"] = {
1239089,
1239095,
1239098,
1255453,
},
["Arma Minore"] = {
1239091,
1239276,
1239282,
},
["Ventoso"] = {
1239099,
1241004,
1241007,
1241008,
1241009,
},
["Traslocatore della Guardia dell'Ombra"] = {
1239107,
},
["Assordante"] = {
1239117,
},
["[DNT] Cosmetic - Sleeping Murloc"] = {
1239118,
},
["Fall go splat [DNT]"] = {
1239124,
1239125,
},
["C'è Qualcosa Che Non Va"] = {
1239126,
},
["Tranquillità Cosmica"] = {
1239134,
},
["Sfolgoratore di Lucevuota"] = {
1239138,
1245962,
1247592,
1247593,
1247594,
1248162,
1248163,
1248462,
1248463,
},
["[DNT] Magical Mischief"] = {
1239140,
},
["Piccolo Daz'ti"] = {
1239142,
},
["Conclusione Critica"] = {
1239144,
},
["Che Ascia Vuoi?"] = {
1239145,
1239147,
},
["Ospite di Zul'aman"] = {
1239146,
},
["Sovraccaricato..."] = {
1239148,
},
["Benedizione: Pressione di Nalorakk"] = {
1239152,
1239223,
1239295,
},
["Ferite Più Profonde"] = {
1239153,
},
["Via del Divoratore"] = {
1239155,
},
["Benedizione: Inganno di Halazzi"] = {
1239158,
1239217,
1239293,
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
["Benedizione: Burrasca di Akil'zon"] = {
1239164,
1239215,
1239292,
},
["Benedizione: Fiammeterna di Jan'alai"] = {
1239171,
1239180,
1239181,
1239220,
1239294,
},
["Palla di Neve Rotolante"] = {
1239176,
1240712,
1255501,
},
["Benedizione: Fiammeterna"] = {
1239178,
},
["Burrascoso"] = {
1239182,
},
["Raccolta Pilastro Interno Rotondo di Lunargenta"] = {
1239185,
},
["Teleport Clone Behind (DNT)"] = {
1239189,
},
["Fuso"] = {
1239191,
},
["Raccolta Muro Stretto Interno di Lunargenta"] = {
1239192,
},
["Raccolta Muro Interno di Lunargenta"] = {
1239193,
},
["<DNT> Learn 1st and 2nd Durable Information Storage Container Abilities"] = {
1239198,
},
["Bruciante"] = {
1239200,
},
["Tempestoso"] = {
1239203,
},
["Legame Cosmico"] = {
1239211,
1239213,
},
["Protezione Frenetica"] = {
1239216,
},
["Tempesta Frenetica"] = {
1239224,
1239226,
},
["Studio della Morte"] = {
1239231,
1239232,
},
["Emote [DNT]"] = {
1239235,
},
["[DNT]Check interrupt"] = {
1239238,
},
["[DNT] Loa Blessing - Controller"] = {
1239239,
1239287,
},
["[DNT] Ping 02"] = {
1239250,
1267117,
},
["Eco Oscura"] = {
1239252,
},
["Blood Elf - Hold Book + Channel Spell [DNT]"] = {
1239257,
},
["Light Shield [DNT]"] = {
1239258,
1283897,
},
["Return Home - Finish [DNT]"] = {
1239259,
},
["Croce del Conquistatore"] = {
1239261,
1239262,
1239263,
1239264,
1239271,
1246540,
1251233,
1251234,
1251235,
},
["Conversation Aura: Roar [DNT]"] = {
1239266,
},
["Guardia del Vuoto"] = {
1239268,
1239270,
1249246,
},
["Channel: Void Orb (Can Move) [DNT]"] = {
1239277,
1239369,
},
["[DNT] Cosmetic - Suspended in shadow"] = {
1239285,
},
["[DNT] Skyriding Slipstreams Active"] = {
1239297,
},
["Raccolta Mele"] = {
1239300,
},
["Raccolta Rifornimenti"] = {
1239303,
},
["Lancio Elisir"] = {
1239306,
},
["Lancio Elisir (Impatto)"] = {
1239308,
},
["Perforazione Entropica"] = {
1239309,
1239310,
1239312,
1239316,
},
["Nebbie Pesanti"] = {
1239318,
1239347,
1239606,
},
["Sangue di Aspore"] = {
1239319,
},
["Push Loot Arcane Transfer Staff and Private Convo 1(DNT)"] = {
1239324,
},
["Push Loot Arcane Transfer Staff and Private Convo 2 (DNT)"] = {
1239325,
},
["Push Loot Arcane Transfer Staff and Private Convo 3 (DNT)"] = {
1239326,
},
["Rush [DNT]"] = {
1239328,
},
["Cancel Private Convos (DNT)"] = {
1239329,
},
["Cosmic Burn Visual"] = {
1239330,
},
["Glide [DNT]"] = {
1239331,
},
["Double Jump [DNT]"] = {
1239333,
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
["Channel: Void Orb (Flier Carrying) [DNT]"] = {
1239348,
},
["[DNT] Summon Queue Bunny pt. 2"] = {
1239353,
},
["[DNT] Summon Queue Bunny pt. 1"] = {
1239354,
},
["Freccia Ammorbata"] = {
1239356,
1239384,
1239385,
1239422,
1239424,
1264364,
},
["[DNT] I'm Queuing"] = {
1239357,
},
["Stabilizzazione di Fase"] = {
1239358,
},
["Zefiro Gravitazionale"] = {
1239359,
},
["[DNT] Lorewalking Teleport to Base"] = {
1239361,
1239362,
1239378,
1239383,
1239389,
1239406,
1239444,
1239446,
1239452,
1243403,
1262494,
1272381,
1272448,
1277657,
1285969,
1285989,
1286060,
1286175,
1286176,
1286231,
1286232,
1286255,
1286391,
1286425,
1286427,
1287401,
1290136,
1290184,
1290185,
1298105,
1310546,
1322562,
1322750,
1329829,
1329830,
},
["Eruzione Cromatica"] = {
1239370,
1239371,
1239387,
1239392,
},
["[DNT] Queue is Moving"] = {
1239373,
},
["[DNT] First in Line"] = {
1239374,
},
["Morte Persistente"] = {
1239377,
},
["Send Runaway Automaton Defeat Event (DNT)"] = {
1239379,
},
["Tell Player Send Final RP Event (DNT)"] = {
1239380,
},
["Spruzzo Cromatico"] = {
1239386,
},
["Channel: Void Orb (Boss Carrying) [DNT]"] = {
1239391,
},
["Alla Guida della Palla di Neve"] = {
1239393,
},
["[DNT] Spawn Portals"] = {
1239395,
1239397,
1239398,
},
["Hold Wine [DNT]"] = {
1239400,
},
["Massacro Cosmico"] = {
1239401,
1239494,
},
["Raccolta Lanterna Fumosa di Rivofosco"] = {
1239402,
},
["Raccolta Pozzo Spinoso di Rivofosco"] = {
1239404,
},
["Hold Sack [DNT]"] = {
1239411,
},
["Teletrasporto Fase 4"] = {
1239417,
},
["Sovraccarico Sifone..."] = {
1239418,
1239419,
1242886,
},
["Affondatelo!"] = {
1239426,
1239427,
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
["Ready Anim [DNT]"] = {
1239441,
},
["Impeto Armonico"] = {
1239442,
1239443,
1270958,
1271011,
1271045,
},
["Partenza Ardente"] = {
1239447,
1248467,
1248468,
},
["[DNT] Pulse"] = {
1239458,
1239459,
1241894,
},
["Enable [DNT]"] = {
1239475,
},
["[DNT] Send Event - 12.0 Z4 - Local 14 - Q0708 Accepted (DAS)"] = {
1239476,
},
["Aspetto Regale"] = {
1239480,
},
["[DNT] Shop Spot Bunny - There's a Queue"] = {
1239481,
},
["Energia Potenziale"] = {
1239483,
1270990,
1271048,
},
["[DNT] Shop Spot Bunny - Remove \"There's a Queue\" Aura"] = {
1239484,
},
["[DNT] Summon Queue Bunny pt. 3"] = {
1239485,
},
["Accettazione Offerta"] = {
1239491,
},
["Incursione Caotica"] = {
1239492,
1239493,
},
["Apparizione di Cromie"] = {
1239496,
},
["Lira Lugubre"] = {
1239497,
1239504,
1263887,
1263888,
1263889,
1263891,
},
["Client Scene Checker (DNT)"] = {
1239500,
},
["Cadaveri Fasi 1,2,3"] = {
1239501,
},
["Tiro Argenteo"] = {
1239502,
1260723,
},
["Cadaveri"] = {
1239505,
1241708,
1258851,
},
["Creazione Offerta"] = {
1239511,
},
["Ritratto d'Essenza"] = {
1239513,
},
["Schianto dell'Etere"] = {
1239514,
1239516,
1239521,
},
["Versamento"] = {
1239517,
},
["10.1.0 Diablo Promo - Summon TG - Spawn Jump"] = {
1239518,
},
["[DNT] Food Supply Tracker"] = {
1239522,
},
["Raccolta Passaggio Interno di Lunargenta"] = {
1239527,
},
["Apparizione Portale!"] = {
1239530,
1239712,
},
["Nebbia Debole"] = {
1239531,
1239532,
1247638,
1247639,
},
["Rifiuti Cosmici"] = {
1239533,
},
["Allontanamento di Cromie"] = {
1239534,
},
["Seconda Occasione"] = {
1239537,
},
["Voracità: Sigillo della Fiamma"] = {
1239540,
},
["[DNT] Override"] = {
1239564,
1239587,
1239589,
1239593,
1239594,
1239629,
1239630,
1239631,
1239632,
1239634,
},
["Intelligenza Demoniaca"] = {
1239569,
},
["Schiacciacrani"] = {
1239575,
},
["Avvizzimento Mantenuto"] = {
1239577,
},
["Incrollabile"] = {
1239581,
},
["Frostmourne RP Credit [DNT]"] = {
1239584,
},
["[DNT] Fire: Line Wall"] = {
1239600,
},
["Trasporto Boccia dei Pesci"] = {
1239605,
1250000,
},
["[DNT] Cosmetic Bonfire Aura"] = {
1239607,
1257705,
},
["Prognosi Tempestiva"] = {
1239608,
1246798,
1246799,
},
["Velocità Visionaria"] = {
1239609,
},
["Connesso"] = {
1239611,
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
["Combat Phase - Void Decal 02 [DNT]"] = {
1239621,
},
["Infusa di Luce"] = {
1239622,
},
["Raccolta Tavolo della Locanda di Legno Intagliato"] = {
1239623,
},
["Rimozione Rifornimenti"] = {
1239642,
},
["Follia della Luce"] = {
1239648,
1242550,
1243188,
},
["Baci Travolgenti"] = {
1239664,
1239665,
1239668,
1239688,
},
["[DNT] FIRE VFX TEST"] = {
1239666,
},
["[DNT] Ping Mean Summon"] = {
1239670,
},
["[DNT] Lightwood Weapon Swap"] = {
1239673,
},
["Alla Gola!"] = {
1239678,
1295669,
},
["Raccolta Scrivania del Burocrate di Orgrimmar"] = {
1239679,
},
["Raccolta Camino del Saggio delle Maree"] = {
1239680,
},
["Colpo Biforcante"] = {
1239681,
},
["Spezzaossa di Chiarolegno"] = {
1239684,
},
["Lancio Spezzaossa di Chiarolegno"] = {
1239685,
},
["Anima Demoniaca Sfrenata"] = {
1239689,
},
["Apparizione di un Altro Portale!"] = {
1239694,
},
["[DNT] AI Brains - Kneeling, Inspecting [WIP]"] = {
1239701,
},
["[DNT] AI Brains - Kneeling, Inspecting"] = {
1239702,
},
["[DNT] Trader Hint"] = {
1239704,
1239777,
1239778,
1239779,
1239780,
1239782,
1239783,
1239786,
1239787,
},
["Nebbia del Vuoto"] = {
1239705,
1269590,
1271416,
},
["Spazzata dell'Anima"] = {
1239714,
1269049,
},
["Cristallo dei Ricordi di K'aresh"] = {
1239717,
1240555,
1240556,
1240557,
1240558,
1240559,
1241321,
1244024,
},
["Più in Alto!"] = {
1239719,
},
["Gelofauce"] = {
1239722,
},
["Portale Tremolante"] = {
1239725,
1239752,
1240991,
1240995,
1256937,
},
["Possesso Arredamento"] = {
1239730,
1239734,
1239968,
1247401,
1247402,
},
["Vortice della Fioritura di Luce"] = {
1239738,
1239741,
1239799,
},
["[DNT] Cowering from Weather pt. 1"] = {
1239747,
},
["[DNT] Lightbloom Vortex Cosmetics"] = {
1239748,
},
["Evocazione: Portale Tremolante"] = {
1239749,
},
["TEMPESTA DEL PORTALE!"] = {
1239753,
},
["Impalamento dell'Anima"] = {
1239754,
1239757,
1239758,
1239761,
},
["Passo dell'Anima"] = {
1239756,
},
["Guardian: Taelia  (DNT)"] = {
1239759,
},
["Taelia"] = {
1239760,
},
["Guardian: Salandria  (DNT)"] = {
1239763,
},
["Salandria"] = {
1239764,
},
["Annullamento Guardiani"] = {
1239765,
},
["Summon Paladins (DNT)"] = {
1239767,
},
["Calpestamento delle Ombre"] = {
1239770,
},
["Assalto Mistico"] = {
1239773,
},
["Saluto Personaggio"] = {
1239781,
},
["[DNT] Teleport to Oribos"] = {
1239784,
1239785,
},
["Ricordo del Naaru Infranto"] = {
1239790,
},
["Frantumazione Mistica"] = {
1239792,
},
["Acclamazione Personaggio"] = {
1239801,
},
["Zolla Terraformata"] = {
1239802,
1239804,
},
["Bruciatura di Luce del Vortice"] = {
1239806,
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
["Ira del Custode"] = {
1239821,
1260581,
},
["Fuocoluce"] = {
1239824,
1239825,
1256260,
},
["Raccolta Lampione della Luna Crescente"] = {
1239827,
},
["Raggi di Fuocoluce"] = {
1239830,
1239919,
1253796,
},
["[DNT] Market Adds Summon Dummy"] = {
1239834,
},
["AI Brains - WALean Breakable (VAR 01,02) (DNT)"] = {
1239839,
},
["Holding Knife [DNT]"] = {
1239840,
},
["[DNT] Ping Void Stalk"] = {
1239842,
},
["[DNT] Track and Face Demon Creator"] = {
1239843,
1289992,
},
["[DNT] Kill Critter"] = {
1239846,
},
["[DNT] In Plot"] = {
1239847,
},
["Assalto dal Cielo"] = {
1239855,
1239856,
1282766,
},
["Crioimpeto"] = {
1239860,
1239871,
},
["[DNT]Machine opening + Energy visual buff"] = {
1239862,
1246963,
1246988,
},
["[DNT] Cowering from Weather pt. 2"] = {
1239863,
},
["[DNT]Machine close + closed buff"] = {
1239865,
1247208,
},
["[DNT] - Lightbloom"] = {
1239866,
1239867,
1239869,
},
["[DNT]I am alive!!!!"] = {
1239868,
},
["Ira Frigida"] = {
1239874,
1297723,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Mutaforma: Lunagufo"] = {
1239882,
1260585,
},
["Mutaforma: Haranir"] = {
1239883,
},
["Mutaforma: Orso"] = {
1239885,
},
["[DNT] Nature Casting"] = {
1239898,
},
["Talismano della Perizia"] = {
1239930,
1239931,
},
["Talismano della Ferocia"] = {
1239932,
1239933,
},
["Talismano dell'Adattabilità"] = {
1239935,
1239936,
},
["Gran Talismano del Pipistrello"] = {
1239937,
1239938,
},
["Gran Talismano della Mangusta"] = {
1239940,
1239941,
},
["Santuario degli Hash'ey"] = {
1239950,
},
["[DNT] Callum Anim Replacer"] = {
1239952,
},
["[DNT] Callum Cosmetic Anim 01"] = {
1239957,
},
["Scarica Slegata"] = {
1239963,
1239967,
},
["Jump to Summon the Worm - Proc [DNT]"] = {
1239969,
},
["Gloria Bruciante"] = {
1239970,
},
["[DNT] Moonkin Beam Visual"] = {
1239971,
},
["Focus Slegato"] = {
1239973,
1239974,
},
["Torretta del Vuoto"] = {
1239979,
1239995,
},
["[DNT]World Effect Aura"] = {
1239982,
},
["[Do not use]Essence Implosion"] = {
1239989,
},
["[DNT]time to spawn Enforcer"] = {
1239992,
},
["Create Midnight Flask of Haste (DNT)"] = {
1239993,
1239994,
},
["[Do not use][DNT]Pick add become Enforcer"] = {
1239996,
},
["[DNT]Spotlight Aura"] = {
1239999,
},
["Dono degli Ossequenti"] = {
1240000,
1240578,
},
["[Do not use]Check melee or Enforcer"] = {
1240001,
},
["Barriera del Giuramento"] = {
1240002,
},
["Vilcinghiale Zannaletale Senza Armatura"] = {
1240003,
},
["[Do not use]Check Range or Enforcer"] = {
1240004,
},
["[DNT]Cancle aura"] = {
1240009,
},
["Create Midnight Flask of Mastery (DNT)"] = {
1240013,
1240041,
},
["Create Midnight Flask of Versatility (DNT)"] = {
1240014,
1240015,
},
["Create Midnight Flask of Critical Strike (DNT)"] = {
1240016,
1240017,
},
["Preparazione Calderone di Tonici di Midnight"] = {
1240019,
1240195,
},
["Parola Curativa: Gloria"] = {
1240020,
},
["Per la Fratellanza!"] = {
1240021,
1240022,
1240341,
1240342,
1240343,
},
["[DNT] Rainbow Teleport Impact"] = {
1240024,
},
["Potenziale Infinito"] = {
1240028,
1249990,
1250078,
1250095,
1250110,
1250120,
1250121,
1250279,
1250321,
1250322,
1251032,
1252696,
1271328,
},
["Tempesta di Lame Benedetta"] = {
1240033,
1240034,
1240412,
1240428,
1240429,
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
["Ping Paladin (DNT)"] = {
1240039,
},
["[DNT] Intermission"] = {
1240048,
1240067,
1240068,
1240070,
1240072,
1240073,
1240074,
1240076,
1240077,
1240078,
1240311,
1240312,
1240313,
1240314,
1240530,
},
["Conversation Aura: Talk/Question/No [DNT]"] = {
1240063,
},
["[DNT] Blackout"] = {
1240066,
},
["[DNT]Bound By Fate Prevention Aura"] = {
1240075,
},
["[DNT] Pauldron Cosmetic"] = {
1240081,
},
["Santuario Benedetto dal Mare"] = {
1240082,
},
["Pallone del Birraiolo"] = {
1240088,
},
["Finestra di Costruzione: Calderone di Tonici di Midnight"] = {
1240090,
},
["Acque Scure"] = {
1240091,
},
["Midnight Flask Cauldron Tracker (DNT)"] = {
1240092,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["Bombe a Tempo"] = {
1240102,
},
["Encomio dei Rajani"] = {
1240103,
},
["Notato"] = {
1240110,
},
["Reindirizzamento Arcano"] = {
1240115,
1297390,
},
["11.2 Delves - Ethereals01 - V04 - Stuck in Pit Guidance (Hufton)"] = {
1240117,
},
["Evocazione: Bottino"] = {
1240118,
},
["Evocazione: Clone d'Ombra"] = {
1240119,
},
["Prosciugamento Stella Polare"] = {
1240123,
},
["[DNT] Faerin and Eitrig [FAE] [TLS] temp convo"] = {
1240125,
},
["Automovimento dello Schermo - Forte + Chat Emote + Apparizione Boss"] = {
1240128,
},
["Enchant Visual - Test - RONQ"] = {
1240130,
},
["Automovimento dello Schermo - Debole"] = {
1240132,
},
["Automovimento dello Schermo - Debole + ChatEmote"] = {
1240133,
},
["Fusione di Frammenti Titanici"] = {
1240134,
1245245,
1245252,
1245271,
},
["Automovimento dello Schermo - Medio + ChatEmote"] = {
1240135,
},
["Automovimento dello Schermo - Medio"] = {
1240136,
},
["Influenzato dal Vuoto"] = {
1240138,
},
["[DNT] Heroic Spirit Healer Visual"] = {
1240147,
},
["Fiasca del Carnefice"] = {
1240148,
1246677,
},
["Vigilanza Onorevole"] = {
1240157,
},
["Vapori Rigeneranti"] = {
1240164,
1251599,
},
["11.2 K'aresh - Complex 01 - Rare - Malek'ta - Area Trigger"] = {
1240176,
},
["Fuoco Celestiale"] = {
1240185,
},
["Patto del Divoratore"] = {
1240187,
1241345,
},
["Stelle Scolpite"] = {
1240188,
},
["Presenza in Decadimento"] = {
1240190,
1240232,
},
["Soul Shear - NYI"] = {
1240192,
},
["Morso del Divoratore"] = {
1240201,
1241532,
1241534,
},
["Dono dello Sguardo Vuoto"] = {
1240202,
1241922,
},
["Raggio Focalizzato"] = {
1240203,
1245308,
1245309,
1245310,
1245311,
1245312,
1245313,
1245314,
1245428,
1245434,
},
["[DNT] Heroic Spirit Healer"] = {
1240207,
},
["Assalti Polverizzatori"] = {
1240210,
1240222,
1240257,
},
["Fiamma Effimera"] = {
1240217,
},
["Pietra del Ritorno Espressa del Direttore della P.O.S.T.A."] = {
1240219,
},
["Preparazione Calderone di Pozioni di Midnight"] = {
1240225,
1240267,
},
["Brulicatori Nati dal Vuoto"] = {
1240229,
1240231,
1240321,
1240322,
1241525,
1241526,
1241942,
1241943,
},
["Burrasca Brutale"] = {
1240235,
},
["Spruzzo Corroborante"] = {
1240237,
},
["Create Midnight Mana Potion (DNT)"] = {
1240238,
1240246,
},
["Create Light's Potential Potion (DNT)"] = {
1240239,
1240247,
},
["Create Potion of Zealotry (DNT)"] = {
1240241,
1240248,
},
["Create Potion of Recklessness (DNT)"] = {
1240242,
1240249,
},
["Create Draught of Rampant Abandon (DNT)"] = {
1240244,
1240250,
},
["Create Potion of Devoured Dreams (DNT)"] = {
1240245,
1240252,
},
["Teletrasporto: Horrower"] = {
1240254,
},
["Feign Death [DNT]"] = {
1240256,
1250209,
},
["Midnight Potion Cauldron Tracker (DNT)"] = {
1240258,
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
["Sfida di Elune"] = {
1240283,
1240285,
},
["Furia Tremante"] = {
1240286,
1240815,
},
["<DNT> Belt Acquire - Set 1st Element for Tootlip"] = {
1240293,
},
["Distruzione Totale"] = {
1240310,
},
["[DNT] Cowering from Weather pt. 0"] = {
1240316,
},
["[DNT] Cowering from Weather pt. 3"] = {
1240318,
},
["Costruzione Portale di Traslocazione"] = {
1240320,
1248062,
},
["Visioni Orripilanti"] = {
1240332,
1243069,
},
["[dnt] trigger volatile energy reservoir"] = {
1240335,
},
["[DNT] Test spell"] = {
1240349,
},
["[DNT] Activate Abductor Gate"] = {
1240353,
},
["Raccolta Cuscino da Seduta di Suramar Arancione"] = {
1240354,
},
["Raccolta Cuscino da Seduta di Suramar Rosso"] = {
1240355,
},
["Entropia Rifratta"] = {
1240356,
1241137,
},
["Raggio del Cristallo di Energia"] = {
1240362,
},
["Segnale - Velen"] = {
1240369,
},
["Cosmetic Cosmic Missile"] = {
1240370,
},
["Cosmetic Cosmic Missile (Missile)"] = {
1240371,
1291100,
},
["Tocco Contaminato"] = {
1240373,
},
["Arcane Missile On Bunny"] = {
1240374,
},
["Imperioso"] = {
1240379,
},
["Potenziamento Imperioso"] = {
1240381,
},
["[Do not use]Living Silk Barrier"] = {
1240382,
1240383,
1240393,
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
["Intreccio di Follia"] = {
1240394,
},
["Soffio Contaminante"] = {
1240395,
1240397,
},
["Cancel Elemental Auras [DNT]"] = {
1240402,
},
["Sguardo di Madre dei Fulmini"] = {
1240406,
},
["Preghiera della Madre dei Fulmini"] = {
1240407,
},
["Guglia Benedetta dal Fulmine"] = {
1240408,
},
["[DNT] Alert Visual"] = {
1240411,
},
["Collect [DNT] Silvermoon Small Platform - WMO - DO NOT USE"] = {
1240417,
},
["Apparizione Clone d'Ombra"] = {
1240435,
},
["Collect [DNT] Silvermoon Large Platform - WMO - DO NOT USE"] = {
1240438,
},
["Collect [DNT] Silvermoon Round Platform - WMO - DO NOT USE"] = {
1240439,
},
["Block Fog (DNT)"] = {
1240441,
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
["Evocazione: Stanza della Sfida"] = {
1240447,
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
["Cancel Volatile Surge"] = {
1240564,
},
["Fungato"] = {
1240569,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["[DNT] [Object Name]"] = {
1240575,
},
["Scivolata di Tachioni"] = {
1240576,
},
["Raccolta Stringa di Luci Sfarzose dei Goblin"] = {
1240580,
},
["Idle Anim Replacement"] = {
1240591,
},
["Set Target 1 [DNT]"] = {
1240592,
},
["Set Target 2 [DNT]"] = {
1240593,
},
["Set Target 3 [DNT]"] = {
1240594,
},
["Set Target 4 [DNT]"] = {
1240595,
},
["Set Target 5 [DNT]"] = {
1240596,
},
["Set Target 6 [DNT]"] = {
1240597,
},
["Set Target 7 [DNT]"] = {
1240598,
},
["Set Target 8 [DNT]"] = {
1240599,
},
["Set Target 9 [DNT]"] = {
1240600,
},
["Set Target 10 [DNT]"] = {
1240601,
},
["Set Target 11 [DNT]"] = {
1240602,
},
["Set Target 12 [DNT]"] = {
1240603,
},
["Set Target 13 [DNT]"] = {
1240604,
},
["Set Target 14 [DNT]"] = {
1240605,
},
["Set Target 15 [DNT]"] = {
1240606,
},
["Set Target 16 [DNT]"] = {
1240607,
},
["Set Target 17 [DNT]"] = {
1240608,
},
["Set Target 18 [DNT]"] = {
1240609,
},
["Set Target 19 [DNT]"] = {
1240610,
},
["Set Target 20 [DNT]"] = {
1240611,
},
["Set Target 21 [DNT]"] = {
1240612,
},
["Set Target 22 [DNT]"] = {
1240614,
},
["Set Target 23 [DNT]"] = {
1240615,
},
["Set Target 24 [DNT]"] = {
1240616,
},
["Set Target 25 [DNT]"] = {
1240617,
},
["Set Target 26 [DNT]"] = {
1240619,
},
["Set Target 27 [DNT]"] = {
1240620,
},
["Set Target 28 [DNT]"] = {
1240621,
},
["Set Target 29 [DNT]"] = {
1240622,
},
["Set Target 30 [DNT]"] = {
1240623,
},
["Set Zone 1 [DNT]"] = {
1240624,
},
["Set Zone 2 [DNT]"] = {
1240625,
},
["Set Zone 3 [DNT]"] = {
1240626,
},
["Set Zone 4 [DNT]"] = {
1240627,
},
["Set Difficulty 1 [DNT]"] = {
1240628,
},
["Set Difficulty 2 [DNT]"] = {
1240629,
},
["Set Difficulty 3 [DNT]"] = {
1240630,
},
["Reset Data [DNT]"] = {
1240631,
1271707,
},
["Krolusk Perlescente"] = {
1240632,
},
["Assorbimento d'Essenza"] = {
1240637,
1241238,
1262529,
1262530,
},
["[DNT-TEST] Happy Balloon Day! (LSH COPY)"] = {
1240644,
},
["Ago Arcano del Cucimana"] = {
1240700,
},
["Collasso Instabile"] = {
1240703,
},
["Vampata Astrale"] = {
1240705,
1240708,
1251092,
},
["Cancel Astral Burn"] = {
1240713,
},
["Inseguimento Tagliente"] = {
1240714,
1240717,
1240718,
1240726,
},
["Piastra Eterea"] = {
1240725,
1241382,
},
["[DNT] Prelaunch 03 Boss Event"] = {
1240740,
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
["Void Shard Visual [DNT]"] = {
1240747,
},
["Ride (DNT)"] = {
1240753,
},
["Bruciamagia"] = {
1240754,
1240756,
1240763,
1240765,
},
["[Do not use]Breath Noose"] = {
1240766,
},
["Trascinamento Viticcio Pianta Avvizzita"] = {
1240769,
},
["Rimozione Fungina"] = {
1240775,
},
["Vilsorgente"] = {
1240777,
1240778,
1247691,
},
["Soppresso"] = {
1240779,
},
["[DNT] Legion Remix - Global Creature Spawn"] = {
1240780,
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
["Channel: Cosmic Void Books Flying [DNT]"] = {
1240799,
},
["Artigli Putridi"] = {
1240802,
},
["Schianto Energizzato"] = {
1240811,
1240820,
1240821,
1240837,
},
["Strillo Abissale"] = {
1240828,
},
["Dummy Ping, conditioned [DNT]"] = {
1240829,
},
["Su"] = {
1240840,
},
["Giù"] = {
1240841,
},
["Random Choice - Normal [DNT]"] = {
1240867,
},
["[DNT] Altar A - Altar Active Aura"] = {
1240868,
},
["[DNT] Altar A - Rare Active Aura"] = {
1240871,
1242148,
},
["[DNT] Altar B - Altar Active Aura"] = {
1240876,
},
["[DNT] Altar B - Rare Active Aura"] = {
1240877,
1242406,
},
["[DNT] Altar C - Altar Active Aura"] = {
1240882,
},
["[DNT] Altar C - Rare Active Aura"] = {
1240883,
1242409,
},
["[DNT] [AUTOGEN] Collect Ornate Ironforge Bench - DO NOT USE - new asset coming"] = {
1240888,
},
["[DNT] [AUTOGEN] Collect Pyrewood Glass Bottle - DO NOT USE - duplicate"] = {
1240889,
},
["Periodic Widget Modifier (DNT)"] = {
1240895,
},
["Item - Evergreen - Meteor Scaling Token Dummy"] = {
1240903,
},
["Invocazione Fasica"] = {
1240904,
1240915,
1241172,
1241174,
},
["Eclissi Migliorata"] = {
1240906,
},
["Meteoriti"] = {
1240907,
1240913,
},
["Detonarcana Eradicante"] = {
1240916,
},
["[DNT] Arcane Beam Visual"] = {
1240917,
1247559,
1253556,
1254377,
1286700,
},
["Cancel Conv (DNT)"] = {
1240920,
},
["Raffica Erratica"] = {
1240925,
1240998,
1241000,
},
["Vertigini Arcane"] = {
1240993,
},
["Potere Indesiderato"] = {
1240999,
},
["Create Item - Outsider's Gear [DNT]"] = {
1241001,
},
["Effetto Sparizione Palla di Neve"] = {
1241006,
},
["UI Toast [DNT]"] = {
1241010,
},
["Ululato dall'Inferno"] = {
1241014,
},
["Ultimo Avvertimento"] = {
1241023,
1241032,
1258336,
},
["Rianimazione Caduto"] = {
1241033,
},
["[DNT]Solution Display Filter Aura"] = {
1241034,
},
["Paura dei Caduti"] = {
1241037,
},
["[DNT] 11.1.7 Diablo Promo - Fallen Coward"] = {
1241038,
1250637,
},
["[Do not use]Mystweave Tether"] = {
1241039,
1241040,
1241042,
1241043,
1241044,
1241053,
1241056,
1241060,
},
["[DNT] 11.1.7 Diablo Promo - Diabolic Bovine"] = {
1241041,
},
["[DNT] Prelaunch 04 Boss Event"] = {
1241052,
},
["Spazzata Atroce"] = {
1241058,
},
["[Do not use]Mystether Rupture"] = {
1241061,
},
["[DNT] Lightbloom Boss 3 Spirit Cosmetic State"] = {
1241064,
},
["Quest Bang [DNT]"] = {
1241065,
},
["Rilascio Spada"] = {
1241066,
},
["Spiriti della Vallata"] = {
1241067,
1241075,
},
["[DNT] Available for Petting"] = {
1241068,
},
["Mangiatore Traslocato"] = {
1241070,
},
["Accarezza Animale"] = {
1241073,
},
["Ultimo Pasto di Sthaarbs"] = {
1241076,
},
["Offerta dell'Assassino"] = {
1241078,
},
["[Do not use]Soulfire Convergence"] = {
1241084,
},
["Combat Phase - Void Fire (Small) [DNT]"] = {
1241085,
},
["Spore del Sogno"] = {
1241091,
},
["Combat Phase - Void Fire (Large) [DNT]"] = {
1241092,
},
["Add Leave Need [DNT]"] = {
1241094,
},
["Risolutezza di Niuzao"] = {
1241097,
1241109,
},
["Prestanza dell'Assassino"] = {
1241101,
},
["You Can Leave [DNT]"] = {
1241110,
1289288,
},
["Lascia Avviso"] = {
1241111,
},
["Teletrasporto: Portale Tremolante"] = {
1241112,
},
["Q04a - Distance Tracker (Periodic)/Detector Quest - Tracker Ping [DNT]"] = {
1241119,
},
["Push Loot Farstrider Recommendation (DNT)"] = {
1241126,
},
["Push Loot Blood Knight Recommendation (DNT)"] = {
1241127,
},
["You Can't Leave [DNT]"] = {
1241128,
1258072,
},
["Push Loot Magister Recommendation (DNT)"] = {
1241129,
},
["Compromesso"] = {
1241135,
1242619,
1242756,
},
["In un Tempo Più Sicuro"] = {
1241138,
},
["Gore Burst [DNT]"] = {
1241145,
},
["Covered in Gore [DNT]"] = {
1241146,
},
["Scatto Rancido"] = {
1241155,
1241176,
1241249,
},
["Interrogation (DNT)"] = {
1241156,
1241158,
},
["Urla dei Dannati"] = {
1241157,
1241160,
1241161,
1241177,
},
["Piuma della Luce"] = {
1241162,
1243559,
1270306,
1282400,
1282401,
1282407,
},
["Piuma del Vuoto"] = {
1241163,
1243560,
1270309,
1282409,
1282410,
1282411,
},
["Utilizzo della Forza"] = {
1241164,
},
["Banca Eterea: Pergamene Velate"] = {
1241165,
1241166,
},
["Piaga Virulenta (Eruzione)"] = {
1241167,
},
["Piaga del Terrore (Eruzione)"] = {
1241171,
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
["Offerta della Rigenerazione"] = {
1241187,
},
["Fortificazione Reshii"] = {
1241190,
},
["Offerta della Rapidità"] = {
1241191,
},
["[DNT] Sequenced Clues"] = {
1241195,
},
["[DNT] Second Clue"] = {
1241197,
},
["[DNT] Third Clue"] = {
1241198,
},
["[DNT] Heroic World Tier Scaling"] = {
1241201,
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
["[DNT] Challenge Shul'ka"] = {
1241207,
},
["[DNT] ReverseCast: Challenge Shul'ka"] = {
1241208,
},
["[DNT] Phase Phase burrower Cosmetic"] = {
1241209,
},
["[DNT] Butterfly Druid Ping"] = {
1241215,
},
["[DNT] Vision of Self"] = {
1241218,
},
["Presidio della Matriarca"] = {
1241219,
},
["Inoculazione Esplosiva"] = {
1241220,
},
["[DNT] Summon Vision of Self"] = {
1241222,
},
["Assalto della Melma"] = {
1241223,
},
["Emoadrenalina"] = {
1241226,
},
["Ornamenti di Tramarcana"] = {
1241227,
1241262,
},
["[DNT] Six Stacks"] = {
1241229,
},
["[DNT] Five Stacks"] = {
1241230,
},
["[DNT] Prelaunch 14 Boss Event"] = {
1241232,
},
["[DNT] Four Stacks"] = {
1241233,
},
["[DNT] Three Stacks"] = {
1241234,
},
["Bastone del Signore del Maleficio"] = {
1241235,
},
["[DNT] Two Stacks"] = {
1241236,
},
["[DNT] One Stacks"] = {
1241237,
},
["12.0 Delves - DevouringHost01 - V01 - Carry Object: Summon (Hufton)"] = {
1241256,
},
["[DNT] Brain Channel - Leaning forward/down, Inspecting"] = {
1241259,
},
["[DNT] Grab"] = {
1241261,
},
["Biga OC91"] = {
1241263,
},
["[DNT] Prelaunch 15 Boss Event"] = {
1241264,
},
["[DNT] Prelaunch 16 Boss Event"] = {
1241266,
},
["Rabbia di Lucevuota"] = {
1241267,
1241268,
},
["Fauce Tagliente"] = {
1241278,
},
["Scaglie Spinose"] = {
1241279,
1241281,
1241629,
1241630,
1260792,
1260793,
},
["Uovo Cinereo"] = {
1241280,
1241869,
1243217,
1243222,
1263450,
1267118,
},
["Braci di Belo'ren"] = {
1241282,
},
["Pick Aura [DNT]"] = {
1241284,
},
["Audacia di Tramarcana"] = {
1241289,
1241467,
},
["[DNT] Maintain Advert - Converse with Me"] = {
1241290,
},
["Slancio della Luce"] = {
1241291,
1241292,
1241293,
},
["Rintanamento Arcano"] = {
1241294,
1241297,
1241307,
1241310,
1241312,
1241330,
},
["Visione della Vera Vocazione"] = {
1241295,
},
["Fendente in Carica"] = {
1241298,
1241299,
1241308,
1241309,
},
["Arcanoscudo"] = {
1241303,
1255450,
},
["Attivazione Capsula d'Energia"] = {
1241314,
},
["[DNT] OC Delve Belt Initial Setting"] = {
1241315,
},
["Vuoto Cadente"] = {
1241317,
1250982,
1250993,
1250994,
},
["Raccolta Barile Rinforzato Puntuto"] = {
1241323,
},
["Pietra del Retaggio della Vera Vocazione - Visione"] = {
1241327,
},
["[DNT] Prelaunch 05 Boss Event"] = {
1241332,
},
["Picchiata Mortale"] = {
1241333,
1241875,
1246709,
},
["Rintanamento Spirapolvere"] = {
1241334,
1241336,
1241337,
1241342,
1241343,
1241344,
},
["[DNT]Generic Power Bar Color - Grey/Web"] = {
1241348,
},
["[DNT]Machine go Range"] = {
1241349,
},
["[DNT]Machine go LT"] = {
1241350,
},
["Visione della Guida della Dea"] = {
1241353,
},
["[DNT] Prelaunch 18 Boss Event"] = {
1241364,
},
["Raccolta Piattaforma a Trave di Roccavento"] = {
1241365,
},
["Pietra del Ritorno Demoniaca"] = {
1241367,
},
["Segnalatore del Caos"] = {
1241368,
1241370,
1241371,
1241372,
1241374,
1241375,
1241376,
1241377,
1241378,
1272246,
1272247,
1272248,
1272252,
1272253,
1272254,
1272257,
},
["[DNT] Brain Channel - Lean forward, Inspect (short)"] = {
1241369,
},
["[DNT] Void Stalker Emerge Area Trigger"] = {
1241373,
},
["[DNT] Summoned Chaos"] = {
1241379,
1252159,
},
["<DNT> Push Celestial Invitation"] = {
1241380,
},
["[DNT]cosmic missile"] = {
1241381,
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
["[DNT] Prelaunch 11 Boss Event"] = {
1241402,
},
["[DNT] Prelaunch 17 Boss Event"] = {
1241403,
},
["[DNT] Prelaunch 08 Rift Event"] = {
1241404,
},
["[DNT]Power up"] = {
1241407,
},
["[DNT] Prelaunch 10 Boss Event"] = {
1241408,
},
["[DNT] Prelaunch 12 Boss Event"] = {
1241411,
},
["[DNT] Prelaunch 06 Boss Event"] = {
1241415,
},
["[DNT] Prelaunch 09 Boss Event"] = {
1241416,
},
["Riposizionamento Evasivo"] = {
1241419,
1241420,
1241513,
},
["[DNT] Modify Gravity"] = {
1241422,
},
["Cosmetic - Entangling Roots Visual - At Feet"] = {
1241424,
},
["Ritirata Temporale"] = {
1241425,
},
["Assalto Luttuoso"] = {
1241427,
},
["Gran Destriero di Inarius"] = {
1241429,
},
["Void Beam to Focus [DNT]"] = {
1241461,
},
["Tomba Glaciale"] = {
1241463,
1241464,
1241468,
1241533,
1241556,
},
["Marchio di Fuocoazzurro"] = {
1241500,
1241543,
1241550,
1241555,
1241559,
1241563,
},
["Conflagrazione Radiosa"] = {
1241502,
},
["Richiamo del Virtuoso"] = {
1241511,
},
["No Highlight Exclusion Aura [DNT]"] = {
1241516,
},
["Vuoto del Pozzo Tetro"] = {
1241518,
},
["Apertura Portali Capitali"] = {
1241527,
},
["Intuizione Abile"] = {
1241530,
},
["Fede Bruciante"] = {
1241531,
},
["Sonno Incantato"] = {
1241536,
1241539,
},
["Campane dei Cieli"] = {
1241542,
},
["Benedizioni del Pozzo Solare"] = {
1241545,
1241552,
},
["Addestramento Strategico della Lama del Crepuscolo"] = {
1241557,
1249102,
},
["Active Ambush [DNT]"] = {
1241561,
},
["Baluardo del Crepuscolo"] = {
1241564,
1254715,
1254718,
},
["Impeto del Vespro Avvizzente"] = {
1241565,
1241568,
1241572,
},
["Ambush Blocker [DNT]"] = {
1241566,
},
["Blood Elf - Hold Void Crystal [DNT]"] = {
1241579,
},
["Imboscata Mirata"] = {
1241591,
},
["Morsi Putrescenti"] = {
1241598,
1241628,
},
["Risolutezza Vendicativa"] = {
1241600,
},
["Cascata Rovinosa"] = {
1241602,
1242243,
1242246,
1242248,
1242249,
1242490,
},
["Pronto a entrare a Tazavesh, il Bazar Celato"] = {
1241604,
1241859,
1241861,
},
["Sbarramento Maledetto"] = {
1241609,
1241610,
1241611,
1241614,
1241973,
1253070,
1253072,
1253208,
1253449,
},
["Pergamena della Resistenza"] = {
1241625,
1249543,
},
["Ornamenti di Seta del Fuoco Solare"] = {
1241632,
},
["Editto della Lucevuota"] = {
1241640,
1241678,
},
["Spazzate Balzanti"] = {
1241641,
1241644,
1241647,
},
["Editto della Luce"] = {
1241646,
1261217,
1265781,
},
["Sacrificio Ombra del Vuoto"] = {
1241648,
},
["Recupero Vincolo"] = {
1241650,
},
["Benedizioni del Pozzo Lunare"] = {
1241653,
},
["Set: Eleganza Cremisi di Lana'thel"] = {
1241657,
},
["Tormentato dall'Ombra"] = {
1241658,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Spawn Spell (Hufton)"] = {
1241673,
},
["Sermoni sulla Saggezza"] = {
1241674,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Interact (Hufton)"] = {
1241675,
},
["Editto del Vuoto"] = {
1241676,
1261218,
1265793,
},
["Sendrax History (DNT)"] = {
1241684,
},
["Sintesi Fiorente"] = {
1241685,
},
["Contusione d'Ombrartiglio"] = {
1241686,
1241692,
1241768,
1241769,
1241770,
1241807,
1241808,
1241836,
1244012,
1244097,
1244100,
1244101,
1244114,
1244293,
1272328,
1272329,
1273152,
1273153,
1281906,
1281954,
},
["[DNT] Obelisk Check"] = {
1241697,
},
["[DNT] Obelisk Spawned"] = {
1241698,
},
["[DNT] Spawn Obelisk"] = {
1241701,
1272255,
},
["Ali della libertà"] = {
1241704,
},
["Superiorità Numerica"] = {
1241705,
},
["Marcia della Follia"] = {
1241707,
1244158,
},
["Cadaveri Fase 4"] = {
1241709,
},
["Barriera Serafica"] = {
1241714,
1241717,
},
["[DNT] Obelisk Visuals"] = {
1241731,
},
["[DNT] Void Orb Visual"] = {
1241746,
1242519,
},
["Vilannusatore Radicaruggine"] = {
1241750,
},
["Richiesta Offerta"] = {
1241752,
1241814,
1252196,
},
["Infusione del Portale"] = {
1241753,
1241776,
1241777,
1241778,
1242162,
1242185,
},
["Portale della Guardia dell'Ombra"] = {
1241754,
1241772,
1241781,
},
["[DNT] Void Orb Credit"] = {
1241755,
1242520,
1258108,
},
["Vilannusatore Dentefosco"] = {
1241756,
},
["Offerta del Patto"] = {
1241757,
},
["Consapevolezza Geniale"] = {
1241759,
},
["Vilannusatore Pelostantio"] = {
1241760,
},
["Precisione del Dragofalco"] = {
1241761,
},
["Focus Frenetico"] = {
1241762,
},
["Vilannusatore Cornotorvo"] = {
1241763,
},
["Tenacia della Natura"] = {
1241764,
},
["Conduttura di Mana"] = {
1241765,
1241787,
1241790,
1241791,
1241793,
1241795,
1241796,
},
["[DNT] On Quest Accept - Event"] = {
1241771,
},
["Autosintesi"] = {
1241773,
},
["Frenesia Frantumante"] = {
1241774,
1241832,
1243875,
},
["Despawn Ambush [DNT]"] = {
1241775,
},
["Artigli Macchiati di Sangue Nero"] = {
1241779,
},
["[DNT] Outsiders helped"] = {
1241780,
},
["Artiglio Benedetto dalla Luce"] = {
1241783,
1241799,
},
["Artigli di Halazzi"] = {
1241784,
1252814,
},
["Dali"] = {
1241794,
},
["Idolo di Pietra Maledetto"] = {
1241801,
1241806,
1241809,
1242326,
},
["[DNT] Arriving to Cave"] = {
1241804,
},
["[DNT] Entering the Cave"] = {
1241811,
},
["12.0 Delves - DevouringHost01 - All - Destroy Items (Hufton)"] = {
1241815,
},
["Trasporto Arma ad Asta"] = {
1241816,
1243148,
},
["Obelisco Fuoritempo della Rapidità"] = {
1241820,
},
["Sfera del Mare"] = {
1241823,
},
["Obelisco Fuoritempo della Rigenerazione"] = {
1241825,
},
["Obelisco Fuoritempo dell'Assassino"] = {
1241826,
},
["[DNT] Give me your buff!"] = {
1241827,
},
["Passo d'Onda"] = {
1241830,
},
["Addestramento Reattivo della Lama del Crepuscolo"] = {
1241835,
},
["Chiazza di Luce"] = {
1241838,
1241840,
},
["\"In Fiamme\""] = {
1241839,
},
["Chiazza di Vuoto"] = {
1241841,
1241845,
},
["Essenza di Aln'hara"] = {
1241846,
1259755,
1259762,
},
["Devozione Empia"] = {
1241858,
1270491,
},
["[DNT] Brain Channel - Lean forward, Use (short)"] = {
1241860,
},
["Prey Scouting Map Validation Aura [DNT]"] = {
1241863,
},
["[DNT] Boss 02 Hiding Aura"] = {
1241865,
},
["[DNT] Boss 02 RP Teleport"] = {
1241873,
},
["Forma della Luce"] = {
1241878,
1244536,
},
["Colto di Sorpresa"] = {
1241884,
},
["[DNT] Kobyss Movement Speed Boost - Cosmetic"] = {
1241885,
},
["Riflessi Rallentati"] = {
1241886,
},
["12.0 Delves - DevouringHost01 - V01 - Dead Solider: Spawn Spell (Hufton)"] = {
1241907,
},
["[DNT] Speed Boost - Fake"] = {
1241909,
1242100,
},
["En'liahn Periodic Cosmetic Stun [DNT]"] = {
1241921,
},
["Trasporto Dardo di Balista"] = {
1241928,
},
["Vista del Vuoto"] = {
1241929,
},
["Problemi di Portali"] = {
1241931,
},
["Convergenza di Lucevuota"] = {
1241932,
1242515,
1242517,
1261446,
},
["En'liahn Periodic Cosmetic Stun - Controller for Summoned En'liahn [DNT]"] = {
1241933,
},
["[DNT] Spawn M loop 1"] = {
1241936,
},
["Immolazione dell'Anima"] = {
1241937,
1242475,
1266696,
},
["Cosmetic - SitChairLow and Eat Apple"] = {
1241939,
},
["[DNT] Summon Fidoficus"] = {
1241941,
1241955,
},
["Veggenza Alleati"] = {
1241944,
},
["Sacrificio Idra"] = {
1241947,
},
["Start RTC: Allies [DNT]"] = {
1241950,
},
["Jump: Allies [DNT]"] = {
1241951,
},
["Benedizione della Rigenerazione"] = {
1241952,
},
["Q04b - First Aln'haran Tear collapsed - Kill Credit with Label to Player Only [DNT]"] = {
1241953,
},
["Globo Rigenerante"] = {
1241956,
},
["Offerta alla Brutalità"] = {
1241957,
},
["Anello del Marciume"] = {
1241962,
1241977,
1241990,
1242004,
},
["[DNT] Spawn M loop 3"] = {
1241963,
},
["Credit: Injured Allies Observed [DNT]"] = {
1241970,
},
["Veggenza Nemici"] = {
1241971,
},
["Veggenza Prigionieri"] = {
1241972,
},
["Jump: Voidstalker Look [DNT]"] = {
1241974,
},
["Start RTC: Voidstalker [DNT]"] = {
1241975,
},
["Credit: Voidstalker Observed [DNT]"] = {
1241976,
},
["Jump: Captured [DNT]"] = {
1241978,
},
["Start RTC: Captured [DNT]"] = {
1241979,
},
["Credit: Captured Observed [DNT]"] = {
1241980,
},
["Bomba a Tempo K'areshi"] = {
1241991,
1242024,
1242033,
},
["Penna della Luce"] = {
1241992,
1242093,
1242232,
1263430,
},
["Offerta dello Sfidante"] = {
1241993,
},
["Rilevamento Traiettoria"] = {
1241994,
},
["Echi del Destino"] = {
1242000,
1242006,
},
["[DNT] Prelaunch 07 Boss Event"] = {
1242001,
},
["Tentativo di Disarmo Trappola"] = {
1242005,
1259286,
1259477,
},
["[DNT] Prelaunch 13 Boss Event"] = {
1242007,
},
["Conflagrazione Improvvisa"] = {
1242009,
},
["Alafiamma Evocato"] = {
1242012,
},
["[DNT] Fade"] = {
1242014,
1244256,
},
["[DNT] 11.1.7 Diablo Promo Treasure Goblin - Affix - Health Globes - Bunny"] = {
1242015,
},
["Lancia dell'Esplosione d'Ombra"] = {
1242028,
1242041,
1242045,
1242048,
1242070,
},
["Pulsazione Inquietante"] = {
1242030,
},
["Echi Gemelli"] = {
1242031,
1242759,
},
["[DNT] Inscribed Oar"] = {
1242037,
},
["Frenesia dell'Oro Falso"] = {
1242043,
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
["Aggressione Intensificata"] = {
1242072,
1242074,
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
["Penna del Vuoto"] = {
1242091,
1242094,
1242234,
1263435,
},
["[DNT] Speed Boost - Fake - Revealed"] = {
1242103,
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
["[DNT] Speed Boost - Fake - Warning"] = {
1242113,
},
["Plasmatura dei Sogni"] = {
1242114,
1242115,
1242116,
},
["Raccolta Lampadario dei Ferroscuro"] = {
1242117,
},
["Marea Galvanica"] = {
1242118,
},
["Frenesia della Veglia"] = {
1242119,
1242122,
1242125,
},
["Fuoco della Fenice"] = {
1242127,
1242129,
},
["Goal Area Trigger (DNT)"] = {
1242132,
},
["Ingurgitamento d'Anima"] = {
1242133,
},
["[TEMP] Abundance - Enchanting - Combat Phase"] = {
1242141,
},
["Raggio di Bagnosole"] = {
1242149,
},
["[DNT] M loop 1 pre"] = {
1242150,
},
["[DNT] LT Shine before spawn"] = {
1242155,
},
["Conseguenze del Pozzo dell'Alba"] = {
1242160,
},
["[dnt] Ethereal missile"] = {
1242166,
},
["Trasporto Aiuti"] = {
1242168,
},
["Spira Necrotica"] = {
1242172,
1242174,
1242175,
1242178,
1256194,
},
["Raccolta Tende Legate a Destra Eleganti"] = {
1242176,
},
["Morbo del Custode della Luce"] = {
1242180,
1242200,
1242213,
1254046,
},
["[DNT] Orweyna Walking to War Gear"] = {
1242181,
},
["Oppressivo"] = {
1242182,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Spawn Spell (Hufton)"] = {
1242190,
},
["Sollevazione Selvaggia"] = {
1242192,
1275887,
},
["Prosciugamento del Potenziale"] = {
1242193,
1242201,
1245476,
1253738,
1253741,
},
["Tempesta in Aumento"] = {
1242203,
},
["Conseguenze Brucianti"] = {
1242208,
1242212,
1242222,
},
["Geloguardia"] = {
1242228,
},
["Mal di Teletrasporto"] = {
1242233,
1261411,
},
["Impazienza di Nostwin"] = {
1242240,
},
["Diffusione del Morbo"] = {
1242244,
},
["Corsa Temporale"] = {
1242245,
1243496,
},
["Vincolo Energetico"] = {
1242250,
},
["Portale Inquietante"] = {
1242251,
1242267,
1242268,
1242633,
1242638,
1242641,
1242676,
1242677,
1242695,
},
["Linfa Viscosa"] = {
1242254,
},
["[DNT] 1 Hour Spawn Timer"] = {
1242256,
},
["Penne Infuse"] = {
1242260,
1282768,
1282776,
},
["Rubabirra Pelombra"] = {
1242265,
},
["Ala del Vuoto Reale"] = {
1242272,
},
["Sparizione Ghoul Minore"] = {
1242274,
},
["[DNT] No Flirting"] = {
1242275,
},
["Chiamata della Legione: Inquisitore Infernale"] = {
1242276,
},
["[DNT] Air Tank Cosmetic"] = {
1242277,
},
["Sfiato Cruento"] = {
1242278,
1242282,
},
["[DNT] machine Shine before spawn"] = {
1242288,
},
["Signore dei Morti"] = {
1242289,
1256813,
1292072,
1293166,
},
["[DNT] M loop 2 pre"] = {
1242290,
},
["[DNT] M loop 3 pre"] = {
1242291,
},
["[DNT] Pre- machine visual Check"] = {
1242292,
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
["Striscia Inquieta"] = {
1242303,
},
["Custom Hunt [DNT]"] = {
1242305,
},
["Impeto del Flusso"] = {
1242325,
1243506,
1243544,
1243570,
1243578,
1243611,
1243620,
1243624,
1243649,
1243663,
1243669,
1247397,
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
["Risucchiatore di Velocità"] = {
1242340,
1242341,
1242342,
},
["Sintonia con l'Etere"] = {
1242344,
1242345,
1242346,
},
["Potenziamento Abbuffato d'Anime"] = {
1242347,
},
["[DNT] Ping Compressed Air"] = {
1242348,
},
["Tsunami Arcano"] = {
1242357,
1245422,
},
["Portal: Voidstorm Muster Point [DNT]"] = {
1242359,
1285019,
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
["Chiamata della Legione: Scorticatore Infernale"] = {
1242368,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Salto Infernale"] = {
1242371,
1242378,
1277058,
1277094,
},
["Summon Anguish [DNT]"] = {
1242379,
1242380,
1242385,
},
["Fenditura Erratica"] = {
1242388,
1243941,
1244112,
1246616,
},
["Rubanima Infernale"] = {
1242390,
},
["Chiamata della Legione: Carceriere Infernale"] = {
1242391,
},
["Sean's Blocking Aura (DNT)"] = {
1242392,
},
["Balzo Fasico"] = {
1242410,
1242414,
1242421,
1242432,
},
["[DNT] Delves Boss Underwater Effect"] = {
1242411,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["Esplosione Brutale"] = {
1242426,
},
["Trap Activated [DNT]"] = {
1242427,
},
["Despawn Ping [DNT]"] = {
1242428,
},
["[DNT]DO not target me if I have this Soulfire Convergence"] = {
1242429,
},
["[DNT]DO not target me if I have Soulfray Annihilation"] = {
1242434,
},
["Conversazione Accettazione Missione da Arator Guardiano"] = {
1242435,
},
["Carica Arrabbiata"] = {
1242453,
1242543,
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
["Lama Soffusa di Vuoto"] = {
1242465,
1242466,
},
["Vitalità Serena"] = {
1242468,
1285660,
},
["[DNT] Galvanic Tide - Base"] = {
1242491,
},
["Vacuità"] = {
1242492,
1242504,
1281403,
1281404,
1281408,
},
["[DNT] Voidling"] = {
1242494,
},
["Funesto"] = {
1242495,
},
["Catastrofico"] = {
1242496,
},
["Eco di Detonazione Mentale"] = {
1242498,
},
["Pezzo di Marciume"] = {
1242499,
1242501,
1314991,
},
["KristyTest"] = {
1242505,
},
["Pietra del Ritorno Cosmica"] = {
1242509,
1261068,
},
["Pagine che Prendono Vita"] = {
1242510,
1252945,
1252959,
1279802,
1286887,
1304315,
},
["Richiamo del Voladune"] = {
1242521,
1244891,
},
["Evocazione: Inseguitore Distorcente"] = {
1242534,
},
["Segnale ad Arator: Ritorno dalle Missioni"] = {
1242544,
},
["Artigli Fantasma"] = {
1242547,
1242552,
},
["Dissolve In Visual"] = {
1242548,
},
["[DNT] Stop dressing like that"] = {
1242549,
},
["Falce del Decadimento"] = {
1242561,
1282565,
},
["Verme Frenetico Faucenera"] = {
1242590,
1242591,
1242593,
1242595,
1242603,
1242605,
1242606,
1242612,
1242615,
1242617,
1242644,
1243004,
},
["Corruzione Purtrescente"] = {
1242601,
},
["Obelisco Fuoritempo della Brutalità"] = {
1242607,
},
["Obelisco Fuoritempo del Vuoto"] = {
1242609,
},
["Obelisco Fuoritempo dello Sfidante"] = {
1242610,
},
["Obelisco Fuoritempo del Patto"] = {
1242611,
},
["Pioggia di Morbo"] = {
1242616,
1271967,
1271974,
1271975,
1272116,
},
["[DNT] Leviathan Cosmetic Aura"] = {
1242620,
},
["Evocazione: Demone Guardiano Sfidante"] = {
1242621,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Wrath of Void (DNT)"] = {
1242626,
},
["Cercatori Verdeggianti"] = {
1242648,
1258588,
},
["Soffio della Fioritura di Luce"] = {
1242664,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: ChannelCastDirected and Cower (Hufton)"] = {
1242665,
},
["Oscurità Calante"] = {
1242666,
1258608,
},
["Lame dell'Ombra"] = {
1242678,
1242681,
1280918,
},
["Fiormarcio"] = {
1242691,
1242749,
1242969,
},
["Supporto di Alleria"] = {
1242696,
1242709,
},
["Sincronizzazione Armonie"] = {
1242699,
},
["[DNT] Quest - Accept"] = {
1242701,
1243525,
},
["[DNT] Z3 Quest Accept"] = {
1242702,
},
["[DNT] Test Sound Water Boiling Bolt"] = {
1242741,
1244595,
},
["[DNT] Ping Flyers"] = {
1242744,
},
["Equipaggiamento Forzato Scudo della Guardia Elfo del Sangue"] = {
1242746,
1303836,
},
["Maleficio dell'Assorbimento Potenziato"] = {
1242751,
1242754,
1242755,
1242760,
},
["Ricettacolo Indegno"] = {
1242752,
},
["Impeto Corroborante"] = {
1242757,
1242761,
1242767,
1242785,
},
["Frammentanime Migliorato"] = {
1242763,
},
["Dolce Liberazione"] = {
1242768,
1244307,
},
["[DNT] Test Sound Water Underwater Bolt Large"] = {
1242771,
},
["Runa dell'Elusione Potenziata"] = {
1242772,
1242773,
1242774,
},
["Andatura dei Lungopasso"] = {
1242775,
},
["Etereo Consumato"] = {
1242777,
1242780,
},
["Minaccia Fantasma"] = {
1242779,
},
["Sferzata Arcana"] = {
1242784,
},
["Atrio Ombrale - Giorno 1"] = {
1242786,
},
["Taglio Irruente"] = {
1242790,
1242797,
1242810,
},
["Incubazione delle Fiamme"] = {
1242792,
1283491,
},
["Benedizione della Velocità Potenziata"] = {
1242798,
1242799,
1242800,
1242807,
},
["Fiamme di Luce"] = {
1242803,
},
["Vento di Fuoco Effimero"] = {
1242804,
1242812,
},
["Raccolta Libreria di Orgrimmar Bassa"] = {
1242811,
},
["Raccolta Traliccio di Legno Robusto"] = {
1242813,
},
["Fiamme di Vuoto"] = {
1242815,
},
["[DNT] Outsider Found"] = {
1242818,
},
["Massa Vivente"] = {
1242823,
1242989,
},
["Infusione di Energia Reshii"] = {
1242841,
1242842,
},
["Tesoro Inaspettato"] = {
1242844,
1242845,
},
["12.0 Delves - DevouringHost - Submerge (Hufton)"] = {
1242846,
},
["Guidatore della Scialuppa"] = {
1242847,
1242848,
1242852,
1242854,
1242859,
1242861,
1242876,
1242898,
1242899,
1242908,
1244239,
1244240,
1244241,
1244288,
1249195,
1249196,
1249197,
},
["[DNT] Show Siphon Energy"] = {
1242849,
},
["Espulsione Parassita"] = {
1242850,
1242864,
1242865,
1254199,
1265015,
1265016,
1275554,
1275555,
1275556,
1275557,
1275558,
1283297,
1283298,
},
["[DNT] Siphon Energy"] = {
1242851,
},
["Bocciolo di Aln'hara"] = {
1242855,
},
["Zampata Echeggiante"] = {
1242860,
1242868,
1242869,
1242887,
1242976,
1256331,
},
["Dubbio Instillato"] = {
1242862,
},
["Scritches and Scratches On Me (DNT)"] = {
1242863,
},
["Cervelli IA - DruidCatRake"] = {
1242870,
},
["Grida di un Cielo Dimenticato: An'xoth"] = {
1242875,
},
["Gravità Abissale"] = {
1242881,
},
["Petali Digrignanti"] = {
1242889,
1242890,
},
["[DNT] Take Fish"] = {
1242891,
1242892,
1242893,
1242894,
},
["Grida di un Cielo Dimenticato: An'zuq"] = {
1242895,
},
["Echo Spawn FX [DNT]"] = {
1242896,
},
["Grida di un Cielo Dimenticato: An'shuul"] = {
1242897,
},
["Implosione Abissale"] = {
1242901,
},
["Maintain Summon [DNT]"] = {
1242902,
1302324,
},
["Nova dell'Anima"] = {
1242903,
},
["Ceneri di Belo'ren"] = {
1242904,
},
["[DNT] Warning Decal"] = {
1242906,
},
["Infusione di Giada"] = {
1242910,
},
["Benedizione della Cappellana"] = {
1242914,
1243075,
},
["Tecniche Proibite"] = {
1242917,
},
["Summon Prey [DNT]"] = {
1242919,
1242922,
1242923,
1242924,
1242925,
1242926,
1242927,
1242928,
1242929,
1242930,
1242931,
1242932,
1242933,
1242934,
1242935,
1242936,
1242937,
1242938,
1242939,
1242940,
1242941,
1242942,
1242943,
1242944,
1242945,
1242946,
1242947,
1242948,
1242949,
1242950,
1302320,
1302321,
1302322,
1302323,
},
["[DNT] Brain Channel - dummy (5 mins/movement breaks)"] = {
1242920,
},
["Treno Merci"] = {
1242921,
},
["Eco di Nalorakk"] = {
1242953,
},
["Tutti Insieme"] = {
1242955,
1242960,
},
["[DNT] Conversation Starter"] = {
1242959,
},
["AI Brains - Chat Periodic (NO CHANNEL) - Pt 01 - Breakable [DNT]"] = {
1242961,
},
["Override Aura [DNT]"] = {
1242970,
},
["Echi Radiosi"] = {
1242981,
},
["[DNT] Creature - Summon Cover"] = {
1242985,
},
["Espulsione d'Ombra"] = {
1242993,
},
["Eco di Vuoto"] = {
1242996,
1243024,
1243026,
1245975,
},
["[DNT] Darkmaw Frenzy Cosmetic"] = {
1242999,
},
["Furia del Dio della Guerra"] = {
1243002,
1243011,
1243015,
1243029,
1243273,
1243488,
},
["Meccanotuta Forgiata nella Luce"] = {
1243003,
},
["Perseveranza di Momentus"] = {
1243005,
1243008,
},
["Puntura Slegata"] = {
1243010,
1243019,
1243023,
1243027,
},
["Velocità Predatoria"] = {
1243012,
},
["Schianto di Sabbia"] = {
1243017,
},
["Artigli Gemelli"] = {
1243020,
},
["Furia degli Dei della Guerra"] = {
1243025,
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
["Reliquia Appesa"] = {
1243061,
},
["Il Destino dei Divorati"] = {
1243062,
},
["[DNT] Checkpoint Stone Despawn"] = {
1243065,
},
["Fardello di Guerra"] = {
1243078,
1249100,
},
["Meditazione in Battaglia"] = {
1243097,
},
["Spirito Fluente"] = {
1243104,
},
["[DNT] Challenge Venel Lightblood"] = {
1243107,
},
["Dispersione della Nebbia"] = {
1243110,
1243112,
},
["Zanna Distorcente Incorporea"] = {
1243118,
1243121,
1243308,
1243415,
},
["[DNT] Brain Channel [SITTING] - dummy (5 mins/movement breaks)"] = {
1243123,
},
["12.0 Delves - DevouringHost01 - V01 - Pickup and Carry: Summon (Hufton)"] = {
1243128,
},
["Artigli Radiosi"] = {
1243131,
},
["[DNT] Brain Channel - SitGround and Talk Breakable"] = {
1243132,
},
["Assalto Distorcente Incorporeo"] = {
1243133,
},
["Granulo del Vuoto B"] = {
1243134,
},
["Granulo del Vuoto C"] = {
1243135,
},
["Granulo del Vuoto D"] = {
1243136,
},
["Montante Vendicativo"] = {
1243140,
1243141,
1243142,
1243340,
},
["Rimozione Aura: Esplorazione Fasica"] = {
1243146,
},
["Bomba in Picchiata Fiorente"] = {
1243149,
},
["Eat My Corpse (DNT)"] = {
1243152,
},
["Via della Serpe"] = {
1243155,
},
["Silk Ball [DNT]"] = {
1243160,
},
["Benedizione: Salute Vittoriosa"] = {
1243161,
1273317,
},
["Accompagnato da Chana e Iz'ken"] = {
1243163,
},
["Breccia del Contenimento"] = {
1243165,
1243272,
},
["<DNT> Summon Chana"] = {
1243168,
},
["Benedizione: Vittoria del Rilassamento"] = {
1243171,
1273336,
},
["<DNT> Summon Iz'ken"] = {
1243172,
},
["Benedizione: Ondate Vittoriose"] = {
1243173,
1273348,
},
["Benedizione: Presenza del Vincitore"] = {
1243174,
1276083,
},
["Benedizione: Mercante del Branco della Vittoria"] = {
1243175,
1273359,
},
["Benedizione: Vittoria Tramite Sotterfugio"] = {
1243176,
1273372,
},
["Benedizione: Scatto Abbondante"] = {
1243177,
1273402,
},
["Benedizione: Vittoria a Qualunque Costo"] = {
1243178,
1273699,
1283756,
},
["Benedizione: Crescita Vittoriosa"] = {
1243179,
1274177,
},
["Benedizione: Caccia Interminabile"] = {
1243184,
1273318,
},
["Benedizione: Caccia alla Semplicità"] = {
1243185,
1273339,
},
["Benedizione: Adattamento Devoto"] = {
1243186,
1277714,
},
["Benedizione: Guadagno Garantito"] = {
1243187,
1276094,
},
["Benedizione: Mercante del Branco della Caccia"] = {
1243189,
1273360,
},
["Benedizione: Caccia Scaltra"] = {
1243190,
1273391,
},
["Benedizione: Guida del Raccolto"] = {
1243191,
1273404,
1281578,
},
["Benedizione: Scommessa del Predatore"] = {
1243192,
1274009,
1280904,
},
["Benedizione: Cacciatore Paziente"] = {
1243193,
1274308,
1274311,
},
["Benedizione: Fiamma della Vitalità"] = {
1243194,
1273324,
},
["Benedizione: Fiamma Fluente"] = {
1243195,
1277707,
},
["Benedizione: Fiamma Galleggiante"] = {
1243196,
1273353,
},
["Benedizione: Fiamma Stregante"] = {
1243197,
1276099,
},
["Benedizione: Mercante del Branco del Fuoco"] = {
1243198,
1273361,
},
["Benedizione: Fiamma Strisciante"] = {
1243200,
1273395,
},
["Benedizione: Fretta del Raccolto"] = {
1243201,
1273405,
},
["Benedizione: Vetro Vorace"] = {
1243202,
1273696,
},
["Benedizione: Fiamma della Prosperità"] = {
1243203,
1274391,
1274452,
},
["Benedizione: Guerra di Logoramento"] = {
1243204,
1273332,
},
["Benedizione: Vittoria Contro le Minacce"] = {
1243205,
1273345,
1273346,
1273347,
1276233,
},
["Benedizione: Guerra alle Correnti"] = {
1243206,
1273354,
},
["Benedizione: Segnato dalla Guerra"] = {
1243207,
1276107,
},
["Benedizione: Mercante del Branco della Guerra"] = {
1243208,
1273362,
},
["Benedizione: Preparativi di Guerra"] = {
1243209,
1273399,
},
["Benedizione: Stabilità dell'Abbondanza"] = {
1243210,
1273457,
1273519,
1273535,
},
["Benedizione: Banchetto Avventato"] = {
1243211,
1274138,
},
["Benedizione: Esperienza di Comando"] = {
1243213,
},
["Blessing: Eagle-Pangolin (WIP)"] = {
1243214,
},
["Blessing: Eagle/Capybara (WIP)"] = {
1243215,
},
["Blessing: Eagle/Threshadon (WIP)"] = {
1243216,
},
["Melma Oscura"] = {
1243220,
1243270,
},
["Blessing: Eagle/Snapdragon (WIP)"] = {
1243221,
},
["Blessing: Eagle/Mammoth (WIP)"] = {
1243223,
},
["Vereesa Vicina"] = {
1243224,
1243250,
},
["Blessing: Eagle/Spider (WIP)"] = {
1243225,
},
["Blessing: Eagle/Rat (WIP)"] = {
1243226,
},
["Blessing: Eagle/Shark (WIP)"] = {
1243227,
},
["Blessing: Eagle/Giant (WIP)"] = {
1243228,
},
["Blessing: Lynx/Pangolin (WIP)"] = {
1243230,
},
["Blessing: Lynx/Capybara (WIP)"] = {
1243231,
},
["Blessing: Lynx/Threshadon (WIP)"] = {
1243232,
},
["Blessing: Lynx/Snapdragon (WIP)"] = {
1243233,
},
["Blessing: Lynx/Mammoth (WIP)"] = {
1243234,
},
["Blessing: Lynx/Spider (WIP)"] = {
1243235,
},
["Blessing: Lynx/Rat (WIP)"] = {
1243236,
},
["Blessing: Lynx/Shark (WIP)"] = {
1243238,
},
["Blessing: Lynx/Giant (WIP)"] = {
1243239,
},
["Blessing: Dragonhawk/Pangolin (WIP)"] = {
1243240,
},
["Blessing: Dragonhawk/Capybara (WIP)"] = {
1243241,
},
["Blessing: Dragonhawk/Threshadon (WIP)"] = {
1243243,
},
["Blessing: Dragonhawk/Snapdragon (WIP)"] = {
1243244,
},
["Blessing: Dragonhawk/Mammoth (WIP)"] = {
1243245,
},
["Blessing: Dragonhawk/Spider (WIP)"] = {
1243246,
},
["Blessing: Dragonhawk/Rat (WIP)"] = {
1243247,
},
["Blessing: Dragonhawk/Shark (WIP)"] = {
1243248,
},
["Blessing: Dragonhawk/Giant (WIP)"] = {
1243249,
},
["Blessing: Bear/Pangolin (WIP)"] = {
1243252,
},
["Blessing: Bear/Capybara (WIP)"] = {
1243253,
},
["Blessing: Bear/Threshadon (WIP)"] = {
1243254,
},
["Blessing: Bear/Snapdragon (WIP)"] = {
1243255,
},
["Blessing: Bear/Giant (WIP)"] = {
1243256,
},
["Blessing: Bear/Shark (WIP)"] = {
1243257,
},
["Cercatori della Fioritura di Luce"] = {
1243258,
1243260,
1243261,
},
["Blessing: Bear/Mammoth (WIP)"] = {
1243259,
},
["Blessing: Bear/Spider (WIP)"] = {
1243262,
},
["Blessing: Bear/Rat (WIP)"] = {
1243263,
},
["Area di Sorveglianza"] = {
1243271,
},
["Lancio Scarti"] = {
1243275,
},
["Ysera Corrupted (DNT)"] = {
1243276,
},
["Ysera Death  (DNT)"] = {
1243277,
},
["Ysera Rebirth  (DNT)"] = {
1243278,
},
["Vereesa Vicina (Pulizia)"] = {
1243279,
},
["Entropia Instabile"] = {
1243282,
},
["[DNT] Collect"] = {
1243303,
},
["Detonazione Tempesta Nulla"] = {
1243304,
1243305,
},
["Fiamma Immortale"] = {
1243320,
},
["Aethas Vicino"] = {
1243321,
1243324,
},
["Introduzione a K'aresh"] = {
1243322,
},
["Aethas Vicino (Pulizia)"] = {
1243325,
},
["[DNT] Z1 Quest Accept"] = {
1243331,
},
["[DNT] Z4 Quest Accept"] = {
1243332,
},
["Manifestazione del Vuoto"] = {
1243333,
1243591,
},
["[DNT] The Silversun Compact - Completed"] = {
1243334,
},
["Patto dei Solargenteo"] = {
1243335,
},
["Soffusione del Vuoto"] = {
1243336,
1258534,
1264038,
},
["Zo'ya"] = {
1243337,
},
["[DNT] Torment Dragonhawk"] = {
1243341,
},
["Tormento della Luce"] = {
1243342,
1254235,
},
["Esploratore Tranquillo"] = {
1243343,
},
["Folata Fendivelo"] = {
1243346,
1243347,
1243508,
1250171,
1250173,
},
["Fenomeno Floreale"] = {
1243352,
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
["[DNT] Solentino go home"] = {
1243363,
},
["[DNT] Phase Lost Creeper"] = {
1243364,
},
["Manomissione Mostruosa I"] = {
1243365,
},
["Manomissione Mostruosa II"] = {
1243366,
},
["Manomissione Mostruosa III"] = {
1243367,
},
["[DNT] Excite Crowd Location Marker"] = {
1243378,
},
["[DNT] Targeting Trigger"] = {
1243382,
},
["Concime!"] = {
1243383,
1243384,
1243385,
},
["Previs Area Trigger"] = {
1243390,
},
["[DNT] Update Phase Delay"] = {
1243395,
},
["(DNT) Start Conversation"] = {
1243398,
1243547,
1247527,
1251802,
},
["Osservazione del Signore dell'Ombra Vesheen"] = {
1243399,
},
["[DNT] Ethereal Challenge Room - Initialization"] = {
1243401,
1252804,
},
["Furia Echeggiante"] = {
1243405,
1243408,
1243447,
1255485,
1261976,
1262063,
1265855,
},
["Salto alla Fase 02"] = {
1243406,
},
["Affondo Divorante"] = {
1243409,
1243470,
1243473,
},
["Salto alla Fase 03"] = {
1243410,
},
["Assalto della Lancia Distorta"] = {
1243411,
},
["Salto alla Fase Finale"] = {
1243420,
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
["Teletrasporto Fasico"] = {
1243432,
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["Maestria del Globo"] = {
1243435,
1272960,
},
["Detonazione della Pagina"] = {
1243443,
1243446,
},
["Giuramento di Vendetta"] = {
1243448,
},
["Convergenza del Vuoto"] = {
1243453,
1247738,
1252112,
1270009,
1270263,
},
["Turbinio Selvaggio"] = {
1243462,
1243464,
1243782,
},
["[DNT] Piloting Warframe Creature - Maintain"] = {
1243465,
},
["[DNT] Piloting Warframe Creature - Summon"] = {
1243466,
},
["Guida Corazza da Guerra"] = {
1243467,
},
["Decapatatazione"] = {
1243471,
},
["[DNT] Jump Charge Into Arena"] = {
1243472,
1243475,
1243523,
1243524,
},
["Periodic Slow [DNT]"] = {
1243476,
},
["Slow Trigger [DNT]"] = {
1243477,
},
["Cancel Vehicle and Clientscene Auras [DNT]"] = {
1243481,
},
["Caccia ai Deboli"] = {
1243482,
1243483,
1249998,
1249999,
},
["Estinzione della Fiamma"] = {
1243486,
},
["Tecnica di Khadgar"] = {
1243492,
},
["Mani Ferme"] = {
1243494,
1249432,
},
["LSH Test Heal Absorb"] = {
1243499,
},
["Purè di Patarospo"] = {
1243501,
1243521,
},
["Tecnica di Aegwynn"] = {
1243507,
},
["Carica Terminale"] = {
1243536,
1243541,
1243546,
1243614,
},
["Consapevolezza Traboccante"] = {
1243542,
},
["Patto dei Solargenteo - Rimozione"] = {
1243543,
},
["[DNT] Jump Charge Into Arena - Knockback"] = {
1243555,
1243558,
},
["Montagna Bruciante"] = {
1243556,
1243566,
1243567,
},
["Gravità Inversa"] = {
1243571,
1243577,
1243580,
1243581,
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
["Widget Test"] = {
1243626,
},
["Raffica di Detonazione Mentale"] = {
1243639,
1243642,
},
["Raccolta Futon dei Grumyan"] = {
1243650,
},
["Raccolta Sedia di Legno Robusta e Alta"] = {
1243651,
},
["(DNT) NPC Ride Vehicle"] = {
1243652,
},
["Assalti Lesti"] = {
1243658,
},
["Voce Risonante"] = {
1243660,
},
["Trigger Visual [DNT]"] = {
1243661,
},
["Echo Charging FX [DNT]"] = {
1243664,
},
["Maledizione Persistente"] = {
1243673,
1243674,
},
["A Caccia di Teste: I Cacciatori d'Anime"] = {
1243675,
},
["A Caccia di Teste: Re del Nexus Salhadaar"] = {
1243676,
},
["A Caccia di Teste: Tessiforgia Araz"] = {
1243677,
},
["A Caccia di Teste: Orrori della Forgia"] = {
1243678,
},
["A Caccia di Teste: Dimensius il Divoratore"] = {
1243679,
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
["A Caccia di Teste: Loom'ithar"] = {
1243684,
},
["Borsello di Emblemi dell'Alba del Veterano"] = {
1243685,
1272085,
},
["Borsa di Emblemi dell'Alba del Campione"] = {
1243686,
},
["Pacchetto di Emblemi dell'Alba dell'Eroe"] = {
1243687,
},
["Spazio Spezzato"] = {
1243689,
1243690,
1243692,
1243693,
1243694,
},
["Frammento di Spazio"] = {
1243695,
1243696,
1243697,
1243698,
1243699,
},
["Rottura dell'Egida"] = {
1243707,
},
["[DNT] Jump Charge - Kicked"] = {
1243708,
1248024,
},
["Pozione dell'Arcanista"] = {
1243710,
1266554,
1326902,
1326922,
1329662,
},
["<DNT> Despawn Target"] = {
1243716,
},
["Spore Instabili"] = {
1243725,
1243727,
1244177,
1245336,
1245337,
1245383,
},
["Sporenado"] = {
1243728,
1243737,
},
["Dardo Leggero"] = {
1243733,
},
["Titolo: Nient'affatto un Cultista"] = {
1243738,
},
["Tremore Interrompente"] = {
1243743,
},
["Morte Apparente Permanente (Desaturazione, Dissoluzione nel Vuoto)"] = {
1243745,
},
["Scivolata sul Ghiaccio"] = {
1243751,
1243752,
},
["Abisso Vorace"] = {
1243753,
1243766,
1243795,
1243825,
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
["Vista di Halazzi"] = {
1243762,
1243764,
},
["Cercatori di Spore"] = {
1243763,
},
["[DNT] Argus Campaign Skip"] = {
1243767,
},
["Small Test Memento"] = {
1243778,
},
["Recinzione Gnomesca"] = {
1243780,
},
["Palo per Recinzione Gnomesca"] = {
1243783,
},
["12.0 Delves - DevouringHost01 - V01 - On Scenario Step 5 (Hufton)"] = {
1243785,
},
["[DNT] Animkit Safety (moving cancels)"] = {
1243786,
},
["Lampione degli Gnomi Meccanico"] = {
1243788,
},
["Cassa del Moto Perpetuo"] = {
1243793,
},
["Rastrelliera dell'Armeria di Meccagon"] = {
1243801,
},
["Distributore di Sostentamento dei Meccagnomi"] = {
1243803,
},
["Polline del Rinvigorimento"] = {
1243806,
},
["Frenesia Frenetica"] = {
1243807,
1243995,
1243996,
1244004,
1244023,
1244079,
1278969,
},
["Bagno nelle Acque di Har'kuai"] = {
1243809,
},
["Uscita dalla Corazza da Guerra"] = {
1243816,
},
["Escrescenze di Azhiccar"] = {
1243818,
},
["Conversazione con Halazzi"] = {
1243826,
1243827,
},
["Acaro di Azhiccar"] = {
1243828,
1243839,
1243849,
},
["(DNT) Kill Credit: Boat Destroyed (MA)"] = {
1243834,
},
["Banchetto A-carico"] = {
1243843,
},
["Costruzione Falò"] = {
1243855,
},
["Aggro Boss [DNT]"] = {
1243858,
},
["Immune to Daze [DNT]"] = {
1243865,
},
["Perforazione di Lucevuota"] = {
1243866,
},
["Zelo della Battaglia"] = {
1243871,
1246780,
1295735,
},
["Mietitura del Vuoto"] = {
1243873,
1243874,
1243887,
1243901,
1243904,
1243910,
1243911,
1243912,
1243915,
1245002,
},
["Richiamo del Generale dei Guardaboschi"] = {
1243876,
1258545,
},
["[DNT] TEMP!!! visuals"] = {
1243877,
},
["[DNT] AICast - Phase-Port"] = {
1243878,
1243884,
1243886,
1243888,
1243889,
1243891,
1243895,
1243896,
},
["Soppressione Globo d'Energia"] = {
1243882,
},
["Malastoffa Necrotica"] = {
1243883,
},
["[DNT] H loop 1 pre"] = {
1243885,
},
["[DNT] H loop 2 pre"] = {
1243890,
},
["[DNT] H loop 3 pre"] = {
1243893,
},
["[DNT] H loop 4 pre"] = {
1243894,
},
["Tempesta di Penne Fetida"] = {
1243900,
1249474,
1249475,
1256157,
1256247,
},
["Potenza Azerothiana"] = {
1243903,
1246714,
1246739,
},
["Large Test Memento"] = {
1243906,
},
["Bersaglio di Frenesia Frantumante"] = {
1243914,
1243918,
1243921,
1281856,
1281857,
1295278,
},
["Meteo dell'Invasione del Vuoto"] = {
1243923,
},
["Fiasca del Potere"] = {
1243926,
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
["[DNT] Rowdy Crowd - Periodic"] = {
1243950,
},
["[DNT] Rowdy Crowd - Missile"] = {
1243951,
},
["[DNT] Intro Conversation"] = {
1243952,
1243953,
},
["[DNT] Conversation Blocker"] = {
1243955,
},
["Micostelo Ignobile"] = {
1243961,
},
["Separazione Radiosa"] = {
1243963,
1243967,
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
["Fessura Radiosa"] = {
1243987,
},
["Fessura Accecante"] = {
1243988,
},
["Immagine Speculare del Clone Sfarfallante"] = {
1243990,
},
["Penna Ispirata dello Scriba"] = {
1243994,
},
["Singolarità Arcana"] = {
1244001,
},
["Materiali della Traversa degli Intrighi"] = {
1244005,
1259297,
},
["Mietitore Distorto della Guardia dell'Ombra"] = {
1244007,
1246543,
1246544,
1246545,
1246868,
},
["Cancello del Fatuo Caotico"] = {
1244008,
1246637,
1246649,
1246837,
1246851,
},
["Tempo di Ricarica"] = {
1244009,
},
["Completion [DNT]"] = {
1244010,
},
["Target Accept Shared [DNT]"] = {
1244011,
},
["Cassa di Rifornimenti di K'aresh"] = {
1244013,
},
["Tazavesh, il Bazar Celato, Modalità Difficile"] = {
1244018,
},
["Braci Imperiture"] = {
1244019,
1244022,
1272405,
},
["[DNT] Raid Warning - It Could Be Anything"] = {
1244020,
},
["Vessillo del Guardaradici"] = {
1244021,
},
["Destino Intrecciato"] = {
1244029,
1244057,
},
["Manipolazione Spaziale"] = {
1244031,
},
["12.0 Delves - DevouringHost01 - V02 - Intro NPC: Spawn Spell (Hufton)"] = {
1244035,
},
["Clone Sfarfallante"] = {
1244038,
1244046,
1244050,
},
["Dissolvenza Sacra"] = {
1244042,
1252820,
1283589,
},
["Cassa di Rifornimenti degli Alienatori"] = {
1244065,
},
["Vassoio con Campioni di Elisir"] = {
1244067,
},
["Manifesto dell'Ormeggiatore"] = {
1244068,
},
["Barriera di Ghiaccio Migliorata"] = {
1244069,
},
["Luce Solare Rovente"] = {
1244070,
},
["Lampada Doganale di Tazavesh"] = {
1244071,
},
["Merci di Contrabbando"] = {
1244073,
},
["Quandrix del Cartello Xy"] = {
1244074,
},
["Console del Locus"] = {
1244076,
},
["Onda d'Urto Continua"] = {
1244077,
},
["Modello di Ecosfera"] = {
1244081,
},
["Gabbia d'Energia Portatile"] = {
1244082,
},
["Vaso d'Energia K'areshi"] = {
1244083,
},
["Missiva Runica K'areshi"] = {
1244084,
},
["Banco Etereo"] = {
1244085,
1248030,
},
["Passeggiata Temporale"] = {
1244087,
},
["Interposizione"] = {
1244088,
1244091,
},
["[DNT] Ethereal Beam Crawler"] = {
1244089,
},
["Riallineamento Temporale"] = {
1244090,
1244092,
1244093,
},
["Occhiali di K'aresh Eccessivamente Calibrati"] = {
1244099,
},
["Inchiostro?"] = {
1244103,
},
["Malia di Aegwynn"] = {
1244105,
},
["Filatura di Seta del Mana"] = {
1244106,
},
["Malia di Medivh"] = {
1244107,
},
["Baluardo Glaciale"] = {
1244110,
},
["[DNT] Magic Paintbrush 1"] = {
1244111,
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
["Play Movie (DNT)"] = {
1244159,
},
["Occhio Gigante"] = {
1244164,
1310469,
},
["Eruzione del Nexus"] = {
1244165,
1244170,
},
["Sconvolgimento Entropico"] = {
1244171,
},
["Sincronizzazione Potenza Infinita"] = {
1244172,
},
["[DNT] Quest Completed"] = {
1244173,
},
["Promozione della Ricerca"] = {
1244174,
1248762,
1248763,
1248764,
},
["Maschera dell'Esploratore Fasico"] = {
1244178,
},
["[DNT] Orange on Head"] = {
1244180,
},
["Kristy Test"] = {
1244185,
},
["Mercenario del Commercio dell'Ombra"] = {
1244194,
1244195,
1244199,
1252800,
1252801,
1272902,
},
["Set: Costume da Bagno Vincolato al Vuoto"] = {
1244197,
},
["Dimensius il Divoratore - Modalità Storia"] = {
1244202,
},
["[DNT] Invisible model"] = {
1244206,
},
["Assedio Etereo"] = {
1244208,
1247731,
},
["Scintilla di Luce Stellare Spaccata"] = {
1244210,
},
["Epurazione del Vuoto"] = {
1244220,
},
["Lama del Divoratore"] = {
1244222,
},
["Colpo di Sedia"] = {
1244227,
},
["Ultimatum Oscuro"] = {
1244229,
},
["Tormento Incessante"] = {
1244235,
1244237,
1277769,
},
["[DNT] Magic Paint"] = {
1244242,
},
["Elekk Solcato dai Fulmini"] = {
1244247,
},
["Esplosione d'Assedio Arcana"] = {
1244251,
1244255,
},
["Contenimento del Gelo Profondo"] = {
1244257,
1244294,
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
["Fossa della Voracità"] = {
1244262,
1244263,
},
["Ricerca Xorotiana"] = {
1244266,
},
["Morso Pungente"] = {
1244267,
},
["Evocazione: Monumento di Giada"] = {
1244268,
},
["[DNT]Sigar Respawn"] = {
1244270,
},
["[DNT] Sync"] = {
1244273,
},
["Provocatore della Folla"] = {
1244274,
},
["[DNT] In Ethereal Challenge Room"] = {
1244279,
},
["Arsenale: Armamenti Eterei"] = {
1244280,
},
["Caos Calcolato"] = {
1244284,
},
["Controllo del Morso"] = {
1244292,
},
["Dolce Sofferenza"] = {
1244295,
},
["Ombra Separata"] = {
1244302,
1244303,
},
["Guida della Scialuppa"] = {
1244304,
},
["Condotto di Fase"] = {
1244306,
1250111,
},
["Energia Torrenziale"] = {
1244308,
1244309,
1244311,
1244313,
1290703,
1290704,
},
["Butler [DNT]"] = {
1244322,
},
["Missili Sovralimentati"] = {
1244329,
1277009,
},
["Marciume"] = {
1244332,
1244334,
1245051,
1245055,
1253222,
},
["Corrente Solare"] = {
1244333,
1260788,
},
["Kill Credit and Ping invis bunny wearing VFX aura [DNT]"] = {
1244342,
},
["Bruciature Eterne"] = {
1244344,
},
["Bruciatura da Luce"] = {
1244345,
1244348,
},
["Lancio Colossale"] = {
1244346,
1244366,
1252119,
1257835,
1259292,
1260733,
1261304,
},
["Cancelli Maledetti"] = {
1244353,
1244501,
1244541,
},
["Folata della Maledizione dell'Ombra"] = {
1244356,
1244357,
1244359,
},
["[DNT] Test Sound Water Nova Large"] = {
1244361,
},
["Raccolta Tavolo di Legno Coperto Piccolo"] = {
1244372,
},
["Raccolta Tavolo di Legno Robusto Piccolo"] = {
1244373,
},
["Pipe Test Repro"] = {
1244375,
},
["Zona del Nulla"] = {
1244380,
1244390,
1244672,
1254908,
1254909,
1256000,
1256013,
1256014,
1256045,
1286512,
1287010,
1287014,
},
["[DNT] Taunt Crowd - Ping"] = {
1244381,
},
["[DNT] Taunt Crowd - Override"] = {
1244382,
},
["[DNT] Taunt Crowd Circle"] = {
1244383,
},
["[DNT] Taunt Crowd - Aura Stack Credit"] = {
1244384,
},
["[DNT] Taunt Crowd - Aura Stack"] = {
1244385,
},
["[DNT] Taunt Crowd - Credit Event"] = {
1244386,
},
["Ricordo dell'Era Risonante"] = {
1244387,
},
["Ricordo dell'Era Perfezionato"] = {
1244388,
},
["[DNT] Digging - Enemy Spawn Warning"] = {
1244391,
},
["[DNT] Dig Bunny Aura"] = {
1244392,
},
["Morso Abilitato"] = {
1244393,
},
["Morso Disabilitato"] = {
1244394,
},
["Minacce"] = {
1244395,
},
["[DNT] Arcane Right Hand"] = {
1244399,
},
["Dardo di Balista"] = {
1244400,
1244616,
1254318,
1254320,
1254322,
},
["Impatto della Balista"] = {
1244401,
},
["Cannocchiale del Cacciatore d'Essenza"] = {
1244402,
},
["Cella Eterea Manaforgiata"] = {
1244405,
1245397,
},
["Garza dell'Etere Simbiotica"] = {
1244406,
1245429,
1245431,
},
["VFX Test"] = {
1244408,
1246507,
},
["Mangiatore di Essenza Incorporeo"] = {
1244410,
1247205,
1247207,
},
["Canto Funebre della Morte"] = {
1244412,
1249615,
1249618,
1249620,
1249663,
},
["Scatto del Nulla"] = {
1244413,
},
["Spirito del Mana Distorto"] = {
1244417,
1247081,
1247297,
1247500,
1247511,
},
["Impulso Sovrastante"] = {
1244419,
},
["Incantesimo d'Apparizione da Studente"] = {
1244420,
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
["[DNT] Temp Lower Aggro Radius"] = {
1244430,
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
["Guardia dell'Ombra, a Me!"] = {
1244448,
},
["Espulsione (Hufton)"] = {
1244450,
},
["Metro Sociale"] = {
1244454,
},
["Social Meter Drain [DNT]"] = {
1244457,
},
["Socialmente Prosciugato"] = {
1244458,
},
["Calamità Migliorata"] = {
1244460,
},
["Invocazione delle Ombre"] = {
1244461,
1244462,
1244464,
1244465,
},
["12.0 Delves - DevouringHost01 - V02 - Pickup and Carry: Summon (Hufton)"] = {
1244466,
},
["Nucleo di Buferion"] = {
1244467,
},
["Le Ombre"] = {
1244472,
1250052,
1250943,
},
["Inganno della Pantera"] = {
1244475,
1280316,
1280352,
},
["Saliva Nociva"] = {
1244478,
1301104,
},
["Ecosfera Al'dani"] = {
1244479,
},
["Mani di Sauro"] = {
1244480,
},
["A Dog-eared Book"] = {
1244481,
},
["Erudizione dei Man'ari"] = {
1244490,
},
["Eco Forgiata"] = {
1244502,
},
["Ombre Mutevoli"] = {
1244505,
1244509,
1244525,
1245003,
1247756,
},
["Mysterious Notebook"] = {
1244506,
},
["Multiversal Energy Dynamics and the Murmuration Paradox"] = {
1244512,
},
["Ba'key's Aromatic Broker Cookies Recipes"] = {
1244515,
},
["From Vengeance to Void"] = {
1244517,
},
["The Facets of K'aresh"] = {
1244518,
},
["Coins: An Oath We Exchange"] = {
1244520,
},
["I Have Become Void!"] = {
1244521,
},
["<DNT> Spawn"] = {
1244526,
},
["Sangue Spruzzato"] = {
1244532,
},
["Zanna di Rovo"] = {
1244538,
},
["[DNT] Test Sound Water Bubbling Channel Beam"] = {
1244539,
},
["[DNT] Market Adds Ping"] = {
1244540,
1244542,
},
["Fame di Battaglia"] = {
1244547,
1244550,
1244553,
},
["Offerta di Frammenti Celesti"] = {
1244548,
1244549,
1269912,
},
["Saliva del Vuoto"] = {
1244556,
},
["[DNT] Test Sound Water Channel Omni"] = {
1244558,
},
["[DNT] Become  Hostile"] = {
1244559,
},
["Assolo Conturbante"] = {
1244563,
},
["Inoculazione del Vuoto"] = {
1244564,
},
["[DNT] Test Sound Water Channel Beam"] = {
1244568,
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
["[DNT] Test Sound Water Bubbling Bolt Medium"] = {
1244593,
},
["Nota Stridente"] = {
1244596,
},
["Spore Promettenti"] = {
1244614,
},
["Vuotovitreo"] = {
1244617,
},
["Decimazione!"] = {
1244620,
},
["Frattura Runica"] = {
1244623,
},
["Luce Fiorente"] = {
1244628,
},
["Detonazione Sonora"] = {
1244630,
1244633,
1244634,
},
["[DNT] Test Sound Water Boiling State Medium"] = {
1244635,
},
["Cercatori Radiosi"] = {
1244660,
},
["[DNT] Test Sound Water Bubbling State Medium"] = {
1244669,
},
["Cosmetic - Petalwing Kidnap Child"] = {
1244670,
},
["In sella allo Zampalesta Sellato"] = {
1244807,
},
["Soffio Maleodorante"] = {
1244834,
1258594,
},
["Giro della Vittoria"] = {
1244862,
},
["Stabilizzatore del Vuoto"] = {
1244869,
},
["Muco del Vuoto"] = {
1244870,
1244888,
},
["Lago di Fuoco"] = {
1244877,
1244885,
1244890,
1244918,
},
["Faro del Salvatore"] = {
1244878,
1244893,
1245367,
1245368,
1245369,
1270083,
1270102,
1280173,
},
["Pinze Plasmainnesto"] = {
1244880,
1277820,
},
["Martello Plasmainnesto"] = {
1244881,
1277821,
},
["Scalpello Plasmainnesto"] = {
1244884,
1277822,
},
["Allori Eterei"] = {
1244887,
},
["Richiamo dell'Inseguitore Distorcente"] = {
1244892,
},
["Early Death Transition [DNT]"] = {
1244894,
1244898,
},
["Granulo di Vuoto Puro"] = {
1244895,
},
["<DNT> Scale Aura"] = {
1244899,
},
["Colpo Violento!"] = {
1244901,
1277825,
},
["<DNT> Missile to Trigger scale"] = {
1244903,
},
["VO Testing"] = {
1244904,
},
["Ferita Runica"] = {
1244906,
1244910,
},
["Scalpello Impalante"] = {
1244914,
1277824,
},
["Squarcio del Plasmainnesto"] = {
1244919,
1277823,
},
["Rapidità Distruttiva"] = {
1244928,
},
["Geologist Field Journal"] = {
1244930,
},
["Checklist of Minor Pleasures"] = {
1244932,
},
["Terrore degli Studenti"] = {
1244935,
},
["Reevaluate Quest [DNT]"] = {
1244937,
1244957,
1316611,
},
["Granulo di Energia Primordiale"] = {
1244939,
},
["Granulo di Luce"] = {
1244940,
},
["Collera di Alythess"] = {
1244941,
1244947,
},
["Evocazione: Shadra"] = {
1244946,
1244949,
1282655,
},
["Quiet Suicide [DNT]"] = {
1244950,
1244975,
},
["Raccolta Porta Intagliata Elegante"] = {
1244954,
},
["Raccolta Traliccio di Legno con Rampicante Elfico"] = {
1244955,
},
["Shadra [DNT]"] = {
1244961,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["Collettore d'Anomalia"] = {
1244969,
1244971,
1244973,
},
["Contusione di Bragomorto"] = {
1244974,
},
["Marchio di Ruvaraad"] = {
1244977,
1244983,
1244990,
},
["Missile d'Anomalia"] = {
1244984,
1244995,
1245014,
},
["Dummy - Can Siphon [DNT]"] = {
1244987,
},
["Richiamo Martello della Tempesta"] = {
1244991,
1263276,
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
["Inganno dei Lungopasso"] = {
1245025,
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
["Tentacoli Malati"] = {
1245044,
},
["[DNT] Despawn Sporbits"] = {
1245060,
},
["[DNT] Boss Whirlwind Cosmetic"] = {
1245061,
},
["Relic 04 - Area Trigger - Manifestation Discordance - 5 yards [DNT]"] = {
1245065,
1285014,
},
["Relic 04 - Area Trigger - Manifestation Discordance - 2.5 yards [DNT]"] = {
1245066,
1285015,
},
["Discordanza della Manifestazione"] = {
1245071,
},
["[DNT] Underwater Walking"] = {
1245082,
},
["Vilsguardo Persistente"] = {
1245090,
1245094,
1245116,
1245122,
1245163,
1245166,
1246913,
1246915,
},
["Pozza di Pittura"] = {
1245091,
},
["Boss Etereo"] = {
1245096,
1245097,
1245169,
},
["Cosmetic - Haranir Reading Scroll"] = {
1245098,
1277285,
},
["[DNT] Painter Green"] = {
1245099,
},
["[DNT] Painter Random Picker"] = {
1245100,
},
["[DNT] Painter Purple"] = {
1245101,
},
["[DNT] Painter Blue"] = {
1245105,
},
["Show Aura [DNT]"] = {
1245115,
},
["[DNT] Painter Yellow"] = {
1245121,
},
["[DNT] Painter Red"] = {
1245124,
},
["[DNT] Placement"] = {
1245125,
},
["[DNT] Painter Monotone"] = {
1245127,
},
["[DNT] Painter Orange"] = {
1245128,
},
["[DNT] Painter Black"] = {
1245129,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["Dispositivo Arcano Improvvisato"] = {
1245134,
1245136,
1245137,
1283876,
1283877,
1283899,
1284488,
},
["[DNT] Hey, Free Artifact Weapon!"] = {
1245139,
},
["[DNT] Entry Door - Spawn Visual"] = {
1245144,
},
["Odio Spezzamente"] = {
1245148,
1245637,
1246378,
},
["Long Damage Visual Area Trigger"] = {
1245152,
1245170,
1245176,
1245179,
1245195,
1245196,
},
["Grande Entrata di Ky'veza"] = {
1245156,
},
["[DNT] Shell reward"] = {
1245159,
},
["Natura Predatoria"] = {
1245173,
1245174,
1245178,
1245180,
},
["Granulo Oscuro"] = {
1245177,
1249847,
1249849,
1249850,
1250089,
1250102,
1250236,
1250246,
1250248,
1250755,
1250759,
1260614,
1260620,
1261052,
1261053,
1265760,
1266327,
},
["Marciume Gravoso"] = {
1245181,
1271960,
},
["[DNT] Combat Keeper"] = {
1245182,
},
["[DNT] Reinforced Barrier"] = {
1245184,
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
["Trasporto Effigi Maledette"] = {
1245204,
},
["Destriero Benedetto del Cavaliere Senza Testa"] = {
1245205,
},
["[DNT] Bonus Collection - Player Choice"] = {
1245209,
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
["Veleno Vischioso"] = {
1245286,
},
["Destabilizzato"] = {
1245292,
1264427,
1264431,
1265412,
},
["[DNT] Spawn LFR/N loop 1"] = {
1245293,
},
["[DNT] Spawn LFR/N loop 2"] = {
1245294,
},
["[DNT] Spawn LFR/N loop 3"] = {
1245295,
},
["[DNT] Spawn LFR/N loop 4"] = {
1245296,
},
["[DNT] LFR/N loop 1 pre"] = {
1245297,
},
["[DNT] LFR/N loop 2 pre"] = {
1245298,
},
["[DNT] LFR/N loop 3 pre"] = {
1245299,
},
["[DNT] LFR/N loop 4 pre"] = {
1245300,
},
["Oblio Opprimente"] = {
1245305,
1275058,
1275625,
},
["Long Damage Visual Area Trigger Mythic"] = {
1245307,
1245316,
1245317,
1245319,
},
["Flutti Turbinanti"] = {
1245323,
1245328,
},
["Track Pets"] = {
1245325,
1245326,
},
["Attivatore Meccanismo"] = {
1245329,
1245331,
1245334,
1245335,
},
["Rivendicazione Gloriosa"] = {
1245332,
1245339,
1245353,
},
["[DNT]Relocator Visual - Circle"] = {
1245349,
},
["[DNT]Relocator Visual - Square"] = {
1245350,
1245352,
},
["[DNT]Relocator Visual - Triangle"] = {
1245351,
},
["Visione di Santità"] = {
1245354,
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
["Perforazione Primordiale"] = {
1245362,
},
["Sfida d'Allenamento"] = {
1245366,
},
["Calcabrezza Irascibile"] = {
1245370,
},
["[DNT] Override Spells"] = {
1245373,
},
["Cacciatore Arcano"] = {
1245376,
},
["[DNT]Portal Teleport"] = {
1245379,
},
["[DNT]DespawnRelocators"] = {
1245380,
},
["Trappola della Fioritura di Luce"] = {
1245387,
},
["Squarcio Infernale"] = {
1245388,
1245389,
},
["[DNT] Summon Petalwing"] = {
1245390,
},
["<DNT> Totem"] = {
1245399,
},
["Pipe Test Repro Copy 1"] = {
1245401,
},
["Pipe Test Repro Copy 2"] = {
1245403,
},
["Picchiata Vorace"] = {
1245404,
1245406,
1245839,
1248151,
1248153,
1257693,
1259403,
1259824,
},
["Grow +30% [DNT]"] = {
1245407,
},
["Grow +60% [DNT]"] = {
1245408,
},
["Grow +90% [DNT]"] = {
1245409,
},
["Reverse Cast Ride Seat 1 (Kidnap Target String ID)"] = {
1245415,
},
["[DNT] Roamer Noise"] = {
1245419,
},
["Campo delle Tenebre"] = {
1245420,
1245421,
},
["12.0 Delves - DevouringHost01 - V03 - Bomb: Summon (Hufton)"] = {
1245426,
1284476,
},
["[NYI] New Talent Pending"] = {
1245427,
},
["Spawn in VFX"] = {
1245432,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
},
["Pietra del Vuoto di K'aresh"] = {
1245440,
},
["[DNT] Flying Timer"] = {
1245441,
},
["[DNT] Perma Portal Visual"] = {
1245442,
},
["Segnale Errante Celestiale"] = {
1245444,
1245445,
},
["Devastazione Corrotta"] = {
1245446,
1245452,
1245462,
1245486,
1245541,
1272607,
1282856,
},
["<DNT> Summon Skeleton"] = {
1245448,
},
["(DNT) Knockback Self - Forward + Kill"] = {
1245449,
},
["[PH] Shieldbloom"] = {
1245454,
},
["Esplosione di Piagaspora"] = {
1245456,
},
["[DNT] Holy Missile to Boss"] = {
1245457,
1245459,
},
["Move Cover Spell (DNT)"] = {
1245461,
},
["Move Forward 02 (DNT)"] = {
1245463,
},
["Move Forward03  (DNT)"] = {
1245464,
},
["Move Forward 04 (DNT)"] = {
1245465,
},
["Spora Bomba"] = {
1245466,
1245468,
1245665,
1248033,
1248057,
1248067,
1248068,
},
["Rintocco del Mietitore"] = {
1245470,
1245523,
},
["[DNT] Boss Jump Charge"] = {
1245471,
},
["<DNT> Summon Totem"] = {
1245473,
1245475,
},
["Aggressione di Erus"] = {
1245477,
1245561,
},
["Fango Sozzo"] = {
1245482,
},
["12.0 Delves - DevouringHost01 - V03 - Delayed Cancel Aura P2 (Hufton)"] = {
1245487,
},
["Lenti Focalizzanti"] = {
1245490,
},
["Ruggito Ferino"] = {
1245492,
1245505,
},
["Cosmetic - Alpha State 0% - W/Sound"] = {
1245501,
},
["Controllo Calcio del Sole Nascente"] = {
1245502,
},
["Controllo Calcio Rotante della Gru"] = {
1245503,
},
["Controllo Calcio dell'Oscuramento"] = {
1245504,
},
["Controllo Palmo della Tigre"] = {
1245506,
},
["Pozione Celere di Wenalo"] = {
1245507,
},
["Elisir della Precisione di Ilomai"] = {
1245515,
},
["Unguento Critico di Nayeli"] = {
1245516,
},
["Volatile del Vuoto Scarlatto"] = {
1245517,
},
["Lower Move (DNT)"] = {
1245518,
},
["Upper Move (DNT)"] = {
1245519,
},
["[DNT] Haranir Children Buffs - Pick One"] = {
1245520,
},
["Danni subiti ridotti del 90%. [DNT]"] = {
1245524,
},
["Send Nayeli's Buff Event (DNT)"] = {
1245525,
},
["Send Shao'mal's Buff Event (DNT)"] = {
1245526,
},
["Send Ilomai's  Buff Event (DNT)"] = {
1245527,
},
["Send Wenalo's  Buff Event (DNT)"] = {
1245528,
},
["Periodic Tap List Ping (DNT)"] = {
1245532,
},
["[DNT] Culling Malganis Convo Trigger - Conversation"] = {
1245533,
},
["[DNT] Culling Malganis Convo Trigger"] = {
1245534,
},
["Marciume Mentale Fungino"] = {
1245537,
},
["Move Right (DNT)"] = {
1245540,
},
["TIme to Move (DNT)"] = {
1245545,
},
["Ripristino Energia"] = {
1245546,
1292777,
},
["Move Aura (DNT)"] = {
1245547,
},
["[DNT] Boss Emerge"] = {
1245555,
},
["[DNT] Player Jump Charge"] = {
1245556,
1245557,
},
["[DNT] Pyrotechnic Bunny Aura"] = {
1245558,
},
["[DNT] Pyrotechnic Effect"] = {
1245560,
},
["Ricordo Cristallizzato"] = {
1245562,
1245566,
1245831,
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
["12.0 Delves - DevouringHost01 - V03 - Bomb: Spawn Spell (Hufton)"] = {
1245564,
},
["Artigli Dilanianti"] = {
1245565,
1272265,
},
["[dnt] Meat to Cauldron"] = {
1245571,
},
["Annullamento Armi"] = {
1245589,
},
["Estratto Straziante"] = {
1245592,
1252451,
},
["[dnt] Signal Meat to Cauldron"] = {
1245600,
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
["Salva di Mana"] = {
1245611,
1245612,
1245615,
1245618,
},
["Kill Credit to Demon Creator (DNT)"] = {
1245620,
},
["Pigmenti del Vento"] = {
1245621,
},
["Pressione della Polvere"] = {
1245629,
},
["Burrasca di Rovosangue"] = {
1245635,
},
["Raffica di Gigli di Mana"] = {
1245636,
},
["Venti Argentei"] = {
1245642,
},
["Pazzia Arcana"] = {
1245643,
},
["Zannata di Ezzorak"] = {
1245645,
1245647,
1245652,
1264892,
1280355,
},
["[DNT] Fill Reliquary"] = {
1245648,
},
["Cancel Saddled Up [DNT]"] = {
1245650,
},
["Sottomissione Mostruosità"] = {
1245651,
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
["Impeto della Caccia"] = {
1245658,
},
["Hawkstrider Vehicle - Ping Self and Summons [DNT]"] = {
1245661,
},
["Spore Bomba"] = {
1245662,
},
["Reverse Cast Taplist (DNT)"] = {
1245663,
},
["Rigurgito Coboldo"] = {
1245667,
1245715,
},
["[Do not use]Soulweave Chrysalis"] = {
1245670,
},
["[Do not use][DNT]Machine go LT Mage"] = {
1245676,
},
["[DNT]time to spawn LT Mage"] = {
1245678,
},
["[DNT] Post-Wave Transition"] = {
1245679,
},
["Fractillus"] = {
1245688,
},
["[dnt] Mushrooms to Cauldron"] = {
1245691,
},
["Spore Fameliche"] = {
1245696,
1245700,
1245702,
},
["Vista di Aln"] = {
1245698,
1264920,
1266686,
},
["Visuale Pietra Runica"] = {
1245699,
},
["[dnt] Signal Mushroom to Cauldron"] = {
1245701,
},
["Manto di Aln"] = {
1245727,
1270820,
1276114,
},
["Piume Corrotte"] = {
1245728,
1245771,
1263436,
1263442,
},
["[Do not use]Final Offering"] = {
1245730,
},
["[DNT] Unstoppable Charge"] = {
1245731,
},
["Clone [DNT]"] = {
1245733,
},
["[DNT]Multi-Interrupt Initial Teleportation"] = {
1245744,
},
["Sfinimento Imminente"] = {
1245745,
},
["Carne Melmosa"] = {
1245746,
},
["Energia della Polvere di Aln"] = {
1245748,
},
["Colpo di Cappelmarcio"] = {
1245749,
},
["Lente della Singolarità"] = {
1245750,
},
["Play Client Scene (DNT)"] = {
1245755,
1245783,
},
["Frantumazione d'Essenza"] = {
1245759,
},
["[DNT] In Reality"] = {
1245762,
},
["Comando Sanguinario"] = {
1245767,
1245779,
},
["Debito di Sangue"] = {
1245769,
1310372,
},
["Perforazione di Morboradice"] = {
1245772,
1245780,
1245790,
1245791,
},
["Marciume del Vuoto"] = {
1245773,
},
["Furia di Aspore"] = {
1245774,
},
["[DNT]Technique Enabling Aura"] = {
1245776,
},
["Shadowy Fingers [DNT]"] = {
1245777,
1268902,
},
["Eco della Predazione"] = {
1245792,
1245794,
1245795,
1246140,
1284079,
},
["[DNT] Lucia Yanks Player"] = {
1245793,
1245849,
},
["[dnt] Snack to Ground"] = {
1245797,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Pillow01_Destroyed.m2"] = {
1245802,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_BeanBag01_Destroyed.m2"] = {
1245803,
},
["Globo Cosmico"] = {
1245829,
1245841,
1245851,
1255897,
},
["Generic: Camera Shake with Rumble Sound (Hufton)"] = {
1245833,
},
["[dnt] Snack to Player"] = {
1245836,
},
["Scelta Pietra Runica"] = {
1245837,
1245938,
1245939,
1245941,
1245943,
},
["[dnt] Summon Snack Emitter"] = {
1245838,
},
["[DNT] Moldering Fighter Explosion"] = {
1245840,
},
["Essenza Cannibalizzata"] = {
1245842,
1245844,
1255546,
1280655,
},
["Detriti Crollanti"] = {
1245846,
},
["Zah'ran"] = {
1245850,
1272093,
1296394,
},
["[DNT] Cancel Aura + Clear Tracking Quest"] = {
1245853,
},
["Essenza di Polvere di Aln"] = {
1245857,
1245919,
1254839,
1254959,
1262694,
1263026,
},
["[DNT] Flag Bunny"] = {
1245862,
},
["[DNT[ Summon Manifestations"] = {
1245864,
1245886,
1245914,
1249525,
},
["Presa (Parte 1)"] = {
1245865,
1303834,
},
["Presa (Parte 2)"] = {
1245866,
},
["Materia Orbitante"] = {
1245874,
1245925,
1246001,
},
["Evocato"] = {
1245875,
},
["Catch Part 1 (Reverse Cast 2) (DNT)"] = {
1245878,
},
["Catch Part 2 (Reverse Cast 1) (DNT)"] = {
1245879,
},
["Set: Collezione Agghiacciante del Cavaliere Senza Testa"] = {
1245880,
},
["Benedizione Minore di Halazzi"] = {
1245881,
},
["Benedizione Minore di Jan'alai"] = {
1245884,
},
["Benedizione Superiore di Halazzi"] = {
1245885,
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
["Lancio Frammenti Celesti"] = {
1245915,
},
["Potenza di Spezzanotte"] = {
1245916,
1254007,
},
["Baccello della Sintonizzazione"] = {
1245927,
1245936,
1245942,
},
["Sconfitta"] = {
1245929,
1289817,
},
["Play Air Battle Scene (DNT)"] = {
1245930,
},
["[DNT] Leap Timer"] = {
1245931,
},
["[dnt] Fidoficus Eats Snack"] = {
1245933,
},
["Atto di Servizio"] = {
1245937,
},
["[DNT] Aln'sharan's Call"] = {
1245946,
},
["Senza Limiti"] = {
1245947,
},
["Benedizione Effimera"] = {
1245950,
},
["In Sella a Kalgorg"] = {
1245953,
},
["[DNT] Loot Spore - Spawn Warning"] = {
1245966,
},
["[DNT] Change Research Preferences"] = {
1245970,
},
["Crociata Valorosa"] = {
1245979,
1246042,
1246142,
},
["Sfere Esplosive"] = {
1245980,
1245997,
1245999,
1246002,
},
["[DNT] NPC Ride Kalgorg"] = {
1245990,
},
["Miniera di Dornic e Tagliere di Formaggi"] = {
1245993,
},
["Mattone Simile a Formaggio dell'Ospitalità dei Terrigeni"] = {
1245994,
},
["Minapane a Fette di Dornic"] = {
1245995,
},
["Echi"] = {
1245996,
},
["Furia Fungina"] = {
1245998,
},
["Apertura Tesoro Nascosto"] = {
1246003,
},
["Arcane Portal [DNT]"] = {
1246004,
},
["Follow the Echo [DNT]"] = {
1246005,
},
["Brace della Luce"] = {
1246008,
},
["Brace del Vuoto"] = {
1246009,
},
["[DNT] Kill Manifestations"] = {
1246013,
},
["[DNT] Inside House Interior"] = {
1246018,
},
["Perdita di Massa"] = {
1246020,
},
["Perdita di Potenza"] = {
1246021,
},
["Fuoriuscita Sintonizzata"] = {
1246022,
},
["Apparizione Infranta"] = {
1246025,
},
["Push Loot Farstrider Rec (DNT)"] = {
1246034,
},
["Set: Collezione Spaventosa del Cavaliere Senza Testa"] = {
1246036,
},
["Squartamento Putrescente"] = {
1246038,
},
["Set: Collezione Fiammante del Cavaliere Senza Testa"] = {
1246039,
},
["Set: Collezione Benedetta del Cavaliere Senza Testa"] = {
1246041,
},
["Alimentato"] = {
1246044,
1246048,
},
["Alimentazione Omega"] = {
1246053,
},
["Quintessenza"] = {
1246056,
1246094,
1246463,
1260753,
1261182,
},
["Unicorn Storybook Missile [DNT]"] = {
1246057,
},
["[DNT]Trigger protect soul"] = {
1246058,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Bone"] = {
1246060,
},
["Comando: Esercizio di Dominio"] = {
1246061,
1246164,
1246253,
},
["Arma ad Asta Abissale"] = {
1246065,
1246068,
},
["Tempesta di Lame Abissale"] = {
1246066,
1246067,
},
["Raccolta Finestra di Suramar"] = {
1246069,
},
["Raccolta Tenda a Cielo Aperto degli Shal'dorei"] = {
1246070,
},
["[DNT] Moldering Fighter Aura"] = {
1246073,
},
["Raccolta Trofeo del Drago Scheletrico di Tirosaldo"] = {
1246075,
},
["Crackuelino"] = {
1246076,
},
["Furia di Lunargenta"] = {
1246078,
1246079,
1246080,
},
["Push Loot Blood Knight Rec (DNT)"] = {
1246081,
},
["Quartier Generale delle Scorribande"] = {
1246082,
1251977,
},
["Push Loot Magister Rec (DNT)"] = {
1246083,
},
["Triple Cast Rec Loot (DNT)"] = {
1246084,
},
["[DNT] Summon Chunks"] = {
1246090,
},
["Cosmetic - Void Teleport Away"] = {
1246091,
},
["Portal Advert (DNT)"] = {
1246107,
1246109,
},
["Segnale per Vereesa"] = {
1246110,
},
["Cancel Extra Action Button [DNT]"] = {
1246111,
},
["Cleanup After Cutscene BSH [DNT]"] = {
1246114,
},
["Play Cutscene BSH [DNT]"] = {
1246115,
},
["Fiamma Silente"] = {
1246116,
1246220,
1246251,
1255177,
},
["Ammonimento della Luce"] = {
1246117,
1246121,
},
["Gestore Evento Morte"] = {
1246119,
},
["Stasi di Suramar"] = {
1246123,
},
["Quarzo Stridente"] = {
1246124,
},
["[DNT]Waystone Visual"] = {
1246125,
},
["Richiamo di Ohn'ahra"] = {
1246126,
},
["[DNT] Call for Help"] = {
1246127,
},
["Richiamo della Fioritura"] = {
1246128,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Talk & Talk (Hufton)"] = {
1246129,
},
["Penalità Clone d'Ombra"] = {
1246130,
},
["Richiamo di Al'Akir"] = {
1246131,
},
["Manto della Fenditura"] = {
1246132,
},
["Infiorescenza Floreale"] = {
1246141,
},
["Tocco dell'Oblio"] = {
1246143,
1246145,
},
["Rimozione Vincolo"] = {
1246144,
},
["Armatura di Spine"] = {
1246146,
1246147,
1260798,
1260799,
},
["Sollevazione della Polvere di Aln"] = {
1246149,
1246654,
1246827,
1246829,
1246831,
1262289,
1262303,
1262305,
1262410,
1262422,
1266835,
1268920,
1282001,
1282073,
1282074,
1282137,
},
["Evocazione: Za'hran"] = {
1246153,
1247674,
1247675,
1247676,
1247677,
1269552,
},
["Tessitura di Radiselva"] = {
1246154,
1246156,
1246157,
1263711,
1263714,
1263720,
1263741,
1263759,
},
["Impeto del Vuoto"] = {
1246160,
1246161,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Elves"] = {
1246163,
},
["Valore Infuocato"] = {
1246166,
},
["Incenerimento Effigi"] = {
1246170,
1246177,
1257901,
},
["[DNT] Lucia Kalgorg Beam"] = {
1246171,
},
["Disvelamento Entropico"] = {
1246175,
1247907,
1254018,
1254019,
},
["Eco del Ricordo"] = {
1246176,
},
["Mantenimento Eco del Ricordo"] = {
1246178,
},
["Play Ship Cannons Scene (DNT)"] = {
1246180,
},
["Raccolta Manichino d'Allenamento dei Pandaren"] = {
1246181,
},
["Portale Tremolante Attivato"] = {
1246187,
},
["Relic 04 - Attune to the Echoless Flame (CHANGE TO START MINI-GAME!) [DNT]"] = {
1246189,
},
["Cosmetic Belf Wine Glass"] = {
1246205,
},
["Schiocco Brutale"] = {
1246209,
},
["Scarica di Vento"] = {
1246211,
},
["Sferzata di Radice"] = {
1246212,
},
["Spaccatura Gelida"] = {
1246216,
},
["Crepitio di Mana"] = {
1246217,
},
["Terrore Improvviso"] = {
1246218,
},
["Bruciatura Ombrale"] = {
1246219,
},
["Sussurri Devastanti"] = {
1246223,
},
["Lame Dentellate"] = {
1246225,
},
["Tempeste Soffocanti"] = {
1246226,
},
["Viticci Spinosi"] = {
1246228,
},
["Brina Straziante"] = {
1246232,
},
["Risucchio Arcano"] = {
1246233,
},
["Afflizione Marcia"] = {
1246234,
},
["Ombra Infuocata"] = {
1246235,
},
["Trappobot Evocato"] = {
1246236,
},
["Inseguitore del Vuoto Evocato"] = {
1246237,
},
["Camminatore Evocato"] = {
1246238,
},
["Orso da Guerra Evocato"] = {
1246239,
},
["Tempesta Evocata"] = {
1246240,
},
["Dragofalco Evocato"] = {
1246241,
},
["Strisciabosco Evocato"] = {
1246242,
},
["Prole della Luce Evocata"] = {
1246243,
},
["Presenza del Vuoto Evocata"] = {
1246244,
},
["Ombra del Vuoto Evocata"] = {
1246245,
},
["Ghoul Evocato"] = {
1246246,
},
["Demone del Mana Evocato"] = {
1246247,
},
["Saltatore Drust Evocato"] = {
1246248,
},
["Ombra Evocata"] = {
1246249,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Critter"] = {
1246252,
},
["[DNT] Spawn H 3 loop"] = {
1246254,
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
["Ingredient A (Steel Ingot) Visuals"] = {
1246292,
},
["Ingredient B (Water) Visuals"] = {
1246293,
},
["Ingredient C (Phoenix Feather) Visuals"] = {
1246294,
},
["Ingredient D (Wyrmdust) Visuals"] = {
1246297,
},
["AI Advert - Endeavor - Mechagon -  Mechagnome Teleport"] = {
1246310,
},
["Trasferimento Set d'Azioni su Visitatore Meccagnomo"] = {
1246311,
},
["M3DDY Tascabile"] = {
1246312,
},
["Evocazione: Mini-Squadra Medica"] = {
1246313,
},
["[dnt] Fear"] = {
1246314,
1277156,
},
["[dnt] Despawn (with Delay)"] = {
1246315,
},
["Medicalizzazione"] = {
1246316,
1246319,
},
["Meddy Dialogue (DNT)"] = {
1246317,
},
["Mini-Squadra Medica"] = {
1246320,
1246321,
},
["Riflettore (Scalato alla Creatura)(50% Alfa)"] = {
1246322,
},
["Tagliafase"] = {
1246323,
1246324,
1246328,
1247713,
},
["Fendifase"] = {
1246325,
},
["Mortificato!"] = {
1246326,
},
["First Vision Trigger"] = {
1246330,
},
["Seconda Visione"] = {
1246331,
1246449,
},
["Terza Visione"] = {
1246332,
1246450,
},
["KC: Clues [DNT]"] = {
1246334,
},
["Evocazione: Meddy"] = {
1246335,
},
["Pulsante Premuto"] = {
1246336,
},
["[DNT] 11.2.7 - Neighborhood - Intiaitive - Mechagon - Phase Aura - (JKM)"] = {
1246337,
},
["Scorribanda dell'Orda"] = {
1246340,
},
["Scorribanda dell'Alleanza"] = {
1246341,
},
["Tutti a Nascondersi"] = {
1246342,
},
["Pozione Sangue di Fase"] = {
1246344,
1246345,
1246346,
1248290,
1248291,
1248294,
1248303,
1248308,
},
["Fame dall'Aldilà"] = {
1246357,
1248322,
},
["Detonazione Galvanica"] = {
1246359,
},
["[DNT]Disqualified Aura"] = {
1246368,
},
["Caccia Fasica"] = {
1246369,
1246371,
},
["Contenimento di Morta'ka"] = {
1246370,
},
["Risveglio della Fioritura di Luce"] = {
1246372,
1246382,
1246527,
1246559,
},
["Resti della Conquista"] = {
1246374,
},
["Resti dell'Entropia"] = {
1246375,
},
["Lama Semiformata"] = {
1246376,
1257506,
},
["Cuore del Divoratore"] = {
1246377,
},
["Seekers 01 (DNT)"] = {
1246420,
},
["Contaminazione della Fioritura di Luce"] = {
1246443,
},
["Update Interaction [DNT]"] = {
1246444,
},
["Reazione Nulla"] = {
1246446,
},
["Prima Visione"] = {
1246447,
},
["Seekers 02 (DNT)"] = {
1246451,
},
["Seekers 03 (DNT)"] = {
1246452,
},
["[dnt] Void Channeling / Precast"] = {
1246459,
1270676,
},
["Taglio della Fenditura"] = {
1246461,
1246462,
1258401,
},
["Lama del Rovo"] = {
1246468,
1260787,
},
["[DNT] Remix Intro"] = {
1246470,
},
["[DNT] Apparatus Missile"] = {
1246471,
},
["Autorità Empirea"] = {
1246481,
},
["Verdetto Travolgente"] = {
1246488,
},
["Inseguitore Suono Setaccio dell'Arcanomatrice"] = {
1246489,
1246511,
},
["Passo di Rovo"] = {
1246492,
},
["Cancel Holding Brew [DNT]"] = {
1246495,
1246498,
1246500,
1246501,
1246503,
1246504,
},
["Charge Straight Forward (DNT)"] = {
1246499,
},
["{DNT} Remove Extras"] = {
1246510,
},
["Serenità Definitiva"] = {
1246517,
1250548,
1250581,
},
["Risveglio Radicale"] = {
1246518,
1246520,
},
["[DNT] Summon Cosmetics"] = {
1246519,
},
["Vehicle Casts: Saddled Up [DNT]"] = {
1246528,
},
["Vehicle Casts: Cancel Saddled Up [DNT]"] = {
1246529,
},
["Sigilli Arcani"] = {
1246530,
1246531,
},
["[DNT]hit by soul orb"] = {
1246532,
},
["Unità Entropica"] = {
1246536,
1246537,
},
["[DNT]Ok to break the machine"] = {
1246538,
},
["Vincolo Nullo"] = {
1246541,
1246542,
},
["[DNT] Object Cosmetic"] = {
1246546,
1246548,
},
["Folgoratore Empireo"] = {
1246552,
1246755,
},
["Anima Temprata"] = {
1246555,
},
["Immolazione Spontanea"] = {
1246556,
1292047,
},
["[DNT] Object Cosmetic - Destroyed"] = {
1246557,
},
["Abbraccio della Falce"] = {
1246558,
},
["[ DNT]11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Area Aura"] = {
1246560,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Update Interactions"] = {
1246561,
},
["Dovere Eterno"] = {
1246562,
},
["[DNT]Zo'phex Qualifying Aura"] = {
1246563,
},
["[DNT] Void Rift Audio"] = {
1246564,
},
["[DNT]Menagerie Qualifying Aura"] = {
1246567,
},
["[DNT]Mailroom Qualifying Aura"] = {
1246568,
},
["[DNT]Speakeasy Qualifying Aura"] = {
1246569,
},
["[DNT]Ninja Qualifying Aura"] = {
1246570,
},
["[DNT]Titan Qualifying Aura"] = {
1246571,
},
["[DNT]Pirate Dragon Qualifying Aura"] = {
1246572,
},
["[DNT] 12.1.7 GM3 - System - Arcanist"] = {
1246573,
},
["Vuoto Implodente"] = {
1246576,
1246723,
},
["Ruggito di Nalorakk"] = {
1246578,
1246725,
},
["Totem Conduttivo"] = {
1246579,
1246726,
},
["Frecce Cercacuore"] = {
1246581,
1246727,
},
["Frantumazione del Vuoto"] = {
1246585,
1246731,
},
["Congelamento Improvviso"] = {
1246586,
1246732,
},
["Mana Selvaggio"] = {
1246587,
1246733,
},
["Spine Esplosive"] = {
1246588,
1246734,
},
["[DNT]Empowered Broker Qualifying Aura"] = {
1246590,
},
["[DNT]Aura Checks"] = {
1246606,
},
["Raggio di Luce Concentrato"] = {
1246607,
1246751,
1253690,
1253694,
1276747,
1302809,
1302811,
},
["Master EAB Control [DNT]"] = {
1246608,
},
["Intagliatore Celestiale"] = {
1246610,
1246758,
},
["Precisione Arcanica"] = {
1246611,
},
["Scheggia d'Energia"] = {
1246612,
1246754,
},
["Comando Verdeggiante"] = {
1246617,
1246618,
1255371,
1255372,
1280661,
},
["Arsenale: Armamenti Logori del Martello del Crepuscolo"] = {
1246619,
},
["Muco Caustico"] = {
1246621,
1246653,
},
["Sovraccarico Aspirazione del Mana"] = {
1246622,
},
["[DNT] Control Bunny Clickable Box"] = {
1246623,
},
["Furia della Foresta"] = {
1246628,
1246629,
1246630,
},
["Kill Credit (DNT) - chose lie"] = {
1246631,
},
["[DNT] 12.1.7 GM3 - System - Outfitter"] = {
1246633,
},
["[DNT] 12.1.7 GM3 - System - Attributes"] = {
1246635,
},
["[DNT] 12.1.7 GM3 - System - Antiquarian"] = {
1246636,
},
["[DNT] Free Captive"] = {
1246638,
},
["Attivazione Veggenza"] = {
1246639,
},
["Fireball [DNT]"] = {
1246640,
},
["Ingredient D Visuals"] = {
1246644,
},
["Ping Big Bloom [DNT]"] = {
1246647,
},
["[DNT] Overload Cage - Ping Bunny"] = {
1246648,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["Affetto"] = {
1246651,
},
["Elisir di Yu'relen"] = {
1246655,
},
["Linfa di Luce"] = {
1246660,
1246753,
},
["Rend [DNT]"] = {
1246662,
},
["Remiganti Infette"] = {
1246666,
},
["Hammer of Justice [DNT]"] = {
1246667,
},
["Holding Letter [DNT]"] = {
1246668,
},
["Catalizzatore Rosso Sangue"] = {
1246674,
},
["Tintura Magica"] = {
1246676,
},
["Pozione dell'Erudito"] = {
1246679,
1296729,
1331902,
},
["Intruglio Effervescente"] = {
1246688,
1251425,
},
["Pozione dell'Energia"] = {
1246707,
1319562,
1319597,
},
["Impaurito"] = {
1246711,
},
["[DNT]check stack of aura visual"] = {
1246712,
},
["Votato"] = {
1246718,
},
["[DNT] Create Flower"] = {
1246721,
},
["[DNT] Breath Facing"] = {
1246743,
},
["Floating Teapot [DNT]"] = {
1246750,
},
["Maestria: Congelamento e Frantumazione"] = {
1246752,
},
["Catena Magica"] = {
1246756,
1246997,
1247000,
1247001,
},
["Precisione Arcana"] = {
1246757,
},
["Vuoto Residuo"] = {
1246759,
},
["Misura della Corruzione"] = {
1246762,
},
["Discesa e Annullamento Mutaforma"] = {
1246763,
1271314,
},
["Fel Dampening Ward - Apply Shader Aura"] = {
1246766,
},
["Prova Recente"] = {
1246770,
},
["Corruzione!"] = {
1246771,
},
["[DNT]hit by soul orb(current target)"] = {
1246772,
},
["Energia Devastante"] = {
1246775,
1250008,
},
["Tè di Fioranima"] = {
1246776,
1247739,
},
["Raccolta Tavolo del Magazzino di Brezza Aguzza"] = {
1246777,
},
["Volatile del Vuoto Azzurro"] = {
1246781,
},
["Ping Corrupted Creature [DNT]"] = {
1246782,
},
["Divisa del Calcaluce"] = {
1246785,
},
["Nucleo Stellare"] = {
1246787,
1246930,
},
["[DNT] Collecting - AICast"] = {
1246788,
},
["[DNT] Galvanic Rifle Override"] = {
1246790,
},
["[DNT] Sky Rift"] = {
1246794,
1247304,
1247308,
1247309,
1247310,
},
["[DNT] Captive Comsetic Aura"] = {
1246795,
},
["[DNT] Infernal Spawn"] = {
1246800,
},
["Evocazione: Heka'tamos"] = {
1246808,
},
["Ritual Cosmetic"] = {
1246809,
1246812,
1246814,
},
["Frantumazione Migliorata"] = {
1246811,
},
["Spora del Vuoto"] = {
1246813,
},
["L'Unico Anello"] = {
1246815,
},
["Armadio dell'Invincibilità"] = {
1246818,
},
["Magma Rovente"] = {
1246821,
1246825,
},
["Fine del Viaggio (Stagione 3)"] = {
1246824,
},
["Freccia Centraginocchio"] = {
1246826,
1246833,
},
["[DNT] Unstable Mixture Ping"] = {
1246828,
},
["Pianta Avvizzita Sferzante"] = {
1246830,
},
["Geniere della Guardia dell'Ombra"] = {
1246835,
},
["Stivali dell'Accecamento Rapido"] = {
1246841,
1246844,
},
["Sovraccarico Barriera Arcana"] = {
1246843,
},
["[DNT] Arcane Barrier Cosmetic"] = {
1246846,
},
["[DNT]Energy"] = {
1246848,
},
["Rovi Fiorenti"] = {
1246849,
1246852,
},
["Mazzo di Diverse Cose"] = {
1246850,
1246853,
1246854,
1246859,
},
["Falsa Ossessione"] = {
1246857,
1246880,
},
["Essenza della Fioritura di Luce"] = {
1246858,
1246866,
1247036,
1247160,
1308388,
},
["Camicia del Suicida"] = {
1246861,
1246863,
},
["Void Elf Destroy Cannon [DNT]"] = {
1246864,
},
["Trascinamento Pianta Avvizzita"] = {
1246867,
},
["Akil'zon, Loa della Vittoria"] = {
1246869,
},
["[DNT]Relocator Cooldown Aura"] = {
1246873,
},
["Vaso di Maionese Infinita"] = {
1246876,
1246879,
},
["Sopraffazione Preda"] = {
1246877,
1266249,
},
["[DNT] Talent Tree - Creat Trait Config"] = {
1246878,
1252929,
},
["[DNT] Fixating"] = {
1246883,
},
["[DNT] Ping Ent"] = {
1246885,
},
["Enormous Roar [DNT]"] = {
1246886,
},
["Impatto del Dolore"] = {
1246887,
},
["Armilla dei Ren'dorei Tenebrosa"] = {
1246889,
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
["Arpa a Fenice Sfavillante"] = {
1246895,
},
["[DNT] Summon Spores"] = {
1246896,
},
["[DNT] Spawn Infernal"] = {
1246897,
1246900,
},
["[DNT] Infernal Check"] = {
1246899,
1246901,
},
["Piccone Animato dei Sin'dorei"] = {
1246902,
},
["Deposito di Posta dei Ren'dorei"] = {
1246903,
},
["Scopa Stregata"] = {
1246904,
},
["Fonte d'Acqua Lucente"] = {
1246905,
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
["Nebbia Radiosa"] = {
1246910,
},
["Cosmetic - Void Teleport In"] = {
1246911,
1266245,
1293822,
1296005,
1303931,
},
["Maledizione Vincolante"] = {
1246914,
},
["Cuscino di Lunargenta Raffinato"] = {
1246919,
},
["Fade from Black - Loaded Into Wandering Isle zone [DNT]"] = {
1246920,
},
["Piloni d'Infusione"] = {
1246921,
1246990,
1246991,
1246993,
1247637,
1247663,
1247664,
1247665,
1247672,
1247971,
1247972,
1250103,
1252185,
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
["Halazzi, Loa della Caccia"] = {
1246931,
},
["Jan'alai, Loa della Magia"] = {
1246932,
},
["Nalorakk, Loa della Guerra"] = {
1246933,
},
["Kulzi, Loa della Medicina"] = {
1246934,
},
["Filo, Loa dell'Infanzia"] = {
1246935,
},
["Pahk, Loa delle Profondità"] = {
1246936,
},
["Tappeto di Pelliccia dei Sin'dorei Goffrato"] = {
1246937,
},
["Mensola degli Haranir Legato col Cuoio"] = {
1246938,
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
["Mot'amra, Loa della Pestilenza"] = {
1246944,
},
["Armamento Emettitore Arcano"] = {
1246945,
},
["Set: Collezione Cerimoniale dei Granmartello"] = {
1246946,
},
["Impeto Arcano"] = {
1246947,
},
["Set: Collezione Cerimoniale dei Ferroscuro"] = {
1246951,
},
["Bile Fiorente"] = {
1246952,
1246953,
1260800,
1260801,
1285838,
1285883,
1285885,
1285892,
},
["Leccabisso"] = {
1246955,
},
["Eco Primordiale"] = {
1246957,
},
["[DNT] Throw Missile"] = {
1246958,
},
["[DNT] Warp Stalker Catch"] = {
1246961,
1246964,
},
["Segnale - Combinazione Poltiglia"] = {
1246962,
},
["Velo Psichico"] = {
1246965,
1246968,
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
["Scia di Melme"] = {
1246981,
},
["Raffica di Lance Avvelenate"] = {
1246986,
1246987,
1247028,
1247030,
1253315,
1253326,
},
["[DNT] Rescue Bark - Ethereal"] = {
1247009,
},
["Araldo della Fine dei Tempi"] = {
1247010,
},
["[DNT] Rescue Bark - Void Elf"] = {
1247017,
},
["Vuoto in Fusione"] = {
1247018,
},
["[DNT] Bonfire - HWT"] = {
1247020,
},
["Nova Straripante"] = {
1247029,
},
["Corda da Trascinamento"] = {
1247034,
},
["Scoppio Fluorescente"] = {
1247039,
},
["Sfida di Astalor"] = {
1247041,
1248063,
},
["12.0 Max - Q02a/Q02b - Quest Accept VO"] = {
1247042,
},
["Iperinfusione"] = {
1247045,
},
["Scudo Fluorescente"] = {
1247050,
},
["Potenza della Fioritura di Luce"] = {
1247052,
},
["Concentrazione Frigida"] = {
1247055,
},
["Tentacoli Folgoranti"] = {
1247056,
1247057,
},
["Traslocatore"] = {
1247065,
1247079,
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
["Salto dell'Ombra"] = {
1247078,
1247115,
1247117,
},
["Pilone della Stasi"] = {
1247083,
},
["Turbine del Vuoto"] = {
1247085,
},
["[DNT] Siphon Stave Trail - West"] = {
1247088,
},
["Cono di Ghiaccio"] = {
1247090,
},
["Ammantato dalle Ombre"] = {
1247091,
},
["[DNT] Siphon Stave Trail - Central"] = {
1247092,
},
["Dono del Tecnomante"] = {
1247093,
},
["[DNT] Siphon Stave Trail - Eastern"] = {
1247096,
},
["Pittura Murale"] = {
1247108,
},
["Carino?"] = {
1247128,
},
["Paura?"] = {
1247129,
},
["Preghiere Efficienti"] = {
1247131,
},
["Rituale di Trasformazione"] = {
1247134,
},
["Consegna di Radislancio!"] = {
1247135,
},
["Piegatura delle Radici al Volere di Ruilla"] = {
1247148,
},
["Relic 06 - Wire Uncrossing Mini-Game 03 - Kill Credit to Player Only + Cancel Aura [DNT]"] = {
1247151,
},
["Aura del Personaggio"] = {
1247155,
1293467,
},
["Arcane Manifestation Death Cosmetic"] = {
1247158,
},
["Massacro della Preda"] = {
1247161,
1247191,
},
["Void Manifestation Death Cosmetic"] = {
1247162,
},
["[DNT] Outsiders Leave"] = {
1247165,
},
["Ritorno del Dolore"] = {
1247167,
},
["Relic 06 - Area Trigger - Poison from Above [DNT]"] = {
1247172,
},
["[DNT]Cancel Root Dash Delivery Aura"] = {
1247173,
},
["Relic 06 - Poison from Above - Cancel Area Trigger Aura + Kill Credit with Label [DNT]"] = {
1247177,
},
["[DNT] Hidden Altar - Door Visual"] = {
1247184,
},
["Rinvigorimento Pianta Sferzante Bruciata"] = {
1247185,
},
["Freccia Straziante"] = {
1247196,
1247197,
},
["Conforto per la Terra"] = {
1247203,
},
["[DNT] Brew Tea"] = {
1247204,
},
["Artiglio Frattale"] = {
1247212,
1247213,
1247215,
},
["[DNT] Boss Channeling Visual - Wider Circle"] = {
1247222,
},
["[DNT] Siphon Stave Trail - Issam"] = {
1247223,
},
["[DNT] Om'taha to Player"] = {
1247225,
},
["[DNT] Sleeping"] = {
1247226,
},
["Dark Mojo Visual"] = {
1247228,
},
["[DNT] Bonfire - Horde"] = {
1247235,
},
["[DNT] Bonfire - Alliance"] = {
1247236,
},
["[DNT] Wastes Sparkle"] = {
1247250,
},
["Protetto dalla Natura"] = {
1247255,
},
["[DND] Trading Post Activity - Credit"] = {
1247256,
},
["[DNT] Burning Writ-Weaver"] = {
1247257,
},
["[DNT] Goddess' Call"] = {
1247258,
},
["[DNT] Memorial Plaque"] = {
1247259,
},
["[DNT] Cancel All Barge Auras - Quest Abandon"] = {
1247260,
},
["[DNT] Bonfire - Goodbye"] = {
1247268,
},
["[DNT] Cancel All Barge Convos"] = {
1247269,
},
["Estensione di Russula"] = {
1247270,
},
["Radice del Mondo"] = {
1247271,
},
["Richiamo di On'ohia"] = {
1247272,
},
["[DNT] Bonfire - Silly"] = {
1247273,
},
["Speranza del Cielo"] = {
1247274,
},
["[DNT] Bonfire - Nothing"] = {
1247276,
},
["Baraonda del Corridore nel Tempo"] = {
1247283,
},
["[DNT] Test Targeting"] = {
1247286,
},
["Hex Guard Cosmetic - Hex Mask 01"] = {
1247292,
},
["Hex Guard Cosmetic - Tiki  Mask 01"] = {
1247293,
},
["Hex Guard Cosmetic - Tiki  Mask 02"] = {
1247294,
},
["Tamburo dei Legami Rinnovati"] = {
1247311,
1247625,
1247626,
1247627,
1247628,
1247951,
1269166,
},
["Relic 06 - Accepting Guardianship 01 - Root + Client-Side Scene [DNT]"] = {
1247314,
},
["Relic 06 - Accepting Guardianship 02 - Kill Credit with Label to Player Only [DNT]"] = {
1247315,
},
["Npc Join Player Party"] = {
1247322,
1247558,
1249690,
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
["Nucleo Nero"] = {
1247370,
1247375,
},
["Prescelto di Nalorakk"] = {
1247374,
1267088,
1282836,
},
["Totem Instabile"] = {
1247376,
1247516,
1306890,
1306893,
1309924,
1309925,
},
["Xylema Melmoso"] = {
1247377,
1247644,
},
["Relic 06 - Root Path Client-Side Scenes [DNT]"] = {
1247380,
},
["Relic 06 - PC BattleRoar Animkit to Chase away Poison from Above [DNT]"] = {
1247388,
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
["Missione Mondiale di K'aresh"] = {
1247398,
},
["[DNT]So'leah Great Vault Credit Aura"] = {
1247399,
},
["Portale: Boschi di Cantoeterno"] = {
1247406,
},
["Portale per Z2"] = {
1247407,
},
["Portale per Z3"] = {
1247408,
},
["Portale per Z4"] = {
1247409,
},
["Portale per Divertimento"] = {
1247410,
},
["Marciume Radicale"] = {
1247411,
},
["[DNT] Brain Channel - Nature Beam"] = {
1247414,
},
["Preda Indebolita"] = {
1247415,
},
["Velo Rosso, Mano Pronta"] = {
1247421,
},
["Valore Bruciante"] = {
1247422,
},
["Consunzione Nulla"] = {
1247424,
},
["Freddo Acciaio Affilato"] = {
1247492,
},
["Fase del Vate della Rovina"] = {
1247502,
},
["Raggio della Fioritura di Luce"] = {
1247513,
1260803,
1285894,
},
["Radice Vile"] = {
1247517,
1259067,
},
["Summon Voidstalkers [DNT]"] = {
1247518,
},
["Combustione Esplosiva"] = {
1247522,
1247524,
},
["Pezzi d'Anima Frammentati"] = {
1247523,
},
["Stregoneria Sferica"] = {
1247525,
},
["[DNT] Rootways - Portal"] = {
1247530,
},
["[DNT] Rootway Burst - Portal"] = {
1247532,
},
["Ingordigia d'Anime"] = {
1247534,
},
["Scarica della Fioritura di Luce"] = {
1247536,
},
["Istinto Demoniaco"] = {
1247538,
},
["Rifrazione Cristallina"] = {
1247544,
},
["Summon Voidstalkers - Portals [DNT]"] = {
1247545,
},
["Aggro Ping 50 [DNT]"] = {
1247546,
},
["[DNT] 11.2.7 Sound - Housing - Ambience - Test - Void - Enabler"] = {
1247548,
},
["[DNT] 11.2.7 Sound - Housing - Ambience - Test - Flavor - Enabler"] = {
1247552,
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
["Liberazione Nadia"] = {
1247572,
},
["[DNT] Feed Tea"] = {
1247573,
},
["Lucidità di Akil'zon"] = {
1247577,
1301768,
},
["Rapidità di Halazzi"] = {
1247578,
},
["Calore di Jan'alai"] = {
1247579,
1308662,
},
["Risolutezza di Nalorakk"] = {
1247580,
},
["Suono Calante dell'Arcanomatrice"] = {
1247585,
},
["[DNT] Create Bonfire"] = {
1247595,
},
["[DNT]Telekinetic Onslaught Ping"] = {
1247600,
},
["[DNT]Desaturate"] = {
1247602,
1247604,
},
["[DNT] Freedom"] = {
1247603,
},
["Onda Gravitazionale"] = {
1247611,
1247612,
1250836,
1250838,
},
["Equipaggia il Completo di Trasmogrificazione"] = {
1247613,
1263886,
1283376,
},
["Channel: Cosmic Void Beam to Target Base [DNT]"] = {
1247614,
},
["[DNT] Launch Housing Tutorial - 01"] = {
1247620,
},
["[DNT] Launch Housing Tutorial Aura - 01"] = {
1247621,
},
["[DNT] Housing Tutorial Tour Cred"] = {
1247622,
},
["Dono di Shadra"] = {
1247624,
1248161,
},
["Stella Imbottigliata"] = {
1247632,
1247681,
},
["[DNT] [Do not use] UX test break all machine"] = {
1247633,
},
["Prova di Eternus: Sabbie del Tempo"] = {
1247636,
1247643,
},
["Raffica di Fiori e Spine"] = {
1247641,
1260790,
},
["Benda di Scorta di Adarus"] = {
1247645,
1247656,
1247724,
},
["Summon Voidstalkers - Portal 1 [DNT]"] = {
1247647,
},
["Summon Voidstalkers - Portal 2 [DNT]"] = {
1247648,
},
["Summon Voidstalkers - Portals and Voidstalkers 1. Cover [DNT]"] = {
1247649,
1292528,
},
["Summon Voidstalker 1 [DNT]"] = {
1247650,
},
["Summon Voidstalker 2 [DNT]"] = {
1247652,
},
["[DNT] Capital City - Embassy"] = {
1247654,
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
["Colpo di Spore di Luce"] = {
1247669,
},
["Vedo... Anzi, Non Vedo"] = {
1247671,
},
["[DNT] Taunt Crowd - On Channel Interrupted"] = {
1247678,
},
["[DNT] [Do not use] UX test break 1 machine"] = {
1247682,
},
["Granaculeo"] = {
1247685,
1247746,
},
["Trappola di Traslazione Artigianale"] = {
1247687,
1247690,
},
["Putrescenza"] = {
1247688,
},
["Protezione e Cure per Harandar"] = {
1247696,
},
["Calcolo di Moratari"] = {
1247702,
1247705,
1247710,
},
["[DNT] Boss 2 Approach"] = {
1247703,
1247709,
1247711,
1247715,
},
["[DNT]Shadow soul Edge Glow"] = {
1247714,
},
["[DNT]Arcane soul Edge Glow"] = {
1247717,
},
["Rimozione Recupero"] = {
1247718,
},
["Lancio Recupero di The War Within"] = {
1247722,
1247723,
1247725,
1247726,
},
["[DNT] Unit Condition Vis Test - A"] = {
1247732,
},
["[DNT] Unit Condition Vis Test - B"] = {
1247733,
},
["Cute Vote [DNT]"] = {
1247735,
},
["Scary Vote [DNT]"] = {
1247737,
},
["Lanciabrina"] = {
1247743,
},
["Clima Inclemente"] = {
1247744,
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
["Prova di Eternus: Flussi Temporali Manifesti"] = {
1247752,
1247755,
},
["Follia di Luce"] = {
1247753,
1247960,
1247981,
1253902,
1253903,
1255708,
1255710,
},
["Flussi Temporali Manifesti"] = {
1247757,
1247758,
1247760,
1247761,
1255767,
},
["Sintonia Glaciale"] = {
1247759,
},
["Destabilizzazione dei Flussi Temporali"] = {
1247762,
},
["[DNT]Silkworm Power Bar Color"] = {
1247763,
},
["Destabilizzazione Temporale"] = {
1247764,
},
["[DNT][DO not use] UX test switch range ethereal"] = {
1247765,
},
["[DNT] Shade Pings Sideras"] = {
1247766,
},
["[DNT][DO not use] UX test switch melee ethereal"] = {
1247767,
},
["[DNT][DO not use] UX test switch LT ethereal"] = {
1247768,
},
["Set: Pacchetto di Mantelli Eterei"] = {
1247772,
},
["Fine dell'Inverno"] = {
1247775,
1280757,
},
["Set: Scorta di Nastri di K'aresh"] = {
1247776,
},
["Tempesta di Comete!"] = {
1247778,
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
["[DNT] Hex Glow"] = {
1247801,
},
["Eco Pulsante"] = {
1247802,
},
["Granuli del Vuoto"] = {
1247805,
1247806,
},
["Evocazione: Mercenario Affamato"] = {
1247811,
1247813,
1247821,
1247824,
1247866,
1247868,
},
["Sputesplosione"] = {
1247812,
},
["[DNT] Altar - Auto-Collect"] = {
1247814,
1247815,
1247817,
1247818,
1247819,
1247820,
1247822,
1247823,
1251321,
1251322,
1251575,
1251576,
},
["Eco Repulsiva"] = {
1247846,
},
["[DNT] Cancel Steward Guardian Aura"] = {
1247884,
},
["Tempo Stabilizzato"] = {
1247901,
},
["[DNT] Heckle"] = {
1247903,
1247905,
1247915,
1248370,
1248371,
1248373,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Uninteractable Script (Hufton)"] = {
1247906,
},
["Rimozione Trasmogrificazioni Attuali"] = {
1247917,
},
["Cancel Bombing Run Clientscene [DNT]"] = {
1247927,
},
["Purifying Beam (Impact Visual) [DNT]"] = {
1247936,
},
["Sferzata Ombrale"] = {
1247937,
1248006,
1248007,
1252885,
1271388,
},
["[DNT] Close to Steward"] = {
1247950,
},
["Portale: Guglia dell'Odio"] = {
1247954,
1247959,
},
["Fardello della Perdita"] = {
1247957,
},
["Ritorno della Perdita"] = {
1247958,
},
["Vate della Rovina: Opzione 1"] = {
1247961,
},
["12.0 Max Campaign - Ch 1 - Technicians Servicing Warframe"] = {
1247962,
},
["[DNT] Ping Steward - Cover"] = {
1247964,
},
["Vate della Rovina: Opzione 2"] = {
1247968,
},
["Vate della Rovina: Opzione 3"] = {
1247969,
},
["[DNT] Healing Wave"] = {
1247970,
},
["Fuoco di Sfregioluce"] = {
1247975,
1247976,
1247984,
1255699,
1261558,
1264429,
1264439,
1264450,
1264452,
1265954,
1265960,
1265984,
1265985,
1271433,
},
["Raccolta Micropozzo"] = {
1247977,
1247986,
},
["Prova di Eternus: Vespro dell'Infinito"] = {
1247979,
1247980,
},
["Superzelo"] = {
1247982,
},
["Vespro dell'Infinito"] = {
1247983,
},
["Omicida Motivato"] = {
1247993,
},
["Prova di Eternus: Riflessi del Crepuscolo"] = {
1247994,
1248051,
},
["Dissipatore di Calore"] = {
1248002,
},
["Capolinea Oscuro"] = {
1248009,
},
["Adepto della Doppia Incantazione"] = {
1248014,
},
["Esplorazione Astrale"] = {
1248015,
},
["[DNT] Lightbloom Beam"] = {
1248020,
},
["[DNT] Lightbloom Teleport"] = {
1248022,
},
["Stivale di Melma"] = {
1248023,
},
["[DNT] Log"] = {
1248025,
},
["[DNT] Test Chat Emote"] = {
1248029,
},
["Credit - Market Guardian [DNT]"] = {
1248031,
},
["Protocolli di Riparazione Disponibili"] = {
1248034,
},
["[DNT] Ping Thornmaw"] = {
1248036,
},
["Raccolta Cassa del Tesoro della Serpe delle Nubi Dorata"] = {
1248037,
},
["Scelta Recupero"] = {
1248038,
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
["Evocazione: Tomo"] = {
1248048,
1257537,
},
["Consulta il Tomo"] = {
1248049,
1255165,
},
["Demolitore del Globo"] = {
1248052,
},
["Riflessi del Crepuscolo"] = {
1248053,
1248054,
1249912,
},
["[DNT] Massive Damage"] = {
1248056,
},
["Essenza Mescolata"] = {
1248064,
},
["Potenziamento Traslocazionale"] = {
1248066,
},
["Portale: Guglia della Pena"] = {
1248069,
1248075,
},
["[DNT] Bomb Spore Cosmetic"] = {
1248072,
},
["[DNT] Cancel Clientscene + Abandon Vehicle + Return"] = {
1248079,
},
["[DNT] Follow Trail 01"] = {
1248088,
},
["TransportGUID"] = {
1248092,
},
["[DNT] Reroll"] = {
1248097,
1277475,
},
["[DNT] Dagger Visual"] = {
1248098,
},
["[DNT] Dead Thornmaw Cosmetic"] = {
1248101,
},
["[DNT] Ping Bomb Spore"] = {
1248103,
},
["Abiti del Corsaro Sartiesalate"] = {
1248104,
},
["Piantina Distorta dal Fatuo"] = {
1248105,
1248107,
1248307,
},
["Estrazione Fibra"] = {
1248106,
},
["Contratto di Sangue"] = {
1248108,
1248109,
1249932,
},
["[DNT] Cancel Trail 01"] = {
1248110,
},
["Singolarità Instabile"] = {
1248112,
1248116,
1248121,
1248130,
1263984,
1264188,
1264191,
1282770,
},
["Portale: Fossa della Perfidia (Spedizione: Arena Sfregiavuoto)"] = {
1248113,
1248117,
},
["Spia del Crepuscolo"] = {
1248114,
1266712,
},
["Lancio Aralda"] = {
1248118,
},
["[DNT] Cosmetic Attack"] = {
1248124,
1248125,
},
["Pagato col Sangue"] = {
1248126,
},
["Dissoluzione Sacra + Puf"] = {
1248127,
},
["Fermati un Attimo - Dramma di Famiglia"] = {
1248135,
},
["{DNT} Teleport to Northrend"] = {
1248136,
},
["Summon: Mount [DNT]"] = {
1248144,
},
["[DNT] Kill Credit for House Already Owned"] = {
1248145,
},
["[DNT] Summon Flower"] = {
1248149,
1248160,
},
["Lancio Cartello"] = {
1248157,
},
["Intralcio alla Preda"] = {
1248159,
},
["Cosa C'è per Pranzo"] = {
1248164,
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
["[PH] Trigger Minigame"] = {
1248170,
},
["Pugnale alla Gola"] = {
1248172,
1249933,
},
["Raccolta Maschera Tiki Furiosa"] = {
1248176,
1306499,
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
["[DNT] Slow Aura"] = {
1248183,
1295373,
},
["[DNT]anim swap overwrite"] = {
1248185,
},
["Teletrasporto: Traversa degli Intrighi"] = {
1248186,
1253942,
1289775,
},
["Richiamo Scorzasecca"] = {
1248194,
1248198,
},
["[DNT] Follow Trail 02"] = {
1248199,
},
["[DNT] Follow Trail 03"] = {
1248200,
},
["[DNT] Follow Trail 04"] = {
1248201,
},
["[DNT] Cancel Trail 02"] = {
1248202,
},
["[DNT] Cancel Trail 03"] = {
1248203,
},
["[DNT] Cancel Trail 04"] = {
1248204,
},
["Veleno Cristallino"] = {
1248205,
1270889,
},
["[DNT] Scorpion Tail"] = {
1248208,
1261019,
1272451,
},
["Lacerazione Fasica"] = {
1248209,
1248211,
},
["Teleport to Entrance (DNT)"] = {
1248212,
},
["Giurasangue"] = {
1248214,
},
["Set: Paramenti Alati della Sentinella Cava"] = {
1248215,
},
["[DNT]Littler machine on"] = {
1248216,
},
["Set: Vilmanto Brutale del Mastino Ardente"] = {
1248220,
},
["Set: Piumaggio della Madre Aquila"] = {
1248221,
},
["Spalla"] = {
1248222,
1248731,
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
["Evocazione: Astre"] = {
1248227,
1248732,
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
["Rabbia della Vincolatrice d'Anime"] = {
1248236,
},
["Raccolta Braciere a Sospensione dei Tauren"] = {
1248238,
},
["Infinite Possibilità"] = {
1248240,
1248244,
},
["Quest Push"] = {
1248241,
1248242,
1248245,
1248246,
1248247,
1248248,
1248249,
1248250,
1248251,
1248252,
1248253,
1248254,
},
["Minaccia Vicina"] = {
1248258,
},
["[DNT] House Denied from Tocho - 01"] = {
1248265,
},
["[DNT] House Denied from Tocho - 02"] = {
1248266,
},
["[DNT] House Denied from Tocho - 03"] = {
1248267,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 01 - Guardian"] = {
1248275,
},
["[DNT] House Hunting Time Out - 01"] = {
1248279,
},
["[DNT] House Hunting Time Out - 02"] = {
1248280,
},
["[DNT] Housing - Tutorials - Clear Auras"] = {
1248284,
},
["[DNT] Brightthorn Entrance"] = {
1248285,
},
["Navigazione verso Lunargenta"] = {
1248297,
},
["[DNT] House Purchased"] = {
1248306,
1265354,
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
["Tocco Inibitorio"] = {
1248319,
1248323,
1248333,
},
["Ethereal Chest (DNT)"] = {
1248326,
},
["Raccolta Planetario Meccanico della Mietitura Oscura"] = {
1248330,
},
["Raggi della Prigione"] = {
1248332,
},
["Loom'ithar[DNT]"] = {
1248336,
},
["Distributore Automatico di Calciobombe Danneggiato"] = {
1248340,
},
["In Volo Come un'Aquila"] = {
1248341,
1248376,
},
["Pitched (DNT)"] = {
1248342,
},
["Landed (DNT)"] = {
1248346,
},
["Lancio Lungo"] = {
1248358,
},
["[DNT] AICast - Killer Heckle"] = {
1248375,
},
["[DNT] Heckler Cosmetic"] = {
1248404,
},
["Hex Guard Cosmetic - Tiki  Mask 03"] = {
1248407,
},
["[DNT] Heckle Death"] = {
1248408,
},
["Ondata Cosmica"] = {
1248418,
},
["[DNT] Haranir Allied Race Border"] = {
1248426,
},
["[DNT] Haranir Allied Race Border - Area Trigger"] = {
1248427,
},
["Errore di Stampa Tridimensionale"] = {
1248428,
1248429,
},
["Equipaggiamento Razzo a Biocarburante Danneggiato"] = {
1248431,
},
["[DNT] 11.2 Raid - Manaforge - Electric Pipe - Sound Squisher"] = {
1248441,
},
["Raccolta Candeliere Fumoso"] = {
1248448,
},
["Aura di Pace"] = {
1248451,
1248452,
1250812,
},
["[DNT] Cancel Weapon Visuals"] = {
1248454,
},
["Potere Reciproco"] = {
1248457,
},
["Sovraccarico Stellare"] = {
1248479,
},
["[DNT] Moldering Fighter Emerge"] = {
1248487,
},
["[DNT] Terrified Spectator Flees"] = {
1248488,
1248489,
},
["Pergamena del Tempio di Zin-Malor"] = {
1248495,
},
["Segnale per Astre"] = {
1248496,
},
["[DNT]Tank Teleport"] = {
1248499,
1248502,
1248506,
},
["Veleno del Maestro Dimenticato"] = {
1248501,
1248517,
1249934,
},
["[DNT] Shotgun Visual"] = {
1248503,
},
["Luminosità dell'Arma"] = {
1248504,
1248653,
},
["Sacca Senza Fondo dell'Entropia"] = {
1248507,
},
["RPE Intro Scene Done (DNT)"] = {
1248512,
},
["Rampino Strappavolo"] = {
1248513,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Khaz Algar"] = {
1248520,
},
["Lancio Torcia di Mezza Estate"] = {
1248524,
},
["[DNT] Cancel Weapon Auras"] = {
1248563,
},
["Nessun Testimone"] = {
1248595,
1248793,
1249946,
},
["[DNT] Spores"] = {
1248596,
},
["Segnale ai Guardiani"] = {
1248598,
1249172,
1258567,
1265597,
},
["[DNT] Spore Fog"] = {
1248600,
},
["Attivazione Nessun Testimone"] = {
1248601,
},
["Macinatura Erbe di Palude"] = {
1248608,
1248609,
1281519,
1281520,
},
["Proiettore del Vuoto dei Ren'dorei"] = {
1248610,
},
["Lampione dei Ren'dorei"] = {
1248611,
},
["Cristallo Etercaricato Ambientale"] = {
1248612,
},
["Scrutastelle dei Ren'dorei"] = {
1248613,
},
["Lampada di Telogrus Piccola"] = {
1248614,
},
["Struttura da Artigianato dei Ren'dorei"] = {
1248615,
},
["Globo della Distorsione dei Ren'dorei"] = {
1248616,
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
["[DNT] M'arla - Abandon"] = {
1248639,
},
["Catapult - Load (DNT)"] = {
1248641,
1248649,
1248657,
},
["Relic 07 - Back to your Body [DNT]"] = {
1248643,
},
["Onore al Falò"] = {
1248648,
},
["Assemblamento Copricapo"] = {
1248651,
},
["[DNT] Sheathing/Unsheathing Test"] = {
1248658,
},
["Equipaggiamento Fantasma"] = {
1248660,
1263310,
},
["Coda di Lancio: Implacabile"] = {
1248662,
},
["Esoscheletro Cosmico"] = {
1248666,
1248667,
1265844,
},
["Posizionamento Runa"] = {
1248670,
},
["Versamento Mistura del Rito Funebre"] = {
1248677,
1248678,
1248679,
1249487,
1249488,
1249489,
1249490,
1249491,
1249492,
1249493,
1249494,
1249495,
1281538,
1281539,
1281541,
1281568,
1281569,
1281570,
1281575,
1281576,
1281577,
},
["Protezione Accelerante"] = {
1248689,
1271317,
},
["Comando Dispotico"] = {
1248697,
1260808,
1260823,
1260835,
},
["Protezione dello Spirito"] = {
1248702,
},
["Tallone di Fuococeleste"] = {
1248704,
1248705,
1248712,
},
["Fauci Prosciuganti"] = {
1248706,
1248708,
},
["Possesso Vino"] = {
1248707,
},
["Attivazione dell'Allarme"] = {
1248717,
},
["Vitalità Cosmica"] = {
1248720,
1248725,
1248729,
1248730,
1248733,
1248744,
},
["Soli Roventi"] = {
1248724,
1327760,
1327761,
},
["[DNT] Decimus Conversation Choice"] = {
1248727,
},
["Catalizzatore Maligno"] = {
1248741,
1248742,
1282509,
1282516,
1282518,
1282525,
1282600,
1282624,
1282642,
1291736,
1294107,
1297226,
1297227,
1297291,
1297292,
1297294,
},
["Frammenti di Luce"] = {
1248743,
},
["Pugni Dirompenti"] = {
1248747,
},
["Avanzata del Ciclone"] = {
1248749,
},
["Mucchio di Cronoquesiti"] = {
1248769,
},
["Determinazione Incrollabile"] = {
1248774,
1248775,
1273148,
},
["[DNT] Housing Tutorial Tidy Alliance Cred"] = {
1248780,
},
["Convo Trigger (DNT)"] = {
1248782,
},
["[DNT] Housing Tutorial Remove Junk Cred"] = {
1248783,
},
["[DNT] Housing Tutorial Tidy Complete Cred"] = {
1248788,
},
["[DNT]Tazavesh Scenario Complete Check Aura"] = {
1248789,
},
["Complete Event [DNT]"] = {
1248790,
},
["Complete Event in Favor of N [DNT]"] = {
1248791,
},
["Complete Event in Favor of J [DNT]"] = {
1248792,
},
["Personal Phase - Aura [DNT]"] = {
1248794,
},
["Scheggia di Arcanocristallo Svelta"] = {
1248795,
},
["Accordo Saltato"] = {
1248798,
},
["[DNT] Flag Decor Tutorial Quests"] = {
1248801,
},
["Push Loot - Ethereal Energy Item [DNT]"] = {
1248804,
},
["[DNT] Container 2 Filled"] = {
1248810,
},
["[DNT] Container 3 Filled"] = {
1248811,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Soldier: Leave (Hufton)"] = {
1248814,
},
["Eco Forgiata dal Vuoto"] = {
1248816,
},
["{DNT} Teleport to Magni"] = {
1248821,
},
["Pugni di Giadafulgida"] = {
1248823,
},
["[DNT] Research Count"] = {
1248824,
},
["Ritmo Aereo"] = {
1248833,
1248835,
},
["Volteggio dell'Uragano"] = {
1248837,
},
["[DNT] Place Decor"] = {
1248841,
},
["[DNT] Bonfire - IR"] = {
1248850,
},
["[DNT] Bonfire - Quests"] = {
1248852,
},
["[DNT] Bonfire - Demons"] = {
1248854,
},
["[DNT] Bonfire - Power"] = {
1248855,
},
["Maledizione Uroborica"] = {
1248856,
1248858,
1248859,
1248860,
1248903,
1295825,
1295836,
1295843,
1305627,
1305628,
1305629,
1315060,
1315159,
},
["Decadimento Spettrale"] = {
1248857,
1253779,
1266723,
},
["Manto di Stelle"] = {
1248861,
1248862,
1248864,
1248866,
1248907,
1255768,
1255771,
1255772,
1255773,
1255774,
1266529,
1266530,
1266531,
},
["Ricettacolo Rigonfio di Morte"] = {
1248863,
1248879,
1252864,
},
["Editto del Santuario"] = {
1248867,
1248868,
1248869,
1248870,
1248911,
1265593,
1265780,
1265915,
1265916,
1265919,
},
["Kris Entropico del Fatuo"] = {
1248871,
1248872,
1248873,
1248874,
1248915,
1266072,
1266077,
1266078,
},
["Lancia Biliare Corrosiva"] = {
1248875,
1248876,
1248877,
1248878,
1248919,
1295761,
1295762,
1305083,
1305642,
1305643,
1305644,
1315061,
1315162,
},
["Nullonda Immobile"] = {
1248880,
1248881,
1248882,
1248883,
1248923,
1256628,
1266533,
1266534,
1266535,
1279997,
1315480,
1315481,
1315482,
1315483,
},
["Mandato della Morte Sacra"] = {
1248884,
1248885,
1248886,
1248887,
1248927,
1261324,
1261341,
1262359,
1262364,
1262365,
},
["Corona d'Ebano del Soggiogamento"] = {
1248888,
1248889,
1248890,
1248891,
1248931,
1261040,
1262376,
1262377,
1262378,
},
["Favore di Dundun"] = {
1248892,
1248893,
1248894,
1248895,
1248935,
1289519,
1296018,
1296019,
1296039,
1296041,
1296043,
1305673,
1305674,
1305675,
1315063,
1315183,
},
["Acchiappasogni Spezzanima"] = {
1248896,
1248897,
1248898,
1248899,
1248939,
1296121,
1305682,
1305683,
1305684,
1315064,
1315185,
},
["Summon Interrupt Bot (DNT)"] = {
1248949,
1248953,
1249192,
},
["Morso Fiorente"] = {
1248950,
},
["[DNT] Eternus Advances the Timeline"] = {
1248960,
},
["[DNT] Delve Entrance Clickable"] = {
1248964,
},
["Loot + Event [DNT]"] = {
1248966,
},
["Moneta Fortunata"] = {
1248970,
1248971,
},
["Ripulitura della Strade di Dalaran"] = {
1248972,
},
["Dissoluzione Assoluta"] = {
1248975,
},
["[DNT] Test Interact Aura"] = {
1248978,
},
["Fioritura Sbocciante"] = {
1248982,
1260797,
},
["Lavoro Ininterrotto"] = {
1248984,
},
["Fioritura Selvaggia"] = {
1248987,
1249134,
1249140,
1249142,
1249143,
1249145,
1249146,
1249147,
},
["Set: Completo Consumato del Cultista del Crepuscolo"] = {
1248993,
},
["[dnt] A Voice Inside: Voidcaster Ping"] = {
1248997,
},
["Bacchetta delle Proporzioni Ridotte"] = {
1248999,
},
["Bengala di Flora"] = {
1249002,
1260785,
},
["Folgore Interrompibile"] = {
1249013,
1249021,
},
["Passo Offuscante"] = {
1249014,
1249020,
1249027,
1249043,
1252875,
1261560,
},
["Assalti Elementali"] = {
1249016,
1249099,
1249161,
1249170,
},
["Grido Temibile"] = {
1249017,
1255156,
1265940,
},
["Piccola Palla di Rabbia"] = {
1249018,
},
["Festaiolo Musicale"] = {
1249023,
},
["Dardo Rigoglioso"] = {
1249025,
1255324,
1260795,
},
["Interrupt Check (DNT)"] = {
1249028,
},
["[DNT] Marker: Spawned Version of Creature"] = {
1249030,
},
["Barriera Rigogliosa"] = {
1249031,
1260796,
},
["Oscillazione a Sinistra"] = {
1249036,
},
["[DNT] Skyriding Area Trigger"] = {
1249038,
},
["Oscillazione a Destra"] = {
1249039,
},
["Reset Interrupt (DNT)"] = {
1249042,
},
["Esecuzione di \"Oscillazione a Sinistra\""] = {
1249045,
1331083,
},
["Esecuzione di \"Oscillazione a Destra\""] = {
1249049,
1331084,
},
["Force Spawn [DNT]"] = {
1249050,
},
["Ping Eagles [DNT]"] = {
1249076,
1276790,
},
["Ping Spiders [DNT]"] = {
1249080,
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
["Lanci della Moneta Vincolafato"] = {
1249093,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Quest Summons Pulse"] = {
1249096,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Corpse Return Void Missiles"] = {
1249097,
},
["Liberazione Umbric"] = {
1249098,
},
["[DNT] Summon Zul'jarra"] = {
1249101,
1249151,
1268708,
},
["Folgorato!"] = {
1249104,
},
["Make Interactible - Targeted"] = {
1249109,
},
["Ricevimento Fasciature"] = {
1249111,
},
["Reset RPE Cutscene (DNT)"] = {
1249117,
},
["[DNT] Taxi"] = {
1249120,
},
["[DNT] Channel Fel Energy"] = {
1249121,
},
["[DNT] Marker: Geoffrey at the Inn"] = {
1249125,
},
["Mana Wyrm Name Override [DNT]"] = {
1249129,
},
["Segnale per Zul'jarra"] = {
1249131,
1287064,
},
["Rimozione Elmo di Nanea"] = {
1249132,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Aura Bomba Fumogena dell'Arena"] = {
1249139,
},
["Canalizzazione: Focus del Vuoto su di Sé"] = {
1249153,
},
["Ahune - Ambiente Pavimento Scivoloso"] = {
1249156,
},
["Raggio alla Canalizzazione della Faglia"] = {
1249158,
},
["Stonatura"] = {
1249162,
},
["[DNT] Summon Om'taha for Bark"] = {
1249163,
1249164,
},
["{DNT} Teleport to Coreway"] = {
1249166,
1257533,
},
["Attivazione Nalorakk"] = {
1249177,
},
["Pergamena del Vigore"] = {
1249178,
},
["Rovo della Fioritura di Luce"] = {
1249179,
},
["[DNT] Dummy Ping - Eagles"] = {
1249180,
},
["[DNT] Manaforge Vandals Rewards Renown Unlock"] = {
1249181,
},
["Boss Death Cosmetic"] = {
1249182,
1249184,
},
["Vincolato al Patto"] = {
1249185,
},
["[DNT] Snow Storm"] = {
1249187,
},
["{DNT} Teleport to Meadery"] = {
1249188,
},
["Borsellino Traboccante"] = {
1249190,
},
["Sventura Erogata"] = {
1249194,
},
["Echo Death Cosmetic"] = {
1249199,
1249200,
},
["Banchetto del Prescelto"] = {
1249201,
1249202,
},
["Verso l'Inevitabile"] = {
1249204,
1249208,
},
["{DNT} Teleport to Taelloch"] = {
1249205,
},
["Ruggito Discordante"] = {
1249207,
1255164,
},
["[DNT] Timewarped Obelisk Despawn Visual"] = {
1249210,
},
["Raccolta Mappa d'Esplorazione della Vilmartello"] = {
1249218,
},
["Speranza Ritrovata"] = {
1249220,
},
["Submerge (DNT)"] = {
1249222,
},
["Sferzata Squarciante"] = {
1249223,
},
["Dirt Credit [DNT]"] = {
1249224,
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
["[DNT] Cloak Currency"] = {
1249244,
1249245,
},
["Sconfinato"] = {
1249247,
1249248,
},
["Sollevazione Oscura"] = {
1249251,
1259900,
1259903,
},
["[DNT] Lightbloom Critter"] = {
1249253,
},
["Cosmetic - SitGround and Eat Breakable (Eagle Egg, Right Hand)"] = {
1249254,
},
["Dundun"] = {
1249256,
1298951,
1299672,
},
["Breccia del Vuoto"] = {
1249257,
1253798,
1253838,
},
["Missili Arcani Potenziati"] = {
1249258,
},
["Sopporto degli Hash'ey"] = {
1249259,
1249260,
},
["Collasso Ombrale"] = {
1249261,
1249262,
1249265,
1249266,
1249309,
1249716,
1257697,
1260203,
1260206,
1265398,
},
["12.0 Delves - DevouringHost01 - V03 - Portal Stone: Spawn Spell (Hufton)"] = {
1249263,
1259189,
},
["Scour Thy Soul"] = {
1249268,
1332952,
1332954,
},
["Colpa"] = {
1249270,
1316458,
1316459,
1316460,
},
["Destructive Technique"] = {
1249278,
1332605,
},
["All'Osso"] = {
1249279,
1327339,
},
["Scia di Braci"] = {
1249280,
1326683,
1326688,
1326721,
},
["Ultima Scommessa"] = {
1249281,
1326511,
1326512,
1326529,
},
["Chirurgo Infernale"] = {
1249282,
1326743,
},
["Pallottola d'Argento"] = {
1249284,
1326939,
1326942,
},
["Stygian Fireworks"] = {
1249285,
1332903,
},
["Canne Mozze"] = {
1249286,
1326953,
},
["Legame Fatale"] = {
1249287,
1329461,
1329466,
1329490,
1329491,
},
["Balla con il Diavolo"] = {
1249288,
1332628,
1332630,
1332631,
1332640,
},
["Effetto Cosmetico Marcia"] = {
1249321,
1284667,
},
["[DNT] Check Armor"] = {
1249328,
1249329,
1249330,
},
["Salute Massima"] = {
1249331,
1249398,
1249399,
1249400,
1249401,
1249402,
1249403,
1249404,
1249405,
1249406,
},
["{DNT} Teleport to Bronzebeards"] = {
1249335,
},
["[DNT] Kill Credit: Loa Open Arena Door"] = {
1249337,
},
["Essence Siphon"] = {
1249346,
},
["Focus Massimo"] = {
1249349,
1249350,
1249351,
1249352,
1249353,
},
["Probabilità di Critico"] = {
1249359,
1249407,
1249408,
1249409,
1249410,
1249568,
},
["Demone Richiamato"] = {
1249362,
1249366,
},
["Fatica d'Addestramento"] = {
1249363,
},
["Stay Awhile Push [DNT]"] = {
1249364,
},
["Finale di Argus"] = {
1249365,
1287397,
},
["Raccolta Replica del Tomo dei Vilsegreti"] = {
1249367,
},
["[DNT] Mor'duun Cosmetic Aura"] = {
1249368,
},
["Bruciatura Solare"] = {
1249369,
},
["Sale e Zolfo"] = {
1249370,
1327008,
},
["Mine Ragno"] = {
1249371,
1327024,
},
["Saluto all'Avanguardia"] = {
1249375,
},
["Maleficio dei Rovi"] = {
1249378,
1328400,
1328403,
1328405,
1328413,
1328436,
1328443,
1328444,
},
["Spine Agonizzanti"] = {
1249379,
1329613,
},
["Notturno"] = {
1249383,
1329626,
1329629,
1329637,
1329642,
1329643,
1329646,
1329657,
1329660,
},
["Rane Rigonfie"] = {
1249386,
1329184,
1329194,
1329195,
1329198,
1329201,
1329329,
},
["Falene Lunari"] = {
1249388,
1316399,
1332253,
1332257,
1332258,
},
["Potenziale della Notte"] = {
1249389,
1316428,
1316429,
1328480,
1328500,
},
["Benedizioni del Crociato"] = {
1249392,
},
["Trasporto Rosso Sangue"] = {
1249393,
},
["Scatola Rompicapo dell'Alfiere"] = {
1249394,
},
["[DNT] Skip Credit"] = {
1249397,
1278088,
},
["Probabilità di Schivata"] = {
1249417,
1249418,
1249419,
1249420,
1249421,
1249570,
},
["Pesce Oracolare"] = {
1249426,
},
["Arpa del Satiro"] = {
1249427,
},
["Foglia dell'Albero del Mondo"] = {
1249428,
},
["Famiglio della Megera"] = {
1249429,
},
["Germoglio del Gigante"] = {
1249431,
1332124,
},
["Passo Alleggerito"] = {
1249434,
1249435,
},
["Nova della Scheggia Stellare"] = {
1249454,
1251619,
1251627,
},
["Scheggia Stellare"] = {
1249455,
1249456,
1254379,
1254382,
1254385,
},
["Canto del Mare"] = {
1249457,
},
["Estasi da Fioranima"] = {
1249460,
},
["Create Translocator [DNT]"] = {
1249461,
},
["Accordo - Cartello Zo"] = {
1249462,
1249463,
1291477,
},
["Accordo - Cartello Ba"] = {
1249465,
1249466,
1291474,
},
["Accordo - Cartello Om"] = {
1249467,
1249468,
1291475,
},
["Stile Gioioso - Etereo"] = {
1249469,
},
["Messaggio Segreto degli Zo"] = {
1249470,
},
["Messaggio Segreto dei Ba"] = {
1249471,
},
["Messaggio Segreto degli Om"] = {
1249472,
},
["Trasmutante del Cartello"] = {
1249473,
},
["Carogna in Picchiata"] = {
1249477,
1249478,
1249479,
1249481,
1249638,
1249669,
1249781,
1256387,
1286491,
},
["[DNT] Polygon Area Trigger"] = {
1249483,
},
["Ricordo di Fuoco"] = {
1249484,
},
["Lungo il Cammino di Awe'ohna"] = {
1249499,
},
["{DNT} Teleport to Halls of Awakening"] = {
1249527,
},
["Ferri del Mestiere"] = {
1249528,
1251603,
},
["Tamburi di Battaglia"] = {
1249529,
1270850,
},
["{DNT} Teleport to Dawntower"] = {
1249533,
},
["{DNT} Teleport to Memorial"] = {
1249535,
},
["[DNT] Waves On"] = {
1249537,
1301745,
},
["Pergamena degli Elementi"] = {
1249538,
},
["Pergamena della Fluidità"] = {
1249541,
},
["Guardia Migliorata"] = {
1249547,
1249548,
1249549,
1249551,
1319337,
},
["Miglioramento Barriera"] = {
1249552,
1249553,
1249554,
1249555,
},
["Carica di Elusione"] = {
1249556,
1249557,
1249559,
},
["Cariche di Elusione"] = {
1249571,
},
["{DNT} Teleport to Ship"] = {
1249577,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Ping (Hufton)"] = {
1249581,
},
["[DNT] Spell Ping"] = {
1249589,
1249597,
1249600,
1249767,
1249768,
},
["Relic 07 - \"Sky's Hope\" - Abandon Quest [DNT]"] = {
1249596,
},
["[DNT] Cosmetic AreaTrigger"] = {
1249598,
},
["Prey Killed Cleanup [DNT]"] = {
1249605,
},
["Set: La Collezione Invernale del Nobile"] = {
1249608,
},
["Tocco del Lago Elrendar"] = {
1249610,
},
["Set: La Collezione Invernale del Marinaio"] = {
1249611,
},
["Set: La Collezione Invernale di Drustvar"] = {
1249614,
},
["Relic 07 - Awe'ohna's Flight Path Completed [DNT]"] = {
1249616,
},
["Sabbia Violenta"] = {
1249621,
},
["Set: Collezione Invernale Toccata dal Vuoto"] = {
1249622,
},
["{DNT} Teleport to Orweyna"] = {
1249624,
},
["Zenith"] = {
1249625,
},
["{DNT} Teleport to Weaver"] = {
1249628,
},
["{DNT} Teleport to Overlook"] = {
1249636,
},
["Batteria di Mana"] = {
1249639,
1257124,
},
["Fenditura del Nulla"] = {
1249645,
1282745,
},
["Evocazione: Cerul"] = {
1249647,
},
["Dono dei Reshii"] = {
1249651,
},
["Fendente del Nulla"] = {
1249652,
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
["Comunione con il Fuoco"] = {
1249668,
},
["[DNT] Test Sound Lightbloom Bolt Stereo"] = {
1249672,
},
["[DNT] Test Sound Lightbloom Bolt"] = {
1249673,
1249677,
1249683,
},
["[DNT] Ping Other Fence Posts"] = {
1249676,
},
["[DNT] Bright trigger"] = {
1249678,
},
["Veleno di Risacca"] = {
1249684,
},
["Ragnatela Conica"] = {
1249685,
1288955,
},
["[DNT] Free Animal"] = {
1249687,
},
["Filatela Tenero"] = {
1249688,
},
["[DNT] Fire Beam End"] = {
1249692,
},
["{DNT} Teleport to Edicts"] = {
1249693,
},
["12.0 Delves - TwilightsBlade02 - V01 - Summoner: Spawn Spel, Smalll (Hufton)"] = {
1249694,
},
["Ricezione Fibre"] = {
1249703,
},
["[DNT] Test Sound Lightbloom Channel Omni"] = {
1249704,
},
["[DNT] Dead Shredclaw"] = {
1249710,
},
["Eternus"] = {
1249715,
},
["[DNT] Test Sound Lightbloom Nova Heavy"] = {
1249717,
},
["[DNT] Test Sound Lightbloom Channel Beam"] = {
1249719,
},
["Relic 07 - Blessing Ceremony Witnessed - Kill Credit with Label to Player Only [DNT]"] = {
1249720,
},
["[DNT] Leash Beam"] = {
1249726,
1249729,
1250099,
1250101,
},
["Relic 07 - Sky's Hope Interact Controller [DNT]"] = {
1249727,
},
["[DNT] Test Sound Lightbloom State Large Stereo"] = {
1249732,
},
["[DNT] Test Sound Lightbloom State Large"] = {
1249733,
},
["Piume Infuse"] = {
1249741,
1267007,
1283587,
},
["Fiamme della Mezzanotte"] = {
1249748,
1250071,
},
["Attesa Energia"] = {
1249752,
},
["Sequenza Combo: Calcio del Sole Nascente"] = {
1249753,
},
["Sequenza Combo: Calcio Rotante della Gru"] = {
1249754,
},
["Sequenza Combo: Palmo della Tigre"] = {
1249756,
},
["Sequenza Combo: Calcio dell'Oscuramento"] = {
1249757,
},
["Sequenza Combo: Pugni della Furia"] = {
1249758,
},
["Sequenza Combo: Venti Taglienti"] = {
1249759,
},
["Personal Phase - Spawn Boss [DNT]"] = {
1249760,
1281522,
},
["Sequenza Combo: Tempesta, Terra e Fuoco"] = {
1249762,
},
["Sequenza Combo: Urto dello Zenith"] = {
1249763,
},
["Sequenza Combo: Fulmine di Giada Crepitante"] = {
1249764,
},
["Sequenza Combo: Pugno Rotante del Drago"] = {
1249765,
},
["Sequenza Combo: Assalto del Signore del Vento"] = {
1249766,
},
["[DNT] Marker: Villager No Interactions"] = {
1249773,
},
["[DNT] Icy Death"] = {
1249776,
},
["{DNT} Play Movie"] = {
1249777,
1249785,
1249913,
1255787,
1255788,
1268906,
1283049,
},
["{DNT} Teleport to Battle"] = {
1249780,
},
["Freccia Verdeggiante"] = {
1249782,
},
["[DNT] Test Sound Lightbloom State Medium"] = {
1249783,
},
["[DNT] Test Sound Lightbloom State Small"] = {
1249788,
},
["Sequenza Combo: Condotto Celestiale"] = {
1249790,
},
["Sequenza Combo: Tocco della Morte"] = {
1249791,
},
["12.0 Delves - TwilightsBlade02 - V01 - Spear Trap: Closed (Hufton)"] = {
1249794,
},
["Ragnatela Bombata"] = {
1249795,
1288947,
},
["Cielo Infranto"] = {
1249796,
1249797,
},
["{DNT} Teleport to Undermine"] = {
1249807,
},
["[DNT] Summon Own Spirit"] = {
1249808,
},
["Finire il Lavoro"] = {
1249809,
1249810,
},
["Brigata Bastoncino di Zucchero"] = {
1249811,
1330937,
},
["Rito della Caccia"] = {
1249812,
},
["Raduno Brigata"] = {
1249813,
1330988,
},
["Ingresso di Taz'rah"] = {
1249814,
1249835,
1249992,
},
["Schizzo Corrosivo"] = {
1249820,
},
["Consegna Regalo"] = {
1249821,
},
["Donatore del Vicinato"] = {
1249826,
},
["Elemental Arcane Shader - Visual - KM"] = {
1249827,
1249830,
},
["Spirale d'Ossidiana"] = {
1249832,
1249833,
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
["12.0 Delves - TwilightsBlade02 - V01 - Lever (Hufton)"] = {
1249848,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Blocking Volume (Hufton)"] = {
1249853,
},
["Valeera Test Add Rep"] = {
1249855,
},
["[DNT] Arcane Charge Pickup"] = {
1249856,
},
["Vackpack [DNT]"] = {
1249861,
},
["Benedizione dei Radicei"] = {
1249895,
},
["Benedizione dei Fungariani"] = {
1249896,
},
["[DNT] Apply Area Triggers"] = {
1249909,
},
["[DNT] Arcane Deposit Trigger"] = {
1249910,
1255529,
},
["[DNT] Void Deposit Trigger"] = {
1249911,
},
["[DNT] Arcane Dunk Charge"] = {
1249928,
},
["Scopa da Consegna"] = {
1249929,
},
["[DNT] Arcane Dunk Charge - Ping"] = {
1249935,
},
["[DNT] Void Dunk Charge - Ping"] = {
1249936,
},
["[DNT] Torch Visual"] = {
1249938,
},
["Relic 07 - Spoke with Tarati & Thornhat - Kill Credit with Label to Player Only [DNT]"] = {
1249939,
},
["Raccolta Vampirica"] = {
1249953,
1249956,
1250821,
1285815,
1285818,
1285821,
1285825,
1290656,
1302591,
1302596,
},
["Globo di Raccolta"] = {
1249969,
1302595,
},
["{DNT} Teleport to Taz'avesh"] = {
1249970,
},
["Raccolta Carica Arcana"] = {
1249971,
},
["Fuochi d'Artificio di Mezza Estate"] = {
1249972,
1250275,
1250300,
1250302,
1250304,
1250306,
1250308,
1252589,
1252591,
1252594,
1252596,
1252598,
1252600,
1252904,
1253968,
1254036,
1254143,
1254145,
1254147,
1254149,
1254151,
1254153,
1254155,
1254157,
1254160,
1254173,
1254177,
1254184,
1257333,
1258113,
1258188,
},
["[DNT] Midsummer Presence"] = {
1249973,
1250276,
1250301,
1250303,
1250305,
1250307,
1250309,
1252590,
1252592,
1252595,
1252597,
1252599,
1252601,
1252905,
1253969,
1254037,
1254144,
1254146,
1254148,
1254150,
1254152,
1254154,
1254156,
1254158,
1254161,
1254174,
1254178,
1254185,
1257336,
1258114,
1258189,
1258227,
1258228,
},
["Distribuzione Razioni"] = {
1249974,
},
["Rivitalizzazione Vampirica"] = {
1249975,
1302599,
},
["Teleport to Docks Start[DNT]"] = {
1249976,
1290057,
},
["[DNT] Area Denial Cosmetic"] = {
1249984,
},
["[DNT] Dunk Charge - Despawn Anomalies"] = {
1249987,
},
["{DNT} Teleport to K'aresh overlook"] = {
1249988,
},
["{DNT} Teleport to Eco-Dome Primus"] = {
1249994,
},
["Assalto Ombrale"] = {
1249996,
1259220,
},
["Aura Punti Remix"] = {
1250003,
},
["{DNT} Teleport to Oasis"] = {
1250005,
},
["Difficulty Debugger (DNT)"] = {
1250006,
1250038,
1250039,
},
["Guscio di Guardia"] = {
1250021,
},
["{DNT} Teleport to Shadow Point"] = {
1250025,
},
["Drink Wine [DNT]"] = {
1250028,
},
["Conto alla Rovescia Rianimazione"] = {
1250031,
},
["[DNT] Dummy Ping - Ogre"] = {
1250035,
},
["Assalto Ispirante"] = {
1250036,
},
["Pacchetto Medico"] = {
1250037,
},
["Combo Armonica"] = {
1250041,
},
["Tecnica dell'Eco"] = {
1250042,
},
["Broom Ride [DNT]"] = {
1250057,
},
["Cattura Fantasma"] = {
1250058,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [1]"] = {
1250066,
},
["Fantasmi ottenuti"] = {
1250072,
},
["[DNT] Remove 1 stack, add to tank"] = {
1250073,
},
["Prey Torment Clone Visuals [DNT]"] = {
1250076,
},
["[DNT] Boss 4 FX Stalker Cosmetics"] = {
1250080,
},
["(DNT) Teleport to Dalaran"] = {
1250082,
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
["[DNT] Skybox Test"] = {
1250097,
},
["Colpo di Lingua"] = {
1250100,
},
["[DNT] Rare FX"] = {
1250107,
},
["[DNT] Decor Tutorial Choice"] = {
1250108,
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
["[DNT] Decor Player Choice"] = {
1250119,
},
["[DNT] Choose Decor Tutorials"] = {
1250122,
},
["[DNT] Choose Skip Tutorials"] = {
1250123,
},
["[DNT] Open Decor Player Choice"] = {
1250125,
},
["[DNT] Missile From Dead Animal"] = {
1250139,
1250140,
1253554,
},
["Avvelenamento Secondario"] = {
1250141,
1250216,
},
["Fumi della Fiala Cremisi"] = {
1250162,
1250166,
1250741,
1250822,
1289679,
1289684,
1289726,
},
["11.2 K'aresh - Devourer Attack - 3 - Boss - Harvester - COSMETIC [DNT]"] = {
1250165,
},
["[DNT]Energize Binder"] = {
1250174,
},
["[DNT]Energize Binder start"] = {
1250176,
},
["[DNT]Energize Binder Whole"] = {
1250177,
},
["Agilità Alleggerita"] = {
1250187,
},
["Ira Ancestrale"] = {
1250190,
},
["Wine Tray [DNT]"] = {
1250192,
},
["Generazione Patarospi"] = {
1250199,
1250200,
},
["[dnt] 12.0 - Silvermoon - Jet Says A - Sig Roth B"] = {
1250202,
},
["[dnt] 12.0 - Silvermoon - Roth Says B - Sig Jet C"] = {
1250205,
},
["Uccisione Bolle"] = {
1250210,
},
["Posizionamento Trappole"] = {
1250211,
},
["Sit + Hold Wine [DNT]"] = {
1250217,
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
["Nodo Trasporto: Esplorazione Fasica"] = {
1250235,
1255779,
},
["Vilruna della Protezione"] = {
1250244,
1250251,
1250258,
},
["Uscita Esplorazione Fasica"] = {
1250247,
1250255,
1257664,
1257665,
},
["Anomalia del Vuoto"] = {
1250259,
1250523,
1251914,
1251916,
1253962,
},
["Carico Resiliente"] = {
1250270,
},
["Maestria degli Imp"] = {
1250280,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Send Event (Hufton)"] = {
1250281,
},
["[dnt] 12.0 - Silvermoon - Jet Says C - Sig Roth D"] = {
1250283,
},
["[dnt] 12.0 - Silvermoon - Roth Says D - Sig Jet E"] = {
1250284,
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
["Coffee Tray [DNT]"] = {
1250292,
},
["Occultista"] = {
1250293,
},
["Hold Coffee [DNT]"] = {
1250294,
},
["Evocazione: Interfaccia Incantesimo Piume di Tempesta"] = {
1250311,
1290940,
},
["Evocazione: Piume di Tempesta, Azzeramento"] = {
1250312,
1290942,
},
["Bocciolo Fantasma"] = {
1250314,
},
["Condizionamento Gelido"] = {
1250315,
},
["Bocciolo Fantasma Rigoglioso"] = {
1250317,
},
["Determinazione dell'Avvelenatore"] = {
1250318,
1250319,
},
["Ricompensa per il Regicidio"] = {
1250325,
1250331,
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
["Deposito Desolato"] = {
1250351,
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
["Deposito Desolato Ricco"] = {
1250356,
},
["Avulsione"] = {
1250358,
},
["Assalti Astuti"] = {
1250359,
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
["Ritmo Elementale"] = {
1250364,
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
["Vilintelletto"] = {
1250372,
},
["Strisciabosco Marrone Chiaro"] = {
1250373,
},
["Cucciolo di Akil"] = {
1250374,
},
["Rituali Calcolati"] = {
1250375,
},
["Aura Ritorno a Casa Piuma di Tempesta"] = {
1250376,
1290943,
},
["Aura Rimozione Ritorno a Casa Piuma di Tempesta"] = {
1250377,
1290944,
},
["Illusione Spettrale"] = {
1250378,
1250385,
},
["Implosione Migliorata"] = {
1250384,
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
["Ranged Sheath [DNT]"] = {
1250397,
1252713,
},
["Generic - Freeze Animation (Combat Wound)"] = {
1250398,
},
["Assassino Rivelato"] = {
1250399,
},
["Hold Sword [DNT]"] = {
1250400,
1254383,
},
["Light [DNT]"] = {
1250401,
},
["Pieno di Anguille Elettriche"] = {
1250406,
},
["Show Off Fire [DNT]"] = {
1250407,
},
["Show Off Arcane [DNT]"] = {
1250408,
},
["[DNT] A"] = {
1250413,
},
["[DNT] B"] = {
1250414,
},
["[DNT] 12.1.7 GM3 - System - Scribe"] = {
1250429,
1250430,
1250431,
},
["11.2 Scorribande - Ethereals01 - V03 - Energy Pipe: Spawn Spell (Hufton)"] = {
1250435,
},
["[DNT] Tutorial Guardian Accepted"] = {
1250436,
},
["[DNT] Trigger Convo for Steward Farewell"] = {
1250437,
},
["[DNT] Random Aura Picker"] = {
1250463,
},
["Cavalcatura di Fase"] = {
1250469,
},
["[DNT] Tocho Guardian"] = {
1250470,
},
["[DNT] Tocho Guardian Aura"] = {
1250471,
},
["[DNT] Lyssabel Guardian"] = {
1250472,
},
["[DNT] Lyssabel Guardian Aura"] = {
1250473,
},
["[DNT] Steward Met"] = {
1250475,
},
["[DNT]Removing Disqualified Auras Cheat"] = {
1250479,
},
["Ur'zul Vincolato alla Bile"] = {
1250481,
},
["Ur'zul Spettrale"] = {
1250482,
},
["Cavalcatura dell'Esplorazione Fasica"] = {
1250484,
1250635,
},
["Bestia di Alto Valore"] = {
1250486,
},
["Individua Bestie di Alto Valore"] = {
1250491,
},
["Sussurri Tormentanti"] = {
1250492,
},
["[DNT] Release Eel Missile"] = {
1250496,
},
["[DNT] Summon Cosmetic Eel"] = {
1250497,
},
["[DNT] House Denied from Lyssabel - 01"] = {
1250498,
},
["[DNT] House Denied from Lyssabel - 02"] = {
1250500,
},
["[DNT] House Denied from Lyssabel - 03"] = {
1250501,
},
["Ondata di Calore Alardente"] = {
1250508,
},
["Solcafase Domestico"] = {
1250517,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Guardian"] = {
1250522,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Guardian"] = {
1250525,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Guardian"] = {
1250526,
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
["Rare 04 - Solo - The Grudge Pit - Fungarian - Cosmetic Channel [DNT]"] = {
1250556,
},
["Mandato dell'Esecuzione del Vuoto"] = {
1250557,
},
["Gancio Storto di Ganks"] = {
1250561,
1254193,
1254328,
1255298,
1255379,
},
["Parole Ispiratrici"] = {
1250562,
},
["Stendardo di Guerra di Kroluk"] = {
1250563,
1255816,
},
["Ultimo Ruggito di Xathuux"] = {
1250564,
1254180,
},
["Tocco Angelico"] = {
1250565,
},
["Rabbia di Nalorakk"] = {
1250567,
1258222,
1258223,
},
["Breccia nel Nucleo"] = {
1250568,
1257692,
},
["Elmetto Indossato"] = {
1250569,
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
1259352,
},
["Replicatore di Gelatine"] = {
1250584,
},
["Pronto alla Reazione"] = {
1250586,
},
["Fiamma Vincolante"] = {
1250587,
1283373,
},
["Bacino di Permagelo"] = {
1250588,
1260321,
},
["Piaga Brulicante"] = {
1250589,
1264146,
1264156,
},
["Medicina Micolica"] = {
1250591,
1264293,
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
1263445,
},
["Cuore del Vento"] = {
1250599,
},
["Occhio del Vuoto Sommerso"] = {
1250601,
1255476,
},
["Ricettacolo d'Anime"] = {
1250602,
1265513,
},
["Virgulto dell'Auroradice"] = {
1250604,
},
["[DNT] Console FX"] = {
1250605,
1250606,
},
["Deviazione Alimentazione..."] = {
1250607,
1250609,
1250610,
1260303,
},
["Throw Gold Fabric [DNT]"] = {
1250608,
},
["Alimentazione Console"] = {
1250611,
},
["Throw Purple Fabric [DNT]"] = {
1250612,
},
["Forza Anomala"] = {
1250614,
},
["[DNT] Repair spot triggers"] = {
1250629,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Close"] = {
1250631,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 01 - Close"] = {
1250632,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Close"] = {
1250633,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Close"] = {
1250634,
},
["[DNT] Show Energy"] = {
1250642,
1250644,
},
["Ping Repeat Path (DNT)"] = {
1250649,
},
["[DNT] Endeavor Task Personal Highlight"] = {
1250651,
},
["[DNT]Disable Periodic Affix"] = {
1250652,
},
["[DNT] Remove Endeavor Task Personal Highlight"] = {
1250653,
},
["Fame Brulicante"] = {
1250654,
},
["[DNT] Spawn N 1 Loop"] = {
1250656,
},
["[DNT] Channel Up Arcane Energy - Both Hands - No Anim"] = {
1250657,
},
["[DNT] Cosmetic Personal Responsibility Target and Target Rim"] = {
1250659,
1252227,
},
["[DNT] Spawn N2 Loop"] = {
1250660,
},
["[DNT] Spawn N 3 Loop"] = {
1250661,
},
["Stretta Frenetica"] = {
1250663,
},
["[DNT] N loop 1 pre"] = {
1250664,
},
["[DNT] Arcane Shield"] = {
1250667,
1297689,
},
["[DNT] N loop 2 pre"] = {
1250669,
},
["[DNT] N loop 3 pre"] = {
1250670,
},
["Setaccio dell'Arcanomatrice"] = {
1250671,
},
["[DNT] Channel Up Arcane Energy - Left Hand - No Anim"] = {
1250673,
},
["[DNT] Channel Up Arcane Energy - Right Hand - No Anim"] = {
1250674,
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
["Bottino del Collezionista"] = {
1250683,
},
["Supplica Radiosa"] = {
1250684,
},
["Emissario Avido"] = {
1250685,
},
["Oscurità Serpeggiante"] = {
1250686,
},
["Ambizione di Eternus"] = {
1250687,
1250688,
},
["[DNT] Housing - Tutorials - TEMP Choice Unblocker"] = {
1250690,
},
["[dnt] Void Visions Projection"] = {
1250697,
},
["[DNT] Housing - Tutorials - 02 - Tidying Started"] = {
1250698,
},
["[DNT] Housing - Tutorials - 02 - Tidying Midpoint"] = {
1250699,
},
["[DNT] Housing - Tutorials - 02 - Tidying Complete"] = {
1250700,
},
["[DNT] Housing - Tutorials - 03 - Decorating Started"] = {
1250703,
},
["[DNT] Housing - Tutorials - 03 - Decorating Midpoint"] = {
1250704,
},
["[DNT] Housing - Tutorials - 03 - Decorating Complete"] = {
1250705,
},
["Rituale Arcano"] = {
1250706,
1279710,
},
["Convergenza Necrotica"] = {
1250708,
1250713,
1251139,
1251144,
1251611,
1256324,
1263735,
1277556,
},
["Arcavino Riserva di Dama Marilin"] = {
1250711,
1257810,
1257884,
},
["Riparazione Recinzione"] = {
1250714,
},
["Kill Credit: Hieron Approached (DNT)"] = {
1250716,
},
["Sotto Controllo... Per Ora"] = {
1250720,
},
["Spuntino Perpetuo"] = {
1250721,
},
["Raffica di Dardi di Fuoco"] = {
1250722,
},
["Spuntino"] = {
1250723,
},
["[DNT] Summon Hunter"] = {
1250730,
},
["Innesto di Luce"] = {
1250731,
},
["Lanterna Spenta"] = {
1250734,
},
["Angoscia Mentale"] = {
1250735,
1250737,
},
["Lanterna Accesa"] = {
1250736,
},
["Draco dei Thorignir"] = {
1250740,
},
["FX - Helpers - Dawnwell - 01 - Pool - Aura - EZ"] = {
1250743,
},
["Aura dell'Acutezza"] = {
1250745,
1250746,
},
["Evocazione: Piuma di Tempesta, Annullamento (SÉ)"] = {
1250749,
1290953,
},
["Abbraccio della Notte"] = {
1250761,
},
["Antidolorifico"] = {
1250763,
1250823,
},
["Rare 08 - Solo - Blooming Lattice - Fish, Deep Sea - Speed Increase +Custom Spell 01 Animation [DNT]"] = {
1250771,
},
["Gamescom 2025 [DNT]"] = {
1250774,
},
["Crepuscolo Devastante"] = {
1250803,
1253024,
1253032,
1253911,
1262847,
1262912,
1262974,
1262989,
1263093,
1268992,
1271399,
1271739,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy"] = {
1250804,
},
["Autonomia Falsata"] = {
1250806,
},
["Decisione Esecutiva"] = {
1250807,
},
["Veleno Assetato d'Anima"] = {
1250808,
1250826,
1251862,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy - Caster"] = {
1250809,
},
["Potere Rivelato"] = {
1250817,
},
["Forza della Risolutezza"] = {
1250820,
},
["Fendente Perfido"] = {
1250824,
},
["Decimus Rivelato"] = {
1250827,
},
["Esposizione al Vuoto"] = {
1250828,
1250832,
1273001,
},
["Lancio Patagirino"] = {
1250829,
1250831,
},
["[DNT] Cosmetic - Obliterum Forge - Despawn Enemy"] = {
1250830,
},
["Illuminazione Oscura"] = {
1250835,
},
["Throw Sequins[DNT]"] = {
1250841,
},
["Throw Shears [DNT]"] = {
1250852,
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
["Cicatrice di Kathra'natir"] = {
1250892,
1250896,
1251118,
1279081,
1279084,
1322550,
},
["Lancio Volantino"] = {
1250893,
1250895,
},
["Comandante Determinato"] = {
1250897,
1281559,
},
["Ricordo di Ysera"] = {
1250906,
1250913,
},
["Essenza di Drachilingua Fuoritempo"] = {
1250908,
},
["[PH] Void Ritual"] = {
1250909,
},
["Chiaroveggente"] = {
1250914,
},
["Drachilingua Fuoritempo"] = {
1250915,
},
["Protezione della Foresta"] = {
1250923,
},
["Colpo di Rete"] = {
1250929,
},
["[DNT] Time Poof"] = {
1250930,
},
["12.0 - DawnWell - FX - Chicken - Aura - City Glow - EZ"] = {
1250933,
},
["[DNT] Remix - Legion - Intro - Q03 - Beckon - Talk to Momentus"] = {
1250960,
},
["Guardian: Valeera (DNT)"] = {
1250962,
},
["Frenesia di Bronzo"] = {
1250963,
},
["Valeera"] = {
1250964,
},
["[DNT] Mote of Bronze"] = {
1250965,
},
["[DNT] Player Got Orb"] = {
1250970,
},
["Catene della Guerra"] = {
1250983,
},
["Sequenza Combo: Calcio dei Venti Impetuosi"] = {
1250987,
},
["Radiazione Oscura"] = {
1250991,
1285211,
1285504,
},
["Phase Aura [DNT]"] = {
1250995,
},
["Tavolo di Guerra di Lunargenta"] = {
1251016,
},
["Emersione della Fenditura"] = {
1251021,
1258610,
1258611,
1258622,
},
["Straziamente"] = {
1251029,
},
["Invocazione Dolorsa"] = {
1251030,
},
["Raccolta Catena di Vilacciaio Verticale"] = {
1251031,
},
["[DNT] Drain Chosen"] = {
1251036,
},
["[DNT] Ping Potadpoles"] = {
1251037,
},
["[DNT] Drain Beam"] = {
1251038,
},
["12.0 - Darkwell - FX - Chicken - Pool - Aura - EZ"] = {
1251044,
},
["Giudizio del Vendicatore"] = {
1251045,
1251046,
1251049,
1251408,
1251427,
},
["Raccolta Forchetta Proibita"] = {
1251048,
1262486,
},
["Primo Errore"] = {
1251050,
1251051,
1251119,
},
["[DNT] Void Barricade Visual"] = {
1251052,
1254426,
},
["[DNT] Void Focus Cosmetic"] = {
1251057,
},
["[DNT] Val'Sharah Nightmare Fog"] = {
1251060,
},
["Discipline Gemelle"] = {
1251077,
},
["Lame Macchiate di Sangue"] = {
1251079,
1251081,
1251122,
},
["Maestria dei Segugi Infernali"] = {
1251090,
1251704,
},
["Assalti Emorragici"] = {
1251091,
1251683,
},
["[DNT] Witness"] = {
1251094,
},
["Lynx Visual [DNT]"] = {
1251095,
},
["Manto della Lince"] = {
1251096,
},
["Attacco dalle Ombre"] = {
1251101,
1251102,
1251121,
},
["Cancel {DNT}"] = {
1251117,
},
["[DNT] Ping Brightwing"] = {
1251124,
},
["Veleno e Purezza"] = {
1251132,
},
["Estrazione Artigianale"] = {
1251134,
1251135,
1251136,
1251137,
},
["[DNT] Antenorian Portal Cosmetic"] = {
1251142,
},
["Gloria Concessa"] = {
1251143,
},
["Essenza Corrosiva"] = {
1251145,
1289258,
1289260,
1289265,
},
["Raccolta Artigianale"] = {
1251147,
1251148,
1251150,
1251151,
},
["Disincantamento Artigianale"] = {
1251152,
1257759,
},
["[DNT] Artisan Node"] = {
1251153,
1251154,
1251155,
},
["Scuoiatura Artigianale"] = {
1251156,
1251157,
1251158,
1251159,
1257758,
},
["[DNT] Event Bonus - Random Reward"] = {
1251171,
},
["Stridio Spaventoso"] = {
1251172,
1270857,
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
["Matrice delle Linee di Faglia"] = {
1251183,
1251558,
1251579,
1251626,
1251804,
1251832,
1255817,
1265841,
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
["Pioggia dell'Abbondanza"] = {
1251194,
1251195,
1251197,
1251254,
1251256,
1270312,
1270327,
1270328,
1270329,
1270335,
1270336,
1270342,
},
["[DNT] Ribbons"] = {
1251196,
},
["Emersione dal Vuoto"] = {
1251199,
},
["Spettri Strappati"] = {
1251201,
1251204,
},
["[DNT] Dummy Ping - Summoner"] = {
1251210,
},
["[DNT] Dummy Ping - Wranglers"] = {
1251212,
},
["[DNT] Stay A while - AAL Begin"] = {
1251239,
},
["[DNT] Torentia Flight Transform"] = {
1251241,
1251242,
},
["Aquila delle Cime di Alto Monte"] = {
1251255,
},
["Manafiera Fagliagelo"] = {
1251257,
},
["Sblocco Forziere Abbondante"] = {
1251258,
},
["Aggiunta Modificatore Chiave del Potere: Potenziamento Tirannico"] = {
1251259,
},
["Conversazione Ondata 1"] = {
1251261,
},
["Conversazione Ondata 2"] = {
1251262,
},
["Conversazione Ondata 3"] = {
1251263,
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
["[DNT] Kill Credit Prep Defense"] = {
1251280,
1276150,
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
["[DNT] Explode + Dissolve"] = {
1251301,
},
["Pronto per l'Aspirazione"] = {
1251303,
},
["Conversazione Avvio Scenario"] = {
1251304,
},
["Destriero d'Ossa del Trionfo"] = {
1251305,
},
["Destriero d'Ossa della Carneficina"] = {
1251307,
},
["[DNT] Abundance Tutorial - Q02 - Abandon Spell"] = {
1251308,
1251722,
},
["Destriero d'Ossa della Piaga"] = {
1251309,
},
["[DNT] RESET - Auras"] = {
1251310,
},
["Destriero d'Ossa dell'Oblio"] = {
1251311,
},
["Riscattato dal Vuoto"] = {
1251317,
1255751,
1255752,
1255753,
1265478,
},
["Difesa Organizzata"] = {
1251328,
1332067,
1332068,
},
["[dnt] tracking buff for Heals on Hand"] = {
1251330,
},
["Teletrasporto del Vuoto"] = {
1251332,
1255858,
1293823,
1300994,
},
["Bendaggio Elfico"] = {
1251336,
},
["Raggio del Pozzo Tetro"] = {
1251337,
},
["ABBONDANZA GLORIOSA"] = {
1251339,
},
["Esemplari di Difesa"] = {
1251344,
},
["Resina del Morbo"] = {
1251345,
},
["[DNT] Kill Cred: Stage 1"] = {
1251349,
},
["Cuscino della Regina Fatata"] = {
1251352,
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
["Tempesta Crescente"] = {
1251356,
1251357,
1251366,
1251367,
1254864,
1254867,
1254869,
1254870,
1264790,
1264791,
1264796,
1285602,
1285604,
1285622,
1285665,
1285988,
1286658,
},
["Avanzata dell'Ombra"] = {
1251358,
1251361,
1253312,
1253691,
1262776,
},
["Agonia Infinita"] = {
1251359,
1251360,
},
["Cure a Portata di Mano"] = {
1251363,
},
["Particolarmente Veloce"] = {
1251371,
},
["Palla di Fuoco Rovente"] = {
1251372,
},
["Sovraccarico di Adrenalina"] = {
1251373,
},
["Stimolante Persistente"] = {
1251377,
1332066,
},
["Anomalia Spaziale"] = {
1251379,
},
["Allinearune"] = {
1251382,
},
["Chowdown Seats Empty [DNT]"] = {
1251383,
},
["Prisma della Salvaguardia"] = {
1251386,
1266508,
},
["Raggio del Pozzo Solare"] = {
1251387,
},
["Matrice della Salvaguardia"] = {
1251388,
1251389,
1294321,
},
["Tempesta dal Cielo"] = {
1251391,
1264788,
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
["[DNT] Mechagon Haze"] = {
1251401,
},
["Calibrazione delle Difese"] = {
1251410,
},
["Attivazione Posizioni di Difesa"] = {
1251411,
},
["<DNT> Bear Mount"] = {
1251421,
},
["Armi nella Rastrelliera"] = {
1251423,
1295929,
},
["<DNT> Instakill"] = {
1251430,
},
["Fiore Bruciante"] = {
1251432,
},
["Solpiuma Amani"] = {
1251433,
},
["Fotoprotezione"] = {
1251435,
},
["Agente Anestetizzante"] = {
1251441,
1332065,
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
["Catalizzatore Insanguinato"] = {
1251465,
1332061,
},
["Debolezza nel Dolore"] = {
1251466,
1332062,
1332063,
},
["Talento Magico"] = {
1251467,
1332059,
1332060,
},
["Vehicle Invis [DNT]"] = {
1251480,
},
["Frantumazione del Berserker"] = {
1251481,
1251502,
},
["Carrying Body - Blood Elf [DNT]"] = {
1251482,
},
["[DNT] Abundance - Collection Bar"] = {
1251494,
},
["Portale di Traslocazione d'Emergenza"] = {
1251499,
1251909,
1254408,
1254409,
},
["Magic Hands [DNT]"] = {
1251501,
},
["Nucleo di Buferion di Selune"] = {
1251503,
},
["Energia del Sole"] = {
1251504,
},
["[DNT] Tender Ping"] = {
1251505,
},
["[DNT] Spotlight Cosmetic"] = {
1251529,
1251561,
1251668,
1251702,
1253973,
1273000,
},
["Morso Malvagio"] = {
1251537,
},
["Evocazione: Pilone della Folgore Etereo"] = {
1251540,
},
["Eco del Coraggio Supremo"] = {
1251542,
},
["[DNT] Tutorial Q02 - Area Trigger"] = {
1251546,
1251548,
},
["[DNT] Dundun Spawn Jump"] = {
1251547,
},
["Aculei Velenosi"] = {
1251556,
1251559,
},
["Valeera Sanguinar"] = {
1251557,
},
["[DNT] Dundun's Abundance"] = {
1251560,
1251580,
},
["Evocazione: Occhio Nero"] = {
1251564,
},
["Abbondanza di Dundun"] = {
1251566,
},
["Presa del Berserker"] = {
1251571,
1251572,
1251573,
1251578,
},
["[DNT] Voidwalker Tank Energy Controller"] = {
1251577,
},
["[DNT] Tutorial - RESET POINTS"] = {
1251581,
1251582,
},
["Marcia dell'Infinito"] = {
1251583,
1253271,
1253793,
1260980,
1260981,
1264962,
1270429,
1270514,
1270546,
1282091,
1282094,
1282187,
1282240,
1283975,
1283976,
1284007,
},
["Segnale Salute Bassa"] = {
1251584,
1264116,
},
["[DNT] Abundance Tutorial - Q02 - Quest Complete"] = {
1251587,
},
["Pece di Zannardente"] = {
1251592,
1251595,
1251610,
1251614,
},
["Naloki"] = {
1251593,
},
["Illuminazione Arcana"] = {
1251594,
1284782,
},
["Incontri Infiniti con Moratari"] = {
1251596,
1251602,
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
["[DNT] Random Conversation - Enter"] = {
1251607,
},
["[DNT] Random Conversation - Midway"] = {
1251608,
},
["[DNT] Random Conversation - Exit"] = {
1251609,
},
["Illuminazione Radiosa"] = {
1251613,
},
["Mal di Testa"] = {
1251620,
1251622,
1251623,
},
["[DNT] Abundant Tether"] = {
1251625,
1251710,
1251711,
1251712,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Breakable [DNT]"] = {
1251628,
},
["Invocatore del Vento Amani"] = {
1251630,
},
["Set: Collezione da Abitante della Foresta"] = {
1251631,
},
["Pirosfera Fuoritempo"] = {
1251632,
},
["Set: Collezione da Abitante di Mare"] = {
1251633,
},
["[DNT] Active Conduit"] = {
1251634,
1265868,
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
["Ping Wyrm [DNT]"] = {
1251646,
},
["Aspirazione Seta"] = {
1251647,
},
["Cristallo della Mezzanotte"] = {
1251650,
1251651,
1251652,
},
["Cristallo del Vespro"] = {
1251653,
1251654,
1251655,
},
["Raccolta Candeliere a Sospensione con Corna"] = {
1251656,
},
["Vincolamento Echi"] = {
1251659,
1251676,
},
["[DNT] Task Highlight Visibility"] = {
1251660,
1282572,
},
["[dnt] Prey Feature - Linear Quest - Q05 - Cleanup Buffs"] = {
1251661,
},
["Relic 05 - Spoke with Commanders - [DNT]"] = {
1251663,
},
["[DNT] Abundance Instructions"] = {
1251664,
},
["[DNT] Bonus Event - Active Aura"] = {
1251677,
},
["Visione di Russula"] = {
1251679,
},
["Glugot delle Alture"] = {
1251680,
},
["[dnt] Hold Crystal"] = {
1251681,
},
["Assalto Nullo"] = {
1251682,
},
["Tacchino Bizzaro"] = {
1251685,
},
["Ombra Svincolata"] = {
1251686,
1251701,
},
["[DNT] - Fire"] = {
1251687,
},
["Tacchino Guerriero Melanzana"] = {
1251689,
},
["Tacchino Pregiato"] = {
1251690,
},
["[DNT] Boss 4 Ready Cosmetics"] = {
1251695,
},
["Trapassanuvole"] = {
1251696,
},
["Planabosco Calagelo"] = {
1251697,
},
["Nausea da Evocazione"] = {
1251709,
},
["Rabbia Imbottigliata"] = {
1251715,
1332058,
},
["All'Unisono"] = {
1251717,
1251779,
},
["Due Contro Tutti"] = {
1251718,
},
["[DNT] Fix Fence"] = {
1251719,
},
["[dnt] Hand Crystal"] = {
1251720,
},
["Dragone di Mana Viola"] = {
1251746,
},
["Patassalto"] = {
1251761,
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
["Carica di Riflusso"] = {
1251767,
1251772,
1251785,
1257836,
1264681,
1282915,
},
["Dragone di Mana Blu"] = {
1251770,
},
["Dragone di Mana Iracondo"] = {
1251771,
},
["Inseguimento Finale"] = {
1251773,
1251775,
1251797,
1251811,
1256336,
1261361,
},
["Cumulo di Bronzo"] = {
1251776,
},
["Dragone di Mana del Vuoto"] = {
1251782,
},
["Presentazione Cristallo"] = {
1251786,
},
["Dissoluzione Spettrale"] = {
1251787,
},
["Frattura Cosmica"] = {
1251789,
1251807,
},
["[dnt] Astalor Absorbs Blood Crystal"] = {
1251796,
},
["Terra Logorante"] = {
1251799,
},
["Trotterellino"] = {
1251806,
},
["[DNT] Create Purple Hawkstrider"] = {
1251816,
},
["Guidone della Compagnia della Luce"] = {
1251817,
1262496,
},
["Cuore della Fame Antica"] = {
1251822,
1262753,
},
["Spinta Aerea di Akil'zon"] = {
1251827,
},
["Putridanima"] = {
1251828,
1251833,
},
["Giudizio dei Giusti"] = {
1251840,
},
["[DNT] Create Amber Treeflitter"] = {
1251851,
},
["[DNT] Create Blue Mana Wyrm"] = {
1251852,
},
["Manifestazione dell'Oscurità"] = {
1251853,
},
["[DNT] Create Purple Mana Wyrm"] = {
1251854,
},
["[DNT] Create Holy Red Mana Wyrm"] = {
1251856,
},
["[DNT] Create Green Dragonhawk"] = {
1251858,
},
["[DNT] Create Black Snaplizard"] = {
1251860,
},
["[DNT] Create Pangolil"] = {
1251861,
},
["[DNT] Create Striped Light Ferret"] = {
1251865,
},
["[DNT] Create Dark Swamp Frog"] = {
1251866,
},
["[DNT] Create Brown Amani Eagle"] = {
1251867,
},
["[DNT] Create Tan Potadpole"] = {
1251868,
},
["[DNT] Create Blue Baby Sporebat"] = {
1251869,
},
["[DNT] Create Tan Grovecrawler"] = {
1251870,
},
["[DNT] Create Caterpillar Pet"] = {
1251872,
},
["[DNT] Create Green Swamp Leech"] = {
1251873,
},
["[DNT] Create Void Mana Wyrm"] = {
1251874,
},
["[DNT] Create Blue Tick"] = {
1251875,
},
["Dono del Guardiano Antico"] = {
1251876,
1251877,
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
["[DNT] Ping Blight Bunny"] = {
1251910,
},
["[DNT] No Chronostabilizing"] = {
1251911,
},
["[DNT] Stabilizer Beam"] = {
1251913,
},
["Terrori del Vespro"] = {
1251917,
1251918,
1251921,
1251941,
1251949,
1281634,
1281637,
1282723,
1282724,
},
["Forgialuce"] = {
1251920,
},
["Smerrrgl"] = {
1251934,
},
["Radice delle Profondità"] = {
1251939,
},
["Ciclone d'Ascia"] = {
1251953,
1251982,
},
["Matrice Protettiva della Pietra del Vuoto"] = {
1251983,
1252022,
},
["[DNT] Grapple Point"] = {
1251985,
},
["[DNT] Valeera Bark - Charge"] = {
1251988,
},
["Esame del Girasole..."] = {
1251999,
},
["[DNT] Dummy Sound Aura"] = {
1252001,
},
["Imp Antichi"] = {
1252002,
},
["Imp Antico"] = {
1252008,
},
["[DNT] Arcane Craft"] = {
1252016,
},
["Sedia Sussurrante"] = {
1252019,
1252021,
1264957,
},
["Brewgarden - Horde [DNT]"] = {
1252020,
},
["[DNT] Void Breach"] = {
1252025,
1277019,
},
["[DNT] Cosmetic - Aln Dust Sparkles"] = {
1252028,
},
["Infestato?"] = {
1252029,
1266270,
},
["[DNT] Potatoad Jump Charge"] = {
1252033,
1252581,
},
["Generic - SpellVisual: EmoteWork w/ Pickaxe, Inherit Alpha, Diffusion, and Materials (Hufton)"] = {
1252045,
},
["[DNT] Test Level Up Houses"] = {
1252051,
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
["Cosmetic Portal"] = {
1252060,
},
["Ritorno Entropico"] = {
1252062,
},
["Generic: Hammering w/ Hammer, Inherit Alpha (Hufton)"] = {
1252063,
},
["Set: Stoffa del Guerrafondaio Astrale"] = {
1252066,
},
["Strillo Esplosivo"] = {
1252067,
1277773,
1277774,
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
["Splendore dell'Abbondanza"] = {
1252080,
},
["[DNT] Material Node - Health Aura"] = {
1252082,
1252084,
1252118,
1252133,
1252139,
1252140,
1258190,
1273008,
},
["Districamento Circuiti"] = {
1252086,
},
["Chiusura Tomo"] = {
1252088,
},
["Set: Tenuta Feroce Inzuppata dalla Marea"] = {
1252090,
},
["Aggancio al Bersaglio"] = {
1252094,
},
["Maledizione del Terrore"] = {
1252095,
1260197,
},
["Tuono Violento"] = {
1252096,
},
["Taglio Viticci"] = {
1252109,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Marchio della Consumazione"] = {
1252114,
1252115,
},
["[DNT] Exit Taxi"] = {
1252120,
1252123,
},
["Tabellone d'Allenamento dell'Elettricista di Cavafonda"] = {
1252121,
},
["Nascondiglio Nascosto"] = {
1252124,
},
["Rivincolo"] = {
1252125,
},
["Find Crystals Ping (DNT)"] = {
1252142,
},
["Caccia al Cristallo"] = {
1252145,
},
["[DNT] Throw Head"] = {
1252146,
1258977,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Implosione della Zona del Nulla"] = {
1252157,
1285954,
},
["[DNT] Waygate Make Active"] = {
1252161,
},
["[DNT] Patram's Elite Guard"] = {
1252181,
},
["Evocazione: Manutentore di Buferion"] = {
1252184,
},
["Ramazza"] = {
1252187,
},
["Prescelto di Odyn"] = {
1252193,
},
["Ordini Empirei"] = {
1252198,
},
["[DNT]Generic Full Energy (120 sec)"] = {
1252201,
},
["Dono delle Benedizioni Azerothiane"] = {
1252202,
},
["Evocazione: Connivente della Singolarità"] = {
1252203,
},
["Velo della Sanguisuga"] = {
1252204,
1252211,
1252213,
1252218,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Tripped (Hufton)"] = {
1252209,
},
["Sopraffatto dall'Angoscia"] = {
1252210,
1254860,
1274306,
},
["12.0 Delves - TwilghtsBlade02 - V01 - Lever: Spawn Spell (Hufton)"] = {
1252212,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [5]"] = {
1252225,
},
["Cliccatore Magico per Mascotte"] = {
1252228,
},
["Entrance [DNT]"] = {
1252379,
1293663,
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
["Colpo della Sottomissione"] = {
1252390,
},
["Spirito di K'aresh"] = {
1252394,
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
["Dardo Detonante"] = {
1252409,
},
["Scarica del Baluardo del Nulla"] = {
1252414,
1252417,
1252425,
1252429,
},
["Nova del Prodigio"] = {
1252416,
},
["Indicatore Tomba"] = {
1252420,
1263823,
1263831,
1263834,
1263837,
1263841,
1263865,
1306419,
1306423,
},
["Schianto di Fulmini (Scatenato)"] = {
1252431,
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
["Flagello Turbinante"] = {
1252450,
1252621,
1252622,
1252628,
1282676,
1282677,
1282678,
1282679,
},
["Veicolo Filatore"] = {
1252452,
},
["Teleport - Stormwind [DNT]"] = {
1252453,
},
["Teleport - Orgrimmar [DNT]"] = {
1252454,
},
["[DNT] Intro - Class - Choose Witch"] = {
1252462,
},
["[DNT] Intro - Class - Choose Monster Hunter"] = {
1252471,
},
["[DNT] Intro - Class - Choose Inquisitor"] = {
1252474,
},
["Spawn Treasure [DNT]"] = {
1252475,
1252476,
1277269,
1286087,
},
["Libertà dalle Ragnatele"] = {
1252478,
},
["Viticcio Rampicante"] = {
1252479,
},
["[DNT] Interact Visual"] = {
1252480,
},
["[DNT] Oil Spill Clean Ping"] = {
1252483,
},
["[DNT] Summon Oil Spill p2"] = {
1252484,
},
["[DNT] Summon Oil Spill p1"] = {
1252485,
},
["Caccia Frettolosa"] = {
1252486,
},
["Caccia Concentrata"] = {
1252487,
},
["Caccia Magistrale"] = {
1252488,
},
["Caccia Versatile"] = {
1252489,
},
["Ripulitura Fuoriuscita d'Olio"] = {
1252490,
},
["[DNT] Clean Oil Spill Override"] = {
1252491,
},
["[DNT] Apply Oil Clean Override Area"] = {
1252492,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 02: Interact, Tripped (Hufton)"] = {
1252510,
},
["[DNT] Altar - Auto-Collect Missile"] = {
1252513,
1252520,
1252521,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 03: Interact, Tripped (Hufton)"] = {
1252518,
},
["Memory [DNT]"] = {
1252519,
1255961,
},
["Scarica Orbitale"] = {
1252522,
1252701,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Tripped (Hufton)"] = {
1252523,
},
["Benedizione del Capibara"] = {
1252524,
},
["Cosmetic Orb"] = {
1252528,
},
["Raccolta Ingredienti"] = {
1252529,
},
["[DNT] Dak Departs"] = {
1252530,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 05: Interact, Tripped (Hufton)"] = {
1252531,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 06: Interact, Tripped (Hufton)"] = {
1252533,
},
["(DNT) Cosmetic - Sleep Zzz - Primal Dog"] = {
1252534,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 07: Interact, Tripped (Hufton)"] = {
1252538,
},
["Anima del Mondo"] = {
1252540,
},
["Dissociato"] = {
1252541,
},
["Macellazione!"] = {
1252542,
},
["[dnt] Silvermoon gardener loop - Shovel"] = {
1252547,
},
["Sradicamento Carota"] = {
1252550,
},
["[DNT] Bomb Spore VFX"] = {
1252551,
1252553,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area"] = {
1252552,
},
["Ombre Cadenti"] = {
1252555,
1252715,
1252886,
1252887,
},
["[dnt] Silvermoon gardener loop - spade dig"] = {
1252556,
},
["12.0 Z1 - Silvermoon Spawning - Cosmetic - Fire Beam Channel (RRN)"] = {
1252557,
},
["Nel Sogno"] = {
1252560,
1252570,
1252572,
1252580,
1252584,
1252585,
1252588,
1252608,
1252679,
1270967,
},
["[dnt] Cosmetic - Read Book"] = {
1252561,
},
["Balzo Squarciante"] = {
1252564,
1252567,
},
["Avvolgimento Rocchetto"] = {
1252574,
},
["Spent Wyrm Name Override [DNT]"] = {
1252579,
},
["[dnt] Silvermoon artist loop - painting actively"] = {
1252582,
1298365,
},
["Stretta dei Morti"] = {
1252586,
1252631,
},
["Generazione Globo"] = {
1252593,
1252605,
},
["Ricerca nel Barile"] = {
1252603,
1252619,
1252620,
},
["Morte Condensata"] = {
1252611,
},
["Uscita dal Sogno"] = {
1252615,
1252682,
1252689,
1252692,
},
["Sit (ground) + Hold Wine [DNT]"] = {
1252623,
},
["Esca per l'Entità..."] = {
1252626,
},
["Ordine d'Imboscata!"] = {
1252629,
1252643,
1252644,
},
["Corona di Ondario"] = {
1252632,
},
["[DNT] Creature Blocker"] = {
1252636,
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
["Lure Visual [DNT]"] = {
1252654,
1285808,
},
["[DNT] Death Sequence"] = {
1252657,
},
["[DNT] Treasure Hunting Beacon"] = {
1252658,
},
["[DNT] I am prepared to die"] = {
1252659,
},
["Tomo dell'Addestramento al Combattimento"] = {
1252671,
1253373,
},
["Schiacciamento delle Anime"] = {
1252672,
1252675,
1252676,
1252683,
1252704,
1252729,
1254347,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 08: Interact, Tripped (Hufton)"] = {
1252674,
},
["[DNT] Boss Whirlwind Knockback"] = {
1252677,
},
["Treasure - Unique, Simple 02 - The Cradle - Flavor - Throw Water 01 [DNT]"] = {
1252678,
},
["Treasure - Unique, Simple 02 - The Cradle - Flavor - Throw Water 02 [DNT]"] = {
1252680,
},
["12.0 Delves - TwilightsBlade02 - V01 - Summoner: Spawn Spell, Big (Hufton)"] = {
1252681,
},
["Cosmetic Void Cloud"] = {
1252684,
},
["Ingresso nella Mischia"] = {
1252685,
1252686,
1252687,
1252688,
1252694,
1252697,
},
["Impeto di Burrasca"] = {
1252690,
1252691,
1252733,
1258216,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Tripped (Hufton)"] = {
1252693,
},
["Avanguardia Nulla"] = {
1252703,
},
["Emettitore Cosmico Illegale"] = {
1252705,
1252710,
1252711,
1252744,
1252747,
1252831,
},
["[DNT] Z Axis Check"] = {
1252707,
},
["[DNT] Scale - 600%"] = {
1252712,
},
["[DNT] Void Assaults - System - Minor Scenario Eligible"] = {
1252717,
},
["[DNT] Scale 500%"] = {
1252718,
1253753,
},
["Sintonia Miceliare"] = {
1252719,
},
["[DNT] Mod Speed -80%"] = {
1252720,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player"] = {
1252721,
},
["Cell State 01"] = {
1252728,
},
["Cell State 02"] = {
1252730,
1252926,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Untripped (Hufton)"] = {
1252732,
},
["Via della Mangusta"] = {
1252742,
},
["Conoscenza Infinita"] = {
1252745,
},
["[DNT] Fishing (Brain channel version)"] = {
1252746,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 02: Interact, Untripped (Hufton)"] = {
1252748,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 03: Interact, Untripped (Hufton)"] = {
1252749,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Untripped (Hufton)"] = {
1252750,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 05: Interact, Untripped (Hufton)"] = {
1252751,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 06: Interact, Untripped (Hufton)"] = {
1252752,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 07: Interact, Untripped (Hufton)"] = {
1252753,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 08: Interact, Untripped (Hufton)"] = {
1252754,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Untripped (Hufton)"] = {
1252755,
},
["Perforazione Orbitale"] = {
1252757,
1252758,
},
["Passaggio Vincolaluce"] = {
1252762,
1252764,
1252767,
1252808,
1252810,
1252838,
},
["[DNT] Force Reaction - Make Captured Creatures Appear Hostile"] = {
1252768,
},
["Prop Hunt - Player Aura - Player - Hiding"] = {
1252773,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player - Seeking"] = {
1252774,
},
["Learn Argent Pets [DNT]"] = {
1252775,
},
["Visualizzazione Timer"] = {
1252778,
},
["[DNT]Energy Visual Override"] = {
1252781,
1263309,
},
["[DNT]Energize Aura"] = {
1252783,
1252869,
1253524,
1253546,
},
["[DNT] Food Looted"] = {
1252784,
1252785,
},
["Portala a Casa"] = {
1252789,
},
["12.0.5 Event - Prop Hunt - Player - Port out of play area"] = {
1252795,
},
["Aspiratore Biologico"] = {
1252797,
1252799,
},
["Fendente dell'Onda"] = {
1252798,
},
["Assalto Rimuovente"] = {
1252802,
1252806,
},
["[DNT] Pathing Aura"] = {
1252812,
},
["Fiamme di Jan'alai"] = {
1252817,
},
["Grido di Vittoria di Akil'zon"] = {
1252818,
},
["Fagotto Abbondante"] = {
1252822,
1252858,
},
["Ritorsione Debilitante"] = {
1252824,
1252826,
},
["Interruzione Dundun"] = {
1252827,
},
["Folgore Viscerale"] = {
1252829,
},
["Dust Cloud (DNT)"] = {
1252830,
},
["Chiamata alla Guerra di Nalorakk"] = {
1252832,
1257183,
},
["[DNT] Ghost VFX"] = {
1252833,
},
["Raccolta Mappa di Comando di Lucefatua"] = {
1252835,
},
["Raccolta Supporto per Armi Zannuto"] = {
1252836,
},
["Cosmetic - Void Beam [DNT]"] = {
1252837,
1253102,
1265050,
1266272,
},
["Raccolta Traliccio di Orgrimmar Irregolare"] = {
1252839,
},
["Raccolta Panca con Pellicce"] = {
1252840,
},
["Acque Calme"] = {
1252841,
},
["[DNT] Green Spirit VFX"] = {
1252842,
},
["12.0.5 Event - Prop Hunt - Label Bunny - New Round"] = {
1252845,
},
["Apprendimento Mascotte d'Argento"] = {
1252847,
},
["Ruggito Laceranima"] = {
1252849,
1253788,
1253804,
1253809,
1253820,
1253822,
1253839,
1254266,
1254281,
},
["Energia Predominante"] = {
1252856,
1260224,
1273087,
1281785,
},
["Arcane Leatherworking (DNT)"] = {
1252859,
},
["[DNT] Energy Visual Override"] = {
1252867,
1253526,
1253545,
},
["Raggio Multi-Riduttore"] = {
1252868,
},
["Raccolta Forgia Draenoriana"] = {
1252870,
},
["Luna Rossa"] = {
1252871,
1253582,
},
["[PH] Attacker Aura - Tree A"] = {
1252872,
},
["Pioggia del Sollievo"] = {
1252874,
},
["Doppio Vantaggio"] = {
1252882,
},
["Divoramento degli Indegni"] = {
1252883,
1252884,
1257980,
1259359,
1259360,
1259361,
1271684,
},
["[DNT] Death Prevention Aura"] = {
1252888,
1252889,
1254591,
1260465,
1286337,
1286347,
1286361,
1286362,
1286366,
1286370,
1286371,
1286372,
1286373,
1286375,
1286389,
1297732,
1313557,
1313626,
1313632,
1314363,
1314577,
1318371,
1320570,
1320585,
},
["Radici della Foresta"] = {
1252891,
},
["[DNT] Treasure Hunt Placement"] = {
1252892,
},
["[DNT] Remaining Creature Highlight"] = {
1252900,
},
["[DNT] Check if Treasure Spawned"] = {
1252901,
},
["Farstrider Weaponsmaster name override [DNT]"] = {
1252906,
},
["[dnt] Carrying Crate 12BE_BloodElf_Storage_Crate01"] = {
1252913,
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
["Ombra del Vuoto Impaziente"] = {
1252918,
1252919,
1252930,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Rescue Baby Potadpole 02 [DNT]"] = {
1252921,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase"] = {
1252922,
},
["Etichetta - Fase di Ricerca"] = {
1252923,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Game Over"] = {
1252924,
},
["Straripamento Abbondante"] = {
1252925,
},
["Concussione"] = {
1252931,
},
["Raggio della Cella"] = {
1252932,
},
["Rottura della Realtà"] = {
1252933,
1254836,
},
["Dispersione Semi per Uccelli"] = {
1252934,
},
["Nei Confini della Mappa"] = {
1252935,
},
["[DNT]  Treasure Hunt Refresh"] = {
1252937,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Ongoing Love from Spawned Rescued Baby Potadpole"] = {
1252938,
},
["Portale: Rifugio di Radargento"] = {
1252940,
},
["Globo Assorbito"] = {
1252941,
1252944,
},
["Potenziamento di Fuocobrado"] = {
1252943,
1252947,
1252966,
1252976,
},
["Hold Gem [DNT]"] = {
1252948,
},
["[DNT] Void Sphere Cosmetic"] = {
1252949,
},
["[DNT] Radius Test"] = {
1252950,
},
["Linea della Cella Verticale"] = {
1252973,
},
["Colpo di grazia"] = {
1252994,
},
["Trappola per Pulcino di Zampalesta"] = {
1253011,
1253012,
},
["[dnt] Carrying Hay Stack Bale 11EA_Earthen_Storage_HayStack01"] = {
1253013,
},
["Espulsione d'Acqua"] = {
1253014,
},
["Pescatori dell'Abisso - Veicolo"] = {
1253017,
1253021,
},
["[DNT] Cancel Maintain"] = {
1253018,
},
["[DNT] Diver Suit - Visual"] = {
1253019,
1253020,
},
["Cristallo dell'Alba"] = {
1253022,
1253050,
1266624,
1266628,
1266732,
1285070,
1288058,
},
["Trinità del Boschetto"] = {
1253028,
},
["[dnt] Grooming Livestock"] = {
1253034,
},
["Rabbia Imbrigliata"] = {
1253035,
},
["Dardo di Roccia"] = {
1253037,
},
["Nu'lan"] = {
1253038,
1253039,
},
["Cassa di Reliquie Vuota"] = {
1253042,
},
["Ricerca nella Cassa"] = {
1253043,
},
["Squame"] = {
1253046,
},
["Creazione Falò"] = {
1253049,
1253051,
1253075,
1253078,
1253083,
1266984,
},
["Summon Add 01"] = {
1253058,
1253061,
1253063,
},
["Maestria della Luce"] = {
1253059,
},
["Accuratezza della Luce"] = {
1253062,
1285656,
},
["Colpo Dilaniante"] = {
1253065,
1253074,
1253161,
1253166,
1256931,
},
["Falange d'Ombra"] = {
1253076,
1264237,
1264322,
1264326,
1264754,
1265586,
1284786,
},
["[DNT] Impact Visual"] = {
1253080,
1253513,
1253514,
1255403,
1258527,
1265331,
1270460,
1271321,
1271363,
1276689,
1276923,
1277150,
1277543,
1277926,
1291135,
1291388,
1291442,
1292365,
1292456,
1293278,
1303262,
1303292,
1304571,
1305220,
1308785,
1310658,
1313575,
1314047,
1314105,
1314107,
1314109,
1315595,
1316289,
1316290,
1316297,
1322985,
1323335,
1326582,
1328864,
1330279,
},
["[DNT] Ready Unarmed Animation"] = {
1253081,
},
["Add Ingredient 1 (DNT)"] = {
1253085,
},
["Add Ingredient 2 (DNT)"] = {
1253086,
},
["Presenza Predominante"] = {
1253087,
1253098,
},
["Add Ingredient 3 (DNT)"] = {
1253088,
},
["Add Ingrediant 4 (DNT)"] = {
1253091,
},
["Controllo della Corrente"] = {
1253093,
},
["Raccolta Sguardo della Sentinella Alaluna"] = {
1253095,
},
["Raccolta Vilfontana"] = {
1253096,
},
["Flusso Rapido"] = {
1253099,
},
["Barriera di Albaluce"] = {
1253103,
1253104,
1253770,
1253771,
1262751,
},
["Hold Bottle [DNT]"] = {
1253105,
},
["Hold Clipboard [DNT]"] = {
1253107,
},
["Dead Drunk [DNT]"] = {
1253109,
},
["Zampa di Raptolinfa Avvizzita"] = {
1253110,
1255226,
},
["Idolo Perduto degli Hash'ey"] = {
1253111,
1282913,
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
1259442,
1259443,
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
1260076,
1260079,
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
["Farstrider Bowmaster name override [DNT]"] = {
1253134,
},
["Trigger Remove Ingredient 1 Aura (DNT)"] = {
1253135,
},
["Corda d'Arpione - Canalizzazione"] = {
1253139,
1260097,
1293632,
1293634,
},
["[DNT] Health Aura - Set to 5"] = {
1253141,
},
["[dnt] Cosmetic - Shoot Bow - Missile, Impact, At Inanimate Solid"] = {
1253142,
},
["[DNT] Health Aura - Set to 99"] = {
1253143,
},
["Bolla Palla"] = {
1253145,
1288888,
1288890,
},
["[DNT] Pufferfish - Mod Scale"] = {
1253146,
},
["[DNT] Health Aura - Set to 3"] = {
1253147,
},
["12.0 Delves - TwilightsBlade02 - V02 - Cage: Teleport (Hufton)"] = {
1253150,
},
["[DNT] Health Aura - Set to 10"] = {
1253153,
},
["[DNT] Shark Attack - Provoke"] = {
1253154,
},
["Nether Visual [DNT]"] = {
1253156,
1253157,
},
["[DNT] Shark Attack - Vehicle Ride"] = {
1253158,
1278263,
1278264,
},
["[DNT] Shark Attack - Vehicle Cover"] = {
1253159,
},
["[DNT] Shark Attack - Danger Radius"] = {
1253160,
},
["Trigger Ingredient 1 Visual (DNT)"] = {
1253163,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Targets String ID"] = {
1253164,
},
["Spezzafiamma"] = {
1253176,
},
["Hold Scroll [DNT]"] = {
1253178,
},
["Summon Add 02"] = {
1253179,
1253180,
1253181,
},
["[DNT] Do Nothing"] = {
1253184,
},
["Esplosione della Generazione del Globo"] = {
1253188,
},
["[DNT] Sporbit Despawn - Cosmetic"] = {
1253215,
},
["Scintilla del Bocciolo di Sole"] = {
1253226,
},
["Missili Annullamagia"] = {
1253227,
1253228,
1253229,
1253230,
1253237,
},
["[DNT] Door VFX"] = {
1253235,
},
["Corruzione del Rigonfiamento"] = {
1253240,
},
["Summon Add 03"] = {
1253245,
1275788,
},
["[DNT] Scale -500%"] = {
1253247,
1253376,
},
["Scatto del Bocciolo di Sole"] = {
1253252,
},
["Colpo Vorpal"] = {
1253254,
1281756,
},
["Abilità di Contusione Selezionata"] = {
1253258,
},
["Cell State 03"] = {
1253266,
1273135,
},
["Scarica Radicale"] = {
1253267,
},
["Squarcio Vorpal"] = {
1253269,
},
["Raccolta Decorazione di Prova"] = {
1253273,
},
["Rosso Elrendar di Areyn"] = {
1253282,
1257808,
1257863,
},
["Chiaretto Crepuscolare di Zalene"] = {
1253287,
1257830,
1257894,
},
["Abbandona / Arrenditi"] = {
1253289,
},
["Trigger Remove Ingredient 2 Aura (DNT)"] = {
1253293,
},
["Trigger Remove Ingredient 3 Aura (DNT)"] = {
1253294,
},
["Trigger Remove Ingredient 4 Aura (DNT)"] = {
1253295,
},
["Mini Spappolatore 9000"] = {
1253296,
1253301,
},
["Apprendimento Scatto"] = {
1253297,
},
["Rosato Ridente di Sheri"] = {
1253299,
1253300,
1257828,
1257892,
},
["Maledizione della Vertigine"] = {
1253302,
1253303,
},
["Caduta dal Vuoto"] = {
1253304,
1256301,
1256302,
1256322,
},
["Kill Credit - Dead Scar (NJS)"] = {
1253309,
},
["Impositore di Gioia"] = {
1253319,
1253323,
},
["Ricrescita Malvagia"] = {
1253320,
},
["Cuore Indurito"] = {
1253322,
},
["Wagon Reigns to Hawkstrider [DNT]"] = {
1253324,
},
["Trigger Ingredient 2 Visual (DNT)"] = {
1253328,
},
["Audacia del Cacciatore"] = {
1253329,
1254098,
},
["Infusione Arcana di Limien"] = {
1253330,
1253331,
1257817,
1257887,
},
["Trigger Ingredient 3 Visual (DNT)"] = {
1253334,
},
["Trigger Ingredient 4 Visual (DNT)"] = {
1253335,
},
["Imitazione di Khadgar di Kreynna"] = {
1253336,
1253337,
1257809,
1258410,
1258411,
},
["Hold Gun [DNT]"] = {
1253338,
},
["Hold [DNT]"] = {
1253339,
},
["Hold Poison [DNT]"] = {
1253340,
},
["Hold Poisoned Weapon [DNT]"] = {
1253342,
},
["Cupcake Tray [DNT]"] = {
1253343,
},
["Fiasca di Melone Moscato di Landraelanis"] = {
1253344,
1253345,
1257811,
1257885,
},
["Visione del Solcanuvole di Heron"] = {
1253347,
1256593,
1257801,
},
["Essenza della Farfalla di Nara"] = {
1253350,
1257824,
1257889,
},
["Merlot Danzante di Lungovespro"] = {
1253352,
1257823,
1257888,
},
["Arcane Cupcake [DNT]"] = {
1253353,
},
["Bianco Veluccicante di Vehn"] = {
1253354,
1257829,
1257893,
},
["Portale: Santuario della Luce"] = {
1253355,
},
["Sciabola dell'Abisso"] = {
1253357,
1265822,
},
["Dualità del Tormento"] = {
1253358,
},
["Fioretto Radioso"] = {
1253359,
1266012,
},
["Sigillo di Mana Instabile"] = {
1253360,
},
["Affare Rosso Sangue di Quarelestra"] = {
1253361,
1257826,
1257891,
},
["Sollevazione Meteoritica"] = {
1253377,
},
["[dnt] Pet Livestock"] = {
1253390,
},
["Caduta Meteoritica"] = {
1253391,
},
["[DNT] Spewing Deathcap Cosmetic"] = {
1253392,
},
["Strada per l'Oblio"] = {
1253399,
},
["[DNT] Lightbloom Arrival Cosmetic"] = {
1253401,
},
["Stato della Materia"] = {
1253402,
},
["[DNT] Bird Despawn Spell"] = {
1253403,
1253405,
},
["Arcane Wine Glass [DNT]"] = {
1253406,
1304223,
},
["Apprendimento Scudo"] = {
1253412,
},
["Echi Celestiali"] = {
1253415,
1256312,
},
["Fishing (Tuskarr Pole + Bird Bobber) [DNT]"] = {
1253417,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Summon (Hiding)"] = {
1253420,
},
["Prop Hunt - Get Furniture - Chair"] = {
1253421,
},
["Prop Hunt - Get Furniture - 00 Random"] = {
1253422,
},
["Throw Special 12TB_TwilightsBlade_Decor_Skull01 [DNT]"] = {
1253423,
},
["Prop Hunt - Get Furniture - Table"] = {
1253430,
},
["Immunità di Gregge"] = {
1253431,
1253432,
1253434,
},
["Wila'ma, Loa dei Viaggiatori"] = {
1253437,
},
["Shadra, Loa del Sotterfugio"] = {
1253438,
},
["Dundun, Loa dell'Abbondanza"] = {
1253439,
},
["Puul, Loa del Pericolo"] = {
1253440,
},
["Oe, Loa della Crescita"] = {
1253441,
},
["Fiamma Solare"] = {
1253446,
},
["Nova Solare"] = {
1253448,
},
["[DNT] Lightbloom Arrival Cosmetic - Flower"] = {
1253450,
},
["12.0 Delves - TwilightsBlade02 - V02 - Hostage: Interact Spell (Hufton)"] = {
1253453,
},
["Smith's Apprentice name override [DNT]"] = {
1253457,
},
["12.0 Delves - TwilightsBlade02 - V02 - Hostage: Spawn Spell (Hufton)"] = {
1253458,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Cap"] = {
1253459,
},
["[dnt] Channel: Arcane Beam to Target"] = {
1253465,
1255242,
},
["Possesso Patarospo"] = {
1253466,
},
["Cosmetic - WASit01 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
1253467,
1304130,
},
["[DNT] Health - UIWidget"] = {
1253468,
1290137,
},
["[DNT] Health - UIWidget - 1"] = {
1253469,
1255984,
},
["[DNT] Health - UIWidget - 2"] = {
1253470,
1255986,
},
["[DNT] Health - UIWidget - 3"] = {
1253471,
1255987,
},
["[DNT] Health - UIWidget - 4+"] = {
1253472,
1255988,
},
["Cerchio dell'Avvizzimento"] = {
1253482,
1253483,
1253484,
1253485,
1318985,
1320899,
1320900,
1320901,
1320902,
1320903,
},
["Eco Tetra"] = {
1253489,
},
["Pergamena della Logistica"] = {
1253492,
},
["Corruzione Apicale"] = {
1253493,
1261203,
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
["Fioritura di Cadavere"] = {
1253850,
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
["Throw Ingredient 1 (DNT)"] = {
1253503,
},
["Throw Ingredient 2 (DNT)"] = {
1253504,
},
["Throw Ingredient 3 (DNT)"] = {
1253505,
},
["Throw Ingredient 4 (DNT)"] = {
1253506,
},
["Hold Crystal Basket [DNT]"] = {
1253509,
},
["Spezzasole"] = {
1253510,
},
["[DNT] Airborne"] = {
1253512,
},
["Castigo della Megera"] = {
1253515,
1253516,
1253517,
1253518,
1255585,
1255586,
1255587,
1255588,
1330586,
},
["[DNT] Intro - Attributes - Player Choice"] = {
1253522,
},
["[DNT] Intro - Class - Player Choice"] = {
1253523,
},
["[DNT] Intro - Armor - Player Choice"] = {
1253525,
},
["[DNT] Team Name"] = {
1253533,
1253534,
1253535,
1253536,
},
["[dnt] - Show Ranged Weapon on  Back"] = {
1253537,
},
["Anello con Sigillo Benedetto"] = {
1253547,
},
["Bastone Ferrato Santificato"] = {
1253548,
},
["Radice del Mondo della Presa di Luce"] = {
1253549,
},
["Bastone Ferrato Nullificato"] = {
1253550,
1253551,
},
["[DNT] Patram Cosmetic"] = {
1253553,
},
["[DNT] Skip First Housing Tutorial"] = {
1253555,
},
["[DNT] Borrow Gold from Lyssabel"] = {
1253557,
},
["[DNT] Borrow Gold from Tocho"] = {
1253559,
},
["[DNT] Dead Shredclaw Phase Shift"] = {
1253560,
},
["[DNT] Steward Money Check (RPS)"] = {
1253561,
},
["Increment NPE Status (DNT)"] = {
1253566,
},
["Nucleo di Mana Esaurito"] = {
1253571,
},
["House Purchase Cover Spell [DNT]"] = {
1253572,
},
["Valle Accecante"] = {
1253573,
1253576,
},
["[DNT] House Denied Convo - Repeat"] = {
1253578,
},
["[DNT] House Denied - 01"] = {
1253579,
},
["[DNT] Common Chest Missile"] = {
1253581,
1253587,
},
["[DNT] Treasure Missiles"] = {
1253583,
},
["[DNT] Epic Chest Missile"] = {
1253584,
1253586,
},
["12.0 Delves - TwilightsBlade02 - V02 - Door: Interact (Hufton)"] = {
1253585,
},
["[dnt] Carrying TB storage Crate"] = {
1253588,
1303822,
},
["Signore dell'Oscurità"] = {
1253590,
1253591,
1253827,
1253845,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger"] = {
1253594,
},
["[DNT] HS"] = {
1253602,
},
["[DNT] Test HS"] = {
1253604,
1253613,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger - Summon Beam"] = {
1253606,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger - Beam"] = {
1253608,
},
["Impostore!"] = {
1253611,
},
["Lavoro di Squadra"] = {
1253612,
1253633,
1253635,
1256636,
1256638,
1256641,
},
["Diluvio Arcano"] = {
1253614,
1291020,
1293598,
},
["Compagno di Squadra Brakko"] = {
1253615,
},
["Momento Acquisto Casa"] = {
1253617,
1260705,
},
["[DNT] Alpha'd Out"] = {
1253622,
1254932,
},
["Ombre Frantumate"] = {
1253624,
},
["[DNT] HS Missile Spawn Spell - Beam Visual"] = {
1253627,
},
["[DNT] Distant Boss Cosmetic (HCR)"] = {
1253631,
},
["Compagno di Squadra Tuktuk"] = {
1253632,
},
["Compagno di Squadra Ziny"] = {
1253634,
},
["Dissolvenza in Acqua"] = {
1253646,
1291651,
},
["[DNT] Flag House Purchased"] = {
1253658,
},
["Diserbante Tetro"] = {
1253664,
1253666,
1253667,
1254708,
1254709,
},
["Cancellazione Rapida"] = {
1253668,
},
["Pugnalata del Vuoto"] = {
1253670,
},
["Play Stay A While Scene (DNT)"] = {
1253673,
1278037,
1278038,
1278039,
1278040,
1278041,
1278042,
1278043,
1278044,
1278143,
1278144,
1278270,
1278745,
1278758,
1278881,
1278992,
1279404,
1279435,
1279460,
1281717,
1282191,
1282193,
1282195,
1282508,
1282957,
1283104,
1283108,
1291611,
1292475,
1293194,
1293500,
1293514,
1293859,
1293982,
1294056,
1294517,
1295000,
1295104,
1301525,
1302620,
1304934,
1308904,
1309021,
1309749,
1310350,
},
["[DNT] Let Go"] = {
1253674,
},
["Flagello Mentale di Massa"] = {
1253677,
},
["Diario di Sciagrigia"] = {
1253678,
},
["Void Add Spawn"] = {
1253679,
},
["[DNT] AADC Spell Override Aura"] = {
1253682,
},
["Protezione della Guardia Magica"] = {
1253683,
1253686,
1278049,
1284466,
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
["[DNT] Block"] = {
1253689,
1253841,
},
["[DNT] Sword"] = {
1253692,
},
["[DNT] 1 Hit"] = {
1253699,
},
["[DNT] Attack Aura Override"] = {
1253702,
},
["Collegamento Neurale"] = {
1253705,
1253707,
1253709,
1253710,
1253773,
1271429,
1280215,
},
["Raccolta Mensola con Pellicce"] = {
1253706,
},
["[DNT] Talking Head: Scenario C2 S1"] = {
1253708,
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
["Punizione Superiore"] = {
1253724,
1253725,
},
["[DNT] Shrink Portal"] = {
1253727,
},
["[DNT] Lysikas Stealth"] = {
1253728,
},
["Pietà di Spezzanotte"] = {
1253729,
},
["[DNT] Housing - Tutorials - Send Goodbye Ping"] = {
1253731,
},
["[DNT] Ping My Steward Guardian"] = {
1253735,
},
["[DNT] Force React - All Friendly"] = {
1253742,
},
["Vulnerabilità della Fenditura"] = {
1253744,
},
["Abilità Artefatto Appresa"] = {
1253747,
},
["Scrutastelle"] = {
1253750,
1253751,
},
["Ingresso in Battaglia"] = {
1253752,
},
["[DNT] Roll"] = {
1253758,
},
["Presa Focalizzatore della Linea di Faglia"] = {
1253762,
},
["Permesso Combattimento sul Veicolo"] = {
1253766,
},
["Riparazione Condotto della Linea di Faglia"] = {
1253768,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 11: Interact, Untripped (Hufton)"] = {
1253776,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 11: Interact, Tripped (Hufton)"] = {
1253777,
},
["[DNT] Tutorial Q02 - Teleport NOT Available"] = {
1253778,
},
["[DNT] Training Dummy - Update Interactions"] = {
1253787,
1253791,
1253792,
1253814,
},
["Ruggito Separante"] = {
1253799,
1253982,
},
["Lumibulbo"] = {
1253801,
1253865,
},
["[DNT] Arcane Charge Pickup - Summoned"] = {
1253802,
},
["Ora Finale"] = {
1253805,
},
["[DNT] Summon Arcane Charge - Missile"] = {
1253806,
},
["[DNT] Summon Arcane Charge"] = {
1253808,
},
["[DNT] Summon Arcane Charge - Multi"] = {
1253810,
},
["Occhiali del Tecnico della Linea di Faglia"] = {
1253816,
1269720,
1277790,
},
["Concentrazione Ultraterrena"] = {
1253817,
},
["Elementi Cosmetici della Stella Oscura"] = {
1253818,
},
["Riallineamento Linee di Faglia"] = {
1253819,
},
["Exit Visual [DNT]"] = {
1253821,
},
["Raccolta Poltrona Alata dei Sin'dorei"] = {
1253829,
},
["A Colpo Sicuro"] = {
1253830,
},
["Armamenti Consacrati"] = {
1253831,
1253836,
},
["[DNT] Block Stun"] = {
1253837,
1253849,
},
["Artigli Arcani"] = {
1253846,
},
["Dispersione Brillante"] = {
1253848,
1253855,
1253864,
1253886,
1253890,
1253910,
1255503,
1282790,
},
["Teleport Impact [DNT]"] = {
1253853,
},
["[DNT] Ranged Attack"] = {
1253858,
},
["[DNT]Window Beam"] = {
1253861,
},
["Urlo della Mente Marcia"] = {
1253863,
1253872,
},
["[DNT] Maintain Range"] = {
1253866,
},
["Lancia del Cielo"] = {
1253878,
1263970,
1266620,
1267049,
1286577,
},
["[DNT] Ping Area"] = {
1253885,
1272322,
},
["Condizionamento"] = {
1253887,
},
["Veglia dell'Esploratore"] = {
1253892,
1286400,
},
["Consumatore d'Energia"] = {
1253893,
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
["Raffica di Stelle del Vuoto"] = {
1253900,
1253901,
1253904,
},
["Sit [DNT]"] = {
1253912,
},
["Lame da Guerra del Cielo"] = {
1253915,
1253984,
1254076,
1254077,
},
["Gloria dell'Imperatore"] = {
1253917,
1253918,
1265487,
1265490,
1266255,
1270853,
},
["[DNT] Dunk Charge - Complete"] = {
1253920,
},
["[DNT] Dunk Charge - Transform Cover"] = {
1253921,
},
["Raccolta Panca di Forgiardente Adornata"] = {
1253922,
},
["Alapetalo Brillante"] = {
1253924,
},
["[DNT] Stabilizer Beam - Area Trigger"] = {
1253925,
},
["Alapetalo Vivace"] = {
1253927,
},
["Solcaspore Ceruleo"] = {
1253929,
},
["Mi Rifiuto!"] = {
1253930,
},
["Incompleto"] = {
1253935,
},
["Solcaspore Rossastro"] = {
1253938,
},
["Munizioni della Mangusta"] = {
1253945,
},
["Channel: Arcane Hands [DNT]"] = {
1253948,
},
["12.0.5 Event - Prop Hunt - Prop - Pick up Furniture (Drop)"] = {
1253949,
},
["Transizione di Fase F1 -> F2"] = {
1253952,
},
["Fauce da Yak"] = {
1253957,
},
["Arcane Hands [DNT]"] = {
1253963,
},
["Sfregiata dalla Luce"] = {
1253965,
},
["Volo del Vuoto"] = {
1253970,
1255764,
1255766,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 10: Interact, Untripped (Hufton)"] = {
1253971,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 10: Interact, Tripped (Hufton)"] = {
1253972,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 12: Interact, Untripped (Hufton)"] = {
1253975,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 12: Interact, Tripped (Hufton)"] = {
1253976,
},
["Tiro di Raffica"] = {
1253978,
1253979,
1253986,
1253990,
1282966,
},
["[DNT] Bomb"] = {
1253983,
1253993,
1253997,
},
["Calcio Sguggolo"] = {
1253988,
},
["Grida dei Caduti"] = {
1253996,
1254175,
1254200,
1259729,
1259731,
1259733,
},
["Sofferenza Eterna"] = {
1254010,
1254016,
1254025,
1254043,
},
["Banana col Botto!"] = {
1254013,
1254050,
},
["Ali del Vuoto"] = {
1254020,
1270742,
},
["Nessuna Pausa per le Zampe"] = {
1254034,
},
["Inseguimento del Predatore"] = {
1254035,
1263962,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Banana Trappola"] = {
1254052,
},
["[DNT] Override Name: Kalgorg"] = {
1254055,
},
["Fionda di Fango"] = {
1254058,
1254060,
1254062,
1254063,
1254067,
},
["Erede del Cielo di Mezzanotte"] = {
1254061,
},
["[DNT] Summoning Boss"] = {
1254070,
1254075,
1254082,
1254085,
1254095,
1254097,
},
["[DNT] Pistol Visual"] = {
1254071,
},
["Trucchi dell'Etere"] = {
1254074,
1254078,
},
["Proiezione Fratturata"] = {
1254081,
1254086,
},
["Spruzzo di Fango"] = {
1254084,
},
["Frattura d'Ombra"] = {
1254088,
1254299,
},
["In Sintonia con il Fatuo"] = {
1254092,
},
["Lacerazione del Vuoto"] = {
1254093,
},
["Essenza Rinunciata"] = {
1254096,
1257268,
1284797,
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
["Dislocatore di Fase Forgialuce"] = {
1254117,
1254118,
},
["Collasso della Singolarità"] = {
1254159,
1254410,
1254411,
},
["Smozzichina"] = {
1254162,
},
["Pugnali Ombrali"] = {
1254163,
},
["Proliferazione Fratturata"] = {
1254169,
},
["[DNT] Fish"] = {
1254171,
},
["12.0 Delves - TwilightsBlade02 - V02 - Intro Enemy: Reset (Hufton)"] = {
1254190,
},
["Sforzo dell'Ombra"] = {
1254191,
1254204,
},
["Viscidotto"] = {
1254201,
},
["Ritirata Stabile"] = {
1254202,
},
["Nuotania"] = {
1254207,
},
["Capitan Fochindus"] = {
1254208,
},
["[DNT] Scale +50%"] = {
1254209,
},
["Tessitore di Terra"] = {
1254210,
},
["Inverna"] = {
1254212,
},
["Bob Imbacuccato"] = {
1254213,
},
["[DNT] Give Me Swirly Ball"] = {
1254218,
},
["[DNT] Void Rift Decal"] = {
1254226,
},
["Smaterializzazione Erratica"] = {
1254239,
},
["Legatura Esplosiva"] = {
1254240,
1254241,
},
["Balzo sul Bersaglio"] = {
1254242,
},
["[DNT] Area Trigger Cosmetic"] = {
1254249,
1292649,
},
["Lacrime di L'ura"] = {
1254250,
1254257,
1254258,
1254259,
1254262,
},
["Void Portal Summon: Void Being [DNT]"] = {
1254260,
},
["Guizzo del Vuoto"] = {
1254261,
},
["Pugnali del Tocco della Morte"] = {
1254265,
},
["Schianto Stellare"] = {
1254291,
1254292,
1254293,
1254297,
},
["Raggio Inceneritore"] = {
1254307,
1254310,
},
["Cosmetic - Fireball Always misses current Target"] = {
1254313,
},
["Read Scroll [DNT]"] = {
1254317,
},
["[DNT] Seal"] = {
1254319,
},
["[DNT] Seal!!"] = {
1254334,
},
["Apprendimento Elusione"] = {
1254335,
},
["Tradimento Etereo"] = {
1254337,
1254340,
1254351,
1254352,
1254434,
1254445,
},
["Cristallo del Vilcuore Instabile"] = {
1254339,
1255200,
1266821,
},
["Energia Proiettata"] = {
1254343,
},
["[DNT] Victory!"] = {
1254349,
1254357,
1254371,
1254374,
1254936,
},
["Esplosione Ombrale"] = {
1254350,
},
["(PH LEGION REMIX MOUNT)"] = {
1254363,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Grab More"] = {
1254366,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Drop"] = {
1254367,
},
["Propulsione Ombrale"] = {
1254370,
},
["Patarospo Maledetto"] = {
1254376,
},
["Cucciolo di Gufo del Guardiano"] = {
1254381,
},
["Diluvio Cosmico"] = {
1254387,
1254388,
1254389,
},
["Poltiglia Cosmica"] = {
1254392,
},
["[DNT]Inactive Book"] = {
1254393,
},
["Uovo di Patarospo"] = {
1254394,
},
["Lancio Patarospo"] = {
1254399,
},
["Via dei Ventolesto"] = {
1254400,
},
["Interrupt [DNT]"] = {
1254402,
},
["Periodic [DNT]"] = {
1254404,
},
["Talking [DNT]"] = {
1254405,
},
["Masse Irrequiete"] = {
1254441,
},
["12.0.5 Event - Prop Hunt - Furniture - Walking"] = {
1254454,
},
["Razzia Sfregiavuoto"] = {
1254455,
1254456,
1254457,
1254561,
1254583,
1254769,
1286394,
1286397,
},
["[DNT] Boo!"] = {
1254458,
1254459,
1254467,
1254468,
1254469,
1254485,
1254501,
1254502,
1254503,
1254922,
1254923,
},
["[DNT] Kids Keep Talking 01"] = {
1254470,
},
["[DNT] Kids Keep Talking 02"] = {
1254471,
},
["[DNT] Kids Keep Laughing"] = {
1254472,
},
["[DNT] Kid Done Laughing"] = {
1254473,
},
["[DNT] Kid Done Talking 02"] = {
1254474,
},
["[DNT] Kid Done Talking 01"] = {
1254476,
},
["[DNT] Delay While Moving - 1 sec"] = {
1254481,
},
["[DNT] Done Delaying"] = {
1254482,
},
["[DNT] Random Delay Dummy Aura 1-3 Seconds"] = {
1254483,
},
["[DNT]Animate Codex"] = {
1254493,
},
["[DNT] Fragile Supplies"] = {
1254511,
},
["Che Tutto Bruci"] = {
1254512,
},
["Guardiano dei Flussi Temporali"] = {
1254513,
},
["Gelatina Coagulata"] = {
1254514,
},
["Prop Hunt - Get Furniture - Tombstone"] = {
1254515,
},
["Marchiatura Sopravvissuto"] = {
1254519,
},
["Protezione Gelatinosa"] = {
1254520,
},
["[DNT] Destroy Explosion"] = {
1254522,
},
["Sovraccarico Arcano!"] = {
1254525,
},
["Debug Test"] = {
1254530,
},
["Globo del Rifornimento"] = {
1254534,
1254570,
1254577,
1254752,
},
["[DNT] Ping Arcane Charge Summon"] = {
1254535,
},
["[DNT]Bookcase Sparkle"] = {
1254536,
},
["[DNT]Book Missile"] = {
1254542,
1254544,
1254554,
},
["[DNT]Summon Arcane Tome"] = {
1254543,
},
["[DNT] Summon Arcane Charge on Death"] = {
1254547,
},
["Sentiero dell'Abbandono Oscuro"] = {
1254551,
},
["Sentiero del Morbo Inflessibile"] = {
1254555,
},
["Sentiero del Pinnacolo Supremo"] = {
1254557,
},
["Sentiero degli Abissi Cavernosi"] = {
1254559,
},
["Sentiero del Nucleo Infranto"] = {
1254563,
},
["Stridio Feroce"] = {
1254566,
1254569,
},
["[DNT] Spawn Drust Native Female"] = {
1254568,
},
["Via del Magistro Devoto"] = {
1254572,
},
["[DNT]RP Fighting"] = {
1254587,
},
["Apparizione di Cristallo"] = {
1254592,
},
["[DNT] Mysterious Iridescence - Contagion Checker"] = {
1254593,
},
["Rilascio d'Energia"] = {
1254595,
},
["[DNT] Outro"] = {
1254597,
1261353,
1261406,
1261408,
1269083,
1269115,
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
["Bottino del Cacciatore di Tesori"] = {
1254631,
1293799,
},
["Raccolta Recinzione di Punta della Fondazione Rotta"] = {
1254632,
},
["Raccolta Recinzione di Punta della Fondazione Vecchia Rotta"] = {
1254633,
},
["Disenchant [DNT]"] = {
1254634,
},
["Marea Nera"] = {
1254635,
1263253,
1263255,
1263256,
1285719,
1287074,
},
["Raccolta Sedia Imbottita Morbida"] = {
1254636,
},
["Innesco del Nucleo Solare"] = {
1254638,
1257988,
1257989,
},
["Raccolta Bacinella Fungina del Giardino Lussureggiante"] = {
1254639,
},
["Prisma del Bagliore Solare"] = {
1254640,
1255504,
},
["Globulo Marcescente"] = {
1254641,
1257925,
1257969,
},
["Pozzo Tonante"] = {
1254642,
1254644,
},
["Disobbedienza Risvegliata"] = {
1254651,
},
["[DNT] Lost Balloon pt. 1"] = {
1254664,
},
["[DNT] Lost Balloon pt. 2 - Maintain Summon"] = {
1254665,
},
["Chakram Rimbalzante"] = {
1254666,
},
["[DNT] Lost Balloon pt. 3"] = {
1254667,
},
["[DNT] Lost Balloon pt. 4 - Returned Balloon"] = {
1254668,
},
["Dardo Solare"] = {
1254669,
1261573,
},
["Alba Fiammeggiante"] = {
1254673,
},
["[DNT] Lost Balloon pt. 5 - Balloon Pickup Trigger"] = {
1254674,
},
["[DNT] Lost Balloon pt. 6 - Balloon Invisibility Aura"] = {
1254675,
},
["Artigli del Vento"] = {
1254676,
1254677,
},
["Vento Iracondo"] = {
1254678,
1254679,
},
["[DNT] Lost Balloon pt. 7 - Cosmetic NPC Summon"] = {
1254680,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [20]"] = {
1254681,
},
["Canto della Brezza"] = {
1254682,
1254683,
1254684,
1254685,
},
["[DNT] Brain Channel - Applaud Anim - 3 sec"] = {
1254692,
},
["[DNT] Summon Invasive Roots"] = {
1254693,
},
["Riparazione Tecnorazza"] = {
1254695,
},
["[DNT] Launch Quest - HWT"] = {
1254696,
},
["[DNT] Oil Spill Cooldown"] = {
1254698,
},
["Elisir Sfuggente"] = {
1254699,
1254700,
1261065,
},
["[DNT] Suspicious Rock"] = {
1254701,
},
["[DNT] Ping Rock"] = {
1254702,
},
["[DNT] Highlight Spectral Sight"] = {
1254703,
},
["[DNT] Summon Bonus Power"] = {
1254705,
1254765,
1254920,
1254930,
},
["Fervore di Mezzanotte"] = {
1254711,
1254712,
},
["Nightborne Seamless Transfer Screen Effect (DNT)"] = {
1254713,
},
["Pioggia Rinvigorente"] = {
1254714,
},
["[DNT] Dirt Cosmetic"] = {
1254717,
1254753,
},
["Velo dell'Imbrunire"] = {
1254722,
1254929,
},
["[DNT] Quest Complete, Push Quest"] = {
1254723,
},
["Devozione del Crepuscolo"] = {
1254724,
1254891,
},
["Occhio Rivelatore"] = {
1254731,
1254733,
1254751,
1254754,
1254755,
},
["Bevuta dalla Brocca"] = {
1254732,
},
["[DNT] Kill Credit - Item Purchased"] = {
1254734,
},
["[DNT] Q03 - Quest Abandon"] = {
1254736,
},
["[DNT] Lockbox Destroyed"] = {
1254737,
},
["[TEST] Mysterious Opalescent Iridescence"] = {
1254749,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Enter Scenario Only"] = {
1254759,
},
["Assalto Paranoide"] = {
1254760,
},
["Raffica di Dardi delle Ere"] = {
1254761,
1255423,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide And Seek Only"] = {
1254764,
},
["[DNT] Stealth"] = {
1254773,
},
["Scheggia di Chiave dello Scrigno"] = {
1254774,
},
["[DNT]On Enter Charge"] = {
1255404,
1255408,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler: Spawn Spell"] = {
1254776,
},
["Lavaggio Pavimenti (con Spugna e Bolle) (Haranir)"] = {
1254778,
},
["[DNT] Arcane Blistercreep Cosmetic"] = {
1254781,
},
["Dardo Incatenante"] = {
1254817,
},
["TEST - Material Orb"] = {
1254821,
},
["Sentinella Cuordilume"] = {
1254822,
},
["12.0.5 Event - Prop Hunt - Prop - Hiding (invis to non hiders)"] = {
1254831,
},
["[TEST] Mysterious Opalescent Aura"] = {
1254835,
},
["Teletrasporto: Pinnacolo dei Ventolesto"] = {
1254840,
},
["Canto Interminabile"] = {
1254841,
1254843,
1255203,
1255204,
},
["[DNT] Storm LT Cosmetic Spawning"] = {
1254842,
1254845,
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
["Nova Vorace"] = {
1254856,
},
["Impatto Profondo"] = {
1254857,
},
["Raccolta Porta d'Ingresso di Punta della Fondazione"] = {
1254859,
},
["Scelta della Zona Completata"] = {
1254861,
},
["Azzeramento Scelta della Zona"] = {
1254863,
},
["Varco Astrale"] = {
1254872,
1254873,
},
["[DNT]Deathless Chest Interaction Aura"] = {
1254875,
},
["[DNT]Cancel Deathless Chest Aura"] = {
1254876,
},
["Ricerche Extra"] = {
1254877,
1254878,
1254879,
1254880,
},
["[DNT] Riding Yak Pack Aura"] = {
1254881,
},
["Venti Caldi Estivi"] = {
1254882,
1254961,
1256928,
1256929,
1256930,
1256932,
},
["Sostegno per Galline"] = {
1254883,
},
["[DNT] Riding Yak - Summon"] = {
1254885,
},
["Squarcio del Crepuscolo"] = {
1254886,
1255244,
1255245,
},
["[DNT] Riding Yak - Maintain Summons"] = {
1254887,
1287215,
},
["[DNT] Grab Hen"] = {
1254888,
},
["Forza del Crepuscolo"] = {
1254889,
1254890,
},
["[DNT] Hen Hop On"] = {
1254893,
},
["[DNT] Boss Temp Invis"] = {
1254895,
},
["[DNT] Riding Yak - Aura Removals"] = {
1254901,
},
["Conteggio delle Galline"] = {
1254911,
},
["[DNT] Remove Hen Driver Buff Stack"] = {
1254912,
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
["[dnt] Crystalline Vessel visuals"] = {
1254917,
},
["[DNT] Riding Hen Anim Replacement"] = {
1254919,
},
["[DNT] Riding Yak - Override"] = {
1254921,
},
["[DNT] Remove Hen Holder"] = {
1254924,
},
["Dardo Entropico"] = {
1254928,
},
["Chiamata Totemica"] = {
1254933,
1254934,
1254948,
},
["[DNT] Ping Nomi"] = {
1254939,
},
["[dnt] Cast Ritual Override Aura"] = {
1254943,
},
["[DNT] Deposit Candy"] = {
1254946,
},
["Lancio Magia Rituale"] = {
1254947,
1255180,
},
["Lancio Rituale"] = {
1254949,
},
["[DNT] Salute"] = {
1254950,
},
["12.0 Delves - TwilightsBlade02 - V03 - Bound Loa: Xray Vision (Hufton)"] = {
1254952,
},
["Incenerimento Radici"] = {
1254955,
},
["Colpolesto Fiammeggiante"] = {
1254956,
},
["[DNT] Berry Cluster"] = {
1254958,
},
["Raccolta Bacca"] = {
1254962,
},
["[DNT] Splat Spill"] = {
1255148,
},
["Cosmetic - SitMedium and Talk Breakable [DNT]"] = {
1255149,
},
["[DNT] Berry Splat Spill"] = {
1255150,
},
["[DNT] Trapped Aura"] = {
1255151,
},
["Raggio Maligno"] = {
1255152,
1261439,
1278899,
},
["Uscita dal Riepilogo"] = {
1255153,
},
["Uscita dal Recupero"] = {
1255154,
1255155,
},
["Vertical Beam Cosmetic"] = {
1255157,
},
["Sazio di Vuoto"] = {
1255158,
},
["Prototipo Meccanico Pantera MK-0"] = {
1255159,
},
["Fonte delle Ombre"] = {
1255161,
1255167,
1255172,
1255444,
},
["Orb Visual [DNT]"] = {
1255162,
},
["Orb Transform [DNT]"] = {
1255163,
1255188,
1255189,
1255190,
1255191,
},
["Curvatura Temporale"] = {
1255166,
},
["Sventagliata Esplosiva"] = {
1255170,
1255171,
1255174,
},
["Prototipo d'Acciaio Pantera MK-0"] = {
1255179,
},
["Pipistrello Appeso"] = {
1255182,
},
["[dnt] Fettered Domanaar Dies"] = {
1255185,
},
["Marcia di Bellamy"] = {
1255193,
},
["Testi Rubati"] = {
1255197,
},
["Richiamo Dragofalco"] = {
1255202,
1255206,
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
["Tempesta d'Ossidiana"] = {
1255218,
},
["Mucchio di Testi Rubati"] = {
1255219,
1255220,
},
["Housing Decor Placeholder"] = {
1255221,
},
["Trappola dell'Arena"] = {
1255225,
},
["[DNT] Winter Veil Power Up"] = {
1255232,
1256135,
1262135,
},
["[DNT] Immune to Charging Thornmaw"] = {
1255233,
},
["Impatto Bacca"] = {
1255234,
},
["[DNT] On Jump Passenger Aura"] = {
1255236,
1277951,
},
["Dragofalco Invocafiamme"] = {
1255237,
1255239,
},
["[DNT] Bee Hive"] = {
1255238,
},
["Draco Fatuo della Scintilla Stellare"] = {
1255246,
},
["Teletrasporto: Caverne di Maisara"] = {
1255247,
},
["Impostazione Mappa Chiave del Potere: Caverne di Maisara"] = {
1255252,
},
["[DNT] Remove On Jump Auras"] = {
1255263,
},
["Dominatore Stirpevile Vilderiso"] = {
1255264,
},
["Fiamme Incendiarie"] = {
1255267,
},
["Catch Up - Return (DNT)"] = {
1255272,
1255273,
},
["[DNT] 1 Hen"] = {
1255274,
},
["[DNT] 2 Hen"] = {
1255275,
},
["[DNT] 3 Hen"] = {
1255276,
},
["Essenza Legata ad Aln"] = {
1255277,
1255460,
},
["Groviglio di Viticci Vibranti"] = {
1255278,
1255296,
1255333,
1255357,
1255367,
},
["Conversazione Prima Ancora"] = {
1255280,
1255281,
1255282,
},
["Sfregio Radioso"] = {
1255310,
1255389,
1257746,
1277597,
},
["Bacca di Fiume"] = {
1255331,
},
["Dono della Fioritura"] = {
1255332,
},
["[DNT] - Destroy Items"] = {
1255342,
},
["[DNT]Arakkoa Chakram Weapon Aura"] = {
1255355,
},
["AI Brain - Generic - Spell Visual: Submerge w/ Delay (Hufton)"] = {
1255356,
1286856,
},
["[DNT] Trap Disarmed"] = {
1255364,
},
["Impostazione Mappa Chiave del Potere: Fossa di Saron"] = {
1255365,
},
["Teletrasporto: Fossa di Saron"] = {
1255366,
},
["Trasporto Portabene"] = {
1255369,
1255670,
},
["{DNT} Teleport to Anduin"] = {
1255381,
},
["Teletrasporto: Punta del Nexus Xenas"] = {
1255391,
},
["12.0.5 Event - Prop Hunt - Furniture - In Scenario"] = {
1255395,
},
["Impostazione Mappa Chiave del Potere: Punta del Nexus Xenas"] = {
1255396,
},
["Immunità al Controllo"] = {
1255397,
},
["Rilascio Portabene"] = {
1255398,
1255400,
1255401,
1255405,
1255406,
1255407,
1255409,
},
["Intruglio Brutale della Guarigione dei Combattenti"] = {
1255411,
},
["[DNT] Mecha Chicken Boost"] = {
1255412,
},
["Canalizzazione d'Essenza"] = {
1255417,
},
["12.0.5 Event - Prop Hunt - Furniture - NOT Walking"] = {
1255422,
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
["Teletrasporto: Terrazza dei Magisteri"] = {
1255433,
},
["Evocazione: Veicolo Balista"] = {
1255435,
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
["Martello Zelante"] = {
1255452,
},
["Oscurità Inquieta"] = {
1255454,
1255455,
1255457,
},
["Falcolupo Vilderiso"] = {
1255456,
},
["Disco dell'Arcimago Vilderiso"] = {
1255463,
},
["[DNT]Spawn anim"] = {
1255464,
},
["Giustizia Imminente"] = {
1255466,
1255468,
1255469,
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
["Raggruppamento in Stormo"] = {
1255483,
1255668,
1255832,
1255833,
1255835,
1255836,
1255837,
},
["Summon Voidwalkers [DNT]"] = {
1255486,
1255487,
1255488,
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
["Rotolaneve"] = {
1255498,
},
["Kill Credit and Cancel Scene [DNT]"] = {
1255502,
},
["Minaccia Opprimente"] = {
1255527,
1255528,
},
["[DNT] Jewelry Equipped"] = {
1255532,
},
["[DNT] Horde - Kun Lai - Climbing Gear"] = {
1255534,
},
["Incantamento Incompleto dello Studente"] = {
1255535,
1255542,
1255545,
},
["[DNT] Horde - Kun Lai - Collectable Items"] = {
1255536,
},
["[DNT] Horde - Kun Lai - Starter Handhold"] = {
1255537,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Roar & Cower (Hufton)"] = {
1255538,
},
["[DNT] Alliance - Kun Lai - Climbing Gear"] = {
1255539,
},
["[DNT] Alliance - Kun Lai - Collectable Items"] = {
1255540,
},
["[DNT] Alliance - Kun Lai - Starter Handhold"] = {
1255541,
},
["Proiezione di Fiamma"] = {
1255547,
},
["[DNT] PDE Reset"] = {
1255548,
},
["Quaderno di Note per Lancio d'Incantesimi"] = {
1255549,
1255551,
1255552,
},
["Testo Antico Copiato"] = {
1255553,
1255554,
1255589,
1255590,
},
["[DNT] Thornmaw Path Marker"] = {
1255555,
},
["Esecutore"] = {
1255559,
},
["Tempesta del Crociato"] = {
1255567,
},
["Intermezzo 1"] = {
1255568,
1255571,
},
["Intermezzo 2"] = {
1255572,
1255573,
},
["Intermezzo 3"] = {
1255574,
1255575,
},
["Vuoto Attanagliante"] = {
1255579,
1255680,
1255683,
},
["Imposizione della Notte"] = {
1255580,
1255581,
1255582,
1255583,
1320932,
},
["Nullaeus"] = {
1255592,
1255593,
},
["Sbarramento Ombrale"] = {
1255594,
1255624,
},
["Esperimento Alchemico Studentesco"] = {
1255596,
1255597,
1255598,
},
["Alba Radiosa"] = {
1255622,
1255623,
1255627,
},
["Residuo Spettrale"] = {
1255629,
},
["Saggezza Infinita di Moratari"] = {
1255630,
},
["[DNT] Cosmetic - Diver Suit"] = {
1255631,
},
["[DNT] Summon Domanaar Brute"] = {
1255664,
},
["Cosmetic - Void Teleport Away [DNT]"] = {
1255667,
},
["Passo Spinato"] = {
1255669,
1255673,
1255674,
1255675,
1255676,
1255748,
1318772,
},
["Portale: Marcia dell'Infinito"] = {
1255679,
1285065,
1285069,
},
["12.0 Delves - DevouringHost - Voidwhisperer: Submerge (Hufton)"] = {
1255682,
},
["Protocollo di Violenza"] = {
1255685,
},
["[DNT] Voidlust - Guarantee next kill"] = {
1255686,
},
["Protocollo di Sostentamento"] = {
1255687,
},
["Protocollo di Predazione"] = {
1255688,
},
["[DNT] Massive Smash"] = {
1255689,
},
["Sollevazione Cristallina"] = {
1255690,
1255693,
1255695,
1255698,
},
["[DNT] Health Aura - Set to X"] = {
1255694,
},
["Catch Up - TWW - Abandon Wrapper 3 (DNT)"] = {
1255696,
},
["Potenziamento del Globo del Vuoto"] = {
1255697,
1255908,
1255909,
1257210,
1257211,
1257213,
},
["In Alto gli Scudi"] = {
1255702,
1271432,
},
["Tramonto"] = {
1255713,
1260279,
1302705,
1302726,
1302727,
1302728,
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
["Radiosità Rovente"] = {
1255738,
1255739,
1258599,
1258603,
1258606,
1273071,
1273072,
1273073,
1276639,
1278092,
},
["Manifestazione di Mezzanotte"] = {
1255763,
1258744,
1259275,
},
["Possesso Pesce Infilzato"] = {
1255769,
},
["Falce Vilderisa del Distruttore"] = {
1255777,
},
["[DNT] Arcantina Location Aura"] = {
1255778,
},
["[DNT] On Jump Rocket Chicken"] = {
1255780,
},
["[DNT] Remove On Jump Rocket Chicken"] = {
1255781,
},
["Chiave dell'Arcantina"] = {
1255786,
1255801,
1255802,
1258080,
1258081,
1265364,
},
["Push Rogue Ring [DNT]"] = {
1255792,
1255913,
},
["Push Smuggler Ring [DNT]"] = {
1255794,
1255912,
},
["Push Soothsayer Ring [DNT]"] = {
1255796,
1255914,
},
["[DNT] 11.2.5 - Sound - Rostrum Mount - Panthera - Aura Test"] = {
1255799,
},
["Pietrasole Radiosa"] = {
1255804,
1255947,
},
["Nuclei Energizzati"] = {
1255807,
1255812,
1255818,
},
["[DNT] Orb Pondering"] = {
1255808,
},
["[DNT] Maintain Door Barrier"] = {
1255810,
1255811,
1255815,
1324184,
},
["[DNT] Rocket Chicken Holder"] = {
1255813,
},
["[DNT] On Jump Rocket Aura"] = {
1255814,
},
["Raggio Nullo"] = {
1255819,
1255822,
},
["Channel Fel [DNT]"] = {
1255820,
},
["[DNT]Sun Talon Visual Channel"] = {
1255829,
},
["Lame Corrotte del Re Caduto"] = {
1255831,
},
["Carry Fel Basket [DNT]"] = {
1255834,
},
["Putrescente"] = {
1255844,
},
["Catch Up - TWW - Abandon Wrapper 2 (DNT)"] = {
1255847,
},
["Catch Up - TWW - Abandon Wrapper 1 (DNT)"] = {
1255848,
},
["Catch Up - TWW - Abandon Wrapper 4 (DNT)"] = {
1255849,
},
["Stanato"] = {
1255850,
},
["Portale della Singolarità"] = {
1255852,
},
["Bruciatura Alardente"] = {
1255853,
1255856,
1255857,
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
["Missile Cosmico"] = {
1255879,
},
["Poltiglia Richiamata"] = {
1255880,
},
["Lost (DNT)"] = {
1255882,
},
["Raggio Ombrale"] = {
1255884,
1255885,
1269935,
1269936,
},
["Guscio dell'Oblio"] = {
1255886,
},
["Apparizione Vuoto Apparizione Portale"] = {
1255890,
},
["Dissoluzione nel Raggio"] = {
1255892,
1255910,
1255915,
1258162,
},
["Devozione Oscura"] = {
1255893,
1255896,
1256352,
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
["[DNT]Wind Beam"] = {
1255927,
},
["[DNT] Wind Orb"] = {
1255928,
},
["[DNT]Sun Beam"] = {
1255929,
},
["Concentrazione sul Bersaglio"] = {
1255930,
},
["Attivazione Uccisione"] = {
1255940,
},
["[DNT] Mecha Chicken Returned"] = {
1255948,
},
["[DNT] Chicken Passenger Ping (turn-in)"] = {
1255958,
},
["[DNT] Hen Holder Cleanup"] = {
1255959,
},
["[DNT] Chains Visual"] = {
1255963,
},
["[DNT] Chicken Jump Charge"] = {
1255965,
},
["Ricordo di Gelo"] = {
1255967,
},
["Falce del Distruttore"] = {
1255968,
1255977,
},
["TWW Lost Teleport - Dalaran (DNT)"] = {
1255970,
},
["Tocco!"] = {
1255972,
},
["Prop Hunt - Furniture - Found"] = {
1255974,
},
["[DNT] Death Explosion"] = {
1255980,
},
["TWW Lost Teleport - Khaz Algar Beach (DNT)"] = {
1255981,
},
["Remove Lost (DNT)"] = {
1255982,
},
["TWW Lost Teleport - Dornogal (DNT)"] = {
1255983,
},
["Districazione Radici"] = {
1255985,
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
["TWW Lost Teleport - Ringing Deeps (DNT)"] = {
1255999,
},
["Sortita del Muro d'Ombra"] = {
1256007,
},
["Spirito Inflessibile"] = {
1256016,
},
["Zona del Nulla Periodico"] = {
1256017,
1257329,
},
["[DNT] Kafanated Flier - Aura Removals"] = {
1256018,
},
["[DNT] Kafanated Gryphon - Summon 01"] = {
1256019,
},
["[DNT] Kafanated Gryphon - Maintain Summons 01"] = {
1256020,
},
["Zelo Avventato"] = {
1256021,
1256540,
},
["TWW Lost Teleport - Hallowfall (DNT)"] = {
1256023,
},
["[DNT] Kafanated Gryphon - Summon 02"] = {
1256024,
},
["[DNT] Kafanated Gryphon - Maintain Summons 02"] = {
1256025,
},
["Potere Terrificante"] = {
1256027,
1293726,
},
["[DNT] Tank Visual"] = {
1256028,
},
["Visioni Incombenti"] = {
1256031,
},
["Riserva di Fiato - Riduzione di X"] = {
1256033,
},
["Riserva di Fiato - Riduzione di 5"] = {
1256036,
},
["Vuoto Nullo"] = {
1256040,
},
["[DNT] Barrel Roll Aura"] = {
1256046,
},
["Distorsione del Tempo"] = {
1256048,
},
["Carnefice Risorto"] = {
1256049,
},
["Trappola: Sabbie del Tempo"] = {
1256050,
},
["Buco del Vuoto"] = {
1256051,
1256131,
1256160,
1256162,
1256164,
1256165,
1256167,
},
["Scatto Fotografico"] = {
1256054,
},
["Max Falcon Furtiva con Teleobiettivo 90"] = {
1256056,
1256057,
1269952,
},
["Sbudellamento Squarciante"] = {
1256059,
1260754,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Interact (Hufton)"] = {
1256060,
},
["[DNT] Player Count Threshold 01"] = {
1256062,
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
["[DNT] Player Count Threshold 02"] = {
1256067,
},
["[DNT] Player Count Threshold 03"] = {
1256068,
},
["[DNT] Player Count Threshold 04"] = {
1256069,
},
["[DNT] Player Count Threshold 05"] = {
1256070,
},
["Finale Corda d'Arpione"] = {
1256071,
1256098,
},
["[DNT] Player Count Threshold 01 - Cancel"] = {
1256072,
},
["[DNT] Player Count Threshold 02 - Cancel"] = {
1256073,
},
["[DNT] Player Count Threshold 03 - Cancel"] = {
1256074,
},
["[DNT] Player Count Threshold 04 - Cancel"] = {
1256075,
},
["[DNT] Player Count Threshold 05 - Cancel"] = {
1256076,
},
["General Trigger 1 [DNT]"] = {
1256077,
},
["Wagon Explode - Instakill [DNT]"] = {
1256080,
},
["Simbolo delle Terretetre"] = {
1256081,
},
["Ping Camera Spot (DNT)"] = {
1256085,
},
["Dummy - Vehicle Alive [DNT]"] = {
1256087,
},
["Apparizione Mucchio di Oggetti"] = {
1256089,
},
["TWW Lost Teleport - Azj'kahet: The Reckoning (DNT)"] = {
1256090,
},
["[DNT] Score - Catch Rating"] = {
1256091,
},
["TWW Lost Teleport - Azj'kahet: Weaver's Lair (DNT)"] = {
1256092,
},
["Annientamento del Velo d'Ombra"] = {
1256093,
1256107,
1256108,
1256747,
1256764,
1256766,
1256777,
1289670,
},
["[DNT] Panther Mount - Goblin - Helm - Flames"] = {
1256096,
},
["Prosciugamento di Potere"] = {
1256097,
},
["[DNT] Panther Mount - Goblin - Audio"] = {
1256101,
},
["[DNT] Panther Mount - Goblin - Saddle - Flames"] = {
1256102,
},
["[DNT] Panther Mount - Goblin - Saddle - Coils"] = {
1256103,
},
["[DNT] Panther Mount - Goblin - Saddle - Amp"] = {
1256104,
},
["TWW Lost Teleport - Hallowfall Scenario Start (DNT)"] = {
1256109,
},
["Illusione: Vilspacco"] = {
1256110,
},
["Dolcetto Delizioso"] = {
1256111,
},
["Diver - CANCEL/RESET Points"] = {
1256113,
},
["[DNT] Panther Mount - Iron Horde - Audio"] = {
1256117,
},
["[DNT] Panther Mount - Iron Horde - Nape - Flames"] = {
1256120,
},
["[DNT] Panther Mount - Iron Horde - Saddle - Engine"] = {
1256122,
},
["{DNT} Teleport to Rookery Quest"] = {
1256123,
},
["Pensare a Mangiare"] = {
1256127,
},
["Reset Custom Data [DNT]"] = {
1256129,
},
["Presenza Glaciale"] = {
1256134,
},
["Sit + Hold Coffee [DNT]"] = {
1256137,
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
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Destroy (Hufton)"] = {
1256163,
},
["Aspetto Intimidatorio"] = {
1256169,
},
["Impulso Eccentromagico"] = {
1256171,
1266042,
},
["Rabbia Ombrosa"] = {
1256174,
1256180,
},
["12.0.5 Event - Prop Hunt - Hider - Exit"] = {
1256175,
},
["[DNT] Energize Glorp"] = {
1256176,
},
["[DNT] Gloopness"] = {
1256177,
},
["Conclusione dell'Immersione"] = {
1256190,
1256191,
1256211,
1259738,
1276961,
},
["Contorno Focalizzatore della Linea di Faglia"] = {
1256195,
},
["Moto"] = {
1256196,
},
["[DNT] Mark 11.2 Chapter 2 pre rep buff completion"] = {
1256199,
},
["[DNT] Mark 11.2 Chapter 4 pre rep buff completion"] = {
1256200,
},
["[DNT] Fixup - Grant K'aresh Rep"] = {
1256202,
},
["Diver - CANCEL AURAS"] = {
1256203,
},
["Prop Hunt - Get Furniture - Dining Chair"] = {
1256206,
},
["Installazione Focalizzatore della Linea di Faglia"] = {
1256207,
},
["[DNT] Wound Cosmetic 01"] = {
1256209,
},
["Trasporto Focalizzatore della Linea di Faglia"] = {
1256212,
},
["[dnt] 12.0 Z4 - Local 05 - Q02 - Quest complete"] = {
1256213,
},
["[DNT] WV- Cannot Damage Tree"] = {
1256215,
},
["Uscita - Richiesta di Conferma"] = {
1256221,
},
["Riserva di Fiato - Aumento di X"] = {
1256226,
},
["Brace del Sole"] = {
1256237,
1256244,
1256271,
1256315,
},
["Ick e Krick"] = {
1256246,
},
["[DNT] Port to K'aresh"] = {
1256249,
1271987,
1282167,
1282168,
},
["[DNT] Harbinger Conversation"] = {
1256250,
},
["[DNT] Harbinger Cover"] = {
1256251,
},
["[DNT] Harbinger Delay"] = {
1256252,
},
["[DNT] Mark 11.2 Chapter 1 pre rep buff completion"] = {
1256253,
},
["[DNT] Mark 11.2 Chapter 3 pre rep buff completion"] = {
1256254,
},
["Trasporto di Saronite"] = {
1256255,
},
["Barriera Rituale"] = {
1256261,
1289227,
1289228,
1289626,
},
["{DNT} Teleport to Kill A Queen"] = {
1256262,
},
["[DNT] Spawn Present Stealer"] = {
1256263,
},
["[DNT]  About the Radiant Song Conversation"] = {
1256264,
},
["[DNT] Spawn Present Stealer Jump Loc"] = {
1256265,
},
["TWW Lost Teleport - Undermine Start (DNT)"] = {
1256266,
},
["Perforazione Empia"] = {
1256267,
1256323,
1256327,
},
["[DNT] Accept Quest Credit - Legion Remix - Death Knight Optional Recruit Accept Cover"] = {
1256269,
},
["Veleno Letale"] = {
1256273,
1297338,
1297422,
1315732,
},
["[DNT] Present - Shader"] = {
1256274,
},
["TWW Lost Teleport - K'aresh Start (DNT)"] = {
1256275,
},
["Regalo Rubato Recuperato"] = {
1256277,
1272280,
},
["[DNT] Present - Player Returning - Interact"] = {
1256284,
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
["Abbraccio della Fine"] = {
1256294,
1256309,
},
["Accelerazione di Massa"] = {
1256295,
},
["Sovrainfuso"] = {
1256299,
},
["Vildetonazione Massiccia"] = {
1256300,
},
["Meteora Caduta dal Vuoto"] = {
1256303,
1256304,
1256305,
1256306,
1266127,
},
["[DNT] Completed Home Purchase"] = {
1256314,
},
["Nullonda"] = {
1256317,
1256318,
1256629,
},
["[DNT] Dropping Berries"] = {
1256321,
},
["[DNT] Spawn Stolen Red Present"] = {
1256326,
},
["[DNT] Present - Cannot Spawn More Enemies"] = {
1256328,
},
["Rilascio Bacca"] = {
1256329,
},
["Exit Exile's Reach (DNT)"] = {
1256330,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["Negromanzia"] = {
1256333,
1256385,
},
["Apparizione Bacca"] = {
1256335,
},
["[DNT] Talking Head: Scenario C4 S1"] = {
1256337,
},
["[DNT] Init Objective"] = {
1256339,
},
["[DNT]  Post echoes of compassion/Pre-Rookery Conversation"] = {
1256343,
},
["[DNT] Talking Head: Scenario C5 S1"] = {
1256346,
},
["[DNT] Post Rookery Nerubian attack conversation"] = {
1256347,
},
["[DNT] Test Knockback"] = {
1256348,
1256349,
},
["[DNT] Talking Head: Scenario C3 S1"] = {
1256350,
},
["Vacuità del Vuoto"] = {
1256351,
1280086,
},
["Devastatore del Mondo"] = {
1256353,
1256616,
1256617,
1256618,
1256619,
1266123,
},
["Eruzione Non Morta"] = {
1256354,
1256356,
1256357,
1256378,
1256381,
1256382,
1256383,
},
["Assalto Implodente"] = {
1256355,
1280087,
},
["[DNT] To Taelloch"] = {
1256361,
},
["[DNT] Next Move/Find the Foreman"] = {
1256362,
},
["[DNT] Highspeakers Secret/Into the Machine"] = {
1256363,
},
["Squarcio Irregolare"] = {
1256366,
},
["[DNT] Kill Credit for Flier Riding"] = {
1256373,
},
["[DNT] Kill Credit for Yak Riding"] = {
1256374,
},
["[DNT] Kill Credit for Lost Luckydos"] = {
1256375,
},
["[DNT] Overkafanated Flier - Override"] = {
1256376,
},
["Pixiu Propizio"] = {
1256380,
},
["Bagnato di Luce"] = {
1256384,
},
["Strappo Mortale"] = {
1256388,
1312082,
},
["Raggio delle Catene"] = {
1256390,
},
["Uovo Eterno"] = {
1256391,
},
["Sigillatura della Fenditura"] = {
1256395,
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
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_L.wmo to storage"] = {
1256402,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_S.wmo to storage"] = {
1256403,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01.m2 to storage"] = {
1256404,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01_NoCloth.m2 to storage"] = {
1256405,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Tall01.m2 to storage"] = {
1256406,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_CrystalBall01.m2 to storage"] = {
1256407,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingBanner03.m2 to storage"] = {
1256408,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 to storage"] = {
1256409,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet03_Small.m2 to storage"] = {
1256410,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_Pillar.wmo - DO NOT USE - unfinished"] = {
1256411,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L.wmo - DO NOT USE - unfinished"] = {
1256412,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01.m2 to storage"] = {
1256413,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_S.wmo - DO NOT USE - unfinished"] = {
1256414,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 to storage"] = {
1256415,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L_Arch.wmo - DO NOT USE - unfinished"] = {
1256416,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus03.m2 to storage"] = {
1256417,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1256418,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf02.m2 to storage"] = {
1256419,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1256420,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2 to storage"] = {
1256421,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2 to storage"] = {
1256422,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2 to storage"] = {
1256423,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2 to storage"] = {
1256424,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01.m2 to storage"] = {
1256425,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus01.m2 to storage"] = {
1256426,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2 to storage"] = {
1256427,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus02.m2 to storage"] = {
1256428,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2 to storage"] = {
1256429,
},
["Raccolta Panca Ricoperta Elegante"] = {
1256430,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2 to storage"] = {
1256431,
},
["Raccolta Panca Intagliata Elegante"] = {
1256432,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Chair_Dining_Medium01.m2 to storage"] = {
1256433,
},
["Raccolta Libreria Elfica Maestosa"] = {
1256434,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone04.m2 to storage"] = {
1256435,
},
["Raccolta Replica della Speranza del Cielo"] = {
1256436,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2 to storage"] = {
1256437,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Decor_HangingBanner03.m2"] = {
1256438,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone02.m2 to storage"] = {
1256439,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 - DUPLICATE do not use"] = {
1256440,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone03.m2 to storage"] = {
1256441,
},
["Raccolta Drappi di Lunargenta Legati"] = {
1256442,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Desk01.m2 to storage"] = {
1256443,
},
["Raccolta Fontana di Veldiradice"] = {
1256444,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Short01.m2 to storage"] = {
1256445,
},
["Add [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2 to storage"] = {
1256446,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 - DUPLICATE do not use"] = {
1256447,
},
["Raccolta Coperchio del Sarcofago degli Amani Dissotterrato"] = {
1256448,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Exterior01.m2 to storage"] = {
1256449,
},
["Raccolta Mensola degli Haranir Legato col Cuoio"] = {
1256450,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_IncenseBurner01.m2 to storage"] = {
1256451,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2"] = {
1256452,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Chair01.m2 to storage"] = {
1256453,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2"] = {
1256454,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 to storage"] = {
1256455,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2"] = {
1256456,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 to storage"] = {
1256457,
},
["Balzo Spinoso"] = {
1256458,
1256510,
1259110,
1289606,
1289607,
1289608,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2"] = {
1256459,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2 to storage"] = {
1256460,
},
["Raccolta Baccello Radiceo"] = {
1256461,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 to storage"] = {
1256462,
},
["Raccolta Sarcofago Maledetto dal Rituale"] = {
1256463,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 to storage"] = {
1256464,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2"] = {
1256465,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 to storage"] = {
1256466,
},
["Raccolta Base del Sarcofago degli Amani Dissotterrato"] = {
1256467,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 to storage"] = {
1256468,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2"] = {
1256469,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2 to storage"] = {
1256470,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2"] = {
1256471,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_MagicalItem01.m2 to storage"] = {
1256472,
},
["Raccolta Sedia Foderata Elegante Piccola"] = {
1256473,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2 to storage"] = {
1256474,
},
["Raccolta Lapide dei Sin'dorei Magistrale"] = {
1256475,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost02.m2 to storage"] = {
1256476,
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
["SL Timewalking Marker"] = {
1256509,
1256517,
},
["Comunicazione d'Ombra"] = {
1256512,
1256592,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["Lacerazione Logorante"] = {
1256519,
1256527,
},
["Bombola Usata del Sommozzatore"] = {
1256521,
},
["Maledizione dell'Esitazione"] = {
1256526,
},
["Lamento Dirompente"] = {
1256528,
},
["[DNT] To Mereldar"] = {
1256529,
},
["[DNT] Pre Rise of the Reckoning"] = {
1256532,
},
["Shadowlands Timewalking Marker"] = {
1256534,
},
["[DNT] to the Weaver's lair conversation"] = {
1256536,
},
["[DNT] back to Dornegal conversation"] = {
1256541,
},
["[dnt] artist loop - painting actively"] = {
1256542,
},
["Parte di Gigante di Carne"] = {
1256545,
1256585,
},
["Dardo Benedetto dalla Luce"] = {
1256546,
1256559,
},
["Separazione della Carne"] = {
1256553,
1256560,
},
["Collasso della Materia"] = {
1256555,
1256580,
},
["Torreggiante"] = {
1256567,
1256568,
1256569,
1256570,
1256571,
1256578,
1256582,
1256583,
},
["Succo Rinfrescante"] = {
1256575,
},
["Sacrificio Proibito"] = {
1256576,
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
["[DNT] Boss Weapon"] = {
1256627,
},
["Scatto Minaccioso"] = {
1256630,
},
["Kill Credit: Defenses Placed (DNT)"] = {
1256632,
},
["Contendente Tuktuk"] = {
1256637,
},
["Contendente Ziny"] = {
1256639,
},
["Perforazione Vampirica"] = {
1256640,
1297863,
},
["Contendente Brakko"] = {
1256642,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["Cacciatore Fasico Cobalto"] = {
1256677,
},
["[DNT] Beckon Chicken-holding player"] = {
1256679,
},
["[DNT] Chicken Turn-In Ping"] = {
1256680,
},
["Tempesta di Aln"] = {
1256681,
1256684,
},
["Consumatore di Campioni"] = {
1256685,
},
["Roccia Perpetua"] = {
1256686,
},
["Divoramento Arcano"] = {
1256691,
1256693,
},
["Ritrovamento Legname"] = {
1256697,
},
["[DNT] Timerunner's Might"] = {
1256699,
},
["12.0.5 Event - Prop Hunt - Location Bunny - Put a controller here!"] = {
1256700,
},
["[DNT] Legion Remix Dungeon Start"] = {
1256701,
},
["[DNT] Cancel Delivery Aura"] = {
1256715,
},
["[DNT] Void Assaults - System - Major Attack Eligible"] = {
1256718,
1292148,
1298074,
},
["[DNT] Pre Boardroom Cinematic"] = {
1256719,
},
["[DNT] Post Boardroom Cinematic"] = {
1256720,
},
["[DNT]Paladins Full Energy (165 sec)"] = {
1256722,
},
["Lancio Thrall"] = {
1256723,
1256725,
1256726,
1256735,
},
["[DNT] To K'aresh Conversation"] = {
1256724,
},
["[DNT] To Reshii Ribbons Conversation"] = {
1256728,
},
["DNT - Kill Credit"] = {
1256731,
},
["[DNT] More Reshii Ribbons Conversation"] = {
1256733,
},
["Pronto a Lavorare!"] = {
1256736,
},
["Agonia Risonante"] = {
1256737,
},
["Orario Evento - Calcolo nello Script"] = {
1256738,
1256767,
},
["Reset Custom Hunt [DNT]"] = {
1256742,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["Affondo Omicida"] = {
1256749,
1256757,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Waiting Room"] = {
1256752,
},
["[DNT] Like a Knife Through Aether Conversation"] = {
1256756,
},
["[DNT] Epilogue Conversation"] = {
1256768,
},
["Potenziamento Angoscia"] = {
1256771,
1256776,
1270993,
1270995,
},
["[DNT] Tree A - Present Marker"] = {
1256789,
},
["Vestigia Melmosa del Dio Mai Sognato"] = {
1256790,
},
["Template - Trinket - Use"] = {
1256791,
},
["[DNT] Present - Returned - Reward"] = {
1256794,
},
["Benedizione di Aln'sharan"] = {
1256798,
},
["Dono di Aln'sharan"] = {
1256801,
},
["[DNT] Present - Present Stealer - Visual"] = {
1256803,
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
["[DNT] Carry Lightwood"] = {
1256812,
},
["[DNT] Summon Dragonhawk Vehicle"] = {
1256815,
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
["Teleport - String ID [DNT]"] = {
1256840,
},
["[DNT] Berserker Control Metal"] = {
1256847,
1279132,
},
["[DNT] Domanaar Shackles"] = {
1256848,
},
["Nodo Trasporto: Sacrario Solestinto"] = {
1256854,
},
["Celere"] = {
1256859,
1269651,
},
["Focus Dissolvente"] = {
1256860,
1269649,
},
["Salto Dissolvente"] = {
1256861,
1256885,
1269650,
},
["Freccia Antimagia"] = {
1256862,
1257283,
1269652,
},
["Sentinella Meccanica"] = {
1256863,
1269654,
},
["Vicino ad Arredamento Stanato"] = {
1256866,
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
["[DNT] Event End"] = {
1256877,
},
["[DNT] Spec Changed"] = {
1256879,
},
["Sfinimento Agonizzante"] = {
1256881,
1257015,
1257016,
1261028,
1261030,
},
["Fiamma Dissolvente"] = {
1256882,
},
["Template - Trinket - Passive Cover"] = {
1256889,
},
["Nebbia Discordante"] = {
1256890,
},
["Ira Celestiale"] = {
1256894,
},
["Sguardo dell'Alniveggente"] = {
1256896,
},
["Cassa Sigillata"] = {
1256898,
},
["[DNT] Void Portal Visuals"] = {
1256902,
},
["[DNT] Void Fissure - Periodic Summon Aura"] = {
1256920,
},
["Sovraccarico di Scintinucleo"] = {
1256921,
1257053,
1257126,
1276209,
},
["[DNT] Void Fissure - Summon Creature"] = {
1256923,
},
["Fianchi Esposti"] = {
1256938,
},
["Player Leap [DNT]"] = {
1256954,
},
["Arcane Leap [DNT]"] = {
1256960,
},
["[DNT] Void Fissure - Cancel Summoning Aura"] = {
1256994,
},
["Consegna Cassa!"] = {
1256997,
},
["[DNT] Disable AI Brain"] = {
1256998,
},
["[DNT] Enable AI Brain"] = {
1256999,
},
["Shadow Leap [DNT]"] = {
1257000,
},
["[DNT] Yak Destination Spell Visuals"] = {
1257003,
},
["Artista Ferito"] = {
1257004,
1257096,
},
["[DNT] Riding Yak - Destination Reached"] = {
1257005,
},
["[DNT] Bubble Attack Target Finder (DELETE ME)"] = {
1257008,
},
["Prop Hunt - Get Furniture - Blood Elf Chair"] = {
1257009,
},
["Prop Hunt - Get Furniture - Armillary Chair"] = {
1257012,
},
["Corruzione del Chiarolegno"] = {
1257054,
},
["Avvoltoio Funesto"] = {
1257058,
},
["Condotto di Scintinucleo"] = {
1257063,
1265319,
},
["Splendore del Virtuoso"] = {
1257064,
1257066,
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
["Venom Weapons [DNT]"] = {
1257076,
},
["Raccolta Cassa di Legno Robusta Aperta"] = {
1257077,
},
["Picco di Scintinucleo"] = {
1257078,
1257079,
1257091,
1262499,
1265332,
1265334,
1284664,
},
["Avvoltoio Convalescente"] = {
1257081,
},
["Scarico Fuso"] = {
1257084,
1257086,
},
["Miasma Consumante"] = {
1257085,
1257087,
1258202,
1272102,
},
["Onda Necrotica"] = {
1257088,
},
["[DNT]Throw Meat"] = {
1257089,
},
["Miasma Persistente"] = {
1257093,
1258192,
1276611,
},
["Uccisione Confermata"] = {
1257095,
},
["Empty Tray [DNT]"] = {
1257098,
},
["Scossa Erratica"] = {
1257099,
1257105,
},
["Senso del Circuito"] = {
1257100,
},
["Palla d'Ombra Cupa"] = {
1257104,
1260831,
},
["Anguish [DNT]"] = {
1257111,
},
["[DNT] Mechagon Jump Pad [normal]"] = {
1257131,
},
["[DNT] Mechagon Jump Pad"] = {
1257132,
},
["[DNT] Jump Pad Fire Visual"] = {
1257133,
},
["[DNT] Jump Pad Object Summon"] = {
1257134,
},
["[DNT] Jump Pad Trigger Aura [normal]"] = {
1257135,
},
["[DNT] Spawn Aura"] = {
1257136,
1316732,
1322501,
},
["Patarospo Vile"] = {
1257161,
1257163,
1257164,
},
["Raccolta Portabene"] = {
1257162,
},
["[DNT] Update Luck Stacks"] = {
1257165,
},
["Aggiunta Ricompense Decorative Addio alle armi al Magazzino"] = {
1257166,
},
["Reliquia Sommersa"] = {
1257171,
1257184,
1257185,
},
["[DNT] Summon Drust Native Female"] = {
1257173,
1257205,
},
["[DNT] Summon Drust Realm Monster"] = {
1257174,
1257201,
1321036,
},
["Manifestazione dell'Ombra"] = {
1257175,
1257197,
1318256,
1318258,
1318281,
1321031,
},
["[DNT] Wave Listener Aura"] = {
1257176,
},
["Fregio delle Isole Disperse"] = {
1257179,
},
["Annullamento Fermati un Attimo e Ascolta"] = {
1257182,
},
["[DNT] Summon Maw Shade"] = {
1257194,
1318257,
1318259,
1318282,
1321032,
},
["[DNT] Summon Wicker Man"] = {
1257198,
1318236,
1318240,
1318284,
1321034,
},
["[DNT] Step 04 Wave Aura"] = {
1257199,
},
["Raccolta Creatura"] = {
1257214,
1257269,
1257270,
1282606,
1282607,
},
["Impatto Astrale"] = {
1257216,
1257220,
1257221,
},
["Grosso Magnete"] = {
1257217,
},
["Sfondamento della Porta"] = {
1257218,
1257219,
},
["Canvas Vendor Unlock [DNT]"] = {
1257276,
},
["[DNT] Ride Magnet"] = {
1257281,
},
["[DNT] Health - UIWidget - 0"] = {
1257297,
},
["Oblio dell'Occhio"] = {
1257299,
1257322,
1257327,
1257341,
1262571,
},
["[DNT] Lost a Luckydo"] = {
1257300,
},
["Granulo Radioso"] = {
1257320,
1257323,
1257325,
},
["[DNT] Summon Tome"] = {
1257340,
1257353,
1257649,
1258015,
1267133,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Advance Next Step"] = {
1257342,
},
["Granate dei Micciascura"] = {
1257344,
},
["Granata dei Micciascura"] = {
1257346,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Restart Scenario"] = {
1257347,
},
["[DNT]Tazavesh Entrance Teleport"] = {
1257351,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - End Scenario"] = {
1257352,
},
["Sbarramento di Spine"] = {
1257354,
1257355,
},
["Atrio Ombrale"] = {
1257357,
},
["Channel: Cosmic Void Beam to Target Chest [DNT]"] = {
1257358,
},
["[dnt] Ensnared Elves Reverse Cast - Channeled"] = {
1257360,
},
["12.0.7 Event - Prop Hunt - Label Bunny - Seeking"] = {
1257362,
},
["[DNT] Create Void Fissures - Cosmetic (JTL)"] = {
1257498,
},
["[DNT] Victory Emote"] = {
1257499,
},
["Risucchio Essenza"] = {
1257500,
},
["[DNT] Storm Emote"] = {
1257501,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - Toggle Furniture Stacking"] = {
1257503,
},
["Protezione Cupa"] = {
1257505,
1270079,
1270085,
},
["Kill Credit - Pull Boss (DNT)"] = {
1257507,
},
["Combat Name Override [DNT]"] = {
1257508,
1270689,
},
["Detonazione di Scintinucleo"] = {
1257509,
1257512,
1257521,
1257523,
1257524,
1257526,
1265873,
1265894,
1265895,
},
["Raccolta Cavalletto dell'Artigiano Sin'dorei"] = {
1257513,
},
["[DNT] Debug - Deactivate Dest Conduit (x1)"] = {
1257515,
},
["[dnt] Boss Pull Ping (2) - 50m (DAS)"] = {
1257519,
},
["[dnt] Boss Die or Reset Ping - 50m (DAS)"] = {
1257522,
},
["Detonazionedi Scintinucleo"] = {
1257525,
},
["Fioritura della Foresta"] = {
1257531,
},
["[dnt] Boss Pull Ping Player Trigger (1) (DAS)"] = {
1257532,
},
["[DNT] Petalwing Taxi Interact Cosmetics"] = {
1257534,
},
["Accesso Negato"] = {
1257536,
},
["Accesso Negato!"] = {
1257539,
},
["Varco degli Illidari"] = {
1257547,
},
["Bengala Ombrale"] = {
1257548,
},
["Trappola: Fumo e Specchi"] = {
1257549,
},
["Kill Credit: Portal Summoned (DNT)"] = {
1257550,
},
["Sfide del Ricordo delle Ere"] = {
1257555,
1282312,
},
["Egida Sacrificale"] = {
1257556,
1257587,
1257592,
1257873,
1260820,
1260821,
1260824,
},
["Conversazione con Li Li"] = {
1257558,
1259855,
1285459,
1285944,
1286039,
},
["Vuoto Soppresso"] = {
1257562,
1284950,
},
["Portal: Argus [DNT]"] = {
1257564,
},
["Astuzia Divina"] = {
1257567,
1257595,
1257601,
1257613,
1257687,
1268596,
1278137,
1278138,
},
["[DNT] Clone With  Name"] = {
1257571,
},
["Fiammata del Vuoto"] = {
1257572,
1257573,
1257578,
1257583,
1257646,
},
["Potenziato dal Vuoto"] = {
1257582,
},
["Estrazione dell'Abbondanza Artigianale"] = {
1257589,
},
["Segnale Promozionale di Midnight"] = {
1257590,
},
["[DNT] Summon Summoner"] = {
1257591,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["Morte in Faccia"] = {
1257600,
},
["Schianto del Crepuscolo"] = {
1257609,
1257637,
1260827,
1260829,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["Globuli alla Deriva"] = {
1257651,
1263157,
1273030,
1281393,
1282537,
1309527,
},
["Raffica d'Ombrogelo"] = {
1257653,
},
["12.0.5 Event - Prop Hunt - Player Vehicle - Finder (Seeker) - Choice"] = {
1257656,
},
["Devastazione Impropria"] = {
1257658,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["[DNT] Door VFX, Small"] = {
1257662,
},
["Lacca Astrale del Conquistatore"] = {
1257668,
},
["Smalto Astrale del Conquistatore"] = {
1257669,
},
["Cosmetic - Beam [DNT]"] = {
1257672,
},
["[DNT] Snowroller Buff"] = {
1257683,
},
["Spargifesta"] = {
1257685,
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
["Perso nella Fenditura"] = {
1257694,
1257695,
1257696,
1258078,
},
["Echi Ravvivati - Completamento"] = {
1257702,
},
["Scheggia Scintillante"] = {
1257714,
1257718,
1257725,
1257731,
1257735,
1257794,
1257825,
},
["Bolla Irresistibile"] = {
1257717,
1258038,
1258060,
1259626,
1260012,
1276710,
1284015,
1294159,
},
["KC: Eagle Feather Collected (DNT)"] = {
1257719,
},
["Colpo Brutale"] = {
1257723,
},
["TEST - ABUNDANCE"] = {
1257726,
},
["Mostro Tentolleticante"] = {
1257730,
},
["12.0.7 Event - Prop Hunt - Player Vehicle - Finder - OnEnter"] = {
1257732,
},
["Esplosione della Scheggia"] = {
1257737,
},
["[DNT] Talking Head: Major 01 - Intro"] = {
1257741,
},
["Replica di Exodar"] = {
1257742,
1288866,
},
["Osservazione Prima Cura"] = {
1257744,
},
["Nova di Scintinucleo"] = {
1257748,
1257751,
1257752,
1257754,
},
["[DNT] Non-Player Furniture - Walking"] = {
1257749,
},
["[DNT] Non-Player Furniture - NOT Walking"] = {
1257750,
},
["Erbalismo Artigianale"] = {
1257756,
},
["Sartoria Artigianale"] = {
1257760,
},
["Alchimia Artigianale"] = {
1257761,
},
["Forgiatura Artigianale"] = {
1257762,
},
["Ingegneria Artigianale"] = {
1257763,
},
["[DNT] First Time Home Entry"] = {
1257764,
},
["Gioco dell'Ingrediente - Copertura"] = {
1257765,
},
["[DNT] First Time Home Entry Credit"] = {
1257766,
},
["Conciatura Artigiana"] = {
1257767,
},
["Runografia Artigianale"] = {
1257768,
},
["Oreficeria Artigiana"] = {
1257769,
},
["[DNT]Bubble trigger"] = {
1257773,
},
["Dardi di Halazzi"] = {
1257775,
},
["Dragonflight Catch Up Teleport (DNT)"] = {
1257778,
},
["Mostruosità Carnosa"] = {
1257783,
1257784,
},
["[DNT] First Time Neighborhood Entry Credit"] = {
1257785,
},
["[DNT]Suck the Murloc"] = {
1257793,
},
["[DNT]Fly to bubble"] = {
1257795,
1261307,
},
["Ostentazione di Lunargenta"] = {
1257796,
1259659,
},
["Trappola: Sfera del Vuoto"] = {
1257798,
},
["Ombreggiatura del Vuoto Spettrale"] = {
1257803,
},
["Maleficio d'Isolamento"] = {
1257806,
1257807,
1257813,
},
["Dardo Pesante"] = {
1257815,
},
["Brazier Dance, Big [DNT]"] = {
1257837,
},
["Calpestamento Ancestrale"] = {
1257839,
1257847,
1257853,
1257879,
},
["Torcia della Rimembranza"] = {
1257846,
},
["Effige Maledetta"] = {
1257861,
},
["Hostile Shader [DNT]"] = {
1257865,
},
["[DNT] Choose Trap"] = {
1257866,
},
["Osservazione Seconda Cura"] = {
1257867,
},
["Osservazione Terza Cura"] = {
1257868,
},
["Isteria Esasperante"] = {
1257869,
},
["Posizionamento Urna"] = {
1257872,
},
["Potenziamento d'Ombrofuoco"] = {
1257874,
},
["12.0 Devourer - LLS - Q03 - Credit: Urn Placement [DNT]"] = {
1257876,
},
["Semi Antichi"] = {
1257878,
1257905,
1257906,
1276152,
1276516,
1276517,
},
["Maschera Frantumata"] = {
1257882,
},
["[DNT]Self Vehicle Check"] = {
1257883,
},
["Pestone Ancestrale"] = {
1257895,
1257898,
},
["Apparizione del Dolore"] = {
1257902,
},
["Drink Cover (DNT)"] = {
1257907,
},
["[DNT]How many Murloc inside"] = {
1257909,
},
["[DNT] Profession Check"] = {
1257910,
},
["[DNT]1 Murloc in bubble"] = {
1257911,
},
["[DNT]2 Murloc in bubble"] = {
1257918,
},
["Enmrgl!"] = {
1257926,
},
["Patogeno Ematico"] = {
1257927,
},
["Highlight Surge Forward (DNT)"] = {
1259214,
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
["[DNT] Gold Enemy Stun"] = {
1257934,
},
["[DNT] 12.0 Z2 - Local 08 - Q05 - Bindings Released KC"] = {
1257935,
},
["Banchetto!"] = {
1257937,
1264415,
},
["[DNT] Gold Enemy Flying"] = {
1257938,
},
["[DNT]10 Murloc in bubble"] = {
1257939,
},
["Tormento del Vuoto"] = {
1257940,
},
["Rimozione Infezione Ematica"] = {
1257941,
},
["Tocco dell'Arcimago"] = {
1257942,
1257947,
1257950,
1258036,
1258134,
},
["Vilgolem"] = {
1257949,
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
["Macchia"] = {
1257982,
1257983,
},
["Energia Nascente"] = {
1257984,
},
["Flagello Terrificante"] = {
1257986,
},
["Evocazione: Aquila Ramovile"] = {
1258005,
},
["Cabrata!"] = {
1258010,
},
["[DNT] Runic Binding Visual"] = {
1258012,
},
["{DNT} Teleport to Foundation Hall"] = {
1258013,
},
["Recita delle Parole"] = {
1258014,
1258051,
},
["Benedizione del Loa"] = {
1258017,
},
["[DNT] Accept"] = {
1258022,
},
["Assuefatto al Kafa"] = {
1258023,
},
["Incense Smoke Cloud [DNT]"] = {
1258024,
},
["[DNT]3 Murloc in bubble"] = {
1258025,
},
["[DNT]4 Murloc in bubble"] = {
1258026,
},
["[DNT]5 Murloc in bubble"] = {
1258027,
},
["[DNT]6 Murloc in bubble"] = {
1258028,
},
["Fermati un Attimo"] = {
1258030,
1258037,
1258063,
1277479,
1277521,
1287332,
1287334,
1287635,
1323978,
},
["[DNT]7 Murloc in bubble"] = {
1258031,
},
["[DNT]8 Murloc in bubble"] = {
1258034,
},
["[DNT]9 Murloc in bubble"] = {
1258035,
},
["[DNT] Boss 4 RP - Breath Channel"] = {
1258040,
},
["Assalto dello Sciame"] = {
1258042,
1258052,
},
["[DNT] Boss 4 RP - Missile Area Units"] = {
1258048,
1258056,
},
["Carrying a Fish [DNT]"] = {
1258049,
},
["Portal: Argus to Voidstorm [DNT]"] = {
1258057,
},
["[DNT] Boss 4 RP - Stomp w/FX"] = {
1258061,
},
["War Within Catch Up Teleport Cover (DNT)"] = {
1258062,
},
["[DNT] Kafanated Wyvern - Summon 01"] = {
1258066,
},
["[DNT] Kafanated Wyvern - Maintain Summons 01"] = {
1258067,
},
["[DNT] Kafanated Wyvern - Summon 02"] = {
1258069,
},
["[DNT] Kafanated Wyvern - Maintain Summons 02"] = {
1258070,
},
["Unzione"] = {
1258071,
1283268,
1283272,
},
["Arator Teleport (DNT)"] = {
1258073,
},
["Zelo del Vuoto"] = {
1258074,
},
["[DNT] Wyvern Anim Replacements"] = {
1258075,
},
["Impostazione Valore di Necessità"] = {
1258076,
},
["Profanamento Cadaveri"] = {
1258077,
},
["[DNT] Too Kafa Krazed"] = {
1258083,
},
["Furto dell'Ombra"] = {
1258086,
},
["Ricostruzione Spettrale"] = {
1258092,
1258093,
1258095,
1258096,
1258097,
1258098,
},
["Pezzo di Ghiaccio"] = {
1258099,
},
["[dnt] Runic Locks Bind Idago Right Hand"] = {
1258100,
},
["[DNT] Delay While Moving - 2 sec"] = {
1258101,
},
["[DNT] Delay While Moving - 3 sec"] = {
1258102,
},
["[DNT] Delay While Moving - 1.5 sec"] = {
1258103,
},
["[DNT] Delay While Moving - 2.5 sec"] = {
1258104,
},
["[DNT] Create  Square- Area Area-Trigger"] = {
1258105,
},
["[dnt] Runic Locks Bind Idago Left Hand"] = {
1258107,
},
["Prescelto di Dundun"] = {
1258112,
},
["[dnt] Generic - ArtDualLoop - Neck Down - Looping (DAS)"] = {
1258115,
},
["[DNT]Knockback"] = {
1258116,
},
["[DNT]Tornado cosmic visual"] = {
1258117,
},
["Ognuno per Sé"] = {
1258120,
},
["Housing Teleport (DNT)"] = {
1258123,
1258196,
1263365,
},
["Trappola Scelta: Vuoto"] = {
1258124,
},
["[DNT] WTF JUST END ALREADY"] = {
1258125,
},
["Trappola Scelta: Fumo e Specchi"] = {
1258126,
},
["Trappola Scelta: Sabbia"] = {
1258127,
},
["[DNT][No Visual]All Tornado despawn time"] = {
1258130,
},
["[DNT] Run Script to Pick Trap Delivery"] = {
1258132,
},
["Vento Condensato"] = {
1258140,
},
["[DNT] Send Event - Q0405 Complete"] = {
1258141,
},
["Visualizzazione Avventura Successiva"] = {
1258142,
},
["[DNT] Scale for Arator"] = {
1258143,
},
["Saw Content Tutorial (DNT)"] = {
1258144,
},
["Recensione a Tre Stelle"] = {
1258145,
},
["Recensione a Una Stella"] = {
1258146,
},
["Portale del Terrore"] = {
1258147,
1258157,
1258167,
},
["Chakram del Vento"] = {
1258148,
1258152,
1258160,
},
["Botta!"] = {
1258149,
},
["Iscrizione Circolo del Rituale"] = {
1258151,
1258156,
},
["[DNT] Boss 1 RP Stalker Cosmetics"] = {
1258155,
},
["[DNT] Boss 1 RP Caster Cosmetics"] = {
1258165,
},
["Contusione a Balzo"] = {
1258168,
},
["Contusione con Balzo"] = {
1258173,
},
["Apparizione del Rimorso"] = {
1258175,
},
["Rovi"] = {
1258177,
1258178,
1258179,
1258180,
1285733,
1322044,
1322045,
1322046,
1322047,
1330193,
},
["Decline Offer (DNT)"] = {
1258182,
},
["[DNT] Boss 1 Heavy Cosmetics"] = {
1258183,
},
["Cosmetic - Generic - AttackSpecial"] = {
1258184,
},
["[DNT]Summon LT"] = {
1258185,
1258186,
},
["Apparizione della Perdita"] = {
1258194,
},
["Dummy Spell (DNT)"] = {
1258195,
},
["[DNT]Pop!"] = {
1258198,
},
["[DNT] - Add soup item after delay"] = {
1258203,
1258204,
},
["12.0.5 Event - Prop Hunt - Funiture - Anchor"] = {
1258208,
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
["[DNT]Boss RP Aura"] = {
1258221,
},
["Linea della Cella Centrale"] = {
1258224,
1258225,
},
["Bacchetta Malefica dei Ramovile"] = {
1258230,
1258246,
1258247,
},
["Non di Nuovo"] = {
1258240,
},
["Kill Credit - Remember the Sunwell (NJS)"] = {
1258261,
},
["[DNT] Clean Up Summons"] = {
1258266,
},
["[DNT] Riding Yak - Task Complete"] = {
1258269,
},
["[DNT] Count Loot"] = {
1258271,
},
["Litania dell'Ira Lucecieca"] = {
1258275,
1263721,
1263727,
},
["[DNT] Overkafanated Commands"] = {
1258276,
},
["Planata!"] = {
1258280,
},
["In Alto! In Alto!"] = {
1258281,
},
["Avvitamento!"] = {
1258282,
},
["Faro dell'Ira Lucecieca"] = {
1258283,
1263725,
},
["Raccolta delle Erbe"] = {
1258284,
1258286,
},
["On Endeavor [DNT]"] = {
1258287,
1291589,
1310347,
},
["[DNT] Clear Trap"] = {
1258321,
},
["[DNT] Boss Emote Clear"] = {
1258322,
},
["Modellamento del Metallo"] = {
1258334,
},
["[DNT] Send Event - Q0203 Accepted"] = {
1258335,
},
["Confusore"] = {
1258337,
},
["[DNT] Send Event - Q0203 Complete"] = {
1258341,
},
["Fuga da Durnholde"] = {
1258342,
1260571,
},
["Ricompensa Portabene"] = {
1258346,
},
["Guarigione Abissale"] = {
1258347,
},
["[DNT] Self Ping"] = {
1258348,
},
["Sharpen Blade [DNT]"] = {
1258350,
},
["[DNT] Bonus Event Aura - Giant Node"] = {
1258351,
1258352,
},
["Rimozione Trovatori"] = {
1258353,
},
["[DNT] Puppet Beams"] = {
1258354,
},
["[DNT] Overkafanated Spline 01 - Alliance"] = {
1258355,
},
["[DNT] Overkafanated Spline 02 - Alliance"] = {
1258356,
},
["Evocazione: Uccello Canterino Esca"] = {
1258358,
},
["Lancio Loa"] = {
1258361,
1258363,
1258364,
1258368,
1261186,
1261188,
1261192,
},
["Trappola: Uccello Canterino"] = {
1258362,
},
["[DNT] Tamed - Spline 01"] = {
1258370,
},
["[DNT] Tamed - Spline 02"] = {
1258371,
},
["[DNT] Lil' Exodar Aura Expired"] = {
1258382,
},
["Ritorno alla Fortezza"] = {
1258383,
},
["Infezione Opprimente"] = {
1258385,
},
["Rana Frenetica"] = {
1258386,
1258389,
},
["Maestria: Signore delle Armi"] = {
1258398,
},
["Tocco d'Erba"] = {
1258402,
},
["Aspetto del Ghepardo Migliorato"] = {
1258407,
},
["Restituzione Libri"] = {
1258408,
1258415,
},
["Taglio Tossico"] = {
1258417,
},
["Raccolta Ascia da Taglialegna di Brezza Aguzza"] = {
1258421,
},
["Segnale del Bengala Radioso"] = {
1258422,
},
["Bengala Radioso"] = {
1258423,
1258424,
1258425,
1258427,
},
["Brace Radiosa"] = {
1258426,
},
["Lama del Tormento"] = {
1258432,
1258433,
},
["Freddo Permanente"] = {
1258437,
1283767,
},
["Colpo del Mietitore"] = {
1258438,
},
["Fendente del Flagello del Gelo"] = {
1258439,
1258445,
1282170,
},
["Infusione Necromantica"] = {
1258448,
1259791,
},
["Taglio in Carica"] = {
1258449,
1258450,
1258451,
},
["Vincolo Senzamorte"] = {
1258454,
1258455,
1258456,
1258457,
1277258,
},
["Assalti Marcescenti"] = {
1258458,
1258459,
1262929,
1262930,
},
["Zampata in Balzo"] = {
1258460,
1258461,
1258462,
1258463,
1258464,
},
["Impeto Magmatico"] = {
1258475,
},
["Teletrasporto: Punta della Fondazione"] = {
1258476,
},
["Terrore di Bragomorto"] = {
1258479,
},
["Teletrasporto: Sponde Brezza Aguzza"] = {
1258484,
},
["Aspetto della Tartaruga Migliorato"] = {
1258485,
},
["Stretta di Fangolercio"] = {
1258488,
},
["[dnt] Channel: Shadowlava Beam to Target"] = {
1258491,
},
["Hold Barrel [DNT]"] = {
1258492,
1258497,
},
["Fischio Successivo"] = {
1258493,
1258566,
},
["Aspirazione Indebolente"] = {
1258498,
1260742,
1261329,
},
["Ruggito Gutturale"] = {
1258509,
},
["[DNT]Blind Ping"] = {
1258515,
},
["[DNT]Blind Trigger"] = {
1258516,
},
["[dnt] Lost Revantusk Reverse Cast - Channeled"] = {
1258517,
},
["Detonazione Divorante"] = {
1258521,
1320906,
},
["[DNT] Bloody Explosion"] = {
1258524,
1318456,
},
["Annullamento Primo Soccorso"] = {
1258532,
},
["Diffusore di Vuoto Instabile"] = {
1258535,
},
["Ingresso all'Incursione Pinnacolo del Vuoto in Modalità Storia"] = {
1258536,
},
["Evocazione: Dragoni"] = {
1258537,
},
["Evocazione: Dragone"] = {
1258538,
1258540,
},
["[DNT] Channel: Infuse Area With Shadow"] = {
1258542,
},
["Gioielli Preziosi"] = {
1258544,
},
["[dnt] Channel: Shadow Beam to Target"] = {
1258553,
},
["Do Not use Test"] = {
1258557,
},
["[DNT] Zoom Camera"] = {
1258568,
},
["Celestiale Zoccolo Tonante"] = {
1258573,
},
["Celestiale Tempesta Dorata"] = {
1258574,
},
["[DNT] Vehicle Ping Test"] = {
1258584,
},
["Maleficio Necrotico"] = {
1258590,
1258604,
1258845,
},
["Campo Vincolante"] = {
1258595,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Current Target"] = {
1258600,
},
["Massacro!"] = {
1258601,
1258616,
},
["[dnt] Channel Aura on Self: Hold Elaborate Shadow"] = {
1258607,
},
["Maledizione dell'Ombrogelo"] = {
1258609,
},
["Set: Tenuta Feroce della Gran Guardia del Triumvirato"] = {
1258612,
},
["Respinta Forzata"] = {
1258613,
1292135,
1320887,
},
["Set: Vestiti del Conservatorio Dimenticato"] = {
1258614,
},
["[PH] Attacker Aura - Heating Up - Tree A"] = {
1258615,
},
["Set: Vessillo del Cercaluce di Eredath"] = {
1258617,
},
["Super Irritabile!"] = {
1258618,
1282633,
},
["Encomio della Corte dei Mietitori"] = {
1258627,
},
["Encomio della Caccia Selvaggia"] = {
1258629,
},
["Veleno Vorace"] = {
1258630,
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
["Viticci Squarcianti"] = {
1258639,
1258641,
1258649,
1258663,
1258781,
1258789,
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
["[DNT]Light Infused"] = {
1258664,
},
["Decadimento Letale"] = {
1258667,
},
["Gorghi Vorticanti"] = {
1258668,
1258669,
1258671,
1258673,
1258676,
1258677,
},
["Luce del Crescendo Cosmico"] = {
1258672,
},
["[DNT] Dundun Explodes Enemy"] = {
1258680,
},
["[DNT] Summon Callum"] = {
1258741,
},
["[DNT] Summon Imperia"] = {
1258742,
},
["[DNT] Ping Callum"] = {
1258743,
},
["[DNT] Cancel Summons Aura"] = {
1258745,
},
["Decadimento Spaziale"] = {
1258749,
},
["Esplosione di Sanguisughe"] = {
1258750,
},
["[DNT] Channel: Draw Shadow Missiles from Target"] = {
1258765,
},
["Lanciazucche"] = {
1258778,
1258782,
},
["[DNT] Maintain Anais Summon"] = {
1258790,
},
["[DNT] Summon Anais"] = {
1258792,
},
["Muro d'Odore"] = {
1258794,
},
["Schianto a Tre Teste"] = {
1258797,
1258799,
1264248,
1264249,
1300706,
1300707,
},
["Apprendimento Abilità di Combattimento"] = {
1258800,
1258801,
},
["Rituale del Marchio Infuocato"] = {
1258806,
1258813,
1258823,
1262411,
1262421,
},
["[DNT] Reevaluate Treasure Hunt Criteria"] = {
1258807,
},
["Schiacciamento Gigantesco"] = {
1258808,
1258809,
},
["Pinguini Imperatori Gemelli"] = {
1258810,
1258811,
},
["Torrente della Miseria"] = {
1258817,
1258820,
1258826,
},
["Iscrizione del Vuoto"] = {
1258818,
},
["[DNT] Kill Blingtron Summons"] = {
1258825,
},
["[DNT] Remove Control Metal"] = {
1258828,
1258835,
1258842,
},
["Lame Crudeli"] = {
1258831,
1258833,
},
["Eruzione Rancida"] = {
1258834,
1258839,
},
["[dnt] Death Ping - 30m (DAS)"] = {
1258841,
},
["Ira Fusa"] = {
1258843,
},
["[DNT] Flag Intro"] = {
1258848,
},
["Tè di Fioranima con Solarancia"] = {
1258850,
},
["Assistente P.O.S.T.A."] = {
1258852,
},
["Punizione Torrenziale"] = {
1258853,
},
["[DNT][No visual]Tidepiercer's Rush"] = {
1258857,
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
["[DNT] Hold Head"] = {
1258879,
},
["Rallentamento Necrotico"] = {
1258884,
1258888,
},
["Tenacia di Teldrassil"] = {
1258885,
},
["Sagacia di Nordrassil"] = {
1258886,
},
["Rapidità di Amirdrassil"] = {
1258887,
},
["Forza di Shaladrassil"] = {
1258890,
},
["Maree Pulsanti"] = {
1258894,
1271380,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_EnergyFocus01.m2"] = {
1258896,
},
["[DNT] Conversation event"] = {
1258898,
1283914,
1283915,
1283916,
1283917,
},
["Collasso Tettonico"] = {
1258899,
},
["Raccolta Padiglione Grande di Brezza Aguzza"] = {
1258902,
},
["Furia della Morte"] = {
1258903,
},
["Attingimento dalla Morte"] = {
1258904,
},
["[DNT] Make Taplist Cast Summon"] = {
1258910,
},
["[DNT] Summon Zapgut Gland @ Eel Dest"] = {
1258933,
},
["[DNT] Ping Taplist"] = {
1258934,
1284055,
1289159,
1316939,
},
["Transizione di Fase F2 -> F3"] = {
1258965,
},
["Squartamento Fungino"] = {
1258966,
},
["Aggressione Concentrata"] = {
1258967,
1258968,
1258972,
1272261,
1290575,
1290576,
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
["Cosmetic - ChannelCastOmni Breakable (10.x)"] = {
1258991,
},
["[dnt] Send Missiles at Target - Void Cosmic - WIP - Channeled"] = {
1258993,
},
["12.0 Devourer - LLS - Q05 Failed Portal [DNT]"] = {
1258994,
},
["Volo Afferrante"] = {
1258995,
1258996,
1258997,
1258998,
1259071,
},
["[DNT] Give Totem"] = {
1259000,
1259237,
},
["Spazzata del Raptor"] = {
1259003,
1259017,
1259019,
1262293,
1262343,
1262361,
},
["[DNT] Murloc Wave Heroic"] = {
1259018,
},
["[DNT] Test Spires of Ascension"] = {
1259022,
},
["Evocazione: Fenditura"] = {
1259023,
},
["[DNT] Step"] = {
1259024,
1259084,
1259097,
1265499,
1315750,
1315751,
1315752,
1315753,
1315754,
},
["Trappola: Morte dell'Uccello Canterino"] = {
1259031,
},
["[DNT] Auto Attack Anim"] = {
1259032,
},
["Arco Infernale"] = {
1259047,
},
["Favorito di Kulzi"] = {
1259061,
},
["[DNT] Cast Necromancy Omni"] = {
1259063,
},
["[DNT] Change PDEC"] = {
1259070,
1259423,
1259462,
1286081,
1286083,
},
["[DNT] Test Plaguefall"] = {
1259072,
},
["[DNT] Test Necrotic Wake"] = {
1259074,
},
["[DNT] Test Halls of Atonement"] = {
1259075,
},
["[DNT] Test De Other Side"] = {
1259076,
},
["[DNT] Test Sanguine Depths"] = {
1259077,
},
["[DNT] Make Vulnerable"] = {
1259078,
},
["[DNT] Face Player"] = {
1259079,
},
["[DNT] Activate Object"] = {
1259082,
},
["Frantumazione di Lava"] = {
1259086,
},
["Scossa di Zed!"] = {
1259087,
1259088,
},
["Resa all'Oscurità"] = {
1259090,
1259091,
},
["[DNT]Summon 1"] = {
1259094,
1259098,
},
["[DNT]Summon 3"] = {
1259099,
},
["[DNT]Summon 5"] = {
1259100,
},
["Rito dell'Agonia"] = {
1259102,
},
["Nastri della Follia Cosmica"] = {
1259103,
1259153,
1263475,
},
["Indicatore della Cella"] = {
1259105,
1259106,
1259107,
1259117,
},
["[DNT] Replace Auto Attack"] = {
1259108,
},
["[DNT]Player Update Interaction"] = {
1259114,
},
["[DNT] Alnsight Cosmetic Alpha"] = {
1259121,
},
["Affondo Scheggiaossa"] = {
1259122,
},
["Start Tailoring Missile [DNT]"] = {
1259123,
},
["Esplosione di Spore Primordiali"] = {
1259128,
1259130,
},
["Consegna Regalo!"] = {
1259131,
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
["Trascinamento Fuori dalla Porta"] = {
1259140,
},
["Ultimo Nucleo"] = {
1259144,
},
["Sputo di Piaga"] = {
1259145,
},
["[DNT] Bunny Stacking Aura"] = {
1259150,
1260625,
1282582,
},
["Unstick Ogre (DNT)"] = {
1259151,
},
["Plans (DNT)"] = {
1259152,
},
["Mossa del Mediatore di Sfide"] = {
1259156,
},
["Incartamento Regalo Gioioso"] = {
1259157,
},
["[DNT] Challenge Cancel"] = {
1259159,
},
["[DNT][No Visual]Water Jet"] = {
1259160,
1280320,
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
["[DNT] Control Metal Foozle"] = {
1259177,
1264203,
},
["[DNT] Puppeteered"] = {
1259178,
1260020,
1260054,
1264015,
1264284,
1265083,
},
["[DNT] Q02 A+B Complete"] = {
1259179,
},
["\"Testata\" Ogre"] = {
1259180,
},
["Haranir - Razza Alleata - Nessuna Cavalcatura"] = {
1259181,
},
["Crioscarica"] = {
1259185,
1259187,
1259188,
1259198,
1259199,
1259202,
},
["Destroy Envelope (DNT)"] = {
1259191,
},
["Letto a Nido Draconico"] = {
1259195,
},
["[DNT] Fatal Strike - Knockback"] = {
1259203,
},
["Transizione di Fase F4 Stato Fallito"] = {
1259204,
},
["Criozona"] = {
1259205,
1264695,
},
["Impeto degli Zedini"] = {
1259206,
},
["Attraversamento di Fase"] = {
1259207,
},
["Highlight Whirling Surge (DNT)"] = {
1259208,
},
["Vilrinascita"] = {
1259209,
},
["Evocazione: Globi Sacri"] = {
1259211,
},
["Radiosità Sacra"] = {
1259212,
},
["Highlight Skyward Ascent (DNT)"] = {
1259215,
},
["[DNT] Fatal Strike - Jump Charge"] = {
1259217,
},
["Dardo Divorante"] = {
1259218,
},
["[DNT] Fatal Strike - Jump Charge 02"] = {
1259219,
},
["Recupero delle Teste di Galladin"] = {
1259222,
},
["Guardia Glaciale"] = {
1259223,
},
["Generic - No Healing Passive"] = {
1259224,
},
["Guardia Concentrata"] = {
1259226,
1259254,
1259256,
1259279,
1259288,
1278754,
},
["Scarica Ombrale"] = {
1259227,
},
["Potere Strappato"] = {
1259230,
},
["Tenda del Mercato di Valdrakken"] = {
1259233,
},
["Vuoto Trapelante"] = {
1259239,
1268840,
},
["Tappeto Circolare Draconico"] = {
1259247,
},
["Accesso Fase B"] = {
1259248,
},
["Nella Fase B"] = {
1259249,
},
["[dnt] Boss Pull Ping AoE Ping (DAS)"] = {
1259250,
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
["Nella Fase C"] = {
1259258,
},
["Accesso Fase C"] = {
1259259,
},
["Ferite Infestate dal Vuoto"] = {
1259260,
1259402,
},
["Nella Fase D"] = {
1259261,
},
["Accesso Fase D"] = {
1259262,
},
["Daghetta della Traversa degli Intrighi"] = {
1259264,
1259504,
},
["Colpi Spettrali"] = {
1259270,
1259274,
},
["Arcanocristallo Leggermente Stabilizzato"] = {
1259273,
1259503,
},
["Tonico Curativo d'Emergenza"] = {
1259276,
1259508,
},
["Apertura Scoperta"] = {
1259278,
},
["Fiala del Colpolesto della Traversa degli Intrighi"] = {
1259280,
1259591,
},
["Portal to the Isle of Thunder [DNT]"] = {
1259281,
},
["[DNT] Grant Item"] = {
1259282,
1299787,
},
["Terrore dell'Anima del Mondo"] = {
1259283,
},
["Wind Cast [DNT]"] = {
1259285,
},
["Recupero Lento"] = {
1259287,
},
["Iniezione Cosmica"] = {
1259291,
},
["Sguardo Finale di Vaelgor"] = {
1259293,
},
["[DNT]Vehicle Tracking Aura"] = {
1259295,
1259296,
},
["Globi della Mezzanotte"] = {
1259298,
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
["Tentazione del Calcavarchi"] = {
1259317,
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
["Zona Celestiale"] = {
1259328,
1259329,
},
["[Do Not Use][testing]"] = {
1259331,
},
["[DNT] Ready State Anim"] = {
1259346,
},
["[DNT] Ping Zul'jarra Encounter Complete RP"] = {
1259350,
},
["[DNT] Summon Podlings"] = {
1259358,
},
["Roccia Muschiosa Grande"] = {
1259363,
1259366,
1266200,
},
["Trono Dorato di Valdrakken"] = {
1259369,
},
["[DNT] Transform: Knight Anais"] = {
1259383,
},
["Recinzione di Valdrakken"] = {
1259384,
},
["Palo per Recinzione di Valdrakken"] = {
1259386,
},
["Telescopio di Thaldraszus"] = {
1259404,
},
["Aggiunta Fettina"] = {
1259415,
},
["Soffocamento Avvolgente"] = {
1259418,
1259419,
1259425,
1259426,
},
["[DNT] TESTER SPELL"] = {
1259420,
},
["Letteratura dello Stormo dei Draghi Blu"] = {
1259422,
},
["Aspetto Gelato"] = {
1259424,
},
["Pila di Oggetti Rubati"] = {
1259427,
},
["Set: Vessillo di Piume di Fuoco"] = {
1259428,
},
["Letteratura dello Stormo dei Draghi Rossi"] = {
1259429,
},
["Set: Ali di Drago Fatato"] = {
1259430,
},
["Scia del Predatore"] = {
1259431,
},
["Letteratura dello Stormo dei Draghi Verdi"] = {
1259433,
},
["[DNT] Create Icy Patch"] = {
1259437,
},
["Barile Rinforzato di Valdrakken"] = {
1259441,
},
["Fetta"] = {
1259446,
},
["Salta il Tè"] = {
1259447,
},
["[DNT] Sense Callum"] = {
1259450,
},
["Cassa del Magazzino di Valdrakken"] = {
1259451,
},
["Vittima con Salute Bassa"] = {
1259453,
},
["Pista di Pattinaggio su Ghiaccio"] = {
1259456,
},
["Trovare un'Apertura"] = {
1259457,
},
["Arredamento"] = {
1259458,
},
["Cassa del Magazzino di Valdrakken Lunga"] = {
1259461,
},
["[DNT] Imperia Teleport Away"] = {
1259463,
},
["[DNT] Transform: Void Teleport"] = {
1259464,
},
["Scarica Affinata"] = {
1259465,
},
["Disarmo Trappola"] = {
1259467,
},
["Set: Osservatore Celestiale"] = {
1259468,
},
["[DNT] Mail Countdown"] = {
1259470,
},
["Trappola Riarmata"] = {
1259472,
1259706,
},
["Collezione: Ali del Risveglio"] = {
1259474,
},
["Supplica del Frammento Celeste"] = {
1259475,
1259476,
},
["Azione Rapida"] = {
1259480,
},
["Roulette di Ossa di Drago"] = {
1259481,
},
["Collezione: Guscioborse dei Piccoli Murloc"] = {
1259484,
},
["Centrare l'Obiettivo"] = {
1259485,
1259486,
},
["[PH] Summon Attacker Red (Ice)"] = {
1259490,
},
["Acciaio Guizzante"] = {
1259492,
1259493,
},
["Duellante Esperto"] = {
1259498,
},
["Crescendo di Violenza"] = {
1259499,
},
["Carica Fratturata"] = {
1259500,
},
["Play RTC: CH 1 Q02 Lady Liadrin and Lothemar (RRN) OLD DONT USE"] = {
1259501,
},
["Play RTC: CH 1 Q03 The Snakes Retreat (RRN)"] = {
1259505,
},
["Prop Hunt - Get Furniture - [Planter]"] = {
1259507,
1259509,
},
["Prop Hunt - Get Furniture - [BE Table 06]"] = {
1259510,
},
["Prop Hunt - Get Furniture - [BE Table 01]"] = {
1259511,
},
["Prop Hunt - Get Furniture - [Chest]"] = {
1259512,
},
["Prop Hunt - Get Furniture - [Easel]"] = {
1259513,
},
["Prop Hunt - Get Furniture - [Chair]"] = {
1259514,
},
["Prop Hunt - Get Furniture - [Bench]"] = {
1259515,
1259524,
},
["Prop Hunt - Get Furniture - [Chaise]"] = {
1259516,
},
["Prop Hunt - Get Furniture - [Brazier]"] = {
1259517,
},
["Ombra del Requiem Empireo"] = {
1259518,
1264325,
1268775,
},
["Prop Hunt - Get Furniture - [Beanbag]"] = {
1259519,
},
["Prop Hunt - Get Furniture - [Book Stack]"] = {
1259520,
},
["Prop Hunt - Get Furniture - [Magic Bauble]"] = {
1259521,
},
["Prop Hunt - Get Furniture - [Storage Bag]"] = {
1259522,
},
["Prop Hunt - Get Furniture - [Stool]"] = {
1259523,
},
["Prop Hunt - Get Furniture - [Harp]"] = {
1259525,
},
["Prop Hunt - Get Furniture - [BLANK]"] = {
1259526,
1259527,
1259528,
1259571,
1259572,
1259573,
1259574,
1259575,
1259576,
1259577,
1259578,
1259579,
1259580,
1259581,
1259582,
1259583,
1259584,
1259585,
1259586,
1259587,
1259588,
1259589,
1259590,
1259592,
1259593,
1259594,
1259595,
1259596,
1259597,
1259598,
1259599,
1259600,
1259601,
1259602,
1259603,
1259604,
1259605,
1259606,
1259607,
1259608,
1259609,
1259610,
},
["Prop Hunt - Get Furniture - BE Grapes"] = {
1259529,
},
["Prop Hunt - Get Furniture - BE Wine Flute]"] = {
1259530,
},
["Prop Hunt - Get Furniture - BE Food Platter"] = {
1259531,
},
["Prop Hunt - Get Furniture - BE Dessert Platter"] = {
1259532,
},
["Prop Hunt - Get Furniture - BE Pitcher"] = {
1259533,
},
["Prop Hunt - Get Furniture - BE Bottle"] = {
1259534,
},
["Prop Hunt - Get Furniture - BE Candelabra"] = {
1259535,
},
["Prop Hunt - Get Furniture - BE Candle"] = {
1259536,
},
["Prop Hunt - Get Furniture - [BE Pillow]"] = {
1259537,
},
["Prop Hunt - Get Furniture - [BE Incense Burner]"] = {
1259538,
},
["Prop Hunt - Get Furniture - [BE Lantern]"] = {
1259539,
},
["Prop Hunt - Get Furniture - [BE Hourglass]"] = {
1259540,
},
["Prop Hunt - Get Furniture - [BE Scroll]"] = {
1259541,
},
["Prop Hunt - Get Furniture - [BE Scroll Stack]"] = {
1259542,
},
["Prop Hunt - Get Furniture - [BE Paint Pot]"] = {
1259543,
},
["Prop Hunt - Get Furniture - [BE Barrel]"] = {
1259544,
},
["Prop Hunt - Get Furniture - [BE Storage Jar]"] = {
1259545,
},
["Prop Hunt - Get Furniture - [BE Storage Jar 2]"] = {
1259546,
},
["Prop Hunt - Get Furniture - [BE Sack]"] = {
1259547,
},
["Prop Hunt - Get Furniture - [BE Sundial]"] = {
1259548,
},
["Prop Hunt - Get Furniture - [BE Book Row]"] = {
1259549,
},
["Prop Hunt - Get Furniture - [NB Bottle]"] = {
1259551,
},
["Prop Hunt - Get Furniture - [NB Basket]"] = {
1259552,
},
["Prop Hunt - Get Furniture - [NB Basket 2]"] = {
1259553,
},
["Prop Hunt - Get Furniture - [NB Spellbook 2]"] = {
1259554,
},
["Prop Hunt - Get Furniture - [NB Book Pile]"] = {
1259555,
},
["Prop Hunt - Get Furniture - [NB Candy Jar]"] = {
1259556,
},
["Prop Hunt - Get Furniture - [NB Centerpiece]"] = {
1259557,
},
["Prop Hunt - Get Furniture - [NB Fence Post]"] = {
1259558,
},
["Prop Hunt - Get Furniture - [NB Floor Pillow]"] = {
1259559,
},
["Prop Hunt - Get Furniture - [NB Pastry]"] = {
1259560,
},
["Prop Hunt - Get Furniture - [NB Fruit Basket]"] = {
1259561,
},
["Prop Hunt - Get Furniture - [NB Harp]"] = {
1259562,
},
["Prop Hunt - Get Furniture - [NB Jewelry Box]"] = {
1259563,
},
["Prop Hunt - Get Furniture - [NB Lantern]"] = {
1259564,
},
["Prop Hunt - Get Furniture - [NB Platter]"] = {
1259565,
},
["Prop Hunt - Get Furniture - [NB Scrollbag]"] = {
1259566,
},
["Prop Hunt - Get Furniture - [NB Wine Cask]"] = {
1259567,
},
["Caccia all'Oggetto - Ottenimento Arredamento - [ESSERE la Lampada di Vetro]"] = {
1259568,
},
["Caccia all'Oggetto - Ottenimento Arredamento - [ESSERE il Pentolone da Cucina]"] = {
1259569,
},
["Caccia all'Oggetto - Ottenimento Arredamento - [Cassetta degli Attrezzi Vuota]"] = {
1259570,
},
["Inseguimento Letale"] = {
1259612,
1259613,
1259614,
},
["Espansione Cosmica"] = {
1259616,
1260022,
1260023,
1260075,
},
["Raccolta Guanti del Campione dei Combattenti"] = {
1259617,
},
["Malattia Cosmica"] = {
1259618,
1260033,
},
["Protezione Ingrosssata"] = {
1259620,
},
["Verga della Metamorfosi da Allenamento"] = {
1259625,
},
["[DNT]Bubble of Reclamation"] = {
1259627,
1259628,
1259629,
1261308,
},
["Signore della Piaga Tirannus"] = {
1259634,
},
["Prigioniero Fuggito"] = {
1259637,
},
["[DNT] Magnetic Object Turn-in Self-Ping"] = {
1259639,
},
["[DNT] Magnetic Object Grant Credit"] = {
1259640,
},
["[DNT] Magnetic Object Deposit Visual"] = {
1259643,
},
["Tempeste dell'Anima"] = {
1259651,
1259661,
1259663,
1259664,
1259665,
},
["Arrosto Incredibilmente Reale"] = {
1259654,
},
["Filetto Thalassiano"] = {
1259655,
},
["Frenesia Floreale"] = {
1259660,
},
["Vasca Riscaldata delle Sorgenti dei Macigni"] = {
1259673,
},
["Panca Bullonata Rugginosa"] = {
1259675,
},
["Laceranime"] = {
1259677,
1259682,
1259683,
1259684,
},
["Forziere del Magazzino Tritaruota"] = {
1259681,
},
["Vuoto Vorticante"] = {
1259685,
},
["Cavallo a Molla"] = {
1259687,
},
["Replica della Capsula di Stasi della Macchina del Risveglio"] = {
1259690,
},
["Ingresso nella Realtà"] = {
1259711,
},
["Candeliere a Sospensione di Dornogal"] = {
1259715,
},
["Play RTC: Ch 1 Q08 Zul'jarra Brings Down the Wind (DNT)"] = {
1259717,
},
["Balista Benedetta dal Sole"] = {
1259720,
},
["Stringa di Luci Sfarzose dei Goblin"] = {
1259724,
},
["In Compagnia di Ani"] = {
1259760,
1259763,
},
["Raggiungimento della Cascata con Ani"] = {
1259770,
},
["Replica della Capsula di Perforazione delle Distese Rimbombanti"] = {
1259778,
},
["Cestini del Mercato dei Campi delle Forge"] = {
1259784,
},
["In Sella al Cavallo a Molla"] = {
1259787,
},
["Cedimento dello Scudo"] = {
1259788,
},
["Albero Bruciato"] = {
1259793,
},
["Libreria di Dornogal"] = {
1259796,
},
["Evocazione: Inseguitore Prigioniero"] = {
1259797,
},
["[DNT] Rally the Shadowguard"] = {
1259798,
1259800,
},
["Forziere del Magazzino dell'Idromelificio"] = {
1259805,
},
["Periodic Attack (DNT)"] = {
1259806,
},
["Preparazione Test Atto 1"] = {
1259808,
},
["[DNT] Tree - Alive"] = {
1259809,
},
["Frantumazione Totem"] = {
1259810,
},
["Pestilenza Calcolata"] = {
1259811,
},
["Frenesia Toccata da Aln"] = {
1259814,
1259819,
},
["Frammenti d'Anima Potenti"] = {
1259815,
},
["Tavolo di Borgo Frey"] = {
1259818,
},
["Terreno Disturbato"] = {
1259820,
},
["[DNT]Despawn Timer"] = {
1259828,
},
["[DNT] Summon Pinata"] = {
1259835,
},
["[DNT] Pinata Timer"] = {
1259836,
},
["[DNT] Sling-a-ma-jig Aura Maintain"] = {
1259837,
},
["Semi della Distruzione"] = {
1259838,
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
["Simulacro d'Argento"] = {
1259851,
},
["[DNT] Challenge 01 Tracking"] = {
1259868,
},
["[DNT] Challenge 02 Tracking"] = {
1259871,
},
["[DNT] Challenge 03 Tracking"] = {
1259873,
},
["[DNT] Challenge 04 Tracking"] = {
1259874,
},
["[DNT] Challenge 05 Tracking"] = {
1259875,
},
["[DNT] Challenge 06 Tracking"] = {
1259877,
},
["[DNT] Challenge 07 Tracking"] = {
1259878,
},
["[DNT] Challenge 08 Tracking"] = {
1259879,
},
["[DNT] Challenge 09 Tracking"] = {
1259880,
},
["[DNT] Challenge 10 Tracking"] = {
1259881,
},
["Tamburi Rituali"] = {
1259882,
1259887,
1261451,
1262900,
},
["Succo di Prugna Spinosa"] = {
1259899,
1259901,
1259902,
1259926,
},
["[DNT] Teleport to Zuldazar"] = {
1259916,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["[DNT] Teleport to Zim'Torga"] = {
1259920,
},
["[DNT] Teleport to Har'koa"] = {
1259924,
},
["Channel: Cosmic Void Breath [DNT]"] = {
1259927,
1259929,
1259931,
},
["Channel: Cosmic Void [DNT]"] = {
1259930,
},
["Flauto dei Kaldorei"] = {
1259933,
1259934,
},
["Arcanocristallo Stabile"] = {
1259935,
},
["Acrobazie Arcane"] = {
1259978,
},
["[DNT] Air Control"] = {
1259982,
},
["Trigger Wrathion (DNT)"] = {
1259996,
},
["Gatto Portafortuna"] = {
1259999,
},
["Recinzione degli Algari"] = {
1260005,
},
["Conversazione Culinaria con Ani"] = {
1260006,
},
["Focus Tetro"] = {
1260008,
1260013,
},
["[DNT]Fortune's Waving Cat Expired"] = {
1260009,
},
["Prop Hunt - Player Aura - Player - Detect Hider (Practice)"] = {
1260011,
},
["Raggi Ombrali"] = {
1260015,
1260028,
1260029,
1260030,
1260204,
1266016,
1266017,
1266019,
1266021,
},
["Cheer Ani On EAB - [DNT]"] = {
1260016,
},
["Incoraggiamento per Ani"] = {
1260017,
},
["Contraccolpo del Simulacro"] = {
1260018,
1260019,
},
["Inseguimento Rapidissimo"] = {
1260021,
},
["[DNT][No Visual]Cancel Aura"] = {
1260025,
},
["[DNT] Personal Phase Aura - Mor'duun Fight"] = {
1260032,
},
["Palo per Recinzione degli Algari"] = {
1260044,
},
["[DNT] Level 80 Skip"] = {
1260045,
},
["[DNT] Coiling Suffication - Blocker"] = {
1260047,
},
["[DNT] Stay Awhile Aura"] = {
1260049,
1277522,
1277524,
},
["Poliedro Pentadorato del Professore"] = {
1260050,
},
["[DNT] Phase 1 Skip"] = {
1260051,
},
["Ani Jump [DNT]"] = {
1260056,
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
["[DNT] Netherstorm Horde Dresser"] = {
1260074,
},
["[DNT] Netherstorm Horde Chest"] = {
1260077,
},
["[DNT] Netherstorm Horde Crate"] = {
1260078,
},
["Bocciolo Protetto dalla Luce"] = {
1260084,
1260195,
},
["[DNT]Tidepiercer's Rush"] = {
1260085,
},
["[DNT] Netherstorm Horde Barrel"] = {
1260087,
},
["Cataclisma della Fenditura"] = {
1260088,
1260247,
1263843,
},
["[DNT] Caught Creature - Cosmetic Aura"] = {
1260090,
1294678,
},
["Finestra Ocra Ottagonale"] = {
1260096,
},
["[DNT] Event Delay Push"] = {
1260098,
1260099,
},
["Candelabro di Gundargaz"] = {
1260172,
},
["Potenziamento Instabile"] = {
1260173,
1305774,
},
["[DNT] Drink Potion"] = {
1260211,
1260232,
1265375,
},
["Tappeto Bordato di Dornogal"] = {
1260215,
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
["Protezione di Jaina"] = {
1260225,
1260233,
1260242,
},
["[DNT] Air Control - Brake"] = {
1260231,
},
["Versatilità del Guerrafondaio"] = {
1260237,
},
["Recupero del Monile"] = {
1260239,
},
["Raccolta Guardaroba Nanico Adornato"] = {
1260241,
},
["Idolo Fetido del Dendrobate"] = {
1260244,
1260522,
1260734,
},
["Recupero Forze"] = {
1260245,
1260302,
},
["Distinzione del Guerrafondaio"] = {
1260249,
},
["Riserva di Fiato - Riduzione"] = {
1260252,
1293688,
},
["Riserva di Fiato - Aumento"] = {
1260253,
},
["Polvere d'Abbellimento a Prova di Bomba di Griftah"] = {
1260254,
},
["Libro Mastro Insanguinato dei Senza Corona"] = {
1260257,
1260258,
},
["Fregio Iridescente della Capitana dei Guardaboschi"] = {
1260265,
},
["Tiro Ingannevole Argenteo"] = {
1260266,
},
["Resa Notturna"] = {
1260271,
},
["Ceneri dell'Ispirazione"] = {
1260272,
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
["Paziente Zero"] = {
1260285,
},
["Storia Vissuta da Troll"] = {
1260305,
1261109,
1261150,
1281858,
1281859,
1281860,
},
["Fionda"] = {
1260309,
1260487,
1260575,
},
["Invio Manacite"] = {
1260310,
},
["Invio Vantacite"] = {
1260311,
},
["Dummy - Consume Reagents [DNT]"] = {
1260314,
1260496,
},
["Troppo Pesante da Calciare"] = {
1260315,
},
["Allungamento Elastico!"] = {
1260317,
1260318,
1260486,
1260570,
},
["Poltrona a Sacco di Cavafonda"] = {
1260326,
},
["Tappeto Zebrato"] = {
1260328,
},
["[DNT] Boss Corpse Phase Shift"] = {
1260329,
},
["Piatto di Fruttifiore di Valdrakken"] = {
1260331,
},
["[DNT] Netherstorm Horde Wagon"] = {
1260332,
},
["Piatto di Costolette di Bruffalo"] = {
1260333,
},
["Piatto di Spaghetti al Caramello e Menta"] = {
1260334,
},
["[DNT] Air Control - Forward Nudge"] = {
1260336,
},
["Piatto di Aragosta alla Boralus"] = {
1260337,
},
["Ricalibratore Atomico Disattivato"] = {
1260349,
},
["Mega Bobina Elettromagnetica Gnomesca"] = {
1260352,
},
["Strisciabosco Incontaminato"] = {
1260354,
},
["Eco di Aln'sharan"] = {
1260356,
},
["[DNT] Cancel sit in bench vehicle"] = {
1260357,
},
["Strisciata"] = {
1260358,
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
["Soffio d'Aria"] = {
1260398,
},
["Polmoni Saturi"] = {
1260411,
},
["Sole Artificiale in Miniatura di Meccagon"] = {
1260425,
},
["Superficie!"] = {
1260426,
},
["Taglio Dimensionale"] = {
1260427,
1260448,
1260482,
1260506,
1260513,
1260838,
1260839,
},
["[DNT] Ritual Teleport - Interact"] = {
1260428,
},
["Estorsione Divina"] = {
1260429,
},
["[DNT] Ritual Teleport - Apply Root + Stun"] = {
1260430,
},
["[DNT] Ritual Teleport - Teleport"] = {
1260431,
1260471,
},
["[DNT] Ritual Teleport - Maintain Summon"] = {
1260434,
},
["[DNT] Ritual Teleport - Ride Vehicle, Reverse Cast"] = {
1260435,
},
["[DNT] Ritual Teleport - Ride Vehicle, Aura"] = {
1260436,
},
["[DNT] Ritual Teleport - Summon"] = {
1260442,
},
["[DNT] Ritual Teleport - Cancel All + Teleport"] = {
1260447,
},
["[DNT]Water Higher"] = {
1260457,
},
["Tappeto di Dazar'alor Rosso"] = {
1260458,
},
["Vista Nulla"] = {
1260459,
},
["[DNT] Ritual Teleport - Maintain Vis on Passenger"] = {
1260466,
},
["[DNT] Ritual Teleport - Shortsighted Darkness"] = {
1260467,
},
["[DNT] Ritual Teleport - Cancel All"] = {
1260472,
},
["[DNT] Chisel Bunny Cosmetic"] = {
1260473,
},
["[DNT] Ritual Teleport - Take Chisel, AICast"] = {
1260474,
},
["Arazzo degli Zanchuli"] = {
1260475,
},
["Accettazione del Dono"] = {
1260476,
},
["Ritornomatico di Umbric"] = {
1260477,
},
["[DNT] Sling-a-ma-jig Aura Cancel"] = {
1260479,
},
["[DNT] Fling Enemy Visual"] = {
1260481,
1260488,
1260573,
},
["Seme dei Radicei Verdeggiante"] = {
1260483,
},
["Cronodono"] = {
1260484,
},
["Tamburo Rituale degli Zandalari"] = {
1260485,
},
["Squishable Stompable Aura [DNT]"] = {
1260489,
},
["Lampada Fuocoteschio degli Zandalari"] = {
1260492,
},
["[DNT] Callum Conditional Name"] = {
1260493,
},
["Purple Smoke Bubbly [DNT]"] = {
1260499,
},
["Flag Tracking Quest and Push Loot [DNT]"] = {
1260500,
},
["Maschera Piccola di Bwonsamdi, Loa delle Tombe"] = {
1260501,
},
["Palo per Recinzione di Zuldazar"] = {
1260508,
},
["Fonte dello Spirito"] = {
1260511,
1260565,
1260670,
1260677,
1260680,
},
["[DNT] Teleport to Durnholde"] = {
1260521,
},
["[DNT]Wind Orb Controller"] = {
1260563,
},
["Recinzione di Zuldazar"] = {
1260564,
},
["Assalto del Maleficio"] = {
1260567,
1260744,
},
["Cicli d'Energia"] = {
1260568,
},
["Vento Aspirante"] = {
1260569,
1260572,
1260594,
},
["Tavolo degli Zandalari Dorato"] = {
1260577,
},
["Vigore Negromantico"] = {
1260579,
1260746,
},
["[DNT] Talking Head: Scenario C1 S4"] = {
1260580,
},
["[DNT]Show Energy"] = {
1260582,
},
["Barile di Boralus"] = {
1260583,
},
["Annullamento Impeto Instabile"] = {
1260587,
},
["Unghiata Felina"] = {
1260589,
},
["Piuma Radiosa"] = {
1260592,
1260615,
1265806,
},
["Cassa per Spedizioni dei Marefiero"] = {
1260593,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["Scaffale di Boralus"] = {
1260596,
},
["Schianto Spirituale"] = {
1260597,
},
["Consegna Nevosa!"] = {
1260598,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Leona Returns"] = {
1260613,
},
["Salva di Fuocoincanto"] = {
1260616,
},
["Noncuranza Elevata"] = {
1260619,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Sblocco della Console..."] = {
1260622,
},
["[DNT] Set Worldstate value"] = {
1260623,
},
["Terrorscaglia Ricoperta di Tenebre"] = {
1260627,
1260633,
1263141,
1263332,
},
["Lame delle Anime"] = {
1260628,
},
["[DNT]Wind Gauntlet Off Visual Spell"] = {
1260629,
},
["Alacrità dei Ramovile"] = {
1260631,
},
["Aura Respinta Gnomo"] = {
1260646,
},
["Gnome Punter Knockback Aura 01"] = {
1260649,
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
["[DNT] Teleport to MyPoint"] = {
1260658,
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
["[DNT] Gnome Punter Knockback Aura 02 - Knockback"] = {
1260662,
},
["Raccolta Manichino d'Allenamento di Lunargenta"] = {
1260663,
},
["Raccolta Amuleto dei Troll Purificato"] = {
1260664,
},
["[DNT] Holiday Pole Visual"] = {
1260665,
},
["Creazione Palla di Neve Perfetta"] = {
1260672,
},
["Pirocosmo"] = {
1260673,
},
["Xal'atath"] = {
1260687,
},
["Tritacarne di Brennadam"] = {
1260691,
},
["Stufa dei Sacraonda"] = {
1260692,
},
["Recinzione di Suramar"] = {
1260693,
},
["[DNT] Ritual Circle Drawing - 01"] = {
1260694,
},
["Palo per Recinzione di Suramar"] = {
1260695,
},
["[DNT] Ritual Circle Drawing 01"] = {
1260696,
},
["[DNT] Portal Bunny Cosmetic"] = {
1260697,
},
["Pentolone di Zuppa dei Tauren"] = {
1260698,
},
["Cella di Contenimento di Suramar"] = {
1260700,
},
["Spirito Ren'dorei"] = {
1260702,
},
["(DNT) Summon Valeera For 10 Seconds"] = {
1260703,
},
["Forziere del Magazzino dei Tauren"] = {
1260704,
},
["[DNT] Shadow Chisel"] = {
1260706,
},
["[DNT] Q02ab Accepted"] = {
1260708,
},
["Puntura dei Ramovile"] = {
1260709,
1261658,
},
["Tavolo di Suramar Quadrato Coperto"] = {
1260711,
},
["Ira dell'Oblio"] = {
1260712,
1260714,
1260716,
1260718,
1281728,
1281734,
1281735,
},
["Calcaradici"] = {
1260715,
},
["[DNT] DEV - 12.0 Z2 Campaign NOT Complete"] = {
1260717,
},
["Tavolo del Gioielliere dei Nobili Oscuri"] = {
1260719,
},
["Passo Radicante: Teldrassil"] = {
1260722,
},
["Cassa del Magazzino di Suramar"] = {
1260730,
},
["Cassettone di Suramar"] = {
1260737,
},
["[DNT] Jump Charge, Shadow"] = {
1260739,
},
["[DNT] Jump Charge, Orin"] = {
1260740,
},
["Raccolta Cubo Horadrico di Sanctuarium"] = {
1260747,
},
["Dardi Fetidi"] = {
1260748,
},
["[DNT] Teleport to Deepholme"] = {
1260749,
},
["Brutti Sogni"] = {
1260751,
},
["Bambina Haranir"] = {
1260756,
},
["Finestra di Suramar Oscurata"] = {
1260757,
},
["Bambino Haranir - Rimozione Aura"] = {
1260759,
},
["Arco del Concorrente Thalassiano"] = {
1260760,
},
["Recinzione di Cuoio dei Tauren"] = {
1260762,
},
["Editto del Guardiano"] = {
1260763,
1260826,
1260832,
},
["[DNT] Scene Blocker"] = {
1260764,
},
["Palo per Recinzione dei Tauren"] = {
1260765,
},
["Tracciamento Rune"] = {
1260767,
},
["[DNT] Void Rift Opens"] = {
1260768,
},
["Tenda a Cielo Aperto degli Shal'dorei"] = {
1260769,
},
["Random Choice - Hard [DNT]"] = {
1260772,
},
["Random Choice - Nightmare [DNT]"] = {
1260773,
},
["Tappeto degli Shal'dorei Circolare"] = {
1260774,
},
["Slingshot - Generic"] = {
1260775,
},
["Dentatura dell'Inseguitore"] = {
1260776,
},
["[DNT] Cosmetic - Fake Combat"] = {
1260782,
1260791,
1260804,
1260807,
1260817,
},
["Bolla del Factotum"] = {
1260784,
1260809,
1260815,
},
["RPE - Return (DNT)"] = {
1260794,
},
["Passo Radicante: Amirdrassil"] = {
1260806,
},
["Occhi della Sentinella"] = {
1260810,
},
["[DNT] Void Swirls and Precast Hand"] = {
1260812,
},
["Fine della Luce"] = {
1260816,
1284699,
},
["[DNT] Remove Item - A Tattered Ball"] = {
1260822,
},
["Trappola: Sfera del Vuoto [Originale]"] = {
1260825,
},
["[DNT] 12.0 Dungeon - Windrunner Spire - Sound Squisher"] = {
1260834,
1283555,
1284737,
1286560,
1297944,
1311114,
},
["Dissolve [DNT]"] = {
1260836,
1284983,
1285064,
},
["Pioggia Abissale"] = {
1260837,
1260843,
1260847,
1260849,
1260865,
},
["[DNT] Quest Turn In"] = {
1260840,
1285907,
},
["[DNT] Cosmetic - Loa Dissolve In"] = {
1260844,
1292363,
},
["[DNT] Cosmetic - Loa Dissolve Out"] = {
1260854,
},
["Teleport Hakkar (DNT)"] = {
1260858,
1262419,
},
["[DNT] Cosmetic - Loa Channeling"] = {
1260863,
},
["Marchio del Dragatore Miserabile"] = {
1260864,
},
["Invernodator Extremo"] = {
1260869,
1262048,
},
["Impeto delle Paludi"] = {
1260870,
},
["Scoppio d'Inverno!"] = {
1260871,
1260882,
},
["[DNT] Cosmetic - Mor'duun Dies"] = {
1260872,
1260885,
1285192,
},
["Prop Hunt Power Up Visual: Speed"] = {
1260873,
},
["Catalizzatore Primordiale"] = {
1260874,
1260880,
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
["[DNT] Teleport to Echo Isles"] = {
1260921,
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
["Grado ?"] = {
1260976,
},
["Raccolta Idolo Intagliato di Jan'alai, Loa del Fuoco"] = {
1260978,
},
["Raccolta Calderone degli Amani Ribollente"] = {
1260979,
},
["Summon Add 04"] = {
1260982,
1260983,
},
["Barile di Vino"] = {
1260985,
},
["[DNT] Name and Ranged Weapon Override: Ferocious Pitfighter"] = {
1260986,
},
["Forgia di Rocciafredda"] = {
1260987,
},
["Rastrelliera delle Armi dei Roccianera"] = {
1260988,
},
["[DNT] Infused"] = {
1260989,
},
["Braciere di Segnalazione Ancestrale"] = {
1260990,
},
["Stringa di Luci di Draenetista"] = {
1261008,
},
["Beneficio del Kaiju"] = {
1261009,
},
["Beneficio di Salhadaar"] = {
1261010,
},
["Ventaglio di Spine"] = {
1261011,
1261013,
1261015,
},
["Transizione di Fase Nulla"] = {
1261012,
1295074,
},
["Passo Radicante: Shaladrassil"] = {
1261018,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Untripped (Hufton)"] = {
1261020,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Tripped (Hufton)"] = {
1261021,
},
["Passo Radicante: Nordrassil"] = {
1261022,
},
["Bash Tree (DNT)"] = {
1261024,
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
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Untripped (Hufton)"] = {
1261033,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Tripped (Hufton)"] = {
1261034,
},
["[DNT] Mod Scale + Base"] = {
1261035,
},
["Potere Nauseante"] = {
1261036,
1261038,
},
["[DNT] Remove Item - A Lost Hunting Knife"] = {
1261037,
},
["Curiosità Smarrita"] = {
1261039,
},
["Cacciatrice Haranir"] = {
1261041,
},
["Cacciatore Haranir - Rimozione Aura"] = {
1261042,
},
["Adorazione Incondizionata"] = {
1261043,
1261163,
1261164,
1261172,
1261178,
1261206,
1261207,
1261208,
1261209,
1261210,
1261211,
1261212,
1261213,
1261397,
1261398,
1261399,
1261400,
1261401,
1261402,
1261403,
1261404,
1261405,
1266791,
1266792,
1266793,
1266794,
},
["Cassa per Spedizioni di Legno"] = {
1261045,
},
["Assalti Colossali"] = {
1261049,
1262020,
1262053,
1262059,
1262195,
1262197,
1262199,
},
["Impeto Possente"] = {
1261050,
},
["[DNT] Ramparts are Vulnerable Scene"] = {
1261055,
1284939,
},
["Combo Devastante"] = {
1261056,
1261189,
},
["Logoramento"] = {
1261061,
1261220,
},
["Barile Rinforzato Orchesco"] = {
1261066,
},
["Bacino Draenoriano"] = {
1261071,
},
["Loa Minore"] = {
1261072,
1276972,
},
["Codice Alchemico dei Senza Corona"] = {
1261073,
1261074,
},
["Candeliere di Draenetista"] = {
1261075,
},
["Manuale di Sotterfugi dei Senza Corona"] = {
1261076,
1261077,
},
["Etheric Victory [DNT]"] = {
1261078,
},
["Schegge Infuse"] = {
1261080,
},
["Letto a Castello dei Roccianera"] = {
1261081,
},
["Focus Lucidato"] = {
1261082,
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
["Anziano Haranir"] = {
1261095,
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
["Aiutante Sintonizzato"] = {
1261106,
},
["Anziano Haranir - Rimozione Aura"] = {
1261121,
},
["Branda Orchesca"] = {
1261122,
},
["Anima Avara"] = {
1261147,
1261181,
},
["[DNT] Remove Item - A Rolled-Up Pillow"] = {
1261152,
},
["Razza della Tempesta Accresciuta"] = {
1261155,
},
["[DNT] Gift of the Cycle - Treasure Tracking"] = {
1261157,
},
["Teletrasporto Maestoso"] = {
1261162,
},
["[DNT] Challenge 02 Visual"] = {
1261170,
},
["Gambe Appiccicose"] = {
1261183,
1261184,
},
["[DNT] Cancel Scenes"] = {
1261187,
},
["Cannalunga"] = {
1261193,
1261215,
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
["Globi della Mezzanotte - In Corsa"] = {
1261214,
},
["RP Chat Bubble on Dezco [DNT]"] = {
1261225,
},
["RP Chat Bubble on Faol [DNT]"] = {
1261226,
},
["[DNT] Void Dragon Stomp"] = {
1261228,
},
["Proiettili di Fuocobrado"] = {
1261229,
},
["Tappeto Circolare di Argus"] = {
1261231,
},
["Letto di Karabor"] = {
1261232,
},
["Alambicco dell'Alchimista Pandaren"] = {
1261233,
},
["Camino dei Pandaren"] = {
1261234,
},
["Braciere di Segnalazione dei Pandaren"] = {
1261235,
},
["Pentola di Mezzocolle"] = {
1261236,
},
["Lanterne di Carta a Sospensione"] = {
1261237,
},
["Tavolo di Legno dei Pandaren"] = {
1261238,
},
["Tavolo dei Pandaren Quadrato"] = {
1261239,
},
["Panca del Viandante Fortunato"] = {
1261240,
},
["Libreria del Ramingo della Sapienza"] = {
1261241,
},
["Fontana del Drago del Tempio di Giada"] = {
1261242,
},
["Muro di Pietra dei Pandaren"] = {
1261243,
},
["Paletto di Pietra dei Pandaren"] = {
1261244,
},
["Tenda del Picco della Serenità"] = {
1261245,
},
["Letto del Pandaren Saggio"] = {
1261248,
},
["Tappeto del Girovago Pandaren"] = {
1261250,
},
["Progresso del Portale"] = {
1261252,
},
["Calderone Gilneano"] = {
1261255,
},
["Forcone Gilneano"] = {
1261256,
},
["Risolutore di Problemi Gilneano"] = {
1261258,
},
["Tavolo di Legno Gilneano"] = {
1261259,
},
["Liturgia Oscura"] = {
1261260,
},
["Azionamento dei Mantici"] = {
1261261,
},
["[DNT] Sideras Name Replace"] = {
1261263,
},
["Sedia a Dondolo Gilneana"] = {
1261278,
},
["Spalatura"] = {
1261280,
},
["[dnt] Kifaan Uses Tracking Device"] = {
1261285,
},
["Mensola Gilneana"] = {
1261288,
},
["[DNT]Add 1 murloc to bubble"] = {
1261290,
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
["[DNT] Shadow Chisel Impact"] = {
1261297,
},
["Dragofalco Cremisi"] = {
1261298,
},
["Dragofalco di Cobalto"] = {
1261302,
},
["Candeliere Fumoso"] = {
1261305,
},
["[DNT] Name Override: Mischievous Shadow"] = {
1261311,
},
["Gargelo"] = {
1261312,
},
["Grinfiafina degli Amani"] = {
1261316,
},
["Tenda della Spedizione di Surwich"] = {
1261317,
},
["[DNT] Orin Phase Shift"] = {
1261318,
},
["Conferimento Mandato della Morte Sacra"] = {
1261321,
},
["Zampalesta di Lunargenta Cremisi"] = {
1261322,
},
["Zampalesta Ceruleo"] = {
1261323,
},
["Incudine Runica di Dalaran"] = {
1261327,
},
["[DNT]  Teleport - Red Visual"] = {
1261328,
},
["Olopedana dei Draenei"] = {
1261331,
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
["Portale Cosmico"] = {
1261339,
},
["Olovia dei Draenei"] = {
1261340,
},
["Immersione del Vento Impetuoso"] = {
1261345,
1261346,
},
["Stendardo di Bronzo degli Esiliati"] = {
1261347,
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
["Forbidden Reach Endeavor [DNT]"] = {
1261354,
},
["Orso Benedetto degli Amani"] = {
1261357,
},
["Forgia di Cristallo dei Draenei"] = {
1261359,
},
["Orso da Guerra Ancestrale"] = {
1261360,
},
["Mamma Orsa da Guerra degli Scorzasecca"] = {
1261362,
},
["Sconvolgimento Negromantico"] = {
1261363,
1261366,
1261367,
1261370,
1261371,
},
["[DNT] Challenge 03 Slow"] = {
1261365,
},
["Orso Malefico degli Amani"] = {
1261369,
},
["Eversong Woods Endeavor [DNT]"] = {
1261380,
},
["Incudine da Fabbro dei Draenei"] = {
1261383,
},
["Destriero Scarlatto Abbandonato"] = {
1261391,
},
["[DNT] xxSummon Square Area"] = {
1261394,
},
["Forza da Ghoul"] = {
1261407,
},
["Kun Lai Endeavor [DNT]"] = {
1261410,
},
["Armatura di Anime"] = {
1261414,
},
["[DNT] Challenge 04 Throw Fruit"] = {
1261415,
1261455,
1261456,
1261457,
1261458,
1261654,
1261670,
},
["Mechagon Endeavor [DNT]"] = {
1261417,
},
["[DNT] Cosmetic Aura - Fish Basket"] = {
1261418,
},
["Raffica di Fioritura di Luce"] = {
1261419,
},
["Trophy (DNT)"] = {
1261421,
},
["Faction Override - Alliance to Horde (DNT)"] = {
1261424,
1286351,
},
["Isle of Quel'Danas - Environment Set Default"] = {
1261426,
},
["Isle of Quel'Danas - Environment Set 00"] = {
1261427,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Wand Sheath [DNT]"] = {
1261430,
},
["Isle of Quel'Danas - Environment Set 01"] = {
1261431,
},
["Isle of Quel'Danas - Environment Set 02"] = {
1261432,
},
["[DNT]  Teleport - Green Visual"] = {
1261433,
},
["Isle of Quel'Danas - Environment Set 03"] = {
1261434,
},
["Isle of Quel'Danas - Environment Set 04"] = {
1261435,
},
["[DNT]  Teleport - Orange Visual"] = {
1261441,
},
["Zuppa Buona"] = {
1261445,
},
["[DNT]  Teleport - Purple Visual"] = {
1261447,
},
["Essenza Raffinata"] = {
1261452,
},
["Raccolta Grappoli"] = {
1261453,
},
["[DNT] RP Approach - Clone Attack"] = {
1261454,
1261471,
1261472,
},
["Regno dei Caduti"] = {
1261460,
},
["Area"] = {
1261461,
1261462,
},
["[DNT] Summon Leona Q02"] = {
1261463,
1261464,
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
["Pozione Nera Tappata"] = {
1261495,
},
["[DNT] Channeling Ritual"] = {
1261496,
},
["Candeliere di Forgiascura"] = {
1261497,
},
["Emblema di Forgiardente d'Acciaio"] = {
1261499,
},
["Fuoco da Campo Vuoto di Tirisfal"] = {
1261501,
},
["Letto a Vapore degli Gnomi"] = {
1261504,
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
["Sega da Tavolo dei Ferroscuro"] = {
1261509,
},
["Raccolta Trio di Ciottoli di Ardesia"] = {
1261510,
},
["Raccolta Pietra Miliare di Suramar"] = {
1261511,
},
["Phased (DNT)"] = {
1261512,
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
["[DNT] Clean Up Corpses"] = {
1261519,
},
["Giustizia degli Amani"] = {
1261520,
1261522,
},
["Race Completed [DNT]"] = {
1261521,
},
["Raccolta Struttura del Conciatore di Alto Monte"] = {
1261523,
},
["Raccolta Stendardo dei Corno Celeste"] = {
1261524,
},
["Giudicatore della Luce"] = {
1261525,
},
["[DNT] Race Completed"] = {
1261526,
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
["Artiglieria Vivente"] = {
1261530,
1261532,
1261535,
1261536,
},
["Raccolta Rastrelliera per Pesce della Baia di Baradin"] = {
1261533,
},
["Phase- Never (DNT)"] = {
1261534,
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
["Spezzapietre"] = {
1261540,
1261546,
1261680,
1261966,
1275695,
1277170,
1278276,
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
["Coperchio di Bara di Brill"] = {
1261549,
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
["Morte Sacra"] = {
1261555,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas03.m2"] = {
1261557,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas02.m2"] = {
1261561,
},
["Luce di Moira"] = {
1261563,
},
["Eclissi Ascendenti"] = {
1261564,
1261565,
1261566,
},
["Bara di Brill"] = {
1261572,
},
["[DNT] Teleport - Creature VFX"] = {
1261574,
},
["Aquila Piumavile Maledetta"] = {
1261576,
},
["Convo Start (DNT)"] = {
1261578,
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
["Libreria di Kharanos"] = {
1261587,
},
["Fiato Corto"] = {
1261589,
},
["Faucertola Malvagia"] = {
1261629,
1261648,
},
["Tavolo di Legno di Forgiardente"] = {
1261644,
},
["[DNT] Bubble Cosmetic"] = {
1261649,
},
["Senza Ombra"] = {
1261655,
},
["Lampadario di Forgiardente"] = {
1261659,
},
["Coda per Sito Rituale: Riposo dell'Oratore"] = {
1261662,
},
["Evocazione: Serpente Volante"] = {
1261666,
},
["Lampione di Roccianera"] = {
1261667,
},
["Selvante Bronzeo"] = {
1261668,
},
["Uscita dal Sito Rituale"] = {
1261669,
1265465,
1272259,
1290794,
},
["Aquilon Bronzeo"] = {
1261671,
},
["Tappeto di Pelle d'Orso di Loch Modan"] = {
1261672,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1261675,
},
["Piccolo Carboncino"] = {
1261676,
},
["Insetto Necrofago Bronzeo"] = {
1261677,
},
["[DNT] Lasher Spawn Buff Lockout"] = {
1261678,
},
["Alagreve Bronzeo"] = {
1261681,
},
["Tithe"] = {
1261682,
1333146,
1333161,
1333164,
1333172,
},
["[DNT] Infinite Knowledge"] = {
1261683,
1270148,
},
["[DNT] Interact - Witherbark Boat"] = {
1261685,
},
["[DNT] Teleport Sickness Error Message"] = {
1261686,
},
["Piccola Cenerina"] = {
1261687,
},
["Tappeto dell'Altura degli Anziani"] = {
1261688,
},
["Poltiglia Traboccante"] = {
1261690,
1261705,
1261706,
1261708,
},
["[DNT] Maintain Summon Rope Drop"] = {
1261694,
},
["Stendardo del Distretto dei Nani"] = {
1261695,
},
["Schianto Spettrale"] = {
1261704,
},
["[DNT] Boat Vheicle - Spawn Visual"] = {
1261709,
},
["[DNT] Arcane Rope"] = {
1261711,
},
["[DNT] Tossing"] = {
1261712,
},
["[DNT] Summon Rope Drop"] = {
1261716,
},
["[DNT] Boat Vehicle - Movement"] = {
1261717,
1261786,
},
["Fama con la Corte di Lunargenta"] = {
1261718,
},
["Aggiunta all'Incudine"] = {
1261721,
1266380,
1266399,
1266412,
},
["Segnale a Leona - Voracius Sconfitto"] = {
1261722,
},
["[DNT] Take Shortcut pt 1"] = {
1261725,
},
["[DNT] Take Shortcut pt 2"] = {
1261728,
},
["Set: Conquistatore Rovente"] = {
1261729,
},
["[DNT] Ring Area Trigger"] = {
1261730,
},
["Ossa"] = {
1261760,
},
["[DNT] Take Shortcut pt 3"] = {
1261761,
},
["Direzione Casuale"] = {
1261762,
},
["Raccolta Pubblicità \"Quello Che Hai Sempre Voluto\""] = {
1261767,
},
["Raccolta Set di Pietre Miliari di Suramar"] = {
1261768,
},
["Raffica di Bolle"] = {
1261771,
},
["Poltiglia di Saronite"] = {
1261777,
1261799,
},
["Necroteletrasporto"] = {
1261779,
1261783,
1261788,
1261790,
1280089,
1280124,
1280128,
1299579,
1299590,
1299591,
},
["<DNT> - Obelisk Destroyed Visual"] = {
1261789,
},
["Punta di Lama in Porcellana"] = {
1261796,
1261803,
1261807,
1261822,
1261823,
1261824,
1261826,
1261827,
1261828,
},
["Avvio Zul'aman"] = {
1261798,
},
["[DNT] Event Boundary - Cancel All"] = {
1261801,
1284942,
},
["Vantaggio dell'Altezza"] = {
1261802,
},
["Near Delve [DNT]"] = {
1261805,
},
["Gelo Prosciugante"] = {
1261806,
1261808,
},
["[DNT] Void Orb - Ground Effect - Spawning  (JTL)"] = {
1261814,
},
["Pistola Fantasma"] = {
1261815,
1263765,
1263846,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["Nullonucleo Svelato"] = {
1261831,
},
["Nullonucleo Corrotto"] = {
1261832,
},
["Dentellatura"] = {
1261833,
},
["OnLunkerr Handler (Harpooned!) [DNT]"] = {
1261835,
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
["Inizio ad Harandar"] = {
1261841,
},
["Avvio Tempesta del Vuoto"] = {
1261842,
},
["Criopestone"] = {
1261847,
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
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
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
["Conjure Refreshment - COSMETIC ONLY [DNT]"] = {
1261862,
},
["Occhio di Falco dei Lungopasso"] = {
1261866,
1262336,
1262337,
1262338,
1262339,
1262341,
1262344,
},
["Tre di Fila"] = {
1261869,
},
["Alambicco dell'Alchimista Nerubiano"] = {
1261878,
},
["Attivazione Difesa"] = {
1261879,
1261880,
1261881,
},
["Bottiglia di Elisir del Drago"] = {
1261882,
},
["Stabilizzazione Singolarità"] = {
1261883,
1262599,
},
["[DNT] Stabilize Singularity"] = {
1261884,
1261886,
1261887,
1262608,
},
["Vaso di Valdrakken Verdeggiante"] = {
1261885,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler Summon: Spawn Spell (Hufton)"] = {
1261889,
},
["[DNT] Stabilize Singularity - Cancel All"] = {
1261890,
},
["[DNT] Stabilize Singularity - Cancel All + Teleport"] = {
1261891,
},
["Calderone a Sospensione di Valdrakken"] = {
1261892,
},
["Occhio di Lince del Contrabbandiere"] = {
1261893,
1262294,
1262295,
1262297,
1262298,
1262299,
1262300,
},
["Colpi di Precisione Addizionati"] = {
1261895,
1262056,
1262057,
1262108,
1262109,
1262110,
1262111,
},
["Braciere di Segnalazione di Riposo Alato"] = {
1261896,
},
["[DNT] Maella Attack"] = {
1261897,
},
["Armi Infestate"] = {
1261898,
1261917,
1261928,
1261956,
1261957,
1261959,
1261963,
1278258,
},
["Assistenza del Manufatto"] = {
1261900,
},
["Sacche di Tempesta del Vuoto"] = {
1261902,
},
["[DNT] Flight Ring Visual Only"] = {
1261904,
1264112,
},
["Lama del Vuoto Divorante"] = {
1261906,
1261908,
1261932,
1261934,
1262004,
1262007,
1262168,
1262169,
1262198,
1262395,
},
["Foschia Elettrificata"] = {
1261909,
},
["Avvio Mescolatura Ingredienti"] = {
1261910,
},
["[DNT] Ethereal Gate Attachment (inactive)"] = {
1261912,
},
["Colpi Esplosivi Piombati"] = {
1261913,
1262120,
1262121,
1262123,
1262140,
1262141,
1262142,
1262146,
1262147,
},
["Crioschegge"] = {
1261915,
1261916,
1261921,
},
["Grimorio dei Cinque Stormi"] = {
1261919,
},
["Ingresso nello Spazio Slegato"] = {
1261920,
},
["[DNT] Stabilizing Singularity"] = {
1261922,
1261925,
1262601,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] Ethereal Gate Attachment (active)"] = {
1261926,
},
["[DNT] Player Clone Mod Phase"] = {
1261927,
},
["Bacino dello Scriba Draconico"] = {
1261933,
},
["Uovo di Kaiju"] = {
1261935,
},
["Arazzo dei Cinque Stormi"] = {
1261940,
},
["[DNT] Kill Credit - Item Proxy"] = {
1261942,
},
["Deviazione Alimentazione"] = {
1261944,
},
["B0P, Curatore dei Bum"] = {
1261945,
1261968,
1262512,
},
["Dardo di Richiamo"] = {
1261948,
1262702,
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
["Cono d'Animum Protetto da un Velo"] = {
1261958,
},
["[DNT] Teleport Reset Treasure"] = {
1261960,
},
["Folata di Velocità"] = {
1261961,
},
["[DNT] Speed Buff Cosmetic"] = {
1261962,
},
["[DNT] Cosmetic Anguish Beam"] = {
1261965,
},
["[DNT] Ping Vehicle - Stun"] = {
1261967,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Attack and Knockdown (Hufton)"] = {
1261969,
},
["Fenditura Devastante"] = {
1261970,
1261973,
1261986,
1261987,
},
["M0LL1, Anomalia Atomica"] = {
1261971,
},
["Candele di Sego del Peccato"] = {
1261972,
},
["Abbattimento da Pesce"] = {
1261974,
},
["[DNT] Phase Dive Bunny Area Trigger"] = {
1261975,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Snowroller Table Visual"] = {
1261978,
},
["Pietra del Ritorno Richiamata dalla Luce"] = {
1261979,
},
["Calice Ingioiellato dei Venthyr"] = {
1261980,
},
["Pozza di Meditazione dell'Aspirante"] = {
1261982,
},
["Ombra di Nathreza"] = {
1261984,
1261990,
1261992,
1262710,
},
["[DNT][No visual]Bubble pull bubble"] = {
1261989,
},
["Lancio Petalo di Sangue"] = {
1261991,
},
["Bottiglia d'Animum dei Venthyr"] = {
1261998,
},
["[DNT] Teleport to Nagrand"] = {
1261999,
},
["[DNT] Phase Wading on Remove"] = {
1262000,
},
["[dnt] Arcane Channeling / Precast"] = {
1262003,
},
["Lampada in Bottiglia di Boralus"] = {
1262005,
},
["[DNT]Bubble pull bubble"] = {
1262006,
},
["[DNT] Fear - Periodic"] = {
1262009,
},
["Calderone di Vilsangue Orchesco"] = {
1262011,
},
["[DNT] Cheerbringer Table Visual"] = {
1262012,
},
["Benzina sul Fuoco"] = {
1262017,
1262035,
1262040,
1262159,
},
["Cell Chosen 001"] = {
1262018,
},
["[DNT] Anguish Nova"] = {
1262021,
},
["Sovraccarico Glaciale"] = {
1262022,
1262029,
1262043,
1262098,
1275679,
1275687,
1275801,
1275809,
1275816,
1283835,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["Ira di Nathreza"] = {
1262028,
1278047,
},
["[DNT] Knock Backwards (movement force)"] = {
1262030,
},
["Toast [DNT]"] = {
1262032,
},
["(DNT) Send Event"] = {
1262037,
1263666,
},
["Consegna Extrema!"] = {
1262038,
},
["[DNT] Blaster Power Up"] = {
1262047,
},
["[DNT][No visual]Murloc cancel all aura"] = {
1262052,
},
["Eclissato"] = {
1262055,
},
["Generic Run around and despawn Spell[DNT]"] = {
1262058,
},
["[DNT] Blaster Table Visual"] = {
1262061,
},
["Channel: Arcane Lightning to Target [DNT]"] = {
1262065,
},
["Ketan"] = {
1262066,
1262068,
},
["[DNT] Trap Pickup: Smoke"] = {
1262067,
},
["Collasso del Flusso"] = {
1262074,
1262084,
1262088,
1262089,
1264026,
1264029,
1264037,
1264040,
1264048,
1264134,
},
["Maledizione Coalescente"] = {
1262075,
1262351,
},
["Granata Sacra Rimbalzante"] = {
1262076,
1262077,
1262078,
1262079,
1262080,
1262081,
1262082,
1262396,
1262397,
1262398,
1262400,
1262401,
1262402,
1292874,
},
["Impatto Sacro"] = {
1262083,
1289366,
},
["Evocazione: Anima Disperata"] = {
1262094,
},
["Crescita Maledetta"] = {
1262096,
},
["[DNT] Trap Pickup: Void"] = {
1262099,
},
["[DNT] Trap Pickup: Sand"] = {
1262100,
},
["[DNT] Trap Pickup: Song Bird"] = {
1262101,
},
["Raccolta Trappola della Caccia all'Oggetto: Fumo e Specchi"] = {
1262102,
},
["Raccolta Trappola della Caccia all'Oggetto: Sfera del Vuoto"] = {
1262103,
},
["Aggiunta Petali di Sangue alla Mistura"] = {
1262104,
},
["Raccolta Trappola della Caccia all'Oggetto: Distorsione di Sabbia"] = {
1262106,
},
["Raccolta Trappola della Caccia all'Oggetto: Uccello Canterino"] = {
1262107,
},
["Editto del Tempo Perduto"] = {
1262112,
1262220,
1262380,
1262381,
1262382,
1262383,
1262385,
1262386,
},
["Bombe del Vuoto"] = {
1262115,
1262116,
1262118,
},
["Mescolatura Ingredienti"] = {
1262117,
1262219,
1262225,
},
["Riempimento Borsello con Sabbia"] = {
1262119,
},
["Raccolta Pressa per Kafa di Dalaran"] = {
1262122,
},
["Lancio Fegato"] = {
1262127,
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
["[DNT] Drop Icy Patch"] = {
1262134,
},
["Raccolta Mosaico del Crepuscolo a Scaglie"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["Evaluate Conditions [DNT]"] = {
1262138,
},
["Costellazione Oscura"] = {
1262148,
1266344,
1266353,
1266388,
1266584,
1266586,
1266587,
1271586,
1271777,
1271789,
1271790,
1271794,
1271795,
1276040,
1276041,
1289691,
1289692,
1289693,
1289694,
1289697,
1289698,
1289699,
},
["Spedizione di Bottiglie degli Zandalari"] = {
1262151,
},
["Pozza della Divinazione Stellata"] = {
1262152,
},
["Fontana da Taglio dell'Arcan'dor"] = {
1262154,
},
["[DNT] Ping Vehicle - Speed"] = {
1262155,
},
["[DNT] Stun - Spawn Visual"] = {
1262158,
},
["Risveglio del Caduto"] = {
1262162,
1262165,
1262171,
1262177,
},
["[DNT] Ping Shark - Stun"] = {
1262174,
},
["[DNT] SendEvent: Q02ab Accepted"] = {
1262175,
},
["[DNT] Ping Vehicle - Kill Credit"] = {
1262183,
},
["[DNT] SendEvent: Q03ab Accepted"] = {
1262190,
},
["[dnt] WMO Area Trigger"] = {
1262211,
},
["AttackUnarmed>Dodge [DNT]"] = {
1262213,
},
["[DNT] Mix 2nd Ingredient"] = {
1262221,
},
["[DNT] Mix 3rd  Ingredient"] = {
1262226,
},
["Canalizzazione Energie del Vuoto"] = {
1262235,
},
["Fontana della Guglia della Notte"] = {
1262238,
},
["Resa alla Caccia"] = {
1262251,
1262342,
1266149,
1266158,
},
["Trappola Scelta"] = {
1262254,
},
["Essenza del Vuoto Persistente"] = {
1262255,
1262258,
},
["Apparizione Ragno del Sangue Sciamante"] = {
1262264,
1268729,
1270420,
},
["[DNT] Hold Crystal in Hand"] = {
1262269,
},
["Struttura del Conciatore di Alto Monte"] = {
1262273,
},
["[DNT] Force Demon Creator to Send Event"] = {
1262274,
},
["[DNT] Send Event: Enter Shooting Seat"] = {
1262277,
},
["Pinnacolo del Vuoto Straripante"] = {
1262278,
1262279,
1262282,
1262284,
1262387,
1262388,
1262389,
1262392,
1262393,
1262394,
1315484,
1315485,
1315486,
1315487,
},
["[DNT] Override Name: Hungering Voidwalker"] = {
1262280,
},
["Straripamento"] = {
1262281,
},
["[DNT] Air Control - Double Jump Hover"] = {
1262290,
},
["[DNT] Channeler Cosmetic Spell"] = {
1262292,
},
["Magnitudine Massima"] = {
1262301,
},
["Braciere dei Mogu Intenso"] = {
1262302,
},
["Lampada da Tavolo dei Pandaren"] = {
1262306,
},
["Lampada Fumosa da Terra"] = {
1262308,
},
["[DNT]Despawn Portal"] = {
1262313,
},
["Recipiente del Fuoco del Crepuscolo"] = {
1262318,
},
["Legame Abissale"] = {
1262320,
},
["Furia del Raptor"] = {
1262323,
},
["Svuotamento Cantina"] = {
1262329,
1262765,
1262768,
1263438,
},
["[DNT] Artificer Cosmetic Spell"] = {
1262330,
1276602,
},
["Bottiglia di Vetro di Rovonero"] = {
1262331,
},
["11.2.5 Remix - Legion - Debug/Internal - Stamina Test - Cheat Add Stamina"] = {
1262333,
},
["Lampo di Giada"] = {
1262334,
},
["Mulino a Vento Gilneano Piccolo"] = {
1262340,
},
["[DNT] Air Control Fall Safety"] = {
1262349,
},
["Lampada Fumosa"] = {
1262357,
},
["[DNT] Create Cabbage"] = {
1262366,
},
["Arazzo \"Unità delle Spine\""] = {
1262370,
},
["Highlight Silence (DNT)"] = {
1262371,
},
["[DNT] Teleport to TB"] = {
1262374,
},
["[DNT] Teleport to the Maw"] = {
1262379,
1322719,
},
["Sradicamento Cavolo"] = {
1262403,
},
["Infezione Bizzarra"] = {
1262404,
},
["[DNT] Create Carrot"] = {
1262405,
},
["Districamento del Sogno"] = {
1262406,
},
["Calibrazione Letale"] = {
1262408,
1262409,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Cancel Bot (DNT)"] = {
1262414,
},
["[DNT] Drustvar Quest Start"] = {
1262417,
},
["Scintilla della Radiosità"] = {
1262418,
1270579,
1283429,
},
["[DNT]  Quest Complete"] = {
1262420,
},
["Cell Chosen By Function"] = {
1262426,
},
["Raccolta Banane"] = {
1262430,
},
["Disprezzo di Astalor"] = {
1262431,
},
["Ricerca tra le Banane"] = {
1262432,
1262433,
1262434,
},
["Pece di Fuocobrado"] = {
1262435,
},
["Raccolta Mela di Pino"] = {
1262440,
},
["[DNT] Ping Truffles"] = {
1262443,
},
["Sradicamento Lattuga a Torre"] = {
1262444,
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
["[DNT] Create Lettuce"] = {
1262456,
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
["[DNT] Truffle Mound"] = {
1262461,
},
["Ping Dirt [DNT]"] = {
1262466,
},
["[DNT] Ping Arfus"] = {
1262473,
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
["Catene del Soggiogamento"] = {
1262509,
1262537,
1262541,
1262704,
1277343,
1277345,
},
["Dardo Ombrale"] = {
1262510,
1275583,
},
["Detonazione Orripilante"] = {
1262525,
},
["Potenziamento Abissale"] = {
1262526,
1262527,
},
["[DNT]Transform"] = {
1262531,
},
["[DNT]Aura"] = {
1262538,
},
["[DNT]Jump Charge"] = {
1262539,
1262540,
},
["[DNT] Ping Spar Targets - AICast"] = {
1262543,
},
["[DNT] Stable Area Visual"] = {
1262544,
},
["[DNT] Highlight Enemy"] = {
1262545,
},
["[DNT] Highlight Enemy - Player Aura"] = {
1262546,
},
["Trasporto Spora Bomba"] = {
1262560,
},
["Intensità della Connessione"] = {
1262562,
},
["Dono della Lama"] = {
1262565,
},
["Arco della Tempesta"] = {
1262569,
1262580,
1262586,
1262600,
1262614,
},
["12.0 Delves - Twilights Blade - NPCs Interact - Ad on Aura: CustomSpell04 + Cower (Hufton)"] = {
1262570,
},
["Set: Abiti di Mezzanotte dell'Occultista"] = {
1262572,
},
["Benedizione Cinerea"] = {
1262573,
1267140,
},
["Set: Abiti Azzurri dell'Occultista"] = {
1262576,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1262578,
},
["Ingozzamento"] = {
1262579,
1262581,
1262594,
1262595,
1262637,
1307098,
1307144,
},
["Marchiatura del Signore della Piaga"] = {
1262582,
1262596,
},
["Cell Chosen 002"] = {
1262583,
},
["Set: Abiti Color Seppia dell'Occultista"] = {
1262584,
},
["Set: Abiti Erbosi dell'Occultista"] = {
1262585,
},
["Cancel Highlights (DNT)"] = {
1262587,
},
["Attack1H>Dodge [DNT]"] = {
1262589,
},
["Aura di Allenamento: A Una Mano>Ferita/A Una Mano/Schivata (Più Veloce)"] = {
1262590,
},
["Set: Abiti Nebulosi dell'Occultista"] = {
1262591,
},
["Set: Abiti Profondi dell'Occultista"] = {
1262592,
},
["Evocazione: Cella"] = {
1262597,
1270284,
},
["Scavo della Tomba"] = {
1262598,
1263400,
1276644,
1276645,
1276646,
1276647,
},
["In Posizione"] = {
1262603,
},
["Library [DNT]"] = {
1262606,
},
["[DNT] Untethered Visual"] = {
1262609,
},
["Armi del Muro"] = {
1262610,
},
["Shandaren in Battaglia"] = {
1262612,
},
["Set: Abiti Mimetici dell'Occultista"] = {
1262613,
},
["Set: Abiti Color Mattone dell'Occultista"] = {
1262615,
},
["Highlight Disrupt  (DNT)"] = {
1262620,
},
["Highlight Wind Shear (DNT)"] = {
1262621,
},
["Highlight Mind Freeze (DNT)"] = {
1262622,
},
["Raggio del Nulla"] = {
1262623,
1262651,
1262656,
1262676,
1262688,
1262999,
1263057,
1283856,
},
["Infusione d'Ossa"] = {
1262625,
1276648,
},
["Patarospeto"] = {
1262626,
},
["Poltiglia di Sacca di Uova"] = {
1262627,
},
["Spirito Risvegliante"] = {
1262628,
1263631,
},
["[DNT] Untethered Tether Spawn Visual"] = {
1262631,
},
["Campo Frangibile"] = {
1262632,
1270246,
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
["Tombe Sommarie"] = {
1262646,
1262726,
1263115,
1276640,
},
["Estinzione delle Anime"] = {
1262648,
1262652,
1262663,
1262665,
},
["[DNT] Phase Visuals"] = {
1262657,
},
["Buon Vecchio Morso"] = {
1262658,
},
["Contusione Calmante"] = {
1262660,
1262661,
},
["Testo RP Fenditura del Vuoto"] = {
1262666,
},
["Avatar di Yu'lon"] = {
1262667,
},
["[DNT] Check Auras for Kill Credit"] = {
1262671,
1320865,
},
["Saggezza Fluente"] = {
1262672,
1262682,
},
["[DNT] Set Housing Return Location"] = {
1262673,
},
["Set: Vesti del Danzaradici Hara'ti"] = {
1262677,
},
["Set: Vesti del Guardaradici Hara'ti"] = {
1262685,
},
["Ethereal Prisoners Target Arrow [DNT]"] = {
1262686,
},
["12.0 Delves - Fungarians03 - V01 - Spell Visual: Dizzy (Hufton)"] = {
1262687,
},
["Set: Completo dell'Esploratore Hara'ti"] = {
1262689,
},
["Highlight Counterspell (DNT)"] = {
1262690,
},
["Highlight Kick (DNT)"] = {
1262691,
},
["Highlight Counter Shot (DNT)"] = {
1262692,
},
["Set: Armatura del Guardiano Hara'ti"] = {
1262693,
},
["Highlight Muzzle (DNT)"] = {
1262696,
},
["Highlight Solar Beam (DNT)"] = {
1262698,
},
["Highlight Skull Bash (DNT)"] = {
1262700,
},
["Salva della Fioritura di Luce"] = {
1262705,
1262709,
1262715,
1262716,
1262718,
},
["Highlight Spear Hand Strike (DNT)"] = {
1262706,
},
["Highlight Quell (DNT)"] = {
1262708,
},
["Highlight Pummel  (DNT)"] = {
1262712,
},
["Totem Maledetto"] = {
1262721,
},
["Set: Divisa Cremisi dell'Occultista"] = {
1262725,
},
["[DNT] Domanaar Void Orb Channel"] = {
1262727,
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
["Nutrimento - Annullamento"] = {
1262731,
},
["Set: Divisa Solare dell'Occultista"] = {
1262732,
},
["Eco di Luce Dirompente"] = {
1262736,
},
["Eco di Vuoto Dirompente"] = {
1262737,
},
["Arathi Highlands Warlock Check (DNT)"] = {
1262741,
},
["Detonazione di Brina"] = {
1262742,
1262745,
1262750,
1262772,
1262842,
1263119,
1263597,
1276191,
1276239,
1276511,
},
["Complete Warlock Step (DNT)"] = {
1262748,
},
["Template - Trinket - Stat Effect"] = {
1262752,
},
["Grazia Divina"] = {
1262755,
1262758,
1262760,
1262763,
1262766,
},
["Impeto degli Antichi"] = {
1262756,
},
["Fardello del Nascosto"] = {
1262759,
1262771,
1263134,
},
["Raffica di Barili"] = {
1262764,
},
["Hider Burden - Attracting Attention"] = {
1262767,
1263135,
},
["Highlight Rebuke (DNT)"] = {
1262770,
},
["[DNT] Soothing Mist Held Item Test"] = {
1262780,
},
["Simbolo dell'Occhio dei Maghi"] = {
1262824,
},
["Portale Postale di Stampafischi"] = {
1262825,
},
["[DNT] Defense Position Base"] = {
1262826,
},
["Console Stellare degli Aldor"] = {
1262828,
},
["Tavolo da Lavoro dello Speziale"] = {
1262829,
},
["[DNT] Steward Tees Up Teleport"] = {
1262831,
},
["Cucciolo di Smeraldo"] = {
1262832,
},
["[DNT] Teleport Removal Aura - Cover"] = {
1262833,
},
["Forma Putrida"] = {
1262834,
1262835,
1262838,
},
["Guglia a Spirale Dorata"] = {
1262837,
},
["[DNT] Inquisitive Bee - Self Spawn"] = {
1262839,
},
["Sanguidraco del Gladiatore Galattico"] = {
1262840,
},
["[DNT] Teleport Removal Aura - For Realz"] = {
1262841,
},
["Dualità"] = {
1262843,
},
["Freddo Fuso"] = {
1262844,
},
["Falciata Spirituale"] = {
1262846,
1262848,
1262854,
1262858,
1262903,
1262913,
1262924,
1262927,
1263142,
1263143,
1263144,
1263145,
1263146,
1263147,
1269144,
},
["Pilastro a Spirale del Tuono Azzurro"] = {
1262850,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Sparring (Hufton)"] = {
1262851,
},
["FX - Helpers - VoidSpire - 01 - Pool - Aura - EZ"] = {
1262852,
},
["Inchiostro Virulento"] = {
1262855,
},
["Pozione di Cura Potente"] = {
1262857,
},
["[DNT] Talking Head: Scenario C1 S2"] = {
1262864,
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
["Raggio di Spore"] = {
1262892,
},
["Stand Here Area Trigger Properties Visual [DNT]"] = {
1262893,
},
["Riabilitazione di Brontolo"] = {
1262898,
},
["Coltello da Conciatore di Forgiasole"] = {
1262899,
},
["Riabilitazione di F'liks"] = {
1262904,
},
["Coltello da Scuoiatore di Forgiasole"] = {
1262905,
},
["Riabilitazione di T'omm"] = {
1262906,
},
["Riabilitazione di N'ala"] = {
1262907,
},
["Permanent Feign Death (Lightbloom, Dragonhawk) - COSMETIC AURA ONLY"] = {
1262909,
},
["Set: Vessillo Corrotto del Crociato"] = {
1262915,
},
["Permanent Feign Death (Lightbloom, Lynx) - COSMETIC AURA ONLY"] = {
1262917,
},
["[Do not use][DNT][UX ONLY]Bubble of Reclamation"] = {
1262918,
},
["Piccone di Forgiasole"] = {
1262919,
},
["[Do not use][DNT][UX ONLY]Tidepiercer's Rush"] = {
1262921,
},
["[DNT] Domanaar Tower - Shield Effects + Collision"] = {
1262922,
},
["Do, Figlio di Fi'lo"] = {
1262925,
},
["<DNT> 12.0.5 Sites - Generic - Corrupted Creature Spawn"] = {
1262931,
},
["Disable Initial Beckon [DNT]"] = {
1262932,
1275546,
},
["Enable Initial Beckon [DNT]"] = {
1262933,
1275545,
},
["[dnt] shadow power no stance"] = {
1262936,
},
["Caricamento Potenza"] = {
1262940,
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
["Riavvio dello Scontro"] = {
1262959,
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
["Loa della Guerra"] = {
1262986,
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
["Impulso Putrescente"] = {
1262997,
1263000,
},
["Runa del Fuoco Scatenato"] = {
1263002,
1279599,
1286970,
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
["Dummy - Active [DNT]"] = {
1263028,
1263967,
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
["[DNT] Prop: IsFood"] = {
1263069,
},
["[DNT] Event Boundary - Safe"] = {
1263075,
},
["Pianta Sferzante Estirpata"] = {
1263077,
1263087,
},
["Lincetetra Irritata"] = {
1263081,
},
["Ritrovamento Legname Attivo/Disattivo"] = {
1263084,
},
["Raccolta Totem di Picco del Tuono"] = {
1263085,
},
["Raccolta Idolo Intagliato di Halazzi, Loa della Caccia"] = {
1263088,
},
["Annullamento Sparizione e Mietitura (con Suono)"] = {
1263091,
},
["Richiamo Fungino"] = {
1263092,
1263094,
1263108,
},
["[DNT] Void Orb - Ground Effect - FX (JTL)"] = {
1263097,
},
["Sferzata della Fioritura di Luce"] = {
1263101,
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
["[DNT] Clear Quest Test"] = {
1263116,
},
["Random Conversation (DNT)"] = {
1263117,
},
["Diffusione Verità"] = {
1263118,
},
["Toccato!"] = {
1263120,
1287727,
},
["Disfatta Linfosa"] = {
1263121,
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
["[DNT] Inquisitive Fly Swarm - Self Spawn"] = {
1263139,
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
["[DNT] Void Bait Blocker Aura"] = {
1263233,
},
["Fontana del Forte di Tyr Titanica"] = {
1263237,
},
["Lampione di Selvarden"] = {
1263238,
},
["Barile di Animum dei Kyrian"] = {
1263239,
},
["Cassa da Cattura del Cartello Xy"] = {
1263240,
},
["Tavolo Esagonale degli Alienatori"] = {
1263241,
},
["Impulso di Tamburi"] = {
1263242,
1263279,
1263283,
1263314,
1263340,
},
["Libreria del Cartello Ta"] = {
1263243,
},
["Cuore dello Yak"] = {
1263245,
},
["Cesti a Sospensione di Selvarden"] = {
1263247,
},
["[DNT] Void Bait Extra Button"] = {
1263248,
},
["Fiamme Astrali"] = {
1263250,
},
["[DNT] Pinata Candy Despawn"] = {
1263254,
},
["[DNT] Pinata Candy Loot"] = {
1263258,
},
["[DNT] summon candy"] = {
1263259,
1319832,
},
["Avanguardia Annullamento Nome Sciame Famelico"] = {
1263267,
},
["[DNT] summon candy - Periodic"] = {
1263268,
},
["[DNT] Vanguard Cosmetic Phase"] = {
1263270,
},
["Sbrocco"] = {
1263271,
1263275,
1263281,
},
["Sedia dell'Anima Aspirante"] = {
1263272,
},
["Alloggi"] = {
1263273,
},
["[DNT] Spore Stalker Cosmetics"] = {
1263274,
},
["Cassa del Magazzino Grande di Revendreth"] = {
1263278,
},
["Tomo dei Rituali di Maldraxxus"] = {
1263285,
},
["Set: Wendigo Lanoso"] = {
1263286,
},
["Ispirazione Speranzosa"] = {
1263287,
},
["Santuario dei Silfi della Notte Cavo"] = {
1263293,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Force Choke and Strangle (Hufton)"] = {
1263294,
},
["[DNT] Spawn Check: Population"] = {
1263295,
},
["Vuoto Dirompente"] = {
1263297,
1263304,
},
["[DNT] Murloc Wave"] = {
1263301,
},
["[DNT] Decorating - Disable All the Things - Decor Editor"] = {
1263303,
},
["Difesa Rinforzata"] = {
1263306,
},
["Tappeto di Cuoio Ricucito del Margravio"] = {
1263308,
},
["[DNT]Energy Aura"] = {
1263311,
},
["Cassa di Maldraxxus"] = {
1263313,
},
["Possesso Arma"] = {
1263315,
},
["[DNT] Decorating - Disable All the Things - Room Editor"] = {
1263316,
},
["Vento Risvegliato"] = {
1263318,
},
["Automartello di Dalaran"] = {
1263319,
},
["Pilone d'Individuazione Fallimenti Inefficace"] = {
1263338,
},
["[DNT] Oubliette Cosmetic"] = {
1263341,
},
["Mensole da Esposizione di Dalaran"] = {
1263344,
},
["Assortimento del Gioielliere di Suramar"] = {
1263351,
},
["AI Brain - Twilights Blade - NPCs Interact - Ad on Aura: ChannelCastOmni and Birth (Hufton)"] = {
1263354,
},
["Condanna Imminente"] = {
1263357,
},
["Act 1 - Q05 - Portal to K'aresh [DNT]"] = {
1263359,
},
["Elekk di Peluche Adorato"] = {
1263360,
},
["[DNT]Add Speed Bump"] = {
1263362,
},
["Fuochi Ascendenti"] = {
1263363,
},
["Act 1 - Q05 - Portal to K'aresh - Cast After Teleport [DNT]"] = {
1263366,
},
["3 Vuoto"] = {
1263367,
},
["2 Vuoto"] = {
1263368,
},
["Predatore Mantolume Zampacielo"] = {
1263369,
},
["1 Vuoto"] = {
1263370,
},
["0 Vuoto"] = {
1263371,
},
["Hiding Things (DNT)"] = {
1263379,
1282318,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Stelle Ascendenti"] = {
1263382,
1263401,
},
["Alalacera della Progenie Oscura"] = {
1263384,
},
["Lupino Cremisi"] = {
1263387,
},
["Cell Chosen 003"] = {
1263391,
},
["Cell Chosen 004"] = {
1263392,
},
["Cell Chosen 005"] = {
1263394,
},
["Cell Chosen 006"] = {
1263395,
},
["Cell Chosen 007"] = {
1263396,
},
["Cell Chosen 008"] = {
1263397,
},
["Cell Chosen 009"] = {
1263398,
},
["[DNT] Hold Hammer Aura - Default"] = {
1263404,
},
["[DNT] Hammers On Back Aura - Cosmetic"] = {
1263405,
},
["[DNT] Hold Hammer Aura - Berserker"] = {
1263409,
},
["Gravità Zero"] = {
1263410,
},
["Cosmetic Stabbing [DNT]"] = {
1263411,
},
["[DNT] Hold Hammer Aura - Weak"] = {
1263414,
},
["L'ura"] = {
1263421,
1263426,
1263428,
1263431,
1263433,
1263434,
1275540,
},
["[DNT] Hold Hammer Aura - Cleave"] = {
1263423,
},
["Micro Singolarità"] = {
1263427,
},
["[DNT] Equip Random Hammers"] = {
1263429,
},
["[DNT] Teleport to Teleport Return"] = {
1263439,
},
["Infusione della Presenza del Vespro"] = {
1263446,
1263447,
},
["Gancio Gravitazionale"] = {
1263451,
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
["Piedi Infuocati"] = {
1263476,
1263491,
},
["[DNT] Toss Weapon - Impact on Guards"] = {
1263479,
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
["Bruciatura da Piedi Infuocati"] = {
1263490,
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
["[DNT]Energy Controller"] = {
1263504,
},
["Slancio Fasico"] = {
1263506,
1263509,
1263510,
1263511,
1263512,
1263516,
1263517,
1263518,
1263519,
1263520,
1263521,
1263522,
1277351,
1277352,
1277353,
1277354,
1277355,
1277356,
1280064,
1280065,
1280066,
1280067,
1280070,
1280889,
1284778,
1284790,
1284792,
1284793,
},
["Bomba del Vuoto Potenziata"] = {
1263507,
},
["Nova Ombrale"] = {
1263508,
},
["Aura del Raggio"] = {
1263513,
1263515,
},
["Forza Repulsiva"] = {
1263533,
},
["Vuoto Residuale"] = {
1263540,
1263541,
},
["Infusione del Vuoto di Massa"] = {
1263542,
},
["Kit dell'Alchimista Pandaren"] = {
1263548,
},
["Trivella Elettrificata dei Mogu Ricostruita"] = {
1263551,
},
["[DNT] Forgotten Oubliette - Interact, Increment PDE"] = {
1263552,
1263554,
1263555,
1263556,
1263607,
},
["Rete da Pesca dei Pandaren"] = {
1263553,
},
["[DNT] Forgotten Oubliette - Missile"] = {
1263557,
},
["Globo di Sangue dei San'layn"] = {
1263558,
},
["Recipiente di Piaga della Corona di Ghiaccio"] = {
1263559,
},
["[DNT] Forgotten Oubliette - Feeding Time - Eating Aura"] = {
1263560,
},
["[DNT] Forgotten Oubliette - Feeding Time - Periodic Missile"] = {
1263561,
},
["Panca di Dalaran Argentata"] = {
1263562,
},
["Cartello Stradale di Dalaran"] = {
1263564,
},
["[DNT] Forgotten Oubliette - Feeding Time - Final Meat Missiles"] = {
1263565,
},
["[DNT] Forgotten Oubliette - Feeding Time - Treasure Missile"] = {
1263567,
},
["Libreria dello Studioso di Dalaran"] = {
1263570,
},
["[DNT] Forgotten Oubliette - SendEvent + Blocker"] = {
1263571,
},
["Echi del Passato"] = {
1263572,
},
["Maledizione della Trasformazione"] = {
1263573,
},
["Cassa del Kirin Tor"] = {
1263574,
},
["Paletto di Dalaran"] = {
1263575,
},
["Tavolo di Vetro del Kirin Tor"] = {
1263577,
},
["Player Action React (DNT)"] = {
1263578,
1265011,
},
["Frantumabrina"] = {
1263580,
1263585,
1263588,
1263590,
},
["Crescita di Luce"] = {
1263581,
1263638,
1263645,
1263662,
1277293,
},
["OnGhost Handler (Harpooned Cosmetic!) [DNT]"] = {
1263584,
},
["Ombra Eterea"] = {
1263589,
},
["Botta Potenziante"] = {
1263591,
},
["Sottomissione al Vuoto"] = {
1263601,
1263615,
1284095,
1284096,
},
["Carica Semplice"] = {
1263603,
},
["Lampadario Solare del Kirin Tor"] = {
1263605,
},
["Cosmetic Luminbulb [DNT]"] = {
1263608,
},
["Sacca Postale dei Volvar"] = {
1263613,
},
["Inversione Necromantica"] = {
1263616,
},
["[DNT]Cynosure Bubble"] = {
1263618,
},
["Rituale dell'Assedio Entropico"] = {
1263619,
},
["Stendardo di Dalaran Dorato"] = {
1263620,
},
["Costrizione delle Anime"] = {
1263621,
},
["Cosmosi"] = {
1263623,
1263626,
1263821,
},
["Fenditura dell'Oblio"] = {
1263625,
1282133,
1282134,
1282135,
1282136,
},
["Stendardo con Orizzonte del Kirin Tor"] = {
1263627,
},
["Infiorescenza Zampillante"] = {
1263628,
1271385,
},
["Tappeto del Campo Narache"] = {
1263633,
},
["Zampalesta Spettrale"] = {
1263635,
},
["Rigurgito di Spore"] = {
1263636,
1263637,
1263639,
1263642,
},
["Criobaccello di Forte Tempesta"] = {
1263643,
},
["Seme della Speranza Radiosa"] = {
1263644,
1263652,
1285918,
},
["Seme Leggermente Brillante"] = {
1263648,
},
["Nella Realtà"] = {
1263649,
},
["Piedistallo dell'Oloproiettore dei Draenei"] = {
1263654,
},
["Housing Reaction Debug - Show Table - (STM)"] = {
1263655,
},
["Predatore Invisibile"] = {
1263657,
1263658,
1263660,
},
["Housing Reaction Debug - Erase Table"] = {
1263659,
},
["Trasmittente dei Draenei"] = {
1263663,
},
["Set: Retaggio dell'Isola Errante"] = {
1263665,
1263719,
1272412,
},
["Summon Students [DNT]"] = {
1263668,
1263672,
},
["Drappo degli Esiliati Maestoso"] = {
1263669,
},
["Resa dei Conti del Signore della Piaga"] = {
1263671,
1263691,
1263695,
1263700,
1263701,
},
["[DNT] Sniper Rifle Vehicle - Summon Lysikas"] = {
1263673,
},
["[DNT] Summon Decimus"] = {
1263674,
1263689,
1266804,
1267076,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle, Aura"] = {
1263678,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle Reverse Cast"] = {
1263679,
},
["Spore di Luce"] = {
1263680,
},
["[DNT] Mirror Player"] = {
1263681,
},
["[DNT] Sniper Rifle Vehicle - Maintain Summon"] = {
1263684,
},
["Scalpello"] = {
1263685,
},
["Void Energy [DNT]"] = {
1263686,
1263687,
1263694,
},
["[dnt] Summon spell casting bunny"] = {
1263688,
},
["[DNT] Cancel Decimus Aura"] = {
1263690,
},
["Telaio della Tessitrice dei Draenei"] = {
1263692,
},
["Scelta Lapide"] = {
1263693,
1263749,
1263822,
1263830,
1263833,
1263836,
1263860,
1263862,
1306417,
1306422,
},
["KCtP: Speak to Delegate [DNT]"] = {
1263696,
},
["[DNT] Cosmetic - Loa Avatar Mask"] = {
1263703,
1263705,
1263706,
1263707,
},
["AI Mount Cover [DNT]"] = {
1263708,
},
["[DNT]Cosmic Water Visual"] = {
1263709,
},
["Morso Scindente"] = {
1263710,
},
["Cutscene ZQI - Cleanup [DNT]"] = {
1263712,
},
["Cutscene ZQI - Play [DNT]"] = {
1263713,
},
["Bocciolo della Speranza Radiosa"] = {
1263715,
},
["Inno Discordante"] = {
1263718,
1263722,
1263724,
1263728,
1263731,
1263732,
},
["[DNT] Pickup"] = {
1263734,
},
["Raccolta Melo Autunnale di Elwynn"] = {
1263736,
},
["Raccolta Melo Autunnale di Punta della Fondazione"] = {
1263737,
},
["[DNT] Create Silvermoon Broom"] = {
1263740,
},
["Start Conversation if Condition is True[DNT]"] = {
1263742,
1263758,
},
["Combattimento a Mani Nude"] = {
1263745,
},
["Sciame Radioso"] = {
1263747,
},
["Start Conversation - Send to Q03b [DNT]"] = {
1263748,
},
["Start Conversation - Send to Q05 [DNT]"] = {
1263751,
1263757,
},
["Kill Credit [DNT] SELF"] = {
1263754,
},
["Start Conversation - Send to Q03a [DNT]"] = {
1263755,
},
["Blocco del Vuoto"] = {
1263760,
},
["[DNT] Seeker Statue Cosmetic - Talk 01"] = {
1263761,
},
["Kill Credit [DNT] THREAT LIST"] = {
1263769,
},
["Kill Credit [DNT] PERIODIC AURA"] = {
1263771,
},
["[DNT] Seeker Statue Cosmetic - Talk 02"] = {
1263773,
},
["[DNT] Seeker Statue Cosmetic - Talk 03"] = {
1263776,
},
["Scarica Sanguinaria"] = {
1263781,
1263786,
1263789,
},
["Camminata nella Luce"] = {
1263782,
1263963,
},
["Eco Sacra"] = {
1263783,
1263785,
1266724,
},
["Lucore Interminabile"] = {
1263787,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5]"] = {
1263790,
},
["Comunità"] = {
1263791,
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
["Libreria degli Aldor"] = {
1263810,
},
["Tavolo Rotondo dei Draenei Dorato"] = {
1263811,
},
["Panca di Halaa"] = {
1263812,
},
["Cartello di Cristallo"] = {
1263813,
},
["Totem del Re Artiglio"] = {
1263814,
},
["Lampione di Shattrath"] = {
1263815,
},
["Candeliere di Shattrath"] = {
1263817,
},
["Spaventapasseri Esca degli Arakkoa"] = {
1263818,
},
["Stendardo dei Mag'har delle Terre Esterne"] = {
1263819,
},
["Taglio Invisibile"] = {
1263827,
1263840,
1263884,
1263885,
1263890,
1271863,
},
["Danno Cristallino"] = {
1263828,
1285687,
},
["Raggio d'Esplosione Visibile"] = {
1263829,
},
["[DNT] Instakill Other"] = {
1263845,
},
["<DNT> Void Obelisk Spawn"] = {
1263847,
},
["[DNT] Light Trail Scene"] = {
1263848,
},
["Set: Telamagica Elaborata di Carbone"] = {
1263852,
},
["Cuscino Arrotolato dell'Aspirante Kyrian"] = {
1263853,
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
["Raptor di Peluche Adorato"] = {
1263858,
},
["Stendardo del Diplomatico Sabbiafurente"] = {
1263859,
},
["Totem dei Saggi delle Maree"] = {
1263870,
},
["Verga da Incantamento dei Drust"] = {
1263877,
},
["Alkahest"] = {
1263882,
},
["Desiderio Lugubre"] = {
1263897,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Missiles to boss"] = {
1263899,
},
["Spazzata Invisibile"] = {
1263902,
1263903,
1263904,
1263906,
1263908,
},
["[DNT] Rare Pet Cosmetic Sparkles"] = {
1263905,
},
["[DNT] Reputation"] = {
1263907,
},
["[DNT] Light Trail Blocker"] = {
1263910,
},
["Draghetto Lunare"] = {
1263911,
},
["[dnt] Channel: Capture Arcane"] = {
1263914,
},
["[DNT] Chloroceros Bud"] = {
1263915,
},
["Ragnofreddo"] = {
1263916,
},
["Bracciali del Demone Guardiano"] = {
1263917,
},
["Misterioso"] = {
1263918,
},
["[DNT] Bird Direction"] = {
1263919,
1263921,
1263922,
1263923,
1263924,
1286559,
1286562,
1286565,
1286568,
1286569,
1286583,
1286584,
1318367,
1318368,
1318438,
1318439,
1318440,
1318441,
1318442,
1318443,
1318444,
1318557,
1318558,
1318559,
1318560,
1318561,
1318562,
1318563,
1318570,
1318571,
1318572,
1318573,
1318574,
1318575,
1318576,
1326871,
1326872,
1326874,
1326878,
1326884,
1326885,
1326886,
1331557,
1332968,
},
["Nato nella Luce Solare"] = {
1263920,
1264050,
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
["Armamenti Vili"] = {
1263935,
1263938,
},
["Raccolta Occhio di Terokk Incorrotto"] = {
1263936,
},
["Bramosia del Predatore Invisibile"] = {
1263939,
},
["Rapidità Infernale"] = {
1263941,
},
["Sciò..."] = {
1263942,
},
["[DNT]Goods Tracker - Alchemy"] = {
1263944,
},
["[DNT]Goods Tracker - Books"] = {
1263945,
},
["[DNT]Goods Tracker - Cloth"] = {
1263946,
},
["Summon Students - Twilight Cult [DNT]"] = {
1263948,
1263960,
1264058,
},
["[DNT]Goods Tracker - Food"] = {
1263949,
},
["[DNT]Goods Tracker - Fossils"] = {
1263951,
},
["[DNT] Nanea Shoulders"] = {
1263952,
},
["[DNT]Goods Tracker - Gemstones"] = {
1263954,
},
["[DNT]Goods Tracker - Instruments"] = {
1263955,
},
["[DNT]Goods Tracker - Spices"] = {
1263956,
},
["[DNT]Goods Tracker - Weapons"] = {
1263957,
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
["Near Key [DNT]"] = {
1263976,
},
["[DNT] Cheese Platter NOT USED"] = {
1263981,
},
["Massa Condensata"] = {
1263983,
1285807,
1287450,
},
["[DNT] Passenger Shrink"] = {
1263990,
},
["[DNT] Remove Passenger Shrink"] = {
1263991,
},
["[DNT] Phase-Lost Player Vehicle"] = {
1263992,
},
["[DNT] Ride Player"] = {
1263993,
},
["[DNT] Avenging Wrath Cosmetic"] = {
1264002,
},
["Set: Divisa d'Argento del Guardiano del Sud"] = {
1264004,
},
["Player Faction React (DNT)"] = {
1264007,
},
["Speranza Rigogliosa"] = {
1264008,
1264012,
},
["Set: Divisa d'Oro del Guardiano del Sud"] = {
1264009,
},
["Ingresso Modalità Storia della Marcia su Quel'Danas"] = {
1264010,
},
["Set: Divisa di Rame del Guardiano del Sud"] = {
1264011,
},
["Set: Divisa di Ferro del Guardiano del Sud"] = {
1264013,
},
["Risentimento Infernale"] = {
1264017,
1277151,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Hold Blood Elf Crate [DNT]"] = {
1264020,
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
["Ultima Luce"] = {
1264024,
1276487,
1276495,
1276503,
1276515,
1276523,
1288932,
1289760,
1289766,
1292446,
1305425,
1305427,
1308834,
1311977,
1317724,
},
["Cauterizzazione Tossine"] = {
1264030,
},
["DF Timewalking Marker"] = {
1264032,
1264065,
},
["[DNT] Heal Zuljarra"] = {
1264033,
},
["[DNT Final Flame]"] = {
1264035,
},
["[DNT] Summon Fire Visual"] = {
1264039,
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
["Door Control VFX"] = {
1264053,
},
["Void VFX"] = {
1264054,
},
["Dono delle Leggende"] = {
1264055,
},
["[DNT] Lore Object"] = {
1264059,
1264060,
1264061,
1264062,
1264063,
1264064,
1264066,
1264067,
1264068,
1264069,
1264070,
1264071,
1264072,
1264073,
1264074,
1264075,
1264076,
1264077,
1264078,
1264079,
1264080,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["12.x Holiday - Hallow's End - PH Ghost-of-War - Test Ghost Spell"] = {
1264089,
},
["Apparizioni del Vuoto"] = {
1264096,
1264104,
1264107,
},
["Fontana Dorata"] = {
1264097,
1264100,
1264133,
1264141,
1264143,
1265025,
1265026,
1265027,
1265028,
},
["[DNT] Hide Weapons"] = {
1264101,
},
["Fauci Tormentatrici"] = {
1264105,
},
["Fauci Moleste"] = {
1264109,
},
["Pugno Fungale"] = {
1264111,
1264124,
1264132,
1264169,
},
["Vilcampo Potenziato"] = {
1264114,
},
["Fontana Dorata (Media)"] = {
1264117,
1264145,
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
["Recupero Rintanato"] = {
1264131,
},
["Fauce di Ghiaia"] = {
1264135,
},
["Fiamme Acceleranti"] = {
1264138,
},
["Bombardamento Roccioso"] = {
1264139,
1264142,
1264155,
1264160,
},
["Guscio d'Uovo Eterno"] = {
1264144,
},
["I Can Do This All Day [NYI]"] = {
1264149,
},
["Celerità Rinata"] = {
1264150,
},
["Fontana Dorata (Grande)"] = {
1264152,
1264154,
},
["[DNT] Vale of Secrets Visionstone"] = {
1264153,
1264213,
},
["Resilienza Oscura"] = {
1264164,
},
["Guance Tossiche"] = {
1264168,
},
["[DNT] Light Effects Aura"] = {
1264170,
},
["Aiuto di Nalorakk"] = {
1264172,
1266516,
1266571,
1266572,
1266573,
1266574,
1290025,
},
["Tazza I.M.P."] = {
1264174,
},
["Apparizione del Vuoto"] = {
1264175,
1264176,
},
["Globo Cosmetico"] = {
1264178,
1264179,
},
["Masticamento Osso"] = {
1264180,
},
["Vuoto Dormiente"] = {
1264181,
},
["Dardo Rivelatore"] = {
1264182,
},
["Prole di Vyranoth"] = {
1264184,
},
["Oscurità Incatenante"] = {
1264187,
},
["Cognizione Gnomesca"] = {
1264189,
},
["Necrolegame"] = {
1264192,
1264193,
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
["[DNT] Extra Control Metal"] = {
1264201,
},
["[DNT] Confessor Revik Cosmetic"] = {
1264204,
},
["[DNT] Spear Transmog"] = {
1264207,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Say Something (Hufton)"] = {
1264210,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Spawn Spell (Hufton)"] = {
1264211,
},
["[DNT] Glade of Walking Memories Visionstone"] = {
1264214,
},
["[DNT] Veilroot Clearing Visionstone"] = {
1264216,
},
["Scala 50-150%"] = {
1264218,
},
["[DNT] Verdant Sepulcher Visionstone"] = {
1264219,
},
["Inizio Sparizione"] = {
1264224,
},
["Presa Letale"] = {
1264235,
},
["Percival"] = {
1264236,
},
["[DNT] I'm a Cradenza"] = {
1264239,
},
["Protezione Spettrale"] = {
1264240,
1284604,
1324100,
},
["Alfa Fuori"] = {
1264242,
},
["Teletrasportatore"] = {
1264244,
1264261,
1264267,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_StoneAltar01.m2"] = {
1264245,
},
["[DNT]Shadow Orb Stalker Visual"] = {
1264247,
},
["Ondate Ombrali"] = {
1264250,
1264257,
},
["[DNT] Spawn Fish Waves"] = {
1264254,
},
["Ombre di Krick"] = {
1264259,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger A (Hufton)"] = {
1264260,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger B (Hufton)"] = {
1264262,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger E (Hufton)"] = {
1264268,
},
["Eredità della Protettrice della Vita"] = {
1264269,
},
["[DNT] Purchase"] = {
1264271,
},
["Paracadute del Saltafunghi"] = {
1264273,
},
["[DNT] Defense Choice - Ping Defense"] = {
1264275,
1264276,
1264277,
1264278,
},
["[DNT] Torentia Ravine Cosmetic"] = {
1264283,
},
["Varco dell'Abisso"] = {
1264286,
1264288,
1277359,
},
["Frantumazione del Morbo"] = {
1264287,
},
["Evocamorte"] = {
1264289,
},
["Dominio di Argus"] = {
1264292,
1276163,
1276166,
1276190,
1276222,
1276318,
},
["Dono di Cappaluce"] = {
1264294,
},
["Benedizione Modesta della Furba"] = {
1264302,
},
["Rinvigorimento dei Funghi Cappaluce"] = {
1264305,
},
["Bombing Run Complete: Vehicle Exit [DNT]"] = {
1264312,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Voto della Vendetta del Capibara"] = {
1264314,
1292164,
},
["Esalazione Profonda"] = {
1264321,
},
["Detonazione d'Ombrogelo"] = {
1264327,
},
["Focus Devastante"] = {
1264330,
1277983,
},
["[DNT] Cosmetic Aura - Eagle Gylph (Green)"] = {
1264331,
},
["Fuoco di Miccia"] = {
1264333,
1264334,
},
["Espulsione della Piaga"] = {
1264336,
},
["Rapidità Empirea"] = {
1264337,
},
["Servitore Oscuro"] = {
1264345,
},
["Micelio Minaccioso"] = {
1264346,
},
["Globi di Piaga"] = {
1264347,
1264349,
1264352,
1264459,
1264460,
1264461,
},
["Set: Vessillo Elegante dei Cavalieri del Sangue"] = {
1264348,
},
["Set: Vessillo Elegante del Rifugio"] = {
1264350,
},
["Danza della Mezzanotte"] = {
1264351,
1264405,
1264407,
1264506,
1264568,
},
["Vampata Luciferina"] = {
1264354,
},
["[DNT] Cosmetic Aura - Bear Gylph (Green)"] = {
1264358,
},
["[DNT] Cosmetic Aura - Lynx Gylph (Green)"] = {
1264360,
},
["Fauci Infette"] = {
1264361,
},
["[DNT] Cosmetic Aura - Dragonhawk Gylph (Green)"] = {
1264362,
},
["Prendili, Ick!"] = {
1264363,
1264372,
1264416,
1264417,
1264418,
1264434,
1264447,
1264451,
1264454,
1264492,
1264508,
},
["Ceneri in Movimento"] = {
1264365,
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
["Guadagno di Reputazione"] = {
1264371,
},
["Spirito della Bambina"] = {
1264373,
1264375,
1264410,
},
["Eruzione del Vuoto Lacerato"] = {
1264374,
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
["Sferzata Macabra"] = {
1264397,
},
["Benedizione Comune della Furba"] = {
1264399,
},
["Arsenale: Armi degli Hara'ti"] = {
1264403,
},
["Aspirazione Cosmica"] = {
1264404,
},
["Spirito dell'Anziana"] = {
1264406,
1264408,
},
["Set: Vessillo Elegante dei Magistri"] = {
1264409,
},
["Spirito della Cacciatrice"] = {
1264411,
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
["Goccia Acida"] = {
1264443,
},
["Benedizione Generosa della Furba"] = {
1264444,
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
["Ossessione Pesante"] = {
1264453,
1271797,
1280616,
1280618,
1280641,
},
["Tintura Teak Caldo"] = {
1264469,
1277207,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
