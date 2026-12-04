local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Vigore Torturatore"] = {
357672,
357673,
},
["Possesso Fungo"] = {
357676,
},
["Sword of Severing (Sound Only)"] = {
357680,
},
["Ira dello Spezzavolontà"] = {
357682,
357683,
357684,
357685,
},
["Sguardo Devastante"] = {
357687,
},
["[DNT] Ping Lightning"] = {
357690,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Executioner's Idle [DNT]"] = {
357694,
},
["Falling Boulder [DNT]"] = {
357695,
},
["Soulcage [DNT]"] = {
357696,
},
["[DNT] Spike Ball Death"] = {
357698,
359093,
359095,
365538,
},
["Channeling [DNT]"] = {
357699,
},
["[DNT] Spike Ball Precast Swirl"] = {
357702,
},
["Piumaggio Vulcanico"] = {
357706,
},
["[DNT] Spike Ball Teleport"] = {
357709,
},
["Orrori a Cascata"] = {
357711,
357712,
357714,
357715,
358861,
},
["[DNT] Devourers Swarm"] = {
357713,
},
["[DNT] Anima Explosion"] = {
357717,
},
["[DNT] Intermission Cleanup"] = {
357718,
1218291,
},
["Blasfemia"] = {
357728,
357729,
357730,
357731,
361989,
361990,
361991,
361999,
364239,
366933,
367680,
387161,
},
["Echi di Dolore"] = {
357733,
},
["Urlo Finale"] = {
357735,
359494,
},
["[DNT] Heat Gain"] = {
357737,
},
["Campo Difensivo"] = {
357738,
},
["Maw Power (Start at 15)  [DNT]"] = {
357744,
},
["[DND] RRR Set My Color"] = {
357746,
},
["Minidasque Spaccatreni"] = {
357752,
},
["Sigillo dei Kyrian"] = {
357753,
359839,
},
["[DNT] Al'dalil Exit with Bow"] = {
357756,
},
["Sigillo dei Venthyr"] = {
357767,
359818,
},
["Speed Talents Quests Clear"] = {
357770,
},
["Sigillo dei Necrosignori"] = {
357771,
359838,
},
["Sigillo dei Silfi della Notte"] = {
357772,
359828,
361800,
361802,
},
["[DND] Customizer - summon consoles"] = {
357774,
},
["Specchio Rotto"] = {
357778,
},
["Urlo di Gromit"] = {
357787,
},
["[DNT] Aldalil Arrives"] = {
357789,
},
["Speed Talent 1 Quest Flag"] = {
357790,
},
["Speed Talent 2 Quest Flag"] = {
357791,
},
["Speed Talent 3 Quest Flag"] = {
357792,
},
["Duration Talent Quest 1 Flag"] = {
357793,
},
["Duration Talent Quest 2 Flag"] = {
357794,
},
["Duration Talent Quest 3 Flag"] = {
357795,
},
["Duration Talent Quest Unlimited Flag"] = {
357796,
},
["Fuoco dall'Alto"] = {
357797,
359020,
359027,
359031,
453030,
},
["[DNT] Bounce Check"] = {
357800,
357801,
357802,
357803,
357804,
357805,
357806,
357807,
357808,
357809,
357909,
},
["Fungo Rigenerativo"] = {
357814,
359164,
},
["Corno del Predatore"] = {
357817,
357818,
},
["Pendente del Martire"] = {
357820,
358855,
},
["Martirio"] = {
357821,
362422,
363893,
},
["Boss Spawn Battleroar - SOUND ONLY [DNT]"] = {
357822,
},
["Riscaldato"] = {
357823,
416787,
},
["Martirizzato"] = {
357824,
},
["Fiala della Disperazione"] = {
357825,
357826,
},
["Martellaccio del Giudizio"] = {
357829,
357830,
},
["Martellaccio del Giudizio: Sospensione"] = {
357831,
},
["Parole di Purezza"] = {
357833,
357836,
},
["Manuale d'Etichetta Incivile"] = {
357834,
},
["Interruzione Rude"] = {
357835,
},
["Mangiatoia Portatile"] = {
357842,
},
["Raccolta Sigilli"] = {
357846,
},
["Stabilizzazione Alambicco di Diamante"] = {
357847,
},
["Anello con Sigillo del Rinforzo"] = {
357848,
},
["Coraggio di Rinforzo"] = {
357850,
},
["Creatura Morta"] = {
357851,
358114,
},
["Alambicco di Diamante"] = {
357853,
357855,
},
["[DNT] I'ma Let You Finish But--"] = {
357854,
},
["Depredami!"] = {
357858,
},
["Molten Inferno!!!!!!!!"] = {
357859,
},
["Uncini del Re Stigio"] = {
357863,
357865,
},
["Ascia Feroce Furente"] = {
357864,
357866,
357867,
},
["Torrente Putridanima"] = {
357872,
357880,
},
["Esplosione Putridanima"] = {
357873,
357875,
357877,
357878,
357879,
357881,
},
["Sigilli Ottenuti"] = {
357884,
},
["Sfera d'Animum Condensato"] = {
357888,
357945,
357946,
},
["Piedistallo della Superbia Estrema"] = {
357889,
357892,
357894,
359119,
},
["Air: Summon Toy [DNT]"] = {
357893,
},
["In Presenza di Superbia"] = {
357895,
},
["Baluardo Sgretolato"] = {
357897,
357898,
},
["Cattura dello Zefiro"] = {
357899,
},
["Bottiglia di Icore Sanguigno"] = {
357900,
357901,
},
["Frammento di Armatura Adattivo"] = {
357902,
357972,
357973,
},
["Hat [dnt]"] = {
357904,
429583,
},
["Play RTC: Maw Escape Helya (DNT)"] = {
357906,
},
["[DNT] Password Remind"] = {
357910,
},
["Earth: Summon Toy [DNT]"] = {
357911,
},
["Vincolo di Terra"] = {
357912,
357916,
357924,
},
["[DNT] Test Effect 1"] = {
357913,
357917,
357918,
},
["Furia Stigia"] = {
357915,
},
["Gromit Sniffone"] = {
357922,
357923,
357939,
357942,
357962,
357968,
357982,
357998,
359009,
359010,
359012,
},
["Frangianime"] = {
357925,
357927,
357929,
357931,
358273,
},
["Frenesia Rimbalzante"] = {
357926,
357933,
},
["Progresso degli Archivisti"] = {
357930,
},
["Colpo dall'Alto"] = {
357932,
},
["Vincolato alla Terra"] = {
357934,
},
["Codice degli Archivisti"] = {
357935,
},
["Incantesimo d'Apparizione"] = {
357937,
},
["Pioggia Stigia"] = {
357944,
357950,
357951,
},
["Clone di Thrall Attivo"] = {
357947,
},
["Clone di Thrall Scomparso"] = {
357948,
},
["Protezione della Rovina Magica"] = {
357955,
357956,
},
["Rovina Magica"] = {
357957,
},
["Water: Summon Toy [DNT]"] = {
357958,
},
["Water: Summon Toy (Summon) [DNT]"] = {
357960,
},
["Flusso Scivoloso"] = {
357965,
357974,
},
["Catene Infestanti"] = {
357967,
357975,
358601,
},
["Urlo Infestante"] = {
357970,
395859,
},
["[DND] Test Vehicle - Summon Clone"] = {
357976,
},
["Surfista Scivoloso"] = {
357978,
357989,
357997,
},
["Tormento di Massa"] = {
357979,
357988,
},
["Fusione d'Energia"] = {
357981,
},
["Saccheggio della Speranza"] = {
357991,
357995,
358038,
},
["Teleport to Odyn's Hall (DNT)"] = {
357999,
},
["[DNT] Cosmetic Smoke Pillar"] = {
358001,
},
["Tempesta dell'Anima Scatenata"] = {
358004,
358005,
358006,
358007,
},
["Fire: Summon Toy [DNT]"] = {
358010,
},
["Tormento Vincolante"] = {
358014,
},
["Prisma Focalizzante"] = {
358016,
358019,
358022,
358036,
358141,
358142,
358143,
358145,
358150,
358151,
358152,
358153,
358156,
358157,
358158,
358159,
358163,
358166,
358172,
358173,
358174,
358175,
358176,
358177,
},
["[DND] Summon - Vehicle - B Muscle Car"] = {
358021,
},
["[DND] Summon - Vehicle - C Bug Car"] = {
358025,
},
["[DND] Summon - Vehicle - D Tank Car"] = {
358027,
},
["[DND] Summon - Vehicle - E Hover Car"] = {
358028,
},
["Essenza della Fauce"] = {
358029,
358030,
358031,
358032,
358033,
},
["Destino Impeccabile"] = {
358035,
358037,
},
["Coagulazione Melmette"] = {
358039,
358040,
358043,
358044,
358045,
},
["[DNT] Fe'tajid Interact"] = {
358046,
},
["Spaccareliquie"] = {
358047,
358051,
358054,
},
["Onde del Dolore"] = {
358055,
358057,
358061,
},
["Bombardamento dei Giurafauce"] = {
358063,
358065,
358066,
},
["Bombardamento di Brumafosca"] = {
358064,
358067,
},
["Evocazione: Sigillo dei Silfi della Notte"] = {
358071,
},
["Tormenta Vincolata"] = {
358072,
},
["Caccia dello Scorticatore"] = {
358073,
358074,
358076,
358078,
},
["Evocazione: Sigillo dei Necrosignori"] = {
358077,
},
["Evocazione: Sigillo dei Kyrian"] = {
358080,
},
["Presentazione dei Sigilli"] = {
358081,
},
["Grido di Desolazione"] = {
358082,
},
["Evocazione: Sigillo dei Venthyr"] = {
358083,
},
["Player Running Back to Try Again (DNT)"] = {
358087,
},
["Contusione Scorticante"] = {
358088,
},
["Tomo dei Peccatucci"] = {
358092,
358309,
360416,
360423,
360431,
360433,
360446,
360556,
360558,
},
["Sinfonia di Miseria"] = {
358096,
358097,
},
["Dardo di Miseria"] = {
358098,
},
["[DNT] Bounty Escapes"] = {
358099,
},
["Sigilli Ottenuti (Termine della Canalizzazione)"] = {
358100,
},
["Brumafosca"] = {
358101,
358102,
358103,
358104,
},
["Tè Preferito di Teotar"] = {
358111,
},
["Tiro dei Vorkai"] = {
358115,
},
["Benedizione di Krrprripripkraak"] = {
358119,
358120,
358121,
},
["Forgia dei Progenitori"] = {
358128,
358132,
358133,
359692,
359693,
362388,
362389,
364125,
365287,
},
["[DNT] Cage up"] = {
358129,
},
["Surfing [DNT]"] = {
358137,
},
["Surfing: Tuskarr [DNT]"] = {
358138,
},
["Rilascio Prisma Focalizzante"] = {
358139,
},
["Tal-Galan and Ve'nari RP Heard"] = {
358146,
},
["Surf"] = {
358147,
358246,
},
["RP Chat Bubble on Tal-Galan"] = {
358148,
},
["Interact (Summon Surfboard) [DNT]"] = {
358149,
},
["Kael'thas and Accuser RP Heard"] = {
358161,
},
["RP Chat Bubble on Kael'thas"] = {
358162,
},
["Spillatura"] = {
358165,
},
["Teleport to Danica After Fight (DNT)"] = {
358169,
},
["Icenado"] = {
358179,
358180,
},
["Lame della Banshee"] = {
358181,
358182,
358183,
},
["Armi della Banshee"] = {
358184,
358185,
},
["[DNT] Missile Visuals to Guardians"] = {
358186,
358187,
},
["Fantaplasma Persistente"] = {
358193,
358194,
358195,
},
["Falce Ardente"] = {
358196,
},
["Falce Rovente"] = {
358197,
},
["Calore Nero"] = {
358198,
358199,
},
["[DNT] Vent Precast Visual"] = {
358200,
},
["[DNT] Vents Controller Aura"] = {
358201,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Signore dei Mantici"] = {
358203,
},
["Fiamme dei Mantici"] = {
358204,
},
["Fendente d'Incenerimento"] = {
358205,
},
["Arma Forgiata nella Fauce"] = {
358206,
358207,
358217,
358218,
358221,
358222,
},
["Alabarda Forgiata nella Fauce"] = {
358208,
358209,
358210,
},
["Lama Forgiata nella Fauce"] = {
358211,
358212,
358223,
},
["[DNT] Auto-Attack Replacement"] = {
358213,
},
["Inno della Fine"] = {
358215,
358216,
},
["Potenziamento Arma Runica"] = {
358225,
},
["[DNT] Blue Smoke"] = {
358233,
426453,
},
["[DNT] Smoke"] = {
358237,
},
["Evocazione: Stigia Ardente"] = {
358240,
},
["Tavola da Surf Radicale"] = {
358244,
},
["Tocco di Firim"] = {
358248,
358275,
359562,
359681,
359682,
359683,
360523,
360534,
360540,
360559,
360563,
363366,
363375,
363381,
363389,
363391,
363395,
363397,
363401,
365584,
366760,
366764,
},
["Interact (Summon Restless Wave) [DNT]"] = {
358249,
},
["Arvillo Onda Lunga"] = {
358251,
},
["Adamant Vaults Bonus Toast"] = {
358253,
},
["Masticazione Poltigliosa"] = {
358254,
},
["Ristabilimento Equilibrio"] = {
358263,
},
["Aggiustamento Posizionamento"] = {
358266,
},
["Neogranulo Caricato"] = {
358276,
},
["Sussurri del Perenne"] = {
358277,
},
["Onde Irrequiete"] = {
358280,
},
["See Reward [DNT]"] = {
358282,
},
["Reward Received [DNT]"] = {
358283,
},
["Aggiunta Modificatore Chiave del Potere: Tormento"] = {
358284,
},
["[DNT] Sound Success"] = {
358287,
358288,
358289,
358290,
358291,
420233,
420391,
},
["[DNT] Sound Fail"] = {
358292,
358293,
358294,
358295,
358296,
},
["Espulsione Essenza"] = {
358297,
358300,
358303,
358310,
360767,
},
["Consumo d'Energia"] = {
358301,
},
["Ping Ve'nari To Move (DNT)"] = {
358304,
},
["Detonazione Entropica"] = {
358307,
},
["Ritmo!"] = {
358311,
359019,
},
["Calcamorte dall'Anima Corrotta"] = {
358319,
},
["Potere \"In Prestito\""] = {
358320,
},
["Play IGC Scene [DNT]"] = {
358324,
},
["Tormento del Gorgoa"] = {
358325,
},
["Vortice della Sofferenza"] = {
358333,
358336,
358337,
},
["Left Arena of Glory (DNT)"] = {
358335,
},
["Cosmetic - ReadySpellDirected Breakable (Water)"] = {
358340,
},
["[DNT] Capture Visual Drab Gromit"] = {
358341,
},
["Spuntoni Brutali"] = {
358342,
358352,
358360,
358365,
},
["Urlo Perturbante"] = {
358344,
384365,
384367,
},
["[DNT] Strength to Weakness Abandon"] = {
358346,
},
["Opprimente"] = {
358347,
},
["Contusione Opprimente"] = {
358348,
},
["Effige del Tormento"] = {
358353,
358357,
358358,
358359,
358361,
},
["Fenditura Mangiamondi"] = {
358363,
358374,
358375,
358996,
},
["Globo Mangiamondi"] = {
358370,
},
["Flagello Rotante"] = {
358372,
358373,
358615,
358649,
},
["[DNT] Heirmir Teleport"] = {
358377,
},
["Cancel Aura - Movie"] = {
358378,
},
["channel beam visual [dnt]"] = {
358381,
},
["Ability Callout Enter Phase Start 01"] = {
358383,
},
["Summon Death Gate - Sound Only"] = {
358387,
},
["Ability Callout Enter Phase Start 02"] = {
358389,
},
["Richiamo Abilità: Inizio Fase Ingresso 03"] = {
358391,
},
["Richiamo Abilità: Fine Fase 01"] = {
358392,
},
["Richiamo Abilità: Fine Fase 02"] = {
358393,
},
["Richiamo Abilità: Fine Fase 03"] = {
358394,
},
["Zoccoli Devastanti"] = {
358396,
},
["Despawn Swagsnout Gromit (DNT)"] = {
358397,
},
["Strana Visione"] = {
358399,
},
["Richiamo Abilità: Filatterio Distrutto 01"] = {
358400,
},
["[DNT] Imposter Clean Up"] = {
358401,
},
["Pesca (Cosmetico)"] = {
358402,
},
["Prova del Dubbio"] = {
358404,
},
["Richiamo Abilità: Filatterio Distrutto 02"] = {
358405,
},
["Richiamo Abilità: Evocazione Oscura 01"] = {
358406,
358513,
},
["Richiamo Abilità: Evocazione Oscura 02"] = {
358407,
},
["Richiamo Abilità: Demolizione 01"] = {
358408,
},
["Richiamo Abilità: Demolizione 02"] = {
358409,
},
["Channel: Lava (CustomSpell03) [DNT]"] = {
358413,
},
["Powerup: Summon Lava Orb [DNT]"] = {
358414,
},
["Powerup: Drop Lava Orb [DNT]"] = {
358415,
},
["Channel: Lava Orb (Can Move) [DNT]"] = {
358417,
378432,
},
["Channel: Lava to Target (Orb) [DNT]"] = {
358418,
},
["Channel: Lava Orb (From Ground) [DNT]"] = {
358419,
},
["Richiamo Abilità: Detonazione del Gelo 01"] = {
358420,
},
["Richiamo Abilità: Detonazione del Gelo 02"] = {
358421,
},
["Channel: Sleep Zzz (With Aggro Change) - Head"] = {
358422,
},
["Tempesta del Portatore delle Fiamme"] = {
358424,
},
["Tempesta di Fiamme"] = {
358425,
358426,
358427,
449242,
449249,
449252,
449255,
449263,
449266,
},
["Consumo Acqua Mistica"] = {
358432,
},
["Coltelli della Morte"] = {
358433,
358434,
358463,
358499,
358516,
},
["Scudo dell'Anima Coagulato"] = {
358436,
},
["Soffio Forgianima"] = {
358444,
},
["Fiamma Forgianima"] = {
358445,
},
["Cavalieri Caduti"] = {
358446,
359018,
},
["Tempesta di Braci Forgianima"] = {
358448,
358451,
358453,
358454,
358455,
},
["Cavaliere Caduto"] = {
358456,
358467,
},
["Richiamo Abilità: Ira Glaciale 01"] = {
358457,
},
["Richiamo Abilità: Ira Glaciale 02"] = {
358458,
},
["Bramosia Distruttiva"] = {
358462,
359014,
},
["9.1 - Torghast Raid - Encounter - Tarragrue - SOUND ONLY [DNT]"] = {
358469,
},
["9.1 - Torghast Raid - Encounter - Eye - SOUND ONLY [DNT]"] = {
358470,
},
["9.1 - Torghast Raid - Encounter - The Nine - SOUND ONLY [DNT]"] = {
358471,
},
["9.1 - Torghast Raid - Encounter - Garrosh Dormazain - SOUND ONLY [DNT]"] = {
358472,
},
["9.1 - Torghast Raid - Encounter - Fatescribe - SOUND ONLY [DNT]"] = {
358473,
},
["9.1 - Torghast Raid - Encounter - Ner'zhul - SOUND ONLY [DNT]"] = {
358474,
},
["9.1 - Torghast Raid - Encounter - Painsmith - SOUND ONLY [DNT]"] = {
358476,
},
["9.1 - Torghast Raid - Encounter - Kel'Thuzad - SOUND ONLY [DNT]"] = {
358478,
},
["Lamento Discordante"] = {
358481,
},
["Impeto Orripilante"] = {
358483,
},
["9.1 - Torghast Raid - RP - SOUND ONLY [DNT]"] = {
358487,
},
["9.1 - Torghast Raid - Trash - SOUND ONLY [DNT]"] = {
358489,
},
["9.1 - Torghast Raid - MiniBoss - SOUND ONLY [DNT]"] = {
358490,
},
["9.1 - Torghast Tower - MiniBoss - SOUND ONLY [DNT]"] = {
358491,
},
["9.1 - Torghast Tower - RP - SOUND ONLY [DNT]"] = {
358492,
},
["9.1 - Torghast Tower - Trash - SOUND ONLY [DNT]"] = {
358493,
359213,
},
["Estrazione Scheggia"] = {
358498,
},
["[DNT] The Fatescribe Revealed RTC"] = {
358500,
},
["Richiamo Abilità: Tormenta Ululante 01"] = {
358502,
},
["Richiamo Abilità: Tormenta Ululante 02"] = {
358503,
},
["Stretta Decadente"] = {
358506,
},
["Richiamo Abilità: Eco dell'Oblio 01"] = {
358507,
},
["Richiamo Abilità: Eco dell'Oblio 02"] = {
358508,
},
["[DNT] Summon Taxi"] = {
358509,
358639,
446629,
},
["Vortice della Morte"] = {
358510,
},
["[DNT] Create Greater Phial"] = {
358512,
},
["Richiamo Abilità: Massacro dei Dannati 01"] = {
358514,
},
["Richiamo Abilità: Massacro dei Dannati 02"] = {
358515,
},
["Luce Esplosiva"] = {
358529,
358531,
358533,
358535,
358536,
358537,
450923,
450926,
450928,
},
["Lance Valorose"] = {
358530,
358799,
},
["Travestimento Passabile"] = {
358541,
358626,
},
["Jaina Conversation Post-RTC"] = {
358542,
},
["Aumento Rilascio Reliquie"] = {
358545,
361848,
361850,
},
["Kill Credit: Compass Examined"] = {
358547,
},
["Ascensore"] = {
358551,
},
["[DNT] Summon Pari"] = {
358554,
},
["Mi Obet"] = {
358555,
364807,
364809,
364810,
364813,
364817,
},
["[DNT] Dock Introductions"] = {
358557,
},
["Ability Callout Dark Evocation 02"] = {
358559,
},
["Soffio del Compagno Drago"] = {
358561,
},
["Tutela Severa"] = {
358562,
358564,
358565,
358566,
358567,
358568,
358569,
358570,
358571,
358572,
359181,
359182,
359183,
359184,
359185,
},
["Scansione di Sicurezza"] = {
358563,
358599,
},
["Esplosione della Rovina"] = {
358573,
},
["Sosia Ingannevole"] = {
358576,
358577,
358578,
358581,
},
["Sofferenza Devastante"] = {
358579,
},
["Avanzata dei Giurafauce"] = {
358580,
358582,
},
["Tempesta dell'Annientatore"] = {
358583,
358584,
358585,
},
["Bomba d'Essenza"] = {
358587,
1236792,
1236803,
},
["[DNT] Dominated"] = {
358591,
},
["Lama Lampeggiante"] = {
358593,
358594,
358595,
420002,
420003,
420004,
},
["[DNT] Kleia Title Change"] = {
358597,
},
["Nova di Dolore"] = {
358598,
},
["Scarica d'Animum"] = {
358603,
358604,
358606,
},
["Reset Ritual on Quest Abandon [DNT]"] = {
358605,
},
["Drew Test"] = {
358608,
},
["Urla Echeggianti"] = {
358612,
358614,
},
["Contusione Essiccata"] = {
358628,
},
["Emblemi della Guida alle Avventure"] = {
358629,
},
["Fardello Erosivo"] = {
358636,
},
["Birra Levitante"] = {
358643,
},
["Proiettili Brucianti"] = {
358645,
},
["Scorte Terminate"] = {
358647,
358650,
},
["[DNT] Nadjia Clone Ping"] = {
358651,
},
["Tormentatore Sconfitto"] = {
358652,
},
["[TEMP] Flight"] = {
358658,
},
["[DNT] Placeholder"] = {
358659,
358660,
358661,
358662,
},
["Tormentatore Sconfitto Missione Completata"] = {
358664,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["[DNT] Generic Spell"] = {
358676,
358677,
358678,
359460,
359461,
359485,
359735,
359736,
367539,
367540,
367541,
367542,
367543,
367544,
367545,
367546,
367547,
367548,
1288183,
1288898,
},
["[DNT] Necklace Swap"] = {
358680,
},
["Jaithys, Lama della Prigione"] = {
358682,
},
["Castigo del Re Caduto"] = {
358683,
},
["Oscurità dell'Anima"] = {
358690,
358692,
},
["Rabbia dell'Anima"] = {
358691,
358693,
},
["Nutrimento d'Ombra"] = {
358695,
358697,
358698,
359253,
359262,
359264,
359266,
},
["Destino Letale"] = {
358699,
},
["Incisione di Rune"] = {
358700,
},
["Intarsio di Rune"] = {
358701,
358702,
},
["Replicazione Personale"] = {
358714,
},
["Morso Rapido"] = {
358725,
358730,
},
["Zanna Lampo"] = {
358726,
},
["[DNT] De-level Keystone"] = {
358754,
360058,
418452,
},
["Channel: Earth Orb (From Ground) [DNT]"] = {
358757,
},
["Destino Infranto"] = {
358758,
388116,
},
["Turbine Furente"] = {
358762,
358763,
},
["Fame Schiumante"] = {
358764,
358765,
},
["Manganello Stordente"] = {
358766,
},
["Formazione Ombra"] = {
358767,
},
["[DNT] VO Area Trigger"] = {
358768,
},
["Urlo Nero"] = {
358769,
},
["Dolore Lancinante"] = {
358770,
},
["Vincoli della Miseria"] = {
358773,
358774,
358775,
358776,
358777,
},
["[DNT] Target Check"] = {
358778,
358779,
358781,
358880,
358881,
451806,
},
["Vincolo della Miseria"] = {
358780,
358782,
},
["[DNT] Set Keystone Map: The Necrotic Wake"] = {
358790,
},
["Check for Players - 60 Yards"] = {
358792,
},
["Xira la Losca"] = {
358796,
358797,
358798,
},
["[DNT] Set Keystone Map: Plaguefall"] = {
358808,
},
["[DNT] Set Keystone Map: Mists of Tirna Scithe"] = {
358809,
},
["[DNT] Set Keystone Map: Halls of Atonement"] = {
358810,
},
["[DNT] Set Keystone Map: Spires of Ascension"] = {
358811,
},
["[DNT] Set Keystone Map: Theater of Pain"] = {
358812,
},
["[DNT] Set Keystone Map: De Other Side"] = {
358813,
},
["[DNT] Set Keystone Map: Sanguine Depths"] = {
358814,
},
["[DNT] Create Rack Area Trigger"] = {
358818,
},
["Segnalamento Missioni"] = {
358819,
394351,
412645,
423727,
423729,
427527,
1214772,
1270177,
1301616,
1301623,
1301627,
1309884,
1311819,
},
["Verifica Personaggi - 60 m"] = {
358824,
},
["Cosmetic - Hearts Zzz"] = {
358826,
},
["[DNT] Eye Death"] = {
358838,
},
["[DNT] Ping Heart"] = {
358846,
},
["[DNT] Anvil Visual Stuff"] = {
358849,
359363,
},
["Seguace: Ben Howell"] = {
358850,
},
["Osservatorio dell'Occhio"] = {
358866,
},
["Sottaceto"] = {
358882,
},
["Oswald"] = {
358883,
},
["Sassofrasso"] = {
358884,
},
["Goblin"] = {
358885,
},
["Cialda"] = {
358887,
},
["Frittella"] = {
358888,
},
["Panacea Imperfetta"] = {
358889,
358890,
358891,
},
["Fiala di Sangue di Nurgash"] = {
358901,
},
["[DNT] Generic Door Collision Safety"] = {
358902,
},
["Storia di Maldraxxus"] = {
358903,
},
["Diario Privato di Denathrius"] = {
358904,
},
["Rotolo di Filochiaro dei Kyrian"] = {
358906,
},
["Piatto di Puriani Maturi"] = {
358907,
},
["Torta Speciale di Kleia"] = {
358908,
},
["Teschio di Demone"] = {
358909,
},
["Ossa di Mortanis"] = {
358910,
},
["Pezzo di Giada"] = {
358911,
},
["Occhio di Valinor"] = {
358912,
},
["Flauto dei Vulpera"] = {
358913,
},
["Arpa di Marasmio"] = {
358914,
},
["Spezie Aromatiche"] = {
358915,
},
["Spezia Speciale di Myza"] = {
358916,
},
["Spada Bilanciata"] = {
358917,
},
["Replica Perfetta di Remornia"] = {
358918,
},
["Portale della Morte Stabilizzato"] = {
358921,
},
["[DNT] Hammer"] = {
358923,
359060,
359061,
1314195,
},
["[DNT] Encounter Success Sound/Music"] = {
358924,
},
["[DNT] Encounter Fail Sound/Music"] = {
358925,
},
["Veglia della Guardia Nobile Oscura"] = {
358927,
},
["JZB Test - AT - Level 01"] = {
358932,
},
["[DNT] Scene 11 - Conversation"] = {
358942,
},
["Realign Fate"] = {
358944,
},
["JZB Test - AT - Re-direct"] = {
358946,
},
["Ritorno alla Polvere"] = {
358948,
},
["JZB Test - AT - Level 02"] = {
358949,
},
["JZB Test - AT - Level 03"] = {
358950,
},
["Chaos Bane Visual Low"] = {
358952,
},
["Chaos Bane Visual High"] = {
358953,
},
["JZB Test - AT - Self Damage"] = {
358955,
},
["JZB Test - AT - Self Damage Trigger"] = {
358956,
},
["Hide [DNT]"] = {
358957,
363702,
395374,
},
["Tendine di Fuoco Fatuo Spettrale"] = {
358958,
},
["Piumaggio Etereo"] = {
358959,
},
["Tortura Eterna"] = {
358963,
},
["Vento Oscuro"] = {
358980,
},
["Urlo Distorto"] = {
358983,
},
["[DNT] OOC Visual"] = {
358984,
},
["Controllo Sparizione"] = {
358987,
},
["JZB Test - AT - Level 04"] = {
359000,
},
["JZB Test - AT - Level 05"] = {
359001,
},
["Dissoluzione Forgialuce"] = {
359006,
},
["JZB Test - AT - Player Damage"] = {
359008,
},
["Ippogrifo di Val'sharah"] = {
359013,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["[DNT] Raid Warning"] = {
359021,
359022,
359023,
359024,
},
["Scudo Energetico degli Alienatori"] = {
359026,
},
["Balzo del Compagno Drago"] = {
359029,
},
["Motivatore di Firim"] = {
359037,
359047,
359055,
359088,
359089,
363057,
363064,
363069,
},
["JZB Test - Area Trigger Ricochet Object"] = {
359043,
},
["Automa Motivato"] = {
359044,
363085,
},
["Kill Credit - POI (+ Conversation) [DNT]"] = {
359048,
},
["Q01 Conversation"] = {
359049,
375714,
},
["JZB Test - Area Trigger Ricochet - Visual Hit"] = {
359050,
},
["Test Aura - Purple Flame"] = {
359052,
},
["Test Aura - Purple Flame (No Icon)"] = {
359054,
},
["Pieno"] = {
359057,
359071,
359725,
},
["Annulla Missili"] = {
359059,
},
["Legion Timewalking Marker"] = {
359069,
363386,
},
["Impeto dell'Eternità"] = {
359073,
359077,
359090,
382411,
387839,
431191,
431192,
431238,
431251,
},
["Guscio di Automa Controllato"] = {
359074,
359075,
359737,
359738,
359739,
359740,
},
["Smoke Bomb [DNT]"] = {
359080,
},
["Segno della Legione"] = {
359082,
},
["[DND] RRR Set My Name - Car A"] = {
359083,
},
["[DND] RRR Set My Name - Car B"] = {
359084,
},
["[DND] RRR Set My Name - Car C"] = {
359085,
},
["[DND] RRR Set My Name - Car D"] = {
359086,
},
["[DND] RRR Set My Name - Car E"] = {
359087,
},
["[PH] Worm Boss Phase"] = {
359094,
},
["Carica del Caduto"] = {
359096,
},
["[DNT] Credit: Nu-arak"] = {
359097,
},
["Incantesimo Apparizione Cosmetica"] = {
359107,
},
["[DNT] Activate GCD"] = {
359115,
391221,
},
["Aura Trasporto Cassa Alienatore"] = {
359120,
},
["[DNT] Kill Credit to Player Only"] = {
359121,
359814,
360359,
440036,
443567,
443797,
443798,
},
["Al'firim"] = {
359125,
},
["Saezurah"] = {
359126,
},
["[DNT] Ping: Automa Console"] = {
359127,
},
["[DNT] Ping: Pari Defended"] = {
359130,
},
["[DNT] Credit: Main Console"] = {
359131,
},
["Kill Credit: Q5 Visit [DNT]"] = {
359133,
},
["Open Window: Black Dragon - Assault Tent [DNT]"] = {
359136,
},
["Contribute: Writ of Construction (1) [DNT]"] = {
359137,
},
["Cripte Cosmiche 1"] = {
359139,
},
["Cripte Cosmiche"] = {
359140,
359141,
359268,
},
["Need: Resource 1 [DNT]"] = {
359142,
},
["Cripte Cosmiche 2"] = {
359143,
},
["Ping Add"] = {
359145,
},
["[DNT] Credit: Pari Defended"] = {
359146,
},
["Fase del Bestiario"] = {
359148,
},
["Non Autorizzato"] = {
359149,
},
["[PH] Test: Summon"] = {
359153,
359157,
359161,
359162,
359200,
},
["Perdita di Anime"] = {
359154,
},
["Choice: Black Dragon - Assault Forge [DNT]"] = {
359155,
},
["Choice: Black Dragon - Assault Barricade [DNT]"] = {
359160,
},
["Fase dello Scenario di Potenziamento"] = {
359163,
},
["Objective: Ritual [DNT]"] = {
359165,
},
["Scudo dello Spezzassedio"] = {
359166,
},
["Ondata Selvaggia"] = {
359179,
},
["Summon: Baron Flaka [DNT]"] = {
359186,
},
["Contribute: Tempered Djaradin Steel (5) [DNT]"] = {
359207,
},
["Nube di Progenio"] = {
359212,
},
["Assalto al Forte del Flagello de Draghi"] = {
359214,
},
["Vie del Tormento"] = {
359215,
},
["Assedio di Lava"] = {
359216,
359217,
},
["Granate d'Ossidiana"] = {
359218,
},
["Fabbro d'Assedio Thrasix"] = {
359219,
},
["Esplosivo d'Ossidiana"] = {
359220,
359221,
},
["Bolstering Visual [DNT]"] = {
359223,
359224,
},
["Open Window: Explorer- Climbing Gear (Dirt) [DNT]"] = {
359225,
},
["Looted Chest [DNT]"] = {
359227,
367344,
},
["Vombatide Cuordiluce"] = {
359229,
},
["Annusacristalli Curioso"] = {
359230,
365064,
},
["Vombatide Oscuro"] = {
359231,
365065,
},
["Vombatide Adornato"] = {
359232,
365068,
},
["Darjonic Creamagma"] = {
359234,
},
["Forma di Recupero"] = {
359235,
360859,
362610,
368835,
419938,
},
["Forma di Spostamento"] = {
359236,
361557,
368950,
},
["Open Window: Blue Dragon - Teleport [DNT]"] = {
359239,
},
["Prisma della Costruzione"] = {
359240,
},
["Raggio del Ricettacolo"] = {
359245,
359254,
},
["Rete di Teletrasporto della Vedetta"] = {
359246,
},
["Rimozione Rivelato"] = {
359255,
359256,
},
["[DNT] Proto Avian Periodic Bird Call - Sound Only"] = {
359259,
},
["Disintegrazione Concentrata"] = {
359265,
359269,
359270,
1282110,
},
["Cripte Cosmiche 4"] = {
359267,
},
["[DNT] Generic - Wind Channel Omni"] = {
359272,
},
["[DNT] Generic - Wind Missile with Precast"] = {
359273,
},
["[DNT] Generic - Wind Missile with Precast, Drunken"] = {
359274,
},
["Proto-Cervo Consacrato"] = {
359276,
},
["Destriero di Zereth Spezzato"] = {
359277,
365042,
},
["Mortelesta"] = {
359278,
365045,
},
["Granulo di Genesi"] = {
359281,
},
["[DNT] Kill Credit: Scryer"] = {
359283,
},
["Zaino di Navarro"] = {
359307,
},
["Manifestazione Reticolo di Protoforma"] = {
359314,
},
["Wen Lo, la Riva del Fiume"] = {
359317,
},
["Tomo Magico Volteggiante"] = {
359318,
},
["Central Circle Area Trigger Test"] = {
359331,
},
["Pillar Hole Area Trigger Test"] = {
359332,
},
["Pentola di Zuppa di Sassi Vuota"] = {
359333,
359340,
364567,
364608,
},
["Dardo di Riformazione"] = {
359334,
},
["Finestra di Costruzione: Calderone di Zuppa di Sassi"] = {
359335,
},
["Preparazione Pentola di Zuppa di Sassi"] = {
359336,
},
["Stella Disintegrante"] = {
359337,
},
["Contribute Ingredients - Stone Soup (DNT)"] = {
359342,
359924,
359925,
359927,
},
["Matrice di Ricostituzione"] = {
359343,
},
["[DND] Dance Crew A - Represent!"] = {
359344,
},
["[DND] Dance Crowd Cheer"] = {
359345,
},
["[DNT] Kodah Conversation"] = {
359351,
},
["[DND] Dance Crew B - Represent!"] = {
359352,
},
["[DND] Dance Crew C - Represent!"] = {
359353,
},
["[DNT] Sound Test - LotP Spell Attachment"] = {
359358,
},
["Esplosione del Soffitto"] = {
359360,
},
["Vespide Alabronzea"] = {
359364,
365047,
},
["Credit - Animaflow Used  [DNT]"] = {
359365,
},
["Volarabbia Forgiato"] = {
359367,
365049,
},
["[DNT] Send Big Jellyfish Rise Event"] = {
359370,
},
["[DNT] Progenitor Hologram"] = {
359371,
360293,
},
["Falconide Adattato alla Fauce"] = {
359372,
365051,
},
["Falconide Predatore"] = {
359373,
365052,
},
["Protezione dalla Negazione"] = {
359374,
359375,
359414,
},
["Elicide Bronzeo"] = {
359376,
365073,
},
["Prototipo di Turbolumaca Fallito"] = {
359377,
365074,
},
["Elicide Scarlatto"] = {
359378,
365076,
},
["Aurelide Scintillante"] = {
359379,
},
["Inseguitore delle Profondità"] = {
359380,
},
["Aurelide Criptico"] = {
359381,
},
["[DNT] CastReagentSpell"] = {
359382,
},
["Barriera Giurafauce"] = {
359386,
},
["[DND] Kill Credit: Easy Pass"] = {
359388,
},
["[DND] Kill Credit: Easy Victory"] = {
359389,
},
["[DND] Kill Credit: Medium Pass"] = {
359390,
},
["[DND] Kill Credit: Medium Victory"] = {
359391,
},
["[DND] Kill Credit: Hard Pass"] = {
359392,
},
["[DND] Kill Credit: Hard Victory"] = {
359393,
},
["[DND] Kill Credit: Fail"] = {
359394,
},
["Strisciatore della Genesi"] = {
359401,
365055,
},
["Camminatore Taracnide"] = {
359402,
365056,
},
["Saltatore Ineffabile"] = {
359403,
365057,
},
["Calcamorte Distorto"] = {
359407,
},
["Bacio Divino di Ohn'ahra"] = {
359408,
395644,
},
["Lontruk del Commerciante Iskaara"] = {
359409,
},
["Zona di Negazione"] = {
359410,
},
["[DNT] Summon Ambusher"] = {
359411,
396863,
397619,
405873,
1255841,
1256128,
1256220,
1267174,
},
["Bufonide Placcato in Oro"] = {
359413,
365058,
},
["Pelagos"] = {
359416,
359417,
365838,
365839,
},
["Aura to check for grouped interact(DNT)"] = {
359418,
},
["[DND] Automa Core"] = {
359419,
},
["Trappola di Contenimento"] = {
359426,
359446,
359447,
359451,
359452,
359717,
360395,
360396,
360615,
365811,
368774,
1218997,
1218998,
1219003,
1219029,
1219031,
},
["Nucleo di Automa"] = {
359427,
359982,
359983,
},
["[DNT] Test Sound Progenitor Bolt"] = {
359428,
},
["[DNT] Ping Clones 2"] = {
359443,
},
["TEST [DNT]"] = {
359444,
},
["credit [DNT]"] = {
359448,
359449,
},
["Vezzeran Teleport [DNT]"] = {
359450,
},
["Dati di Ricerca Raccolti"] = {
359456,
},
["[DNT] Sorceress MC Immunity"] = {
359457,
},
["Raggiungimento di Fase"] = {
359459,
},
["Macchina da Ballo"] = {
359464,
359466,
359468,
359469,
},
["Dispersione Emergente"] = {
359474,
},
["Play IGC: Anduin"] = {
359476,
359477,
367159,
},
["Nucleo del Dominio"] = {
359480,
359481,
359483,
359484,
361110,
},
["[DNT] Generic Primus Image Shader"] = {
359482,
},
["Protolucchetto Fuguelico"] = {
359488,
366046,
366108,
},
["Granpestatura di Primo Fiore"] = {
359490,
},
["Prospezione di Massa del Progenio"] = {
359492,
},
["Vincolo Stigio"] = {
359493,
},
["[DNT] Test Sound Progenitor Nova"] = {
359497,
},
["[DNT] Test Sound Progenitor Big Cone"] = {
359498,
},
["[DNT] Test Sound Progenitor Big Bolt"] = {
359499,
},
["[DNT] Wave Event Cover"] = {
359501,
},
["[DNT] Ping Actors"] = {
359504,
359628,
412749,
},
["[DNT] Broker Flare Area Trigger"] = {
359506,
},
["Smantellatore"] = {
359507,
},
["[DNT] Ping Taelia"] = {
359508,
},
["Anima Cell Spawn Cover [DNT]"] = {
359509,
},
["Elmo del Dominio"] = {
359513,
359591,
359691,
363749,
},
["[DNT] Fight Me"] = {
359516,
},
["[DNT] Ping Darion"] = {
359519,
361406,
361408,
},
["Interferenza Statica"] = {
359525,
},
["Ping Bersaglio"] = {
359527,
359697,
363153,
},
["[DNT] Accept Quest Conversation"] = {
359529,
},
["18° anniversario di WoW"] = {
359530,
},
["Irritato"] = {
359532,
359533,
399777,
441848,
442034,
},
["Catalizzatore della Creazione 1"] = {
359535,
},
["Catalizzatore della Creazione 2"] = {
359536,
},
["Contusione Deterrente"] = {
359538,
},
["[DNT-TEST] Leg Day"] = {
359540,
},
["[DNT-TEST] Temporary Death Screen Effect"] = {
359541,
},
["[DNT-TEST] Time To Save Friends!"] = {
359542,
},
["Memorizzazione"] = {
359543,
362082,
362095,
362098,
362101,
367488,
},
["Baluardo Infuso"] = {
359544,
359547,
359567,
},
["Destriero di Zereth Carcinizzato"] = {
359545,
},
["Esca di Placoderma Precursore"] = {
359558,
},
["Evocazione: Archetipo della Concentrazione"] = {
359559,
},
["[DNT] First Fragment"] = {
359563,
359564,
359583,
},
["[DNT] Second Fragment"] = {
359568,
359569,
359586,
},
["[DNT] Third Fragment"] = {
359570,
359572,
359588,
},
["Mappa d'Esplorazione - Scelta di Torgast Completata"] = {
359574,
},
["[DNT] Cancel All Fragments"] = {
359576,
},
["[DNT] Cancel First Fragment"] = {
359577,
},
["[DNT] Cancel Second Fragment"] = {
359578,
},
["[DNT] Cancel Third Fragment"] = {
359579,
},
["Salto della Fauce verso Torgast"] = {
359581,
359582,
},
["JDP - Test - Enchants"] = {
359584,
},
["Inserimento"] = {
359585,
},
["Beccata Sanguinaria"] = {
359587,
366075,
},
["[DNT] Ping Librarian"] = {
359589,
359598,
},
["[DNT] Ping Clones in Site Vo"] = {
359594,
},
["[DNT] Add Helm Aura"] = {
359595,
},
["[DNT] Award Kill Credit"] = {
359597,
371645,
405856,
407132,
407140,
407673,
414622,
419847,
421803,
422395,
423524,
465495,
468507,
1213281,
1213775,
1213800,
1225829,
},
["[DNT] Cancel Helm Override"] = {
359603,
},
["Evocazione: Eco Risonante"] = {
359604,
},
["Evocazione: Nucleo Omnipotenziale"] = {
359605,
},
["Evocazione: Geordy"] = {
359606,
},
["Kill Credit: Destroy Rubble 1 [DNT]"] = {
359611,
},
["Kill Credit: Destroy Rubble 2 [DNT]"] = {
359613,
},
["Ping Worker Automa [DNT]"] = {
359614,
},
["Kill Credit: Destroy Rubble 3 [DNT]"] = {
359615,
},
["[DNT] Progenitor Barrier"] = {
359616,
},
["[DNT] Ping Bolvar"] = {
359619,
359646,
},
["Vivolpe Liberata"] = {
359622,
},
["Urto Avvizzente"] = {
359629,
361415,
361435,
},
["Console della Storia"] = {
359636,
},
["[DNT] Summon Bolvar's Memories"] = {
359645,
364702,
364704,
364705,
364706,
364710,
364711,
},
["Canale di Prova"] = {
359649,
},
["[DNT] Rana Frightened"] = {
359652,
},
["Raffica di Dispersione"] = {
359653,
359684,
},
["[DNT] Reforge the Helm"] = {
359654,
},
["Egida della Mangiatempeste"] = {
359655,
369431,
},
["Ve'nish Flee at Max Level (DNT)"] = {
359656,
},
["Marchio dell'Artigiano IV"] = {
359661,
359662,
359663,
359664,
359665,
359666,
},
["[DND] Guardian Pings Automa 01"] = {
359667,
},
["Marchio dell'Artigiano dei Primi"] = {
359669,
359670,
359671,
359672,
359673,
359674,
},
["[DND] Guardian Pings Automa 02"] = {
359675,
373898,
},
["[DNT] Pick Up Package"] = {
359676,
369124,
},
["[DND] Summoner Gossip"] = {
359677,
361494,
363310,
},
["Equipaggiamento Incantesimo"] = {
359678,
359719,
360131,
},
["Kit di Rinforzo Scudo"] = {
359679,
},
["[DND] Awaken Visual"] = {
359680,
},
["Kill Credit: Q5 Door [DNT]"] = {
359695,
},
["Ondata dell'Annientamento"] = {
359698,
359704,
},
["Enigmento Infuso"] = {
359699,
},
["Vestigia dell'Eterno"] = {
359700,
359701,
359702,
359703,
},
["Progenityper"] = {
359705,
},
["{DNT} Cancel Shield Repair Aura"] = {
359707,
},
["[DNT] First Complex"] = {
359709,
},
["Evocazione: Gigante Giurafauce"] = {
359711,
359712,
},
["Door Shield [DNT]"] = {
359718,
},
["Raggio Spezzaluce"] = {
359720,
360977,
360990,
361298,
361309,
361312,
364231,
364317,
367144,
373760,
},
["[DNT] Cancel Helm of Domination"] = {
359721,
},
["[DNT] Cancel Summoned Giant"] = {
359722,
},
["[DNT] Ping Summoned Giant"] = {
359723,
},
["Cambio Visuale Circolo"] = {
359724,
1284549,
},
["In Sella a Kbato"] = {
359726,
359730,
},
["Contratto - Illuminati"] = {
359731,
},
["Urto Intrappolante"] = {
359733,
},
["Detonazione Distruttiva"] = {
359734,
360010,
},
["Energia Divergente"] = {
359752,
359940,
},
["Quest Launch - Ch 6 Breadcrumb Quest Name TBD [DNT] - DEPRECATED"] = {
359753,
},
["Periodic Push - Breadcrumb Name TBD (DNT)"] = {
359754,
},
["[DNT] Damage Reduction"] = {
359757,
359759,
},
["[DNT] Kill Credit to Player"] = {
359758,
466468,
},
["Evocazione: Archetipo della Scoperta"] = {
359760,
},
["Piazzamento Litogeno"] = {
359762,
},
["Kbato Kai"] = {
359763,
},
["Pugno di Kbato"] = {
359764,
359765,
},
["Scarabeide di Pocopoc"] = {
359766,
},
["[DNT] The Prince's Carriage - Clean Up"] = {
359767,
},
["Push Quest 2 [DNT]"] = {
359769,
},
["Rintanamento Vorace"] = {
359770,
359777,
364893,
366399,
},
["Caccia degli Antri delle Bestie"] = {
359772,
},
["[DNT] Ping Wave Controller"] = {
359773,
365507,
},
["[DNT] Ongoing Wave"] = {
359774,
365508,
366169,
407180,
},
["[DNT] Wave 2 Complete"] = {
359775,
365512,
473500,
},
["[DNT] Wave 4 Complete"] = {
359776,
365514,
473516,
},
["Polvere di Effimero"] = {
359778,
360104,
360106,
},
["[DNT] The Nathrezim - Mal'Ganis Fight Trigger"] = {
359780,
},
["[DNT] Warning Aura B"] = {
359782,
},
["[DNT] Ping Wave Controller- Wave Complete"] = {
359783,
},
["[DNT] Mal'Ganis Defeat - Force Cast"] = {
359784,
},
["Contratto - Alienatori Illuminati"] = {
359786,
},
["[DNT] Warning Aura A"] = {
359787,
},
["Idroliche da Medie a Basse"] = {
359788,
},
["Idroliche da Basse a Medie"] = {
359789,
},
["Idroliche da Medie ad Alte"] = {
359790,
},
["Nucleo Infuso"] = {
359792,
359800,
359803,
360027,
},
["Semi Volteggianti"] = {
359793,
361361,
},
["Idroliche da Alte a Medie"] = {
359795,
},
["Idroliche da Basse a Alte"] = {
359796,
},
["Quest Launch - Ch 7 Breadcrumb Quest  \"Our Only Hope\" (MDE)"] = {
359798,
},
["Periodic Push - Breadcrumb Name \"Our Only Hope\""] = {
359799,
},
["Idroliche da Alte a Basse"] = {
359802,
},
["Foskystrasza"] = {
359805,
},
["[DNT] Second Complex"] = {
359806,
},
["[DNT] Third Complex"] = {
359807,
},
["[DNT] Dust Aura Trigger"] = {
359808,
},
["Catene dell'Oppressione"] = {
359809,
359811,
362631,
434691,
434710,
434712,
440310,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Evocazione: Vombatide Scavatore"] = {
359813,
},
["Aura Minacciosa"] = {
359815,
364874,
},
["Volo del Sogno"] = {
359816,
362361,
362362,
363502,
},
["Crescita dei Progenitori"] = {
359822,
362574,
364363,
},
["Disvelamento Personale"] = {
359825,
359827,
359840,
359864,
359865,
359885,
359887,
360401,
360402,
360546,
},
["Controllo del Robot Progenitore"] = {
359826,
},
["Progenitor Bot Area Trigger - Damage"] = {
359830,
},
["Taracnide di Pocopoc"] = {
359831,
},
["Trasporto Globo 9.2"] = {
359832,
},
["Uscita Robot dei Progenitori (Teletrasporto)"] = {
359833,
},
["Uscita Robot dei Progenitori (Nessun Teletrasporto)"] = {
359834,
},
["Builder Charge [DNT]"] = {
359835,
},
["Elicide di Pocopoc"] = {
359836,
},
["Credit - Fractal Formation A Examined  [DNT]"] = {
359837,
},
["Utilizzo Globo 9.2"] = {
359841,
},
["Plasmasogni Aggrovigliato"] = {
359843,
},
["[DND] Summon Guardian"] = {
359848,
},
["Colonne in Alto"] = {
359849,
},
["Cosmetic - State Dead (Animation Kit) JIRO"] = {
359850,
},
["Arma Improvvisata"] = {
359851,
359852,
},
["Colonne in Mezzo"] = {
359853,
},
["Colonne in Basso"] = {
359854,
},
["Drakks"] = {
359855,
},
["Lancio \"Arma\""] = {
359859,
359860,
},
["Evocazione: Archetipo del Movimento"] = {
359863,
},
["Vombatide di Pocopoc"] = {
359866,
},
["Pozione di Cura Cosmica"] = {
359867,
359870,
},
["Fioritura Sferzante"] = {
359871,
359873,
364144,
},
["Morte Apparente Permanente (Animazione Sonno + Stordimento) (Nessun Movimento)"] = {
359877,
},
["Geomentale di Pocopoc"] = {
359878,
},
["Lancio Robot"] = {
359880,
359886,
},
["Trasporto Robot 9.2"] = {
359884,
},
["Runa Vantus - Sepolcro dei Primi"] = {
359889,
359890,
},
["Runa Vantus - Sistema di Difesa dei Progenitori"] = {
359892,
359893,
},
["Evocazione: Archetipo dell'Animazione"] = {
359898,
},
["Collisione Colonna"] = {
359899,
359900,
369387,
369388,
},
["Detonazione di Polvere"] = {
359902,
359904,
359905,
},
["Fauci del Tunnel Spaziotemporale"] = {
359908,
359913,
},
["Anima Cell A Summon [DNT]"] = {
359912,
},
["Anima Cell B Summon [DNT]"] = {
359914,
},
["Anima Cell C Summon [DNT]"] = {
359915,
},
["Anima Cell D Summon [DNT]"] = {
359916,
},
["Kill Credit: Q6 Console 1 [DNT]"] = {
359918,
},
["Kill Credit: Q6 Console 2 [DNT]"] = {
359919,
},
["Kill Credit: Q6 Console 3 [DNT]"] = {
359920,
},
["Kill Credit: Q6 Console 4 [DNT]"] = {
359921,
},
["Kill Credit: Q6 Console 5 [DNT]"] = {
359922,
},
["Ping Emeni"] = {
359926,
},
["In Area"] = {
359928,
},
["Erogazione Codice della Storia"] = {
359931,
},
["[PH] Color Picker"] = {
359935,
},
["Anima di Gallina"] = {
359938,
359939,
},
["Mantello Rifrangente"] = {
359942,
},
["Rivelazione Verità"] = {
359944,
},
["Accensione Raggio Doppio"] = {
359946,
},
["Raggi Doppi"] = {
359947,
361890,
},
["Rabbia degli Automa"] = {
359948,
},
["Evocazione: Anellide"] = {
359952,
},
["[DNT] Damage Self"] = {
359954,
},
["``[DNT] Damage"] = {
359955,
},
["[DNT] Ping Wave Controller - Quest Accept"] = {
359957,
},
["Artigli Prosciuganti"] = {
359960,
359964,
362714,
366549,
366550,
366553,
},
["Vene Aperte"] = {
359963,
366551,
},
["Anima di Lontra"] = {
359968,
},
["Anima di Gatto"] = {
359974,
},
["Fendifauce"] = {
359975,
359976,
},
["Dismiss Core Bot (DNT)"] = {
359984,
},
["Impatto Effimero"] = {
359985,
359986,
360023,
360024,
360029,
360094,
360129,
360130,
},
["Cascata di Protoforma"] = {
359987,
363018,
364652,
368853,
},
["Mangiucchiato"] = {
359991,
},
["Evocazione: Cumulo di Polvere"] = {
359993,
359994,
},
["[DND] Ride Customizer Vehicle"] = {
359995,
},
["[DND] Ping Customizer Vehicle for Indirect Ride"] = {
359997,
},
["[PH] Override Spells"] = {
360002,
},
["Cuscinetto di Contenimento"] = {
360005,
360011,
360368,
360383,
360387,
},
["Nube Necrofaga"] = {
360006,
360008,
360012,
360015,
360017,
360181,
360182,
360189,
360386,
366573,
366574,
366575,
366578,
368033,
368063,
},
["Nucleo di Automa Magicamente Regolato"] = {
360007,
360072,
360073,
360074,
},
["Cieli Familiari"] = {
360009,
366646,
},
["Proto-Trama Cosmica"] = {
360013,
360045,
361020,
361394,
},
["Infusione - Purificazione di Cadavere"] = {
360014,
360046,
360065,
360942,
360943,
},
["Pietra Armonizzante Aealica"] = {
360016,
},
["[DND] Leave Vehicle Customizer"] = {
360018,
},
["[DND] Ping Pocopoc to Leave Customizer Vehicle"] = {
360019,
},
["Identità Scelta"] = {
360022,
384590,
403617,
1253989,
1253991,
1253992,
},
["Zona Effimera"] = {
360025,
},
["Ping Saezurah"] = {
360026,
},
["Individuazione della Cassa dei Traditori"] = {
360030,
},
["Cumulo di Polvere"] = {
360031,
},
["Annullamento Evocazione: Cumulo di Polvere"] = {
360032,
360034,
},
["[DND] Aggressive Coroutines Activated"] = {
360033,
},
["[DNT] Ping Summoned Bunny"] = {
360035,
},
["Ping Pelagos"] = {
360036,
},
["Fiery Death [DNT]"] = {
360038,
},
["Evocazione: Protettore"] = {
360039,
360040,
366546,
},
["Evocazione: Guaritore"] = {
360043,
360044,
},
["Coroutine Aggressive Attivate"] = {
360048,
},
["Crescita Esplosiva"] = {
360049,
364344,
364347,
440120,
440121,
440122,
},
["Throw Explosive [DEPRECATED]"] = {
360051,
360052,
},
["Dardo Incatenato"] = {
360059,
365353,
1243573,
},
["[DNT] Ping Kyrian"] = {
360060,
},
["[DNT] Cancel All the Things"] = {
360061,
361281,
},
["[DND] Core as Vehicle Mount - Passenger Visual"] = {
360062,
},
["Pocopoc Cavalcatura"] = {
360063,
362038,
365521,
},
["Toccato dalla Fauce"] = {
360066,
360294,
361471,
364982,
},
["Biting Cold [DNT]"] = {
360068,
},
["Carnage [DNT]"] = {
360071,
},
["Detonazione Magicamente Regolata"] = {
360075,
},
["Evocazione: Pocopoc"] = {
360078,
362639,
},
["[DNT] Tank Combo"] = {
360079,
406221,
},
["[DNT] Dust Bunny Summoned Text"] = {
360085,
},
["Calibrazioni dell'Oblio"] = {
360087,
360091,
360099,
360116,
360309,
360310,
},
["Estensioni con Vele di Aria Pura"] = {
360088,
360367,
360975,
},
["Ululato Disabilitante"] = {
360096,
},
["Nausea da Distorsione"] = {
360098,
},
["Ricettacolo"] = {
360100,
},
["Nucleo Misterioso"] = {
360103,
},
["Congedo: Nucleo di Automa"] = {
360105,
},
["Fessura Effimera"] = {
360113,
360114,
361002,
367838,
},
["Intermezzo della Macchina dell'Oblio A"] = {
360117,
},
["[DNT] Grant Keystone (Timeworn)"] = {
360118,
1255960,
},
["[DND] [Gossip] Catch a Ride"] = {
360119,
},
["Scelta Guaritore"] = {
360120,
},
["Scelta Predatore"] = {
360121,
},
["Scelta Protettore"] = {
360122,
},
["Stendardo Tormentato dell'Opportunismo"] = {
360123,
360124,
},
["Matrice della Genesi Erratica"] = {
360126,
360370,
361287,
},
["School Absorb Test"] = {
360128,
},
["[DND] Mountable Automa Core"] = {
360132,
},
["Protolucchetto Toccatiano"] = {
360133,
},
["Intermezzo della Macchina dell'Oblio B"] = {
360136,
},
["Intermezzo della Macchina dell'Oblio C"] = {
360137,
},
["Peso della Creazione"] = {
360138,
},
["Intermezzo della Macchina dell'Oblio D"] = {
360139,
},
["Intermezzo della Macchina dell'Oblio E"] = {
360140,
},
["Intermezzo della Macchina dell'Oblio F"] = {
360141,
},
["Sacrificio Forzato"] = {
360143,
360147,
},
["Fardello della Creazione"] = {
360144,
},
["Trepidazione Spaventosa"] = {
360145,
360146,
366633,
366634,
},
["Terrore Esplosivo"] = {
360148,
360212,
366474,
366475,
366635,
},
["Aura Cancello Depravato"] = {
360152,
},
["Chest Unlocked"] = {
360153,
364401,
365290,
370679,
},
["Intrappolato nel Vento"] = {
360156,
},
["Granulo Instabile"] = {
360159,
362601,
362622,
362623,
362932,
364485,
366027,
366708,
366714,
},
["Rovesciamento Densità"] = {
360160,
360169,
360170,
360424,
},
["Risoluzione Sdoppiata"] = {
360162,
360256,
360257,
},
["Ali Luccicanti"] = {
360184,
},
["Sovraccarico Cosmico"] = {
360185,
1239578,
1239579,
1239582,
},
["Insaziabile"] = {
360193,
446788,
446794,
446837,
1252863,
1252865,
},
["Stigma Letale"] = {
360194,
470679,
1248010,
},
["Protolucchetto Glissandiano"] = {
360196,
360197,
365273,
},
["Unlock"] = {
360198,
364397,
364411,
},
["Spuntone della Creazione"] = {
360201,
360202,
360203,
360224,
},
["Disvelamento Forma"] = {
360210,
360211,
360217,
360219,
360220,
360221,
360222,
360225,
360226,
360230,
360805,
360938,
360939,
360940,
360941,
360993,
361026,
361518,
362890,
362900,
},
["Modellamento"] = {
360227,
362005,
366628,
},
["Dardo Cosmico"] = {
360228,
366387,
366685,
470222,
1281764,
1286241,
},
["Balzo della Regina dell'Inverno"] = {
360231,
},
["Risoluzione Sdoppiata Completa"] = {
360236,
},
["Forma Collassata"] = {
360240,
},
["Sogni Inquietanti"] = {
360241,
360262,
},
["Balzo del Primus"] = {
360243,
360550,
370047,
},
["Balzo dell'Arconte"] = {
360245,
360544,
370048,
},
["Respinta Automa"] = {
360247,
},
["[DND] Stats Increased"] = {
360248,
364142,
},
["[DND] Stats Increased 1"] = {
360251,
},
["[DND] Stats Increased 2"] = {
360252,
},
["[DND] Stats Increased 3"] = {
360253,
},
["Interior Locus Formulation Visual (DNT)"] = {
360254,
},
["Teleport to Platform 0 (DNT)"] = {
360255,
364014,
},
["Dardo delle Tenebre"] = {
360259,
361251,
364240,
},
["[DNT] Automa Explosion"] = {
360263,
},
["Pilone di Confluenza"] = {
360264,
360266,
360278,
360297,
},
["Maledizione Letargica"] = {
360265,
457149,
},
["[DNT] Defective"] = {
360267,
},
["Sovraccarico Automa"] = {
360268,
360280,
},
["Annientamento Canalizzato"] = {
360270,
360271,
360272,
360273,
},
["Runa della Dannazione"] = {
360279,
360281,
360282,
360336,
},
["[DNT] AIcast Summon Ambusher"] = {
360285,
},
["Teleport to Vessel Chamber (DNT)"] = {
360290,
},
["Credit - Vessel Obtained [DNT]"] = {
360291,
},
["[DNT] Sequence Started"] = {
360296,
},
["Teleport to Firim's Cave [DNT]"] = {
360298,
},
["[DND] Gossip - Pet to Dismount"] = {
360299,
},
["Sciame di Decadimento"] = {
360300,
360302,
},
["Impostazione Disposizione Pavimento P1"] = {
360301,
},
["Sciame di Oscurità"] = {
360303,
360304,
},
["Azzeramento Albero dei Talenti"] = {
360305,
},
["Phase 3 Setup"] = {
360311,
},
["[DNT] Unending Hunger Trigger Check"] = {
360314,
360315,
},
["Pietra dell'Essenza del Divoratore"] = {
360317,
360980,
360984,
368212,
},
["Lucido per Armature Conservante"] = {
360318,
361118,
},
["Sentinella di Soppressione"] = {
360320,
},
["Inizio Sequenza"] = {
360321,
360330,
360341,
360343,
360344,
360345,
360346,
360347,
},
["Potenziamento Cosmico"] = {
360322,
361490,
},
["[DNT] Visible Invisibility Aura"] = {
360331,
},
["Eruzione Cosmica"] = {
360335,
365882,
},
["Mod Velocità Cavalcatura: Cavalcatura Volante/Subacquea Leggendaria"] = {
360339,
},
["Muco Appiccicoso"] = {
360340,
362897,
362899,
401205,
},
["Mantenimento Evocazione: Nadjia la Lamabruma"] = {
360342,
},
["Flusso di Riciclatori"] = {
360349,
360352,
360510,
},
["Visual Effect"] = {
360350,
375645,
},
["Barriera a Guscio"] = {
360351,
361447,
},
["Rituale d'Osseina"] = {
360354,
},
["Conversione dell'Energia"] = {
360355,
360357,
360361,
360362,
366687,
},
["Portale in Entrata"] = {
360358,
385074,
},
["Repulsione dalla Porta"] = {
360363,
},
["Luce del Buco"] = {
360364,
},
["[DNT] Site Vo Lock Visual"] = {
360369,
},
["Sintonizzazione Empia"] = {
360373,
360379,
364540,
364541,
367290,
367874,
369078,
},
["Sciame Furioso"] = {
360374,
360376,
360377,
},
["Tocco Dominante"] = {
360382,
360430,
},
["WIDGET WORKSHOP Dummy Aura - (ADC)"] = {
360385,
},
["Mod Velocità Cavalcatura: Cavalcatura Volante/Subacquea Epica"] = {
360388,
},
["Evocazione: Archetipo della Serenità"] = {
360389,
},
["Mod Velocità Cavalcatura: Cavalcatura Volante/Subacquea Standard"] = {
360390,
},
["[DNT] Summon Al'dalil"] = {
360392,
},
["[DNT] Summon Al'dalil and Rana"] = {
360393,
},
["[DNT] Summon Rana"] = {
360394,
},
["Morte Cadente"] = {
360406,
},
["Espulsione del Nucleo"] = {
360410,
360413,
},
["Impatto Pneumatico"] = {
360414,
},
["Infiltrazione di Terrore"] = {
360417,
360717,
366490,
},
["[DNT] Skolex Beauty Stuff"] = {
360422,
},
["Terreno Empio"] = {
360425,
374271,
},
["Visita Privata"] = {
360426,
360434,
360435,
},
["Evocazione: Vombatide"] = {
360427,
},
["Kill Credit: Q4 Wave Start [DNT]"] = {
360436,
},
["Q4 Wave Start Backup [DNT]"] = {
360437,
},
["Q4 Wave 1 Conversation [DNT]"] = {
360438,
},
["Q4 Wave 2 Conversation [DNT]"] = {
360439,
},
["Q4 Wave 3 Conversation [DNT]"] = {
360440,
},
["Q4 Wave 4 Conversation [DNT]"] = {
360441,
},
["Kill Credit: Q4 Wave Complete [DNT]"] = {
360442,
},
["10.0 Dragon Companion - Racing Minigame - Race Start Gate"] = {
360443,
},
["Trasportatore di Mortis"] = {
360454,
360463,
360477,
360488,
},
["Rispetto per Jani"] = {
360455,
},
["Anima di Sauride"] = {
360456,
},
["Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360460,
},
["CANCEL - Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360461,
},
["Rilascio Nucleo Instabile"] = {
360462,
},
["Semi Magici"] = {
360464,
},
["Lancio Nucleo Instabile"] = {
360465,
360469,
367630,
},
["Misuratore Salute di Azeroth"] = {
360467,
},
["[DNT] Combo Breaker"] = {
360474,
},
["[DNT] Permanent Feign Death (NO Stun, Untrackable, Immune) - Conditioned Anim Visual"] = {
360487,
},
["Attivatore Visibilità di Azeroth"] = {
360507,
},
["Protorete Chiodata"] = {
360508,
},
["Chiodi di Protorete"] = {
360509,
},
["Tendini Acceleranti"] = {
360511,
},
["Exo-Muco Evoluto"] = {
360514,
},
["Mappa d'Esplorazione delle Terretetre"] = {
360518,
},
["[DNT] Abort Conversation"] = {
360519,
360642,
},
["Q4: Kill Credit Backup [DNT]"] = {
360520,
},
["Aura Test (DNT)"] = {
360522,
},
["Q4 Wave End Conversation [DNT]"] = {
360526,
},
["Acqua Cosmica"] = {
360527,
},
["Mappa d'Esplorazione delle Isole Disperse"] = {
360532,
},
["Melee Replacement Aura"] = {
360533,
},
["Mazza Chiodata del Carceriere"] = {
360535,
},
["Protezione Stigia"] = {
360536,
},
["Espulsione Rovinosa"] = {
360538,
},
["Marchio del Cervo delle Rune del Crepuscolo"] = {
360539,
360541,
},
["Marchio del Chirorrore Calcaombra"] = {
360542,
360543,
},
["Marchio della Falenarden Luccicante"] = {
360545,
360547,
360554,
},
["Marchio del Corvo Alanotte"] = {
360548,
},
["Corno della Rovina"] = {
360551,
360557,
},
["[DNT] Start Quest 03 Accept Convo"] = {
360552,
},
["Test Spell [DNT]"] = {
360553,
387726,
},
["[DNT] AIcast Start Q03 Accept Convo"] = {
360555,
},
["Trub'ul"] = {
360567,
},
["Presa Avvizzente"] = {
360568,
360570,
360576,
},
["Forma Destabilizzata"] = {
360573,
},
["Mappa d'Esplorazione di Draenor"] = {
360578,
},
["Mappa d'Esplorazione di Pandaria"] = {
360579,
},
["Mappa d'Esplorazione del Cataclisma"] = {
360581,
},
["Mappa d'Esplorazione di Nordania"] = {
360582,
},
["Mappa d'Esplorazione delle Terre Esterne"] = {
360583,
},
["Campo dell'Essicazione"] = {
360586,
360587,
360588,
360621,
360624,
360626,
},
["Spectral Feline"] = {
360592,
},
["Mappa d'Esplorazione di Zandalar e Kul Tiras"] = {
360593,
},
["[DNT] Injured Wombat Conditioned Anim Visual"] = {
360594,
},
["Materium Frammentato"] = {
360595,
},
["Mappa d'Esplorazione di Kalimdor"] = {
360598,
},
["Mappa d'Esplorazione dei Regni Orientali"] = {
360599,
},
["[DNT] Cancel SQ03 Convos"] = {
360605,
},
["Portale Infernale"] = {
360607,
},
["Oggetti estetici d'Invasione della Legione"] = {
360611,
},
["Zipolo della Forgia di Firim"] = {
360614,
},
["Guardia sull'Attenti"] = {
360616,
},
["Stratagemma di Posizionamento del Residuo"] = {
360617,
366766,
},
["Incisione Dettagli"] = {
360619,
},
["Arma del Primus"] = {
360620,
},
["Effetto Periodico Comandante Immortale"] = {
360622,
},
["Sentinella Prefabbricata"] = {
360623,
360651,
360658,
360840,
360846,
360848,
360849,
360870,
360871,
},
["[DNT] Pick Up & Carry Orb"] = {
360627,
},
["Tocco Mortale dell'Incisore di Rune"] = {
360636,
360687,
360688,
360698,
360700,
360877,
366893,
},
["Immortal Commander Summon Demons"] = {
360637,
},
["[DNT-TEST] Happy Balloon Day!"] = {
360639,
},
["[DNT] Summon Mount Set Training"] = {
360641,
},
["Allineamento"] = {
360645,
372769,
377620,
377636,
440749,
440753,
440755,
440756,
1232100,
1232101,
1232102,
1232132,
},
["Riconfigurazione"] = {
360649,
360650,
360887,
},
["Mappa d'Esplorazione - Scelta dei Campi di Battaglia Completata"] = {
360652,
},
["Scena: Orgoglio"] = {
360653,
},
["Drone di Difesa del Punto"] = {
360654,
360655,
360682,
},
["Materium Instabile"] = {
360656,
360657,
360683,
365315,
368381,
},
["Threads of Fate: Battlegrounds Quest [DNT]"] = {
360660,
},
["Dominio Spericolato"] = {
360661,
360675,
360681,
},
["Kill Credit: Glittering Nest Material"] = {
360663,
},
["Kill Credit: Forgotten Feather"] = {
360664,
},
["Kill Credit: Lost Memento"] = {
360665,
},
["Kill Credit: Dislodged Nest"] = {
360666,
},
["Kill Credit: Anima Laden Egg"] = {
360667,
},
["Kill Credit: Spectral Bound Chest"] = {
360668,
},
["Kill Credit: Displaced Relic"] = {
360669,
},
["Kill Credit: Jeweled Heart of Ezekiel"] = {
360670,
},
["Kill Credit: Infested Vestige"] = {
360671,
},
["Kill Credit: Offering Box"] = {
360672,
},
["Promemoria Roventi"] = {
360673,
360679,
},
["Promemoria Rovente"] = {
360676,
},
["Fiamme Sfuggenti"] = {
360677,
},
["Stivali dell'Apprendista Tritamelma"] = {
360685,
360686,
},
["Influenza del Dominio"] = {
360689,
},
["Evocazione: Archetipo della Molteplicità"] = {
360691,
},
["Calcio del Cavallo della Fauce"] = {
360692,
},
["Rinforzo Volontà"] = {
360694,
360696,
},
["Immunità all'Ammaliamento"] = {
360695,
},
["Protezione dell'Arconte"] = {
360699,
360847,
360853,
360886,
},
["[DNT] Void Zone - Player Control Aura"] = {
360701,
},
["Fenditura Mortale"] = {
360702,
360703,
360704,
360705,
360706,
360742,
},
["Rimbombi"] = {
360713,
369887,
369891,
369892,
415155,
},
["Fenditura Mortale Quattro Accumuli"] = {
360714,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Infusione Instabile"] = {
360719,
360740,
443273,
443274,
446246,
450362,
450389,
450397,
1247999,
1289647,
},
["Consunzione Cosmica"] = {
360721,
},
["Palmata in Volto"] = {
360726,
},
["Generazione Mano"] = {
360729,
360774,
361239,
},
["[DNT] Receive Lure"] = {
360745,
},
["[DNT] Receive Lure no Mats"] = {
360746,
},
["Discesa dal Kbato"] = {
360747,
},
["Esca per Aurelide"] = {
360750,
368790,
369848,
369849,
},
["[DNT] Ping Conversation"] = {
360756,
360757,
},
["Anima Senza Peso"] = {
360758,
},
["Fenditura Mortale Tre Accumuli"] = {
360761,
},
["Fenditura Mortale Due Accumuli"] = {
360762,
},
["Fenditura Mortale Un Accumulo"] = {
360763,
},
["[DNT] Conversation Delay"] = {
360768,
360769,
366851,
378923,
443806,
},
["Nova della Fenditura Mortale"] = {
360770,
360771,
},
["[DNT] RTC"] = {
360772,
361956,
362439,
399691,
},
["Portale di Firim"] = {
360777,
362325,
362367,
362368,
362369,
362370,
362371,
362372,
362373,
362374,
362375,
362376,
362377,
362378,
362379,
362380,
},
["Cast Visual"] = {
360779,
},
["Assalto Umiliante"] = {
360780,
},
["Progenitor Power [DNT]"] = {
360781,
},
["Bloodthorn Infection [DNT]"] = {
360782,
360987,
360989,
},
["Progenitor Power Bar Empty [DNT]"] = {
360783,
},
["Cancel Aura Stacks - Progenitor Power (DNT)"] = {
360784,
},
["Cancel Aura Stacks - Progenitor Power - 20 (DNT)"] = {
360785,
},
["Kill Credit: Sigil Stone"] = {
360786,
},
["Add Aura Stacks - Progenitor Power (DNT)"] = {
360787,
},
["Add Aura Stacks - Progenitor Power + 5 (DNT)"] = {
360788,
},
["Instabilità Cosmica"] = {
360790,
365383,
365989,
},
["Richiamo dell'Ascensione"] = {
360791,
360792,
360793,
360794,
360795,
360796,
360797,
360798,
360838,
361066,
362277,
},
["Evocazione: Archetipo della Metamorfosi"] = {
360800,
},
["Volo: Forte della Perdizione"] = {
360802,
360807,
},
["Volo: Desmotaeron"] = {
360803,
360809,
},
["Segnale delle Forze d'Invasione"] = {
360812,
},
["Manifestazione Automa delle Acquisizioni"] = {
360813,
360815,
},
["Sintetizzazione"] = {
360814,
363032,
363033,
363068,
363130,
363305,
363564,
369789,
},
["Manifestazione Dettagliatore Automa"] = {
360816,
360817,
360818,
},
["Evocazione: Comandante Immortale"] = {
360820,
360821,
},
["Aura di Blocco Segnalatore A"] = {
360822,
},
["Naturalizzazione"] = {
360823,
},
["Summon Koh Shira [DNT]"] = {
360825,
},
["Scaglie Roventi"] = {
360827,
360828,
1245013,
1289618,
},
["Fulmine della Tigre Crepitante Conducente"] = {
360832,
},
["Cancel Dancing Shoes [DNT]"] = {
360833,
},
["Summon the Koh Jiro [DNT]"] = {
360834,
},
["Muco Persistente"] = {
360835,
},
["Summon Koh Riva [DNT]"] = {
360836,
},
["Summon Koh Tissa [DNT]"] = {
360837,
},
["Complete: Event (Perk) [DNT]"] = {
360839,
},
["Kill Credit: Perk 19 Toast [DNT]"] = {
360841,
},
["Kill Credit: Perk 17 Toast [DNT]"] = {
360844,
},
["Protezione del Bastione"] = {
360845,
361067,
361299,
},
["Falciata d'Odio"] = {
360856,
},
["Frenesia di Battaglia"] = {
360857,
},
["Miseria Potenziata"] = {
360862,
},
["Raccolta Miseria"] = {
360863,
},
["Phase Slide"] = {
360865,
},
["Slide"] = {
360866,
},
["Requisizione Reticolo di Protoforma"] = {
360867,
},
["Requisito"] = {
360869,
1246159,
},
["Bacchetta di Ghiaccio"] = {
360872,
},
["Distruzione Imminente"] = {
360876,
370781,
411055,
459537,
459574,
},
["Riduzione Materiale"] = {
360878,
},
["Difese Antiche"] = {
360879,
},
["Marchio del Chirorrore Regale"] = {
360880,
360881,
},
["Marchio del Corvo Alascura"] = {
360882,
360883,
},
["Marchio del Cervo delle Rune di Mezzanotte"] = {
360885,
360895,
},
["Aureola della Creazione"] = {
360891,
},
["Marchio della Falenarden Nera"] = {
360899,
360900,
},
["Detonazione Rifratta"] = {
360906,
366691,
366692,
366693,
},
["Camuffamento del Signore del Terrore"] = {
360911,
},
["Crescendale in Prestito"] = {
360916,
365387,
365390,
365397,
365404,
365414,
},
["Venti della Tempesta"] = {
360917,
},
["I Can Drain This Animate [DNT]"] = {
360925,
},
["Cattura Falena delle Valli"] = {
360926,
},
["Utilizzo Rete dei Silfi"] = {
360936,
},
["Falena Luminosa"] = {
360937,
},
["Sovraccarico Catalizzatore della Creazione"] = {
360945,
367170,
},
["Aura 7 Rune d'Oro"] = {
360946,
},
["Assalto Spericolato"] = {
360947,
360948,
},
["Vista Potenziata"] = {
360949,
441000,
},
["Draco delle Alture"] = {
360954,
},
["Patto Bestiale"] = {
360955,
},
["Raffica Sconcertante"] = {
360956,
360959,
360960,
360963,
360964,
360981,
360982,
360983,
360985,
361018,
361863,
361881,
361882,
364289,
367882,
},
["Luogo da Ricognizione"] = {
360962,
366319,
366320,
366321,
366322,
},
["Gruppo d'Assalto"] = {
360966,
360972,
378957,
389881,
459690,
1221386,
},
["Scansione Reliquia"] = {
360976,
},
["Evocazione: Archetipo della Predazione"] = {
360986,
},
["Nuovamente Kyrian"] = {
360991,
},
["Q9 Conversation [DNT]"] = {
360997,
},
["Ondata della Disintegrazione"] = {
360998,
360999,
361000,
361001,
},
["Rilascio di Effimero"] = {
361004,
},
["Rimuovifrutta"] = {
361005,
361006,
361007,
361008,
361009,
361046,
},
["Distruzione Forzata"] = {
361011,
361012,
},
["Teletrasporto alla Lobby"] = {
361013,
},
["Coperto di Frutta"] = {
361014,
377442,
},
["Chiusura della Runa della Dannazione"] = {
361015,
},
["Sentinella d'Aggressione"] = {
361016,
},
["Potere Sensoriale"] = {
361021,
361022,
},
["Imboscata di Lucefitta"] = {
361023,
},
["Lama del Ladro"] = {
361024,
},
["Assassinio di Lucefitta"] = {
361042,
363124,
},
["Squarcio Sanguinante"] = {
361049,
},
["Cosmetic - Progenitor Beam Channel (DNT)"] = {
361050,
},
["Detonazione d'Energia dei Progenitori"] = {
361051,
},
["Fine dei Giochi!"] = {
361054,
},
["Evocazione: Salamandra"] = {
361068,
389552,
},
["Evocazione: Elementale delle Alghe"] = {
361070,
361087,
},
["In Sella al Nemaranide Accelerato"] = {
361071,
361072,
361173,
361174,
},
["Salto Alto"] = {
361073,
},
["Evocazione: Bestia dei Fiumi"] = {
361075,
},
["Evocazione: Idra"] = {
361076,
},
["Evocazione: Lumacone"] = {
361077,
412330,
},
["Evocazione: Strillaspine"] = {
361079,
361125,
},
["Balzo della Distanza"] = {
361080,
},
["Analisi Fenditura"] = {
361081,
},
["Acquaschianto"] = {
361082,
},
["Caduta di Rana"] = {
361084,
361086,
},
["Stendardo Codificato dell'Opportunismo"] = {
361085,
},
["Celerità d'Ultraluce"] = {
361088,
367222,
},
["Ricordo: Libero Arbitrio 01"] = {
361089,
},
["Stendardo Ammantato dell'Opportunismo"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Ricordo: Libero Arbitrio 02"] = {
361092,
365075,
},
["Ricordo: Libero Arbitrio 03"] = {
361093,
364964,
},
["Azzeramento Totale Storia Redenzione della Congrega"] = {
361094,
},
["Pilone di Confluenza Potenziato"] = {
361097,
361099,
361100,
361101,
361109,
361121,
361122,
},
["Lingua Appiccicosa"] = {
361124,
361159,
},
["Credit - Progenitor Power Bar Filled  [DNT]"] = {
361130,
},
["Ricordo: Libero Arbitrio"] = {
361133,
361134,
361674,
364767,
365302,
},
["Vortice d'Aria"] = {
361148,
},
["Inizio Rotolamento - Fine Rotolamento"] = {
361153,
},
["[DNT] KC: Channel Rift"] = {
361154,
},
["Evocazione: Archetipo della Sopravvivenza"] = {
361157,
},
["[DNT] Accept Quest QID64778"] = {
361161,
},
["Veicolo"] = {
361163,
361984,
361985,
363315,
369094,
377171,
383367,
383743,
392590,
401565,
401639,
441276,
462520,
1237910,
},
["Ritorno al Punto più Alto"] = {
361164,
},
["Beholder Commander Periodic"] = {
361166,
},
["Evocazione Demoni del Comandante Osservatore"] = {
361167,
},
["Evocazione: Incantatore Eredar"] = {
361168,
},
["Calamità Controllata"] = {
361169,
361188,
361201,
},
["Dardo della Vilfiamma"] = {
361170,
},
["Richiamo del Bufonide Saltellante"] = {
361171,
},
["Evocazione: Combattente Eredar"] = {
361172,
},
["Animazione: Planata"] = {
361177,
},
["Ritorno di Massa"] = {
361178,
461528,
},
["Osservazione Debolezza"] = {
361180,
},
["Possesso"] = {
361181,
},
["Not Enough Energy"] = {
361182,
},
["Mal'Ganis"] = {
361185,
},
["Kin'tessa"] = {
361186,
},
["[DNT] Flying Bot Friend for Jiro"] = {
361194,
},
["Ondata di Riciclatori Potenziata"] = {
361196,
361197,
361198,
},
["Pacificazione Cosmica"] = {
361199,
},
["Riallineamento"] = {
361200,
368493,
382129,
},
["[DNT] Hello Darkness"] = {
361202,
361203,
363663,
},
["Dominio Invadente"] = {
361210,
361214,
361216,
361225,
363399,
},
["Richiamo degli Smembrati"] = {
361218,
},
["Stretta Dolorosa"] = {
361221,
},
["Viaggio al Crogiolo"] = {
361222,
},
["Aiuto da Selvarden"] = {
361224,
},
["Mani in Alto"] = {
361228,
361230,
},
["Mina Punitrice"] = {
361231,
361232,
361236,
361257,
367998,
367999,
368001,
368002,
368004,
368005,
},
["Lancio Guanto"] = {
361233,
},
["Automa Core Summoned by Oracle (DNT)"] = {
361240,
},
["Il Vuoto"] = {
361241,
361242,
361501,
361832,
361834,
400659,
},
["Annullamento Picchiata"] = {
361247,
},
["[DNT] In the Grotto"] = {
361255,
},
["Aiuto da Maldraxxus"] = {
361256,
},
["Aiuto dal Bastione"] = {
361258,
},
["Respinta della Mina Punitrice"] = {
361260,
368013,
},
["Portale di Pesca"] = {
361264,
361265,
361267,
361269,
361328,
361329,
361339,
361344,
361350,
361359,
},
["In sella al Dragone dell'Animum"] = {
361272,
},
["[DNT] Add All Fragments"] = {
361275,
},
["Raffica Inchiodante"] = {
361277,
361278,
362347,
362354,
365894,
},
["[DNT] Kill Credit: Librarian in Place"] = {
361279,
},
["Balzo di Denathrius"] = {
361283,
},
["Infradiciato dalla Cascata"] = {
361285,
},
["Balzo dalla Sporgenza di Denathrius"] = {
361290,
370051,
},
["Scarica Finale"] = {
361292,
},
["Scintille di Potere"] = {
361293,
361295,
},
["Balzo della Sporgenza della Regina dell'Inverno"] = {
361296,
370050,
},
["Consulted with Firim [DNT]"] = {
361297,
},
["Ragnatela dell'Occultamento"] = {
361306,
361307,
361308,
},
["Mandibola Acida"] = {
361310,
361311,
},
["Effetto Periodico Comandante Ragno"] = {
361314,
},
["Evocazione Demoni del Comandante Ragno"] = {
361315,
},
["Evocazione: Ragno Acido"] = {
361317,
},
["Evocazione: Ragno Sanguisuga"] = {
361318,
},
["Evocazione: Comandante della Legione"] = {
361319,
},
["Evocazione: Comandante Ragno"] = {
361320,
361321,
},
["Evocazione: Comandante Osservatore"] = {
361322,
361323,
},
["Receive Sylvanas (DNT)"] = {
361331,
},
["Zona di Distruzione"] = {
361334,
361335,
},
["Nucleo Evocato"] = {
361336,
361420,
},
["Nucleo di Distruzione"] = {
361338,
361719,
},
["[DND] Create Cypher Anima Cell"] = {
361340,
},
["Nuclei di Distruzione"] = {
361341,
},
["[DNT] Axolotl Color Transform"] = {
361345,
},
["[DND] Create Cypher Anima Cell - Aura"] = {
361346,
},
["[DND] Create Cypher Anima Cell Maintain Summon"] = {
361347,
},
["Incantesimo Test Pilone del Carceriere"] = {
361349,
},
["Sparizione del Nucleo"] = {
361352,
},
["[DNT] Hulk Damaged"] = {
361354,
361355,
},
["Percettialico"] = {
361356,
366353,
367172,
367262,
},
["Rigialico"] = {
361357,
366352,
367171,
367261,
},
["Alacrialico"] = {
361358,
366355,
367096,
367260,
},
["[DNT] Generic - Centaur - Falconeer Aura"] = {
361360,
},
["Arco dell'Annientamento"] = {
361362,
361363,
361366,
361367,
361403,
361418,
361513,
362861,
},
["[DNT] Buff Console Locked - A"] = {
361369,
},
["Assalto Dissuasore"] = {
361387,
},
["Cosmetic - Progenitor Spawn Missile (DNT)"] = {
361388,
},
["Dissuasione Oscura"] = {
361390,
},
["[DNT] Buff Console Locked - B"] = {
361391,
},
["Immagine Speculare di Mal'Ganis"] = {
361397,
},
["Evocazione: Archetipo della Scaltrezza"] = {
361400,
},
["[DNT] Summon Darion's Memories"] = {
361412,
361414,
364716,
364717,
364718,
364720,
364721,
},
["Esplosione di Decadenza"] = {
361417,
},
["[DNT] Fire Infused"] = {
361422,
},
["[DNT] Blood Infused"] = {
361432,
},
["Fardello della Vita"] = {
361433,
},
["Credit - Fractal Formation B Examined  [DNT]"] = {
361436,
},
["Credit - Fractal Formation C Examined  [DNT]"] = {
361437,
},
["Missili di Sangue"] = {
361438,
},
["Play RTC: Oracle Vision (DNT)"] = {
361440,
},
["[DNT] Repository Entrance"] = {
361446,
},
["Teleport In Front of Target [DNT]"] = {
361449,
},
["Saliva Indurita"] = {
361450,
361452,
361453,
},
["Riambiguazione di Massa"] = {
361455,
},
["Magic Fractal Channel to Oracle Bunny (DNT)"] = {
361457,
},
["Quasar Collassante"] = {
361461,
},
["Campo di Quasar Collassante"] = {
361462,
},
["[DNT] Summon Anduin's Memories"] = {
361464,
361465,
361472,
361496,
364725,
364726,
364728,
364729,
364730,
},
["[DNT] Ping Anduin"] = {
361466,
361467,
361645,
361649,
},
["[DNT] Cancel Anduin's Memories"] = {
361473,
},
["Ricerca Giocatori"] = {
361476,
393555,
393558,
},
["Evocazione: Protettore Automa"] = {
361477,
361478,
361480,
361482,
361483,
361484,
},
["[DNT] Enable Toss Shard Extra Button"] = {
361491,
},
["Lancio Scheggia di Fauciacciaio"] = {
361493,
365737,
365741,
365753,
365755,
365757,
365782,
365787,
365792,
},
["Avvizzimento"] = {
361498,
374961,
375687,
396102,
397192,
413712,
445465,
445468,
445474,
1279686,
},
["[DND] Take Over Counter"] = {
361499,
},
["Forza della Mente"] = {
361502,
},
["Teletrasporto: Scenario Dea-Sovrana"] = {
361503,
},
["Teletrasporto: Distorsione Fatua"] = {
361504,
},
["Teletrasporto: Antro della Madre degli Imp"] = {
361506,
},
["[DNT] Set Keystone Map: Neltharion's Lair"] = {
361521,
},
["[DNT] Set Keystone Map: Court of Stars"] = {
361522,
},
["[DNT] Set Keystone Map: Darkheart Thicket"] = {
361523,
},
["[DNT] Set Keystone Map: Vault of the Wardens"] = {
361524,
},
["[DNT] Set Keystone Map: Black Rook Hold"] = {
361525,
},
["[DNT] Set Keystone Map: Eye of Azshara"] = {
361526,
},
["Impatto Ingemico"] = {
361531,
},
["Segnalatore Automa"] = {
361532,
361561,
},
["Evocazione: Corvo del Fuoco"] = {
361538,
361540,
390337,
},
["Disambiguazione di Massa"] = {
361539,
},
["Evocazione: Lumaca"] = {
361541,
361543,
367438,
},
["Reliquia della Mira"] = {
361542,
},
["Evocazione: Magmammut"] = {
361545,
361547,
390330,
},
["Idroliche da Basse a XAlte"] = {
361546,
},
["Evocazione: Elementale della Lava"] = {
361549,
361550,
},
["[DND] Pocopoc Sad"] = {
361554,
},
["Idroliche da XAlte a Basse"] = {
361555,
},
["Sputo Pungente"] = {
361556,
362851,
362853,
},
["Ping Segnalatore Automa"] = {
361558,
},
["Nucleo Cosmico"] = {
361559,
362770,
366614,
},
["Seme Avvizzente"] = {
361560,
},
["Dardo della Fauce"] = {
361563,
361564,
366180,
},
["[DNT] Die in Frost"] = {
361565,
},
["Semi Avvizzenti"] = {
361566,
361567,
361568,
},
["Evocazione: Archetipo della Malizia"] = {
361572,
},
["Idroliche da Medie a XAlte"] = {
361574,
},
["Nova Avvizzente"] = {
361579,
361581,
},
["Impeto Turbinante"] = {
361584,
376359,
442180,
447981,
1225962,
1227921,
},
["[DND] Override Spell - Wombat Ability Rank 00"] = {
361585,
},
["Spinta Sinistra"] = {
361586,
},
["Scarica di Effimero"] = {
361588,
},
["[DND] Pocopoc is sad"] = {
361590,
},
["Energia di Pocopoc"] = {
361591,
},
["Spinta Destra"] = {
361592,
},
["Riallineamento Densità"] = {
361594,
},
["Eruzione Effimera"] = {
361597,
},
["Caricamento Matrice"] = {
361599,
},
["Carica Sismica"] = {
361602,
368669,
368670,
368746,
463081,
463084,
463088,
463093,
463094,
463099,
},
["[DNT] Grid Test"] = {
361603,
369736,
369737,
},
["Hydrolics XHigh to Medium"] = {
361605,
},
["Idroliche da Alte a XAlte"] = {
361606,
},
["Idroliche da XAlte a Alto"] = {
361611,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Lich Cosmetico"] = {
361615,
},
["Pugni della Furia Terrigena"] = {
361622,
362349,
398378,
398379,
398382,
398383,
398389,
398390,
},
["Dominio Inevitabile"] = {
361624,
361644,
361653,
361722,
363490,
363827,
},
["Gelatina Ambistomide"] = {
361627,
},
["Trasporto Scheggia di Fauciacciaio"] = {
361631,
},
["Marchio dell'Esilio"] = {
361632,
361636,
},
["[DNT] Ambystan Goop Impact"] = {
361634,
},
["Phil Test Spell"] = {
361639,
},
["[DNT] Maw Infused"] = {
361640,
},
["Aspirazione Bacino"] = {
361643,
},
["[DNT] Wave Event Area Visual"] = {
361646,
},
["[DNT] Summon Mawbound Monstrosity"] = {
361648,
},
["Barriera Aspirata"] = {
361651,
363779,
},
["[DNT] KCtP: Metal Fragment Thrown"] = {
361655,
},
["[DND] Summoner Gossip - Coreless JIRO"] = {
361656,
},
["[DNT] Blocking Invader"] = {
361659,
},
["[DNT] Progress Event"] = {
361662,
361665,
},
["Difesa di Kodah"] = {
361663,
},
["Pilone in Uso"] = {
361664,
},
["Trasportatore Pilone Fuori dal Combattimento"] = {
361666,
},
["Clone Target (DNT)"] = {
361668,
},
["[DNT] Axolotl Step Damage Aura"] = {
361670,
},
["Polvere del Trasportatore di Mortis"] = {
361673,
},
["Missili Spaccaterra"] = {
361675,
361676,
361677,
362009,
362011,
365285,
369648,
369649,
369880,
369881,
},
["[DNT] Carrying Mawmetal Shard A (Flag)"] = {
361679,
},
["[DNT] Carrying Mawmetal Shard B (Flag)"] = {
361680,
},
["Visuale di Stato della Calamità"] = {
361685,
},
["Visuale Incantesimo Calamità"] = {
361686,
361687,
},
["Passo Potente"] = {
361691,
361692,
361694,
},
["[DNT] Creature Color Transform - Kill Credit"] = {
361701,
},
["[DNT] Toad Color Transform"] = {
361706,
},
["Conversione Automa"] = {
361708,
},
["[DND] Cypher Console Decal - Numeric"] = {
361710,
},
["La Tua Reputazione Ti Precede"] = {
361711,
},
["[DNT] Wombat Color Transform"] = {
361713,
},
["[DNT] Stag Color Transform"] = {
361714,
},
["[DND] Cypher Console Decal - Verbal 1"] = {
361715,
},
["[DND] Cypher Console Decal - Glyphic"] = {
361716,
},
["[DND] Cypher Console Decal - Interface 1"] = {
361717,
},
["Contrails Test"] = {
361720,
},
["Glifo - Fungo Selvaggio"] = {
361721,
362412,
},
["Scheggia della Calamità"] = {
361723,
},
["Kill Credit: E'rnee"] = {
361725,
},
["[DNT] E'rnee Tiny Shrink Aura"] = {
361726,
},
["[DNT] Destination Marker"] = {
361729,
},
["Kill Credit: Toad"] = {
361731,
},
["Kill Credit: Wombat"] = {
361732,
},
["Kill Credit: Stag"] = {
361733,
},
["Infusione della Fama"] = {
361734,
370359,
},
["[DNT] Portal Effect"] = {
361737,
},
["Piazzamento Scheggia"] = {
361747,
361812,
361823,
361826,
},
["Aureola Disintegrante"] = {
361750,
361751,
361752,
362418,
362805,
363198,
363199,
363200,
363890,
365373,
367236,
367450,
368020,
368223,
368224,
368225,
368229,
368231,
368232,
368233,
368234,
368794,
368943,
369322,
},
["Avviatore di Portali"] = {
361754,
},
["L'amico di un amico: Baronessa Vashj"] = {
361758,
},
["Comunione Armonica"] = {
361759,
361763,
},
["Dardo dell'Ispirazione"] = {
361761,
361964,
},
["L'amico di un amico: Dama Baccaluna"] = {
361764,
},
["L'amico di un amico: Mikanikos"] = {
361765,
},
["L'amico di un amico: La Contessa"] = {
361766,
},
["L'amico di un amico: Alexandros Mograine"] = {
361767,
},
["L'amico di un amico: Capitano della Caccia Korayn"] = {
361768,
},
["L'amico di un amico: Polemarco Adrestes"] = {
361769,
},
["L'amico di un amico: Squartacus e Mazzafaccia"] = {
361770,
},
["L'amico di un amico: Chufa"] = {
361771,
},
["L'amico di un amico: Custode delle Cripte Kassir"] = {
361772,
},
["L'amico di un amico: Droman Aliothe"] = {
361773,
},
["[DNT] Prompt Glyph A"] = {
361774,
},
["L'amico di un amico: Gran Maestro Vole"] = {
361775,
},
["L'amico di un amico: Kleia e Pelagos"] = {
361776,
},
["[DNT] Prompt Glyph B"] = {
361777,
},
["L'amico di un amico: Architetto della Piaga Marileth"] = {
361778,
},
["L'amico di un amico: Sika"] = {
361779,
},
["L'amico di un amico: Testaroccia"] = {
361780,
},
["Pocopoc Controlled (DNT)"] = {
361781,
},
["Alfiere della Festa Definitivo"] = {
361792,
},
["[DNT] E'rnee Avg Aura"] = {
361793,
},
["[DNT] E'rnee Big Aura"] = {
361794,
},
["Confirmation: Missing Guest RSVPs [DNT]"] = {
361795,
},
["Cover: Queue + Check if Missing Guests [DNT]"] = {
361796,
},
["Vessel Ping Pocopoc (DNT)"] = {
361797,
},
["Start Vision Quest (DNT)"] = {
361798,
},
["Fractal Channel Orb Bunny to Popopoc (DNT)"] = {
361799,
},
["Benedizione dei Silfi della Notte"] = {
361801,
},
["Sigillo del Bastione"] = {
361803,
361805,
},
["Benedizione del Bastione"] = {
361804,
},
["Sigillo di Revendreth"] = {
361806,
361808,
},
["Alacrità dei Venthyr"] = {
361807,
},
["Sigillo di Maldraxxus"] = {
361809,
361811,
},
["Potere del Necrosignore"] = {
361810,
},
["[DND] Coreless Jiro - Flag Tracking Quest"] = {
361824,
},
["Flagello dell'Esiliato"] = {
361829,
},
["Dono della Creazione"] = {
361831,
364879,
},
["Allontanamento Cosmico"] = {
361833,
361835,
361838,
368097,
},
["[DNT] Crown of Wills"] = {
361837,
},
["[DNT] Assign Prompts"] = {
361840,
},
["Resistenza al Dominio"] = {
361841,
},
["Channel from Pylon Bunny to Pocopoc (DNT)"] = {
361842,
},
["Mantenimento Evocazione: Anziana Ara"] = {
361843,
},
["[DNT] Resist Domination Trigger"] = {
361844,
361845,
},
["[DNT] 1st Prompt"] = {
361846,
},
["[DNT] Aura Clean Up"] = {
361847,
},
["[DNT] Play Glyph A"] = {
361849,
},
["Evocazione: Anziana Ara"] = {
361851,
},
["Tremore Cosmico"] = {
361853,
363994,
363996,
},
["Sofferenza della Calamità"] = {
361855,
},
["Forgia di Protoforme"] = {
361856,
},
["[DND] Consume Currency"] = {
361857,
},
["[DNT] Shard FX"] = {
361858,
},
["[DNT] Spawn Random Wave"] = {
361859,
},
["[DND] Coreless Jiro - Push Reward"] = {
361860,
},
["[DNT] Inoculated"] = {
361865,
},
["Protezione Pungente"] = {
361868,
361896,
363819,
363821,
},
["Channel Pocopoc to Big Orbs (DNT)"] = {
361878,
},
["Rimozione Potenza Necromantica"] = {
361883,
},
["Raggio Quadruplo"] = {
361885,
361893,
361894,
},
["10 Offerte Grate"] = {
361886,
},
["Q4 Wave 3 Death Conversation [DNT]"] = {
361887,
},
["[DND] Coreless Jiro - Interact Visual"] = {
361888,
},
["[DNT] Waterfall Magic Impact"] = {
361892,
},
["Presa del Frammento di Chiave"] = {
361899,
},
["Trasporto Frammento di Chiave"] = {
361900,
},
["[DNT] Progenitor Dissolve"] = {
361902,
},
["Ombre Manifeste"] = {
361913,
361915,
364996,
367881,
},
["FX Test Spell [DNT]"] = {
361914,
406986,
},
["Prisma Spezzato"] = {
361916,
368363,
368527,
368908,
},
["Pocopoc Percettivo"] = {
361917,
361926,
361927,
361928,
361968,
361969,
},
["Trasporto Contenitore d'Acqua"] = {
361919,
365331,
365432,
},
["Taglia"] = {
361920,
},
["Carica Effimera"] = {
361922,
361939,
362051,
362314,
362315,
},
["PARTENZA!"] = {
361936,
361942,
362868,
363786,
363808,
},
["Pilone Dominato"] = {
361944,
361994,
},
["Forma Completa"] = {
361945,
},
["[DNT] Temp Raid Warning"] = {
361946,
},
["Copia di Chiave del Potere (Cosmetica)"] = {
361947,
},
["Lingua Verbale I"] = {
361948,
361961,
},
["1.000 Animum"] = {
361952,
},
["[DNT] Scene - Ch7"] = {
361954,
},
["[DNT] Post RTC RP Event"] = {
361955,
},
["[DNT] Tracking Action (from gossip)"] = {
361957,
},
["[DNT] Trigger Water Effects"] = {
361958,
365329,
365434,
},
["[DNT] Cancel Waterfall Aura"] = {
361959,
},
["Zona Velenosa"] = {
361960,
361962,
},
["Incredible!"] = {
361963,
},
["Assalti Infusi"] = {
361965,
361966,
374788,
406305,
406311,
406313,
406494,
407300,
1252117,
1260214,
},
["Infusione Scatenata"] = {
361967,
},
["[DND] Cooldown"] = {
361971,
},
["[DNT] Carrying Mawmetal Shard C (Flag)"] = {
361972,
},
["[DNT] Carrying Mawmetal Shard D (Flag)"] = {
361973,
},
["[DNT] Awakening Participation"] = {
361977,
},
["Risveglio del Servitore"] = {
361978,
},
["[DNT] Awakening Ritual Position"] = {
361980,
},
["[DNT] Ritual Effect"] = {
361982,
},
["Combo d'Attacco"] = {
361983,
},
["Inno degli Eterni"] = {
361988,
365382,
},
["Rimozione Pilone"] = {
361995,
},
["Impostazione"] = {
361996,
},
["Dissoluzione Pilone"] = {
361997,
},
["Piccone degli Automa"] = {
361998,
},
["Lingua Metriale"] = {
362000,
},
["Lavoro da Costruttore"] = {
362001,
362002,
},
["Vulnerabilità Infusa"] = {
362008,
},
["Fine dell'Eternità"] = {
362012,
363542,
363543,
365725,
},
["Blasphemy Success Visual"] = {
362014,
},
["Cortina di Sangue"] = {
362016,
362018,
362021,
362115,
},
["[DNT] Ping: Approach comment"] = {
362017,
362026,
362029,
362032,
1225488,
},
["Dono della Genesi"] = {
362022,
},
["Dono della Nascita"] = {
362023,
},
["Dominio Inarrestabile"] = {
362024,
362028,
362030,
362058,
364250,
364288,
364292,
367851,
},
["[DND] Coreless Jiro - Summon Jump Point"] = {
362027,
},
["[DNT] AIcast Conversation"] = {
362033,
},
["Test cone attack :)"] = {
362034,
},
["Sessile Creature - Player Tester"] = {
362035,
362037,
},
["[DND] Power Bar - Mount"] = {
362036,
},
["[DND] Cancel Pet Upgrades"] = {
362041,
},
["[DNT] Progenitor Heal Cosmetic"] = {
362044,
},
["[DNT] Despawn Ritual Clones"] = {
362045,
},
["Missili Spezzaterra"] = {
362048,
369652,
369653,
369654,
369655,
369656,
369657,
},
["Baluardo della Volontà"] = {
362053,
},
["[DNT] Progenitor Visuals"] = {
362061,
},
["Memorizzato"] = {
362062,
362094,
362097,
362100,
},
["Comprensione Jiro"] = {
362063,
},
["[DNT] Cancel Memorize"] = {
362065,
},
["Lingua: Metriale"] = {
362066,
},
["Lingua Glifica 1"] = {
362067,
},
["Language - Glyphic 1"] = {
362068,
},
["Language - Glyphic 2"] = {
362069,
},
["Language - Interface 1"] = {
362070,
},
["Language - Interface 2"] = {
362071,
},
["Understand Jiro - Text Aura |L291-Title test|l"] = {
362072,
},
["Conferimento Fantaplasma"] = {
362073,
},
["Espulsione Cosmica"] = {
362077,
362081,
364992,
364994,
364995,
365343,
365344,
365345,
365346,
365347,
370159,
},
["Conoscenza Esplosiva"] = {
362084,
},
["Rallentamento Durante il Lancio"] = {
362087,
},
["Irregolarità Cosmica"] = {
362088,
},
["[DNT] Maw Visuals"] = {
362090,
},
["Aggregazione Riluttante"] = {
362092,
362280,
},
["[DNT] Progenitor Dissolve Out"] = {
362102,
},
["Chiavi del Potere Visibili"] = {
362104,
},
["[DNT] Push RP Event"] = {
362105,
367304,
},
["Attizzatore di Portali"] = {
362106,
362107,
},
["Portal Ping (DNT)"] = {
362108,
},
["Tracciatore del Portale"] = {
362109,
},
["Cosmic Energy Pool R8 (DNT)"] = {
362110,
},
["Add Aura Stacks - Progenitor Power + 3 (DNT)"] = {
362111,
},
["Add Aura Stacks - Progenitor Power +3 (TAP LIST) [DNT]"] = {
362112,
},
["Effimero Surriscaldato"] = {
362114,
365389,
365994,
},
["Frammenti Effimeri"] = {
362116,
362117,
362118,
362119,
365416,
},
["Cadaveri Esplosivi"] = {
362120,
362121,
362122,
362123,
362124,
362126,
362127,
362128,
},
["Passi Sismici"] = {
362129,
362130,
362131,
369883,
393394,
393395,
393397,
393399,
},
["Rifugio dell'Animum"] = {
362133,
362134,
362270,
364869,
364870,
364897,
364899,
},
["Assalti Corrotti"] = {
362136,
362171,
362184,
364190,
},
["Ferita Corrotta"] = {
362137,
362138,
362172,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
},
["Tacchetti Chiodati"] = {
362141,
},
["Blocker Aura: Ability 2 (Dirt) [DNT]"] = {
362142,
},
["Blocker Aura: Ability 3 (Dirt) [DNT]"] = {
362143,
},
["Blocker Aura: Ability 4 (Dirt) [DNT]"] = {
362144,
},
["Blocker Aura: Ability 5 (Dirt) [DNT]"] = {
362145,
},
["Blocker Aura: Ability 6 (Dirt) [DNT]"] = {
362146,
},
["Autorità Assoluta"] = {
362147,
362159,
362160,
364024,
364025,
364028,
},
["Aiuto Prezioso"] = {
362148,
413237,
},
["Falange Ascesa"] = {
362149,
},
["Promemoria Doloroso"] = {
362151,
},
["Maestria dell'Ombra"] = {
362152,
},
["[DNT] Corpse Catcher Marker"] = {
362153,
},
["Raffica del Dubbio"] = {
362155,
362156,
362157,
},
["Maestria della Decadenza"] = {
362158,
},
["Sistema degli Amici"] = {
362167,
},
["Urto d'Espulsione"] = {
362168,
362175,
},
["Set: Tenuta da Battaglia di Crinocorvo"] = {
362169,
},
["Initial Monk"] = {
362170,
},
["Monocolo di Jeb"] = {
362176,
},
["Gesso dalla Presa Instancabile"] = {
362185,
},
["[DNT] Ping Orb"] = {
362187,
362199,
},
["Auto-Arpionatore"] = {
362191,
367105,
},
["Miseria Implacabile"] = {
362192,
},
["Pozione dello Scudo"] = {
362197,
372010,
},
["[DNT] Cancel Orbs"] = {
362203,
},
["Fusione di Potere"] = {
362204,
},
["Vomboplà!"] = {
362209,
362210,
362215,
},
["Inizio Missioni Fase 8 Capitolo 4"] = {
362223,
},
["Evocazione:Aura Jaina"] = {
362225,
},
["Evocazione: Aura Thrall"] = {
362226,
},
["Evocazione: Dervishian"] = {
362229,
362230,
369730,
},
["Evocazione: Tethalash"] = {
362259,
362260,
},
["Evocazione: Nethalan"] = {
362262,
362263,
},
["Radiazione di Quasar"] = {
362271,
362272,
362273,
362274,
},
["Collasso Celestiale"] = {
362275,
},
["Trasformazione dell'Ospite Lussurioso"] = {
362286,
},
["Scossa Sismica Infusa"] = {
362287,
362288,
363964,
},
["Settimana dei Codici 8"] = {
362290,
},
["Espulsione Geofusa"] = {
362291,
362292,
362294,
},
["Settimana dei Codici 1"] = {
362295,
},
["Settimana dei Codici 2"] = {
362296,
},
["Settimana dei Codici 3"] = {
362299,
},
["Settimana dei Codici 4"] = {
362300,
},
["Settimana dei Codici 5"] = {
362301,
},
["Trasformazione del Signore della Notte"] = {
362302,
},
["[DNT] Summon Overgrowth"] = {
362303,
},
["Settimana dei Codici 6"] = {
362304,
},
["Settimana dei Codici 7"] = {
362305,
},
["Disattivazione Barriera - Est"] = {
362306,
},
["[DNT] Interact Console - Effects"] = {
362307,
},
["JDP - Test - ScreenEffect"] = {
362311,
},
["[DNT] Enable Energize Orb Extra Button"] = {
362322,
},
["Potenziamento Globo"] = {
362323,
},
["Trasformazione della Consorte Zelante"] = {
362324,
},
["Bocciolo del Mangiapeccati"] = {
362328,
362329,
},
["[DNT] KCtP: Orb Energized"] = {
362330,
},
["pscar test trinket"] = {
362332,
},
["Forza Geofusa"] = {
362333,
},
["Scheggia del Dubbio"] = {
362334,
362339,
},
["Totem Geomentale"] = {
362338,
},
["Condotto di Soppressione"] = {
362341,
},
["Scala Mod 100%"] = {
362346,
},
["Inchiodamento Arma"] = {
362353,
},
["[DNT] Energized Orb A VFX"] = {
362356,
},
["Cosmic Energy Pool R10 (DNT)"] = {
362358,
},
["Cosmic Energy Pool R12 (DNT)"] = {
362359,
},
["[DNT] Energized Orb B VFX"] = {
362360,
},
["[DNT] Energized Orb C VFX"] = {
362364,
},
["[DNT] Energized Orb D VFX"] = {
362365,
},
["Sparizione Oggetti Bottino"] = {
362366,
381612,
},
["Radiazioni Eterne"] = {
362382,
362384,
364701,
},
["Cosmo Manifesto"] = {
362390,
},
["Pioggia della Disperazione"] = {
362391,
362392,
362393,
362394,
362395,
362396,
},
["Portale dell'Alienatore di Firim"] = {
362398,
362443,
362446,
},
["Immagine Speculare dell'Anima Perduta"] = {
362402,
},
["Energia dell'Anima"] = {
362404,
},
["Fame di Dominanima"] = {
362405,
362406,
362407,
},
["Antumbra Erosiva"] = {
362416,
362417,
362429,
},
["Frammento d'Anima Cosmetico"] = {
362421,
},
["[DNT] Poco Scanning"] = {
362423,
},
["Recupero Frammento d'Anima"] = {
362424,
},
["Soul Shard Area Trigger"] = {
362425,
},
["Dissoluzione della Materia"] = {
362430,
362440,
364881,
366805,
},
["Talenti"] = {
362431,
},
["Barriera Collassata"] = {
362432,
},
["[DNT] Spells Equipped Counter - Offensive"] = {
362442,
},
["Ping - Eye"] = {
362451,
},
["[DNT] Voice Glyph A"] = {
362452,
},
["Orbs Absorbed (DNT)"] = {
362454,
},
["Beneficio (ad Area)"] = {
362455,
362571,
362756,
362758,
},
["[DNT] Voice Glyph B"] = {
362457,
},
["[DNT] Voice Glyph C"] = {
362458,
},
["[DNT] Voice Glyph D"] = {
362459,
},
["[DNT] Voice Glyph E"] = {
362460,
},
["[DNT] Voice Glyph F"] = {
362461,
},
["[DNT] Fallen Automa"] = {
362463,
},
["[DNT] Channel Domination"] = {
362464,
362465,
363390,
},
["[DNT] Domination Shaping"] = {
362466,
},
["Mirror Image Spawn (Ignore Phase Shift)"] = {
362473,
},
["Mirror Image (Ignore Phase Shift)"] = {
362474,
},
["Ritorno al Ricettacolo"] = {
362476,
},
["Mine Punitrici Potenziate"] = {
362488,
362489,
},
["Shade Phase Spawn Visual Cosmetics"] = {
362490,
},
["Evocazione: Piumalesta"] = {
362491,
},
["Tempo Ombroso Cosmetico"] = {
362493,
},
["Cerimonia di Apparizione dell'Ombra"] = {
362496,
362497,
362500,
},
["Potenza Critica"] = {
362498,
},
["Teleport (INTERNAL)"] = {
362502,
362519,
362522,
},
["Flight (DNT)"] = {
362503,
362520,
362523,
},
["Stretta del Dominio"] = {
362505,
365216,
365717,
365720,
365721,
369125,
},
["[DNT] Player Left Circle"] = {
362508,
},
["Rimozione Piumalesta"] = {
362509,
367639,
367640,
},
["[DNT] Enemy Entered Circle"] = {
362511,
},
["Console della Storia - Beneficio - Visuale Innesco ad Area"] = {
362512,
},
["Rampa Aura della Distruzione"] = {
362513,
},
["Kodah Sopraffatta"] = {
362517,
},
["[DNT] Ping Firim"] = {
362518,
},
["[DNT] Remove Feared"] = {
362526,
},
["[DNT] Exit ZM"] = {
362527,
},
["Disattivazione Barriera - Ovest"] = {
362528,
},
["Disattivazione Barriera - Sud"] = {
362529,
},
["[DNT] Death Aura"] = {
362531,
},
["Primus Arrangement Locus Visual (DNT)"] = {
362533,
},
["Primus Arrangement Locus Gained - Player [DNT]"] = {
362536,
},
["Krav'rel to Azure Archives (DNT)"] = {
362544,
},
["Azure Archives to Camp Antonidas  (DNT)"] = {
362553,
},
["Potere Progressivo"] = {
362560,
},
["\"We are Leaving\" Exit Trigger"] = {
362561,
},
["Fioritura di Piume"] = {
362562,
362594,
},
["[DNT] Attuning"] = {
362563,
362564,
},
["Sputo Eccessivo"] = {
362572,
},
["[DNT] Fallen Mawsworn"] = {
362575,
},
["Bombing Run (DNT)"] = {
362577,
},
["Piedistallo (Cosmetico)"] = {
362578,
},
["[DNT] Progenitor Defense Orb"] = {
362580,
},
["[DNT] Progenitor Defense Bolt"] = {
362583,
},
["Oscurità Coalescente"] = {
362585,
},
["[DNT] Opening Portal"] = {
362588,
},
["Kalthraz Fortress to Azure Archives (DNT)"] = {
362589,
},
["Echi di Stratholme"] = {
362593,
362609,
362764,
362765,
362767,
364034,
364036,
364037,
364072,
},
["Aumento Velocità di Poc"] = {
362600,
},
["Utilizzo Catalizzatore della Creazione"] = {
362606,
},
["Interior Locus Formation Gained - Player [DNT]"] = {
362607,
},
["Cambio di Locus"] = {
362608,
362642,
362648,
362676,
362677,
362678,
362679,
362680,
363385,
363474,
363507,
364413,
366839,
367289,
},
["Precessione"] = {
362611,
363693,
368178,
},
["Granspada delle Visioni Infelici"] = {
362616,
},
["Mina di Prossimità Effimera"] = {
362619,
362959,
},
["Boss Esterno"] = {
362621,
372891,
372892,
372893,
372894,
372895,
372896,
1298539,
1298541,
},
["Granulo Manifesto"] = {
362624,
},
["Aura Vera"] = {
362627,
364872,
364875,
},
["Vendicatrice"] = {
362629,
},
["Volo di Kalecgos"] = {
362630,
},
["[DNT] Nesting Hawks Participation Aura"] = {
362632,
},
["[DNT] KC: Grant Talk Credit Exile"] = {
362635,
},
["[DNT] KC: Periodically Trigger KC"] = {
362636,
},
["Appetito"] = {
362637,
},
["Reliquia Rubata"] = {
362638,
},
["Evocazione: Archetipo della Soddisfazione"] = {
362640,
},
["Teleport to Platform 1 (DNT)"] = {
362641,
},
["Teleport to Platform 2 (DNT)"] = {
362645,
},
["Secundus Arrangement Locus Gained - Player [DNT]"] = {
362646,
},
["Secundus Arrangement Locus Visual (DNT)"] = {
362647,
},
["Perdita Cosmica"] = {
362650,
},
["Assorbimento Energia Cosmica"] = {
362651,
},
["Intento"] = {
362652,
},
["Lancio Leporide"] = {
362655,
},
["[DNT] Grab Bunny"] = {
362656,
},
["[DNT] Exile Name Change"] = {
362658,
},
["Cambio Allineamento"] = {
362659,
},
["[DNT] Energizing Aura"] = {
362660,
},
["Teleport to Platform 3 (DNT)"] = {
362662,
},
["Teleport to Platform 4 (DNT)"] = {
362663,
},
["Teleport to Platform 5 (DNT)"] = {
362664,
},
["Teleport to Platform 6 (DNT)"] = {
362665,
},
["Teleport to Starting Chamber (DNT)"] = {
362666,
},
["Tertius Arrangement Locus Gained - Player [DNT]"] = {
362667,
},
["Quartus Arrangement Locus Gained - Player [DNT]"] = {
362668,
},
["Quintus Arrangement Locus Gained - Player [DNT]"] = {
362669,
},
["Ultimus Arrangement Locus Gained - Player [DNT]"] = {
362670,
},
["Tertius Arrangement Locus Visual (DNT)"] = {
362671,
},
["[DNT] Flag Tracking Quest - Exile Name Change"] = {
362672,
},
["Quartus Arrangement Locus Visual (DNT)"] = {
362673,
},
["Quintus Arrangement Locus Visual (DNT)"] = {
362674,
},
["Ultimus Arrangement Locus Visual (DNT)"] = {
362675,
},
["Ride Progenitor Orb One  (DNT)"] = {
362686,
},
["Add Aura Stacks - Progenitor Power + 12 (DNT)"] = {
362687,
},
["Add Aura Stacks - Progenitor Power +8 (TAP LIST) [DNT]"] = {
362688,
},
["Add Aura Stacks - Progenitor Power +5 (TAP LIST) [DNT]"] = {
362689,
},
["Frammenti di Tunnel Spaziotemporale"] = {
362690,
362691,
362693,
},
["Tunnel Spaziotemporale Interdimensionale"] = {
362692,
362733,
362734,
362760,
362762,
363167,
363168,
363169,
363170,
363599,
363601,
363602,
363604,
364307,
364387,
364388,
364389,
364390,
364669,
},
["Effimero Fungino"] = {
362694,
},
["Celerità Effimera"] = {
362695,
},
["Summon Summon Energy Orb [DNT]"] = {
362696,
},
["Missile: Summon Cosmic Energy Orb [DNT]"] = {
362697,
},
["Risolutezza del Gladiatore"] = {
362699,
366220,
366221,
366236,
},
["Ping Orb [DNT]"] = {
362703,
},
["Add Aura Stacks - Progenitor Power + 1 (AOE) (DNT)"] = {
362704,
},
["[DND] Cancel Pet Upgrades - Mount"] = {
362707,
},
["Coroutine Aggressive"] = {
362708,
365520,
},
["Spazzata Arcuata"] = {
362710,
},
["[DND] Cancel Pet Upgrades - Aggressive Coroutines"] = {
362713,
},
["Movimento Rotatorio"] = {
362715,
362716,
},
["[DNT] Phase: Exile Not Battling Devourers"] = {
362718,
},
["Aspetto Spettrale Cosmetico"] = {
362719,
368977,
369016,
370833,
},
["Osservazione del Precedente"] = {
362720,
},
["Osservazione del Successivo"] = {
362722,
},
["Area Trigger: Cosmic Leak [DNT]"] = {
362724,
366265,
},
["Energie Contrastanti"] = {
362726,
},
["Disfatta Lamentosa"] = {
362727,
},
["Aura Caduta Sicura"] = {
362728,
},
["[PH] Reset Pet Upgrades - Action Set Trigger"] = {
362729,
},
["Tunnel Spaziotemporale Interdimensionale da B ad A"] = {
362735,
363603,
},
["[DNT] Hungry Hawk Active Aura"] = {
362736,
},
["[DNT] Ping Wasps"] = {
362737,
},
["Pre-Prod Scene (DNT)"] = {
362742,
},
["[DNT] Ping: Pause Position"] = {
362745,
},
["Fallimento Canalizzazione"] = {
362747,
},
["Elementale Cosmico"] = {
362748,
},
["Sospensione Rigenerativa"] = {
362751,
},
["See Azurathel at Stormsunder Crater"] = {
362752,
},
["Injured (DNT)"] = {
362755,
},
["Sapere Affrettato"] = {
362757,
},
["Conoscenza Potente"] = {
362759,
369008,
},
["Tunnel Spaziotemporale Interdimensionale da A a B"] = {
362761,
363600,
},
["Sparizione Anima Visuale"] = {
362766,
},
["Espulsione di Tachioni"] = {
362768,
362769,
},
["Risolutezza Maniacale"] = {
362780,
},
["Difesa di Pocopoc"] = {
362784,
362865,
},
["Lingua Verbale 2"] = {
362785,
362786,
},
["Aurelide Colossale Sconfitto"] = {
362787,
362788,
},
["Interact (Summon Pocopoc) [DNT]"] = {
362789,
},
["Lingua Glifica 2"] = {
362790,
},
["Lingua Interfaccia 1"] = {
362791,
},
["Lingua Interfaccia 2"] = {
362792,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Raggio Centrale"] = {
362794,
},
["[DNT] Sand Disturbance"] = {
362796,
},
["Radiazioni Cosmiche"] = {
362797,
362798,
364977,
1224401,
1228367,
1228368,
1232894,
1232895,
1237775,
1237776,
1239403,
1260766,
1260771,
1260777,
1260779,
1260781,
1260786,
1260814,
},
["Glifo del Riposizionamento"] = {
362801,
362802,
362803,
362833,
362834,
362835,
},
["Detonazione della Fauce"] = {
362804,
362807,
363486,
363519,
365901,
},
["Maw Blast Periodic (DNT)"] = {
362808,
},
["Poco-Cecchino"] = {
362809,
362812,
363384,
363387,
365198,
},
["Chiave Nascosta"] = {
362810,
362813,
362816,
},
["Poco-Scarica"] = {
362811,
},
["Set Vignette Record Script Data (DNT)"] = {
362814,
},
["Credit - Ingress Phase Placed [DNT]"] = {
362815,
},
["Set Vignette Record (DNT)"] = {
362817,
},
["Poco-Bum!"] = {
362818,
363684,
},
["Poco-Scudo"] = {
362821,
},
["Channel from Player to Door Bunny (DNT)"] = {
362822,
},
["Sbloccato 01"] = {
362823,
},
["Sbloccato 02"] = {
362824,
},
["Sbloccato 03"] = {
362825,
},
["Aura 01 [DNT]"] = {
362826,
},
["Aura 02 [DNT]"] = {
362827,
},
["Aura 03 [DNT]"] = {
362828,
},
["Teleport to Out of Vessel Chamber (DNT)"] = {
362829,
},
["Channel from Pocopoc to Vessel (DNT)"] = {
362830,
},
["Pocopoc Activates Vessel [DNT]"] = {
362831,
},
["Cancel Aura Stacks - Progenitor Power - 99 (DNT)"] = {
362832,
},
["Esplosione Massiccia"] = {
362836,
363527,
363531,
363533,
},
["Detonazioni della Fenditura Frantumanti"] = {
362838,
362839,
362840,
362842,
362846,
363631,
363691,
365615,
365617,
},
["Visual: Cosmic Leak [DNT]"] = {
362845,
},
["PvP Stats - Spec Stat Template - All Specs (Mage Tower Edition)"] = {
362847,
},
["Pocopoc Preview [DNT]"] = {
362848,
},
["Nova Scintillante d'Ultraluce"] = {
362849,
362850,
363718,
363719,
370026,
},
["[DND] Override Spell - Spider Ability Rank 00"] = {
362852,
},
["[DNT] Ping: Comment"] = {
362854,
362856,
},
["Ambience Return (DNT)"] = {
362855,
},
["Echi di Andorhal"] = {
362863,
362864,
363025,
363026,
},
["[DNT] Progenitor Energy Zap"] = {
362866,
},
["Bagliore Mistico"] = {
362867,
},
["Exit (Fail) [DNT]"] = {
362869,
},
["[DNT] Ping Birds"] = {
362871,
384728,
432665,
1225002,
1236698,
},
["[DNT] Unstable Progenitor Energy"] = {
362872,
},
["Compressione Temporale"] = {
362874,
362877,
377781,
},
["Can Have Elder Ara Guardian Outside Provis Esper [DNT]"] = {
362875,
},
["Ping Elder Ara Guardian [DNT]"] = {
362886,
},
["Oracle Missile (DNT)"] = {
362889,
},
["[DND] Override Spell - snail Ability Rank 00"] = {
362896,
},
["Portale del Primus"] = {
362901,
},
["Open Catalyst Wards Door [DNT]"] = {
362902,
},
["Viaggio all'Anello dei Destini"] = {
362903,
},
["Verifica Energia 100 Curatore"] = {
362906,
},
["Barra dell'Energia del Curatore"] = {
362907,
},
["Curatore d'Ultraluce Cosmetico"] = {
362908,
364027,
},
["Evocazione: Errante"] = {
362917,
},
["Rimozione Maestro Dragone dell'Anima"] = {
362925,
},
["Despawn All Summons [DNT]"] = {
362927,
},
["Start RTC: Boss Arrives [DNT]"] = {
362929,
},
["End RTC: Boss Arrives [DNT]"] = {
362930,
},
["Fuga di Pocopoc"] = {
362933,
362954,
},
["Curatori d'Ultraluce"] = {
362937,
362949,
363252,
363576,
363595,
},
["[DND] Override Spell - Beetle Ability Rank 00"] = {
362938,
},
["Spina di Rovi"] = {
362939,
},
["Is On Peak [DNT]"] = {
362950,
},
["[DND] Override Spell - Elemental Ability Rank 00"] = {
362953,
},
["[DNT] Carry Orb through Barrier"] = {
362958,
},
["[DNT] Ping local Enemies"] = {
362964,
1232604,
1233421,
},
["Trasporto Globo Cosmico"] = {
362966,
},
["Blocker: Can Get Credit [DNT]"] = {
362967,
},
["Turn-In Orb [DNT]"] = {
362968,
363007,
},
["Lightning Pools Visual"] = {
362971,
},
["Trigger Scene"] = {
362972,
362981,
},
["Tracciamento Dragone"] = {
362974,
},
["Tracciamento Pelagos"] = {
362975,
},
["Maestria: Ammazzagiganti"] = {
362980,
},
["Paralizzato!"] = {
362983,
},
["Frantumazione dell'Infinito"] = {
362984,
362985,
362992,
},
["[DND] Supportive Coroutine Engaged"] = {
362987,
},
["Coroutine di Supporto Attivate"] = {
362993,
},
["[DND] Power Bar  - Aura - Supportive Coroutine"] = {
362996,
},
["Summon Orb [DNT]"] = {
362997,
367251,
},
["[DND] Cancel Pet Upgrades - Supportive Coroutine"] = {
362998,
},
["Oracle Missile To Ground (DNT)"] = {
362999,
},
["Ping Corpses [DNT]"] = {
363001,
},
["Oracle Awakens (DNT)"] = {
363002,
},
["Immunità alla Paralisi"] = {
363003,
},
["[DNT] Delay for Immunity"] = {
363004,
},
["Kill Credit: Done!"] = {
363008,
},
["Consumo Pozione dei Progenitori"] = {
363010,
},
["Dropping Stuff [DNT]"] = {
363012,
},
["Eccesso Infinito"] = {
363013,
},
["Avvicinamento alla Reliquia"] = {
363014,
},
["Wasps Everywhere [DNT]"] = {
363015,
},
["Ground Opens Up [DNT]"] = {
363016,
},
["Progenitor Drip [DNT]"] = {
363017,
},
["Artigli Necrotici"] = {
363019,
363020,
364329,
365437,
365438,
},
["Ritorno da Dominanima"] = {
363021,
363022,
},
["Cerimonia di Sparizione dell'Ombra"] = {
363023,
},
["Decifrazione Reliquia"] = {
363034,
363139,
363258,
363575,
363594,
363961,
365577,
367711,
},
["Tethos Summon [DNT]"] = {
363035,
},
["Zelo Effimero"] = {
363036,
363037,
363100,
363101,
363111,
},
["Trigger Next Phase"] = {
363039,
443486,
},
["Birra Caduta"] = {
363041,
},
["Protezione Aggrovigliata"] = {
363042,
364354,
},
["Aura Tracciamento Minigame Catalizzatore della Creazione"] = {
363043,
},
["Creazione Chiave Fallita"] = {
363050,
},
["Pressione Piastrella A"] = {
363051,
},
["Pressione Piastrella B"] = {
363052,
},
["Pressione Piastrella C"] = {
363053,
},
["Pressione Piastrella D"] = {
363054,
},
["Pressione Piastrella E"] = {
363055,
},
["Pressione Piastrella F"] = {
363056,
},
["Trigger Remove Tile A"] = {
363059,
},
["Trigger Remove Tile B"] = {
363060,
},
["Trigger Remove Tile C"] = {
363061,
},
["Trigger Remove Tile D"] = {
363062,
},
["Trigger Remove Tile E"] = {
363063,
},
["Trigger Remove Tile F"] = {
363065,
},
["Rimuovi una Pila di Minigame Catalizzatori della Creazione"] = {
363067,
},
["[DNT] AIcast Start Q4 Convo"] = {
363072,
},
["Contrasto di Mobilità"] = {
363074,
},
["Contrasto Difensivo"] = {
363076,
},
["[DNT] Spells Equipped Counter - Utility"] = {
363078,
},
["[DNT] Dragonsmeet to Emerald Gardens"] = {
363083,
},
["Tormentatore Senzaluce"] = {
363086,
},
["Add Aura Stacks - Progenitor Power +1 (TAP LIST) [DNT]"] = {
363087,
},
["Spostamento Cosmico"] = {
363088,
363090,
369005,
},
["Cavalca Scorxia"] = {
363089,
},
["Uccisione Personaggio"] = {
363091,
},
["Evocazione: Scorxia"] = {
363097,
},
["Ricordo: Contrattacco"] = {
363098,
},
["Nascence Attendant Ride (DNT)"] = {
363102,
363103,
},
["Aeronave"] = {
363104,
428758,
431964,
431965,
436030,
436114,
446187,
446546,
449772,
449790,
449791,
450457,
453376,
453847,
453849,
454344,
455589,
460140,
460142,
460221,
460222,
},
["Nascence Attendant Ride Cancel (DNT)"] = {
363105,
},
["Sterminatore Celestiale"] = {
363108,
363109,
363110,
},
["Supernova della Genesi"] = {
363112,
363114,
},
["Kbato"] = {
363113,
363918,
},
["Campo di Materia Instabile"] = {
363115,
365563,
371168,
},
["Risolutezza Scrupolosa del Gladiatore"] = {
363117,
},
["Scarico Primordiale"] = {
363118,
363119,
},
["Risolutezza Echeggiante del Gladiatore"] = {
363121,
},
["[DNT] Check for Paralyzed"] = {
363127,
},
["Rattofauce Zannanera Colossale"] = {
363136,
},
["Fase 1 Completata"] = {
363137,
},
["Fenditura Morta"] = {
363138,
363140,
363180,
363187,
363188,
363189,
363190,
363192,
363193,
363196,
},
["Verifica Energia 100 Xy'mox"] = {
363141,
},
["Avvicinamento alla Reliquia 1"] = {
363142,
},
["Dilatazione Leggera"] = {
363143,
},
["Dilatazione Media"] = {
363144,
},
["Dilatazione Pesante"] = {
363145,
},
["Ricordo del Cratere Spezzatempesta"] = {
363146,
},
["Attacco di Prova del Flagello"] = {
363147,
},
["Sfera di Contenimento"] = {
363148,
363155,
},
["Evocazione: Globo dei Progenitori"] = {
363149,
363150,
},
["Checking Orb [DNT]"] = {
363151,
},
["Checking Orb (Return) [DNT]"] = {
363156,
},
["Cosmic Energy Visual (DNT)"] = {
363157,
},
["Ride Orb Interaction (DNT)"] = {
363160,
},
["Ejected from Progenitor Orb (DNT)"] = {
363161,
},
["Ride Progenitor Orb 2 (DNT)"] = {
363162,
},
["[DNT] Apply Customization"] = {
363163,
},
["Salto della Sfera 1"] = {
363166,
},
["Maestro del Salto della Sfera"] = {
363171,
},
["Meccanismi dell'Oblio"] = {
363174,
},
["Richiamo dell'Oblio"] = {
363175,
},
["Emersione Ombra della Fauce"] = {
363176,
},
["Rattofauce Mantombroso Colossale"] = {
363178,
},
["Vendicatore (Potenziato)"] = {
363181,
},
["Aura Necrofaga"] = {
363184,
},
["Claustrofobico (Potenziato)"] = {
363185,
},
["Aura delle Ombre"] = {
363191,
363228,
},
["Aumento delle Urla dei Dannati"] = {
363197,
},
["Rinforzo: Comando (Potenziato)"] = {
363202,
},
["Rinforzo: Condotti della Rovina (Potenziato)"] = {
363206,
},
["Rinforzo (Potenziato)"] = {
363208,
},
["Indurito (Potenziato)"] = {
363212,
},
["Rinforzo: Seguace di Klontzas (Potenziato)"] = {
363215,
},
["Blocco (Potenziato)"] = {
363218,
},
["Rabbia (Potenziato)"] = {
363219,
},
["Impostazione Disposizione Pavimento Intermezzo"] = {
363221,
},
["Rinforzo: Riflesso (Potenziato)"] = {
363224,
},
["Potenza Sovrannaturale (Potenziato)"] = {
363226,
},
["Tanatofobia (Potenziato)"] = {
363227,
},
["Ombre Orripilanti"] = {
363232,
363235,
},
["[DNT] Set Values"] = {
363234,
},
["Trucchi e Trappole (Potenziato)"] = {
363237,
},
["Magia Distorta (Potenziato)"] = {
363238,
},
["Forza Corrotta (Potenziato)"] = {
363240,
},
["Rinforzo: Inarrestabile (Potenziato)"] = {
363244,
},
["Inarrestabile (Potenziato)"] = {
363247,
},
["Rovina Instabile (Potenziato)"] = {
363248,
},
["Vombazaino"] = {
363255,
},
["Evocazione: Saezurah"] = {
363260,
363261,
},
["Evocazione: Firim"] = {
363262,
363263,
},
["Broken Shore Scene [DNT]"] = {
363268,
},
["Portale Temporale: Riva Dispersa"] = {
363271,
},
["Portale Temporale: Confluenza Temporale"] = {
363277,
},
["Portale Temporale: Azmeroth"] = {
363280,
},
["Dissolvimento Corruzione"] = {
363283,
363284,
},
["[DNT] Low Progenitor Energy"] = {
363286,
},
["Spettatori"] = {
363287,
},
["Channel Pocopoc to Nascence Attendant Vehicle (DNT)"] = {
363288,
},
["Attendant Vehicle Found - Ping Pocopoc (DNT)"] = {
363289,
},
["Dentro al Cerchio"] = {
363290,
},
["On 1st Platform (DNT)"] = {
363291,
},
["Cancel On Third Platform (DNT)"] = {
363292,
},
["Frantumazione Rocce"] = {
363293,
363294,
},
["Ping Rubble - Locus Shift  (DNT)"] = {
363295,
},
["Portale Temporale: Guerre degli Gnoll"] = {
363296,
},
["Rattofauce Strazianime Colossale"] = {
363297,
},
["Constellar"] = {
363298,
363629,
363869,
363870,
363871,
365277,
365282,
365286,
365552,
367273,
},
["Motore dell'Eternità"] = {
363300,
363340,
363407,
363954,
368046,
368146,
368540,
368542,
368965,
},
["[DNT] Remove Aura"] = {
363308,
1222870,
1293796,
},
["[DNT] Cancel Summons and Debuffs"] = {
363309,
},
["Sigillo Misterioso"] = {
363311,
363345,
363347,
363348,
},
["Summon"] = {
363313,
},
["Roped Bird [DNT]"] = {
363314,
},
["[DNT] Console 1 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363316,
},
["Credit - Ingress Fragment 1 Acquired  [DNT]"] = {
363317,
},
["Credit - Ingress Fragment 2 Acquired  [DNT]"] = {
363318,
},
["Credit - Ingress Fragment 3 Acquired  [DNT]"] = {
363319,
},
["[DNT] Console 1 - Cypher No Longer Detected - Reopen Console"] = {
363320,
},
["Ping Rubble - Transport Symbol  (DNT)"] = {
363321,
},
["Ping Rubble - Ingress Phrase  (DNT)"] = {
363322,
},
["Codice Attivo"] = {
363326,
},
["Traslatori Dimensionali"] = {
363327,
363328,
},
["Pura Velocità"] = {
363329,
},
["Autoricostruzione"] = {
363330,
363429,
363430,
364311,
},
["Stretta Indistruttibile"] = {
363332,
370718,
},
["Creatura"] = {
363335,
},
["Dono di Azeroth"] = {
363337,
363338,
363339,
},
["[DNT] Console 2 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363341,
},
["[DNT] Console 2 - Cypher No Longer Detected - Reopen Console"] = {
363342,
},
["Pocopoc in Ghingheri"] = {
363346,
366698,
},
["Scatto d'Ombra"] = {
363353,
389652,
389655,
},
["Attivatore Dono di Azeroth"] = {
363354,
},
["Disallineamento di Protoforma"] = {
363356,
},
["Evocazione Schema di Protoforma"] = {
363357,
},
["[DNT] Console 1 - Cypher Detected - Inform Master Controller"] = {
363358,
},
["[DNT] Console 2 - Cypher Detected - Inform Master Controller"] = {
363359,
},
["Sfida Completata"] = {
363360,
363361,
363362,
363363,
363364,
363365,
363367,
363368,
363369,
363370,
363371,
363372,
},
["Ping Nido"] = {
363373,
363383,
},
["Passeggero del Guardiano"] = {
363376,
364273,
},
["[DNT] High Progenitor Energy"] = {
363378,
},
["[DND] Cancel Auras"] = {
363380,
},
["Evocazione: Schema di Protovita"] = {
363382,
},
["Modalità Difensiva"] = {
363392,
},
["Conversione Schema"] = {
363393,
},
["Spaccatutto"] = {
363394,
},
["Contusione Dissonante"] = {
363396,
},
["[DNT] Teleporter"] = {
363398,
},
["Forge dei Progenitori"] = {
363404,
},
["Assalto Artico"] = {
363411,
364383,
364384,
456230,
},
["Anelli del Predecessore"] = {
363412,
364393,
364394,
364395,
364465,
365467,
365593,
365603,
365607,
},
["Anelli della Genesi"] = {
363413,
363418,
363419,
363520,
363662,
364385,
364604,
365468,
365606,
365609,
365610,
365618,
365619,
365711,
366754,
368892,
},
["Guscio Frattale"] = {
363414,
364229,
368671,
},
["Energia Frattale"] = {
363415,
363416,
},
["[DNT] Death Ping Boss"] = {
363417,
376731,
},
["[DNT] I Know Console 1 is Deactivated"] = {
363421,
},
["[DNT] I Know Wall Is Active"] = {
363422,
},
["[DNT] Energy Wall - Maintain Area Trigger for Active Wall Gossip"] = {
363423,
},
["[DNT] I Know Console 2 is Deactivated"] = {
363424,
},
["Un Compito Semplice"] = {
363425,
},
["Candela Spenta"] = {
363427,
},
["Raggio di Effimero"] = {
363431,
363514,
363515,
363516,
},
["Checking Golden Orb [DNT]"] = {
363432,
},
["Interferenza Temporale"] = {
363434,
},
["Evocazione: Vespide"] = {
363436,
},
["Checking Golden Orb (Return) [DNT]"] = {
363437,
},
["Cappello di Poc"] = {
363442,
},
["Attivatore Generale 22"] = {
363443,
},
["Test fase di riserva"] = {
363444,
},
["Poc Test"] = {
363445,
},
["Portale Temporale: Guerra delle Sabbie Mutevoli"] = {
363446,
},
["Ricoperto di Vespe"] = {
363450,
363452,
363454,
363459,
363461,
363473,
},
["Forgia di Protovita"] = {
363451,
},
["Portale Temporale: Guerre dei Troll"] = {
363453,
},
["Portale Temporale: Rivoluzione dei Pandaren"] = {
363455,
},
["Disattivazione Salto"] = {
363456,
},
["Teletrasporto: Boss Muro"] = {
363457,
},
["Portale Temporale: Impero Nero"] = {
363458,
413931,
},
["Teletrasporto: Dausegne"] = {
363460,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["Teletrasporto: Concilio della Morte"] = {
363463,
},
["Teletrasporto: Lihuvim"] = {
363464,
},
["Teletrasporto: Skolex"] = {
363465,
},
["Nucleo Piccolo"] = {
363467,
363468,
},
["Ombra Vivente"] = {
363469,
363574,
363578,
368101,
373381,
373383,
373384,
1221230,
},
["Missile Delayed AoE Test"] = {
363470,
363472,
},
["Nucleo Dominato"] = {
363476,
363551,
363553,
365632,
},
["Teletrasporto: Ingegnere Xy'mox"] = {
363477,
},
["Risonatore del Gladiatore"] = {
363481,
363489,
363491,
370037,
},
["Presa delle Redini"] = {
363482,
363487,
363488,
363511,
366652,
368703,
368704,
467722,
467833,
467864,
},
["Élite del Cartello"] = {
363485,
},
["Teletrasporto: Halondrus"] = {
363493,
},
["All'Alba"] = {
363494,
},
["Incarnazione Effimera"] = {
363495,
},
["Allineatore dell'Architetto"] = {
363496,
363789,
363793,
},
["Infusione Ombrale"] = {
363497,
},
["Falce del Leone"] = {
363498,
363830,
},
["Teletrasporto: Anduin"] = {
363499,
},
["Impeto Ardente"] = {
363500,
363508,
364476,
365199,
383634,
383637,
395647,
424343,
},
["Teletrasporto: Zovaal"] = {
363501,
},
["Teletrasporto: Signori del Terrore"] = {
363504,
},
["Teletrasporto: Rygelon"] = {
363505,
},
["Disposizione del Locus Interior"] = {
363509,
},
["Maestria: Protezione della Vita"] = {
363510,
},
["Materia Instabile"] = {
363517,
363518,
365278,
366160,
366607,
368492,
},
["Egida Eterna del Gladiatore"] = {
363522,
},
["Creazione Maledetta"] = {
363525,
},
["Colpo d'Odio"] = {
363526,
363536,
},
["Impostazione Tutti i Piloni Dominati"] = {
363528,
},
["[DNT] Spike Ball Area Trigger"] = {
363529,
},
["Appiattito"] = {
363530,
441011,
},
["Maledizione Divorante del Gladiatore"] = {
363532,
363581,
367746,
},
["Radiosità di Protoforma"] = {
363537,
363538,
},
["Baluardo Potenziato"] = {
363540,
363541,
411378,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian"] = {
363546,
369273,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 2"] = {
363547,
369272,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 3"] = {
363548,
369271,
},
["[DND] Ability 2 Aura"] = {
363549,
},
["Console 01 Attivata"] = {
363550,
},
["Console 02 Attivata"] = {
363552,
},
["Console 03 Attivata"] = {
363554,
},
["Console 04 Attivata"] = {
363555,
},
["Spegnimento Console"] = {
363556,
},
["Ruggito del Leone"] = {
363557,
363572,
},
["[DNT] Pretend Dead (Emerge Anim)"] = {
363559,
},
["Tempo di Raccolta"] = {
363560,
363885,
363887,
364173,
364392,
367954,
},
["Troll"] = {
363568,
},
["[DND] Guardian Driver Enter"] = {
363570,
369491,
},
["[DNT] Blocked Chest Visual"] = {
363571,
367553,
},
["Decifratori Xy"] = {
363573,
363596,
},
["Jailer Moves Out Troops (DNT)"] = {
363577,
},
["[DND] Ability 3 Aura"] = {
363579,
},
["Contraccolpo Dissonante"] = {
363580,
},
["Stiamo Andando Via"] = {
363583,
363585,
},
["Teletrasporto dei Progenitori"] = {
363584,
},
["Barriera d'Emergenza"] = {
363586,
},
["[DNT] Broker X - Maintain Area Trigger for Enter Cave/Area One Liner"] = {
363588,
},
["Valzer Runico Infinito"] = {
363590,
364197,
364399,
366008,
},
["Resa dei Conti"] = {
363591,
364667,
364668,
},
["Attivatore del Tornado"] = {
363592,
364234,
364235,
364238,
364555,
364556,
},
["Antimateria Instabile"] = {
363593,
363597,
363598,
365279,
},
["Console Attivata"] = {
363605,
},
["Open Window: Explorer- Zip Line [DNT]"] = {
363606,
},
["Dardo del Dominio"] = {
363607,
},
["Granulo Cosmico"] = {
363612,
364337,
364338,
364564,
364566,
364586,
364599,
369695,
},
["Evocazione: Calcarovina dei Forgialuce"] = {
363613,
},
["[DNT] Initialize Customization"] = {
363614,
},
["Construction Done [DNT]"] = {
363615,
},
["[DNT] Random Glyph A"] = {
363616,
},
["Generazione Nucleo - Piccolo"] = {
363618,
363623,
365233,
},
["Raggio della Fune"] = {
363619,
},
["[DNT] Ping Vfx Bunny"] = {
363620,
},
["[DNT] Cancel Random Glyph Aura"] = {
363621,
},
["[DNT] Random Glyph B"] = {
363624,
},
["[DNT] Random Glyph C"] = {
363625,
},
["[DNT] Random Glyph D"] = {
363626,
},
["[DNT] Random Glyph E"] = {
363627,
},
["[DNT] Random Glyph F"] = {
363628,
},
["Assunzione Forma"] = {
363635,
363636,
363637,
363993,
366936,
},
["Traslocatore Antico"] = {
363638,
},
["Detonazione della Fenditura Frantumante"] = {
363639,
363643,
363651,
363692,
363694,
363695,
},
["Nucleo Grande"] = {
363640,
363649,
},
["Aura Salvataggio Esplosione Fenditura"] = {
363641,
},
["Aggiornamento Configurazione"] = {
363642,
},
["Generazione Nucleo - Grande"] = {
363645,
363647,
},
["Jailer's Attack on Zerith Mortis (DNT)"] = {
363654,
},
["Sintonia del Codice"] = {
363655,
},
["Tormento Mentale"] = {
363656,
366971,
},
["Generazione Nucleo - Instabile"] = {
363657,
363659,
367200,
},
["[DNT] Automa Nudged"] = {
363661,
},
["Frenesia Omicida"] = {
363665,
363760,
364492,
},
["Astuzia Concentrata"] = {
363666,
364491,
},
["Bombardiere Impazzito"] = {
363667,
363805,
364490,
},
["Interact (Summon Zip Line Bunny) [DNT]"] = {
363670,
},
["Fiammacuore"] = {
363671,
364472,
364523,
460942,
},
["Avvento dell'Alba"] = {
363674,
364306,
364468,
364851,
},
["Scopo Glorioso"] = {
363675,
364304,
364305,
},
["Energia Disintegrante"] = {
363676,
363795,
},
["Detonazione Disintegrante"] = {
363681,
},
["Lucidità Arcana"] = {
363682,
363683,
363685,
364539,
},
["Contusione Melmosa"] = {
363686,
363764,
413923,
413934,
464285,
464336,
1263399,
},
["Drop Treasure [DNT]"] = {
363700,
},
["Bufonide Paziente"] = {
363701,
365061,
},
["Saltatore Prototipo"] = {
363703,
365062,
},
["Tesoro Caduto"] = {
363705,
},
["Bufonide Rugginoso"] = {
363706,
365063,
},
["Progetto Tormentato"] = {
363707,
363711,
363712,
363714,
},
["Vilinvigorimento"] = {
363713,
},
["Tempesta Improvvisa"] = {
363716,
},
["Sovraccarico Protezioni Catalizzatrici"] = {
363717,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["Tormento Continuato"] = {
363725,
363726,
},
["Conversazione Divina"] = {
363727,
},
["Essenza Collegata"] = {
363728,
365337,
365339,
},
["Tè del Grande Benessere"] = {
363733,
},
["Potenziale Primordiale"] = {
363734,
363911,
368686,
},
["Ballo Letale"] = {
363736,
364438,
},
["Distruzione Frenetica"] = {
363738,
364554,
},
["Alacrità Cosmica"] = {
363739,
363741,
},
["Modify PE Timer [DNT]"] = {
363742,
},
["Prole Tempestosa Evocata"] = {
363750,
373546,
},
["Modify PE Progress [DNT]"] = {
363751,
},
["Channel: Lightning Storm [DNT]"] = {
363756,
386112,
419615,
},
["Channel: Water Orb [DNT]"] = {
363761,
},
["[DNT] Teleport Corpses"] = {
363762,
363763,
365863,
},
["Correnti Sotterranee"] = {
363768,
363769,
363770,
},
["Folate Ventose"] = {
363775,
363778,
},
["[DNT] Ongoing Boss"] = {
363776,
},
["[DNT] Ping Wave Controller Boss"] = {
363777,
},
["Raggio Incisore"] = {
363780,
},
["Primalist Amplifier - Storm"] = {
363781,
},
["[DND] Cypher Console Decal - Verbal 2"] = {
363784,
},
["Asservimento della Tempesta"] = {
363785,
},
["Missile della Tempesta"] = {
363787,
},
["Interazione di Pocopoc"] = {
363790,
},
["Area Trigger: Tornado [DNT]"] = {
363791,
},
["Ordine: Distruzione"] = {
363797,
},
["[DNT] Elder Ara Missile"] = {
363798,
363807,
},
["Pietra del Ritorno Dominata"] = {
363799,
},
["[DNT] Reforging RP"] = {
363801,
},
["Bocciolo Effimero"] = {
363813,
},
["Swimming"] = {
363815,
},
["Radice Rigonfia"] = {
363816,
365553,
372552,
},
["Calore Infernale"] = {
363817,
},
["[DNT] Override Trigger"] = {
363820,
},
["Raggio della Radice Rigonfia"] = {
363822,
},
["Apertura Pietra di Transito"] = {
363824,
363825,
367326,
},
["[DNT] Kill Credit: Open Ancient Waystone"] = {
363826,
},
["[DNT] Ping Rare"] = {
363828,
},
["Anima Sanguinante"] = {
363831,
},
["Bracciante Maturo"] = {
363836,
363838,
},
["Sparizione Dragatore"] = {
363841,
},
["Trasporto Manufatto"] = {
363845,
411075,
411077,
},
["Player Tester [DNT]"] = {
363846,
363847,
},
["Despawn Demons [DNT]"] = {
363848,
},
["Demon Tester [DNT]"] = {
363849,
363850,
},
["Invasion!"] = {
363851,
363852,
363853,
363854,
363855,
363856,
},
["Firim Stand [DNT]"] = {
363857,
},
["Visual: Shaper Interacting with Orb [DNT]"] = {
363860,
},
["Nuvola Effimera"] = {
363861,
},
["Cancel - Carry Orb (DNT)"] = {
363864,
},
["Disposizione del Locus Primus"] = {
363867,
},
["Estratto"] = {
363868,
},
["Evocazione: Scavatore"] = {
363874,
363875,
},
["Effetto di Testo"] = {
363876,
},
["Scavatore Automa"] = {
363877,
363878,
},
["Contusione Echeggiante"] = {
363879,
363884,
363934,
},
["Analisi delle Violazioni"] = {
363888,
},
["Analizzato"] = {
363891,
},
["Archetipo della Scoperta"] = {
363894,
},
["Annullamento Evocazioni"] = {
363900,
365363,
365364,
365589,
387696,
1215860,
1225124,
1226346,
1269362,
},
["Evocazione: Bolvar"] = {
363901,
363902,
363903,
363904,
},
["Mischia Solitaria"] = {
363905,
363908,
369691,
392133,
392794,
392795,
392796,
},
["[DND] Cypher Console Decal - Interface 2"] = {
363909,
},
["in sella"] = {
363910,
},
["Imposizione"] = {
363913,
363917,
364553,
366769,
},
["Evocazione: Trasporto Firim"] = {
363914,
},
["Scaglie d'Ossidiana"] = {
363916,
},
["[DND] Cypher Console Decal - Glyphic 2"] = {
363921,
},
["Potenza Primordiale"] = {
363924,
368685,
1272937,
1272950,
},
["Caccia al Tesoro"] = {
363925,
370090,
370304,
370306,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
},
["Detonazione Risonante"] = {
363938,
1228465,
},
["Tuo Io del Passato"] = {
363940,
371803,
371869,
419430,
470785,
471109,
},
["[PH] Pocopoc Zone Ability Skill"] = {
363942,
},
["Crepuscolo Manifestato"] = {
363943,
},
["[DNT] Orb of Transference"] = {
363946,
},
["Tecnica Immortale"] = {
363949,
364557,
364676,
},
["Avatar della Distruzione"] = {
363950,
387159,
456975,
1245089,
},
["Imp-Patto Maligno"] = {
363951,
364198,
},
["Crescendo Funesto"] = {
363953,
364320,
364322,
},
["Salto della Sfera 2"] = {
363956,
},
["Salto della Sfera 3"] = {
363957,
},
["Avvicinamento al Maestro delle Reliquie"] = {
363958,
},
["Avvicinamento alla Reliquia 2"] = {
363959,
},
["Avvicinamento alla Reliquia 3"] = {
363960,
},
["Egida Cristallina"] = {
363962,
},
["Protezione Cristallina"] = {
363963,
},
["Rotolata"] = {
363966,
364069,
},
["Terraformazione"] = {
363967,
363974,
363980,
364048,
364051,
1239789,
1239797,
1250081,
1250091,
},
["Apertura Botola"] = {
363969,
374055,
374056,
},
["Dardo di Terraformazione"] = {
363975,
363979,
364050,
},
["Chiusura Botola"] = {
363978,
},
["SmokeTest - DO NOT TOUCH - Area Trigger Mastery Aura"] = {
363987,
},
["Cosmic Aura [DNT]"] = {
363988,
},
["Evocazione: Ebissian"] = {
363990,
363991,
364223,
364224,
377919,
377943,
},
["Rimozione Stellagosa"] = {
363992,
},
["Anima Benedetta"] = {
363995,
},
["Impulso Tremendo"] = {
363999,
364009,
},
["Rimozione Luce del Buco"] = {
364003,
},
["Vedere Rosso"] = {
364006,
386486,
1242502,
1266492,
1315375,
},
["Rinforzi d'Ultraluce"] = {
364008,
364016,
364017,
364018,
364019,
364021,
364046,
364047,
364049,
364052,
364976,
369626,
},
["[DND] Upgrades - Talent - Cooldown reduction 2"] = {
364011,
369457,
},
["[DND] Upgrades - Talent - Cooldown reduction 3"] = {
364012,
369458,
},
["Cambio di Fonderia"] = {
364013,
},
["Channel: Earth Spikes [DNT]"] = {
364022,
375412,
419617,
},
["Channel: Lava Ball [DNT]"] = {
364026,
},
["Anima Ferita"] = {
364029,
},
["Channel: Fire Pillar [DNT]"] = {
364032,
376295,
},
["Ascensione d'Ultraluce"] = {
364039,
364040,
367509,
},
["Aliothe"] = {
364042,
},
["[DNT] Stay Awhile RP"] = {
364053,
381277,
385931,
},
["Residuo Effimero"] = {
364059,
},
["[DNT] First Conversation"] = {
364065,
},
["[DNT] Third Conversation"] = {
364066,
},
["[DNT] Second Conversation"] = {
364070,
},
["Ritorno di Stasi"] = {
364074,
374633,
},
["Stato di Morte (Cosmetico - Kit di animazione)"] = {
364075,
},
["Channel Temporal Orb [DNT]"] = {
364076,
364077,
370362,
},
["Evocazione: Batticenere"] = {
364078,
364079,
},
["[DNT] On Approach Conversation"] = {
364080,
},
["Ping Domadraghi"] = {
364083,
},
["Concentrato di Tè di Sboccialesto Potente"] = {
364085,
},
["Rimozione Vantaggio"] = {
364086,
364355,
},
["Esplosione Cosmica"] = {
364087,
364467,
},
["Spirito della Preda Inafferrabile"] = {
364088,
},
["Urto di Draven"] = {
364091,
368211,
},
["Ping Evocazioni"] = {
364093,
386929,
386932,
},
["Raggio della Degenerazione"] = {
364096,
},
["Calzari Sfuggenti"] = {
364097,
},
["Channel: Carry Supplies (Sack01/02 + Crate01/02) [DNT]"] = {
364100,
},
["Channel: Carry Sack (Sack01/02) [DNT]"] = {
364102,
},
["Channel: Carry Crate (Crate01/02) [DNT]"] = {
364103,
364352,
366378,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["Stampa"] = {
364109,
364110,
},
["Frantumazione Sfera"] = {
364111,
364114,
},
["Attivatori Stampante"] = {
364112,
364113,
},
["Channel: Water [DNT]"] = {
364115,
},
["Channel: Storm [DNT]"] = {
364116,
},
["Channel: Lava [DNT]"] = {
364117,
},
["Channel: Fire [DNT]"] = {
364118,
1298177,
},
["Channel: Earth [DNT]"] = {
364119,
407938,
},
["Signori del Terrore"] = {
364120,
364123,
},
["Channel: Earth to Target [DNT]"] = {
364121,
},
["Channel: Fire to Target [DNT]"] = {
364122,
421149,
},
["Channel: Lava to Target [DNT]"] = {
364124,
372714,
376855,
392906,
392967,
436627,
452570,
},
["Channel: Storm to Target [DNT]"] = {
364126,
},
["Channel: Water to Target [DNT]"] = {
364127,
371654,
},
["Channel: Water from Target [DNT]"] = {
364128,
},
["Channel: Storm from Target [DNT]"] = {
364129,
},
["Channel: Lava from Target [DNT]"] = {
364130,
},
["Channel: Fire from Target [DNT]"] = {
364131,
},
["Channel: Earth from Target [DNT]"] = {
364132,
},
["Channel: Eat From Bowl [DNT]"] = {
364135,
},
["[DNT] Geyser Bunny Spawn"] = {
364136,
},
["Cosmetic - Eat/Drink (Trigger Emote) (ANIM KIT)"] = {
364137,
},
["Channel: Eat From Bowl (SitGround) [DNT]"] = {
364139,
},
["Channel: Eat From Bowl (SitChairHigh) [DNT]"] = {
364140,
},
["Individuazione Granulo di Genesi"] = {
364141,
364143,
},
["Channel: Drink Bottle [DNT]"] = {
364145,
},
["Channel: Drink Bottle (SitGround) [DNT]"] = {
364146,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 2"] = {
364148,
},
["Channel: Drink Bottle (SitChairHigh) [DNT]"] = {
364149,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 3"] = {
364150,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 4"] = {
364151,
},
["Channel: Show-Off (Fire) [DNT]"] = {
364153,
1237854,
},
["Catalizzazione Granulo"] = {
364154,
364191,
},
["Riposo della Morte"] = {
364157,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 1"] = {
364158,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 1"] = {
364160,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 1"] = {
364166,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 2"] = {
364168,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 3"] = {
364169,
},
["Granulo di Genesi Instabile"] = {
364170,
},
["Ustione Acida Incantata"] = {
364171,
},
["Channel: Show-Off (Lava) [DNT]"] = {
364172,
},
["Evocazione: Ambistomide Sfrecciante"] = {
364174,
},
["Evocazione: Scarabeide Feroce"] = {
364176,
},
["Channel: Show-Off (Earth) [DNT]"] = {
364177,
},
["Evocazione: Fasianide Violento"] = {
364178,
},
["Channel: Show-Off (Storm) [DNT]"] = {
364179,
376174,
},
["Evocazione: Multipollo"] = {
364181,
},
["Evocazione: Geomentale Stabilizzato"] = {
364182,
},
["Evocazione: Medusa del Terrore"] = {
364184,
},
["[DNT] Kill Credit: Orb Picked Up"] = {
364186,
},
["Channel: Show-Off (Water) [DNT]"] = {
364188,
},
["[DNT] Door FX"] = {
364192,
369738,
369742,
369743,
411652,
},
["Evocazione: Protolletico"] = {
364193,
},
["Piccolo Ko"] = {
364195,
},
["Channel: Read Scroll [DNT]"] = {
364199,
},
["Channel: Read Scroll (SitGround) [DNT]"] = {
364200,
1277280,
},
["Channel: Read Scroll (SitChairHigh) [DNT]"] = {
364201,
},
["Ping Self and Summons 1 [DNT]"] = {
364202,
},
["Channel: Scroll Ritual (Water) [DNT]"] = {
364203,
},
["Radici Schiaccianti"] = {
364210,
364215,
},
["[DNT] Teleport Inside Storeroom (Quest)"] = {
364211,
},
["Channel: Scroll Ritual (Earth) [DNT]"] = {
364218,
},
["Assalto Disintegrante"] = {
364219,
},
["Channel: Scroll Ritual (Fire) [DNT]"] = {
364220,
419618,
},
["Channel: Scroll Ritual (Lava) [DNT]"] = {
364221,
},
["Channel: Scroll Ritual (Storm) [DNT]"] = {
364222,
},
["Rimozione Ebissian"] = {
364225,
},
["Ping Personale"] = {
364242,
419373,
},
["Tomba Eterna"] = {
364243,
364244,
364245,
364246,
},
["Zelo Oscuro"] = {
364247,
364248,
},
["Evocazione: Leporide Saltellante"] = {
364251,
},
["Evocazione: Microelicide"] = {
364252,
},
["Evocazione: Archetipo della Vigilanza"] = {
364254,
},
["Evocazione: Guscy"] = {
364255,
},
["Evocazione: Viperide Minaccioso"] = {
364256,
},
["[DNT] Hold Basket"] = {
364258,
370796,
},
["Evocazione: Archetipo del Rinnovamento"] = {
364259,
},
["Dardo del Fato"] = {
364261,
},
["Abbandono al Volo"] = {
364264,
377607,
},
["Decadenza Stellare"] = {
364267,
364381,
364382,
368524,
368525,
},
["Ondata Germogliante"] = {
364269,
364272,
364280,
364281,
364284,
364285,
},
["[DNT] Teleport Inside Storeroom"] = {
364274,
},
["[DNT] Transference"] = {
364275,
364279,
},
["Crescita Carnivora"] = {
364276,
},
["[DNT] Teleport Outside Storeroom"] = {
364278,
},
["[DNT] Oracle Dodecahedron VFX"] = {
364287,
},
["Natura Riforgiata"] = {
364290,
364291,
364313,
364314,
364315,
364326,
364327,
},
["[DNT] Teleport Tahli"] = {
364293,
364294,
},
["[DNT] Inside Cradle"] = {
364295,
},
["[DNT] Inside Hallway"] = {
364296,
},
["Barriera Effimera"] = {
364312,
365036,
366151,
368809,
},
["Essenza Opprimente"] = {
364318,
},
["Deflusso Cosmico"] = {
364321,
364323,
},
["Channel: Carry Barrel (Barrel01) [DNT]"] = {
364324,
},
["Ricombinazione Avanzata"] = {
364328,
},
["Benedizione del Bronzo"] = {
364342,
381732,
381741,
381746,
381748,
381749,
381750,
381751,
381752,
381753,
381754,
381756,
381757,
381758,
432652,
432655,
432658,
432674,
442744,
},
["[DNT] Hold Torch"] = {
364346,
},
["Bolla di Salvezza"] = {
364351,
},
["Benedizione di Graal"] = {
364353,
},
["Lihuvim"] = {
364357,
367147,
367148,
369554,
370106,
},
["Chiamata del Dominio"] = {
364359,
364731,
365592,
},
["[DNT] Devourer Boss Transform"] = {
364360,
},
["Progetto dell'Architetto"] = {
364362,
},
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["Bocciolo Curativo"] = {
364365,
364686,
406210,
},
["Crescita Germogliante"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
},
["Raffica della Cannoniera"] = {
364373,
},
["Raffica d'Ultraluce"] = {
364376,
366938,
},
["Glimmercane Outside Untamed Verdure [DNT]"] = {
364377,
},
["Evocazione: Brillastaffa"] = {
364378,
},
["Mantenimento Evocazione: Brillastaffa"] = {
364379,
},
["Collasso Gravitazionale"] = {
364386,
364419,
364420,
},
["Channel: Carry Egg (Random color) [DNT]"] = {
364398,
},
["Channel: Carry Dragon Crystal Focus [DNT]"] = {
364400,
},
["Channel: Carry Egg (Black 01) [DNT]"] = {
364402,
},
["Channel: Carry Egg (Blue 01) [DNT]"] = {
364403,
},
["[DNT] Start Puzzle"] = {
364404,
364410,
364412,
},
["Channel: Carry Egg (Bronze 01) [DNT]"] = {
364405,
},
["Channel: Carry Egg (Green 01) [DNT]"] = {
364406,
},
["Channel: Carry Egg (Red 01) [DNT]"] = {
364407,
},
["Soffio del Cosmo"] = {
364415,
},
["Fonte Grandiosa"] = {
364417,
},
["Pugni di Primordio"] = {
364418,
},
["Detonazione Squarciante"] = {
364421,
},
["Pilastro Celestiale"] = {
364423,
365478,
},
["Mente Oscurata"] = {
364424,
373226,
},
["Marchio del Cartello"] = {
364426,
366183,
},
["Conoscenza"] = {
364427,
469926,
1264999,
1265003,
1265614,
1265615,
1265616,
1265617,
1265618,
1265619,
1265620,
1265621,
1265713,
1265714,
1265715,
},
["Dal Tramonto"] = {
364428,
},
["Lampo d'Ultraluce"] = {
364429,
366189,
},
["Ping Self and Summons 2 [DNT]"] = {
364430,
},
["Ping Self and Summons 3 [DNT]"] = {
364431,
},
["Fusione del Nucleo di Antimateria"] = {
364432,
},
["Ping Self and Summons 4 [DNT]"] = {
364434,
},
["Ping Self and Summons 5 [DNT]"] = {
364435,
},
["Strappato dal Portale"] = {
364436,
},
["Malvagità Intenzionale"] = {
364437,
387056,
},
["Agitato"] = {
364439,
},
["Impostazione Disposizione Pavimento P2"] = {
364441,
},
["Assalto d'Ultraluce"] = {
364442,
366758,
366759,
},
["Autodisarmo (2 s)"] = {
364450,
},
["Gnomelia Cuorbullone"] = {
364451,
},
["Provviste Versatili di Zovaal"] = {
364474,
364479,
364484,
},
["Teletrasporto: Centro Cosmico"] = {
364475,
},
["Risonanza di Pocopoc"] = {
364477,
365159,
},
["Trovatesori"] = {
364478,
},
["Visione di Zereth"] = {
364480,
},
["Coro Tormentato"] = {
364482,
364483,
},
["[DNT] Summon Mi"] = {
364486,
},
["Risucchio della Speranza"] = {
364494,
364495,
364496,
},
["[DNT] Third Quest Started"] = {
364498,
},
["[DNT] Second Quest Started"] = {
364499,
},
["[DNT] Cancel Third Quest Aura"] = {
364500,
},
["[DNT] Cancel Second Quest Aura"] = {
364501,
},
["[DNT] First Quest Started"] = {
364505,
},
["[DNT] Cancel First Quest Aura"] = {
364506,
},
["Finestra Aperta: Area di Creazione di Vikthrus"] = {
364510,
},
["Sangue Divorante"] = {
364511,
364520,
364522,
364530,
364923,
},
["Generazione Emote"] = {
364513,
},
["Salita sul Trasporto"] = {
364515,
},
["Provviste Versatili di Zovaal x 2"] = {
364516,
},
["Provviste Versatili di Zovaal x 3"] = {
364517,
},
["Provviste Versatili di Zovaal x 4"] = {
364518,
},
["Raggio dei Jiro"] = {
364519,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Reintegrazione dello Schema: Ambistomide Sfrecciante"] = {
364524,
},
["[DNT] Despawn Will Farming"] = {
364526,
},
["Ambistomide Sfrecciante"] = {
364527,
},
["Consumo Zuppa"] = {
364529,
382945,
388735,
412688,
412715,
424589,
1277452,
},
["[DNT] Memory Chamber"] = {
364532,
368991,
},
["[DNT] AICast: Despawn Personal Phase"] = {
364533,
},
["Choice: Set Enchanting State (DNT)"] = {
364534,
},
["[DNT] Submerged"] = {
364536,
368267,
374065,
464951,
1230360,
1251658,
1265926,
},
["[DNT] Broker Vanish"] = {
364537,
},
["Consapevolezza del Tiratore"] = {
364538,
},
["Consapevolezza del Tiratore x2"] = {
364542,
},
["Consapevolezza del Tiratore x 3"] = {
364543,
},
["Consapevolezza del Tiratore x 4"] = {
364545,
},
["Archetipo della Metamorfosi"] = {
364549,
},
["[DNT] Summon Wind Eagle"] = {
364550,
},
["Archetipo della Sopravvivenza"] = {
364551,
},
["Failed (DNT)"] = {
364552,
},
["[DNT] Cancel Memory Chamber"] = {
364560,
},
["Nucleo Medio"] = {
364561,
364619,
},
["Generazione Nucleo - Medio"] = {
364562,
364565,
365254,
},
["Archetipo del Movimento"] = {
364568,
},
["Archetipo della Soddisfazione"] = {
364570,
},
["Archetipo dell'Animazione"] = {
364571,
},
["Archetipo della Concentrazione"] = {
364572,
},
["Archetipo del Rinnovamento"] = {
364573,
},
["Blocco Trappola di Stasi"] = {
364574,
364575,
},
["Archetipo della Molteplicità"] = {
364576,
364677,
},
["Archetipo della Vigilanza"] = {
364578,
},
["Archetipo della Scaltrezza"] = {
364580,
},
["Archetipo della Predazione"] = {
364581,
},
["Archetipo della Serenità"] = {
364584,
},
["Archetipo della Malizia"] = {
364585,
},
["Channel: Lava (ChannelCastOmni) [DNT]"] = {
364588,
376861,
},
["Evocazione: Condotto delle Anime"] = {
364589,
},
["Reverse Cast Ride Seat 1 (SUMMON RIDE ME)"] = {
364590,
},
["[DNT] Set Keystone Map: Tazavesh: Streets"] = {
364594,
},
["[DNT] Set Keystone Map: Tazavesh: Gambit"] = {
364595,
},
["[DNT] Light Infused"] = {
364596,
},
["[DNT] On Accept"] = {
364602,
1270442,
},
["Assalto Unificato"] = {
364603,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 1"] = {
364605,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 2"] = {
364606,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 3"] = {
364607,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 1"] = {
364609,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 2"] = {
364610,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 3"] = {
364611,
},
["Uscita dal Trasporto"] = {
364612,
},
["Canalizzazione di Gelo"] = {
364613,
},
["Eco della Distruzione"] = {
364614,
364615,
},
["Echi della Distruzione"] = {
364617,
},
["Attivatore Scena"] = {
364618,
364969,
},
["Aggiunta Ping Controllo"] = {
364989,
364990,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 1"] = {
364620,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 2"] = {
364621,
},
["Consunzione Finale"] = {
364622,
364627,
},
["Matrice della Separazione"] = {
364623,
},
["Monile Infuso di Arcano"] = {
364624,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 1"] = {
364625,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 2"] = {
364626,
},
["Avvertimento del Branco"] = {
364628,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 3"] = {
364629,
},
["Infernal Core"] = {
364630,
364638,
},
["[DNT] Primus Cast"] = {
364631,
},
["Bastone Incantato"] = {
364632,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 1"] = {
364633,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 2"] = {
364634,
},
["Rivelazione Nodi Trasporto"] = {
364635,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 3"] = {
364636,
},
["Unità"] = {
364642,
364738,
364743,
364758,
364814,
364824,
364852,
364857,
364911,
364922,
364929,
364939,
387431,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 1"] = {
364651,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 2"] = {
364653,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq  - Rank 3"] = {
364654,
},
["[DNT] Librarian Quest Started"] = {
364655,
},
["[DNT] Completed Librarian Quest"] = {
364656,
},
["Portale: Empireo"] = {
364657,
},
["Teach Taxi Node - Resonant Peaks (DNT)"] = {
364659,
},
["Attivazione Nodo Trasporto Beta della Culla della Genesi"] = {
364660,
},
["Infusione Prolungata"] = {
364663,
},
["Scarabeide Feroce"] = {
364665,
},
["Eruzioni Sotterranee"] = {
364666,
364919,
364921,
364932,
365201,
},
["Channel: Lava Pool [DNT]"] = {
364671,
376070,
},
["Globo di Lava"] = {
364672,
412221,
424895,
424901,
427365,
427366,
427367,
427368,
427369,
427370,
},
["Channel: Earth (CustomSpell03) [DNT]"] = {
364673,
},
["Channel: Earth (ChannelCastOmni) [DNT]"] = {
364674,
},
["Multipollo"] = {
364679,
},
["Channel: Earth Orb (Can Move) [DNT]"] = {
364680,
},
["Channel: Earth Pool [DNT]"] = {
364682,
},
["Fasianide Violento"] = {
364687,
},
["Geomentale Stabilizzato"] = {
364688,
},
["Nucleo Omnipotenziale"] = {
364689,
},
["Eco Risonante"] = {
364690,
466505,
},
["Protolletico"] = {
364691,
},
["Inizio Ombre Rapide"] = {
364692,
},
["Globo Terreno"] = {
364694,
374084,
},
["Medusa del Terrore"] = {
364695,
},
["Lancio Rimedio Naturale"] = {
364696,
},
["Microelicide"] = {
364697,
},
["Guscy"] = {
364698,
},
["Viperide Minaccioso"] = {
364699,
},
["Vombatide Scavatore"] = {
364700,
},
["Leporide Saltellante"] = {
364703,
},
["[DNT] Holding Orb"] = {
364708,
},
["Reintegrazione dello Schema: Scarabeide Feroce"] = {
364732,
},
["Erbalmente Irritato"] = {
364737,
},
["Reintegrazione dello Schema: Multipollo"] = {
364744,
},
["Reintegrazione dello Schema: Fasianide Violento"] = {
364745,
},
["Reintegrazione dello Schema: Geomentale Stabilizzato"] = {
364746,
},
["Reintegrazione dello Schema: Nucleo Omnipotenziale"] = {
364747,
},
["Reintegrazione dello Schema: Eco Risonante"] = {
364749,
},
["Reintegrazione dello Schema: Protolettico"] = {
364753,
},
["Reintegrazione dello Schema: Medusa del Terrore"] = {
364756,
},
["Reintegrazione dello Schema: Leporide Saltellante"] = {
364757,
},
["Reintegrazione dello Schema: Microelicide"] = {
364759,
},
["Reintegrazione dello Schema: Guscy"] = {
364760,
},
["Azurathel"] = {
364761,
364762,
},
["Reintegrazione dello Schema: Viperide Minaccioso"] = {
364763,
},
["Reintegrazione dello Schema: Vombatide Scavatore"] = {
364764,
},
["Lupi da Caccia"] = {
364769,
364886,
},
["[DNT] Pick Up & Carry Orb In Front"] = {
364771,
},
["Incantesimo dell'icona Runa del Progenitore 1 (ADC)"] = {
364772,
},
["Incantesimo dell'icona di Rune del Progenitore 4 (ADC)"] = {
364775,
},
["Incantesimo dell'icona della Runa 8 del Progenitore (ADC)"] = {
364776,
},
["Corpse Catcher Resonant Peaks [DNT]"] = {
364783,
},
["Cancel Aura Stacks - Progenitor Power - 30 (DNT)"] = {
364789,
},
["Force Learn Taxi Nodes from Area  [DNT]"] = {
364790,
},
["Treasure 1 Locus Gained - Player [DNT]"] = {
364793,
},
["Treasure 2  Locus Gained - Player [DNT]"] = {
364794,
},
["Treasure 3  Locus Gained - Player [DNT]"] = {
364795,
},
["Treasure 4  Locus Gained - Player [DNT]"] = {
364796,
},
["Treasure 5  Locus Gained - Player [DNT]"] = {
364797,
},
["Progenitor Rune 3 Widget Icon Spell (DNT)"] = {
364798,
},
["Progenitor Rune 2 Widget Icon Spell (DNT)"] = {
364799,
},
["Progenitor Rune 5 Widget Icon Spell (DNT)"] = {
364800,
},
["Progenitor Rune 6 Widget Icon Spell (DNT)"] = {
364801,
},
["Progenitor Rune 7 Widget Icon Spell (DNT)"] = {
364802,
},
["Progenitor Rune 9 Widget Icon Spell (DNT)"] = {
364803,
},
["Progenitor Rune 10 Widget Icon Spell (DNT)"] = {
364804,
},
["Progenitor Rune 11 Widget Icon Spell (DNT)"] = {
364805,
},
["Progenitor Rune 12 Widget Icon Spell (DNT)"] = {
364806,
},
["Effusione Opprimente"] = {
364808,
},
["Barriera dell'Essenza"] = {
364811,
},
["Protezione Cosmica"] = {
364822,
458247,
458262,
},
["Assalti Esilianti"] = {
364830,
},
["Interesse Suscitato"] = {
364831,
368051,
},
["Proiezione del Peccato"] = {
364839,
364840,
364865,
364866,
364867,
},
["Nucleo Infranto"] = {
364843,
364845,
1231328,
1231334,
},
["Dispiegamento"] = {
364846,
368801,
368804,
368887,
369119,
},
["Completata"] = {
364848,
},
["Proiezioni del Peccato"] = {
364850,
},
["Dismiss Real Core Bot (DNT)"] = {
364862,
},
["Rivelazione Anomalia"] = {
364871,
},
["Ping Poco Ovest"] = {
364887,
},
["Assalto Illusorio"] = {
364888,
364889,
364890,
364891,
},
["Channel: Lightning to Target PRECAST TEST [DNT]"] = {
364894,
},
["[DND] Cypher Currency - Aura Regen - MAIN"] = {
364896,
},
["[DNT] Skolex Beauty Stuff 2"] = {
364898,
},
["[DND] Cypher Currency - Cancel Aura Stacks"] = {
364901,
},
["Ping Poco Sud-Ovest"] = {
364903,
},
["Raggio di Prelancio"] = {
364907,
},
["Ping Poco Sud"] = {
364909,
},
["Potenza Ombrale"] = {
364920,
365097,
},
["Spazzata Alare"] = {
364941,
365041,
},
["In sella alla Jiro Suprema"] = {
364946,
364947,
},
["Attivatore Area dello Scudo della Verità"] = {
364956,
},
["[DNT] AIcast Attuning"] = {
364958,
},
["[DNT] AIcast AiCast Attuning"] = {
364965,
},
["Jiro Soccorso"] = {
364968,
},
["Decostruttore"] = {
364971,
365491,
},
["[DNT] Boss Emote - Jiro Will Not Leave"] = {
364973,
},
["Muro Tempestoso"] = {
364974,
393467,
},
["[DNT] Mine Visuals"] = {
364980,
},
["[DND] Pocopoc Energy"] = {
364981,
},
["Ferite Pungenti"] = {
364985,
},
["Forma d'Energia"] = {
364991,
365004,
465379,
471555,
1214803,
1214817,
1214894,
1214895,
1214913,
1215306,
},
["Lancio Granulo"] = {
364997,
364998,
},
["Cristallizzato"] = {
364999,
},
["Test <DNT>"] = {
365003,
},
["Terrore Psichico"] = {
365008,
369011,
},
["Estrazione Scintilla"] = {
365009,
365016,
365192,
},
["Scintilla Cosmica"] = {
365011,
},
["Parola del Dominio: Scudo"] = {
365013,
},
["Stella Malvagia"] = {
365017,
365021,
365024,
365030,
365112,
365992,
366674,
373057,
373060,
},
["Supernova Effimera"] = {
365018,
},
["Armata dell'Inganno"] = {
365022,
365025,
365026,
},
["Pocopoc Cuoco"] = {
365023,
366694,
},
["Ancora Pelagos"] = {
365027,
365028,
},
["Ad Astra"] = {
365031,
365032,
367776,
367777,
},
["Fioritura Rinvigorente"] = {
365037,
365038,
365306,
365308,
366846,
},
["Riflessi Tetri"] = {
365039,
365120,
365121,
365451,
},
["Urto del Comando"] = {
365044,
365053,
},
["[DNT] Start KalirConvo"] = {
365054,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Tempesta Accecante"] = {
365060,
},
["Completamento Missioni Fase 8 Capitolo 4"] = {
365066,
},
["Calamità Sferzante"] = {
365067,
365152,
365154,
365156,
},
["[DNT] Taelia Stand"] = {
365069,
},
["[DNT] Backup Award Kill Credit"] = {
365081,
365111,
},
["Reintegrazione dello Schema: Cervide Regale Tenue"] = {
365082,
},
["Reintegrazione dello Schema: Destriero di Zereth Spezzato"] = {
365084,
},
["Reintegrazione dello Schema: Mortelesta"] = {
365085,
},
["Reintegrazione dello Schema: Vespide Svolazzatore"] = {
365086,
},
["Reintegrazione dello Schema: Vespide Alabronzea"] = {
365087,
},
["Reintegrazione dello Schema: Ronzio"] = {
365088,
},
["Reintegrazione dello Schema: Volarabbia Forgiato"] = {
365089,
},
["Reintegrazione dello Schema: Cacciatore del Deserto"] = {
365090,
},
["Reintegrazione dello Schema: Falconide Adattato alla Fauce"] = {
365091,
},
["Reintegrazione dello Schema: Falconide Predatore"] = {
365092,
},
["Reintegrazione dello Schema: Strisciatore della Genesi"] = {
365093,
},
["Reintegrazione dello Schema: Camminatore Taracnide"] = {
365094,
},
["Reintegrazione dello Schema: Saltatore Ineffabile"] = {
365095,
},
["Reintegrazione dello Schema: Bufonide Placcato in Oro"] = {
365096,
},
["Reintegrazione dello Schema: Bufonide Paziente"] = {
365098,
},
["Reintegrazione dello Schema: Saltatore Prototipo"] = {
365099,
},
["Reintegrazione dello Schema: Bufonide Rugginoso"] = {
365101,
},
["Reintegrazione dello Schema: Annusacristalli Curioso"] = {
365102,
},
["Reintegrazione dello Schema: Vombatide Oscuro"] = {
365103,
},
["Reintegrazione dello Schema: Vombatide Adornato"] = {
365104,
},
["Reintegrazione dello Schema: Serenata"] = {
365105,
},
["Reintegrazione dello Schema: Elicide Bronzeo"] = {
365106,
},
["Try To Say Something [DNT]"] = {
365107,
368929,
},
["Reintegrazione dello Schema: Prototipo di Turbolumaca Fallito"] = {
365108,
},
["Reintegrazione dello Schema: Elicide Scarlatto"] = {
365109,
},
["Granulo Effimero"] = {
365117,
368672,
368673,
368674,
368676,
368814,
368815,
369168,
},
["Creatura Effimera"] = {
365119,
},
["Dazzled Screen Effect (DNT)"] = {
365124,
},
["Dazzled Screen Effect Escalation (DNT)"] = {
365125,
},
["[DNT] Unequip Vambraces"] = {
365130,
},
["[DNT] Equip Long Vambraces"] = {
365131,
470806,
},
["[DNT] Equip Diamond Vambraces"] = {
365132,
},
["[DNT] Unequip Face Decoration"] = {
365133,
},
["[DNT] Equip Face Decoration"] = {
365134,
},
["[DNT] Unequip Core Shield"] = {
365135,
},
["[DNT] Equip Core Shield"] = {
365136,
},
["[DNT] Unequip Core Upgrade"] = {
365137,
},
["[DNT] Equip Core Upgrade"] = {
365138,
},
["Need: Resource 2 [DNT]"] = {
365139,
},
["Need: Resource 3 [DNT]"] = {
365140,
},
["Need: Resource 4 [DNT]"] = {
365141,
},
["Need: Resource 5 [DNT]"] = {
365142,
},
["Need: Resource 6 [DNT]"] = {
365143,
},
["Need: Resource 7 [DNT]"] = {
365145,
},
["Need: Resource 8 [DNT]"] = {
365146,
},
["Poltiglia Paralizzante"] = {
365155,
365165,
},
["Check: Construction Done [DNT]"] = {
365160,
},
["Construction Table Aura [DNT]"] = {
365163,
},
["Contusione Cosmica"] = {
365168,
365171,
365251,
},
["Barriera Impura"] = {
365173,
365293,
365295,
365633,
},
["Assalti Protettivi"] = {
365175,
365176,
},
["[DNT] E'rnee Transform"] = {
365178,
365179,
},
["Ordine di Neltharion"] = {
365186,
365498,
},
["Lama della Mangiatempeste"] = {
365194,
365413,
375568,
391975,
},
["Quest Accept [DNT]"] = {
365195,
367962,
368981,
465760,
1225495,
1298493,
},
["Prisma dell'Inversione"] = {
365200,
365202,
365266,
},
["Ping Self and Summons 6 [DNT]"] = {
365203,
},
["Ping Self and Summons 7 [DNT]"] = {
365204,
},
["Via dell'Inizio"] = {
365205,
},
["Energy 01 Scene (DNT)"] = {
365206,
},
["Energy 02 Scene (DNT)"] = {
365208,
},
["Pocopoc Ammiraglio"] = {
365211,
366699,
},
["Cancel Aura by Label - Dazzled (DNT)"] = {
365213,
},
["Testata Debilitante"] = {
365215,
},
["Speranza di Anduin"] = {
365218,
},
["Angoscia Condivisa"] = {
365223,
},
["Breaking the Oathmaker Conversation"] = {
365231,
},
["RTC: Libero Arbitrio"] = {
365232,
},
["Ping Self and Summons 8 [DNT]"] = {
365234,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 2"] = {
365238,
},
["[DNT] Check for Players"] = {
365244,
464192,
1309573,
},
["Ping Automa"] = {
365245,
},
["Nucleo"] = {
365247,
},
["[DNT] Backup Kill Credit"] = {
365248,
1291106,
},
["Risveglio Cosmico"] = {
365249,
365250,
},
["Aspetto della Guardia"] = {
365253,
},
["[DNT] Hold Carpet Roll"] = {
365256,
},
["Creazione Sentinella Automa"] = {
365257,
366026,
368868,
},
["Sentinella Automa"] = {
365258,
},
["RTC: Free Will Credit"] = {
365259,
},
["Bocciolo di Smeraldo Migliorato"] = {
365262,
},
["Spore Virulente"] = {
365267,
365340,
365372,
365554,
},
["Assalti Umilianti"] = {
365269,
365270,
365271,
365272,
366931,
},
["Malizia Irrequieta"] = {
365274,
},
["Corpse Catcher Resonant Peaks - Interiors [DNT]"] = {
365275,
},
["Teletrasporto: Interno"] = {
365276,
},
["Timer Residuo"] = {
365291,
},
["Prisma Frantumante"] = {
365294,
365297,
},
["[DNT] Throw Water"] = {
365296,
},
["Protocollo di Eliminazione"] = {
365299,
365301,
409942,
410764,
449155,
449157,
},
["[DNT] Ping Oracle"] = {
365303,
},
["Ferita Fasica"] = {
365309,
367176,
},
["[DNT] Skip to Stormheim"] = {
365312,
},
["Fenditura del Divoratore Cosmetica"] = {
365313,
},
["[DNT] Return to Docks"] = {
365314,
370085,
},
["Salta Introduzione Zereth Mortis"] = {
365316,
},
["Rebel Leadership Back flag (Dragonspawn) [DNT]"] = {
365319,
},
["Rebel Leadership Back flag (Drakonid) [DNT]"] = {
365322,
},
["Evocazione: E'rnee"] = {
365323,
365326,
365357,
365358,
365366,
366069,
},
["Global - Copy Me - Teleport to Transport Safe Loc"] = {
365327,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 1"] = {
365332,
},
["Rampa delle Catene dell'Angoscia"] = {
365333,
},
["Predatore Cosmico"] = {
365334,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 2"] = {
365335,
},
["IGC: Raszageth the Storm-Eater"] = {
365341,
369205,
},
["Evocazione: Incubus"] = {
365349,
},
["Ricarica di Pocopoc"] = {
365351,
},
["Patto dell'Incubus"] = {
365355,
},
["Patto della Succube"] = {
365360,
},
["Eco Tormentante"] = {
365368,
365371,
},
["Ira della Mangiatempeste"] = {
365374,
378755,
},
["Protocollo di Ridimensionamento"] = {
365376,
},
["[DND] Ping Pocopoc To Ride Customizer"] = {
365379,
},
["Check if 65330 and 65337 completed to auto complete 64889  (DNT)"] = {
365380,
},
["Nuvola Nebulare"] = {
365381,
},
["Instabilità Mutevole"] = {
365384,
},
["Grido di Disgusto"] = {
365385,
},
["Dardo dell'Apocalisse"] = {
365386,
},
["[DNT] E'rnee Scatter"] = {
365388,
365398,
365407,
365408,
365410,
},
["Attivazione Guardiano Risonante"] = {
365391,
},
["[DND] Upgrades - Talent - Glyphic 2 - Crystalized Buff - Rank 1"] = {
365392,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 3"] = {
365393,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 3"] = {
365394,
},
["[DNT] Area Pulse"] = {
365395,
},
["Spruzzo Impantanato"] = {
365399,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 1"] = {
365402,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 2"] = {
365403,
},
["[DNT] KC: Grant Meet Credit"] = {
365405,
},
["Dominio Totale"] = {
365418,
365444,
365852,
},
["Incarnazione del Tormento"] = {
365419,
},
["Scarico Effimero"] = {
365421,
365422,
},
["Scossa Sismica Sommersa"] = {
365424,
365440,
365442,
365574,
},
["Consumo Vitale"] = {
365426,
365439,
365441,
365446,
},
["[DNT] Ping E'rnee"] = {
365427,
},
["Decifratori del Cartello Xy"] = {
365428,
},
["Test Gathered  Item 01"] = {
365430,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Morte Apparente Permanente (Desaturazione, Effetto Fauce)"] = {
365443,
},
["Anima Sfregiata"] = {
365445,
},
["Visuale Successo Tessera Fuoco"] = {
365448,
},
["[DND] Ping Customizer To Make Player Ping Automa"] = {
365449,
},
["[DND] Ping Pocopoc for Direct Ride"] = {
365450,
},
["Effimero Armonizzato"] = {
365455,
365474,
},
["Pietra Armonizzante di Effimero"] = {
365456,
365457,
},
["Ondata d'Odio"] = {
365458,
365463,
365739,
365744,
366142,
366143,
366144,
},
["Uccisione: Pieno d'Acqua"] = {
365460,
},
["Generazione Spettro della Tempesta"] = {
365461,
},
["[DNT] Channel on Orb"] = {
365462,
},
["Odio Interiore"] = {
365466,
},
["Settimana dei Codici 9"] = {
365471,
},
["Abbraccio Ombrale"] = {
365473,
393760,
393763,
},
["Oscuramento Solare"] = {
365475,
},
["Oscuramento Lunare"] = {
365476,
},
["[DNT] Inside Haven"] = {
365479,
},
["Raszageth contro Ebissian"] = {
365480,
376452,
},
["[DND] Language - Interface 2"] = {
365481,
},
["Visuale Successo Piastrella Attivatore"] = {
365482,
365486,
365487,
365488,
365489,
365490,
},
["Builder Almost Revives [DNT]"] = {
365484,
},
["Gabbia del Passeggero"] = {
365485,
},
["NoSight [DNT]"] = {
365492,
365493,
},
["Alerted Automa: Searchlight Visual [DNT]"] = {
365494,
},
["Ricordo: Ordine Finale di Neltharion"] = {
365496,
},
["Memory: Neltharion's Final Command (Abandon)"] = {
365497,
},
["Affermazione del Libero Arbitrio"] = {
365500,
},
["Libero Arbitrio Ottenuto"] = {
365501,
},
["Ordine Finale"] = {
365502,
},
["Evocazione: Inseguitore dell'Ordine di Neltharion"] = {
365503,
},
["Ordine di Neltharion Osservato"] = {
365505,
365506,
},
["[DNT] Ongoing Wave Event"] = {
365509,
},
["[DNT] Ping Controller - Wave 1 Complete"] = {
365510,
407166,
},
["[DNT] Wave 1 Complete"] = {
365511,
366167,
473488,
},
["[DNT] Wave 3 Complete"] = {
365513,
366168,
473510,
},
["Kill Credit: Wave End [DNT]"] = {
365515,
},
["[DNT] Ping Controller - Wave 2 Complete"] = {
365516,
407167,
},
["[DNT] Ping Controller - Wave 3 Complete"] = {
365517,
407168,
},
["[DNT] Ping Controller - Wave 4 Complete"] = {
365518,
407169,
},
["Coroutine di Supporto"] = {
365519,
},
["Osmosialico"] = {
365522,
366358,
367092,
367259,
},
["Muco Appiccicoso Risonante"] = {
365523,
},
["Flexialico"] = {
365524,
366364,
367084,
367258,
},
["Focialico"] = {
365527,
366359,
367094,
367257,
},
["Velocialico"] = {
365528,
366361,
367081,
367256,
},
["Summon Ch1 Ending [DNT]"] = {
365529,
},
["Evocazione: Folla"] = {
365530,
365532,
365533,
365534,
365535,
365536,
365537,
},
["Cancel Ch1 Ending [DNT]"] = {
365531,
},
["Oscurialico"] = {
365539,
366351,
367099,
367255,
},
["Potenzialico"] = {
365540,
366360,
367098,
367254,
},
["Costialico"] = {
365541,
366363,
367085,
367263,
},
["Ealialico"] = {
365542,
366356,
367095,
367266,
},
["Tossicialico"] = {
365543,
366580,
367086,
367271,
},
["Deflettialico"] = {
365544,
365968,
367091,
367265,
},
["Assorbitalico"] = {
365545,
366362,
367083,
367264,
},
["Reflettialico"] = {
365546,
366056,
366584,
367089,
367268,
},
["Extrattalico"] = {
365547,
366354,
367097,
367267,
},
["Fortialico"] = {
365548,
366130,
366583,
367088,
367270,
},
["Robustialico"] = {
365549,
366137,
366585,
367090,
367272,
},
["Relialico"] = {
365550,
366357,
367093,
367173,
},
["Efficialico"] = {
365551,
366582,
367087,
367269,
},
["PTR - Impostato per 9.2"] = {
365555,
},
["Strappo delle Radici Completo"] = {
365556,
},
["Pioggia di Mortis"] = {
365557,
365558,
365561,
365562,
365565,
365698,
},
["Mangiatore di Anime del Gladiatore Cosmico"] = {
365559,
},
["Presa Conversazione"] = {
365567,
},
["Raffica Forzata"] = {
365568,
365569,
},
["Command - Context Text 1"] = {
365573,
},
["Neltharion's Command - Re-issue"] = {
365578,
365579,
},
["[DND] Pocopoc Customizer - JZB"] = {
365586,
},
["Invito Scritto"] = {
365587,
365588,
},
["Apparizione Nucleo - Impresa - Automa Esaurito"] = {
365590,
},
["[DND] Test Customizer - Spawn Visual"] = {
365595,
},
["RTC: Fuga dall'Isola Proibita"] = {
365601,
372132,
},
["Emanazione Ealialica"] = {
365602,
},
["Aggiunta Ping Controllo Mitico"] = {
365604,
365605,
365611,
365612,
365620,
365621,
},
["Collasso Reliquia"] = {
365608,
365613,
365622,
365732,
365801,
},
["Impeto Curativo"] = {
365616,
},
["[DND] Test Customizer - Despawn Fake Bot"] = {
365623,
},
["[DNT] Beam Visual"] = {
365625,
},
["Barriera Cosmica"] = {
365626,
1246917,
1246918,
1246925,
1261287,
1261289,
},
["Zona di Protezione"] = {
365627,
365629,
},
["Debug Anima Perduta"] = {
365630,
},
["Visita Turistica!"] = {
365635,
},
["Acceso"] = {
365637,
375554,
},
["Ologramma Acquisizione degli Automa"] = {
365642,
},
["Ologramma Laser degli Automa"] = {
365643,
369437,
},
["Ologramma Putrefazione Incursione degli Automa"] = {
365644,
},
["Bruciatura Cosmica"] = {
365645,
1239137,
},
["Materializzazione Schema"] = {
365649,
365665,
365675,
365676,
365678,
365679,
365690,
365691,
365692,
},
["Aspirazione dell'Odio"] = {
365651,
365657,
365661,
365666,
},
["Livello Chiave del Potere Impostato: 31"] = {
365654,
},
["Livello Chiave del Potere Impostato: 32"] = {
365656,
},
["Livello Chiave del Potere Impostato: 33"] = {
365658,
},
["Livello Chiave del Potere Impostato: 34"] = {
365659,
},
["Livello Chiave del Potere Impostato: 35"] = {
365660,
},
["Aggiunta Modificatore Chiave del Potere: Inferno"] = {
365664,
},
["Ondata 02 Teletrasporto 01"] = {
365668,
},
["Ondata 02 Teletrasporto 02"] = {
365669,
},
["Ondata 02 Teletrasporto 03"] = {
365670,
},
["Ondata 03 Teletrasporto 01"] = {
365671,
},
["Ondata 03 Teletrasporto 02"] = {
365672,
},
["Ondata 03 Teletrasporto 03"] = {
365673,
},
["Ondata 03 Teletrasporto 04"] = {
365674,
},
["Forgiatura delle Isole dei Draghi"] = {
365677,
365699,
},
["Sovrintendente (Cosmetico)"] = {
365684,
},
["Contusione Sconsacrata"] = {
365685,
365686,
},
["Sovrintendenti del Cartello"] = {
365687,
365689,
365694,
365695,
365696,
365697,
},
["Ordini del Sovrintendente"] = {
365700,
365701,
},
["Luce del Buco Dominata"] = {
365702,
},
["Update Zone Auras and Phase Shift and Protected"] = {
365706,
},
["Richiamo dei Dannati"] = {
365709,
},
["Aliante dell'Esploratore"] = {
365710,
},
["Baluardo Riflettente"] = {
365714,
365715,
365719,
366803,
},
["Corpse Use Test (DNT)"] = {
365716,
365718,
},
["[DND] Anim Kit Test"] = {
365724,
},
["[DNT] Carrying Mawmetal Shard E (Flag)"] = {
365726,
},
["FX Test Prop"] = {
365727,
},
["Lama da Guerra Fusa Primordiale"] = {
365729,
},
["Lama Corta Fusa Primordiale"] = {
365730,
},
["Lama Incantata Fusa Primordiale"] = {
365731,
},
["Grandascia Fusa Primordiale"] = {
365734,
},
["Lega Fusa Primordiale"] = {
365735,
},
["Chiusura di Tutte le Botole"] = {
365736,
},
["[DNT] Enable Toss Shard B Extra Button"] = {
365738,
},
["[DNT] Enable Toss Shard E Extra Button"] = {
365742,
},
["Cosmetico Corazza Rimasta"] = {
365746,
},
["Pocopoc Pirata"] = {
365747,
366696,
},
["Veilwalking [DNT]"] = {
365748,
},
["Veil Gateway Open Credit [DNT]"] = {
365749,
},
["Teleport Visual [DNT]"] = {
365750,
},
["Scarico Antico"] = {
365751,
365752,
},
["[DNT] Enable Toss Shard A Extra Button"] = {
365754,
},
["[DNT] Enable Toss Shard C Extra Button"] = {
365756,
},
["[DNT] Enable Toss Shard D Extra Button"] = {
365758,
},
["Pocopoc Avventuroso"] = {
365759,
366697,
},
["Start [DNT]"] = {
365760,
407772,
445148,
},
["Manufatto Singolare"] = {
365761,
1222222,
},
["[DNT] Shard E Successfully Tossed"] = {
365764,
},
["[DNT] Ping Bunny for Shard E"] = {
365765,
},
["Armonia Strana"] = {
365768,
},
["[DNT] Ping Bunny for Shard D"] = {
365769,
},
["[DNT] Shard D Successfully Tossed"] = {
365770,
},
["Evocazione: Costrutti"] = {
365771,
365776,
},
["[DNT] Ping Bunny for Shard B"] = {
365772,
},
["[DNT] Shard B Successfully Tossed"] = {
365773,
},
["[DNT] Ping Bunny for Shard C"] = {
365774,
},
["[DNT] Shard C Successfully Tossed"] = {
365775,
},
["[DNT] Ping Bunny for Shard A"] = {
365777,
},
["[DNT] Shard A Successfully Tossed"] = {
365778,
},
["[DNT] Carrying Mawmetal Shard F (Flag)"] = {
365780,
},
["[DNT] Ping Bunny for Shard F"] = {
365781,
},
["[DNT] Enable Toss Shard F Extra Button"] = {
365783,
},
["[DNT] Shard F Successfully Tossed"] = {
365784,
},
["[DNT] Carrying Mawmetal Shard G (Flag)"] = {
365785,
},
["[DNT] Ping Bunny for Shard G"] = {
365786,
},
["[DNT] Enable Toss Shard G Extra Button"] = {
365788,
},
["[DNT] Shard G Successfully Tossed"] = {
365789,
},
["[DNT] Carrying Mawmetal Shard H (Flag)"] = {
365790,
},
["[DNT] Ping Bunny for Shard H"] = {
365791,
},
["[DNT] Enable Toss Shard H Extra Button"] = {
365793,
},
["[DNT] Shard H Successfully Tossed"] = {
365794,
},
["Gabbia degli Illuminati"] = {
365804,
365808,
365812,
365836,
365843,
365845,
},
["Frangifede Potenziato"] = {
365805,
365806,
},
["Summon Attacker (DNT)"] = {
365807,
365856,
365899,
365913,
},
["Camuffamento da Umano Carino"] = {
365809,
},
["Guardia Illuminata"] = {
365814,
365815,
365817,
365818,
},
["Frammento di Speranza"] = {
365816,
365827,
365828,
365829,
365990,
366480,
},
["Checking Spawns (DNT)"] = {
365819,
365822,
},
["Mazzuola Crudele"] = {
365825,
},
["Procedura di Distruzione"] = {
365830,
365831,
},
["[DND] Enhancement: Deflection"] = {
365832,
},
["Dubbio Paralizzante"] = {
365833,
},
["Paura dell'Ignoto"] = {
365834,
},
["[DNT] Maw Channel Directed"] = {
365837,
},
["Tutorial Completato"] = {
365842,
366043,
366113,
},
["[DNT] Kill Credit - Screechflight Nest Interact"] = {
365844,
},
["Detonazione del Manufatto"] = {
365847,
},
["Requisizione"] = {
365850,
415364,
415388,
430485,
},
["Fabbricazione Armamenti"] = {
365851,
365855,
365858,
},
["Eruzione Impura"] = {
365853,
},
["Protocollo di Impollinazione"] = {
365859,
365860,
},
["Tutorial"] = {
365861,
365862,
365864,
365865,
365867,
365963,
365964,
365965,
365967,
366044,
366045,
366047,
366048,
366049,
366050,
366051,
366052,
366053,
366054,
366109,
366110,
366112,
367693,
367695,
},
["Armamenti Esplosivi"] = {
365866,
365919,
},
["Dolphin Swimming [DNT]"] = {
365868,
396299,
},
["Dolphin Jump [DNT]"] = {
365869,
396300,
},
["[DNT] Debug Do Not Trigger P2"] = {
365874,
},
["[DNT] Debug Do Not Trigger P3"] = {
365875,
},
["Polvere d'Anima"] = {
365876,
},
["Veil Gateway Open to Mechagon Credit [DNT]"] = {
365878,
},
["Creazioni Rifiutate"] = {
365880,
365883,
},
["Addomesticamento Supremo: Orixal"] = {
365881,
},
["Generic - Earthquake Camera Shake (Small) - 4 sec - Only Seen By Caster"] = {
365885,
},
["Espulsione Fotonica"] = {
365886,
365887,
},
["Espulsione della Fauce"] = {
365888,
365889,
},
["Barriera Fotonica"] = {
365891,
},
["Evocazione: Combattente Automa"] = {
365892,
},
["Uccisione Combattente Evocato"] = {
365893,
},
["Manifestazione Dissoluzione"] = {
365898,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["Speranza Infranta"] = {
365904,
},
["Scarica dei Giurafauce"] = {
365918,
},
["Plasmatura della Realtà"] = {
365921,
365924,
365929,
365930,
365957,
},
["[DNT] Flight Orb Visual"] = {
365922,
},
["[DNT] Cancel Carrying Aura"] = {
365927,
365940,
365947,
},
["[DNT] Cancel All Auras"] = {
365931,
365951,
},
["Maestria Aerea"] = {
365933,
},
["Potere Profanato"] = {
365934,
},
["FX Test Instant"] = {
365936,
},
["Braci di Rubino"] = {
365937,
},
["Addomesticamento Supremo: Hadeon lo Spaccapietra"] = {
365941,
},
["Realtà Collassante"] = {
365942,
365948,
365949,
365952,
365953,
365954,
},
["Addomesticamento Supremo: Garudeon"] = {
365956,
},
["Rope Coil in Hand [DNT]"] = {
365959,
},
["Scarica Effimera"] = {
365975,
365976,
366639,
367100,
367119,
368675,
},
["Sperimentazione del Prototipo"] = {
365977,
},
["Despawn Clone [DNT]"] = {
365979,
367382,
},
["Teletrasporto Gigante degli Automa"] = {
365980,
},
["Ampliamento"] = {
365981,
},
["Centro Cosmico di Teletrasporto"] = {
365982,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["All Ch 6 Symbols Found [DNT]"] = {
365988,
},
["aura debug"] = {
366000,
},
["Teleport to Camber Alcove (DNT)"] = {
366002,
},
["Teleport to Repertory Alcove (DNT)"] = {
366003,
},
["Teleport to Rondure Alcove (DNT)"] = {
366004,
},
["Teleport to Dormant Alcove (DNT)"] = {
366005,
},
["Teleport to Fulgor Alcove (DNT)"] = {
366006,
},
["Teleport to Inner Chamber - Treasure Access (DNT)"] = {
366007,
},
["Pioggia Effimera"] = {
366009,
366010,
366011,
366013,
},
["Granulo del Terminale"] = {
366012,
},
["Goccia Effimera"] = {
366015,
},
["Motore Effimero"] = {
366016,
366366,
},
["Tirannia"] = {
366017,
366018,
366019,
366022,
366030,
366132,
376888,
1224822,
1224825,
1271524,
},
["Marchio della Tirannia"] = {
366020,
},
["Barriera del Terminale"] = {
366021,
368936,
},
["Codificato"] = {
366028,
366029,
366032,
366037,
366038,
366039,
366040,
366065,
366124,
366126,
366128,
},
["Morso in Affondo"] = {
366031,
},
["[DNT] Vo Door Kill Credit"] = {
366033,
},
["Grabbing Jeb [DNT]"] = {
366034,
366036,
},
["Equipaggiamento di Jeb"] = {
366041,
},
["[DNT] Senses Sync Maintain"] = {
366055,
},
["Salvatore del Sepolcro"] = {
366057,
366059,
366061,
366071,
366072,
366088,
},
["Residuo Instabile"] = {
366058,
366070,
366090,
},
["Codice Vy Codificato"] = {
366060,
},
["Ricostruzione Completa"] = {
366062,
368917,
},
["Codice Wo Codificato"] = {
366063,
},
["Codice Urh Codificato"] = {
366064,
},
["Venti Ipersonici"] = {
366066,
366067,
},
["[DNT] Kill Credit - Bluefeather Hatchling Plucked"] = {
366068,
},
["Polvere Oscurante"] = {
366074,
366076,
},
["Picchiata Afferrante"] = {
366077,
367323,
},
["[DNT] Crowd Scene in Oribos"] = {
366079,
},
["Purify (Channel)"] = {
366080,
},
["RP Scene 010 Convo"] = {
366083,
},
["Pocopoc Malvagio"] = {
366084,
366700,
},
["Disfunzione Robustialica"] = {
366085,
},
["Vista Eterna"] = {
366089,
},
["Manastorm's Ego Credit [DNT]"] = {
366098,
},
["Manastorm's Reaction - Lay it on Thick [DNT]"] = {
366099,
},
["Manastorm's Reaction - Vague [DNT]"] = {
366100,
},
["Manastorm's Reaction - Too Awesome Not to be Me [DNT]"] = {
366101,
},
["Pugni di Pietrapolvere"] = {
366116,
366117,
366118,
366119,
366120,
},
["Matrice Brillante"] = {
366121,
},
["Decodificato"] = {
366122,
368070,
},
["Frammento di Vy"] = {
366123,
},
["Frammento di Wo"] = {
366125,
},
["Frammento di Urh"] = {
366127,
},
["Disfunzione Fortialica"] = {
366129,
},
["Bagliore della Crescita"] = {
366135,
},
["Apparizione del Divoratore"] = {
366138,
},
["Cancel Spells (DNT)"] = {
366140,
},
["Rilascio Codice"] = {
366141,
},
["Controllore Attivatore Area"] = {
366145,
366146,
366147,
},
["Punto d'Ancoraggio della Nascita"] = {
366149,
},
["[DND] Create Cypher Anima Cell Maintain Summon Crystalized"] = {
366154,
},
["Regressione"] = {
366155,
367364,
},
["Pocopoc Pacifico"] = {
366157,
366695,
},
["Portale del Divoratore"] = {
366158,
},
["Protezioni Impresse"] = {
366159,
366229,
},
["Emanazione Tossicialica"] = {
366184,
},
["Barriera di Lucefitta"] = {
366185,
366186,
},
["Taglio Esplosivo"] = {
366187,
},
["Celerità Potenziata"] = {
366192,
},
["Assalti di Lucefitta"] = {
366193,
366194,
},
["Alfiere del Cosmo"] = {
366195,
366311,
},
["Imboscata di Tachioni"] = {
366196,
366197,
366198,
366200,
},
["Saccheggio Reliquie"] = {
366201,
},
["Bombardamento Cosmico"] = {
366203,
366206,
},
["[DNT] Hand Over Flowers"] = {
366205,
1216091,
},
["Translocator - Spell Visual [DNT]"] = {
366207,
368262,
},
["Cambio di Colore"] = {
366212,
376203,
},
["Urto Duplicato"] = {
366216,
},
["Aggregato di Gravitoni"] = {
366217,
366231,
366274,
},
["[DNT] Duplicate Squish"] = {
366218,
},
["[DNT] Crowd Scene in Crucible"] = {
366219,
},
["Evocazione: Sayaad"] = {
366222,
474381,
},
["[DNT] Visual"] = {
366225,
366226,
369081,
369084,
420029,
420976,
425044,
437364,
442558,
463339,
463706,
463824,
463826,
463827,
463850,
465861,
1214241,
1233679,
1250945,
1269325,
1269333,
1301379,
1307625,
},
["Frantumazione Famelica"] = {
366227,
366228,
},
["[DNT] Ping Pocopoc"] = {
366230,
},
["Purify (Cast)"] = {
366235,
366386,
},
["[DNT] Kill Credit: Chromatic Rosid"] = {
366237,
},
["Vanished (DNT)"] = {
366238,
},
["Conciatura delle Isole dei Draghi"] = {
366239,
366249,
},
["Oreficeria delle Isole dei Draghi"] = {
366240,
366250,
},
["Runografia delle Isole dei Draghi"] = {
366241,
366251,
},
["Erbalismo delle Isole dei Draghi"] = {
366242,
},
["Pesca delle Isole dei Draghi"] = {
366243,
366253,
},
["Ingegneria delle Isole dei Draghi"] = {
366244,
366254,
},
["Incantamento delle Isole dei Draghi"] = {
366245,
366255,
},
["Cucina delle Isole dei Draghi"] = {
366246,
366256,
},
["Alchimia delle Isole dei Draghi"] = {
366248,
366261,
},
["Sartoria delle Isole dei Draghi"] = {
366258,
366262,
},
["Scuoiatura delle Isole dei Draghi"] = {
366263,
},
["Estrazione delle Isole dei Draghi"] = {
366264,
},
["Channel: Earth from Target (Orb) [DNT]"] = {
366266,
},
["Runa della Costrizione"] = {
366268,
366284,
366285,
},
["Corpo di Pocopoc di Bronzo e Oro"] = {
366270,
},
["Spoken to Visage (DNT)"] = {
366271,
},
["Più Veloce!"] = {
366272,
},
["Channel: Earth to Target (Orb) [DNT]"] = {
366273,
},
["Channel: Lava from Target (Orb) [DNT]"] = {
366276,
},
["Protocollo di Sicurezza"] = {
366277,
366278,
},
["Corpo di Pocopoc di Berillio e Argento"] = {
366280,
},
["Corpo di Pocopoc di Cobalto e Rame"] = {
366281,
},
["Corpo di Pocopoc di Rubino e Platino"] = {
366282,
},
["Componenti di Pocopoc di Oro e Rubino"] = {
366283,
},
["Soppressione Incatenata"] = {
366287,
},
["Fotocamera del Catalogatore"] = {
366290,
372817,
372822,
385025,
385635,
386070,
386504,
400043,
403115,
404936,
406237,
406238,
420670,
420716,
420896,
444009,
448448,
1221728,
1221734,
1248154,
},
["Componenti di Pocopoc d'Argento e Berillio"] = {
366291,
},
["Componenti di Pocopoc di Rame e Cobalto"] = {
366292,
},
["Avambracci di Diamante di Pocopoc"] = {
366293,
},
["Catalogo"] = {
366294,
372815,
406246,
},
["Lancio Vigoroso"] = {
366296,
},
["Decorazione Viso di Pocopoc"] = {
366298,
},
["Nucleo Protetto di Pocopoc"] = {
366299,
},
["Nucleo Potenziato di Pocopoc"] = {
366300,
},
["Componenti di Pocopoc di Platino e Smeraldo"] = {
366301,
},
["Bonus Aura (Accepts Override Points)"] = {
366306,
},
["Catene dell'Essenza"] = {
366307,
366310,
},
["Giocoleria"] = {
366308,
366313,
366338,
366679,
366683,
},
["Blocker Aura [DNT]"] = {
366317,
394127,
396899,
398016,
399951,
407414,
428533,
450684,
450686,
450687,
450688,
450689,
450690,
463955,
1224357,
1224376,
1248111,
1308837,
1311116,
},
["Patto Rinforzato - Succube"] = {
366323,
},
["Giocoleria col Nucleo"] = {
366324,
},
["Patto Rinforzato - Incubus"] = {
366325,
},
["Sayaad Casuale"] = {
366330,
},
["Evocazione: Portale del Divoratore"] = {
366331,
},
["Visuals (DNT)"] = {
366332,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Highlight Aura [DNT]"] = {
366340,
398017,
407894,
1279196,
},
["Portal Proximity - Close [DNT]"] = {
366341,
},
["Nucleo Danneggiato"] = {
366342,
},
["Summon: Raft [DNT]"] = {
366343,
385027,
385643,
386079,
386500,
387195,
387340,
387346,
387354,
404931,
420663,
420893,
432362,
432365,
447166,
448401,
449615,
449616,
465499,
465502,
1249944,
1265429,
1289996,
},
["Portal Proximity - Medium [DNT]"] = {
366344,
},
["Portal Proximity - Far [DNT]"] = {
366345,
},
["Cancel Bonus Aura [DNT]"] = {
366346,
},
["Buff: Pull Lava Orb From Target (+Damage) (10s) [DNT]"] = {
366347,
},
["Portal Located - Cancel Auras [DNT]"] = {
366348,
},
["Spoken to Ve'nari (DNT)"] = {
366350,
},
["Sintesi di Protoforma (Cavalcatura)"] = {
366367,
},
["Sintesi di Protoforma (Mascotte da Combattimento)"] = {
366368,
},
["[DNT] Energy Gain"] = {
366370,
387752,
390842,
422982,
440604,
445998,
1217172,
1224576,
1224577,
1225231,
1225235,
1235415,
1235416,
1236167,
1236168,
1243830,
1243831,
1247528,
1247529,
1289859,
1289860,
1289864,
1289869,
1311536,
1315205,
},
["Channel: Carry Barrel [DNT]"] = {
366371,
},
["Annientamento Planetario"] = {
366372,
366374,
366377,
},
["Mysterious Aura (DNT)"] = {
366373,
},
["Channel: Carry Bone Wrap [DNT]"] = {
366375,
},
["Channel: Carry Bag(01/02) [DNT]"] = {
366376,
},
["Manto Stellare"] = {
366379,
},
["Channel: Carry Cooking Pot [DNT]"] = {
366380,
},
["Channel: Carry Incense [DNT]"] = {
366382,
},
["Can Have Glow and Behold Tracker Aura [DNT]"] = {
366383,
},
["Creazione Collare Uncinato dell'Incubus"] = {
366384,
},
["Channel: Carry Bone Bin [DNT]"] = {
366385,
},
["[DNT] Kill Credit: Sphere"] = {
366388,
},
["Scarica Cosmica"] = {
366389,
},
["Detonazione Cosmica"] = {
366390,
1246207,
},
["Detonazione Mirata"] = {
366391,
366392,
},
["Termoablazione"] = {
366393,
366394,
},
["[DNT] Broke Rock 1"] = {
366395,
},
["[DNT] Broke Rock 2"] = {
366396,
},
["Creazione Collare Uncinato della Succube"] = {
366398,
},
["Sangue di Azeroth"] = {
366401,
366404,
},
["Azerite Eruttante"] = {
366405,
366408,
366410,
},
["Raggio di Fusione"] = {
366409,
366415,
},
["Energia Cosmica"] = {
366411,
451704,
},
["Sputo Paralizzante"] = {
366412,
366413,
366425,
},
["Locrian Esper"] = {
366416,
366417,
366426,
366427,
},
["Evocazione: Costrutto del Cervo delle Rune"] = {
366420,
366421,
368484,
368485,
},
["Ridistribuzione Energia"] = {
366422,
366424,
366431,
366432,
366433,
368854,
368855,
368856,
368857,
},
["Nova Disintegrante"] = {
366423,
},
["[DNT] Jiro Repair Tool"] = {
366429,
},
["Tornio della Genesi"] = {
366436,
369786,
},
["Avvolto nel Terrore"] = {
366437,
366521,
},
["Effusione Effimera"] = {
366438,
366466,
366467,
366469,
366470,
366471,
366472,
},
["[DND] Enhancement: Avoidance"] = {
366440,
},
["Terrore Avvolgente"] = {
366441,
366476,
},
["[DND] Enhancement: Robustness"] = {
366442,
},
["[DND] Enhancement: Rigidity"] = {
366443,
},
["[DND] Enhancement: Critical Strike"] = {
366444,
},
["[DND] Enhancement: Toxicity"] = {
366445,
},
["[DND] Enhancement: Fault-Tolerance"] = {
366446,
},
["Threat"] = {
366447,
},
["[DND] Enhancement: Absorption"] = {
366450,
},
["[DND] Enhancement: Efficiency"] = {
366451,
},
["[DND] Enhancement: Extraction"] = {
366452,
},
["[DND] Enhancement: Haste"] = {
366453,
},
["[DND] Enhancement: Leech"] = {
366454,
},
["[DND] Enhancement: Maintainability"] = {
366455,
},
["[DND] Enhancement: Mastery"] = {
366456,
},
["[DND] Enhancement: Power"] = {
366457,
},
["[DND] Enhancement: Reflection"] = {
366458,
},
["[DND] Enhancement: Reliability"] = {
366459,
},
["[DND] Enhancement: Speed"] = {
366461,
},
["[DND] Enhancement: Stamina"] = {
366462,
},
["[DND] Enhancement: Versatility"] = {
366463,
},
["Ping Passeggero"] = {
366464,
},
["Centauro Makuur"] = {
366465,
},
["Attivatore Armageddon di Azeroth"] = {
366468,
},
["Annullamento Evocazione: Costrutto Magico del Cervo delle Rune"] = {
366473,
368805,
},
["[DNT] Give Repair Tool, Get Hammer"] = {
366488,
},
["Occhio Attento"] = {
366489,
},
["Attivatore Area"] = {
366492,
},
["[DNT] Cancel Rock Auras"] = {
366494,
},
["Scarabeo Schiacciato!"] = {
366495,
366496,
},
["Uther"] = {
366497,
},
["[DND] Create Cypher Anima Cell - Crystalized"] = {
366543,
},
["[DNT] Inside Guardian Area"] = {
366544,
},
["Scudi"] = {
366548,
},
["Riflettore Celeste"] = {
366552,
},
["Slancio Iniziale"] = {
366557,
},
["Ritirata Sciamante"] = {
366559,
367410,
},
["Raggio del Globo d'Acqua"] = {
366561,
},
["Aggiunta Modificatore Chiave del Potere: Ammantatura"] = {
366563,
},
["Nova Antica"] = {
366564,
366610,
366655,
366858,
366859,
},
["Codifica"] = {
366576,
},
["Nodo Terrestre Appreso 02"] = {
366577,
},
["Highmountain History credit [DNT]"] = {
366589,
},
["Dormant Chamber Treasure 01 [DNT]"] = {
366592,
},
["Dormant Chamber Treasure 02 [DNT]"] = {
366594,
},
["Dormant Chamber Treasure 03 [DNT]"] = {
366595,
},
["Dormant Chamber Treasure 04 [DNT]"] = {
366596,
},
["Dormant Chamber Treasure 05 [DNT]"] = {
366597,
},
["Dormant Chamber Treasure 06 [DNT]"] = {
366598,
},
["Dormant Chamber Treasure 07 [DNT]"] = {
366599,
},
["Plasma Radioso"] = {
366606,
368075,
},
["Teletrasporto: Focolare Immortale"] = {
366611,
},
["Estrazione dell'Effimero"] = {
366612,
366615,
366616,
366618,
},
["Teletrasporto Verme 1"] = {
366613,
},
["Teletrasporto Verme 2"] = {
366622,
},
["[DNT] Reset Fight Heartbeat"] = {
366623,
366624,
},
["Set: Esopiastre del Vilautomatron"] = {
366626,
},
["RTC: Dracthyr Intro - Alliance"] = {
366638,
},
["Stanza Ripulita dai Vermi"] = {
366640,
366641,
},
["[DNT] Set Achievement State"] = {
366642,
},
["[DNT] Cancel Summon Poco"] = {
366644,
},
["Serpe delle Nubi Magenta"] = {
366647,
},
["RP Chat Bubble on Vereesa"] = {
366648,
},
["Windrunners RP Heard"] = {
366650,
},
["Particella Astrale"] = {
366651,
},
["Teletrasporto Verme Principale"] = {
366654,
},
["Assistente Prefabbricato"] = {
366656,
368207,
368208,
368210,
},
["Progenitor Rune 3 Widget Icon Spell - Undiscovered (DNT)"] = {
366658,
},
["Progenitor Rune 1 Widget Icon Spell - Undiscovered (ADC)"] = {
366659,
},
["Progenitor Rune 8 Widget Icon Spell - Undiscovered (ADC)"] = {
366660,
},
["Progenitor Rune 10 Widget Icon Spell - Undiscovered (DNT)"] = {
366661,
},
["Progenitor Rune 4 Widget Icon Spell - Undiscovered (ADC)"] = {
366662,
},
["Progenitor Rune 9 Widget Icon Spell - Undiscovered (DNT)"] = {
366663,
},
["Progenitor Rune 12 Widget Icon Spell - Undiscovered (DNT)"] = {
366664,
},
["Eruzione Empia"] = {
366665,
},
["Accesso Riserve Auriche"] = {
366667,
},
["Recupero Bacino d'Animum Portatile"] = {
366668,
},
["Generazione Specie Codificata"] = {
366669,
},
["Ripristino Potenze della Genesi"] = {
366670,
},
["Miscela di Componenti d'Utilità"] = {
366671,
},
["Implementazione Combattimento Sintesi Secondaria"] = {
366672,
},
["Impatto Globo Erratico"] = {
366673,
},
["Annullamento Anello"] = {
366675,
},
["Spinta Schematica"] = {
366676,
},
["Spaccamondo"] = {
366677,
366678,
366776,
},
["Penguin Soul"] = {
366680,
},
["Erratico"] = {
366682,
},
["Polvere di Verme"] = {
366686,
},
["[DNT] Ping Pocopoc Treasure"] = {
366688,
},
["Play Movie [DNT]"] = {
366690,
},
["Flagello Gravitazionale"] = {
366701,
},
["Aurelide di Pocopoc"] = {
366702,
},
["Radiazioni d'Azerite"] = {
366703,
},
["Cosmetic - State Dead - Conditioned Vis"] = {
366705,
},
["Area Searched - Sound Only"] = {
366707,
},
["Dardo Infetto"] = {
366710,
428889,
},
["Pocoboldo"] = {
366711,
366718,
},
["Set: Paramenti dei Valarjar Onorevoli"] = {
366715,
},
["Collasso Spaziale"] = {
366716,
},
["[DNT] Search"] = {
366717,
},
["A Fel Path Through Time: On Aura Removed Start Quest"] = {
366721,
},
["[DNT] Chest Mount Jelly"] = {
366722,
},
["Carneficina Sotterranea"] = {
366724,
366726,
366727,
366733,
},
["[DNT] Ping Chest"] = {
366728,
},
["Espulsione Arcuata"] = {
366729,
366730,
366731,
389951,
390295,
},
["[DNT] Architect's Barrier"] = {
366732,
},
["Pepepec"] = {
366734,
366735,
},
["Volo di Zereth Mortis"] = {
366736,
},
["Liberazione Azurathel"] = {
366737,
},
["[DNT] Dimensional Falls Cave"] = {
366740,
},
["Bene Superiore - Orda"] = {
366741,
},
["Bene Superiore - Alleanza"] = {
366742,
},
["Meccanismo Luminoso"] = {
366743,
},
["Portale: Torgast"] = {
366748,
},
["[DNT] Jiro Channel Visual"] = {
366751,
},
["Trappola di Stasi del Continuum"] = {
366752,
},
["Arsenale: Armi dei Ferroscuro"] = {
366756,
},
["Segreti Strappati"] = {
366757,
366884,
},
["[DNT] Pet Creature"] = {
366762,
},
["Ricostruzione Anima"] = {
366767,
366768,
},
["[DNT]Cancel Pet Creature"] = {
366770,
},
["Rilascio Azurathel"] = {
366771,
},
["Amalgama d'Anime"] = {
366773,
},
["Azerite Consumata"] = {
366777,
366778,
369794,
},
["Azerite Corrotta"] = {
366781,
366782,
},
["Idroliche da Alte a Medie (Distruzione)"] = {
366785,
},
["Arsenale: Lame di Elune"] = {
366786,
},
["Set: Vessillo d'Arcanum Corrotto"] = {
366787,
},
["Set: Fili di Mezzanotte del Vagabondo"] = {
366788,
},
["Crostaceo Incrostato"] = {
366789,
},
["Sgracchio"] = {
366790,
},
["Tremolo Senior"] = {
366791,
},
["Barilotto dei Cieli"] = {
366792,
366793,
366794,
},
["[DNT] RP Chat Bubble on Taelia"] = {
366795,
},
["[DNT] Taelia/Bolvar RP Heard"] = {
366796,
},
["Raggio Potenziante"] = {
366797,
366798,
366804,
366964,
},
["Cypher Console Interact [DNT]"] = {
366811,
},
["Slancio in Avanti"] = {
366820,
372608,
376743,
386449,
1227914,
},
["Nucleo Radioattivo"] = {
366822,
366943,
},
["Schema di Richiamo"] = {
366828,
366829,
366830,
366832,
366922,
},
["Piccolo Maka'jin"] = {
366833,
},
["Chiave Arcana"] = {
366834,
},
["Blocco Teletrasporto"] = {
366835,
366836,
366837,
366838,
},
["Pippin"] = {
366841,
},
["Drazka'zet l'Iraconda"] = {
366842,
},
["Comando del Cervide"] = {
366843,
366844,
},
["Fonte Corrompente"] = {
366845,
},
["Parola del Dominio: Dolore"] = {
366849,
},
["Domination Word: Pain Lockout"] = {
366850,
},
["Throw Fruit: Target Selector [DNT]"] = {
366852,
},
["[DNT] Screechflight Totem Channeling"] = {
366854,
367225,
},
["Bee Soul"] = {
366857,
},
["Sfera della Meditazione Illuminata"] = {
366861,
},
["[DNT] Start Wave 1 Ping"] = {
366862,
},
["[DNT] Wave Event Reset Ping"] = {
366863,
},
["Ping Merl"] = {
366864,
},
["[DNT] Start Wave 2 Ping"] = {
366865,
},
["Distruzione Automa"] = {
366868,
366968,
},
["[DNT] Start Wave 3 Ping"] = {
366870,
},
["[DNT] Start Wave 4 Ping"] = {
366871,
},
["Fine Miserabile"] = {
366872,
},
["[DNT] Start Wave 5 Ping"] = {
366873,
},
["Azzeramento Fase"] = {
366874,
369827,
},
["[DNT] Orb Charging"] = {
366875,
},
["Lama a Caldo"] = {
366876,
366890,
},
["Pocopoc Regale Amorevole"] = {
366877,
366883,
},
["Attivatore Area Stampante 3D"] = {
366878,
},
["[DNT] Orb Charged Explosion"] = {
366879,
},
["Stampante 3D Corrotta"] = {
366880,
},
["Incenso d'Infinito"] = {
366882,
},
["[DNT] Ping Wave Controller- Wave 1 Complete"] = {
366885,
},
["[DNT] Ping Wave Controller- Wave Complete 2"] = {
366887,
},
["[DNT] Ping Wave Controller- Wave 3 Complete"] = {
366888,
},
["[DNT] Ping Wave Controller- Wave 4 Complete"] = {
366889,
},
["Rinomina Incubus"] = {
366891,
},
["Apparizione Grunt"] = {
366892,
},
["Exit [DNT]"] = {
366906,
448424,
},
["Barra dell'Energia del Prototipo dell'Assoluzione"] = {
366911,
},
["Pick Up Orb [DNT]"] = {
366912,
},
["Sparizione Aiuto"] = {
366913,
},
["Sinergia"] = {
366919,
366920,
366921,
},
["Morte Apparente Permanente (Sonno)"] = {
366923,
},
["Riflettore Dorato"] = {
366924,
},
["GdR Ascoltato tra Anduin e Mantogrigio"] = {
366925,
},
["Riflettore Etereo"] = {
366927,
},
["Fumetto di Chat GdR su Mantogrigio"] = {
366928,
},
["Numerose Zone di Pesca"] = {
366929,
},
["Chiave di Volta dell'Asilo"] = {
366930,
},
["GdR Ascoltato tra Lor'themar e Mantogrigio"] = {
366932,
},
["Fumetto di Chat GdR su Lor'themar"] = {
366934,
},
["Sforzo di Zereth Mortis"] = {
366935,
},
["Congegni di Xy'rath"] = {
366937,
},
["Ragnatela Multiuso di Xy'rath"] = {
366939,
366942,
366944,
},
["Pietra del Ritorno degli Illuminati"] = {
366945,
},
["Raggiungimento"] = {
366948,
472213,
},
["GdR Ascoltato tra Lor'themar e Baine"] = {
366952,
},
["Fumetto di Chat GdR su Baine"] = {
366954,
},
["Frantumatore di Mondi"] = {
366955,
367050,
367051,
367053,
367054,
},
["Sblocco Comprensione dell'Altoniano"] = {
366957,
},
["GdR Ascoltato tra Pelagos e Kleia"] = {
366958,
},
["Fumetto di Chat GdR su Pelagos"] = {
366959,
},
["Test Reveal Taxi Nodes"] = {
366960,
},
["Fumetto di Chat GdR su Tal-Inara"] = {
366961,
},
["Ash'adar, Araldo dell'Alba"] = {
366962,
},
["Locus Secundus Rivelato"] = {
366963,
},
["Apparizione Automa"] = {
366965,
},
["Bomba Fumogena di Xy'rath"] = {
366972,
},
["Builder Charge 2 [DNT]"] = {
366974,
},
["Gravid Repose Locus Used - Player [DNT]"] = {
366977,
},
["Quasar Instabile"] = {
366978,
366980,
366992,
367010,
370815,
},
["Quest UI Helper [DNT]"] = {
366981,
},
["Is Above Ground Level [DNT]"] = {
366982,
},
["[DNT] Wave Event Reset Controller Ping"] = {
366984,
},
["Teletrasporto: Zereth Mortis"] = {
366985,
366986,
366987,
366988,
366989,
366990,
366991,
},
["Is in Inner Chamber [DNT]"] = {
366993,
},
["[DNT] Pet Safety Trigger"] = {
366998,
367012,
367023,
},
["Credito - Espulsione"] = {
367005,
},
["GdR Ascoltato tra Darion e Bolvar"] = {
367008,
},
["Fumetto di Chat GdR su Bolvar"] = {
367011,
370859,
},
["Matrice di Traslocazione degli Alienatori"] = {
367013,
},
["[DNT] Clones Up"] = {
367018,
},
["[DNT] Cancel Clones Up"] = {
367019,
},
["Cassa Esplosiva di Xy'rath"] = {
367021,
},
["[DNT] Pet Exclusion Aura"] = {
367022,
},
["Maw Firing at Automa Cosmetic"] = {
367024,
367025,
},
["Cassa Aperta di Xy'rath"] = {
367026,
},
["Teleporter Tile Visual [DNT]"] = {
367028,
367033,
367034,
367035,
},
["Corona di Fiori Carina"] = {
367029,
},
["Completo di Scorta di Xy'rath"] = {
367036,
453927,
},
["Teletrasporto Laser della Fauce"] = {
367038,
367039,
367040,
367044,
367045,
367046,
},
["Teletrasporto Laser degli Automa"] = {
367041,
367042,
367043,
367047,
367048,
367049,
},
["Delizia di Velluto Rosso"] = {
367052,
367057,
},
["Enlightened Pondering"] = {
367056,
},
["Passaggio della Barriera Arcana"] = {
367072,
},
["[DNT] Around Genesis Fields"] = {
367074,
},
["Rallentamento Primevo"] = {
367076,
367077,
},
["Barriera di Fase"] = {
367078,
},
["Tremori Sismici"] = {
367079,
367080,
367082,
367949,
368744,
368907,
368985,
368987,
369247,
369248,
},
["Change Grip Aura Stacks (Current Target) [DNT]"] = {
367101,
},
["Change Grip Aura Stacks (Self) [DNT]"] = {
367102,
388158,
389428,
},
["[DNT] Senses Sync Area Limit"] = {
367103,
},
["[DNT]  Ping Firim Clone"] = {
367107,
},
["Fame Incalzante"] = {
367110,
},
["[DNT] Ping Firim RTC Done"] = {
367112,
},
["[DNT] Ping Poco RTC Done"] = {
367113,
},
["[DNT] Destroy All Eggs!"] = {
367116,
},
["[DNT] Carrying Eggs"] = {
367118,
},
["Runa Vantus - Skolex, l'Insaziabile Famelico"] = {
367120,
367121,
},
["Runa Vantus - Dausegne, l'Oracolo Caduto"] = {
367125,
367126,
},
["Runa Vantus - Pantheon Prototipo"] = {
367127,
367128,
},
["Runa Vantus - Lihuvim, Architetto del Principio"] = {
367129,
367130,
},
["Runa Vantus - Halondrus il Rivendicatore"] = {
367131,
367132,
},
["Runa Vantus - Anduin Wrynn"] = {
367133,
367134,
},
["Runa Vantus - Signori del Terrore"] = {
367135,
367136,
},
["[DNT] Pollinate"] = {
367137,
},
["[DNT] Scale Up"] = {
367138,
},
["Runa Vantus - Rygelon"] = {
367139,
367140,
},
["Hazard Blocker Check [DNT]"] = {
367141,
387557,
388157,
389427,
391540,
397497,
},
["Runa Vantus - Il Carceriere, Zovaal"] = {
367142,
367143,
},
["[DNT] Pollinate Complete!"] = {
367145,
},
["Rovine Cadenti Casuali"] = {
367146,
},
["[DNT] Summon Treasure"] = {
367149,
367396,
367452,
1284711,
},
["Creazione Terra Risvegliata"] = {
367152,
},
["[DNT] Full Scale"] = {
367153,
},
["Guida del Vento: Sauro del Tuono"] = {
367154,
},
["Percezione!"] = {
367155,
},
["Pieno di Risorse!"] = {
367158,
},
["[DNT] Pollen Visual"] = {
367160,
},
["Creazione Fuoco Risvegliato"] = {
367161,
},
["Utilizzo Dispositivo"] = {
367162,
},
["Creazione Ordine Risvegliato"] = {
367163,
},
["NPC Ancient Translocator Teleport Cosmetic"] = {
367164,
},
["Creazione Aria Risvegliata"] = {
367165,
},
["Creazione Gelo Risvegliato"] = {
367166,
},
["Creazione Decadimento Risvegliato"] = {
367167,
},
["RTC: Draghi!"] = {
367168,
375007,
},
["Servitore Nascente Sconfitto"] = {
367169,
},
["Scena GdR Conversazione 0025"] = {
367174,
369309,
369310,
},
["Construction Site Duration [DNT]"] = {
367182,
},
["Scena GdR Conversazione 0031"] = {
367183,
},
["Scena GdR Conversazione 0032"] = {
367184,
369057,
},
["Riproduzione Scena 031 o 032"] = {
367185,
},
["[DNT] Passed Through"] = {
367188,
},
["Robot da Officina Utile"] = {
367189,
},
["JZB Test Mount"] = {
367190,
},
["Sciabola Distintiva di Xy'rath"] = {
367191,
},
["Barricata dei Progenitori"] = {
367193,
367194,
},
["Attivatore Area della Botola"] = {
367195,
},
["Visual: Taunt [DNT]"] = {
367196,
},
["Aura della Botola"] = {
367197,
},
["Reliquia dei Progenitori Instabile"] = {
367199,
},
["Cerchia Musicale dei Jiro"] = {
367202,
367203,
367204,
367205,
367207,
367208,
367209,
367210,
},
["Assalti Corruttori"] = {
367211,
367212,
},
["Segnalazione Mi"] = {
367213,
367219,
},
["Segnalazione Fa"] = {
367216,
},
["Segnalazione So"] = {
367218,
},
["Effimero Instabile"] = {
367220,
367221,
},
["Possesso della Luce"] = {
367223,
},
["Fioritura Spirituale"] = {
367226,
367230,
367231,
382731,
409894,
1244312,
},
["Tormento Riverberante"] = {
367227,
367228,
},
["Purificazione Radiosità"] = {
367229,
},
["Segnalazione Beneficio di Guardia"] = {
367232,
},
["Add Aura Stacks - Progenitor Power + 90 (DNT)"] = {
367233,
},
["Channel: Look Through Right Eye [DNT]"] = {
367234,
},
["Aura: Dirt Climber's Gear [DNT]"] = {
367235,
371800,
},
["Zaino Portapozioni"] = {
367237,
},
["Summon [DNT]"] = {
367239,
367525,
401028,
425158,
463221,
1214061,
1234854,
1269359,
1279085,
},
["Impostazione Disposizione Pavimento P3"] = {
367240,
},
["Primo Sigillo"] = {
367241,
},
["Elegia degli Eterni"] = {
367246,
369438,
369439,
369544,
},
["Protezione Rotta"] = {
367247,
},
["Ping Creatures [DNT]"] = {
367249,
},
["Riflettore Verde"] = {
367250,
},
["Prova Riduttiva"] = {
367252,
},
["Prova Torreggiante"] = {
367253,
},
["Reliquia dei Progenitori Massiccia"] = {
367274,
},
["Effimero Paralizzante"] = {
367275,
367276,
},
["Reliquia dei Progenitori Corrotta"] = {
367277,
},
["Effimero Debilitante"] = {
367278,
367279,
},
["Attivatore Salute Fase 2"] = {
367280,
367282,
},
["Attivatore Salute Fase 3"] = {
367281,
367287,
},
["Rimozione Totale Sangue di Azeroth"] = {
367284,
},
["[DNT] Place Eggs Visual"] = {
367291,
},
["Offerte ai Primi"] = {
367293,
},
["Sheep Soul"] = {
367295,
},
["Bat Soul"] = {
367296,
},
["Implosione Cosmica"] = {
367298,
},
["Contributo: Cassa di Forniture da Caccia"] = {
367300,
},
["Rifornimenti della Caccia delle Pianure"] = {
367301,
},
["Quest Complete: Climb (Dirt) (JDA)"] = {
367302,
},
["Overload Cache"] = {
367305,
367334,
367335,
},
["Riproduzione Filmato: [ARF] Finale Incursione di Anduin"] = {
367306,
},
["Ingegno dell'Architetto"] = {
367307,
368203,
368937,
368976,
},
["Riproduzione Finale Incursione del Carceriere"] = {
367308,
},
["Riproduzione RTC/Filmato: [JPS] Introduzione Incursione del Carceriere"] = {
367309,
},
["Bombardamento Scintillante"] = {
367310,
367312,
367313,
367314,
},
["[DNT] Abandon - Questgiver Returns"] = {
367311,
},
["Prototipo di Gasteropode"] = {
367315,
},
["Gironzolo Selvaggio"] = {
367317,
367338,
},
["Pungiglione Sovraccaricato"] = {
367318,
},
["Anelli (Cosmetico)"] = {
367324,
},
["Acume Prismatico"] = {
367325,
},
["Critico Impressionante"] = {
367327,
},
["Salto in Avanti"] = {
367328,
},
["Profusione Effimera"] = {
367330,
},
["Cerchia Cantante"] = {
367331,
},
["Apprendimento Positivo"] = {
367332,
367425,
},
["Protoforgia Tascabile"] = {
367333,
368710,
368723,
368726,
},
["Covata del Banchetto Interminabile"] = {
367336,
},
["Subroutine Adattive"] = {
367342,
367343,
},
["Balzo Possente"] = {
367346,
418315,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 3"] = {
367348,
},
["Set: Ornamenti di Mezzanotte del Viandante"] = {
367350,
},
["Globo dell'Impresa"] = {
367359,
},
["Kill Credit: Archives Rescued"] = {
367360,
},
["Climb: Progression Aura [DNT]"] = {
367362,
},
["Reforging"] = {
367365,
367366,
367367,
},
["[DNT] Nest Hit Ground Validate"] = {
367368,
},
["[DNT] Summon Bees"] = {
367373,
},
["Pocopoc"] = {
367376,
},
["Ride Orb (DNT)"] = {
367378,
},
["Gironzoli Selvaggi"] = {
367385,
},
["Cosmetico - Sonno Zzz"] = {
367386,
},
["Glifo - Lupino Spettrale"] = {
367387,
367389,
},
["Lupino Spettrale"] = {
367388,
},
["Glifo - Volpino Spettrale"] = {
367391,
367393,
},
["Volpino Spettrale"] = {
367392,
},
["Grafica Impresa Runa della Dannazione"] = {
367401,
},
["Is On Summit [DNT]"] = {
367402,
},
["Apprendimento Negativo"] = {
367403,
367423,
},
["Collezione di Imprese"] = {
367404,
},
["Potenziamento Eterno"] = {
367405,
},
["Bruciore di Sodio"] = {
367406,
},
["Armatura Compromessa"] = {
367413,
368171,
368174,
368219,
},
["Sentiero del Mercante Navigato"] = {
367416,
},
["[DNT] Boss Emote - Controller Siphoning Power"] = {
367417,
},
["Channel: Push Water Current [DNT]"] = {
367419,
377530,
},
["Segnalazione Cloni"] = {
367420,
369420,
369425,
369426,
369428,
369429,
},
["Condotti Gratuiti"] = {
367421,
},
["Rituale del Dominio"] = {
367432,
367437,
},
["[DNT] Kicked the Hornet's Nest"] = {
367434,
},
["[DNT] Set to Has Kicked Record"] = {
367435,
},
["[DNT] Cancel Kicked the Hornet's Nest"] = {
367436,
},
["Conversazione - Incubus di Suramar"] = {
367439,
},
["[DNT] Complete Tracking Quest"] = {
367441,
376589,
376590,
376591,
376594,
376649,
376651,
376652,
376653,
376654,
384555,
384716,
392156,
392588,
396185,
398639,
398644,
398648,
398662,
398670,
398674,
399758,
400048,
408118,
408135,
408329,
420057,
426353,
443002,
1225776,
},
["[DNT] Summon Nest"] = {
367442,
},
["Conversazione - Incubus di Azsuna"] = {
367443,
},
["Conversazione - Incubus di Alto Monte"] = {
367444,
},
["Conversazione - Incubus di Stromheim"] = {
367445,
},
["Conversazione - Incubus di Val'sharah"] = {
367448,
},
["Minimizzazione"] = {
367453,
367497,
},
["Uovo di Vespa"] = {
367454,
},
["Maestria Impressionante"] = {
367455,
},
["Pocopoc Minimizzato"] = {
367456,
},
["Versatilità Impressionante"] = {
367457,
},
["Celerità Impressionante"] = {
367458,
},
["Uovo Schiacciato"] = {
367459,
},
["Vespa in Schiusa"] = {
367460,
},
["Rimozione Minimizzazione"] = {
367461,
},
["[DNT] Nest Summon Gone Tracker"] = {
367462,
},
["[DNT] Summon Devourers"] = {
367463,
},
["Testa"] = {
367466,
419700,
419711,
419735,
419756,
420019,
420041,
420043,
420045,
},
["Croce"] = {
367467,
},
["Attivazione Nodo Trasporto Anduin"] = {
367468,
},
["Strumento di Diffusione del Protettore"] = {
367470,
367471,
367472,
},
["Barra dell'Energia di Pocopoc"] = {
367474,
367475,
},
["Re"] = {
367477,
},
["[DNT] Do"] = {
367478,
},
["[DNT] Re"] = {
367479,
},
["[DNT] Mi"] = {
367480,
},
["[DNT] Fa"] = {
367482,
},
["[DNT] Sparkle  Rune"] = {
367483,
},
["Dilaniamento d'Artiglio Malvagio"] = {
367484,
367485,
384150,
},
["Ondata di Polvere"] = {
367486,
},
["La"] = {
367487,
},
["Mi"] = {
367490,
},
["Si"] = {
367491,
},
["Do"] = {
367492,
},
["Fa"] = {
367493,
},
["Parafulmine degli Shikaar"] = {
367498,
},
["Richiamo Sillabico"] = {
367499,
},
["Risatina Orribile"] = {
367500,
400386,
1214680,
},
["[DNT] Locks Visual"] = {
367501,
},
["Detonazione Stabilizzata"] = {
367502,
367522,
},
["Scarica d'Ultraluce"] = {
367508,
},
["Scorte Limitate"] = {
367513,
},
["Ispezione Beni"] = {
367514,
},
["Rimozione Mucchio di Pozioni"] = {
367515,
},
["Ping Creatures 2 [DNT]"] = {
367520,
},
["Dardo d'Osso"] = {
367521,
382621,
472072,
},
["Potenza Insostenibile"] = {
367523,
},
["Apparizione Alienatore"] = {
367524,
368400,
471194,
},
["Missile Decimatore"] = {
367527,
},
["Scudo della Vita Dirottata"] = {
367530,
368383,
368903,
},
["Portale del Divoratore Maggiore"] = {
367531,
},
["Aspirazione del Varco Maggiore"] = {
367532,
},
["Emersione di Skolex"] = {
367533,
},
["Aspirazione del Varco"] = {
367534,
},
["Verme Cosmetico"] = {
367535,
},
["Distruzione Giurafauce"] = {
367537,
367538,
367654,
},
["Detonazione di Riformazione"] = {
367549,
},
["[DNT] Cancel all Rune Auras"] = {
367550,
},
["[DNT] Complete Puzzle Tracking Quest"] = {
367552,
},
["Epurazione Oscura"] = {
367554,
367569,
},
["Temperatura Nucleo Ottimale"] = {
367555,
},
["Dragonhawk Soul"] = {
367558,
},
["Elekk Soul"] = {
367559,
},
["Tallstrider Soul"] = {
367560,
},
["Pig Soul"] = {
367562,
},
["[DNT] Screechflight Beam Channeling"] = {
367564,
},
["Creazione Ira Risvegliata"] = {
367567,
},
["Trasformazione Protopologica"] = {
367568,
},
["Baluardo della Genesi"] = {
367573,
},
["Set: Campane di Arlecchino di Lunacupa"] = {
367579,
},
["Combattente Rileva Personaggio"] = {
367580,
367581,
},
["Set: Fili Viola del Vagabondo"] = {
367582,
},
["Set: Ornamenti Viola del Viandante"] = {
367583,
},
["Decadimento Ambientale"] = {
367584,
},
["Spada Lunga Fusa Primordiale"] = {
367585,
},
["Mazza Fusa Primordiale"] = {
367586,
},
["Spada Malefica d'Ossidiana Ardente"] = {
367587,
},
["Alabarda d'Ossidiana Ardente"] = {
367588,
},
["Sfondafaccia d'Ossidiana Ardente"] = {
367589,
},
["Spadone d'Ossidiana Ardente"] = {
367590,
},
["Frantumatore d'Ossidiana Ardente"] = {
367591,
},
["Invocatore d'Ossidiana Ardente"] = {
367592,
},
["Fendicarne d'Ossidiana Ardente"] = {
367593,
},
["Ascia Runica d'Ossidiana Ardente"] = {
367594,
},
["Paranocche di Draconium"] = {
367595,
},
["Dirk di Draconium"] = {
367596,
},
["Stiletto di Draconium"] = {
367597,
},
["Granmazza di Draconium"] = {
367598,
},
["Spada di Draconium"] = {
367599,
},
["Ascia di Draconium"] = {
367600,
},
["Avambracci Fusi Primordiali"] = {
367601,
},
["Grancintura Fusa Primordiale"] = {
367602,
},
["Paraspalle Fusi Primordiali"] = {
367603,
},
["Gambali Corazzati Fusi Primordiali"] = {
367604,
},
["Elmo Fuso Primordiale"] = {
367605,
},
["Guanti Lunghi Fusi Primordiali"] = {
367606,
},
["Calzari Fusi Primordiali"] = {
367607,
},
["Pettorale Corazzato Fuso Primordiale"] = {
367608,
},
["Bracciali a Piastre dell'Esploratore"] = {
367609,
},
["Stivali a Piastre dell'Esploratore"] = {
367610,
},
["Fibbia Esperta dell'Esploratore"] = {
367611,
},
["Polsiere Foderate della Compagnia degli Alleati"] = {
367614,
395959,
395965,
396174,
},
["Cotta della Generosità degli Alleati"] = {
367615,
},
["Stivali da Guerra Impetuosi dell'Impunità"] = {
367616,
371841,
},
["Elmo Impetuoso della Vendetta"] = {
367617,
},
["Cintura di Fuocogelo Instabile"] = {
367618,
},
["Gambali Foderati di Fuocogelo della Preparazione"] = {
367619,
},
["Manta delle Onde dei Coralli"] = {
367620,
},
["Stella Malvagia Potenziata"] = {
367621,
367631,
367632,
367634,
369353,
},
["Scudo Difensore Fuso Primordiale"] = {
367622,
},
["Scudo del Focolare"] = {
367623,
372031,
372032,
},
["Aura Speculare"] = {
367626,
},
["Set: Munizioni del Bracconiere"] = {
367627,
},
["Set: Catene dei Valarjar Onorevoli"] = {
367633,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
},
["Set: Ornamenti Azzurri del Viandante"] = {
367637,
},
["Set: Fili Azzurri del Vagabondo"] = {
367638,
},
["Trigger P1 A Broadcast [DNT]"] = {
367641,
},
["Dominazione Manifestazione"] = {
367642,
},
["Trigger P1 B Broadcast [DNT]"] = {
367644,
},
["Trigger P2 A Broadcast [DNT]"] = {
367645,
},
["Trigger P2 B Broadcast [DNT]"] = {
367646,
},
["Trigger P3 A Broadcast [DNT]"] = {
367647,
},
["Trigger P3 B Broadcast [DNT]"] = {
367648,
},
["Trigger P3 C Broadcast [DNT]"] = {
367649,
},
["Trigger P3 D Broadcast [DNT]"] = {
367650,
},
["Tenacia del Sopravvissuto"] = {
367651,
},
["Boccone di Veleno"] = {
367652,
368155,
},
["[DNT] Pylon Activation Credit"] = {
367653,
},
["Attrazione della Luce"] = {
367658,
},
["Visual: Disappear [DNT]"] = {
367667,
},
["Visual: Time Ending [DNT]"] = {
367668,
},
["Schema Manifesto"] = {
367669,
},
["Lupino Vincolato al Cuore"] = {
367673,
367704,
},
["Grandragone Mangiafatuo"] = {
367676,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["Adeguamento"] = {
367678,
},
["Evocazione: Blasfemia"] = {
367679,
387160,
},
["Testata di Vombatide"] = {
367682,
367687,
367689,
},
["Controllo Salute di Azeroth"] = {
367683,
},
["Attivatore Salute di Azeroth"] = {
367685,
},
["[DNT] Afterlife Core Spawn"] = {
367690,
367691,
},
["Ichabod"] = {
367696,
},
["Impostazione Mappa Chiave del Potere: Tazavesh: Azzardo di So'leah"] = {
367697,
},
["Impostazione Mappa Chiave del Potere: Tazavesh: Strade delle Meraviglie"] = {
367698,
},
["Piccolo Ursoc"] = {
367702,
},
["Reintegrazione dello Schema: Lupino Vincolato al Cuore"] = {
367703,
},
["Lega di Fuocogelo"] = {
367712,
},
["Lega d'Ossidiana Ardente"] = {
367713,
},
["Lega Impetuosa"] = {
367714,
},
["Key"] = {
367715,
},
["Squarcio di Lupino"] = {
367722,
367726,
},
["Applicazione Bardatura di Roccianera"] = {
367725,
367727,
},
["Seguaci di Alamorte: Reazione Forzata"] = {
367730,
},
["[DNT] Teleport Out of Vessel Chamber"] = {
367731,
},
["Egbob"] = {
367732,
},
["Saggezza di Falconide"] = {
367733,
367734,
},
["Hum A [DNT]"] = {
367736,
},
["Hum B [DNT]"] = {
367737,
},
["Hum C [DNT]"] = {
367738,
},
["Marmosetta Guida"] = {
367743,
},
["Open Window: Explorers - Cataloger's Camp [DNT]"] = {
367744,
},
["Camera: UI Widget + Progression [DNT]"] = {
367745,
448447,
},
["Buzzone"] = {
367748,
},
["Pellicola"] = {
367749,
},
["Blocker Aura: Ability 1 (Camera) [DNT]"] = {
367750,
},
["Blocker Aura: Ability 2 (Camera) [DNT]"] = {
367751,
},
["Blocker Aura: Ability 3 (Camera) [DNT]"] = {
367752,
},
["Blocker Aura: Ability 4 (Camera) [DNT]"] = {
367753,
},
["Blocker Aura: Ability 5 (Camera) [DNT]"] = {
367754,
},
["Blocker Aura: Ability 6 (Camera) [DNT]"] = {
367755,
},
["[DNT] Invis"] = {
367757,
},
["[DNT] See Ball"] = {
367758,
},
["Folata Cosmica"] = {
367760,
367761,
367762,
},
["[DNT] Create Item"] = {
367766,
418601,
418764,
418765,
418766,
422645,
422650,
422657,
422658,
422660,
422661,
422662,
422664,
451915,
1221554,
1259400,
1284749,
},
["[DNT] Destroy Item"] = {
367767,
397517,
413098,
432328,
433267,
462975,
},
["Garrlok"] = {
367768,
},
["Esilio dell'Anima"] = {
367771,
},
["Mirror Image Spawn (Ignore Phase Shift, Ghost Cosmetics)"] = {
367772,
},
["Raggio d'Acqua 2"] = {
367773,
},
["Rimozione Anima Perduta"] = {
367774,
},
["Anima Esiliata"] = {
367775,
},
["Sfondazoccoli"] = {
367778,
},
["Formazioni Cosmiche"] = {
367779,
367780,
367781,
},
["Hidden Cooldown for Glimmer of Satisfaction [DNT]"] = {
367782,
},
["Award Glimmer of Satisfaction [DNT]"] = {
367783,
},
["Ricarica Pellicola"] = {
367786,
},
["Brandistocco"] = {
367787,
},
["Shoo Pest [NYI]"] = {
367789,
},
["[DNT] Armored Dog Dissolve In"] = {
367790,
},
["Potenziamento Dispositivo Immagitronico"] = {
367791,
},
["Fondina per Pellicola dalla Ricarica Rapida"] = {
367793,
},
["Roccia Fortunata"] = {
367794,
},
["Guardiano della Cacciatrice"] = {
367800,
},
["Scheggia di Fenditura Pulsante"] = {
367802,
368747,
368775,
},
["Scrigno di Tesori Acquisiti"] = {
367804,
367805,
},
["[DNT] Summon: Aethas"] = {
367806,
367845,
367856,
},
["Impatto dello Spaccaterra"] = {
367808,
368634,
369068,
369069,
369070,
},
["[DNT] Ping Summons - SE"] = {
367809,
367810,
367812,
},
["[DNT] Maintain Summons: Aethas - SE"] = {
367811,
},
["Under Construction - Preview Visual (JDA)"] = {
367814,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
368876,
368882,
407722,
414736,
414737,
414738,
},
["Conversazione Iniziata Evento Scena GdR 009"] = {
367817,
},
["[DNT] Ping Ward - SE"] = {
367818,
},
["Esistenza Blasfema"] = {
367819,
387162,
},
["Interazione Generica Oro Alfa"] = {
367820,
},
["[DNT] Activating Ward"] = {
367821,
},
["[DNT] Summon: Rommath"] = {
367822,
367846,
367857,
},
["[DNT] Maintain Summons: Rommath - SE"] = {
367823,
},
["Conversazione Terminata Evento Scena GdR 009"] = {
367825,
},
["Tartaruga da Battaglia Verde Selvaggia"] = {
367826,
},
["Stanza Concilio Ripulita dai Mostri"] = {
367827,
367828,
},
["Corruzione Deliberata"] = {
367831,
},
["Waterfall Splash [DNT]"] = {
367833,
385692,
385821,
385826,
386155,
391697,
391702,
391703,
391704,
391706,
},
["Elder Ara Leaves ZM [DNT]"] = {
367834,
},
["Nucleo d'Intensità del Rivendicatore"] = {
367835,
367836,
368894,
368932,
},
["Halondrus"] = {
367837,
},
["Visual: Reading [DNT]"] = {
367839,
407662,
1221514,
1251894,
},
["[DNT] Ping Summons - SW"] = {
367842,
367843,
367844,
},
["[DNT] Maintain Summons: Rommath - SW"] = {
367847,
},
["[DNT] Maintain Summons: Aethas - SW"] = {
367848,
},
["[DNT] Ping Ward - SW"] = {
367850,
},
["Teleport to Docks [DNT]"] = {
367852,
385028,
385648,
386084,
386502,
387207,
387418,
407760,
420681,
420904,
447158,
448420,
449657,
449658,
465551,
465552,
},
["[DNT] Ping Summons - N"] = {
367853,
367854,
367855,
},
["[DNT] Maintain Summons: Rommath - N"] = {
367858,
},
["[DNT] Maintain Summons: Aethas - N"] = {
367859,
},
["Elementale Stabilizzato"] = {
367861,
},
["[DNT] Ping Ward - N"] = {
367862,
},
["[DNT] Cancel Aethas Summons"] = {
367863,
367866,
367868,
},
["[DNT] Cancel Rommath Summons"] = {
367864,
367867,
367869,
},
["[DNT] On Abandon"] = {
367865,
368264,
373028,
374652,
396912,
1241510,
1241890,
1242099,
1244612,
1279018,
1279059,
1279737,
1281330,
1281380,
1287160,
1287335,
},
["Kodo da Assedio Corazzato"] = {
367875,
},
["[DNT] TEST LAUNCHER"] = {
367876,
},
["Reagente Facoltativo di Zereth Mortis"] = {
367878,
},
["Gabbia Intricata del Pensiero"] = {
367885,
368785,
},
["Lontano dagli Oc-Xy"] = {
367891,
},
["Fonte di Potere Effimero"] = {
367894,
},
["Ricettacolo delle Possibilità Profonde"] = {
367898,
},
["[DNT] Side 10 - Pt 1 - Ping Wave Controller"] = {
367899,
},
["Infusione Celestiale"] = {
367907,
1241059,
},
["Restabilized Area (DNT)"] = {
367908,
},
["Rabbia Risonante"] = {
367910,
367937,
},
["Tessuto Risonante"] = {
367911,
367938,
},
["Carapace Risonante"] = {
367912,
367939,
},
["Muco Risonante"] = {
367913,
367940,
},
["Ricrescita Risonante"] = {
367914,
367941,
},
["Evocazione: Decadimento"] = {
367919,
367920,
367923,
},
["Eclissi Tetra"] = {
367924,
368645,
369287,
369294,
369318,
},
["Cicatrici del Conflitto Fraterno"] = {
367929,
367930,
},
["Speranza del Leone"] = {
367950,
368689,
},
["Disperazione del Residuo"] = {
367951,
368690,
},
["Singolarità Suprema"] = {
367952,
368845,
368863,
368865,
},
["Giudizio Distorto"] = {
367953,
369046,
369067,
369071,
369097,
369163,
369165,
369183,
369238,
},
["[DNT] Frisson Fight"] = {
367956,
},
["Conservazione"] = {
367959,
412889,
},
["[DNT] Trigger Berserk"] = {
367964,
},
["Set: Tenuta dei Valarjar Onorevoli"] = {
367967,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["Sabbie Prodigiose"] = {
367971,
367972,
367973,
367977,
367978,
},
["Annullamento Sicurezza"] = {
367982,
367983,
367984,
},
["[DNT] On Complete Cover"] = {
367997,
368181,
},
["[DNT] Place Unpowered Keystone Sound"] = {
368008,
},
["Completamento Missione Introduttiva Carceriere"] = {
368009,
},
["Completamento Missione Finale Carceriere"] = {
368010,
},
["Completamento Missione Finale Anduin"] = {
368011,
},
["Pozza di Marciume Rigonfia"] = {
368014,
368015,
},
["Atterramento della Mina Punitrice"] = {
368017,
},
["Summon Vombata"] = {
368018,
368073,
},
["Risonanza Cinetica"] = {
368024,
368062,
},
["Risonanza Separante"] = {
368025,
368061,
368441,
},
["Pocopoc Ride Vehicle"] = {
368026,
},
["Despawn Summoned Vehicle"] = {
368028,
},
["Bufonide Rimbalzante"] = {
368029,
368030,
},
["Cera di Provis"] = {
368038,
},
["Reliquia Vy"] = {
368040,
},
["[DNT] Ping Console"] = {
368041,
},
["Sacche di Uova"] = {
368042,
368043,
368044,
},
["Pustole Infette"] = {
368045,
},
["Ragnatela Cosmica"] = {
368047,
368052,
},
["Reliquia Wo"] = {
368049,
},
["Integrazione degli Automa"] = {
368050,
},
["Reliquia Urh"] = {
368053,
},
["[DNT] Console A"] = {
368055,
},
["[DNT] Console B"] = {
368056,
},
["[DNT] Console C"] = {
368057,
},
["[DNT] Console D"] = {
368058,
},
["[DNT] Console E"] = {
368059,
},
["Costruzione Automa"] = {
368064,
368160,
},
["Costruzione Automa Vy"] = {
368065,
},
["Costruzione Automa Urh"] = {
368066,
},
["Costruzione Automa Wo"] = {
368067,
},
["Contenitore per Campioni di Firim"] = {
368068,
},
["Conservazione o Devastazione"] = {
368072,
},
["Campo di Spostamento"] = {
368078,
},
["Campo di Accelerazione"] = {
368079,
},
["Quasar Oscuro"] = {
368080,
368082,
368084,
368393,
368461,
368462,
368467,
368468,
368469,
368470,
368471,
368472,
368473,
368474,
368475,
1279420,
1279436,
1281484,
1282469,
1282470,
1285559,
1285560,
1285561,
},
["Ruggito Affaticante"] = {
368085,
},
["Contenitore di Esemplari di Firim"] = {
368086,
368088,
368107,
368108,
368109,
368110,
368111,
368112,
368113,
368114,
368116,
368118,
368121,
},
["Play RTC: Traitors! [DNT]"] = {
368102,
},
["Campo d'Accelerazione"] = {
368103,
368104,
},
["Rattofauce Sputapiaga Colossale"] = {
368105,
},
["Evocazione: Reliquia Vy (A)"] = {
368106,
369306,
},
["Evocazione: Reliquia Wo (B)"] = {
368115,
369307,
},
["Evocazione: Reliquia Urh (C)"] = {
368117,
369308,
},
["Play RTC: Firing Squad [DNT]"] = {
368119,
},
["Kill Credit / Teleport for Firing Squad [DNT]"] = {
368120,
},
["[DNT] Orb Visual"] = {
368122,
386913,
389589,
1233624,
},
["Quest Complete: Camera (JDA)"] = {
368123,
},
["Pterrordattilo Dorato Corazzato"] = {
368126,
},
["Rattofauce Spettrale Colossale"] = {
368128,
},
["Kill Credit / Teleport for Exploding Through [DNT]"] = {
368131,
},
["[DNT] Ping Wave Controller - W1 Start Ping"] = {
368132,
},
["Play RTC: Exploding Through [DNT]"] = {
368133,
},
["Mantenimento Evocazione: Vichinghi Sperduti: Evocazione: Vichinghi"] = {
368135,
},
["[DNT] Ping Wave Controller - Side 10 - Wave Reset Ping"] = {
368137,
},
["[DNT] Side 10 - Pt 2 - Ping Wave Controller"] = {
368138,
},
["Aura per Arco"] = {
368139,
},
["[DNT] Ping Wave Controller - W2 Start Ping"] = {
368140,
},
["[DNT] Beetle Enhancement"] = {
368141,
},
["[DNT] Side 10 - Pt 3 - Ping Wave Controller"] = {
368142,
},
["[DNT] Ping Wave Controller - W3 Start Ping"] = {
368143,
},
["[DNT] Ongoing Wave Aura"] = {
368144,
},
["Play RTC: Schnottz So Fast [DNT]"] = {
368148,
},
["Play RTC: Tailgunner! [DNT]"] = {
368150,
},
["[DNT] Ping Wave Controller - W3 Complete Ping"] = {
368151,
},
["[DNT] Reset Teleport"] = {
368152,
},
["Tailgunner! Plane Section [DNT]"] = {
368154,
},
["Sovrintendente di Zereth"] = {
368158,
},
["Campo d'Occultamento Wo"] = {
368162,
368244,
370448,
},
["Veleno Appiccicoso"] = {
368163,
368191,
},
["[DNT] Finish Line"] = {
368164,
},
["[DNT] Summon Chest Cover"] = {
368165,
406424,
},
["Drone di Difesa"] = {
368170,
},
["Esame della Pozione"] = {
368173,
},
["Spazzata Difensiva"] = {
368175,
368177,
},
["[DNT] Racing Bell"] = {
368179,
},
["Annullamento Frammenti"] = {
368180,
},
["Protocollo di Fortificazione Vy"] = {
368183,
},
["Schema di Rigenerazione Wo"] = {
368184,
},
["[DNT] Conditioned Vis"] = {
368185,
},
["Play RTC: Fall of Neferset City [DNT]"] = {
368189,
},
["Teleport for Fall of Neferset City [DNT]"] = {
368190,
},
["Play RTC: Harrison Jones and the Temple of Uldum [DNT]"] = {
368201,
},
["Teleport for Harrison Jones and the Temple of Uldum [DNT]"] = {
368202,
},
["Armatura Mancante"] = {
368204,
},
["Rompimento Uova!"] = {
368214,
},
["[DNT] Goodbye"] = {
368217,
},
["Uccisione Divoramondi Distorti"] = {
368222,
368227,
},
["Set: Vincoli di Corteccia dell'Incubo dell'Arcidruido"] = {
368236,
1218925,
},
["Evocazione: Reliquie"] = {
368237,
368628,
369305,
},
["Codice Urh Decodificato"] = {
368239,
},
["Codice Vy Decodificato"] = {
368240,
368495,
368496,
368499,
},
["Codice Wo Decodificato"] = {
368241,
},
["Locked"] = {
368242,
},
["Brama di Sangue Risonante"] = {
368245,
},
["Macerie Infrante"] = {
368246,
368247,
369803,
},
["Set: Vessillo della Caldera Dormiente"] = {
368248,
},
["Set: Ossa del Cacciatore del Sangue"] = {
368249,
},
["Set: Stracci del Bucaniere Spaccone"] = {
368250,
},
["[DNT] Ceremony"] = {
368252,
368266,
375610,
},
["Lancio Scavatori Magici"] = {
368253,
},
["[DNT] Cancel Ceremony"] = {
368254,
},
["Nucleo di Sovraccarico"] = {
368255,
},
["Scavo Magico"] = {
368256,
382012,
},
["Sovraccarico dell'Eternità"] = {
368257,
368529,
368530,
369266,
},
["Aggiunta Corona"] = {
368258,
},
["Ping Creatura"] = {
368260,
},
["Custode delle Reliquie"] = {
368268,
369304,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["Set: Ornamenti Cremisi del Viandante"] = {
368270,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["Set: Fili Cremisi del Vagabondo"] = {
368272,
},
["Evocazione e Mantenimento Monarca Gnoll, Non in Sella"] = {
368274,
},
["Cure Combinate"] = {
368275,
},
["Carico di Frutta Misteriosa"] = {
368278,
368281,
368284,
368290,
368291,
368300,
368302,
},
["Evocazione: Monarca Gnoll, Non in Sella"] = {
368279,
},
["Barriera della Dissacrazione"] = {
368282,
},
["Congedo: Monarca Gnoll"] = {
368285,
},
["Trappola Tossica"] = {
368286,
368287,
368296,
368297,
368299,
},
["Conversazione del Comandante delle Scaglie Viridia"] = {
368293,
},
["Sentinella Caricata"] = {
368295,
},
["Set: Tenuta da Battaglia dei Valarjar Onorevoli"] = {
368301,
},
["Evocazione: Monarca Gnoll, in Sella"] = {
368303,
},
["Evocazione e Mantenimento Monarca Gnoll, in Sella"] = {
368304,
},
["Set: Ornamenti Nevosi del Viandante"] = {
368305,
},
["Set: Fili Nevosi del Vagabondo"] = {
368306,
},
["Set: Stracci del Bucaniere Ardito"] = {
368307,
},
["Attivazione EsplUOVOsione"] = {
368309,
368311,
368795,
},
["[DNT] Cancel Q5 Convos"] = {
368310,
},
["Arsenale: Armamenti di Vilfuoco di Rubino"] = {
368312,
},
["[DNT] Mark Complete"] = {
368313,
430502,
},
["Alcettino"] = {
368314,
},
["Nucleo di Automa Infestato"] = {
368316,
},
["To'no è Vicino"] = {
368317,
},
["Evocazione: To'no"] = {
368318,
},
["Vine-Choked Protector Ping (DNT)"] = {
368319,
},
["Pozza a Bassa Acidità"] = {
368321,
},
["Note del Canto"] = {
368323,
},
["Aggiunta Modificatore Chiave del Potere: Codifica"] = {
368328,
},
["Evocazione e Mantenimento Poltiglia Cavalcabile"] = {
368330,
},
["Evocazione: Melma Cavalcabile"] = {
368331,
},
["Apparizione Cosmetici Impresa Anduin"] = {
368333,
},
["Ricordo Infestato"] = {
368335,
432892,
},
["[DNT] Wombat Enhancement"] = {
368336,
},
["[DNT] Snail Enhancement"] = {
368337,
},
["[DNT] Elemental Enhancement"] = {
368338,
},
["[DNT] Spider Enhancement"] = {
368339,
},
["Intrappolato nel Tessuto"] = {
368340,
},
["Avvelenato dal Tessuto"] = {
368341,
},
["Ricrescita Geomentale"] = {
368342,
},
["Frantumazione della Ricrescita Geomentale"] = {
368343,
},
["Ricerca di Minacce"] = {
368344,
368345,
},
["Glifi Omega"] = {
368346,
},
["Glifo Omega"] = {
368347,
368348,
368349,
368350,
368351,
368352,
368353,
368354,
368358,
},
["Detonazione Omega"] = {
368355,
368356,
368357,
368359,
368360,
368361,
368362,
},
["Impostazione Disposizione Pavimento Aperto"] = {
368367,
},
["[DNT] Inside Decloaker Area"] = {
368369,
},
["[DNT] Grunt Glitch"] = {
368372,
},
["Fame Avvolgente"] = {
368373,
368374,
},
["Terreno Divorato"] = {
368378,
},
["Infuso d'Elementale"] = {
368380,
398852,
400655,
400656,
},
["[DNT] Ability 00 - Periodic"] = {
368382,
373142,
375432,
375537,
377784,
378045,
378135,
378931,
},
["Annullamento Attivatore Salute Fase 2"] = {
368384,
},
["Annullamento Attivatore Salute Fase 3"] = {
368385,
},
["Insegnamenti degli Anziani"] = {
368389,
},
["Inizio Rituale della Fonte"] = {
368390,
},
["Fine Rituale della Fonte"] = {
368391,
},
["Impeto Irascibile"] = {
368396,
368416,
368477,
449201,
449202,
},
["Assalti Perforanti"] = {
368402,
},
["[DND] Spawn Visual State 00"] = {
368404,
373134,
374962,
375498,
},
["Ultimi Istanti"] = {
368410,
},
["Lancio Miele"] = {
368411,
},
["Momento di Difficoltà"] = {
368412,
368415,
368435,
},
["Lancio Stoffa"] = {
368417,
},
["[DNT] Proc On Combat"] = {
368419,
373136,
374981,
375534,
377775,
378044,
378133,
378930,
},
["Lancio Protocarne"] = {
368421,
},
["[DND] Area Trigger Visual"] = {
368426,
373132,
373890,
},
["[DNT] Turn Valve Sound"] = {
368427,
},
["Luce Epurante"] = {
368428,
419672,
419695,
},
["Ripristino Risorse"] = {
368436,
368438,
},
["Maree Cosmiche"] = {
368440,
368445,
368446,
368447,
368448,
368449,
},
["Infusione Rituale"] = {
368442,
},
["Gemello Dimensionale"] = {
368450,
},
["Baluardo del Guardiano"] = {
368457,
368458,
},
["Protocollo d'Esilio"] = {
368478,
},
["Q4 Start RP Conversation [DNT]"] = {
368479,
},
["[DNT] Proc On Death"] = {
368480,
373175,
374977,
375524,
377777,
378050,
378138,
378936,
},
["Canalizzazione (Cosmetica)"] = {
368481,
},
["[DNT] Proc On Death Effect"] = {
368482,
373176,
374983,
375527,
376416,
376423,
376424,
376425,
377792,
378052,
378140,
378942,
},
["Distruzione dell'Avanguardia di Jaina"] = {
368489,
368490,
},
["Caraffa di Potenziale Inutilizzato"] = {
368491,
},
["Rigenerazione Urh"] = {
368494,
},
["Deposito"] = {
368498,
},
["Arrampicata Albero"] = {
368500,
368501,
},
["Richiamo del Falconide"] = {
368502,
368504,
},
["Arracampicata Albero"] = {
368503,
},
["Congedo: Monarca Gnoll in Sella"] = {
368505,
},
["Folata Mortale"] = {
368506,
},
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["Rabbia Suprema"] = {
368511,
},
["Salto Missione Attivazione Nodo Trasporto Anduin"] = {
368531,
},
["Distruzione dell'Avanguardia di Thrall"] = {
368532,
368533,
},
["Distruzione dell'Avanguardia di Sylvanas"] = {
368534,
368535,
},
["Distruzione dell'Avanguardia di Uther"] = {
368536,
368537,
},
["Distruzione dell'Avanguardia di Bolvar"] = {
368538,
368539,
},
["Armatura Divina"] = {
368548,
368549,
368550,
},
["Stretta della Banshee"] = {
368551,
368552,
368553,
},
["Congedo: Poltiglia Cavalcabile"] = {
368554,
},
["[DNT] Unleashed"] = {
368555,
},
["Generic RP Spell"] = {
368556,
368762,
369082,
369083,
369095,
369096,
369206,
369209,
369211,
369213,
369246,
369249,
369250,
369251,
369311,
369312,
369447,
369450,
369676,
369678,
369692,
},
["Fornitura Codice"] = {
368557,
368558,
},
["Teletrasporto: Stretta del Dominio"] = {
368563,
},
["Bombardamento Oscuro"] = {
368567,
368568,
368569,
},
["Ottenimento Personaggio e Monarca sul Veicolo"] = {
368571,
},
["Spirale Divorante"] = {
368572,
368608,
368617,
},
["[DNT] Complete Teleport"] = {
368574,
},
["Abilità Generica"] = {
368576,
},
["[DNT] Changed Color"] = {
368577,
368578,
368579,
},
["Detonazione di Luce Folgorante"] = {
368580,
368582,
368584,
},
["Abbandono Missione Melma Cavalcabile"] = {
368581,
},
["Profumo d'Anime"] = {
368585,
368725,
},
["[DNT] Kick Ready"] = {
368586,
368594,
},
["Masticamento del Divoratore Rabbioso"] = {
368587,
},
["[DNT] Hold Tight Ready"] = {
368595,
},
["[DNT] Command Ready"] = {
368596,
},
["[DNT] Pull the Reins Ready"] = {
368597,
},
["[DNT] Reins Ready"] = {
368598,
},
["Disgregatore Giurafauce"] = {
368600,
},
["Mordicchio Brulicante"] = {
368602,
},
["[DNT] Side 10 - Matriarch Lure Convo Over"] = {
368603,
},
["Pozza a Media Acidità"] = {
368604,
},
["Pozza ad Alta Acidità"] = {
368605,
},
["Visita Turistica Aerea!"] = {
368606,
},
["Pilone di Luce Folgorante"] = {
368607,
},
["[DNT] Side 10 - Abandon Event"] = {
368609,
},
["Owen Debug"] = {
368611,
},
["Presa Salda!"] = {
368614,
},
["[DND] Ride Vehicle Immunities"] = {
368618,
},
["Veleno di Mangiamorte"] = {
368619,
},
["Grazia dei Primi"] = {
368622,
},
["[DNT] Kill Credit: Incense Placed"] = {
368625,
},
["Reliquie di Contrabbando"] = {
368627,
},
["[DNT] Tracking Aura"] = {
368629,
374423,
},
["[DNT] Burning Incense"] = {
368630,
},
["Scioccante (Cosmetico)"] = {
368631,
},
["Prima Runa"] = {
368635,
368850,
},
["Seconda Runa"] = {
368636,
},
["Terza Runa"] = {
368637,
},
["Quarta Runa"] = {
368638,
368639,
},
["Runa Finale"] = {
368641,
368642,
},
["Spada Acquisita"] = {
368649,
368657,
},
["Ascia Acquisita"] = {
368650,
368656,
},
["Mazza Acquisita"] = {
368652,
368655,
},
["Bacchetta Acquisita"] = {
368653,
368654,
},
["Teletrasporto: Krev'rel"] = {
368658,
},
["Modulo: Spalle del Sepolcro"] = {
368663,
},
["Modulo: Torso del Sepolcro"] = {
368664,
},
["Modulo: Testa del Sepolcro"] = {
368665,
},
["Modulo: Gambe del Sepolcro"] = {
368666,
},
["Modulo: Mani del Sepolcro"] = {
368667,
},
["Consegna Monarca Gnoll"] = {
368680,
},
["Favore degli Eterni"] = {
368687,
368688,
},
["Dono dell'Inverno Incombente"] = {
368693,
368698,
},
["Dono del Comando Divino"] = {
368694,
368699,
369185,
},
["Dono della Speranza Raccolta"] = {
368695,
368701,
},
["Dono della Vittoria Assicurata"] = {
368696,
369186,
369187,
369188,
},
["Dono della Fine"] = {
368697,
368702,
369196,
},
["[DNT] Cover Events"] = {
368719,
1293821,
1298529,
1302349,
1312660,
},
["Depredazione Anelli per Corno di Yugosa"] = {
368721,
},
["Difesa Protoforgiata"] = {
368722,
},
["[DNT] Congress Begun"] = {
368728,
},
["[DNT] Cancel Congress"] = {
368729,
369494,
},
["[DNT] Congress Continued"] = {
368733,
},
["Allineamento Armonico"] = {
368738,
},
["Allineamento Melodico"] = {
368740,
},
["Cascata della Risonanza"] = {
368742,
368751,
368754,
368884,
},
["Travestimento da Strillastormo Im-BECC-abile"] = {
368743,
},
["Alloggio Contenimento"] = {
368749,
368870,
},
["Cascata della Dissonanza"] = {
368750,
},
["Cornered Credit"] = {
368761,
},
["[DNT] Quest Started"] = {
368769,
368770,
422462,
},
["[DNT] Cancel All Summons"] = {
368773,
407545,
},
["OMS [DNT]"] = {
368778,
},
["Ritorno a Brill"] = {
368788,
},
["Assenza"] = {
368798,
462609,
1311694,
},
["[DNT] Block Test Phys/Melee"] = {
368799,
},
["Speakeasy Exclusion Aura"] = {
368803,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Barriera Saccheggiata"] = {
368810,
},
["[DNT] Clear Auras on Transition"] = {
368817,
},
["Granulo Collassante"] = {
368818,
368819,
368820,
},
["Eco Spezzaluce"] = {
368821,
},
["Mailroom / Market RP Visibility Aura [DNT]"] = {
368825,
},
["[DNT] DC Formed"] = {
368829,
369243,
369244,
},
["Colpi d'Ala Pesanti"] = {
368838,
},
["Protocollo di Districamento"] = {
368846,
},
["Arma (Cosmetico)"] = {
368851,
},
["Ping Children"] = {
368852,
},
["Dialogue - Decay Warning"] = {
368862,
},
["[DNT] Shield of Faith"] = {
368864,
},
["[DNT] Cancel Choking Gas"] = {
368869,
},
["Raccolta Campione Puro"] = {
368874,
368875,
},
["[DNT] Periodic Drop"] = {
368888,
},
["Detonazione dell'Esilio"] = {
368890,
},
["Reliquia della Genesi"] = {
368891,
368900,
},
["Dracondoso Serpeggiante"] = {
368893,
},
["Trasformazione Guscio"] = {
368895,
},
["Proto-Draco Rinnovato"] = {
368896,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["Velocidraco del Vento"] = {
368899,
},
["Dracobrado della Rupe"] = {
368901,
},
["[DNT] On Final Boss"] = {
368902,
},
["Carica del Pestatore"] = {
368906,
},
["Contrabbando di Reliquie"] = {
368909,
},
["Scorta di Reliquie"] = {
368911,
},
["[DNT] Tuskarr Wear Glasses"] = {
368916,
},
["Set Floor Layout P2 [DNT]"] = {
368919,
},
["Altered Form [DNT]"] = {
368922,
},
["Opening Trapdoor Warning [DNT]"] = {
368923,
},
["Boss Despawn Aura [DNT]"] = {
368926,
368928,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath"] = {
368927,
},
["Effetto Imboscata degli Gnoll"] = {
368935,
},
["Energizzazione del Valzer Runico Infinito"] = {
368938,
},
["[DNT] Pickup Area Trigger"] = {
368953,
},
["Carica Spaccaterra"] = {
368955,
},
["Cariche Instabili"] = {
368957,
},
["Detonazione Carica"] = {
368958,
370131,
370380,
},
["Esposizione alla Carica"] = {
368961,
},
["Utilizzo Aura Sedile Generico 1"] = {
368971,
},
["In Sella a Monarca"] = {
368974,
},
["Evocazione: Monarca della Melma Cavalcabile"] = {
368975,
},
["Annullamento Forza di Volontà"] = {
368978,
},
["Forza Personaggio ad Abbandonare Veicolo"] = {
368979,
},
["Dardo di Magma"] = {
368984,
424087,
425054,
464363,
464364,
464365,
},
["Aura Progresso Anduin"] = {
368992,
},
["Attivatore Progresso Anduin"] = {
368993,
},
["Evocazione: Ayasanth"] = {
369007,
},
["Evocazione: Alluss"] = {
369009,
369010,
},
["Pesce Raccolto"] = {
369014,
},
["Partecipazione al Banchetto"] = {
369015,
},
["Bersaglio Barriera - Solo Audio"] = {
369020,
1286064,
},
["[DNT] Splash"] = {
369021,
369023,
369024,
375860,
392952,
},
["Motore Termico"] = {
369026,
369029,
},
["[DNT] Absorb"] = {
369030,
},
["Pasto dei Tuskarr"] = {
369032,
},
["Attivazione Custodi"] = {
369033,
369034,
369035,
},
["Boss Secondario"] = {
369037,
},
["Protezione Titanica"] = {
369038,
},
["[TBD] Shield Removal"] = {
369040,
},
["[DNT] Ping Alluss"] = {
369047,
369126,
},
["Ricerca Fiamma"] = {
369048,
369049,
369052,
369053,
},
["Boato Rovente"] = {
369061,
369062,
369200,
},
["Dialogue - Decay Okay Now"] = {
369065,
},
["[DNT] Despawn Walk of Faith"] = {
369085,
},
["[DNT] Walk of Faith"] = {
369086,
369469,
},
["[DNT] Collect Pure Sample"] = {
369092,
},
["Disenergizzazione"] = {
369101,
413467,
1310724,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Dispersione d'Infusione"] = {
369106,
},
["Set Health (Random 40%-60%)"] = {
369109,
},
["Braci Instabili"] = {
369110,
369116,
369198,
404007,
404010,
404404,
405748,
408447,
1215371,
},
["Richiamo Cavalcapipistrelli"] = {
369111,
369112,
},
["[DNT] Called"] = {
369113,
},
["Cosmetico - Bersaglio"] = {
369127,
},
["Venti del Destino"] = {
369130,
369139,
369155,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Aura Test [DNT]"] = {
369136,
},
["Convo Starter [DNT]"] = {
369137,
373622,
},
["Baluardo di Terra"] = {
369151,
369176,
407097,
407098,
},
["Voce Misteriosa"] = {
369152,
369153,
369154,
},
["[DNT] Final"] = {
369172,
},
["[DNT] Teleport Check"] = {
369173,
375100,
417265,
434234,
437209,
457449,
1231794,
1282068,
},
["[DNT] Flight Over"] = {
369174,
375219,
},
["Creazione Mappa del Tesoro"] = {
369177,
375917,
375923,
375927,
},
["Trasformazione Custode"] = {
369179,
},
["Debug Stendardo"] = {
369192,
},
["Guarigione della Terra"] = {
369193,
1218080,
},
["Dragonflight (Temp)"] = {
369195,
},
["Eruzione di Braci"] = {
369199,
1275845,
1275846,
1275851,
},
["Teletrasporto Temporale al Futuro dei Primalisti"] = {
369203,
},
["Raggio Spaccapianeti"] = {
369207,
369208,
369210,
370132,
},
["Azeroth Starter Aura (DNT)"] = {
369231,
},
["Ululato Demoralizzante"] = {
369232,
369750,
},
["Rain - Light"] = {
369237,
},
["Rabbia Mortale"] = {
369241,
},
["Broker City Intro RP Conversation [DNT]"] = {
369252,
},
["Arbalesta d'Assedio"] = {
369257,
369261,
369265,
369267,
369269,
407585,
412340,
412341,
412342,
412343,
},
["Reliquia Contaminata"] = {
369258,
},
["Trasporto Munizioni dell'Arbalesta"] = {
369262,
409375,
},
["Renown Level Up"] = {
369270,
},
["Forza Equipaggiamento Lancia Gnoll"] = {
369274,
},
["[TEST] Summon Test Vehicle Pt. 1"] = {
369275,
},
["[TEST] Summon Test Vehicle Pt. 2"] = {
369276,
},
["Essenza del Risveglio"] = {
369277,
369302,
},
["Wicked Star"] = {
369280,
},
["[DNT] Bronze Dragon Return Home START Aura"] = {
369281,
},
["Evocazione: Incantesimo Drago di Bronzo I.U."] = {
369283,
},
["Evocazione: Drago di Bronzo, Azzeramento"] = {
369284,
},
["Bronze Dragon End Aura - Return Home START Aura"] = {
369290,
},
["Richiamo Alanera d'Ossidiana"] = {
369293,
},
["Imboscata degli Gnoll Parte 2"] = {
369295,
},
["Alanera d'Ossidiana"] = {
369296,
},
["Anduin Progression Aura"] = {
369317,
369885,
},
["Summon Bronze Dragon, Reset Auras"] = {
369319,
},
["Clonazione Pecora"] = {
369320,
382471,
},
["Fiamma d'Ossidiana"] = {
369332,
},
["Perimetro delle Pecore"] = {
369333,
383172,
},
["Anims: MountFlight Anims = Run"] = {
369334,
},
["Contusione Fendente"] = {
369335,
388310,
392364,
392365,
1259111,
1259112,
1259115,
},
["Bolla Temporale di Sicurezza"] = {
369342,
},
["Perlopiù Congelato"] = {
369343,
},
["Ping Sheep for Finish"] = {
369344,
},
["[DNT] Temporal Destabilizing Beam"] = {
369345,
383521,
},
["Risveglio Spirito"] = {
369346,
},
["Evocazione e Mantenimento Barile"] = {
369355,
},
["Congedo: Barile"] = {
369356,
},
["[DNT] Ghostly Effect"] = {
369357,
},
["Soffio di Burrasca"] = {
369359,
369506,
},
["Evocazione: Bel Cagnone"] = {
369360,
373763,
},
["Attrazione Temporale Completa"] = {
369361,
373315,
},
["Estrazione dalla Bolla Temporale"] = {
369362,
},
["Fulmine Primordiale"] = {
369364,
369442,
1218118,
},
["Intrappolato nella Pietra"] = {
369366,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["Rilascio Bolla Temporale"] = {
369369,
},
["Occhio dell'Infinito"] = {
369375,
397565,
411165,
},
["Manto Persistente dell'Esilio"] = {
369379,
369380,
},
["JAG Test Spell"] = {
369384,
},
["Channel: Work With Hammer [DNT]"] = {
369391,
376714,
},
["Venti di Ohn'ahra"] = {
369392,
369393,
381996,
381998,
1215021,
},
["Tempesta Incarnata"] = {
369394,
},
["Channel: Lava Ball (With Pool) [DNT]"] = {
369395,
},
["Protezione Terrigena"] = {
369400,
375270,
375273,
375276,
451274,
},
["Peso della Responsabilità"] = {
369402,
},
["Mappa del Tesoro: Pianure di Ohn'ahra"] = {
369403,
378946,
379035,
},
["[DNT] LOS Plane"] = {
369413,
},
["Trespolo del Cacciatore"] = {
369414,
},
["Cristalli Rallentanti"] = {
369436,
},
["Giada, Veggente Luminosa"] = {
369451,
},
["Collegato alla Battaglia"] = {
369452,
369453,
369454,
},
["Low Health Warning for Living Flame [DNT]"] = {
369460,
369461,
},
["[DNT] Water Spout"] = {
369462,
1213440,
},
["Pioggia di Pietra"] = {
369465,
369466,
},
["[DNT] Kill Credit - Tart Purchased"] = {
369467,
},
["[DNT] Conversation Start Spell"] = {
369468,
1293594,
1293666,
1293667,
1293668,
1293669,
},
["Plasmatura della Terra"] = {
369470,
369471,
371471,
392685,
},
["[DNT] Display Aura Spell - Wish Luck"] = {
369472,
},
["Camuffamento da Macerie"] = {
369473,
},
["[DNT] Non Display Aura Spell"] = {
369474,
},
["[DNT] Combo Spell - Kill Credit Sootscale + Talk to Nora"] = {
369475,
},
["Amalgama della Rabbia"] = {
369476,
},
["Trasporto Andante, Azzeramento"] = {
369479,
},
["Saltatore del Pantano Ceruleo"] = {
369480,
},
["Andante Taxi, Reset - No Teleport"] = {
369482,
},
["[DNT] Left Walk of Faith"] = {
369485,
},
["Disintegrazione Livello Controrituale"] = {
369486,
},
["Disintegrazione Drago"] = {
369487,
},
["Evocazione: Trasporto Andante, Parte 2"] = {
369489,
},
["Evocazione: Trasporto Andante, Parte 1"] = {
369490,
},
["Discesa e annullamento Mutaforma"] = {
369493,
},
["Infusione del Soffio di Fuoco"] = {
369495,
},
["Scaglie d'Ebano"] = {
369498,
},
["Scintilla della Creazione"] = {
369505,
370382,
370475,
370487,
370581,
371839,
375050,
375051,
},
["Cosmetic - Chef's Hat visual for Tuskarr"] = {
369507,
},
["Paracadute d'Emergenza dell' Arrampicatore"] = {
369509,
},
["Channel: Wind to Target [DNT]"] = {
369510,
374236,
374239,
374307,
385946,
426126,
},
["Salute della Carovana"] = {
369513,
369522,
},
["Evocazione: Drago Nero"] = {
369515,
369669,
385107,
},
["Controllo Runico"] = {
369517,
369518,
},
["Armatura di Lava"] = {
369523,
},
["Disinnesco"] = {
369524,
},
["Climber's Emergency Parachute [DNT]"] = {
369527,
},
["Energy Form"] = {
369540,
},
["[DNT] Totem Visuals"] = {
369542,
},
["Alterazione Magica"] = {
369545,
},
["Sparring Aura: Attack1H/CombatAbility1HBig01 [DNT]"] = {
369547,
},
["Aggiunta Cappello da Chef"] = {
369551,
},
["Indicatore Grinfianera"] = {
369552,
369553,
369559,
},
["Sparring Aura: Attack1H [DNT]"] = {
369555,
369588,
1242739,
},
["Scena Provocazione di Kurog Totem Truce"] = {
369556,
},
["Assassino Grinfianera"] = {
369557,
},
["Cancel Beckon Trigger Conversation"] = {
369558,
},
["Conversation Aura: Talk/Question/Flex/Salute [DNT]"] = {
369560,
},
["See Ritual @ Stormsunder Crater"] = {
369561,
},
["CombatAbility1HBig01>CombatWound [DNT]"] = {
369562,
},
["Talk>Talk [DNT]"] = {
369566,
370694,
392943,
396217,
434092,
449083,
1236769,
},
["Evocazione: Veicolo Volante Andante Parte 2"] = {
369567,
},
["Evocazione: Veicolo Volante Andante Parte 1"] = {
369568,
},
["Veicolo Volante Andante, Azzeramento"] = {
369569,
},
["Andante Flying Vehicle, Reset - No Teleport"] = {
369570,
},
["Freccia Pesante"] = {
369572,
369573,
369582,
455242,
},
["Summon Temporal Mote Pt 2"] = {
369579,
},
["Summon Temporal Mote Pt 1"] = {
369580,
},
["Question>Yes [DNT]"] = {
369583,
434098,
457707,
},
["Question>No [DNT]"] = {
369584,
434101,
457710,
},
["Flex>Cheer [DNT]"] = {
369585,
},
["Salute>Salute [DNT]"] = {
369586,
},
["Roar>Applaud [DNT]"] = {
369587,
},
["Attack2H>CombatWound"] = {
369589,
},
["Sparring Aura: Attack2H [DNT]"] = {
369590,
},
["Summon Giant Temporal Mote Pt 2"] = {
369591,
},
["Summon Giant Temporal Mote Pt 1"] = {
369592,
},
["[DNT] Tuskarr Kid Fishing"] = {
369593,
},
["Conversation Aura: Talk/Point/Roar/Salute/Cheer [DNT]"] = {
369596,
},
["Baluardo Difensivo"] = {
369597,
369601,
369602,
369603,
},
["Roar>Roar [DNT]"] = {
369598,
449085,
},
["Point>Talk [DNT]"] = {
369599,
434095,
449086,
},
["Cheer>Cheer [DNT]"] = {
369600,
434102,
},
["[DNT] Murloc Time Mote Ping"] = {
369604,
},
["Scossa Sismica Folgorante"] = {
369610,
},
["Conversation Aura: Talk/Point/Question/Showoff(FIRE) [DNT]"] = {
369612,
},
["Showoff(Fire)>Applaud [DNT]"] = {
369613,
1300545,
},
["Temporal Mote Destroy"] = {
369614,
},
["Totem Sismico"] = {
369615,
369618,
369700,
382302,
382303,
382306,
},
["BVID"] = {
369616,
},
["Esplosione Temporale Grossa"] = {
369621,
},
["Giant Temporal Mote Loot"] = {
369624,
},
["Talk>Talk (Nearest Friendly Humanoid) [DNT]"] = {
369627,
},
["Guardia Ferita"] = {
369629,
},
["Channel: Show-Off (Air) [DNT]"] = {
369633,
},
["Channel: Show-Off (Ice) [DNT]"] = {
369635,
},
["Showoff(Air)>Applaud [DNT]"] = {
369636,
},
["Conversation Aura: Talk/Point/Question/Showoff(AIR) [DNT]"] = {
369637,
},
["Showoff(Earth)>Applaud [DNT]"] = {
369638,
},
["Conversation Aura: Talk/Point/Question/Showoff(EARTH) [DNT]"] = {
369639,
385957,
},
["Showoff(Ice)>Applaud [DNT]"] = {
369640,
},
["Conversation Aura: Talk/Point/Question/Showoff(ICE) [DNT]"] = {
369641,
},
["Showoff(Lava)>Applaud [DNT]"] = {
369642,
},
["Conversation Aura: Talk/Point/Question/Showoff(LAVA) [DNT]"] = {
369643,
},
["Showoff(Lightning)>Applaud [DNT]"] = {
369644,
},
["Conversation Aura: Talk/Point/Question/Showoff(STORM) [DNT]"] = {
369645,
},
["Showoff(Water)>Applaud [DNT]"] = {
369646,
},
["Conversation Aura: Talk/Point/Question/Showoff(WATER) [DNT]"] = {
369647,
},
["Urlotorvo"] = {
369666,
},
["Maestro Medico"] = {
369672,
},
["Scudo Rimbalzante"] = {
369677,
},
["Traccia Fusa"] = {
369685,
369688,
369690,
369710,
385261,
400957,
400958,
456626,
458790,
458793,
},
["Channel: Hold Oar [DNT]"] = {
369689,
},
["[DNT] Jormungar carrying Beaver"] = {
369693,
},
["[DNT] Ping Prey"] = {
369698,
},
["[DNT] Ride Jormungar"] = {
369699,
},
["Paura da Pecora"] = {
369701,
369702,
370096,
},
["Question>Exclamation [DNT]"] = {
369704,
457712,
},
["Talk>Exclamation [DNT]"] = {
369705,
457713,
},
["Conversation Aura: Talk/Question/Exclamation [DNT]"] = {
369706,
457704,
},
["Pozione dell'Esperienza"] = {
369707,
},
["Arcane Image: Furbolg [DNT]"] = {
369711,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["[DNT] Jormungar Eating"] = {
369718,
},
["Avanti Veloce"] = {
369720,
375521,
409039,
409040,
409837,
435474,
},
["Fiamma Vivente di Zara"] = {
369721,
},
["Estrazione Cronocristallo"] = {
369722,
},
["Draghetto d'Onice Ingioiellato"] = {
369723,
374514,
},
["Read Floating Reliquary Book [DNT]"] = {
369726,
},
["Connessione Dracthyr"] = {
369728,
},
["Connessione Dracthyr: Invisibilità"] = {
369729,
},
["Mantenimento Dervishian"] = {
369731,
},
["Generic Ping 01"] = {
369732,
},
["Mantenimento Ripulitura Dervishian"] = {
369734,
},
["Attivazione Oggetto - Apertura"] = {
369739,
},
["Attivazione Oggetto - Chiusura"] = {
369741,
},
["Risveglio, Dracthyr su Abbandono Missione"] = {
369744,
},
["Occhi Protettivi"] = {
369745,
370622,
},
["Reinfusione di Stasi"] = {
369752,
369800,
},
["Indicatore Cristallo"] = {
369755,
369798,
371553,
},
["Teleport to Docks (2s Delay) [DNT]"] = {
369757,
385033,
385649,
386085,
386503,
387209,
387419,
407765,
420682,
421181,
447159,
449633,
449635,
465550,
465553,
1249977,
1290056,
},
["The War Creche - Upper Floor"] = {
369772,
},
["Frammento di Pietra del Giuramento"] = {
369773,
},
["[DNT] Laura Training Timeline"] = {
369778,
},
["Forgia d'Ossidiana"] = {
369783,
371235,
},
["Pietra del Giuramento d'Ossidiana"] = {
369785,
370043,
378834,
},
["Ping - Boss Victims"] = {
369793,
369795,
},
["Sottrazione Rifornimenti"] = {
369796,
},
["Attrito di Stasi"] = {
369801,
},
["Channel: Arcane (MagReadySpellCast) [DNT]"] = {
369812,
},
["Fiamme Vendicative"] = {
369813,
369815,
},
["Rete Lunga Versatile"] = {
369814,
369816,
},
["Attenzione: Planata"] = {
369820,
},
["Evocazione: Sciame di Scheggiole"] = {
369829,
},
["Reward"] = {
369830,
},
["Trasporto Drago Nero"] = {
369832,
369833,
369837,
376334,
376335,
},
["Channel: Frost [DNT]"] = {
369834,
},
["Restituzione Rifornimenti"] = {
369838,
},
["Channel: Frost to Target [DNT]"] = {
369839,
},
["Channel: Frost from Target [DNT]"] = {
369840,
},
["Lost Soul Tracker [DNT]"] = {
369843,
},
["Soffio di Fuoco Completo"] = {
369847,
},
["Channel: Scroll Ritual (Frost) [DNT]"] = {
369850,
},
["Improbabili Guaritori"] = {
369851,
},
["Channel: Blizzard [DNT]"] = {
369858,
},
["Pacchetto Rimbombante"] = {
369859,
},
["Incursione Barcaccia!"] = {
369861,
375072,
375074,
375075,
375076,
375092,
375208,
375313,
375322,
375887,
375924,
396216,
},
["Angry Outburst - anim kit [DNT]"] = {
369862,
},
["Blast"] = {
369863,
},
["Mod Velocità Cavalcatura: Cavalcatura terrestre/subacquea epica"] = {
369869,
},
["Befouled Barrier Success [DNT]"] = {
369871,
},
["Mod Velocità Cavalcatura: Cavalcatura terrestre/subacquea normale"] = {
369872,
},
["Trasporto Canoa di Zanne"] = {
369874,
},
["Colpo Coordinato"] = {
369875,
},
["Shiverweb Queen Death [DNT]"] = {
369886,
},
["[DNT] Tusk Outriggers on Ground"] = {
369888,
},
["Inizio della Corsa"] = {
369893,
370014,
370326,
370329,
370419,
370426,
372239,
373495,
373571,
373578,
373851,
373857,
376805,
376817,
377025,
377026,
377692,
377745,
378415,
378430,
378753,
378775,
379036,
379397,
381978,
382000,
382632,
382652,
382717,
382755,
383473,
383474,
383596,
383597,
386211,
386331,
387548,
387563,
392228,
395088,
396688,
396710,
396712,
396714,
396934,
396943,
396960,
396977,
396984,
396997,
397050,
397129,
397131,
397141,
397143,
397147,
397151,
397155,
397157,
397175,
397179,
397182,
397187,
397189,
398027,
398034,
398049,
398054,
398100,
398107,
398113,
398116,
398120,
398123,
398141,
398213,
398228,
398264,
398309,
398326,
398408,
398428,
403192,
403205,
403502,
403533,
403679,
403729,
403746,
403784,
403795,
403830,
403884,
403898,
403934,
403992,
404002,
404558,
404640,
404644,
406234,
406257,
406294,
406297,
406398,
406400,
406401,
406420,
406421,
406422,
406438,
406439,
406440,
406506,
406507,
406508,
406696,
406697,
406698,
406766,
406767,
406768,
406799,
406800,
406801,
406923,
406924,
406925,
406943,
406944,
406945,
407214,
407215,
407216,
407529,
407530,
407531,
407593,
407594,
407595,
407619,
407620,
407621,
407717,
407718,
407719,
407756,
407757,
407758,
409713,
409738,
409758,
409759,
409760,
409761,
409762,
409763,
409766,
409768,
409774,
409775,
409778,
409780,
409782,
409783,
409786,
409787,
409791,
409792,
409793,
409794,
409796,
409797,
409799,
409800,
409801,
409802,
409803,
409804,
409807,
409808,
409811,
409812,
409814,
409815,
409817,
409818,
409820,
409821,
409855,
409857,
409859,
409860,
409861,
409862,
409863,
409864,
409865,
409866,
409867,
409868,
410748,
410749,
410750,
410751,
410752,
410753,
410754,
410755,
410756,
410757,
410758,
410759,
410853,
410854,
410855,
410856,
410857,
410858,
410859,
410860,
410861,
410862,
410863,
410864,
411311,
411312,
411314,
411315,
411316,
411317,
411318,
411319,
411320,
411322,
411323,
411325,
411326,
411327,
411329,
411330,
411331,
411332,
411333,
411334,
411335,
411336,
411337,
411338,
411339,
411340,
411341,
411342,
411343,
411345,
411346,
411347,
413655,
413690,
413695,
413778,
413779,
413780,
413851,
413852,
413854,
413940,
413941,
413942,
413966,
413967,
413968,
414016,
414017,
414018,
414349,
414350,
414351,
414368,
414372,
414374,
414616,
414617,
414618,
414740,
414741,
414742,
414751,
414755,
414756,
414773,
414774,
414775,
414829,
414830,
414831,
414891,
414892,
414893,
415587,
417042,
417043,
417044,
417226,
417230,
417231,
417604,
417605,
417606,
417758,
417760,
417761,
417869,
417870,
417871,
417948,
417949,
417950,
418026,
418027,
418028,
418142,
418143,
418144,
418287,
418288,
418289,
418461,
418465,
418466,
419432,
419433,
419434,
419679,
419680,
419681,
420157,
420158,
420159,
420742,
420917,
420965,
420975,
420988,
421060,
421437,
421438,
421439,
421451,
421452,
422015,
422017,
422018,
422020,
422021,
422174,
422175,
422176,
422178,
422179,
422400,
422401,
422402,
422403,
422404,
423378,
423380,
423381,
423382,
423383,
423562,
423568,
423577,
423579,
423580,
425090,
425091,
425092,
425333,
425334,
425335,
425449,
425450,
425452,
425597,
425598,
425601,
425740,
425741,
425742,
426038,
426039,
426040,
426109,
426110,
426111,
426347,
426348,
426349,
426583,
426584,
426585,
427231,
427234,
427235,
431833,
431834,
431835,
431898,
431899,
431900,
439233,
439234,
439235,
439236,
439238,
439239,
439241,
439243,
439244,
439245,
439246,
439247,
439248,
439249,
439250,
439251,
439252,
439254,
439257,
439258,
439260,
439261,
439262,
439263,
439265,
439266,
439267,
439268,
439269,
439270,
439271,
439272,
439273,
439274,
439275,
439276,
439277,
439278,
439281,
439282,
439283,
439284,
439286,
439287,
439288,
439289,
439290,
439291,
439292,
439293,
439294,
439295,
439296,
439298,
439300,
439301,
439302,
439303,
439304,
439305,
439307,
439308,
439309,
439310,
439311,
439313,
439316,
439317,
439318,
439319,
439320,
439321,
466395,
466619,
466624,
466626,
466629,
466631,
466632,
466634,
468954,
471625,
471626,
471627,
471628,
471629,
471630,
471631,
471632,
473850,
473851,
473852,
1227229,
1284967,
1284968,
1284969,
1284970,
1284971,
1284972,
1310769,
1310770,
},
["Visibilità 1"] = {
369895,
},
["Collegamento"] = {
369899,
369915,
1213508,
1215345,
1215599,
},
["Trappola di Lava"] = {
369900,
369946,
},
["[DNT] Placed Tusk Outriggers"] = {
369905,
},
["Nexus del Potere"] = {
369908,
},
["Artigli Protratti"] = {
369909,
},
["Convergenza Naturale"] = {
369913,
},
["[DNT] Open Dog Cage"] = {
369918,
},
["Lancio Risveglo, Dracthyr"] = {
369919,
},
["Crescita Accelerata"] = {
369920,
},
["Bruciatura Becco"] = {
369925,
},
["Grungir Escapes [DNT]"] = {
369926,
},
["Macigno Pericolante"] = {
369927,
369928,
400303,
400305,
401005,
405414,
1295202,
1295203,
1298313,
1298315,
},
["[DNT] Cypher Guardian Send Event Despawn Wall"] = {
369929,
369934,
},
["[DNT] Cypher Guardian Ensure Cyphers Exist"] = {
369930,
369933,
},
["Exposed Core"] = {
369931,
},
["[DNT] Have Goop"] = {
369937,
369940,
},
["Fiamme Amplificate"] = {
369942,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["Evocazione Guardiano"] = {
369948,
},
["Urto a Terra Erboso"] = {
369951,
},
["Visual Cleanup"] = {
369952,
419558,
},
["[DNT] Ghostly Awakening"] = {
369955,
},
["Relic Keeper"] = {
369964,
370017,
},
["Recupero Collare"] = {
369967,
370760,
},
["Cosmetic - Reciting a Spell - Arcane"] = {
369969,
},
["[DND] No Costume"] = {
369970,
},
["Rune of Compulsion [DNT]"] = {
369975,
369976,
369979,
370535,
},
["Medicina Ornitologica"] = {
369991,
},
["Rabbia Nanica"] = {
369993,
369994,
369995,
375069,
381962,
},
["Fine della Corsa"] = {
369996,
370253,
370254,
370255,
370713,
371205,
371590,
423609,
},
["Lancio Carbone"] = {
370002,
1257945,
1257946,
1282650,
1282651,
},
["Mascotte degli Shikaar"] = {
370006,
},
["Azzeramento Corsa"] = {
370007,
471915,
},
["Boato di Lava"] = {
370009,
370010,
370011,
370012,
370013,
458669,
},
["Favore di Al'dalil"] = {
370015,
370016,
},
["Lapisagoz Ucciso"] = {
370020,
370022,
},
["[DNT] Ancestor RP Kill Credit"] = {
370029,
},
["Tossina delle Strillastormo"] = {
370035,
},
["[DNT] Red Mist"] = {
370038,
},
["Trasporto Pila di Libri"] = {
370041,
1271439,
},
["Introduzione di Lapisagos"] = {
370046,
370064,
},
["Stun"] = {
370052,
},
["Fiammata di Magma"] = {
370054,
370055,
370056,
412693,
412694,
},
["Hanging on Rope [DNT]"] = {
370057,
},
["[DNT] FF3300 Part - Gears"] = {
370058,
},
["[DNT] FF3300 Part - Gasket"] = {
370059,
},
["[DNT] FF3300 Part - Exhaust Pipe"] = {
370060,
},
["[DNT] FF3300 Part - Bolts"] = {
370061,
},
["Aura: Carried by Proto-Whelps [DNT]"] = {
370063,
},
["[DNT] Challenge Blacktalon"] = {
370065,
},
["Lost Soul Grace Period Aura [DNT]"] = {
370068,
},
["\"Lapisagoz\" OnAbandon"] = {
370069,
},
["Lapisagoz Dead Phase"] = {
370070,
},
["Atleta Sportivo"] = {
370095,
},
["Unione Parti"] = {
370098,
},
["Riposizionamento Ancoraggio"] = {
370103,
370107,
},
["Potenziamento Armamenti"] = {
370104,
421355,
},
["Evocazione: Kodethi"] = {
370111,
},
["Mantenimento Kodethi"] = {
370112,
},
["[DNT] Barrel on Back"] = {
370117,
},
["[DNT] Summon Ice Spiders!"] = {
370119,
},
["[DND] JZB Aura Cancel Test"] = {
370120,
},
["[DNT] Screechflight Harpy Egg Carry (With Hands)"] = {
370123,
},
["Remove Stick"] = {
370125,
},
["Alexstrasza"] = {
370126,
},
["[DNT] Red Fur Backpack"] = {
370127,
},
["Scudo Pallido"] = {
370136,
},
["Richiamo Salamandra"] = {
370139,
388975,
},
["Sbarramento Ventoso"] = {
370140,
391299,
391300,
391301,
},
["Pietra Antica"] = {
370152,
},
["Evocazione: Sputafumo"] = {
370155,
},
["[DND] Refresh Max Energy"] = {
370157,
},
["Anduin Cleanup [DNT]"] = {
370158,
},
["Cancel Blasphemy [DNT]"] = {
370161,
},
["[DNT] Spirit of Water"] = {
370163,
},
["[DNT] Wind Spirit Visual"] = {
370164,
},
["Lancio \"Uovo\""] = {
370167,
},
["[DNT] Screechflight Saucier - Send Event"] = {
370174,
},
["[DNT] Ruriq carrying Blessing"] = {
370177,
},
["[DNT] Toss the Egg - Aura"] = {
370178,
},
["[DNT] Summon Gorloc Historian"] = {
370184,
},
["Column Collision (DNT)"] = {
370186,
},
["Retreat to Mid"] = {
370193,
},
["[DNT] Death Rage"] = {
370194,
},
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Throw Screechflight Necklace"] = {
370196,
},
["[DNT] Kill Credit - Screechflight Pendant Active"] = {
370197,
},
["Ondata di Vento"] = {
370198,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["[DNT] Re-Cast On Player - Screechflight Cursewive Disguise"] = {
370203,
},
["Posizionamento Ossa"] = {
370206,
370227,
374798,
},
["Vortice di Magma"] = {
370208,
370212,
377963,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["[DNT] Cancel Client Scene"] = {
370215,
377818,
377855,
377976,
},
["Combat Detector{DNT}"] = {
370220,
370221,
},
["Cosmetic Race Flag Overhead"] = {
370243,
370394,
},
["Pozione Fallita"] = {
370245,
370248,
370250,
370365,
370366,
371207,
371216,
371222,
},
["RP Scene 0001 Convo"] = {
370258,
471741,
471750,
},
["Stalagmite Penetrante"] = {
370259,
},
["Ping - Comment"] = {
370261,
375278,
},
["Bisogno di Cure"] = {
370264,
370265,
},
["Sindragosa Appears Cosmetic"] = {
370267,
},
["Setaccio col Fuoco"] = {
370274,
},
["Utilizzo Mirino di Rilevamento"] = {
370275,
},
["[DND] Zoom 30"] = {
370277,
},
["[DND] Zoom 20"] = {
370278,
},
["[DND] Cancel Zoom"] = {
370280,
},
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["DND Aura Test"] = {
370284,
},
["[DNT] Screechflight Harpy Egg Carry (With Feet)"] = {
370285,
},
["Kill Credit + Conversation Test"] = {
370286,
},
["Trappola delle Strillastormo"] = {
370302,
},
["Armata Collassante"] = {
370305,
370328,
370416,
370461,
370502,
386247,
386248,
386266,
},
["Armata della Fiamma"] = {
370307,
},
["[DNT] Death Prevention"] = {
370313,
},
["[RTC] Flashes"] = {
370314,
370315,
370317,
},
["Training Conversation"] = {
370316,
},
["[DNT]Gazebo Junk Spell Visual Effect"] = {
370319,
},
["Incantesimo d'Addestramento Migliore di Vexagos"] = {
370321,
},
["Fire Breath Training Phase"] = {
370323,
},
["Assistenza di Ser Basilton"] = {
370324,
},
["Super Incantesimo Segreto di Vexagos"] = {
370325,
},
["Danza Murloc"] = {
370327,
},
["Spedizione delle Scaglie di Drago"] = {
370340,
},
["Arrivo di Bracithal"] = {
370345,
370350,
},
["Mangiatore di Anime del Gladiatore Eterno"] = {
370346,
},
["[DNT] Screechflight Butcher Swing"] = {
370351,
},
["Teletrasporto: Giardini di Smeraldo"] = {
370352,
},
["Rete Infusa di Effimero"] = {
370353,
},
["Tributo agli Illuminati"] = {
370356,
},
["Rune of Compulsion Lockout{DNT}"] = {
370358,
},
["[DNT] Cancel Emerald Dream"] = {
370369,
371271,
375601,
},
["Cosmetic - Guard Torch Aura"] = {
370373,
},
["Pozione Calmante"] = {
370374,
370376,
370405,
371247,
371248,
371249,
371502,
},
["[DNT] Hold Tuskarr Child"] = {
370379,
},
["Most NPCs Dead - Give Kill Credit"] = {
370381,
},
["Attrezzi"] = {
370384,
},
["Line Spacer"] = {
370392,
},
["Veglia Silente"] = {
370393,
},
["Iscrizione alla Corsa"] = {
370396,
372229,
386210,
386327,
},
["Controllore della Corsa"] = {
370398,
372243,
386207,
386330,
},
["Protezione della Stella Malvagia"] = {
370400,
},
["Trasformazione di Khadgar"] = {
370401,
},
["[DNT] Start"] = {
370402,
374102,
374165,
375025,
375598,
400220,
407338,
413817,
414081,
414083,
414085,
414088,
416803,
416805,
418105,
422828,
424864,
},
["[DNT] Play"] = {
370403,
383478,
456451,
456452,
456580,
456581,
457882,
463599,
1215212,
1215847,
1215931,
1223328,
1225462,
1233278,
1241923,
1241924,
1266736,
1271954,
1271957,
1271962,
},
["Infusione Predestinata: Scintilla della Creazione"] = {
370404,
},
["Blasphemy Grace Period Aura [DNT]"] = {
370407,
},
["Channel: Hold Camera [DNT]"] = {
370411,
},
["Channel: Hold Camera (Track Target)  [DNT]"] = {
370413,
400339,
412877,
},
["Impostazione Velocità"] = {
370414,
},
["[DNT] Kill Credit: Cast a Spell"] = {
370422,
},
["Splendido"] = {
370425,
},
["Carezza al Cane"] = {
370428,
},
["Fumetto di Chat GdR su Jaina"] = {
370429,
},
["Contatore Mascotte di Ellam"] = {
370430,
},
["Collapsing Army Trigger"] = {
370432,
397578,
},
["Compagnia"] = {
370433,
},
["Fiala dell'Occhio nel Ciclone"] = {
370438,
371354,
},
["Di' Qualcosa!"] = {
370442,
},
["Aura of Training"] = {
370447,
},
["Aura of Aura Invisibility"] = {
370449,
},
["[DNT] Kill Credit: Cast a Spell and Conversation"] = {
370450,
},
["Fiala dell'Aria Immobile"] = {
370453,
371204,
},
["Fiala della Conservazione Gelida"] = {
370456,
370653,
370661,
370662,
371036,
},
["Fiala Ghiacciata della Rabbia Corrompente"] = {
370457,
374000,
},
["Fiala dell'Isolamento Caricato"] = {
370460,
371385,
371386,
371387,
384713,
},
["Fiala della Furia Glaciale"] = {
370462,
373257,
374241,
},
["Fiala del Potenziamento Statico"] = {
370463,
370652,
},
["Fiala della Versatilità Tiepida"] = {
370465,
371172,
},
["Terra Sismica"] = {
370467,
},
["Teleport: Tazavesh"] = {
370469,
},
["Pilastro"] = {
370470,
371053,
371154,
},
["Disseppellimento Tesoro"] = {
370471,
},
["Fiala della Destrezza Aerata"] = {
370472,
371458,
393700,
393712,
393713,
395803,
},
["Fiala della Precisione Fumante"] = {
370473,
371457,
393717,
393719,
393721,
395805,
},
["Scasso Magico"] = {
370474,
},
["Fiala Caricata dell'Alacrità"] = {
370476,
371186,
},
["Teletrasporto di Valdrakken: Roccavento"] = {
370477,
},
["Pozione della Fatalità Congelata"] = {
370478,
371644,
371646,
371651,
371653,
},
["Fiala Cristallina della Percezione"] = {
370483,
371454,
393714,
393715,
393716,
395804,
},
["[DNT] Bluefeather Egg Vehicle, Reset"] = {
370484,
},
["[DNT] Enormous Bluefeather \"Egg\", Spawn Vehicle"] = {
370485,
},
["[DNT] Enormous Bluefeather \"Egg\", Vehicle UI"] = {
370489,
},
["[DNT]Kill Credit Spell - Lord Basilton - Apply Aura"] = {
370491,
},
["Teletrasporto di Valdrakken: Orgrimmar"] = {
370493,
},
["Portale: Valdrakken"] = {
370499,
393589,
393590,
395286,
395289,
429321,
},
["Ellam Ping"] = {
370500,
},
["[DNT] Killed by Frost"] = {
370503,
384070,
},
["Fiala di Caos Elementale"] = {
370504,
371339,
},
["Elmo della Bolla"] = {
370506,
},
["Sabellian"] = {
370509,
},
["Pozione di Cura Rinfrescante"] = {
370511,
370539,
},
["Putrescenza Imbottigliata"] = {
370521,
371991,
371993,
372046,
},
["Pozione del Focus Congelato"] = {
370524,
371033,
},
["Pozione della Lucidità Raggelata"] = {
370525,
371052,
371149,
371151,
371152,
},
["Pozione della Vitalità Avvizzita"] = {
370528,
371039,
371850,
},
["Agente di Canalizzazione Neurale Residua"] = {
370533,
371622,
371638,
},
["Sospensione di Spore Delicata"] = {
370536,
371055,
},
["Scasso Arcano"] = {
370542,
370680,
370681,
},
["Pozione Elementale della Potenza Suprema"] = {
370543,
371028,
},
["Pozione di Mana Aerata"] = {
370547,
370607,
},
["[DNT]Remove Lord Basilton's Aura"] = {
370549,
},
["Pozione Elementale del Potere"] = {
370551,
371024,
},
["Ago della Bilancia"] = {
370553,
408783,
408784,
408787,
408795,
},
["Pozione dello Zefiro Silenzioso"] = {
370556,
371125,
371133,
371134,
},
["Pozione delle Raffiche"] = {
370558,
371164,
371166,
371167,
},
["Pozione della Rivelazione Folgorante"] = {
370561,
},
["[DNT] Side 10 - Pt 4 - Ping Wave Controller"] = {
370566,
},
["Terra Amplificata"] = {
370567,
},
["Auricolari della Concentrazione Tranquilla"] = {
370568,
},
["Protezione della Terra Vivente"] = {
370574,
},
["Presenza Elementale"] = {
370584,
},
["Favorito di Elune"] = {
370586,
370588,
370602,
},
["Spawn Thorny Trapper"] = {
370587,
},
["Apparizione Bracconiere Spinoso"] = {
370593,
370782,
371326,
},
["[DNT] Guardians On Dummy Aura"] = {
370599,
},
["[DNT] Cancel Aura - Guardians On Dummy Aura"] = {
370600,
},
["Rilascio Uovo nella Pentola"] = {
370601,
},
["Channel: Carry Crate on Shoulder (Explorer 01/02) [DNT]"] = {
370606,
},
["Channel: Carry Barrel (Explorer 01) [DNT]"] = {
370611,
},
["Read Magical Tome(01) [DNT]"] = {
370614,
},
["Fendente Fuso"] = {
370615,
},
["Arcane Image Illusion Effect [DNT]"] = {
370617,
},
["Cancel Remorseless Winter [DNT]"] = {
370619,
},
["Zampalesta di Smeraldo Elusivo"] = {
370620,
},
["Coesione Elementale"] = {
370623,
370624,
370625,
370629,
370632,
370643,
},
["Gas Acri"] = {
370633,
370636,
},
["Dardo Spinoso"] = {
370635,
370639,
},
["Marchio Fiammeggiante"] = {
370640,
370642,
370658,
370659,
373053,
422589,
},
["Specchio Impetuoso"] = {
370644,
},
["Gas Nocivi"] = {
370645,
410816,
},
["[DNT] Test Spell - Positioner Documentation"] = {
370651,
},
["Magical Excavation(01) [DNT]"] = {
370655,
},
["Calderone di Pozioni della Potenza"] = {
370668,
371513,
371515,
371518,
371519,
371520,
371521,
},
["10.0 Alchemy Recipe Template (DNT)"] = {
370669,
},
["Aura di Ripulitura"] = {
370670,
},
["Calderone di Pozioni della Potenza Suprema"] = {
370672,
371588,
371608,
371613,
},
["Calderone di Pooka"] = {
370673,
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
},
["Pietra Alchemica Sostenitrice"] = {
370676,
372134,
375844,
},
["Pietra Alchemica Alacre"] = {
370677,
375626,
396047,
},
["Lucchetto Arcano"] = {
370678,
1293530,
},
["Set: Dedizione dei Cavalieri del Sangue"] = {
370686,
},
["Rilevatore di Metalli della Spedizione"] = {
370687,
},
["Forzatura Inizio"] = {
370688,
},
["Amministratore"] = {
370689,
},
["Dosaggio Cibo della Matriarca"] = {
370691,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
370693,
},
["Litigio con Lontra"] = {
370698,
},
["Question>Cry [DNT]"] = {
370699,
},
["Magical Showoff(01) [DNT]"] = {
370702,
},
["Trasmutazione - Fuoco Risvegliato"] = {
370707,
},
["Trasmutazione - Gelo Risvegliato"] = {
370708,
},
["Trasmutazione - Terra Risvegliata"] = {
370710,
},
["Trasmutazione - Aria Risvegliata"] = {
370711,
},
["Trasmutazione - Decadimento in Elementi"] = {
370714,
},
["Trasmutazione - Ordine in Elementi"] = {
370715,
},
["Convergente Primordiale"] = {
370717,
},
["Omnium Draconis"] = {
370722,
},
["Incenso Sagace"] = {
370723,
371233,
371234,
371241,
371250,
371282,
371283,
},
["Incenso Sonnolento"] = {
370724,
371239,
371299,
371301,
},
["Incenso Gioioso"] = {
370725,
371463,
371467,
371493,
371494,
371497,
371499,
371500,
},
["Incenso Fervido"] = {
370728,
371496,
},
["Draconium Fluidico Stabile"] = {
370729,
},
["Sale della Stirpe"] = {
370730,
},
["Olio di Fuocotorto"] = {
370731,
},
["Pozione del Potenziamento Agitante"] = {
370732,
},
["Fiala Reattiva dell'Abbellimento"] = {
370733,
},
["Consapevolezza Illustre"] = {
370735,
375166,
376699,
376700,
382381,
391202,
391781,
391782,
},
["Otter Ping Self"] = {
370736,
370737,
370769,
},
["Inibitore d'Assorbimento di Pozioni"] = {
370738,
371700,
},
["Assalto Scheggiato"] = {
370742,
441294,
},
["Pozione Sperimentale Base"] = {
370743,
},
["Pozione Sperimentale Avanzata"] = {
370745,
},
["Fiala Sperimentale Base"] = {
370746,
},
["Fiala Sperimentale Avanzata"] = {
370747,
},
["Recupero Intrugli"] = {
370748,
},
["Dissezione..."] = {
370752,
372484,
},
["Whelp Cosmetic"] = {
370756,
},
["Channel: Green [DNT]"] = {
370758,
},
["[DNT] Release the Hounds Kill Credit"] = {
370762,
},
["Frattura Cristallina"] = {
370766,
},
["Sorvolacoste dei Tuskarr"] = {
370770,
},
["Potenziamento Statico"] = {
370772,
},
["Potenziamento Mobile"] = {
370773,
},
["Channel: Wind [DNT]"] = {
370774,
},
["Wind Missile to Target [DNT]"] = {
370775,
},
["[DNT] Kill Credit - Side 10 - Spawn Matriarch"] = {
370776,
},
["[DNT] Kill Credit - Side 10 - Sauce Egg"] = {
370777,
},
["Channel: Wind Missile to Target [DNT]"] = {
370779,
},
["Addestratore di Fenici"] = {
370784,
},
["[DNT] Mirror Image Cast Visual"] = {
370786,
},
["Fuocogelo Instabile"] = {
370788,
},
["Focus Scintillante"] = {
370792,
},
["[DNT] Apply Override Shimmering Focus"] = {
370793,
},
["Scintilla Gelida Persistente"] = {
370794,
},
["[DNT] Toss the Egg - To Player"] = {
370795,
},
["[DNT] Chef Self Knockback"] = {
370797,
},
["Injured Cub - AIcast [DNT]"] = {
370799,
},
["Depredazione Cassa"] = {
370800,
370804,
370882,
370883,
},
["Presa Rinforzata"] = {
370801,
},
["[DNT] Hold Logs"] = {
370802,
},
["Esegui il Dono della Regina"] = {
370805,
},
["Rivelazione Folgorante"] = {
370816,
370817,
},
["Braci Brucianti"] = {
370819,
},
["Set: Completo dei Guardaboschi Oscuri"] = {
370822,
},
["Talk>Laugh [DNT]"] = {
370824,
371814,
},
["Laugh>Laugh [DNT]"] = {
370825,
},
["Death Plane Safety Aura (DNT)"] = {
370826,
},
["Roar>Cower [DNT]"] = {
370827,
},
["Conversation Aura: Talk/Laugh/Roar/Cower [DNT]"] = {
370828,
},
["Fiammata Avvolgente"] = {
370837,
},
["Evocazione: Lontra"] = {
370838,
},
["Ondata di Potenza"] = {
370839,
376850,
},
["Trasporto Scatola (Cosmetico)"] = {
370841,
},
["Supremazia del Plasmamagia"] = {
370845,
},
["Dissecting Conversation [DNT]"] = {
370846,
},
["Cosmetic Death Animation (DNT) (OJF)"] = {
370847,
},
["Carico di Shiri"] = {
370848,
},
["Stordimento (2s) Senza Turbine Sopra la Testa (Cosmetico)"] = {
370849,
},
["Column Collision Ejector (DNT)"] = {
370850,
},
["Mats Test Open Object"] = {
370855,
},
["Mats Test Close Object"] = {
370856,
},
["Heartbeat Test For All Enemies Killed"] = {
370857,
},
["Rimozione Evocazione: Lontra"] = {
370860,
},
["Saturazione Arcana"] = {
370861,
370862,
},
["[DNT] Gorloc Stolen Supplies - 1 box"] = {
370865,
},
["Spawn Chains [DNT]"] = {
370866,
},
["Iridescenza"] = {
370867,
},
["RP Scene 0001 Transform"] = {
370875,
},
["Brina Risvegliata"] = {
370880,
},
["Consumo Chiavi"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["Fioritura Rigogliosa"] = {
370886,
},
["Fiammata di Braci"] = {
370887,
434360,
434362,
434363,
},
["Guardiano Gemello"] = {
370888,
370889,
},
["Restoration [DNT]"] = {
370890,
370896,
370914,
},
["[DNT] Gorloc Stolen Supplies - 3 Boxes"] = {
370894,
374235,
},
["Polmoni Cicatrizzati"] = {
370895,
},
["[DNT] Gorloc Stolen Supplies - Pick One"] = {
370899,
},
["[DNT] Empty Cast"] = {
370900,
},
["Volo Sospeso!"] = {
370906,
},
["Cosmetic - Fish"] = {
370907,
370974,
},
["Tripla Tossina"] = {
370908,
370920,
},
["Fuga Elementale Vincolato Rozzamente"] = {
370918,
},
["[DNT] Abandon Quest - Destroy Item, Cancel Auras"] = {
370932,
},
["[DNT] Unused Tyrannikus Fight Animation"] = {
370945,
},
["Plant transform [DNT]"] = {
370959,
},
["Comunione di Smeraldo"] = {
370960,
370984,
},
["[PH] Teleport to Seat of the Aspects"] = {
370972,
},
["Portale: Vastità Azzurra"] = {
370975,
386387,
400477,
474465,
},
["Camuffamento da Gnoll"] = {
370981,
371170,
371320,
},
["[DNT] Gorloc Shells - On Back"] = {
370983,
},
["Velocità da Corsa del Drago"] = {
370985,
370986,
370987,
370988,
370989,
370990,
371188,
371189,
371190,
371191,
371192,
371193,
},
["Dragonspawn Cast While Moving, Bronze [DNT]"] = {
370995,
},
["RONQ - Test - ScreenEffect"] = {
370996,
},
["Hit By Banana [DNT]"] = {
370997,
},
["Archibugio di Maddy"] = {
371000,
},
["Catastrofe Recente"] = {
371001,
433066,
},
["Inizio Pesca"] = {
371004,
},
["Test Nova"] = {
371012,
},
["[DNT] Summon Gnoll Scent Cloud"] = {
371014,
},
["Presenza Imponente"] = {
371016,
},
["Trono d'Ossidiana"] = {
371026,
376397,
},
["Infusione del Bocciolo di Smeraldo"] = {
371027,
},
["Kill Credit + Convo Start [DNT]"] = {
371030,
},
["Terrore dei Cieli"] = {
371032,
372245,
377234,
},
["[DNT]Sand Pile Spell Effect"] = {
371035,
},
["Aggressione Perfezionata"] = {
371038,
},
["Trascinamento Viticcio Completo"] = {
371040,
},
["Sound"] = {
371041,
378212,
},
["Antidoto per Tossina"] = {
371045,
375865,
400751,
407187,
},
["Elisir Magico del Peone Nauseato"] = {
371050,
371051,
},
["Ragno del Ghiaccio"] = {
371066,
},
["[DNT] Harleen Taxi, Reset"] = {
371067,
},
["[DNT] Summon Harleen's Taxi Pt. 1"] = {
371069,
371155,
},
["Marcio Dentro"] = {
371070,
},
["[DNT] Summon Harleen's Taxi Pt. 2"] = {
371071,
},
["Completamento Spinaruggine Missioni Fase 2"] = {
371073,
},
["Raccolta Anello per Corno"] = {
371074,
371089,
375867,
375869,
401002,
401021,
401064,
401066,
},
["Cave Exit Conversation"] = {
371080,
},
["Auto-Aliante di Cinguetti"] = {
371083,
},
["Spawn Muck Elemental [DNT]"] = {
371086,
},
["Spore Rigeneranti"] = {
371087,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Cittadella d'Ossidiana"] = {
371094,
372607,
},
["[DNT] Harleen Taxi, Eject"] = {
371099,
},
["Travestimento da Strillastormo Im-BECC-abile V2"] = {
371103,
},
["Immersione dell'Uovo nello Stufato"] = {
371111,
371284,
371285,
},
["Protezione di Puccio"] = {
371117,
394202,
},
["[DNT] Forcecast Summon 1"] = {
371118,
},
["Scudo Disponibile"] = {
371126,
},
["Attivazione Scudo"] = {
371127,
},
["Evocazione: Viticci"] = {
371129,
},
["Teleport (Cosmetic)"] = {
371139,
},
["Sparizione del Kirin Tor"] = {
371142,
},
["Whirling Updraft [DNT]"] = {
371143,
442491,
},
["Lancia dei Tuskarr"] = {
371144,
},
["Inizio Spinaruggine Missioni Fase 2"] = {
371145,
},
["Vine Aura"] = {
371153,
},
["[DNT] Summon Harleen's Taxi Down Pt. 2 - Summon Taxi"] = {
371156,
},
["Rintocco"] = {
371157,
},
["[DNT] Kill Credit 100yd"] = {
371162,
},
["Training - Kill Credit Spell"] = {
371165,
},
["Channel: Sleep Zzz (With Aggro Change) - Head (Scale 4,  Down 1)"] = {
371171,
},
["[DNT] Tseg's Tenacity - Summon"] = {
371174,
},
["[DNT] Ping Summon Dog"] = {
371175,
},
["Magmammut Sotterraneo"] = {
371176,
},
["[DNT] - Zephyr's Zeal - Summon"] = {
371177,
},
["Zelo dello Zefiro"] = {
371178,
},
["Amicizia di Fogl"] = {
371179,
},
["[DNT] Fogl's Friendship - Summon"] = {
371180,
},
["[DNT] Elaichi's Exaltation - Summon"] = {
371181,
},
["Esaltazione di Elaichi"] = {
371182,
},
["Fiamma del Comandante"] = {
371185,
},
["Whirling Updraft Visual [DNT]"] = {
371195,
},
["Test Set - Dracthyr Quest B"] = {
371196,
},
["Sparizione del Pilastro di Terra"] = {
371198,
},
["Brezza Crescente"] = {
371213,
373700,
391311,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["Fusione di Draconium"] = {
371224,
},
["Fusione di Serevite"] = {
371225,
},
["Emettitore di Riconfigurazione"] = {
371226,
371254,
371273,
371275,
371697,
371840,
372629,
373233,
},
["[DNT] Transfer"] = {
371227,
371229,
},
["Otto Zampe Furiose"] = {
371230,
372497,
372501,
374406,
},
["Presenza Predatoria"] = {
371238,
381901,
412583,
},
["Paura Predatoria"] = {
371240,
381900,
412582,
},
["Appunti"] = {
371242,
453737,
467400,
1218459,
},
["Tyler's Placeholder Aura (DNT)"] = {
371246,
},
["Conservazione nel Ghiaccio"] = {
371251,
},
["[DNT] Harpy - Side 10 - Abandon Spell"] = {
371252,
},
["Conservazione Infranta"] = {
371253,
},
["[DNT] Glider Down - Aura"] = {
371256,
},
["Soffio Rinnovante"] = {
371257,
381923,
},
["Catalizzatore del Sogno"] = {
371258,
},
["Corrupting Rage (OLD DNT)"] = {
371259,
},
["Iced Phial of Corrupting Rage (OLD DNT)"] = {
371260,
},
["Uccisione Boss Automatron"] = {
371261,
},
["Start Training Conversation"] = {
371263,
},
["Cancel Aura, self [DNT]"] = {
371265,
},
["Crystal King (DND)"] = {
371266,
372574,
372589,
},
["Cast Training Aura"] = {
371267,
},
["Incursione Predestinata"] = {
371278,
377593,
},
["Bottiglia di Acqua di Mare Salata"] = {
371279,
371323,
},
["Oggettistica Trecciabissale"] = {
371281,
},
["Azure Archives Force Reaction (DNT)"] = {
371288,
380484,
},
["Depredazione..."] = {
371292,
},
["Annullamento Nome Costrutto Riparato"] = {
371293,
},
["Annullamento Nome Costrutto Pacificato"] = {
371294,
},
["Evocazione: Toluijin"] = {
371295,
371296,
},
["Serbatoio Auto-Raccoglitore del Professor Cinguetti"] = {
371300,
},
["Set di Aghi di Draconium"] = {
371302,
},
["Collegamento Filo"] = {
371303,
},
["Coltello da Scuoiatura di Draconium"] = {
371304,
},
["Training - Conversation Spell"] = {
371307,
},
["[DNT] Scarab Missile"] = {
371308,
},
["Piccone di Draconium"] = {
371309,
},
["Controllo Corsa Creatore"] = {
371310,
},
["[DNT] Scarab Missile 3"] = {
371311,
},
["Hook Despawn (DNT)"] = {
371316,
},
["Eruzione di Riconfigurazione"] = {
371317,
},
["Surging Breeze (Tracking Aura)"] = {
371324,
},
["Aura Tempo di Recupero Arena dell'Enigma VO"] = {
371330,
},
["Coltello da Conciatore di Draconium"] = {
371338,
},
["Training - Aura Spell"] = {
371342,
},
["Falcetto di Draconium"] = {
371343,
},
["Martello da Fabbro di Draconium"] = {
371344,
},
["Training - Not Displayed Aura Spell"] = {
371345,
},
["Training - Kill Credit Conversation Spell"] = {
371346,
},
["Caos Elementale: Fuoco"] = {
371348,
},
["Spuntoni per Armatura"] = {
371349,
372528,
378994,
396581,
},
["Caos Elementale: Aria"] = {
371350,
},
["Caos Elementale: Terra"] = {
371351,
},
["Caos Elementale: Gelo"] = {
371353,
},
["Occhio nel Ciclone"] = {
371355,
},
["Attrezzi da Conciatore di Draconium"] = {
371360,
},
["Illusione Arcana: Gnoll"] = {
371363,
392964,
},
["Attrezzi da Fabbro di Draconium"] = {
371364,
},
["Falcetto di Khaz'gorite"] = {
371365,
},
["Piccone di Khaz'gorite"] = {
371366,
},
["Coltello da Scuoiatura di Khaz'gorite"] = {
371367,
},
["Set di Aghi di Khaz'gorite"] = {
371368,
},
["Coltello da Conciatore di Khaz'gorite"] = {
371369,
},
["Attrezzi da Conciatore di Khaz'gorite"] = {
371371,
},
["Martello del Drago Nero Toccato"] = {
371372,
},
["Attrezzi da Fabbro di Khaz'gorite"] = {
371374,
},
["Infusione Predestinata: Emettitore di Riconfigurazione"] = {
371381,
},
["Elementali Tranquillizzati"] = {
371382,
},
["[DNT] Gorloc Shells - Blowing Conch"] = {
371389,
},
["Chiave Universale di Serevite"] = {
371394,
371811,
},
["Martello per Riparazioni di Serevite"] = {
371395,
371768,
},
["Can Hook (DNT)"] = {
371397,
},
["[DNT]Lord Basilton Summon"] = {
371400,
},
["Kudine l'Incudine"] = {
371402,
371403,
378738,
},
["[DNT]Lord Basilton Guardian"] = {
371404,
},
["[DNT] Cancel Screechflight Disguise"] = {
371408,
396082,
396083,
},
["[DNT]Remove Basilton Summon Aura"] = {
371409,
},
["[DNT] Taxi Engine Flame VFX"] = {
371411,
},
["Martello da Fabbro di Khaz'gorite"] = {
371412,
},
["[DNT] Matriarch Summoned - Aura"] = {
371414,
},
["Colpo di Tosse"] = {
371415,
},
["Prevenzione Salto"] = {
371418,
},
["Fiamma del Dono Vitale"] = {
371426,
371441,
371445,
},
["Cappello a Zucca"] = {
371429,
},
["End Climb [DNT]"] = {
371431,
},
["Benedizione del Baluardo"] = {
371432,
371437,
},
["Is On Upper Level [DNT]"] = {
371434,
},
["Imbollato!"] = {
371436,
374347,
},
["Senza Fiato!"] = {
371440,
371460,
},
["Libellula Prelibata"] = {
371442,
},
["Ping Hornswog"] = {
371443,
},
["Barriera di Protoforma"] = {
371447,
371524,
371597,
371696,
371701,
371796,
371847,
373156,
373206,
},
["COSMETIC - Generic - Golden Torch Fire - (DNT)"] = {
371455,
},
["[DNT] Dismount Aura"] = {
371456,
1300396,
},
["Rigenerazione Acquea"] = {
371462,
},
["Tuskarr Whaler (DND)"] = {
371464,
},
["[DNT] Abandon Quest - Side 10 - Destroy Item, Cancel Auras"] = {
371468,
},
["Travestimento da Arpia Im-BECC-abile del Professor Cinguetti"] = {
371470,
},
["[DND] Attempt Survey"] = {
371478,
},
["Evocazione: Cristallo d'Acqua"] = {
371486,
},
["Freddo Stordente"] = {
371489,
389434,
396088,
397494,
397495,
397496,
436576,
},
["[DNT] House of Plagues"] = {
371503,
},
["Sopraffatto!"] = {
371505,
},
["Evocazione: Cassa di Viticci Chiusa"] = {
371506,
},
["Tracker"] = {
371508,
373807,
},
["Braccatore"] = {
371510,
},
["Prova Rivelazione Nodi Trasporto"] = {
371511,
371512,
},
["Remove Vine Aura Stack"] = {
371516,
},
["Lama dei Difensori Roventi"] = {
371522,
371523,
371530,
371531,
371532,
371533,
},
["Decifrazione dei Codici Antichi"] = {
371525,
371574,
},
["Sbiru"] = {
371534,
},
["Preparazione Calderone di Pozioni della Potenza Suprema"] = {
371535,
371606,
371611,
406963,
406964,
406965,
},
["[DNT] Safety Trigger"] = {
371536,
},
["[DNT] Safety Aura"] = {
371538,
},
["Lancio Marcio"] = {
371539,
},
["Bevanda Sospettosamente Ambigua"] = {
371541,
371546,
371547,
},
["Balzo del Pesce"] = {
371542,
371544,
},
["Carino e Tenero!"] = {
371543,
},
["Carrying Lionfish [DNT]"] = {
371545,
},
["Trasporto Vassoio delle Bevande"] = {
371549,
386130,
1269901,
},
["Dardo di Polvere"] = {
371551,
},
["Finestra di Costruzione: Calderone di Pozioni della Potenza Suprema"] = {
371554,
371607,
371612,
},
["Stella Raccolta!"] = {
371557,
372165,
},
["Salvataggio Ali Curative"] = {
371568,
},
["Forze Primordiali"] = {
371572,
371573,
371580,
},
["[DNT] Spell"] = {
371575,
411850,
411851,
411852,
411853,
411854,
411855,
411856,
412540,
412566,
412602,
414536,
1301235,
},
["Aura Lancio Palla"] = {
371589,
},
["Contatto con Spirito"] = {
371592,
},
["[DNT] Summon Brena's Totem"] = {
371593,
371990,
},
["Risveglina"] = {
371594,
},
["Tempeste Ambientali"] = {
371596,
},
["Freedom Charge [DNT]"] = {
371598,
},
["Apertura Cassa di Viticci"] = {
371600,
},
["Attivatore Reazione Arena dell'Enigma"] = {
371601,
},
["Attivatore Reazione Arena dell'Enigma - Salute Bassa"] = {
371602,
},
["Martello e Chiodo"] = {
371603,
},
["Despawn Vine Locked Chest Bunny"] = {
371619,
},
["High Society Duck [DNT]"] = {
371620,
},
["Evocazione: Violenza Viola"] = {
371621,
},
["luke test (DNT)"] = {
371623,
},
["Marchio Conduttivo"] = {
371624,
371631,
371634,
375331,
375332,
376807,
391595,
391600,
391686,
392759,
395281,
395295,
397487,
},
["Channel: Decay to Target [DNT]"] = {
371632,
},
["Evocazione: Rananatra Segreta"] = {
371636,
},
["D. E. R."] = {
371637,
},
["Forza Evocazione"] = {
371639,
},
["Attrezzo Primordiale Potenziato"] = {
371641,
371680,
371681,
},
["[DNT] Ping Tuskarr"] = {
371642,
383985,
395354,
},
["Duckling Ping [DNT]"] = {
371643,
},
["Arma Affilata di Dracotista"] = {
371647,
371649,
},
["10.0 Azure Span - Ruins of Karnthar - Quest - Dummy Aura (YGR)"] = {
371648,
},
["Cote Primordiale"] = {
371650,
},
["Giustiziato"] = {
371652,
1249010,
1249022,
},
["Evocazione: Mini-Mostro Cristallino"] = {
371655,
},
["[DNT] Dragonwhelp Wear Glasses"] = {
371657,
},
["[DNT] Briefing"] = {
371660,
},
["[DNT] Forcecast Summon 2"] = {
371662,
},
["[DNT] Forcecast Summon 3"] = {
371663,
},
["[DNT] Forcecast Summon 5"] = {
371664,
},
["Sit on Belloc's Head [DNT]"] = {
371665,
},
["[DNT] Forcecast Summon 4"] = {
371667,
},
["Private Conversation [DNT]"] = {
371668,
372330,
398281,
405778,
405780,
406931,
411154,
1253619,
1254263,
1256698,
1256917,
},
["[DNT] Summon Tuskarr 1"] = {
371673,
},
["Pietra da Contrappeso Primordiale"] = {
371674,
},
["Evocazione: Signor Muschioxeles"] = {
371675,
},
["Arma con Contrappeso Primordiale"] = {
371676,
371677,
371678,
},
["Pietra Tagliente Primordiale"] = {
371682,
},
["Wear Belloc's Hat [DNT]"] = {
371683,
},
["Offerta della Banana"] = {
371685,
371686,
371687,
},
["Scettro della Faglia"] = {
371689,
371690,
371691,
},
["Ricerca nella Borsa"] = {
371692,
371831,
456671,
},
["Bag Throw (DNT)"] = {
371693,
},
["Despawn Walls [DNT]"] = {
371694,
},
["Tail Lockout [DNT]"] = {
371695,
},
["Imbuing (DNT)"] = {
371698,
371699,
},
["Infusione Predestinata: Barriera di Protoforma"] = {
371703,
},
["Infusione del Volo Sospeso"] = {
371704,
371705,
},
["Cave In Clear [DNT]"] = {
371707,
},
["[DNT] Convo 1"] = {
371719,
},
["Esplosione della Barriera di Protoforma"] = {
371720,
},
["Hold Bucket"] = {
371721,
},
["Cassa di Rifornimenti"] = {
371722,
},
["Preparazione Calderone di Pooka"] = {
371723,
371724,
371725,
},
["AttackUnarmed>CombatWound [DNT]"] = {
371730,
373360,
391584,
},
["Sparring Aura: AttackUnarmed [DNT]"] = {
371732,
371733,
428003,
1262214,
},
["Restoration - celina restores shrine [DNT]"] = {
371738,
},
["[DNT] Cancel Aura - Supply Crate"] = {
371739,
},
["Senza Peso"] = {
371741,
371820,
371821,
383088,
394854,
1223722,
},
["[DNT] Summon Tuskarr 2"] = {
371743,
},
["[DNT] Summon Tuskarr 3"] = {
371744,
},
["[DNT] Summon Tuskarr 4"] = {
371745,
},
["[DNT] Summon Tuskarr 5"] = {
371746,
},
["Raccolta Brandistocco"] = {
371748,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Ping Water Collector"] = {
371750,
},
["[DNT]Watery Essence"] = {
371752,
},
["Restoration - theramus restores shrine [DNT]"] = {
371754,
},
["Vene Vilinfuse"] = {
371755,
},
["Cuore Entropico"] = {
371758,
},
["Restoration - felina restores shrine [DNT]"] = {
371759,
},
["[DNT] Boss Ward Periodic"] = {
371760,
},
["Swapping"] = {
371765,
371809,
},
["Testing..."] = {
371766,
},
["Conversation Start [DNT]"] = {
371769,
},
["Tormenta Primordiale"] = {
371774,
371836,
373059,
378751,
391593,
391599,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["Aura: Scenario Area [DNT]"] = {
371782,
},
["Send Area Trigger Event [DNT]"] = {
371785,
},
["Calamità Infuocata"] = {
371788,
},
["[DND] Zoom Dummy"] = {
371795,
},
["[DNT] AIcast Dummy Interact"] = {
371810,
},
["[DNT] Ability 01 - Periodic"] = {
371813,
373143,
375434,
375538,
377786,
378046,
378136,
378932,
},
["Conversation Aura: Talk/Question/Flex/Laugh [DNT]"] = {
371815,
},
["Inizio Vastità Azzurra Missioni Capitolo 2 Fase 2"] = {
371822,
},
["[DNT] Ability 02 - Periodic"] = {
371825,
373144,
375437,
375539,
377787,
378048,
378137,
378933,
},
["Ciclo della Vita"] = {
371832,
371871,
371877,
371879,
381745,
388973,
},
["Scheggia d'Entropia"] = {
371833,
},
["Play Ambient Scene: Alexstrasza + Raszageth Fight [DNT]"] = {
371835,
},
["Channel: Decay from Ground [DNT]"] = {
371837,
},
["Lance Tremanti"] = {
371860,
371864,
},
["[DNT] Holding Food - Fish Burger"] = {
371861,
},
["Ambitious Underboss Name Override + Banner [DNT]"] = {
371863,
},
["Rimozione Perdita di Controllo"] = {
371870,
},
["Annullamento Nome Inseguitore Opportunista"] = {
371873,
},
["Annullamento Nome Sciamano Meticoloso"] = {
371874,
},
["Vendetta Impetuosa"] = {
371876,
371886,
371911,
},
["[DNT] Decay Ancient"] = {
371880,
},
["Despawn summoned units [DNT]"] = {
371882,
387697,
},
["Summon Reclaimer"] = {
371895,
},
["Detonazione della Fiamma Vincolata"] = {
371896,
},
["Echi Arcani"] = {
371897,
423640,
423642,
423643,
},
["Display [DNT]"] = {
371898,
},
["Elementale delle Fiamme Domato"] = {
371899,
},
["Conosci il Tuo Nemico: Proto-Draghi"] = {
371902,
},
["Cancel Know Your Enemy: Proto-Dragons (DND)"] = {
371903,
},
["[DND] Elusive Gnome Found"] = {
371904,
},
["Dopo il Fuocobrado"] = {
371905,
371982,
400734,
},
["Channel: MEGA Decay to Target [DNT]"] = {
371906,
},
["[DND] Dragonbane Keep Vista"] = {
371907,
},
["In Scenario Area Trigger [DNT]"] = {
371912,
},
["Evocazione: Yipper"] = {
371925,
},
["Cospirazione"] = {
371926,
371928,
371931,
},
["Vivolpe Perduta nel Tempo"] = {
371930,
},
["Guida Pirosfera"] = {
371932,
},
["[DND] Air Elemental Channel"] = {
371934,
413388,
},
["Ping Mags"] = {
371935,
371937,
371941,
371943,
372925,
372927,
372947,
372949,
},
["Guida di Gelo Profondo"] = {
371938,
},
["Alvi Initial Approach Trigger"] = {
371940,
},
["Display Aura Test"] = {
371945,
},
["Archibugio"] = {
371950,
},
["Guida di Pronto al Tiro"] = {
371953,
},
["[DNT] Side - Gorloc Village - Final Quest Effects"] = {
371954,
},
["Missile di Pietra"] = {
371956,
372802,
373458,
},
["Miccia Vivente"] = {
371961,
403561,
403562,
403564,
407053,
},
["Pozza di Piaga"] = {
371962,
371963,
371964,
371965,
},
["Catena Ardente"] = {
371966,
371992,
372824,
374451,
387059,
},
["Melmimpulsi"] = {
371967,
371970,
371973,
372028,
372039,
},
["Lancio Ritardo Puntamento"] = {
371969,
},
["Impeto Elementale"] = {
371971,
371977,
371981,
397528,
},
["Espulsione del Gelo"] = {
371979,
1313450,
},
["Potenziamento del Totem"] = {
371980,
371997,
1300085,
1300086,
},
["Scarica Respingente"] = {
371983,
371987,
371988,
372157,
373409,
373410,
},
["[DNT] Living Bomb Failure Warning"] = {
371985,
},
["[DNT] Bomb Exclusion Aura"] = {
371994,
},
["Restriction Aura"] = {
371998,
},
["Ciclo Malvagio"] = {
371999,
372015,
372019,
},
["The Waking Shores Aura [DNT]"] = {
372001,
},
["Dragon Isles Aura [DNT]"] = {
372002,
1251205,
},
["Odori Calmanti"] = {
372003,
372025,
},
["Manifestazione del Sogno"] = {
372006,
427327,
},
["Dissolvenza Naturale"] = {
372007,
},
["[DNT] AIcast Placing"] = {
372017,
},
["Summon Vine Locked Chest Invisible Bunny"] = {
372021,
},
["Manufatto per la Spedizione delle Scaglie di Drago"] = {
372022,
},
["Manufatti per la Spedizione delle Scaglie di Drago"] = {
372023,
},
["Buon Profumo"] = {
372026,
},
["Fiammata Tagliente"] = {
372027,
},
["Avvolto nelle Ragnatele"] = {
372044,
374104,
374503,
},
["Raffica d'Acciaio"] = {
372047,
372794,
1309705,
},
["Ruggito Opprimente"] = {
372048,
406971,
},
["Cooking sparkle smoke effect between hands [DNT]"] = {
372049,
},
["Arena dell'Enigma"] = {
372050,
372069,
},
["Evocazione: Cassa di Rocce Chiusa"] = {
372054,
},
["Rock Aura"] = {
372062,
},
["Lancio Roccia Veicolo"] = {
372063,
440398,
},
["Immagine Persistente A"] = {
372066,
},
["Apertura Cassa di Roccia"] = {
372070,
},
["Remove Rock  Aura Stack"] = {
372071,
},
["Despawn Rock Locked Chest Bunny"] = {
372072,
},
["Immagine Persistente B"] = {
372073,
},
["Immagine Persistente C"] = {
372075,
},
["Immagine Persistente D"] = {
372076,
},
["Incarico della Spedizione Accettato"] = {
372078,
372095,
},
["D. E. R. A. P. S."] = {
372084,
},
["Scatto Fiammeggiante"] = {
372087,
372088,
372796,
372797,
373114,
384430,
384445,
385393,
1305363,
1310157,
1310160,
},
["Proto-Draco Rinnovato: Scaglie Rosse"] = {
372091,
},
["Purificazione Pozza"] = {
372096,
},
["Creazione Oggetto: Incarico"] = {
372097,
},
["Verso Roccavento"] = {
372098,
},
["Sei una Stella!"] = {
372099,
},
["[DNT] Kill Credit - Tracking Quest - Bolor Collar"] = {
372100,
},
["Evocazione: Entità Arcana"] = {
372101,
},
["[DNT] Kill Credit - Tracking Quest - Zaya Collar"] = {
372102,
},
["Incarico Abbandonato"] = {
372103,
},
["Tutaqan starts conversation [DNT]"] = {
372104,
},
["Errore"] = {
372105,
384454,
384456,
388981,
398070,
399229,
410706,
432915,
432916,
432917,
434310,
442295,
448914,
453005,
458961,
458975,
1291688,
1321882,
1321892,
},
["[DNT] Scenario Border"] = {
372116,
374179,
383775,
388295,
418995,
419875,
420572,
420822,
1227394,
1233928,
1233939,
1234741,
1238842,
1240348,
1285924,
},
["Attivazione Bersagli Rocciosi"] = {
372117,
},
["Disattivazione Bersagli Rocciosi"] = {
372118,
},
["Tasca di Sapori Alchemici"] = {
372120,
},
["Verso Orgrimmar"] = {
372131,
},
["Frantumazione Eruttiva"] = {
372135,
373406,
376186,
383928,
},
["Avvizzimento!"] = {
372141,
378054,
},
["Chieftain RP Convo Start [DNT]"] = {
372145,
},
["Completamento Vastità Azzurra Missioni Capitolo 2 Fase 2"] = {
372146,
},
["Lancia Devastante"] = {
372147,
374711,
},
["Tutaqan talk about stones [DNT]"] = {
372150,
},
["Convergenza Elementale"] = {
372153,
375438,
},
["[DNT] Time Travelling"] = {
372154,
372159,
},
["[DNT] Lightning Rod"] = {
372156,
},
["Assalto Separante"] = {
372158,
376429,
377900,
390548,
390718,
390720,
390721,
390724,
411439,
},
["Inizio Vastità Azzurra Missioni Capitolo 2 Fase 3"] = {
372164,
},
["Depredazione Rifornimenti"] = {
372166,
},
["[DNT] Interact Supplies - Effects"] = {
372167,
},
["[DND] Scenario Area Trigger - XXX"] = {
372168,
398037,
398038,
398039,
398040,
},
["Eureka!"] = {
372169,
424603,
},
["Start: Boat Boarding RP [DNT]"] = {
372171,
372172,
372175,
383046,
383047,
383048,
},
["Start: Boat Landing  RP [DNT]"] = {
372173,
372174,
372176,
383049,
},
["Stepping Stone"] = {
372177,
},
["Arcane Stepping Stone"] = {
372179,
},
["Arcane Detonation (DNT)"] = {
372181,
},
["Occhi Arcani"] = {
372192,
},
["Sparizione Immagine Speculare"] = {
372193,
},
["Oathstone (DNT)"] = {
372194,
},
["Ping - Sentry"] = {
372196,
},
["Colpo di Proboscide"] = {
372197,
},
["1. Shrine Restoration, strong blue green effects and impact [DNT]"] = {
372206,
},
["[DNT] Drakonid Wearing Half-Glasses"] = {
372207,
},
["Lava dei Djaradin"] = {
372208,
398200,
},
["Gocciolio di Lava"] = {
372209,
372210,
372211,
394966,
394967,
394968,
},
["Perdita di Lava"] = {
372212,
372213,
394964,
394965,
},
["Stella Raccolta 2"] = {
372214,
},
["Piastra Fusa"] = {
372219,
372220,
},
["Piastra d'Ossidiana"] = {
372221,
},
["Argilla Curativa"] = {
372223,
},
["Ascia di Dragossa"] = {
372224,
372225,
},
["[DNT] Ch 4 - End Phase Aura"] = {
372227,
},
["Evocazione: Bracithal"] = {
372231,
372232,
373473,
373478,
397637,
397659,
398669,
},
["Circuito d'Energia"] = {
372233,
372234,
},
["Rocce Inerti"] = {
372236,
},
["Raccolta Pesce"] = {
372237,
},
["Richiamo Ragnetti"] = {
372238,
372242,
372770,
372975,
372976,
372978,
},
["Rocce Attive"] = {
372240,
},
["Players Won - Summon Questgiver"] = {
372244,
},
["Cura Ferite"] = {
372247,
392743,
},
["Summon Fishing Net [DNT]"] = {
372249,
},
["Lancio Rete da Pesca"] = {
372250,
393734,
},
["Spionaggio"] = {
372254,
372256,
},
["[DNT] Play Scene"] = {
372258,
372974,
373110,
382008,
398452,
403082,
417211,
417444,
418190,
418841,
419046,
419070,
421502,
426153,
428782,
428804,
428813,
430768,
432559,
432810,
432822,
432824,
432832,
432836,
432863,
432865,
433221,
434209,
436064,
440300,
440481,
440523,
441773,
445183,
446155,
458621,
459233,
459656,
460109,
460241,
460445,
460550,
461442,
462055,
463552,
463624,
463625,
463728,
463752,
464189,
464191,
464194,
464397,
464716,
465549,
465858,
465864,
470346,
474306,
1214651,
1214652,
1223645,
1224062,
1224076,
1225764,
1226296,
1226899,
1226988,
1227098,
1227168,
1227172,
1227579,
1227608,
1227673,
1227790,
1230696,
1230945,
1231226,
1231658,
1231758,
1231986,
1232084,
1232945,
1233646,
1233805,
1239284,
1239290,
1243681,
1243719,
1243734,
1247535,
1257180,
1261505,
1279974,
1283847,
1285757,
1285776,
1295037,
1296321,
},
["Cappello Culinario da Novizio"] = {
372259,
},
["Perforazione Midollo"] = {
372262,
372266,
},
["Cappello Culinario di Boccone"] = {
372263,
},
["[DNT/Unused] Barrier Argument"] = {
372264,
},
["Riesame Piano di Battaglia"] = {
372265,
372271,
372292,
},
["Permanent Feign Death (Electrocuted)"] = {
372269,
},
["Fine Incombente"] = {
372276,
372349,
},
["Dragging Tuskarr (DNT)"] = {
372277,
372278,
},
["Colpo Stella 2"] = {
372282,
},
["Colpo Stella"] = {
372283,
},
["[DNT] Arrived"] = {
372285,
},
["Essenza Replicante"] = {
372286,
372287,
372294,
372321,
372324,
372325,
372327,
372343,
372359,
372421,
372443,
372445,
},
["Batteria Conflagrante"] = {
372293,
372295,
372296,
372297,
372316,
372317,
372391,
372393,
372400,
},
["Osservazione della Cittadella"] = {
372300,
},
["[DNT]Kill Credit"] = {
372304,
},
["Malizia Mutevole"] = {
372306,
},
["Veemenza Ardente"] = {
372307,
400370,
},
["Schiacciamento di Ghiaccio"] = {
372310,
},
["[DNT] Flex Anim"] = {
372318,
},
["[DND] Trigger Mini-Boss Spawn 01"] = {
372320,
},
["Spawn Djaradin Troops [DNT]"] = {
372326,
372328,
},
["Esplosione Uovo"] = {
372333,
},
["Sotto Assedio"] = {
372337,
},
["Pause if Enemies Near [DNT]"] = {
372338,
},
["[DND] Summon Mini-Boss Air 01"] = {
372340,
},
["[DNT] On Death Effect"] = {
372342,
374896,
375095,
375799,
},
["[DNT] Aura Displayed"] = {
372344,
},
["Trapped in Fishing Net [DNT]"] = {
372347,
},
["[DNT] Aura Not Displayed"] = {
372348,
401587,
401590,
401592,
401593,
401618,
401622,
401623,
401624,
},
["Conduttore Sacro"] = {
372350,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Archibugio di Precisione"] = {
372352,
},
["Trasporto Draconico alla Cima"] = {
372356,
382961,
},
["Devozione di Mana"] = {
372358,
372362,
},
["Braci Crescenti"] = {
372360,
},
["Roccia Contundente"] = {
372361,
},
["Bastonato"] = {
372365,
},
["Cosmetic Aura: Periodic Decay Missiles Create Puddles [DNT]"] = {
372367,
372401,
372402,
},
["Bufere del Canto"] = {
372370,
},
["Spezzascudo"] = {
372375,
372377,
},
["[DNT] Enable Basic Ranged Attack"] = {
372379,
},
["[DNT] Enable Signature Attack"] = {
372380,
},
["[DNT] Enable Tank Hit"] = {
372382,
},
["[DNT] Enable Secondary Attack"] = {
372386,
},
["Trasporto Draconico a Terra"] = {
372388,
},
["[DNT] Soak Training"] = {
372396,
},
["Stendardo del Torneo"] = {
372403,
401182,
401184,
},
["Ritirata Rapida"] = {
372409,
401025,
},
["Disintegrazione di Massa"] = {
372415,
401642,
401653,
401676,
401680,
401704,
402600,
402606,
403067,
411049,
411348,
411354,
411355,
436335,
436336,
},
["Guida del Giudizio"] = {
372417,
},
["Potere Predestinato: Barriera di Protoforma"] = {
372418,
},
["Potere Predestinato: Emettitore di Riconfigurazione"] = {
372419,
},
["Essenza Esausta"] = {
372422,
372427,
372428,
},
["Infusione Predestinata: Essenza Replicante"] = {
372423,
},
["Potere Predestinato: Replicante Essenza"] = {
372424,
},
["Accompagnato da Zera"] = {
372444,
372446,
},
["Testing Scene"] = {
372447,
},
["Spuntone di Stalattite Ghiacciata"] = {
372448,
},
["Zanna Distorta"] = {
372449,
},
["[DNT] Summon Bronze Temple Crystal"] = {
372451,
},
["[DNT] AC Testing - tuning test mctest face"] = {
372453,
},
["[DNT] Dragon Crystal Reverse Missile - East"] = {
372455,
},
["Magma Infuso"] = {
372461,
372472,
},
["Channel: Play Harp (Nightborne Female) [DNT]"] = {
372465,
},
["Evocazione: Mags"] = {
372467,
372468,
},
["Adattamento Scarlatto"] = {
372469,
372470,
},
["Channel: Look at Map [DNT]"] = {
372471,
},
["[DNT] Time Pull Complete - East"] = {
372475,
},
["Raggio Destabilizzatore Temporale"] = {
372477,
372959,
373029,
382253,
383513,
},
["[DNT] Sonava's Conversation Ender"] = {
372479,
},
["[DNT] Kill Credit: Windyfin Corpse"] = {
372480,
},
["Appena Apparso"] = {
372482,
},
["Kill Credit: Dissect Soggymaw [DNT]"] = {
372483,
},
["Lancio Sudiciume"] = {
372486,
1243267,
},
["[DNT] RP Kill Credit"] = {
372493,
456907,
},
["Gelo Infuso"] = {
372496,
},
["Channel: Look Through Spyglass (Nightborne Male) [DNT]"] = {
372498,
},
["Trasporto Cristallo di Bronzo"] = {
372500,
},
["Dragon Crystal Dropoff Missile - Siaszerathel"] = {
372504,
},
["Furia di Ursoc"] = {
372505,
377210,
},
["[DNT] Ping Beleaguered Explorers"] = {
372506,
},
["Bacchetta d'Ombra"] = {
372508,
},
["Hand materials to Kuliqa [DNT]"] = {
372509,
},
["Kuliqa makes weapons [DNT]"] = {
372513,
},
["Tomo Sacro"] = {
372515,
},
["Richiamo per Zera"] = {
372518,
},
["Congedo: Zera"] = {
372520,
372521,
},
["Create Decay Puddle [DNT]"] = {
372525,
},
["Signore del Tempo"] = {
372527,
},
["Risata Orribile"] = {
372529,
},
["Lancia di Rubino"] = {
372533,
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["Cima di Ghiaccio"] = {
372539,
372540,
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["Scarica di Colpi Bruciante"] = {
372542,
372543,
372548,
373084,
373089,
},
["Dragon Crystal Dropoff Missile - Andantenormu"] = {
372547,
},
["Ululato Sanguinario"] = {
372553,
},
["Trappola Velenosa"] = {
372558,
372560,
372562,
432152,
432153,
448536,
448543,
},
["Lancia del Vincolo"] = {
372561,
372583,
372605,
373540,
373541,
383774,
395540,
},
["Imboscata Audace"] = {
372566,
372570,
},
["[DNT] Lathos zapped"] = {
372569,
},
["Casco Infuso di Elementi"] = {
372573,
372576,
382371,
},
["Conoscenza Divinatoria"] = {
372578,
},
["Scudo del Vento di Rynea"] = {
372579,
},
["Studi Antichi"] = {
372580,
373662,
},
["Assalto della Lancia dei Tuskarr"] = {
372582,
},
["Rituale Dimenticato"] = {
372584,
},
["Pescebalza di Zaffiro"] = {
372585,
},
["Equipaggiamento Sopravvissuto del Futuro dei Primalisti"] = {
372586,
},
["Teletrasporto Subacqueo"] = {
372588,
},
["Runa della Cura"] = {
372599,
382721,
382728,
},
["Runa del Fuoco"] = {
372602,
375419,
},
["Risveglio Prematuro"] = {
372603,
},
["Dragonflight"] = {
372604,
},
["Requie del Drago"] = {
372606,
395116,
},
["Salita in Alto"] = {
372610,
376744,
386451,
1227916,
},
["Invocazione Stasi"] = {
372613,
},
["Ora del Trampolino!"] = {
372614,
},
["Presa delle Braci"] = {
372615,
},
["Vampa Empirea"] = {
372616,
372617,
},
["Carne Vulnerabile"] = {
372618,
},
["Schiusa Draghetto"] = {
372619,
373159,
},
["Disturbato Facilmente"] = {
372620,
373808,
},
["Globo Risonante"] = {
372623,
372650,
372652,
372684,
382071,
},
["Essenza Caotica"] = {
372625,
372626,
372627,
372628,
372630,
372631,
372633,
372634,
372640,
372641,
385020,
},
["Granulo Caotico"] = {
372635,
372636,
},
["Distruzione Caotica"] = {
372638,
},
["Infusione Predestinata: Essenza Caotica"] = {
372639,
},
["Potere Predestinato: Essenza Caotica"] = {
372642,
},
["[DND] Create Node Proximity Trigger"] = {
372643,
},
["[DND] Player Approaches"] = {
372644,
},
["+1 Energia del Portale"] = {
372645,
},
["Potenziamento Portale Antico"] = {
372646,
},
["Potere Predestinato: Scintilla della Creazione"] = {
372647,
},
["[DNT] Client A - Obsidian Citadel"] = {
372649,
372651,
},
["Conversation Aura: Talk [DNT]"] = {
372653,
439280,
1236768,
},
["Possible Future You [DNT]"] = {
372654,
372655,
372658,
},
["[DNT] Beam on Eternus Bubble"] = {
372659,
373163,
376610,
},
["Carica dell'Esca"] = {
372666,
390568,
390571,
390588,
390589,
390596,
390602,
394091,
},
["Crystal Shatter [DNS]"] = {
372668,
372669,
372671,
},
["Scagliadardi dei Djaradin"] = {
372670,
},
["Infusione di Corruzione"] = {
372674,
372711,
396101,
},
["[DNT] Phase Out"] = {
372675,
397545,
},
["[DNT] Plains Hunting Party"] = {
372679,
},
["Scena di Khadgar"] = {
372681,
},
["Brivido Primordiale"] = {
372682,
373589,
},
["Artigli Freddi"] = {
372683,
373803,
1305233,
1305234,
},
["Infusione Primordiale"] = {
372693,
405452,
405453,
},
["Detonazione dello Scavo"] = {
372696,
372710,
1305201,
},
["Terra Frastagliata"] = {
372697,
394924,
394925,
394926,
},
["[DNT] Condition check trigger convo delay"] = {
372699,
},
["[DNT] Tyrannikus Fight Animation"] = {
372708,
},
["Start: Boat Landing RP [DNT]"] = {
372712,
383050,
383051,
383052,
},
["Furbolg Smash (DNT)"] = {
372715,
},
["Dinamo Antica"] = {
372716,
},
["Dragonscale Basecamp Waygate Recharging [DND]"] = {
372721,
},
["Ricarica del Portale Nodo 5"] = {
372722,
},
["Ricarica del Portale Nodo 6"] = {
372723,
},
["Unlearn Reset Cooldown [DND]"] = {
372724,
},
["Soffiogelido"] = {
372727,
},
["Channel: Carry Crate (Reliquary 01) [DNT]"] = {
372729,
},
["Toxic Phial Tracking Aura (DNT)"] = {
372734,
},
["Channel: Carry Barrel (Reliquary 01) [DNT]"] = {
372737,
},
["Channel: Carry Jar (Reliquary 02) [DNT]"] = {
372738,
},
["Channel: Carry Bookstack (Reliquary 03) [DNT]"] = {
372740,
},
["Channel: Carry Reliquary Supplies (Crate,Barrel,Jar,Books) [DNT]"] = {
372741,
},
["Scudo di Ghiaccio"] = {
372743,
372749,
384933,
1292220,
},
["Distruzione Carne"] = {
372745,
},
["Bersaglio del Volo Radente"] = {
372746,
406109,
},
["[DNT] Decay Ancient Destroying"] = {
372747,
},
["Teleport To Safe Loc [DNT]"] = {
372748,
},
["Evocazione: Pesce Fortunato di Jean"] = {
372750,
},
["[DNT] Client B - Obsidian Citadel"] = {
372753,
372754,
},
["Post RTC Conversation [DNT]"] = {
372755,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Parola Divina"] = {
372760,
},
["Favore Divino: Castigo"] = {
372761,
},
["Utilizzo Cristallo Azzurro Esaurito"] = {
372762,
},
["Gnoll Ambush Conversation"] = {
372767,
},
["Energia del Cavalcadraghi"] = {
372771,
372773,
},
["Teleport To Boat Loc [DNT]"] = {
372772,
},
["Training - Spell Visual (YGR)"] = {
372774,
},
["[DNT] Arcane Door"] = {
372776,
},
["Combat Phase Enabler [DNT]"] = {
372779,
},
["Mazzo di Ysera di Lunacupa"] = {
372780,
372786,
},
["Favore Divino: Santuario"] = {
372783,
},
["Parola Divina: Santuario"] = {
372784,
372787,
},
["Individuatore Famiglio Equipaggiato"] = {
372785,
},
["Disco Risonante"] = {
372788,
},
["[DNT] Primalist Protection"] = {
372789,
},
["[DNT] Wind Lift Visual"] = {
373158,
},
["Uktulut Backwater - Force Reaction 1 [DNT]"] = {
372790,
},
["Favore Divino: Serenità"] = {
372791,
},
["Knockback Big [DNT]"] = {
372792,
},
["Ripulire i Cieli"] = {
372805,
386563,
386566,
386715,
386716,
414451,
414502,
414528,
414852,
414983,
417213,
},
["Trasporto Ipko"] = {
372806,
},
["Rimozione Nutrimento"] = {
372807,
386567,
386718,
},
["Scheggia Frigida"] = {
372808,
},
["Drop Ipko [DNT]"] = {
372813,
},
["Ipko Caduto"] = {
372816,
},
["Veleno dello Sputaveleno"] = {
372823,
},
["Barriera di Fango"] = {
372828,
},
["Mistura Rinfrescante"] = {
372829,
},
["Ipko Not Returned [DNT]"] = {
372833,
},
["Mistura Ispiratrice"] = {
372834,
},
["Guida del Pozzo di Luce"] = {
372840,
},
["Stabilizzazione Architettonica"] = {
372841,
},
["Aracnide Soffiogelido"] = {
372842,
372843,
373336,
},
["Attivatore del Pozzo di Luce"] = {
372845,
},
["Individuatore Totem Equipaggiato"] = {
372848,
},
["Vivacità"] = {
372849,
426702,
454857,
454859,
455391,
463611,
},
["Tempesta Gelida"] = {
372851,
372961,
383925,
383984,
384001,
384002,
384097,
385518,
385621,
395186,
397076,
397077,
401848,
1297365,
1307308,
1311543,
1312761,
},
["Leave Camp Antonidas Scene"] = {
372852,
},
["Colpi Roventi"] = {
372858,
372859,
},
["Bolla Soffocante"] = {
372862,
454524,
},
["Rituale del Vincolo Fiammante"] = {
372863,
372864,
372865,
1309540,
},
["Carica Cristallo Azzurro"] = {
372866,
},
["Fleeing! [DNT]"] = {
372890,
372942,
},
["Wingrest Embassy Waygate Recharging [DND]"] = {
372903,
},
["Affinità di Rubino"] = {
372904,
376889,
},
["Emerald Gardens Waygate Recharging [DND]"] = {
372905,
},
["Ricarica Portale Sobborghi dei Felcepelle"] = {
372906,
},
["Torghast Template [DNT]"] = {
372907,
},
["Affinità di Rubino x2"] = {
372909,
},
["Affinità di Rubino x3"] = {
372910,
},
["Affinità di Smeraldo"] = {
372911,
},
["Affinità di Smeraldo x2"] = {
372912,
},
["Affinità di Smeraldo x3"] = {
372913,
},
["Affinità Azzurra"] = {
372914,
376890,
},
["Affinità Azzurra x2"] = {
372915,
},
["Affinità Azzurra x3"] = {
372916,
},
["Affinità d'Ossidiana"] = {
372917,
},
["Affinità d'Ossidiana x2"] = {
372918,
},
["Affinità d'Ossidiana x3"] = {
372919,
},
["Affinità di Bronzo"] = {
372920,
},
["Affinità di Bronzo x2"] = {
372921,
},
["Affinità di Bronzo x3"] = {
372922,
},
["Sostentamento Abbondante"] = {
372923,
},
["Retaggio della Saggezza"] = {
372929,
404408,
},
["(Cosmetic) Blacksmithing"] = {
372930,
372931,
},
["Retaggio della Conoscenza"] = {
372932,
},
["Retaggio del Potere"] = {
372933,
},
["Ricarica del Portale Nodo 7"] = {
372934,
},
["Scaglia Adamantina Consumata"] = {
372935,
},
["Fuliggine Ravvivata"] = {
372936,
372937,
},
["Egida con Segni di Artigli"] = {
372938,
},
["Guscio d'Uovo Pulsante"] = {
372939,
},
["Ruggito in Bottiglia"] = {
372940,
373020,
},
["Ferocia Indomita"] = {
372943,
},
["Rigenerazione Rapida"] = {
372945,
},
["Membrana Energizzata"] = {
372946,
},
["Zanna Colossale"] = {
372948,
},
["Carboni Roventi"] = {
372950,
},
["Raggio della Bolla Temporale"] = {
372952,
},
["Crogiolo Igneo"] = {
372954,
372956,
},
["Pietra del Giuramento Antica"] = {
372958,
},
["Channel: Kirin Tor Falling Debris [DNT]"] = {
372962,
},
["Falling Debris Arcane Bubble [DNS]"] = {
372964,
},
["Hidden (DNT)"] = {
372967,
372968,
},
["Fire Cannon (DNT)"] = {
372977,
372982,
},
["[DNT] Procession Kill Credit"] = {
372981,
},
["Scatto d'Essenza"] = {
372983,
409899,
},
["[DNT]Lord Basilton Summon in Hay"] = {
372987,
},
["Baluardo di Ghiaccio"] = {
372988,
},
["Falling Debris Arcane Area [DNS]"] = {
372992,
},
["Draco Spettrale Rapido"] = {
372995,
},
["Chieftain Takes Ipko [DNT]"] = {
373000,
},
["Abandon Ipko [DNT]"] = {
373001,
},
["Piacere dell'Oscurità"] = {
373003,
},
["Alberello Spettrale"] = {
373005,
373008,
},
["End RTC: Proto-Dragon Arrival [DNT]"] = {
373006,
},
["Start RTC: Proto-Dragon Arrival [DNT]"] = {
373007,
},
["Leave Big Tree Hills Scene"] = {
373009,
},
["Elemental Attack [DNT]"] = {
373012,
407716,
},
["[DNT] Release the Hounds Kill Credit Collars"] = {
373013,
},
["Leave Fishing Outpost Scene"] = {
373014,
},
["Raffica Fiammante"] = {
373017,
},
["Evocazione: Piante Sferzanti"] = {
373024,
373936,
383062,
},
["Potenziamento Difenditrice Azzurra"] = {
373031,
},
["Chiazza di Fango"] = {
373034,
},
["Protettore dei Fragili"] = {
373035,
373036,
},
["Risveglio Draghetti"] = {
373037,
373046,
374016,
374035,
375490,
385632,
385641,
396065,
1305839,
},
["Bastione Sacro"] = {
373038,
},
["Trasformazione di Alexstrasza"] = {
373039,
373044,
373246,
373247,
373306,
373337,
},
["[DNT] Titan Barrier Visual"] = {
373040,
},
["Ingordigia Profana"] = {
373041,
},
["Cancel Ipko Dropped [DNT]"] = {
373045,
},
["[DNT] Time Beam Ping"] = {
373047,
},
["Indennità"] = {
373049,
},
["Consolazione"] = {
373050,
},
["Lezione d'Umiltà"] = {
373052,
},
["Sogno Abissale"] = {
373054,
},
["D. E. R. A. P. O. N. E."] = {
373061,
},
["[DNT] Timelings Spawn"] = {
373062,
},
["Calcio alla Corda"] = {
373064,
},
["Lancio Corda"] = {
373068,
383055,
},
["Sparizione della Corda"] = {
373070,
},
["Sferzata di Corda"] = {
373072,
373092,
373112,
},
["Summon Scavengers [DNT]"] = {
373073,
},
["Assalto Pronto"] = {
373076,
374326,
},
["Play RTC: Raszageth Entrance [DNT]"] = {
373078,
},
["Summon Timeless Causality - East"] = {
373081,
},
["Library of Alexstrasza Quest KC [DNT]"] = {
373082,
373992,
373993,
373994,
373995,
373996,
},
["Lancio Missione Prologo Uldaman Dragonflight"] = {
373083,
},
["Lealtà Mutevoli"] = {
373086,
},
["Summon Timeless Causality - West"] = {
373090,
},
["Play RTC: Raszageth Retreat [DNT]"] = {
373094,
},
["[DNT] Client C - Obsidian Bulwark"] = {
373095,
373096,
},
["Play RTC: Wrathion Argument [DNT]"] = {
373098,
},
["[DNT] Apply Auras"] = {
373101,
},
["[DNT] Client D - Obsidian Bulwark"] = {
373106,
373107,
},
["Bottino: Probabilità di Critico"] = {
373108,
},
["[DNT]Fire Elemental Steam Effect"] = {
373109,
},
["Artigli di Scorie"] = {
373111,
},
["Bottino: Celerità"] = {
373113,
},
["Bottino: Maestria"] = {
373116,
},
["Evento D. E. R. A. P. O. N. E."] = {
373120,
},
["Bottino: Versatilità"] = {
373121,
},
["[DNT]Fire Elemental Beam Cosmetic"] = {
373126,
},
["[PH] Primalist Keystone"] = {
373127,
},
["Rimprovero Oscuro"] = {
373129,
373130,
400169,
400171,
400187,
1232592,
1232615,
},
["Pioggia Gelida"] = {
373131,
389604,
389620,
389637,
389966,
389971,
390180,
390186,
390191,
390205,
394074,
395191,
},
["Supplica delle Scaglie d'Ebano"] = {
373135,
373138,
},
["Soffio del Dono Vitale"] = {
373140,
373141,
},
["Wildlife Name Override [DNT]"] = {
373145,
373146,
373147,
373148,
373149,
373150,
373691,
},
["Raszageth Ambience (DNT)"] = {
373151,
},
["[DNT] Storm POI Visual"] = {
373157,
397393,
},
["Assorbimento Elementi"] = {
373160,
373161,
},
["Assorbimento Elementale"] = {
373164,
373166,
373167,
373168,
373169,
373170,
1247253,
},
["Cosmetic Transform: Titan Watcher Maiden [DNT]"] = {
373165,
},
["Released (DNT)"] = {
373174,
383680,
},
["Conversazione Sandovren Liberato"] = {
373182,
},
["[DNT] Lathos sacrifice"] = {
373186,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["Via del Sire"] = {
373190,
},
["Via dell'Anima Tormentata"] = {
373191,
},
["Via dei Primi"] = {
373192,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["[DNT] Activate Cage One"] = {
373205,
},
["Regola 1"] = {
373207,
},
["[DNT] Change Gnoll Name"] = {
373209,
},
["Ingordo Mentale"] = {
373210,
},
["Kill Credit: Primalist Portal"] = {
373211,
397433,
397434,
397435,
},
["Collera Insidiosa"] = {
373212,
373213,
},
["Regola 2"] = {
373214,
},
["[DNT] Tell Gnoll to go Aggro"] = {
373215,
},
["[DNT] Crystals Empower Player Staff"] = {
373216,
},
["Insegnamenti Sanguigni"] = {
373218,
},
["[DNT] Activate Cage Two"] = {
373219,
},
["[DNT] Crystals Empower Player Staff - Bunny React"] = {
373220,
},
["Evocazione: Segugio delle Braci 1"] = {
373222,
373224,
},
["Elusione del Tributo"] = {
373223,
},
["[DNT] Gnoll says Probably"] = {
373225,
},
["Follia Mordente"] = {
373229,
},
["Dispositivo di Conservazione della Saggezza"] = {
373230,
},
["Maestria del Vuoto"] = {
373232,
373234,
1228203,
},
["Pugno del Drago Sacro"] = {
373235,
373236,
397647,
397648,
397649,
397650,
397651,
397652,
},
["Alvi Cave Approach Trigger - Nori Poisoned"] = {
373237,
},
["Regola 3"] = {
373238,
},
["Vincolo Gelido"] = {
373239,
377501,
397252,
397253,
397254,
397255,
397256,
397257,
397258,
397259,
397260,
397261,
397262,
},
["Regola 4"] = {
373240,
},
["Regola 5"] = {
373241,
},
["Regola 6"] = {
373242,
},
["Regola 7"] = {
373243,
},
["Risposta a una Domanda"] = {
373244,
},
["Raggio sulla Bolla di Eternus"] = {
373252,
373254,
},
["Annullamento Mezza Luna"] = {
373259,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["Cristallo Temporale Prosciugante"] = {
373261,
},
["Via del Guardiano Caduto"] = {
373262,
},
["Potenziale Predestinato"] = {
373264,
374653,
374654,
},
["Furia Glaciale"] = {
373265,
374087,
},
["Destino Predestinato"] = {
373266,
374656,
374657,
},
["Idolo di Yogg-Saron"] = {
373273,
373276,
},
["Via del Principe degli Scarti"] = {
373274,
},
["Idolo di N'zoth"] = {
373280,
},
["Arcane Barrage (DNT)"] = {
373282,
},
["Kal Fly In (DNT)"] = {
373283,
},
["Kalec Assault (DNT)"] = {
373284,
},
["Dragons Reunited (DNT)"] = {
373285,
},
["Kal and Khadgar Leave (DNT)"] = {
373286,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["Recharge Waygate [DND]"] = {
373292,
},
["Evocazione: Barriera"] = {
373294,
},
["Group Leaves (DNT)"] = {
373296,
},
["Oathstone Claimed (DNT)"] = {
373297,
},
["Departure Visual [DND]"] = {
373298,
},
["Caddy Leaves (DNT)"] = {
373302,
},
["Cancel 66671 (DNT)"] = {
373303,
},
["Dissolvimento Crescita"] = {
373307,
373363,
373398,
374009,
406262,
},
["End Caster's Encounter If No Living Players [DNT]"] = {
373308,
373309,
},
["Idolo di Y'shaarj"] = {
373310,
373316,
},
["Whelp Eating [DNT]"] = {
373311,
},
["Channel: Whelp Eating [DNT]"] = {
373312,
},
["Burst! [DNT]"] = {
373313,
384742,
},
["[DNT] Time Bubble Beam"] = {
373314,
395221,
},
["Salvataggio Ossessione"] = {
373321,
},
["[DNT] Q04 - Abandon Event"] = {
373322,
},
["Perforazione Fusa"] = {
373328,
373329,
373330,
373331,
373415,
373416,
374156,
376326,
376327,
},
["Spawn Whelp [DNT]"] = {
373333,
},
["Egg Reset [DNT]"] = {
373335,
},
["Conversation Aura: Talk/Roar/Laugh/Threaten [DNT]"] = {
373345,
376376,
},
["[DND] Focus Test"] = {
373346,
373350,
},
["NasconDinamo 54 Malfunzionante"] = {
373351,
},
["Talk>React2 [DNT]"] = {
373352,
},
["Threaten>React1 [DNT]"] = {
373353,
},
["Dissolvimento Crescita Vers 2"] = {
373354,
},
["Estrazione Radice"] = {
373356,
373365,
373402,
454568,
},
["Gorloc Wind Cast [DNT]"] = {
373357,
},
["DragonSpit>Dodge (Proto-Dragon Fire) [DNT]"] = {
373361,
},
["Sparring Aura: AttackUnarmed/DragonSpit [DNT]"] = {
373362,
},
["Artigli Vampirici"] = {
373364,
},
["Channel: Perch [DNT]"] = {
373366,
},
["Distruzione del D. E. R. A. P. O. N. E."] = {
373367,
},
["[DNT]Air Elemental Spawn on Sand Piles"] = {
373368,
},
["[DNT]Trigger Bloodfeaster Spawn"] = {
373369,
},
["Falling Death (Stun, Untrackable, Immune)"] = {
373374,
},
["Via Primordiale"] = {
373378,
},
["Giaciglio degli Aspetti"] = {
373379,
},
["Dono delle Incarnazioni"] = {
373382,
},
["Lanterna di Karkut"] = {
373385,
},
["Potere della Calaverna"] = {
373389,
},
["Disoriented [Unused/DNT/Not WAI]"] = {
373390,
},
["KCtP: Totem Placed [DNT]"] = {
373393,
},
["Boss 4 Sconfitto"] = {
373396,
},
["Assorbimento Temporale"] = {
373401,
},
["Scarica di Ragnatele"] = {
373403,
373405,
373407,
373408,
374017,
390800,
390802,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
373404,
},
["Evocazione: Saltafiumi"] = {
373411,
373412,
374979,
374980,
},
["Whirling Updraft Alternate [DNT]"] = {
373413,
},
["Dragonriding: AdvFlyRight [DNT]"] = {
373414,
373956,
390948,
},
["Evocazione: Saltafiumi, Azzeramento"] = {
373421,
384937,
},
["Dragonriding: AdvFlyRoll (+AdvFlyRollEnd) [DNT]"] = {
373422,
},
["Tutaqan confirm ritual start [DNT]"] = {
373423,
},
["Guida"] = {
373425,
373815,
445987,
1215857,
1215859,
1216125,
1216127,
1226798,
1228045,
1228098,
1228111,
1234720,
},
["Tormento Inevitabile"] = {
373427,
373441,
373442,
},
["[DNT] Ruriq Ride Boat"] = {
373430,
},
["Can Have Guardian at Fishing Outpost [DNT]"] = {
373431,
},
["Ipko lantern removed [DNT]"] = {
373432,
},
["Mantenimento Evocazione: Norukk"] = {
373434,
},
["Evocazione: Norukk"] = {
373436,
},
["Kirin Tor Mail Boxes Aura Cosmetic (DND)"] = {
373437,
},
["Evocazione: Ruriq"] = {
373439,
373440,
},
["Hit By Mail [DNT]"] = {
373443,
384039,
},
["Lancio Posta"] = {
373444,
1285576,
},
["Kill Credit: Ipko ritual [DNT]"] = {
373449,
},
["Benedizione del Rinnovamento"] = {
373455,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash"] = {
373459,
},
["Evocazione: Rinforzi Primordiali"] = {
373460,
},
["Apparizione Assassino Frammentato"] = {
373461,
},
["Essenza d'Acqua Concentrata"] = {
373463,
},
["Summon Edress"] = {
373472,
},
["Evocazione: Archivista Edress"] = {
373476,
},
["(DNT) RIVER RAPIDS RIDE: Override Spells"] = {
373480,
},
["Parola del Potere: Vita"] = {
373481,
400054,
440678,
},
["Massacro Opulento"] = {
373485,
373486,
},
["Consegna Posta!"] = {
373488,
},
["Pira!"] = {
373489,
},
["[DND] Scenario Area Trigger - Tirisfall"] = {
373491,
},
["[DND] Scenario Area Trigger - Un'Goro"] = {
373492,
},
["Conversation Launcher [DNT]"] = {
373496,
373522,
373525,
376401,
376402,
376403,
376404,
376405,
376406,
},
["Segnale per il Maggiordomo Selistra"] = {
373501,
373566,
373567,
373568,
373865,
},
["Kill Credit: Corpses Examined [DNT]"] = {
373510,
},
["[DNT] Heart over Head Cast"] = {
373511,
},
["Portale: Gorgrond"] = {
373516,
},
["Portale: Meccagon"] = {
373517,
1269628,
},
["Carrying Bronze Egg [DNT]"] = {
373518,
},
["Carrying Ruby Egg [DNT]"] = {
373519,
},
["Carrying Green Egg [DNT]"] = {
373520,
},
["Seme del Fuoco Inestinguibile"] = {
373523,
373529,
373538,
373539,
373624,
373625,
373870,
375480,
375481,
387510,
},
["[DNT] Centaur Sign Language"] = {
373524,
374376,
425789,
425791,
425818,
426252,
},
["Ali Taglienti"] = {
373526,
376802,
384095,
384099,
},
["Protettore della Cripta Animato"] = {
373530,
373533,
373536,
},
["Difensore Animato"] = {
373531,
},
["Spawn Hunting Tracking Area Trigger"] = {
373534,
},
["Pesce Preso"] = {
373537,
},
["Raggio di Bronzo sul Portale"] = {
373542,
},
["[DNT/UNUSED] Receive Air Key"] = {
373543,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash FISH"] = {
373548,
},
["[DNT] Rymek's Disc"] = {
373550,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Pipistrello Ipnotico"] = {
373552,
373558,
373560,
},
["Piuma Glaciale"] = {
373556,
373559,
384972,
384976,
},
["Fusione dei Frammenti di Fiamma"] = {
373564,
},
["Prosciugamento Granulo Temporale"] = {
373569,
},
["Supporto di Sendrax"] = {
373579,
},
["Maintain Summon: Sendrax [DNT]"] = {
373580,
},
["Evocazione: Immagine Draconica"] = {
373582,
373658,
384223,
},
["Tutaqan responds to help [DNT]"] = {
373584,
},
["Venti delle Isole"] = {
373586,
373596,
378392,
},
["Mail Aura Cancel"] = {
373587,
},
["Ottenimento Sigillo della Guarnigione"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["Passo Vorticoso"] = {
373592,
373600,
373604,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["Infezione Avvizzente"] = {
373595,
396303,
396304,
396305,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash BIG"] = {
373598,
},
["Evocazione: Spezzacoste"] = {
373599,
},
["Lavoro Completato"] = {
373601,
},
["Formazione di Schegge Cineree"] = {
373603,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Spray"] = {
373605,
},
["Kill Credit Egg [DNT]"] = {
373609,
},
["Kill Credit Egg 2 [DNT]"] = {
373610,
},
["Kill Credit Egg 3 [DNT]"] = {
373611,
},
["Kill Credit Egg 4 [DNT]"] = {
373612,
},
["Carrying Blue Egg [DNT]"] = {
373613,
},
["Lontruk Territoriale"] = {
373615,
373616,
},
["Affondo!"] = {
373617,
},
["Scheggia Cinerea Animata"] = {
373619,
},
["[DNT] Ping Dryad"] = {
373620,
},
["Attenzione Estrema"] = {
373623,
},
["[DNT] Destroy Seeds"] = {
373626,
373673,
},
["[DNT] Seed Credit"] = {
373627,
},
["Soffio in Prestito"] = {
373629,
},
["Pugnalata con Dirk"] = {
373632,
373789,
373792,
},
["Misericordia"] = {
373633,
},
["Lanciamagma dei Djaradin"] = {
373635,
},
["Assalto in Balzo"] = {
373638,
},
["[DNT] Area Damage"] = {
373639,
},
["[DNT] Allied Murloc - Parachute Down"] = {
373640,
},
["Lontruk Pacifica"] = {
373641,
373642,
},
["Condotto di Lava Primordiale"] = {
373643,
376703,
},
["Lontruk Diligente"] = {
373644,
373645,
},
["Summon Tracks Periodic Aura"] = {
373648,
},
["Evocazione: Impronta"] = {
373649,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["Stormsunder Crater Offensive Phase"] = {
373651,
},
["[DND] Storm Marker - Air - Prop Visual"] = {
373655,
},
["Decaying (DNT)"] = {
373656,
373669,
},
["Sparizione di Tutte le Impronte"] = {
373657,
},
["Face Hunt Target"] = {
373663,
},
["[DNT] Ping Titan Watcher Interior"] = {
373666,
397786,
},
["Cancel Ottuk auras [DNT]"] = {
373668,
},
["[DNT] Test - Upside Down Static Creature"] = {
373675,
},
["Teletrasporto: Accampamento Antonidas"] = {
373676,
},
["Sovraccarico del Gelo"] = {
373680,
373686,
373688,
},
["[DNT]Water Elemental Beam Cosmetic"] = {
373682,
412042,
},
["Ping Battlefield Conditions [DNT]"] = {
373683,
373684,
},
["Calling the Hunting Party - Alert [DNT]"] = {
373685,
},
["[DNT] Gelikyr Overlook Water Beam"] = {
373687,
},
["[DNT] Test - Upside Down Basilisk"] = {
373689,
464088,
},
["Spazzato Via!"] = {
373690,
},
["Tocco del Decadimento"] = {
373698,
373804,
},
["[DNT]9.2.5 Season 4 - Boss Tracking Aura"] = {
373701,
},
["Vulnerabile"] = {
373702,
373705,
1253045,
1289510,
1292190,
},
["Murloc You - 2"] = {
373706,
373708,
},
["Tu da Murloc"] = {
373707,
373709,
},
["Calling the Hunting Party - Quest Launch [DNT]"] = {
373711,
},
["Equipaggiato per la Caccia"] = {
373712,
373987,
},
["Geode Ronzante"] = {
373713,
373714,
373715,
373716,
373717,
},
["Hunt Target Health Tracker Aura"] = {
373720,
},
["Holding Hunting Horn [DNT]"] = {
373721,
},
["Rimozione Guardiano Murloc"] = {
373723,
},
["Marchio Maledetto del Drago Lich"] = {
373726,
373728,
373730,
},
["[DNT] Sefin - Murloc Cosmetic"] = {
373731,
},
["Assalto Draconico"] = {
373733,
373735,
384978,
},
["Annullamento Compagno"] = {
373736,
},
["Spear Impact [DND]"] = {
373738,
},
["Channel: Decay Missiles (DNT)"] = {
373741,
373743,
},
["Draghetto Malvagio"] = {
373748,
373751,
},
["Dragonriding: Anim Replacements [DNT]"] = {
373750,
},
["Phase: Blacktalons Stealthed"] = {
373752,
},
["[DNT] Bronze Dragon Transform"] = {
373754,
},
["Dragonriding: AdvFlyFlapUp (One-Shot) [DNT]"] = {
373757,
},
["DNT] RIVER RAPIDS RIDE VFX: Fish Caught Splash"] = {
373759,
},
["Prova del Vuoto"] = {
373764,
400885,
},
["Bolla Temporale"] = {
373773,
},
["Deadly Poison"] = {
373774,
},
["Cronostabilizzazione"] = {
373775,
443010,
443096,
1241269,
},
["Carrying Dolphin [DNT]"] = {
373776,
},
["Prigione di Roccia"] = {
373777,
},
["[DNT] Time Bubble Broken"] = {
373778,
},
["Start Event: Ride to Life Pools [DNT]"] = {
373779,
},
["Weakening Poison"] = {
373784,
},
["Light Handle [DND]"] = {
373787,
},
["Trasporto Draconico al Campo di Battaglia"] = {
373788,
},
["Dirk Utilizzabile!"] = {
373790,
},
["Common Handle [DND]"] = {
373791,
},
["Don't Shoot Me [DNT]"] = {
373794,
},
["Evocazione: Rinvenimento Tracce"] = {
373795,
},
["Riproduzione Scena: Incontro dell'Alleanza"] = {
373796,
},
["Riproduzione Scena: Incontro dell'Orda"] = {
373797,
},
["Braccatore Due"] = {
373806,
},
["Lure Summon Area Trigger"] = {
373816,
},
["Lavoro Disturbato"] = {
373819,
385102,
},
["[DNT] Murloc You (H) - Idle Summon"] = {
373821,
},
["Reticolo Celestiale"] = {
373822,
373836,
},
["[DNT] Murloc You (H) - Idle Summon - 2"] = {
373825,
},
["[DNT] Murloc You - Idle Summon - 4"] = {
373828,
},
["Conversation on Approach"] = {
373829,
},
["[DNT] Murloc You (A) - Idle Summon - 2"] = {
373830,
},
["[DNT] Murloc You (A) - Idle Summon"] = {
373831,
},
["Signal Flare [DNT]"] = {
373832,
},
["Richiamo di Ysera"] = {
373834,
},
["Scena Esperimento sulla Riva dei Gorloc"] = {
373837,
},
["Create Fire Pylon Area Trigger [DNT]"] = {
373838,
},
["Summon Familiar Point 1"] = {
373839,
},
["Illusione Celestiale"] = {
373840,
373903,
},
["Summon Naleidea's Familiar Aura"] = {
373842,
},
["Create Large Scenario Kill Credit Area Trigger"] = {
373843,
},
["Fardello di Tyr"] = {
373846,
},
["[DND] Elementally Imbued Vision"] = {
373850,
377737,
},
["[DNT] Teleport to Gleamlet"] = {
373853,
},
["Magmammut Leale"] = {
373859,
},
["Amella Carrying Red Egg [DNT]"] = {
373860,
},
["[DND] Create Area Trigger - Chilling Winds"] = {
373863,
},
["Kill Credit Egg 5 [DNT]"] = {
373864,
},
["Caricato Temporalmente"] = {
373866,
374309,
386355,
},
["[DNT] Boss Health"] = {
373867,
},
["Rilascio del Giudizio di Tyr"] = {
373871,
},
["Melma Zampillante"] = {
373872,
375318,
381770,
390210,
},
["Vigilanza di Tyr"] = {
373874,
373900,
374225,
},
["Cosmetic - Chains (Base -> Chest, Thinner, Straight)"] = {
373875,
},
["Giudizio di Tyr"] = {
373876,
373885,
374223,
456115,
456118,
},
["Cose da Lancio dei Murloc"] = {
373877,
373878,
373879,
373880,
373881,
373882,
373883,
373884,
},
["[DNT] Ward"] = {
373888,
},
["[DNT] Ward Periodic"] = {
373889,
},
["[DND] Create Area Trigger - Dustcloud"] = {
373891,
},
["[DNT] Earth Props"] = {
373892,
},
["[PH] Swipe"] = {
373894,
},
["Marciume Avvizzente"] = {
373896,
},
["[DNT] Ping Scaleguard"] = {
373901,
},
["Via Congelata"] = {
373904,
},
["Bruciatura Celestiale"] = {
373908,
},
["Energia Celestiale"] = {
373910,
},
["[DNT] Finduin's Armor"] = {
373911,
},
["Assalto del Decadimento"] = {
373912,
373915,
373917,
},
["[DNT] Gillvanas Shoots Bow - Missile"] = {
373916,
415632,
},
["Fine Gara"] = {
373922,
373951,
},
["Gelo Proliferante"] = {
373930,
},
["Sbriciolamento Terrestre"] = {
373935,
},
["Benedizione di Tyr"] = {
373937,
374085,
382573,
382578,
394716,
},
["Imboscata 1 Uccisione"] = {
373938,
},
["Scarica Marcescente"] = {
373939,
373940,
373941,
454583,
},
["Totem Scoppiomarcio"] = {
373942,
373944,
373950,
},
["Sparring Aura: Attack1H - Faster [DNT]"] = {
373948,
1216540,
1245047,
1284957,
},
["[DNT] Missile: Summon Time Motes"] = {
373949,
},
["[DNT] Summon Time Mote"] = {
373952,
},
["[DND] Warded"] = {
373953,
},
["Apparizione Salamandra"] = {
373954,
},
["Evocazione: Salamandre"] = {
373955,
},
["[DNT] Pick Up Time Mote"] = {
373957,
},
["[DNT] Time Mote Power Bar Empty"] = {
373958,
},
["Dragonriding: AdvFlyForwardGlide [DNT]"] = {
373959,
},
["Forza Decadente"] = {
373960,
373961,
374186,
387106,
387210,
396161,
454585,
},
["[DNT] Add Aura Stacks - Time Power (AOE +1)"] = {
373962,
},
["[DNT] Add Aura Stacks - Time Power (1)"] = {
373963,
},
["[DNT] Time Power"] = {
373965,
},
["Bruffalo Toccato dalla Tempesta"] = {
373967,
},
["Pugnalata Misericordiosa"] = {
373978,
},
["Talismano della Grazia dell'Antenato"] = {
373979,
},
["Pagamento del Bottino"] = {
373981,
373982,
373983,
373984,
},
["Dirk per la Mano Secondaria"] = {
373986,
},
["Esempio di Trasformazione del Drago"] = {
373989,
373990,
373991,
374003,
374004,
},
["[DNT] Fire Energy Controller"] = {
373997,
},
["[DNT] Earth Energy Controller"] = {
373998,
},
["[DNT] Frost Energy Controller"] = {
373999,
},
["[DNT] Storm Energy Controller"] = {
374001,
},
["Rabbia Corrompente"] = {
374002,
},
["Credit [ DNT]"] = {
374006,
},
["Trasformazione di Sabellian"] = {
374007,
374008,
374012,
374014,
374832,
398961,
398962,
405253,
},
["[DNT] Summon Spider"] = {
374010,
1285151,
1295184,
},
["Scarica Verdeggiante"] = {
374019,
391198,
},
["Carneficina Rovente"] = {
374022,
374023,
374024,
374025,
375452,
376972,
376973,
392149,
392150,
392152,
392192,
392871,
},
["Convo"] = {
374026,
396504,
396506,
396507,
396511,
396512,
396513,
396515,
396517,
396518,
396519,
396521,
396522,
396523,
396524,
396525,
396526,
396527,
396565,
396566,
425066,
425068,
425069,
425070,
425071,
425072,
425074,
425075,
425079,
425080,
425081,
425082,
429549,
429550,
429551,
429552,
445683,
445684,
445685,
445686,
445687,
445688,
445689,
445690,
445691,
445725,
445728,
445729,
445730,
445732,
445735,
445737,
445738,
445739,
445747,
445750,
445752,
445753,
445755,
445756,
445758,
445759,
445760,
445761,
445782,
445783,
1241537,
1241538,
1241541,
1241551,
1241554,
1241558,
1241766,
1241782,
1241789,
1241868,
1241870,
1241876,
1241879,
1241881,
1241882,
1241893,
1242529,
1242531,
1242581,
1266995,
1266998,
1268688,
1268689,
1268695,
},
["[DNT] Spawn Proto Whelp"] = {
374027,
},
["KCtP: Items Investigated [DNT]"] = {
374028,
},
["Svolazzina Addomesticata"] = {
374032,
},
["Energia della Terra"] = {
374033,
397198,
397199,
},
["Svolazzina Azzurra"] = {
374034,
},
["Asce Meteoritiche"] = {
374036,
374038,
},
["Ascia Meteoritica"] = {
374039,
374041,
374043,
375091,
375214,
375248,
},
["Trasformazione di Nozdormu"] = {
374040,
374042,
374044,
374046,
},
["[DNT] Scout 1 Kill Credit + Conversation"] = {
374047,
},
["Svolazzina Verdeggiante"] = {
374048,
},
["[DNT] Scout 2 Kill Credit + Conversation"] = {
374051,
},
["Trasformazione di Cromie"] = {
374053,
374058,
374061,
},
["Face Hunt Point"] = {
374054,
},
["[DNT] Summon Drake"] = {
374060,
439703,
1256012,
},
["Apparizione Raccolta Boss"] = {
374069,
},
["Sfiorasabbia Insigne"] = {
374071,
},
["[DNT] Add Aura Stacks - Time Power (10)"] = {
374077,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["Raffica Detonante"] = {
374080,
},
["Venti di Godoloto"] = {
374081,
},
["Generic - Quest Credit on Heal Proc 01 - Trigger Spell Aura"] = {
374083,
},
["[DNT] Deploy Instrument"] = {
374086,
},
["[DNT] Summon Instrument 1 - Enchanted Pickaxe"] = {
374089,
},
["Salamantera Antica"] = {
374090,
},
["Hanging [DNT]"] = {
374094,
},
["Salamantera Corallina"] = {
374097,
},
["Salamantera Scagliatuono"] = {
374098,
},
["Dead Centaur Investigated [DNT]"] = {
374099,
},
["Sendrax Tanks Beam [DNT]"] = {
374101,
},
["Book Toss [DNT]"] = {
374105,
},
["Channel: SitChairMed + Read (Reliquary) [DNT]"] = {
374107,
},
["[DNT] Abandon Quest 66006"] = {
374108,
},
["Vigore di Thassarian"] = {
374111,
},
["Trasformazione di Theramus"] = {
374115,
374116,
374120,
374121,
},
["[DNT] Accept RP"] = {
374119,
374529,
},
["Channel: Inspect Artifact (Dragon Tablet) [DNT]"] = {
374127,
},
["Channel: Hold Compass + TalkQuestion (Reliquary) [DNT]"] = {
374128,
},
["Rilascio della Vigilanza di Tyr"] = {
374130,
},
["Rilascio del Fardello di Tyr"] = {
374131,
},
["Estrazione della Tempesta"] = {
374132,
},
["Intento a Rompere"] = {
374134,
387464,
388680,
388684,
388685,
388707,
},
["Colpo di Zoccoli"] = {
374137,
},
["Lumacone Ribollente"] = {
374138,
},
["Guardiano Vigile"] = {
374139,
},
["Large Fire Area - Cosmetic"] = {
374141,
},
["Channel: Hold Compass + TalkQuestion (Explorer) [DNT]"] = {
374148,
},
["Channel: Read Floating Book (Reliquary) [DNT]"] = {
374151,
413975,
},
["Channel: Read Floating Book (Dragon) [DNT]"] = {
374153,
},
["Gusciack"] = {
374155,
},
["Lumaca Elementale Appiccicosa"] = {
374157,
},
["Trasporto Uovo Infuso"] = {
374160,
},
["Germoglio di Faglia"] = {
374161,
},
["Lumaca di Mondo Scarty"] = {
374162,
},
["Channel: Drink Bottle (Reliquary) [DNT]"] = {
374168,
},
["Channel: Hold Lantern (Reliquary) (Undead Female Only) [DNT]"] = {
374171,
},
["Mammut da Pesca Insigne"] = {
374172,
},
["Salva di Massi"] = {
374175,
},
["Drop Infused Egg [DNT]"] = {
374177,
},
["Uncinato"] = {
374184,
},
["Arcane Crystal Channel [DNT]"] = {
374189,
378878,
},
["Padella in Testa"] = {
374190,
},
["Fishing (Tuskarr Pole + Highmountain Bobber) [DNT]"] = {
374191,
},
["Colpo di Giavellotto"] = {
374193,
},
["Mammut Muscoso"] = {
374194,
},
["Uovo Infuso Caduto"] = {
374195,
},
["Portatore Calcapianure"] = {
374196,
},
["Dragonriding: CustomSpell01 [DNT]"] = {
374198,
},
["Fly Kite (To Target) [DNT]"] = {
374199,
},
["Fiasca Rinvigorente"] = {
374203,
375852,
375881,
},
["Pellesalda da Soma dell'Esploratore"] = {
374204,
},
["Fly Kite (SitGround)(To Target) [DNT]"] = {
374205,
},
["Gorloc Water Cast [DNT]"] = {
374208,
},
["Channel: Hold Jewelry Box(Dragon) + TalkQuestion [DNT]"] = {
374209,
},
["Channel: Hold Duck Plushie + TalkQuestion [DNT] (Large Races not WAI)"] = {
374210,
},
["Channel: Make Explosive Duck [DNT]"] = {
374211,
},
["[DNT] Bronze Cast Omni"] = {
374212,
375514,
441567,
},
["Channel: Hold Duck Plushie (Explosive) + TalkQuestion [DNT]"] = {
374213,
},
["Fiamma di Murglrn"] = {
374222,
374231,
387762,
387886,
},
["[DNT] Build boat  Kill Credit"] = {
374226,
},
["[DND] Create Area Trigger - Freezing Rain"] = {
374230,
},
["Pietrafiamma"] = {
374232,
},
["Gelo delle Profondità"] = {
374233,
374249,
374250,
},
["Dragonriding: AdvFlyDownStart to AdvFlyDown (5s Max) [DNT]"] = {
374234,
},
["Channel: Wind from Target  [DNT]"] = {
374242,
},
["Purificazione di Tyr"] = {
374243,
},
["Torrente Marcescente"] = {
374245,
},
["Lizi, Pestatrice Spinatonante"] = {
374247,
},
["Cosmetic - Invisibility - Naleidea Clone 1 Ready1H Breakable (Out of Combat)"] = {
374252,
374665,
},
["Annullamento Invisibilità Naleidea 1"] = {
374253,
},
["Invio Evento di Gioco"] = {
374254,
},
["Summon Familiar Point 2"] = {
374256,
374674,
374814,
},
["Summon Familiar Point 3"] = {
374257,
374679,
374820,
},
["DNT] Hazard Tornado Water Splash"] = {
374260,
},
["Legame Empio"] = {
374261,
},
["Cornolesto Irrequieto"] = {
374263,
},
["Impeto Empio"] = {
374265,
},
["Febbre dell'Oro"] = {
374270,
},
["[DNT] Gelikyr Overlook Arcane Beam"] = {
374274,
},
["Magmammut Furente"] = {
374275,
},
["DNT] Hazard Tornado Wind Burst"] = {
374276,
},
["Assalto della Morte Migliorato"] = {
374277,
},
["Magmammut Rinnovato"] = {
374278,
},
["Annullamento Invisibilità Naleidea 2"] = {
374280,
},
["Annullamento Invisibilità Naleidea 3"] = {
374281,
},
["[DNT] Ping Ward Bunny"] = {
374282,
},
["[DNT] Create Ward (Quest)"] = {
374285,
},
["Artigianato: Marciume Purificato"] = {
374287,
},
["Marciume Purificato"] = {
374288,
374291,
374293,
},
["Bruciato!"] = {
374294,
},
["[DNT] Time Restored"] = {
374296,
},
["[DNT] Time Punch"] = {
374297,
},
["Channel: Sleep Zzz (With Aggro Change) - Submerged (Scale 2, Up 2)"] = {
374310,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 2)"] = {
374312,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 3, Up 3)"] = {
374313,
},
["Channel: Sleep (With Aggro Change) [DNT]"] = {
374314,
374315,
474367,
1217139,
1217140,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 4, Up 3)"] = {
374316,
},
["Channel: Sleep (With Aggro Change) - WHELP [DNT]"] = {
374317,
},
["Vista dei Giurascaglia"] = {
374318,
},
["Channel: Hold Blacksmith Hammer [DNT]"] = {
374319,
},
["Pietrisco Dirompente"] = {
374321,
},
["[DNT] Baine Blrrgfin Outfit"] = {
374328,
},
["[DNT] Kill Credit: Shikaar Provisions"] = {
374330,
},
["[DNT] Druid Transform Visual"] = {
374333,
},
["Consortium Scene Credit [DNT]"] = {
374336,
},
["Energizzazione Magmazanna"] = {
374338,
},
["Summon Bubbled Duckling [DNT]"] = {
374340,
374344,
},
["Bomba d'Energia"] = {
374341,
374343,
374350,
374352,
454366,
},
["Stupore"] = {
374346,
},
["Fiammata Curativa"] = {
374348,
374349,
},
["Flaming Missile [DNT]"] = {
374351,
},
["Bank Scene Credit [DNT]"] = {
374353,
},
["Colpi Infuocati"] = {
374355,
374395,
374397,
374517,
374533,
374534,
374535,
375291,
375306,
377822,
377858,
},
["Ed Test"] = {
374356,
},
["Inn Scene Credit [DNT]"] = {
374357,
},
["Germogli di Faglia"] = {
374360,
374362,
374364,
},
["Trigger Earth Mound - Boulder"] = {
374369,
},
["Aureola Malvagia"] = {
374371,
374385,
},
["Hazard Whirling Updraft Visual [DNT]"] = {
374374,
},
["Bufera di Vento"] = {
374378,
},
["Assimilazione"] = {
374383,
374407,
1300618,
1300686,
1300698,
},
["Tossina di Drospo"] = {
374389,
374405,
},
["Drospetto Tossico"] = {
374390,
},
["Rigenerazione del Curascaglie"] = {
374392,
},
["Urto Elementale"] = {
374393,
382792,
},
["Cosmetic - Invisibility - Naleidea Clone 2 Ready1H Breakable (Out of Combat)"] = {
374394,
374675,
},
["Cosmetic - Invisibility - Naleidea Clone 3 Ready1H Breakable (Out of Combat)"] = {
374396,
374681,
},
["Improvvisamente, Pecora!"] = {
374402,
384017,
384018,
},
["Balzo Arcano"] = {
374403,
383960,
460312,
460314,
460322,
460323,
460325,
460327,
1286675,
},
["Trigger Earth Mound - Launch Salvo"] = {
374409,
},
["Tentacolo di Magma"] = {
374410,
},
["Visuale Area Impatto del Macigno"] = {
374411,
},
["Froststone Vault OnAccept"] = {
374413,
390962,
391016,
},
["[DNT] Ping Hourglass"] = {
374416,
},
["Macigno!"] = {
374418,
394778,
},
["Launch Boulder (At me!)"] = {
374419,
},
["Summon Boulder Bunny"] = {
374420,
},
["[DNT] Close Rift A"] = {
374422,
},
["Sollevazione Violenta"] = {
374430,
374431,
374432,
},
["Energizzazione Convergenza"] = {
374433,
381578,
},
["10.0 Jewelcrafting - Recipe Template (DNT)"] = {
374436,
},
["Rubino della Regina Competente"] = {
374437,
},
["Zaffiro Mistico Zen"] = {
374438,
},
["Smeraldo Vibrante Energizzato"] = {
374439,
},
["Onice Frammentato del Sensei"] = {
374440,
},
["Ambra dell'Eternità Solida"] = {
374441,
},
["Alexstraszite Competente"] = {
374442,
},
["Alexstraszite del Sensei"] = {
374443,
},
["Alexstraszite Radiosa"] = {
374444,
},
["Alexstraszite Letale"] = {
374445,
},
["Malygosite Radiosa"] = {
374446,
},
["Malygosite Energizzata"] = {
374447,
},
["Malygosite Zen"] = {
374448,
},
["Malygosite Tempestosa"] = {
374449,
},
["Ysemeraldo Competente"] = {
374450,
},
["Ysemeraldo Affilato"] = {
374453,
},
["Ysemeraldo Energizzato"] = {
374454,
},
["Ysemeraldo Rapido"] = {
374455,
},
["Neltharite del Sensei"] = {
374456,
},
["Neltharite Affilata"] = {
374457,
},
["Neltharite Zen"] = {
374458,
},
["Neltharite Fratturata"] = {
374459,
},
["Nozdormite Scheggiata"] = {
374460,
},
["Nozdormite Vigorosa"] = {
374461,
},
["Nozdormite Poderosa"] = {
374462,
},
["Nozdormite Stabile"] = {
374463,
},
["Diamante Illimitato Iscritto"] = {
374465,
},
["Diamante Illimitato Feroce"] = {
374467,
},
["Diamante Illimitato Esperto"] = {
374468,
},
["Prova del Globo della Pietra Primordiale"] = {
374469,
374524,
},
["Diamante Illimitato Risplendente"] = {
374470,
},
["Terreno Eruttato"] = {
374471,
374854,
},
["Castone a Strati per Medaglione"] = {
374472,
376381,
},
["Fermaglio Scintillante"] = {
374475,
},
["Fiala Draconica"] = {
374477,
},
["Lenti Senza Montatura"] = {
374478,
},
["Pietra Lucida"] = {
374480,
},
["Catena Vincolante"] = {
374482,
374487,
441399,
},
["Sabbia Assorbente"] = {
374483,
},
["Polverino"] = {
374484,
},
["Idolo della Protettrice della Vita"] = {
374486,
376642,
376837,
},
["Idolo del Plasmamagie"] = {
374488,
376640,
376836,
},
["Idolo della Sognatrice"] = {
374490,
376638,
376835,
},
["Idolo del Custode della Terra"] = {
374493,
376636,
376666,
},
["Pendente dei Pericoli Imminenti"] = {
374494,
},
["Amuleto Ingioiellato del Combattente Cremisi"] = {
374495,
},
["Anello con Sigillo Ingioiellato del Combattente Cremisi"] = {
374496,
},
["Anello con Sigillo della Consapevolezza Titanica"] = {
374497,
},
["Clessidra ad Anelli"] = {
374498,
376300,
376308,
},
["Lazo Elementale"] = {
374499,
375323,
},
["Girocollo della Protezione"] = {
374501,
375218,
375285,
},
["Scultura del Narcisista"] = {
374502,
376585,
},
["Intaglio Rosso Rivitalizzante"] = {
374506,
376020,
},
["Statua dell'Alfiere di Tyr"] = {
374508,
376955,
},
["\"Pignatta\" dei Djaradin"] = {
374509,
376953,
377084,
377085,
},
["Draghetto di Rubino Ingioiellato"] = {
374510,
375711,
},
["Draghetto di Smeraldo Ingioiellato"] = {
374511,
375712,
},
["Draghetto di Zaffiro Ingioiellato"] = {
374512,
375709,
},
["Start: Boat Approach RP [DNT]"] = {
374513,
374515,
383044,
383045,
},
["Draghetto d'Ambra Ingioiellato"] = {
374516,
375710,
},
["Prisma della Proiezione"] = {
374518,
374957,
},
["Kill Credit: Shrub Pruned [DNT]"] = {
374520,
},
["Offerta in Gioielli"] = {
374522,
},
["Tramortimento Pungente"] = {
374523,
},
["Prisma Convergente"] = {
374525,
376088,
},
["[DNT] Channel the Earth Key Cancel"] = {
374527,
},
["Bifocali per Titoli"] = {
374530,
},
["Lente d'Ingrandimento per Mancini"] = {
374531,
},
["Lente d'Ingrandimento d'Onice Frammentato"] = {
374532,
},
["Focus Cromatico"] = {
374537,
},
["Trifocali per Clausole"] = {
374538,
},
["Amplificatore di Margini Magnifico"] = {
374540,
},
["Lenti d'Ingrandimento di Alexstraszite"] = {
374542,
},
["Scarica di Decadimento"] = {
374544,
},
["Visione della Sognatrice"] = {
374547,
},
["Gloria del Custode"] = {
374548,
},
["Premio del Custode della Terra"] = {
374549,
},
["Pazienza del Guardiano del Tempo"] = {
374550,
},
["Cuore del Drago Ingioiellato"] = {
374551,
},
["Armonia Elementale"] = {
374553,
},
["Energizzazione del Fuoco"] = {
374559,
374673,
403670,
406716,
},
["[DNT] Cancel All Channeled Spells"] = {
374560,
},
["Maestria delle Rune"] = {
374574,
374585,
},
["Fulmine del Globo"] = {
374575,
374620,
391265,
391267,
394719,
394723,
394726,
395345,
395376,
},
["Spell Effect - Thunderstorm - Cosmetic"] = {
374576,
},
["Sfarfallio Sfuggente"] = {
374578,
},
["Small Fire Area - Cosmetic"] = {
374580,
},
["Vigore della Forgia"] = {
374586,
374594,
374634,
374635,
374714,
374723,
},
["[DNT] Bound Shader"] = {
374589,
},
["Trascinamento Pesante"] = {
374599,
1263586,
},
["Castagna"] = {
374600,
},
["Spostamento di Irathion"] = {
374601,
},
["[DNT]Titan Keeper 2 Stun"] = {
374602,
},
["[DNT]Remove Keeper 2 Aura"] = {
374603,
},
["Diffusore per Fumo"] = {
374604,
},
["Permanent Feign Death (Burning)"] = {
374605,
},
["Calmato"] = {
374607,
},
["Channel: Fire Pillar (Small) [DNT]"] = {
374611,
421221,
},
["Burrasca Crescente"] = {
374616,
374617,
},
["Spaccatura della Tempesta"] = {
374621,
374622,
378859,
378860,
389870,
389873,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["Prospezione delle Isole dei Draghi"] = {
374627,
},
["Nebbia Congelata"] = {
374628,
},
["Creazione Calco della Tavoletta"] = {
374629,
},
["[DNT] Cross Over"] = {
374630,
},
["[DNT] Cancel All Convos"] = {
374636,
377968,
386442,
394610,
396426,
444813,
449243,
473049,
1233410,
1234089,
1238139,
1282239,
1282242,
1293566,
},
["Martello Fiammeggiante"] = {
374640,
374641,
},
["Trasformazione del Fuoco"] = {
374645,
},
["Trasformazione del Ghiaccio"] = {
374646,
},
["Trasformazione della Terra"] = {
374648,
},
["Trasformazione della Tempesta"] = {
374649,
},
["Raffica di Microspine"] = {
374650,
},
["Accecamento Nevoso"] = {
374658,
},
["Gingillo dello Stormo dei Draghi Rossi"] = {
374660,
},
["Gingillo dello Stormo dei Draghi di Bronzo"] = {
374661,
},
["Gingillo dello Stormo dei Draghi Verdi"] = {
374662,
},
["Gingillo dello Stormo dei Draghi Blu"] = {
374663,
},
["Summon Familiar Point 1 Q4"] = {
374664,
},
["Gingillo dello Stormo dei Draghi Neri"] = {
374666,
},
["Annientamento della Forza Impetuosa"] = {
374667,
374796,
381915,
381918,
},
["[DNT] Add to Scenario"] = {
374668,
},
["Liberazione Api!"] = {
374670,
374671,
},
["Near the Lake [DNT]"] = {
374672,
},
["Zorig Vede la Lancia"] = {
374676,
},
["Cancel Bee Release Aura [DNT]"] = {
374677,
},
["Selezione Definitiva"] = {
374680,
},
["Kill Credit: Wheel [DNT]"] = {
374682,
},
["Kill Credit: Weeds 01 [DNT]"] = {
374683,
},
["Kill Credit: Banner [DNT]"] = {
374684,
},
["Kill Credit: Fallen Leaves [DNT]"] = {
374685,
},
["Kill Credit: Repair Wagon [DNT]"] = {
374686,
},
["Perforazione Sismica"] = {
374687,
374689,
374691,
374693,
374694,
374696,
374705,
374707,
375453,
381638,
381639,
},
["Avanzamento Segrete di Pietragelida"] = {
374688,
},
["Froststone Vault OnAbandon"] = {
374690,
},
["Trasporto dal Santuario Ombroso al Bosco Antico"] = {
374692,
},
["Trasporto dal Bosco Antico al Santuario Ombroso"] = {
374695,
},
["Time Buddies! [DNT]"] = {
374697,
374698,
374700,
374827,
374828,
397067,
397068,
397070,
397072,
400056,
},
["Alla Guida di Aronus"] = {
374701,
},
["Annullamento Guida di Aronus"] = {
374702,
},
["Nope! [DNT]"] = {
374703,
},
["Focus Ardente"] = {
374704,
375055,
375056,
375558,
384019,
384047,
396332,
396445,
437458,
},
["Scarica Piretica"] = {
374706,
},
["Dragonriding: AdvFlyFlapUp [DNT]"] = {
374708,
},
["Saltalberi Perduto nel Tempo"] = {
374710,
},
["[DNT] Clear Fiery Focus"] = {
374712,
},
["Assalto al Cuore Migliorato"] = {
374717,
},
["Subduzione Fusa"] = {
374718,
374724,
},
["Urto Logorante"] = {
374720,
374727,
374729,
374731,
},
["Fortificazione del Sangue"] = {
374721,
},
["On Abandon Cleanup [DNT]"] = {
374725,
},
["Prevenzione della Scarica di Velocità"] = {
374726,
},
["RTC: Blowing the Dragon Horn"] = {
374728,
},
["Benedizione della Mangiatempeste"] = {
374730,
},
["Ragnatela dell'Annientamento"] = {
374732,
},
["Pistacchio"] = {
374734,
},
["Ossa Rinforzate"] = {
374737,
},
["Rilascio Rete Ampia"] = {
374738,
},
["Hunting Party 001 Aura"] = {
374740,
},
["Channel: Wind Orb (From Ground) [DNT]"] = {
374744,
},
["Fertile Soil Ping [DNT]"] = {
374746,
},
["Perseveranza della Spada d'Ebano"] = {
374747,
374748,
},
["[DNT] Net Visual"] = {
374749,
},
["On Fail, Reset Player [DNT]"] = {
374750,
},
["Spirito della Marea"] = {
374751,
},
["[DNT] Fish Caught Aura"] = {
374752,
390889,
},
["Draghetti Risvegliati"] = {
374754,
384346,
},
["Spirito di Polvere"] = {
374755,
},
["Bronze Beam on Soil [DNT]"] = {
374757,
},
["Ice Plow Visual"] = {
374758,
},
["Summon Soil Bunny [DNT]"] = {
374760,
},
["Beaver Setup [DNT]"] = {
374764,
},
["Teleport to Black Wagon Flight [DNT]"] = {
374766,
},
["Watering Soil Bunny [DNT]"] = {
374768,
},
["Channel: Wind Pillar/Tornado [DNT]"] = {
374770,
},
["Soil Bunny Becomes Plant [DNT]"] = {
374771,
420570,
},
["Scaglie Brillanti"] = {
374778,
},
["Barriera Primordiale"] = {
374779,
},
["Energizzazione del Ghiaccio"] = {
374781,
},
["Energizzazione della Terra"] = {
374782,
},
["10.0 Jewelcrafting Equipped Gem Tracker (DNT)"] = {
374783,
},
["Soil Bunny Growth [DNT]"] = {
374784,
},
["Soil Bunny Grows [DNT]"] = {
374785,
},
["[DNT] Flying Deathing - Wings"] = {
374786,
},
["Red Dragonflight WQ Complete [DNT]"] = {
374787,
},
["Assalto Infuso"] = {
374789,
375296,
375363,
},
["[DNT] Ordered Conversation Script"] = {
374791,
1255279,
1287022,
},
["First Anchor Conversation"] = {
374793,
},
["Second Anchor Conversation"] = {
374794,
},
["Third Anchor Conversation"] = {
374795,
},
["Obiettivi Bonus di Caccia Concessi"] = {
374800,
},
["Kill Credit - Seeds Planted [DNT]"] = {
374801,
},
["Summon Familiar Point 1 Q5"] = {
374802,
},
["[DNT] Aggro Tarasek"] = {
374804,
},
["Attaccami!"] = {
374805,
},
["[DNT] Start Gleamlet Story"] = {
374807,
},
["[DNT] Start Gleamfisher Story"] = {
374808,
},
["[DNT] Kill Credit - Locus Found"] = {
374815,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["Richiamo dello Zefiro"] = {
374823,
374852,
374853,
},
["Bombardamento di Vento"] = {
374824,
374829,
374831,
},
["Vaeros Carrying Whelp [DNT]"] = {
374830,
},
["Malfunzionamento Geoscansionatore"] = {
374833,
},
["[DNT] Send Conditioned Event"] = {
374834,
392373,
392379,
},
["Evocazione: Avvoltoio Addomesticato"] = {
374835,
400575,
},
["Spirito Infiammato"] = {
374840,
},
["[DNT] RIVER RAPIDS RIDE: Boat Animation"] = {
374848,
},
["[DND] Water Elemental Channel"] = {
374850,
},
["Summon Vulture [DNT]"] = {
374851,
},
["[DNT] Grove Defense Conversation"] = {
374857,
},
["[DNT]Titan Lightball Deactivated Aura"] = {
374858,
},
["Cambiamento Primordiale"] = {
374861,
},
["Carica della Forza Impetuosa"] = {
374863,
374890,
},
["Rottura Primordiale"] = {
374864,
},
["Azzeramento Giocatore"] = {
374866,
},
["Ride with Gerithus Cover Spell [DNT]"] = {
374867,
385319,
},
["Evocazione: Veicolo Gerithus"] = {
374869,
385318,
},
["Forza Lancio Controllo Diga del Castoro"] = {
374870,
},
["Skip Race Quest [dnt]"] = {
374871,
374904,
374905,
374910,
},
["[DND] Summon Mini-Boss Water 01"] = {
374877,
},
["[DND] Summon Mini-Boss Earth 01"] = {
374878,
},
["[DND] Summon Mini-Boss Fire 01"] = {
374879,
},
["[DND] Summon Mini-Boss Branching"] = {
374880,
},
["Dominio della Fiamma"] = {
374881,
396056,
396062,
396105,
396106,
},
["Missile del Castoro"] = {
374882,
},
["Spirito della Burrasca"] = {
374883,
},
["Orsacchiottino"] = {
374887,
},
["Baffuk"] = {
374889,
},
["Evocazione: Veicolo Merithra"] = {
374891,
},
["Beni Più che Preziosi"] = {
374893,
},
["Amio"] = {
374895,
},
["Intermezzo 01"] = {
374897,
},
["[DNT] AI Cast"] = {
374899,
403885,
403892,
403901,
403904,
404704,
422991,
450367,
474495,
1235046,
},
["Microscarica"] = {
374900,
374911,
388782,
},
["[DNT]Reactivate Titan Lightball"] = {
374903,
},
["Dominio della Tempesta"] = {
374918,
396076,
396077,
396111,
396113,
},
["[DNT] Kill Credit: Totem Placed"] = {
374919,
},
["[DNT] Return Artifact"] = {
374920,
},
["Trascinamento Arpione"] = {
374924,
1263604,
},
["Impostazione Mappa Chiave del Potere: Darsena di Ferro"] = {
374925,
},
["Impostazione Mappa Chiave del Potere: Deposito del Frecciacupa"] = {
374926,
},
["Lunghezza Corda dell'Arpione"] = {
374928,
1263677,
},
["Incarnazione Fiammeggiante"] = {
374929,
374930,
374931,
427948,
427957,
427960,
},
["Esclusione Incarnazione Fiammante"] = {
374932,
},
["Incarnazione Congelata"] = {
374933,
374934,
374935,
},
["Esclusione Incarnazione Congelata"] = {
374936,
},
["Incarnazione Tettonica"] = {
374937,
374938,
374939,
},
["Esclusione Incarnazione Tettonica"] = {
374940,
},
["Incarnazione Tonante"] = {
374941,
374942,
374943,
},
["Esclusione Incarnazione Tonante"] = {
374944,
},
["Guadagni Primordiali"] = {
374945,
395009,
},
["Nemici di Supporto dell'Intermezzo Rimossi"] = {
374946,
374947,
},
["Salto al Centro"] = {
374948,
423676,
},
["Intermezzo 02"] = {
374949,
},
["[DNT] Summon Scaleguard"] = {
374950,
397745,
},
["Risposta del Pesce"] = {
374952,
},
["Egg Wagon Encounter 01 Completed [DNT]"] = {
374955,
},
["Egg Wagon Encounter 02 Completed [DNT]"] = {
374956,
},
["Scudo di Sabellian"] = {
374958,
},
["Proiezione Prismatica"] = {
374959,
},
["Channel: Wind to Target (Orb) [DNT]"] = {
374960,
},
["[DNT] Dummy Dest Select"] = {
374964,
408076,
},
["Channel: Wind Orb Move to Target [DNT]"] = {
374965,
},
["Allontanamento del Pesce"] = {
374967,
386349,
},
["Spirale Temporale"] = {
374968,
375226,
375229,
375230,
375234,
375238,
375240,
375252,
375253,
375254,
375255,
375256,
375257,
375258,
},
["Tempesta della Forgia"] = {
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
["[DNT] Periodic Summon Attackers"] = {
374972,
374973,
374974,
374976,
},
["Hunting Party 001 Phase Aura"] = {
374975,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["[DNT] Ohn'ahra Ritual"] = {
374984,
374987,
374988,
374995,
374996,
},
["Channel: Wind to Target (Chest to Chest) [DNT]"] = {
374985,
},
["Serratura Temporale Bronzea"] = {
374990,
375012,
},
["Viaggio Appena Finito"] = {
374991,
},
["[DNT] Q2ABC Accept Conversation"] = {
374992,
429800,
},
["Furia della Forgia"] = {
374993,
376043,
376089,
376090,
376124,
376125,
376157,
},
["Ritorno di Bronzo"] = {
374994,
375585,
},
["Impaled Furbolg Visual (DNT)"] = {
374997,
},
["Signor Nota"] = {
374998,
},
["[DNT] Trigger Seshteng Clone"] = {
374999,
},
["Arcane Tome Trigger"] = {
375000,
},
["Dialogo Emote"] = {
375002,
},
["Arcane Protector Knockback [DNT]"] = {
375004,
},
["[DNT] Hold Fish Bag"] = {
375006,
},
["[DNT] Energy Controller"] = {
375013,
376225,
387658,
420044,
421449,
436590,
442516,
471505,
474349,
1217202,
1219441,
1225414,
1239034,
1246122,
1257203,
1257511,
1257527,
1290425,
},
["Channel: Earthquake Punch [DNT]"] = {
375014,
},
["Via del Fulmine"] = {
375016,
375018,
375020,
375022,
379050,
},
["Colpo del Terremoto"] = {
375017,
},
["Jeweler's Specs T2 Test"] = {
375023,
},
["Permanent Feign Death (Impaled)"] = {
375026,
},
["Summon: Egg Wagon [DNT]"] = {
375028,
},
["Channel: Earthquake Tremors [DNT]"] = {
375029,
},
["[DNT] Absorbing Boon"] = {
375030,
},
["Summon Random Gem (DNT)"] = {
375031,
},
["Assalto di Kurog"] = {
375032,
},
["Scorta del Carro"] = {
375034,
},
["Fiamma Fantasma"] = {
375035,
},
["Tomo Turbato"] = {
375036,
},
["[DNT] Imbu Headdress"] = {
375037,
},
["Make Sabellian Guardian Cast Shield [DNT]"] = {
375038,
},
["Dragon Shovel Long [DNT]"] = {
375039,
},
["Make Sabellian Guardian Stop Shield [DNT]"] = {
375040,
},
["Dragonspawn Herbalism Straw Hat [DNT]"] = {
375042,
381260,
},
["Rosapiuma"] = {
375043,
},
["Bunbo"] = {
375045,
},
["Sciattino"] = {
375047,
},
["Lancio del Corno"] = {
375058,
},
["End Event [DNT]"] = {
375062,
392062,
},
["Occhiali da Sole \"con Strass\""] = {
375063,
},
["Lancio Magma"] = {
375064,
375067,
375068,
375071,
384250,
384253,
422699,
},
["Tuskarr Carry Wood [DNT]"] = {
375070,
},
["[DNT]Water Elemental Beam"] = {
375073,
},
["Piccolo Progresso nella Caccia dei Centauri"] = {
375077,
},
["Chiave della Barriera della Cripta"] = {
375078,
},
["Furia Turbinante"] = {
375079,
375080,
},
["[DNT]Water Elemental Area Trigger Visuals"] = {
375081,
},
["Ragnetto"] = {
375083,
452226,
},
["Alacinerea"] = {
375085,
},
["Rabbia del Drago"] = {
375087,
375088,
},
["Gerald"] = {
375089,
},
["Iggy"] = {
375090,
408961,
},
["Cosmetic - Love - Mini Heart"] = {
375093,
1304236,
},
["Strappo Tendini"] = {
375094,
},
["Balestra di Ossabattute"] = {
375102,
},
["Stivali di Cuoio del Pioniere"] = {
375103,
},
["Polsiere Foderate di Cuoio del Pioniere"] = {
375104,
},
["Giubba di Cuoio del Pioniere"] = {
375105,
},
["Stivali di Scaglie dell'Apripista"] = {
375106,
},
["Bracciali di Scaglie dell'Apripista"] = {
375107,
},
["Giubba di Scaglie dell'Apripista"] = {
375108,
},
["Corazza Vincolata alla Vita"] = {
375109,
},
["Stivali Vincolati alla Vita"] = {
375110,
},
["Guanti Vincolati alla Vita"] = {
375111,
},
["Cappello Vincolato alla Vita"] = {
375112,
},
["Calzoni Vincolati alla Vita"] = {
375113,
},
["Spalletti Vincolati alla Vita"] = {
375114,
},
["Cintura Vincolata alla Vita"] = {
375115,
},
["Manette Vincolate alla Vita"] = {
375116,
},
["Cotta di Maglia Toccata dalla Fiamma"] = {
375117,
},
["Stivaletti Toccati dalla Fiamma"] = {
375118,
},
["Guardamani Foderati Toccati dalla Fiamma"] = {
375119,
},
["Elmetto Toccato dalla Fiamma"] = {
375120,
},
["Gambali Foderati Toccati dalle Fiamme"] = {
375121,
},
["Guardaspalle Toccati dalla Fiamma"] = {
375122,
},
["Catenina Toccata dalla Fiamma"] = {
375123,
},
["Polsiere Toccate dalla Fiamma"] = {
375124,
},
["Arco dei Cacciatori di Draghi"] = {
375125,
},
["Maschera Resiliente del Combattente Cremisi"] = {
375126,
},
["Corazza Resiliente del Combattente Cremisi"] = {
375127,
},
["Calzoni Resilienti del Combattente Cremisi"] = {
375128,
},
["Spalletti Resilienti del Combattente Cremisi"] = {
375129,
},
["Guanti Resilienti del Combattente Cremisi"] = {
375130,
},
["Stivali Resilienti del Combattente Cremisi"] = {
375131,
},
["Bracciali Leggeri Resilienti del Combattente Cremisi"] = {
375132,
},
["Cintura Resiliente del Combattente Cremisi"] = {
375133,
},
["Copricapo Adamantino del Combattente Cremisi"] = {
375134,
},
["Cotta di Maglia Adamantina del Combattente Cremisi"] = {
375135,
},
["Gambiere Adamantine del Combattente Cremisi"] = {
375136,
},
["Spalline Adamantine del Combattente Cremisi"] = {
375137,
},
["Guanti Lunghi Adamantini del Combattente Cremisi"] = {
375138,
},
["Stivaletti Adamantini del Combattente Cremisi"] = {
375139,
},
["Polsiere Adamantine del Combattente Cremisi"] = {
375140,
},
["Cinturone Adamantino del Combattente Cremisi"] = {
375141,
},
["Stivali dell'Espulsione Viscida"] = {
375142,
},
["Calzari della Spina Tossica"] = {
375143,
},
["Mantello di Pelliccia Calda degli Alleati"] = {
375144,
},
["Bracciali Leggeri del Vecchio Spirito"] = {
375145,
},
["Guanti per le Palle di Neve"] = {
375146,
},
["Cinta con Ninnoli Spirituali"] = {
375147,
},
["Cappuccio dello Spirito Impetuoso"] = {
375148,
},
["Calzari Impetuosi dell'Indennità"] = {
375149,
},
["Stivalacci Intrisi di Veleno"] = {
375150,
},
["Stivaletti Rocciosi Acidi"] = {
375151,
},
["Lazo dello Spirito Selvatico"] = {
375152,
},
["Sgocciolatori di Rugiada dell'Antenato"] = {
375153,
},
["Paramani per Redini di Scaglie"] = {
375154,
},
["Stivali dell'Indulto Impetuosi"] = {
375155,
},
["Cimiero Protettivo Impetuoso"] = {
375156,
},
["Gambali Foderati della Khan Sansok degli Alleati"] = {
375157,
},
["Ornamenti con Zanne"] = {
375159,
377708,
},
["Toppa per Armatura Intossicata"] = {
375160,
},
["Potenziamento d'Armatura Congelato"] = {
375161,
},
["Potenziamento d'Armatura Feroce"] = {
375162,
},
["Potenziamento d'Armatura Rinforzato"] = {
375164,
},
["Tamburi Vincolati di Cuoio"] = {
375168,
},
["Tenda degli Gnoll"] = {
375171,
381318,
},
["Poltrona a Sacco dei Tuskarr"] = {
375172,
376751,
},
["Pelle Petrosa"] = {
375173,
},
["Pelle Rigogliosa"] = {
375174,
},
["Pelle Impetuosa"] = {
375176,
},
["Scaglie Terrigene"] = {
375178,
},
["Scaglie Gelide"] = {
375179,
},
["Scaglie Impetuose"] = {
375180,
},
["Cestino di Fiori"] = {
375181,
},
["Zaino Durevole"] = {
375182,
},
["Cappello dello Scuoiatore"] = {
375183,
1237569,
},
["Insegna del Gioielliere"] = {
375184,
},
["Guanti Protettivi"] = {
375185,
},
["Camice Resiliente"] = {
375186,
},
["Grembiule da Forgiatura"] = {
375187,
},
["Cappello dell'Alchimista"] = {
375188,
},
["Zaino di Fiori di Sontuoso"] = {
375189,
},
["Zaino Rinforzato"] = {
375190,
},
["Cappello dello Scuoiatore Esperto"] = {
375191,
},
["Copricapo Risplendente"] = {
375192,
},
["Guanti a Prova di Folgore"] = {
375193,
},
["Camice Capolavoro"] = {
375194,
},
["Grembiule a Prova di Fiamma"] = {
375195,
},
["Cappello dell'Alchimista Esperto"] = {
375196,
},
["Copricapo Sfolgorante"] = {
375197,
377075,
377079,
381424,
},
["Tomo della Radice Avvizzita"] = {
375199,
},
["Squarcio d'Artiglio"] = {
375201,
454613,
},
["[DNT] Fish Storytime Choice"] = {
375203,
},
["Magma Liquido Caldo"] = {
375204,
},
["[DNT]Transform Water Elementals"] = {
375206,
},
["Elemental Stomp - Jump Land"] = {
375207,
382806,
},
["Protezione del Lancio Magma"] = {
375210,
},
["Grido Stridente"] = {
375216,
},
["[DNT]Water Walk Draenor Water Elementals"] = {
375217,
},
["Attacco di Nokhud"] = {
375221,
},
["Petalo"] = {
375223,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["Send Event Credit Large"] = {
375225,
},
["[DND] Earth Elemental Channel"] = {
375231,
},
["Elementi Dormienti"] = {
375233,
},
["Salamantera Perduta nel Tempo"] = {
375235,
},
["Legami Arcani"] = {
375237,
392337,
},
["[DNT] Close Rift"] = {
375239,
435396,
},
["Salamantera Rosa"] = {
375242,
},
["Distributrice Automatica v6"] = {
375246,
},
["Essenza del Decadimento"] = {
375259,
},
["Materializzazione Fiamma"] = {
375265,
},
["Pilota"] = {
375266,
},
["Lucidamento Guardia del Santuario di Rubino"] = {
375269,
},
["Send Event - Bait"] = {
375271,
},
["Polished! [DNT]"] = {
375277,
425224,
},
["Fuoco di Cannone Rovente"] = {
375279,
375280,
375281,
375282,
375283,
375286,
},
["Uccisione Agnello Perduto"] = {
375284,
},
["Fireball (TEST) - ML"] = {
375287,
},
["[DNT]Water Elemental Beam Aura Cancel"] = {
375288,
},
["Punta Incisa"] = {
375289,
375293,
},
["[DNT] Summon Deep Wyrm"] = {
375294,
},
["Fiasca d'Acqua"] = {
375295,
},
["Zaino Alato dei Grinfianera"] = {
375298,
},
["Catena dello Scrigno del Custode della Terra"] = {
375300,
375301,
375304,
375305,
376895,
393152,
},
["Soffio Impetuoso"] = {
375303,
375307,
375348,
375349,
376580,
377179,
377180,
384997,
},
["[DNT] Ping RP"] = {
375308,
375862,
},
["Anatroccolo di Germano Reale"] = {
375312,
},
["Fishing (Mechagon Pole + Azsuna Bobber) [DNT]"] = {
375314,
},
["[DNT] On Abandon, Reset"] = {
375315,
375334,
1220792,
},
["Calore Fumante"] = {
375317,
},
["Anatrobot"] = {
375321,
382332,
},
["[DNT] Burst!"] = {
375325,
},
["Scrigno del Custode della Terra"] = {
375326,
393221,
393252,
},
["Soffio Tettonico"] = {
375327,
375341,
376677,
},
["[DNT] Empty Energy"] = {
375328,
},
["Canalizzazione del Vento"] = {
375329,
398628,
398748,
},
["Lazo Elementale - Fiamma Potenziata"] = {
375335,
},
["Anatroccolo Perduto nel Tempo"] = {
375336,
},
["[DNT] Ping Rymek"] = {
375340,
},
["Lazo Elementale - Aria Potenziata"] = {
375342,
},
["Lazo Elementale - Gelo Potenziato"] = {
375343,
},
["Anatra Viridescente"] = {
375344,
},
["Lazo Elementale - Terra Potenziata"] = {
375345,
},
["Soffio Oceanico"] = {
375351,
375353,
376670,
456135,
456136,
},
["[DNT] Kill the Wind"] = {
375354,
},
["Anatra Perduta nel Tempo"] = {
375355,
},
["Pietra del Ritorno dei Viaggiatori nel Tempo"] = {
375357,
},
["Decadimento"] = {
375360,
376140,
378060,
383173,
383358,
1284531,
1284638,
},
["[DNT] Generic Sound Squisher - Creature Crusher"] = {
375362,
},
["[DNT] Generic Sound Squisher - Waterfall Silencer"] = {
375364,
},
["Rigenesi"] = {
375365,
383191,
},
["[DNT] Instant Transform"] = {
375367,
},
["Cosmetic - Invisibility - Naleidea Clone 4 Ready1H Breakable (Out of Combat)"] = {
375368,
},
["Anello Cambiacolore delle Meraviglie"] = {
375369,
},
["Move On [DNT]"] = {
375371,
},
["Runa del Tuono"] = {
375373,
},
["Nostalgia"] = {
375374,
},
["Attivazione Rune"] = {
375375,
},
["Reggizoccolo"] = {
375378,
},
["Fumo di Carbone"] = {
375380,
},
["Kit Medico"] = {
375381,
},
["Kill credit: Ch 03 - 06 -  Funeral Offering"] = {
375382,
},
["[DNT] Ping Murloc"] = {
375383,
},
["[DNT] Hourglass Beam"] = {
375386,
},
["Lancia di Scisto"] = {
375387,
},
["Flusso Pulsante"] = {
375388,
375389,
},
["Strappamento Erbacce"] = {
375390,
375531,
375532,
415165,
452941,
462611,
},
["Nevicata"] = {
375391,
},
["Pulling Weeds [DNT]"] = {
375392,
415162,
453418,
1270896,
},
["Cuore del Fuoco Inestinguibile"] = {
375393,
},
["Meravigliosamente Inattivo"] = {
375394,
},
["Scintilla del Fuoco Inestinguibile"] = {
375395,
375396,
},
["Riarmo Rapido"] = {
375398,
},
["Temerario"] = {
375399,
},
["[DNT] - Invisible Suicide - Part 1"] = {
375400,
},
["Avventuroso"] = {
375402,
},
["Look for Things [DNT]"] = {
375404,
},
["[DNT] - Invisible Suicide - Part 2"] = {
375405,
},
["Baluardo d'Ossidiana"] = {
375406,
},
["Difesa Pronta"] = {
375407,
},
["[DNT] Summon Ysera"] = {
375410,
},
["Nidificatore Piumanera"] = {
375413,
},
["Turbinacqua"] = {
375414,
},
["10.0 Thaldraszus - Main - Ch05 - Race - Speed bump LARGER - KRB"] = {
375415,
},
["Scheggiatronchi"] = {
375420,
},
["Runa del Gelo"] = {
375421,
},
["Zampatonante"] = {
375423,
},
["[DNT] Spawn Lasher"] = {
375425,
},
["Soffio della Vita"] = {
375426,
375427,
375523,
375743,
386927,
},
["Evocazione: Shiv Frizzaschemi"] = {
375440,
375442,
},
["Martello Carico di Magma"] = {
375444,
},
["Piumachiara"] = {
375448,
},
["Evocazione: Whimsey Trinciaviti"] = {
375454,
375456,
},
["Impeto Raggelante"] = {
375457,
375458,
},
["Magma Viscoso"] = {
375460,
},
["zOld - [PH] White Woodpecker (REUSE)"] = {
375464,
},
["Offerta di Sansok"] = {
375466,
},
["Disturbato"] = {
375467,
375474,
1287574,
},
["Offerta della Khanam Matra"] = {
375470,
},
["Globo di Magma"] = {
375471,
375483,
375489,
},
["Offerta di Tigari"] = {
375472,
},
["Dentelegno Nuotatore"] = {
375473,
},
["Lampofiamme Cauterizzanti"] = {
375485,
375487,
},
["Portale di Bronzo"] = {
375488,
},
["Somnius"] = {
375496,
414994,
},
["Venti Incantati"] = {
375497,
},
["Castor"] = {
375499,
},
["Sentinella delle Fiamme"] = {
375503,
375575,
375578,
},
["Richiamo Prole Tempestosa"] = {
375504,
},
["[DND] Create Area Trigger - Fire in the skies"] = {
375505,
},
["Ruggito dell'Euforia"] = {
375507,
375508,
},
["Emmah"] = {
375511,
},
["Evocazione: Snoozy"] = {
375512,
376779,
},
["Evocazione: Cranky Torcirebus"] = {
375513,
376026,
},
["Evocazione: Maddoc Cucicarne"] = {
375515,
375516,
},
["Volo Esteso"] = {
375517,
},
["Kill Credit: Weeds 02 [DNT]"] = {
375518,
},
["Kill Credit: Weeds 03 [DNT]"] = {
375519,
},
["[DNT] Ping Dragons"] = {
375526,
},
["Forgiatore delle Montagne"] = {
375528,
},
["[DNT]Primalist Water Sphere FX"] = {
375530,
},
["Speed 1 [DNT]"] = {
375533,
},
["Patos"] = {
375536,
},
["[DNT] Channel: Water to Target"] = {
375540,
},
["Esuberanza"] = {
375542,
},
["Resistenza Intrinseca"] = {
375544,
387227,
},
["Speed 2 [DNT]"] = {
375545,
},
["Speed 3 [DNT]"] = {
375546,
},
["Speed 4 [DNT]"] = {
375548,
},
["[DNT]Bunny Dummy Cave Aura"] = {
375552,
},
["Berillomanto"] = {
375553,
},
["Totem della Tempesta di Vento"] = {
375555,
375559,
375571,
},
["Crescita Lussureggiante"] = {
375561,
},
["Impaled by Djaradin Spear [DNT]"] = {
375563,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["Puledro Vorquin Perduto nel Tempo"] = {
375567,
},
["Lancio Rastrello"] = {
375570,
},
["Scivolosa!"] = {
375572,
},
["Foci di Vita"] = {
375574,
},
["Vapore Ribollente"] = {
375579,
},
["Contusione dello Zefiro"] = {
375580,
376099,
376106,
376107,
376109,
376111,
376114,
389790,
390136,
},
["Portale dell'Infinito"] = {
375584,
375588,
1233091,
1233092,
1256360,
},
["Dragonriding: AdvFlyLeft [DNT]"] = {
375586,
},
["Protezione di Vapore"] = {
375587,
375594,
},
["[DNT] Rescuing Lukh"] = {
375589,
},
["Piano di Lava"] = {
375590,
375592,
375612,
404950,
452475,
452476,
462441,
},
["Scarica di Linfa"] = {
375591,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["Crescita Erratica"] = {
375596,
375602,
375606,
},
["Tormenta Pesante"] = {
375599,
375621,
376671,
},
["Pallibrius"] = {
375600,
414979,
},
["Magia Blu Ribollente"] = {
375607,
},
["Evocazione: Piano di Lava"] = {
375611,
445905,
},
["Focus Congelato"] = {
375617,
},
["Carica Ionizzante"] = {
375620,
375630,
375631,
375634,
375637,
376581,
381401,
},
["Egg Wagon Dies [DNT]"] = {
375623,
},
["Gain Egg Wagon Death Area Trigger [DNT]"] = {
375624,
},
["Globi delle Fiamme"] = {
375632,
410542,
429875,
},
["[PH] Orb Spell"] = {
375635,
375640,
375641,
375643,
},
["Egg Wagon Death Ping [DNT]"] = {
375639,
},
["Kobaldt"] = {
375642,
},
["[PH] Brown Flowered Porcupine"] = {
375644,
},
["Sabbie Fluttuanti"] = {
375646,
},
["Eruzione Selvaggia"] = {
375647,
375650,
375652,
412413,
412417,
412419,
},
["Sabbie Potenzianti"] = {
375648,
375651,
},
["Terreno Infuso"] = {
375649,
},
["Scossa Statica"] = {
375653,
375715,
381614,
467297,
471089,
1219041,
1246222,
1280960,
},
["Flying Creatures: FlySitGroundDown  [DNT]"] = {
375658,
},
["On Start [DNT]"] = {
375661,
395850,
},
["Egg Wagon Death Insurance Ping [DNT]"] = {
375662,
},
["Dragonriding: Settle (One-Shot) [DNT]"] = {
375663,
},
["[DNT] Ezrigeth Personal Phase"] = {
375665,
},
["Dragonriding : FlyToGroundSettle [DNT]"] = {
375666,
},
["Gnoll 01 Hit [DNT]"] = {
375667,
},
["Gnoll 02 Hit [DNT]"] = {
375668,
},
["[DND] Create Area Trigger - Turret"] = {
375669,
},
["Catena di Ghiaccio"] = {
375671,
},
["Gnoll 03 Hit [DNT]"] = {
375673,
},
["Sneaky Phial Duration Enforcer (DNT)"] = {
375674,
},
["[DNT] Cancel Personal Phase"] = {
375675,
},
["Invio Famiglio"] = {
375676,
},
["On Ready[DNT]"] = {
375677,
},
["Remove all Debuffs [DNT]"] = {
375678,
},
["Read Magical Tome(01) (ChannelDirected) [DNT]"] = {
375679,
},
["Applicazione Barattolo di Spezie"] = {
375680,
375681,
375723,
},
["Explorers Wagon Loaded with Dragon Crate [DNT]"] = {
375682,
},
["Tempesta Suprema"] = {
375683,
388650,
},
["Magia Cauterizzante"] = {
375684,
},
["Generic Cast Bronze Magic[DNT]"] = {
375688,
434527,
},
["Event Conversation"] = {
375692,
375693,
375741,
375745,
376916,
376919,
376985,
376986,
},
["Ferocia della Tempesta"] = {
375694,
},
["[DNT] Lukh visibility"] = {
375695,
},
["Player Condition Test Aura [DNT]"] = {
375696,
},
["[DND] Fire Elemental Channel"] = {
375697,
},
["Venti Ustionanti"] = {
375703,
},
["Kurog Evoca la Tempesta"] = {
375704,
},
["Spyragos"] = {
375707,
},
["Prole Tempestosa Primordiale"] = {
375713,
},
["Battlefield - While Running In [DNT]"] = {
375720,
},
["Detonazione dell'Essenza Azzurra"] = {
375721,
},
["Tornado Furente"] = {
375730,
375752,
375770,
376176,
},
["Raffinamento Pelli - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
375731,
440929,
},
["Rituale di Stasi"] = {
375732,
375738,
},
["Lancia Benedetta dal Vento"] = {
375734,
},
["[DNT] Create Healing Trigger"] = {
375735,
},
["[DNT] Create Debuff Trigger"] = {
375737,
},
["(Cosmetic) Blazing Hammer"] = {
375739,
375742,
},
["[DNT] Breath of Life"] = {
375744,
},
["[DNT] Summon Healing Bunny"] = {
375746,
},
["(Cosmetic) Might of the Forge"] = {
375747,
375755,
},
["Fumi del Calderone"] = {
375753,
391427,
},
["Trappola per Mammut"] = {
375754,
375803,
},
["Vastità dell'Eternità"] = {
375757,
},
["[DNT] Summon Debuff Bunny"] = {
375758,
},
["Martello di Legno degli Gnoll"] = {
375759,
},
["[DNT] Breath of Death"] = {
375760,
},
["[DNT] Periodic Breath of Life"] = {
375761,
},
["[DNT] Periodic Breath of Death"] = {
375762,
},
["Raffinamento Pelli - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
375763,
440934,
},
["Applicazione Cestino di Spezie"] = {
375764,
375765,
375766,
},
["Applicazione Calderone di Spezie"] = {
375769,
375771,
375774,
},
["Esca per Sgombro Panzascaglia"] = {
375773,
375779,
},
["[DNT] Strafe Test"] = {
375775,
},
["Causalità"] = {
375777,
},
["Esca per Piranha Millemorsi"] = {
375781,
375782,
},
["Fonte di Magia"] = {
375783,
408083,
411212,
},
["Esca per Testa di Drago Temporale"] = {
375784,
375786,
},
["Esca per Pesce Scorpione Ceruleo"] = {
375785,
375787,
},
["Conversation: Left A [DNT]"] = {
375788,
},
["Conversation: Left B [DNT]"] = {
375790,
},
["Despawn Summons - quest abandon spell [DNT]"] = {
375791,
},
["Presenza Tonante"] = {
375792,
396232,
396233,
},
["Essenza di Sabbia"] = {
375793,
},
["Tonico degli Shikaar"] = {
375794,
},
["Talismano con Piuma d'Aquila"] = {
375795,
},
["Animosità"] = {
375797,
},
["Conversation: Right [DNT]"] = {
375800,
},
["Channel: Carry Raw Meat [DNT]"] = {
375804,
408191,
},
["Cosmetic Timer Overhead"] = {
375807,
},
["Channel: Carry Cooked Meat [DNT]"] = {
375808,
424013,
},
["Vincolo della Custode della Progenie"] = {
375809,
396175,
396177,
},
["Channel: Carry Dead Drakonid [DNT]"] = {
375811,
},
["[DNT] Summon tuskarr Warrior"] = {
375814,
},
["Minaccia dei Dragoidi"] = {
375815,
},
["[DNT] Summon Tuskarr Warrior"] = {
375816,
},
["[DNT] Channel: Water Orb"] = {
375818,
},
["Conversation: Wrathion Leaves [DNT]"] = {
375822,
},
["Custode della Progenie"] = {
375823,
376733,
376995,
381429,
381431,
398953,
398975,
398976,
399976,
399977,
399978,
399989,
399992,
399994,
399995,
399996,
399997,
399998,
399999,
400001,
400002,
400003,
400005,
400041,
400042,
400044,
400045,
400211,
400212,
400213,
400214,
400216,
400545,
},
["Presenza Frantumante"] = {
375824,
396220,
396222,
},
["Djaradin Execute [DNT]"] = {
375826,
},
["Presenza Pustolosa"] = {
375828,
396197,
396201,
},
["Rabbia della Custode della Stirpe"] = {
375829,
},
["Eruzione d'Emergenza"] = {
375830,
375847,
375848,
375850,
375851,
},
["Granbastone della Custode della Progenie"] = {
375832,
375834,
375842,
375843,
375946,
379416,
380175,
380178,
380488,
381354,
392310,
},
["Carry Black Dragon Eggs [DNT]"] = {
375833,
},
["Execute Flavor Trigger [DNT]"] = {
375836,
},
["Pustola Rovente"] = {
375838,
375840,
375841,
},
["Lapis Cristallino"] = {
375845,
},
["[DNT]Mara Channel"] = {
375849,
},
["Channel: Carry Dragon Crystal [DNT]"] = {
375853,
},
["[DNT] Throw Chakram"] = {
375854,
},
["Vaso d'Insetti di Keshki"] = {
375855,
},
["[DNT] Conjure Sun Orb"] = {
375856,
},
["Channel: Throw Dragon Crystal [DNT]"] = {
375857,
},
["Kill Credit: Weapons [DNT]"] = {
375859,
},
["[DNT] Channel: Earth (ChannelCastOmni)"] = {
375861,
},
["Granbastone del Focus"] = {
375863,
381447,
1226487,
},
["Start RP [DNT]"] = {
375866,
399050,
403718,
418768,
422482,
422496,
423893,
},
["Pietrartigli Letali"] = {
375870,
378783,
378784,
380180,
},
["Furia della Custode della Progenie"] = {
375879,
},
["[DNT] Generic Sound Squisher - Wind Silencer"] = {
375880,
},
["Ira del Granbastone"] = {
375882,
375883,
375889,
390710,
398443,
},
["Consapevolezza d'Ombra"] = {
375888,
375981,
1287613,
},
["[DNT] Throw Meat"] = {
375895,
375897,
},
["[DNT]Cancel Mara's Beam"] = {
375896,
},
["Getto di Fuoco"] = {
375898,
375899,
375934,
376248,
378130,
378131,
378132,
},
["Azzeramento Obiettivi Bonus"] = {
375900,
},
["Salva Scenario"] = {
375906,
},
["Piccola Ko"] = {
375910,
384679,
},
["Mappa del Tesoro: Sponde del Risveglio"] = {
375918,
},
["Mappa del Tesoro: Thaldraszus"] = {
375920,
387040,
},
["Piccola Ko Cavalcabile"] = {
375921,
},
["Removing Egg [DNT]"] = {
375925,
},
["Mappa del Tesoro: Vastità Azzurra"] = {
375926,
},
["Riduzione Nascosta"] = {
375930,
412585,
412586,
},
["Feromoni Imbottigliati"] = {
375935,
383128,
},
["[DNT] Channel Water: Pylon"] = {
375940,
},
["Channel: Lava Beam [DNT]"] = {
375941,
},
["Decaduto"] = {
375942,
376227,
},
["Carica Incornante"] = {
375944,
375945,
},
["Impeto Glaciale"] = {
375951,
375952,
375954,
386559,
386562,
386612,
395426,
454668,
454671,
},
["Colpo di Torretta"] = {
375959,
375975,
375977,
},
["Lava Trail [DNT]"] = {
375960,
},
["Tigre dai Denti a Sciabola dello Scenario"] = {
375966,
},
["Cornolesto dello Scenario"] = {
375980,
},
["[DNT]Visual"] = {
375987,
1264324,
},
["Spazzata Sicura"] = {
375988,
},
["Richiamo di Merithra"] = {
375992,
376006,
376011,
},
["Semi Incantati"] = {
375993,
376004,
376005,
376007,
376010,
376012,
},
["Terrore Inferiore"] = {
375997,
375998,
},
["Frenesia Inferiore"] = {
375999,
376000,
},
["[DNT] Kill Credit (Eager)"] = {
376001,
},
["Rianimazione Compagno"] = {
376002,
},
["Totem Binding Eagle [DNT]"] = {
376009,
},
["Incubazione Rapida"] = {
376016,
376073,
376074,
376077,
376160,
376198,
376214,
376255,
376256,
376592,
376599,
380181,
},
["[DNT] Boss Ward - Apply Max Stacks"] = {
376017,
},
["Evocazione: Khanam Matra"] = {
376018,
376019,
376294,
390809,
390811,
},
["End RTC: Ruby Oathstone [DNT]"] = {
376021,
},
["Start RTC: Raszageth Arrival [DNT]"] = {
376022,
},
["Start RTC: Ruby Oathstone [DNT]"] = {
376023,
},
["Rivitalizzazione Rossa"] = {
376024,
},
["Evocazione: Itchy Sprizzabolle"] = {
376025,
376028,
},
["Volo Dinamico"] = {
376027,
406095,
415581,
445964,
459188,
1227904,
},
["Avatar della Tempesta"] = {
376030,
376033,
437134,
},
["Rapporto di Belika"] = {
376040,
},
["[DNT]Water Elemental Channel"] = {
376057,
},
["Demonio del Vento Evocato"] = {
376064,
},
["Raven Transform [DNT]"] = {
376065,
},
["Colpo della Tempesta"] = {
376069,
},
["Channel: Red Dragon Magic (ChannelCastOmni) [DNT]"] = {
376071,
},
["[DNT] Kill Credit: Frogs Released"] = {
376072,
},
["Lancia del Campione"] = {
376079,
376080,
376081,
376083,
376084,
1261759,
1271980,
1271981,
1271982,
1298908,
1298909,
1298910,
1298915,
1298917,
},
["Catena della Lancia del Campione"] = {
376085,
},
["Rovesciamento Prisma"] = {
376092,
},
["Rapporto di Tomul"] = {
376093,
},
["Rovina di Raszageth"] = {
376094,
376095,
},
["Rapporto di Seshteng"] = {
376096,
386067,
},
["Convergent Prism - Beam Visual (Red) (DNT)"] = {
376100,
},
["Life Pools Landing Timeline Scene [DNT]"] = {
376108,
},
["Attack2HL>CombatWound/Parry2HL"] = {
376110,
},
["Sparring Aura: Attack2HL (Wound/Parry)[DNT]"] = {
376112,
},
["Riporre il Prisma"] = {
376113,
},
["Cosmetic - Storm State and Name Override [DNT]"] = {
376116,
},
["Ignora Combattimento Fino al 90% di Salute"] = {
376119,
},
["Contraccolpo del Baluardo"] = {
376123,
},
["End RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376130,
},
["Start RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376131,
},
["Rigenerazione Cornolesto"] = {
376132,
},
["Life Pools Landing Timeline Scene End [DNT]"] = {
376135,
},
["Summon Laser Stalker (DNT)"] = {
376136,
},
["Marcinube Soffocante"] = {
376137,
376149,
376170,
454584,
454589,
},
["Ping Eagle [DNT]"] = {
376139,
},
["Evocazione: Attrezzi Incantati"] = {
376142,
},
["Talk>Salute [DNT]"] = {
376143,
},
["[DNT] Summon decay ooze"] = {
376145,
},
["Talk>Cheer [DNT]"] = {
376146,
},
["Conversation Aura: Talk/Salute/Cheer/Laugh [DNT]"] = {
376147,
},
["Lucidità Spirituale"] = {
376150,
},
["Fischietto del Mulo da Soma"] = {
376152,
},
["Rotazione Prisma"] = {
376155,
},
["Fauci Ampie"] = {
376156,
},
["Channel: Centaur Dig [DNT]"] = {
376161,
},
["Scavo del Segugio Infernale"] = {
376162,
},
["Arcano Istintivo"] = {
376164,
},
["Knockback Self 20-50"] = {
376165,
384077,
},
["Retaggio Draconico"] = {
376166,
},
["Lancio Mistura Sperimentale"] = {
376169,
},
["Maree Rinfrescanti"] = {
376171,
},
["Azionamento Prisma"] = {
376172,
},
["Zona dell'Eternità"] = {
376177,
376271,
376273,
376325,
376350,
},
["Convergent Prism - Beam Visual (Green) (DNT)"] = {
376178,
},
["Guaritore della Forza della Vita"] = {
376179,
},
["Convergent Prism - Beam Visual (Blue) (DNT)"] = {
376180,
},
["Evocazione: Soffio di Vento"] = {
376181,
},
["Affinità Primordiale"] = {
376187,
376574,
376575,
376577,
376578,
376579,
377329,
},
["Globo dell'Eternità"] = {
376188,
376194,
376292,
376293,
376319,
376321,
},
["Diffusione Decadimento"] = {
376190,
396314,
},
["Trasformazione del Decadimento"] = {
376191,
376201,
},
["Appena in tempo"] = {
376204,
},
["Potere dell'Acqua"] = {
376206,
376226,
},
["Differimento del Dolore"] = {
376207,
1239574,
},
["Incatenamento Anima del Draco"] = {
376215,
},
["Rapporto di Merithra"] = {
376216,
},
["Shadowy Ghost Visual State, Blue and Shackles"] = {
376217,
},
["Raffica di Dardi di Vapore"] = {
376218,
376222,
376223,
376230,
},
["Dreadlord Transform Visual"] = {
376219,
},
["Camp Nowhere Quest Aura [DND]"] = {
376220,
},
["Lame da Guerra di Azzinoth"] = {
376228,
381618,
470130,
},
["Percezione dell'Energia dell'Anima"] = {
376229,
},
["Spruzzo di Decadimento"] = {
376231,
376797,
376811,
},
["Camp Antonidas Quest Aura [DND]"] = {
376232,
},
["Vera dei Nuovi Inizi"] = {
376233,
},
["Iskaara Quest Aura [DND]"] = {
376234,
},
["Ronin's Shield Quest Aura [DND]"] = {
376235,
},
["Sfera Risonante"] = {
376236,
},
["Insegnamenti di Nozdormu"] = {
376237,
},
["Periodo di Grazia"] = {
376239,
},
["Magia Senza Tempo"] = {
376240,
},
["ReverseCast: Challenge BlackTalon"] = {
376243,
},
["Water Elemental Spell>Dodge [DNT]"] = {
376244,
},
["Sparring Aura: AttackUnarmed/Water Elemental Spell [DNT]"] = {
376245,
},
["Cavalcavento"] = {
376246,
},
["Comando Runico"] = {
376251,
},
["[DNT] Spar"] = {
376253,
376254,
},
["[DNT/Unused] AI Cast Flowery"] = {
376261,
},
["[DNT] Kill Credit (Froggy)"] = {
376262,
},
["[DNT]Leave Area, play RTC1"] = {
376265,
},
["Timeport to Temporal Conflux from race/Black Empire end [DNT]"] = {
376269,
},
["[DNT] Kill Credit (Caring)"] = {
376270,
},
["Channel: Water from Target, Steam on target [DNT]"] = {
376275,
},
["Contusione Stordente"] = {
376276,
376279,
378833,
381781,
383415,
387394,
390480,
1300660,
},
["Cacciatore Apicale"] = {
376281,
376283,
385742,
},
["Prova di Prestanza"] = {
376282,
376284,
},
["Corno della Sfida"] = {
376286,
},
["Evocazione: Taivan"] = {
376288,
381939,
381940,
387164,
387825,
387885,
388910,
388934,
389361,
389362,
397181,
397200,
397203,
},
["Summon Storm Elemental [DNT]"] = {
376289,
},
["Paura del Vortice"] = {
376290,
},
["Vortice Inarrestabile"] = {
376291,
},
["[DNT]Podlings Throwing Things"] = {
376297,
},
["Exclamation>Laugh [DNT]"] = {
376298,
},
["Exclamation>No [DNT]"] = {
376299,
},
["Exclamation>Yes [DNT]"] = {
376301,
383206,
},
["Evocazione: Ser Basilton"] = {
376302,
},
["Conversation Aura: Talk/Point/Question/Exclaim [DNT]"] = {
376303,
459737,
},
["Channel: Water, swirl on target  [DNT]"] = {
376305,
},
["[DNT] Summon Eagle"] = {
376314,
},
["Grimorio Cavalcabile"] = {
376316,
376320,
},
["Porta del Fuoco"] = {
376317,
},
["Controllo Grimorio"] = {
376318,
},
["Lancio Missione Emporio - Tutorial e Mensile"] = {
376322,
},
["Sulfuras, Pugno di Ragnaros"] = {
376328,
376409,
376414,
376420,
376428,
},
["Kill Credit: Fly to Obsidian Bulwark [DNT]"] = {
376338,
},
["Drawing Eagle Magic [DNT]"] = {
376339,
},
["Channel: Frost Breath to Target [DNT]"] = {
376340,
421625,
},
["Despawn Guardians [DNT]"] = {
376341,
397395,
},
["Maintain Scenario (Power Struggle)"] = {
376342,
},
["Apprendimento Abilità di Caccia degli Shikaar"] = {
376344,
},
["Raggio dell'Aria Cosmetico"] = {
376348,
},
["RTC: Oathstone Activation"] = {
376352,
},
["Channel: Chain of Ice, Self [DNT]"] = {
376353,
},
["Raggio del Fulmine Cosmetico"] = {
376358,
},
["Fireflies [DNT]"] = {
376360,
},
["Dragonspawn Red Flower Crown [DNT]"] = {
376364,
},
["Dragonspawn Glasses  [DNT]"] = {
376365,
},
["[DNT] Quest Shader"] = {
376371,
},
["Riposino"] = {
376372,
},
["Summon Brackenhide Romp Questgivers (DNT)"] = {
376373,
376477,
376479,
376480,
},
["Indicatore Morte di Arlin"] = {
376374,
},
["[DNT] Kill Credit + Fade"] = {
376375,
},
["Stand (Var 0 Only, LUltra Low Prio) [DNT]"] = {
376377,
},
["Channel: Arcane Chaos [DNT]"] = {
376378,
},
["Arcane Chaos [DNT]"] = {
376379,
},
["Sete di Guerra"] = {
376380,
},
["Tiered Medallion Setting - Upgrade"] = {
376382,
376383,
376384,
376408,
376410,
376411,
376412,
376413,
},
["Time Punch Cover [DNT]"] = {
376386,
},
["[DNT] Ward Remove Stack"] = {
376387,
},
["[DNT] OOC Heal"] = {
376388,
376390,
376391,
},
["Corridore Rapido"] = {
376393,
},
["[DNT] Ward Remove Proc Aura"] = {
376394,
},
["[DNT] Q2AB Completed Conversation"] = {
376395,
},
["Porta del Vento"] = {
376396,
463225,
},
["[DNT] Q2AB Accept Conversation"] = {
376398,
},
["Arcane Blast (DNT)"] = {
376415,
376419,
},
["Hornswog Name Override [DNT]"] = {
376417,
},
["Time Punch [DNT]"] = {
376421,
376427,
376433,
376454,
376455,
376460,
376461,
376464,
376465,
376485,
376486,
377121,
377188,
377193,
377200,
377202,
377207,
377208,
377212,
377213,
377215,
377216,
377224,
377225,
377232,
377235,
377240,
377241,
377248,
377249,
377285,
377286,
377287,
377288,
377289,
377290,
377291,
377292,
377293,
377294,
377296,
377297,
377298,
377299,
377300,
377301,
377302,
377303,
377304,
377306,
377307,
386409,
388052,
388216,
389468,
389469,
389471,
394116,
394122,
394124,
394128,
394672,
394674,
394696,
394697,
394793,
394796,
394908,
394909,
395447,
395728,
395735,
},
["Terra Avvolgente"] = {
376430,
391055,
391056,
},
["Dissoluzione della Carne"] = {
376431,
1307131,
},
["Emulsifying Wave"] = {
376432,
},
["Cosmetic - Attack 1H [DNT]"] = {
376436,
},
["Corno del Cacciatore Vigoroso"] = {
376438,
},
["Carica del Tomo"] = {
376439,
},
["[DNT] Clans of the Plains - Quest Launch"] = {
376440,
},
["Stilettata Draconica"] = {
376441,
},
["Open Garrision Tree [DNT]"] = {
376443,
376476,
378853,
},
["Tiered Medallion Setting - No More Upgrades"] = {
376447,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Rimozione Raszageth contro Ebissian"] = {
376459,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["Apparizione Fanghiglie"] = {
376463,
},
["[DNT]Podlings Riding Vorquin"] = {
376466,
},
["Cacciatore Ferito"] = {
376468,
},
["Flusso Adirato"] = {
376469,
},
["Rituale del Decadimento"] = {
376474,
422538,
423198,
436844,
},
["Corsa Selvaggia del Maggiordomo"] = {
376478,
},
["[DNT] Kill Credit: Khansguard Akato"] = {
376481,
},
["[DNT] Play RTC: MOK - Meeting of Khans"] = {
376482,
},
["[DNT]Fire Elementals Throwing Things"] = {
376483,
},
["Rituale Corrotto"] = {
376488,
},
["Glowy [DNT]"] = {
376489,
377508,
},
["Scare Ducks [DNT]"] = {
376490,
},
["Cappuccio del Tempo Crescente"] = {
376492,
393825,
},
["Amitto dei Blu"] = {
376493,
387143,
387144,
},
["Fascione Impetuoso della Gesticolazione"] = {
376494,
387134,
},
["Coprigambe Impetuosi della Possibilità"] = {
376495,
387307,
387318,
387324,
387334,
},
["Calzature dei Draghi Blu"] = {
376496,
383200,
},
["Polsiere Foderate della Dilatazione Temporale degli Alleati"] = {
376497,
},
["Tonaca di Telazzurra"] = {
376500,
},
["Pianelle di Telazzurra"] = {
376501,
},
["Coprispalle di Telazzurra"] = {
376502,
},
["Guanti di Cronostoffa"] = {
376503,
},
["Gambiere di Cronostoffa"] = {
376504,
},
["Fascia di Cronostoffa"] = {
376505,
},
["Mantello Tessuto dell'Ispettore"] = {
376506,
},
["Tonaca di Stoffa dell'Ispettore"] = {
376507,
},
["Stivaletti di Stoffa dell'Ispettore"] = {
376508,
},
["Fasce di Stoffa dell'Ispettore"] = {
376509,
},
["Scialle di Stoffabrada Vibrante"] = {
376510,
},
["Vesti di Stoffabrada Vibrante"] = {
376511,
},
["Pianelle di Stoffabrada Vibrante"] = {
376512,
},
["Mitene di Stoffabrada Vibrante"] = {
376513,
},
["Copritesta di Stoffabrada Vibrante"] = {
376514,
},
["Gambiere di Stoffabrada Vibrante"] = {
376515,
},
["Spallacci di Stoffabrada Vibrante"] = {
376516,
},
["Cinturone di Stoffabrada Vivace"] = {
376517,
},
["Bracciali Leggeri di Stoffabrada Vibrante"] = {
376518,
},
["Mantello di Stoffabrada del Combattente Cremisi"] = {
376519,
},
["Tunica di Stoffabrada del Combattente Cremisi"] = {
376520,
},
["Stivaletti di Stoffabrada del Combattente Cremisi"] = {
376521,
},
["Guanti di Stoffabrada del Combattente Cremisi"] = {
376522,
},
["Cappuccio di Stoffabrada del Combattente Cremisi"] = {
376523,
},
["Gambiere di Stoffabrada del Combattente Cremisi"] = {
376524,
},
["Spalletti di Stoffabrada del Combattente Cremisi"] = {
376525,
},
["Fascia di Stoffabrada del Combattente Cremisi"] = {
376526,
},
["Fasce di Stoffabrada del Combattente Cremisi"] = {
376527,
},
["Borsa di Stoffabrada"] = {
376528,
},
["Zaino della Spedizione di Telazzurra"] = {
376529,
},
["Benda di Stoffabrada"] = {
376530,
},
["Stendardo di Erbologia dell'Esploratore"] = {
376531,
387218,
387229,
387249,
387251,
387255,
387257,
},
["Stendardo di Geologia dell'Esploratore"] = {
376532,
387909,
387911,
387933,
387934,
387935,
387937,
},
["Stoffa per Lucidatura Abrasiva"] = {
376533,
},
["Stoffa per Lucidatura Vibrante"] = {
376534,
},
["Filo per Ricami Fiammeggiante"] = {
376535,
},
["Filo per Ricami Cromatico"] = {
376536,
},
["Filo per Ricami Scintillante"] = {
376537,
},
["Ornamento Magico Vibrante"] = {
376538,
387284,
387285,
387286,
},
["Ornamento Magico Gelido"] = {
376539,
387291,
387293,
387294,
},
["Ornamento Magico Temporale"] = {
376540,
387295,
387296,
387298,
387302,
387303,
387306,
},
["Imbottitura di Seta Blu"] = {
376541,
387335,
387339,
396377,
},
["Fasce Avvolgenti di Bronzo"] = {
376542,
388069,
388081,
388083,
396442,
},
["Tonaca dell'Alchimista di Stoffabrada"] = {
376543,
},
["Tonaca dell'Alchimista di Stoffabrada Magistrale"] = {
376544,
},
["Mantello da Sarto di Stoffabrada"] = {
376545,
},
["Vesti da Sartoria di Tessuto Draconico"] = {
376546,
},
["Cappello da Chef di Stoffabrada"] = {
376547,
},
["Cappello da Chef di Stoffabrada Magistrale"] = {
376548,
},
["Cappello da Incantatore di Stoffabrada"] = {
376549,
},
["Cappello da Incantatore di Stoffabrada Magistrale"] = {
376550,
},
["Cappello da Pesca di Stoffabrada"] = {
376551,
},
["Cappello da Pesca di Stoffabrada Magistrale"] = {
376552,
},
["Cappello da Giardinaggio di Stoffabrada"] = {
376553,
},
["Cappello da Giardinaggio di Stoffabrada Magistrale"] = {
376554,
},
["Rotolo di Stoffabrada"] = {
376555,
},
["Rotolo di Telazzurra"] = {
376556,
},
["Rotolo di Cronostoffa"] = {
376557,
},
["Rotolo di Stoffabrada Vibrante"] = {
376558,
},
["Rotolo di Stoffabrada Impetuosa"] = {
376559,
},
["Borsa dei Reagenti Semplice Cucita"] = {
376560,
},
["Borsa dei Reagenti di Cronostoffa"] = {
376561,
},
["Disfatta delle Isole dei Draghi"] = {
376562,
},
["Dispositivo con Forbici per Tessuto di Draconium"] = {
376563,
},
["Dispositivo con Forbici per Tessuto di Khaz'gorite"] = {
376564,
},
["Paperella Pelusciosa"] = {
376565,
},
["Drappo Funebre Misero"] = {
376566,
383503,
},
["Cuscino del Viaggio nel Tempo"] = {
376567,
387288,
},
["Cuscino Freddo"] = {
376568,
387381,
},
["Tenda del Mercato"] = {
376569,
387382,
},
["Tenda della Spedizione delle Scaglie di Drago"] = {
376570,
385333,
},
["Dragonriding: AdvFlyFlap (One-Shot) [DNT]"] = {
376572,
},
["Dragonriding: AdvFlySlowFall [DNT]"] = {
376573,
},
["Masticazione di Ebissian"] = {
376576,
},
["Diamante Illimitato Transzonale"] = {
376582,
377219,
377470,
377471,
377472,
},
["Egocentrismo"] = {
376583,
376584,
},
["Retreat to Back"] = {
376586,
},
["Retreat to Escape"] = {
376587,
},
["[DNT] Summon Bronze Temple Crystal - No Timeling"] = {
376588,
},
["Start RTC: Alexstrasza Raszageth Fight [DNT]"] = {
376595,
},
["[DNT] Allow Power Crystal Re-Summon"] = {
376596,
},
["Obiettivi Bonus di Caccia Attivi"] = {
376597,
},
["[DNT] Ch 4 - Q03 - Despawn Chunks"] = {
376598,
},
["Arcanobomba"] = {
376600,
376607,
},
["A Rapporto"] = {
376603,
},
["Maintain Amella Outside Wingrest Embassy [DNT]"] = {
376606,
},
["Force Fly Anim Tier In Combat Aura"] = {
376608,
},
["Raffinamento Cuoio - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376611,
440937,
},
["Raffinamento Cuoio - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376612,
440938,
},
["Raffinamento Scaglie - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376613,
},
["Raffinamento Scaglie - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376614,
},
["Il Terzo Osservatore"] = {
376616,
},
["Bracciali Foderati di Draconium del Combattente Cremisi"] = {
376617,
},
["Pettorale Corazzato di Draconium del Combattente Cremisi"] = {
376618,
},
["Guanti Lunghi di Draconium del Combattente Cremisi"] = {
376619,
},
["Gambiere Rinforzate di Draconium del Combattente Cremisi"] = {
376620,
},
["Elmo di Draconium del Combattente Cremisi"] = {
376621,
},
["Paraspalle di Draconium del Combattente Cremisi"] = {
376622,
},
["Calzari di Draconium del Combattente Cremisi"] = {
376623,
},
["Cintura Foderata di Draconium del Combattente Cremisi"] = {
376624,
},
["Start Conversation: Talking Heads 1 [DNT]"] = {
376625,
414498,
},
["Start Conversation: Talking Heads 2 [DNT]"] = {
376626,
415378,
},
["Start Conversation: Talking Heads 3 [DNT]"] = {
376627,
415380,
},
["Killed 3 Shamans Convo (DNT)"] = {
376631,
},
["Raggio dello Spirito Arcano"] = {
376632,
376633,
377568,
388587,
388592,
},
["Lancia di Ferro"] = {
376634,
376644,
376660,
376686,
376812,
},
["Immunità alla Tempesta"] = {
376639,
},
["Channel: Carry Rack Spear [DNT]"] = {
376641,
},
["Dono degli Aspetti"] = {
376643,
},
["Travestimento da Goblin"] = {
376646,
},
["Summon Lunker (cap)"] = {
376647,
},
["[DNT] Summon Horse"] = {
376650,
},
["Mela Acida"] = {
376662,
},
["Trespolo di Ohuna"] = {
376664,
},
["Hall of Aspects Attacker Ping 1"] = {
376667,
},
["Conversation 02 [DNT]"] = {
376672,
},
["Conversation 03 [DNT]"] = {
376673,
},
["Conversation 04 [DNT]"] = {
376674,
},
["Conoscenza dei Viaggiatori nel Tempo"] = {
376675,
376682,
383034,
385625,
},
["Scarica Temporale"] = {
376679,
384652,
385476,
431695,
431698,
},
["Tempesta di Raszageth"] = {
376680,
},
["Impeto di Ferro"] = {
376683,
376684,
376685,
376687,
376688,
376761,
},
["Infusione dei Primalisti"] = {
376690,
},
["Egida del Tempo"] = {
376691,
376693,
},
["Sendrax: Run Away [DNT]"] = {
376692,
},
["Any Book Collected [DNT]"] = {
376694,
},
["Tempo Bloccato"] = {
376696,
},
["Conversation: Lava Pylon Warning [DNT]"] = {
376701,
},
["Sendrax is Tanking [DNT]"] = {
376702,
},
["Dead [DNT]"] = {
376704,
},
["Scudo Crepitante"] = {
376705,
376724,
},
["Cancel Egg Aura + Despawn Egg [DNT]"] = {
376707,
},
["Xius [DNT]"] = {
376709,
},
["Akxall [DNT]"] = {
376710,
},
["Zahkrana [DNT]"] = {
376711,
},
["Mother Elion [DNT]"] = {
376712,
},
["Bring Majordomo in [DNT]"] = {
376713,
},
["Channel: Sharpen Sword [DNT]"] = {
376715,
},
["Venti di Tempesta"] = {
376726,
376728,
376729,
376730,
376732,
},
["Arcane Shield (DNT)"] = {
376740,
377774,
377778,
377799,
},
["[DNT] Card script"] = {
376741,
},
["Cancel: Invis [DNT]"] = {
376745,
400653,
},
["Spawn In Visuals (From Point) [DNT]"] = {
376746,
},
["Periodic Blasts (DNT)"] = {
376748,
},
["Make Invis [DNT]"] = {
376749,
},
["Detonazione dei Drachi"] = {
376750,
376752,
376789,
377319,
377873,
378318,
391423,
391424,
391452,
391454,
393403,
},
["Assalto della Forza Impetuosa"] = {
376758,
},
["Bacchetta della Negazione"] = {
376762,
376773,
379020,
},
["Addestramento Principiante"] = {
376764,
},
["Channel: Lavastorm [DNT]"] = {
376765,
},
["Holding Offering - Right Hand (DNT)"] = {
376775,
},
["Basi del Volo Dinamico"] = {
376777,
441143,
},
["Scudo di Magma"] = {
376780,
379420,
},
["Autolevel up to 65 (DNT)"] = {
376782,
},
["[DNT] Sit Ground Channel"] = {
376790,
},
["Mucchio di Tesori"] = {
376791,
},
["Cosmetic - Sleep Zzz Breakable (Djaradin)"] = {
376792,
},
["Lancio Offerta"] = {
376793,
},
["Generazione Palla"] = {
376794,
376795,
1270603,
},
["Carrying Argali  [DNT]"] = {
376796,
},
["OnLunkerr Handler (Harpooned!)"] = {
376798,
},
["Focus della Terra"] = {
376799,
376800,
376803,
},
["Zanna Colorata di Ekrazathal"] = {
376801,
},
["Channel: Lava (ChannelCastDirected) [DNT]"] = {
376804,
},
["Corno della Grande Caccia"] = {
376806,
376810,
},
["Drake Ping (DNT)"] = {
376813,
377872,
378320,
},
["Coraggio liquido"] = {
376814,
},
["Summon Toddy (Aspects)"] = {
376816,
},
["Applicazione Potenziamento d'Armatura Congelato"] = {
376819,
376845,
376847,
},
["Ping Toddy Entry (Aspects)"] = {
376820,
},
["Ping Toddy Starts Event"] = {
376821,
},
["Applicazione Potenziamento d'Armatura Feroce"] = {
376822,
376844,
376848,
},
["Colpito dalle Offerte"] = {
376824,
},
["[DND] Summon Ice Block Test"] = {
376826,
},
["Assalto Conduttivo"] = {
376827,
},
["[DNT] Stage Two Visuals"] = {
376828,
},
["Immunità alla Neve Accecante"] = {
376830,
},
["Manifestazione Essenza"] = {
376833,
},
["Burning [DNT]"] = {
376838,
1236495,
},
["Applicazione Potenziamento d'Armatura Rinforzato"] = {
376839,
376843,
376849,
},
["Battito d'Ali Aereo"] = {
376851,
391093,
},
["[DNT] Ch 4 - Q01 - Chromie Area Trigger"] = {
376853,
},
["[DNT] Tell Gnoll 2 to go Aggro"] = {
376854,
},
["Arrivo di Nozdormu"] = {
376856,
376979,
},
["Laser di Sicurezza"] = {
376857,
},
["Evocazione: Mucchi d'Oro"] = {
376858,
},
["Abandon and Reset Personal Phase [DNT]"] = {
376859,
},
["Raffica Instabile"] = {
376860,
377003,
433930,
434021,
434022,
434070,
434071,
434072,
},
["Lancia Statica"] = {
376864,
376865,
376866,
376871,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["Terreno Diffuso"] = {
376868,
},
["Focus dell'Aquila"] = {
376870,
},
["Detonazione dell'Essenza di Rubino"] = {
376872,
},
["Lontruk da Ricognizione Marrone"] = {
376875,
},
["Gabbia dell'Anima Elementale"] = {
376878,
},
["Lontruk del Commerciante d'Avorio"] = {
376879,
},
["Lontruk da Ricognizione Gialla"] = {
376880,
},
["Raffica di Spuntoni d'Ombra"] = {
376881,
376891,
},
["Rimozione Tesoro"] = {
376883,
},
["Scheggia di Ghiaccio"] = {
376885,
},
["Ping - Earth Warden's Vault"] = {
376886,
398084,
},
["Sollevamento Crepitante"] = {
376892,
376894,
376896,
},
["Lontruk d'Avanguardia Insigne"] = {
376898,
},
["Nube Crepitante"] = {
376899,
},
["Lontruk da Guerra Marrone"] = {
376910,
},
["Lontruk da Trasporto Lontrannaturale"] = {
376912,
},
["Lontruk da Guerra Gialla"] = {
376913,
},
["[DND] Fire Beam"] = {
376917,
},
["Palla di Neve Magica"] = {
376918,
376932,
376944,
393620,
393982,
},
["Lucchetto Elementale"] = {
376923,
},
["Velocità dei Viaggiatori nel Tempo"] = {
376926,
385482,
},
["Posizionamento Offerte"] = {
376927,
},
["[DNT]Periodic Trigger for Basilton"] = {
376928,
},
["[DNT]Send Event for Basilton Squeaking"] = {
376929,
},
["Sintonizzato col Sogno"] = {
376930,
},
["Ritrovamento Oggetto Magico"] = {
376936,
},
["Energia del Viaggiatore nel Tempo"] = {
376939,
},
["Trasporto Torcia"] = {
376940,
408464,
439821,
1263972,
},
["Apparizione Torcia"] = {
376941,
376945,
},
["Ping Toddy - Security System Delay"] = {
376946,
},
["Lancio Elementale dell'Acqua Imbottigliato"] = {
376948,
},
["Attivazione Mappa: Giungla Apicale"] = {
376949,
},
["Deliver Report [DNT]"] = {
376950,
},
["Weapon Spawner"] = {
376951,
},
["Ping Toddy Console 5 Complete"] = {
376952,
},
["Creazione Mappa: Giungla Apicale"] = {
376957,
},
["Palla di Neve Subdola"] = {
376958,
377028,
},
["Conversation Aura: Talk/Roar/Cower/Laugh [DNT]"] = {
376960,
},
["Lapisagos's Essence - Cosmetic on Spawn - ML"] = {
376964,
},
["Cosmetic - Spell Hands [DNT]"] = {
376969,
},
["Lapisagos's Essence - Cosmetic on Death - ML"] = {
376970,
},
["[DNT] Root Burst"] = {
376976,
},
["Parole di Nozdormu"] = {
376983,
376984,
},
["Validate Legacy Achievement (DND)"] = {
376987,
},
["Poa Stops Listening (DND)"] = {
376988,
},
["Verify Molten Core Story (DND)"] = {
376989,
},
["Infusione del Volteggio"] = {
376990,
377758,
},
["Environmental Hazard: Lightning Storm [DNT]"] = {
376992,
},
["Camminata Magica"] = {
376993,
},
["Cavallo da Guerra Esperto"] = {
376996,
},
["Beccata Selvaggia"] = {
376997,
},
["Channel: Bronze Beam to Target [DNT]"] = {
376998,
},
["Test Script Aura (DNT)"] = {
377000,
},
["[DNT] Condition check trigger convo - roots pulled"] = {
377007,
},
["Sigillo del Templare"] = {
377016,
1263252,
},
["[DNT] Tracking Cleanup"] = {
377019,
392562,
},
["Summon Toddy (Samples)"] = {
377020,
},
["Ping Toddy Entry (Samples)"] = {
377021,
},
["Oro Indurito"] = {
377022,
},
["Lightning Strike [DNT]"] = {
377027,
},
["Attivazione Incantesimo"] = {
377031,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["Impalamento Letale"] = {
377033,
377040,
},
["Folata Soverchiante"] = {
377034,
},
["10.0 Dungeon - Azure Vaults - Boss 2 - Draconic Illusion Rune 03 Visual"] = {
377037,
},
["Lightning Strike P0 [DNT]"] = {
377038,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 04 Boss Visual"] = {
377039,
},
["Summon Battleground Buff (DNT)"] = {
377041,
},
["Giustificazione"] = {
377043,
},
["Visuale Gnoll"] = {
377044,
377051,
},
["Channel: Storm Directed [DNT]"] = {
377045,
},
["Lancio Gemma"] = {
377046,
377050,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["[DNT]Lasher Submerge/Emerge/Attack/Submerge Cosmetic"] = {
377052,
},
["Sigillo della Rappresaglia"] = {
377053,
1302139,
},
["Annientamento Risonante"] = {
377057,
377166,
377645,
377865,
380151,
380152,
380153,
381775,
386277,
388337,
397420,
},
["Lancio di Gravitoni"] = {
377058,
377151,
},
["Primalist Attack (DNT)"] = {
377064,
},
["Intuizione Eidolica"] = {
377068,
},
["Sblocca Adeguamento Contenuti"] = {
377069,
397017,
434024,
434025,
},
["Ping Toddy Starts Samples Event"] = {
377070,
},
["Draco del Gladiatore Cremisi"] = {
377071,
},
["Carnefice Gelido"] = {
377073,
377074,
},
["Rabbia a Sangue Freddo"] = {
377083,
},
["Scatto della Vitalità"] = {
377086,
377088,
},
["Holding a Shoe [DNT]"] = {
377089,
},
["Rapidità del Calcaorizzonte"] = {
377090,
377143,
393762,
393983,
},
["Tunnel del Vento Interno"] = {
377091,
},
["Freddo Rinvigorente"] = {
377092,
},
["Ciclone Interno"] = {
377094,
},
["[DNT] Hold Ballista Arrow"] = {
377095,
},
["Assalto d'Essenza"] = {
377096,
},
["Anti-Summon Yoink [DNT]"] = {
377097,
},
["Scarica Inebriante"] = {
377100,
377102,
},
["Trascinamento Pesce"] = {
377104,
},
["Evocazione: Osoria"] = {
377107,
377108,
},
["Ping Osoria"] = {
377109,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Fire Goal Throw Visuals"] = {
377113,
},
["Sottomissione Elementale"] = {
377118,
377157,
377158,
377160,
},
["Wind Goal Throw Visuals"] = {
377119,
},
["Pesce Ottiene Mana"] = {
377122,
},
["Decollo dei Draghi"] = {
377123,
377168,
377178,
421948,
},
["[DND] Cancel Stasis"] = {
377132,
},
["Damage Taken Reduced by 97% [DNT]"] = {
377133,
},
["Hall of Samples Attacker Ping"] = {
377136,
},
["Mossa di Osoria"] = {
377139,
},
["Spruzzo Surriscaldato"] = {
377140,
},
["Cristallo di Bronzo Prosciugante"] = {
377141,
},
["[DNT] Bronze Precast Visual"] = {
377144,
424716,
},
["Avanzata del Calcaorizzonte"] = {
377145,
377146,
},
["Start Event - Quest 66258 [DNT]"] = {
377147,
},
["Ping Naleidea Entry (Samples)"] = {
377148,
},
["Summon Naleidea (Samples)"] = {
377149,
},
["Retroazione!"] = {
377150,
},
["Deliberazione Titanica"] = {
377152,
377726,
},
["Canalizzazione Artigliata"] = {
377154,
377230,
},
["Giudizio Titanico"] = {
377155,
},
["[DNT] Toss Book"] = {
377156,
1271053,
1271054,
1271070,
1271071,
},
["Khadgar Air Defense (DNT)"] = {
377161,
377220,
377252,
377254,
377255,
377256,
377257,
377258,
377259,
377260,
377261,
377262,
377263,
377264,
377265,
377266,
377316,
377342,
377352,
377425,
},
["Blaster Visual (DNT)"] = {
377162,
},
["[DNT/Unused] Ceremony: Name Override (Flowery)"] = {
377181,
},
["Gioca la Palla!"] = {
377182,
},
["Lancio di Osoria"] = {
377189,
},
["Forza Durevole"] = {
377190,
377192,
377195,
},
["[DNT] Toss Cupcake"] = {
377191,
},
["Toddy Sa Cosa Fare alla Console di Stasi Centrale"] = {
377196,
},
["Ping Toddy Delayed Conversation"] = {
377197,
},
["[DNT] Toss Staff"] = {
377198,
},
["Drakonid Tank Eyepatch [DNT]"] = {
377199,
},
["Fornace del Drago"] = {
377201,
377204,
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
},
["Maledizione Infestante"] = {
377205,
377209,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Scatto delle Nevi"] = {
377217,
377218,
377236,
377246,
},
["[DNT] Summon Book"] = {
377221,
},
["Dominio Congelato"] = {
377226,
377253,
},
["Hornswog Eating Sunglasses [DNT]"] = {
377227,
},
["Tregua Ripristinata"] = {
377229,
},
["Hornswog Wearing Sunglasses [DNT]"] = {
377231,
},
["Aiuto di Alagelida"] = {
377243,
377245,
377250,
},
["[DND] Air Beam"] = {
377247,
},
["Rallentamento Temporale"] = {
377267,
},
["Marea Rinfrescante"] = {
377270,
377272,
448441,
},
["Knocked Off Cliff - 1 [DNT]"] = {
377271,
},
["Throw Offering at Ground (DNT)"] = {
377273,
},
["Captain Drine Event [DNT]"] = {
377276,
},
["Struttura per Imbracatura Regale Prototipo"] = {
377280,
},
["Struttura per Imbracatura dell'Esploratore Prototipo"] = {
377281,
},
["Ohn'ahra Captured Visual Effects [DNT]"] = {
377282,
},
["Runestone Binding Ohn'ahra [DNT]"] = {
377283,
},
["Dispelling Runestone VFX [DNT]"] = {
377284,
},
["Forza di Yanikk"] = {
377295,
},
["Destrezza di Yanikk"] = {
377305,
},
["Forget Tale of Yanikk (DND)"] = {
377308,
},
["Esplosione di Gravitoni"] = {
377309,
377310,
},
["Init Yanikk's Stat (DND)"] = {
377311,
},
["Skill Check Stat One (DND)"] = {
377312,
},
["Clear Skill Check Flag (DND)"] = {
377313,
},
["Skill Check Stat Two (DND)"] = {
377314,
},
["Skill Check Stat Three (DND)"] = {
377315,
},
["Morsa di Pietra"] = {
377320,
},
["Note dell'Armaiolo Nokhud"] = {
377327,
},
["Knocked Off Cliff - 2 [DNT]"] = {
377330,
},
["Create Chieftain Offering (DNT)"] = {
377332,
},
["Trasporto Sassa"] = {
377333,
377350,
},
["Tensione Corda dell'Arpione"] = {
377334,
1263582,
},
["Knocked Off Cliff - 3 [DNT]"] = {
377336,
},
["[DND] Earth Beam"] = {
377337,
},
["Khadgar Warning (DNT)"] = {
377339,
378071,
},
["Scarica della Burrasca"] = {
377340,
377343,
377354,
},
["Divergenza Mareale"] = {
377341,
377348,
377370,
},
["Ping Hyena (DNT)"] = {
377345,
},
["Scarica dei Drachi"] = {
377346,
},
["Idolo di C'thun"] = {
377349,
377355,
377357,
377358,
},
["Gelo Penetrante"] = {
377351,
377359,
},
["Burrasca Pulsante"] = {
377353,
},
["Cucciolo di Graffianeve"] = {
377361,
},
["Porta a Casa"] = {
377374,
},
["Gelo Persistente"] = {
377376,
1257654,
},
["Dragonspawn: Sit Talk>Talk [DNT]"] = {
377377,
},
["Sit Talk>Laugh [DNT]"] = {
377379,
},
["Sit Question>Yes [DNT]"] = {
377382,
},
["Strillo Rabbioso"] = {
377389,
1276632,
},
["Offerta in Bocca"] = {
377391,
},
["Tartaruga Mordinsetti"] = {
377392,
},
["[DNT] Play RTC: Centaur Caravan 1"] = {
377393,
},
["Affondamento Temporale"] = {
377395,
377405,
},
["Sit Talk>No [DNT]"] = {
377396,
},
["Conversation Aura: Sitting Talk/Yes/No [DNT]"] = {
377397,
},
["Cenere Animata"] = {
377399,
},
["Granchio di Diamante"] = {
377401,
},
["Barriera Acquosa"] = {
377402,
},
["Sblocco della Serratura Temporale Bronzea"] = {
377404,
},
["Granchio di Zaffiro"] = {
377407,
},
["Scena della Carica del Primalista"] = {
377408,
},
["Commune with Ohn'ahra [DNT]"] = {
377412,
404925,
},
["Fumo Denso"] = {
377413,
},
["Scarica Cinerea"] = {
377415,
},
["[DNT] Play RTC: Centaur Caravan 2"] = {
377416,
},
["Mangiaserpi Striato"] = {
377417,
},
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["Folgore Crepitante"] = {
377419,
395241,
},
["Fiamma Ustionante Blu"] = {
377420,
},
["Ringhio Temibile"] = {
377421,
},
["Fitte di Dolore"] = {
377422,
377427,
},
["Saltatore Rosato"] = {
377423,
},
["Tutaqan Conditional Transform [DNT]"] = {
377428,
},
["[DNT] Play RTC: Centaur Caravan 3"] = {
377429,
},
["credit [dnt]"] = {
377431,
382645,
382646,
382647,
382649,
386610,
396603,
445894,
445895,
445896,
},
["Qipi Conditional Transform [DNT]"] = {
377433,
},
["Ping Summons  - Romp Done and Parked (DNT)"] = {
377434,
},
["Freccia di Pietra"] = {
377435,
},
["Armamenti del Chierico"] = {
377436,
},
["Ping Summons  - Everyone in Position (DNT)"] = {
377437,
},
["Parole Pie"] = {
377438,
390933,
},
["Crescendo Aereo"] = {
377441,
377555,
377556,
377558,
377569,
377766,
377767,
},
["Lancio Frutto del Drago"] = {
377443,
},
["Trigger Throw Dragonfruit [DNT]"] = {
377446,
},
["Decorazione di Fiamma"] = {
377449,
382056,
382058,
394369,
394393,
394405,
394409,
397331,
397335,
397346,
397347,
397348,
397349,
397350,
397351,
397352,
397353,
},
["Globo di Gelo Evocato"] = {
377450,
377451,
381824,
396391,
},
["Icona dell'Incarnazione Sussurrante"] = {
377452,
},
["Dono della Mangiatempeste"] = {
377453,
382090,
382091,
382092,
},
["Rubino Tremante"] = {
377454,
382095,
382096,
382097,
},
["Trappola Mortale di Brinarossa"] = {
377455,
382131,
},
["Via delle Correnti controllate"] = {
377456,
},
["Totem Totale del Maestro"] = {
377457,
},
["Postura Elementale: Terra"] = {
377458,
},
["Postura Elementale: Fuoco"] = {
377459,
},
["Postura Elementale: Aria"] = {
377461,
},
["Promessa della Custode della Progenie"] = {
377462,
382280,
394457,
},
["Fiocaluce Frenetica"] = {
377463,
382135,
382136,
382256,
382257,
394954,
395703,
396434,
},
["Invocazione Disperata"] = {
377464,
377465,
382417,
382418,
395715,
},
["Tempesta Adirata"] = {
377466,
394849,
396679,
},
["Graffio d'Occhio"] = {
377478,
},
["Corruzione della Tempesta"] = {
377480,
377487,
377506,
381564,
400367,
400368,
},
["Kodethi/Dervishian Intro Conversation"] = {
377481,
},
["Frustata sul Guscio"] = {
377484,
},
["Sblocco Venti delle Isole"] = {
377485,
378099,
},
["Lama Temporale"] = {
377486,
},
["Manette di Ghiaccio"] = {
377488,
},
["[DNT] Decay Ancient Shield"] = {
377491,
},
["[DNT] Flag Tracking Quest: Garden Party - 1 - Tuesday"] = {
377492,
},
["[DNT] Flag Tracking Quest: Garden Party - 2 - Wednesday"] = {
377494,
},
["[DNT] Flag Tracking Quest: Garden Party - 3 - Thursday"] = {
377495,
},
["[DNT] Flag Tracking Quest: Garden Party - 4 - Friday"] = {
377496,
},
["[DNT] Flag Tracking Quest: Garden Party - 5 - Saturday"] = {
377497,
},
["[DNT] Flag Tracking Quest: Garden Party - 6 - Sunday"] = {
377498,
},
["[DNT] Flag Tracking Quest: Garden Party - 7 - Monday"] = {
377499,
},
["Enmrgl"] = {
377502,
},
["Gelo Condensato"] = {
377503,
},
["Devastazione Furiosa"] = {
377505,
377507,
388409,
1225673,
},
["Proiezione del Sogno"] = {
377509,
377543,
377913,
378001,
381414,
},
["Melma Fusa"] = {
377512,
},
["Reset Hunting Party 001 Tracking Quest"] = {
377517,
},
["Tiro Lancia degli Shikaar"] = {
377518,
},
["Inseguimento Ardente"] = {
377521,
377522,
1253368,
1253511,
},
["Pelli Spesse"] = {
377525,
},
["Sfera Crepitante"] = {
377532,
377535,
},
["Harpoon Victory Pull Visual"] = {
377533,
1263587,
},
["[DNT] Rallied to Victory"] = {
377534,
},
["Controllore Aura Maestro"] = {
377536,
},
["Marciume di Morte"] = {
377537,
377540,
},
["Infusione Magica Rossa"] = {
377544,
377546,
377551,
377552,
},
["Controllore del Fuoco"] = {
377545,
},
["Controllore della Tempesta"] = {
377548,
},
["Controllore del Ghiaccio"] = {
377549,
},
["Controllore della Terra"] = {
377550,
},
["Visage Combat Tracker [DNT]"] = {
377553,
},
["Frusta di Viticci"] = {
377559,
458493,
458497,
},
["Eruzione Temporale"] = {
377561,
377565,
393044,
393045,
394137,
},
["Veicolo Tiro a Segno"] = {
377564,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cheer [DNT]"] = {
377567,
},
["Assalto dello Tsunami"] = {
377570,
},
["[DND] Water Beam"] = {
377575,
},
["Collect Chieftain Offering (DNT)"] = {
377576,
},
["Echi Putridi"] = {
377580,
},
["Corona del Vincitore"] = {
377581,
377797,
401572,
},
["Rigenerazione Ferite"] = {
377585,
},
["Frenesia dei Ghoul"] = {
377587,
377588,
377589,
},
["Morbosità"] = {
377592,
},
["Salto in Picchiata"] = {
377595,
377604,
377660,
},
["Ancient Hint Convo (DNT)"] = {
377601,
},
["Squartamento del Drago"] = {
377609,
},
["Ala dell'Uragano"] = {
377612,
377615,
377617,
381968,
1239364,
},
["Scheggia di Terra"] = {
377619,
390982,
397334,
},
["Rifornimenti del Consorzio degli Artigiani"] = {
377621,
},
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["Berserk: Aggressività Libera"] = {
377623,
},
["Ping Toddy Ch2Q1 Accept"] = {
377630,
},
["[DNT] Decay Infection Kill Credit"] = {
377631,
},
["Ping Toddy Ch2Q1 Staff Received"] = {
377632,
},
["Wind Cast - generic, hands, 1.5 second cast [DNT]"] = {
377635,
},
["Fede Fortunata Esageratamente Lussuosa"] = {
377638,
377639,
},
["Osso Frantumante"] = {
377640,
377642,
},
["Disintegration Halo TEST"] = {
377643,
},
["Test di Gioco"] = {
377644,
388389,
388914,
404579,
427286,
},
["Brontolio di Rinforzo"] = {
377646,
},
["Emanazioni Capricciose"] = {
377648,
},
["Energizzazione Signora della Guerra Sargha"] = {
377650,
},
["Battle Roar>Dodge [DNT]"] = {
377653,
},
["Sparring Aura: AttackUnarmed/Battle Roar [DNT]"] = {
377654,
},
["Strappo del Cuore"] = {
377655,
377656,
},
["[DNT] Guidance Visuals"] = {
377657,
378844,
},
["Fauci Elettrificate"] = {
377658,
388815,
393898,
395906,
395907,
},
["Assalti Toccati dalla Terra"] = {
377661,
377669,
},
["Titan Door Beam 1"] = {
377664,
},
["Flussi Temporali Ricorrenti"] = {
377665,
},
["Holding Offering - Left Hand (DNT)"] = {
377666,
},
["[DNT] Gnoll Holding Meet/Channeling Emote"] = {
377667,
},
["Legame Perpetuo"] = {
377668,
},
["[DNT] Nova Visual"] = {
377672,
439029,
},
["Time Mote Visual [DNT]"] = {
377673,
},
["Piazzamento Trappola per Anatre"] = {
377679,
},
["Cosmetic - Stuck in a Trap"] = {
377681,
},
["Lettura Tavolette"] = {
377687,
},
["Mina Strisciante Riciclata"] = {
377689,
377690,
377701,
},
["Solo Gas, Niente Freni"] = {
377696,
},
["Apriti Sesamo"] = {
377698,
},
["Wind Cast - generic, hands, 8 sec cast [DNT]"] = {
377706,
},
["Sblocco Impeto Turbinante"] = {
377709,
},
["Channel: Earth Pool + Throw Orbs - Missile [DNT]"] = {
377716,
},
["Channel: Earth Pool + Throw Orbs [DNT]"] = {
377717,
},
["Costituzione Antica"] = {
377723,
},
["Vulnerabilità Sistemica"] = {
377724,
},
["[DNT] Tuskarr Hold Ladle"] = {
377725,
},
["DEPRECATE - Boy Are My Wings Tired [DNT]"] = {
377730,
},
["Linguafrusta"] = {
377731,
},
["Morso Scheggiato"] = {
377732,
},
["Spawn Hidden Creature - Event 001"] = {
377733,
},
["[DNT] Funeral Boat Base Visual"] = {
377734,
},
["[DNT] Funeral Boat Visuals"] = {
377735,
},
["[DNT] Funeral Boat QUEST Visual"] = {
377736,
},
["Recently Judged (DNT)"] = {
377740,
},
["Giudicato Immeritevole"] = {
377744,
},
["Giudicato Meritevole"] = {
377746,
},
["Ascensione Fanghiglie!"] = {
377747,
378121,
},
["Centaur Hunt Hidden Creature Area Trigger 001"] = {
377748,
},
["Fanghiglie Infangate"] = {
377750,
},
["Convergent Prism - Beam Visual (Yellow) (DNT)"] = {
377751,
},
["Costruzione Trappola"] = {
377752,
},
["Partenza Comandante delle Scaglie Sandovren"] = {
377753,
},
["Convergent Prism - Beam Visual (Orange) (DNT)"] = {
377754,
},
["Convergent Prism - Beam Visual (Purple) (DNT)"] = {
377756,
},
["Congelamento Trappola Bolla di Stasi"] = {
377764,
},
["Partenza Comandante delle Scaglie Viridia"] = {
377768,
},
["[DEPRECATED] Kill Credit: Key [DNT]"] = {
377773,
},
["Berserk: Persistenza"] = {
377779,
},
["Fratture Scheletriche"] = {
377780,
},
["Visione Sconcertante"] = {
377782,
},
["Nutrimento Fruttafronda Selvatica"] = {
377783,
377869,
377899,
},
["Remove Aura [DNT]"] = {
377785,
377788,
},
["Dissoluzione Beneficio Personaggio"] = {
377790,
},
["Beneficio Personaggio"] = {
377794,
},
["Ping Talismano"] = {
377795,
397271,
},
["Recupero Naturale"] = {
377796,
},
["Congelamento Raggio"] = {
377798,
},
["Nutrito di Recente"] = {
377800,
443857,
1282987,
},
["Knockdown + Event (DNT)"] = {
377803,
},
["Statuetta di Kalu'ak"] = {
377804,
377823,
378091,
378092,
},
["Cosmetic - Earth Elemental Channel"] = {
377808,
},
["[DNT] AI Cast: 10Z1-WQ09"] = {
377815,
},
["Stasi di Bolle Ricominciata"] = {
377817,
},
["Taglio Persistente"] = {
377819,
},
["Consumato dalla Terra"] = {
377820,
377821,
},
["Crack Open Ice Hole [DND]"] = {
377833,
},
["Naleidea Interactibility Ping"] = {
377834,
},
["Dono del Grande Mare"] = {
377836,
378997,
},
["Impulso d'Attrazione del Verme"] = {
377841,
},
["Sand Trap Appearance [DNT]"] = {
377843,
},
["Dracthyr Reaction Aura [DNT]"] = {
377845,
},
["Channel: Sleep Zzz Breakable (With Aggro Change"] = {
377846,
},
["Dracthyr Reaction Ping [DNT]"] = {
377848,
},
["Anatra Intrappolata"] = {
377851,
},
["Tempo Instabile"] = {
377853,
389002,
},
["Squarcio alla Gola"] = {
377854,
},
["Timeport [DNT]"] = {
377856,
},
["Sputo Infettivo"] = {
377857,
377859,
377864,
450417,
},
["Interact (Summon Zip Line Bunny)"] = {
377863,
},
["Defense Lattice Appearance [DNT]"] = {
377866,
},
["Evocazione: Gulchak"] = {
377870,
377871,
},
["Fendicarne Sequenziale"] = {
377876,
},
["Cosmetic - Ancient of War plus Whelps [DNT]"] = {
377878,
},
["Can Place Net [DNT]"] = {
377882,
},
["Preparazione Rete..."] = {
377883,
},
["Net Timer Aura [DNT]"] = {
377884,
387086,
387097,
},
["Junk Lootable [DNT]"] = {
377890,
386903,
387085,
387101,
},
["Net Looted [DNT]"] = {
377891,
386902,
387092,
387102,
},
["Congelamento Lava"] = {
377892,
},
["Ice Hole Visual [DND]"] = {
377894,
391274,
},
["Recraft Test"] = {
377898,
},
["[DNT] Fire Wave"] = {
377901,
},
["Summon Tuskarr Ghost Vendor (DNT)"] = {
377902,
},
["Zanne Paralizzanti"] = {
377908,
378768,
},
["Espulsione Intrusi"] = {
377912,
473383,
},
["Spawn Hidden Creature - Event 002"] = {
377914,
},
["Cuore in Bottiglia"] = {
377915,
377978,
377981,
377982,
377983,
377984,
377985,
377986,
377987,
377988,
377989,
381803,
381804,
381805,
381806,
381807,
381808,
381809,
381810,
381811,
381812,
381813,
},
["Cono Congelante"] = {
377917,
},
["Centaur Hunt Hidden Creature Area Trigger 002"] = {
377918,
},
["Principiante del Volo Draconico"] = {
377921,
},
["Oltre l'Infinito"] = {
377922,
},
["Banco di Lava"] = {
377923,
},
["Trasporto Cucciolo di Castoro"] = {
377935,
},
["Allungamento Dinamico"] = {
377938,
396756,
},
["Viaggi Rigenerativi"] = {
377939,
396758,
},
["Brama del Cielo"] = {
377940,
396760,
456123,
},
["Searching Through Bag (DNT)"] = {
377942,
377944,
456665,
456668,
},
["Puzzle Boundaries [DNT]"] = {
377946,
},
["Rapide Curative Superiori"] = {
377947,
377950,
},
["Puntatore di Gulchak"] = {
377953,
},
["Play Aggro Audio [DNT]"] = {
377958,
},
["Gulchak Move to Location Ping"] = {
377959,
},
["Occhiali con Lenti Separate"] = {
377960,
},
["Caccia al Brivido"] = {
377964,
456087,
},
["Frenesia di Sangue"] = {
377965,
},
["A Casa in Volo"] = {
377967,
},
["In Fondo al Mar..."] = {
377971,
},
["Aman'thul Chest Shield [DNT]"] = {
377972,
},
["Rilascio Cucciolo di Castoro"] = {
377973,
},
["Anomalous Mote Glow [DNT]"] = {
377974,
},
["Rimozione Cucciolo di Castoro"] = {
377979,
},
["Fervore dei Cacciatori di Maghi"] = {
377980,
378065,
},
["Taglio della Tempesta"] = {
377991,
392712,
1218087,
},
["Rilascio Cucciolo Ferito"] = {
377992,
},
["Rimozione Missione"] = {
378000,
409235,
1234949,
1248080,
},
["Venti Mortali"] = {
378003,
378011,
378103,
},
["Generosità"] = {
378006,
378008,
378009,
},
["Fuoco Primordiale"] = {
378012,
397336,
421402,
424162,
1218113,
},
["Rallied to Victory (DNT)"] = {
378013,
},
["Lancio Macerie"] = {
378017,
378030,
378043,
},
["Frenesia di Squarcio"] = {
378020,
378024,
378029,
393981,
454472,
},
["Faretra Caricata"] = {
378023,
},
["Salto Arcano"] = {
378025,
},
["Pietra Miliare Arcana"] = {
378026,
},
["Azure Archives Flight Button - East (DNT)"] = {
378031,
},
["Oliver on the Shoulder [DNT]"] = {
378042,
},
["Nozdormu Orb Hold [DNT]"] = {
378049,
},
["Newsh Test"] = {
378051,
},
["Wyrm Ping (DNT)"] = {
378059,
},
["Gancio Arcano"] = {
378061,
404204,
},
["Summon Detector (DNT)"] = {
378068,
378069,
},
["Family Reunion (DNT)"] = {
378070,
},
["Khadgar Rescue (DNT)"] = {
378072,
378073,
},
["Tempesta Primordiale"] = {
378083,
386914,
417812,
1218047,
1218090,
1218125,
},
["[DNT] Wind Elevator Visual"] = {
378086,
},
["Venti Ascensionali"] = {
378087,
378088,
389035,
389044,
389045,
389046,
396013,
},
["Cioccolatino"] = {
378093,
},
["Atmosfera Devastante"] = {
378095,
378108,
385803,
385864,
386346,
},
["Kill Credit - Passion Q2/3 [DNT]"] = {
378096,
},
["Kill Credit - Passion Q3 [DNT]"] = {
378098,
},
["Newsh Test Two"] = {
378109,
},
["Balzo Gelido"] = {
378112,
378113,
},
["Tarasek Trasporta Casse"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["Contusione Mareale"] = {
378128,
378129,
455304,
},
["Incoraggiato alla Vittoria"] = {
378134,
378139,
},
["Planata Finta"] = {
378147,
},
["Check Supplying the Consortium Already Complete [DNT]"] = {
378148,
},
["Guscio di Granito"] = {
378149,
},
["Mantello dell'Inferno"] = {
378150,
378162,
},
["Saltarazzo Rubato"] = {
378171,
383614,
383653,
383654,
383657,
383658,
},
["Distribuzione Grano"] = {
378194,
},
["Making a Gift Bonus Reward Q2 [DNT]"] = {
378195,
},
["Ora Dorata"] = {
378196,
378213,
},
["Marchiato per la Macellazione"] = {
378197,
378208,
378229,
378230,
378235,
},
["Inverno Perpetuo"] = {
378198,
},
["Summon Toddy (Main Entry)"] = {
378200,
},
["Summon Naleidea (Main Entry)"] = {
378201,
},
["Esplosione Fusa"] = {
378202,
},
["Ping Toddy Entry (Main)"] = {
378203,
},
["Ping Naleidea Entry (Main)"] = {
378204,
},
["Barbigli Affilati"] = {
378205,
},
["Corsa all'Oro"] = {
378206,
1225876,
},
["Fendenti Assassini"] = {
378207,
389448,
1250476,
},
["Esperto d'Allenamento"] = {
378209,
},
["Preda del Cacciatore"] = {
378210,
378215,
468219,
1220815,
},
["Rilascio Oro"] = {
378214,
378220,
378234,
378982,
},
["Follower Dismiss Ping [DNT]"] = {
378216,
},
["Intossicato"] = {
378218,
378758,
433183,
},
["Vulnerabilità Fusa"] = {
378221,
},
["Ch2Q1 Staff Received"] = {
378224,
},
["Aiuto dello Spirito Anziano"] = {
378225,
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["Dathea autoattack SpellVisualKit"] = {
378231,
},
["Tenacia di Basran"] = {
378233,
378238,
398064,
},
["Summon Stephanie Turner [DNT]"] = {
378239,
},
["Tuskarr Fishing [DNT]"] = {
378240,
},
["Carry Sack [DNT]"] = {
378242,
399672,
},
["Sensi del Cobra"] = {
378244,
},
["Riprova"] = {
378247,
378248,
378251,
378395,
378396,
378398,
378452,
381458,
381487,
381488,
},
["Ping Naleidea Entry (Aspects)"] = {
378249,
},
["Summon Naleidea (Aspects)"] = {
378250,
},
["Has Orb [DNT]"] = {
378252,
},
["Esca per Proto-Draghi"] = {
378253,
378254,
378303,
378304,
378305,
},
["Sguardo Adirato"] = {
378262,
421965,
421968,
421974,
},
["Rimozione Ossessione"] = {
378263,
},
["Making a Gift Bonus Reward Q3 [DNT]"] = {
378264,
},
["Raszageth Dissolve Aura"] = {
378267,
},
["[DNT] Magma Ball Invis Aura"] = {
378276,
},
["[DNT] Fire Wave Visuals"] = {
378284,
},
["Join Demon Creator's Spawn Group [DNT]"] = {
378288,
},
["Hunting Party 002 Aura"] = {
378289,
},
["Hunting Party 003 Aura"] = {
378290,
},
["Hunting Party 004 Aura"] = {
378291,
},
["Hunting Party 005 Aura"] = {
378292,
},
["Hunting Party 006 Aura"] = {
378293,
},
["Hunting Party 007 Aura"] = {
378294,
},
["Hunting Party 008 Aura"] = {
378295,
},
["Hunting Party 009 Aura"] = {
378296,
},
["Hunting Party 010 Aura"] = {
378297,
},
["Hunting Party 011 Aura"] = {
378298,
},
["Hunting Party 012 Aura"] = {
378299,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Cioccolato Appiccicoso"] = {
378302,
},
["Leccata Appiccicosa"] = {
378307,
378309,
381908,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["[DNT] Summon Magma Rock"] = {
378313,
378389,
},
["Ispirazione Selvaggia"] = {
378315,
},
["Tomo Forgiato nel Marciume"] = {
378391,
378393,
},
["Protezione Salmastra"] = {
378394,
},
["Protezione Elettrica"] = {
378400,
378403,
},
["Marea Invernale"] = {
378406,
},
["Iniziativa del Cavalcadraghi"] = {
378409,
388673,
389959,
396957,
},
["Consiglio di Uther"] = {
378425,
},
["Poltiglia Corrosiva"] = {
378426,
},
["Terzo Osservatore"] = {
378431,
},
["Volo Alleggerito"] = {
378437,
},
["Fiamma Rovistante"] = {
378438,
},
["Raggio della Porta dei Titani 2"] = {
378439,
},
["Evocazione: Colossale Massiccio"] = {
378440,
388965,
},
["Istinti Selvaggi"] = {
378442,
424567,
},
["Coraggio d'Ossidiana"] = {
378444,
},
["Eject (DNT)"] = {
378447,
468719,
},
["Gelo Infranto"] = {
378448,
},
["Credito Struttura Sbloccata"] = {
378450,
},
["Separazione della Terra"] = {
378454,
455255,
455274,
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["Dono del Devastamondi"] = {
378461,
378462,
},
["Manto Nullificante"] = {
378464,
383610,
383618,
1241352,
},
["[DNT] Eruption - Targetting"] = {
378598,
},
["Incubo Bianco Pesante"] = {
378731,
378746,
378754,
},
["Dardo Titanico"] = {
378733,
378735,
},
["Rituale Draconico"] = {
378734,
},
["Ordine di Assassinio"] = {
378740,
},
["Squalo di Lava"] = {
378741,
391133,
},
["Summon Illusion Draconic Ritual [DNT]"] = {
378742,
378763,
},
["Branco Feroce"] = {
378745,
378747,
},
["Ping Toddy - Hall of Aspects Quest Complete"] = {
378752,
},
["Zelo di Marcus Ferren"] = {
378762,
},
["Accuratezza Assassina"] = {
378765,
},
["Mira Concentrata"] = {
378767,
391685,
},
["Colpo Mortale Migliorato"] = {
378769,
},
["Caricamento Rapido"] = {
378771,
378772,
385646,
},
["Epurazione Superiore"] = {
378773,
},
["Guida del Proto-Draco"] = {
378778,
},
["Taglio Febbrile"] = {
378780,
378781,
},
["Pietrartigli Devastanti"] = {
378787,
},
["Calcaombra"] = {
378807,
},
["Slancio delle Braci"] = {
378811,
},
["Conflagrazione di Magma"] = {
378818,
},
["Occhio Elementale"] = {
378830,
},
["Squartamento Magia"] = {
378832,
},
["Dardo Putrescente"] = {
378835,
392738,
392744,
},
["Detriti Frammentati"] = {
378836,
378858,
378861,
378984,
387941,
387945,
387956,
387962,
388027,
388028,
388036,
388041,
388043,
392856,
392858,
392859,
392860,
392863,
392864,
392866,
392869,
392876,
397620,
397701,
},
["Presenza di Smeraldo"] = {
378837,
},
["Benedizione dell'Inferno"] = {
378841,
410261,
410263,
410265,
},
["[DNT] Interact Corpse - Effects"] = {
378842,
},
["Ostilità Concentrata"] = {
378845,
},
["Sete di Gelo"] = {
378848,
378849,
},
["Salva Arcana"] = {
378850,
378851,
384452,
1216250,
1216253,
1242974,
1272965,
1293512,
1293513,
},
["Uscita dall'Asilo della Guerra"] = {
378852,
},
["Fine Congelamento"] = {
378886,
},
["Schianto di Gelo"] = {
378901,
378906,
},
["Cecchino Critico"] = {
378907,
},
["Munizioni Pesanti"] = {
378910,
},
["Munizioni Leggere"] = {
378913,
},
["Perforazione Artica"] = {
378922,
},
["Evocazione: Guardiano dello Zefiro"] = {
378926,
},
["Sogno Lucido"] = {
378935,
378959,
},
["Esperto di Esplosivi"] = {
378937,
},
["Bordi Affilati"] = {
378948,
},
["Vantaggio Tattico"] = {
378951,
1261051,
1261185,
},
["Focus di Lancia"] = {
378953,
},
["Mancato!"] = {
378954,
391407,
1226243,
1263851,
},
["Famiglio Assassino"] = {
378955,
},
["Generic - Quest Credit on Heal Proc 03 - Remove Aura"] = {
378960,
},
["Alleato Energetico"] = {
378961,
},
["Duo Letale"] = {
378962,
397568,
},
["Folate di Ohn'ahra"] = {
378967,
388367,
},
["NPC Self Cast Channel:Setting the Defence Quest [DNS]"] = {
378969,
},
["Ruzzolamento Aereo"] = {
378970,
},
["Generic - Quest Credit on Heal Proc 00 - Aura Applicator"] = {
378972,
},
["Scudo Bastione della Luce"] = {
378974,
},
["Dracthyr Starting Experience - Stormwind Gate Scene [DNT]"] = {
378975,
},
["Barriera della Console Principale"] = {
378976,
},
["Venti d'Uragano"] = {
378977,
378978,
},
["Splash [DNT]"] = {
378980,
418089,
},
["Final Conversation Credit"] = {
378981,
},
["Final Conversation Credit Delay"] = {
378985,
},
["Insegnamenti di Lycara"] = {
378988,
378989,
378990,
378991,
378992,
},
["Furia della Matriarca"] = {
378993,
},
["Scatto Letale"] = {
378995,
},
["Manganello"] = {
379005,
394119,
},
["Forza della Convinzione"] = {
379008,
},
["Bolla Arcana della Console"] = {
379016,
},
["Create Spicy Centaur Recipe (DNT)"] = {
379030,
},
["Lancio Dragobestia sulla Console"] = {
379031,
},
["Ululato Malvagio"] = {
379033,
404898,
},
["Visage Form Override Aura [DNT]"] = {
379037,
},
["Canalizzazione del Manipolatore Arcano sulla Console"] = {
379038,
},
["Fede nella Luce"] = {
379041,
379043,
},
["Taglio Prosciugante"] = {
379044,
},
["Freddo Scheggiante"] = {
379049,
},
["Barriera Congelante"] = {
379052,
379080,
381590,
381591,
},
["Birra Draconica Finemente Invecchiata"] = {
379076,
},
["Protezione Rigenerativa"] = {
379134,
381246,
391915,
391916,
},
["Potenziamento del Sigillo"] = {
379256,
},
["[DNT] Create Tuesday Item - Tea Leaves"] = {
379377,
},
["Invocazione Accelerata"] = {
379391,
},
["[DNT] Create Thursday Item"] = {
379392,
},
["[DNT] Create Sunday Item + Summon"] = {
379393,
},
["Spine Lanciate"] = {
379395,
379403,
379405,
379407,
},
["Spine Fiorenti"] = {
379396,
379422,
},
["Anomalia Bizzarra delle Rovine di Karnthar"] = {
379398,
},
["Credito Interazione col Registro del Guardiano"] = {
379400,
},
["Lancio Lava"] = {
379404,
379406,
379408,
379410,
381329,
393538,
393540,
393542,
393543,
393553,
393554,
394969,
394970,
394971,
394972,
394973,
410609,
410641,
},
["Nebbia del Decadimento"] = {
379409,
379425,
384659,
},
["Evocazione: Instillatore Instabile"] = {
379412,
396000,
},
["Ira del Granbastone Potenziato"] = {
379413,
379419,
380483,
390711,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
},
["Potenziamento Granbastone"] = {
379417,
392194,
},
["Summon Toddy"] = {
379421,
},
["Presenza Risvegliata"] = {
379423,
},
["Anomalia delle Rovine di Karnthar"] = {
379424,
},
["Tempesta Burrascosa"] = {
379493,
380161,
380163,
1281841,
1281897,
1281900,
},
["Corrente Protettiva"] = {
379494,
381675,
385538,
},
["Lancia d'Ossa degli Uktulut"] = {
379720,
},
["Summon Illusion Ritual [DNT]"] = {
379757,
},
["Cancel Tuskarr Spear Aura [DNT]"] = {
379787,
},
["Gnoll Daggers in Tuskarr Visual (DNT)"] = {
379890,
},
["[DNT] Fish Interact - Ping 1"] = {
379984,
},
["Veleno Potente"] = {
379985,
380148,
395630,
1311516,
1311521,
1311524,
},
["[DNT] Channel Floating Scroll"] = {
379988,
},
["Hall of Aspects Attacker Ping 2"] = {
379989,
},
["Hall of Aspects Attacker Ping 3"] = {
379990,
},
["Hall of Aspects Attacker Ping 4"] = {
379991,
},
["Hall of Aspects Attacker Ping 5"] = {
379992,
},
["Hall of Aspects Ping Construct"] = {
379997,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Dead)"] = {
379998,
},
["Scatto della Celerità"] = {
379999,
},
["Scatto della Probabilità di Critico"] = {
380014,
},
["Scatto della Maestria"] = {
380015,
},
["Folate Residue"] = {
380016,
385346,
},
["Scatto della Versatilità"] = {
380017,
},
["Celerità Assorbita"] = {
380038,
},
["Probabilità di Critico Assorbita"] = {
380061,
},
["Maestria Assorbita"] = {
380083,
},
["Versatilità Assorbita"] = {
380115,
},
["Toddy della Sala degli Aspetti"] = {
380149,
},
["Blue Dragon Battle (DNT)"] = {
380150,
},
["Kill Credit: Dummy Destroyed [DNT]"] = {
380155,
},
["Rimozione Putrefazione Incursione"] = {
380156,
},
["Training Dummy Aura A [DNT]"] = {
380157,
},
["Training Dummy Aura B [DNT]"] = {
380158,
},
["Area Trigger: Staff [DNT]"] = {
380159,
},
["Training Dummy Aura D [DNT]"] = {
380160,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Summon Lunker (Lava)"] = {
380169,
},
["Granbastone Potenziato della Custode della Progenie"] = {
380174,
380176,
380682,
381349,
},
["Forgiapietra delle Spalle delle Segrete"] = {
380183,
},
["Forgiapietra del Torso delle Segrete"] = {
380184,
},
["Forgiapietra delle Mani delle Segrete"] = {
380185,
},
["Forgiapietra delle Gambe delle Segrete"] = {
380186,
},
["Forgiapietra della Testa delle Segrete"] = {
380187,
},
["Risolutezza del Crociato"] = {
380188,
383843,
},
["Dragone Banchettante"] = {
380482,
},
["Raffica di Pietre"] = {
380485,
380487,
380557,
381298,
383460,
383461,
383462,
386352,
386360,
386381,
389284,
389555,
397725,
1228449,
1228462,
1228473,
1229341,
1230365,
1230480,
},
["Channel: Cook Gorloc Eggs (Goblin Male) [DNT]"] = {
380751,
},
["FX Test Breath Channel [DNT]"] = {
380774,
},
["[DNT] Ping Baby"] = {
381236,
},
["MAD WITH TREASURE!!!"] = {
381239,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["[DNT] MAD WITH TREASURE!!! - Periodic"] = {
381245,
},
["[DNT] Necromancer Cosmetic Aura"] = {
381247,
},
["Scaglie Elettriche"] = {
381249,
381250,
389202,
470712,
470715,
1251538,
1251541,
},
["Sferzata Elettrica"] = {
381251,
391585,
},
["[DND] Call for Boss"] = {
381252,
},
["Terra Risvegliata"] = {
381253,
381315,
381486,
382537,
382595,
382776,
382812,
382823,
387347,
395686,
397764,
397779,
},
["Aura Salvataggio Sferzata Elettrica"] = {
381254,
},
["Pergamena dei Saldi"] = {
381258,
384486,
384487,
385197,
},
["I'm a Template Character"] = {
381259,
},
["Luogo di Carica 001"] = {
381261,
},
["Insegna degli Artigiani"] = {
381262,
381547,
},
["Luogo di Carica 000"] = {
381263,
},
["Fiala della Rapidità di Mano Aerata"] = {
381264,
381270,
393665,
393689,
393692,
395802,
},
["Luogo di Carica 002"] = {
381265,
},
["Luogo di Carica 003"] = {
381267,
},
["Luogo di Carica 004"] = {
381268,
},
["Luogo di Carica 005"] = {
381269,
},
["Cancel Charge Auras"] = {
381271,
},
["Artiglio Arricciato di Squarciamorte"] = {
381274,
},
["RP Chat Bubble on Merithra"] = {
381279,
},
["Kid Alert (DNT)"] = {
381283,
},
["Catalogazione"] = {
381284,
407888,
1221738,
},
["Summon Kid"] = {
381287,
},
["Pillar of Light"] = {
381291,
},
["Crab Shackle Chain Beam [DNT]"] = {
381295,
},
["Channel: Hold Lantern (Explorers, Uldaman) (Kul Tiran Female Only) [DNT]"] = {
381296,
},
["Oshigol Slap Aura"] = {
381297,
},
["[DNT] Carrying"] = {
381299,
},
["Tamburi di Pelle Ferina"] = {
381301,
408918,
},
["Energia Crescente"] = {
381302,
381306,
384406,
397367,
},
["Respinta del Pugno Gigante"] = {
381303,
},
["Acque delle Cascate"] = {
381304,
381312,
},
["[DND] JZB Test Spell Channel"] = {
381309,
},
["[DNT] Channel: Read Floating Book (Dragon)"] = {
381314,
},
["[DND] JZB Test Spell Application Tracker"] = {
381316,
},
["Imbrigliamento Energia"] = {
381319,
},
["Raggio Scansionatore CANALIZZAZIONE FUNZIONANTE"] = {
381324,
},
["Weapons in Mammoth Visual (DNT)"] = {
381325,
},
["[DNT] Teleport to Seat of the Aspects"] = {
381326,
},
["Forza Lancio Pugno"] = {
381327,
},
["[DND] Locked Out"] = {
381330,
},
["Nucleo d'Infusione"] = {
381331,
381333,
381334,
381335,
},
["Remove lantern aura [DNT]"] = {
381336,
},
["[DNT] Channel Arcane"] = {
381337,
},
["Channel: A.F Kay Eat Cupcake [DNT]"] = {
381338,
},
["Cattura Alalucente Festeggiante"] = {
381339,
},
["Rete per Alalucente"] = {
381340,
},
["Canalizzazione della Console"] = {
381341,
},
["Raggio della Folgore di Lathos"] = {
381342,
},
["Maschera Rimossa"] = {
381343,
},
["Summon Ice Fishing Pool [DND]"] = {
381348,
},
["[DNT] Pushing Wind - Audio RTPC Aura"] = {
381350,
},
["[DNT] Pushing Wind - Cancel Audio Aura"] = {
381351,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene [DNT]"] = {
381355,
},
["Sali Minerali"] = {
381363,
},
["Spezie Esotiche Assortite"] = {
381364,
},
["Patata Doppiamente Arrosto"] = {
381365,
},
["Formaggio e Quaccherini"] = {
381367,
},
["Merenda di Sgombro"] = {
381368,
},
["Proteina Probabile"] = {
381369,
},
["Guazzetto di Bivalve Agrodolce"] = {
381370,
},
["Colazione dei Campioni Draconici"] = {
381371,
},
["Contorno di Insalata"] = {
381373,
},
["Cancel Aura (DNT)"] = {
381374,
456482,
456672,
456888,
456949,
463809,
1239737,
},
["Coltello Incredibilmente Affilato"] = {
381375,
},
["Cono di Neve"] = {
381376,
382729,
},
["Muffin Gelatinoso"] = {
381377,
382761,
},
["Torta Celebrativa"] = {
381378,
382880,
},
["Sensi Decaduti"] = {
381379,
381387,
381694,
454471,
},
["Dolcetto Saporito dei Cuccioli"] = {
381380,
382909,
},
["Acqua Acidula"] = {
381381,
},
["Sputo di Drago Delizioso"] = {
381382,
},
["Tè Spumoso"] = {
381383,
},
["Bistecche di Drospo Cornuto Carbonizzate"] = {
381385,
},
["Uova di Basilisco Strapazzate"] = {
381386,
},
["Kebab di Mammut Superspeziato"] = {
381388,
},
["Cibo Ottimisticamente Sano"] = {
381389,
},
["Gossip conversation [DNT]"] = {
381390,
},
["Disfatta Tempestiva"] = {
381391,
},
["Filetto di Zanne"] = {
381392,
},
["Sorpresa di Mare"] = {
381393,
},
["Tortino di Pesce in Crosta di Sale"] = {
381395,
},
["Bastoncini di Pesce Energetici"] = {
381396,
},
["Piatto di Pesce Aromatico"] = {
381397,
},
["Mistura di Pesce di Mare Sfrigolante"] = {
381398,
},
["Vendetta, Servire Fredda"] = {
381399,
},
["Taglialingua Milleossa"] = {
381400,
},
["Grande Mare Ceruleo"] = {
381402,
},
["Arrosto di Bruffalon Brasato"] = {
381403,
},
["Picnic di Rivalunga"] = {
381404,
},
["Anatra Arrosto Deliziosa"] = {
381407,
},
["Barbigli di Ghiaccio"] = {
381408,
},
["Training Dummy Aura C [DNT]"] = {
381409,
},
["Misto di Carni Salate"] = {
381411,
},
["Biscotto della Fortuna Predestinato"] = {
381412,
},
["Stufato Abbondante di Yusa"] = {
381413,
382423,
},
["Riverenza di Gral"] = {
381415,
},
["Venerazione di Gral"] = {
381417,
},
["Devozione di Gral"] = {
381418,
},
["Scorta di Delizie Draconiche"] = {
381420,
383141,
},
["Scanner Beam SPELL TRIGGER"] = {
381421,
},
["Generic Target Visual [DNT]"] = {
381422,
444832,
458405,
1262684,
},
["Breath Fire [DNT]"] = {
381425,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["Pillar of Flame Effect [DNT]"] = {
381428,
},
["Start Quest (DNT)"] = {
381433,
381443,
},
["Debug - Print Caster and Target [DND]"] = {
381434,
},
["Chieftain holding Ipko [DNT]"] = {
381435,
},
["Assalto Bollente"] = {
381438,
},
["[DNT] Teleport to Tyrhold"] = {
381445,
},
["Fishing (Chen Stormstout Pole + Ducky Bobber) [DNT]"] = {
381448,
},
["Aura: Zen Flight [DNT]"] = {
381449,
381456,
},
["Dragonspawn Cast While Moving, Blue [DNT]"] = {
381450,
},
["Principi del Volteggio"] = {
381451,
},
["[DNT] Monday Item - Send Event"] = {
381452,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["10.0 Explorers - Ch1Q3 - No Quest to Give - Ping Naleidea to Leave"] = {
381457,
},
["Create Yusa's Hearty Stew Recipe (DNT)"] = {
381459,
},
["Trucco Malefico"] = {
381463,
381466,
},
["Dragonspawn Pink Sunlasses  [DNT]"] = {
381465,
},
["Personal Spotlight [DNT]"] = {
381467,
},
["Presa del Puledro"] = {
381468,
},
["[DNT] Create Monday Item"] = {
381469,
},
["Totem del Trucco Malefico"] = {
381470,
},
["Frammento di Lancia Dirompente"] = {
381471,
381475,
381484,
381586,
},
["[DNT] Ultimate Cover"] = {
381477,
},
["Dracthyr Reaction to Flight Ping [DNT]"] = {
381478,
},
["Dracthyr Reaction to Fire Breathing Ping [DNT]"] = {
381479,
},
["[DNT] Create Thursday Item - Summon Fish - 2"] = {
381480,
},
["[DNT] Create Thursday Item w/ Summon Spell"] = {
381481,
},
["Forgiafuoco"] = {
381482,
},
["Declassazione"] = {
381490,
381491,
381492,
381493,
388387,
},
["Ruggito del Risveglio"] = {
381497,
381507,
381511,
},
["[DNT] Get Scale"] = {
381498,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
383007,
},
["Riassegnazione Volo Draconico"] = {
381500,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Apprendimento Volo Draconico"] = {
381506,
381569,
381571,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["Picchiatempesta"] = {
381512,
381513,
381514,
381515,
},
["Nubifragio Interrompente"] = {
381516,
},
["Soffio di Fuoco Fragoroso"] = {
381525,
381526,
381969,
1312684,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Telix Corno Tempestoso"] = {
381529,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["Impatti Pesanti"] = {
381535,
381548,
},
["Muco Gelido"] = {
381537,
381538,
},
["[DNT] Passive Arcane Pedestal Visual"] = {
381541,
},
["[DNT] Create Sunday Item - Summon Toad"] = {
381546,
},
["[DNT] Create Sunday Item"] = {
381551,
},
["Stick in Mouth (DNT)"] = {
381554,
},
["Ricettacolo Elementale Temporaneo"] = {
381555,
381581,
381715,
381767,
},
["Venti Concentrati"] = {
381556,
},
["Evocazione: Aquila del Vento Corrotta"] = {
381557,
},
["Credito Missione Ricettacolo Elementale Temporaneo"] = {
381561,
},
["Raccolta Tartufo"] = {
381563,
429927,
},
["[DNT] Enable Marked for Butchery"] = {
381565,
},
["[DNT] Enable Gash Frenzy"] = {
381566,
},
["[DNT] Enable Bladestorm"] = {
381567,
},
["[DNT] Enable Greater Healing Rapids"] = {
381568,
},
["[DNT] 10FX Fire Beam -> STATE_OMNI"] = {
381572,
},
["[DNT] Passive Arcane Energy Visual"] = {
381573,
},
["Squarcio della Magia"] = {
381582,
},
["Soffio di Fulmini Volanti"] = {
381583,
},
["Kyrakka"] = {
381589,
382478,
382479,
382480,
382520,
382521,
382677,
398294,
398295,
398299,
},
["Schianto Tonante"] = {
381593,
454383,
454384,
454386,
},
["[DNT] Enable Ult"] = {
381594,
},
["Sputainferno"] = {
381602,
381605,
381606,
381607,
381862,
381864,
382299,
384494,
1309548,
},
["Accelerazione dell'Orologio da Tasca"] = {
381609,
},
["[DND] Summon Quaking Spike"] = {
381611,
},
["Lame da Guerra degli Illidari"] = {
381616,
},
["Versatilità del Ladro"] = {
381619,
},
["Imboscata Migliorata"] = {
381620,
},
["Parsimonia"] = {
381621,
1264993,
1265692,
1265693,
1265694,
1265695,
1265696,
1265697,
1265698,
1265699,
1265700,
},
["Precisione di Lancio"] = {
381629,
},
["Garrota Migliorata"] = {
381632,
392401,
392403,
},
["[DNT] In Training Area"] = {
381633,
},
["Veleni Malvagi"] = {
381634,
},
["Rituale della Terra"] = {
381635,
386923,
},
["[DNT] Backup Renewed Proto-Drake"] = {
381636,
},
["Dose Letale"] = {
381640,
},
["Mage Portal"] = {
381642,
},
["Dragon Orb Tracker (DNT)"] = {
381643,
},
["Radiosità Interiore"] = {
381644,
386405,
450720,
},
["Stato Caotico"] = {
381645,
},
["[DND] Elemental Artifact"] = {
381646,
381762,
},
["Viaggiatore tra i Piani"] = {
381647,
},
["[DND] Elemental Artifact Turn In"] = {
381648,
381717,
},
["Osservatorio della Vetta"] = {
381651,
},
["Runa Elementale"] = {
381656,
},
["Decelerazione Temporale"] = {
381660,
382801,
383726,
396211,
1230569,
},
["Cosmetic - Holding a Log"] = {
381661,
},
["Tempesta Incandescente"] = {
381662,
381663,
381670,
},
["Veleno Amplificante"] = {
381664,
383414,
394328,
},
["Cosmetic - Holding a Large Stick"] = {
381665,
},
["Consapevolezza Concentrata"] = {
381666,
381668,
},
["[DND] Elemental Artifact Interact"] = {
381671,
381763,
396926,
396931,
},
["Seguire il Flusso"] = {
381678,
},
["Trasporto Energia Instabile"] = {
381680,
},
["Fine Preda"] = {
381681,
},
["Pugnalata Rapida"] = {
381683,
381692,
},
["Vibrante di Vita"] = {
381684,
381689,
},
["Turbinio Vivente"] = {
381685,
381701,
384327,
384331,
396075,
},
["Folate Instabili"] = {
381688,
381980,
388557,
388562,
398331,
398335,
},
["Difesa della Tempesta"] = {
381690,
},
["Potere travolgente!"] = {
381691,
},
["Energia Arcana Stabilizzata"] = {
381695,
383491,
},
["Event Timer [DNT]"] = {
381696,
},
["10.0 Explorers - Ch1Q4 - Ping Naleidea to Leave"] = {
381697,
},
["Tempesta della Forgia Accesa"] = {
381699,
381700,
},
["Raggio della Piattaforma di Salto dalla Terra al Fuoco"] = {
381702,
},
["10.0 Explorers - Ch1Q5 - Ping Naleidea to Leave"] = {
381703,
},
["Scaglia di Mammut Mutato"] = {
381705,
381727,
},
["Cosmetic - Sleep Zzz - Very Small Zs"] = {
381710,
},
["Drospetti Spaventati"] = {
381711,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Espulsione Drospetti"] = {
381713,
},
["Nube della Pioggia Triste"] = {
381714,
},
["Cappello Moderno"] = {
381716,
381719,
},
["Temporary Elemental Vessel Quest Credit"] = {
381718,
},
["[DNT] Vision of the Past"] = {
381722,
389172,
403792,
403960,
408613,
411387,
},
["Loot Supplies - No Spawn (DNT)"] = {
381723,
},
["[DNT] Summon Rift - 1a - Timelings"] = {
381728,
},
["[DNT] Summon Rift - 1b - Timeling + Quillboar"] = {
381730,
},
["[DNT] Summon Rift - 3a - Corgi"] = {
381733,
},
["Pietra del Protettore Ancestrale"] = {
381734,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["Draghetti Legati"] = {
381736,
},
["[DNT] Summon Rift - 2a - Raptor"] = {
381739,
},
["[DNT] Summon Rift - 4a - Murloc"] = {
381744,
},
["Legame Primordiale"] = {
381755,
1279819,
},
["Schiaffo del Tentacolo Mutato"] = {
381760,
},
["Maledizione di Permagelo"] = {
381765,
},
["Spoglie di Neltharus"] = {
381766,
381768,
381954,
381955,
381956,
381957,
},
["Fermezza dei Kalu'ak"] = {
381769,
},
["[DND] Summon Eruption"] = {
381771,
},
["Scioglimento del Flusso"] = {
381776,
381777,
},
["Fiamme del Signore del Fuoco"] = {
381784,
},
["Oltre e Sempre Oltre"] = {
381787,
},
["Missili di Terra"] = {
381791,
},
["Carica salto dal Fuoco alla Terra"] = {
381792,
},
["Immunità alla Piattaforma di Salto dei Titani"] = {
381793,
},
["Rimozione Immunità della Piattaforma di Salto dei Titani"] = {
381794,
},
["Piattaforma di Salto dei Titani"] = {
381795,
},
["Carica del Salto dalla Terra al Fuoco"] = {
381796,
},
["Ricetta di Zoldyck"] = {
381798,
},
["Lame Temprate dei Draghi"] = {
381801,
},
["Carneficina Indiscriminata"] = {
381802,
385747,
385754,
},
["[DNT] Dragon Glyph"] = {
381814,
},
["Totem del Decadimento"] = {
381821,
382066,
},
["Decomposizione"] = {
381823,
455398,
458233,
458264,
},
["Raszageth Debug - Kill Elementals"] = {
381829,
},
["[DNT] Summon Rift - 2b - Raptor + Timeling"] = {
381831,
},
["[DNT] Summon Rift - 3b - Timelings + Corgi"] = {
381832,
},
["[DNT] Summon Rift - 4b - Timelings + Murloc"] = {
381833,
},
["Forza Improvvisa"] = {
381836,
},
["[DND] Quest Tracking Data Storage"] = {
381841,
},
["Ice Burrow [DNT]"] = {
381842,
},
["Ping Fuga di Naleidea"] = {
381844,
},
["Sventagliata"] = {
381846,
},
["Imbracatura Regale Prototipo Rifinita"] = {
381848,
},
["Imbracatura dell'Esploratore Prototipo Finita"] = {
381849,
},
["[DNT] Wiggly Plant Pully Thing Pull Complete"] = {
381851,
},
["Attraversamento..."] = {
381853,
381854,
381855,
385795,
385796,
385797,
385798,
385799,
385800,
},
["Murocchiali"] = {
381856,
},
["Collettore d'Energia"] = {
381858,
},
["Driade Onoraria"] = {
381859,
},
["[DNT]Summon Whelpling"] = {
381861,
381904,
381905,
381906,
381907,
},
["Tempesta di Vento Vorace"] = {
381863,
},
["[DNT] Pulling Wiggly Plant Pully Thing - Beam"] = {
381869,
},
["Sostentamento del Calcacieli"] = {
381870,
},
["Caccia del Calcacielo"] = {
381871,
},
["Secondo Sedile"] = {
381873,
},
["[DND] Stolen Supplies Target"] = {
381875,
},
["[DNT] Talk to Thomas - Wonders of the World"] = {
381876,
},
["Tempra da Combattimento"] = {
381877,
},
["Manovre Agili"] = {
381878,
},
["Perdita di Inibizione"] = {
381879,
},
["[DND] Reclaimed Supplies"] = {
381880,
},
["[DNT] NPC Beam - 2 - UI Override Button"] = {
381886,
},
["[DNT] NPC Beam - 1 - Area Trigger"] = {
381889,
},
["[DNT] Photography Mode - Anim 1"] = {
381890,
},
["[DNT] Photography Mode"] = {
381891,
},
["Borsello Marcio"] = {
381893,
},
["Ruined Wagon [DNT]"] = {
381896,
},
["Blaster Ping (DNT)"] = {
381897,
},
["Felice!"] = {
381899,
},
["Fornitore di Biscotti"] = {
381902,
},
["Cattura della Tempesta di Vento"] = {
381909,
},
["[DNT] Rira Energy Controller"] = {
381910,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Morte Apparente Permanente (Stordimento, Non Tracciabile, Immune)"] = {
381913,
431790,
441883,
441884,
},
["Prevent Kick (DNT)"] = {
381917,
},
["Holding Umbrella [DNT]"] = {
381919,
},
["Mote Disappears [DNT]"] = {
381920,
381963,
},
["Uroboro"] = {
381921,
387350,
},
["Ingegnere Temporale"] = {
381922,
},
["Inalatore d'Anima Ultraccelerato"] = {
381924,
387246,
403879,
},
["Create Air Soul (DNT)"] = {
381925,
},
["Create Earth Soul (DNT)"] = {
381926,
},
["Create Fire Soul (DNT)"] = {
381927,
},
["Create Frost Soul (DNT)"] = {
381928,
},
["Salone del Magma"] = {
381932,
381933,
},
["Lampo Fulminante"] = {
381936,
},
["[DNT] Ping Celormu 1"] = {
381942,
},
["[DNT] Ping Celormu 2"] = {
381943,
},
["[DNT] Ping Celormu 3"] = {
381944,
},
["Malattia di Faglia"] = {
381947,
385973,
},
["[DNT] NPC Beam - 3 - Cancel Auras"] = {
381948,
},
["[DNT] TEST Pose Anim Kits"] = {
381961,
},
["Via delle Correnti Controllate"] = {
381966,
381967,
397621,
},
["[DNT] Teleport to Titan Door"] = {
381970,
},
["Defeated [DNT]"] = {
381972,
},
["Channel: Sandstorm [DNT]"] = {
381975,
},
["Perched Sideways on Tree (DNT)"] = {
381976,
},
["Manifest Evil Presence"] = {
381977,
},
["[DNT] Dragonspawn Casting - Crate Hold"] = {
381979,
384599,
},
["[DNT] Path Marker"] = {
381981,
383148,
388096,
398923,
},
["In Range of Dragonspawn Yelling [DNT]"] = {
381983,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["Tagli Precisi"] = {
381985,
},
["Alchemical Breakthrough Bonus Potions (DNT)"] = {
381986,
},
["Alchemical Breakthrough Bonus Phials (DNT)"] = {
381987,
},
["Sferzatore Rapido"] = {
381988,
},
["Roulette Eterna"] = {
381989,
},
["Dispaccio Sommario"] = {
381990,
},
["10.0 Explorers - Ch1Q3 - Naleidea Offers Next Steps and then Leaves"] = {
381992,
},
["10.0 Explorers - Ch1Q4 - Naleidea Offers Next Steps and then Leaves"] = {
381994,
},
["10.0 Explorers - Ch1Q5 - Naleidea Offers Next Steps and then Leaves"] = {
381995,
},
["Reunion Scene (DNT)"] = {
381997,
},
["Otter Water Jump (DNT)"] = {
381999,
},
["Gnam Bollente"] = {
382002,
382005,
},
["Quaking Cavern [DNT]"] = {
382004,
},
["Cave In [DNT]"] = {
382006,
},
["Lancio Piccone di Efesta"] = {
382013,
},
["Abandon Q66729 (DNT)"] = {
382014,
},
["Carezza..."] = {
382016,
},
["Toccato dal Velo"] = {
382017,
},
["Inondazione Mareale"] = {
382018,
},
["Arma della Terra Benefica"] = {
382021,
382022,
382023,
382024,
},
["Arma della Lingua di Fuoco Migliorata"] = {
382027,
382028,
},
["Maestria nei Totem dell'Acqua"] = {
382030,
},
["Ranna Potenzia il D. E. R."] = {
382031,
},
["Camera dell'Eco"] = {
382032,
},
["Scudi Crescenti"] = {
382033,
},
["J.A.M."] = {
382034,
},
["Summon Tinnak [DND]"] = {
382037,
},
["Elementi Crescenti"] = {
382042,
382043,
},
["Onde Continue"] = {
382046,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Cuore Fissurato di Umbrelskul"] = {
382052,
},
["Display Color Override"] = {
382054,
404575,
408412,
408444,
},
["Quest Controls [DNT]"] = {
382057,
},
["Disturbo di Uldaman"] = {
382059,
},
["Difesa Aerea"] = {
382060,
},
["Ordine: Ricerca"] = {
382061,
382070,
382077,
382121,
384982,
},
["Summon: Survey Disc [DNT]"] = {
382063,
},
["Croaker Name Override [DNT]"] = {
382064,
},
["Espulsione Barile di Drospi"] = {
382065,
},
["Trascinamento Drospetti"] = {
382068,
},
["Energie Risonanti"] = {
382074,
},
["Energie Ronzanti"] = {
382075,
},
["Energie Canore"] = {
382076,
},
["Marchio della Terra dell'Incarnazione"] = {
382078,
},
["Marchio del Gelo dell'Incarnazione"] = {
382079,
},
["Marchio del Fuoco dell'Incarnazione"] = {
382080,
},
["Ispirato dalla Terra"] = {
382081,
},
["Ispirato dal Gelo"] = {
382082,
},
["Ispirato dal Fuoco"] = {
382083,
},
["Nebulizzatore Disinfestante"] = {
382084,
383079,
389146,
392624,
392625,
},
["Giuramento del Primalista"] = {
382085,
},
["Folgori Elettrificate"] = {
382086,
382089,
},
["Improve Harpoon Rope [DND]"] = {
382088,
},
["Ispirato Alchemicamente"] = {
382093,
},
["Forza Concussiva"] = {
382094,
},
["Weeding [DNT, UNUSED]"] = {
382099,
},
["Conduzione Elettrica"] = {
382100,
1296068,
},
["Tomo Nero Antico"] = {
382104,
384144,
385183,
385207,
},
["Baccello di Vita Vibrante"] = {
382108,
384646,
385999,
},
["Dardo della Sentinella"] = {
382111,
},
["Scheggia Putrescente"] = {
382112,
385830,
385838,
},
["Colpo di Geyser"] = {
382115,
},
["Idolo del Decadimento Puro"] = {
382116,
388603,
388606,
388608,
388611,
},
["[DNT] The Duck's Hat"] = {
382117,
},
["Bengala di Segnollazione"] = {
382119,
395874,
395875,
},
["Elettrocuzione Primordiale"] = {
382120,
},
["Furto di Potere"] = {
382126,
},
["Ragnatela Cristallina"] = {
382130,
394618,
},
["Trappola Mortale di Diamante"] = {
382132,
397405,
397407,
397510,
397511,
397746,
},
["Postura Elementale: Ghiaccio"] = {
382133,
},
["Esca per Creature Elusive"] = {
382134,
383132,
442652,
442680,
},
["Annullamento Respinta"] = {
382138,
},
["Corno d'Incursione della Patria"] = {
382139,
387777,
},
["Matrice Risonante"] = {
382141,
383888,
384037,
384792,
},
["Mazzo dell'Inferno di Lunacupa"] = {
382147,
382957,
},
["Egg Sparkles [DNT]"] = {
382158,
},
["Richiamo Animaletto Riconoscente"] = {
382159,
},
["Veglia dell'Assistente"] = {
382161,
},
["Evocazione: Gruppo di Caccia"] = {
382163,
382164,
},
["[DNT] Pose"] = {
382165,
},
["[DND] Reclaimed Supplies Credit"] = {
382166,
},
["Drospo in Festa"] = {
382170,
},
["Pecora del Gregge"] = {
382176,
},
["Schiacciamento Arcano"] = {
382179,
388332,
423688,
1230093,
},
["Apparizione Banchetto Animale"] = {
382180,
},
["Teleport to Embassy [DNT]"] = {
382181,
},
["Tenebre Imminenti"] = {
382182,
},
["Blocker Aura: Primalists [DNT]"] = {
382184,
},
["Blocker Aura: Dragonriders [DNT]"] = {
382185,
},
["Blocker Aura: Djaradin [DNT]"] = {
382186,
},
["Return to Ground [DNT]"] = {
382187,
},
["Ricerca Potere"] = {
382188,
},
["Evocazione: Vento Vorace"] = {
382189,
},
["Ricerca Alleati"] = {
382190,
425036,
},
["Ondata Primordiale Migliorata"] = {
382191,
},
["Ricerca Pericoli"] = {
382192,
},
["Disco di Rilevamento"] = {
382193,
},
["Affinità del Lupo Ancestrale"] = {
382197,
},
["Jump: Dragonriders (JDA)"] = {
382199,
},
["Start RTC: Dragonriders [DNT]"] = {
382200,
},
["Focus Totemico"] = {
382201,
1249675,
},
["Jump Down (JDA)"] = {
382203,
},
["Jump: Djaradin (JDA)"] = {
382204,
},
["Jump: Primalists (JDA)"] = {
382205,
},
["Start RTC: Djaradin [DNT]"] = {
382206,
},
["Start RTC: Primalists [DNT]"] = {
382207,
},
["Clear CDs [DNT]"] = {
382210,
382211,
},
["Venti di Al'Akir"] = {
382215,
382216,
},
["Urto Ampio"] = {
382233,
},
["Letalità"] = {
382238,
1259922,
},
["Assassino a Sangue Freddo"] = {
382245,
},
["Libro in Fiamme"] = {
382248,
},
["[DNT] Crystal Beam - East - 2 - UI Override Button"] = {
382254,
},
["[DND] Winter Veil Tree Area Trigger"] = {
382255,
},
["Spolverata Arcana"] = {
382259,
},
["Stivaletti Veloci"] = {
382260,
},
["Globo della Devastazione"] = {
382261,
382262,
418112,
},
["Dummy aura - argali clone applies aura that is despawn timer, 10 sec [DNT]"] = {
382263,
},
["Furto Temporale"] = {
382264,
382279,
},
["Carica Veemente"] = {
382265,
382267,
382274,
382276,
382277,
382278,
},
["Rigenerazione della Guida del Proto-Draco"] = {
382271,
},
["[DNT] Console Activate"] = {
382273,
},
["Lama Consacrata"] = {
382275,
382522,
404834,
407475,
462970,
},
["[DNT] Spark Waiting"] = {
382283,
},
["[DNT] Flag Achievement Tracking Quest"] = {
382284,
},
["[DNT] Summon Trilvarus"] = {
382285,
},
["Piazzamento Bandiera"] = {
382287,
388269,
444937,
1275626,
},
["Bandiera del Cartografo"] = {
382288,
},
["Perspicacia"] = {
382297,
},
["[DNT] Ritual Olias Rivershaw"] = {
382304,
},
["Arcanocristallizzato"] = {
382307,
382963,
},
["Urto a Terra Potenziato"] = {
382308,
},
["Fisher Photo Eligibility [DNT]"] = {
382313,
382314,
},
["Arma della Terra Benefica Migliorata"] = {
382315,
},
["Estensori di Maniche Sovraccaricati"] = {
382317,
},
["Polsiere Foderate Inutilmente Complesse"] = {
382318,
},
["Polsiere Complesse"] = {
382319,
},
["Guardapolsi Ardui"] = {
382320,
},
["Vecchio Fumetto"] = {
382321,
},
["Carica di Disintegrazione Primordiale"] = {
382322,
384382,
384434,
386507,
},
["Granata Oleosa"] = {
382323,
384141,
392612,
392613,
},
["Modifica: Soffio di Neltharion"] = {
382324,
},
["Blocco di Propulsione dei Proiettili"] = {
382325,
385775,
385939,
385942,
386127,
386136,
},
["Scansionatore Termico ad Alta Intensità"] = {
382326,
386152,
386153,
386154,
386156,
386157,
386158,
386159,
},
["Catasta di Fuochi d'Artificio"] = {
382327,
},
["S.A.L.V.A.T.O.R.E."] = {
382328,
385817,
385819,
385820,
394109,
394114,
},
["Canna da Pesca di Khaz'gorite"] = {
382329,
},
["Recipiente di Combustione delle Creature"] = {
382330,
386690,
386691,
386768,
386771,
386776,
386790,
386792,
386835,
386836,
386837,
386838,
},
["A.N.A.T.R.A."] = {
382331,
386273,
386279,
386313,
386315,
},
["Granata Fasica Appiccicosa"] = {
382333,
384534,
384535,
384536,
384537,
384607,
384608,
386551,
},
["Modifica: Torrettabot d'Allarme"] = {
382334,
},
["Fuoco d'Artificio dello Stormo Verde"] = {
382335,
383731,
},
["A.I.U.T.O."] = {
382336,
},
["Tavolo da Meccanista Portatile"] = {
382337,
384908,
},
["Tavolo dell'Alchimista Portatile"] = {
382338,
384907,
},
["Borsa per Minerali in Pelle Rigogliosa Senza Fondo"] = {
382339,
},
["Forbici per Tessuto di Khaz'gorite a Molla"] = {
382340,
},
["Elmo dello Scavatore di Khaz'gorite"] = {
382341,
},
["Morse di Khaz'gorite di Lapidario"] = {
382342,
},
["Distorsore Gravitazionale"] = {
382343,
384495,
384496,
384501,
384515,
384516,
384518,
384519,
},
["Modifica: Circuito a Terra"] = {
382344,
},
["Fusibili di Sicurezza Assortiti"] = {
382345,
},
["Fili Collegati a Caso"] = {
382346,
},
["Dardo Avvizzente"] = {
382347,
382410,
382412,
},
["Velocizzatore Sovraccaricato"] = {
382348,
},
["Unità di Prevenzione dei Fallimenti Critici"] = {
382349,
384341,
},
["Interruttore di Sicurezza Calibrato"] = {
382350,
},
["Caricatore di Guizzi Curativi"] = {
382351,
385347,
415446,
},
["Bottone I.O.V.I.N.C.O. v10"] = {
382353,
384068,
384071,
},
["Cassa Sospettosamente Ticchettante"] = {
382354,
},
["Recipiente di Combustione delle Creature Maneggevole"] = {
382355,
386839,
386840,
386841,
386842,
386843,
386844,
},
["Distorsore Gravitazionale Maneggevole"] = {
382356,
386582,
386584,
386585,
386587,
386588,
386589,
},
["Carica di Disintegrazione Primordiale Maneggevole"] = {
382357,
386521,
386523,
},
["Cassa Sospettosamente Silenziosa"] = {
382358,
},
["Modifica: Supercollisorebot"] = {
382359,
},
["Ingranaggio Affilato"] = {
382361,
},
["Ingranaggio che Ticchetta Rapidamente"] = {
382362,
},
["Ingranaggio Meticolosamente Calibrato"] = {
382363,
},
["Ingranaggio Taglia Unica"] = {
382364,
},
["Razzi Assolutamente Sicuri"] = {
382365,
386243,
386245,
386246,
},
["Pila di Aghi Interminabile"] = {
382366,
386252,
386254,
386255,
386322,
386324,
386364,
386365,
386366,
386367,
},
["Generatore di Dragoni Spaziotemporali: Isole dei Draghi"] = {
382367,
},
["Emettitore del Precipizio Centrale"] = {
382368,
},
["Emulatore Ambientale"] = {
382369,
},
["Occhiali Sghignazzanti"] = {
382370,
384585,
},
["Rovistamento tra gli Scarti"] = {
382374,
447310,
},
["Manciata di Viti di Serevite"] = {
382375,
},
["Bobina a Molla Folgorante"] = {
382376,
},
["Polvere Esplosiva a Combustione Continua"] = {
382377,
},
["Ingranaggi Oliati"] = {
382378,
},
["Condensatore di Arciluce"] = {
382379,
},
["Telaio Meccanico Rinforzato"] = {
382380,
},
["Ottiche di Qualità Garantita"] = {
382383,
},
["Lenti del Traguardo"] = {
382384,
},
["Visori della Precisione Letale"] = {
382385,
},
["Occhiali Stabilizzati della Sentinella"] = {
382386,
},
["B.A.N.G. x2"] = {
382387,
},
["Lenti Oculari Leggere"] = {
382388,
},
["Proiettori della Visione Periferica"] = {
382389,
},
["Ottiche Selvagge Oscillanti"] = {
382390,
},
["Binocolo Pronto alla Battaglia"] = {
382391,
},
["Elmo dello Scavatore di Draconium"] = {
382392,
},
["Borsa per Minerali in Pelle Petrosa Senza Fondo"] = {
382393,
},
["Canna da Pesca di Draconium"] = {
382394,
},
["Morse di Draconium di Lapidario"] = {
382395,
},
["Forbici per Tessuto di Draconium a Molla"] = {
382396,
},
["Samoflago Rivestito di Draconium"] = {
382397,
},
["Amplificatore Cerebrale di Draconium"] = {
382398,
},
["Samoflago Rivestito di Khaz'gorite"] = {
382399,
},
["Amplificatore Cerebrale di Khaz'gorite"] = {
382400,
},
["Modifica: Distorsore Planare"] = {
382401,
},
["Caleidoscopio Giroscopico"] = {
382402,
385765,
385860,
385885,
385886,
385891,
385892,
},
["Fuoco d'Artificio dello Stormo Blu"] = {
382403,
383728,
},
["Fuoco d'Artificio dello Stormo Rosso"] = {
382404,
383730,
},
["Scarpe Esplosive Draconiche"] = {
382405,
},
["Silenziatore Neurale V3"] = {
382407,
384129,
},
["Ricalibratore Atomico"] = {
382408,
384911,
},
["Conversation Aura: Talk/Point/Roarr [DNT]"] = {
382409,
},
["Brivido Risvegliato"] = {
382414,
384694,
385811,
},
["Danza Rinfrescante"] = {
382415,
384613,
384615,
384624,
384682,
384684,
},
["Black Dragon Ghost Cosmetic [DNT]"] = {
382420,
},
["Dardo della Tempesta Adirato"] = {
382426,
},
["Gran Banchetto dei Kalu'ak"] = {
382427,
},
["Arpione di Rubino"] = {
382429,
},
["[DND] Tool Visual"] = {
382432,
},
["Totem Cantomarcio"] = {
382435,
},
["Porcupine Hide Emote [DNT]"] = {
382438,
},
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Cantomarcio"] = {
382444,
382448,
},
["[DNT] Launch Boulder"] = {
382451,
},
["Vaso di Poltiglia in Eccesso"] = {
382452,
383129,
},
["[DNT] Warn Flyer"] = {
382453,
},
["Assalto Interrompente"] = {
382454,
1320361,
},
["Inferno Infuocato"] = {
382455,
},
["[DNT] Tuskarr Kite Master"] = {
382456,
},
["[DNT] Olias Finish Ritual"] = {
382457,
},
["Conseguenza Risonante"] = {
382458,
},
["Spark - Visual Only"] = {
382460,
403653,
},
["[DNT] Hit by Rock"] = {
382464,
},
["Potenziamento Attrezzo"] = {
382465,
},
["Tutt'uno con le Isole"] = {
382466,
},
["[DNT] Summon Spark"] = {
382467,
},
["[DNT] Spark Maintain"] = {
382468,
},
["[DNT] Investigate Spark"] = {
382469,
},
["Fuga Pecora"] = {
382470,
383566,
},
["Axebeak Holding Fruit [DNT]"] = {
382472,
},
["[DNT] Luna Periodic Test"] = {
382473,
},
["Impeto del Decadimento"] = {
382474,
},
["10.0 Quest - Plains - Toy - Rock of Appreciation - Summon - Feast of Appreciation - Feast"] = {
382475,
},
["Sgranocchiatore"] = {
382477,
471899,
},
["Ghiaccio Rigido"] = {
382481,
},
["Flusso Vivente"] = {
382482,
},
["[DNT] Cancel Follow"] = {
382485,
382491,
},
["[DNT] Pandaren Kite Master"] = {
382486,
},
["Cosmetic: Wind Vortex [DNT]"] = {
382487,
385937,
},
["Tomo di Antonidas"] = {
382490,
},
["Tomo di Rhonin"] = {
382493,
},
["Channel: Earth to Multiple Targets [DNT]"] = {
382494,
},
["Cosmetic: Earth State [DNT]"] = {
382495,
},
["Rilevazione Anomalie Modello I"] = {
382498,
382499,
},
["Target Objects [DNT]"] = {
382500,
},
["Dispositivo di Superamento Meccanismi"] = {
382501,
382502,
},
["Miscela Oscura"] = {
382504,
},
["Toddy's Torch [DNT]"] = {
382510,
},
["Mosse Risolutive d'Ombra"] = {
382511,
},
["Individuazione Debolezze Migliorata"] = {
382512,
},
["Senza Traccia"] = {
382513,
},
["Colpi Furiosi"] = {
382529,
390354,
},
["[DNT] Scaps Pot Stuck on Head"] = {
382531,
},
["Vehicle Defense (DNT)"] = {
382534,
382535,
382635,
382637,
},
["[DNT] Ooze Explosion"] = {
382540,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["Primalist Death [DNT]"] = {
382544,
421410,
},
["Canalizzazione Tharohn sulla Console"] = {
382546,
},
["Attrezzo Potenziato"] = {
382547,
},
["[DNT] Charged Focus"] = {
382548,
},
["Dolore e Guadagno"] = {
382549,
382551,
},
["Susseguirsi delle Stagioni"] = {
382550,
},
["Pelle di Legnoduro Migliorata"] = {
382552,
},
["Tuonorabbia"] = {
382555,
382556,
},
["Pacificato Temporaneamente"] = {
382557,
},
["Egg Wagon Post Summon Ping [DNT]"] = {
382560,
},
["Barriera di Ghiaccio di Massa"] = {
382561,
},
["Sad Kits [DNT]"] = {
382562,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Reduplicazione"] = {
382569,
},
["Tempesta di Insetti"] = {
382570,
382572,
},
["Disprezzo di Tyr"] = {
382576,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Tiro Traslato"] = {
382598,
382617,
384287,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Summons Wind Eagles (DNT)"] = {
382603,
},
["Toccato dallo Spirito"] = {
382605,
},
["Arcane Explosion - Rannan"] = {
382606,
},
["Camera Use Silence [DNT]"] = {
382608,
},
["[DNT] Conversation Ping"] = {
382610,
393409,
422472,
427571,
448289,
465441,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 1)"] = {
382619,
},
["[DNT] Ping Boat 1"] = {
382626,
},
["[DNT] Dropping Bronze Crystal"] = {
382629,
},
["Start Flowers Conversation [DNT]"] = {
382631,
},
["Start Seeds Conversation [DNT]"] = {
382633,
},
["Start Fruit Conversation [DNT]"] = {
382636,
},
["[DNT] Chance to Start Conversation"] = {
382641,
},
["Kill Credit: Deaddrop Dropped [DNT]"] = {
382643,
},
["Summon Spheres (DNT)"] = {
382651,
},
["Tempesta a Spirale"] = {
382656,
382658,
},
["Cosmetic - Bear Swipe (DNT)"] = {
382659,
},
["Channel: Hold Dragon Tablet (+Broom) [DNT]"] = {
382660,
},
["Channel: Control Magical Tools (Arcane) [DNT]"] = {
382661,
},
["[DNT] Spark Transition"] = {
382664,
},
["Lightning Beam (DNT)"] = {
382665,
},
["Arcane Beam (DNT)"] = {
382666,
},
["Missile di Raszageth"] = {
382668,
},
["Raszageth Ping (DNT)"] = {
382669,
},
["Freccia di Burrasca"] = {
382670,
386016,
386017,
386020,
386023,
386035,
386037,
392151,
},
["Storm Sphere (DNT)"] = {
382672,
382675,
},
["Esplosione della Tempesta"] = {
382673,
},
["Storm Target Ping (DNT)"] = {
382674,
},
["Evocazione: Draghetto di Rubino"] = {
382680,
382681,
},
["[DNT] Tuskarr kid wearing gnoll backpack"] = {
382689,
},
["[DNT] Trainee Spawn RP"] = {
382690,
},
["Set Health 33%, Stop Regen - Self [DNT]"] = {
382691,
1224455,
},
["[DNT] Gnoll Kid Wear Glasses"] = {
382693,
},
["Contusione del Baluardo"] = {
382696,
},
["World RP Complete"] = {
382697,
382698,
},
["End of RTC: Raszageth [DNT]"] = {
382699,
},
["World RP Restriction Aura"] = {
382703,
},
["Scaglie Curative"] = {
382704,
},
["World RP Cancel Aura"] = {
382706,
},
["Guardia Vulcanica"] = {
382708,
397010,
425030,
430029,
430031,
},
["Mazzo in Recupero"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["Danni Infuocati"] = {
382719,
},
["[DNT] Call for help"] = {
382722,
},
["[DNT] Kill Credit Artisan's Flyer 1"] = {
382724,
},
["[DNT] Kill Credit Artisan's Flyer 2"] = {
382725,
},
["[DNT] Kill Credit Artisan's Flyer 3"] = {
382726,
},
["Mente Fredda!"] = {
382730,
},
["Energia del Frutto del Drago"] = {
382733,
392721,
},
["Guardia dell'Aria"] = {
382734,
},
["Compagnia di Zorig"] = {
382736,
386822,
},
["Riflessi Difensivi"] = {
382741,
},
["Cogliere di Sorpresa"] = {
382742,
385907,
430035,
},
["[DNT] Start Conversation 2"] = {
382743,
},
["[DNT] Chance to Start Conversation 2"] = {
382744,
},
["DNT Sanity Check Voracious Hunger"] = {
382745,
},
["Doppio Attacco Migliorato"] = {
382746,
},
["Sferzata Gelatinosa"] = {
382749,
},
["Manadipendente"] = {
382750,
},
["[DNT] Anti-Air in Range"] = {
382751,
401267,
},
["Mazzo Generico di Lunacupa in Recupero"] = {
382752,
},
["Sotto Tiro"] = {
382753,
},
["Temporal Attunement [DNT]"] = {
382754,
382770,
},
["Evocazione: Zorig"] = {
382757,
},
["Conversation Aura: Talk Only [DNT]"] = {
382759,
},
["Conversation Amongst Everyone!"] = {
382760,
},
["Uccidi e Parla!"] = {
382769,
},
["Morto ma Innamorato!"] = {
382771,
},
["[DNT] Door Beam - 1 - Area Trigger"] = {
382772,
},
["[DNT] Door Beam - 2 - UI Override Button"] = {
382773,
},
["[DNT] Anti-Air Marker"] = {
382774,
},
["Create Fabric Scrap Conversation 1 [DNT]"] = {
382775,
},
["Nebbia Protettiva"] = {
382777,
412972,
},
["Latrato Ardente"] = {
382778,
383060,
},
["Create Conversation [DNT]"] = {
382779,
383968,
409806,
410062,
410064,
410187,
467309,
467310,
1270647,
1306926,
},
["[DNT] Cancel Zorig Summons"] = {
382781,
},
["Transform: Visage -> Dragon (Red) [DNT]"] = {
382784,
382785,
},
["Artigli del Decadimento"] = {
382787,
},
["Controllo Risvegliato"] = {
382788,
},
["Uccidili con l'Amore!"] = {
382789,
},
["Canalizzazione del Curatore Arcano"] = {
382793,
},
["Gruppo Irrequieto"] = {
382794,
394801,
},
["Scene: Dragons Arrival [DNT]"] = {
382797,
},
["Contagio Avvizzente"] = {
382798,
382802,
382808,
383087,
},
["Protezione Accumulativa"] = {
382800,
},
["Signal Flare (Red Dragon) [DNT]"] = {
382804,
},
["Event Test [DNT]"] = {
382807,
},
["Kill Credit: Flare [DNT]"] = {
382809,
},
["Kill Credit: Arrival [DNT]"] = {
382810,
},
["Progenie Brivitela"] = {
382811,
},
["Wrathion & Ebyssian 01"] = {
382815,
},
["Wrathion & Ebyssian 02"] = {
382816,
},
["Frustato dal Vento"] = {
382817,
},
["Summon Lillistrazsa [DNT]"] = {
382818,
382819,
},
["Graziato dal Vento"] = {
382821,
},
["Velocità Temporale"] = {
382824,
382826,
384360,
},
["Condotto del Forte di Tyr"] = {
382825,
},
["Scorta Anatroccolo Felix"] = {
382828,
},
["Summon Lunker (BIGGER Lava)"] = {
382831,
},
["Cosmetic - Breath Bubbles (Bigger)"] = {
382834,
},
["Asso di Fuoco"] = {
382835,
},
["Brutalizzazione"] = {
382836,
1300243,
1300244,
},
["Due di Fuoco"] = {
382837,
},
["Tre di Fuoco"] = {
382838,
},
["Quattro di Fuoco"] = {
382839,
},
["Cinque di Fuoco"] = {
382840,
},
["Sei di Fuoco"] = {
382841,
},
["Sette di Fuoco"] = {
382842,
},
["Otto di Fuoco"] = {
382843,
},
["Asso di Gelo"] = {
382844,
},
["Due di Gelo"] = {
382845,
},
["Tre di Gelo"] = {
382846,
},
["Quattro di Gelo"] = {
382847,
},
["Cinque di Gelo"] = {
382848,
},
["Sei di Gelo"] = {
382849,
},
["Sette di Gelo"] = {
382850,
},
["Otto di Gelo"] = {
382851,
},
["Asso di Terra"] = {
382852,
},
["Due di Terra"] = {
382853,
},
["Tre di Terra"] = {
382854,
},
["Quattro di Terra"] = {
382855,
},
["Cinque di Terra"] = {
382856,
},
["Sei di Terra"] = {
382857,
},
["Sette di Terra"] = {
382858,
},
["Otto di Terra"] = {
382859,
},
["Asso di Aria"] = {
382860,
},
["Due di Aria"] = {
382861,
},
["Tre di Aria"] = {
382862,
},
["Quattro di Aria"] = {
382863,
},
["Cinque di Aria"] = {
382864,
},
["Sei di Aria"] = {
382865,
},
["Sette di Aria"] = {
382866,
},
["Otto di Aria"] = {
382867,
},
["Spezzaterra"] = {
382868,
382870,
384960,
385193,
385339,
388095,
392115,
395904,
1217562,
1217563,
1217584,
1217603,
1299145,
},
["Cannon Sphere (DNT)"] = {
382869,
},
["Cannone Arcano"] = {
382871,
},
["Unlock Chest Object [DNT]"] = {
382873,
398607,
405385,
},
["[DNT] Generic Pick a Spell by Random Luck"] = {
382874,
},
["Set Health 5%, Stop Regen - Self [DNT]"] = {
382875,
},
["Sfasato Temporalmente"] = {
382879,
},
["Aspirazione Decadimento"] = {
382883,
382887,
},
["Che Piacere!"] = {
382885,
},
["Decadimento Aspirato"] = {
382891,
},
["Transform: Dragon -> Visage (Red) [DNT]"] = {
382892,
382893,
},
["Specializzazione: Combattimento con Arma a Una Mano"] = {
382895,
},
["Specializzazione: Combattimento con Armi a Due Mani"] = {
382896,
},
["Transform: Visage -> Dragon (Blue) [DNT]"] = {
382898,
382901,
},
["Steria Knock Down [DNT]"] = {
382899,
},
["Specializzazione: Combattimento con Due Armi"] = {
382900,
},
["[DNT] Start Conversation 3"] = {
382902,
},
["[DNT] Chance to Start Conversation 3"] = {
382903,
},
["Transform: Visage -> Dragon (Black) [DNT]"] = {
382905,
382917,
},
["Water Elemental Visual [DNT]"] = {
382906,
},
["[DNT] Kill Credit - Sundered Flame Clue Found"] = {
382907,
},
["Costruzione Struttura"] = {
382911,
},
["Scatola di Carte di Scaglie di Bronzo"] = {
382913,
},
["Defense Cleanup (DNT)"] = {
382914,
},
["Q70041 Abandoned (DNT)"] = {
382915,
},
["Transform: Visage -> Dragon (Green) [DNT]"] = {
382918,
382919,
},
["Transform: Visage -> Dragon (Bronze) [DNT]"] = {
382920,
382921,
},
["Aura della Restrizione"] = {
382922,
385758,
},
["Transform: Visage -> Dragon (Generic) [DNT]"] = {
382923,
382924,
},
["Transform: Dragon -> Visage (Blue) [DNT]"] = {
382926,
382927,
},
["Transform: Dragon -> Visage (Black) [DNT]"] = {
382928,
382929,
406061,
406062,
},
["Transform: Dragon -> Visage (Green) [DNT]"] = {
382930,
382931,
},
["Transform: Dragon -> Visage (Bronze) [DNT]"] = {
382933,
382934,
},
["Set Health 50%, Stop Regen - Self [DNT]"] = {
382935,
},
["Transform: Dragon -> Visage (Generic) [DNT]"] = {
382936,
382937,
},
["Insegnamenti Adattivi"] = {
382938,
},
["[DNT] Follow Me"] = {
382942,
},
["Esperienza Abile"] = {
382944,
383295,
389308,
},
["Assalti Selvaggi"] = {
382946,
392778,
},
["Difesa Ancestrale"] = {
382947,
},
["Sfida Penetrante"] = {
382948,
},
["[DNT] Sound - Force Anim Fidget Test"] = {
382951,
},
["Kill Credit: Majordomo [DNT]"] = {
382952,
},
["Conversation Aura: Talk/Point [DNT]"] = {
382955,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Fishing KID"] = {
382962,
},
["Test Spell - Trigger"] = {
382964,
},
["Prospezione di Battle for Azeroth"] = {
382973,
},
["Prospezione di Legion"] = {
382975,
},
["Prospezione di Pandaria"] = {
382977,
},
["Prospezione di Cataclysm"] = {
382978,
},
["Prospezione di Nordania"] = {
382979,
},
["Prospezione delle Terre Esterne"] = {
382980,
},
["Pestatura delle Isole dei Draghi"] = {
382981,
},
["Pestatura di Shadowlands"] = {
382982,
},
["Channel: Earth Pool + Throw Gems [DNT]"] = {
382983,
},
["Pestatura di Battle for Azeroth"] = {
382984,
},
["Pestatura di Legion"] = {
382986,
},
["Pestatura di Draenor"] = {
382987,
},
["Pestatura di Pandaria"] = {
382988,
},
["Pestatura di Cataclysm"] = {
382989,
},
["Pestatura di Nordania"] = {
382990,
},
["Pestatura delle Terre Esterne"] = {
382991,
},
["Channel: Earth Pool + Throw Gems - Missile [DNT]"] = {
382992,
},
["Pestatura Classica"] = {
382994,
},
["Prospezione Classica"] = {
382995,
},
["Exclusion Aura [dnt]"] = {
382999,
383000,
383001,
},
["Exclusion Aura Cancel [dnt]"] = {
383002,
383003,
383004,
},
["Cronocircolo"] = {
383005,
},
["Kill Credit: Infirmary Firmed [DNT]"] = {
383006,
},
["Orbita Elementale"] = {
383010,
},
["Nucleo della Creazione"] = {
383012,
},
["Purificazione del Veleno"] = {
383014,
383015,
403922,
},
["Totem dell'Aria Tranquilla"] = {
383019,
},
["Aria Tranquilla"] = {
383020,
395129,
},
["Channel: Bronze Beam to Target (From Base to Base) [DNT]"] = {
383021,
},
["Crollo Temporale"] = {
383022,
},
["Spin! [DNT]"] = {
383023,
},
["time trouble [DNT]"] = {
383024,
},
["Bivalve con Aculei Sottili"] = {
383026,
},
["Autoimmobilizzazione"] = {
383027,
414666,
433955,
447431,
468674,
1222990,
1291369,
},
["Warning: Sendrax Despawned [DNT]"] = {
383028,
},
["Riavvolgimento Danni"] = {
383033,
},
["Lethanak's Sword [DNT]"] = {
383035,
},
["Ping: Convo 2 [DNT]"] = {
383036,
},
["Ping: Convo 3 [DNT]"] = {
383037,
},
["Strange Whispers [DNT]"] = {
383038,
383042,
},
["Sussurri Strani"] = {
383039,
},
["Whispers [DNT]"] = {
383040,
383041,
394996,
394997,
394998,
394999,
},
["Pacco di Potenziamenti di Lunacupa"] = {
383058,
},
["Preparazione Scorta Crescente di Delizie Draconiche"] = {
383063,
},
["Finestra di Costruzione: Scorta Crescente di Delizie Draconiche"] = {
383064,
},
["Sonnellino con Anatra"] = {
383065,
},
["Aura: Jeb's Climbing Gear [DNT]"] = {
383066,
},
["Parente Furente"] = {
383067,
},
["Solidarietà Fraterna"] = {
383068,
},
["Play RTC: Alexstrasza Meet [DNT]"] = {
383074,
},
["Conferimento Abilità della Riga"] = {
383077,
},
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["Pentolone da Cucina dei Maruuk"] = {
383081,
},
["Addestramento Barbarico"] = {
383082,
},
["Fuga dalla Prigione"] = {
383083,
},
["Impeto d'Acqua"] = {
383084,
},
["[DND] Quest Complete"] = {
383085,
},
["Esca per Falena di Mare"] = {
383090,
383093,
},
["[DND] Summon Mover"] = {
383091,
},
["Esca per Corifena delle Isole"] = {
383094,
383095,
},
["Assalto della Poltiglia"] = {
383097,
},
["RP Mondiale Completato"] = {
383099,
393794,
394086,
394089,
},
["[DNT] Decay Beam"] = {
383100,
387882,
1315973,
1315999,
},
["Alga Marina Strangolante"] = {
383102,
383105,
448162,
448166,
448167,
448173,
},
["[DNT] Decay Channeler"] = {
383109,
},
["Contribute Ingredients - Hoard of Draconic Delicacies (DNT)"] = {
383110,
383111,
383114,
383117,
383118,
383119,
383120,
383122,
383123,
383125,
383126,
383127,
},
["[DNT] RP Ping"] = {
383112,
383134,
383140,
433484,
},
["Rituale di Prosciugamento"] = {
383113,
},
["Colpi Concussivi"] = {
383115,
383116,
383124,
},
["[DNT] Honorary Dryad"] = {
383131,
},
["Velocità di Volo"] = {
383137,
383437,
383438,
397214,
421983,
1264115,
},
["Channel: Hold Molten Ore in Tongs [DNT]"] = {
383142,
},
["Maledizione della Spossatezza"] = {
383143,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Scorta Completata di Delizie Draconiche"] = {
383146,
},
["Infusione del Decadimento"] = {
383147,
383156,
383161,
},
["Scintilla Divina"] = {
383153,
},
["Assalti Fendenti Migliorati"] = {
383155,
},
["[DNT] Despawn Clones - 2"] = {
383157,
},
["Prigione di Ragnatele"] = {
383158,
383752,
},
["Tsunami Dirompente"] = {
383159,
383204,
383218,
387357,
387598,
387599,
387634,
388712,
427888,
427893,
},
["Amplificatore Arcanico Azzurro"] = {
383166,
},
["[DND] Area Trigger Triggered Spell"] = {
383167,
},
["Amplificazione Azzurra"] = {
383168,
},
["Ferro di Cavallo Fortunato"] = {
383169,
},
["Attack1H>Death [DNT]"] = {
383170,
383176,
},
["Salute>SitGround Cycle [DNT]"] = {
383175,
},
["Shout>CustomSpell01 [DNT]"] = {
383179,
},
["ReadyUnarmed>ReadyUnarmed [DNT]"] = {
383180,
},
["Bow>Sleep Cycle [DNT]"] = {
383181,
},
["Scavo per la Libertà"] = {
383183,
},
["Conversation Aura: Centaur with Dog [DNT]"] = {
383184,
},
["Illuminazione Mistica"] = {
383186,
383189,
383190,
384258,
384293,
387721,
387722,
387725,
387727,
},
["Yeti Sitting [DNT]"] = {
383187,
},
["Guscio Personale"] = {
383188,
},
["Calzature Caricate"] = {
383201,
},
["Conversation Aura: Talk/Exclamation [DNT]"] = {
383207,
},
["Dummy Aura - For Sound - Apply Aura [DNT]"] = {
383209,
1222416,
},
["Channel: Read Floating Book (Dragon) (RedFX) [DNT]"] = {
383210,
},
["Dummy Aura - For Sound - Cancel Aura [DNT]"] = {
383211,
},
["Malauguratamente Ben Nutrito"] = {
383212,
},
["\"Rinfresco\""] = {
383213,
},
["Khadgar Beam (DNT)"] = {
383214,
},
["Channel: Hold Planter [DNT]"] = {
383215,
},
["Colpi Inebrianti"] = {
383219,
383226,
391960,
391962,
},
["Churnbelly Tea Vomit Effect (DNT)"] = {
383220,
383221,
},
["Giustizia Rapida"] = {
383228,
},
["Esplosione della Lumaca"] = {
383229,
},
["[DND] Mover Periodic and Visual"] = {
383230,
},
["[DNT] AIcast Throw Rock"] = {
383234,
383239,
383246,
},
["Salva di Saliva"] = {
383236,
383238,
383240,
395860,
395861,
395862,
},
["Squarcio Fuso"] = {
383237,
},
["See Time Capsule [DNT]"] = {
383244,
},
["Canalizzazione Energia Temporale"] = {
383245,
},
["Conversation Aura: Talk/Roar/Laugh [DNT]"] = {
383247,
},
["[DNT] Summon Bronze Crystal Chunks - 4a"] = {
383248,
},
["Roar>Laugh [DNT]"] = {
383250,
},
["[DNT] Summon Bronze Crystal Chunks - 2a"] = {
383251,
},
["[DNT] Summon Bronze Crystal Chunks - 1"] = {
383252,
},
["[DNT] Weapon Rack Selector"] = {
383253,
},
["[DNT] In Gauntlet"] = {
383255,
},
["Armati fino ai denti"] = {
383257,
},
["[DNT] Summon Bronze Crystal Chunks - 2b"] = {
383258,
},
["Crociato Rapido"] = {
383259,
},
["[DNT] Summon Bronze Crystal Chunks - 2c"] = {
383260,
},
["Lama della Condanna"] = {
383263,
},
["Evocazione: Bakar"] = {
383265,
383266,
396382,
396385,
},
["Dragon Riding: AdvFlyRoll [DNT]"] = {
383267,
},
["Scialuppa dei Tuskarr"] = {
383268,
383279,
},
["[DNT] Gauntlet Controller Aura"] = {
383273,
},
["Evocazione: Ohuna"] = {
383277,
383278,
388720,
388763,
395193,
395198,
},
["Opportunità Nascosta"] = {
383281,
},
["Guida Drago"] = {
383284,
},
["Evocazione: Drago Rosso"] = {
383285,
},
["Dinastia di Sangue"] = {
383287,
385703,
385704,
1265406,
},
["[DNT] Summon Sled"] = {
383288,
383289,
392313,
404692,
404702,
466136,
},
["Affondi Mietitori"] = {
383293,
},
["Evocazione: Slitta, Azzeramento"] = {
383294,
},
["Pensiero Critico"] = {
383297,
389306,
392776,
},
["Marchio Fuso"] = {
383298,
383301,
421597,
421606,
421608,
},
["Scia di Zattera"] = {
383299,
},
["Arma del Maelstrom Migliorata"] = {
383303,
},
["Create Time Capsule [DNT]"] = {
383306,
},
["Armamenti Rinforzati"] = {
383308,
},
["Cassa d'Ossidiana"] = {
383309,
},
["[DNT] Kid Ride Sled (with you)"] = {
383318,
},
["Cavalcadraghi Cavaliere"] = {
383319,
},
["[DND] Summon Visual"] = {
383321,
},
["Scatola del Mazzo dell'Inferno di Lunacupa"] = {
383325,
},
["Cavalcadraghi Spericolato"] = {
383326,
},
["Sul Trasporto"] = {
383330,
},
["Scatola di Carte di Scaglie Ardenti"] = {
383333,
},
["Grazia Interiore"] = {
383334,
383335,
},
["Scatola di Carte di Scaglie Azzurre"] = {
383336,
},
["Scatola di Carte di Scaglie Travolgenti"] = {
383337,
},
["Valore nella Vittoria"] = {
383338,
},
["Scatola di Carte di Scaglie Sagge"] = {
383339,
},
["Cavalcadraghi Spadaccino"] = {
383348,
},
["Dragon Riding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
383349,
},
["Energia Instancabile"] = {
383352,
},
["[DNT] Kill Credit - Wounded Soldier Healed"] = {
383355,
},
["[DNT] Giant Despawn"] = {
383357,
},
["Cariche del Volo Dinamico"] = {
383359,
},
["Furia di Liadrin"] = {
383361,
383362,
},
["Evocazione: Draghetto di Smeraldo"] = {
383364,
383370,
},
["Evocazione: Draghetto Azzurro"] = {
383365,
383372,
},
["Brivido dei Cieli"] = {
383366,
1227961,
},
["Annullamento Espulsione"] = {
383368,
},
["Lancio Palla di Neve!"] = {
383369,
},
["Controlli del Girocottero"] = {
383371,
386969,
},
["Time Portal [DNT]"] = {
383373,
383393,
383400,
383413,
},
["Gulasch dei Qalashi"] = {
383374,
383376,
383403,
},
["Te Malvagio"] = {
383377,
383398,
383589,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["Sponde del Risveglio"] = {
383382,
455269,
},
["Impeto Marcescente"] = {
383385,
383387,
383390,
383392,
383399,
},
["Vastità Azzurra"] = {
383386,
455268,
},
["Bruciore Totale"] = {
383391,
383395,
},
["Detonazione della Natura"] = {
383397,
383401,
421982,
421985,
422078,
},
["[DNT] Centaur Hyped"] = {
383402,
},
["Malvagio"] = {
383408,
},
["Celebration [DNT]"] = {
383411,
469971,
},
["Rimpiccolitore di Trottapantano"] = {
383416,
},
["Exposition - Area Trigger [DNT]"] = {
383417,
},
["Elementale del Ghiaccio Primordiale"] = {
383422,
},
["Dracthyr Wings Close [DNT]"] = {
383425,
},
["Schiocco Magico"] = {
383426,
383428,
},
["Connessione del Recuperatore di Cristalli"] = {
383431,
},
["Fiamme Sigillanti"] = {
383432,
383433,
383435,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["R.A.D. Kill bunny"] = {
383436,
},
["Strumenti Smussati"] = {
383442,
},
["Rovesciamento delle Sorti"] = {
383444,
383448,
},
["Addestramento Draghetto"] = {
383450,
383453,
383475,
383483,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Dragonriding: AdvFlyFlapBig [DNT]"] = {
383464,
},
["R.A.D.D.E.R. Kill bunny"] = {
383467,
},
["Furia Rinvigorente"] = {
383468,
385174,
},
["Decreto Radioso"] = {
383469,
384052,
},
["Catene Statiche"] = {
383477,
},
["Tartufo Selvatico"] = {
383480,
383487,
392749,
},
["Abbattimento del Malvagio"] = {
383488,
},
["[DNT] Ping Dragon"] = {
383494,
},
["[DNT] Dragon Crystal Reverse Missile - West"] = {
383495,
},
["Tempesta Potenziata"] = {
383496,
387191,
391713,
},
["Male Schiacciato"] = {
383497,
},
["Reaction Minigame (DNT)"] = {
383498,
383500,
383505,
383557,
398934,
},
["[DNT] Set Health 50%, Stop Regen - Self"] = {
383506,
},
["Pulsante 01"] = {
383507,
},
["Pulsante 02"] = {
383508,
},
["Pulsante 03"] = {
383509,
},
["Pacchetto di Carte - Isole dei Draghi"] = {
383512,
},
["[DNT] Time Pull Complete - West"] = {
383514,
},
["Trattato Draconico sull'Erbalismo"] = {
383515,
},
["Trattato Draconico sull'Estrazione"] = {
383516,
},
["Trattato Draconico sulla Forgiatura"] = {
383517,
},
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
},
["Trattato Draconico sulla Conciatura"] = {
383519,
},
["Trattato Draconico sulla Sartoria"] = {
383520,
},
["Trattato Draconico sull'Alchimia"] = {
383522,
},
["Trattato Draconico sull'Incantamento"] = {
383523,
},
["Trattato Draconico sull'Oreficeria"] = {
383524,
},
["Runa Cinguettante"] = {
383525,
385330,
385581,
385582,
385583,
396142,
396143,
396144,
396147,
396148,
},
["Runa Ronzante"] = {
383527,
385325,
385326,
385327,
},
["Runa Ululante"] = {
383529,
385575,
385576,
385577,
},
["Scorzatorta Runica"] = {
383530,
},
["Runa Raggelata"] = {
383531,
},
["Sigillo di Scaglie Azzurre"] = {
383533,
},
["Sigillo di Scaglie Sagge"] = {
383534,
},
["Sigillo di Scaglie Ardenti"] = {
383535,
},
["Sigillo di Scaglie di Bronzo"] = {
383536,
},
["Antler Strike Tree (DNT)"] = {
383537,
},
["Sigillo di Scaglie Travolgenti"] = {
383538,
},
["Compendio dell'Esploratore del Nucleo"] = {
383539,
},
["Codice delle Isole Crepitante"] = {
383540,
},
["Pilastro Illuminante delle Isole"] = {
383541,
},
["Pilastro Cinetico delle Isole"] = {
383542,
},
["Bastone di Scorzatorta del Sovrintendente"] = {
383543,
},
["Bastone di Scorzatorta del Pioniere"] = {
383544,
},
["Bastone dell'Esploratore Logoro"] = {
383545,
},
["Runa Vantus - Segrete delle Incarnazioni"] = {
383546,
384154,
384248,
384306,
},
["Penna Fasciata dello Scriba"] = {
383547,
},
["Penna Risplendente dello Scriba"] = {
383548,
},
["Verga da Mescolatura Solida dell'Alchimista"] = {
383549,
},
["Verga da Mescolatura Geniale dell'Alchimista"] = {
383550,
},
["Mattarello Liscio dello Chef"] = {
383551,
},
["Mattarello Splendido dello Chef"] = {
383552,
},
["Dracthyr Wings Close R ONLY [DNT]"] = {
383553,
},
["Missiva Draconica dell'Aurora"] = {
383554,
},
["Missiva Draconica della Bramosia"] = {
383555,
},
["Missiva Draconica della Folgore"] = {
383556,
},
["Dracthyr Wings Close L ONLY [DNT]"] = {
383559,
},
["Missiva Draconica dell'Armonia"] = {
383560,
},
["Missiva Draconica dell'Impareggiabile"] = {
383561,
},
["Missiva Draconica della Lama Veloce"] = {
383562,
},
["Destino Fiammeggiante"] = {
383563,
},
["Cartapecora Illusoria - Missile di Magma"] = {
383565,
},
["Cartapecora Illusoria - Torrente d'Acqua"] = {
383567,
},
["[DNT] Push Loot"] = {
383568,
463299,
464882,
469280,
473302,
473498,
473499,
473501,
473717,
1242700,
},
["Cartapecora Illusoria - Brezza Turbinante"] = {
383569,
},
["Cartapecora Illusoria - Scarica Arcana"] = {
383570,
},
["Cartapecora Illusoria - Vento Gelido"] = {
383571,
},
["Cartapecora Illusoria - Scudo Magico"] = {
383572,
},
["Cartapecora Illusoria - Globo d'Ombra"] = {
383573,
},
["Dracobrado della Rupe: Testa Conica"] = {
383574,
},
["Dracobrado della Rupe - Pelo Rosso"] = {
383575,
},
["Dracobrado della Rupe: Corna Frontali Triple"] = {
383576,
},
["Draco delle Alture: Pelo Nero"] = {
383577,
},
["Draco delle Alture: Testa con Aculei"] = {
383578,
},
["Draco delle Alture: Collo con Aculei"] = {
383579,
},
["Proto-Draco Rinnovato: Schema da Predatore"] = {
383580,
},
["Proto-Draco Rinnovato - Corna Bovine"] = {
383581,
},
["Proto-Draco Rinnovato: Cresta con Aculei"] = {
383582,
},
["Velocidraco del Vento: Pelliccia Nera"] = {
383583,
},
["Velocidraco del Vento: Testa con Aculei"] = {
383584,
},
["Velocidraco del Vento - Schema da Scompigliato"] = {
383585,
},
["Proto-Draco Rinnovato: Armatura Argento e Blu"] = {
383586,
},
["Proto-Draco Rinnovato: Armatura Acciaio e Giallo"] = {
383587,
},
["Contratto - Tuskarr di Iskaara"] = {
383588,
},
["Contratto - Accordo di Valdrakken"] = {
383590,
},
["Contratto - Centauri Maruuk"] = {
383591,
},
["Contratto - Consorzio degli Artigiani"] = {
383592,
384317,
384320,
384321,
454928,
454929,
454930,
},
["Contratto - Spedizione delle Scaglie di Drago"] = {
383593,
384468,
384469,
384470,
},
["Fishing Pool - VFX [DNT]"] = {
383594,
},
["Implume"] = {
383598,
},
["Bruciatura Migliorata"] = {
383604,
383608,
},
["Raffica Frenetica"] = {
383605,
},
["Evocazione: Coraceronte Anziano Elusivo"] = {
383607,
},
["[DNT]Titan Ward Orb Reactivation Impact"] = {
383609,
},
["STRAPPA SCHIENA"] = {
383611,
383612,
},
["Evocazione: Orso Brinartiglio Elusivo"] = {
383615,
},
["Evocazione: Vivolpe Anziana Elusiva"] = {
383617,
},
["[DNT] Override Security"] = {
383619,
},
["Evocazione: Grinfiadura Anziano Elusivo"] = {
383620,
},
["Evocazione: Sauro della Tempesta Elusivo"] = {
383621,
386099,
},
["Evocazione: Salamantera Suprema Elusiva"] = {
383622,
},
["Shiverweb Queen Cosmetic [DNT]"] = {
383623,
},
["Evocazione: Magmammut Adulto Elusivo"] = {
383624,
},
["Duck Alarm [DNT]"] = {
383625,
},
["Evocazione: Vivolpe Elusiva"] = {
383626,
},
["Evocazione: Lontruk Elusiva"] = {
383627,
},
["Evocazione: Scrutapietra Elusivo"] = {
383628,
},
["Evocazione: Alce Adulto Elusivo"] = {
383629,
},
["Evocazione: Vetraculeo Elusivo"] = {
383630,
},
["Evocazione: Cornolesto Elusivo"] = {
383631,
},
["Evocazione: Ohuna Elusiva"] = {
383632,
},
["Evocazione: Bakar Ferino Elusivo"] = {
383633,
},
["Evocazione: Grinfiadura Elusivo"] = {
383635,
},
["Duck Feathers [DNT]"] = {
383636,
},
["Channel: Water Spout [DNT]"] = {
383638,
},
["Evocazione: Drago Carnivoro Elusivo"] = {
383639,
},
["Evocazione: Nubetetra Ardente Elusiva"] = {
383640,
},
["Evocazione: Magmammut Elusivo"] = {
383641,
},
["Evocazione: Fenice di Lava Elusiva"] = {
383642,
},
["Evocazione: Sauro del Tuono Elusivo"] = {
383643,
},
["Evocazione: Proto-Drago Elusivo"] = {
383644,
},
["Evocazione: Vorquin Elusivo"] = {
383645,
},
["Evocazione: Salamantera Elusiva"] = {
383646,
},
["Evocazione: Proto-Drago Supremo Elusivo"] = {
383647,
},
["Raffinamento Serevite |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383649,
},
["Armata Fusa"] = {
383651,
383656,
385831,
},
["Fiamme Temprate"] = {
383659,
},
["Missili Arcani Migliorati"] = {
383661,
},
["Partita Completata!"] = {
383662,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting"] = {
383664,
},
["Eruzioni Incendiarie"] = {
383665,
},
["Holding Bottles [DNT]"] = {
383667,
},
["[DND] Area Trigger Tripped Impact"] = {
383672,
},
["[DND] Area Trigger Low Display"] = {
383674,
},
["Impetus"] = {
383676,
383677,
393939,
},
["Cosmetic - Cancel -  Reading Book, Dragon Tome, No frills, Sitting"] = {
383678,
},
["Soffio di Granito"] = {
383683,
383688,
383689,
},
["Evocazione: Ohuna da Guerra"] = {
383690,
},
["Calcio dell'Oscuramento Migliorato"] = {
383695,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting, 20 seconds [DNT]"] = {
383699,
},
["Marchio Fatale"] = {
383704,
383706,
},
["[DNT] Set Health 75-85%, Stop Regen - Self"] = {
383708,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Incenerimento Cadaveri"] = {
383716,
},
["Radunato"] = {
383717,
403256,
},
["[DNT] Kill Credit - Night Elf Healed"] = {
383723,
},
["Supercollisorebot"] = {
384044,
384061,
384735,
385021,
454749,
},
["[DNT] Temporal Deceleration - NPC - 1"] = {
383727,
},
["[DNT] Archmage Cleary Area Trigger"] = {
383732,
},
["Contemplazione Paesaggio"] = {
383734,
383737,
383740,
384091,
400902,
400903,
404337,
404338,
410989,
416217,
417802,
436178,
441114,
449068,
},
["Artiglieria Pronta"] = {
383738,
386095,
},
["Esplosione Tartaruga"] = {
383742,
},
["[DNT] Temporal Deceleration - Crystal - 1"] = {
383744,
},
["Cavalletto dell'Artista"] = {
383746,
384125,
384131,
384544,
385178,
},
["Evocazione: Corriere del Consorzio degli Artigiani"] = {
383747,
},
["Bottiglia di Venti a Spirale"] = {
383751,
},
["[DNT]Investigate Wards Kill Credit"] = {
383755,
},
["Venti a Spirale"] = {
383756,
},
["Riduzione Accumulo Venti a Spirale"] = {
383758,
},
["Trattato Draconico sulla Runografia"] = {
383759,
},
["Fiamma Vitale Scatenata"] = {
383761,
},
["Immunità Amara"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Scatola del Mazzo della Brina di Lunacupa"] = {
383767,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["Scatola del Mazzo della Danza di Lunacupa"] = {
383770,
},
["S.E.L.F.I.E."] = {
383771,
},
["Scatola del Mazzo del Guardiano di Lunacupa"] = {
383772,
},
["Algeth'ar Puzzle Box Trigger"] = {
383777,
},
["[DNT] Dispel Rowdy in small radius"] = {
383778,
},
["Carezza al Cucciolo di Vivolpe"] = {
383779,
},
["Rompicapo di Algeth'ar"] = {
383781,
},
["[DNT] Focusing"] = {
383784,
},
["Inchiostro Fiammeggiante"] = {
383786,
},
["Inchiostro Rigoglioso"] = {
383787,
},
["Inchiostro Sereno"] = {
383788,
},
["Aliante di Scaglie di Vento"] = {
383789,
},
["Inchiostro Cosmico"] = {
383790,
},
["Inchiostro Brunito"] = {
383791,
},
["Raffinamento Serevite |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383792,
},
["Raffinamento Draconium - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383793,
},
["Ordine per Taivan"] = {
383794,
},
["Raffinamento Draconium - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383795,
},
["Raffinamento Khaz'gorite - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383796,
},
["Raffinamento Khaz'gorite - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383797,
},
["Fischietto dell'Allenatore di Smeraldo"] = {
383798,
398396,
},
["Tempo di Brillare!"] = {
383799,
},
["Allenatore Stellare!"] = {
383803,
},
["Barriera Fiammante"] = {
383804,
1308636,
},
["Fiammante"] = {
383805,
},
["[DNT] Kill Credit - Crowd Healed"] = {
383806,
},
["Channel: Tinker Titan Orb Seated [DNT]"] = {
383807,
},
["[DNT] Rift Channel"] = {
383808,
},
["Create Conversation - Peppers [DNT]"] = {
383809,
},
["Guscio di Draghetto di Rubino"] = {
383812,
389843,
},
["Calore di Rubino Addormentato"] = {
383813,
},
["Lancio Esplosione di Fuoco"] = {
383814,
390234,
},
["Prisma Onirico"] = {
383815,
},
["Bussola di Sfasciasiepi"] = {
383817,
},
["Via per la Sopravvivenza?"] = {
383818,
},
["[DNT] Sentry Visuals"] = {
383822,
},
["Radunata del Clan"] = {
383823,
383824,
},
["In Fishing Hole: River [DNT]"] = {
383826,
},
["Tier 1 Lootable [DNT]"] = {
383827,
386900,
387087,
387100,
},
["Tier 2 Lootable [DNT]"] = {
383828,
386899,
387088,
387099,
},
["Net Cooldown Aura [DNT]"] = {
383829,
386898,
387089,
387098,
},
["Possess Yanikkutte [DND]"] = {
383830,
},
["Transform: Yanikkutte [DND]"] = {
383831,
},
["Possess Korave [DND]"] = {
383834,
},
["Transform: Korave [DND]"] = {
383835,
},
["Ricostruzione Accelerata"] = {
383836,
},
["Barriera Ablativa"] = {
383840,
384020,
389726,
},
["Trattato Draconico sull'Ingegneria"] = {
383844,
},
["Tempo di Recupero Taivan"] = {
383847,
},
["Furia Frenetica"] = {
383848,
},
["Quasar Corrotto"] = {
383850,
383851,
383983,
},
["Scatto d'Ira Migliorato"] = {
383856,
},
["Abbattimento Rinvigorente"] = {
383857,
383859,
385472,
},
["Ipertermia"] = {
383860,
383874,
1242220,
},
["Salute Iniziale"] = {
383861,
},
["Evocazione: Goccia"] = {
383864,
},
["Semidigerito"] = {
383875,
},
["Giudizio Sconfinato"] = {
383876,
383970,
403064,
405278,
},
["Evocazione del Vomito"] = {
383878,
},
["Ordine a Taivan di Radunare"] = {
383879,
},
["Ordine a Taivan di Affrontare"] = {
383881,
386972,
},
["Furia del Re del Sole"] = {
383883,
},
["Armamenti Furenti"] = {
383889,
388049,
},
["[DNT] Dragonspawn Holding Paper"] = {
383914,
},
["Piumadura Furioso"] = {
383920,
387800,
389407,
},
["Cosmetic - Player Move To"] = {
383923,
},
["Create Nightborne Wine [DNT]"] = {
383924,
383933,
383938,
383943,
383946,
},
["Vincolato da Fuoco e Fiamme"] = {
383926,
},
["Torcia di Ferro del Vagabondo"] = {
383929,
},
["Trasporto dal Presidio di Merithra al Santuario Ombroso"] = {
383930,
},
["Globo di Ghiaccio Scheggiato"] = {
383931,
388931,
433824,
},
["Forgia del Custode della Terra"] = {
383932,
},
["Cuore Pulsante dell'Acqua"] = {
383934,
432692,
},
["Trasporto dal Santuario Ombroso al Presidio di Merithra"] = {
383937,
},
["Potere Sgretolante"] = {
383941,
},
["[DNT] Activate All Buildings"] = {
383942,
},
["[DNT] Dragonspawn Painting"] = {
383945,
383973,
},
["Quest End Scene (DNT)"] = {
383947,
},
["Trasporto da Lunedane al Santuario Ombroso"] = {
383948,
},
["Trasporto dal Santuario Ombroso a Lunedane"] = {
383949,
},
["Equipaggiamento da Gioco delle Isole dei Draghi"] = {
383950,
386692,
386708,
386709,
386711,
386712,
386713,
},
["Scintilla Reattiva"] = {
383952,
383955,
},
["Ululato Straziante"] = {
383953,
385479,
385636,
},
["Conversazione Privata"] = {
383961,
383962,
383963,
},
["[DNT] Conversation: Brawl"] = {
383964,
},
["Bruciatura Lenta"] = {
383967,
393036,
393037,
},
["Bombe di Grandine"] = {
383972,
383982,
384022,
384024,
396042,
},
["Evocazione: Tempesta Crescente"] = {
383975,
1264338,
},
["Cazzotto di Zoccolo"] = {
383976,
},
["Ritmo Arcano"] = {
383980,
383997,
},
["Fulmine Funesto"] = {
383981,
},
["Evocazione: Draco Anziano Elusivo"] = {
383987,
},
["Evocazione: Mantogelo Anziano Elusivo"] = {
383988,
},
["Aura Restrizione Lancio Missione"] = {
383990,
},
["Evocazione: Proiezione di Tyr"] = {
383998,
},
["[DNT] Sandy Death"] = {
383999,
384000,
},
["Raffica Nanica"] = {
384003,
384004,
},
["Summon Peppers [DNT]"] = {
384008,
},
["Peperoncino degli Zandalari Crudo"] = {
384009,
390482,
},
["Dracthyr Wings Close R ONLY Seated [DNT]"] = {
384010,
},
["Create Charred Peppers [DNT]"] = {
384011,
},
["Rifornimento Pesce"] = {
384012,
386887,
},
["Scena Avversario nella Corsa"] = {
384013,
},
["Impeto Statico"] = {
384014,
384015,
384016,
384021,
},
["Channel: Tinker Titan Orb [DNT]"] = {
384023,
},
["Spruzzo d'Acqua di Piumabrada"] = {
384025,
},
["Espulsione Schegge"] = {
384026,
384031,
384032,
},
["Pesce Missile"] = {
384034,
1266678,
},
["Forza Lancio Pesce Missile"] = {
384040,
},
["Stratega"] = {
384041,
},
["Frammentazione del Nucleo"] = {
384048,
384054,
384096,
384251,
},
["Oltraggioso"] = {
384049,
},
["Prezzo del Potere"] = {
384050,
},
["[DNT] Kill Credit: Get Raw Peppers"] = {
384055,
},
["Zandalari Male Hold Peppers [DNT]"] = {
384059,
},
["Pensieri Illuminati"] = {
384060,
},
["Rapidità del Raptor"] = {
384062,
384084,
385469,
},
["Alacrità Persistente"] = {
384063,
},
["Quarzo Devastante"] = {
384065,
},
["Vigore Concentrato"] = {
384067,
},
["Muro Impenetrabile"] = {
384072,
},
["Evocazione: Aquila - Stalliere"] = {
384075,
},
["[DNT] Firestorm"] = {
384078,
},
["Distorsore Planare"] = {
384081,
454748,
},
["Lancio Titanico"] = {
384090,
},
["Carica Creatura Bersaglio"] = {
384093,
},
["Translocation Book Cosmetic"] = {
384094,
},
["Torrettabot d'Allarme"] = {
384098,
384119,
384122,
454747,
},
["Urlo del Berserker"] = {
384100,
384102,
},
["Barriera Arcana Distrutta"] = {
384101,
},
["[DNT] Reset Counter"] = {
384103,
},
["[DNT] Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
384105,
},
["Scudo d'Energia"] = {
384108,
},
["Lancio Demolitore"] = {
384110,
394354,
},
["Calibri del Cartografo"] = {
384112,
},
["Sferzatempesta"] = {
384113,
384117,
},
["Detonazione di Precisione"] = {
384114,
467492,
471369,
474199,
},
["Murmur Residuale"] = {
384116,
},
["[DNT] Attack"] = {
384123,
384188,
384189,
429624,
1253695,
1253701,
1266152,
1266155,
1266156,
1266164,
1266189,
1287921,
},
["Corazzato fino ai denti"] = {
384124,
},
["Rigenerazione di Precisione"] = {
384126,
},
["[DNT] Detect Scorchling"] = {
384127,
},
["Scarica Sinistra"] = {
384128,
},
["Alacrità Aviana"] = {
384130,
},
["Energia Travolgente"] = {
384132,
384625,
},
["[DNT] Timeline: Primalist RP"] = {
384133,
},
["Interazione (Evocazione: Magmammut Addestrato)"] = {
384137,
},
["[DNT] Despawn Clones - 1"] = {
384142,
},
["Maelstrom Traboccante"] = {
384143,
384669,
410681,
},
["Maelstrom Concentrato"] = {
384146,
},
["Phase Blocker For Walk Back to Original Position [DNT]"] = {
384147,
},
["Maelstrom Furente"] = {
384149,
},
["Affiancamento degli Shikaar: Celerità"] = {
384156,
},
["Granulo di Combustione"] = {
384158,
384161,
},
["Affiancamento degli Shikaar: Colpo Critico"] = {
384159,
},
["Volontà del Carnefice"] = {
384162,
384173,
406937,
406940,
},
["Respiro delle Pianure"] = {
384163,
},
["Create Conversation - Spawn Crabs [DNT]"] = {
384164,
},
["Favore delle Pianure"] = {
384165,
},
["Scene Transition (DNT)"] = {
384167,
},
["Affiancamento degli Shikaar: Versatilità"] = {
384168,
},
["Affiancamento degli Shikaar: Maestria"] = {
384169,
},
["[DNT]Refti Run Away"] = {
384170,
},
["Creazione Oggetto: Vapori"] = {
384171,
},
["Holding Cooked Meat [DNT]"] = {
384175,
},
["[DNT] Channel Arcane Beam"] = {
384180,
384439,
389643,
},
["Peppers Name Override [DNT]"] = {
384181,
},
["Brezza Purificante"] = {
384182,
385440,
384281,
384282,
384285,
},
["Venti Protettivi"] = {
384183,
387081,
},
["Burrasca Accelerante"] = {
384184,
387080,
},
["[DNT] Channel Staff"] = {
384190,
},
["Punta di Freccia della Cacciatrice Shikaar"] = {
384191,
},
["Runa Vantus - Eranog"] = {
384192,
384195,
384200,
384201,
384202,
384203,
},
["Abilità della Cacciatrice Shikaar"] = {
384193,
},
["Channel: Read Floating Book (Dragon) (BronzeFX) [DNT]"] = {
384196,
409191,
},
["Ping Dracthyr (DNT)"] = {
384204,
},
["Runa Vantus - Terros"] = {
384205,
384206,
384207,
384208,
384209,
384210,
},
["Runa Vantus - Concilio Primordiale"] = {
384211,
384212,
384213,
384215,
384216,
},
["Runa Vantus - Amirdrassil"] = {
384214,
425358,
},
["Runa Vantus - Sennarth, il Soffio Gelido"] = {
384217,
384218,
384219,
384220,
384221,
384222,
},
["Runa Vantus - Dathea l'Ascesa"] = {
384224,
384225,
384226,
384227,
384228,
384229,
},
["Runa Vantus - Custode della Progenie Diurna"] = {
384230,
384231,
384232,
384233,
384234,
384235,
},
["Runa Vantus - Kurog Totem Truce"] = {
384236,
384237,
384238,
384239,
384240,
384241,
},
["Runa Vantus - Raszageth"] = {
384242,
384243,
384244,
384245,
384246,
384247,
},
["10.0 Sound Effect Aura 1 - Strangle - Vehicle Test"] = {
384254,
},
["Vaso di Magma"] = {
384256,
},
["Raccolta Frammento di Nucleo"] = {
384259,
},
["Pulsante Applicazione Potenziamento"] = {
384263,
},
["Circuito a Terra"] = {
384266,
395598,
395599,
395600,
},
["Pena di Smeraldo"] = {
384270,
},
["Teletrasporto: Statua"] = {
384274,
400326,
},
["[DNT] Cancel Emerald Grief"] = {
384275,
},
["Potenza a Cascata"] = {
384276,
},
["Frammento di Nucleo"] = {
384278,
},
["Polvere dell'Invigorimento"] = {
384280,
},
["[DNT] Dead - Resurrect Aura"] = {
384283,
434445,
},
["[DNT] Arcane Stack Aura"] = {
384288,
},
["Imboscata di Smorf"] = {
384290,
},
["Detonazione della Tempesta Alfa"] = {
384291,
},
["Imboscata di Siki"] = {
384294,
},
["Assalto Fulminante"] = {
384296,
},
["Carica Zen"] = {
384299,
384301,
384387,
384429,
384504,
384570,
},
["Imboscata di Barf"] = {
384302,
384325,
386168,
},
["Mini Pet Heart [DNT]"] = {
384303,
},
["Fuoco d'Artificio dello Stormo Nero"] = {
384310,
384313,
},
["Fuoco d'Artificio dello Stormo di Bronzo"] = {
384311,
384314,
},
["[DNT] Rejuvenation"] = {
384322,
},
["Lumaca Rotolante"] = {
384323,
384407,
},
["Projection Activates (Cosmetic)"] = {
384324,
385785,
},
["[DNT]Water Elemental Channel Titan Temple"] = {
384326,
},
["Impeto Finale"] = {
384329,
384332,
384333,
},
["Uccisione Istantanea Pesce Fuor d'Acqua"] = {
384330,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["No NPC Damage Below Override Points% - Test (ERR)"] = {
384335,
},
["Fusibili di Sicurezza del Meccanista"] = {
384338,
},
["OnLunkerr Handler (Harpooned Cosmetic!)"] = {
384339,
},
["Witness Rellen [DNT]"] = {
384342,
384563,
384589,
},
["[DNT]Water  Elementals Throwing Things"] = {
384344,
},
["[DNT] Cauldron Vis"] = {
384345,
},
["Armi Elementali"] = {
384355,
408390,
},
["Maelstrom Turbinoso"] = {
384359,
},
["[DNT] Time-Crazed"] = {
384381,
},
["Oh, Ratti!"] = {
384383,
},
["Errore in Miniatura"] = {
384384,
},
["Aura Required [DNT]"] = {
384386,
392824,
446633,
},
["Testimonianza di Rellen"] = {
384389,
384564,
384588,
},
["Impeto d'Energia d'Arciluce"] = {
384393,
},
["Rimozione Batteria"] = {
384394,
384399,
},
["Cancel - Aura Required [DNT]"] = {
384395,
},
["[DNT] Crafting a card"] = {
384398,
},
["Ingredienti Instabili"] = {
384401,
},
["Maelstrom Primordiale"] = {
384405,
},
["Attack2H>CombatWound [DNT]"] = {
384408,
},
["Sparring Aura: Attack2H/1H/Wound/Dodge"] = {
384409,
},
["Eat Cooked Meat [DNT]"] = {
384410,
384432,
1217200,
},
["Accumulo Statico"] = {
384411,
384437,
391612,
1308442,
1308447,
1308486,
},
["Kill Credit: Energy Captured"] = {
384413,
},
["Cattura dell'Energia"] = {
384414,
398044,
},
["[DNT] Dismount"] = {
384417,
400324,
434864,
},
["Creazione Oggetto: Bottiglia Energizzata"] = {
384420,
},
["Odore di Carne"] = {
384425,
},
["[UNUSED] Blaze of Glory"] = {
384431,
384433,
},
["Vino Turbinante"] = {
384435,
},
["Wild Arcana Summon (DNT)"] = {
384771,
384772,
},
["Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
384436,
},
["[DNT] Cauldron Vis - Cleansed"] = {
384440,
},
["Invocazione di Thorim"] = {
384444,
1219461,
},
["Lignaggio del Taumaturgo"] = {
384447,
},
["Burning - Periodic Damage [DNT]"] = {
384453,
},
["Pesca in piedi"] = {
384458,
},
["Contratto - Tuskarr"] = {
384459,
384460,
384461,
},
["Contratto - Valdrakken"] = {
384462,
384463,
384464,
},
["Contratto - Centauri"] = {
384465,
384466,
384467,
},
["Setole Fuse"] = {
384471,
392218,
},
["Bolla Potenziante"] = {
384475,
},
["Rinforzo della Barriera"] = {
384478,
},
["Esperienza della Storia di Tapionnuq"] = {
384480,
},
["[DNT] Periodic WS Check"] = {
384482,
386917,
388030,
},
["Maggiordomo Selistra"] = {
384483,
},
["Cosmetic Spear Stack"] = {
384484,
384488,
},
["Scarpe di Gomma"] = {
384485,
},
["Rivestimento Condensatore a Molla"] = {
384489,
384491,
},
["Scontro tra Khan"] = {
384497,
},
["Just JumpCharged"] = {
384500,
},
["[DNT] Ghost Disappear"] = {
384502,
},
["[DNT] Ping Celormu 4"] = {
384505,
418285,
},
["[DNT] Ballista Checked"] = {
384506,
},
["Nuvola d'Oro"] = {
384509,
},
["Fiamma Primordiale"] = {
384511,
384514,
384523,
397114,
},
["Hold Bucket [DNT]"] = {
384513,
},
["Quest Accept: Cover [DNT]"] = {
384517,
437058,
},
["[DNT] Backup Teleport Item"] = {
384521,
443279,
},
["Benedizione di Ohn'ahra"] = {
384522,
393088,
},
["Pugno Titanico"] = {
384524,
},
["Spiegazioni"] = {
384525,
384526,
384527,
},
["Benedizione del Guardiano"] = {
384532,
384560,
},
["Coccola"] = {
384533,
397575,
},
["Nutrimento Kilpi"] = {
384538,
},
["Tromba di Taivan"] = {
384539,
},
["Trasporto Pony Gonfiabile"] = {
384540,
},
["Evocazione: Kilpi"] = {
384541,
},
["[DNT] Become Teera"] = {
384542,
},
["Pelliccia Comoda"] = {
384543,
},
["Respinta Testata Caprone"] = {
384545,
},
["Forza Lancio Testata Caprone"] = {
384546,
},
["Pesce per Kilpi"] = {
384549,
},
["[DNT] Maintain Summon Teera Vehicle"] = {
384551,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["Creazione Configurazione dei Tratti del Volo Draconico"] = {
384557,
},
["[DND] Banner Planted Credit"] = {
384559,
},
["[DNT] Forge Inspection"] = {
384562,
},
["Versatilità dello Spezzadrachi"] = {
384565,
},
["[DNT]Sit Ground and Cheer"] = {
384567,
},
["Ruggito Territoriale"] = {
384571,
},
["[DNT]Cancel Bottle Drinking Aura"] = {
384572,
},
["Channel: Look Through Spyglass (Undead Female) [DNT]"] = {
384573,
},
["Evocazione: Mostro Marino"] = {
384574,
},
["Periodic Damage - Generic [DNT]"] = {
384576,
},
["[DNT] Near the Dim Forge"] = {
384578,
},
["Folate Letali"] = {
384580,
384584,
384650,
384654,
},
["Dummy ping [DNT]"] = {
384582,
384593,
386358,
401259,
},
["Risolutezza Indistruttibile"] = {
384583,
384986,
},
["Greet Kilpi [DND]"] = {
384586,
},
["Martello dei Djaradin"] = {
384587,
},
["[DND] Summon Planted Banner"] = {
384592,
},
["Sangue della Guardia del Khan"] = {
384594,
384598,
384605,
},
["Ready [DNT]"] = {
384600,
},
["[DNT]Earth Elemental Channel Titan Temple"] = {
384602,
},
["Channel: Carry Explorers Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
384603,
},
["Trasporto Lumaca"] = {
384606,
},
["Tier 1 Rank Testing (DNT)"] = {
384609,
},
["Conversation: Wrathion Getting Ready [DNT]"] = {
384610,
},
["Erudizione Prodigiosa"] = {
384612,
},
["Statua di Drago Adornata"] = {
384614,
384618,
},
["Ritorno di Fiamma Temporale"] = {
384617,
},
["Channel: Water Spout and Earth Spikes [DNT]"] = {
384619,
},
["Aquacco"] = {
384621,
},
["Burrasca di Fulmini"] = {
384622,
384626,
384634,
384642,
384647,
},
["Urto della Forgia"] = {
384623,
},
["Carezza al Draghetto"] = {
384627,
},
["Comando di Alfa"] = {
384629,
},
["Consumo Baccelli"] = {
384636,
},
["Zona della Velocità di Zoccoli Calpestanti"] = {
384639,
},
["Braci Roventi di Kyrakka"] = {
384649,
},
["Sovrannaturale"] = {
384658,
},
["Forza Paralizzante"] = {
384660,
384677,
},
["Scaglia Duratura di Granyth"] = {
384661,
433000,
434064,
434270,
},
["Berserk: Frenesia"] = {
384668,
},
["[DNT] Cosmetic - Sleep Zzz"] = {
384670,
1236801,
1236823,
},
["Berserk: Inseguitore della Giungla"] = {
384671,
},
["Diffusione Marciume"] = {
384672,
384673,
},
["Belongings Acquired [DNT]"] = {
384676,
},
["Totem Acquired [DNT]"] = {
384681,
},
["Deposito di Draconium"] = {
384688,
},
["Deposito Fuso di Draconium"] = {
384690,
},
["Deposito di Serevite"] = {
384692,
},
["Deposito Ricco di Draconium"] = {
384693,
},
["Specializzazione in Forgiatura Appresa"] = {
384695,
},
["Ruggito Cristallino"] = {
384696,
384697,
384699,
},
["Specializzazione in Alchimia Appresa"] = {
384700,
},
["Specializzazione in Incantamento Appresa"] = {
384701,
},
["Specializzazione in Ingegneria Appresa"] = {
384702,
},
["Specializzazione in Erbalismo Appresa"] = {
384703,
},
["Specializzazione in Oreficeria Appresa"] = {
384705,
},
["Specializzazione in Scuoiatura Appresa"] = {
384708,
},
["Specializzazione di Sartoria Appresa"] = {
384709,
},
["Scudo Magico Illusorio"] = {
384710,
},
["Pergamena Magica Illusoria - Missile di Magma"] = {
384711,
},
["[DNT] Check Summon Artisan's Courier"] = {
384712,
},
["[DNT] Summon Lava Snail"] = {
384714,
440027,
},
["Coperto di Piume"] = {
384715,
384920,
386950,
399338,
399340,
399341,
},
["[DNT] Summon Magma Pot"] = {
384718,
},
["[DNT] Summon Hammer"] = {
384719,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
},
["Pregiato"] = {
384731,
},
["Comune"] = {
384732,
},
["Epico"] = {
384733,
},
["Smoky poof - Self [DNT]"] = {
384734,
},
["[DNT] Ping Boss"] = {
384737,
412759,
},
["Vento Vigoroso"] = {
384744,
},
["Propulsori in Avanti"] = {
384745,
},
["[DNT] Blacksmith Spec Point Mentor"] = {
384746,
},
["[DNT] Enchanting Spec Point Mentor"] = {
384747,
},
["[DNT] Engineering Spec Point Mentor"] = {
384748,
},
["[DNT] Herbalism Spec Point Mentor"] = {
384749,
},
["[DNT] Inscription Spec Point Mentor"] = {
384750,
},
["[DNT] Jewelcrafting Spec Point Mentor"] = {
384751,
},
["[DNT] Leatherworking Spec Point Mentor"] = {
384753,
},
["[DNT] Mining Spec Point Mentor"] = {
384754,
},
["[DNT] Skinning Spec Point Mentor"] = {
384755,
},
["[DNT] Tailoring Spec Point Mentor"] = {
384756,
},
["Evocazione: Invocatore di Tuoni"] = {
384757,
},
["[DNT] Mirror Image"] = {
384762,
427424,
1217313,
},
["Specchiato"] = {
384763,
384807,
},
["Qua Qua"] = {
384766,
384767,
},
["Trasporto Giocattolo Scartato"] = {
384769,
},
["Rilascio Giocattolo Scartato"] = {
384770,
},
["Alla morte - Attivazione Magia Selvaggia"] = {
384774,
},
["Ricercatore del Calderone"] = {
384785,
384786,
384788,
},
["Raccolta Carte di Lunacupa"] = {
384787,
},
["Frammenti Taglienti"] = {
384790,
385638,
388998,
},
["Salva"] = {
384791,
388909,
400456,
},
["Death - instant - self [DNT]"] = {
384793,
},
["Baco da seta a Sorpresa"] = {
384794,
},
["[DND] Summon Enchanted Debris"] = {
384795,
},
["Elusione del Cacciatore"] = {
384799,
},
["Riparazione Tamburo"] = {
384800,
384814,
},
["Chiave Risonante"] = {
384802,
},
["[DNT] Ping Soldier to Attack"] = {
384805,
},
["Spinta Tesoro d'Alchimia"] = {
384806,
},
["Vento Guardiano"] = {
384808,
385753,
},
["Sigillo della Carità"] = {
384810,
384815,
},
["[DNT] Humming Crystal 01"] = {
384811,
},
["[DNT] Humming Crystal 02"] = {
384812,
},
["[DNT] Humming Crystal 03"] = {
384813,
},
["Giocare col Cibo"] = {
384816,
},
["Gioco in Compagnia"] = {
384817,
},
["Creazione Connessioni"] = {
384818,
},
["Slime Chest [DNT]"] = {
384819,
},
["Darkmoon Card Credit"] = {
384822,
},
["Compassione del Calcacieli"] = {
384824,
388376,
},
["Lancio Erbagatta"] = {
384825,
},
["[DND] Summon Faintly Enchanted Remains"] = {
384826,
},
["Richiamo delle Iene"] = {
384827,
384929,
385435,
394536,
394540,
},
["[DND] Crystal Visual"] = {
384833,
},
["Cosmetic Flavor[DNT]"] = {
384835,
1234759,
},
["[DNT] Aura - Rocket Base"] = {
384836,
},
["Evocazione: Cucciolo Esteso"] = {
384843,
},
["Spawn Chest [DNT]"] = {
384844,
384846,
390291,
397073,
397074,
401404,
},
["[DNT]Slimed Cub Effect"] = {
384845,
},
["Borsa del Reliquiario Senza Fondo"] = {
384849,
},
["Schiaffo Ittico!"] = {
384853,
384854,
},
["Spolvero"] = {
384855,
},
["[DND] Enchanted"] = {
384856,
},
["[DNT] Curious Glyph. Remove Item and Cancel Aura (MJS)"] = {
384857,
},
["Sbarramento del Globo"] = {
384858,
384859,
384860,
},
["Cartapecora Illusoria - Talismano dell'Amore"] = {
384869,
},
["Cuscino Viola Soffice"] = {
384870,
},
["Cuscino del Reliquiario di Pelle"] = {
384871,
},
["Cuscino Triangolare Piccolo"] = {
384872,
},
["Marmosona Grigia"] = {
384874,
},
["Stendardo della Lega degli Esploratori"] = {
384875,
},
["Stendardo del Reliquiario"] = {
384876,
},
["Set: Armature di Stoffa della Spedizione Rinomata"] = {
384877,
},
["Set: Armature di Cuoio della Spedizione Rinomata"] = {
384878,
},
["Set: Armature di Maglia della Spedizione Rinomata"] = {
384879,
},
["Set: Armature a Piastre della Spedizione Rinomata"] = {
384880,
},
["Totem Sfogatempeste"] = {
384881,
384888,
386427,
386915,
},
["Fulmine Sfogatempeste"] = {
384882,
384883,
},
["Overcharged Tesla Coil Active [DND]"] = {
384884,
},
["Taglio del Cavo"] = {
384885,
384886,
384887,
},
["Cambiale"] = {
384890,
},
["Defibrillatore Realistico Convincente"] = {
384893,
384895,
384902,
384903,
447366,
},
["Tiro al Galoppo"] = {
384896,
384898,
384900,
},
["Sigillo della Pietà"] = {
384897,
384906,
},
["Raffica di Dardi d'Osso"] = {
384899,
},
["Create Book [DNT]"] = {
384912,
404486,
},
["Nesingwary Conversation Trigger [DNT]"] = {
384915,
},
["Soffocamento I"] = {
384923,
},
["Soffocamento II"] = {
384925,
},
["Evocazione: Drago Blu"] = {
384927,
},
["Fyrakk Imprigionato"] = {
384928,
},
["[DND] Banner Target"] = {
384932,
},
["Annullamento Soffocamento I"] = {
384934,
},
["Contrastato"] = {
384938,
391956,
},
["Annullamento Soffocamento II"] = {
384939,
},
["Destino Rigoglioso"] = {
384948,
},
["Destino Sereno"] = {
384949,
},
["Slime Spawn Aura (Dummy)"] = {
384950,
},
["Slime Spawn Aura Remove Stack (Dummy)"] = {
384951,
},
["Trasporto Draconico al Trono"] = {
384954,
392402,
},
["Evocazione: Drago Verde"] = {
384955,
},
["[DNT] Crates Visual"] = {
384956,
},
["Seme Miasmatico"] = {
384957,
384962,
395247,
395249,
},
["[DNT] Attach Rope to Hornswog"] = {
384959,
},
["Vorquin Guardiano"] = {
384963,
},
["Piume Arruffate"] = {
384967,
},
["Respinta delle Piume Arruffate"] = {
384968,
},
["Parole Tonanti"] = {
384969,
},
["Carne Odorosa"] = {
384970,
},
["[DNT] Trigger Ruriq to Despawn"] = {
384983,
},
["Conversation Cleanup [DNT]"] = {
384985,
},
["Possesso Stendardo"] = {
384988,
388150,
388179,
388191,
},
["Evocazione: Drago di Bronzo"] = {
384990,
},
["Sguardo Straziante"] = {
384993,
},
["Ottima Cena"] = {
384998,
},
["Infuso di Gelo"] = {
385001,
409196,
409198,
410674,
},
["Risolutezza Testata"] = {
385002,
},
["Infuso di Terra"] = {
385004,
},
["Cura Accelerata"] = {
385015,
},
["Near Garden Water [DNT]"] = {
385018,
},
["Velocità Meccanica"] = {
385030,
},
["Tiro del Vento"] = {
385031,
},
["Azzeramento Tempi di Recupero"] = {
385034,
417703,
},
["Potenziamento Azzurro"] = {
385035,
},
["Aura Barrier (DNT)"] = {
385040,
},
["Infuso di Decadimento"] = {
385048,
},
["Infuso di Energie Titaniche"] = {
385049,
},
["Cosmetic [DNT]"] = {
385050,
418267,
472254,
472256,
1215839,
1239429,
},
["Permanent Feign Death (Cosmetic Only, Sleep Anim) [DNT]"] = {
385057,
},
["Furia di Odyn per Mano Secondaria"] = {
385061,
},
["Ambizione Bruciante"] = {
385063,
},
["Devastazione Fulminante"] = {
385064,
385065,
387623,
388115,
391940,
},
["Carica salto dal Gelo alla Terra"] = {
385066,
},
["Carica del Salto dalla Terra al Gelo"] = {
385067,
},
["Cura dei Draghetti"] = {
385070,
},
["Addestrato sul Campo"] = {
385071,
},
["Evocazione: Emulatore Ambientale"] = {
385085,
},
["Mantenimento Giorno Tranquillo"] = {
385087,
},
["Forgiato dalla Battaglia"] = {
385088,
},
["Modalità Immagine Arcana"] = {
385089,
},
["Giorno Tranquillo"] = {
385091,
452656,
},
["Evocazione: Totem dei Tuskarr -Solo Suono"] = {
385094,
397396,
},
["S.E.L.F.I.E. Arcano"] = {
385095,
},
["Globo del Getto di Vento"] = {
385096,
},
["Scosse d'Assestamento Tonanti"] = {
385099,
},
["[DNT] Lava Beam"] = {
385101,
396755,
},
["Calcio alla Macchina"] = {
385105,
},
["Prosciugamento Seme"] = {
385108,
},
["Spira Sismica"] = {
385109,
385124,
385158,
395242,
},
["Eagle Carrying Duckling [DNT]"] = {
385110,
},
["Mantenimento Viltempesta"] = {
385112,
},
["Evocazione: Toluiqi"] = {
385113,
385114,
},
["Vorquin Corazzato Maestoso"] = {
385115,
},
["Sorpresa Setosa"] = {
385116,
},
["[DNT] Ping Image"] = {
385117,
},
["[DNT] Proc Combat Ping Image"] = {
385118,
},
["Aria Arcana"] = {
385121,
},
["Ciclone Calmo"] = {
385123,
},
["Mantenimento Ciclone Calmo"] = {
385128,
},
["Sigillo dell'Ordine"] = {
385129,
},
["Calcafaglia Vorquin Corazzato"] = {
385131,
},
["Arcane Air Area Trigger (DNT)"] = {
385132,
},
["Vorquin Corazzato Rapido"] = {
385134,
},
["Mantenimento Corona di Ghiaccio"] = {
385136,
},
["Soffio di Scisto"] = {
385137,
},
["Telaio di Teladraconica Antico"] = {
385139,
385150,
},
["Spire Sismiche"] = {
385147,
},
["Cieli Ardenti"] = {
385151,
427417,
427419,
427420,
427421,
},
["Mantenimento Cieli Ardenti"] = {
385152,
},
["Vortice Crepitante"] = {
385153,
385159,
385267,
},
["Mantenimento Distorsione Fatua"] = {
385162,
},
["Seal of the Crusader [NYI]"] = {
385165,
},
["Gelo Perpetuo"] = {
385167,
},
["[DNT] Summon Warden"] = {
385175,
},
["Ancient Dragonweave Loom Credit"] = {
385180,
},
["Gracidio Soverchiante"] = {
385181,
385187,
},
["Segrete delle Incarnazioni"] = {
385182,
},
["Possesso Set da Tè"] = {
385184,
1232522,
},
["Soffio Puzzolente"] = {
385186,
388060,
},
["Nova del Marciume Avvizzente"] = {
385194,
},
["Respinta Palla di Neve"] = {
385195,
},
["Non Ancora Implementato"] = {
385196,
},
["Elenco dei Materiali per il Razzo di Boomthyr"] = {
385201,
},
["Sussurro delle Profondità"] = {
385210,
385220,
385221,
385301,
385673,
},
["Sussurro del Fato"] = {
385213,
385219,
385222,
385358,
385664,
},
["Sussurro del Caos"] = {
385214,
385218,
385223,
385663,
},
["Sussurro di Rabbia"] = {
385216,
385217,
385658,
},
["[DNT] Trigger Lava Beam"] = {
385224,
385287,
385288,
},
["Tocco della Rabbia"] = {
385225,
385370,
},
["Lava Spray [DNT]"] = {
385226,
},
["[DNT] Rising Tempest Spawn"] = {
385227,
},
["[DNT] Kill Credit: Brawl Complete"] = {
385230,
},
["[DNT] Kill Credit (Flowery 2)"] = {
385231,
},
["On Death Effect (Cosmetic)"] = {
385232,
},
["[DNT] Always Sheathed"] = {
385235,
},
["[DNT] Respawn Geode"] = {
385236,
},
["Spinta Iniziale dei Venti Impetuosi"] = {
385237,
},
["Nodo Trasporto: Cittadella d'Ossidiana"] = {
385238,
},
["placeholder"] = {
385240,
},
["[DNT] Summon Wraith"] = {
385241,
},
["[DNT] Teleport FROM Seat of the Aspects"] = {
385242,
},
["Possesso Tavoletta"] = {
385244,
406947,
},
["Ossessione del Vortice Crepitante"] = {
385245,
},
["[DNT] Despawn Geode"] = {
385259,
},
["Ricognitrice Ohuna Insigne"] = {
385260,
},
["Ohuna Alascura"] = {
385262,
},
["Cucciolo di Zenet"] = {
385266,
},
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["Stordimento da Crescendo Aereo"] = {
385269,
},
["Tremore Fratturante"] = {
385270,
385280,
385284,
385355,
386680,
},
["[DNT] Respawn Counter"] = {
385271,
},
["[DNT] Kill Credit (Flowery)"] = {
385272,
},
["Podio del Cifrario"] = {
385274,
},
["Trasporto Barile Esplosivo"] = {
385289,
},
["Slitta Magica"] = {
385297,
385298,
},
["Item Purchase Credit [DNT]"] = {
385299,
},
["Trappola Dentata"] = {
385302,
385303,
},
["Nuova Creazione Equipaggiamento"] = {
385304,
389190,
389191,
389192,
389193,
389194,
389195,
389196,
},
["Create Fabric Scrap Conversation 2 [DNT]"] = {
385306,
},
["Create Fabric Scrap Conversation 3 [DNT]"] = {
385307,
},
["Impeto Violento"] = {
385329,
},
["Detonating Crystal Near Death Cosmetic"] = {
385332,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["Furtività Arcana"] = {
385335,
},
["Spazio per il Dolce"] = {
385336,
},
["Evocazione: Dolce"] = {
385337,
},
["Paura Arcana"] = {
385341,
},
["[DNT] Hearthstone Bind Reporting"] = {
385345,
},
["Guizzo Curativo"] = {
385350,
385375,
},
["Ping del Titano di Cristallo"] = {
385357,
},
["Infermità Marcescente"] = {
385361,
},
["Discesa alla Fonte"] = {
385362,
},
["Make Gem [DNT]"] = {
385364,
385381,
},
["Bastone dell'Incantatrice Distorcente"] = {
385365,
385366,
385367,
},
["Accelerato"] = {
385368,
},
["Annullamento Benedizione"] = {
385369,
},
["Apparenza Arcana"] = {
385371,
385372,
405367,
405368,
},
["[DNT] Disappear"] = {
385374,
},
["Sendrax Smash [DNT]"] = {
385376,
},
["Projection Visual (Cosmetic)"] = {
385378,
},
["Stasi Arcana"] = {
385379,
388852,
393315,
393321,
393441,
393442,
393446,
393448,
403586,
460162,
1244365,
1251164,
},
["Knockback Small [DNT]"] = {
385385,
},
["Evocazione: Esploratrice Tomul"] = {
385388,
},
["Assalto alle Gambe"] = {
385390,
},
["Singhiozzi Temporali"] = {
385397,
},
["[DNT] Chance to Hiccup"] = {
385398,
},
["Distruzione Scatenata"] = {
385399,
388804,
},
["Evocazione: Guardia del Khan 1"] = {
385400,
},
["Correttori Vitali di Arciluce"] = {
385403,
385404,
393795,
},
["Terrinerzia"] = {
385407,
},
["Ahi, Ahi, Ahi!"] = {
385409,
},
["Immagine Residua"] = {
385414,
391309,
400745,
431875,
},
["Aspirazione alla Divinità"] = {
385416,
385417,
},
["[DNT] Alter Time Poof Visual"] = {
385418,
},
["Globo della Difesa del Costrutto"] = {
385419,
},
["Frenesia dello Spezzatore"] = {
385420,
385699,
},
["Sigillo dell'Alacrità"] = {
385425,
},
["Caparbietà"] = {
385427,
},
["[DNT] Defense Orb Creation"] = {
385428,
},
["Salute Arcana"] = {
385429,
},
["Attacco del Golem Arcano"] = {
385431,
},
["Effluvio Tossico"] = {
385442,
385451,
},
["Fortuna Arcana"] = {
385444,
},
["Fabbro!"] = {
385448,
385454,
},
["Sigillo del Vigore"] = {
385450,
},
["Alchimista!"] = {
385452,
385453,
},
["Incantatore!"] = {
385455,
385458,
},
["Mappa Esplosiva"] = {
385456,
385651,
385697,
385698,
},
["Sword Rested on Shoulder [DNT]"] = {
385457,
},
["Ingegnere!"] = {
385459,
385592,
},
["Erbalista!"] = {
385460,
385599,
},
["Storm Punch [DNT]"] = {
385461,
},
["Runografo!"] = {
385465,
385596,
},
["Ping Warpcaster Delandra"] = {
385466,
},
["Evocazione: Dragone di Mana"] = {
385467,
},
["Ingresso Salterino"] = {
385468,
},
["[DNT] Maintain Summons - Murloc Hopper"] = {
385470,
},
["Evocazione: Incantatrice Distorcente Delandra"] = {
385471,
},
["Piacere della Follia"] = {
385473,
},
["Pulizia Missione"] = {
385474,
386068,
431759,
},
["Riflessione..."] = {
385477,
},
["Trasporto dal Santuario Ombroso a Lunedane [PERSONALE]"] = {
385480,
},
["Riposo sull'Arma"] = {
385485,
},
["[DNT] Summon - Murloc Hopper"] = {
385487,
},
["[DNT] Quest Complete: Send Event"] = {
385488,
},
["Lancio Pasticcio del Draghetto Evocato"] = {
385491,
},
["Raccolta di Cobalto"] = {
385494,
},
["Evocazione: Bombardiere della Tempesta"] = {
385495,
},
["Tyr's Shield (Area Trigger)"] = {
385496,
},
["Drink Potion [DNT]"] = {
385497,
1251318,
1252032,
1304122,
},
["Tyr's Shield (Visual)"] = {
385498,
},
["[DNT] Position Script"] = {
385499,
},
["Creazione Mappa del Tesoro: Pianure di Ohn'ahra"] = {
385500,
},
["[DNT] Timeline: Balakar Mystic"] = {
385502,
},
["Rupe Risvegliata"] = {
385506,
385516,
386059,
386794,
},
["Soffio di Neltharion"] = {
385519,
385520,
},
["[DNT] Maruuk War Stomp AI Aura"] = {
385521,
},
["Dracthyr Reaction Ping Orgrimmar [DNT]"] = {
385522,
},
["Dracthyr Reaction Aura Orgrimmar [DNT]"] = {
385523,
},
["Deglutizione"] = {
385525,
385551,
385555,
388245,
388248,
454622,
},
["Miasma Stritolante"] = {
385527,
},
["Fishing (Nat Pagle Pole + Murloc  Bobber) [DNT]"] = {
385529,
},
["Cristalli Detonanti"] = {
385530,
},
["Zoccoli Calpestanti"] = {
385533,
392908,
},
["Aiuto di Celormu"] = {
385534,
385535,
},
["Raffica Fiammeggiante"] = {
385536,
385567,
385568,
448947,
448950,
448957,
448963,
1305865,
1310625,
},
["Tapionnuq Cuddles Kilpi [DND]"] = {
385550,
},
["Channel: Lava Ball (With Pool) (VISUAL HIGHER UP) [DNT]"] = {
385552,
},
["[DNT] Centaur Spirits Ultimate AI Aura"] = {
385554,
},
["Carica dell'Orso"] = {
385556,
385557,
385877,
385878,
473677,
473678,
},
["Assalti della Forza del Vento"] = {
385559,
385560,
},
["[DNT] Cancel Centaur Ultimate AI Aura"] = {
385562,
},
["Vicino a Raszageth"] = {
385565,
},
["[DNT] Teera Repelling Wind AI Aura"] = {
385566,
},
["Prigioni dei Titani"] = {
385570,
},
["Dominazione Migliorata"] = {
385571,
},
["Assalto Mortale Migliorato"] = {
385573,
},
["Ala della Tempesta"] = {
385574,
388659,
388665,
388876,
471564,
471565,
},
["Globo Antico"] = {
385578,
385579,
385781,
},
["Pergamena Magica Illusoria - Vento Gelido"] = {
385584,
},
["Pergamena Magica Illusoria - Scarica Arcana"] = {
385585,
},
["Orefice!"] = {
385586,
385593,
},
["Conciatore!"] = {
385587,
385594,
},
["Minatore!"] = {
385588,
385595,
},
["Scuoiatore!"] = {
385589,
385597,
},
["Sarto!"] = {
385590,
385598,
},
["Lancio Bengala di Segnalazione"] = {
385602,
},
["Professionista Apprendista"] = {
385614,
},
["Pergamena Magica Illusoria - Brezza Turbinante"] = {
385615,
},
["20% della Salute"] = {
385617,
419973,
},
["Evocazione: Primalisti"] = {
385618,
385630,
},
["Evocazione: Incantatore Primalista"] = {
385619,
385620,
},
["[DNT] A Gift for Miguel - Clean Up"] = {
385622,
385623,
},
["Eat a Marmoset [DNT]"] = {
385624,
},
["Aura del Risoluto"] = {
385633,
},
["PvP Flare Gun (DNT)"] = {
385637,
385642,
385647,
385653,
},
["Schinieri della Vendetta Rapida"] = {
385639,
},
["Enemy Projection Visual (Cosmetic)"] = {
385640,
},
["[DNT/Unused] Present Jar"] = {
385654,
},
["Threat Ping"] = {
385661,
},
["Grazia di Ohn'ahra"] = {
385665,
},
["Bevanda Rinvigorente"] = {
385693,
},
["[DNT/Unused] Present Dagger"] = {
385694,
},
["Stato di Flusso"] = {
385696,
390148,
1246922,
1249540,
1331597,
},
["Piedi Freddi"] = {
385701,
385706,
1268671,
1268673,
},
["Crumbling Elemental [DNT]"] = {
385702,
412170,
},
["[DNT/Unused] Present Watering Can"] = {
385705,
},
["Creazione Mappa del Tesoro: Thaldraszus"] = {
385708,
386308,
386311,
},
["Concentrazione Intensa"] = {
385709,
},
["[DNT] Ping - Deathwing Dead"] = {
385715,
},
["Knockback Area Trigger Aura"] = {
385717,
},
["Predone Crudele"] = {
385718,
470068,
470070,
},
["Tasche Piene"] = {
385720,
},
["Evocazione: Merenda"] = {
385721,
385730,
},
["Tempesta Silente"] = {
385722,
385727,
},
["Forza Lancio Uccisione Boss Elementale"] = {
385729,
},
["Aura Uccisione Boss Elementale"] = {
385731,
},
["Uooosh!"] = {
385732,
1257917,
},
["Kill Random Target"] = {
385733,
},
["Dardo di Vapore"] = {
385734,
391948,
},
["Cielartiglio Instabile"] = {
385738,
},
["Uccisione Coordinata"] = {
385739,
389879,
},
["Scarica della Pecora"] = {
385740,
},
["[DNT] Flight Over - Murloc Hopper"] = {
385741,
},
["Affamato e Arrabbiato"] = {
385743,
1253981,
},
["Cosmetic Lightning Beam"] = {
385744,
},
["[DNT] Cancel Summons - Murloc Hopper"] = {
385746,
},
["Always Malfunction (DNT)"] = {
385749,
},
["[DNT] Teleport Check - Murloc Hopper"] = {
385750,
},
["[DNT] Cancel Everything - Murloc Hopper"] = {
385751,
},
["Lancio Caramella del Cinghiale Evocata"] = {
385760,
},
["Creazione Mappa del Tesoro: Sponde del Risveglio"] = {
385763,
386262,
386268,
391957,
},
["Applicazione Caleidoscopio Giroscopico"] = {
385766,
385768,
385770,
},
["Applicazione Blocco di Propulsione dei Proiettili"] = {
385772,
385773,
},
["Furious Dragon Ping Djaradin"] = {
385780,
},
["Ribaltamento Tavolo"] = {
385782,
385790,
386206,
386214,
},
["Pelliccia Arruffata"] = {
385786,
385787,
},
["[DNT] Permanent Feign Death"] = {
385788,
},
["Dolcetto Evocato"] = {
385789,
},
["Scalecracker Bonus Objective [DNT]"] = {
385791,
},
["Evocazione: Emettitore Precipitazioni Centralizzato"] = {
385792,
},
["Channel: FlySitGround [DNT]"] = {
385801,
},
["Arco da Caccia"] = {
385804,
391194,
391213,
391214,
391216,
391994,
},
["Turbine Violento"] = {
385805,
388046,
},
["Teletrasporto: Valdrakken"] = {
385808,
388916,
395277,
408574,
408746,
},
["Evocazione: S.A.L.V.A.T.O.R.E."] = {
385809,
385968,
385969,
},
["Frenesia Feroce"] = {
385810,
},
["Taglio Aereo"] = {
385812,
},
["Malato e Sofferente"] = {
385815,
},
["Pergamena Magica Illusoria - Talismano dell'Amore"] = {
385822,
},
["Pergamena Magica Illusoria - Globo d'ombra"] = {
385823,
},
["Scarica del Decadimento"] = {
385828,
423687,
423692,
423694,
},
["Annullamento Visualizzazione Energia"] = {
385829,
392029,
},
["Send Event: Summon Mana Wyrm"] = {
385837,
},
["Captain Exposition Flavor [DNT]"] = {
385839,
},
["Coraggio Arcano"] = {
385841,
},
["Equalizzatore Arcano"] = {
385844,
385845,
385846,
385847,
397091,
},
["Liberazione Pesce"] = {
385852,
392828,
},
["Rifornimento Aereo di Pesce"] = {
385853,
},
["Extra Button [DNT]"] = {
385854,
},
["[DNT] Professions Onboarding Skip"] = {
385855,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Dardi di Pesce"] = {
385859,
385861,
386167,
386339,
386557,
},
["Pallesplosione Tossica"] = {
385862,
},
["Forgiatuoni Allarmato"] = {
385863,
385866,
385873,
},
["Pallesplosione Arcana"] = {
385865,
},
["Bolla Fangosa"] = {
385867,
},
["Carica degli Azmurloc"] = {
385869,
385870,
},
["[DNT] Azmurloc Charge Called"] = {
385872,
},
["[DNT] Summon Azmurloc - 3a"] = {
385874,
},
["[DNT] Summon Azmurloc - 3b"] = {
385875,
},
["[DNT] Summon Azmurloc - 3c"] = {
385876,
},
["Guglia Infranta"] = {
385879,
},
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["Insegnamenti della Mietitura Oscura"] = {
385881,
},
["Mimetizzazione Arborea"] = {
385882,
},
["Manutenzione"] = {
385883,
392331,
1227334,
1227335,
},
["Artiglio Squarciatempo"] = {
385884,
},
["Duro Come la Roccia"] = {
385888,
385890,
},
["Iniziato Agitato"] = {
385894,
385895,
385896,
},
["Devastazione Terrestre"] = {
385898,
385913,
},
["Kill Credit: Injured Whelp Interact"] = {
385900,
},
["[DNT] Summon Companions"] = {
385901,
},
["Cuore Spezzato di Umbrelskul"] = {
385902,
432699,
},
["Infermità di Cristallo"] = {
385903,
433522,
433768,
433786,
},
["[DNT] Ready2HL Arms only"] = {
385904,
},
["Linfa dell'Albero"] = {
385908,
385932,
},
["Mantenimento Tempesta di Pioggia"] = {
385910,
},
["Muro di Vento"] = {
385911,
},
["Mantenimento Tempesta di Neve"] = {
385915,
},
["Io e Me Stesso"] = {
385917,
},
["Grow and Image (DNT)"] = {
385918,
},
["Stella Danzante"] = {
385919,
385921,
},
["Mastodonte Allarmato"] = {
385920,
385922,
385927,
},
["[DNT] Murloc Pilot Attire"] = {
385924,
},
["Mantenimento Tempesta di Sabbia"] = {
385926,
},
["Mantenimento Pioggia di Cenere"] = {
385929,
},
["Fishing (Chief Telemancer Oculeth + Portal) [DNT]"] = {
385933,
},
["[DNT] RP Chat Bubble"] = {
385934,
424930,
424932,
424933,
424934,
424935,
435271,
436403,
441339,
443296,
443849,
445182,
446157,
450122,
463787,
469216,
469217,
469218,
469219,
1223636,
1226496,
1226902,
1226992,
1227101,
1227169,
1231780,
1231985,
1232092,
1232455,
1232602,
1232656,
1232658,
1232977,
1233294,
1233648,
1233696,
1233816,
1238955,
1239291,
1243688,
1243730,
1243750,
1247302,
1249978,
1250017,
1250018,
1250030,
1250245,
1260895,
1260920,
1260924,
1260925,
1277478,
1277481,
1278075,
1278077,
1278080,
1278801,
1278988,
1279620,
1289318,
1295012,
},
["[DNT] Injured Kneeling"] = {
385935,
},
["[DNT] Apply Aura"] = {
385936,
388208,
433980,
439485,
440453,
},
["Viaggio del Portale"] = {
385938,
386435,
392960,
},
["Scorta Anatra Fortunata"] = {
385941,
},
["Projectile Propulsion Pinion Windup (DNT)"] = {
385943,
},
["Spawn Chest Missile [DNT]"] = {
385944,
},
["Martello di Pepe"] = {
385945,
},
["Mrltrgglgl Flmrgle"] = {
385947,
385950,
},
["Portale per l'Ingresso della Cripta Azzurra"] = {
385961,
},
["Cosmetic - SitGround and WAGuard03 Breakable"] = {
385962,
},
["Cosmetic - Kneel and Channel - Green"] = {
385964,
},
["[DND] Telemantic Fishing"] = {
385967,
},
["Infusione: Gelo"] = {
385972,
},
["Infettato dalla Faglia"] = {
385975,
},
["Vortice Tonante"] = {
385978,
385980,
385986,
},
["Maledizione delle Ere"] = {
385979,
386078,
1290985,
},
["Infusione: Terra"] = {
385982,
},
["Infusione: Decadimento"] = {
385984,
},
["Infusione - Titano"] = {
385985,
},
["Emanazione Arcana"] = {
385987,
386177,
390321,
390324,
390486,
390489,
390499,
390501,
390505,
390509,
390525,
390527,
390564,
390566,
395319,
395343,
395348,
395597,
395740,
395741,
405266,
405268,
},
["Transizione Fase"] = {
385989,
441425,
1235601,
},
["[DNT]Strunraan's Tempest"] = {
385991,
387742,
},
["Beneficio della Velocità di Zoccoli Calpestanti"] = {
385992,
},
["Oculare Rivelatore"] = {
385993,
},
["Occhio di Drago Rivelatore"] = {
385994,
385996,
},
["Risonanza Inesorabile"] = {
386000,
386001,
386087,
433772,
},
["Controrisonanza"] = {
386002,
},
["Difesa Inesorabile"] = {
386003,
433770,
},
["Evocazione: Guardia del Khan 2"] = {
386004,
},
["Evocazione: Guardia del Khan 3"] = {
386005,
},
["Trigger Self and Summons + Phase Shift"] = {
386006,
},
["Tavola da Surf di Gorloc"] = {
386010,
386048,
},
["Specializzazione: Scudo"] = {
386011,
},
["Evocazione: Burrasca"] = {
386015,
},
["Dispersione Violenta"] = {
386018,
386019,
386021,
},
["Burrasca Instabile"] = {
386022,
},
["Difese Persistenti"] = {
386027,
},
["Camuffamento da Squalo"] = {
386032,
},
["Cancel Quest Auras [DNT]"] = {
386038,
},
["Pesci"] = {
386043,
},
["Kill Credit: Otter [DNT]"] = {
386044,
},
["Phase Disqualifier"] = {
386047,
},
["Infusione di Massa"] = {
386050,
},
["Combat Phase 2 Aura"] = {
386052,
},
["Dono del Bambino"] = {
386054,
},
["[DNT] Summon Bronze Crystal Chunks - 4b"] = {
386055,
},
["S.A.V.I.O.R. Sass (DNT)"] = {
386062,
},
["[DNT] Maruuk Frightful Roar AI Aura"] = {
386064,
},
["Aura Kill [DNT]"] = {
386065,
},
["Ping Evocazioni per Sparizione"] = {
386069,
},
["Evocazione: Cibo del Drago"] = {
386072,
},
["Carica di Scudo Migliorato"] = {
386073,
},
["Channel: Storm to Targets [DNT]"] = {
386074,
},
["Storm Stunned [DNT]"] = {
386080,
},
["[DNT] Validate on Boat"] = {
386083,
},
["[DNT] Ballistae Kill Credit"] = {
386086,
},
["Pasticcio del Draghetto"] = {
386089,
},
["Energia a Espansione"] = {
386090,
},
["[DNT] Teera Stop Jumping AI Aura"] = {
386091,
},
["Risonatore Inesorabile"] = {
386092,
432995,
433759,
},
["Cucchiaiata per Fuocotroccolo"] = {
386094,
},
["Evocazione: Zannatitanica Feroce Elusivo"] = {
386098,
},
["Summon Expanding Bunny"] = {
386100,
},
["Marchio dell'Arpia"] = {
386102,
386103,
},
["Tomo Perduto di Tyr"] = {
386104,
},
["Maledizioni della Debilitazione"] = {
386105,
},
["Mod Scale +25% [DNT]"] = {
386109,
},
["Passo Demoniaco"] = {
386110,
},
["Patto Vile"] = {
386113,
},
["Evocazione: Salamantera delle Profondità Elusiva"] = {
386114,
},
["Bastone della Preistoria"] = {
386115,
},
["Restrained - Radza (DNT)"] = {
386117,
},
["Primalist Binding Eagle [DNT]"] = {
386123,
},
["Sparring Aura: DragonSpit (from Victim) [DNT]"] = {
386140,
},
["Proto-whelp Torment Rabbit [DNT]"] = {
386142,
},
["Evocazione: Proto-Terrore dei Cieli Elusivo"] = {
386143,
},
["Create Letter [DNT]"] = {
386145,
449299,
},
["Evocazione: Cibo di Massa"] = {
386146,
},
["Energia Divorata"] = {
386148,
},
["Evocazione: Vorquin delle Colline Elusivo"] = {
386151,
},
["Lettura delle Rune"] = {
386161,
386169,
386171,
386189,
386190,
},
["Trasferimento Arcano"] = {
386162,
388704,
},
["Evocazione: Sbocciaspino Rigoglioso Elusivo"] = {
386166,
},
["Sottomissione Spirito"] = {
386170,
},
["Bombe di Mana"] = {
386173,
},
["Addestramento degli Annichilan"] = {
386174,
386176,
},
["Idolo degli Zoccoli Calpestanti"] = {
386175,
},
["Area di Annullamento"] = {
386183,
},
["[DNT]Dapper"] = {
386184,
387454,
424711,
},
["Conoscenza Demoniaca"] = {
386185,
},
["[DNT] Tell Summoner to Shoot Bird"] = {
386186,
},
["Eagle Bound By Primalist [DNT]"] = {
386191,
},
["Apertura Ricettacolo"] = {
386193,
},
["Rapidità di Tiro di Nesingwary"] = {
386197,
},
["Vile e Acciaio"] = {
386200,
},
["Mana Corrotto"] = {
386201,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
},
["Tritatura d'Incenso"] = {
386212,
},
["Roccioso delle Caverne"] = {
386215,
},
["[DNT] Answer Correct"] = {
386218,
},
["Annullamento Potenza"] = {
386220,
387592,
389103,
},
["Tormented [DNT]"] = {
386221,
},
["Mazza Ferrata Fulminante"] = {
386227,
386228,
},
["Estrazione Primordiale: Fuoco"] = {
386230,
},
["Crossing Fate - Quest Launch [DNT]"] = {
386231,
},
["Rombo di Tuono - PROVA"] = {
386235,
},
["2h Combat Ready - Quest Vis (DNT)"] = {
386236,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["It's Just A Coin, What Could it Cost? - Quest Launch [DNT]"] = {
386241,
},
["Evocazione: Custode delle Anime"] = {
386244,
386256,
1264329,
},
["Pulizia del Guscio"] = {
386249,
},
["Roccioso delle Caverne Liberato"] = {
386250,
},
["Addestramento degli Shikaar"] = {
386257,
},
["Faretra di Razzi Assolutamente Sicuri"] = {
386260,
386299,
386305,
},
["Baluardo della Tempesta"] = {
386263,
386287,
},
["Combustione d'Anima"] = {
386265,
},
["Frammenti di Pesce Salato"] = {
386267,
386278,
},
["Missile del Razzo Assolutamente Sicuro"] = {
386271,
386298,
386302,
},
["Ira Titanica"] = {
386272,
397870,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["[DNT] Summon Honey Plum"] = {
386281,
386314,
},
["Kit Auras Removed [DNT]"] = {
386282,
},
["Catalizzazione"] = {
386283,
399241,
},
["Vigore del Campione"] = {
386284,
386286,
},
["Slyvern Kit Jump [DNT]"] = {
386288,
},
["Convocazione Ardente"] = {
386289,
386291,
},
["[DNT] Releasing"] = {
386290,
},
["Detonazione del Razzo Assolutamente Sicuro"] = {
386296,
386297,
386301,
},
["Creazione Mappa del Tesoro: Vastità Azzurra"] = {
386300,
386303,
386307,
},
["Benedizione di Merithra"] = {
386304,
386326,
394704,
1256577,
1256579,
1256581,
1256682,
1256688,
1256689,
},
["Esplosione Barriera"] = {
386310,
},
["Curiosità del Gatto"] = {
386318,
395172,
},
["Refoli Turbinanti"] = {
386319,
},
["[DNT] Cancel Blessing of Merithra"] = {
386321,
},
["Tiro \"Mirato\""] = {
386325,
},
["Baluardo del Campione"] = {
386328,
},
["Illusione di Sabbia"] = {
386334,
},
["Hit Self With Fruit [DNT]"] = {
386343,
},
["Revealed [DNT]"] = {
386345,
},
["Retaggio d'Onice"] = {
386348,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Iridescenza: Rosso"] = {
386353,
},
["Convocazione Sismica"] = {
386354,
386370,
},
["Ninnolo"] = {
386356,
},
["Marea di Sangue"] = {
386357,
},
["Vertex Color Black (100%) [DNT]"] = {
386359,
},
["Polymorphic Encyclopedia Cosmetic"] = {
386362,
393779,
},
["Channel: Read Floating Book (Dragon) Inherits Effects [DNT]"] = {
386369,
},
["Illusione Arcana"] = {
386372,
},
["Quarta Scelta del Potere Arcano Selvaggio"] = {
386373,
},
["Elettrocuzione!"] = {
386374,
},
["Convocazione Tempestosa"] = {
386375,
386376,
},
["Generazione Dragone Spaziotemporale"] = {
386379,
},
["Cavalcare l'Onda"] = {
386382,
},
["Portale: Ovunque!"] = {
386384,
448127,
1247405,
},
["Portale: Sponde del Risveglio"] = {
386385,
393331,
393335,
},
["Portale: Pianure di Ohn'ahra"] = {
386386,
},
["Portale: Thaldraszus"] = {
386388,
},
["Portale: Regione Attiva"] = {
386390,
},
["Morte Illusione di Sabbia"] = {
386391,
},
["Fishing (Mysterious Fisher Pole + Default  Bobber) [DNT]"] = {
386392,
},
["Occhi dell'Inquisitore"] = {
386393,
386396,
},
["Veterano Temprato dalla Battaglia"] = {
386394,
386397,
456447,
457965,
457966,
},
["Distruzione Oggetto: Ricettacolo Arcano Energizzato"] = {
386395,
},
["Iridescenza: Blu"] = {
386399,
399370,
},
["Dragonwhelp Carry Dragonfruit [DNT]"] = {
386406,
},
["Dragonwhelp Wear Hat: Explorer's League [DNT]"] = {
386407,
},
["Pepefuso"] = {
386412,
},
["Pesce Piccante"] = {
386413,
386420,
},
["Alghe Assortite"] = {
386414,
386421,
},
["Pezzo di Grasso"] = {
386415,
386422,
},
["Tè Famoso di Nappa"] = {
386416,
386423,
},
["Latte di Orca Bollente"] = {
386417,
386424,
},
["Acciughe"] = {
386418,
386425,
},
["Osso di Leviatano Piccino"] = {
386419,
386426,
},
["[DNT] Teera Energize"] = {
386428,
},
["[DNT] Maruuk Energize"] = {
386429,
},
["Stagione della Riproduzione"] = {
386430,
},
["[DNT] Centaur Spirits Max Energy Aura"] = {
386431,
},
["Selezione Abilità di Granyth"] = {
386432,
},
["Aura di Soffiavento"] = {
386433,
},
["Individuazione Balista"] = {
386434,
},
["Convocazione Glaciale"] = {
386440,
386661,
},
["Banchetto della Comunità"] = {
386441,
},
["Magma Rotolante"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
},
["Proto-Dragone della Progenie del Gelo"] = {
386452,
},
["Teletrasporto: Generatore di Dragoni Spaziotemporali"] = {
386453,
},
["Trasporto Prugne al Miele"] = {
386458,
},
["[DNT] Spawn Honey Plum Randomly Nearby"] = {
386472,
},
["Impeto Primordiale"] = {
386474,
387622,
395378,
396484,
397085,
397086,
397087,
408686,
1272154,
},
["Dito Premuto!"] = {
386481,
},
["KC: Destroy Totem Placed [DNT]"] = {
386484,
},
["Portali Antichi"] = {
386485,
},
["Kill Credit: Repair the Statue"] = {
386487,
},
["Somministrazione Medicamento"] = {
386489,
},
["Scintille Arcane"] = {
386492,
},
["Tesoro Arcano"] = {
386494,
},
["Mira con la Balista"] = {
386496,
},
["Mazzo del Destino"] = {
386497,
},
["Kinook il Grosso"] = {
386505,
},
["10.0 - FX Test -  Breath MaxA"] = {
386506,
},
["Pezzo Meccanico del Direttanatra d'Orchestra"] = {
386508,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["Arcano Critico"] = {
386513,
},
["Consunzione Arcana"] = {
386515,
386516,
},
["[DNT] Interrupt Immunity"] = {
386517,
},
["Basta!"] = {
386518,
386520,
},
["[DNT] Ch 4 - Combat Phase Aura Negate"] = {
386519,
},
["Orchestrina del Direttanatra d'Orchestra"] = {
386522,
},
["[DNT] EAB Add"] = {
386524,
},
["Annullamento Urto"] = {
386526,
386536,
},
["Frattalizzatore della Materia Predestinata"] = {
386528,
},
["[DNT] Change Companion Color"] = {
386529,
},
["Lancia dell'Ammazzadraghi"] = {
386530,
386538,
},
["[DNT] EAB Area Trigger"] = {
386531,
},
["Risveglio dell'Esilio"] = {
386546,
386549,
},
["[DNT] Frost Shield"] = {
386550,
},
["[DNT] Summon Teera Vehicle"] = {
386552,
},
["Aura di Roccia"] = {
386554,
},
["Portale Fulminante"] = {
386555,
},
["Ascensione della Tempesta"] = {
386558,
},
["In Sella a Taivan"] = {
386560,
},
["Bastone dell'Esploratore Logoro - Celerità"] = {
386570,
},
["Bastone dell'Esploratore Logoro Attivazione"] = {
386572,
},
["Applicazione Pulsante Arpione"] = {
386573,
},
["Scelta dell'Essenza Arcana"] = {
386574,
},
["Lubbins"] = {
386575,
},
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
},
["Allenato"] = {
386578,
389616,
},
["Rimozione Pulsante Arpione"] = {
386580,
},
["[DNT] Get out of the Pot"] = {
386590,
386591,
386938,
},
["[DNT] Teera Exit Vehicle Spell"] = {
386592,
},
["Amuleto di Piume Cineree"] = {
386599,
386605,
},
["Richiamo Frammento di Ghiaccio"] = {
386602,
},
["Bzzzzt"] = {
386607,
},
["Primalist Binding Ohn'ahra [DNT]"] = {
386616,
},
["Patto Disperato"] = {
386619,
},
["Piuma Cinerea"] = {
386622,
450813,
},
["Brina del Risveglio"] = {
386623,
386624,
},
["Nevischio Freddo"] = {
386625,
},
["Cosmetic: Slow Fly (20%) [DNT]"] = {
386626,
},
["Challenge Defender [DNT]"] = {
386629,
},
["Evocazione: Totem della Purificazione"] = {
386636,
},
["Keep Totem Handy [DND]"] = {
386637,
412503,
},
["Pergamena Magica Illusoria - Torrente d'Acqua"] = {
386638,
},
["Cadavere Purificato"] = {
386639,
},
["Turning the Wheel - Quest Launch [DNT]"] = {
386641,
},
["Fate's Finale - Quest Launch [DNT]"] = {
386642,
},
["Discard Totem [DND]"] = {
386643,
},
["Esilio Superiore"] = {
386651,
},
["Fessura Eruttante"] = {
386660,
394154,
439021,
},
["Raccolta Aura del Veicolo"] = {
386663,
},
["Icore dei Diavoli"] = {
386664,
},
["Modifica: Amplificatore di Polarità"] = {
386667,
},
["[DNT]Centaur Spirits Fight Area Visual"] = {
386668,
},
["Impeto Atmosferico"] = {
386669,
386673,
386706,
},
["Granata Oleosa Maneggevole"] = {
386670,
387903,
392614,
392615,
},
["Mantenimento Polarità"] = {
386674,
},
["Cronodardo"] = {
386675,
},
["Fishing (Abu'Gar Pole + Boat Bobber) [DNT]"] = {
386676,
},
["Caricato Positivamente"] = {
386677,
406900,
440362,
440370,
},
["Caricato Negativamente"] = {
386679,
406901,
440390,
440391,
},
["Attivazione Magnete"] = {
386681,
},
["[DNT]Lord Basilton Summon Zone Aura Version"] = {
386683,
},
["[DNT]Lord Basilton Guardian Zone Aura Version"] = {
386684,
},
["Donazione Frequente"] = {
386686,
},
["Unità degli Shikaar"] = {
386687,
},
["Patto dell'Ingordigia"] = {
386689,
},
["[DNT] Trade Duck for Orchestrion"] = {
386695,
},
["Ghiaccio Dirompente"] = {
386700,
1291706,
},
["[DNT] 10FX Ice Beam"] = {
386703,
},
["Convocazione Primordiale"] = {
386707,
386755,
386766,
386774,
386824,
396480,
396491,
396498,
396505,
},
["Fire Wall [DNT]"] = {
386710,
},
["Testa di Pesce"] = {
386717,
386764,
},
["Rafforzato"] = {
386725,
},
["[DNT] 10FX Ice Beam -> STATE_OMNI"] = {
386727,
},
["Nutrimento per Filetto"] = {
386728,
},
["Spuntini per Filetto"] = {
386729,
},
["Potere Sfrenato"] = {
386735,
},
["Wounded Centaur [DNT]"] = {
386736,
},
["Iperimpatto"] = {
386737,
386808,
},
["Aura Piccola Lontra"] = {
386740,
},
["[DNT] Summon Rift - 5a - Arakkoa"] = {
386742,
},
["Polpa di Pesce"] = {
386750,
386767,
},
["[DNT] Summon Rift - 1c - Quillboar"] = {
386751,
},
["[DNT] Summon Rift - 5b - Arakkoa + Timeling"] = {
386753,
},
["Corpo del Pesce"] = {
386758,
386769,
},
["Freddo Congelante"] = {
386763,
386770,
394255,
431772,
},
["Mascotte Bruto Pellescheggia"] = {
386772,
},
["[DNT] Spawn Kazoo Orchestrion"] = {
386779,
},
["Trasporto Lontra Disidratata"] = {
386780,
},
["Cristallo Detonante"] = {
386783,
},
["Rilascio Cucciolo di Lontruk Disidratata"] = {
386784,
386788,
},
["Paralizzato dalla Paura"] = {
386785,
},
["Rilascio Cucciolo di Lontruk Idratato"] = {
386789,
},
["A.C.T."] = {
386793,
},
["Trasferimento Primordiale"] = {
386795,
},
["Channel: Carry Explorers League Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
386797,
},
["Codardia Contagiosa"] = {
386798,
386799,
386800,
},
["Forza delle Montagne"] = {
386801,
},
["Apparizione Creatura Nascosta - Evento 001"] = {
386803,
},
["50% Salute"] = {
386804,
},
["Passaggio al Cucciolo"] = {
386805,
},
["Acceleratori Nitrogeni Velocizzati"] = {
386806,
},
["Punte di Acciaio della Penitente"] = {
386818,
388293,
388294,
388400,
},
["Scrutaspiriti Frantumato"] = {
386820,
388297,
388299,
388388,
388403,
388414,
},
["Morsa della Regina Condannata"] = {
386821,
388285,
388390,
388391,
388408,
388415,
},
["Barriere Energizzate"] = {
386827,
386828,
},
["Event [DNT]"] = {
386829,
386830,
},
["[DNT]Assisting"] = {
386832,
},
["Channel: Hammer Molten Ore in Tongs (DWARF MALE) [DNT]"] = {
386834,
},
["Sfida a Speronate"] = {
386846,
},
["Net Placed Controller [DNT]"] = {
386847,
},
["Iscrizione del Devastamondi"] = {
386848,
},
["[DNT] Talking Head Conversation 1"] = {
386851,
},
["[DNT] Talking Head Conversation 2"] = {
386852,
},
["[DNT] Talking Head Conversation 3"] = {
386853,
},
["[DNT] Talking Head Conversation 4"] = {
386854,
},
["[DNT] Talking Head Conversation 5"] = {
386856,
},
["[DNT] Talking Head Conversation 6"] = {
386857,
},
["Apparizione Creatura Nascosta - Evento 002"] = {
386862,
},
["Work on Molten Ore (Dwarf Male) [DNT]"] = {
386863,
386926,
386935,
386939,
419565,
1217587,
},
["Servitori Iracondi"] = {
386864,
},
["Succo Velenoso"] = {
386866,
387348,
393859,
393861,
},
["Vilresilienza"] = {
386869,
},
["Compagno Brutale"] = {
386870,
},
["[DNT] Necromancy Cosmetic Aura"] = {
386871,
386882,
},
["Guadagno di Energia Passivo"] = {
386873,
387593,
},
["Succhiamana"] = {
386886,
386892,
},
["Dragonetto Dorsogelo"] = {
386888,
386893,
},
["Grogglo"] = {
386889,
386894,
},
["Pesceclava"] = {
386890,
386895,
},
["Blennioideo di Lakkamuk"] = {
386891,
386896,
},
["Sblocco Rete Aggiuntiva"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["Svuotamento Scatola"] = {
386906,
},
["Sì, Chef!"] = {
386907,
386908,
},
["Calcio alla Roccia"] = {
386909,
},
["Nube Sfogatempeste"] = {
386912,
},
["Fulmine Furente"] = {
386918,
386919,
386920,
},
["Corruzione Agonizzante"] = {
386922,
},
["Channel: Work on Molten Ore (Dwarf Male) [DNT]"] = {
386924,
},
["[DNT] Play Kazoo Song"] = {
386925,
},
["Rimescolamento Zuppa"] = {
386933,
386934,
},
["Incudine e Bastone"] = {
386937,
},
["[DNT] Bakar Pet"] = {
386944,
},
["Balzo dell'Anatra"] = {
386955,
387030,
},
["Gratitudine del Vento"] = {
386960,
386961,
},
["Crociato Sacro"] = {
386967,
403665,
},
["Annullamento Comando Taivan"] = {
386970,
},
["[DNT] Impact"] = {
386983,
1321838,
},
["Amico del Vento"] = {
386984,
},
["Kip"] = {
386985,
},
["Cosmetic - Holding a Tiny Stick"] = {
386987,
},
["Pressione del Vapore!"] = {
386989,
387008,
387451,
},
["Pressione dell'Acqua!"] = {
386990,
387163,
387507,
},
["Fumo Tossico"] = {
386994,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["Patto della Madre degli Imp"] = {
387001,
387003,
387005,
387032,
387541,
},
["Sputo di Decadimento"] = {
387006,
},
["Cosmetic - Throw Stick [DNT]"] = {
387007,
},
["Impulso di Individuazione Personaggio"] = {
387010,
414911,
417451,
430364,
461768,
1216234,
},
["[DNT] Area Trigger - Flavor Conversation Template"] = {
387015,
},
["Raccolto Oscuro"] = {
387016,
387018,
1257052,
1257056,
1257065,
1270426,
},
["Trascinamento Centauro"] = {
387020,
},
["Guizzo di Vento"] = {
387021,
},
["Raggio Trascinamento Centauro"] = {
387031,
},
["[DNT] Awakened"] = {
387033,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Flight Master"] = {
387034,
},
["Giro Ustionante"] = {
387037,
},
["Furia dei Nokhud"] = {
387039,
389947,
},
["Patto dell'Annichilan"] = {
387042,
1270693,
},
["Lampeggio Fervente"] = {
387044,
},
["Perfidia dell'Annichilan"] = {
387048,
},
["Trasporto Puledro"] = {
387053,
},
["Cena a Base di Granchio"] = {
387054,
},
["Mob Channel[DNT]"] = {
387055,
},
["Rilascio Puledro"] = {
387057,
},
["Patto dell'Eredar"] = {
387061,
387062,
1270695,
},
["Borsa di Venti Furiosi"] = {
387068,
387094,
387117,
388239,
},
["Comando Incoraggiante"] = {
387069,
},
["Abbraccio delle Fiamme"] = {
387072,
},
["Comando Severo"] = {
387074,
},
["Crescendo Tormentato"] = {
387075,
387077,
387079,
},
["Progetto del Gran Stregone"] = {
387084,
},
["Immolazione Migliorata"] = {
387093,
},
["Schiacciamento Eremita Gusciomarcio"] = {
387104,
},
["Aura Eremita Guscioamaro"] = {
387105,
},
["[DNT] Supplies Destroyed"] = {
387107,
1272250,
},
["Evocazione: Pilota"] = {
387114,
},
["Evocazione: Getto"] = {
387115,
},
["Evocazione: Bitsy"] = {
387116,
},
["Inizio Conversazione, 1A e 1B Completato"] = {
387119,
408249,
},
["Inizio Conversazione, 1A e 1B Accettato"] = {
387120,
},
["Barriera Evocata"] = {
387122,
},
["[DNT] Instakill Rider"] = {
387126,
},
["[DNT] Teera Weapon Visual"] = {
387128,
},
["[DNT] Maruuk Weapon Visual"] = {
387129,
},
["Evocazione: Equipaggio della Lancia"] = {
387131,
387132,
387133,
},
["Tonno Pinnabrina Marcio"] = {
387136,
},
["Spostamento Trave Pesante"] = {
387137,
},
["Annullamento Spostamento Macerie Pesanti"] = {
387138,
},
["Raggio Mobile"] = {
387139,
},
["Cronostoffa Intrecciata"] = {
387140,
393818,
393993,
},
["Momento di Tempo"] = {
387141,
},
["Tempo Sguinzagliato"] = {
387142,
},
["Sovraccarico Totemico"] = {
387145,
387146,
387147,
387148,
},
["Devastatore Gelido"] = {
387151,
387152,
},
["Ritualista Supremo"] = {
387165,
},
["Fuoco Demoniaco Furente"] = {
387166,
},
["Dono delle Congreghe"] = {
387168,
387169,
387617,
},
["Retaggio Empireo"] = {
387170,
387178,
387441,
1241358,
},
["Braci Diaboliche"] = {
387173,
},
["Steamy [DNT]"] = {
387175,
},
["Rilascio Drospo Cornuto Esausto"] = {
387182,
},
["Capriola Drospo Cornuto"] = {
387183,
},
["Colpo Riducente"] = {
387186,
},
["Refolo di Bolle"] = {
387188,
},
["[DNT] Bone Piles Visual"] = {
387190,
},
["Assalto Intrappolante"] = {
387192,
},
["Incisione del Vento"] = {
387193,
387194,
},
["Ira del Carnefice"] = {
387196,
1265570,
1265575,
},
["[DNT] Brazier Visual"] = {
387197,
},
["Dono Grandioso"] = {
387198,
},
["Tempesta di Strunraan"] = {
387199,
},
["Scintilla della Ferocia"] = {
387201,
},
["Risveglio Intenso"] = {
387202,
},
["[DNT] Self Heal 100%"] = {
387203,
1224515,
},
["Evocazione: Torcibudella"] = {
387204,
},
["Squartabecco"] = {
387205,
},
["Redazza"] = {
387206,
387562,
389052,
},
["[DNT] Necro Ash Visual"] = {
387213,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Inn - Expedition Trio"] = {
387214,
},
["[DNT] Hidden Damage Reduction"] = {
387215,
},
["Folgore d'Acqua"] = {
387216,
468661,
468723,
468741,
},
["Accelerazione di Bronzo"] = {
387222,
},
["Disfacimento Ferita"] = {
387224,
391542,
394806,
},
["Fermezza Primordiale"] = {
387225,
},
["Ping commento"] = {
387226,
},
["Fluidità del Movimento"] = {
387230,
},
["Coraceronte Gettagrandine"] = {
387231,
},
["Dardo del Sogno"] = {
387232,
397300,
419520,
419521,
425290,
425291,
1251266,
},
["Apprendimento Nodi Trasporto"] = {
387233,
},
["Sprone alla Crescita"] = {
387236,
391837,
},
["Passo Leggiadro"] = {
387240,
},
["Apply Visual Until Canceled"] = {
387242,
},
["Mrgl Grgl"] = {
387243,
},
["Vitalità Sequestrata"] = {
387250,
387260,
},
["Richiamo Tsunami"] = {
387253,
},
["Uscita Aggraziata"] = {
387254,
387256,
},
["Rottura Ghiaccio..."] = {
387258,
},
["Eruzione Avvizzita"] = {
387264,
454588,
},
["Armi Naturali"] = {
387267,
},
["Retaggio di Ibernia"] = {
387270,
},
["Tauren Female - Holding Duck [DNT]"] = {
387272,
},
["Idealismo Malevolo"] = {
387273,
453233,
},
["Throw Infused Egg [DNT]"] = {
387274,
},
["Caos Incarnato"] = {
387275,
},
["Urto Fuso"] = {
387277,
},
["Applicazione Pulsante Mulinello"] = {
387292,
1263606,
},
["Anima Infestata"] = {
387301,
387310,
},
["Veicolo Lancio Roccia"] = {
387305,
387736,
1237850,
},
["Lancio Nucleo Elementale"] = {
387309,
},
["Recuperatore di Stoffe Draconiche delle Isole dei Draghi"] = {
387313,
},
["Fuoco Cremisi"] = {
387315,
},
["Calore di Rubino"] = {
387316,
391896,
},
["Zona del Focus"] = {
387336,
},
["Scudo Tettonico"] = {
387337,
389779,
390979,
},
["Aculeo Tettonico"] = {
387343,
398012,
},
["Imp Vincolasangue"] = {
387349,
},
["Fiamma Cremisi"] = {
387352,
394275,
},
["Turn-In Ping Summons [DNT]"] = {
387358,
},
["Carne per la Zuppa"] = {
387361,
387367,
387370,
},
["Globulo Infuso"] = {
387362,
387363,
387466,
387469,
387472,
387474,
},
["[DNT] Meat Explosion"] = {
387364,
387365,
404312,
},
["Frecciacupa"] = {
387368,
387369,
},
["[DNT] Gravelord Safety Area Visual"] = {
387372,
},
["[DNT] Maruuk RP Visual"] = {
387374,
},
["Punta dell'Arpione di Serevite"] = {
387375,
},
["[DNT] Teera RP Visual"] = {
387376,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["Acquietamento"] = {
387379,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Pietra Fusa"] = {
387388,
389423,
},
["[DNT] Gracus' Children"] = {
387389,
},
["Autolevel up to 68 (DNT)"] = {
387404,
},
["Lancio Inverso Veicolo Cavalcabile Draghetto Affamato"] = {
387405,
},
["Terra in Eruzione"] = {
387410,
395056,
395057,
428092,
428094,
428100,
},
["[DNT] Sewing Hat"] = {
387415,
},
["Buff Clearer [DNT]"] = {
387421,
},
["Risveglio Spiriti"] = {
387428,
387438,
},
["Ruggito Dissacrante"] = {
387429,
387440,
},
["Forza delle Isole"] = {
387433,
},
["Cascata d'Acqua"] = {
387442,
},
["[DNT] Ping Soldiers to Final Locations"] = {
387443,
},
["[DND] Balloon Control"] = {
387444,
},
["Capobanda Imp"] = {
387445,
387458,
1250768,
1250772,
},
["[DNT]Falling Water - Targeting"] = {
387446,
},
["S.I.E.D.I.T.I."] = {
387447,
},
["Richiamo della Storia"] = {
387448,
387449,
387453,
387498,
},
["[DNT] Summon Falling Water"] = {
387450,
387470,
},
["Esca della Tempesta Versatile"] = {
387459,
387460,
387461,
},
["Denti Affilati Grandi"] = {
387473,
},
["Portali Lacerati"] = {
387485,
},
["Segugi di Guerra"] = {
387488,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["Armamenti degli Antoran"] = {
387494,
387496,
1250921,
1251000,
},
["Protocollo di Difesa"] = {
387497,
1279669,
1283770,
},
["Trascinamento Interiora"] = {
387500,
416159,
},
["Trascinamento Raggio Interiora"] = {
387503,
416160,
},
["Finimondo"] = {
387506,
394087,
},
["Pesce per la Zuppa"] = {
387511,
387514,
387515,
387516,
387517,
387518,
},
["Pioggia di Carne"] = {
387513,
},
["[DNT] Otter on Head"] = {
387519,
},
["Passo Impetuoso"] = {
387520,
},
["Ritorno al Libro"] = {
387523,
392557,
},
["Arbitrio di Ner'zhul"] = {
387526,
421970,
},
["Spell [DNT]"] = {
387527,
388493,
399723,
399724,
399725,
399726,
401511,
463930,
1223232,
1223245,
1225379,
1225663,
1226510,
1226513,
1226514,
1226522,
1226523,
1226524,
1226526,
1226540,
1226629,
1226631,
},
["Bathoras makes potion [DNT]"] = {
387531,
},
["Bathoras holding potion [DNT]"] = {
387532,
},
["Kolgar holding gem [DNT]"] = {
387533,
391418,
},
["Animazione Terra"] = {
387534,
},
["Accettazione Missione"] = {
387535,
},
["[DNT]Summon Meat"] = {
387536,
416188,
420228,
},
["Comando Infernale"] = {
387549,
387552,
},
["Risveglio Violento"] = {
387550,
387553,
387558,
397213,
},
["Territoriale"] = {
387554,
473066,
473096,
473110,
},
["Waterbolt: Target Selector [DNT]"] = {
387555,
},
["Globuli Infusi"] = {
387559,
388610,
388619,
},
["Vapori Mistici"] = {
387564,
},
["Calamità Graduale"] = {
387569,
387570,
},
["Diluvio Concentrato"] = {
387571,
},
["Incisore Qalashi"] = {
387572,
},
["Utilizzo Girocottero dei Goblin"] = {
387575,
387577,
},
["Ambizione di Gul'dan"] = {
387578,
387590,
},
["Give Earned Week 1 Credit"] = {
387586,
},
["Dummy ping - pings shrine invis bunny to start precast vfx [DNT]"] = {
387591,
},
["Manico dell'Arpione di Troncoferreo Rinforzato"] = {
387594,
},
["Eruzione Necrotica"] = {
387608,
387609,
387610,
387611,
387612,
395032,
474084,
474085,
474087,
474152,
1216242,
1225377,
},
["Canto dei Morti"] = {
387614,
396376,
},
["Guanti del Morto"] = {
387615,
387616,
},
["Vento Marcescente"] = {
387629,
436841,
},
["Consumo d'Anima: Risucchio di Vita"] = {
387630,
394810,
},
["Incoraggiamento d'Estasi"] = {
387631,
},
["Consumo d'anima: Circolo Demoniaco"] = {
387633,
},
["Consumo d'Anima: Pietra della Salute"] = {
387636,
},
["Verdetto Sigillato"] = {
387640,
387643,
},
["Consumo d'Anima: Trasfusione Vitale"] = {
387641,
419000,
419050,
},
["[DNT] Tuskarr Rescue Event - 001"] = {
387649,
},
["[DNT] Tuskarr Rescue Event - 002"] = {
387650,
},
["[DNT] Tuskarr Rescue Event - 003"] = {
387651,
},
["Smania del Sovraccarico Magico"] = {
387653,
},
["Balzo Frantumaterra"] = {
387659,
387675,
387681,
387720,
387737,
393807,
},
["Mantello dalle Mille Facce"] = {
387661,
395130,
},
["[DND] Air Elemental Channel Audio"] = {
387662,
},
["[DNT] Tuskarr Rescue Event - 004"] = {
387663,
},
["Kitten Time Bubble [DNT]"] = {
387666,
},
["Terra Instabile"] = {
387668,
387684,
394842,
394844,
394846,
394847,
426920,
},
["Fregio del Cacciatore della Tempesta"] = {
387671,
},
["Salto della Tempesta"] = {
387672,
395784,
407378,
},
["[DNT] Cancel Caravan 1"] = {
387676,
393080,
},
["Flrgl Sprgl"] = {
387677,
},
["Caccia del Cavalcadraghi"] = {
387678,
388339,
},
["Studio delle Note della Granata Oleosa Maneggevole"] = {
387679,
},
["Misdirection [DNT]"] = {
387682,
},
["Fanatico della Corsa di Bronzo"] = {
387685,
},
["Incantesimo dell'Oscurità di Steria"] = {
387686,
},
["[DNT] Blubberwall's Fury"] = {
387687,
},
["[DNT] Blubberwall's Charge"] = {
387688,
},
["Studio delle Note della Carica di Disintegrazione Primordiale Maneggevole"] = {
387689,
},
["Confluenza Elementale Instabile"] = {
387690,
387767,
387790,
387863,
387865,
387866,
387874,
387876,
387877,
388037,
388242,
},
["Studio delle Note del Distorsore Gravitazionale Maneggevole"] = {
387692,
},
["Dardo Elettromagnetico 2000"] = {
387694,
388054,
},
["Bandiera"] = {
387695,
},
["Kneel [DNT]"] = {
387700,
},
["Say To Player [DNT]"] = {
387701,
387702,
390476,
},
["Centaur Use Sitting [DNT]"] = {
387704,
},
["[DNT] Cancel Caravan 2"] = {
387705,
393081,
},
["[DNT] Cancel Caravan 3"] = {
387706,
393082,
},
["Tazza dei Draghi"] = {
387707,
},
["Ira di Tyr"] = {
387708,
387711,
387714,
387717,
387858,
387900,
400459,
1248710,
1248718,
1248721,
1272484,
1276831,
},
["[DNT] Treemouth defeated"] = {
387709,
},
["Trasporto Incisore"] = {
387710,
},
["[DNT] Gutshot defeated"] = {
387712,
},
["[DNT] Three bosses defeated"] = {
387713,
},
["Farà Male"] = {
387718,
},
["Muco Scivoloso"] = {
387729,
},
["Ping Duckling Summons Universal (This One Works) [DNT]"] = {
387733,
},
["Reverse Cast Ride Seat 1 - Rescue Centaur 1"] = {
387735,
},
["Eagle VFX [DNT]"] = {
387741,
},
["Richiamo Taivan"] = {
387744,
},
["Ping sheep and summon dog - player uses whistle [DNT]"] = {
387745,
},
["Lava Emerge [DNT]"] = {
387747,
},
["[DNT] Cause a Hearth Cast"] = {
387751,
},
["Kill Credit: Historical Event"] = {
387753,
},
["Furia del Cicciomuro"] = {
387754,
387756,
},
["[DNT] Player Catch Fire - Area Trigger"] = {
387757,
},
["Panacea"] = {
387761,
387763,
},
["Combat Phase 1 Aura"] = {
387771,
},
["[DNT] I Am Beam"] = {
387772,
},
["Attivazione Localizzatore di Manufatti"] = {
387773,
},
["[DND] Jump Credit"] = {
387774,
},
["[DNT] Talk to Freshscale: Random Response"] = {
387776,
},
["Luce di Comando"] = {
387781,
},
["Barricata della Tempesta"] = {
387783,
},
["Whirlpool Visual Spell [DNT]"] = {
387785,
},
["Magia Rigenerativa"] = {
387787,
},
["Pagine Erranti"] = {
387789,
387799,
},
["Barlume Divino"] = {
387805,
},
["Spruzzo!"] = {
387806,
387809,
456788,
456789,
456792,
456793,
472688,
1215906,
1215908,
1298522,
1298523,
1304370,
},
["Manipolazione Temporale"] = {
387807,
},
["Macigni Massicci"] = {
387811,
387813,
387822,
387850,
387856,
},
["Timing Aura [DNT]"] = {
387816,
387817,
387818,
387819,
387820,
},
["Arma Infusa d'Anima"] = {
387824,
},
["Taglio Scindente"] = {
387826,
},
["Talismano d'Osso di Pesce Volante"] = {
387827,
},
["Rete da Pesca di Iskaara"] = {
387828,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Controllore Energia dei Maruuk"] = {
387830,
},
["Arpione di Iskaara"] = {
387831,
},
["Ascia di Ghiaccio di Iskaara"] = {
387832,
},
["Braccialetto di Basalto Lucidato"] = {
387833,
},
["Barrier Cosmetic"] = {
387834,
},
["Barrier Cosmetic Small"] = {
387835,
},
["Manico dell'Arpione di Troncoferreo"] = {
387836,
},
["[DNT] Cancel Centaur Spirits Max Energy Aura"] = {
387837,
},
["Targeting Test [DNT]"] = {
387840,
},
["[DNT] Azmerloth Teleport - Out of Bounds"] = {
387841,
},
["Bomba Astrale"] = {
387843,
},
["Nova Astrale"] = {
387848,
},
["Tempesta Coalescente"] = {
387849,
387857,
},
["Channel: Commune with Elements [DNT]"] = {
387853,
},
["Barriera del Destino"] = {
387854,
387855,
},
["Trascinamento Cucciolo"] = {
387860,
},
["Assalti Caricati"] = {
387861,
},
["Impulso di Disturbo"] = {
387862,
},
["Cosmetic - Beaver Kit Holding a Log [DNT]"] = {
387872,
},
["Respinta del Vilrazziatore"] = {
387883,
},
["Evocazione: Guaritrice Selbekh"] = {
387884,
},
["[DNT] Dismount Gerithus"] = {
387887,
},
["Calcio del Razziatore"] = {
387888,
},
["Tattiche del Capocaccia"] = {
387889,
387890,
},
["Figli di Gracus"] = {
387892,
},
["Ingot Leaves - Condition Check [DNT]"] = {
387901,
},
["Consume Primal Deconstruction Charge Q2 On Fail (DNT)"] = {
387908,
},
["Turbine Astrale"] = {
387910,
387932,
1270331,
1270340,
1270346,
1270349,
1279630,
},
["[DNT]Warding Console Activation"] = {
387925,
},
["[DNT] Nokhud Force Reaction"] = {
387926,
},
["Illuminazione Persistente"] = {
387927,
},
["Artifact Fragments (DNT)"] = {
387929,
},
["Granuli del Fato"] = {
387936,
},
["[DNT] Check for Quest"] = {
387938,
},
["Annullamento Incantesimi"] = {
387939,
389006,
},
["Incantesimi di Annullamento Lancio Ritardato"] = {
387940,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
