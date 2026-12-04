local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Semblante Intimidador"] = {
1256169,
},
["Pulso Excentro-Mágico"] = {
1256171,
1266042,
},
["Raiva Umbrática"] = {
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
["Imóvel"] = {
1256188,
1284069,
},
["Encerrar Mergulho"] = {
1256190,
1256191,
1256211,
1259738,
1276961,
},
["Contorno do Focalizador de Meridiano"] = {
1256195,
},
["Movimento"] = {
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
["Instalar Focalizador de Meridiano"] = {
1256207,
},
["[DNT] Wound Cosmetic 01"] = {
1256209,
},
["Carregando Focalizador de Meridiano"] = {
1256212,
},
["[dnt] 12.0 Z4 - Local 05 - Q02 - Quest complete"] = {
1256213,
},
["[DNT] WV- Cannot Damage Tree"] = {
1256215,
},
["Saída - Prompt de Confirmação"] = {
1256221,
},
["Respirômetro - Aumentar em X"] = {
1256226,
},
["Brasa do Sol"] = {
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
["Porta-saronita"] = {
1256255,
},
["Barreira Ritual"] = {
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
["Ruptura Profana"] = {
1256267,
1256323,
1256327,
},
["[DNT] Accept Quest Credit - Legion Remix - Death Knight Optional Recruit Accept Cover"] = {
1256269,
},
["Peçonha Mortífera"] = {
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
["Presente Roubado Recuperado"] = {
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
["Coletar Machado Rústico Purificado"] = {
1256290,
},
["Coletar Mesa de Pedrafunda Reverenciada"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Entregue-se ao Fim"] = {
1256294,
1256309,
},
["Aceleração em Massa"] = {
1256295,
},
["Sobreimbuído"] = {
1256299,
},
["Detonação Vil Descomunal"] = {
1256300,
},
["Meteoro da Queda do Caos"] = {
1256303,
1256304,
1256305,
1256306,
1266127,
},
["[DNT] Completed Home Purchase"] = {
1256314,
},
["Nulimaré"] = {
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
["Soltar Frutinhas"] = {
1256329,
},
["Exit Exile's Reach (DNT)"] = {
1256330,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["Necromancia"] = {
1256333,
1256385,
},
["Gerar Frutinhas"] = {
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
["Vazio do Caos"] = {
1256351,
1280086,
},
["Mata-mundos"] = {
1256353,
1256616,
1256617,
1256618,
1256619,
1266123,
},
["Erupção Morta-viva"] = {
1256354,
1256356,
1256357,
1256378,
1256381,
1256382,
1256383,
},
["Golpe Implosivo"] = {
1256355,
1280087,
},
["Essência Devoradora"] = {
1256358,
1256359,
1280088,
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
["Dilaceramento Serrilhado"] = {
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
["Pixiu Auspicioso"] = {
1256380,
},
["Rasgo Mortal"] = {
1256388,
1312082,
},
["O Ovo Eterno"] = {
1256391,
},
["Selante de Fissura"] = {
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
["Coletar Banco Coberto Elegante"] = {
1256430,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2 to storage"] = {
1256431,
},
["Coletar Banco Entalhado Elegante"] = {
1256432,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Chair_Dining_Medium01.m2 to storage"] = {
1256433,
},
["Coletar Estante de Livros Élfica Grandiosa"] = {
1256434,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone04.m2 to storage"] = {
1256435,
},
["Coletar Réplica da Esperança do Céu"] = {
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
["Coletar Cortinas de Luaprata Amarradas"] = {
1256442,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Desk01.m2 to storage"] = {
1256443,
},
["Coletar Fonte Radivéu"] = {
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
["Coletar Tampa de Sarcófago Amani Desenterrado"] = {
1256448,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Exterior01.m2 to storage"] = {
1256449,
},
["Coletar Prateleira de Parede Haranir Envolta em Couro"] = {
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
["Salto Espinhoso"] = {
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
["Coletar Guarda-esporo Rutaani"] = {
1256461,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 to storage"] = {
1256462,
},
["Coletar Sarcófago Amaldiçoado por Ritual"] = {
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
["Coletar Base de Sarcófago Amani Desenterrado"] = {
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
["Coletar Cadeira Acolchoada Elegante Pequena"] = {
1256473,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2 to storage"] = {
1256474,
},
["Coletar Lápide Sin'dorei Primorosa"] = {
1256475,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost02.m2 to storage"] = {
1256476,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Coletar Pedra de Honra Sin'dorei"] = {
1256479,
},
["Coletar Pedra de Honra de Diamante"] = {
1256482,
},
["Coletar Mesa Élfica Elegante"] = {
1256484,
},
["Coletar Estante de Livros Élfica Entalhada"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Coletar Banco Élfico Grandioso"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Coletar Cadeira Solfúria Bordada"] = {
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
["Coletar Recipiente de Raiz-presa"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Coletar Placa de Harandar"] = {
1256502,
},
["SL Timewalking Marker"] = {
1256509,
1256517,
},
["Comunicação Sombria"] = {
1256512,
1256592,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["Cuspe de Veneno"] = {
1256518,
},
["Laceração Consumidora"] = {
1256519,
1256527,
},
["Tanque Usado do Mergulhador das Profundezas"] = {
1256521,
},
["Maldição da Hesitação"] = {
1256526,
},
["Lamento Perturbador"] = {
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
["Parte do Gigante de Carne"] = {
1256545,
1256585,
},
["Seta Abençoada pela Luz"] = {
1256546,
1256559,
},
["Laceração Sombria"] = {
1256547,
},
["Parte de Carne"] = {
1256553,
1256560,
},
["Colapsar Matéria"] = {
1256555,
1256580,
},
["Torre Imponente"] = {
1256567,
1256568,
1256569,
1256570,
1256571,
1256578,
1256582,
1256583,
},
["Bebericar Cerveja"] = {
1256575,
},
["Sacrifício Proibido"] = {
1256576,
},
["Coletar Baú Talassiano"] = {
1256587,
},
["Coletar Narguilé de Astalor"] = {
1256588,
},
["Coletar Garrafa-mostruário de Tinto Quel'Lithiano de 590"] = {
1256589,
},
["Coletar Dispositivo de Transcrição da Academia Talassiana"] = {
1256590,
},
["Coletar Mostruário de Vinhos Sin'dorei"] = {
1256591,
},
["Coletar Guarda-roupa de Vila d'Ouro"] = {
1256595,
},
["Coletar Tenda Ventilada Iskaarana"] = {
1256596,
},
["Coletar Bigorna do Ferreiro Iskaarano"] = {
1256597,
},
["Coletar Panela Iskaarana"] = {
1256598,
},
["Coletar Peixe-lanterna Pendente Iskaarano"] = {
1256599,
},
["Coletar Lanterna Pendente Iskaarana"] = {
1256600,
},
["Coletar Lanterna Fixa Iskaarana"] = {
1256601,
},
["Coletar Incensório de Meditação Morsano"] = {
1256602,
},
["Coletar Cesta do Catador de Caranguejo Morsano"] = {
1256603,
},
["Coletar Mesa de Trabalho Iskaarana Adornada com Pelos"] = {
1256604,
},
["Coletar Bolsa de Carteiro Morsana"] = {
1256605,
},
["Coletar Chaleira Iskaarana com Nervuras"] = {
1256606,
},
["Coletar Tábua de Defumados Iskaarana"] = {
1256607,
},
["Coletar Panela de Sopa Lendária do Grande Kinook"] = {
1256608,
},
["Coletar Arco de Iskaara"] = {
1256609,
},
["Coletar Lança Órquica Marcada"] = {
1256610,
},
["Coletar Tapete de Pelego de Fenoceronte"] = {
1256611,
},
["Coletar História Marcada dos Chefes Guerreiros"] = {
1256612,
},
["Coletar Tapeçaria Vulperina Arenosa"] = {
1256613,
},
["Coletar Arandela de Borboleta do Jardim Verdejante"] = {
1256614,
},
["Coletar Guirlanda de Flor da Primavera"] = {
1256615,
},
["Arsenal: Espadas Mo'arg"] = {
1256620,
},
["Arsenal: Foices de Osso"] = {
1256623,
},
["Arsenal: Maças Imortais"] = {
1256624,
},
["Arsenal: Maças com Chifres Mo'arg"] = {
1256625,
},
["Arsenal: Gemas do Draenei Forjado a Luz"] = {
1256626,
},
["[DNT] Boss Weapon"] = {
1256627,
},
["Ímpeto Ameaçador"] = {
1256630,
},
["Kill Credit: Defenses Placed (DNT)"] = {
1256632,
},
["Competidor Tuktuk"] = {
1256637,
},
["Competidor Ziny"] = {
1256639,
},
["Punção Vampírica"] = {
1256640,
1297863,
},
["Competidor Brakko"] = {
1256642,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["Caçador Dimensional Cobáltico"] = {
1256677,
},
["[DNT] Beckon Chicken-holding player"] = {
1256679,
},
["[DNT] Chicken Turn-In Ping"] = {
1256680,
},
["Tempestade de Aln"] = {
1256681,
1256684,
},
["Consumidor de Campeões"] = {
1256685,
},
["Rocha Eterna"] = {
1256686,
},
["Devoração Arcana"] = {
1256691,
1256693,
},
["Achar Lenha"] = {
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
["Eliminar"] = {
1256709,
1257648,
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
["Iniciar Thrall"] = {
1256723,
1256725,
1256726,
1256735,
1285927,
1285928,
1285929,
1285930,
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
["Pronto para Trabalhar!"] = {
1256736,
},
["Agonia Ressonante"] = {
1256737,
},
["Horário do Evento - Calcular no Script"] = {
1256738,
1256767,
},
["Reset Custom Hunt [DNT]"] = {
1256742,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["Bote Assassino"] = {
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
["Potencializar Angústia"] = {
1256771,
1256776,
1270993,
1270995,
},
["[DNT] Tree A - Present Marker"] = {
1256789,
},
["Vestígio Gosmento da Divindade Insonhada"] = {
1256790,
},
["Template - Trinket - Use"] = {
1256791,
},
["[DNT] Present - Returned - Reward"] = {
1256794,
},
["Bênção de Aln'sharan"] = {
1256798,
},
["Dádiva de Aln'sharan"] = {
1256801,
},
["[DNT] Present - Present Stealer - Visual"] = {
1256803,
},
["Indumentária: Armadura de Batalha do Corruptor de Mundos"] = {
1256805,
},
["Coletar Armário Baixo de Madeira"] = {
1256806,
},
["Coletar Fogão a Carvão"] = {
1256807,
},
["Coletar Tina de Banho de Madeira Robusta"] = {
1256808,
},
["Coletar Banheira de Madeira Resistente"] = {
1256809,
},
["Indumentária: Armadura de Batalha do Tirovil Zeloso"] = {
1256810,
},
["[DNT] Carry Lightwood"] = {
1256812,
},
["[DNT] Summon Dragonhawk Vehicle"] = {
1256815,
},
["Perseguir"] = {
1256816,
1260228,
1260235,
1260236,
1260393,
1260394,
1260395,
1260396,
1260397,
1260399,
1260400,
1260401,
1260402,
1260403,
1260404,
1260405,
1260406,
1260407,
1260408,
1260409,
1260410,
1260412,
1260413,
1260414,
1260415,
1260416,
1260417,
1260418,
1260419,
1260420,
1260421,
1260422,
1260423,
1298123,
1298125,
1302329,
1302330,
1302331,
1302332,
},
["Coletar Tenda de Mostruário Artesanal"] = {
1256818,
},
["Coletar Taça de Cristal Canto Eterno"] = {
1256819,
},
["Coletar Tinto Quel'Lithiano de 590"] = {
1256820,
},
["Coletar Quadro \"Luaprata no Verão\""] = {
1256821,
},
["Coletar Quadro \"O Último Dia do Semestre\""] = {
1256822,
},
["Coletar Quadro \"Ponte sobre Águas Calmas\""] = {
1256823,
},
["Coletar Quadro \"Retrato de Família\""] = {
1256824,
},
["Coletar Quadro sem Moldura \"Um Lanche e um Livro\""] = {
1256825,
},
["Coletar Quadro \"Canto Eterno Desabrochando\""] = {
1256826,
},
["Coletar Quadro \"A Força da Natureza\""] = {
1256827,
},
["Coletar Quadro sem Moldura \"Protetores dos Rios\""] = {
1256828,
},
["Coletar Quadro sem Moldura \"Isolamento\""] = {
1256829,
},
["Coletar Quadro sem Moldura \"Os Protetores Caídos\""] = {
1256830,
},
["Coletar Quadro sem Moldura \"Canto Eterno Outonal\""] = {
1256831,
},
["Coletar Quadro sem Moldura \"Reivindicação\""] = {
1256832,
},
["Coletar Quadro \"Um Lanche e um Livro\""] = {
1256833,
},
["Coletar Quadro \"Canto Eterno Outonal\""] = {
1256834,
},
["Coletar Quadro \"Isolamento\""] = {
1256835,
},
["Coletar Quadro \"Reivindicação\""] = {
1256836,
},
["Coletar Quadro \"A Luz Floresce\""] = {
1256837,
},
["Coletar Quadro \"Os Protetores Caídos\""] = {
1256838,
},
["Coletar Quadro \"Protetores dos Rios\""] = {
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
["Nodo de Transporte: Sacrário Matassol"] = {
1256854,
},
["Encharcar-se"] = {
1256857,
},
["Foco Dissipador"] = {
1256860,
1269649,
},
["Salto Dissipador"] = {
1256861,
1256885,
1269650,
},
["Flecha Antimagia"] = {
1256862,
1257283,
1269652,
},
["Sentinela Movida a Corda"] = {
1256863,
1269654,
},
["Perto de Mobília Encontrada"] = {
1256866,
},
["Tanque Testado nas Profundezas"] = {
1256868,
},
["Tanque de Respiração de Nalorakk"] = {
1256869,
},
["Juntas Reforçadas"] = {
1256871,
},
["Graxa das Profundezas"] = {
1256872,
},
["Barbatanas da Fossa de Pahk"] = {
1256873,
},
["[DNT] Event End"] = {
1256877,
},
["[DNT] Spec Changed"] = {
1256879,
},
["Exaustão Agonizante"] = {
1256881,
1257015,
1257016,
1261028,
1261030,
},
["Labareda Dissipadora"] = {
1256882,
},
["Template - Trinket - Passive Cover"] = {
1256889,
},
["Névoa Dissonante"] = {
1256890,
},
["Ira Celestial"] = {
1256894,
},
["Olhar do Vidente-de-Aln"] = {
1256896,
},
["Selar Caixote"] = {
1256898,
},
["[DNT] Void Portal Visuals"] = {
1256902,
},
["[DNT] Void Fissure - Periodic Summon Aura"] = {
1256920,
},
["Sobrecarga de Centelha Nuclear"] = {
1256921,
1257053,
1257126,
1276209,
},
["[DNT] Void Fissure - Summon Creature"] = {
1256923,
},
["Carregamento"] = {
1256924,
1256925,
},
["Explosão de Cerdas"] = {
1256933,
1256934,
},
["Guerreira de Proteção"] = {
1256935,
},
["Player Leap [DNT]"] = {
1256954,
},
["Arcane Leap [DNT]"] = {
1256960,
},
["Fazer Entrega!"] = {
1256975,
1257007,
1257051,
1257060,
1257062,
},
["[DNT] Void Fissure - Cancel Summoning Aura"] = {
1256994,
},
["Entregar Caixote!"] = {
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
["Artista Ferido"] = {
1257004,
1257096,
},
["[DNT] Riding Yak - Destination Reached"] = {
1257005,
},
["Esporos Ativos"] = {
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
["Corrompendo Lumineira"] = {
1257054,
},
["Carniça Calamitosa"] = {
1257058,
},
["Conduíte de Centelha Nuclear"] = {
1257063,
1265319,
},
["Brilho do Íntegro"] = {
1257064,
1257066,
},
["Dragonetinho de Fragmentos Estelares"] = {
1257069,
},
["Coletar Estandarte Vulperino Arenoso"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Coletar Martelo Rústico Purificado"] = {
1257073,
},
["Coletar Tela Nova"] = {
1257074,
},
["Coletar Quadro sem Moldura \"A Luz Floresce\""] = {
1257075,
},
["Venom Weapons [DNT]"] = {
1257076,
},
["Coletar Caixote de Madeira Robusto Aberto"] = {
1257077,
},
["Surto de Centelha Nuclear"] = {
1257078,
1257079,
1257091,
1262499,
1265332,
1265334,
1284664,
},
["Carniça Convalescente"] = {
1257081,
},
["Exaustor Incandescente"] = {
1257084,
1257086,
},
["Miasma Devorador"] = {
1257085,
1257087,
1258202,
1272102,
},
["Onda Necrótica"] = {
1257088,
},
["[DNT]Throw Meat"] = {
1257089,
},
["Miasma Duradouro"] = {
1257093,
1258192,
1276611,
},
["Morte Confirmada"] = {
1257095,
},
["Empty Tray [DNT]"] = {
1257098,
},
["Choque Errático"] = {
1257099,
1257105,
},
["Sentido do Circuito"] = {
1257100,
},
["Bola de Sombra Sorumbática"] = {
1257104,
1260831,
},
["Escaramuçando"] = {
1257107,
},
["Anguish [DNT]"] = {
1257111,
},
["Empalamento de Centelha Nuclear"] = {
1257112,
1257113,
1257114,
1257115,
},
["Quadro"] = {
1257125,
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
["Sapérculo Torpe"] = {
1257161,
1257163,
1257164,
},
["Coletar Sorte-sim"] = {
1257162,
},
["[DNT] Update Luck Stacks"] = {
1257165,
},
["Colocar Recompensas de Decoração Adeus às Armas no Armazenamento"] = {
1257166,
},
["Relíquia Submersa"] = {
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
["Manifestação de Vulto"] = {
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
["Insígnia das Ilhas Partidas"] = {
1257179,
},
["Cancelar Senta que Lá Vem História"] = {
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
["Coletar Criatura"] = {
1257214,
1257269,
1257270,
1282606,
1282607,
},
["Impacto Astral"] = {
1257216,
1257220,
1257221,
},
["Ímã Grande"] = {
1257217,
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
["Oblívio Ocular"] = {
1257299,
1257322,
1257327,
1257341,
1262571,
},
["[DNT] Lost a Luckydo"] = {
1257300,
},
["Grânulo Radiante"] = {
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
["Granadas de Sombrafuso"] = {
1257344,
},
["Granada de Sombrafuso"] = {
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
["Salva de Cerdas"] = {
1257354,
1257355,
},
["Átrio do Umbral"] = {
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
["Resplendor Ofuscante"] = {
1257367,
1257618,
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
["Impacto Ruinoso"] = {
1257504,
1257510,
},
["Proteção Macabra"] = {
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
["Detonação de Centelha Nuclear"] = {
1257509,
1257512,
1257521,
1257523,
1257524,
1257525,
1257526,
1265873,
1265894,
1265895,
},
["Coletar Cavalete do Artesão Sin'dorei"] = {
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
["Floração da Floresta"] = {
1257531,
},
["[dnt] Boss Pull Ping Player Trigger (1) (DAS)"] = {
1257532,
},
["[DNT] Petalwing Taxi Interact Cosmetics"] = {
1257534,
},
["Acesso Negado"] = {
1257536,
},
["Acesso Negado!"] = {
1257539,
},
["Portal Illidari"] = {
1257547,
},
["Clarão Umbrático"] = {
1257548,
},
["Armadilha: Fumaça e Espelhos"] = {
1257549,
},
["Kill Credit: Portal Summoned (DNT)"] = {
1257550,
},
["Desafios de Lembrança das Eras"] = {
1257555,
1282312,
},
["Égide de Sacrifício"] = {
1257556,
1257587,
1257592,
1257873,
1260820,
1260821,
1260824,
},
["Falar com Li Li"] = {
1257558,
1259855,
1285459,
1285944,
1286039,
},
["Companheira de Primeira"] = {
1257559,
},
["Caos Suprimido"] = {
1257562,
1284950,
},
["Portal: Argus [DNT]"] = {
1257564,
},
["Astúcia Divina"] = {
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
["Labareda Caótica"] = {
1257572,
1257573,
1257578,
1257583,
1257646,
},
["Em Voo"] = {
1257584,
},
["Mineração em Abundância do Artífice"] = {
1257589,
},
["Bandeira Midnight Promocional"] = {
1257590,
},
["[DNT] Summon Summoner"] = {
1257591,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["Enfrentar a Morte"] = {
1257600,
},
["Colisão do Crepúsculo"] = {
1257609,
1257637,
1260827,
1260829,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["Glóbulos Derivantes"] = {
1257651,
1263157,
1273030,
1281393,
1282537,
1309527,
},
["Salva de Sombra Gélida"] = {
1257653,
},
["Geada Duradoura"] = {
1257654,
},
["12.0.5 Event - Prop Hunt - Player Vehicle - Finder (Seeker) - Choice"] = {
1257656,
},
["Devastação Malfadada"] = {
1257658,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["[DNT] Door VFX, Small"] = {
1257662,
},
["Verniz Astral do Conquistador"] = {
1257668,
},
["Esmalte Astral do Conquistador"] = {
1257669,
},
["Cosmetic - Beam [DNT]"] = {
1257672,
},
["[DNT] Snowroller Buff"] = {
1257683,
},
["Alegrador"] = {
1257685,
},
["Coletar Cama com Presas de Orgrimmar Pequena"] = {
1257688,
},
["Sifão Murchante"] = {
1258498,
1260742,
1261329,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Coletar Porta de Raízes Entrelaçadas"] = {
1257691,
},
["Sem Rumo na Fissura"] = {
1257694,
1257695,
1257696,
1258078,
},
["Ecos Reacendidos - Concluído"] = {
1257702,
},
["Estilhaço Esplendoroso"] = {
1257714,
1257718,
1257725,
1257731,
1257735,
1257794,
1257825,
},
["Bolha Sedutora"] = {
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
["TEST - ABUNDANCE"] = {
1257726,
},
["Monstro da Tentacosquinha"] = {
1257730,
},
["12.0.7 Event - Prop Hunt - Player Vehicle - Finder - OnEnter"] = {
1257732,
},
["Erupção de Estilhaços"] = {
1257737,
},
["[DNT] Talking Head: Major 01 - Intro"] = {
1257741,
},
["Réplica de Exodar"] = {
1257742,
},
["Observando 1ª Cura"] = {
1257744,
},
["Nova de Centelha Nuclear"] = {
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
["Herborismo Artesanal"] = {
1257756,
},
["Alfaiataria Artesanal"] = {
1257760,
},
["Alquimia Artesanal"] = {
1257761,
},
["Ferraria do Artífice"] = {
1257762,
},
["Engenharia do Artífice"] = {
1257763,
},
["[DNT] First Time Home Entry"] = {
1257764,
},
["Jogo de Ingredientes - Cobrir"] = {
1257765,
},
["[DNT] First Time Home Entry Credit"] = {
1257766,
},
["Couraria de Artífice"] = {
1257767,
},
["Escrivania Artesanal"] = {
1257768,
},
["Joalheria de Artífice"] = {
1257769,
},
["[DNT]Bubble trigger"] = {
1257773,
},
["Setas de Halazzi"] = {
1257775,
},
["Dragonflight Catch Up Teleport (DNT)"] = {
1257778,
},
["Garras Despedaçantes"] = {
1257780,
1257781,
1257782,
1265819,
1270822,
},
["Monstruosidade de Carne"] = {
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
["Parada de Luaprata"] = {
1257796,
1259659,
},
["Armadilha: Esfera do Caos"] = {
1257798,
},
["Sombreador do Caos Fantasmagórico"] = {
1257803,
},
["Bagata de Isolamento"] = {
1257806,
1257807,
1257813,
},
["Seta Pesada"] = {
1257815,
},
["Brazier Dance, Big [DNT]"] = {
1257837,
},
["Atropelo Ancestral"] = {
1257839,
1257847,
1257853,
1257879,
},
["Salto Arrasador"] = {
1257840,
1257841,
},
["Tocha da Memória"] = {
1257846,
},
["Esmagada Necrótica"] = {
1257855,
1257856,
1283703,
},
["Assobio"] = {
1257858,
},
["Efígie Amaldiçoada"] = {
1257861,
},
["Hostile Shader [DNT]"] = {
1257865,
},
["[DNT] Choose Trap"] = {
1257866,
},
["Observando 2ª Cura"] = {
1257867,
},
["Observando 3ª Cura"] = {
1257868,
},
["Histeria Enlouquecedora"] = {
1257869,
},
["Colocando Urna"] = {
1257872,
},
["Potencialização da Chama Sombria"] = {
1257874,
},
["12.0 Devourer - LLS - Q03 - Credit: Urn Placement [DNT]"] = {
1257876,
},
["Sementes Ancestrais"] = {
1257878,
1257905,
1257906,
},
["Ensombrecido"] = {
1257880,
},
["Máscara Estilhaçada"] = {
1257882,
},
["[DNT]Self Vehicle Check"] = {
1257883,
},
["Esmagamento Ancestral"] = {
1257895,
1257898,
},
["Gerar Aflição"] = {
1257902,
},
["Drink Cover (DNT)"] = {
1257907,
},
["Estouro de Carne"] = {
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
["Remover uma Aplicação"] = {
1257919,
},
["Patógeno de Sanguificação"] = {
1257927,
},
["Coletar Martelo do Ferreiro de Vento Cortante"] = {
1257929,
},
["Coletar Picareta do Minerador de Vento Cortante"] = {
1257930,
},
["Coletar Serrote do Marceneiro de Vento Cortante"] = {
1257931,
},
["Coletar Cinzel do Artesão de Vento Cortante"] = {
1257932,
},
["Coletar Pá do Peão de Vento Cortante"] = {
1257933,
},
["[DNT] Gold Enemy Stun"] = {
1257934,
},
["[DNT] 12.0 Z2 - Local 08 - Q05 - Bindings Released KC"] = {
1257935,
},
["Banqueteie-se!"] = {
1257937,
1264415,
},
["[DNT] Gold Enemy Flying"] = {
1257938,
},
["[DNT]10 Murloc in bubble"] = {
1257939,
},
["Tormento Caótico"] = {
1257940,
},
["Eliminar Infecção da Sanguífera"] = {
1257941,
},
["Toque do Arquimago"] = {
1257942,
1257947,
1257950,
1258036,
1258134,
},
["Tacar Carvão"] = {
1257945,
1257946,
1282650,
1282651,
},
["Golem Vil"] = {
1257949,
},
["Coletar Válvula de Vapor Triplamente Testada"] = {
1257951,
},
["Coletar Diagramas de Ciência Maluca"] = {
1257952,
},
["Coletar Fiação Elétrica de Segurança"] = {
1257953,
},
["Coletar Painel de Controle de Gnomecan"] = {
1257954,
},
["Coletar Alavanca Grudenta"] = {
1257955,
},
["Coletar Alavanca Turbo Pro de Ação Dupla"] = {
1257956,
},
["Coletar Medidor Mecânico"] = {
1257957,
},
["Coletar Medidor Mecânico Duplo"] = {
1257958,
},
["Coletar Pistões Vivazes"] = {
1257959,
},
["Coletar Correia de Transmissão Resistente"] = {
1257960,
},
["Coletar Lanterna Brilhazul"] = {
1257961,
},
["Coletar Dispositivo Mecânico Z-205"] = {
1257962,
},
["Coletar Engrenagem Mecânica Besuntada"] = {
1257963,
},
["Coletar Conexão Elétrica Improvisada"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Coletar Estação de Recarga em Miniatura"] = {
1257966,
},
["Coletar Dispositivo Galvânico de Armazenamento e Manutenção"] = {
1257967,
},
["Coletar Cadeira Pendente de Flor da Primavera"] = {
1257968,
},
["Borrão do Caos"] = {
1257982,
1257983,
},
["Energia Nascente"] = {
1257984,
},
["Mangual do Pavor"] = {
1257986,
},
["Controlar"] = {
1257999,
},
["Evocar Águia Ramatorpe"] = {
1258005,
},
["Refrear"] = {
1258006,
1258007,
1258008,
},
["Para cima"] = {
1258010,
},
["[DNT] Runic Binding Visual"] = {
1258012,
},
["{DNT} Teleport to Foundation Hall"] = {
1258013,
},
["Entoando Palavras"] = {
1258014,
1258051,
},
["[DNT] Accept"] = {
1258022,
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
["Rugido Gutural"] = {
1258509,
},
["War Within Catch Up Teleport Cover (DNT)"] = {
1258062,
},
["Na Fissura"] = {
1258064,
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
["Ungindo"] = {
1258071,
1283268,
1283272,
},
["Arator Teleport (DNT)"] = {
1258073,
},
["Fervor do Caos"] = {
1258074,
},
["[DNT] Wyvern Anim Replacements"] = {
1258075,
},
["Definir Valor de Necessidade"] = {
1258076,
},
["Profanar Cadáveres"] = {
1258077,
},
["[DNT] Too Kafa Krazed"] = {
1258083,
},
["Roubar Sombra"] = {
1258086,
},
["Reconstituição Sobrenatural"] = {
1258092,
1258093,
1258095,
1258096,
1258097,
1258098,
},
["Pedaço de Gelo"] = {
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
["Escolhido de Dundun"] = {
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
["Cada Qual por Si"] = {
1258120,
},
["Housing Teleport (DNT)"] = {
1258123,
1258196,
1263365,
},
["Armadilha Escolhida: Caos"] = {
1258124,
},
["[DNT] WTF JUST END ALREADY"] = {
1258125,
},
["Armadilha Escolhida: Fumaça"] = {
1258126,
},
["Armadilha Escolhida: Areia"] = {
1258127,
},
["[DNT][No Visual]All Tornado despawn time"] = {
1258130,
},
["[DNT] Run Script to Pick Trap Delivery"] = {
1258132,
},
["Vento Coalescido"] = {
1258140,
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
["Avaliação de Três Estrelas"] = {
1258145,
},
["Avaliação de Uma Estrela"] = {
1258146,
},
["Portal do Pavor"] = {
1258147,
1258157,
1258167,
},
["Chakram do Vento"] = {
1258148,
1258152,
1258160,
},
["Traçar Círculo Ritual"] = {
1258151,
1258156,
},
["[DNT] Boss 1 RP Stalker Cosmetics"] = {
1258155,
},
["Cuspe Maldito"] = {
1258159,
},
["[DNT] Boss 1 RP Caster Cosmetics"] = {
1258165,
},
["Impacto de Salto"] = {
1258168,
1258173,
},
["Gerar Arrependimento"] = {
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
["Gerar Derrota"] = {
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
["Coletar Mesa Quadrada de Vento Cortante Pequena"] = {
1258212,
},
["Coletar Crânio Premiado do Campeão Ogro"] = {
1258213,
},
["[DNT]Boss RP Aura"] = {
1258221,
},
["Linha de Cela Média"] = {
1258224,
1258225,
},
["Vareta de Bruxaria Ramatorpe"] = {
1258230,
1258246,
1258247,
},
["De Novo Não"] = {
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
["Litania de Ira Cegada pela Luz"] = {
1258275,
1263721,
1263727,
},
["[DNT] Overkafanated Commands"] = {
1258276,
},
["Hora de planar!"] = {
1258280,
},
["Para cima! Para cima!"] = {
1258281,
},
["Dê um Giro no Ar!"] = {
1258282,
},
["Foco de Ira Cegada pela Luz"] = {
1258283,
1263725,
},
["Colhendo Plantas"] = {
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
["Moldagem de Metal"] = {
1258334,
},
["[DNT] Send Event - Q0203 Accepted"] = {
1258335,
},
["Comerciante de Tralha"] = {
1258337,
},
["[DNT] Send Event - Q0203 Complete"] = {
1258341,
},
["Escapando do Forte do Desterro"] = {
1258342,
1260571,
},
["Recompensa de Sorte-sim"] = {
1258346,
},
["Recomposição Abissal"] = {
1258347,
},
["[DNT] Self Ping"] = {
1258348,
},
["Remover Objetos"] = {
1258349,
},
["Sharpen Blade [DNT]"] = {
1258350,
},
["[DNT] Bonus Event Aura - Giant Node"] = {
1258351,
1258352,
},
["Remover Localizadores"] = {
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
["Afiando a Lâmina"] = {
1258357,
1258405,
},
["Evocar Chamariz de Pássaro Canoro"] = {
1258358,
},
["Iniciar Loa"] = {
1258361,
1258363,
1258364,
1258368,
1261186,
1261188,
1261192,
},
["Armadilha: Pássaro Canoro"] = {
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
["Retornar ao Forte"] = {
1258383,
},
["Infecção Avassaladora"] = {
1258385,
},
["Sapo Frenético"] = {
1258386,
1258389,
},
["Maestria: Mestre das Armas"] = {
1258398,
},
["Toque da Grama"] = {
1258402,
},
["Aspecto do Guepardo Aprimorado"] = {
1258407,
},
["Devolver Livros"] = {
1258408,
1258415,
},
["Corte Tóxico"] = {
1258417,
},
["Coletar Machado do Lenhador de Vento Cortante"] = {
1258421,
},
["Ping de Clarão Radiante"] = {
1258422,
},
["Clarão Radiante"] = {
1258423,
1258424,
1258425,
1258427,
},
["Brasa Radiante"] = {
1258426,
},
["Lâmina Atormentadora"] = {
1258432,
1258433,
},
["Ataque Talhador"] = {
1258435,
},
["Frio Permeante"] = {
1258437,
1283767,
},
["Golpe Ceifador"] = {
1258438,
},
["Talho da Perdição Gélida"] = {
1258439,
1258445,
1282170,
},
["Infusão Necromântica"] = {
1258448,
1259791,
},
["Vínculo Imortal"] = {
1258454,
1258455,
1258456,
1258457,
1277258,
},
["Golpes Putrificantes"] = {
1258458,
1258459,
1262929,
1262930,
},
["Respingos Pestilentos"] = {
1258469,
1258470,
1259116,
1259155,
1282147,
},
["Disparada Rastejante"] = {
1258473,
},
["Surto de Magma"] = {
1258475,
},
["Teleportar para o Marco do Fundador"] = {
1258476,
},
["Dragagem do Charco do Medo"] = {
1258479,
},
["Teleportar para a Costa dos Ventos Cortantes"] = {
1258484,
},
["Aspecto da Tartaruga Aprimorado"] = {
1258485,
},
["Garra de Pantanojo"] = {
1258488,
},
["[dnt] Channel: Shadowlava Beam to Target"] = {
1258491,
},
["Hold Barrel [DNT]"] = {
1258492,
1258497,
},
["Próximo Assobio"] = {
1258493,
1258566,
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
["Rajada Devoradora"] = {
1258521,
1320906,
},
["[DNT] Bloody Explosion"] = {
1258524,
1318456,
},
["Cancelar Primeiros Socorros"] = {
1258532,
},
["Permeador do Caos Volátil"] = {
1258535,
},
["Entrar no Modo História do Raide Torre do Caos"] = {
1258536,
},
["Evocar Moreias"] = {
1258537,
},
["Evocar Moreia"] = {
1258538,
1258540,
},
["[DNT] Channel: Infuse Area With Shadow"] = {
1258542,
},
["Joia Preciosa"] = {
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
["Casco do Trovão Celestial"] = {
1258573,
},
["Celestial Tempestáureo"] = {
1258574,
},
["[DNT] Vehicle Ping Test"] = {
1258584,
},
["Tempestade em Preparação"] = {
1258587,
1258589,
1258591,
1258592,
1258593,
1258767,
1258768,
1258769,
1258770,
1258771,
1258892,
1284022,
1284023,
1284024,
1284025,
1284026,
1284027,
1284029,
1284030,
1284098,
1288778,
1289077,
1289204,
1289299,
1289333,
},
["Feitiço Necrótico"] = {
1258590,
1258604,
1258845,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Current Target"] = {
1258600,
},
["Massacre!"] = {
1258601,
1258616,
},
["[dnt] Channel Aura on Self: Hold Elaborate Shadow"] = {
1258607,
},
["Caem as Trevas"] = {
1258608,
},
["Maldição da Sombra Gélida"] = {
1258609,
},
["Indumentária: Equipamento de Batalha da Alta-guarda do Triunvirato"] = {
1258612,
},
["Repulsão Contundente"] = {
1258613,
1292135,
1320887,
},
["Indumentária: Roupas do Conservatório Esquecido"] = {
1258614,
},
["[PH] Attacker Aura - Heating Up - Tree A"] = {
1258615,
},
["Indumentária: Paramentos do Miraluz de Eredath"] = {
1258617,
},
["Rabugentos!"] = {
1258618,
1282633,
},
["Comenda da Corte dos Ceifadores"] = {
1258627,
},
["Comenda da Caçada Selvagem"] = {
1258629,
},
["Peçonha Voraz"] = {
1258630,
},
["Comenda do Exército Imorredouro"] = {
1258631,
},
["Comenda dos Ascendidos"] = {
1258633,
},
["Comenda de Ve'nari"] = {
1258634,
},
["Comenda dos Confessos"] = {
1258635,
},
["Comenda da Corte da Noite"] = {
1258636,
},
["Comenda da Corte das Brasas"] = {
1258637,
},
["Gavinhas Retalhadoras"] = {
1258639,
1258641,
1258649,
1258663,
1258781,
1258789,
},
["Comenda dos Mestres-das-suturas"] = {
1258642,
},
["Coletar Divisória Mecânica Ineficiente"] = {
1258643,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging02_NonAnimated.m2"] = {
1258644,
1262492,
},
["Comenda de Marasmius"] = {
1258645,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_BBQRoaster01.m2"] = {
1258646,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Plate01.m2"] = {
1258647,
},
["Comenda do Avanço da Morte"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Coletar Quadro \"Lanterna de Canto Eterno"] = {
1258651,
},
["Comenda do Códice do Arquivista"] = {
1258652,
},
["Comenda dos Iluminados"] = {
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
["Decomposição Mortal"] = {
1258667,
},
["Redemoinhos Turbilhantes"] = {
1258668,
1258669,
1258671,
1258673,
1258676,
1258677,
},
["Luz do Crescendo Cósmico"] = {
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
["Decomposição Espacial"] = {
1258749,
},
["Sanguessugas de Estouro"] = {
1258750,
},
["[DNT] Channel: Draw Shadow Missiles from Target"] = {
1258765,
},
["Lançador de Abóboras"] = {
1258778,
1258782,
},
["[DNT] Maintain Anais Summon"] = {
1258790,
},
["[DNT] Summon Anais"] = {
1258792,
},
["Muralha de Fedor"] = {
1258794,
},
["Batida Tricéfala"] = {
1258797,
1258799,
1264248,
1264249,
1300706,
1300707,
},
["Aprender Habilidade de Combate"] = {
1258800,
1258801,
},
["Marca Ritualística"] = {
1258806,
1258813,
1258823,
1262411,
1262421,
},
["[DNT] Reevaluate Treasure Hunt Criteria"] = {
1258807,
},
["Pinguins-imperadores Gêmeos"] = {
1258810,
1258811,
},
["Torrente do Padecimento"] = {
1258817,
1258820,
1258826,
},
["Escrivania do Caos"] = {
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
["Lâminas Inclementes"] = {
1258831,
1258833,
},
["Erupção Rançosa"] = {
1258834,
1258839,
},
["[dnt] Death Ping - 30m (DAS)"] = {
1258841,
},
["Ira Fundida"] = {
1258843,
},
["[DNT] Flag Intro"] = {
1258848,
},
["Chá de Brumaflora com Frutassol"] = {
1258850,
},
["Assistente de C.O.R.R.E.I.O."] = {
1258852,
},
["Torrente Punitiva"] = {
1258853,
},
["Punir"] = {
1258856,
1271090,
1278766,
1320891,
1320896,
},
["[DNT][No visual]Tidepiercer's Rush"] = {
1258857,
},
["Aceitação"] = {
1258861,
},
["Coletar Janela de Raízes Entrelaçadas"] = {
1258864,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas01.m2"] = {
1258871,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas04.m2"] = {
1258875,
},
["Luz de Proteção"] = {
1258877,
1258878,
},
["[DNT] Hold Head"] = {
1258879,
},
["Armadilha Necrótica"] = {
1258884,
1258888,
},
["Tenacidade de Teldrassil"] = {
1258885,
},
["Sagacidade de Nordrassil"] = {
1258886,
},
["Rapidez de Amirdrassil"] = {
1258887,
},
["Força de Shaladrassil"] = {
1258890,
},
["Marés Pulsantes"] = {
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
["Colapso Tectônico"] = {
1258899,
},
["Consertado"] = {
1258900,
},
["Coletar Gazebo de Vento Cortante Grande"] = {
1258902,
},
["Fúria da Morte"] = {
1258903,
},
["Atraindo a Morte"] = {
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
["Transição de Fase F2 -> F3"] = {
1258965,
},
["Rachadura Fúngica"] = {
1258966,
},
["Agressão Concentrada"] = {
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
["Bicorrusto"] = {
1258975,
},
["Arsenal: Lanças de Odyn"] = {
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
["Agarrão Aéreo"] = {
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
["Cortada do Raptor"] = {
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
["Armadilha: Morte de Pássaro Canoro"] = {
1259031,
},
["[DNT] Auto Attack Anim"] = {
1259032,
},
["Arco Infernal"] = {
1259047,
},
["Favorecido por Kurzi"] = {
1259061,
},
["[DNT] Cast Necromancy Omni"] = {
1259063,
},
["Libertar Cativo"] = {
1259069,
1264901,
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
["Zap do Zed!"] = {
1259087,
1259088,
},
["Render-se à Escuridão"] = {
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
["Rito de Agonia"] = {
1259102,
},
["Faixas da Loucura Cósmica"] = {
1259103,
1259153,
1263475,
},
["Marcador de Cela"] = {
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
["Proteção Caótica"] = {
1259118,
},
["[DNT] Alnsight Cosmetic Alpha"] = {
1259121,
},
["Golpe Lascossos"] = {
1259122,
},
["Start Tailoring Missile [DNT]"] = {
1259123,
},
["Explosão de Esporos Primevos"] = {
1259128,
1259130,
},
["Entrega de Presente!"] = {
1259131,
},
["Frenesi Pernicioso"] = {
1259132,
1259141,
1259143,
},
["Coletar Lâmpada Suspensa do Mecânico da Inframina"] = {
1259136,
},
["Coletar Arandela do Beco da Inframina"] = {
1259137,
},
["Coletar Barril de Luaprata"] = {
1259138,
},
["Coletar Macieira de Elwynn"] = {
1259139,
},
["Retirada de uma Porta"] = {
1259140,
},
["O Último Núcleo"] = {
1259144,
},
["Vômito Pestilento"] = {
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
["Gambito do Corretor do Desafio"] = {
1259156,
},
["Embrulhando um Presente Alegre"] = {
1259157,
},
["[DNT] Challenge Cancel"] = {
1259159,
},
["[DNT][No Visual]Water Jet"] = {
1259160,
1280320,
},
["Coletar Macieira do Marco do Fundador"] = {
1259161,
},
["Coletar Seta Extensível"] = {
1259162,
},
["Coletar Fonte Ancestral de Zul'Aman"] = {
1259163,
},
["Coletar Poço Amani"] = {
1259164,
},
["Coletar Luminária de Mesa Elegante"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Coletar Aro Trólico Purificado"] = {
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
["\"Cabeçada\" de Ogro"] = {
1259180,
},
["Haranir - Raça Aliada - Sem Montaria"] = {
1259181,
},
["Crioestouro"] = {
1259185,
1259187,
1259188,
1259198,
1259199,
1259202,
},
["Teleporte: Luaprata"] = {
1259190,
1264716,
1289674,
1306553,
1312050,
},
["Destroy Envelope (DNT)"] = {
1259191,
},
["Cama-ninho Dracônica"] = {
1259195,
},
["[DNT] Fatal Strike - Knockback"] = {
1259203,
},
["Transição de Fase F4 Estado de Falha"] = {
1259204,
},
["Placa Gélida"] = {
1259205,
1264695,
},
["Explosão de Zedíneos"] = {
1259206,
},
["Transposição Fásica"] = {
1259207,
},
["Highlight Whirling Surge (DNT)"] = {
1259208,
},
["Revivescência Vil"] = {
1259209,
},
["Evocar Orbes Sagrados"] = {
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
["Seta Devoradora"] = {
1259218,
},
["[DNT] Fatal Strike - Jump Charge 02"] = {
1259219,
},
["Coletando Cabeças de Dendronim"] = {
1259222,
},
["Guarda Glacial"] = {
1259223,
},
["Generic - No Healing Passive"] = {
1259224,
},
["Guarda Concentrada"] = {
1259226,
1259254,
1259256,
1259279,
1259288,
1278754,
},
["Descarga Umbrática"] = {
1259227,
},
["Poder Apreendido"] = {
1259230,
},
["Tenda do Mercado de Valdrakken"] = {
1259233,
},
["Caos Infiltrante"] = {
1259239,
1268840,
},
["Tapete Dracônico Circular"] = {
1259247,
},
["Acessar Fase B"] = {
1259248,
},
["Na Fase B"] = {
1259249,
},
["[dnt] Boss Pull Ping AoE Ping (DAS)"] = {
1259250,
},
["Coletar Torre de Tesla Gnômica"] = {
1259251,
},
["Coletar Algibeira de Fecho-lunar"] = {
1259252,
},
["Colocar Luminária de Mesa do Incontinental no Armazenamento"] = {
1259253,
},
["Na Fase C"] = {
1259258,
},
["Acessar Fase C"] = {
1259259,
},
["Feridas Infeccionadas por Caos"] = {
1259260,
1259402,
},
["Na Fase D"] = {
1259261,
},
["Acessar Fase D"] = {
1259262,
},
["Estoque da Travessa do Assassino"] = {
1259264,
1259504,
},
["Golpes Espectrais"] = {
1259270,
1259274,
},
["Arcanocristal Levemente Estabilizado"] = {
1259273,
1259503,
},
["Tônico Curativo de Emergência"] = {
1259276,
1259508,
},
["Abertura Desprotegida"] = {
1259278,
},
["Tubo de Golpepresto da Travessa do Assassino"] = {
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
["Terror da Alma do Mundo"] = {
1259283,
},
["Wind Cast [DNT]"] = {
1259285,
},
["Recuperação Tardia"] = {
1259287,
},
["Injeção Cósmica"] = {
1259291,
},
["Encarada Final de Vaelgor"] = {
1259293,
},
["[DNT]Vehicle Tracking Aura"] = {
1259295,
1259296,
},
["Orbes da Meia-noite"] = {
1259298,
},
["Coletar Lustre de Ferro de Vento Cortante"] = {
1259312,
},
["Fita do Andarilho Imaterial"] = {
1259314,
},
["Coletar Lustre de Ferro de Vento Cortante Pendente Baixo"] = {
1259315,
},
["Coletar Treliça de Orgrimmar Serrilhada Pequena"] = {
1259316,
},
["Tentação do Fendívago"] = {
1259317,
},
["Coletar Canoa da Costa dos Ventos Cortantes"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Coletar Urna Antiga Purificada"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Área Celestial"] = {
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
["Rocha Musgosa Grande"] = {
1259363,
1259366,
1266200,
},
["Trono Dourado de Valdrakken"] = {
1259369,
},
["[DNT] Transform: Knight Anais"] = {
1259383,
},
["Cerca de Valdrakken"] = {
1259384,
},
["Poste de Cerca de Valdrakken"] = {
1259386,
},
["Telescópio de Thaldraszus"] = {
1259404,
},
["Fragmentos de Cristal"] = {
1259409,
1259413,
},
["Adicionando Fatia"] = {
1259415,
},
["Sufocação Serpenteante"] = {
1259418,
1259419,
1259425,
1259426,
},
["[DNT] TESTER SPELL"] = {
1259420,
},
["Literatura da Revoada Dragônica Azul"] = {
1259422,
},
["Semblante de Gelito"] = {
1259424,
},
["Monte de Mercadorias Roubadas"] = {
1259427,
},
["Indumentária: Paramentos da Coluna de Fogo"] = {
1259428,
},
["Literatura da Revoada Dragônica Vermelha"] = {
1259429,
},
["Indumentária: Asas de Dardejante"] = {
1259430,
},
["Rastro do Predador"] = {
1259431,
},
["Literatura da Revoada Dragônica Verde"] = {
1259433,
},
["[DNT] Create Icy Patch"] = {
1259437,
},
["Barril Listrado de Valdrakken"] = {
1259441,
},
["Recusar Chá"] = {
1259447,
},
["[DNT] Sense Callum"] = {
1259450,
},
["Caixote de Armazenamento de Valdrakken"] = {
1259451,
},
["Pontos de Vida Baixos da Vítima"] = {
1259453,
},
["Ringue de Gelo"] = {
1259456,
},
["Encontrar uma Brecha"] = {
1259457,
},
["Mobília"] = {
1259458,
},
["Caixote de Armazenamento de Valdrakken Comprido"] = {
1259461,
},
["[DNT] Imperia Teleport Away"] = {
1259463,
},
["[DNT] Transform: Void Teleport"] = {
1259464,
},
["Adrenalina Elevada"] = {
1259465,
},
["Armadilha Desarmada"] = {
1259467,
},
["Indumentária: Observador Celestial"] = {
1259468,
},
["[DNT] Mail Countdown"] = {
1259470,
},
["Armadilha Rearmada"] = {
1259472,
1259706,
},
["Coleção: Asas do Despertar"] = {
1259474,
},
["Invocação do Estilhaço do Céu"] = {
1259475,
1259476,
},
["Ação Rápida"] = {
1259480,
},
["Dados de Osso de Dragão"] = {
1259481,
},
["Coleção: Conchinha do Murloquinho"] = {
1259484,
},
["Foco Total"] = {
1259485,
1259486,
},
["[PH] Summon Attacker Red (Ice)"] = {
1259490,
},
["Aço Tremeluzente"] = {
1259492,
1259493,
},
["Duelista Experiente"] = {
1259498,
},
["Escalada de Violência"] = {
1259499,
},
["Carga Fraturada"] = {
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
["Sombra do Réquiem Empíreo"] = {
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
["Caça a Objetos - Obter Mobília - [Luminária de Vidro BE]"] = {
1259568,
},
["Caça a Objetos - Obter Mobília - [Panela de Cozinha BE]"] = {
1259569,
},
["Caça a Objetos - Obter Mobília - [Caixa de Ferramentas Vazia]"] = {
1259570,
},
["Perseguição Mortal"] = {
1259612,
1259613,
1259614,
},
["Expansão Cósmica"] = {
1259616,
1260022,
1260023,
1260075,
},
["Coletar Luvas do Brigão Campeão"] = {
1259617,
},
["Enfermidade Cósmica"] = {
1259618,
1260033,
},
["Proteção Abarrotada"] = {
1259620,
},
["Cajado de Treinamento de Polimorfia"] = {
1259625,
},
["[DNT]Bubble of Reclamation"] = {
1259627,
1259628,
1259629,
1261308,
},
["Senhor do Flagelo Tyrannus"] = {
1259634,
},
["Reunir Reforços"] = {
1259635,
},
["Cativo Fugitivo"] = {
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
["Tempestades de Alma"] = {
1259651,
1259661,
1259663,
1259664,
1259665,
},
["Assado Real Impossível"] = {
1259654,
},
["Filé Talassiano"] = {
1259655,
},
["Frenesi da Flora"] = {
1259660,
},
["Banheira das Fontes Pedregosas"] = {
1259673,
},
["Banco Rebitado Enferrujado"] = {
1259675,
},
["Baú de Estoque de Roda Retalhadora"] = {
1259681,
},
["Caos Turbilhonante"] = {
1259685,
},
["Cavalo de Balanço"] = {
1259687,
},
["Réplica da Cápsula de Estase da Máquina do Despertar"] = {
1259690,
},
["Adentrando a Realidade"] = {
1259711,
},
["Arandela Pendente de Dornogal"] = {
1259715,
},
["Play RTC: Ch 1 Q08 Zul'jarra Brings Down the Wind (DNT)"] = {
1259717,
},
["Balista Soalheira"] = {
1259720,
},
["Cordão de Luzes Goblínicas Chiquetosas"] = {
1259724,
},
["Andando com Ani"] = {
1259760,
1259763,
},
["Chegar à Cachoeira com Ani"] = {
1259770,
},
["Réplica do Módulo Perfurador do Ermo Ribombante"] = {
1259778,
},
["Caixas de Mercado da Bailia da Forjaria"] = {
1259784,
},
["Montar no Cavalo de Balanço"] = {
1259787,
},
["Dobra de Escudo"] = {
1259788,
},
["Árvore Queimada"] = {
1259793,
},
["Estante de Livros de Dornogal"] = {
1259796,
},
["Evocar Espreitador Cativo"] = {
1259797,
},
["[DNT] Rally the Shadowguard"] = {
1259798,
1259800,
},
["Impacto de Ventania"] = {
1259804,
},
["Baú de Estoque de Hidromelaria"] = {
1259805,
},
["Periodic Attack (DNT)"] = {
1259806,
},
["Preparação de Teste do Ato 1"] = {
1259808,
},
["[DNT] Tree - Alive"] = {
1259809,
},
["Totem Estilhaçado"] = {
1259810,
},
["Pestilência Proficiente"] = {
1259811,
},
["Frenesi Tocado por Aln"] = {
1259814,
1259819,
},
["Estilhaços de Alma Potentes"] = {
1259815,
},
["Mesa de Freyalenha"] = {
1259818,
},
["Solo Remexido"] = {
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
["Sementes da Destruição"] = {
1259838,
},
["Coletar Cadeira com Gemas de Luaprata"] = {
1259841,
},
["Coletar Banco de Luaprata"] = {
1259843,
},
["Coletar Poste de Cerca de Luaprata"] = {
1259844,
},
["Coletar Leito de Sin'dorei"] = {
1259847,
},
["Coletar Porta da Frente da Costa dos Ventos Cortantes"] = {
1259849,
},
["Simulacro de Prata"] = {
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
["Tambor Ritual"] = {
1259882,
1259887,
1261451,
1262900,
},
["Suco de Ameixa-de-espinho"] = {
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
["Flauta Kaldorei"] = {
1259933,
1259934,
},
["Cristal Arcano Estável"] = {
1259935,
},
["Iniciar Modo Desafio"] = {
1259952,
},
["Acrobacia Arcana"] = {
1259978,
},
["[DNT] Air Control"] = {
1259982,
},
["Trigger Wrathion (DNT)"] = {
1259996,
},
["Gato da Sorte Acenando"] = {
1259999,
},
["Cerca Algari"] = {
1260005,
},
["Conversa de Cozinha com Ani"] = {
1260006,
},
["[DNT]Fortune's Waving Cat Expired"] = {
1260009,
},
["Prop Hunt - Player Aura - Player - Detect Hider (Practice)"] = {
1260011,
},
["Feixes Umbráticos"] = {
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
["Torcer por Ani"] = {
1260017,
},
["Reação do Simulacro"] = {
1260018,
1260019,
},
["Perseguição Acelerada"] = {
1260021,
},
["[DNT][No Visual]Cancel Aura"] = {
1260025,
},
["[DNT] Personal Phase Aura - Mor'duun Fight"] = {
1260032,
},
["Poste de Cerca Algari"] = {
1260044,
},
["[DNT] Level 80 Skip"] = {
1260045,
},
["Rugido Primordial"] = {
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
["Poliedro de Pentaouro do Professor"] = {
1260050,
},
["[DNT] Phase 1 Skip"] = {
1260051,
},
["Ani Jump [DNT]"] = {
1260056,
},
["Coletar Arandela Dracônica"] = {
1260067,
},
["Coletar Forno de Valdrakken"] = {
1260068,
},
["Coletar Cuba do Escriba Dracônico"] = {
1260069,
},
["Coletar Grimório das Cinco Revoadas"] = {
1260070,
},
["Coletar Cerca de Luaprata"] = {
1260071,
},
["Coletar Porta da Frente de Luaprata"] = {
1260072,
},
["[Não Exibir]Jato d'Água"] = {
1260073,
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
["Flor com Escudo de Luz"] = {
1260084,
},
["[DNT]Tidepiercer's Rush"] = {
1260085,
},
["[DNT] Netherstorm Horde Barrel"] = {
1260087,
},
["Cataclismo da Fissura"] = {
1260088,
1260247,
1263843,
},
["Chutar"] = {
1260089,
1266246,
1293466,
1293469,
1300560,
1305095,
1305096,
},
["[DNT] Caught Creature - Cosmetic Aura"] = {
1260090,
1294678,
},
["Janela Ocre Octogonal"] = {
1260096,
},
["[DNT] Event Delay Push"] = {
1260098,
1260099,
},
["Candelabro de Gundargaz"] = {
1260172,
},
["Potencialização Instável"] = {
1260173,
1305774,
},
["Flor com um Escudo de Luz"] = {
1260195,
},
["[DNT] Drink Potion"] = {
1260211,
1260232,
1265375,
},
["Tapete Emoldurado de Dornogal"] = {
1260215,
},
["Coletar Caixote de Armazenamento com Placa de Ferrugem Aberto"] = {
1260218,
},
["Coletar Sobras de Quentinha da Inframina"] = {
1260219,
},
["Coletar Presa Vertical de Vento Cortante"] = {
1260220,
},
["Coletar Leito de Pedra de Kharanos"] = {
1260221,
},
["Coletar Poste de Luz de Umbraforja"] = {
1260222,
},
["Proteção de Jaina"] = {
1260225,
1260233,
1260242,
},
["[DNT] Air Control - Brake"] = {
1260231,
},
["Versatilidade do Fomentador da Guerra"] = {
1260237,
},
["Berloque de Recuperação"] = {
1260239,
},
["Coletar Guarda-roupa Enânico Ornado"] = {
1260241,
},
["Ídolo de Rã-ponta-de-flecha Fétido"] = {
1260244,
1260522,
1260734,
},
["Recuperando Força"] = {
1260245,
1260302,
},
["Distinção do Fomentador da Guerra"] = {
1260249,
},
["Respirômetro - Reduzir"] = {
1260252,
1293688,
},
["Respirômetro - Aumentar"] = {
1260253,
},
["Pó de Embelezamento Infalível de Trambik"] = {
1260254,
},
["Livro de Registros Sanguíneo do Destronado"] = {
1260257,
1260258,
},
["Insígnia Iridescente da Capitã-patrulheira"] = {
1260265,
},
["Tiro de Mestre Platilacerante"] = {
1260266,
},
["Colheita Noturna"] = {
1260271,
},
["Cinzas da Inspiração"] = {
1260272,
},
["Coletar Goulash Qalashi"] = {
1260274,
},
["Coletar Incensório Fumassol"] = {
1260275,
},
["Coletar Cadeira de Varanda de Vento Cortante"] = {
1260276,
},
["Coletar Pingente Trólico Purificado"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Paciente Zero"] = {
1260285,
},
["Vivendo a História como um Troll"] = {
1260305,
1261109,
1261150,
},
["Estilingue"] = {
1260309,
1260487,
1260575,
},
["Enviar Manacita"] = {
1260310,
},
["Enviar Vantacita"] = {
1260311,
},
["Dummy - Consume Reagents [DNT]"] = {
1260314,
1260496,
},
["Pesado Demais para Chutar"] = {
1260315,
},
["Esticar Elástico!"] = {
1260317,
1260318,
1260486,
1260570,
},
["Pufe da Inframina"] = {
1260326,
},
["Tapete Listra-de-zevra"] = {
1260328,
},
["[DNT] Boss Corpse Phase Shift"] = {
1260329,
},
["Travessa de Florafruta de Valdrakken"] = {
1260331,
},
["[DNT] Netherstorm Horde Wagon"] = {
1260332,
},
["Travessa de Costelas de Brúfalo"] = {
1260333,
},
["Prato de Macarrão com Caramelo e Menta"] = {
1260334,
},
["[DNT] Air Control - Forward Nudge"] = {
1260336,
},
["Travessa de Lagosta ao Estilo de Boralus"] = {
1260337,
},
["Recalibrador Atômico Desativado"] = {
1260349,
},
["Megabobina de Tesla Gnômica"] = {
1260352,
},
["Rastejante de Bosque Imaculado"] = {
1260354,
},
["Eco de Aln'sharan"] = {
1260356,
},
["[DNT] Cancel sit in bench vehicle"] = {
1260357,
},
["Coletar Cadeira de Pedra de Umbraforja"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Coletar Braseiro com Sinal de Pousala"] = {
1260363,
},
["Coletar Lâmpada Suspensa de Valdrakken"] = {
1260364,
},
["Coletar Poste de Luz de Valdrakken"] = {
1260365,
},
["Coletar Caldeirão Suspenso de Valdrakken"] = {
1260366,
},
["Sopro de Ar"] = {
1260398,
},
["Pulmões Cheios"] = {
1260411,
},
["Sol Artificial em Miniatura de Gnomecan"] = {
1260425,
},
["Voltar à Tona!"] = {
1260426,
},
["Talho Dimensional"] = {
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
["Cobrança Divina"] = {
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
["Tapete de Dazar'alor Vermelho"] = {
1260458,
},
["Nulivisão"] = {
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
["Tapeçaria Zanchuli"] = {
1260475,
},
["Aceitar o Presente"] = {
1260476,
},
["Voltomático de Umbric"] = {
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
["Semente Verdejante de Rutaani"] = {
1260483,
},
["Dádiva Temporal"] = {
1260484,
},
["Tambor Ritual Zandalari"] = {
1260485,
},
["Squishable Stompable Aura [DNT]"] = {
1260489,
},
["Luminária de Crânio em Chamas Zandalari"] = {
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
["Máscara Pequena do Bwonsamdi, Loa das Tumbas"] = {
1260501,
},
["Trabalhar"] = {
1260503,
1286545,
1303769,
},
["Poste de Cerca de Zuldazar"] = {
1260508,
},
["Espirifonte"] = {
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
["Cerca de Zuldazar"] = {
1260564,
},
["Golpe de Bagata"] = {
1260567,
1260744,
},
["Ciclos de Energia"] = {
1260568,
},
["Vento Sifonante"] = {
1260569,
1260572,
1260594,
},
["Mesa Zandalari Dourada"] = {
1260577,
},
["Vigor Necromântico"] = {
1260579,
1260746,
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
["Cancelar Surto Volátil"] = {
1260587,
},
["Arranhão de Gato"] = {
1260589,
},
["Pluma Resplandecente"] = {
1260592,
1260615,
1265806,
},
["Caixote de Transporte de Proudmore"] = {
1260593,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["Estante de Livros de Boralus"] = {
1260596,
},
["Batida Espiritual"] = {
1260597,
},
["Entrega Nevada!"] = {
1260598,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Leona Returns"] = {
1260613,
},
["Saraivada de Fogo Místico"] = {
1260616,
},
["Cambalear Elevado"] = {
1260619,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Desbloqueando Console..."] = {
1260622,
},
["[DNT] Set Worldstate value"] = {
1260623,
},
["Escamedo Espirrada de Penumbra"] = {
1260627,
1260633,
1263141,
1263332,
},
["Lâminas de Alma"] = {
1260628,
},
["[DNT]Wind Gauntlet Off Visual Spell"] = {
1260629,
},
["Diligência Ramatorpe"] = {
1260631,
},
["Embalo Totêmico"] = {
1260644,
},
["Aura de Repulsão do Bicador Gnomo"] = {
1260646,
},
["Gnome Punter Knockback Aura 01"] = {
1260649,
},
["Coletar Forja de Ventobravo"] = {
1260651,
},
["Coletar Arquivo do Tirisgarde Conjurado"] = {
1260652,
},
["Coletar Barraca dos Illidari"] = {
1260653,
},
["Coletar Réplica do Martelo de Khaz'goroth"] = {
1260654,
},
["Vela da Legião Grande "] = {
1260655,
},
["Coletar Vela da Legião Pequena"] = {
1260656,
},
["Coletar Réplica d'A Crônica das Eras"] = {
1260657,
},
["[DNT] Teleport to MyPoint"] = {
1260658,
},
["Coletar Cortador a Água de Arcan'dor"] = {
1260659,
},
["Coletar Fonte da Torre da Noite"] = {
1260660,
},
["Coletar Fonte de Jardim da Magistra"] = {
1260661,
},
["[DNT] Gnome Punter Knockback Aura 02 - Knockback"] = {
1260662,
},
["Coletar Boneco de Treinamento de Luaprata"] = {
1260663,
},
["Coletar Amuleto Trólico Purificado"] = {
1260664,
},
["[DNT] Holiday Pole Visual"] = {
1260665,
},
["Criando a Bola de Neve Perfeita"] = {
1260672,
},
["Pirocosmo"] = {
1260673,
},
["Xal'atath"] = {
1260687,
},
["Moedor de Brennadam"] = {
1260691,
},
["Fogão de Trovamare"] = {
1260692,
},
["Cerca de Suramar"] = {
1260693,
},
["[DNT] Ritual Circle Drawing - 01"] = {
1260694,
},
["Poste de Cerca de Suramar"] = {
1260695,
},
["[DNT] Ritual Circle Drawing 01"] = {
1260696,
},
["[DNT] Portal Bunny Cosmetic"] = {
1260697,
},
["Panela de Sopa Tauren"] = {
1260698,
},
["Transpassando"] = {
1260699,
},
["Célula de Contenção de Suramar"] = {
1260700,
},
["Espírito Ren'dorei"] = {
1260702,
},
["(DNT) Summon Valeera For 10 Seconds"] = {
1260703,
},
["Baú de Estoque Tauren"] = {
1260704,
},
["[DNT] Shadow Chisel"] = {
1260706,
},
["[DNT] Q02ab Accepted"] = {
1260708,
},
["Ferroada Ramatorpe"] = {
1260709,
1261658,
},
["Mesa de Suramar Quadrada Coberta"] = {
1260711,
},
["Ira do Oblívio"] = {
1260712,
1260714,
1260716,
1260718,
1281728,
1281734,
1281735,
},
["Andarraiz"] = {
1260715,
},
["[DNT] DEV - 12.0 Z2 Campaign NOT Complete"] = {
1260717,
},
["Mesa de Joalheiro dos Filhos da Noite"] = {
1260719,
},
["Caminhada com a Raiz: Teldrassil"] = {
1260722,
},
["Caixote de Armazenamento de Suramar"] = {
1260730,
},
["Cômoda de Suramar"] = {
1260737,
},
["[DNT] Jump Charge, Shadow"] = {
1260739,
},
["[DNT] Jump Charge, Orin"] = {
1260740,
},
["Coletar Cubo Horádrico de Santuário"] = {
1260747,
},
["Dardo Fétido"] = {
1260748,
},
["[DNT] Teleport to Deepholme"] = {
1260749,
},
["Sonhos Maus"] = {
1260751,
},
["Criança Haranir"] = {
1260756,
},
["Janela de Suramar Sombreada"] = {
1260757,
},
["Criança Haranir - Cancelar Aura"] = {
1260759,
},
["Arco do Competidor Talassiano"] = {
1260760,
},
["Cerca de Couro Tauren"] = {
1260762,
},
["Édito do Guardião"] = {
1260763,
1260826,
1260832,
},
["[DNT] Scene Blocker"] = {
1260764,
},
["Poste de Cerca Tauren"] = {
1260765,
},
["Desenhando Runas"] = {
1260767,
},
["[DNT] Void Rift Opens"] = {
1260768,
},
["Barraca Externa Shal'dorei"] = {
1260769,
},
["Random Choice - Hard [DNT]"] = {
1260772,
},
["Random Choice - Nightmare [DNT]"] = {
1260773,
},
["Tapete Shal'dorei Circular"] = {
1260774,
},
["Slingshot - Generic"] = {
1260775,
},
["Serração do Espreitador"] = {
1260776,
},
["[DNT] Cosmetic - Fake Combat"] = {
1260782,
1260791,
1260804,
1260807,
1260817,
},
["Bibelô do Comissário"] = {
1260784,
1260809,
1260815,
},
["RPE - Return (DNT)"] = {
1260794,
},
["Carga Debilitante"] = {
1260805,
},
["Caminhada com a Raiz: Amirdrassil"] = {
1260806,
},
["Olhos da Sentinela"] = {
1260810,
},
["[DNT] Void Swirls and Precast Hand"] = {
1260812,
},
["Fim da Luz"] = {
1260816,
1284699,
},
["[DNT] Remove Item - A Tattered Ball"] = {
1260822,
},
["Armadilha: Esfera do Caos [Original]"] = {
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
["Chuva Abissal"] = {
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
["Marca do Dragador Ignóbil"] = {
1260864,
},
["Canhão de Inverno X-tremo"] = {
1260869,
1262048,
},
["Torrente do Pantanal"] = {
1260870,
},
["Explosão de Inverno!"] = {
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
["Catalisador Primevo"] = {
1260874,
1260880,
},
["Coletar Poste de Luz de Fumaça"] = {
1260891,
},
["Coletar Caixote Listrado Guilneano"] = {
1260897,
},
["Coletar Mesa Guilneana Pequena"] = {
1260901,
},
["Coletar Réplica do Tomo dos Implementos Pestilentos"] = {
1260903,
},
["Coletar Rolo do Joalheiro Tauren"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Coletar Lustre de Guerra Zandalari"] = {
1260915,
},
["[DNT] Teleport to Echo Isles"] = {
1260921,
},
["Coletar Tapeçaria de Valdrakken Pentagonal"] = {
1260926,
},
["Coletar Cavalete de Ferramentas de Artesão Amani"] = {
1260927,
},
["Coletar Caldeirão de Cardiocaldo do Hash'ey"] = {
1260928,
},
["Coletar Espeto do Lanceiro Amani"] = {
1260929,
},
["Coletar Caldeirão Amani Vazio"] = {
1260930,
},
["Coletar Ídolo Entalhado de Nalorakk, Loa da Guerra"] = {
1260931,
},
["Coletar Estandarte da Tribo Amani"] = {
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
["Grau ??"] = {
1260977,
},
["Coletar Ídolo Entalhado de Jan'alai, Loa do Fogo"] = {
1260978,
},
["Coletar Caldeirão Amani Fervente"] = {
1260979,
},
["Summon Add 04"] = {
1260982,
1260983,
},
["Barril de Vinho"] = {
1260985,
},
["[DNT] Name and Ranged Weapon Override: Ferocious Pitfighter"] = {
1260986,
},
["Forja da Muralha de Gelo"] = {
1260987,
},
["Cavalete de Armas da Rocha Negra"] = {
1260988,
},
["[DNT] Infused"] = {
1260989,
},
["Braseiro com Sinal Ancestral"] = {
1260990,
},
["Cordão de Luzes de Draenetista"] = {
1261008,
},
["Bônus de Kaiju"] = {
1261009,
},
["Bônus de Salhadaar"] = {
1261010,
},
["Leque de Espinhos"] = {
1261011,
1261013,
1261015,
},
["Transição de Fase Nenhuma"] = {
1261012,
1295074,
},
["Caminhada com a Raiz: Shaladrassil"] = {
1261018,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Untripped (Hufton)"] = {
1261020,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Tripped (Hufton)"] = {
1261021,
},
["Caminhada com a Raiz: Nordrassil"] = {
1261022,
},
["Bash Tree (DNT)"] = {
1261024,
},
["Telescópio de Miráster Draenoriano"] = {
1261025,
},
["Mesa do Arquiteto da Muralha de Gelo"] = {
1261027,
},
["Braseiro Elevado da Muralha de Gelo"] = {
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
["Poder Enfastiante"] = {
1261036,
1261038,
},
["[DNT] Remove Item - A Lost Hunting Knife"] = {
1261037,
},
["Curiosidade Desviada"] = {
1261039,
},
["Caçador Haranir"] = {
1261041,
},
["Caçador Haranir - Cancelar Aura"] = {
1261042,
},
["Idolatria Incondicional"] = {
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
["Caixote de Transporte de Madeira"] = {
1261045,
},
["Estou Só me Aquecendo"] = {
1261048,
},
["Pinceladas Largas"] = {
1261049,
},
["Embalo Poderoso"] = {
1261050,
},
["Vantagem Estratégica"] = {
1261051,
1261185,
},
["[DNT] Ramparts are Vulnerable Scene"] = {
1261055,
1284939,
},
["Combo Esmagador"] = {
1261056,
1261189,
},
["Mestre Estrategista"] = {
1261057,
1261216,
},
["Amaciar o Inimigo"] = {
1261061,
1261220,
},
["Barril Listrado Órquico"] = {
1261066,
},
["Cuba Draenoriana"] = {
1261071,
},
["Loazinho"] = {
1261072,
1276972,
},
["Códice Alquímico do Destronado"] = {
1261073,
1261074,
},
["Arandela de Draenetista"] = {
1261075,
},
["Livro de Jogadas do Subterfúgio do Destronado"] = {
1261076,
1261077,
},
["Etheric Victory [DNT]"] = {
1261078,
},
["Estilhaços Imbuídos"] = {
1261080,
},
["Beliche da Rocha Negra"] = {
1261081,
},
["Foco Polido"] = {
1261082,
},
["Coletar Estandarte de Bronze dos Exilados"] = {
1261084,
},
["Coletar Bigorna do Ferreiro Draeneico"] = {
1261085,
},
["Holoestrado Draeneico"] = {
1261086,
1261331,
},
["Holotrilha Draeneica"] = {
1261087,
1261340,
},
["Coletar Forja de Cristal Draeneico"] = {
1261088,
},
["Coletar Bigorna Rúnica de Dalaran"] = {
1261089,
},
["Coletar Poção Preta Tampada"] = {
1261090,
},
["Coletar Forcado Guilneano"] = {
1261091,
},
["Coletar Retorta do Alquimista Pandarênico"] = {
1261092,
},
["Coletar Caldeirão Sangrevil Órquico"] = {
1261093,
},
["Coletar Fonte de Vidência Estrelada"] = {
1261094,
},
["Ancião Haranir"] = {
1261095,
},
["Coletar Lampião de Garrafa de Boralus"] = {
1261096,
},
["Coletar Carregamento de Garrafas Zandalari"] = {
1261097,
},
["Coletar Poça de Meditação do Aspirante"] = {
1261098,
},
["Coletar Cálice Venthyr Adornado"] = {
1261099,
},
["Coletar Pinha-de-ânima Protegida por Véu"] = {
1261100,
},
["Coletar Velas de Malignissebo"] = {
1261101,
},
["Coletar Garrafa do Elixir do Dragão"] = {
1261102,
},
["Coletar Tapeçaria das Cinco Revoadas"] = {
1261103,
},
["Familiar Harmonizado"] = {
1261106,
},
["Ancião Haranir - Cancelar Aura"] = {
1261121,
},
["Leito Órquico"] = {
1261122,
},
["Acumulador de Almas"] = {
1261147,
1261181,
},
["[DNT] Remove Item - A Rolled-Up Pillow"] = {
1261152,
},
["Trovarraia Aprimorada"] = {
1261155,
},
["[DNT] Gift of the Cycle - Treasure Tracking"] = {
1261157,
},
["Grande Teleporte"] = {
1261162,
},
["Transformar em Espreitador"] = {
1261167,
},
["[DNT] Challenge 02 Visual"] = {
1261170,
},
["Florescente"] = {
1261171,
},
["Pernas Grudentas"] = {
1261183,
1261184,
},
["[DNT] Cancel Scenes"] = {
1261187,
},
["Cano de Atirar"] = {
1261193,
1261215,
},
["Coletar Console Estelar dos Aldor"] = {
1261194,
},
["Coletar Olho da Marca dos Magos"] = {
1261195,
},
["Coletar Recipiente de Fogo do Crepúsculo"] = {
1261196,
},
["Coletar Luminária de Mesa Pandarênica"] = {
1261197,
},
["Coletar Braseiro Mogu Intenso"] = {
1261198,
},
["Coletar Garrafa de Ânima de Venthyr"] = {
1261199,
},
["Coletar Poço Coberto de Vento Cortante"] = {
1261200,
},
["Coletar Mesa de Trabalho do Boticário"] = {
1261201,
},
["Coletar Portal Postal Seloz"] = {
1261204,
},
["Coletar Retorta do Alquimista Nerubiano"] = {
1261205,
},
["Orbes da Meia-noite - Correndo"] = {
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
["Cartuchos de Fogo Indômito"] = {
1261229,
},
["Tapete Circular Argussiano"] = {
1261231,
},
["Cama de Karabor"] = {
1261232,
},
["Retorta do Alquimista Pandarênico"] = {
1261233,
},
["Lareira Pandarênica"] = {
1261234,
},
["Braseiro com Sinal Pandarênico"] = {
1261235,
},
["Panela de Meia Colina"] = {
1261236,
},
["Lanternas de Papel Pendentes"] = {
1261237,
},
["Mesa de Madeira Pandarênica"] = {
1261238,
},
["Mesa Pandarênica Quadrada"] = {
1261239,
},
["Banco do Viajante Sortudo"] = {
1261240,
},
["Estante de Livros do Andarilho das Lendas"] = {
1261241,
},
["Fonte Dragônica do Templo de Jade"] = {
1261242,
},
["Parede de Pedra Pandarênica"] = {
1261243,
},
["Poste de Pedra Pandarênico"] = {
1261244,
},
["Barraca do Pico da Serenidade"] = {
1261245,
},
["Cama do Sábio Pandarênico"] = {
1261248,
},
["Tapete Geométrico Pandarênico"] = {
1261250,
},
["Progresso do Portal"] = {
1261252,
},
["Caldeirão Guilneano"] = {
1261255,
},
["Forcado Guilneano"] = {
1261256,
},
["Resolve-tudo Guilneano"] = {
1261258,
},
["Mesa de Madeira Guilneana"] = {
1261259,
},
["Liturgia das Trevas"] = {
1261260,
},
["Bombeando o Fole"] = {
1261261,
},
["[DNT] Sideras Name Replace"] = {
1261263,
},
["Cadeira de Balanço Guilneana"] = {
1261278,
},
["[dnt] Kifaan Uses Tracking Device"] = {
1261285,
},
["Prateleira de Parede Guilneana"] = {
1261288,
},
["[DNT]Add 1 murloc to bubble"] = {
1261290,
},
["Falcodrago Flamejante"] = {
1261291,
},
["Falcodrago de Peridoto"] = {
1261293,
},
["Falcodrago Umbrático"] = {
1261296,
},
["[DNT] Shadow Chisel Impact"] = {
1261297,
},
["Falcodrago Carmesim"] = {
1261298,
},
["Falcodrago de Cobalto"] = {
1261302,
},
["Arandela Esfumaçada"] = {
1261305,
},
["Esporos Vinculativos"] = {
1261306,
1261309,
},
["[DNT] Name Override: Mischievous Shadow"] = {
1261311,
},
["Criomal"] = {
1261312,
},
["Garraguda Amani"] = {
1261316,
},
["Barraca de Expedição Mecassur"] = {
1261317,
},
["[DNT] Orin Phase Shift"] = {
1261318,
},
["Conceder Mandato da Morte Sagrada"] = {
1261321,
},
["Falcostruz de Luaprata Carmesim"] = {
1261322,
},
["Falcostruz Cerúleo"] = {
1261323,
},
["Bigorna Rúnica de Dalaran"] = {
1261327,
},
["[DNT]  Teleport - Red Visual"] = {
1261328,
},
["Consternador Brutocaso"] = {
1261332,
},
["Defensor de Tempestrião Contido"] = {
1261334,
},
["Arrogância do Rapinante"] = {
1261336,
},
["Ira do Rapinante"] = {
1261337,
},
["Pesadelo do Rapinante"] = {
1261338,
},
["Portal Cósmico"] = {
1261339,
},
["Mergulho Varrevento"] = {
1261345,
1261346,
},
["Estandarte de Bronze dos Exilados"] = {
1261347,
},
["Entocador Amani Abençoado"] = {
1261348,
},
["Manis Gigantesca"] = {
1261349,
},
["Pango de Cascasseca"] = {
1261351,
},
["Forbidden Reach Endeavor [DNT]"] = {
1261354,
},
["Urso Abençoado Amani"] = {
1261357,
},
["Forja de Cristal Draeneica"] = {
1261359,
},
["Urso de Guerra Ancestral"] = {
1261360,
},
["Mãe Ursa de Guerra Cascasseca"] = {
1261362,
},
["Revolta Necromântica"] = {
1261363,
1261366,
1261367,
1261370,
1261371,
},
["[DNT] Challenge 03 Slow"] = {
1261365,
},
["Urso de Bagata Amani"] = {
1261369,
},
["Eversong Woods Endeavor [DNT]"] = {
1261380,
},
["Bigorna do Ferreiro Draeneico"] = {
1261383,
},
["Corcel Escarlate Abdicado"] = {
1261391,
},
["[DNT] xxSummon Square Area"] = {
1261394,
},
["Força de Carniçal"] = {
1261407,
},
["Kun Lai Endeavor [DNT]"] = {
1261410,
},
["Enjoo de Teleporte"] = {
1261411,
},
["Armadura de Almas"] = {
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
["Salva de Floraluz"] = {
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
["Ensopado Bom"] = {
1261445,
},
["[DNT]  Teleport - Purple Visual"] = {
1261447,
},
["Essência Refinada"] = {
1261452,
},
["Colhendo Uvas"] = {
1261453,
},
["[DNT] RP Approach - Clone Attack"] = {
1261454,
1261471,
1261472,
},
["Reino dos Caídos"] = {
1261460,
},
["Área"] = {
1261461,
1261462,
},
["[DNT] Summon Leona Q02"] = {
1261463,
1261464,
},
["Coletar Ícone de Cristal Naaru"] = {
1261465,
},
["Coletar Conto do Penúltimo Lich Rei"] = {
1261467,
},
["Coletar Braseiro de Eluna Grande"] = {
1261468,
},
["Coletar Coração Sombrio de Galakrond Drenado"] = {
1261469,
},
["Coletar Pergaminho da Queda de K'aresh"] = {
1261470,
},
["Coletar Tomo do Sobrevivente"] = {
1261473,
},
["Coletar Par de Paralelepípedos de Ardósia"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Coletar Foco de Energia de Luaprata"] = {
1261488,
},
["Sapatilha de Tecido do Competidor Talassiano"] = {
1261490,
},
["Sandálias de Couro do Competidor Talassiano"] = {
1261491,
},
["Amarras de Malha do Competidor Talassiano"] = {
1261492,
},
["Pisadores de Placa do Competidor Talassiano"] = {
1261493,
},
["Poção Preta Tampada"] = {
1261495,
},
["[DNT] Channeling Ritual"] = {
1261496,
},
["Arandela de Umbraforja"] = {
1261497,
},
["Emblema de Altaforja de Aço"] = {
1261499,
},
["Fogueira de Acampamento do Vale de Tirisfal"] = {
1261501,
},
["Cama a Vapor Gnômica"] = {
1261504,
},
["Coletar Paralelepípedo de Ardósia"] = {
1261506,
},
["Coletar Janela de Madeira Reforçada com Ferro"] = {
1261507,
},
["Coletar Caminho de Paralelepípedos de Ardósia"] = {
1261508,
},
["Serra de Bancada Ferro Negro"] = {
1261509,
},
["Coletar Trio de Paralelepípedos de Ardósia"] = {
1261510,
},
["Coletar Conjunto de Alpondras de Suramar"] = {
1261511,
1261768,
},
["Phased (DNT)"] = {
1261512,
},
["Coletar Tocha de Guerra Zandalari"] = {
1261513,
},
["Coletar Cantinho da Comida da Tenda Tirocerto"] = {
1261514,
},
["Coletar Réplica de Saga dos Valarjares"] = {
1261515,
},
["Coletar Moldura do Contador de Histórias Tauren"] = {
1261516,
},
["Coletar Quadro \"Retrato do Artista Quando Jovem Goblin\""] = {
1261517,
},
["Coletar Braseiro de Guerra Zandalari"] = {
1261518,
},
["[DNT] Clean Up Corpses"] = {
1261519,
},
["Justiça Amani"] = {
1261520,
1261522,
},
["Race Completed [DNT]"] = {
1261521,
},
["Coletar Moldura do Curtumeiro de Alta Montanha"] = {
1261523,
},
["Coletar Estandarte de Chifre Celeste"] = {
1261524,
},
["Judicante da Luz"] = {
1261525,
},
["[DNT] Race Completed"] = {
1261526,
},
["Coletar Tapeçaria \"Unidade dos Espinhos\""] = {
1261527,
},
["Coletar Lâmpada de Lava da Voragem"] = {
1261528,
},
["Coletar Garrafa de Vidro de Lenhardente"] = {
1261529,
},
["Artilharia Viva"] = {
1261530,
1261532,
1261535,
1261536,
},
["Coletar Cavalete de Peixe da Baía de Baradin"] = {
1261533,
},
["Phase- Never (DNT)"] = {
1261534,
},
["Coletar Lâmpada de Fumaça"] = {
1261537,
},
["Coletar Lâmpada de Fumaça de Chão"] = {
1261538,
},
["Coletar Barril Guilneano Tampado"] = {
1261539,
},
["Quebra-minério"] = {
1261540,
1261546,
1261680,
1261966,
1275695,
1277170,
1278276,
},
["Coletar Arandela Sin'dorei Ornada"] = {
1261542,
},
["Coletar Forja do Artesão Sin'dorei"] = {
1261544,
},
["Coletar Fonte do Pináculo de Luaprata"] = {
1261545,
},
["Coletar Lustre Adornado com Joias de Luaprata"] = {
1261547,
},
["Coletar Cadeira Solfúria Dourada"] = {
1261548,
},
["Tampa do Caixão de Montalvo"] = {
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
["Morte Sagrada"] = {
1261555,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas03.m2"] = {
1261557,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas02.m2"] = {
1261561,
},
["Luz da Moira"] = {
1261563,
},
["Eclipses Ascendentes"] = {
1261564,
1261565,
1261566,
},
["Caixão de Montalvo"] = {
1261572,
},
["[DNT] Teleport - Creature VFX"] = {
1261574,
},
["Águia Plumavil Bagateada"] = {
1261576,
},
["Convo Start (DNT)"] = {
1261578,
},
["Garrasga Voraz"] = {
1261579,
},
["Garrasga Insaciável"] = {
1261583,
},
["Garrasga Espreitador"] = {
1261584,
},
["Garrasga Frenético"] = {
1261585,
},
["Estante de Livros de Kharanos"] = {
1261587,
},
["Breve Respiro"] = {
1261589,
},
["Lagarto-mordedor Cruel"] = {
1261629,
1261648,
},
["Mesa de Altaforja de Madeira"] = {
1261644,
},
["[DNT] Bubble Cosmetic"] = {
1261649,
},
["Sombra Ceifada"] = {
1261655,
},
["Lustre de Altaforja"] = {
1261659,
},
["Fila para Sítio Ritualístico: Repouso do Mensageiro"] = {
1261662,
},
["Evocar Serpente Alada"] = {
1261666,
},
["Poste de Luz da Rocha Negra"] = {
1261667,
},
["Silvestrito Bronze"] = {
1261668,
},
["Sair do Sítio Ritualístico"] = {
1261669,
1265465,
1272259,
1290794,
},
["Áquilon de Bronze"] = {
1261671,
},
["Tapete de Pele de Urso de Loch Modan"] = {
1261672,
},
["Cálice Venthyr Adornado"] = {
1261980,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1261675,
},
["Carbonita"] = {
1261676,
},
["Moscadáver de Bronze"] = {
1261677,
},
["[DNT] Lasher Spawn Buff Lockout"] = {
1261678,
},
["Tumulasa de Bronze"] = {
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
["Cinzalita"] = {
1261687,
},
["Tapete do Platô dos Anciãos"] = {
1261688,
},
["Lodo Transbordante"] = {
1261690,
1261705,
1261706,
1261708,
},
["Desenrolando"] = {
1261693,
},
["[DNT] Maintain Summon Rope Drop"] = {
1261694,
},
["Estandarte do Distrito dos Anões"] = {
1261695,
},
["Colisão Hedionda"] = {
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
["Renome com a Corte de Luaprata"] = {
1261718,
},
["Colocar na Bigorna"] = {
1261721,
1266380,
1266399,
1266412,
},
["Enviar Ping a Leona - Ravenor foi derrotado"] = {
1261722,
},
["[DNT] Take Shortcut pt 1"] = {
1261725,
},
["[DNT] Take Shortcut pt 2"] = {
1261728,
},
["Indumentária: Conquistador Calcinado"] = {
1261729,
},
["[DNT] Ring Area Trigger"] = {
1261730,
},
["Osso"] = {
1261760,
},
["[DNT] Take Shortcut pt 3"] = {
1261761,
},
["Voltar-se para Direção Aleatória"] = {
1261762,
},
["Coletar Anúncio \"A Coisa Que Você Sempre Precisou\""] = {
1261767,
},
["Turbolhão"] = {
1261771,
},
["Lodo de Saronita"] = {
1261777,
1261799,
},
["Necroteleporte"] = {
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
["Correntes de Har'koa"] = {
1261793,
1261794,
1261795,
},
["Ponta de Lâmina de Porcelana"] = {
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
["Começar Zul'Aman"] = {
1261798,
},
["[DNT] Event Boundary - Cancel All"] = {
1261801,
1284942,
},
["Vantagem de Altura"] = {
1261802,
},
["Near Delve [DNT]"] = {
1261805,
},
["Frio Sifonante"] = {
1261806,
1261808,
},
["[DNT] Void Orb - Ground Effect - Spawning  (JTL)"] = {
1261814,
},
["Arma Fantasma"] = {
1261815,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["Núcleo Nulo Desvelado"] = {
1261831,
},
["Núcleo Nulo Corrompido"] = {
1261832,
},
["Serrilha"] = {
1261833,
},
["OnLunkerr Handler (Harpooned!) [DNT]"] = {
1261835,
},
["Núcleo Nulo Fanático"] = {
1261837,
},
["Núcleo Nulo Voraz"] = {
1261838,
},
["Fenda Florescente"] = {
1261839,
},
["Iniciar Harandar"] = {
1261841,
},
["Começar Tempestade do Caos"] = {
1261842,
},
["Criopisada"] = {
1261847,
},
["Coletar Moinho Guilneano Pequeno"] = {
1261850,
},
["Coletar Espreguiçadeira Acolchoada Elegante"] = {
1261851,
},
["Coletar Barril Élfico Elegante Aberto"] = {
1261852,
},
["Coletar Mesa Curva Elegante"] = {
1261853,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Coletar Espantotem da Tribo Nevada"] = {
1261857,
},
["Coletar Poção Verde Guilneana"] = {
1261858,
},
["Coletar Caixa Postal Guilneana"] = {
1261859,
},
["Coletar Mapa Guilneano"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Conjure Refreshment - COSMETIC ONLY [DNT]"] = {
1261862,
},
["Olho de Águia do Andarilho"] = {
1261866,
1262336,
1262337,
1262338,
1262339,
1262341,
1262344,
},
["Três em Sequência"] = {
1261869,
},
["Retorta do Alquimista Nerubiano"] = {
1261878,
},
["Ativar Defesa"] = {
1261879,
1261880,
1261881,
},
["Garrafa do Elixir do Dragão"] = {
1261882,
},
["Estabilizando Singularidade"] = {
1261883,
1262599,
},
["[DNT] Stabilize Singularity"] = {
1261884,
1261886,
1261887,
1262608,
},
["Vaso de Valdrakken Verdejante"] = {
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
["Caldeirão Suspenso de Valdrakken"] = {
1261892,
},
["Olho de Lince do Contrabandista"] = {
1261893,
1262294,
1262295,
1262297,
1262298,
1262299,
1262300,
},
["Tiros-zoom Envenenados"] = {
1261895,
1262056,
1262057,
1262108,
1262109,
1262110,
1262111,
},
["Braseiro com Sinal de Pousala"] = {
1261896,
},
["[DNT] Maella Attack"] = {
1261897,
},
["Armas Assombradas"] = {
1261898,
1261917,
1261928,
1261956,
1261957,
1261959,
1261963,
1278258,
},
["Assistência de Artefato"] = {
1261900,
},
["Focos de Tempestade do Caos"] = {
1261902,
},
["[DNT] Flight Ring Visual Only"] = {
1261904,
1264112,
},
["Lâmina-caótica Devoradora"] = {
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
["Bruma Eletrificada"] = {
1261909,
},
["Começar a Misturar Ingredientes"] = {
1261910,
},
["[DNT] Ethereal Gate Attachment (inactive)"] = {
1261912,
},
["Tiros-cabum Pesados"] = {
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
["Criofragmentos"] = {
1261915,
1261916,
1261921,
},
["Grimório das Cinco Revoadas"] = {
1261919,
},
["Entrar no Espaço Desprendido"] = {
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
["Cuba do Escriba Dracônico"] = {
1261933,
},
["Ovo de Kaiju"] = {
1261935,
},
["Tapeçaria das Cinco Revoadas"] = {
1261940,
},
["[DNT] Kill Credit - Item Proxy"] = {
1261942,
},
["B0P, Seletor de Cabuns"] = {
1261945,
1261968,
1262512,
},
["Seta Invocadora"] = {
1261948,
1262702,
},
["Coletar Pipa de Flecha Chifre Celeste"] = {
1261949,
},
["Coletar Pipa de Flecha Pendente"] = {
1261950,
},
["Coletar Pipa de Águia Chifre Celeste"] = {
1261951,
},
["Coletar Estandarte dos Totem de Sangue"] = {
1261952,
},
["Coletar Tapete da Aldeia Narache"] = {
1261953,
},
["Pinha-de-ânima Protegida por Véu"] = {
1261958,
},
["[DNT] Teleport Reset Treasure"] = {
1261960,
},
["Sopro de Velocidade"] = {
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
["Fissura Esmagadora"] = {
1261970,
1261973,
1261986,
1261987,
},
["M4LL1A, Anomalia Atômica"] = {
1261971,
},
["Velas de Malignissebo"] = {
1261972,
},
["Piscialquebrado"] = {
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
["Pedra de Regresso Tocada pela Luz"] = {
1261979,
},
["Poça de Meditação do Aspirante"] = {
1261982,
},
["Sombra de Nathreza"] = {
1261984,
1261990,
1261992,
1262710,
},
["[DNT][No visual]Bubble pull bubble"] = {
1261989,
},
["Arremessar Pétala de Sangue"] = {
1261991,
},
["Garrafa de Ânima de Venthyr"] = {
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
["Lampião de Garrafa de Boralus"] = {
1262005,
},
["[DNT]Bubble pull bubble"] = {
1262006,
},
["[DNT] Fear - Periodic"] = {
1262009,
},
["Caldeirão Sangrevil Órquico"] = {
1262011,
},
["[DNT] Cheerbringer Table Visual"] = {
1262012,
},
["Lenha na Fogueira"] = {
1262017,
1262035,
1262040,
1262159,
},
["Cell Chosen 001"] = {
1262018,
},
["Golpes Colossais"] = {
1262020,
1262053,
1262059,
1262195,
1262197,
1262199,
},
["[DNT] Anguish Nova"] = {
1262021,
},
["Sobrecarga Glacial"] = {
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
["Ira de Nathreza"] = {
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
["Entrega de Canhão!"] = {
1262038,
},
["[DNT] Blaster Power Up"] = {
1262047,
},
["[DNT][No visual]Murloc cancel all aura"] = {
1262052,
},
["Eclipsado"] = {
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
["Colapso do Fluxo"] = {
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
["Imprecação Coalescente"] = {
1262075,
1262351,
},
["Granada de Mão Paralisante Sagrada"] = {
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
["Evocar Alma Desolada"] = {
1262094,
},
["Crescimento Amaldiçoado"] = {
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
["Seletor de Armadilha de Caça a Objetos: Fumaça e Espelhos"] = {
1262102,
},
["Seletor de Armadilha de Caça a Objetos: Esfera do Caos"] = {
1262103,
},
["Adicionar Pétalas de Sangue à Mistura"] = {
1262104,
},
["Seletor de Armadilha de Caça a Objetos: Distorção de Areia"] = {
1262106,
},
["Seletor de Armadilha de Caça a Objetos: Pássaro Canoro"] = {
1262107,
},
["Édito Perdido no Tempo"] = {
1262112,
1262220,
1262380,
1262381,
1262382,
1262383,
1262385,
1262386,
},
["Bombas do Caos"] = {
1262115,
1262116,
1262118,
},
["Misturando Ingredientes"] = {
1262117,
1262219,
1262225,
},
["Encher o Bornal com Areia"] = {
1262119,
},
["Coletar Prensa de Kafa de Dalaran"] = {
1262122,
},
["Arremessar Fígado"] = {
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
["Coletar Mosaico do Crepúsculo Escamado"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["Evaluate Conditions [DNT]"] = {
1262138,
},
["Constelação Sombria"] = {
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
["Carregamento de Garrafas Zandalari"] = {
1262151,
},
["Fonte de Vidência Estrelada"] = {
1262152,
},
["Cortador a Água de Arcan'dor"] = {
1262154,
},
["[DNT] Ping Vehicle - Speed"] = {
1262155,
},
["[DNT] Stun - Spawn Visual"] = {
1262158,
},
["Despertar os Caídos"] = {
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
["Canalizando Energias do Caos"] = {
1262235,
},
["Evocar Sombra"] = {
1262236,
1262241,
},
["Fonte da Torre da Noite"] = {
1262238,
},
["Peso-leve"] = {
1262242,
1262260,
1262634,
},
["Render-se à Caçada"] = {
1262251,
1262342,
1266158,
},
["Grito Desmoralizante"] = {
1262253,
},
["Armadilha Escolhida"] = {
1262254,
},
["Essência do Caos Persistente"] = {
1262255,
1262258,
},
["Gerar Sanguinídeo Enxameador"] = {
1262264,
1268729,
1270420,
},
["[DNT] Hold Crystal in Hand"] = {
1262269,
},
["Moldura do Curtumeiro de Alta Montanha"] = {
1262273,
},
["[DNT] Force Demon Creator to Send Event"] = {
1262274,
},
["[DNT] Send Event: Enter Shooting Seat"] = {
1262277,
},
["Torre do Caos Transbordante"] = {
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
["Magnitude Máxima"] = {
1262301,
},
["Braseiro Mogu Intenso"] = {
1262302,
},
["Luminária de Mesa Pandarênica"] = {
1262306,
},
["Lâmpada de Fumaça de Chão"] = {
1262308,
},
["[DNT]Despawn Portal"] = {
1262313,
},
["Recipiente de Fogo do Crepúsculo"] = {
1262318,
},
["Vínculo Abissal"] = {
1262320,
},
["Fúria do Raptor"] = {
1262323,
},
["Esvaziar o Porão"] = {
1262329,
1262765,
1262768,
1263438,
},
["[DNT] Artificer Cosmetic Spell"] = {
1262330,
1276602,
},
["Garrafa de Vidro de Lenhardente"] = {
1262331,
},
["11.2.5 Remix - Legion - Debug/Internal - Stamina Test - Cheat Add Stamina"] = {
1262333,
},
["Clarão de Jade"] = {
1262334,
},
["Moinho Guilneano Pequeno"] = {
1262340,
},
["[DNT] Air Control Fall Safety"] = {
1262349,
},
["Lâmpada de Fumaça"] = {
1262357,
},
["[DNT] Create Cabbage"] = {
1262366,
},
["Tapeçaria \"Unidade dos Espinhos\""] = {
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
["Arrancar Repolho"] = {
1262403,
},
["Infecção Bizarra"] = {
1262404,
},
["[DNT] Create Carrot"] = {
1262405,
},
["Sonho Desvanescente"] = {
1262406,
},
["Calibragem Letal"] = {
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
["Fagulha do Resplendor"] = {
1262418,
1270579,
1283429,
},
["[DNT]  Quest Complete"] = {
1262420,
},
["Colhendo Coco"] = {
1262423,
},
["Cell Chosen By Function"] = {
1262426,
},
["Colhendo Bananas"] = {
1262430,
},
["Desdém de Astalor"] = {
1262431,
},
["Revirando Bananas"] = {
1262432,
1262433,
1262434,
},
["Piche de Fogo Indômito"] = {
1262435,
},
["Colhendo Maçã Pinha"] = {
1262440,
},
["Afinidade"] = {
1262442,
},
["[DNT] Ping Truffles"] = {
1262443,
},
["Arrancar Alface-torre"] = {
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
["Coletar Reciclo-Kiln de Gnomeregan"] = {
1262482,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ChargingStation02.m2"] = {
1262483,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_JunkyardDoor01.m2"] = {
1262484,
},
["Coletar Regador de Dedo Verde"] = {
1262485,
},
["Coletar Garfo Proibido"] = {
1262486,
},
["Coletar Atril do Leiloeiro Dracônico"] = {
1262487,
},
["Coletar Galhardete Guardador Obsidiano"] = {
1262488,
},
["Coletar Perna de Carneiro Assada"] = {
1262489,
},
["Coletar Carrinho de Comerciante Dracônico"] = {
1262490,
},
["Coletar Cristal de Ensinamentos de Creche de Guerra"] = {
1262491,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_Off.m2"] = {
1262495,
},
["Correntes da Subjugação"] = {
1262509,
1262537,
1262541,
1262704,
1277343,
1277345,
},
["Estouro Horripilante"] = {
1262525,
},
["Aperfeiçoamento Abissal"] = {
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
["Transportando Esporo-bomba"] = {
1262560,
},
["Força de Conexão"] = {
1262562,
},
["Colher Almas"] = {
1262563,
1262567,
},
["Presente da Lâmina"] = {
1262565,
},
["Arco da Tempestade"] = {
1262569,
1262580,
1262586,
1262600,
1262614,
},
["12.0 Delves - Twilights Blade - NPCs Interact - Ad on Aura: CustomSpell04 + Cower (Hufton)"] = {
1262570,
},
["Indumentária: Induto da Meia-noite de Feiticeiro"] = {
1262572,
},
["Bênção Cinzenta"] = {
1262573,
1267140,
},
["Indumentária: Induto Lazúli de Feiticeiro"] = {
1262576,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1262578,
},
["Marca do Senhor do Flagelo"] = {
1262582,
1262596,
},
["Cell Chosen 002"] = {
1262583,
},
["Indumentária: Induto Sépia de Feiticeiro"] = {
1262584,
},
["Indumentária: Induto Relvado de Feiticeiro"] = {
1262585,
},
["Cancel Highlights (DNT)"] = {
1262587,
},
["Attack1H>Dodge [DNT]"] = {
1262589,
},
["Aura de Pugilato: 1M>Ferida/1M>Esquiva (Mais Rápido)"] = {
1262590,
},
["Indumentária: Induto Neblinoso de Feiticeiro"] = {
1262591,
},
["Indumentária: Induto Profundo de Feiticeiro"] = {
1262592,
},
["Evocação de Cela"] = {
1262597,
1270284,
},
["Escavação Funesta"] = {
1262598,
1263400,
1276644,
1276645,
1276646,
1276647,
},
["Library [DNT]"] = {
1262606,
},
["[DNT] Untethered Visual"] = {
1262609,
},
["Armas da Muralha"] = {
1262610,
},
["Sombra Sobre o Campo de Batalha"] = {
1262612,
},
["Indumentária: Induto Camuflado de Feiticeiro"] = {
1262613,
},
["Indumentária: Induto Avermelhado de Feiticeiro"] = {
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
["Feixe Abissal"] = {
1262623,
1262651,
1262656,
1262676,
1262688,
1262999,
1263057,
1283856,
},
["Infusão Óssea"] = {
1262625,
1276648,
},
["Bacaca"] = {
1262626,
},
["Espírito Despertante"] = {
1262628,
1263631,
},
["Derramamento Arcano"] = {
1262630,
1264042,
},
["[DNT] Untethered Tether Spawn Visual"] = {
1262631,
},
["Campo Frangível"] = {
1262632,
1270246,
},
["Indumentária: Induto Alegre de Feiticeiro"] = {
1262639,
},
["Indumentária: Induto Desvanecido de Feiticeiro"] = {
1262640,
},
["Indumentária: Induto Fulgurante de Feiticeiro"] = {
1262641,
},
["Indumentária: Induto Rosinha de Feiticeiro"] = {
1262642,
},
["Indumentária: Traje Ameixa de Feiticeiro"] = {
1262644,
},
["Covas Rasas"] = {
1262646,
1262726,
1263115,
1276640,
},
["Extinguir Almas"] = {
1262648,
1262652,
1262663,
1262665,
},
["[DNT] Phase Visuals"] = {
1262657,
},
["Mordidão que Dá Gosto"] = {
1262658,
},
["Batida Supressora"] = {
1262660,
1262661,
},
["Texto RP de Fissura do Caos"] = {
1262666,
},
["Avatar de Yu'lon"] = {
1262667,
},
["[DNT] Check Auras for Kill Credit"] = {
1262671,
1320865,
},
["Sabedoria Corrente"] = {
1262672,
1262682,
},
["[DNT] Set Housing Return Location"] = {
1262673,
},
["Indumentária: Induto de Bailarraiz Hara'ti"] = {
1262677,
},
["Indumentária: Traje de Guardirraiz Hara'ti"] = {
1262685,
},
["Ethereal Prisoners Target Arrow [DNT]"] = {
1262686,
},
["12.0 Delves - Fungarians03 - V01 - Spell Visual: Dizzy (Hufton)"] = {
1262687,
},
["Indumentária: Roupa de Batedor Hara'ti"] = {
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
["Indumentária: Armadura de Guardião Hara'ti"] = {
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
["Saraivada de Floraluz"] = {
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
["Totem Amaldiçoado"] = {
1262721,
},
["Indumentária: Traje Carmesim de Feiticeiro"] = {
1262725,
},
["[DNT] Domanaar Void Orb Channel"] = {
1262727,
},
["Indumentária: Traje Violeta de Feiticeiro"] = {
1262728,
},
["Indumentária: Traje Aquático de Feiticeiro"] = {
1262729,
},
["Indumentária: Traje Nevado de Feiticeiro"] = {
1262730,
},
["Alimentar - Sobreposição"] = {
1262731,
},
["Indumentária: Traje Ensolarado de Feiticeiro"] = {
1262732,
},
["Eco de Luz Erupcionante"] = {
1262736,
},
["Eco do Caos Erupcionante"] = {
1262737,
},
["Arathi Highlands Warlock Check (DNT)"] = {
1262741,
},
["Explosão Invernal"] = {
1262742,
1262745,
1262750,
1262772,
1262842,
1263119,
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
["Debandada dos Ancestrais"] = {
1262756,
},
["Fardo do Escondido"] = {
1262759,
1262771,
1263134,
},
["Salva de Barris"] = {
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
["Olho da Marca dos Magos"] = {
1262824,
},
["Portal Postal Seloz"] = {
1262825,
},
["[DNT] Defense Position Base"] = {
1262826,
},
["Console Estelar dos Aldor"] = {
1262828,
},
["Mesa de Trabalho do Boticário"] = {
1262829,
},
["[DNT] Steward Tees Up Teleport"] = {
1262831,
},
["Filhote Esmeralda"] = {
1262832,
},
["[DNT] Teleport Removal Aura - Cover"] = {
1262833,
},
["Cloroforme"] = {
1262834,
1262835,
1262838,
},
["Pináculo Espiral Dourado"] = {
1262837,
},
["[DNT] Inquisitive Bee - Self Spawn"] = {
1262839,
},
["Sanguidraco do Gladiador Galáctico"] = {
1262840,
},
["[DNT] Teleport Removal Aura - For Realz"] = {
1262841,
},
["Dualidade"] = {
1262843,
},
["Frio Derretido"] = {
1262844,
},
["Surra Espiritual"] = {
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
["Xô!!"] = {
1262849,
},
["Pilar Espiral do Trovão Lazúli"] = {
1262850,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Sparring (Hufton)"] = {
1262851,
},
["FX - Helpers - VoidSpire - 01 - Pool - Aura - EZ"] = {
1262852,
},
["Tinta Virulenta"] = {
1262855,
},
["Poção de Cura Potente"] = {
1262857,
},
["[DNT] Talking Head: Scenario C1 S2"] = {
1262864,
},
["Coletar Poste de Armação de Nazjatar"] = {
1262867,
},
["Coletar Anêmonas Espirituais"] = {
1262868,
},
["Coletar Bandeja de Sobremesas Elegante de Luaprata"] = {
1262869,
},
["Coletar Travessa de Festa do Canto Eterno"] = {
1262870,
},
["Coletar Estante de Livros Vazia do Andarilho das Lendas"] = {
1262871,
},
["Coletar Banheira de Orgrimmar"] = {
1262872,
},
["Essência de Carniça"] = {
1262873,
},
["Trincatraca V11"] = {
1262886,
},
["Feixe de Esporos"] = {
1262892,
},
["Stand Here Area Trigger Properties Visual [DNT]"] = {
1262893,
},
["Reabilitar Rabugento"] = {
1262898,
},
["Faca do Coureiro Forjada em Sol"] = {
1262899,
},
["Reabilitar F'lix"] = {
1262904,
},
["Faca de Esfolamento Forjada em Sol"] = {
1262905,
},
["Reabilitar T'omm"] = {
1262906,
},
["Reabilitar N'ala"] = {
1262907,
},
["Permanent Feign Death (Lightbloom, Dragonhawk) - COSMETIC AURA ONLY"] = {
1262909,
},
["Indumentária: Paramentos Corrompidos do Cruzado"] = {
1262915,
},
["Permanent Feign Death (Lightbloom, Lynx) - COSMETIC AURA ONLY"] = {
1262917,
},
["[Do not use][DNT][UX ONLY]Bubble of Reclamation"] = {
1262918,
},
["Picareta Forjada em Sol"] = {
1262919,
},
["[Do not use][DNT][UX ONLY]Tidepiercer's Rush"] = {
1262921,
},
["[DNT] Domanaar Tower - Shield Effects + Collision"] = {
1262922,
},
["Do, Filho de Filo"] = {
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
["Carregando Poder"] = {
1262940,
},
["Coletar Estandarte Mag'har de Terralém"] = {
1262944,
},
["Coletar Espantalho-chamariz para Arakkoas"] = {
1262945,
},
["Coletar Totem do Rei-gadanho"] = {
1262946,
},
["Coletar Pedestal de Projetor Holográfico Draeneico"] = {
1262947,
},
["Coletar Criocápsula da Bastilha da Tormenta"] = {
1262948,
},
["Coletar Tear da Fiandeira Draeneico"] = {
1262949,
},
["Coletar Transmissor Draeneico"] = {
1262950,
},
["Coletar Placa de Cristal"] = {
1262951,
},
["Coletar Mesa Redonda Draeneica Dourada"] = {
1262952,
},
["Coletar Estante de Livros dos Aldor"] = {
1262953,
},
["Coletar Arandela de Shattrath"] = {
1262954,
},
["Coletar Poste de Luz de Shattrath"] = {
1262955,
},
["Coletar Drapeado Grandioso dos Exilados"] = {
1262956,
},
["Coletar Banco de Dalaran Prateado"] = {
1262957,
},
["Coletar Poste de Dalaran"] = {
1262958,
},
["Reaparecimento do Confronto"] = {
1262959,
},
["Coletar Bolsa de Carteiro dos Guaxinantes"] = {
1262960,
},
["Coletar Estandarte de Dalaran Dourado"] = {
1262963,
},
["Coletar Estante de Livros do Erudito de Dalaran"] = {
1262964,
},
["Coletar Lustre Solar do Kirin Tor"] = {
1262965,
},
["Coletar Caixote do Kirin Tor"] = {
1262966,
},
["Coletar Placa de Rua de Dalaran"] = {
1262968,
},
["Coletar Mesa de Vidro do Kirin Tor"] = {
1262969,
},
["Coletar Orbe de Sangue dos San'layn"] = {
1262970,
},
["Coletar Recipiente de Peste da Coroa de Gelo"] = {
1262971,
},
["Coletar Kit do Alquimista Pandarênico"] = {
1262976,
},
["Coletar Banco Halaa"] = {
1262977,
},
["Coletar Broca de Raios Mogu Reconstruída"] = {
1262979,
},
["Loa da Guerra"] = {
1262986,
},
["Coletar Barril de Madeira Flutuante"] = {
1262991,
},
["Coletar Cabana de Madeira Flutuante do Murloc"] = {
1262992,
},
["Coletar Pilha de Sucata de Madeira Flutuante"] = {
1262993,
},
["Coletar Padrão Conquiescama"] = {
1262994,
},
["Coletar Sinos de Vento do Murloc"] = {
1262995,
},
["Pulso Purulento"] = {
1262997,
1263000,
},
["Runa do Fogo Incontido"] = {
1263002,
1279599,
1286970,
},
["Coletar Estantes de Exibição de Dalaran"] = {
1263006,
},
["Coletar Pilar Detector de Falhas Falho"] = {
1263007,
},
["Coletar Martelo Automático de Dalaran"] = {
1263008,
},
["Coletar Sortimento do Joalheiro de Suramar"] = {
1263009,
},
["Coletar Bolsa de Escamas de Naga"] = {
1263010,
},
["Coletar Prêmio Eterno de Azshara"] = {
1263011,
},
["Coletar Braseiro Azsharano"] = {
1263012,
},
["Coletar Cadeira da Alma Aspirante"] = {
1263013,
},
["Coletar Poste de Luz de Ardena"] = {
1263014,
},
["Coletar Caixote Maldraxxi"] = {
1263015,
},
["Coletar Tomo de Rituais Maldraxxi"] = {
1263016,
},
["Coletar Barril de Ânima Kyriano"] = {
1263017,
},
["Coletar Santuário dos Feérios Noturnos Oco"] = {
1263018,
},
["Coletar Mesa Ritualística do Corretor"] = {
1263019,
},
["Coletar Cestas Pendentes de Ardena"] = {
1263020,
},
["Coletar Caixote de Armazenamento de Revendreth Grande"] = {
1263021,
},
["Coletar Tapete de Couro Costurado de Margrave"] = {
1263022,
},
["Coletar Estante de Livros do Cartel Ta"] = {
1263025,
},
["Mover-se Rápido"] = {
1263027,
},
["Dummy - Active [DNT]"] = {
1263028,
1263967,
},
["Coletar Caixote de Captura do Cartel Xy"] = {
1263029,
},
["Indumentária: Paramentos do Crepúsculo do Cruzado"] = {
1263030,
},
["Coletar Fonte do Baluarte de Tyr Titânica"] = {
1263035,
},
["Coletar Cadeira do Escavador Kobold"] = {
1263037,
},
["Coletar Trio de Vela Kobold"] = {
1263038,
},
["Coletar Carroça Kobold"] = {
1263039,
},
["Coletar Toldo de Madeira Adornado com Velas"] = {
1263040,
},
["Coletar Cavalete de Velas do Mestre da Cera"] = {
1263042,
},
["Indumentária: Paramentos Vingativos do Cruzado"] = {
1263043,
},
["[DNT] Prop: IsFood"] = {
1263069,
},
["[DNT] Event Boundary - Safe"] = {
1263075,
},
["Açoitadeira Desenraizada"] = {
1263077,
1263087,
},
["Malevolince Irritado"] = {
1263081,
},
["Ativar/Desativar Achar Lenha"] = {
1263084,
},
["Coletar Totem do Penhasco do Trovão"] = {
1263085,
},
["Coletar Ídolo Entalhado de Halazzi, Loa da Caçada"] = {
1263088,
},
["Cancelar Sumir e Reaparecer (Com Som)"] = {
1263091,
},
["[DNT] Void Orb - Ground Effect - FX (JTL)"] = {
1263097,
},
["Açoitamento de Floraluz"] = {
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
["Coletar Estátua Gnômica do Jardim Verdejante"] = {
1263112,
},
["[DNT] Clear Quest Test"] = {
1263116,
},
["Random Conversation (DNT)"] = {
1263117,
},
["Disseminar a Verdade"] = {
1263118,
},
["Morte Seivosa"] = {
1263121,
},
["Coletar Estandarte do Horizonte do Kirin Tor"] = {
1263122,
},
["Coletar Jaula de Açovil Pendente"] = {
1263123,
},
["Coletar Cavalete do Pescador de Vento Cortante Esparso"] = {
1263124,
},
["Coletar Varal Guilneano"] = {
1263125,
},
["Coletar Rede de Pesca Pandarênica"] = {
1263126,
},
["Coletar Elekk de Pelúcia Estimado"] = {
1263127,
},
["Coletar Pipa de Águia Chifre Celeste Voadora"] = {
1263128,
},
["Coletar Plataforma Dimensional K'areshi"] = {
1263132,
},
["Coletar Cavalete do Pescador de Vento Cortante"] = {
1263133,
},
["[DNT] Inquisitive Fly Swarm - Self Spawn"] = {
1263139,
},
["Indumentária: Paramentos Piedosos do Cruzado"] = {
1263140,
},
["Coletar Braseiro Naakroano"] = {
1263150,
},
["Coletar Pilar de Coleção da Guarda Sombria"] = {
1263151,
},
["Coletar Portal do Protetorado K'areshi"] = {
1263152,
},
["Coletar Sifão de Energia da Guarda Sombria"] = {
1263153,
},
["[DNT] Void Bait Blocker Aura"] = {
1263233,
},
["Fonte do Baluarte de Tyr Titânica"] = {
1263237,
},
["Poste de Luz de Ardena"] = {
1263238,
},
["Barril de Ânima Kyriano"] = {
1263239,
},
["Caixote de Captura do Cartel Xy"] = {
1263240,
},
["Mesa Ritualística do Corretor"] = {
1263241,
},
["Pulsar de Tambores"] = {
1263242,
1263279,
1263283,
1263314,
1263340,
},
["Estante de Livros do Cartel Ta"] = {
1263243,
},
["Coração do Boi"] = {
1263245,
},
["Embarcando"] = {
1263246,
},
["Cestas Pendentes de Ardena"] = {
1263247,
},
["[DNT] Void Bait Extra Button"] = {
1263248,
},
["Abrasamento Astral"] = {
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
["Vanguarda - Sobreposição de Nome da Hoste Devoradora"] = {
1263267,
},
["[DNT] summon candy - Periodic"] = {
1263268,
},
["[DNT] Vanguard Cosmetic Phase"] = {
1263270,
},
["Pirando na Barbatana"] = {
1263271,
1263275,
1263281,
},
["Cadeira da Alma Aspirante"] = {
1263272,
},
["Moradia"] = {
1263273,
},
["[DNT] Spore Stalker Cosmetics"] = {
1263274,
},
["Convocar Martelo da Tempestade"] = {
1263276,
},
["Caixote de Armazenamento de Revendreth Grande"] = {
1263278,
},
["Tomo de Rituais Maldraxxi"] = {
1263285,
},
["Indumentária: Wendigo Lanoso"] = {
1263286,
},
["Inspiração Esperançosa"] = {
1263287,
},
["Santuário dos Feérios Noturnos Oco"] = {
1263293,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Force Choke and Strangle (Hufton)"] = {
1263294,
},
["[DNT] Spawn Check: Population"] = {
1263295,
},
["[DNT] Murloc Wave"] = {
1263301,
},
["[DNT] Decorating - Disable All the Things - Decor Editor"] = {
1263303,
},
["Defesa Fortalecida"] = {
1263306,
},
["Tapete de Couro Costurado de Margrave"] = {
1263308,
},
["[DNT]Energy Aura"] = {
1263311,
},
["Caixote Maldraxxi"] = {
1263313,
},
["Segurando Arma"] = {
1263315,
},
["[DNT] Decorating - Disable All the Things - Room Editor"] = {
1263316,
},
["O Vento Desperto"] = {
1263318,
},
["Martelo Automático de Dalaran"] = {
1263319,
},
["Pilar Detector de Falhas Falho"] = {
1263338,
},
["[DNT] Oubliette Cosmetic"] = {
1263341,
},
["Estantes de Exibição de Dalaran"] = {
1263344,
},
["Sortimento do Joalheiro de Suramar"] = {
1263351,
},
["AI Brain - Twilights Blade - NPCs Interact - Ad on Aura: ChannelCastOmni and Birth (Hufton)"] = {
1263354,
},
["Execução Iminente"] = {
1263357,
},
["Act 1 - Q05 - Portal to K'aresh [DNT]"] = {
1263359,
},
["Elekk de Pelúcia Estimado"] = {
1263360,
},
["[DNT]Add Speed Bump"] = {
1263362,
},
["Chamas Ascendentes"] = {
1263363,
},
["Act 1 - Q05 - Portal to K'aresh - Cast After Teleport [DNT]"] = {
1263366,
},
["3 Caos"] = {
1263367,
},
["2 Caos"] = {
1263368,
},
["Predador Pelo-rútilo Pata do Céu"] = {
1263369,
},
["1 Caos"] = {
1263370,
},
["0 Caos"] = {
1263371,
},
["Hiding Things (DNT)"] = {
1263379,
1282318,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Estrelas Ascendentes"] = {
1263382,
1263401,
},
["Esfolasa Cria das Trevas"] = {
1263384,
},
["Lupino Carmesim"] = {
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
["Batida Gosmenta"] = {
1263399,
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
["Gravidade Zero"] = {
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
["Microssingularidade"] = {
1263427,
},
["[DNT] Equip Random Hammers"] = {
1263429,
},
["[DNT] Teleport to Teleport Return"] = {
1263439,
},
["Arrebentar e Bater"] = {
1263444,
},
["Infusão da Aparição-crepuscular"] = {
1263446,
1263447,
},
["Gancho Gravitacional"] = {
1263451,
},
["Coletar Patuá de Ossos Enlaçados Simples"] = {
1263452,
},
["Coletar Amuleto Tribal do Vento"] = {
1263453,
},
["Coletar Amuleto do Sonhador Amani"] = {
1263454,
},
["Coletar Amuleto de Corda Fina"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Coletar Anel Trólico Purificado"] = {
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
["Coletar Pinhão Amani Ardente"] = {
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
["[DNT] Toss Weapon - Impact on Guards"] = {
1263479,
},
["Coletar Raptor de Pelúcia Estimado"] = {
1263485,
},
["Coletar Estandarte do Diplomata Zangareia"] = {
1263486,
},
["Coletar Totem do Sábio das Marés"] = {
1263487,
},
["Coletar Bastão do Encantador Drusto"] = {
1263488,
},
["Coletar Almofada Enrolada do Aspirante Kyriano"] = {
1263489,
},
["Queimando com Pé Quente"] = {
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
["Coletar Barril de Madeira Reforçado"] = {
1263497,
},
["Coletar Barril de Madeira Reforçado Vazio"] = {
1263498,
},
["Coletar Cadeira Fúngica do Jardim Verdejante"] = {
1263499,
},
["Coletar Janela de Flor da Primavera"] = {
1263500,
},
["Coletar Gazebo de Flor da Primavera"] = {
1263501,
},
["Coletar Cama de Madeira Refinada"] = {
1263502,
},
["[DNT]Energy Controller"] = {
1263504,
},
["Arremetida Fásica"] = {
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
["Bomba do Caos Energizada"] = {
1263507,
},
["Nova Umbral"] = {
1263508,
},
["Aura de Feixe"] = {
1263513,
1263515,
},
["Corte Sanguinolento"] = {
1263527,
},
["Força de Repulsão"] = {
1263533,
},
["Resquício do Caos"] = {
1263540,
1263541,
},
["Infusão do Caos Massiva"] = {
1263542,
},
["Kit do Alquimista Pandarênico"] = {
1263548,
},
["Broca de Raios Mogu Reconstruída"] = {
1263551,
},
["[DNT] Forgotten Oubliette - Interact, Increment PDE"] = {
1263552,
1263554,
1263555,
1263556,
1263607,
},
["Rede de Pesca Pandarênica"] = {
1263553,
},
["[DNT] Forgotten Oubliette - Missile"] = {
1263557,
},
["Orbe de Sangue dos San'layn"] = {
1263558,
},
["Recipiente de Peste da Coroa de Gelo"] = {
1263559,
},
["[DNT] Forgotten Oubliette - Feeding Time - Eating Aura"] = {
1263560,
},
["[DNT] Forgotten Oubliette - Feeding Time - Periodic Missile"] = {
1263561,
},
["Banco de Dalaran Prateado"] = {
1263562,
},
["Placa de Rua de Dalaran"] = {
1263564,
},
["[DNT] Forgotten Oubliette - Feeding Time - Final Meat Missiles"] = {
1263565,
},
["[DNT] Forgotten Oubliette - Feeding Time - Treasure Missile"] = {
1263567,
},
["Estante de Livros do Erudito de Dalaran"] = {
1263570,
},
["[DNT] Forgotten Oubliette - SendEvent + Blocker"] = {
1263571,
},
["Maldição de Transformação"] = {
1263573,
},
["Caixote do Kirin Tor"] = {
1263574,
},
["Poste de Dalaran"] = {
1263575,
},
["Mesa de Vidro do Kirin Tor"] = {
1263577,
},
["Player Action React (DNT)"] = {
1263578,
1265011,
},
["Estilhaço de Geada"] = {
1263580,
1263585,
1263588,
1263590,
},
["Crescimento Luminoso"] = {
1263581,
1263638,
1263645,
1263662,
1277293,
},
["OnGhost Handler (Harpooned Cosmetic!) [DNT]"] = {
1263584,
},
["Vulto Etéreo"] = {
1263589,
},
["Paulada Propulsora"] = {
1263591,
},
["Detonação de Geada"] = {
1263597,
},
["Segurando uma Pena"] = {
1263599,
},
["Submeter-se ao Caos"] = {
1263601,
1263615,
1284095,
1284096,
},
["Justa no Tranco"] = {
1263603,
},
["Lustre Solar do Kirin Tor"] = {
1263605,
},
["Cosmetic Luminbulb [DNT]"] = {
1263608,
},
["Bolsa de Carteiro dos Guaxinantes"] = {
1263613,
},
["Inversão Necromântica"] = {
1263616,
},
["[DNT]Cynosure Bubble"] = {
1263618,
},
["Ritual de Cerco Entrópico"] = {
1263619,
},
["Estandarte de Dalaran Dourado"] = {
1263620,
},
["Compelir Almas"] = {
1263621,
},
["Cosmose"] = {
1263623,
1263626,
1263821,
},
["Fissura do Oblívio"] = {
1263625,
1282133,
1282134,
1282135,
1282136,
},
["Estandarte do Horizonte do Kirin Tor"] = {
1263627,
},
["Flóreo Jorrante"] = {
1263628,
1271385,
},
["Tapete da Aldeia Narache"] = {
1263633,
},
["Falcostruz Espectral"] = {
1263635,
},
["Golfar Esporos"] = {
1263636,
1263637,
1263639,
1263642,
},
["Criocápsula da Bastilha da Tormenta"] = {
1263643,
},
["Semente da Esperança Resplandecente"] = {
1263644,
1263652,
1285918,
},
["Semente Suavemente Reluzente"] = {
1263648,
},
["Na Realidade"] = {
1263649,
},
["Pedestal de Projetor Holográfico Draeneico"] = {
1263654,
},
["Housing Reaction Debug - Show Table - (STM)"] = {
1263655,
},
["Predador Furtivo"] = {
1263657,
1263658,
1263660,
},
["Housing Reaction Debug - Erase Table"] = {
1263659,
},
["Transmissor Draeneico"] = {
1263663,
},
["Indumentária: Herança da Ilha Errante"] = {
1263665,
1263719,
1272412,
},
["Summon Students [DNT]"] = {
1263668,
1263672,
},
["Drapeado Grandioso dos Exilados"] = {
1263669,
},
["Punição do Senhor do Flagelo"] = {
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
["Esporos de Luz"] = {
1263680,
},
["[DNT] Mirror Player"] = {
1263681,
},
["[DNT] Sniper Rifle Vehicle - Maintain Summon"] = {
1263684,
},
["Cinzel"] = {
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
["Tear da Fiandeira Draeneico"] = {
1263692,
},
["Escolhendo Lápide"] = {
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
["Quebra Fissurante"] = {
1263710,
},
["Cutscene ZQI - Cleanup [DNT]"] = {
1263712,
},
["Cutscene ZQI - Play [DNT]"] = {
1263713,
},
["Floração da Esperança Resplandecente "] = {
1263715,
},
["Hino Dissonante"] = {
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
["Coletar Macieira Outonal de Elwynn"] = {
1263736,
},
["Coletar Macieira Outonal do Marco do Fundador"] = {
1263737,
},
["Vassoura de Luaprata"] = {
1263739,
},
["[DNT] Create Silvermoon Broom"] = {
1263740,
},
["Start Conversation if Condition is True[DNT]"] = {
1263742,
1263758,
},
["Briga Desarmada"] = {
1263745,
},
["Enxame Radiante"] = {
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
["Domínio da Morte"] = {
1263756,
1263763,
1263764,
1263766,
},
["Tranca do Caos"] = {
1263760,
},
["[DNT] Seeker Statue Cosmetic - Talk 01"] = {
1263761,
},
["Portão Fantasma"] = {
1263765,
1263846,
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
["Estouro Sanguinário"] = {
1263781,
1263786,
1263789,
},
["Caminhar para a Luz"] = {
1263782,
1263963,
},
["Eco Sagrado"] = {
1263783,
1263785,
1266724,
},
["Reluzir Infinito"] = {
1263787,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5]"] = {
1263790,
},
["Comunidade"] = {
1263791,
},
["Coletar Pagaia do Rio Vento Cortante"] = {
1263792,
},
["Coletar Tapete Costurado Adornado com Presas"] = {
1263793,
},
["Coletar Tapete Costurado Pequeno"] = {
1263794,
},
["Coletar Segmento de Cano Etéreo"] = {
1263795,
},
["Coletar Segmento de Cano Etéreo Anguloso"] = {
1263796,
},
["Coletar Segmento de Cano Etéreo Longo"] = {
1263797,
},
["Coletar Segmento de Cano Etéreo de Canto"] = {
1263798,
},
["Coletar Banheira de Madeira Vazia"] = {
1263799,
},
["Rapidez de Luz"] = {
1263800,
1263801,
1263802,
1263803,
1263804,
1263805,
},
["Estante de Livros dos Aldor"] = {
1263810,
},
["Mesa Redonda Draeneica Dourada"] = {
1263811,
},
["Banco Halaa"] = {
1263812,
},
["Placa de Cristal"] = {
1263813,
},
["Totem do Rei-gadanho"] = {
1263814,
},
["Poste de Luz de Shattrath"] = {
1263815,
},
["Arandela de Shattrath"] = {
1263817,
},
["Espantalho-chamariz para Arakkoas"] = {
1263818,
},
["Estandarte Mag'har de Terralém"] = {
1263819,
},
["Talho Oculto"] = {
1263827,
1263840,
1263884,
1263885,
1263890,
1271863,
},
["Dano Cristalino"] = {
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
["Indumentária: Magitrama Cinza-carvão Elaborada"] = {
1263852,
},
["Almofada Enrolada do Aspirante Kyriano"] = {
1263853,
},
["Indumentária: Magitrama Lavanda Elaborada"] = {
1263854,
},
["Indumentária: Magitrama Rubi Elaborada"] = {
1263856,
},
["Indumentária: Magitrama Dourada Elaborada"] = {
1263857,
},
["Raptor de Pelúcia Estimado"] = {
1263858,
},
["Estandarte do Diplomata Zangareia"] = {
1263859,
},
["Totem do Sábio das Marés"] = {
1263870,
},
["Bastão do Encantador Drusto"] = {
1263877,
},
["Alcaeste"] = {
1263882,
},
["Saudade Desolada"] = {
1263897,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Missiles to boss"] = {
1263899,
},
["Corte Oculto"] = {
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
["Dardejante Lunar"] = {
1263911,
},
["[dnt] Channel: Capture Arcane"] = {
1263914,
},
["[DNT] Chloroceros Bud"] = {
1263915,
},
["Rastejante Gélido"] = {
1263916,
},
["Braçadeiras do Demonarca"] = {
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
["Nascido à Luz do Sol"] = {
1263920,
1264050,
},
["Coletar Pendente Glorioso de Rukhmar"] = {
1263925,
},
["Coletar Escritos de Reshad, o Pária"] = {
1263926,
},
["Coletar Pergaminho do Seguidor"] = {
1263927,
},
["Coletar Ferramentas de Alquimia Arakkoanas"] = {
1263928,
},
["Coletar Mesa Circular de Beira-céu"] = {
1263929,
},
["Coletar Prateleira da Biblioteca Arakkoana Alta"] = {
1263930,
},
["Coletar Prateleira do Alquimista Arakkoana Alta"] = {
1263931,
},
["Coletar Prateleira Arakkoana Alta"] = {
1263932,
},
["Coletar Estátua \"Glória da Ascensão de Rukhmar\""] = {
1263933,
},
["Armamentos Vis"] = {
1263935,
1263938,
},
["Coletar Olho Incorrupto de Terokk"] = {
1263936,
},
["Anseio do Predador Furtivo"] = {
1263939,
},
["Rapidez Infernal"] = {
1263941,
},
["Xô..."] = {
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
["Predador à Espreita"] = {
1263962,
},
["Fervor do Caos Portátil"] = {
1263966,
},
["Carregando Tocha"] = {
1263972,
},
["Colocar Janela Casa & Casco no Armazenamento"] = {
1263973,
},
["Coletar Segmento de Cano Etéreo de Canto Exposto"] = {
1263974,
},
["Coletar Segmento de Cano Etéreo Longo Exposto"] = {
1263975,
},
["Near Key [DNT]"] = {
1263976,
},
["[DNT] Cheese Platter NOT USED"] = {
1263981,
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
["Indumentária: Traje de Prata da Guarda do Sul"] = {
1264004,
},
["Evocar Olho de Gul'dan"] = {
1264006,
},
["Player Faction React (DNT)"] = {
1264007,
},
["Esperança Florescente"] = {
1264008,
1264012,
},
["Indumentária: Traje de Ouro da Guarda do Sul"] = {
1264009,
},
["Entrar no Modo História do Raide na Marcha em Quel'Danas"] = {
1264010,
},
["Indumentária: Traje de Cobre da Guarda do Sul"] = {
1264011,
},
["Indumentária: Traje de Ferro da Guarda do Sul"] = {
1264013,
},
["Ressentimento Infernal"] = {
1264017,
1277151,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Hold Blood Elf Crate [DNT]"] = {
1264020,
},
["Coletar Banco de Madeira Acolchoado"] = {
1264021,
},
["Coletar Caixote de Madeira Robusto"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["Luz Derradeira"] = {
1264024,
1305425,
1305427,
1308834,
1311977,
1317724,
},
["Cauterizar Toxinas"] = {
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
["Coletar Segmento de Cano Etéreo de Junção Exposto"] = {
1264045,
},
["Coletar Segmento de Cano Etéreo de Canto Reforçado"] = {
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
["Presente das Lendas"] = {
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
["Aparições do Caos"] = {
1264096,
1264104,
1264107,
},
["Fonte Dourada"] = {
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
["Mandíbulas Atormentadoras"] = {
1264105,
1264109,
},
["Escudo Vil Potencializado"] = {
1264114,
},
["Fonte Dourada (Média)"] = {
1264117,
1264145,
},
["Comenda da Expedição Escama de Dragão"] = {
1264120,
},
["Comenda dos Centauros Maruuk"] = {
1264121,
},
["Comenda dos Morsanos de Iskaara"] = {
1264122,
},
["Comenda do Acordo de Valdrakken"] = {
1264123,
},
["Comenda dos Farins de Argília"] = {
1264125,
},
["Comenda dos Guardiões do Sonho"] = {
1264127,
},
["Recuperação Entocada"] = {
1264131,
},
["Gorja de Cascalho"] = {
1264135,
},
["Chamas Céleres"] = {
1264138,
},
["Bombardeio Xistoso"] = {
1264139,
1264142,
1264155,
1264160,
},
["Casca de Ovo Eterna"] = {
1264144,
},
["I Can Do This All Day [NYI]"] = {
1264149,
},
["Aceleração Renascida"] = {
1264150,
},
["Fonte Dourada (Grande)"] = {
1264152,
1264154,
},
["[DNT] Vale of Secrets Visionstone"] = {
1264153,
1264213,
},
["Resiliência Sombria"] = {
1264164,
},
["Mandíbulas Tóxicas"] = {
1264168,
},
["[DNT] Light Effects Aura"] = {
1264170,
},
["Auxílio de Nalorakk"] = {
1264172,
1266516,
1266571,
1266572,
1266573,
1266574,
1290025,
},
["Caneca I.M.P."] = {
1264174,
},
["Aparição do Caos"] = {
1264175,
1264176,
},
["Orbe Cosmético"] = {
1264178,
1264179,
},
["Roendo um Osso"] = {
1264180,
},
["Caos Adormecido"] = {
1264181,
},
["Seta Expositora"] = {
1264182,
},
["Portal para a Costa Partida"] = {
1264183,
},
["Cria de Vyranoth"] = {
1264184,
},
["Escuridão Agrilhoante"] = {
1264187,
},
["Cognição Gnômica"] = {
1264189,
},
["Vínculo Necrótico"] = {
1264192,
1264193,
},
["Coletar Segmento de Cano Etéreo Anguloso Exposto"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Coletar Fonte Fúngica do Jardim Verdejante"] = {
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
["[DNT] Verdant Sepulcher Visionstone"] = {
1264219,
},
["Mordida Sifonante"] = {
1264222,
},
["Começar Desaparecimento"] = {
1264224,
},
["Alcance Mortal"] = {
1264235,
},
["Percival"] = {
1264236,
},
["[DNT] I'm a Cradenza"] = {
1264239,
},
["Proteção Sobrenatural"] = {
1264240,
1284604,
1324100,
},
["Alfa Saindo"] = {
1264242,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_StoneAltar01.m2"] = {
1264245,
},
["[DNT]Shadow Orb Stalker Visual"] = {
1264247,
},
["Ondas Umbráticas"] = {
1264250,
1264257,
},
["[DNT] Spawn Fish Waves"] = {
1264254,
},
["Vultos de Krick"] = {
1264259,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger A (Hufton)"] = {
1264260,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger B (Hufton)"] = {
1264262,
},
["Atirar Cadeira"] = {
1264263,
1264310,
1264315,
1264320,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger E (Hufton)"] = {
1264268,
},
["Legado da Mãe da Vida"] = {
1264269,
},
["[DNT] Purchase"] = {
1264271,
},
["Paraquedas do Saltador de Cogumelos"] = {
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
["Portão do Abismo"] = {
1264286,
1264288,
1277359,
},
["Pancada Pestilenta"] = {
1264287,
},
["Convocadáver"] = {
1264289,
},
["Domínio de Argus"] = {
1264292,
1276163,
1276166,
1276190,
1276222,
1276318,
},
["Presente de Chapéu-opalino"] = {
1264294,
},
["Bênção Modesta da Astuta"] = {
1264302,
},
["Rejuvenescimento do Chapéu-opalino"] = {
1264305,
},
["Bombing Run Complete: Vehicle Exit [DNT]"] = {
1264312,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Voto de Vingança da Capivara"] = {
1264314,
1292164,
},
["Exalação Profunda"] = {
1264321,
},
["Estouro de Sombra Gélida"] = {
1264327,
},
["Foco Devastador"] = {
1264330,
1277983,
},
["[DNT] Cosmetic Aura - Eagle Gylph (Green)"] = {
1264331,
},
["Expulsão Pestilenta"] = {
1264336,
},
["Rapidez Empírea"] = {
1264337,
},
["Lacaio Obscuro"] = {
1264345,
},
["Micélio Ameaçador"] = {
1264346,
},
["Glóbulos Pestilentos"] = {
1264347,
1264349,
1264352,
1264459,
1264460,
1264461,
},
["Indumentária: Paramentos Elegantes do Cavaleiro Sangrento"] = {
1264348,
},
["Indumentária: Paramentos Elegantes do Refúgio"] = {
1264350,
},
["Dança da Meia-noite"] = {
1264351,
1264405,
1264407,
1264506,
1264568,
},
["Clarão de Luciferina"] = {
1264354,
},
["[DNT] Cosmetic Aura - Bear Gylph (Green)"] = {
1264358,
},
["[DNT] Cosmetic Aura - Lynx Gylph (Green)"] = {
1264360,
},
["Mandíbula Infectada"] = {
1264361,
},
["[DNT] Cosmetic Aura - Dragonhawk Gylph (Green)"] = {
1264362,
},
["Pega Eles, Ick!"] = {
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
["Cinzas em Movimento"] = {
1264365,
},
["Esmorecimento"] = {
1264367,
1296733,
},
["Coletar Pote de Água de Marauvilhoso"] = {
1264368,
},
["Coletar Cama e Cobertor de Marauvilhoso"] = {
1264369,
},
["Coletar Cama de Marauvilhoso"] = {
1264370,
},
["Conceder Reputação"] = {
1264371,
},
["Espírito Pueril"] = {
1264373,
1264375,
1264410,
},
["Erupção Rasgacaos"] = {
1264374,
},
["Coletar Tapete de Pele de Lobo do Ódio"] = {
1264380,
},
["Coletar Baú do Mal Supremo"] = {
1264381,
},
["Coletar Conjunto de Xadrez de Santuário"] = {
1264382,
},
["Coletar Tabuleiro de Xadrez de Santuário"] = {
1264383,
},
["Coletar Bispo de Xadrez Preto de Santuário"] = {
1264384,
},
["Coletar Torre de Xadrez Preta de Santuário"] = {
1264385,
},
["Coletar Rainha de Xadrez Preta de Santuário"] = {
1264386,
},
["Coletar Peão de Xadrez Preto de Santuário"] = {
1264387,
},
["Coletar Cavalo de Xadrez Preto de Santuário"] = {
1264388,
},
["Coletar Rei de Xadrez Preto de Santuário"] = {
1264389,
},
["Coletar Bispo de Xadrez Branco de Santuário"] = {
1264390,
},
["Coletar Torre de Xadrez Branca de Santuário"] = {
1264391,
},
["Coletar Rainha de Xadrez Branca de Santuário"] = {
1264392,
},
["Coletar Peão de Xadrez Branco de Santuário"] = {
1264393,
},
["Coletar Cavalo de Xadrez Branco de Santuário"] = {
1264394,
},
["Coletar Rei de Xadrez Branco de Santuário"] = {
1264395,
},
["Coletar Saco de Pancadas da Guilda dos Brigões"] = {
1264396,
},
["Açoitamento Macabro"] = {
1264397,
},
["Bênção Comum da Astuta"] = {
1264399,
},
["Arsenal: Armas dos Hara'ti"] = {
1264403,
},
["Sifão Cósmico"] = {
1264404,
},
["Espírito Ancião"] = {
1264406,
1264408,
},
["Indumentária: Paramentos Elegantes do Magíster"] = {
1264409,
},
["Espírito Caçador"] = {
1264411,
},
["Indumentária: Paramentos Elegantes Furtados"] = {
1264412,
},
["Indumentária: Paramentos Elegantes do Andarilho"] = {
1264414,
},
["Indumentária: Ornamentos do Dignitário Andarilho"] = {
1264420,
},
["Indumentária: Ornamentos do Dignitário Magíster"] = {
1264421,
},
["Indumentária: Ornamentos do Dignitário Cavaleiro Sangrento"] = {
1264422,
},
["Indumentária: Ornamentos do Dignitário do Refúgio"] = {
1264423,
},
["Indumentária: Ornamentos do Dignitário Furtados"] = {
1264424,
},
["Indumentária: Vestuário da Socialite Furtado"] = {
1264428,
},
["Indumentária: Vestuário da Socialite Cavaleira Sangrenta"] = {
1264430,
},
["Indumentária: Vestuário da Socialite Magistra"] = {
1264432,
},
["Indumentária: Vestuário da Socialite Andarilha"] = {
1264433,
},
["Indumentária: Vestuário da Socialite do Refúgio"] = {
1264435,
},
["Caminhar na Visão"] = {
1264436,
},
["Gota de Ácido"] = {
1264443,
},
["Bênção Generosa da Astuta"] = {
1264444,
},
["Poção de Ação Desimpedida Maculada pelo Caos"] = {
1264446,
},
["Coletar Estrutura de Casa de Cachorro Marauvilhosa"] = {
1264448,
},
["Coletar Telhado Elwynn de Casa de Cachorro Marauvilhosa"] = {
1264449,
},
["Fixação Desengonçada"] = {
1264453,
1271797,
1280616,
1280618,
1280641,
},
["Pigmento Teca Quente"] = {
1264469,
1277207,
},
["[DNT] Severum Corpse Visual"] = {
1264470,
},
["Quase Esgotado"] = {
1264471,
},
["test (Hufton)"] = {
1264473,
},
["Finalizador de Foto"] = {
1264476,
1264477,
1264726,
},
["Gorja Mordaz"] = {
1264490,
1264491,
1264708,
1270395,
},
["Trocar Caçador"] = {
1264493,
},
["Sifão de Poder Caótico"] = {
1264495,
},
["Passando..."] = {
1264500,
1264624,
},
["Trocar Caçador (Raiz)"] = {
1264509,
},
["Câmara Escurinha de Cabeça"] = {
1264523,
},
["Capacete Antipedregulho"] = {
1264524,
},
["Carrega-pedras Reforçado"] = {
1264525,
},
["Tesourinhas Sin'dorei com Autoafiação"] = {
1264526,
},
["Vara com Molinete Sin'dorei"] = {
1264527,
},
["Supertorquês Gigagema"] = {
1264528,
},
["Multiferramenta de Sucateiro Turbo v9"] = {
1264529,
},
["Escadaria"] = {
1264534,
},
["Sobrecarregando..."] = {
1264537,
1264629,
},
["Terramoto"] = {
1264540,
},
["Peçonha Divina"] = {
1264541,
},
["Maintain Summon - Wankani [DNT]"] = {
1264546,
1264547,
},
["[DNT] Level Up Houses - Cover"] = {
1264549,
},
["Bastão de Mistura do Alquimista Dourado"] = {
1264550,
},
["Rolo de Macarrão Sin'dorei Dourado"] = {
1264551,
},
["Pena Sin'dorei Dourada"] = {
1264552,
},
["Chuva Rançosa"] = {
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
["Cinzas Descartadas"] = {
1264562,
1264563,
},
["Barreira de Energia"] = {
1264564,
1264590,
1264594,
1291278,
},
["Cinzas de Fênix"] = {
1264565,
},
["Receptáculo Andassol"] = {
1264567,
},
["Colocar Cristal Carregado de Aéter Ambiente no Armazenamento"] = {
1264573,
},
["Conditional Emote - Meditate [DNT]"] = {
1264577,
},
["Usar Ajoelhado"] = {
1264579,
},
["Usar - Apenas parte superior"] = {
1264580,
},
["Legends - Relic 07 - Ancient Visionstone - Dark Nights [DNT]"] = {
1264591,
},
["Barreira de Laser Sombrio"] = {
1264595,
},
["[DNT] Invisible Platform Nudge"] = {
1264596,
},
["[DNT] Platform Despawn Nudge Trigger"] = {
1264597,
},
["Reflexo Deslocado"] = {
1264603,
},
["Falcodrago Mirim"] = {
1264611,
},
["Chamado Silvestre"] = {
1264614,
1264618,
1264680,
},
["Manoplas de Sentinela Bofetadas & Sopapos"] = {
1264616,
1264620,
1264981,
},
["Bruno Brigão"] = {
1264621,
},
["Flag [DNT]"] = {
1264622,
},
["Escolhido da Deusa"] = {
1264633,
},
["Clonar"] = {
1264637,
1265070,
},
["Ego Deslocado"] = {
1264638,
1266108,
1278250,
},
["Bronco Balístico"] = {
1264643,
},
["Caixa de Ferramentas do Ferreiro Forjada em Sol"] = {
1264644,
},
["Jogo de Ferramentas do Coureiro Forjado em Sol"] = {
1264645,
},
["Conjunto de Agulhas Forjado em Sol"] = {
1264646,
},
["Amargolépido"] = {
1264648,
1264656,
1264982,
},
["Foice Forjada em Sol"] = {
1264651,
},
["[DNT] Twister Charge"] = {
1264654,
},
["Reativando Orbe"] = {
1264668,
1270251,
},
["Lançamento Reverso de Copiar Armas"] = {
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
["Golpe de Voracidade"] = {
1264687,
},
["Céu Descendente"] = {
1264688,
},
["Poção de Evanescimento do Caos"] = {
1264689,
},
["Pacto dos Ocos"] = {
1264690,
},
["Dádiva Natural"] = {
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
["Pigmento de Ferro Negro"] = {
1264712,
1265112,
},
["Pigmento Branco-osso"] = {
1264713,
},
["[DNT] Rescued Wankani Teleport in"] = {
1264714,
},
["Pigmento Violeta de Kirin Tor"] = {
1264715,
},
["Pigmento Verde-água do Vórtice"] = {
1264717,
},
["Garota (Mais) Esperta"] = {
1264718,
1264724,
1264978,
},
["Pigmento Azul-aliança"] = {
1264719,
},
["Pigmento Verde Vicejante"] = {
1264720,
},
["Pigmento Dourado"] = {
1264721,
1264760,
},
["Pigmento de Abóbora de Elwynn"] = {
1264722,
},
["Pigmento Vermelho de Ignídea"] = {
1264725,
},
["Petiscoso"] = {
1264733,
},
["Nascente da Tempestade"] = {
1264762,
},
["AI Brain - Devouring Host - Spell Visual: ChannelCastDirected (Hufton)"] = {
1264763,
},
["[DNT] Aggro LT"] = {
1264766,
},
["Mural Manchado"] = {
1264767,
},
["Dança da Dríade"] = {
1264776,
},
["Pedra Rúnica Antiga"] = {
1264779,
},
["Farpas Letais"] = {
1264781,
1264783,
},
["Mural Arruinado"] = {
1264784,
},
["Flag Tracking Quest - 93560"] = {
1264785,
},
["Mural Esquecido"] = {
1264786,
},
["Um Pergaminho Gasto"] = {
1264789,
},
["Mirada da Mantícora"] = {
1264792,
},
["Casco e Lâmina"] = {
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
["Coletar Saco Marrom de Papel"] = {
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
["Resgatando Ani"] = {
1264883,
1264884,
1264893,
},
["Pigmento Preto de Obsídio"] = {
1264885,
},
["Pigmento Cinza de Trommheim"] = {
1264886,
},
["Pigmento Cinza do Lírio Crepuscular"] = {
1264889,
},
["Pigmento Azul Zefirino"] = {
1264891,
},
["Pigmento Azul da Meia-noite"] = {
1264894,
},
["Pigmento Azul-marinho de Nazjatar"] = {
1264895,
},
["Segurar Brinquedo"] = {
1264896,
},
["Abraço do Infortúnio"] = {
1264897,
1264898,
1264900,
1264906,
1320933,
},
["Espírito da Mata"] = {
1264899,
1264905,
1264911,
},
["Chakram do Luar"] = {
1264902,
1264946,
1264949,
1266081,
1266082,
},
["Fio Radiante"] = {
1264903,
},
["Réquiem do Crepúsculo"] = {
1264904,
1266096,
},
["Voltar à Aldeia com Ani"] = {
1264908,
},
["Clonar (Evocar)"] = {
1264910,
},
["Pigmento de Bétula Básica"] = {
1264912,
1277205,
},
["Pigmento de Bétula do Planalto"] = {
1264913,
1277204,
},
["Pigmento Mármore Altaneiro"] = {
1264914,
},
["[DNT] Dead Scar Notes"] = {
1264915,
},
["Pigmento Marrom de Mesquite"] = {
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
["Pigmento de Lenhanegra"] = {
1264921,
1277215,
},
["[DNT]Void Gate"] = {
1264922,
},
["Pigmento de Umbra Pálida"] = {
1264924,
1277208,
},
["Prop Hunt - Tutorial Chair Demo 01"] = {
1264925,
},
["Pigmento de Mogno"] = {
1264926,
1277206,
},
["Pigmento de Lenhocórdis"] = {
1264928,
1277210,
},
["[DNT] House Purchased with Tocho"] = {
1264932,
},
["[DNT] House Purchased with Lyssabel"] = {
1264935,
},
["Pigmento Dourado Sombrio"] = {
1264936,
1265111,
},
["Pigmento Marrom Terrano"] = {
1264938,
},
["Pigmento Marrom de Couro de Kodo"] = {
1264940,
},
["Pigmento Cáqui de Vol'dun"] = {
1264942,
},
["Pigmento de Ferrugem da Vila Catraca"] = {
1264944,
},
["Pigmento Marrom dos Presamatos"] = {
1264945,
},
["Crescendo Cósmico"] = {
1264948,
},
["Pigmento de Raiz-telúrica"] = {
1264950,
},
["Pigmento Cobre"] = {
1264952,
1265114,
},
["Prop Hunt - Tutorial Chair Demo 02"] = {
1264953,
},
["Pigmento Bronze"] = {
1264954,
1265115,
},
["Pigmento Areia de Kalimdor"] = {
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
["Comando Resplandecente"] = {
1264966,
1264969,
},
["Presença Velada"] = {
1264974,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard"] = {
1264977,
},
["Portão de Bagata"] = {
1264979,
1264983,
1264984,
1264986,
1265316,
1265333,
1265335,
1265339,
},
["Miasma Fenecente"] = {
1264987,
1264989,
},
["Predador Pelo-rútilo Pata de Neve"] = {
1264988,
},
["Faca Esfoladora"] = {
1264990,
1265591,
},
["Engenhosidade"] = {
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
["Desenvoltura"] = {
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
["Marra do Artífice"] = {
1264998,
1265812,
},
["Finesse"] = {
1265000,
1265720,
1265722,
1265723,
},
["Multicriação"] = {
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
["Perícia"] = {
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
["Passo-relâmpago"] = {
1265008,
},
["Prop Hunt - Tutorial - Become a Chair 02"] = {
1265010,
},
["Ferida Explosiva"] = {
1265012,
},
["Preparação do Interstício 02"] = {
1265017,
},
["Hino Cósmico"] = {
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
["Coletar Couros de Vento Cortante Enrolados"] = {
1265031,
},
["Coletar Cordas de Vento Cortante Pendentes Baixas"] = {
1265032,
},
["Coletar Cordas de Vento Cortante Pendentes Nodosas"] = {
1265033,
},
["Coletar Cordas de Vento Cortante Pendentes com Presas"] = {
1265034,
},
["Coletar Cordas de Vento Cortante Pendentes Simples"] = {
1265035,
},
["Coletar Cordas de Vento Cortante Pendentes Adornadas"] = {
1265036,
},
["Coletar Cordas de Vento Cortante Pendentes Levemente Adornadas"] = {
1265037,
},
["Afiado como Navalha"] = {
1265052,
},
["Pigmento de Garraférrea"] = {
1265077,
1265113,
},
["Pigmento Verde Sálvia-prata"] = {
1265078,
},
["Pigmento Verde Un'Goro"] = {
1265079,
},
["Pigmento Verde de Vadeoso"] = {
1265080,
},
["Pigmento Verde Musgo-lúgubre"] = {
1265081,
},
["Pigmento Verde da Serra Gris"] = {
1265082,
},
["Pigmento Fúcsia de Eternévoa"] = {
1265084,
},
["Pigmento Violeta do Caos"] = {
1265085,
},
["Pigmento Lilás de Noturcanto"] = {
1265086,
},
["Pigmento de Vinho Arcano"] = {
1265087,
},
["Pigmento de Ametista de Lunamora"] = {
1265088,
},
["Pigmento de Ameixa dos Renegados"] = {
1265089,
},
["Pigmento Vermelho-horda"] = {
1265091,
},
["Pigmento Rosa Guilneano"] = {
1265092,
1265121,
},
["Pigmento Vermelho-escuro de Magi-real"] = {
1265093,
1265122,
},
["Pigmento de Nogueira das Terras Agrestes"] = {
1265094,
},
["Pigmento Vermelho da Papoula-da-chuva"] = {
1265097,
},
["Pigmento de Sonho Esmeráldico"] = {
1265098,
},
["Pigmento de Tempestaço"] = {
1265099,
1265116,
},
["Pigmento de Aço Kultireno"] = {
1265100,
1265117,
},
["Pigmento Verde-água do Sábio das Marés"] = {
1265101,
},
["Pigmento de Pinho"] = {
1265102,
1277200,
},
["Pigmento Castanho de Carvalho-santo"] = {
1265103,
1277201,
},
["Pigmento Dourado Zandalari"] = {
1265104,
1265119,
},
["Pigmento Latão"] = {
1265105,
1265120,
},
["Pigmento Amarelo Zangareia"] = {
1265106,
},
["Pigmento Amarelo de Ervassol"] = {
1265107,
},
["[DNT] Decimus Flight Transform"] = {
1265108,
1265110,
},
["Pigmento Dourado da Savana"] = {
1265109,
},
["[DNT] Shadow Smoke Eyes"] = {
1265118,
},
["Decifrando Sabedoria Sombria"] = {
1265125,
1267053,
1267061,
},
["Ramo de Essência Viçoso"] = {
1265127,
},
["Manda Mais Uma"] = {
1265129,
1265138,
1265141,
},
["Lince de Batalha"] = {
1265130,
1265134,
},
["Asa de Vaelgor"] = {
1265131,
1265139,
1265143,
1265146,
1280434,
},
["Velocidade Vertida"] = {
1265132,
},
["Barril Vazio"] = {
1265133,
1265307,
1265351,
},
["Sorvo Absorvido"] = {
1265135,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Door Interact (Hufton)"] = {
1265136,
},
["Visitar Casa"] = {
1265142,
1271410,
1271411,
1271640,
},
["Ani Mounts Lynx [DNT]"] = {
1265149,
},
["Carga de Sol"] = {
1265151,
1265155,
1265163,
1265172,
1265192,
1265262,
1265292,
},
["Decifrar Sabedoria Sombria"] = {
1265158,
1267051,
1267052,
1267062,
},
["Montar em Lince"] = {
1265226,
},
["Chifre Cinzento do Guardião Caído"] = {
1265309,
1265311,
1265312,
1265313,
},
["Estouro Cegante"] = {
1265317,
1265320,
},
["[DNT] Cosmetic Stun"] = {
1265318,
},
["Estado da Centelha Nuclear"] = {
1265321,
1265322,
1265324,
},
["Lamaçal de Desespero"] = {
1265325,
1265369,
},
["Espinhos Florescentes"] = {
1265326,
},
["Aura Profanada"] = {
1265327,
},
["[DNT] Cosmetic - Holding Drumstick"] = {
1265328,
},
["Lamaçal Profanado"] = {
1265329,
},
["Sopro de Halazzi"] = {
1265330,
},
["Escudo da Árvore Guardiã"] = {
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
["Retaliação da Árvore Guardiã"] = {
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
["Lança de Russula"] = {
1265347,
},
["[DNT] Mages Arrive Vignette"] = {
1265348,
1265350,
},
["Inquestionavelmente Forte"] = {
1265353,
},
["Sorve-raiva"] = {
1265356,
1265403,
},
["Ruína Descontrolada"] = {
1265357,
1299944,
},
["Matar ou Morrer"] = {
1265361,
1265598,
1265600,
1265641,
1265645,
1265646,
},
["Rugido Sombrio"] = {
1265362,
},
["[DNT] Cosmetic - Rummaging Through Objects"] = {
1265366,
1265367,
},
["Lamaçal Consagrado"] = {
1265370,
},
["Aura Consagrada"] = {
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
["Flagelo Ígneo"] = {
1265378,
},
["Entrada de Energia"] = {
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
["Bagateando"] = {
1265382,
},
["Renitente"] = {
1265385,
1265386,
1265387,
1298870,
},
["Rapinante Pequenino"] = {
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
["Nota do Desespero"] = {
1265418,
1265420,
1265469,
1265584,
},
["Notas do Desespero"] = {
1265419,
},
["Réquiem do Desespero"] = {
1265421,
1265422,
1265424,
1265997,
1266638,
},
["Amplificar"] = {
1265423,
},
["Feixe Dissonante"] = {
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
["Veículo Catalogador"] = {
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
["Arremessar Fragmento de Pedra do Juramento"] = {
1265476,
},
["Fúria de Halazzi"] = {
1265479,
1301600,
},
["[DNT] Talking Head: ZA Scenario C3 S1"] = {
1265480,
},
["Sede de Sangue da Natureza"] = {
1265481,
1265485,
},
["[DNT] Cancel Vehicle Aura"] = {
1265483,
},
["[DNT] Add \"Go Home\" Need"] = {
1265486,
},
["Esfolamento Espiritual"] = {
1265488,
1265495,
1265496,
1265501,
},
["[DNT] Add \"Close Up Shop\" need / advert"] = {
1265489,
},
["Pedra do Juramento Quicante"] = {
1265494,
},
["[DNT] Cosmetic - Ball & Chain (Inherit Alpha/Visuals)"] = {
1265498,
},
["[DNT] Force Reaction - Murlocs are Ambient"] = {
1265502,
},
["Coro Sinistro"] = {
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
["Reluzir Maligno"] = {
1265511,
},
["Adorno de Permafrio"] = {
1265517,
},
["Auxiliar na Evocação"] = {
1265524,
},
["PH: Prop Hunt - 2 players"] = {
1265526,
},
["Conselho Engenhoso"] = {
1265528,
},
["Arrebatar Essência"] = {
1265533,
1265535,
1267126,
1267135,
},
["[DNT] Add Checker"] = {
1265536,
},
["Aprisionando"] = {
1265538,
1265545,
1265552,
1265553,
1265554,
1265555,
},
["Bicareda"] = {
1265539,
},
["Feridas Enegrecedoras"] = {
1265540,
},
["Penúria Interminável"] = {
1265543,
},
["Investida do Predador"] = {
1265544,
},
["Teleportar de Volta a Luaprata"] = {
1265546,
},
["Emoção do Sangue"] = {
1265547,
},
["KC: Summoning Complete [DNT]"] = {
1265548,
},
["Trazido à Luz"] = {
1265549,
1265595,
},
["[DNT] Add Sit Advert"] = {
1265550,
},
["Roubando o Estoque"] = {
1265562,
},
["Acorrentado pela Alma"] = {
1265563,
},
["[DNT]Arcane Hands"] = {
1265564,
},
["Coragem do Apanhador de Relíquias"] = {
1265565,
},
["Uma Alma Inquieta"] = {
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
["Coletar Semblante de Akil'zon, Loa da Vitória"] = {
1265622,
},
["Fogos-fátuos"] = {
1265624,
1265885,
},
["Escolhido da Ninhálgida"] = {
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
["Monólogo Atordoante"] = {
1265644,
},
["Potencializando Altar"] = {
1265648,
1266357,
1277676,
},
["Marra do Alquimista Artífice"] = {
1265667,
},
["Marra do Ferreiro Artífice"] = {
1265668,
},
["Marra do Encantador Artífice"] = {
1265669,
},
["Marra do Engenheiro Artífice"] = {
1265670,
},
["Marra do Joalheiro Artífice"] = {
1265671,
},
["Marra do Coureiro Artífice"] = {
1265672,
},
["Marra do Escriba Artífice"] = {
1265673,
},
["Marra do Alfaiate Artífice"] = {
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
["Saindo do Ritual"] = {
1265761,
},
["Credit Area Trigger Visual [DNT]"] = {
1265762,
},
["Passo da Raiz"] = {
1265764,
},
["Brasas de Nihilam"] = {
1265770,
1265772,
1265774,
},
["Um Jardim Repleto de (Flora)Luz"] = {
1265773,
},
["Olhos de Antenoriano"] = {
1265777,
},
["Saindo do Sítio Ritualístico"] = {
1265782,
},
["Édito do Sacrário: Matar"] = {
1265783,
},
["Falcostruz Luzidio"] = {
1265784,
},
["Falcostruz Esmeralda"] = {
1265785,
},
["Chave-mestra Talassiana"] = {
1265786,
1265906,
},
["Ponto de Ebulição"] = {
1265790,
1265968,
1265982,
},
["Curse of Exhaustion [NYI]"] = {
1265797,
},
["Praga da Fraqueza"] = {
1265799,
1271748,
1271798,
1271803,
},
["Aço Temperado"] = {
1265800,
},
["Viajante Frequente"] = {
1265801,
1271712,
},
["Estrelas Estilhaçantes"] = {
1265802,
},
["Gorefiend's Avarice [NYI]"] = {
1265803,
},
["Pluma Umbrática"] = {
1265805,
1265808,
1265809,
},
["Usufruto Infernal"] = {
1265810,
1272114,
},
["Boca Imunda"] = {
1265813,
1307124,
},
["Marra do Herborista Artífice"] = {
1265814,
},
["Marra do Minerador Artífice"] = {
1265815,
},
["Espiral da Morte Aprimorada"] = {
1265816,
},
["Marra do Esfolador Artífice"] = {
1265817,
},
["Fera Vingativa"] = {
1265818,
},
["Decrease Blessing by 1 [DNT]"] = {
1265821,
},
["[DNT] Void Power Credit - T1"] = {
1265824,
1265837,
},
["Saraivada de Estrelas"] = {
1265826,
},
["[DNT] Void Essence Tracker"] = {
1265827,
},
["Artérias Arcanas"] = {
1265829,
},
["[DNT] Void Power Credit - T2"] = {
1265838,
1265846,
},
["[DNT] Flower Bloom Trigger"] = {
1265845,
},
["Florescendo"] = {
1265852,
},
["Potencializar Altar"] = {
1265853,
},
["[DNT] Summon Beach Chair"] = {
1265858,
},
["Determinação Frígida"] = {
1265859,
},
["Fome Frígida"] = {
1265860,
},
["Coveiro"] = {
1265861,
1265862,
1265863,
1265935,
1279356,
},
["[DNT] Kill Credit: Fallow Altar"] = {
1265865,
},
["Meneio Lazúli"] = {
1265867,
1265871,
1265872,
1279796,
},
["Infusão Pestilenta"] = {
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
["Eco de Sargeras"] = {
1265884,
1277879,
},
["[DNT] Inside Area Emberdawn"] = {
1265898,
},
["Suspender Demônio"] = {
1265900,
},
["Inicializador de Conversa"] = {
1265905,
},
["Feitissocos"] = {
1265910,
1265912,
1265914,
},
["[dnt] Channel: Fire Beam to Target"] = {
1265917,
},
["Golpe de Malandro"] = {
1265918,
},
["Cosmetic - Attack1H (Target Hit)"] = {
1265923,
},
["Espírito Retomado"] = {
1265928,
},
["Espírito Esfolador"] = {
1265929,
},
["Projéteis na Palma da Mão"] = {
1265931,
},
["Golpes Funestos"] = {
1265932,
},
["[DNT] Combine"] = {
1265934,
},
["Encantar Chamariz"] = {
1265936,
},
["[dnt] Shadow Stuns Nearby Trolls"] = {
1265937,
},
["Visões de Nihilam"] = {
1265939,
},
["Entropia Etérea"] = {
1265941,
},
["Passos Florescentes"] = {
1265942,
1265943,
},
["Telogrus Rift - Wrap Up [DNT]"] = {
1265944,
},
["Reino do Terror"] = {
1265949,
},
["Estandarte da Tradição"] = {
1265951,
},
["Pólvora Potente"] = {
1265952,
},
["Espíritos Enraivecidos"] = {
1265958,
1265962,
1266022,
1266023,
1266027,
},
["Cara e Coragem!"] = {
1265959,
},
["Saia Dessa!"] = {
1265965,
},
["Despertar o Anciente da Tradição"] = {
1265966,
},
["Chamariz Encantado"] = {
1265967,
},
["Lembrança Distorcida"] = {
1265969,
},
["Botar Ingredientes"] = {
1265970,
1265972,
},
["Armamentos Profanos"] = {
1265971,
},
["Impacto de Nalorakk"] = {
1265974,
1266053,
1266054,
},
["Retaliação Encantada"] = {
1265976,
},
["[DNT] Remove Need after 5 sec- Setup Shop"] = {
1265986,
},
["[DNT] Remove Need- Setup Shop"] = {
1265987,
},
["Conversa de Abrir Porta de L'ura V2"] = {
1265988,
},
["Totem Vodu Revitalizante"] = {
1265990,
},
["Poço de Essência"] = {
1265993,
},
["[DNT]L'ura's Shield"] = {
1265995,
},
["[DNT]Alleria Jump Charge"] = {
1265998,
},
["Sifonar Caos"] = {
1265999,
1266000,
},
["Sinfonia da Noite Eterna"] = {
1266003,
1266004,
1266005,
1266006,
},
["[DNT] Altars Empowered"] = {
1266010,
},
["Emaranhado de Espinhos"] = {
1266013,
},
["[DNT] Baby Grovecrawler Interact"] = {
1266018,
},
["Enxame de Mariposa-de-aln"] = {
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
["Posicionar Núcleo de Moreia Vil"] = {
1266040,
},
["[DNT] Void Jelly Ping"] = {
1266041,
},
["Imbuir de Magia Vil"] = {
1266043,
1266052,
},
["12.0 Devourer - LLS - Q04a/Q04b - Start Event Send [DNT]"] = {
1266051,
},
["[DNT] Radooni - Spears"] = {
1266055,
},
["Espreitar e Atacar"] = {
1266069,
},
["Raiz da Guerra destruída"] = {
1266071,
},
["Modificadores de Cura"] = {
1266076,
},
["Rastejante do Bosque Filhote"] = {
1266080,
},
["Aparecimento de Broto Marcial"] = {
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
["Tranquilizando..."] = {
1266098,
},
["Desarraigando"] = {
1266106,
},
["Estrela, o Dragão da Sorte"] = {
1266115,
},
["Portal de Deslocamento"] = {
1266117,
},
["[dnt] On approach start convo"] = {
1266118,
},
["[DNT] Spectral Slash Immunity"] = {
1266120,
},
["Estouro Encouraçado"] = {
1266125,
},
["Comando da Meia-noite"] = {
1266126,
},
["[DNT] Phase Extension"] = {
1266136,
},
["Velocidade Regenerativa"] = {
1266139,
},
["Cosmetic - Pandaren Drink PA Gourd - Sit Ground"] = {
1266140,
},
["Peçonha da Vulnerabilidade"] = {
1266142,
},
["Talho Oportuno"] = {
1266143,
1280041,
},
["Comendo Sopa SEM SOM"] = {
1266144,
},
["Gummi, a Morelita Brilhante"] = {
1266148,
},
["Submetendo-se à Caçada"] = {
1266149,
},
["Maldição da Inevitabilidade"] = {
1266153,
1266154,
},
["[DNT] 20s to full Energy"] = {
1266157,
},
["Despertando o Anciente da Guerra"] = {
1266161,
},
["Submetendo-se à Guerra"] = {
1266172,
},
["Submetendo-se à Chama"] = {
1266173,
},
["Submetendo-se à Vitória"] = {
1266174,
},
["[DNT] Loa Barrier Impact"] = {
1266177,
},
["Pangolim"] = {
1266184,
},
["[DNT] Lorewalking Teleport to Base - Elves End"] = {
1266187,
},
["Rasgando"] = {
1266190,
1269773,
},
["Lince"] = {
1266197,
},
["Cosmetic - Combat Attack 1H"] = {
1266199,
},
["Conservadores Bélicos"] = {
1266206,
1266215,
1266239,
},
["Coletar Estante de Livros de Valdrakken"] = {
1266209,
},
["Sanguidraco do Gladiador Peçonhento"] = {
1266211,
},
["Chamado do Crepúsculo"] = {
1266213,
},
["Evolução Forçada"] = {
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
["Brotos de Floraluz"] = {
1266230,
},
["[DNT] Flak Missile 01"] = {
1266233,
},
["Cajado de Mago Falsificado"] = {
1266234,
},
["[DNT] Flak Missile 02"] = {
1266236,
},
["Cosmetic - Counterfeit Staff Spawn"] = {
1266237,
},
["Explosão de Carga"] = {
1266241,
1266250,
1269261,
},
["[DNT] Flak Missile 03"] = {
1266242,
},
["Soluriforme Deslocado"] = {
1266243,
},
["[DNT] Third Area Complete"] = {
1266244,
},
["Tartaruga de Batalha Carmesim Selvagem"] = {
1266248,
},
["Gravidade Enfraquecida"] = {
1266252,
},
["[DNT] Phantom Despawn Ping"] = {
1266256,
},
["Glaive do Paraíso"] = {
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
["Despertando o Anciente Protetor"] = {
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
["Terraplanar"] = {
1266275,
1266286,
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
["Ira Focalizada"] = {
1266296,
},
["Rogue Power Bar (Cosmetic)"] = {
1266297,
},
["[DNT][have water visual]Water"] = {
1266298,
},
["Inspiração Fanática"] = {
1266299,
},
["Fanaticamente Inspirado"] = {
1266300,
},
["Guinchando"] = {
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
["Fogo Dissipador"] = {
1266316,
1266618,
},
["[DNT]Alleria Blasts Door"] = {
1266317,
},
["Irrestrito"] = {
1266318,
},
["Espinhos Repelentes"] = {
1266320,
1266322,
},
["Rung [DNT]"] = {
1266323,
},
["Talhador de Almas"] = {
1266330,
},
["Estouro do Caos Ecoante"] = {
1266333,
1266338,
1266341,
},
["[DNT] Prop Hunt: Spellbreaker Outfit"] = {
1266335,
},
["Tomar Espíritos"] = {
1266337,
1266848,
},
["Rasgo no Tornozelo"] = {
1266343,
},
["Mostrando"] = {
1266346,
},
["Marreta Fúngica"] = {
1266347,
},
["Espírito Tomado"] = {
1266350,
},
["Espirais de Singularidade"] = {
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
["Águia"] = {
1266371,
},
["Trapeira Enganchada"] = {
1266374,
1266378,
1266381,
},
["[DNT] Prop Hunt: Arcane Ranger Aura"] = {
1266376,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit"] = {
1266377,
},
["Ventos dos Loas"] = {
1266379,
},
["[DNT] Bubbles Jr RP Event"] = {
1266384,
},
["Increase Ingredient Count by 1 + Roll Another Task [DNT]"] = {
1266385,
},
["Caça-crânios"] = {
1266390,
1266391,
1266396,
},
["AI Cast AoE 8 yd in front of caster"] = {
1266392,
},
["Fingir de Morto Permanente (Dessaturar, Dissolução Necro)"] = {
1266393,
},
["Texto Sagrado"] = {
1266394,
},
["Livro da Lei de Anasterian"] = {
1266400,
1266410,
},
["Anular Juramento"] = {
1266405,
},
["O Tempo Voa"] = {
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
["Ignição de Texto"] = {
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
["Teleportar da Torre de Treinamento de Camuflagem e Captura"] = {
1266422,
},
["Ver o Livro da Lei de Anasterian"] = {
1266423,
},
["Coletar Pilha de Feno do Fazendeiro de Vento Cortante Grande"] = {
1266426,
},
["Coletar Pilha de Feno do Fazendeiro de Vento Cortante"] = {
1266427,
},
["Coletar Pilha de Feno do Fazendeiro de Vento Cortante Pequena"] = {
1266428,
},
["Teleportar para Torre de Treinamento de Camuflagem e Captura"] = {
1266429,
},
["Increase Blessing by 5 [DNT]"] = {
1266434,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Coletar Semblante de Nalorakk, Loa da Guerra"] = {
1266440,
},
["Coletar Semblante de Halazzi, Loa da Caçada"] = {
1266441,
},
["Coletar Semblante de Jan'alai, Loa do Fogo"] = {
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
["Caos Dilacerante"] = {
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
["Apresentando a Coroa"] = {
1266470,
},
["Lança Flanqueante"] = {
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
["A Evocação"] = {
1266489,
},
["Armadilha de Vento"] = {
1266491,
},
["Asas da Ira"] = {
1266493,
},
["Expurgação da Alma"] = {
1266496,
1266617,
},
["Primeiro a Chegar, Último a Sair"] = {
1266497,
1266619,
},
["Blessing Increase to Taplist [DNT]"] = {
1266504,
},
["Olho da Meia-noite"] = {
1266505,
},
["Ovo"] = {
1266507,
1290738,
},
["[dnt] Idago dressing"] = {
1266518,
},
["[DNT] Flag Decor Tracking"] = {
1266522,
},
["Queimaduras da Loa"] = {
1266523,
},
["Velocidade do Predador"] = {
1266524,
},
["Dádiva da Visão Incomum"] = {
1266536,
},
["[DNT] Sniper Scope Visual"] = {
1266539,
1266540,
},
["Sortimento do Predador Kaheti"] = {
1266541,
},
["Interação"] = {
1266542,
},
["12.0.5 Prop Hunt - Silvermoon SW - LFG NPC - Battlefield - (Group Finder LFG)"] = {
1266547,
},
["Torcer por Ani... de Novo!"] = {
1266551,
},
["Travessa de Kebab de Draco"] = {
1266555,
},
["Cheer Ani On - O2 - EAB - [DNT]"] = {
1266556,
},
["PH: Prop Hunt - ANY players"] = {
1266557,
},
["Travessa de Humano Faminto"] = {
1266560,
},
["Pilha de Bolinhos de Mushan"] = {
1266563,
},
["[DNT] Summon Sparring Partner"] = {
1266564,
1266588,
},
["Derrame Cerebral"] = {
1266566,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["Dispersão Abissal"] = {
1266570,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Substituição da Animação - Caminhada Forçada Var 1"] = {
1266577,
},
["Talhasa Natinimbus"] = {
1266579,
},
["Coletar Braseiro de Eluna"] = {
1266581,
},
["Coletar Jaula do Coletor do Cartel"] = {
1266582,
},
["Coletar Prateleiras de Garçom Arathi"] = {
1266583,
},
["Coletar Réplica de Incunábulo dos Mortos"] = {
1266585,
},
["[DNT] Cancel Sparring Partner Aura"] = {
1266589,
},
["Linda, a Sortuda"] = {
1266590,
},
["Prop Hunt - Tutorial - Become a Chair 00"] = {
1266594,
},
["Desvanecimento da Alma do Mundo"] = {
1266596,
},
["[DNT] Zul'jan Speaks"] = {
1266601,
},
["Queimaduras de Jan'alai"] = {
1266602,
},
["Dança de Raiamorte"] = {
1266603,
1266607,
1266609,
},
["Housing - Camera (DNT)"] = {
1266605,
1266606,
},
["Serpente Alada"] = {
1266610,
},
["Adicionando Fragmentos"] = {
1266611,
},
["Desabençoado"] = {
1266612,
},
["Auxílio de Akil'zon"] = {
1266613,
},
["Poder da Ponte"] = {
1266614,
},
["Auxílio de Jan'alai"] = {
1266615,
},
["Está com a Adaga"] = {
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
["Flecha Estilhaçante"] = {
1266643,
1266649,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking"] = {
1266645,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking (Short)"] = {
1266646,
},
["Núcleo de Tempestrião de Maella"] = {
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
["Tomar Alma"] = {
1266673,
},
["Alimentar Ritual"] = {
1266674,
},
["Espírito Esquecido"] = {
1266679,
1266688,
},
["Essência Alnescarnecida"] = {
1266687,
},
["Prop Hunt - Quest Choice - Spellbreaker"] = {
1266689,
},
["Ovo da Nascente do Sol"] = {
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
["Consternador Sanguíneo"] = {
1266700,
},
["Manifestação Alnescarnecida"] = {
1266701,
},
["Trovarraia Distorcida pelo Caos"] = {
1266702,
},
["Trovarraia Criada em Laboratório"] = {
1266703,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Despawn Invis Wall (Hufton)"] = {
1266705,
},
["Restos Assombrosos"] = {
1266706,
},
["Chamariz de Tutorial Encantado Encontrado"] = {
1266707,
},
["Chamariz de Tutorial Encantado"] = {
1266708,
},
["Máscara do Ritual Temerosa"] = {
1266709,
1266710,
1266730,
1266731,
},
["Dilaceração Espelhada"] = {
1266713,
1269218,
1269220,
1271955,
1271956,
1282791,
},
["Santuário Silente"] = {
1266719,
1266720,
},
["Céu Limpo"] = {
1266721,
},
["Coletar Pilha de Tesouro Kobold"] = {
1266725,
},
["Coletar Tabuleta Rúnica Maldraxxi"] = {
1266726,
},
["Coletar Pilha de Lixo Goblecânica"] = {
1266727,
},
["Coletar Pincel de Vento Cortante Vermelho"] = {
1266728,
},
["Coletar Gramado de Vento Cortante Seco"] = {
1266729,
},
["Espiral do Passo Silente"] = {
1266733,
},
["Surto Sereno"] = {
1266734,
1266735,
},
["Voltar à Sala de Espera (Raiz)"] = {
1266737,
},
["Clareza Vital"] = {
1266748,
},
["[DNT] Carry Box"] = {
1266750,
},
["Parabenizar"] = {
1266755,
},
["Torcer"] = {
1266756,
},
["Botânico Assistente Folhoso"] = {
1266770,
},
["Exaustão Espiritual"] = {
1266775,
},
["Imagem do Caos"] = {
1266776,
},
["Equip Glaive - Leona as Trainer [DNT]"] = {
1266788,
},
["Catadores de Caos"] = {
1266796,
},
["Por Entre a Vinhavil"] = {
1266799,
},
["Ardil de Alzzin"] = {
1266803,
},
["Fruto Satânico"] = {
1266805,
},
["Sifão de Luz"] = {
1266808,
1266809,
1266810,
1266897,
},
["Evocador da Névoa"] = {
1266811,
},
["RP Chat Bubble on Liadrin [DNT]"] = {
1266813,
},
["Pilhagem Reaproveitada"] = {
1266815,
1266817,
},
["Desafiar a Morte"] = {
1266818,
},
["Notas da Morte"] = {
1266819,
},
["Reunindo a Luz"] = {
1266820,
1296952,
},
["Javali Enguia-bolha"] = {
1266826,
},
["Chisel Work [DNT]"] = {
1266829,
},
["Coletar Capacho da Aliança"] = {
1266832,
},
["Coletar Capacho da Horda"] = {
1266833,
},
["Quirósporo Perturbado"] = {
1266834,
},
["Infusão de Luz Caótica"] = {
1266839,
},
["Acelerar o Fim"] = {
1266843,
1266844,
},
["Maldição do Lancilíngua"] = {
1266846,
},
["Decrease Blessing by 5 [DNT]"] = {
1266863,
},
["Abrindo com Desconfiança..."] = {
1266864,
1266867,
},
["Coletar Barraca do Mercado dos Destronados"] = {
1266882,
},
["Sombras Opressoras"] = {
1266883,
},
["Chamas da Loa"] = {
1266885,
1267031,
1267198,
1273042,
1273313,
1276197,
1276203,
},
["Coletar Réplica do Portal Negro em Miniatura"] = {
1266894,
},
["Levando os tesouros"] = {
1266895,
},
["Implosão Estelar"] = {
1266898,
1266903,
},
["Cristais da Aurora"] = {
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
["Bênção das Possibilidades"] = {
1266962,
},
["Bênção Crítica"] = {
1266965,
},
["Bênção de Aceleração"] = {
1266966,
},
["Bênção de Maestria"] = {
1266967,
},
["[DNT] Secret"] = {
1266968,
},
["Bênção de Versatilidade"] = {
1266969,
},
["Dádiva da Potência"] = {
1266974,
1279746,
},
["Vestígio de Chama Sombria"] = {
1266976,
},
["Dádiva da Temperança"] = {
1266977,
1279741,
},
["Consternador Tenebroso"] = {
1266980,
},
["Lançamento Arcano"] = {
1266981,
},
["Grito Fantasmagórico"] = {
1266989,
},
["Pseudoconcha Arbórea"] = {
1266993,
},
["Saraivada Recuperada"] = {
1266994,
1266996,
1266999,
1267000,
},
["Pseudoconcha Nácar"] = {
1266997,
},
["Tentáculos Irruptivos"] = {
1267001,
1267013,
},
["Pseudoconcha Lavanda"] = {
1267002,
},
["Golpes de Precisão"] = {
1267003,
},
["Pseudoconcha Realçada"] = {
1267004,
},
["[DNT] Razorgrin Hop"] = {
1267006,
},
["Mergulho nas Sombras"] = {
1267009,
1267012,
1267021,
},
["Indumentária: Equipamento de Batalha do Guarda da Terra"] = {
1267011,
},
["Potion Tray [DNT]"] = {
1267015,
},
["Totem de Corrente Tempestiva"] = {
1267016,
1267068,
1267089,
1267093,
1267120,
1267745,
1267765,
},
["Bênção de Decimus"] = {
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
["Chamar o Bosque"] = {
1267029,
},
["Escuridão Cegante"] = {
1267033,
},
["Bênção da Vitalidade"] = {
1267036,
},
["[DNT] Large traveler trigger controller"] = {
1267037,
},
["Bênção da Fortitude"] = {
1267038,
},
["Arsenal: Chave de Pilhagem Perdida"] = {
1267040,
},
["Bênção Carmesim"] = {
1267041,
1272710,
},
["Arsenal: Chave de Pilhagem Encontrada"] = {
1267043,
},
["Surto do Zelote"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Conditional Emote - Wind Channel [DNT]"] = {
1267054,
},
["Bênção da Sentinela"] = {
1267055,
1267063,
1268669,
1272713,
},
["Indumentária: Druida da Chama Sombria"] = {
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
["Esmagar Duplo"] = {
1267082,
},
["[DNT] Health Bar Aura A"] = {
1267083,
},
["[DNT] [No Visual]Murloc move to point 04"] = {
1267084,
},
["Guilhotina do Caos"] = {
1267085,
1267086,
1267087,
},
["Dracolisquinho Borbulhante"] = {
1267090,
},
["[DNT] Health Bar Aura A, Stack Decrease"] = {
1267092,
},
["Apontar Tocha"] = {
1267094,
1267095,
},
["[DNT] Health Bar Aura B"] = {
1267101,
},
["[DNT] Health Bar Aura B, Stack Decrease"] = {
1267102,
},
["Corante de Pigmento Marrom"] = {
1267108,
1269235,
},
["Conditional Emote - Loot [DNT]"] = {
1267116,
},
["Sopro de Jan'alai"] = {
1267123,
1269342,
1273039,
1273040,
1275803,
1275804,
1288219,
1288314,
1306269,
1308728,
1308824,
1310951,
},
["Parasita de Tamanho Incomum"] = {
1267125,
},
["Uplift Spirit - Ping Whirlwind [DNT]"] = {
1267128,
},
["Espírito Revigorante"] = {
1267129,
1267131,
},
["Suppression [DNT]"] = {
1267132,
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
["Estacionado"] = {
1267149,
},
["[DNT] Summon Bunny"] = {
1267150,
},
["PLACEHOLDER"] = {
1267157,
},
["Golpes Necróticos"] = {
1267161,
1307112,
},
["Brotesporo"] = {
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
["Umbra Contorcida"] = {
1267178,
1267180,
1267181,
1267184,
},
["[dnt] A Voice Inside: Voidcaster Ping Cosmo Corpses"] = {
1267179,
},
["Estilete Tóxico"] = {
1267182,
},
["[DNT] Randomizer: Set 3 DataElements"] = {
1267187,
},
["[DNT]Shock cosmic Anim"] = {
1267190,
},
["Massacre da Garra do Caos"] = {
1267191,
1267195,
1267196,
},
["Glória da Vanguarda"] = {
1267203,
1267211,
1267215,
1267228,
1269142,
1269175,
1307639,
},
["Estropiado"] = {
1267205,
1267213,
1267226,
1300938,
},
["Dominar pelo Alto"] = {
1267206,
},
["Dedos Ligeiros"] = {
1267210,
},
["Uplifted Spirit Apply Area Trigger [DNT]"] = {
1267214,
},
["Ejeção de Enguias"] = {
1267217,
},
["Muralha de Casco"] = {
1267218,
},
["Esporomilia"] = {
1267219,
},
["Percepção de Perigo"] = {
1267220,
},
["Enguia Guinchadora"] = {
1267221,
},
["Cutilada de Sombra"] = {
1267225,
1267227,
1268873,
},
["[DNT]Shark eat the murloc"] = {
1267310,
},
["Coletar Lustre de Cristal Draeneico"] = {
1267636,
},
["Ataques Espelhados"] = {
1267744,
1267816,
},
["Tentação Profunda"] = {
1268058,
},
["Clear all Tasks [DNT]"] = {
1268366,
},
["Increase Blessing by 10 [DNT]"] = {
1268404,
},
["Coletar Tapete Cósmico Ornado"] = {
1268653,
},
["Coletar Tapete de Telogrus Luxuriante"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Coletar Pedra de Fenda"] = {
1268656,
},
["Coletar Iluminante Entrópico"] = {
1268657,
},
["Coletar Agentes de Preservação Haranir"] = {
1268658,
},
["Salva de Tiros"] = {
1268660,
1269076,
1269078,
},
["Corante de Pigmento Preto"] = {
1268662,
1269228,
},
["Renovação Enfurecida"] = {
1268663,
},
["Projetor de Corante"] = {
1268664,
1268675,
1268683,
},
["[DNT] Locked"] = {
1268665,
},
["Segurando"] = {
1268667,
},
["Derrapada em Corante"] = {
1268668,
},
["Halo da Sentinela"] = {
1268672,
},
["[DNT] Collision Sphere"] = {
1268676,
},
["Bênção Velada"] = {
1268677,
1268680,
1268681,
1268682,
1272711,
},
["Tempestade Avolumada"] = {
1268684,
},
["[DNT] Wagon Seats"] = {
1268685,
},
["Domanus Assustador"] = {
1268687,
},
["Mordidela"] = {
1268690,
},
["[DNT] Decay Ent Cosmetic Belch"] = {
1268692,
1268694,
},
["Kreepah'zoyd"] = {
1268693,
},
["Blitzcreek"] = {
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
["Tempestade de Mariposas-de-aln"] = {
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
["Auxílio de Zul'jarra"] = {
1268700,
},
["[DNT][No Visual]Check all adds die or not"] = {
1268701,
},
["Coelhinho Bagateado"] = {
1268704,
},
["Chamado Magistral"] = {
1268705,
},
["[DNT] Enter Public Transit vehicle"] = {
1268706,
},
["Óculo Diabólico"] = {
1268709,
},
["Penumbra Insidiosa"] = {
1268711,
},
["Olhar Letal"] = {
1268713,
},
["Olhos da Mente"] = {
1268716,
1269879,
},
["Estrela Perdida"] = {
1268718,
},
["[DNT] Cosmetic Rutaani BREATH Beam Channel"] = {
1268727,
},
["Task Complete - TT01 [DNT]"] = {
1268747,
},
["Macacão de Kobold Luz de Vela Rosa"] = {
1268750,
},
["Soul Power Begins to Accumulate [DNT]"] = {
1268752,
},
["Macacão de Kobold Luz de Vela Azul"] = {
1268755,
},
["Macacão de Kobold Luz de Vela Marrom"] = {
1268756,
},
["Spirit Explosion and Projectile Send [DNT]"] = {
1268760,
},
["Macacão de Kobold Luz de Vela Castanho"] = {
1268764,
},
["Spirit Missile - Cosmetic"] = {
1268766,
},
["Corante de Pigmento Branco"] = {
1268770,
1269227,
},
["[DNT] The Pale Eye VFX"] = {
1268771,
},
["Preso a um Vulto"] = {
1268772,
},
["Cogumelo Elástico"] = {
1268773,
},
["Plataforma de Salto de Cogumelo de Bolso"] = {
1268782,
},
["[DNT] Void Supplies Cosmetic"] = {
1268783,
},
["Canalizando Força"] = {
1268784,
},
["Parada do Ovo"] = {
1268806,
},
["Elixir do Imperador"] = {
1268807,
},
["Retalhador de Ondas Goblínico Fantástico"] = {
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
["Coalescência de Brumas"] = {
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
["Personalização Eredar"] = {
1268825,
},
["Raças Aliadas"] = {
1268829,
},
["(DNT) Arcantina"] = {
1268830,
},
["Indumentária: Ornato do Erudito Dracônico Imaculado"] = {
1268831,
},
["Ballista Visual (DNT)"] = {
1268833,
},
["(DNT) Housing"] = {
1268834,
},
["Indumentária: Induto Sonhador do Inverno"] = {
1268835,
},
["[DNT] Destroy Weapon Cosmetic"] = {
1268836,
},
["Repulsão de Escudo Caótico"] = {
1268837,
},
["Coletar Tapete de Pele Sin'dorei em Alto Relevo"] = {
1268842,
},
["Coletar Vassoura Enfeitiçada"] = {
1268843,
},
["Coletar Bigorna de Luaprata Dourada"] = {
1268844,
},
["Coletar Martelo de Criação Magistral"] = {
1268845,
},
["Coletar Armila Lumelar"] = {
1268846,
1280666,
},
["Coletar Ampulheta Sin'dorei Rutilante"] = {
1268847,
},
["Coletar Fonte de Água Rebrilhante"] = {
1268848,
},
["Coletar Cabide de Luaprata Ornamental"] = {
1268849,
},
["Coletar Cabide de Luaprata Dourado"] = {
1268850,
},
["Coletar Picareta Sin'dorei Animada"] = {
1268851,
},
["Coletar Martelo Sin'dorei Animado"] = {
1268852,
},
["Coletar Bigorna Ren'dorei"] = {
1268853,
},
["Coletar Armilaria Ren'dorei Tenebrosa"] = {
1268855,
},
["Coletar Tinteiro do Caos Sombrio"] = {
1268856,
},
["Coletar Nascente das Cinzas do Caos Cósmico"] = {
1268857,
},
["Coletar Tomo Tocado pelo Caos Flutuante"] = {
1268858,
},
["Coletar Miráster dos Ren'dorei"] = {
1268859,
},
["Coletar Mesa Caotiélfica"] = {
1268860,
},
["Coletar Mesa Redonda Caotiélfica"] = {
1268861,
},
["Coletar Repositório de Postagens Ren'dorei"] = {
1268862,
},
["Coletar Harpa Brilhante de Águia Fênix"] = {
1268863,
},
["Coletar Tomo Enfeitiçado das Magias Talassianas"] = {
1268864,
},
["Coletar Lira Sin'dorei Adornada com Joias"] = {
1268865,
},
["Coletar Chaleira Cósmica"] = {
1268866,
},
["Coletar Cálice Cósmico"] = {
1268867,
},
["Desaceleração Aprimorada"] = {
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
["Desafio ao Destino Aprimorado"] = {
1268881,
},
["[DNT] Kill Credit - Recharging Totem"] = {
1268882,
},
["Indumentária: Brafoneiras de Navalhada"] = {
1268883,
},
["Avareza Manifesta"] = {
1268884,
1269050,
},
["KCP: Collect Tools [DNT]"] = {
1268888,
},
["Receptáculo Compartilhado"] = {
1268889,
},
["Odor do Caos"] = {
1268891,
},
["KCP: Collect Spare Wood [DNT]"] = {
1268893,
},
["Puxando Suprimentos"] = {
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
["Golem Arcano do Imersor"] = {
1268919,
},
["Defensor Arcano de Luaprata"] = {
1268924,
},
["Guardião Arcano Élfico"] = {
1268926,
},
["Pilar do Caos"] = {
1268928,
},
["Guincho Cósmico"] = {
1268948,
1270341,
},
["Constructo Arcanocaótico"] = {
1268949,
},
["Banho de Crepúsculo"] = {
1268950,
},
["Aura do Visual de Rachadura"] = {
1268951,
},
["Abraço do Crepúsculo"] = {
1268956,
1268960,
},
["Remoção de Suprimentos Concluída"] = {
1268962,
},
["[DNT] Summon Dancer"] = {
1268966,
1268967,
},
["Ocultar"] = {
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
["Corante de Pigmento Amarelo"] = {
1268989,
1269234,
},
["Indumentária: Guarda-ombros de Pedra de Dragão"] = {
1268990,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["Corante de Pigmento Laranja"] = {
1268993,
1269233,
},
["Alimentado pelo Caos"] = {
1268996,
},
["Corante de Pigmento Verde-água"] = {
1268999,
1269232,
},
["[DNT] Egg Aura"] = {
1269000,
},
["Bolsa sem Fundo de Correntes de Sonicaos"] = {
1269001,
},
["[DNT] Kill Credit to Pilot"] = {
1269004,
},
["Ir para a Ilha dos Caninos"] = {
1269005,
1269051,
1269053,
1269065,
},
["[DNT] Put up the tent"] = {
1269006,
},
["Entrando nas Chamas"] = {
1269007,
},
["Coletar Mesa Haranir Simples"] = {
1269008,
},
["Coletar Fogueira de Acampamento Fogorraiz"] = {
1269009,
},
["Coletar Almofada de Luaprata Luxuosa"] = {
1269010,
},
["Coletar Cama de Luaprata Macia"] = {
1269011,
},
["Coletar Travesseiro de Luaprata Chique"] = {
1269012,
},
["Coletar Prateleira Sin'dorei Caseira"] = {
1269013,
},
["Coletar Prateleiras de Parede Caseiras"] = {
1269014,
},
["Coletar Livro do Canto Eterno Dourado"] = {
1269015,
},
["Coletar Pergaminho Sin'dorei Aberto"] = {
1269016,
},
["Coletar Cortinas de Luaprata"] = {
1269018,
},
["Coletar Tapete Haranir Costurado"] = {
1269019,
},
["Coletar Pergaminho Suspenso Selvagem"] = {
1269020,
},
["Coletar Orbe de Dobra Ren'dorei"] = {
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
["Coletar Forja de Energia Fumegante"] = {
1269025,
},
["Coletar Trono Caotiélfico"] = {
1269026,
},
["Coletar Banco Caotiélfico"] = {
1269027,
},
["Coletar Lanterna Flutuante Caotiélfica"] = {
1269028,
},
["Coletar Pedestal Ritual Rodopiante"] = {
1269029,
},
["Coletar Alforge do Andacaos"] = {
1269030,
},
["Coletar Barril Ren'dorei Resistente"] = {
1269031,
},
["Coletar Réplica de Mural Haranir"] = {
1269032,
},
["Coletar Pedra Rúnica de Harandar"] = {
1269033,
},
["Coletar Pena de Fênix Sin'dorei"] = {
1269034,
},
["Coletar Pena do Compositor Animado"] = {
1269035,
},
["Coletar Estrutura de Criação Ren'dorei"] = {
1269036,
},
["Coletar Projetor de Caos Ren'dorei"] = {
1269037,
},
["Regurgitar Filhotes"] = {
1269038,
1269040,
},
["Armamentos Imbuídos em Caos"] = {
1269041,
},
["Alma Demoníaca Manifesta"] = {
1269042,
},
["Coletar Réplica de Forja da Montanha Rugente"] = {
1269043,
},
["Kit \"Patrulheiro Arcano\""] = {
1269046,
},
["Ensopado Ramatorpe Substancial"] = {
1269056,
1269118,
},
["[DNT] Glow FX"] = {
1269068,
},
["Bênção da Segunda Chance"] = {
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
["Batida Caótica"] = {
1269079,
1269081,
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
["Recolher Cômodo RoomName"] = {
1269117,
},
["[dnt] Boss holds elves in stun during combat"] = {
1269122,
},
["Recolher Estilo de Parede HouseTheme"] = {
1269124,
},
["[DNT] Metal Orbit"] = {
1269130,
},
["[DNT] Teleport to Fall-Return"] = {
1269134,
},
["Recolher Material de Parede RoomComponentTexture"] = {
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
["Rixa Natural"] = {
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
["Gastropavor"] = {
1269181,
},
["[DNT] Prop Hunt - Barker Transform - Easel"] = {
1269182,
},
["[DNT] Prop Hunt - Barker Transform - Harp"] = {
1269184,
},
["Destransformado"] = {
1269186,
},
["[DNT] Prop Hunt - Barker Transform - Stool"] = {
1269189,
},
["Mergulho Abissal"] = {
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
["Coletar Lâmpada Flutuante Kyriana"] = {
1269200,
},
["Coletar Guia Completo de Envoltórios K'areshi Vol. 11"] = {
1269201,
},
["Coletar Projetor de Holocristal K'areshi"] = {
1269202,
},
["Coletar Incensório K'areshi"] = {
1269203,
},
["Coletar Balança do Juramento"] = {
1269204,
},
["[DNT] Shadow Portal"] = {
1269206,
},
["Estouro de Entrega de Campanha da Missão"] = {
1269208,
},
["[DNT] Shadow Portal - State"] = {
1269213,
},
["Bálsamo de Raízes"] = {
1269219,
},
["Toque Demoníaco"] = {
1269221,
},
["Recolher ExteriorComponent"] = {
1269237,
},
["AI Brain - Twilights Blade - Spell Visual: ChannelCastDirected [both hands] (Hufton)"] = {
1269269,
},
["Estala-vinha Cruel"] = {
1269273,
},
["Passos Vis"] = {
1269276,
1269284,
},
["Estala-vinha Feroz"] = {
1269277,
},
["Estala-vinha Sangrenta"] = {
1269279,
},
["Estala-vinha Selvagem"] = {
1269280,
},
["Um Caos Mordaz de Curiosidade"] = {
1269281,
1269994,
},
["[DNT] In Proximity Trigger"] = {
1269288,
},
["PH: Prop Hunt - Battlefield - 2 players (1v1)"] = {
1269292,
},
["Golpes Potencializados"] = {
1269300,
},
["[DNT] Light Orb"] = {
1269303,
},
["Mestre da Arte da Guerra"] = {
1269306,
1269307,
1269314,
1269391,
1269394,
},
["Berserker Descontrolado"] = {
1269308,
1269309,
1269310,
},
["Reanimar Vítimas"] = {
1269317,
1269318,
1269319,
},
["Kit \"Salto Dissipador\""] = {
1269320,
},
["Kit \"Ligeiro"] = {
1269321,
},
["Kit \"Campo de Nulificação\""] = {
1269324,
},
["Kit \"Travessia da Fenda\""] = {
1269326,
},
["Kit \"Sentinela Movida a Corda\""] = {
1269328,
},
["[DNT] Glow"] = {
1269329,
},
["Kit \"Furtividade\""] = {
1269331,
},
["Arremesso de Shuriken"] = {
1269343,
1269680,
},
["Mandrágora Rabugenta"] = {
1269346,
},
["Anim Replacement - New Drunk (No Run)"] = {
1269348,
},
["Mandrágora Parruda"] = {
1269350,
},
["Mandrágora Sonolenta"] = {
1269356,
1300722,
},
["Proteção de Zul'jan"] = {
1269357,
},
["Mandrágora Guinchante"] = {
1269358,
},
["Com Tudo"] = {
1269360,
},
["Gortham"] = {
1269361,
},
["[DNT] Cancel Flamethrower Aura"] = {
1269363,
},
["Caminho do Vidente"] = {
1269364,
},
["Espinheira Empaladora"] = {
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
["Espírito do Caçador"] = {
1269377,
},
["Fim do Templo"] = {
1269390,
},
["[DNT] Tutorial Seeker Statue with Quest Highlight"] = {
1269392,
},
["[DNT]Blood Pool Visual Aura"] = {
1269393,
},
["Cosmo Estilhaçante"] = {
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
["Interrogatório Necromântico"] = {
1269407,
1279241,
1300856,
},
["Tenacidade de Shul'ka"] = {
1269409,
},
["Poder da Ofensiva da Nascente do Sol"] = {
1269410,
},
["Estandarte Santificado"] = {
1269411,
1269412,
1269416,
},
["[DNT] Paladin healing effort"] = {
1269414,
},
["Evocar Elite do Caos"] = {
1269415,
},
["[DNT]Boss 3 Caster LT RP Spell"] = {
1269418,
},
["Coletar Lâmpada de Telogrus Pequena"] = {
1269419,
},
["Coletar Banco de Bronze Sereno"] = {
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
["Treliça Desenvolta"] = {
1269426,
},
["Coletor de Multicriação"] = {
1269427,
},
["Identidade Engenhosa"] = {
1269429,
},
["Punção da Presa"] = {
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
["Necromancia Recente"] = {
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
["Traição Súbita"] = {
1269442,
},
["Raízes Estrangulantes"] = {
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
["Livro de Registros do Artífice"] = {
1269450,
},
["Trabalho Artesanal Auxiliar do Mentor"] = {
1269451,
},
["Estrela de Ouro do Consórcio do Artífice"] = {
1269452,
},
["Linha Luminosa Trançada"] = {
1269453,
},
["Linha Luminosa Fraca"] = {
1269454,
},
["Linha Luminosa do Pescador"] = {
1269455,
},
["Linha Reluzente Trançada"] = {
1269458,
},
["Linha Reluzente Fraca"] = {
1269459,
},
["Linha Reluzente do Pescador"] = {
1269460,
},
["[DNT] Stop It"] = {
1269461,
},
["[DNT] Cancel Tokka  Aura"] = {
1269463,
},
["Grande Linha de Pesca de Midnight"] = {
1269472,
1269474,
1269475,
},
["[DNT] Wagon Bot Aura (Razorwind Shores)"] = {
1269481,
},
["Canalizar: Feixe Necrótico ao Alvo"] = {
1269482,
},
["Cleanup After Cutscene EKK ZAK [DNT]"] = {
1269483,
},
["Play Scene EKK ZAK [DNT]"] = {
1269484,
},
["Surrada"] = {
1269486,
},
["Água Azul, Céu Azul"] = {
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
["Totem do Penhasco do Trovão"] = {
1269495,
},
["Lustre de Cristal Draeneico"] = {
1269496,
},
["Espantotem da Tribo Nevada"] = {
1269499,
},
["Cerca Órquica"] = {
1269500,
},
["Poste de Cerca Órquico"] = {
1269501,
},
["Lâmpada Flutuante Kyriana"] = {
1269502,
},
["Tabuleta Rúnica Maldraxxi"] = {
1269504,
},
["Poção Verde Guilneana"] = {
1269506,
},
["[DNT] Malignant Portal"] = {
1269511,
1269513,
1269514,
1269515,
},
["Chamado das Almas Perdidas"] = {
1269512,
},
["Conhecimento dos Percursos Temporais"] = {
1269517,
},
["Armadilha Congelante Gigantesca"] = {
1269519,
1269520,
},
["Mapa Guilneano"] = {
1269534,
},
["Estrelopodezinho"] = {
1269535,
},
["Caixa Postal Guilneana"] = {
1269540,
},
["Aperfeiçoamento \"Metamorfo Maior\""] = {
1269541,
},
["Aperfeiçoamento \"Fazer Chamariz"] = {
1269542,
},
["Aperfeiçoamento \"Pulso Excentro-Mágico"] = {
1269543,
},
["Esuritus"] = {
1269547,
},
["Mosaico do Crepúsculo Escamado"] = {
1269550,
},
["Hipovelocidade X6000"] = {
1269556,
},
["Coletar Lumibrilho do Consórcio"] = {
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
["Coletar Bigorna de Harandar"] = {
1269570,
},
["Coletar Narguilé Tazaveshi"] = {
1269571,
},
["Trituração de Midnight"] = {
1269575,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy01.m2"] = {
1269576,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy03.m2"] = {
1269578,
},
["Muco Volátil"] = {
1269591,
1269775,
},
["Dragonflight Timewalking Marker"] = {
1269594,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy06.m2"] = {
1269595,
},
["Mucopocalipse"] = {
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
["Coletar Estandarte Esfarrapado da Vanguarda"] = {
1269607,
},
["Send Q03 RP Event (DNT)"] = {
1269610,
},
["Escultura"] = {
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
["Guardião Selvagem"] = {
1269614,
1269616,
1269617,
1269619,
1269658,
1270277,
},
["Coletar Cadeira de Madeira Entalhada"] = {
1269615,
},
["[DNT] Talking Head: ZA Scenario C2 S4"] = {
1269626,
},
["Roofus"] = {
1269627,
},
["Orbe de Entropia"] = {
1269631,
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
["Poção Ritual"] = {
1269646,
},
["Fúria do Vulto"] = {
1269653,
},
["Ping Boars [DNT]"] = {
1269672,
},
["Coletar Galhardete Haranir"] = {
1269681,
},
["Coletar Proteção dos Shul'ka"] = {
1269683,
},
["Coletar Gramado da Grota do Bosque Nevoento"] = {
1269684,
},
["Coletar Trecho de Grama da Grota do Bosque Nevoento"] = {
1269685,
},
["Coletar Gramado do Marco do Fundador"] = {
1269686,
},
["Coletar Trecho de Grama do Marco do Fundador"] = {
1269687,
},
["Personal Phase - Cleanup [DNT]"] = {
1269688,
},
["Coletar Prensa de Vinho Robusta"] = {
1269689,
},
["Coletar Barricada do Brigão"] = {
1269690,
},
["Coletar Braseiro Místico do Umbromestre"] = {
1269691,
},
["Coletar Espiral de Corda Retorcida"] = {
1269693,
},
["Coletar Rede de Pesca de Vento Cortante"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Coletar Estante de Livros Imponente Magnífica"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Coletar Flor d'Alvorada Pendente"] = {
1269698,
},
["Coletar Réplica de Proteção de Wey'nan"] = {
1269699,
},
["Coletar Cama Reclinada Haranir"] = {
1269700,
},
["Coletar Lâmpada Florescente de Harandar"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Coletar Réplica da Raiz do Mundo"] = {
1269703,
},
["Coletar Poste de Luz de Raiz"] = {
1269704,
},
["Coletar Barril de Energia do Consórcio"] = {
1269705,
},
["Coletar Barril de Energia do Consórcio Vazio"] = {
1269706,
},
["Coletar Coletor de Energia do Consórcio"] = {
1269708,
},
["Coletar Caixote de Energia do Consórcio"] = {
1269709,
},
["Coletar Caixote de Energia do Consórcio Vazio"] = {
1269710,
},
["Coletar Estandarte de Energia do Consórcio"] = {
1269711,
},
["Coletar Poste de Luz Ren'dorei"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Coletar Leão de Pelúcia Estimado"] = {
1269715,
},
["Coletar Lobo de Pelúcia Estimado"] = {
1269716,
},
["[DNT] Charter Signature Credit"] = {
1269717,
},
["Fonte dos Meridianos"] = {
1269766,
},
["Pulso dos Meridianos"] = {
1269768,
},
["Girar Interconexão"] = {
1269769,
},
["AI Brain - Time To Go Home (DNT)"] = {
1269771,
1297428,
},
["Explosão Ocular"] = {
1269800,
},
["Apply Key Trigger [DNT]"] = {
1269822,
},
["Interconnect Complete Beam [DNT]"] = {
1269863,
1269896,
1269925,
},
["Terror Impiedoso"] = {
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
["Alívio Abundante"] = {
1269881,
},
["Mirada Diabólica"] = {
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
["Gerar Furtividade Adicional"] = {
1269895,
},
["Essência Maliciosa"] = {
1269897,
},
["Tábua Apodrecida"] = {
1269898,
},
["[DNT] Experience"] = {
1269928,
1318067,
},
["Coletar Arandela de Claravina de Harandar"] = {
1269938,
},
["Marcador de Anomalias"] = {
1269939,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["Coletar Poste de Luz de Claravina de Harandar"] = {
1269943,
},
["Coletar Lanterna de Claravina de Harandar"] = {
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
["Coletar Cavalete de Armas de Luaprata"] = {
1269951,
},
["Coletar Passadeira de Luaprata Carmesim"] = {
1269953,
},
["Feitiço de Evocar Telmo"] = {
1269954,
},
["Coletar Tapete de Canto Eterno Ameixa"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Golpe de Cor do Criador de Mitos"] = {
1269961,
},
["Coletar Tigela de Canto Eterno Dourada"] = {
1269963,
},
["Coletar Almofada Confortável do Andarilho"] = {
1269964,
},
["Pincel do Criador de Mitos"] = {
1269965,
},
["Coletar Guarda-roupa de Lumineira Dourado"] = {
1269968,
},
["Golpes de Akil'zon"] = {
1269969,
},
["[DNT] Dance Region 01"] = {
1269970,
},
["[DNT] Achievement: Blood Elf Transmog"] = {
1269971,
},
["Coletar Drapeado Azul-celeste e Dourado"] = {
1269974,
},
["Remorso Persistente"] = {
1269976,
1269977,
},
["Ponte de Ossos"] = {
1269980,
1270093,
},
["Coletar Canteiro Flutuante Delicado"] = {
1269989,
},
["Nulípetos"] = {
1269990,
1271138,
},
["Pacto da Exaustão"] = {
1269991,
},
["Coletar Espelho de Vidro Ensolarado"] = {
1270008,
},
["[DNT] Dance Region 03"] = {
1270010,
},
["Enlace do Cosmos"] = {
1270011,
1270013,
},
["Pacto de Línguas"] = {
1270032,
},
["Impacto Vorpal"] = {
1270033,
},
["Dispelled Anomaly [DNT]"] = {
1270043,
},
["A Barreira Cai"] = {
1270063,
},
["Espinheiras Cruéis"] = {
1270065,
},
["Devolver ao Remetente"] = {
1270067,
1270068,
},
["12.0 Petalwing - Perch"] = {
1270074,
},
["Indumentária: Armadura de Tecido do Aspirante Galáctico"] = {
1270075,
},
["Onda de Choque Reveladora"] = {
1270088,
},
["Indumentária: Armadura de Couro do Aspirante Galáctico"] = {
1270090,
},
["Indumentária: Armadura de Malha do Aspirante Galáctico"] = {
1270091,
},
["Indumentária: Armadura de Placa do Aspirante Galáctico"] = {
1270092,
},
["Queda Lenta de Umbric"] = {
1270095,
},
["Ajuda de Liadrin"] = {
1270096,
1270097,
},
["Arsenal: Armas do Aspirante Galáctico"] = {
1270100,
},
["Moedas do Desejo"] = {
1270101,
1270103,
},
["Indumentária: Armadura de Tecido do Fomentador da Guerra Galáctico"] = {
1270109,
},
["Indumentária: Armadura de Couro do Fomentador da Guerra Galáctico"] = {
1270110,
},
["Indumentária: Armadura de Malha do Fomentador da Guerra Galáctico"] = {
1270111,
},
["Indumentária: Armadura de Placa do Fomentador da Guerra Galáctico"] = {
1270112,
},
["Arsenal: Armas do Fomentador da Guerra Galáctico"] = {
1270113,
},
["Portal para Perigo"] = {
1270126,
},
["Coletar Mesa de Lumineira Grandiosa"] = {
1270129,
},
["Coletar Mesa de Lumineira Ornada"] = {
1270130,
},
["Coletar Estante de Livros do Magíster"] = {
1270131,
},
["Coletar Prateleiras de Badulaque de Luaprata"] = {
1270132,
},
["Coletar Prateleira de Pináculo Flutuante"] = {
1270133,
},
["Coletar Biblioteca Giratória Sin'dorei"] = {
1270134,
},
["Coletar Arquivo Giratório de Luaprata"] = {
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
["Coletar Mesa Longa Ilícita"] = {
1270139,
},
["Coletar Grrgol Fofinho Bege"] = {
1270140,
},
["Coletar Caixote Caotiélfico Robusto"] = {
1270141,
},
["Coletar Grrgol Fofinho Espuma Marinha"] = {
1270142,
},
["Coletar Grrgol Fofinho Açafrão"] = {
1270143,
},
["Coletar Grrgol Fofinho Sálvia"] = {
1270144,
},
["Fonte Enigmática"] = {
1270149,
},
["Projéteis de Fonte Enigmática"] = {
1270150,
},
["Evocação de Fonte Enigmática"] = {
1270151,
},
["Centelha Arcana Instável"] = {
1270166,
1285713,
},
["Carregado com Energia Arcana"] = {
1270169,
},
["Vestido Chique"] = {
1270171,
},
["Clear and Finish Quest (DNT)"] = {
1270172,
},
["Estado Dormente"] = {
1270180,
},
["Preferência Azerothiana"] = {
1270181,
},
["Vínculo Crepuscular"] = {
1270189,
},
["Conclusão de Telmo e Marius"] = {
1270192,
},
["Adorno do Protetor Kaldorei"] = {
1270193,
},
["Missão do Alto do Matador"] = {
1270194,
},
["Recolher Cômodo Quadrado Médio"] = {
1270196,
},
["Recolher Cômodo Octogonal Grande"] = {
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
["Berserker Primevo"] = {
1270241,
},
["Réplica Afiada"] = {
1270244,
},
["Evocar Centelha Arcana"] = {
1270247,
1285716,
},
["[DNT] Pylon Missle"] = {
1270256,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable + EmoteTalk (Hufton)"] = {
1270259,
},
["Paralisia Debilitante"] = {
1270264,
},
["AI Brain - Generic - NPCs Interact: Initiator Behavior (Hufton)"] = {
1270266,
},
["Cosmetic - Haranir - WABarrelWalk Carry - 11WE_WILDELVES_STORAGE_SACK05 [DNT]"] = {
1270271,
},
["Talho nos Olhos"] = {
1270276,
},
["[DNT] Harandir Ghost Effect - Friendly"] = {
1270280,
},
["Reanimar Mortos"] = {
1270281,
1270282,
1270283,
},
["Cela Escolhida Por Função"] = {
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
["Divisão do Caos"] = {
1270290,
},
["Marca do Místico"] = {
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
["Dispositivo de Reivindicação"] = {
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
["Herança da Ilha Errante"] = {
1270310,
},
["Retornar de Casa"] = {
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
["Glamour de Moedas Menor"] = {
1270333,
},
["Manacélula Volátil Recauchutada"] = {
1270337,
},
["Personalização de Patrulheiro Sombrio"] = {
1270347,
},
["Traje do Campeão Renegado"] = {
1270348,
},
["Imbuições Instintivas"] = {
1270350,
},
["Herança dos Lançanegra"] = {
1270355,
},
["Arrebentada Arcana"] = {
1270356,
},
["Orbe Selante"] = {
1270357,
1270391,
1270392,
1270393,
},
["Coletar Árvore de Flor da Primavera"] = {
1270358,
},
["Coletar Lago com Árvore de Flor da Primavera"] = {
1270359,
},
["Coletar Grrgol Fofinho Lavanda"] = {
1270360,
},
["Coletar Grrgol Fofinho Rosa"] = {
1270361,
},
["Coletar Grrgol Fofinho Dourado"] = {
1270362,
},
["Coletar Grrgol Fofinho Verde-limão"] = {
1270363,
},
["Coletar Grrgol Fofinho Laranja"] = {
1270364,
},
["Coletar Grrgol Fofinho Cerúleo"] = {
1270365,
},
["Coletar Grrgol Fofinho Azul-aliança"] = {
1270366,
},
["Coletar Grrgol Fofinho Vermelho-horda"] = {
1270367,
},
["Coletar Grrgol Fofinho Roxo"] = {
1270368,
},
["Coletar Grrgol Fofinho Verde"] = {
1270369,
},
["Coletar Grrgol Fofinho Vermelho"] = {
1270370,
},
["Coletar Grrgol Fofinho Azul"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Coletar Caldeirão Haranir Borbulhante"] = {
1270377,
},
["Coletar Caixote de Armazenamento Amani"] = {
1270378,
},
["[DNT] Send Event Hannan Flies"] = {
1270379,
},
["Coletar Caixote de Vime Amani"] = {
1270380,
},
["Coletar Cesta Amani Simples"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Coletar Cesta Amani Amarrada com Corda"] = {
1270383,
},
["Coletar Cesta de Oferenda Amani Rasgada"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Ozônio Disruptivo"] = {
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
["Lâmina Inigualável"] = {
1270413,
1270414,
1270416,
},
["Coleção de \"Tintas\" Caóticas de Leona"] = {
1270423,
},
["Coleção de Vitae Caóticas"] = {
1270424,
},
["12.0 Z3 - REUSE [DNT]"] = {
1270425,
},
["Corrupção Arterial"] = {
1270430,
},
["Agarrão Implacável"] = {
1270432,
},
["[DNT] Transition with Conv"] = {
1270437,
1270527,
1270558,
1271893,
},
["Raiva Desprendida"] = {
1270444,
1270448,
1270449,
1270476,
},
["Coletar Garrafa Arrolhada de Mistério Líquido"] = {
1270445,
},
["Influência Ancestral"] = {
1270446,
},
["Voz dos Ventos"] = {
1270447,
},
["Conhecimento Místico"] = {
1270450,
1270453,
},
["Aguilhões Pétreos"] = {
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
["Braseiro Místico do Umbromestre"] = {
1270459,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected (Hufton)"] = {
1270472,
},
["[DNT] Akil'zon Name Change - If Player Hasn't complete Quest"] = {
1270477,
},
["A Poção Mais Braba"] = {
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
["Reação Alquímica"] = {
1270506,
1270525,
1270526,
},
["[DNT] Spell Override Test"] = {
1270507,
},
["Rogar ao Espírito"] = {
1270510,
},
["Traje de Murloc Sobressalente"] = {
1270517,
},
["Colcha Voadora Confortável Fofinha"] = {
1270520,
},
["Colcha Voadora Confortável Zangadinha"] = {
1270521,
},
["Colcha Voadora de Bel'ameth Confortável"] = {
1270522,
},
["Colcha Voadora de Luaprata Confortável"] = {
1270523,
},
["Lodo Alquímico"] = {
1270524,
},
["Vulto Vingativo"] = {
1270541,
1270542,
},
["Colocando Tributo"] = {
1270545,
},
["Ping Cauldron Bunny [DNT]"] = {
1270549,
},
["Willie"] = {
1270553,
},
["Erupção de Ensopado"] = {
1270555,
},
["Cobertura!"] = {
1270561,
},
["Bagata Tóxica"] = {
1270562,
},
["Marca Vingativa"] = {
1270564,
1270588,
},
["[DNT] Prop Hunt - Match Quest - Warboard"] = {
1270570,
},
["Consumo Controlado"] = {
1270580,
1270582,
},
["Post Quest [DNT]"] = {
1270581,
},
["Abraço dos Naaru"] = {
1270583,
},
["Alvoroço Desenfreado"] = {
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
["Custódio Paciente"] = {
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
["Nova de Chamas"] = {
1270618,
1270620,
1282007,
1282011,
1286398,
},
["Chá Sereno"] = {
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
["Coletar Baú Caotiélfico Robusto"] = {
1270629,
},
["Desviador de Transbordamento"] = {
1270634,
},
["Carregar Espelho"] = {
1270637,
1270639,
1270640,
},
["Contrabando Vil"] = {
1270638,
},
["Entregar Peixe"] = {
1270649,
1270655,
},
["Indumentária: Induto do Alastrante"] = {
1270653,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected, Right Hand (Hufton)"] = {
1270654,
},
["Alimentar Oculeth"] = {
1270658,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Prev"] = {
1270662,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Next"] = {
1270663,
},
["Indumentária: Estilo do Ossífero"] = {
1270664,
},
["Brilho Espelhado"] = {
1270665,
},
["Supressão da Jaula"] = {
1270668,
},
["Indumentária: Roupa de Arqueomusgo"] = {
1270669,
},
["Indumentária: Armadura de Espinhos Indômita"] = {
1270670,
},
["Arsenal: Armamento da Raizilândia"] = {
1270671,
},
["Cloroceronte Vivaz"] = {
1270673,
},
["Cloroceronte Vívido"] = {
1270675,
},
["[DNT] PvP Match Participation"] = {
1270679,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Exit"] = {
1270682,
},
["Coletar Telha do Telhador de Vento Cortante"] = {
1270683,
},
["Coletar Pilha de Telhas do Telhador de Vento Cortante"] = {
1270684,
},
["Coletar Monte de Feno Minúsculo"] = {
1270685,
},
["Coletar Guindaste de Construção de Vento Cortante"] = {
1270686,
},
["Matar Passageiro 1"] = {
1270687,
},
["GENERIC - Adding a Curio to your collection"] = {
1270688,
},
["Pacto dos Nathrezim"] = {
1270690,
},
["Pacto dos Sátiros"] = {
1270691,
},
["Conversation: Riverscale [DNT]"] = {
1270694,
},
["[DNT] Talent Tree - Create Trait Config"] = {
1270696,
},
["Barreira Deformada"] = {
1270697,
},
["Curse Surge - Immunity Aura Cancelled [DNT]"] = {
1270700,
1270775,
},
["Avareza do Sanguinávido"] = {
1270701,
},
["Conclusão Célere"] = {
1270710,
1270843,
1270846,
},
["Euforia Violenta"] = {
1270717,
1270731,
},
["Concentração Mortal"] = {
1270718,
},
["Coletar Bigorna Amani"] = {
1270720,
},
["Coletar Bancada do Mestre Forjador Amani"] = {
1270721,
1306490,
},
["[DNT] Prop Hunt - Match Quest - Warboard 2"] = {
1270726,
},
["Soltar Espelho"] = {
1270732,
},
["Abrindo Tesouro do Viveiro"] = {
1270733,
},
["Coleira Sagrada"] = {
1270734,
},
["Agarrão Cósmico"] = {
1270735,
1270739,
1271457,
1271470,
1271471,
},
["Chave Roubada"] = {
1270736,
},
["Posições Avançadas"] = {
1270737,
},
["{DNT} cancel stolen key"] = {
1270738,
},
["Rede de Defesa"] = {
1270741,
},
["Asas do Caos"] = {
1270742,
},
["Moldagem de Peçonha"] = {
1270743,
1290345,
},
["Presa: Modo Difícil"] = {
1270744,
},
["Presa: Modo Pesadelo"] = {
1270745,
},
["Coletar Forja Amani"] = {
1270747,
},
["Coletar Caveira de Ritual Amani Incrustada de Esmeraldas"] = {
1270748,
},
["Coletar Crânio de Bagata Redimensionadora de Trambik"] = {
1270749,
},
["Coletar Espelho Artesanal Purificado"] = {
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
["Coletar Tapete da Mascote Querida"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Coletar Treliça de Madeira Robusta Pequena"] = {
1270758,
},
["Uivo Atordoante"] = {
1270764,
},
["Astúcia de Astalor"] = {
1270768,
},
["Mascar"] = {
1270771,
},
["Escudo da Autoridade"] = {
1270776,
},
["Cascata Corpórea"] = {
1270778,
1271378,
},
["Velecaos"] = {
1270779,
},
["Channel Necromancy [DNT]"] = {
1270780,
},
["[dnt] Void UseStanding"] = {
1270787,
},
["Marca do Indomado do Rei Mrgl-mrgl"] = {
1270788,
},
["[DNT] Misplaced Unit Despawn Timer (1 min)"] = {
1270792,
},
["[DNT] In Turn-in Area"] = {
1270793,
},
["Nexus de Sombra"] = {
1270801,
1270806,
1270807,
1276086,
1276092,
},
["Amarra-joias Radiante"] = {
1270804,
},
["Pedra de Regresso do Rapinante"] = {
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
["Seta de Inércia"] = {
1270819,
},
["[DNT] Cosmetic - Void Explosion Self"] = {
1270821,
},
["Roubar Feitiço Aprimorado"] = {
1270827,
},
["Intercession Player Check [DNT]"] = {
1270831,
},
["Cronograma Desativado"] = {
1270833,
},
["Sofá do Incontinental Bem Iluminado"] = {
1270836,
},
["Fase 1 do Cronograma"] = {
1270837,
},
["[DNT] Incapacitate Jaz'di"] = {
1270838,
},
["Coletar Cômodo Circular Diurno"] = {
1270839,
1290139,
},
["[DNT] Magnetic Re-pull Cooldown"] = {
1270844,
},
["Confluência de Mana"] = {
1270845,
},
["Remover Maldição Aprimorado"] = {
1270847,
},
["Vibe"] = {
1270849,
},
["[DNT] Consecutive Bounce Count"] = {
1270864,
},
["Pensamentos Capturados"] = {
1270872,
},
["Pacto de Prata chega em Luaprata"] = {
1270874,
1270880,
},
["Soldado com Ressentimento"] = {
1270876,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Spellbreaker"] = {
1270877,
},
["Emissor de Emoções V7"] = {
1270879,
},
["Espinhos Venenosos"] = {
1270882,
},
["Midnight: Fim da Jornada (Série 1)"] = {
1270883,
},
["Expelir Veneno"] = {
1270885,
},
["Convergência em Colapso"] = {
1270887,
1270888,
1270908,
},
["Louco de Peçonha"] = {
1270895,
1295657,
1311121,
1311122,
},
["Relic 04 - The Echoless Flame located - Cave Entrance POI Marker Controller [DNT]"] = {
1270897,
},
["Caçada Interminável"] = {
1270898,
1270900,
1270901,
1271092,
},
["Verificar Puxada"] = {
1270902,
},
["Pacotão de Brasões Aurorais do Aventureiro"] = {
1270905,
},
["Decrease Blessing by 10 - Self-Resurrect [DNT]"] = {
1270909,
},
["Algibeira Venerável de Brasões Aurorais do Veterano"] = {
1270910,
},
["Lançamento do Pacto de Prata"] = {
1270911,
},
["Ajuda de Dak'zor"] = {
1270917,
1270920,
},
["[DNT]Ignition"] = {
1270919,
},
["Impacto Rompe-estrela"] = {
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
["Portal da Arena da Chaga do Caos"] = {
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
["Defesa do Posto do Caos"] = {
1270959,
},
["Relic 04 - Containment Ward Beam from Bunny [DNT]"] = {
1270960,
},
["Entregar Arma"] = {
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
["Ornamentos de Fogo Solar"] = {
1270977,
},
["Divergência do Crepúsculo"] = {
1270980,
1270981,
1270982,
1270983,
},
["Temeridade do Fogo Solar"] = {
1270985,
1285051,
},
["Autoenvio de Ping para Opções de Ações Q04A"] = {
1270989,
},
["Q04A Collect Complete - Q04B Complete or Ready to Turn In"] = {
1270991,
},
["Manter a Formação!"] = {
1270994,
},
["Autoenvio de Ping para Opções de Ações Q04B"] = {
1270996,
},
["Q04B Collect Complete - Q04A Complete or Ready to Turn In"] = {
1270997,
},
["Q04B Collect Complete - Q04A Not Complete"] = {
1270999,
},
["Sinalizador Arcano"] = {
1271003,
},
["Golpes Gelados"] = {
1271004,
1271009,
},
["Gerar Focalizador de Meridiano"] = {
1271005,
1271021,
},
["Relic 04 - Containment Ward Beam from Morta'ka Clone [DNT]"] = {
1271006,
},
["[DNT] Voidwalker Transform VFX"] = {
1271015,
},
["Buscar Libertação"] = {
1271016,
},
["[DNT] Player Immune"] = {
1271018,
},
["[DNT] Player Immune Ends"] = {
1271022,
},
["Coletar Baú Fúngico"] = {
1271024,
},
["Coletar Cofre Abundante do Imersor"] = {
1271025,
},
["Coletar Tabernáculo do Crepúsculo"] = {
1271026,
},
["Deixar Forma de Consternador"] = {
1271027,
},
["Coletar Placa de Loja de Alquimia de Midnight"] = {
1271028,
},
["Coletar Placa de Loja de Ferraria de Midnight"] = {
1271029,
},
["Coletar Placa de Loja de Culinária de Midnight"] = {
1271030,
},
["Coletar Placa de Loja de Encantamento de Midnight"] = {
1271031,
},
["Coletar Placa de Loja de Engenharia de Midnight"] = {
1271032,
},
["Coletar Placa de Loja de Pescaria de Midnight"] = {
1271033,
},
["Coletar Placa de Loja de Herborismo de Midnight"] = {
1271034,
},
["Coletar Placa de Loja de Escrivania de Midnight"] = {
1271035,
},
["Coletar Placa de Loja de Joalheria de Midnight"] = {
1271036,
},
["Coletar Placa de Loja de Couraria de Midnight"] = {
1271037,
},
["Coletar Espólios do Guarda-núcleo"] = {
1271038,
},
["Coletar Relicário Enraizado"] = {
1271039,
},
["Céu Distorcido pelo Caos"] = {
1271041,
1271042,
1271043,
1271046,
1271052,
},
["Iniciar Atraso de Hakkar"] = {
1271056,
},
["Iniciar Hakkar"] = {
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
["Sobrecarga Divina"] = {
1271077,
},
["Colisão Explosiva"] = {
1271079,
1271080,
1271083,
},
["Infusão do Caos 1"] = {
1271082,
},
["Infusão do Caos 2"] = {
1271085,
},
["Capturado?"] = {
1271086,
},
["Infusão do Caos 3"] = {
1271087,
},
["Infusão do Caos 4"] = {
1271088,
},
["[DNT] Catchable Fish - Invis Aura"] = {
1271089,
},
["Garras Moedoras"] = {
1271099,
},
["Rugido Enfraquecedor"] = {
1271101,
},
["Aliança Terrana"] = {
1271104,
},
["Concentração Meditativa"] = {
1271105,
},
["Raio para Portal"] = {
1271107,
},
["[DNT] Quest Boss Kill Credit to Taplist"] = {
1271109,
},
["Lendário Deixe-me Enfrentá-lo a Sós: Nullaeus"] = {
1271114,
},
["Rugido Pequenininho"] = {
1271121,
},
["Vinha Sufocante"] = {
1271136,
},
["[DNT] Cancel Auras - Fish Caught"] = {
1271139,
},
["Raio Ocular Potencializado"] = {
1271144,
},
["Infestação Fúngica"] = {
1271151,
},
["Cuca-de-aracnante"] = {
1271154,
1271156,
1271407,
1281351,
1285013,
},
["Ramos de Sarça"] = {
1271158,
1271159,
1271160,
1271161,
1271307,
1271309,
},
["Passada Radical"] = {
1271162,
1285427,
1321053,
},
["Surto Real"] = {
1271168,
},
["Atordoamento Caótico"] = {
1271169,
},
["Emersão Ensombrecida"] = {
1271172,
1271202,
1271208,
},
["Carbonização"] = {
1271177,
1271335,
},
["Cria de Furiante Fundido com Caos"] = {
1271184,
},
["Furiante Fundido com Caos"] = {
1271189,
},
["Dádiva do Ascendente de Água"] = {
1271192,
},
["Sangue Rejuvenescedor"] = {
1271198,
},
["[DNT] Chasing Kill Thief"] = {
1271203,
1271204,
},
["Arriado"] = {
1271205,
},
["Cascata de Estrelas"] = {
1271206,
},
["Guinchado Isolante"] = {
1271209,
1271210,
},
["Corrente de Sonicaos Eterna"] = {
1271211,
},
["[DNT] Create Hawkstrider"] = {
1271212,
},
["Coletar Tapete Cenariano Arredondado"] = {
1271214,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Galáctico"] = {
1271215,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Galáctico"] = {
1271216,
},
["Indumentária: Armadura de Druida do Gladiador Galáctico"] = {
1271217,
},
["Indumentária: Armadura de Conjurante do Gladiador Galáctico"] = {
1271218,
},
["Indumentária: Armadura de Caçador do Gladiador Galáctico"] = {
1271220,
},
["Coletar Capacho de Pedra Domiciliar"] = {
1271224,
},
["Indumentária: Armadura de Mago do Gladiador Galáctico"] = {
1271227,
},
["Indumentária: Armadura de Monge do Gladiador Galáctico"] = {
1271230,
},
["Gerador de Energia Defeituoso"] = {
1271231,
},
["Indumentária: Armadura de Paladino do Gladiador Galáctico"] = {
1271232,
},
["Indumentária: Armadura de Sacerdote do Gladiador Galáctico"] = {
1271235,
},
["Módulo de Escudo com Defeito"] = {
1271237,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Indumentária: Armadura de Ladino do Gladiador Galáctico"] = {
1271239,
},
["Unidade de Reparo Defeituosa"] = {
1271240,
},
["Indumentária: Armadura de Xamã do Gladiador Galáctico"] = {
1271241,
},
["Iniciar Conquista"] = {
1271242,
},
["Indumentária: Armadura de Bruxo do Gladiador Galáctico"] = {
1271243,
},
["Indumentária: Armadura de Guerreiro do Gladiador Galáctico"] = {
1271244,
},
["Arsenal: Armas do Gladiador Galáctico"] = {
1271245,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Galáctico de Elite"] = {
1271246,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Galáctico de Elite"] = {
1271247,
},
["Indumentária: Armadura de Druida do Gladiador Galáctico de Elite"] = {
1271248,
},
["Indumentária: Armadura de Conjurante do Gladiador Galáctico de Elite"] = {
1271249,
},
["Indumentária: Armadura de Caçador do Gladiador Galáctico de Elite"] = {
1271250,
},
["Indumentária: Armadura de Mago do Gladiador Galáctico de Elite"] = {
1271251,
},
["Indumentária: Armadura de Monge do Gladiador Galáctico de Elite"] = {
1271252,
},
["Indumentária: Armadura de Paladino do Gladiador Galáctico de Elite"] = {
1271253,
},
["Indumentária: Armadura de Sacerdote do Gladiador Galáctico de Elite"] = {
1271254,
},
["Indumentária: Armadura de Ladino do Gladiador Galáctico de Elite"] = {
1271255,
},
["Indumentária: Armadura de Xamã do Gladiador Galáctico de Elite"] = {
1271256,
},
["Indumentária: Armadura de Bruxo do Gladiador Galáctico de Elite"] = {
1271257,
},
["Indumentária: Armadura de Guerreiro do Gladiador Galáctico de Elite"] = {
1271258,
},
["Arsenal: Armas do Gladiador Galáctico de Elite"] = {
1271259,
},
["Repulsão Poderosa"] = {
1271260,
},
["Crescente Penumbral"] = {
1271261,
},
["[DNT] Teleport to Facing"] = {
1271263,
},
["Modificador de Escala +40%"] = {
1271264,
},
["Polimorfia Rápida: Ovelha"] = {
1271265,
},
["Fazer uma Pergunta com Atraso"] = {
1271267,
},
["Coletar Cofre Kaldorei Ancestral"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Coletar Placa de Loja de Mineração de Midnight"] = {
1271270,
},
["Coletar Placa de Loja de Esfolamento de Midnight"] = {
1271271,
},
["Coletar Placa de Loja de Alfaiataria de Midnight"] = {
1271272,
},
["Coletar Caixa-forte Amani"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Coletar Tábua de Defumados de Harandar"] = {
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
["Busca Faminta"] = {
1271283,
1291444,
1291458,
},
["Resposta de Sacerdote"] = {
1271284,
},
["Generic  Response"] = {
1271285,
},
["Resposta de Bruxo + Caçador de Demônios"] = {
1271287,
},
["Heranças de Atal'Aman"] = {
1271291,
},
["[DNT] Unlearn"] = {
1271292,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteEat (Hufton)"] = {
1271293,
},
["Resposta de Paladino"] = {
1271295,
},
["Resposta de Conjurante"] = {
1271296,
},
["Mistura Ritual"] = {
1271298,
1271300,
1271302,
},
["Chamado Aquático"] = {
1271303,
},
["Alistar-se"] = {
1271304,
},
["Banho de Luar"] = {
1271305,
},
["Renunciar"] = {
1271306,
1271990,
},
["Dormir"] = {
1271308,
1295907,
},
["Raio para Portal 2"] = {
1271310,
},
["Beam to Portal 3 [DNT]"] = {
1271311,
},
["Beam to Portal 4 [DNT]"] = {
1271313,
},
["Dádiva de Eternus: Protetor"] = {
1271318,
},
["Banho de Sangue Primevo"] = {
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
["Dádiva de Eternus: Matador"] = {
1271324,
},
["Dádiva de Eternus: Salvador"] = {
1271325,
},
["[DNT] Reproduzir Cena"] = {
1271333,
},
["Sombra Asfixiante"] = {
1271341,
},
["Coletar Ovo de Fênix Abençoado"] = {
1271354,
},
["Sinal do Caos"] = {
1271355,
},
["[DNT] Wood Witch Cosmetic Channel"] = {
1271367,
},
["Force Hover and Loc Facing [DNT]"] = {
1271369,
},
["Intercessão Disponível"] = {
1271374,
},
["Trabalho Magistral: Baluarte"] = {
1271383,
},
["Destaque de Ressurreição de Batalha"] = {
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
["Iniciar Jornada de Arator"] = {
1271406,
},
["Martelo do Caos"] = {
1271409,
},
["[DNT] Tutorial Quest Complete"] = {
1271415,
},
["Sinalizador Abundante"] = {
1271425,
},
["Ímpeto Amplificado"] = {
1271431,
},
["Unlock Normal [DNT]"] = {
1271434,
},
["Trabalho Magistral: Arma"] = {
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
["Visual de Luta Condicionado"] = {
1271448,
1271452,
1271462,
},
["Estrangular Guarda"] = {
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
["Reflexo de Resplendor"] = {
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
["Coletar Mapa de Planejamento de Batalha dos Chagamedo"] = {
1271486,
},
["Coletar Travesseiro Haranir Firme"] = {
1271488,
},
["Coletar Travesseiro de Couro Haranir Macio"] = {
1271489,
},
["Coletar Cobertor Haranir Quente"] = {
1271490,
},
["Coletar Cogufenda Iridescente Fantasmagórico"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Coletar Jarro de Armazenamento Sin'dorei"] = {
1271493,
},
["Coletar Banquinho de Xilogravura"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Coletar Espeto de Cozinha do Mergulhador das Profundezas"] = {
1271496,
},
["Coletar Rede da Floresta de Zul'Aman"] = {
1271497,
},
["Coletar Barricada Marcada pelo Caos Galáctica"] = {
1271498,
},
["Coletar Prateleira de Zul'Aman de Três Andares"] = {
1271499,
},
["Coletar Moldura de Troféu Amani"] = {
1271500,
},
["Coletar Troféu de Caça Amani de Parede"] = {
1271501,
},
["Coletar Apoio de Armamento de Zul'Aman"] = {
1271502,
},
["Coletar Forja Florescente"] = {
1271503,
},
["Coletar Chamado de On'ohia"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Coletar Flecha Sibilante Haranir"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Coletar Poste de Vigília Dourado"] = {
1271509,
},
["Coletar Lanterna de Chamas Santificadas"] = {
1271510,
},
["Exposição ao Núcleo"] = {
1271511,
},
["Coletar Monte de Musgo de Floraluz"] = {
1271512,
},
["Coletar Comedouro de Pássaros Rutaani"] = {
1271515,
},
["Coletar Fonte de Pássaros Rutaani"] = {
1271516,
},
["Coletar Poleiro de Pássaros Rutaani"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Coletar Totem Ritualístico Amani"] = {
1271519,
},
["Tirânica"] = {
1271524,
},
["Astúcia de Xal'atath"] = {
1271525,
},
["TEST - Underwater Walking"] = {
1271536,
},
["Queimar Incenso"] = {
1271538,
1271548,
},
["AI Brain - TwilightsBlade - Spell Visual: ChannelCastOmniUp (Hufton)"] = {
1271539,
},
["Desmembramento Total"] = {
1271540,
},
["Respirômetro - 5%"] = {
1271541,
1271542,
1271544,
},
["Incenso Protetor"] = {
1271545,
},
["[DNT] 12.0 Dungeon - Voidscar Arena - Sound Squisher"] = {
1271546,
},
["Falcão-agulha Vil"] = {
1271549,
},
["20 Energy on Melee Hit [DNT]"] = {
1271550,
1271551,
},
["Golpe Ressoante"] = {
1271553,
},
["Coletar Telhado Durotar de Casa de Cachorro Marauvilhosa"] = {
1271555,
},
["Coletar Telhado Canto Eterno de Casa de Cachorro Marauvilhosa"] = {
1271556,
},
["Avançar Missão"] = {
1271557,
1271597,
1271708,
},
["Coletar Telhado Umbravale de Casa de Cachorro Marauvilhosa"] = {
1271558,
},
["Coletar Baú de Gelo Portátil Resistente"] = {
1271559,
},
["Coletar Garrafa Arrolhada Alta de Mistério Líquido"] = {
1271560,
},
["Coletar Garrafa Arrolhada Baixa de Mistério Líquido"] = {
1271561,
},
["Coletar Presente de Guilnéas Preservado"] = {
1271562,
},
["Coletar Gaiola de Azulão Dourada"] = {
1271563,
},
["Coletar Tabela e Aro de Basquete"] = {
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
["Golpes Desestabilizadores"] = {
1271577,
1271579,
1284963,
},
["[DNT] Vendors Visited - Cover"] = {
1271578,
},
["Cadáver Atordoado pelo Caos"] = {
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
["Limpanndo"] = {
1271602,
},
["Esfola"] = {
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
["Aparador em Perda Fásica"] = {
1271633,
},
["Garra Gêmea"] = {
1271635,
1271636,
1271657,
},
["Sombra do Caos"] = {
1271650,
1271653,
1271658,
},
["[DNT] Ribbon, Medium"] = {
1271651,
},
["Armadilha de Ruptura"] = {
1271661,
1271662,
1271671,
1271692,
},
["Fúria da Estrela"] = {
1271663,
},
["Ping de Campanha de Decimus"] = {
1271669,
1271752,
},
["Modo de Guerra Verificado"] = {
1271673,
1271675,
},
["Bomba Umbrosa"] = {
1271678,
1271679,
1271690,
1282138,
},
["Chapéu-rubro Lunático"] = {
1271680,
1287298,
},
["Fome Perversa"] = {
1271681,
},
["Que Voe!"] = {
1271682,
},
["Acalmar Falcostruz"] = {
1271685,
},
["Potencialização de Drenar Vida"] = {
1271689,
},
["Alma Fortificada"] = {
1271694,
},
["Moreia de Mana Desvinculada"] = {
1271698,
},
["Potencialização de Pedra de Vida"] = {
1271699,
},
["Cosmetic - Talk Set, Upper [DNT]"] = {
1271700,
1271701,
},
["12.0.5 Event - Prop Hunt - ADMIN"] = {
1271706,
},
["Decifrar Runas"] = {
1271713,
1271714,
},
["Coletar Mesa de Jantar Amani"] = {
1271716,
},
["Coletar Braseiro Pendente Amani"] = {
1271717,
},
["Coletar Tocha de Viajor Amani"] = {
1271718,
},
["Coletar Altar Ritualístico Amani"] = {
1271719,
},
["Coletar Incensório Amani"] = {
1271720,
},
["Coletar Tambor de Guerra Amani"] = {
1271721,
},
["Coletar Semblante de Pedra Amani Colossal"] = {
1271722,
},
["Coletar Braseiro da Luz Caótica"] = {
1271723,
},
["Coletar Boneco de Treinamento do Caos Cósmico"] = {
1271724,
},
["Cusparada Entrópica"] = {
1271725,
},
["Coletar Painel de Controle Domanaar"] = {
1271726,
},
["Coletar Cristal de Evocação do Caos Cósmico"] = {
1271727,
},
["Coletar Barril Cósmico"] = {
1271728,
},
["Coletar Caixote do Caos Cósmico"] = {
1271730,
},
["Coletar Baú do Caos Cósmico"] = {
1271731,
},
["Coletar Orbe Gravitacional do Caos Cósmico"] = {
1271732,
},
["Coletar Orbe do Caos Cósmico"] = {
1271733,
},
["Coletar Orbe do Comandante Galáctico"] = {
1271734,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Runa de Ancoragem"] = {
1271737,
},
["Seta de Angústia"] = {
1271741,
},
["Cutilada Rodopiante"] = {
1271744,
},
["Devorar Agonia"] = {
1271745,
1271746,
},
["Chuva Entrópica"] = {
1271747,
1271750,
1271751,
1271756,
1281952,
1281955,
1281957,
},
["Investida Cósmica"] = {
1271769,
},
["diver test"] = {
1271772,
},
["Carregar Aquário de Caranguejo"] = {
1271776,
1271780,
},
["Céus de Pa'kul"] = {
1271778,
},
["[DNT] Port to Dornogal"] = {
1271779,
},
["Coletar Riquixá Laqueado do Kun-Lai"] = {
1271782,
},
["Coletar Ídolo Entalhado de Akil'zon, Loa da Vitória"] = {
1271784,
},
["Coletar Estandarte Cósmico Ornado"] = {
1271785,
},
["Coletar Banheira Élfica Elegante"] = {
1271786,
},
["Coletar Banheira Élfica Elegante Vazia"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Praga da Exaustão"] = {
1271800,
1272126,
1272127,
},
["Play RTC: CH 5 Q04 Zul'jarra Is Healed (LQM)"] = {
1271801,
},
["Praga das Línguas"] = {
1271802,
1272122,
1272123,
},
["Rastejante Enlouquecido pelo Caos"] = {
1271804,
},
["[DNT] Break Stun"] = {
1271805,
},
["Coletar Divisória Pandarênica Dourada"] = {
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
["Alto do Matador"] = {
1271821,
1271822,
},
["Set Partner Var TEST (Hufton)"] = {
1271837,
},
["Feridas Exacerbantes"] = {
1271839,
},
["Razeshi C."] = {
1271843,
},
["Laresporo do Micomante"] = {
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
["[DNT] Teleport to Sunken Temple"] = {
1271889,
},
["[DNT] Bench Delay 3 seconds"] = {
1271890,
},
["[DNT] Phase-Lost Furniture Drop-off Ping"] = {
1271899,
},
["Coletar Visor Zapmaster 3000"] = {
1271900,
},
["[DNT] Wrong Object Warning"] = {
1271902,
},
["Destaque de Fúria Celeste"] = {
1271904,
},
["[DNT] Housing - Tutorials - Push Back to Adventure"] = {
1271905,
},
["[DNT] Remove Object Aura"] = {
1271906,
},
["Destaque de Intelecto Arcano"] = {
1271907,
},
["Destaque de Brado de Batalha"] = {
1271909,
},
["Destaque da Marca do Indomado"] = {
1271910,
},
["Palavra de Poder: Destaque de Fortitude"] = {
1271911,
},
["Destaque de Bênçãos do Bronze"] = {
1271912,
},
["Cleanup After Cutscene SFO [DNT]"] = {
1271916,
},
["Toque Santificado"] = {
1271918,
1271945,
},
["[DNT] Turn-in Trigger: Cradenza"] = {
1271922,
},
["New Warrior Talent [NYI]"] = {
1271924,
},
["Coletar Capacho Naturalmente Elegante"] = {
1271935,
},
["Coletar Vaso e Flores Adornados com Simplicidade"] = {
1271936,
},
["Zagaieiro"] = {
1271948,
1277104,
1277108,
},
["Escudo do Sacrifício"] = {
1271958,
1273829,
},
["Iniciar Ponto de Apoio"] = {
1271965,
},
["Cuspe de Gema"] = {
1271966,
1271968,
1271969,
},
["Vitória Dominante"] = {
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
["Evocar Comerciante de Imersão"] = {
1271978,
1271983,
1271984,
},
["Salto do Campeão"] = {
1271985,
},
["Projeção Ren'dorei"] = {
1271986,
},
["Voldy"] = {
1271988,
},
["Saída do Alto do Matador - Remover Prompt de Modo de Guerra"] = {
1271989,
1278112,
},
["Travesseiro em Perda Fásica"] = {
1271991,
},
["Travessa de Queijo em Perda Fásica"] = {
1271992,
},
["Flamingo de Jardim em Perda Fásica"] = {
1271993,
},
["Cadeira Feita à Mão em Perda Fásica"] = {
1271994,
},
["Panela em Perda Fásica"] = {
1271995,
},
["Candelabro em Perda Fásica"] = {
1271996,
},
["Diários em Perda Fásica"] = {
1271997,
},
["Marido em Perda Fásica"] = {
1271998,
},
["[DNT] Turn-in Trigger: Pillow"] = {
1271999,
},
["Tecendo Novamente Objetos Desprendidos"] = {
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
["Encanamento Etéreo"] = {
1272036,
},
["Tecnologia Etérea"] = {
1272037,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Coletar Caixa de Correio do Totem do Trovão"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Coletar Tapeçaria Amani Cerúlea"] = {
1272042,
},
["Coletar Tapeçaria Amani Verde-vinha"] = {
1272043,
},
["Coletar Tapeçaria Amani Couro-do-solo"] = {
1272044,
},
["Coletar Tocha Caotiélfica"] = {
1272045,
},
["Coletar Fogueira de Acampamento do Caos Cósmico"] = {
1272046,
},
["Coletar Tapeçaria Amani Azul"] = {
1272047,
},
["Coletar Tapeçaria Amani Verde"] = {
1272048,
},
["Coletar Tapeçaria Amani Marrom"] = {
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
["Coletar Cela de Detenção Vinculada ao Caos"] = {
1272054,
},
["Coletar Gorja do Caos Entrópico"] = {
1272055,
},
["Coletar Caixote de Armazenamento Domanaar Aberto"] = {
1272056,
},
["Coletar Caixote de Armazenamento Domanaar Reforçado"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Coletar Cristal de Tormento do Imperador"] = {
1272060,
},
["Coletar Ovo de Trígora Voltaica"] = {
1272061,
},
["Coletar Engenho Ritual da Hoste Devoradora"] = {
1272063,
},
["Lâmina do Traidor"] = {
1272065,
1272080,
1273800,
},
["12.0 Z3 - Legends - Relic 07 - Course Client Scene - Delayed Boss Whisper to Mount Up [DNT]"] = {
1272070,
},
["Coletar Barricada Caotiélfica Robusta"] = {
1272087,
},
["Coletar Barril Caotiélfico"] = {
1272088,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Base01.m2"] = {
1272089,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Bomb01.m2"] = {
1272090,
},
["Crisol das Energias Erráticas"] = {
1272091,
},
["Pelego de Guardião"] = {
1272094,
1272097,
},
["Velocidade Trovejante"] = {
1272101,
},
["[DNT] Twilight Cultist Garb"] = {
1272103,
},
["Disfarce Astuto"] = {
1272108,
1273896,
},
["Enganado"] = {
1272110,
},
["[DNT] Scale for Void Assaults"] = {
1272111,
},
["Curse Surge 05 - Scenario Aura"] = {
1272121,
},
["Adaga Entorpecente"] = {
1272125,
},
["Concocção Paralisante"] = {
1272132,
1272142,
1272146,
},
["Play RTC: CH 5 Q07 Epilogue (LQM)"] = {
1272134,
},
["Recarregamento Veloz"] = {
1272136,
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
["Dádiva da Velocidade"] = {
1272148,
1279743,
1279747,
1279752,
},
["Criação de Lâminas"] = {
1272153,
},
["Surto Primevo"] = {
1272154,
},
["Apagar Vela"] = {
1272157,
},
["Bolsa de Silte de Luz Caótica do Imersor"] = {
1272164,
},
["Filhote Brasalado"] = {
1272165,
},
["Energia Universal"] = {
1272175,
},
["Coletar Banco de Ardósia Amani"] = {
1272177,
},
["Bandeira da Vitória Galáctica"] = {
1272178,
},
["Pulso Excentro-Mágico - Não Comprado"] = {
1272179,
},
["Fazer Chamariz - Não Comprado"] = {
1272180,
},
["Encantar Chamariz - Não Comprado"] = {
1272181,
},
["Coletar Cavalete de Armas Caotiélfico"] = {
1272186,
},
["Coletar Baú Caotiélfico Robusto Aberto"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Coletar Algibeira do Viajante Cósmico"] = {
1272191,
},
["Coletar Tenda Pináculo Ren'dorei"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Disfarce Parcial de Sectário do Crepúsculo"] = {
1272225,
1272226,
},
["Disfarce Finalizador"] = {
1272227,
},
["Pegando Capucho"] = {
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
["Infusão Calcinante"] = {
1272260,
},
["[DNT] Clear Auras - Complete"] = {
1272264,
},
["Garras Mutilantes"] = {
1272265,
},
["Segurando Foguetinho"] = {
1272267,
1280563,
},
["Sangrangustiar"] = {
1272269,
1272270,
1272272,
1272297,
},
["Manto Umbrático"] = {
1272271,
1272582,
},
["PH: Prop Hunt - Battlefield - 20 players (4v4)"] = {
1272276,
},
["[DNT] Spawn Stolen Red Present - Tutorial Version"] = {
1272278,
},
["Devolvendo Foguetinho"] = {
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
["Esmigalhado"] = {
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
["Escudo Abençoado pela Luz"] = {
1272298,
},
["Bênção da Potência"] = {
1272300,
1272321,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 01 Jump Charge Dest Extended [DNT]"] = {
1272302,
},
["[DNT] Titanic Failsafe Scene"] = {
1272304,
},
["Ritual Cósmico"] = {
1272307,
},
["Conservação Energética"] = {
1272308,
},
["[DNT] Local Vehicle - Carrying on Back (Cradenza)"] = {
1272309,
},
["Planagem Necrótica"] = {
1272314,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 02 Splash Visual [DNT]"] = {
1272316,
},
["Necromancia Crepuscular"] = {
1272319,
},
["Estouro Concentrado"] = {
1272320,
1284941,
1284947,
1284948,
},
["AI Brain - Generic - Spell Visual: Sleep, 2 min"] = {
1272323,
},
["Espuma Primordial"] = {
1272325,
1272344,
1280096,
},
["Potencial Atingido"] = {
1272326,
},
["test (hufton)"] = {
1272330,
},
["Vórtice Estelar"] = {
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
["Bênção do Zelo"] = {
1272350,
1272353,
1272388,
},
["Bênção de Ori'kassi"] = {
1272351,
},
["Palavras do Sábio"] = {
1272352,
},
["Coletar Cômodo Quadrado Grande"] = {
1272357,
},
["Percepção do Profeta"] = {
1272359,
},
["[DNT] Run \"Time to Go Home\" after delay"] = {
1272361,
},
["[DNT] Time to Go Home"] = {
1272362,
},
["Visão Expansiva"] = {
1272363,
},
["Foco Cego"] = {
1272364,
},
["Coletar Portão dos Esgotos de Dalaran"] = {
1272373,
},
["Coletar Tapete de Escaravelho Enrolado"] = {
1272374,
},
["Coletar Estandarte com Anéis do Aspirante"] = {
1272375,
},
["Potência Celestial"] = {
1272376,
},
["Coletar Prateleira de Parede de Valdrakken"] = {
1272377,
},
["Espírito Zeloso"] = {
1272380,
1272423,
1272425,
1276243,
1276476,
1276713,
1276719,
},
["Travessia Estelar"] = {
1272384,
1272458,
1279704,
1279705,
},
["Curse Surge 04 - Scenario Aura"] = {
1272385,
},
["Coletar Grrgol Fofinho Verde-mar"] = {
1272391,
},
["Coletar Grrgol Fofinho Castanho"] = {
1272392,
},
["Coletar Grrgol Fofinho Linhaça"] = {
1272393,
},
["Coletar Grrgol Fofinho Sanguíneo"] = {
1272394,
},
["Coletar Grrgol Fofinho Chiclete"] = {
1272396,
},
["Coletar Grrgol Fofinho Violeta"] = {
1272397,
},
["Coletar Grrgol Fofinho Verde-oliva"] = {
1272398,
},
["Coletar Grrgol Fofinho Ameixa"] = {
1272399,
},
["Coletar Grrgol Fofinho Tangerina"] = {
1272400,
},
["Coletar Grrgol Fofinho Safira"] = {
1272401,
},
["Coletar Grrgol Fofinho Trevo"] = {
1272402,
},
["Coletar Grrgol Fofinho Pêssego"] = {
1272403,
},
["Coletar Janela do Jardim Verdejante"] = {
1272404,
},
["Tridente de Choque"] = {
1272408,
1280255,
1280256,
1280257,
1280263,
1280285,
},
["Caoticado"] = {
1272410,
},
["[DNT] Local Vehicle - Carrying on Back (Husband)"] = {
1272414,
},
["Espiral de Fogo Solar"] = {
1272415,
},
["Contemplar o Abismo"] = {
1272416,
},
["Investida Caótica"] = {
1272422,
1272778,
},
["Avatar da Retaliação"] = {
1272426,
},
["Avatar da Ira"] = {
1272427,
},
["Avatar da Proteção"] = {
1272428,
},
["Blocos de Minério"] = {
1272429,
1272433,
1275965,
1275967,
},
["Lâminas da Forja da Alma"] = {
1272432,
},
["Preparando Sais"] = {
1272438,
1273026,
},
["[DNT] Kill Credit: Helped Retrieve Objects"] = {
1272442,
},
["Enraizar a Si Mesmo e Invis (Permanente)"] = {
1272445,
},
["Transferência de Chi"] = {
1272452,
1272454,
},
["Instinto Volátil"] = {
1272453,
1272462,
},
["Couraça de Ultradon"] = {
1272460,
},
["Sinalização de Pacote Interdimensional"] = {
1272463,
},
["Chute Extra"] = {
1272464,
},
["Espírito do Reparador"] = {
1272471,
},
["Avatar Sagrado"] = {
1272478,
1272489,
},
["Badalo Cósmico"] = {
1272479,
},
["Sino Cósmico"] = {
1272482,
},
["Coletar Ampola Sin'dorei Esmaltada"] = {
1272499,
},
["Coletar Tocha do Concílio das Sombras"] = {
1272500,
},
["Coletar Engrenagem Multifunção Redimensionável"] = {
1272501,
},
["Coletar Geringonça de Defesa Domiciliar"] = {
1272502,
},
["Coletar Sacola de Estrangulalga"] = {
1272504,
},
["Coletar Arandela Solar de Dalaran"] = {
1272505,
},
["Coletar Parede de Trens Alegre de Fazquebrinca"] = {
1272506,
},
["Coletar Sela Sobressalente Guilneana"] = {
1272507,
},
["Coletar Estandarte Coração da Floresta"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Coletar Berço Ígneo de Zul'Aman"] = {
1272511,
},
["Coletar Braseiro de Tumba Bagateado"] = {
1272512,
},
["Coletar Bagata de Proteção Amani"] = {
1272513,
},
["Coletar Canoa de Pesca Amani"] = {
1272514,
},
["Coletar Remo Amani Desgastado"] = {
1272515,
},
["Coletar Saco de Dormir Caotiélfico"] = {
1272516,
},
["Coletar Mostruário de Badulaques Auspicioso"] = {
1272517,
},
["Coletar Escrivaninha do Mestre Escriba Auspiciosa"] = {
1272518,
},
["Coletar Árvore da Fortuna Auspiciosa"] = {
1272519,
},
["Coletar Lanterna de Carpa Dourada Auspiciosa"] = {
1272520,
},
["Coletar Leão Imperial Auspicioso"] = {
1272521,
},
["Cuspe Rasteiro"] = {
1272527,
1273159,
},
["Spawn Orb [DNT]"] = {
1272537,
},
["Prateleira de Parede de Valdrakken"] = {
1272572,
},
["[DNT] Destroy Summoning Pylon Cosmetic"] = {
1272573,
},
["[DNT] Ping Reinforcements"] = {
1272574,
},
["Estandarte Coração da Floresta"] = {
1272575,
},
["Brannovisão 3000"] = {
1272576,
},
["Estandarte com Anéis do Aspirante"] = {
1272578,
},
["Véu Umbrático"] = {
1272579,
},
["Sela Sobressalente Guilneana"] = {
1272580,
},
["Noite de Tempestade"] = {
1272583,
},
["Tapete de Escaravelho Enrolado"] = {
1272588,
},
["[dnt] Q03 - salt ai cast trigger"] = {
1272589,
},
["Tempestades de Vidência"] = {
1272590,
1272592,
1280911,
1280912,
},
["Borrãostejante"] = {
1272598,
},
["Fervor Sagrado"] = {
1272609,
1272666,
},
["[DNT] Gossip Cooldown Aura"] = {
1272610,
},
["[dnt] 12.0 Z1 - Q03 - Extra Action Button Aura (DAS)"] = {
1272612,
},
["Arandela Solar de Dalaran"] = {
1272614,
},
["Limpar Traje de Transmogrificação"] = {
1272615,
1283375,
},
["Canalizar Angústia"] = {
1272616,
},
["Empurrar Voador"] = {
1272650,
1291123,
},
["Miasma Fissural"] = {
1272653,
},
["Varrer"] = {
1272658,
},
["[DNT] Detect Invis - Quest Zone-Specific 1"] = {
1272661,
},
["Portão dos Esgotos de Dalaran"] = {
1272662,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Full Round [MARKER]"] = {
1272663,
},
["Parede de Trens Alegre de Fazquebrinca"] = {
1272676,
},
["Arma do Vento"] = {
1272678,
},
["Atração Aquática"] = {
1272679,
},
["Masmorra: Pico dos Correventos"] = {
1272680,
},
["Impacto Rastejante"] = {
1272683,
},
["Agilidade Marcial"] = {
1272685,
},
["Geringonça de Defesa Domiciliar"] = {
1272688,
},
["Rasgo Dilacerante"] = {
1272689,
1272726,
},
["Agitador de Angústia de Astalor"] = {
1272690,
1272693,
1272720,
},
["Visão Umbrática"] = {
1272691,
},
["[DNT] Umbral Sight - Distract"] = {
1272692,
},
["Pisão de Zênite"] = {
1272694,
1272696,
1291484,
},
["FX Testing - Enchant Visual [DNT]"] = {
1272695,
},
["Angústia Agitada"] = {
1272698,
},
["Espírito do Vingativo"] = {
1272699,
},
["Espírito do Defensor"] = {
1272700,
},
["[DNT] Misplaced Unit Despawn Timer (30 sec)"] = {
1272706,
},
["Engrenagem Multifunção Redimensionável"] = {
1272707,
},
["Channel: Shadow Necromancy Ball (With Pool) [DNT]"] = {
1272709,
},
["Ampola Sin'dorei Esmaltada"] = {
1272712,
},
["Channel: Void Necro Hands [DNT]"] = {
1272714,
},
["Sacola de Estrangulalga"] = {
1272715,
},
["Revelar Inimigos Ocultos"] = {
1272717,
},
["Masmorra: Travessa do Assassino"] = {
1272718,
},
["Teach Taxi Nodes - Founders Point - (POC)"] = {
1272721,
1272943,
1272944,
},
["Tocha do Concílio das Sombras"] = {
1272723,
},
["Teach Taxi Nodes - Razorwind Shores - (POC)"] = {
1272724,
},
["Masmorra: Terraço dos Magísteres"] = {
1272725,
},
["Masmorra: Cavernas de Maisara"] = {
1272727,
},
["Teach Taxi Nodes - Both Neighborhoods - (POC)"] = {
1272728,
},
["Masmorra: Covil de Nalorakk"] = {
1272730,
},
["Masmorra: O Vale Ofuscante"] = {
1272731,
},
["[DNT] Launch Threshold Breadcrumb"] = {
1272732,
},
["[DNT] To Launch or Not to Launch Breadcrumb"] = {
1272733,
},
["Masmorra: Arena da Chaga do Caos"] = {
1272734,
},
["Masmorra: Ponto de Nexus Xenas"] = {
1272735,
},
["Aura de Correção de Moradia"] = {
1272741,
},
["Aparecendo"] = {
1272745,
},
["<DNT> Quest Credit"] = {
1272751,
1272752,
1272835,
1272839,
},
["Proteção de Luz"] = {
1272756,
1272769,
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
["Golpes Singulares"] = {
1272770,
},
["Wall 1 Trigger"] = {
1272774,
},
["Perscrutadores do Crepúsculo"] = {
1272775,
},
["Evocações 101"] = {
1272780,
1273875,
},
["Presa de Tigre"] = {
1272781,
},
["Ascensão Peçonhenta"] = {
1272782,
1272784,
},
["[DNT] AoE Un-Phase"] = {
1272783,
},
["Provações do Caçador de Florafauna"] = {
1272785,
},
["[dnt] Anguish Channeling / Precast"] = {
1272786,
},
["[DNT] Talking Head: ZA Scenario C1 S3"] = {
1272788,
},
["Cultivo de Almas"] = {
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
["Coletar Mistura do Alquimista Arakkoano"] = {
1272805,
},
["Coletar Garrafa do Alquimista Arakkoano"] = {
1272806,
},
["[DNT] Talking Head: ZA Scenario C4 S2"] = {
1272807,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["+1000 de Aura"] = {
1272811,
},
["Estouro Abissal"] = {
1272815,
1272820,
},
["Cativado"] = {
1272816,
},
["Consumir Aprimorado"] = {
1272817,
},
["Arranhão Infeccioso"] = {
1272824,
},
["Espírito Chamuscado"] = {
1272832,
},
["+10000 de Aura"] = {
1272833,
},
["Aura Máxima"] = {
1272834,
},
["-10000 de Aura"] = {
1272841,
},
["Lâmina Umbrática"] = {
1272842,
},
["Tradição dos Haranir"] = {
1272845,
},
["Raiva Aln-lucinada"] = {
1272846,
},
["Evocações 404"] = {
1272848,
1273856,
},
["Gume do Iniciador"] = {
1272849,
1272850,
},
["Normal Prey Kill Cleanup [DNT]"] = {
1272851,
},
["Grifo Capelo"] = {
1272853,
},
["Medusa"] = {
1272858,
1302962,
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
["Coletar Mesa Subterrânea Decorada"] = {
1272869,
},
["Coletar Barraca de Trocas de Argília"] = {
1272870,
},
["Coletar Tigela de Argília de Cerâmica"] = {
1272871,
},
["Coletar Velas Zaralek"] = {
1272872,
},
["Coletar Arco de Argília"] = {
1272873,
},
["Coletar Jarra Farim Pegajosa"] = {
1272874,
},
["Coletar Carrinho de Caracol Zaralek"] = {
1272875,
},
["Coletar Incenso de Cheiro Forte"] = {
1272876,
},
["Coletar Mesa Subterrânea Pouco Decorada"] = {
1272877,
},
["Coletar Panela Circular de Argília"] = {
1272878,
},
["Coletar Balde de Kilnmestre"] = {
1272879,
},
["[DNT] Destroy Summoning Pylon - Ping Bunny"] = {
1272898,
},
["[DNT] Niffen Loamm Wheelpot"] = {
1272901,
},
["Dissimulação Ilusória"] = {
1272903,
1272933,
1272935,
1272972,
1273098,
},
["Ferida do Caos"] = {
1272936,
},
["Poder Primordial"] = {
1272937,
1272950,
},
["[dnt] Dispel Magic Visuals"] = {
1272938,
},
["Flor-do-meridiano Telúrica"] = {
1272939,
1272942,
},
["[DNT] Niffen Loamm Wheelpot - Giant"] = {
1272940,
},
["[dnt] Summon Coalesced Anguish"] = {
1272945,
},
["Olho de Antenoriano"] = {
1272946,
1272948,
1273005,
1273121,
},
["Determinação do Persegue-peixes"] = {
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
["Caçador de Demônios Elfo Caótico"] = {
1272958,
},
["Curse Surge 02 - Scenario Aura"] = {
1272961,
},
["Estágio Dois"] = {
1272966,
1280127,
},
["[DNT] Void Power - Update Stacks"] = {
1272969,
},
["Tentáculos Cósmicos"] = {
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
["A Umbravia - Cabeça Falante de Thalyssra - Passo 2"] = {
1272985,
},
["A Umbravia - Cabeça Falante de Thalyssra - Passo 3"] = {
1272986,
},
["A Umbravia - Cabeça Falante de Thalyssra - Passo 4"] = {
1272987,
},
["Matador Preciso"] = {
1272989,
},
["12.0.0 [BEH] Holy Bolt Volley - IGC"] = {
1272992,
},
["Membrana Mucosa Fresca"] = {
1272996,
},
["Provisões para a Tempestade do Caos"] = {
1272997,
},
["Essenciais de Fim de Jogo"] = {
1272998,
},
["Coletar Cômodo Circular Noturno"] = {
1273003,
1276735,
},
["Impacto da Barragem de Veneno"] = {
1273014,
},
["Rápido e Silencioso"] = {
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
["Guincho Aterrorizante"] = {
1273034,
},
["Mortes em Massa"] = {
1273035,
},
["Arremessar Caveira"] = {
1273036,
1291574,
},
["Arremessar o Outro Braço"] = {
1273037,
1291601,
},
["Coletar Jogo de Tabuleiro \"Hol'da\""] = {
1273056,
},
["Reforços Sagrados"] = {
1273058,
1273066,
},
["Garrafa do Alquimista Arakkoano"] = {
1273064,
},
["Mistura do Alquimista Arakkoano"] = {
1273070,
},
["Execução em Massa"] = {
1273075,
},
["Portal para Eternévoa"] = {
1273076,
},
["Portal para Argília"] = {
1273078,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["[DNT] Blood Pool"] = {
1273080,
1277897,
},
["Submeter-se a Astalor"] = {
1273088,
},
["[dnt] 12.0 Z1 - Q06 - Extra Action Button Aura (DAS)"] = {
1273090,
},
["Escudo de Bruma Aquosa"] = {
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
["Golpe do Guerreiro da Luz"] = {
1273099,
},
["<DNT> Egg Warning"] = {
1273100,
1273111,
},
["Complete Ingredients Task - Blessing Increase Cover Spell (ERW)"] = {
1273101,
},
["Medalhão de Lince da Sorte"] = {
1273106,
},
["Indumentária: Vestimenta Carmesim do Cortesão"] = {
1273109,
},
["[DNT] Event Complete - Push Loot"] = {
1273127,
},
["Kai"] = {
1273131,
},
["Coletar Portal de Deslocamento Desativado do Consórcio"] = {
1273136,
},
["Coletar Grude Farim Substancial"] = {
1273137,
},
["Coletar Pedestal com Braseiro de Zul'Aman"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Blessing Visual - Soul Missile [DNT]"] = {
1273142,
},
["Intuição Mortal"] = {
1273147,
1277131,
1277134,
1277136,
},
["Tenacidade Inabalável"] = {
1273148,
},
["(DNT) Arcantina 08 - Nisha and Cyrus"] = {
1273151,
},
["Caminho da Estrela Cadente"] = {
1273154,
},
["Cortada do Raptor!"] = {
1273155,
1275630,
},
["Monódia da Morte"] = {
1273158,
1273375,
1286915,
},
["Presença Necrótica"] = {
1273161,
},
["[DNT] Shoot - Recoil"] = {
1273162,
},
["Potencialização de Estilhaço do Flagelo"] = {
1273298,
},
["[dnt] Q06 Periodic Anguish Missiles Aura"] = {
1273299,
},
["[dnt] 12.0 Z1 - Prey Linear - Q06 - Periodic Anguish at Player"] = {
1273300,
},
["Velocidade da Vitória"] = {
1273301,
},
["[dnt] Player Channels Onto Crystal with Astalor"] = {
1273307,
1273310,
},
["Aquecido por Fogo Frio"] = {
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
["Caça Perpétua"] = {
1273319,
},
["Fazer sua Oferenda"] = {
1273321,
},
["Chama do Éter"] = {
1273322,
},
["[DNT] Make Offering Boss Emote"] = {
1273325,
},
["Persista!"] = {
1273331,
1283780,
},
["Hibernação"] = {
1273333,
},
["Fluxo Relaxante"] = {
1273337,
1286521,
},
["Momento de Simplicidade"] = {
1273340,
},
["Travamento de Destaque de Bônus de Raide"] = {
1273352,
},
["AI Brain - Generic - Spell Visual: Flight Touchdown [SitGroundDown] (Hufton)"] = {
1273355,
},
["Barreira Solar"] = {
1273356,
1273358,
},
["Partícula de Sol Rebrilhante"] = {
1273357,
1294776,
},
["Doomsday Messenger Visual"] = {
1273363,
1273364,
},
["Heranças de Atal'Aman: Aljava"] = {
1273365,
},
["Tática Vitoriosa"] = {
1273371,
},
["Estágio Três"] = {
1273378,
},
["Gume Amolado"] = {
1273390,
},
["Chama Rastejante"] = {
1273394,
},
["Preparativos Comprovados"] = {
1273396,
},
["[DNT] Talking Head: Scenario C1 S1"] = {
1273397,
},
["Pedra de Regresso do Guarda-núcleo"] = {
1273401,
1273403,
},
["Angústia Reclamante"] = {
1273407,
1283553,
},
["Estágio Um"] = {
1273408,
},
["Ritmo Glorioso!"] = {
1273418,
},
["Estágio Quatro"] = {
1273446,
},
["Estágio Cinco"] = {
1273452,
},
["Plenitude Permanente"] = {
1273481,
},
["Fluxos de Lava"] = {
1273485,
},
["Geração Periódica"] = {
1273728,
1276347,
},
["Rebento Serpenteante"] = {
1273804,
1276351,
},
["Impacto de Rebento Serpenteante"] = {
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
["Caçador Paciente"] = {
1274316,
},
["Coletar Estátua do Orgulho dos Andarilhos"] = {
1274824,
},
["Escudo do Nexus"] = {
1275056,
},
["Miasma Negro"] = {
1275059,
},
["[DNT] Arcane Dome - On Enter"] = {
1275121,
},
["Translocador do Sacrário"] = {
1275541,
},
["Kill Credit - Reclaim Anguish (DNT)"] = {
1275547,
},
["Coletar Holojunção Draenei"] = {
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
["Fincar Incenso"] = {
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
["Rede Mágica"] = {
1275638,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["[dnt] 12.0 Z1 - Prey Linear - Q02 - Periodic Anguish at Target"] = {
1275656,
},
["Área de Balanço de Tela"] = {
1275686,
},
["Luxmaster 5000"] = {
1275698,
},
["[DNT] Generic Invis"] = {
1275702,
},
["Remover Escudos do Nexus"] = {
1275708,
},
["Caracol de Corrida"] = {
1275717,
1275722,
1275726,
1275727,
},
["Arsenal: Lâmina Crepuscular"] = {
1275718,
},
["Evocar Golfinho Faminto"] = {
1275731,
},
["Coletar Toldo Amani Fortificado"] = {
1275754,
},
["Desaparecimento de Veículo Golfinho"] = {
1275756,
},
["Coletar Grrgol Fofinho Tomate"] = {
1275763,
},
["Coletar Grrgol Fofinho Limão"] = {
1275764,
},
["Coletar Grrgol Fofinho Algodão-doce"] = {
1275765,
},
["Coletar Grrgol Fofinho Menta"] = {
1275766,
},
["Coletar Grrgol Fofinho Magenta"] = {
1275767,
},
["Coletar Grrgol Fofinho Poente"] = {
1275768,
},
["Coletar Grrgol Fofinho Malva"] = {
1275769,
},
["[DNT] Hovering, Wreath, Medium"] = {
1275770,
},
["Coletar Grrgol Fofinho Pérola"] = {
1275771,
},
["[DNT] Lost Object Hint Visual - Distant Beacon"] = {
1275772,
},
["Coletar Grrgol Fofinho Carvão"] = {
1275773,
},
["Coletar Grrgol Fofinho Ônix"] = {
1275774,
},
["Coletar Grrgol Fofinho Brilhante"] = {
1275775,
},
["Coletar Grrgol Fofinho Junípero"] = {
1275776,
},
["Adição de Evocação 05"] = {
1275783,
1275784,
},
["Entregar Correspondência"] = {
1275790,
1275829,
1276296,
1276316,
1276349,
1276350,
1276362,
1276497,
},
["Infestação Viscosa"] = {
1275800,
},
["Rendição à Guerra"] = {
1275807,
1275808,
1277229,
},
["Peso da Guerra"] = {
1275813,
1275814,
},
["Estouro Imprudente"] = {
1275817,
1275818,
},
["[DNT] Kill Credit Area Trigger"] = {
1275819,
},
["Rendição à Chama"] = {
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
["Remover Cosmético do Escudo do Nexus"] = {
1275849,
},
["Proteger os Filhotes"] = {
1275854,
1275855,
},
["Bota Fogo"] = {
1275858,
},
["Rendição ao Vitorioso"] = {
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
["Indumentária: Vestimenta Viridiana do Cortesão"] = {
1275879,
},
["Indumentária: Vestimenta Lazúli do Cortesão"] = {
1275881,
},
["Indumentária: Vestimenta Umbrática do Cortesão"] = {
1275882,
},
["Indumentária: Vestimenta Luzente do Cortesão"] = {
1275883,
},
["Indumentária: Farpela Carmesim do Áugure"] = {
1275884,
},
["[DNT] Snail Mail Cleanup"] = {
1275891,
},
["Indumentária: Farpela Viridiana do Áugure"] = {
1275892,
},
["Indumentária: Farpela Lazúli do Áugure"] = {
1275893,
},
["Indumentária: Farpela Umbrática do Áugure"] = {
1275894,
},
["Indumentária: Farpela Luzente do Áugure"] = {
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
["Conversa \"Despertar os Ancientes\""] = {
1275959,
},
["Redemoinho Amaldiçoado"] = {
1275961,
},
["Elo Dimensional"] = {
1276062,
},
["[DNT] Endeavor Cover Aura"] = {
1276064,
},
["[DNT] Update Incense"] = {
1276065,
},
["Salto no Desconhecido"] = {
1276075,
1311901,
},
["Soltar Incenso"] = {
1276077,
},
["Coleta de Incenso"] = {
1276079,
},
["Presença do Vitorioso"] = {
1276084,
},
["Capitulação Garantida"] = {
1276087,
},
["Cair do Desconhecido"] = {
1276090,
1311902,
},
["Enfeitiçado pela Chama"] = {
1276097,
},
["[DNT] Channel Visual"] = {
1276098,
},
["Corrompido pela Guerra"] = {
1276106,
},
["Bigorna de Luaprata Dourada"] = {
1276108,
},
["Cabide de Luaprata Ornamental"] = {
1276109,
},
["Cabide de Luaprata Dourado"] = {
1276110,
},
["Bigorna Ren'dorei"] = {
1276111,
},
["Martelo de Criação Magistral"] = {
1276112,
},
["Coletar Solo de Argília"] = {
1276120,
},
["[DNT] Create Incense Aura"] = {
1276122,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Filhote Alimentado"] = {
1276125,
},
["Coletar Grrgol Fofinho Manjericão"] = {
1276128,
},
["Coletar Grrgol Fofinho Caótico"] = {
1276129,
},
["Coletar Grrgol Fofinho Vil"] = {
1276130,
},
["Coletar Grrgol Fofinho Espectral"] = {
1276131,
},
["Coletar Grrgol Fofinho Esmeralda"] = {
1276132,
},
["Coletar Grrgol Fofinho Metálico"] = {
1276133,
},
["Coletar Grrgol Fofinho Verdejante"] = {
1276134,
},
["Coletar Grrgol Fofinho Cobalto"] = {
1276135,
},
["Coletar Grrgol Fofinho Verde-água"] = {
1276136,
},
["Coletar Grrgol Fofinho Ocre"] = {
1276137,
},
["Coletar Alpondra de Flor da Primavera"] = {
1276140,
},
["Coletar Divisória de Flor da Primavera"] = {
1276141,
},
["Coletar Dupla de Alpondras de Flor da Primavera"] = {
1276142,
},
["Coletar Trio de Alpondras de Flor da Primavera"] = {
1276143,
},
["Coletar Coleção de Alpondra de Flor da Primavera"] = {
1276144,
},
["Sementes Antigas"] = {
1276152,
1276516,
1276517,
},
["[DNT] Fake Quest Shader and Sparkles"] = {
1276154,
1281905,
1304228,
},
["Combinar as Peças"] = {
1276160,
},
["Estouro da Vitoriosa"] = {
1276175,
},
["Estouro do Emboscador"] = {
1276176,
},
["Estouro da Eficiente"] = {
1276178,
},
["Sem Olfato"] = {
1276179,
},
["Estouro do Berserker"] = {
1276180,
},
["Domínio de Argus: Carcereiro Antorano"] = {
1276182,
},
["Regurgitação"] = {
1276185,
1276193,
1276220,
1278054,
1278055,
1278056,
},
["Armed [DNT]"] = {
1276187,
},
["Troca de Turno de Guarda"] = {
1276227,
},
["Iniciar Encontro dos Elfos"] = {
1276235,
},
["[DNT] Object of Interest Outline"] = {
1276236,
},
["Disfarce de Orc da Arcantina"] = {
1276240,
1276253,
},
["Iniciar A Batalha da Ponte"] = {
1276244,
},
["Iniciar A Aurora de uma Nova Nascente"] = {
1276246,
},
["Sopro de Chamalvor"] = {
1276247,
1276373,
},
["12.0 Local 13 Q03a Accept Hannan Leaves (JKP)"] = {
1276256,
1282413,
},
["Deixar Aqui"] = {
1276274,
},
["Reintegração"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Domínio de Argus: Donzela da Ruína"] = {
1276282,
},
["Domínio de Argus: Inquisidor Antorano"] = {
1276283,
},
["Açoite de Lince da Sorte"] = {
1276284,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["Curse Surge 03 - Scenario Aura"] = {
1276295,
},
["Evocar Rã Tóxica"] = {
1276331,
1276332,
1276740,
1276741,
1276742,
1277379,
1277381,
},
["Pulo Peçonhento"] = {
1276335,
1276336,
1276338,
},
["Sonar"] = {
1276337,
},
["Visgo Peçonhento"] = {
1276341,
1276343,
1276344,
1276345,
1276346,
1277039,
1277097,
1281911,
1281912,
},
["Vilebranch Totem [DNT]"] = {
1276352,
},
["Evocar Lobo Presavil"] = {
1276353,
1276354,
1276781,
1276782,
1277395,
1277396,
},
["Pilhas de Ossos"] = {
1276357,
},
["[DNT] Create Key Part"] = {
1276360,
1276431,
},
["Evocar Mãe da Ninhada"] = {
1276384,
1276385,
1276387,
},
["Pilhas de Ossos Infundidas"] = {
1276391,
},
["Chocar Filhotes de Cúspide"] = {
1276392,
1276393,
1313540,
},
["Halo Alvor Demente"] = {
1276399,
1276427,
1276436,
1276468,
1276470,
},
["Princesa do Sangue Derramado"] = {
1276430,
},
["Mão Dominante"] = {
1276433,
},
["[DNT]Spawn visual"] = {
1276439,
},
["Grimório: Lordiabrete"] = {
1276452,
},
["Grimório: Assolador Vil"] = {
1276467,
},
["Tempo de Entrega"] = {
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
["Chamuscar com Faíscas"] = {
1276485,
},
["A Luz Derradeira"] = {
1276487,
1276495,
1276503,
1276515,
1276523,
1288932,
1289760,
1289766,
1292446,
},
["Explosão da Alma"] = {
1276488,
},
["Coletar Estátua da Glória dos Andarilhos"] = {
1276489,
},
["[DNT] Leyline Visual"] = {
1276513,
},
["Céu e Inferno"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["Ruptura Dimensional"] = {
1276529,
1276531,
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
["Bênçãos da Medicina"] = {
1276570,
},
["Bênçãos das Crianças"] = {
1276571,
},
["Bênçãos da Pestilência"] = {
1276573,
},
["Bênçãos dos Viajantes"] = {
1276574,
},
["Bênçãos do Subterfúgio"] = {
1276575,
},
["Bênçãos da Abundância"] = {
1276576,
},
["Sair do Espaço Desprendido"] = {
1276577,
},
["Bênçãos do Perigo"] = {
1276578,
},
["Bênçãos do Crescimento"] = {
1276579,
},
["[DNT] Exit Phase Wading EAB"] = {
1276580,
},
["[DNT] Unit of Interest Gears (<20 yds)"] = {
1276582,
1313469,
},
["Surto Rochoso"] = {
1276586,
},
["[DNT] Despawn Dolphin"] = {
1276589,
},
["[DNT] Scent Trail 1 Area Fill"] = {
1276590,
},
["Tédio do Golfinho"] = {
1276591,
},
["Evocação Peçonhenta"] = {
1276603,
},
["Chamuscar Magia"] = {
1276623,
},
["Ludibriar"] = {
1276626,
},
["Pular para o Nível 90 em Midnght"] = {
1276629,
},
["[DNT] Loa Blessings - Reset"] = {
1276633,
},
["Coletar Mesa de Armazenamento Elegante"] = {
1276634,
},
["Coletar Tina de Banho Élfica Elegante"] = {
1276636,
},
["[DNT] Loa Blessings - Unlock"] = {
1276637,
},
["Summon T1 - Soulcaller Spawn"] = {
1276643,
},
["Semblante Inocente"] = {
1276649,
},
["Anu'shalla, Guia das Sombras"] = {
1276650,
},
["[DNT]Spirit Encounter Start"] = {
1276656,
},
["Portais Estabilizados"] = {
1276661,
},
["Runa Vantus: Belo'ren, Filho de Al'ar"] = {
1276666,
1276669,
},
["[DNT] Test Aura Stacks"] = {
1276668,
},
["Fibra de Agonia Viva"] = {
1276677,
1276678,
1276680,
},
["Combatente Sagaz"] = {
1276679,
},
["Runa Vantus: Queda da Meia-noite"] = {
1276682,
},
["Runa Vantus: L'ura"] = {
1276683,
},
["Runa Vantus: Quimerus, a Divindade Insonhada"] = {
1276685,
1276686,
},
["Runa Vantus: Imperador Averzian"] = {
1276687,
1276688,
},
["Tempo de Busca Farejante 01"] = {
1276690,
},
["Runa Vantus: Vorasius"] = {
1276691,
1276698,
},
["Entrega Veloz"] = {
1276694,
1276696,
1276697,
1276703,
},
["Tempo de Busca Farejante 02"] = {
1276695,
},
["Tempo de Busca Farejante 03"] = {
1276699,
},
["Runa Vantus: Rei Caído Salhadaar"] = {
1276704,
1276705,
},
["Runa Vantus: Vaelgor e Ezzorak"] = {
1276708,
1276709,
},
["Runa Vantus: Vanguarda Cegada pela Luz"] = {
1276711,
1276712,
},
["Runa Vantus: Coroa do Cosmos"] = {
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
["Oblação Tirânica"] = {
1276746,
1276767,
},
["Coletar Efígie de Magíster do Rapinante"] = {
1276749,
},
["Coletar Efígie de Faz-tudo do Rapinante"] = {
1276751,
},
["Ventos Ruinosos"] = {
1276752,
1276770,
},
["Coletar Efígie Etérea do Rapinante"] = {
1276753,
},
["Coletar Efígie de Rachador do Rapinante"] = {
1276754,
},
["Coletar Efígie de Amani do Rapinante"] = {
1276755,
},
["Coletar Efígie de Rutaani do Rapinante"] = {
1276756,
},
["Coletar Efígie de Vindicante do Rapinante"] = {
1276757,
},
["Coletar Efígie de Cônsul do Rapinante"] = {
1276758,
},
["Coletar Efígie de Executor do Rapinante"] = {
1276760,
},
["Coletar Efígie de Cavaleiro Errante do Rapinante"] = {
1276761,
},
["Coletar Efígie Perversa do Rapinante"] = {
1276763,
},
["Coletar Efígie de Voz-dos-espinhos do Rapinante"] = {
1276765,
},
["Coletar Efígie de Crepúsculo do Rapinante"] = {
1276766,
},
["Coletar Busto de Magíster do Rapinante"] = {
1276768,
},
["Coletar Busto de Faz-tudo do Rapinante"] = {
1276769,
},
["Ressurgência do Arauto"] = {
1276771,
},
["Coletar Busto Etéreo do Rapinante"] = {
1276772,
},
["Coletar Busto de Rachador do Rapinante"] = {
1276773,
},
["Coletar Busto de Amani do Rapinante"] = {
1276774,
},
["Coletar Busto de Rutaani do Rapinante"] = {
1276775,
},
["Coletar Busto de Vindicante do Rapinante"] = {
1276776,
},
["Coletar Busto de Cônsul do Rapinante"] = {
1276777,
},
["Coletar Busto de Executor do Rapinante"] = {
1276778,
},
["Coletar Busto de Cavaleiro Errante do Rapinante"] = {
1276779,
},
["Coletar Busto Perverso do Rapinante"] = {
1276780,
},
["Coletar Busto de Voz-dos-espinhos do Rapinante"] = {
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
["Coletar Busto de Crepúsculo do Rapinante"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Mundo Autoajustável"] = {
1276787,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Casa da Moeda de Corvoforte"] = {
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
["Afogado em Angústia"] = {
1276883,
},
["Dispersão de Caos"] = {
1276884,
},
["Águas Perigosa"] = {
1276885,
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
["Transmutar Núcleo Caótico Elemental"] = {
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
["Escudo Imbuído"] = {
1276945,
},
["Curse Surge 01 - Scenario Aura"] = {
1276953,
},
["Gorja Empesteada"] = {
1276956,
1276960,
},
["[DNT] Arcane Acrobatics - Vehicle Auras NOT USED"] = {
1276957,
},
["Reunindo Abelhas"] = {
1276965,
1276971,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lil Loa: Summon Text (Hufton)"] = {
1276966,
},
["Icor Mutagênico"] = {
1276977,
},
["Resíduos do Caos"] = {
1276978,
1277015,
1277029,
},
["[DNT] Flower Area Trigger"] = {
1276979,
},
["Consagração Divina"] = {
1276981,
1276982,
1287730,
1287733,
1287734,
},
["Mancha de Toxinas"] = {
1276988,
},
["Coberto de Toxinas"] = {
1276995,
},
["Impacto de Icor Mutagênico"] = {
1277001,
},
["Evocar Coelhinho da Falha do Meridiano"] = {
1277004,
},
["Adjudicação"] = {
1277005,
1277038,
1277046,
},
["Fervor Mutagênico"] = {
1277014,
1277028,
1288266,
},
["Summon T1 - Spawn Young"] = {
1277017,
},
["Sorte Eventual"] = {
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
["Coleta de Estandarte"] = {
1277040,
},
["Estandarte Puído"] = {
1277041,
},
["Ferida Mutilada"] = {
1277051,
1285998,
},
["[DNT] Terminas Scry Blast Camera Effect"] = {
1277053,
},
["[dnt] Teleport and Kneel"] = {
1277056,
},
["Escolher um Porta-estandarte"] = {
1277076,
},
["Rede de Baixio"] = {
1277090,
},
["Rede com Fios Triplos"] = {
1277091,
},
["Fincagem de Estandarte"] = {
1277100,
},
["[dnt] Self Kneel 3 seconds"] = {
1277110,
},
["Cela de Estandarte Escolhida Por Função"] = {
1277111,
},
["Evocação de Cela de Estandarte"] = {
1277113,
},
["Seta Vil Maior"] = {
1277116,
},
["Mordida Abissal"] = {
1277117,
},
["[dnt] Name Override Blood Knight"] = {
1277149,
},
["Instrumento do Divino"] = {
1277162,
},
["[DNT] Portal Closed"] = {
1277163,
},
["[DNT] Portal Open"] = {
1277164,
},
["Abrir o Tesouro"] = {
1277169,
},
["Coletar Cama com Dossel Haranir"] = {
1277171,
},
["Coletar Cerca de Vinhas Fungoriana"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Coletar Pedestal do Rapinante"] = {
1277174,
},
["Coletar Pedestal do Rapinante Ornado"] = {
1277175,
},
["Coletar Efígie Ren'dorei do Rapinante"] = {
1277176,
},
["Coletar Efígie de Andarilho do Rapinante"] = {
1277177,
},
["Coletar Busto de Ren'dorei do Rapinante"] = {
1277178,
},
["Coletar Busto de Andarilho do Rapinante"] = {
1277179,
},
["Ataques Talhadores"] = {
1277183,
},
["Estandartes de Conquistas"] = {
1277186,
},
["Coleção de Xadrez de Santuário"] = {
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
["Vitalidade Profana"] = {
1277235,
},
["Tocaieiros Seivassetas"] = {
1277243,
},
["Cinosura do Crepúsculo"] = {
1277264,
},
["Presa: Modo Normal"] = {
1277272,
},
["[DNT] Set Facing"] = {
1277276,
},
["Relocalizatron Instável de Gnomecan"] = {
1277282,
},
["Brisa da Manhã"] = {
1277302,
},
["Combinar Páginas de Sonetos"] = {
1277307,
},
["Óculos do Técnico"] = {
1277314,
1277316,
1277319,
},
["Destruir um Estandarte"] = {
1277318,
},
["Ressurgência do Caos"] = {
1277320,
},
["KCtP: Visionstone Activated [DNT]"] = {
1277322,
},
["[DNT]Boss 3 Initial Knockback"] = {
1277357,
},
["Portões do Abismo"] = {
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
["A Forja do Caos"] = {
1277384,
},
["Poder da Clamaondas"] = {
1277386,
},
["Coletar Lustre Taça de Vento Cortante com Suporte Elevado"] = {
1277392,
},
["Coletar Lustre Taça de Vento Cortante"] = {
1277393,
},
["Coletar Lustre Taça de Vento Cortante Pendente Baixo"] = {
1277394,
},
["Escudo de Floraluz"] = {
1277404,
},
["Petalasa de Orweyna"] = {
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
["Portal para a Cidadela da Coroa de Gelo"] = {
1277411,
},
["Portal para a Academia Algeth'ar"] = {
1277414,
},
["Portal para Eredath"] = {
1277416,
},
["Restaurando Páginas"] = {
1277423,
},
["[DNT]12.0 Dungeon - Generic - Drop PC Combat"] = {
1277432,
},
["Algibeira da Alma do Mundo"] = {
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
["Coletar Troféu Reluzente do Subjugador da Marcha em Quel'Danas"] = {
1277440,
},
["Coletar Troféu Reluzente do Subjugador da Fenda Onírica"] = {
1277441,
},
["Coletar Troféu Reluzente do Subjugador da Torre do Caos"] = {
1277442,
},
["Armaria da Luz"] = {
1277443,
},
["Proteção de Chi"] = {
1277444,
1277446,
},
["Increase Blessing by 9 [DNT]"] = {
1277450,
},
["Cosmose: Penumbra"] = {
1277470,
},
["Cosmose: Feixe Abissal"] = {
1277471,
},
["Cosmose: Sopro do Pavor"] = {
1277472,
},
["Cosmose: Uivo do Caos"] = {
1277473,
},
["Conduíte Ativo"] = {
1277474,
},
["Ficar Um Pouco Mais"] = {
1277479,
1277521,
1287332,
1287334,
1287635,
1323978,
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
["Descarregar"] = {
1277548,
},
["[DNT] Hold Mug"] = {
1277552,
1285377,
},
["12.0.5 Prop Hunt - Reward Chest - Reward Chest - Already Opened"] = {
1277560,
},
["Expulsão de Meia-noite"] = {
1277561,
1277562,
},
["Learned From You Scene (DNT)"] = {
1277563,
},
["Através dos Olhos"] = {
1277565,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance"] = {
1277568,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance - Confirm"] = {
1277570,
},
["Precisão de Acerto Crítico"] = {
1277572,
},
["[dnt] 12.0 Z4 - Local 14 - Q08 - Cleanup Buffs"] = {
1277594,
},
["Disparo de Lumineira"] = {
1277649,
},
["Coletar Espreguiçadeira Estofada Elegante"] = {
1277650,
},
["Generic - Spawn Alpha (25%)"] = {
1277653,
},
["Orweyna Hates Amarakk Scene (DNT)"] = {
1277656,
},
["Infecção Estrebuchante"] = {
1277661,
},
["Precipitação Peçonhenta"] = {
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
["Coletar Conjunto de Chá de Flor da Primavera"] = {
1277669,
},
["Coletar Mesa de Flor da Primavera"] = {
1277670,
},
["Coletar Mesa Fúngica do Jardim Verdejante"] = {
1277671,
},
["Coletar Cadeira de Madeira Auspiciosa"] = {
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
["Canalizador do Éter"] = {
1277679,
},
["[DNT] Quest Tracking"] = {
1277680,
},
["Arcanergizado!"] = {
1277682,
},
["Arauto"] = {
1277683,
},
["Boss Beam Cosmetic [DNT]"] = {
1277688,
1277689,
},
["12.0.5 Prop Hunt - End of Game, after looting reward chest"] = {
1277695,
},
["Com Certeza Não É Rocha"] = {
1277697,
},
["[DNT] Cosmetic Phase Aura - Eshaye 2"] = {
1277698,
},
["Estandartes de Checar Três em Sequência"] = {
1277699,
},
["Ligeiramente Machucado"] = {
1277700,
},
["Chutando Lata"] = {
1277701,
},
["Pedra Ambígua"] = {
1277702,
},
["[DNT] Talking Head: ZA Scenario C1 S1"] = {
1277703,
},
["Tesouro de Outrem"] = {
1277704,
1277705,
},
["Chama Farfalhante"] = {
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
["Feras de Alto Valor"] = {
1277733,
},
["[DNT] Dark Orb"] = {
1277735,
},
["Perscrutador Mental"] = {
1277744,
1278116,
1278123,
1278126,
1278127,
},
["Esporocarregado"] = {
1277745,
1277747,
1277761,
},
["Artilharia de Cobertura"] = {
1277749,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Destruir Estandartes ao Concluir"] = {
1277758,
},
["Coletar Gazebo de Luaprata Dourado"] = {
1277766,
},
["Lanhado"] = {
1277767,
},
["[DNT] Energy Portal"] = {
1277768,
},
["[DNT] Ethereal Energy Beam"] = {
1277771,
},
["Arremessar Caixa Torácica"] = {
1277772,
1291596,
},
["Motivação Calcinante"] = {
1277776,
1277797,
1279157,
},
["Wind Beam - [DNT]"] = {
1277786,
},
["Conversa no Esquife"] = {
1277789,
},
["Never Say Sorry Scene (DNT)"] = {
1277793,
},
["Cortadura Brutal"] = {
1277799,
},
["Thisalee And Zen'Tabra Scene (DNT)"] = {
1277800,
},
["Portando uma Bateria Etérea"] = {
1277801,
},
["Lançar Bateria"] = {
1277802,
1278135,
1295003,
},
["[DNT] Toss Battery - Impact Damage"] = {
1277803,
},
["Cortador Preciso"] = {
1277804,
},
["Demonic Portal <DNT>"] = {
1277805,
1277806,
},
["Return and Ceremony Scene (DNT)"] = {
1277807,
},
["Talhos Brutais"] = {
1277809,
},
["Coletar Sebe do Jardim Verdejante"] = {
1277810,
},
["Coletar Cachepot do Jardim Verdejante"] = {
1277811,
},
["Coletar Piquenique Fúngico do Jardim Verdejante"] = {
1277812,
},
["Coletar Lanterna de Flor da Primavera"] = {
1277813,
},
["Coletar Jardim da Tranquilidade de Flor da Primavera "] = {
1277814,
},
["Coletar Lagoa de Flor da Primavera"] = {
1277815,
},
["Coletar Dossel Enrosca-almas"] = {
1277817,
},
["Coletar Dossel de Couro de Cobra Plano"] = {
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
["Disparar TUDO!"] = {
1277863,
},
["Exaurir Defletores de Energia"] = {
1277869,
},
["[DNT] Summon Ethereal Battery"] = {
1277871,
},
["[DNT] Place Battery on Mech's Back"] = {
1277873,
},
["Exaurir Energia"] = {
1277875,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Spawn Spell (Hufton)"] = {
1277878,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Instakill (Hufton)"] = {
1277884,
},
["Indumentária: Armadura Refinada do Rapinante"] = {
1277891,
},
["Indumentária: Armadura Elegante do Rapinante"] = {
1277892,
},
["Indumentária: Armadura Rústica do Rapinante"] = {
1277893,
},
["Indumentária: Armadura Polida do Rapinante"] = {
1277894,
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
["Peixe-guelra"] = {
1277952,
},
["Evocar Centelha Sombria"] = {
1277954,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Exit"] = {
1277973,
},
["Glow [DNT]"] = {
1277974,
},
["Coletar Lanterna de Taberna Pendente Curta"] = {
1277985,
},
["Coletar Conjunto de Jardim Grande dos Baixios da Presa Salina"] = {
1277986,
},
["Coletar Conjunto de Jardim Grande de Cacto de Vento Cortante"] = {
1277987,
},
["Coletar Conjunto de Jardim Grande de Floração de Vento Cortante"] = {
1277988,
},
["Coletar Conjunto de Jardim Grande de Abundância de Runa Totem"] = {
1277989,
},
["Coletar Conjunto de Jardim Grande do Planalto de Espiniescarpa"] = {
1277990,
},
["Coletar Conjunto de Jardim Grande dos Atoleiros Externos"] = {
1277991,
},
["Salto da Lança"] = {
1277993,
1278006,
1278008,
},
["Coletar Conjunto de Jardim Grande do Marco do Fundador"] = {
1277994,
},
["Coletar Conjunto de Jardim Grande da Grota do Bosque Nevoento"] = {
1277995,
},
["Coletar Conjunto de Jardim Grande dos Carvalhos Dourados"] = {
1277996,
},
["Coletar Conjunto de Jardim Grande da Serra Petrivéu"] = {
1277997,
},
["Coletar Caminho de Paralelepípedos de Granito - Canto"] = {
1277998,
},
["Coletar Caminho de Paralelepípedos de Granito - Arco"] = {
1277999,
},
["Energização de Fractillus"] = {
1278007,
},
["Coletar Lanterna de Taberna Pendente"] = {
1278013,
},
["Coletar Lanterna de Taberna Pendente Longa"] = {
1278014,
},
["[DNT] Has Helped Sniffenseeker - Always On"] = {
1278021,
},
["[DNT] Sniffenseeker Always On Cover"] = {
1278025,
},
["Retalhador de Carne"] = {
1278027,
},
["Are We the Baddies Scene (DNT)"] = {
1278036,
},
["Coletar Altar dos Shul'ka"] = {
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
["Defletores Potencializados"] = {
1278057,
},
["[DNT] Channel: Read Floating Book, Troll Lich"] = {
1278058,
},
["Channel: Ethereal Arcane Beam to Target [DNT]"] = {
1278059,
},
["Salva Eterna"] = {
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
["Efeito Visual de Arcano Aleatório"] = {
1278071,
1278239,
},
["[DNT] Random Arcane Charge"] = {
1278072,
},
["Fissura de Meridiano Instável"] = {
1278074,
},
["Cobras Empesteadas"] = {
1278078,
},
["[DNT] Adjustment"] = {
1278081,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Zandalari_Mask_01.M2"] = {
1278082,
},
["Teleportar para Dentro"] = {
1278086,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Necklace in hand (DAS)"] = {
1278087,
},
["[DNT] Restrain Ultradon"] = {
1278089,
},
["Método de Viagem para a Abundância de Dundun"] = {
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
["Area Sleep (TEST)"] = {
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
["Queda Aérea"] = {
1278147,
},
["Gorja do Caos Entrópico"] = {
1278151,
1278152,
},
["Combinar as Cartas"] = {
1278155,
},
["Orientação de Lindormi"] = {
1278156,
1284818,
},
["Lanças das Sombras"] = {
1278157,
1278160,
1278161,
},
["Expondo Meridianos"] = {
1278211,
},
["Siphoning Visual"] = {
1278212,
},
["Projetos Estudantis"] = {
1278216,
},
["[SOL] Reproduzir Filme"] = {
1278217,
},
["Cogumania"] = {
1278218,
},
["Sobreviventes da Guarda Sombria"] = {
1278219,
},
["Arremessar Lanches Espectrais"] = {
1278220,
},
["Cosmetic Healing Touch (Caster)"] = {
1278222,
},
["Cosmetic Healing Touch (Target)"] = {
1278224,
},
["Coletar Caminho Longo de Paralelepípedos de Granito"] = {
1278237,
},
["Coletar Caminho de Paralelepípedos de Granito"] = {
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
["Trânsito Singular"] = {
1278244,
},
["[DNT] Credit: Three Jump"] = {
1278255,
},
["[dnt] 12.0 Z4 - Local 01 - Q04 - Player pings eggs on contact (DAS)"] = {
1278259,
},
["Acessórios de Ritual"] = {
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
["Alternar Posição do Feixe Alto"] = {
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
["Purificando Altar"] = {
1278275,
1278928,
},
["Saraivada de Nulificação"] = {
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
["Coletar Troféu Rebrilhante do Subjugador da Marcha em Quel'Danas"] = {
1278755,
},
["Coletar Troféu Rebrilhante do Subjugador da Fenda Onírica"] = {
1278756,
},
["Coletar Troféu Rebrilhante do Subjugador da Torre do Caos"] = {
1278757,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["[DNT]Affix Cast"] = {
1278763,
1284788,
},
["Cajado Escarlate de Benthar"] = {
1278764,
1278765,
1287462,
1287463,
},
["[DNT] Skip Midnight Intro - Flag Campaign"] = {
1278767,
},
["Dádivas Malevolentes"] = {
1278772,
1291098,
},
["Perigos dos Arredores"] = {
1278774,
},
["Alarmes Mágicos"] = {
1278775,
1291112,
},
["Tesouros nas Profundezas"] = {
1278776,
},
["[dnt] 12.0 Z4 - Local 05 - Q03 - Boss Cave (DAS)"] = {
1278778,
},
["[DNT] Skip Midnight Intro - Teleport"] = {
1278779,
},
["Manifestações"] = {
1278786,
1291110,
},
["Resiliência Natural"] = {
1278789,
1278800,
},
["[DNT] Door VFX, Z1 Unique"] = {
1278791,
},
["Aliado"] = {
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
["Indumentária: Vestimenta do Mergulhador das Profundezas"] = {
1278883,
},
["Indumentária: Traje Abundante"] = {
1278884,
},
["[DNT] Chloe Test"] = {
1278885,
},
["Guia Onírica"] = {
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
["Cano de Energia: Explosão"] = {
1278890,
},
["Parada de Luaprata Substancial"] = {
1278895,
},
["Banquete Desabrochante Substancial"] = {
1278909,
},
["Cosmético de Teleporte de Fora dos Limites"] = {
1278911,
},
["Gatilho de Fora dos Limites"] = {
1278912,
},
["Mix de Quel'dorei Substancial"] = {
1278915,
},
["[DNT] Skip Eversong Intro - Flag Campaign"] = {
1278916,
},
["Comemoração de Harandar Substancial"] = {
1278929,
},
["Parecer Jogador"] = {
1278961,
},
["[DNT] Reuse"] = {
1278962,
},
["Veículo Parecer Jogador"] = {
1278966,
},
["Guinchado Trêmulo"] = {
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
["Definir Alvo de Proxy"] = {
1278993,
1297518,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Coletar Olho de Áquerus"] = {
1278997,
},
["Coletar Cavalete de Votiva do Crisol"] = {
1278998,
},
["Coletar Boneco de Treinamento Amani"] = {
1278999,
},
["Augúrio do Meridiano"] = {
1279026,
},
["[DNT] Housing - Treasure Spawned - Alliance"] = {
1279027,
},
["[DNT] Housing - Treasure Spawned - Horde"] = {
1279048,
},
["Barril Energizado"] = {
1279049,
},
["[DNT] Cancel Treasure Aura - Horde"] = {
1279060,
},
["Estilhaços de Dundun!"] = {
1279071,
},
["Estandarte da Hoste Devoradora"] = {
1279076,
},
["[DNT] Force Resurrection"] = {
1279077,
},
["[DNT] Attack Ethereal"] = {
1279101,
1279105,
},
["Evocação de Ulan"] = {
1279107,
},
["Túnel Ativo"] = {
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
["Salto de Ulan"] = {
1279114,
},
["[DNT] Altar Empowered"] = {
1279115,
1279116,
1279117,
1279119,
},
["Agonia Purificada"] = {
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
["Banquete do Meridiano"] = {
1279121,
},
["[DNT] Convert Accolade Fragments to Field Accolades"] = {
1279122,
},
["Macacão de Alquimia Talassiano"] = {
1279123,
},
["Chapéu do Mestre-cuca Talassiano"] = {
1279124,
},
["Gorro do Encantador Talassiano"] = {
1279125,
},
["Escuridão Asfixiante"] = {
1279127,
1279130,
1279131,
1279133,
1279136,
1279137,
1279138,
},
["Capucho do Herborista Talassiano"] = {
1279128,
},
["Fios do Alfaiate Talassiano"] = {
1279129,
},
["Channel: Confused Sleep (With Aggro Change) - Breath"] = {
1279139,
},
["Máscara Companheira"] = {
1279144,
},
["Start Event + Cast Summon [DNT]"] = {
1279160,
},
["[DNT] Cancel Treasure Aura - Alliance"] = {
1279182,
},
["Carapaça de Arenito"] = {
1279185,
1279224,
1280163,
},
["Sadismo Delicioso"] = {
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
["Ativador de Área de Rampa"] = {
1279201,
},
["[DNT] Force Abandon Breadcrumb"] = {
1279210,
},
["Precipitação de Corpos"] = {
1279213,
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
["Chuva de Cadáver"] = {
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
["Dominar o Cosmos"] = {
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
["Foco da Fé"] = {
1279303,
},
["Coletar Fogão Élfico Ornado"] = {
1279319,
},
["Perseguido pelo Mal"] = {
1279344,
},
["[DNT] Arcane Dome - Miniboss"] = {
1279349,
},
["Pesadelo Invocado"] = {
1279350,
},
["Sítio Ritualístico"] = {
1279351,
},
["Sentinela Forjada em Pedra"] = {
1279352,
},
["Tentáculos Enlouquecedores"] = {
1279353,
},
["Caos Esmagador"] = {
1279354,
1279437,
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
["Aura Genérica"] = {
1279370,
},
["[DNT] Dead Add Visual Area Trigger"] = {
1279372,
1279373,
},
["Coletar Lustre de Chamazul Amani"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Coletar Mesa Cósmica Ornada"] = {
1279376,
},
["Coletar Grelha de Fogueira de Acampamento de Vento Cortante"] = {
1279377,
},
["Coletar Fardo de Feno do Marco do Fundador"] = {
1279378,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Spawn Spell"] = {
1279381,
},
["[DNT] Voidling Progress"] = {
1279385,
},
["Coletar Lanterna à Luz de Vela de Ferro"] = {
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
["Presença Maldita"] = {
1279409,
1282280,
1303790,
},
["Enfurecer Temporizador"] = {
1279411,
},
["Esmagamento Azul"] = {
1279412,
},
["[DNT]Start"] = {
1279415,
1279416,
},
["[DNT] FlyChannelCastOmni"] = {
1279421,
},
["Carregando Fármaco Fúngico"] = {
1279438,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["Cosmetic - TRIBUTE - Jeff Liu - Jheff's Fel Soul Shards [DNT]"] = {
1279442,
},
["Fármaco Fúngico"] = {
1279443,
},
["Técnica Secreta Aprimorada"] = {
1279444,
},
["[DNT] Teleport Conditional"] = {
1279445,
},
["[DNT] Landlord Shield Attach"] = {
1279457,
},
["Executando Arremetida Lançanegra"] = {
1279458,
},
["Íris do Oblívio"] = {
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
["Métodos Niskaranos"] = {
1279510,
},
["Alimentar o Caos"] = {
1279511,
1299724,
},
["Farpa Estelar"] = {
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
["Contrato Visual"] = {
1279521,
},
["Informar Arator"] = {
1279525,
},
["[DNT] Arcane Dome - Summoned Collision"] = {
1279583,
},
["8438"] = {
1279585,
},
["Bifurcação"] = {
1279590,
1279592,
1279624,
},
["[DNT] Arcane Dome - Miniboss - Summoned Collision"] = {
1279595,
},
["Runa dos Orbes Tocados pelo Caos"] = {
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
["Runa de Autorrecomposição"] = {
1279603,
1287908,
},
["Runa da Concha Maculada de Caos"] = {
1279604,
1287955,
},
["Runa dos Reflexos de Lince"] = {
1279605,
1287978,
},
["Runa do Poder Crítico"] = {
1279609,
1287772,
},
["Runa da Aceleração Ardente"] = {
1279610,
1287774,
},
["Runa da Astúcia Magistral"] = {
1279612,
1287771,
},
["Runa do Guerreiro Versátil"] = {
1279613,
1287770,
},
["Runa da Sobrecarga"] = {
1279614,
},
["Runa da Energia Residual"] = {
1279615,
},
["Runa dos Ecos"] = {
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
["Alguma Coisa a Dizer"] = {
1279619,
},
["Cosmetic - Arcane Teleport In"] = {
1279621,
1295591,
},
["Reflexão Sangrenta"] = {
1279633,
1279656,
},
["Palavras de Jin'dan"] = {
1279658,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Coletar Poço Élfico Elegante"] = {
1279661,
},
["Coletar Estábulo do Jardim Verdejante"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Coletar Vela Artesanal Purificada"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Lanceiro da Sombra"] = {
1279668,
},
["Protocolo Defensivo"] = {
1279669,
1283770,
},
["Coletar Totem Territorial Amani"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Coletar Saco de Dormir Caotiélfico Aberto"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Coletar Cerca Dourada do Batedor Fulgurante"] = {
1279674,
},
["Carregando Manacélula Sobrecarregada"] = {
1279687,
1279689,
1282371,
1283545,
},
["Hidratando"] = {
1279690,
1280336,
1283404,
},
["Geração de Portal"] = {
1279693,
},
["Portal para as Terras Pestilentas Ocidentais"] = {
1279696,
},
["[DNT] Skip Midnight Intro - Flag Campaign - No Teleport"] = {
1279707,
},
["Praga da Câmara"] = {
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
["Alvo das Torretas da Tempestade do Caos"] = {
1279714,
1279716,
},
["Grof fala de Zul'jan"] = {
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
["Dádiva das Possibilidades"] = {
1279742,
},
["Dádiva da Fortitude"] = {
1279744,
1279751,
},
["Dádiva da Vitalidade"] = {
1279745,
1279748,
1279750,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell"] = {
1279749,
},
["Tokka Desaparecido"] = {
1279759,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [1] NO WORLD TEXT"] = {
1279762,
},
["Vibração do Público"] = {
1279763,
1279764,
1279768,
1279769,
},
["Maldição da Presa"] = {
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
["Mensagem Urgente do Batedor dos Andarilhos"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["Paraquedas de Arpão"] = {
1279801,
},
["Canalizar: Estrangular"] = {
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
["Palavras de Mara'kor"] = {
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
["Cancelar Aura Bloqueadora"] = {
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
["Tambor"] = {
1279933,
},
["Inspiração Ancestral"] = {
1279935,
},
["Portal para a Arremetida Lançanegra"] = {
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
["Recuperar Focalizadores de Meridiano para ativar"] = {
1279951,
},
["Extração Nojenta"] = {
1279953,
1287683,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
},
["Tesouros das Profundezas"] = {
1279964,
},
["Cataplasma Desintoxicante"] = {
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
["Marcado pelo Caos"] = {
1280015,
1280016,
1280023,
1280024,
1282399,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags - Your Personal"] = {
1280019,
},
["Cola de Chave de Cofre"] = {
1280020,
},
["Player Checker [DNT]"] = {
1280025,
1280026,
},
["Carapaça Cósmica"] = {
1280035,
},
["[DNT] Venom  Creation - Fire"] = {
1280037,
},
["Expulsão Hemática"] = {
1280039,
1298582,
},
["Trair Mentor"] = {
1280042,
},
["Rachadura Caótica"] = {
1280051,
1280054,
1280055,
1280224,
},
["Evocar - Ulan"] = {
1280056,
1280072,
1280094,
1289574,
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
["Mísseis Divinos"] = {
1280062,
},
["Arremetedor Lançanegra"] = {
1280078,
1280079,
},
["Carga Magnestática"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["Dádivas"] = {
1280098,
},
["Convocando Tropas"] = {
1280103,
},
["Fragmento Agigantado"] = {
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
["Só a Cabeça"] = {
1280114,
},
["[DNT] Talking Head: Scenario C2 S3"] = {
1280123,
},
["Rastro Arco-íris"] = {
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
["Familiar Ígneo de Oufi"] = {
1280143,
},
["Evocar Familiar Ígneo de Oufi"] = {
1280144,
},
["Hover Bob [DNT]"] = {
1280145,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 10  stacks)"] = {
1280148,
},
["Cura do Xamã Amani"] = {
1280151,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 20  stacks)"] = {
1280152,
},
["Extração Nojenta (Versão da Máscara)"] = {
1280153,
},
["Sinalizar Máscara de Oufi"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["Esmagamento Cáustico"] = {
1280161,
1280534,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["Augúrios a Gosto"] = {
1280165,
},
["Pergaminho Trólico da Cambalhota Arco-íris"] = {
1280169,
},
["Cambalhota Arco-íris"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["Poça de Veneno de Ula'tek"] = {
1280182,
},
["Atingido por Areia"] = {
1280187,
},
["Estouro Maligno"] = {
1280189,
1280199,
1286872,
},
["Pega Ela..."] = {
1280190,
},
["Zul'jan - Pós-vídeo"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["Graça Saltissapiente"] = {
1280206,
1280207,
1280208,
1280209,
1280210,
1284987,
1284989,
},
["Efeito de Estátua"] = {
1280251,
},
["Coletar Espelho Élfico Purificado"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["[DNT] Have Bees"] = {
1280272,
},
["Fagulhas Florais"] = {
1280273,
},
["[DNT] Need Bees"] = {
1280277,
},
["[DNT] Bee Hint"] = {
1280279,
},
["Iniciar Táxi"] = {
1280280,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Periodic > Missile > Summon"] = {
1280283,
},
["[DNT] Magnostatic Charge Share (current target - 5 stacks)"] = {
1280284,
},
["Brumas Focadas"] = {
1280297,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Talho Soturno"] = {
1280304,
},
["Coletar Estandarte das Cinco Auroras"] = {
1280311,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Coletar Monólito Ritualístico de Ula'tek"] = {
1280314,
},
["Coletar Foco da Erudita Peçonhenta"] = {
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
["Renome com a Tribo Amani"] = {
1280327,
},
["Renome com os Hara'ti"] = {
1280328,
},
["Renome com a Singularidade"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["Portal para a Grande Corrida de Gnomeregan"] = {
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
["Estilhaçamento da Aurora"] = {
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
["Gosmexplosão"] = {
1280415,
1280422,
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
["Silenciamento Neural"] = {
1280436,
},
["Alerta de Chefe - crítico"] = {
1280439,
},
["Alerta de Chefe - médio"] = {
1280440,
},
["Alerta de Chefe - menor"] = {
1280441,
},
["[DNT] Charter Complete"] = {
1280446,
},
["Projetor Gnomático"] = {
1280448,
1280615,
},
["[DNT] Grant Kill Credit To Self - Turn in Hen"] = {
1280450,
},
["jktest1a"] = {
1280454,
},
["Aprender Achar Lenha"] = {
1280456,
},
["Gorja Engalfinhante"] = {
1280458,
1280459,
1280463,
1280464,
1283925,
1283971,
},
["Pronto Para Rolar"] = {
1280462,
},
["Rolamento Trólico"] = {
1280465,
},
["[DNT] slip ping - current target"] = {
1280466,
},
["Mood - Inky Blackness [DNT]"] = {
1280480,
},
["Conduíte de Zoroth"] = {
1280482,
},
["[DNT] Construction Area Trigger [Special Action Button]"] = {
1280489,
},
["Construir!"] = {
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
["Coletar Vela Kaldorei Purificada"] = {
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
["Manto do Contrabandista"] = {
1280541,
},
["Clâmide do Agente de Luaprata"] = {
1280542,
},
["Capa do Batedor"] = {
1280543,
},
["Cobertura Bordada do Andarilho"] = {
1280544,
},
["Capa Temperada em Sangue"] = {
1280545,
},
["Mortalha do Quebra-feitiço"] = {
1280546,
},
["Polir Arma"] = {
1280547,
},
["Vanguarda da Luz"] = {
1280554,
},
["Baú de Suprimentos"] = {
1280556,
},
["Aferrado pela Sombra"] = {
1280558,
},
["Putriestipe Abominável"] = {
1280560,
},
["Construção Improvisada"] = {
1280562,
},
["[DNT] BCT Lines"] = {
1280567,
},
["Testar Remoção de Carapaça Cósmica"] = {
1280588,
},
["[DNT] Cosmetic - Anim Kit"] = {
1280589,
},
["Area Trigger + Spell Visual"] = {
1280593,
},
["Caneca de Taberna"] = {
1280595,
},
["[DNT] Endeavor Available - Alliance"] = {
1280596,
},
["[DNT] Endeavor Available - Horde"] = {
1280597,
},
["Vida Reduzida"] = {
1280600,
},
["Projeção Gnômica"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["Paramentos do Pacto de Solargento"] = {
1280609,
},
["Teleporte de Mojo"] = {
1280612,
},
["[DNT] Gnome More Please"] = {
1280620,
},
["Alex Test Aura [DNT]"] = {
1280621,
},
["Copo Simples"] = {
1280627,
},
["[DNT] Fall"] = {
1280628,
},
["Mergulhador - Pontos de CANCELAMENTO/REDEFINIÇÃO"] = {
1280630,
},
["Prestes a Explodir!"] = {
1280640,
},
["Poder Gnômico!"] = {
1280642,
1283443,
},
["Coletar Pináculo Facetado - Ameixa"] = {
1281039,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Salva Enervante"] = {
1280659,
},
["Presença do Clarão Sombrio"] = {
1280663,
},
["Imobilizado!"] = {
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
["Blindagem de Éter"] = {
1280733,
1280940,
},
["Verniz do Conquistador Galáctico"] = {
1280759,
},
["Esmalte do Conquistador Galáctico"] = {
1280764,
},
["Frio Glacial"] = {
1280779,
},
["Estilhaçamento Glacial"] = {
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
["Coletar Fios de Feno Soltos"] = {
1280848,
},
["Cálice Sofisticado"] = {
1280849,
},
["Caneco Pesado"] = {
1280850,
},
["Bandeja de Bambu"] = {
1280851,
},
["Fúria da Serpente Mãe"] = {
1280852,
1282454,
},
["Queijo Decorativo"] = {
1280855,
},
["Cadáver Infectado por Esporos"] = {
1280864,
1280883,
},
["Tomo do Historiador"] = {
1280865,
},
["[DNT] Drowned"] = {
1280867,
},
["Sequestrar Lançador"] = {
1280870,
},
["Derramamento Tóxico"] = {
1280871,
1280881,
1286982,
1286984,
1289523,
1289543,
1289553,
1291440,
1291497,
},
["Regeneração Caótica"] = {
1280880,
},
["Caminhada da Visão"] = {
1280882,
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
["Aposta do Predador"] = {
1280905,
},
["Salespuma Afogada"] = {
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
["Coletar Troféu Argênteo do Subjugador da Fenda Onírica"] = {
1280916,
},
["Coletar Troféu Argênteo do Subjugador da Marcha em Quel'Danas"] = {
1280917,
},
["Ferida de Umbralâmina"] = {
1280919,
},
["[DNT] On Complete"] = {
1280920,
},
["Update Zone Aura [DNT]"] = {
1280921,
},
["Dádiva de Vigor"] = {
1280923,
1280924,
1280925,
},
["Chuva Luminosa"] = {
1280926,
},
["[DNT] Build! Special Action Highlight"] = {
1280927,
},
["Manual de Treinamento de Cavaleiro Sangrento"] = {
1280929,
},
["Incunábulo do Escudeiro do Punho de Prata"] = {
1280930,
},
["Presas Gotejantes"] = {
1280934,
1280935,
},
["Passo Coleante"] = {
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
["Caneca Imperial"] = {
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
["Proficiência em Postura"] = {
1280961,
},
["Coletar Pináculo Robusto"] = {
1280962,
},
["Coletar Pináculo Elegante"] = {
1280964,
},
["Coletar Chaminé Extravagante"] = {
1280965,
},
["Coletar Chaminé com Sino"] = {
1280966,
},
["Coletar Chaminé com Bordas Robusta"] = {
1280967,
},
["Coletar Chaminé Régia"] = {
1280968,
},
["Coletar Chaminé com Bordas"] = {
1280969,
},
["Coletar Luzerna Abobadada"] = {
1280970,
},
["Coletar Luzerna Régia"] = {
1280971,
},
["Coletar Janela de Fênix Régia"] = {
1280972,
},
["Coletar Janela de Fênix Abobadada"] = {
1280973,
},
["Coletar Entrada Discreta"] = {
1280974,
},
["Coletar Entrada Grandiosa"] = {
1280975,
},
["Coletar Entrada Elegante"] = {
1280976,
},
["Coletar Telhado Abobadado"] = {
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
["Coletar Entalhado"] = {
1280978,
1280989,
1280990,
},
["Coletar Telhado Facetado"] = {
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
["Coletar Artesão"] = {
1280980,
1280986,
1280995,
},
["Coletar Arcos"] = {
1280981,
1280987,
1280993,
},
["Coletar Telhado em Camadas"] = {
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
["Coletar Janela Filigranada"] = {
1280996,
},
["Coletar Janela com Cachepot"] = {
1280997,
},
["Coletar Janela com Bordas"] = {
1280998,
},
["Coletar Luzerna Elegante"] = {
1280999,
},
["Coletar Pináculo Simples"] = {
1281000,
},
["Coletar Pináculo Facetado"] = {
1281001,
},
["Coletar Pináculo Arqueado"] = {
1281002,
},
["Coletar Janela de Fênix Abobadada - Ameixa"] = {
1281004,
},
["Coletar Janela de Fênix Régia - Ameixa"] = {
1281005,
},
["Coletar Janela de Fênix Abobadada - Carvão"] = {
1281006,
},
["Coletar Janela de Fênix Régia - Carvão"] = {
1281007,
},
["Coletar Janela de Fênix Abobadada - Esmeralda"] = {
1281008,
},
["Coletar Janela de Fênix Régia - Esmeralda"] = {
1281009,
},
["Coletar Janela de Fênix Abobadada - Oceano"] = {
1281011,
},
["Coletar Janela de Fênix Régia - Oceano"] = {
1281012,
},
["Copo Rústico"] = {
1281013,
},
["Coletar Janela de Fênix Abobadada - Safira"] = {
1281014,
},
["Coletar Janela de Fênix Régia - Safira"] = {
1281015,
},
["Coletar Luzerna Régia - Ameixa"] = {
1281016,
},
["Coletar Luzerna Régia - Carvão"] = {
1281017,
},
["Coletar Luzerna Régia - Esmeralda"] = {
1281018,
},
["Coletar Luzerna Régia - Oceano"] = {
1281019,
},
["Coletar Luzerna Régia - Safira"] = {
1281020,
},
["Coletar Pináculo Arqueado - Ameixa"] = {
1281021,
},
["Coletar Pináculo Arqueado - Carvão"] = {
1281022,
},
["Coletar Pináculo Arqueado - Esmeralda"] = {
1281023,
},
["Coletar Pináculo Arqueado - Oceano"] = {
1281024,
},
["Coletar Pináculo Arqueado - Safira"] = {
1281025,
},
["Coletar Luzerna Elegante - Ameixa"] = {
1281027,
},
["Coletar Luzerna Abobadada - Ameixa"] = {
1281028,
},
["Coletar Luzerna Elegante - Carvão"] = {
1281029,
},
["Coletar Luzerna Abobadada - Carvão"] = {
1281030,
},
["Coletar Luzerna Elegante - Esmeralda"] = {
1281031,
},
["Coletar Luzerna Abobadada - Esmeralda"] = {
1281032,
},
["Coletar Luzerna Elegante - Oceano"] = {
1281033,
},
["Coletar Luzerna Abobadada - Oceano"] = {
1281034,
},
["Coletar Luzerna Elegante - Safira"] = {
1281035,
},
["Coletar Luzerna Abobadada - Safira"] = {
1281036,
},
["Coletar Pináculo Simples - Ameixa"] = {
1281038,
},
["Coletar Pináculo Robusto - Ameixa"] = {
1281040,
},
["Coletar Pináculo Elegante - Ameixa"] = {
1281041,
},
["Coletar Pináculo Simples - Carvão"] = {
1281042,
},
["Coletar Pináculo Facetado - Carvão"] = {
1281043,
},
["Coletar Pináculo Robusto - Carvão"] = {
1281044,
},
["Coletar Pináculo Elegante - Carvão"] = {
1281045,
},
["Coletar Pináculo Simples - Esmeralda"] = {
1281046,
},
["Coletar Pináculo Facetado - Esmeralda"] = {
1281047,
},
["Filhote de Asassol"] = {
1281048,
},
["Coletar Pináculo Robusto - Esmeralda"] = {
1281049,
},
["Coletar Pináculo Elegante - Esmeralda"] = {
1281050,
},
["Coletar Pináculo Simples - Oceano"] = {
1281051,
},
["Coletar Pináculo Facetado - Oceano"] = {
1281052,
},
["Coletar Pináculo Robusto - Oceano"] = {
1281053,
},
["Coletar Pináculo Elegante - Oceano"] = {
1281054,
},
["Coletar Pináculo Simples - Safira"] = {
1281056,
},
["Coletar Pináculo Facetado - Safira"] = {
1281057,
},
["Coletar Pináculo Robusto - Safira"] = {
1281058,
},
["Coletar Pináculo Elegante - Safira"] = {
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
["Coletar Entrada Elegante - Ameixa"] = {
1281112,
},
["Coletar Entrada Elegante - Carvão"] = {
1281113,
},
["Coletar Entrada Elegante - Esmeralda"] = {
1281114,
},
["Coletar Entrada Elegante - Oceano"] = {
1281115,
},
["Coletar Entrada Elegante - Safira"] = {
1281116,
},
["Coletar Entrada Grandiosa - Ameixa"] = {
1281117,
},
["Coletar Entrada Grandiosa - Carvão"] = {
1281118,
},
["Coletar Entrada Grandiosa - Esmeralda"] = {
1281119,
},
["Coletar Entrada Grandiosa - Oceano"] = {
1281120,
},
["Coletar Entrada Grandiosa - Safira"] = {
1281121,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Coletar Chaminé de Pedra - Noz-moscada"] = {
1281125,
},
["Coletar Chaminé de Pedra - Ferrugem"] = {
1281126,
},
["Coletar Chaminé de Pedra - Oceano"] = {
1281127,
},
["Coletar Chaminé de Pedra - Mostarda"] = {
1281128,
},
["Coletar Chaminé de Pedra - Floresta"] = {
1281129,
},
["Coletar Entrada de Sucata - Noz-moscada"] = {
1281130,
},
["Coletar Entrada de Sucata - Ferrugem"] = {
1281132,
},
["Coletar Entrada de Sucata - Oceano"] = {
1281133,
},
["Coletar Entrada de Sucata - Mostarda"] = {
1281134,
},
["Coletar Entrada de Sucata - Floresta"] = {
1281135,
},
["Coletar Entrada com Ponte Levadiça - Ferrugem"] = {
1281136,
},
["Coletar Entrada com Ponte Levadiça - Noz-moscada"] = {
1281137,
},
["Coletar Entrada com Ponte Levadiça - Oceano"] = {
1281138,
},
["Coletar Entrada com Ponte Levadiça - Mostarda"] = {
1281139,
},
["Coletar Entrada com Ponte Levadiça - Floresta"] = {
1281140,
},
["Coletar Entrada Coberta - Noz-moscada"] = {
1281141,
},
["Coletar Entrada Coberta - Ferrugem"] = {
1281142,
},
["Coletar Entrada Coberta - Oceano"] = {
1281143,
},
["Coletar Entrada Coberta - Mostarda"] = {
1281144,
},
["Coletar Entrada Coberta - Floresta"] = {
1281145,
},
["Coletar Bosque"] = {
1281146,
1281149,
1281152,
},
["Coletar Adornado"] = {
1281147,
1281150,
1281153,
},
["Coletar Pedra"] = {
1281148,
1281151,
1281154,
},
["Coletar Chaminé do Bosque - Violeta"] = {
1281155,
},
["Coletar Chaminé do Bosque - Noz-moscada"] = {
1281156,
},
["Coletar Chaminé do Bosque - Floresta"] = {
1281157,
},
["Coletar Chaminé do Bosque - Ameixa"] = {
1281158,
},
["Coletar Chaminé do Bosque - Oceano"] = {
1281159,
},
["Coletar Chaminé do Bosque - Ocre"] = {
1281160,
},
["Coletar Chaminé Antiquada Alta - Violeta"] = {
1281161,
},
["Coletar Chaminé Antiquada Alta - Noz-moscada"] = {
1281162,
},
["Coletar Chaminé Antiquada Alta - Floresta"] = {
1281163,
},
["Coletar Chaminé Antiquada Alta - Ameixa"] = {
1281164,
},
["Coletar Chaminé Antiquada Alta - Oceano"] = {
1281165,
},
["Coletar Chaminé Antiquada Alta - Ocre"] = {
1281166,
},
["Coletar Chaminé Rústica - Violeta"] = {
1281167,
},
["Coletar Chaminé Rústica - Noz-moscada"] = {
1281168,
},
["Coletar Chaminé Rústica - Floresta"] = {
1281169,
},
["Coletar Chaminé Rústica - Ameixa"] = {
1281170,
},
["Coletar Chaminé Rústica - Oceano"] = {
1281171,
},
["Coletar Chaminé Rústica - Ocre"] = {
1281172,
},
["Coletar Chaminé Adornada - Violeta"] = {
1281173,
},
["Coletar Chaminé Adornada - Noz-moscada"] = {
1281174,
},
["Coletar Chaminé Adornada - Floresta"] = {
1281175,
},
["Coletar Chaminé Adornada - Ameixa"] = {
1281176,
},
["Coletar Chaminé Adornada - Oceano"] = {
1281177,
},
["Criticalidade"] = {
1281178,
1281184,
1284702,
},
["Coletar Chaminé Adornada - Ocre"] = {
1281179,
},
["Coletar Chaminé Antiquada Baixa - Violeta"] = {
1281180,
},
["Coletar Chaminé Antiquada Baixa - Noz-moscada"] = {
1281181,
},
["Coletar Chaminé Antiquada Baixa - Floresta"] = {
1281182,
},
["Coletar Chaminé Antiquada Baixa - Ameixa"] = {
1281183,
},
["Coletar Chaminé Antiquada Baixa - Oceano"] = {
1281185,
},
["Coletar Chaminé Antiquada Baixa - Ocre"] = {
1281186,
},
["Coletar Entrada do Bosque - Violeta"] = {
1281187,
},
["Coletar Entrada do Bosque - Noz-moscada"] = {
1281188,
},
["Coletar Entrada do Bosque - Floresta"] = {
1281189,
},
["Coletar Entrada do Bosque - Ocre"] = {
1281190,
},
["Coletar Entrada do Bosque - Ameixa"] = {
1281191,
},
["Coletar Entrada do Bosque - Oceano"] = {
1281192,
},
["Coletar Entrada Adornada - Violeta"] = {
1281193,
},
["Coletar Entrada Adornada - Noz-moscada"] = {
1281195,
},
["Coletar Entrada Adornada - Floresta"] = {
1281196,
},
["Coletar Entrada Adornada - Ocre"] = {
1281197,
},
["Coletar Entrada Adornada - Ameixa"] = {
1281198,
},
["Coletar Entrada Adornada - Oceano"] = {
1281199,
},
["Coletar Entrada Rústica - Violeta"] = {
1281200,
},
["Coletar Entrada Rústica - Noz-moscada"] = {
1281201,
},
["Coletar Entrada Rústica - Floresta"] = {
1281202,
},
["Coletar Entrada Rústica - Ocre"] = {
1281203,
},
["Coletar Entrada Rústica - Ameixa"] = {
1281204,
},
["Coletar Entrada Rústica - Oceano"] = {
1281205,
},
["Coletar Telhado do Bosque"] = {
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
["Coletar Telhado Adornado"] = {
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
["Coletar Telhado Rústico"] = {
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
["Coletar Luzerna do Bosque - Violeta"] = {
1281261,
},
["Coletar Luzerna do Bosque - Noz-moscada"] = {
1281262,
},
["Coletar Luzerna do Bosque - Floresta"] = {
1281263,
},
["Coletar Luzerna do Bosque - Ocre"] = {
1281264,
},
["Coletar Luzerna do Bosque - Ameixa"] = {
1281265,
},
["Coletar Luzerna do Bosque - Oceano"] = {
1281266,
},
["Coletar Luzerna Antiquada"] = {
1281267,
},
["Coletar Luzerna Adornada - Violeta"] = {
1281268,
},
["Coletar Luzerna Adornada - Noz-moscada"] = {
1281269,
},
["Coletar Luzerna Adornada - Floresta"] = {
1281270,
},
["Coletar Luzerna Adornada - Ocre"] = {
1281271,
},
["Coletar Luzerna Adornada - Ameixa"] = {
1281272,
},
["Coletar Luzerna Adornada - Oceano"] = {
1281273,
},
["Coletar Torre do Bosque - Violeta"] = {
1281274,
},
["Coletar Torre do Bosque - Noz-moscada"] = {
1281275,
},
["Coletar Torre do Bosque - Floresta"] = {
1281276,
},
["Coletar Torre do Bosque - Ocre"] = {
1281277,
},
["Coletar Torre do Bosque - Ameixa"] = {
1281278,
},
["Coletar Torre do Bosque - Oceano"] = {
1281279,
},
["Coletar Torre de Madeira Adornada - Violeta"] = {
1281280,
},
["Coletar Torre de Madeira Adornada - Noz-moscada"] = {
1281281,
},
["Coletar Torre de Madeira Adornada - Floresta"] = {
1281282,
},
["Coletar Torre de Madeira Adornada - Ocre"] = {
1281283,
},
["Coletar Torre de Madeira Adornada - Ameixa"] = {
1281284,
},
["Coletar Torre de Madeira Adornada - Oceano"] = {
1281285,
},
["Coletar Torre de Pedra Rústica - Violeta"] = {
1281286,
},
["Coletar Torre de Pedra Rústica - Noz-moscada"] = {
1281287,
},
["Coletar Torre de Pedra Rústica - Floresta"] = {
1281288,
},
["Coletar Torre de Pedra Rústica - Ocre"] = {
1281289,
},
["Coletar Torre de Pedra Rústica - Ameixa"] = {
1281290,
},
["Coletar Torre de Pedra Rústica - Oceano"] = {
1281291,
},
["Coletar Torre de Madeira Rústica - Violeta"] = {
1281292,
},
["Coletar Torre de Madeira Rústica - Noz-moscada"] = {
1281293,
},
["Coletar Torre de Madeira Rústica - Floresta"] = {
1281294,
},
["Coletar Torre de Madeira Rústica - Ocre"] = {
1281295,
},
["Coletar Torre de Madeira Rústica - Ameixa"] = {
1281296,
},
["Coletar Torre de Madeira Rústica - Oceano"] = {
1281297,
},
["Coletar Torre de Pedra Adornada - Violeta"] = {
1281298,
},
["Coletar Torre de Pedra Adornada - Noz-moscada"] = {
1281299,
},
["Rosnado de Nalorakk"] = {
1281300,
},
["Coletar Torre de Pedra Adornada - Floresta"] = {
1281301,
},
["Coletar Torre de Pedra Adornada - Ocre"] = {
1281302,
},
["Coletar Torre de Pedra Adornada - Ameixa"] = {
1281303,
},
["Coletar Torre de Pedra Adornada - Oceano"] = {
1281304,
},
["Coletar Janela do Bosque"] = {
1281305,
},
["Coletar Janela Antiquada"] = {
1281306,
},
["Coletar Janela Arqueada"] = {
1281307,
},
["Coletar Janela de Treliça"] = {
1281308,
},
["Coletar Janela Adornada"] = {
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
["Caneco de Bebida"] = {
1281320,
},
["Coletar Fios de Feno Espalhados"] = {
1281321,
},
["Coletar Fios de Feno Soprados pelo Vento"] = {
1281322,
},
["Coletar Fios de Feno Pisoteados"] = {
1281323,
},
["Coletar Lanterna do Marco do Fundador Montada"] = {
1281324,
},
["Coletar Lanterna de Taberna Montada"] = {
1281325,
},
["[DNT] After Teleport - Maintain Summon"] = {
1281327,
1281497,
},
["Receptáculo Enferrujado"] = {
1281328,
},
["Adorno Ilusório Conjurado - Luz Florescente"] = {
1281332,
},
["Adorno Ilusório Conjurado - Abraço da Natureza"] = {
1281333,
},
["Adorno Ilusório Conjurado - Maculado pelo Caos"] = {
1281334,
},
["Conjurar Velino"] = {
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
["Códice Infindo da Luz Florescente"] = {
1281342,
},
["[DNT] Play Scene + Send Event"] = {
1281344,
},
["[DNT] Despawn Decimus Clone"] = {
1281345,
},
["Códice Infindo da Graça da Natureza"] = {
1281348,
},
["Códice Infindo do Maculado pelo Caos"] = {
1281349,
},
["[DNT] Cancel Convos + Cancel Cutscene Aura"] = {
1281350,
},
["Coletar Códice Infindo da Luz Florescente"] = {
1281355,
},
["Coletar Códice Infindo da Graça da Natureza"] = {
1281356,
},
["Coletar Códice Infindo do Maculado pelo Caos"] = {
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
["Mergulhado em Caos"] = {
1281371,
1281375,
1287837,
},
["Aguentar o Tranco"] = {
1281377,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["Evento de RP de Abate de Chefe"] = {
1281387,
},
["Coletar Troféu Argênteo do Subjugador da Torre do Caos"] = {
1281392,
},
["[DNT] Blue Armor"] = {
1281395,
},
["Relíquia Antiga"] = {
1281397,
1281398,
},
["TESTING VFX [DNT]"] = {
1281400,
},
["Vacuidade"] = {
1281403,
1281404,
1281408,
},
["Imersões de Pré-série de Midnight"] = {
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
["Lanças do Caos"] = {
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
["Taça de Bebericar"] = {
1281452,
},
["Rupturas Caóticas"] = {
1281453,
},
["Gume Umbrático"] = {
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
["Peça Cosmética"] = {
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
["Escudo de Emergência"] = {
1281506,
},
["Raiva do Protetor"] = {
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
["Voltando do Inferno"] = {
1281511,
},
["[DNT] Give Ability - Command Lynx - Aura"] = {
1281514,
},
["Comandar Lince"] = {
1281515,
},
["Tacar Alga"] = {
1281521,
},
["Véu Cinzento"] = {
1281528,
},
["Ímpeto do Oblívio"] = {
1281532,
1281533,
1281534,
},
["Necro Light Chest [DNT]"] = {
1281571,
},
["Guia da Colheita"] = {
1281572,
1281573,
},
["Amarras da Luz Caótica"] = {
1281574,
1281580,
1281581,
},
["Patada Gravitacional"] = {
1281582,
},
["Matador de Cobras"] = {
1281600,
},
["Mergulho do Clarão"] = {
1281602,
1281605,
},
["Apagão Branco"] = {
1281638,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["Punição Virulenta"] = {
1281657,
},
["Quase Peguei Ela"] = {
1281658,
},
["Ajudar Mandra"] = {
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
["Tábua de Queijos"] = {
1281667,
},
["[DNT] Cancel Flamethrower"] = {
1281668,
},
["Sinalizador Aceso"] = {
1281673,
1281674,
},
["Cristal de Luaprata Encantado"] = {
1281676,
},
["Caixote de Suprimentos de Luaprata"] = {
1281677,
},
["Lanterna Talassiana Encantada"] = {
1281678,
},
["Tomo Talassiano Encantado"] = {
1281679,
},
["Kit de Papelaria Encantado"] = {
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
["Enriquecendo"] = {
1281690,
},
["Cinzal de Jan'alai"] = {
1281691,
1287065,
},
["O Sopro de Jan'alai"] = {
1281692,
1281693,
1286857,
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
["Rosquinha que Passou do Ponto"] = {
1281702,
},
["Portal para Fada"] = {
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
["Feixe Gélido"] = {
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
["Aterrissagem Brusca"] = {
1281745,
},
["[DNT] Periodic Test Spell"] = {
1281746,
},
["Campos de Observação"] = {
1281747,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["Pacote de Suprimentos do Aprendiz Ávido"] = {
1281792,
},
["Escudo Torrencial"] = {
1281803,
},
["Teleportar para o Ninho do Mestre"] = {
1281818,
1281819,
},
["Tormenta Tempestiva"] = {
1281841,
1281897,
1281900,
},
["Alvo Pequeno do Frenesi Arrebentador"] = {
1281850,
},
["Constellarium"] = {
1281855,
},
["Vivendo a História como um Trolesa"] = {
1281858,
},
["Vivendo a História como uma Trolesa"] = {
1281859,
1281860,
},
["Sobrepujado pelo Caos"] = {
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
["Espuma Pestilenta"] = {
1281907,
1281908,
1281910,
1281913,
1281925,
1282078,
1295672,
},
["Apaga-mentes"] = {
1281909,
},
["Rememorar"] = {
1281915,
},
["Vento Tenaz"] = {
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
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Interact"] = {
1282002,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - onSpawn"] = {
1282003,
},
["Fundão Abissal"] = {
1282004,
1282006,
1282008,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Exit"] = {
1282015,
},
["Banco Animado"] = {
1282018,
1282100,
},
["Adição de Evocação 06"] = {
1282025,
1282026,
},
["Coleira de Tretínio"] = {
1282029,
},
["[DNT] Mask VFX"] = {
1282030,
},
["Flag Tracker [DNT]"] = {
1282033,
},
["Nascente da Sombra Adentro"] = {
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
["Rei Caído Salhadaar"] = {
1282042,
},
["Arma de Cerco"] = {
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
["Olhar de Ula'tek"] = {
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
["Olhar Fulgurante de Ula'tek"] = {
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
["Olhar Ardente"] = {
1282105,
},
["[DNT] Revert Objective Test"] = {
1282107,
},
["Néctar Floral de Herança"] = {
1282111,
},
["Infecção Adaptativa"] = {
1282114,
1282116,
1282117,
1282159,
1282184,
1298788,
},
["Chamas de Atal'Utek"] = {
1282118,
1308806,
},
["[dnt] Quest Item Usable"] = {
1282121,
},
["Salto Desesperado"] = {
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
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Start"] = {
1282169,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Countdown"] = {
1282172,
},
["Imune a Dano"] = {
1282186,
},
["Apocalipse do Caos"] = {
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
["Força nas Sombras"] = {
1282201,
1294288,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Subtract Minute"] = {
1282205,
},
["Idioma Hara'ni"] = {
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
["Fisgado!"] = {
1282228,
},
["[DNT]Light Source"] = {
1282230,
},
["Núcleos Caóticos"] = {
1282246,
},
["Fissão Cósmica"] = {
1282249,
1282372,
1282390,
},
["Estouro Astral"] = {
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
["Impacto da Alma"] = {
1282263,
},
["Corcel Férreo Guilneano"] = {
1282268,
},
["Núcleo Carregado"] = {
1282269,
1282373,
1282375,
},
["Segundo Corte"] = {
1282271,
1282417,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Turn Evil"] = {
1282273,
},
["Corcel do Viajante de Lenhâmbar"] = {
1282274,
},
["Corcel Rebelde de Lenhardente"] = {
1282275,
},
["Corcel do Legalista de Guilnéas"] = {
1282276,
},
["[DNT] Backup Tomb Time"] = {
1282277,
},
["Presa Agarrada"] = {
1282285,
},
["Peçonha Volátil"] = {
1282288,
1282419,
1292156,
1292157,
1292287,
1292289,
1292576,
1310005,
},
["Inundação de Floraluz"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["Familiar Elétrico de Oufi"] = {
1282299,
},
["Evocar Familiar Elétrico de Oufi"] = {
1282310,
},
["Fulminação de Atal'Utek"] = {
1282313,
1308975,
},
["[DNT] Cosmetic - Light Explosion Self"] = {
1282341,
},
["Cosmetic - TRIBUTE - Chris Burnett - Hold Magnifying Glass [DNT]"] = {
1282342,
},
["Assistência de Sentinela"] = {
1282344,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Voragem Implacável"] = {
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
["Jogar Favo de Mel"] = {
1282388,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["Peçonha Coalescida"] = {
1282403,
1282408,
1299781,
},
["Colheita Nuclear"] = {
1282412,
1282423,
1282425,
1282428,
1284580,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Indumentária: Traje Urbano de Legalista de Guilnéas"] = {
1282420,
},
["Indumentária: Traje Urbano de Legalista de Pedra Incandescente"] = {
1282421,
},
["Indumentária: Traje Urbano de Rebelde de Lenhardente"] = {
1282424,
},
["Indumentária: Vestuário do Viajante de Lenhâmbar"] = {
1282426,
},
["Sangue Infiltrante"] = {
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
["Criar Manacélula Sobrecarregada"] = {
1282438,
1283540,
1289848,
},
["Ping de Silvar"] = {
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
["Coletar Luminária ao Estilo Talian Sin'dorei"] = {
1282449,
},
["Arbuíno de Dorso Floral"] = {
1282450,
},
["Arbuíno de Dorso Âmbar"] = {
1282453,
},
["Quebra-coco Evinúcleo"] = {
1282455,
},
["P.O.U. x3"] = {
1282456,
},
["Rifle do Competidor Talassiano"] = {
1282457,
},
["Tonteira Leve"] = {
1282462,
},
["Abelha Quebradora"] = {
1282471,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["Presas do Altar Enrolado"] = {
1282487,
1282500,
1282512,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["Dádiva da Persistência"] = {
1282488,
1282490,
},
["Dádiva de Celeridade"] = {
1282491,
1282492,
},
["Dádiva da Prosperidade"] = {
1282493,
1282494,
1286184,
1286218,
},
["Dádiva da Glória"] = {
1282496,
1282497,
},
["Domínio de Argus: Lady Látega"] = {
1282501,
},
["Domínio de Argus: Grã-bruxa Alythessa"] = {
1282502,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["Toxina da Presa Dupla"] = {
1282520,
1283345,
1283356,
1300322,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["cancel invis"] = {
1282524,
},
["Suicídio Fantasma"] = {
1282578,
},
["Pedra de Lastro"] = {
1282581,
},
["Projetando um Lança-gelo"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["Largar o Canhão"] = {
1282586,
},
["Fontes de Loucura"] = {
1282589,
1282596,
1282599,
1282613,
1282667,
1282673,
},
["Evocar Algibeira"] = {
1282592,
},
["Toque de Apatia"] = {
1282593,
},
["[DNT] Loot Summon to Threat List"] = {
1282594,
},
["Bile Catalítica"] = {
1282601,
1282602,
1282616,
1282622,
1282874,
1282931,
1287540,
},
["Mana Interrompido"] = {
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
["Corvos do Luar"] = {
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
["À Queima-roupa"] = {
1282658,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["12.0.1_[TAZ] Play Bartender Cameo Timeline Scene (DNT)"] = {
1282669,
},
["No Relógio"] = {
1282696,
},
["Patrulhas"] = {
1282714,
1291109,
},
["Cadáver Maculado"] = {
1282716,
1290671,
},
["Cadáveres Maculados"] = {
1282739,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Fantômico"] = {
1282743,
},
["Coração do Bando"] = {
1282747,
},
["Desdém do Guardião"] = {
1282750,
1282751,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["Núcleo Caótico Ascendente"] = {
1282778,
},
["Ascendente Forjado no Caos"] = {
1282784,
1282787,
1282876,
},
["Coletar Tapete do Jardim Verdejante"] = {
1282788,
},
["Pergaminho da Reflexão"] = {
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
["Galochas de Gral"] = {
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
["Detonação de Luz"] = {
1282868,
},
["Peçonha Corrosiva"] = {
1282869,
1282873,
1287232,
1296048,
1296565,
},
["Velocidade Dimensional"] = {
1282875,
},
["Estouro do Meridiano"] = {
1282880,
},
["Situações da Provação do Estilo"] = {
1282881,
},
["Equipar Traje de Transmogrificação Provação do Estilo"] = {
1282882,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Spawn Spell"] = {
1282884,
},
["Comunhão Felina"] = {
1282885,
},
["Proteção de Pó-de-aln Fugaz"] = {
1282888,
},
["Mordida Nauseante"] = {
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
["Sentar + Pescar"] = {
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
["Marcador de Portão"] = {
1282928,
1291124,
1291125,
1291126,
},
["Fonte da Alma Tempestuosa"] = {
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
["Falcostruz Corrompido pelo Caos"] = {
1282936,
},
["Rajada Lamigelo"] = {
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
["Fraqueza Aglomerada"] = {
1282944,
},
["Arca do Herói"] = {
1282946,
},
["Abridor de Portão"] = {
1282952,
1282958,
1291127,
1291128,
1291129,
},
["Guarda-pórtico"] = {
1282959,
},
["Conferência no Portão"] = {
1282960,
1282961,
1282962,
},
["Orbes Dissipadores de Tempestades"] = {
1282967,
1282968,
1282969,
1282970,
},
["Aperto Sombrio"] = {
1282981,
1282982,
},
["[DNT] Throw Treat"] = {
1282988,
},
["[DNT] Bakar Snags Treat"] = {
1282989,
},
["Arremessar Glândula de Chocatripa"] = {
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
["Indumentária: Guarda Andarilho do Sol Azul"] = {
1283002,
},
["Máximo de Oferendas Adquiridas"] = {
1283004,
},
["Veneno Dilacerante"] = {
1283005,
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
["Céus Rasgados pelo Meridiano"] = {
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
["Seta de Bagata"] = {
1283079,
},
["Monstruosidade Mutagênica"] = {
1283090,
},
["[DNT] Consumptor Summon On Matrean - Periodic Aura"] = {
1283091,
},
["Regeneração Mutante"] = {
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
["Agarrão Venenoso"] = {
1283131,
},
["Correnteza de Dragagem"] = {
1283138,
1283303,
1283310,
},
["Colisão de Braça"] = {
1283139,
},
["Surto Encharcante"] = {
1283140,
1283149,
1283243,
},
["Combinar Estilhaços do Caos Ascendente"] = {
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
["Evocar Maga da Teia"] = {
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
["Reconvocação Dimensional"] = {
1283277,
1283278,
1283280,
1283330,
1283331,
1283332,
},
["Terra Nóxia"] = {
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
["Atacar Esse Aqui"] = {
1283282,
},
["Coesão Espiritual"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["Marés Enfurecidas"] = {
1283296,
1299530,
},
["Aranhas Invernais"] = {
1283304,
1283305,
1283306,
1283307,
1283308,
1283363,
1284010,
},
["Proteção de Pó-de-aln Diminuto"] = {
1283314,
},
["Controlar o Santuário"] = {
1283317,
},
["Ruptura da Presa Dupla"] = {
1283359,
},
["Letargia de Luz"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["Estilhaço de Luz Fragmentado"] = {
1283377,
1283379,
},
["Estilhaço de Luz Abençoante"] = {
1283378,
},
["Relíquia Sepulcral Enigmática"] = {
1283380,
},
["Sobrecarga de Relíquia"] = {
1283381,
},
["Indumentária: Induto de Batalha Pintado do Galganoite"] = {
1283382,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["Pisantes Arco-íris"] = {
1283386,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["Expulsar Mana"] = {
1283392,
1283396,
1283397,
1283398,
},
["Sedento de Poder"] = {
1283393,
1283522,
},
["Feixe Deslocador"] = {
1283394,
1283411,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["Mover-se para Cá"] = {
1283417,
},
["Fim de jogo de Midnight"] = {
1283431,
},
["Caminho Torto"] = {
1283435,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["Pop-up de Fim de Jogo"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["Corredor dos Gnomos"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["Ótimo Trabalho!"] = {
1283458,
},
["Chuva de Pó de Aln"] = {
1283468,
},
["Proteção de Pó-de-aln"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["Fé Extinta"] = {
1283473,
},
["Blindagem Pango"] = {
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
["Coletar Poltrona Alongada das Fontes Pedregosas"] = {
1283501,
},
["Bálsamo de Florráptor"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Indumentária: Induto de Batalha Pintado do Invoca-sol"] = {
1283515,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["Esquife do Nexus"] = {
1283519,
},
["Acariciar Vira-lata"] = {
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
["Realimentação do Nexus"] = {
1283538,
},
["Barreira do Nexus"] = {
1283539,
1283543,
},
["Presença Combustiva"] = {
1283546,
1283547,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["Conduzindo Cãozinho"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["Infiltrando!"] = {
1283556,
},
["Carregando \"Ingrediente\" Excêntrico"] = {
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
["Armadilha de Poça de Peçonha"] = {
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
["Beijo da Viúva"] = {
1283623,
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
["Toque da Viúva"] = {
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
["Brinquedo Mais Favorito"] = {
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
["Indumentária: Induto de Batalha Pintado do Caça-manhã"] = {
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
["Martelo do Vazio Ascendente"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["Impacto Kapara"] = {
1283722,
},
["Ver como o Vira-lata Está"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["Teleportar para o Sacrário de Astalor"] = {
1283730,
},
["Opção de Armadilha de Caça a Objetos: Esfera do Caos"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["Ganho da Vitória"] = {
1283753,
},
["Preço da Vitória"] = {
1283754,
},
["Opção de Armadilha de Caça a Objetos: Armadilha de Areia"] = {
1283759,
},
["Opção de Armadilha de Caça a Objetos: Fumaça e Espelhos"] = {
1283760,
},
["Opção de Armadilha de Caça a Objetos: Pássaro Canoro"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["Transmutar Oblívio Voraz"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["Pergaminho da Busca"] = {
1283790,
},
["Bolha de Pulmostufa"] = {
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
["Encoleirar Cãozinho"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["Reiniciar Verificação"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["Fonte Ofídica Sombria"] = {
1283829,
},
["Fonte Ofídica Ardente"] = {
1283830,
},
["Fonte Ofídica que Sangra"] = {
1283831,
},
["Machadeiro Moedor"] = {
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
["Prontidão da Estação de Petiscos"] = {
1283833,
},
["Buscatrevas Zothalado"] = {
1283837,
},
["Buscafundo Zothalado"] = {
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
["Periódico de Elemental da Terra Alvoroçado"] = {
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
["Criar Grade"] = {
1283886,
},
["Erupção Rochosa"] = {
1283887,
1283889,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["Criar Grade - Parte de Parede"] = {
1283890,
},
["Rocha Muito Grande"] = {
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
["Roca do Sol Pintada de Ocaso"] = {
1283908,
},
["Roca do Sol Pintada de Chamas"] = {
1283910,
},
["[PH] Giant Eagle Sunwalker Mount White"] = {
1283911,
},
["Invasão de Nêmesis"] = {
1283918,
},
["Use Hotel Back Entrance (DNT)"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["Magia Coalescente"] = {
1283942,
},
["Impulso Purificante"] = {
1283944,
},
["Abundância de Pontos de Vida"] = {
1283946,
},
["Magias Velozes"] = {
1283947,
},
["Acelerando Bastante"] = {
1283948,
},
["Resiliência Ritual"] = {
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
["Indumentária: Totem do Andarilho do Sol Azul"] = {
1283969,
},
["Grande Entrada do Nullaeus"] = {
1283973,
},
["Indumentária: Totem do Andarilho do Sol Escuro"] = {
1283980,
},
["Poder do Ritual"] = {
1283983,
},
["Indumentária: Totem do Andarilho do Sol Dourado"] = {
1283985,
},
["Indumentária: Totem do Andarilho do Sol Branco"] = {
1283986,
},
["Chefe da Hoste Devoradora"] = {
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
["Frangibilidade"] = {
1284019,
1284469,
1284474,
1288765,
1288767,
},
["Carregar Cesta"] = {
1284028,
},
["Poço dos Enrosca-almas"] = {
1284032,
1285620,
1285623,
1290390,
},
["Rito dos Enrosca-almas"] = {
1284033,
1288772,
1288773,
1288780,
1290407,
},
["Fúria Desemaranhada"] = {
1284034,
},
["Teleporte para Uldaman"] = {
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
["Onda de Radiação"] = {
1284059,
1284064,
1284067,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["Reflexos Dissonantes"] = {
1284080,
1284081,
1284085,
},
["Reflexo Dissonante"] = {
1284082,
1289906,
},
["Realidades Dissonantes"] = {
1284083,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["Passeando com Cãozinho"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["Nebulosa Vinculante"] = {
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
["Barragem de Possessão"] = {
1284103,
1292034,
1292036,
1292055,
1306988,
},
["Golpes Exaurientes"] = {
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
["Coletar Lâmpada de Néon Élfica Purificada"] = {
1284117,
},
["Relativamente Esvaziado"] = {
1284120,
},
["Muito Esvaziado"] = {
1284121,
},
["Esvaziado MESMO"] = {
1284122,
},
["Agarrão de Tentáculo"] = {
1284130,
},
["Crescimento Lento"] = {
1284131,
},
["Secar Cadáveres"] = {
1284132,
},
["Antitoxinas"] = {
1284133,
},
["Pergaminho Dado"] = {
1284134,
},
["Interferência na Dádiva"] = {
1284137,
},
["Troca de Bônus"] = {
1284138,
},
["Proteção Avassaladora"] = {
1284139,
},
["Corte Transpassante"] = {
1284140,
},
["Versatilidade Ritual"] = {
1284141,
},
["Sob os Vigias"] = {
1284144,
},
["Batalha Geral"] = {
1284145,
},
["Cuidando da Própria Vida"] = {
1284146,
},
["Remoção Perigosa"] = {
1284147,
},
["Magias Revertidas"] = {
1284152,
},
["Equilíbrio de Estandarte"] = {
1284153,
},
["Mexendo com o Exército"] = {
1284154,
},
["Proeza Ritual"] = {
1284155,
},
["Consciência de Sanidade"] = {
1284160,
},
["Magias Menos Opressoras"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["Lacunas Mágicas"] = {
1284171,
},
["Perigos Adicionais"] = {
1284172,
},
["Perigos Reduzidos"] = {
1284173,
},
["Imersão em Tesouro"] = {
1284174,
},
["Tesouro Esmagador"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["Fantasma Aparece"] = {
1284186,
},
["Aura: Pode Clicar em Escamas"] = {
1284187,
},
["Aura: Pode Clicar em Tripas"] = {
1284188,
},
["Aura: Pode Clicar em Pérola"] = {
1284189,
},
["Concocção Pungente"] = {
1284190,
},
["Peçonha Viva"] = {
1284207,
1284209,
1284430,
1284431,
1284432,
1284445,
1284446,
1284455,
1291368,
1292441,
},
["Peçonha Sanguínea"] = {
1284208,
1284210,
1284470,
1290178,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["Bênção da Potência Abissal"] = {
1284220,
},
["Escamas Malévolas"] = {
1284221,
1284353,
},
["Bênção das Tempestades de Vidência"] = {
1284222,
},
["Potência Abissal"] = {
1284226,
1284227,
1284228,
1284229,
1284246,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["Coagulação Peçonhenta"] = {
1284251,
1284252,
1284429,
1284454,
},
["Mácula de Caos"] = {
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
["Arremessar no Fogo"] = {
1284304,
},
["Adicionar Ingredientes"] = {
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
["[DNT] No more Ofi"] = {
1284364,
},
["Posicionando o Ovo"] = {
1284378,
},
["Filhotes"] = {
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
["Poder dos Amani"] = {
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
["Gotículas Tóxicas"] = {
1284434,
1284441,
1284443,
1284444,
1284447,
1284449,
1284451,
1285799,
},
["Batida Potencializadora"] = {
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
["Sangue Empesteado"] = {
1284471,
1284483,
1284484,
},
["Miasma Debilitante"] = {
1284477,
1284485,
1284486,
},
["Aceitou Tutorial do Núcleo Caótico Nebuloso"] = {
1284478,
},
["Injeção de Peçonha de Sangue"] = {
1284487,
1284491,
1310126,
},
["Marca de Ácido"] = {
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
["Carregando Gosma Peçonhenta"] = {
1284546,
},
["Visual de Círculo de Entrega"] = {
1284549,
},
["Emanações Coalescentes"] = {
1284550,
},
["Estouro de Relocação"] = {
1284552,
1284554,
1284592,
},
["Lançar Gosma Peçonhenta"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
},
["Vapor Tóxico"] = {
1284561,
1284563,
},
["[DNT] Cosmetic Venom Missile"] = {
1284562,
1284565,
1284585,
},
["Arsenal: Armas do Quebra-draco"] = {
1284566,
},
["[DNT] Circle Visual"] = {
1284568,
1284603,
},
["Arsenal: Armas da Flor do Inferno"] = {
1284569,
},
["[DNT] Venomancer Cosmetic"] = {
1284570,
},
["[DNT] Reward Controller"] = {
1284571,
},
["Morte de Larva"] = {
1284572,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["Sofrendo Hemorragia"] = {
1284586,
},
["Carregando Urna Espiritual"] = {
1284587,
},
["Estase Vitriólica"] = {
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
["Toxinas Helicoidais"] = {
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
["Lançar Urna Espiritual"] = {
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
["Nado Veloz"] = {
1284614,
},
["Carregando Ovo Petrificado"] = {
1284624,
},
["Estilhaços Umbráticos"] = {
1284627,
},
["Icor Estígio"] = {
1284628,
1284633,
},
["Lançar Ovo Petrificado"] = {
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
["Cataclismo Cinzento Dourado"] = {
1284640,
1284656,
},
["Gosma Peçonhenta"] = {
1284651,
},
["Bloodsoaked FX"] = {
1284653,
},
["Ovo Petrificado"] = {
1284654,
},
["Arremessar Urna Espiritual"] = {
1284657,
},
["Atirar Gosma"] = {
1284660,
},
["Morte Conhecida"] = {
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
["Lobo de Montaria Deformado pelo Sha"] = {
1284679,
},
["[DNT] Teleport inside Temple"] = {
1284693,
1284694,
1284695,
},
["Micélio do Esporolorde"] = {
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
["Bomba de Mana Ricocheteante"] = {
1284713,
1284714,
1284717,
1284718,
},
["Poça de Mana"] = {
1284715,
1284716,
},
["Finta Primorosa"] = {
1284726,
1284730,
},
["Energia de Peçonha"] = {
1284728,
},
["Energia Vitriólica"] = {
1284729,
1285190,
},
["Conduíte Instável"] = {
1284738,
1285384,
1285402,
1285414,
1285417,
},
["Lufada Arcana"] = {
1284739,
1284740,
1284741,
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
["Entoando um Feitiço"] = {
1284779,
},
["Expulsão Penumbrosa"] = {
1284785,
1284795,
1298583,
},
["Comando: Arremetida Fásica"] = {
1284791,
},
["Me deixa solar lendário: Nullaeus"] = {
1284796,
},
["Expulsão Conflagrante"] = {
1284814,
1284815,
1298587,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["Prisma de Extermínio"] = {
1284931,
},
["Matriz de Extermínio"] = {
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
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit"] = {
1284961,
},
["Planasporo Luminoso"] = {
1284973,
},
["[DNT] Conversation Start: Stage 02"] = {
1284974,
},
["[DNT] Conversation Start: Stage 02 -> Stage 03"] = {
1284975,
},
["Combinar Lanchesporo Delicioso"] = {
1284976,
},
["Mandando Gato Perdido para Casa"] = {
1284979,
},
["Sinfonia Macabra"] = {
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
["Efeito Secundário de Atordoamento de Explosão"] = {
1284991,
},
["+20 de Pesca de Midnight"] = {
1284998,
},
["Caramujo Espinhento"] = {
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
["Esfera da Alma Liberada"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["Esfera da Alma"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["Iniciar Jaina"] = {
1285045,
1285046,
1285048,
1285049,
},
["Evocar Voo Paranormal"] = {
1285050,
},
["Orbe Gravítico"] = {
1285066,
},
["Coletar Pináculo Ritual Devorador"] = {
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
["Coletar Cavalete de Armas \"Proibido Armas\" do Garçom Bob"] = {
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
["Aro Florescente do Chama-esporos"] = {
1285138,
},
["Cardiesporo do Necrocharco"] = {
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
["Facas de Arremesso"] = {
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
["Cogumelos Protetores"] = {
1285161,
},
["Cogumelos Estilhaçantes"] = {
1285163,
},
["Nullify Guardian Attacks on Creature [DNT]"] = {
1285170,
},
["[DNT] Knife Visual"] = {
1285172,
},
["Punição Divina"] = {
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
["Lançar Correspondência"] = {
1285576,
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
["Mandando Raptor Perdido para Casa"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["Caçador de Demônios Inicial"] = {
1285383,
},
["Descarga Instável"] = {
1285388,
1285446,
},
["[DNT] Movement Test"] = {
1285391,
},
["Véu do Domanaar"] = {
1285392,
1294419,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["Quebrar Véu"] = {
1285401,
1297522,
},
["Perspicácia do Domanaar"] = {
1285403,
},
["Rompendo Véu"] = {
1285404,
},
["Esmagaçado"] = {
1285405,
1285909,
1293730,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["Tomado pelo Caos"] = {
1285418,
},
["Ventos Contrários Enfurecidos"] = {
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
["Liquefeito"] = {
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
["Rajadas Turbulentas"] = {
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
["Congelante"] = {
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
["Cascata Cósmica"] = {
1285493,
1285580,
1285581,
},
["Mordidas Enfurecidas"] = {
1285499,
1286034,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["Fogo Pustulante"] = {
1285508,
1285509,
},
["Coletar Broto de Palmeira de Zuldazar"] = {
1285511,
},
["Coletar Palmeira de Zuldazar Adulta"] = {
1285512,
},
["Coletar Palmeira de Zuldazar em Crescimento"] = {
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
["Ritmo Alucinante"] = {
1285571,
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
["Tormenta em Formação"] = {
1285602,
1285604,
1285622,
1285665,
1285988,
1286658,
},
["Faction Override - Horde to Alliance (DNT)"] = {
1285603,
},
["[DNT] Teleport to Base at End of Lorewalk"] = {
1285608,
},
["Retornar à Forma"] = {
1285609,
1285611,
1315104,
1315106,
},
["Talhos Venenosos"] = {
1285617,
1285618,
},
["Pináculo do Nexus"] = {
1285621,
},
["Saltar para o Chão"] = {
1285628,
},
["Esforço Potencializado"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["Irradiação Instável"] = {
1285633,
1285634,
1285635,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["Marcha do Pavor"] = {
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
["Escoltando Filhote de Kapara"] = {
1285642,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["Bolsa com Movimento Suspeito"] = {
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
["Iniciar Tyr"] = {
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
["Corrida Potencializada"] = {
1285669,
1285686,
},
["Escondendo-se numa Bolsa!"] = {
1285671,
},
["Cancelar Escondendo-se numa Bolsa!"] = {
1285673,
},
["Examinado"] = {
1285677,
},
["Ignição dos Enrosca-almas"] = {
1285681,
1287301,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["Mortalha Preta"] = {
1285685,
},
["[DNT] Arcane Aura"] = {
1285689,
},
["[DNT] Nexus Charged"] = {
1285690,
},
["Expediência"] = {
1285691,
},
["[DNT] Siphoid Idle"] = {
1285694,
},
["Tório Ofuscante"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["Meia-noite Perpétua"] = {
1285722,
1285723,
1287447,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["Turbilhão Uivante"] = {
1285732,
1285828,
1286215,
1287225,
1287243,
1287302,
1301549,
1309058,
},
["Coletar Cesta de Piquenique Auspiciosa"] = {
1285734,
},
["Coletar Marmita Auspiciosa"] = {
1285735,
},
["Bote Voraz"] = {
1285744,
1285746,
1285791,
},
["Fuga Rastejante"] = {
1285752,
1285759,
},
["Impacto de Fuga Rastejante"] = {
1285753,
1285760,
},
["Cobras Fugindo!"] = {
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
["Câmera Pinomática"] = {
1285766,
},
["[DNT] Highlight Sprint"] = {
1285767,
},
["Cancelar Câmera Pinomática"] = {
1285768,
},
["[DNT] Arcane Spark Periodic"] = {
1285793,
},
["Soltem as Feras"] = {
1285794,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["[DO NOT USE]monk ring but 10 min"] = {
1285805,
},
["Limpeza de Brinquedo"] = {
1285809,
},
["[DNT][Not show]"] = {
1285822,
},
["[DNT]Summon 1 for ux test"] = {
1285826,
},
["Corrente do Morticínio"] = {
1285827,
},
["Coletar Panela Tampada Sin'dorei"] = {
1285829,
},
["Coletar Panela Aberta Sin'dorei"] = {
1285830,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["Inexpugnável"] = {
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
["Coletar Tampa de Panela Sin'dorei"] = {
1285875,
},
["Coletar Espeto Chama-serpentes"] = {
1285876,
},
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
},
["Encerrar Corrida"] = {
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
["Voltar pra Pista!"] = {
1285890,
},
["Event Send Test (DNT)"] = {
1285891,
},
["[DNT] Ping Sprint Charge Bunny"] = {
1285893,
},
["Coruja Deformada pelo Sha"] = {
1285897,
},
["[DNT] Speed Pickup Cosmetic"] = {
1285899,
},
["Precipitação de Veneno"] = {
1285901,
},
["Fixate Trigger"] = {
1285906,
},
["Modo de Moldura de Retrato"] = {
1285910,
},
["Fixação Inquietante"] = {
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
["Modo de Moldura Quadrada"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["Teleportar para Quel'Danas"] = {
1285921,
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
["Presença de Ula'tek"] = {
1285961,
1285965,
},
["Explosão de Esquife"] = {
1285966,
1297371,
},
["Evocações Espectrais"] = {
1285971,
1286136,
},
["Evocar Espectros"] = {
1285972,
1285973,
},
["Batida Mortal"] = {
1285974,
},
["Surto Cáustico"] = {
1285979,
1285985,
},
["Projéteis de Veneno"] = {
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
["Tormento Cacofônico"] = {
1285986,
1292022,
},
["[DNT] Cosmetic - Shoot Bow and Set on Fire"] = {
1285993,
},
["Peçonha Cáustica"] = {
1286000,
1290036,
},
["Erupção de Pilar"] = {
1286009,
},
["Runas Vantus Aperfeiçoadas"] = {
1286013,
},
["Missivas Aperfeiçoadas"] = {
1286014,
},
["Trituração Aperfeiçoada"] = {
1286015,
},
["Tintas Aperfeiçoadas"] = {
1286016,
},
["Contratos Aperfeiçoados"] = {
1286017,
},
["Cifras Aperfeiçoadas"] = {
1286018,
},
["[DNT] Aura - Collision"] = {
1286019,
},
["[DNT] Summon - Collision"] = {
1286020,
},
["Entrincheirar"] = {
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
["Teleporte: Tol Dagor OU Base da Trilha das Lendas"] = {
1286061,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["Exibir Widget"] = {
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
["Mudar Proporção da Imagem"] = {
1286105,
},
["[DNT] Old dont use"] = {
1286107,
},
["Teleporte: Arena da Chaga do Caos"] = {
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
["Putriflória"] = {
1286135,
1286533,
},
["Memórias de Alleria"] = {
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
["Decomposição Frenética"] = {
1286161,
1286168,
},
["Virar Pedra!"] = {
1286180,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["Virar Pedra 2!"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["Ejeção Involuntária"] = {
1286222,
},
["Entrar em Controle"] = {
1286228,
},
["Grilhões do Caos"] = {
1286239,
1286305,
1286306,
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
["Gatilho de Detecção de Fantasma"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["Surpresa da Caixa de Saques Dourada do Landro"] = {
1286271,
},
["Perseguição Vingativa"] = {
1286272,
1286274,
1286325,
},
["Bênção de Ânimo"] = {
1286273,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["Presa Negra"] = {
1286308,
1286310,
1286324,
1286326,
1286330,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["Transporte e Atraso de Dissolver"] = {
1286314,
},
["Cajado de Grilhões"] = {
1286315,
},
["Putriflória Virulenta"] = {
1286316,
},
["Carregando Cajado de Grilhões"] = {
1286317,
},
["Grilhões Restritivos"] = {
1286319,
1286730,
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
["Contagem Regressiva para Saída"] = {
1286331,
},
["Carry Staff of Shackles [DNT]"] = {
1286332,
},
["Cospe-veneno"] = {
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
["Reação Sanguínea"] = {
1286354,
1286355,
1291544,
1291547,
},
["Carregar Cajado de Peçonha"] = {
1286359,
},
["Cajado de Peçonha"] = {
1286360,
},
["Carregando Cajado de Peçonha"] = {
1286364,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["Reação Ardente"] = {
1286368,
1286377,
},
["Gotejamento Torpe"] = {
1286369,
1286775,
1294652,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["Acessar Arquivo"] = {
1286385,
1286387,
1292074,
},
["Medicado Recentemente"] = {
1286395,
1286401,
},
["Grito Aterrorizante"] = {
1286399,
1308011,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["Centelha do Caos"] = {
1286408,
},
["Fugir do Relâmpago"] = {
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
["Gargalhada dos Espíritos"] = {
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
["Bênção da Vitória Tenaz"] = {
1286499,
},
["Enrosca-almas Odioso"] = {
1286503,
},
["[DNT] Cosmetic Area Necrotic"] = {
1286505,
},
["[DNT] Add to Ritual Event"] = {
1286524,
1286528,
},
["Coletar Bolsa Presapus Costurada"] = {
1286526,
},
["Coletar Saco Escamoderme com Presas"] = {
1286527,
},
["Indumentária: Traje Skamanegra de Azshara"] = {
1286531,
},
["Indumentária: Traje Escamafunda de Azshara"] = {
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
["Vazamento do Caos"] = {
1286571,
},
["Fissura Escancarada"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["Pacotão de Brasões Brumosos do Aventureiro"] = {
1286592,
},
["Algibeira de Brasões Brumosos do Campeão"] = {
1286602,
},
["Pacote de Brasões Brumosos do Herói"] = {
1286604,
},
["Bolsa de Brasões Brumosos do Veterano"] = {
1286605,
1296002,
},
["Águia Bagateira Corrompida pelo Caos"] = {
1286606,
},
["Aguiazinha Marcada pelo Caos"] = {
1286610,
},
["Algibeira Triunfante de Brasões Brumosos do Campeão"] = {
1286611,
},
["Pacote Comemorativo de Brasões Brumosos do Herói"] = {
1286612,
},
["Aglomerado Glorioso de Brasões Brumosos Míticos"] = {
1286613,
},
["Algibeira Venerável de Brasões Brumosos do Veterano"] = {
1286614,
},
["[DNT] March of Time"] = {
1286615,
1286616,
},
["Fúria Aqir"] = {
1286619,
},
["Coágulo Desagregante"] = {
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
["Gorducho"] = {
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
["Poder Emprestado da Contadora de Histórias"] = {
1286661,
1286663,
},
["Fim da Possessão"] = {
1286662,
1307883,
},
["Moedas Ilusórias"] = {
1286664,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["Teleporte para Fora do Portão Ocidental"] = {
1286676,
},
["Teleporte para Dentro do Portão Ocidental"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["Vivificação de Espírito"] = {
1286681,
1289369,
},
["Infusão Fantasmagórica"] = {
1286682,
1289373,
},
["[DNT] Add to Major01"] = {
1286684,
},
["Coletar Cardume"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["Pescaria de Pescador do Abismo"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["Bolha do Abismo"] = {
1286704,
1289603,
},
["Evocar Bolha do Abismo"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["Rede Empeçonhada"] = {
1286720,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["Marcado como Sacrifício"] = {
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
["Ritual Infundido no Arcano"] = {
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
["Escolta da Carroça de Suprimentos"] = {
1286783,
},
["Ice Block {DNT}"] = {
1286787,
},
["Tessitura Arrepiante"] = {
1286790,
1286794,
1286795,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["Caminho do Verdor Florescente"] = {
1286801,
},
["Caminho do Combatente Brutal"] = {
1286804,
},
["Caminho do Aspirante Digno"] = {
1286807,
},
["Caminho do Contrabandista Ardiloso"] = {
1286809,
},
["Caminho da Evolução Peçonhenta"] = {
1286812,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["Coletar Bolha do Abismo"] = {
1286822,
},
["Emboscada em Bando"] = {
1286825,
},
["Cancelar Flutuador"] = {
1286826,
1293619,
},
["Caminho do Templo Sagrado"] = {
1286828,
},
["Ping de Bolha de Pescaria - Desaparecimento"] = {
1286830,
},
["Caminho do Conquistador Adormecido"] = {
1286831,
},
["Vapores Necróticos"] = {
1286834,
1286835,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["Rumo ao Túmulo"] = {
1286837,
1286840,
1297906,
1308330,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["Infestação Frígida"] = {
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
["Cobras Cadavéricas Explosivas"] = {
1286849,
},
["Fúria dos Agrilhoados"] = {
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
["Contorno da Equipe"] = {
1286865,
},
["Carroça de Suprimentos em Perigo"] = {
1286870,
},
["Estouro de Peçonha"] = {
1286873,
1308947,
},
["Impacto de Peçonha"] = {
1286875,
1286876,
1286878,
},
["Jaktu Gargalha - Evento"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["Bomba Lúgubre"] = {
1286895,
1286901,
1286902,
1310881,
1310882,
1310883,
},
["Buscador de Ovos Cosméticos"] = {
1286903,
1287935,
1310510,
1320142,
1320143,
1320159,
1320161,
},
["Fúria Liberta"] = {
1286905,
1295004,
},
["Véu do Crepúsculo"] = {
1286912,
1290964,
1292572,
},
["Ocaso Eterno"] = {
1286918,
1310752,
1312339,
1313534,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["Chamas Congélidas"] = {
1286921,
1286922,
1294562,
},
["Retirada dos Hal'hadar"] = {
1286938,
},
["Transfer into Scenario (DNT)"] = {
1286939,
1298359,
},
["Transfer back to Overworld (DNT)"] = {
1286941,
},
["Gancho do Pescador"] = {
1286943,
},
["Neve Relampejante"] = {
1286948,
},
["Boia de Esporo"] = {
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
["Marca do Senhor da Bagata"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["Suprimentos de Reparo"] = {
1286983,
1287019,
1288212,
},
["Surto Peçonhento"] = {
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
["Corda de Arpão - Investida com Salto"] = {
1286995,
1293633,
},
["Cisto Viscoso"] = {
1287008,
1287205,
1287460,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["Maré Venenosa"] = {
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
["Colocar Cajado de Peçonha"] = {
1287040,
},
["Colocando Cajado de Peçonha"] = {
1287048,
},
["Sectário Latente"] = {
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
["Colocar Cajado de Grilhões"] = {
1287061,
},
["Colocando Cajado de Grilhões"] = {
1287062,
},
["Sinalizar para Zul'jarra"] = {
1287064,
},
["Cajado de Serpentes"] = {
1287066,
},
["Carregar Cajado de Grilhões"] = {
1287067,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["Colocando Cajado de Serpentes"] = {
1287069,
},
["Graça de Loa"] = {
1287070,
1287081,
},
["Proteção Extra"] = {
1287079,
},
["Lamaçal Torpe"] = {
1287082,
1287086,
1287113,
1287172,
1287173,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["Defesa Arbórea"] = {
1287085,
1287101,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["Cancelar Teleporte para Local Seguro"] = {
1287093,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["Carregar Cajado de Serpentes"] = {
1287098,
1287163,
},
["Golpe de Peçonha"] = {
1287102,
1287116,
1287118,
1287121,
1287122,
},
["Barreira Elemental"] = {
1287117,
},
["Encher de Vida"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["Reação Umbrosa"] = {
1287145,
1287146,
},
["Chamas Rodopiantes"] = {
1287147,
1292797,
1294018,
1294020,
},
["Gelo Rodopiante"] = {
1287148,
1292798,
1294073,
1294074,
},
["Ritual da Pujança"] = {
1287153,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["Arrancando os Cabos"] = {
1287159,
1288140,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["Cabos Arrancados"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["Coração dos Med'jai"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["Renovação da Serpente"] = {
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
["Cuspidura Nóxia"] = {
1287195,
1287223,
1287224,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["Toxina Pestilenta"] = {
1287200,
1287222,
1287226,
1287227,
1287230,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["Totem de Peçonha"] = {
1287207,
1287362,
},
["Marcado pelas Brasas"] = {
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
["Espirais Espectrais"] = {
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
["Santuário de Grilhões"] = {
1287269,
},
["Lâmina Viperivena"] = {
1287271,
},
["Extração Dilacerante"] = {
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
["Possuir Zul'jan"] = {
1287284,
1287290,
1287673,
},
["Força de Sargeras"] = {
1287291,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["Lâmina Viboraçoite"] = {
1287295,
1287305,
},
["Arremetida de Peçonha"] = {
1287312,
1287314,
1287315,
1287316,
1287320,
},
["Dilaceração de Essência"] = {
1287322,
1287426,
1287427,
1287434,
1287983,
1287987,
},
["Drenando Peçonha"] = {
1287331,
1287355,
},
["Fissura de Gelo"] = {
1287337,
1287343,
1287347,
1287351,
1306285,
},
["Manícolo Sobrecarregado"] = {
1287339,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Dracolisco Tocado pelo Caos"] = {
1287357,
},
["Lince Corrompido pelo Caos"] = {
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
["Dracolisco Banhado no Caos"] = {
1287374,
},
["Filhote Tocado pelo Caos"] = {
1287376,
},
["Filhote de Lince Tocado pelo Caos"] = {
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
["Recarga de Fôlego"] = {
1287404,
1287408,
},
["Respirômetro - Aumentar em 30"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["Pré-carregamento de Treinamento"] = {
1287409,
1287410,
1287411,
1287412,
},
["Monstro da Barreira B3"] = {
1287415,
1287432,
},
["Monstro da Barreira B"] = {
1287416,
1287441,
},
["Explosão da Máquina de Raiva"] = {
1287422,
},
["Monstro da Barreira C"] = {
1287423,
1287424,
},
["Orbes Tocados pelo Caos"] = {
1287425,
},
["Monstro da Barreira B2"] = {
1287429,
1287442,
},
["Trocador de Calor"] = {
1287430,
1287440,
},
["Explosão Principal da Máquina de Raiva"] = {
1287431,
},
["Caos Rompido"] = {
1287451,
1287452,
},
["Gancho de Luz"] = {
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
["Aniquilação de Alma"] = {
1287486,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["Kruulzinho"] = {
1287493,
},
["[DNT] Cancel Client Scene Aura"] = {
1287494,
},
["Ímpeto Aéreo"] = {
1287500,
},
["[DNT] Destroying"] = {
1287501,
},
["Pisão em Ovo"] = {
1287505,
},
["Fazer Chamariz"] = {
1287507,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Retirada de Mente Coletiva"] = {
1287531,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["Avanço Rumo ao Túmulo"] = {
1287533,
1287558,
1288792,
},
["Furiostraza"] = {
1287534,
},
["Parasita Envenenado"] = {
1287537,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["Indumentária: Vestuário Ornado do Sir"] = {
1287542,
},
["Runa da Perenidade"] = {
1287555,
1287663,
1287665,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["Onda Lodosa"] = {
1287559,
},
["Evocações Obscuras"] = {
1287562,
1287564,
},
["Chamado à Eclosão"] = {
1287563,
1287567,
1287577,
},
["Pós-imagem Arcana"] = {
1287566,
1287658,
1287694,
},
["Relâmpagos Fulminantes"] = {
1287568,
1287575,
1287576,
},
["Quebrar Possessão"] = {
1287572,
1287580,
},
["Vara Nodosa do Pântano"] = {
1287583,
},
["Seta de Lama"] = {
1287586,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["Repercussão Elástica"] = {
1287591,
},
["Contorcíneo Cáustico"] = {
1287592,
},
["Rastejante Ictérico"] = {
1287593,
},
["Kapara Pelumbral"] = {
1287594,
},
["Morde-cobra Esbelto"] = {
1287598,
},
["Rã-coaxo Firme"] = {
1287599,
},
["Cria Amaldiçoada"] = {
1287600,
},
["Feixe de Lama"] = {
1287602,
1288361,
},
["Dracolisquinho Outonal"] = {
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
["Lança Ritualística Perdida"] = {
1287611,
1287631,
1287703,
1288949,
},
["Telecinese Rochosa"] = {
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
["Lança Venenosa"] = {
1287628,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["Dispersão Corrosiva"] = {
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
["Desacorrentando"] = {
1287647,
1292525,
1292543,
},
["Esporasca"] = {
1287652,
1287654,
},
["Colosso Liberto"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["Marca do Espreitador das Profundezas"] = {
1287659,
},
["Com Raiva Demais para Morrer"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["Exalar Morte"] = {
1287670,
1287671,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["Sede de Loa"] = {
1287675,
1287676,
1287678,
1287682,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["Dracolisco Espreitador das Profundezas"] = {
1287693,
},
["Sortear Nome Aleatório"] = {
1287697,
1287698,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["Surto Cortado"] = {
1287702,
},
["[DNT]Paladins Door"] = {
1287710,
},
["Sopro Expurgante"] = {
1287711,
1287715,
1287716,
1287724,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["Arremessado"] = {
1287717,
1292702,
},
["Retomar Essência"] = {
1287718,
1309979,
},
["Apagamento Espiritual"] = {
1287722,
1300665,
},
["Aspecto da Serpente"] = {
1287723,
1287732,
},
["Mandato do Caos"] = {
1287725,
},
["Comerciante da Vizinhança"] = {
1287726,
1287729,
1287783,
1288307,
},
["Habilidade 1"] = {
1287736,
},
["Tumba da Terra"] = {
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
["Entusiasta da Diversão"] = {
1287755,
},
["Fissura Corrediça"] = {
1287761,
1287763,
1287764,
1287766,
},
["Brinquedo Rústico"] = {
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
["Tindral Aura Germinante Imune"] = {
1287784,
},
["Prancha de Surfe dos Baixios da Presa Salina"] = {
1287788,
},
["Esqueleto Perdido"] = {
1287789,
},
["Talho de Lâmina Venenosa"] = {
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
["Carne Resfriada"] = {
1287819,
},
["Marcado pelo Ritual"] = {
1287820,
},
["O Estelúmen"] = {
1287843,
},
["Espinha de Ponto de Circunferência Aleatória"] = {
1287844,
},
["Osso Escuro de Ponto de Circunferência Aleatória"] = {
1287846,
},
["Osso HD de Ponto de Circunferência Aleatória"] = {
1287848,
},
["Filhote de Falcodrago Resgatado"] = {
1287849,
},
["Necrocaveira de Ponto de Circunferência Aleatória"] = {
1287850,
},
["Braço Esquelético de Ponto de Circunferência Aleatória"] = {
1287851,
},
["Caveira HD de Ponto de Circunferência Aleatória"] = {
1287852,
},
["Habilidade 2"] = {
1287853,
},
["Cria de Quebra-mentes Imbuída em Caos"] = {
1287856,
},
["Atração Intergaláctica"] = {
1287857,
1287858,
1287860,
1287862,
1287871,
1287887,
},
["Fatia de Torta de Carne Substancial com Pão Crocante"] = {
1287864,
},
["Chamar Cobras"] = {
1287866,
1287868,
1287869,
},
["Mel Turbinado"] = {
1287870,
},
["Veneno Viciante"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["Arranjo de Suculentas Florescentes"] = {
1287877,
},
["Habilidade 3"] = {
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
["Resíduo de Deslocamento"] = {
1287890,
1287891,
},
["Nova de Deslocamento"] = {
1287892,
1287894,
1287933,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["Consumindo"] = {
1287897,
},
["Habilidade 4"] = {
1287898,
},
["Mojo'ito"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["Habilidade 5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["Tapete de Pele de Lobo"] = {
1287909,
},
["Fuzilaria Cósmica"] = {
1287911,
1287912,
1287913,
},
["Evocar Visitante Amani"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["Superando o Caos"] = {
1287917,
1287919,
},
["Dádivas do Além"] = {
1287922,
1288221,
1288222,
1288223,
1288225,
1288226,
1288227,
1288230,
},
["Psicocinese"] = {
1287923,
1287925,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["Tremor Cascateante"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["Casca Maligna"] = {
1287934,
1295360,
1297213,
1301504,
1305037,
},
["Tempestade de Cascos"] = {
1287936,
1290357,
},
["Salto Relampejante"] = {
1287954,
1287970,
},
["Entusiasta de Madeira"] = {
1287958,
},
["Curioso"] = {
1287959,
},
["Entusiasta de Botânica"] = {
1287965,
},
["Entusiasta de Mobília"] = {
1287971,
},
["Banir o Crepúsculo"] = {
1287974,
},
["Marca de Gral"] = {
1287977,
1288012,
1290337,
},
["Portal da Câmara"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["Sobrevivendo ao Espaço Nulo"] = {
1288010,
},
["Escultura de Cera"] = {
1288011,
1289472,
},
["Drenagem Necrótica"] = {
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
["Transição 1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["Transição 2"] = {
1288044,
},
["Transição 3"] = {
1288045,
},
["Gêmeos"] = {
1288046,
1288401,
1288425,
1292593,
1294225,
1295102,
1295128,
1295129,
1308193,
1308513,
},
["Investida Central"] = {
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
["Desencriptando Espírito"] = {
1288068,
},
["[DNT] Change Name - Wax Sculpture"] = {
1288070,
},
["[DNT] Wax Blank"] = {
1288073,
},
["Fonte de Energia"] = {
1288077,
},
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["Botas Encantadas com Lava"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["Olha a Toupeira"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["Portal do Caos Ativado"] = {
1288101,
},
["Sermão de Ula'tek"] = {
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
["Portal do Caos Desativado"] = {
1288106,
},
["Alternar Portal do Caos"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["Queda de Energia"] = {
1288117,
},
["Lendo os Ossos"] = {
1288122,
1288187,
},
["Eco de Ula'tek"] = {
1288125,
1298876,
},
["Ira de Ula'tek"] = {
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
["Escudo de Chifres"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["Investida de Selvageria"] = {
1288190,
},
["Amigoforma de Philippa"] = {
1288207,
1290351,
},
["Abrir Caminho"] = {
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
["Freio Aéreo"] = {
1288217,
},
["Arte das Verrugas de Woldo"] = {
1288218,
},
["Pausa Aérea"] = {
1288224,
},
["Miasma Instável"] = {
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
["Fome de Hogger"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["Cinturão de Asteroides"] = {
1288257,
},
["Definir Pontos de Vida entre 25-45"] = {
1288258,
},
["Orbe Esmagador de Mogor"] = {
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
["Lodo Pegajoso"] = {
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
["Brinquedo de Madeira"] = {
1288310,
},
["Tigela de Salada de Cordeiro Crocante"] = {
1288312,
},
["conversation {DNT}"] = {
1288313,
1289742,
1289959,
1290190,
1290495,
},
["Arranjo de Flores"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["Sidra Kafainada"] = {
1288317,
},
["Almofada de Assento Charmosa"] = {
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
["Murlocalipse de Manavento"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["Forro de Couro de Cobra"] = {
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
["Em Conflito"] = {
1288369,
},
["Maré Fantasma"] = {
1288373,
},
["Evocação Fantasmagórica"] = {
1288374,
},
["Evocação Assustadora"] = {
1288375,
},
["Interferência Fantasmagórica"] = {
1288376,
1288377,
},
["Capivara Contorcida"] = {
1288378,
},
["Capi"] = {
1288380,
},
["Filhote de Lince Curioso"] = {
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
["Indumentária: Tecepétala Ensolarada"] = {
1288433,
},
["Final Leg Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288436,
},
["Final Leg Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288437,
},
["Indumentária: Tecepétala Escarlate"] = {
1288438,
},
["Final Leg Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288439,
},
["Final Leg Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288440,
},
["Indumentária: Tecepétala Corada"] = {
1288441,
},
["[DNT] Medium Event - PushLoot"] = {
1288442,
},
["Indumentária: Tecepétala Lazúli"] = {
1288444,
},
["Carregado de Vento"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["Equipando"] = {
1288454,
},
["Arremessar Equipamento"] = {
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
["Genufletir"] = {
1288473,
},
["Assistência Contratualmente Obrigatória de Niby"] = {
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
["Diabre-BUM Aprimorado"] = {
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
["Conjurar Pedra de Fogo"] = {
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
["Astúcia do Monge Tortollano"] = {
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
["Bolinhos de Emergência"] = {
1288541,
1288544,
1288570,
},
["Achados e Perdidos"] = {
1288543,
1288576,
1288579,
},
["[DNT] Void Assaults - Send Step 00 Credit"] = {
1288552,
},
["Esvaziado"] = {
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
["Cavalgada Simplificada"] = {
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
["Expurgo de Dádiva"] = {
1289168,
},
["Barricade Explosion 01 - Cover [DNT]"] = {
1288622,
},
["Barricade Explosion 02 - Missile [DNT]"] = {
1288623,
},
["Evocar Gosma Peçonhenta"] = {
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
["Fila para O Baluarte Primevo"] = {
1288699,
},
["Fila para Cavernas da Infusão"] = {
1288706,
},
["Fila para Fúria da Tempestade"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["Fila para Trabalhos Descartados"] = {
1288710,
},
["Fila para Fúria dos Gigantes"] = {
1288714,
},
["Fila para Sombra de Neltharion"] = {
1288715,
},
["Fila para Beira do Caos"] = {
1288716,
},
["Fila para Rastro do Encarnado"] = {
1288717,
},
["Fila para Trama Virídia"] = {
1288718,
},
["Aniquilação de Espírito"] = {
1288719,
},
["Fila para Destino de Amirdrassil"] = {
1288720,
},
["Corrupção Contida"] = {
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
["Artefato Roubado"] = {
1288723,
},
["[DNT] Ping Tank for Despawn"] = {
1288724,
},
["Coletar Obelisco Sombrio"] = {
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
["Coletar Balanço de Jardim Sin'dorei"] = {
1288729,
},
["Coletar Colar de Venenita"] = {
1288742,
},
["Coletar Talismã Emplumado de Ula'tek"] = {
1288743,
},
["Escuridão Revolta"] = {
1288744,
1288746,
1288748,
},
["Coletar Relicário Serpentino Aberto"] = {
1288745,
},
["Convo (DNT)"] = {
1288749,
1288756,
},
["Fila para Incursão Incandescente"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
},
["Engodo de Nadisco"] = {
1288763,
},
["Isca de Barbagre"] = {
1288766,
},
["Carne de Lamatriscapé"] = {
1288768,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["Luneta Pressurizada"] = {
1288771,
},
["Brasalyn"] = {
1288774,
},
["Aura do Lich"] = {
1288779,
},
["Infusão de Peçonha"] = {
1288781,
1288782,
1288783,
1288785,
1288786,
1289295,
1289303,
1290035,
1296184,
1296210,
1302935,
1304499,
1305686,
1305687,
1305688,
1305689,
1307817,
1315065,
1315187,
},
["Armadilha de Essência"] = {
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
["Ídolo Viboreólico"] = {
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
["Totem Loa Empoeirado"] = {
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
["Investigando Fragmento do Poder"] = {
1288808,
},
["Cofres"] = {
1288825,
},
["Corroer Espírito"] = {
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
["Coletar Obelisco do Crepúsculo"] = {
1288843,
},
["Invólucro Esgotado"] = {
1288859,
1288861,
},
["[DNT] Use Shield"] = {
1288863,
},
["Réplica da Exodar"] = {
1288866,
},
["Florescimento Micélico"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["Granada de Angústia"] = {
1288878,
1288881,
},
["Mordida da Serpente"] = {
1288879,
1293046,
1293146,
1295838,
1295840,
1295844,
1295876,
1295905,
1305872,
1306847,
1312876,
},
["Combinar Lascas de Caos Galácticas"] = {
1288884,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["Matriz do Caos Galáctica"] = {
1288889,
1288902,
1296214,
},
["Desbloquear Desafio: Tentáculos"] = {
1288893,
},
["Desbloquear Desafio: Cadáveres Maculados"] = {
1288895,
},
["Desbloquear Desafio: Manifestações"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["Desbloquear Desafio: Reforçado"] = {
1288912,
},
["Teia Pendente"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["Desbloquear Desafio: Alarmes Mágicos"] = {
1288916,
},
["Desbloquear Desafio: Patrulhas"] = {
1288917,
},
["Desbloquear Desafios: Dádivas Malevolentes"] = {
1288918,
},
["Desbloquear Desafio: Brasas"] = {
1288920,
},
["Teia de Canto"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["Assando Peixe"] = {
1288927,
},
["Teleportar para o Arquivo"] = {
1288928,
},
["Borbotão de Lava"] = {
1288929,
1288930,
},
["Snakeoid Brute Eating Animation [DNT]"] = {
1288940,
},
["Lordiabrete"] = {
1288945,
},
["Assolador Vil"] = {
1288950,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["Limpar Barreira"] = {
1288959,
},
["Ativação da Área da Grade Sombria"] = {
1288960,
},
["Coletar Ninhada de Ula'tek"] = {
1288966,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["Montar Chave"] = {
1289036,
},
["Aranha Cansada"] = {
1289038,
},
["Ritual das Almas"] = {
1289045,
1289051,
1289056,
1289068,
1292466,
1293196,
1293198,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["Empacotando"] = {
1289052,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["Visual de Desaparecimento do Pilar"] = {
1289070,
1289071,
},
["GERAL Fonte Melhorada Ativa"] = {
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
["Dádiva Malevolente"] = {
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
["Ritual da Hidra"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["Mortalha de Peçonha"] = {
1289098,
},
["Indumentária: Mantenedor da Lei Íntegro"] = {
1289099,
},
["Indumentária: Fora da Lei da Sanguarda"] = {
1289100,
},
["Indumentária: Fora da Lei da Vigia Crepuscular"] = {
1289101,
},
["Indumentária: Mantenedor da Lei dos Ermos"] = {
1289104,
},
["Indumentária: Fora da Lei da Meia-noite"] = {
1289108,
},
["Cuspe Trovejante"] = {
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
["[INUTILIZAR]Trovão Derruba-céu"] = {
1289111,
},
["Coletar Ovo de Ula'tek"] = {
1289113,
},
["Coletar Ninhada Destruída de Ula'tek"] = {
1289118,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["Estudando Partículas Sombrias"] = {
1289146,
1289150,
},
["Dádiva de Ula'tek"] = {
1289148,
1291581,
1299890,
1303477,
},
["Anim Replace - Stand -> Ready2HL"] = {
1289151,
},
["Acrescentar Afixo de Pedra-chave: Orientação de Lindormi"] = {
1289155,
},
["[DNT] Add to Vaults"] = {
1289156,
},
["[DNT] Health Aura - Deduct -1"] = {
1289158,
},
["Revelar Portal"] = {
1289160,
},
["[DNT]Charge"] = {
1289163,
1289167,
1289209,
1290244,
1290245,
},
["Crescimento de Raiz"] = {
1289166,
1289170,
},
["Berloque 4 Ativado"] = {
1289172,
1295028,
},
["Berloque 3 Ativado"] = {
1289173,
1295023,
},
["Berloque 2 Ativado"] = {
1289174,
1295020,
},
["Berloque 1 Ativado"] = {
1289175,
1295014,
},
["[DNT] Deactivate Trinkets"] = {
1289176,
1295017,
},
["Reação Peçonhenta"] = {
1289181,
},
["[DNT]RP Attack Area Trigger"] = {
1289189,
},
["Dilúvio Cáustico"] = {
1289192,
1289237,
1289994,
1290324,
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
["Presa de Ula'tek"] = {
1289212,
1308794,
1308808,
},
["Pira de Fogo"] = {
1289219,
},
["Recompensa do Guardião da Luz"] = {
1289221,
},
["Voltar para Luaprata"] = {
1289222,
},
["Erupção Preta"] = {
1289225,
1289226,
1289231,
1289244,
1289254,
},
["Abençoado pela Tempestade"] = {
1289229,
1310311,
},
["[DNT]Blood Stain"] = {
1289233,
},
["[DNT]Bug Juice"] = {
1289235,
},
["Súplica Espiritual"] = {
1289239,
1289245,
},
["Acrescenta Visual de Desaparecimento"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["Essência Corrosiva"] = {
1289258,
1289260,
1289265,
},
["[DNT] Void Creature Death"] = {
1289261,
},
["Ferida Peçonhenta"] = {
1289262,
},
["Lâmina Coberta de Peçonha"] = {
1289263,
},
["Cascata Apodrecida"] = {
1289267,
1289268,
1289269,
1289270,
},
["Vestígio de Hakkar"] = {
1289281,
},
["Peçonha Solidificada"] = {
1289282,
},
["Relíquia de Dambala"] = {
1289283,
},
["Efígie de Hethiss"] = {
1289284,
},
["Ídolo de Sseratus"] = {
1289285,
},
["Ícone de Mot'amra"] = {
1289287,
},
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["Barreira Peçonhenta"] = {
1289294,
},
["Guinchador Sinistro do Sir"] = {
1289296,
},
["Passo Encadeado"] = {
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
["Enviar Girarraias"] = {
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
["Caçando Vingança"] = {
1289350,
},
["Título: Voluntário"] = {
1289351,
},
["Manifestar Angústia"] = {
1289354,
},
["Título: Cidadão Solidário"] = {
1289357,
},
["Coletar Estrutura de Moradia: Base da Casa na Árvore do Jardim Verdejante"] = {
1289358,
},
["Coletar Estrutura de Moradia: Porta da Casa na Árvore do Jardim Verdejante"] = {
1289359,
1291538,
},
["Coletar Estrutura de Moradia: Telhado da Casa na Árvore do Jardim Verdejante"] = {
1289361,
1291539,
},
["Título: A Espinha Dorsal do Reino"] = {
1289362,
},
["Título: O Filantropo"] = {
1289363,
},
["Título: O Eterno"] = {
1289364,
},
["Título: Ápice do Mundo"] = {
1289365,
},
["Título: Top 10 Jovens de Azeroth"] = {
1289367,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
},
["Título: Modelo da Era"] = {
1289370,
},
["Título: Grande Irmão"] = {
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
["Interromper Lançamento"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["Mexer nas Profundezas"] = {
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
["Aperfeiçoamento Corrosivo"] = {
1289423,
1292295,
1293602,
},
["Disco de Segurança de Tyr"] = {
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
["Encomendada por:"] = {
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
["Posar"] = {
1289473,
},
["[DNT] Community Wax Player Choice"] = {
1289474,
},
["Doar Cera Comunitária"] = {
1289475,
},
["Receber Cera Comunitária"] = {
1289476,
},
["Doação de Cera Recebida Recentemente"] = {
1289477,
},
["Doação Recente de Cera"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["Pro Caldeirão de Cera!"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
},
["Mais Brilho!"] = {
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
["Segurança Veloz"] = {
1289513,
},
["Renome com Sítio Ritualístico"] = {
1289514,
1292799,
1292800,
},
["Honrarias de Campo"] = {
1289516,
1298536,
1298537,
},
["Venom Sigil [DNT]"] = {
1289517,
1289542,
},
["Espólios Rituais"] = {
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
["Passo Espectral"] = {
1289558,
1320553,
},
["[DNT] Jump Attack"] = {
1289559,
},
["Teleporte Espectral"] = {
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
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["Emergir da Toca"] = {
1289585,
},
["Tempestade Persistente"] = {
1289589,
1293133,
},
["Sopro e Sangue"] = {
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
["Coletar Tentáculo Peçonhento"] = {
1289634,
},
["Coletar Barricada Cicatroz Gosmenta"] = {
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
["Segurando Pote de Cera"] = {
1289663,
},
["Jardim"] = {
1289667,
},
["Adorno de Pérola"] = {
1289685,
},
["Amarra do Despertar"] = {
1289696,
1295196,
1306178,
1312137,
},
["Chamar Vazio"] = {
1289700,
},
["[DNT] Empty Soul Spawn"] = {
1289701,
},
["Enviar ao Nada"] = {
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
["Rebento de Ula'tek"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["Atualizar Auras da Área e Mudança de Fase (Criador do Demônio)"] = {
1289720,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
},
["Armamentos Sagrados"] = {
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
["Arnês de Urso de Guerra Cascasseca"] = {
1289737,
1289799,
},
["Aperto de Ferroseiva"] = {
1289743,
},
["Poção de Vida de Luaprata Concentrada"] = {
1289744,
1295247,
},
["Esplendor Líquido"] = {
1289745,
1295132,
},
["Pancresto Tentador"] = {
1289746,
1295015,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["Rolagem de Bônus do Cofre Abundante"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["Portal para o Pouso de Tokka"] = {
1289768,
},
["Teleporte: Altar das Presas"] = {
1289772,
},
["Teleporte: Covil de Nalorakk"] = {
1289773,
},
["Teleporte: O Vale Ofuscante"] = {
1289776,
},
["Teleporte: Poços da Vida Rubi"] = {
1289780,
},
["Semblante de Batalha"] = {
1289789,
1293563,
},
["Amani Endeavor [DNT]"] = {
1289790,
},
["Definir Mapa da Pedra-chave: Altar das Presas"] = {
1289791,
},
["Definir Mapa da Pedra-chave: Travessa do Assassino"] = {
1289792,
},
["Definir Mapa da Pedra-chave: Arena da Chaga do Caos"] = {
1289793,
},
["Definir Mapa da Pedra-chave: Covil de Nalorakk"] = {
1289794,
},
["Definir Mapa da Pedra-chave: O Vale Ofuscante"] = {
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
["Coletar Tomo dos Reis"] = {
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
["Pira Voraz"] = {
1289855,
1294742,
1305399,
1305421,
1306666,
},
["Fúria dos Loas"] = {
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
["Escolta Secreta"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["Rastreador de Distância da Escolta Secreta"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["Rachando"] = {
1289913,
},
["Pesadelo Eterno"] = {
1289915,
},
["Amani Indóceis"] = {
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
["Chamado de Devoção"] = {
1289923,
1289971,
1291558,
},
["Fedor do Evocador de Vinhas"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["Determinação Gélida"] = {
1289932,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["Colocar Vela"] = {
1289934,
},
["Cera Grudenta"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["Perseguição Diligente"] = {
1289949,
1289951,
1289981,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["Pergaminho Amarrotado"] = {
1289960,
},
["Generic: Turn-in Circle, Dark Blue, 3x"] = {
1289961,
},
["Ninhada Escamapodre"] = {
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
["Almas Perdidas"] = {
1289978,
1290272,
1290310,
},
["Apanhador de Almas"] = {
1289986,
1290071,
1290327,
1290469,
1290627,
1290630,
},
["Lamento de Velen"] = {
1290000,
},
["Cera no Pote!"] = {
1290027,
},
["Agarrão Necrótico"] = {
1290032,
},
["Glóbulo de Peçonha"] = {
1290033,
},
["Torrente Peçonhenta"] = {
1290034,
1290179,
1290183,
},
["Infuso com Peçonha"] = {
1290037,
},
["[DNT] Recording Start"] = {
1290048,
},
["Poção Descartada"] = {
1290049,
},
["Relíquia Maltratada"] = {
1290053,
},
["Câmera de Observação"] = {
1290055,
},
["Fora de alcance"] = {
1290061,
},
["Fora de Alcance (Alerta)"] = {
1290062,
},
["Dentro do Alcance"] = {
1290064,
},
["Black Hole Trigger"] = {
1290069,
},
["Perto Demais (Alerta)"] = {
1290087,
},
["Liberdade Espiritual"] = {
1290093,
},
["Projétil da Liberdade Espiritual"] = {
1290094,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["Dentro do Alcance Ideal"] = {
1290098,
},
["Projétil de Vômito de Cobra"] = {
1290108,
},
["Dar uma Mordida"] = {
1290110,
1290111,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["Agora Cante \"Toquem os Dois\""] = {
1290141,
1331085,
},
["Toquem os Dois"] = {
1290142,
},
["Continue Andando"] = {
1290143,
},
["Coração Cheio de Música"] = {
1290148,
1290204,
},
["Delatar"] = {
1290149,
1290150,
1290159,
1290161,
1290168,
1290169,
1294799,
},
["Espere Thromnil"] = {
1290158,
},
["Espere"] = {
1290160,
},
["Atualizar Mudança de Fase e Interações"] = {
1290177,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["Dominância de Ula'tek"] = {
1290189,
1290193,
},
["Infusão Tóxica"] = {
1290198,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["Evento Acender Sinalizador"] = {
1290206,
},
["Tenacidade do Florescer da Vinha"] = {
1290208,
1290216,
1290217,
},
["Evento Clímax"] = {
1290210,
},
["Mordida Ardente"] = {
1290218,
},
["[DNT] Increment Soulcoil Rite"] = {
1290219,
},
["[DNT] Jump-Charge-Pull"] = {
1290220,
},
["Expulsão Tóxica"] = {
1290224,
},
["[DNT] Candle Pot - Summon"] = {
1290233,
},
["[DNT] Wax Pot Cleanup"] = {
1290234,
},
["Pote Cheio!"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["Pavio no Pote!"] = {
1290238,
},
["Cera Muito Quente!"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["Pote Vazio!"] = {
1290246,
},
["Pote com Pavio Quente!"] = {
1290248,
},
["Pote Frio!"] = {
1290249,
},
["[DNT] Apply Wick in the Pot"] = {
1290251,
},
["[DNT] Add to Major02"] = {
1290252,
},
["Pele do Caos"] = {
1290254,
},
["[DNT] Major Event Scheduler"] = {
1290255,
},
["12.1 Ulatek -  WQ Complex 28 - Cataloging - Cosmetic - Poison Beam Channel (RRN)"] = {
1290257,
},
["Vasculhando Algas"] = {
1290262,
},
["Contraiu Coisa Ruim"] = {
1290266,
},
["Guizo"] = {
1290269,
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
["Coletar Panela Tauren Purificada"] = {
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
["Coletar Tocha de Ferro do Vigia"] = {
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
["Coletar Panela Terrana Purificada"] = {
1290297,
},
["Pote Frio, sem Arrepio!"] = {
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
["Peçonha Eterna"] = {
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
["Coletar Casa na Árvore do Jardim Verdejante"] = {
1290352,
},
["Enroscadalma"] = {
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
["Vasculhando Arbustos"] = {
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
["Dar Presente 02"] = {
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
1290391,
1290411,
1290461,
1290465,
},
["Extinguir Sombra Coalescida"] = {
1290397,
},
["Aura de Sombra Coalescida"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["Material da Manaforja"] = {
1290406,
},
["Ovos Explosivos"] = {
1290408,
},
["Aqir Atacante"] = {
1290412,
},
["Ar Peçonhento"] = {
1290415,
},
["Auxílio de Anduin e Faerin"] = {
1290416,
},
["Recepção Nobre"] = {
1290417,
},
["Curiosidade de Astalor"] = {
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
["Sobrecarregando Portal"] = {
1290452,
},
["Cria Peçonhenta"] = {
1290453,
1290456,
1290459,
1290521,
},
["Recalibrando Cuidadosamente"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["Desembolando Trama de Pavio"] = {
1290474,
},
["Loucura Eterna"] = {
1290475,
1290486,
1290489,
1290494,
},
["[DNT] Exit Combat Phase"] = {
1290477,
},
["Explosão de Vinhas"] = {
1290485,
},
["[DNT] Portal - Summon - Voidwalker"] = {
1290488,
},
["[DNT] Countdown Timer"] = {
1290496,
},
["Escutar Conversa"] = {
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
["Encharcamento Cáustico"] = {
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
["Chuva Mutagênica"] = {
1290548,
1290549,
1290551,
1290562,
},
["Rugido Reverberante"] = {
1290552,
1290558,
},
["Escudo do Segundo"] = {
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
["Runa Vantus: Marés"] = {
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
["Mordida em Dobro"] = {
1290570,
1290571,
1299067,
1299068,
},
["Resíduo de Âmbargoma"] = {
1290572,
},
["Desembolando..."] = {
1290580,
},
["Desembolado!"] = {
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
["Morto Volátil"] = {
1290605,
1290632,
1290649,
1290658,
},
["Toque da Carne Putrefata"] = {
1290606,
1290625,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["Loucura Craquejante"] = {
1290611,
},
["Pronto para Dar Banho em Cãezinhos"] = {
1290615,
},
["Apito de Osso de Minchi"] = {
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
["Pisão Furioso"] = {
1290643,
},
["Colchonete de Cochilo"] = {
1290644,
},
["Congelado Instantaneamente"] = {
1290646,
},
["Medindo o Campo de Ocultação"] = {
1290653,
},
["Bolhas de Peçonha"] = {
1290655,
1300742,
1300743,
1309887,
1309889,
},
["Rótulo - Fase de Procurar (Com Atraso)"] = {
1290657,
},
["Evocar Bicho"] = {
1290660,
},
["Submergir -> Emergir"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["Cuspir Ninhada"] = {
1290666,
1290672,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["Vínculo Testado"] = {
1290677,
},
["Sibilo Vingativo"] = {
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
["Invisibilidade de Y'mera"] = {
1290707,
},
["Nova Lampejante"] = {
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
["Núcleo de Poder Volátil"] = {
1290715,
1290718,
1290730,
},
["Corte Espacial"] = {
1290720,
1290755,
1290756,
1290757,
1290979,
1293495,
1293496,
1324571,
},
["Iniciar Missões"] = {
1290739,
},
["Portal para a Invasão do Gelo Súbito"] = {
1290741,
},
["Mortalha Estígia"] = {
1290744,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["Impacto de Megaton"] = {
1290751,
1290775,
1290777,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["Raio da Aprendizagem!"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["Cadê o Pota-vela?"] = {
1290764,
},
["Portal para o Monte Mugamba"] = {
1290765,
},
["Vínculo de Invisibilidade Rompido"] = {
1290768,
},
["Portal para Vol'dun"] = {
1290769,
},
["Pegando Pote de Cera"] = {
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
["Agarrão do Gatinho"] = {
1290795,
},
["Faz Velas!"] = {
1290796,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["Deflexão Arcana"] = {
1290802,
1290806,
1290808,
},
["Laço da Ruína"] = {
1290804,
1290931,
1291063,
},
["Harmonização Espectral de Leona"] = {
1290807,
},
["Icor Coleante"] = {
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
["Despertar da Ninhada"] = {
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
["Pegar Carona"] = {
1290873,
},
["Preparando para Voar"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["Gavinha"] = {
1290883,
1290885,
1290888,
1290889,
},
["Harmonização Espectral Umbrática"] = {
1290886,
1290971,
},
["Destino Inescapável"] = {
1290890,
},
["Frio Gélido"] = {
1290892,
1290894,
},
["Gelo Perfurante"] = {
1290934,
1295954,
1297952,
1310662,
},
["Ondulação de Sifonoide"] = {
1290935,
1290949,
},
["Dançar Enquanto Todos Assistem"] = {
1290939,
},
["Indumentária: Vestuário do Dragão Azul de Varian"] = {
1290952,
},
["Estandarte Ilustre do Campeão Umbrático"] = {
1290957,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["Expulsão de Tinta"] = {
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
["Clamor Desesperado"] = {
1290984,
},
["Gestação Estrebuchante"] = {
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
["Coletar Cuba Verdejante Auspiciosa"] = {
1291006,
},
["Coletar Leão de Pedra Auspicioso"] = {
1291007,
},
["Coletar Orquestrião da Expiação Ecoante"] = {
1291008,
},
["Coletar Trono das Almas Subjugadas"] = {
1291009,
},
["Coletar Jarra de Vaga-lumes Costeira"] = {
1291010,
},
["Coletar Tapete de Lã Quadrado"] = {
1291011,
},
["Coletar Pedra Ritualística de Ula'tek"] = {
1291012,
},
["Coletar Pira Peçonhenta"] = {
1291013,
},
["Coletar Cordas Peçonhatadas"] = {
1291014,
},
["Projeção de Decimus"] = {
1291025,
},
["Manifestar Pergaminho Ren'dorei"] = {
1291032,
},
["Arnês do Lince de Corda"] = {
1291046,
},
["Sair da Metamorfose"] = {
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
["Colocar Relíquia no Altar"] = {
1291079,
},
["Segurando Relíquia: Glaive Flamejante"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["Inspecionar Relíquia"] = {
1291094,
},
["Soltar Relíquia"] = {
1291095,
},
["[DNT] Buffer"] = {
1291108,
},
["Phase Transition Stage 01 -> Intermission 01"] = {
1291111,
},
["Coletar Pilha de Madeira Pequena"] = {
1291114,
},
["Coletar Caixa de Ferramentas de Madeira Vazia"] = {
1291115,
},
["Coletar Tigela de Frutarcana de Suramar"] = {
1291116,
},
["Coletar Opala de Dornogal Decorativa Pequena"] = {
1291117,
},
["Coletar Opala de Dornogal Decorativa"] = {
1291118,
},
["Coletar Opala de Dornogal Decorativa Grande"] = {
1291119,
},
["Fixup [DNT]"] = {
1291122,
},
["Anéis da Tempestade"] = {
1291132,
1291133,
1291134,
1292898,
1319391,
1319392,
1319393,
},
["Arca de pesquisa"] = {
1291155,
},
["Ritual Profano"] = {
1291157,
1291267,
1291491,
1291492,
},
["Fechar as Escotilhas!"] = {
1291158,
},
["Arremesso de Sopa!"] = {
1291159,
1291443,
},
["Lá Vai Bomba!"] = {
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
["Ping de Invis Águias"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["Apanhador de Almas - Expelir"] = {
1291174,
1291178,
},
["Reforços Abissais"] = {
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
["Submersão do Intervalo"] = {
1291260,
},
["Posicionando Âncora de Partícula Sombria"] = {
1291263,
1291428,
},
["Pegar Relíquia"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["Segurando Relíquia: Adagas"] = {
1291272,
},
["Algoz Arenoso"] = {
1291276,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["Segurando Relíquia: Machado Grande"] = {
1291307,
},
["Segurando Relíquia: Lança"] = {
1291314,
},
["Panda da Primavera"] = {
1291315,
},
["[DNT] Hour of Need"] = {
1291332,
},
["Abrir a Fissura"] = {
1291333,
1291424,
},
["Pela Fissura"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["Manto do Lumivéu"] = {
1291349,
1297319,
1298067,
1300495,
1302114,
1303910,
},
["Maripante Bruxuleio Solar"] = {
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
["Invocação Cataclísmica"] = {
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
["Emergência Peçonhenta"] = {
1291397,
1291404,
1307764,
1308122,
1308123,
},
["Carga Serrilhada"] = {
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
["Pegar Glaive"] = {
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
["Pegar Adagas"] = {
1291453,
},
["Borrasca Ácida"] = {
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
["Inferno Poderoso"] = {
1291457,
},
["Emanações Virulentas"] = {
1291461,
1291467,
},
["Batida Fissurante"] = {
1291468,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["Clonar Aparência do Cãozinho"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["Pisão Abissal"] = {
1291508,
},
["Esporos Torpes"] = {
1291510,
1291512,
1291513,
1291607,
1291612,
},
["Globo da Alma"] = {
1291520,
},
["Dínamo Crônico"] = {
1291522,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["Fortitude Sanguínea"] = {
1291530,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["Novo Aroma da Alma"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
},
["Coletar Casa na Árvore de Flor da Primavera"] = {
1291534,
},
["Coletar Estrutura de Moradia: Base da Casa na Árvore de Flor da Primavera"] = {
1291535,
},
["Coletar Estrutura de Moradia: Porta da Casa na Árvore de Flor da Primavera"] = {
1291536,
},
["Coletar Estrutura de Moradia: Telhado da Casa na Árvore de Flor da Primavera"] = {
1291537,
},
["Rugido Alfa"] = {
1291543,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["Bile Nóxia"] = {
1291555,
1294984,
1295043,
1298880,
1298882,
1298884,
1311673,
},
["Plumagem Volátil"] = {
1291559,
1291603,
1291604,
1291605,
1291610,
},
["Alma Corrosiva"] = {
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
["Teleportar para o Terraço dos Magísteres"] = {
1291578,
1312047,
},
["Gorja Ofídica"] = {
1291580,
1291657,
1303472,
},
["[DNT] Summon BBEG"] = {
1291582,
},
["Alteração Corrosiva"] = {
1291585,
},
["[DNT] TEST May delete later"] = {
1291592,
},
["Corpse Extender [DNT]"] = {
1291606,
1292033,
},
["Explosão Ofídica"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["Esporo Torpe"] = {
1291613,
},
["Você é o Último Escondido!"] = {
1291616,
},
["Espírito Turbilhante"] = {
1291619,
1291620,
1291621,
1300239,
1300468,
1309288,
1309541,
},
["Carregando Relicário"] = {
1291623,
1292285,
1292286,
},
["Barreira Temporal"] = {
1291636,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["Clonar Aparência do Veículo do Cãozinho"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["Deixa o Pote!"] = {
1291653,
},
["[INUTILIZAR]Catalisador de Tempestades"] = {
1291654,
},
["Definir Velocidade para 2,5"] = {
1291655,
},
["Definir Velocidade para 10"] = {
1291656,
},
["Círculo Verde"] = {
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
["Filhote de Hipogrifo Deformado pelo Sha"] = {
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
["Cambalear e Atordoar"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["Liga Odiosa"] = {
1291682,
},
["Pedra Ritual do Caçador"] = {
1291683,
1295897,
1297382,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["Olho de Cobra Enrolado"] = {
1291687,
1297384,
1297385,
},
["Amolita Polida"] = {
1291690,
1296982,
1301037,
1301039,
},
["Presa Adornada"] = {
1291691,
1296870,
1296881,
},
["Reagrupamento da Espiral"] = {
1291693,
},
["Encantamento de Rito dos Hash'ey - Arma"] = {
1291694,
},
["Solta Vela!"] = {
1291695,
},
["Chamado do Prolemestre"] = {
1291699,
1291703,
1291707,
1291708,
},
["Ecos Cruéis"] = {
1291700,
1310762,
1310764,
},
["Olho Corrosivo"] = {
1291701,
},
["Escama Corrosiva"] = {
1291702,
},
["Asa Corrosiva"] = {
1291705,
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["Lança com Ponta de Peçonha"] = {
1291716,
1291721,
},
["Ataque Icariano"] = {
1291722,
1291765,
1291766,
1291774,
},
["Agarrão Viperino"] = {
1291723,
1291869,
1291878,
1291899,
1303471,
},
["Nuvem Mefítica"] = {
1291724,
1292064,
1302009,
1302014,
1302015,
1303470,
},
["Olhar Gorgoneico"] = {
1291725,
1292117,
1302040,
1302873,
1303469,
1303487,
1303502,
},
["Mordida de Zul'jan"] = {
1291726,
},
["Alimentar Peixe-lince"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["Ímpeto Corrompido"] = {
1291733,
},
["Fire Powerup - Despawn [DNT]"] = {
1291740,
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
["Escudo de Radiação"] = {
1291772,
1291773,
1294857,
},
["Dilúvio de Peçonha"] = {
1291779,
1291780,
1292032,
},
["Minchi"] = {
1291781,
},
["Coletar Mesa Flutuante Caotiélfica"] = {
1291783,
},
["Return to Location (DNT)"] = {
1291798,
},
["Coletar Pedaço de Pergaminho Rúnico"] = {
1291799,
},
["Coletar Tinteiro do Caos"] = {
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
["Campo de Indução"] = {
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
["Presa Corrosiva"] = {
1291832,
},
["Ping Minchi [DNT]"] = {
1291835,
},
["Olhar Corrosivo"] = {
1291861,
},
["Escamas Corrosivas"] = {
1291862,
},
["Suplício Pustulento"] = {
1291865,
1292524,
},
["Tormenta Maculada"] = {
1291867,
1291868,
},
["Coletar Vela Fogo do Caos"] = {
1291871,
},
["[DNT] Create Gear"] = {
1291874,
},
["Coletar Mesa do Escriba Caotiélfico"] = {
1291875,
},
["Receptáculo Ritual Enrosca-almas"] = {
1291885,
1291894,
1307599,
},
["Detonação de Esporo"] = {
1291886,
1292539,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["[DNT] Being Sacrificed"] = {
1291910,
1291912,
},
["Fios Grudentos"] = {
1291911,
1292002,
1292004,
},
["Estouro Fétido"] = {
1291913,
},
["Arremessar Lodo"] = {
1291914,
},
["Baque Poderoso"] = {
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
1311871,
},
["Feixe Nóxio"] = {
1291924,
},
["Terra Contaminada"] = {
1291925,
1291926,
1291927,
},
["Golpes Constantes"] = {
1291929,
1291930,
},
["Infecção por Contato"] = {
1291931,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["Vela Presa!"] = {
1291937,
},
["Vela Feita!"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["Comunicando-se"] = {
1291985,
1292496,
1292759,
},
["Fio Grudento"] = {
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
["Morte Aliciante"] = {
1291998,
1292001,
1292006,
},
["Veneno Gosmento"] = {
1292007,
1292010,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["Setas Torpes"] = {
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
["Detector de Coleta"] = {
1292037,
},
["Inventário"] = {
1292038,
1292632,
},
["Colocar de Pé"] = {
1292043,
},
["Colocando Sinalizador Telemétrico"] = {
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
["Barreira Vinculada"] = {
1292051,
1296065,
},
["Impulso Corrosivo"] = {
1292053,
},
["Coração Corrosivo"] = {
1292056,
},
["Remoção de Inventário"] = {
1292061,
},
["Núcleo Fumegante do Guardião"] = {
1292065,
},
["Isca de Peçonha"] = {
1292067,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 1"] = {
1292075,
},
["Ampola de Limonada Intrépida"] = {
1292077,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 2"] = {
1292078,
},
["Coletar Coleção de Velas Kobold"] = {
1292079,
},
["Coletar Cristal da Exodar Grande"] = {
1292080,
},
["Coletar Lanterna da Cervejaria Malte do Trovão"] = {
1292081,
},
["[DNT] Patrol Task Beacon"] = {
1292084,
},
["Restos sem Descanso"] = {
1292085,
},
["[DNT] cancel donation channel"] = {
1292090,
},
["Elementais da Água"] = {
1292093,
1292094,
1292095,
1292096,
},
["Rope [DNT]"] = {
1292097,
},
["Foguete de Fogos de Artifício X-TREMO de Aguanegra"] = {
1292102,
},
["[DNT] Shrine Cosmetic"] = {
1292103,
},
["Arremesso de Cogumelo"] = {
1292104,
1292105,
1292147,
1300378,
},
["Anamnese de Omnium"] = {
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
["Presença Corrosiva"] = {
1292112,
1292144,
},
["Centelha de Omnium"] = {
1292113,
},
["Cauda Corrosiva"] = {
1292114,
},
["Tempestade de Tormento"] = {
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
["Sufocado"] = {
1292151,
},
["Hekte Corrosivo"] = {
1292153,
},
["Plumagem Lítica"] = {
1292159,
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["Recondução Diligente"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["Ondas Cáusticas"] = {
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
["Pergaminhos Tortollanos"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["Poder Furioso"] = {
1292199,
},
["Golpes Assombrantes"] = {
1292202,
1298972,
},
["Petulância"] = {
1292203,
1298974,
},
["Feridas Graves"] = {
1292205,
1298984,
},
["Regurgitando Miasma"] = {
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
["Toque Gelado"] = {
1292217,
1293536,
1293538,
},
["Totem do Despertar"] = {
1292218,
1295150,
},
["Rede de Micélio"] = {
1292221,
},
["Escudos Caóticos"] = {
1292224,
1293851,
},
["Grilhões Gravitacionais"] = {
1292225,
1293565,
1293567,
1293843,
},
["Sacrifício Arcano"] = {
1292227,
1295987,
},
["Pústula Corrosiva"] = {
1292230,
},
["Gorjakaus"] = {
1292231,
1293947,
1294004,
},
["Amarras Cósmicas"] = {
1292232,
1294036,
1294037,
1294039,
1294040,
1294041,
},
["Micomancia"] = {
1292238,
},
["Passada Fásica"] = {
1292239,
1296892,
1296893,
1296902,
1296905,
},
["Ciclo Ourobórico"] = {
1292247,
1292249,
1303468,
},
["Coletar Orbe de Ânima Condensado"] = {
1292255,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["Pegando o Machado de Shadra'kor"] = {
1292269,
},
["Saídas de Vapor"] = {
1292271,
},
["Terror Cósmico"] = {
1292272,
1294610,
1294611,
1294643,
},
["Quasar Espiralante"] = {
1292273,
1294681,
1294750,
1294751,
},
["Cipó Espinhoso"] = {
1292274,
1297708,
1297710,
1297711,
1297720,
},
["Canteiro de Cogumolas"] = {
1292275,
1297754,
1297755,
1297756,
1297757,
1297800,
},
["Elevador Venenoso"] = {
1292276,
1292544,
},
["Equilíbrio de Essência"] = {
1292277,
1297829,
1297831,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["Cápsula Flutuante"] = {
1292288,
},
["Bolha Remanente"] = {
1292290,
},
["Bolsa sem Fundo de Gebbo"] = {
1292291,
},
["[DNT] Reacting"] = {
1292294,
},
["Concha Afiada de Verdade"] = {
1292299,
1308341,
},
["Totem de Torga Quebradiço"] = {
1292300,
},
["Adquirindo Laço de Controle Mental"] = {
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
["Chama Livre"] = {
1292321,
1292322,
1292323,
1292325,
},
["Pegando o Cajado da Vigília da Águia"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["Green Rocket Mount [PH]"] = {
1292342,
},
["Foguete de Fogos de Artifício X-TREMO de Borraquilha"] = {
1292344,
},
["Pink Rocket Mount [PH]"] = {
1292345,
},
["Pegando o Braseiro da Chama Abandonada"] = {
1292347,
},
["Pegando a Coroa das Sete Demandas"] = {
1292351,
},
["Controle Mental de Devorador - Laço"] = {
1292354,
1292355,
},
["Maripante Mancha Solar"] = {
1292356,
},
["Pegando os Ossos da Senda"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["Pegando a Lâmina do Reflexo de Zan'jali"] = {
1292364,
},
["Gnok, Gnok! Quem É?"] = {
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
["Olhos Malévolos"] = {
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
["Controle de Devorador"] = {
1292408,
},
["Espuma Tóxica"] = {
1292427,
1292454,
1292457,
},
["Investida da Morte"] = {
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["Pisada Primordial"] = {
1292435,
1292437,
},
["[DNT] Boss Kill"] = {
1292438,
},
["Devorar Restos"] = {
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
["Indumentária: Munições do Atirador"] = {
1292477,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun"] = {
1292478,
},
["Chuva Diáfana"] = {
1292480,
1292481,
1292484,
1292485,
},
["Arma de Fogo"] = {
1292487,
},
["Peixe Repugnante"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["Detector de Peixes"] = {
1292494,
1295448,
},
["Lança Ancestral"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["Sangue Solidificado"] = {
1292505,
1292552,
1306922,
1306925,
},
["Rugido Vingativo"] = {
1292507,
},
["Hélice do Caos"] = {
1292509,
1292510,
1292511,
1292512,
},
["[DNT] Corpse Explosion - Countdown"] = {
1292513,
},
["Aura Cintilante Caótica"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["Arremetida Fenecente"] = {
1292534,
1292537,
},
["Investigar Pilha de Bagata"] = {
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
["Miasma Perturbador"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["Esporos de Naigtal"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["Flecha Arenoexplosiva"] = {
1292582,
1292585,
1292623,
},
["Quebrando Controle Mental"] = {
1292584,
},
["[DNT] Template - Studying"] = {
1292586,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["Cosmético Invisível"] = {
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
["Carregar Inventário"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["Ácido nas Veias"] = {
1292642,
},
["Vínculo Sacrificial"] = {
1292643,
},
["Proteção dos Med'jai"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["Esquece."] = {
1292658,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["Puxa sem Dó"] = {
1292661,
},
["Teleportado!"] = {
1292662,
},
["Meneio Necrótico"] = {
1292665,
1292666,
},
["[DNT] Heal Nearest Enemy - 2"] = {
1292667,
},
["Espírito de Tok'jara"] = {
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
["Teleporte Iminente"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["Fim Assustador"] = {
1292682,
},
["Semeador da Raiva"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["Desordem Encantada"] = {
1292697,
},
["Propulsão Arcana"] = {
1292703,
},
["Pulsação de Profissão"] = {
1292704,
},
["Chama Encantada"] = {
1292740,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["Alma Inquieta"] = {
1292744,
},
["Meneio Gélido"] = {
1292747,
},
["Toxina Salpicante"] = {
1292755,
1292757,
1292767,
1292770,
1292772,
},
["Poça de Toxina"] = {
1292774,
},
["Influência Corruptora"] = {
1292776,
},
["Transformação de Epu"] = {
1292784,
},
["Transformação de Nema"] = {
1292785,
},
["Transformar Gebbo"] = {
1292786,
},
["Epu Derrotada"] = {
1292787,
},
["Gebbo Derrotado"] = {
1292789,
},
["Nema Derrotado"] = {
1292790,
},
["Chama Congélida"] = {
1292795,
},
["Chamas Sinistras"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["Bênção de Shaja"] = {
1292803,
1302381,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["Céu Caído"] = {
1292809,
},
["Explosão de Gelo Entocada"] = {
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
["Carapaça Antipeçonha"] = {
1292822,
1292846,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff"] = {
1292825,
},
["[DNT] Obliteration Spheres - Damage Aura"] = {
1292827,
},
["Esfera da Obliteração"] = {
1292829,
},
["[DNT] Rift Vortex - Effect Aura"] = {
1292830,
},
["Vórtice da Fissura"] = {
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
["Boleadeira Sopesada"] = {
1292841,
1293095,
1293417,
1293419,
},
["Toxina Gélida"] = {
1292842,
1292843,
1292844,
},
["Colocando Âncora da Concentração"] = {
1292845,
},
["Armadilha Serrilhada"] = {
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
["Evocar Espiritasa"] = {
1292852,
},
["Presas Cristalinas"] = {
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
["Conectando Âncora da Concentração"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["Queda Espiritual"] = {
1292863,
1305692,
},
["Ectodesacelerado"] = {
1292867,
},
["Espírito Volátil"] = {
1292869,
},
["Conexão Ancorada"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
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
["Portal Ancorado"] = {
1292888,
},
["Perfuração Abrasadora"] = {
1292889,
1292890,
1293004,
},
["Controlar Peçonha"] = {
1292892,
},
["Armadilhas de Almas"] = {
1292905,
1293042,
1293104,
},
["Alvo"] = {
1292917,
1292918,
},
["Croluscos Enxameantes"] = {
1292990,
},
["Areias Enxameantes"] = {
1292992,
1292993,
},
["Contrato Negociável"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["Revelação do Caos"] = {
1293017,
},
["Chuva Sssacrificial de Ula'tek"] = {
1293018,
1293322,
},
["Devorador sob Controle"] = {
1293019,
},
["Armadilha Cadavérica"] = {
1293025,
},
["Corpse Trap - Visual"] = {
1293026,
},
["Bagataportado"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["Dilúvio do Tormento"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["Tormentofídia"] = {
1293048,
1296887,
1296895,
1296897,
1296899,
},
["Espírito da Rebelião"] = {
1293052,
1293053,
1293055,
},
["Bomba Célere"] = {
1293054,
1293056,
1293060,
1293094,
1293099,
1293116,
},
["Alma Redimida"] = {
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
["Vidência do Caos"] = {
1293066,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["Cápsula Remanente"] = {
1293097,
},
["Ativar Armadilhas de Almas"] = {
1293114,
},
["Carregando a Lâmina do Reflexo de Zan'jali"] = {
1293120,
},
["Saltação"] = {
1293122,
},
["Chocalho Brutal"] = {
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
["Chamado da Tempestade da Serpente"] = {
1293131,
1310396,
1310402,
},
["Ampola Sanguínea"] = {
1293135,
1293138,
},
["Pacote Vinculado ao Bando de Brasões Aurorais do Herói"] = {
1293136,
},
["Pacote Vinculado ao Bando de Brasões Aurorais do Campeão"] = {
1293139,
1309602,
},
["Pacote Vinculado ao Bando de Brasões Aurorais do Veterano"] = {
1293143,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["Explosão de Fogovil"] = {
1293157,
},
["Impregnação Peçonhenta"] = {
1293170,
},
["Alma - Dissolução de Saída/Entrada"] = {
1293186,
},
["Orbes de Fogovil"] = {
1293187,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["Carregando o Machado de Shadra'kor"] = {
1293193,
},
["Carregando o Cajado da Vigília da Águia"] = {
1293195,
},
["Amarras do Despertar"] = {
1293197,
1298715,
},
["Carregando o Braseiro da Chama Abandonada"] = {
1293200,
},
["Carregando os Ossos da Senda"] = {
1293201,
},
["Carregando a Coroa das Sete Demandas"] = {
1293202,
},
["Queda Distante"] = {
1293203,
1293205,
},
["Profundezas Constritoras"] = {
1293212,
1293214,
1300470,
1300508,
},
["Apreensão Espiritual"] = {
1293213,
1295090,
1295091,
1295093,
},
["Desfazer a Proteção Mágica"] = {
1293215,
1293364,
1293367,
},
["Orbes de Ula'tek"] = {
1293216,
},
["Vórtice de Abdução"] = {
1293217,
1293219,
1293220,
1293226,
1293328,
},
["Combinando Ingredientes"] = {
1293231,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["Barragem Devoradora"] = {
1293243,
},
["Onda de Angústia"] = {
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
["Efluxo Regenerativo"] = {
1293274,
1293280,
},
["[DNT] Candle Yank Warning"] = {
1293279,
},
["[DNT] Bonus Event Eligible Aura"] = {
1293290,
},
["Mrrgl'atath"] = {
1293301,
},
["Nó de Serpentes Contorcidas"] = {
1293304,
},
["Perturbação Mental"] = {
1293307,
1314082,
},
["Pedra-presa Retorcida"] = {
1293311,
1295491,
},
["Peçonha Potencializadora"] = {
1293316,
},
["Estandarte de Guerra Amani Esfarrapado"] = {
1293326,
1295725,
1295770,
},
["Neve Veloz"] = {
1293335,
},
["Experimento Torpe"] = {
1293338,
1293339,
1293391,
1299685,
},
["Represália Inquieta"] = {
1293343,
},
["Contágio Residual"] = {
1293344,
},
["Perfurador do Caos"] = {
1293348,
1293895,
1293915,
1293917,
},
["[DNT] Drop Any Relic"] = {
1293350,
},
["Alterar"] = {
1293357,
},
["[DNT] Kill Credit: Hatch Egg"] = {
1293360,
},
["Morte Instantânea de Si Mesmo - Veneno"] = {
1293365,
},
["Vigor da Peçonha"] = {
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
["Na Casa"] = {
1293382,
},
["[DNT] Visibility Booster"] = {
1293384,
},
["Funil de Veneno"] = {
1293408,
},
["Override Display (DNT)"] = {
1293413,
},
["(DNT) Override"] = {
1293416,
},
["Ritual de Evolução"] = {
1293420,
},
["[DNT] Evolution Ritual"] = {
1293428,
1316719,
1316721,
},
["Comandar o Navio!"] = {
1293430,
},
["Evocar Tokka"] = {
1293431,
},
["Passo Impossível"] = {
1293434,
1293452,
1319700,
},
["[DNT] Port to Cave"] = {
1293435,
1293436,
},
["Bola de Fogo Maculada"] = {
1293437,
},
["[DNT] Port to Transit Hub"] = {
1293438,
1293439,
},
["Xal'lebrath"] = {
1293456,
},
["Talho do Carrasco"] = {
1293457,
},
["Abrir Câmara"] = {
1293463,
},
["Dádiva do Além"] = {
1293468,
},
["Acompanhado por Thaze'ala"] = {
1293470,
1300158,
},
["Evocar Thaze'ala"] = {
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
["Infusão de Essência Hal'hadar"] = {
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
["Gume Arcano"] = {
1293508,
},
["Fratura Mística"] = {
1293511,
},
["Barragem Caótica"] = {
1293519,
1293520,
1293528,
1293529,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["Procissão"] = {
1293533,
},
["Proteção do Flamigota"] = {
1293534,
},
["Chute de Cranibol"] = {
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
["Cortada Entrópica"] = {
1293550,
1293551,
},
["Escuridão Transbordante"] = {
1293564,
},
["[DNT] Spawn Event"] = {
1293570,
},
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["Ativador de Marca da Morte"] = {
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
["Pegar a Canoa Reforçada da Rabisca"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["Destaque de Arremesso Avassalador"] = {
1293603,
},
["Destaque de Arremesso Estilhaçante"] = {
1293610,
},
["Energia Descomedida"] = {
1293612,
1293616,
},
["Expelir Escuridão"] = {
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
["Pegando Pavio"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["Hostes de Mentira"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["Imunidade Revolvente"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["Linha Vital"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["[DNT] Test Sound Massive - Large Stone"] = {
1293739,
},
["Ouvir Outra Lenda"] = {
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
["Berço Peçonhento"] = {
1293746,
},
["[DNT] Test Sound Massive - Medium Stone"] = {
1293747,
},
["[DNT] Test Sound Massive - Short Stone"] = {
1293748,
},
["Enchente Torpe"] = {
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
["Consertar Esquife"] = {
1293797,
},
["Toxina Caótica"] = {
1293824,
1294983,
1295046,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["Ovo Aninhado em Peçonha"] = {
1293835,
},
["[DNT] Death World"] = {
1293837,
},
["Vida Protegida"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["Caroneiro Indesejado"] = {
1293854,
},
["Raiva Definhante"] = {
1293863,
},
["Canoa Capenga"] = {
1293869,
1294083,
},
["Arremesso de Larva"] = {
1293873,
},
["Poça de Potencialização"] = {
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
["Lança-guarda do Quebra-feitiço"] = {
1293894,
},
["Modo"] = {
1293896,
},
["Inventivo à Escolha do Jogador"] = {
1293897,
},
["Grau Mundial - Heroico"] = {
1293898,
1295714,
},
["Grau Mundial - Mítico"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["Gêmeo Peçonhanato"] = {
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
["Criar Emético de Dezi"] = {
1293933,
1293936,
},
["Água Purificante de Shaja"] = {
1293937,
},
["Expurgar Peçonha"] = {
1293939,
1308203,
},
["Recompensa de Quebra-cabeça"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["Adicionar Peçonha à da Esquerda"] = {
1293951,
},
["Adicionar Peçonha à do Meio"] = {
1293952,
},
["Adicionar Peçonha à da Direita"] = {
1293953,
},
["Esmagamento do Abismo"] = {
1293959,
1293981,
},
["Onda de Choque Dizimadora"] = {
1293960,
},
["Convocação do Caos"] = {
1293961,
1293963,
1293964,
},
["Cascata Definhante"] = {
1293974,
1293975,
1293976,
1293977,
},
["Toxina Experimental"] = {
1293983,
1293985,
1294197,
},
["[DNT] Candle Shutdown Ping"] = {
1293984,
},
["Fúria de Ula'tek"] = {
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
["Fúria Voraz"] = {
1294002,
},
["Mortes Ritualísticas"] = {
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
["Explosão do Processador Fúngico"] = {
1294049,
},
["Ondas Lamuriosas"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
},
["Passo Espiritual"] = {
1294059,
1294101,
1294123,
},
["Caixa de Saques do Sha"] = {
1294060,
},
["[DNT] Sky is Falling - Delay"] = {
1294061,
},
["Explosão Espiritual"] = {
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
["Proteção de Peçonha"] = {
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
["Baraat, o Tirolongo"] = {
1294103,
},
["Dragonetinho do Nexus"] = {
1294114,
},
["Aracnito Tremespinha"] = {
1294115,
},
["Emetic Administered - Medic La'una Vomits [DNT]"] = {
1294118,
},
["Protodragonete Esmeralda"] = {
1294125,
},
["Esquilo Infectado"] = {
1294126,
},
["Coelho"] = {
1294130,
},
["Molusco Rapana"] = {
1294131,
},
["Rato Pelofrio"] = {
1294132,
},
["Pequeno Ciclone"] = {
1294133,
},
["Olho Arcano"] = {
1294137,
},
["[DNT] Brazier Aura 5 Count"] = {
1294139,
},
["Caranguejo Imperador"] = {
1294141,
},
["[DNT] Brazier Aura 10 Count"] = {
1294142,
},
["Nanico do Kun-Lai"] = {
1294162,
},
["Sobering Elixir 02 - Kill Credit to Player Only [DNT]"] = {
1294166,
},
["Elixir de Sobriedade"] = {
1294170,
},
["Alquimia Esquecida"] = {
1294172,
},
["Remover Teia"] = {
1294176,
},
["Saraivada de Imolação"] = {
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
["Queimadura da Saraivada de Imolação"] = {
1294205,
},
["Centelha de Marés"] = {
1294209,
1305974,
},
["Serpentes Voadoras"] = {
1294214,
1294215,
},
["Exorcizar Corrupção"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["Sangue de Sszorak"] = {
1294235,
},
["Raiva de Sszorak"] = {
1294237,
},
["Mistura de Vashnik"] = {
1294244,
1294250,
1294251,
},
["Propulsão de Espiritasa"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
},
["Ordem de Morte"] = {
1294261,
1294264,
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
["Alcance Sombrio"] = {
1294279,
1294282,
},
["Patuá Guia-almas"] = {
1294286,
1294287,
},
["Canal de Cura Cosmético"] = {
1294294,
},
["Bile Sanguínea"] = {
1294296,
1294298,
1294304,
1294306,
1294318,
1294320,
1295951,
},
["Colocando Relíquia"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["Grânulo de Inquirição do Omnium"] = {
1294322,
},
["Enxerto Medular Quiral"] = {
1294323,
1316938,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["Óculus do Perscrutador de Pulsos"] = {
1294326,
1296971,
},
["Apito de Osso Ofídico"] = {
1294327,
1296883,
1296888,
1296890,
1306743,
1306744,
},
["Veneno Dilacerador de Espírito"] = {
1294328,
1297051,
1297099,
1297103,
1297145,
},
["Efígie do Fiel de Ula'tek"] = {
1294329,
},
["Transfusão Tóxica"] = {
1294333,
1296737,
1296742,
},
["[DNT]Void Infusion"] = {
1294337,
},
["Bile Enegrecida"] = {
1294346,
1294355,
1294359,
1294553,
1294555,
1295949,
},
["Coletar Santuário de Akil'zon, Loa da Vitória"] = {
1294349,
},
["Coletar Pedestal Decorativo Amani"] = {
1294364,
},
["Coletar Marcador de Estrada Amani"] = {
1294367,
},
["Coletar Tapete Tecido dos Trolls da Floresta"] = {
1294369,
},
["Coletar Tabuleta de Romance Apimentado"] = {
1294371,
},
["Coletar Estaca de Construção Amani"] = {
1294373,
},
["Coletar Cerca de Troll da Floresta"] = {
1294375,
},
["Coletar Poste de Cerca de Troll da Floresta"] = {
1294378,
},
["Coletar Cumbuca de Ponche do Mandingueiro"] = {
1294388,
},
["Coletar Santuário de Nalorakk, Loa da Guerra"] = {
1294396,
},
["Coletar Santuário de Jan'alai, Loa do Fogo"] = {
1294400,
},
["Coletar Santuário de Halazzi, Loa da Caçada"] = {
1294403,
},
["Exibir/Ocultar Pontuações"] = {
1294424,
},
["Respingo Séptico"] = {
1294432,
1305637,
1305641,
1306129,
1306232,
1306235,
},
["Destruir Plataforma Central"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["Ataca o Pote!"] = {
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
["Tempestade de Esporos"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["Ordem de Epidemia"] = {
1294478,
1294480,
1300330,
},
["Rastreador de Corrupção Contida"] = {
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
["Plantas Medicinais"] = {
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
["Propulsão Fulgurante"] = {
1294539,
1294540,
1294542,
1294547,
},
["Sibilo Perfurante"] = {
1294557,
},
["Criando o Pergaminho Curativo"] = {
1294564,
},
["Disparos Paralisantes"] = {
1294567,
1294568,
1294569,
1294570,
1307269,
},
["Bote Duplo"] = {
1294571,
1294572,
1302194,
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
["Cavitação da Realidade"] = {
1294612,
},
["Ula'bucho"] = {
1294614,
},
["Monstruosidade Inefável"] = {
1294616,
},
["Ruína Avassaladora"] = {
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
["Onda de Veneno"] = {
1294637,
},
["Aniquilação Expansiva"] = {
1294639,
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["Corta-estrelas do Vidente do Caos"] = {
1294648,
},
["Tacar Gelo"] = {
1294649,
1294651,
1294653,
},
["Onda Peçonhenta"] = {
1294654,
},
["Erupção Peçonhenta"] = {
1294656,
1294965,
1294968,
1294997,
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
["nulitraje de Forjetérea"] = {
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
["Víbora Escamapodre"] = {
1294685,
1294686,
1294687,
1305907,
1306349,
1313154,
},
["Coletar Cômodo Sala de Exposição de Luaprata"] = {
1294698,
},
["Coletar Cômodo Escritório Pequeno de Luaprata"] = {
1294699,
},
["Coletar Cômodo Armaria de Luaprata"] = {
1294700,
},
["Coletar Cômodo Escritório Espaçoso de Luaprata"] = {
1294701,
},
["Coletar Cômodo Grande Salão de Ventobravo"] = {
1294702,
},
["Coletar Cômodo Sala de Exposição de Ventobravo"] = {
1294704,
},
["Coletar Cômodo Armaria de Ventobravo"] = {
1294705,
},
["Coletar Cômodo Sala de Reuniões de Bel'ameth"] = {
1294706,
},
["Coletar Cômodo Teatro de Bel'ameth"] = {
1294707,
},
["Coletar Cômodo Sala do Templo de Bel'ameth"] = {
1294708,
},
["Coletar Cômodo Quarto Aninhado de Bel'ameth"] = {
1294709,
},
["Coletar Cômodo Sala do Conselho de Orgrimmar"] = {
1294712,
},
["Coletar Cômodo Teatro de Orgrimmar"] = {
1294713,
},
["Coletar Cômodo Câmara do Fosso de Pedra de Orgrimmar"] = {
1294715,
},
["Coletar Cômodo Sala de Exposição de Orgrimmar"] = {
1294717,
},
["Praga dos Corpos"] = {
1294729,
1296439,
1296453,
1307939,
},
["Ativada"] = {
1294732,
},
["Hal'hadar aprisionados"] = {
1294733,
},
["Criatura Aprisionada"] = {
1294734,
},
["Jogador Aprisionado"] = {
1294735,
},
["Desativada"] = {
1294737,
},
["Implantável"] = {
1294741,
},
["Vento Obstinado do Rei"] = {
1294744,
1294745,
1295275,
},
["Maldição da Ferida"] = {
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
["Peçonha Imbuída"] = {
1294756,
},
["Frenesi Peçonhento"] = {
1294762,
1294764,
},
["Urubu dos Ermos"] = {
1294767,
},
["Generic: Interact"] = {
1294772,
},
["Enxame Troante"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["Petrificação Cristalina"] = {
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
["Gás Peçonhento"] = {
1294797,
},
["Esporos Concentrados"] = {
1294801,
},
["12.0.7 Showdowns - Naigtal - Skiff - Enter Phase DISABLED"] = {
1294814,
},
["Skiff Rider Aura - Gun / Repair"] = {
1294817,
},
["Batida Conspurcada"] = {
1294824,
1294827,
1294834,
1294854,
},
["Expurgando Peçonha"] = {
1294829,
1296183,
1296329,
1296336,
},
["Detonação Conspurcada"] = {
1294836,
},
["Bolha da Armadilha de Estase"] = {
1294842,
},
["Presas Corrosivas"] = {
1294845,
},
["Ecos Angustiados"] = {
1294846,
},
["Evocar o Mutagenitor à Espreita"] = {
1294847,
},
["Chocalhar"] = {
1294849,
1294859,
1294876,
1294920,
},
["Garra Frígida"] = {
1294850,
1294851,
1294852,
},
["Conjurar o Mutagenitor à Espreita"] = {
1294853,
},
["Provocação Afrontosa"] = {
1294855,
1295117,
},
["Onda de Choque Galáctica"] = {
1294858,
1294951,
},
["Brado Reverberante"] = {
1294861,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["Marés Intermináveis"] = {
1294867,
1294869,
1295086,
},
["Terra Marcada pela Vileza"] = {
1294868,
1294870,
},
["Tartaruga de Guerra"] = {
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
["Criando o Pergaminho Curativo, Segunda Tentativa"] = {
1294885,
},
["Despertar do Crepúsculo"] = {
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
["Erradicador de Infestação de Ruma"] = {
1294901,
1295253,
},
["Angústia Arcana"] = {
1294902,
},
["Lança-chamas Quelônio"] = {
1294904,
1294908,
1295182,
},
["Perícia Inigualável"] = {
1294905,
},
["Destroços em Colapso"] = {
1294923,
},
["Coleta Substancial"] = {
1294926,
1297381,
},
["Chama Serpeante"] = {
1294933,
1295395,
1295700,
},
["Riposta Inigualável"] = {
1294935,
},
["Ferida Aprofundada"] = {
1294936,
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
["[DNT] Ping Target"] = {
1294956,
},
["Azta'rec Spawn [DNT]"] = {
1294959,
},
["12.1 Delves - TwilightsBlade01 - V04 - T3 Taxi: Anim Replace"] = {
1294960,
},
["Aniquilação Quelônia"] = {
1294962,
1294974,
},
["Extinção da Alma"] = {
1294963,
1294981,
1295045,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["Hora do Banho"] = {
1294985,
},
["Armamento Recuperado"] = {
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
["Visual de Explosão de Bateria Arcana"] = {
1295018,
},
["Saraivada Dilacerante do Caos"] = {
1295019,
},
["Fardo Oneroso"] = {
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
["Redemoinho Virulento"] = {
1295055,
1295072,
1295073,
1295076,
},
["Ritual Ancorado"] = {
1295056,
},
["Intuição das Marés"] = {
1295057,
},
["Rocha Marinha do Clamaondas"] = {
1295058,
},
["Cristal Agitado"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["Toxicidade Crescente"] = {
1295077,
},
["Infecção Explosiva"] = {
1295082,
1295166,
1295173,
1295174,
1298815,
1299949,
},
["Infecção Sifonante"] = {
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
["Voo Fúngico"] = {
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
["Cusparada Concentrada"] = {
1295099,
1295107,
},
["[DNT] Halduron Shoots Bow - Missile"] = {
1295108,
},
["Seta Coagulada"] = {
1295113,
1295115,
},
["Antecâmara Sul"] = {
1295118,
},
["Contagem"] = {
1295127,
},
["Restaurar Essência"] = {
1295134,
1295164,
},
["Escudo em Massa"] = {
1295136,
},
["Coletar Orbe Precioso de Azeroth"] = {
1295137,
},
["Coletar Orgulho da Horda Emoldurado"] = {
1295142,
},
["Coletar Orgulho da Aliança Emoldurado"] = {
1295145,
},
["Brilho Lustroso"] = {
1295147,
},
["Exploratório Esquecido"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["Cutilada de Garra"] = {
1295158,
},
["[DNT] Library Hallway"] = {
1295160,
},
["Prey Ghostly Cosmetic"] = {
1295172,
},
["Controlando Espíritos"] = {
1295177,
1295178,
1295180,
},
["Ampola Torpe de Peçonha Volátil"] = {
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
["Armadura de Tecido"] = {
1295205,
},
["Ping Injured Soldiers [DNT]"] = {
1295206,
},
["Explosão Cáustica"] = {
1295209,
},
["Coletar Cadeira do Saguão Costeira"] = {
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
["Presa de Malignidade Umbrática"] = {
1295219,
},
["Armadura de Couro"] = {
1295220,
},
["Armadura de Malha"] = {
1295221,
},
["Bandagem Etérea"] = {
1295239,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["Vapor Injetado com Gelo"] = {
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
["Vapor do Famélico do Caos"] = {
1295256,
1295336,
1295575,
},
["Vapor de Esporos Fúngicos"] = {
1295262,
1295335,
},
["Receptáculo do Despertar"] = {
1295263,
1297630,
1297631,
1297632,
1306060,
1313131,
},
["Neutralização de Peçonha"] = {
1295265,
},
["Vapor Decepador de Amarras"] = {
1295266,
1295332,
1295536,
1295552,
},
["Coletar Árvore Frondosa Tiki Costeira"] = {
1295280,
},
["Coletar Cuba de Cascata Costeira"] = {
1295282,
},
["Coletar Vigia das Profundezas do Mar"] = {
1295284,
},
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["Corda de Fuga"] = {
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
["Projetor de Barreira de Mana"] = {
1295295,
1295337,
},
["Amplificador de Onda de Choque"] = {
1295296,
1295338,
},
["Pena de Espiritasa"] = {
1295297,
},
["Bola de Cranibol"] = {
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
["Resistir!"] = {
1295310,
},
["Bola Fora"] = {
1295317,
1295320,
},
["[DNT]Pull-In Orb Immunity Aura"] = {
1295319,
},
["Concha Protetora do Imediato"] = {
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
["Aperto de Esporo"] = {
1295372,
},
["Guinchado Pestilento"] = {
1295388,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["Sangue Séptico"] = {
1295396,
},
["Frenesi Territorialista"] = {
1295399,
},
["Beliscão Supremo!"] = {
1295402,
},
["Instinto Anormal"] = {
1295403,
},
["Peixe-nuvem Malhado"] = {
1295404,
1295412,
},
["Tlhapi Tóxico"] = {
1295405,
1295413,
},
["Cabeça-de-cobra-de-ula'tek"] = {
1295406,
1295414,
},
["Charcopeixe Sulfuroso"] = {
1295407,
1295415,
},
["Devorastro Enrolado"] = {
1295408,
1295416,
},
["Dardejante Sujo"] = {
1295409,
1295417,
},
["Baiacu Poluído"] = {
1295410,
1295418,
},
["Praguenxameador"] = {
1295411,
1295419,
},
["A Ilha Enrolada"] = {
1295420,
},
["Pesca em Peçonha"] = {
1295421,
1306775,
},
["Pesca no Templo"] = {
1295422,
1306779,
},
["Enxame de Engolidor Torrencial"] = {
1295423,
},
["Estrela-do-mar Dourada"] = {
1295424,
1295425,
},
["[DNT] Summon Wick"] = {
1295438,
},
["Gastar Peixe"] = {
1295442,
},
["Transmissão de Engrenagem V12"] = {
1295443,
},
["Sangrevil Resiliente"] = {
1295444,
1295445,
},
["Peçonha de Kláxido"] = {
1295446,
},
["Aguilhão de Kláxido Gelado"] = {
1295447,
},
["Presença Maléfica"] = {
1295449,
1295450,
},
["Esmagamento do Inferno"] = {
1295452,
1295453,
1295454,
1295455,
},
["Transporte do Solstício"] = {
1295458,
1296289,
},
["Revolta Galáctica"] = {
1295460,
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["Resíduo Galáctico"] = {
1295465,
},
["Teleportar para os Sertões"] = {
1295466,
1297706,
},
["Catalisador do Caos"] = {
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
["Jaula do Caos"] = {
1295496,
1303942,
},
["Cobertura Lodosa"] = {
1295513,
},
["Coletar Churrasqueira a Carvão Costeira"] = {
1295514,
},
["Coletar Estande de Mercado Tiki Costeiro"] = {
1295516,
},
["Coletar Cadeira Estofada Costeira"] = {
1295518,
},
["Coletar Lanterna Pendente Costeira"] = {
1295520,
},
["Coletar Sombrinha de Palha Costeira"] = {
1295522,
},
["Coletar Prancha de Surfe Pintada Costeira"] = {
1295524,
},
["Coletar Totem Tiki Murloc Costeiro"] = {
1295526,
},
["Cornucópia Amani"] = {
1295534,
1296432,
},
["Mordida Empeçonhada"] = {
1295535,
},
["Chupa-sangue"] = {
1295537,
1295546,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["Rancor Sanguíneo de Vashnik"] = {
1295553,
},
["Testar Escudo de Coração"] = {
1295557,
},
["Set Safe Loc"] = {
1295562,
1303210,
},
["Escavação de Raizame Fenecido"] = {
1295573,
},
["Concentração de Ula'tek"] = {
1295582,
},
["Eco Angustiado"] = {
1295585,
1295586,
1301407,
1301500,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["Propulsão a Jato"] = {
1295593,
1295594,
},
["Talhador do Caos"] = {
1295599,
},
["Golpe Impediente"] = {
1295601,
},
["Bombardeio de Nebulosa"] = {
1295602,
1295642,
1295645,
1295646,
1295648,
1295652,
},
["Golpe Rastejante"] = {
1295610,
1295619,
1295635,
},
["Exploração do Labirinto Ativa"] = {
1295616,
},
["Ferocidade de Sszorak"] = {
1295617,
1307356,
},
["Queda Crepuscular"] = {
1295618,
1295624,
1295627,
},
["Câmaras do Labirinto Concluídas"] = {
1295620,
},
["Pérola do Júbilo"] = {
1295623,
},
["Calor 2"] = {
1295625,
},
["Passo Dimensional"] = {
1295631,
1295634,
1295637,
},
["Ídolo do Nexus Uivante"] = {
1295643,
},
["Santola Aqir"] = {
1295644,
},
["Marca Peçonhenta"] = {
1295647,
},
["Ventania Fortalecedora"] = {
1295649,
},
["Máscara Antifúngica"] = {
1295660,
1295686,
},
["Encantamento Reconfortante"] = {
1295662,
},
["Aniquilasa Aqir"] = {
1295663,
},
["Presa da Escuridão"] = {
1295673,
},
["Peçonha Agonizante"] = {
1295676,
1295679,
1295690,
1299185,
},
["Flecha de Enganche"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["Portal de Azta'rec"] = {
1295693,
},
["Cabeçada Agressiva"] = {
1295699,
},
["Grande Entrada de Azta'rec"] = {
1295708,
},
["Adquirir Informação"] = {
1295709,
1301248,
},
["Punhalada Peçonhenta"] = {
1295710,
},
["Invadindo o Console"] = {
1295712,
},
["Drenagem de 5 Minutos"] = {
1295726,
},
["Covarde, Jamais"] = {
1295729,
},
["Fervor Bélico"] = {
1295735,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["Golpe Entrópico"] = {
1295748,
},
["Atravessar a Vastidão"] = {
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
["Açoite do Abismo"] = {
1295773,
1295781,
1295785,
},
["[DNT] Screen Effect - Titans"] = {
1295774,
},
["Antídoto Sobrenatural"] = {
1295775,
1305846,
1305921,
},
["Coleta dos Loas"] = {
1295776,
1296433,
},
["Banquete de Conhecimento"] = {
1295777,
1296434,
},
["Costeletas Temperadas com Peçonha"] = {
1295783,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relic B: Spawn"] = {
1295786,
},
["Gerar Horrores"] = {
1295788,
1295789,
},
["Onda Pestilenta"] = {
1295796,
1295798,
1306875,
1312427,
},
["Dádiva Ourobórica"] = {
1295803,
},
["Impacto da Lança Peçonhenta"] = {
1295804,
},
["Chamas Jorrantes"] = {
1295806,
},
["Tecnologia Deslocada"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["Fim Pírrico"] = {
1295814,
},
["Deslocando"] = {
1295815,
1296557,
1296559,
1296560,
1300515,
1300523,
},
["Vislumbrar o Pesadelo"] = {
1295822,
},
["Facção das Tempestades"] = {
1295827,
},
["Esfera de Experimentação"] = {
1295828,
},
["Cipó-mola Elástico"] = {
1295830,
},
["Glândula Transbordante de Vexhul"] = {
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
["Gás do Sono"] = {
1295851,
1295877,
},
["Soltar Cipó-mola"] = {
1295853,
},
["Estilhaços Dilacerantes"] = {
1295854,
1295858,
1310616,
},
["Sono dos Esporos"] = {
1295855,
},
["Coletar Gazebo Tiki Costeiro"] = {
1295867,
},
["Pegando Cipó-mola"] = {
1295871,
},
["Coletar Fogueira Costeira"] = {
1295878,
},
["Ídolo da Perdição do Grão-bagateiro"] = {
1295884,
},
["Perdição do Grão-bagateiro"] = {
1295885,
1307470,
},
["Salva de Fogofrio"] = {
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
["Missiva de Feitiço do Magíster"] = {
1295896,
1303933,
1309638,
},
["Ritual Versátil"] = {
1295898,
},
["Ritual Crítico"] = {
1295899,
},
["Ritual Acelerado"] = {
1295900,
},
["Ritual de Maestria"] = {
1295901,
},
["Mapa das Estrelas Projetado"] = {
1295915,
1300236,
1303893,
},
["Proteção Múltipla de Tokka"] = {
1295922,
1305149,
1305857,
},
["Seta Prismática"] = {
1295923,
1295924,
1295939,
1295944,
1295946,
},
["Brilho de Lindormi"] = {
1295927,
1295986,
},
["[DNT] Lindormi's Glow - Disable"] = {
1295932,
1295959,
},
["Elemental da Peçonha"] = {
1295938,
},
["Seta Prismática!"] = {
1295942,
},
["12.1 Delves - DevouringHost01 - V04 - T1: Missile"] = {
1295943,
},
["Explosão Elemental"] = {
1295952,
1309818,
},
["Nuvem de Toxina"] = {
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
["Águia Espectral Veloz"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["Liquefação Arcana"] = {
1295988,
1295990,
1295994,
},
["Morra por Mim"] = {
1295991,
1298270,
},
["Teleporte para a Tempestade do Caos"] = {
1295992,
1295993,
1297765,
1297766,
},
["Comando Tóxico"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["Comandar Fera"] = {
1296000,
},
["Projétil de Esporos"] = {
1296007,
1296008,
},
["Capi-barreira"] = {
1296032,
},
["Tocar \"Lendas de Azeroth"] = {
1296033,
1296060,
},
["Maldição dos Aqir"] = {
1296034,
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["Desligar Jukebox"] = {
1296044,
1296074,
},
["Condutividade Imbuída"] = {
1296045,
1296052,
},
["Barreira Temporária"] = {
1296064,
},
["Conduzir Raio"] = {
1296068,
},
["Armando Detonador Remoto"] = {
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
["Tocar \"A Legião Ardente"] = {
1296080,
1296081,
},
["Deslocamento Telemétrico"] = {
1296082,
},
["Protocolo de Saraivada"] = {
1296085,
1296086,
1296088,
},
["Núcleo do Caos Defeituoso"] = {
1296087,
},
["Tocar \"Ira do Lich Rei"] = {
1296090,
1296091,
},
["Tocar \"A Ruptura"] = {
1296096,
1296097,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Periodic"] = {
1296098,
},
["Tocar \"Coração de Pandária"] = {
1296100,
1296101,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Summon"] = {
1296102,
},
["Tocar \"Mundos Sitiados"] = {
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
["Tocar \"Angelical"] = {
1296122,
1296123,
},
["Tocar \"Fantasma"] = {
1296125,
1296126,
},
["Plantando Detonador Remoto"] = {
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
["Forçar Equipar Lança Amani"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["Ilusão: Espiral Peçonhenta"] = {
1296158,
},
["Acionar os Detonadores"] = {
1296194,
1297375,
},
["Feridas Tóxicas"] = {
1296203,
},
["Transformação Escolhida"] = {
1296204,
},
["Orgulho de Soldado"] = {
1296209,
},
["Essscarafunchando"] = {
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
["Rugido Fétido"] = {
1296219,
},
["[DNT]Nature Cone RP Impact"] = {
1296224,
},
["Hostilidade Crescente"] = {
1296227,
1296228,
},
["Proteção de Visão Umbrática"] = {
1296231,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["Transferência de Dados"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["Surpresa Explosiva"] = {
1296235,
1296245,
1296249,
1297625,
},
["Atalhos de Teclado"] = {
1296236,
},
["Desviar no Momento Certo"] = {
1296237,
},
["Identificação de Consumíveis"] = {
1296239,
},
["Pontos de Vida, Barreira e Cura"] = {
1296240,
},
["Energia e Concentração"] = {
1296241,
},
["Reforços Inimigos"] = {
1296242,
},
["Defesas e Prevenção de Dano"] = {
1296246,
},
["Pá Arrebentadora"] = {
1296251,
1296252,
},
["Evocar Ovos"] = {
1296281,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["Teleportar para os Reinos do Leste"] = {
1296288,
1297353,
},
["Evocar Protocolo da Parede de Chamas Hal'hadar"] = {
1296292,
},
["(DNT) Showdowns"] = {
1296293,
},
["Protocolo da Parede de Chamas Hal'hadar"] = {
1296294,
1296750,
1296755,
},
["Surra Mefítica"] = {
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
["Garras Cáusticas"] = {
1296310,
1297062,
1305891,
1305998,
},
["Livro de Histórias do Agrilhoamento Sombrio"] = {
1296315,
},
["Lâmina Ceifante"] = {
1296318,
1296366,
1296388,
},
["Pilar de Cura"] = {
1296319,
1297058,
},
["Peçonha Descamante"] = {
1296335,
1296342,
1296343,
},
["Surto Infestado"] = {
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
["Preparar para Evacuar"] = {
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
["Carcaça em Erupção"] = {
1296391,
},
["Lança Empaladora"] = {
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
["Rajada Flamejante"] = {
1296400,
1296401,
},
["[DNT]Cancel Cast Down Targeting Aura"] = {
1296406,
},
["Visgo Descamante"] = {
1296413,
1296415,
1296440,
1299149,
},
["Prato de Baiacu"] = {
1296418,
},
["Espetinhos Agridoces"] = {
1296419,
},
["Alma Desfiada"] = {
1296420,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["Arremedo de Salpico de Peçonha"] = {
1296429,
},
["Destruição de Kith'ix"] = {
1296435,
1296437,
1296438,
},
["Pilha de Bagata"] = {
1296441,
1296444,
},
["[DNT] Observation"] = {
1296442,
},
["Carne Mais ou Menos Suína"] = {
1296449,
},
["Proteína Vegetal"] = {
1296450,
},
["Cogumelo do Mistério"] = {
1296454,
1296457,
1296517,
},
["Fixação Inquieta"] = {
1296458,
1296459,
},
["Angústia de Astalor"] = {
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
["Coágulo de Peçonha Neutralizada"] = {
1296471,
1296472,
},
["Marca de Astalor"] = {
1296474,
},
["Rapidez Misteriosa"] = {
1296480,
},
["Precisão Misteriosa"] = {
1296485,
},
["Toxina Misteriosa"] = {
1296486,
},
["Torpor Misterioso"] = {
1296487,
},
["Carcaça Movente"] = {
1296490,
},
["Potencialização de Roubo d'Almas"] = {
1296492,
1296552,
1296570,
1296587,
},
["Bancada do Mestre Forjador Amani"] = {
1296495,
},
["Lança Decorativa do Mestre Forjador Amani"] = {
1296496,
},
["Cavalete do Mestre Forjador Amani"] = {
1296497,
},
["Máscara de Bagata Aguçada"] = {
1296498,
},
["Máscara Tiki Furiosa"] = {
1296499,
},
["Peixe da Fonte de Caos Encantado"] = {
1296500,
},
["Arpão Amani Enrolado"] = {
1296501,
},
["Navio numa Garrafa de Proudmore"] = {
1296502,
},
["Lâmpada de Campo de Aeterlúmen"] = {
1296503,
},
["Berloque Felino Feroz"] = {
1296504,
},
["Mural \"Olhar Amaldiçoado de Ula'tek\""] = {
1296505,
},
["Tabuleta Amani Cinzelada"] = {
1296506,
},
["Dossel de Couro de Cobra Plano"] = {
1296509,
},
["Cavalete de Couro de Cobra Esticado"] = {
1296510,
},
["Moby Empalhado"] = {
1296511,
},
["Saco de Dormir da Lâmina Crepuscular"] = {
1296512,
},
["Saco de Tiracolo Tortollano"] = {
1296514,
},
["Mortalha do Lumivéu"] = {
1296516,
},
["Proteção Tonitruante"] = {
1296518,
1296519,
},
["Espancamento Congelado"] = {
1296520,
},
["Distrito de Moradia"] = {
1296528,
1319119,
1319120,
},
["Portal do Nexus"] = {
1296530,
},
["Coletar Musicatrônico 6000"] = {
1296531,
},
["Águas Tempestuosas"] = {
1296538,
1296540,
},
["Raio Recompositor"] = {
1296543,
},
["Desaparecimento de Clones de Ovo"] = {
1296547,
},
["Desatar Alma"] = {
1296563,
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
["Onda do Silêncio"] = {
1296594,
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
["Ritmo Ininterrupto"] = {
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
["Caçador, Sobrevivência, 12.1, Conjunto de Classe, 4 pç"] = {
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
["Javali de Floraluz Cruel"] = {
1296670,
1296672,
},
["Baluarte do Capitão"] = {
1296671,
},
["[DNT] Stage 01 Summoner"] = {
1296678,
},
["Evocar Canalizador Arcano"] = {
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
["Fé em Ula'tek"] = {
1296714,
},
["Cavalgante da Bruxavil Outonal"] = {
1296724,
},
["Armadilhas Sangrentas"] = {
1296727,
},
["Mortívago Cerúleo"] = {
1296731,
},
["Navalha de Lumineira Afiada"] = {
1296732,
},
["Traje de Meca de Ametista"] = {
1296734,
},
["Lumineira Calcinante"] = {
1296735,
},
["Anular Poder"] = {
1296743,
1296745,
},
["Contagem Regressiva!"] = {
1296744,
},
["[DNT] Stage 01 Summoner - 3. Override Name & Item Drop"] = {
1296746,
},
["Tanquetalhador Primeira-linha"] = {
1296756,
},
["[DNT] Max Player Level"] = {
1296757,
},
["Tanquetalhador Verde-lucro"] = {
1296758,
},
["Tanquetalhador Alto-rendimento"] = {
1296759,
},
["Tanquetalhador Especulativo"] = {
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
["Canalizador de Lumineira Polido"] = {
1296874,
},
["Explosão de Luz Calcinante"] = {
1296876,
1296979,
},
["Protopeçonha Cambiante"] = {
1296878,
1296880,
1296882,
1297011,
},
["Ímpeto das Presas"] = {
1296884,
},
["Vultos Etéreos"] = {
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
["Ataques da Tempestade"] = {
1296912,
},
["Talho Coruscante"] = {
1296921,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Enters Trigger"] = {
1296922,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Leaves Trigger"] = {
1296923,
},
["Poder Cumulativo"] = {
1296930,
},
["Fúria dos Mortos"] = {
1296934,
},
["Controlador de Clima de Trovamare"] = {
1296939,
},
["Nubiloso"] = {
1296941,
},
["Flecha Radiante"] = {
1296960,
1300187,
},
["Erupção Protopeçonhenta"] = {
1296962,
1297052,
},
["Ruptura Umbrática"] = {
1296963,
},
["Ranhura do Caos"] = {
1296966,
1296967,
},
["olho"] = {
1296968,
},
["Comando de Mor'zahi"] = {
1296975,
1297022,
1297024,
},
["Protopeçonha"] = {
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
["Cavalgante da Bruxavil Musgosa"] = {
1296985,
},
["Cavalgante da Bruxavil do Brilho Lunar"] = {
1296986,
},
["Cavalgante da Bruxavil Escarlate"] = {
1296987,
},
["Cavalgante da Bruxavil Corada"] = {
1296988,
},
["Cavalgante da Bruxavil Carmim"] = {
1296989,
},
["Égide Distorcida"] = {
1296997,
},
["[DNT] In-Phase Ch1 Q03"] = {
1296999,
},
["Golpe Sinuoso"] = {
1297016,
},
["Desguarnecido!"] = {
1297020,
},
["Erupção de Peçonha Expurgada"] = {
1297021,
1297215,
},
["Aplicando Translocador"] = {
1297023,
},
["Fome!"] = {
1297032,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["Sinalizador Manual de Lumivéu"] = {
1297041,
},
["Tocha Sombria Acesa"] = {
1297043,
},
["Tocha das Sombras Acesa"] = {
1297044,
},
["Vapor Curativo"] = {
1297050,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["Dissipação de Nova Lampejante"] = {
1297059,
},
["Coletar Arandela Enrosca-almas"] = {
1297066,
},
["Coletar Caldeirão de Ula'tek"] = {
1297069,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["Proteção Aprimorada"] = {
1297073,
},
["Agarrão Definhante"] = {
1297091,
},
["Contorcíneo Corrosivo"] = {
1297094,
},
["Viperiveno Volátil"] = {
1297098,
},
["Batida Gravitacional"] = {
1297108,
1297112,
1297116,
1297117,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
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
["Cate Test Damage"] = {
1297214,
},
["Serpente da Peçonha - Roxa"] = {
1297216,
},
["Viperiveno Cáustico"] = {
1297217,
},
["Viperiveno Carmesim"] = {
1297220,
},
["Serpente da Peçonha - Branca"] = {
1297223,
},
["Viperiveno Aurífero"] = {
1297224,
},
["Tambor de Guerra"] = {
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
["Expulsão de Peçonha"] = {
1297313,
1297314,
},
["Vínculo Eterno"] = {
1297317,
1297320,
1297326,
1303519,
1303523,
},
["Presa: Tormentos"] = {
1297318,
1311952,
},
["Peçonha de Ula'tek"] = {
1297336,
},
["Estouro Místico"] = {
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
["Rasante de Alma"] = {
1297373,
},
["Grilhões de Alma"] = {
1297379,
1307800,
1307803,
},
["[DNT] 12.0.7 Showdowns - Ch1 Q03 - Final - Kill Credit"] = {
1297383,
},
["Olho Versátil"] = {
1297386,
},
["Olho Crítico"] = {
1297387,
},
["Olho Acelerado"] = {
1297388,
},
["Olho de Maestria"] = {
1297389,
},
["Redirecionando Arcano"] = {
1297390,
},
["Esmagador de Almas Apófico"] = {
1297404,
},
["Amigo do Céu Primevo"] = {
1297405,
},
["Aniquilador Magichama"] = {
1297407,
},
["Fúria do Rapinador"] = {
1297408,
},
["[DNT] Midsummer Fire"] = {
1297409,
},
["Ao Massacre"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["Gelidus Maximus"] = {
1297417,
},
["Silento"] = {
1297418,
},
["Seguir Rota de Voo - Marco do Fundador"] = {
1297419,
},
["Seguir Rota de Voo - Costa dos Ventos Cortantes"] = {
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
["Engolidor Torturado"] = {
1297427,
},
["Sleepy Time (DNT)"] = {
1297438,
},
["Reflexo Arcano"] = {
1297440,
},
["In Founders Point (DNT)"] = {
1297444,
1297452,
},
["Retornar ao Descanso"] = {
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
["Proteção Estelar"] = {
1297521,
},
["R0CKY"] = {
1297523,
1297585,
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
["Imbuir com Caos"] = {
1297591,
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
["Pancada com Água"] = {
1297602,
},
["Santuário da Abundância"] = {
1297609,
1297610,
},
["Morte Adiada"] = {
1297618,
},
["Lâmina de Peçonha"] = {
1297620,
},
["Tiro Único"] = {
1297621,
},
["Bofetada com Peçonha"] = {
1297622,
1298894,
},
["Trama de Almas"] = {
1297633,
1303916,
1309624,
},
["Gema Anímica Enegrecida"] = {
1297635,
},
["C3PÓ"] = {
1297638,
1297641,
1297642,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["Perito em Escadas"] = {
1297643,
},
["Defesa Unida"] = {
1297644,
1297645,
1297646,
1300175,
},
["G-05M4"] = {
1297647,
},
["Chamas Difusivas"] = {
1297650,
1314061,
},
["Rito dos Hash'ey"] = {
1297651,
1297652,
1297654,
},
["Rito de Jan'alai"] = {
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
["Rito de Halazzi"] = {
1297663,
},
["Rito de Akil'zon"] = {
1297664,
},
["Rito de Nalorakk"] = {
1297665,
},
["[DNT]Mirror Image Despawn Visual - ML"] = {
1297668,
},
["Desferida Punitiva"] = {
1297675,
1297677,
},
["Poder Punitivo"] = {
1297676,
},
["Peridoto Amani Opalescente"] = {
1297679,
},
["Lápis Amani Perfurante"] = {
1297680,
},
["Granada Amani Urrante"] = {
1297681,
},
["[DNT]Cosmetic Fel Explosion"] = {
1297687,
1297688,
},
["Brisa Curativa"] = {
1297696,
},
["Suprimentos Apodrecidos"] = {
1297698,
1297699,
},
["Solo Apodrecido"] = {
1297700,
1297701,
},
["Guarda Prismático do Rapinador"] = {
1297702,
},
["Quebra-fenda do Rapinador"] = {
1297704,
},
["Amarra-joias Miasmático"] = {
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
["Entrou na Água"] = {
1297722,
},
["Sombras Amortalhantes"] = {
1297724,
1298968,
},
["Destino Amplificado"] = {
1297728,
},
["[DNT] Vibes Control"] = {
1297736,
},
["Imagens Arcanas"] = {
1297741,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Surface Aura"] = {
1297747,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, D"] = {
1297750,
},
["Coração Voraz de Ula'tek"] = {
1297760,
1297761,
},
["Berserk Bestial"] = {
1297763,
},
["Totem de Onda Curativa"] = {
1297764,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["Abundância - Projétil"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["Despertar Guardião da Alma"] = {
1297772,
},
["Ruptura Súbita"] = {
1297779,
1297780,
1297781,
},
["GLORIOSA ABUNDÂNCIA!"] = {
1297788,
1299207,
},
["Ressonância dos Enrosca-almas"] = {
1297789,
1297949,
1297950,
1298033,
1298061,
1298062,
1298063,
},
["Batida Forçosa"] = {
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
["Conhecimento de Gancho"] = {
1297804,
},
["[DNT]Shield Visual"] = {
1297805,
},
["Caldeirão das Sangra-coração Vivo"] = {
1297808,
},
["Forma Estranha de Dundun"] = {
1297815,
1297821,
},
["Imunidade de Protetor de Ajudantes"] = {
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
["Destruição de Ovo"] = {
1297850,
},
["Ponto de Gancho do Lumivéu"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["Estourar Boia de Esporo"] = {
1297857,
},
["Pode Estourar Boia de Esporo"] = {
1297858,
},
["Atordoado pelo Caos"] = {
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
["Abundância Redobrada"] = {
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
["Fonte de Raiva Peçonhenta"] = {
1297908,
1297911,
},
["Sangramento Mortal"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["Apetitoso"] = {
1297936,
},
["Empanturrada"] = {
1297945,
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
["Toxina de Sapo Estilhaçante"] = {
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
["Peçonha de Coração Gélido"] = {
1298011,
1298137,
1305912,
1305914,
},
["Coletar Pinhão Ardente de Zul'Aman"] = {
1298012,
},
["Coletar Broto de Palmeira do Pântano de Zul'Aman"] = {
1298014,
},
["Coletar Raizpango Rasteira de Zul'Aman"] = {
1298016,
},
["Zatha'tek, Sopro de Corrupção"] = {
1298023,
},
["Coletar Ninhada de Ovos da Prole Nutridos"] = {
1298034,
},
["Coletar Aglomerado de Ovos da Prole Nutridos"] = {
1298036,
},
["Coletar Ovos da Prole Nutridos"] = {
1298038,
},
["Coletar Ninhada de Ovos da Prole Dormentes"] = {
1298040,
},
["Coletar Ovo da Prole Dormente"] = {
1298042,
},
["Coletar Aglomerado de Ovos da Prole Dormentes"] = {
1298048,
},
["Toxina de Esporo Fantômico"] = {
1298052,
1298149,
1305920,
1305924,
},
["Evocar Imersobô 8002"] = {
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
["Jan'thrazet, a Presa Anímica"] = {
1298085,
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["Carregar Madeira de Barricada Amani"] = {
1298088,
},
["Testar Destruição da Plataforma Principal"] = {
1298096,
},
["Putrípetos"] = {
1298097,
1298102,
1298104,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["Recrutado pela Tripulação do Imediato Nema"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["10 por Cento de Vida"] = {
1298115,
},
["Kill Credit x1 (DNT)"] = {
1298129,
},
["[DNT] Generic Timer (3 mins)"] = {
1298136,
},
["Feitores de Elite"] = {
1298148,
},
["Presença de Elite - Legião de Estrelanegra"] = {
1298150,
},
["Presença de Elite - Cavalga-distorções"] = {
1298151,
},
["Onda das Marés"] = {
1298152,
1298154,
1298157,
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
["Flauta do Arauto Escamarra"] = {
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
["Sifonação de Energia"] = {
1298227,
1303899,
},
["Realimentação Peixenta"] = {
1298228,
1313303,
},
["Missões Mundiais de Val"] = {
1298232,
},
["Missões Mundiais de Naigtal"] = {
1298233,
},
["[DNT] Quest Complete: World Boss Heroic - Val"] = {
1298234,
},
["[DNT] Quest Complete: World Boss Heroic - Naigtal"] = {
1298235,
},
["Presença"] = {
1298244,
},
["Comando Glacial"] = {
1298248,
},
["Comando Perfurante"] = {
1298249,
},
["Espiral Gélida"] = {
1298250,
1298251,
},
["Xô"] = {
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
["Arrancar Pestilento"] = {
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
["Mordida Dupla"] = {
1298361,
1301065,
},
["[dnt] Silvermoon artist loop - painting actively"] = {
1298365,
},
["Barreira de Peçonha"] = {
1298372,
},
["Profanação do Altar Enrolado"] = {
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
["Ler Tabuleta Amani"] = {
1298382,
1303897,
},
["Toxina Corrompida"] = {
1298395,
1298795,
},
["Baluarte do Protetor"] = {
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
["Vitória Corrosiva"] = {
1298432,
1298433,
},
["Roca Pintada do Festival do Sol"] = {
1298439,
},
["Indumentária: Totens das Chamas do Festival do Sol"] = {
1298441,
},
["Erupção de Mojo"] = {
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
["Tchibum!"] = {
1298522,
1298523,
1304370,
},
["Quicar 2"] = {
1298524,
},
["[DNT] Beach ball charge 2"] = {
1298525,
},
["Barco Bate-bate"] = {
1298526,
},
["Coletar Simulacro do Omnium dos Andassol"] = {
1298527,
},
["[DNT] Beach Bird Spin"] = {
1298530,
},
["[DNT] Generic Timer (10 sec)"] = {
1298532,
},
["Espólios Raros"] = {
1298538,
1298540,
1298542,
},
["Itens de Raide"] = {
1298543,
},
["[DNT] Quest Complete: Treasure"] = {
1298545,
},
["Ira de Nalorakk"] = {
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
["Rajada Tóxica"] = {
1298590,
1298592,
1298595,
},
["Destroy Shaja's Vial [DNT]"] = {
1298596,
},
["Sopro Bifurcado"] = {
1298603,
1298609,
1298610,
1302038,
},
["No Ritmo de Loh"] = {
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
["Comando dos Hash'ey"] = {
1298647,
1298656,
},
["Dezi's Emetic Created - Push Loot [DNT]"] = {
1298652,
},
["Teleporte para Naigtal"] = {
1298653,
1298655,
},
["Teleporte para Val"] = {
1298657,
1298658,
},
["Emético de Dezi"] = {
1298659,
},
["Barragem de Machados"] = {
1298668,
1298669,
1298670,
1298762,
1298765,
},
["Golpe de Hidra"] = {
1298675,
1298677,
1298683,
},
["Tributo Residual"] = {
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
["Queimadura Química Enregelante"] = {
1298763,
1298764,
},
["Libertação Sinistra"] = {
1298779,
},
["[DNT] Dive splash"] = {
1298787,
},
["Garra Pesada"] = {
1298789,
},
["Pergaminho de Teleporte de Ruma"] = {
1298793,
1299297,
},
["Perdido"] = {
1298796,
},
["Reposicionar Extremidades de Tanques"] = {
1298804,
},
["Esmagador de Almas Corroído"] = {
1298808,
},
["Toxina Instável"] = {
1298812,
},
["Investida da Falange"] = {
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
["Erupção Corrompida"] = {
1298859,
1298860,
},
["Bênção de Tok'jara"] = {
1298863,
},
["[DNT] 12.0.5 Event - Prop Hunt - Game Over - End Score"] = {
1298864,
},
["Peçonha Nóxia"] = {
1298887,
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
["Batidas Brutais"] = {
1298900,
1298901,
},
["Prova de Maestria"] = {
1298902,
},
["Prova de Resistência"] = {
1298903,
},
["Persuadir para Sair"] = {
1298904,
},
["[DNT] Delete Item"] = {
1298918,
},
["Esmagada Selvagem"] = {
1298922,
1298924,
1298933,
},
["Arma Giratória"] = {
1298926,
},
["Chocalhar Síncrono"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["Dundunificado"] = {
1298943,
1299019,
},
["Foice Caudal"] = {
1298949,
},
["Dundunificando"] = {
1298950,
},
["195 de Shellman"] = {
1298954,
},
["Mascarar"] = {
1298957,
},
["Convencer Rommath"] = {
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
["Runa do Passo Saltitante"] = {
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
["Endurecer Protocolos"] = {
1298989,
},
["Colar de Enxerto de Sombra Recauchutado"] = {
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
["Tempestade Sangrenta"] = {
1299025,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Summon"] = {
1299028,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Interact, Missile"] = {
1299029,
},
["Suporte de Troféu do Rapinador"] = {
1299034,
},
["Me Deixa Solar Lendário: Azta'rec"] = {
1299041,
1299681,
},
["Baluarte de Ula'tek"] = {
1299043,
},
["Coletar Pepe"] = {
1299046,
},
["Jato em Arco"] = {
1299073,
1299074,
},
["Choque Caótico"] = {
1299077,
1299078,
1299079,
},
["Punho Arcano"] = {
1299087,
},
["Viperiveno Vibrante"] = {
1299089,
},
["Cosmético - Montaria Especial (com alvo)"] = {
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
["Salto Feroz"] = {
1299125,
1299133,
},
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["Coletar Cômodo Celeiro de Cerro Oeste Outonal"] = {
1299150,
},
["Coletar Cômodo Celeiro de Cerro Oeste Primaveril"] = {
1299151,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["Peçonha Sincronizada"] = {
1299154,
1299155,
1299189,
1299998,
1299999,
},
["Alvo da Chama Purificante"] = {
1299183,
1299198,
1299229,
1299231,
},
["Chicote de Peçonha"] = {
1299188,
},
["Fragmentar Mente"] = {
1299190,
1299191,
1299192,
},
["Mate por Mim!"] = {
1299193,
1299217,
},
["Batida com o Guizo"] = {
1299206,
},
["Concentrado."] = {
1299209,
1299211,
},
["Decoração Pepe"] = {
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
["Tufão Furioso"] = {
1299234,
1299240,
1299244,
},
["Presença Indomável"] = {
1299251,
1299252,
},
["[DNT] Abundance - Impact Only"] = {
1299253,
},
["Abundância - Projétil de Retorno"] = {
1299254,
},
["Nhek'zali"] = {
1299255,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["Coletar Cômodo Cozinha de Ventobravo"] = {
1299265,
},
["Guilhotina Sórdida"] = {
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
["Projeção do Caos"] = {
1299284,
},
["Execução Funesta"] = {
1299301,
},
["Visual Q2"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["Fuzilaria Arcana"] = {
1299307,
1299308,
1299309,
1299310,
},
["Exibição de Solstício"] = {
1299311,
1299912,
1299928,
},
["[DNT] Cleansing Progress in Scenario"] = {
1299312,
},
["Ver Portas da Lança"] = {
1299319,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: End Second Taxi"] = {
1299320,
},
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor/Gauntlet: Firenado"] = {
1299324,
},
["Colocar Bola"] = {
1299336,
},
["Tabardo da Aliança Temporário"] = {
1299384,
},
["Tabardo da Horda Temporário"] = {
1299385,
},
["Evocar Tesouros Abundantes"] = {
1299386,
1299387,
1299388,
},
["Presa da Naja"] = {
1299389,
},
["Carregar Báculo"] = {
1299394,
},
["Assolado"] = {
1299405,
},
["Onda Astral"] = {
1299406,
},
["Cutilada da Naja"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["Coletar Tocha de Rotação de Trambik"] = {
1299420,
},
["Coletar Plataforma de Transporte Lumivéu"] = {
1299424,
},
["Coletar Estandarte de Guerra do Soldado Fulgurante"] = {
1299426,
},
["Coletar Barricada Dourada do Defensor Fulgurante"] = {
1299429,
},
["Proteção Restauradora"] = {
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
["Vínculo da Trama"] = {
1299457,
1299458,
1299543,
},
["Balcão de Guarda-sóis"] = {
1299459,
},
["Eflúvio Corrosivo"] = {
1299462,
1299463,
1303373,
},
["Angústia Necrótica"] = {
1299466,
1299467,
},
["Restauração de Pontos de Vida do Chefe Entre Fases"] = {
1299472,
},
["Fase do Chefe de Zero Ponto de Vida"] = {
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
["Afixos de Criatura"] = {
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
["Agressão Estilhaçante"] = {
1299493,
1299494,
1299495,
},
["Dominação de Matéria Escura"] = {
1299496,
1299497,
1299498,
},
["Simulacro do Omnium dos Andassol"] = {
1299503,
1300727,
},
["Arsenal: Armamentos Forjados a Luz"] = {
1299505,
},
["Julgamento Ancestral"] = {
1299506,
},
["Funguinho"] = {
1299508,
},
["Sinalizador de Coração de Lumivéu"] = {
1299513,
1299514,
},
["Sinalizador de Recuo de Lumivéu"] = {
1299515,
1299516,
1299517,
1300188,
1300189,
},
["Leitor Rúnico Lumivéu"] = {
1299518,
},
["Matriz de Vidência do Tecnomante"] = {
1299519,
},
["Essência de Jan'alai"] = {
1299523,
},
["Coração Peçonhento"] = {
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
["Fundobrão Abundante"] = {
1299537,
},
["Armadura de Gelo"] = {
1299546,
},
["EXP de Companheiro Abundante"] = {
1299553,
},
["Decoração Abundante"] = {
1299554,
},
["Suprimentos Abundantes"] = {
1299555,
},
["Ataque Distorcido"] = {
1299567,
1299568,
},
["Dispêndio Vital"] = {
1299572,
},
["Terras e Águas Amaldiçoadas"] = {
1299580,
},
["Golpes Fásicos"] = {
1299593,
},
["[DNT] Kite Ping"] = {
1299599,
},
["Mensagem"] = {
1299603,
1299649,
1299652,
1299653,
1299654,
1299655,
},
["Venenos Empoçantes"] = {
1299617,
1299618,
1299619,
},
["Coletar Console Forjado a Luz do Grande Artífice Romuul"] = {
1299662,
},
["Coletar Quebra-cerco Desenergizado Forjado a Luz"] = {
1299665,
},
["Invocar"] = {
1299673,
1299722,
},
["Taberna"] = {
1299690,
},
["Libertar Espírito Amani"] = {
1299704,
1299706,
1299708,
1299709,
1299712,
1299747,
1299748,
},
["Coletar Vela Devocional Amani"] = {
1299718,
},
["Coletar Velas Rituais Amani"] = {
1299720,
},
["Simulador de Decodificação de Dados"] = {
1299723,
},
["Onda Curativa Maior"] = {
1299745,
},
["Açoite Espiritual"] = {
1299749,
},
["Maldição do Enrosca-almas"] = {
1299750,
1300238,
1303159,
1310021,
},
["Empurra!"] = {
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
["Incubação Tóxica"] = {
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
["Dádiva Materna"] = {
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
["Teleportar de Volta da Lembrancinha Maldita"] = {
1299774,
},
["Nuvens Tóxicas"] = {
1299777,
},
["Alvoroço Ursino"] = {
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
},
["Ruptura de Peçonha"] = {
1299838,
},
["[DNT] Fireball Puddle Impact, Small"] = {
1299857,
},
["Vórtice Faiscante"] = {
1299860,
1310690,
},
["[DNT] Water Splash"] = {
1299864,
},
["[DNT] Player Wave Tracker Hack"] = {
1299868,
},
["Peçonha Tortollana"] = {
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
["Jato de Peçonha"] = {
1299902,
1300044,
1300107,
1300147,
},
["Lançar Disco"] = {
1299903,
},
["Erupção Nula"] = {
1299905,
1299913,
},
["Ilusão: Floração Solar de Verão"] = {
1299923,
},
["Segredos Vis: Especialização de Devorador Escolhida"] = {
1299931,
},
["Ofensiva Vingativa"] = {
1299940,
1300326,
},
["Dilúvio Tóxico"] = {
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
["Presaceleste de Topázio"] = {
1299961,
},
["Presaceleste de Dorso Violeta"] = {
1299963,
},
["Presaceleste Esmeralda"] = {
1299965,
},
["Pancada de Peçonha"] = {
1299966,
},
["Núcleo Ardente"] = {
1299975,
},
["Submersão de Cabeça de Ula'tek"] = {
1299977,
},
["Espiral Imortal"] = {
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
["Palavra de Poder: Escudo (Visão Expansiva)"] = {
1300008,
},
["Escudo Caótico (Visão Expansiva)"] = {
1300009,
},
["Álcool sem Álcool"] = {
1300021,
},
["Bile Rastejante"] = {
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
["Evocar Gal'fon"] = {
1300041,
},
["Protegido por Gal'fon"] = {
1300042,
1300159,
},
["Coletar Barricada de Maruukai Larga"] = {
1300051,
},
["Evocar Let'aka"] = {
1300056,
},
["Aquecido pela Presença de Let'aka"] = {
1300057,
1300160,
},
["Pergaminho da Respiração Profunda"] = {
1300058,
},
["Basiliscos de Ula'tek"] = {
1300061,
},
["Gambito nas Sombras"] = {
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
["Pergaminho do Peixe-vela"] = {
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
["Astúcia do Predador"] = {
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
["Vento Violento"] = {
1300099,
},
["Complete Corpesburster Achievement [DNT]"] = {
1300100,
},
["Teste de Manter Evocação"] = {
1300113,
},
["Maintain Summon Test 2. Summoning"] = {
1300115,
},
["Rajada Turbilhonante"] = {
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
["Eclosão de Ruína"] = {
1300146,
1300194,
1300195,
1300201,
1306862,
},
["Bolota de Peçonha"] = {
1300150,
},
["Pisada Gosmenta"] = {
1300162,
1300166,
1300167,
},
["Runa Vantus: Necrocharco"] = {
1300173,
1300174,
},
["[DNT]Area Trigger visual"] = {
1300190,
},
["Balão de Bate-papo de RP"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["Elementos em Fluxo"] = {
1300219,
},
["Entocar Sísmico"] = {
1300227,
1300228,
},
["Escurecido"] = {
1300246,
},
["Poder Devorador"] = {
1300250,
},
["Flor Negra"] = {
1300259,
1300260,
1300261,
1300262,
},
["Feromônios de Tenebrescama"] = {
1300264,
1300265,
},
["Coletar Barricada de Maruukai"] = {
1300266,
},
["Coletar Barricada de Maruukai Afunilada"] = {
1300268,
},
["Coletar Bola Favorita de Bakar"] = {
1300270,
},
["Coletar Mesa de Madeira de Maruukai"] = {
1300272,
},
["Coletar Mesa de Banquete de Maruukai"] = {
1300274,
},
["Coletar Fogão do Chef de Maruukai"] = {
1300277,
},
["Coletar Tapete de Cochilo de Bakar"] = {
1300279,
},
["Coletar Tapete Ornado de Khanam"] = {
1300281,
},
["Coletar Tapete Ornado de Khanam Grande"] = {
1300283,
},
["Coletar Cesta de Armazenamento de Maruukai"] = {
1300285,
},
["Coletar Cesta de Armazenamento de Maruukai Aberta"] = {
1300287,
},
["Coletar Lanche de Bakar"] = {
1300289,
},
["Coletar Janta de Bakar"] = {
1300291,
},
["Coletar Comedouro e Bebedouro de Mascote"] = {
1300293,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["Casca de Tenebrescama"] = {
1300310,
1300312,
1300314,
1305049,
},
["Soltar Ovo Grande"] = {
1300324,
1300444,
},
["Tenebrescama Voraz"] = {
1300325,
1303405,
},
["Selo de Akil'zon"] = {
1300348,
1313723,
1313740,
},
["[DNT] Send Soul"] = {
1300363,
},
["[DNT] Vine Grip Knockback"] = {
1300367,
},
["Força do Cavalgante Incansável"] = {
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
["A Tempestade em Ascensão"] = {
1300374,
1300376,
1301993,
1304644,
},
["Vigilante Desocupado"] = {
1300386,
},
["Cuspe Peçonhento"] = {
1300393,
},
["Testamento"] = {
1300397,
},
["Cusparada Energizada"] = {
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
["Lâminas Talhantes"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["Mergulho de Esporo"] = {
1300482,
},
["Lodo Gosmento"] = {
1300483,
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["Ovos de Tenebrescama"] = {
1300489,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["Caçada Detestável"] = {
1300503,
1308781,
},
["Teleportar para o Ponto Inicial do Estágio 03"] = {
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
["Pergaminho do Souvenir Salgado"] = {
1300536,
1300538,
1300540,
},
["[SNT] Souvenir Salgado"] = {
1300542,
},
["Afixar"] = {
1300547,
1300555,
1300558,
1300574,
1300577,
1300651,
},
["Dádiva Oferecida"] = {
1300559,
},
["Projétil de Dádiva"] = {
1300572,
},
["Secreção Intensa"] = {
1300596,
1300601,
},
["[DNT] Grant Feather"] = {
1300600,
},
["Secreção de Peçonha"] = {
1300603,
1300605,
},
["[DNT] Q01 Ch03 - Step 01 Credit"] = {
1300607,
},
["Desemaranhado"] = {
1300612,
},
["[DNT] Despawn Split Snakes"] = {
1300619,
},
["Cancelar Missão Associada"] = {
1300645,
},
["Confirmar"] = {
1300654,
1300657,
},
["Édito Inexorável"] = {
1300662,
},
["Ira de Jan'alai"] = {
1300672,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["Lodo de Bagata"] = {
1300677,
1300684,
1300695,
1302154,
},
["Chocalho Tóxico"] = {
1300679,
1300682,
},
["Escudo Vingativo"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["Constritora de Almas"] = {
1300685,
},
["Repreensão Sangrenta"] = {
1300690,
},
["Largar o Dedo: Tiro Explosivo"] = {
1300701,
},
["Umbraçoitador"] = {
1300702,
},
["Umbraçoite"] = {
1300708,
1300714,
},
["Poço dos Enrosca-alma"] = {
1300735,
},
["Remover Ovos - Teste"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["Evocar Dádiva Iminente"] = {
1300756,
},
["Enviar Dádiva Iminente"] = {
1300757,
},
["Mojo Errático"] = {
1300767,
},
["Rondando a Presa"] = {
1300771,
1300772,
1300773,
1300774,
1300775,
1301510,
1301514,
1315341,
},
["A Ninhada Retorcida"] = {
1300776,
},
["Espiríleo Peçonhento"] = {
1300777,
},
["Horror Enrolado Índigo"] = {
1300778,
},
["Contórcia de Rubi"] = {
1300779,
},
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
},
["Dessangrado"] = {
1300794,
1300797,
},
["Superando obstáculos"] = {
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
["Golpe Maculado"] = {
1300803,
1303446,
},
["[DNT] Open Player Choice"] = {
1300826,
},
["Apagando Incenso"] = {
1300836,
},
["Posições de Espirais Espectrais - Teste"] = {
1300845,
},
["[DNT] Scenario Paused"] = {
1300852,
},
["[DNT] Offered Escape"] = {
1300854,
},
["Força Vital Corrompida"] = {
1300869,
1300871,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["Ritual da Presa"] = {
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
["Presa Potencializada"] = {
1300888,
1300892,
},
["Reconfigurando..."] = {
1300889,
},
["Peçonha Ritualística"] = {
1300894,
1300901,
},
["Força Vital Purificada"] = {
1300906,
1302857,
1302859,
1303134,
1303138,
1303148,
1314094,
1314095,
},
["Força Vital Consumida"] = {
1300907,
},
["Consumir Força Vital"] = {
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
["Indumentária: Induto da Fênix de Chamalvor"] = {
1300978,
},
["Torrente Sanguínea"] = {
1300980,
1300982,
1300985,
1300997,
1306821,
1308540,
},
["Coletar Ninho da Fênix de Chamalvor"] = {
1300983,
},
["Máscara da Arena"] = {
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
["Estouro Amolítico"] = {
1301049,
},
["[DNT] Reapply Splash!"] = {
1301055,
},
["Conquista - Toque da Morte"] = {
1301056,
},
["Bafo Pestilento"] = {
1301070,
},
["Evocar Peçonha de Cobra Sólida"] = {
1301072,
},
["Bafo da Ruína"] = {
1301074,
},
["[DNT]Death Tracking Aura"] = {
1301082,
},
["Marca de Rastreamento: Tiro Rápido"] = {
1301098,
},
["Indumentária: Vestimenta do Escolhido de Jan'alai"] = {
1301099,
},
["Indumentária: Equipamento de Batalha do Escolhido de Halazzi"] = {
1301100,
},
["Indumentária: Malha de Anéis do Escolhido de Akil'zon"] = {
1301101,
},
["Indumentária: Plastrão do Escolhido de Nalorakk"] = {
1301102,
},
["[DNT]Visual Periodic"] = {
1301103,
},
["[DNT]Missiles"] = {
1301105,
},
["Eclipse Octuplicado"] = {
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
["Uivo Estígio"] = {
1301110,
},
["Frenesi da Serpente"] = {
1301115,
},
["Presas Constritoras"] = {
1301117,
1301118,
1311588,
1311589,
1311611,
1311612,
1311613,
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
["Apoteose Profana"] = {
1301148,
1301210,
1301295,
1329236,
},
["Congregação Sedenta por Sangue"] = {
1301149,
1301151,
1308476,
1308478,
},
["Espinho Indômito"] = {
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
["Promotor da Taberna"] = {
1301172,
},
["[DNT] Capture Point Summon Stacks"] = {
1301173,
},
["Seta d'Água Peçonhenta"] = {
1301182,
},
["Escuridão Instável"] = {
1301184,
1301194,
},
["[DNT] Summon Spirit"] = {
1301186,
1301239,
},
["Exúvia Sombria"] = {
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
["Emissões Tóxicas"] = {
1301191,
1301193,
},
["Sacrifício Peçonhento"] = {
1301192,
1301631,
1301646,
1301652,
},
["Lodo Ardente"] = {
1301198,
},
["Mácula Profana"] = {
1301199,
1301202,
},
["Atenção, Atenção!"] = {
1301228,
},
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["Agonia de Sethraliss"] = {
1301240,
1301245,
1301253,
1301254,
1301256,
},
["Arsenal: Armamentos dos Loas"] = {
1301243,
},
["Escolhido da Luz"] = {
1301244,
1313959,
1313960,
1313961,
1313962,
},
["[DNT] Miniboss Totem Interact"] = {
1301246,
},
["Dádivas Corrosivas"] = {
1301266,
1304849,
1306440,
1310675,
1311162,
1311607,
},
["Membrana Pútrida"] = {
1301268,
1308275,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
