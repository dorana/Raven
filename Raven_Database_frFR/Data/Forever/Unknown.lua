local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Marche sur l’eau"] = {
1221095,
},
["Invocation"] = {
1278940,
},
["Tir de canon"] = {
1233831,
},
["Explosion désarçonnante"] = {
1225051,
1225096,
1225098,
},
["Invocation de flammes"] = {
462619,
},
["Débiliter"] = {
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
["Vous êtes un… ! (Parent)"] = {
47912,
},
["Vous êtes un… ! (Effects3)"] = {
48050,
},
["Aura de soigneur"] = {
48200,
},
["Guérison de l’infection"] = {
48309,
},
["Marqueur de raid 1"] = {
84996,
},
["Marqueur de raid 2"] = {
84997,
},
["Marqueur de raid 3"] = {
84998,
},
["Marqueur de raid 4"] = {
84999,
},
["Marqueur de raid 5"] = {
85000,
},
["Marqueur de raid 6"] = {
171555,
},
["Marqueur de raid 7"] = {
171556,
},
["Marqueur de raid 8"] = {
171557,
},
["Charge statique"] = {
366719,
},
["Feu"] = {
1309784,
},
["Clone réel"] = {
370142,
},
["Disparition AQ40 Déclencheur de difficulté bonus"] = {
370205,
},
["Ceinture d’inoculation"] = {
398115,
},
["Wounded Adventurer Periodic Dummy"] = {
410169,
},
["Effet de rage de machine de guerre"] = {
413302,
},
["Autel des Loas"] = {
417192,
},
["Autel de la Lumière"] = {
417856,
},
["Ouvrir la main secourable"] = {
420879,
},
["Idole hérétique"] = {
421239,
},
["Ouvrir la géode crâne"] = {
421478,
},
["Équilibre"] = {
423212,
},
["Fracassement d’orbe"] = {
423558,
},
["Réduction de menace Alonso"] = {
424019,
},
["Appel de votre tir"] = {
424553,
},
["Voyageur mystérieux"] = {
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
["Visuel de sort de test de Tim"] = {
429953,
},
["Assurance de vol"] = {
431060,
},
["Annulation de message"] = {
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
["Étape terminée"] = {
434833,
434834,
434835,
},
["Rituel d’ombre du sacrifice"] = {
434943,
},
["Complete Harold Riggs Tracking Quest (DNT)"] = {
436419,
},
["Complete Nat Pagle Tracking Quest (DNT)"] = {
436425,
},
["Proie"] = {
436431,
},
["Fuite radioactive"] = {
438728,
},
["[DNT] - Radiation Cloud Visual"] = {
439581,
},
["Rituel de sang"] = {
446660,
446662,
},
["Test – Talent de duel – Activation du groupe 1"] = {
445462,
},
["Test – Talent de duel – Activation du groupe 2"] = {
445463,
},
["Gerbe de feu"] = {
445578,
469623,
},
["Éveil coûteux"] = {
445868,
},
["Grâce du rêveur"] = {
445871,
},
["[DNT] Vine Open"] = {
445985,
},
["[DNT] Animated Flame Spawn"] = {
446420,
},
["Enchaînement tranchant"] = {
446666,
},
["Puissance de sang"] = {
446667,
},
["Entaille aux veines"] = {
446668,
},
["Blessures hémorragiques"] = {
446670,
},
["Soumission au sang"] = {
446671,
},
["Sprint de l’esprit sanguinaire"] = {
446673,
},
["[DNT] Morphaz Death Phase"] = {
446898,
},
["[DNT] Nightmare Vines - Spawn Visual Dummy Spell"] = {
447106,
},
["Sanctuaire du guetteur"] = {
449005,
},
["Convertisseur de rêve"] = {
449200,
},
["Force ardente"] = {
449932,
},
["[DNT] Beatdown"] = {
453343,
453344,
},
["Invocation de Zotl"] = {
458987,
},
["Tempête spirituelle"] = {
460249,
},
["Cendre et braise"] = {
460894,
},
["Entraves ardentes"] = {
461020,
},
["Entraves brûlantes"] = {
461057,
461058,
},
["Flaque de magma"] = {
461138,
},
["Idole d’exsanguination (ours)"] = {
461305,
},
["Idole du bosquet"] = {
461307,
},
["Invocation de Siopi"] = {
463365,
},
["[DNT] Complete Syndicate Gossip"] = {
464645,
},
["En fusion jusqu’au coeur"] = {
465404,
},
["Invocation d’Estelenn"] = {
466072,
},
["Disparition d’Estelenn"] = {
467030,
},
["Viens ici !"] = {
468598,
},
["Destruction démoniaque"] = {
1219267,
1219269,
},
["Dard silithide"] = {
468751,
},
["Disparition du dard silithide"] = {
469023,
},
["DNT"] = {
470124,
470856,
},
["Émanations caustiques"] = {
1215498,
},
["Libre !"] = {
1223982,
},
["Conduit enflammé"] = {
1218499,
},
["Contrôleur"] = {
1219670,
},
["Illusion du tourment"] = {
1221135,
},
["Portail"] = {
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
["Subjugation"] = {
1221379,
1223716,
},
["Renforcement du quartier Militaire"] = {
1221448,
1221451,
},
["Renforcement du quartier des Assemblages"] = {
1221455,
1221456,
},
["Renforcement du quartier des Arachnides"] = {
1221465,
},
["Renforcement du quartier de la Peste"] = {
1221469,
1221470,
},
["Au courant"] = {
1223974,
},
["Entrer dans le Rêve d’émeraude"] = {
1224067,
},
["Ruines proches de Xavian"] = {
1224102,
},
["Crémation"] = {
1228083,
},
["Vestige en fusion"] = {
1231001,
},
["En garde !"] = {
1231266,
},
["Dilemme"] = {
1231657,
1231662,
1231663,
},
["[DNT] Portal"] = {
1235104,
},
["Rejet de la Lumière"] = {
1240329,
},
["Remplir la caisse"] = {
1308117,
},
["DNT Kill Credit"] = {
1248187,
1282185,
1288184,
},
["Aire de l’éclipse"] = {
1250535,
},
["Zone du feu de camp élémentaire"] = {
1251381,
},
["Zone de gratte-tête"] = {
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
["Mana éparpillé"] = {
1259125,
},
["Zone de menace"] = {
1260041,
},
["Eyes Test [DNT]"] = {
1264419,
},
["Échelle : 90-110 %"] = {
1264628,
},
["Assimilation"] = {
1269526,
},
["[DNT] Dummy Gossip Spell"] = {
1286504,
},
["Lancer de pierre"] = {
1289277,
},
["Break All Equipment"] = {
1290202,
},
["Récompense de réputation héritée"] = {
1293107,
1324722,
},
["Trou noir"] = {
1293990,
},
["Test Spell"] = {
1295286,
},
["Bulle d’aide de coup dévié"] = {
1302929,
},
["[DNT] Tarantula Egg Quest Credit"] = {
1309544,
},
["Talisman de cassure des flammes"] = {
1309678,
},
["Legacy Reputation Reward (Hardcore placeholder)"] = {
1316990,
},
["[DNT] Disarm"] = {
1323995,
},
["Attraction ombreuse"] = {
1331006,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
