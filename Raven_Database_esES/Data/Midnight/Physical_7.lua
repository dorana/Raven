local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["¡Furia de carretera!"] = {
1217985,
},
["[DNT] Conditional CTR Aura"] = {
1217986,
},
["¡Suertudo del sorteo!"] = {
1217990,
1218114,
1218115,
1218163,
1218553,
1218601,
1219012,
1226058,
},
["Lanzar cargamento"] = {
1217991,
},
["12.1 Drew Test"] = {
1217997,
},
["Goblin - Wearing Chef Hat [DNT]"] = {
1218000,
},
["Detector de herejes"] = {
1218005,
},
["[DNT] Void Cosmetic"] = {
1218006,
},
["Evento repetible - Dúos despiadados - Foco, grande"] = {
1218011,
},
["[DNT] Summon Passenger - Maintain"] = {
1218015,
},
["Food Fight - Hamburger [DNT]"] = {
1218016,
},
["Food Fight - Fish [DNT]"] = {
1218020,
},
["Food Fight - Hotdog [DNT]"] = {
1218022,
},
["Food Fight - Mutton Leg [DNT]"] = {
1218023,
},
["Food Fight - Crab [DNT]"] = {
1218025,
},
["Food Fight - Mallet [DNT]"] = {
1218026,
},
["Food Fight - Orange Can [DNT]"] = {
1218027,
},
["Food Fight - Pink Can [DNT]"] = {
1218028,
},
["Ping Golem - Cancel Crates [DNT]"] = {
1218032,
},
["Paga x aire"] = {
1218034,
1218037,
1230773,
1230775,
},
["Throw 11XP_Special_JunkYard_Bomb01 [DNT]"] = {
1218035,
},
["Granadas tejidas"] = {
1218039,
},
["KC: Flight Target [DNT]"] = {
1218040,
},
["Fuerza del equipo de matones"] = {
1218049,
},
["Gold [DNT]"] = {
1218058,
1218059,
},
["Estallido de larva malsana"] = {
1218063,
},
["Bala"] = {
1218076,
1218077,
},
["Módulo de refracción"] = {
1218084,
},
["Tempestad desatada"] = {
1218088,
},
["KC: Supplies Destroyed [DNT]"] = {
1218095,
},
["Desagrado del público"] = {
1218102,
1219484,
},
["(DNT) Knockback Self - Short"] = {
1218107,
},
["(DNT) Knockback Self - Medium"] = {
1218108,
},
["(DNT) Knockback Self - Long"] = {
1218109,
1245348,
},
["Escarcha primigenia"] = {
1218116,
},
["KC: Portal Controller [DNT]"] = {
1218126,
},
["Sierras de chatarra"] = {
1218127,
1218140,
},
["Velas encendidas"] = {
1218130,
1218132,
1218135,
},
["Pólvora explosiva"] = {
1218150,
1218151,
},
["Restos ardientes"] = {
1219470,
},
["Recogida de \"basuras\""] = {
1218173,
},
["Hora de cobrar"] = {
1218175,
},
["[DNT] Cannister Cosmetics"] = {
1218188,
},
["Incrementando datos de la cuenta"] = {
1218192,
},
["Incrementando datos del personaje"] = {
1218193,
},
["[DNT] Debug - Intermission Sequence"] = {
1218196,
1236808,
},
["[DNT] Cannister Channel"] = {
1218197,
},
["[DNT] Meet Kendo"] = {
1218200,
},
["[DNT] Meet Atom"] = {
1218201,
1218244,
},
["Mordisco metálico"] = {
1218202,
},
["Invocar terror del Vacío vinculado"] = {
1218206,
},
["[DNT] Summon Random Void Pet"] = {
1218207,
},
["Invocar acechador del Vacío vinculado"] = {
1218208,
},
["Aumento 1"] = {
1218213,
},
["Aumento 2"] = {
1218214,
},
["Aumento 3"] = {
1218215,
},
["Canal de botes"] = {
1218222,
},
["Desenfreno magnético"] = {
1218224,
1218227,
1218231,
},
["AICast [DNT]"] = {
1218228,
},
["Fractura del Nexo"] = {
1218230,
1226607,
1226608,
},
["Punt [DNT]"] = {
1218237,
},
["Cage Opened Ping [DNT]"] = {
1218245,
},
["Floating Skeleton [DNT]"] = {
1218247,
},
["Vataje descontrolado"] = {
1218250,
},
["Estornudo desagradable"] = {
1218252,
1218261,
1218263,
1218265,
},
["Puñetazo gigante"] = {
1218258,
},
["Immune Toy [DNT]"] = {
1218262,
},
["Minipuñetazo"] = {
1218273,
},
["Cancel All [DNT]"] = {
1218274,
},
["[DNT] Debug - Intermission Berserk Sequence"] = {
1218284,
},
["[DNT] End Combat Section - Ping"] = {
1218286,
},
["[DNT] Kill Count Stacks"] = {
1218287,
},
["[DNT] Intermission Player Cosmetics"] = {
1218288,
},
["[DNT] Place Aura on Demon Creator"] = {
1218289,
},
["Suelo vil"] = {
1218290,
1224000,
1231192,
},
["[DNT] Search Credit"] = {
1218292,
},
["No me siento muy allá"] = {
1218294,
1218298,
},
["Prototipo de anunciante automático"] = {
1218304,
},
["Puntura"] = {
1218302,
},
["[DNT] Incense Cosmetic"] = {
1218312,
},
["Create Bugbrain [DNT]"] = {
1218320,
},
["Gazlowe Places the Bombs"] = {
1218324,
},
["Remove Bombs"] = {
1218328,
},
["[DNT] Conditional Quest Glow"] = {
1218329,
1219524,
},
["Gigacarga"] = {
1218519,
},
["Furia atronadora"] = {
1218335,
1218337,
},
["[DNT] Splatball Explosion"] = {
1218339,
1218340,
},
["Tecnología sangrienta mejorada"] = {
1218344,
},
["RTC [DNT]"] = {
1218346,
},
["Andy Test Checklist Player Choice"] = {
1218359,
},
["Cleanup After Cutscene ERD [DNT]"] = {
1218362,
},
["Parpadeo temporal"] = {
1218368,
},
["[DNT] Time Flicker"] = {
1218369,
},
["Celeridad misteriosa"] = {
1296483,
},
["Eligiendo arma"] = {
1218391,
},
["Bazuca de Fundisombras"] = {
1218392,
1218398,
},
["Vara de descargas de Fundisombras"] = {
1218393,
1218399,
},
["Petardos de Fundisombras"] = {
1218394,
1218400,
},
["Pegatiros de Fundisombras"] = {
1218395,
1218401,
},
["Rajacuellos de Fundisombras"] = {
1218396,
1218402,
},
["Call Xal'atath"] = {
1218404,
1218474,
1218480,
},
["Marcado como presa"] = {
1263168,
},
["Escudo ritual"] = {
1218407,
1259928,
},
["Evento repetible - Dúos despiadados - Puntuación - Puntuación de muertes, bonus (tras la pelea)"] = {
1218408,
},
["[DNT] Xal'atath - Skiff"] = {
1218410,
1218475,
1218481,
},
["Lanzando hoja de sierra"] = {
1218413,
},
["Barcaza de pesca personal"] = {
1218424,
1218425,
},
["Fuegos artificiales espléndidos"] = {
1218421,
},
["Faerin  Name Change [DNT]"] = {
1218430,
},
["Joseph Name Change [DNT]"] = {
1218434,
},
["Escaparate de bolsillo"] = {
1218436,
},
["Masticar chatarra"] = {
1218438,
},
["D.I.S.C.O."] = {
1218440,
1218446,
},
["Rugido fulminante"] = {
1218447,
},
["Salva de montón de basura"] = {
1218461,
1218462,
},
["Animador"] = {
1218467,
},
["Profundidades de la presa"] = {
1218472,
1218473,
},
["Geya'rah Name Change [DNT]"] = {
1218486,
},
["Botes de bombas de dispersión"] = {
1218492,
1220445,
1220446,
},
["Gigabomba desarmada"] = {
1218991,
},
["[Do not use]Arcane Beam"] = {
1218510,
1218512,
1218544,
1218568,
1218588,
1218590,
1223618,
1224278,
1224280,
1224283,
1224284,
1224286,
1224288,
1224290,
1225034,
1225086,
1226393,
1228442,
1237198,
},
["[DNT] Object Interact Spell - Content 016 - Ballista"] = {
1218517,
},
["[DNT] Flute!"] = {
1218520,
},
["Puedes obtener el bonus diario"] = {
1218521,
},
["[DNT] Ineligible for First Kill of the Day Bonus [Tracker]"] = {
1218523,
},
["[DNT] Black Hole Implosion"] = {
1218524,
1218690,
1219320,
},
["Vara de variables pesadas"] = {
1218526,
1218529,
1218607,
1219455,
},
["Recoger pringue"] = {
1218530,
},
["[DNT] Ballista Fire"] = {
1218535,
},
["Estadísticas de puntuación, bonus"] = {
1218536,
},
["Baraja preparada"] = {
1218537,
1219158,
},
["Muro de protección"] = {
1218539,
},
["Cuenco"] = {
1218540,
},
["Invocación de zona"] = {
1218541,
},
["No puedes obtener el bonus misterioso diario"] = {
1218542,
},
["Channel: Shadow Void Hands while Kneeling [DNT]"] = {
1218549,
},
["Zona de expulsión"] = {
1218552,
1218557,
1219466,
1246113,
},
["Cuenco de comida"] = {
1218559,
1218571,
1218572,
1218580,
1218611,
1218628,
1218629,
1218630,
1218634,
1218637,
},
["[DNT] Object Interact Spell - Content 016 - Ballista - Load"] = {
1218560,
},
["Impacto de balista sureki"] = {
1218561,
},
["Necrorraya enlazada"] = {
1218562,
1218578,
},
["Conversation Aura: Talk/Point/Roar [DNT]"] = {
1218564,
},
["Soltar vara de variables pesadas"] = {
1218565,
1218570,
1218573,
1218608,
1218615,
1219344,
1219345,
},
["[DNT] Skitterling Aura - Has Missile"] = {
1218579,
},
["Lasso: Area Trigger Dummy"] = {
1218581,
},
["[Do not use]Shadow Corruption"] = {
1218584,
1227278,
1238444,
},
["Cortador de energía"] = {
1218586,
1218593,
1218669,
1246104,
1247381,
},
["Kareshi Kutter Cosmetic Spell"] = {
1218591,
},
["[DNT] Charge to Ballista"] = {
1218594,
},
["[DNT] Load Ballista"] = {
1218597,
},
["Prototipo de bobina eléctrica"] = {
1218600,
1218704,
1219081,
1221324,
},
["Frío abrazo de la muerte"] = {
1218603,
},
["Alma titubeante"] = {
1218614,
},
["Arma antiaérea de Sombras"] = {
1218621,
1218633,
},
["Escenario"] = {
1218622,
},
["Matriz de desplazamiento"] = {
1227910,
},
["Alma decadente"] = {
1218627,
},
["Eliminar la barrera"] = {
1218640,
},
["[DNT] Xal'atath - Barrier"] = {
1218641,
},
["Chest Picker [DNT]"] = {
1218642,
1218670,
1218671,
1218672,
1218673,
1218674,
1218675,
},
["Adrenalina explosiva"] = {
1218713,
},
["Indumentaria: Cadenas arrambladas de Karazhan"] = {
1218734,
},
["[DNT] Prelaunch Skybox Changer"] = {
1219065,
},
["Positivizado"] = {
1218999,
},
["[DNT] Pick Up Missile"] = {
1219001,
},
["Negativizado"] = {
1219011,
},
["Aplicar aura mostrada"] = {
1219015,
},
["Pasajero del Rompecuellos G-99"] = {
1219017,
},
["[DNT]Boss check stack of aura"] = {
1219023,
},
["[Do not use][DNT]Summon"] = {
1219025,
1219027,
1219028,
1219048,
1219051,
},
["Controlador de movimiento de tamiz Arcano"] = {
1219032,
1219033,
},
["Warlock Affliction 11.1 Class Set 4pc"] = {
1219036,
},
["[Do not use]Soul Energy"] = {
1219049,
},
["Extracción obtenida"] = {
1219050,
},
["[DNT] Prelaunch 02 Rift Event"] = {
1219064,
},
["[DNT] Mouthpiece Visual State"] = {
1219067,
},
["Invocar a Myi Koo"] = {
1219070,
1228043,
},
["Brecha abisal"] = {
1234562,
1234563,
1234811,
1234845,
},
["Invocar cortador"] = {
1219084,
},
["[Do not use]Follow my command"] = {
1219091,
},
["Plantar explosivo"] = {
1219092,
},
["Lanzar contenedor"] = {
1219094,
1219096,
1219097,
1219116,
},
["Helicóptero sanitario de Fundisombras"] = {
1219104,
1220539,
1220592,
1220641,
},
["Maniobra preventiva"] = {
1219122,
},
["Bichejo"] = {
1219126,
},
["Ping Striders (DNT)"] = {
1219154,
},
["Bug"] = {
1219157,
},
["Tajo eviscerador"] = {
1219163,
},
["Invocar residuo del Vacío"] = {
1219167,
},
["<DNT> area trigger summon maintain"] = {
1219177,
},
["Acercarse"] = {
1219180,
1219181,
1262747,
1294585,
1294587,
1294588,
},
["[DNT] Ping Unit"] = {
1219186,
},
["Azote de Myi Koo"] = {
1219197,
},
["¡Mirad qué lindo es!"] = {
1219202,
1219203,
},
["¡Adoptad un bichejo!"] = {
1219213,
1219214,
},
["¡Donad!"] = {
1219215,
},
["¡Donad al Oasis!"] = {
1219216,
},
["Venid al Oasis"] = {
1219218,
},
["¡Venid al Oasis!"] = {
1219219,
},
["Escena de la línea temporal: Ventura tiene una rabieta"] = {
1219220,
},
["Atomización"] = {
1221110,
1226334,
},
["Cargando con un cartel"] = {
1219240,
},
["Bloqueador de Myi Koo"] = {
1219251,
},
["Cañón Arcano de aniquilación"] = {
1219439,
1233999,
1252407,
},
["Destruir amplificador"] = {
1219271,
},
["Amp Destroyed"] = {
1219272,
},
["Breaking Control"] = {
1219273,
},
["[DNT] Vehicle Explodes"] = {
1219276,
1219277,
},
["Blindaje experimental"] = {
1219283,
1225927,
1225928,
},
["Invocar secuaces"] = {
1219284,
},
["DEBUG Attack Speed"] = {
1219285,
},
["CoT Stratholme Skip [DNT]"] = {
1219292,
},
["Último recurso del basureador"] = {
1219301,
1219314,
},
["Cargando con un barril de combustible"] = {
1219297,
},
["Contrato con paga doble"] = {
1219298,
},
["Basuralipsis"] = {
1219299,
},
["Nacido de la llama"] = {
1219307,
},
["Summon Shadowguard Assassin"] = {
1219310,
1219371,
1219372,
},
["Mmm, tacos..."] = {
1219312,
},
["[DNT] Swarm Summon"] = {
1219315,
},
["Evento: invocar a Arthas"] = {
1219316,
},
["[DNT] Swarm Summon - Periodic Aura"] = {
1219317,
},
["Inversión del destino"] = {
1219323,
},
["Quest Push: Ascent of the Lich King [DNT]"] = {
1219324,
},
["Pompous Mage Add Name Override [DNT]"] = {
1219327,
},
["Invocar masa del Vacío"] = {
1219328,
},
["ID de facción: Alianza"] = {
1219330,
},
["Swimming [DNT]"] = {
1219332,
},
["Disfraz de comercial"] = {
1219339,
},
["[DNT] Sylvanas Shoots Bow - Missile"] = {
1219341,
},
["Marcar para asesino"] = {
1219349,
},
["Residuo de maná potente"] = {
1223313,
},
["Cohetes de chatarra"] = {
1219384,
1219385,
},
["Revancha de los peces"] = {
1219391,
1219398,
},
["Desplome de pez"] = {
1219395,
},
["Lanzar hacia arriba"] = {
1219404,
},
["Baba babeante"] = {
1219405,
},
["Vínculo de maestro de bestias"] = {
1219416,
1219417,
},
["Holding Kaja Pack [DNT]"] = {
1219431,
},
["Trasladando"] = {
1219433,
1295815,
1296557,
1296559,
1296560,
1300515,
1300523,
},
["Resaltar pruebas"] = {
1219435,
},
["Incendiarios"] = {
1219438,
1219442,
1219445,
1219447,
1219448,
},
["Matrices manifiestas"] = {
1219449,
},
["¡Fuera de aquí!"] = {
1219452,
1220604,
},
["Holding Potion [DNT]"] = {
1219453,
},
["[DNT] Dismount Jump Charge"] = {
1219456,
},
["Recomendación del chef"] = {
1219458,
},
["KCtP: Arrive at Arathi [DNT]"] = {
1219460,
},
["Cosmetic - Sleep Zzz (Breath)"] = {
1219463,
},
["Evento repetible - Dúos despiadados - Cartel de zepelín"] = {
1219464,
},
["Holding Bomb Up [DNT]"] = {
1219469,
},
["Goblin Hold KajaCola [DNT]"] = {
1219473,
1224479,
1224542,
},
["Garras de falla"] = {
1219535,
},
["[DNT]Disapproval of the Crowd"] = {
1219489,
1219490,
},
["Beber moco"] = {
1219497,
},
["VFX"] = {
1259912,
1264103,
},
["Weapons Visual [DNT]"] = {
1219498,
},
["Cancelar conversación del recorrido"] = {
1219502,
},
["Revolution Waiver [DNT]"] = {
1219525,
},
["Impresionante"] = {
1219527,
},
["[DNT]Chromatic Dragon Sleep Aura"] = {
1219530,
},
["Salva erradicadora"] = {
1219531,
1219605,
1219607,
1229387,
1229761,
1229762,
1249211,
},
["Jabalina vinculadora"] = {
1219536,
1220691,
1234857,
1234860,
1236126,
1236130,
},
["Golpe de distorsión"] = {
1220384,
1220386,
1220427,
1220468,
1227137,
1227142,
1227144,
1227900,
1227918,
1228501,
1242085,
},
["Lanzamiento inverso: Desafío"] = {
1219546,
},
["[DNT] Challenge"] = {
1219547,
},
["Repeatable Event - Dastardly Duos - Spotlight - Bunny"] = {
1219556,
},
["[DNT] Achievement Disqualified"] = {
1219559,
},
["Act 1 - Q05 - Stay Awhile RP Chat Bubble [DNT]"] = {
1219560,
},
["Corporeizar"] = {
1219561,
},
["[DNT] Void Dissolve Out 3 sec"] = {
1219562,
},
["[DNT] Void Power Tracker"] = {
1219564,
},
["[DNT] Void Power - Summon Missile"] = {
1219565,
},
["[DNT] Void Power - On Death, Cast Summon X(Points) Times"] = {
1219582,
},
["[DNT] Void Power - Target Creature Dest"] = {
1219583,
},
["<DNT> Package"] = {
1219589,
},
["Rastro de códice entintado"] = {
1219592,
},
["[DNT] Void Power Credit"] = {
1219593,
},
["[DNT] Void Power Visual"] = {
1219594,
},
["<DNT> Delay"] = {
1219595,
1219621,
1219622,
1219624,
1219695,
1220726,
1226751,
},
["[DNT] Void Power - Summon Void Orb"] = {
1219596,
},
["Revés abisal"] = {
1219598,
1219599,
},
["Ampliado por Ve'nari"] = {
1219606,
1219610,
1219615,
1219625,
},
["Botón de salida de emergencia"] = {
1219608,
},
["Tirón de garfio"] = {
1219612,
1251320,
},
["11.2.9 - Housing Endeavors - Gather Dragon Isles - (JKM)"] = {
1219619,
},
["Compañero del libro de hechizos"] = {
1219629,
1303857,
},
["[DNT] Summon Broodlings"] = {
1219635,
},
["[DNT] Send Event: Q04a+b Accepted"] = {
1219644,
},
["Golpe de revés contra el objetivo"] = {
1219645,
1219649,
},
["[DNT] Cosmetic - Chair Missile"] = {
1219651,
},
["[DNT] Cosmetic - Lightning Strike"] = {
1219654,
},
["Abandon Accept - Flying Segment"] = {
1219659,
},
["[DNT] NI Underway"] = {
1219660,
},
["Teletransporte a campamento"] = {
1219666,
},
["[DNT] AICast - Stabilizing"] = {
1219668,
},
["Fuera de rumbo"] = {
1219672,
},
["Summon Lash'ir [DNT]"] = {
1219677,
},
["Maintain Summon: Lash'ir [DNT]"] = {
1219681,
},
["[DNT] Delayed Zone Aura Updater"] = {
1219683,
},
["Soberbia"] = {
1219685,
1219690,
},
["Leyenda de la piedra angular conseguida"] = {
1219688,
},
["Fail - Visual [DNT]"] = {
1219689,
},
["Fail - Message [DNT]"] = {
1219691,
},
["<DNT> Start Task"] = {
1219694,
},
["[DNT] NI - Desolace"] = {
1219697,
},
["Bajo su poder"] = {
1219699,
},
["Port to Camp (visual on porter)"] = {
1219702,
},
["Iniciar a Arthas"] = {
1219709,
1285801,
},
["Repeatable Event - Dastardly Duos - Port to Camp (prompt)"] = {
1219714,
},
["Ataque sin arma"] = {
1219715,
1248474,
},
["Colisión frontal"] = {
1219717,
},
["Celeridad azur"] = {
1219723,
},
["Buscando..."] = {
1219725,
},
["Custodio Om"] = {
1219730,
1219735,
},
["Act 2 - Q03 - Devouring Seeker - Searching for Enemies 01 [DNT]"] = {
1219734,
},
["Trigger KC after delay [DNT]"] = {
1219738,
},
["[DNT] Cancel Play Scene due to mountup"] = {
1219739,
},
["Caída del Vacío"] = {
1219746,
},
["[DNT] Scattered Rubbish"] = {
1219750,
1219765,
},
["Tim's Test Aoe Spell"] = {
1220373,
},
["Distrayendo"] = {
1220376,
1220377,
},
["[DNT] Warrant Flyer"] = {
1220378,
1220383,
1220387,
1221185,
1222132,
},
["Revés cristalino"] = {
1220379,
1227542,
},
["[DNT] Energy"] = {
1220385,
1228866,
1230196,
1305046,
},
["Revelación caótica"] = {
1220389,
},
["ChoCo'late caliente"] = {
1220391,
},
["Revés fragmentador"] = {
1220395,
1227376,
1239848,
},
["[DNT] Piloting Scouting Creature - Maintain"] = {
1220402,
1231304,
},
["[DNT] Piloting Scouting Creature - Summon"] = {
1220403,
1231306,
},
["[DNT] Override Name: Brave Revolutionary"] = {
1220404,
},
["[DNT] Override Name: Darkfuse Riotsquasher"] = {
1220405,
},
["[DNT] Piloting Scouting Creature - Flight Aura"] = {
1220412,
},
["Turbocargado"] = {
1220413,
1220871,
},
["Cosmetic - Frozen Anim Book Read, top only"] = {
1220414,
},
["Turboactivación"] = {
1220415,
},
["[DNT] Return to Locus Point"] = {
1220417,
},
["Ethereal Anim Replacement [DNT]"] = {
1220440,
},
["Repeatable Event - Dastardly Duos - Gravestone"] = {
1220444,
},
["[DNT] Bag Counter - Purple"] = {
1220450,
},
["[DNT] Bag Counter - Green"] = {
1220455,
},
["[DNT] Bag Counter - Blue"] = {
1220458,
},
["Meteoro de Vacío"] = {
1220484,
},
["Asalto sobrecargado"] = {
1220482,
},
["Protocolo: purga"] = {
1220487,
1220489,
1220512,
1220553,
1220554,
1220555,
1220589,
1220610,
1220618,
1220981,
1220982,
1224074,
1224205,
1224282,
1224296,
1228077,
},
["Desvalijador del Cártel Xy"] = {
1220493,
},
["Edificio en erupción"] = {
1220494,
1220500,
},
["Cancelar burbujas de Forjaz"] = {
1220495,
},
["Cancelar burbujas de Orgrimmar"] = {
1220504,
},
["Brutalidad aullante"] = {
1220506,
},
["¡Golpazo abisal!"] = {
1220508,
1220644,
},
["Spellbook Death Replacement (DNT)"] = {
1220509,
},
["[DNT] Quest - Delay Aura"] = {
1220522,
},
["Escena de la línea temporal: Más sangre negra"] = {
1220527,
},
["[DNT] Z2 Quest Accept"] = {
1220528,
},
["[DNT] Timer - Pause Aura"] = {
1220530,
},
["Demasiados"] = {
1220531,
1220590,
},
["Bomba de racimo inestable"] = {
1220541,
1220544,
1220549,
1228266,
},
["[DNT] RDDelve: Teleport"] = {
1220547,
},
["[DNT] RDDelve: Fade to Black"] = {
1220548,
},
["[DNT] Apply Stacking Buff - Monsters Only"] = {
1220569,
},
["Atiborrado con discordia"] = {
1220570,
1220572,
},
["[DNT] Apply Void Power Tracking Buff - Players Only"] = {
1220571,
},
["[DNT] Void Power Applicator"] = {
1220573,
1266007,
},
["Desafiar a Torentia"] = {
1220583,
},
["Hacia Las Estepas Ardientes"] = {
1220587,
},
["[DNT] Debug - Empty Amp Power"] = {
1220593,
},
["Cancel Activation Auras [DNT]"] = {
1220597,
},
["Act 2 - Q07 - Portation Tag Area Trigger [DNT]"] = {
1220607,
},
["Consumir sigilo"] = {
1220609,
1220766,
},
["Poder bronce"] = {
1220615,
},
["Recogió poción"] = {
1220616,
},
["[DNT] Torentia Key Cosmetic"] = {
1220619,
},
["Botella de invisibilidad"] = {
1234058,
},
["Consumir sigilo de Torentia"] = {
1220622,
},
["11.1 Raid - Undermine - Boss - Arena - Mechasaur - Sound Crusher"] = {
1220628,
},
["Kill Credit Timer 03 [DNT]"] = {
1220631,
},
["M.A.G.N.O. Spawn [DNT]"] = {
1220633,
},
["Channel: Cosmic Void Beam to Target Control Metal [DNT]"] = {
1220634,
},
["Escaneo de identidad"] = {
1220636,
1220709,
1223908,
},
["Clon de identidad"] = {
1220639,
},
["Desgarrado por el Vacío"] = {
1220640,
},
["Piedras angulares resistentes"] = {
1220643,
},
["Marcado para reciclaje"] = {
1220648,
},
["Arenas del tiempo horripilantes"] = {
1220660,
1220661,
1220690,
1232931,
},
["Lealtad corrupta"] = {
1220663,
},
["Embate sobrecargado"] = {
1220664,
1220665,
},
["[DNT] Cosmetic Weapon Enchant"] = {
1220676,
},
["Recogió comida solicitada"] = {
1220681,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 01"] = {
1220682,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 02"] = {
1220688,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 03"] = {
1220689,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 01"] = {
1220692,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 02"] = {
1220695,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 03"] = {
1220696,
},
["[DNT] Eject Tarbonara"] = {
1220698,
},
["[DNT] Eject Landro"] = {
1220699,
},
["[DNT] Eject End Ping"] = {
1220705,
},
["[DNT] Cosmetic Broker Nervous"] = {
1220710,
},
["[DNT] Undermine: Play IGC"] = {
1220713,
},
["[DNT] Teleport High Roller Suite"] = {
1220718,
},
["Act 2 - Q08 - Cancel Quest Auras by Label [DNT]"] = {
1220728,
},
["Scene Delay [DNT]"] = {
1220730,
1229054,
},
["[DNT] Devouring Host - Control Metalled"] = {
1220734,
1233171,
1233202,
1252514,
1278076,
1279587,
},
["[DNT] Singed"] = {
1220737,
},
["Barrera abrumadora"] = {
1220739,
},
["El Reciclador"] = {
1220752,
1221313,
},
["Oso equipado"] = {
1220753,
},
["Torq para llevar"] = {
1220760,
},
["[DNT] Cool Move"] = {
1220762,
1232022,
},
["Flarendo para llevar"] = {
1220767,
},
["RP Chat Bubble on Gazlowe MBB"] = {
1220771,
},
["Invocar señor vil"] = {
1220773,
},
["[DNT] Terminas Scry"] = {
1220774,
},
["Resisting Vesheen's Power - Send Event for Assist Arator Boss Whisper [DNT]"] = {
1220775,
},
["[DNT] Terminas Trap - Jump"] = {
1220778,
},
["[DNT] Woozy"] = {
1220782,
},
["[DNT] Terminas Trap - Teleport + Credit"] = {
1220783,
},
["<DNT> Valid for Rewards"] = {
1220785,
},
["Cofre de propinas previsibles por convención social"] = {
1220786,
},
["Cofre de propinas generosas"] = {
1220787,
},
["Cofre de propinas extravagantes"] = {
1220789,
},
["Act 2 - Q08 - Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220793,
},
["<DNT> Delay Procedural"] = {
1220794,
},
["<DNT> Delay T3"] = {
1220795,
},
["<DNT> Delay T4"] = {
1220796,
},
["<DNT> Delay T5"] = {
1220797,
},
["<DNT> Delay T6"] = {
1220798,
},
["<DNT> Delay T7"] = {
1220799,
},
["<DNT> Delay T8"] = {
1220800,
},
["<DNT> Delay T9/16"] = {
1220801,
},
["<DNT> Delay T10"] = {
1220802,
},
["<DNT> Delay T11"] = {
1220803,
},
["<DNT> Delay T12"] = {
1220804,
},
["<DNT> Delay T13"] = {
1220805,
},
["<DNT> Delay T14"] = {
1220806,
},
["[DNT] Toolbox Thrown"] = {
1220807,
1220831,
},
["<DNT> Delay T17"] = {
1220808,
},
["<DNT> Delay T18"] = {
1220809,
},
["<DNT> Delay T19"] = {
1220810,
},
["<DNT> Delay T20"] = {
1220811,
},
["<DNT> Delay T22"] = {
1220812,
},
["<DNT> Delay T23"] = {
1220813,
},
["<DNT> Delay T24"] = {
1220814,
},
["<DNT> Delay T25"] = {
1220816,
},
["<DNT> Delay T26"] = {
1220817,
},
["<DNT> Delay T27"] = {
1220818,
},
["<DNT> Delay T28"] = {
1220819,
},
["<DNT> Delay T30"] = {
1220820,
},
["<DNT> Delay T32"] = {
1220821,
},
["<DNT> Delay T33"] = {
1220822,
},
["<DNT> Delay T34"] = {
1220823,
},
["<DNT> Delay T36"] = {
1220824,
},
["<DNT> Delay T37"] = {
1220825,
},
["<DNT> Delay T38"] = {
1220826,
},
["<DNT> Delay T39"] = {
1220827,
},
["<DNT> Delay T40"] = {
1220828,
},
["Act 2 - Q08 - Cancel Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220852,
},
["Ácaro de los desperdicios hambriento"] = {
1220857,
},
["Eliminar apariencia de jugador"] = {
1220860,
},
["[DNT] Teleport Aquarium"] = {
1220861,
},
["RP Chat Bubble on Grimla VAU"] = {
1220863,
},
["[DNT] Arena Force Reaction - Unfriendly"] = {
1220865,
},
["T.C.E.H.T."] = {
1220870,
1221183,
},
["[DNT] Player in Arena"] = {
1220875,
},
["[DNT] High Stacks"] = {
1220878,
},
["[DNT] Med Stacks"] = {
1220879,
},
["[DNT] Low Stacks"] = {
1220880,
},
["[DNT] Incorporeal"] = {
1299285,
},
["Tajo con salto"] = {
1220889,
},
["Act 2 - Q09 - Stay Awhile RP Chat Bubble [DNT]"] = {
1220898,
},
["[DNT] Attack Barge"] = {
1220975,
},
["[DNT] Attack Barge - Periodic"] = {
1220995,
},
["[DNT] Holiday Hat"] = {
1221003,
1221004,
1221009,
},
["RP Chat Bubble on Soul-Scribe [DNT]"] = {
1221005,
},
["Fragmentos de temblor"] = {
1221008,
},
["Soul-Scribe Stay Awhile Heard [DNT]"] = {
1221011,
},
["Fragmento de temblor"] = {
1221014,
},
["Canalizar: haz Arcano hacia el objetivo"] = {
1221015,
1252706,
1270441,
},
["Canalizar: Capturar Sombra con Arcano"] = {
1221018,
1239085,
},
["Canalizar: Imbuir zona con Arcano"] = {
1221023,
},
["Prisión etérea capturada"] = {
1221024,
},
["Act 2 - Q10 - Maw Gateway used 04 - Clone Arator in the Maw [DNT]"] = {
1221025,
},
["Don't Follow Me (DNT)"] = {
1221038,
},
["Despawn Self [DNT]"] = {
1221043,
},
["Clear Quest [DNT]"] = {
1221045,
1221046,
1221047,
1221048,
1221406,
1244513,
},
["Act 2 - Q10 - Maw Gateway used 03 - Detect PC Movement Aura [DNT]"] = {
1221049,
},
["[DNT] Legion Remix Off"] = {
1221053,
},
["[DNT] Rest - Boar"] = {
1221054,
},
["[DNT] Attack Barge - Impact"] = {
1221055,
},
["Pérdida de paquetes de 6 Kaja'Colas"] = {
1221059,
},
["Act 2 - Q08 - Arator - Spawn E - Ready2H State w/Observer Condition [DNT]"] = {
1221062,
},
["[DNT] Create Shirt"] = {
1221538,
},
["11.2 K'aresh - Campaign - Ch3 - Q6b - Wastelander Camp - Energy Pylon - VFX (MDE)"] = {
1221064,
},
["11.1.5 Repeatable Events - Dastardly Duos - Send Mailer"] = {
1221066,
},
["Zap Visual"] = {
1221067,
},
["Act 2 - Q10 - Maw Gateway 01 - AICast [DNT]"] = {
1221068,
},
["Act 2 - Q10 - Maw Gateway 03 - Dummy After Teleport Visual [DNT]"] = {
1221070,
},
["<DNT> Cancel Crate Carrying"] = {
1221072,
},
["Conversación de confirmación de cotilleo"] = {
1221077,
},
["Sistema de tránsito Extremo"] = {
1221078,
1221102,
1221138,
},
["Desangrándose"] = {
1221097,
},
["Seducir"] = {
1221101,
},
["Lintel Sprocket Cosmetic"] = {
1221108,
},
["[DNT] Rolling Rubbish"] = {
1221109,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 99 (spell)"] = {
1221111,
},
["Desmontar piñón de dintel"] = {
1221112,
},
["Hamburguesa de ternera"] = {
1221113,
},
["Pez gambero \"desafiante\""] = {
1221114,
},
["11.1.5 Repeatable Event - Dastardly Duos - Eat Food 3 (Hot Dog)"] = {
1221115,
},
["Anca suculenta"] = {
1221116,
},
["Tarta de un fan"] = {
1221117,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 98 (spell)"] = {
1221125,
},
["[DNT]Machine go Melee"] = {
1221127,
},
["[DNT]time to spawn melee"] = {
1221128,
},
["[DNT]time to spawn range"] = {
1221129,
},
["[DNT] Food Destroyed Credit"] = {
1221140,
},
["[DNT] Captive Freed"] = {
1221148,
},
["Llevarte herradura"] = {
1221153,
1221157,
1221158,
1221159,
},
["Arena giratoria"] = {
1221161,
1221164,
1221165,
},
["Buena mano con las plantas"] = {
1270565,
},
["Mensajes de piñón de dintel"] = {
1221175,
},
["Herradura maldita"] = {
1221176,
},
["[DNT] Dummy: Ping Spell"] = {
1221177,
},
["[DNT] Sewers: Threat Drop"] = {
1221178,
},
["[DNT] Sewers: Blocker Aura"] = {
1221182,
},
["Mazmorra de temporada"] = {
1221188,
},
["Evento repetible - Dúos despiadados - Puntuación - Durante la pelea"] = {
1221189,
},
["RP Chat Bubble on Arator [DNT]"] = {
1221193,
1261227,
},
["[DNT] Rapid Fire"] = {
1221197,
1221198,
},
["[DNT] Win"] = {
1221201,
1253290,
},
["Equipo de seguridad de Zo'kita"] = {
1221271,
1221273,
},
["[DNT] Get Ready"] = {
1221203,
1221204,
},
["Aura de escalado de Midnight"] = {
1221208,
},
["Arena Approach RP - Gorilla [DNT]"] = {
1221209,
},
["Arena Approach RP - Mecha [DNT]"] = {
1221210,
},
["Arena Approach Visual - Sky Darken [DNT]"] = {
1221211,
},
["[DNT] Show Temp Houses Housing"] = {
1221218,
},
["Activando al Sr. EXPLORADOR DE PROFUNDIDADES"] = {
1221220,
},
["Monstruo..."] = {
1221232,
},
["La Tejedora"] = {
1221233,
1238123,
1259730,
},
["El general"] = {
1221234,
1238125,
1259734,
},
["El visir"] = {
1221235,
1238126,
1259735,
},
["Misión del mundo de Minahonda"] = {
1221239,
},
["Embestida tormentosa"] = {
1221241,
1221242,
1221246,
1221247,
1221258,
},
["Escudo forjador"] = {
1221243,
},
["Add Phase Capacitor (DNT)"] = {
1221249,
},
["Add Arcane Filter (DNT)"] = {
1221252,
},
["Add Quad-lateral Bypss System (DNT)"] = {
1221253,
},
["Add Screws (DNT)"] = {
1221254,
},
["[DNT] Ethereal Barrel"] = {
1221257,
},
["Trigger Remove Phase (DNT)"] = {
1221263,
},
["Expedicionario de Minahonda"] = {
1221265,
},
["Jefes del mundo"] = {
1221269,
},
["Recoger fruta de Zo'kita"] = {
1221279,
},
["Evento repetible - Dúos despiadados - Puntuación - Tras pelea, bonus"] = {
1221280,
},
["Trigger Remove Filter  (DNT)"] = {
1221303,
},
["Trigger Remove Bypass  (DNT)"] = {
1221304,
},
["Trigger Remove Screw (DNT)"] = {
1221305,
},
["Trigger Arcane Filter Visual (DNT)"] = {
1221306,
},
["Trigger Bypass Visual (DNT)"] = {
1221307,
},
["Argollas de tobillo en el aire"] = {
1221308,
},
["Flying High [DNT]"] = {
1221310,
},
["Trigger Screw Visual (DNT)"] = {
1221311,
},
["Biohuella I"] = {
1221350,
1221397,
1221398,
},
["Electric Missile [DNT]"] = {
1221351,
},
["Canalizar: haz de Vacío hacia el objetivo"] = {
1221352,
1237344,
1245876,
1253987,
1258135,
},
["Lavado recientemente"] = {
1221374,
},
["Ficha con licencia de El Gallagio"] = {
1221381,
},
["[DNT] Undermine Countdown Widget"] = {
1221387,
},
["Biohuella II"] = {
1221399,
1221400,
},
["Vínculo de clamavacío"] = {
1221401,
1221411,
},
["Cosmetic Cast [DNT]"] = {
1221412,
},
["Smoking [DNT]"] = {
1221419,
},
["[DNT] Summon Warp Stalkers"] = {
1221423,
1221424,
1221425,
},
["[DNT] Ping Barge for Damage"] = {
1221436,
},
["[DNT] Barge Damage Self"] = {
1221438,
},
["[DNT] Spawn H 2 loop"] = {
1221442,
},
["[DNT] Player is Drifting"] = {
1221447,
},
["Canalizando Escarcha"] = {
1221449,
1303852,
},
["[DNT] Spawn Unbound Soul"] = {
1221450,
},
["Guard Cleanup [DNT]"] = {
1221457,
1221461,
},
["[DNT] Spawn H loop 1"] = {
1221462,
},
["[DNT] Spawn M loop 2"] = {
1221463,
},
["Quesorpresa conocerte"] = {
1221472,
},
["[DNT] Feed Rat"] = {
1221473,
},
["Oleada k'areshi"] = {
1239229,
1242857,
},
["[DNT] Destroy Documents Visual"] = {
1221481,
1221482,
},
["[DNT] Arcing Energy"] = {
1221485,
1221615,
},
["[DNT] Bronze Orb - Loot"] = {
1221489,
},
["[DNT] Create Vigor Orb"] = {
1221505,
1221506,
},
["[DNT] Create Bronze Orb"] = {
1221508,
1221509,
1235853,
1235854,
},
["Aura de jugador de Historias de leyenda"] = {
1221512,
},
["[DNT] Drop Loot"] = {
1221513,
1235849,
},
["¡Bebe!"] = {
1221516,
},
["Género fluido"] = {
1221521,
},
["Hobgoblinización"] = {
1221522,
},
["[DNT] Q04a + b Accepted - Send Event"] = {
1221523,
},
["Modo rata"] = {
1221524,
},
["Cosmetic Aura [DNT]"] = {
1221525,
},
["Ritual errático"] = {
1244414,
1244415,
1291762,
1291763,
},
["[DNT] Voluntary Barge Exit"] = {
1221537,
},
["Scrubbing Floor (w/ brush + bubbles) (Elf)"] = {
1221539,
},
["Lodo malo"] = {
1221543,
},
["Despawn Timer [DNT]"] = {
1221545,
},
["Ametrallamiento de alma"] = {
1221556,
1221558,
1236385,
},
["Black Blood Hold [DNT]"] = {
1221557,
},
["Maraña de alma"] = {
1221563,
1221565,
1236327,
},
["[DNT] Ejection"] = {
1221564,
},
["Ping Grimla [DNT]"] = {
1221568,
1221570,
},
["[DNT] - Dummy"] = {
1221608,
},
["Vigor infinito"] = {
1221613,
1250231,
},
["[DNT] Ready for Clone"] = {
1221616,
},
["Despertar hongos"] = {
1221622,
1221758,
1300035,
},
["Champiñín"] = {
1221639,
},
["Presentando la prueba."] = {
1221643,
},
["Frenesí fúngico"] = {
1221644,
},
["Alleria Shoot [DNT]"] = {
1221663,
},
["[DNT] Spawn FX"] = {
1221673,
},
["Salto de cazador"] = {
1221676,
},
["Lanza de aguja de Luz"] = {
1221677,
1221678,
1221692,
},
["Salto de acechador lejano"] = {
1221679,
1229369,
},
["[DNT] Visual - Projection"] = {
1221681,
},
["Presentar prueba"] = {
1221683,
},
["Ping Ethereals [DNT]"] = {
1221711,
},
["[DNT] Root"] = {
1221718,
1231835,
1252880,
1256112,
},
["Reparando transfigurador"] = {
1221719,
},
["Catalogar"] = {
1221738,
},
["[DNT] Vehicle Ejection Visual"] = {
1221740,
1221741,
1221743,
1221744,
1221752,
},
["[DNT] Spawn Visuals - Swarmer"] = {
1221767,
1300030,
},
["Monada"] = {
1221768,
},
["Entrega de cajón"] = {
1221775,
},
["Puño pútrido"] = {
1221781,
1222289,
},
["Pústulas detonantes"] = {
1221787,
1281443,
},
["Lanzavirotes bendito por el sol"] = {
1221809,
1221810,
1221811,
1221812,
1221816,
1259676,
},
["Onboarding Training Spell Applies Invisible Buff (DAS)"] = {
1221814,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - High"] = {
1221822,
1227337,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - High"] = {
1221827,
1227336,
},
["Evento repetible - Dúos despiadados - Confirmar inicio de cuenta atrás"] = {
1221842,
},
["Evento repetible - Dúos despiadados - Iniciar cuenta atrás"] = {
1221846,
},
["Llevarte silla de montar"] = {
1221859,
},
["[DNT] Hitstop Knockback"] = {
1221864,
},
["[DNT] Hitstop"] = {
1221865,
},
["Black Hole [DNT]"] = {
1221876,
},
["Llevarte bolsa"] = {
1221879,
},
["Equipo de jinete de lobos ajado"] = {
1221899,
},
["Potenciador del Vacío"] = {
1221908,
},
["Investigar alfombra"] = {
1221920,
},
["Mug'Zee"] = {
1221941,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Mid"] = {
1221952,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Mid"] = {
1221953,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Low"] = {
1221954,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Low"] = {
1221955,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Car Alarm"] = {
1221959,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Car Alarm"] = {
1221960,
},
["Seta detonante"] = {
1286106,
},
["Rebote de espora"] = {
1222006,
1222037,
},
["Púa cósmica"] = {
1222085,
},
["Vides purulentas"] = {
1222091,
},
["Arremetida abisal"] = {
1222098,
1222100,
1222105,
1241224,
1241355,
1296901,
1298673,
},
["Tornado arcoíris"] = {
1222126,
1222128,
1222131,
1222133,
1222152,
},
["Sueño de fauna de distrito residencial de la Horda"] = {
1222146,
},
["Lógica"] = {
1222154,
},
["Comida de fauna de distrito residencial de la Horda"] = {
1222156,
},
["Trabajo de fauna de distrito residencial de la Horda"] = {
1222157,
},
["Destello de imagen de prueba"] = {
1222170,
},
["[DNT] See Sky Rings"] = {
1222174,
},
["[DNT] No Sky Rings"] = {
1222175,
},
["Disfrutando de comida gratis"] = {
1222178,
},
["Check Bind (DNT)"] = {
1222186,
},
["Cólera del Devorador"] = {
1224005,
1226269,
1226367,
1226768,
1245575,
1245578,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Distant Horns"] = {
1222252,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Distant Horns"] = {
1222253,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Tire Skid"] = {
1222257,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Tire Skid"] = {
1222258,
},
["Crecimiento esporádico"] = {
1222264,
1222279,
1295050,
},
["Vínculo salvaje"] = {
1222265,
},
["[DNT] Visual Hit React"] = {
1222267,
},
["¡Tocar el claxon!"] = {
1222275,
1223284,
1223285,
1223287,
1223288,
1223289,
},
["Nubespora"] = {
1222286,
1243167,
1243169,
1263307,
},
["Ritual fúngico"] = {
1222311,
},
["<DNT> Delay T15"] = {
1222340,
},
["Machaque podrido"] = {
1222352,
1222368,
},
["Parapente a cohete reacondicionado"] = {
1222358,
},
["Cancel Stormwind TP (DNT)"] = {
1222359,
},
["Check Mount (DNT)"] = {
1222363,
1248597,
},
["Provocar a trepador"] = {
1222371,
1222519,
},
["¡Tómate un respiro!"] = {
1222380,
1222381,
1222745,
},
["Idle: Ready1H"] = {
1222384,
},
["Envíos y Portes: Prueba de tiempo"] = {
1222388,
},
["Envíos y Portes: Racha de trabajos"] = {
1222389,
},
["Mandamás: Mug'Zee"] = {
1222408,
1225932,
},
["Hongo"] = {
1222409,
},
["Flema infestada"] = {
1222470,
},
["Success Heal [DNT]"] = {
1222489,
},
["Fuga de líquido"] = {
1222510,
1222514,
},
["Parada de pintura"] = {
1222534,
},
["Bofetada de zarcillo"] = {
1222539,
},
["Cosmetic - Chef Hat (Cockroach) [DNT]"] = {
1222544,
},
["Setas catapum"] = {
1222566,
1222586,
1222594,
},
["NUEVA patata caliente goblin"] = {
1222622,
},
["Seta catapum"] = {
1222661,
},
["[DNT] Broker Portal Closed"] = {
1222656,
},
["Fertilización cruzada"] = {
1222684,
},
["Aura tóxica"] = {
1222693,
1247420,
1247423,
},
["Vapuleo fúngico"] = {
1222718,
1222719,
1222730,
},
["Fight Ring [DNT]"] = {
1222725,
},
["Start Random Private Conversation [DNT]"] = {
1222742,
},
["Score Counter - 1 [DNT]"] = {
1222748,
},
["Score Counter - 2 [DNT]"] = {
1222749,
},
["Score Counter - 3 [DNT]"] = {
1222750,
},
["Cascada del Vacío"] = {
1222756,
1222758,
1227247,
},
["[DNT] Time of Day Tracker"] = {
1222781,
},
["[DNT] Cosmetic Immune Aura"] = {
1222797,
},
["[DNT] Day Night Aura"] = {
1222798,
},
["[DNT] Day Night Aura - Day"] = {
1222799,
},
["[DNT] Day Night Aura - Night"] = {
1222801,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Engine Rev"] = {
1222825,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Engine Rev"] = {
1222826,
},
["Hamburguesa desechable"] = {
1224444,
1224445,
},
["[DNT] Cosmetic Molotov"] = {
1222854,
1222855,
1222859,
1222864,
},
["<DNT> Delay T21"] = {
1222857,
},
["Goblin Hold KajaCola + Sit [DNT]"] = {
1222866,
},
["Conversación de escena 13 JR de tanque de guerra destruido"] = {
1222869,
},
["Conversación de escena 13 JR de salto de tanque de guerra"] = {
1222881,
},
["Inspect Wrench [DNT]"] = {
1222889,
1225622,
1225625,
},
["<DNT> Arrow to Destination - T29"] = {
1222890,
},
["<DNT> Delay T29"] = {
1222892,
},
["<DNT> Cancel Arrow to Destination - T29"] = {
1222893,
1233055,
},
["Safety Detection (DNT)"] = {
1222898,
},
["Pray [DNT]"] = {
1222900,
},
["Kill Credit: Trash Jumped On (ERW)"] = {
1222902,
},
["Jump on Trash - Proc [DNT]"] = {
1222903,
},
["Jump on Trash - Boss Emote [DNT]"] = {
1222904,
},
["Teleport - Excavation Site 9 - (DNT)"] = {
1222905,
},
["Teleport - Sidestreet Sluice - (DNT)"] = {
1222906,
},
["Blessing [DNT]"] = {
1222908,
},
["Lujuria del Vacío"] = {
1222927,
},
["Tesoro marino"] = {
1222913,
},
["Lujuria del Vacío agotada"] = {
1222915,
},
["Rata agarrada"] = {
1222916,
1222917,
1222918,
1222919,
1222920,
},
["Lujuria del Vacío inefable"] = {
1222921,
},
["Lujuria del Vacío envalentonada"] = {
1222926,
},
["Fragmento de éter"] = {
1222947,
},
["[DNT] Go Home"] = {
1222956,
1224953,
},
["Establecer yelmo 01"] = {
1222973,
},
["Disfraz de múrloc verde"] = {
1222978,
},
["Disfraz de zorro gris"] = {
1222979,
},
["Disfraz de tiburón gris"] = {
1222980,
},
["<DNT> Random Line"] = {
1223003,
},
["Vehículo de muerte instantánea"] = {
1223004,
},
["[DNT] Set Energy & Run Replacement"] = {
1223005,
},
["Erupción excavadora"] = {
1223006,
1226289,
1227777,
1227779,
},
["Teletransporte a campamento (desde la cúpula)"] = {
1223011,
},
["Sobrecargar hierba imbuida"] = {
1223014,
},
["Inactividad: ReadyFL"] = {
1223015,
},
["Generic: Dest Knockback - Heavy"] = {
1223017,
},
["Pistón de salto sísmico de una sola carga"] = {
1223018,
},
["Asalto perverso"] = {
1223027,
1223029,
},
["[DNT] Cancel Conversation!"] = {
1223028,
},
["[DNT] Broker Portal Open"] = {
1223035,
},
["K'arroc con escudo del Vacío"] = {
1223044,
},
["[DNT] Personal Phase Aura"] = {
1223050,
},
["[DNT] Phase Transition - Pt 03c - Vehicle Jump Charge"] = {
1223051,
},
["[DNT] Arena Phase Transition - Begin"] = {
1223053,
},
["Esquemas detallados"] = {
1223055,
},
["Turbina Arcana"] = {
1223056,
1232673,
},
["[DNT] Terminas Void Grab"] = {
1223057,
},
["Farola"] = {
1223058,
},
["[DNT] Arena Phase Transition - IN - Alleria"] = {
1223059,
},
["Palo de golf de bolas bum"] = {
1223060,
},
["[DNT] Arena Phase Transition - IN - Alleria - Jump Charge 02"] = {
1223061,
},
["[DNT] Phase Transition - Pt 04 - Knockback from Vehicle"] = {
1223063,
},
["Fichar"] = {
1223067,
},
["[DNT] Phase Transition - OUT"] = {
1223070,
},
["[DNT]Adds Self Buff"] = {
1223074,
1223259,
},
["[DNT] Despawn Burrow"] = {
1223091,
},
["Invocar némesis"] = {
1223092,
1223094,
1223107,
},
["Rabieta devastadora"] = {
1223096,
1225203,
},
["Flor de tranquilidad"] = {
1223099,
1223101,
},
["Sanguispino"] = {
1223104,
1223135,
},
["[DNT] Bomb Explosion"] = {
1223105,
1253985,
},
["Azerraíz"] = {
1223106,
1223137,
},
["[DNT] Interrupt Transform on Combat"] = {
1223113,
},
["[DNT] Challenge Torentia Override"] = {
1223115,
},
["[DNT] Material Creation - Small"] = {
1223116,
1223117,
1223118,
1223127,
1258044,
1258053,
1258239,
1258241,
},
["[DNT] Enter Follower Dungeon"] = {
1223125,
1223241,
1228110,
},
["Hojargenta"] = {
1223129,
1223138,
},
["Poderío de Strom'kar"] = {
1223131,
},
["Lirio de maná"] = {
1223132,
1223139,
},
["Sobrecargar gólem"] = {
1223133,
},
["[Do not use]Soul Eruption"] = {
1223134,
1223143,
1223199,
1223200,
1223203,
1225654,
},
["Hierbas exuberantes"] = {
1223140,
},
["Hojargenta exuberante"] = {
1223146,
},
["Flor de tranquilidad exuberante"] = {
1223148,
},
["Lirio de maná exuberante"] = {
1223149,
},
["Azerraíz exuberante"] = {
1223150,
},
["Sanguispino exuberante"] = {
1223151,
},
["Miasma entrópico"] = {
1223160,
},
["Ira de los dioses"] = {
1223161,
},
["Ram Racing Vehicle [DNT]"] = {
1223162,
},
["¡Corred, insensatos!"] = {
1223170,
1248358,
},
["Argucia"] = {
1285692,
},
["Máscara ignota del némesis"] = {
1223175,
1223189,
1223195,
},
["<DNT> Hide Breakneck Icon (LQM)"] = {
1223176,
},
["Entropic Conjunction NOT USED"] = {
1223177,
},
["Olvido invasor"] = {
1223196,
1235042,
1239650,
},
["Picadura del Vacío"] = {
1223205,
1223206,
},
["Conjunción entrópica"] = {
1223209,
1223517,
1225938,
1228155,
1230610,
1240562,
1246806,
},
["Despawn Lava Pools [DNT]"] = {
1223214,
},
["[DNT] Vehicle Blocker Aura"] = {
1223218,
},
["Cortocircuitar pulso de energía"] = {
1223219,
},
["Cuchillada Arcana"] = {
1223222,
},
["Combo Event Push [DNT]"] = {
1223230,
1223625,
1223708,
1235613,
1258678,
1258679,
},
["Explosión por cortocircuito"] = {
1223238,
},
["Corrupción en aumento"] = {
1223261,
1223290,
1227032,
},
["Furia desbocada del Guardián de la Tierra"] = {
1223270,
},
["[DNT] Create Artifact Trait Tree Config"] = {
1223273,
},
["[DNT] Quest GENERIC"] = {
1223275,
},
["[DNT] Scouting Report Event + Conv"] = {
1223280,
},
["[DNT] Screen Effect: Fade to Black"] = {
1223286,
1231868,
},
["Alto y claro"] = {
1223292,
},
["Orbes de gravedad"] = {
1223298,
1263982,
},
["Desgarrar tuberías"] = {
1223302,
},
["¡Pausa!"] = {
1223304,
},
["<DNT> Honk Tracker"] = {
1223305,
},
["[DNT] Creature - Summon T0"] = {
1223308,
1242670,
1242984,
1243514,
},
["[DNT] Ping Creature"] = {
1223310,
1284056,
},
["[DNT] Jump to Ground"] = {
1223322,
1266294,
1284938,
},
["[DNT] Land Spell"] = {
1223326,
1266291,
1268781,
1286693,
1302729,
},
["RP Chat Bubble on Decimus [DNT]"] = {
1223331,
},
["Apuesta electrostática"] = {
1223332,
1223410,
},
["[DNT] Clear Void Power Auras"] = {
1223333,
},
["[DNT] Ping Captive"] = {
1223335,
},
["[DNT] Q04b - Ping Captive"] = {
1223338,
},
["Sobre un halcón zancudo"] = {
1223345,
},
["Cancelar halcón zancudo"] = {
1223346,
},
["[DNT] Terminas Trap - Jump - NPCs"] = {
1223356,
},
["Seguir robot"] = {
1223359,
},
["Override Hemet's Look [DNT]"] = {
1223361,
},
["[DNT] Goo Aura"] = {
1223365,
1266295,
},
["Aplicando protección"] = {
1223378,
1223449,
1223509,
},
["[DNT] Energy to 100"] = {
1223392,
1252214,
},
["Activación de flor de Luz"] = {
1223400,
1282188,
},
["Entrar en La batalla del puente"] = {
1223409,
},
["Vacío abrumador"] = {
1232957,
1242134,
1284468,
},
["Llevar cargamento"] = {
1223428,
},
["Q02a/b - Quest Accept Conversation [DNT]"] = {
1223429,
1235812,
},
["Salir de La batalla del puente"] = {
1223434,
},
["Buscando en la chatarra"] = {
1223435,
1223438,
},
["Terminar La batalla del puente"] = {
1223439,
},
["Almas desgarradas"] = {
1223445,
1223448,
1223450,
1285387,
},
["[DNT] Light Orb Visual"] = {
1223447,
},
["Guardia de los etéreos"] = {
1223453,
},
["Tratado sobre la sabiduría del consejo"] = {
1223472,
1223473,
},
["Prediciendo"] = {
1223482,
1248122,
},
["Aura de columna A"] = {
1223483,
},
["Aura de columna B"] = {
1223484,
},
["Aura de columna C"] = {
1223485,
},
["Aura de columna D"] = {
1223486,
},
["Aura de columna E"] = {
1223489,
},
["Aura de columna F"] = {
1223493,
},
["[DNT] Scry Override Aura"] = {
1223501,
},
["[DNT] Cancel Scrying Auras + Teleport"] = {
1223505,
1231332,
},
["[DNT] Scrying Flight Path"] = {
1223507,
},
["[DNT] Scrying Creature Visual"] = {
1223512,
},
["Portador de antorcha"] = {
1223514,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 04"] = {
1223519,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 05"] = {
1223520,
},
["[DNT] Ping Eggs"] = {
1223525,
},
["[DNT] Show Temp Neighborhood Buildings"] = {
1223528,
},
["[DNT] Stop The Music"] = {
1223530,
},
["[DNT] Scrying Vehicle Visuals"] = {
1223531,
},
["Vacío desestabilizado"] = {
1223623,
},
["Piedra vil"] = {
1223536,
1223537,
},
["[DNT] Kill Torentia"] = {
1223550,
},
["[DNT] Void Dissolve In - Quick"] = {
1223552,
},
["Cuadro exquisito"] = {
1223553,
1223554,
},
["¡Shhh!"] = {
1223557,
1270750,
1270762,
1270763,
},
["Daga de infarto"] = {
1223562,
},
["Huevo de vermivil"] = {
1223570,
1223571,
},
["Portal al Claustro"] = {
1223572,
},
["Kill Credit: Arrive at Sanctum of Light [DNT]"] = {
1223591,
},
["Comida caída"] = {
1223593,
},
["Diente de skrog"] = {
1223601,
1223603,
},
["[DNT] Egg Explosion"] = {
1223605,
},
["Agotamiento de los etéreos"] = {
1223611,
},
["Barrera de los etéreos"] = {
1223612,
1226567,
1226569,
},
["Barricada de los etéreos"] = {
1223614,
},
["Tirarse y rodar"] = {
1223626,
},
["Invocar círculo"] = {
1223633,
},
["Q06 - Set Female Snake Name: Madame Noodles [DNT]"] = {
1223638,
},
["Q06 - Quest Abandon [DNT]"] = {
1223640,
},
["Q06 - Set Female Snake Name: Ember [DNT]"] = {
1223642,
},
["Q06 - Set Female Snake Name: Scarlet [DNT]"] = {
1223643,
},
["[DNT]Rend"] = {
1223644,
},
["Channel: Necromancy Beam To MANY Targets [DNT]"] = {
1223652,
},
["[DNT] Void Bait Override Aura"] = {
1223662,
},
["Nexo sináptico"] = {
1223670,
1223921,
1223936,
1244456,
},
["Q06 - Set Male Snake Name: Indigo [DNT]"] = {
1223673,
},
["Q06 - Set Male Snake Name: Slim [DNT]"] = {
1223674,
},
["Q06 - Set Male Snake Name: Mister Snuggles [DNT]"] = {
1223675,
},
["[DNT] Arator Healing Cosmetic"] = {
1223677,
},
["Criaturas extrañas"] = {
1223678,
},
["Acariciado recientemente"] = {
1223681,
1311821,
},
["Ambición de Torentia"] = {
1223685,
},
["Hambre de Severum"] = {
1223686,
},
["Amado pero huido"] = {
1223693,
},
["Ráfaga solar forzada"] = {
1223697,
1223700,
1223706,
1223735,
1225825,
1226107,
},
["Arcane Projector - Aura Required [DNT] NOT USED"] = {
1223698,
},
["Arcane Projector [DNT] NOT USED"] = {
1223699,
1223703,
},
["[DNT] Phase Transition - OUT - Send Event"] = {
1223702,
},
["Arcane Projector - Cancel Everything [DNT]  NOT USED"] = {
1223704,
},
["Kill Credit [DNT] USE THIS"] = {
1223705,
},
["Q07a - Data Analysis complete Kill Credit with Label to Player Only [DNT]"] = {
1223713,
},
["Tier 8 (Off Season Nemesis) (DNT)"] = {
1223724,
1257497,
1260964,
},
["Tier 11 (Off Season Nemesis) (DNT)"] = {
1223726,
1257496,
1260974,
},
["Q07b - Fragrant Dreaming Glory planted Kill Credit with Label to Player Only [DNT]"] = {
1223727,
},
["Has interactuado con la consola"] = {
1223729,
},
["Barriles explosivos"] = {
1223744,
},
["Problemas de goblins"] = {
1223745,
},
["[DNT]Battle Shout"] = {
1223752,
},
["[DNT]Thunder Clap"] = {
1223754,
},
["Aullido del líder de manada"] = {
1223786,
},
["[DNT] Scrying Bunny Visual"] = {
1223811,
},
["[DNT] Highlight Scout Ping"] = {
1223812,
},
["[DNT] Torentia Fight Active"] = {
1223816,
},
["[DNT] Torentia Fight Area Trigger"] = {
1223818,
},
["Atrayendo a las serpientes"] = {
1223820,
},
["[DNT] Celestial Barrage Cooldown"] = {
1223821,
1223825,
1223826,
1223827,
},
["Triplicar"] = {
1223847,
1296205,
},
["[DNT] Void Dissolve + Transform Invis Stalker - Slow"] = {
1223851,
},
["[DNT] Terminas Trap - Screen Fade"] = {
1223860,
},
["[DNT] Radiant Missiles"] = {
1223865,
},
["[DNT] Radiant Missiles - Impact"] = {
1223867,
},
["[DNT] Creature - OnDeath T0"] = {
1223869,
},
["[DNT] Creature - Spawn Visual"] = {
1223871,
1226055,
1242430,
1243513,
1244281,
1247281,
1294635,
1294636,
1294675,
1302358,
},
["[DNT] Player Vehicle Aura - Crystals"] = {
1223873,
},
["[DNT] Cancel Vehicle Aura - Via Interact"] = {
1223876,
},
["[DNT] Crystal Cover Spell"] = {
1223877,
},
["Señal de Azeroth"] = {
1223878,
},
["Percepción salvaje"] = {
1223879,
1225704,
},
["[DNT] Quest - Push Quest/Scenario"] = {
1223895,
1242697,
1242874,
1243537,
},
["Rasgos"] = {
1223896,
1241417,
1313331,
},
["[DNT] Rumble Precast"] = {
1223900,
},
["[DNT] Creature - OnDeath T3"] = {
1223912,
},
["Q09a - Summon Nagrand Snake [DNT]"] = {
1223922,
},
["[DNT] Summon Crystal - Vehicle Rider"] = {
1223926,
1223959,
1223960,
},
["Transportando remanentes radiantes"] = {
1223938,
},
["Cosmetic Aura: Necromancy [DNT]"] = {
1223941,
},
["Festín de fase"] = {
1223942,
1223943,
1223944,
1223949,
1223970,
},
["Evento repetible - Dúos despiadados - Opción de Vinnie - Famoso"] = {
1223947,
},
["Channel: Show-Off (Necromancy) [DNT]"] = {
1223951,
},
["[DNT] The Apothecary Area Trigger Visuals"] = {
1223956,
},
["Picadura cósmica"] = {
1223961,
},
["[DNT] Crystal Catch"] = {
1223962,
},
["Soltar remanentes radiantes"] = {
1223964,
},
["[DNT] RESET - Quests/Auras"] = {
1223966,
1242885,
1243539,
},
["Empapada"] = {
1223971,
},
["Q09a/b - Quest Accept Conversation [DNT]"] = {
1223972,
},
["Evento repetible - Dúos despiadados - Potenciador - Bomba de ánimos - Casi famoso"] = {
1223977,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Rocket Fly By"] = {
1223985,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Rocket Fly By"] = {
1223986,
},
["[DNT] Guano Carry"] = {
1223991,
},
["Sin tiempo"] = {
1223994,
1245304,
1247003,
},
["[DNT] Force Teleport"] = {
1223996,
1227928,
1246472,
},
["[DNT] Force Hearthstone"] = {
1223998,
},
["Evento repetible - Dúos despiadados - Opción de Vinnie - Estrella de Dúos"] = {
1224008,
},
["[DNT]Spawn H loop 4"] = {
1224022,
},
["Evento repetible - Dúos despiadados - Opción de Vinnie - Estrella de Dúos, no favorito"] = {
1224023,
},
["Latigazo místico"] = {
1224025,
1237607,
1241100,
1245493,
},
["Q10 - Kill Credit with Label to Player Only [DNT]"] = {
1224027,
},
["Advert (DNT)"] = {
1224031,
1282577,
},
["Esprintar"] = {
1224039,
1231105,
1236667,
1285573,
1324280,
},
["Regadera mágica"] = {
1224045,
},
["Riego mágico"] = {
1224047,
1303849,
},
["Desactivando consola"] = {
1224049,
},
["Saboteando condensador"] = {
1224052,
},
["Vacío sobrecargado"] = {
1224054,
1224072,
1224073,
1224099,
1225390,
1225411,
1225434,
1225436,
1283252,
1283265,
1283323,
1283326,
},
["Battleline Cosmetic"] = {
1224057,
},
["[DNT] Start Events"] = {
1224059,
},
["[DNT] Creature - OnDeath T2"] = {
1224060,
1229248,
1234353,
1241103,
1241104,
1241105,
},
["Rejuvenecimiento radiante"] = {
1224063,
},
["Glifo de la estrige"] = {
1224066,
1234337,
},
["BFA Timewalking Marker"] = {
1224077,
1224084,
},
["Evento repetible - Dúos despiadados - Progreso de logros - Conexiones"] = {
1224085,
},
["Secreciones del Vacío"] = {
1224088,
1224095,
1224100,
1253851,
},
["(DNT) Ride M'arla"] = {
1224091,
1224092,
},
["Cartucho de metralla"] = {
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
["Disipar disfraces"] = {
1224106,
},
["Muro cercano"] = {
1224109,
},
["Lane Visual A"] = {
1224117,
},
["Carbón incrustado"] = {
1224119,
},
["Evento repetible - Dúos despiadados - Atrezo - Regalo de conexiones"] = {
1224121,
},
["Agarre astral"] = {
1224129,
1224337,
1224406,
},
["[DNT] Normal Slash One"] = {
1224130,
},
["[DNT] Normal Slash Two"] = {
1224134,
},
["[DNT] Spawn Check"] = {
1224135,
},
["[DNT] Normal Slash Three"] = {
1224281,
},
["Anulando"] = {
1224291,
},
["Nave de los etéreos: Alas 1 - Depósito"] = {
1224293,
},
["Nave de los etéreos: Posterior 1 - Propulsores de energía"] = {
1224294,
},
["Nave de los etéreos: Frontal 1 - Emisor"] = {
1224295,
},
["[DNT] Target Num"] = {
1224297,
},
["Nave de los etéreos: Superior 1 - Planeador cuádruple"] = {
1224298,
},
["Q11a - Quest Interaction Teleport Visual - Comfy Snake Bed [DNT]"] = {
1224308,
},
["Especial de actuación"] = {
1224309,
},
["Q11a - Quest Interaction Teleport Visual - Extra Cushiony Moss [DNT]"] = {
1224310,
},
["Q11a - Quest Interaction Teleport Visual - Cozy Heat Lamp [DNT]"] = {
1224311,
},
["[DNT] Dungeon Complete"] = {
1224318,
},
["Nave de los etéreos: Color de cuerpo 1 - Vacío"] = {
1224319,
},
["Relatos de valor"] = {
1224321,
},
["Q11a - Ready to Turn In Flavor Event 01 [DNT]"] = {
1224325,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Ember [DNT]"] = {
1224327,
},
["Piedra de afilar refulgente"] = {
1230758,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Scarlet [DNT]"] = {
1224329,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Madame Noodles [DNT]"] = {
1224330,
},
["Contrapeso refulgente"] = {
1230759,
},
["Piedra de amolar refulgente"] = {
1230760,
},
["Martillo de reparaciones refulgente"] = {
1230764,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Indigo [DNT]"] = {
1224339,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Slim [DNT]"] = {
1224340,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Mister Snuggles [DNT]"] = {
1224341,
},
["[DNT] Ping Lock Bunny"] = {
1224344,
},
["[DNT] Fishing Rod"] = {
1224348,
},
["Haz del Vacío"] = {
1224352,
1233108,
1233156,
1233157,
1233158,
1233173,
1233174,
1233204,
1233207,
1266026,
1277826,
1299686,
},
["[DNT] Keep Talking"] = {
1224359,
},
["[DNT] Outfitter Currency"] = {
1224364,
},
["Q11b - Soothed Snake Clone Name Change [DNT]"] = {
1224365,
},
["[DNT] Keep Sitting"] = {
1224370,
1224999,
},
["Q11a/b - Quest Accept Conversation [DNT]"] = {
1224374,
},
["[DNT] Phase Transition Cosmetic"] = {
1224380,
},
["[DNT] Carry Water Bucket"] = {
1224381,
},
["[DNT] Acherus: Fade to Black"] = {
1224382,
1224383,
},
["[DNT] Arator's Shield"] = {
1224388,
},
["Puerta del Vacío"] = {
1224394,
1224395,
1224538,
1226313,
1226324,
},
["Cosmético - Paracaídas"] = {
1224396,
1224397,
1224398,
},
["Pulverizador de pirotecnia"] = {
1224450,
},
["Lanzamiento de vial"] = {
1224411,
1224412,
1224548,
1226530,
},
["Llamada para comer"] = {
1224416,
},
["0.0 - Onboarding Training Spell - Spell Visuals - Book in hand (DAS)"] = {
1224418,
},
["Civil rescatado"] = {
1224423,
},
["Lanzar bomba de gravedad"] = {
1224433,
},
["[DNT] Burrow - Combat Leave Leash"] = {
1224435,
1224436,
1224437,
1224438,
},
["Cliente de Lunargenta"] = {
1224441,
1224442,
},
["Bar"] = {
1224448,
1224461,
},
["Égida de acechador sombrío"] = {
1227803,
},
["[Do not use]Void Corrosion"] = {
1224460,
},
["Uno de los devotos"] = {
1224463,
1234211,
},
["[Do not use]Fragile Void Orb"] = {
1224466,
1224467,
1225243,
1225265,
1226364,
},
["[Do not use]Abyssal Detonation"] = {
1224474,
1227149,
1227157,
},
["Invocar civil rescatado"] = {
1224473,
1224485,
1224487,
},
["Invocar ciudadano asustado"] = {
1224475,
1224484,
1224486,
},
["Inspiración radiante"] = {
1224480,
},
["Invocar civil asustado"] = {
1224488,
},
["Invocar ciudadano rescatado"] = {
1224489,
},
["[DNT] Dummy Missile"] = {
1224490,
1224520,
1224522,
},
["Evento repetible - Dúos despiadados - Paracaidismo"] = {
1224491,
},
["Evento repetible - Dúos despiadados - Paracaidismo, lanzamiento"] = {
1224493,
},
["Paracaidismo"] = {
1224495,
},
["[DNT] Create AreaTrigger"] = {
1224496,
1224535,
},
["[DNT] Spawn Spell"] = {
1224500,
1253575,
1285034,
1285036,
1286957,
1289580,
1289664,
1290451,
1295165,
1295343,
1295866,
1316946,
1319721,
},
["[DNT] Hold the Line"] = {
1224501,
1254172,
},
["[DNT] Crystal Credit Spell"] = {
1224506,
},
["Evento repetible - Dúos despiadados - Paracaidismo, aterrizar"] = {
1224508,
},
["Toy Return Limiter [DNT]"] = {
1224509,
1227967,
},
["Toy Return Jump [DNT]"] = {
1224512,
},
["Lightbloom VFX [TEMP]"] = {
1224517,
1224524,
},
["Lightbloom VFX [DNT]"] = {
1224521,
1224525,
},
["[DNT] Name and Melee Weapon Override: Ferocious Pitfighter"] = {
1224531,
},
["Dominio de Términas"] = {
1224533,
},
["Máscara ignota de la venganza"] = {
1224534,
1224537,
1224539,
},
["[DNT] Corrupted Crystal Credit - Destroy Crystal"] = {
1224536,
},
["[DNT] Phase Transition - Pt 03e - Conversation Event"] = {
1224543,
},
["Resonancia del Vacío"] = {
1224544,
1242018,
1242021,
},
["Festín de garrapata"] = {
1224546,
1224558,
},
["[DNT] Start Scene - DSU"] = {
1224547,
},
["[DNT] Start Scene - LBR"] = {
1224552,
},
["[DNT] Kill Credit: Portal Opened"] = {
1224554,
},
["[DNT] Kill Credit: Dungeon"] = {
1224555,
},
["Raíces de flor de Luz purulentas"] = {
1224562,
},
["[DNT] Conversation: The Dragon Isles Awaits"] = {
1224573,
},
["Estado de emoción - Danza"] = {
1224581,
1224641,
1224662,
1224668,
1224670,
1224671,
1224881,
1224915,
1231908,
1233023,
},
["[DNT] Deadly Lunge"] = {
1224582,
1224601,
},
["Bloqueo de fase"] = {
1224584,
1242978,
},
["Estrangulación de la Luz"] = {
1224603,
},
["Gafas de sol cosméticas de administrador"] = {
1224642,
},
["Cocinando"] = {
1224653,
1247077,
1252053,
1266827,
1300215,
},
["[DNT] Housing - On or Near Road"] = {
1224654,
},
["[DNT]9.0 Dungeon - Theater of Pain - Lich Boss - Door Visual - ML"] = {
1224655,
},
["Periódica de zergling"] = {
1224658,
1224660,
1224664,
},
["Pasiva de zergling"] = {
1224659,
1224661,
1224663,
},
["[DNT] Void Power T1 Stacker"] = {
1224683,
},
["[DNT] Void Power T0 Stacker"] = {
1224684,
},
["[DNT] Apply Void Power Tracking Buff - T1"] = {
1224685,
},
["<DNT> Summon"] = {
1224688,
1245887,
},
["[DNT] Refill Water Bucket"] = {
1224689,
},
["[DNT] Pour Water Bucket"] = {
1224691,
},
["Invocar dracohalcón de La Fuente del Sol"] = {
1224696,
1224705,
},
["Entrenar"] = {
1224699,
1224707,
},
["Medidor de respiración"] = {
1271620,
},
["[DNT] Carry Slop Bucket"] = {
1224710,
},
["[DNT] Carry Empty Water Bucket"] = {
1224711,
},
["Machaque purgante"] = {
1224719,
},
["Destrozamuros"] = {
1224720,
},
["[DNT] Tanner"] = {
1224725,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium"] = {
1224728,
},
["[DNT] Pour Slop Bucket"] = {
1224729,
},
["[DNT] Refill Slop Bucket"] = {
1224730,
},
["Núcleo protegido"] = {
1231234,
},
["[DNT] Fishkeeping"] = {
1224739,
},
["Dracohalcón de La Fuente del Sol"] = {
1224751,
},
["Esclavo del rey"] = {
1249240,
},
["Invocar agujero del Vacío"] = {
1224768,
1224772,
},
["[DNT] Holding Pitchfork"] = {
1224769,
1224770,
},
["Pescar en agujero del Vacío"] = {
1224771,
},
["Vórtice oceánico"] = {
1303632,
},
["Luz en espiral"] = {
1224774,
},
["[DNT] Berserker Collar"] = {
1224779,
},
["Marca de Invocar clon"] = {
1224786,
},
["Conquista"] = {
1224791,
1232503,
1233491,
},
["Vigilancia del rey-nexo"] = {
1224792,
1234816,
1234948,
1250899,
},
["Susurros del destino"] = {
1224823,
},
["Tomando comanda"] = {
1224805,
},
["Vencer"] = {
1224814,
1233492,
},
["Maintain Summon - Lor'themar [DNT] NOT USED"] = {
1224817,
},
["Maintain Summon - Lor'themar [DNT]"] = {
1224818,
1224819,
},
["Fragmento tocado por el Vacío"] = {
1224918,
},
["Crystallized[NOT USED]"] = {
1224861,
},
["¡Crítica de cinco estrellas!"] = {
1224863,
},
["Vinculado al destino"] = {
1245141,
},
["[DNT] Q01 - Stay Awhile RP Chat Bubble"] = {
1224869,
},
["Sigilo rompealmas"] = {
1225151,
},
["Carry Wood VFX [TEMP]"] = {
1224871,
1224873,
},
["Fingir muerte permanente (aturdir, imposible de rastrear, inmune, WADead06)"] = {
1224872,
},
["Phase Diving Puzzle - Start"] = {
1224875,
},
["Hierbas imbuidas de Luz"] = {
1224877,
},
["Hierbas primigenias"] = {
1224878,
},
["Hierbas salvajes"] = {
1224879,
},
["Hierbas del Vacío"] = {
1224880,
},
["Hojargenta imbuida de Luz"] = {
1224882,
},
["Flor de tranquilidad imbuida de Luz"] = {
1224883,
},
["Lirio de maná imbuido de Luz"] = {
1224884,
},
["Azerraíz imbuida de Luz"] = {
1224885,
},
["Sanguispino imbuido de Luz"] = {
1224886,
},
["Hojargenta primigenia"] = {
1224887,
},
["Flor de tranquilidad primigenia"] = {
1224888,
},
["Lirio de maná primigenio"] = {
1224889,
},
["Azerraíz primigenia"] = {
1224890,
},
["Sanguispino primigenio"] = {
1224891,
},
["Hojargenta salvaje"] = {
1224892,
},
["Flor de tranquilidad salvaje"] = {
1224893,
},
["Lirio de maná salvaje"] = {
1224894,
},
["Azerraíz salvaje"] = {
1224895,
},
["Sanguispino salvaje"] = {
1224896,
},
["Hojargenta ligada al Vacío"] = {
1224897,
},
["Flor de tranquilidad ligada al Vacío"] = {
1224898,
},
["Lirio de maná ligado al Vacío"] = {
1224899,
},
["Azerraíz ligada al Vacío"] = {
1224900,
},
["Sanguispino ligado al Vacío"] = {
1224901,
},
["Zona de supresión"] = {
1224992,
1250098,
1250105,
},
["Chopping Wood VFX [TEMP]"] = {
1224908,
1224909,
},
["Carry Crate [DNT]"] = {
1224912,
1253477,
},
["Sharpen Weapon [DNT]"] = {
1224914,
},
["[DNT] Umbric Struggling"] = {
1224954,
},
["[DNT] Torentia Wounded"] = {
1224955,
},
["[DNT] Carry Guts Bucket"] = {
1224956,
},
["[DNT] Carry Empty Bucket"] = {
1224958,
},
["[DNT] Severum Key Consume Override"] = {
1224966,
},
["Vuelo cósmico"] = {
1224969,
1224971,
},
["Café lujoso"] = {
1224976,
},
["Q11a - Quest Interaction Teleport Visual - Fragrant Dreaming Glory [DNT]"] = {
1224997,
},
["Fragmentos etéreos"] = {
1225054,
1225078,
},
["Esfuerzos heroicos"] = {
1225018,
},
["[DNT] Severum's Hunger"] = {
1225019,
1225021,
},
["Tributo"] = {
1225027,
1225035,
1225036,
1225037,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Exit"] = {
1225029,
},
["[DNT] Root Spell"] = {
1225071,
},
["[DNT] Feign Death"] = {
1225075,
1304089,
1308028,
},
["Reacción"] = {
1225095,
1225097,
1225105,
1225108,
1225141,
1241316,
1313819,
},
["Portal al Oasis"] = {
1225104,
},
["DNT  Podium Vehicle Rec"] = {
1225111,
},
["Mina de estasis"] = {
1225116,
1225136,
1225142,
},
["Guardian: Arator (DNT)"] = {
1225122,
1226344,
},
["Arator"] = {
1225123,
1226345,
},
["Sobrecargar hierba imbuida de Luz"] = {
1225128,
},
["[DNT] Exit Vehicle - Voluntary"] = {
1225129,
},
["[DNT] Exit Vehicle"] = {
1225134,
1253610,
},
["Sobrecargar hierba primigenia"] = {
1225137,
},
["Lanzamiento curativo"] = {
1225138,
},
["Sobrecargar hierba ligada al Vacío"] = {
1225144,
},
["Sobrecargar hierba salvaje"] = {
1225150,
},
["Pisar un vial"] = {
1225152,
},
["[DNT] AreaTrigger"] = {
1225158,
1285141,
1285471,
1294523,
1295979,
},
["[DNT] Vehicle Ejected AreaTrigger Check"] = {
1225161,
},
["Daga ceremonial"] = {
1225174,
},
["Repeatable Event - Dastardly Duos - Podium - bunny"] = {
1225165,
},
["[DNT] Res Spell"] = {
1225178,
},
["Cola de fénix thalassiano"] = {
1225182,
},
["Cimientos 6 repetibles completados"] = {
1225188,
},
["Cimientos 2 repetibles completados"] = {
1225189,
},
["Cimientos 3 repetibles completados"] = {
1225190,
},
["Cimientos 4 repetibles completados"] = {
1225191,
},
["Cimientos 1 repetibles completados"] = {
1225192,
},
["Ola de silencio"] = {
1244569,
1244570,
},
["Cimientos 5 repetibles completados"] = {
1225194,
},
["[DNT] Heal Injured Arathi"] = {
1225195,
},
["Cimientos 7 repetibles completados"] = {
1225197,
},
["[DNT] Player AreaTrigger"] = {
1225202,
},
["Terror a lo desconocido"] = {
1235815,
},
["Puerta de fase 3"] = {
1225224,
},
["Prey [DNT]"] = {
1225229,
1229225,
1231697,
},
["Vermipez"] = {
1225244,
},
["Enjambrista sin'dorei"] = {
1225245,
1225259,
},
["Cazador de sangre"] = {
1225246,
1225274,
},
["Tetra retorcido"] = {
1225247,
1225280,
},
["Pez de La Fuente del Sol"] = {
1225248,
1225278,
},
["Loa de la suerte"] = {
1225249,
1225284,
},
["Mero de los huecos"] = {
1225250,
1225267,
},
["Luminileta delicado"] = {
1225251,
1225281,
},
["Sabio de distorsión"] = {
1225252,
1225279,
1235208,
1235210,
},
["Lucio fungidermis"] = {
1225253,
1225276,
},
["Pez del Vacío nulo"] = {
1225254,
1225268,
},
["Pez espinoso centella"] = {
1225255,
1225272,
},
["Pez globo meneón"] = {
1225256,
},
["Pecicanto restaurado"] = {
1225257,
1225277,
},
["Pulpo ominoso"] = {
1225258,
1225273,
},
["Pececillo colaflora"] = {
1225260,
1225266,
},
["Sirenacentella"] = {
1225261,
1225271,
},
["Lebistes de vísceras"] = {
1225262,
1225275,
},
["Pecelince"] = {
1225263,
1225270,
},
["Trucha de Canción Eterna"] = {
1225264,
1225283,
},
["Cangrejo de las raíces"] = {
1225269,
},
["Vermipez Arcano"] = {
1225282,
},
["Cliente fiel"] = {
1225298,
1225299,
1225300,
},
["Comida rápida"] = {
1225301,
1225543,
},
["[DNT] Challenge Torentia Area Trigger"] = {
1225302,
},
["Repulsión de Carga del Vacío"] = {
1225307,
},
["Machaque galáctico"] = {
1225315,
1225316,
1225317,
1225319,
1226601,
1226602,
1226640,
1226647,
1226648,
1234824,
1236178,
1236184,
1236187,
1236199,
1236202,
1236203,
1236206,
1248128,
1248132,
1248210,
},
["[DNT] Webbed State"] = {
1225320,
},
["Bosque Canción Eterna"] = {
1225322,
},
["[DNT] Remove Web"] = {
1225324,
},
["Zul'Aman"] = {
1225335,
},
["Harandar"] = {
1225337,
},
["Pesca en Midnight"] = {
1225340,
},
["Cobre refulgente"] = {
1225343,
},
["Protección de Arator"] = {
1231211,
1238155,
1260770,
},
["Estaño umbrío"] = {
1225347,
},
["Plata brillante"] = {
1225348,
},
["Cobre refulgente rico"] = {
1225349,
},
["Veta de cobre refulgente"] = {
1225350,
},
["Cobre refulgente imbuido de Luz"] = {
1225351,
},
["Cobre refulgente ligado al Vacío"] = {
1225352,
},
["Cobre refulgente salvaje"] = {
1225353,
},
["Cobre refulgente primigenio"] = {
1225354,
},
["Plata brillante rica"] = {
1225355,
},
["[DNT] Beam Finished"] = {
1225356,
},
["Veta de plata brillante"] = {
1225357,
},
["Plata brillante imbuida de Luz"] = {
1225359,
},
["Plata brillante primigenia"] = {
1225361,
},
["Plata brillante ligada al Vacío"] = {
1225362,
},
["Plata brillante salvaje"] = {
1225363,
},
["Estaño umbrío rico"] = {
1225365,
},
["Veta de estaño umbrío"] = {
1225366,
},
["Estaño umbrío imbuido de Luz"] = {
1225367,
},
["Estaño umbrío salvaje"] = {
1225368,
},
["Estaño umbrío primigenio"] = {
1225369,
},
["Estaño umbrío ligado al Vacío"] = {
1225370,
},
["Telaraña apresadora"] = {
1225375,
},
["Proyección de proyector de sombras"] = {
1225380,
},
["Vigilia de Arator"] = {
1225383,
},
["Aura de activación de Arator"] = {
1225384,
},
["Recibiendo reparaciones"] = {
1225386,
},
["[DNT] Kill Arena Combatant"] = {
1225388,
},
["Exploit Area Trigger Damage"] = {
1225391,
},
["Sobrecargar depósito imbuido"] = {
1225392,
},
["Reclamar destino"] = {
1225404,
},
["Distorsión de fase"] = {
1227884,
1232527,
1232528,
1235068,
1242219,
1242221,
1242401,
1244116,
1247214,
1250559,
1251629,
1251834,
},
["Égida del destino"] = {
1225407,
1229040,
},
["Cancel Stun [DNT]"] = {
1225410,
},
["Follow Trail 01 (DNT)"] = {
1225421,
},
["Cancel Scene 01 (DNT)"] = {
1305203,
1310619,
},
["Prey Trail [DNT]"] = {
1225424,
},
["Guardian: Orweyna (DNT)"] = {
1225426,
1225608,
},
["Orweyna"] = {
1225427,
1225606,
1226320,
},
["Start Q08 (DNT)"] = {
1225431,
},
["Boss Skirt Knockback Visual"] = {
1225437,
},
["Repulsión de esquive de jefe"] = {
1225441,
},
["RP Chat Bubble on Alleria [DNT]"] = {
1225463,
},
["Fuego Sagrado ardiente"] = {
1225466,
1265839,
},
["[DNT] Create Note"] = {
1225480,
},
["[DNT] Summon Rats"] = {
1225507,
1227134,
},
["Cosmetic - Sleep"] = {
1225513,
},
["Interactuar (invocar halcón zancudo listo para montar)"] = {
1225514,
},
["[DNT] Gallagio Loyalty Rewards Renown Unlock"] = {
1225515,
},
["Experimentación temeraria"] = {
1225518,
},
["<DNT> Mark Optionals Complete"] = {
1225528,
},
["<DNT> Wrong Choice"] = {
1225531,
},
["[DNT] Cosmetic Fire Ghost"] = {
1225532,
1268812,
},
["La piedad de la Luz"] = {
1225535,
},
["<DNT> Take Increased Damage from Caster"] = {
1225539,
},
["Consumir tótem de Nalorakk"] = {
1225541,
},
["Furia de Nalorakk"] = {
1225545,
},
["Ayuda de los loa"] = {
1225549,
1226000,
1226011,
},
["[DNT] TLS: Betrayal"] = {
1225552,
},
["[DNT] TLS: Betrayal - Delay"] = {
1225553,
},
["En efectivo"] = {
1225559,
},
["Abeja botánica en la cabeza"] = {
1225564,
},
["Vacío cercenado"] = {
1225570,
},
["Camino de la visión"] = {
1225572,
1233096,
1233432,
1233433,
1246035,
1246089,
1246139,
1248617,
1251530,
1251777,
1264436,
1264438,
1264606,
},
["Don de Aln'hara"] = {
1225578,
1225579,
1225664,
1238438,
1238445,
},
["Convocación de almas"] = {
1225582,
},
["Imagen de cuerpo"] = {
1225585,
1264625,
},
["Cast After Teleport Broker VFX [DNT]"] = {
1225588,
},
["Marcador de columna A"] = {
1225594,
},
["11.2 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1225597,
},
["Pescador del abismo"] = {
1253064,
1256189,
1281946,
1294525,
1294534,
},
["Desaparición de cuerpo"] = {
1225599,
1233095,
1264612,
},
["Maintain Summon - Arator [DNT]"] = {
1225602,
1225604,
1227112,
1254253,
1254254,
},
["Medidor de respiración - Pérdida pasiva"] = {
1225603,
},
["Medidor de respiración - 0%"] = {
1225610,
},
["[DNT] Slash Combo One - Range Check"] = {
1225612,
},
["Haz de ventilación"] = {
1233186,
},
["Diver - CANCEL ALL"] = {
1225614,
},
["Convergencia de fuego de alma"] = {
1225623,
1235120,
},
["Mundo crepuscular"] = {
1225634,
},
["Pyre Visual"] = {
1225637,
1225661,
1225746,
1225747,
1225749,
},
["Oscuridad del soberano"] = {
1225642,
},
["Destrozo enfurecido"] = {
1225673,
},
["Prohibición"] = {
1225675,
},
["Ruutani"] = {
1225678,
},
["[DNT] Area - Eversong Woods - Summon Orweyna"] = {
1225680,
},
["Marcador de columna B"] = {
1225682,
},
["Active A1 [DNT]"] = {
1225683,
},
["[DNT]Savage Mauling"] = {
1225685,
},
["Marcador de columna C"] = {
1225686,
},
["Marcador de columna D"] = {
1225687,
},
["Marcador de columna E"] = {
1225688,
},
["Marcador de columna F"] = {
1225689,
},
["Active A2 [DNT]"] = {
1225691,
},
["Desencadenando"] = {
1225692,
1287647,
1292525,
1292543,
},
["Cancel Everything and Active Puzzle Auras [DNT]"] = {
1225697,
1291175,
},
["[DNT] BOSS 01 Aura"] = {
1225703,
1301815,
},
["Kill Credit - Match A [DNT]"] = {
1225705,
1225706,
},
["Active B1 [DNT]"] = {
1225708,
},
["Active B2 [DNT]"] = {
1225709,
},
["Kill Credit - Match B [DNT]"] = {
1225710,
1225711,
},
["Active C1 [DNT]"] = {
1225713,
},
["Active D1 [DNT]"] = {
1225714,
},
["Send Event and Clean Up [DNT]"] = {
1225715,
1225727,
1225729,
1225730,
1225733,
1225801,
1225803,
1225805,
},
["[DNT] Slash Combo Two  - Range Check"] = {
1225716,
1225717,
},
["Perplejo temporalmente"] = {
1225718,
},
["Kill Credit - Match C [DNT]"] = {
1225723,
1225731,
},
["Kill Credit - Match D [DNT]"] = {
1225724,
1225732,
},
["Active D2 [DNT]"] = {
1225725,
},
["Active C2 [DNT]"] = {
1225726,
},
["[DNT] Deer Sleep + Create Advert channel"] = {
1225735,
},
["[DNT] Carry Empty Slop Bucket"] = {
1225737,
},
["[DNT] Turtle Sleep + Create Advert channel"] = {
1225739,
},
["[DNT] Discharge"] = {
1225741,
},
["Comenzar buceo"] = {
1225742,
1225743,
1256208,
},
["Teletransporte de vuelta a zona de juego [prototipo]"] = {
1225748,
},
["Abrir el Ojo de Sethraliss"] = {
1225750,
1310696,
1310700,
1310701,
},
["[DNT] Material Node - Spawn Visual"] = {
1225751,
1242445,
1242682,
1243515,
1252073,
},
["Motor: Velocidad de crucero"] = {
1225753,
},
["[DNT] Player Close Ping"] = {
1225755,
},
["Desuello: desaparición de marcado"] = {
1225757,
},
["[DNT] Delete Neighborhood Charter"] = {
1225765,
},
["Invocación de chihuahua - Establecer aspecto"] = {
1225768,
},
["Enclave de las Sombras"] = {
1225793,
},
["[DNT] Random Void Beam Periodic"] = {
1225797,
},
["Accessibility Vehicle [DNT]"] = {
1225800,
},
["Placeholder Scrolling Text RTC"] = {
1225804,
1294190,
},
["Reembolso"] = {
1225809,
},
["Update Phase Shift and Update Interaction [DNT]"] = {
1225812,
},
["Potenciar ojo"] = {
1225813,
},
["Clue Missile [DNT]"] = {
1225814,
},
["Sobrecargar depósitos primigenios"] = {
1225817,
},
["Sobrecargar depósitos imbuidos de Luz"] = {
1225818,
},
["Sobrecargar depósitos salvajes"] = {
1225819,
},
["Sobrecargar depósitos ligados al Vacío"] = {
1225820,
},
["Kill Credit - puzzle solved [DNT]"] = {
1225824,
},
["[DNT] Stay A while - AVL Begin"] = {
1225833,
},
["Poción de invulnerabilidad"] = {
1296728,
1331903,
},
["Sensación de tirón"] = {
1225844,
},
["[DNT] Hologram Aura - Transform - Crypt Lord"] = {
1225847,
},
["[DNT] Hologram Aura - Transform - Evolved"] = {
1225849,
},
["[DNT] Hologram Aura - Transform - Thaed"] = {
1225850,
},
["[DNT] Hologram Aura - Transform - Mylton"] = {
1225851,
},
["[DNT] Scale Down"] = {
1225854,
},
["[DNT] Cover Spell - Object"] = {
1225861,
},
["[DNT] Cover Spell - Hologram"] = {
1225862,
},
["Create Conversation + Send Game Event [DNT]"] = {
1225868,
1227568,
1227623,
},
["[DNT] Phase Transition Darkness"] = {
1225872,
},
["Disfraz de múrloc morado"] = {
1225877,
},
["[DNT] Hologram Aura - Transform - Crypt Lord - Despawn"] = {
1225882,
},
["Disfraz de zorro rojo"] = {
1225884,
},
["[DNT] Hologram Aura - Transform - Evolved - Despawn"] = {
1225885,
},
["Disfraz de tiburón azul"] = {
1225888,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn"] = {
1225890,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn - Impact"] = {
1225891,
},
["[DNT] Phase Transition Meteor"] = {
1225893,
1225905,
},
["Erradicar a los débiles"] = {
1225895,
1277402,
},
["Escamas templadas por el Vacío"] = {
1225897,
},
["Cuero templado por el Vacío"] = {
1225901,
},
["Pellejo templado por el Vacío"] = {
1225902,
},
["Blindaje templado por el Vacío"] = {
1225903,
},
["Pellejo delicado templado por el Vacío"] = {
1225908,
},
["[DNT] Challenge Mode"] = {
1225909,
1225910,
},
["[DNT] Cancel Challenge Mode"] = {
1225912,
1225913,
},
["[DNT] Give Challenge Mode Credit"] = {
1225915,
1225916,
},
["Tecnomancia Arcana"] = {
1225918,
},
["[DNT] 12.0 Z4 - Local 01 - Matrean eats meat (DAS)"] = {
1225936,
},
["Batería vacía"] = {
1225937,
1225973,
},
["Difusor de flor de Luz"] = {
1225939,
},
["Difusor primigenio"] = {
1225940,
},
["Difusor salvaje"] = {
1225941,
},
["Difusor de Vacío"] = {
1225942,
},
["Cebo de Canción Eterna majestuoso"] = {
1225943,
},
["Cebo de Zul'Aman majestuoso"] = {
1225944,
},
["Cebo de Harandar majestuoso"] = {
1225945,
},
["Cebo de la Tormenta del Vacío majestuoso"] = {
1225946,
},
["Inicio de misión: Canción Eterna"] = {
1225947,
},
["Cebo de gran bestia"] = {
1225948,
},
["Cólera de rectitud"] = {
1225949,
1253060,
},
["Transportar batería"] = {
1225953,
1225986,
1225991,
1225993,
1225997,
1225998,
1226003,
1226036,
1226050,
},
["Inicio de misión: Zul'Aman"] = {
1225957,
},
["Inicio de misión: Harandar"] = {
1225958,
},
["Inicio de misión: Tormenta del Vacío"] = {
1225963,
},
["Inicio de misión: Arator"] = {
1225964,
},
["Traslado arqueado"] = {
1225966,
},
["[DNT] Teleport: Dalaran"] = {
1225977,
},
["Camuflaje de Halazzi"] = {
1225999,
},
["Golpe mataestrellas"] = {
1226018,
1226024,
1226025,
1226347,
1226442,
1249037,
},
["[DNT] Face Terminas"] = {
1226020,
},
["[DNT] Summon Swiftsting"] = {
1226043,
},
["[DNT] Entry - Player Choice, Basic Run"] = {
1226047,
1242575,
1242683,
1243529,
1294022,
},
["[DNT] Entry - Player Choice, Abundant Run"] = {
1226049,
1242577,
1242684,
1243530,
},
["[DNT] Entry - Player Choice"] = {
1226051,
1242579,
1242685,
1243527,
},
["Eliminar rayas enlazadas"] = {
1226052,
1226054,
},
["[DNT] Entry - Player Choice, Door Open"] = {
1226056,
1242573,
1242686,
1243528,
},
["[DNT] Phase Transition Begin - Teleport"] = {
1226059,
},
["Nódulo de septaria"] = {
1226062,
},
["Depósitos ricos"] = {
1226065,
},
["Depósitos de vetas"] = {
1226066,
},
["Invite Menu [DNT]"] = {
1226067,
},
["Depósitos imbuidos de Luz"] = {
1226068,
},
["Depósitos salvajes"] = {
1226069,
},
["Depósitos primigenios"] = {
1226070,
},
["Depósitos ligados al Vacío"] = {
1226072,
},
["Nexo de cristal volátil"] = {
1226088,
},
["Nexo de cristal"] = {
1226089,
},
["[DNT] Fire: Medium"] = {
1226094,
},
["[DNT] Fire: BIG"] = {
1226099,
},
["[DNT] Fire: HUGE"] = {
1226100,
},
["Void Empowerment Beam [DNT]"] = {
1226102,
},
["Don de Sethraliss"] = {
1226131,
},
["Send Event, conditioned [DNT] TO DEPRECATE"] = {
1226142,
1226374,
1227601,
1227611,
1227613,
},
["Activar recolector"] = {
1226152,
1231570,
},
["Reiniciar recolector y Forja de Maná"] = {
1226153,
1252435,
1254780,
},
["[DNT] Berserker Faction Override"] = {
1226155,
},
["[DNT] AOE Taunt - Periodic"] = {
1226156,
},
["Cebo de loa de la suerte"] = {
1235312,
},
["Resguardo de pescador Amani"] = {
1237920,
},
["Cebo de cazador de sangre"] = {
1226160,
},
["[DNT] Torentia Key Consume Override"] = {
1226162,
},
["Maintain Summon - Halduron [DNT]"] = {
1226163,
1226164,
},
["Raciones de errante"] = {
1226166,
},
["Mezcla quel'dorei"] = {
1226168,
},
["Festín floreciente"] = {
1226169,
1237104,
},
["Bento de campeón"] = {
1226170,
},
["Asado real"] = {
1226171,
},
["Cazador de sangre estofado"] = {
1226172,
},
["Calamares carmesíes"] = {
1226173,
},
["Tetra ahumado sabroso"] = {
1226174,
},
["Celebración de Harandar"] = {
1226175,
},
["Cangrejo de las raíces con mantequilla"] = {
1226176,
},
["Pinchos relumbrantes"] = {
1226177,
},
["Plato de horror al Vacío"] = {
1226178,
},
["Luminileta abrasado por el sol"] = {
1226179,
},
["Rollos de pescado besados por el Vacío"] = {
1226180,
},
["Alitas de sabio de distorsión"] = {
1226181,
},
["Filete rozado por la vileza"] = {
1226182,
},
["Chuletas Arcanas"] = {
1226183,
},
["Mezcla de pescador crepuscular"] = {
1226184,
},
["Filete Piroarcano"] = {
1226185,
},
["Colas de sabio"] = {
1226186,
},
["Colaflora frito"] = {
1226187,
},
["Budin de Canción Eterna"] = {
1226188,
},
["Delicia de La Fuente del Sol"] = {
1226189,
},
["Higos bayavil"] = {
1226190,
},
["Cena al calor del hogar"] = {
1226191,
},
["Chuletas envueltas en cardos de sangre"] = {
1226192,
},
["Té de lirio de maná"] = {
1226193,
},
["Té de sanguispino"] = {
1226195,
},
["Té de flor de tranquilidad"] = {
1226196,
},
["Té de azerraíz"] = {
1226197,
},
["Pinchos de floración"] = {
1226198,
},
["Estofado imbuido de maná"] = {
1226199,
},
["Galletas especiadas"] = {
1226200,
},
["Plato combinado de Lunargenta"] = {
1226201,
},
["Mezcla de batidor"] = {
1226202,
},
["Bocadillo rápido"] = {
1226203,
},
["Aperitivo portátil"] = {
1226204,
},
["Hojas de infinidad"] = {
1226216,
1227671,
1227672,
1227675,
1258746,
},
["Runas de Despertar"] = {
1226222,
1226231,
1226233,
1226249,
},
["¡Capturar!"] = {
1226225,
1271084,
},
["Inyector cósmico"] = {
1226232,
1242255,
1242261,
1258761,
},
["Invocar bestia majestuosa de Canción Eterna"] = {
1226234,
},
["Invocar bestia majestuosa de Zul'Aman"] = {
1226235,
},
["Invocar bestia majestuosa de Harandar"] = {
1226236,
},
["Invocar bestia majestuosa de la Tormenta del Vacío"] = {
1226237,
},
["Invocar gran bestia"] = {
1226238,
},
["<DNT> Conversation 1 Kill Credit"] = {
1226239,
},
["<DNT> Conversation 2 Kill Credit"] = {
1226240,
},
["<DNT> Conversation 3 Kill Credit"] = {
1226241,
},
["Recién envuelto"] = {
1226266,
},
["Port to Staging Area (visual on self)"] = {
1226268,
},
["Play RTC: ETV [DNT]"] = {
1226271,
1239539,
},
["Play RTC: LTV [DNT]"] = {
1226273,
1239612,
},
["Play RTC: DTV [DNT]"] = {
1226274,
},
["[DNT] Force Amani Faction - Hostile"] = {
1226275,
},
["[DNT] Phase Transition Begin - Screen Fade -> Teleport"] = {
1226279,
},
["[DNT] Cosmetic - Amani Wagon Beast Reigns"] = {
1226283,
1256041,
1269207,
},
["Orden espantosa"] = {
1226285,
1226287,
},
["Entrar en portal"] = {
1226293,
1226639,
1226642,
1226702,
1226706,
1226708,
},
["Ladrido de invocación"] = {
1226301,
1226302,
1226329,
},
["Consumidor"] = {
1226299,
},
["Atadura de infusión"] = {
1226312,
1226314,
1226315,
1230505,
1237173,
1237891,
1238923,
1239800,
},
["Arco largo de fibra abisal"] = {
1226316,
1242279,
1242281,
1258844,
},
["Seda viviente"] = {
1226318,
1226322,
},
["Wave Event: Orweyna (DNT)"] = {
1226319,
},
["Icor Arcano"] = {
1226321,
1235797,
1245318,
},
["Cancel Summon (DNT)"] = {
1226325,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms (DAS)"] = {
1226327,
},
["Ping Summons (DNT)"] = {
1226332,
},
["Armonización titánica"] = {
1226333,
1226348,
},
["Bastón de desintegración"] = {
1226342,
1227632,
1227636,
1258836,
},
["Cercenador de distorsión"] = {
1226351,
1241326,
1241328,
1241335,
1241341,
1258935,
},
["Cicatriz Crepuscular"] = {
1226362,
},
["[DNT] Create Arena"] = {
1226370,
},
["Tether Break Trigger [DNT]"] = {
1226376,
},
["(DNT) Kill Credit"] = {
1226382,
},
["Recolector activado"] = {
1226386,
},
["Electrocución errante"] = {
1226389,
1239139,
1244109,
},
["Ráfaga de sobreinfusión"] = {
1236759,
1248318,
1250175,
},
["Magister - Common A [DNT]"] = {
1226397,
},
["[DNT]Cancel Astral Timepiece Aura"] = {
1226411,
},
["Afectado por Quiebraestrellas"] = {
1226413,
1226417,
1226418,
},
["[DNT] Hover Cosmetic"] = {
1226425,
},
["Energy Controller 1 [DNT]"] = {
1226428,
},
["Ruptura de la nada"] = {
1226441,
1226443,
},
["Égida resonante"] = {
1226445,
},
["Aspecto de escamas"] = {
1226448,
},
["Aspecto de colmillos"] = {
1226450,
},
["Potenciación maléfica"] = {
1226469,
},
["Reunión de almas"] = {
1226478,
1235769,
1243479,
1245957,
},
["Fragmento de naaru"] = {
1226494,
},
["[DNT] Void Teleport In"] = {
1226506,
1266670,
},
["Zona potenciada Sagrada"] = {
1226512,
},
["Minas Reptaterra"] = {
1226516,
1226573,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Enable"] = {
1226535,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Disable"] = {
1226536,
},
["Ocultar ubicación"] = {
1226541,
},
["Foso del Pavor"] = {
1226542,
1226579,
},
["Brecha Deslizante"] = {
1226543,
1226577,
},
["Espiral Serpenteante"] = {
1226544,
1226583,
},
["Infrastillo"] = {
1226545,
1226570,
},
["Capricho Fúngico"] = {
1226546,
1226571,
},
["Caverna del Micomante"] = {
1226547,
1226575,
},
["Reposo de Kriegval"] = {
1226548,
1226572,
},
["Estación de Bombeo"] = {
1226549,
1226578,
},
["Tak-Rethan"] = {
1226551,
1226582,
},
["Sagrario del Ocaso"] = {
1226552,
1226568,
},
["Canal Callejero"] = {
1226553,
1226588,
},
["Excavación 9"] = {
1226555,
1226584,
},
["Esconderse en la hierba"] = {
1226556,
},
["Asalto Archivístico"] = {
1226558,
1226599,
},
["Modo de foto etérea"] = {
1226559,
},
["SELFI etérea"] = {
1226561,
},
["Escondido en la hierba"] = {
1226564,
},
["Cancel Aura: Phase Diving"] = {
1226581,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q6 Complete"] = {
1226592,
},
["[DNT] Cosmetic Channel"] = {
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
["Ojo vigilante"] = {
1226600,
1256692,
1256705,
1256779,
1257092,
1257356,
1259636,
1271580,
1271608,
1271609,
1271611,
1271612,
1282243,
1286027,
},
["Nube de humo shul'ka"] = {
1226604,
},
["Detector de reacción"] = {
1226622,
},
["Mirando hacia la canalización"] = {
1226628,
},
["Fragmento cósmico"] = {
1226656,
},
["[DNT] Tracking Data Flag: G-99 Breakneck Upgrade"] = {
1226661,
},
["Salsa picante del Incontinental"] = {
1226665,
1226667,
1226668,
},
["Desfibriladores de los cárteles"] = {
1226675,
1226677,
1226678,
1226679,
1235399,
1235400,
},
["Create Rewards Card [DNT]"] = {
1226681,
},
["En las llamas"] = {
1226693,
1267045,
},
["[DNT] Boss Jump"] = {
1226698,
1226707,
},
["Anti-gravity Area Trigger (DNT)"] = {
1226704,
},
["Mantener La Fuente del Sol"] = {
1226712,
1226715,
1235787,
1235788,
1243066,
1245717,
1245732,
1264510,
1264511,
1264542,
},
["Invocar a Brillotallo"] = {
1226714,
},
["Misil de Sombra periódico"] = {
1226717,
},
["[DNT] Void Bait Boss Emote"] = {
1226723,
},
["Anulación Arcana"] = {
1242151,
},
["[DNT] Lock Conversation Ping"] = {
1226732,
},
["Guardián de portal"] = {
1226733,
},
["Escriba de almas - Muerta"] = {
1226736,
},
["Colapso de portal"] = {
1226742,
1226744,
1226786,
1226838,
1226861,
1226863,
1226866,
1226870,
},
["[DNT] Exit Vehicle - Involuntary"] = {
1226748,
},
["Calor de la llama"] = {
1226753,
},
["Eventos repetibles - Dúos despiadados - Cofre de recompensa - Ya abierto"] = {
1226759,
},
["Evento repetible - Dúos despiadados - Teletransporte a campamento - Desde la cúpula (indicador)"] = {
1226767,
},
["[DNT] Summon Blood Elf"] = {
1226769,
1226773,
},
["[DNT] Plunderstorm Mainline Power Push Loot"] = {
1226770,
1226960,
1227135,
},
["<DNT> Play RTC"] = {
1226772,
1278121,
},
["¡Huyendo!"] = {
1226776,
1255678,
1255681,
},
["Mirada titánica"] = {
1226777,
},
["[DNT] Pet Detection"] = {
1226784,
},
["Tocado por la falla"] = {
1226790,
1226937,
},
["[Do not use]Astral Infusion Burst"] = {
1226817,
1228441,
},
["Resguardo de Wey'nan"] = {
1226822,
1226835,
1226987,
1228028,
},
["[DNT] End Q02a"] = {
1226828,
},
["Fragmentos de gemas"] = {
1226831,
},
["Melodía de luto"] = {
1226839,
},
["Maniatado"] = {
1226840,
},
["Repeatable Event - Dastardly Duos - Rideable Vehicle - UNUSED"] = {
1226847,
},
["Evento repetible - Dúos despiadados - Vehículo conducible - Conducir (Llave maestra)"] = {
1226860,
},
["Tormenta Geoarcana primigenia"] = {
1226862,
1226867,
1226875,
1226876,
1226908,
1230115,
},
["Por la Esperanza de la Luz"] = {
1226872,
1226873,
},
["Private Conversation, conditioned [DNT]"] = {
1226880,
1266049,
},
["[DNT] In Scrying Area"] = {
1226885,
},
["[DNT] Leaving Scrying Area - Warning"] = {
1226886,
},
["Magia débil"] = {
1226887,
},
["[DNT] Leaving Scrying Area - Cancel Aura"] = {
1226888,
},
["[DNT] Leaving Scrying Area - Wrapper"] = {
1226889,
},
["Cubo de seda"] = {
1226900,
},
["Corte de cosecha"] = {
1226903,
},
["Send Event - Quests Accepted"] = {
1226904,
},
["Espacio Desvinculado"] = {
1226906,
},
["Trituración dimensional"] = {
1226909,
1227005,
},
["Contenedor lleno de seda"] = {
1226911,
},
["Magister - Common B [DNT]"] = {
1226920,
},
["Magister - Uncommon [DNT]"] = {
1226921,
},
["Magister - Rare [DNT]"] = {
1226922,
},
["Magister - Epic [DNT]"] = {
1226923,
},
["Transferencia de nivel 1+"] = {
1226925,
},
["Transferencia de nivel 2+"] = {
1226926,
},
["Transferencia de nivel 3+"] = {
1226927,
},
["Transferencia de nivel 4+"] = {
1226928,
},
["Transferencia de nivel 5+"] = {
1226929,
},
["Transferencia de nivel 6+"] = {
1226930,
},
["Transferencia de nivel 7+"] = {
1226932,
},
["Transferencia de nivel 8+"] = {
1226933,
},
["Transferencia de nivel 9+"] = {
1226934,
},
["Transferencia de nivel 10+"] = {
1226935,
},
["Transferencia de nivel 11+"] = {
1226936,
},
["Reacción del polvo de Aln"] = {
1226939,
},
["Leyendas perdidas - Volver a aceptar"] = {
1226940,
},
["<En fase al combate>"] = {
1226944,
},
["Locura ciega"] = {
1226946,
},
["<DNT> Channel Beam"] = {
1226953,
},
["<DNT> Play ARTC"] = {
1226966,
},
["Conversation: Setup [DNT]"] = {
1226980,
1277273,
},
["Bajo el manto de la oscuridad"] = {
1226995,
},
["Detener a la Cruzada"] = {
1227000,
1227004,
},
["[DNT] Q02ab Accept Event"] = {
1227002,
},
["Luz de Liadrin"] = {
1227007,
1227009,
},
["Freno del Vacío"] = {
1227026,
},
["Invocar freno"] = {
1227028,
},
["Shul'ka Event [DNT]"] = {
1227034,
},
["Emboscada de hoja del Vacío"] = {
1227048,
1227049,
1227050,
1248979,
},
["Cosmetic - Explosion [DNT]"] = {
1227053,
},
["Manifestation Beam [DNT]"] = {
1227054,
},
["Crujiente"] = {
1227061,
},
["Cubierto de Vacío"] = {
1227065,
1232179,
},
["[DNT] Devourer Vortex"] = {
1227068,
},
["Cubierto de yema"] = {
1227069,
},
["Acompañado por Zul'jarra"] = {
1227071,
},
["Podio de ganador, puntuación máxima"] = {
1227073,
},
["Da la talla: Nivel de objeto promedio"] = {
1227074,
},
["<DNT> Zul'jarra Summon"] = {
1227075,
},
["Nacido del Vacío"] = {
1227078,
},
["[DNT] Cancel Sea's Bounty Aura"] = {
1227083,
},
["<DNT> Summon Zul'jarra"] = {
1227089,
},
["<DNT> Summon Zul'jin"] = {
1227090,
},
["<DNT> Summon Liadrin"] = {
1227091,
},
["<DNT> Followers"] = {
1227092,
},
["Lanzando desde el cuaderno saqueado"] = {
1227100,
},
["Corromper esencia"] = {
1227102,
1255438,
},
["12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Doodad Spell Visual (DAS)"] = {
1227103,
},
["[DNT] Ride Through Maisara"] = {
1227104,
1227106,
1227116,
1227125,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger (Hufton)"] = {
1227105,
},
["Bendición de Halazzi"] = {
1227122,
1235249,
1235499,
1250998,
},
["Oleada aviesa"] = {
1227226,
1227227,
},
["Incremento de evento de piedra rúnica"] = {
1227143,
1233493,
1233593,
1238805,
1240398,
},
["En tu vecindario"] = {
1227147,
},
["Cebo del Vacío"] = {
1235967,
},
["Fuego justo"] = {
1248715,
1307449,
1320624,
1320642,
},
["Escuchando a escondidas"] = {
1227171,
1227199,
},
["[DNT] Void Tug of War"] = {
1227173,
},
["[DNT] Summon voidspawn"] = {
1227195,
},
["Colisión cósmica"] = {
1227264,
},
["Escudo de Senn"] = {
1227208,
1232974,
},
["Portal al centro Amani"] = {
1227213,
},
["Agitación voraz"] = {
1227221,
1227224,
1227225,
1227233,
},
["[DNT] Boss Spawn in Visual"] = {
1227222,
},
["[DNT] Despawn RP Clone"] = {
1227230,
},
["Escudo de Bellamy"] = {
1227243,
},
["Líder"] = {
1227246,
},
["Paso de fase"] = {
1227250,
},
["Proyección mágica"] = {
1227253,
},
["[DNT] Restart Quest"] = {
1227255,
1227260,
},
["Hebra perforadora"] = {
1227263,
1227265,
1237212,
1237907,
1245602,
},
["Aniquilación de deshilachado de alma"] = {
1227276,
1227279,
},
["Infusión Arcanorrúnica"] = {
1227285,
},
["Escudo de Faol"] = {
1227287,
1232975,
},
["Evento repetible - Dúos despiadados - Foco inclinado"] = {
1227307,
},
["Fase 4"] = {
1227318,
1239420,
},
["Sol quebrado de fase 4"] = {
1227320,
},
["Arcane Projector - Aura Required [DNT]"] = {
1227321,
},
["Proyector Arcano"] = {
1227322,
1227324,
},
["Recolector desactivado"] = {
1227323,
},
["Arcane Projector - Cancel Everything [DNT]"] = {
1227325,
},
["Recolector energizado"] = {
1227332,
},
["Rayo frenético"] = {
1227344,
},
["Cataclismo astral"] = {
1227347,
1237131,
1237134,
},
["Invocar a Leona Zancadaoscura"] = {
1227356,
1227357,
1258569,
1258570,
1261656,
1261657,
},
["Campo de fuego"] = {
1227363,
1227366,
},
["Conchadestrozo"] = {
1227367,
},
["Revestimiento de cristal"] = {
1227378,
},
["En combate"] = {
1227387,
1227391,
1250104,
1250206,
1251217,
1251218,
1293105,
},
["[DNT] Summon Rare - Camp 002 - Rare 001"] = {
1227389,
},
["[DNT] Summon Rare - Camp 004 - Rare 002"] = {
1227396,
},
["Teletransporte de fase 1"] = {
1227398,
},
["[DNT] Stack of aura visual"] = {
1227399,
1227402,
1227403,
1227404,
1227405,
},
["Reiniciar Provocar"] = {
1227407,
},
["[DNT] Summon Rare - Camp 007 - Rare 002"] = {
1227408,
},
["Gossip Ping [DNT]"] = {
1227411,
},
["Zap Filter [DNT]"] = {
1227412,
},
["Potenciación de huida"] = {
1235627,
1235629,
},
["Disruptor Arcano"] = {
1227414,
1227535,
1227537,
},
["[DNT] Summon Rare - Camp 021 - Rare 002"] = {
1227415,
},
["[DNT] Summon Rare - Camp 023 - Rare 002"] = {
1227418,
},
["[DNT] Summon Rare - Camp 024 - Rare 002"] = {
1227419,
},
["Presencia hambrienta"] = {
1227420,
1251978,
},
["Mirada desde arriba"] = {
1227422,
1277434,
},
["[DNT] Xal'atath Dissolve In"] = {
1227424,
},
["[DNT] Xal'atath Dissolve Out"] = {
1227425,
1257596,
},
["Muerte desde arriba"] = {
1227426,
1227430,
1250732,
1253310,
1277696,
},
["Rastreador de runa de Despertar"] = {
1227428,
},
["Summon the Haranir [DNT]"] = {
1227445,
},
["Summon Shul'ka [DNT]"] = {
1227446,
},
["Summon Orweyna [DNT]"] = {
1227447,
},
["[DNT] Cosmetic - Invisible Channel (Always Face Target)"] = {
1227449,
},
["Dispensador de runas destartalado"] = {
1227451,
},
["¡Grandes ganancias!"] = {
1227453,
},
["¡Gana a lo grande!"] = {
1227454,
},
["¡Grandes pérdidas!"] = {
1227456,
},
["Transformación lacerante"] = {
1227461,
},
["Salto lacerante"] = {
1227465,
1227467,
},
["Evento repetible - Dúos despiadados - Desmontar tanque de fuegos artificiales"] = {
1227473,
},
["11.2 Faction Feature - Set Level and Gear Level Boss Whisper Warning [DNT]"] = {
1227474,
},
["Ritual del despertar"] = {
1227477,
1227479,
1227668,
1289683,
1295124,
},
["Tornado de Vacío"] = {
1227482,
},
["Elaborando elixir"] = {
1227497,
1232845,
1304120,
},
["Play RTC: Shaladrassil Overrun [DNT]"] = {
1227505,
},
["Play RTC: Haranir Elders Refuse [DNT]"] = {
1227507,
},
["Feromonas potenciadoras"] = {
1227511,
},
["Llevando madera de Luz"] = {
1227519,
},
["Pinchos de Shul'ka"] = {
1227521,
},
["Intervención de Amarakk"] = {
1227523,
1227525,
},
["[DNT] Arcane Zap"] = {
1227526,
1227545,
},
["RP (DNT)"] = {
1227527,
},
["12.0 Delves - Eversong01 - Escape Rope: 2. Teleport (Hufton)"] = {
1227531,
},
["12.0 Delves - Eversong01 - Escape Rope: 1. Prompt (Hufton)"] = {
1227532,
},
["Muerte en el aire"] = {
1227533,
1275631,
},
["Invocación de atacante de ring de batalla"] = {
1227536,
},
["Jabalina de madera de Luz"] = {
1227538,
1227539,
1227588,
},
["[DNT] Arcane Ritual"] = {
1227544,
},
["Salto con carga"] = {
1227547,
1255192,
},
["Cosmos devorador"] = {
1227555,
1227556,
1227559,
1238865,
1261387,
1261388,
},
["Escarcha marchitadora"] = {
1227560,
},
["Evento repetible - Dúos despiadados - Juguete - Estandarte - En cúpula - Amenaza"] = {
1227561,
},
["Ira inflexible"] = {
1227563,
},
["Llevar cajón de los nagas (nadar)"] = {
1227569,
},
["Montando guardia"] = {
1227570,
1227625,
},
["Pisotón de plantas"] = {
1227577,
},
["Golpes de gema"] = {
1227582,
},
["Golpe de gema"] = {
1227586,
},
["Aullido del invierno"] = {
1227587,
},
["Play Camera Grab Scene (DNT)"] = {
1227592,
1247673,
1248494,
1251459,
1261105,
1263375,
1282948,
1284011,
1285590,
1290387,
1290403,
1296181,
1296186,
1302233,
},
["Play Timeline Scene (DNT)"] = {
1227593,
1235029,
1236995,
1237116,
1239499,
1239660,
1240327,
1242625,
1246380,
1250090,
1253626,
1277832,
1282853,
1283588,
1283782,
1285653,
1286062,
1286065,
1288669,
1288670,
1288882,
1292013,
1292835,
1298771,
1306210,
1306271,
1306309,
1308080,
1311088,
1317697,
1320989,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Score (on player)"] = {
1227597,
},
["Conjunción entrópica repartediversión"] = {
1227604,
},
["Energy Bar [DNT]"] = {
1227605,
1309059,
},
["Endurecedor abisal repartediversión"] = {
1227607,
},
["[DNT] Kill Credit - Javelin Sharpened"] = {
1227614,
},
["[DNT] Legendary Cloak Talent Config"] = {
1227617,
},
["Repeatable Event - Dastardly Duos - Grant Credit - Win"] = {
1227620,
},
["[DNT] Exclude Summon"] = {
1227634,
},
["Ahuyentar halcón zancudo"] = {
1227643,
1233791,
},
["Cosmetic - Small Explosion [DNT]"] = {
1227644,
},
["combat target: Rutaani (DNT)"] = {
1227645,
},
["Mite Kill Credit [DNT]"] = {
1227648,
},
["Iniciar fase del ritual"] = {
1227649,
1227969,
},
["Summon Mite Big Boys [DNT]"] = {
1227653,
},
["Trigger IGC [DNT]"] = {
1227654,
},
["Summon Mite [DNT]"] = {
1227655,
},
["Conversation: Payoff [DNT]"] = {
1227657,
},
["Puños del Señor del Vacío"] = {
1227659,
1227663,
1227864,
1243053,
1243054,
1243056,
1243057,
1252103,
},
["Cosmetic - Ward [DNT]"] = {
1227664,
},
["[DNT] Q05 Power Bar"] = {
1227670,
},
["Llevar cajón de los nagas (de pie)"] = {
1227678,
},
["Matanza de Carl"] = {
1227679,
1227697,
1227701,
1227937,
1227938,
},
["[DNT] Dissolve Out"] = {
1227680,
},
["Tajo hambriento"] = {
1227681,
1227682,
},
["Bloqueador de Embate de fragmento"] = {
1227683,
},
["[DNT] Kill Credit - Wood Chopped"] = {
1227687,
},
["Olvido volátil"] = {
1227688,
1227705,
1227757,
1227761,
1227763,
1227766,
1227780,
1229334,
1229379,
1233991,
1233993,
1234011,
1234012,
1235150,
1235152,
},
["Embate de seda"] = {
1227689,
},
["Entangling Roots Casting [DNT]"] = {
1227693,
},
["[DNT] Kill Credit - Javelin Placed"] = {
1227706,
},
["Aplicar aceite de ceniza de dracohalcón"] = {
1227708,
1227709,
1227711,
},
["Fusionar alavacío"] = {
1227734,
1227891,
1227898,
},
["[DNT] Cosmetic - Coal Visual"] = {
1227717,
},
["Greater Alndust Spawn Spell [DNT]"] = {
1227718,
},
["Forma espectral"] = {
1227721,
1229378,
},
["Aplicando polvo de Aln"] = {
1227725,
},
["[DNT] Cosmetic Light"] = {
1227726,
},
["Conversation Aura: Talk/Salute [DNT]"] = {
1227731,
},
["Stun DR Tracker"] = {
1227732,
},
["La llamada de la llama"] = {
1227740,
1227771,
},
["[DNT] Dismiss Summon"] = {
1227741,
},
["[DNT] Breadcrumb Questgiver Spawn Aura"] = {
1227743,
},
["[DNT] Shortsighted Darkness"] = {
1227744,
1239320,
},
["Pinging Guards [DNT]"] = {
1227762,
},
["Customer Controller - Alliance [DNT]"] = {
1227764,
},
["[DNT] Despawn Instantly"] = {
1227770,
},
["Prey Hunt Meter - Stacks [DNT]"] = {
1227773,
1230201,
1231135,
},
["Energy Controller 2 [DNT]"] = {
1227775,
},
["[DNT] Void Debuffed"] = {
1227788,
},
["Potenciado con madera de Luz"] = {
1227797,
},
["Player Adverts (DNT)"] = {
1227801,
},
["[DNT] Material Collection - TEST POINTS"] = {
1227802,
},
["Vengativo"] = {
1227821,
},
["Pausa y evaluación"] = {
1227822,
},
["[DNT] [AUTOGEN] Add Decor 749 To Storage"] = {
1227824,
},
["[DNT] [AUTOGEN] Add Decor 750 To Storage"] = {
1227825,
},
["[DNT] [AUTOGEN] Add Decor 752 To Storage"] = {
1227827,
},
["[DNT] [AUTOGEN] Add Decor 753 To Storage"] = {
1227828,
},
["[DNT] [AUTOGEN] Add Decor 754 To Storage"] = {
1227829,
},
["[DNT] [AUTOGEN] Add Decor 755 To Storage"] = {
1227830,
},
["[DNT] [AUTOGEN] Add Decor 756 To Storage"] = {
1227831,
},
["[DNT] [AUTOGEN] Add Decor 757 To Storage"] = {
1227832,
},
["[DNT] [AUTOGEN] Add Decor 758 To Storage"] = {
1227833,
},
["[DNT] [AUTOGEN] Add Decor 760 To Storage"] = {
1227835,
},
["[DNT] [AUTOGEN] Add Decor 761 To Storage"] = {
1227836,
},
["[DNT] [AUTOGEN] Add Decor 762 To Storage"] = {
1227837,
},
["[DNT] [AUTOGEN] Add Decor 763 To Storage"] = {
1227839,
},
["[DNT] [AUTOGEN] Add Decor 764 To Storage"] = {
1227840,
},
["[DNT] [AUTOGEN] Add Decor 765 To Storage"] = {
1227841,
},
["[DNT] [AUTOGEN] Add Decor 767 To Storage"] = {
1227843,
},
["[DNT] [AUTOGEN] Add Decor 769 To Storage"] = {
1227845,
},
["[DNT] [AUTOGEN] Add Decor 770 To Storage"] = {
1227853,
},
["[DNT] [AUTOGEN] Add Decor 482 To Storage"] = {
1227854,
},
["[DNT] [AUTOGEN] Add Decor 483 To Storage"] = {
1227855,
},
["[DNT] [AUTOGEN] Add Decor 484 To Storage"] = {
1227856,
},
["[DNT] [AUTOGEN] Add Decor 487 To Storage"] = {
1227857,
},
["[DNT] [AUTOGEN] Add Decor 488 To Storage"] = {
1227858,
},
["[DNT] [AUTOGEN] Add Decor 492 To Storage"] = {
1227859,
},
["[DNT] [AUTOGEN] Add Decor 493 To Storage"] = {
1227860,
},
["[DNT] [AUTOGEN] Add Decor 771 To Storage"] = {
1227861,
},
["[DNT] [AUTOGEN] Add Decor 772 To Storage"] = {
1227862,
},
["[DNT] [AUTOGEN] Add Decor 773 To Storage"] = {
1227863,
},
["Exceso de masa"] = {
1227865,
1227866,
1228206,
},
["[DNT] Arcane Holo Cosmetic"] = {
1227869,
},
["Hablar con Carl"] = {
1227872,
},
["11.1.7 Lorewalking - Elves - Sunwell Visual (AS)"] = {
1227873,
},
["Test Cone Explosion 2 Not USED"] = {
1227877,
},
["Ola de choque entrópica"] = {
1227881,
},
["Haz de reliquia"] = {
1227893,
1228101,
1228102,
},
["Disparando balista"] = {
1227901,
},
["[DNT] East Stave Spawngroup Event"] = {
1227903,
},
["[DNT] Central Stave Spawngroup Event"] = {
1227905,
},
["[DNT] West Stave Spawngroup Event"] = {
1227906,
},
["[DNT] Stun"] = {
1227908,
1231190,
},
["Vuelo surcacielos básico"] = {
1227912,
},
["Muerte del Vacío"] = {
1227913,
},
["Procesador de alimentos 3000"] = {
1227923,
1227925,
1227932,
1227936,
},
["[DNT] Bronze Teleport Visual"] = {
1227924,
},
["Rollo de tejido Arcano"] = {
1227926,
},
["Cuerda de agarre"] = {
1227927,
1227934,
},
["Personal de tripulación superviviente"] = {
1227929,
},
["Caminarraíces"] = {
1227930,
1227931,
1228145,
1260226,
1260227,
},
["Tejedura Arcana"] = {
1227935,
1227943,
},
["Test Spell 3 [DNT]"] = {
1227939,
},
["teleport (DNT)"] = {
1227941,
1228522,
1287515,
1287560,
},
["Test Spell 4 [DNT]"] = {
1227942,
1283444,
},
["Emboscada de Machaque piscícola"] = {
1227945,
},
["Matrean Name Override [DNT]"] = {
1227949,
},
["Invocar montura haranir"] = {
1227957,
1227960,
},
["Estado de la máscara"] = {
1227959,
},
["Lanzamiento de polvo de Aln"] = {
1227965,
},
["IU de bombardeo"] = {
1227966,
},
["Restablecer montura haranir"] = {
1227968,
1286534,
},
["Llevando fragmento del Vacío"] = {
1227972,
1227973,
1227974,
1240751,
},
["Blood Knight - Common A [DNT]"] = {
1227976,
},
["Farstrider - Common B [DNT]"] = {
1227977,
},
["Blood Knight - Epic [DNT]"] = {
1227978,
},
["Blood Knight - Rare [DNT]"] = {
1227979,
},
["Blood Knight - Uncommon [DNT]"] = {
1227980,
},
["Farstrider - Common A [DNT]"] = {
1227981,
},
["Blood Knight - Common B [DNT]"] = {
1227982,
},
["Farstrider - Epic [DNT]"] = {
1227983,
},
["Farstrider - Rare [DNT]"] = {
1227984,
},
["Farstrider - Uncommon [DNT]"] = {
1227985,
},
["Shadow - Common A [DNT]"] = {
1227986,
},
["Shadow - Common B [DNT]"] = {
1227987,
},
["Shadow - Epic [DNT]"] = {
1227988,
},
["Shadow - Rare [DNT]"] = {
1227989,
},
["Shadow - Uncommon [DNT]"] = {
1227990,
},
["Magister - Weekly Complete [DNT]"] = {
1227992,
},
["Tienes buena pinta"] = {
1227993,
},
["[DNT] [AUTOGEN] Add Decor 825 To Storage"] = {
1227994,
},
["[DNT] [AUTOGEN] Add Decor 826 To Storage"] = {
1227995,
},
["[DNT] [AUTOGEN] Add Decor 827 To Storage"] = {
1227996,
},
["Start Conversation + Send Event if Condition is True[DNT]"] = {
1227999,
1244952,
1245290,
1249032,
1263302,
},
["[DNT] Quest Push: Create a Neighborhood"] = {
1228012,
},
["Añadir polvo - Izquierda"] = {
1228013,
},
["Añadir polvo a la izquierda"] = {
1228014,
},
["Añadir más"] = {
1228015,
1228018,
1228022,
},
["Añadir un montón"] = {
1228016,
1228019,
1228023,
},
["Añadir polvo al centro"] = {
1228017,
},
["Añadir polvo - En el medio"] = {
1228020,
},
["Añadir polvo a la derecha"] = {
1228021,
},
["Añadir polvo - Derecha"] = {
1228024,
},
["Energizar colector"] = {
1228027,
},
["De pie sobre una runa"] = {
1228029,
},
["[DNT] Legion Remix Designer"] = {
1228039,
},
["Override Spell Testing"] = {
1228040,
},
["Override Spell Testing 2"] = {
1228041,
},
["[DNT] RP Battlecry"] = {
1228042,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - High Score"] = {
1228057,
},
["Ira desvinculada"] = {
1228059,
1228069,
1228070,
1228144,
1240194,
1240215,
1240260,
1245693,
1270444,
1270448,
1270449,
1270476,
},
["Rollo de seda de fuego solar"] = {
1228060,
},
["Tejedura de seda de fuego solar"] = {
1228062,
1228064,
},
["Invite Rep Script [DNT]"] = {
1228071,
},
["Void Confluence [DNT]"] = {
1228073,
},
["Haces del Nexo"] = {
1228081,
},
["[DNT] Artifact Swap"] = {
1228078,
},
["Ritual definitivo"] = {
1228084,
},
["Maintain Arator Guardian [DNT]"] = {
1228087,
},
["Summon Arator [DNT]"] = {
1228092,
},
["Summon Mel [DNT]"] = {
1228093,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Last Score"] = {
1228094,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Cap"] = {
1228096,
},
["Exclusion Aura [DNT]"] = {
1228097,
},
["Bonus Token [DNT]"] = {
1228104,
},
["Marcar guardián"] = {
1228106,
},
["Influenciando"] = {
1228107,
},
["Rompeabismos"] = {
1228114,
1228115,
1228156,
1236873,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Gear"] = {
1228124,
},
["Kill Credit to Player (DNT)"] = {
1228125,
},
["Tormenta de mazos"] = {
1228126,
1228127,
1261645,
1261652,
1310309,
},
["Evento repetible - Dúos despiadados - Podio - Elegir medida - Puntuación máxima"] = {
1228137,
},
["Evento repetible - Dúos despiadados - Podio - Elegir medida - Última puntuación"] = {
1228138,
},
["Reintroducir crocolisco"] = {
1228146,
},
["Blood Elf Hold Clipboard/notes/paper [DNT]"] = {
1228153,
},
["Entropic Conjunction Previs NOT USED"] = {
1228154,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Average iLvl"] = {
1228157,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Average iLvl"] = {
1228158,
},
["El cliente quiere una bebida"] = {
1228159,
1240302,
},
["Tempestad silenciadora"] = {
1228166,
},
["Alimaña enjambradora"] = {
1228172,
},
["[DNT] Dummy Aura - Brew Obtained"] = {
1228175,
1240301,
},
["Sustrato morado"] = {
1228204,
},
["Gravedad colectiva"] = {
1228207,
1247217,
1247218,
},
["Cosecha astral"] = {
1228209,
1228210,
1229049,
1229177,
},
["[DNT] Wrapper Viewed"] = {
1228227,
},
["Apertura de cofre etéreo"] = {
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
["[DNT] Fishing Channel"] = {
1228261,
1303846,
},
["Hambre del rey"] = {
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
["Colocando fragmento"] = {
1228273,
},
["Piedra de puerta"] = {
1228297,
},
["Pezplosión"] = {
1228301,
},
["Oculto a plena vista"] = {
1228305,
},
["Rearmonizando"] = {
1228306,
},
["Llamar a águila gigante"] = {
1228313,
},
["Temblor tectónico"] = {
1228314,
1228319,
},
["Void Cosmetic - Stage 1"] = {
1228322,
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
["Gesta del Ocaso"] = {
1228329,
},
["Locura del Vacío"] = {
1228345,
},
["Golpe insondable"] = {
1228348,
1228354,
},
["11.1 Character Cleanup Action  - Brann Bronzebeard Season 1 -> Season 2 Faction Standing Rollover"] = {
1228350,
},
["Golpes insondables"] = {
1228351,
},
["Medidor de cacería de Presa"] = {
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
["Puños de elementium"] = {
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
["Mochila de Ve'sto"] = {
1228383,
},
["Mochila de Om'sto"] = {
1228384,
},
["(WIP) Channel: Ogre, Cosmic Void Hands [DNT]"] = {
1228432,
},
["Medidor de Presa"] = {
1228461,
1231638,
},
["Void Cosmetic - Stage 2"] = {
1228464,
},
["Void Cosmetic - Stage 3"] = {
1228469,
},
["Equiparse con guja"] = {
1228474,
},
["Cosmetic Knockback"] = {
1228475,
},
["PvP - Racial + PvP Trinket Shared Trigger (Healers)"] = {
1228476,
},
["Abrir portal del Vacío"] = {
1228477,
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
["Teletransportador del oeste"] = {
1228488,
},
["[DNT] Wagon Bot Aura (Founder's Point)"] = {
1228491,
},
["[DNT] Terminas Grab Visual"] = {
1228494,
1234910,
},
["Invocar a Skibbles"] = {
1228496,
},
["Localizar presa"] = {
1228498,
1228499,
1289356,
},
["[DNT] Material Collection - Small"] = {
1228515,
},
["Protector de la falla"] = {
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
["Teletransportador del este"] = {
1228530,
},
["Marcar Adarus - ¡Expulsado!"] = {
1228731,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Bonus (on player)"] = {
1228797,
},
["Rollo de lino brillante"] = {
1228939,
},
["Rollo de lino brillante imbuido"] = {
1228940,
},
["Venda de lino brillante"] = {
1228941,
},
["Corona de mártir"] = {
1228942,
},
["Guantes de mártir"] = {
1228943,
},
["Ajustador de mártir"] = {
1228944,
},
["Ataduras de mártir"] = {
1228945,
},
["Vestimentas de mártir"] = {
1228946,
},
["Leotardos de mártir"] = {
1228947,
},
["Zapatillas de mártir"] = {
1228948,
},
["Manto de mártir"] = {
1228949,
},
["Sudario sedoso de partidario"] = {
1228950,
},
["Yelmo refinado"] = {
1228951,
},
["Guantes refinados"] = {
1228952,
},
["Cinturón refinado"] = {
1228953,
},
["Muñequeras refinadas"] = {
1228954,
},
["Toga refinada"] = {
1228955,
},
["Pantalones refinados"] = {
1228956,
},
["Zapatillas refinadas"] = {
1228957,
},
["Capa refinada"] = {
1228958,
},
["Sobrehombros refinados"] = {
1228959,
},
["Forro de seda de fuego solar"] = {
1230364,
1286623,
},
["Forro de tejido Arcano"] = {
1229511,
1230205,
},
["Delantal de alquimia de lino brillante"] = {
1228968,
},
["Gorro de cocina de lino brillante de chef"] = {
1228969,
},
["Sombrero de encantamiento de lino brillante"] = {
1228970,
},
["Sombrero de pesca de lino brillante"] = {
1228971,
},
["Sombrero de herboristería de lino brillante"] = {
1228972,
},
["Toga de sastrería de lino brillante"] = {
1228973,
},
["Hilo de hechizo de tejido Arcano"] = {
1229450,
1229452,
},
["Hilo de hechizo de lino brillante"] = {
1228976,
},
["Mochila de lino brillante imbuida"] = {
1228977,
},
["Bolsa de componentes de lino brillante"] = {
1228978,
},
["Mochila de componentes de tejido Arcano"] = {
1228979,
},
["Mochila de seda de fuego solar"] = {
1228980,
},
["Brazales de fuego solar"] = {
1228981,
},
["Capa de fuego solar"] = {
1228982,
},
["Botines de fuego solar"] = {
1228983,
},
["Capa de tejido Arcano"] = {
1228985,
},
["Botines de tejido Arcano"] = {
1228986,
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
["Rompiendo resguardos"] = {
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
["¡Chof!"] = {
1229032,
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
["Resguardo activado"] = {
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
["Ofreciendo daga ritual"] = {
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
["Teletransportador terminado"] = {
1229178,
},
["[DNT] Void Teleport Out"] = {
1229179,
1250252,
},
["Transformación de teletransportador"] = {
1229183,
},
["Conversor de energía de los etéreos"] = {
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
["Gafas tintadas de maná"] = {
1229189,
1229190,
1229191,
1229192,
1232121,
1232205,
1233377,
1233455,
1233456,
1233457,
1233458,
1233654,
1233655,
1233656,
},
["Dispositivo desconcertante"] = {
1229193,
1229194,
1229195,
1229196,
1231109,
1233898,
1233938,
1233948,
},
["Sombrebumerán"] = {
1229197,
1229198,
1229199,
1229200,
1233109,
1233224,
1233270,
1233271,
1233273,
1233659,
1233660,
1233661,
},
["Matriz de cobertura abisal"] = {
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
["Arenas de K'aresh"] = {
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
["Cristal desacelerador temporal"] = {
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
["Égida maltrecha"] = {
1229213,
1229214,
1229215,
1229216,
1230148,
1230166,
1233896,
1233936,
1233946,
},
["Cristal de amplificación de sonido"] = {
1229217,
1229218,
1229219,
1229220,
1229461,
1233895,
1233935,
1233945,
},
["Conducto de viento de cola"] = {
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
["Nube de tinta"] = {
1229229,
},
["Marcar Leona - M02 - Conversación para aceptar misión 2. Marcar"] = {
1229231,
},
["Marcar Leona - M02 - Conversación para aceptar misión 1. Cobertura de retraso"] = {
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
["Agotar romperresguardos"] = {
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
["Presaciado"] = {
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
["[DNT] RESET - Points, Public Contribution Trackers"] = {
1229263,
1243538,
},
["Bendición de abundancia"] = {
1229266,
1229501,
1229681,
},
["[DNT] Apply large traveler triggers"] = {
1229267,
},
["Céfiro etérico"] = {
1229270,
},
["[DNT] Arathi Armor"] = {
1229285,
},
["Thief Appears [DNT]"] = {
1229287,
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
["Recompensa de la Radiancia de la Llama"] = {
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
["A la caza de presas"] = {
1229363,
},
["Rastro de presa"] = {
1229364,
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
["Ayudante de botón único"] = {
1229376,
},
["Círculo de la Luz"] = {
1229377,
},
["Canalizar: Aturdicomer"] = {
1229386,
},
["Prey Teleport - Zul Aman - Bear Loa Shrine [DNT]"] = {
1229388,
},
["Brann"] = {
1229390,
},
["[DNT] Remix Credit - Garrison"] = {
1229408,
},
["Tracking Aura - Serving [DNT]"] = {
1229414,
1240298,
},
["Centro de atención"] = {
1229421,
},
["Centro de atención (nivel 2)"] = {
1229422,
},
["Centro de atención (nivel 3)"] = {
1229424,
},
["[DNT] 12.0 Blacksmithing Recipe Spell Template"] = {
1229427,
},
["Hechas para caminar"] = {
1229445,
},
["Hechas para caminar (nivel 2)"] = {
1229447,
},
["Hechas para caminar (nivel 3)"] = {
1229448,
},
["Hechas para caminar (nivel 4)"] = {
1229449,
},
["Invicto"] = {
1229455,
},
["Invicto (2 veces)"] = {
1229458,
},
["Invicto (3 veces)"] = {
1229459,
},
["Haz de fragmento de las cuevas"] = {
1229460,
},
["Travelling Merchant [DNT]"] = {
1229464,
},
["¡Hazlo mejor!"] = {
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
["Evento repetible - Dúos despiadados - Podio - Elegir medida - Mayor duración de supervivencia"] = {
1229492,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Time in Spotlight"] = {
1229493,
},
["Evento repetible - Dúos despiadados - Podio - Elegir medida - Mayor cantidad de metros"] = {
1229494,
},
["[DNT] Remix Credit - Turn In Wrapper"] = {
1229495,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Time in Spotlight"] = {
1229496,
},
["Evento repetible - Dúos despiadados - Podio - Elegir medida - Metros más recientes"] = {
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
["Engendrado acelerado"] = {
1229502,
1230088,
1230094,
},
["Huevo de araña detonante"] = {
1229507,
},
["Beneficio de abundancia: controlador"] = {
1229514,
},
["Martillo de herrería bendito por el sol"] = {
1229598,
},
["Cuchillo de peletería bendito por el sol"] = {
1229599,
},
["Cuchillo de desuello bendito por el sol"] = {
1229600,
},
["Piqueta bendita por el sol"] = {
1229601,
},
["Guadaña bendita por el sol"] = {
1229602,
},
["Caja de herramientas de herrero bendita por el sol"] = {
1229603,
},
["Herramientas de peletería benditas por el sol"] = {
1229604,
},
["Juego de agujas bendito por el sol"] = {
1229605,
},
["Martillo de herrería thalassiano"] = {
1229606,
},
["Cuchillo de peletería thalassiano"] = {
1229607,
},
["Cuchillo de desuello thalassiano"] = {
1229608,
},
["Piqueta thalassiana"] = {
1229609,
},
["Guadaña thalassiana"] = {
1229610,
},
["Caja de herramientas de herrero thalassiano"] = {
1229611,
},
["Herramientas de peletería thalassianas"] = {
1229612,
},
["Juego de agujas thalassiano"] = {
1229613,
},
["Hacha pesada de forja primigenia"] = {
1229614,
},
["Machacadora Forjalba"] = {
1229615,
},
["Maza de guerra Forjalba"] = {
1229616,
},
["Nudillos de forja primigenia"] = {
1229617,
},
["Espada larga Forjalba"] = {
1229618,
},
["Filo Forjalba"] = {
1229619,
},
["Cuchillo de ritual Forjalba"] = {
1229620,
},
["Guanteletes templados en sangre"] = {
1229621,
},
["Espaldares templados en sangre"] = {
1229622,
},
["Brazales templados en sangre"] = {
1229623,
},
["Leotardos templados en sangre"] = {
1229624,
},
["Bacinete templado en sangre"] = {
1229625,
},
["Baluarte templado en sangre"] = {
1229626,
},
["Gran cinturón templado en sangre"] = {
1229627,
},
["Peto templado en sangre"] = {
1229628,
},
["Grebas templadas en sangre"] = {
1229629,
},
["Cortador de errante"] = {
1229646,
},
["Ultimátum de rompechizos"] = {
1229656,
},
["Guja de guerra de rompechizos"] = {
1229657,
},
["Hoja de rompechizos"] = {
1229658,
},
["Piedad de errante"] = {
1229659,
},
["Resolución de rompechizos"] = {
1229660,
},
["Manto de rompechizos"] = {
1229661,
},
["Brazales de rompechizos"] = {
1229662,
},
["Musleras de rompechizos"] = {
1229663,
},
["Cobertura de rompechizos"] = {
1229664,
},
["Reprimenda de rompechizos"] = {
1229665,
},
["Faja de rompechizos"] = {
1229666,
},
["Refugio de rompechizos"] = {
1229667,
},
["Marcha de rompechizos"] = {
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
["Amatista magistral"] = {
1230456,
},
["[DNT] Debug Out Of Intermission"] = {
1229687,
},
["[DNT] Arena Phase Transition - IN - Active"] = {
1229703,
},
["Evento repetible - Dúos despiadados - Podio - Elegir medida - Más reciente - Nivel de objeto"] = {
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
["Infestación de flor de Luz"] = {
1229735,
1229943,
1253826,
1254038,
},
["Block [DNT]"] = {
1229740,
},
["Perspicacia de tejido Arcano"] = {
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
["Mantenimiento de portal oportuno"] = {
1229751,
},
["[DNT] 12.0 Inscription Recipe Spell Template"] = {
1229752,
},
["Equipo de canto"] = {
1229755,
},
["Piñón de almas"] = {
1229853,
},
["Lumiflujo"] = {
1229855,
},
["Engranaje perfeccionado"] = {
1229856,
},
["Engranaje engrasado"] = {
1229857,
},
["Engranaje consistente"] = {
1229858,
},
["Engranaje de flujo"] = {
1229859,
},
["Embozoveloz de núcleo eterno"] = {
1229862,
},
["Sombra de núcleo eterno"] = {
1229863,
},
["Reconocimiento de núcleo eterno"] = {
1229864,
},
["Guarda de visión de núcleo eterno"] = {
1229865,
},
["Cerrojo de muñeca de núcleo eterno"] = {
1229866,
},
["Atadura de núcleo eterno"] = {
1229867,
},
["Guardacadenas de núcleo eterno"] = {
1229868,
},
["Peso de equipo de núcleo eterno"] = {
1229869,
},
["Venda para el ojo de eterluminiscencia"] = {
1229870,
},
["Óptica de eterluminiscencia"] = {
1229871,
},
["Velo de visión de eterluminiscencia"] = {
1229872,
},
["Guarda solar de eterluminiscencia"] = {
1229873,
},
["Esposas sedosas de eterluminiscencia"] = {
1229874,
},
["Muñequeras de eterluminiscencia"] = {
1229875,
},
["Brazaletes de eterluminiscencia"] = {
1229876,
},
["Guardas de eterluminiscencia"] = {
1229877,
},
["Pisafinos de eterluminiscencia"] = {
1229878,
},
["Corredores de eterluminiscencia"] = {
1229879,
},
["Tintineantes de eterluminiscencia"] = {
1229880,
},
["Apisonadoras de eterluminiscencia"] = {
1229881,
},
["Gafas de tela quel'dorei"] = {
1229882,
},
["Óptica de cuero quel'dorei"] = {
1229883,
},
["Embozo de malla quel'dorei"] = {
1229884,
},
["Visor quel'dorei"] = {
1229885,
},
["Esposas sedosas quel'dorei"] = {
1229886,
},
["Muñequeras quel'dorei"] = {
1229887,
},
["Brazaletes quel'dorei"] = {
1229888,
},
["Guardas quel'dorei"] = {
1229889,
},
["Pisafinos quel'dorei"] = {
1229890,
},
["Corredores quel'dorei"] = {
1229891,
},
["Tintineantes quel'dorei"] = {
1229892,
},
["Apisonadoras quel'dorei"] = {
1229893,
},
["Linterna sin'dorei"] = {
1229894,
},
["Caña de errante aficionado"] = {
1229895,
},
["Multiherramienta de chatarrero"] = {
1229896,
},
["Capacete dorado sin'dorei"] = {
1229897,
},
["Abrazaderas de errante"] = {
1229898,
},
["Bolsa de rocas de errante"] = {
1229899,
},
["Cortadores de tela de errante"] = {
1229900,
},
["Visor de chatarra de chatarrero"] = {
1229901,
},
["Caña de pescador sin'dorei"] = {
1229902,
},
["Multiherramienta de turbochatarrero"] = {
1229903,
},
["Capacete de errante"] = {
1229904,
},
["Abrazaderas sin'dorei"] = {
1229905,
},
["Bolsón de chatarrero"] = {
1229906,
},
["Tijeretones sin'dorei"] = {
1229907,
},
["Llavero de la suerte"] = {
1229916,
},
["M3DDY tamaño de viaje"] = {
1229917,
},
["Cebos explosivos de tobillo cinéticos"] = {
1229919,
1246303,
1246304,
1246305,
1246306,
1246307,
},
["CH1T0N, cachorro despreocupado"] = {
1229921,
},
["B1P, Carbonizador de Almas"] = {
1229922,
},
["Enlace de alma de emergencia"] = {
1229923,
},
["M3DDY"] = {
1229924,
1286390,
},
["P3RR0 GU4RD1ÁN"] = {
1229926,
1259647,
},
["Botón rojo curioso"] = {
1229927,
},
["Generador de agujeros de gusano: Quel'Thalas"] = {
1229928,
},
["Reciclando"] = {
1229930,
},
["[DNT] 12.0 Engineering Recipe Spell Template"] = {
1229931,
},
["Piesligeros de núcleo eterno"] = {
1229935,
},
["Envolturas cosidas de núcleo eterno"] = {
1229936,
},
["Turbocadenas de núcleo eterno"] = {
1229937,
},
["Grasaplacas de núcleo eterno"] = {
1229938,
},
["Tinta Sienna"] = {
1230016,
},
["Tinta Munsell"] = {
1230017,
},
["Azerraíz codificada"] = {
1230018,
},
["Clave de almas"] = {
1230019,
},
["Rodillo de chef aficionado"] = {
1230020,
},
["Vara de mezclado de alquimista aficionado"] = {
1230021,
},
["Cálamo de escriba aficionado"] = {
1230022,
},
["Rodillo de chef sin'dorei"] = {
1230023,
},
["Vara de mezclado de alquimista sin'dorei"] = {
1230024,
},
["Cálamo sin'dorei"] = {
1230025,
},
["Tratado thalassiano de herrería"] = {
1230026,
},
["Tratado thalassiano de minería"] = {
1230027,
},
["Tratado thalassiano de herboristería"] = {
1230028,
},
["Tratado thalassiano de joyería"] = {
1230029,
},
["Tratado thalassiano de encantamiento"] = {
1230030,
},
["Tratado thalassiano de peletería"] = {
1230031,
},
["Tratado thalassiano de inscripción"] = {
1230032,
},
["Tratado thalassiano de sastrería"] = {
1230033,
},
["Tratado thalassiano de alquimia"] = {
1230034,
},
["Tratado thalassiano de desuello"] = {
1230035,
},
["Tratado thalassiano de ingeniería"] = {
1230036,
},
["Misiva thalassiana de la navaja"] = {
1230037,
},
["Misiva thalassiana del incomparable"] = {
1230038,
},
["Misiva thalassiana del armonioso"] = {
1230039,
},
["Misiva thalassiana del fuegolátigo"] = {
1230040,
},
["Misiva thalassiana de la llama febril"] = {
1230041,
},
["Misiva thalassiana de la aurora"] = {
1230042,
},
["Runa vantus: Radiante"] = {
1230050,
1276718,
1277389,
},
["Bordón de cuidado de la fauna"] = {
1230055,
},
["Muleta de cuidador de la flora"] = {
1230056,
},
["Lámpara de celador de raíces"] = {
1230057,
},
["Confianza de cuidador de la fauna"] = {
1230058,
},
["Bastón pica de Aln'hara"] = {
1230059,
},
["Caña de Aln'hara"] = {
1230060,
},
["Farol de Aln'hara"] = {
1230061,
},
["Tirorrama de Aln'hara"] = {
1230062,
},
["Dominio de la Luna Negra: Sangre"] = {
1230070,
},
["Dominio de la Luna Negra: Podredumbre"] = {
1230071,
},
["Dominio de la Luna Negra: Caza"] = {
1230072,
},
["Dominio de la Luna Negra: Vacío"] = {
1230073,
},
["Sigilo de la Luna Negra: Sangre"] = {
1230074,
},
["Sigilo de la Luna Negra: Podredumbre"] = {
1230075,
},
["Sigilo de la Luna Negra: Caza"] = {
1230076,
},
["Sigilo de la Luna Negra: Vacío"] = {
1230077,
},
["Conversión: Vacío"] = {
1230078,
},
["Inscripción: Vacío"] = {
1230079,
},
["Conversión: Podredumbre"] = {
1230080,
},
["Inscripción: Podredumbre"] = {
1230081,
},
["Conversión: Caza"] = {
1230082,
},
["Inscripción: Caza"] = {
1230083,
},
["Conversión: Sangre"] = {
1230084,
},
["Inscripción: Sangre"] = {
1230085,
},
["Lanzando desde el cuaderno restaurado"] = {
1230096,
1240764,
},
["[DNT] Hold Loop High Priority"] = {
1230103,
},
["Alimaña ladronzuela"] = {
1230104,
},
["Reevaluar"] = {
1230111,
},
["Fin de evento"] = {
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
["Test Aura [DNT]"] = {
1230141,
},
["Invocar a Destien"] = {
1230149,
},
["[DNT] Scoreboard - End - Calculation"] = {
1230152,
1253231,
},
["Void Beam - Between Wards 1 and 2 [DNT]"] = {
1230159,
},
["Fragilidad mortal"] = {
1230168,
},
["Aura de guardián de Destien"] = {
1230175,
},
["Aura de guardián de Hilitos"] = {
1230176,
},
["Aura de guardián de Skibbles"] = {
1230177,
},
["Aura de guardián de Kitzy"] = {
1230178,
},
["Invocar a Hilitos"] = {
1230182,
},
["Invocar a Kitzy"] = {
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
["Consumir sigilo de Severum"] = {
1230214,
},
["Invocar cazador goblin"] = {
1230220,
},
["Hojas aullantes"] = {
1230223,
},
["Muestra experimental"] = {
1230227,
},
["[DNT] Alleria Kill Arena Combatant"] = {
1230232,
},
["Transición de fase P2 -> P1B"] = {
1230234,
},
["[DNT] Kill Arena Combatant - Periodic"] = {
1230235,
},
["Trasladador de la Forja de Maná"] = {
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
["Alineando resguardo"] = {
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
["Invocar evocador dracthyr"] = {
1230260,
},
["[DNT] Torentia Phase Aura"] = {
1230262,
},
["Embate helado"] = {
1230272,
1230273,
},
["[DNT] Summon Beast"] = {
1230282,
1270252,
},
["Extraer feromona"] = {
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
["[DNT] Scry Ping Vehicle Visual"] = {
1230350,
},
["[DNT] Dummy Passenger Visual"] = {
1230354,
},
["[DNT] Vehicle Takeoff Leap"] = {
1230355,
},
["Civiles en huida"] = {
1230356,
1230363,
},
["[DNT] Face Random Direction"] = {
1230359,
},
["Sagacidad radiante"] = {
1230366,
},
["[DNT] Pseudopod Cosmetic"] = {
1230368,
},
["Peridoto rápido"] = {
1230437,
},
["Peridoto mortal"] = {
1230439,
},
["Peridoto magistral"] = {
1230440,
},
["Peridoto versátil"] = {
1230441,
},
["Peridoto rápido impecable"] = {
1230442,
},
["Peridoto mortal impecable"] = {
1230443,
},
["Peridoto magistral impecable"] = {
1230444,
},
["Peridoto versátil impecable"] = {
1230445,
},
["Lapislázuli rápido"] = {
1230446,
},
["Lapislázuli mortal"] = {
1230447,
},
["Lapislázuli magistral"] = {
1230448,
},
["Lapislázuli versátil"] = {
1230449,
},
["Lapislázuli rápido impecable"] = {
1230450,
},
["Lapislázuli mortal impecable"] = {
1230451,
},
["Lapislázuli magistral impecable"] = {
1230452,
},
["Lapislázuli versátil impecable"] = {
1230453,
},
["Amatista rápida"] = {
1230454,
},
["Amatista mortal"] = {
1230455,
},
["Amatista versátil"] = {
1230457,
},
["Amatista rápida impecable"] = {
1230458,
},
["Amatista mortal impecable"] = {
1230459,
},
["Amatista magistral impecable"] = {
1230460,
},
["Amatista versátil impecable"] = {
1230461,
},
["Granate rápido"] = {
1230462,
},
["Granate mortal"] = {
1230463,
},
["Granate magistral"] = {
1230464,
},
["Granate versátil"] = {
1230465,
},
["Granate rápido impecable"] = {
1230466,
},
["Granate mortal impecable"] = {
1230467,
},
["Granate magistral impecable"] = {
1230468,
},
["Granate versátil impecable"] = {
1230469,
},
["Diamante de Canción Eterna poderoso"] = {
1258209,
},
["Diamante de Canción Eterna telúrico"] = {
1258210,
},
["Prisma caleidoscópico"] = {
1230474,
},
["Lente sin'dorei"] = {
1230475,
},
["Frasco de vidriosolar"] = {
1230476,
},
["Iris de enfoque prismático"] = {
1252383,
},
["Prisma de peridoto de Harandar"] = {
1230481,
},
["Prisma de lapislázuli Amani"] = {
1230482,
},
["Prisma de amatista tenebrosa"] = {
1230483,
},
["Prisma de granate sanguino"] = {
1230484,
},
["Sortija sin'dorei magistral"] = {
1230485,
},
["Amuleto sin'dorei magistral"] = {
1230486,
},
["Sortija de cobre reluciente"] = {
1230489,
},
["Talismán nocturno"] = {
1230490,
},
["Fragmento de enfoque de Lunargenta"] = {
1230491,
},
["Lentes de aumento de Lunargenta"] = {
1230492,
},
["Foco de fuente fantástica"] = {
1230493,
},
["Bifocales bonitas de biógrafo"] = {
1230494,
},
["Cáliz de monologuista"] = {
1230499,
1235264,
1235266,
},
["[DNT] Pseudopod Eject"] = {
1230508,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Glubtok"] = {
1230514,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Walden"] = {
1230516,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Filargenta"] = {
1230518,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Gargolmar"] = {
1230519,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Thespia"] = {
1230520,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Vaporino"] = {
1230521,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Foe Reaper"] = {
1230522,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Cronolord"] = {
1230523,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Broggok"] = {
1230524,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Traquesangre"] = {
1230525,
},
["Increment Quest Objective (DNT)"] = {
1230528,
},
["Rommath Anim [DNT]"] = {
1230540,
},
["Contra la Horda oscura"] = {
1230541,
1230542,
},
["Cogiendo proyector"] = {
1230543,
},
["[DNT] Fungal Feast"] = {
1230546,
},
["[DNT] Void Gate Destroyed"] = {
1230547,
},
["Mordisquillos"] = {
1230555,
},
["Carne del Vacío"] = {
1230553,
1230556,
},
["Perrito caliente \"desafiante\""] = {
1230570,
},
["[DNT] Stalker Corpse Arrow"] = {
1230582,
},
["[DNT] Accept Quest"] = {
1230594,
1231260,
1251493,
},
["Tiempos de carrera: Sobrecarga en el Oasis"] = {
1230599,
},
["Núcleo de los etéreos"] = {
1230600,
1230648,
},
["Portal Set [DNT]"] = {
1230602,
},
["Libro en la boca del perro"] = {
1230607,
},
["Guantelete aturdidor"] = {
1230608,
},
["Assign Portal World States [DNT]"] = {
1230618,
},
["Bomba de anulación - Anular"] = {
1230627,
},
["Tracking Aura - Cooking [DNT]"] = {
1230629,
1240295,
},
["Infección extraña"] = {
1230631,
1262404,
},
["[DNT] Frayed Thread Acquired Aura"] = {
1230644,
},
["Bolsa de blasones etéreos tallados"] = {
1245639,
},
["DUMMY - You're in a Dome! [DNT]"] = {
1230672,
},
["Espaguetización"] = {
1230674,
1230675,
},
["[DNT] Scrying End Summon"] = {
1230682,
},
["[DNT] Monstrous Voidscythe Attack"] = {
1230684,
},
["Fe justa"] = {
1230685,
},
["Volvamos"] = {
1230686,
},
["[DNT] Gorging - Anim"] = {
1230687,
},
["Vigilancia ordenada"] = {
1230688,
},
["[DNT] Gorging - Meat"] = {
1230689,
},
["Trituración Cósmica"] = {
1230692,
},
["[DNT] Fear Area"] = {
1230694,
},
["DUMMY - You're Crossing a Dome Threshold! [DNT]"] = {
1230701,
},
["Atiborrado de Vacío"] = {
1230707,
},
["Demonio de arena"] = {
1230713,
},
["[DNT] Gorged with Strife Proc Aura"] = {
1230715,
},
["Distribuir muchos panfletos"] = {
1230718,
},
["Lingote de cobre refulgente"] = {
1230761,
},
["Aleación anochedora"] = {
1230762,
},
["Aleación plateada"] = {
1230763,
},
["Martillo de reparaciones de maestro thalassiano"] = {
1230765,
},
["Pies de flota del Frontal de la Muerte"] = {
1237361,
},
["Empalizada de caballero comandante"] = {
1239399,
},
["Anzuelo del Frontal de la Muerte"] = {
1237874,
1237882,
1250528,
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
["Invocar draco bronce"] = {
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
["[DNT] Power Beam"] = {
1230797,
},
["[DNT] Lothraxion Fire Fists"] = {
1230803,
},
["WA Carry Log Stack (Upper Body Anim Kit)"] = {
1230804,
},
["Camberon explica su caldera"] = {
1230805,
},
["Extracto entrópico"] = {
1230854,
},
["Flora compuesta"] = {
1230855,
1248781,
},
["Principio sinergético maravilloso"] = {
1230856,
},
["Caldera de pociones de luz del Vacío"] = {
1230857,
},
["Preservación de luz"] = {
1230858,
},
["Poción de temeridad"] = {
1248832,
},
["Jarabe de abandono rampante"] = {
1230860,
1248834,
},
["Piedra filosofal primigenia"] = {
1230861,
1244876,
},
["Poción de sueños devorados"] = {
1230862,
1248831,
},
["Poción de fanatismo"] = {
1230863,
1248796,
},
["Poción de maná imbuida de Luz"] = {
1230865,
1244942,
},
["Poción de sanación de Lunargenta"] = {
1230866,
},
["Tintura envuelta en Vacío"] = {
1230867,
1248839,
},
["Suero refrescante"] = {
1230868,
},
["Potencial de luz"] = {
1230869,
1243219,
},
["Ampolla de sutileza haranir"] = {
1230870,
},
["Ampolla de inventiva haranir"] = {
1230872,
1248848,
},
["Ampolla de percepción haranir"] = {
1248849,
},
["Caldera de frascos sin'dorei"] = {
1230874,
},
["Frasco de resistencia thalassiana"] = {
1230875,
},
["Frasco de los Magistri"] = {
1230876,
1248845,
},
["Frasco de los Caballeros de sangre"] = {
1230877,
1248842,
},
["Frasco del Sol Devastado"] = {
1230878,
1248840,
},
["Piedra de alquimista de magister"] = {
1230885,
},
["Tónico de iluminación"] = {
1230886,
},
["Transmutar: mota de magia salvaje"] = {
1230887,
},
["Transmutar: mota de Vacío puro"] = {
1230888,
},
["Transmutar: mota de energía primigenia"] = {
1230889,
},
["Transmutar: mota de luz"] = {
1230890,
},
["Caja de piedras"] = {
1230891,
},
["Ramo de hierbas"] = {
1230892,
1248784,
},
["Banco de gemas"] = {
1230893,
1248787,
},
["Llama sacra de Lothraxion"] = {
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
["Entrar en GM3"] = {
1230920,
},
["Detonación del Nexo"] = {
1232115,
1232129,
1232208,
1232209,
1232212,
},
["Estado en curso"] = {
1230928,
},
["Fortaleza Domanaar"] = {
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
["[DNT] [AUTOGEN] Add Decor 945 To Storage"] = {
1230973,
},
["[DNT] [AUTOGEN] Add Decor 946 To Storage"] = {
1230974,
},
["[DNT] [AUTOGEN] Add Decor 947 To Storage"] = {
1230975,
},
["Instalando motor"] = {
1230981,
},
["Instalando tubo de escape"] = {
1230982,
},
["Instalando batería"] = {
1230983,
},
["Instalando asiento"] = {
1230984,
},
["Instalando ruedas"] = {
1230985,
},
["Instalando manillares"] = {
1230986,
},
["Aprender hechizo: Mortocicleta de fuego del Vacío"] = {
1230987,
1231019,
},
["Fisión"] = {
1231004,
1231005,
},
["Invocar manifestación Arcana"] = {
1231006,
1231007,
1231008,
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
["¡Colisión!"] = {
1231032,
},
["Tracking Aura - Gathering [DNT]"] = {
1231034,
1240296,
},
["[DNT] Phase Rampager"] = {
1231039,
},
["¿Te mueves?"] = {
1231041,
},
["¡A las armas!"] = {
1231042,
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
["Vuelta de cola"] = {
1231061,
},
["Inicio abundante"] = {
1231062,
},
["Marcado para extracción"] = {
1231063,
},
["¡Vuelve al combate!"] = {
1231064,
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
["HOUSING WOODCUTTER ANIM TEST - ZGS"] = {
1231096,
},
["Ayuda desconcertante"] = {
1231115,
},
["Invocar ejército"] = {
1231116,
},
["Vida desconcertante"] = {
1231117,
},
["Impulso desconcertante"] = {
1231118,
},
["[DNT] Interact Buffer"] = {
1231125,
},
["Prospección de Midnight"] = {
1231127,
},
["Trituración de Midnight"] = {
1231132,
},
["Aliento de la nada"] = {
1238895,
1247555,
},
["[DNT] Velf Carry Box"] = {
1231145,
},
["Garras del olvido"] = {
1231165,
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
["[DNT] Chance to Devour on Death"] = {
1231225,
1234062,
1270871,
1271312,
},
["Soplador de sangre negra"] = {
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
["¡Pulsa el botón!"] = {
1231257,
},
["Núcleo de fuego vil"] = {
1231262,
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
["¡Fuegos artificiales!"] = {
1231271,
},
["¡Revelado!"] = {
1231279,
},
["AI Brains - WALean Upper, Stand Lower - Breakable (DNT)"] = {
1231290,
},
["Invocar enjambrista"] = {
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
["Invocando arúspice del Vacío"] = {
1231300,
},
["Asesino de la Guardia de las Sombras"] = {
1231307,
},
["Equiparse con arma desvinculada"] = {
1231308,
},
["Agarre de viento"] = {
1231318,
1231319,
},
["Pull Down Statue Creature Effect [DNT]"] = {
1231325,
},
["Vacío de consunción"] = {
1231327,
},
["Núcleo destrozado"] = {
1231328,
1231334,
},
["Convocar a la manada"] = {
1231333,
1241599,
},
["Reliquia de poder"] = {
1231340,
1232265,
},
["Invocar reliquia"] = {
1231344,
1231345,
},
["[DNT] Node and Wires Visibility"] = {
1231348,
},
["Engullir maná"] = {
1231352,
},
["Equipándose con arma desvinculada"] = {
1231354,
},
["Festín de maná"] = {
1231361,
1242629,
1244644,
},
["Seguimiento periódico"] = {
1231364,
},
["Avisar a Kuri"] = {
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
["Obtener máscara"] = {
1231372,
},
["[DNT] Accept Quest Credit - Legion Remix - Paladin Craft Barding Cover"] = {
1231373,
},
["Mover a la consola"] = {
1231391,
1231392,
1231393,
},
["[DNT] Demoralizing Shout - Cosmetic"] = {
1231395,
},
["Endurecimiento de fase"] = {
1231396,
},
["Explosión de seda"] = {
1231403,
},
["[DNT] 11.2 - Karesh - Eco Dome - Sound Squisher"] = {
1231410,
},
["Vacío turbulento"] = {
1231412,
},
["Mina terrestre abandonada"] = {
1231413,
},
["[DNT] Gomphusta Decay"] = {
1231415,
},
["Devoción humeante"] = {
1231437,
},
["Eliminación de explosivos"] = {
1231440,
1231627,
},
["No está acechando"] = {
1231442,
1235117,
},
["Lijando"] = {
1231447,
},
["Scry Highlight [DNT]"] = {
1231450,
},
["Ping Bunny for Objective"] = {
1231452,
},
["Consigue la cabeza de Zarat"] = {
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
["Electrocución de electrocutor"] = {
1231499,
1238945,
},
["[DNT] Dummy Ping - Entered Trigger"] = {
1231522,
},
["[DNT] [AUTOGEN] Add Decor 986 To Storage"] = {
1231529,
},
["[DNT] [AUTOGEN] Add Decor 991 To Storage"] = {
1231535,
},
["[DNT] [AUTOGEN] Add Decor 994 To Storage"] = {
1231539,
},
["Iniciar consola"] = {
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
["Marcando con bengala"] = {
1231576,
},
["[DNT] Ping Stormrider"] = {
1231577,
},
["[DNT] Destroy Ping"] = {
1231606,
},
["Enjambre del Vacío"] = {
1231610,
1231680,
1301511,
1301793,
1301794,
1302096,
1302098,
1310729,
},
["Vacío enjambrador"] = {
1231613,
1231679,
},
["Cancel Tether [DNT]"] = {
1231619,
},
["¡Mirad!"] = {
1231630,
1231649,
1231655,
1231880,
1236428,
1243991,
1278228,
1285957,
1285958,
},
["Bombelota"] = {
1231631,
},
["[DNT] Maintain Scry Highlight Aura"] = {
1231640,
},
["Arenas revueltas"] = {
1231664,
},
["Pisotear alga"] = {
1231670,
1231672,
1266435,
1266746,
1266747,
1266749,
},
["[DNT] Hammer Throw"] = {
1231684,
},
["Recuperación calculada"] = {
1231690,
},
["Carga desvinculada"] = {
1231691,
},
["Prey Teleport - Eversong - Suncrown [DNT]"] = {
1231693,
},
["Extinguir las estrellas"] = {
1231716,
1231717,
},
["Activate Manaforge 01"] = {
1231718,
},
["Energizar jefe"] = {
1231724,
1254022,
},
["Defeated Aura"] = {
1231725,
},
["[DNT] Maella Backflip"] = {
1231727,
},
["Probando"] = {
1231747,
1266884,
},
["[DNT] Anims: AdvFly Replacements to Fly"] = {
1231756,
},
["Enredo de maná"] = {
1233160,
1233372,
1233792,
},
["Evento repetible - Dúos despiadados - Logro - Suficientes lápidas creadas"] = {
1231766,
},
["Volar al Alto de Krasus"] = {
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
["Prontitud oscura"] = {
1231804,
},
["Descontrolados"] = {
1231811,
},
["Vehículo destruido - Teletransporte"] = {
1231812,
1232471,
1232629,
},
["Inspeccionar resguardo"] = {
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
["Que vengan los malotes"] = {
1231828,
},
["Que vengan los malotes 2"] = {
1231829,
},
["[DNT] Lamplighter's Torch"] = {
1231830,
},
["Que vengan los malotes 3"] = {
1231831,
},
["Colocando célula de maná"] = {
1231846,
},
["[DNT] Hold Chest"] = {
1231848,
},
["Materializarse/desvanecerse"] = {
1231857,
1232472,
1232630,
1232750,
},
["Ping Ethereal Game Object [DNT]"] = {
1231861,
},
["Armonizando romperresguardos"] = {
1231862,
1231864,
},
["Embate de onda de choque"] = {
1231871,
1240005,
},
["Teletransporte desde el futuro"] = {
1231876,
},
["[DNT] Accept Quest Credit - Legion Remix - Rogue Mathias Missions Accept Cover"] = {
1231877,
},
["[DNT] Dummy - Pact Backup"] = {
1231878,
1231879,
},
["[DNT] Cave Condition"] = {
1231889,
},
["Empalamiento chispanúcleo"] = {
1231915,
1231917,
1231919,
},
["[DNT] Push Item Template"] = {
1231926,
},
["[DNT] Give Khaz Algar Orphan Whistle"] = {
1231927,
},
["Eliminar aura de guardián de Skibbles"] = {
1231928,
},
["Espada de Skibbles"] = {
1231943,
},
["Goteo de seda"] = {
1231944,
},
["Gafas de Destien"] = {
1231945,
1234028,
},
["Cambiar barrera"] = {
1231949,
},
["Armonizar envolturas"] = {
1231955,
},
["Encantar seda"] = {
1231956,
},
["Write Letter Sound + Work emote [DNT]"] = {
1231959,
},
["Robot de Hilitos"] = {
1231965,
},
["Dibujo del taladro cohete de Hilitos"] = {
1231966,
},
["Telaraña de Hilitos"] = {
1231967,
},
["Portapapeles de guardia de seguridad"] = {
1231968,
1263159,
},
["¡Envolviendo la comida!"] = {
1231970,
},
["Tejiendo seda nerubiana"] = {
1231971,
},
["Complete Wonderous Weave Puzzle [DNT]"] = {
1231972,
},
["Eliminar aura de guardián de Destien"] = {
1231974,
},
["Eliminar aura de guardián de Hilitos"] = {
1231975,
},
["Eliminar aura de guardián de Kitzy"] = {
1231976,
1234241,
},
["Cúmulo de arcanocristales versátiles"] = {
1231978,
},
["Mareaviva de Azshara"] = {
1231979,
1231980,
},
["Tocado por la vileza"] = {
1231982,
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
["Silla para dormir sentado"] = {
1231996,
1303845,
},
["Xy'bucha desvinculada"] = {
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
["Visiones"] = {
1232011,
},
["Puños dentados"] = {
1232012,
},
["[DNT] Water Pool"] = {
1232016,
},
["Afijo de presa: ¡Abajo!"] = {
1232035,
},
["[DNT] Astre Void Transform"] = {
1232042,
},
["Pergamino en la boca del gato"] = {
1232061,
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
["Pecando de estilo"] = {
1232110,
},
["Escalar la Aguja"] = {
1232123,
1232124,
1232174,
},
["Combat Phase Aura [DNT]"] = {
1232131,
},
["Lanzar protección"] = {
1232147,
},
["Dominar mente"] = {
1232148,
1237857,
1237861,
1238058,
1238080,
1238807,
1238826,
1238858,
1238871,
1249774,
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
["Eco del acechador"] = {
1232206,
},
["[DNT] Arena Transition Stumble"] = {
1232210,
},
["Manifestaciones del despertar"] = {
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
["Eco del solemne"] = {
1232223,
},
["[DNT] Bubble Attack Target Finder"] = {
1232224,
},
["[DNT] Bubble Attack Periodic Aura"] = {
1232226,
},
["Importaciones Mercasombra"] = {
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
["Importación Mercasombra"] = {
1232231,
1232652,
1232659,
1232665,
},
["[DNT] Override Aura - Bear"] = {
1232233,
},
["Bebiendo té"] = {
1232236,
1232264,
1282991,
},
["Represalia temporal"] = {
1232259,
1234417,
1257172,
},
["Libro flotante"] = {
1232266,
},
["[DNT] Void Dissolve In - Quick 1s"] = {
1232277,
},
["1 - Wave 1 Spawn Event"] = {
1232288,
},
["[DNT] Repeatable Event - Dastardly Duos - Push Key"] = {
1232292,
},
["Fuego amigo"] = {
1232294,
},
["[DNT] Summon Arator"] = {
1232296,
1232297,
1232347,
},
["Juego justo para una mayor diversión"] = {
1232299,
1234016,
},
["Combat Anim [DNT]"] = {
1232304,
},
["Enviar a lista clave"] = {
1232314,
},
["Manto de la nada"] = {
1232315,
1263269,
},
["Invocación de Arator"] = {
1232341,
},
["Eliminar Energizar colector"] = {
1232342,
},
["Chirrido del Vacío"] = {
1232343,
1232348,
1232359,
},
["Dracohalcón de lady Liadrin"] = {
1232344,
},
["[DNT] Cancell All"] = {
1232350,
},
["Aparición de pícaro"] = {
1232357,
},
["Vacío asfixiante"] = {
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
["Lounge + Wine [DNT]"] = {
1232363,
},
["Lounge + Wine (Blended) [DNT]"] = {
1232365,
},
["Mortero aterrador"] = {
1232399,
1232404,
1232405,
},
["Cúmulo de arcanocristales rápidos"] = {
1232416,
},
["[DNT] Umbric Create Portal"] = {
1232417,
},
["Cúmulo de arcanocristales letales"] = {
1232418,
},
["Cúmulo de arcanocristales magistrales"] = {
1232419,
},
["Fragmento hambriento de maná antiguo"] = {
1232420,
},
["Cristal Ley energizado"] = {
1232421,
},
["Flor del Sueño Esmeralda"] = {
1232422,
},
["Gema de maná del Kirin Tor"] = {
1232423,
},
["Argunita bendita"] = {
1232424,
},
["Fragmento de arcanocristal reforzado"] = {
1232425,
},
["Fragmento de arcanocristal poderoso"] = {
1232426,
},
["Hora de Remix"] = {
1232427,
1236723,
},
["Acción de pulsación establecida en guardia"] = {
1232428,
},
["[PH] Placeholder"] = {
1232430,
},
["[DNT] Torentia Death Cosmetic"] = {
1232431,
},
["Agotado por la batalla"] = {
1232434,
},
["Depositar recursos"] = {
1232437,
1235665,
1240498,
1240499,
},
["Deposit Resources [DNT]"] = {
1232442,
1235666,
1240497,
1240500,
},
["Aparición de gaviota de cala"] = {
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
["Recolector vivo"] = {
1232460,
},
["Cosmetic - Void Breath"] = {
1232461,
},
["Agarre de la nada"] = {
1232798,
1233118,
1233243,
1233248,
1260007,
1260061,
1260062,
1260063,
1260064,
1260082,
},
["Desactivar Forja de Maná"] = {
1232468,
},
["Miedo a las gaviotas"] = {
1232469,
},
["Kal'shin"] = {
1232474,
1232475,
},
["Recuerdo de época"] = {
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
["Desdeñosa"] = {
1232506,
},
["[DNT] Cancel Q07 Spells"] = {
1232511,
},
["Brewgarden - Cooking aura - Pretzels [DNT]"] = {
1232512,
},
["Recolector Arcano"] = {
1232518,
},
["[DNT] Summon Lothraxion"] = {
1232523,
1232530,
},
["[DNT] Lorewalker Cho Reading"] = {
1232526,
},
["Colocando el globo aerostático de festival"] = {
1232532,
},
["Marcar a Arator para DETENER el apoyo a elfo del Vacío"] = {
1232537,
},
["Poder irradiador"] = {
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
["Activador de repulsión"] = {
1232573,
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
["Arrebato volátil"] = {
1232611,
1243151,
},
["Pilares de luz"] = {
1232616,
},
["Doble aflicción"] = {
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
["Frenesí de corral"] = {
1232660,
1232661,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Fade Away (Hufton)"] = {
1232662,
},
["Esquife marino azur"] = {
1232668,
1232669,
},
["Cosmetic - Nod Off Standing Sleep Zzz"] = {
1232672,
},
["Aligned Views - Combat Phase"] = {
1232675,
},
["[DNT] Shared Health"] = {
1232682,
1232683,
1232687,
1282451,
1282452,
},
["Desvío de la Luz"] = {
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
["Globo aerostático de festival"] = {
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
["Égida rota"] = {
1232714,
1243705,
},
["[DNT] Aegis Tracker"] = {
1232715,
},
["[DNT] Stay A while - AAD Begin"] = {
1232716,
},
["[DNT] Name and Weapon Override: Voidwalker Baleguard"] = {
1232722,
},
["Invocar a Xy'guts"] = {
1232723,
},
["[DNT] Meta Jump Up"] = {
1232725,
1232727,
1232728,
1234717,
1234718,
1234719,
},
["Ayuda de Lindormi"] = {
1232726,
},
["Brewgarden - Cooking vehicle - Pretzels [DNT]"] = {
1232730,
},
["Silbato de ermitaño"] = {
1232731,
},
["Mantener a Xy'guts"] = {
1232732,
},
["Brewfest pretzels - leave vehicle [DNT]"] = {
1232733,
},
["Portavoz salvaje"] = {
1232739,
},
["12.0 Z4 - Bladeburrows - Void Touched Creature (DAS)"] = {
1232746,
},
["[DNT] [AUTOGEN] Add Decor 1080 To Storage"] = {
1232747,
},
["Llevar barril etéreo"] = {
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
["[DNT] Shrouding Allies"] = {
1232763,
},
["Llamada de terror de prole"] = {
1232765,
1232766,
1232767,
},
["[DNT] Void Dissolve Out/In 1 Second"] = {
1232768,
},
["Ocultando aliados"] = {
1232777,
},
["Atracción umbría"] = {
1232778,
1232779,
1232780,
1232787,
1232789,
1232790,
},
["Vaciedad detonante"] = {
1255392,
1255402,
1260057,
1260059,
},
["Emoción - Ataque desarmado"] = {
1232785,
},
["[DNT] Meditation Orb"] = {
1232786,
},
["[DNT] Meditation Missile"] = {
1232788,
},
["[Cinemática] La Caída"] = {
1232793,
},
["Montón de metal"] = {
1232804,
},
["[DNT] Unraveling Sands Override"] = {
1232809,
},
["[DNT] Check Remove Extra Legion Trash"] = {
1232811,
},
["Portal de obliterum"] = {
1232812,
1232813,
},
["[DNT]Flaming Wreckage"] = {
1232821,
},
["Arma artefacto \"de préstamo\""] = {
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
["Iniciativa de vecindario"] = {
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
["Poder cósmico fenomenal"] = {
1232888,
},
["Inspiración de Lycara"] = {
1232897,
},
["[DNT] AI Brain - Musician"] = {
1232911,
},
["[DNT] Ping Portal Clone"] = {
1232923,
},
["Segador de mantones"] = {
1232929,
},
["<DNT> Searing Light Aura [Unused]"] = {
1232930,
},
["Sangre de K'aresh"] = {
1232935,
1232940,
},
["[DNT] [AUTOGEN] Add Decor 1081 To Storage"] = {
1232936,
},
["[DNT] Shredclaw Collar"] = {
1232937,
},
["Alma resonante"] = {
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
["Escudo de Kourth"] = {
1232950,
},
["12.0 Max Campaign - Ch 1 - Dissolve out cosmetic aura"] = {
1232951,
},
["[DNT] [AUTOGEN] Add Decor 1083 To Storage"] = {
1232954,
},
["Precisión sin igual"] = {
1232955,
},
["[DNT] Quest Cancelled"] = {
1232956,
},
["Escudo de Puñomontañoso"] = {
1232962,
},
["Imagen de fase"] = {
1232964,
1232966,
1232970,
1232972,
1239901,
1239902,
1239924,
1239925,
},
["Recuperar tecnología robada"] = {
1233169,
1248988,
1249000,
},
["[DNT] Emote State - Sit"] = {
1233024,
},
["[DNT] Emote State - Sleep"] = {
1233026,
},
["Contaminación de oleada de Vacío"] = {
1233030,
},
["Phase Transition P2 -> P3"] = {
1233072,
},
["Singularidad oscura"] = {
1241296,
},
["Montar en tormengrajo"] = {
1233082,
},
["[DNT] I'm Busy (Moving Cancels)"] = {
1233090,
},
["Portal Infinito"] = {
1233091,
1233092,
1256360,
},
["Q07a - Gossip Controller Aura + Send Event + Drone Kill Credit [DNT]"] = {
1233094,
},
["Susurros del Vacío"] = {
1233436,
},
["[DNT] Shredclaw Leash"] = {
1233101,
},
["Desactivar fase final de la Forja de Maná"] = {
1233102,
},
["[DNT] Ping Alleria Gossip 1"] = {
1233106,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Summon (Hufton)"] = {
1233114,
},
["[DNT] Void Orb Cosmetic"] = {
1233117,
1255240,
},
["Reciclar pociones"] = {
1233129,
},
["Reciclar frascos"] = {
1233130,
},
["[DNT] Void Debuff"] = {
1233140,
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
["Sobrevuelo de fase"] = {
1233167,
},
["Ataduras Sagradas"] = {
1233178,
1233269,
},
["[DNT] Show Torentia Attention Widget"] = {
1233183,
},
["11.2 Ka'resh - Quest \"Stealing What is Ours\" - Packed Blue Berry (MDE)"] = {
1233192,
},
["Cólera aferrada"] = {
1233194,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q2Q3 Accepted (DAS)"] = {
1233200,
},
["Sinergia de síntesis"] = {
1233201,
1233203,
1233205,
1233206,
},
["Empaquetando"] = {
1233208,
1289052,
},
["Invocar a Agapito Azulito"] = {
1233210,
1233211,
},
["Conjunto común"] = {
1233212,
},
["Indumentaria inusual"] = {
1233213,
},
["Bruja común"] = {
1233215,
},
["Bruja poco común"] = {
1233216,
},
["Bruja inusual"] = {
1233217,
},
["Bruja épica"] = {
1233219,
},
["Bruja legendaria"] = {
1233221,
},
["Asesino poco común"] = {
1233228,
},
["Cazador inusual"] = {
1233229,
},
["Asesino legendario"] = {
1233234,
},
["Asesino épico"] = {
1233235,
},
["Cazador común"] = {
1233236,
},
["Invocar importación huida"] = {
1233240,
1233241,
1233244,
1233245,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q4Q5 Accepted (DAS)"] = {
1233246,
},
["[DNT] Claim Mantle Cosmetic Explosion"] = {
1233251,
},
["[DNT] Reveal Decimus with Alleria"] = {
1233254,
},
["Explosión de ampollas"] = {
1233256,
1243000,
1243748,
1259184,
1259225,
1259234,
1259455,
1269301,
1272787,
1272790,
1275571,
1275572,
1307375,
1307376,
},
["Start Conversation if conditions are tru e[DNT]"] = {
1233258,
},
["Activate Manaforge 02"] = {
1233260,
},
["Depósito de Información Segura Contenida y Organizada"] = {
1233642,
1233644,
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
["Disco de acrecentamiento"] = {
1233266,
1233397,
},
["Eclipse lunar"] = {
1233272,
},
["Invocar ratones"] = {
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
["[DNT] Alleria Arrow Cone"] = {
1233306,
},
["Ofrecer kafaccino"] = {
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
["Eclipse solar"] = {
1233346,
},
["Rasgadura de mantón"] = {
1233352,
},
["Anulación de Eclipse lunar"] = {
1233353,
},
["[DNT] Name and Weapon Override: Seething Ultradon"] = {
1233356,
},
["Núcleo Arcano erradicador"] = {
1240896,
1241847,
1241899,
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
["Chillido enloquecido"] = {
1233398,
},
["[DNT] Hold Paraso/Umbrellal - Random Color"] = {
1233413,
},
["11.2 Delves - Fungarians01 - V04 - Final Boss: Squish (Hufton)"] = {
1233440,
},
["Test Cone [DNT]"] = {
1233441,
},
["Sujetando un ratón"] = {
1233446,
1233449,
1234003,
},
["Esencia Arcana"] = {
1233450,
},
["Desenfreno rodante"] = {
1233460,
1233461,
1234099,
1234100,
},
["Void Beam to Bunny [DNT]"] = {
1233469,
},
["Atadura umbría"] = {
1233482,
1233953,
},
["Tajo y corte"] = {
1233471,
1233472,
1233474,
1269413,
1311778,
},
["Locus-Walker Gives [DNT]"] = {
1233473,
},
["Runa de sangre"] = {
1233480,
1233572,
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
["Pasta de ratón"] = {
1233499,
},
["[DNT] Cosmetic Relic Aura"] = {
1233522,
},
["[DNT] Relic Channel"] = {
1233524,
},
["Inicio de disolver Sagrado"] = {
1233527,
1233824,
1278134,
},
["Nerubian Child - Mount Spell"] = {
1233530,
1234581,
},
["[DNT] Cancel Lothraxion"] = {
1233531,
1233532,
},
["Triturar defensa"] = {
1233535,
},
["[DNT] Cancel Alleria"] = {
1233536,
1233537,
},
["[DNT] Cancel Arator"] = {
1233540,
1233541,
},
["Robando suministros"] = {
1233555,
},
["Densidad"] = {
1233557,
},
["[DNT] Cosmetic Fog"] = {
1233565,
1235240,
},
["Inquisidor inusual"] = {
1233568,
},
["[DNT] 12.0 - Housing - NI - Friend of the Grummles - Global Credit"] = {
1233574,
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
["Flecha golpeplata"] = {
1257540,
1257575,
1259872,
1278954,
},
["Audiencia de Hora de contar historias"] = {
1233604,
},
["Crear zona de Hora de contar historias"] = {
1233611,
},
["Cosmetic - Sleep Zzz - Breath - (JKM)"] = {
1233626,
},
["[DNT] Missile Test"] = {
1233634,
},
["Engendrar madera"] = {
1233635,
1233638,
},
["Teletransporte a casa"] = {
1233637,
},
["Sopa de champiñones sabrosos"] = {
1233641,
},
["Prisma abisal"] = {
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
["Conjunto legendario"] = {
1233686,
},
["Conjunto poco común"] = {
1233687,
},
["[DNT] Collector Channel"] = {
1233688,
},
["Residuo plateado"] = {
1235013,
1235014,
1235015,
1239647,
},
["11.2 Delves - Fungarians01 - V04 - Power Pylon: Summon Collision (Hufton)"] = {
1233692,
},
["Escoltando a Nadia"] = {
1233697,
},
["Invocar a Nadia"] = {
1233698,
},
["Infinidisco de Naran"] = {
1233775,
1234283,
},
["[DNT] Cosmetic - Sleeping Frog"] = {
1233776,
},
["Mirada vigilante de Nadia"] = {
1233779,
},
["Wall Visual Stalker 6 Beam"] = {
1233780,
},
["Marcar a Nadia para que te sane"] = {
1233781,
},
["[DNT] Cancel SAW"] = {
1233785,
},
["Terreno helado"] = {
1233786,
},
["Mano oscura"] = {
1233787,
},
["Wall Visual Stalker 7 Beam"] = {
1233796,
},
["Arco etéreo en fase"] = {
1233800,
1233803,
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
["Atrapar lince"] = {
1233806,
1233821,
},
["Paso de falla"] = {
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
["Perturbar mente"] = {
1233857,
},
["[DNT] Burning Spectator"] = {
1233858,
},
["[DNT] Summon Legion Portal"] = {
1233859,
},
["Aureola nula"] = {
1238183,
},
["Marcar a Nadia para Caída lenta"] = {
1233874,
},
["12.0 Max Campagn - Ch 1 - Q07 - COSMETIC - Void Ambiance"] = {
1233879,
},
["Marcar a Nadia para su destino junto a Alleria"] = {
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
["[DNT] Override Name: Training Dummy + Chained"] = {
1233907,
},
["12.0 Max Campaign - Q09 - Alleria Confronts Turalyon (ACT) - Placeholder Scrolling Text TLS [DNT]"] = {
1233910,
},
["[DNT] Equip Artifact"] = {
1245110,
1265482,
},
["Deriva"] = {
1233916,
},
["[DNT] Remix Artifact Weapon"] = {
1250213,
},
["Marcar liberación de elfo del Vacío"] = {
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
["Resguardo del Vacío"] = {
1233960,
1239268,
1249246,
1259118,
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
["Golpe de Aguasnegras"] = {
1233980,
},
["Marcar carnaza etérea"] = {
1233985,
},
["[DNT]Fall Damage Reduction Aura"] = {
1233994,
},
["Rugido del lince"] = {
1233995,
},
["Sostener herramienta de minería"] = {
1234001,
},
["Viento del águila"] = {
1234004,
},
["Embestida Sagrada"] = {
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
["Environment Test"] = {
1234023,
},
["Portal: Regreso a Dalaran"] = {
1234038,
},
["DNT Repeatable Event - Dastardly Duos - Firework Tank (Pyro Machine) Death"] = {
1234043,
},
["[DNT] Beam Origin"] = {
1234045,
},
["Temblor de las Sombras"] = {
1234053,
},
["Revitalización de maná"] = {
1234059,
1234311,
},
["Azote de cerveza"] = {
1234060,
},
["Montón de carne"] = {
1234070,
},
["Persuadiendo"] = {
1234073,
},
["Coax Pet Ping (DNT)"] = {
1234075,
1234080,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Teleport (RPS)"] = {
1234076,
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
["[DNT] [AUTOGEN] Add Decor 1120 To Storage"] = {
1234095,
},
["[DNT] [AUTOGEN] Add Decor 1121 To Storage"] = {
1234096,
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
["Llevando una vela interesante"] = {
1234107,
},
["[DNT] Scry Outline Hostile"] = {
1234111,
},
["[DNT] Scrying Outline Target - Hostile"] = {
1234112,
},
["Cúpula de la vanguardia (pequeña)"] = {
1234122,
},
["Invocaciones del Vacío"] = {
1234124,
},
["Cúpula de la vanguardia (grande)"] = {
1234125,
},
["Establecerse en todas las fases"] = {
1234135,
},
["Colección de rayas de maná completada"] = {
1234190,
},
["Abandonar colección de rayas de maná"] = {
1234191,
},
["Salir de la casa"] = {
1234193,
},
["Separando"] = {
1234201,
},
["Montón de champiñones"] = {
1234216,
},
["[DNT] Summon Plants"] = {
1234221,
1234224,
},
["Sacos de la espalda"] = {
1234223,
},
["Suministros caducados"] = {
1234233,
1234730,
1234738,
1234843,
},
["Distorsión gravitacional"] = {
1234242,
},
["Gravedad aplastante"] = {
1234243,
},
["Gravedad invertida"] = {
1234244,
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
["Bonus por multijefe"] = {
1234250,
},
["Manteniendo portal"] = {
1234257,
1241593,
},
["Ritual Nocheterna"] = {
1234258,
1234259,
},
["Colapso Cósmico"] = {
1234261,
1234263,
1234264,
1234270,
1234271,
1234273,
1247002,
},
["Fragilidad cósmica"] = {
1234266,
},
["Tranquilizando"] = {
1234267,
1251519,
1287985,
},
["Desvelar ilusión"] = {
1234272,
},
["Navegar a Bel'ameth"] = {
1234276,
},
["[DNT] Artifact Weapon"] = {
1234277,
},
["Presentar arco"] = {
1234278,
1234280,
1234285,
1248263,
1248264,
},
["Ofrenda de la Poza de la Luna"] = {
1234279,
1234288,
1248262,
},
["Presentar Thas'alann"] = {
1234282,
},
["[DNT] Arena Phase Transition - Begin - Transition Blocker"] = {
1234284,
},
["Entereza de los Monte Alto"] = {
1234432,
1234683,
},
["Invocar a Imperatus"] = {
1234289,
},
["Mantener a Imperatus"] = {
1234291,
},
["[DNT] Phase Transition - Pt 02c - Fog of War"] = {
1234294,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Pulse (Hufton)"] = {
1234295,
},
["Blaa"] = {
1234300,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Port relative"] = {
1234301,
},
["Disposición desafiante"] = {
1234308,
},
["Inspiración desafiante"] = {
1234309,
},
["Explosión de fotones"] = {
1234328,
},
["[DNT] Battlefield Portal Cosmetic"] = {
1234322,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static (Hufton)"] = {
1234330,
},
["Erupción mental"] = {
1234348,
},
["Inspiración Arcana"] = {
1234351,
1242146,
},
["¡Soy mis cicatrices!"] = {
1234357,
1241996,
1242022,
},
["Toque de malicia"] = {
1234362,
1245385,
},
["Marea tormentosa"] = {
1234372,
1234373,
1234374,
1234375,
1234376,
1241854,
1241867,
1242524,
1242563,
1242627,
},
["Leña drógbar"] = {
1234377,
1234378,
1234379,
1234380,
1234381,
},
["Llama de Valhallas"] = {
1234387,
1234388,
1234389,
1234390,
1234391,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234407,
1234408,
1234409,
1234410,
},
["Almas de los graznidos"] = {
1234427,
},
["Cosmetic - EmoteTalkSubdued"] = {
1234523,
},
["Puerta etérea vinculada al maná"] = {
1234692,
},
["[DNT] Arator Attack"] = {
1234528,
},
["Fauces cósmicas"] = {
1234529,
1234533,
},
["[DNT] Arator Shield"] = {
1234530,
},
["Eterizar"] = {
1234535,
},
["Salto del Vacío"] = {
1234538,
1234555,
1248206,
1248207,
},
["Mirada dimensional"] = {
1234539,
1234543,
},
["Tormentor Presence [DNT]"] = {
1234544,
},
["Catástrofe de hendidura plateada"] = {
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
["Tromba golpeplata"] = {
1276210,
1276211,
},
["Infusión Cósmica"] = {
1234571,
},
["Ataduras"] = {
1234576,
1234577,
1234578,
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
["[DNT] [AUTOGEN] Add Decor 1156 To Storage"] = {
1234622,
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
["[DNT] [AUTOGEN] Add Decor 1169 To Storage"] = {
1234635,
},
["[DNT] [AUTOGEN] Add Decor 1170 To Storage"] = {
1234636,
},
["[DNT] [AUTOGEN] Add Decor 1172 To Storage"] = {
1234638,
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
["Pilón de ataque etéreo"] = {
1235599,
},
["[DNT] Alleria + Lothraxion Arrive - Conditional Event"] = {
1234676,
},
["Pilón de defensa de los etéreos"] = {
1234678,
},
["Brewgarden - Cooking vehicle - Brew [DNT]"] = {
1234679,
1240479,
},
["Brewgarden - Cooking aura - Brew [DNT]"] = {
1234680,
1240480,
},
["Fuerza pétrea"] = {
1234685,
},
["Lanza vinculasombras"] = {
1234777,
1237877,
},
["Armonización reshii"] = {
1234690,
},
["Boss Root [DNT]"] = {
1234693,
},
["Machacador de grano"] = {
1234697,
1240481,
},
["Cielos adversos"] = {
1234707,
1320787,
},
["Purificar la cámara"] = {
1234713,
1234733,
1235510,
},
["Antena astral"] = {
1239640,
},
["Ranura de reliquia de escarcha vacía"] = {
1234716,
},
["No Stealth"] = {
1234721,
},
["Embate primigenio"] = {
1234729,
},
["Ósmosis del Vacío"] = {
1234735,
},
["Champiñón podrido"] = {
1234740,
1245569,
},
["Crear cesta de pescado"] = {
1234748,
},
["Embate con losa"] = {
1234753,
1234778,
},
["Boss Body Connection [DNT]"] = {
1234757,
},
["[DNT] Screenshake and Kill Credit"] = {
1234764,
},
["Especialización de armadura"] = {
1234769,
},
["Colisión de ola profunda"] = {
1234771,
},
["Cancelar todas las EAB por etiqueta"] = {
1234779,
},
["[DNT] Phase Transition - Pt 00 - Cover"] = {
1234781,
},
["Marga fértil"] = {
1234782,
1253657,
1253669,
},
["Start Trail 01 (DNT)"] = {
1234784,
1305205,
},
["Reforzar barrera"] = {
1234788,
},
["[DNT] Phase Transition - Pt 01 - Stun + Sanctuary"] = {
1234789,
},
["Superar la adversidad"] = {
1234791,
},
["[DNT] Phase Transition - Pt 02a - Screen Fade + Teleport"] = {
1234794,
},
["[DNT] summon grain"] = {
1234795,
1240482,
},
["Trasladarse"] = {
1234796,
1234814,
1234818,
1242880,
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
["Follow Trail 02 (DNT)"] = {
1234828,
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
["[DNT] Warp Stalker Clone"] = {
1234844,
},
["Carrerilla siembraluz"] = {
1234850,
1234851,
1234858,
1235373,
1235542,
},
["Sifón de gravedad"] = {
1234853,
1234923,
},
["Devolver Luz"] = {
1234861,
},
["Control del Vacío"] = {
1234867,
1234868,
1234869,
1287503,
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
["[DNT] Traits Changed"] = {
1234909,
},
["[DNT] Phase Transition - Alleria - Jump Charge"] = {
1234911,
},
["Ranura de reliquia vil vacía"] = {
1234912,
},
["Ranura de reliquia de hierro vacía"] = {
1234913,
},
["Ranura de reliquia de fuego vacía"] = {
1234914,
},
["[DNT] Phase Transition Bunny Cosmetiic"] = {
1234916,
},
["El Vacío: creación"] = {
1234921,
1234925,
},
["Orden de arresto"] = {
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
["Control de temperatura"] = {
1234938,
1240468,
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
["Cancel Unfriendly Skies [DNT]"] = {
1234970,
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
["Núcleo de Vacío diamantino"] = {
1239233,
1239234,
},
["Bind"] = {
1235008,
},
["[DNT] Legion Remix Start"] = {
1235009,
},
["Añadir una pizca de lúpulo"] = {
1235019,
1240484,
},
["[DNT] End Run"] = {
1235025,
},
["Cosmetic Portal Back Piece [DNT]"] = {
1235036,
},
["Medidas ingeniosas"] = {
1235037,
1235065,
1235066,
1235072,
1235075,
1235076,
1253185,
1253193,
1253194,
},
["Mano derecha roja"] = {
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
["Actitud inquebrantable"] = {
1235047,
},
["[DNT] Shatter Fates"] = {
1235069,
},
["Aguardar a la espera"] = {
1235091,
},
["[DNT] Ability Cover"] = {
1235098,
},
["Suministros rebosantes"] = {
1235105,
},
["[DNT]Soulfire Convergence"] = {
1235112,
1245008,
},
["Reshii planeador"] = {
1235114,
1238981,
1238982,
},
["Bramido potente"] = {
1235125,
1235127,
},
["Embate de púa de hueso"] = {
1235192,
},
["Tremorraíz"] = {
1235131,
1235135,
1235142,
},
["Garrote de guerra"] = {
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
["[DNT] [AUTOGEN] Add Decor 1244 To Storage"] = {
1235148,
},
["Manipular olvido"] = {
1235149,
},
["Glasses Test [DNT]"] = {
1235160,
},
["Start Conversation: Ch 2 Q01 Innkeeper [DNT]"] = {
1235166,
},
["Invocar cangrejos de la Tierra Enraizada"] = {
1235168,
},
["Bendición de Jan'alai"] = {
1235170,
1235186,
1235508,
},
["Crecimiento ancestral"] = {
1235171,
1235175,
},
["Cangrejo de raíz"] = {
1235172,
},
["[DNT] Light Barrier Aura"] = {
1235174,
},
["Estado etéreo"] = {
1235176,
},
["Golpeado por el Vacío"] = {
1235182,
},
["Abandonar vehículo (0,3 s)"] = {
1235184,
},
["<DNT> Fire Particles"] = {
1235185,
},
["Entrada de maná"] = {
1235189,
1235222,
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
["[DNT] [AUTOGEN] Add Decor 1247 To Storage"] = {
1235198,
},
["Cometa del Vacío"] = {
1235200,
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
["[DNT] Landing Slowfall"] = {
1235220,
},
["Filamento de anomalía"] = {
1235238,
1235239,
},
["Invocar anomalía de pescador"] = {
1235228,
},
["Inicio de disolver Vacío cósmico"] = {
1235229,
},
["Start Conversation: Q02 Quest Accept [DNT]"] = {
1235247,
},
["<DNT> Target of Halazzi"] = {
1235248,
1235588,
},
["Golpe de lince"] = {
1235250,
},
["Carga de fase"] = {
1235256,
1235259,
1235260,
1235267,
1235269,
1235281,
},
["[DNT] Falling"] = {
1235274,
1235275,
1320228,
},
["[DNT] [AUTOGEN] Add Decor 1251 To Storage"] = {
1235287,
},
["[DNT] Frayed Thread Burst"] = {
1235289,
},
["Simulacro de fabricación"] = {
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
["Purgado de Dalaran"] = {
1235300,
},
["Sentimiento de culpa"] = {
1235301,
1269937,
},
["Puerta umbría"] = {
1235302,
1235463,
1235466,
1235467,
},
["Abrazo de la Presagista"] = {
1235303,
1235468,
1243348,
},
["[DNT] Bugfix Spell"] = {
1235309,
1235311,
},
["Tubo de escape"] = {
1235313,
},
["Servir sopa"] = {
1235314,
1240306,
},
["Servir pretzel"] = {
1235315,
1235668,
1240303,
1240545,
},
["El cliente quiere sopa"] = {
1235319,
1240308,
},
["El cliente quiere un pretzel"] = {
1235323,
1235667,
1240309,
1240544,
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
["Indicador de misión - Mapa de elección de zona"] = {
1235365,
},
["Prisión cósmica"] = {
1235370,
},
["Llevando un fragmento de Beledar"] = {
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
["Recompensa por paciencia"] = {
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
["Ethereal Seamless Transfer Screen Effect (DNT)"] = {
1235389,
1249575,
},
["Efectos visuales desvinculados"] = {
1235398,
},
["Atravesado por una púa de hueso"] = {
1235405,
},
["Invocar regalo"] = {
1235406,
},
["Silkworm Phase Transition Trigger [DNT]"] = {
1235410,
},
["Colocar estrella polar"] = {
1235412,
},
["Invocar regalo con travesura"] = {
1235417,
},
["Silkworm Body Anim Override [DNT]"] = {
1235418,
},
["Fuente de la Oscuridad"] = {
1235419,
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
["Depositar cerveza"] = {
1235475,
1236298,
1240541,
1240543,
},
["Cerveza"] = {
1235477,
1236299,
1240540,
1240542,
},
["Depositar sopa"] = {
1235478,
1236295,
1240516,
1240518,
},
["Sopa"] = {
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
["Depositar pretzel"] = {
1235482,
1236218,
1240520,
1240523,
},
["Pretzel"] = {
1235483,
1236219,
1240521,
1240522,
},
["Brewgarden Completed [DNT]"] = {
1235489,
1239873,
},
["Chorro astrofísico"] = {
1235490,
1235491,
1237089,
},
["[DNT] Remix Intro Complete"] = {
1235495,
},
["Ocultarse en arbusto"] = {
1235496,
},
["Seamless Transfer (DNT)"] = {
1235501,
1235502,
},
["<DNT> Jan'alai visibility"] = {
1235505,
},
["Copas espesas"] = {
1235509,
1265395,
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
["Marca de vesania"] = {
1235527,
},
["Añadiendo lúpulo"] = {
1235528,
1235547,
1240483,
1240488,
},
["Dejar de añadir lúpulo"] = {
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
["Modulación de fase"] = {
1235535,
1235578,
1235580,
1246807,
1249482,
1249679,
},
["Añadir un poco de lúpulo"] = {
1235540,
1240493,
},
["Ajuste de fase"] = {
1235541,
1235543,
1235573,
1235575,
1246329,
},
["Tormento glacial"] = {
1235548,
},
["Hendidura"] = {
1235552,
1235555,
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
["Haz de floración de Luz"] = {
1235564,
1235577,
},
["Phase Conduit - Phase"] = {
1235569,
},
["Portal al distrito residencial de la Horda"] = {
1235590,
1288632,
},
["Portal al distrito residencial de la Alianza"] = {
1235595,
1288631,
},
["Bendición de Akil'zon"] = {
1235600,
1235602,
1235605,
},
["Trigger for Lor'themar Moment [DNT]"] = {
1235603,
},
["Canalizando el poderío de Akil'zon"] = {
1235609,
},
["[DNT] Broker Glow"] = {
1235612,
},
["Canalizando el poderío de Halazzi"] = {
1235618,
},
["Canalizando el poderío de Jan'alai"] = {
1235619,
},
["Erupción de singularidad"] = {
1235622,
1235624,
},
["Borrasca enfurecida"] = {
1235623,
1235625,
1235638,
1270809,
1296649,
},
["Ojo negro"] = {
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
["Hojaespina"] = {
1235640,
1235865,
1238066,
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
["Fanatismo cegador"] = {
1235659,
},
["[DNT] Guide"] = {
1235662,
},
["Alliance Wagon Decoration [DNT]"] = {
1235663,
},
["Soltar pretzel"] = {
1235671,
1236300,
1240546,
},
["Serving Tutorial - Plate Visual [DNT]"] = {
1235672,
},
["Mundo roto"] = {
1235674,
1236617,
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
["Gloria de la cacería interminable"] = {
1235683,
},
["Presencia de domanaar"] = {
1235686,
1235691,
},
["[DNT] Dummy Aura - Pretzel Cooking Table"] = {
1235687,
1240502,
},
["Fatiga de domanaar"] = {
1235688,
},
["Phase Diving - Tutorial - On Quest Accept - Event"] = {
1235690,
},
["Ajustar energía a un 10%"] = {
1235701,
},
["Anuncio de carga"] = {
1235709,
},
["Amasar la masa"] = {
1235710,
},
["Dejar de amasar la masa"] = {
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
["La Nada"] = {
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
["Adding Hops [DNT]"] = {
1235727,
},
["Atiborrado de Luz"] = {
1235729,
},
["Orweyna Stay Awhile Heard [DNT]"] = {
1235732,
},
["Caído del asteroide"] = {
1235740,
1235742,
},
["Magister Token Turn-In [DNT]"] = {
1235741,
},
["Crecimiento de flor de Luz"] = {
1235751,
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
["Presión galáctica"] = {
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
["Arcane Bombardment - Ping Bridge Enemy [DNT]"] = {
1235768,
},
["Pilón etérico"] = {
1235821,
},
["Añadir un puñado de lúpulo"] = {
1235781,
1240494,
},
["Púa gélida rompedora"] = {
1235783,
1235786,
1235792,
1235795,
},
["Injertado con sombra"] = {
1235785,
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
["Falla de plasma"] = {
1235798,
},
["Anillo de defensa"] = {
1235799,
},
["Vitalidad Arcana"] = {
1235801,
1235804,
},
["Tierra agostada por la Luz"] = {
1235814,
},
["Add Load Need [DNT]"] = {
1235824,
},
["Runa de Polimorfia"] = {
1235825,
1235830,
},
["Posición de defensa"] = {
1235831,
},
["Amasar"] = {
1235845,
1240514,
},
["Amasar masa"] = {
1235846,
1240507,
},
["[DNT] Dummy Aura - Kneading complete"] = {
1235847,
1240506,
},
["Antorcha de morador del páramo"] = {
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
["Añadir sal"] = {
1235857,
1240505,
},
["Cocinar la masa"] = {
1235860,
1240504,
},
["Despliegue de defensas"] = {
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
["Removiendo la olla"] = {
1235866,
1235867,
1240525,
1240529,
},
["Dejar de remover"] = {
1235868,
1240535,
},
["Caos rezumante"] = {
1235872,
1235874,
1235876,
},
["Stacks of Stirs [DNT]"] = {
1235873,
1240524,
},
["Remover en el sentido opuesto a las agujas del reloj"] = {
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
["Encolerizado"] = {
1235879,
},
["Remover en el sentido de las agujas del reloj"] = {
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
["Void Lure EAB - For Boss Summon [DNT]"] = {
1235961,
},
["Barricada de Luz"] = {
1235968,
1244096,
},
["Barrera de Vacío vengativa"] = {
1235973,
},
["Meter perro en la cesta"] = {
1235978,
},
["Temblor de pantalla (todo en 40 m)"] = {
1235979,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Dome - Sound Squisher"] = {
1235984,
1329330,
1329371,
1329377,
},
["Adorno ilusorio: Luz floreciente"] = {
1236743,
},
["Adorno ilusorio: Abrazo de la Naturaleza"] = {
1236744,
},
["Adorno ilusorio: Tocado por el Vacío"] = {
1236745,
},
["Relámpagos cargados"] = {
1236108,
1236109,
1236110,
1241244,
},
["Descargas cauterizadoras"] = {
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
["Cadena crítica"] = {
1236123,
1236142,
1236272,
1241246,
},
["Ráfaga de chispas"] = {
1236124,
1236144,
1236273,
1236936,
1241251,
},
["Corriente eléctrica"] = {
1236129,
1236148,
1236276,
1236937,
1236961,
1241243,
},
["Light Portal Visual [DNT]"] = {
1236171,
},
["Entrega de semilla"] = {
1236180,
},
["Runa de Fuerza explosiva"] = {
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
["Vuelo galáctico"] = {
1236213,
1236230,
1239538,
1252823,
1260268,
1260355,
},
["Alleria Brisaveloz"] = {
1236216,
1241842,
1279163,
1279170,
1279171,
1282498,
},
["Salto rompedunas"] = {
1236244,
1236247,
},
["Death Knight Deathbringer 11.2 Class Set 4pc"] = {
1236992,
},
["Resbalando y deslizándose"] = {
1236274,
},
["Step 3 Cancel Auras for Boss Fight [DNT]"] = {
1236288,
1252660,
},
["Cólera de la ventisca"] = {
1236323,
},
["Soltar sopa"] = {
1236301,
},
["Kill Credit - puzzle 1 - solved [DNT]"] = {
1236303,
},
["[DNT] Dummy Spell"] = {
1236316,
1237358,
1240495,
1240536,
1287361,
1294128,
1294129,
1294247,
},
["Apply RPE Walking (DNT)"] = {
1236321,
},
["Runa de Estasis"] = {
1236322,
1236575,
},
["Canalizando el poderío de Nalorakk"] = {
1236325,
},
["Ver siguiente aventura"] = {
1236329,
},
["[DNT]Frost Cosmetic Missiles"] = {
1236341,
1236344,
},
["Preparando el golpe"] = {
1236342,
},
["Gancho del detective del puerto"] = {
1236346,
},
["Bendición de Nalorakk"] = {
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
["Evoker Scalecommander 11.2 Class Set 2pc"] = {
1237201,
},
["Renovar aliado"] = {
1236386,
},
["Protección de barrera"] = {
1236388,
1236561,
},
["Shaman Farseer 11.2 Class Set 2pc"] = {
1238285,
},
["Shaman Stormbringer 11.2 Class Set 4pc"] = {
1238156,
},
["Vara de cobre refulgente con runas"] = {
1236486,
},
["Vara de plata brillante con runas"] = {
1236487,
},
["Varita de tejehechizos thalassiano"] = {
1236489,
},
["Gran enfoque de magister"] = {
1236490,
},
["Aceite de fénix thalassiano"] = {
1236491,
},
["Aceite del alba"] = {
1236492,
},
["Exhalación Cósmica"] = {
1236497,
1251624,
},
["Ciudadela de Tormentarion"] = {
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
["Gancho de detective del puerto 2"] = {
1236506,
},
["Blood Elf - Hold Scroll [DNT]"] = {
1236507,
},
["[DNT] Add to Scenario Defense"] = {
1236535,
},
["Detección vil"] = {
1236550,
1238072,
},
["[DNT] Cosmic Void Warning"] = {
1236552,
},
["Sentidos viles"] = {
1236553,
},
["Inicio de disolver Vacío cósmico + Puf"] = {
1236555,
1247918,
},
["<DNT> Explosion Visual"] = {
1236562,
},
["Pelaje canoso"] = {
1236564,
},
["Cascos acelerados"] = {
1236565,
},
["Animación de mantener"] = {
1236569,
},
["Baluarte Arcano"] = {
1260783,
1293677,
},
["Q04a - Area - Rift of Aln - Summon En'liahn [DNT]"] = {
1236577,
},
["Runa de Desintegración"] = {
1236583,
},
["[DNT] Phase Diving Interactible"] = {
1236585,
},
["Erupción glotona"] = {
1236586,
1239791,
1243310,
},
["[DNT]Container Spawn Visual"] = {
1236588,
},
["Encantamiento alegre - Terráneo"] = {
1236594,
},
["Aparición de armario pequeño 1"] = {
1236595,
1236596,
},
["Generic - Test Mount - Gearglider Player Standing Position"] = {
1236604,
},
["Generic - Test Mount - Kah, Legend of the Deep Player Position"] = {
1236606,
},
["Llevando libros"] = {
1236611,
},
["Plata y Vacío"] = {
1236612,
1236621,
},
["Summon Bruvk (DNT)"] = {
1236619,
1236620,
},
["D3SP-0-J4-D0-R mini"] = {
1236625,
},
["Lanzando calabazas"] = {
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
["Ayuda de Elune"] = {
1236644,
1249464,
},
["[DNT]Telekinetic Onslaught"] = {
1236649,
1236682,
1236751,
1236752,
1236753,
1236755,
},
["Raíces sangrespina"] = {
1236650,
1236695,
1236696,
1236717,
1258814,
1259364,
},
["[DNT] Health Tracker Aura"] = {
1236653,
},
["Colapsando el desgarro"] = {
1236657,
},
["Enviando a casa"] = {
1236659,
},
["Horde Wagon Decoration [DNT]"] = {
1236664,
},
["Summon Pumpkin (DNT)"] = {
1236666,
},
["En cautiverio"] = {
1236668,
1239676,
},
["Querido"] = {
1236669,
},
["Desenfreno despedazador"] = {
1236671,
},
["[DNT]Erupting Torment"] = {
1236674,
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
["Disolución umbría"] = {
1237677,
},
["Piezas destrozadas"] = {
1236699,
},
["Ojos del águila"] = {
1236700,
1236701,
},
["Tejido eterno"] = {
1236703,
1236705,
1236710,
},
["Marca del magister"] = {
1236707,
1236708,
},
["Rugido de clamaespinas"] = {
1236709,
1236715,
},
["Fragmento de singularidad"] = {
1236714,
1236716,
},
["Aparición de armario pequeño 2"] = {
1236718,
1236719,
},
["Potenciado con núcleo"] = {
1236720,
1266014,
},
["Precisión de Jan'alai"] = {
1236724,
1236725,
1241722,
},
["Tenacidad del alma-mundo"] = {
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
["Fuerza de Halazzi"] = {
1236733,
1236734,
1241721,
},
["Cuna del alma-mundo"] = {
1236735,
1236736,
1241724,
},
["Égida del alma-mundo"] = {
1236737,
1236738,
1241725,
1261443,
},
["Llamas de los sin'dorei"] = {
1236739,
1236740,
1241728,
},
["Agudeza de los ren'dorei"] = {
1236741,
1236742,
1241710,
},
["Pisotón verdeante"] = {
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
["Géiser Arcano"] = {
1236770,
1236774,
1236779,
1236780,
1236782,
},
["Leave (DNT)"] = {
1236773,
},
["Llama interior"] = {
1236776,
1242745,
1242747,
},
["Toma capón"] = {
1236781,
},
["Nexo quebradizo"] = {
1236784,
},
["Nexo imbuido de Vacío"] = {
1236785,
},
["Escuchar a escondidas"] = {
1236789,
1236790,
1236791,
1236793,
1236794,
1236795,
},
["Actuando discretamente"] = {
1236796,
1236797,
1236798,
},
["Furia del vacío"] = {
1236802,
},
["Poder de los domanaar"] = {
1236804,
},
["Inventiva de los domanaar"] = {
1236805,
},
["Favor de la dríade"] = {
1236807,
1252024,
},
["Absorber poder"] = {
1236811,
},
["[DNT] Gain Power"] = {
1236812,
},
["Cover Credit [DNT]"] = {
1236820,
1237130,
},
["Núcleo potenciado"] = {
1236824,
},
["Preparándose para el salto"] = {
1236829,
},
["[DNT] Preparing to Jump"] = {
1236832,
},
["Golpe practicado"] = {
1236849,
},
["[Do not use][DNT]Become Tank"] = {
1236876,
},
["¿Acariciando...?"] = {
1236883,
},
["Runa vantus: Forja de Maná Omega"] = {
1236889,
1236890,
1236891,
},
["Runa vantus: Centinela del plexo"] = {
1236892,
1236900,
},
["Runa vantus: Loom'ithar"] = {
1236893,
1236901,
},
["Runa vantus: Vinculadora de almas Naazindhri"] = {
1236894,
1236902,
},
["Runa vantus: Tejeforjas Araz"] = {
1236895,
1236903,
},
["Runa vantus: Los cazaalmas"] = {
1236896,
1236904,
},
["Runa vantus: Fractillus"] = {
1236897,
1236905,
},
["Runa vantus: Rey-nexo Salhadaar"] = {
1236898,
1236906,
},
["Runa vantus: Dimensius el Devoratodo"] = {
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
["Quemando a los caídos"] = {
1236934,
},
["Sobrecarga crítica"] = {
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
["Poder absorbido"] = {
1236951,
},
["[DNT]Statue Collision"] = {
1236960,
},
["[DNT] Emote Replacement - Duck"] = {
1236963,
},
["Carcaj contagiado"] = {
1236975,
1236976,
},
["[DNT]Anti-Exploit Area Trigger"] = {
1236977,
1241143,
},
["[DNT] Test Sound Void Channel Beam"] = {
1236980,
},
["Recolectar luz de luna"] = {
1236989,
},
["Difusión de luz de luna"] = {
1236990,
},
["Alma potenciada"] = {
1236996,
},
["Crystal [DNT]"] = {
1236999,
},
["Conexión"] = {
1237007,
},
["[DNT] Test Sound Void Channel Omni"] = {
1237026,
},
["Picadura de acechador del Vacío"] = {
1238180,
},
["Infusión de violencia"] = {
1237044,
1239595,
1239597,
},
["Orden de los domanaar"] = {
1237050,
1237070,
},
["Kneel (DNT)"] = {
1237057,
},
["Fall to Void [DNT]"] = {
1237066,
},
["Frenesí enloquecido por la Luz"] = {
1237073,
},
["Embate voraz"] = {
1331742,
},
["Repulsión de resguardo"] = {
1237085,
},
["Llevar arma de madera de Luz"] = {
1237087,
1263750,
},
["Oleada de visión de la nada"] = {
1237088,
},
["Mirada sedienta de sangre"] = {
1237090,
1237091,
1237092,
1253410,
1253418,
1257310,
},
["Energía de fase"] = {
1237096,
},
["Consumo del alma-mundo"] = {
1237102,
1237111,
},
["[DNT] Ping Roots"] = {
1237112,
},
["Detonación desatada"] = {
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
["Ídolo de oso"] = {
1237132,
1237133,
},
["Tomando el núcleo"] = {
1237139,
},
["[DNT] Ping Followers - Photo Spot"] = {
1237141,
},
["[DNT] Match Leader's Facing"] = {
1237143,
},
["Simulación de falla"] = {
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
["Incisión"] = {
1237166,
1237167,
1237267,
},
["[DNT] Scoreboard - Points - Token Used"] = {
1237169,
},
["Activar ídolo de oso"] = {
1237170,
},
["Sobrefloración"] = {
1237197,
1237207,
1265301,
},
["[DNT] Dummy Aura - Table Interact complete"] = {
1237209,
1240501,
},
["Q04a - En'liahn Image Visibility Area Trigger [DNT]"] = {
1237213,
},
["Seta de lentitud"] = {
1237219,
},
["[DNT] Ain't No Rest..."] = {
1237222,
},
["Seta de velocidad"] = {
1237227,
},
["[DNT] Cast Random Aura"] = {
1237228,
},
["[dnt] Eth Barrel applies extra action aura"] = {
1237230,
},
["Seta de brillo"] = {
1237231,
},
["Used Skyward Ascent (DNT)"] = {
1237234,
},
["Seta de encogimiento"] = {
1237237,
},
["Inspiración dracónica"] = {
1237241,
},
["Escudriñando en diferentes mundos"] = {
1237247,
},
["Bombardeo del Vacío"] = {
1237253,
1254854,
1254858,
},
["Potenciar zona"] = {
1237259,
},
["Retirada desvinculada"] = {
1237261,
1237288,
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
["Tejedura de guarida"] = {
1237272,
1237310,
1237285,
1237286,
1237309,
1237339,
1237903,
},
["Used Skyward Ascent For Real  (DNT)"] = {
1237290,
},
["Used Surge Forward  (DNT)"] = {
1237292,
},
["Tomar poder prestado"] = {
1237294,
1237299,
},
["Ráfaga gamma"] = {
1237318,
1237319,
1237320,
1237321,
1248337,
},
["Equip Glaive Conditioned [DNT]"] = {
1237326,
},
["Equip Glaive [DNT]"] = {
1237327,
},
["<DNT> Stun Ultradon"] = {
1237332,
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
["Haranir - Raza aliada"] = {
1237342,
},
["Fingir muerte permanente (flor de Luz, lince)"] = {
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
["Fingir muerte permanente (flor de Luz, dracohalcón)"] = {
1237354,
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
["Crear setas"] = {
1237371,
},
["Alliance Turn In Visual [DNT]"] = {
1237373,
},
["Tangle Cosmetic Despawn [DNT]"] = {
1237374,
},
["Horde Turn In Visual [DNT]"] = {
1237378,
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
["Guerrera de cuero de contrabandista"] = {
1237499,
},
["Escarpines de cuero de contrabandista"] = {
1237500,
},
["Guantes reforzados de contrabandista"] = {
1237501,
},
["Caperuza reforzada de contrabandista"] = {
1237502,
},
["Pantalones reforzados de contrabandista"] = {
1237503,
},
["Guardahombros reforzado de contrabandista"] = {
1237504,
},
["Atadura reforzada de contrabandista"] = {
1237505,
},
["Braciles de cuero de contrabandista"] = {
1237506,
},
["Abrigo de agente de Lunargenta"] = {
1237507,
},
["Zapatas de agente de Lunargenta"] = {
1237508,
},
["Manijas de agente de Lunargenta"] = {
1237509,
},
["Casquete de agente de Lunargenta"] = {
1237510,
},
["Leotardos de agente de Lunargenta"] = {
1237511,
},
["Manto de agente de Lunargenta"] = {
1237512,
},
["Cinturón de herramientas de agente de Lunargenta"] = {
1237513,
},
["Deflectores de agente de Lunargenta"] = {
1237514,
},
["Botas escamadas de explorador"] = {
1237529,
},
["Guanteletes pulidos de explorador"] = {
1237530,
},
["Capacete pulido de explorador"] = {
1237531,
},
["Musleras pulidas de explorador"] = {
1237532,
},
["Bufas pulidas de explorador"] = {
1237533,
},
["Envoltura pulida de explorador"] = {
1237534,
},
["Brazales escamados de explorador"] = {
1237535,
},
["Jubón de exploración de errante"] = {
1237536,
},
["Garfas cortantes de errante"] = {
1237537,
},
["Garras afiladas de errante"] = {
1237538,
},
["Rostro inquebrantable de errante"] = {
1237539,
},
["Escarcela reforzada de errante"] = {
1237540,
},
["Plumas brillantes de errante"] = {
1237541,
},
["Cinturón de trofeos de errante"] = {
1237542,
},
["Brazales de placas de errante"] = {
1237543,
},
["Refuerzo para armadura de Caballero de sangre"] = {
1237545,
},
["Refuerzo para armadura de explorador thalassiano"] = {
1237546,
},
["Tambores tocados por el Vacío"] = {
1237547,
},
["Gorro de químico"] = {
1237548,
},
["Delantal de aprendiz forjador"] = {
1237551,
},
["Manopla de manitas"] = {
1237554,
},
["Bolsa de botánico de Canción Eterna"] = {
1237557,
},
["Delantal de joyero aprendiz"] = {
1237560,
},
["Protector de pellejero"] = {
1237563,
},
["Mochila de desollador"] = {
1237566,
},
["Pellejo tejido de escamas"] = {
1237572,
},
["Pellejo tejido de escamas imbuido"] = {
1237573,
},
["Banda de armadura sin'dorei"] = {
1237574,
},
["Cubrearmas de Lunargenta"] = {
1237575,
},
["Banda de la Devoración"] = {
1237579,
},
["Resguardo de shul'ka"] = {
1237583,
1237587,
},
["Victoria etérica"] = {
1237613,
},
["<DNT> Stun Cover Spell"] = {
1237585,
},
["Q05 - Summon Coalesced Spirit 000 [DNT]"] = {
1237596,
},
["Test Missiles"] = {
1237597,
},
["Garras serradas"] = {
1269908,
},
["Template - Character Data Elements (DNT)"] = {
1237604,
},
["Realidad vinculada"] = {
1237610,
1237620,
},
["Q05 - Summon Rift Shade 000 [DNT]"] = {
1237612,
},
["Marca de capitana forestal"] = {
1237623,
1237625,
1259861,
1259863,
1260010,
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
["Carbón de Jan'alai"] = {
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
["Teletransporte a La Fuente de la Oscuridad"] = {
1237675,
},
["Start Conversation - Truth Response [DNT]"] = {
1237685,
},
["Start Conversation - Lie Response [DNT]"] = {
1237686,
},
["Cólera entrópica"] = {
1237697,
1237698,
1237699,
},
["[DNT] Put on a raincloak (random color)"] = {
1237709,
},
["Cruzada retorcida"] = {
1242247,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Explosion (Hufton)"] = {
1237714,
},
["[DNT] Test Sound Holy Retribution Channel Beam"] = {
1237715,
},
["Rebote golpeplata"] = {
1237716,
1237727,
1241148,
1259864,
1259866,
1259867,
1259998,
},
["[DNT] HUB - SPAWN TEST"] = {
1237717,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["¡Formemos equipo!"] = {
1237723,
},
["[PH] Pitlord Finisher"] = {
1237724,
},
["CONVERSATION 07 - ON SENTRY APPROACH - Rommath Spawn"] = {
1237732,
},
["Alma de Velaryn"] = {
1237735,
1237750,
},
["Rupturas de la nada"] = {
1237737,
},
["Emerger del Vacío Abisal"] = {
1237738,
},
["Consumido por el maná"] = {
1237739,
1237740,
1237753,
1238243,
},
["Ecos de Shattrath"] = {
1237741,
1237744,
},
["[DNT] Soul Stacking"] = {
1237742,
},
["Torreta de asedio"] = {
1237746,
},
["Alma de Adarus"] = {
1237754,
1237765,
},
["Alma de Ilyssa"] = {
1237756,
1237758,
},
["[DNT] Spawn 8 mythic Unbound Soul"] = {
1237757,
},
["Invocación del Vacío"] = {
1237761,
},
["<DNT> Ping Bosses on Quest Accept"] = {
1237768,
},
["Invocación resonante"] = {
1237770,
},
["[DNT] Spawn Rifts"] = {
1237771,
},
["Tensión total"] = {
1237772,
},
["Frenesí de lince"] = {
1237774,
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
["Drenar escudo"] = {
1237842,
1251306,
1254246,
},
["El hambre"] = {
1237847,
},
["Tengo que asegurarme"] = {
1237851,
},
["Foco de exposición"] = {
1237852,
},
["Golpe rompetierra"] = {
1237855,
1237856,
},
["CONVERSATION 13: BOSS 4 - DEGENTRIUS - ON DEATH"] = {
1237867,
},
["Cosmetic - Arcane Teleport"] = {
1237871,
},
["[DNT] Override Name: Tul'amar, Thrice-Exiled"] = {
1237873,
},
["NPE Mode Completed (DNT)"] = {
1237876,
},
["Sobrecarga remota"] = {
1237881,
},
["[DNT] Phased Enraged Lapbug"] = {
1237883,
},
["Zarpazo salvaje"] = {
1237889,
},
["[DNT] Phased Creatures"] = {
1237890,
1237892,
},
["Rugido destrozavelo"] = {
1237893,
1238078,
1238079,
},
["Llevar cajón Amani"] = {
1237908,
},
["Lanzamiento inverso de Reflejo exacto invocado"] = {
1237909,
},
["Tras las líneas enemigas"] = {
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
["[DNT] Phase Flier Cosmetic"] = {
1237928,
},
["[DNT] Remix Intro Alt Skip"] = {
1237930,
},
["Brannmutador etérico"] = {
1237975,
1240273,
},
["Disfraz de Brann Barbabronce"] = {
1237945,
},
["Cebo de cangrejo de la Tierra Enraizada"] = {
1237963,
},
["Tempo cargado"] = {
1237978,
},
["Crear flores"] = {
1237981,
},
["Brannmutador etéreo"] = {
1237983,
1237984,
},
["Brannmutado"] = {
1237986,
},
["Neblina mística"] = {
1237990,
1238023,
1238029,
1284993,
},
["Ethereal Control Zone 01 Visual [DNT]"] = {
1238001,
1319510,
},
["Ethereal Control Zone 02 Visual [DNT]"] = {
1238005,
},
["Ethereal Control Zone 03 Visual [DNT]"] = {
1238006,
},
["Q05 - Ritual of Severing Vehicle - Shul'ka Warding 03 - Ward VFX [DNT]"] = {
1238012,
},
["Summon Portal [DNT]"] = {
1238018,
1247186,
},
["[DNT] 11.2 - Karesh - Tazavesh - Dome - Sound Squisher"] = {
1238021,
},
["Locura de falla"] = {
1238024,
1245007,
1264756,
1264757,
1264780,
1264975,
1268901,
1268905,
1268994,
1268995,
},
["Atrapado con las manos en la masa"] = {
1238027,
},
["¡Otra vez!"] = {
1238028,
},
["Creo que... no lo cuento..."] = {
1238035,
},
["Ven, que te ayudo."] = {
1238036,
},
["[DNT] Snack"] = {
1238037,
},
["¡Eh! Ten cuidado."] = {
1238038,
},
["¡No te quedes ahí!"] = {
1238040,
},
["Don de Aln"] = {
1238045,
},
["¡Demasiado cerca para mi gusto!"] = {
1238046,
},
["¡Hora de darlo todo!"] = {
1238048,
},
["¡El viejo Brann te cubre!"] = {
1238049,
},
["Cosmetic - Submerged/Emerge"] = {
1238051,
},
["Cólera de la madre"] = {
1238053,
},
["Pick Event [DNT]"] = {
1238054,
},
["Vigía distraído"] = {
1238055,
},
["Ritual de cercenamiento"] = {
1238056,
},
["Q1 Indicator [DNT]"] = {
1238086,
},
["Q2 Indicator [DNT]"] = {
1238087,
},
["Pisotón fiero"] = {
1238091,
},
["Q01 - See En'liahn's Rift Madness Aura [DNT]"] = {
1238093,
},
["Fantasmal"] = {
1238132,
1238134,
1289376,
1289397,
1290682,
1290683,
},
["Bestial"] = {
1238100,
},
["Fortalecedor"] = {
1238101,
},
["Trampero"] = {
1238102,
},
["Rico"] = {
1238103,
},
["Lanzar objeto"] = {
1238113,
},
["[DNT] Affix Placard"] = {
1238136,
},
["Bobina de energía"] = {
1238137,
},
["Push Loot Arcane Transfer Staff (DNT)"] = {
1238138,
},
["Polinización de flor de Luz"] = {
1238158,
},
["Piromaestría"] = {
1238171,
1238187,
},
["Oleada de polen"] = {
1238173,
},
["Evento de obtener/despojar"] = {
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
["Tierra perforante"] = {
1238231,
},
["Florecimiento frenético"] = {
1238190,
1238200,
1238203,
1255420,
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
["Explorador de Profundidades Interiores"] = {
1238213,
},
["Llevando toneles de Arcan'dor"] = {
1238227,
},
["Recogido"] = {
1238239,
},
["Maldecidor"] = {
1238241,
},
["Summon Guardians [DNT]"] = {
1238245,
},
["Invocar a Zul'jarra"] = {
1238246,
},
["Encounter Done (DNT)"] = {
1238253,
},
["La Fuente del Alba"] = {
1238254,
1242592,
},
["Salto de garraspina"] = {
1238261,
1238262,
1238263,
1269123,
1269126,
},
["Sabiduría ancestral"] = {
1238279,
},
["Arma grabada con runas"] = {
1238281,
1238673,
},
["Llevar cuenco vacío"] = {
1238288,
1249993,
},
["Intención mortal"] = {
1238295,
},
["[DNT] [AUTOGEN] Add Decor 1696 To Storage"] = {
1238344,
},
["Furia barrilnata"] = {
1238362,
},
["[DNT] Cosmetic - Use (flying compat)"] = {
1238365,
},
["[DNT] Put on a raincloak (neighborhood watch)"] = {
1238383,
},
["Caída en picado tajante"] = {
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
["Golpes marcados"] = {
1238462,
},
["Nivel de mundo heroico"] = {
1238465,
1238841,
1238853,
1238860,
1238870,
1241193,
},
["Resguardo tejido"] = {
1238502,
},
["Inoculando polvo de Aln"] = {
1238538,
1239029,
1285991,
},
["Semillas como balas"] = {
1238626,
1238630,
1238642,
},
["Comunión con la naturaleza"] = {
1238648,
},
["Generic - Root Self: 30 seconds (Hufton)"] = {
1238674,
},
["Depredador subterráneo"] = {
1238677,
},
["Voluntad de Escarcha"] = {
1238680,
},
["Paso del éter"] = {
1238684,
},
["Cultivo invasivo"] = {
1238698,
},
["Informe de Leona sobre Adarus para Verana"] = {
1238707,
},
["Inquisidor épico"] = {
1238717,
},
["Inquisidor poco común"] = {
1238718,
},
["Inquisidor legendario"] = {
1238722,
},
["Conjunto épico"] = {
1238723,
},
["Inquisidor común"] = {
1238724,
},
["[DNT] Vote To Abandon Stun Visual - LSH"] = {
1238738,
},
["Danza del éter"] = {
1238741,
1238745,
1238748,
},
["Cercenar tobillo"] = {
1238744,
},
["[DNT] Cosmetic Rutaani Holy Missile"] = {
1238746,
},
["Puñalada en los riñones"] = {
1238747,
},
["Apuñalar el hígado"] = {
1238749,
},
["Lanza rompeterra"] = {
1238779,
1238780,
1238781,
1238782,
},
["[DNT] Ping Sheep"] = {
1238783,
},
["Caldero de Ecos"] = {
1238789,
},
["Profundidades sobrecargadas"] = {
1238795,
},
["Leyendas perdidas - Completar"] = {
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
["[DNT] Ping Sheep Dog"] = {
1238812,
},
["Tipo de enemigo y control de masas"] = {
1238815,
},
["[DNT] Azerite Shader"] = {
1238822,
},
["Dracohalcón espectral presto"] = {
1238827,
},
["[DNT] Transparent VFX Ghostly Cosmetic"] = {
1238839,
},
["Himno de partida"] = {
1238846,
1238848,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - FIXUP  Reset Stats and Scores"] = {
1238850,
},
["Maestría: El monstruo interior"] = {
1238855,
},
["Nivel de mundo normal"] = {
1238856,
1238862,
1305100,
},
["Raíces frenéticas"] = {
1238857,
},
["[DNT] Cosmetic Saptor Jump Charge"] = {
1238863,
},
["Tempestad resonante"] = {
1238875,
},
["[DNT] Cosmetic Grovecrawler Spit Missile Dest"] = {
1238877,
},
["Bruma otoñal concentrada"] = {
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
["Los resguardos"] = {
1238899,
},
["Maestría de la tumba"] = {
1238900,
1238902,
},
["Obra maestra"] = {
1238903,
1271387,
},
["[DNT] Emote WorkNoSheathe + Cloud"] = {
1238905,
},
["Botón rojo pequeño"] = {
1238939,
1238940,
1246977,
},
["[DNT] Flying Enabled"] = {
1238916,
},
["Invocar trampa de goblin"] = {
1238941,
},
["Misil de trampero"] = {
1238942,
1238952,
1238953,
},
["¡Aparece un visitante!"] = {
1238961,
1238966,
1238967,
1239693,
1241045,
1241046,
1241047,
},
["¡Los refuerzos están cerca!"] = {
1238963,
1241048,
},
["DNT Rally Portal"] = {
1238965,
},
["Voto de venganza"] = {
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
["Recolectar bayas"] = {
1239001,
},
["[dnt] Cosmetic - Fly and Use"] = {
1239005,
},
["<DNT> Transform Scale"] = {
1239025,
},
["<DNT> Transform Scale Large"] = {
1239026,
},
["Defenderse"] = {
1239027,
},
["Residuo de Vacío"] = {
1239036,
1239037,
},
["Channeling (DNT)"] = {
1239042,
1239043,
},
["Estanque para salmones"] = {
1239051,
1239053,
1239214,
1239218,
},
["Siphoned Already! [DNT]"] = {
1239063,
},
["Ramillete con gusto"] = {
1239067,
},
["Captured Cultist (DNT)"] = {
1239070,
1239071,
},
["Determine Targets for Kill Credit [DNT]"] = {
1239076,
1270482,
1289060,
},
["Disparo al tobillo"] = {
1239079,
},
["Aspecto del fin"] = {
1239111,
1239112,
1239119,
1239128,
1239129,
1239167,
},
["Colapso de gravedad"] = {
1239089,
1255453,
},
["Huracanado"] = {
1239099,
},
["Ensordecedor"] = {
1239117,
},
["[DNT] Cosmetic - Sleeping Murloc"] = {
1239118,
},
["Fall go splat [DNT]"] = {
1239124,
1239125,
},
["Algo no va bien"] = {
1239126,
},
["Marea de luz del Vacío"] = {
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
["Conclusión crítica"] = {
1239144,
},
["¿Quieres hacha?"] = {
1239145,
},
["Invitado en Zul'Aman"] = {
1239146,
},
["Sobrecargado..."] = {
1239148,
},
["Bendición: Presión de Nalorakk"] = {
1239152,
1239223,
1239295,
},
["Heridas más profundas"] = {
1239153,
},
["Bendición: Argucia de Halazzi"] = {
1239158,
1239217,
1239293,
},
["Bendición: Vendaval de Akil'zon"] = {
1239164,
1239215,
1239292,
},
["Desbordamiento elemental"] = {
1239170,
},
["Bendición: Imperecefuego de Jan'alai"] = {
1239171,
1239180,
1239181,
1239220,
1239294,
},
["Bola de nieve rodante"] = {
1240712,
},
["Magmático"] = {
1239177,
},
["Bendición: Imperecefuego"] = {
1239178,
},
["Tempestuoso"] = {
1239182,
},
["Teleport Clone Behind (DNT)"] = {
1239189,
},
["<DNT> Learn 1st and 2nd Durable Information Storage Container Abilities"] = {
1239198,
},
["Virulento"] = {
1239200,
},
["Vínculo cósmico"] = {
1239211,
1239213,
},
["Estudio de la muerte"] = {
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
["Eco oscuro"] = {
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
["Cruz de conquistador"] = {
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
["Recolectar manzanas"] = {
1239300,
},
["Reuniendo suministros"] = {
1239303,
},
["Repartiendo de suministros"] = {
1239304,
},
["Lanzar elixir (impacto)"] = {
1239308,
},
["Fractura entrópica"] = {
1239309,
1239310,
1239312,
},
["Nieblas densas"] = {
1239318,
1239347,
1239606,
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
["Channel: Void Orb (Flier Carrying) [DNT]"] = {
1239348,
},
["[DNT] Summon Queue Bunny pt. 2"] = {
1239353,
},
["[DNT] Summon Queue Bunny pt. 1"] = {
1239354,
},
["[DNT] I'm Queuing"] = {
1239357,
},
["Estabilización de fase"] = {
1239358,
},
["Céfiro de gravedad"] = {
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
["Anomalía gravitacional"] = {
1239363,
1251384,
1272378,
},
["[DNT] Queue is Moving"] = {
1239373,
},
["[DNT] First in Line"] = {
1239374,
},
["Muerte persistente"] = {
1239377,
},
["Send Runaway Automaton Defeat Event (DNT)"] = {
1239379,
},
["Tell Player Send Final RP Event (DNT)"] = {
1239380,
},
["Salpicadura cromática"] = {
1239386,
},
["Channel: Void Orb (Boss Carrying) [DNT]"] = {
1239391,
},
["Montar en bola de nieve"] = {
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
["Hold Sack [DNT]"] = {
1239411,
},
["Teletransporte de fase 4"] = {
1239417,
},
["Sobrecargando el sifón..."] = {
1239418,
1239419,
1242886,
},
["¡Al fondo con ese!"] = {
1239426,
1239427,
},
["Ready Anim [DNT]"] = {
1239441,
},
["Oleada armónica"] = {
1270958,
},
["Cortar en pedazos"] = {
1239450,
1255461,
1260819,
1279104,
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
["[DNT] Shop Spot Bunny - There's a Queue"] = {
1239481,
},
["Energía potencial"] = {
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
["Ofrenda de comida"] = {
1239489,
},
["Aceptar ofrenda"] = {
1239491,
},
["Incursión caótica"] = {
1239492,
},
["Lira melancólica"] = {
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
["Cadáveres de fases 1, 2 y 3"] = {
1239501,
},
["Disparo plateado"] = {
1239502,
1260723,
},
["Cadáveres"] = {
1239505,
1241708,
1258851,
},
["Crear ofrenda"] = {
1239511,
},
["Extraer la esencia"] = {
1239513,
},
["Embate del éter"] = {
1239514,
1239516,
},
["Vertiendo"] = {
1239517,
},
["10.1.0 Diablo Promo - Summon TG - Spawn Jump"] = {
1239518,
},
["[DNT] Food Supply Tracker"] = {
1239522,
},
["¡Aparece un portal!"] = {
1239530,
1239712,
},
["Neblina tenue"] = {
1239531,
1239532,
1247638,
1247639,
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
["Machacando calaveras"] = {
1239575,
},
["Frostmourne RP Credit [DNT]"] = {
1239584,
},
["[DNT] Fire: Line Wall"] = {
1239600,
},
["Llevar cuenco con pescado"] = {
1239605,
1250000,
},
["[DNT] Cosmetic Bonfire Aura"] = {
1239607,
1257705,
},
["Diagnóstico inmediato"] = {
1246799,
},
["Conectado"] = {
1239611,
},
["Combat Phase - Void Decal 02 [DNT]"] = {
1239621,
},
["Eliminar suministros"] = {
1239642,
},
["Locura de la Luz"] = {
1239648,
1242550,
1243188,
1247753,
1247960,
1253902,
1253903,
1255708,
1255710,
},
["Destrozando"] = {
1239653,
1239659,
},
["Besos intensos"] = {
1239664,
1239665,
1239668,
1239688,
},
["[DNT] FIRE VFX TEST"] = {
1239666,
},
["[DNT] Lightwood Weapon Swap"] = {
1239673,
},
["Partir por la mitad"] = {
1239681,
},
["Talando madera"] = {
1239682,
},
["[DNT] Phase Shift"] = {
1239683,
1297368,
},
["Machacador de madera de Luz"] = {
1239684,
},
["Lanzar machacador de madera de Luz"] = {
1239685,
},
["¡Aparece otro portal!"] = {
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
["Niebla del Vacío"] = {
1239705,
1269590,
1271416,
},
["Cristal de memoria k'areshi"] = {
1240555,
1240556,
1240557,
1240558,
1240559,
1241321,
1244024,
},
["¡Más alto!"] = {
1239719,
},
["Portal parpadeante"] = {
1239725,
1239752,
1256937,
},
["Vórtice de flor de Luz"] = {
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
["Invocar portal parpadeante"] = {
1239749,
},
["¡TORMENTA DE PORTAL!"] = {
1239753,
},
["Empalar alma"] = {
1239754,
1239758,
1239761,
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
["Cancelar guardianes"] = {
1239765,
},
["Barrido Arcano"] = {
1292515,
},
["Summon Paladins (DNT)"] = {
1239767,
},
["Pisotear sombras"] = {
1239770,
},
["[DNT] Teleport to Oribos"] = {
1239784,
1239785,
},
["Animar a jugador"] = {
1239801,
},
["Tierra terraformada"] = {
1239802,
},
["Fuego de Luz"] = {
1239824,
1256260,
},
["Haces de Fuego de Luz"] = {
1239830,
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
["Golpe desde el cielo"] = {
1239856,
1282766,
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
["Cambio de forma: lechúcico lunar"] = {
1239882,
1260585,
},
["Cambio de forma: haranir"] = {
1239883,
},
["Cambio de forma: oso"] = {
1239885,
},
["Dije de inteligencia"] = {
1239887,
},
["[DNT] Nature Casting"] = {
1239898,
},
["Gran dije de adepto"] = {
1239903,
},
["Gran dije de la serpiente"] = {
1239909,
},
["Dije de destreza"] = {
1239913,
},
["Dije de fuerza"] = {
1239915,
},
["Dije pequeño de inercia"] = {
1239917,
},
["Dije pequeño de vida"] = {
1239922,
},
["Dije de prontitud"] = {
1239928,
},
["Dije de competencia"] = {
1239930,
},
["Dije de salvajismo"] = {
1239932,
},
["Dije de adaptabilidad"] = {
1239935,
},
["Gran dije del murciélago"] = {
1239937,
},
["Gran dije de la mangosta"] = {
1239940,
},
["Santuario hash'ey"] = {
1239950,
},
["[DNT] Callum Anim Replacer"] = {
1239952,
},
["[DNT] Callum Cosmetic Anim 01"] = {
1239957,
},
["Jump to Summon the Worm - Proc [DNT]"] = {
1239969,
},
["[DNT] Moonkin Beam Visual"] = {
1239971,
},
["Torreta de Vacío"] = {
1239979,
},
["[DNT]World Effect Aura"] = {
1239982,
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
["[Do not use]Check melee or Enforcer"] = {
1240001,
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
["Palabra de sanación: Gloria"] = {
1240020,
},
["¡Por la Hermandad!"] = {
1240021,
1240022,
1240341,
1240342,
1240343,
},
["[DNT] Rainbow Teleport Impact"] = {
1240024,
},
["Potencial infinito"] = {
1240028,
1249990,
1250095,
1250120,
1250121,
1250279,
1250321,
1250322,
1251032,
1252696,
1271328,
},
["Filotormenta bendita"] = {
1240033,
1240034,
1240412,
1240428,
1240429,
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
["[DNT] Empowered"] = {
1240049,
1240050,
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
["Agenda de construcción: Caldera de frascos de Midnight"] = {
1240090,
},
["Aguas oscurecidas"] = {
1240091,
},
["Midnight Flask Cauldron Tracker (DNT)"] = {
1240092,
},
["Viéndote"] = {
1240110,
},
["Redirección Arcana"] = {
1240115,
},
["11.2 Delves - Ethereals01 - V04 - Stuck in Pit Guidance (Hufton)"] = {
1240117,
},
["Invocar botín"] = {
1240118,
},
["Invocar clon de las Sombras"] = {
1240119,
},
["Drenar estrella polar"] = {
1240123,
},
["[DNT] Faerin and Eitrig [FAE] [TLS] temp convo"] = {
1240125,
},
["Temblor de pantalla propia - Fuerte + Emoción en chat + Aparición de jefe"] = {
1240128,
},
["Enchant Visual - Test - RONQ"] = {
1240130,
},
["Temblor de pantalla propia - Débil"] = {
1240132,
},
["Temblor de pantalla propia - Débil + Emoción en chat"] = {
1240133,
},
["Fusión de fragmento titánico"] = {
1240134,
1245245,
1245252,
1245271,
},
["Temblor de pantalla propia - Medio + Emoción en chat"] = {
1240135,
},
["Temblor de pantalla propia - Medio"] = {
1240136,
},
["Influenciado por el Vacío"] = {
1240138,
},
["[DNT] Heroic Spirit Healer Visual"] = {
1240147,
},
["Jarabe de asesino"] = {
1240148,
},
["Vigilancia honorable"] = {
1240157,
},
["Vapores restauradores"] = {
1240164,
1251599,
},
["11.2 K'aresh - Complex 01 - Rare - Malek'ta - Area Trigger"] = {
1240176,
},
["Fuego celestial"] = {
1240185,
},
["Pacto del devorador"] = {
1240187,
1241345,
},
["Esculpir las estrellas"] = {
1240188,
},
["Presencia putridora"] = {
1240232,
},
["[DNT] Heroic Spirit Healer"] = {
1240207,
},
["La llama efímera"] = {
1240217,
},
["Enjambristas nacidos del Vacío"] = {
1240229,
1240231,
1240321,
1240322,
1241525,
1241526,
1241942,
1241943,
},
["La tierra fracturada"] = {
1240233,
},
["El vendaval despiadado"] = {
1240235,
},
["El pulverizador vigorizante"] = {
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
["Teletransporte lacerante"] = {
1240254,
},
["Feign Death [DNT]"] = {
1240256,
1250209,
},
["Midnight Potion Cauldron Tracker (DNT)"] = {
1240258,
},
["Desafío de Elune"] = {
1240283,
1240285,
},
["Desenfreno sísmico"] = {
1240286,
},
["<DNT> Belt Acquire - Set 1st Element for Tootlip"] = {
1240293,
},
["Destrucción total"] = {
1240310,
},
["[DNT] Cowering from Weather pt. 0"] = {
1240316,
},
["[DNT] Cowering from Weather pt. 3"] = {
1240318,
},
["Construyendo puerta"] = {
1240320,
1248062,
},
["Visiones horripilantes"] = {
1240332,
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
["Haz de cristal de energía"] = {
1240362,
},
["Marcar: Velen"] = {
1240369,
},
["Cosmetic Cosmic Missile"] = {
1240370,
},
["Cosmetic Cosmic Missile (Missile)"] = {
1240371,
1291100,
},
["Arcane Missile On Bunny"] = {
1240374,
},
["Imperioso"] = {
1240379,
},
["Potenciado imperiosamente"] = {
1240381,
},
["[Do not use]Living Silk Barrier"] = {
1240382,
1240393,
},
["Cancel Elemental Auras [DNT]"] = {
1240402,
},
["Mirada de la Madre del Relámpago"] = {
1240406,
},
["Rezo a la Madre del Relámpago"] = {
1240407,
},
["[DNT] Alert Visual"] = {
1240411,
},
["Generar clon de las Sombras"] = {
1240435,
},
["Block Fog (DNT)"] = {
1240441,
},
["Invocar sala de desafío"] = {
1240447,
},
["Neblinoso"] = {
1240553,
},
["Ensetado"] = {
1240569,
},
["[DNT] [Object Name]"] = {
1240575,
},
["Deslizamiento de taquiones"] = {
1240576,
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
["[DNT-TEST] Happy Balloon Day! (LSH COPY)"] = {
1240644,
},
["Destrucción de pilón"] = {
1240693,
},
["Persecución cortante"] = {
1240714,
1240717,
1240718,
1240726,
},
["Placa de éter"] = {
1240725,
},
["[DNT] Prelaunch 03 Boss Event"] = {
1240740,
},
["Void Shard Visual [DNT]"] = {
1240747,
},
["Ride (DNT)"] = {
1240753,
},
["Tirar de parra marchita"] = {
1240769,
},
["Eliminando hongos"] = {
1240775,
},
["Criador vil"] = {
1240777,
1240778,
1247691,
},
["Suprimido"] = {
1240779,
},
["[DNT] Legion Remix - Global Creature Spawn"] = {
1240780,
},
["Channel: Cosmic Void Books Flying [DNT]"] = {
1240799,
},
["Embate energizado"] = {
1240837,
},
["Dummy Ping, conditioned [DNT]"] = {
1240829,
},
["Arriba"] = {
1240840,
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
["Periodic Widget Modifier (DNT)"] = {
1240895,
},
["Item - Evergreen - Meteor Scaling Token Dummy"] = {
1240903,
},
["Invocación en fase"] = {
1240904,
1241172,
},
["Eclipse mejorado"] = {
1240906,
},
["Meteoritos"] = {
1240907,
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
["Tromba errática"] = {
1240998,
},
["Puerta parpadeante"] = {
1240991,
1240995,
},
["Mareo Arcano"] = {
1240993,
},
["Poder no solicitado"] = {
1240999,
},
["Create Item - Outsider's Gear [DNT]"] = {
1241001,
},
["Efecto de desaparición de bola de nieve"] = {
1241006,
},
["UI Toast [DNT]"] = {
1241010,
},
["Aullido del infierno"] = {
1241014,
},
["Advertencia final"] = {
1241023,
},
["Alzar a los caídos"] = {
1241033,
},
["[DNT]Solution Display Filter Aura"] = {
1241034,
},
["Oportunidad de vivir"] = {
1241035,
},
["Miedo caído"] = {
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
1241060,
},
["[DNT] 11.1.7 Diablo Promo - Diabolic Bovine"] = {
1241041,
},
["[DNT] Prelaunch 04 Boss Event"] = {
1241052,
},
["Vapuleo doloroso"] = {
1241058,
},
["[DNT] Lightbloom Boss 3 Spirit Cosmetic State"] = {
1241064,
},
["Quest Bang [DNT]"] = {
1241065,
},
["Soltar espada"] = {
1241066,
},
["Espíritus del valle"] = {
1241067,
1241075,
},
["[DNT] Available for Petting"] = {
1241068,
},
["Acariciar animal"] = {
1241073,
},
["Ofrenda del asesino"] = {
1241078,
},
["Combat Phase - Void Fire (Small) [DNT]"] = {
1241085,
},
["Esporas oníricas"] = {
1241091,
},
["Combat Phase - Void Fire (Large) [DNT]"] = {
1241092,
},
["Add Leave Need [DNT]"] = {
1241094,
},
["Resolución de Niuzao"] = {
1241097,
},
["Destreza de asesino"] = {
1241101,
},
["You Can Leave [DNT]"] = {
1241110,
1289288,
},
["Anuncio de abandono"] = {
1241111,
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
["Comprometido"] = {
1241135,
},
["En un lugar más seguro"] = {
1241138,
},
["Gore Burst [DNT]"] = {
1241145,
},
["Covered in Gore [DNT]"] = {
1241146,
},
["Carga rancia"] = {
1241155,
1241249,
},
["Interrogation (DNT)"] = {
1241156,
1241158,
},
["Pluma de la Luz"] = {
1282400,
1282401,
1282407,
},
["Pluma del Vacío"] = {
1282409,
1282410,
1282411,
},
["Usar la fuerza"] = {
1241164,
},
["Depósito del Vacío: Pergaminos de velo"] = {
1241165,
1241166,
},
["Ofrenda de restauración"] = {
1241187,
},
["Oscuridad sin fin"] = {
1241188,
},
["Reshii reforzado"] = {
1241190,
},
["Ofrenda de presteza"] = {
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
["[DNT] Challenge Shul'ka"] = {
1241207,
},
["[DNT] ReverseCast: Challenge Shul'ka"] = {
1241208,
},
["[DNT] Phase Phase burrower Cosmetic"] = {
1241209,
},
["Veneno de seta"] = {
1241213,
},
["[DNT] Butterfly Druid Ping"] = {
1241215,
},
["[DNT] Vision of Self"] = {
1241218,
},
["Vigilia de la matriarca"] = {
1241219,
},
["Inoculación detonante"] = {
1241220,
},
["[DNT] Summon Vision of Self"] = {
1241222,
},
["Asalto mucoso"] = {
1241223,
},
["Ímpetu sangriento"] = {
1241226,
},
["Ajuar de tejido Arcano"] = {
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
["Bastón de señor de los maleficios"] = {
1241235,
},
["[DNT] Two Stacks"] = {
1241236,
},
["[DNT] One Stacks"] = {
1241237,
},
["Llevando municiones"] = {
1241255,
},
["12.0 Delves - DevouringHost01 - V01 - Carry Object: Summon (Hufton)"] = {
1241256,
},
["Soltar municiones"] = {
1241257,
},
["[DNT] Brain Channel - Leaning forward/down, Inspecting"] = {
1241259,
},
["[DNT] Grab"] = {
1241261,
},
["[DNT] Prelaunch 15 Boss Event"] = {
1241264,
},
["[DNT] Prelaunch 16 Boss Event"] = {
1241266,
},
["Fauces de cuchilla"] = {
1241278,
},
["Huevo cinéreo"] = {
1241280,
1241869,
1243217,
1243222,
1263450,
1267118,
},
["Pick Aura [DNT]"] = {
1241284,
},
["Audacia de tejido Arcano"] = {
1241289,
1241467,
},
["[DNT] Maintain Advert - Converse with Me"] = {
1241290,
},
["Excavación Arcana"] = {
1241294,
1241297,
1241307,
1241310,
1241330,
},
["Visión de vocación absoluta"] = {
1241295,
},
["Cargar y hender"] = {
1241298,
1241299,
1241308,
1241309,
},
["[DNT] OC Delve Belt Initial Setting"] = {
1241315,
},
["Vacío en caída"] = {
1241317,
1250982,
1250993,
1250994,
},
["Piedra de legado de la vocación verdadera - Visión"] = {
1241327,
},
["[DNT] Prelaunch 05 Boss Event"] = {
1241332,
},
["Caída de muerte"] = {
1241333,
1241875,
1246709,
},
["Excavación polvoespiral"] = {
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
["Visión de guía de la diosa"] = {
1241353,
},
["[DNT] Prelaunch 18 Boss Event"] = {
1241364,
},
["Legion Invasion Spawn"] = {
1241366,
},
["Piedra de hogar demoníaca"] = {
1241367,
},
["Baliza del caos"] = {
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
1272252,
1272253,
1272254,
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
["[DNT] Prelaunch 11 Boss Event"] = {
1241402,
},
["[DNT] Prelaunch 17 Boss Event"] = {
1241403,
},
["[DNT] Prelaunch 08 Rift Event"] = {
1241404,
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
["Reposicionamiento evasivo"] = {
1241419,
1241420,
1241513,
},
["Cosmetic - Entangling Roots Visual - At Feet"] = {
1241424,
},
["Retirada temporal"] = {
1241425,
},
["Golpe funerario"] = {
1241427,
},
["Void Beam to Focus [DNT]"] = {
1241461,
},
["Tumba glacial"] = {
1241463,
1241468,
1241533,
1241556,
},
["Marca de fuego azur"] = {
1241500,
1241555,
1241559,
1241563,
},
["Ofrendar"] = {
1241512,
1241828,
1241829,
},
["No Highlight Exclusion Aura [DNT]"] = {
1241516,
},
["Abriendo portales a las capitales"] = {
1241527,
},
["Somnolencia encantada"] = {
1241536,
1241539,
},
["Bendiciones de La Fuente del Sol"] = {
1241545,
1241552,
},
["Instrucción estratégica de la Hoja Crepuscular"] = {
1241557,
},
["Active Ambush [DNT]"] = {
1241561,
},
["El Baluarte Crepuscular"] = {
1241564,
},
["Oleada de ocaso marchito"] = {
1241565,
},
["Ambush Blocker [DNT]"] = {
1241566,
},
["Blood Elf - Hold Void Crystal [DNT]"] = {
1241579,
},
["Emboscada fijada"] = {
1241591,
},
["Resolución vindicativa"] = {
1241600,
},
["Todo listo para entrar en Tazavesh, el Mercado Velado."] = {
1241604,
1241859,
1241861,
},
["Pergamino de resistencia"] = {
1241625,
},
["Golpes de barrido con salto"] = {
1241641,
1241644,
1241647,
},
["Edicto de la Luz"] = {
1265781,
},
["Sacrificar abisario"] = {
1241648,
},
["Recuperar vínculo"] = {
1241650,
},
["Irritado por las sombras"] = {
1241658,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Spawn Spell (Hufton)"] = {
1241673,
},
["Sermones sobre la sabiduría"] = {
1241674,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Interact (Hufton)"] = {
1241675,
},
["Edicto del Vacío"] = {
1265793,
},
["Sendrax History (DNT)"] = {
1241684,
},
["Embate zarpasombra"] = {
1241686,
1241692,
1241768,
1241769,
1241770,
1241836,
1244012,
1244097,
1244100,
1244101,
1244114,
1244293,
1272329,
1273152,
1273153,
1281906,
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
["Superioridad numérica"] = {
1241705,
},
["Marcha de la locura"] = {
1241707,
1244158,
},
["Cadáveres de fase 4"] = {
1241709,
},
["[DNT] Obelisk Visuals"] = {
1241731,
},
["[DNT] Void Orb Visual"] = {
1241746,
1242519,
},
["Solicitar ofrenda"] = {
1241752,
1241814,
1252196,
},
["Infusión de portal"] = {
1241776,
1241778,
1242162,
1242185,
},
["Portal de la Guardia de las Sombras"] = {
1241754,
1241772,
1241781,
},
["[DNT] Void Orb Credit"] = {
1241755,
1242520,
1258108,
},
["[DNT] On Quest Accept - Event"] = {
1241771,
},
["Frenesí aplastante"] = {
1241774,
1241832,
1243875,
},
["Despawn Ambush [DNT]"] = {
1241775,
},
["[DNT] Outsiders helped"] = {
1241780,
},
["Garras de Halazzi"] = {
1241784,
1252814,
},
["[DNT] Arriving to Cave"] = {
1241804,
},
["[DNT] Entering the Cave"] = {
1241811,
},
["Llevando un arma de asta"] = {
1241816,
},
["Obelisco distorsionado por el tiempo de presteza"] = {
1241820,
},
["Esfera de mar"] = {
1241823,
},
["Obelisco distorsionado por el tiempo de restauración"] = {
1241825,
},
["Obelisco distorsionado por el tiempo del asesino"] = {
1241826,
},
["[DNT] Give me your buff!"] = {
1241827,
},
["Paseo por las olas"] = {
1241830,
},
["Entrenamiento de reacciones de la Hoja Crepuscular"] = {
1241835,
},
["\"Ardiendo\""] = {
1241839,
},
["Esencia de Aln'hara"] = {
1241846,
1259755,
1259762,
},
["Devoción profana"] = {
1241858,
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
["Pillado por sorpresa"] = {
1241884,
},
["[DNT] Kobyss Movement Speed Boost - Cosmetic"] = {
1241885,
},
["Reflejos ralentizados"] = {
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
["Vista del Vacío"] = {
1241929,
},
["Problemas en el portal"] = {
1241931,
},
["En'liahn Periodic Cosmetic Stun - Controller for Summoned En'liahn [DNT]"] = {
1241933,
},
["[DNT] Spawn M loop 1"] = {
1241936,
},
["Cosmetic - SitChairLow and Eat Apple"] = {
1241939,
},
["[DNT] Summon Fidoficus"] = {
1241941,
1241955,
},
["Localizar aliados"] = {
1241944,
},
["Sacrificar hidra"] = {
1241947,
},
["Start RTC: Allies [DNT]"] = {
1241950,
},
["Jump: Allies [DNT]"] = {
1241951,
},
["Bendición de reabastecimiento"] = {
1241952,
},
["Q04b - First Aln'haran Tear collapsed - Kill Credit with Label to Player Only [DNT]"] = {
1241953,
},
["[DNT] Spawn M loop 3"] = {
1241963,
},
["Return [DNT]"] = {
1241968,
},
["Credit: Injured Allies Observed [DNT]"] = {
1241970,
},
["Localizar enemigos"] = {
1241971,
},
["Localizar cautivos"] = {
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
["Bomba de relojería k'areshi"] = {
1241991,
1242024,
},
["Ofrenda del contendiente"] = {
1241993,
},
["Detección en línea"] = {
1241994,
},
["[DNT] Prelaunch 07 Boss Event"] = {
1242001,
},
["Intentando desactivar trampa"] = {
1242005,
1259286,
1259477,
},
["[DNT] Prelaunch 13 Boss Event"] = {
1242007,
},
["Alardiente invocada"] = {
1242012,
},
["[DNT] Fade"] = {
1242014,
1244256,
},
["[DNT] 11.1.7 Diablo Promo Treasure Goblin - Affix - Health Globes - Bunny"] = {
1242015,
},
["Estámpame"] = {
1242017,
},
["Lanza de Ráfaga de las Sombras"] = {
1242028,
1242045,
1242070,
},
["Espasmos agoreros"] = {
1242030,
},
["Ecos gemelos"] = {
1242031,
1242759,
},
["Launch Quest (DNT)"] = {
1242034,
},
["[DNT] Inscribed Oar"] = {
1242037,
},
["Frenesí de oro falso"] = {
1242043,
},
["Intensificando la agresión"] = {
1242072,
1242074,
},
["Contaminación"] = {
1242073,
1269352,
1269355,
},
["Ira de garras"] = {
1242090,
},
["[DNT] Speed Boost - Fake - Revealed"] = {
1242103,
},
["[DNT] Speed Boost - Fake - Warning"] = {
1242113,
},
["Tejer los sueños"] = {
1242114,
1242115,
1242116,
},
["Marea galvánica"] = {
1242118,
},
["Frenesí lúcido"] = {
1242119,
1242122,
1242125,
},
["[DNT] Leave Combat"] = {
1242120,
1242121,
},
["Goal Area Trigger (DNT)"] = {
1242132,
},
["Atiborrarse de almas"] = {
1242133,
},
["Cuchillada dolorosa"] = {
1242135,
},
["[TEMP] Abundance - Enchanting - Combat Phase"] = {
1242141,
},
["Kill Credit to Player"] = {
1242144,
1242145,
},
["Rayo de baño de sol"] = {
1242149,
},
["[DNT] M loop 1 pre"] = {
1242150,
},
["[DNT] LT Shine before spawn"] = {
1242155,
},
["Secuelas de La Fuente del Alba"] = {
1242160,
},
["[dnt] Ethereal missile"] = {
1242166,
},
["Backup Credit"] = {
1242169,
},
["Espiral necrótica"] = {
1242172,
1242174,
1242175,
},
["Añublo de celador de la Luz"] = {
1242180,
1242213,
},
["[DNT] Orweyna Walking to War Gear"] = {
1242181,
},
["Opresivo"] = {
1242182,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Spawn Spell (Hufton)"] = {
1242190,
},
["Agitación salvaje"] = {
1242192,
1275887,
},
["Drenar potencial"] = {
1242201,
1245476,
1253738,
},
["Impaciencia de Nostwin"] = {
1242240,
},
["Propagación de añublo"] = {
1242244,
},
["Asalto temporal"] = {
1242245,
1243496,
},
["Vinculación de combustible"] = {
1242250,
},
["Recogiendo arma"] = {
1242253,
},
["[DNT] 1 Hour Spawn Timer"] = {
1242256,
},
["Péndolas imbuidas"] = {
1282768,
1282776,
},
["Caminar con la visión"] = {
1242263,
},
["Desaparición de necrófago inferior"] = {
1242274,
},
["[DNT] No Flirting"] = {
1242275,
},
["[DNT] Air Tank Cosmetic"] = {
1242277,
},
["[DNT] machine Shine before spawn"] = {
1242288,
},
["Señor de los muertos"] = {
1256813,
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
["Envoltura aviesa"] = {
1242303,
},
["Custom Hunt [DNT]"] = {
1242305,
},
["Oleada de flujo"] = {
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
["Succionador de velocidad"] = {
1242340,
1242341,
1242342,
},
["Armonizado con el éter"] = {
1242344,
1242345,
1242346,
},
["[DNT] Ping Compressed Air"] = {
1242348,
},
["Tsunami Arcano"] = {
1245422,
},
["Salto infernal"] = {
1242371,
1277058,
},
["Knockback Trigger"] = {
1242372,
1250184,
1250196,
1250198,
},
["Summon Anguish [DNT]"] = {
1242379,
1242380,
1242385,
},
["Falla errática"] = {
1242388,
1243941,
1244112,
1246616,
},
["Sean's Blocking Aura (DNT)"] = {
1242392,
},
["Brinco de fase"] = {
1242410,
1242421,
},
["[DNT] Delves Boss Underwater Effect"] = {
1242411,
},
["Trap Activated [DNT]"] = {
1242427,
},
["Despawn Ping [DNT]"] = {
1242428,
},
["Conversación para aceptar misión de guardián de Arator"] = {
1242435,
},
["Sometiendo"] = {
1242467,
1242485,
},
["Vitalidad serena"] = {
1242468,
1285660,
},
["[DNT] Galvanic Tide - Base"] = {
1242491,
},
["[DNT] Voidling"] = {
1242494,
},
["KristyTest"] = {
1242505,
},
["Piedra de hogar cósmica"] = {
1261068,
},
["Fuera de página"] = {
1242510,
1252945,
1252959,
1279802,
1286887,
1304315,
},
["Llamada de vueladunas"] = {
1242521,
1244891,
},
["Es una escoba"] = {
1242527,
},
["Invocar acechadistorsiones"] = {
1242534,
},
["Garras fantasmales"] = {
1242547,
1242552,
},
["Dissolve In Visual"] = {
1242548,
},
["[DNT] Stop dressing like that"] = {
1242549,
},
["Guadaña de descomposición"] = {
1242561,
1282565,
},
["Fauceoscura enloquecido"] = {
1242590,
1242591,
1242593,
1242595,
1242603,
1242605,
1242606,
1242612,
1242615,
1242644,
1243004,
},
["Corrupción purulenta"] = {
1242601,
},
["Apestar"] = {
1242604,
},
["Obelisco distorsionado por el tiempo de brutalidad"] = {
1242607,
},
["Obelisco distorsionado por el tiempo del Vacío"] = {
1242609,
},
["Obelisco distorsionado por el tiempo del contendiente"] = {
1242610,
},
["Obelisco distorsionado por el tiempo del pacto"] = {
1242611,
},
["Lluvia de añublo"] = {
1242616,
1271974,
1271975,
},
["[DNT] Leviathan Cosmetic Aura"] = {
1242620,
},
["Invocar contendiente guardia apocalíptico"] = {
1242621,
},
["Wrath of Void (DNT)"] = {
1242626,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: ChannelCastDirected and Cower (Hufton)"] = {
1242665,
},
["Putreflor"] = {
1242691,
1242749,
1242969,
},
["Ayudando a Alleria"] = {
1242696,
1242709,
},
["Sincronizar sonidos armónicos"] = {
1242699,
},
["[DNT] Quest - Accept"] = {
1242701,
1243525,
},
["[DNT] Z3 Quest Accept"] = {
1242702,
},
["[DNT] Ping Flyers"] = {
1242744,
},
["Equipar a la fuerza escudo de guardia elfo de sangre"] = {
1242746,
1303836,
},
["Maleficio de parasitismo potenciado"] = {
1242751,
1242754,
1242755,
1242760,
},
["Receptor indigno"] = {
1242752,
},
["Oleada vigorizante"] = {
1242757,
1242761,
1242767,
},
["Tajo de azote"] = {
1242766,
},
["Runa de evasión potenciada"] = {
1242772,
1242773,
1242774,
},
["Paso de errante"] = {
1242775,
},
["Riego"] = {
1242776,
},
["Día 1 del Claustro Umbrío"] = {
1242786,
},
["Tajo arrollador"] = {
1242790,
1242797,
1242810,
},
["Incubación de llamas"] = {
1283491,
},
["Bendición de velocidad potenciada"] = {
1242798,
1242799,
1242800,
1242807,
},
["Viento de fuego efímero"] = {
1242804,
},
["[DNT] Outsider Found"] = {
1242818,
},
["Masa viviente"] = {
1242823,
1242989,
},
["Robar el alma"] = {
1249995,
},
["Imbuyendo energía reshii"] = {
1242841,
1242842,
},
["Tesoro inesperado"] = {
1242844,
1242845,
},
["12.0 Delves - DevouringHost - Submerge (Hufton)"] = {
1242846,
},
["Pasajero de esquife"] = {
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
["Expulsión de parásitos"] = {
1242850,
1242864,
1242865,
1254199,
1265015,
1265016,
1275554,
1275555,
1275557,
1283297,
1283298,
},
["[DNT] Siphon Energy"] = {
1242851,
},
["Flor de Aln'hara"] = {
1242855,
},
["Scritches and Scratches On Me (DNT)"] = {
1242863,
},
["AI Brains - DruidCatRake"] = {
1242870,
},
["Pétalos rechinadores"] = {
1242889,
1242890,
},
["[DNT] Take Fish"] = {
1242891,
1242892,
1242893,
1242894,
},
["Echo Spawn FX [DNT]"] = {
1242896,
},
["Maintain Summon [DNT]"] = {
1242902,
1302324,
},
["[DNT] Warning Decal"] = {
1242906,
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
["Tren de carga"] = {
1242921,
},
["Eco de Nalorakk"] = {
1242953,
},
["Ataque en grupo"] = {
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
["[DNT] Creature - Summon Cover"] = {
1242985,
},
["[DNT] Darkmaw Frenzy Cosmetic"] = {
1242999,
},
["Furia del dios de la guerra"] = {
1243011,
1243015,
1243029,
1243273,
1243488,
},
["Perseverancia de Inercius"] = {
1243005,
1243008,
},
["Velocidad depredadora"] = {
1243012,
},
["Garfas gemelas"] = {
1243020,
},
["Furia de los dioses de la guerra"] = {
1243025,
},
["Reliquia colgante"] = {
1243061,
},
["El destino de los devorados"] = {
1243062,
},
["[DNT] Checkpoint Stone Despawn"] = {
1243065,
},
["Carga de guerra"] = {
1243078,
1249100,
},
["Meditación de batalla"] = {
1243097,
},
["Espíritu fluyente"] = {
1243104,
},
["[DNT] Challenge Venel Lightblood"] = {
1243107,
},
["Dispersión de niebla"] = {
1243110,
1243112,
},
["Garra de distorsión incorpórea"] = {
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
["Rearmando"] = {
1243129,
},
["[DNT] Brain Channel - SitGround and Talk Breakable"] = {
1243132,
},
["Mota del Vacío B"] = {
1243134,
},
["Mota del Vacío C"] = {
1243135,
},
["Mota del Vacío D"] = {
1243136,
},
["Aporreo vengativo"] = {
1243140,
1243141,
1243142,
1243340,
},
["Cancelar aura: Buceo de fase"] = {
1243146,
},
["Eat My Corpse (DNT)"] = {
1243152,
},
["Senda del Dragón"] = {
1243155,
},
["Silk Ball [DNT]"] = {
1243160,
},
["Bendición: Salud victoriosa"] = {
1243161,
1273317,
},
["En compañía de Chana e Iz'ken"] = {
1243163,
},
["<DNT> Summon Chana"] = {
1243168,
},
["Bendición: Victoria de la relajación"] = {
1243171,
1273336,
},
["<DNT> Summon Iz'ken"] = {
1243172,
},
["Bendición: Olas victoriosas"] = {
1243173,
1273348,
},
["Bendición: Presencia del vencedor"] = {
1243174,
1276083,
},
["Bendición: Vendedor de manada de la victoria"] = {
1243175,
},
["Bendición: Victoria por medio del subterfugio"] = {
1243176,
1273372,
},
["Bendición: Prisa abundante"] = {
1243177,
1273402,
},
["Bendición: Victoria a cualquier precio"] = {
1243178,
1273699,
1283756,
},
["Bendición: Crecimiento victorioso"] = {
1243179,
1274177,
},
["Bendición: Cacería interminable"] = {
1243184,
1273318,
},
["Bendición: A la caza de la simplicidad"] = {
1243185,
1273339,
},
["Bendición: Adaptación leal"] = {
1243186,
1277714,
},
["Bendición: Rédito garantizado"] = {
1243187,
1276094,
},
["Bendición: Vendedor de manada de la caza"] = {
1243189,
},
["Bendición: Cacería astuta"] = {
1243190,
1273391,
},
["Bendición: Guía de la cosecha"] = {
1243191,
1273404,
1281578,
},
["Bendición: Apuesta de depredador"] = {
1243192,
1274009,
1280904,
},
["Bendición: Cazador paciente"] = {
1243193,
1274308,
1274311,
},
["Bendición: Llama de vitalidad"] = {
1243194,
1273324,
},
["Bendición: Llama fluida"] = {
1243195,
1277707,
},
["Bendición: Llama boyante"] = {
1243196,
1273353,
},
["Bendición: Llama embrujadora"] = {
1243197,
1276099,
},
["Bendición: Vendedor de manada del fuego"] = {
1243198,
},
["Bendición: Llama creciente"] = {
1243200,
1273395,
},
["Bendición: Celeridad en la cosecha"] = {
1243201,
1273405,
},
["Bendición: Vidrio voraz"] = {
1243202,
1273696,
},
["Bendición: Llama de bonanza eterna"] = {
1243203,
1274391,
1274452,
},
["Bendición: Guerra de desgaste"] = {
1243204,
1273332,
},
["Bendición: Guerra contra amenazas"] = {
1243205,
1273345,
1273346,
1273347,
1276233,
},
["Bendición: Guerra contra las corrientes"] = {
1243206,
1273354,
},
["Bendición: Despojos de guerra"] = {
1243207,
1276107,
},
["Bendición: Vendedor de manada de la guerra"] = {
1243208,
},
["Bendición: Preparativos para tiempos de guerra"] = {
1243209,
1273399,
},
["Bendición: Permanencia de abundancia"] = {
1243210,
1273457,
1273519,
1273535,
},
["Bendición: Festín temerario"] = {
1243211,
1274138,
},
["Bendición: Experiencia de mando"] = {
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
["Blessing: Eagle/Snapdragon (WIP)"] = {
1243221,
},
["Blessing: Eagle/Mammoth (WIP)"] = {
1243223,
},
["Vereesa está cerca"] = {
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
["Blessing: Bear/Mammoth (WIP)"] = {
1243259,
},
["Blessing: Bear/Spider (WIP)"] = {
1243262,
},
["Blessing: Bear/Rat (WIP)"] = {
1243263,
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
["Vereesa está cerca (limpieza)"] = {
1243279,
},
["Entropía inestable"] = {
1243282,
},
["[DNT] Collect"] = {
1243303,
},
["Escena de cliente de bombardeo"] = {
1243313,
},
["Aethas está cerca"] = {
1243321,
1243324,
},
["Introducción de K'aresh"] = {
1243322,
},
["Aethas está cerca (limpieza)"] = {
1243325,
},
["[DNT] Z1 Quest Accept"] = {
1243331,
},
["[DNT] Z4 Quest Accept"] = {
1243332,
},
["[DNT] The Silversun Compact - Completed"] = {
1243334,
},
["Compendio Platasol"] = {
1243335,
},
["Impregnación del Vacío"] = {
1243336,
1264038,
},
["[DNT] Torment Dragonhawk"] = {
1243341,
},
["Sacudida de rotura de velo"] = {
1243346,
},
["A los cielos"] = {
1243349,
},
["Fenómeno floral"] = {
1243352,
},
["[DNT] Solentino go home"] = {
1243363,
},
["[DNT] Phase Lost Creeper"] = {
1243364,
},
["Hackeo descuidado I"] = {
1243365,
},
["Hackeo descuidado II"] = {
1243366,
},
["Hackeo descuidado III"] = {
1243367,
},
["[DNT] Excite Crowd Location Marker"] = {
1243378,
},
["[DNT] Targeting Trigger"] = {
1243382,
},
["¡Mantillo!"] = {
1243383,
1243384,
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
["Espiando al amo de las Sombras Vesheen"] = {
1243399,
},
["[DNT] Corpse Catcher"] = {
1243400,
1243402,
},
["[DNT] Ethereal Challenge Room - Initialization"] = {
1243401,
1252804,
},
["Furia resonadora"] = {
1243405,
1243447,
1255485,
1265855,
},
["Saltar a la fase 02"] = {
1243406,
},
["Embestida devoradora"] = {
1243409,
1243470,
},
["Saltar a la fase 03"] = {
1243410,
},
["Saltar a la fase final"] = {
1243420,
},
["Teletransporte de fase"] = {
1243432,
},
["Maestría de orbe"] = {
1243435,
1272960,
},
["Explosión de página"] = {
1243443,
1243446,
},
["Juramento de venganza"] = {
1243448,
},
["Convergencia del Vacío"] = {
1243453,
},
["Remolino salvaje"] = {
1243462,
1243464,
1243782,
},
["Prepararse"] = {
1243463,
},
["[DNT] Piloting Warframe Creature - Maintain"] = {
1243465,
},
["[DNT] Piloting Warframe Creature - Summon"] = {
1243466,
},
["Cabalgando en ensamblaje bélico"] = {
1243467,
},
["Decapisapo"] = {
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
["Cazar a los débiles"] = {
1243482,
1243483,
1249998,
1249999,
},
["Manos firmes"] = {
1243494,
1249432,
},
["Puré de sapotata"] = {
1243501,
1243521,
},
["El compendio Platasol - Limpieza"] = {
1243543,
},
["[DNT] Jump Charge Into Arena - Knockback"] = {
1243555,
1243558,
},
["Irrupción sobrecogedora"] = {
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
["Revertir gravedad"] = {
1243571,
1243577,
1243580,
},
["Por los aires"] = {
1243609,
1243617,
1243621,
1243662,
1243665,
1243666,
1243670,
},
["Widget Test"] = {
1243626,
},
["(DNT) NPC Ride Vehicle"] = {
1243652,
},
["Golpes diestros"] = {
1243658,
},
["Última resistencia"] = {
1243659,
},
["Trigger Visual [DNT]"] = {
1243661,
},
["Echo Charging FX [DNT]"] = {
1243664,
},
["Se busca: Los cazaalmas"] = {
1243675,
},
["Se busca: rey-nexo Salhadaar"] = {
1243676,
},
["Se busca: Tejeforjas Araz"] = {
1243677,
},
["Se busca: Horrores de la forja"] = {
1243678,
},
["Se busca: Dimensius el Devoratodo"] = {
1243679,
},
["Se busca: Loom'ithar"] = {
1243684,
},
["Faltriquera de blasones del alba de veterano"] = {
1272085,
},
["Espacio destrozado"] = {
1243689,
1243690,
1243692,
},
["Fragmento espacial"] = {
1243695,
1243696,
1243697,
1243698,
},
["Canalizar Luz"] = {
1243706,
1243714,
1243718,
1243724,
1243735,
1252160,
},
["Rotura de égida"] = {
1243707,
},
["[DNT] Jump Charge - Kicked"] = {
1243708,
1248024,
},
["Poción de arcanista"] = {
1243710,
1326902,
1326922,
},
["Barricada"] = {
1301577,
1301578,
1301579,
1301580,
1301582,
1301583,
1301584,
1301585,
},
["<DNT> Despawn Target"] = {
1243716,
},
["Esporas inestables"] = {
1243727,
1245336,
1245337,
},
["Título: Aquel que para nada es un cultor"] = {
1243738,
},
["Fingir muerte permanente (desaturar, disolver Vacío)"] = {
1243745,
},
["Marea gélida"] = {
1243751,
},
["Abismo voraz"] = {
1243766,
1243795,
},
["Visión de Halazzi"] = {
1243762,
1243764,
},
["[DNT] Argus Campaign Skip"] = {
1243767,
},
["Cerca gnómica"] = {
1243780,
},
["Poste de cerca gnómico"] = {
1243783,
},
["12.0 Delves - DevouringHost01 - V01 - On Scenario Step 5 (Hufton)"] = {
1243785,
},
["[DNT] Animkit Safety (moving cancels)"] = {
1243786,
},
["Poste de luz gnómico mecánico"] = {
1243788,
},
["Cajón de movimiento perpetuo"] = {
1243793,
},
["Expositor de armamento de Mecandria"] = {
1243801,
},
["Distribuidor de sustento de mecagnomos"] = {
1243803,
},
["Polen revigorizante"] = {
1243806,
},
["Lavarse en las aguas de Har'kuai"] = {
1243809,
},
["Salir de ensamblaje bélico"] = {
1243816,
},
["Hablar con Halazzi"] = {
1243826,
1243827,
},
["Ácaro de Azhiccar"] = {
1243828,
1243839,
1243849,
},
["(DNT) Kill Credit: Boat Destroyed (MA)"] = {
1243834,
},
["Montando fogata"] = {
1243855,
},
["Aggro Boss [DNT]"] = {
1243858,
},
["Immune to Daze [DNT]"] = {
1243865,
},
["Fervor de batalla"] = {
1246780,
1295735,
},
["Cosecha del Vacío"] = {
1243915,
},
["Llamada de general forestal"] = {
1258545,
},
["[DNT] TEMP!!! visuals"] = {
1243877,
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
["Tormenta de púas fétidas"] = {
1249474,
1249475,
1256157,
},
["Poder de Azeroth"] = {
1246739,
},
["Objetivo de Frenesí aplastante"] = {
1243914,
1243918,
1243921,
1281856,
1281857,
1295278,
},
["Clima de la invasión del Vacío"] = {
1243923,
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
["Acecho putrefacto despiadado"] = {
1243961,
},
["Reflejo exacto de clon parpadeante"] = {
1243990,
},
["Materiales del Frontal de la Muerte"] = {
1244005,
},
["Cosechador retorcido de la Guardia de las Sombras"] = {
1246543,
1246545,
1246868,
},
["Puerta abisal caótica"] = {
1246649,
1246851,
},
["Tiempo de recarga"] = {
1244009,
},
["Completion [DNT]"] = {
1244010,
},
["Target Accept Shared [DNT]"] = {
1244011,
},
["Tazavesh, el Mercado Velado, modo difícil"] = {
1244018,
},
["Ascuas imperecederas"] = {
1272405,
},
["[DNT] Raid Warning - It Could Be Anything"] = {
1244020,
},
["Conjuración mejorada"] = {
1244025,
},
["Destino tejido"] = {
1244057,
},
["Manipulación espacial"] = {
1244031,
},
["Transporte de cajón"] = {
1244032,
1244040,
},
["12.0 Delves - DevouringHost01 - V02 - Intro NPC: Spawn Spell (Hufton)"] = {
1244035,
},
["Clon parpadeante"] = {
1244038,
1244046,
1244050,
},
["Bandeja de muestras de elixires"] = {
1244067,
},
["Manifiesto del maestro de embarcadero"] = {
1244068,
},
["Barrera de hielo mejorada"] = {
1244069,
},
["Lámpara de aduanas de Tazavesh"] = {
1244071,
},
["Mercancía de contrabando"] = {
1244073,
},
["Quandrix del Cártel Xy"] = {
1244074,
},
["Ola de choque rodante"] = {
1244077,
},
["Maqueta del ecodomo"] = {
1244081,
},
["Jaula de energía portátil"] = {
1244082,
},
["Jarrón de energía k'areshi"] = {
1244083,
},
["Misiva rúnica k'areshi"] = {
1244084,
},
["Puesto de los etéreos"] = {
1248030,
},
["[DNT] Ethereal Beam Crawler"] = {
1244089,
},
["Realineación temporal"] = {
1244090,
1244092,
1244093,
},
["Amuleto de Aegwynn"] = {
1244105,
},
["Tejiendo seda de maná"] = {
1244106,
},
["Amuleto de Medivh"] = {
1244107,
},
["Baluarte glacial"] = {
1244110,
},
["[DNT] Magic Paintbrush 1"] = {
1244111,
},
["[DNT] General Trigger 99"] = {
1244115,
},
["Play Movie (DNT)"] = {
1244159,
},
["Ojo gigante"] = {
1244164,
1310469,
},
["Erupción del Nexo"] = {
1244165,
},
["[DNT] Quest Completed"] = {
1244173,
},
["Promoción de la investigación"] = {
1244174,
1248762,
1248763,
1248764,
},
["[DNT] Orange on Head"] = {
1244180,
},
["Mercenario Mercasombra"] = {
1244194,
1244195,
1244199,
1252800,
1252801,
1272902,
},
["Dimensius el Devoratodo - Modo historia"] = {
1244202,
},
["[DNT] Invisible model"] = {
1244206,
},
["Asedio etéreo"] = {
1244208,
1247731,
},
["Disfrazándose"] = {
1244216,
1244219,
},
["Sillazo"] = {
1244227,
},
["[DNT] Magic Paint"] = {
1244242,
},
["Cargar a través"] = {
1244249,
1244252,
1244265,
1244964,
},
["Explosión de asedio Arcana"] = {
1244251,
},
["Contención de congelación profunda"] = {
1244257,
1244294,
},
["Mordisco hiriente"] = {
1244267,
},
["[DNT]Sigar Respawn"] = {
1244270,
},
["[DNT] Sync"] = {
1244273,
},
["Provocar al público"] = {
1244274,
},
["[DNT] In Ethereal Challenge Room"] = {
1244279,
},
["Controlador de dentellada"] = {
1244292,
},
["Montar en esquife"] = {
1244304,
},
["Conducto de fase"] = {
1244306,
1250111,
},
["Energía torrencial"] = {
1244308,
1244309,
1244313,
1290703,
1290704,
},
["Butler [DNT]"] = {
1244322,
},
["Kill Credit and Ping invis bunny wearing VFX aura [DNT]"] = {
1244342,
},
["Lanzamiento colosal"] = {
1244346,
1244366,
1252119,
1257835,
1259292,
1260733,
1261304,
},
["Sacudida de maldición de las Sombras"] = {
1244357,
},
["COSMETIC - Arcane Dissolve Out"] = {
1244360,
},
["Zona de la nada"] = {
1256000,
1256013,
1256014,
1286512,
1287010,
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
["[DNT] Digging - Enemy Spawn Warning"] = {
1244391,
},
["[DNT] Dig Bunny Aura"] = {
1244392,
},
["Activar Dentellada"] = {
1244393,
},
["Desactivar Dentellada"] = {
1244394,
},
["Amenaza hacia"] = {
1244395,
},
["[DNT] Arcane Right Hand"] = {
1244399,
},
["Proyectil de balista"] = {
1244400,
1244616,
},
["Impacto de balista"] = {
1244401,
},
["Célula de éter forjada con maná"] = {
1245397,
},
["Gasa de éter simbiótica"] = {
1245431,
},
["VFX Test"] = {
1244408,
1246507,
},
["Engullidor de esencia incorpóreo"] = {
1247207,
},
["Duende de maná retorcido"] = {
1247081,
1247297,
1247500,
1247511,
},
["Hechizo de aparición de estudiante"] = {
1244420,
},
["[DNT] Temp Lower Aggro Radius"] = {
1244430,
},
["eyectar (hufton)"] = {
1244450,
},
["Medidor social"] = {
1244454,
},
["Social Meter Drain [DNT]"] = {
1244457,
},
["Agotamiento social"] = {
1244458,
},
["12.0 Delves - DevouringHost01 - V02 - Pickup and Carry: Summon (Hufton)"] = {
1244466,
},
["Núcleo de Tormentarion"] = {
1244467,
},
["Argucia de pantera"] = {
1244475,
1280316,
1280352,
},
["Ecodomo Al'dani"] = {
1244479,
},
["Manos de lagarto"] = {
1244480,
},
["A Dog-eared Book"] = {
1244481,
},
["Ira de la naturaleza"] = {
1244494,
1244503,
1244560,
1245118,
1245143,
},
["Sombras cambiantes"] = {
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
["Portal a las Tierras Altas Crepusculares"] = {
1244524,
},
["<DNT> Spawn"] = {
1244526,
},
["Sangre salpicada"] = {
1244532,
},
["Colmillo de zarzas"] = {
1244538,
},
["[DNT] Test Sound Water Bubbling Channel Beam"] = {
1244539,
},
["[DNT] Market Adds Ping"] = {
1244540,
1244542,
},
["Hambre de batalla"] = {
1244547,
1244550,
1244553,
},
["Ofrecer fragmentos de cielo"] = {
1244548,
1244549,
1269912,
},
["[DNT] Test Sound Water Channel Omni"] = {
1244558,
},
["[DNT] Become  Hostile"] = {
1244559,
},
["Inoculación del Vacío"] = {
1244564,
},
["[DNT] Test Sound Water Channel Beam"] = {
1244568,
},
["Nota estridente"] = {
1244596,
},
["Cristal del Vacío"] = {
1244617,
},
["Fractura rúnica"] = {
1244623,
},
["Explosión de sonido"] = {
1244630,
1244633,
1244634,
},
["[DNT] Test Sound Water Boiling State Medium"] = {
1244635,
},
["[DNT] Test Sound Water Bubbling State Medium"] = {
1244669,
},
["Cosmetic - Petalwing Kidnap Child"] = {
1244670,
},
["Montar en halcón zancudo ensillado"] = {
1244807,
},
["Vuelta triunfal"] = {
1244862,
},
["Estabilizador del Vacío"] = {
1244869,
},
["Tenazas formainjertos"] = {
1244880,
1277820,
},
["Martillo formainjertos"] = {
1244881,
1277821,
},
["Cincel formainjertos"] = {
1244884,
1277822,
},
["Laureles etéreos"] = {
1244887,
},
["Llamada de acechadistorsiones"] = {
1244892,
},
["Early Death Transition [DNT]"] = {
1244894,
1244898,
},
["Mota de Vacío puro"] = {
1244895,
},
["<DNT> Scale Aura"] = {
1244899,
},
["¡Machaque violento!"] = {
1244901,
1277825,
},
["<DNT> Missile to Trigger scale"] = {
1244903,
},
["Herida rúnica"] = {
1244906,
},
["Guja rúnica"] = {
1270858,
},
["Cincel empalador"] = {
1244914,
1277824,
},
["Desgarro formainjertos"] = {
1244919,
1277823,
},
["Geologist Field Journal"] = {
1244930,
},
["Checklist of Minor Pleasures"] = {
1244932,
},
["Asustador de estudiantes"] = {
1244935,
},
["Reevaluate Quest [DNT]"] = {
1244937,
1244957,
1316611,
},
["Mota de energía primigenia"] = {
1244939,
},
["Mota de luz"] = {
1244940,
},
["Invocar a Shadra"] = {
1244946,
1244949,
1282655,
},
["Quiet Suicide [DNT]"] = {
1244950,
1244975,
},
["Shadra [DNT]"] = {
1244961,
},
["Recolector de anomalías"] = {
1244969,
1244971,
1244973,
},
["Misil de anomalía"] = {
1244984,
1244995,
1245014,
},
["Dummy - Can Siphon [DNT]"] = {
1244987,
},
["Solicitar Martillo de tormenta"] = {
1244991,
},
["Argucia de errante"] = {
1245025,
},
["Masacre oscura"] = {
1245032,
1245033,
1245034,
1245035,
1245036,
1245037,
1245038,
1290002,
},
["Caza"] = {
1252457,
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
["Disonancia de manifestaciones"] = {
1245071,
},
["[DNT] Underwater Walking"] = {
1245082,
},
["Mirada vil persistente"] = {
1245094,
1245163,
1246913,
},
["Charco de pintura"] = {
1245091,
},
["Jefe etéreo"] = {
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
["Dispositivo Arcano improvisado"] = {
1245136,
},
["[DNT] Hey, Free Artifact Weapon!"] = {
1245139,
},
["[DNT] Entry Door - Spawn Visual"] = {
1245144,
},
["Odio fracturamentes"] = {
1245637,
},
["Long Damage Visual Area Trigger"] = {
1245152,
1245170,
1245176,
1245179,
1245195,
1245196,
},
["[DNT] Shell reward"] = {
1245159,
},
["Naturaleza depredadora"] = {
1245178,
},
["Mota oscura"] = {
1249847,
1249849,
1249850,
1250089,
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
["Putrefacción molesta"] = {
1245181,
1271960,
},
["[DNT] Combat Keeper"] = {
1245182,
},
["[DNT] Reinforced Barrier"] = {
1245184,
},
["Llevando efigies malditas"] = {
1245204,
},
["[DNT] Bonus Collection - Player Choice"] = {
1245209,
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
["Long Damage Visual Area Trigger Mythic"] = {
1245307,
1245316,
1245317,
1245319,
},
["Rayo enfocado"] = {
1245310,
1245428,
1245434,
},
["Aguas agitadas"] = {
1245323,
1245328,
},
["Track Pets"] = {
1245325,
1245326,
},
["Activador de cachivache"] = {
1245329,
1245331,
1245334,
1245335,
},
["Agua agitada"] = {
1245333,
1245382,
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
["Perforación primigenia"] = {
1245362,
},
["Desafiando a un \"entrenamiento\""] = {
1245366,
},
["[DNT] Override Spells"] = {
1245373,
},
["Cazador Arcano"] = {
1245376,
},
["[DNT]Portal Teleport"] = {
1245379,
},
["[DNT]DespawnRelocators"] = {
1245380,
},
["Frenado de flor de Luz"] = {
1245387,
},
["[DNT] Summon Petalwing"] = {
1245390,
},
["<DNT> Totem"] = {
1245399,
},
["Caída en picado voraz"] = {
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
["Asiento 1 de montura de Lanzamiento inverso (secuestro a la ID seleccionada)"] = {
1245415,
},
["Allanamiento"] = {
1245416,
1245761,
},
["[DNT] Roamer Noise"] = {
1245419,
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
["Allanada"] = {
1245436,
},
["[DNT] Perma Portal Visual"] = {
1245442,
},
["Marcar morador celestial"] = {
1245444,
1245445,
},
["Devastación corrupta"] = {
1245446,
1245452,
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
["Espora bomba"] = {
1245466,
1245468,
1245665,
1248033,
1248057,
1248067,
1248068,
},
["[DNT] Boss Jump Charge"] = {
1245471,
},
["<DNT> Summon Totem"] = {
1245473,
1245475,
},
["Agresión de Erus"] = {
1245477,
1245561,
},
["12.0 Delves - DevouringHost01 - V03 - Delayed Cancel Aura P2 (Hufton)"] = {
1245487,
},
["Lente de enfoque"] = {
1245490,
},
["Rugido feral"] = {
1245492,
1245505,
},
["Cosmetic - Alpha State 0% - W/Sound"] = {
1245501,
},
["Comprobación de Patada del sol naciente"] = {
1245502,
},
["Comprobación de Patada giratoria de la grulla"] = {
1245503,
},
["Comprobación de Patada oscura"] = {
1245504,
},
["Comprobación de Palma del tigre"] = {
1245506,
},
["Poción de celeridad de Wenalo"] = {
1245507,
},
["Beneficio de maestría"] = {
1245513,
},
["Elixir de sutileza de Ilomai"] = {
1245515,
},
["Ungüento crítico de Nayeli"] = {
1245516,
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
["Move Right (DNT)"] = {
1245540,
},
["TIme to Move (DNT)"] = {
1245545,
},
["Reiniciar energía"] = {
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
["Recuerdo cristalizado"] = {
1245562,
1245566,
1245831,
},
["12.0 Delves - DevouringHost01 - V03 - Bomb: Spawn Spell (Hufton)"] = {
1245564,
},
["Garfas destrozadoras"] = {
1245565,
},
["[dnt] Meat to Cauldron"] = {
1245571,
},
["Cancelar armas"] = {
1245589,
},
["[dnt] Signal Meat to Cauldron"] = {
1245600,
},
["Kill Credit to Demon Creator (DNT)"] = {
1245620,
},
["Presión de polvo"] = {
1245629,
},
["Vendaval de sanguispinos"] = {
1245635,
},
["Demencia Arcana"] = {
1245643,
},
["Colmillo de Ezzorak"] = {
1245645,
1245647,
1264892,
1280355,
},
["[DNT] Fill Reliquary"] = {
1245648,
},
["¡Ensillado!"] = {
1245649,
},
["Cancel Saddled Up [DNT]"] = {
1245650,
},
["Inercia de cazador"] = {
1245658,
},
["Hawkstrider Vehicle - Ping Self and Summons [DNT]"] = {
1245661,
},
["Reverse Cast Taplist (DNT)"] = {
1245663,
},
["Regurgitar kóbold"] = {
1245715,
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
["Visión de Aln"] = {
1264920,
},
["Visual de piedra rúnica"] = {
1245699,
},
["[dnt] Signal Mushroom to Cauldron"] = {
1245701,
},
["Embozo de Aln"] = {
1245727,
1270820,
1276114,
},
["Plumas corruptas"] = {
1245728,
1245771,
1263436,
1263442,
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
["Agotamiento inminente"] = {
1245745,
},
["Energía de polvo de Aln"] = {
1245748,
},
["Azote champiañublo"] = {
1245749,
},
["Lentes de singularidad"] = {
1245750,
},
["Play Client Scene (DNT)"] = {
1245755,
1245783,
},
["[DNT] In Reality"] = {
1245762,
},
["Orden sangrienta"] = {
1245767,
1245779,
},
["Deuda sangrienta"] = {
1245769,
},
["Ruptura de raíz de añublo"] = {
1245772,
},
["Furia de Aspore"] = {
1245774,
},
["[DNT]Technique Enabling Aura"] = {
1245776,
},
["Shadowy Fingers [DNT]"] = {
1245777,
1268902,
},
["Eco de depredación"] = {
1245792,
1245794,
1245795,
1284079,
},
["[DNT] Lucia Yanks Player"] = {
1245793,
1245849,
},
["[dnt] Snack to Ground"] = {
1245797,
},
["Fuera del ring"] = {
1245825,
1245826,
1247670,
},
["Orbe Cósmico"] = {
1245829,
1245841,
},
["Generic: Camera Shake with Rumble Sound (Hufton)"] = {
1245833,
},
["[dnt] Snack to Player"] = {
1245836,
},
["Elección de piedra rúnica"] = {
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
["Esencia canibalizada"] = {
1245842,
1245844,
1255546,
},
["Escombros desmoronados"] = {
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
["Esencia de polvo de Aln"] = {
1254839,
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
["Atrapar (parte 1)"] = {
1245865,
1303834,
},
["Atrapar (parte 2)"] = {
1245866,
},
["Colocando un estandarte"] = {
1245868,
},
["Materia en órbita"] = {
1245874,
1245925,
},
["Te están invocando"] = {
1245875,
},
["Catch Part 1 (Reverse Cast 2) (DNT)"] = {
1245878,
},
["Catch Part 2 (Reverse Cast 1) (DNT)"] = {
1245879,
},
["Bendición menor de Halazzi"] = {
1245881,
},
["Bendición menor de Jan'alai"] = {
1245884,
},
["Bendición superior de Halazzi"] = {
1245885,
},
["Lanzar fragmentos de cielo"] = {
1245915,
},
["Poder de Rasganoche"] = {
1254007,
},
["Destrozo exhaustivo"] = {
1245922,
},
["Cápsula de armonización"] = {
1245927,
1245936,
1245942,
},
["Derrota"] = {
1245929,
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
["Acto de servicio"] = {
1245937,
},
["[DNT] Aln'sharan's Call"] = {
1245946,
},
["Límites desatados"] = {
1245947,
},
["Bendición efímera"] = {
1245950,
},
["Montar en Kalgorg"] = {
1245953,
},
["[DNT] Loot Spore - Spawn Warning"] = {
1245966,
},
["[DNT] Change Research Preferences"] = {
1245970,
},
["Esferas explosivas"] = {
1245980,
1245997,
1245999,
},
["[DNT] NPC Ride Kalgorg"] = {
1245990,
},
["Ladrillo de hospitalidad terráneo parecido al queso"] = {
1245994,
},
["Barra de mina cortada de Dorn"] = {
1245995,
},
["Ecos"] = {
1245996,
},
["Abriendo tesoro escondido"] = {
1246003,
},
["Arcane Portal [DNT]"] = {
1246004,
},
["Follow the Echo [DNT]"] = {
1246005,
},
["[DNT] Kill Manifestations"] = {
1246013,
},
["[DNT] Inside House Interior"] = {
1246018,
},
["Engendro Destrozado"] = {
1246025,
},
["Push Loot Farstrider Rec (DNT)"] = {
1246034,
},
["Llenar el tanque"] = {
1246044,
1246048,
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
["Orden: Mostrar dominancia"] = {
1246061,
1246164,
1246253,
},
["Arma de asta abisal"] = {
1246068,
},
["[DNT] Moldering Fighter Aura"] = {
1246073,
},
["Grietaelin"] = {
1246076,
},
["Furia de Lunargenta"] = {
1246078,
1246079,
1246080,
},
["Push Loot Blood Knight Rec (DNT)"] = {
1246081,
},
["Cuartel de los Exploradores de las Profundidades"] = {
1246082,
1251977,
},
["Push Loot Magister Rec (DNT)"] = {
1246083,
},
["Triple Cast Rec Loot (DNT)"] = {
1246084,
},
["Cosmetic - Confused State (Head)"] = {
1246086,
},
["[DNT] Summon Chunks"] = {
1246090,
},
["Cosmetic - Void Teleport Away"] = {
1246091,
},
["Gran lealtad"] = {
1246099,
1247773,
},
["Portal Advert (DNT)"] = {
1246107,
1246109,
},
["Avisar a Vereesa"] = {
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
["La Llama Anecoica"] = {
1246116,
1246220,
1246251,
1255177,
},
["Amonestación de la Luz"] = {
1246117,
},
["Atomizar"] = {
1246120,
},
["Estasis de Suramar"] = {
1246123,
},
["Cuarzo chillón"] = {
1246124,
},
["[DNT]Waystone Visual"] = {
1246125,
},
["Llamada de Ohn'ahra"] = {
1246126,
},
["[DNT] Call for Help"] = {
1246127,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Talk & Talk (Hufton)"] = {
1246129,
},
["Perjuicio de clon de las Sombras"] = {
1246130,
},
["Llamada de Al'Akir"] = {
1246131,
},
["Toque de olvido"] = {
1246143,
},
["Eliminar vinculación"] = {
1246144,
},
["Agitación de polvo de Aln"] = {
1246149,
1246827,
1262289,
1262303,
1262410,
1262422,
1268920,
1282001,
1282074,
1282137,
},
["Invocar a Za'hran"] = {
1246153,
1247674,
1247675,
1247676,
1247677,
1269552,
},
["Tejido de raíz salvaje"] = {
1246154,
1246156,
1246157,
1263711,
1263714,
1263759,
},
["Posesiones recuperadas"] = {
1246159,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Elves"] = {
1246163,
},
["Efigies ardientes"] = {
1246170,
1246177,
1257901,
},
["[DNT] Lucia Kalgorg Beam"] = {
1246171,
},
["Desenredo entrópico"] = {
1247907,
},
["Eco de recuerdo"] = {
1246176,
},
["Eco de permanencia de recuerdo"] = {
1246178,
},
["Play Ship Cannons Scene (DNT)"] = {
1246180,
},
["Portal parpadeante activado"] = {
1246187,
},
["Relic 04 - Attune to the Echoless Flame (CHANGE TO START MINI-GAME!) [DNT]"] = {
1246189,
},
["Cosmetic Belf Wine Glass"] = {
1246205,
},
["Chasquido brutal"] = {
1246209,
},
["Trampabot invocado"] = {
1246236,
},
["Acechador del Vacío invocado"] = {
1246237,
},
["Trepador invocado"] = {
1246238,
},
["Oso de guerra invocado"] = {
1246239,
},
["Tormenta invocada"] = {
1246240,
},
["Dracohalcón invocado"] = {
1246241,
},
["Reptarboledas invocado"] = {
1246242,
},
["Engendro de luz invocado"] = {
1246243,
},
["Ánima del Vacío invocada"] = {
1246244,
},
["Abisario invocado"] = {
1246245,
},
["Necrófago invocado"] = {
1246246,
},
["Maligno de maná invocado"] = {
1246247,
},
["Saltadrusts invocado"] = {
1246248,
},
["Sombra invocada"] = {
1246249,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Critter"] = {
1246252,
},
["[DNT] Spawn H 3 loop"] = {
1246254,
},
["Poción de sabio"] = {
1296729,
1331902,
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
["Vincular a las Sombras"] = {
1246300,
},
["AI Advert - Endeavor - Mechagon -  Mechagnome Teleport"] = {
1246310,
},
["Invocar miniequipo médico"] = {
1246313,
},
["[dnt] Fear"] = {
1246314,
1277156,
},
["[dnt] Despawn (with Delay)"] = {
1246315,
},
["Meddy Dialogue (DNT)"] = {
1246317,
},
["Miniequipo médico"] = {
1246320,
1246321,
},
["Spotlight (Scaled to Creature)(50% Alpha)"] = {
1246322,
},
["Cortador de fase"] = {
1246323,
1246324,
1247713,
},
["Rayador de fase"] = {
1246325,
},
["¡Mortificado!"] = {
1246326,
},
["First Vision Trigger"] = {
1246330,
},
["Segunda visión"] = {
1246331,
1246449,
},
["Tercera visión"] = {
1246332,
1246450,
},
["KC: Clues [DNT]"] = {
1246334,
},
["Has pulsado el botón"] = {
1246336,
},
["[DNT] 11.2.7 - Neighborhood - Intiaitive - Mechagon - Phase Aura - (JKM)"] = {
1246337,
},
["Profundidad de la Horda"] = {
1246340,
},
["Profundidad de la Alianza"] = {
1246341,
},
["Permitir que la gente se esconda"] = {
1246342,
},
["Poción de sangre de fase"] = {
1246345,
1246346,
1248290,
1248291,
1248294,
1248303,
1248308,
},
["Poderío"] = {
1246347,
},
["Hambre del más allá"] = {
1248322,
},
["Astucia callejera"] = {
1246366,
},
["[DNT]Disqualified Aura"] = {
1246368,
},
["Cacería de fase"] = {
1246369,
1246371,
},
["Morta'ka contenido"] = {
1246370,
},
["Despertar la flor de Luz"] = {
1246372,
1246382,
1246527,
1246559,
},
["Vestigios de Conquista"] = {
1246374,
},
["Vestigios de Entropía"] = {
1246375,
},
["Hoja a medio formar"] = {
1246376,
1257506,
},
["Corazón del Devorador"] = {
1246377,
},
["En letargo"] = {
1246379,
},
["Escuchar el ansia de sangre"] = {
1246381,
1246383,
1246465,
1246467,
},
["Seekers 01 (DNT)"] = {
1246420,
},
["Mancillado por la flor de Luz"] = {
1246443,
},
["Update Interaction [DNT]"] = {
1246444,
},
["Primera visión"] = {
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
["Tajo de falla"] = {
1246461,
1246462,
1258401,
},
["Hoja de zarza"] = {
1246468,
1260787,
},
["[DNT] Remix Intro"] = {
1246470,
},
["[DNT] Apparatus Missile"] = {
1246471,
},
["Acechador de sonido de tamiz arcanomátrico"] = {
1246489,
1246511,
},
["Paso de las zarzas"] = {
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
["Despertar de raíz"] = {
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
["Unidad entrópica"] = {
1246536,
1246537,
},
["Atadura de la nada"] = {
1246541,
},
["[DNT] Object Cosmetic"] = {
1246546,
1246548,
},
["Aniquilador empíreo"] = {
1246552,
},
["Inmolación espontánea"] = {
1292047,
},
["[DNT] Object Cosmetic - Destroyed"] = {
1246557,
},
["[ DNT]11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Area Aura"] = {
1246560,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Update Interactions"] = {
1246561,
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
["Mecabomba"] = {
1246575,
},
["Vacío implosivo"] = {
1246576,
},
["Rugido de Nalorakk"] = {
1246578,
},
["Tótem conductivo"] = {
1246579,
},
["Flechas buscacorazones"] = {
1246581,
},
["Raíces apresadoras"] = {
1246582,
},
["Erupción de la Luz"] = {
1246583,
},
["Destrozo del Vacío"] = {
1246585,
},
["Congelación súbita"] = {
1246586,
},
["Maná salvaje"] = {
1246587,
},
["Espinas detonantes"] = {
1246588,
},
["[DNT]Empowered Broker Qualifying Aura"] = {
1246590,
},
["[DNT]Aura Checks"] = {
1246606,
},
["Haz de Luz concentrado"] = {
1246607,
1253690,
1253694,
1276747,
1302809,
1302811,
},
["Master EAB Control [DNT]"] = {
1246608,
},
["Tallador celestial"] = {
1246610,
1246758,
},
["Precisión Arcana"] = {
1246611,
1246757,
},
["Astilla de energía"] = {
1246612,
},
["Sobrecargando la succión de maná"] = {
1246622,
},
["[DNT] Control Bunny Clickable Box"] = {
1246623,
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
["Activación de predicción"] = {
1246639,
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
["Elixir de Yu'relen"] = {
1246655,
},
["Savialuz"] = {
1246660,
},
["Rend [DNT]"] = {
1246662,
},
["Holding Letter [DNT]"] = {
1246668,
},
["Catalizador sanguino"] = {
1246674,
},
["Brebaje efervescente"] = {
1246688,
1251425,
},
["Poción de energía"] = {
1246707,
1319597,
},
["Asustado."] = {
1246711,
},
["[DNT]check stack of aura visual"] = {
1246712,
},
["Votado"] = {
1246718,
},
["[DNT] Create Flower"] = {
1246721,
},
["[DNT] Breath Facing"] = {
1246743,
},
["Persuadir"] = {
1246748,
},
["Floating Teapot [DNT]"] = {
1246750,
},
["Grilletes mágicos"] = {
1246756,
1246997,
1247000,
1247001,
},
["Vacío residual"] = {
1246759,
},
["Fel Dampening Ward - Apply Shader Aura"] = {
1246766,
},
["Pruebas realizadas recientemente"] = {
1246770,
},
["¡Corrupto!"] = {
1246771,
},
["Té de flor fantasma"] = {
1247739,
},
["Ping Corrupted Creature [DNT]"] = {
1246782,
},
["Núcleo estelar"] = {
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
["Desgarrón temporal"] = {
1246796,
},
["[DNT] Infernal Spawn"] = {
1246800,
},
["Destrozo abisal"] = {
1246803,
},
["Invocando a Heka'tamos"] = {
1246808,
},
["Ritual Cosmetic"] = {
1246809,
1246812,
1246814,
},
["Beber té"] = {
1246810,
1249583,
1249586,
},
["Trizar mejorado"] = {
1246811,
},
["Espora del Vacío"] = {
1246813,
},
["El anillo 1"] = {
1246815,
},
["Ropero de invencibilidad"] = {
1246818,
},
["Magma abrasador"] = {
1246821,
},
["Final del viaje (temporada 3)"] = {
1246824,
},
["Flecha buscarrodillas"] = {
1246826,
1246833,
},
["[DNT] Unstable Mixture Ping"] = {
1246828,
},
["Zapador de la Guardia de las Sombras"] = {
1246835,
},
["Botas de ceguera veloz"] = {
1246841,
1246844,
},
["Sobrecargar barrera Arcana"] = {
1246843,
},
["[DNT] Arcane Barrier Cosmetic"] = {
1246846,
},
["[DNT]Energy"] = {
1246848,
},
["Baraja de varias cosas"] = {
1246850,
1246853,
1246854,
1246859,
},
["Fijar falso"] = {
1246857,
1246880,
},
["Esencia de flor de Luz"] = {
1246858,
1246866,
1247036,
1308388,
},
["Martin Furia"] = {
1246861,
},
["Tirar de planta marchita"] = {
1246867,
},
["Akil'zon, loa de la victoria"] = {
1246869,
},
["[DNT]Relocator Cooldown Aura"] = {
1246873,
},
["Tarro de mayonesa infinita"] = {
1246876,
},
["Abrumar presa"] = {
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
["Impacto del pesar"] = {
1246887,
},
["Armilla ren'dorei tenebrosa"] = {
1246889,
},
["Arpa de fénix brillante"] = {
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
["Escoba embrujada"] = {
1246904,
},
["Fuente de agua reluciente"] = {
1246905,
},
["Cosmetic - Void Teleport In"] = {
1246911,
1266245,
1293822,
1296005,
1303931,
},
["Fade from Black - Loaded Into Wandering Isle zone [DNT]"] = {
1246920,
},
["Pilones de infusión"] = {
1246921,
1246990,
1246991,
1247637,
1247663,
1247664,
1247665,
1247672,
1247971,
1247972,
},
["Halazzi, loa de la caza"] = {
1246931,
},
["Jan'alai, loa de la magia"] = {
1246932,
},
["Nalorakk, loa de la guerra"] = {
1246933,
},
["Kulzi, loa de la medicina"] = {
1246934,
},
["Filo, loa de la infancia"] = {
1246935,
},
["Pahk, loa del abismo"] = {
1246936,
},
["Alfombra de pelaje sin'dorei estampada"] = {
1246937,
},
["Estante de muro haranir envuelto en cuero"] = {
1246938,
},
["Mot'amra, loa de la pestilencia"] = {
1246944,
},
["Activar emisor Arcano"] = {
1246945,
},
["Lameabismos"] = {
1246955,
},
["Eco primigenio"] = {
1246957,
},
["[DNT] Throw Missile"] = {
1246958,
},
["[DNT] Warp Stalker Catch"] = {
1246961,
1246964,
},
["Ojos vendados"] = {
1246980,
},
["Salva de lanzas venenosas"] = {
1246986,
1246987,
1247028,
1253315,
1253326,
},
["[DNT] Rescue Bark - Ethereal"] = {
1247009,
},
["Presagista del fin de los días"] = {
1247010,
},
["[DNT] Rescue Bark - Void Elf"] = {
1247017,
},
["Invocado"] = {
1247019,
},
["[DNT] Bonfire - HWT"] = {
1247020,
},
["Trizar profundo"] = {
1247025,
},
["Desafío de Astalor"] = {
1247041,
1248063,
},
["12.0 Max - Q02a/Q02b - Quest Accept VO"] = {
1247042,
},
["Succión del Vacío"] = {
1247046,
},
["Escudo fluorescente"] = {
1247050,
},
["Enfoque gélido"] = {
1247055,
},
["Golpe serrado"] = {
1247058,
},
["Fileteando"] = {
1247064,
},
["Trasladador"] = {
1247065,
1247079,
},
["Torbellino de Vacío"] = {
1247085,
},
["[DNT] Siphon Stave Trail - West"] = {
1247088,
},
["Cono de Escarcha"] = {
1247090,
},
["[DNT] Siphon Stave Trail - Central"] = {
1247092,
},
["[DNT] Siphon Stave Trail - Eastern"] = {
1247096,
},
["Pintando mural"] = {
1247108,
},
["¿Lindo?"] = {
1247128,
},
["¿Da miedo?"] = {
1247129,
},
["Plegarias eficientes"] = {
1247131,
},
["Ritual de transformación"] = {
1247134,
},
["¡Envío rápido de raíces!"] = {
1247135,
},
["Doblega las raíces para que cumplan la voluntad de Ruilla."] = {
1247148,
},
["Relic 06 - Wire Uncrossing Mini-Game 03 - Kill Credit to Player Only + Cancel Aura [DNT]"] = {
1247151,
},
["Aura de jugador"] = {
1247155,
1293467,
},
["Arcane Manifestation Death Cosmetic"] = {
1247158,
},
["Masacrar presa"] = {
1247161,
1247191,
},
["Void Manifestation Death Cosmetic"] = {
1247162,
},
["[DNT] Outsiders Leave"] = {
1247165,
},
["Enfoque en la sanación"] = {
1247166,
},
["Devolver pesar"] = {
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
["Rejuvenecer azotador chamuscado"] = {
1247185,
},
["Flecha angustiosa"] = {
1247196,
},
["Calmar la tierra"] = {
1247203,
},
["[DNT] Brew Tea"] = {
1247204,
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
["Intervención de Russula"] = {
1247270,
},
["Raíz del Mundo"] = {
1247271,
},
["Llamada de On'ohia"] = {
1247272,
},
["[DNT] Bonfire - Silly"] = {
1247273,
},
["Esperanza del Cielo"] = {
1247274,
},
["[DNT] Bonfire - Nothing"] = {
1247276,
},
["Caos de asaltante temporal"] = {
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
["Tambor de lazos renovados"] = {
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
["Núcleo negro"] = {
1247370,
1247375,
},
["Elegido de Nalorakk"] = {
1247374,
1267088,
1282836,
},
["Tótem volátil"] = {
1247376,
1247516,
},
["Relic 06 - Root Path Client-Side Scenes [DNT]"] = {
1247380,
},
["Relic 06 - PC BattleRoar Animkit to Chase away Poison from Above [DNT]"] = {
1247388,
},
["Misión del mundo de K'aresh"] = {
1247398,
},
["[DNT]So'leah Great Vault Credit Aura"] = {
1247399,
},
["Portal al Bosque Canción Eterna"] = {
1247406,
},
["Portal a Z2"] = {
1247407,
},
["Portal a Z3"] = {
1247408,
},
["Portal a Z4"] = {
1247409,
},
["Portal a la diversión"] = {
1247410,
},
["Velo rojo, mano a punto"] = {
1247421,
},
["Fase de orador del Sino"] = {
1247502,
},
["Raíz vil"] = {
1247517,
1259067,
},
["Summon Voidstalkers [DNT]"] = {
1247518,
},
["Combustión explosiva"] = {
1247522,
},
["Pedacitos de alma grumosos"] = {
1247523,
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
["Liberando a Nadia"] = {
1247572,
},
["[DNT] Feed Tea"] = {
1247573,
},
["Claridad de Akil'zon"] = {
1247577,
},
["Presteza de Halazzi"] = {
1247578,
},
["Calidez de Jan'alai"] = {
1247579,
1308662,
},
["Resolución de Nalorakk"] = {
1247580,
},
["Sonido arcanomátrico descendiendo"] = {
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
["Ola de gravedad"] = {
1247611,
1247612,
1250836,
1250838,
},
["Equiparse con atuendo de transfiguración"] = {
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
["Regalo de Shadra"] = {
1248161,
},
["Estrella en un tarro"] = {
1247632,
},
["[DNT] [Do not use] UX test break all machine"] = {
1247633,
},
["Prueba de Eternus: Arenas del tiempo"] = {
1247636,
1247643,
},
["Venda de repuesto de Adarus"] = {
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
["[DNT] Clear Quest"] = {
1247659,
1251769,
1252221,
},
["No veo... nada de nada"] = {
1247671,
},
["[DNT] Taunt Crowd - On Channel Interrupted"] = {
1247678,
},
["[DNT] [Do not use] UX test break 1 machine"] = {
1247682,
},
["Pincho de espinas"] = {
1247746,
},
["Enmoheciendo"] = {
1247688,
},
["Proteger y sanar Harandar"] = {
1247696,
},
["Cálculo de Moratari"] = {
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
["Borrar Ponerse al día"] = {
1247718,
},
["Iniciar Ponerse al día con The War Within"] = {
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
["Prueba de Eternus: Líneas temporales manifestadas"] = {
1247752,
1247755,
},
["Líneas temporales manifestadas"] = {
1247758,
1255767,
},
["[DNT]Silkworm Power Bar Color"] = {
1247763,
},
["Fin del invierno"] = {
1247775,
},
["[DNT] Hex Glow"] = {
1247801,
},
["Invocar a mercenario hambriento"] = {
1247811,
1247813,
1247821,
1247824,
1247866,
1247868,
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
["Eco repulsivo"] = {
1247846,
},
["[DNT] Cancel Steward Guardian Aura"] = {
1247884,
},
["[DNT] Heckle"] = {
1247903,
1247905,
1247915,
1248370,
1248371,
1248373,
},
["Eliminar transfiguraciones actuales"] = {
1247917,
},
["Recoger bayas"] = {
1247920,
1247941,
},
["Cancel Bombing Run Clientscene [DNT]"] = {
1247927,
},
["Purifying Beam (Impact Visual) [DNT]"] = {
1247936,
},
["Latigazo umbrío"] = {
1247937,
1248006,
1252885,
1271388,
},
["[DNT] Close to Steward"] = {
1247950,
},
["Portal a Aguja del Odio"] = {
1247954,
},
["Carga de pérdida"] = {
1247957,
},
["Devolver sentimiento de pérdida"] = {
1247958,
},
["Orador del Sino: opción 1"] = {
1247961,
},
["12.0 Max Campaign - Ch 1 - Technicians Servicing Warframe"] = {
1247962,
},
["[DNT] Ping Steward - Cover"] = {
1247964,
},
["Orador del Sino: opción 2"] = {
1247968,
},
["Orador del Sino: opción 3"] = {
1247969,
},
["Bengala de cicatriz de Luz"] = {
1247976,
1247984,
1255699,
1261558,
1264439,
1264450,
1264452,
1265954,
1265985,
},
["Recoger micropozo"] = {
1247977,
1247986,
},
["Prueba de Eternus: Ocaso del Infinito"] = {
1247979,
1247980,
},
["Fanatismo extremo"] = {
1247982,
},
["Ocaso del Infinito"] = {
1247983,
},
["Espíritu resucitado"] = {
1247992,
1247995,
1247996,
1248005,
},
["Asesino motivado"] = {
1247993,
},
["Prueba de Eternus: Reflejos del crepúsculo"] = {
1247994,
1248051,
},
["Disipador de calor"] = {
1248002,
},
["Adepto de lanzamiento doble"] = {
1248014,
},
["Exploración astral"] = {
1248015,
},
["[DNT] Lightbloom Teleport"] = {
1248022,
},
["Bota de moco"] = {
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
["Protocolos de reparación disponibles"] = {
1248034,
},
["[DNT] Ping Thornmaw"] = {
1248036,
},
["Elección de Ponerse al día"] = {
1248038,
},
["Invocar tomo"] = {
1248048,
1257537,
},
["Consultar el tomo"] = {
1248049,
1255165,
},
["Rompeorbes"] = {
1248052,
},
["Reflejos del crepúsculo"] = {
1248054,
},
["[DNT] Massive Damage"] = {
1248056,
},
["Portal a la Aguja del Pesar"] = {
1248069,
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
["Esqueje deformado por el abismo"] = {
1248105,
1248107,
},
["Contrato de sangre"] = {
1248108,
1248109,
1249932,
},
["Singularidad inestable"] = {
1248116,
1248121,
1263984,
1264191,
1282770,
},
["Portal a Foso del Rencor (Mazmorra: Arena Lacravacua)"] = {
1248113,
},
["Espía Crepuscular"] = {
1248114,
1266712,
},
["Iniciar Presagista"] = {
1248118,
},
["[DNT] Cosmetic Attack"] = {
1248124,
},
["Pago con sangre"] = {
1248126,
},
["Inicio de disolver Sagrado + Puf"] = {
1248127,
},
["Quédate un rato: drama familiar"] = {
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
["Fuera de la zona"] = {
1248155,
1254406,
1254407,
},
["Lanzar rótulo"] = {
1248157,
},
["¿Qué hay para el almuerzo?"] = {
1248164,
},
["[PH] Trigger Minigame"] = {
1248170,
},
["Daga al cuello"] = {
1248172,
1249933,
},
["Añadir máscara tiki furiosa"] = {
1306499,
},
["[DNT] Slow Aura"] = {
1248183,
1295373,
},
["[DNT]anim swap overwrite"] = {
1248185,
},
["Teletransporte a: Frontal de la Muerte"] = {
1253942,
},
["Llamar a Secacorteza"] = {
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
["[DNT] Scorpion Tail"] = {
1248208,
1261019,
1272451,
},
["Tajo de fase"] = {
1248209,
1248211,
},
["Teleport to Entrance (DNT)"] = {
1248212,
},
["Jurasangre"] = {
1248214,
},
["[DNT]Littler machine on"] = {
1248216,
},
["Pillarlos"] = {
1248222,
1248731,
},
["Invocar a Astre"] = {
1248227,
1248732,
},
["Ira de vinculadora de almas"] = {
1248236,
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
["Agro cerca"] = {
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
["Navegar a Lunargenta"] = {
1248297,
},
["[DNT] House Purchased"] = {
1248306,
1265354,
},
["Toque inhibidor"] = {
1248333,
},
["Ethereal Chest (DNT)"] = {
1248326,
},
["Haces de prisión"] = {
1248332,
},
["Loom'ithar[DNT]"] = {
1248336,
},
["Dispensador de bombalones automático dañado"] = {
1248340,
},
["Volar como un águila"] = {
1248341,
1248376,
},
["Pitched (DNT)"] = {
1248342,
},
["Landed (DNT)"] = {
1248346,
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
["Oleada cósmica"] = {
1248418,
},
["[DNT] Haranir Allied Race Border"] = {
1248426,
},
["[DNT] Haranir Allied Race Border - Area Trigger"] = {
1248427,
},
["Error de impresión tridimensional"] = {
1248428,
1248429,
},
["Equipamiento propulsor de biocombustible dañado"] = {
1248431,
},
["[DNT] 11.2 Raid - Manaforge - Electric Pipe - Sound Squisher"] = {
1248441,
},
["[DNT] Cancel Weapon Visuals"] = {
1248454,
},
["Poder recíproco"] = {
1248457,
},
["[DNT] Moldering Fighter Emerge"] = {
1248487,
},
["[DNT] Terrified Spectator Flees"] = {
1248488,
1248489,
},
["[DNT]Tank Teleport"] = {
1248499,
1248502,
1248506,
},
["Veneno del maestro olvidado"] = {
1248501,
1248517,
1249934,
},
["[DNT] Shotgun Visual"] = {
1248503,
},
["Brillo de arma"] = {
1248504,
1248653,
},
["RPE Intro Scene Done (DNT)"] = {
1248512,
},
["Gancho paravuelos"] = {
1248513,
},
["Lanzar antorcha del Solsticio de Verano"] = {
1248524,
},
["[DNT] Cancel Weapon Auras"] = {
1248563,
},
["Sin testigos"] = {
1248595,
1248793,
1249946,
},
["[DNT] Spores"] = {
1248596,
},
["[DNT] Spore Fog"] = {
1248600,
},
["Activación de Sin testigos"] = {
1248601,
},
["Moliendo hierbas de la ciénaga"] = {
1248608,
1248609,
1281519,
1281520,
},
["Proyector del Vacío ren'dorei"] = {
1248610,
},
["Poste de luz ren'dorei"] = {
1248611,
},
["Cristal cargado de éter ambiental"] = {
1248612,
},
["Ojoestelar ren'dorei"] = {
1248613,
},
["Lámpara de Telogrus pequeña"] = {
1248614,
},
["Armazón de fabricación ren'dorei"] = {
1248615,
},
["Orbe de distorsión ren'dorei"] = {
1248616,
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
["Honrar la llama"] = {
1248648,
},
["[DNT] Sheathing/Unsheathing Test"] = {
1248658,
},
["Equipo fantasmal"] = {
1248660,
},
["Cola de lanzamiento: Implacable"] = {
1248662,
},
["Colocando runa"] = {
1248670,
},
["Verter mezcla de ritual de muerte"] = {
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
["Resguardo acelerador"] = {
1248689,
},
["Protección espiritual"] = {
1305071,
},
["Talón de fuego celeste"] = {
1248704,
1248705,
1248712,
},
["Mandíbulas parasitantes"] = {
1248706,
1248708,
},
["Sujetando vino"] = {
1248707,
},
["Estallido de sangre"] = {
1248711,
1248714,
},
["Activando alarma"] = {
1248717,
},
["Vitalidad cósmica"] = {
1248720,
1248725,
1248729,
1248730,
1248733,
1248744,
},
["Soles agostadores"] = {
1248724,
},
["[DNT] Decimus Conversation Choice"] = {
1248727,
},
["Catalizador maligno"] = {
1282509,
1282518,
1282600,
1282624,
1291736,
1294107,
1297226,
1297227,
},
["Puños aplastantes"] = {
1248747,
},
["Deriva ciclónica"] = {
1248749,
},
["Determinación férrea"] = {
1248774,
1248775,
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
["Corromper la sangre"] = {
1248785,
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
["Fragmento de arcanocristal oportuno"] = {
1248795,
},
["Rompepactos"] = {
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
["{DNT} Teleport to Magni"] = {
1248821,
},
["Puños de fuego de jade"] = {
1248823,
},
["[DNT] Research Count"] = {
1248824,
},
["Ritmo aéreo"] = {
1248833,
1248835,
},
["Cámara del huracán"] = {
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
["Maldición de uróboros"] = {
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
["Putrefacción espectral"] = {
1248857,
},
["Manto de estrellas"] = {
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
["Recipiente atiborrado de muerte"] = {
1248863,
1252864,
},
["Edicto del sagrario"] = {
1248867,
1248868,
1248869,
1248870,
1248911,
1265593,
1265915,
1265916,
1265919,
},
["Kris entrópico abisal"] = {
1248871,
1248872,
1248873,
1248874,
1248915,
1266072,
1266077,
1266078,
},
["Lanzabilis corrosiva"] = {
1248875,
1248876,
1248877,
1248878,
1248919,
1305642,
1305643,
1305644,
1315061,
1315162,
},
["Marea de la nada inmóvil"] = {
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
["Mandato de muerte sacra"] = {
1248884,
1248885,
1248886,
1248887,
1248927,
1261324,
1262359,
1262364,
1262365,
},
["Corona de ébano de subyugación"] = {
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
["Favor de Dundun"] = {
1248892,
1248893,
1248894,
1248895,
1248935,
1289519,
1296039,
1296041,
1296043,
1305673,
1305674,
1305675,
1315063,
1315183,
},
["Atrapasueños agrietalmas"] = {
1248896,
1248897,
1248898,
1248899,
1248939,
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
["[DNT] Eternus Advances the Timeline"] = {
1248960,
},
["[DNT] Delve Entrance Clickable"] = {
1248964,
},
["Loot + Event [DNT]"] = {
1248966,
},
["Moneda de la suerte"] = {
1248970,
},
["Pulcras calles de Dalaran"] = {
1248972,
},
["[DNT] Test Interact Aura"] = {
1248978,
},
["Trabajo sin interrupción"] = {
1248984,
},
["Flor salvaje"] = {
1248987,
1249134,
1249140,
1249142,
1249143,
1249145,
1249146,
1249147,
},
["[dnt] A Voice Inside: Voidcaster Ping"] = {
1248997,
},
["Choque interrumpible"] = {
1249013,
1249021,
},
["Paso eclipsante"] = {
1249014,
1249020,
1249027,
1249043,
1261560,
},
["Golpes elementales"] = {
1249016,
1249099,
1249161,
1249170,
},
["Bolita de ira"] = {
1249018,
},
["Juerguista musical"] = {
1249023,
},
["Interrupt Check (DNT)"] = {
1249028,
},
["[DNT] Marker: Spawned Version of Creature"] = {
1249030,
},
["Con la izquierda"] = {
1249036,
},
["[DNT] Skyriding Area Trigger"] = {
1249038,
},
["Con la derecha"] = {
1249039,
},
["Reset Interrupt (DNT)"] = {
1249042,
},
["Ahora con la izquierda"] = {
1249045,
1331083,
},
["Ahora con la derecha"] = {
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
["Lanzamientos de monedas vinculadas al destino"] = {
1249093,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Quest Summons Pulse"] = {
1249096,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Corpse Return Void Missiles"] = {
1249097,
},
["Liberar a Umbric"] = {
1249098,
},
["[DNT] Summon Zul'jarra"] = {
1249101,
1249151,
1268708,
},
["¡Eliminado!"] = {
1249104,
},
["Make Interactible - Targeted"] = {
1249109,
},
["Recibir mantón"] = {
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
["Marcar a Zul'jarra"] = {
1249131,
},
["Quitarle el yelmo a Nanea"] = {
1249132,
},
["Aura de bomba de humo de arena"] = {
1249139,
},
["Canalización: enfoque del Vacío sobre sí"] = {
1249153,
},
["Haz hacia una canalización Ley"] = {
1249158,
},
["Desubicado"] = {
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
["Activar a Nalorakk"] = {
1249177,
},
["Zarzal de flor de Luz"] = {
1249179,
},
["[DNT] Dummy Ping - Eagles"] = {
1249180,
},
["[DNT] Manaforge Vandals Rewards Renown Unlock"] = {
1249181,
},
["Jurapactos"] = {
1249185,
},
["[DNT] Snow Storm"] = {
1249187,
},
["{DNT} Teleport to Meadery"] = {
1249188,
},
["Monedero rebosante"] = {
1249190,
},
["Fatalidad servida"] = {
1249194,
},
["Festejos de los elegidos"] = {
1249201,
},
["Acelerar lo inevitable"] = {
1249204,
1249208,
},
["{DNT} Teleport to Taelloch"] = {
1249205,
},
["Rugido discordante"] = {
1249207,
1255164,
},
["[DNT] Timewarped Obelisk Despawn Visual"] = {
1249210,
},
["Destino entrelazado"] = {
1249215,
},
["Submerge (DNT)"] = {
1249222,
},
["Dirt Credit [DNT]"] = {
1249224,
},
["[DNT] Cloak Currency"] = {
1249244,
1249245,
},
["Sin límites"] = {
1249247,
1249248,
},
["[DNT] Lightbloom Critter"] = {
1249253,
},
["Cosmetic - SitGround and Eat Breakable (Eagle Egg, Right Hand)"] = {
1249254,
},
["Dundun"] = {
1299672,
},
["Brecha del Vacío"] = {
1249257,
1253798,
1253838,
},
["Apoyo de los hash'ey"] = {
1249259,
1249260,
},
["12.0 Delves - DevouringHost01 - V03 - Portal Stone: Spawn Spell (Hufton)"] = {
1249263,
1259189,
},
["Scour Thy Soul"] = {
1249268,
1332952,
},
["Culpa"] = {
1249270,
},
["Destructive Technique"] = {
1249278,
1332605,
},
["Hasta la médula"] = {
1249279,
1327339,
},
["Rastro de cenizas"] = {
1249280,
1326683,
1326688,
1326721,
},
["Gambito de despedida"] = {
1249281,
1326511,
1326512,
1326529,
},
["Cirujano infernal"] = {
1249282,
1326743,
},
["Bala de plata"] = {
1249284,
1326939,
1326942,
},
["Stygian Fireworks"] = {
1249285,
1332903,
},
["Recortada"] = {
1249286,
1326953,
},
["Lazo mortal"] = {
1249287,
1329461,
1329466,
1329490,
1329491,
},
["Bailar con el diablo"] = {
1249288,
1332628,
1332630,
1332631,
1332640,
},
["[DNT] Check Armor"] = {
1249328,
1249329,
1249330,
},
["Salud máxima"] = {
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
["Enfoque máximo"] = {
1249349,
1249350,
1249351,
1249352,
1249353,
},
["Probabilidad de golpe crítico"] = {
1249359,
1249407,
1249408,
1249409,
1249410,
1249568,
},
["Fatiga de entrenamiento"] = {
1249363,
},
["Stay Awhile Push [DNT]"] = {
1249364,
},
["Escena final de Argus"] = {
1249365,
1287397,
},
["[DNT] Mor'duun Cosmetic Aura"] = {
1249368,
},
["Sal y azufre"] = {
1249370,
1327008,
},
["Minas arácnidas"] = {
1249371,
1327024,
},
["Saludar a vanguardia"] = {
1249375,
},
["Maleficio de zarzas"] = {
1249378,
1328403,
1328413,
1328443,
},
["Espinas de agonía"] = {
1249379,
1329613,
},
["Nocturno"] = {
1249383,
1329626,
},
["Sapos hinchados"] = {
1249386,
1329184,
1329194,
1329195,
1329198,
1329329,
},
["Polillas lunares"] = {
1249388,
1316399,
},
["Presagio de la noche"] = {
1249389,
},
["Bendiciones de cruzado"] = {
1249392,
},
["Relicario sanguino"] = {
1249393,
},
["Caja de rompecabezas de heraldo"] = {
1249394,
},
["[DNT] Skip Credit"] = {
1249397,
1278088,
},
["Probabilidad de esquivar"] = {
1249417,
1249418,
1249419,
1249420,
1249421,
1249570,
},
["Pez oracular"] = {
1249426,
},
["Arpa de sátiro"] = {
1249427,
},
["Hoja del Árbol del Mundo"] = {
1249428,
},
["Familiar de la bruja"] = {
1249429,
},
["Brote de gigante"] = {
1249431,
1332124,
},
["Marcha sin carga"] = {
1249434,
1249435,
},
["Nova de fragmento estelar"] = {
1251619,
1251627,
},
["Fragmento estelar"] = {
1249455,
1254379,
1254382,
},
["Ensoñación de flor fantasma"] = {
1249460,
},
["Create Translocator [DNT]"] = {
1249461,
},
["Trato: Cártel Zo"] = {
1291477,
},
["Trato: Cártel Ba"] = {
1291474,
},
["Trato: Cártel Om"] = {
1291475,
},
["Punto de entrega Zo"] = {
1249470,
},
["Punto de entrega Ba"] = {
1249471,
},
["Punto de entrega Om"] = {
1249472,
},
["Descenso en picado de carroñero"] = {
1249477,
1249478,
1249479,
1249481,
1249669,
1249781,
1256387,
1286491,
},
["[DNT] Polygon Area Trigger"] = {
1249483,
},
["Recuerdo de Fuego"] = {
1249484,
},
["Seguir el camino de Awe'ohna"] = {
1249499,
},
["{DNT} Teleport to Halls of Awakening"] = {
1249527,
},
["Herramientas de trabajo"] = {
1249528,
1251603,
},
["Asalto ígneo"] = {
1249530,
},
["{DNT} Teleport to Dawntower"] = {
1249533,
},
["{DNT} Teleport to Memorial"] = {
1249535,
},
["[DNT] Waves On"] = {
1249537,
},
["Guardia mejorada"] = {
1249547,
1249548,
1249549,
1249551,
1319337,
},
["Mejora de barrera"] = {
1249552,
1249553,
1249554,
1249555,
},
["Carga de Evadir"] = {
1249556,
1249557,
1249559,
},
["Cargas de Evadir"] = {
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
["Prey Killed Cleanup [DNT]"] = {
1249605,
},
["Toque del Lago Elrendar"] = {
1249610,
},
["Relic 07 - Awe'ohna's Flight Path Completed [DNT]"] = {
1249616,
},
["{DNT} Teleport to Orweyna"] = {
1249624,
},
["Cénit"] = {
1249625,
},
["{DNT} Teleport to Weaver"] = {
1249628,
},
["{DNT} Teleport to Overlook"] = {
1249636,
},
["Batería de maná"] = {
1249639,
1257124,
},
["Invocar a Cerul"] = {
1249647,
},
["Favor de los reshii"] = {
1249651,
},
["Colazarpazo"] = {
1249657,
},
["En comunión con el Fuego"] = {
1249668,
},
["[DNT] Ping Other Fence Posts"] = {
1249676,
},
["[DNT] Bright trigger"] = {
1249678,
},
["Telaraña cónica"] = {
1249685,
1288955,
},
["[DNT] Free Animal"] = {
1249687,
},
["Tejerred adorable"] = {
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
["Recibir fibras"] = {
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
["Plumas imbuidas"] = {
1249741,
1267007,
1283587,
},
["Esperando energía"] = {
1249752,
},
["Golpes de combo: Patada del sol naciente"] = {
1249753,
},
["Golpes de combo: Patada giratoria de la grulla"] = {
1249754,
},
["Golpes de combo: Palma del tigre"] = {
1249756,
},
["Golpes de combo: Patada oscura"] = {
1249757,
},
["Golpes de combo: Puños de furia"] = {
1249758,
},
["Golpes de combo: Vientos cortantes"] = {
1249759,
},
["Personal Phase - Spawn Boss [DNT]"] = {
1249760,
1281522,
},
["Golpes de combo: Tormenta, Tierra y Fuego"] = {
1249762,
},
["Golpes de combo: Pisotón cénit"] = {
1249763,
},
["Golpes de combo: Relámpago crepitante de jade"] = {
1249764,
},
["Golpes de combo: Puñetazo giratorio del dragón"] = {
1249765,
},
["Golpes de combo: Golpe del Señor del Viento"] = {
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
["[DNT] Test Sound Lightbloom State Medium"] = {
1249783,
},
["[DNT] Test Sound Lightbloom State Small"] = {
1249788,
},
["Golpes de combo: Conducto celestial"] = {
1249790,
},
["Golpes de combo: Toque de la muerte"] = {
1249791,
},
["12.0 Delves - TwilightsBlade02 - V01 - Spear Trap: Closed (Hufton)"] = {
1249794,
},
["Telaraña abombada"] = {
1249795,
1288947,
},
["Alambre cortante"] = {
1249802,
},
["{DNT} Teleport to Undermine"] = {
1249807,
},
["[DNT] Summon Own Spirit"] = {
1249808,
},
["Termina el trabajo"] = {
1249809,
1249810,
},
["Brigada de las Cañas de Caramelo"] = {
1249811,
1330937,
},
["Llamar a la brigada"] = {
1249813,
1330988,
},
["Entrada de Taz'Rah"] = {
1249814,
1249835,
1249992,
},
["Salpicadura corrosiva"] = {
1249820,
},
["Donante de regalos del vecindario"] = {
1249826,
},
["Elemental Arcane Shader - Visual - KM"] = {
1249827,
1249830,
},
["Espiral obsidiana"] = {
1249832,
1249833,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever (Hufton)"] = {
1249848,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Blocking Volume (Hufton)"] = {
1249853,
},
["[DNT] Arcane Charge Pickup"] = {
1249856,
},
["Bendición de los rutaani"] = {
1249895,
},
["Bendición de los fungáricos"] = {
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
["Escoba de reparto"] = {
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
["Siega vampírica"] = {
1249953,
1249956,
1250821,
1285815,
1285818,
1285821,
1290656,
1302591,
1302596,
},
["Orbe cosechado"] = {
1249969,
1302595,
},
["{DNT} Teleport to Taz'avesh"] = {
1249970,
},
["Recogiendo carga Arcana"] = {
1249971,
},
["Fuegos artificiales del Solsticio de Verano"] = {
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
["Sirviendo raciones"] = {
1249974,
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
["Aura de puntos de Remix"] = {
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
["Reviviendo"] = {
1250009,
1250193,
},
["Protección de caparazón"] = {
1250021,
},
["Tempestad giratoria"] = {
1250024,
},
["{DNT} Teleport to Shadow Point"] = {
1250025,
},
["Drink Wine [DNT]"] = {
1250028,
},
["Tiempo hasta resurrección"] = {
1250031,
},
["[DNT] Dummy Ping - Ogre"] = {
1250035,
},
["Golpe inspirador"] = {
1250036,
},
["Mochila de médico"] = {
1250037,
},
["Combo armónico"] = {
1250041,
},
["Técnica del eco"] = {
1250042,
},
["Presa del Vacío"] = {
1250054,
},
["Broom Ride [DNT]"] = {
1250057,
},
["Atrapar fantasma"] = {
1250058,
},
["Rayo fantasmal"] = {
1250059,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [1]"] = {
1250066,
},
["Fantasmas conseguidos"] = {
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
["Resguardo de almas"] = {
1250096,
},
["[DNT] Skybox Test"] = {
1250097,
},
["Lengua fuera"] = {
1250100,
},
["[DNT] Rare FX"] = {
1250107,
},
["[DNT] Decor Tutorial Choice"] = {
1250108,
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
["Envenenamiento secundario"] = {
1250141,
1250216,
},
["Vapores de vial carmesí"] = {
1250162,
1250166,
1250822,
1289679,
1289684,
1289726,
},
["11.2 K'aresh - Devourer Attack - 3 - Boss - Harvester - COSMETIC [DNT]"] = {
1250165,
},
["Rayo gélido"] = {
1250168,
1250170,
1250382,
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
["Agilidad sin carga"] = {
1250187,
},
["Wine Tray [DNT]"] = {
1250192,
},
["Aparición de sapos"] = {
1250199,
1250200,
},
["[dnt] 12.0 - Silvermoon - Jet Says A - Sig Roth B"] = {
1250202,
},
["[dnt] 12.0 - Silvermoon - Roth Says B - Sig Jet C"] = {
1250205,
},
["Matar burbujas"] = {
1250210,
},
["Colocando trampas"] = {
1250211,
},
["Sit + Hold Wine [DNT]"] = {
1250217,
},
["Purgar a los malvados"] = {
1307453,
1307454,
1320475,
},
["Nodo de taxi: Buceo de fase"] = {
1250235,
1255779,
},
["Runa vil de protección"] = {
1250244,
1250251,
1250258,
},
["Salir del buceo de fase"] = {
1250247,
1250255,
1257664,
1257665,
},
["Anomalía del Vacío"] = {
1250259,
1250523,
1251914,
1251916,
1253962,
},
["Carga resistente"] = {
1250270,
},
["[dnt] 12.0 - Silvermoon - Jet Says C - Sig Roth D"] = {
1250283,
},
["[dnt] 12.0 - Silvermoon - Roth Says D - Sig Jet E"] = {
1250284,
},
["Coffee Tray [DNT]"] = {
1250292,
},
["Hold Coffee [DNT]"] = {
1250294,
},
["Interfaz de hechizo de Invocar a Plumatormenta"] = {
1250311,
1290940,
},
["Floración fantasmal"] = {
1250314,
},
["Acondicionamiento de Escarcha"] = {
1250315,
},
["Floración fantasmal exuberante"] = {
1250317,
},
["Instinto de envenenador"] = {
1250318,
1250319,
},
["Regicidio recompensado"] = {
1250325,
1250331,
},
["Depósito desolado"] = {
1250351,
},
["Depósito desolado rico"] = {
1250356,
},
["Avulsión"] = {
1250358,
},
["Golpes sagaces"] = {
1250359,
},
["Tempo elemental"] = {
1250364,
},
["Aura de vuelta a casa de Plumatormenta"] = {
1250376,
1290943,
},
["Eliminar aura de Volver a casa de Plumatormenta"] = {
1250377,
},
["Ilusión espectral"] = {
1250378,
1250385,
},
["Ranged Sheath [DNT]"] = {
1250397,
1252713,
},
["Generic - Freeze Animation (Combat Wound)"] = {
1250398,
},
["Asesino desvelado"] = {
1250399,
},
["Hold Sword [DNT]"] = {
1250400,
1254383,
},
["Light [DNT]"] = {
1250401,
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
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Spawn Spell (Hufton)"] = {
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
["Montura en fase"] = {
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
["Visuals"] = {
1250483,
},
["Montura de buceo en fase"] = {
1250484,
},
["Bestia de gran valor"] = {
1250486,
},
["Buscar bestias de gran valor"] = {
1250491,
},
["Susurros atormentadores"] = {
1250492,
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
["Trotafase doméstico"] = {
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
["Garfio torcido de Trancón"] = {
1250561,
1254328,
1255298,
},
["Estandarte de guerra de Kroluk"] = {
1255816,
},
["Último rugido de Xathuux"] = {
1254180,
},
["Ira de Nalorakk"] = {
1258222,
},
["Brecha en el núcleo"] = {
1250568,
1257692,
},
["Ponerse el casco"] = {
1250569,
},
["Semilla de la naturaleza devoradora"] = {
1259352,
},
["Listo para responder"] = {
1250586,
},
["Reserva de escarcha permanente"] = {
1260321,
},
["[DNT] Console FX"] = {
1250605,
1250606,
},
["Desviando energía..."] = {
1250607,
1250609,
1250610,
1260303,
},
["Throw Gold Fabric [DNT]"] = {
1250608,
},
["Encendido de la consola"] = {
1250611,
},
["Throw Purple Fabric [DNT]"] = {
1250612,
},
["Fuerza anómala"] = {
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
["Montura de buceo de fase"] = {
1250635,
},
["[DNT] Show Energy"] = {
1250642,
1250644,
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
["Hambre de enjambre"] = {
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
["Tamiz arcanomátrico"] = {
1250671,
},
["[DNT] Channel Up Arcane Energy - Left Hand - No Anim"] = {
1250673,
},
["[DNT] Channel Up Arcane Energy - Right Hand - No Anim"] = {
1250674,
},
["Recompensa de coleccionista"] = {
1250683,
},
["Un Emisario Codicioso"] = {
1250685,
},
["Ambición de Eternus"] = {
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
["Encantando"] = {
1250702,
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
["Ritual Arcano"] = {
1250706,
1279710,
},
["Convergencia necrótica"] = {
1250708,
1250713,
1251139,
1251144,
1251611,
1256324,
1277556,
},
["Reserva de vino de arco de lady Marilin"] = {
1250711,
1257810,
},
["Cerca reparada"] = {
1250714,
},
["Kill Credit: Hieron Approached (DNT)"] = {
1250716,
},
["Atrapado... por ahora."] = {
1250720,
},
["Injertado con sombras"] = {
1258365,
1259176,
1264202,
},
["[DNT] Summon Hunter"] = {
1250730,
},
["Apagar farol"] = {
1250734,
},
["Angustia mental"] = {
1250735,
1250737,
},
["Encender farol"] = {
1250736,
},
["FX - Helpers - Dawnwell - 01 - Pool - Aura - EZ"] = {
1250743,
},
["Reinicio de Invocar a Plumatormenta (PROPIO)"] = {
1250749,
1290953,
},
["Inhibir dolor"] = {
1250763,
1250823,
},
["Rare 08 - Solo - Blooming Lattice - Fish, Deep Sea - Speed Increase +Custom Spell 01 Animation [DNT]"] = {
1250771,
},
["Gamescom 2025 [DNT]"] = {
1250774,
},
["Crepúsculo destrozador"] = {
1253024,
1268992,
1271739,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy"] = {
1250804,
},
["Falsa autonomía"] = {
1250806,
},
["Veneno bebealmas"] = {
1250826,
1251862,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy - Caster"] = {
1250809,
},
["Poder revelado"] = {
1250817,
},
["Fuerza de determinación"] = {
1250820,
},
["Decimus revelado"] = {
1250827,
},
["Exposición al Vacío"] = {
1250832,
1273001,
},
["Sapotata va"] = {
1250829,
1250831,
},
["[DNT] Cosmetic - Obliterum Forge - Despawn Enemy"] = {
1250830,
},
["Iluminación oscura"] = {
1250835,
},
["Throw Sequins[DNT]"] = {
1250841,
},
["Throw Shears [DNT]"] = {
1250852,
},
["Cicatriz de Kathra'natir"] = {
1250892,
1251118,
1279081,
1279084,
1322550,
},
["Lanzamiento de panfleto"] = {
1250895,
},
["Recuerdo de Ysera"] = {
1250906,
1250913,
},
["Esencia de Lenguavermis distorsionado por el tiempo"] = {
1250908,
},
["[PH] Void Ritual"] = {
1250909,
},
["Lenguavermis distorsionado por el tiempo"] = {
1250915,
},
["Resguardo del bosque"] = {
1250923,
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
["Frenesí bronce"] = {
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
["Grilletes de la guerra"] = {
1250983,
},
["Golpes de combo: Patada del viento impetuoso"] = {
1250987,
},
["Rompespíritus"] = {
1250992,
1251023,
1251024,
1253767,
},
["Phase Aura [DNT]"] = {
1250995,
},
["Mesa de guerra de Lunargenta"] = {
1251016,
},
["Estrujado"] = {
1251019,
},
["Destruyendo altar"] = {
1251022,
},
["Perforación mental"] = {
1251029,
},
["Invocación dolorosa"] = {
1251030,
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
["Sentencia de vindicador"] = {
1251408,
},
["Tu primer error"] = {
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
["Desvaneciéndose"] = {
1265530,
1286858,
},
["Disciplinas gemelas"] = {
1251077,
},
["Hojas manchadas de sangre"] = {
1251079,
1251081,
1251122,
},
["Golpes desangrantes"] = {
1251091,
1251683,
},
["[DNT] Witness"] = {
1251094,
},
["Lynx Visual [DNT]"] = {
1251095,
},
["Embozo de lince"] = {
1251096,
},
["Ataque desde las sombras"] = {
1251101,
1251102,
1251121,
},
["Toxina criptasangre"] = {
1251111,
1251113,
1251120,
1251997,
},
["[DNT] Ping Brightwing"] = {
1251124,
},
["Veneno y pureza"] = {
1251132,
},
["Minería de artesano"] = {
1251134,
1251135,
1251136,
1251137,
},
["[DNT] Antenorian Portal Cosmetic"] = {
1251142,
},
["Gloria otorgada"] = {
1251143,
},
["Recolección de artesano"] = {
1251147,
1251148,
1251150,
1251151,
},
["Desencantamiento de artesano"] = {
1251152,
1257759,
},
["[DNT] Artisan Node"] = {
1251153,
1251154,
1251155,
},
["Desuello de artesano"] = {
1251156,
1251157,
1251158,
1251159,
1257758,
},
["[DNT] Event Bonus - Random Reward"] = {
1251171,
},
["Matriz de línea Ley"] = {
1251183,
1251558,
1251579,
1251804,
1251832,
1255817,
1265841,
},
["Lluvia de abundancia"] = {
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
["Emergiendo desde el Vacío"] = {
1251199,
},
["Arrebatar fantasmas"] = {
1251201,
1251204,
},
["Abriendo un portal del Vacío"] = {
1251202,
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
["Desbloquear cofre abundante"] = {
1251258,
},
["Conversación de la oleada 1"] = {
1251261,
},
["Conversación de la oleada 2"] = {
1251262,
},
["Conversación de la oleada 3"] = {
1251263,
},
["[DNT] Kill Credit Prep Defense"] = {
1251280,
1276150,
},
["[DNT] Explode + Dissolve"] = {
1251301,
},
["Todo listo para la succión"] = {
1251303,
},
["Iniciar conversación de preparación de evento"] = {
1251304,
},
["[DNT] Abundance Tutorial - Q02 - Abandon Spell"] = {
1251308,
1251722,
},
["[DNT] RESET - Auras"] = {
1251310,
},
["Inmunidad narrativa"] = {
1251328,
1332067,
1332068,
},
["[dnt] tracking buff for Heals on Hand"] = {
1251330,
},
["Venda élfica"] = {
1251336,
},
["Haz de La Fuente de la Oscuridad"] = {
1251337,
},
["ABUNDANCIA GLORIOSA"] = {
1251339,
},
["[DNT] Kill Cred: Stage 1"] = {
1251349,
},
["Almohada de la reina de las hadas"] = {
1251352,
},
["Agonía sin fin"] = {
1251359,
},
["Manos para sanar"] = {
1251363,
},
["Especialmente veloz"] = {
1251371,
},
["Desbordamiento suprarrenal"] = {
1251373,
},
["Estimulante persistente"] = {
1251377,
1332066,
},
["Anomalía espacial"] = {
1251379,
},
["Combinar runas"] = {
1251382,
},
["Chowdown Seats Empty [DNT]"] = {
1251383,
},
["Haz de La Fuente del Sol"] = {
1251387,
},
["Matriz de salvaguarda"] = {
1251388,
1251389,
1294321,
},
["Precipitación tormentosa"] = {
1251391,
1264788,
},
["[DNT] Mechagon Haze"] = {
1251401,
},
["Canalizar Vacío"] = {
1251403,
},
["Calibrar defensas"] = {
1251410,
},
["Activar posiciones de defensa"] = {
1251411,
},
["<DNT> Bear Mount"] = {
1251421,
},
["Armas expuestas"] = {
1251423,
1295929,
},
["Coger armas"] = {
1251424,
1295930,
},
["<DNT> Instakill"] = {
1251430,
},
["Flores ardientes"] = {
1251432,
},
["Fotoprotección"] = {
1251435,
},
["Agente insensibilizador"] = {
1251441,
1332065,
},
["Paralizante"] = {
1251462,
1332064,
},
["Catalizador sangriento"] = {
1251465,
1332061,
},
["El dolor es debilidad"] = {
1251466,
1332062,
},
["Talento hechicero"] = {
1251467,
1332059,
1332060,
},
["Vehicle Invis [DNT]"] = {
1251480,
},
["Machaque rabioso"] = {
1251481,
1251502,
},
["Carrying Body - Blood Elf [DNT]"] = {
1251482,
},
["[DNT] Abundance - Collection Bar"] = {
1251494,
},
["Portal de emergencia"] = {
1251499,
1251909,
1254408,
1254409,
},
["Magic Hands [DNT]"] = {
1251501,
},
["Núcleo de Tormentarion de Selune"] = {
1251503,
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
["Mordedura maligna"] = {
1251537,
},
["Invocar pilón de choque etéreo"] = {
1251540,
},
["Eco de los más valientes"] = {
1251542,
},
["[DNT] Tutorial Q02 - Area Trigger"] = {
1251546,
1251548,
},
["[DNT] Dundun Spawn Jump"] = {
1251547,
},
["Portal a Tazavesh"] = {
1251551,
},
["Valeera Sanguinar"] = {
1251557,
},
["[DNT] Dundun's Abundance"] = {
1251560,
1251580,
},
["Invocar ojo negro"] = {
1251564,
},
["Abundancia de Dundun"] = {
1251566,
},
["Agarre rabioso"] = {
1251571,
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
["Marcha de los infinitos"] = {
1253793,
},
["[DNT] Abundance Tutorial - Q02 - Quest Complete"] = {
1251587,
},
["[SIN USO]Torbellino"] = {
1251589,
},
["Encuentros Infinitos con Moratari"] = {
1251596,
1251602,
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
["Oleada de la luz"] = {
1251616,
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
["Ping Wyrm [DNT]"] = {
1251646,
},
["Cristal de la medianoche"] = {
1251652,
},
["Vincular ecos"] = {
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
["[dnt] Hold Crystal"] = {
1251681,
},
["[DNT] - Fire"] = {
1251687,
},
["[DNT] Boss 4 Ready Cosmetics"] = {
1251695,
},
["Dolencia del invocador"] = {
1251709,
},
["Rabia embotellada"] = {
1251715,
1332058,
},
["Relámpago esférico"] = {
1251716,
},
["Atacar al unísono"] = {
1251717,
1251779,
},
["Dos contra muchos"] = {
1251718,
},
["[DNT] Fix Fence"] = {
1251719,
},
["[dnt] Hand Crystal"] = {
1251720,
},
["Brinco de renacuatata"] = {
1251761,
},
["Carga de reflujo"] = {
1251767,
1251785,
},
["Persecución final"] = {
1251773,
1251775,
1251797,
1256336,
1261361,
},
["Montón de bronce"] = {
1251776,
},
["Presentar cristal"] = {
1251786,
},
["Disolución espectral"] = {
1251787,
},
["[dnt] Astalor Absorbs Blood Crystal"] = {
1251796,
},
["Tierra consuntora"] = {
1251799,
},
["[DNT] Create Purple Hawkstrider"] = {
1251816,
},
["Guion de la Compañía de la Luz"] = {
1262496,
},
["Corazón de hambre ancestral"] = {
1262753,
},
["Podredumbre del alma"] = {
1251828,
},
["[DNT] Create Amber Treeflitter"] = {
1251851,
},
["[DNT] Create Blue Mana Wyrm"] = {
1251852,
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
["Regalo de un guardián antiguo"] = {
1251876,
1251877,
},
["Abrazo de la muerte"] = {
1251889,
1251996,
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
["Sustos del ocaso"] = {
1251917,
},
["Forjado por la Luz"] = {
1251920,
},
["Raíz abisal"] = {
1251939,
},
["Golpe de furia"] = {
1251952,
},
["Hacha ciclón"] = {
1251953,
1251982,
},
["[DNT] Grapple Point"] = {
1251985,
},
["[DNT] Valeera Bark - Charge"] = {
1251988,
},
["Examinando girasol..."] = {
1251999,
},
["[DNT] Dummy Sound Aura"] = {
1252001,
},
["Silla susurrante"] = {
1252019,
1252021,
1264957,
},
["[DNT] Void Breach"] = {
1252025,
1277019,
},
["[DNT] Cosmetic - Aln Dust Sparkles"] = {
1252028,
},
["¿Atormentado?"] = {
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
["Generic: Hammering w/ Hammer, Inherit Alpha (Hufton)"] = {
1252063,
},
["Graznido explosivo"] = {
1252067,
1277773,
1277774,
},
["Atracción oscura"] = {
1252076,
},
["Brillando por la abundancia"] = {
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
["Desenredando circuitos"] = {
1252086,
},
["Trueno severo"] = {
1252096,
},
["Cortar parras"] = {
1252109,
},
["Marca de consunción"] = {
1252115,
},
["[DNT] Exit Taxi"] = {
1252120,
1252123,
},
["Tablero de práctica de electricista de Minahonda"] = {
1252121,
},
["Escondrijo"] = {
1252124,
},
["Volver a vincular"] = {
1252125,
},
["Renacer del fénix"] = {
1252136,
1252143,
1252144,
},
["Find Crystals Ping (DNT)"] = {
1252142,
},
["Caza de cristales"] = {
1252145,
},
["[DNT] Throw Head"] = {
1252146,
1258977,
},
["[DNT] Waygate Make Active"] = {
1252161,
},
["[DNT] Patram's Elite Guard"] = {
1252181,
},
["Invocar mantenimiento de Tormentarion"] = {
1252184,
},
["Fregar"] = {
1252187,
},
["[DNT]Generic Full Energy (120 sec)"] = {
1252201,
},
["Favor de bendiciones de Azeroth"] = {
1252202,
},
["Invocar confabulador de singularidad"] = {
1252203,
},
["Velo parasitario"] = {
1252204,
1252211,
1252213,
1252218,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Tripped (Hufton)"] = {
1252209,
},
["Sobrecogido por la angustia"] = {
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
["Enfoque de sombra"] = {
1252226,
},
["Entrance [DNT]"] = {
1252379,
1293663,
},
["Golpe subyugador"] = {
1252390,
},
["Espíritu de K'aresh"] = {
1252394,
},
["Explosión de baluarte de la nada"] = {
1252414,
1252417,
1252425,
},
["Tormenta de flagelación"] = {
1252450,
1252621,
1252622,
1282677,
1282678,
1282679,
},
["Hilador (vehículo)"] = {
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
["Libre de las telarañas"] = {
1252478,
},
["Parra de escalada"] = {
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
["Caza apresurada"] = {
1252486,
},
["Cacería concentrada"] = {
1252487,
},
["Caza magistral"] = {
1252488,
},
["Caza versátil"] = {
1252489,
},
["Limpiar vertido de aceite"] = {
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
["Ráfaga orbicular"] = {
1252701,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Tripped (Hufton)"] = {
1252523,
},
["Bendición de la capibara"] = {
1252524,
},
["Cosmetic Orb"] = {
1252528,
},
["Ingredientes reunidos"] = {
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
["Alma-mundo"] = {
1252540,
},
["Disociado"] = {
1252541,
},
["¡Trinchar!"] = {
1252542,
},
["[dnt] Silvermoon gardener loop - Shovel"] = {
1252547,
},
["Arrancar zanahoria"] = {
1252550,
},
["[DNT] Bomb Spore VFX"] = {
1252551,
1252553,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area"] = {
1252552,
},
["[dnt] Silvermoon gardener loop - spade dig"] = {
1252556,
},
["12.0 Z1 - Silvermoon Spawning - Cosmetic - Fire Beam Channel (RRN)"] = {
1252557,
},
["Entrar en el sueño"] = {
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
["Acometida trituradora"] = {
1252564,
1252567,
},
["Enrollar canilla"] = {
1252574,
},
["Spent Wyrm Name Override [DNT]"] = {
1252579,
},
["[dnt] Silvermoon artist loop - painting actively"] = {
1252582,
1298365,
},
["Rebuscar en barril"] = {
1252603,
1252619,
1252620,
},
["Salir del sueño"] = {
1252615,
1252682,
1252689,
1252692,
},
["Sit (ground) + Hold Wine [DNT]"] = {
1252623,
},
["Atrayendo a la entidad..."] = {
1252626,
},
["¡Orden de emboscada!"] = {
1252629,
1252643,
1252644,
},
["Corona de Waverly"] = {
1252632,
},
["[DNT] Creature Blocker"] = {
1252636,
},
["Sobreponerse"] = {
1252645,
1252695,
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
["Machacar almas"] = {
1252672,
1252675,
1252676,
1252683,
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
["Entrar en liza"] = {
1252694,
1252697,
},
["Oleada de vendaval"] = {
1252733,
1258216,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Tripped (Hufton)"] = {
1252693,
},
["Vanguardia de la nada"] = {
1252703,
},
["Emisor cósmico ilegal"] = {
1252711,
1252744,
1252747,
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
["Armonización micelar"] = {
1252719,
},
["[DNT] Mod Speed -80%"] = {
1252720,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player"] = {
1252721,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Untripped (Hufton)"] = {
1252732,
},
["Senda de la mangosta"] = {
1252742,
},
["Conocimiento infinito"] = {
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
["Ruptura orbicular"] = {
1252757,
},
["Paso vinculado a la Luz"] = {
1252762,
1252767,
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
["Llévala a casa"] = {
1252789,
},
["12.0.5 Event - Prop Hunt - Player - Port out of play area"] = {
1252795,
},
["[DNT] Pathing Aura"] = {
1252812,
},
["Escalofrío de la muerte"] = {
1252813,
},
["Grito de victoria de Akil'zon"] = {
1252818,
},
["Fardo hasta los topes de recompensas"] = {
1252858,
},
["Reciprocidad debilitante"] = {
1252824,
},
["Detener a Dundun"] = {
1252827,
},
["Dust Cloud (DNT)"] = {
1252830,
},
["Llamada a la guerra de Nalorakk"] = {
1252832,
1257183,
},
["[DNT] Ghost VFX"] = {
1252833,
},
["Cosmetic - Void Beam [DNT]"] = {
1252837,
1253102,
1265050,
1266272,
},
["Aguas serenas"] = {
1252841,
},
["[DNT] Green Spirit VFX"] = {
1252842,
},
["12.0.5 Event - Prop Hunt - Label Bunny - New Round"] = {
1252845,
},
["Tiranizar"] = {
1252846,
1252860,
1260216,
1273084,
1273085,
1281780,
},
["Rugido desgarrador de almas"] = {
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
["Arcane Leatherworking (DNT)"] = {
1252859,
},
["[DNT] Energy Visual Override"] = {
1252867,
1253526,
1253545,
},
["[PH] Attacker Aura - Tree A"] = {
1252872,
},
["Lluvia reconfortante"] = {
1252874,
},
["Partida doble"] = {
1252882,
},
["Devorar a los indignos"] = {
1252883,
1252884,
1259359,
1259360,
1259361,
1271684,
},
["[DNT] Death Prevention Aura"] = {
1254591,
},
["Raíces del bosque"] = {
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
["Abisario ansioso"] = {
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
["Etiqueta - Fase de búsqueda"] = {
1252923,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Game Over"] = {
1252924,
},
["Desbordamiento abundante"] = {
1252925,
},
["Ruptura de la realidad"] = {
1252933,
1254836,
},
["Esparcir alpiste"] = {
1252934,
},
["Dentro de los límites del mapa"] = {
1252935,
},
["[DNT]  Treasure Hunt Refresh"] = {
1252937,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Ongoing Love from Spawned Rescued Baby Potadpole"] = {
1252938,
},
["Portal al Refugio Claro de Plata"] = {
1252940,
},
["Orbe absorbido"] = {
1252944,
},
["Imbuir de fuego salvaje"] = {
1252943,
1252947,
1252976,
},
["Comprobador de ubicación"] = {
1252946,
},
["Hold Gem [DNT]"] = {
1252948,
},
["[DNT] Void Sphere Cosmetic"] = {
1252949,
},
["Atrapar halcón zancudo volantón"] = {
1253011,
1253012,
},
["[dnt] Carrying Hay Stack Bale 11EA_Earthen_Storage_HayStack01"] = {
1253013,
},
["Expulsión de agua"] = {
1253014,
},
["Pescadores del abismo: vehículo"] = {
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
["Tríada de la arboleda"] = {
1253028,
},
["[dnt] Grooming Livestock"] = {
1253034,
},
["Ira dominada"] = {
1253035,
},
["Nu'lan"] = {
1253038,
1253039,
},
["Escamas"] = {
1253046,
},
["Crear fogata"] = {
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
["Maestría de la Luz"] = {
1253059,
},
["Precisión de la Luz"] = {
1253062,
1285656,
},
["Falange de las Sombras"] = {
1253076,
1264237,
1264322,
1264326,
1264754,
1265586,
},
["Fundiendo"] = {
1253079,
},
["[DNT] Impact Visual"] = {
1305220,
1326582,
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
["Presencia de tirano"] = {
1253098,
},
["Add Ingredient 3 (DNT)"] = {
1253088,
},
["Add Ingrediant 4 (DNT)"] = {
1253091,
},
["Control de las corrientes"] = {
1253093,
},
["Corriente veloz"] = {
1253099,
},
["Barrera Albaluz"] = {
1253770,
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
["Zarpa de saptor marchito"] = {
1255226,
},
["Ídolo perdido de los hash'ey"] = {
1282913,
},
["Urna de caos sellado"] = {
1259442,
1259443,
},
["Don de Luz"] = {
1259228,
1259741,
},
["Farstrider Bowmaster name override [DNT]"] = {
1253134,
},
["Trigger Remove Ingredient 1 Aura (DNT)"] = {
1253135,
},
["Cuerda de arpón - Canalización"] = {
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
["Burbuja de pez globo"] = {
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
["Metiendo la mano"] = {
1253198,
},
["[DNT] Sporbit Despawn - Cosmetic"] = {
1253215,
},
["Chispa de lirio solar"] = {
1253226,
},
["Misiles anulamagia"] = {
1253227,
1253228,
1253229,
},
["[DNT] Door VFX"] = {
1253235,
},
["Corrupción de los atiborrados"] = {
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
["Ímpetu de lirio solar"] = {
1253252,
},
["Elegir facultad de embate"] = {
1253258,
},
["Reventón de raíces"] = {
1253267,
},
["Tinto de Elrendar de Areyn"] = {
1253282,
1257808,
},
["Burdeos crepuscular de Zalene"] = {
1253287,
1257830,
1257894,
},
["Salir/Rendirse"] = {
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
["Aprender Sprint"] = {
1253297,
},
["Rosa risueña de Sheri"] = {
1253299,
1257828,
},
["Maldición de vértigo"] = {
1253303,
},
["Kill Credit - Dead Scar (NJS)"] = {
1253309,
},
["Repartidor de ánimos"] = {
1253323,
},
["Recrecimiento cruel"] = {
1253320,
},
["Corazón endurecido"] = {
1253322,
},
["Wagon Reigns to Hawkstrider [DNT]"] = {
1253324,
},
["Trigger Ingredient 2 Visual (DNT)"] = {
1253328,
},
["Valentía de cazador"] = {
1253329,
1254098,
},
["Infusión Arcana de Limien"] = {
1253330,
1253331,
1257817,
},
["Trigger Ingredient 3 Visual (DNT)"] = {
1253334,
},
["Trigger Ingredient 4 Visual (DNT)"] = {
1253335,
},
["Imitación de Khadgar de Kryenna"] = {
1253336,
1253337,
1257809,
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
["Jarabe de oscumelón de Landraelanis"] = {
1253344,
1253345,
1257811,
},
["Visión de caminanubes de garza"] = {
1253347,
1257801,
},
["Esencia de mariposa de Nara"] = {
1253350,
1257824,
},
["Merlot danzante de Ocaso Marchito"] = {
1253352,
1257823,
},
["Arcane Cupcake [DNT]"] = {
1253353,
},
["Blanco velofulgor de Vehn"] = {
1253354,
1257829,
},
["Portal al Sagrario de la Luz"] = {
1253355,
},
["Asunto sanguino de Quarelestra"] = {
1253361,
1257826,
},
["[dnt] Pet Livestock"] = {
1253390,
},
["[DNT] Spewing Deathcap Cosmetic"] = {
1253392,
},
["[DNT] Lightbloom Arrival Cosmetic"] = {
1253401,
},
["[DNT] Bird Despawn Spell"] = {
1253403,
1253405,
},
["Arcane Wine Glass [DNT]"] = {
1253406,
1304223,
},
["Aprender Escudo"] = {
1253412,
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
["Inmunidad de manada"] = {
1253431,
1253432,
1253434,
},
["Wila'ma, loa de los viajeros"] = {
1253437,
},
["Shadra, loa del subterfugio"] = {
1253438,
},
["Dundun, loa de la abundancia"] = {
1253439,
},
["Puul, loa del peligro"] = {
1253440,
},
["Oe, loa del crecimiento"] = {
1253441,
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
["Círculo devastador"] = {
1318985,
1320903,
},
["Pergamino de logística"] = {
1253492,
},
["Corrupción alfa"] = {
1253493,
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
["[DNT] Airborne"] = {
1253512,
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
["Bastón recortado santificado"] = {
1253548,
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
["Núcleo de maná agotado"] = {
1253571,
},
["House Purchase Cover Spell [DNT]"] = {
1253572,
},
["El Valle Cegador"] = {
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
["¡Impostor!"] = {
1253611,
},
["Trabajo en equipo"] = {
1253612,
1253633,
1253635,
1256636,
1256638,
1256641,
},
["Compañero Brakko"] = {
1253615,
},
["Momento de compra de casa"] = {
1253617,
1260705,
},
["Llevando carne"] = {
1253620,
},
["[DNT] Alpha'd Out"] = {
1253622,
1254932,
},
["Sombras destrozadas"] = {
1253624,
},
["[DNT] HS Missile Spawn Spell - Beam Visual"] = {
1253627,
},
["[DNT] Distant Boss Cosmetic (HCR)"] = {
1253631,
},
["Compañero Tuktuk"] = {
1253632,
},
["Compañero Ziny"] = {
1253634,
},
["Caza de sombras"] = {
1253647,
},
["[DNT] Flag House Purchased"] = {
1253658,
},
["Arrancamaleza malahierba"] = {
1253666,
1254708,
1254709,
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
["Diario de Estelagrís"] = {
1253678,
},
["[DNT] AADC Spell Override Aura"] = {
1253682,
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
["Enlace neural"] = {
1253705,
1253707,
1253709,
1253710,
1271429,
1280215,
},
["[DNT] Talking Head: Scenario C2 S1"] = {
1253708,
},
["Punición superior"] = {
1253724,
1253725,
},
["[DNT] Shrink Portal"] = {
1253727,
},
["[DNT] Lysikas Stealth"] = {
1253728,
},
["Piedad de Rasganoche"] = {
1253729,
},
["[DNT] Housing - Tutorials - Send Goodbye Ping"] = {
1253731,
},
["Tormenta lunar"] = {
1253732,
},
["[DNT] Ping My Steward Guardian"] = {
1253735,
},
["Triturar carne"] = {
1253739,
},
["[DNT] Force React - All Friendly"] = {
1253742,
},
["Ha aprendido una facultad de artefacto"] = {
1253747,
},
["Mirada estelar"] = {
1253751,
},
["Unirse a la batalla"] = {
1253752,
},
["[DNT] Roll"] = {
1253758,
},
["Coger concentrador de líneas Ley"] = {
1253762,
},
["Ruptura Cósmica"] = {
1253764,
},
["Permitir combate en vehículo"] = {
1253766,
},
["Reparar conducto de líneas Ley"] = {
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
["Rugido hendiente"] = {
1253799,
1253982,
},
["Bulbiluz"] = {
1253801,
1253865,
},
["[DNT] Arcane Charge Pickup - Summoned"] = {
1253802,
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
["Gafas de técnico de líneas Ley"] = {
1253816,
1269720,
1277790,
},
["Cosméticos de Estrella oscura"] = {
1253818,
},
["Realinear líneas Ley"] = {
1253819,
},
["Exit Visual [DNT]"] = {
1253821,
},
["No puedo fallar y no fallaré"] = {
1253830,
},
["Armamentos santificados"] = {
1253831,
},
["[DNT] Block Stun"] = {
1253837,
1253849,
},
["Garfas Arcanas"] = {
1253846,
},
["Dispersión brillante"] = {
1253848,
1253855,
1253886,
1253890,
1253910,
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
["[DNT] Maintain Range"] = {
1253866,
},
["[DNT] Ping Area"] = {
1253885,
1272322,
},
["Acondicionamiento"] = {
1253887,
},
["Vigilia de explorador"] = {
1253892,
},
["Consumidor de energía"] = {
1253893,
},
["Sit [DNT]"] = {
1253912,
},
["[DNT] Dunk Charge - Complete"] = {
1253920,
},
["[DNT] Dunk Charge - Transform Cover"] = {
1253921,
},
["[DNT] Stabilizer Beam - Area Trigger"] = {
1253925,
},
["¡Pero me niego!"] = {
1253930,
},
["Sin completar"] = {
1253935,
},
["Disparos de mangosta"] = {
1253945,
},
["Channel: Arcane Hands [DNT]"] = {
1253948,
},
["12.0.5 Event - Prop Hunt - Prop - Pick up Furniture (Drop)"] = {
1253949,
},
["Desgarramiento abrasador"] = {
1253950,
1253953,
1255208,
1255348,
1257701,
1257721,
1257722,
1257736,
1278803,
1278866,
1278878,
},
["Transición de fase P1 -> P2"] = {
1253952,
},
["Fauces de tamaño yak"] = {
1253957,
},
["Arcane Hands [DNT]"] = {
1253963,
},
["Marca de cicatriz de Luz"] = {
1253965,
},
["Vuelo del Vacío"] = {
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
["[DNT] Bomb"] = {
1253983,
1253993,
1253997,
},
["Patada de makaku"] = {
1253988,
},
["Gritos de los caídos"] = {
1253996,
1254200,
1259729,
1259733,
},
["Lanzar al vacío"] = {
1253998,
},
["Sufrimiento eterno"] = {
1254016,
1254025,
1254043,
},
["¡Explosión platanera!"] = {
1254050,
},
["Alas del Vacío"] = {
1254020,
1270742,
},
["Flema de sangre"] = {
1254023,
},
["No hay tiempo para detenerse"] = {
1254034,
},
["Persecución de depredador"] = {
1254035,
},
["Trampa platanera"] = {
1254052,
},
["[DNT] Override Name: Kalgorg"] = {
1254055,
},
["Lanzamiento de barro"] = {
1254058,
1254060,
1254062,
1254067,
},
["Heredero del Cielo de Medianoche"] = {
1254061,
},
["Charco de barro"] = {
1254064,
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
["Trucos del éter"] = {
1254074,
1254078,
},
["Laceración del Vacío"] = {
1254093,
},
["Confiscar esencia"] = {
1254096,
1257268,
1284797,
},
["Baliza de fase forjada por la Luz"] = {
1254117,
1254118,
},
["Colapso de singularidad"] = {
1254410,
},
["Proliferación fracturada"] = {
1254169,
},
["[DNT] Fish"] = {
1254171,
},
["12.0 Delves - TwilightsBlade02 - V02 - Intro Enemy: Reset (Hufton)"] = {
1254190,
},
["Forcejeo de las Sombras"] = {
1254204,
},
["[DNT] Scale +50%"] = {
1254209,
},
["Tejetierras"] = {
1254210,
},
["[DNT] Void Rift Decal"] = {
1254226,
},
["Ráfaga de vinculación"] = {
1254240,
1254241,
},
["Saltar sobre objetivo"] = {
1254242,
},
["Retroceso del Vacío"] = {
1254248,
1255700,
},
["[DNT] Area Trigger Cosmetic"] = {
1254249,
1292649,
},
["Void Portal Summon: Void Being [DNT]"] = {
1254260,
},
["Colisión estelar"] = {
1254291,
1254292,
1254293,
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
["Aprender Evadir"] = {
1254335,
},
["Traición del éter"] = {
1254337,
1254340,
1254351,
1254352,
1254434,
1254445,
},
["[DNT] Victory!"] = {
1254349,
1254357,
1254371,
1254374,
1254936,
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
["Propulsión umbría"] = {
1254370,
},
["[DNT] Summon Shade"] = {
1254390,
1254391,
},
["[DNT]Inactive Book"] = {
1254393,
},
["Huevo de sapotata"] = {
1254394,
},
["Lanzamiento de sapotata"] = {
1254399,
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
["Masas inquietas"] = {
1254441,
},
["12.0.5 Event - Prop Hunt - Furniture - Walking"] = {
1254454,
},
["Arrasamiento lacravacua"] = {
1254455,
1254456,
1254457,
1254583,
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
["Guardián de las líneas temporales"] = {
1254513,
},
["Gelatina fusionada"] = {
1254514,
},
["Prop Hunt - Get Furniture - Tombstone"] = {
1254515,
},
["Marcar superviviente"] = {
1254519,
},
["Protección gelatinosa"] = {
1254520,
},
["[DNT] Destroy Explosion"] = {
1254522,
},
["¡Sobrecarga Arcana!"] = {
1254525,
},
["Debug Test"] = {
1254530,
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
["Chirrido temible"] = {
1254566,
1254569,
},
["[DNT] Spawn Drust Native Female"] = {
1254568,
},
["[DNT]RP Fighting"] = {
1254587,
},
["Aparición de cristal"] = {
1254592,
},
["[DNT] Mysterious Iridescence - Contagion Checker"] = {
1254593,
},
["[DNT] Outro"] = {
1261408,
},
["Mirada vigilante"] = {
1254622,
},
["Botín de cazatesoros"] = {
1254631,
1293799,
},
["Disenchant [DNT]"] = {
1254634,
},
["Encendedor de núcleo solar"] = {
1257988,
},
["Desobediencia despertada"] = {
1254651,
},
["[DNT] Lost Balloon pt. 1"] = {
1254664,
},
["[DNT] Lost Balloon pt. 2 - Maintain Summon"] = {
1254665,
},
["[DNT] Lost Balloon pt. 3"] = {
1254667,
},
["[DNT] Lost Balloon pt. 4 - Returned Balloon"] = {
1254668,
},
["[DNT] Lost Balloon pt. 5 - Balloon Pickup Trigger"] = {
1254674,
},
["[DNT] Lost Balloon pt. 6 - Balloon Invisibility Aura"] = {
1254675,
},
["[DNT] Lost Balloon pt. 7 - Cosmetic NPC Summon"] = {
1254680,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [20]"] = {
1254681,
},
["Sonmistral"] = {
1254685,
},
["[DNT] Brain Channel - Applaud Anim - 3 sec"] = {
1254692,
},
["[DNT] Summon Invasive Roots"] = {
1254693,
},
["Arreglar mecanotanque"] = {
1254695,
},
["[DNT] Launch Quest - HWT"] = {
1254696,
},
["[DNT] Oil Spill Cooldown"] = {
1254698,
},
["Elixir de evasión"] = {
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
["Fervor de medianoche"] = {
1254711,
1254712,
},
["Nightborne Seamless Transfer Screen Effect (DNT)"] = {
1254713,
},
["Lluvia rejuvenecedora"] = {
1254714,
},
["Baluarte del crepúsculo"] = {
1254718,
},
["[DNT] Dirt Cosmetic"] = {
1254717,
1254753,
},
["[DNT] Quest Complete, Push Quest"] = {
1254723,
},
["Devoción del crepúsculo"] = {
1254724,
},
["Ojo de la revelación"] = {
1254731,
1254733,
1254751,
1254755,
},
["Beber de jarra"] = {
1254732,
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
["Golpe paranoico"] = {
1254760,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide And Seek Only"] = {
1254764,
},
["[DNT] Stealth"] = {
1254773,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler: Spawn Spell"] = {
1254776,
},
["Fregar el suelo (con esponja + burbujas) (Haranir)"] = {
1254778,
},
["[DNT] Arcane Blistercreep Cosmetic"] = {
1254781,
},
["Carga con garras"] = {
1254816,
},
["TEST - Material Orb"] = {
1254821,
},
["Desmantelando"] = {
1254825,
},
["12.0.5 Event - Prop Hunt - Prop - Hiding (invis to non hiders)"] = {
1254831,
},
["[TEST] Mysterious Opalescent Aura"] = {
1254835,
},
["Canción interminable"] = {
1254841,
1254843,
1255203,
1255204,
},
["[DNT] Storm LT Cosmetic Spawning"] = {
1254842,
1254845,
},
["Elección de zona realizada"] = {
1254861,
},
["Elección de zona reiniciada"] = {
1254863,
},
["Portal Astral"] = {
1254872,
1254873,
},
["[DNT]Deathless Chest Interaction Aura"] = {
1254875,
},
["[DNT]Cancel Deathless Chest Aura"] = {
1254876,
},
["Excedente de investigación"] = {
1254877,
1254878,
1254879,
1254880,
},
["[DNT] Riding Yak Pack Aura"] = {
1254881,
},
["Vientos estivales cálidos"] = {
1254882,
1254961,
1256928,
1256929,
1256930,
1256932,
},
["Portagallinas"] = {
1254883,
},
["[DNT] Riding Yak - Summon"] = {
1254885,
},
["Tajo crepuscular"] = {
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
["Poderío del crepúsculo"] = {
1254889,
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
["Viscoso"] = {
1266464,
},
["Contador de gallinas"] = {
1254911,
},
["[DNT] Remove Hen Driver Buff Stack"] = {
1254912,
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
["Es un taumaturgo"] = {
1254931,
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
["Lanzando magia de ritual"] = {
1254947,
1255180,
},
["Comenzar ritual"] = {
1254949,
},
["[DNT] Salute"] = {
1254950,
},
["12.0 Delves - TwilightsBlade02 - V03 - Bound Loa: Xray Vision (Hufton)"] = {
1254952,
},
["Incinerar raíces"] = {
1254955,
},
["[DNT] Berry Cluster"] = {
1254958,
},
["Ponerse al día"] = {
1254960,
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
["Salir del resumen"] = {
1255153,
},
["Salir de Ponerse al día"] = {
1255154,
1255155,
1271820,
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
["Giro temporal"] = {
1255166,
},
["Murciélago colgante"] = {
1255182,
},
["[dnt] Fettered Domanaar Dies"] = {
1255185,
},
["Marcha de Bellamy"] = {
1255193,
},
["Texto robado"] = {
1255197,
},
["Montón de textos robados"] = {
1255219,
1255220,
},
["Housing Decor Placeholder"] = {
1255221,
},
["[DNT] Winter Veil Power Up"] = {
1255232,
1256135,
1262135,
},
["[DNT] Immune to Charging Thornmaw"] = {
1255233,
},
["Impacto de baya"] = {
1255234,
},
["[DNT] On Jump Passenger Aura"] = {
1255236,
1277951,
},
["[DNT] Bee Hive"] = {
1255238,
},
["[DNT] Remove On Jump Auras"] = {
1255263,
},
["Recogiendo bayas"] = {
1255266,
},
["Aojado"] = {
1255268,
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
["Esencia vinculada a Aln"] = {
1255460,
},
["Conversación de primera ancla"] = {
1255280,
1255281,
1255282,
},
["Cicatriz radiante"] = {
1255389,
},
["Bayabraza de río"] = {
1255331,
},
["atormentado"] = {
1255334,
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
["Grisgrís transportados"] = {
1255369,
1255670,
},
["{DNT} Teleport to Anduin"] = {
1255381,
},
["Atadura del Vacío"] = {
1255390,
1269545,
},
["12.0.5 Event - Prop Hunt - Furniture - In Scenario"] = {
1255395,
},
["Soltar grisgrís"] = {
1255398,
1255400,
1255401,
1255405,
1255406,
1255407,
1255409,
},
["[DNT]On Enter Charge"] = {
1255404,
1255408,
},
["[DNT] Mecha Chicken Boost"] = {
1255412,
},
["12.0.5 Event - Prop Hunt - Furniture - NOT Walking"] = {
1255422,
},
["Invocar vehículo de balista"] = {
1255435,
},
["[DNT]Spawn anim"] = {
1255464,
},
["Reunión de bandada"] = {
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
["Rodador de nieve"] = {
1255498,
},
["Kill Credit and Cancel Scene [DNT]"] = {
1255502,
},
["Amenaza abrumadora"] = {
1255527,
1255528,
},
["[DNT] Jewelry Equipped"] = {
1255532,
},
["[DNT] Horde - Kun Lai - Climbing Gear"] = {
1255534,
},
["Encantamiento sin terminar de estudiante"] = {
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
["[DNT] PDE Reset"] = {
1255548,
},
["Cuaderno de hechizos garabateados"] = {
1255549,
1255551,
},
["Texto antiguo copiado."] = {
1255553,
1255554,
1255589,
1255590,
},
["[DNT] Thornmaw Path Marker"] = {
1255555,
},
["Es un déspota"] = {
1255559,
},
["Caminando sobre el agua"] = {
1255560,
},
["Intermedio 1"] = {
1255568,
1255571,
},
["Intermedio 2"] = {
1255572,
1255573,
},
["Intermedio 3"] = {
1255574,
1255575,
},
["Anulleus"] = {
1255592,
1255593,
},
["Experimento de alquimia de estudiante"] = {
1255596,
1255597,
1255598,
},
["Aurora radiante"] = {
1255622,
1255623,
},
["Sabiduría infinita de Moratari"] = {
1255630,
},
["[DNT] Cosmetic - Diver Suit"] = {
1255631,
},
["Cosmetic - Void Teleport Away [DNT]"] = {
1255667,
},
["Paso espinoso"] = {
1318772,
},
["12.0 Delves - DevouringHost - Voidwhisperer: Submerge (Hufton)"] = {
1255682,
},
["Protocolo de violencia"] = {
1255685,
},
["[DNT] Voidlust - Guarantee next kill"] = {
1255686,
},
["Protocolo de sustento"] = {
1255687,
},
["Protocolo de depredación"] = {
1255688,
},
["[DNT] Massive Smash"] = {
1255689,
},
["Agitación cristalina"] = {
1255690,
1255693,
1255695,
},
["[DNT] Health Aura - Set to X"] = {
1255694,
},
["Catch Up - TWW - Abandon Wrapper 3 (DNT)"] = {
1255696,
},
["Potenciar orbe del Vacío"] = {
1255697,
1255908,
1255909,
1257210,
1257211,
1257213,
},
["Llamar a babosa"] = {
1255703,
1255705,
},
["Radiancia abrasadora"] = {
1273071,
1273072,
1278092,
},
["Sostener pescado atravesado"] = {
1255769,
},
["Rechazado"] = {
1255775,
1255776,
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
["Llave de la Arcantina"] = {
1255786,
1255802,
1258080,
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
["Núcleos energizados"] = {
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
["Haz de la nada"] = {
1283856,
},
["Channel Fel [DNT]"] = {
1255820,
},
["[DNT]Sun Talon Visual Channel"] = {
1255829,
},
["Carry Fel Basket [DNT]"] = {
1255834,
},
["Infectando"] = {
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
["Encontrado"] = {
1255850,
},
["Portal de singularidad"] = {
1255852,
},
["Quemadura de alascuas"] = {
1255853,
1255856,
1255857,
},
["Entrega de piedra rúnica"] = {
1255859,
1303821,
},
["Misil cósmico"] = {
1255879,
},
["Baba atraída"] = {
1255880,
},
["Lost (DNT)"] = {
1255882,
},
["Caparazón de olvido"] = {
1255886,
},
["Portal de Vacío de aparición aparece en"] = {
1255890,
},
["Disolver en un haz"] = {
1255892,
1255910,
1255915,
1258162,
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
["Enfocar objetivo"] = {
1255930,
},
["Activaciones por asesinato"] = {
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
["Recuerdo de Escarcha"] = {
1255967,
},
["TWW Lost Teleport - Dalaran (DNT)"] = {
1255970,
},
["Cambiar"] = {
1255971,
1264545,
1266608,
1293357,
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
["Desenredar las raíces"] = {
1255985,
},
["TWW Lost Teleport - Ringing Deeps (DNT)"] = {
1255999,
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
["TWW Lost Teleport - Hallowfall (DNT)"] = {
1256023,
},
["[DNT] Kafanated Gryphon - Summon 02"] = {
1256024,
},
["[DNT] Kafanated Gryphon - Maintain Summons 02"] = {
1256025,
},
["[DNT] Tank Visual"] = {
1256028,
},
["Visiones acechantes"] = {
1256031,
},
["Medidor de respiración - Reducir en X"] = {
1256033,
},
["Medidor de respiración - Reducir en 5"] = {
1256036,
},
["Vacío de la nada"] = {
1256040,
},
["[DNT] Barrel Roll Aura"] = {
1256046,
},
["Distorsión del tiempo"] = {
1256048,
},
["Asesino resucitado"] = {
1256049,
},
["Trampa: arenas del tiempo"] = {
1256050,
},
["Agujero del Vacío"] = {
1256051,
1256131,
1256160,
1256162,
1256164,
1256165,
1256167,
},
["Hacer foto"] = {
1256054,
},
["Falcón Sigilo Máximo 90 con teleobjetivo"] = {
1256056,
},
["Cornada desgarradora"] = {
1256059,
1260754,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Interact (Hufton)"] = {
1256060,
},
["[DNT] Player Count Threshold 01"] = {
1256062,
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
["Final de la cuerda de arpón"] = {
1256071,
1256098,
},
["General Trigger 1 [DNT]"] = {
1256077,
},
["Wagon Explode - Instakill [DNT]"] = {
1256080,
},
["Señal de las Tierras Sombrías"] = {
1256081,
},
["Ping Camera Spot (DNT)"] = {
1256085,
},
["Dummy - Vehicle Alive [DNT]"] = {
1256087,
},
["Generar montón de atrezo"] = {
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
["Aniquilación de velo de sombra"] = {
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
["Drenando energía"] = {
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
["Golosina deliciosa"] = {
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
["Pensando en comer"] = {
1256127,
},
["Reset Custom Data [DNT]"] = {
1256129,
},
["Presencia gélida"] = {
1256134,
},
["Sit + Hold Coffee [DNT]"] = {
1256137,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Destroy (Hufton)"] = {
1256163,
},
["Pulso excentromágico"] = {
1256171,
1266042,
},
["Ira umbría"] = {
1256174,
1256180,
},
["12.0.5 Event - Prop Hunt - Hider - Exit"] = {
1256175,
},
["Inmóvil"] = {
1256188,
1284069,
},
["Terminar buceo"] = {
1256190,
1256191,
1256211,
1259738,
1276961,
},
["Contorno de concentrador de líneas Ley"] = {
1256195,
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
["Instalar concentrador de líneas Ley"] = {
1256207,
},
["[DNT] Wound Cosmetic 01"] = {
1256209,
},
["Llevando un concentrador de líneas Ley"] = {
1256212,
},
["[dnt] 12.0 Z4 - Local 05 - Q02 - Quest complete"] = {
1256213,
},
["[DNT] WV- Cannot Damage Tree"] = {
1256215,
},
["Salir - Diálogo de confirmación"] = {
1256221,
},
["Medidor de respiración - Aumentar en X"] = {
1256226,
},
["Ascua del sol"] = {
1256237,
1256244,
},
["Agh y Puagh"] = {
1256246,
},
["[DNT] Port to K'aresh"] = {
1256249,
1271987,
1282167,
1282168,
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
["Transportador de saronita"] = {
1256255,
},
["Barrera ritual"] = {
1256261,
1289227,
1289626,
},
["{DNT} Teleport to Kill A Queen"] = {
1256262,
},
["[DNT] Spawn Present Stealer"] = {
1256263,
},
["[DNT] Spawn Present Stealer Jump Loc"] = {
1256265,
},
["TWW Lost Teleport - Undermine Start (DNT)"] = {
1256266,
},
["Ruptura profana"] = {
1256327,
},
["[DNT] Accept Quest Credit - Legion Remix - Death Knight Optional Recruit Accept Cover"] = {
1256269,
},
["[DNT] Present - Shader"] = {
1256274,
},
["TWW Lost Teleport - K'aresh Start (DNT)"] = {
1256275,
},
["Regalo robado recuperado"] = {
1256277,
1272280,
},
["[DNT] Present - Player Returning - Interact"] = {
1256284,
},
["Sobreimbuido"] = {
1256299,
},
["[DNT] Completed Home Purchase"] = {
1256314,
},
["Marea de la nada"] = {
1256317,
1256318,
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
["Soltar baya"] = {
1256329,
},
["Exit Exile's Reach (DNT)"] = {
1256330,
},
["Nigromancia"] = {
1256333,
1256385,
},
["Crear baya"] = {
1256335,
},
["[DNT] Talking Head: Scenario C4 S1"] = {
1256337,
},
["[DNT] Init Objective"] = {
1256339,
},
["[DNT] Talking Head: Scenario C5 S1"] = {
1256346,
},
["[DNT] Test Knockback"] = {
1256348,
1256349,
},
["[DNT] Talking Head: Scenario C3 S1"] = {
1256350,
},
["Erupción de no-muerto"] = {
1256356,
1256378,
1256382,
},
["Golpe implosionador"] = {
1256355,
1280087,
},
["Esencia devoradora"] = {
1256359,
},
["Desgarro dentado"] = {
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
["Desgarro letal"] = {
1256388,
1312082,
},
["Haz de cadenas"] = {
1256390,
},
["Sellado de falla"] = {
1256395,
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
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01.m2 to storage"] = {
1256413,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 to storage"] = {
1256415,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus03.m2 to storage"] = {
1256417,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf02.m2 to storage"] = {
1256419,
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
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2 to storage"] = {
1256431,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Chair_Dining_Medium01.m2 to storage"] = {
1256433,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone04.m2 to storage"] = {
1256435,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2 to storage"] = {
1256437,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone02.m2 to storage"] = {
1256439,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone03.m2 to storage"] = {
1256441,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Desk01.m2 to storage"] = {
1256443,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Short01.m2 to storage"] = {
1256445,
},
["Add [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2 to storage"] = {
1256446,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Exterior01.m2 to storage"] = {
1256449,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_IncenseBurner01.m2 to storage"] = {
1256451,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Chair01.m2 to storage"] = {
1256453,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 to storage"] = {
1256455,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 to storage"] = {
1256457,
},
["Salto espinoso"] = {
1256458,
1259110,
1289606,
1289607,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2 to storage"] = {
1256460,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 to storage"] = {
1256462,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 to storage"] = {
1256464,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 to storage"] = {
1256466,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 to storage"] = {
1256468,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2 to storage"] = {
1256470,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_MagicalItem01.m2 to storage"] = {
1256472,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2 to storage"] = {
1256474,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost02.m2 to storage"] = {
1256476,
},
["SL Timewalking Marker"] = {
1256509,
1256517,
},
["Comunicación de las Sombras"] = {
1256512,
1256592,
},
["Maldición de duda"] = {
1256526,
},
["Quejido perturbador"] = {
1256528,
},
["[dnt] artist loop - painting actively"] = {
1256542,
},
["Trozo de carne gigante"] = {
1256545,
1256585,
},
["Saeta bendecida por la Luz"] = {
1256546,
},
["Trozo de carne"] = {
1256553,
1256560,
},
["Medida disciplinaria"] = {
1256562,
1256631,
},
["Alzándose"] = {
1256567,
1256568,
1256569,
1256570,
1256571,
1256578,
1256582,
1256583,
},
["Sorber bebida"] = {
1256575,
},
["Sacrificio prohibido"] = {
1256576,
},
["[DNT] Boss Weapon"] = {
1256627,
},
["Avance amenazante"] = {
1256630,
},
["Kill Credit: Defenses Placed (DNT)"] = {
1256632,
},
["Contendiente Tuktuk"] = {
1256637,
},
["Contendiente Ziny"] = {
1256639,
},
["Pinchazo vampírico"] = {
1256640,
1297863,
},
["Contendiente Brakko"] = {
1256642,
},
["[DNT] Beckon Chicken-holding player"] = {
1256679,
},
["[DNT] Chicken Turn-In Ping"] = {
1256680,
},
["Tormenta de Aln"] = {
1256684,
},
["Consumidor de campeones"] = {
1256685,
},
["Buscar madera"] = {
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
["[DNT]Paladins Full Energy (165 sec)"] = {
1256722,
},
["Iniciar a Thrall"] = {
1256723,
1256725,
1256726,
1256735,
},
["¡Listo para trabajar!"] = {
1256736,
},
["Agonía resonante"] = {
1256737,
},
["Tiempo de evento - Calcular en script"] = {
1256738,
1256767,
},
["Reset Custom Hunt [DNT]"] = {
1256742,
},
["Embestida asesina"] = {
1256749,
1256757,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Waiting Room"] = {
1256752,
},
["[DNT] Epilogue Conversation"] = {
1256768,
},
["Potenciar angustia"] = {
1256771,
1256776,
1270993,
1270995,
},
["[DNT] Tree A - Present Marker"] = {
1256789,
},
["[DNT] Present - Returned - Reward"] = {
1256794,
},
["Bendición de Aln'sharan"] = {
1256798,
},
["[DNT] Present - Present Stealer - Visual"] = {
1256803,
},
["[DNT] Carry Lightwood"] = {
1256812,
},
["[DNT] Summon Dragonhawk Vehicle"] = {
1256815,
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
["Nodo de taxi: Sagrario Matasoles"] = {
1256854,
},
["Autosofocarse"] = {
1256857,
},
["Presto"] = {
1256859,
1269651,
},
["Foco disipador"] = {
1256860,
1269649,
},
["Salto disipador"] = {
1256861,
1256885,
1269650,
},
["Flecha antimagia"] = {
1256862,
1257283,
1269652,
},
["Centinela de relojería"] = {
1256863,
1269654,
},
["Mobiliario casi encontrado"] = {
1256866,
},
["[DNT] Event End"] = {
1256877,
},
["[DNT] Spec Changed"] = {
1256879,
},
["Agotamiento agonizante"] = {
1257015,
1257016,
1261028,
1261030,
},
["Llamarada disipadora"] = {
1256882,
},
["Template - Trinket - Passive Cover"] = {
1256889,
},
["Bruma discordante"] = {
1256890,
},
["Sellar cajón"] = {
1256898,
},
["[DNT] Void Portal Visuals"] = {
1256902,
},
["[DNT] Void Fissure - Periodic Summon Aura"] = {
1256920,
},
["Sobrecarga de chispanúcleo"] = {
1256921,
1257053,
1276209,
},
["[DNT] Void Fissure - Summon Creature"] = {
1256923,
},
["Cargamento"] = {
1256924,
1256925,
},
["Ráfaga erizada"] = {
1256933,
},
["Flanqueado"] = {
1256938,
},
["Player Leap [DNT]"] = {
1256954,
},
["Arcane Leap [DNT]"] = {
1256960,
},
["¡Realiza la entrega!"] = {
1256975,
1257007,
1257051,
1257060,
1257062,
},
["[DNT] Void Fissure - Cancel Summoning Aura"] = {
1256994,
},
["¡Entrega el cajón!"] = {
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
["Artista herido"] = {
1257004,
1257096,
},
["[DNT] Riding Yak - Destination Reached"] = {
1257005,
},
["Esporas activas"] = {
1257006,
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
["Corrompiendo la madera de Luz"] = {
1257054,
},
["Conducto de chispanúcleo"] = {
1257063,
1265319,
},
["Lustre del honrado"] = {
1257066,
},
["Venom Weapons [DNT]"] = {
1257076,
},
["Oleada de chispanúcleo"] = {
1257078,
1262499,
1265332,
},
["Miasma acuciante"] = {
1257085,
1258202,
1272102,
},
["[DNT]Throw Meat"] = {
1257089,
},
["Miasma persistente"] = {
1257093,
1276611,
},
["Pulverizado"] = {
1257094,
},
["Muerte confirmada"] = {
1257095,
},
["Empty Tray [DNT]"] = {
1257098,
},
["Percepción de circuitos"] = {
1257100,
},
["Hostigando"] = {
1257107,
},
["Anguish [DNT]"] = {
1257111,
},
["Empalamiento de chispanúcleo"] = {
1257112,
1257113,
1257115,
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
["Sapotata vil"] = {
1257161,
1257163,
},
["[DNT] Update Luck Stacks"] = {
1257165,
},
["Añadir los adornos de recompensa de Adiós a las armas al almacenamiento"] = {
1257166,
},
["Reliquia hundida"] = {
1257171,
1257184,
1257185,
},
["[DNT] Summon Drust Native Female"] = {
1257173,
},
["[DNT] Summon Drust Realm Monster"] = {
1321036,
},
["[DNT] Wave Listener Aura"] = {
1257176,
},
["Cancelar quedarse un rato y escuchar"] = {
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
["Recoger criatura"] = {
1257214,
1257269,
1257270,
1282606,
1282607,
},
["Imán grande"] = {
1257217,
},
["Reventar puerta"] = {
1257218,
1257219,
},
["[DNT] Ride Magnet"] = {
1257281,
},
["[DNT] Health - UIWidget - 0"] = {
1257297,
},
["Perdición del ojo"] = {
1257341,
1262571,
},
["[DNT] Lost a Luckydo"] = {
1257300,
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
["Granadas Fundisombras"] = {
1257344,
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
["Claustro umbrío"] = {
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
["[DNT] Storm Emote"] = {
1257501,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - Toggle Furniture Stacking"] = {
1257503,
},
["Kill Credit - Pull Boss (DNT)"] = {
1257507,
},
["Combat Name Override [DNT]"] = {
1257508,
1270689,
},
["Detonación de chispanúcleo"] = {
1257512,
1257521,
1257523,
1257524,
1257525,
1265873,
1265894,
1265895,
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
["Floración del bosque"] = {
1257531,
},
["[dnt] Boss Pull Ping Player Trigger (1) (DAS)"] = {
1257532,
},
["[DNT] Petalwing Taxi Interact Cosmetics"] = {
1257534,
},
["Portal Illidari"] = {
1257547,
},
["Trampa: humo y espejos"] = {
1257549,
},
["Kill Credit: Portal Summoned (DNT)"] = {
1257550,
},
["Hablar con Li Li"] = {
1257558,
1259855,
1285459,
1285944,
1286039,
},
["Suprimido por el Vacío"] = {
1257562,
1284950,
},
["Astucia divina"] = {
1257567,
1257595,
1257601,
1257687,
1268596,
1278137,
1278138,
},
["[DNT] Clone With  Name"] = {
1257571,
},
["Minería de abundancia artesanal"] = {
1257589,
},
["Marcar promoción de Midnight"] = {
1257590,
},
["[DNT] Summon Summoner"] = {
1257591,
},
["12.0.5 Event - Prop Hunt - Player Vehicle - Finder (Seeker) - Choice"] = {
1257656,
},
["[DNT] Door VFX, Small"] = {
1257662,
},
["Mermar"] = {
1257666,
},
["Cosmetic - Beam [DNT]"] = {
1257672,
},
["[DNT] Snowroller Buff"] = {
1257683,
},
["Portador de la alegría"] = {
1257685,
},
["Perdido en la falla"] = {
1257694,
1257695,
1257696,
1258078,
},
["Ecos reavivados - Completo"] = {
1257702,
},
["Ghost Visual Spawn Spell"] = {
1257709,
1257772,
1262575,
},
["Burbuja atrayente"] = {
1257717,
1258038,
1258060,
1259626,
1260012,
1276710,
1284015,
1294159,
},
["TEST - ABUNDANCE"] = {
1257726,
},
["Monstruo de cosquilláculos"] = {
1257730,
},
["12.0.7 Event - Prop Hunt - Player Vehicle - Finder - OnEnter"] = {
1257732,
},
["[DNT] Talking Head: Major 01 - Intro"] = {
1257741,
},
["Réplica del Exodar"] = {
1288866,
},
["prueba"] = {
1257743,
},
["Observando la primera cura"] = {
1257744,
},
["Nova de chispanúcleo"] = {
1257748,
1257751,
1257754,
},
["[DNT] Non-Player Furniture - Walking"] = {
1257749,
},
["[DNT] Non-Player Furniture - NOT Walking"] = {
1257750,
},
["Herboristería artesanal"] = {
1257756,
},
["Sastrería artesanal"] = {
1257760,
},
["Alquimia artesanal"] = {
1257761,
},
["Herrería artesanal"] = {
1257762,
},
["Ingeniería artesanal"] = {
1257763,
},
["[DNT] First Time Home Entry"] = {
1257764,
},
["Juego de ingredientes - Cubrir"] = {
1257765,
},
["[DNT] First Time Home Entry Credit"] = {
1257766,
},
["Peletería de artesano"] = {
1257767,
},
["Inscripción artesanal"] = {
1257768,
},
["Joyería de artesano"] = {
1257769,
},
["[DNT]Bubble trigger"] = {
1257773,
},
["Dragonflight Catch Up Teleport (DNT)"] = {
1257778,
},
["Garfas trituradoras"] = {
1257780,
1257781,
1257782,
1265819,
1270822,
},
["Monstruosidad carnosa"] = {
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
["Desfile de Lunargenta"] = {
1257796,
},
["Trampa: esfera de Vacío"] = {
1257798,
},
["Ráfaga de llama de las Sombras"] = {
1257799,
},
["Maleficio de aislamiento"] = {
1257813,
},
["Saeta pesada"] = {
1257815,
},
["Brazier Dance, Big [DNT]"] = {
1257837,
},
["Atropello ancestral"] = {
1257839,
1257847,
1257853,
1257879,
},
["Antorcha del recuerdo"] = {
1257846,
},
["Embate necrótico"] = {
1257856,
},
["Efigie maldita"] = {
1257861,
},
["Hostile Shader [DNT]"] = {
1257865,
},
["[DNT] Choose Trap"] = {
1257866,
},
["Observando la segunda cura"] = {
1257867,
},
["Observando la tercera cura"] = {
1257868,
},
["Colocando urna"] = {
1257872,
},
["12.0 Devourer - LLS - Q03 - Credit: Urn Placement [DNT]"] = {
1257876,
},
["Semillas antiguas"] = {
1257906,
1276152,
},
["Máscara destrozada"] = {
1257882,
},
["[DNT]Self Vehicle Check"] = {
1257883,
},
["Machaque ancestral"] = {
1257895,
},
["Engendrar pesar"] = {
1257902,
},
["Drink Cover (DNT)"] = {
1257907,
},
["Reventón de carne"] = {
1257908,
1257912,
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
["Patógeno natosangre"] = {
1257927,
},
["[DNT] Gold Enemy Stun"] = {
1257934,
},
["[DNT] 12.0 Z2 - Local 08 - Q05 - Bindings Released KC"] = {
1257935,
},
["¡Un festín!"] = {
1257937,
1264415,
},
["[DNT] Gold Enemy Flying"] = {
1257938,
},
["[DNT]10 Murloc in bubble"] = {
1257939,
},
["Tormento del Vacío"] = {
1257940,
},
["Curar infección de natosangre"] = {
1257941,
},
["Toque del archimago"] = {
1257942,
1257947,
1257950,
},
["Gólem vil"] = {
1257949,
},
["Borrón"] = {
1257982,
1257983,
},
["Energía naciente"] = {
1257984,
},
["Manterrangual"] = {
1257986,
},
["Invocar águila Vilrama"] = {
1258005,
},
["Refrenar"] = {
1258006,
1258007,
1258008,
},
["[DNT] Runic Binding Visual"] = {
1258012,
},
["{DNT} Teleport to Foundation Hall"] = {
1258013,
},
["Recitando palabras"] = {
1258014,
1258051,
},
["Bendición de loa"] = {
1258017,
},
["[DNT] Accept"] = {
1258022,
},
["Lokura de kafa"] = {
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
["Asalto de enjambre"] = {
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
["Efecto visual"] = {
1258068,
1258632,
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
["[DNT] Kafanated Wyvern - Summon 02"] = {
1258069,
},
["[DNT] Kafanated Wyvern - Maintain Summons 02"] = {
1258070,
},
["Untando"] = {
1258071,
},
["Arator Teleport (DNT)"] = {
1258073,
},
["Celo del Vacío"] = {
1258074,
},
["[DNT] Wyvern Anim Replacements"] = {
1258075,
},
["Establecer valor de necesidad"] = {
1258076,
},
["[DNT] Too Kafa Krazed"] = {
1258083,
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
["Elegido de Dundun"] = {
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
["Cada palo que aguante su vela"] = {
1258120,
},
["Housing Teleport (DNT)"] = {
1258123,
1258196,
},
["Trampa elegida: Vacío"] = {
1258124,
},
["[DNT] WTF JUST END ALREADY"] = {
1258125,
},
["Trampa elegida: humo"] = {
1258126,
},
["Trampa elegida: arena"] = {
1258127,
},
["[DNT][No Visual]All Tornado despawn time"] = {
1258130,
},
["[DNT] Run Script to Pick Trap Delivery"] = {
1258132,
},
["[DNT] Send Event - Q0405 Complete"] = {
1258141,
},
["[DNT] Scale for Arator"] = {
1258143,
},
["Saw Content Tutorial (DNT)"] = {
1258144,
},
["Crítica de tres estrellas"] = {
1258145,
},
["Crítica de una estrella"] = {
1258146,
},
["Portal de pavor"] = {
1258147,
1258157,
1258167,
},
["Chakram de viento"] = {
1258152,
},
["¡Bofetón!"] = {
1258149,
},
["Dibujar círculo del ritual"] = {
1258151,
1258156,
},
["[DNT] Boss 1 RP Stalker Cosmetics"] = {
1258155,
},
["[DNT] Boss 1 RP Caster Cosmetics"] = {
1258165,
},
["Embate con salto"] = {
1258168,
1258173,
},
["Engendrar remordimiento"] = {
1258175,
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
["Engendrar sentimiento de pérdida"] = {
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
["[DNT]Boss RP Aura"] = {
1258221,
},
["Palo de maleficios Vilrama"] = {
1258230,
1258246,
},
["Otra vez no"] = {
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
["Letanía de cólera ciega a la Luz"] = {
1263721,
},
["[DNT] Overkafanated Commands"] = {
1258276,
},
["¡Hora de planear!"] = {
1258280,
},
["¡Arriba! ¡Arriba!"] = {
1258281,
},
["¡Haz un giro completo!"] = {
1258282,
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
["[DNT] Send Event - Q0203 Accepted"] = {
1258335,
},
["Acaparador"] = {
1258337,
},
["[DNT] Send Event - Q0203 Complete"] = {
1258341,
},
["Huida de Durnholde"] = {
1258342,
1260571,
},
["[DNT] Self Ping"] = {
1258348,
},
["Eliminar atrezo"] = {
1258349,
},
["Sharpen Blade [DNT]"] = {
1258350,
},
["[DNT] Bonus Event Aura - Giant Node"] = {
1258351,
1258352,
},
["Eliminar buscadores"] = {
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
["Afilando hoja"] = {
1258357,
1258405,
},
["Invocar señuelo de canto de pájaro"] = {
1258358,
},
["Iniciar a los loa"] = {
1258361,
1258363,
1258364,
1258368,
1261186,
1261188,
1261192,
},
["Trampa: canto de pájaro"] = {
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
["Volver al castillo"] = {
1258383,
},
["Infección sobrecogedora"] = {
1258385,
},
["Rana enloquecida"] = {
1258386,
1258389,
},
["Maestría: Maestro armero"] = {
1258398,
},
["Devolver libros"] = {
1258408,
1258415,
},
["Marca de Llamarada radiante"] = {
1258422,
},
["Golpe resquebrajador"] = {
1258435,
},
["Tajo de Perdición de Escarcha"] = {
1258439,
1282170,
},
["Vínculo inextinguible"] = {
1258454,
1258455,
1258456,
1258457,
1277258,
},
["Golpes de putrefacción"] = {
1258459,
1262930,
},
["Esprint desgarbado"] = {
1258473,
},
["Teletransporte al Punto de la Fundadora"] = {
1258476,
},
["Teletransporte a Costas del Ventajo"] = {
1258484,
},
["[dnt] Channel: Shadowlava Beam to Target"] = {
1258491,
},
["Hold Barrel [DNT]"] = {
1258492,
1258497,
},
["Siguiente silbido"] = {
1258493,
1258566,
},
["Barril"] = {
1258500,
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
["[DNT] Bloody Explosion"] = {
1258524,
1318456,
},
["Cancelar Primeros auxilios"] = {
1258532,
},
["Entrar en el modo historia de la banda Aguja del Vacío"] = {
1258536,
},
["Invocar vermis"] = {
1258537,
1258538,
},
["[DNT] Channel: Infuse Area With Shadow"] = {
1258542,
},
["Joyas preciosas"] = {
1258544,
},
["[dnt] Channel: Shadow Beam to Target"] = {
1258553,
},
["Ataque sorpresa"] = {
1258556,
},
["Do Not use Test"] = {
1258557,
},
["[DNT] Zoom Camera"] = {
1258568,
},
["[DNT] Vehicle Ping Test"] = {
1258584,
},
["Campo de restricción"] = {
1258595,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Current Target"] = {
1258600,
},
["¡Matanza!"] = {
1258601,
},
["[dnt] Channel Aura on Self: Hold Elaborate Shadow"] = {
1258607,
},
["Repulsión contundente"] = {
1258613,
1292135,
1320887,
},
["[PH] Attacker Aura - Heating Up - Tree A"] = {
1258615,
},
["¡Muy gruñón!"] = {
1258618,
1282633,
},
["Zarcillos trituradores"] = {
1258639,
1258649,
1258663,
1258789,
},
["Remolinos turbulentos"] = {
1258668,
1258669,
1258671,
1258673,
1258676,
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
["Estallido de sanguijuelas"] = {
1258750,
},
["[DNT] Channel: Draw Shadow Missiles from Target"] = {
1258765,
},
["Lanzacalabazas"] = {
1258778,
1258782,
},
["[DNT] Maintain Anais Summon"] = {
1258790,
},
["[DNT] Summon Anais"] = {
1258792,
},
["Muro de olores"] = {
1258794,
},
["Embate tricéfalo"] = {
1258797,
1258799,
1264248,
1264249,
1300706,
1300707,
},
["Aprender facultad de combate"] = {
1258800,
1258801,
},
["Pirotigma ritual"] = {
1258813,
1262421,
},
["[DNT] Reevaluate Treasure Hunt Criteria"] = {
1258807,
},
["Machaque descomunal"] = {
1258808,
1258809,
},
["Pingüinos emperadores gemelos"] = {
1258810,
1258811,
},
["Inscripción del Vacío"] = {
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
["Hojas implacables"] = {
1258831,
1258833,
},
["[dnt] Death Ping - 30m (DAS)"] = {
1258841,
},
["[DNT] Flag Intro"] = {
1258848,
},
["[DNT][No visual]Tidepiercer's Rush"] = {
1258857,
},
["Aceptación"] = {
1258861,
},
["[DNT] Ping Tap List"] = {
1258868,
},
["[DNT] Hold Head"] = {
1258879,
},
["Frenado necrótico"] = {
1258884,
},
["Tenacidad de Teldrassil"] = {
1258885,
},
["Sagacidad de Nordrassil"] = {
1258886,
},
["Presteza de Amirdrassil"] = {
1258887,
},
["Fuerza de Shaladrassil"] = {
1258890,
},
["[DNT] Conversation event"] = {
1258898,
1283914,
1283915,
1283916,
1283917,
},
["Colapso tectónico"] = {
1258899,
},
["Reparado"] = {
1258900,
},
["Atracción de la muerte"] = {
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
["Transición de fase P2 -> P3"] = {
1258965,
},
["Agresividad concentrada"] = {
1258967,
1258972,
1272261,
1290575,
1290576,
},
["Cosmetic - ChannelCastOmni Breakable (10.x)"] = {
1258991,
},
["[dnt] Send Missiles at Target - Void Cosmic - WIP - Channeled"] = {
1258993,
},
["Agarre en picado"] = {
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
["Flagelo de raptor"] = {
1259003,
1259017,
1259019,
1262293,
1262343,
},
["[DNT] Test Spires of Ascension"] = {
1259022,
},
["Invocación de falla"] = {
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
["Trampa: muerte de canto de pájaro"] = {
1259031,
},
["[DNT] Auto Attack Anim"] = {
1259032,
},
["Arco infernal"] = {
1259047,
},
["Favorecido por Kulzi"] = {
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
["¡Zurra de Zed!"] = {
1259087,
1259088,
},
["Rito de agonía"] = {
1259102,
},
["Envolturas de locura cósmica"] = {
1263475,
},
["[DNT] Replace Auto Attack"] = {
1259108,
},
["Embate fisurador"] = {
1259111,
1259112,
1259115,
},
["[DNT]Player Update Interaction"] = {
1259114,
},
["[DNT] Alnsight Cosmetic Alpha"] = {
1259121,
},
["Golpe partehuesos"] = {
1259122,
},
["Start Tailoring Missile [DNT]"] = {
1259123,
},
["¡Entrega de regalo!"] = {
1259131,
},
["Sacar de la puerta"] = {
1259140,
},
["El último núcleo"] = {
1259144,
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
["Gambito de agente de desafíos"] = {
1259156,
},
["Envolviendo un regalo alegre"] = {
1259157,
},
["[DNT] Challenge Cancel"] = {
1259159,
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
["\"Cabezazo\" de ogro"] = {
1259180,
},
["Haranir - Raza aliada - Sin montura"] = {
1259181,
},
["Destroy Envelope (DNT)"] = {
1259191,
},
["Cama nido dracónica"] = {
1259195,
},
["Efecto de portal: Ciudad de Lunargenta"] = {
1259201,
},
["[DNT] Fatal Strike - Knockback"] = {
1259203,
},
["Transición de fase P4: estado fallido"] = {
1259204,
},
["Oleada de zedling"] = {
1259206,
},
["Vadeo de fase"] = {
1259207,
},
["Highlight Whirling Surge (DNT)"] = {
1259208,
},
["Reanimación vil"] = {
1259209,
},
["Golpe fingido"] = {
1259210,
},
["Invocar orbes Sagrados"] = {
1259211,
},
["Highlight Surge Forward (DNT)"] = {
1259214,
},
["Highlight Skyward Ascent (DNT)"] = {
1259215,
},
["[DNT] Fatal Strike - Jump Charge"] = {
1259217,
},
["[DNT] Fatal Strike - Jump Charge 02"] = {
1259219,
},
["Recuperar cabezas de gnarldin"] = {
1259222,
},
["Guardia glacial"] = {
1259223,
},
["Generic - No Healing Passive"] = {
1259224,
},
["Guardia concentrada"] = {
1259226,
1259254,
1259256,
1259279,
1259288,
},
["Poder arrebatado"] = {
1259230,
},
["Tienda de mercado de Valdrakken"] = {
1259233,
},
["Alfombra circular dracónica"] = {
1259247,
},
["Acceder a fase B"] = {
1259248,
},
["En la fase B"] = {
1259249,
},
["[dnt] Boss Pull Ping AoE Ping (DAS)"] = {
1259250,
},
["En la fase C"] = {
1259258,
},
["Acceder a la fase C"] = {
1259259,
},
["Heridas ulceradas de Vacío"] = {
1259260,
1259402,
},
["En la fase D"] = {
1259261,
},
["Acceder a la fase D"] = {
1259262,
},
["Punto débil sin protección"] = {
1259278,
},
["Portal to the Isle of Thunder [DNT]"] = {
1259281,
},
["[DNT] Grant Item"] = {
1259282,
1299787,
},
["Terror del alma-mundo"] = {
1259283,
},
["Wind Cast [DNT]"] = {
1259285,
},
["Recuperación lenta"] = {
1259287,
},
["[DNT]Vehicle Tracking Aura"] = {
1259295,
1259296,
},
["Orbes de medianoche"] = {
1259298,
},
["Tentación de caminafallas"] = {
1259317,
},
["Zona celestial"] = {
1259329,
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
["Rocamusgo grande"] = {
1259363,
1259366,
1266200,
},
["Trono dorado de Valdrakken"] = {
1259369,
},
["[DNT] Transform: Knight Anais"] = {
1259383,
},
["Cerca de Valdrakken"] = {
1259384,
},
["Poste de cerca de Valdrakken"] = {
1259386,
},
["Telescopio de Thaldraszus"] = {
1259404,
},
["Trozos de cristal"] = {
1259409,
},
["Añadiendo pedazo"] = {
1259415,
},
["Asfixia en espiral"] = {
1259418,
1259419,
1259425,
1259426,
},
["[DNT] TESTER SPELL"] = {
1259420,
},
["Literatura del Vuelo Azul"] = {
1259422,
},
["Rostro de escarcha"] = {
1259424,
},
["Montón de bienes robados"] = {
1259427,
},
["Literatura del Vuelo Rojo"] = {
1259429,
},
["Literatura del Vuelo Verde"] = {
1259433,
},
["[DNT] Create Icy Patch"] = {
1259437,
},
["Barril con franjas de Valdrakken"] = {
1259441,
},
["Cortando en pedazos"] = {
1259446,
},
["Pasar del té"] = {
1259447,
},
["[DNT] Sense Callum"] = {
1259450,
},
["Cajón de almacenamiento de Valdrakken"] = {
1259451,
},
["Víctima con salud baja"] = {
1259453,
},
["Pista de hielo"] = {
1259456,
},
["Buscar la oportunidad"] = {
1259457,
},
["Mobiliario"] = {
1259458,
},
["Cajón de almacenamiento de Valdrakken largo"] = {
1259461,
},
["[DNT] Imperia Teleport Away"] = {
1259463,
},
["[DNT] Transform: Void Teleport"] = {
1259464,
},
["Subidón intensificado"] = {
1259465,
},
["Trampa desarmada"] = {
1259467,
},
["[DNT] Mail Countdown"] = {
1259470,
},
["Ruego de fragmento de cielo"] = {
1259475,
1259476,
},
["Respuesta rápida"] = {
1259480,
},
["Dados de hueso de dragón"] = {
1259481,
},
["Zona helada"] = {
1259488,
},
["[PH] Summon Attacker Red (Ice)"] = {
1259490,
},
["Acero titilante"] = {
1259492,
1259493,
},
["Duelista experto"] = {
1259498,
},
["Violencia creciente"] = {
1259499,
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
["Libro de hechizos"] = {
1259550,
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
["Caza de atrezo - Conseguir mobiliario - [Lámpara de cristal]"] = {
1259568,
},
["Caza de atrezo - Conseguir mobiliario - [Olla de cocina]"] = {
1259569,
},
["Caza de atrezo - Conseguir mobiliario - [Caja de herramientas vacía]"] = {
1259570,
},
["Persecución letal"] = {
1259612,
1259613,
1259614,
},
["Expansión Cósmica"] = {
1259616,
1260022,
1260023,
1260075,
},
["Protección atiborrada"] = {
1259620,
},
["Vara de entrenamiento de Polimorfia"] = {
1259625,
},
["[DNT]Bubble of Reclamation"] = {
1259627,
1259628,
1259629,
1261308,
},
["Señor de la Plaga Tyrannus"] = {
1259634,
},
["Cautivo huido"] = {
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
["Tormentas de almas"] = {
1259651,
1259661,
1259663,
},
["Asado real imposible"] = {
1259654,
},
["Filete thalassiano"] = {
1259655,
},
["Tina de los Manantiales del Peñascal"] = {
1259673,
},
["Banco atornillado oxidado"] = {
1259675,
},
["Cofre de almacenamiento con ruedas trituradoras"] = {
1259681,
},
["Vacío arremolinado"] = {
1259685,
},
["Réplica de cápsula de estasis de máquina del despertar"] = {
1259690,
},
["Entrando en la realidad"] = {
1259711,
},
["Aplique colgante de Dornogal"] = {
1259715,
},
["Play RTC: Ch 1 Q08 Zul'jarra Brings Down the Wind (DNT)"] = {
1259717,
},
["Balista bendita por el sol"] = {
1259720,
},
["Fila de luces goblins ostentosas"] = {
1259724,
},
["Pasando el rato con Ani"] = {
1259760,
1259763,
},
["Llegar a la catarata con Ani"] = {
1259770,
},
["Réplica de cápsula de taladro de los Yermos Ruinosos"] = {
1259778,
},
["Contenedores de mercado de las Tierras de la Forja"] = {
1259784,
},
["Montar caballo de arenero"] = {
1259787,
},
["Doblegar escudo"] = {
1259788,
},
["Árbol quemado"] = {
1259793,
},
["Estantería de Dornogal"] = {
1259796,
},
["[DNT] Rally the Shadowguard"] = {
1259798,
1259800,
},
["Cofre de almacenamiento del Lagar"] = {
1259805,
},
["Periodic Attack (DNT)"] = {
1259806,
},
["Preparación de pruebas del acto 1"] = {
1259808,
},
["[DNT] Tree - Alive"] = {
1259809,
},
["Frenesí tocado por Aln"] = {
1259814,
1259819,
},
["Mesa del Foldefrey"] = {
1259818,
},
["Tierra perturbada"] = {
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
["Semillas de destrucción"] = {
1259838,
},
["Simulación plateada"] = {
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
["Tambores de ritual"] = {
1259882,
1262900,
},
["Zumo de ciruela espinosa"] = {
1259899,
1259926,
},
["[DNT] Teleport to Zuldazar"] = {
1259916,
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
["Flauta kaldorei"] = {
1259933,
1259934,
},
["Arcanocristal inestable"] = {
1259935,
},
["Inicio del modo desafío"] = {
1259952,
},
["Acrobacias Arcanas"] = {
1259978,
},
["[DNT] Air Control"] = {
1259982,
},
["Trigger Wrathion (DNT)"] = {
1259996,
},
["Cerca algariana"] = {
1260005,
},
["Conversación sobre cocina con Ani"] = {
1260006,
},
["[DNT]Fortune's Waving Cat Expired"] = {
1260009,
},
["Prop Hunt - Player Aura - Player - Detect Hider (Practice)"] = {
1260011,
},
["Haces umbríos"] = {
1260204,
},
["Cheer Ani On EAB - [DNT]"] = {
1260016,
},
["Animar a Ani"] = {
1260017,
},
["Persecución más presta"] = {
1260021,
},
["[DNT][No Visual]Cancel Aura"] = {
1260025,
},
["[DNT] Personal Phase Aura - Mor'duun Fight"] = {
1260032,
},
["Poste de cerca algariano"] = {
1260044,
},
["[DNT] Level 80 Skip"] = {
1260045,
},
["Rugido primordial"] = {
1260046,
1260052,
},
["[DNT] Coiling Suffication - Blocker"] = {
1260047,
},
["[DNT] Stay Awhile Aura"] = {
1260049,
1277522,
1277524,
},
["[DNT] Phase 1 Skip"] = {
1260051,
},
["Ani Jump [DNT]"] = {
1260056,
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
["Flor protegida por la Luz"] = {
1260084,
1260195,
},
["[DNT]Tidepiercer's Rush"] = {
1260085,
},
["[DNT] Netherstorm Horde Barrel"] = {
1260087,
},
["Cataclismo de falla"] = {
1260088,
1260247,
1263843,
},
["[DNT] Caught Creature - Cosmetic Aura"] = {
1260090,
1294678,
},
["Ventana ocre octagonal"] = {
1260096,
},
["[DNT] Event Delay Push"] = {
1260098,
1260099,
},
["Candelabros de Gundargaz"] = {
1260172,
},
["Potenciación inestable"] = {
1260173,
},
["[DNT] Drink Potion"] = {
1260211,
1260232,
1265375,
},
["Alfombra enmarcada de Dornogal"] = {
1260215,
},
["[DNT] Air Control - Brake"] = {
1260231,
},
["Versatilidad de belicista"] = {
1260237,
},
["Recuperando abalorio"] = {
1260239,
},
["Recuperando fuerza"] = {
1260245,
1260302,
},
["Distinción de belicista"] = {
1260249,
},
["Medidor de respiración - Reducir"] = {
1260252,
1293688,
},
["Medidor de respiración - Aumentar"] = {
1260253,
},
["Libro de sangre de los Descoronados"] = {
1260257,
1260258,
},
["Cenizas de inspiración"] = {
1260272,
},
["Tromba Cósmica"] = {
1263614,
},
["Forzando"] = {
1260304,
},
["Experimentar historia como trol"] = {
1260305,
1261150,
1281859,
1281860,
},
["Tirachinas"] = {
1260309,
1260487,
1260575,
},
["Enviar manacita"] = {
1260310,
},
["Enviar vantacita"] = {
1260311,
},
["Dummy - Consume Reagents [DNT]"] = {
1260314,
1260496,
},
["Demasiado pesado para patearlo"] = {
1260315,
},
["¡Estira el elástico!"] = {
1260317,
1260318,
1260486,
1260570,
},
["Asiento puf de Minahonda"] = {
1260326,
},
["Alfombra de piel de zhebra"] = {
1260328,
},
["[DNT] Boss Corpse Phase Shift"] = {
1260329,
},
["Bandeja de frutaflor de Valdrakken"] = {
1260331,
},
["[DNT] Netherstorm Horde Wagon"] = {
1260332,
},
["Bandeja de costillas de brúfalo"] = {
1260333,
},
["Plato de fideos con menta y caramelo"] = {
1260334,
},
["[DNT] Air Control - Forward Nudge"] = {
1260336,
},
["Bandeja de langosta al estilo de Boralus"] = {
1260337,
},
["Recalibrador atómico desactivado"] = {
1260349,
},
["Megabobina Tesla gnómica"] = {
1260352,
},
["[DNT] Cancel sit in bench vehicle"] = {
1260357,
},
["Bocanada de aire"] = {
1260398,
},
["Pulmones llenos"] = {
1260411,
},
["Sol artificial en miniatura de Mecandria"] = {
1260425,
},
["¡A la superficie!"] = {
1260426,
},
["Tajo dimensional"] = {
1260427,
1260482,
1260506,
1260513,
},
["[DNT] Ritual Teleport - Interact"] = {
1260428,
},
["Exacción divina"] = {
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
["Alfombra roja de Dazar'alor"] = {
1260458,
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
["Tapiz Zanchuli"] = {
1260475,
},
["Aceptar el regalo"] = {
1260476,
},
["Regresomática de Umbric"] = {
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
["Tambor ritual Zandalari"] = {
1260485,
},
["Squishable Stompable Aura [DNT]"] = {
1260489,
},
["Lámpara de cráneo de fuego Zandalari"] = {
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
["Mascara pequeña de Bwonsamdi, loa de las tumbas"] = {
1260501,
},
["Poste de cerca de Zuldazar"] = {
1260508,
},
["[DNT] Teleport to Durnholde"] = {
1260521,
},
["[DNT]Wind Orb Controller"] = {
1260563,
},
["Cerca de Zuldazar"] = {
1260564,
},
["Viento succionador"] = {
1260569,
1260572,
1260594,
},
["Mesa Zandalari dorada"] = {
1260577,
},
["[DNT] Talking Head: Scenario C1 S4"] = {
1260580,
},
["[DNT]Show Energy"] = {
1260582,
},
["Barril de Boralus"] = {
1260583,
},
["Arañazo de gato"] = {
1260589,
},
["Pluma radiante"] = {
1260615,
},
["Cajón de transporte de los Valiente"] = {
1260593,
},
["Estante de Boralus"] = {
1260596,
},
["¡Entrega nevada!"] = {
1260598,
},
["[DNT] Leona Returns"] = {
1260613,
},
["Andanada Piroarcana"] = {
1260616,
},
["Aplazar elevado"] = {
1260619,
},
["Desbloqueando consola..."] = {
1260622,
},
["[DNT] Set Worldstate value"] = {
1260623,
},
["Aterraescama salpicada de penumbra"] = {
1263141,
1263332,
},
["[DNT]Wind Gauntlet Off Visual Spell"] = {
1260629,
},
["Prontitud Vilrama"] = {
1260631,
},
["Impulso totémico"] = {
1260644,
},
["Aura de repulsión de pateo a gnomos"] = {
1260646,
},
["Gnome Punter Knockback Aura 01"] = {
1260649,
},
["[DNT] Teleport to MyPoint"] = {
1260658,
},
["[DNT] Gnome Punter Knockback Aura 02 - Knockback"] = {
1260662,
},
["[DNT] Holiday Pole Visual"] = {
1260665,
},
["Creando la bola de nieve perfecta"] = {
1260672,
},
["Pirocosmos"] = {
1260673,
},
["Xal'atath"] = {
1260687,
},
["Picadora de Brennadam"] = {
1260691,
},
["Estufa de Canto Tormenta"] = {
1260692,
},
["Cerca de Suramar"] = {
1260693,
},
["[DNT] Ritual Circle Drawing - 01"] = {
1260694,
},
["Poste de cerca de Suramar"] = {
1260695,
},
["[DNT] Ritual Circle Drawing 01"] = {
1260696,
},
["[DNT] Portal Bunny Cosmetic"] = {
1260697,
},
["Olla de sopa tauren"] = {
1260698,
},
["Pasando al otro lado"] = {
1260699,
},
["Celda de contención de Suramar"] = {
1260700,
},
["Espíritu ren'dorei"] = {
1260702,
},
["(DNT) Summon Valeera For 10 Seconds"] = {
1260703,
},
["Cofre de almacenamiento tauren"] = {
1260704,
},
["[DNT] Shadow Chisel"] = {
1260706,
},
["[DNT] Q02ab Accepted"] = {
1260708,
},
["Mesa cuadrada de Suramar cubierta"] = {
1260711,
},
["[DNT] DEV - 12.0 Z2 Campaign NOT Complete"] = {
1260717,
},
["Mesa de joyero Nocheterna"] = {
1260719,
},
["Disparo del Vacío"] = {
1260724,
},
["Cajón de almacenamiento de Suramar"] = {
1260730,
},
["Cómoda de Suramar"] = {
1260737,
},
["[DNT] Jump Charge, Shadow"] = {
1260739,
},
["[DNT] Jump Charge, Orin"] = {
1260740,
},
["[DNT] Teleport to Deepholme"] = {
1260749,
},
["Malos sueños"] = {
1260751,
},
["Niño haranir"] = {
1260756,
},
["Ventana de Suramar ensombrecida"] = {
1260757,
},
["Niño haranir - Cancelar aura"] = {
1260759,
},
["Cerca de cuero tauren"] = {
1260762,
},
["[DNT] Scene Blocker"] = {
1260764,
},
["Poste de cerca tauren"] = {
1260765,
},
["Dibujando runas"] = {
1260767,
},
["[DNT] Void Rift Opens"] = {
1260768,
},
["Tienda abierta shal'dorei"] = {
1260769,
},
["Random Choice - Hard [DNT]"] = {
1260772,
},
["Random Choice - Nightmare [DNT]"] = {
1260773,
},
["Alfombra circular shal'dorei"] = {
1260774,
},
["Slingshot - Generic"] = {
1260775,
},
["Serrado de acechador"] = {
1260776,
},
["[DNT] Cosmetic - Fake Combat"] = {
1260782,
1260791,
1260804,
1260807,
1260817,
},
["RPE - Return (DNT)"] = {
1260794,
},
["Ojos del centinela"] = {
1260810,
},
["[DNT] Void Swirls and Precast Hand"] = {
1260812,
},
["[DNT] Remove Item - A Tattered Ball"] = {
1260822,
},
["Trampa: esfera de Vacío [original]"] = {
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
["Lluvia abisal"] = {
1260837,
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
["Pistola invernal extrema"] = {
1262048,
},
["[DNT] Cosmetic - Mor'duun Dies"] = {
1260872,
1260885,
1285192,
},
["Prop Hunt Power Up Visual: Speed"] = {
1260873,
},
["Catalizador primigenio"] = {
1260874,
1260880,
},
["[DNT] Teleport to Echo Isles"] = {
1260921,
},
["Summon Add 04"] = {
1260982,
1260983,
},
["[DNT] Name and Ranged Weapon Override: Ferocious Pitfighter"] = {
1260986,
},
["[DNT] Infused"] = {
1260989,
},
["Beneficio teratológico"] = {
1261009,
},
["Beneficio de Salhadaar"] = {
1261010,
},
["Abanico de espinas"] = {
1261011,
1261015,
},
["Transición de fase: ninguna"] = {
1261012,
1295074,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Untripped (Hufton)"] = {
1261020,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Tripped (Hufton)"] = {
1261021,
},
["Bash Tree (DNT)"] = {
1261024,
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
["[DNT] Remove Item - A Lost Hunting Knife"] = {
1261037,
},
["Curiosidad extraviada"] = {
1261039,
},
["Cazador haranir"] = {
1261041,
},
["Cazador haranir - Cancelar aura"] = {
1261042,
},
["Adoración incondicional"] = {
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
["Eficiencia"] = {
1261047,
},
["Solo estoy calentando"] = {
1261048,
},
["Golpes amplios"] = {
1261049,
},
["Impulso poderoso"] = {
1261050,
},
["Filo táctico"] = {
1261051,
1261185,
},
["[DNT] Ramparts are Vulnerable Scene"] = {
1261055,
1284939,
},
["Combo aplastante"] = {
1261056,
1261189,
},
["Debilítalos"] = {
1261061,
1261220,
},
["Loacito"] = {
1261072,
1276972,
},
["Códice alquímico de los Descoronados"] = {
1261073,
1261074,
},
["Manual de subterfugios de los Descoronados"] = {
1261076,
1261077,
},
["Etheric Victory [DNT]"] = {
1261078,
},
["Astillas imbuidas"] = {
1261080,
},
["Enfoque perfeccionado"] = {
1261082,
},
["Anciano haranir"] = {
1261095,
},
["Familiar armonizado"] = {
1261106,
},
["Anciano haranir - Cancelar aura"] = {
1261121,
},
["[DNT] Remove Item - A Rolled-Up Pillow"] = {
1261152,
},
["[DNT] Gift of the Cycle - Treasure Tracking"] = {
1261157,
},
["Gran teletransporte"] = {
1261162,
},
["Transformar acechador"] = {
1261167,
},
["[DNT] Challenge 02 Visual"] = {
1261170,
},
["Piernas pegajosas"] = {
1261184,
},
["[DNT] Cancel Scenes"] = {
1261187,
},
["Bocarda"] = {
1261193,
1261215,
},
["Orbes de medianoche - En raza"] = {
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
["Cartuchos de fuego salvaje"] = {
1261229,
},
["Matraz de alquimista pandaren"] = {
1261233,
},
["Chimenea pandaren"] = {
1261234,
},
["Blandón de señales pandaren"] = {
1261235,
},
["Olla de El Alcor"] = {
1261236,
},
["Farolillos de papel colgantes"] = {
1261237,
},
["Mesa de madera pandaren"] = {
1261238,
},
["Mesa cuadrada pandaren"] = {
1261239,
},
["Banco de viajero afortunado"] = {
1261240,
},
["Estantería de eremita"] = {
1261241,
},
["Fuente de dragón del Templo de Jade"] = {
1261242,
},
["Muro de piedra pandaren"] = {
1261243,
},
["Poste de piedra pandaren"] = {
1261244,
},
["Tienda del Pico Serenidad"] = {
1261245,
},
["Cama de sabio pandaren"] = {
1261248,
},
["Alfombra de meandro pandaren"] = {
1261250,
},
["Caldera gilneana"] = {
1261255,
},
["Horqueta gilneana"] = {
1261256,
},
["Resuelveproblemas gilneano"] = {
1261258,
},
["Mesa de madera gilneana"] = {
1261259,
},
["Liturgia oscura"] = {
1261260,
},
["Soplando fuelles"] = {
1261261,
},
["[DNT] Sideras Name Replace"] = {
1261263,
},
["Mecedora gilneana"] = {
1261278,
},
["[dnt] Kifaan Uses Tracking Device"] = {
1261285,
},
["Estante de muro gilneano"] = {
1261288,
},
["[DNT]Add 1 murloc to bubble"] = {
1261290,
},
["[DNT] Shadow Chisel Impact"] = {
1261297,
},
["Aplique humeante"] = {
1261305,
},
["Esporas apresadoras"] = {
1261309,
},
["[DNT] Name Override: Mischievous Shadow"] = {
1261311,
},
["Gargelus"] = {
1261312,
},
["Tienda de expedición de Mechasur"] = {
1261317,
},
["[DNT] Orin Phase Shift"] = {
1261318,
},
["Otorgar mandato de muerte sacra"] = {
1261321,
},
["Yunque rúnico de Dalaran"] = {
1261327,
},
["[DNT]  Teleport - Red Visual"] = {
1261328,
},
["Holoestrado draenei"] = {
1261331,
},
["Portal cósmico"] = {
1261339,
},
["Holosenda draenei"] = {
1261340,
},
["Estandarte de los exiliados bronce"] = {
1261347,
},
["Forbidden Reach Endeavor [DNT]"] = {
1261354,
},
["Forja de cristal draenei"] = {
1261359,
},
["[DNT] Challenge 03 Slow"] = {
1261365,
},
["Eversong Woods Endeavor [DNT]"] = {
1261380,
},
["Yunque de herrero draenei"] = {
1261383,
},
["[DNT] xxSummon Square Area"] = {
1261394,
},
["Kun Lai Endeavor [DNT]"] = {
1261410,
},
["Mareo de teletransporte"] = {
1261411,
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
["Salva de flor de Luz"] = {
1262705,
1262715,
1262716,
1262718,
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
["Buen estofado"] = {
1261445,
},
["[DNT]  Teleport - Purple Visual"] = {
1261447,
},
["Recolectando uvas"] = {
1261453,
},
["[DNT] RP Approach - Clone Attack"] = {
1261454,
1261472,
},
["Área"] = {
1261461,
1261462,
},
["[DNT] Summon Leona Q02"] = {
1261463,
1261464,
},
["Poción negra tapada"] = {
1261495,
},
["[DNT] Channeling Ritual"] = {
1261496,
},
["Aplique de Forjatiniebla"] = {
1261497,
},
["Emblema de acero de Forjaz"] = {
1261499,
},
["Hoguera hueca de Tirisfal"] = {
1261501,
},
["Cama a vapor gnómica"] = {
1261504,
},
["Sierra de mesa Hierro Negro"] = {
1261509,
},
["Phased (DNT)"] = {
1261512,
},
["[DNT] Clean Up Corpses"] = {
1261519,
},
["Justicia Amani"] = {
1261520,
1261522,
},
["Race Completed [DNT]"] = {
1261521,
},
["Enjuiciador de la Luz"] = {
1261525,
},
["[DNT] Race Completed"] = {
1261526,
},
["Phase- Never (DNT)"] = {
1261534,
},
["Rompemenas"] = {
1261540,
1261546,
1261966,
1275695,
1277170,
1278276,
},
["Tapa de ataúd de Rémol"] = {
1261549,
},
["Set Health 10% (DNT)"] = {
1261556,
},
["Luz de Moira"] = {
1261563,
},
["Eclipses ascendentes"] = {
1261564,
1261565,
1261566,
},
["Ataúd de Rémol"] = {
1261572,
},
["[DNT] Teleport - Creature VFX"] = {
1261574,
},
["Convo Start (DNT)"] = {
1261578,
},
["Estantería de Kharanos"] = {
1261587,
},
["Respiración de final rápido"] = {
1261589,
},
["Mesa de madera de Forjaz"] = {
1261644,
},
["[DNT] Bubble Cosmetic"] = {
1261649,
},
["Sombrasegado"] = {
1261655,
},
["Candelabro de Forjaz"] = {
1261659,
},
["Hacer cola para el lugar de ritual: Reposo del Portavoz"] = {
1261662,
},
["Invocar sierpe de viento"] = {
1261666,
},
["Poste de luz Roca Negra"] = {
1261667,
},
["Salir del lugar de ritual"] = {
1261669,
1265465,
1272259,
1290794,
},
["Alfombra de piel de oso de Loch Modan"] = {
1261672,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1261675,
},
["[DNT] Lasher Spawn Buff Lockout"] = {
1261678,
},
["Tithe"] = {
1261682,
1333161,
1333164,
1333172,
},
["[DNT] Infinite Knowledge"] = {
1261683,
},
["[DNT] Interact - Witherbark Boat"] = {
1261685,
},
["[DNT] Teleport Sickness Error Message"] = {
1261686,
},
["Alfombra del Alto de los Ancestros"] = {
1261688,
},
["Paseando en barco"] = {
1261791,
1261792,
},
["Desenrollar"] = {
1261693,
},
["[DNT] Maintain Summon Rope Drop"] = {
1261694,
},
["Estandarte del Distrito de los Enanos"] = {
1261695,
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
["Renombre con la Corte de Lunargenta"] = {
1261718,
},
["Añadir al yunque"] = {
1261721,
1266380,
1266399,
1266412,
},
["[DNT] Take Shortcut pt 1"] = {
1261725,
},
["[DNT] Take Shortcut pt 2"] = {
1261728,
},
["[DNT] Ring Area Trigger"] = {
1261730,
},
["[DNT] Take Shortcut pt 3"] = {
1261761,
},
["Teletransporte necrótico"] = {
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
["Punta de hoja de porcelana"] = {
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
["Iniciar Zul'Aman"] = {
1261798,
},
["[DNT] Event Boundary - Cancel All"] = {
1261801,
1284942,
},
["Ventaja de altura"] = {
1261802,
},
["Near Delve [DNT]"] = {
1261805,
},
["[DNT] Void Orb - Ground Effect - Spawning  (JTL)"] = {
1261814,
},
["Arma de fuego fantasmal"] = {
1261815,
1263765,
1263846,
},
["Serrado"] = {
1261833,
},
["OnLunkerr Handler (Harpooned!) [DNT]"] = {
1261835,
},
["Iniciar Harandar"] = {
1261841,
},
["Iniciar Tormenta del Vacío"] = {
1261842,
},
["Pisotón criogénico"] = {
1261847,
},
["Conjure Refreshment - COSMETIC ONLY [DNT]"] = {
1261862,
},
["Ojohalcón de errante"] = {
1261866,
1262336,
1262337,
1262338,
1262339,
},
["Matraz de alquimista nerubiano"] = {
1261878,
},
["Activar defensa"] = {
1261879,
1261880,
1261881,
},
["Botella con elixir de dragón"] = {
1261882,
},
["Estabilizando singularidad"] = {
1261883,
1262599,
},
["[DNT] Stabilize Singularity"] = {
1261884,
1261886,
1261887,
1262608,
},
["Jarrón verdeante de Valdrakken"] = {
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
["Caldera colgante de Valdrakken"] = {
1261892,
},
["Ojolince de contrabandista"] = {
1261893,
1262294,
1262295,
1262298,
1262299,
},
["Balarrápidas envenenadas"] = {
1261895,
},
["Blandón de señales de Reposo Alado"] = {
1261896,
},
["[DNT] Maella Attack"] = {
1261897,
},
["Armas malditas"] = {
1261898,
1261917,
1261928,
1261956,
1261957,
1261959,
1261963,
1278258,
},
["Ayuda de artefacto"] = {
1261900,
},
["Zonas de la Tormenta del Vacío"] = {
1261902,
},
["[DNT] Flight Ring Visual Only"] = {
1261904,
1264112,
},
["Hoja del Vacío devorador"] = {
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
["Comenzar a mezclar ingredientes"] = {
1261910,
},
["[DNT] Ethereal Gate Attachment (inactive)"] = {
1261912,
},
["Balaexplosivas equilibradas"] = {
1261913,
},
["Grimorio de los cinco Vuelos"] = {
1261919,
},
["Entrando en el Espacio Desvinculado"] = {
1261920,
},
["[DNT] Stabilizing Singularity"] = {
1261922,
1261925,
1262601,
},
["[DNT] Ethereal Gate Attachment (active)"] = {
1261926,
},
["[DNT] Player Clone Mod Phase"] = {
1261927,
},
["Cuenco de escriba dracónico"] = {
1261933,
},
["Tapiz de los cinco Vuelos"] = {
1261940,
},
["[DNT] Kill Credit - Item Proxy"] = {
1261942,
},
["Desviando energía"] = {
1261944,
},
["B0P, conservador de bums"] = {
1261945,
1262512,
},
["Invocar descarga"] = {
1262702,
},
["Bellota de ánima protegida por un velo"] = {
1261958,
},
["[DNT] Teleport Reset Treasure"] = {
1261960,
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
["Falla aplastante"] = {
1261986,
1261987,
},
["Velas de pecamigrasa"] = {
1261972,
},
["Derribado por pescado"] = {
1261974,
},
["[DNT] Phase Dive Bunny Area Trigger"] = {
1261975,
},
["[DNT] Snowroller Table Visual"] = {
1261978,
},
["Cáliz con joyas venthyr"] = {
1261980,
},
["Poza de meditación de aspirante"] = {
1261982,
},
["[DNT][No visual]Bubble pull bubble"] = {
1261989,
},
["Lanzar pétalo de sangre"] = {
1261991,
},
["Botella de ánimas venthyr"] = {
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
["Lámpara embotellada de Boralus"] = {
1262005,
},
["[DNT]Bubble pull bubble"] = {
1262006,
},
["[DNT] Fear - Periodic"] = {
1262009,
},
["[DNT] Cheerbringer Table Visual"] = {
1262012,
},
["Leña al fuego"] = {
1262017,
1262035,
},
["Golpes colosales"] = {
1262020,
1262053,
1262195,
1262197,
},
["[DNT] Anguish Nova"] = {
1262021,
},
["Sobrecarga glacial"] = {
1262098,
1275801,
1275809,
1275816,
1283835,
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
["¡Entrega de pistola!"] = {
1262038,
},
["[DNT] Blaster Power Up"] = {
1262047,
},
["[DNT][No visual]Murloc cancel all aura"] = {
1262052,
},
["Generic Run around and despawn Spell[DNT]"] = {
1262058,
},
["[DNT] Blaster Table Visual"] = {
1262061,
},
["Ke'tan"] = {
1262066,
1262068,
},
["[DNT] Trap Pickup: Smoke"] = {
1262067,
},
["Colapso de flujo"] = {
1262074,
1264026,
1264048,
1264134,
},
["Granada de mano Sagrada rebotadora"] = {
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
["[DNT] Trap Pickup: Void"] = {
1262099,
},
["[DNT] Trap Pickup: Sand"] = {
1262100,
},
["[DNT] Trap Pickup: Song Bird"] = {
1262101,
},
["Recarga de trampas de caza de atrezo: humo y espejos"] = {
1262102,
},
["Recarga de trampas de caza de atrezo: esfera de Vacío"] = {
1262103,
},
["Recarga de trampas de caza de atrezo: distorsión de arena"] = {
1262106,
},
["Recarga de trampas de caza de atrezo: canto de pájaro"] = {
1262107,
},
["Edicto de tiempo perdido"] = {
1262112,
1262220,
1262380,
1262381,
1262382,
1262383,
1262385,
1262386,
},
["Bombas del Vacío"] = {
1262115,
},
["Ingredientes de mezcla"] = {
1262117,
1262219,
1262225,
},
["Añadir prensa de kafa de Dalaran"] = {
1262122,
},
["Lanzar hígado"] = {
1262127,
},
["[DNT] Drop Icy Patch"] = {
1262134,
},
["Evaluate Conditions [DNT]"] = {
1262138,
},
["Envío de botellas Zandalari"] = {
1262151,
},
["Poza de visión estrellada"] = {
1262152,
},
["Fuente cortante del Arcan'dor"] = {
1262154,
},
["[DNT] Ping Vehicle - Speed"] = {
1262155,
},
["[DNT] Stun - Spawn Visual"] = {
1262158,
},
["Despertar a los caídos"] = {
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
["Canalizando energías del Vacío"] = {
1262235,
},
["Fuente de la Aguja de la Noche"] = {
1262238,
},
["Peso ligero"] = {
1262242,
1262260,
1262634,
},
["Rendirse a la cacería"] = {
1262251,
1262342,
1266158,
},
["Alarido desmoralizador"] = {
1262253,
},
["Trampa elegida"] = {
1262254,
},
["[DNT] Hold Crystal in Hand"] = {
1262269,
},
["Marco de peletero de Monte Alto"] = {
1262273,
},
["[DNT] Force Demon Creator to Send Event"] = {
1262274,
},
["[DNT] Send Event: Enter Shooting Seat"] = {
1262277,
},
["Aguja del Vacío rebosante"] = {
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
["[DNT] Air Control - Double Jump Hover"] = {
1262290,
},
["[DNT] Channeler Cosmetic Spell"] = {
1262292,
},
["Magnitud máxima"] = {
1262301,
},
["Blandón mogu intenso"] = {
1262302,
},
["Lámpara de mesa pandaren"] = {
1262306,
},
["Lámpara de humo de pie"] = {
1262308,
},
["[DNT]Despawn Portal"] = {
1262313,
},
["Bote de fuego crepuscular"] = {
1262318,
},
["Vaciar la bodega"] = {
1262329,
1262765,
1262768,
1263438,
},
["[DNT] Artificer Cosmetic Spell"] = {
1262330,
1276602,
},
["Botella de cristal de Piroleña"] = {
1262331,
},
["11.2.5 Remix - Legion - Debug/Internal - Stamina Test - Cheat Add Stamina"] = {
1262333,
},
["Destello de jade"] = {
1262334,
},
["Molino de viento gilneano pequeño"] = {
1262340,
},
["[DNT] Air Control Fall Safety"] = {
1262349,
},
["Lámpara de humo"] = {
1262357,
},
["[DNT] Create Cabbage"] = {
1262366,
},
["Tapiz \"Unidad de espinas\""] = {
1262370,
},
["Highlight Silence (DNT)"] = {
1262371,
},
["[DNT] Teleport to TB"] = {
1262374,
},
["Teletransporte a: Nazjatar"] = {
1262375,
1285607,
},
["[DNT] Teleport to the Maw"] = {
1262379,
1322719,
},
["Bombas adhesivas"] = {
1262384,
},
["Arrancar repollo"] = {
1262403,
},
["[DNT] Create Carrot"] = {
1262405,
},
["Desentrañando el Sueño"] = {
1262406,
},
["Calibración letal"] = {
1262408,
1262409,
},
["Cancel Bot (DNT)"] = {
1262414,
},
["[DNT] Drustvar Quest Start"] = {
1262417,
},
["Chispa de radiancia"] = {
1262418,
1283429,
},
["[DNT]  Quest Complete"] = {
1262420,
},
["Recolectando cocos"] = {
1262423,
},
["Soñando"] = {
1262428,
},
["Recolectando plátanos"] = {
1262430,
},
["Rebuscar en plátanos"] = {
1262432,
1262433,
1262434,
},
["Alquitrán de fuego salvaje"] = {
1262435,
},
["Recolectando piñas"] = {
1262440,
},
["[DNT] Ping Truffles"] = {
1262443,
},
["Arrancar repollo de torre"] = {
1262444,
},
["[DNT] Create Lettuce"] = {
1262456,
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
["Cadenas de subyugación"] = {
1262537,
1262541,
1262704,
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
["Llevando una espora bomba"] = {
1262560,
},
["Fuerza de conexión"] = {
1262562,
},
["Don de la hoja"] = {
1262565,
},
["Arco de tormenta"] = {
1262569,
},
["12.0 Delves - Twilights Blade - NPCs Interact - Ad on Aura: CustomSpell04 + Cower (Hufton)"] = {
1262570,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1262578,
},
["Marca del señor de la Plaga"] = {
1262582,
},
["Cancel Highlights (DNT)"] = {
1262587,
},
["Attack1H>Dodge [DNT]"] = {
1262589,
},
["Aura de entrenamiento: 1M>Herir/1M>Esquivar (más rápido)"] = {
1262590,
},
["Cavar tumba"] = {
1263400,
1276646,
1276647,
},
["Preparación permanente"] = {
1262603,
},
["Library [DNT]"] = {
1262606,
},
["[DNT] Untethered Visual"] = {
1262609,
},
["Armas de la muralla"] = {
1262610,
},
["Shado en el campo de batalla"] = {
1262612,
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
["Chof de saco de huevos"] = {
1262627,
},
["Espíritu del despertar"] = {
1262628,
1263631,
},
["[DNT] Untethered Tether Spawn Visual"] = {
1262631,
},
["Campo frangible"] = {
1262632,
1270246,
},
["Tumbas poco profundas"] = {
1262646,
1263115,
1276640,
},
["Apagar almas"] = {
1262648,
1262652,
1262663,
1262665,
},
["[DNT] Phase Visuals"] = {
1262657,
},
["Mordisco bien grande"] = {
1262658,
},
["Embate sofocante"] = {
1262660,
},
["Texto RP de Falla de Vacío"] = {
1262666,
},
["Avatar de Yu'lon"] = {
1262667,
},
["[DNT] Check Auras for Kill Credit"] = {
1262671,
1320865,
},
["Sabiduría fluida"] = {
1262672,
1262682,
},
["[DNT] Set Housing Return Location"] = {
1262673,
},
["Ethereal Prisoners Target Arrow [DNT]"] = {
1262686,
},
["12.0 Delves - Fungarians03 - V01 - Spell Visual: Dizzy (Hufton)"] = {
1262687,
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
["Highlight Muzzle (DNT)"] = {
1262696,
},
["Highlight Solar Beam (DNT)"] = {
1262698,
},
["Highlight Skull Bash (DNT)"] = {
1262700,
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
["Tótem maldito"] = {
1262721,
},
["[DNT] Domanaar Void Orb Channel"] = {
1262727,
},
["Alimentar - Anular"] = {
1262731,
},
["Arathi Highlands Warlock Check (DNT)"] = {
1262741,
},
["Explosión de helada"] = {
1262742,
1276191,
1276511,
},
["Arrasando"] = {
1262743,
1262744,
},
["Complete Warlock Step (DNT)"] = {
1262748,
},
["Template - Trinket - Stat Effect"] = {
1262752,
},
["Estampida de los ancestros"] = {
1262756,
},
["Carga del escondido"] = {
1262759,
1262771,
1263134,
},
["Salva de barriles"] = {
1262764,
},
["Hider Burden - Attracting Attention"] = {
1262767,
1263135,
},
["Highlight Rebuke (DNT)"] = {
1262770,
},
["Marca del ojo de los magos"] = {
1262824,
},
["Portal de correos de Estampilla"] = {
1262825,
},
["[DNT] Defense Position Base"] = {
1262826,
},
["Consola estelar de los Aldor"] = {
1262828,
},
["Mesa de trabajo de boticario"] = {
1262829,
},
["[DNT] Steward Tees Up Teleport"] = {
1262831,
},
["[DNT] Teleport Removal Aura - Cover"] = {
1262833,
},
["[DNT] Inquisitive Bee - Self Spawn"] = {
1262839,
},
["[DNT] Teleport Removal Aura - For Realz"] = {
1262841,
},
["Dualidad"] = {
1262843,
},
["Frío fundido"] = {
1262844,
},
["Paliza espiritual"] = {
1262846,
1262848,
1262854,
1262858,
1262903,
1263142,
1263143,
1263145,
1263146,
},
["¡¡Largo!!"] = {
1262849,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Sparring (Hufton)"] = {
1262851,
},
["FX - Helpers - VoidSpire - 01 - Pool - Aura - EZ"] = {
1262852,
},
["[DNT] Talking Head: Scenario C1 S2"] = {
1262864,
},
["Stand Here Area Trigger Properties Visual [DNT]"] = {
1262893,
},
["Rehabilitar a Protestón"] = {
1262898,
},
["Rehabilitar a F'liks"] = {
1262904,
},
["Rehabilitar a T'omm"] = {
1262906,
},
["Rehabilitar a N'ala"] = {
1262907,
},
["Permanent Feign Death (Lightbloom, Dragonhawk) - COSMETIC AURA ONLY"] = {
1262909,
},
["Permanent Feign Death (Lightbloom, Lynx) - COSMETIC AURA ONLY"] = {
1262917,
},
["[Do not use][DNT][UX ONLY]Bubble of Reclamation"] = {
1262918,
},
["[Do not use][DNT][UX ONLY]Tidepiercer's Rush"] = {
1262921,
},
["[DNT] Domanaar Tower - Shield Effects + Collision"] = {
1262922,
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
["Cargando poder"] = {
1262940,
},
["Reaparición de encuentro"] = {
1262959,
},
["Loa de la guerra"] = {
1262986,
},
["Moverse rápidamente"] = {
1263027,
},
["Dummy - Active [DNT]"] = {
1263028,
1263967,
},
["[DNT] Prop: IsFood"] = {
1263069,
},
["[DNT] Event Boundary - Safe"] = {
1263075,
},
["Azotador desarraigado"] = {
1263077,
1263087,
},
["Sombrilince irritado"] = {
1263081,
},
["Activar Buscar madera"] = {
1263084,
},
["Cancelar Esfumarse y reaparecer (con sonido)"] = {
1263091,
},
["Llamada fúngica"] = {
1263092,
1263094,
1263108,
},
["[DNT] Void Orb - Ground Effect - FX (JTL)"] = {
1263097,
},
["Latigazo de flor de Luz"] = {
1263101,
},
["[DNT] Clear Quest Test"] = {
1263116,
},
["Random Conversation (DNT)"] = {
1263117,
},
["[DNT] Inquisitive Fly Swarm - Self Spawn"] = {
1263139,
},
["[DNT] Void Bait Blocker Aura"] = {
1263233,
},
["Fuente titánica de Tyrhold"] = {
1263237,
},
["Poste de luz de Ardenweald"] = {
1263238,
},
["Barril de ánima kyriano"] = {
1263239,
},
["Cajón de captura del Cártel Xy"] = {
1263240,
},
["Mesa de maleficios de los Especuladores"] = {
1263241,
},
["Pulso de tambores"] = {
1263242,
1263279,
1263283,
1263314,
1263340,
},
["Estantería del Cártel Ta"] = {
1263243,
},
["Corazón del Buey"] = {
1263245,
},
["Entablado"] = {
1263246,
},
["Cestas colgantes de Ardenweald"] = {
1263247,
},
["[DNT] Void Bait Extra Button"] = {
1263248,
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
["Vanguardia - Anular nombre de Hueste de la Devoración"] = {
1263267,
},
["[DNT] summon candy - Periodic"] = {
1263268,
},
["[DNT] Vanguard Cosmetic Phase"] = {
1263270,
},
["Perdiendo la aleta"] = {
1263271,
1263275,
1263281,
},
["Silla de alma aspirante"] = {
1263272,
},
["Hogares"] = {
1263273,
},
["[DNT] Spore Stalker Cosmetics"] = {
1263274,
},
["Solicitar martillo de tormenta"] = {
1263276,
},
["Cajón de almacenamiento de Revendreth grande"] = {
1263278,
},
["Escrito sobre rituales maldraxxi"] = {
1263285,
},
["Inspiración esperanzadora"] = {
1263287,
},
["Santuario de la hoya de las sílfides nocturnas"] = {
1263293,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Force Choke and Strangle (Hufton)"] = {
1263294,
},
["[DNT] Spawn Check: Population"] = {
1263295,
},
["Vacío aplastante"] = {
1263304,
},
["[DNT] Fake Combat"] = {
1263298,
1318896,
},
["[DNT] Fake Attack"] = {
1263299,
1263300,
},
["[DNT] Decorating - Disable All the Things - Decor Editor"] = {
1263303,
},
["Alfombra de cuero cosido de margrave"] = {
1263308,
},
["[DNT]Energy Aura"] = {
1263311,
},
["Cajón maldraxxi"] = {
1263313,
},
["Sujetando arma"] = {
1263315,
},
["[DNT] Decorating - Disable All the Things - Room Editor"] = {
1263316,
},
["El viento despertado"] = {
1263318,
},
["Martillo automático de Dalaran"] = {
1263319,
},
["Pilón detector de errores fallido"] = {
1263338,
},
["[DNT] Oubliette Cosmetic"] = {
1263341,
},
["Estantes expositores de Dalaran"] = {
1263344,
},
["Surtido de joyero de Suramar"] = {
1263351,
},
["AI Brain - Twilights Blade - NPCs Interact - Ad on Aura: ChannelCastOmni and Birth (Hufton)"] = {
1263354,
},
["Ejecución inminente"] = {
1263357,
},
["Act 1 - Q05 - Portal to K'aresh [DNT]"] = {
1263359,
},
["[DNT]Add Speed Bump"] = {
1263362,
},
["Act 1 - Q05 - Portal to K'aresh - Cast After Teleport [DNT]"] = {
1263366,
},
["3 del Vacío"] = {
1263367,
},
["2 del Vacío"] = {
1263368,
},
["1 del Vacío"] = {
1263370,
},
["0 del Vacío"] = {
1263371,
},
["Hiding Things (DNT)"] = {
1263379,
1282318,
},
["Estrellas ascendentes"] = {
1263382,
1263401,
},
["Trepar por escala"] = {
1263385,
1263386,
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
["Cosmetic Stabbing [DNT]"] = {
1263411,
},
["[DNT] Hold Hammer Aura - Weak"] = {
1263414,
},
["[DNT] Hold Hammer Aura - Cleave"] = {
1263423,
},
["Microsingularidad"] = {
1263427,
},
["[DNT] Equip Random Hammers"] = {
1263429,
},
["[DNT] Teleport to Teleport Return"] = {
1263439,
},
["Infusión de ánima del ocaso"] = {
1263447,
},
["Gancho gravitacional"] = {
1263451,
},
["[DNT] Toss Weapon - Impact on Guards"] = {
1263479,
},
["Quemadura de pie caliente"] = {
1263490,
},
["[DNT]Energy Controller"] = {
1263504,
},
["Carrerilla de fase"] = {
1263506,
1263517,
1263519,
1263521,
1277353,
1277354,
1280889,
1284790,
1284793,
},
["Aura de haz"] = {
1263513,
1263515,
},
["Tajo sangrante"] = {
1263527,
},
["Fuerza repulsiva"] = {
1263533,
},
["Equipo de alquimista pandaren"] = {
1263548,
},
["Taladro de relámpagos mogu reconstruido"] = {
1263551,
},
["[DNT] Forgotten Oubliette - Interact, Increment PDE"] = {
1263552,
1263554,
1263555,
1263556,
1263607,
},
["Red de pesca de pandaren"] = {
1263553,
},
["[DNT] Forgotten Oubliette - Missile"] = {
1263557,
},
["Orbe de sangre San'layn"] = {
1263558,
},
["Bote de Peste de Corona de Hielo"] = {
1263559,
},
["[DNT] Forgotten Oubliette - Feeding Time - Eating Aura"] = {
1263560,
},
["[DNT] Forgotten Oubliette - Feeding Time - Periodic Missile"] = {
1263561,
},
["Banco de Dalaran plateado"] = {
1263562,
},
["Cartel callejero de Dalaran"] = {
1263564,
},
["[DNT] Forgotten Oubliette - Feeding Time - Final Meat Missiles"] = {
1263565,
},
["[DNT] Forgotten Oubliette - Feeding Time - Treasure Missile"] = {
1263567,
},
["Estantería de erudito de Dalaran"] = {
1263570,
},
["[DNT] Forgotten Oubliette - SendEvent + Blocker"] = {
1263571,
},
["Maldición de transformación"] = {
1263573,
},
["Cajón del Kirin Tor"] = {
1263574,
},
["Poste de Dalaran"] = {
1263575,
},
["Mesa de cristal del Kirin Tor"] = {
1263577,
},
["Player Action React (DNT)"] = {
1263578,
1265011,
},
["Destrozahelada"] = {
1263580,
1263585,
1263588,
},
["Crecimiento de luz"] = {
1263581,
1263638,
1263645,
1263662,
1277293,
},
["OnGhost Handler (Harpooned Cosmetic!) [DNT]"] = {
1263584,
},
["Sombra etérea"] = {
1263589,
},
["Capón de propulsión"] = {
1263591,
},
["Sujetando una pluma"] = {
1263599,
},
["Solo salta cargado"] = {
1263603,
},
["Candelabro solar del Kirin Tor"] = {
1263605,
},
["Cosmetic Luminbulb [DNT]"] = {
1263608,
},
["Buzón en bolsa wolvar"] = {
1263613,
},
["Inversión nigromántica"] = {
1263616,
},
["[DNT]Cynosure Bubble"] = {
1263618,
},
["Ritual de asedio entrópico"] = {
1263619,
},
["Estandarte de Dalaran dorado"] = {
1263620,
},
["Forzar almas"] = {
1263621,
},
["Falla del olvido"] = {
1263625,
1282134,
1282135,
},
["Estandarte de horizonte del Kirin Tor"] = {
1263627,
},
["Alfombrilla del Campamento Narache"] = {
1263633,
},
["Eructar esporas"] = {
1263636,
1263637,
1263639,
},
["Cápsula criogénica del Castillo de la Tempestad"] = {
1263643,
},
["Semilla de esperanza radiante"] = {
1263652,
},
["En la realidad"] = {
1263649,
},
["Pedestal con holoproyector draenei"] = {
1263654,
},
["Housing Reaction Debug - Show Table - (STM)"] = {
1263655,
},
["Depredador oculto"] = {
1263657,
1263658,
1263660,
},
["Housing Reaction Debug - Erase Table"] = {
1263659,
},
["Transmisor draenei"] = {
1263663,
},
["Indumentaria: Legado de la Isla Errante"] = {
1272412,
},
["Summon Students [DNT]"] = {
1263668,
1263672,
},
["Gran mantón de los exiliados"] = {
1263669,
},
["Juicio del señor de la Plaga"] = {
1263671,
1263691,
1263695,
1263700,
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
["[DNT] Mirror Player"] = {
1263681,
},
["[DNT] Sniper Rifle Vehicle - Maintain Summon"] = {
1263684,
},
["Cincel"] = {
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
["Telar de tejedor draenei"] = {
1263692,
},
["Eligiendo lápida"] = {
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
["Aplastamiento hendiente"] = {
1263710,
},
["Cutscene ZQI - Cleanup [DNT]"] = {
1263712,
},
["Cutscene ZQI - Play [DNT]"] = {
1263713,
},
["Flor de esperanza radiante"] = {
1263715,
},
["Himno discordante"] = {
1263718,
1263722,
1263724,
},
["[DNT] Pickup"] = {
1263734,
},
["[DNT] Create Silvermoon Broom"] = {
1263740,
},
["Start Conversation if Condition is True[DNT]"] = {
1263742,
1263758,
},
["Camorra a puñetazos"] = {
1263745,
},
["Enjambre radiante"] = {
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
["Cierre del Vacío"] = {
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
["Ráfaga sanguinaria"] = {
1263781,
},
["Caminar hacia la Luz"] = {
1263963,
},
["Eco Sagrado"] = {
1263783,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5]"] = {
1263790,
},
["Comunidad"] = {
1263791,
},
["Embestida de la Luz"] = {
1263800,
1263801,
1263802,
1263804,
},
["Estantería de los Aldor"] = {
1263810,
},
["Mesa redonda draenei dorada"] = {
1263811,
},
["Banco de Halaa"] = {
1263812,
},
["Letrero de cristal"] = {
1263813,
},
["Tótem del Rey Garra"] = {
1263814,
},
["Poste de luz de Shattrath"] = {
1263815,
},
["Aplique de Shattrath"] = {
1263817,
},
["Espantapájaros arakkoa de señuelo"] = {
1263818,
},
["Estandarte de los Mag'har de Terrallende"] = {
1263819,
},
["Tajo oculto"] = {
1263827,
1263840,
1263884,
1263885,
1263890,
1271863,
},
["Daño cristalino"] = {
1263828,
1285687,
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
["Cojín enrollado de aspirante kyriano"] = {
1263853,
},
["Raptor de peluche muy querido"] = {
1263858,
},
["Estandarte de diplomático Furiarena"] = {
1263859,
},
["Tótem de los Sabiomar"] = {
1263870,
},
["Vara de encantador Drust"] = {
1263877,
},
["Obsequio de la naturaleza"] = {
1263879,
},
["Alkahest"] = {
1263882,
},
["Añoranza melancólica"] = {
1263897,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Missiles to boss"] = {
1263899,
},
["Zarpazo oculto"] = {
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
["[dnt] Channel: Capture Arcane"] = {
1263914,
},
["[DNT] Chloroceros Bud"] = {
1263915,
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
["Ansia del superdepredador oculto"] = {
1263939,
},
["Orbes del caos"] = {
1263940,
1263943,
1263950,
1263953,
1264232,
},
["Fus..."] = {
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
["Depredador acechante"] = {
1263962,
},
["Llevando antorcha"] = {
1263972,
},
["Near Key [DNT]"] = {
1263976,
},
["[DNT] Cheese Platter NOT USED"] = {
1263981,
},
["Masa condensada"] = {
1285807,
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
["Player Faction React (DNT)"] = {
1264007,
},
["Esperanza floreciente"] = {
1264012,
},
["Entrar en el modo historia de la banda Marcha a Quel'Danas"] = {
1264010,
},
["Hold Blood Elf Crate [DNT]"] = {
1264020,
},
["La última luz"] = {
1264024,
1317724,
},
["Cambio sombrío"] = {
1264043,
1264051,
1264099,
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
["Vinculación de las Sombras"] = {
1264991,
},
["Door Control VFX"] = {
1264053,
},
["Void VFX"] = {
1264054,
},
["Don de leyendas"] = {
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
["12.x Holiday - Hallow's End - PH Ghost-of-War - Test Ghost Spell"] = {
1264089,
},
["[DNT] Hide Weapons"] = {
1264101,
},
["Hostigando mandíbulas"] = {
1264105,
1264109,
},
["El puño fúngico"] = {
1264111,
1264124,
1264169,
},
["Escudo vil potenciado"] = {
1264114,
},
["Fuente dorada (mediana)"] = {
1264117,
1264145,
},
["Recuperación soterrada"] = {
1264131,
},
["Bombardeo de esquisto"] = {
1264139,
1264142,
1264160,
},
["I Can Do This All Day [NYI]"] = {
1264149,
},
["Celeridad del renacido"] = {
1264150,
},
["Fuente dorada (grande)"] = {
1264152,
1264154,
},
["[DNT] Vale of Secrets Visionstone"] = {
1264153,
1264213,
},
["[DNT] Light Effects Aura"] = {
1264170,
},
["Ayuda de Nalorakk"] = {
1266516,
1266571,
1266572,
1290025,
},
["Jarra de diablillo"] = {
1264174,
},
["Orbe cosmético"] = {
1264179,
},
["Morder un hueso"] = {
1264180,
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
["[DNT] Verdant Sepulcher Visionstone"] = {
1264219,
},
["Mordisco succionador"] = {
1264222,
},
["Iniciar desaparición"] = {
1264224,
},
["Alcance mortal"] = {
1264235,
},
["[DNT] I'm a Cradenza"] = {
1264239,
},
["Protección sobrenatural"] = {
1264240,
1284604,
1324100,
},
["Alfa fuera"] = {
1264242,
},
["[DNT]Shadow Orb Stalker Visual"] = {
1264247,
},
["[DNT] Spawn Fish Waves"] = {
1264254,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger A (Hufton)"] = {
1264260,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger B (Hufton)"] = {
1264262,
},
["Pulverización venenosa"] = {
1264303,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger E (Hufton)"] = {
1264268,
},
["Legado de la Protectora"] = {
1264269,
},
["[DNT] Purchase"] = {
1264271,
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
["Puerta del abismo"] = {
1264288,
1277359,
},
["Machaque de añublo"] = {
1264287,
},
["Bendición modesta de la Astuta"] = {
1264302,
},
["Voto de venganza de capibara"] = {
1264314,
1292164,
},
["Enfoque devastador"] = {
1264330,
1277983,
},
["[DNT] Cosmetic Aura - Eagle Gylph (Green)"] = {
1264331,
},
["Esbirro oscuro"] = {
1264345,
},
["Danza de la medianoche"] = {
1264351,
1264405,
1264407,
1264506,
1264568,
},
["[DNT] Cosmetic Aura - Bear Gylph (Green)"] = {
1264358,
},
["[DNT] Cosmetic Aura - Lynx Gylph (Green)"] = {
1264360,
},
["[DNT] Cosmetic Aura - Dragonhawk Gylph (Green)"] = {
1264362,
},
["¡A por ellos, Agh!"] = {
1264454,
1264508,
},
["Espíritu de aspecto infantil"] = {
1264373,
1264375,
1264410,
},
["Bendición común de la Astuta"] = {
1264399,
},
["Espíritu de anciana"] = {
1264406,
1264408,
},
["Espíritu de cazadora"] = {
1264411,
},
["Bendición generosa de la Astuta"] = {
1264444,
},
["Fijación torpe"] = {
1264453,
1271797,
1280616,
1280618,
1280641,
},
["Tinte teca cálida"] = {
1264469,
1277207,
},
["[DNT] Severum Corpse Visual"] = {
1264470,
},
["Casi agotada"] = {
1264471,
},
["test (Hufton)"] = {
1264473,
},
["Remate fotográfico"] = {
1264477,
1264726,
},
["Cambiar buscador"] = {
1264493,
},
["Derivando..."] = {
1264500,
1264624,
},
["Cambiar buscador (raíz)"] = {
1264509,
},
["Sobrecargando..."] = {
1264537,
1264629,
},
["Veneno de los dioses"] = {
1264541,
},
["Maintain Summon - Wankani [DNT]"] = {
1264546,
1264547,
},
["[DNT] Level Up Houses - Cover"] = {
1264549,
},
["Lluvia rancia"] = {
1264598,
1264723,
},
["[DNT] Disappearing Platform Object Summon"] = {
1264558,
},
["[DNT] Disappearing Platform"] = {
1264560,
},
["Cenizas de muda"] = {
1264562,
1264563,
},
["Barrera de energía"] = {
1264564,
1264590,
1264594,
},
["Cenizas de fénix"] = {
1264565,
},
["Recipiente de Caminante del Sol"] = {
1264567,
},
["Conditional Emote - Meditate [DNT]"] = {
1264577,
},
["Usar - Solo tronco"] = {
1264580,
},
["Legends - Relic 07 - Ancient Visionstone - Dark Nights [DNT]"] = {
1264591,
},
["[DNT] Invisible Platform Nudge"] = {
1264596,
},
["[DNT] Platform Despawn Nudge Trigger"] = {
1264597,
},
["Reflejo desplazado"] = {
1264603,
},
["Atracción nemorosa"] = {
1264614,
1264680,
},
["Guanteletes de centinela aporreadores"] = {
1264616,
1264620,
1264981,
},
["Flag [DNT]"] = {
1264622,
},
["Elegido de la diosa"] = {
1264633,
},
["Despawn [DNT]"] = {
1264635,
},
["Yo desplazado"] = {
1264638,
1266108,
1278250,
},
["Tortas como PAN-golines"] = {
1264648,
1264656,
1264982,
},
["[DNT] Twister Charge"] = {
1264654,
},
["Reactivando orbe"] = {
1270251,
},
["Lanzamiento inverso de Copiar armas"] = {
1264669,
},
["Increase Blessing by 1 [DNT]"] = {
1264679,
},
["Vision VFX for Creatures in Vision [DNT]"] = {
1264682,
},
["Cielos descendentes"] = {
1264688,
},
["Talento natural"] = {
1264691,
},
["Shadow Phalanx Cosmetic"] = {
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
["Tinte Hierro Negro"] = {
1264712,
1265112,
},
["Tinte blanco hueso"] = {
1264713,
},
["[DNT] Rescued Wankani Teleport in"] = {
1264714,
},
["Tinte violeta Kirin Tor"] = {
1264715,
},
["Tinte cian vórtice"] = {
1264717,
},
["Chica más lista"] = {
1264718,
1264724,
1264978,
},
["Tinte azul Alianza"] = {
1264719,
},
["Tinte verde exuberante"] = {
1264720,
},
["Tinte dorado"] = {
1264721,
1264760,
},
["Tinte calabaza de Elwynn"] = {
1264722,
},
["Tinte rojo flor de fuego"] = {
1264725,
},
["Pozotormenta"] = {
1264762,
},
["AI Brain - Devouring Host - Spell Visual: ChannelCastDirected (Hufton)"] = {
1264763,
},
["[DNT] Aggro LT"] = {
1264766,
},
["Mural deslustrado"] = {
1264767,
},
["Danza de la dríade"] = {
1264776,
},
["Piedra rúnica ancestral"] = {
1264779,
},
["Púas letales"] = {
1264781,
},
["Mural abandonado"] = {
1264784,
},
["Flag Tracking Quest - 93560"] = {
1264785,
},
["Mural olvidado"] = {
1264786,
},
["Pergamino desgarrado"] = {
1264789,
},
["Mirada del dracoleón"] = {
1264792,
},
["Pezuñas y cuchillas"] = {
1264797,
},
["Channel: Hold Amani Skewer [DNT]"] = {
1264798,
},
["Death Knight Frost 12.0 Class Set 4pc"] = {
1269322,
},
["Death Knight Unholy 12.0 Class Set 4pc"] = {
1271195,
},
["Demon Hunter Havoc 12.0 Class Set 2pc"] = {
1264805,
},
["Demon Hunter Devourer 12.0 Class Set 4pc"] = {
1264882,
},
["Recatando a Ani"] = {
1264883,
1264884,
1264893,
},
["Tinte negro obsidium"] = {
1264885,
},
["Tinte gris Tormenheim"] = {
1264886,
},
["Tinte gris lirio nocturno"] = {
1264889,
},
["Tinte azul de Zephras"] = {
1264891,
},
["Tinte azul medianoche"] = {
1264894,
},
["Tinte azul marino Nazjatar"] = {
1264895,
},
["Sujetar juguete"] = {
1264896,
},
["Espíritu de la espesura"] = {
1264899,
},
["Chakram de luz lunar"] = {
1264902,
1264946,
1266081,
},
["Filo radiante"] = {
1264903,
},
["Réquiem crepuscular"] = {
1264904,
},
["Regresar a la aldea con Ani"] = {
1264908,
},
["Clon (invocar)"] = {
1264910,
},
["Tinte abedul natural"] = {
1264912,
1277205,
},
["Tinte abedul de las Tierras Altas"] = {
1264913,
1277204,
},
["Tinte mármol Altonato"] = {
1264914,
},
["[DNT] Dead Scar Notes"] = {
1264915,
},
["Tinte marrón mezquite"] = {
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
["Tinte Leñoscuro"] = {
1264921,
1277215,
},
["[DNT]Void Gate"] = {
1264922,
},
["Tinte pardo pálido"] = {
1264924,
1277208,
},
["Prop Hunt - Tutorial Chair Demo 01"] = {
1264925,
},
["Tinte caoba"] = {
1264926,
1277206,
},
["Tinte duramen"] = {
1264928,
1277210,
},
["[DNT] House Purchased with Tocho"] = {
1264932,
},
["[DNT] House Purchased with Lyssabel"] = {
1264935,
},
["Tinte dorado oscuro"] = {
1264936,
1265111,
},
["Tinte marrón terráneo"] = {
1264938,
},
["Tinte marrón piel de kodo"] = {
1264940,
},
["Tinte gris topo Vol'dun"] = {
1264942,
},
["Tinte óxido Trinquete"] = {
1264944,
},
["Tinte marrón Fauces de Madera"] = {
1264945,
},
["Tinte raíz de tierra"] = {
1264950,
},
["Tinte cobre"] = {
1264952,
1265114,
},
["Prop Hunt - Tutorial Chair Demo 02"] = {
1264953,
},
["Tinte bronce"] = {
1264954,
1265115,
},
["Tinte arena de Kalimdor"] = {
1264955,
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
["Próximamente:"] = {
1264973,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard"] = {
1264977,
},
["Puerta de maleficio"] = {
1265316,
},
["Miasma marchitadora"] = {
1264987,
},
["Inventiva"] = {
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
["Ingenio"] = {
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
["Destreza"] = {
1264996,
1265728,
1265729,
1265730,
},
["Arrojo de artesano"] = {
1264998,
1265812,
},
["Percepción"] = {
1265001,
1265724,
1265725,
1265726,
1265727,
},
["Multifabricación"] = {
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
["Habilidad"] = {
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
["Prop Hunt - Tutorial - Become a Chair 02"] = {
1265010,
},
["Intersitial 02 Setup"] = {
1265017,
},
["Himno cósmico"] = {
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
["Bien afilado"] = {
1265052,
},
["Tromba Arcana (impacto)"] = {
1265053,
},
["Tinte colmilloférreo"] = {
1265077,
1265113,
},
["Tinte verde salviargenta"] = {
1265078,
},
["Tinte verde Un'Goro"] = {
1265079,
},
["Tinte verde Revolcafango"] = {
1265080,
},
["Tinte verde moho tumulario"] = {
1265081,
},
["Tinte verde Colinas Pardas"] = {
1265082,
},
["Tinte fucsia Tormenta Abisal"] = {
1265084,
},
["Tinte violeta del Vacío"] = {
1265085,
},
["Tinte lila Arrullanoche"] = {
1265086,
},
["Tinte vino de arco"] = {
1265087,
},
["Tinte amatista baya lunar"] = {
1265088,
},
["Tinte ciruela Renegado"] = {
1265089,
},
["Tinte rojo Horda"] = {
1265091,
},
["Tinte rosa gilneano"] = {
1265092,
1265121,
},
["Tinte rojo marregal intenso"] = {
1265093,
1265122,
},
["Tinte nogal Tierras del Interior"] = {
1265094,
},
["Tinte rojo amapola de lluvia"] = {
1265097,
},
["Tinte Esmeralda Sueño"] = {
1265098,
},
["Tinte tormentacero"] = {
1265099,
1265116,
},
["Tinte color acero de Kul Tiras"] = {
1265100,
1265117,
},
["Tinte cian Sabiomar"] = {
1265101,
},
["Tinte madera de pino"] = {
1265102,
1277200,
},
["Tinte canela de roble sagrado"] = {
1265103,
1277201,
},
["Tinte dorado Zandalari"] = {
1265104,
1265119,
},
["Tinte latón"] = {
1265105,
1265120,
},
["Tinte amarillo Furiarena"] = {
1265106,
},
["Tinte amarillo solea"] = {
1265107,
},
["[DNT] Decimus Flight Transform"] = {
1265108,
1265110,
},
["Tinte dorado sabana"] = {
1265109,
},
["[DNT] Shadow Smoke Eyes"] = {
1265118,
},
["Descifrando sabiduría oscura"] = {
1265125,
1267053,
1267061,
},
["Lince de combate"] = {
1265130,
1265134,
},
["Alas de Vaelgor"] = {
1265131,
1265139,
1265146,
},
["Barril vacío"] = {
1265133,
1265307,
1265351,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Door Interact (Hufton)"] = {
1265136,
},
["Visitar casa"] = {
1265142,
1271410,
1271411,
1271640,
},
["Ani Mounts Lynx [DNT]"] = {
1265149,
},
["Descifrar sabiduría oscura"] = {
1265158,
1267051,
1267052,
1267062,
},
["Montar lince"] = {
1265226,
},
["Cuerno cinéreo del guardián caído"] = {
1265311,
1265312,
1265313,
},
["[DNT] Cosmetic Stun"] = {
1265318,
},
["Estado de chispanúcleo"] = {
1265321,
1265322,
1265324,
},
["Fangal de desesperación"] = {
1265325,
1265369,
},
["Aura profanada"] = {
1265327,
},
["[DNT] Cosmetic - Holding Drumstick"] = {
1265328,
},
["Aliento de Halazzi"] = {
1265330,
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
["[dnt] Player In Exal Area Maintain Aura"] = {
1265344,
},
["FX - Helpers - VoidSpire - 01 - Topper - Aura - EZ"] = {
1265345,
},
["[DNT] Cosmetic - Eaglette on Head"] = {
1265346,
},
["Lanza de Russula"] = {
1265347,
},
["[DNT] Mages Arrive Vignette"] = {
1265348,
1265350,
},
["Incuestionablemente fuerte"] = {
1265353,
},
["Bebedor iracundo"] = {
1265356,
1265403,
},
["Ruina desenfrenada"] = {
1265357,
1299944,
},
["Mata o muere"] = {
1265361,
1265598,
1265600,
1265641,
1265645,
1265646,
},
["[DNT] Cosmetic - Rummaging Through Objects"] = {
1265366,
1265367,
},
["Aura consagrada"] = {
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
["Entrada de energía"] = {
1265383,
1265405,
1265407,
1279966,
1287483,
1300737,
1300738,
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
["Nota de desesperación"] = {
1265418,
1265469,
1265584,
},
["Réquiem de desesperación"] = {
1265422,
1266638,
},
["Haz discordante"] = {
1265464,
1266481,
1266490,
1267142,
},
["Vehículo de catalogación"] = {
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
["Furia de Halazzi"] = {
1265479,
1301600,
},
["[DNT] Talking Head: ZA Scenario C3 S1"] = {
1265480,
},
["Sed de sangre de la Naturaleza"] = {
1265481,
},
["[DNT] Cancel Vehicle Aura"] = {
1265483,
},
["[DNT] Add \"Go Home\" Need"] = {
1265486,
},
["Fustigar espíritu"] = {
1265488,
1265501,
},
["[DNT] Add \"Close Up Shop\" need / advert"] = {
1265489,
},
["Piedra de juramento saltarina"] = {
1265494,
},
["[DNT] Cosmetic - Ball & Chain (Inherit Alpha/Visuals)"] = {
1265498,
},
["[DNT] Force Reaction - Murlocs are Ambient"] = {
1265502,
},
["Coro funesto"] = {
1265504,
1265505,
1265512,
1265519,
},
["[DNT] Attack Aura"] = {
1265507,
},
["Adornillo de Escarcha permanente"] = {
1265517,
},
["Invocación de asistencia"] = {
1265524,
},
["PH: Prop Hunt - 2 players"] = {
1265526,
},
["Reclamar esencia"] = {
1265533,
1265535,
1267126,
1267135,
1287718,
1309979,
},
["Miseria interminable"] = {
1265543,
},
["Carga de depredador"] = {
1265544,
},
["Teletransportarse de vuelta a Lunargenta"] = {
1265546,
},
["Emoción de la sangre"] = {
1265547,
},
["KC: Summoning Complete [DNT]"] = {
1265548,
},
["Acercamiento a la Luz"] = {
1265549,
},
["[DNT] Add Sit Advert"] = {
1265550,
},
["Robando el alijo"] = {
1265562,
},
["Cadena de almas"] = {
1265563,
},
["[DNT]Arcane Hands"] = {
1265564,
},
["Valentía de tomarreliquias"] = {
1265565,
},
["Un alma inquieta"] = {
1265566,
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
["Fuegos fatuos"] = {
1265624,
1265885,
},
["[DNT] Void Portal Beam"] = {
1265638,
1265642,
1265643,
},
["Monólogo aturdidor"] = {
1265644,
},
["Potenciando altar"] = {
1265648,
1266357,
1277676,
},
["Arrojo de alquimista artesano"] = {
1265667,
},
["Arrojo de herrero artesano"] = {
1265668,
},
["Arrojo de encantador artesano"] = {
1265669,
},
["Arrojo de ingeniero artesano"] = {
1265670,
},
["Arrojo de joyero artesano"] = {
1265671,
},
["Arrojo de peletero artesano"] = {
1265672,
},
["Arrojo de escriba artesano"] = {
1265673,
},
["Arrojo de sastre artesano"] = {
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
["Abandonando el ritual"] = {
1265761,
},
["Credit Area Trigger Visual [DNT]"] = {
1265762,
},
["Zancarraíz"] = {
1265764,
},
["Un poquito de jardinería con flor de Luz"] = {
1265773,
},
["Ojos de Antenorian"] = {
1265777,
},
["Abandonando el lugar de ritual"] = {
1265782,
},
["Edicto del sagrario: matar"] = {
1265783,
},
["Curse of Exhaustion [NYI]"] = {
1265797,
},
["Añublo de la debilidad"] = {
1265799,
},
["Acero templado"] = {
1265800,
},
["Viajero asiduo"] = {
1265801,
1271712,
},
["Gorefiend's Avarice [NYI]"] = {
1265803,
},
["Pluma umbría"] = {
1265808,
},
["Beneficiario infernal"] = {
1265810,
},
["Boca fétida"] = {
1265813,
},
["Arrojo de herborista artesano"] = {
1265814,
},
["Arrojo de minero artesano"] = {
1265815,
},
["Espiral mortal mejorada"] = {
1265816,
},
["Arrojo de desollador artesano"] = {
1265817,
},
["Bestia vengativa"] = {
1265818,
},
["Decrease Blessing by 1 [DNT]"] = {
1265821,
},
["[DNT] Void Power Credit - T1"] = {
1265824,
1265837,
},
["[DNT] Void Essence Tracker"] = {
1265827,
},
["Arterias Arcanas"] = {
1265829,
},
["[DNT] Void Power Credit - T2"] = {
1265838,
1265846,
},
["[DNT] Flower Bloom Trigger"] = {
1265845,
},
["Florecimiento"] = {
1265852,
},
["Potenciar altar"] = {
1265853,
},
["[DNT] Summon Beach Chair"] = {
1265858,
},
["Resolución gélida"] = {
1265859,
1289932,
},
["Hambre gélida"] = {
1265860,
},
["Sepulturero"] = {
1265861,
1265862,
1265863,
1265935,
1279356,
},
["[DNT] Kill Credit: Fallow Altar"] = {
1265865,
},
["Infusión de peste"] = {
1265869,
},
["[DNT] Altar Name Override"] = {
1265870,
},
["[DNT] Hover Anim Replacement"] = {
1265874,
},
["[DNT] Inside Area Emberdawn"] = {
1265898,
},
["Suspender demonio"] = {
1265900,
},
["Puñohechizos"] = {
1265910,
1265912,
1265914,
},
["[dnt] Channel: Fire Beam to Target"] = {
1265917,
},
["Golpe de malandrín"] = {
1265918,
},
["Cosmetic - Attack1H (Target Hit)"] = {
1265923,
},
["Espíritu reclamado"] = {
1265928,
},
["Espíritu fustigado"] = {
1265929,
},
["Balas afanadas"] = {
1265931,
},
["Impactos mortíferos"] = {
1265932,
},
["[DNT] Combine"] = {
1265934,
},
["Encantar señuelo"] = {
1265936,
},
["[dnt] Shadow Stuns Nearby Trolls"] = {
1265937,
},
["Zancada floreciente"] = {
1265942,
1265943,
},
["Telogrus Rift - Wrap Up [DNT]"] = {
1265944,
},
["Reinado de terror"] = {
1265949,
},
["Estandarte del conocimiento"] = {
1265951,
},
["Espíritus enfurecidos"] = {
1265962,
1266022,
1266023,
},
["¡Conmigo o contra mí!"] = {
1265959,
},
["¡Espabila!"] = {
1265965,
},
["Despertar al anciano del conocimiento"] = {
1265966,
},
["Señuelo encantado"] = {
1265967,
},
["Lanzar ingredientes"] = {
1265970,
1265972,
},
["Armamentos profanos"] = {
1265971,
},
["Machaque de Nalorakk"] = {
1265974,
1266053,
1266054,
},
["Represalia de encantado"] = {
1265976,
},
["[DNT] Remove Need after 5 sec- Setup Shop"] = {
1265986,
},
["[DNT] Remove Need- Setup Shop"] = {
1265987,
},
["Conversación de abrir puerta de L'ura V2"] = {
1265988,
},
["Pozo de esencia"] = {
1265993,
},
["[DNT]L'ura's Shield"] = {
1265995,
},
["[DNT]Alleria Jump Charge"] = {
1265998,
},
["Succionar Vacío"] = {
1266000,
},
["Sinfonía de la Noche Eterna"] = {
1266004,
1266005,
1266006,
},
["[DNT] Altars Empowered"] = {
1266010,
},
["Enredo de espinas"] = {
1266013,
},
["[DNT] Baby Grovecrawler Interact"] = {
1266018,
},
["Enjambre de polillas de Aln"] = {
1266020,
1266342,
},
["[dnt] Missiles to targets"] = {
1266039,
1266264,
},
["[DNT] Void Jelly Ping"] = {
1266041,
},
["Imbuir magia vil"] = {
1266043,
1266052,
},
["12.0 Devourer - LLS - Q04a/Q04b - Start Event Send [DNT]"] = {
1266051,
},
["[DNT] Radooni - Spears"] = {
1266055,
},
["Acechar y atacar"] = {
1266069,
},
["Raíz de guerra destruida"] = {
1266071,
},
["Modificadores de sanación"] = {
1266076,
},
["Reptarboledas bebé"] = {
1266080,
},
["Brote de guerra emergente"] = {
1266087,
},
["Disparo de espina"] = {
1266090,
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
["Tranquilizando..."] = {
1266098,
},
["Desarraigando"] = {
1266106,
},
["Portal de desplazamiento"] = {
1266117,
},
["[dnt] On approach start convo"] = {
1266118,
},
["[DNT] Spectral Slash Immunity"] = {
1266120,
},
["[DNT] Phase Extension"] = {
1266136,
},
["Velocidad regenerativa"] = {
1266139,
},
["Cosmetic - Pandaren Drink PA Gourd - Sit Ground"] = {
1266140,
},
["Comiendo sopa SIN SONIDO"] = {
1266144,
},
["Rindiéndose a la cacería"] = {
1266149,
},
["Maldición de inevitabilidad"] = {
1266153,
1266154,
},
["[DNT] 20s to full Energy"] = {
1266157,
},
["Despertando al anciano de la guerra"] = {
1266161,
},
["Rindiéndose a la guerra"] = {
1266172,
},
["Rindiéndose a la llama"] = {
1266173,
},
["Rindiéndose a la victoria"] = {
1266174,
},
["[DNT] Loa Barrier Impact"] = {
1266177,
},
["Pangolín"] = {
1266184,
},
["[DNT] Lorewalking Teleport to Base - Elves End"] = {
1266187,
},
["Desgarrando"] = {
1266190,
},
["Lince"] = {
1266197,
},
["Cuidadores de batalla"] = {
1266206,
1266215,
1266239,
},
["Llamada Crepuscular"] = {
1266213,
},
["Evolución forzada"] = {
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
["Brotes de flor de Luz"] = {
1266230,
},
["[DNT] Flak Missile 01"] = {
1266233,
},
["[DNT] Flak Missile 02"] = {
1266236,
},
["Explosión de flete"] = {
1266250,
},
["[DNT] Flak Missile 03"] = {
1266242,
},
["Bigotesol desplazado"] = {
1266243,
},
["[DNT] Third Area Complete"] = {
1266244,
},
["Florecido"] = {
1266247,
},
["Gravedad debilitada"] = {
1266252,
},
["[DNT] Phantom Despawn Ping"] = {
1266256,
},
["Guja celestial"] = {
1266591,
},
["[DNT] Stormarion Supplies Cosmetic"] = {
1266258,
},
["[DNT] Bubbles Jr Jump"] = {
1266260,
},
["Despertando al anciano protector"] = {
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
1266279,
},
["[DNT] Summon Picker"] = {
1266278,
},
["[DNT] Entity"] = {
1266284,
},
["Vesania enfocada"] = {
1266296,
},
["Rogue Power Bar (Cosmetic)"] = {
1266297,
},
["[DNT][have water visual]Water"] = {
1266298,
},
["Inspiración fanática"] = {
1266299,
},
["Inspirado por el fanatismo"] = {
1266300,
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
["Quemadlo"] = {
1266316,
1266618,
},
["[DNT]Alleria Blasts Door"] = {
1266317,
},
["Sin grilletes"] = {
1266318,
},
["Asalto feral"] = {
1266319,
1266321,
},
["Espinas repelentes"] = {
1266320,
1266322,
},
["Rung [DNT]"] = {
1266323,
},
["Destrozo de alma"] = {
1266330,
},
["Ráfaga del Vacío resonante"] = {
1266338,
},
["[DNT] Prop Hunt: Spellbreaker Outfit"] = {
1266335,
},
["Reclamar espíritus"] = {
1266848,
},
["Desgarro del tobillo"] = {
1266343,
},
["Marra fúngica"] = {
1266347,
},
["Espirales de la Singularidad"] = {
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
["Bomba en picado"] = {
1266366,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit"] = {
1266367,
},
["[DNT] Bubbles Splash"] = {
1266368,
},
["Águila"] = {
1266371,
},
["Voto de fidelidad"] = {
1266383,
},
["[DNT] Prop Hunt: Arcane Ranger Aura"] = {
1266376,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit"] = {
1266377,
},
["Vientos de loa"] = {
1266379,
},
["[DNT] Bubbles Jr RP Event"] = {
1266384,
},
["Increase Ingredient Count by 1 + Roll Another Task [DNT]"] = {
1266385,
},
["Cazacráneos"] = {
1266390,
1266391,
1266396,
},
["AI Cast AoE 8 yd in front of caster"] = {
1266392,
},
["Fingir muerte permanente (desaturar, disolver necro)"] = {
1266393,
},
["Libro de leyes de Anasterian"] = {
1266400,
1266410,
},
["Anular voto"] = {
1266405,
},
["El tiempo vuela"] = {
1266406,
1266415,
1266411,
1266414,
1266528,
1277281,
1277283,
1277286,
1277291,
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
["Ver Libro de leyes de Anasterian"] = {
1266423,
},
["Increase Blessing by 5 [DNT]"] = {
1266434,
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
["Presentando la corona"] = {
1266470,
},
["Terminar"] = {
1266472,
},
["Lanza de flanco"] = {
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
["La invocación"] = {
1266489,
},
["Trampa de viento"] = {
1266491,
},
["Alas de cólera"] = {
1266493,
},
["Primero en llegar, último en irse"] = {
1266497,
1266619,
},
["Blessing Increase to Taplist [DNT]"] = {
1266504,
},
["Huevo"] = {
1266507,
1290738,
},
["[dnt] Idago dressing"] = {
1266518,
},
["[DNT] Flag Decor Tracking"] = {
1266522,
},
["Quemaduras de loa"] = {
1266523,
},
["Velocidad de depredador"] = {
1266524,
},
["[DNT] Sniper Scope Visual"] = {
1266539,
1266540,
},
["Surtido de depredador kaheti"] = {
1266541,
},
["12.0.5 Prop Hunt - Silvermoon SW - LFG NPC - Battlefield - (Group Finder LFG)"] = {
1266547,
},
["Animar a Ani... ¡otra vez!"] = {
1266551,
},
["Bandeja de kebab de draco"] = {
1266555,
},
["Cheer Ani On - O2 - EAB - [DNT]"] = {
1266556,
},
["PH: Prop Hunt - ANY players"] = {
1266557,
},
["Montón de empanadillas mushan"] = {
1266563,
},
["[DNT] Summon Sparring Partner"] = {
1266564,
},
["Sustitución de animación - Forzar caminar var. 1"] = {
1266577,
},
["Restauración Crepuscular"] = {
1266580,
},
["[DNT] Cancel Sparring Partner Aura"] = {
1266589,
},
["Prop Hunt - Tutorial - Become a Chair 00"] = {
1266594,
},
["Desvanecimiento del alma-mundo"] = {
1266596,
},
["[DNT] Zul'jan Speaks"] = {
1266601,
},
["Quemaduras de Jan'alai"] = {
1266602,
},
["Danza de Puñal del Alba"] = {
1266603,
1266607,
1266609,
},
["Housing - Camera (DNT)"] = {
1266605,
1266606,
},
["Sierpe de viento"] = {
1266610,
},
["Añadir fragmentos"] = {
1266611,
},
["Sin bendición"] = {
1266612,
},
["Tiene la daga"] = {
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
["[DNT] Brain Channel - Standing, Inspecting, Thinking"] = {
1266645,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking (Short)"] = {
1266646,
},
["Núcleo de Tormentarion de Maella"] = {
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
["Tomar alma"] = {
1266673,
},
["Alimentar ritual"] = {
1266674,
},
["Espíritu olvidado"] = {
1266679,
1266688,
},
["[DNT] Lightning Strike"] = {
1266683,
1266685,
1266691,
1266693,
},
["Prop Hunt - Quest Choice - Spellbreaker"] = {
1266689,
},
["Huevo de La Fuente del Sol"] = {
1266695,
1266798,
1266807,
},
["[DNT] 11.2.7 Housing - Sound Squisher - Game Object - RTPC Aura"] = {
1266699,
1277476,
1282270,
},
["Manifestación despreciada por Aln"] = {
1266701,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Despawn Invis Wall (Hufton)"] = {
1266705,
},
["Tutorial de señuelo encantado encontrado"] = {
1266707,
},
["Tutorial de señuelo encantado"] = {
1266708,
},
["Máscara ritual temible"] = {
1266710,
},
["Desgarro reflejado"] = {
1266713,
1271955,
1282791,
},
["Santuario silencioso"] = {
1266719,
1266720,
},
["Espiral de paso tranquilo"] = {
1266733,
},
["Volver a la sala de espera (raíz)"] = {
1266737,
},
["Claridad vital"] = {
1266748,
},
["[DNT] Carry Box"] = {
1266750,
},
["Enhorabuena"] = {
1266755,
},
["Rugidos"] = {
1266759,
},
["Canción"] = {
1266760,
},
["Melancolía"] = {
1266761,
},
["Espiritualmente agotado"] = {
1266775,
},
["Imágenes del Vacío"] = {
1266776,
},
["Equip Glaive - Leona as Trainer [DNT]"] = {
1266788,
},
["Caminando por las raíces"] = {
1266797,
1307042,
},
["A través de las gangrevides"] = {
1266799,
},
["Iniquidad de Alzzin"] = {
1266803,
},
["Fruta maligna"] = {
1266805,
},
["Clamaneblina"] = {
1266811,
},
["RP Chat Bubble on Liadrin [DNT]"] = {
1266813,
},
["Notas de muerte"] = {
1266819,
},
["Reunir la Luz"] = {
1266820,
1296952,
},
["Acumulando Vacío"] = {
1266823,
},
["Jabalí anguilabrasada"] = {
1266826,
},
["Chisel Work [DNT]"] = {
1266829,
},
["Infusión de luz del Vacío"] = {
1266839,
},
["Acelerar fatalidad"] = {
1266843,
1266844,
},
["Decrease Blessing by 5 [DNT]"] = {
1266863,
},
["Abriendo nerviosamente..."] = {
1266864,
1266867,
},
["Sombras abrumadoras"] = {
1266883,
},
["Llevándose los tesoros"] = {
1266895,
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
["Bendición crítica"] = {
1266965,
},
["Bendición de celeridad"] = {
1266966,
},
["Bendición de maestría"] = {
1266967,
},
["[DNT] Secret"] = {
1266968,
},
["Bendición de versatilidad"] = {
1266969,
},
["Bendición de poder"] = {
1279753,
},
["Bendición de potencia"] = {
1272300,
},
["Lanzamiento Arcano"] = {
1266981,
},
["Grito fantasmal"] = {
1266989,
},
["Salva reciclada"] = {
1266994,
1266996,
1266999,
},
["Tentáculos emergentes"] = {
1267001,
1267013,
},
["[DNT] Razorgrin Hop"] = {
1267006,
},
["Potion Tray [DNT]"] = {
1267015,
},
["Tótem Corriente tormentosa"] = {
1267016,
1267089,
1267093,
1267120,
},
["Bendición de Decimus"] = {
1267017,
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
["Llamada de la arboleda"] = {
1267029,
},
["Bendición de vitalidad"] = {
1279750,
},
["[DNT] Large traveler trigger controller"] = {
1267037,
},
["Bendición de entereza"] = {
1279751,
},
["Bendición carmesí"] = {
1267041,
},
["Conditional Emote - Wind Channel [DNT]"] = {
1267054,
},
["Bendición de centinela"] = {
1267055,
1267063,
1268669,
},
["[DNT] Health Bar Aura A"] = {
1267083,
},
["[DNT] Health Bar Aura A, Stack Decrease"] = {
1267092,
},
["Iluminar antorcha"] = {
1267094,
1267095,
},
["[DNT] Health Bar Aura B"] = {
1267101,
},
["[DNT] Health Bar Aura B, Stack Decrease"] = {
1267102,
},
["Pigmento de tinte marrón"] = {
1267108,
1269235,
},
["Conditional Emote - Loot [DNT]"] = {
1267116,
},
["Aliento de Jan'alai"] = {
1267123,
1273040,
1275804,
1286857,
1288314,
},
["Parásito de tamaño inusual"] = {
1267125,
},
["Uplift Spirit - Ping Whirlwind [DNT]"] = {
1267128,
},
["Inspirar espíritu"] = {
1267129,
},
["Espíritu inspirador"] = {
1267131,
},
["Suppression [DNT]"] = {
1267132,
},
["Embate de fatalidad"] = {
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
},
["Aparcado"] = {
1267149,
},
["[DNT] Summon Bunny"] = {
1267150,
},
["PLACEHOLDER"] = {
1267157,
},
["Golpes necróticos"] = {
1267161,
},
["Florespora"] = {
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
["[dnt] A Voice Inside: Voidcaster Ping Cosmo Corpses"] = {
1267179,
},
["Estilete tóxico"] = {
1267182,
},
["[DNT] Randomizer: Set 3 DataElements"] = {
1267187,
},
["[DNT]Shock cosmic Anim"] = {
1267190,
},
["Desenfreno de garra del Vacío"] = {
1267191,
1267196,
},
["Gloria de la Vanguardia"] = {
1267203,
1267211,
1267215,
1307639,
},
["Golpe desde arriba"] = {
1267206,
},
["Dedos ágiles"] = {
1267210,
},
["Uplifted Spirit Apply Area Trigger [DNT]"] = {
1267214,
},
["Sensación de peligro"] = {
1267220,
},
["[DNT]Shark eat the murloc"] = {
1267310,
},
["Golpes reflejados"] = {
1267744,
},
["Tentación creciente"] = {
1268058,
},
["Clear all Tasks [DNT]"] = {
1268366,
},
["Increase Blessing by 10 [DNT]"] = {
1268404,
},
["Pigmento de tinte negro"] = {
1268662,
1269228,
},
["Renovación enfurecida"] = {
1268663,
},
["Proyector de pigmento"] = {
1268664,
1268675,
1268683,
},
["[DNT] Locked"] = {
1268665,
},
["Sujetando"] = {
1268667,
},
["Zancada de pigmento"] = {
1268668,
},
["Halo de centinela"] = {
1268672,
},
["[DNT] Collision Sphere"] = {
1268676,
},
["Bendición velada"] = {
1268677,
1268680,
1268681,
1268682,
},
["[DNT] Wagon Seats"] = {
1268685,
},
["Registrando"] = {
1268691,
1290260,
1290360,
},
["[DNT] Decay Ent Cosmetic Belch"] = {
1268692,
1268694,
},
["[DNT] Double Charge Template"] = {
1268697,
1268714,
1268744,
1269080,
},
["Tormenta de polillas de Aln"] = {
1268699,
1268898,
1268933,
1268986,
1269338,
1279971,
1279972,
1283713,
1283717,
1283993,
},
["Ayuda de Zul'jarra"] = {
1268700,
},
["[DNT][No Visual]Check all adds die or not"] = {
1268701,
},
["Llamada magistral"] = {
1268705,
},
["[DNT] Enter Public Transit vehicle"] = {
1268706,
},
["Óculos diabólicos"] = {
1268709,
},
["Miradas asesinas"] = {
1268713,
},
["Ojos de la mente"] = {
1268716,
},
["[DNT] Cosmetic Rutaani BREATH Beam Channel"] = {
1268727,
},
["Task Complete - TT01 [DNT]"] = {
1268747,
},
["Inseguro"] = {
1268749,
},
["Soul Power Begins to Accumulate [DNT]"] = {
1268752,
},
["Spirit Explosion and Projectile Send [DNT]"] = {
1268760,
},
["Pigmento de tinte blanco"] = {
1268770,
1269227,
},
["[DNT] The Pale Eye VFX"] = {
1268771,
},
["Atadura de sombra"] = {
1268772,
},
["Plataforma de salto champiñón de bolsillo"] = {
1268782,
},
["[DNT] Void Supplies Cosmetic"] = {
1268783,
},
["Canalizando fuerza"] = {
1268784,
},
["Elixir del emperador"] = {
1268807,
},
["[DNT] Prop Hunt - Barker Transform - Chair"] = {
1268811,
},
["[dnt] Void Precast and Missiles"] = {
1268814,
},
["Coalescencia neblinosa"] = {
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
["Personalización de eredar"] = {
1268825,
},
["Razas aliadas"] = {
1268829,
},
["(DNT) Arcantina"] = {
1268830,
},
["Ballista Visual (DNT)"] = {
1268833,
},
["(DNT) Housing"] = {
1268834,
},
["[DNT] Destroy Weapon Cosmetic"] = {
1268836,
},
["Añadir armilla luzhogar"] = {
1268846,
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
["[DNT] Kill Credit - Recharging Totem"] = {
1268882,
},
["Avaricia manifiesta"] = {
1268884,
},
["KCP: Collect Tools [DNT]"] = {
1268888,
},
["Recipiente compartido"] = {
1268889,
},
["Aroma del Vacío"] = {
1268891,
},
["KCP: Collect Spare Wood [DNT]"] = {
1268893,
},
["Tirando de suministros"] = {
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
["Pilón del Vacío"] = {
1268928,
},
["Chirrido Cósmico"] = {
1270341,
},
["Tirar de suministros completado"] = {
1268962,
},
["[DNT] Summon Dancer"] = {
1268966,
1268967,
},
["Esconder"] = {
1268971,
1268972,
1268976,
1268977,
1319465,
},
["[DNT] Hide Helm"] = {
1268980,
1268981,
},
["Pigmento de tinte azul"] = {
1268984,
1269226,
},
["Pigmento de tinte verde"] = {
1268985,
1269230,
},
["Pigmento de tinte amarillo"] = {
1268989,
1269234,
},
["Pigmento de tinte naranja"] = {
1268993,
1269233,
},
["Pigmento de tinte rojo"] = {
1268998,
1269229,
},
["Pigmento de tinte cian"] = {
1268999,
1269232,
},
["[DNT] Egg Aura"] = {
1269000,
},
["[DNT] Kill Credit to Pilot"] = {
1269004,
},
["Viajar a la Isla Diente Marfil"] = {
1269005,
1269051,
1269053,
1269065,
},
["[DNT] Put up the tent"] = {
1269006,
},
["Entrando en las llamas"] = {
1269007,
},
["Regurgitar jóvenes"] = {
1269038,
1269040,
},
["Estofado Vilrama suculento"] = {
1269056,
1269118,
},
["Pigmento de tinte morado"] = {
1269057,
1269231,
},
["[DNT] Glow FX"] = {
1269068,
},
["Bendición de la segunda oportunidad"] = {
1269069,
1269073,
1269074,
1269291,
},
["[DNT] Village Aura"] = {
1269070,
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
},
["[DNT] Notes Aura"] = {
1269116,
},
["[dnt] Boss holds elves in stun during combat"] = {
1269122,
},
["[DNT] Metal Orbit"] = {
1269130,
},
["[DNT] Teleport to Fall-Return"] = {
1269134,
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
["[dnt] Elves self-cast combat stun"] = {
1269165,
},
["[DNT] Prop Hunt - Barker Transform - Chest"] = {
1269176,
},
["[DNT] Prop Hunt - Barker Transform - Brazier"] = {
1269180,
},
["[DNT] Prop Hunt - Barker Transform - Easel"] = {
1269182,
},
["[DNT] Prop Hunt - Barker Transform - Harp"] = {
1269184,
},
["Sin cambio de forma"] = {
1269186,
},
["Infundir"] = {
1269187,
},
["[DNT] Prop Hunt - Barker Transform - Stool"] = {
1269189,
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
["[DNT] Shadow Portal"] = {
1269206,
},
["Sonido de entrega de misión de campaña"] = {
1269208,
},
["[DNT] Shadow Portal - State"] = {
1269213,
},
["Bálsamo de raíces"] = {
1269219,
},
["AI Brain - Twilights Blade - Spell Visual: ChannelCastDirected [both hands] (Hufton)"] = {
1269269,
},
["Pasos viles"] = {
1269276,
},
["Un Vacío de curiosidad corrosivo"] = {
1269281,
1269994,
},
["[DNT] In Proximity Trigger"] = {
1269288,
},
["PH: Prop Hunt - Battlefield - 2 players (1v1)"] = {
1269292,
},
["[DNT] Light Orb"] = {
1269303,
},
["Maestro de la guerra"] = {
1269306,
1269307,
1269314,
1269391,
1269394,
},
["Rabia arrasadora"] = {
1269308,
1269309,
1269310,
},
["Reanimar víctimas"] = {
1269317,
1269318,
1269319,
},
["[DNT] Glow"] = {
1269329,
},
["Anim Replacement - New Drunk (No Run)"] = {
1269348,
},
["Mandrágora adormilada"] = {
1300722,
},
["Protección de Zul'jan"] = {
1269357,
},
["[DNT] Cancel Flamethrower Aura"] = {
1269363,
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
["Espíritu de cazador"] = {
1269377,
},
["Fin del templo"] = {
1269390,
},
["[DNT] Tutorial Seeker Statue with Quest Highlight"] = {
1269392,
},
["[DNT]Blood Pool Visual Aura"] = {
1269393,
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
["Interrogatorio nigromántico"] = {
1279241,
1300856,
},
["Tenacidad de los Shul'ka"] = {
1269409,
},
["Poderío de la ofensiva de La Fuente del Sol"] = {
1269410,
},
["Estandarte santificado"] = {
1269411,
1269412,
1269416,
},
["[DNT] Paladin healing effort"] = {
1269414,
},
["Invocar élite del Vacío"] = {
1269415,
},
["[DNT]Boss 3 Caster LT RP Spell"] = {
1269418,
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
["Pinchazo de colmillo"] = {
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
["Nigromancia reciente"] = {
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
["Traición súbita"] = {
1269442,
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
["[DNT] Stop It"] = {
1269461,
},
["[DNT] Cancel Tokka  Aura"] = {
1269463,
},
["Sedal majestuoso de pescador de medianoche"] = {
1269475,
},
["[DNT] Wagon Bot Aura (Razorwind Shores)"] = {
1269481,
},
["Canalizar: haz necrótico hacia el objetivo"] = {
1269482,
},
["Cleanup After Cutscene EKK ZAK [DNT]"] = {
1269483,
},
["Play Scene EKK ZAK [DNT]"] = {
1269484,
},
["Apalizada"] = {
1269486,
},
["Agua azul y cielo azul"] = {
1275730,
},
["Post Teleport Actions [DNT]"] = {
1269490,
},
["KCP: Rootway Taken [DNT]"] = {
1269493,
1284457,
},
["Tótem de Cima del Trueno"] = {
1269495,
},
["Candelabro de cristal draenei"] = {
1269496,
},
["Tótem aterrador de la tribu Avalancha"] = {
1269499,
},
["Lámpara flotante kyriana"] = {
1269502,
},
["Tablilla rúnica maldraxxi"] = {
1269504,
},
["Poción verde gilneana"] = {
1269506,
},
["[DNT] Malignant Portal"] = {
1269511,
1269513,
1269514,
1269515,
},
["Llamada de almas perdidas"] = {
1269512,
},
["Trampa congelante enorme"] = {
1269520,
},
["Mapa gilneano"] = {
1269534,
},
["Buzón gilneano"] = {
1269540,
},
["Esuritus"] = {
1269547,
},
["Mosaico crepuscular de escamas"] = {
1269550,
},
["Molienda de Midnight"] = {
1269575,
},
["Flema volátil"] = {
1269775,
},
["Dragonflight Timewalking Marker"] = {
1269594,
},
["Portal to Nagrand [DNT]"] = {
1269601,
},
["[DNT] Return Fixup"] = {
1269606,
},
["Send Q03 RP Event (DNT)"] = {
1269610,
},
["Esculpiendo"] = {
1279711,
1309606,
},
["Guardián salvaje"] = {
1269614,
1269616,
1269617,
1269619,
1269658,
1270277,
},
["[DNT] Talking Head: ZA Scenario C2 S4"] = {
1269626,
},
["[DNT] 12FX Void Beam, Cosmic -> STATE_OMNI - Beam (MDE)"] = {
1269635,
1284416,
},
["Push Event [DNT]"] = {
1269644,
1269665,
1269666,
1269667,
},
["Poción ritual"] = {
1269646,
},
["Ping Boars [DNT]"] = {
1269672,
},
["Personal Phase - Cleanup [DNT]"] = {
1269688,
},
["[DNT] Charter Signature Credit"] = {
1269717,
},
["Fuente de línea Ley"] = {
1269766,
},
["Rotar interconexión"] = {
1269769,
},
["AI Brain - Time To Go Home (DNT)"] = {
1269771,
1297428,
},
["Deshilachándose"] = {
1269773,
},
["Apply Key Trigger [DNT]"] = {
1269822,
},
["Terror en embestida"] = {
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
["Mirada diabólica"] = {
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
["[DNT] Experience"] = {
1269928,
1318067,
},
["Marcador de anomalías"] = {
1269939,
},
["Wind Channel [DNT]"] = {
1269946,
},
["[DNT] Creature - Self Ping"] = {
1269950,
},
["Hechizo de invocación de Tehd"] = {
1269954,
},
["Toque de color de creador de mitos"] = {
1269961,
},
["Soplos de Akil'zon"] = {
1269969,
},
["[DNT] Dance Region 01"] = {
1269970,
},
["[DNT] Achievement: Blood Elf Transmog"] = {
1269971,
},
["Puente óseo"] = {
1269980,
1270093,
},
["[DNT] Dance Region 03"] = {
1270010,
},
["Agarre del cosmos"] = {
1270013,
},
["Dispelled Anomaly [DNT]"] = {
1270043,
},
["La barrera desciende"] = {
1270063,
},
["Lo que va, viene"] = {
1270067,
1270068,
},
["12.0 Petalwing - Perch"] = {
1270074,
},
["Ola de choque reveladora"] = {
1270088,
},
["Caída lenta de Umbric"] = {
1270095,
},
["Asistencia de Liadrin"] = {
1270096,
1270097,
},
["Monedas para deseos"] = {
1270101,
1270103,
},
["Portal al peligro"] = {
1270126,
},
["Chispa Arcana inestable"] = {
1270166,
1285713,
},
["Cargado por lo Arcano"] = {
1270169,
},
["Clear and Finish Quest (DNT)"] = {
1270172,
},
["Preferencia de Azeroth"] = {
1270181,
},
["Cierre de Tehd y Marius"] = {
1270192,
},
["Adorno de protector kaldorei"] = {
1270193,
},
["Misión del Alto del Asesino"] = {
1270194,
},
["Añadir habitación cuadrada mediana"] = {
1270196,
},
["Añadir habitación octogonal grande"] = {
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
["Perforación salvaje"] = {
1270248,
},
["[DNT] Pylon Missle"] = {
1270256,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable + EmoteTalk (Hufton)"] = {
1270259,
},
["Parálisis incapacitante"] = {
1270264,
},
["AI Brain - Generic - NPCs Interact: Initiator Behavior (Hufton)"] = {
1270266,
},
["Cosmetic - Haranir - WABarrelWalk Carry - 11WE_WILDELVES_STORAGE_SACK05 [DNT]"] = {
1270271,
},
["Tajo en los ojos"] = {
1270276,
},
["[DNT] Harandir Ghost Effect - Friendly"] = {
1270280,
},
["Reanimar muertos"] = {
1270281,
1270282,
1270283,
},
["Cosmic Void Shell [DNT]"] = {
1270288,
},
["Abundance test - aura"] = {
1270289,
},
["División del Vacío"] = {
1270290,
},
["Dispositivo de recuperación"] = {
1270298,
},
["Void Clone Despawn [DNT]"] = {
1270303,
},
["(DNT) Delves"] = {
1270307,
},
["(DNT) Prey"] = {
1270308,
},
["Legado de la Isla Errante"] = {
1270310,
},
["Volver de casa"] = {
1270311,
},
["Encantamiento de monedas menor"] = {
1270333,
},
["Personalización de forestal oscuro"] = {
1270347,
},
["Atuendo de Campeón renegado"] = {
1270348,
},
["Imbuiciones instintivas"] = {
1270350,
},
["Legado de los Lanza Negra"] = {
1270355,
},
["Orbe de sellado"] = {
1270357,
1270391,
1270392,
1270393,
},
["[DNT] Send Event Hannan Flies"] = {
1270379,
},
["Ozono perturbador"] = {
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
["Escudo de llama vil"] = {
1270412,
},
["Hoja incomparable"] = {
1270413,
1270414,
1270416,
},
["Colección de \"tintas\" del Vacío de Leona"] = {
1270423,
},
["Recolección de esencia vital del Vacío"] = {
1270424,
},
["12.0 Z3 - REUSE [DNT]"] = {
1270425,
},
["[DNT] Transition with Conv"] = {
1270437,
1270527,
1270558,
1271893,
},
["Influencia ancestral"] = {
1270446,
},
["Hablavientos"] = {
1270447,
},
["Conocimiento místico"] = {
1270450,
1270453,
},
["Púas de piedra"] = {
1270471,
1270813,
1305950,
1321488,
1321844,
1321847,
},
["[DNT]Ball Duration Visual Aura"] = {
1270458,
},
["Blandón místico del maestro oscuro"] = {
1270459,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected (Hufton)"] = {
1270472,
},
["[DNT] Akil'zon Name Change - If Player Hasn't complete Quest"] = {
1270477,
},
["La poción máh fuerte"] = {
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
["[DNT] Ping Steward"] = {
1270496,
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
["Reacción alquímica"] = {
1270506,
},
["[DNT] Spell Override Test"] = {
1270507,
},
["Suplicar a espíritu"] = {
1270510,
},
["Sombra vengativa"] = {
1270541,
1270542,
},
["Colocando tributo"] = {
1270545,
},
["Ping Cauldron Bunny [DNT]"] = {
1270549,
},
["Estallido de estofado"] = {
1270555,
},
["Marca vengativa"] = {
1270588,
},
["[DNT] Prop Hunt - Match Quest - Warboard"] = {
1270570,
},
["Post Quest [DNT]"] = {
1270581,
},
["Desenfreno total"] = {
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
["Custodio paciente"] = {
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
["Crear pelota"] = {
1270603,
},
["Té tranquilo"] = {
1270621,
},
["[DNT] House Denied Repeat Suppression"] = {
1270622,
},
["Llevar espejo"] = {
1270637,
1270639,
1270640,
},
["Contrabando vil"] = {
1270638,
},
["Pregunta de entrega de peces"] = {
1270649,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected, Right Hand (Hufton)"] = {
1270654,
},
["Entregar peces"] = {
1270655,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Prev"] = {
1270662,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Next"] = {
1270663,
},
["Brillo de espejo"] = {
1270665,
},
["[DNT] PvP Match Participation"] = {
1270679,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Exit"] = {
1270682,
},
["Matar pasajero 1"] = {
1270687,
},
["GENERIC - Adding a Curio to your collection"] = {
1270688,
},
["Conversation: Riverscale [DNT]"] = {
1270694,
},
["[DNT] Talent Tree - Create Trait Config"] = {
1270696,
},
["Barrera deforme"] = {
1270697,
},
["Curse Surge - Immunity Aura Cancelled [DNT]"] = {
1270700,
1270775,
},
["Avaricia de Sanguino"] = {
1270701,
},
["Conclusión rápida"] = {
1270710,
1270843,
1270846,
},
["Euforia violenta"] = {
1270717,
1270731,
},
["Enfoque mortal"] = {
1270718,
},
["[DNT] Prop Hunt - Match Quest - Warboard 2"] = {
1270726,
},
["Soltar espejo"] = {
1270732,
},
["Agarre cósmico"] = {
1270735,
1271457,
1271470,
1271471,
},
["Llave robada"] = {
1270736,
},
["Posiciones avanzadas"] = {
1270737,
},
["{DNT} cancel stolen key"] = {
1270738,
},
["Formación venenosa"] = {
1270743,
1290345,
},
["Presa: dificultad difícil"] = {
1270744,
},
["Presa: dificultad pesadilla"] = {
1270745,
},
["Aullido aturdidor"] = {
1270764,
},
["Argucia de Astalor"] = {
1270768,
},
["Escudo de mando"] = {
1270776,
},
["[dnt] Void UseStanding"] = {
1270787,
},
["[DNT] Misplaced Unit Despawn Timer (1 min)"] = {
1270792,
},
["[DNT] In Turn-in Area"] = {
1270793,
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
["[DNT] Cosmetic - Void Explosion Self"] = {
1270821,
},
["Robar hechizo mejorado"] = {
1270827,
},
["Intercession Player Check [DNT]"] = {
1270831,
},
["Calendario desactivado"] = {
1270833,
},
["Sillón del Incontinental bien iluminado"] = {
1270836,
},
["Fase 01 de calendario"] = {
1270837,
},
["[DNT] Incapacitate Jaz'di"] = {
1270838,
},
["Añadir habitación circular diurna"] = {
1270839,
},
["[DNT] Magnetic Re-pull Cooldown"] = {
1270844,
},
["Confluencia de maná"] = {
1270845,
},
["Eliminar maldición mejorada"] = {
1270847,
},
["Rollo"] = {
1270849,
},
["[DNT] Consecutive Bounce Count"] = {
1270864,
},
["Pensamientos capturados"] = {
1270872,
},
["El Pacto de Plata llega a Lunargenta"] = {
1270874,
1270880,
},
["Soldado resentido"] = {
1270876,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Spellbreaker"] = {
1270877,
},
["Midnight: Final del viaje (temporada 1)"] = {
1270883,
},
["Expulsar veneno"] = {
1270885,
},
["Convergencia en colapso"] = {
1270908,
},
["Enloquecido por el veneno"] = {
1311121,
1311122,
},
["Relic 04 - The Echoless Flame located - Cave Entrance POI Marker Controller [DNT]"] = {
1270897,
},
["Comprobación de quite"] = {
1270902,
},
["Decrease Blessing by 10 - Self-Resurrect [DNT]"] = {
1270909,
},
["Iniciar el Pacto de Plata"] = {
1270911,
},
["Ayuda de Dak'zor"] = {
1270917,
1270920,
},
["[DNT]Ignition"] = {
1270919,
},
["Portal de la Arena Lacravacua"] = {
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
["Defensa de puesto del Vacío"] = {
1270959,
},
["Relic 04 - Containment Ward Beam from Bunny [DNT]"] = {
1270960,
},
["Entregar arma"] = {
1270962,
1270963,
1270964,
1270965,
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
["Ajuar de fuego solar"] = {
1270977,
},
["Divergencia Crepuscular"] = {
1270980,
1270981,
1270982,
},
["Osadía de fuego solar"] = {
1270985,
1285051,
},
["Marcarse a uno mismo para opciones de acciones de Q04A"] = {
1270989,
},
["Q04A Collect Complete - Q04B Complete or Ready to Turn In"] = {
1270991,
},
["¡A defender el frente!"] = {
1270994,
},
["Marcarse a uno mismo para opciones de acciones de Q04B"] = {
1270996,
},
["Q04B Collect Complete - Q04A Complete or Ready to Turn In"] = {
1270997,
},
["Q04B Collect Complete - Q04A Not Complete"] = {
1270999,
},
["Baliza Arcana"] = {
1271003,
},
["Crear concentrador de líneas Ley"] = {
1271005,
1271021,
},
["Relic 04 - Containment Ward Beam from Morta'ka Clone [DNT]"] = {
1271006,
},
["[DNT] Voidwalker Transform VFX"] = {
1271015,
},
["Buscar la liberación"] = {
1271016,
},
["[DNT] Player Immune"] = {
1271018,
},
["[DNT] Player Immune Ends"] = {
1271022,
},
["Salir de forma de lacerante"] = {
1271027,
},
["Iniciar retraso de Hakkar"] = {
1271056,
},
["Iniciar a Hakkar"] = {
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
["Sobrecarga divina"] = {
1271077,
},
["Colisión explosiva"] = {
1271083,
},
["Infusión del Vacío 1"] = {
1271082,
},
["Infusión del Vacío 2"] = {
1271085,
},
["¿Capturado?"] = {
1271086,
},
["Infusión del Vacío 3"] = {
1271087,
},
["Infusión del Vacío 4"] = {
1271088,
},
["[DNT] Catchable Fish - Invis Aura"] = {
1271089,
},
["Garras picadoras"] = {
1271099,
},
["Rugido debilitador"] = {
1271101,
},
["Acuerdo terráneo"] = {
1271104,
},
["Enfoque meditativo"] = {
1271105,
},
["[DNT] Quest Boss Kill Credit to Taplist"] = {
1271109,
},
["\"Déjamelo a mí\" de leyenda: Anulleus"] = {
1271114,
},
["Rugido minúsculo"] = {
1271121,
},
["[DNT] Cancel Auras - Fish Caught"] = {
1271139,
},
["Haz ocular potenciado"] = {
1271144,
},
["Zancada de raíces"] = {
1321053,
},
["Aturdimiento del Vacío"] = {
1271169,
},
["Aparición ensombrecida"] = {
1271172,
1271202,
1271208,
},
["Aparición de furibundo imbuido de Vacío"] = {
1271184,
},
["Furibundo imbuido de Vacío"] = {
1271189,
},
["Atiborramiento de Vacío"] = {
1271194,
},
["[DNT] Chasing Kill Thief"] = {
1271203,
1271204,
},
["Hecho polvo"] = {
1271205,
},
["Cascada estelar"] = {
1271206,
},
["[DNT] Create Hawkstrider"] = {
1271212,
},
["Generador de energía averiado"] = {
1271231,
},
["Módulo de escudo averiado"] = {
1271237,
},
["Unidad de reparación averiada"] = {
1271240,
},
["Iniciar logro"] = {
1271242,
},
["[DNT] Remove Object Aura"] = {
1271906,
},
["Repulsión poderosa"] = {
1271260,
},
["Marejada de penumbra"] = {
1271261,
},
["[DNT] Teleport to Facing"] = {
1271263,
},
["Polimorfia rápida: oveja"] = {
1271265,
},
["Hacer una pregunta postergada"] = {
1271267,
},
["Búsqueda hambrienta"] = {
1271283,
1291444,
1291458,
},
["Respuesta de sacerdote"] = {
1271284,
},
["Generic  Response"] = {
1271285,
},
["Respuesta de brujo y cazador de demonios"] = {
1271287,
},
["[DNT] Unlearn"] = {
1271292,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteEat (Hufton)"] = {
1271293,
},
["Respuesta de paladín"] = {
1271295,
},
["Respuesta de evocador"] = {
1271296,
},
["Brebaje ritual"] = {
1271298,
},
["Alistarse"] = {
1271304,
},
["Disfrutar de la luz de luna"] = {
1271305,
},
["Haz a portal 2"] = {
1271310,
},
["Beam to Portal 3 [DNT]"] = {
1271311,
},
["Beam to Portal 4 [DNT]"] = {
1271313,
},
["Don de Eternus: Protector"] = {
1271318,
},
["Baño de sangre primigenia"] = {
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
["Don de Eternus: Asesino"] = {
1271324,
},
["Don de Eternus: Salvador"] = {
1271325,
},
["[Do Not Translate ] Play Scene"] = {
1271333,
},
["Force Hover and Loc Facing [DNT]"] = {
1271369,
},
["Intercesión disponible"] = {
1271374,
},
["Obra maestra: baluarte"] = {
1271383,
},
["Resaltar Resurrección de batalla"] = {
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
["[DNT] Arcantina Key"] = {
1271405,
},
["Iniciar \"La aventura de Arator\""] = {
1271406,
},
["Martillo del Vacío"] = {
1271409,
},
["[DNT] Tutorial Quest Complete"] = {
1271415,
},
["Construyendo"] = {
1271420,
1272118,
1272129,
1272131,
1272135,
1285756,
1293012,
},
["Unlock Normal [DNT]"] = {
1271434,
},
["Obra maestra: arma"] = {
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
["Efecto visual de combate condicionado"] = {
1271448,
1271452,
1271462,
},
["Ahogar guardia"] = {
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
["Reflejo radiante"] = {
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
["Tiránica"] = {
1271524,
},
["Argucia de Xal'atath"] = {
1271525,
},
["TEST - Underwater Walking"] = {
1271536,
},
["Quemar incienso"] = {
1271538,
1271548,
},
["Resaltar Intelecto Arcano"] = {
1271907,
},
["AI Brain - TwilightsBlade - Spell Visual: ChannelCastOmniUp (Hufton)"] = {
1271539,
},
["Despedazamiento potenciado"] = {
1271540,
},
["Medidor de respiración - 5%"] = {
1271541,
1271542,
1271544,
},
["Incienso de resguardo"] = {
1271545,
},
["[DNT] 12.0 Dungeon - Voidscar Arena - Sound Squisher"] = {
1271546,
},
["20 Energy on Melee Hit [DNT]"] = {
1271550,
1271551,
},
["Activar misión"] = {
1271557,
1271597,
1271708,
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
["[DNT] Vendors Visited - Cover"] = {
1271578,
},
["Cadáver confundido por el Vacío"] = {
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
["Aparador perdido en fase"] = {
1271633,
},
["Garra gemela"] = {
1271635,
1271636,
1271657,
},
["[DNT] Ribbon, Medium"] = {
1271651,
},
["Frenado de despedida"] = {
1271661,
1271662,
1271671,
1271692,
},
["Marcar Decimus de campaña"] = {
1271669,
1271752,
},
["Modo guerra marcado"] = {
1271673,
1271675,
},
["Seta roja sinconcierto"] = {
1287298,
},
["¡A volar!"] = {
1271682,
},
["Desgastado por la nieve"] = {
1271683,
},
["Calmar halcón zancudo"] = {
1271685,
},
["Cosmetic - Talk Set, Upper [DNT]"] = {
1271700,
1271701,
},
["12.0.5 Event - Prop Hunt - ADMIN"] = {
1271706,
},
["Descifrar runas"] = {
1271713,
1271714,
},
["Runa de anclaje"] = {
1271737,
},
["Rajada torbellino"] = {
1271744,
},
["Devorar agonía"] = {
1271745,
1271746,
},
["Lluvia entrópica"] = {
1271747,
1271751,
1281952,
},
["diver test"] = {
1271772,
},
["Llevar cuenco con cangrejo"] = {
1271776,
1271780,
},
["Cielos de Pa'ku"] = {
1271778,
},
["[DNT] Port to Dornogal"] = {
1271779,
},
["Play RTC: CH 5 Q04 Zul'jarra Is Healed (LQM)"] = {
1271801,
},
["Reptador enloquecido por el Vacío"] = {
1271804,
},
["[DNT] Break Stun"] = {
1271805,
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
["Alto del Asesino"] = {
1271821,
1271822,
},
["Set Partner Var TEST (Hufton)"] = {
1271837,
},
["Heridas exacerbadas"] = {
1271839,
},
["Espora de hogar de micomante"] = {
1286908,
1286909,
1286989,
1286990,
1286991,
1286993,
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
["[DNT] Teleport to Sunken Temple"] = {
1271889,
},
["[DNT] Bench Delay 3 seconds"] = {
1271890,
},
["[DNT] Phase-Lost Furniture Drop-off Ping"] = {
1271899,
},
["[DNT] Wrong Object Warning"] = {
1271902,
},
["Resaltar Furia del cielo"] = {
1271904,
},
["[DNT] Housing - Tutorials - Push Back to Adventure"] = {
1271905,
},
["Resaltar Grito de batalla"] = {
1271909,
},
["Resaltar Marca de lo Salvaje"] = {
1271910,
},
["Resaltar Palabra de poder: entereza"] = {
1271911,
},
["Resaltar Bendición del bronce"] = {
1271912,
},
["Cleanup After Cutscene SFO [DNT]"] = {
1271916,
},
["[DNT] Turn-in Trigger: Cradenza"] = {
1271922,
},
["New Warrior Talent [NYI]"] = {
1271924,
},
["Vendaje de batalla"] = {
1271926,
},
["Lanzajabalinas"] = {
1271948,
1277104,
1277108,
},
["Iniciar posición"] = {
1271965,
},
["Victoria por dominación"] = {
1271970,
},
["Dominating Victory [DNT]"] = {
1271971,
},
["[DNT] Visibility"] = {
1271977,
1271979,
},
["Invocar vendedor de las profundidades"] = {
1271983,
1271984,
},
["Salto del campeón"] = {
1271985,
},
["Proyección ren'dorei"] = {
1271986,
},
["Salir del Alto del Asesino - Diálogo de desactivación del modo guerra"] = {
1271989,
1278112,
},
["Almohada perdida en fase"] = {
1271991,
},
["Bandeja de queso perdida en fase"] = {
1271992,
},
["Flamenco decorativo perdido en fase"] = {
1271993,
},
["Silla hecha a mano perdida en fase"] = {
1271994,
},
["Olla perdida en fase"] = {
1271995,
},
["Candelabro perdido en fase"] = {
1271996,
},
["Diarios perdidos en fase"] = {
1271997,
},
["Marido perdido en fase"] = {
1271998,
},
["[DNT] Turn-in Trigger: Pillow"] = {
1271999,
},
["Tejiendo objetos desvinculados"] = {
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
["Fontanería de los etéreos"] = {
1272036,
},
["Tecnología de los etéreos"] = {
1272037,
},
["Hoja de traidor"] = {
1272065,
1272080,
},
["12.0 Z3 - Legends - Relic 07 - Course Client Scene - Delayed Boss Whisper to Mount Up [DNT]"] = {
1272070,
},
["Escabechina"] = {
1272099,
},
["Velocidad atronadora"] = {
1272101,
},
["[DNT] Twilight Cultist Garb"] = {
1272103,
},
["Disfraz astuto"] = {
1272108,
},
["Engañado"] = {
1272110,
},
["[DNT] Scale for Void Assaults"] = {
1272111,
},
["Curse Surge 05 - Scenario Aura"] = {
1272121,
},
["Daga entumecedora"] = {
1272125,
},
["Brebaje paralizante"] = {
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
["Bendición de velocidad"] = {
1279752,
},
["Fabricación de filos"] = {
1272153,
},
["Apagar vela"] = {
1272157,
},
["Energía universal"] = {
1272175,
},
["Pulso excentromágico - Sin comprar"] = {
1272179,
},
["Hacer señuelo - Sin comprar"] = {
1272180,
},
["Encantar señuelo - Sin comprar"] = {
1272181,
},
["Disfraz parcial de cultor Crepuscular"] = {
1272225,
1272226,
},
["Finalizando disfraz"] = {
1272227,
},
["Cogiendo una capucha"] = {
1272228,
},
["[dnt] Q03 - salt ai cast trigger"] = {
1272589,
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
["Garras mutiladoras"] = {
1272265,
},
["Sujetando a Perrón"] = {
1272267,
},
["Desangustiar"] = {
1272269,
1272272,
1272297,
},
["PH: Prop Hunt - Battlefield - 20 players (4v4)"] = {
1272276,
},
["[DNT] Spawn Stolen Red Present - Tutorial Version"] = {
1272278,
},
["Devolviendo a Perrón"] = {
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
["(DNT) Dungeons"] = {
1272292,
},
["(DNT) Raid"] = {
1272293,
},
["(DNT) World Boss"] = {
1272294,
},
["Escudo bendecido por la Luz"] = {
1272298,
},
["Materializando"] = {
1272301,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 01 Jump Charge Dest Extended [DNT]"] = {
1272302,
},
["[DNT] Titanic Failsafe Scene"] = {
1272304,
},
["[DNT] Local Vehicle - Carrying on Back (Cradenza)"] = {
1272309,
},
["Flotación necrótica"] = {
1272314,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 02 Splash Visual [DNT]"] = {
1272316,
},
["Nigromancia Crepuscular"] = {
1272319,
},
["AI Brain - Generic - Spell Visual: Sleep, 2 min"] = {
1272323,
},
["Espuma primordial"] = {
1272325,
1272344,
},
["Voto roto"] = {
1272382,
1272430,
},
["test (hufton)"] = {
1272330,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min | Timer - 02:02"] = {
1272341,
},
["[DNT] Cancel Convo and SAW In Progress Aura"] = {
1272348,
1272360,
},
["Bendición de celo"] = {
1272388,
},
["Bendición de Ori'kassi"] = {
1272351,
},
["Añadir habitación cuadrada grande"] = {
1272357,
},
["[DNT] Run \"Time to Go Home\" after delay"] = {
1272361,
},
["[DNT] Time to Go Home"] = {
1272362,
},
["Enfoque ciego"] = {
1272364,
},
["Poderío celestial"] = {
1272376,
},
["Distorsión estelar"] = {
1272384,
1272458,
1279704,
1279705,
},
["Curse Surge 04 - Scenario Aura"] = {
1272385,
},
["Tridente electrizante"] = {
1280256,
},
["Consagrado al Vacío"] = {
1272410,
},
["[DNT] Local Vehicle - Carrying on Back (Husband)"] = {
1272414,
},
["Espiral de fuego solar"] = {
1272415,
},
["Avatar de reprensión"] = {
1272426,
},
["Avatar de cólera"] = {
1272427,
},
["Avatar de protección"] = {
1272428,
},
["Trozos de mena"] = {
1272429,
1272433,
1275965,
1275967,
},
["Preparando sales"] = {
1272438,
1273026,
},
["[DNT] Kill Credit: Helped Retrieve Objects"] = {
1272442,
},
["Enraizarse e invisibilidad (permanente)"] = {
1272445,
},
["Transferencia de chi"] = {
1272452,
1272454,
},
["Instinto volátil"] = {
1272453,
1272462,
},
["Espíritu de la ensalmadora"] = {
1272471,
},
["Avatar sagrado"] = {
1272478,
1272489,
},
["Spawn Orb [DNT]"] = {
1272537,
},
["Estante de muro de Valdrakken"] = {
1272572,
},
["[DNT] Destroy Summoning Pylon Cosmetic"] = {
1272573,
},
["[DNT] Ping Reinforcements"] = {
1272574,
},
["Estandarte del Corazón del Bosque"] = {
1272575,
},
["Estandarte anillado de aspirante"] = {
1272578,
},
["Velo umbrío"] = {
1272579,
},
["Silla de montar de repuesto gilneana"] = {
1272580,
},
["Alfombra enrollada de escarabajo"] = {
1272588,
},
["Tormentas de adivinación"] = {
1272592,
1280911,
1280912,
},
["Fervor Sagrado"] = {
1272609,
},
["[DNT] Gossip Cooldown Aura"] = {
1272610,
},
["[dnt] 12.0 Z1 - Q03 - Extra Action Button Aura (DAS)"] = {
1272612,
},
["Aplique de sol de Dalaran"] = {
1272614,
},
["Borrar atuendo de transfiguración"] = {
1272615,
1283375,
},
["Canalizar angustia"] = {
1272616,
},
["Empujar volador"] = {
1272650,
1291123,
},
["[DNT] Detect Invis - Quest Zone-Specific 1"] = {
1272661,
},
["Puerta de la cloaca de Dalaran"] = {
1272662,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Full Round [MARKER]"] = {
1272663,
},
["Alegre pared de trenes de Jugarreta"] = {
1272676,
},
["Arma de viento"] = {
1272678,
},
["Atracción acuática"] = {
1272679,
},
["Mazmorra: Aguja Brisaveloz"] = {
1272680,
},
["Agilidad marcial"] = {
1272685,
},
["Artilugio de defensa doméstica"] = {
1272688,
},
["Desgarro sajador"] = {
1272689,
1272726,
},
["Visión umbría"] = {
1272691,
},
["[DNT] Umbral Sight - Distract"] = {
1272692,
},
["Pisotón cénit"] = {
1272694,
1291484,
},
["FX Testing - Enchant Visual [DNT]"] = {
1272695,
},
["Espíritu de la vindicativa"] = {
1272699,
},
["Espíritu de la defensora"] = {
1272700,
},
["[DNT] Misplaced Unit Despawn Timer (30 sec)"] = {
1272706,
},
["Engranaje polivalente de tamaño ajustable"] = {
1272707,
},
["Channel: Shadow Necromancy Ball (With Pool) [DNT]"] = {
1272709,
},
["Vial sin'dorei vidriado"] = {
1272712,
},
["Channel: Void Necro Hands [DNT]"] = {
1272714,
},
["Bolsa de alga estranguladora"] = {
1272715,
},
["Revelar enemigos invisibles"] = {
1272717,
},
["Mazmorra: Frontal de la Muerte"] = {
1272718,
},
["Teach Taxi Nodes - Founders Point - (POC)"] = {
1272721,
1272943,
1272944,
},
["Antorcha del Consejo de la Sombra"] = {
1272723,
},
["Teach Taxi Nodes - Razorwind Shores - (POC)"] = {
1272724,
},
["Mazmorra: Bancal del Magister"] = {
1272725,
},
["Mazmorra: Cavernas de Maisara"] = {
1272727,
},
["Teach Taxi Nodes - Both Neighborhoods - (POC)"] = {
1272728,
},
["Mazmorra: Guarida de Nalorakk"] = {
1272730,
},
["Mazmorra: Valle Cegador"] = {
1272731,
},
["[DNT] Launch Threshold Breadcrumb"] = {
1272732,
},
["[DNT] To Launch or Not to Launch Breadcrumb"] = {
1272733,
},
["Mazmorra: Arena Lacravacua"] = {
1272734,
},
["Mazmorra: Punto de Nexo: Xenas"] = {
1272735,
},
["Aura de corrección de hogares"] = {
1272741,
},
["Engendrando"] = {
1272745,
},
["<DNT> Quest Credit"] = {
1272751,
1272752,
1272835,
1272839,
},
["(DNT) Battlegrounds"] = {
1272757,
},
["[DNT] On Your Plot"] = {
1272762,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min | Timer - 01:30"] = {
1272764,
},
["Wall 4 Trigger"] = {
1272768,
},
["Wall 1 Trigger"] = {
1272774,
},
["Colmillo del tigre"] = {
1272781,
},
["Ascensión venenosa"] = {
1272782,
1272784,
},
["[DNT] AoE Un-Phase"] = {
1272783,
},
["[dnt] Anguish Channeling / Precast"] = {
1272786,
},
["[DNT] Talking Head: ZA Scenario C1 S3"] = {
1272788,
},
["Cosecha de aura"] = {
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
["[DNT] Talking Head: ZA Scenario C4 S2"] = {
1272807,
},
["+1000 p. de aura"] = {
1272811,
},
["+10 000 p. de aura"] = {
1272833,
},
["Aura máxima"] = {
1272834,
},
["-10 000 p. de aura"] = {
1272841,
},
["Legado de los haranir"] = {
1272845,
},
["Ira enloquecida por Aln"] = {
1272846,
},
["Ventaja del aguerrido"] = {
1272849,
1272850,
},
["Normal Prey Kill Cleanup [DNT]"] = {
1272851,
},
["[dnt] Channel: Anguish Beam to Target"] = {
1272860,
},
["[DNT] Holding Arm Bone"] = {
1272865,
},
["Aura de Luz"] = {
1272867,
},
["[DNT] Destroy Summoning Pylon - Ping Bunny"] = {
1272898,
},
["[DNT] Niffen Loamm Wheelpot"] = {
1272901,
},
["[DNT] Niffen Loamm Wheelpot - Giant"] = {
1272940,
},
["[dnt] Summon Coalesced Anguish"] = {
1272945,
},
["Ojo de Antenorian"] = {
1272946,
1272948,
1273005,
},
["Determinación de acechapeces"] = {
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
["Elfo del Vacío cazador de demonios"] = {
1272958,
},
["Curse Surge 02 - Scenario Aura"] = {
1272961,
},
["Fase dos"] = {
1272966,
1280127,
},
["[DNT] Void Power - Update Stacks"] = {
1272969,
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
["El Pasaje Oscuro - Busto parlante de Thalyssra - Paso 2"] = {
1272985,
},
["El Pasaje Oscuro - Busto parlante de Thalyssra - Paso 3"] = {
1272986,
},
["El Pasaje Oscuro - Busto parlante de Thalyssra - Paso 4"] = {
1272987,
},
["Asesino preciso"] = {
1272989,
},
["Añadir habitación circular vespertina"] = {
1273003,
1276735,
},
["Impacto de tromba ponzoñosa"] = {
1273014,
},
["Quietus celeris"] = {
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
["Bajas colaterales"] = {
1273035,
},
["Lanzar calavera"] = {
1273036,
1291574,
},
["Lanzar otro brazo"] = {
1273037,
1291601,
},
["Aliado de la naturaleza"] = {
1273043,
1273065,
1273126,
1273144,
1273145,
1276720,
1281527,
1282474,
},
["Refuerzos Sagrados"] = {
1273058,
1273066,
},
["Botella de alquimista de los arakkoa"] = {
1273064,
},
["Brebaje de alquimista de los arakkoa"] = {
1273070,
},
["Ejecución en masa"] = {
1273075,
},
["Portal a Tormenta Abisal"] = {
1273076,
},
["Portal a Loamm"] = {
1273078,
},
["[DNT] Blood Pool"] = {
1273080,
1277897,
},
["Someterse a Astalor"] = {
1273088,
},
["[dnt] 12.0 Z1 - Q06 - Extra Action Button Aura (DAS)"] = {
1273090,
},
["Escudo de aguaniebla"] = {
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
["Golpe de guerrero de la Luz"] = {
1273099,
},
["<DNT> Egg Warning"] = {
1273100,
1273111,
},
["Complete Ingredients Task - Blessing Increase Cover Spell (ERW)"] = {
1273101,
},
["[DNT] Event Complete - Push Loot"] = {
1273127,
},
["Blessing Visual - Soul Missile [DNT]"] = {
1273142,
},
["Perspicacia letal"] = {
1273147,
1277131,
1277134,
1277136,
},
["(DNT) Arcantina 08 - Nisha and Cyrus"] = {
1273151,
},
["Senda de la estrella fugaz"] = {
1273154,
},
["¡Flagelo de raptor!"] = {
1273155,
1275630,
},
["Presencia necrótica"] = {
1273161,
},
["[DNT] Shoot - Recoil"] = {
1273162,
},
["¡Abundante!"] = {
1273164,
},
["Potenciación de fragmento de la Plaga"] = {
1273298,
},
["[dnt] Q06 Periodic Anguish Missiles Aura"] = {
1273299,
},
["[dnt] 12.0 Z1 - Prey Linear - Q06 - Periodic Anguish at Player"] = {
1273300,
},
["Velocidad de victoria"] = {
1273301,
},
["[dnt] Player Channels Onto Crystal with Astalor"] = {
1273307,
1273310,
},
["Calentado por un fuego frío"] = {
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
["Cacería interminable"] = {
1273319,
},
["Hacer tu ofrenda"] = {
1273321,
},
["Llama de éter"] = {
1273322,
},
["[DNT] Make Offering Boss Emote"] = {
1273325,
},
["¡Persistir!"] = {
1273331,
1283780,
},
["Hibernación"] = {
1273333,
},
["Flujo relajante"] = {
1273337,
1286521,
},
["Momento de simplicidad"] = {
1273340,
},
["Resaltar beneficios de banda con bloqueo ligero"] = {
1273352,
},
["AI Brain - Generic - Spell Visual: Flight Touchdown [SitGroundDown] (Hufton)"] = {
1273355,
},
["Doomsday Messenger Visual"] = {
1273363,
1273364,
},
["Táctica victoriosa"] = {
1273371,
},
["Fase tres"] = {
1273378,
},
["Preparativos fiables"] = {
1273396,
},
["[DNT] Talking Head: Scenario C1 S1"] = {
1273397,
},
["Piedra de hogar de celador del núcleo"] = {
1273403,
},
["Reclamando angustia"] = {
1273407,
1283553,
},
["Fase uno"] = {
1273408,
},
["¡Ritmo glorioso!"] = {
1273418,
},
["Fase cuatro"] = {
1273446,
},
["Fase cinco"] = {
1273452,
},
["Plenitud de permanencia"] = {
1273481,
},
["Aparición periódica"] = {
1273728,
1276347,
},
["Engendro serpenteante"] = {
1273804,
1276351,
},
["Impacto de engendro serpenteante"] = {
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
["Cazador paciente"] = {
1274316,
},
["[DNT] Arcane Dome - On Enter"] = {
1275121,
},
["Trasladador del sagrario"] = {
1275541,
},
["Kill Credit - Reclaim Anguish (DNT)"] = {
1275547,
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
["Plantar incienso"] = {
1275598,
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
["[dnt] 12.0 Z1 - Prey Linear - Q02 - Periodic Anguish at Target"] = {
1275656,
},
["Área de temblor de pantalla"] = {
1275686,
},
["Luxmaster 5000"] = {
1275698,
},
["[DNT] Generic Invis"] = {
1275702,
},
["Eliminar escudos de nexo"] = {
1275708,
},
["Caracol de carreras"] = {
1275717,
1275722,
1275726,
1275727,
},
["Invocación de delfín hambriento"] = {
1275731,
},
["Desaparición de vehículo de delfín"] = {
1275756,
},
["[DNT] Hovering, Wreath, Medium"] = {
1275770,
},
["[DNT] Lost Object Hint Visual - Distant Beacon"] = {
1275772,
},
["Invocar adición 05"] = {
1275783,
1275784,
},
["Entregar correo"] = {
1275790,
1275829,
1276296,
1276316,
1276349,
1276350,
1276362,
1276497,
},
["Rendirse a la guerra"] = {
1275807,
1275808,
1277229,
},
["El peso de la guerra"] = {
1275813,
1275814,
},
["Estampida temeraria"] = {
1275817,
1275818,
},
["[DNT] Kill Credit Area Trigger"] = {
1275819,
},
["Rendirse a la llama"] = {
1275820,
1275821,
1277224,
1284720,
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
["Eliminar cosmético de escudo de nexo"] = {
1275849,
},
["Rendirse al vencedor"] = {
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
["[DNT] Snail Mail Cleanup"] = {
1275891,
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
["Conversación de El despertar de los ancianos"] = {
1275959,
},
["Torbellino maldito"] = {
1275961,
},
["[DNT] Endeavor Cover Aura"] = {
1276064,
},
["[DNT] Update Incense"] = {
1276065,
},
["Salto a lo desconocido"] = {
1276075,
1311901,
},
["Soltar incienso"] = {
1276077,
},
["Presencia del vencedor"] = {
1276084,
},
["Caída desde lo desconocido"] = {
1276090,
1311902,
},
["[DNT] Channel Visual"] = {
1276098,
},
["Despojos de guerra"] = {
1276106,
},
["[DNT] Create Incense Aura"] = {
1276122,
},
["Prole alimentada"] = {
1276125,
},
["[DNT] Fake Quest Shader and Sparkles"] = {
1276154,
1281905,
1304228,
},
["Ráfaga del eficiente"] = {
1276178,
},
["Anosmia"] = {
1276179,
},
["Armed [DNT]"] = {
1276187,
},
["Cambio de turno de guardia"] = {
1276227,
},
["Éxito en el logro"] = {
1276229,
},
["Iniciar \"Reunión de los elfos\""] = {
1276235,
},
["[DNT] Object of Interest Outline"] = {
1276236,
},
["Disfraz de orco de la Arcantina"] = {
1276240,
1276253,
},
["Iniciar \"La batalla del puente\""] = {
1276244,
},
["Iniciar \"El alba de una nueva fuente\""] = {
1276246,
},
["12.0 Local 13 Q03a Accept Hannan Leaves (JKP)"] = {
1276256,
1282413,
},
["Azote de lince de la suerte"] = {
1276284,
},
["Curse Surge 03 - Scenario Aura"] = {
1276295,
},
["Sonar"] = {
1276337,
},
["Babosa venenosa"] = {
1281911,
},
["Vilebranch Totem [DNT]"] = {
1276352,
},
["Montones de huesos"] = {
1276357,
},
["[DNT] Create Key Part"] = {
1276360,
1276431,
},
["Montones de huesos imbuidos"] = {
1276391,
},
["[DNT]Spawn visual"] = {
1276439,
},
["Hora de las entregas"] = {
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
["[DNT] Leyline Visual"] = {
1276513,
},
["[DNT] Has Helped Sniffenseeker 01"] = {
1276546,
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
["Bendiciones de la medicina"] = {
1276570,
},
["Bendiciones de los niños"] = {
1276571,
},
["Bendiciones del abismo"] = {
1276572,
},
["Bendiciones de la pestilencia"] = {
1276573,
},
["Bendiciones de los viajeros"] = {
1276574,
},
["Bendiciones del subterfugio"] = {
1276575,
},
["Bendiciones de la abundancia"] = {
1276576,
},
["Salir del Espacio Desvinculado."] = {
1276577,
},
["Bendiciones del peligro"] = {
1276578,
},
["Bendiciones del crecimiento"] = {
1276579,
},
["[DNT] Exit Phase Wading EAB"] = {
1276580,
},
["[DNT] Unit of Interest Gears (<20 yds)"] = {
1276582,
1313469,
},
["[DNT] Despawn Dolphin"] = {
1276589,
},
["[DNT] Scent Trail 1 Area Fill"] = {
1276590,
},
["Hastío del delfín"] = {
1276591,
},
["Invocación venenosa"] = {
1276603,
},
["Triquiñuela"] = {
1276626,
},
["Salto a nivel 90 de Midnight"] = {
1276629,
},
["Acero centelleante"] = {
1276630,
},
["[DNT] Loa Blessings - Reset"] = {
1276633,
},
["[DNT] Loa Blessings - Unlock"] = {
1276637,
},
["Summon T1 - Soulcaller Spawn"] = {
1276643,
},
["Hacerse el inocente"] = {
1276649,
},
["[DNT]Spirit Encounter Start"] = {
1276656,
},
["Runa vantus: Belo'ren, Hijo de Al'ar"] = {
1276666,
1276669,
},
["[DNT] Test Aura Stacks"] = {
1276668,
},
["Fibra de agonía viviente"] = {
1276677,
1276680,
},
["Combatiente inteligente"] = {
1276679,
},
["Runa vantus: La caída de la medianoche"] = {
1276682,
},
["Runa vantus: L'ura"] = {
1276683,
},
["Runa vantus: Chimaerus, el Dios Inconcebible"] = {
1276685,
1276686,
},
["Runa vantus: Imperador Averzian"] = {
1276687,
1276688,
},
["Expiración de olfatobúsqueda 01"] = {
1276690,
},
["Runa vantus: Vorasius"] = {
1276691,
1276698,
},
["Entrega sin resbalones"] = {
1276694,
1276696,
1276697,
1276703,
},
["Expiración de olfatobúsqueda 02"] = {
1276695,
},
["Expiración de olfatobúsqueda 03"] = {
1276699,
},
["Runa vantus: Rey caído Salhadaar"] = {
1276704,
1276705,
},
["Runa vantus: Vaelgor y Ezzorak"] = {
1276708,
1276709,
},
["Runa vantus: Vanguardia Cegada por la Luz"] = {
1276711,
1276712,
},
["Runa vantus: Corona del Cosmos"] = {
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
["Resurgimiento del heraldo"] = {
1276771,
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
["Ajustando el mundo"] = {
1276787,
},
["Ceca de Ravenholdt"] = {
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
["Plagado de angustia"] = {
1276883,
},
["Aguas peligrosas"] = {
1276885,
1285145,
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
["Transmutar núcleo de Vacío elemental"] = {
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
["Escudo imbuido"] = {
1276945,
},
["Curse Surge 01 - Scenario Aura"] = {
1276953,
},
["[DNT] Arcane Acrobatics - Vehicle Auras NOT USED"] = {
1276957,
},
["Abeja recolectora"] = {
1276965,
1276971,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lil Loa: Summon Text (Hufton)"] = {
1276966,
},
["Icor mutagénico"] = {
1276977,
},
["Remanente del Vacío"] = {
1276978,
1277015,
1277029,
},
["[DNT] Flower Area Trigger"] = {
1276979,
},
["Impacto de icor mutagénico"] = {
1277001,
},
["Invocar conejito de línea Ley averiada"] = {
1277004,
},
["Adjudicación"] = {
1277005,
1277038,
1277046,
},
["Fervor mutagénico"] = {
1277014,
1277028,
},
["Summon T1 - Spawn Young"] = {
1277017,
},
["Suerte esporádica"] = {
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
["[DNT] Terminas Scry Blast Camera Effect"] = {
1277053,
},
["[dnt] Teleport and Kneel"] = {
1277056,
},
["[dnt] Self Kneel 3 seconds"] = {
1277110,
},
["[dnt] Name Override Blood Knight"] = {
1277149,
},
["Instrumento de la divinidad"] = {
1277162,
},
["[DNT] Portal Closed"] = {
1277163,
},
["[DNT] Portal Open"] = {
1277164,
},
["Golpes resquebrajadores"] = {
1277183,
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
["Rondadores saviarrama"] = {
1277243,
},
["Foco del Crepúsculo"] = {
1277264,
},
["Presa: dificultad normal"] = {
1277272,
},
["[DNT] Set Facing"] = {
1277276,
},
["Brisa matinal"] = {
1277302,
},
["Anteojos de técnico"] = {
1277314,
1277316,
1277319,
},
["Resurgimiento del Vacío"] = {
1277320,
},
["KCtP: Visionstone Activated [DNT]"] = {
1277322,
},
["[DNT]Boss 3 Initial Knockback"] = {
1277357,
},
["Puertas del abismo"] = {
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
["La Forja del Vacío"] = {
1277384,
},
["Escudo de flor de Luz"] = {
1277404,
},
["Alapétalo de Orweyna"] = {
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
["Portal a la Ciudadela de la Corona de Hielo"] = {
1277411,
},
["Portal a la Academia Algeth'ar"] = {
1277414,
},
["Portal a Eredath"] = {
1277416,
},
["[DNT]12.0 Dungeon - Generic - Drop PC Combat"] = {
1277432,
},
["Bolsa del alma-mundo"] = {
1277436,
},
["<DNT> Direct"] = {
1277438,
},
["Arsenal de la Luz"] = {
1277443,
},
["Resguardo de chi"] = {
1277444,
},
["Increase Blessing by 9 [DNT]"] = {
1277450,
},
["Conducto activo"] = {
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
["Expulsión de medianoche"] = {
1277561,
1277562,
},
["Learned From You Scene (DNT)"] = {
1277563,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance"] = {
1277568,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance - Confirm"] = {
1277570,
},
["Precisión crítica"] = {
1277572,
},
["[dnt] 12.0 Z4 - Local 14 - Q08 - Cleanup Buffs"] = {
1277594,
},
["Lanzamiento de madera de Luz"] = {
1277649,
},
["Generic - Spawn Alpha (25%)"] = {
1277653,
},
["Orweyna Hates Amarakk Scene (DNT)"] = {
1277656,
},
["Infección temblorosa"] = {
1277661,
},
["Orweyna Can Apologize Scene (DNT)"] = {
1277667,
},
["[DNT] Quest Tracking"] = {
1277680,
},
["¡Arcanoenergizado!"] = {
1277682,
},
["Heraldo"] = {
1277683,
},
["12.0.5 Prop Hunt - End of Game, after looting reward chest"] = {
1277695,
},
["[DNT] Cosmetic Phase Aura - Eshaye 2"] = {
1277698,
},
["Un poco de dolor"] = {
1277700,
},
["[DNT] Talking Head: ZA Scenario C1 S1"] = {
1277703,
},
["Es un tesoro para otros"] = {
1277704,
},
["Llama fluida"] = {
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
["Bestias de gran valor"] = {
1277733,
},
["[DNT] Dark Orb"] = {
1277735,
},
["Buscamentes"] = {
1277744,
1278116,
1278123,
1278126,
1278127,
},
["Esporacargado"] = {
1277747,
},
["Fuego de cobertura"] = {
1277749,
},
["[DNT] Energy Portal"] = {
1277768,
},
["[DNT] Ethereal Energy Beam"] = {
1277771,
},
["Lanzar caja torácica"] = {
1277772,
1291596,
},
["Motivación abrasadora"] = {
1277797,
1279157,
},
["Wind Beam - [DNT]"] = {
1277786,
},
["Conversación de esquife"] = {
1277789,
},
["Never Say Sorry Scene (DNT)"] = {
1277793,
},
["Corte brutal"] = {
1277799,
},
["Thisalee And Zen'Tabra Scene (DNT)"] = {
1277800,
},
["Llevando batería etérea"] = {
1277801,
},
["Tirar batería"] = {
1277802,
1278135,
1295003,
},
["Cortador preciso"] = {
1277804,
},
["Demonic Portal <DNT>"] = {
1277805,
1277806,
},
["Return and Ceremony Scene (DNT)"] = {
1277807,
},
["Tajos fieros"] = {
1277809,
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
["Agotar deflectores de energía"] = {
1277869,
},
["[DNT] Summon Ethereal Battery"] = {
1277871,
},
["[DNT] Place Battery on Mech's Back"] = {
1277873,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Spawn Spell (Hufton)"] = {
1277878,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Instakill (Hufton)"] = {
1277884,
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
["Entrando..."] = {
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
["[DNT] Holding Ingredients"] = {
1277938,
},
["[DNT] Incense Materials Cover Spell"] = {
1277939,
},
["Zul'jan Dialog (DNT)"] = {
1277948,
},
["Branquiapez"] = {
1277952,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Exit"] = {
1277973,
},
["Glow [DNT]"] = {
1277974,
},
["Sujetando lanza"] = {
1278002,
},
["Energizar de Fractillus"] = {
1278007,
},
["[DNT] Has Helped Sniffenseeker - Always On"] = {
1278021,
},
["[DNT] Sniffenseeker Always On Cover"] = {
1278025,
},
["Triturador de carne"] = {
1278027,
},
["Are We the Baddies Scene (DNT)"] = {
1278036,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5] NO WORLD TEXT"] = {
1278046,
},
["Deflectores potenciados"] = {
1278057,
},
["[DNT] Channel: Read Floating Book, Troll Lich"] = {
1278058,
},
["Channel: Ethereal Arcane Beam to Target [DNT]"] = {
1278059,
},
["Salva eterna"] = {
1278065,
1278066,
},
["[DNT] Aln Visibility"] = {
1278069,
},
["[DNT] Dead, Random Pose"] = {
1278070,
},
["[DNT] Random Arcane Charge"] = {
1278072,
},
["Falla Ley inestable"] = {
1278074,
},
["Serpientes contagiadas"] = {
1278078,
},
["[DNT] Adjustment"] = {
1278081,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Necklace in hand (DAS)"] = {
1278087,
},
["[DNT] Restrain Ultradon"] = {
1278089,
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
["Dormir en área (TEST)"] = {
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
["Despeño en picado"] = {
1278147,
},
["Fauces del Vacío caóticas"] = {
1278151,
1278152,
},
["Emparejar cartas"] = {
1278155,
},
["Exponiendo líneas Ley"] = {
1278211,
},
["Siphoning Visual"] = {
1278212,
},
["Proyectos de aprendizaje"] = {
1278216,
},
["[FdS] Reproducir película"] = {
1278217,
},
["Locura por los champiñones"] = {
1278218,
},
["Supervivientes de la Guardia de las Sombras"] = {
1278219,
},
["Cosmetic Healing Touch (Caster)"] = {
1278222,
},
["Cosmetic Healing Touch (Target)"] = {
1278224,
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
["Tránsito singular"] = {
1278244,
},
["[DNT] Credit: Three Jump"] = {
1278255,
},
["[dnt] 12.0 Z4 - Local 01 - Q04 - Player pings eggs on contact (DAS)"] = {
1278259,
},
["Accesorios para rituales"] = {
1278260,
},
["[DNT] Fire Clean Ping"] = {
1278261,
},
["[DNT] Oil Burn"] = {
1278266,
},
["Cambiar posición de viga alta"] = {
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
["Purificando altar"] = {
1278275,
1278928,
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
["[DNT]Affix Cast"] = {
1278763,
1284788,
},
["Aguja escarlata de Benthar"] = {
1278764,
1287463,
},
["[DNT] Skip Midnight Intro - Flag Campaign"] = {
1278767,
},
["Zarcillos"] = {
1278771,
},
["Bendiciones malévolas"] = {
1278772,
1291098,
},
["Peligros periféricos"] = {
1278774,
},
["Alarmas mágicas"] = {
1278775,
1291112,
},
["Tesoros en lo más hondo"] = {
1278776,
},
["[dnt] 12.0 Z4 - Local 05 - Q03 - Boss Cave (DAS)"] = {
1278778,
},
["[DNT] Skip Midnight Intro - Teleport"] = {
1278779,
},
["Manifestaciones"] = {
1278786,
1291110,
},
["Temple natural"] = {
1278789,
1278800,
},
["[DNT] Door VFX, Z1 Unique"] = {
1278791,
},
["Amistoso"] = {
1278793,
1310432,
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
["[DNT] Chloe Test"] = {
1278885,
},
["Guía onírica"] = {
1278886,
1278914,
1292031,
},
["Tubería de energía: explosión"] = {
1278890,
},
["Cosmético de teletransporte de fuera de zona"] = {
1278911,
},
["Activador de fuera de zona"] = {
1278912,
},
["[DNT] Skip Eversong Intro - Flag Campaign"] = {
1278916,
},
["Aspecto de jugador"] = {
1278961,
},
["[DNT] Reuse"] = {
1278962,
},
["Aspecto de jugador de vehículo"] = {
1278966,
},
["Chirrido convulso"] = {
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
["Establecer objetivo apoderado"] = {
1278993,
1297518,
},
["[DNT] Housing - Treasure Spawned - Alliance"] = {
1279027,
},
["[DNT] Housing - Treasure Spawned - Horde"] = {
1279048,
},
["Barril energizado"] = {
1279049,
},
["[DNT] Cancel Treasure Aura - Horde"] = {
1279060,
},
["¡Fragmentos de Dundun!"] = {
1279071,
},
["Estandarte de la Hueste de la Devoración"] = {
1279076,
},
["[DNT] Force Resurrection"] = {
1279077,
},
["[DNT] Attack Ethereal"] = {
1279101,
1279105,
},
["Invocación de Ula"] = {
1279107,
},
["Túnel activo"] = {
1279108,
},
["Null Zone Ramp - Sound Only"] = {
1279111,
},
["[DNT] Hookshot Landing"] = {
1279113,
},
["Salto de Ula"] = {
1279114,
},
["[DNT] Altar Empowered"] = {
1279115,
1279116,
1279117,
1279119,
},
["Agonía purificada"] = {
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
["Festín Ley"] = {
1279121,
},
["[DNT] Convert Accolade Fragments to Field Accolades"] = {
1279122,
},
["Channel: Confused Sleep (With Aggro Change) - Breath"] = {
1279139,
},
["Máscara compañera"] = {
1279144,
},
["Start Event + Cast Summon [DNT]"] = {
1279160,
},
["[DNT] Cancel Treasure Aura - Alliance"] = {
1279182,
},
["Caparazón de arenisca"] = {
1279185,
1279224,
1280163,
},
["Sadismo delicioso"] = {
1279216,
},
["Convo if Condition Met [DNT]"] = {
1279192,
},
["[DNT] Hookshot Landing Knockback and Parachute"] = {
1279199,
},
["Activador de área de rampa"] = {
1279201,
},
["[DNT] Force Abandon Breadcrumb"] = {
1279210,
},
["[DNT] 1. Maintain Skiff Summon"] = {
1279220,
1290761,
},
["[DNT] 2. Skiff Summon"] = {
1279222,
1290762,
},
["Cadáver soltado"] = {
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
["Seguido por el mal"] = {
1279344,
},
["[DNT] Arcane Dome - Miniboss"] = {
1279349,
},
["Lugar de ritual"] = {
1279351,
},
["Vinculación tóxica"] = {
1279357,
1279991,
1286190,
1309344,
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
["Aura genérica"] = {
1279370,
},
["[DNT] Dead Add Visual Area Trigger"] = {
1279372,
1279373,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Spawn Spell"] = {
1279381,
},
["[DNT] Voidling Progress"] = {
1279385,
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
["Presencia maldita"] = {
1279409,
1282280,
1303790,
},
["Temporizador de Enfurecer"] = {
1279411,
},
["[DNT]Start"] = {
1279415,
1279416,
},
["[DNT] FlyChannelCastOmni"] = {
1279421,
},
["Llevando el fármaco fúngico"] = {
1279438,
},
["Cosmetic - TRIBUTE - Jeff Liu - Jheff's Fel Soul Shards [DNT]"] = {
1279442,
},
["Técnica secreta mejorada"] = {
1279444,
},
["[DNT] Teleport Conditional"] = {
1279445,
},
["[DNT] Landlord Shield Attach"] = {
1279457,
},
["Carrerón Lanza Negra"] = {
1279458,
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
["Alimentar al Vacío"] = {
1299724,
},
["[DNT] Flag Level Up Campaign"] = {
1279520,
1279948,
},
["Después de Arator"] = {
1279525,
},
["[DNT] Arcane Dome - Summoned Collision"] = {
1279583,
},
["8438"] = {
1279585,
},
["[DNT] Arcane Dome - Miniboss - Summoned Collision"] = {
1279595,
},
["Runa de Orbes tocados por el Vacío"] = {
1286690,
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
["Runa de Autoalivio"] = {
1279603,
},
["Runa de Caparazón contaminado por el Vacío"] = {
1279604,
},
["Runa de Reflejos de lince"] = {
1279605,
1287978,
},
["Runa de Poder crítico"] = {
1279609,
1287772,
},
["Runa de Celeridad ardiente"] = {
1279610,
1287774,
},
["Runa de Astucia magistral"] = {
1279612,
1287771,
},
["Runa del guerrero versátil"] = {
1279613,
1287770,
},
["Runa de Sobrecarga"] = {
1279614,
},
["Runa de Energía residual"] = {
1279615,
},
["Runa de ecos"] = {
1279616,
1289063,
},
["[DNT] Bounds"] = {
1279617,
},
["[DNT] Toss Battery - Impact Step Credit Check"] = {
1279618,
},
["Algo que decir"] = {
1279619,
},
["Cosmetic - Arcane Teleport In"] = {
1279621,
1295591,
},
["Reflejo sangriento"] = {
1279633,
},
["Jin'dan dice"] = {
1279658,
},
["Protocolo defensivo"] = {
1279669,
},
["Llevando una célula de maná sobrecargada"] = {
1279687,
1279689,
1282371,
1283545,
},
["Hidratando"] = {
1279690,
1283404,
},
["Generación de portal"] = {
1279693,
},
["Portal a las Tierras de la Peste del Oeste"] = {
1279696,
},
["[DNT] Skip Midnight Intro - Flag Campaign - No Teleport"] = {
1279707,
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
["Objetivo de torretas de la Tormenta del Vacío"] = {
1279714,
1279716,
},
["Grof sobre Zul'jan"] = {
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
["Tokka sobre los desaparecidos"] = {
1279759,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [1] NO WORLD TEXT"] = {
1279762,
},
["Fuegos artificiales de la puerta de la carrera"] = {
1279765,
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
["Maintain Aura: Farstrider Scout [DNT]"] = {
1279780,
},
["Mensaje urgente de explorador errante"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["Paracaídas ganchomóvil"] = {
1279801,
},
["Canalizar: Estrangular"] = {
1279803,
},
["Necro Explosion - Destroyed [DNT]"] = {
1279804,
},
["Mara'kor dice"] = {
1279814,
},
["[DNT]Player Check"] = {
1279817,
},
["[DNT]Player Check Ping"] = {
1279818,
},
["Cancelar aura bloqueadora"] = {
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
["Inspiración ancestral"] = {
1279935,
},
["Portal a la Carrera Lanza Negra"] = {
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
["Recuperar concentradores de líneas Ley para activar"] = {
1279951,
},
["Extracción cartilaginosa"] = {
1279953,
1287683,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
},
["Tesoros de las zonas profundas"] = {
1279964,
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
["Arcoíris"] = {
1280007,
1280077,
1280149,
},
["Sit (Chair) + Floating Wine [DNT]"] = {
1280014,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags - Your Personal"] = {
1280019,
},
["Player Checker [DNT]"] = {
1280025,
1280026,
},
["[DNT] Venom  Creation - Fire"] = {
1280037,
},
["Traicionar mentor"] = {
1280042,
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
["Corredor Lanza Negra"] = {
1280078,
1280079,
},
["Carga magnetostática"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["Bendiciones"] = {
1280098,
},
["Alentando tropas"] = {
1280103,
},
["Fragmento descomunal"] = {
1280125,
},
["[DNT] Fixate on Pit"] = {
1280108,
1280111,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Stuns - Your Personal"] = {
1280110,
},
["Solo la cabeza"] = {
1280114,
},
["[DNT] Talking Head: Scenario C2 S3"] = {
1280123,
},
["Rastro arcoíris"] = {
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
["Familiar de llamas de Ofi"] = {
1280143,
},
["Invocar familiar de llamas de Ofi"] = {
1280144,
},
["Hover Bob [DNT]"] = {
1280145,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 10  stacks)"] = {
1280148,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 20  stacks)"] = {
1280152,
},
["Extracción cartilaginosa (versión de máscara)"] = {
1280153,
},
["Marcar máscara de Ofi"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["Choque cáustico"] = {
1280161,
1280534,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["Augurio abundante"] = {
1280165,
},
["Giro arcoíris"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["Erosionado"] = {
1280187,
},
["Ráfaga maligna"] = {
1280199,
},
["A por ella..."] = {
1280190,
},
["Zul'jan - Poscinemática"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["Gracia saltarina"] = {
1280206,
1280208,
1280209,
1280210,
1284989,
},
["[DNT] Have Bees"] = {
1280272,
},
["[DNT] Need Bees"] = {
1280277,
},
["[DNT] Bee Hint"] = {
1280279,
},
["Iniciar movimiento"] = {
1280280,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Periodic > Missile > Summon"] = {
1280283,
},
["[DNT] Magnostatic Charge Share (current target - 5 stacks)"] = {
1280284,
},
["Renombre con la Tribu Amani"] = {
1280327,
},
["Renombre con los Hara'ti"] = {
1280328,
},
["Renombre con la Singularidad"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["Portal a la Gran Carrera de Gnomeregan"] = {
1280335,
},
["[DNT] Bloodied Corpse"] = {
1280391,
},
["Spell Visual"] = {
1280396,
},
["Test Item [DNT] - While X is poisoned - Buff"] = {
1280397,
},
["Trizado del alba"] = {
1280401,
},
["Test Item [DNT] - When X is poisoned - Label"] = {
1280404,
},
["Test Item [DNT] - When X has poison dispelled - Dummy Tracker"] = {
1280420,
},
["[DNT] Construction Placement Visual State with Requirement Calls"] = {
1280426,
},
["Silenciamiento neural"] = {
1280436,
},
["Aviso de jefe - Crítico"] = {
1280439,
},
["Aviso de jefe - Intermedio"] = {
1280440,
},
["Aviso de jefe - Leve"] = {
1280441,
},
["[DNT] Charter Complete"] = {
1280446,
},
["Proyector gnomático"] = {
1280615,
},
["[DNT] Grant Kill Credit To Self - Turn in Hen"] = {
1280450,
},
["jktest1a"] = {
1280454,
},
["Listo para girar"] = {
1280462,
},
["Giro de trol"] = {
1280465,
},
["[DNT] slip ping - current target"] = {
1280466,
},
["Mood - Inky Blackness [DNT]"] = {
1280480,
},
["[DNT] Construction Area Trigger [Special Action Button]"] = {
1280489,
},
["¡A construir!"] = {
1280491,
1280869,
1280884,
},
["[DNT] Construction Special Action Aura"] = {
1280492,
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
["Capa de contrabandista"] = {
1280541,
},
["Mantón de agente de Lunargenta"] = {
1280542,
},
["Manteo de explorador"] = {
1280543,
},
["Protector bordado de errante"] = {
1280544,
},
["Manteo templado en sangre"] = {
1280545,
},
["Sudario de rompechizos"] = {
1280546,
},
["Pulir arma"] = {
1280547,
},
["Vanguardia de la Luz"] = {
1280554,
},
["Baúl de suministros"] = {
1280556,
},
["Mohopié despreciable"] = {
1280560,
},
["Construcción improvisada"] = {
1280562,
},
["[DNT] BCT Lines"] = {
1280567,
},
["[DNT] Cosmetic - Anim Kit"] = {
1280589,
},
["Area Trigger + Spell Visual"] = {
1280593,
},
["[DNT] Endeavor Available - Alliance"] = {
1280596,
},
["[DNT] Endeavor Available - Horde"] = {
1280597,
},
["Salud reducida"] = {
1280600,
},
["Proyección gnómica"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["Atavío del compendio Platasol"] = {
1280609,
},
["Teletransporte de mojo"] = {
1280612,
},
["[DNT] Gnome More Please"] = {
1280620,
},
["Alex Test Aura [DNT]"] = {
1280621,
},
["[DNT] Fall"] = {
1280628,
},
["Buceador - CANCELAR/REESTABLECER puntos"] = {
1280630,
},
["¡Listo para explotar!"] = {
1280640,
},
["¡Poder de gnomo!"] = {
1280642,
1283443,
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
["Furia de la madre sierpe"] = {
1280852,
1282454,
},
["[DNT] Drowned"] = {
1280867,
},
["Secuestrar taumaturgo"] = {
1280870,
},
["Flujo tóxico"] = {
1280871,
1289523,
1289543,
1289553,
1291440,
},
["Regeneración del Vacío"] = {
1280880,
},
["[DNT] Boss Defeated"] = {
1280890,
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
["Apuesta de depredador"] = {
1280905,
},
["Espuma salada asfixiante"] = {
1281536,
1281537,
1281542,
1281544,
1281663,
1293473,
},
["[DNT]Despicable Putristalk"] = {
1280909,
},
["Update Zone Aura [DNT]"] = {
1280921,
},
["Precipitaciones ligeras"] = {
1280926,
},
["[DNT] Build! Special Action Highlight"] = {
1280927,
},
["[DNT] Construction Area Trigger [Empty]"] = {
1280937,
},
["[DNT] Bound"] = {
1280941,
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
["[DNT] Strangulate"] = {
1280954,
},
["[DNT]Despawn Visual"] = {
1280955,
},
["[DNT] Talking Head: ZA Scenario C4 S3"] = {
1280956,
},
["[DNT] Kill Self"] = {
1280959,
},
["Maestría de actitudes"] = {
1280961,
},
["Añadir aguja recia"] = {
1280962,
},
["Añadir aguja elegante"] = {
1280964,
},
["Añadir chimenea extravagante"] = {
1280965,
},
["Añadir chimenea acampanada"] = {
1280966,
},
["Añadir chimenea con alas recia"] = {
1280967,
},
["Añadir chimenea regia"] = {
1280968,
},
["Añadir chimenea con alas"] = {
1280969,
},
["Añadir buhardilla abovedada"] = {
1280970,
},
["Añadir buhardilla regia"] = {
1280971,
},
["Añadir ventana de fénix regia"] = {
1280972,
},
["Añadir ventana de fénix abovedada"] = {
1280973,
},
["Añadir entrada sobria"] = {
1280974,
},
["Añadir entrada grandiosa"] = {
1280975,
},
["Añadir entrada elegante"] = {
1280976,
},
["Añadir tejado abovedado"] = {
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
["Añadir grabado"] = {
1280978,
1280989,
1280990,
},
["Añadir tejado con facetas"] = {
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
["Añadir artesano"] = {
1280980,
1280986,
1280995,
},
["Añadir arcos"] = {
1280981,
1280987,
1280993,
},
["Añadir tejado escalonado"] = {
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
["Añadir ventana afiligranada"] = {
1280996,
},
["Añadir ventana con jardinera"] = {
1280997,
},
["Añadir ventana con alas"] = {
1280998,
},
["Añadir buhardilla elegante"] = {
1280999,
},
["Añadir aguja sencilla"] = {
1281000,
},
["Añadir aguja con facetas"] = {
1281001,
},
["Añadir aguja arqueada"] = {
1281002,
},
["Añadir ventana de fénix abovedada - Ciruela"] = {
1281004,
},
["Añadir ventana de fénix regia - Ciruela"] = {
1281005,
},
["Añadir ventana de fénix abovedada - Carbón"] = {
1281006,
},
["Añadir ventana de fénix regia - Carbón"] = {
1281007,
},
["Añadir ventana de fénix abovedada - Esmeralda"] = {
1281008,
},
["Añadir ventana de fénix regia - Esmeralda"] = {
1281009,
},
["Añadir ventana de fénix abovedada - Océano"] = {
1281011,
},
["Añadir ventana de fénix regia - Océano"] = {
1281012,
},
["Añadir ventana de fénix abovedada - Zafiro"] = {
1281014,
},
["Añadir ventana de fénix regia - Zafiro"] = {
1281015,
},
["Añadir buhardilla regia - Ciruela"] = {
1281016,
},
["Añadir buhardilla regia - Carbón"] = {
1281017,
},
["Añadir buhardilla regia - Esmeralda"] = {
1281018,
},
["Añadir buhardilla regia - Océano"] = {
1281019,
},
["Añadir buhardilla regia - Zafiro"] = {
1281020,
},
["Añadir aguja arqueada - Ciruela"] = {
1281021,
},
["Añadir aguja arqueada - Carbón"] = {
1281022,
},
["Añadir aguja arqueada - Esmeralda"] = {
1281023,
},
["Añadir aguja arqueada - Océano"] = {
1281024,
},
["Añadir aguja arqueada - Zafiro"] = {
1281025,
},
["Añadir buhardilla elegante - Ciruela"] = {
1281027,
},
["Añadir buhardilla abovedada - Ciruela"] = {
1281028,
},
["Añadir buhardilla elegante - Carbón"] = {
1281029,
},
["Añadir buhardilla abovedada - Carbón"] = {
1281030,
},
["Añadir buhardilla elegante - Esmeralda"] = {
1281031,
},
["Añadir buhardilla abovedada - Esmeralda"] = {
1281032,
},
["Añadir buhardilla elegante - Océano"] = {
1281033,
},
["Añadir buhardilla abovedada - Océano"] = {
1281034,
},
["Añadir buhardilla elegante - Zafiro"] = {
1281035,
},
["Añadir buhardilla abovedada - Zafiro"] = {
1281036,
},
["Añadir aguja sencilla - Ciruela"] = {
1281038,
},
["Añadir aguja con facetas - Ciruela"] = {
1281039,
},
["Añadir aguja recia - Ciruela"] = {
1281040,
},
["Añadir aguja elegante - Ciruela"] = {
1281041,
},
["Añadir aguja sencilla - Carbón"] = {
1281042,
},
["Añadir aguja con facetas - Carbón"] = {
1281043,
},
["Añadir aguja recia - Carbón"] = {
1281044,
},
["Añadir aguja elegante - Carbón"] = {
1281045,
},
["Añadir aguja sencilla - Esmeralda"] = {
1281046,
},
["Añadir aguja con facetas - Esmeralda"] = {
1281047,
},
["Añadir aguja recia - Esmeralda"] = {
1281049,
},
["Añadir aguja elegante - Esmeralda"] = {
1281050,
},
["Añadir aguja sencilla - Océano"] = {
1281051,
},
["Añadir aguja con facetas - Océano"] = {
1281052,
},
["Añadir aguja recia - Océano"] = {
1281053,
},
["Añadir aguja elegante - Océano"] = {
1281054,
},
["Añadir aguja sencilla - Zafiro"] = {
1281056,
},
["Añadir aguja con facetas - Zafiro"] = {
1281057,
},
["Añadir aguja recia - Zafiro"] = {
1281058,
},
["Añadir aguja elegante - Zafiro"] = {
1281060,
},
["Añadir entrada elegante - Ciruela"] = {
1281112,
},
["Añadir entrada elegante - Carbón"] = {
1281113,
},
["Añadir entrada elegante - Esmeralda"] = {
1281114,
},
["Añadir entrada elegante - Océano"] = {
1281115,
},
["Añadir entrada elegante - Zafiro"] = {
1281116,
},
["Añadir entrada grandiosa - Ciruela"] = {
1281117,
},
["Añadir entrada grandiosa - Carbón"] = {
1281118,
},
["Añadir entrada grandiosa - Esmeralda"] = {
1281119,
},
["Añadir entrada grandiosa - Océano"] = {
1281120,
},
["Añadir entrada grandiosa - Zafiro"] = {
1281121,
},
["Añadir chimenea de piedra - Nuez moscada"] = {
1281125,
},
["Añadir chimenea de piedra - Óxido"] = {
1281126,
},
["Añadir chimenea de piedra - Océano"] = {
1281127,
},
["Añadir chimenea de piedra - Mostaza"] = {
1281128,
},
["Añadir chimenea de piedra - Bosque"] = {
1281129,
},
["Añadir entrada de chatarra - Nuez moscada"] = {
1281130,
},
["Añadir entrada de chatarra - Óxido"] = {
1281132,
},
["Añadir entrada de chatarra - Océano"] = {
1281133,
},
["Añadir entrada de chatarra - Mostaza"] = {
1281134,
},
["Añadir entrada de chatarra - Bosque"] = {
1281135,
},
["Añadir entrada de puente levadizo - Óxido"] = {
1281136,
},
["Añadir entrada de puente levadizo - Nuez moscada"] = {
1281137,
},
["Añadir entrada de puente levadizo - Océano"] = {
1281138,
},
["Añadir entrada de puente levadizo - Mostaza"] = {
1281139,
},
["Añadir entrada de puente levadizo - Bosque"] = {
1281140,
},
["Añadir entrada cubierta - Nuez moscada"] = {
1281141,
},
["Añadir entrada cubierta - Óxido"] = {
1281142,
},
["Añadir entrada cubierta - Océano"] = {
1281143,
},
["Añadir entrada cubierta - Mostaza"] = {
1281144,
},
["Añadir entrada cubierta - Bosque"] = {
1281145,
},
["Añadir forestal"] = {
1281146,
1281149,
1281152,
},
["Añadir adornado"] = {
1281147,
1281150,
1281153,
},
["Añadir piedra"] = {
1281148,
1281151,
1281154,
},
["Añadir chimenea forestal - Violeta"] = {
1281155,
},
["Añadir chimenea forestal - Nuez moscada"] = {
1281156,
},
["Añadir chimenea forestal - Bosque"] = {
1281157,
},
["Añadir chimenea forestal - Ciruela"] = {
1281158,
},
["Añadir chimenea forestal - Océano"] = {
1281159,
},
["Añadir chimenea forestal - Ocre"] = {
1281160,
},
["Añadir chimenea de reliquia alta - Violeta"] = {
1281161,
},
["Añadir chimenea de reliquia alta - Nuez moscada"] = {
1281162,
},
["Añadir chimenea de reliquia alta - Bosque"] = {
1281163,
},
["Añadir chimenea de reliquia alta - Ciruela"] = {
1281164,
},
["Añadir chimenea de reliquia alta - Océano"] = {
1281165,
},
["Añadir chimenea de reliquia alta - Ocre"] = {
1281166,
},
["Añadir chimenea rústica - Violeta"] = {
1281167,
},
["Añadir chimenea rústica - Nuez moscada"] = {
1281168,
},
["Añadir chimenea rústica - Bosque"] = {
1281169,
},
["Añadir chimenea rústica - Ciruela"] = {
1281170,
},
["Añadir chimenea rústica - Océano"] = {
1281171,
},
["Añadir chimenea rústica - Ocre"] = {
1281172,
},
["Añadir chimenea con adornos - Violeta"] = {
1281173,
},
["Añadir chimenea con adornos - Nuez moscada"] = {
1281174,
},
["Añadir chimenea con adornos - Bosque"] = {
1281175,
},
["Añadir chimenea con adornos - Ciruela"] = {
1281176,
},
["Añadir chimenea con adornos - Océano"] = {
1281177,
},
["Añadir chimenea con adornos - Ocre"] = {
1281179,
},
["Añadir chimenea de reliquia baja - Violeta"] = {
1281180,
},
["Añadir chimenea de reliquia baja - Nuez moscada"] = {
1281181,
},
["Añadir chimenea de reliquia baja - Bosque"] = {
1281182,
},
["Añadir chimenea de reliquia baja - Ciruela"] = {
1281183,
},
["Añadir chimenea de reliquia baja - Océano"] = {
1281185,
},
["Añadir chimenea de reliquia baja - Ocre"] = {
1281186,
},
["Añadir entrada forestal - Violeta"] = {
1281187,
},
["Añadir entrada forestal - Nuez moscada"] = {
1281188,
},
["Añadir entrada forestal - Bosque"] = {
1281189,
},
["Añadir entrada forestal - Ocre"] = {
1281190,
},
["Añadir entrada forestal - Ciruela"] = {
1281191,
},
["Añadir entrada forestal - Océano"] = {
1281192,
},
["Añadir entrada con adornos - Violeta"] = {
1281193,
},
["Añadir entrada con adornos - Nuez moscada"] = {
1281195,
},
["Añadir entrada con adornos - Bosque"] = {
1281196,
},
["Añadir entrada con adornos - Ocre"] = {
1281197,
},
["Añadir entrada con adornos - Ciruela"] = {
1281198,
},
["Añadir entrada con adornos - Océano"] = {
1281199,
},
["Añadir entrada rústica - Violeta"] = {
1281200,
},
["Añadir entrada rústica - Nuez moscada"] = {
1281201,
},
["Añadir entrada rústica - Bosque"] = {
1281202,
},
["Añadir entrada rústica - Ocre"] = {
1281203,
},
["Añadir entrada rústica - Ciruela"] = {
1281204,
},
["Añadir entrada rústica - Océano"] = {
1281205,
},
["Añadir tejado forestal"] = {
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
["Añadir tejado con adornos"] = {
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
["Añadir tejado rústico"] = {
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
["Añadir buhardilla forestal - Violeta"] = {
1281261,
},
["Añadir buhardilla forestal - Nuez moscada"] = {
1281262,
},
["Añadir buhardilla forestal - Bosque"] = {
1281263,
},
["Añadir buhardilla forestal - Ocre"] = {
1281264,
},
["Añadir buhardilla forestal - Ciruela"] = {
1281265,
},
["Añadir buhardilla forestal - Océano"] = {
1281266,
},
["Añadir buhardilla de reliquias"] = {
1281267,
},
["Añadir buhardilla con adornos - Violeta"] = {
1281268,
},
["Añadir buhardilla con adornos - Nuez moscada"] = {
1281269,
},
["Añadir buhardilla con adornos - Bosque"] = {
1281270,
},
["Añadir buhardilla con adornos - Ocre"] = {
1281271,
},
["Añadir buhardilla con adornos - Ciruela"] = {
1281272,
},
["Añadir buhardilla con adornos - Océano"] = {
1281273,
},
["Añadir torre forestal - Violeta"] = {
1281274,
},
["Añadir torre forestal - Nuez moscada"] = {
1281275,
},
["Añadir torre forestal - Bosque"] = {
1281276,
},
["Añadir torre forestal - Ocre"] = {
1281277,
},
["Añadir torre forestal - Ciruela"] = {
1281278,
},
["Añadir torre forestal - Océano"] = {
1281279,
},
["Añadir torre de madera con adornos - Violeta"] = {
1281280,
},
["Añadir torre de madera con adornos - Nuez moscada"] = {
1281281,
},
["Añadir torre de madera con adornos - Bosque"] = {
1281282,
},
["Añadir torre de madera con adornos - Ocre"] = {
1281283,
},
["Añadir torre de madera con adornos - Ciruela"] = {
1281284,
},
["Añadir torre de madera con adornos - Océano"] = {
1281285,
},
["Añadir torre de piedra rústica - Violeta"] = {
1281286,
},
["Añadir torre de piedra rústica - Nuez moscada"] = {
1281287,
},
["Añadir torre de piedra rústica - Bosque"] = {
1281288,
},
["Añadir torre de piedra rústica - Ocre"] = {
1281289,
},
["Añadir torre de piedra rústica - Ciruela"] = {
1281290,
},
["Añadir torre de piedra rústica - Océano"] = {
1281291,
},
["Añadir torre de madera rústica - Violeta"] = {
1281292,
},
["Añadir torre de madera rústica - Nuez moscada"] = {
1281293,
},
["Añadir torre de madera rústica - Bosque"] = {
1281294,
},
["Añadir torre de madera rústica - Ocre"] = {
1281295,
},
["Añadir torre de madera rústica - Ciruela"] = {
1281296,
},
["Añadir torre de madera rústica - Océano"] = {
1281297,
},
["Añadir torre de piedra con adornos - Violeta"] = {
1281298,
},
["Añadir torre de piedra con adornos - Nuez moscada"] = {
1281299,
},
["Bramido de Nalorakk"] = {
1281300,
},
["Añadir torre de piedra con adornos - Bosque"] = {
1281301,
},
["Añadir torre de piedra con adornos - Ocre"] = {
1281302,
},
["Añadir torre de piedra con adornos - Ciruela"] = {
1281303,
},
["Añadir torre de piedra con adornos - Océano"] = {
1281304,
},
["Añadir ventana forestal"] = {
1281305,
},
["Añadir ventana de reliquias"] = {
1281306,
},
["Añadir ventana arqueada"] = {
1281307,
},
["Añadir ventana de celosía"] = {
1281308,
},
["Añadir ventana con adornos"] = {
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
["[DNT] After Teleport - Maintain Summon"] = {
1281327,
1281497,
},
["Conjurar vitela"] = {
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
["[DNT] Play Scene + Send Event"] = {
1281344,
},
["[DNT] Despawn Decimus Clone"] = {
1281345,
},
["[DNT] Cancel Convos + Cancel Cutscene Aura"] = {
1281350,
},
["Wave Event Convo B [DNT]"] = {
1281362,
},
["Señor supremo"] = {
1281364,
1281365,
},
["[DNT] Tree B - Present Marker"] = {
1281370,
},
["Sumergido en el Vacío"] = {
1281371,
1281375,
1287837,
},
["Atraer el Vacío"] = {
1281379,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["Evento de JR de asesinato de jefe"] = {
1281387,
},
["[DNT] Blue Armor"] = {
1281395,
},
["Reliquia antigua"] = {
1281397,
1281398,
},
["TESTING VFX [DNT]"] = {
1281400,
},
["Profundidades de pretemporada de Midnight"] = {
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
["Rupturas del Vacío"] = {
1281453,
},
["Ventaja umbría"] = {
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
["Pieza cosmética"] = {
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
["Escudo de emergencia"] = {
1281506,
},
["Furia del protector"] = {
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
["[DNT] Give Ability - Command Lynx - Aura"] = {
1281514,
},
["Comandar lince"] = {
1281515,
},
["Carga del olvido"] = {
1281533,
1281534,
},
["Necro Light Chest [DNT]"] = {
1281571,
},
["Guía de la cosecha"] = {
1281572,
1281573,
},
["Ceñiduras de luz del Vacío"] = {
1281574,
1281580,
},
["Flagelo de gravedad"] = {
1281582,
},
["Mataserpientes"] = {
1281600,
},
["Caída en picado relámpago"] = {
1281602,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["Casi la tenía"] = {
1281658,
},
["Ayudar a Noot"] = {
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
["[DNT] Cancel Flamethrower"] = {
1281668,
},
["Cristal de Lunargenta encantado"] = {
1281676,
},
["Cajón de suministros de Lunargenta"] = {
1281677,
},
["Farol thalassiano encantado"] = {
1281678,
},
["Tomo thalassiano encantado"] = {
1281679,
},
["Kit de papelería encantado"] = {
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
["Criando"] = {
1281689,
},
["Enriqueciendo"] = {
1281690,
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
["Portal feérico"] = {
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
["Haz gélido"] = {
1281724,
1292229,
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
["Sector de Observación"] = {
1281747,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["Mochila de suministros de aprendiz entusiasta"] = {
1281792,
},
["Objetivo de Frenesí aplastante pequeño"] = {
1281850,
},
["Constellarium"] = {
1281855,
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
["Espuma pestilente"] = {
1281907,
1281910,
1282078,
1295672,
},
["Viento tenaz"] = {
1281919,
},
["Antídoto de Ula'tek A"] = {
1281936,
},
["Antídoto de Ula'tek B"] = {
1281938,
},
["Antídoto de Ula'tek C"] = {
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
["Recordado"] = {
1281998,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - onSpawn"] = {
1282003,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Exit"] = {
1282015,
},
["Banco animado"] = {
1282100,
},
["Invocar adición 06"] = {
1282025,
1282026,
},
["[DNT] Mask VFX"] = {
1282030,
},
["Flag Tracker [DNT]"] = {
1282033,
},
["Vorasius"] = {
1282041,
},
["Rey caído Salhadaar"] = {
1282042,
},
["Arma de asedio"] = {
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
["Mirada de Ula'tek"] = {
1282084,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - NOT WALKING"] = {
1282079,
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
["[DNT] Revert Objective Test"] = {
1282107,
},
["Néctar de flor de reliquia"] = {
1282111,
},
["Infección adaptable"] = {
1282159,
1282184,
},
["Llamas de Atal'Utek"] = {
1282118,
1308806,
},
["[dnt] Quest Item Usable"] = {
1282121,
},
["Salto desesperado"] = {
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
["Estallido floreciente"] = {
1282160,
1282161,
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
["Apocalipsis del Vacío"] = {
1282190,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Reset"] = {
1282192,
},
["Nalorakk Tears Snake [DNT]"] = {
1282194,
},
["Perniles de Gral"] = {
1282846,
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
["Fuerza en las Sombras"] = {
1282201,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Subtract Minute"] = {
1282205,
},
["Idioma hara'ni"] = {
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
["¡Atravesado por una lanza!"] = {
1282228,
},
["[DNT]Light Source"] = {
1282230,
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
["Segundo corte"] = {
1282271,
1282417,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Turn Evil"] = {
1282273,
},
["[DNT] Backup Tomb Time"] = {
1282277,
},
["Presa aferrada"] = {
1282285,
},
["Inundación de flor de Luz"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["Familiar de relámpagos de Ofi"] = {
1282299,
},
["Invocar familiar de relámpagos de Ofi"] = {
1282310,
},
["Fulminación de Atal'Utek"] = {
1282313,
1308975,
},
["[DNT] Cosmetic - Light Explosion Self"] = {
1282341,
},
["Cosmetic - TRIBUTE - Chris Burnett - Hold Magnifying Glass [DNT]"] = {
1282342,
},
["Asistencia de centinelas"] = {
1282344,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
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
["Cosmético - Estado de alfa del 15% con sigilo"] = {
1282379,
},
["Lanzar panal"] = {
1282388,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["Veneno fusionado"] = {
1282403,
1299781,
},
["Crúor rezumante"] = {
1282427,
1282480,
1282499,
},
["Crear célula de maná sobrecargada"] = {
1282438,
1283540,
1289848,
},
["Marcar sylvar"] = {
1282439,
},
["[DNT] Event Bonus - Random Event Triggered"] = {
1282443,
1282445,
1282446,
},
["Ligero mareo"] = {
1282462,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["Colmillos del Altar en Espiral"] = {
1282487,
1282500,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["Bendición de persistencia"] = {
1282488,
1282490,
},
["Bendición de prontitud"] = {
1282491,
1282492,
},
["Bendición de prosperidad"] = {
1282493,
1282494,
1286184,
1286218,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["Toxina de colmillos gemelos"] = {
1282520,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["cancelar invisibilidad"] = {
1282524,
},
["Cosmético - Usando rompible de llave"] = {
1282575,
},
["Suicidio fantasmal"] = {
1282578,
},
["Produciendo un acribillador gélido"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["Soltar el arma"] = {
1282586,
},
["Fuentes de locura"] = {
1282613,
1282673,
},
["Invocar bolsa"] = {
1282592,
},
["[DNT] Loot Summon to Threat List"] = {
1282594,
},
["Bilis catalítica"] = {
1282874,
1282931,
},
["Maná interrumpido"] = {
1282604,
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
["[DNT] Cosmetic - Holyfire Hand"] = {
1282652,
1312031,
},
["A quemarropa"] = {
1282658,
},
["12.0.1_[TAZ] Play Bartender Cameo Timeline Scene (DNT)"] = {
1282669,
},
["Patrullas"] = {
1282714,
1291109,
},
["Cadáveres mancillados"] = {
1282739,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["Núcleo de Vacío ascendiente"] = {
1282778,
},
["Forjado por el Vacío ascendiente"] = {
1282784,
1282787,
1282876,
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
["Fade Region [DNT]"] = {
1282847,
1282850,
1282858,
},
["[DNT] 12.1 - Housing - Endeavor - Ohn'ahran Plains - Teleport (RPS)"] = {
1282855,
},
["Ráfaga de línea Ley"] = {
1282880,
},
["Situaciones de la Prueba de Estilo"] = {
1282881,
},
["Equipar atuendo de transfiguración de la Prueba de Estilo"] = {
1282882,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Spawn Spell"] = {
1282884,
},
["Zarcillos apresadores"] = {
1282887,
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
["Estar sentado + pesca"] = {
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
["Marcador de puerta"] = {
1282928,
1291124,
1291125,
1291126,
},
["Fuentealma tormentosa"] = {
1282932,
1282934,
1282942,
1282963,
},
["[DNT] Ambush Alert"] = {
1282933,
},
["Aluvión de hoja de hielo"] = {
1282937,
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
["Cúmulo de debilidad"] = {
1282944,
},
["Tesoro de héroe"] = {
1282946,
},
["Abrepuertas"] = {
1282952,
1282958,
1291127,
1291128,
1291129,
},
["Guardián de puerta"] = {
1282959,
},
["Comprobar puerta"] = {
1282960,
1282961,
1282962,
},
["Orbes esparcetormenta"] = {
1282967,
1282970,
},
["[DNT] Throw Treat"] = {
1282988,
},
["[DNT] Bakar Snags Treat"] = {
1282989,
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
["Máximo de ofrendas conseguidas"] = {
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
["Cielos desgarra-Ley"] = {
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
},
["Monstruosidad mutagénica"] = {
1283090,
},
["[DNT] Consumptor Summon On Matrean - Periodic Aura"] = {
1283091,
},
["Regeneración mutante"] = {
1283094,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Cast"] = {
1283099,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Arrival"] = {
1283102,
},
["[DNT]Energize Whole"] = {
1283125,
},
["[DNT]Energize start"] = {
1283126,
},
["Agarre venenoso"] = {
1283131,
},
["Oleada torrencial"] = {
1283149,
1311644,
},
["Combinar fragmentos del Vacío ascendiente"] = {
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
["Invocar mago arácnido"] = {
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
["Ungiendo"] = {
1283268,
1283272,
},
["Stop Timeline Scene (DNT)"] = {
1283274,
},
["Terreno nocivo"] = {
1283281,
1283283,
1287125,
1287133,
1287165,
1312792,
1312796,
1312797,
1314193,
},
["¡A por este!"] = {
1283282,
},
["Cohesión espiritual"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["Las mareas enfurecidas"] = {
1283296,
1299530,
},
["Resguardo de polvo de Aln disminuido"] = {
1283314,
},
["Controlar el santuario"] = {
1283317,
},
["Letargo de la Luz"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["Bendición de fragmento de Luz"] = {
1283378,
},
["Sobrecarga de reliquia"] = {
1283381,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["Esputo ponzoñoso"] = {
1283385,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["Vomitar maná"] = {
1283396,
1283397,
},
["Haz desplazador"] = {
1283411,
},
["Tajo en alto"] = {
1283402,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["Muévete aquí"] = {
1283417,
},
["Contenido de nivel máximo de Midnight"] = {
1283431,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["Ventana emergente de contenido de nivel máximo"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["Corredor de los gnomos"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["¡Buen trabajo!"] = {
1283458,
},
["Lluvia de polvo de Aln"] = {
1283468,
},
["Resguardo de polvo de Aln"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["Fe extinguida"] = {
1283473,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["Esquife de nexo"] = {
1283519,
},
["Acariciar criatura"] = {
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
["Reacción de nexo"] = {
1283538,
},
["Barrera de nexo"] = {
1283539,
1283543,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["Guiando a un cachorro"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["¡Infiltrándose!"] = {
1283556,
},
["Llevando \"ingrediente\" raro"] = {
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
["Trampa de charco venenoso"] = {
1283609,
1283610,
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
["Juguete favorito"] = {
1283661,
1284438,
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
["Martillo de la nada ascendiente"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["Machaque de kapara"] = {
1283722,
},
["Ver cómo está el animal"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["Teletransporte al Sagrario de Astalor"] = {
1283730,
},
["Elección de trampa de caza de atrezo: esfera de Vacío"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["Los frutos de la victoria"] = {
1283753,
},
["El precio de la victoria"] = {
1283754,
},
["Elección de trampa de caza de atrezo: trampa de arena"] = {
1283759,
},
["Elección de trampa de caza de atrezo: humo y espejos"] = {
1283760,
},
["Elección de trampa de caza de atrezo: pájaro cantor"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["Transmutar olvido famélico"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["Burbuja soplopulmón"] = {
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
["Sujetar con correa"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["Comprobar reinicio"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["Afilahachas"] = {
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
["Disposición del dispensador de premios"] = {
1283833,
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
["Elemental de Tierra agitado (periódica)"] = {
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
["Crear cuadrícula"] = {
1283886,
},
["Erupción de piedras"] = {
1283887,
1283889,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["Crear cuadrícula: trozo de muro"] = {
1283890,
},
["Roca enorme"] = {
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
["Invasión de némesis"] = {
1283918,
},
["Usar entrada trasera del hotel (DNT)"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["Magia coalescente"] = {
1283942,
},
["Purificación potenciada"] = {
1283944,
},
["Salud en abundancia"] = {
1283946,
},
["Magia rápida"] = {
1283947,
},
["A todo trapo"] = {
1283948,
},
["Resiliencia ritual"] = {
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
["Poder de ritual"] = {
1283983,
},
["Jefe de la Hueste de la Devoración"] = {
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
["Fragilidad"] = {
1284474,
1288765,
1288767,
},
["Llevar cesta"] = {
1284028,
},
["Pozo de volutas de almas"] = {
1284032,
1285620,
1285623,
},
["Rito de voluta de almas"] = {
1284033,
1288780,
1290407,
},
["Ira involutada"] = {
1284034,
},
["Teletransporte a Uldaman"] = {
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
["Ola de radiación"] = {
1284059,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["Reflejos disonantes"] = {
1284081,
},
["Reflejo disonante"] = {
1284082,
1289906,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["Paseando con su cachorro"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["Nebulosa vinculante"] = {
1284101,
1284104,
1284105,
1284106,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["Tromba de posesión"] = {
1284103,
1292055,
1306988,
},
["Golpes desgarradores"] = {
1284110,
},
["Parcialmente hueco"] = {
1284120,
},
["Muy hueco"] = {
1284121,
},
["Extremadamente hueco"] = {
1284122,
},
["Agarre de zarcillo"] = {
1284130,
},
["Crecimiento lento"] = {
1284131,
},
["Cadáveres secos"] = {
1284132,
},
["Desintoxicación"] = {
1284133,
},
["Pergamino entregado"] = {
1284134,
},
["Interferencia de bendiciones"] = {
1284137,
},
["Intercambio de beneficios"] = {
1284138,
},
["Protección sobrecogedora"] = {
1284139,
},
["Corte a corte"] = {
1284140,
},
["Versatilidad ritual"] = {
1284141,
},
["Bajo vigilancia"] = {
1284144,
},
["Batalla general"] = {
1284145,
},
["Cada uno a lo suyo"] = {
1284146,
},
["Eliminación peligrosa"] = {
1284147,
},
["Magia inversa"] = {
1284152,
},
["Estandarte equilibrado"] = {
1284153,
},
["Reajuste de filas"] = {
1284154,
},
["Pericia ritual"] = {
1284155,
},
["Cordura consciente"] = {
1284160,
},
["Magia menos opresiva"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["Huecos mágicos"] = {
1284171,
},
["Peligros adicionales"] = {
1284172,
},
["Peligros reducidos"] = {
1284173,
},
["Búsqueda de tesoros"] = {
1284174,
},
["Sobredosis de tesoros"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["Aparición de fantasma"] = {
1284186,
},
["Aura: puede hacer clic en escamas"] = {
1284187,
},
["Aura: puede hacer clic en tripas"] = {
1284188,
},
["Aura: puede hacer clic en perlas"] = {
1284189,
},
["Brebaje de olor fuerte"] = {
1284190,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["Bendición de poder abisal"] = {
1284220,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["Coagulación de veneno"] = {
1284252,
1284429,
1284454,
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
["Lanzar al fuego"] = {
1284304,
},
["Añadir ingredientes"] = {
1284342,
},
["[DNT] Cancel Function Auras"] = {
1284351,
},
["[DNT] Ingredient Ping"] = {
1284354,
},
["[DNT] Ofi Summon"] = {
1284360,
},
["[DNT] Completion Ping"] = {
1284362,
},
["[DNT] No more Ofi"] = {
1284364,
},
["Proles"] = {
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
["Poderío de los Amani"] = {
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
["Gotitas tóxicas"] = {
1284441,
1284443,
1284444,
1284447,
1284449,
1285799,
},
["Embate potenciador"] = {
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
["Sangre contagiada"] = {
1284484,
},
["Tutorial de núcleo de Vacío nebuloso aceptado"] = {
1284478,
},
["Inyección de veneno de sangre"] = {
1284487,
},
["Marca de ácido"] = {
1284494,
1284499,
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
["Llevando moco venenoso"] = {
1284546,
},
["Efecto visual de Girar en círculos"] = {
1284549,
},
["Lanzar moco venenoso"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
},
["Vapor tóxico"] = {
1284563,
},
["[DNT] Cosmetic Venom Missile"] = {
1284562,
1284565,
1284585,
},
["[DNT] Circle Visual"] = {
1284568,
1284603,
},
["[DNT] Venomancer Cosmetic"] = {
1284570,
},
["[DNT] Reward Controller"] = {
1284571,
},
["Muerte de larvas"] = {
1284572,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["Garras sajadoras"] = {
1284583,
},
["Llevando urna espiritual"] = {
1284587,
},
["Estasis vitriólica"] = {
1284610,
1284626,
1284719,
1284721,
1284735,
1284736,
},
["Toxinas helicoidales"] = {
1284799,
1284801,
1284802,
1284810,
1284940,
1288336,
1288341,
1301781,
1301782,
1301853,
1301854,
},
["[DNT] Unlocking"] = {
1284593,
},
["Lanzar urna espiritual"] = {
1284596,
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
["Llevando huevo petrificado"] = {
1284624,
},
["Lanzar huevo petrificado"] = {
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
["Cataclismo cenizo dorado"] = {
1284656,
},
["Moco venenoso"] = {
1284651,
},
["Bloodsoaked FX"] = {
1284653,
},
["Huevo petrificado"] = {
1284654,
},
["Arrojar urna espiritual"] = {
1284657,
},
["Lanzar moco"] = {
1284660,
},
["Muerte familiar"] = {
1284662,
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
["[DNT] Teleport inside Temple"] = {
1284693,
1284694,
1284695,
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
["Bomba de maná rebotadora"] = {
1284714,
1284718,
},
["Reserva de maná"] = {
1284715,
},
["Amago magistral"] = {
1284726,
1284730,
},
["Energía venenosa"] = {
1284728,
},
["Energía vitriólica"] = {
1284729,
1285190,
},
["Conducto inestable"] = {
1285384,
1285402,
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
["Recitando un hechizo"] = {
1284779,
},
["Expulsión de penumbra"] = {
1284785,
1284795,
},
["Déjamelo a mí\" de leyenda: Anulleus"] = {
1284796,
},
["Expulsión de conflagración"] = {
1284815,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["Matriz de eliminación"] = {
1284933,
},
["[DNT]Lindormi Path Visual"] = {
1284944,
1284949,
},
["[DNT]Lindormi Path Visual (Missiles Version)"] = {
1284959,
1284960,
},
["Reventón"] = {
1284965,
},
["[DNT] Conversation Start: Stage 02"] = {
1284974,
},
["[DNT] Conversation Start: Stage 02 -> Stage 03"] = {
1284975,
},
["Enviando gato perdido a casa"] = {
1284979,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["Activación de aturdimiento de reventón"] = {
1284991,
},
["+20 p. de pesca de Midnight"] = {
1284998,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["Esfera de alma liberada"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["Esfera de alma"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["Iniciar a Jaina"] = {
1285045,
1285046,
1285048,
1285049,
},
["Invocar vuelo paranormal"] = {
1285050,
},
["[DNT] Holding Letter"] = {
1285063,
},
["Orbe gravitacional"] = {
1285066,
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
["Esporazón de Pudrelodo"] = {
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
["Cuchillos arrojadizos"] = {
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
["Nullify Guardian Attacks on Creature [DNT]"] = {
1285170,
},
["[DNT] Knife Visual"] = {
1285172,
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
["Enviando raptor perdido a casa"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["Cazador de demonios inicial"] = {
1285383,
},
["[DNT] Movement Test"] = {
1285391,
},
["Velo de domanaar"] = {
1285392,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["Romper velo"] = {
1285401,
1297522,
},
["Perspicacia de domanaar"] = {
1285403,
},
["Ruptura de velo"] = {
1285404,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["En posesión del Vacío"] = {
1285418,
},
["Licuado"] = {
1285423,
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
["Cascada Cósmica"] = {
1285580,
},
["Collar del Vacío"] = {
1285496,
},
["Mordeduras frenéticas"] = {
1285499,
1286034,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["Explosión de esquife"] = {
1285966,
1297371,
},
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["Velocidad partecuellos"] = {
1285571,
},
["A toda marcha"] = {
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
["Momento de refresco"] = {
1285583,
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
["Recuperar forma"] = {
1285609,
1285611,
1315104,
1315106,
},
["Aguja de nexo"] = {
1285621,
},
["Esfuerzo potenciado"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["Expulsión inestable"] = {
1285633,
1285634,
1285635,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["Marcha pavorosa"] = {
1285640,
1285643,
1285697,
1285711,
1285743,
1289900,
1297435,
1297437,
1312865,
1312866,
},
["Escoltando a cachorro de kapara"] = {
1285642,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["Bolsa sospechosamente cambiante"] = {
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
["Iniciar a Tyr"] = {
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
["Acelerón potenciado"] = {
1285669,
},
["¡Escondido en una bolsa!"] = {
1285671,
},
["Cancelar ¡Escondido en una bolsa!"] = {
1285673,
},
["Ignición de voluta de almas"] = {
1285681,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["Carrera potenciada"] = {
1285686,
},
["[DNT] Arcane Aura"] = {
1285689,
},
["[DNT] Nexus Charged"] = {
1285690,
},
["Rapidez"] = {
1285691,
},
["[DNT] Siphoid Idle"] = {
1285694,
},
["Torio deslumbrante"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["Punto de control"] = {
1285728,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["Vorágine aullante"] = {
1301549,
1309058,
},
["Huida serpenteante"] = {
1285752,
1285759,
},
["Impacto de huida serpenteante"] = {
1285753,
1285760,
},
["¡Serpientes a la fuga!"] = {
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
["[DNT] Highlight Sprint"] = {
1285767,
},
["Cancelar cámara Pinomática"] = {
1285768,
},
["Liberar a las bestias"] = {
1285794,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["Limpieza de juguetes"] = {
1285809,
},
["[DNT][Not show]"] = {
1285822,
},
["Furia de sierpe"] = {
1285834,
1297367,
1301161,
1305620,
1305621,
1305624,
1305680,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["Manifestación del terror"] = {
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["Inexpugnable"] = {
1285847,
},
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
},
["Terminar carrera"] = {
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
["¡Vuelve al recorrido!"] = {
1285890,
},
["Event Send Test (DNT)"] = {
1285891,
},
["[DNT] Ping Sprint Charge Bunny"] = {
1285893,
},
["[DNT] Speed Pickup Cosmetic"] = {
1285899,
},
["Soltar veneno"] = {
1285901,
},
["Modo de encuadre retrato"] = {
1285910,
},
["Modo de encuadre cuadrado"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["Iniciar a los titanes"] = {
1285927,
1285928,
1285929,
1285930,
},
["Void - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1285932,
},
["Invocaciones espectrales"] = {
1285971,
1286136,
},
["Invocar espectros"] = {
1285972,
},
["Oleada cáustica"] = {
1285985,
},
["Misiles de veneno"] = {
1285980,
1289232,
1289241,
1289242,
1289243,
1295016,
1295021,
1295026,
1295027,
1295030,
},
["[DNT] Cosmetic - Shoot Bow and Set on Fire"] = {
1285993,
},
["Runas vantus perfeccionadas"] = {
1286013,
},
["Misivas perfeccionadas"] = {
1286014,
},
["Molienda perfeccionada"] = {
1286015,
},
["Tintas perfeccionadas"] = {
1286016,
},
["Contratos perfeccionados"] = {
1286017,
},
["Claves perfeccionadas"] = {
1286018,
},
["[DNT] Aura - Collision"] = {
1286019,
},
["[DNT] Summon - Collision"] = {
1286020,
},
["Atrincherarse"] = {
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
["Initial Set Up Complete (DNT)"] = {
1286057,
},
["Teletransporte: Tol Dagor o base de Paseo por la historia"] = {
1286061,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["Mostrar cachivache"] = {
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
1286108,
},
["Cambiar relación de aspecto"] = {
1286105,
},
["[DNT] Old dont use"] = {
1286107,
},
["[DNT] Volitile Titan - Unstable Aura"] = {
1286129,
},
["[DNT] Fountain Type Visual Aura"] = {
1286130,
1286131,
1286132,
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
["Descomposición frenética"] = {
1286161,
1286168,
},
["¡A la piedra!"] = {
1286180,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["¡A la piedra 2!"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["Control de entrada"] = {
1286228,
},
["Grilletes del Vacío"] = {
1286305,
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
["Activador de detección fantasmal"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["Persecución vengativa"] = {
1286272,
1286274,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["Colmillo de Sombras"] = {
1286308,
1286310,
1286324,
1286326,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["Retraso y transporte de disolución"] = {
1286314,
},
["Bastón de grilletes"] = {
1286315,
},
["Llevando el bastón de grilletes"] = {
1286317,
},
["Grilletes de contención"] = {
1286319,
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
["Cuenta atrás hasta la salida"] = {
1286331,
},
["Carry Staff of Shackles [DNT]"] = {
1286332,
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
["Reacción sanguina"] = {
1286355,
1291547,
},
["Llevar el bastón de veneno"] = {
1286359,
},
["Bastón de veneno"] = {
1286360,
},
["Llevando el bastón de veneno"] = {
1286364,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["Reacción ardiente"] = {
1286368,
},
["Goteo inmundo"] = {
1286369,
1286775,
1294652,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["Acceso a los archivos"] = {
1286385,
1286387,
1292074,
},
["Medicado recientemente"] = {
1286395,
1286401,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["Evadir relámpago"] = {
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
["Bailarín de relámpagos"] = {
1286434,
},
["Risotada espiritual"] = {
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
["Bendición de victoria tenaz"] = {
1286499,
},
["Volutador de almas malicioso"] = {
1286503,
},
["[DNT] Cosmetic Area Necrotic"] = {
1286505,
},
["[DNT] Add to Ritual Event"] = {
1286524,
1286528,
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
["Falla bostezadora"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["Faltriquera de blasones de bruma de veterano"] = {
1296002,
},
["Ira aqir"] = {
1286619,
},
["Coágulo divisor"] = {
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
["Fondoncillo"] = {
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
["Poder prestado del narrador"] = {
1286663,
},
["Fin de posesión"] = {
1286662,
1307883,
},
["Monedas ilusorias"] = {
1286664,
},
["Teletransporte al exterior de la Puerta Oriental"] = {
1286676,
},
["Teletransporte al interior de la Puerta Oriental"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["Vivificación espiritual"] = {
1286681,
1289369,
},
["[DNT] Add to Major01"] = {
1286684,
},
["Conseguir banco de peces"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["Pesca de pescador del abismo"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["Burbuja del abismo"] = {
1289603,
},
["Invocar burbuja del abismo"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["Potenciado por lo Arcano"] = {
1286727,
},
["Freno tóxico"] = {
1286728,
1286731,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["Marcado para el sacrificio"] = {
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
["Ritual imbuido de Arcana"] = {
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
["Escolta de carro de suministros"] = {
1286783,
},
["Telaraña temblorosa"] = {
1286794,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["Completado"] = {
1286799,
1286803,
1290785,
1290786,
1298544,
1299083,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["Añadir burbuja del abismo"] = {
1286822,
},
["Emboscada en manada"] = {
1286825,
},
["Cancelar corcho"] = {
1286826,
1293619,
},
["Marcar corcho de pesca - Desaparición"] = {
1286830,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["Destino sepulcral"] = {
1286837,
1286840,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["Infestación gélida"] = {
1286853,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["Serpientes de cadáveres explosivas"] = {
1286849,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["Contorno de equipo"] = {
1286865,
},
["Carro de suministros amenazado"] = {
1286870,
},
["La risa de Jaktu - Evento"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["Bomba de penumbra"] = {
1286901,
1310881,
},
["Velo del Crepúsculo"] = {
1286912,
},
["Ocaso eterno"] = {
1310752,
1313534,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["Llamas ligadas al hielo"] = {
1286921,
1294562,
},
["Transfer into Scenario (DNT)"] = {
1286939,
1298359,
},
["Transfer back to Overworld (DNT)"] = {
1286941,
},
["Punto de agarre de pescador"] = {
1286943,
},
["Nevada tormentosa"] = {
1286948,
},
["Boya de esporas"] = {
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
["Marca de señor de los maleficios"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["Suministros de reparación"] = {
1286983,
1287019,
1288212,
},
["Oleada venenosa"] = {
1294654,
},
["Cuerda de arpón - Carga de salto"] = {
1286995,
1293633,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["Marea venenosa"] = {
1287023,
1287024,
1288076,
1288078,
1288082,
1297613,
1297614,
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
["Colocar el bastón de veneno"] = {
1287040,
},
["Colocando el bastón de veneno"] = {
1287048,
},
["Cultor latente"] = {
1287060,
1287198,
1287264,
1289180,
1289182,
1289183,
1289184,
1289985,
1307936,
},
["Colocar el bastón de grilletes"] = {
1287061,
},
["Colocando el bastón de grilletes"] = {
1287062,
},
["Avisar a Zul'jarra"] = {
1287064,
},
["Bastón de sierpes"] = {
1287066,
},
["Llevar el bastón de grilletes"] = {
1287067,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["Colocando el bastón de sierpes"] = {
1287069,
},
["Gracia de los loa"] = {
1287070,
},
["Protección extra"] = {
1287079,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["Defensa arbórea"] = {
1287085,
1287101,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["Llevar bastón de sierpes"] = {
1287098,
1287163,
},
["Barrera elemental"] = {
1287117,
},
["Rellenar salud"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["Reacción umbría"] = {
1287145,
1287146,
},
["Llamas arremolinadas"] = {
1287147,
1294018,
1294020,
},
["Hielo giratorio"] = {
1287148,
1294073,
1294074,
},
["Ritual de poderío"] = {
1287153,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["Trampa espiritual"] = {
1287156,
},
["Arrancando cables"] = {
1287159,
1288140,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["Cables arrancados"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["Corazón de los Med'jai"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["Renovación de sierpe"] = {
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
["Lluvia de flema nociva"] = {
1287195,
1287223,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["Toxina contagiada"] = {
1287200,
1287222,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["Marcado por ascuas"] = {
1287209,
1289240,
1289252,
},
["[DNT] Riding Yak - Summon 2"] = {
1287214,
},
["Trucar"] = {
1287235,
},
["Preparar"] = {
1287236,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual (Purple)"] = {
1287237,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Purple)"] = {
1287238,
},
["Espirales espectrales"] = {
1300012,
1300530,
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
["Santuario de grilletes"] = {
1287269,
},
["Extracción rechinante"] = {
1287551,
1287553,
1287578,
1287878,
1287899,
1288784,
},
["[DNT] Mauler Digging"] = {
1287281,
},
["[DNT] Void Cosmic Precast Base State"] = {
1287283,
},
["Poseer a Zul'jan"] = {
1287284,
1287290,
1287673,
},
["Fuerza de Sargeras"] = {
1287291,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["Acelerón venenoso"] = {
1287312,
1287314,
1287316,
1287320,
},
["Desgarro de esencia"] = {
1287426,
1287983,
1287987,
},
["Succión de veneno"] = {
1287331,
1287355,
},
["Fisura de Escarcha"] = {
1287337,
1287343,
1306285,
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
["Recarga de aliento"] = {
1287404,
1287408,
},
["Medidor de respiración - Aumentar en 30"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["Entrenamiento de precarga"] = {
1287409,
1287410,
1287411,
1287412,
},
["Monstruo de barrera B3"] = {
1287415,
1287432,
},
["Monstruo de barrera B"] = {
1287416,
1287441,
},
["Monstruo de barrera C"] = {
1287423,
1287424,
},
["Orbes tocados por el Vacío"] = {
1287425,
},
["Monstruo de barrera B2"] = {
1287429,
1287442,
},
["Vacío quebrado"] = {
1287451,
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
["Aniquilación de alma"] = {
1287486,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["[DNT] Cancel Client Scene Aura"] = {
1287494,
},
["[DNT] Destroying"] = {
1287501,
},
["Pisotón de huevo"] = {
1287505,
},
["Hacer señuelo"] = {
1287507,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["Avance sepulcral"] = {
1287558,
1288792,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["Cosmético - Autodeflagración del Vacío"] = {
1287554,
},
["Runa de persistencia"] = {
1287555,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["Llamamiento de eclosión"] = {
1287563,
1287567,
1287577,
},
["Imagen persistente Arcana"] = {
1287566,
1287658,
1287694,
},
["Golpes fulminantes"] = {
1287568,
1287575,
},
["Moco"] = {
1287569,
1287581,
},
["Anular posesión"] = {
1287572,
1287580,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["Rebote elástico"] = {
1287591,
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
["Lanza ritual perdida"] = {
1287611,
1287703,
},
["Telequinesis de piedra"] = {
1287615,
1287616,
1287636,
1288330,
1288331,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["Propagación corrosiva"] = {
1287641,
1287642,
1287644,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["Coloso desatado"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["Demasiado enfadado para morir"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["Exhalación de muerte"] = {
1287670,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["Sed de los loa"] = {
1287676,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["Bocadragón acechaprofundidades"] = {
1287693,
},
["Generar nombre aleatorio"] = {
1287697,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["[DNT]Paladins Door"] = {
1287710,
},
["Aliento purgante"] = {
1287715,
1287716,
1287724,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["Mandato del Vacío"] = {
1287725,
},
["Vendedor de vecindario"] = {
1287726,
1288307,
},
["Facultad 1"] = {
1287736,
},
["Tumba de tierra"] = {
1287737,
1287743,
1287745,
1287746,
1287769,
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
["Amante de la diversión"] = {
1287755,
},
["Falla fluyente"] = {
1287761,
1287763,
1287764,
},
["Juguete rústico"] = {
1287767,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Honor Credit"] = {
1287775,
},
["[DNT] Talking Head: Scenario C1 S5"] = {
1287782,
},
["Inmunidad de Aura germinante de Tindral"] = {
1287784,
},
["Tabla de surf de la Marisma Colmisal"] = {
1287788,
},
["Esqueleto perdido"] = {
1287789,
},
["Tajo de hojaveneno"] = {
1287794,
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
["Involutar"] = {
1287805,
},
["[DND] Invis Clone"] = {
1287816,
},
["Carne enfriada"] = {
1287819,
},
["Marcado por el ritual"] = {
1287820,
},
["La estrella rutilante"] = {
1287843,
},
["Random Circumference Point Spine"] = {
1287844,
},
["Random Circumference Point Dark Bone"] = {
1287846,
},
["Random Circumference Point HD Bone"] = {
1287848,
},
["Random Circumference Point Necro Skull"] = {
1287850,
},
["Random Circumference Point Skeletal Arm"] = {
1287851,
},
["Random Circumference Point HD Skull"] = {
1287852,
},
["Facultad 2"] = {
1287853,
},
["Atracción intergaláctica"] = {
1287857,
1287862,
1287871,
},
["Porción de empanada de carne con pan crujiente"] = {
1287864,
},
["Invocar serpientes"] = {
1287866,
1287868,
1287869,
},
["Turbomiel"] = {
1287870,
},
["Veneno adictivo"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["Arreglo floral de suculentas"] = {
1287877,
},
["Facultad 3"] = {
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
["Nova de traslado"] = {
1287892,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["Facultad 4"] = {
1287898,
},
["Mojo'ito"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["Facultad 5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["Alfombra de pelambre de lobo"] = {
1287909,
},
["Acribillamiento cósmico"] = {
1287913,
},
["Invocar visitante Amani"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["Vacío angustioso"] = {
1287917,
1287919,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["Temblor torrencial"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["Tormenta de caparazones"] = {
1287936,
1290357,
},
["Salto relámpago"] = {
1287954,
1287970,
},
["Entusiasta de la madera"] = {
1287958,
},
["Curioso"] = {
1287959,
},
["Amante de la naturaleza"] = {
1287960,
},
["Entusiasta de la botánica"] = {
1287965,
},
["Sin fuerzas"] = {
1287968,
},
["Amante del mobiliario"] = {
1287971,
},
["Marca de Gral"] = {
1287977,
1288012,
1290337,
},
["Portal de la cámara"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["Sobreviviendo al espacio de la Nada"] = {
1288010,
},
["Escultura de cera"] = {
1288011,
1289472,
},
["Drenaje necrótico"] = {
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
["Transición 1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["Transición 2"] = {
1288044,
},
["Transición 3"] = {
1288045,
},
["Gemelos"] = {
1288401,
1288425,
1292593,
1294225,
1308193,
1308513,
},
["Carga central"] = {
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
["[DNT] Change Name - Wax Sculpture"] = {
1288070,
},
["[DNT] Wax Blank"] = {
1288073,
},
["Fuente de energía"] = {
1288077,
},
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["Botas encantadas de lava"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["Ventana emergente de aplastatopos"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["Portal del Vacío activado"] = {
1288101,
},
["Sermón de Ula'tek"] = {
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
["Portal del Vacío desactivado"] = {
1288106,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["Leyendo los huesos"] = {
1288122,
1288187,
},
["Eco de Ula'tek"] = {
1288125,
1298876,
},
["Cólera de Ula'tek"] = {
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
["Escudo de cuernos"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["Exorcizando"] = {
1288189,
},
["Carga de salvajismo"] = {
1288190,
},
["Formistad de Philippa"] = {
1290351,
},
["Parón aéreo"] = {
1288217,
},
["Creaverrugas de Woldo"] = {
1288218,
},
["Pausa aérea"] = {
1288224,
},
["[DNT] Despawn Periodic"] = {
1288238,
},
["[DNT] Cursed Curios - Simulate NHS Choices"] = {
1288239,
},
["Hambre de Hogger"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["Cinturón de asteroides"] = {
1288257,
},
["Establecer salud en 25-45"] = {
1288258,
},
["Orbe aplastante de Mogor"] = {
1288262,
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
["Juguete de madera"] = {
1288310,
},
["Cuenco de ensalada de cordero crujiente"] = {
1288312,
},
["conversation {DNT}"] = {
1288313,
1289742,
1289959,
1290190,
1290495,
},
["Arreglo floral"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["Sidra con kafa"] = {
1288317,
},
["Cojín de asiento encantador"] = {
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
["Murlocalipsis de tormenta de maná"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["Forro de piel de serpiente"] = {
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
["En conflicto"] = {
1288369,
},
["Interferencia fantasmal"] = {
1288376,
1288377,
},
["Vine Pull Complete [DNT]"] = {
1288382,
},
["Arrancar vid"] = {
1288383,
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
["Final Leg Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288436,
},
["Final Leg Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288437,
},
["Final Leg Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288439,
},
["Final Leg Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288440,
},
["[DNT] Medium Event - PushLoot"] = {
1288442,
},
["Viento cargado"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["Equipar"] = {
1288454,
},
["Lanzar equipo"] = {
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
["Genuflexión"] = {
1288473,
},
["Asistencia por contrato de Niby"] = {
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
["Conjurar piedra de fuego"] = {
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
["Argucia del monje tortoliano"] = {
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
["[SIN USO]Trueno desplomacielos"] = {
1289111,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Scatter"] = {
1288540,
},
["Pastelitos de emergencia"] = {
1288541,
1288544,
1288570,
},
["Objetos perdidos"] = {
1288543,
1288576,
1288579,
},
["[DNT] Void Assaults - Send Step 00 Credit"] = {
1288552,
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
["Equitación accesible"] = {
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
["Invocar moco venenoso"] = {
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
["Hacer cola para el Baluarte Primigenio"] = {
1288699,
},
["Hacer cola para las Cavernas de Infusión"] = {
1288706,
},
["Hacer cola para la Furia de la Tormenta"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["Hacer cola para Obras Desechadas"] = {
1288710,
},
["Hacer cola para Furia de Gigantes"] = {
1288714,
},
["Hacer cola para Sombra de Neltharion"] = {
1288715,
},
["Hacer cola para el Filo del Vacío"] = {
1288716,
},
["Hacer cola para Despertar de la Encarnación"] = {
1288717,
},
["Hacer cola para El tejido viridiano"] = {
1288718,
},
["Hacer cola para Destino de Amirdrassil"] = {
1288720,
},
["Corrupción contenida"] = {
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
["[DNT] Ping Tank for Despawn"] = {
1288724,
},
["Convo (DNT)"] = {
1288749,
1288756,
},
["Hacer cola para Incursión de arrabio"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["Aura del Exánime"] = {
1288779,
},
["Trampa de esencia"] = {
1288787,
1288788,
1288789,
1288790,
1288791,
1295913,
1295914,
1305614,
1305664,
1305665,
1305666,
1315062,
1315170,
},
["Ídolo de viento viperino"] = {
1288794,
1288796,
1288797,
1288798,
1313649,
1314550,
1314570,
1314573,
},
["Tótem de loa polvoriento"] = {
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
["Investigando fragmento de poder"] = {
1288808,
},
["Cajas fuertes"] = {
1288825,
},
["Corroer espíritu"] = {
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
["[DNT] Use Shield"] = {
1288863,
},
["Flor micelial"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["Matriz del Vacío galáctica"] = {
1288902,
1296214,
},
["Desafío de desbloqueo: Zarcillos"] = {
1288893,
},
["Desafío de desbloqueo: Cadáveres mancillados"] = {
1288895,
},
["Desafío de desbloqueo: Manifestaciones"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["Desafío de desbloqueo: Reforzado"] = {
1288912,
},
["Telaraña colgante"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["Desafío de desbloqueo: Alarmas mágicas"] = {
1288916,
},
["Desafío de desbloqueo: Patrullas"] = {
1288917,
},
["Desafíos de desbloqueo: Bendiciones malévolas"] = {
1288918,
},
["Desafío de desbloqueo: Ascuas"] = {
1288920,
},
["Telaraña rinconera"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["Pescado de cocina"] = {
1288927,
},
["Teletransporte a los archivos"] = {
1288928,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["Activador de área de enrejado de sombra"] = {
1288960,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["Araña cansada"] = {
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
["Visual de desaparición de pilar"] = {
1289070,
1289071,
},
["GENERAL Fuente mejorada activa"] = {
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
["Ritual de la hidra"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["Embozo de veneno"] = {
1289098,
},
["Flema de trueno"] = {
1289587,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["Estudiando partículas oscuras"] = {
1289146,
1289150,
},
["Don de Ula'tek"] = {
1299890,
1303477,
},
["Anim Replace - Stand -> Ready2HL"] = {
1289151,
},
["[DNT] Add to Vaults"] = {
1289156,
},
["[DNT] Ping Vehicle"] = {
1289157,
},
["[DNT] Health Aura - Deduct -1"] = {
1289158,
},
["[DNT]Charge"] = {
1289163,
1289167,
1289209,
1290244,
1290245,
},
["Crecimiento de raíces"] = {
1289166,
1289170,
},
["Abalorio 4 activado"] = {
1289172,
1295028,
},
["Abalorio 3 activado"] = {
1289173,
1295023,
},
["Abalorio 2 activado"] = {
1289174,
1295020,
},
["Abalorio 1 activado"] = {
1289175,
1295014,
},
["[DNT] Deactivate Trinkets"] = {
1289176,
1295017,
},
["[DNT]RP Attack Area Trigger"] = {
1289189,
},
["[DNT] Ping Taplist -> Missile -> Summon"] = {
1289193,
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
["Colmillo de Ula'tek"] = {
1308808,
},
["Volver a la Ciudad de Lunargenta"] = {
1289222,
},
["[DNT]Blood Stain"] = {
1289233,
},
["[DNT]Bug Juice"] = {
1289235,
},
["Súplica espiritual"] = {
1289239,
1289245,
},
["Añade visual de desaparición"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["Cascada podrida"] = {
1289268,
1289270,
},
["Veneno solidificado"] = {
1289282,
},
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["Paso entrelazado"] = {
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
["Lanzamiento de revolorraya"] = {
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
["En busca de venganza"] = {
1289350,
},
["Manifestar angustia"] = {
1289354,
},
["Añadir accesorio de hogar: Puerta de casa del árbol de jardín exuberante"] = {
1289359,
},
["Añadir accesorio de hogar: Tejado de casa del árbol de jardín exuberante"] = {
1289361,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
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
["Interrumpir lanzamiento"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["Agitación en lo profundo"] = {
1289400,
},
["Mejora corrosiva"] = {
1289423,
1292295,
1293602,
},
["Disco de seguridad de Tyr"] = {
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
["Encargado por:"] = {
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
["Posando"] = {
1289473,
},
["[DNT] Community Wax Player Choice"] = {
1289474,
},
["Donar cera comunitaria"] = {
1289475,
},
["Recibir cera comunitaria"] = {
1289476,
},
["Donación de cera recibida hace poco"] = {
1289477,
},
["Cera donada hace poco"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["¡Al horno de las velas!"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
},
["¡Más brillante!"] = {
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
["Espíritu guía"] = {
1289508,
},
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["Seguridad ágil"] = {
1289513,
},
["Venom Sigil [DNT]"] = {
1289517,
1289542,
},
["[DNT] Speak to Er'inye"] = {
1289524,
1289551,
1289857,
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
["[DNT] Jump Attack"] = {
1289559,
},
["Teletransporte espectral"] = {
1289560,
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
["Bendición de la abundancia"] = {
1289575,
},
["Marcar a Thrall"] = {
1289576,
1289703,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["Aparición de excavador"] = {
1289585,
},
["Sangre y aliento"] = {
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
["Sujetando vasija de cera"] = {
1289663,
},
["Adorno de perlas"] = {
1289685,
},
["Atadura del despertar"] = {
1289696,
1295196,
1306178,
1312137,
},
["[DNT] Empty Soul Spawn"] = {
1289701,
},
["[DNT] Death Spell"] = {
1289706,
1289708,
1289709,
},
["[DND] Firework - Red - Normal or Triburst"] = {
1289710,
},
["Engendro de Ula'tek"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["Actualizar auras de zona y cambio de fase (creador de demonios)"] = {
1289720,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
},
["Armamentos sacros"] = {
1289728,
1289890,
1289892,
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
["Arnés de oso de guerra Secacorteza"] = {
1289737,
1289799,
},
["Sujeción de ferrosavia"] = {
1289743,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["Tirada de bonus de arca pródiga"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["Portal a Desembarco de Tokka"] = {
1289768,
},
["Rostro de batalla"] = {
1289789,
1293563,
},
["Amani Endeavor [DNT]"] = {
1289790,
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
["Añadir escrito de reyes"] = {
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
["Pira hambrienta"] = {
1294742,
1305399,
1305421,
},
["Furia de los loa"] = {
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
["Escolta secreta"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["Rastreador de distancia de Escolta secreta"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["Grieta"] = {
1289913,
},
["Pesadilla eterna"] = {
1289915,
},
["Amani inquieto"] = {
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
["Llamada de la devoción"] = {
1289971,
1291558,
},
["Hedor del clamavides"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["Colocar vela"] = {
1289934,
},
["La cera es pegajosa"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["Persecución entregada"] = {
1289949,
1289951,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["Pergamino arrugado"] = {
1289960,
},
["Generic: Turn-in Circle, Dark Blue, 3x"] = {
1289961,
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
["Almas perdidas"] = {
1289978,
1290272,
1290310,
},
["Invocar escolta"] = {
1289982,
},
["Atrapaalmas"] = {
1290469,
},
["Involutándose"] = {
1290001,
1290003,
1306133,
1307890,
},
["¡Cera en la vasija!"] = {
1290027,
},
["Agarre necrótico"] = {
1290032,
},
["Glóbulo de veneno"] = {
1290033,
},
["Torrente venenoso"] = {
1290179,
},
["[DNT] Recording Start"] = {
1290048,
},
["Poción desechada"] = {
1290049,
},
["Reliquia maltratada"] = {
1290053,
},
["Cámara de exploración"] = {
1290055,
},
["Aviso de fuera de alcance"] = {
1290062,
},
["Black Hole Trigger"] = {
1290069,
},
["Aviso de demasiado cerca"] = {
1290087,
},
["Libertad espiritual"] = {
1290093,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["De nuevo a la distancia óptima"] = {
1290098,
},
["Proyectil de vómito de serpiente"] = {
1290108,
},
["Estómago molesto"] = {
1290109,
},
["Dar un mordisco"] = {
1290111,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["Ahora con las dos"] = {
1290141,
1331085,
},
["Con las dos"] = {
1290142,
},
["No te pares"] = {
1290143,
},
["Corazón lleno de música"] = {
1290148,
1290204,
},
["Espera a Thromnil"] = {
1290158,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["Dominio de Ula'tek"] = {
1290189,
1290193,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["Evento de señal de luz"] = {
1290206,
},
["Agallas de la flor de vid"] = {
1290208,
1290216,
1290217,
},
["Evento de clímax"] = {
1290210,
},
["[DNT] Increment Soulcoil Rite"] = {
1290219,
},
["[DNT] Jump-Charge-Pull"] = {
1290220,
},
["[DNT] Candle Pot - Summon"] = {
1290233,
},
["[DNT] Wax Pot Cleanup"] = {
1290234,
},
["¡Vasija llena!"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["¡Mecha en la vasija!"] = {
1290238,
},
["¡La cera quema!"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["¡La vasija no está llena!"] = {
1290246,
},
["¡Vasija con la mecha caliente!"] = {
1290248,
},
["¡Vasija enfriada!"] = {
1290249,
},
["[DNT] Apply Wick in the Pot"] = {
1290251,
},
["[DNT] Add to Major02"] = {
1290252,
},
["[DNT] Major Event Scheduler"] = {
1290255,
},
["12.1 Ulatek -  WQ Complex 28 - Cataloging - Cosmetic - Poison Beam Channel (RRN)"] = {
1290257,
},
["Registrando algas"] = {
1290262,
},
["Algo malo dentro"] = {
1290266,
},
["Tintinear"] = {
1290977,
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
["Cantando villancicos"] = {
1290303,
1331099,
},
["¡La vasija no quema!"] = {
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
["[DNT] Tick - Swim Idle"] = {
1290340,
},
["[DNT] Energy to 100 (80s)"] = {
1290341,
},
["Colgante"] = {
1290353,
1290376,
},
["Almavolutada"] = {
1292751,
1292760,
1311788,
1313728,
},
["Registrando arbustos"] = {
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
["Dar regalo 02"] = {
1290377,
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
1290411,
},
["Extinguir sombra fundida"] = {
1290397,
},
["Aura de sombra fundida"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["Material de la Forja de Maná"] = {
1290406,
},
["Huevos detonantes"] = {
1290408,
},
["Carga aqir"] = {
1290412,
},
["Aire venenoso"] = {
1290415,
},
["Ayuda de Anduin y Faerin"] = {
1290416,
},
["Velada de nobles"] = {
1290417,
},
["Curiosidad de Astalor"] = {
1290418,
},
["Egg Proc (DNT)"] = {
1290430,
},
["Collect Loot (DNT)"] = {
1290444,
},
["Sobrecargando portal"] = {
1290452,
},
["Recalibrando cuidadosamente"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["Desenredando maraña de mechas"] = {
1290474,
},
["[DNT] Exit Combat Phase"] = {
1290477,
},
["[DNT] Portal - Summon - Voidwalker"] = {
1290488,
},
["[DNT] Countdown Timer"] = {
1290496,
},
["[DNT] Carry Crate"] = {
1290500,
1313863,
},
["Escuchar conversación"] = {
1290501,
},
["[DNT] TEST May delete later"] = {
1291592,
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
["[DNT]Cobra Summon"] = {
1290545,
},
["Lluvia mutagénica"] = {
1290548,
1290549,
1290551,
1290562,
},
["Escudo del segundo"] = {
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
["Runa vantus: Mareas"] = {
1303170,
1303171,
},
["Client Scene (DNT)"] = {
1290563,
1290731,
},
["Doble mordedura"] = {
1290570,
1299067,
},
["Residuos de ambargomoso"] = {
1290572,
},
["Desenredando..."] = {
1290580,
},
["¡Desenredado!"] = {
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
["Muerto volátil"] = {
1290632,
1290649,
1290658,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["Locura chasqueadora"] = {
1290611,
},
["Listo para bañar cachorros"] = {
1290615,
},
["Silbato óseo de Minchi"] = {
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
["Pisotón iracundo"] = {
1290643,
},
["Ultracongelado"] = {
1290646,
},
["Medición de campo de invisibilidad"] = {
1290653,
},
["Burbujas de veneno"] = {
1290655,
},
["Etiqueta - Fase de búsqueda (con retardo)"] = {
1290657,
},
["Invocar criatura alimaña"] = {
1290660,
},
["Sumersión -> Emersión"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["Esputo de nidada"] = {
1290666,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["Vínculo probado"] = {
1290677,
},
["Siseo vengativo"] = {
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
["Invisibilidad de Y'mera"] = {
1290707,
},
["Nova de traslación"] = {
1290711,
1290740,
1290742,
1290743,
1292793,
1292794,
1296021,
1296025,
},
["Núcleo de poder volátil"] = {
1290730,
},
["Desgarro espacial"] = {
1324571,
},
["Comenzar misiones"] = {
1290739,
},
["Portal al Asalto Raudoescarcha"] = {
1290741,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["Explosión megatónica"] = {
1290775,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["¡Haz de aprendizaje!"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["¿Dónde está la vasija de la vela?"] = {
1290764,
},
["Portal al Monte Mugamba"] = {
1290765,
},
["Vínculo de invisibilidad cortado"] = {
1290768,
},
["Portal a Vol'dun"] = {
1290769,
},
["Cogiendo vasija de cera"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["Agarre de gatito"] = {
1290795,
},
["¡Fabrica velas!"] = {
1290796,
},
["Mordisco de relámpago"] = {
1290797,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["Desvío Arcano"] = {
1290808,
},
["Armonización espectral de Leona"] = {
1290807,
},
["[DNT] Controller"] = {
1291243,
1292030,
1332652,
1332654,
},
["Despertar del linaje"] = {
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
["A montar"] = {
1290873,
},
["Preparación para el vuelo"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["Armonización espectral umbría"] = {
1290886,
1290971,
},
["Sino ineludible"] = {
1290890,
},
["Frío inclemente"] = {
1290894,
},
["Bailar ante la mirada de todos"] = {
1290939,
1309902,
1309904,
},
["Eliminar aura de vuelta a casa de Plumatormenta"] = {
1290944,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["Expulsión de tinta"] = {
1291021,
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
["Grito desesperado"] = {
1290984,
},
["Corpse Extender [DNT]"] = {
1291606,
1292033,
},
["Proyección de Decimus"] = {
1291025,
},
["Pergamino ren'dorei manifestado"] = {
1291032,
},
["[DNT] Player Controlling Vehicle"] = {
1291066,
1311992,
},
["[DNT] Player Controlling Lynx"] = {
1291070,
},
["[DNT] Player Inside WMO"] = {
1291074,
},
["Colocar reliquia en el altar"] = {
1291079,
},
["Portando reliquia: guja llameante"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["Inspeccionar reliquia"] = {
1291094,
},
["Soltar reliquia"] = {
1291095,
},
["[DNT] Buffer"] = {
1291108,
},
["Phase Transition Stage 01 -> Intermission 01"] = {
1291111,
},
["Brasas"] = {
1291113,
},
["Fixup [DNT]"] = {
1291122,
},
["Muñeco de interacción"] = {
1291131,
},
["Anillos tormentosos"] = {
1319391,
1319392,
1319393,
},
["Tesoro de investigación"] = {
1291155,
},
["Ritual profano"] = {
1291492,
},
["¡Asegurar las trampillas!"] = {
1291158,
},
["¡Sopa va!"] = {
1291159,
1291443,
},
["¡Fuego va!"] = {
1291160,
1291161,
1291348,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 1. Maintain [DNT]"] = {
1291162,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 2. Summon [DNT]"] = {
1291164,
},
["Marcar águilas invisibles"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["Atrapaalmas: expulsión"] = {
1291178,
},
["Refuerzos abisales"] = {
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
["Sumersión de intermedio"] = {
1291260,
},
["Colocando ancla de partículas oscuras"] = {
1291263,
1291428,
},
["Recoger reliquia"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["Portando reliquia: dagas"] = {
1291272,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["Portando reliquia: gran hacha"] = {
1291307,
},
["Portando reliquia: lanza"] = {
1291314,
},
["[DNT] Hour of Need"] = {
1291332,
},
["Abrir la falla"] = {
1291333,
1291424,
},
["A través de la falla"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["Capa velada por la Luz"] = {
1291349,
1297319,
1298067,
1300495,
1302114,
1303910,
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
["[DNT]Label Group 1"] = {
1291391,
},
["[DNT]Label Group 2"] = {
1291392,
},
["[DNT]Label Group 3"] = {
1291393,
},
["Aparición venenosa"] = {
1291397,
},
["Carga dentada"] = {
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
["Recoger guja"] = {
1291426,
},
["[DNT] Blood Barrier"] = {
1291439,
},
["[DNT] Blood Elf Orphan Time Paradox"] = {
1291447,
1293506,
1293509,
},
["[DNT] Blood Elf Orphan Time Paradox 2"] = {
1291450,
},
["Recoger hacha"] = {
1291451,
},
["Recoger dagas"] = {
1291453,
},
["Chaparrón ácido"] = {
1291454,
1291462,
1291469,
1291470,
1291476,
1300504,
1300505,
1300506,
1300507,
1300511,
},
["Embate de hendidura"] = {
1291468,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["Clonar apariencia de cachorro"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["Globo de alma"] = {
1291520,
},
["Dínamo cronal"] = {
1291522,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["Entereza sanguínea"] = {
1291530,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["Aroma a alma nueva"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["Bilis nociva"] = {
1298880,
1298882,
1298884,
1311673,
},
["Plumaje volátil"] = {
1291559,
1291603,
1291610,
},
["Alma corrosiva"] = {
1291561,
1301467,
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
["Teletransporte al Bancal del Magister"] = {
1291578,
1312047,
},
["Fauces de ofidio"] = {
1303472,
},
["[DNT] Summon BBEG"] = {
1291582,
},
["Explosión de serpiente"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["Espora vil"] = {
1291613,
},
["¡Eres el último escondido!"] = {
1291616,
},
["Espíritu arremolinado"] = {
1291619,
1291620,
1291621,
1300468,
1309288,
1309541,
},
["Transportando relicario"] = {
1291623,
1292285,
1292286,
},
["Barrera temporal"] = {
1296064,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["Clonar apariencia de vehículo de cachorro"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["¡Suelta la vasija!"] = {
1291653,
},
["[SIN USO]Catalizador de tormenta"] = {
1291654,
},
["Fijar velocidad: 2,5"] = {
1291655,
},
["Fijar velocidad: 10"] = {
1291656,
},
["Círculo verde"] = {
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
["Desequilibrio y aturdimiento"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["Piedra ritual de cazador"] = {
1295897,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["Ojo de culebra enroscada"] = {
1297385,
},
["Amolita pulida"] = {
1301037,
1301039,
},
["Serpenteo a las armas"] = {
1291693,
},
["¡Libera la vela!"] = {
1291695,
},
["Llamada del señor de linaje"] = {
1291699,
1291703,
1291707,
1291708,
},
["Ala corrosiva"] = {
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["Lanza de punta venenosa"] = {
1291716,
},
["Asalto icariano"] = {
1291722,
1291765,
1291766,
1291774,
},
["Yugo viperino"] = {
1291869,
1291878,
1291899,
1303471,
},
["Nube mefítica"] = {
1303470,
},
["Mirada de gorgoneion"] = {
1302873,
1303469,
},
["Mordisco de Zul'jan"] = {
1291726,
},
["Alimentar pecelince"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["Embestida corrupta"] = {
1291733,
},
["Fire Powerup - Despawn [DNT]"] = {
1291740,
},
["[DNT] Umbral Shell - Summons"] = {
1291757,
1291760,
},
["Concha giratoria"] = {
1291759,
1291777,
1291916,
1291917,
1291918,
1291919,
1296061,
1296062,
1296070,
},
["[DNT] Step Tracker"] = {
1291761,
},
["[DNT]Sunwing Death Marker"] = {
1291768,
},
["Inundación venenosa"] = {
1292032,
},
["Minchi"] = {
1291781,
},
["Return to Location (DNT)"] = {
1291798,
},
["[DNT] PSU Dummy Phase"] = {
1291812,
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
["Colmillo corrosivo"] = {
1291832,
},
["Ping Minchi [DNT]"] = {
1291835,
},
["Mirada corrosiva"] = {
1291861,
},
["Escamas corrosivas"] = {
1291862,
},
["[DNT] Create Gear"] = {
1291874,
},
["Recipiente ritual de volutador de almas"] = {
1307599,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["Batacazo potente"] = {
1291922,
1291923,
1293460,
1296092,
1296094,
1296095,
1296133,
1296135,
1296138,
1300237,
},
["Golpes constantes"] = {
1291929,
1291930,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["¡Atascada en la vasija!"] = {
1291937,
},
["¡Vela terminada!"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["Comunicando"] = {
1291985,
1292496,
1292759,
},
["Hebra pegajosa"] = {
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
["Muerte atrayente"] = {
1291998,
},
["Veneno rezumante"] = {
1292007,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["Descargas viles"] = {
1292018,
},
["[DNT] Reward Treats - 5"] = {
1292026,
},
["[DNT] Reward Treats - 10"] = {
1292027,
},
["Detector de recogida"] = {
1292037,
},
["Inventario"] = {
1292038,
1292632,
},
["Ayudar a levantarse"] = {
1292043,
},
["Colocando baliza de telemetría"] = {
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
["Barrera atada"] = {
1292051,
1296065,
},
["Inercia corrosiva"] = {
1292053,
},
["Poderío heroico"] = {
1292058,
},
["Eliminación de inventario"] = {
1292061,
},
["Cebo venenoso"] = {
1292067,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 1"] = {
1292075,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 2"] = {
1292078,
},
["[DNT] Patrol Task Beacon"] = {
1292084,
},
["Restos insomnes"] = {
1292085,
},
["[DNT] cancel donation channel"] = {
1292090,
},
["Elementales de agua"] = {
1292093,
1292094,
1292095,
1292096,
},
["Rope [DNT]"] = {
1292097,
},
["[DNT] Shrine Cosmetic"] = {
1292103,
},
["Lanzamiento de champiñón"] = {
1292104,
1292105,
1300378,
},
["Anamnesis del Omnium"] = {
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
["Presencia corrosiva"] = {
1292112,
1292144,
},
["Chispa del Omnium"] = {
1292113,
},
["Tempestad del tormento"] = {
1292127,
1292128,
1292129,
1292140,
1292146,
1292178,
1292659,
1292663,
},
["Hekte corrosivo"] = {
1292153,
},
["Plumaje lítico"] = {
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["Retorno entregado"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["Pergaminos tortolianos"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["Poder colérico"] = {
1292199,
},
["Golpes inquietantes"] = {
1292202,
1298972,
},
["Petulancia"] = {
1292203,
1298974,
},
["Miasma escupidor"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["Tocado por el frío"] = {
1292217,
},
["Tótem del despertar"] = {
1292218,
1295150,
},
["Red de micelio"] = {
1292221,
},
["Escudos del Vacío"] = {
1292224,
},
["Grilletes de gravedad"] = {
1293565,
1293843,
},
["Sacrificio Arcano"] = {
1292227,
1295987,
},
["Vínculos cósmicos"] = {
1292232,
1294036,
1294037,
1294039,
1294040,
},
["Champiñomancia"] = {
1292238,
},
["Dando pasos de fase"] = {
1292239,
1296892,
1296893,
1296902,
1296905,
},
["Ciclo de uróboros"] = {
1292249,
1303468,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["Recogiendo el hacha de Shadra'kor"] = {
1292269,
},
["Corrientes de vapor"] = {
1292271,
},
["Horror cósmico"] = {
1292272,
1294643,
},
["Cuásar en espiral"] = {
1292273,
1294681,
},
["Vid espinosa"] = {
1292274,
1297708,
1297711,
1297720,
},
["Lecho de primambreros"] = {
1292275,
1297754,
1297755,
1297756,
},
["Ascensor de veneno"] = {
1292276,
1292544,
},
["Equilibrio de esencia"] = {
1292277,
1297829,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["Cápsula flotante"] = {
1292288,
},
["Burbuja remanente"] = {
1292290,
},
["[DNT] Reacting"] = {
1292294,
},
["Caracola condenadamente cortante"] = {
1292299,
1308341,
},
["Tótem de Torga quebradizo"] = {
1292300,
},
["Adquisición de lazo de control mental"] = {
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
["Eco de Jawae"] = {
1292313,
},
["Recogiendo el bastón de la vigilia del águila"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["Recogiendo el blandón de la llama desatendida"] = {
1292347,
},
["Recogiendo la corona de los siete derechos"] = {
1292351,
},
["Control mental de devorador - Lazo"] = {
1292354,
1292355,
},
["Recogiendo los huesos de la orientación"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["Recogiendo la hoja del reflejo de Zan'jali"] = {
1292364,
},
["Gnok, Gnok, ¿quién es?"] = {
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
["Ojos malignos"] = {
1292388,
1292752,
1292758,
1292761,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 01 - Reward Rank 1 - Decor"] = {
1292393,
},
["Controlar un devorador"] = {
1292408,
},
["Pisotón primordial"] = {
1292435,
1292437,
},
["[DNT] Boss Kill"] = {
1292438,
},
["Devorar restos"] = {
1292442,
1292479,
1292483,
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
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun"] = {
1292478,
},
["Impacto de Fuego"] = {
1292488,
},
["Pescado asqueroso"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["Detector de peces"] = {
1292494,
1295448,
},
["Resguardo de sierpe"] = {
1292499,
1297030,
1317601,
},
["Lanza ancestral"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["Hélice del Vacío"] = {
1292509,
1292511,
},
["Aura de chispita caótica"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["Investigar montón de maleficio"] = {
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
["Miasma de alteración mental"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["Esporas de Naigtal"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["Interrupción de control mental"] = {
1292584,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["Cosmético invisible"] = {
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
["Cargar inventario"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["Ácido en las venas"] = {
1292642,
},
["Vínculo de sacrificio"] = {
1292643,
},
["Protección de los Med'jai"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["Da igual."] = {
1292658,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["Tirar muy fuerte"] = {
1292661,
},
["¡Teletransportado!"] = {
1292662,
},
["Barrido necrótico"] = {
1292665,
},
["[DNT] Heal Nearest Enemy - 2"] = {
1292667,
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
["Teletransporte inminente"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["Final espantoso"] = {
1292682,
},
["Provocador de furia"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["Caos encantado"] = {
1292697,
},
["Latido de profesión"] = {
1292704,
},
["Llama encantada"] = {
1292740,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["Alma insomne"] = {
1292744,
},
["Influencia corruptora"] = {
1292776,
},
["Transformación de Epu"] = {
1292784,
},
["Transformación de Nema"] = {
1292785,
},
["Transformación de Gebbo"] = {
1292786,
},
["Epu derrotada"] = {
1292787,
},
["Gebbo derrotado"] = {
1292789,
},
["Nema derrotado"] = {
1292790,
},
["Llama ligada al hielo"] = {
1292795,
},
["Llamas espeluznantes"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["Bendición de Shaja"] = {
1292803,
1302381,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["Red enredadora"] = {
1292811,
1292817,
1293369,
1293454,
1293458,
},
["Ráfaga de hielo excavadora"] = {
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["Concha antiveneno"] = {
1292822,
},
["Suspendido"] = {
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
["[DNT] Obliteration Spheres - 2"] = {
1292837,
},
["[DNT] Obliteration Spheres - 1"] = {
1292839,
},
["[DNT] Obliteration Spheres - Aura"] = {
1292840,
},
["Boleadoras equilibradas"] = {
1292841,
1293095,
1293417,
1293419,
},
["Toxina gélida"] = {
1292844,
},
["Colocando ancla de enfoque"] = {
1292845,
},
["Cascatrampa serrada"] = {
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
["[DNT] Anchor Credit"] = {
1292854,
1292855,
1292856,
1293034,
},
["[DNT] Rift Vortex - 1"] = {
1292859,
},
["Conectando ancla de enfoque"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["Caída espiritual"] = {
1292863,
1305692,
},
["Ectorralenticación"] = {
1292867,
},
["Espíritu volátil"] = {
1292869,
},
["Conexión anclada"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
},
["Lastrado"] = {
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
["Puerta anclada"] = {
1292888,
},
["Perforación virulenta"] = {
1292889,
1292890,
1293004,
},
["Controlar veneno"] = {
1292892,
},
["Trampas para almas"] = {
1292905,
1293042,
1293104,
},
["Contrato negociable"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["Revelación del Vacío"] = {
1293017,
},
["Lluvia de sssacrificios de Ula'tek"] = {
1293018,
},
["Devorador bajo control"] = {
1293019,
},
["Corpse Trap - Visual"] = {
1293026,
},
["Maltransportado"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["Inundación del tormento"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["Tormenta serpentina"] = {
1296895,
1296897,
1296899,
},
["Espíritu de rebelión"] = {
1293052,
1293055,
},
["Bomba de aceleración"] = {
1293054,
1293056,
1293060,
1293116,
},
["Alma redimida"] = {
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
["Adivinación mediante el Vacío"] = {
1293066,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["Cápsula de remanente"] = {
1293097,
},
["Activar trampas para almas"] = {
1293114,
},
["Transportando la hoja del reflejo de Zan'jali"] = {
1293120,
},
["Saltación"] = {
1293122,
},
["Cascabel de crúor"] = {
1298559,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["Llamada de la tormenta de la sierpe"] = {
1293131,
},
["Vial sanguino"] = {
1293135,
1293138,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["Transportando el hacha de Shadra'kor"] = {
1293193,
},
["Transportando el bastón de la vigilia del águila"] = {
1293195,
},
["Ataduras del despertar"] = {
1293197,
},
["Transportando el blandón de la llama desatendida"] = {
1293200,
},
["Transportando los huesos de la orientación"] = {
1293201,
},
["Transportando la corona de los siete derechos"] = {
1293202,
},
["Gran caída"] = {
1293203,
1293205,
},
["Profundidades aferradoras"] = {
1293212,
1300470,
1300508,
},
["Desenredar resguardo mágico"] = {
1293215,
1293364,
1293367,
},
["Orbes de Ula'tek"] = {
1293216,
},
["Vórtice de abducción"] = {
1293217,
1293226,
1293328,
},
["Combinando ingredientes"] = {
1293231,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["Oleada de angustia"] = {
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
1293291,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Ping"] = {
1293246,
},
["[DNT] Ula'tek Wind Serpents"] = {
1293272,
},
["[DNT] Candle Yank Warning"] = {
1293279,
},
["[DNT] Bonus Event Eligible Aura"] = {
1293290,
},
["Estandarte de guerra Amani ajado"] = {
1295770,
},
["Nieve rápida"] = {
1293335,
},
["Experimento abyecto"] = {
1293338,
1293339,
},
["Represalia inquieta"] = {
1293343,
},
["Perforavacío"] = {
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
["Suicidio instantáneo - Veneno"] = {
1293365,
},
["Vigor de veneno"] = {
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
["En la casa"] = {
1293382,
},
["[DNT] Visibility Booster"] = {
1293384,
},
["Override Display (DNT)"] = {
1293413,
},
["(DNT) Override"] = {
1293416,
},
["¡Al timón!"] = {
1293430,
},
["Invocar a Tokka"] = {
1293431,
},
["[DNT] Port to Cave"] = {
1293435,
1293436,
},
["[DNT] Port to Transit Hub"] = {
1293438,
1293439,
},
["Desgarro del verdugo"] = {
1293457,
},
["Abrir cámara"] = {
1293463,
},
["Acompañado por Thaze'ala"] = {
1293470,
1300158,
},
["Invocar a Thaze'ala"] = {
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
["Infusión de esencia Hal'hadar"] = {
1293498,
},
["Ka'bubb"] = {
1293503,
1293504,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["Procesión"] = {
1293533,
},
["Resguardo de hablallamas"] = {
1293534,
},
["Patada de cabezabalón"] = {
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
["Oscuridad rebosante"] = {
1293564,
},
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["Posibilitador de Marca de muerte"] = {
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
["Coger canoa reforzada de Tintacola"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["Resaltar Lanzamiento demoledor"] = {
1293603,
},
["Resaltar Lanzamiento destrozador"] = {
1293610,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["Cogiendo mecha"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["Frentes engañosos"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["Inmunidad cíclica"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["Salvavidas"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["Escuchar otro relato"] = {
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
["Aluvión abyecto"] = {
1293749,
1302964,
1302966,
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
["[DNT] Wake of the Darkwell Completion RP"] = {
1293778,
},
["[DNT] Candle Workshop Start Notification"] = {
1293780,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun Destroyed"] = {
1293791,
},
["Reparar esquife"] = {
1293797,
},
["Golpe de sierpe"] = {
1293825,
1294982,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["[DNT] Death World"] = {
1293837,
},
["Escudado por la vida"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["Autoestopista indeseado"] = {
1293854,
},
["Canoa destartalada"] = {
1293869,
1294083,
},
["Lanzamiento de larva"] = {
1293873,
},
["Charco potenciador"] = {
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
["Lanza de resguardo de rompehechizos"] = {
1293894,
},
["Dificultad"] = {
1293896,
},
["Empujón de elección del jugador"] = {
1293897,
},
["Nivel de mundo - Heroico"] = {
1293898,
1295714,
},
["Nivel de mundo - Mítico"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["Gemelo venenonato"] = {
1293910,
1294000,
},
["[DNT] Summon Canoe"] = {
1293912,
1294108,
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
["Crear emético de Dezi"] = {
1293933,
1293936,
},
["Purgar veneno"] = {
1293939,
1308203,
},
["Recompensa de puzle"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["Añadir veneno a la izquierda"] = {
1293951,
},
["Añadir veneno al centro"] = {
1293952,
},
["Añadir veneno a la derecha"] = {
1293953,
},
["Ola de choque exterminadora"] = {
1293960,
},
["Convocación del Vacío"] = {
1293961,
1293963,
1293964,
},
["Cascada marchitadora"] = {
1293974,
1293975,
1293976,
1293977,
},
["[DNT] Candle Shutdown Ping"] = {
1293984,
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
["Ira voraz"] = {
1294002,
},
["Muertes rituales"] = {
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
["NPC Juggle Torch (Juggling) - until canceled"] = {
1294044,
},
["Explosión de procesador fúngico"] = {
1294049,
},
["Olas gemebundas"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
},
["Zancada espiritual"] = {
1294101,
},
["[DNT] Sky is Falling - Delay"] = {
1294061,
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
["Resguardo de veneno"] = {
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
["Baraat el Certero"] = {
1294103,
},
["Emetic Administered - Medic La'una Vomits [DNT]"] = {
1294118,
},
["[DNT] Brazier Aura 5 Count"] = {
1294139,
},
["[DNT] Brazier Aura 10 Count"] = {
1294142,
},
["Sobering Elixir 02 - Kill Credit to Player Only [DNT]"] = {
1294166,
},
["Alquimia olvidada"] = {
1294172,
},
["Eliminar telarañas"] = {
1294176,
},
["[DNT] Brazier Aura Trigger"] = {
1294181,
},
["[DNT] Naigtal Fungal Spores VFX"] = {
1294193,
},
["Chispa de las mareas"] = {
1305974,
},
["Exorcizar corrupción"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["Sangre de Sszorak"] = {
1294235,
},
["Ira de Sszorak"] = {
1294237,
},
["Mezcla de Vashnik"] = {
1294244,
1294250,
},
["Propulsión de alaespíritu"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
},
["Orden de la muerte"] = {
1294261,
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
["Confín oscuro"] = {
1294279,
},
["Talismán de guía de almas"] = {
1294286,
},
["Canalización cosmética de sanación"] = {
1294294,
},
["Bilis sanguina"] = {
1294296,
1294298,
1294306,
1295951,
},
["Colocando reliquia"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["Óculo buscapulsos"] = {
1296971,
},
["Silbato óseo de ofidio"] = {
1296890,
},
["Veneno desgarraespíritu"] = {
1297099,
},
["[DNT]Void Infusion"] = {
1294337,
},
["Bilis ennegrecida"] = {
1294346,
1294355,
1294359,
1294553,
1295949,
},
["Alternar puntuación"] = {
1294424,
},
["Destruir plataforma central"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["¡Atacar la vasija!"] = {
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
["Tormenta de esporas"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["Orden de la epidemia"] = {
1294478,
1294480,
},
["Rastreador de Corrupción contenida"] = {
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
["Hierbas medicinales"] = {
1294511,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294627,
},
["[DNT] Kill Automaton"] = {
1294522,
},
["[PH] Spirit Vission"] = {
1294532,
},
["Impulso llameante"] = {
1294539,
1294540,
1294542,
1294547,
},
["Revivir espíritu"] = {
1294556,
1294558,
1294559,
1294560,
},
["Siseo penetrante"] = {
1294557,
},
["Creando pergamino sanador"] = {
1294564,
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
["Ula'tripas"] = {
1294614,
},
["Monstruosidad inefable"] = {
1294616,
},
["Ruina abrumadora"] = {
1294618,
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
["Ola de veneno"] = {
1294637,
},
["Aniquilación inexorable"] = {
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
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
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Summon"] = {
1294664,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Targeting"] = {
1294667,
},
["[PH] Horse with Hat"] = {
1294677,
},
["Armada"] = {
1294731,
},
["Activada"] = {
1294732,
},
["Hal'hadar atrapados"] = {
1294733,
},
["Criatura atrapada"] = {
1294734,
},
["Jugador atrapado"] = {
1294735,
},
["Desplegable"] = {
1294741,
},
["Viento inquebrantable del rey"] = {
1294745,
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
["Frenesí venenoso"] = {
1294762,
1294764,
},
["Generic: Interact"] = {
1294772,
},
["Enjambre retumbante"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["Petrificación cristalina"] = {
1294784,
1294807,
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
["Gas ponzoñoso"] = {
1294797,
},
["12.0.7 Showdowns - Naigtal - Skiff - Enter Phase DISABLED"] = {
1294814,
},
["Skiff Rider Aura - Gun / Repair"] = {
1294817,
},
["Purgando veneno"] = {
1294829,
1296183,
1296329,
1296336,
},
["Garra gélida"] = {
1294851,
1294852,
},
["Provocación degradante"] = {
1294855,
1295117,
},
["Ola de choque galáctica"] = {
1294858,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["Tortuga de guerra"] = {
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
["Creando pergamino sanador, segundo intento"] = {
1294885,
},
["Despertar Crepuscular"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["Erradicador de infestaciones de Ruma"] = {
1295253,
},
["Lanzadores piroconcha"] = {
1294908,
},
["Destreza incomparable"] = {
1294905,
},
["Forraje abundante"] = {
1294926,
1297381,
},
["Llama serpenteante"] = {
1295395,
},
["Contestación incomparable"] = {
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
["Caparazonazo"] = {
1294953,
1294955,
1300349,
},
["Azta'rec Spawn [DNT]"] = {
1294959,
},
["12.1 Delves - TwilightsBlade01 - V04 - T3 Taxi: Anim Replace"] = {
1294960,
},
["Aniquilación de tortuga"] = {
1294962,
1294974,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["Hora del baño"] = {
1294985,
},
["Armamento recuperado"] = {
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
["Erupción estigia"] = {
1295025,
1295261,
1295563,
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
["Ritual anclado"] = {
1295056,
},
["Cristal perturbado"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["Infección explosiva"] = {
1295082,
1295166,
1299949,
},
["Infección succionadora"] = {
1295083,
1295214,
1295231,
1295244,
1295380,
1295382,
1295584,
1299941,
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
["[DNT] Halduron Shoots Bow - Missile"] = {
1295108,
},
["Antecámara Sur"] = {
1295118,
},
["Recuento"] = {
1295127,
},
["Brillo lustroso"] = {
1295147,
},
["Exploratorio olvidado"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["Tajo de zarpa"] = {
1295158,
},
["[DNT] Library Hallway"] = {
1295160,
},
["Prey Ghostly Cosmetic"] = {
1295172,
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
["Roca en colapso"] = {
1295202,
1298313,
},
["Armadura de tela"] = {
1295205,
},
["Ping Injured Soldiers [DNT]"] = {
1295206,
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
["Armadura de cuero"] = {
1295220,
},
["Armadura de malla"] = {
1295221,
},
["Armadura de placas"] = {
1295222,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["Vapor inyectado de escarcha"] = {
1295248,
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
["Vapor de devoravacíos"] = {
1295256,
1295575,
},
["Vapor de esporas fúngicas"] = {
1295262,
},
["Receptáculo del despertar"] = {
1295263,
1297631,
1297632,
1313131,
},
["Neutralización venenosa"] = {
1295265,
},
["Vapor rompeataduras"] = {
1295266,
1295536,
},
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["Cuerda de escape"] = {
1295292,
1295294,
1310528,
1310529,
},
["Gol"] = {
1295293,
1295331,
1299355,
1299362,
},
["Proyector de barrera de maná"] = {
1295295,
},
["Amplificador de ola de choque"] = {
1295296,
},
["Pluma de alaespíritu"] = {
1295297,
},
["Cabezabalón"] = {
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
["¡Resiste!"] = {
1295310,
},
["Balón neutro"] = {
1295317,
1295320,
},
["[DNT]Pull-In Orb Immunity Aura"] = {
1295319,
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
["Apretón de espora"] = {
1295372,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["Frenesí territorial"] = {
1295399,
},
["¡Pellizco definitivo!"] = {
1295402,
},
["Instinto anormal"] = {
1295403,
},
["Piraña moteada"] = {
1295404,
1295412,
},
["Tlhapi tóxico"] = {
1295405,
1295413,
},
["Cabeza de serpiente de Ula'tek"] = {
1295406,
1295414,
},
["Pezfango sulfúreo"] = {
1295407,
},
["Engullestrellas enroscado"] = {
1295408,
1295416,
},
["Dardo sucio"] = {
1295409,
1295417,
},
["Pez globo contaminado"] = {
1295410,
1295418,
},
["Enjambrañublo"] = {
1295411,
1295419,
},
["Pezfango sulfúrico"] = {
1295415,
},
["Isla Serpenteante"] = {
1295420,
},
["Pesca en aguas venenosas"] = {
1295421,
1306775,
},
["Pesca en templo"] = {
1295422,
1306779,
},
["Estrella marina dorada"] = {
1295424,
},
["[DNT] Summon Wick"] = {
1295438,
},
["Coger pez"] = {
1295441,
1310280,
1310292,
},
["Gastar pez"] = {
1295442,
},
["Veneno de kláxido"] = {
1295446,
},
["Presencia malévola"] = {
1295449,
},
["Transportador del Solsticio de Verano"] = {
1295458,
1296289,
},
["Agitación galáctica"] = {
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["Teletransporte a Los Baldíos"] = {
1295466,
1297706,
},
["Catalizador del Vacío"] = {
1295476,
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
["Jaula del Vacío"] = {
1295496,
1303942,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["Raíz marchita desenterrada"] = {
1295573,
},
["Concentración de Ula'tek"] = {
1295582,
},
["Eco angustiado"] = {
1295585,
1301407,
1301500,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["Propulsión a chorro"] = {
1295593,
1295594,
},
["Bombardeo de nébula"] = {
1295602,
1295642,
1295646,
1295648,
1295652,
},
["Golpe serpenteante"] = {
1295619,
},
["Exploración del laberinto activada"] = {
1295616,
},
["Caída del ocaso"] = {
1295618,
},
["Cámaras del laberinto completadas"] = {
1295620,
},
["Calidez 2"] = {
1295625,
},
["Vendaval reforzador"] = {
1295649,
},
["Máscara antihongos"] = {
1295660,
1295686,
},
["Encantamiento calmante"] = {
1295662,
},
["Flecha de agarre"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["Portal de Azta'rec"] = {
1295693,
},
["Charco nocivo"] = {
1295702,
},
["Adquirir información"] = {
1295709,
1301248,
},
["Hackeando la consola"] = {
1295712,
},
["5 min de drenaje"] = {
1295726,
},
["No soy cobarde"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["Ataque entrópico"] = {
1295748,
},
["Atravesar extensión"] = {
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
["[DNT] Screen Effect - Titans"] = {
1295774,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relic B: Spawn"] = {
1295786,
},
["Lanza de veneno"] = {
1295790,
1295799,
1295800,
},
["Ola de peste"] = {
1306875,
1312427,
},
["Don de uróboros"] = {
1295803,
},
["Esparcir llamas"] = {
1295806,
},
["Tecnología trasladada"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["Facción de las tormentas"] = {
1295827,
},
["Parra de resorte elástica"] = {
1295830,
},
["[DNT] Vine Knockback"] = {
1295847,
1295849,
},
["[DNT] Vine Knockdown"] = {
1295850,
},
["Gas somnífero"] = {
1295851,
1295877,
},
["Soltar parra de resorte"] = {
1295853,
},
["Fragmentos trituradores"] = {
1295854,
},
["Somnolencia de espora"] = {
1295855,
},
["Agarrando una parra de resorte"] = {
1295871,
},
["Salva de Pirofrío"] = {
1295886,
1295891,
1295895,
1295935,
1295945,
1295948,
},
["Ping Hungry Soldiers [DNT]"] = {
1295890,
},
["[DNT]Despawn time"] = {
1295894,
},
["Misiva de hechizo del magister"] = {
1295896,
1303933,
1309638,
},
["Ritual versátil"] = {
1295898,
},
["Ritual crítico"] = {
1295899,
},
["Ritual raudo"] = {
1295900,
},
["Ritual magistral"] = {
1295901,
},
["Mapa estelar proyectado"] = {
1295915,
1300236,
1303893,
},
["Resguardo multiusos de Tokka"] = {
1305857,
},
["Descarga prismática"] = {
1295944,
1295946,
},
["Brillo de Lindormi"] = {
1295927,
1295986,
},
["[DNT] Lindormi's Glow - Disable"] = {
1295932,
1295959,
},
["12.1 Delves - DevouringHost01 - V04 - T1: Missile"] = {
1295943,
},
["Nube de toxinas"] = {
1295955,
1309108,
},
["12.1 Delves - DevouringHost01 - V04 - Slime: Spawn"] = {
1295956,
},
["[DNT] Lindormi's Glow - Enable"] = {
1295957,
},
["Águila espectral presta"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["Disolución Arcana"] = {
1295988,
},
["Muere por mí"] = {
1298270,
},
["Teletransporte a la Tormenta del Vacío"] = {
1295992,
1295993,
1297765,
1297766,
},
["Orden tóxica"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["Comandar bestia"] = {
1296000,
},
["Misil de esporas"] = {
1296007,
},
["Capibarrera"] = {
1296032,
},
["Quiero escuchar \"Legends of Azeroth"] = {
1296033,
1296060,
},
["Maldición de los aqir"] = {
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["Apagar la gramola"] = {
1296044,
1296074,
},
["Armando detonador a distancia"] = {
1296075,
},
["Quiero escuchar \"The Burning Legion"] = {
1296080,
1296081,
},
["Traslado telemétrico"] = {
1296082,
},
["Protocolo de gran salva"] = {
1296085,
1296086,
},
["Quiero escuchar \"Wrath of the Lich King"] = {
1296090,
1296091,
},
["Quiero escuchar \"The Shattering"] = {
1296096,
1296097,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Periodic"] = {
1296098,
},
["Quiero escuchar \"Heart of Pandaria"] = {
1296100,
1296101,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Summon"] = {
1296102,
},
["Quiero escuchar \"A Siege of Worlds"] = {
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
["Quiero escuchar \"Angelic"] = {
1296122,
1296123,
},
["Quiero escuchar \"Ghost"] = {
1296125,
1296126,
},
["Colocando detonador a distancia"] = {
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
["Equipar lanza Amani a la fuerza"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["Activar los detonadores"] = {
1296194,
1297375,
},
["Orgullo de soldado"] = {
1296209,
},
["Embestida necrótica"] = {
1296213,
1296229,
1296230,
1296387,
1296436,
},
["Sssaqueando"] = {
1296216,
1298220,
1309522,
},
["[DNT]Physical Cone RP Impact"] = {
1296218,
},
["[DNT]Nature Cone RP Impact"] = {
1296224,
},
["Escalada incansable"] = {
1296227,
1296228,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["Transferencia de datos"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["Sorpresa explosiva"] = {
1296235,
1296245,
1296249,
1297625,
},
["Atajos de teclado"] = {
1296236,
},
["Evadir en el momento adecuado"] = {
1296237,
},
["Identificación de consumibles"] = {
1296239,
},
["Salud, barrera y sanación"] = {
1296240,
},
["Energía y enfoque"] = {
1296241,
},
["Refuerzos enemigos"] = {
1296242,
},
["Defensas y evitar daño"] = {
1296246,
},
["Pala machacadora"] = {
1296251,
1296252,
},
["Invocar huevos"] = {
1296281,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["Teletransporte a los Reinos del Este"] = {
1296288,
1297353,
},
["(DNT) Showdowns"] = {
1296293,
},
["Protocolo de cortafuegos Hal'hadar"] = {
1296294,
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
["Hoja guadaña"] = {
1296318,
1296366,
1296388,
},
["Veneno descamativo"] = {
1296335,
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
["Preparación para evacuar"] = {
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
["Cascarón emergente"] = {
1296391,
},
["Lanza punzante"] = {
1296395,
1296411,
1296414,
1296417,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - level 1"] = {
1296399,
},
["[DNT]Cancel Cast Down Targeting Aura"] = {
1296406,
},
["Protección del Vacío"] = {
1296408,
},
["Babosa descamativa"] = {
1296415,
1299149,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["Destrucción de Kith'ix"] = {
1296435,
1296437,
},
["[DNT] Observation"] = {
1296442,
},
["Casi cerdo"] = {
1296449,
},
["Proteína vegetal"] = {
1296450,
},
["Champiñón misterioso"] = {
1296454,
1296457,
1296517,
},
["Fijación inquieta"] = {
1296458,
1296459,
},
["Angustia de Astalor"] = {
1296460,
1296463,
1308082,
},
["[DNT] Kill Credit: Hatch Single Egg"] = {
1296464,
},
["[DNT] Ritual Pole Destroyed"] = {
1296465,
},
["Pegote de veneno neutralizado"] = {
1296472,
},
["Marca de Astalor"] = {
1296474,
},
["Presteza misteriosa"] = {
1296480,
},
["Precisión misteriosa"] = {
1296485,
},
["Letargo misterioso"] = {
1296487,
},
["Cascarón resucitado"] = {
1296490,
},
["Potenciación robaalmas"] = {
1296492,
1296552,
1296587,
},
["Embozo velado por la Luz"] = {
1296516,
},
["Distrito residencial"] = {
1296528,
1319119,
1319120,
},
["Portal del Nexo"] = {
1296530,
},
["Aguas tormentosas"] = {
1296538,
},
["Desaparición de clones de huevos"] = {
1296547,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Random Missile"] = {
1296595,
},
["[DNT] Scenario Setup"] = {
1296600,
1297089,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile, Random"] = {
1296623,
},
["Ritmo sostenido"] = {
1297033,
},
["Hunter Survival 12.1 Class Set 4pc"] = {
1296636,
},
["Death Knight Unholy 12.1 Class Set 2pc"] = {
1297063,
1297087,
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
["[DNT] Stage 01 Summoner"] = {
1296678,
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
["Fe en Ula'tek"] = {
1296714,
},
["Trampas sangrientas"] = {
1296727,
},
["¡Cuenta atrás!"] = {
1296744,
},
["[DNT] Stage 01 Summoner - 3. Override Name & Item Drop"] = {
1296746,
},
["[DNT] Max Player Level"] = {
1296757,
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
["Protoveneno cambiante"] = {
1297011,
},
["Avalancha de colmillos"] = {
1296884,
},
["Sombras etéreas"] = {
1296891,
},
["[DNT] Tortollan Trinket Found Text"] = {
1296894,
},
["Ferocidad desmedida"] = {
1296898,
},
["[DNT] Cosmetic Gear"] = {
1296904,
1296907,
},
["[DNT] Collectible Get FP 008"] = {
1297237,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Enters Trigger"] = {
1296922,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Leaves Trigger"] = {
1296923,
},
["Poder acumulativo"] = {
1296930,
},
["Controlador climático de los Canto Tormenta"] = {
1296939,
},
["Nublado"] = {
1296941,
},
["Orden de Mor'zahi"] = {
1296975,
1297022,
1297024,
},
["Dilatación"] = {
1296976,
},
["Protoveneno"] = {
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
["[DNT] In-Phase Ch1 Q03"] = {
1296999,
},
["¡Mal equipado!"] = {
1297020,
},
["Erupción venenosa purgada"] = {
1297021,
1297215,
},
["Aplicando trasladador"] = {
1297023,
},
["¡Heridos!"] = {
1297031,
},
["¡Hambrientos!"] = {
1297032,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["Baliza de mano velada por la Luz"] = {
1297041,
},
["Antorcha de las Sombras encendida"] = {
1297043,
},
["Encender antorcha de las Sombras"] = {
1297044,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["Disipar Nova de traslación"] = {
1297059,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["Resguardo mejorado"] = {
1297073,
},
["Embate de gravedad"] = {
1297116,
1297117,
},
["Almas Amani"] = {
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
["Tambor de guerra"] = {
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
["Presa: tormentos"] = {
1297318,
1311952,
},
["Ráfaga mística"] = {
1297344,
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
["Grilletes de alma"] = {
1307800,
1307803,
},
["[DNT] 12.0.7 Showdowns - Ch1 Q03 - Final - Kill Credit"] = {
1297383,
},
["Ojo versátil"] = {
1297386,
},
["Ojo crítico"] = {
1297387,
},
["Ojo raudo"] = {
1297388,
},
["Ojo magistral"] = {
1297389,
},
["Redirigiendo lo Arcano"] = {
1297390,
},
["Provocar esqueletos"] = {
1297413,
},
["A la matanza"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["Seguir ruta de vuelo - Punto de la Fundadora"] = {
1297419,
},
["Seguir ruta de vuelo - Costas del Ventajo"] = {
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
["Sleepy Time (DNT)"] = {
1297438,
},
["In Founders Point (DNT)"] = {
1297444,
1297452,
},
["Volver al descanso"] = {
1297446,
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
["Imbuir de Vacío"] = {
1297591,
},
["[DNT] Spell Override - Infuse with Void"] = {
1297592,
},
["[DNT] Dummy Cast"] = {
1297595,
},
["Santuario de abundancia"] = {
1297609,
1297610,
},
["Fallecimiento retrasado"] = {
1297618,
},
["De un disparo"] = {
1297621,
},
["Entretejer alma"] = {
1297633,
1303916,
1309624,
},
["Gema de alma ennegrecida"] = {
1297635,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["Entendido en escaleras"] = {
1297643,
},
["Propagando llamas"] = {
1314061,
},
["Ritual del hash'ey"] = {
1297651,
1297652,
1297654,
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
["[DNT]Mirror Image Despawn Visual - ML"] = {
1297668,
},
["Poder castigador"] = {
1297676,
},
["[DNT]Cosmetic Fel Explosion"] = {
1297687,
1297688,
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
["[DNT] Vibes Control"] = {
1297736,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Surface Aura"] = {
1297747,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, D"] = {
1297750,
},
["Tótem de Ola de sanación"] = {
1297764,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["Abundancia: misil"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["Despertar guardián de almas"] = {
1297772,
},
["Ruptura súbita"] = {
1297779,
1297780,
1297781,
},
["¡ABUNDANCIA GLORIOSA!"] = {
1297788,
1299207,
},
["Resonancia de los Volutadores de Almas"] = {
1297789,
1297949,
1297950,
1298033,
1298061,
1298062,
1298063,
},
["Embate enérgico"] = {
1297797,
1297861,
1310033,
1318176,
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
["Conocimiento de puntos de agarre"] = {
1297804,
},
["[DNT]Shield Visual"] = {
1297805,
},
["Forma extraña de Dundun"] = {
1297815,
},
["Inmunidad de protector de mascotas"] = {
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
["Destrucción de huevo"] = {
1297850,
},
["Disparo de gancho velado por la Luz"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["Reventar boya de esporas"] = {
1297857,
},
["Se puede reventar la boya de esporas"] = {
1297858,
},
["Confundido por el Vacío"] = {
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
["Abundantemente pródigo"] = {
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
["Hemorragia mortal"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["Atiborrada"] = {
1297945,
},
["Aterrizaje ligero"] = {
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
["Toxina de sapo detonante"] = {
1298001,
1305904,
1305906,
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
["Veneno corazón de escarcha"] = {
1298011,
1298137,
1305912,
1305914,
},
["Toxina de esporas fantasmal"] = {
1298052,
1298149,
1305920,
1305924,
},
["Invocar Profundibot 8002"] = {
1298053,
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
["Jan'thrazet, el Colmillo del Alma"] = {
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["Llevar madera de barricada Amani"] = {
1298088,
},
["Probar destrucción de plataforma principal"] = {
1298096,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["Reclutado por la tripulación del contramaestre Nema"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["Kill Credit x1 (DNT)"] = {
1298129,
},
["[DNT] Generic Timer (3 mins)"] = {
1298136,
},
["Sobrestantes de élite"] = {
1298148,
},
["Presencia de élite: Legión Estrellanegra"] = {
1298150,
},
["Presencia de élite: jinetes de distorsión"] = {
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
["Flauta de heraldo de las escamas"] = {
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
["Succionando energía"] = {
1298227,
1303899,
},
["Reacción pescadosa"] = {
1298228,
},
["Misiones del mundo de Val"] = {
1298232,
},
["Misiones del mundo de Naigtal"] = {
1298233,
},
["[DNT] Quest Complete: World Boss Heroic - Val"] = {
1298234,
},
["[DNT] Quest Complete: World Boss Heroic - Naigtal"] = {
1298235,
},
["Presencia"] = {
1298244,
},
["Orden glacial"] = {
1298248,
},
["Orden penetrante"] = {
1298249,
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
["Corte contagiado"] = {
1298293,
1307279,
1307285,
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
["Mordedura dual"] = {
1298361,
1301065,
},
["Barrera de veneno"] = {
1298372,
},
["Profanación del Altar en Espiral"] = {
1298381,
1298391,
1298397,
1298399,
1298449,
1298452,
1298686,
1298690,
1298701,
1298767,
1300893,
},
["Leer tablilla Amani"] = {
1298382,
1303897,
},
["Toxina corrupta"] = {
1298395,
},
["Baluarte del protector"] = {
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
["Victoria corrosiva"] = {
1298432,
},
["Erupción de mojo"] = {
1298444,
1298577,
1298635,
1300479,
1300491,
1301288,
1301294,
1301303,
1301554,
},
["[DNT] Reset Appetizing Stacks"] = {
1298447,
},
["Terreno mancillado"] = {
1298457,
1298460,
1298462,
1298466,
1298684,
1307210,
1307211,
1307212,
1307213,
1314196,
},
["Rebote 2"] = {
1298524,
},
["[DNT] Beach ball charge 2"] = {
1298525,
},
["Barca de choque"] = {
1298526,
},
["[DNT] Beach Bird Spin"] = {
1298530,
},
["[DNT] Generic Timer (10 sec)"] = {
1298532,
},
["[DNT] Quest Complete: Treasure"] = {
1298545,
},
["Cólera de Nalorakk"] = {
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
["[DNT] Test Aura"] = {
1298580,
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
["Destroy Shaja's Vial [DNT]"] = {
1298596,
},
["Aliento bifurcado"] = {
1298603,
},
["Loh y con calma"] = {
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
["Mandato de hash'ey"] = {
1298647,
1298656,
},
["Dezi's Emetic Created - Push Loot [DNT]"] = {
1298652,
},
["Teletransporte a Naigtal"] = {
1298653,
1298655,
},
["Teletransporte a Val"] = {
1298657,
1298658,
},
["Tromba de hachas"] = {
1298668,
1298669,
1298670,
1298762,
1298765,
},
["Embate de hidra"] = {
1298675,
1298677,
1298683,
},
["Estrago residual"] = {
1298697,
1298698,
1305993,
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
["[DNT] Dive splash"] = {
1298787,
},
["Barrido fulminante"] = {
1298789,
},
["Pergamino de teletransporte de Ruma"] = {
1298793,
1299297,
},
["Toxina inestable"] = {
1298812,
},
["Carga de falange"] = {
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
["Erupción corrupta"] = {
1298859,
},
["Bendición de Tok'jara"] = {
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
["Embates brutales"] = {
1298900,
1298901,
},
["Cañón de mano giratorio"] = {
1298926,
},
["Sacudida sincronizada"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["Dunduneado"] = {
1298943,
1299019,
},
["Colérico"] = {
1298948,
},
["Cola lacerante"] = {
1298949,
},
["Dunduneando"] = {
1298950,
},
["Shellman 195"] = {
1298954,
},
["Convenciendo a Rommath"] = {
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
["Runa de paso vivo"] = {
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
["Endurecer protocolos"] = {
1298989,
},
["Collar de injerto de sombra reutilizado"] = {
1298992,
1298993,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Interact [event]"] = {
1299006,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Spell Visual"] = {
1299007,
},
["No NPC Damage Below 25%"] = {
1299008,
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
["\"Déjamelo a mí\" de leyenda: Azta'rec"] = {
1299041,
1299681,
},
["Baluarte de Ula'tek"] = {
1299043,
},
["Sacudida mortal"] = {
1299053,
1299080,
},
["Impacto caótico"] = {
1299077,
1299078,
},
["Cosmético - MountSpecial (con objetivo)"] = {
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
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["Objetivo de llama purificadora"] = {
1299183,
1299198,
1299229,
1299231,
},
["¡Mata por mí!"] = {
1299217,
},
["Adorno Pepe"] = {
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
["[DNT] Abundance - Impact Only"] = {
1299253,
},
["Abundancia: misil de retorno"] = {
1299254,
},
["Guillotina funesta"] = {
1299266,
1299267,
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
["Visual de Q2"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["Visualización de Solsticio de Verano"] = {
1299311,
1299912,
1299928,
},
["[DNT] Cleansing Progress in Scenario"] = {
1299312,
},
["Ver puertas de lanzas"] = {
1299319,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: End Second Taxi"] = {
1299320,
},
["Patear pelota"] = {
1299338,
},
["Invocar tesoro en abundancia"] = {
1299386,
1299387,
1299388,
},
["Colmillo de la cobra"] = {
1299389,
},
["Llevar báculo"] = {
1299394,
},
["Tajo de la cobra"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["Resguardo reparador"] = {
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
["Vínculo de celosía"] = {
1299457,
1299458,
1299543,
},
["Mostrador de sombrillas"] = {
1299459,
},
["Controlador de fases"] = {
1299471,
},
["Restauración de salud del jefe entre fases"] = {
1299472,
},
["Fase del jefe con salud a cero"] = {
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
["Afijos de criaturas"] = {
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
["Dominación de materia oscura"] = {
1299496,
1299497,
},
["Simulacro del Omnium del Caminante del Sol"] = {
1299503,
1300727,
},
["Sentencia antigua"] = {
1299506,
},
["Bejín"] = {
1299508,
},
["Triunfando"] = {
1299509,
},
["Baliza de hogar velada por la Luz"] = {
1299514,
},
["Baliza de regreso velada por la Luz"] = {
1300188,
1300189,
},
["Corazón venenoso"] = {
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
["Inframoneda abundante"] = {
1299537,
},
["EXP de compañero abundante"] = {
1299553,
},
["Adorno abundante"] = {
1299554,
},
["Suministros abundantes"] = {
1299555,
},
["Derroche vital"] = {
1299572,
},
["Tierra y aguas malditas"] = {
1299580,
},
["[DNT] Kite Ping"] = {
1299599,
},
["Mensaje"] = {
1299603,
1299649,
1299652,
1299653,
1299654,
1299655,
},
["Venenos acumulados"] = {
1299619,
},
["Bebercio"] = {
1299690,
},
["Liberar espíritu Amani"] = {
1299704,
1299706,
1299708,
1299709,
1299712,
1299747,
1299748,
},
["Simulador de descifrado de datos"] = {
1299723,
},
["Aullido de guerra"] = {
1299744,
},
["Maldición de los Volutadores de Almas"] = {
1303159,
},
["¡Empuja!"] = {
1299751,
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
["Incubación tóxica"] = {
1299759,
1299760,
1299761,
1299762,
1299763,
1300011,
},
["Bendición de la madre"] = {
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
["Teletransportarse de vuelta con recuerdo maldito"] = {
1299774,
},
["Nubes tóxicas"] = {
1299777,
},
["Vórtice de chispas"] = {
1299860,
},
["[DNT] Water Splash"] = {
1299864,
},
["[DNT] Player Wave Tracker Hack"] = {
1299868,
},
["Quest Accept - Update Phase Shift if NOT in Tokka's Landing [DNT]"] = {
1299889,
},
["Quest Accept - Update Phase Shift if NOT in The Forum [DNT]"] = {
1299894,
},
["Secretos viles: Especialización Devorador elegida"] = {
1299931,
},
["Acometida de castigo"] = {
1299940,
},
["Diluvio tóxico"] = {
1299960,
1299967,
1300126,
1300131,
1300142,
1309275,
1309277,
},
["Núcleo ardiente"] = {
1299975,
},
["Sumersión de cabeza de Ula'tek"] = {
1299977,
},
["Espiral inmortal"] = {
1299988,
1300514,
1300521,
1300524,
1300976,
1301030,
1303157,
},
["Cosmetic - UseStanding Breakable (Holy)"] = {
1300007,
},
["Invocar a Gal'fon"] = {
1300041,
},
["Bajo la protección de Gal'fon"] = {
1300042,
1300159,
},
["Invocar a Let'aka"] = {
1300056,
},
["Reconfortado por la presencia de Let'aka"] = {
1300057,
1300160,
},
["Basiliscos de Ula'tek"] = {
1300061,
},
["Gambito en lah sombrah"] = {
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
["[DNT] Pathway Tile - Area Trigger"] = {
1300072,
},
["[DNT] Tile Activate"] = {
1300074,
},
["[DNT] Create Area Trigger - Cancel Nearby Player Baraat Guardian"] = {
1300077,
},
["Argucia de depredador"] = {
1300088,
1300101,
1300105,
1300120,
1300122,
1300198,
1300218,
1300687,
1300765,
1301753,
1301761,
1301811,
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
["Prueba de mantener invocación"] = {
1300113,
},
["Maintain Summon Test 2. Summoning"] = {
1300115,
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
["12.1 Curse Surge - Hidden Aura - Gal'fon"] = {
1300134,
},
["12.1 Curse Surge - Hidden Aura - Let'aka"] = {
1300135,
},
["[DNT] Ping Minchi - Heart"] = {
1300144,
},
["Pisotón rezumante"] = {
1300166,
1304839,
},
["Runa vantus: Pudrelodo"] = {
1300173,
1300174,
},
["Bocadillo de chat de JR"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["Elementos fluyentes"] = {
1300219,
},
["Seísmo subterráneo"] = {
1300227,
1300228,
},
["Floración oscura"] = {
1300260,
1300261,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["Soltar huevo grande"] = {
1300324,
},
["Escalamidad voraz"] = {
1300325,
1303405,
},
["Sello de Akil'zon"] = {
1300348,
1313723,
1313740,
},
["[DNT] Send Soul"] = {
1300363,
},
["Fuerza de jinete incansable"] = {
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
["Tormenta creciente"] = {
1300374,
1300376,
1301993,
1304644,
},
["Vigilante vacío"] = {
1300386,
},
["Babas energizadas"] = {
1301229,
1301552,
},
["[DNT] Vine Grip Movement Force"] = {
1300421,
},
["Filos trinchadores"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["Zambullida de esporas"] = {
1300482,
},
["Fango rezumante"] = {
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["Caza rencorosa"] = {
1300503,
1308781,
},
["Teletransporte al punto inicial de la fase 3"] = {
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
["[SNT] Recuerdo salado"] = {
1300542,
},
["Aferrarse"] = {
1300547,
1300555,
1300558,
1300574,
1300577,
1300651,
},
["Bendición ofrecida"] = {
1300559,
},
["Proyectil de bendición"] = {
1300572,
},
["[DNT] Grant Feather"] = {
1300600,
},
["[DNT] Q01 Ch03 - Step 01 Credit"] = {
1300607,
},
["[DNT] Despawn Split Snakes"] = {
1300619,
},
["Cancelar misión asociada"] = {
1300645,
},
["Confirmar"] = {
1300654,
1300657,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["Escudo vengativo"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["Reprimenda sangrienta"] = {
1300690,
},
["Bloquear y cargar: Disparo explosivo"] = {
1300701,
},
["Azotasombras"] = {
1300702,
},
["Azotesombras"] = {
1300708,
},
["Pozo de Volutas de Almas"] = {
1300735,
},
["Probar eliminación de huevos"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["Invocar bendición amenazante"] = {
1300756,
},
["Marcar bendición amenazante"] = {
1300757,
},
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
},
["Pasando por el aro"] = {
1300796,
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
["[DNT] Open Player Choice"] = {
1300826,
},
["Apagando incienso"] = {
1300836,
},
["Probar posiciones de Espirales espectrales"] = {
1300845,
},
["[DNT] Scenario Paused"] = {
1300852,
},
["[DNT] Offered Escape"] = {
1300854,
},
["Fuerza vital corrupta"] = {
1300869,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["Ritual del colmillo"] = {
1300872,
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
["Reconfigurando..."] = {
1300889,
},
["Fuerza vital purificada"] = {
1300906,
1302857,
1302859,
1303134,
1303138,
1303148,
1314094,
1314095,
},
["Consumir fuerza vital"] = {
1300908,
1300944,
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
["Torrente sanguino"] = {
1300980,
1300982,
1300997,
1308540,
},
["Máscara de la arena"] = {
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
["[DNT] Reapply Splash!"] = {
1301055,
},
["Logro: Toque de la muerte"] = {
1301056,
},
["Invocar veneno de serpiente sólido"] = {
1301072,
},
["[DNT]Death Tracking Aura"] = {
1301082,
},
["[DNT]Visual Periodic"] = {
1301103,
},
["[DNT]Missiles"] = {
1301105,
},
["Eclipse óctuple"] = {
1301108,
1305870,
1305873,
1310731,
},
["[DNT]Impact Check"] = {
1301109,
},
["Aullido estigio"] = {
1301110,
},
["Destruyendo..."] = {
1301132,
},
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["Simulacro"] = {
1301143,
1301152,
},
["Apoteosis profana"] = {
1301295,
1329236,
},
["Congregación sedienta de sangre"] = {
1301149,
1301151,
1308478,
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
["[DNT] Capture Point Summon Stacks"] = {
1301173,
},
["[DNT] Summon Spirit"] = {
1301186,
1301239,
},
["Muda de las Sombras"] = {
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
["Emisiones tóxicas"] = {
1301191,
},
["Sacrificio venenoso"] = {
1301192,
1301631,
1301646,
1301652,
},
["¡Escúchame!"] = {
1301228,
1302370,
},
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["Agonía de Sethraliss"] = {
1301245,
1301254,
1301256,
},
["Elegida de la Luz"] = {
1301244,
1313959,
1313960,
1313961,
1313962,
},
["[DNT] Miniboss Totem Interact"] = {
1301246,
},
["Dones corrosivos"] = {
1301266,
1304849,
1306440,
1310675,
1311162,
1311607,
},
["Códice corrosivo"] = {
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
["Garras manchadas de sangre"] = {
1301286,
},
["Espíritu de Jan'alai"] = {
1301289,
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
["Hachazo limpio"] = {
1301350,
1301353,
},
["Invocaciones monstruosas"] = {
1301360,
1301363,
1301364,
1301365,
1322493,
},
["Égida Amani"] = {
1301376,
1301380,
1301394,
},
["[DNT] Free Miniboss"] = {
1301377,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["Cercenahuesos"] = {
1301413,
1301416,
1301507,
1301508,
1301509,
},
["[DNT] Large Rock Interact [3]"] = {
1301473,
},
["Patata caliente"] = {
1301477,
},
["Depósitos malditos"] = {
1301480,
},
["Espíritus arremolinados"] = {
1301487,
},
["Plata brillante maldita"] = {
1301486,
},
["Cobre refulgente maldito"] = {
1301492,
},
["Estaño umbrío maldito"] = {
1301494,
},
["Sobrecargar depósitos malditos"] = {
1301495,
},
["Toxigénesis"] = {
1301498,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["Metamorfosis oscura"] = {
1301520,
1301521,
1301522,
1301523,
1301568,
1301570,
1301589,
1301602,
1301605,
1329562,
1329570,
},
["12.1 Delves - Ethereals02 - V04 - Waygate: Spawn [FX]"] = {
1301543,
},
["Descarga de veneno acumulado"] = {
1301595,
},
["Dientes sueltos"] = {
1301586,
},
["Comenzar ritual espectral"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
},
["Metralla ígnea"] = {
1301619,
},
["Hierbas malditas"] = {
1301643,
},
["Hojargenta maldita"] = {
1301647,
},
["Azerraíz maldita"] = {
1301649,
},
["Lirio de maná maldito"] = {
1301651,
},
["Sanguispino maldito"] = {
1301654,
},
["Flor de tranquilidad maldita"] = {
1301655,
},
["Sobrecargar hierba maldita"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["Cosechar sangre"] = {
1301686,
1301689,
},
["Palabra bendita"] = {
1301732,
1301739,
},
["Aeroojos"] = {
1301740,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["Somnoliento"] = {
1301803,
},
["Defensa cardíaca"] = {
1301816,
1301820,
1317688,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 2. Aura"] = {
1301825,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 2. Aura"] = {
1301827,
},
["Rugido del campeón"] = {
1301848,
},
["Hacha sedienta de sangre"] = {
1301851,
1301964,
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
["Rescatar mascota"] = {
1301889,
1323513,
},
["[DNT] Recently Dreadmarched Aura"] = {
1301895,
},
["Recuperar corrupción"] = {
1301908,
},
["[DNT] Spawn Uncontained Corruption"] = {
1301924,
},
["[DNT] Grant Corruption Reward - Hack"] = {
1301936,
},
["Exit Object - Return to Ghost Vehicle [DNT]"] = {
1301960,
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
["[DND] Pet Mount"] = {
1301992,
1302002,
},
["¡Venid, Amani!"] = {
1302036,
},
["Nodos de reaparición"] = {
1302041,
},
["Test Thisalee And Zen'Tabra Scene (DNT)"] = {
1302044,
},
["Regurgitación sangrienta"] = {
1302047,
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
["Pateando..."] = {
1302080,
},
["Espíritu errabundo"] = {
1302081,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["¡Croac!"] = {
1302099,
},
["|cnIQ4:Núcleo de Vacío nebuloso|h|R"] = {
1302116,
},
["[DNT] Check Totals"] = {
1302125,
},
["[DNT] Cleanse Corruption"] = {
1302126,
},
["¡Es tímido!"] = {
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
["¡Chuches!"] = {
1302149,
1302150,
1302159,
1302163,
},
["Se hash'ey camino al andar"] = {
1302155,
1302156,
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
["Agarrando..."] = {
1302187,
},
["12.1 Delves - Ethereals02 - V04 - Ula'tek Poison Pool, Summoned, Electrified: Spawn [FX]"] = {
1302188,
},
["Colocando un cebo de hidra"] = {
1302234,
},
["Key to the Arcantina - KM Test [DNT]"] = {
1302235,
},
["Rezando"] = {
1302243,
},
["Folio del Omnium"] = {
1302265,
},
["Portador de la muerte"] = {
1302277,
},
["Oleada de tormento"] = {
1302287,
1302289,
},
["Succionar a los débiles"] = {
1302291,
1302292,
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
["Tejer el Vacío"] = {
1302335,
},
["[DNT] Club Promoted"] = {
1302373,
},
["[DNT] Remove Auras from Vehicle"] = {
1302377,
},
["¡Visita la taberna bajo el mar!"] = {
1302395,
1302396,
},
["Generic - Kneel (Dismount, breaks on movement/combat/damage, Channeled) [DNT]"] = {
1302483,
},
["Todos flotamos"] = {
1302494,
},
["Vínculo de Ula'tek"] = {
1302504,
1302505,
1303189,
1303347,
},
["Relato de Valeera"] = {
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
["Protección de oleada de Espuma pestilente"] = {
1302520,
},
["[DNT] Corruption Stacks Hack Aura"] = {
1302523,
},
["12.1 Delves - HexTrolls01 - V04 - Rune, Intro: Interact [no cast]"] = {
1302531,
},
["Obtener corrupción"] = {
1302546,
},
["<DNT> 100"] = {
1302575,
},
["Mucosidad virulenta"] = {
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["Veneno maldito"] = {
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
["Sudario crepuscular"] = {
1302590,
1302592,
},
["Géiser de miasma"] = {
1302831,
1302840,
1303476,
},
["Plaga de corrosión"] = {
1303475,
},
["Carga abyecta"] = {
1302619,
},
["Bendición de Ula'tek"] = {
1302646,
},
["Salir de la historia"] = {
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
["Fuego rábido"] = {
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
["Trampas pútridas"] = {
1302794,
1302795,
1302796,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["Fijación de loa"] = {
1302823,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["Quemadura tóxica"] = {
1302842,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["Fijación de loa: Halazzi"] = {
1302860,
},
["Fijación de loa: Akil'zon"] = {
1302861,
},
["Fijación de loa: Jan'alai"] = {
1302862,
},
["Fijación de loa: Nalorakk"] = {
1302863,
},
["Brecha empaladora"] = {
1302872,
},
["¡Toma mula!"] = {
1302879,
},
["Rugido venenoso"] = {
1302884,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["Encendiendo el blandón de Jan'alai"] = {
1302928,
1308381,
},
["Baluarte refulgente"] = {
1302952,
},
["Vigilarretuertos"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["Exprimir veneno"] = {
1302969,
1302981,
1302984,
},
["josh test"] = {
1302975,
},
["[DNT] Curse of the Isle - Cancel"] = {
1302977,
},
["Presa: Maldición de la Isla"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
},
["Participando"] = {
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
["Llueveneno"] = {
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
["Maldición de Jaktu"] = {
1303058,
},
["[DNT]Emerge"] = {
1303064,
},
["[DNT]Writhe Ready"] = {
1303068,
},
["The Imposter: Skip Stealth Gauntlet 02 [DNT]"] = {
1303076,
},
["Regeneración fantasmal"] = {
1304498,
1311082,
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
["La bendición de la isla"] = {
1303107,
},
["[DNT]Pedestal Stalker Highlight Left"] = {
1303127,
},
["Activando clase"] = {
1303137,
},
["[DNT]Pedestal Stalker Highlight Right"] = {
1303139,
},
["Stage 02 Ula'tek Rises"] = {
1303143,
},
["[DNT]Sarcophagus Checker"] = {
1303147,
},
["¡Esfumarse!"] = {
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
["Radiancia divina"] = {
1303168,
1303169,
1313963,
1314098,
1314099,
},
["Runa vantus: Nek'zali la Volutadora de Almas"] = {
1303172,
1303180,
},
["Runa vantus: Centinelas Sepultados"] = {
1303173,
1303181,
},
["Runa vantus: Exploradores tortolianos"] = {
1303174,
1303182,
},
["Runa vantus: Vashnik"] = {
1303175,
1303183,
},
["Runa vantus: Sszorak"] = {
1303176,
1303184,
},
["Runa vantus: Vexhul e Ithraz"] = {
1303177,
1303185,
},
["Runa vantus: Zul'jan"] = {
1303178,
1303186,
},
["Runa vantus: Ula'tek"] = {
1303179,
1303187,
},
["¡Busca al buscador en la costa!"] = {
1303203,
1303206,
},
["Ofrenda ardiente"] = {
1303221,
1303225,
},
["Ofrenda misteriosa"] = {
1303259,
},
["Destrucción dorada"] = {
1303268,
1303283,
1303288,
},
["[DNT] Time Remaining"] = {
1303277,
},
["Senda de la sierpe"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["Flujo de aceleración"] = {
1303284,
},
["Nieblas de ocultamiento"] = {
1303285,
},
["Crédito de muerte: botín"] = {
1303287,
},
["Serpentogénesis"] = {
1303330,
1311499,
1311500,
},
["Venomborne Boss Despawn [DNT]"] = {
1303341,
},
["[DNT] Cosmetic - Fishing"] = {
1303343,
},
["Cosmético de prisión de alma"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["Oro abrasador"] = {
1303372,
},
["Baluarte dentado"] = {
1307346,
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
["Récord personal"] = {
1303395,
},
["Agenda de construcción: Festines"] = {
1303404,
},
["Defecto: debilitada"] = {
1303410,
},
["Picadura petrificante"] = {
1305163,
},
["De vuelta al inicio"] = {
1303438,
},
["Tajo venenoso"] = {
1303443,
},
["[DNT] Invisible Corruption Source - Spawn"] = {
1303462,
},
["[DNT] Test Transfer 01"] = {
1303463,
},
["[DNT] Invisible Corruption Source - Spread"] = {
1303466,
},
["Rencor sanguino"] = {
1303479,
},
["Espectáculo vergonzoso"] = {
1303494,
},
["Puñalada brutal"] = {
1303496,
},
["Crear paneles"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["Inmune a la repulsión"] = {
1303536,
},
["Champiñones saltarines"] = {
1303546,
},
["Portal de veneno"] = {
1303547,
},
["Hojas cambiantes"] = {
1303548,
},
["Aeroesporas"] = {
1303550,
},
["Mudar piel"] = {
1303601,
1303611,
1306480,
},
["Ganchomóvil forjado por la Luz"] = {
1303597,
},
["Red de trasladadores de la Forja de Maná"] = {
1303600,
},
["Puentes de portal"] = {
1303602,
},
["Deslizadores de falla"] = {
1303604,
},
["Mercancías de tecnomántico"] = {
1303605,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["Los más salobres y sabrosos"] = {
1303630,
},
["Crecimiento y resplandor de huevo"] = {
1303668,
},
["Venomous Birthling Cosmetic"] = {
1303675,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Boss, Double Beam"] = {
1303718,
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
["Llevar lanzas"] = {
1303818,
},
["[DNT] Fire Beam Channel"] = {
1303825,
},
["Sostener trinchante"] = {
1303828,
},
["Fregar suelo (con cepillo y burbujas) (elfo)"] = {
1303850,
},
["[DNT] Frozen Anim Book Read, top only"] = {
1303855,
},
["[DNT] Lamenting Spirit Phasing"] = {
1303919,
},
["[DNT] Ghostly Shader"] = {
1303949,
},
["Vinculación perturbada"] = {
1303955,
},
["[DNT] Green Shader"] = {
1303970,
},
["Flag Fishing Daily Blocker [DNT"] = {
1303993,
},
["Tornado de veneno"] = {
1303995,
},
["Flag Fishing Daily Blocker + Clear All Quests [DNT]"] = {
1304011,
},
["Aguijón mental"] = {
1304035,
},
["Horrores inefables"] = {
1304044,
1304045,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Energized FX"] = {
1304074,
},
["Pool Visual Aura"] = {
1304115,
},
["[DNT] Sit + Eat Fish"] = {
1304128,
},
["Canalización de luz"] = {
1304211,
},
["[DNT] Keep Players In Combat"] = {
1304214,
},
["[dnt] gardener loop - spade dig"] = {
1304218,
},
["[DNT] Grid Test Spell"] = {
1304283,
},
["Aura visual de tumor maligno"] = {
1304329,
},
["Chillido nocivo"] = {
1304373,
1304374,
},
["Repudia desangrada"] = {
1304378,
},
["Prueba de intermisión de transición de fase 01 -> fase 02"] = {
1304385,
},
["[DNT] Reset Totem Interacts Worldstate"] = {
1304476,
},
["[DNT]Serpent Ward Aura"] = {
1304486,
},
["[DNT]Blood Beam"] = {
1304501,
},
["Crear bloques"] = {
1304621,
1306001,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
},
["[DNT] Ancient Foe Slain"] = {
1304739,
},
["Urn Vehicle Visuals [DNT"] = {
1304742,
},
["Side 01"] = {
1304825,
1317236,
},
["Side 02"] = {
1304827,
},
["Arena espectral"] = {
1304852,
1306600,
},
["AI Brains - Attack 1H Breakable (DNT)"] = {
1304855,
},
["Gladiadores espectrales"] = {
1304856,
},
["Sumersión hash'ey"] = {
1304891,
},
["Emersión hash'ey"] = {
1304896,
},
["Poseer urna"] = {
1304919,
},
["Lacravacua"] = {
1304949,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["Espíritu corroído"] = {
1305004,
1310494,
},
["Dominando la corrosión"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["Vientos espectrales"] = {
1305075,
},
["Fuego de sílfide"] = {
1329030,
},
["Maestro de linaje"] = {
1305084,
},
["Incursión en las cámaras"] = {
1305107,
},
["Atracción de babas"] = {
1305120,
},
["Radiante de orgullo"] = {
1305147,
},
["Salobre"] = {
1305160,
},
["Golpes forjados por la tierra"] = {
1305215,
},
["Inspiración Amani"] = {
1305218,
},
["Golpes tectónicos"] = {
1305223,
},
["Revuelvestómagos"] = {
1305224,
1305354,
1305378,
1305380,
},
["Golpe tectónico"] = {
1305225,
},
["Tinte de hogar negro"] = {
1306642,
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
["Don del veneno"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["Niños arathi objetivo 02"] = {
1305370,
},
["[DNT]Pedestal Stalker Highlight Intro"] = {
1305373,
},
["Devorar bocado"] = {
1305374,
},
["Fuerza devorada"] = {
1305376,
},
["Tempestad corrosiva"] = {
1305382,
1305383,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["Socavando"] = {
1313472,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["La última Luz"] = {
1308834,
},
["Gracia luminosa"] = {
1305428,
},
["Expulsar la oscuridad"] = {
1305430,
},
["Ritmo envenenado"] = {
1305440,
},
["Vuelo de alaespíritu"] = {
1305613,
},
["Activación oculta al morir"] = {
1305626,
},
["[DNT] Horizontal Jump Charge Vis"] = {
1305632,
},
["[DNT] Vertical Jump Charge Vis"] = {
1305636,
1305676,
},
["[DNT]Defeated Marker"] = {
1305652,
},
["Petición de ayuda"] = {
1305655,
1305716,
},
["Glándulas de veneno inestable"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["Destrucción cosmética"] = {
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
["Asistencia de teletransporte de rabioso V2"] = {
1305707,
},
["Plaquetas venenosas"] = {
1305741,
1305744,
},
["[DNT] Squirrel Charge"] = {
1305750,
1305751,
1305760,
},
["[DNT] Carry Squirrel Aura"] = {
1305780,
1305807,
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
["Descenso sangriento"] = {
1305821,
1305825,
},
["Descarga coagulante"] = {
1305826,
1305832,
1307614,
},
["Pisotón de serpiente"] = {
1305851,
1305852,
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
["Susurros de El Otro Lado"] = {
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
["Engendro sediento de sangre"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["Estandarte de los hijos de Ula'tek"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["Gobio rezumante"] = {
1305972,
1305984,
},
["Calavera risueña"] = {
1305973,
1305985,
},
["Esturión grotesco"] = {
1305975,
1305986,
},
["Solla de muchos ojos"] = {
1305976,
1305987,
},
["Núcleos de Vacío nebulosos"] = {
1305977,
},
["Pez trompeta bicéfalo"] = {
1305978,
1305988,
},
["Rape odioso"] = {
1305979,
1305989,
},
["Señal de los Vuelos"] = {
1305981,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["prueba de proc de hechizo"] = {
1306018,
},
["[DNT] Pathway Visual"] = {
1306066,
},
["Soltar peñasco"] = {
1306071,
1311720,
1311721,
},
["Ráfaga alada salvaje"] = {
1306074,
},
["Implosión aislada"] = {
1309532,
},
["Restablecimiento de especialización de alquimia de Midnight"] = {
1306100,
},
["Restablecimiento de especialización de herrería de Midnight"] = {
1306101,
},
["Restablecimiento de especialización de encantamiento de Midnight"] = {
1306102,
},
["Restablecimiento de especialización de ingeniería de Midnight"] = {
1306103,
},
["Restablecimiento de especialización de herboristería de Midnight"] = {
1306104,
},
["Restablecimiento de especialización de inscripción de Midnight"] = {
1306105,
},
["Restablecimiento de especialización de joyería de Midnight"] = {
1306106,
},
["Restablecimiento de especialización de peletería de Midnight"] = {
1306107,
},
["Restablecimiento de especialización de minería de Midnight"] = {
1306108,
},
["Restablecimiento de especialización de desuello de Midnight"] = {
1306109,
},
["Restablecimiento de especialización de sastrería de Midnight"] = {
1306110,
},
["Título: Fiel a la Luz"] = {
1306123,
1307647,
},
["Marca de eliminación de Agitación"] = {
1306130,
},
["Oprimido"] = {
1306132,
1306134,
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
["[DNT] Trigger Orweyna VO Player Killed"] = {
1306198,
},
["[DNT] Sounding"] = {
1306215,
1306238,
},
["Glotona"] = {
1306226,
1306227,
1306307,
1306330,
},
["Descomposición eyectante"] = {
1306233,
1306244,
1306254,
},
["Not USED"] = {
1306236,
},
["[DNT] Find Walkable Pup - Perm"] = {
1306255,
},
["Invocar eco de Azta'rec"] = {
1306256,
},
["Gracia de Kulzi"] = {
1306259,
1306260,
},
["Pasos pesados"] = {
1306278,
},
["Nuevos venenos"] = {
1306290,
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
["Destruir huevos de la plataforma central"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["No de pie"] = {
1306348,
},
["Contemplando"] = {
1306360,
},
["Poseer cuenco"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["Verter"] = {
1306372,
},
["Spill [UNUSED]"] = {
1306377,
},
["Hambre naciente"] = {
1306382,
1306383,
},
["Evolucionar"] = {
1311508,
},
["Misión \"Potencial prismático\" completada"] = {
1306427,
},
["[DNT] Ghostly Visage"] = {
1306435,
},
["Poseer antorcha"] = {
1306436,
},
["Torch Vehicle Visuals [DNT"] = {
1306439,
},
["[DNT] Talking - Stage 03"] = {
1306479,
},
["[DNT] Talking - Stage 04"] = {
1306481,
},
["Maleficio: dracohalcón"] = {
1306489,
1306491,
1307029,
},
["Añadir guja de maestro de forja Amani"] = {
1306496,
},
["Añadir expositor de maestro de forja Amani"] = {
1306497,
},
["Añadir trucha de Canción Eterna encantada"] = {
1306500,
},
["Añadir ganchomóvil Amani enrollado"] = {
1306501,
},
["Añadir botella de buen capitán"] = {
1306502,
},
["Añadir lámpara de campo de eterluminiscencia"] = {
1306503,
},
["Añadir lapislázuli Amani penetrante"] = {
1306504,
},
["Añadir expositor de piel de serpiente estirado"] = {
1306509,
},
["Añadir Moby montado"] = {
1306510,
},
["Añadir bolsa con cuerdas tortoliana"] = {
1306512,
},
["[DNT] Increase Drumming"] = {
1306548,
},
["[DNT] Er'inye Quest Complete"] = {
1306552,
1306577,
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
["Guillotina perfeccionada"] = {
1306624,
},
["Tinte de hogar morado"] = {
1306629,
},
["Fragmento maldito por el veneno"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["Sierpe derrotada"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["Amuleto de Naj'kula"] = {
1306655,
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
["Invocando ondas"] = {
1306673,
1306674,
1309613,
},
["Detector de pisotones"] = {
1306688,
1310034,
1311983,
},
["Libro de contabilidad tortoliano"] = {
1306716,
},
["[DNT]Mor'zahi Possession"] = {
1306741,
1306745,
},
["Tótem maligno"] = {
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
["Portal de la nidada"] = {
1306774,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["Tinte de hogar azul"] = {
1306796,
},
["Tinte de hogar marrón"] = {
1306797,
},
["Tinte de hogar verde"] = {
1306799,
},
["Tinte de hogar naranja"] = {
1306801,
},
["Tinte de hogar rojo"] = {
1306802,
},
["Tinte de hogar blanco"] = {
1306803,
},
["Tinte de hogar amarillo"] = {
1306804,
},
["Sello de Halazzi"] = {
1306805,
1313741,
},
["Sello de Nalorakk"] = {
1306806,
1313739,
},
["[DNT] Punch Tree"] = {
1306807,
},
["Sello de Jan'alai"] = {
1306808,
1313724,
},
["[DNT]Mummy Spawning"] = {
1306809,
},
["Vientos reponedores"] = {
1306823,
},
["Ráfaga emergente"] = {
1306830,
1306831,
},
["Energía del Vacío inestable"] = {
1306843,
},
["En una burbuja"] = {
1306837,
1307022,
},
["Alzaconchas"] = {
1306848,
1306849,
1306850,
1306851,
},
["Haz tóxico"] = {
1306854,
1306855,
},
["Poción de regreso venenoso"] = {
1306865,
},
["Infestado por el Vacío"] = {
1306868,
},
["Infestación del Vacío"] = {
1306869,
1307016,
},
["Pergamino tortoliano ajado"] = {
1306870,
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
["Villadorada"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["Fin de la fase 02"] = {
1306904,
},
["Entrañas"] = {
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
["[DNT] Earth Empower Beam to Shaman"] = {
1306986,
},
["[DNT] Summon Secret Souvenir 26"] = {
1306995,
},
["Peces pequeños"] = {
1306999,
1307046,
},
["¡ENJAMBRES!"] = {
1307010,
},
["[DNT] Masked"] = {
1307012,
},
["Aqir de élite"] = {
1307015,
},
["Tejerredes"] = {
1307017,
},
["[DNT]Orweyna Transform"] = {
1307034,
},
["Efectos de nacimiento de espíritu"] = {
1307041,
},
["Gran oleada"] = {
1307047,
1307048,
1307049,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["Saquear armas"] = {
1307085,
},
["A lo grande"] = {
1307087,
1307092,
},
["El peso de la codicia"] = {
1307091,
},
["[DNT] Stir Pot"] = {
1307094,
},
["Cielos aplastantes"] = {
1307102,
1307108,
1307142,
1307150,
},
["Lanzamiento de granada"] = {
1307121,
1307126,
1307137,
1309741,
},
["Invocar cobras"] = {
1307122,
1307147,
},
["Invocar progenie"] = {
1307133,
1307135,
},
["Prontitud de depredador"] = {
1307141,
},
["Imperturbable"] = {
1307145,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["Textos ampulosos"] = {
1307164,
},
["Abanico de colmillos"] = {
1307169,
1307280,
},
["[DNT] Candle"] = {
1307219,
1307651,
},
["Cosmetic Holy Healing Touch Effect (Self)"] = {
1307249,
},
["Golpe retributivo"] = {
1307281,
},
["Haz Ley-ser"] = {
1307422,
},
["Trigger Jeytha 02"] = {
1307355,
},
["¡QUÍTAMELA!"] = {
1307357,
},
["Gritar sin más"] = {
1307360,
},
["Instintos asesinos"] = {
1307361,
},
["Tejer red"] = {
1307368,
},
["[DNT] Ignited"] = {
1307377,
},
["Encendiendo antorcha"] = {
1307379,
},
["Hacer cola para el Corazón de Ula'tek"] = {
1307382,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["Pagado"] = {
1307424,
},
["[DNT] Fare Paid - Hub"] = {
1307429,
},
["Acometida ferviente"] = {
1307438,
1307539,
1307542,
1307550,
1312370,
1312371,
1312372,
1312374,
},
["Falange militante"] = {
1307440,
1308807,
1320422,
1320468,
1320886,
},
["Himno de los inmortales"] = {
1307522,
1307525,
1307528,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["Logro activado"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["Refinar vidrio cristalino |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307462,
},
["Refinar piedra velocrepúsculo |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307466,
},
["[DNT] Amani Windcaller Crouching"] = {
1307472,
},
["Pisoteador atronador"] = {
1307476,
},
["[DNT] Spiritwalk Cosmetic Ping"] = {
1307477,
},
["12.1.5 Labyrinth - Breakable - Ice Wall - ZGS"] = {
1307495,
},
["Extirpando"] = {
1307498,
},
["Romper muro de hielo"] = {
1307533,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Spawn [FX]"] = {
1307534,
},
["Máscara ardiente"] = {
1307545,
},
["Golpes espirituales"] = {
1307557,
1307563,
1307588,
1307595,
1307596,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["Barrera de volutas de almas"] = {
1307650,
},
["Esputo abrasador"] = {
1307603,
},
["Huevos espasmódicos"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["Inofensivo"] = {
1307636,
},
["Influencia de némesis"] = {
1307638,
},
["Influencia disruptiva"] = {
1307643,
1309811,
},
["(DNT) Vaults of Atal'Utek"] = {
1307645,
},
["Hoja de la matriarca Caballera de sangre"] = {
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
["[DNT] Play Music"] = {
1307744,
1308015,
1308016,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Poison"] = {
1307756,
},
["Arena: Campo de Entrenamiento"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["Funda para hacha afilada"] = {
1307775,
1307776,
},
["[DNT] Invisible Relocate"] = {
1307777,
1307783,
},
["Transferencia oscura"] = {
1307795,
},
["Jeytha Dummy 03 (DNT)"] = {
1307821,
},
["Caza venenosa"] = {
1307823,
},
["Volatilidad rebosante"] = {
1307833,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["Misiones del mundo de la Isla Serpenteante"] = {
1307877,
},
["Ritual accidentado"] = {
1307878,
},
["Tortollan Endeavor [DNT]"] = {
1307884,
},
["Kobold Endeavor [DNT]"] = {
1307886,
},
["[DNT] Uncoiling Energy - Rite Controller"] = {
1307898,
},
["Golpe crítico maldito por el veneno"] = {
1317036,
},
["Múrloc de peluche"] = {
1307929,
},
["Pasar el peluche"] = {
1307930,
1307932,
},
["Alegría"] = {
1307933,
},
["Alegre"] = {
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
["Mención de honor de Abdumati"] = {
1308010,
},
["Piedra de Gral resbaladiza y babosa"] = {
1308012,
},
["Salmón de medianoche de 23 kilos"] = {
1308013,
},
["Aletavacío putrefacto"] = {
1308014,
},
["Gestación masiva"] = {
1308038,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["Presión en masa"] = {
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
["Perforadores aqir"] = {
1308083,
},
["Summon Affixes (DNT)"] = {
1308086,
},
["Ira del espíritu"] = {
1308479,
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
["Decisor de afijos"] = {
1308126,
},
["Test Fire Dest Cone"] = {
1308134,
},
["Test Fire Target Cone"] = {
1308135,
},
["Engendros tejedores"] = {
1308139,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["Conducto de sueño"] = {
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
["Malicia vengativa"] = {
1308311,
1308321,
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
["Despertar de la prole"] = {
1308355,
},
["Obispo de sangre"] = {
1308368,
1322480,
1329151,
},
["Mochila cohete de Pernoóxido perdida en fase"] = {
1308395,
},
["Cancelar: mochila cohete"] = {
1308408,
},
["[DNT]Zul'jan Jump Charge"] = {
1308428,
1308431,
1308436,
},
["Misión del Campo de Entrenamiento"] = {
1308434,
1308654,
},
["Oyente"] = {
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
["Espíritu guardián salvaje"] = {
1308522,
},
["[DNT] Ral'kala Treasure Table Push"] = {
1308525,
},
["Maldición expulsada"] = {
1308538,
1308549,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["El Foso de la Matanza"] = {
1308544,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["Esquirla de fragmento de las Sombras"] = {
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["Cólera involutada"] = {
1308583,
1308711,
},
["Poción de no-muerte líquida"] = {
1308590,
1308594,
},
["Reducción de daño de jefe del mundo"] = {
1308596,
1308726,
},
["Escarcha ancestral"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["Crear joyas"] = {
1308613,
},
["Fragmento de eclipse"] = {
1308671,
1308672,
1308673,
1314849,
},
["Descansado profundamente"] = {
1308719,
},
["Ataque de raíces de la ira"] = {
1308737,
1308747,
},
["Inmunidad de jefe de banda - Efecto de purga de inmunidades"] = {
1308723,
},
["Expulsar maldición"] = {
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
["Familiar de máscara de maleficios ígnea"] = {
1308804,
},
["Invocar familiar de máscara de maleficios ígnea"] = {
1308805,
},
["Al límite de sus fuerzas"] = {
1308827,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["La lluvia de sangre amaina"] = {
1308871,
},
["Puerta de la nada"] = {
1308872,
1308873,
1308878,
1308879,
},
["Fragmentos de la nada"] = {
1308880,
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
["[DNT] Decor Proxy"] = {
1308941,
},
["[DNT] Heart Beam"] = {
1308948,
1308950,
1308954,
},
["Familiar de máscara de maleficios helada"] = {
1308967,
1309122,
},
["Familiar de máscara de maleficios atronadora"] = {
1308968,
},
["Invocar familiar de máscara de maleficios atronadora"] = {
1308972,
},
["Invocar familiar de máscara de maleficios helada"] = {
1308981,
1309121,
},
["Vientos gélidos de Atal'Utek"] = {
1308984,
},
["Agarre ineludible"] = {
1309006,
1309008,
},
["Persuadiendo baba"] = {
1309022,
},
["Interrupción de purga"] = {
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
["Engarce de joyero venenoso"] = {
1309156,
1309157,
1309160,
},
["[DNT] God Ray"] = {
1309155,
},
["Pista"] = {
1309167,
},
["[DNT] Cursed Energy Deposited"] = {
1309173,
},
["Secreción cáustica"] = {
1309174,
1309211,
1309218,
},
["Quiste virulento"] = {
1309255,
},
["Embate de seísmo"] = {
1309260,
1309264,
},
["Piedraveneno ascendiente"] = {
1309282,
},
["Guardia de comandante"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["Forjado con veneno ascendiente"] = {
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
["Talismán de inversión"] = {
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
["Tormenta de enjambre"] = {
1309352,
1309361,
1309367,
},
["[DNT]B'faloh Comforted"] = {
1309362,
},
["[DNT] Portal Part 1"] = {
1309363,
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
["Ahogar serpiente"] = {
1309387,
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
["EXP de viaje por el laberinto"] = {
1309409,
},
["[DNT] Torch 2. Blue Flame"] = {
1309411,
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
["Piedravenenos ascendientes"] = {
1309508,
},
["[DNT] Naga Boss - Entrance Spell 01 - Landing"] = {
1309510,
},
["[DNT] Naga Boss - Entrance Spell 02"] = {
1309516,
},
["Peculiar"] = {
1309519,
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
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["Picado perverso"] = {
1309655,
1309701,
1309704,
},
["Limpieza de peces"] = {
1309656,
},
["Invocar mutagenitor amenazante - Solo sonido"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["Mutación virulenta"] = {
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
["Arrodillarse y sostener antorcha"] = {
1309750,
},
["Veneno mutagénico"] = {
1309758,
1309953,
1309956,
1309959,
1310498,
},
["Restos perturbadores"] = {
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
["Victoria bendecida"] = {
1309826,
},
["Ayuda con los recuerdos"] = {
1309839,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["Postergar el final"] = {
1309963,
},
["Componente de ritual"] = {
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
["[DNT] [NYI] Consecutive Bounce Count"] = {
1309920,
},
["[DNT] Fungal Missile"] = {
1309921,
1309922,
},
["Guillotinado"] = {
1309940,
1309944,
},
["[DNT] MawPowerTest"] = {
1309954,
},
["Limpiando manchas de cera"] = {
1309960,
},
["Cera limpiada"] = {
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
["Elixir mutante"] = {
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["Maldición retorcida"] = {
1310017,
},
["Persecución enloquecida"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["Ruptura de reliquia"] = {
1310028,
1310031,
},
["Teletransporte (al abandonar combate)"] = {
1310035,
1310036,
1310037,
1310634,
},
["Teletransporte (al completar el encuentro con éxito)"] = {
1310038,
1310039,
1310040,
},
["[DNT] Necro Fade"] = {
1310065,
},
["Daakajin Health Trigger"] = {
1310108,
},
["Baluarte Norte Amani"] = {
1310125,
},
["Bengala localizadora"] = {
1310127,
1310130,
},
["Batallar"] = {
1310134,
},
["[DNT] Book Channel"] = {
1310135,
},
["Avanzada Este Amani"] = {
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
["[DNT] Spirit Walk Cover"] = {
1310217,
},
["Altar de la Corrosión"] = {
1310218,
},
["[DNT] Check Cursed Status"] = {
1310220,
},
["[DNT] Warm Hands"] = {
1310231,
},
["[DNT] Zul'jan Mod Scale"] = {
1310235,
},
["[DNT] Zul'jan Remove Mod Scale"] = {
1310237,
},
["Transformación de piedra de hogar de la colmena"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["Recongelamiento rápido"] = {
1310248,
},
["Mezcla sin terminar"] = {
1310259,
},
["[DNT] Herald Boss - Player Effects"] = {
1310273,
},
["[DNT] Herald Boss - Entrance Spell 01 - Boss Cast"] = {
1310279,
},
["[DNT] Herald Boss - Entrance Spell 02 - Boss Void Visual"] = {
1310298,
},
["Generar botín"] = {
1310312,
},
["Las Cámaras de Atal'Utek"] = {
1310359,
},
["Deuda de sangre"] = {
1310372,
},
["Misiones repetibles"] = {
1310375,
},
["[DNT] 12.1 - Housing - Endeavor - The Ringing Deeps - Teleport (REM)"] = {
1310379,
1313457,
1313458,
1313464,
1313465,
},
["Mod velocidad 100%"] = {
1310383,
},
["Tentáculo de horror retorcido"] = {
1310830,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["Runa vantus: Nymrissa Clamaolas"] = {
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
["Luz inferior de Jan'alai"] = {
1310471,
},
["[DNT] Enervating Chill Blocker"] = {
1310472,
},
["[DNT] Fear the Light"] = {
1310475,
},
["Reiniciar lucha de Mannoroth"] = {
1310545,
},
["Llamada de los skardyn"] = {
1310549,
},
["[DNT] Cancel Eligible for Storytime"] = {
1310618,
},
["Send Event - Boon Missile"] = {
1310626,
},
["[DNT] Icy Ghost Aura"] = {
1310635,
},
["Campo de Entrenamiento"] = {
1310637,
},
["[DNT] Spawn In Ice Block"] = {
1310664,
},
["Preparar Sangre"] = {
1310665,
},
["Preparar Fuego"] = {
1310670,
},
["Preparar Sombras"] = {
1310672,
},
["Reclutamiento gélido"] = {
1310674,
1310682,
1310688,
},
["[DNT] Herald Boss - Entrance Spell 03 - Boss Essence Visual"] = {
1310685,
},
["Carcaj de los siete del equipo de exploración"] = {
1310689,
},
["Resonancia malévola"] = {
1310732,
1310733,
1310734,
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
["Embates pesados"] = {
1310754,
1310755,
},
["Recoger la lágrima de Jan'alai"] = {
1310768,
},
["Transportando una lágrima de Jan'alai"] = {
1310771,
1327707,
},
["Ira tempestuosa"] = {
1310784,
},
["Aperitivo crujiente"] = {
1310824,
1310825,
},
["[DNT] Corrosive UI Test"] = {
1310896,
},
["Sopa suntuosa"] = {
1310952,
1310955,
},
["Pegote sabroso"] = {
1310956,
1310957,
},
["Misión \"Desbloqueo de piedraveneno\" completada"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["Postre tembloroso"] = {
1310977,
1310978,
},
["Máscara del loa oso"] = {
1311005,
},
["Máscara del loa de los linces"] = {
1311006,
},
["Máscara del loa dracohalcón"] = {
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
["Pesca maldita"] = {
1311030,
},
["[DNT] Malacrass Mask"] = {
1311036,
},
["Poseer a Hoji"] = {
1311066,
1311078,
},
["[DNT] I dropped you"] = {
1311076,
},
["Clavo afilado"] = {
1311136,
},
["[DNT] I dropped you 2.0"] = {
1311188,
},
["[DNT] Energy To Zero"] = {
1311538,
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
["[DNT] AI Controller"] = {
1311636,
},
["Parasitar almas"] = {
1311653,
},
["Invocar altar de las profundidades"] = {
1311713,
},
["Orbe de perturbación"] = {
1311726,
},
["Manos limpiadoras"] = {
1311761,
},
["Campo polarizado"] = {
1311792,
},
["Maldición de cooperación"] = {
1311795,
1311798,
1311800,
},
["Controlador de vinculación de máscara"] = {
1311796,
},
["Administrador de batalla"] = {
1311811,
1311813,
1311816,
},
["Anillo de sangre"] = {
1311843,
1311861,
1311867,
1330825,
1330826,
1330827,
},
["Animar Carnicero"] = {
1311846,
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
["[DNT] THIS IS A TEST"] = {
1311905,
},
["Entrar en el modo historia de la banda del Abismo Venenoso"] = {
1311939,
},
["[DNT]Targeting CD"] = {
1311959,
},
["Añadir Historia del primer jefe de guerra"] = {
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
["Fase 2 completada"] = {
1312000,
},
["Random Doomscale Egg Dunk Emote"] = {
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
["[DNT] Shielded by Darkness"] = {
1312023,
},
["Rugido del alma"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["Primera transición"] = {
1312088,
1312094,
},
["[DNT] Wave Event bypass"] = {
1312100,
},
["Velo espiritual"] = {
1312131,
},
["Anular color de la barra de maná (Sagrado)"] = {
1312135,
},
["[DNT] No More Spells"] = {
1312136,
},
["Ácidos explosivos"] = {
1312140,
1312141,
1312142,
},
["Embate del despertar"] = {
1312148,
},
["[DNT]Summon Half-Finished Mummy"] = {
1312147,
},
["[DNT] Shovel"] = {
1312239,
},
["[DNT] Lantern"] = {
1312247,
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
["Hojas divinas"] = {
1312383,
},
["Actitud de ataque"] = {
1312389,
},
["Exterminio en las Cámaras"] = {
1312393,
},
["Escudo defectuoso"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["Sobrecargar motor"] = {
1312418,
},
["Seguidor de la máscara"] = {
1312419,
1312422,
},
["[DNT] Shadow Tumor Lockout"] = {
1312421,
},
["Detonación sísmica"] = {
1312481,
1313484,
},
["Infusión definitiva [PH]"] = {
1312426,
},
["Preparando teletransporte"] = {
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
["[DNT] VFX Ghost Gas"] = {
1312750,
},
["Separado"] = {
1312815,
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
["Puerta de alma"] = {
1312937,
},
["Mirándote"] = {
1312989,
},
["Rock Visual"] = {
1313032,
1313485,
},
["[DNT] No Spells After Fight"] = {
1313122,
},
["Unidad oscura"] = {
1313123,
1313125,
1313126,
},
["Regreso del Vindicaar"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["Sello ponzoñoso"] = {
1313135,
},
["Marca de Ula'tek"] = {
1313213,
},
["[DNT] Vignette - Anise Bromel"] = {
1313214,
},
["[DNT] Vignette - Katarina Ovinya"] = {
1313215,
},
["[DNT] Cycle Scenario Propping"] = {
1313251,
},
["[DNT] Teach Flightpaths"] = {
1313285,
},
["Bosque de Cardoverde"] = {
1313323,
},
["Arboleda de la Corte de la Noche"] = {
1313325,
},
["Refugioscuro"] = {
1313326,
1318344,
1318345,
},
["Expedición de Estelagrís"] = {
1313327,
},
["Escarcha escalofriante"] = {
1313391,
1313395,
},
["Sangre diluida"] = {
1313422,
1314178,
1314273,
},
["[DNT] Fresh Meat Blood Decal"] = {
1313441,
},
["[DNT] Soloability Active"] = {
1313466,
},
["[DNT] VFX Ghost Gas Red"] = {
1313468,
},
["Carga taladradora"] = {
1313492,
1313498,
1313501,
1313581,
1313631,
1313634,
1313637,
1320759,
},
["Holocruce draenei"] = {
1313520,
},
["Forjaluz resplandeciente"] = {
1313521,
},
["Banco de trabajo de artesano de Eredath"] = {
1313522,
},
["Virote forjado por la Luz decorativo"] = {
1313524,
},
["Bote forjado por la Luz fulgurante"] = {
1313525,
},
["Lámpara de argunita colgante"] = {
1313526,
},
["Baliza de regreso forjada por la Luz"] = {
1313527,
},
["Pesadillas errantes"] = {
1313565,
},
["[DNT] Chop Wood"] = {
1313590,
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
["Gran gancho"] = {
1313630,
},
["[DNT] Bar Sweep"] = {
1313635,
},
["Garfas de Akil'zon"] = {
1313759,
1313761,
1319080,
1319081,
},
["Plaga dolorosa"] = {
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
},
["Basura mágica"] = {
1313800,
},
["Integridad de la barrera"] = {
1313802,
},
["Drenar barrera"] = {
1313804,
},
["Engendrar bolsa del vigilante anciano"] = {
1313829,
1313830,
},
["Llave y candado"] = {
1313845,
},
["Presteza de Akil'zon"] = {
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
["Ferocidad de Nalorakk"] = {
1313938,
},
["[DNT] Barrel Hold"] = {
1313877,
},
["[DNT] Dread Bolt"] = {
1313909,
},
["[DNT] set seat 1 - 01 AH"] = {
1313930,
},
["Alivio de fatiga"] = {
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
["Reducido a cenizas"] = {
1314283,
},
["[DNT] Dissolving"] = {
1314284,
},
["Conducto de viento de espíritu"] = {
1314332,
},
["Cuerda vieja"] = {
1314334,
1314360,
},
["Potenciación maligna"] = {
1314345,
},
["Conducto de tierra de espíritu"] = {
1314346,
},
["Conducto de niebla de espíritu"] = {
1314353,
},
["Sudario de Halazzi"] = {
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["Golpes de halcón"] = {
1315100,
},
["[DNT] Fountain Channeling"] = {
1314518,
1314521,
},
["[DNT] Mod Max Health 99%"] = {
1314595,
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
["[DNT] Ritual Summon"] = {
1314714,
1314746,
},
["[DNT] Big Shield"] = {
1314740,
},
["Agresión a la deriva"] = {
1314745,
1314751,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["Armamento loa bendecido"] = {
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
["Veneno endurecido"] = {
1314837,
},
["[DNT] Teach Taxi Node"] = {
1314843,
},
["Conducto de espíritu loa"] = {
1314910,
},
["Cámaras del laberinto"] = {
1314915,
},
["Kindo'jan"] = {
1314916,
1318593,
},
["Enfurecimiento ensangrentado"] = {
1314932,
},
["Poderío de loa"] = {
1314933,
},
["Gracia de loa"] = {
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
["Erupción de peste"] = {
1315049,
1315050,
},
["[DNT] Zzyg'ee"] = {
1315081,
},
["Pielférrea osuna"] = {
1315094,
1315096,
},
["Ojo de lince"] = {
1315099,
},
["[DNT] Gloombomb"] = {
1315157,
},
["Consumido por el resentimiento"] = {
1315202,
},
["Glifo de las alas de la matriarca"] = {
1315210,
},
["¡Salto doble!"] = {
1315219,
},
["Ataques enemigos interrumpibles"] = {
1315220,
},
["Lanzamiento con pulsar y mantener"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["Ocultación en la niebla"] = {
1315266,
},
["Frenesí caótico"] = {
1315278,
1315279,
1315293,
},
["Yunque alimentado con ánimas"] = {
1315292,
},
["Menguando"] = {
1315300,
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
["Pergamino ramalunar de las sílfides"] = {
1315335,
},
["Espectro tambaleante"] = {
1315374,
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
["Parrilla de hoguera del nómada"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["¡Atropellar!"] = {
1315430,
1315431,
1315432,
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
["[DNT] Clone Summoner, Ghostly"] = {
1315442,
},
["Cojín redondo de nómada"] = {
1315445,
},
["Pergamino vulpera cerrado"] = {
1315465,
},
["Forja de acero del nómada"] = {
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
["¡Reventado!"] = {
1315489,
},
["[DNT] Bomb Crate Lit"] = {
1315499,
},
["[DNT] Clear Cosmetic Auras"] = {
1315522,
},
["Spectral Coils"] = {
1315702,
1315705,
1315706,
},
["[DNT] Crucible - Void Shrine Death"] = {
1315658,
},
["Invocar a Zah'ran"] = {
1315704,
},
["Prueba del alma"] = {
1315721,
},
["Tiempo de reutilización de cambio de asiento derecho"] = {
1315743,
},
["Tiempo de reutilización de cambio de asiento izquierdo"] = {
1315745,
},
["Muñeca de peluche muy querida"] = {
1315757,
},
["Intro de salto de araña"] = {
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
["Iluminando"] = {
1315946,
},
["Decreto de Shadra"] = {
1315949,
1316401,
1316411,
1316419,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["Disfraz de Misha"] = {
1316155,
},
["Disfraz de Bufar"] = {
1316156,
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
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316301,
},
["[DNT] Hidden Void Shrine"] = {
1316304,
},
["Biblioteca de exánime levitante"] = {
1316306,
},
["[DNT] Void Corpse"] = {
1316312,
},
["[DNT] Teleport to Lor'themar"] = {
1316321,
},
["Expositor de alquimia venthyr"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["Escarcha paralizante"] = {
1328989,
},
["Deliberación de Shadra"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["Tormenta Sagrada"] = {
1316505,
1316506,
1316507,
1316816,
},
["[DNT] Push Candy"] = {
1316525,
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
["[DNT] Dream Visuals"] = {
1316593,
},
["[DNT] Summon Mushroom Pad"] = {
1316628,
1316630,
1316684,
},
["[DNT] Storm Channel"] = {
1316629,
1325203,
},
["[DNT] Knock Up"] = {
1316738,
},
["Hebras de perdición"] = {
1316742,
1316747,
1316750,
1316784,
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
["Pisotón divino"] = {
1316820,
},
["Ola de convicción"] = {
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
["[DNT] Area Trigger Visual Tester"] = {
1316874,
},
["[DNT] Blood Rain"] = {
1316944,
},
["[DNT] AreaTrigger Spell"] = {
1316948,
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
["Armamento loa venerado"] = {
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
["Tablero de investigación de arcanista"] = {
1317428,
},
["Trozo de alma mítico"] = {
1317439,
},
["Lanza de acechador"] = {
1317449,
},
["[DNT] Death Checker"] = {
1317585,
},
["Aguijoneo de corazón"] = {
1317753,
},
["Justicar despótico"] = {
1317764,
1328137,
},
["[DNT] Shoot Villager"] = {
1317872,
},
["[DNT] Cower"] = {
1317878,
},
["[DNT] Die"] = {
1317886,
},
["[DNT] Guard - Kul Tiran - Male"] = {
1317891,
},
["Mirada sanguinaria"] = {
1317906,
},
["Extraer todas las minas"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["Camino justo"] = {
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
["El gran bum-bum"] = {
1318122,
},
["[DNT] Void Shrine - On Enter"] = {
1318141,
1318170,
},
["[DNT] Beg - Looping"] = {
1318142,
},
["Bum-bástico"] = {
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
["Arácnido oscuro"] = {
1318195,
1318197,
},
["[DNT] Summon Controller"] = {
1318237,
1318242,
1318252,
1318253,
1318254,
1318273,
1318274,
1318275,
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
["Bendición de protección de Liadrin"] = {
1318298,
},
["[DNT] Gargoyle Loop"] = {
1318354,
},
["[DNT] Ash Vampire Wall Cling"] = {
1318358,
},
["cerrartrampilla"] = {
1318374,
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
["Conseguir equipo fantasmal"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["\"Déjamelo a mí\" de leyenda: Kindo'jan"] = {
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
["Sastre"] = {
1318455,
1331586,
},
["Restabilización explosiva"] = {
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
["Anticuaria"] = {
1318564,
1331608,
},
["Égida de los Caballeros de sangre"] = {
1318606,
},
["Jugador muerto"] = {
1318717,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["Ataque agitado"] = {
1318796,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["Aparición personalizada: rana"] = {
1318812,
1318845,
},
["Sala del tesoro del laberinto"] = {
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
["Aparición personalizada: araña"] = {
1318853,
1318854,
},
["[DNT] Conversation: Undead Defeated"] = {
1318862,
},
["[DNT] Cosmetic Phase Workers"] = {
1318968,
},
["[DNT] Cosmetic Phase Boss"] = {
1318974,
},
["[DNT] Cancel Cosmetic Worker Aura"] = {
1318988,
},
["[DNT] Ping: Run to Door"] = {
1318997,
},
["Pluma de flecha de sangre"] = {
1319011,
1319015,
1319016,
},
["Hide sword [DNT]"] = {
1319018,
},
["Pepe espantapájaros"] = {
1319019,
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
["Vórtice zumbante"] = {
1319192,
},
["[DNT] OJF - Override Geoset Visibility Test"] = {
1319194,
},
["Runa vantus: Kith'ix"] = {
1319284,
1319286,
},
["Garras del imperio"] = {
1319285,
1319287,
},
["[DNT] Ghost Tank Interact"] = {
1319301,
},
["12.1.0 Acquisition Event - Winds of Mysterious Fortune - Daily Login"] = {
1319312,
},
["[DNT] Toad Sleep"] = {
1319372,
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
["Prototipo de llave de arca restaurada"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["Trozos de alma del laberinto"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["Can de caza"] = {
1319857,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["Llave Amani arcaica"] = {
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["Volver a Tumbaspina"] = {
1319976,
1327201,
},
["<REUSE>"] = {
1319978,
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
["Artesanos de Tumbaspina"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["Selección de objetivos enemigos"] = {
1320481,
},
["Muerte y resurrección"] = {
1320500,
},
["Experiencia y subidas de nivel"] = {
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
["Facultad definitiva"] = {
1320712,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["Vale de la Tribu Amani"] = {
1320744,
},
["Vale de los hara'ti"] = {
1320745,
},
["Vale de la Corte de Lunargenta"] = {
1320747,
},
["Vale de las Fuerzas de Zul'jarra"] = {
1320749,
},
["[DNT] Prelit Visual"] = {
1320767,
},
["[DNT] Murloc Channel"] = {
1320838,
},
["Ghostly Spawn In [DNT]"] = {
1320841,
},
["Cancel Convo and Exit Scenario [DNT]"] = {
1320964,
},
["Se acabaron los arcos"] = {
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
["[DNT] Area Clear"] = {
1321129,
},
["Engendrador"] = {
1321729,
1321793,
1321799,
},
["[DNT] Remove Soulcatcher"] = {
1321736,
},
["[DNT] Shoot"] = {
1321837,
1321839,
1321840,
},
["¡Mobog aplastar!"] = {
1321842,
1321872,
},
["Pino escarpado"] = {
1321852,
1321853,
1321856,
},
["[DNT] Thrall Personal Phase"] = {
1321939,
},
["[DNT] Wicker Man Channel"] = {
1321970,
},
["[DNT] Cancel Aura - Agitated Crystal"] = {
1321975,
},
["Abotargamiento sangriento"] = {
1322042,
},
["[DNT] Bramble Cooldown"] = {
1322048,
},
["[DNT] Swipe Cooldown"] = {
1322098,
},
["[DNT] Exit Labyrinth"] = {
1322117,
},
["Lleno de oscuridad"] = {
1322131,
},
["[DNT] Head Mason's Tablet"] = {
1322323,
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
["Erupción maligna"] = {
1322906,
1322910,
},
["[DNT] Nightmare King Shade"] = {
1322920,
},
["Golpe de asedio"] = {
1322976,
},
["[DNT] Kneeling Corpse"] = {
1323040,
},
["[DNT] Sound - Test - RTPC - Alternate Power Bar"] = {
1323215,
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
["[DNT] Suppress Speed Limit"] = {
1323443,
},
["Eco de tempesnato"] = {
1323444,
},
["Vínculo tempesnato"] = {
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
["[DNT] Boneguard Idle"] = {
1324052,
},
["[DNT] Reveal Boneguard"] = {
1324057,
1324076,
},
["[DNT] Swamp Beast Dissolve Out"] = {
1324086,
1324089,
},
["[DNT] Reverse Drust Missile"] = {
1324091,
},
["[DNT] Reverse Drust Missiles"] = {
1324132,
},
["[DNT] Boneguard Summons"] = {
1324589,
1324590,
1329122,
},
["12.1.5 Labyrinth - Chamber 2a - Scenario B - Drop Soul Jars - TSH"] = {
1324613,
},
["Exclusion {DNT}"] = {
1324800,
},
["Runa de Potenciación"] = {
1324888,
},
["Runa de Masa crítica"] = {
1324904,
1325478,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["Capítulo de Refugioscuro"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["Historias del narrador"] = {
1325221,
1325222,
1325223,
1325224,
},
["Capítulo de Cardoverde"] = {
1325242,
},
["Capítulo de Estelagrís"] = {
1325247,
},
["[DNT] Sound Cast - Sad"] = {
1325303,
},
["Indicaciones"] = {
1325378,
1325584,
},
["[DNT] Ambiance"] = {
1325437,
1325684,
1325702,
1326200,
1326219,
},
["Recompensa llena de música"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["Capítulo de la Corte de la Noche"] = {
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
["Caída en la nieve"] = {
1325695,
},
["[DND] Parachute Delay"] = {
1325698,
},
["[DNT] Unnerving Fixation"] = {
1325706,
},
["Regalo de la Brigada"] = {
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
["Poción de barrera"] = {
1326211,
1331901,
},
["[DNT] Woods Witch - Arena FX"] = {
1326246,
1326254,
},
["[DNT] Woods Witch - Spotlight - Disable Aura"] = {
1326255,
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
["[DNT] Wilds Witch - Spawn"] = {
1326631,
1326913,
1326920,
},
["[DNT] Recovered Stolen Present - Canceled"] = {
1326759,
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
["[DNT] Scribe Currency"] = {
1327150,
},
["[DNT] Murder in a Row"] = {
1327151,
},
["[DNT] Antiquarian Currency"] = {
1327152,
},
["[DNT] Hide Object"] = {
1327293,
},
["El destino de Tumbaspina"] = {
1327486,
},
["Crecido"] = {
1327623,
},
["[DNT] Teleport Finish"] = {
1327643,
},
["[DNT] Phase Exclusion"] = {
1327647,
},
["Runa Sagrada"] = {
1327807,
1327832,
1327833,
1327834,
1328016,
},
["[DNT] Trap Triggered"] = {
1327938,
},
["[DNT] Ignored By Targeting"] = {
1328378,
},
["[DNT] Crusader Boss Entrance FX"] = {
1328690,
},
["[DNT] Vampire Missile"] = {
1328743,
1330561,
},
["Pócima turbulenta"] = {
1328985,
1332154,
1332166,
1332167,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["Añadir Guarida Alma Vil"] = {
1329320,
},
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["Miedo a las arañas"] = {
1329771,
},
["Miedo a los dientes perdidos"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["Jarabes cargados"] = {
1330028,
},
["Mezclas vigorizantes"] = {
1330031,
},
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] End Combat Music"] = {
1330089,
},
["Contador de pociones"] = {
1330107,
},
["Infundiendo defensas"] = {
1330134,
1330136,
},
["[DNT] Area Kill Credit"] = {
1330704,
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
["Enfoque vampírico"] = {
1331078,
},
["Reprensión vampírica"] = {
1331080,
},
["Sangre furibunda"] = {
1331260,
},
["Sangre torrencial"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["Niebla de sílfide"] = {
1331313,
1331342,
1331371,
1331372,
},
["Libaciones de sílfide"] = {
1331344,
},
["Portal a Z5"] = {
1331355,
},
["Resguardo de sílfide"] = {
1331361,
},
["Niebla generalizada"] = {
1331432,
},
["Niebla corrosiva"] = {
1331461,
1331462,
},
["Perdido en la niebla"] = {
1331468,
1331470,
},
["Embate sobrenatural"] = {
1331562,
1331571,
1331579,
},
["Vitalidad sobrenatural"] = {
1331589,
},
["Orbe de enfoque"] = {
1331600,
1331603,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["Enfoque sobrenatural"] = {
1331714,
},
["Embate frenético"] = {
1331731,
1331732,
},
["Potencial desbloqueado"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["Temblores terroríficos"] = {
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
["Comunión del alma-mundo"] = {
1302254,
},
["Destello del alma-mundo"] = {
1302263,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["Crear runa de aumento juramarea"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["Agujero en el hielo"] = {
1294446,
},
["Pesca en un agujero en el hielo"] = {
1294463,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
