local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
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
["Setas protectoras"] = {
1285161,
},
["Setas detonantes"] = {
1285163,
},
["Nullify Guardian Attacks on Creature [DNT]"] = {
1285170,
},
["[DNT] Knife Visual"] = {
1285172,
},
["Castigo divino"] = {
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
["[DNT] Poison Orb Channeling"] = {
1285952,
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
["Presencia de Ula'tek"] = {
1285961,
1285965,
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
["Enviando raptor perdido a casa"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["Cazador de demonios inicial"] = {
1285383,
},
["Emisión inestable"] = {
1285388,
1285446,
},
["[DNT] Movement Test"] = {
1285391,
},
["Velo de domanaar"] = {
1285392,
1294419,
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
["Vientos cruzados furiosos"] = {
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
["Continuar"] = {
1285473,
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
1285493,
1285580,
1285581,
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
["Fuego virulento"] = {
1285508,
1285509,
},
["Añadir brote de palmera de Zuldazar"] = {
1285511,
},
["Añadir palmera de Zuldazar desarrollada"] = {
1285512,
},
["Añadir palmera de Zuldazar en desarrollo"] = {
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
["Explosión de esquife"] = {
1285966,
1297371,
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
["Tempestad inminente"] = {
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
["Recuperar forma"] = {
1285609,
1285611,
1315104,
1315106,
},
["Tajos venenosos"] = {
1285617,
1285618,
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
["Examinado"] = {
1285677,
},
["Ignición de voluta de almas"] = {
1285681,
1287301,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["Embozo negro"] = {
1285685,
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
["Medianoche perpetua"] = {
1285722,
1285723,
1287447,
},
["Punto de control"] = {
1285728,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["Vorágine aullante"] = {
1285732,
1285828,
1286215,
1287225,
1287243,
1287302,
1301549,
1309058,
},
["Añadir cesta de merienda auspiciosa"] = {
1285734,
},
["Añadir expositor de alimentos auspicioso"] = {
1285735,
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
["Cámara Pinomática"] = {
1285766,
},
["[DNT] Highlight Sprint"] = {
1285767,
},
["Cancelar cámara Pinomática"] = {
1285768,
},
["[DNT] Arcane Spark Periodic"] = {
1285793,
},
["Liberar a las bestias"] = {
1285794,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["[DO NOT USE]monk ring but 10 min"] = {
1285805,
},
["Limpieza de juguetes"] = {
1285809,
},
["[DNT][Not show]"] = {
1285822,
},
["[DNT]Summon 1 for ux test"] = {
1285826,
},
["Corriente de exterminio"] = {
1285827,
},
["Añadir olla tapada sin'dorei"] = {
1285829,
},
["Añadir olla abierta sin'dorei"] = {
1285830,
},
["Furia de sierpe"] = {
1285834,
1285836,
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
["Añadir tapa de olla sin'dorei"] = {
1285875,
},
["Añadir pilar clamasierpes"] = {
1285876,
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
["Búho combado de sha"] = {
1285897,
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
["Teletransporte a Quel'Danas"] = {
1285921,
},
["Iniciar a los titanes"] = {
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
["Invocaciones espectrales"] = {
1285971,
1286136,
},
["Invocar espectros"] = {
1285972,
1285973,
},
["Oleada cáustica"] = {
1285979,
1285985,
},
["Misiles de veneno"] = {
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
["Tormento cacofónico"] = {
1285986,
1292022,
},
["[DNT] Cosmetic - Shoot Bow and Set on Fire"] = {
1285993,
},
["Erupción de pilón"] = {
1286009,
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
1286104,
1286108,
1286122,
1286160,
1298000,
},
["Cambiar relación de aspecto"] = {
1286105,
},
["[DNT] Old dont use"] = {
1286107,
},
["Teletransporte a: Arena Lacravacua"] = {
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
["Recuerdos de Alleria"] = {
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
["Expulsión involuntaria"] = {
1286222,
},
["Control de entrada"] = {
1286228,
},
["Grilletes del Vacío"] = {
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
["Activador de detección fantasmal"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["Sorpresa de la caja de botín dorada de Landro"] = {
1286271,
},
["Persecución vengativa"] = {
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
["Colmillo de Sombras"] = {
1286308,
1286310,
1286324,
1286326,
1286330,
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
["Putreflor virulenta"] = {
1286316,
},
["Llevando el bastón de grilletes"] = {
1286317,
},
["Grilletes de contención"] = {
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
1286354,
1286355,
1291544,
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
1286377,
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
["Chispa del Vacío"] = {
1286408,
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
["Añadir bolsa de colmiampolla cosida"] = {
1286526,
},
["Añadir faltriquera de pielescama colmilludo"] = {
1286527,
},
["Indumentaria: Vestiduras de escamas oscuras de Azshara"] = {
1286531,
},
["Indumentaria: Vestiduras de escamahonda de Azshara"] = {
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
["Filtración del Vacío"] = {
1286571,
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
["Fardo de blasones de bruma de aventurero"] = {
1286592,
},
["Bolsa de blasones de bruma de campeón"] = {
1286602,
},
["Mochila de blasones de bruma de héroe"] = {
1286604,
},
["Faltriquera de blasones de bruma de veterano"] = {
1286605,
1296002,
},
["Águila de maleficios corrompida por el Vacío"] = {
1286606,
},
["Aguilucho marcado por el Vacío"] = {
1286610,
},
["Bolsa triunfante de blasones de bruma de campeón"] = {
1286611,
},
["Mochila de celebración de blasones de bruma de héroe"] = {
1286612,
},
["Cúmulo glorioso de blasones de bruma de mito"] = {
1286613,
},
["Bolsa venerable de blasones de bruma de veterano"] = {
1286614,
},
["[DNT] March of Time"] = {
1286615,
1286616,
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
["[DNT] Void Torch"] = {
1286633,
},
["Fondoncillo"] = {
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
["Poder prestado del narrador"] = {
1286661,
1286663,
},
["Fin de posesión"] = {
1286662,
1307883,
},
["Monedas ilusorias"] = {
1286664,
},
["[DNT] Ping Memory Amani"] = {
1286666,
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
["Infusión fantasmal"] = {
1286682,
1289373,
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
1286704,
1289603,
},
["Invocar burbuja del abismo"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["Red ponzoñosa"] = {
1286720,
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
["Ice Block {DNT}"] = {
1286787,
},
["Telaraña temblorosa"] = {
1286790,
1286794,
1286795,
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
["Senda del verdor floreciente"] = {
1286801,
},
["Senda del combatiente brutal"] = {
1286804,
},
["Senda del aspirante digno"] = {
1286807,
},
["Senda del contrabandista taimado"] = {
1286809,
},
["Senda de la evolución venenosa"] = {
1286812,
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
["Senda del templo sagrado"] = {
1286828,
},
["Marcar corcho de pesca - Desaparición"] = {
1286830,
},
["Senda del conquistador durmiente"] = {
1286831,
},
["Vapores necróticos"] = {
1286834,
1286835,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["Destino sepulcral"] = {
1286837,
1286840,
1297906,
1308330,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["Infestación gélida"] = {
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
["Serpientes de cadáveres explosivas"] = {
1286849,
},
["Ira de la encadenada"] = {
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
["Contorno de equipo"] = {
1286865,
},
["Carro de suministros amenazado"] = {
1286870,
},
["Impacto de veneno"] = {
1286875,
1286876,
1286878,
},
["La risa de Jaktu - Evento"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["Bomba de penumbra"] = {
1286895,
1286901,
1286902,
1310881,
1310882,
1310883,
},
["Buscador de huevo cosmético"] = {
1286903,
1287935,
1310510,
1320142,
1320143,
1320159,
1320161,
},
["Velo del Crepúsculo"] = {
1286912,
1290964,
1292572,
},
["Ocaso eterno"] = {
1286918,
1310752,
1312339,
1313534,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["Llamas ligadas al hielo"] = {
1286921,
1286922,
1294562,
},
["Retirada Hal'hadar"] = {
1286938,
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
1286987,
1286992,
1286997,
1287003,
1287177,
1294654,
1305959,
1305960,
1305962,
1305963,
1306120,
1312156,
},
["Cuerda de arpón - Carga de salto"] = {
1286995,
1293633,
},
["Quiste viscoso"] = {
1287008,
1287205,
1287460,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["Marea venenosa"] = {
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
1288554,
1289180,
1289182,
1289183,
1289184,
1289985,
1292899,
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
1287081,
},
["Protección extra"] = {
1287079,
},
["Muda vil"] = {
1287082,
1287086,
1287113,
1287172,
1287173,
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
["Cancelar Teletransporte a lugar seguro"] = {
1287093,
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
1292797,
1294018,
1294020,
},
["Hielo giratorio"] = {
1287148,
1292798,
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
["[DNT] Ping Amani at Battle Start"] = {
1287169,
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
1287224,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["Toxina contagiada"] = {
1287200,
1287222,
1287226,
1287227,
1287230,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["Tótem de veneno"] = {
1287207,
1287362,
},
["Marcado por ascuas"] = {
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
["Santuario de grilletes"] = {
1287269,
},
["Hoja colmillo de veneno"] = {
1287271,
},
["Extracción rechinante"] = {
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
["Hoja azote de víbora"] = {
1287295,
1287305,
},
["Acelerón venenoso"] = {
1287312,
1287314,
1287315,
1287316,
1287320,
},
["Desgarro de esencia"] = {
1287322,
1287426,
1287427,
1287434,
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
1287347,
1287351,
1306285,
},
["Manalino sobrecargado"] = {
1287339,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Bocadragón tocado por el Vacío"] = {
1287357,
},
["Lince corrompido por el Vacío"] = {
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
["Bocadragón bañado por el Vacío"] = {
1287374,
},
["Pollo tocado por el Vacío"] = {
1287376,
},
["Cría de lince tocada por el Vacío"] = {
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
["Dummy Spell"] = {
1287396,
},
["[DNT] Cancel Guardian Pup"] = {
1287399,
},
["Tremor"] = {
1287402,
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
["Explosión de máquina de ira"] = {
1287422,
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
["Intercambiador de calor"] = {
1287430,
1287440,
},
["Explosión principal de máquina de ira"] = {
1287431,
},
["Vacío quebrado"] = {
1287451,
1287452,
},
["Agarre de gancho de luz"] = {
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
["Aniquilación de alma"] = {
1287486,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["Mini Kruul"] = {
1287493,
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
["Retirada de mente colmena"] = {
1287531,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["Avance sepulcral"] = {
1287533,
1287558,
1288792,
},
["Furiostraza"] = {
1287534,
},
["Parásito envenenado"] = {
1287537,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["Indumentaria: Atuendo ornamentado de sire"] = {
1287542,
},
["Cosmético - Autodeflagración del Vacío"] = {
1287554,
},
["Runa de persistencia"] = {
1287555,
1287663,
1287665,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["Oleada de mugre"] = {
1287559,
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
1287576,
},
["Moco"] = {
1287569,
1287581,
},
["Anular posesión"] = {
1287572,
1287580,
},
["Embarrado"] = {
1287579,
},
["Palo de pantano con nudos"] = {
1287583,
},
["Descarga de barro"] = {
1287586,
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
["Retuertillo cáustico"] = {
1287592,
},
["Deslizador ictérico"] = {
1287593,
},
["Kapara pelonoche"] = {
1287594,
},
["Muerdeserpientes elegante"] = {
1287598,
},
["Rana croadora firme"] = {
1287599,
},
["Engendro maldito"] = {
1287600,
},
["Haz de barro"] = {
1287602,
1288361,
},
["Lagartito otoñal"] = {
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
["Lanza ritual perdida"] = {
1287611,
1287631,
1287703,
1288949,
},
["Telequinesis de piedra"] = {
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
["Propagación corrosiva"] = {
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
["Micosis"] = {
1287652,
1287654,
},
["Coloso desatado"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["Marca de acechaprofundidades"] = {
1287659,
},
["Demasiado enfadado para morir"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["Exhalación de muerte"] = {
1287670,
1287671,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["Sed de los loa"] = {
1287675,
1287676,
1287678,
1287682,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["Bocadragón acechaprofundidades"] = {
1287693,
},
["Generar nombre aleatorio"] = {
1287697,
1287698,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["Oleada aislada"] = {
1287702,
},
["[DNT]Paladins Door"] = {
1287710,
},
["Aliento purgante"] = {
1287711,
1287715,
1287716,
1287724,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["Borrado espiritual"] = {
1287722,
1300665,
},
["Aspecto de la serpiente"] = {
1287723,
1287732,
},
["Mandato del Vacío"] = {
1287725,
},
["Vendedor de vecindario"] = {
1287726,
1287729,
1287783,
1288307,
},
["Facultad 1"] = {
1287736,
},
["Tumba de tierra"] = {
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
["Amante de la diversión"] = {
1287755,
},
["Falla fluyente"] = {
1287761,
1287763,
1287764,
1287766,
},
["Juguete rústico"] = {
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
["Involutar"] = {
1287805,
1287806,
1287807,
1287811,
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
["Cría de dracohalcón rescatada"] = {
1287849,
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
["Alevín de rompementes imbuido de Vacío"] = {
1287856,
},
["Atracción intergaláctica"] = {
1287857,
1287858,
1287860,
1287862,
1287871,
1287887,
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
["Residuo de traslado"] = {
1287890,
1287891,
},
["Nova de traslado"] = {
1287892,
1287894,
1287933,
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
1287911,
1287912,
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
["Regalos del más allá"] = {
1287922,
1288221,
1288222,
1288223,
1288225,
1288226,
1288227,
1288230,
},
["Psicoquinesia"] = {
1287923,
1287925,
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
["Cáscara maligna"] = {
1287934,
1295360,
1297213,
1301504,
1305037,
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
["Desterrar Crepúsculo"] = {
1287974,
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
["Carga central"] = {
1288048,
},
["Trueno y relámpago"] = {
1288049,
1288074,
1288087,
1288092,
1288235,
1292518,
1314051,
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
["Descifrando espíritu"] = {
1288068,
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
1288207,
1290351,
},
["Abrir el camino"] = {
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
["Parón aéreo"] = {
1288217,
},
["Creaverrugas de Woldo"] = {
1288218,
},
["Pausa aérea"] = {
1288224,
},
["Miasma inestable"] = {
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
["Oscuridad pegajosa"] = {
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
["En conflicto"] = {
1288369,
},
["Marea fantasma"] = {
1288373,
},
["Llamada fantasmal"] = {
1288374,
},
["Llamada escalofriante"] = {
1288375,
},
["Interferencia fantasmal"] = {
1288376,
1288377,
},
["Capibara sinuosa"] = {
1288378,
},
["Capi"] = {
1288380,
},
["Cría de lince curiosa"] = {
1288381,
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
["Indumentaria: Tejido de pétalos soleado"] = {
1288433,
},
["Final Leg Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288436,
},
["Final Leg Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288437,
},
["Indumentaria: Tejido de pétalos escarlata"] = {
1288438,
},
["Final Leg Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288439,
},
["Final Leg Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288440,
},
["Indumentaria: Tejido de pétalos rosáceo"] = {
1288441,
},
["[DNT] Medium Event - PushLoot"] = {
1288442,
},
["Indumentaria: Tejido de pétalos azur"] = {
1288444,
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
["Diblimplosión mejorada"] = {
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
["Hueco"] = {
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
["Aniquilación de espíritu"] = {
1288719,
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
["Artefacto robado"] = {
1288723,
},
["[DNT] Ping Tank for Despawn"] = {
1288724,
},
["Añadir obelisco oscuro"] = {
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
["Añadir columpio de jardín sin'dorei"] = {
1288729,
},
["Añadir collar de jade venenoso"] = {
1288742,
},
["Añadir talismán de Ula'tek emplumado"] = {
1288743,
},
["Oscuridad turbulenta"] = {
1288744,
1288746,
1288748,
},
["Añadir relicario serpentino abierto"] = {
1288745,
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
["Carnada de fececillo"] = {
1288763,
},
["Cebo de plecoaleta"] = {
1288766,
},
["Carne de rayatinieblas"] = {
1288768,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["Monóculo presurizado"] = {
1288771,
},
["Ascualín"] = {
1288774,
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
["Ídolo de viento viperino"] = {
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
["Añadir obelisco Crepuscular"] = {
1288843,
},
["[DNT] Use Shield"] = {
1288863,
},
["Vientos tempestuosos"] = {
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
["Flor micelial"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["Granada de angustia"] = {
1288878,
1288881,
},
["Combinar astilla del Vacío galáctica"] = {
1288884,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["Matriz del Vacío galáctica"] = {
1288889,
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
["Snakeoid Brute Eating Animation [DNT]"] = {
1288940,
},
["Señor de los diablillos"] = {
1288945,
},
["Devastador vil"] = {
1288950,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["Activador de área de enrejado de sombra"] = {
1288960,
},
["Añadir nidada de Ula'tek"] = {
1288966,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["Formar llave"] = {
1289036,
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
["[DNT] Major Attack Completed Aura"] = {
1289083,
},
["Bendición malévola"] = {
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
["Indumentaria: Justiciero honrado"] = {
1289099,
},
["Indumentaria: Forajido de la Avanzada de Sangre"] = {
1289100,
},
["Indumentaria: Forajido de la Vigía del ocaso"] = {
1289101,
},
["Indumentaria: Justiciero de las Tierras Inhóspitas"] = {
1289104,
},
["Indumentaria: Forajido de medianoche"] = {
1289108,
},
["Flema de trueno"] = {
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
["Añadir huevo de Ula'tek"] = {
1289113,
},
["Añadir nidada de Ula'tek destruida"] = {
1289118,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["Estudiando partículas oscuras"] = {
1289146,
1289150,
},
["Don de Ula'tek"] = {
1289148,
1291581,
1299890,
1303477,
},
["Anim Replace - Stand -> Ready2HL"] = {
1289151,
},
["Añadir afijo de piedra angular: Guía de Lindormi"] = {
1289155,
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
["Desvelar portal"] = {
1289160,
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
["Eliminación de don"] = {
1289168,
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
["Contragolpe venenoso"] = {
1289181,
},
["[DNT]RP Attack Area Trigger"] = {
1289189,
},
["Diluvio cáustico"] = {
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
["Colmillo de Ula'tek"] = {
1289212,
1308794,
1308808,
},
["[DNT]Pira de fuego"] = {
1289219,
},
["Recompensa de guardián de la Luz"] = {
1289221,
},
["Volver a la Ciudad de Lunargenta"] = {
1289222,
},
["Golpe de hidra"] = {
1289223,
1289224,
},
["Erupción negra"] = {
1289225,
1289226,
1289231,
1289244,
1289254,
},
["Bendito por la tormenta"] = {
1289229,
1310311,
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
["Esencia corrosiva"] = {
1289258,
1289260,
1289265,
},
["[DNT] Void Creature Death"] = {
1289261,
},
["Herida envenenada"] = {
1289262,
},
["Hoja con punta envenenada"] = {
1289263,
},
["Cascada podrida"] = {
1289267,
1289268,
1289269,
1289270,
},
["Remanente de Hakkar"] = {
1289281,
},
["Veneno solidificado"] = {
1289282,
},
["Reliquia de Dambala"] = {
1289283,
},
["Efigie de Hethiss"] = {
1289284,
},
["Ídolo de Sseratus"] = {
1289285,
},
["Icono de Mot'amra"] = {
1289287,
},
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["Barrera venenosa"] = {
1289294,
},
["Estridador espantoso del sire"] = {
1289296,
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
["Título: Voluntario"] = {
1289351,
},
["Manifestar angustia"] = {
1289354,
},
["Título: Ciudadano Solidario"] = {
1289357,
},
["Añadir accesorio de hogar: Base de casa del árbol de jardín exuberante"] = {
1289358,
},
["Añadir accesorio de hogar: Puerta de casa del árbol de jardín exuberante"] = {
1289359,
1291538,
},
["Añadir accesorio de hogar: Tejado de casa del árbol de jardín exuberante"] = {
1289361,
1291539,
},
["Título: Pilar del Reino"] = {
1289362,
},
["Título: el Filántropo"] = {
1289363,
},
["Título: el Perpetuo"] = {
1289364,
},
["Título: Cúspide Mundial"] = {
1289365,
},
["Título: Joven Destacado de Azeroth"] = {
1289367,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
},
["Título: Modelo Atemporal"] = {
1289370,
},
["Título: Hermano Mayor"] = {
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
["Interrumpir lanzamiento"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["Agitación en lo profundo"] = {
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
["Renombre de lugar de ritual"] = {
1289514,
1292799,
1292800,
},
["Galardones de campo"] = {
1289516,
1298536,
1298537,
},
["Venom Sigil [DNT]"] = {
1289517,
1289542,
},
["Botín de los rituales"] = {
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
["[DNT] Jump Attack"] = {
1289559,
},
["Teletransporte espectral"] = {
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
["Tormenta persistente"] = {
1289589,
1293133,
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
["Añadir tentáculo venenoso"] = {
1289634,
},
["Añadir barricada de vilmarca rezumante"] = {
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
["Sujetando vasija de cera"] = {
1289663,
},
["Jardín"] = {
1289667,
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
["Atraer a la nada"] = {
1289700,
},
["[DNT] Empty Soul Spawn"] = {
1289701,
},
["Enviar a la nada"] = {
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
["Poción de sanación concentrada de Lunargenta"] = {
1289744,
1295247,
},
["Lustre líquido"] = {
1289745,
1295132,
},
["Panacea atrayente"] = {
1289746,
1295015,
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
["Teletransporte a: Altar de los Colmillos"] = {
1289772,
},
["Teletransporte a: Guarida de Nalorakk"] = {
1289773,
},
["Teletransporte a: Valle Cegador"] = {
1289776,
},
["Teletransporte a: Estanques de Vida Rubí"] = {
1289780,
},
["Rostro de batalla"] = {
1289789,
1293563,
},
["Amani Endeavor [DNT]"] = {
1289790,
},
["Establecer mapa de piedra angular: Altar de los Colmillos"] = {
1289791,
},
["Establecer mapa de piedra angular: El Frontal de la Muerte"] = {
1289792,
},
["Establecer mapa de piedra angular: Arena Lacravacua"] = {
1289793,
},
["Establecer mapa de piedra angular: Guarida de Nalorakk"] = {
1289794,
},
["Establecer mapa de piedra angular: El Valle Cegador"] = {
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
["Añadir escrito de reyes"] = {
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
["Pira hambrienta"] = {
1289855,
1294742,
1305399,
1305421,
1306666,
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
1289923,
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
1289981,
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
["Nidada de escamañublo"] = {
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
["Almas perdidas"] = {
1289978,
1290272,
1290310,
},
["Invocar escolta"] = {
1289982,
},
["Atrapaalmas"] = {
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
["Involutándose"] = {
1290001,
1290003,
1292315,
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
1290034,
1290179,
1290183,
},
["Con veneno"] = {
1290037,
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
["Misil de libertad espiritual"] = {
1290094,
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
1290110,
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
["Infusión de toxinas"] = {
1290198,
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
["Expulsión tóxica"] = {
1290224,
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
["Piel del Vacío"] = {
1290254,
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
["Añadir olla tauren purificada"] = {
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
["Añadir Antorcha de hierro del vigía"] = {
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
["Añadir olla terránea purificada"] = {
1290297,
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
["Veneno eterno"] = {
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
["Añadir casa del árbol de jardín exuberante"] = {
1290352,
},
["Colgante"] = {
1290353,
1290376,
},
["Almavolutada"] = {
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
1290391,
1290411,
1290461,
1290465,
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
["Sobrecargando portal"] = {
1290452,
},
["Cría venenosa"] = {
1290453,
1290456,
1290459,
1290521,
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
["Locura eterna"] = {
1290475,
1290486,
1290489,
1290494,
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
["Torrente cáustico"] = {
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
["Bendición de la llama"] = {
1290566,
},
["Doble mordedura"] = {
1290570,
1290571,
1299067,
1299068,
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
1290605,
1290632,
1290649,
1290658,
},
["Toque de carne putrefacta"] = {
1290606,
1290625,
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
["Esterilla para siestas"] = {
1290644,
},
["Ultracongelado"] = {
1290646,
},
["Medición de campo de invisibilidad"] = {
1290653,
},
["Burbujas de veneno"] = {
1290655,
1300742,
1300743,
1309887,
1309889,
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
1290672,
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
1294334,
1296021,
1296025,
},
["Núcleo de poder volátil"] = {
1290715,
1290718,
1290730,
},
["Desgarro espacial"] = {
1290720,
1290755,
1290756,
1290757,
1290979,
1293495,
1293496,
1324571,
},
["Comenzar misiones"] = {
1290739,
},
["Portal al Asalto Raudoescarcha"] = {
1290741,
},
["Sudario estigio"] = {
1290744,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["Explosión megatónica"] = {
1290751,
1290775,
1290777,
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
["[DNT] Void Creature Portal Pointer"] = {
1290781,
1290790,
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
1308838,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["Desvío Arcano"] = {
1290802,
1290806,
1290808,
},
["Cinta de fatalidad"] = {
1290804,
1290931,
1291063,
},
["Armonización espectral de Leona"] = {
1290807,
},
["Icor anillado"] = {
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
1290892,
1290894,
},
["Escarcha penetrante"] = {
1290934,
1295954,
1297952,
1310662,
},
["Onda de sifoide"] = {
1290935,
1290949,
},
["Bailar ante la mirada de todos"] = {
1290939,
1309902,
1309904,
},
["Eliminar aura de vuelta a casa de Plumatormenta"] = {
1290944,
},
["Indumentaria: Atuendo de dragón azur de Varian"] = {
1290952,
},
["Estandarte ilustre de campeón umbrío"] = {
1290957,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["Expulsión de tinta"] = {
1290962,
1291021,
1291022,
},
["Cosmetic - Arcane Teleport Out"] = {
1290970,
},
["Don de poder"] = {
1290972,
1290973,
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
["Gestación temblorosa"] = {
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
["Corpse Extender [DNT]"] = {
1291606,
1292033,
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
["Añadir cuenco verdeante auspicioso"] = {
1291006,
},
["Añadir león de piedra auspicioso"] = {
1291007,
},
["Recoger orquestrión de expiación resonante"] = {
1291008,
},
["Recoger trono de almas subyugadas"] = {
1291009,
},
["Añadir luciérnaga costera en un tarro"] = {
1291010,
},
["Añadir alfombra de lana cuadrada"] = {
1291011,
},
["Añadir piedra ritual de Ula'tek"] = {
1291012,
},
["Añadir pira venenosa"] = {
1291013,
},
["Añadir cuerdas impregnadas en veneno"] = {
1291014,
},
["Proyección de Decimus"] = {
1291025,
},
["Pergamino ren'dorei manifestado"] = {
1291032,
},
["Arnés de lince con cuerda"] = {
1291046,
},
["Abandonar cambio de forma"] = {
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
["Añadir pila de madera pequeña"] = {
1291114,
},
["Añadir caja de herramientas de madera vacía"] = {
1291115,
},
["Añadir cuenco de fruta de arco de Suramar"] = {
1291116,
},
["Añadir ópalo de Dornogal decorativo pequeño"] = {
1291117,
},
["Añadir ópalo de Dornogal decorativo"] = {
1291118,
},
["Añadir ópalo de Dornogal decorativo grande"] = {
1291119,
},
["Fixup [DNT]"] = {
1291122,
},
["Muñeco de interacción"] = {
1291131,
},
["Anillos tormentosos"] = {
1291132,
1291133,
1291134,
1292898,
1319391,
1319392,
1319393,
},
["Tesoro de investigación"] = {
1291155,
},
["Ritual profano"] = {
1291157,
1291267,
1291491,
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
1291174,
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
["Buscadora de arena"] = {
1291276,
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
["Panda primaveral"] = {
1291315,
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
["Vagapolilla parpadeo solar"] = {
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
["Invocación cataclísmica"] = {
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
["Aparición venenosa"] = {
1291397,
1291404,
1307764,
1308122,
1308123,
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
1292766,
1300504,
1300505,
1300506,
1300507,
1300511,
1300513,
},
["Inferno poderoso"] = {
1291457,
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
["Pisotón abisal"] = {
1291508,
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
["Añadir casa del árbol de flor primaveral"] = {
1291534,
},
["Añadir accesorio de hogar: Base de casa del árbol de flor primaveral"] = {
1291535,
},
["Añadir accesorio de hogar: Puerta de casa del árbol de flor primaveral"] = {
1291536,
},
["Añadir accesorio de hogar: Tejado de casa del árbol de flor primaveral"] = {
1291537,
},
["Rugido alfa"] = {
1291543,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["Bilis nociva"] = {
1291555,
1294984,
1295043,
1298880,
1298882,
1298884,
1311673,
},
["Plumaje volátil"] = {
1291559,
1291603,
1291604,
1291605,
1291610,
},
["Alma corrosiva"] = {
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
["Teletransporte al Bancal del Magister"] = {
1291578,
1312047,
},
["Fauces de ofidio"] = {
1291580,
1291657,
1303472,
},
["[DNT] Summon BBEG"] = {
1291582,
},
["Alteración corrosiva"] = {
1291585,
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
1300239,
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
1291636,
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
["Prole de hipogrifo combado de sha"] = {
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
["Desequilibrio y aturdimiento"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["Aleación odiosa"] = {
1291682,
},
["Piedra ritual de cazador"] = {
1291683,
1295897,
1297382,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["Ojo de culebra enroscada"] = {
1291687,
1297384,
1297385,
},
["Amolita pulida"] = {
1291690,
1296982,
1301037,
1301039,
},
["Colmillo adornado"] = {
1291691,
1296870,
1296881,
},
["Serpenteo a las armas"] = {
1291693,
},
["Encantar arma - Ritual del hash'ey"] = {
1291694,
},
["¡Libera la vela!"] = {
1291695,
},
["Línea temporal"] = {
1291696,
1291697,
},
["Llamada del señor de linaje"] = {
1291699,
1291703,
1291707,
1291708,
},
["Ecos sañosos"] = {
1291700,
1310762,
1310764,
},
["Ojo corrosivo"] = {
1291701,
},
["Escama corrosiva"] = {
1291702,
},
["Ala corrosiva"] = {
1291705,
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["Lanza de punta venenosa"] = {
1291716,
1291721,
},
["Asalto icariano"] = {
1291722,
1291765,
1291766,
1291774,
},
["Yugo viperino"] = {
1291723,
1291869,
1291878,
1291899,
1303471,
},
["Nube mefítica"] = {
1291724,
1292064,
1302009,
1302014,
1302015,
1303470,
},
["Mirada de gorgoneion"] = {
1291725,
1292117,
1302040,
1302873,
1303469,
1303487,
1303502,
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
["Escudo de radiación"] = {
1291772,
1291773,
1294857,
},
["Inundación venenosa"] = {
1291779,
1291780,
1292032,
},
["Minchi"] = {
1291781,
},
["Añadir escritorio flotante de los elfos del Vacío"] = {
1291783,
},
["Return to Location (DNT)"] = {
1291798,
},
["Añadir papiro rúnico"] = {
1291799,
},
["Añadir tintero del Vacío"] = {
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
["Campo de inducción"] = {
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
["Afección purulenta"] = {
1291865,
1292524,
},
["Tempestad corrupta"] = {
1291867,
1291868,
},
["Añadir vela de llama del Vacío"] = {
1291871,
},
["[DNT] Create Gear"] = {
1291874,
},
["Añadir escritorio de escriba de los elfos del Vacío"] = {
1291875,
},
["Recipiente ritual de volutador de almas"] = {
1291885,
1291894,
1307599,
},
["Detonación de espora"] = {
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
["Hebras pegajosas"] = {
1291911,
1292002,
1292004,
},
["Arrojar fango"] = {
1291914,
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
1311871,
},
["Haz nocivo"] = {
1291924,
},
["Tierra contaminada"] = {
1291925,
1291926,
1291927,
},
["Golpes constantes"] = {
1291929,
1291930,
},
["Infección por contacto"] = {
1291931,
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
1292001,
1292006,
},
["Veneno rezumante"] = {
1292007,
1292010,
1300603,
1300605,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["Descargas viles"] = {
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
["Corazón corrosivo"] = {
1292056,
},
["Poderío heroico"] = {
1292058,
},
["Eliminación de inventario"] = {
1292061,
},
["Núcleo hirviente de guardián"] = {
1292065,
},
["Cebo venenoso"] = {
1292067,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 1"] = {
1292075,
},
["Vial de limonada intrépida"] = {
1292077,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 2"] = {
1292078,
},
["Añadir colección de velas de kóbold"] = {
1292079,
},
["Añadir cristal del Exodar grande"] = {
1292080,
},
["Añadir farol de la Cervecería del Trueno"] = {
1292081,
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
["Cohete extremo de Aguasnegras"] = {
1292102,
},
["[DNT] Shrine Cosmetic"] = {
1292103,
},
["Lanzamiento de champiñón"] = {
1292104,
1292105,
1292147,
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
["Cola corrosiva"] = {
1292114,
},
["Tempestad del tormento"] = {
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
["Hekte corrosivo"] = {
1292153,
},
["Plumaje lítico"] = {
1292159,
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
["Olas cáusticas"] = {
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
["FX TEST - Wrath of the Shackled - DNT"] = {
1292212,
1292215,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["Tocado por el frío"] = {
1292217,
1293536,
1293538,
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
1293851,
},
["Grilletes de gravedad"] = {
1292225,
1293565,
1293567,
1293843,
},
["Sacrificio Arcano"] = {
1292227,
1295987,
},
["Pústula corrosiva"] = {
1292230,
},
["Vínculos cósmicos"] = {
1292232,
1294036,
1294037,
1294039,
1294040,
1294041,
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
1292247,
1292249,
1303468,
},
["Recoger orbe de ánima condensada"] = {
1292255,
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
1294610,
1294611,
1294643,
},
["Cuásar en espiral"] = {
1292273,
1294681,
1294750,
1294751,
},
["Vid espinosa"] = {
1292274,
1297708,
1297710,
1297711,
1297720,
},
["Lecho de primambreros"] = {
1292275,
1297754,
1297755,
1297756,
1297757,
1297800,
},
["Ascensor de veneno"] = {
1292276,
1292544,
},
["Equilibrio de esencia"] = {
1292277,
1297829,
1297831,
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
["Bolsa sin fondo de Gebbo"] = {
1292291,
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
["Green Rocket Mount [PH]"] = {
1292342,
},
["Cohete extremo de Pantoque"] = {
1292344,
},
["Pink Rocket Mount [PH]"] = {
1292345,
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
["Vagapolilla erupción solar"] = {
1292356,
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
1292764,
1294682,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 01 - Reward Rank 1 - Decor"] = {
1292393,
},
["Controlar un devorador"] = {
1292408,
},
["Espuma tóxica"] = {
1292427,
1292454,
1292457,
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
["Indumentaria: Munición de lanzador"] = {
1292477,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun"] = {
1292478,
},
["Lluvia fina"] = {
1292480,
1292481,
1292484,
1292485,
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
1297029,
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
["Rugido vengativo"] = {
1292507,
},
["Hélice del Vacío"] = {
1292509,
1292510,
1292511,
1292512,
},
["[DNT] Corpse Explosion - Countdown"] = {
1292513,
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
["Carrerilla marchitadora"] = {
1292534,
1292537,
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
["Flecha de ráfaga de arena"] = {
1292582,
1292585,
1292623,
},
["Interrupción de control mental"] = {
1292584,
},
["[DNT] Template - Studying"] = {
1292586,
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
1292666,
},
["[DNT] Heal Nearest Enemy - 2"] = {
1292667,
},
["Espíritu de Tok'jara"] = {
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
["Propulsión Arcana"] = {
1292703,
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
["Toxina salpicadora"] = {
1292755,
1292757,
1292767,
1292770,
1292772,
},
["Charco de toxinas"] = {
1292774,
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
["Cielo caído"] = {
1292809,
},
["Red enredadora"] = {
1292811,
1292817,
1293369,
1293454,
1293458,
},
["Ráfaga de hielo excavadora"] = {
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
["Concha antiveneno"] = {
1292822,
1292846,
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
["Esfera de aniquilación"] = {
1292829,
},
["[DNT] Rift Vortex - Effect Aura"] = {
1292830,
},
["Vórtice de falla"] = {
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
["Boleadoras equilibradas"] = {
1292841,
1293095,
1293417,
1293419,
},
["Toxina gélida"] = {
1292842,
1292843,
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
["Invocar alaespíritu"] = {
1292852,
},
["Colmillos de cristal"] = {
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
["Croluscos en enjambre"] = {
1292990,
},
["Arenas enjambradoras"] = {
1292992,
1292993,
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
1293322,
},
["Devorador bajo control"] = {
1293019,
},
["Carrera vil"] = {
1293021,
1293022,
1293023,
},
["Cadáver trampa"] = {
1293025,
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
1293048,
1296887,
1296895,
1296897,
1296899,
},
["Espíritu de rebelión"] = {
1293052,
1293053,
1293055,
},
["Bomba de aceleración"] = {
1293054,
1293056,
1293060,
1293094,
1293099,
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
["Llamada de la tormenta de la sierpe"] = {
1293131,
1310396,
1310402,
},
["Vial sanguino"] = {
1293135,
1293138,
},
["Mochila de blasones del alba de héroe ligada a la banda guerrera"] = {
1293136,
},
["Mochila de blasones del alba de campeón ligada a la banda guerrera"] = {
1293139,
1309602,
},
["Mochila de blasones del alba de veterano ligada a la banda guerrera"] = {
1293143,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["Baño venenoso"] = {
1293170,
},
["Alma - Fin/inicio de disolución"] = {
1293186,
},
["Orbes de fuego vil"] = {
1293187,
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
1298715,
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
1293214,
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
1293219,
1293220,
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
["Tromba devoradora"] = {
1293243,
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
1293289,
1293291,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Ping"] = {
1293246,
},
["[DNT] Ula'tek Wind Serpents"] = {
1293272,
},
["Emanación regenerativa"] = {
1293274,
1293280,
},
["[DNT] Candle Yank Warning"] = {
1293279,
},
["[DNT] Bonus Event Eligible Aura"] = {
1293290,
},
["Oscur'atath"] = {
1293301,
},
["Nudo de sierpes temblorosas"] = {
1293304,
},
["Aturullar mente"] = {
1293307,
1314082,
},
["Colmipiedra enrollada"] = {
1293311,
1295491,
},
["Veneno potenciador"] = {
1293316,
},
["Estandarte de guerra Amani ajado"] = {
1293326,
1295725,
1295770,
},
["Nieve rápida"] = {
1293335,
},
["Experimento abyecto"] = {
1293338,
1293339,
1293391,
1299685,
},
["Represalia inquieta"] = {
1293343,
},
["Contagio residual"] = {
1293344,
},
["Perforavacío"] = {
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
["Cauce de veneno"] = {
1293408,
},
["Override Display (DNT)"] = {
1293413,
},
["(DNT) Override"] = {
1293416,
},
["Ritual de evolución"] = {
1293420,
},
["[DNT] Evolution Ritual"] = {
1293428,
1316719,
1316721,
},
["¡Al timón!"] = {
1293430,
},
["Invocar a Tokka"] = {
1293431,
},
["Paso imposible"] = {
1293434,
1293452,
1319700,
},
["[DNT] Port to Cave"] = {
1293435,
1293436,
},
["Bola de Fuego corrupta"] = {
1293437,
},
["[DNT] Port to Transit Hub"] = {
1293438,
1293439,
},
["Conej'ath"] = {
1293456,
},
["Desgarro del verdugo"] = {
1293457,
},
["Abrir cámara"] = {
1293463,
},
["Regalo del más allá"] = {
1293468,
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
1293499,
1293503,
1293504,
},
["[DNT] Fused Vitality"] = {
1293502,
},
["Filo Arcano"] = {
1293508,
},
["Fractura mística"] = {
1293511,
},
["Tromba caótica"] = {
1293519,
1293520,
1293528,
1293529,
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
["Flagelo entrópico"] = {
1293550,
1293551,
},
["Oscuridad rebosante"] = {
1293564,
},
["[DNT] Spawn Event"] = {
1293570,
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
["[DNT] Murloc Wave Normal"] = {
1293626,
},
["[DNT] Murloc Wave World"] = {
1293678,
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
["[DNT] Test Sound Massive - Large Stone"] = {
1293739,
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
["Cuna venenosa"] = {
1293746,
},
["[DNT] Test Sound Massive - Medium Stone"] = {
1293747,
},
["[DNT] Test Sound Massive - Short Stone"] = {
1293748,
},
["Aluvión abyecto"] = {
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
["Reparar esquife"] = {
1293797,
},
["Toxina del Vacío"] = {
1293824,
1294983,
1295046,
},
["Golpe de sierpe"] = {
1293825,
1294982,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["Huevo envuelto de veneno"] = {
1293835,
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
["Ira languidecente"] = {
1293863,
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
["Crear emético de Dezi"] = {
1293933,
1293936,
},
["Agua purificadora de Shaja"] = {
1293937,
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
["Toxina experimental"] = {
1293983,
1293985,
1294197,
},
["[DNT] Candle Shutdown Ping"] = {
1293984,
},
["Furia de Ula'tek"] = {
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
["[DNT] Item Create"] = {
1294042,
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
1294059,
1294101,
1294123,
},
["Caja de botín de sha"] = {
1294060,
},
["[DNT] Sky is Falling - Delay"] = {
1294061,
},
["Arrebato espiritual"] = {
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
["Resguardo de veneno"] = {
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
["Baraat el Certero"] = {
1294103,
},
["Vástago del Nexo"] = {
1294114,
},
["Arañuelo cantaespina"] = {
1294115,
},
["Emetic Administered - Medic La'una Vomits [DNT]"] = {
1294118,
},
["Protocría esmeralda"] = {
1294125,
},
["Ardilla infectada"] = {
1294126,
},
["Conejo"] = {
1294130,
},
["Buccino rapana"] = {
1294131,
},
["Rata peliescarcha"] = {
1294132,
},
["Remolino diminuto"] = {
1294133,
},
["Ojo Arcano"] = {
1294137,
},
["[DNT] Brazier Aura 5 Count"] = {
1294139,
},
["Cangrejo emperador"] = {
1294141,
},
["[DNT] Brazier Aura 10 Count"] = {
1294142,
},
["Cachorro de Kun-Lai"] = {
1294162,
},
["Sobering Elixir 02 - Kill Credit to Player Only [DNT]"] = {
1294166,
},
["Elixir serenador"] = {
1294170,
},
["Alquimia olvidada"] = {
1294172,
},
["Eliminar telarañas"] = {
1294176,
},
["Gran salva de inmolación"] = {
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
["Quemadura de Gran salva de inmolación"] = {
1294205,
},
["Chispa de las mareas"] = {
1294209,
1305974,
},
["Sierpes voladoras"] = {
1294214,
1294215,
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
1294251,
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
["Confín oscuro"] = {
1294279,
1294282,
},
["Talismán de guía de almas"] = {
1294286,
1294287,
},
["Canalización cosmética de sanación"] = {
1294294,
},
["Bilis sanguina"] = {
1294296,
1294298,
1294304,
1294306,
1294318,
1294320,
1295951,
},
["Colocando reliquia"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["Mota de investigación del Omnium"] = {
1294322,
},
["Injerto de médula quiral"] = {
1294323,
1316938,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["Óculo buscapulsos"] = {
1294326,
1296971,
},
["Silbato óseo de ofidio"] = {
1294327,
1296883,
1296888,
1296890,
1306743,
1306744,
},
["Veneno desgarraespíritu"] = {
1294328,
1297051,
1297099,
1297103,
1297145,
},
["Efigie de fiel de Ula'tek"] = {
1294329,
},
["Transfusión toxiferoz"] = {
1294333,
1296737,
1296742,
},
["[DNT]Void Infusion"] = {
1294337,
},
["Bilis ennegrecida"] = {
1294346,
1294355,
1294359,
1294553,
1294555,
1295949,
},
["Añadir santuario de Akil'zon, loa de la victoria"] = {
1294349,
},
["Añadir plinto decorativo Amani"] = {
1294364,
},
["Añadir marcador de camino Amani"] = {
1294367,
},
["Añadir alfombra tejida de los trols de bosque"] = {
1294369,
},
["Añadir tablilla romántica tórrida"] = {
1294371,
},
["Añadir estaca de construcción Amani"] = {
1294373,
},
["Añadir cerca de trol de bosque"] = {
1294375,
},
["Añadir poste de cerca de trol de bosque"] = {
1294378,
},
["Añadir cuenco de ponche de médico brujo"] = {
1294388,
},
["Añadir santuario de Nalorakk, loa de la guerra"] = {
1294396,
},
["Añadir santuario de Jan'alai, loa del fuego"] = {
1294400,
},
["Añadir santuario de Halazzi, loa de la caza"] = {
1294403,
},
["Alternar puntuación"] = {
1294424,
},
["Salpicadura séptica"] = {
1294432,
1305637,
1305641,
1306129,
1306232,
1306235,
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
1300330,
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
1294521,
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
["Disparos paralizantes"] = {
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
["Cavitación de la realidad"] = {
1294612,
},
["Ula'tripas"] = {
1294614,
},
["Monstruosidad inefable"] = {
1294616,
},
["Ruina abrumadora"] = {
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
["Ola de veneno"] = {
1294637,
},
["Aniquilación inexorable"] = {
1294639,
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["Surcaestrellas de vaciomante"] = {
1294648,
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
["Ensamblaje nulo Forjabisal"] = {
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
["Víbora escamañublo"] = {
1294685,
1294686,
1294687,
1305907,
1306349,
1313154,
},
["Añadir sala de trofeos de Lunargenta"] = {
1294698,
},
["Añadir estudio pequeño de Lunargenta"] = {
1294699,
},
["Añadir armería de Lunargenta"] = {
1294700,
},
["Añadir estudio excelso de Lunargenta"] = {
1294701,
},
["Añadir gran salón de Ventormenta"] = {
1294702,
},
["Añadir sala de trofeos de Ventormenta"] = {
1294704,
},
["Añadir armería de Ventormenta"] = {
1294705,
},
["Añadir sala de reuniones de Bel'ameth"] = {
1294706,
},
["Añadir teatro de Bel'ameth"] = {
1294707,
},
["Añadir sala del templo de Bel'ameth"] = {
1294708,
},
["Añadir dormitorio resguardado de Bel'ameth"] = {
1294709,
},
["Añadir sala del consejo de Orgrimmar"] = {
1294712,
},
["Añadir teatro de Orgrimmar"] = {
1294713,
},
["Añadir foso de piedra de Orgrimmar"] = {
1294715,
},
["Añadir sala de trofeos de Orgrimmar"] = {
1294717,
},
["Añublo cadavérico"] = {
1294729,
1296439,
1296453,
1307939,
},
["Armada"] = {
1294731,
1294843,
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
1294744,
1294745,
1295275,
},
["Maldición de la herida"] = {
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
["Frenesí venenoso"] = {
1294762,
1294764,
},
["Águila ratonera de las Tierras Inhóspitas"] = {
1294767,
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
["Gas ponzoñoso"] = {
1294797,
},
["Esporas concentradas"] = {
1294801,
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
["Detonación profana"] = {
1294836,
},
["Burbuja de trampa de estasis"] = {
1294842,
},
["Colmillos corrosivos"] = {
1294845,
},
["Ecos angustiados"] = {
1294846,
},
["Invocar al mutagenitor amenazante"] = {
1294847,
},
["Garra gélida"] = {
1294850,
1294851,
1294852,
},
["Conjurar al mutagenitor amenazante"] = {
1294853,
},
["Provocación degradante"] = {
1294855,
1295117,
},
["Ola de choque galáctica"] = {
1294858,
1294951,
},
["Grito resonante"] = {
1294861,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["Mareas sin fin"] = {
1294867,
1294869,
1295086,
},
["Tierra marcada por la vileza"] = {
1294868,
1294870,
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
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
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
["Temple Collapse Cosmetic"] = {
1294899,
1294906,
1294919,
},
["Erradicador de infestaciones de Ruma"] = {
1294901,
1295253,
},
["Angustia Arcana"] = {
1294902,
},
["Lanzadores piroconcha"] = {
1294904,
1294908,
1295182,
},
["Destreza incomparable"] = {
1294905,
},
["Escombros en colapso"] = {
1294923,
},
["Forraje abundante"] = {
1294926,
1297381,
},
["Llama serpenteante"] = {
1294933,
1295395,
1295700,
},
["Contestación incomparable"] = {
1294935,
},
["Herida más profunda"] = {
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
["Caparazonazo"] = {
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
["Aniquilación de tortuga"] = {
1294962,
1294974,
},
["Extinción de alma"] = {
1294963,
1294981,
1295045,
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
["Efecto visual de Explosión de batería Arcana"] = {
1295018,
},
["Gran salva de azote del Vacío"] = {
1295019,
},
["Carga onerosa"] = {
1295024,
},
["Erupción estigia"] = {
1295025,
1295078,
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
["Vorágine virulenta"] = {
1295055,
1295072,
1295073,
1295076,
},
["Ritual anclado"] = {
1295056,
},
["Perspicacia de marea"] = {
1295057,
},
["Piedra marina de clamaolas"] = {
1295058,
},
["Cristal perturbado"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["Toxicidad creciente"] = {
1295077,
},
["Infección explosiva"] = {
1295082,
1295166,
1295173,
1295174,
1298815,
1299949,
},
["Infección succionadora"] = {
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
["Vuelo fúngico"] = {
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
["Babas concentradas"] = {
1295099,
1295107,
},
["[DNT] Halduron Shoots Bow - Missile"] = {
1295108,
},
["Descarga coagulada"] = {
1295113,
1295115,
},
["Antecámara Sur"] = {
1295118,
},
["Recuento"] = {
1295127,
},
["Restaurar esencia"] = {
1295134,
1295164,
},
["Escudo masivo"] = {
1295136,
},
["Añadir orbe de Azeroth preciado"] = {
1295137,
},
["Añadir orgullo de la Horda enmarcado"] = {
1295142,
},
["Añadir orgullo de la Alianza enmarcado"] = {
1295145,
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
["Controlando espíritus"] = {
1295177,
1295178,
1295180,
},
["Vial abyecto de veneno volátil"] = {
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
["Roca en colapso"] = {
1295202,
1295203,
1298313,
1298315,
},
["Armadura de tela"] = {
1295205,
},
["Ping Injured Soldiers [DNT]"] = {
1295206,
},
["Explosión cáustica"] = {
1295209,
},
["Añadir tumbona costera"] = {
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
["Colmillo de malicia umbría"] = {
1295219,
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
["Venda etérea"] = {
1295239,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["Vapor inyectado de escarcha"] = {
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
["Vapor de devoravacíos"] = {
1295256,
1295336,
1295575,
},
["Vapor de esporas fúngicas"] = {
1295262,
1295335,
},
["Receptáculo del despertar"] = {
1295263,
1297630,
1297631,
1297632,
1306060,
1313131,
},
["Neutralización venenosa"] = {
1295265,
},
["Vapor rompeataduras"] = {
1295266,
1295332,
1295536,
1295552,
},
["Añadir árbol frondoso tiki costero"] = {
1295280,
},
["Añadir cuenco de catarata costero"] = {
1295282,
},
["Añadir portilla de las zonas profundas costera"] = {
1295284,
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
1295337,
},
["Amplificador de ola de choque"] = {
1295296,
1295338,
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
["Resguardo de conchas de contramaestre"] = {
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
["Apretón de espora"] = {
1295372,
},
["Chirrido pestilente"] = {
1295388,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["Crúor séptico"] = {
1295396,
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
["Enjambre de engullidores torrencial"] = {
1295423,
},
["Estrella marina dorada"] = {
1295424,
1295425,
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
["Motor de engranajes Mk XII"] = {
1295443,
},
["Sangrevil resistente"] = {
1295444,
1295445,
},
["Veneno de kláxido"] = {
1295446,
},
["Aguijón de kláxido de escarcha"] = {
1295447,
},
["Presencia malévola"] = {
1295449,
1295450,
},
["Aplastamiento infernal"] = {
1295452,
1295453,
1295454,
1295455,
},
["Transportador del Solsticio de Verano"] = {
1295458,
1296289,
},
["Agitación galáctica"] = {
1295460,
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["Residuo galáctico"] = {
1295465,
},
["Teletransporte a Los Baldíos"] = {
1295466,
1297706,
},
["Catalizador del Vacío"] = {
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
["Jaula del Vacío"] = {
1295496,
1303942,
},
["Revestimiento de fango"] = {
1295513,
},
["Añadir parrilla costera"] = {
1295514,
},
["Añadir puesto del mercado tiki costero"] = {
1295516,
},
["Añadir silla acolchada costera"] = {
1295518,
},
["Añadir farol colgante costero"] = {
1295520,
},
["Añadir sombrilla de paja costera"] = {
1295522,
},
["Añadir tabla de surf pintada costera"] = {
1295524,
},
["Añadir tótem tiki de múrloc costero"] = {
1295526,
},
["Cornucopia Amani"] = {
1295534,
1296432,
},
["Chupasangre"] = {
1295537,
1295546,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["Rencor sanguino de Vashnik"] = {
1295553,
},
["Probar escudo de corazón"] = {
1295557,
},
["Set Safe Loc"] = {
1295562,
1303210,
},
["Raíz marchita desenterrada"] = {
1295573,
},
["Concentración de Ula'tek"] = {
1295582,
},
["Eco angustiado"] = {
1295585,
1295586,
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
["Ataque hendiente"] = {
1295601,
},
["Bombardeo de nébula"] = {
1295602,
1295642,
1295645,
1295646,
1295648,
1295652,
},
["Golpe serpenteante"] = {
1295610,
1295619,
1295635,
},
["Exploración del laberinto activada"] = {
1295616,
},
["Ferocidad de Sszorak"] = {
1295617,
1307356,
},
["Caída del ocaso"] = {
1295618,
1295624,
1295627,
},
["Cámaras del laberinto completadas"] = {
1295620,
},
["Perla de regocijo"] = {
1295623,
},
["Calidez 2"] = {
1295625,
},
["Ídolo del nexo aullante"] = {
1295643,
},
["Correteador aqir"] = {
1295644,
},
["Marca venenosa"] = {
1295647,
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
["Alatracador aqir"] = {
1295663,
},
["Colmillo oscuro"] = {
1295673,
},
["Veneno avieso"] = {
1295676,
1295679,
1295690,
1299185,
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
["Cabezazo agresivo"] = {
1295699,
},
["Charco nocivo"] = {
1295702,
},
["Gran entrada de Azta'rec"] = {
1295708,
},
["Adquirir información"] = {
1295709,
1301248,
},
["Punzada venenosa"] = {
1295710,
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
["Latigazo abisal"] = {
1295773,
1295781,
1295785,
},
["[DNT] Screen Effect - Titans"] = {
1295774,
},
["Antídoto sobrenatural"] = {
1295775,
1305846,
1305921,
},
["Cosecha de loa"] = {
1295776,
1296433,
},
["Festín de conocimiento"] = {
1295777,
1296434,
},
["Chuletas especiadas con veneno"] = {
1295783,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relic B: Spawn"] = {
1295786,
},
["Engendrar horrores"] = {
1295788,
1295789,
},
["Lanza de veneno"] = {
1295790,
1295799,
1295800,
},
["Ola de peste"] = {
1295796,
1295798,
1306875,
1312427,
},
["Don de uróboros"] = {
1295803,
},
["Impacto de lanza de veneno"] = {
1295804,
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
["Final pírrico"] = {
1295814,
},
["Asomarse a la Pesadilla"] = {
1295822,
},
["Facción de las tormentas"] = {
1295827,
},
["Esfera de experimentación"] = {
1295828,
},
["Parra de resorte elástica"] = {
1295830,
},
["Glándula infinita de Vexhul"] = {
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
["Gas somnífero"] = {
1295851,
1295877,
},
["Soltar parra de resorte"] = {
1295853,
},
["Fragmentos trituradores"] = {
1295854,
1295858,
1310616,
},
["Somnolencia de espora"] = {
1295855,
},
["Añadir glorieta tiki costera"] = {
1295867,
},
["Agarrando una parra de resorte"] = {
1295871,
},
["Añadir fosa de fuego costera"] = {
1295878,
},
["Ídolo de fatalidad de señor aojador"] = {
1295884,
},
["Fatalidad de señor aojador"] = {
1295885,
1307470,
},
["Salva de Pirofrío"] = {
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
1295922,
1305149,
1305857,
},
["Descarga prismática"] = {
1295923,
1295924,
1295939,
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
["Elemental de veneno"] = {
1295938,
},
["¡Descarga prismática!"] = {
1295942,
},
["12.1 Delves - DevouringHost01 - V04 - T1: Missile"] = {
1295943,
},
["Nube de toxinas"] = {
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
["Águila espectral presta"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["Disolución Arcana"] = {
1295988,
1295990,
1295994,
},
["Muere por mí"] = {
1295991,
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
1296008,
},
["Capibarrera"] = {
1296032,
},
["Quiero escuchar \"Legends of Azeroth"] = {
1296033,
1296060,
},
["Maldición de los aqir"] = {
1296034,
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
["Conducción imbuida"] = {
1296045,
1296052,
},
["Relámpago conductor"] = {
1296068,
},
["Armando detonador a distancia"] = {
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
1296088,
},
["Núcleo de Vacío averiado"] = {
1296087,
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
["Púa"] = {
1296120,
1296145,
1296146,
1296152,
1296153,
1296154,
1296156,
1296157,
1296159,
1296176,
1296177,
1296178,
1296179,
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
["Ilusión: Voluta de veneno"] = {
1296158,
},
["Activar los detonadores"] = {
1296194,
1297375,
},
["Heridas tóxicas"] = {
1296203,
},
["Transformación elegida"] = {
1296204,
},
["Orgullo de soldado"] = {
1296209,
},
["Embestida necrótica"] = {
1296213,
1296229,
1296230,
1296385,
1296387,
1296392,
1296436,
},
["Sssaqueando"] = {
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
["Rugido fétido"] = {
1296219,
},
["[DNT]Nature Cone RP Impact"] = {
1296224,
},
["Escalada incansable"] = {
1296227,
1296228,
},
["Resguardo de visión umbría"] = {
1296231,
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
["Invocar protocolo de cortafuegos Hal'hadar"] = {
1296292,
},
["(DNT) Showdowns"] = {
1296293,
},
["Protocolo de cortafuegos Hal'hadar"] = {
1296294,
1296750,
1296755,
},
["Vapuleo mefítico"] = {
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
["Garras cáusticas"] = {
1296310,
1297062,
1305891,
1305998,
},
["Libro de cuentos de Vínculo de las Sombras"] = {
1296315,
},
["Hoja guadaña"] = {
1296318,
1296366,
1296388,
},
["Pilón de sanación"] = {
1296319,
1297058,
},
["Veneno descamativo"] = {
1296335,
1296342,
1296343,
},
["Arrebato infestado"] = {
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
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - level 1"] = {
1296399,
},
["Aluvión ardiente"] = {
1296400,
1296401,
},
["[DNT]Cancel Cast Down Targeting Aura"] = {
1296406,
},
["Protección del Vacío"] = {
1296408,
},
["Babosa descamativa"] = {
1296413,
1296415,
1296440,
1299149,
},
["Plato de pez globo"] = {
1296418,
},
["Pinchos agridulces"] = {
1296419,
},
["Alma desenredada"] = {
1296420,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["Salpicadura ponzoñosa falsa"] = {
1296429,
},
["Destrucción de Kith'ix"] = {
1296435,
1296437,
1296438,
},
["Montón de maleficio"] = {
1296441,
1296444,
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
1296470,
1308082,
},
["[DNT] Kill Credit: Hatch Single Egg"] = {
1296464,
},
["[DNT] Ritual Pole Destroyed"] = {
1296465,
},
["Pegote de veneno neutralizado"] = {
1296471,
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
["Toxina misteriosa"] = {
1296486,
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
1296570,
1296587,
},
["Banco de trabajo de maestro de forja Amani"] = {
1296495,
},
["Lanza decorativa de maestro de forja Amani"] = {
1296496,
},
["Expositor de maestro de forja Amani"] = {
1296497,
},
["Máscara de maleficios sagaz"] = {
1296498,
},
["Máscara tiki furiosa"] = {
1296499,
},
["Pez de pozo del Vacío encantado"] = {
1296500,
},
["Ganchomóvil Amani enrollado"] = {
1296501,
},
["Barco en una botella de los Valiente"] = {
1296502,
},
["Lámpara de campo de eterluminiscencia"] = {
1296503,
},
["Abalorio de felino feroz"] = {
1296504,
},
["Mural \"Mirada maldita de Ula'tek\""] = {
1296505,
},
["Tablilla Amani cincelada"] = {
1296506,
},
["Toldo de piel de serpiente plano"] = {
1296509,
},
["Expositor de piel de serpiente estirado"] = {
1296510,
},
["Moby montado"] = {
1296511,
},
["Saco de dormir de la Hoja Crepuscular"] = {
1296512,
},
["Bolsa con cuerdas tortoliana"] = {
1296514,
},
["Embozo velado por la Luz"] = {
1296516,
},
["Resguardo atronador"] = {
1296518,
1296519,
},
["Magulladura congelada"] = {
1296520,
},
["Distrito residencial"] = {
1296528,
1319119,
1319120,
},
["Portal del Nexo"] = {
1296530,
},
["Añadir Meloditrón 6000"] = {
1296531,
},
["Aguas tormentosas"] = {
1296538,
1296540,
},
["Rayo de alivio"] = {
1296543,
},
["Desaparición de clones de huevos"] = {
1296547,
},
["Desvincular alma"] = {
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
["Ritmo sostenido"] = {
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
["Conjunto de clase de cazador Supervivencia 12.1 (4 piezas)"] = {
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
["Jabalí de flor de Luz sañoso"] = {
1296670,
1296672,
},
["Baluarte de capitán"] = {
1296671,
},
["[DNT] Stage 01 Summoner"] = {
1296678,
},
["Invocar succionador Arcano"] = {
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
["Fe en Ula'tek"] = {
1296714,
},
["Escoba de mechabruja otoñal"] = {
1296724,
},
["Trampas sangrientas"] = {
1296727,
},
["Caminamuerte cerúleo"] = {
1296731,
},
["Mutiladora afilada de madera de Luz"] = {
1296732,
},
["Mecatraje de amatista"] = {
1296734,
},
["Madera de Luz abrasadora"] = {
1296735,
},
["Negar poder"] = {
1296743,
1296745,
},
["¡Cuenta atrás!"] = {
1296744,
},
["[DNT] Stage 01 Summoner - 3. Override Name & Item Drop"] = {
1296746,
},
["Tanque triturador de gran fiabilidad"] = {
1296756,
},
["[DNT] Max Player Level"] = {
1296757,
},
["Tanque triturador verde rentable"] = {
1296758,
},
["Tanque triturador de alto rendimiento"] = {
1296759,
},
["Tanque triturador especulativo"] = {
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
["Canalizadora pulida de madera de Luz"] = {
1296874,
},
["Estallido de Luz abrasadora"] = {
1296876,
1296979,
},
["Protoveneno cambiante"] = {
1296878,
1296880,
1296882,
1297011,
},
["Avalancha de colmillos"] = {
1296884,
},
["Sombras etéreas"] = {
1296889,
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
["Golpes de las tormentas"] = {
1296912,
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
["Furia de los muertos"] = {
1296934,
},
["Controlador climático de los Canto Tormenta"] = {
1296939,
},
["Nublado"] = {
1296941,
},
["Flecha radiante"] = {
1296960,
1300187,
},
["Erupción de protoveneno"] = {
1296962,
1297052,
},
["Ruptura umbría"] = {
1296963,
},
["Fisura del Vacío"] = {
1296966,
1296967,
},
["ojo"] = {
1296968,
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
["Escoba de mechabruja musgosa"] = {
1296985,
},
["Escoba de mechabruja de luz de luna"] = {
1296986,
},
["Escoba de mechabruja escarlata"] = {
1296987,
},
["Escoba de mechabruja ruborizada"] = {
1296988,
},
["Escoba de mechabruja carmín"] = {
1296989,
},
["Égida distorsionada"] = {
1296997,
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
["Vapor sanador"] = {
1297050,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["Disipar Nova de traslación"] = {
1297059,
},
["Añadir aplique de volutador de almas"] = {
1297066,
},
["Añadir caldero de Ula'tek"] = {
1297069,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["Resguardo mejorado"] = {
1297073,
},
["Presa marchitadora"] = {
1297091,
},
["Retuertillo corrosivo"] = {
1297094,
},
["Colmillo de veneno volátil"] = {
1297098,
},
["Embate de gravedad"] = {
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
["Sierpe de veneno - Morada"] = {
1297216,
},
["Colmillo de veneno cáustico"] = {
1297217,
},
["Colmillo de veneno carmesí"] = {
1297220,
},
["Sierpe de veneno - Blanca"] = {
1297223,
},
["Colmillo de veneno aurífero"] = {
1297224,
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
["Veneno de Ula'tek"] = {
1297336,
},
["Ráfaga mística"] = {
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
["Barrido de alma"] = {
1297373,
},
["Grilletes de alma"] = {
1297379,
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
["Aplastaalmas de apofis"] = {
1297404,
},
["Cielosierpe primigenia"] = {
1297405,
},
["Atracador Malellama"] = {
1297407,
},
["Furia del cazapresas"] = {
1297408,
},
["[DNT] Midsummer Fire"] = {
1297409,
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
["Heladus Maximus"] = {
1297417,
},
["Silento"] = {
1297418,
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
["Engullidor torturado"] = {
1297427,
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
["Protección estelar"] = {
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
["Imbuir de Vacío"] = {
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
["Bofetón de agua"] = {
1297602,
},
["Santuario de abundancia"] = {
1297609,
1297610,
},
["Fallecimiento retrasado"] = {
1297618,
},
["Filo envenenado"] = {
1297620,
},
["De un disparo"] = {
1297621,
},
["Paliza ponzoñosa"] = {
1297622,
1298894,
},
["Entretejer alma"] = {
1297633,
1303916,
1309624,
},
["Gema de alma ennegrecida"] = {
1297635,
},
["DU5TY"] = {
1297638,
1297641,
1297642,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["Entendido en escaleras"] = {
1297643,
},
["4ND4N D-00"] = {
1297647,
},
["Zona de Fuego"] = {
1297649,
},
["Propagando llamas"] = {
1297650,
1314061,
},
["Ritual del hash'ey"] = {
1297651,
1297652,
1297654,
},
["Ritual de Jan'alai"] = {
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
["Ritual de Halazzi"] = {
1297663,
},
["Ritual de Akil'zon"] = {
1297664,
},
["Ritual de Nalorakk"] = {
1297665,
},
["Vileza ardiente"] = {
1297667,
},
["[DNT]Mirror Image Despawn Visual - ML"] = {
1297668,
},
["Poder castigador"] = {
1297676,
},
["Peridoto Amani opalescente"] = {
1297679,
},
["Lapislázuli Amani penetrante"] = {
1297680,
},
["Granate Amani rugidor"] = {
1297681,
},
["[DNT]Cosmetic Fel Explosion"] = {
1297687,
1297688,
},
["Bombardeo de fuego vil"] = {
1297693,
1297694,
1297695,
},
["Brisa sanadora"] = {
1297696,
},
["Suministros podridos"] = {
1297698,
1297699,
},
["Guardaprismas de cazapresas"] = {
1297702,
},
["Rompefallas de cazapresas"] = {
1297704,
},
["Vinculajoyas de miasma"] = {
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
["Sombras encubridoras"] = {
1297724,
1298968,
},
["Destino magnificado"] = {
1297728,
},
["[DNT] Vibes Control"] = {
1297736,
},
["Imágenes Arcanas"] = {
1297741,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Surface Aura"] = {
1297747,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, D"] = {
1297750,
},
["Corazón voraz de Ula'tek"] = {
1297760,
1297761,
},
["Rabia bestial"] = {
1297763,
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
["Caldera viviente Aterracorazón"] = {
1297808,
},
["Forma extraña de Dundun"] = {
1297815,
1297821,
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
["Fuente de ira venenosa"] = {
1297908,
1297911,
},
["Hemorragia mortal"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["Apetitoso"] = {
1297936,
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
["Veneno corazón de escarcha"] = {
1298011,
1298137,
1305912,
1305914,
},
["Añadir piña ardiente de Zul'Aman"] = {
1298012,
},
["Añadir brote de palmera de pantano de Zul'Aman"] = {
1298014,
},
["Añadir pangorraíz acechante de Zul'Aman"] = {
1298016,
},
["Zatha'tek, Aliento de Corrupción"] = {
1298023,
},
["Añadir nidada de huevos de linaje nutrida"] = {
1298034,
},
["Añadir montón de huevos de linaje nutridos"] = {
1298036,
},
["Añadir huevos de linaje nutridos"] = {
1298038,
},
["Añadir nidada de huevos de linaje durmiente"] = {
1298040,
},
["Añadir huevo de linaje durmiente"] = {
1298042,
},
["Añadir montón de huevos de linaje durmiente"] = {
1298048,
},
["Toxina de esporas fantasmal"] = {
1298052,
1298149,
1305920,
1305924,
},
["Invocar Profundibot 8002"] = {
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
["Jan'thrazet, el Colmillo del Alma"] = {
1298085,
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
["Buscadores pútridos"] = {
1298097,
1298102,
1298104,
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
1313303,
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
["Espiral de Escarcha"] = {
1298250,
1298251,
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
["Leer tablilla Amani"] = {
1298382,
1303897,
},
["Toxina corrupta"] = {
1298395,
1298795,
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
1298433,
},
["Roc pintado del Festival del Sol"] = {
1298439,
},
["Indumentaria: Tótems de llamas del Festival del Sol"] = {
1298441,
},
["Erupción de mojo"] = {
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
["Terreno mancillado"] = {
1298457,
1298460,
1298462,
1298466,
1298591,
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
["Añadir simulacro del Omnium del Caminante del Sol"] = {
1298527,
},
["[DNT] Beach Bird Spin"] = {
1298530,
},
["[DNT] Generic Timer (10 sec)"] = {
1298532,
},
["Botín poco común"] = {
1298538,
1298540,
1298542,
},
["Jefe de mundo"] = {
1298539,
1298541,
},
["Objetos saqueados"] = {
1298543,
},
["[DNT] Quest Complete: Treasure"] = {
1298545,
},
["Cólera de Nalorakk"] = {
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
1298609,
1298610,
1302038,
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
["Emético de Dezi"] = {
1298659,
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
["Congelamiento digestivo"] = {
1298763,
1298764,
},
["Liberación funesta"] = {
1298779,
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
["Reposicionamiento de colas de tanque"] = {
1298804,
},
["Aplastaalmas corroído"] = {
1298808,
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
1298860,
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
["Prueba de maestría"] = {
1298902,
},
["Prueba de robustez"] = {
1298903,
},
["[DNT] Delete Item"] = {
1298918,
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
["Estante de trofeos de cazapresas"] = {
1299034,
},
["\"Déjamelo a mí\" de leyenda: Azta'rec"] = {
1299041,
1299681,
},
["Baluarte de Ula'tek"] = {
1299043,
},
["Añadir Pepe"] = {
1299046,
},
["Sacudida mortal"] = {
1299053,
1299080,
},
["Chorro en arco"] = {
1299073,
1299074,
},
["Impacto caótico"] = {
1299077,
1299078,
1299079,
1315287,
},
["Puño Arcano"] = {
1299087,
},
["Colmillo de veneno vibrante"] = {
1299089,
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
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["Añadir cuadra otoñal de Páramos de Poniente"] = {
1299150,
},
["Añadir cuadra primaveral de Páramos de Poniente"] = {
1299151,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["Veneno sincronizado"] = {
1299154,
1299155,
1299189,
1299998,
1299999,
},
["Objetivo de llama purificadora"] = {
1299183,
1299198,
1299229,
1299231,
},
["Latigazo de tósigo"] = {
1299188,
},
["Mente fragmentada"] = {
1299190,
1299191,
1299192,
},
["¡Mata por mí!"] = {
1299193,
1299217,
},
["Embate de cascabel"] = {
1299206,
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
["Tifón furibundo"] = {
1299234,
1299240,
1299244,
},
["Presencia indomable"] = {
1299251,
1299252,
},
["[DNT] Abundance - Impact Only"] = {
1299253,
},
["Abundancia: misil de retorno"] = {
1299254,
},
["Snek'zali"] = {
1299255,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["Añadir cocina de Ventormenta"] = {
1299265,
},
["Guillotina funesta"] = {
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
["Ejecución lúgubre"] = {
1299301,
},
["Visual de Q2"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["Acribillamiento Arcano"] = {
1299307,
1299308,
1299309,
1299310,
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
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor/Gauntlet: Firenado"] = {
1299324,
},
["Colocar pelota"] = {
1299336,
},
["Patear pelota"] = {
1299338,
},
["Tabardo de la Alianza temporal"] = {
1299384,
},
["Tabardo de la Horda temporal"] = {
1299385,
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
["Susurro de la muerte"] = {
1299401,
},
["Tajo de la cobra"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["Añadir antorcha de rotación de Griftah"] = {
1299420,
},
["Añadir plataforma de transporte velada por la Luz"] = {
1299424,
},
["Añadir estandarte de guerra de soldado luminoso"] = {
1299426,
},
["Añadir barricada dorada de defensor luminoso"] = {
1299429,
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
["Efluvio corrosivo"] = {
1299462,
1299463,
1303373,
},
["Angustia necrótica"] = {
1299466,
1299467,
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
1299498,
},
["Simulacro del Omnium del Caminante del Sol"] = {
1299503,
1300727,
},
["Arsenal: armamento forjado por la Luz"] = {
1299505,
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
1299513,
1299514,
},
["Baliza de regreso velada por la Luz"] = {
1299515,
1299516,
1299517,
1300188,
1300189,
},
["Lector de runas velado por la Luz"] = {
1299518,
},
["Matriz de rastreo de tecnomántico"] = {
1299519,
},
["Esencia de Jan'alai"] = {
1299523,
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
["Armadura de hielo"] = {
1299546,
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
["Asalto de distorsión"] = {
1299567,
1299568,
},
["Derroche vital"] = {
1299572,
},
["Tierra y aguas malditas"] = {
1299580,
},
["Golpes de fase"] = {
1299593,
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
1299617,
1299618,
1299619,
},
["Añadir consola forjada por la Luz de gran artificiero"] = {
1299662,
},
["Añadir rompedor de asedio forjado por la Luz sin poder"] = {
1299665,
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
["Añadir vela de adoración Amani"] = {
1299718,
},
["Añadir velas de ritual Amani"] = {
1299720,
},
["Simulador de descifrado de datos"] = {
1299723,
},
["Aullido de guerra"] = {
1299744,
},
["Ola de sanación superior"] = {
1299745,
},
["Latigazo espiritual"] = {
1299749,
},
["Maldición de los Volutadores de Almas"] = {
1299750,
1300238,
1303159,
1310021,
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
["Ruptura de veneno"] = {
1299838,
},
["[DNT] Fireball Puddle Impact, Small"] = {
1299857,
},
["Vórtice de chispas"] = {
1299860,
1310690,
},
["[DNT] Water Splash"] = {
1299864,
},
["[DNT] Player Wave Tracker Hack"] = {
1299868,
},
["Veneno tortoliano"] = {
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
["Chorro de veneno"] = {
1299902,
1300044,
1300107,
1300147,
1310680,
1310683,
1315829,
},
["Erupción de la nada"] = {
1299905,
1299913,
},
["Ilusión: Lirio solar estival"] = {
1299923,
},
["Secretos viles: Especialización Devorador elegida"] = {
1299931,
},
["Acometida de castigo"] = {
1299940,
1300326,
},
["Diluvio tóxico"] = {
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
["Colmilloceleste de topacio"] = {
1299961,
},
["Colmilloceleste de lomo violáceo"] = {
1299963,
},
["Colmilloceleste esmeralda"] = {
1299965,
},
["Bofetón de tósigo"] = {
1299966,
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
["Palabra de poder: escudo (Visión ambulante)"] = {
1300008,
},
["Escudo del Vacío (Visión ambulante)"] = {
1300009,
},
["Bebida alcohólica sin alcohol"] = {
1300021,
},
["Bilis reptante"] = {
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
["Invocar a Gal'fon"] = {
1300041,
},
["Bajo la protección de Gal'fon"] = {
1300042,
1300159,
},
["Añadir barricada de Maruukai ancha"] = {
1300051,
},
["Invocar a Let'aka"] = {
1300056,
},
["Reconfortado por la presencia de Let'aka"] = {
1300057,
1300160,
},
["Pergamino de aliento profundo"] = {
1300058,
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
["Pergamino de pez vela"] = {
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
["Argucia de depredador"] = {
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
["Prueba de mantener invocación"] = {
1300113,
},
["Maintain Summon Test 2. Summoning"] = {
1300115,
},
["Ráfaga arremolinada"] = {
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
["Fatalidad de eclosión"] = {
1300146,
1300194,
1300195,
1300201,
1306862,
},
["Pegote ponzoñoso"] = {
1300150,
},
["Pisotón rezumante"] = {
1300162,
1300166,
1300167,
1304836,
1304838,
1304839,
},
["Revestimiento de babas"] = {
1300169,
},
["Runa vantus: Pudrelodo"] = {
1300173,
1300174,
},
["[DNT]Area Trigger visual"] = {
1300190,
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
["Poder voraz"] = {
1300250,
},
["Floración oscura"] = {
1300259,
1300260,
1300261,
1300262,
},
["Feromonas de escalamidad"] = {
1300264,
1300265,
},
["Añadir barricada de Maruukai"] = {
1300266,
},
["Añadir barricada de Maruukai escalonada"] = {
1300268,
},
["Añadir pelota favorita de bakar"] = {
1300270,
},
["Añadir mesa de madera de Maruukai"] = {
1300272,
},
["Añadir mesa de festín de Maruukai"] = {
1300274,
},
["Añadir estufa de chef de Maruukai"] = {
1300277,
},
["Añadir alfombra para siestas de bakar"] = {
1300279,
},
["Añadir alfombra ornamental de khanam"] = {
1300281,
},
["Añadir alfombra ornamental de khanam grande"] = {
1300283,
},
["Añadir cesta de almacenamiento de Maruukai"] = {
1300285,
},
["Añadir cesta de almacenamiento de Maruukai abierta"] = {
1300287,
},
["Añadir tentempié de bakar"] = {
1300289,
},
["Añadir cena de bakar"] = {
1300291,
},
["Añadir bandeja de comida y agua para mascotas"] = {
1300293,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["Cáscara de escalamidad"] = {
1300310,
1300312,
1300314,
1305049,
},
["Soltar huevo grande"] = {
1300324,
1300444,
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
["[DNT] Vine Grip Knockback"] = {
1300367,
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
1300483,
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["Huevos de escalamidad"] = {
1300489,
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
["Pergamino de recuerdo salado"] = {
1300536,
1300538,
1300540,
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
["Tromba rezumante"] = {
1300596,
1300601,
},
["[DNT] Grant Feather"] = {
1300600,
},
["[DNT] Q01 Ch03 - Step 01 Credit"] = {
1300607,
},
["Involutado"] = {
1300612,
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
["Edicto implacable"] = {
1300662,
},
["Cólera de Jan'alai"] = {
1300672,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["Mugre de maleficio"] = {
1300677,
1300684,
1300695,
1302154,
},
["Sacudida tóxica"] = {
1300679,
1300682,
},
["Escudo vengativo"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["Constrictor de almas"] = {
1300685,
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
1300714,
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
["Llamada de la sierpe"] = {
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
["Invocar bendición amenazante"] = {
1300756,
},
["Marcar bendición amenazante"] = {
1300757,
},
["Mojo errático"] = {
1300767,
},
["Rondar a la presa"] = {
1300771,
1300772,
1300773,
1300774,
1300775,
1301510,
1301514,
},
["La prole retorcida"] = {
1300776,
},
["Víbora venenosa"] = {
1300777,
},
["Horror serpenteante índigo"] = {
1300778,
},
["Retuerto de rubí"] = {
1300779,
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
1300871,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["Ritual del colmillo"] = {
1300872,
1300881,
1300885,
1300886,
1301063,
},
["[DNT] Open Portal"] = {
1300874,
},
["Ritual del Colmillo"] = {
1300876,
},
["[DNT] Remove Escape Aura from Self"] = {
1300878,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Snake"] = {
1300880,
},
["Colmillo potenciado"] = {
1300888,
1300892,
},
["Reconfigurando..."] = {
1300889,
},
["Veneno ritual"] = {
1300894,
1300901,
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
["Fuerza vital consumida"] = {
1300907,
},
["Consumir fuerza vital"] = {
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
["Indumentaria: Atuendo del fénix albafuego"] = {
1300978,
},
["Torrente sanguino"] = {
1300980,
1300982,
1300985,
1300997,
1306821,
1308540,
},
["Recoger posadero del fénix albafuego"] = {
1300983,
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
["Ráfaga de amolita"] = {
1301049,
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
["Aliento de ruina"] = {
1301074,
},
["[DNT]Death Tracking Aura"] = {
1301082,
},
["Marca del observador: Fuego rápido"] = {
1301098,
},
["Indumentaria: Vestimentas de elegido de Jan'alai"] = {
1301099,
},
["Indumentaria: Equipo de batalla de elegido de Halazzi"] = {
1301100,
},
["Indumentaria: Malla de anillas de elegido de Akil'zon"] = {
1301101,
},
["Indumentaria: Placa de guerra de elegido de Nalorakk"] = {
1301102,
},
["[DNT]Visual Periodic"] = {
1301103,
},
["[DNT]Missiles"] = {
1301105,
},
["Eclipse óctuple"] = {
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
["Aullido estigio"] = {
1301110,
},
["Frenesí de sierpe"] = {
1301115,
},
["Colmillos anhelantes"] = {
1301117,
1301118,
1311588,
1311589,
1311611,
1311612,
1311613,
},
["Destruyendo..."] = {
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
["Apoteosis profana"] = {
1301148,
1301210,
1301295,
1329236,
},
["Congregación sedienta de sangre"] = {
1301149,
1301151,
1308476,
1308478,
},
["Espina rampante"] = {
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
["Promotor de tabernas"] = {
1301172,
},
["[DNT] Capture Point Summon Stacks"] = {
1301173,
},
["Descarga acuática venenosa"] = {
1301182,
},
["Oscuridad inestable"] = {
1301184,
1301194,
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
1301193,
},
["Sacrificio venenoso"] = {
1301192,
1301631,
1301646,
1301652,
},
["Mácula profanadora"] = {
1301199,
1301202,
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
1301240,
1301245,
1301253,
1301254,
1301256,
},
["Arsenal: armamentos de los loa"] = {
1301243,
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
["Membrana pútrida"] = {
1301268,
1308275,
},
["Códice corrosivo"] = {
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
["Garras manchadas de sangre"] = {
1301286,
},
["Espíritu de Jan'alai"] = {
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
["Serpientes"] = {
1301312,
1301368,
1301369,
1301370,
1301372,
1304263,
1304265,
1304266,
},
["Abrazo del rey"] = {
1301314,
1301356,
1301357,
1301358,
1301359,
},
["Príncipe inseélico"] = {
1301316,
1301352,
1313396,
},
["Devoraluz"] = {
1301317,
1301333,
1301334,
1301336,
},
["Acechadores nocturnos"] = {
1301318,
},
["Acechador nocturno"] = {
1301319,
1301381,
},
["Enjambrista corrupto"] = {
1301331,
},
["Jaula de fuego"] = {
1301332,
1301349,
1301371,
},
["Llamar morador arbóreo"] = {
1301337,
1301338,
1301339,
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
["[DNT] Cheat Death"] = {
1301382,
},
["Alafilada aqir"] = {
1301393,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["Extirpar maldición"] = {
1301408,
1301412,
},
["Cercenahuesos"] = {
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
["Patata caliente"] = {
1301477,
},
["Depósitos malditos"] = {
1301480,
},
["Espíritus arremolinados"] = {
1301485,
1301487,
},
["Plata brillante maldita"] = {
1301486,
},
["Ídolo de Ula'tek"] = {
1301489,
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
1301497,
1301498,
1301499,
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
["Descarga de veneno acumulado"] = {
1301564,
1301595,
1302140,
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
["Añadir nido de ave acogedor"] = {
1301617,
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
["Añadir incubadora de dracohalcones de Lunargenta"] = {
1301691,
},
["Añadir jaula de mascota de los Páramos de Poniente"] = {
1301698,
},
["Añadir jaula de mascota del Cruce"] = {
1301700,
},
["Añadir jaula de mascota rudimentaria"] = {
1301704,
},
["Añadir acuario de colección de Breanni"] = {
1301723,
},
["Añadir nenúfar de flor de Luz acogedor"] = {
1301725,
},
["Añadir pedestal de compañero leal"] = {
1301730,
},
["Palabra bendita"] = {
1301732,
1301739,
},
["Aeroojos"] = {
1301740,
},
["Prevención de aturdimiento por ataque automático"] = {
1301772,
},
["Cenizas umbrías"] = {
1301775,
},
["Plataforma C destruida"] = {
1301795,
1311126,
},
["Plataforma B destruida"] = {
1301796,
1311124,
},
["Plataforma D destruida"] = {
1301797,
1311127,
},
["Plataforma E destruida"] = {
1301798,
1311129,
},
["Estallido de ácido"] = {
1301800,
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
["Alazarza ululante"] = {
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
["Cola líquida"] = {
1301829,
},
["Salva de descargas de Luz"] = {
1301834,
},
["Fin de ofidio"] = {
1301835,
},
["Rugido del campeón"] = {
1301848,
},
["Aprender libro"] = {
1301850,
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
["Familiar embrujador"] = {
1301935,
},
["[DNT] Grant Corruption Reward - Hack"] = {
1301936,
},
["Añadir urna de pielescama envuelta"] = {
1301939,
},
["Añadir urna vilmarca agrietada"] = {
1301942,
},
["Añadir urna de colmiampolla encantada"] = {
1301944,
},
["Exit Object - Return to Ghost Vehicle [DNT]"] = {
1301960,
},
["Veneno de Colmillo Presto"] = {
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
["Veneno de Colmillo Iracundo"] = {
1301984,
},
["[DND] Pet Mount"] = {
1301992,
1302002,
},
["Veneno abrumador"] = {
1301995,
},
["Añadir expositor de armas vilmarca"] = {
1302004,
},
["Familiar del archimago"] = {
1302008,
},
["[DNT] Mephitic Cloud"] = {
1302016,
},
["Abstinencia del veneno"] = {
1302018,
1302078,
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
["Presa espiritual"] = {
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
["Pateando..."] = {
1302080,
},
["Espíritu errabundo"] = {
1302081,
},
["Miauxxramas"] = {
1302084,
},
["Miau'Thuzad"] = {
1302088,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["Miaukahen"] = {
1302094,
},
["Miaubisath"] = {
1302095,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["¡Croac!"] = {
1302099,
},
["Añadir relicario serpentino sellado"] = {
1302103,
},
["|cnIQ4:Núcleo de Vacío nebuloso|h|R"] = {
1302116,
},
["Reacción visceral"] = {
1302117,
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
["Maleficio latente"] = {
1302152,
1302153,
1311964,
1311979,
1311980,
1311981,
1311982,
},
["Se hash'ey camino al andar"] = {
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
["Agarrando..."] = {
1302187,
},
["12.1 Delves - Ethereals02 - V04 - Ula'tek Poison Pool, Summoned, Electrified: Spawn [FX]"] = {
1302188,
},
["Vela hechizada"] = {
1302216,
},
["Bálsamo de moscas"] = {
1302221,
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
["Tejer el Vacío"] = {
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
["Mezcla espumosa"] = {
1302499,
},
["Vínculo de Ula'tek"] = {
1302504,
1302505,
1302516,
1303189,
1303347,
1303440,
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
1302577,
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["Veneno maldito"] = {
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
["Sudario crepuscular"] = {
1302590,
1302592,
},
["Géiser de miasma"] = {
1302600,
1302831,
1302840,
1302844,
1302845,
1303476,
},
["Plaga de corrosión"] = {
1302602,
1302776,
1303475,
},
["Carga abyecta"] = {
1302616,
1302618,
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
["Infusión venenosa"] = {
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
1302802,
},
["Corriente ascendente de llamas"] = {
1302804,
1302805,
},
["Zarpazo venenoso"] = {
1302813,
},
["Cebo de cabeza de serpiente de Ula'tek"] = {
1302819,
1302820,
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
["Ataque venenoso"] = {
1302841,
1302843,
1307185,
},
["Quemadura tóxica"] = {
1302842,
1312262,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["Cuchillada purulenta"] = {
1302856,
1302865,
1302867,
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
1302914,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["Añadir tienda tortoliana tradicional"] = {
1302899,
},
["Añadir estuche de pergaminos tortoliano envejecido"] = {
1302901,
},
["Añadir letrero tortoliano azul"] = {
1302903,
},
["Añadir montón de algas amarillentas"] = {
1302905,
},
["Añadir expositor de pesca rústico"] = {
1302907,
},
["Añadir alga amarillenta colgante"] = {
1302909,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["Encendiendo el blandón de Jan'alai"] = {
1302928,
1308381,
},
["Flema abyecta"] = {
1302936,
},
["Baluarte refulgente"] = {
1302952,
},
["Contar huevos grandes destruidos"] = {
1302954,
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
["Espada maldita de Jaktu"] = {
1303056,
},
["Maldición de Jaktu"] = {
1303058,
},
["Entrar en la arena"] = {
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
["Regeneración fantasmal"] = {
1304033,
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
["Invocación lateral de Ula'tek"] = {
1303096,
1303099,
1303100,
},
["La bendición de la isla"] = {
1303107,
},
["Desaparición de laterales de Ula'tek"] = {
1303112,
1303123,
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
["Contrato: Fuerzas de Zul'jarra"] = {
1303144,
1303146,
1303151,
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
1303188,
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
["Lucas Test Gateway"] = {
1303231,
},
["Ofrenda misteriosa"] = {
1303259,
},
["Destrucción dorada"] = {
1303267,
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
["Máscara Amani antigua"] = {
1303320,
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
["Añadir espada de juguete de Arathor"] = {
1303363,
},
["Añadir velas colgantes de kóbold"] = {
1303370,
},
["Oro abrasador"] = {
1303372,
1303374,
},
["Baluarte dentado"] = {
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
["Récord personal"] = {
1303395,
},
["Egg Destroyed Cosmetic"] = {
1303398,
},
["Agenda de construcción: Festines"] = {
1303404,
},
["Cornucopia Amani copiosa"] = {
1303407,
},
["Cosecha de loa copiosa"] = {
1303408,
},
["Festín de conocimiento copioso"] = {
1303409,
},
["Defecto: debilitada"] = {
1303410,
},
["Cabeza líquida"] = {
1303413,
1311817,
},
["Picadura petrificante"] = {
1303414,
1303415,
1303416,
1305162,
1305163,
},
["De vuelta al inicio"] = {
1303438,
},
["Tajo venenoso"] = {
1303443,
1308546,
},
["Charco ponzoñoso"] = {
1303448,
1303450,
},
["Metralla de veneno"] = {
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
["Rencor sanguino"] = {
1303479,
},
["Bilis carmesí"] = {
1303483,
},
["Pisotón cáustico"] = {
1303486,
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
["Perturbación de esencia"] = {
1303535,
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
["Ponzoña de Ula'tek"] = {
1303581,
1303582,
},
["Mudar piel"] = {
1303586,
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
["Indumentaria: Armadura pulida de cazapresas"] = {
1303606,
},
["Indumentaria: Armadura tosca de cazapresas"] = {
1303607,
},
["Indumentaria: Armadura elegante de cazapresas"] = {
1303608,
},
["Indumentaria: Armadura refinada de cazapresas"] = {
1303609,
},
["Matriz tóxica"] = {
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
["Los más salobres y sabrosos"] = {
1303630,
},
["Añadir tapa de cajón de Lunargenta recio"] = {
1303636,
},
["Añadir palmatoria sin'dorei misteriosa"] = {
1303639,
},
["Añadir brújula dorada de Lunargenta"] = {
1303642,
},
["Añadir cajón de Lunargenta recio"] = {
1303645,
},
["Añadir tarro sin'dorei de piedra tallada"] = {
1303654,
},
["Añadir bolsa sin'dorei adornada"] = {
1303657,
},
["Añadir escudo decorativo de Caballero de sangre"] = {
1303660,
},
["Añadir trampa de red con ganchos"] = {
1303663,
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
["Pez de tres ojos"] = {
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
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["[DNT] Lamenting Spirit Phasing"] = {
1303919,
},
["Esfera de las Sombras"] = {
1303935,
},
["Velador azul"] = {
1303937,
},
["[DNT] Ghostly Shader"] = {
1303949,
},
["Vinculación perturbada"] = {
1303955,
},
["Velador Arcano"] = {
1303969,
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
["Guardia de la muerte"] = {
1304028,
},
["Guardia de la Muerte"] = {
1304030,
},
["Aguijón mental"] = {
1304035,
1304040,
},
["Horrores inefables"] = {
1304044,
1304045,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Energized FX"] = {
1304074,
},
["Pato de relojería clásico"] = {
1304105,
},
["Pato de relojería acuático"] = {
1304106,
},
["Pool Visual Aura"] = {
1304115,
},
["[DNT] Sit + Eat Fish"] = {
1304128,
},
["Reflejar escudo"] = {
1304135,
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
["Arsenal: Armamento perdido de buscapresas"] = {
1304280,
},
["[DNT] Grid Test Spell"] = {
1304283,
},
["Añadir ataúd de auxiliar real"] = {
1304312,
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
["Arsenal: armamento perdido de cazapresas"] = {
1304394,
},
["Atrayendo a Colmillañublo"] = {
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
["Floración inminente"] = {
1304543,
1304544,
1304545,
},
["Remanente de voluta de almas"] = {
1304581,
},
["Crear bloques"] = {
1304621,
1306001,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
},
["Perla cerúlea"] = {
1304657,
},
["Perla pecaminosa"] = {
1304663,
},
["Perla de ámbar"] = {
1304665,
},
["Perla vinculada a la maldición"] = {
1304667,
},
["Perla contagiada"] = {
1304670,
},
["Retícula corrosiva"] = {
1304693,
},
["Añadir efigie con escamas de cazapresas"] = {
1304700,
},
["Añadir efigie con colmillos de cazapresas"] = {
1304706,
},
["Añadir busto con colmillos de cazapresas"] = {
1304708,
},
["Añadir efigie de terror de cazapresas"] = {
1304711,
},
["Añadir busto con escamas de cazapresas"] = {
1304713,
},
["Añadir busto de terror de cazapresas"] = {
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
["Adorno inquietante"] = {
1304752,
},
["Llamar al pez de tres ojos"] = {
1304786,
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
["Bruma totémica"] = {
1304894,
},
["Emersión hash'ey"] = {
1304896,
},
["Invisibilidad hash'ey"] = {
1304904,
},
["Poseer urna"] = {
1304919,
},
["Lacravacua"] = {
1304949,
1304950,
1304951,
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
["Convoca a la Corte de hadas"] = {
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
["Vientos espectrales"] = {
1305075,
},
["Fuego de sílfide"] = {
1305076,
1305078,
1305079,
1329030,
},
["Despertar de la reina"] = {
1305082,
},
["Maestro de linaje"] = {
1305084,
},
["Hermana de la Vid"] = {
1305088,
1305089,
1307627,
1307628,
1307629,
},
["Incursión en las cámaras"] = {
1305107,
},
["Atracción de babas"] = {
1305120,
1305121,
1305124,
},
["Estrella dorada enganchable"] = {
1305146,
},
["Radiante de orgullo"] = {
1305147,
},
["R0CKY portátil"] = {
1305148,
},
["Salobre"] = {
1305160,
},
["Prof Gear Venom Bonus (DNT)"] = {
1305168,
},
["Malefiescama pálida"] = {
1305199,
},
["Mimético foliar crestado radiante"] = {
1305204,
},
["Mimético foliar crestado acuático"] = {
1305206,
},
["Mimético foliar crestado verdeante"] = {
1305207,
},
["Mimético foliar crestado violeta"] = {
1305209,
},
["Golpes forjados por la tierra"] = {
1305215,
1305217,
},
["Inspiración Amani"] = {
1305218,
},
["Indumentaria: Atuendo de asesino de Ravenholdt"] = {
1305221,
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
["Indumentaria: Atuendo de asesino Sombraespina"] = {
1305229,
},
["Poder divino"] = {
1305230,
},
["Indumentaria: Atuendo de asesino del Colmillo de Sangre"] = {
1305231,
},
["Indumentaria: Atuendo de asesino de luz de luna"] = {
1305232,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador de élite venenoso"] = {
1305235,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador de élite venenoso"] = {
1305236,
},
["Indumentaria: Armadura de druida de Gladiador de élite venenoso"] = {
1305237,
},
["Indumentaria: Armadura de evocador de Gladiador de élite venenoso"] = {
1305238,
},
["Indumentaria: Armadura de cazador de Gladiador de élite venenoso"] = {
1305239,
},
["Indumentaria: Armadura de mago de Gladiador de élite venenoso"] = {
1305240,
},
["Indumentaria: Armadura de monje de Gladiador de élite venenoso"] = {
1305241,
},
["Indumentaria: Armadura de paladín de Gladiador de élite venenoso"] = {
1305242,
},
["Indumentaria: Armadura de sacerdote de Gladiador de élite venenoso"] = {
1305243,
},
["Indumentaria: Armadura de pícaro de Gladiador de élite venenoso"] = {
1305244,
},
["Indumentaria: Armadura de chamán de Gladiador de élite venenoso"] = {
1305245,
},
["Indumentaria: Armadura de brujo de Gladiador de élite venenoso"] = {
1305246,
},
["Indumentaria: Armadura de guerrero de Gladiador de élite venenoso"] = {
1305247,
},
["Arsenal: armas de Gladiador de élite venenoso"] = {
1305248,
},
["Indumentaria: Armadura de tela de hostigador venenoso"] = {
1305249,
},
["Indumentaria: Armadura de cuero de hostigador venenoso"] = {
1305250,
},
["Indumentaria: Armadura de malla de hostigador venenoso"] = {
1305251,
},
["Indumentaria: Armadura de placas de hostigador venenoso"] = {
1305252,
},
["Arsenal: armas de aspirante venenoso"] = {
1305253,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador venenoso"] = {
1305254,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador venenoso"] = {
1305255,
},
["Indumentaria: Armadura de druida de Gladiador venenoso"] = {
1305256,
},
["Indumentaria: Armadura de evocador de Gladiador venenoso"] = {
1305257,
},
["Indumentaria: Armadura de cazador de Gladiador venenoso"] = {
1305258,
},
["Indumentaria: Armadura de mago de Gladiador venenoso"] = {
1305259,
},
["Indumentaria: Armadura de monje de Gladiador venenoso"] = {
1305260,
},
["Tinte de hogar negro"] = {
1306642,
},
["Indumentaria: Armadura de paladín de Gladiador venenoso"] = {
1305261,
},
["Indumentaria: Armadura de sacerdote de Gladiador venenoso"] = {
1305262,
},
["Indumentaria: Armadura de pícaro de Gladiador venenoso"] = {
1305263,
},
["Indumentaria: Armadura de chamán de Gladiador venenoso"] = {
1305264,
},
["Indumentaria: Armadura de brujo de Gladiador venenoso"] = {
1305265,
},
["Indumentaria: Armadura de guerrero de Gladiador venenoso"] = {
1305266,
},
["Arsenal: armas de Gladiador venenoso"] = {
1305267,
},
["Indumentaria: Armadura de tela de belicista venenoso"] = {
1305268,
},
["Indumentaria: Armadura de cuero de belicista venenoso"] = {
1305269,
},
["Indumentaria: Armadura de malla de belicista venenoso"] = {
1305270,
},
["Indumentaria: Armadura de placas de belicista venenoso"] = {
1305271,
},
["Arsenal: armas de belicista venenoso"] = {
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
["Don del veneno"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["Prontitud de Colmillo del Alma"] = {
1305360,
},
["Veneno de Colmillo del Alma"] = {
1305361,
},
["Veneno rencoroso"] = {
1305367,
1305368,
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
1305384,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["Socavando"] = {
1305390,
1313472,
},
["Rasgadura necrótica"] = {
1305391,
},
["Brincador"] = {
1305392,
},
["Aliento de Corrupción"] = {
1305395,
},
["Añadir blandón Crepuscular"] = {
1305401,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["Añadir farol colgante de la Cervecería del Trueno"] = {
1305414,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["La última Luz"] = {
1305425,
1305427,
1308834,
},
["Gracia luminosa"] = {
1305428,
},
["Expulsar la oscuridad"] = {
1305429,
1305430,
},
["Añadir jarra dracthyr purificada"] = {
1305431,
},
["Añadir taza goblin purificada"] = {
1305436,
},
["Ritmo envenenado"] = {
1305440,
},
["Grrloc gigante"] = {
1305612,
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
["Colección: máscara mogu"] = {
1305708,
},
["Vapuleo desesperado"] = {
1305709,
},
["Marca del Titán Oscuro"] = {
1305711,
},
["Colección: máscara de bruja"] = {
1305719,
},
["Angustia errática"] = {
1305727,
},
["Colección: máscara de tol'vir"] = {
1305740,
},
["Plaquetas venenosas"] = {
1305741,
1305744,
},
["Colección: máscara de abominación"] = {
1305743,
},
["Colección: máscara de sha"] = {
1305746,
},
["Colección: máscara de antárbol"] = {
1305747,
},
["[DNT] Squirrel Charge"] = {
1305750,
1305751,
1305760,
},
["Indumentaria: Panoplia de transitapiras"] = {
1305755,
},
["Indumentaria: Arnés de acechador de niebla"] = {
1305756,
},
["Indumentaria: Equipo de batalla de jinete de vendaval"] = {
1305757,
},
["Indumentaria: Placas de guerra de guardajuramentos"] = {
1305758,
},
["Arsenal: armamento Amani"] = {
1305759,
},
["Resguardo de los involutados"] = {
1305773,
1305830,
1305837,
1305838,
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
1305822,
1305825,
},
["Doomscale Spawned Fail Stage 02"] = {
1305823,
},
["Descarga coagulante"] = {
1305826,
1305832,
1305833,
1307614,
},
["Pisotón de serpiente"] = {
1305851,
1305852,
},
["Malicia umbría"] = {
1305853,
},
["Ráfagas umbrías"] = {
1305854,
},
["Purga volátil"] = {
1305877,
1305878,
1306086,
1308464,
1312967,
1316355,
1316356,
1316357,
},
["Añadir criadero de huevos siseantes"] = {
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
["Torbellino de las Sombras"] = {
1305945,
},
["Recuerdo olvidado"] = {
1305951,
},
["Indumentaria: Indumentaria de mechabruja invernal"] = {
1305953,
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
["Indumentaria: Indumentaria de mechabruja musgosa"] = {
1306002,
},
["Añadir símbolo de Halazzi, loa de la caza"] = {
1306005,
},
["Indumentaria: Indumentaria de mechabruja de luz de luna"] = {
1306009,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["Indumentaria: Indumentaria de mechabruja escarlata"] = {
1306013,
},
["prueba de proc de hechizo"] = {
1306018,
},
["Indumentaria: Indumentaria de mechabruja otoñal"] = {
1306025,
},
["Añadir estrella de mar aglomerada"] = {
1306027,
},
["Añadir vela de ritual de volutador de almas"] = {
1306029,
},
["Añadir buzón de los exploradores perdidos"] = {
1306032,
},
["Añadir fuente dentada con veneno"] = {
1306036,
},
["Añadir trofeo áureo del Abismo Venenoso"] = {
1306039,
},
["Añadir trofeo argénteo del Abismo Venenoso"] = {
1306041,
},
["Añadir trofeo resplandeciente del Abismo Venenoso"] = {
1306043,
},
["Añadir pilar de la Isla Serpenteante"] = {
1306045,
},
["Indumentaria: Indumentaria de mechabruja ruborizada"] = {
1306050,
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
1306077,
1309532,
1309535,
},
["[DNT] Fairy Controller"] = {
1306091,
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
["Vigor renovado"] = {
1306118,
},
["Cadáver calcificado"] = {
1306119,
1318329,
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
["Suelo necrótico"] = {
1306135,
},
["[DNT] Orweyna Grant EAB"] = {
1306146,
1306148,
1306149,
},
["Poder divino: tormenta"] = {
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
["Colmiculebra"] = {
1306197,
},
["[DNT] Trigger Orweyna VO Player Killed"] = {
1306198,
},
["[DNT] Sounding"] = {
1306215,
1306238,
},
["Convocar al ancestro"] = {
1306220,
},
["Glotona"] = {
1306226,
1306227,
1306307,
1306330,
1306345,
},
["Descomposición eyectante"] = {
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
["Invocar eco de Azta'rec"] = {
1306256,
},
["Gracia de Kulzi"] = {
1306259,
1306260,
},
["Modificación de escala de alcance"] = {
1306263,
},
["Añadir pilar del altar acolmillado"] = {
1306276,
},
["Pasos pesados"] = {
1306278,
1306279,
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
["Indumentaria: Vestiduras de dracohalcón maldito por el veneno"] = {
1306321,
},
["Destruir huevos de la plataforma central"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["Explosión podrida"] = {
1306347,
},
["No de pie"] = {
1306348,
},
["Indumentaria: Atuendo de lince maldito por el veneno"] = {
1306354,
},
["Indumentaria: Escamas de águila maldita por el veneno"] = {
1306355,
},
["Indumentaria: Guardia de oso maldito por el veneno"] = {
1306358,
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
1306385,
1306386,
1311508,
},
["Prole grasienta"] = {
1306387,
1306388,
},
["Huevo grasiento"] = {
1306389,
1316950,
},
["Dedos de mantequilla"] = {
1306393,
},
["Logro empezado"] = {
1306395,
},
["Fuego discordante"] = {
1306413,
1306414,
1306415,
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
["Añadir pergamino tortoliano perdido"] = {
1306457,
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
["Añadir pino de Zul'Aman"] = {
1306493,
},
["Añadir guja de maestro de forja Amani"] = {
1306496,
},
["Añadir expositor de maestro de forja Amani"] = {
1306497,
1306559,
},
["Añadir trucha de Canción Eterna encantada"] = {
1306500,
},
["Añadir ganchomóvil Amani enrollado"] = {
1306501,
1306566,
},
["Añadir botella de buen capitán"] = {
1306502,
},
["Añadir lámpara de campo de eterluminiscencia"] = {
1306503,
1306570,
},
["Añadir lapislázuli Amani penetrante"] = {
1306504,
1306574,
},
["Añadir mural Amani con inscripciones"] = {
1306505,
},
["Añadir tablilla Amani cincelada"] = {
1306506,
1309662,
},
["Añadir granate Amani rugidor"] = {
1306507,
1309668,
},
["Añadir expositor de piel de serpiente estirado"] = {
1306509,
1306587,
},
["Añadir Moby montado"] = {
1306510,
1306589,
},
["Añadir sábanas enrolladas"] = {
1306511,
},
["Añadir bolsa con cuerdas tortoliana"] = {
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
["Añadir lanza decorativa de maestro de forja Amani"] = {
1306554,
},
["Añadir salpicadura ponzoñosa falsa"] = {
1306557,
},
["Añadir máscara de maleficios sagaz"] = {
1306561,
},
["Añadir pez de pozo del Vacío encantado"] = {
1306564,
},
["Añadir barco en una botella de los Valiente"] = {
1306568,
},
["Añadir saco de dormir de la Hoja Crepuscular"] = {
1306591,
},
["Añadir peridoto Amani opalescente"] = {
1306598,
},
["Arsenal: armas malditas por el veneno"] = {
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
["Ráfaga de colmillo de veneno"] = {
1306639,
},
["Sierpe derrotada"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["[DNT]Zul'jan Transform Amani Nuke"] = {
1306652,
},
["Amuleto de Naj'kula"] = {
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
["Ula'tuk"] = {
1306694,
},
["Tintura de viajero tortoliano"] = {
1306702,
},
["Cofre de viajero tortoliano"] = {
1306703,
},
["Fogón compacto"] = {
1306704,
},
["Estofado de medio caparazón"] = {
1306705,
},
["Recuerdos antiguos del mar"] = {
1306706,
},
["Adorno de cristal marino"] = {
1306707,
},
["Poste de luz de cristal marino"] = {
1306708,
},
["Expositor tortoliano vacío"] = {
1306709,
},
["Expositor tortoliano de boticario"] = {
1306710,
},
["Expositor tortoliano de mampostero"] = {
1306711,
},
["Expositor tortoliano de coleccionista"] = {
1306712,
},
["Saco de cuero marino"] = {
1306713,
},
["Bolsa de cuero marino"] = {
1306714,
},
["Tienda de campaña tortoliana"] = {
1306715,
},
["Libro de contabilidad tortoliano"] = {
1306716,
},
["Combinar fragmentos de máscara trol de maleficios"] = {
1306733,
},
["Añadir mural \"Invocación de Ula'tek\""] = {
1306738,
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
["Añadir taza de té k'areshi"] = {
1306767,
},
["Añadir cáliz de piedra draenei"] = {
1306771,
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
["Vendaval inminente"] = {
1306822,
},
["Vientos reponedores"] = {
1306823,
},
["Ráfaga emergente"] = {
1306830,
1306831,
},
["Añadir mural \"Ira de la encadenada\""] = {
1306832,
},
["Energía del Vacío inestable"] = {
1306834,
1306842,
1306843,
1306867,
},
["En una burbuja"] = {
1306837,
1307022,
},
["Añadir mural \"El despertar del hambre\""] = {
1306839,
},
["Ritual totémico"] = {
1306844,
},
["Alzaconchas"] = {
1306848,
1306849,
1306850,
1306851,
},
["Oleada tóxica"] = {
1306852,
1306853,
},
["Haz tóxico"] = {
1306854,
1306855,
1306856,
},
["Protección de celador"] = {
1306857,
1306858,
1306859,
1307405,
1307406,
1309824,
1311818,
1313155,
1313965,
1314285,
1314286,
1314287,
1314288,
1314289,
1314290,
},
["Poción de regreso venenoso"] = {
1306865,
1307435,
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
["Tormenta sanguina"] = {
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
["Villadorada"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["Tótem inestable"] = {
1306890,
1306893,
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
["Establecer campamento de Lunargenta"] = {
1306929,
},
["Recordar el pasado de Lunargenta"] = {
1306938,
},
["Estandarte ilustre de campeón venenoso"] = {
1306978,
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
1307045,
1307047,
1307048,
1307049,
1307062,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["Condimentos picantes"] = {
1307078,
},
["Saquear armas"] = {
1307085,
},
["A lo grande"] = {
1307087,
1307092,
},
["Azote de Custodiamuerte"] = {
1307088,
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
1307113,
1307142,
1307150,
},
["Infusión venenosa superior"] = {
1307114,
1307115,
},
["Zarpa putrefacta"] = {
1307119,
1307120,
},
["Lanzamiento de granada"] = {
1307121,
1307126,
1307128,
1307137,
1309741,
},
["Invocar cobras"] = {
1307122,
1307147,
},
["Disolver carne"] = {
1307131,
},
["Invocar progenie"] = {
1307133,
1307135,
},
["Ráfaga viscosa"] = {
1307134,
1307138,
1307146,
},
["Ecos espectrales"] = {
1307139,
1307143,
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
["Zancada del Vacío"] = {
1307163,
1307217,
},
["Textos ampulosos"] = {
1307164,
1307180,
},
["Abanico de colmillos"] = {
1307169,
1307280,
},
["Reposo grandilocuente"] = {
1307194,
1307196,
},
["Huella vinculada a la tierra"] = {
1307202,
1307205,
},
["[DNT] Candle"] = {
1307219,
1307651,
},
["Salpicadura ponzoñosa"] = {
1307222,
},
["Cosmetic Holy Healing Touch Effect (Self)"] = {
1307249,
},
["Golpe retributivo"] = {
1307281,
},
["Aniquilación de Velovacío"] = {
1307283,
1307323,
},
["Haz Ley-ser"] = {
1307304,
1307422,
1307434,
},
["Añadir calavera de volutador de almas"] = {
1307311,
},
["Añadir mandíbula de volutador de almas"] = {
1307313,
},
["Añadir Altar de la Corrosión"] = {
1307326,
},
["Ki'clak"] = {
1307328,
},
["Cararred"] = {
1307353,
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
1307540,
1307542,
1307550,
1312370,
1312371,
1312372,
1312373,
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
1307441,
1307522,
1307523,
1307524,
1307525,
1307528,
},
["Piedraveneno insidiosa"] = {
1307442,
},
["Veneno naciente"] = {
1307444,
1311917,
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
["[DNT] Puck Root"] = {
1307541,
},
["Máscara ardiente"] = {
1307545,
1307548,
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
["Envenenar en masa"] = {
1307567,
},
["Barrera de volutas de almas"] = {
1307578,
1307650,
},
["Campana con plumas"] = {
1307581,
1307582,
},
["Esputo abrasador"] = {
1307600,
1307603,
},
["Evolucionado"] = {
1307602,
},
["Caparazón nocivo"] = {
1307612,
1307613,
1307617,
},
["Añadir trofeo de cazador aqir"] = {
1307620,
},
["Huevos espasmódicos"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["Salpicadura nociva"] = {
1307635,
},
["Inofensivo"] = {
1307636,
},
["Influencia de némesis"] = {
1307638,
},
["Purificador latente"] = {
1307640,
1307641,
1307767,
},
["[DNT] Energy Generation"] = {
1307642,
1307708,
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
["Arena: Campo de Entrenamiento"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["Funda para hacha afilada"] = {
1307775,
1307776,
1307781,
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
["Citronín"] = {
1307843,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["Añadir baldosa de madera pequeña"] = {
1307851,
},
["Añadir baldosa de madera grande"] = {
1307853,
},
["Añadir baldosa triangular pequeña de madera"] = {
1307855,
},
["Añadir baldosa triangular grande de madera"] = {
1307857,
},
["Añadir columna alta y redonda de madera"] = {
1307859,
},
["Añadir columna baja y redonda de madera"] = {
1307861,
},
["Añadir columna baja y cuadrada de madera"] = {
1307863,
},
["Añadir columna alta y cuadrada de madera"] = {
1307865,
},
["Añadir moldura de madera pequeña"] = {
1307867,
},
["Añadir moldura de madera grande"] = {
1307869,
},
["Añadir escalera de madera ancha"] = {
1307871,
},
["Añadir escaleras de caracol de madera"] = {
1307873,
},
["Rana flecha venenosa"] = {
1307875,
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
["Pisotón voraz"] = {
1307894,
1307899,
1307915,
1310413,
},
["[DNT] Uncoiling Energy - Rite Controller"] = {
1307898,
},
["Cuecevelas de los Túneles"] = {
1307900,
},
["Objeto para cavar de los kóbolds"] = {
1307901,
},
["Brebaje de caldero"] = {
1307902,
},
["Objeto para las posaderas de los kóbolds"] = {
1307903,
},
["Luz alzada realzadora"] = {
1307904,
},
["Vela de los Túneles pequeña"] = {
1307905,
},
["Golpe crítico maldito por el veneno"] = {
1307906,
1307910,
1317036,
},
["Vela de los Túneles mediana"] = {
1307907,
},
["Vela de los Túneles grande"] = {
1307908,
},
["Trío de velas de los Túneles grandes"] = {
1307909,
},
["Jaula de vela"] = {
1307911,
},
["Tesoro de los kóbolds caliente"] = {
1307912,
},
["Kabaña kóbold llamativa"] = {
1307913,
},
["Cajón kóbold arropado"] = {
1307914,
},
["Cuerda mechalarga"] = {
1307917,
},
["Cuerda mechalarga colgona"] = {
1307918,
},
["Cuerda mechalarga colgante"] = {
1307920,
},
["Maestría maldita por el veneno"] = {
1307922,
1307923,
},
["Libro de cuentos"] = {
1307925,
},
["Celeridad maldita por el veneno"] = {
1307927,
1307928,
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
["Añadir tienda de campaña tortoliana"] = {
1307947,
},
["Añadir bolsa de erudito tortoliano"] = {
1307950,
},
["Añadir saco de cuero marino"] = {
1307953,
},
["Añadir expositor tortoliano de coleccionista"] = {
1307955,
},
["Añadir expositor tortoliano de mampostero"] = {
1307957,
},
["Añadir expositor tortoliano de boticario"] = {
1307960,
},
["Añadir expositor tortoliano vacío"] = {
1307963,
},
["Añadir poste de luz de cristal marino"] = {
1307965,
},
["Añadir adorno de cristal marino"] = {
1307968,
},
["Añadir recuerdos antiguos del mar"] = {
1307970,
},
["Añadir estofado de medio caparazón"] = {
1307972,
},
["Añadir fogón compacto"] = {
1307974,
},
["Añadir cofre de viajero tortoliano"] = {
1307976,
},
["Añadir tintura de viajero tortoliano"] = {
1307978,
},
["Añadir cuecevelas de los Túneles"] = {
1307980,
},
["Añadir objeto para cavar de los kóbolds"] = {
1307982,
},
["Añadir objeto para las posaderas de los kóbolds"] = {
1307984,
},
["Añadir luz alzada realzadora"] = {
1307986,
},
["Añadir vela de los Túneles pequeña"] = {
1307988,
},
["Añadir vela de los Túneles mediana"] = {
1307990,
},
["Añadir vela de los Túneles grande"] = {
1307992,
},
["Añadir trío de velas de los Túneles grandes"] = {
1307994,
},
["Añadir jaula de vela"] = {
1307996,
},
["Añadir tesoro de los kóbolds caliente"] = {
1307998,
},
["Añadir kabaña kóbold llamativa"] = {
1308000,
},
["Añadir cajón kóbold arropado"] = {
1308002,
},
["Añadir cuerda mechalarga"] = {
1308004,
},
["Añadir cuerda mechalarga colgona"] = {
1308006,
},
["Añadir cuerda mechalarga colgante"] = {
1308008,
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
1308036,
1308037,
1308038,
},
["Nidada serpenteante"] = {
1308039,
1308040,
1308391,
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
1308093,
1308125,
1308437,
1308479,
1308639,
},
["Golpe bajo envenenado"] = {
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
["Citotoxina"] = {
1308148,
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
["Añadir cajón de la Fiesta de la Cerveza"] = {
1308292,
},
["Añadir estandarte de la Fiesta de la Cerveza tradicional"] = {
1308294,
},
["Añadir cerca de la Fiesta de la Cerveza"] = {
1308296,
},
["Añadir poste de cerca de la Fiesta de la Cerveza"] = {
1308298,
},
["Añadir guirnalda colgante de la Fiesta de la Cerveza"] = {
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
["Malicia vengativa"] = {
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
["Despertar de la prole"] = {
1308355,
1308356,
1308481,
1308482,
},
["Obispo de sangre"] = {
1308368,
1322480,
1329151,
},
["Ráfaga visceral"] = {
1308385,
1308386,
1308389,
},
["Mochila cohete de Pernoóxido perdida en fase"] = {
1308395,
},
["Llamada respondida"] = {
1308399,
1308647,
},
["Cancelar: mochila cohete"] = {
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
["Misión del Campo de Entrenamiento"] = {
1308434,
1308654,
},
["[DNT]Malacrass Intro"] = {
1308443,
},
["[DNT]Malacrass Transform"] = {
1308444,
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
["Filo contaminado"] = {
1308512,
1308518,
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
1308566,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["El Foso de la Matanza"] = {
1308544,
},
["Absorber maldición"] = {
1308552,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["Esquirla de fragmento de las Sombras"] = {
1308559,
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
1308593,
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
["Frescor tonificante"] = {
1308624,
},
["Crecimiento gigante: 300%"] = {
1308642,
},
["Presarraíz enterrada en sangre"] = {
1308655,
},
["Sangre de los Antiguos"] = {
1308670,
1316679,
},
["Fragmento de eclipse"] = {
1308671,
1308672,
1308673,
1308674,
1314849,
},
["Fulgor perdido"] = {
1308675,
},
["Distintivo maldito de los Volutadores de Almas"] = {
1308693,
},
["Frío enervante"] = {
1308699,
},
["Coles fantasmales"] = {
1308717,
},
["Descansado profundamente"] = {
1308719,
},
["Ataque de raíces de la ira"] = {
1308722,
1308737,
1308747,
},
["Inmunidad de jefe de banda - Efecto de purga de inmunidades"] = {
1308723,
},
["Cerveza del más allá"] = {
1308734,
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
["Lluvia cáustica"] = {
1308801,
1308835,
1308839,
1308841,
},
["Familiar de máscara de maleficios ígnea"] = {
1308804,
},
["Invocar familiar de máscara de maleficios ígnea"] = {
1308805,
},
["Escudo de raíces"] = {
1308826,
},
["Al límite de sus fuerzas"] = {
1308827,
},
["Cebo inquietante"] = {
1308829,
1310061,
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
1308874,
1308878,
1308879,
1310702,
},
["Fragmentos de la nada"] = {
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
["Eliminación de agotamiento"] = {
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
["Faltriquera corroída de inframonedas de explorador de profundidades"] = {
1308957,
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
["Agarre ineludible"] = {
1309006,
1309008,
},
["Persuadiendo baba"] = {
1309022,
},
["Zarpa salpicadora"] = {
1309040,
1309055,
1309056,
},
["Regreso venenoso"] = {
1309057,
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
["Añadir vela de color peculiar"] = {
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
["Engarce de joyero venenoso"] = {
1309139,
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
1309235,
},
["Coleguilla"] = {
1309175,
},
["Risilla de calavera"] = {
1309188,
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
["Escoba de mechabruja invernal"] = {
1309340,
},
["Tormenta de enjambre"] = {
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
["Ahogar serpiente"] = {
1309387,
},
["Inversión de ritual"] = {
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
["Fragmento de escudo de portador de la Luz"] = {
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
["Añadir colcha de Arroyo de la Luna enmarcada"] = {
1309460,
},
["Añadir cesta de flores de la Granja de Jansen"] = {
1309464,
},
["Añadir mecedora de Colina del Centinela"] = {
1309466,
},
["Añadir exprimidor del huerto de Demont"] = {
1309469,
},
["Mancha nociva"] = {
1309471,
},
["Añadir lámpara de cosecha de los Páramos de Poniente"] = {
1309473,
},
["Añadir silla de montar del establo de Maxwell"] = {
1309475,
},
["Añadir tractor de Llave Dinamométrica"] = {
1309477,
},
["Añadir alfombra de tejido otoñal de los Saldean"] = {
1309479,
},
["Añadir trío de calabazas de la Granja de Cejade"] = {
1309481,
},
["Añadir maizal de la Granja de Molsen"] = {
1309484,
},
["Añadir hiedra acechante antigua de Arroyo de la Luna"] = {
1309486,
},
["Añadir cobertizo de granjero de los Páramos de Poniente"] = {
1309489,
},
["Añadir mesa de pícnic de Colina del Centinela"] = {
1309492,
},
["Añadir ventana diurna antigua de Arroyo de la Luna"] = {
1309494,
},
["Imágenes refractivas"] = {
1309497,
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
["Mochila de blasones de bruma de héroe ligada a la banda guerrera"] = {
1309600,
},
["Mochila de blasones de bruma de veterano ligada a la banda guerrera"] = {
1309609,
},
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["Ira del hash'ey"] = {
1309632,
},
["Picado perverso"] = {
1309655,
1309701,
1309704,
},
["Limpieza de peces"] = {
1309656,
},
["Añadir mural \"Mirada maldita de Ula'tek\""] = {
1309657,
},
["Añadir barricada de defensor venenosa"] = {
1309683,
},
["Invocar mutagenitor amenazante - Solo sonido"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["Marca de Halazzi"] = {
1309717,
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
1309759,
1309953,
1309956,
1309959,
1310498,
1310691,
},
["Justicia de la Luz"] = {
1309762,
1309766,
1309782,
},
["Refracción"] = {
1309786,
1309787,
},
["Refracción amplificada"] = {
1309793,
},
["Tame Beast - DEBUG"] = {
1309800,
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
1309827,
},
["Rastro de Halazzi"] = {
1309828,
},
["Talismán de fuerza de Nalorakk"] = {
1309830,
},
["Plumas de Akil'zon"] = {
1309831,
},
["Ayuda con los recuerdos"] = {
1309839,
},
["Rito de la llama de Jan'alai"] = {
1309844,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["Sigilo del eclipse inminente"] = {
1309868,
},
["Postergar el final"] = {
1309909,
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
["Aplicando componente"] = {
1309923,
},
["Añadir recuerdos cautivadores del mar"] = {
1309929,
},
["Guillotinado"] = {
1309940,
1309944,
},
["Añadir estuche de pergaminos tortoliano protegido"] = {
1309942,
},
["Invierno crudo"] = {
1309947,
1309951,
1309964,
},
["Añadir primer borrador de buscador"] = {
1309948,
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
["[DNT] Summon Cursed Spirit"] = {
1309984,
},
["[DNT] Summon Uncursed Spirit"] = {
1309985,
},
["Elixir mutante"] = {
1310012,
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["Maldición retorcida"] = {
1310017,
},
["Ayuda de guardián antiguo"] = {
1310018,
},
["Persecución enloquecida"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["Ruptura de reliquia"] = {
1310027,
1310028,
1310031,
1311587,
},
["Máscara espeluznante"] = {
1310032,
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
["Plaga de linaje ácido"] = {
1310088,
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
["Indumentaria: Atuendo sombrío de cazador de brujas"] = {
1310182,
},
["Indumentaria: Atuendo del bosque de cazador de brujas"] = {
1310187,
},
["Indumentaria: Atuendo ensangrentado de cazador de brujas"] = {
1310188,
},
["Indumentaria: Atuendo de marfil de cazador de brujas"] = {
1310192,
},
["Añadir felpudo de la BlizzCon"] = {
1310204,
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
["Piedra de hogar de la colmena"] = {
1310234,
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
["Hoja de fénix luminiscente"] = {
1310252,
1310255,
1310258,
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
["Llamas de Ula'tek"] = {
1310287,
},
["[DNT] Herald Boss - Entrance Spell 02 - Boss Void Visual"] = {
1310298,
},
["Generar botín"] = {
1310312,
},
["Vacío de alivio"] = {
1310324,
},
["Cancelar escenas"] = {
1310351,
},
["Atrofia tóxica"] = {
1310358,
1310547,
1310666,
1310974,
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
["Indumentaria: Uniforme de chef ejecutivo"] = {
1310399,
},
["Añadir sello de Kith'ix"] = {
1310400,
},
["Tentáculo de horror retorcido"] = {
1310404,
1310446,
1310830,
},
["Indumentaria: Uniforme de asistente de jefe de cocina"] = {
1310405,
},
["Indumentaria: Uniforme de chef de parrilla"] = {
1310406,
},
["Indumentaria: Uniforme de chef pastelero"] = {
1310409,
},
["Indumentaria: Uniforme de chef de salsas"] = {
1310410,
},
["Indumentaria: Uniforme de jefe de cocina"] = {
1310411,
},
["Poder devastador"] = {
1310414,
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
["Trozos explosivos"] = {
1310487,
1310488,
1310489,
},
["Cascada tóxica"] = {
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
["Reiniciar lucha de Mannoroth"] = {
1310545,
},
["Llamada de los skardyn"] = {
1310549,
},
["Barniz venenoso de conquistador"] = {
1310575,
},
["Laca venenosa de conquistador"] = {
1310578,
},
["[DNT] Cancel Eligible for Storytime"] = {
1310618,
},
["Arsenal: armas de los siete del equipo de exploración"] = {
1310620,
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
["Choques estáticos"] = {
1310692,
1310693,
},
["Resonancia malévola"] = {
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
["Embates pesados"] = {
1310754,
1310755,
},
["Energía necrótica"] = {
1310756,
1310757,
1310758,
},
["Ráfaga supurante"] = {
1310763,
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
["Piedra de hogar de madera maldita"] = {
1310840,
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
["Anillo de la Muerte"] = {
1310985,
1310986,
1310987,
1310988,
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
["Añadir tomo de Uldaman antiguo"] = {
1311069,
},
["Añadir estatua de Uldaman rota"] = {
1311071,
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
["Indumentaria: Casco negro de narrador"] = {
1311548,
},
["Indumentaria: Casco oscuro de narrador"] = {
1311549,
},
["Indumentaria: Casco verde de narrador"] = {
1311550,
},
["Indumentaria: Casco carmesí de narrador"] = {
1311552,
},
["Indumentaria: Casco azul de narrador"] = {
1311553,
},
["Indumentaria: Casco marrón de narrador"] = {
1311554,
},
["Indumentaria: Casco blanco de narrador"] = {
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
["Vena contagiada"] = {
1311600,
1311602,
1311609,
1317955,
},
["[DNT] AI Controller"] = {
1311636,
},
["Parasitar almas"] = {
1311653,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Invocar altar de las profundidades"] = {
1311713,
},
["Orbe de perturbación"] = {
1311726,
1311747,
1311750,
1311752,
},
["Explosión perturbadora"] = {
1311730,
},
["Manos limpiadoras"] = {
1311761,
},
["Invocar arquero esquelético"] = {
1311773,
},
["Erupción ósea"] = {
1311774,
1311775,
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
["Añadir hilo venenoso"] = {
1311824,
},
["Añadir glóbulo venenoso"] = {
1311828,
},
["Añadir seta de Atal'Utek acre"] = {
1311831,
},
["Añadir hiedra de Atal'Utek"] = {
1311833,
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
1311847,
},
["Flanquear"] = {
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
["Añadir pergamino de pared ritual ominoso"] = {
1311878,
},
["[DNT] THIS IS A TEST"] = {
1311905,
},
["Oleadas oscuras"] = {
1311923,
1311933,
},
["Piedra de hogar de tejesombras"] = {
1311934,
},
["Entrar en el modo historia de la banda del Abismo Venenoso"] = {
1311939,
},
["Añadir alijo corrosivo"] = {
1311944,
},
["[DNT]Targeting CD"] = {
1311959,
},
["Comilona hedonista"] = {
1311969,
},
["Añadir Historia del primer jefe de guerra"] = {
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
["Luz de Jan'alai"] = {
1312018,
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
["Descarga de fuego"] = {
1312030,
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
1312138,
1312139,
1312140,
1312141,
1312142,
1312143,
},
["Embate del despertar"] = {
1312146,
1312148,
},
["[DNT]Summon Half-Finished Mummy"] = {
1312147,
},
["Yema rancia"] = {
1312150,
},
["Añadir atrapasueños imbuido de ánima"] = {
1312186,
},
["[DNT] Shovel"] = {
1312239,
},
["[DNT] Lantern"] = {
1312247,
},
["Añadir pilón forjado por la Luz escudado"] = {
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
["Revestimiento de miasma"] = {
1312366,
},
["Hojas divinas"] = {
1312377,
1312379,
1312382,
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
1312423,
1312481,
1313027,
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
["Embalsamar"] = {
1312569,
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
["Añadir holoescudo forjado por la Luz decorativo"] = {
1312748,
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
["Controlar ensamblajes"] = {
1312848,
1312911,
},
["Ritual de embalsamamiento"] = {
1312850,
},
["Añadir vela sencilla de Halloween"] = {
1312906,
},
["Puerta de alma"] = {
1312937,
},
["Añadir vela de Halloween encantada"] = {
1312941,
},
["Añadir vela Aterracorazón"] = {
1312944,
},
["Añadir espantapájaros escalofriante"] = {
1312952,
},
["Añadir calabaza sonriente iluminada"] = {
1312960,
},
["Añadir calabaza sonriente no iluminada"] = {
1312978,
},
["Mirándote"] = {
1312989,
},
["Añadir sombrero de bruja con hebilla"] = {
1312990,
},
["Cólera impetuosa"] = {
1312998,
},
["Añadir calavera eternamente brillante"] = {
1313001,
},
["Añadir marcas rituales Aterracorazón"] = {
1313004,
},
["Añadir estandarte Aterracorazón amenazante"] = {
1313006,
},
["Añadir atrapamaldiciones Aterracorazón elaborado"] = {
1313008,
},
["Añadir atrapamaldiciones Aterracorazón"] = {
1313011,
},
["Rock Visual"] = {
1313032,
1313485,
},
["Añadir estandarte forjado por la Luz colgante"] = {
1313036,
},
["Añadir holotorre forjada por la Luz"] = {
1313038,
},
["Añadir holobarricada forjada por la Luz"] = {
1313040,
},
["Añadir holoparapeto forjado por la Luz"] = {
1313042,
},
["Añadir holoescudo forjado por la Luz"] = {
1313045,
},
["Añadir altar tallado en piedra dorado"] = {
1313048,
},
["Añadir forjaluz resplandeciente"] = {
1313050,
},
["Añadir lámpara de argunita colgante"] = {
1313052,
},
["Añadir aplique de argunita"] = {
1313054,
},
["Añadir lámpara de argunita de pie"] = {
1313056,
},
["Añadir banco de trabajo de artesano de Eredath"] = {
1313058,
},
["Añadir almacenamiento de cristal argunita"] = {
1313060,
},
["Añadir suministro de argunita en bruto"] = {
1313062,
},
["Añadir suministro de argunita grabado"] = {
1313064,
},
["Añadir bote forjado por la Luz fulgurante"] = {
1313066,
},
["Añadir muela de afilar forjada por la Luz resplandeciente"] = {
1313068,
},
["Añadir baliza de regreso forjada por la Luz"] = {
1313070,
},
["Añadir consola de control forjada por la Luz"] = {
1313073,
},
["Añadir réplica de la Corona del Triunvirato"] = {
1313075,
},
["Añadir cristal argunita dorado"] = {
1313077,
},
["Añadir cristal argunita de celadón"] = {
1313079,
},
["Añadir cristal argunita de amatista"] = {
1313081,
},
["Añadir azulejo de empirium reforzado"] = {
1313083,
},
["Añadir virote forjado por la Luz decorativo"] = {
1313085,
},
["Añadir anillo de maná solar"] = {
1313087,
},
["Añadir estandarte forjado por la Luz ceremonial"] = {
1313089,
},
["Añadir mesa de trabajo de Eredath"] = {
1313091,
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
["Añadir sombrero de bruja arácnida"] = {
1313159,
},
["Añadir cubo de manzanas de Halloween"] = {
1313172,
},
["Añadir calabaza aullante iluminada"] = {
1313175,
},
["Añadir calabaza de ogro iluminada"] = {
1313177,
},
["Añadir cubo lleno de caramelos"] = {
1313179,
},
["Añadir calabaza aullante no iluminada"] = {
1313181,
},
["Añadir calabaza de ogro no iluminada"] = {
1313184,
},
["Añadir marcas rituales Aterracorazón elaboradas"] = {
1313186,
},
["Añadir santuario Aterracorazón amenazante"] = {
1313188,
},
["Añadir círculo de piedra Aterracorazón"] = {
1313190,
},
["Añadir estandarte Aterracorazón"] = {
1313192,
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
["Añadir efigie Aterracorazón amenazante"] = {
1313216,
},
["[DNT] Cycle Scenario Propping"] = {
1313251,
},
["Triturador tallado en piedra"] = {
1313280,
},
["Saltasueños otoñal"] = {
1313284,
},
["[DNT] Teach Flightpaths"] = {
1313285,
},
["Kill Credit: Ula'tek Defeated"] = {
1313308,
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
["Caldera de escalamidad"] = {
1313355,
},
["Vigía del bosque Zarpa Sombría"] = {
1313363,
},
["Gracia sagrada"] = {
1313377,
1313427,
1313430,
},
["Añadir Pepe espantapájaros"] = {
1313383,
},
["Añadir cabeza del Jinete decapitado horrorosa"] = {
1313385,
},
["Escarcha escalofriante"] = {
1313391,
1313393,
1313395,
},
["Sangre diluida"] = {
1313422,
1314178,
1314273,
},
["Indumentaria: Atuendo de contrabandista de Drustvar"] = {
1313434,
},
["Indumentaria: Atuendo de contrabandista marítimo"] = {
1313435,
},
["Indumentaria: Atuendo de contrabandista del puerto"] = {
1313436,
},
["Indumentaria: Atavío de patrullero de la aldea"] = {
1313437,
},
["[DNT] Fresh Meat Blood Decal"] = {
1313441,
},
["Puñado de golosinas"] = {
1313454,
},
["[DNT] Soloability Active"] = {
1313466,
},
["[DNT] VFX Ghost Gas Red"] = {
1313468,
},
["Escamañublo aullante"] = {
1313473,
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
["Veneno ingerido"] = {
1313529,
},
["Expulsión acídica"] = {
1313531,
},
["Pesadillas errantes"] = {
1313564,
1313565,
1313567,
},
["Demolición de roca"] = {
1313573,
},
["[DNT] Chop Wood"] = {
1313590,
},
["Añadir seta de ánima de las sílfides"] = {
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
["Indumentaria: Jubón otoñal de sastre"] = {
1313607,
},
["Indumentaria: Atuendo formal de sastre"] = {
1313608,
},
["Indumentaria: Jubón azul marino de sastre"] = {
1313609,
},
["Indumentaria: Jubón color roble de sastre"] = {
1313610,
},
["Indumentaria: Jubón gris rosado de sastre"] = {
1313611,
},
["Indumentaria: Jubón tinto tostado de sastre"] = {
1313612,
},
["Gran gancho"] = {
1313630,
},
["[DNT] Bar Sweep"] = {
1313635,
},
["Añadir fachada de cuadra otoñal de los Páramos de Poniente"] = {
1313651,
},
["Añadir fachada de cuadra primaveral de los Páramos de Poniente"] = {
1313655,
},
["Añadir ventana nocturna antigua de Arroyo de la Luna"] = {
1313663,
},
["Gestación serpenteante"] = {
1313754,
},
["Hechizo genérico"] = {
1313755,
1313966,
},
["Veneno hirviente"] = {
1313757,
1313758,
1315342,
1315343,
},
["Garfas de Akil'zon"] = {
1313759,
1313761,
1319080,
1319081,
},
["Plaga dolorosa"] = {
1313769,
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
1313781,
1313782,
},
["Zancudo fúngico portaesporas"] = {
1313788,
},
["Basura mágica"] = {
1313800,
},
["Integridad de la barrera"] = {
1313802,
},
["Drenar barrera"] = {
1313803,
1313804,
},
["J'imothy"] = {
1313813,
},
["Engendrar bolsa del vigilante anciano"] = {
1313829,
1313830,
},
["Llave y candado"] = {
1313845,
},
["Presteza de Akil'zon"] = {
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
["Ferocidad de Nalorakk"] = {
1313875,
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
["Rastreador fiel de asesino"] = {
1314164,
},
["Motocross Bunmover 4000 caliente"] = {
1314165,
},
["Motocross Bunmover 4200 caliente"] = {
1314166,
},
["Motocross Bunmover 4400 caliente"] = {
1314168,
},
["Motocross Bunmover 4600 caliente"] = {
1314169,
},
["Mensajero de inquisidor"] = {
1314175,
},
["Planeapavor de ceniza"] = {
1314189,
},
["Añadir brezo de Nathria"] = {
1314217,
},
["Añadir brezo ahorquillado de Nathria"] = {
1314219,
},
["Añadir raíz de brezo de Nathria grande"] = {
1314221,
},
["Añadir raíz de brezo de Nathria pequeña"] = {
1314223,
},
["Añadir brezo frondoso de Nathria"] = {
1314225,
},
["Añadir seto de matorrales de Nathria"] = {
1314227,
},
["Añadir pino solitario del Bosque de la Desgracia"] = {
1314229,
},
["Añadir topiaria esférica de Nathria"] = {
1314231,
},
["Añadir roble pecaminoso de Nathria"] = {
1314233,
},
["Añadir arbusto pecaminoso de Nathria"] = {
1314235,
},
["Añadir arbustozarposo de Nathria quemado por la luz"] = {
1314237,
},
["Añadir raíz de Nathria quemada por la luz"] = {
1314239,
},
["Añadir ramillete de hiedra pecaminosa de Nathria"] = {
1314241,
},
["Añadir arbusto corruptor del Cenagal del Fin"] = {
1314243,
},
["Añadir flor de ánima del Cenagal del Fin"] = {
1314245,
},
["Añadir supredumbre fúngica de Nathria"] = {
1314247,
},
["Añadir rosa pálida de Nathria"] = {
1314249,
},
["Añadir arbustofiloso de Nathria grande"] = {
1314251,
},
["Añadir crecimiento de raíz de rubí de Nathria"] = {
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
["Conducto de fuego de espíritu"] = {
1314350,
1314351,
1327390,
1327392,
1327393,
1327394,
},
["Conducto de niebla de espíritu"] = {
1314353,
1314355,
},
["Añadir farol de muro de ánima de las sílfides"] = {
1314361,
},
["Sudario de Halazzi"] = {
1314367,
1314389,
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["Golpes de halcón"] = {
1314402,
1315100,
},
["Añadir pincelsombra de Lunargenta pequeño"] = {
1314477,
},
["Añadir arbusto cubierto de maleza de Valuun"] = {
1314479,
},
["Añadir hoja escamosa verdeante"] = {
1314481,
},
["Añadir lirio estelar maduro"] = {
1314483,
},
["Añadir haya de Embaari"] = {
1314485,
},
["Añadir sauce de Sombraluna pálido"] = {
1314487,
},
["Añadir flor de la Marisma de las Pesadillas acurrucada"] = {
1314490,
},
["Añadir seto de Karabor curvo"] = {
1314492,
},
["Añadir seto de Karabor elaborado"] = {
1314494,
},
["Añadir seto de Karabor"] = {
1314496,
},
["Añadir florecimiento de lirio de sombras"] = {
1314498,
},
["Añadir brillaespora Sombra Umbría"] = {
1314500,
},
["Añadir haya de Karabor"] = {
1314502,
},
["Añadir sauce de Sombraluna verdeante"] = {
1314504,
},
["Añadir haya de Bajaluna"] = {
1314506,
},
["[DNT] Fountain Channeling"] = {
1314518,
1314521,
},
["[DNT] Mod Max Health 99%"] = {
1314595,
},
["Añadir yunque alimentado con ánimas"] = {
1314605,
},
["Añadir sigilo de las sílfides nocturnas restaurado"] = {
1314607,
},
["Añadir flor de farol de las sílfides"] = {
1314610,
},
["Añadir arbusto de arboleda celestial"] = {
1314612,
},
["Añadir estandarte de guerra vulpera"] = {
1314614,
},
["Añadir frondasueño celestial en flor"] = {
1314616,
},
["Añadir mesa ramalunar de las sílfides"] = {
1314618,
},
["Orador colérico"] = {
1317884,
},
["Añadir hiedralunar fulgurante pequeña"] = {
1314620,
},
["Añadir caravana vulpera de madera"] = {
1314622,
},
["Añadir barricada improvisada dañada del nómada"] = {
1314624,
},
["Añadir pila de hojas de salvajarboleda"] = {
1314626,
},
["Añadir crisálida ramalunar de las sílfides"] = {
1314628,
},
["Añadir helecho de salvajarboleda exuberante"] = {
1314630,
},
["Añadir calabacino de agua retorcido del nómada"] = {
1314632,
},
["Añadir farol de acero del nómada"] = {
1314634,
},
["Añadir parrilla de hoguera del nómada"] = {
1314636,
},
["Añadir utensilios de servir del nómada"] = {
1314638,
},
["Añadir cojín vulpera rojo largo"] = {
1314640,
},
["Añadir buzón vulpera"] = {
1314642,
},
["Añadir cojín redondo de nómada"] = {
1314644,
},
["Añadir pergamino ramalunar de las sílfides"] = {
1314646,
},
["Añadir forja de acero del nómada"] = {
1314648,
},
["Añadir barricada improvisada fortificada del nómada"] = {
1314650,
},
["Añadir mortero y majadero del nómada"] = {
1314652,
},
["Añadir cuenco de servir cubierto del nómada"] = {
1314654,
},
["Añadir cuenco de servir del nómada"] = {
1314656,
},
["Añadir cántaro de piedra del nómada"] = {
1314658,
},
["Añadir set de cuencos del nómada"] = {
1314660,
},
["Añadir barricada improvisada reforzada del nómada"] = {
1314662,
},
["Añadir nidal de águila ratonera vacío"] = {
1314664,
},
["Añadir pergamino vulpera cerrado"] = {
1314666,
},
["Añadir poste de luz de madera del nómada"] = {
1314668,
},
["Añadir calabacino de agua desgastado del nómada"] = {
1314670,
},
["Añadir calabacino de agua del nómada"] = {
1314672,
},
["Añadir mesa de madera del nómada"] = {
1314674,
},
["Añadir urna de piedra del nómada"] = {
1314676,
},
["Añadir refrigerios del nómada"] = {
1314678,
},
["Añadir cojín vulpera azul"] = {
1314680,
},
["Añadir cojín vulpera negro"] = {
1314682,
},
["Añadir pimpollo estelar"] = {
1314684,
},
["Añadir semilla silvestre durmiente"] = {
1314686,
},
["Añadir caravana vulpera ornamental"] = {
1314688,
},
["Añadir semilla silvestre colgante"] = {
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
["Indumentaria: Atuendo legendario de Rexxar"] = {
1314712,
},
["[DNT] Ritual Summon"] = {
1314714,
1314746,
},
["Caminante bendecido por los loa"] = {
1314715,
},
["Añadir yunque de herrero de caravana"] = {
1314719,
},
["Añadir puerta ramalunar de las sílfides"] = {
1314725,
},
["Añadir árbol de salvajarboleda inclinado"] = {
1314730,
},
["Añadir hiedra de salvajarboleda colgante"] = {
1314732,
},
["Añadir ramalunar celestial exuberante"] = {
1314734,
},
["Añadir orquídea celestial inclinada"] = {
1314736,
},
["Añadir círculo de seta de ánima de las sílfides"] = {
1314738,
},
["[DNT] Big Shield"] = {
1314740,
},
["Agresión a la deriva"] = {
1314745,
1314751,
},
["Armamento loa"] = {
1314756,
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
["Añadir tomo del mar"] = {
1314786,
},
["Añadir Origen de la Mano de Plata"] = {
1314796,
},
["Añadir Breve historia de los titanes"] = {
1314801,
},
["Indumentaria: Apariencia de la criatura vagante del bosque"] = {
1314836,
},
["Veneno endurecido"] = {
1314837,
},
["Indumentaria: Apariencia de la criatura caminante del hielo"] = {
1314839,
},
["Indumentaria: Apariencia de la criatura de ascuas"] = {
1314840,
},
["Indumentaria: Apariencia de la criatura aparecido de la escarcha"] = {
1314841,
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
["Manifestación maldita"] = {
1315041,
},
["Erupción de peste"] = {
1315048,
1315049,
1315050,
},
["[DNT] Zzyg'ee"] = {
1315081,
},
["Pielférrea osuna"] = {
1315082,
1315094,
1315096,
},
["Ojo de lince"] = {
1315084,
1315099,
1315121,
},
["Golpe de halcón"] = {
1315111,
1315115,
},
["Añadir racimo de tréboles de Nagrand"] = {
1315126,
},
["Añadir trigo silvestre de Nagrand"] = {
1315128,
},
["Añadir árbol centinela joven"] = {
1315131,
},
["Añadir árbol centinela de Ogrópolis"] = {
1315133,
},
["Añadir árbol centinela errante"] = {
1315135,
},
["Añadir roble de Bosquespíritu maduro"] = {
1315137,
},
["Añadir tocón de roble de Bosquespíritu"] = {
1315139,
},
["Árbol raíz de árbol centinela"] = {
1315141,
},
["Añadir árbol centinela de la Garganta Enriscada"] = {
1315143,
},
["Añadir lirio de Kalandrios"] = {
1315145,
},
["Añadir planta de Aborius"] = {
1315147,
},
["Añadir roca musgosa de Gordawg"] = {
1315149,
},
["Añadir hiedra de corazón de Nagrand"] = {
1315151,
},
["Añadir árbol centinela de Sonceleste"] = {
1315153,
},
["Añadir zona de hierba de Incineratus"] = {
1315155,
},
["[DNT] Gloombomb"] = {
1315157,
},
["Consumido por el resentimiento"] = {
1315202,
},
["Tratado de la matriarca"] = {
1315208,
},
["Alas de la matriarca"] = {
1315209,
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
["Regeneración espectral"] = {
1315264,
},
["Ocultación en la niebla"] = {
1315266,
},
["Machaque de suelo"] = {
1315268,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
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
["Añadir suelo del bosque del Vergel Eterno"] = {
1315337,
},
["Rondando a la presa"] = {
1315341,
},
["Espectro tambaleante"] = {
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
["Cubo de manzanas de Halloween"] = {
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
["Sombrero de bruja arácnida"] = {
1315440,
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
["Añadir piraña importada misteriosa"] = {
1315492,
},
["[DNT] Bomb Crate Lit"] = {
1315499,
},
["Manos de los perdidos"] = {
1315509,
},
["[DNT] Clear Cosmetic Auras"] = {
1315522,
},
["Añadir estatua de Orgullo de Ventormenta"] = {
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
["Paso sangriento"] = {
1315558,
1315559,
1315560,
},
["[DNT] Crucible - Void Shrine Death"] = {
1315658,
},
["Añadir múrloc de peluche muy querido"] = {
1315668,
},
["Añadir nutrión de peluche muy querido"] = {
1315670,
},
["Añadir nutrióóóón de peluche muy querido"] = {
1315672,
},
["Añadir peluche de pato de la suerte de Lillistrasza"] = {
1315674,
},
["Añadir muñeca de peluche muy querida"] = {
1315676,
},
["Peluche de pato de la suerte de Lillistrasza"] = {
1315691,
},
["Invocar a Zah'ran"] = {
1315704,
},
["Nutrión de peluche muy querido"] = {
1315719,
},
["Prueba del alma"] = {
1315721,
},
["Nutrióóóón de peluche muy querido"] = {
1315728,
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
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["Múrloc de peluche muy querido"] = {
1315766,
},
["Añadir cuadro \"Gnoma Lisa\""] = {
1315776,
},
["Nova de araña"] = {
1315833,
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
["Añadir parrilla abierta Amani"] = {
1315975,
},
["Añadir vela de brujería Amani"] = {
1315977,
},
["Añadir mural Amani antiguo"] = {
1315979,
},
["Añadir aplique Amani corrompido"] = {
1315982,
},
["Añadir canoa con colmillos Amani"] = {
1315984,
},
["Añadir botella de licor de Boralus"] = {
1316040,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["Transformación del compañero de Rexxar"] = {
1316093,
},
["Moneda de reabastecimiento de Valdrakken"] = {
1316100,
},
["Disfraz de Misha"] = {
1316155,
},
["Disfraz de Bufar"] = {
1316156,
},
["Añadir placa indicadora kyriana"] = {
1316161,
},
["Añadir hiedra carmesí arqueada"] = {
1316163,
},
["Añadir raíz retorcida carmesí"] = {
1316165,
},
["Añadir racimo de fluochampiñones de Drustvar"] = {
1316167,
},
["Añadir tocón de roble carmesí corto"] = {
1316169,
},
["Añadir hierba de túmulo marchita"] = {
1316171,
},
["Añadir remate de estante de Drustvar"] = {
1316173,
},
["Añadir pack del Camino Paso Alto nevado"] = {
1316175,
},
["Añadir helecho de bruja exuberante de Drustvar"] = {
1316177,
},
["Añadir roble carmesí marchito"] = {
1316179,
},
["Añadir roble carmesí alto"] = {
1316181,
},
["Añadir roble escarlata de Drustvar"] = {
1316183,
},
["Añadir arbusto espinoso escarlata de Drustvar"] = {
1316185,
},
["Añadir tocón de roble de Drustvar corto"] = {
1316187,
},
["Añadir parche de hojas de Drustvar"] = {
1316189,
},
["Añadir matorral de hojas de Drustvar"] = {
1316191,
},
["Añadir barril de palo hueso abierto"] = {
1316193,
},
["Añadir púa osificada maldraxxi"] = {
1316195,
},
["Añadir silla de palo hueso de respaldo alto"] = {
1316197,
},
["Añadir cristal de ánima maldraxxi"] = {
1316199,
},
["Añadir cuadro de mando protector maldraxxi"] = {
1316201,
},
["Añadir cráneo de bestia astada maldraxxi"] = {
1316203,
},
["Añadir biblioteca de exánime levitante"] = {
1316205,
},
["Añadir pergamino de exánime suspendido"] = {
1316207,
},
["Añadir loto elisio exuberante"] = {
1316209,
},
["Añadir loto de corazón elisio"] = {
1316211,
},
["Añadir flor de corona elisia verdeante"] = {
1316213,
},
["Añadir hierba cenagosa elisia rala"] = {
1316215,
},
["Añadir plumacielo elisia arrastrada por el viento"] = {
1316217,
},
["Añadir arbusto elisio arrastrado por el viento"] = {
1316219,
},
["Añadir hiedra celeste elisia colgante"] = {
1316221,
},
["Añadir arbusto de florbulbosa elisia exuberante"] = {
1316223,
},
["Añadir florbulbosa elisia"] = {
1316225,
},
["Añadir lirio elisio exuberante"] = {
1316227,
},
["Añadir sauce elisio arrastrado por el viento"] = {
1316229,
},
["Añadir florespiral elisia alada"] = {
1316231,
},
["Añadir nenúfar elisio radiante"] = {
1316233,
},
["Añadir hierba elisia arrastrada por el viento"] = {
1316235,
},
["Añadir frondacielo elisia"] = {
1316237,
},
["Añadir horno kyriano alimentado con ánimas"] = {
1316239,
},
["Añadir mantones kyrianos estrechos"] = {
1316241,
},
["Añadir efigie de administrador kyriano"] = {
1316243,
},
["Añadir marcador kyriano"] = {
1316245,
},
["Añadir relicario kyriano rúnico"] = {
1316247,
},
["Añadir estandarte ceremonial kyriano"] = {
1316249,
},
["Añadir plataforma de cristal kyriano ornamentada"] = {
1316251,
},
["Añadir expositor de alquimia venthyr"] = {
1316253,
},
["Añadir tarro de ánima de confesor"] = {
1316255,
},
["Añadir estantería arqueada de Salto del Pecado"] = {
1316257,
},
["Añadir horca del pecador"] = {
1316259,
},
["Añadir prisión del pecador Revendreth"] = {
1316261,
},
["Añadir ventana de Nathria"] = {
1316263,
},
["Añadir cerca venthyr"] = {
1316265,
},
["Añadir poste de cerca venthyr"] = {
1316267,
},
["Añadir mesa de comedor de Salto del Pecado"] = {
1316269,
},
["Añadir ventana de Refugioscuro pequeña"] = {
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
["Añadir charco de lava de obsidiana"] = {
1316298,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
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
["[DNT] Clear Interact Blocker"] = {
1316320,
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
1316448,
1328989,
1332196,
},
["Deliberación de Shadra"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["Sentencia de Shadra"] = {
1316499,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["Tormenta Sagrada"] = {
1316505,
1316506,
1316507,
1316510,
1316512,
1316816,
},
["[DNT] Push Candy"] = {
1316525,
},
["Añadir tótem estridente de los Aletaviento"] = {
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
["Añadir cirilusiones de Ayada"] = {
1316562,
},
["Añadir poza del juicio de los celadores"] = {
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
["Añadir mortero y majadero del experimentador de ónice"] = {
1316633,
},
["Añadir cajones de suministros de la Liga de Expedicionarios"] = {
1316635,
},
["Añadir globo de la Liga de Expedicionarios"] = {
1316637,
},
["Añadir lente de inspección de la Liga de Expedicionarios"] = {
1316639,
},
["Añadir cuerda enrollada de la Liga de Expedicionarios"] = {
1316641,
},
["Añadir cantimplora de la Liga de Expedicionarios"] = {
1316643,
},
["Añadir extensión de juego de goblins reunidos"] = {
1316645,
},
["Añadir baraja de juego de goblins reunidos"] = {
1316648,
},
["Añadir conjunto de dados de grúmel y goblins"] = {
1316650,
},
["Añadir dado de cuatro caras de grúmel y goblins"] = {
1316652,
},
["Añadir contenedor de suministros del cártel vacío"] = {
1316654,
},
["Añadir letrero de escudo de Minahonda iluminado"] = {
1316656,
},
["Añadir linterna de luz de vela de Suramar levitante"] = {
1316658,
},
["Añadir maceta de arcoluz de Suramar"] = {
1316660,
},
["Añadir bandeja de banquete de Suramar"] = {
1316662,
},
["Añadir tablero de investigación de arcanista"] = {
1316664,
},
["Añadir estatua de tenacidad de la Arboleda de los Sueños"] = {
1316666,
},
["Añadir estatua de ferocidad de la Arboleda de los Sueños"] = {
1316668,
},
["Añadir estatua de equilibrio de la Arboleda de los Sueños"] = {
1316670,
},
["Añadir estatua de rebrote de la Arboleda de los Sueños"] = {
1316672,
},
["Añadir aplique de kraken de Canto Tormenta"] = {
1316674,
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
["Maldición de desesperación"] = {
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
["Pisotón divino"] = {
1316820,
1316821,
},
["Ola de convicción"] = {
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
["[DNT] Hidden - Void Shrine - Complete (Void Missiles)"] = {
1316983,
},
["[DNT] Hidden - Void Shrine - Complete"] = {
1316987,
},
["Drust - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1317014,
},
["Añadir gran araña de luces de Dalaran"] = {
1317203,
},
["Añadir paquete prémium con franqueo pagado"] = {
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
["Zarpa de veneno"] = {
1317308,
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
["Tablero de investigación de arcanista"] = {
1317428,
},
["Trozo de alma mítico"] = {
1317439,
},
["Lanza de acechador"] = {
1317449,
},
["Añadir runa de fuego vil del clan Sombraluna"] = {
1317453,
},
["Añadir runa de estrella oscura del clan Sombraluna"] = {
1317455,
},
["Bomba de maleficio"] = {
1317482,
},
["Añadir poste de luz de la Ciudadela Crepuscular"] = {
1317495,
},
["Añadir círculo de runas de cazador de magos azur"] = {
1317510,
},
["Ascensión maldita por el veneno"] = {
1317581,
1317582,
},
["[DNT] Death Checker"] = {
1317585,
},
["Añadir arqueta clásica"] = {
1317682,
},
["Añadir fuente zen de Pandaria"] = {
1317689,
},
["Añadir mesa de trabajo encantada de Ayada"] = {
1317701,
},
["Añadir arco de ritual de los Embaari"] = {
1317707,
},
["Toxic Incubation"] = {
1317723,
},
["Aguijoneo de corazón"] = {
1317753,
1317754,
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
["La mina hace bum"] = {
1317950,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["Resguardo sombrío"] = {
1317994,
1317997,
},
["Camino justo"] = {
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
["El gran bum-bum"] = {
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
["Atadura tóxica"] = {
1318180,
1318181,
},
["Arácnido oscuro"] = {
1318195,
1318197,
1318198,
},
["Manifestación de mimbre"] = {
1318235,
1318239,
1318283,
1321033,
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
["En favoritos"] = {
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
["Conseguir equipo fantasmal"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["Trozo de alma heroico"] = {
1318437,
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
["Negación"] = {
1318467,
1318468,
1320010,
},
["Restabilización explosiva"] = {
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
["Anticuaria"] = {
1318564,
1331608,
},
["Recoger mansión embrujada de Mareasombría"] = {
1318594,
},
["Égida de los Caballeros de sangre"] = {
1318606,
1318612,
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
["Aquelarre"] = {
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
["Indumentaria: Atuendo común de terciopelo de viajero"] = {
1319346,
},
["Indumentaria: Atuendo común de carbón de viajero"] = {
1319347,
},
["Indumentaria: Atuendo común de lino de aldeano"] = {
1319349,
},
["Indumentaria: Atuendo común de lana de aldeano"] = {
1319350,
},
["[DNT] Toad Sleep"] = {
1319372,
},
["Establecer localización segura"] = {
1319417,
},
["Indumentaria: Colección de manto colorido del viajero"] = {
1319448,
},
["Indumentaria: Galería de máscaras de bruja de la espesura maldita"] = {
1319449,
},
["Indumentaria: Sombreros literarios de noble"] = {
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
1319902,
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
["Añadir planta jarra de Zuldazar"] = {
1320032,
},
["Añadir planta trampera de Zuldazar"] = {
1320034,
},
["Añadir palmera de abanico bendecida por los loa"] = {
1320036,
},
["Añadir flor rebosante de Zuldazar"] = {
1320038,
},
["Añadir enredadera emboscadora de Zuldazar"] = {
1320040,
},
["Añadir hiedra estandarte de Zuldazar"] = {
1320042,
},
["Añadir parraíz de Zuldazar en espiral"] = {
1320044,
},
["Añadir parraíz de Zuldazar aferrada"] = {
1320046,
},
["Añadir musgo de pared de los Zanchuli"] = {
1320048,
},
["Añadir palmera de Zuldazar en flor"] = {
1320053,
},
["Añadir palmera de Pa'ku"] = {
1320055,
},
["Añadir floralta de Zuldazar"] = {
1320057,
},
["Añadir árbol de coronespinas de Zuldazar"] = {
1320059,
},
["Añadir surtido de terrafloración de Zuldazar"] = {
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
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["Facultad definitiva"] = {
1320712,
},
["Vale de la Singularidad"] = {
1320729,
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
["Estegodón ancestral armonizado"] = {
1320798,
},
["Estegodón ancestral crepitante"] = {
1320801,
},
["Estegodón de la selva resonante"] = {
1320802,
},
["Estegodón primigenio atronador"] = {
1320803,
},
["[DNT] Murloc Channel"] = {
1320838,
},
["Ghostly Spawn In [DNT]"] = {
1320841,
},
["Pluma desvanecedora de Kinduru"] = {
1320854,
},
["(DNT) Unseelie Prince Controller"] = {
1320920,
},
["Negrigodón"] = {
1320926,
},
["Lump"] = {
1320950,
},
["Verdigodón"] = {
1320954,
},
["Frump"] = {
1320959,
},
["Cancel Convo and Exit Scenario [DNT]"] = {
1320964,
},
["Lanzar lazo"] = {
1320966,
},
["Colega de nieve pequeñín"] = {
1320982,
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
["Monstruo del reino de Drust"] = {
1321035,
},
["Vaina de semillas"] = {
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
["Engendrador"] = {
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
["Mecacaramelo con propulsión de pino de Hiberrrgl"] = {
1321944,
},
["[DNT] Wicker Man Channel"] = {
1321970,
},
["[DNT] Cancel Aura - Agitated Crystal"] = {
1321975,
},
["Añadir ornamento de medianoche"] = {
1322033,
},
["Añadir cama de cabaña acogedora"] = {
1322035,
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
["Añadir jarra de cabaña acogedora"] = {
1322105,
},
["[DNT] Exit Labyrinth"] = {
1322117,
},
["Añadir chimenea de cabaña acogedora"] = {
1322118,
},
["Añadir cama para mascotas de cabaña acogedora"] = {
1322121,
},
["Añadir sofá de cabaña acogedora"] = {
1322123,
},
["Añadir calcetín de cabaña acogedora"] = {
1322125,
},
["Añadir fila de luces amarillas de cabaña acogedora"] = {
1322127,
},
["Añadir cortina de cabaña acogedora"] = {
1322129,
},
["Lleno de oscuridad"] = {
1322131,
},
["Añadir tina de helada hibernal"] = {
1322132,
},
["Añadir trono de helada hibernal"] = {
1322134,
},
["Añadir carámbano pequeño de helada hibernal"] = {
1322136,
},
["Añadir carámbano grande de helada hibernal"] = {
1322138,
},
["Añadir trozo de carámbano de helada hibernal"] = {
1322141,
},
["Añadir muñeco de nieve de helada hibernal"] = {
1322144,
},
["Añadir árbol nevado de helada hibernal"] = {
1322146,
},
["Añadir ventana diurna de cabaña acogedora"] = {
1322148,
},
["Añadir ventana nocturna de cabaña acogedora"] = {
1322150,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["[DNT] Void Rings - 1. Aura Area Trigger"] = {
1322189,
},
["Invocar clamamuertes"] = {
1322193,
},
["[DNT] Head Mason's Tablet"] = {
1322323,
},
["[DNT] Void Rings - 3. Cancel"] = {
1322391,
},
["Torrente odioso"] = {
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
["Añadir fila de luces blancas de cabaña acogedora"] = {
1322726,
},
["Añadir fila de luces azules de cabaña acogedora"] = {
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
["Erupción maligna"] = {
1322896,
1322906,
1322907,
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
["Markeet del Infinito"] = {
1323203,
},
["[DNT] Sound - Test - RTPC - Alternate Power Bar"] = {
1323215,
},
["Añadir escalera de caracol invertida de madera"] = {
1323264,
},
["Añadir cortina elegante con nudo a la izquierda"] = {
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
["Tumores malignos"] = {
1323436,
},
["[DNT] Suppress Speed Limit"] = {
1323443,
},
["Eco de tempesnato"] = {
1323444,
1324713,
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
["Añadir cañón de la Cruzada Escarlata"] = {
1324010,
},
["Añadir escudo de Cruzado Escarlata"] = {
1324012,
},
["Añadir tienda de mando de la Cruzada Argenta"] = {
1324018,
},
["Añadir estandarte de la Cruzada Escarlata"] = {
1324023,
},
["Añadir altar de la Catedral Escarlata"] = {
1324025,
},
["Añadir yunque tallado colmillarr"] = {
1324027,
},
["Añadir tienda de campaña de la Cruzada Argenta"] = {
1324029,
},
["Añadir montones de la biblioteca de Karazhan"] = {
1324032,
},
["Añadir decorado de Romulo y Julianne"] = {
1324037,
},
["Añadir decorado de Caperucita Roja"] = {
1324039,
},
["Añadir decorado del Viaje de Dorothee"] = {
1324044,
},
["[DNT] Boneguard Idle"] = {
1324052,
},
["Añadir réplica de ancestro de piedra"] = {
1324053,
},
["[DNT] Reveal Boneguard"] = {
1324057,
1324076,
},
["Añadir estatua de carnero Ammun'ari"] = {
1324065,
},
["Añadir estatua de halcón Rajh'ari"] = {
1324067,
},
["[DNT] Swamp Beast Dissolve Out"] = {
1324086,
1324089,
},
["[DNT] Reverse Drust Missile"] = {
1324091,
},
["Añadir estatua de chacal Anub'ari"] = {
1324095,
},
["Añadir fuente de pirámide de Ramkahen"] = {
1324104,
},
["Añadir fuente de pescador Aleta de Nácar"] = {
1324111,
},
["Añadir fuente de lotos jinyu"] = {
1324113,
},
["Añadir correo postal jinyu"] = {
1324115,
},
["Añadir farol de hiedra burbujeante Aleta de Nácar"] = {
1324119,
},
["[DNT] Reverse Drust Missiles"] = {
1324132,
},
["Añadir arqueta azsh'ari"] = {
1324133,
},
["Añadir cuna de huevos de dragón de Valdrakken"] = {
1324141,
},
["Añadir huevo de dragón bronce decorativo"] = {
1324146,
},
["Añadir huevo de dragón negro decorativo"] = {
1324151,
},
["Añadir huevo de dragón verde decorativo"] = {
1324153,
},
["Añadir huevo de dragón rojo decorativo"] = {
1324155,
},
["Añadir huevo de dragón azul decorativo"] = {
1324157,
},
["Añadir fuente para servir del Palacio Eterno"] = {
1324159,
},
["Añadir pilar de biblioteca del Palacio Eterno"] = {
1324161,
},
["Añadir poste de luz nazjatari de hiedra coralina"] = {
1324163,
},
["Añadir muñeco de entrenamiento de aspirante kyriano"] = {
1324167,
},
["Añadir arco de necroseñor maldraxxi"] = {
1324170,
},
["Añadir fuente de las sílfides nocturnas con runas"] = {
1324172,
},
["Añadir poste de luz venthyr imbuido de ánima"] = {
1324174,
},
["Añadir arco de pasarela de Valdrakken"] = {
1324178,
},
["Añadir arco de cristal de los Jardines de la Unidad"] = {
1324182,
},
["Añadir aplique de luz marina"] = {
1324377,
},
["Añadir cicatriz de maleficio Aterracorazón"] = {
1324519,
},
["Añadir marcador de runas tallado por los Drust"] = {
1324521,
},
["Añadir pilar de runas tallado por los Drust"] = {
1324523,
},
["Añadir efigie de mimbre Aterracorazón"] = {
1324525,
},
["Añadir mascarón de cobre izquierdo de los Sabiomar"] = {
1324527,
},
["Añadir mascarón de cobre derecho de los Sabiomar"] = {
1324529,
},
["Añadir marcas de maleficio Aterracorazón"] = {
1324532,
},
["Añadir grabados de maleficio Aterracorazón"] = {
1324534,
},
["Añadir anillo de piedra rúnica Aterracorazón"] = {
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
["Añadir luz de cera Aterracorazón"] = {
1324706,
},
["Añadir atrapamaleficios Aterracorazón"] = {
1324709,
},
["Reacción de tempesnato"] = {
1324715,
},
["Exclusion {DNT}"] = {
1324800,
},
["Collect Gift Bow"] = {
1324804,
},
["Añadir guirnalda de luces del Festival de Invierno"] = {
1324808,
},
["Añadir guirnalda larga de luces del Festival de Invierno"] = {
1324813,
},
["Añadir gran obsequio blanco del Festival de Invierno"] = {
1324817,
},
["Añadir calcetín cosido del Festival de Invierno"] = {
1324823,
},
["Añadir caña de caramelo pequeña"] = {
1324828,
},
["Añadir pequeño obsequio verde del Festival de Invierno"] = {
1324831,
},
["Añadir gran obsequio rojo del Festival de Invierno"] = {
1324833,
},
["Añadir regalo envuelto rojo y dorado"] = {
1324835,
},
["Añadir pequeño obsequio rojo del Festival de Invierno"] = {
1324839,
},
["Añadir pequeño obsequio verde envuelto"] = {
1324843,
},
["Añadir telón de teatro del Almirantazgo"] = {
1324845,
},
["Añadir telón de teatro glorioso"] = {
1324847,
},
["Añadir telón de teatro regio"] = {
1324849,
},
["Añadir telón de teatro improvisado"] = {
1324851,
},
["Añadir telón de teatro ligero"] = {
1324853,
},
["Añadir telón de teatro estudiantil"] = {
1324855,
},
["Añadir telón de teatro tradicional"] = {
1324857,
},
["Añadir telón de teatro a rayas"] = {
1324859,
},
["Añadir telón de teatro destrozado"] = {
1324861,
},
["Añadir telón de teatro hecho jirones"] = {
1324863,
},
["Añadir poste de cuerda de caña de caramelo"] = {
1324866,
},
["Añadir cuerda de caña de caramelo"] = {
1324872,
},
["Añadir calcetín de rayas del Festival de Invierno"] = {
1324874,
},
["Añadir trineo invernal ornamentado"] = {
1324880,
},
["Añadir guirnalda del Festival de Invierno"] = {
1324882,
},
["Añadir regalo envuelto negro y dorado"] = {
1324885,
},
["Runa de Potenciación"] = {
1324888,
},
["Añadir caja de regalo negra y dorada"] = {
1324893,
},
["Añadir lazo púrpura para regalo"] = {
1324901,
},
["Runa de Masa crítica"] = {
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
["Añadir muérdago del Festival de Invierno"] = {
1324907,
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
["Indumentaria: kit de cazador Vagayermo"] = {
1325206,
},
["Historias del narrador"] = {
1325221,
1325222,
1325223,
1325224,
},
["Raptor esquelético reanimado"] = {
1325226,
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
["Añadir vela festiva roja"] = {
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
["Indumentaria: Chándal en rojo y verde Grinch"] = {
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
["Añadir espejo maldito de narrador"] = {
1326829,
},
["Añadir espejo de narrador"] = {
1326834,
},
["Añadir espejo sobrenatural"] = {
1326838,
},
["Añadir espejo sanguinario"] = {
1326842,
},
["Añadir encantado"] = {
1326844,
},
["Añadir espejo de sílfide"] = {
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
["Añadir Pepe Plumagrande"] = {
1326956,
},
["Conjuro de Arboleda Salvaje"] = {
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
["Tomo diminuto encantado"] = {
1327156,
},
["Oleada de sabiduría histórica"] = {
1327239,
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
["Añadir madriguera de cabaña helada"] = {
1328437,
},
["Añadir madriguera de cabaña acogedora"] = {
1328439,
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
["Añadir Avanzada de Ventormenta forjada por la Luz"] = {
1329323,
},
["Indumentaria: Armadura de plata brutal"] = {
1329374,
},
["Indumentaria: Armadura de oro brutal"] = {
1329391,
},
["Indumentaria: Armadura de hierro brutal"] = {
1329413,
},
["Indumentaria: Armadura de acero brutal"] = {
1329423,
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
["Añadir figurilla de Renegado de papel"] = {
1309251,
},
["Añadir figurilla de humano de papel"] = {
1309253,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["Comunión del alma-mundo"] = {
1302254,
},
["Destello del alma-mundo"] = {
1302263,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["Añadir habitación Full_Layout_HalloweenManor_Prefab_L01"] = {
1316945,
},
["Añadir mesa grande de Mareasombría"] = {
1317615,
},
["Añadir mesita auxiliar de Mareasombría"] = {
1317618,
},
["Añadir silla de comedor de Mareasombría"] = {
1317620,
},
["Añadir sillón de Mareasombría"] = {
1317626,
},
["Añadir alfombra pequeña de Mareasombría"] = {
1317628,
},
["Añadir alfombra de Mareasombría"] = {
1317630,
},
["Añadir mesa de café de Mareasombría"] = {
1317632,
},
["Añadir gran piano de Mareasombría"] = {
1317634,
},
["Añadir tentáculo de Mareasombría"] = {
1317640,
},
["Añadir ancla de Mareasombría"] = {
1317642,
},
["Añadir velas encantadas de Mareasombría"] = {
1317644,
},
["Añadir araña de luces de Mareasombría"] = {
1317646,
1317653,
},
["Añadir aplique de Mareasombría"] = {
1317650,
},
["Añadir estantería de Mareasombría"] = {
1317655,
},
["Añadir trampilla de Mareasombría"] = {
1317657,
},
["Añadir vela encantada alta de Mareasombría"] = {
1317660,
},
["Añadir vela encantada de Mareasombría"] = {
1317665,
},
["Añadir vela encantada pequeña de Mareasombría"] = {
1317668,
},
["Recoger ventana nocturna de Mareasombría"] = {
1318784,
},
["Recoger ventana diurna de Mareasombría"] = {
1318786,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["Añadir pozo de viento"] = {
1282233,
},
["Añadir campanillas de formavientos"] = {
1282234,
},
["Añadir estandarte shen'dorei"] = {
1282235,
},
["Añadir cortinas de Zephras"] = {
1282236,
},
["Añadir almohada shen'dorei hecha a mano"] = {
1283496,
},
["Cangrejo ermitaño colmillarr"] = {
1293028,
},
["Runa de aumento juramarea"] = {
1295329,
},
["Crear runa de aumento juramarea"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["Palanquín del sire"] = {
1266982,
},
["Indumentaria: Ropa para exteriores de aventurero veterano"] = {
1306128,
},
["Agujero en el hielo"] = {
1294420,
1294446,
},
["Pesca en un agujero en el hielo"] = {
1294463,
},
["[DNT] Ice Fishing Ride Vehicle"] = {
1294465,
},
["Tienda de pesca en hielo colmillarr"] = {
1295126,
},
["Meñique"] = {
1297823,
},
["Lady Escarlata"] = {
1267077,
},
["Delta"] = {
1295658,
},
["Halcón saeta de las Sombras"] = {
1299156,
},
["Indumentaria: Atuendo de magister shen'dorei"] = {
1289402,
},
["Indumentaria: Atuendo de pacificador shen'dorei"] = {
1289407,
},
["Indumentaria: Atuendo de vidente del cielo shen'dorei"] = {
1289417,
},
["Indumentaria: Atuendo de zelote Al'Aketh"] = {
1289419,
},
["Compañero fiel de aventurero veterano"] = {
1309376,
},
["Malicia negra"] = {
1311627,
},
["Pozo de viento shen'dorei"] = {
1309196,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["Añadir fosa de fuego colmillarr"] = {
1309118,
},
["Añadir parrilla colgante colmillarr"] = {
1309123,
},
["Añadir expositor de equipo de pesca colmillarr"] = {
1309127,
},
["Garramanada cerúleo"] = {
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
["Collect Coffer Chomper [DEPRECATED]"] = {
1315800,
},
["Añadir cofre sospechoso"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
database:RegisterSpellData(database.spellDataParts)
database.spellDataParts = nil
