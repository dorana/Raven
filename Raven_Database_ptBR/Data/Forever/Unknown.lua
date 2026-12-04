local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Andar sobre a Água"] = {
1221095,
},
["Debilitar"] = {
1286040,
},
["Disparo de Canhão"] = {
1233831,
},
["Impacto Apeador"] = {
1225051,
1225096,
1225098,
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
["Você é um...! (Pai)"] = {
47912,
},
["Você é um...! (Efeitos3)"] = {
48050,
},
["Aura do Curador"] = {
48200,
},
["Curar Infecção"] = {
48309,
},
["Marcador de Raide 1"] = {
84996,
},
["Marcador de Raide 2"] = {
84997,
},
["Marcador de Raide 3"] = {
84998,
},
["Marcador de Raide 4"] = {
84999,
},
["Marcador de Raide 5"] = {
85000,
},
["Marcador de Raide 6"] = {
171555,
},
["Marcador de Raide 7"] = {
171556,
},
["Marcador de Raide 8"] = {
171557,
},
["Carga Estática"] = {
366719,
},
["Fogo"] = {
1309784,
},
["Clone Real"] = {
370142,
},
["Despawn AQ40 Bonus Difficulty Trigger"] = {
370205,
},
["Cinto da Inoculação"] = {
398115,
},
["Wounded Adventurer Periodic Dummy"] = {
410169,
},
["Efeito de Raiva de Máquina de Guerra"] = {
413302,
},
["Altar dos Loas"] = {
417192,
},
["Altar da Luz"] = {
417856,
},
["Abrir Mão Amiga"] = {
420879,
},
["Ídolo Herético"] = {
421239,
},
["Abrir Geodo de Caveira"] = {
421478,
},
["Equilíbrio"] = {
423212,
},
["Estilhaçar Orbe"] = {
423558,
},
["Redução de Ameaça de Alonso"] = {
424019,
},
["Ordem de Tiro"] = {
424553,
},
["Viajante Misterioso"] = {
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
["Efeito de Ativação do Teste do Tim"] = {
429953,
},
["Seguro de Voo"] = {
431060,
},
["Cancelar Correspondência"] = {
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
["Passo Concluído"] = {
434833,
434834,
434835,
},
["Ritual de Sacrifício das Sombras"] = {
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
["Vazamento de Radiação"] = {
438728,
},
["[DNT] - Radiation Cloud Visual"] = {
439581,
},
["Ritual de Sangue"] = {
446660,
446662,
},
["Teste - Talento de Duelo - Ativar Grupo 1"] = {
445462,
},
["Teste - Talento de Duelo - Ativar Grupo 2"] = {
445463,
},
["Trecho de Fogo"] = {
445578,
469623,
},
["Despertar Dispendioso"] = {
445868,
},
["Graça da Sonhadora"] = {
445871,
},
["[DNT] Vine Open"] = {
445985,
},
["[DNT] Animated Flame Spawn"] = {
446420,
},
["Cutilada Dilacerante"] = {
446666,
},
["Poder de Sangue"] = {
446667,
},
["Talho Venal"] = {
446668,
},
["Feridas Torrentes"] = {
446670,
},
["Obediência Sangrenta"] = {
446671,
},
["Disparada Sanguissedenta"] = {
446673,
},
["[DNT] Morphaz Death Phase"] = {
446898,
},
["[DNT] Nightmare Vines - Spawn Visual Dummy Spell"] = {
447106,
},
["Santuário do Vigia"] = {
449005,
},
["Conversor Onírico"] = {
449200,
},
["Força Ardente"] = {
449932,
},
["[DNT] Beatdown"] = {
453343,
453344,
},
["Evocar Zotl"] = {
458987,
},
["Tormenta Espiritual"] = {
460249,
},
["Conjurar Chama"] = {
462619,
},
["Brasa e Cinzas"] = {
460894,
},
["Grilhões Fumegantes"] = {
461020,
},
["Grilhões Calcinantes"] = {
461057,
461058,
},
["Poço de Magma"] = {
461138,
},
["Ídolo do Sangramento (Urso)"] = {
461305,
},
["Ídolo do Bosque"] = {
461307,
},
["Evocar Siopi"] = {
463365,
},
["[DNT] Complete Syndicate Gossip"] = {
464645,
},
["Recheado de Magma"] = {
465404,
},
["Evocar Estelenn"] = {
466072,
},
["Dispensar Estelenn"] = {
467030,
},
["Role!"] = {
468598,
},
["Destruição Demoníaca"] = {
1219267,
1219269,
},
["Dardejante Silitídeo"] = {
468751,
},
["Evocando"] = {
1278940,
},
["Desaparecimento do Dardejante Silitídeo"] = {
469023,
},
["DNT"] = {
470124,
470856,
},
["Emanações Cáusticas"] = {
1215498,
},
["Conduíte Ardente"] = {
1218499,
},
["Controlador"] = {
1219670,
},
["Ilusão do Tormento"] = {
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
["Subjugado"] = {
1221379,
1223716,
},
["Potencializar Distrito Militar"] = {
1221448,
1221451,
},
["Potencializar Distrito dos Constructos"] = {
1221455,
1221456,
},
["Potencializar Distrito dos Aracnídeos"] = {
1221465,
},
["Potencializar Distrito da Peste"] = {
1221469,
1221470,
},
["Restos Incandescentes"] = {
1231001,
},
["Informado"] = {
1223974,
},
["Libertado!"] = {
1223982,
},
["Entrar no Sonho Esmeralda"] = {
1224067,
},
["Ruínas Perto de Xavian"] = {
1224102,
},
["Cremação"] = {
1228083,
},
["Em Guarda!"] = {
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
["Desprezado pela Luz"] = {
1240329,
},
["Abastecer Caixote"] = {
1308117,
},
["DNT Kill Credit"] = {
1248187,
1282185,
1288184,
},
["Pouso do Eclipse"] = {
1250535,
},
["Área de Fogueira Elemental"] = {
1251381,
},
["Área do Coçador de Cabeça"] = {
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
["Mana Espalhado"] = {
1259125,
},
["Área de Agro"] = {
1260041,
},
["Eyes Test [DNT]"] = {
1264419,
},
["Mod Scale 90-110%"] = {
1264628,
},
["Assimilação"] = {
1269526,
},
["[DNT] Dummy Gossip Spell"] = {
1286504,
},
["Arremesso de Rocha"] = {
1289277,
},
["Break All Equipment"] = {
1290202,
},
["Recompensa de Reputação do Legado"] = {
1293107,
},
["Buraco Negro"] = {
1293990,
},
["Test Spell"] = {
1295286,
},
["Dicas de Interface - Raspão"] = {
1302929,
},
["[DNT] Tarantula Egg Quest Credit"] = {
1309544,
},
["Talismã Rompechamas"] = {
1309678,
},
["Legacy Reputation Reward (Hardcore placeholder)"] = {
1316990,
},
["[DNT] Disarm"] = {
1323995,
},
["Recompensa de Reputação de Legado"] = {
1324722,
},
["Puxão Umbrático"] = {
1331006,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
