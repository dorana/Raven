local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Camino sobre el agua"] = {
1221095,
},
["Fuego de cañón"] = {
1233831,
},
["Explosión desmontadora"] = {
1225051,
1225096,
1225098,
},
["Debilitar"] = {
1286040,
},
[""] = {
27997,
32837,
32980,
32981,
34320,
34584,
37214,
37655,
38334,
39440,
243798,
243809,
245186,
},
["¡Te has transformado en... ! (Matriz)"] = {
47912,
},
["¡Te has transformado en... ! (Efecto 3)"] = {
48050,
},
["Aura de sanador"] = {
48200,
},
["Curar infección"] = {
48309,
},
["Marca de banda 1"] = {
84996,
},
["Marca de banda 2"] = {
84997,
},
["Marca de banda 3"] = {
84998,
},
["Marca de banda 4"] = {
84999,
},
["Marca de banda 5"] = {
85000,
},
["Marca de banda 6"] = {
171555,
},
["Marca de banda 7"] = {
171556,
},
["Marca de banda 8"] = {
171557,
},
["Carga estática"] = {
366719,
},
["Fuego"] = {
1309784,
},
["Clon real"] = {
370142,
},
["Desaparición de activador de bonus de dificultad de AQ40"] = {
370205,
},
["Cinturón de inoculación"] = {
398115,
},
["Wounded Adventurer Periodic Dummy"] = {
410169,
},
["Efecto de ira de Máquina de guerra"] = {
413302,
},
["Altar de los loa"] = {
417192,
},
["Altar de la Luz"] = {
417856,
},
["Abrir mano amiga"] = {
420879,
},
["Ídolo hereje"] = {
421239,
},
["Geoda de cráneo abierta"] = {
421478,
},
["Equilibrio"] = {
423212,
},
["Destrozaorbes"] = {
423558,
},
["Reducción de amenaza de Alonso"] = {
424019,
},
["Ve al grano"] = {
424553,
},
["Viajero misterioso"] = {
428658,
},
["[DNT] S03 - Rogue 35 Quest - Remove Quest Items"] = {
427931,
},
["[DNT] Summon Gharrik"] = {
428606,
},
["[DNT] S03 - 40 - Hunter 40 Quest - Remove Quest Items"] = {
428687,
},
["Efecto visual del hechizo de prueba de Tim"] = {
429953,
},
["Seguro de vuelo"] = {
431060,
},
["Cancelar correo"] = {
431266,
},
["[DNT] Summer Sapling"] = {
433094,
},
["[DNT] Spring Sapling"] = {
433095,
},
["[DNT] Fall Sapling"] = {
433096,
},
["[DNT] Winter Sapling"] = {
433097,
},
["Paso completado"] = {
434833,
434834,
434835,
},
["Ritual de sacrificio sombrío"] = {
434943,
},
["Complete Harold Riggs Tracking Quest (DNT)"] = {
436419,
},
["Complete Nat Pagle Tracking Quest (DNT)"] = {
436425,
},
["Presa"] = {
436431,
},
["Escape de radiación"] = {
438728,
},
["[DNT] - Radiation Cloud Visual"] = {
439581,
},
["Ritual de sangre"] = {
446660,
446662,
},
["Prueba - Talento de duelo - Activar grupo 1"] = {
445462,
},
["Prueba - Talento de duelo - Activar grupo 2"] = {
445463,
},
["Zona de fuego"] = {
445578,
469623,
},
["Despertar costoso"] = {
445868,
},
["Gracia de la Soñadora"] = {
445871,
},
["[DNT] Vine Open"] = {
445985,
},
["[DNT] Animated Flame Spawn"] = {
446420,
},
["Tajo desgarrador"] = {
446666,
},
["Poder de sangre"] = {
446667,
},
["Tajo en las venas"] = {
446668,
},
["Heridas sangrantes"] = {
446670,
},
["Obediencia a la sangre"] = {
446671,
},
["Carrera enloquecida por la sangre"] = {
446673,
},
["[DNT] Morphaz Death Phase"] = {
446898,
},
["[DNT] Nightmare Vines - Spawn Visual Dummy Spell"] = {
447106,
},
["Santuario del vigía"] = {
449005,
},
["Convertidor de sueños"] = {
449200,
},
["Fuerza ígnea"] = {
449932,
},
["[DNT] Beatdown"] = {
453343,
453344,
},
["Invocar a Zotl"] = {
458987,
},
["Tormenta de espíritus"] = {
460249,
},
["Crear llama"] = {
462619,
},
["Ceniza y pavesa"] = {
460894,
},
["Grilletes humeantes"] = {
461020,
},
["Cadenas agostadoras"] = {
461057,
461058,
},
["Charco de magma"] = {
461138,
},
["Ídolo de desangramiento (oso)"] = {
461305,
},
["Ídolo de la arboleda"] = {
461307,
},
["Invocar a Siopi"] = {
463365,
},
["[DNT] Complete Syndicate Gossip"] = {
464645,
},
["Fundido hasta la médula"] = {
465404,
},
["Invocar a Estelenn"] = {
466072,
},
["Desaparición de Estelenn"] = {
467030,
},
["¡Rueda!"] = {
468598,
},
["Destrucción demoníaca"] = {
1219267,
1219269,
},
["Dardo silítido"] = {
468751,
},
["Invocando"] = {
1278940,
},
["Desaparición de dardo silítido"] = {
469023,
},
["DNT"] = {
470124,
470856,
},
["Emanaciones cáusticas"] = {
1215498,
},
["Conducto ardiente"] = {
1218499,
},
["Controlador"] = {
1219670,
},
["Ilusión del tormento"] = {
1221135,
},
["Portal"] = {
1232227,
1232232,
1242069,
1303218,
},
["[DNT] Spider Webs"] = {
1221137,
},
["[DNT] Aprentice Death"] = {
1221331,
},
["Subyugado"] = {
1221379,
1223716,
},
["Potenciar el Arrabal Militar"] = {
1221448,
1221451,
},
["Potenciar el Arrabal de los Ensamblajes"] = {
1221455,
1221456,
},
["Potenciar el Arrabal Arácnido"] = {
1221465,
},
["Potenciar el Arrabal de la Peste"] = {
1221469,
1221470,
},
["Informado"] = {
1223974,
},
["¡Liberado!"] = {
1223982,
},
["Entrar en el Sueño Esmeralda"] = {
1224067,
},
["Ruinas cerca de Xavian"] = {
1224102,
},
["Cremación"] = {
1228083,
},
["Remanente de magma"] = {
1231001,
},
["¡En guardia!"] = {
1231266,
},
["Enigma"] = {
1231657,
1231662,
1231663,
},
["[DNT] Portal"] = {
1235104,
},
["Desdeñado por la Luz"] = {
1240329,
},
["Cajón de suministros"] = {
1308117,
},
["DNT Kill Credit"] = {
1248187,
1282185,
1288184,
},
["Aterrizaje de eclipse"] = {
1250535,
},
["Zona de fogata elemental"] = {
1251381,
},
["Área de Rascacabezas"] = {
1253106,
},
["(DNT) Coin Area Trigger"] = {
1254358,
1254360,
1254362,
1254364,
1254365,
1254368,
1254369,
1254372,
1254375,
},
["Maná perdido"] = {
1259125,
},
["Área de agro"] = {
1260041,
},
["Eyes Test [DNT]"] = {
1264419,
},
["Mod Scale 90-110%"] = {
1264628,
},
["Asimilación"] = {
1269526,
},
["[DNT] Dummy Gossip Spell"] = {
1286504,
},
["Lanzamiento de roca"] = {
1289277,
},
["Break All Equipment"] = {
1290202,
},
["Recompensa de reputación clásica"] = {
1293107,
},
["Agujero negro"] = {
1293990,
},
["Test Spell"] = {
1295286,
},
["Información sobre los golpes de refilón"] = {
1302929,
},
["[DNT] Tarantula Egg Quest Credit"] = {
1309544,
},
["Talismán rompellamas"] = {
1309678,
},
["Legacy Reputation Reward (Hardcore placeholder)"] = {
1316990,
},
["[DNT] Disarm"] = {
1323995,
},
["Recompensa de reputación de Legado"] = {
1324722,
},
["Tirón umbrío"] = {
1331006,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
