local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Zéphyrus – Scène de fin"] = {
190079,
},
["Traînée de corruption"] = {
190080,
190081,
190083,
},
["Lien incomplet"] = {
190087,
190466,
326503,
326534,
326557,
326561,
326564,
},
["Invocation d’une porte de la mort"] = {
190089,
357779,
357781,
358113,
},
["Special - Frost Death Knight Quest Launch"] = {
190092,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 01"] = {
190093,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 02"] = {
190095,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 03"] = {
190096,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 04"] = {
190097,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 01"] = {
190098,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 02"] = {
190099,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 03"] = {
190100,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 04"] = {
190101,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 01"] = {
190102,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 02"] = {
190103,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 03"] = {
190104,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 01"] = {
190105,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 02"] = {
190106,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 03"] = {
190107,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 04"] = {
190108,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 01"] = {
190109,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 02"] = {
190111,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 03"] = {
190112,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 04"] = {
190113,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 01"] = {
190114,
},
["Ruissecôte : conversation entre les Thornton"] = {
190116,
},
["Allow Phase 2 Spells"] = {
190117,
},
["Allow Phase 3 Spells"] = {
190118,
},
["Attaque de gardeffroi"] = {
190121,
},
["Flèche empoisonnée"] = {
190122,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 02"] = {
190123,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 03"] = {
190124,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 04"] = {
190125,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 05"] = {
190126,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 01"] = {
190127,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 02"] = {
190128,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 03"] = {
190129,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 04"] = {
190130,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 01"] = {
190131,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 02"] = {
190134,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 03"] = {
190135,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 04"] = {
190136,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 05"] = {
190137,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 01"] = {
190138,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 02"] = {
190139,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 03"] = {
190140,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 04"] = {
190141,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 01"] = {
190142,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 02"] = {
190143,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 03"] = {
190144,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 04"] = {
190146,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 01"] = {
190147,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 02"] = {
190148,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 03"] = {
190149,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 01"] = {
190150,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 02"] = {
190151,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 03"] = {
190152,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 04"] = {
190153,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 01"] = {
190154,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 02"] = {
190155,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 03"] = {
190156,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 04"] = {
190157,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 01"] = {
190158,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 02"] = {
190159,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 03"] = {
190160,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 04"] = {
190162,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 05"] = {
190163,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 01"] = {
190164,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 02"] = {
190165,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 03"] = {
190166,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 04"] = {
190167,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 01"] = {
190168,
},
["Charge d’hydroglycérine instable"] = {
190169,
190174,
190175,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 02"] = {
190170,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 03"] = {
190171,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 04"] = {
190172,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 05"] = {
190173,
},
["Havi se transforme en Odyn"] = {
190176,
},
["Instinct sanguinaire"] = {
190177,
204053,
265151,
},
["Transform Trigger"] = {
190178,
},
["Kill Credit: Burn the Candle at Both Ends"] = {
190179,
},
["Acquisition de carte au trésor : jungle de Tanaan"] = {
190180,
},
["Sève magique"] = {
190182,
},
["Ritualist Fel Orb Bunny Ping"] = {
190183,
},
["Death Gate Teleport Prep"] = {
190184,
},
["Chrono de téléportation"] = {
190186,
},
["Legion Scaling Aura"] = {
190188,
},
["Invocation de coffre de récompense"] = {
190189,
195706,
},
["Clé lourde"] = {
190190,
},
["Cosmetic - Fel Missiles"] = {
190191,
},
["Bouclier de répulsion gnome"] = {
190192,
},
["Souffle cauchemardesque"] = {
190193,
190197,
190206,
192754,
197049,
197056,
197503,
204667,
208291,
208292,
215821,
218824,
315440,
412888,
},
["Retour de gangrebâton"] = {
190194,
},
["Lumière d’Elune"] = {
190198,
190202,
191859,
192185,
192602,
208937,
209649,
209747,
224136,
224137,
224138,
224139,
224544,
224579,
224580,
224583,
224585,
224589,
224590,
224593,
224595,
224598,
224599,
224608,
224610,
224629,
224631,
224633,
224635,
224639,
224640,
224641,
224643,
},
["Canalisation de totem"] = {
190199,
},
["Piéger le sabre"] = {
190200,
},
["Transformation : la fureur des cristaux"] = {
190208,
},
["Aura de totem du Cauchemar"] = {
190209,
},
["Devenir ami avec une tortue"] = {
190210,
},
["Aura de Griffelune corrompu"] = {
190211,
},
["Generic - Unarmed Attack Melee Instakill"] = {
190213,
},
["Gryphon Rider Dummy Aura"] = {
190215,
190219,
},
["Ping de chevaucheur de griffons"] = {
190216,
190217,
190221,
190222,
},
["Protection du feu funeste"] = {
190227,
},
["Appel au bombardement !"] = {
190228,
},
["Retraite vengeresse"] = {
190229,
195327,
198793,
198795,
198813,
200899,
218205,
232709,
290291,
290292,
344866,
1227875,
1227882,
1227892,
},
["Prendre son envol"] = {
190236,
196617,
},
["Projectiles explosifs"] = {
190240,
190242,
190243,
190249,
},
["6.2 Shipyard - Replace Destroyer Blueprint"] = {
190241,
},
["[UNUSED]"] = {
190245,
192343,
192382,
192554,
192555,
196678,
282847,
},
["6.2 Shipyard - Replace Blast Furnace Blueprint"] = {
190247,
},
["Attaque en piqué"] = {
190250,
190254,
196618,
196655,
324407,
324408,
},
["Rescue Townie Dummy Ping Self"] = {
190260,
},
["Cœur de dragon des tempêtes"] = {
190276,
},
["Perchoir"] = {
190279,
279916,
466036,
},
["Storm Dragon Heart Lightning FX"] = {
190285,
},
["Secourir un jeune"] = {
190286,
},
["Invocation d’un jeune secouru"] = {
190288,
},
["Départ périodique de jeune secouru"] = {
190290,
},
["Test Charge"] = {
190293,
},
["Invocation de traqueur"] = {
190294,
223867,
},
["Salut de gardienne"] = {
190299,
190318,
},
["Zip"] = {
190302,
190304,
},
["Patte-Radieuse"] = {
190303,
},
["Mythic Phase Combat Channel"] = {
190310,
},
["Shalis Sombrechasse"] = {
190311,
},
["Ascension du Néant"] = {
190313,
190314,
190327,
},
["Tir de brûlure de l’ombre"] = {
190315,
278027,
284051,
330062,
330063,
331254,
331416,
},
["Knockback [Do Not Translate]"] = {
190322,
},
["Arrachage de cœur"] = {
190324,
191217,
},
["Demander au personnage-joueur de lui arracher le cœur"] = {
190328,
},
["Cuvée spéciale d’Helbrim"] = {
190337,
},
["Portail vers Tanaan"] = {
190343,
},
["Bannière d’argent"] = {
190349,
},
["Flèches enduites de peste"] = {
190351,
190353,
190354,
190364,
208027,
208050,
208054,
208055,
289718,
289720,
289721,
289722,
304523,
330071,
330079,
330082,
330095,
331253,
},
["Dummy to Elothir Bunny"] = {
190352,
},
["Cor de guerre de l’Aube d’argent"] = {
190359,
190360,
},
["Nightmare Corruption Spreading Melee ability [PH]"] = {
190361,
},
["Nightmare Corruption Spreading Ranged ability [PH]"] = {
190363,
},
["Subbed in Melee ability [PH]"] = {
190365,
},
["Subbed in Ranged ability [PH]"] = {
190366,
},
["Invocation de Jale"] = {
190369,
190370,
},
["11th Anniversary Test Spell"] = {
190378,
},
["Broyage de masse de givrelettes"] = {
190381,
},
["Broyage de masse d’ignescentes"] = {
190382,
},
["Broyage de masse de dionées de Gorgrond"] = {
190383,
},
["Broyage de masse de bourraches"] = {
190384,
},
["Broyage de masse de sagittaires de Nagrand"] = {
190385,
},
["Broyage de masse d’orchidées de Talador"] = {
190386,
},
["Invocateur -> Mannoroth"] = {
190393,
},
["Conduit sombre"] = {
190394,
190395,
190396,
190397,
},
["Ombre focalisée"] = {
190398,
},
["Toucher de la Légion"] = {
190400,
},
["Cris de démence"] = {
190406,
190407,
},
["Chakram en vol - droite"] = {
190409,
},
["Glaive tournoyant"] = {
190410,
203482,
203639,
290066,
290067,
314491,
},
["Chakram en vol - gauche"] = {
190412,
},
["Régénération d’âme"] = {
190413,
},
["Conducteur d’âme"] = {
190418,
190423,
190424,
215941,
215942,
362298,
362428,
362436,
362437,
},
["Points de vie de l’apparition à 1, état : mort"] = {
190425,
},
["Arrivée du chakram - main droite"] = {
190431,
},
["Arrivée du chakram - main gauche"] = {
190432,
},
["Brume d’ambroisie"] = {
190434,
},
["Lancer de bestiole"] = {
190436,
},
["Area Trigger"] = {
190437,
190438,
197825,
212757,
233540,
250444,
287902,
287903,
287904,
287905,
287906,
287907,
287908,
287909,
287910,
287911,
287912,
287913,
287953,
287954,
287955,
287956,
287957,
287958,
287959,
287960,
287961,
287962,
287963,
287964,
287965,
287966,
326959,
327954,
344233,
414860,
422349,
},
["Siphon de relique"] = {
190442,
},
["Chakram protecteur"] = {
190443,
},
["Déchaînement de mana"] = {
190450,
},
["Dur au mal"] = {
190456,
316778,
1277297,
},
["Soutien des Coursevent"] = {
190457,
378905,
424571,
},
["La porte dérobée"] = {
190465,
},
["Tir ciblé"] = {
190467,
324984,
352501,
352865,
1231995,
},
["Occulus"] = {
190476,
},
["Fragment flottant"] = {
190483,
},
["Soul 01"] = {
190484,
},
["Mousi"] = {
190491,
191226,
},
["Fulmination"] = {
190493,
193777,
260111,
},
["Work"] = {
190496,
},
["Soul 02"] = {
190500,
},
["Soul 03"] = {
190501,
},
["Nether Portal FX"] = {
190502,
},
["Carapace de soins"] = {
190503,
203924,
},
["Corruption bouillonnante"] = {
190506,
190508,
190510,
190511,
190512,
190513,
190518,
190519,
190521,
190524,
190525,
190530,
190589,
190590,
223490,
224114,
224115,
224116,
316036,
316056,
316062,
},
["Renforcement de lave de totem de Tempête"] = {
190507,
},
["Survie du plus fort"] = {
190514,
190515,
203965,
264735,
281195,
400926,
},
["Invocation de portail de Néant"] = {
190517,
},
["Gardien d’âme"] = {
190531,
263535,
310588,
317361,
317984,
318346,
318424,
321415,
324466,
324467,
324470,
327192,
330521,
335791,
335792,
339505,
339506,
364591,
},
["Potion de pustules bouillonnantes"] = {
190532,
},
["Invocation de bébé"] = {
190545,
},
["Dragon Hologram Visual"] = {
190546,
},
["Collecte d’œufs"] = {
190547,
},
["Collecte de morceaux de Murlocs"] = {
190548,
},
["Rulers Hologram Visual"] = {
190549,
},
["Bile"] = {
190551,
190552,
316258,
316259,
},
["Collecte de sacs d’araignées"] = {
190554,
},
["Hologramme du personnage-joueur"] = {
190556,
},
["Summon Kings Controller"] = {
190557,
},
["Cosmetic - Fel Beam"] = {
190558,
236739,
},
["Bocal d’araignées"] = {
190559,
},
["Invocation du roi des guerriers"] = {
190560,
},
["Invocation du roi des mystiques"] = {
190561,
},
["Invocation du roi des chevaucheurs de dragon"] = {
190562,
},
["Invocation de la reine des vierges guerrières"] = {
190563,
},
["Kings Move Trigger"] = {
190564,
},
["Kings Point Trigger"] = {
190565,
},
["Kings Despawn Trigger"] = {
190566,
},
["Démoralisé"] = {
190570,
228466,
},
["Pallas"] = {
190583,
},
["Sourcière Bonnegent"] = {
190584,
},
["Prêtre solaire Vayx"] = {
190585,
},
["Préparatifs de Magnar"] = {
190588,
},
["Porte"] = {
190592,
190593,
190594,
190846,
190847,
190848,
190849,
191220,
191221,
191223,
191224,
229063,
232909,
233475,
253771,
253772,
253773,
253774,
254464,
257872,
334270,
339417,
341339,
344641,
},
["Rédemption d’Ysera"] = {
190595,
},
["Invocation de bête cauchemardesque"] = {
190597,
},
["Traqueur gangrené englouti (cosmétique)"] = {
190600,
},
["Extrait gangrené expérimental"] = {
190603,
},
["Orbe du Brasier infernal"] = {
190604,
190620,
239320,
239323,
239326,
},
["Construction d’un derrick"] = {
190606,
},
["Fel Orb Cosmetics"] = {
190609,
},
["Assaut sur Mardum : explosion du portail de la Légion"] = {
190610,
},
["Toile gangrimprégnée"] = {
190611,
190612,
190613,
192573,
},
["Poison gangrené corrosif"] = {
190616,
},
["Lacis corrompu"] = {
190617,
190624,
192562,
192702,
},
["Poison cauchemardesque"] = {
190622,
},
["Pouvoir temporel"] = {
190623,
},
["Guérison de lien spirituel"] = {
190625,
},
["Création de fagot"] = {
190626,
},
["Sourcière Grossétincelle"] = {
190631,
},
["Tailleroute"] = {
190632,
},
["Enseignements des sabrons : Tailleroute"] = {
190633,
},
["Étendard des Chasseurs de têtes de Vol’jin"] = {
190634,
},
["Etendard de la Main du prophète"] = {
190639,
},
["Etendard des Traquesabres"] = {
190640,
},
["Etendard de l’ordre des Éveillés"] = {
190641,
},
["Armes améliorées par la tempête"] = {
190648,
},
["Armes améliorées par le feu"] = {
190649,
},
["Marque du roi-liche"] = {
190652,
191295,
},
["Semblance de cérémonie de Karabor"] = {
190653,
190657,
},
["Tenue de combat de grunt loup-de-givre"] = {
190655,
190660,
},
["Portail de l’ombre"] = {
190664,
200604,
282718,
297663,
1301482,
1302195,
1303497,
},
["Ardeur"] = {
190668,
},
["Déchirure de l’âme"] = {
190670,
213605,
213606,
213609,
213611,
220893,
272244,
273536,
410598,
410615,
410616,
},
["Drogbar \"Fishing\" Throw"] = {
190671,
196121,
},
["Drogbar \"Fishing\" Smash"] = {
190672,
},
["Rengorgement d’âmes"] = {
190674,
254341,
254347,
},
["Drogbar \"Fishing\" Mouth Fling"] = {
190675,
196123,
},
["Tome kaldorei"] = {
190677,
},
["Faucon-de-feu flamboyant"] = {
190681,
},
["Bébé tigre sauvage"] = {
190682,
},
["Canalisation du roi des mystiques"] = {
190685,
},
["Invocation de source du chaos"] = {
190686,
190726,
},
["Sanglier infernal hirsute"] = {
190690,
},
["Vortex d’âme"] = {
190693,
204462,
204465,
204493,
204499,
206757,
206765,
206883,
206884,
206885,
208581,
295857,
},
["BOT - Stats - Enchants"] = {
190695,
},
["Fracas de corruption"] = {
190697,
190700,
190702,
200538,
200541,
200552,
200559,
251999,
252000,
},
["Source du chaos"] = {
190698,
190703,
190706,
190721,
},
["Invocation d’un contrôleur de dragons"] = {
190707,
},
["Invocation de dragon"] = {
190708,
},
["Poulet enchanté"] = {
190710,
},
["Fureur améliorée"] = {
190712,
},
["Dragons Powered Visual"] = {
190715,
},
["Invocation de Tauren totem-de-sang"] = {
190716,
},
["Traîneau instable"] = {
190720,
},
["Invocation de Baine Sabot-de-Sang"] = {
190729,
326294,
326295,
},
["Invocation du marcheur des esprits Corne-d’Ebène"] = {
190730,
191562,
},
["Mayla est proche"] = {
190731,
191564,
},
["Harnais de guerre"] = {
190732,
193918,
244142,
},
["Maîtrise : Erudit"] = {
190740,
},
["Eye On the Prize: Inquisitor Baleful Dies 01"] = {
190742,
},
["Kings Powered Visual"] = {
190745,
},
["Dragon Roar Trigger"] = {
190749,
},
["Dragon Breath Trigger"] = {
190750,
},
["Volonté déliée"] = {
190751,
},
["Déchirure d’âme"] = {
190753,
},
["Huile d’arme fracasse-gangrène"] = {
190755,
},
["Check for Players Aura - 30 Yards"] = {
190756,
},
["BOT - Universal Potion - 6.x"] = {
190757,
},
["Storm Visual"] = {
190758,
},
["Alimentation de la rune de la mort"] = {
190759,
192559,
},
["Zeradar Spawn Visual"] = {
190760,
},
["Zeradar Focus"] = {
190761,
},
["Zeradar"] = {
190762,
},
["Watchers Powered Visual"] = {
190763,
},
["Onde de choc psionique"] = {
190764,
},
["Bourbidan passif"] = {
190766,
190767,
},
["Activation de l’hologramme"] = {
190773,
},
["Extraction de baume"] = {
190775,
},
["Contingence de Socrethar"] = {
190776,
},
["Ashbringer Credit"] = {
190777,
},
["Palefroi divin"] = {
190784,
220509,
221883,
221885,
221886,
221887,
254471,
254472,
254473,
254474,
276111,
276112,
294133,
317911,
348489,
353094,
363608,
433693,
453804,
1253723,
1253874,
1253881,
1272854,
1289616,
1289617,
},
["Omelette gangrenée au jambon"] = {
190788,
190829,
190834,
},
["Annuler Aveuglement"] = {
190790,
},
["6.1 Legendary Cinematic"] = {
190791,
190792,
},
["Enter the Illidari: Coilskar - Play Scene"] = {
190793,
},
["The Blades of the Fallen Prince Scene End"] = {
190794,
},
["Attrape-cadavres"] = {
190805,
1264787,
1275454,
},
["Chercher la proie"] = {
190809,
190810,
190811,
299843,
},
["Rune Visual"] = {
190814,
320438,
320440,
320441,
320442,
376897,
376902,
376903,
376904,
},
["Explose-charogne"] = {
190816,
},
["Piège du Néant"] = {
190820,
},
["Ténèbres tordues"] = {
190821,
},
["Costume de Gnoll"] = {
190826,
},
["Lame-tonnerre gonflable"] = {
190831,
},
["Costume exquis : « VanCleef »"] = {
190837,
},
["Crédit de 3%"] = {
190839,
},
["Crédit de 2%"] = {
190840,
193190,
},
["Enter the Illidari: Shivarra - Play Scene"] = {
190851,
},
["Héritage des Coursevent"] = {
190852,
190854,
406425,
406449,
},
["Appel des tempêtes"] = {
190863,
190865,
190881,
266977,
266978,
278582,
285259,
392382,
},
["Rencontrer Irion"] = {
190864,
},
["Mot de coup critique"] = {
190866,
190992,
191009,
},
["Mot de hâte"] = {
190867,
190993,
191010,
},
["Mot de Maîtrise"] = {
190868,
190994,
191011,
},
["Mot de polyvalence"] = {
190869,
190995,
191012,
211546,
},
["Lien de coup critique"] = {
190870,
190996,
191013,
},
["Lien de hâte"] = {
190871,
190997,
191014,
},
["Lien de Maîtrise"] = {
190872,
190998,
191015,
},
["Lien de polyvalence"] = {
190873,
190999,
191016,
},
["Mot de Force"] = {
190874,
191000,
191017,
},
["Mot d’Agilité"] = {
190875,
191001,
191018,
},
["Mot d’Intelligence"] = {
190876,
191002,
191019,
},
["Lien de Force"] = {
190877,
191003,
191020,
},
["Lien d’Agilité"] = {
190878,
191004,
191021,
},
["Lien d’Intelligence"] = {
190879,
191005,
191022,
},
["Chain Dummy Beam"] = {
190880,
},
["Kill Credit: Ebyssian"] = {
190885,
},
["Invocation du seigneur Maxwell Tyrosus"] = {
190886,
216037,
216261,
},
["Marque de la griffe"] = {
190888,
190892,
190909,
191006,
191023,
},
["Marque de l’armée lointaine"] = {
190889,
190893,
191007,
191024,
191380,
},
["Marque du Satyre caché"] = {
190890,
190894,
191008,
191025,
191080,
191259,
},
["Corne de Helheim"] = {
190895,
190896,
190906,
190911,
190916,
190920,
},
["Tir cauchemardesque"] = {
190897,
},
["Lancer de lame"] = {
190898,
191026,
191029,
418790,
418791,
418792,
},
["Invocation de Chêneau Buffle-de-Fer"] = {
190902,
190903,
},
["Bénédiction de Yotnar"] = {
190904,
190905,
},
["Crédit de l’épreuve de la puissance"] = {
190908,
},
["Voir Lalla Richebrocart se téléporter"] = {
190912,
},
["Forme fantomatique"] = {
190917,
199738,
199745,
207886,
267978,
},
["Apparition d’esprit vrykul (cosmétique)"] = {
190918,
},
["Orbes gardiens"] = {
190919,
190921,
190940,
190942,
},
["Puissance déliée"] = {
190922,
190923,
424385,
424388,
},
["Aura ténébreuse rouge"] = {
190924,
},
["Invocation de familier araignée"] = {
190926,
},
["Mort du défenseur des Titans"] = {
190930,
},
["Tenir la tête de Yotnar"] = {
190939,
},
["Lancer la tête de Yotnar"] = {
190941,
},
["Suivi de scènes"] = {
190944,
190964,
},
["Create Area Trigger - XP"] = {
190946,
},
["Invocation du Dieu-Roi"] = {
190947,
},
["Portail du Dieu-Roi"] = {
190948,
},
["Faveur du collecteur"] = {
190949,
190954,
},
["Faveur du gemmologue"] = {
190950,
190955,
},
["Faveur du glaneur"] = {
190951,
190956,
},
["Faveur du boucher"] = {
190952,
190957,
},
["Create Area Trigger - Rep"] = {
190961,
},
["Create Area Trigger - Artifact XP"] = {
190962,
},
["Create Area Trigger - Trade Mats"] = {
190963,
},
["Téléportation vers la petite grotte depuis la caverne des épreuves"] = {
190967,
190983,
196790,
},
["Breuvage mystérieux"] = {
190968,
},
["Breuvage mystérieux retiré"] = {
190969,
},
["Herboristerie accélérée"] = {
190970,
255034,
},
["Minage accéléré"] = {
190971,
255037,
},
["Faux des âmes"] = {
190972,
190975,
205350,
306771,
327967,
333722,
343593,
343597,
343599,
343601,
343603,
},
["Dépeçage plus rapide"] = {
190973,
},
["Levé accéléré"] = {
190974,
255039,
},
["Sanglier gangrené mort-défense"] = {
190977,
},
["Poing à poing drogbar"] = {
190980,
},
["Herboristerie de Legion"] = {
190988,
265832,
},
["Minage de Legion"] = {
190989,
265850,
},
["Dépeçage de Legion"] = {
190990,
265868,
},
["Levé de Legion"] = {
190991,
},
["Activation de la Sanssaint"] = {
191036,
},
["Activation du Voile d’hiver"] = {
191040,
},
["Désactiver les fêtes"] = {
191041,
},
["Flèche de vent"] = {
191043,
382670,
386016,
386017,
386020,
386023,
386035,
386037,
392151,
},
["Contrôleur de puissance lunaire"] = {
191046,
},
["test spell for patt"] = {
191047,
},
["Appel du chasseur"] = {
191048,
191070,
191323,
210642,
301722,
},
["Course nautique"] = {
191049,
},
["Statue endormie"] = {
191054,
191821,
},
["Appel du chasseur périodique"] = {
191060,
},
["Barrage de flèches de vent"] = {
191061,
},
["Shadowy Ghost Cosmetic Spell Blue"] = {
191065,
},
["Batteur tauren"] = {
191069,
},
["Chaudron enchanté"] = {
191071,
191074,
},
["Torche enchantée"] = {
191072,
191075,
},
["Plume enchantée"] = {
191073,
191076,
},
["Cogneur tellurique"] = {
191077,
222924,
},
["Brasero de lumière tellurique"] = {
191078,
223297,
},
["Prise d’armes"] = {
191084,
191090,
},
["INTERNAL BOT - 10 Minute Drain"] = {
191085,
},
["Dégoulinement"] = {
191087,
},
["Bannissement vers le Tréfonds"] = {
191088,
},
["Give Me Sight Beyond Sight: Clear Spectral Sight Cooldown"] = {
191092,
},
["Give Me Sight Beyond Sight: Cancel Periodic Trigger Aura"] = {
191096,
},
["Lancer en rafale"] = {
191102,
},
["Écho des Titans"] = {
191103,
},
["Velhari la Despote du Voile d’hiver"] = {
191105,
},
["Écho de Helheim"] = {
191106,
},
["The Merry Reaver"] = {
191107,
},
["Écho de la tempête"] = {
191108,
},
["Invocation de Navarrogg"] = {
191109,
191110,
192536,
192537,
206897,
206898,
233558,
233559,
},
["Give Me Sight Beyond Sight: Jace Darkweaver Option 1 Gossip"] = {
191126,
},
["Tempêtes tourbillonnantes"] = {
191127,
191149,
191160,
191162,
210845,
},
["Ancien massacreur du Voile d’hiver"] = {
191128,
},
["Ancien messager du Voile d’hiver."] = {
191129,
},
["Ancien souverain du Voile d’hiver."] = {
191130,
},
["Attaque de la meute de loups : provocation de bestiole 01"] = {
191133,
},
["Boule de neige sauvage"] = {
191135,
},
["Conversation à l’autel des esprits"] = {
191142,
195622,
},
["Invisibilité magique générique"] = {
191143,
},
["Sauvetage des enfants"] = {
191145,
},
["Attaque de la meute de loups : provocation de bestiole 02"] = {
191147,
},
["Invocation de Mayla Haut-Roc"] = {
191148,
207991,
},
["Offrande sacrificielle"] = {
191151,
358607,
358617,
358618,
358620,
358621,
},
["Esprit de Morashu"] = {
191152,
},
["OLD - Teleport Warrior to Suicide Mission"] = {
191154,
},
["Escorte corne-d’ébène – Contrôle"] = {
191155,
191156,
},
["Drainage de lumière d’orbe"] = {
191159,
191166,
191169,
191171,
},
["Invocation d’orbe gangrené"] = {
191161,
},
["Bestioles dispersantes"] = {
191163,
196973,
},
["Boule à neige"] = {
191165,
219624,
219626,
219643,
219644,
219645,
246235,
246236,
253969,
253973,
1216698,
},
["Escorte corne-d’ébène – Nettoyage"] = {
191172,
},
["Poids drogbar – Développé épaules"] = {
191173,
},
["Gangrinvisibilité"] = {
191174,
191175,
},
["Pétoire endothermique"] = {
191176,
},
["Kill Credit: Spoke with Odyn"] = {
191178,
},
["Règles de tournoi actives"] = {
191180,
},
["Rafale de neige"] = {
191181,
},
["Rampante gangrenée : descente de la toile du plafond"] = {
191183,
},
["Nova de tempête"] = {
191186,
191187,
382434,
382449,
385120,
390463,
390464,
390465,
},
["Cœur enflammé"] = {
191192,
191193,
},
["Costume exquis : « Aile de mort »"] = {
191194,
},
["Costume de gargouille"] = {
191204,
191210,
},
["Costume de nérubien"] = {
191205,
191211,
},
["Costume de nécrophage"] = {
191206,
191208,
},
["Balayage flamboyant"] = {
191207,
233048,
252005,
288368,
},
["Jus de pomme pétillant"] = {
191212,
},
["Boule de neige jaune"] = {
191214,
},
["Illusion : Emprise de l’hiver"] = {
191215,
217452,
},
["Escorte du chef – Nettoyage"] = {
191218,
},
["« Petit jovial »"] = {
191219,
},
["Owl Statue Visual"] = {
191235,
191287,
191297,
},
["Initiation à la forge tellurique"] = {
191237,
},
["Cosmetic - Emote - Eat Cookie"] = {
191242,
},
["Forge tellurique pour débutants"] = {
191243,
},
["Vitesse des val’kyrs"] = {
191245,
},
["Bannissement d’Aile de mort"] = {
191254,
194994,
},
["Create Shipment - Shipyard - Destroyer - Tutorial 2"] = {
191256,
191372,
},
["Supprimer les boutons d’action de Valgrinn"] = {
191257,
},
["Apparition de diablotin du Cauchemar"] = {
191262,
},
["Cosmetic - Bomb in Disguise"] = {
191277,
},
["Cosmetic - Dynamite Robot"] = {
191280,
},
["Nitrate de fer"] = {
191282,
},
["Cor de vaillance"] = {
191284,
228012,
228871,
228874,
},
["Cadeau bizarre"] = {
191285,
191291,
191298,
191299,
},
["Mortier enflammé"] = {
191289,
191290,
},
["Activation des combattants festifs"] = {
191300,
},
["Activation des lumières de la Sanssaint"] = {
191301,
},
["Activation des invités fantômes"] = {
191302,
},
["Activation des breuvages de sorcière"] = {
191303,
},
["Activation des bestioles grouillantes"] = {
191304,
},
["Colis de fête Illuminations"] = {
191305,
},
["Arbres et cadeaux"] = {
191306,
},
["Luges et lanceurs de boules de neige"] = {
191307,
},
["Gardes et Criswold"] = {
191308,
},
["Gui et chaussettes"] = {
191309,
},
["Serviteur de Grognus"] = {
191314,
},
["Orders for Your Captains: Play Scene - Ashtongue"] = {
191315,
},
["Cor de Valhallas"] = {
191318,
191322,
191327,
},
["Plan : Cuirasse en tellurium"] = {
191324,
},
["Souffle de corruption"] = {
191325,
191326,
199329,
199332,
337741,
339393,
339397,
339398,
1305395,
},
["Plans : Gantelets en tellurium"] = {
191330,
},
["Plan : Plaques de sabot en tellurium"] = {
191331,
},
["Kill Credit: Naval Equipment Gossip"] = {
191333,
},
["Maîtrise : Compagnon de chasse"] = {
191334,
},
["Compagnon de chasse"] = {
191335,
191336,
201096,
376280,
},
["Liste de plans : Forge tellurique avancée"] = {
191338,
},
["Tueur rapide"] = {
191339,
191342,
},
["Spirit Bomb Effect"] = {
191340,
},
["Décharge d’énergie des Arcanes"] = {
191343,
},
["Vault Credit"] = {
191346,
},
["Kill Credit: Forged Weapon"] = {
191347,
},
["Plans : Garde-bras en tellurium"] = {
191348,
},
["Colère de cristal"] = {
191350,
},
["Etat de vol du seigneur de l’effroi"] = {
191351,
},
["Plans : Grèves en tellurium"] = {
191354,
},
["Léchage des blessures"] = {
191379,
235060,
},
["Éclats perforants"] = {
191395,
191396,
191417,
191418,
191422,
226291,
226296,
226303,
226304,
226305,
259959,
259960,
370764,
370765,
},
["Ruse bestiale"] = {
191397,
},
["Jouer la scène : discours funéraire Gryan Tirion"] = {
191398,
191399,
},
["Orders for Your Captains: Play Scene - Coilskar"] = {
191400,
},
["Tir instinctif"] = {
191401,
},
["Orders for Your Captains: Play Scene - Shivarra"] = {
191402,
},
["Grondement gangrené"] = {
191403,
},
["Lancer de boule – Vérification"] = {
191404,
},
["Convocation royale"] = {
191405,
191467,
},
["Férocité bestiale"] = {
191413,
},
["Ténacité bestiale"] = {
191414,
},
["Lever une armée des morts"] = {
191415,
},
["Rayon de tourment"] = {
191416,
},
["Voile fatal"] = {
191419,
334949,
},
["Grésillement gangrené"] = {
191423,
},
["Send Order Formation Celebration Event"] = {
191424,
},
["Petit cendregueule"] = {
191425,
},
["Play Scene: Death Knight - Order Pronouncement Speech"] = {
191426,
},
["Invocation de Svena"] = {
191431,
},
["Repliez-vous !"] = {
191436,
191437,
191439,
},
["Toucher infect"] = {
191442,
390275,
390276,
},
["Nettoyage des clones"] = {
191445,
},
["Pan, pan, pan !"] = {
191447,
191448,
191468,
},
["Mod Scale 95-120%"] = {
191450,
},
["Arrêtez le bombardement : feu de dévastateur de la Légion"] = {
191454,
},
["Quest Credit - Leyweaver Erenyi"] = {
191458,
},
["Forge tellurique corne-de-fer"] = {
191462,
},
["Apparition de danse-lames"] = {
191463,
},
["Rune de Vantus : Ursoc"] = {
191464,
192808,
192860,
192891,
208843,
},
["Survol"] = {
191465,
},
["Renforts illidari"] = {
191466,
236780,
237196,
238015,
},
["Saut vers Dalaran"] = {
191473,
191474,
},
["Saut céleste du guerrier - Visuel d’impact"] = {
191477,
},
["Libération du seigneur de bataille Gaardoun"] = {
191481,
},
["INTERNAL BOT - 5 Minute Drain"] = {
191482,
},
["Porteur de peste"] = {
191485,
},
["La croisade enténébrée"] = {
191488,
},
["Châtier l’incroyant"] = {
191492,
191494,
265147,
269357,
},
["Secousse sismique"] = {
191499,
419868,
419873,
419888,
419897,
},
["Check if Docks are Already Built"] = {
191500,
},
["Imprégné de lave"] = {
191504,
},
["Décharge de lumière"] = {
191508,
228216,
235877,
358410,
},
["Elémentaliste"] = {
191512,
},
["Cosmetic - Emote - Eat Snowball"] = {
191518,
},
["Sujet : généralissime Darion Mograine"] = {
191521,
},
["Maîtrise : Compagnons-liges"] = {
191528,
191529,
},
["Black Hole Knockback"] = {
191536,
},
["Annulation de mêlée"] = {
191541,
191585,
230045,
296344,
301621,
},
["Helheim"] = {
191542,
191543,
191558,
191559,
191560,
191806,
191835,
191849,
194496,
196024,
196025,
201147,
203081,
203154,
},
["As de Domination"] = {
191545,
},
["Engrais effroyable"] = {
191546,
},
["Deux de Domination"] = {
191548,
},
["Trois de Domination"] = {
191549,
},
["Quatre de Domination"] = {
191550,
},
["Cinq de Domination"] = {
191551,
},
["Six de Domination"] = {
191552,
},
["Sept de Domination"] = {
191553,
},
["Huit de Domination"] = {
191554,
},
["Suite de Domination"] = {
191563,
191654,
},
["Durabilité mortelle"] = {
191565,
},
["Arrêtez le bombardement : état gelé de dévastateur"] = {
191568,
},
["Protection des éléments"] = {
191569,
},
["Guérison chamanique"] = {
191580,
191582,
191591,
},
["Apparition de Saris maléfique"] = {
191583,
},
["Endurance impie"] = {
191584,
389682,
},
["Peste virulente"] = {
191587,
263691,
441277,
},
["Tatouages runiques"] = {
191592,
191593,
191594,
224466,
224467,
224468,
239106,
239107,
},
["Cauchemar enchevêtré"] = {
191596,
},
["Harmonisation terrestre"] = {
191598,
},
["Détruire les racines"] = {
191601,
},
["As de Flammes infernales"] = {
191603,
},
["Deux de Flammes infernales"] = {
191604,
},
["Trois de Flammes infernales"] = {
191605,
},
["Quatre de Flammes infernales"] = {
191606,
},
["Cinq de Flammes infernales"] = {
191607,
},
["Six de Flammes infernales"] = {
191608,
},
["Sept de Flammes infernales"] = {
191609,
},
["Huit de Flammes infernales"] = {
191610,
},
["Suite de Flammes infernales"] = {
191611,
191655,
},
["Casse-bock"] = {
191614,
},
["As de Promesses"] = {
191615,
},
["Deux de Promesses"] = {
191616,
},
["Trois de Promesses"] = {
191617,
},
["Quatre de Promesses"] = {
191618,
},
["Cinq de Promesses"] = {
191619,
},
["Six de Promesses"] = {
191620,
},
["Sept de Promesses"] = {
191621,
},
["Huit de Promesses"] = {
191622,
},
["Suite de Promesses"] = {
191623,
191656,
},
["As d’Immortalité"] = {
191624,
},
["Deux d’Immortalité"] = {
191625,
},
["Trois d’Immortalité"] = {
191626,
},
["Quatre d’Immortalité"] = {
191627,
},
["Cinq d’Immortalité"] = {
191628,
},
["Six d’Immortalité"] = {
191629,
},
["Sept d’Immortalité"] = {
191630,
},
["Huit d’Immortalité"] = {
191631,
},
["Suite d’Immortalité"] = {
191632,
191657,
},
["Terreur-du-ciel majestueuse"] = {
191633,
},
["Gardien des tempêtes"] = {
191634,
205495,
214440,
214864,
320137,
350247,
383009,
392714,
392763,
},
["Portail vers le monde souterrain"] = {
191636,
191637,
},
["Guide de Draenor"] = {
191645,
329284,
},
["Apprendre Guide de Draenor"] = {
191646,
},
["Départ de chasseur de démons"] = {
191649,
193284,
223536,
},
["Invocation d’Adaira Forge-née"] = {
191658,
},
["Carte de Sombrelune de la Légion"] = {
191659,
192859,
192890,
},
["Aura de mélange"] = {
191661,
},
["Enter the Illidari: Summon Ashtongue Stalker"] = {
191662,
},
["Enter the Illidari: Shivarra - Soul Missiles 02"] = {
191664,
},
["The Gauntlet Event: Devastator Bombardment to Random StringID 01"] = {
191666,
},
["Bombardement du dévastateur"] = {
191667,
243699,
243700,
245035,
245036,
246223,
246231,
250915,
250916,
251186,
251205,
1238442,
},
["Place aux Illidari : invocation de mande-mers glissentaille"] = {
191668,
},
["Evènement du Défi : bombardement du dévastateur sur le joueur"] = {
191669,
},
["Place aux Illidari : invocation de destructrice shivarra"] = {
191671,
},
["Puanteur"] = {
191672,
191673,
1221268,
},
["Plan : Sangle en tellurium"] = {
191674,
},
["The Invasion Begins: Banner Planted Client-Side Scene"] = {
191677,
},
["Aura d’œuf de Harpie éclos"] = {
191679,
},
["Écraser l’œuf de Harpie éclos"] = {
191681,
},
["Éruption virulente"] = {
191685,
},
["Lancer d’anneau de pierre"] = {
191689,
},
["Plans : Bottes en tellurium"] = {
191690,
},
["Flamme de bougie violette"] = {
191695,
197784,
},
["Luménite : abandon"] = {
191699,
205642,
},
["Liste de plans : Forge tellurique de grand maître"] = {
191704,
},
["Utiliser le canoë"] = {
191714,
},
["Fureur des tempêtes"] = {
191717,
},
["Attraction gravitationnelle"] = {
191719,
191721,
205984,
214167,
214335,
1263403,
1263449,
1278245,
},
["Guerre"] = {
191728,
327096,
},
["Pestilence"] = {
191729,
233614,
233631,
277234,
316278,
316279,
327093,
333413,
344716,
},
["Armée des damnés"] = {
191731,
276837,
317776,
1242294,
},
["Chatoiement"] = {
191738,
212653,
227422,
227423,
228521,
228524,
236645,
1294067,
},
["Double damnation"] = {
191741,
},
["Repeat Cast Arcane Intellect"] = {
191744,
},
["Fléau des mondes"] = {
191747,
191748,
},
["Giant Growth - 200%"] = {
191749,
},
["Nécrobombe"] = {
191758,
},
["Invocation d’une horreur titubante"] = {
191759,
},
["Le Traîne-Pieds"] = {
191760,
},
["Ping éclaireur"] = {
191763,
},
["Vent descendant"] = {
191769,
191770,
390865,
},
["Vent ascendant"] = {
191771,
191772,
},
["6.2 Shipyard - Tutorial Part 4 - Summon - Alliance"] = {
191776,
191796,
},
["Mod Scale 200%"] = {
191779,
},
["Conversation avec Vethir"] = {
191780,
},
["Invocation d’Arator"] = {
191782,
1232071,
1232073,
1232341,
},
["Gardienne blessée"] = {
191788,
},
["7.0 Dalaran - Apply Adverts to Player"] = {
191791,
},
["Duel 2"] = {
191793,
},
["Idoles de peste"] = {
191795,
191810,
},
["Esprits gangrenés"] = {
191800,
191892,
201173,
207971,
234152,
240327,
240329,
240340,
},
["Vethir Talk Trigger"] = {
191801,
191802,
193485,
193493,
},
["Elu d’Azsuna"] = {
191808,
},
["Elu de Val’sharah"] = {
191809,
},
["Elu de Tornheim"] = {
191812,
},
["Elu de Haut-Roc"] = {
191813,
},
["Activer la tribune Pluie"] = {
191815,
},
["Activer la tribune Foudre"] = {
191816,
},
["Etat de faim de Silgryn"] = {
191817,
},
["Explosion du pont"] = {
191819,
},
["Fantôme endormi"] = {
191820,
},
["Déflagration furieuse"] = {
191823,
202765,
216833,
},
["Crâne de donneur d’ordres"] = {
191824,
201095,
},
["Etat de faim de Thalyssra"] = {
191825,
},
["Frappe de pierre éclair "] = {
191826,
},
["Destruction de l’épandeur de corruption"] = {
191827,
207501,
},
["7.0 Dalaran - Angry Dog"] = {
191828,
},
["Encore plus d’esprit !"] = {
191830,
},
["Grapple Credit"] = {
191831,
},
["7.0 Dalaran - Rince Winded - Summon Angry Dog"] = {
191832,
},
["Frappe de pierre éclair"] = {
191834,
191836,
191852,
191854,
},
["Despawn Non-Holiday Guards"] = {
191838,
},
["Chercher un tank"] = {
191842,
},
["Gerbe du souvenir"] = {
191846,
},
["Shieldmaiden Spawn Cosmetics"] = {
191851,
},
["Flammes furieuses"] = {
191853,
202919,
394044,
394045,
394073,
},
["Blessure toxique"] = {
191855,
},
["Flaque toxique"] = {
191856,
191858,
1285495,
1286082,
1286084,
1286086,
},
["7.0 Dalaran - Angry Dog Interact"] = {
191860,
},
["Pouvoir du Maelström"] = {
191861,
191877,
},
["Molten Regeneration [NEEDS VISUAL]"] = {
191862,
},
["Bannière de la Lame d’ébène"] = {
191864,
},
["Pas de crâne"] = {
191872,
},
["Invocation de Rosalyn"] = {
191874,
},
["Rosalyn est proche"] = {
191875,
},
["Le confinement des démons : affaiblissement démoniaque 02"] = {
191879,
},
["Le confinement des démons : affaiblissement démoniaque 01"] = {
191880,
},
["Penta-frappe"] = {
191883,
191884,
191885,
},
["Rafale de lames"] = {
191893,
241954,
241955,
241956,
},
["Bourrasque de brume"] = {
191894,
328748,
343819,
347647,
},
["Animation Test - ArtMainLoop"] = {
191895,
192574,
},
["Olmyr The Enlightned - Spawn Cosmetics"] = {
191899,
},
["Coquille dentelée"] = {
191904,
},
["Pioche de Ronos"] = {
191910,
},
["Animation Test - ArtFistsLoop"] = {
191912,
192575,
},
["Animation Test - ArtDualLoop - Glaives"] = {
191913,
},
["Animation Test - ArtBowLoop"] = {
191914,
192577,
},
["Sucre d’orge"] = {
191920,
},
["Death Knight - Order Formation"] = {
191921,
},
["Transform: Earth Sunderer"] = {
191923,
},
["Renforcement mystique : sacré"] = {
191924,
192133,
192152,
},
["Effet de la rune"] = {
191926,
},
["Lance perforante"] = {
191927,
191946,
191975,
191977,
192094,
193183,
268796,
1302943,
1302944,
1302945,
1302946,
1302948,
},
["Solsten - Spawn Cosmetics"] = {
191932,
192147,
},
["Salut d’Amal’thazad"] = {
191936,
191984,
},
["Apprivoiser Arru"] = {
191937,
},
["Salut de dame Alistra"] = {
191939,
191986,
},
["Salut du seigneur Thorval"] = {
191940,
191985,
},
["Sombres frappes"] = {
191941,
204151,
215658,
215659,
363073,
},
["Technique de minage : gisement de tellurium"] = {
191943,
191947,
191950,
},
["Technique de minage : veine de tellurium"] = {
191944,
191951,
191952,
},
["Technique de minage : tellurium vivant"] = {
191945,
191953,
191954,
},
["Sombre frappe"] = {
191948,
191949,
},
["Explosion infecte"] = {
191955,
191974,
194242,
201714,
214720,
214721,
215589,
215590,
215591,
215592,
215593,
},
["Technique de minage : gisement de gangreschiste"] = {
191956,
191957,
191958,
},
["Technique de minage : veine de gangreschiste"] = {
191959,
191961,
191963,
},
["Lance barbelée"] = {
191960,
191972,
191980,
192024,
194673,
194674,
198927,
201238,
215400,
265376,
299751,
299799,
},
["Éclat de siège"] = {
191962,
},
["Technique de minage : gangreschiste vivant"] = {
191964,
191965,
191966,
},
["Ronchonus"] = {
191967,
},
["Technique de minage : soufre infernal"] = {
191968,
191969,
191971,
},
["Arc d’éclairs"] = {
191976,
191978,
218531,
},
["Invoquer et feindre la mort du guerrier"] = {
191979,
205720,
},
["Déflagration givrante"] = {
191982,
191988,
191990,
285173,
285177,
285179,
285181,
285184,
336046,
336047,
336148,
336149,
336282,
336313,
352378,
352379,
352380,
352381,
356249,
},
["Saut de téléportation du guerrier"] = {
191983,
193446,
},
["Retour d’esprit"] = {
191993,
191996,
},
["Ame en chaînes"] = {
191998,
},
["Énergies noires"] = {
191999,
204153,
204154,
},
["Renforcement mystique : tonnerre"] = {
192008,
192132,
192150,
},
["L’heure est aux amateurs : chasseur invisible"] = {
192009,
},
["Invocation de rejeton d’hydre"] = {
192010,
},
["Sujet en poste : seigneur Maxwell Tyrosus"] = {
192011,
},
["Sujet en poste : redresseur de torts Boros"] = {
192012,
},
["Sujet en poste : Aponi Crin-Brillant"] = {
192013,
},
["Lanterne des ténèbres"] = {
192015,
192019,
195460,
199825,
228619,
228621,
},
["Voile de concentration"] = {
192016,
},
["Lance de Lumière"] = {
192017,
198058,
198059,
198060,
198072,
198284,
198285,
198396,
200988,
202054,
202055,
202058,
214203,
221872,
227697,
227712,
227785,
228870,
233270,
406977,
406978,
406979,
406980,
423111,
423113,
423115,
423116,
441435,
441717,
441815,
441816,
441818,
442124,
448053,
448054,
},
["Vérification de combat d’Ysera"] = {
192025,
192026,
},
["Ames tourbillonnantes"] = {
192032,
241118,
241645,
242898,
},
["Sujet en poste : dame Liadrin"] = {
192036,
},
["Projection de lumière"] = {
192044,
192048,
192067,
192070,
192095,
192102,
214198,
214200,
228028,
228029,
228030,
},
["Apparition de Serres-Noires"] = {
192045,
},
["Aura du rituel"] = {
192051,
231328,
231333,
},
["Cris de désespoir"] = {
192061,
},
["Effet des ossements"] = {
192062,
},
["Mograine's Oath Quest Complete"] = {
192064,
},
["Magnar Conversation Finale"] = {
192065,
},
["Invocation d’effet des ossements"] = {
192069,
},
["Totem de bouffée de vent"] = {
192077,
192078,
243002,
243003,
},
["Saut jusqu’au Séjour céleste"] = {
192084,
192085,
216016,
},
["Etrangler la bête cauchemardesque"] = {
192086,
},
["Salive embrasée"] = {
192087,
268429,
},
["Esprit gracieux"] = {
192088,
},
["Déchiqueteur inactif"] = {
192093,
},
["Élémentaire instable"] = {
192101,
},
["Récupération de glaive"] = {
192105,
192107,
},
["Destruction de rituel"] = {
192110,
197731,
},
["Cri fracassant"] = {
192115,
192116,
235969,
236515,
236772,
238418,
255776,
},
["Coup de pied dans l’appât"] = {
192117,
},
["Relevez-vous !"] = {
192118,
},
["Manger des rations"] = {
192119,
},
["Bénédiction du sabre-de-nuit"] = {
192122,
},
["Bénédiction de l’ours"] = {
192127,
},
["Renforcement mystique : suivi"] = {
192130,
},
["On Felbat Wings: Unlearned Taxi Illidari Foothold --> The Fel Hammer"] = {
192136,
},
["Retourner au Temple noir : achèvement de la quête"] = {
192140,
},
["Retourner au Temple noir : téléportation"] = {
192141,
},
["Sujet : Nazgrel"] = {
192144,
},
["Révélation de Balnazzar"] = {
192145,
192146,
},
["Destruction de pierre"] = {
192148,
286008,
286009,
},
["Sujet : Lynore Frappevent"] = {
192151,
},
["VEUILLEZ OUVRIR"] = {
192154,
193272,
},
["Annulation de l’invocation de pierre runique"] = {
192159,
192160,
192161,
},
["Tisseuse spectrale"] = {
192162,
},
["Sac d’araignées"] = {
192164,
192165,
},
["Sac d’araignées spectrales"] = {
192166,
192167,
},
["Banish (Blue) Chest"] = {
192168,
},
["Dummy"] = {
192169,
226924,
226925,
226926,
226928,
227962,
228628,
230206,
236317,
240953,
251508,
257958,
258795,
259304,
279331,
279334,
279338,
279339,
279343,
279344,
279345,
279346,
279348,
279350,
279351,
279352,
279354,
279355,
279356,
279357,
279417,
279418,
279419,
279420,
279421,
279422,
279424,
279425,
279428,
279429,
279431,
279432,
285509,
288264,
289824,
289825,
289826,
289827,
289828,
289829,
289830,
289831,
289832,
289833,
289835,
289837,
289838,
289839,
289840,
289841,
290192,
290193,
290854,
296338,
296677,
310776,
320000,
370118,
370609,
391633,
427218,
464773,
1219326,
},
["Conversation avec Havi"] = {
192170,
},
["Découpage"] = {
192171,
1234313,
1234317,
},
["Mélange"] = {
192172,
192175,
251713,
256523,
257808,
259900,
259929,
279940,
311655,
412711,
425836,
427179,
464885,
464887,
464889,
},
["Tempête vicieuse"] = {
192173,
},
["Mélanger le ragoût"] = {
192176,
},
["Cyclone lacérant"] = {
192177,
192179,
192180,
192181,
192182,
192183,
192184,
},
["Téléportation de Navarrogg"] = {
192186,
246961,
},
["Cerveau IA - Besoin IA - Suppression du besoin (ignorer les points)"] = {
192187,
},
["Libérer Altruis : maître"] = {
192192,
},
["Fragment de volonté"] = {
192197,
192207,
},
["Vérification du contenu"] = {
192199,
},
["Téléportation : Haut-Roc"] = {
192201,
},
["Ame saccagée"] = {
192209,
192212,
},
["Clone personnel – Aura de prévention"] = {
192210,
192213,
239981,
239982,
},
["Invocation de fragment"] = {
192211,
192487,
192490,
},
["Explosion d’âme"] = {
192215,
204498,
275243,
351912,
363029,
363030,
363031,
1226091,
1226093,
1226095,
1226112,
1226115,
1226117,
1236578,
1239727,
1239728,
1239729,
1297432,
1297433,
},
["Maintien Invocation d’un fragment"] = {
192216,
192488,
192491,
},
["Pas de gardes"] = {
192221,
223202,
},
["Totem de magma liquide"] = {
192222,
192223,
192226,
},
["Pièce aux nombreuses faces"] = {
192225,
},
["Their Numbers Are Legion: Bridge TH Conversation + Kill Credit"] = {
192228,
},
["Gardes des égouts"] = {
192229,
223203,
},
["Magma liquide"] = {
192231,
375204,
},
["7.0 Dalaran - Apply Shopkeeper Greet Advert"] = {
192232,
},
["Potion de protection gangrenée"] = {
192233,
},
["Fusion élémentaire"] = {
192235,
},
["Plan : Barre de démonium"] = {
192236,
},
["Plan : Garde-bras en démonium"] = {
192239,
},
["Activer le JcJ"] = {
192243,
},
["Désactiver le JcJ"] = {
192244,
},
["Cosmetic Holding Barrier"] = {
192245,
},
["Tempête écrasante"] = {
192246,
210797,
372524,
372526,
},
["Fureur enchaînée"] = {
192247,
},
["Clone personnel – Evènement A 1"] = {
192248,
},
["BOT - Player Health Regen"] = {
192251,
},
["Destruction du moissonneur d’âmes"] = {
192252,
195091,
201623,
},
["Ils sont Légion : moissonneur d’âmes détruit 02 - Missile"] = {
192256,
},
["Ils sont Légion : fragment d’âme, modèle démoniaque"] = {
192258,
},
["Terrier leurre"] = {
192259,
192301,
},
["Marque du traqueur"] = {
192260,
193548,
193564,
195696,
},
["Generic - Timer Aura - Duration from Points (Override in Milliseconds)"] = {
192261,
},
["Illidari mourant"] = {
192264,
},
["Ralliement du maître"] = {
192265,
},
["Environs de Courbe-Rive"] = {
192268,
197459,
202106,
},
["Dérober"] = {
192272,
210216,
210217,
1216621,
},
["Collecte de morceaux de tortue"] = {
192273,
},
["Enter the Illidari: Ashtongue - Quest Complete"] = {
192275,
},
["Collecte d’échantillons de sang"] = {
192276,
},
["Fin de terrier leurre"] = {
192277,
},
["Structure Stabilizer Presence Test"] = {
192279,
},
["Invocation de Koltira"] = {
192285,
192286,
192290,
},
["Un festin d’yeux"] = {
192287,
192333,
},
["Invocation d’un sujet chevalier de la mort"] = {
192292,
},
["Téléportation : salle des portraits"] = {
192293,
},
["Structure Explosion on Random Bunny"] = {
192294,
},
["Explosion de structure sur tous les lapins"] = {
192296,
},
["Maintien d’Invocation d’Ashildir"] = {
192299,
192471,
},
["Dummy Burrow (2nd Effect)"] = {
192302,
},
["Disparition d’Ashildir"] = {
192308,
},
["7.0 Dalaran - Apply Reaction Advert to Player"] = {
192309,
},
["Lames toxiques"] = {
192310,
269298,
269302,
1307348,
},
["Livraison d’échantillons"] = {
192313,
192314,
},
["Fondu dans l’ombre"] = {
192323,
},
["Lames équilibrées"] = {
192326,
201470,
},
["Sujet : Nazgrim"] = {
192332,
},
["Extraction de toxines"] = {
192334,
},
["Generic - Timer Aura - Duration from Points (Override in Seconds)"] = {
192338,
},
["Ping Test"] = {
192339,
},
["Sujet : Thassarian"] = {
192341,
},
["Marcheur de l’ombre"] = {
192345,
},
["Maître assassin"] = {
192349,
255989,
256735,
470676,
},
["Ils sont Légion : moissonneur d’âmes - Siphon d’âme"] = {
192352,
},
["Canalisation de givre"] = {
192353,
369405,
},
["Summon Lorna Taxi 1"] = {
192354,
},
["Invocation d’Evan O’Frissons"] = {
192356,
},
["Larry Test 1"] = {
192360,
},
["Graine corrompue"] = {
192361,
192371,
192383,
430046,
430047,
430048,
430050,
430426,
430430,
430431,
432845,
},
["Environs de la mesa"] = {
192363,
213725,
},
["Summon Lorna Taxi 2"] = {
192364,
},
["Larry Test 2"] = {
192365,
},
["Summon Lorna Taxi 3"] = {
192368,
},
["Téléporteur d’arrivée de Navarrogg"] = {
192369,
},
["Invocation d’un élémentaire d’eau"] = {
192372,
201271,
283338,
303310,
361069,
372332,
400154,
400155,
417486,
},
["Remorquage d’objet"] = {
192374,
},
["Ping d’explosion"] = {
192375,
},
["Couteaux empoisonnés"] = {
192376,
192380,
},
["Barre d’expérience d’Addie"] = {
192381,
195742,
197877,
},
["Envie de tuer"] = {
192384,
242164,
},
["Sujet obtenu"] = {
192385,
192386,
},
["Malédiction des profondeurs"] = {
192388,
217146,
220565,
220570,
440622,
470588,
},
["Domination de Helya"] = {
192395,
},
["Kill Credit: Level Up Journeyman"] = {
192396,
},
["Transformation de compagnon d’Addie"] = {
192397,
},
["Collecte d’échantillons de chancre"] = {
192408,
},
["Vous avez perdu"] = {
192413,
},
["Cosmetic - EmoteEat Rat - EJL"] = {
192416,
},
["Cosmetic - SitGround"] = {
192417,
},
["Rapidité de l’ombre"] = {
192422,
},
["Afflux de toxines"] = {
192424,
192425,
},
["Summon -  Charon's Key - Free Souls: Cursed Kvaldir"] = {
192426,
},
["Summon -  Charon's Key - Free Souls: Cursed Kvaldir - Follower"] = {
192429,
},
["Toucher le personnage-joueur"] = {
192430,
},
["Disparition de la clé de Charon"] = {
192435,
},
["Invocation d’un adversaire belliciste"] = {
192443,
192466,
},
["Dague souillée"] = {
192445,
192469,
},
["Téléportation : Val’sharah"] = {
192446,
},
["Sinistre persévérance "] = {
192447,
},
["Bouclier de viande"] = {
192453,
319289,
319290,
319357,
323190,
323249,
338435,
338438,
341977,
341983,
356240,
},
["Retire la lame souillée"] = {
192456,
},
["Trancheveine"] = {
192457,
},
["Coagulopathie"] = {
192460,
391477,
391481,
},
["Pourriture dévorante"] = {
192464,
},
["Téléportation : le Brûleciel"] = {
192465,
},
["Escorte du brave-guerrier Oro"] = {
192467,
192727,
205051,
},
["Fuite de Dargrul"] = {
192468,
},
["Minuscule costume d’épouvantail"] = {
192472,
},
["Flanchet pourri"] = {
192475,
},
["Téléportation : la flotte de la Dame noire"] = {
192477,
},
["Test Subject"] = {
192478,
},
["Préparation de rituel"] = {
192482,
},
["Algue"] = {
192483,
217128,
},
["Transition gangrenée"] = {
192484,
},
["Mushroom Brew Side Effects"] = {
192489,
},
["Prélève de l’extrait distillé"] = {
192494,
},
["Porte de l’extrait distillé"] = {
192496,
},
["Tient l’orbe d’Odyn"] = {
192498,
},
["Lancer l’extrait"] = {
192499,
},
["Ping de lapins enchaînés"] = {
192500,
},
["Annuler le fragment de volonté"] = {
192509,
},
["Annuler le fragment de puissance"] = {
192510,
},
["Annuler le fragment de courage"] = {
192512,
},
["Pestiféré"] = {
192513,
203315,
341792,
341793,
343652,
400163,
},
["Danse des ténèbres"] = {
192514,
},
["Annulation du maintien d’Invocation d’Ashildir"] = {
192518,
192684,
},
["Recyclage de déchets des Entrailles"] = {
192528,
},
["Cosmetic - Bear Swipe"] = {
192531,
},
["Naissance de larve"] = {
192532,
192534,
},
["Délivre de la malédiction"] = {
192533,
},
["Chevauchée de val’kyr"] = {
192541,
},
["Crocs vampiriques"] = {
192542,
192543,
192544,
208793,
208794,
208795,
238686,
238687,
},
["Festin sanglant"] = {
192548,
219711,
263235,
263236,
263295,
263803,
280426,
391386,
391389,
433537,
433825,
433827,
433828,
465275,
1308607,
1308610,
1308698,
},
["Hallow's End Skybox"] = {
192556,
},
["Éclatement osseux"] = {
192558,
225062,
377640,
377642,
},
["Libérer Altruis : vérification"] = {
192560,
},
["Ca chauffe !"] = {
192561,
},
["Ping de geôlier putréfié"] = {
192564,
},
["Soif intarissable"] = {
192567,
210081,
210083,
216019,
326982,
333119,
},
["Bouche de l’enfer"] = {
192570,
},
["Animation Test - ArtDualLoop"] = {
192576,
},
["Puissance d’Aegwynn"] = {
192581,
193779,
211002,
},
["Rayon inquisiteur"] = {
192596,
192597,
},
["Bombe purulente"] = {
192598,
},
["Réapplication de l’extrait"] = {
192599,
},
["Flèche de malheur"] = {
192603,
},
["Before We're Overrun: Spire of Woe - Area Trigger"] = {
192604,
},
["Conversation: Illidan's Chamber Arrival"] = {
192605,
},
["Ashildir Talk Trigger"] = {
192606,
},
["Invocation de jeune secouru"] = {
192608,
},
["Val’kyr périodique"] = {
192616,
},
["Déluge torrentiel"] = {
192617,
192619,
192620,
},
["Pyroclaste"] = {
192621,
248604,
},
["Fureur de Ra Den"] = {
192623,
192624,
192625,
210167,
},
["Conversation: Combat A"] = {
192626,
},
["Conversation: Combat B"] = {
192627,
},
["Conversation: Combat C"] = {
192628,
},
["Brasier volcanique"] = {
192630,
205532,
205533,
},
["Eaux déferlantes"] = {
192632,
192633,
216197,
288068,
289885,
314150,
314152,
314154,
314162,
},
["Kill Credit - Cursed Vrykul"] = {
192634,
},
["Bifröst"] = {
192635,
215634,
},
["Frappe tempétueuse"] = {
192636,
},
["Capture d’asticot"] = {
192638,
},
["Asticot capturé"] = {
192639,
},
["Lance-peste"] = {
192641,
261723,
261724,
},
["Obliterum Test Conversation"] = {
192650,
},
["Explosion de brassards"] = {
192655,
},
["Lumière d’Élune"] = {
192656,
197890,
197894,
197897,
197910,
197941,
197953,
198958,
201359,
204294,
204481,
204485,
204491,
204540,
213342,
214997,
215648,
215649,
228210,
228218,
277744,
},
["Sac à malice"] = {
192657,
192661,
312411,
318128,
},
["Taillade surpuissante"] = {
192658,
194528,
},
["Council Credit"] = {
192659,
},
[""] = {
192662,
348388,
348393,
348394,
348396,
348441,
348636,
348693,
348696,
348751,
352653,
352816,
353816,
362662,
369150,
372653,
382653,
399322,
399714,
399715,
414785,
421179,
421180,
421801,
422662,
430341,
430347,
430484,
462662,
1227645,
1232653,
1232662,
1238746,
1238800,
1238802,
1238808,
1242653,
1250473,
1256413,
1256422,
1256423,
1256425,
1256429,
1256431,
1256454,
1256456,
1256469,
1256471,
1268727,
212662,
230508,
234164,
245311,
245320,
245321,
245322,
245323,
245324,
245326,
245339,
245340,
245341,
245353,
248303,
250473,
250476,
252678,
252859,
269039,
278838,
280230,
292513,
292518,
292530,
292662,
292678,
296858,
296859,
302678,
303745,
303768,
303771,
303773,
303774,
303775,
303776,
303787,
303798,
303858,
305028,
306226,
306281,
309529,
312653,
319501,
319534,
322678,
328939,
342653,
348107,
348163,
348181,
348186,
348193,
348196,
348198,
348199,
348203,
348228,
348229,
348230,
348263,
348264,
348306,
348310,
348352,
},
["Conversation: Argument"] = {
192663,
},
["Avant d’être submergés : gangrerayon"] = {
192664,
196652,
196653,
196654,
},
["Égide de la Légion"] = {
192665,
221754,
},
["Invocation de lapin en lévitation"] = {
192666,
192667,
},
["Effet de départ de Helheim"] = {
192668,
},
["Téléportation de sortie de Helheim"] = {
192669,
192670,
192671,
192672,
},
["Tornade mystique"] = {
192673,
192675,
192679,
192680,
192681,
193014,
304170,
304171,
304172,
304175,
304176,
},
["Gangretruc"] = {
192674,
},
["Levitate Bunny Eject"] = {
192676,
},
["Portail du seigneur des abîmes"] = {
192682,
},
["Ashildir Run Trigger"] = {
192683,
},
["Cancel Aura - Holding Charon's Key"] = {
192685,
},
["Bombe désintégrante de la Légion"] = {
192686,
192687,
},
["Interaction : Uriah"] = {
192690,
},
["Tempêtes déchaînées"] = {
192696,
198361,
},
["Visuel de vol de Valkyra"] = {
192699,
},
["Torrent d’âmes"] = {
192714,
199514,
199515,
199516,
199519,
328323,
328377,
328378,
},
["Ils sont Légion : rayon de torrent d’âmes"] = {
192715,
},
["REFUSER !"] = {
192724,
192725,
},
["Foudres"] = {
192728,
192732,
192736,
192737,
192741,
192796,
192989,
192990,
376126,
388629,
391402,
397577,
434969,
},
["Parchemin de Connaissance oubliée"] = {
192729,
192730,
192731,
192748,
192749,
192802,
},
["Tir de catapulte"] = {
192733,
322367,
},
["Catapulte proche"] = {
192734,
},
["Val'kyr Spawn Cosmetics"] = {
192735,
},
["Conversation : plaisanteries du pilote gnome"] = {
192738,
},
["Bassin du Jugement : jouer la cinématique « Messagers »"] = {
192739,
},
["Pool of Judgement: Trigger Event"] = {
192740,
},
["Déguisement de bestiole convaincant"] = {
192744,
194690,
194691,
194692,
194693,
195427,
},
["Emprise de Helya"] = {
192747,
},
["Voilé d’ombre"] = {
192750,
204461,
},
["Fusée éclairante (Horde)"] = {
192755,
},
["Conversation: Khadgar"] = {
192756,
},
["Plaie des rois"] = {
192759,
192760,
192853,
214320,
214905,
222062,
385627,
394095,
},
["Rune de Vantus : Nythendra"] = {
192761,
192809,
192861,
192892,
208844,
},
["Rune de Vantus : Il’gynoth, le Cœur de la Corruption"] = {
192762,
192810,
192862,
192893,
208845,
},
["Rune de Vantus : dragons du Cauchemar"] = {
192763,
192811,
192863,
192894,
208846,
},
["Rune de Vantus : Xavius"] = {
192764,
192812,
192864,
192895,
208847,
},
["Rune de Vantus : Elerethe Ranfarouche"] = {
192765,
192813,
192865,
192896,
208848,
},
["Rune de Vantus : Cénarius"] = {
192766,
192814,
192866,
192897,
208849,
},
["Rune de Vantus : Skorpyron"] = {
192767,
192815,
192867,
192898,
208850,
},
["Rune de Vantus : anomalie chronomatique"] = {
192768,
192816,
192868,
192899,
208851,
},
["Rune de Vantus : Trilliax"] = {
192769,
192817,
192869,
192900,
208852,
},
["Rune de Vantus : sorcelame Aluriel"] = {
192770,
192818,
192870,
192901,
208853,
},
["Rune de Vantus : Tichondrius"] = {
192771,
192819,
192871,
192902,
208854,
},
["Rune de Vantus : grand botaniste Tel’arn"] = {
192772,
192820,
192872,
192903,
208855,
},
["Rune de Vantus : Krosus"] = {
192773,
192821,
192873,
192904,
208856,
},
["Rune de Vantus : Etraeus, l’augure stellaire"] = {
192774,
192822,
192874,
192905,
208857,
},
["Rune de Vantus : grande magistrice Élisande"] = {
192775,
192823,
192875,
192906,
208858,
},
["Rune de Vantus : Gul’dan"] = {
192776,
192824,
192876,
192907,
208859,
},
["Kit pour roman d’amour torride"] = {
192804,
211981,
},
["Glyphe d’oubli fantomatique"] = {
192838,
219669,
},
["Grimoire du diablotin gangrené"] = {
192839,
219425,
},
["Glyphe de scintillements"] = {
192840,
219573,
},
["Glyphe de voile noir"] = {
192841,
219693,
},
["Glyphe de la sentinelle"] = {
192842,
},
["Glyphe d’éclair de la Grue crépitant"] = {
192843,
219513,
},
["Glyphe du raptor spectral"] = {
192844,
212631,
},
["Glyphe de flamboiement stellaire"] = {
192845,
212462,
},
["Glyphe de la reine"] = {
192846,
212642,
},
["Glyphe d’âmes touchées par la magie gangrenée"] = {
192849,
219713,
},
["Glyphe de flammes crépitantes"] = {
192850,
219831,
},
["Glyphe d’ailes sables"] = {
192851,
220083,
220179,
},
["Glyphe d’ailes en lambeaux"] = {
192852,
220221,
220226,
},
["Tarot prophétique"] = {
192854,
192855,
192856,
},
["Petit consommable arcanique"] = {
192857,
},
["Thalyssra rep - petit"] = {
192858,
},
["10 doses de mana ancestral"] = {
192922,
},
["Sang des assassinés"] = {
192923,
192925,
},
["Signer le contrat"] = {
192924,
},
["Grand consommable arcanique"] = {
192926,
},
["Enorme consommable arcanique"] = {
192927,
},
["Téléportation vers le souvenir de Huln"] = {
192934,
193751,
},
["Poigne de Dargrul"] = {
192936,
195593,
195596,
195602,
},
["Maîtrise de la corruption"] = {
192939,
234244,
},
["Ruée de charognard"] = {
192949,
192950,
192951,
},
["7.0 Dalaran - Push Advert - Mammoth Parade - BJI"] = {
192957,
},
["7.0 Dalaran - Impose Need - Mammoth Parade - BJI"] = {
192958,
},
["Recette : Glyphe de classe"] = {
192962,
},
["Council Conversation - Quest Accept"] = {
192965,
},
["Foudres ciblées"] = {
192966,
},
["Frappe de maître"] = {
192967,
},
["Lancer de frisbee"] = {
192968,
311889,
311922,
},
["Renvoi de frisbee"] = {
192982,
},
["Ajout de monnaie"] = {
192983,
},
["Cri courroucé"] = {
192985,
},
["Retrait de monnaie"] = {
192994,
},
["Souvenir de Huln : invocation de véhicule"] = {
192995,
194244,
},
["Découpe sauvage"] = {
192997,
193237,
321818,
321819,
},
["Red Aura - Self"] = {
193000,
},
["7.0 Dalaran - Mammoth Parade Initialize - BJI"] = {
193003,
},
["Technique : Tarot prophétique"] = {
193005,
193386,
193527,
},
["Prison du geôlier"] = {
193006,
193009,
193010,
193057,
193059,
203923,
},
["Profanateur du bosquet"] = {
193007,
},
["Harpon écrasant"] = {
193008,
193718,
193719,
193722,
225478,
},
["Charge d’empalement"] = {
193016,
193091,
194564,
452828,
452830,
454726,
},
["Bulles gazeuses"] = {
193018,
},
["Harmonisation avec l’oblitérium"] = {
193020,
},
["Obliterum Helper (DO NOT DISPLAY)"] = {
193021,
},
["Canalisation de la puissance prodigieuse"] = {
193025,
},
["Nourrir Thalyssra"] = {
193044,
193123,
223434,
},
["Renforcement de Thalyssra"] = {
193045,
193126,
},
["Recette : Glyphe d’ailes sables"] = {
193049,
},
["Recette : Glyphe d’âmes touchées par la magie gangrenée"] = {
193050,
},
["Appel des mers"] = {
193051,
193054,
193055,
},
["Invocation de drakes-tempête"] = {
193052,
},
["[DNT] Camera Shake"] = {
193053,
199586,
322075,
},
["Tempête de soins"] = {
193058,
215257,
},
["Dune de sable"] = {
193060,
193061,
193064,
193066,
},
["Ping Thrall"] = {
193062,
193321,
1289576,
1289703,
},
["Lumière protectrice"] = {
193063,
193065,
198745,
},
["Generic Dismount Flyer Area Aura"] = {
193068,
369240,
},
["Canalisation de salle du Vide"] = {
193071,
193084,
193087,
},
["Reuse"] = {
193072,
296052,
349124,
394533,
395149,
396240,
408169,
414369,
473970,
474567,
},
["La tempête menaçante"] = {
193073,
},
["Generic Teleport Safe Loc"] = {
193074,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura"] = {
193076,
},
["Panser les blessures"] = {
193077,
},
["30 doses de mana ancestral"] = {
193080,
},
["70 doses de mana ancestral"] = {
193081,
},
["Balayage sanglant"] = {
193083,
193092,
},
["Rituel de Baric - voir les runes"] = {
193086,
},
["Summon Finale Vehicle"] = {
193094,
265479,
},
["Quand le marteau tombe…"] = {
193100,
},
["TBC Timewalking Marker"] = {
193101,
196969,
},
["WLK Timewalking Marker"] = {
193102,
196970,
},
["Max-Level Quest Event Marker"] = {
193103,
},
["Skirmish Event Quest Marker"] = {
193104,
},
["Dungeon Event Quest Marker"] = {
193105,
},
["Battleground Event Quest Marker"] = {
193106,
},
["Pet Battle Event Quest Marker"] = {
193107,
196645,
},
["Pilier de Maelström surpuissant"] = {
193114,
},
["Lame de Lumière"] = {
193115,
214081,
288791,
},
["En quête de Lumière"] = {
193116,
193117,
},
["Invocation de Darahir"] = {
193122,
},
["Destruction de protection"] = {
193124,
},
["Nourrir Silgryn"] = {
193129,
193130,
},
["Apparition du surveillant Felorax"] = {
193131,
},
["Renforcement de Silgryn"] = {
193132,
193133,
},
["Fustigation"] = {
193134,
227854,
319212,
319215,
319221,
},
["Invocation de Mograine"] = {
193136,
193137,
312788,
312789,
325912,
444248,
454393,
},
["Tauren pétrifié"] = {
193139,
},
["Sujet en poste : généralissime Darion Mograine"] = {
193140,
},
["Sujet en poste : Thassarian"] = {
193141,
},
["Sujet en poste : Koltira Tissemort"] = {
193142,
},
["Infusion de cristal"] = {
193143,
193144,
439426,
},
["Enhardissement"] = {
193145,
193146,
193151,
},
["Animation Test - ArtDualLoop - Sword + Shield"] = {
193156,
},
["Résurgence de la Lumière"] = {
193157,
},
["Animation Test - ArtDualLoop - Swords"] = {
193158,
},
["Animation Test - ArtDualLoop - Daggers"] = {
193160,
},
["Animation Test - ArtDualLoop - Mace + Offhand"] = {
193161,
},
["Animation Test - ArtDualLoop - Maces"] = {
193162,
},
["Don de l’auspice funeste"] = {
193164,
193176,
},
["Gardien de la meute"] = {
193170,
},
["Explosion élémentaire du Maelström"] = {
193172,
193197,
},
["Manie"] = {
193173,
195290,
},
["Kill Credit: Illidari Prisoner"] = {
193174,
},
["7.0 Item - Vignette - Stormheim - Wolf Pack Proc"] = {
193179,
},
["What spell number are we on?"] = {
193181,
},
["Charge turbo"] = {
193187,
193188,
465456,
465462,
465463,
465497,
465503,
465506,
465507,
466124,
},
["Crédit de 5%"] = {
193191,
197885,
},
["Coup de pied dans la coupe"] = {
193194,
193203,
},
["Forteresse de l’esprit"] = {
193195,
},
["Conduit des tempêtes"] = {
193196,
329530,
1217092,
1223529,
},
["Téléportation : sortie du Vide du prêtre"] = {
193198,
},
["Téléportation : Vide du prêtre"] = {
193199,
},
["Demander au joueur de lancer Explosion élémentaire"] = {
193200,
},
["Texte de la caserne détruite"] = {
193201,
193204,
},
["Malfurion Holdout Kill Credit"] = {
193202,
},
["En train de se consumer"] = {
193209,
193210,
195188,
253018,
335099,
343642,
343646,
464538,
},
["Tichondrius Kill Credit"] = {
193212,
232584,
232585,
},
["Umbilicus Eternus"] = {
193213,
193249,
193320,
391517,
391519,
391527,
},
["Lame dansante"] = {
193214,
193233,
193234,
193235,
228003,
228004,
228006,
228007,
229115,
241859,
241860,
241861,
241862,
247261,
247262,
247264,
247269,
247270,
423082,
423086,
423089,
423092,
423100,
423103,
423106,
423107,
},
["Cage kvaldir"] = {
193215,
204001,
204002,
204003,
204005,
204057,
204058,
204059,
204060,
},
["Coupe de gangresang"] = {
193217,
},
["Leurre d’Eche’ro"] = {
193220,
},
["S’équiper de glaives de guerre"] = {
193228,
193780,
},
["Our Last Hope: On Abandon"] = {
193230,
},
["Battement d’aile de la grue"] = {
193231,
193232,
},
["Conversation de réfugié"] = {
193246,
},
["Test State Spell"] = {
193247,
},
["Parchemins de la grue"] = {
193248,
193250,
},
["Prendre de la hauteur - Abandon"] = {
193251,
},
["Proie repérée"] = {
193252,
251987,
},
["Credit - Shard Collected"] = {
193253,
},
["Saignement abondant"] = {
193261,
},
["Credit - Vethir Freed"] = {
193262,
},
["Jaillissement"] = {
193263,
213979,
221209,
221210,
221211,
240443,
243237,
267778,
269002,
309703,
324210,
334335,
336351,
336352,
355798,
355801,
357440,
357450,
372130,
374569,
375614,
378055,
378057,
441005,
466183,
1217872,
1217884,
1217998,
},
["Souvenir de la Nature"] = {
193264,
},
["Transformation - Porte-épieu maudit par les flots"] = {
193266,
},
["Choc stupéfiant"] = {
193268,
193276,
209824,
},
["Activation de bassin d’essence"] = {
193269,
193277,
193278,
},
["Destruction de mur"] = {
193275,
209827,
},
["Fils de Huretripe"] = {
193279,
},
["Vigueur de vyrkul"] = {
193283,
},
["Annulation de la charge de Huln"] = {
193286,
},
["Visage des Vrykuls"] = {
193287,
},
["Cosmetic - Alpha State 10%"] = {
193288,
272647,
},
["Répulsion par les brumes"] = {
193289,
},
["Journal d’herboristerie"] = {
193290,
},
["7.0 Stormheim - Vignette Reward - Head Squid - BJI"] = {
193291,
},
["Aethril"] = {
193292,
193293,
193294,
211262,
211268,
},
["Songefeuille"] = {
193295,
193296,
193297,
211263,
211269,
},
["Vulpille"] = {
193298,
193299,
193300,
211085,
211264,
},
["Fjarnskaggl"] = {
193301,
193302,
193303,
211098,
211266,
},
["Rose lumétoile"] = {
193304,
193305,
193306,
211100,
211267,
},
["Gangrèche"] = {
193307,
193308,
193309,
211090,
211265,
},
["Lancer de bateau vrykul"] = {
193310,
},
["Don d’Aviana"] = {
193313,
296240,
},
["Appel de Vethir"] = {
193327,
193328,
193329,
193330,
193336,
193341,
193342,
},
["Souvenir d'esprit de Helheim"] = {
193333,
},
["Passer au scénario Fureur"] = {
193334,
193335,
232639,
232731,
232825,
},
["Morsure de Fenri"] = {
193339,
193340,
},
["Template - Cone AoE Weapon % Damage"] = {
193343,
},
["Déflagration chaotique"] = {
193344,
},
["Gemme incrustée de bigorneaux"] = {
193345,
},
["Précision impitoyable"] = {
193357,
},
["Grande mêlée"] = {
193358,
315997,
1259469,
},
["Relèvement vrai"] = {
193359,
},
["ABuczacki Test Spell"] = {
193360,
},
["Ping de Vethir"] = {
193362,
},
["Technique : Parchemin de Connaissance oubliée"] = {
193363,
},
["Absorbe"] = {
193365,
217184,
239492,
280636,
290822,
291566,
294032,
294034,
342342,
342345,
342346,
342347,
},
["Immobilisation de mana"] = {
193366,
},
["Crépin"] = {
193368,
},
["Arcane Orb Visual"] = {
193369,
},
["Négociations avec un têtard"] = {
193370,
194133,
},
["Convocation du Vide"] = {
193371,
247795,
281032,
281033,
316826,
1227304,
1293961,
1293963,
1293964,
},
["Rugissement des profondeurs"] = {
193375,
193376,
},
["Portail astral"] = {
193377,
204688,
206486,
210252,
1254872,
1254873,
},
["Herbalism Trap - Aethril"] = {
193378,
},
["Piège d’herboriste - Songefeuille (saine)"] = {
193379,
},
["Piège d’herboriste - Songefeuille (cauchemardesque)"] = {
193380,
},
["Piège d’herboriste - Vulpille"] = {
193381,
},
["Piège d’herboriste - Fjarnskaggl"] = {
193382,
},
["Piège d’herboriste - Rose lumétoile"] = {
193383,
},
["Piège d’herboriste - Gangrèche"] = {
193384,
},
["Caillassé"] = {
193385,
},
["The Keystone: Quest Completion -  Play Metamorphosis Scene"] = {
193387,
},
["Emmigosa"] = {
193388,
},
["Retrait des miroirs"] = {
193389,
},
["A commencé à tourner à gauche"] = {
193390,
},
["A commencé à tourner à droite"] = {
193391,
},
["Tourner à gauche"] = {
193392,
259933,
271602,
},
["Tourner à droite"] = {
193393,
259944,
271601,
1233906,
1239713,
},
["Tout petit feu"] = {
193401,
},
["Activation d’objet - personnalisée"] = {
193405,
},
["Longe de personnage-joueur"] = {
193407,
},
["Invocation d’ancêtre sans repos"] = {
193410,
},
["Player Teather Visual"] = {
193413,
},
["Ghost State V2 (Blue)"] = {
193414,
246418,
},
["Technique d’herboristerie : Aethril (rang 1)"] = {
193415,
},
["Technique d’herboristerie : Aethril (rang 2)"] = {
193416,
},
["Technique d’herboristerie : Aethril (rang 3)"] = {
193417,
},
["Technique d’herboristerie : Songefeuille (rang 1)"] = {
193418,
},
["Technique d’herboristerie : Songefeuille (rang 2)"] = {
193419,
},
["Technique d’herboristerie : Songefeuille (rang 3)"] = {
193420,
},
["Technique d’herboristerie : Vulpille (rang 1)"] = {
193421,
},
["Technique d’herboristerie : Vulpille (rang 2)"] = {
193422,
},
["Technique d’herboristerie : Vulpille (rang 3)"] = {
193423,
},
["Technique d’herboristerie : Fjarnskaggl (rang 1)"] = {
193424,
},
["Technique d’herboristerie : Fjarnskaggl (rang 2)"] = {
193425,
},
["Technique d’herboristerie : Fjarnskaggl (rang 3)"] = {
193426,
},
["Technique d’herboristerie : Rose lumétoile (rang 1)"] = {
193427,
},
["Technique d’herboristerie : Rose lumétoile (rang 2)"] = {
193428,
},
["Technique d’herboristerie : Rose lumétoile (rang 3)"] = {
193429,
},
["Technique d’herboristerie : Gangrèche (rang 1)"] = {
193430,
},
["Technique d’herboristerie : Gangrèche (rang 2)"] = {
193431,
},
["Technique d’herboristerie : Gangrèche (rang 3)"] = {
193432,
},
["Méduse aiguemorne"] = {
193434,
},
["Invocation d’Eche’ro"] = {
193436,
193437,
},
["Fall of Ysera Kill Credit"] = {
193441,
193519,
},
["ABuczacki Test Spell 2 (AJB)"] = {
193442,
},
["Air Bubble Area Trigger"] = {
193447,
},
["Shaman Events Debug"] = {
193450,
},
["Regard de la Légion"] = {
193456,
224804,
224805,
230150,
230152,
},
["Enchevêtrement d’Eche’ro"] = {
193464,
},
["Arc"] = {
193466,
197431,
197434,
264135,
264138,
264151,
264162,
264163,
267792,
1215002,
},
["Maîtrise : Entraînement de sniper"] = {
193468,
},
["Éternelle convocation du Vide"] = {
193470,
336214,
336216,
344751,
344753,
},
["Contrat de mercenaire"] = {
193472,
193475,
1246360,
1246361,
1248320,
},
["Je suis MARTEAU-DU-DESTIN"] = {
193474,
},
["Sillon de lumière"] = {
193476,
},
["Technique : Carte de Sombrelune de Legion"] = {
193479,
},
["Défier le roi Tor"] = {
193481,
},
["Défier le roi Ranulf"] = {
193482,
},
["Défier le roi Bjorn"] = {
193483,
},
["Défier le roi Haldor"] = {
193484,
},
["Harmonisation des tempêtes"] = {
193491,
197150,
197153,
211882,
282915,
393359,
},
["OLD -  Fly to Broken Shore"] = {
193492,
},
["Vengeance de Fathnyr"] = {
193495,
},
["Vengeance de Fathnyr (déclenchement)"] = {
193498,
},
["S’inscrire pour A’shran auprès de la faction opposée"] = {
193499,
},
["Damage Self 20%"] = {
193500,
},
["Retour à Valhallas"] = {
193501,
},
["Doomhammer Rocks Visual"] = {
193503,
},
["Vethir Land Trigger"] = {
193504,
},
["Bombardement gangrené"] = {
193506,
193507,
194689,
221129,
221130,
221133,
221134,
221135,
234067,
234068,
235083,
235084,
235085,
235982,
235998,
242723,
242728,
242729,
244150,
244532,
244533,
244536,
245219,
246220,
251092,
251093,
337775,
337849,
345604,
360850,
360852,
360854,
360855,
371764,
389969,
389972,
389973,
},
["Éclats cinglants"] = {
193508,
193509,
193511,
193512,
193999,
},
["Dragonnet né-des-tempêtes"] = {
193514,
},
["Valarjar Ghost Visual"] = {
193515,
},
["Invocation de Torgus"] = {
193516,
193699,
},
["Nightmare Flight Test"] = {
193517,
},
["Transformation d’Havi"] = {
193518,
},
["Start: Demon Hunters - Play Scene"] = {
193525,
},
["Invocation de Tharillon"] = {
193528,
},
["Bois mort"] = {
193529,
},
["Aspect de la Nature"] = {
193530,
},
["Stratagème approfondi"] = {
193531,
},
["Focalisation assurée"] = {
193533,
193534,
},
["Technique : Roman d’amour torride"] = {
193542,
},
["Aura d’approche du Marteau-du-Destin"] = {
193544,
},
["Estomac de fer"] = {
193546,
},
["Infusion de gangrecristal"] = {
193547,
},
["Bloodtotem War Harness Visual"] = {
193551,
},
["Mount Vehicle"] = {
193555,
},
["Invocation de Souffrenuit"] = {
193560,
193561,
},
["Invocation de rampante du Cauchemar"] = {
193562,
},
["Poisson lourd"] = {
193563,
},
["Relève-toi"] = {
193566,
193594,
203775,
},
["Morceaux de vulpille"] = {
193567,
193568,
193569,
193570,
},
["Provoqué !"] = {
193571,
},
["Manafiel énergisé"] = {
193572,
},
["Invocation de renard frénétique"] = {
193573,
},
["Rappel de glaive"] = {
193575,
211068,
},
["Embrochage"] = {
193576,
193577,
227837,
},
["Lien d’âme"] = {
193582,
212107,
212108,
212110,
212112,
212129,
212130,
215259,
270920,
306026,
314102,
319770,
330810,
337466,
337601,
1252776,
1252777,
1252787,
1287685,
1287687,
1289798,
1289802,
1304032,
1304034,
1307130,
1309987,
1309995,
1312663,
1313196,
1313204,
},
["Instructions d’Andray Malrot"] = {
193586,
},
["Manafiel surpuissant"] = {
193588,
},
["Manafiel empyréen"] = {
193589,
},
["Téléportation : intro de Suramar"] = {
193590,
},
["Ping d’Havi"] = {
193593,
},
["Nova statique"] = {
193597,
220079,
},
["Tourbillon de tentacules"] = {
193598,
193599,
},
["Summon Archmage 2"] = {
193602,
},
["Tache d’encre"] = {
193603,
},
["Arcane Shield Visual"] = {
193606,
245698,
},
["Coup double"] = {
193607,
257464,
257465,
270697,
271310,
277291,
277907,
317904,
317905,
329744,
329745,
389247,
413473,
413474,
470296,
470316,
},
["Graine gangrenée"] = {
193612,
193613,
193615,
},
["Accélération de la séquence arcanique"] = {
193618,
},
["Instructions de Mo Passe-Temps"] = {
193621,
},
["Marteau de Khaz’goroth"] = {
193622,
194984,
194985,
},
["Jeu de l’ombre"] = {
193623,
},
["Surplus de foudre"] = {
193624,
193625,
},
["Teleport: Stormshield Hold (PvP Zone)"] = {
193626,
},
["Teleport: Warspear Outpost (PvP Zone)"] = {
193627,
},
["Ruée lugubre"] = {
193628,
193630,
193634,
},
["Éclaboussure aqueuse"] = {
193636,
233371,
240066,
241514,
241989,
},
["Colère du dragon"] = {
193638,
193692,
193693,
193791,
193792,
193793,
193794,
193819,
250251,
},
["Mâchouillage d’os"] = {
193639,
},
["Plan élaboré"] = {
193640,
193641,
},
["Dévastation mentale"] = {
193643,
},
["Etreindre la douleur"] = {
193644,
},
["Pensées démentielles"] = {
193647,
},
["Cosmetic - Knocked Out"] = {
193649,
193650,
},
["Backwards dash prototype"] = {
193653,
},
["Ruée du Brasier infernal"] = {
193658,
193659,
193660,
222035,
222036,
},
["Flamme de malheur"] = {
193661,
193662,
193706,
193708,
201149,
207509,
207510,
},
["Maudit un aigle"] = {
193666,
},
["Rame"] = {
193667,
202034,
217888,
274493,
288893,
288908,
},
["Lame sauvage"] = {
193668,
417033,
417121,
417125,
417129,
417248,
},
["Guide du débutant en failles dimensionnelles"] = {
193669,
193671,
193672,
193673,
193674,
193675,
193676,
193677,
},
["Roc maudit"] = {
193670,
},
["Backwards dash prototype B"] = {
193678,
},
["Tsunami d’Eau-Pâle"] = {
193679,
},
["Oisillon corne-céleste"] = {
193680,
},
["Spectre"] = {
193681,
195138,
216764,
243828,
243904,
244132,
468317,
},
["Convocation de tempête"] = {
193682,
193683,
},
["Brume des gardiens"] = {
193684,
},
["Jouer la scène La chute d’Ysera phases 2 à 3"] = {
193685,
},
["Invocation d’un bécasseau"] = {
193687,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura (Draenor)"] = {
193690,
},
["Generic Teleport Safe Loc (Draenor)"] = {
193691,
},
["Palefroi de guerre prestigieux"] = {
193695,
},
["Malédiction de la sorcière"] = {
193698,
193700,
193712,
193716,
193717,
193720,
194197,
},
["Flammes de l’enfer"] = {
193701,
193702,
193704,
193705,
194222,
221094,
221095,
221096,
221097,
221100,
},
["Prière sacrée"] = {
193703,
193715,
193725,
193734,
193741,
193823,
193835,
193836,
193855,
193858,
193881,
193882,
193961,
193962,
193994,
193995,
196600,
},
["Prêt au départ"] = {
193707,
293893,
},
["Warrior Order Formation Scene"] = {
193709,
},
["Cancel/Complete Scene - Order Formation"] = {
193711,
},
["Noyau infernal fumant"] = {
193713,
193714,
241200,
241201,
},
["Déplacement zen"] = {
193721,
},
["Permanent Feign Death (Dead, untrackable, Immune, Burned Visual - Fel)"] = {
193723,
},
["Voyage zen"] = {
193724,
193733,
},
["Courroux d’Aggramar"] = {
193735,
193736,
},
["Permanent Feign Death (Dead, untrackable, Immune, Burned Visual - Fel Flames)"] = {
193742,
},
["Égide d’Aggramar"] = {
193743,
193765,
193769,
193781,
193783,
193940,
193983,
193988,
193991,
194001,
194043,
194126,
194214,
202709,
202711,
},
["Obtention du Marteau-du-Destin"] = {
193745,
193746,
193747,
193749,
},
["Recette : Glyphe d’ailes en lambeaux"] = {
193748,
},
["Huln Flashback: Summon Vehicle"] = {
193750,
},
["Porte : le Marteau gangrené"] = {
193752,
203582,
},
["Marche du rêve"] = {
193753,
204874,
208746,
293887,
383816,
414271,
},
["Appel de l’orage"] = {
193755,
208621,
253815,
393079,
393083,
393087,
471706,
},
["Appel de l’esprit de l’aigle"] = {
193756,
194058,
194059,
194060,
205362,
},
["Lumière de translation des Naaru"] = {
193757,
205041,
},
["Rituel de retour"] = {
193758,
205573,
},
["Téléportation : hall du Gardien"] = {
193759,
204287,
214991,
216920,
},
["Lame souillée"] = {
193760,
},
["Point d’extraction"] = {
193761,
202535,
},
["Colère épuisée"] = {
193763,
},
["Regard de la magna"] = {
193764,
},
["Décharge d’étincelles"] = {
193766,
193770,
},
["Cosmetic - Spell Visuals Test"] = {
193771,
},
["Récupérer des échantillons de racines"] = {
193775,
},
["Extraction d’échantillons"] = {
193776,
201044,
},
["Destruction d’un bâtiment de la Légion"] = {
193782,
},
["Pousse d’aethril"] = {
193784,
193809,
},
["Pousse de songefeuille"] = {
193785,
193810,
},
["Pousse de vulpille"] = {
193787,
193811,
},
["Pousse de fjarnskaggl"] = {
193788,
193812,
},
["Pousse de rose lumétoile"] = {
193789,
193813,
},
["Pousse de gangrèche"] = {
193790,
193814,
},
["Plantation d’aethril"] = {
193795,
},
["Plantation de songefeuille"] = {
193797,
},
["Plantation de vulpille"] = {
193798,
},
["Plantation de fjarnskaggl"] = {
193799,
},
["Plantation de rose lumétoile"] = {
193800,
},
["Plantation de gangrèche"] = {
193801,
},
["Plantation de graine"] = {
193802,
205446,
205447,
251904,
394172,
394183,
394186,
394187,
394190,
394191,
394192,
394193,
442847,
442849,
442851,
442852,
442853,
442870,
442871,
442872,
442873,
442874,
442875,
442877,
442878,
442879,
442880,
442882,
442883,
442884,
442885,
442886,
1223248,
1223249,
1223250,
1223251,
1223252,
1224740,
1224741,
1224742,
1224743,
1224744,
1224745,
1224746,
1224747,
1224748,
1224750,
1224753,
1224754,
1224755,
1224756,
1224757,
},
["Téléportation : vendeurs JcJ de Bouclier-des-Tempêtes"] = {
193807,
},
["Téléportation : vendeurs JcJ de Fer-de-Lance"] = {
193808,
},
["Mise à jour des auras de zone et du changement de phase"] = {
193815,
225956,
},
["A récemment quitté A’shran"] = {
193816,
},
["Libérer la fureur"] = {
193817,
196799,
},
["Ragnarok"] = {
193826,
193827,
193828,
193845,
202494,
},
["Botterang à bout cranté"] = {
193832,
},
["Arme murloc"] = {
193834,
},
["Bénédiction du Patriarche"] = {
193837,
},
["Perdu dans le temps"] = {
193838,
203935,
},
["Tatouage"] = {
193839,
},
["Frénésie des cœurs brisés"] = {
193843,
},
["Diviser"] = {
193852,
},
["Encre des Parle-os"] = {
193854,
},
["Coup de pied dans le bol"] = {
193856,
209991,
},
["Grâce d’Eonar"] = {
193857,
193859,
193871,
193873,
},
["Grâce divine d’Elune"] = {
193860,
},
["Grâce diffuse"] = {
193867,
},
["Tatouages ornés de runes"] = {
193872,
},
["Abolition de la magie"] = {
193874,
196297,
196352,
196360,
},
["Initiation"] = {
193878,
213539,
213541,
213547,
213550,
213553,
213556,
225596,
},
["Fil de la pensée"] = {
193879,
195637,
195640,
213542,
213545,
213548,
213551,
213554,
228775,
},
["Disque de Norgannon"] = {
193880,
},
["Fuite zen"] = {
193889,
194151,
},
["Destruction de pierre gangrenée"] = {
193890,
},
["DH_Template_Passive"] = {
193891,
},
["Clone d’ombre"] = {
193892,
193893,
193894,
193895,
197701,
209233,
209234,
209235,
219083,
219085,
227652,
227653,
227654,
324979,
325169,
325444,
325928,
326199,
326698,
331820,
332281,
347280,
},
["Invocation de familier de chasseur - trotteur des plaines"] = {
193917,
},
["A Final Offer: Kil'jaeden Base FX"] = {
193920,
},
["Éclat de perforation"] = {
193941,
},
["Flaque de limon"] = {
193942,
194006,
},
["Broute"] = {
193943,
},
["Création de piège de champ statique"] = {
193945,
},
["Souvenir de Huln : découverte d’Eche’ro"] = {
193946,
},
["Viking murloc"] = {
193947,
193948,
193949,
193950,
},
["Crachat barbelé"] = {
193951,
275113,
},
["Toile barbelée"] = {
193953,
193956,
215023,
260044,
},
["Ours"] = {
193954,
1266182,
},
["Dust Bunny Visual"] = {
193955,
},
["Lancer de bateau vrykul - impact"] = {
193957,
},
["Piège à ours kvaldir"] = {
193958,
},
["Histoire oubliée"] = {
193959,
},
["Fureur de Golganneth"] = {
193960,
245933,
246488,
246489,
246739,
246763,
246769,
246770,
246772,
258065,
260806,
},
["Armement vrykul"] = {
193965,
193971,
193974,
},
["Rasoirs"] = {
193967,
193968,
193969,
193973,
207174,
},
["Métamorphose en mercenaire"] = {
193970,
},
["Epuisement titanesque"] = {
193972,
},
["Conversation de l’intro de Skovald"] = {
193975,
201938,
},
["Invocation de Da-Nel"] = {
193978,
224344,
},
["Effet de feu"] = {
193981,
392736,
},
["La tempête menaçante 1"] = {
193982,
},
["Cosmetic - Channel - Shackled Spirit Beam"] = {
193990,
},
["Rempart de Khaz’goroth"] = {
193993,
194012,
},
["Puissance d’abrogation"] = {
193996,
},
["Traction"] = {
193997,
193998,
430193,
430197,
},
["Ombres rampantes"] = {
194002,
232664,
232672,
234369,
234370,
234382,
},
["Tremblement de peur"] = {
194005,
},
["Test for the Aegis"] = {
194008,
},
["Test for Aegis"] = {
194009,
},
["Recueil du traqueur"] = {
194013,
},
["Ghost State V2 (Blue w/ Alpha)"] = {
194014,
310785,
},
["J’avais l’égide"] = {
194015,
},
["Corruption du Vide"] = {
194016,
307019,
313283,
316821,
316822,
427329,
427433,
427461,
430511,
449292,
464919,
471002,
471024,
1237906,
1239052,
1256268,
1262937,
},
["Robustesse mentale"] = {
194018,
194022,
377065,
377066,
},
["Before the Storm Credit"] = {
194020,
},
["Epanouissement dans l’ombre"] = {
194024,
194025,
},
["Pensées sinistres"] = {
194026,
},
["7.0 Stalker's Mark Special Loot - JPCH"] = {
194028,
},
["Libérer Kayn : maître"] = {
194029,
},
["Attachment Test"] = {
194045,
},
["Rylak spectral rapide"] = {
194046,
},
["Éclair de Thalyssra"] = {
194047,
},
["Calcination arcanique"] = {
194049,
237253,
},
["Frénésie de la mort"] = {
194053,
},
["Vision du traqueur"] = {
194054,
},
["Volée d’éclairs de Thalyssra"] = {
194055,
195220,
195235,
},
["Jaillissement de pierre"] = {
194056,
},
["Ranger ses affaires"] = {
194057,
},
["Ping Nearby Stag"] = {
194061,
},
["Appel du cerf"] = {
194062,
},
["L’amour d’une mère"] = {
194064,
194070,
194071,
216319,
216320,
},
["Cadavre brûlé"] = {
194072,
251596,
},
["Corruption rampante"] = {
194073,
194091,
203527,
211833,
216689,
218157,
232128,
232129,
232130,
247267,
},
["Gravité"] = {
194074,
194081,
213038,
213039,
213040,
1227548,
1228525,
1261173,
1261174,
1273103,
1273105,
},
["Potion de fuite veule"] = {
194076,
},
["Rêves tourmentés"] = {
194085,
},
["Cosmetic - Kvaldir Fog Shield"] = {
194087,
},
["Libérer les ombres"] = {
194093,
377814,
},
["Cumul de victimes de Huln"] = {
194094,
},
["Détonation d’enfer"] = {
194098,
194100,
},
["Souffle bilieux"] = {
194099,
},
["Vase empoisonnée"] = {
194101,
194102,
},
["Heurt empoisonné"] = {
194106,
},
["Skyhorn War Harness Visual"] = {
194109,
},
["Cadeau de la tempête"] = {
194110,
},
["Emparez-vous de l’égide !"] = {
194112,
},
["Huln Flashback: Huln Eche'ro Credit"] = {
194115,
},
["Scène de charmecendre"] = {
194117,
},
["Encornage frénétique"] = {
194118,
},
["7.0 Dalaran - Shoe Shiner Disappear"] = {
194127,
},
["Mande-foudre Mylra"] = {
194134,
194212,
218153,
},
["Aura de vérification de la monture et du bouclier de terre de Mylra"] = {
194135,
},
["Martèlement désorientant"] = {
194136,
194138,
194139,
},
["Lancer une corde grappin"] = {
194137,
},
["Evènement de la destruction de pierre gangrenée"] = {
194141,
},
["Mod Scale -80%"] = {
194145,
},
["Hologramme de la Légion"] = {
194150,
},
["Fuite zen (disparition)"] = {
194152,
},
["Émergence ancestrale"] = {
194159,
},
["Cuir de peau-roche"] = {
194161,
194162,
194163,
},
["Écaille de tempête"] = {
194164,
194165,
194166,
},
["Gangrepeau"] = {
194167,
194168,
194169,
218566,
},
["Dent intacte"] = {
194170,
},
["Griffe intacte"] = {
194171,
},
["Horreur cauchemardesque"] = {
194172,
},
["Boucherie de Legion"] = {
194173,
},
["Journal de dépeçage"] = {
194174,
},
["Invocation d’hologramme"] = {
194177,
231698,
},
["Appel d’ancien protecteur"] = {
194178,
},
["Sphère de démence"] = {
194179,
194182,
194200,
194225,
194230,
194238,
},
["Avant la tempête - Abandon"] = {
194181,
},
["Totem de magma de Mylra"] = {
194183,
194188,
},
["Morsure horrifique"] = {
194184,
},
["Totem de magma de Mylra (passif)"] = {
194187,
},
["Surprise d’araignée"] = {
194189,
},
["Surprise, c’est toi"] = {
194195,
},
["Récupération des épées de guerre"] = {
194198,
194199,
194201,
},
["Invocation de Cénarius"] = {
194202,
},
["Eviscération de Legion"] = {
194203,
},
["6TD_Web_B03 State"] = {
194204,
},
["Pointes gangrenées"] = {
194208,
194211,
194217,
194219,
194297,
199094,
199096,
199099,
199188,
199447,
},
["La chute d’Ysera"] = {
194213,
298921,
},
["Faux cosmique"] = {
194216,
194218,
194666,
194667,
198580,
205330,
227038,
},
["Éclat perforant"] = {
194220,
194221,
1216204,
},
["Feu à volonté"] = {
194224,
},
["Chant de mort"] = {
194228,
194241,
215588,
},
["Invocation de serviteur enchaîné"] = {
194231,
},
["Miroir perdu dans le temps"] = {
194233,
194812,
},
["Embrasement réitéré"] = {
194234,
},
["Miroir interdimensionnel"] = {
194236,
194292,
194334,
194335,
194342,
194343,
194351,
194368,
194371,
194372,
194373,
194374,
194388,
194389,
194395,
194396,
194399,
194400,
194404,
194405,
194409,
194410,
194411,
194412,
194416,
194420,
194491,
194492,
194518,
194520,
195307,
195308,
195818,
195819,
},
["Paranoïa pyroclastique"] = {
194239,
},
["Aura infecte"] = {
194243,
},
["Litanie de mort"] = {
194245,
},
["Invocation d’Aviash"] = {
194255,
194256,
194359,
198214,
198216,
283259,
283264,
},
["Invocation de Lasan Corne-Céleste"] = {
194258,
},
["Serviteur enchaîné"] = {
194259,
194260,
},
["The Witchqueen - Clean Up"] = {
194263,
},
["Capturer un kodo"] = {
194264,
194271,
},
["Fêlure du Vide"] = {
194266,
},
["Bâton explosif d’hydroglycérine"] = {
194267,
194268,
194270,
194299,
194302,
194303,
194304,
194307,
194336,
194337,
},
["Lancer de hachette wyverne"] = {
194275,
},
["Chausse-trapes"] = {
194278,
352936,
353071,
357306,
453458,
453459,
453460,
453461,
453462,
453464,
453465,
453466,
453467,
453468,
453469,
459998,
460004,
460005,
460006,
1294900,
1294910,
1294916,
1294917,
1294925,
1309846,
1309850,
1309856,
1315057,
},
["Invocation de la prêtresse Driana"] = {
194285,
},
["Réactivation d’un assemblage arcanique"] = {
194290,
},
["Porcelet gangrené"] = {
194294,
},
["Désigné pour souffrir"] = {
194296,
},
["Impact de hache"] = {
194300,
},
["Fureur bestiale"] = {
194306,
256971,
256986,
},
["Grandes boules de feu"] = {
194313,
},
["Consomption semperardente"] = {
194314,
},
["Peau de magma"] = {
194315,
},
["Transfert cautérisant"] = {
194316,
194318,
280015,
280173,
280177,
},
["Haleine affreuse"] = {
194317,
231340,
231351,
231353,
231354,
231356,
231359,
},
["Test Periodc"] = {
194322,
},
["Hidden No More: Eye Beam 01 [Male]"] = {
194326,
},
["Incantation pyrétique"] = {
194329,
194331,
},
["Méduse dodue"] = {
194330,
},
["Reward 1 Invasion Credit"] = {
194338,
},
["La tempête menaçante 2"] = {
194339,
},
["La tempête menaçante 3"] = {
194340,
},
["La tempête menaçante 4"] = {
194341,
},
["Canalisation du givre"] = {
194346,
258684,
374813,
384966,
1221449,
1303852,
},
["Interrompre la focalisation"] = {
194350,
},
["Geth'xun Attempts to Grab Doomhammer - Scene"] = {
194353,
},
["Aura de Hargneflamme"] = {
194354,
},
["Sombre chance"] = {
194356,
},
["Araignée nourrice"] = {
194357,
},
["Couronne de la flamme"] = {
194360,
},
["Soigner"] = {
194361,
194370,
342614,
382183,
},
["Scene Cleanup"] = {
194362,
228584,
},
["Hidden No More: Eye Beam 02"] = {
194366,
},
["Hidden No More: Quest Abandon"] = {
194376,
},
["Brume de rêve"] = {
194377,
},
["Écho perdu dans le temps"] = {
194380,
194391,
194671,
},
["Affinité tellurique"] = {
194383,
},
["Rapace veilleur de nuit"] = {
194393,
},
["Murky Slime Start"] = {
194394,
},
["Voie du cobra"] = {
194397,
},
["Racines pourrissantes"] = {
194401,
373897,
373899,
},
["Cobra cracheur"] = {
194407,
237838,
257891,
},
["Deathwing Fiery Ghost Visual"] = {
194413,
},
["Cage aux âmes"] = {
194414,
194426,
200063,
},
["Cinématique de Suramar"] = {
194415,
298925,
},
["Infusion de Saylanna"] = {
194417,
194418,
194419,
},
["Bulle d’eau"] = {
194421,
265793,
277509,
443897,
454012,
1219394,
},
["Annulation d’Infusion de Saylanna"] = {
194422,
},
["Skull Artifact Visual"] = {
194428,
},
["Nightmare Bomb [PH EFFECT]"] = {
194433,
},
["Coup de poignard pestiféré"] = {
194436,
},
["Tonneau de six livres"] = {
194442,
194443,
},
["Lance d’Eyir"] = {
194444,
194454,
},
["Vision d’écailles"] = {
194448,
},
["Vaporisation gangrenée"] = {
194452,
418034,
1253811,
1253813,
},
["Bombe à dispersion"] = {
194457,
194458,
},
["Volonté de la Haute Lame"] = {
194462,
},
["Faucon-dragon éclipse"] = {
194464,
},
["Convalescence"] = {
194465,
194507,
},
["Transfert vers portail d’accès"] = {
194471,
194474,
194477,
194479,
},
["Téléportation depuis le souvenir de Huln"] = {
194472,
194587,
},
["Enchaînement infernal"] = {
194473,
219020,
239166,
252007,
},
["Rune sacrée"] = {
194475,
194476,
1327807,
1327832,
1327833,
1327834,
1328016,
},
["Lancer de bandage"] = {
194478,
},
["Marque des Cendrelangues"] = {
194481,
},
["Invocation des brigands de Belamy"] = {
194483,
},
["Forcer les personnages-joueurs à invoquer Mylra"] = {
194485,
},
["Vents enveloppants"] = {
194486,
194493,
},
["Découper"] = {
194488,
319957,
334002,
},
["Coup de lance bondissant"] = {
194489,
194490,
277495,
277496,
},
["Force Cast - Encircling Winds"] = {
194494,
},
["Enchaînement d’âme"] = {
194497,
194531,
327080,
327499,
},
["Lancer de clé à molette"] = {
194498,
},
["Vierge guerrière capturée"] = {
194499,
},
["Piétinement profanateur"] = {
194500,
201065,
225249,
},
["Souffle tourmenteur"] = {
194501,
},
["Frappe du voile"] = {
194506,
202174,
202434,
226245,
226493,
277046,
},
["Mot de pouvoir : Radiance"] = {
194509,
218589,
},
["Lumière concentrée"] = {
194513,
339984,
1238436,
1238705,
1238712,
1241688,
1280061,
1281669,
},
["Bond de l’aspirante"] = {
194515,
194516,
},
["Volonté des Vrykuls"] = {
194524,
},
["Volonté des nains de fer"] = {
194525,
},
["Volonté des taunkas"] = {
194526,
},
["Pousser à la folie"] = {
194529,
194533,
},
["Testing Lock"] = {
194530,
},
["Runomancien capturé"] = {
194532,
},
["Mot sacré : Sanctuaire"] = {
194536,
194537,
},
["Invocation de déluge saumâtre"] = {
194540,
},
["Annulation d’Affinité tellurique"] = {
194542,
},
["Volonté du Norfendre"] = {
194544,
},
["Gangre-lié"] = {
194546,
226203,
233757,
233795,
235009,
236632,
1266762,
},
["Se serrer à gauche"] = {
194549,
},
["Se serrer à droite"] = {
194550,
},
["Set Self to Pit Lord Death Phase"] = {
194551,
},
["Recommandation du Kirin Tor"] = {
194553,
},
["Œufsplosion"] = {
194555,
1268802,
1268961,
1270611,
1286972,
},
["Invocation d’un œuf de phénix"] = {
194556,
194567,
},
["Recommandation de la Lame d’ébène"] = {
194558,
},
["Recommandation de la Croisade d’argent"] = {
194559,
},
["Recommandation des Fils de Hodir"] = {
194561,
},
["Recommandation de l’Accord du Repos du ver"] = {
194562,
},
["Invocation de coup de tête de belliciste"] = {
194563,
},
["Divan confortable"] = {
194565,
194582,
194623,
},
["Conversation: Khadgar & Saurfang"] = {
194566,
},
["Recommandation du Consortium"] = {
194568,
},
["Recommandation des Sha’tar"] = {
194569,
},
["Recommandation de Thrallmar"] = {
194570,
},
["Infusion Credit"] = {
194572,
},
["Flammes de vie"] = {
194573,
},
["Recommandation du bastion de l’Honneur"] = {
194574,
},
["Recommandation de l’Expédition cénarienne"] = {
194575,
},
["Recommandation des Gardiens du temps"] = {
194576,
},
["Item - Hourglass of Eternity Mirror Image"] = {
194577,
},
["Recommandation de la ville Basse"] = {
194578,
},
["Item - Hourglass of Eternity Summon"] = {
194579,
},
["Remplace mains nues par arme à une main"] = {
194580,
},
["Item - Hourglass of Eternity Force Player Cast"] = {
194581,
},
["Marteau en os"] = {
194583,
},
["Prêt à tirer"] = {
194594,
194595,
371952,
474190,
},
["Folie de Morphaël"] = {
194596,
},
["Tourment primordial"] = {
194598,
},
["L’heure est aux amateurs : face au chasseur"] = {
194600,
},
["Souillure de la mer"] = {
194602,
197262,
197264,
197517,
198110,
215670,
215672,
215695,
227937,
228054,
228088,
228102,
228515,
230268,
231329,
231459,
232375,
},
["Cri sans âme"] = {
194603,
194841,
},
["Lance d’angoisse"] = {
194604,
332251,
},
["Recommandation de l’expédition de la Horde"] = {
194609,
},
["Trait du voile"] = {
194610,
},
["Balayage déchirant"] = {
194612,
},
["Recommandation de l'avant-garde de l'Alliance"] = {
194613,
},
["Tir sauvage"] = {
194614,
},
["Cri de la Harpie"] = {
194616,
},
["Invoquer un œil torve"] = {
194620,
},
["Invoquer des yeux torves"] = {
194621,
},
["Bug Testing - Tier Transition"] = {
194622,
},
["Send Event - Inn Greeting"] = {
194624,
},
["Beam TEST"] = {
194628,
},
["Eliminer"] = {
194629,
194630,
194631,
210991,
234105,
244994,
245525,
},
["Rétrécissement de siphon de mana"] = {
194634,
},
["Item - Hourglass of Eternity - Spawn Whisper"] = {
194635,
},
["Déchirure maudite"] = {
194636,
},
["Malédiction de l’espoir"] = {
194640,
},
["Play drum 3, summon NPCs, kill credit"] = {
194647,
},
["Item - Hourglass of Eternity - Despawn Whisper"] = {
194652,
},
["Longévité runique"] = {
194653,
},
["Rétrécissement de siphon de mana - effet cumulatif"] = {
194654,
},
["Décomposition rapide"] = {
194662,
250241,
250694,
250696,
250697,
255203,
},
["Rage fantomatique"] = {
194663,
228611,
},
["Voyage de l’esprit"] = {
194669,
208158,
214530,
256697,
368054,
368071,
368793,
368812,
},
["Fissure temporelle"] = {
194670,
194672,
},
["A travers feu et flammes"] = {
194676,
194677,
},
["Bile infecte"] = {
194686,
194687,
194688,
208044,
},
["Manchettes peau-de-guerre"] = {
194695,
194703,
194711,
},
["Ceinture peau-de-guerre"] = {
194696,
194704,
194716,
},
["Garde-épaules peau-de-guerre"] = {
194697,
194705,
194717,
},
["Pantalon peau-de-guerre"] = {
194698,
194706,
194712,
},
["Masque peau-de-guerre"] = {
194699,
194707,
194713,
},
["Gants peau-de-guerre"] = {
194700,
194708,
194714,
},
["Souliers peau-de-guerre"] = {
194701,
194709,
194715,
},
["Pourpoint peau-de-guerre"] = {
194702,
194710,
194718,
},
["Manchettes en cuir-effroi"] = {
194719,
194727,
194787,
},
["Ceinture en cuir-effroi"] = {
194720,
194728,
194788,
},
["Garde-épaules en cuir-effroi"] = {
194721,
194729,
194789,
},
["Pantalon en cuir-effroi"] = {
194722,
194730,
194786,
},
["Masque en cuir-effroi"] = {
194723,
194731,
194784,
},
["Gants en cuir-effroi"] = {
194724,
194732,
194790,
},
["Souliers en cuir-effroi"] = {
194725,
194733,
194785,
},
["Pourpoint en cuir-effroi"] = {
194726,
194734,
194791,
},
["Bracières de ligebataille"] = {
194735,
194743,
194751,
},
["Ceinturon de ligebataille"] = {
194736,
194744,
194756,
},
["Spallières de ligebataille"] = {
194737,
194745,
194757,
},
["Jambières de ligebataille"] = {
194738,
194746,
194752,
},
["Heaume de guerre de ligebataille"] = {
194739,
194747,
194753,
},
["Poignes de ligebataille"] = {
194740,
194748,
194754,
},
["Bottines de ligebataille"] = {
194741,
194749,
194755,
},
["Haubert de ligebataille"] = {
194742,
194750,
194758,
},
["Bracières tombécailles"] = {
194759,
194767,
194796,
},
["Ceinturon tombécaille"] = {
194760,
194768,
194797,
},
["Spallières tombécailles"] = {
194761,
194769,
194798,
},
["Jambières tombécailles"] = {
194762,
194770,
194792,
},
["Heaume de guerre tombécaille"] = {
194763,
194771,
194794,
},
["Poignes tombécailles"] = {
194764,
194772,
194799,
},
["Bottines tombécailles"] = {
194765,
194773,
194793,
},
["Haubert tombécaille"] = {
194766,
194774,
194795,
},
["Cerceau enflammé"] = {
194775,
213325,
},
["Couchage pour mascotte en cuir"] = {
194776,
},
["Laisse en cuir pour mascotte"] = {
194778,
213314,
445569,
},
["Divan confortable en cuir"] = {
194779,
},
["Harnais de monte de noble-bois"] = {
194780,
},
["General Trigger 10 to Chained Stuff"] = {
194802,
},
["Play drum 2, summon NPC, kill credit"] = {
194804,
},
["Play drum 1, summon NPCs, kill credit"] = {
194805,
},
["Mère des diablotins"] = {
194806,
},
["Croc de Grisemuseau"] = {
194807,
},
["Liste de plans : Bottes des îles Brisées"] = {
194813,
},
["Drelanim Murmevent"] = {
194814,
194816,
205733,
205737,
205738,
},
["Technique de dépeçage : cuir de peau-roche (rang 1)"] = {
194817,
},
["Technique de dépeçage : cuir de peau-roche (rang 2)"] = {
194818,
},
["Technique de dépeçage : cuir de peau-roche (rang 3)"] = {
194819,
},
["Technique de dépeçage : écaille de tempête (rang 1)"] = {
194820,
},
["Technique de dépeçage : écaille de tempête (rang 2)"] = {
194821,
},
["Technique de dépeçage : écaille de tempête (rang 3)"] = {
194822,
},
["Technique de dépeçage : gangrepeau (rang 1)"] = {
194823,
},
["Technique de dépeçage : gangrepeau (rang 2)"] = {
194824,
},
["Technique de dépeçage : gangrepeau (rang 3)"] = {
194825,
},
["Technique de dépeçage : dent intacte"] = {
194826,
},
["Technique de dépeçage : griffe intacte"] = {
194827,
},
["Technique de dépeçage : boucherie de Legion"] = {
194828,
},
["Technique de dépeçage : éviscération de Legion"] = {
194829,
},
["Patron : Pourpoint peau-de-guerre"] = {
194830,
},
["Exhumation"] = {
194837,
},
["Test Legion Creep"] = {
194838,
},
["Tempête d’os"] = {
194844,
196528,
196545,
264700,
273384,
285267,
285268,
285269,
300667,
306141,
306513,
315178,
315180,
315543,
320196,
320197,
329865,
331223,
331224,
332567,
400413,
1256874,
1256876,
1305698,
1305699,
1305764,
1305765,
},
["Piège d’énergie"] = {
194845,
194848,
194863,
194867,
},
["Lancer le scénario"] = {
194854,
195504,
199359,
199362,
200171,
200172,
200213,
200224,
200574,
201617,
201618,
202500,
202501,
203241,
203243,
215653,
218015,
232169,
233202,
237735,
292027,
389597,
389621,
397735,
401289,
405490,
412898,
1293798,
},
["Grenade de feu draconique"] = {
194855,
194858,
},
["Ping Nearby Bear"] = {
194857,
},
["Déflagration de feu draconique"] = {
194859,
},
["Liste de patrons : armure peau-de-guerre"] = {
194862,
},
["Flèche toxique"] = {
194868,
},
["Contrôleur de siphon de mana"] = {
194869,
194870,
},
["Ritssyn - Conversation 01"] = {
194876,
},
["Test Legion Spike"] = {
194877,
},
["Serres glaciales"] = {
194878,
194879,
241267,
},
["Invocation de Drogbar pour la quête du tambour"] = {
194889,
},
["Patron : Armure de ligebataille"] = {
194891,
},
["Patron : Haubert de ligebataille"] = {
194892,
},
["Leurre gestation"] = {
194894,
},
["Hurlement affaiblissant"] = {
194896,
},
["Drum 3, summon NPC 2"] = {
194897,
},
["Plan : Casques des îles Brisées"] = {
194898,
},
["Flèche sombre"] = {
194900,
194943,
443605,
443617,
448569,
448571,
},
["Gain de niveau : apprenti"] = {
194901,
},
["Possession de la bête gangrenée"] = {
194903,
},
["Play drum 3 summon drogbar"] = {
194905,
},
["Aura de tambour 3"] = {
194906,
},
["Température négative"] = {
194907,
195752,
380154,
},
["Sans remords"] = {
194910,
1266328,
},
["Vents mordants"] = {
194911,
289625,
314132,
314134,
391113,
391114,
391116,
391741,
},
["Avancée glaciale"] = {
194913,
195975,
232752,
281491,
391892,
394500,
},
["Tous serviront"] = {
194916,
},
["Pustules pestilentielles"] = {
194917,
220211,
},
["Arme runique chancreuse"] = {
194918,
195758,
},
["Robustesse glaciale améliorée"] = {
194920,
},
["Provocation des gardes"] = {
194923,
194967,
194968,
},
["Au-delà des portes"] = {
194926,
},
["Secrets gangrenés : choix - Dévastation / Vengeance"] = {
194938,
},
["Secrets gangrenés : spécialisation Dévastation choisie"] = {
194939,
},
["Secrets gangrenés : spécialisation Vengeance choisie"] = {
194940,
},
["Domination débridée"] = {
194947,
245058,
245061,
},
["Patron : Garde-épaules peau-de-guerre"] = {
194948,
},
["Liste de patrons : travail du cuir de Haut-Roc"] = {
194952,
},
["Genn - Provocation de gardeffroi 04"] = {
194954,
},
["Genn - Provocation de gardeffroi 01"] = {
194955,
},
["Fauchage d’âme"] = {
194956,
287848,
288011,
288012,
288388,
},
["Gain de niveau : compagnon"] = {
194957,
},
["Lâche"] = {
194958,
},
["Liste de patrons : travail du cuir azsunien"] = {
194959,
},
["Échos d’âme"] = {
194960,
194966,
194969,
194981,
330462,
},
["Tour de garde d’A’shran"] = {
194961,
},
["Gain de niveau : expert"] = {
194962,
},
["Patron : Spallières de ligebataille"] = {
194965,
},
["Play drum 2, summon NPC 2, cast"] = {
194974,
},
["Play drum 2, summon NPC 3"] = {
194975,
},
["Patron : Pourpoint peau-de-guerre (rang 2)"] = {
194976,
},
["Rugissement guerrier"] = {
194980,
},
["Vrykul tombé"] = {
194988,
},
["Play drum 1, summon NPC 2"] = {
194989,
},
["Piège gangrené"] = {
194990,
194991,
214735,
214806,
235957,
235958,
235959,
235960,
235962,
235970,
254943,
},
["Cry Havoc and Let Slip the Illidari!: Allari Taught"] = {
194996,
},
["Liste de patrons : travail du cuir avancé de Haut-Roc"] = {
194997,
},
["Quest Complete: Exorcism"] = {
195002,
},
["Liste de patrons : travail du cuir azsunien avancé"] = {
195003,
},
["Téléportation au 1er étage"] = {
195009,
},
["Chi - Téléportation au rez-de-chaussée"] = {
195010,
},
["Téléportation au 2e étage"] = {
195012,
},
["Cry Havoc and Let Slip the Illidari!: Cyana Taught"] = {
195019,
},
["Cry Havoc and Let Slip the Illidari!: Kayn Taught"] = {
195020,
},
["Cry Havoc and Let Slip the Illidari!: Kor'vas Taught"] = {
195021,
},
["Cry Havoc and Let Slip the Illidari!: Mannethrel Taught"] = {
195022,
},
["Sceau temporel"] = {
195023,
},
["Ascension de Mayla"] = {
195026,
},
["Nuage de fumée tourbillonnant"] = {
195027,
},
["Pilote de déchiqueteur"] = {
195029,
},
["Frappe de défiance"] = {
195031,
195033,
195035,
195036,
195038,
224473,
260040,
},
["Niveau de radiation"] = {
195034,
},
["Eaux de récupération"] = {
195043,
195046,
195060,
267602,
267606,
300557,
},
["Invocation de Zinnin"] = {
195044,
195045,
},
["Griffure terrifiante"] = {
195047,
},
["Téléporteur de départ de Navarrogg"] = {
195048,
},
["Larves fouisseuses"] = {
195049,
},
["Regard rayonnant"] = {
195051,
195054,
195058,
195061,
210156,
210157,
210160,
210161,
235826,
235828,
235829,
235831,
253990,
253991,
253993,
253994,
},
["Slimeweed Trigger"] = {
195053,
},
["Ping gluantine"] = {
195055,
},
["Appel des lames de guerre"] = {
195057,
195151,
195154,
208338,
208464,
},
["Cosmetic - Channel - Helya Empowers Warswords"] = {
195062,
},
["Invocation de Jubeka"] = {
195065,
195066,
},
["Invocation de Shinfel"] = {
195067,
195068,
},
["Prise de commandement du Cercle terrestre"] = {
195070,
},
["Libérer Kayn et Altruis"] = {
195075,
},
["Ordre du Cercle terrestre"] = {
195078,
},
["Transformation en gnome"] = {
195086,
},
["Barrage putride"] = {
195087,
195088,
},
["Salutation de l’infirmière Yang"] = {
195089,
195090,
},
["Création d’un patron de travail du cuir"] = {
195093,
},
["Entaille corallienne"] = {
195094,
},
["Liste de patrons : travail du cuir d’artisan de Haut-Roc"] = {
195098,
},
["Une bête à débusquer : retour au camp"] = {
195100,
},
["Liste de patrons : travail du cuir azsunien d’artisan"] = {
195101,
},
["Placer la cache de défenseur"] = {
195102,
},
["Ombre de Xavius"] = {
195106,
208728,
209014,
},
["Dungeon Temp Nightmare Shader"] = {
195110,
},
["Vision du marteau"] = {
195111,
},
["Vision d’espoir"] = {
195117,
},
["Force General Trigger to Kayn"] = {
195124,
},
["Réparation de batterie"] = {
195130,
471191,
1223933,
},
["Marque des Aldrachi"] = {
195131,
},
["Appel des esprits de la terre"] = {
195132,
195134,
},
["L’invasion de Niskara : abandon de quête"] = {
195133,
},
["Ebyssian Conversation"] = {
195135,
},
["Invocation de Nuage rouge"] = {
195136,
},
["Appel des Sombres-Pierres"] = {
195144,
195145,
},
["Appel des Cornes-Célestes"] = {
195146,
195148,
},
["Puissance de l’âme"] = {
195147,
1315556,
},
["Appel des Crins-de-Rive"] = {
195149,
195150,
},
["Stop the Bombardment: Illidari Foothold Demon Ward Area Trigger"] = {
195152,
},
["Arrêtez le bombardement : projectile de défense de la Garde démoniaque 01"] = {
195153,
},
["Cosmetic - Skin Hippogryph"] = {
195156,
},
["Objet ajouté - peau de Glace-Hurlante"] = {
195157,
},
["Objet ajouté - peau d’Occu’thar"] = {
195158,
},
["Objet ajouté - peau d’Horridon"] = {
195159,
},
["Objet ajouté - peau de Fenryr"] = {
195160,
},
["Objet ajouté - écaille de Drakol’nir"] = {
195161,
},
["Objet ajouté - écaille de Dédain-du-Néant"] = {
195162,
},
["Objet ajouté - écaille de Sartharion"] = {
195163,
},
["Objet ajouté - écaille de Garalon"] = {
195164,
},
["Objet ajouté - écaille de Serpentrix"] = {
195165,
},
["Objet ajouté - énorme écaille d’hippogriffe"] = {
195166,
},
["Bassin tourbillonnant"] = {
195167,
},
["Conséquences"] = {
195170,
202145,
1239041,
1239044,
},
["Puissant heurtoir"] = {
195172,
257336,
277648,
296748,
360244,
},
["Chapeau de pirate"] = {
195175,
195184,
195208,
195209,
240354,
252046,
257086,
258160,
272859,
283236,
344769,
},
["Trident sashj’tar"] = {
195179,
195186,
},
["Déchirure de moelle"] = {
195182,
290541,
290558,
316746,
},
["Parler au naufragé captif"] = {
195183,
},
["Contre-mesure"] = {
195189,
1298988,
},
["Geyser aquatique"] = {
195212,
195217,
196027,
254172,
254173,
254175,
},
["Activation des contre-mesures"] = {
195213,
196169,
200364,
204588,
},
["Couvre-œil"] = {
195219,
284907,
},
["Startquest Choice 1"] = {
195221,
},
["Fouette-Tempête"] = {
195222,
207835,
},
["Startquest Choice 2"] = {
195223,
},
["Startquest Choice 3"] = {
195224,
},
["Stop the Bombardment: Legion Devastator Missile Visual"] = {
195226,
},
["Gel de la salle"] = {
195227,
},
["Summon Archmage 3"] = {
195228,
},
["Feindre la mort permanent (brûlé, étourdi, impossible à pister, interaction impossible, insensible)"] = {
195230,
},
["Émergence de Helya"] = {
195231,
},
["Ames consumées"] = {
195233,
},
["Appel des eaux"] = {
195234,
},
["Mod Scale -90%"] = {
195239,
},
["Branchies tranchantes"] = {
195240,
},
["Patron : Cerceau enflammé"] = {
195241,
},
["Ames récupérées"] = {
195242,
},
["Aux pieds légers"] = {
195244,
199401,
199407,
},
["Interact demon vellum, summon NPCs, kill credit"] = {
195246,
},
["Double"] = {
195250,
219051,
},
["Bulle d’emprisonnement"] = {
195253,
},
["Faux tourbillonnante"] = {
195254,
196517,
},
["Larry Test Polymorph Blue Jewel"] = {
195257,
},
["Couteau à dépecer de la mère"] = {
195258,
195260,
},
["Convocation de l’archimage Modera"] = {
195264,
},
["Ciel ténébreux"] = {
195265,
},
["Art de la mort"] = {
195266,
},
["Puissance des mille grues"] = {
195269,
},
["Entrer dans le tourbillon"] = {
195271,
196756,
},
["Armure renforcée"] = {
195282,
212277,
232046,
232244,
253084,
267279,
},
["Bonne série"] = {
195283,
1224108,
1224110,
},
["Ressac"] = {
195284,
195288,
195396,
264144,
264166,
265366,
268689,
289487,
289490,
299777,
299805,
299900,
355451,
388529,
389872,
389875,
389876,
396869,
427727,
427728,
469721,
469811,
469812,
1298212,
},
["Invocation de Kor’vas Roncesang"] = {
195286,
},
["Invocation de Kayn Solfurie"] = {
195287,
222951,
},
["Poings du vent"] = {
195291,
},
["Cri débilitant"] = {
195293,
219053,
258128,
},
["Bon karma"] = {
195295,
195312,
195318,
280195,
285594,
},
["Entrer dans le tourbillon supérieur"] = {
195296,
},
["Focalisation spirituelle"] = {
195298,
280197,
},
["Transfert de puissance"] = {
195300,
195321,
337762,
395342,
},
["Projection arcanique"] = {
195301,
225212,
303674,
1303983,
},
["Eau tourbillonnante"] = {
195309,
453407,
465843,
},
["Bond d’Erasmus"] = {
195310,
},
["Interact Dormant Quill, kill credit"] = {
195313,
},
["Patron : Harnais de monte en cuir"] = {
195314,
},
["Caresse glacée"] = {
195315,
},
["Age de glace"] = {
195317,
},
["Interact Dormant Broom, kill credit"] = {
195319,
},
["Libéré, délivré"] = {
195322,
},
["Purification de flétri"] = {
195325,
197242,
},
["Liste de patrons : travail du gangrecuir"] = {
195326,
},
["Défenseur des faibles"] = {
195329,
195330,
},
["Forgé par les démons"] = {
195333,
},
["Interact Dormant Lantern, kill credit"] = {
195337,
},
["Finish druid quest, kill credit"] = {
195339,
},
["Appel de l’arme prodigieuse"] = {
195343,
},
["Appel de cristal"] = {
195344,
},
["Veines gelées"] = {
195345,
},
["Cloque"] = {
195346,
},
["Clarté de pensée"] = {
195351,
},
["La tempête fait rage"] = {
195352,
},
["Bouclier d’Alodi"] = {
195354,
},
["Formation d’ordre de mage"] = {
195356,
},
["GoGoGo Cancel"] = {
195358,
},
["Serment du long-voyant"] = {
195359,
381785,
381786,
},
["Piloter l’avion"] = {
195361,
},
["Énergie du Puits de la nuit"] = {
195362,
214571,
214572,
214577,
},
["Fureur de la furie"] = {
195363,
197156,
222266,
391078,
451327,
463457,
},
["Annulation de Piloter l’avion"] = {
195364,
},
["Ondulin fétide"] = {
195368,
},
["Aventurier chardofeuille"] = {
195369,
},
["Jeune sabre fantomatique"] = {
195370,
},
["Leave satyr at Felblaze, kill credit"] = {
195371,
},
["Leave satyr at temple, kill credit"] = {
195373,
},
["Demon Flyover Scene"] = {
195374,
},
["Bulle périodique"] = {
195375,
},
["Parler aux esprits de l’eau"] = {
195376,
},
["Rafale d’eau"] = {
195378,
267969,
270811,
299747,
307732,
388944,
389401,
400078,
414038,
443596,
449709,
450908,
},
["Lieur de lumière tellurique"] = {
195379,
},
["Bourbie aime les Murlocs"] = {
195382,
},
["Lieur de lumière tellurique rouge"] = {
195384,
},
["Lieur de lumière tellurique orange"] = {
195385,
},
["Faveur du tournoi"] = {
195386,
},
["Blessures superficielles"] = {
195389,
},
["Apparition de démons"] = {
195390,
},
["Jouteur"] = {
195391,
214626,
},
["Create TH Conversation"] = {
195398,
195404,
195406,
195408,
195411,
195413,
195415,
195426,
195436,
195443,
197276,
197389,
197404,
197405,
198671,
198701,
198705,
198707,
198710,
198711,
199122,
199123,
199124,
199125,
199583,
199608,
200668,
200670,
200673,
200690,
200792,
200801,
200893,
200894,
200895,
200971,
201029,
201034,
201103,
201104,
201105,
201106,
201107,
201254,
201282,
201338,
201339,
201341,
201851,
201878,
201912,
201914,
201916,
201955,
202050,
202185,
202738,
203799,
204096,
204097,
204098,
204103,
204104,
204105,
204106,
204107,
204108,
204111,
204112,
204113,
204115,
204116,
204117,
204187,
204188,
204189,
204296,
204297,
204298,
206571,
206713,
206772,
206773,
206990,
207008,
207153,
207464,
207468,
207470,
207474,
207475,
207476,
207478,
207521,
207522,
207530,
207539,
207585,
207660,
207661,
208241,
208356,
208358,
208360,
208374,
208389,
208390,
208393,
208395,
208404,
208455,
208456,
208476,
208477,
209147,
209295,
209299,
209319,
209320,
209345,
209362,
209372,
209382,
209383,
209384,
209392,
209445,
209451,
209535,
210459,
210473,
210497,
210640,
210668,
210717,
211216,
211420,
211456,
211463,
211560,
211564,
211688,
211690,
211694,
211728,
211730,
211731,
211738,
211753,
211820,
211823,
211824,
211826,
211827,
211960,
212050,
214080,
214874,
215162,
215163,
215379,
215408,
215609,
216237,
228475,
228498,
228680,
228681,
231307,
232540,
232570,
232571,
246077,
246079,
246226,
246227,
247047,
247052,
247053,
247055,
250200,
250202,
251632,
251633,
251848,
251850,
251886,
251887,
262866,
268661,
275716,
},
["Trombe explosive"] = {
195399,
195403,
356335,
},
["Brasier d’ombre"] = {
195401,
},
["Retraite de l’ombre"] = {
195402,
196625,
},
["Bijou JcJ de mercenaire"] = {
195405,
},
["Fanfaronnade du tournoi"] = {
195407,
},
["Canalisation de magie"] = {
195417,
195421,
196658,
196660,
196676,
196706,
196711,
196715,
200274,
200447,
258616,
},
["Déni de service"] = {
195431,
195437,
},
["Prison runique"] = {
195442,
195464,
},
["Gelé jusqu’à la moelle"] = {
195446,
195448,
288980,
338325,
},
["Voile corrompu"] = {
195450,
198589,
202818,
202819,
212800,
292222,
},
["Lamenuit"] = {
195452,
203867,
222018,
224991,
},
["Effets du bâtonnet de Syxsehnz"] = {
195461,
},
["Crédit de début du chardofeuille chapardeur"] = {
195468,
},
["Déploiement de coffre piégé"] = {
195470,
},
["Bave abrasive"] = {
195473,
},
["Rune brisée"] = {
195474,
195493,
198962,
228391,
277486,
},
["Je suis un harpon"] = {
195476,
},
["Sortie du véhicule de Bourbie"] = {
195477,
},
["Condition de sortie du véhicule de Bourbie"] = {
195478,
},
["Entrain et vigueur"] = {
195483,
195488,
195497,
},
["Coffre éminemment suspect"] = {
195484,
},
["Piège de coffre au trésor désarmé"] = {
195492,
},
["Invocation d’araignées"] = {
195494,
197408,
},
["Broche gilnéenne en argent"] = {
195498,
},
["Spécial de Baille-Fonds"] = {
195499,
195500,
195502,
},
["Barrer l’entrée du caveau"] = {
195501,
},
["Mèche courte"] = {
195505,
196326,
473115,
473117,
473119,
},
["Hache tranchante"] = {
195506,
195508,
266231,
},
["Blessures corrompues"] = {
195507,
205631,
},
["Déguisement de chardofeuille"] = {
195509,
},
["EJECTION !"] = {
195510,
},
["L’invasion commence : lancer de glaives"] = {
195514,
},
["Déchirure sombre"] = {
195520,
294515,
299615,
473023,
473629,
473631,
},
["Chevaucher un hippocampe sashj’tar"] = {
195527,
},
["Trombe orageuse"] = {
195531,
195538,
379493,
380161,
380163,
},
["Le soleil gelé"] = {
195532,
195533,
195536,
},
["Invocation d’un gangroptère vampirique"] = {
195537,
},
["Coupe sauvage"] = {
195540,
},
["Mini-totem du Cauchemar"] = {
195545,
},
["Remove Passive Health Regen (70%)"] = {
195548,
},
["Téléportation à la Couronne"] = {
195549,
},
["Disparition du conseil"] = {
195550,
196044,
},
["Réapparition du conseil"] = {
195551,
196045,
},
["Nobundo est en mouvement"] = {
195552,
},
["Ping Council"] = {
195553,
196042,
199318,
},
["Invocation de portail de mage"] = {
195555,
},
["Une peur infime"] = {
195556,
},
["Conditions de phase"] = {
195557,
196043,
199195,
199876,
200488,
219076,
255080,
259785,
261016,
261927,
263954,
},
["Marteau de justice suprême"] = {
195558,
195583,
},
["Renouveau intérieur"] = {
195559,
195606,
},
["Nuage de feu"] = {
195560,
195566,
},
["Coup de bec aveuglant"] = {
195561,
233400,
258822,
291399,
394746,
},
["PB & J"] = {
195562,
},
["Banni"] = {
195564,
},
["Choc infect"] = {
195571,
253987,
},
["Division de l’âme"] = {
195574,
223630,
228477,
228478,
321021,
387502,
1303106,
},
["Frappe submergeante"] = {
195575,
},
["Brume tournoyante"] = {
195576,
195577,
},
["Lance fantomatique"] = {
195579,
},
["Lance des damnés"] = {
195580,
},
["Morsure de Hel"] = {
195581,
198603,
},
["Fente fantomatique"] = {
195582,
},
["Tonneau fumant"] = {
195586,
195598,
195603,
},
["Transfert embrasé"] = {
195590,
195631,
195632,
195669,
},
["Boule d’eau"] = {
195595,
247041,
257968,
258050,
1297596,
},
["Vif comme le vent"] = {
195599,
195605,
},
["Stalagmite noire"] = {
195600,
195609,
195611,
},
["Ouverture d’un portail de la Légion"] = {
195604,
},
["Push Mercenary Medallion"] = {
195607,
},
["Kill Credit: \"Bad Intentions\" Feathersong Quest Gossip"] = {
195612,
},
["Item - Pocket Portal Imp Summon"] = {
195613,
},
["Création d’une caisse d’armure en mailles"] = {
195614,
},
["Glace noire"] = {
195615,
},
["Monture de mercenaire"] = {
195616,
195714,
195715,
195716,
195717,
195718,
195719,
195721,
195722,
195723,
195725,
195729,
195730,
261409,
261410,
261411,
261412,
281140,
281141,
},
["Path of Huln - Start Ping"] = {
195623,
},
["Annulation de voyage de l’esprit"] = {
195624,
},
["Portail cauchemardesque de poche périodique"] = {
195626,
},
["Occasion"] = {
195627,
279876,
473192,
1254567,
},
["Combattant insaisissable"] = {
195630,
},
["Trésor piégé"] = {
195633,
},
["Feu d’artifice du piège du trésor"] = {
195634,
},
["Histoire d’un aller et retour"] = {
195639,
},
["Coffre au trésor désarmé"] = {
195641,
},
["Jaillissement de poussière"] = {
195642,
242050,
246559,
262758,
262845,
319737,
322346,
322910,
},
["The Gauntlet Event: The Gauntlet Event TH Warning Conversation"] = {
195644,
},
["Annulation de l’aura de Nobundo"] = {
195648,
},
["Trésor sans fin"] = {
195649,
},
["Vents de travers"] = {
195650,
195651,
195653,
196061,
196062,
388369,
388398,
388401,
388407,
388410,
388988,
},
["Coffre au trésor suivant"] = {
195654,
195664,
195665,
195666,
195667,
195668,
195671,
195674,
195675,
},
["Mémoire convergente"] = {
195655,
},
["Fin du trésor"] = {
195663,
},
["Déclencheur de portail"] = {
195670,
},
["Tambour aigu"] = {
195672,
206155,
206159,
},
["Cornes aiguisées"] = {
195673,
},
["Blazesight Occulus Summon Cosmetics"] = {
195678,
},
["Dernier coffre au trésor"] = {
195680,
},
["Tambour normal"] = {
195681,
},
["Regard brûlant"] = {
195682,
195688,
195703,
},
["Tambour grave"] = {
195685,
},
["Tambour basse"] = {
195686,
},
["Aura de tambour basse"] = {
195687,
},
["Aura de tambour grave"] = {
195689,
},
["Aura de tambour normal"] = {
195690,
},
["Aura de tambour aigu"] = {
195691,
},
["Déploiement de trésor sans fin"] = {
195692,
},
["Drum Jump Aura"] = {
195695,
},
["Ascendance gangrenée"] = {
195697,
195705,
},
["Drump Jump Aura"] = {
195698,
},
["Debout !"] = {
195699,
},
["Invocation d’une manifestation de furie"] = {
195700,
},
["Localisation de bestiole"] = {
195702,
},
["Bestiole trouvée"] = {
195704,
},
["Vision de l’Aspect vert"] = {
195708,
},
["Médaillon honorable"] = {
195710,
},
["Invocation de Lohfal Peau-du-Ruisseau"] = {
195711,
},
["Kill Credit: Level Up Expert"] = {
195713,
},
["Griffes sauvages"] = {
195720,
253984,
369157,
369160,
},
["Mutilation sauvage"] = {
195724,
270121,
275086,
1303481,
1303488,
1303490,
},
["Item - Pocket Portal Imp Instakill"] = {
195733,
},
["Elu de Sargeras"] = {
195734,
195735,
197436,
},
["Red Cloud Cosmetic"] = {
195736,
},
["Brouillard de volume d’ombre"] = {
195741,
},
["Rayon rose"] = {
195743,
},
["Rivermane War Harness Visual"] = {
195746,
},
["Invocation de Halewa Calmevent"] = {
195749,
},
["Invocation de poupée usée"] = {
195753,
},
["Invocation de Garuu Pierrequeue"] = {
195754,
},
["Longe éternelle"] = {
195755,
},
["Examen du corps"] = {
195759,
},
["Disques des Titans"] = {
195762,
195763,
},
["Déflagration de purification"] = {
195764,
195770,
218842,
},
["Activation d’orbe gardien"] = {
195765,
},
["Conversation avec Irion"] = {
195766,
},
["Mutilation sombre"] = {
195767,
},
["Orbe de Titan (cosmétique)"] = {
195768,
},
["Réduction de Puissance du Maelström"] = {
195769,
},
["Liens gangrenés"] = {
195772,
195773,
212054,
214410,
214414,
226351,
226459,
236724,
},
["Présence plumelune"] = {
195775,
},
["Fièvre plumeplune"] = {
195776,
},
["Invocation de statue de plumelune"] = {
195782,
},
["Larmes lugubres"] = {
195784,
195786,
195787,
},
["Ping Jubeka"] = {
195785,
199213,
},
["Entaille ardente"] = {
195789,
204669,
204694,
270368,
},
["Quarantaine"] = {
195791,
195804,
195808,
195820,
195846,
},
["Drum 1 Visual Aura"] = {
195792,
},
["Drum 2 Visual Aura"] = {
195796,
},
["Drum 3 Visual Aura"] = {
195797,
},
["Les bruissements du vent s’adressent au personnage-joueur"] = {
195798,
},
["Matrice de défense sancteforge"] = {
195799,
195807,
195811,
195824,
},
["Séisme violent"] = {
195801,
195827,
195828,
195832,
279736,
},
["Plume de sélénien"] = {
195802,
},
["Invocation de Torgrul"] = {
195803,
},
["Mue de sélénien"] = {
195805,
},
["Faveur du Gardien des chemins"] = {
195806,
},
["Rossignol orné de joyaux"] = {
195809,
195881,
},
["D’humeur sélénienne"] = {
195810,
},
["Cristal de corpus"] = {
195814,
},
["Bat de l’aile"] = {
195816,
},
["Ping Zinnin"] = {
195817,
196041,
199209,
},
["Seat of Command: Jace's Demon Ward Area Trigger"] = {
195821,
},
["Sentinelle sancteforge"] = {
195822,
},
["Kill Credit: \"End of the Line\" Feathersong Quest Gossip"] = {
195825,
},
["Fin de quarantaine"] = {
195826,
},
["Illidari Area Trigger"] = {
195834,
},
["Propagation de Fièvre plumeplune"] = {
195837,
},
["Unused - Moonfeather Fever Spread"] = {
195839,
},
["Unused - Moonfeather Presence"] = {
195841,
},
["Hub Intro Ping"] = {
195844,
},
["Commandes du portail"] = {
195847,
},
["Ambre profond mortel"] = {
195848,
},
["Azsunite rapide"] = {
195849,
},
["Célestite polyvalente"] = {
195850,
},
["Opale royale magistrale"] = {
195851,
},
["Œil de prophétie mortel"] = {
195852,
},
["Aubastre rapide"] = {
195853,
},
["Saphir du maelström polyvalent"] = {
195854,
},
["Rubistre magistral"] = {
195855,
},
["Jonc en ambre profond"] = {
195856,
195902,
195923,
},
["Jonc en célestite"] = {
195857,
195903,
195924,
},
["Jonc en azsunite"] = {
195858,
195904,
195925,
},
["Pendentif en ambre profond"] = {
195859,
195905,
195926,
},
["Pendentif en célestite"] = {
195860,
195906,
195927,
},
["Pendentif en azsunite"] = {
195861,
195907,
195928,
},
["Bague prophétique"] = {
195862,
195908,
195929,
},
["Bague du maelström"] = {
195863,
195909,
195930,
},
["Bague en aubastre"] = {
195864,
195910,
195931,
},
["Pendentif en rubistre ensorceleur"] = {
195865,
195911,
195932,
},
["Médaillon en aubastre béni"] = {
195866,
195912,
195933,
},
["Sautoir en pandémonite tordu"] = {
195867,
195913,
195934,
},
["Pendentif en rubistre subtil"] = {
195868,
195914,
195935,
},
["Collier de prophétie tranquille"] = {
195869,
195915,
195936,
},
["Sautoir en pandémonite vindicatif"] = {
195870,
195916,
195937,
},
["Amulette du maelström sylvestre"] = {
195871,
195917,
195938,
},
["Collier de prophétie intrépide"] = {
195872,
195918,
195939,
},
["Amulette du maelström ancienne"] = {
195873,
195919,
195940,
},
["Médaillon en aubastre vertueux"] = {
195874,
195920,
195941,
},
["Gorgerin en furite déchaîné"] = {
195875,
195921,
195942,
},
["Gorgerin en furite funeste"] = {
195876,
195922,
195943,
},
["Œil de sabre"] = {
195877,
},
["Œil de sabre de Force"] = {
195878,
},
["Œil de sabre d’Agilité"] = {
195879,
},
["Œil de sabre d’Intelligence"] = {
195880,
},
["Jeu des joyaux"] = {
195882,
196067,
},
["Pierre-à-parole"] = {
195883,
},
["Brouillard mystique"] = {
195886,
196026,
},
["Aura de gardien de la transition de Thalyssra"] = {
195888,
228954,
},
["Carte de mission"] = {
195894,
},
["Adapté"] = {
195901,
336139,
},
["Appel de sang"] = {
195947,
195959,
203381,
203405,
203452,
},
["Feuilles de la voie d’Elothir"] = {
195948,
},
["Voie d’Elothir"] = {
195949,
},
["Bloc de givre"] = {
195962,
},
["Vulpin de la brume (passif)"] = {
195974,
},
["Marteau de forgeron"] = {
195978,
389594,
},
["Glace fragile"] = {
195983,
201155,
},
["7.0 Stalker's Mark Special Loot Bomb- JPCH"] = {
195990,
},
["Poches inviolables"] = {
195991,
},
["Amitié miniature"] = {
195994,
},
["Voleur authentique"] = {
196000,
196001,
},
["Chasseur de démons : sort initial"] = {
196002,
228520,
298915,
},
["L’invasion de Niskara : voir phaseableMO - Marteau gangrené"] = {
196003,
},
["Jet de rocher enflammé"] = {
196011,
},
["Fire Boulder 00"] = {
196012,
196014,
196016,
196018,
},
["Fire Boulder 01"] = {
196013,
196015,
196017,
196019,
},
["Empoigner Felo’melorn"] = {
196020,
196021,
196022,
},
["Felo’melorn"] = {
196023,
},
["_JKL Hover Test"] = {
196032,
},
["_JKL Speed Cap low"] = {
196036,
},
["_JKL Speed Cap high"] = {
196037,
},
["_JKL High Speed"] = {
196038,
},
["Ping Shinfel"] = {
196040,
},
["Élixir de Chanteplume"] = {
196046,
},
["Protocole de suppression"] = {
196047,
196068,
196070,
196072,
196074,
196213,
245276,
},
["Interaction : Fjolrik"] = {
196048,
203190,
},
["Interaction : Stokalfr"] = {
196049,
203198,
},
["Image miroir PDF"] = {
196050,
},
["FOF Visual Dummy"] = {
196051,
},
["Création d’une écaille de dragon bleu"] = {
196054,
},
["Double saut"] = {
196055,
205354,
371587,
396850,
396853,
404605,
404606,
},
["Souvenir de Huln : voile noir plus long"] = {
196056,
},
["Morsure déchirante"] = {
196064,
277075,
322965,
},
["Patron : Haubert de ligebataille (rang 2)"] = {
196065,
},
["Collecte de ronce des falaises"] = {
196069,
},
["Traqueur gangrené"] = {
196075,
196077,
},
["Appel des âmes"] = {
196078,
196925,
1225582,
1235213,
},
["Descente dans le Tréfonds"] = {
196083,
207282,
},
["Explosion de portail"] = {
196084,
231916,
235046,
},
["Force de purification"] = {
196088,
196115,
},
["Consomme Poches inviolables"] = {
196089,
},
["Notes de Kel’danath 01-02"] = {
196091,
},
["Note de Kel’danath 03"] = {
196092,
},
["Téléportation vers la grotte Sombre-Pierre"] = {
196094,
196095,
},
["Porter le chaudron drogbar"] = {
196096,
},
["Corruption absolue"] = {
196103,
260997,
},
["Contagion"] = {
196105,
267242,
337959,
337961,
453096,
},
["Mrrglrr !"] = {
196107,
196108,
},
["Pinces acérées"] = {
196111,
},
["Kill Credit for Scenario Completion"] = {
196116,
},
["Inspection du journal"] = {
196117,
},
["Balayage sectionnant"] = {
196122,
275090,
},
["Griffes brûlantes"] = {
196126,
401325,
401327,
401330,
401339,
403120,
417928,
424646,
1253519,
1253520,
1253521,
},
["Coup de Cognefort"] = {
196130,
},
["Pile de tambours du tonnerre"] = {
196131,
},
["Thunder Drum Circle Credit"] = {
196132,
},
["Rafale des marées"] = {
196133,
196135,
},
["Assaut de la fonderie"] = {
196134,
},
["Formerune instable"] = {
196136,
},
["Briseur des Rochenoires"] = {
196138,
},
["Rempart d’élémentium"] = {
196153,
1228492,
1230226,
1230277,
1230278,
1230293,
1230311,
1230615,
},
["Sables aveuglants"] = {
196154,
},
["Reconnaissance de Porte-Cendres"] = {
196163,
196168,
196193,
196212,
196323,
196324,
},
["Purification de l’âme"] = {
196166,
196257,
323436,
1266496,
1266617,
},
["Dérobade canalisée"] = {
196167,
},
["Note de Kel’danath 04"] = {
196172,
},
["Note de Kel’danath 07"] = {
196173,
},
["Kel'danath Note 08"] = {
196174,
},
["Carapace blindée"] = {
196175,
},
["Invocation d’un gardien - Taldranis"] = {
196176,
},
["Maintien de l’invocation d’un gardien - Taldranis"] = {
196177,
},
["Testing the Metal - Kill Credit"] = {
196182,
},
["Mitraille de carapace blindée"] = {
196183,
},
["Prise de contrôle"] = {
196184,
203269,
203438,
203442,
203459,
367982,
367983,
1220421,
1231305,
1232586,
1286228,
},
["Sort de couverture - note de Kel’danath"] = {
196185,
},
["Serres sanglantes"] = {
196189,
239543,
239545,
},
["Saut depuis le pont"] = {
196191,
},
["Faux bannissement"] = {
196192,
},
["Halètement tonnant"] = {
196198,
},
["Griffes terribles"] = {
196201,
196203,
},
["Rupture spatiotemporelle"] = {
196204,
},
["Réinvocation du conseil"] = {
196205,
},
["Invocation d’un squelette"] = {
196209,
196210,
257302,
257303,
257432,
257433,
268979,
318710,
321276,
324498,
333951,
338845,
339105,
411195,
1260362,
1287841,
},
["Maître du désastre"] = {
196211,
},
["Instabilité chaotique"] = {
196217,
},
["Conversation : réfugiés crins-de-rive 001"] = {
196219,
},
["Lame déferlante"] = {
196220,
196221,
},
["Dissémination"] = {
196226,
},
["Flammes résiduelles"] = {
196227,
411894,
411895,
411896,
},
["Effet post-invocation"] = {
196229,
199249,
238424,
},
["Trône de commandement"] = {
196235,
196288,
196404,
},
["Soins naturels améliorés"] = {
196240,
392378,
},
["Conversation : civils totems-de-sang 001"] = {
196241,
},
["Épuration améliorée"] = {
196248,
393024,
},
["Purifier l’esprit amélioré"] = {
196250,
383016,
},
["Invocation de maîtresse de misère"] = {
196251,
202726,
},
["Invocation de garde sinistre"] = {
196252,
202728,
},
["Le feu du ciel"] = {
196258,
},
["Remède naturel"] = {
196259,
},
["Double détoxification"] = {
196260,
},
["Détoxification rapide"] = {
196261,
},
["Vigueur impie"] = {
196263,
428921,
},
["Send Event - Objective Complete"] = {
196264,
199498,
200135,
200263,
},
["Reconnaissance de G’Hanir"] = {
196265,
196266,
},
["Inspiration ténébreuse"] = {
196269,
196606,
},
["Traqueffrois améliorés"] = {
196272,
196275,
},
["Main funeste"] = {
196283,
},
["Mod Scale 85-100%"] = {
196285,
},
["Entaille maladroite"] = {
196289,
},
["Tempête chaotique"] = {
196290,
196292,
196293,
196294,
196295,
},
["Tempête bouillonnante"] = {
196296,
196298,
196299,
},
["Trait démoniaque"] = {
196300,
242955,
264178,
280127,
280381,
403090,
418539,
464915,
},
["Dévoreur de vie"] = {
196301,
215165,
},
["Pouvoir de la terre"] = {
196302,
},
["Lutte éternelle"] = {
196304,
196305,
},
["Tourte des trois quartiers"] = {
196307,
},
["Section de cône médiane"] = {
196310,
},
["Section de cône modérément éloignée"] = {
196311,
},
["Section de cône éloignée"] = {
196312,
},
["Serres de lacération"] = {
196313,
203578,
},
["Invocation de collectionneur"] = {
196315,
196405,
},
["Récolte des cultures"] = {
196317,
},
["Percussion en piqué"] = {
196319,
},
["Déflagration du phénix"] = {
196325,
},
["Phénix ressuscité"] = {
196327,
205393,
205409,
215773,
215775,
328736,
453123,
1219304,
1219305,
},
["Gourmandise de Vent-d’Azur"] = {
196328,
},
["Invocation de tueur"] = {
196329,
196407,
},
["Invocation du basilic mort du tueur"] = {
196330,
},
["Visite de Magni"] = {
196333,
},
["[PH] Mana Missile"] = {
196334,
196336,
},
["Rugissement du drake"] = {
196335,
},
["Invocation du Kobold aux bougies"] = {
196337,
},
["Breuvage de marche-sous-l’eau"] = {
196338,
196344,
206905,
},
["Téléporteur de départ"] = {
196340,
},
["Étreinte de Zanzil"] = {
196342,
},
["Étreinte douloureuse de Zanzil"] = {
196343,
},
["Bond cruel"] = {
196346,
196348,
196354,
197709,
198095,
198269,
203600,
},
["Sort-lié"] = {
196347,
264390,
},
["Une visite particulière"] = {
196350,
},
["Visite d’Eitrigg"] = {
196351,
},
["Foi en la Lumière"] = {
196355,
196356,
379041,
379043,
},
["Faites vos prières"] = {
196358,
391186,
},
["[PH] Arcane Nova"] = {
196359,
},
["Détoxification purificatrice"] = {
196365,
196369,
},
["Invocation du mineur"] = {
196367,
},
["Bonus d’EXP - Sanctuaire d’arme prodigieuse"] = {
196374,
},
["Pelage de peau-roche gratté"] = {
196375,
},
["Lacération cruelle"] = {
196376,
},
["Cuir de peau-roche tanné"] = {
196379,
},
["Corde de basilic"] = {
196380,
},
["Contrecoup des Arcanes"] = {
196381,
211773,
},
["Doublure en cuir de peau-roche"] = {
196382,
},
["Empeigne en cuir de peau-roche"] = {
196383,
},
["Tige de botte en peau-roche"] = {
196384,
},
["Bande en cuir de peau-roche"] = {
196385,
208615,
},
["Ping Player"] = {
196386,
196389,
220707,
234666,
235024,
235203,
235577,
244648,
},
["Gangrepeau grattée"] = {
196387,
},
["Gangrecuir tanné"] = {
196388,
},
["Poussière de basilic"] = {
196390,
},
["Surcharge de mana"] = {
196392,
296072,
296074,
296075,
299522,
299624,
299875,
299876,
1237718,
},
["Lanière en gangrecuir"] = {
196395,
},
["Barde en cuir de peau-roche"] = {
196397,
196648,
208705,
},
["Sagesse des vagues"] = {
196398,
196915,
},
["Invocation de Calydus"] = {
196400,
196401,
215979,
},
["Disque de pierre"] = {
196402,
197483,
},
["Miracle divin"] = {
196409,
226277,
},
["Eradication"] = {
196412,
196414,
224943,
244969,
246408,
249114,
},
["Lumière dans les ténèbres"] = {
196415,
471668,
},
["Sérénité retrouvée"] = {
196416,
},
["Retirer le pistage"] = {
196417,
},
["Révérence"] = {
196418,
219874,
},
["Focalisation de la Lumière"] = {
196419,
210979,
210980,
},
["A Haut-Soleil"] = {
196420,
},
["Sacrifice éternel"] = {
196423,
},
["Bataille de la mesa du Voile blanc"] = {
196424,
},
["Semelle de botte en peau-roche"] = {
196425,
},
["Candle Dude After Credit"] = {
196426,
},
["Bottes solides en peau-roche"] = {
196427,
},
["Masque peau-de-guerre grossier"] = {
196428,
},
["Mots de soin"] = {
196430,
},
["Retirer les tomes"] = {
196431,
196433,
196435,
196436,
},
["Soutien sacré"] = {
196434,
},
["Gardiens de la Lumière"] = {
196437,
196463,
},
["Lit en cuir de peau-roche"] = {
196442,
},
["Patron : Couchage pour mascotte"] = {
196443,
},
["Patron : Laisse pour mascotte"] = {
196445,
},
["Lamepoing"] = {
196446,
},
["Canalisation de feu démoniaque"] = {
196447,
196448,
196449,
224322,
281362,
409889,
409890,
1217771,
1217786,
1217787,
},
["Helya"] = {
196450,
196522,
197022,
197067,
197088,
197710,
197717,
197734,
198180,
201126,
228546,
228772,
228778,
228847,
231269,
232229,
232230,
234204,
234205,
243200,
},
["Cor d’écuyer en argent"] = {
196454,
},
["Fire - Intro Boss"] = {
196455,
},
["Brassards en gangrepeau"] = {
196456,
},
["Crispin en gangrecuir"] = {
196457,
},
["Rapidité du vent"] = {
196458,
},
["Tir de siège"] = {
196459,
196465,
},
["Puissance latente"] = {
196461,
196541,
196573,
197284,
197285,
197286,
197287,
197288,
197289,
197290,
197291,
197292,
197293,
197294,
197295,
197296,
197297,
197298,
197299,
197300,
197301,
197302,
197303,
197304,
197305,
197306,
197307,
197308,
197309,
197310,
197311,
197312,
197313,
197314,
197315,
197316,
197317,
197318,
197319,
},
["Conversation: Torok Frag Taunt"] = {
196464,
},
["Conversation: Torok Kill Quest Taunt"] = {
196466,
},
["Chanfrein en peau-roche"] = {
196467,
},
["Barde d’encolure en peau-roche"] = {
196468,
},
["Caparaçon en peau-roche"] = {
196469,
},
["Récipient en verre violet"] = {
196470,
},
["Charme en tellurium inerte"] = {
196471,
},
["Fiole de mort-boyaux"] = {
196472,
},
["Tapisserie bien-née d’avant-guerre"] = {
196473,
},
["Coupe-papier de noble"] = {
196474,
},
["Tambour de début de piste"] = {
196475,
},
["Hameçon en os d’élan"] = {
196476,
},
["Pyrolithe polie à la main"] = {
196477,
},
["Roule-gemme drogbar"] = {
196478,
},
["Arc en bois de pierre"] = {
196479,
},
["Coupe de diablotin"] = {
196480,
},
["Chronique en peau écorchée"] = {
196481,
},
["Abyssal déformé"] = {
196482,
},
["Orbe de chaos intérieur"] = {
196483,
},
["Haubert en dent de molosse"] = {
196484,
},
["Forcer le travail du cuir"] = {
196485,
},
["Rénovation purifiée"] = {
196487,
196488,
},
["Prières sanctifiées"] = {
196489,
196490,
},
["Bulle sashj’tar"] = {
196491,
},
["Renouveau de la foi"] = {
196492,
196529,
196532,
210994,
},
["Channel Magic - Small Artifact XP"] = {
196493,
},
["Percer une bulle sashj’tar"] = {
196494,
},
["Bond vorace"] = {
196495,
196496,
196497,
197549,
197556,
197558,
197560,
200115,
215662,
221324,
221325,
253605,
339629,
339649,
459751,
459753,
462027,
},
["Terre agitée"] = {
196498,
366102,
366104,
366111,
366114,
366115,
395559,
395560,
395561,
395562,
395563,
395565,
},
["Channel Magic - Medium Artifact XP"] = {
196499,
},
["Channel Magic - Large Artifact XP"] = {
196500,
},
["Communion avec la terre"] = {
196505,
},
["Forcer le personnage-joueur à communier avec la terre"] = {
196507,
},
["Frénésie de griffes"] = {
196512,
213735,
213736,
283067,
283072,
467021,
},
["Lien magique"] = {
196515,
},
["Fire - Boss Defeated"] = {
196520,
},
["Invocation de focalisateur de lumière stellaire"] = {
196521,
},
["Demon Detainment: Quest Complete"] = {
196523,
},
["Balise de lumière stellaire"] = {
196525,
196531,
196535,
196554,
196572,
},
["Starlight Focus Visual"] = {
196527,
},
["Piège de la gardienne"] = {
196533,
196544,
196579,
196580,
196584,
196585,
226093,
226098,
226099,
227215,
227216,
228624,
},
["Sauver les blessés"] = {
196537,
196539,
196547,
196548,
196551,
},
["Regard des Sargereï"] = {
196540,
},
["Foi en l’Unique"] = {
196542,
},
["Déflagration du chaos"] = {
196546,
219195,
387108,
},
["Consomption de flétrissement"] = {
196549,
215884,
},
["Soins…"] = {
196556,
},
["Invocation de terre déchaînée"] = {
196557,
},
["Guérison fulgurante"] = {
196559,
},
["Son de ver"] = {
196560,
196564,
},
["Fire - Boss Fight"] = {
196561,
},
["Magie volatile"] = {
196562,
196570,
196764,
215857,
215859,
444966,
444967,
},
["Rejeton abyssal"] = {
196565,
196568,
},
["Fire - Boss Shout"] = {
196571,
},
["Patron : Barde en cuir de peau-roche"] = {
196574,
},
["Rayon apaisant"] = {
196577,
},
["Bénédiction de T’uure"] = {
196578,
196644,
},
["Œil cristallin d’Undravius"] = {
196583,
},
["Explosion d’âmes"] = {
196587,
257395,
270160,
270161,
307023,
},
["Summon Miniboss A"] = {
196588,
196619,
},
["Summon Miniboss B"] = {
196589,
196620,
},
["Summon Miniboss C"] = {
196590,
196646,
},
["Regard mortifère"] = {
196591,
237236,
},
["Soin bienfaisant"] = {
196596,
},
["Foi renouvelée"] = {
196601,
341997,
},
["Domestique divin"] = {
196602,
},
["Abus de pouvoir"] = {
196605,
216125,
},
["Mousson"] = {
196609,
196610,
196613,
196614,
196622,
196624,
196629,
196630,
196632,
196634,
196635,
},
["Délivré du mal"] = {
196611,
},
["Conversation: Kor'vas Quest Accept"] = {
196626,
},
["Adventuring Anxieties - Kill Credit"] = {
196628,
},
["Note de Kel’danath 06"] = {
196631,
},
["Note de Kel’danath 05"] = {
196636,
},
["Coup de bélier"] = {
196637,
196638,
279800,
},
["Déchirure ténébreuse"] = {
196639,
219107,
394235,
440208,
},
["Invocation de terre pacifiée"] = {
196640,
},
["Bélier de combat"] = {
196641,
},
["Kodo de combat"] = {
196642,
},
["Fraaa-aaappe"] = {
196647,
},
["Etoilement"] = {
196649,
196663,
},
["A New Direction: Choice - Kayn/Altruis"] = {
196650,
},
["Invalidation"] = {
196656,
226783,
315277,
315281,
315282,
320249,
},
["Une nouvelle direction : choisir Kayn"] = {
196661,
},
["Une nouvelle direction : choisir Altruis"] = {
196662,
},
["Résonance magique"] = {
196665,
},
["Résonance du givre"] = {
196666,
},
["Trame de l’univers"] = {
196667,
},
["Stuff of the Universe Trigger"] = {
196668,
},
["Purge de la corruption"] = {
196669,
},
["Arrachage"] = {
196672,
220599,
262751,
},
["Marcheur des plans"] = {
196674,
196675,
},
["Kill Credit: Hunting Skill"] = {
196679,
196680,
212840,
},
["Esprit d’Eche’ro"] = {
196681,
},
["Invocation des Naaru"] = {
196684,
196685,
196687,
},
["Send Victory Ping"] = {
196689,
},
["Send Defeat Ping"] = {
196690,
},
["Level Up Eligible Shaman - Earth"] = {
196692,
},
["Voix psychique"] = {
196704,
},
["Image divine"] = {
196705,
336400,
336401,
392988,
392990,
405216,
405963,
409387,
409395,
},
["Vie après la mort"] = {
196707,
322719,
},
["Aethas"] = {
196708,
},
["Seigneur des flammes"] = {
196710,
215320,
224103,
224105,
226802,
226804,
},
["Lancer 50 points"] = {
196712,
},
["Torche à 50 points (attraper)"] = {
196713,
},
["Jonglage avec torche (autre, lent)"] = {
196714,
},
["Jonglage avec torche (autre, moyen)"] = {
196716,
},
["Jonglage avec torche (autre, rapide)"] = {
196717,
},
["Fracasse-tonneau !"] = {
196720,
},
["Infusion légère"] = {
196721,
325093,
},
["Sacrifice de l’âme du mystique"] = {
196724,
},
["Livraison spéciale"] = {
196730,
196732,
196733,
196734,
287049,
287054,
1217874,
},
["Sacrifice de Sevis Viveflamme"] = {
196731,
},
["Sevis, sacrifie-moi"] = {
196735,
},
["Combo aveuglant"] = {
196736,
228563,
},
["Forte tolérance"] = {
196737,
},
["Combinaison de coups"] = {
196740,
196741,
},
["Orbite de chi"] = {
196743,
196744,
196745,
196746,
196747,
196748,
},
["Diablotin en colère"] = {
196753,
},
["Invocation du Bradley"] = {
196754,
},
["Fabriquer un cerf-volant corne-céleste"] = {
196757,
},
["Cerf-volant corne-céleste abandonné"] = {
196759,
},
["Portail à diablotins"] = {
196760,
},
["Kill Credit: Level Up Apprentice"] = {
196761,
},
["Focalisation intérieure"] = {
196762,
196773,
390693,
},
["Aura de portail - générateur de diablotins"] = {
196763,
},
["Diablotins en colère"] = {
196765,
},
["Invocation : Brandolf"] = {
196766,
},
["Maintien de l’invocation : Brandolf"] = {
196767,
},
["Cerf-volant corne-céleste plumeroc"] = {
196768,
},
["Générateur de diablotins"] = {
196777,
},
["Anneau sculpté en os d’aigle"] = {
196784,
},
["Mains de foudre"] = {
196786,
220062,
},
["Lien du Néant"] = {
196789,
196804,
196805,
196806,
196824,
196835,
203583,
203584,
203585,
203586,
203587,
203588,
203589,
203590,
207810,
207811,
207812,
},
["Transfert de pierre"] = {
196791,
246935,
},
["Invocation de carpe"] = {
196792,
},
["Invocation de machine volante"] = {
196793,
196794,
},
["Invocation de marcheur du Vide"] = {
196795,
228724,
},
["Regard gangrené"] = {
196796,
196797,
200594,
213198,
},
["Porter une barricade drogbar"] = {
196803,
},
["Désolation des Arcanes"] = {
196807,
217986,
217995,
218000,
},
["Choc mo’arg"] = {
196808,
},
["Éruption de lumière"] = {
196812,
220285,
235510,
235511,
235512,
235518,
235520,
464047,
1243852,
},
["Lumière bénie"] = {
196813,
},
["Souffle de la mort"] = {
196814,
331084,
331085,
331098,
332839,
346244,
346247,
414540,
414543,
},
["Déployer une barricade drogbar"] = {
196815,
},
["Lumière tranquille"] = {
196816,
},
["Carp Toy Water Validate"] = {
196820,
},
["Ouverture des prisons"] = {
196821,
196992,
196993,
197009,
197010,
},
["Cœur de chasseur : dissimulation de piège"] = {
196823,
},
["Glaive tourbillonnant"] = {
196829,
196830,
},
["Sled Vehicle Visual"] = {
196831,
},
["Barrel Vehicle Visual"] = {
196832,
},
["Carcan d’âme"] = {
196833,
},
["Carpe miniature – Délais de disparition"] = {
196837,
},
["Lancer de carcan d’âme"] = {
196841,
},
["Lancer une barricade drogbar"] = {
196842,
196843,
},
["Majesté du noble-bois"] = {
196847,
},
["Tonneau flottant"] = {
196848,
},
["Flétri empalé"] = {
196849,
},
["Jouer la scène d’invocation d’Ysera"] = {
196850,
},
["Fil de fer"] = {
196861,
256148,
},
["Battle Bonds - Kill Credit"] = {
196863,
},
["Maître empoisonneur"] = {
196864,
378436,
},
["Ping Chêneau Buffle-de-Fer"] = {
196865,
},
["Pilfered Provisions Start Credit"] = {
196872,
},
["Cosmetic - Druid Morph Impact (5x)"] = {
196873,
},
["Concentration sacrée"] = {
196874,
221660,
221661,
},
["Conversation: Torok Stonedark Crystal Taunt"] = {
196878,
},
["Prières solennelles"] = {
196879,
},
["Invocation d’un ferrailleur"] = {
196880,
},
["Impulsion farouche"] = {
196881,
196884,
202498,
202505,
215802,
1262328,
1263592,
1263594,
},
["Explosion d’esprit"] = {
196883,
274817,
},
["Pas de quartier"] = {
196885,
198324,
198330,
228631,
228632,
228633,
},
["Brume du seigneur de l’effroi"] = {
196890,
196891,
196934,
},
["Mer tourmentée"] = {
196900,
},
["Aura de pierre de démon"] = {
196904,
},
["Rayon de détection du requin"] = {
196906,
},
["Invocation de Neige-Plume"] = {
196908,
219906,
224263,
},
["Hunter Artifacts - Dalaran Aura"] = {
196909,
},
["Réanimation de furtif"] = {
196910,
198832,
198837,
248312,
},
["Techniques des Ombres"] = {
196911,
196912,
},
["Folie ou génie"] = {
196920,
},
["Pas vu, pas pris"] = {
196922,
462784,
462797,
1213890,
1219716,
},
["Martyr fervent"] = {
196923,
223316,
225833,
},
["Puissance du croisé"] = {
196926,
},
["Groupe d’abordage"] = {
196927,
209752,
209754,
},
["Gorgé d’âmes"] = {
196930,
212746,
213003,
},
["Coûte que coûte"] = {
196931,
},
["Totem vaudou"] = {
196932,
196935,
268984,
268990,
269050,
297423,
},
["Puissants explosifs"] = {
196933,
246111,
},
["Tireur rapide"] = {
196938,
},
["Destin sinistre"] = {
196943,
327393,
327396,
327397,
},
["Seigneur de l’ombre"] = {
196945,
},
["Vol de l’ombre"] = {
196948,
196949,
},
["Invocation d’un requin"] = {
196950,
},
["Baguette de Khadgar"] = {
196952,
197024,
},
["Déluge brûlant"] = {
196956,
196967,
},
["Vision de l’eau"] = {
196963,
},
["Frost DK - Entrance"] = {
196966,
},
["[DNT] Feeding Time"] = {
196968,
},
["Suramar Intro - Preload Personal Phase"] = {
196972,
},
["Tir de bestioles"] = {
196974,
},
["Conversation - Disgraced Runecarver"] = {
196975,
},
["Maître des Ombres"] = {
196976,
196980,
252091,
},
["Incantation des Arcanes dirigée"] = {
196978,
},
["Apparition d’un diablotin d’ombre"] = {
196981,
},
["Violente énergie gangrenée"] = {
196987,
196988,
196989,
197184,
204762,
204763,
},
["Eau vivante"] = {
196994,
},
["Chevalier de la mort Givre - trône 1"] = {
196999,
},
["Manœuvrabilité"] = {
197000,
197003,
201188,
433871,
442254,
442255,
},
["Frost DK - Complete 1"] = {
197001,
197079,
},
["Aura ténébreuse verte"] = {
197005,
},
["Entrer dans la baliste sashj’tar"] = {
197006,
},
["Intention de tuer"] = {
197007,
381630,
},
["Tirez au laser !"] = {
197008,
197043,
},
["Living Water Aura Visual and Area Trigger"] = {
197011,
},
["Morsure drainante"] = {
197013,
256475,
262589,
265725,
265735,
314451,
361313,
},
["Shark Summon Aura"] = {
197015,
},
["Jeremy's Roots"] = {
197018,
},
["Mini Schlingo"] = {
197019,
197028,
},
["Mécanotrotteur"] = {
197021,
},
["Droit au but"] = {
197023,
},
["Faible écho arcanique"] = {
197027,
},
["Ping d’écho"] = {
197029,
197094,
197095,
},
["Vrille de sang"] = {
197035,
},
["Activation des objets de la prison"] = {
197037,
},
["Expert des étendues sauvages"] = {
197038,
},
["Tir laser"] = {
197041,
},
["Charger la porte"] = {
197048,
},
["Cacher Tyrosus"] = {
197057,
197058,
},
["Écorcepierre"] = {
197061,
},
["Frost DK - Complete 2"] = {
197063,
},
["Chevalier de la mort Givre- Terminer 3"] = {
197065,
},
["Charge de brave-guerrier"] = {
197066,
197508,
},
["Collecting Spirits Credit"] = {
197068,
},
["Destruction d’incubateur"] = {
197069,
},
["Barrage de roche"] = {
197070,
197074,
197077,
},
["Décryptage d’écho"] = {
197071,
},
["Vrille de sang périodique"] = {
197072,
},
["Démarrer une conversation partagée"] = {
197075,
},
["Brèche de pierre"] = {
197081,
197082,
},
["Festin de l’âme"] = {
197083,
205310,
205311,
},
["Stohp"] = {
197087,
},
["Écho arcanique clignotant"] = {
197089,
},
["Écho arcanique vibrant"] = {
197090,
},
["Neurotoxine"] = {
197091,
206328,
273563,
280032,
},
["Blade Credit"] = {
197092,
},
["Restless Sea Victory Reward (Shrine 01)"] = {
197093,
},
["Murmure des morts"] = {
197096,
197097,
228417,
228570,
228587,
228589,
228591,
},
["Cosmetic - Magic Channel Omni (State)"] = {
197100,
},
["Métamorphose : poisson"] = {
197105,
197106,
197109,
197110,
197113,
254177,
},
["Dégâts de combat"] = {
197108,
},
["Tentacule perforant"] = {
197112,
197117,
197186,
197596,
197597,
},
["Immixtion"] = {
197114,
214825,
214827,
217349,
},
["Tormented Earth Visual"] = {
197116,
},
["Lancer le scénario de Mardum"] = {
197118,
},
["General Trigger 10 to Hunter NPCs"] = {
197122,
},
["Malice persistante"] = {
197126,
},
["Sacré"] = {
197128,
199701,
222872,
223840,
226350,
226633,
},
["Lancer de couteau : +1 point"] = {
197132,
},
["Lancer de couteau : +5 points"] = {
197133,
},
["Abri"] = {
197134,
310841,
},
["Send Rune Game Event and Destroy"] = {
197136,
},
["Réflexes naturels"] = {
197138,
},
["Focalisation des Titans"] = {
197139,
},
["Cobras cracheurs"] = {
197140,
},
["Frappe tectonique"] = {
197145,
275905,
275907,
1307110,
},
["Summon Tormentor 01 (Minion)"] = {
197146,
},
["Frappe de la main droite"] = {
197148,
315414,
},
["General Trigger 20 to Hunter NPCs"] = {
197149,
},
["Création de miroir"] = {
197151,
225816,
},
["Summon Tormentor 02 (Minion)"] = {
197158,
},
["Summon Tormentor 03 (Boss)"] = {
197159,
},
["Carapace de Mimiron"] = {
197160,
197161,
},
["Gueule du tonnerre"] = {
197162,
197163,
},
["Soumission terrestre"] = {
197169,
197223,
},
["Send Disgraved Runecarver Event"] = {
197170,
},
["Before the Storm - Abandon"] = {
197174,
197175,
},
["Révélation des tourmenteurs"] = {
197176,
},
["Kill Credit: \"A Way Back In\" Astoril Quest Gossip"] = {
197177,
},
["Avantage du chasseur"] = {
197178,
211138,
},
["Vision fantomatique"] = {
197182,
197183,
284884,
},
["Sillon gangrené"] = {
197185,
199105,
224081,
},
["Festin de vers"] = {
197196,
197212,
},
["Dakaar Shadow Visual"] = {
197200,
},
["Frostmourne Aura 2"] = {
197202,
},
["Paratonnerre"] = {
197209,
197568,
210689,
211466,
211499,
212943,
260073,
260074,
260075,
385313,
385314,
385316,
},
["Fureur de l’Air"] = {
197211,
},
["Portail d’Ysera"] = {
197216,
},
["A l’aide, je tombe"] = {
197225,
},
["Play Scene: Monk - Order Pronouncement Speech"] = {
197229,
},
["Monk - Order Formation"] = {
197230,
},
["Lame discrète"] = {
197231,
},
["Flot étouffant"] = {
197232,
},
["Baiser du démon"] = {
197233,
},
["Arrache-tripes"] = {
197234,
222491,
257790,
266937,
269031,
270668,
},
["Frappe de précision"] = {
197235,
},
["Coups de couteau énergiques"] = {
197237,
197239,
},
["Souffle gazeux"] = {
197240,
197247,
197360,
219254,
219255,
},
["Réflexes félins"] = {
197241,
202624,
202627,
210144,
210145,
210146,
210147,
210148,
239290,
239291,
263892,
1258404,
},
["Nuage gazeux"] = {
197243,
197245,
219257,
220044,
},
["Armure fantôme"] = {
197244,
},
["Apparition de diablotins"] = {
197246,
219258,
},
["Maître des bêtes"] = {
197248,
215779,
378007,
},
["Suivi de PV de Hati"] = {
197249,
},
["Langue préhensile"] = {
197252,
197253,
},
["The Frozen Flame - Abandon"] = {
197254,
197255,
},
["Ombres vacillantes"] = {
197256,
220136,
},
["Pied de biche"] = {
197257,
},
["Glaive gangrené"] = {
197258,
197263,
197327,
197328,
197333,
197334,
},
["Lueur d’espoir"] = {
197268,
197336,
197341,
},
["Rayon de Malfurion"] = {
197269,
},
["Faster Than Light Trigger"] = {
197270,
},
["Brumes sangsues spirituelles"] = {
197273,
},
["Trait-tempête"] = {
197278,
197370,
197371,
},
["Test - Tic Tac Toe interact"] = {
197280,
},
["CSA Test Spell"] = {
197320,
},
["Arène de foudre"] = {
197325,
},
["Cancel Client-Side Scene: Pre-Huln Flashback"] = {
197331,
},
["Tonneau fou"] = {
197332,
197362,
212045,
212046,
212083,
},
["Bénédiction d’Eche’ro"] = {
197342,
},
["Guide"] = {
197343,
228350,
373425,
373815,
},
["Lien de Hati"] = {
197344,
197401,
282143,
},
["Varie en fonction du niveau de l’objet"] = {
197345,
197352,
197378,
202569,
202571,
202592,
},
["Échaudage"] = {
197346,
450746,
},
["Chen porte un tonneau et un bâton"] = {
197347,
},
["Piège cruel"] = {
197348,
197349,
197379,
197757,
204348,
204384,
204435,
204436,
204440,
395834,
395835,
395836,
395837,
},
["Tenaille"] = {
197350,
},
["Invocation d’un serpent-nuage"] = {
197353,
211870,
},
["Décharge du dieu des tempêtes"] = {
197354,
197465,
197466,
},
["Cat Boss Reveal Scene"] = {
197355,
},
["Cancel/Complete Scene - Hunter Boss"] = {
197356,
},
["AoE Dummy"] = {
197357,
},
["Lier à Hurlevent"] = {
197364,
},
["Profondeurs écrasantes"] = {
197365,
292227,
303825,
303828,
428542,
1280155,
1280858,
1280860,
1280861,
1280863,
},
["Lier à Orgrimmar"] = {
197366,
},
["Annulation de puissance furieuse"] = {
197367,
},
["Morsure du sort"] = {
197369,
},
["Spécialité des Tonnebière"] = {
197373,
},
["Bug Sprayer Cosmetic"] = {
197377,
},
["Armes aiguisées"] = {
197382,
},
["Cri cauchemardesque"] = {
197384,
},
["Détails de la bourse"] = {
197387,
},
["Lié à la tempête"] = {
197388,
211145,
211146,
211147,
211148,
215771,
255028,
255127,
258300,
},
["Irrévocabilité : Eviscération"] = {
197393,
},
["Irrévocabilité : Lamenuit"] = {
197395,
197498,
},
["Trait de mana"] = {
197397,
211169,
389583,
},
["Infusion requinquante"] = {
197403,
198339,
202519,
204341,
305959,
},
["Finalité"] = {
197406,
},
["Shadow Cosmetic"] = {
197407,
},
["Cinématique de l’enterrement"] = {
197410,
},
["Vision scalaire"] = {
197412,
},
["Siphon tellurique"] = {
197413,
197417,
1285923,
1285925,
},
["Riverbend Phase Nixxer"] = {
197416,
},
["Cisaille vengeresse"] = {
197418,
197429,
},
["Temps orageux"] = {
197420,
200699,
398498,
398512,
398515,
398520,
398521,
398522,
398589,
398590,
404503,
404506,
404566,
404568,
404570,
404572,
404581,
404582,
},
["Riverbend Approach - Clean-Up"] = {
197424,
},
["Bond fatal"] = {
197425,
197426,
},
["Entaille gangrenée"] = {
197427,
203637,
203641,
205046,
217939,
219047,
226730,
240202,
241212,
248509,
1293415,
1293418,
1294763,
},
["Environs de la mesa – Nettoyage"] = {
197435,
},
["Avatar de la vengeance"] = {
197438,
197796,
197802,
204984,
},
["Activation d’urgence"] = {
197440,
197441,
},
["Apesanteur"] = {
197443,
371741,
371820,
371821,
383088,
394854,
1223722,
},
["Rayon de Koda"] = {
197445,
},
["Balise du Porteur de Lumière"] = {
197446,
},
["Enchaînement démoniaque"] = {
197450,
},
["Rayon d’Elothir"] = {
197452,
},
["Vent aveuglant"] = {
197455,
},
["Protection de gardien"] = {
197456,
1313155,
1313965,
1314285,
1314286,
1314287,
1314288,
1314289,
1314290,
},
["En première ligne"] = {
197457,
},
["Kill Credit: Understone Breacher"] = {
197458,
},
["Vol vers les chutes Sylvestres"] = {
197460,
},
["Environs de la mesa – Téléporteur 05"] = {
197461,
},
["Rivière souterraine"] = {
197462,
},
["Profondeurs inondables"] = {
197467,
},
["Regain d’espoir"] = {
197469,
},
["Force d'âme"] = {
197470,
},
["Ael’yith - Intro"] = {
197472,
197522,
},
["Invocation d’un fantasme de brume"] = {
197473,
},
["Ael’yith - Tyndrissen"] = {
197474,
},
["Ael’yith - Ishkaneth"] = {
197475,
},
["Ael’yith - s’énerve vraiment"] = {
197476,
},
["Ael’yith - siphon détruit"] = {
197477,
},
["Ruée sombre"] = {
197478,
197484,
1227558,
1238708,
1238709,
1255625,
1255626,
},
["Object Placement Visual"] = {
197485,
},
["Morsure de la reine"] = {
197486,
197493,
},
["Kill Credit/Teleport - Summon Ysera Scene"] = {
197487,
},
["Affinité avec l’équilibre"] = {
197488,
197632,
},
["Pose de piège"] = {
197489,
257903,
},
["Affinité farouche"] = {
197490,
202155,
202157,
},
["Affinité du gardien"] = {
197491,
217615,
},
["Affinité avec la restauration"] = {
197492,
},
["Irrévocabilité : Éviscération"] = {
197496,
340600,
385949,
},
["Sang déchaîné"] = {
197500,
1331260,
},
["A’shran - activer les montures volantes"] = {
197510,
},
["Glaive lunaire explosif"] = {
197513,
},
["Credit - Revil Convinced"] = {
197516,
},
["Influence astrale"] = {
197524,
},
["Morsure d’affliction"] = {
197525,
197534,
},
["General Trigger 40 to Hunter NPCs"] = {
197533,
},
["Force d’âme"] = {
197535,
197548,
309525,
},
["General Trigger 30 to Hunter NPCs"] = {
197536,
},
["Siphon détruit"] = {
197544,
},
["Glaive brutal"] = {
197546,
},
["General Trigger 45 to Hunter NPCs"] = {
197553,
},
["General Trigger 99 to Hunter NPCs"] = {
197555,
},
["Tueur de démon 500"] = {
197557,
},
["Surplomb d’Oro : début de l’évènement"] = {
197559,
},
["Vaillance du vengeur"] = {
197561,
290495,
},
["Torrent sombre"] = {
197562,
197564,
197565,
250318,
250319,
250324,
254046,
254047,
254049,
260216,
1289595,
1289597,
1289598,
1289600,
},
["Téléportation vers le terrain de chasse"] = {
197575,
},
["Téléportation vers la grande salle"] = {
197577,
},
["Éruption gangrenée"] = {
197579,
211881,
218621,
223800,
223801,
225084,
225238,
225256,
225258,
225266,
225267,
228896,
228903,
228904,
228905,
230120,
230123,
234346,
238492,
240361,
240494,
241555,
250903,
250906,
251748,
251749,
251750,
1218093,
1294766,
},
["Projection de bile"] = {
197582,
197594,
452651,
},
["Hess 3 Tribes Complete"] = {
197585,
197588,
},
["Marque du ver"] = {
197591,
},
["Arrivée de Malgalor"] = {
197593,
197685,
},
["Kill Credit: \"Quality of Life\" Iadreth Found"] = {
197600,
},
["Étreinte des ténèbres"] = {
197603,
197604,
279048,
},
["Foule"] = {
197607,
225288,
},
["Sang de démon"] = {
197608,
197609,
},
["Second shuriken"] = {
197610,
197611,
},
["General Trigger 50 to Hunter NPCs"] = {
197612,
},
["Cat Boss Runs To Cave Scene"] = {
197615,
},
["Cancel/Complete Scene - Boss To Cave"] = {
197616,
},
["Essaim de la couvée"] = {
197627,
},
["Enseigner les trajets aériens"] = {
197631,
197633,
197634,
244467,
244468,
244469,
244470,
},
["Corrupted Wounds - AI Cast"] = {
197635,
},
["The Dawning Light - Abandon"] = {
197636,
},
["Rayon de préservation"] = {
197642,
},
["Armée des âmes"] = {
197643,
333672,
},
["Ombres explosives"] = {
197645,
201025,
201028,
229160,
229161,
315011,
315012,
315013,
},
["Récupération de la lance"] = {
197649,
197650,
197651,
},
["Conversation entre chasseurs amateurs"] = {
197652,
},
["Val'sharah Playtest"] = {
197654,
},
["Conversation : chasseurs amateurs"] = {
197655,
},
["Force Reaction 1 = Enemy"] = {
197656,
},
["Evènement aérien de Corne-d’Ebène"] = {
197657,
},
["Koda Green Shout FX"] = {
197665,
},
["Impact du portail de Koda"] = {
197667,
},
["Portal Precast Visual"] = {
197669,
},
["Lame du destin"] = {
197670,
},
["Mains de la nature d’Elothir"] = {
197671,
},
["I will"] = {
197672,
},
["Rayons accablants"] = {
197674,
197687,
197696,
197703,
},
["Forcer joaillerie"] = {
197676,
},
["Genn Greymane Follow-Up Conversation"] = {
197678,
},
["Guérir les blessures corrompues"] = {
197679,
},
["Play Summon Ysera Scene REVISED"] = {
197680,
},
["Terreur inflexible"] = {
197681,
},
["Scenario - Advance Step Dummy Spell"] = {
197682,
},
["Reactivate Ward Credit"] = {
197684,
},
["Invocation d’un cristal sombréclat"] = {
197686,
},
["Farouche supplante Passif"] = {
197692,
},
["Conversation: Kindle Spawns"] = {
197693,
},
["Bougie de commandement : terminé"] = {
197698,
},
["Gangrempoisonné"] = {
197702,
237887,
},
["Test de Jared"] = {
197705,
},
["Habit de discipline"] = {
197711,
216135,
},
["La douleur est une vue de l’esprit"] = {
197713,
},
["Charge ancestrale"] = {
197714,
197718,
197719,
197720,
},
["Frontière entre ombre et lumière"] = {
197715,
},
["Epanouissement"] = {
197721,
},
["Generic - Small Camera Shake on Impact (Players only - 150 yard radius)"] = {
197722,
},
["Aura de prévention"] = {
197723,
197725,
214658,
227084,
231603,
236783,
246117,
258370,
258732,
258733,
258734,
305265,
},
["Force EyeBeam"] = {
197726,
197732,
},
["Auspice funeste"] = {
197727,
205755,
1247499,
1253676,
1264087,
1265768,
},
["Anduin Intro Conversation"] = {
197728,
197865,
},
["Bouclier de la foi"] = {
197729,
368424,
368861,
},
["Ping Anduin for Reaction on Enter"] = {
197730,
},
["Uppercut brutal"] = {
197733,
},
["Regard du prédateur"] = {
197736,
197737,
197738,
289418,
298073,
298075,
},
["Dissolution de cristal"] = {
197741,
},
["Feu gangrené"] = {
197747,
216829,
},
["Flaque de gangrène"] = {
197748,
},
["Eaux turbulentes"] = {
197752,
197753,
197858,
358298,
394493,
394495,
394497,
394507,
},
["Summon Taxi to Val'sharah"] = {
197754,
},
["Conversation - Player Intro"] = {
197755,
},
["Kill Credit: Portal to Val'sharah"] = {
197756,
},
["Fire - Boss Talk"] = {
197760,
},
["Template Spell"] = {
197761,
},
["Sursis"] = {
197762,
197763,
221723,
390691,
390692,
392663,
},
["Rapidité du pieux"] = {
197766,
197767,
},
["Piège de cristal"] = {
197769,
197771,
197773,
},
["Choisi par la Lumière"] = {
197772,
197775,
},
["Test Client Scene"] = {
197777,
},
["Tentacule"] = {
197778,
201178,
201300,
269430,
277141,
285205,
306259,
},
["Dompter les ombres"] = {
197779,
},
["Partage de la Lumière"] = {
197781,
210027,
},
["Peau de nuit"] = {
197782,
},
["Sauvez-vous : téléportation à l’intérieur, intermédiaire"] = {
197790,
},
["Sauvez-vous : invocation du véhicule de Farondis, intermédiaire"] = {
197791,
},
["Leaders Conversation + Kill Credit"] = {
197794,
},
["Coup annihilant"] = {
197807,
197829,
},
["Pré-incantation de Mains de la nature de Malfurion"] = {
197808,
},
["Mains de la nature de Malfurion"] = {
197809,
},
["Choc pernicieux"] = {
197810,
},
["Barrière du dévoué"] = {
197815,
},
["Extinction de flamme"] = {
197819,
272332,
},
["Linceul de ténèbres : aura périodique"] = {
197820,
},
["Sol gangrebrûlé"] = {
197821,
},
["Linceul de ténèbres : déclencheur périodique"] = {
197822,
},
["Give Varian's Letter to Player"] = {
197826,
},
["Sigurd Kill Credit"] = {
197830,
},
["Foi distordue"] = {
197831,
197832,
},
["The Fel Hammer Beam Event: Fel Beam from Top to Bottom Bunny"] = {
197833,
},
["Tempête de shurikens"] = {
197835,
203869,
212743,
224990,
235847,
1269340,
1269678,
1279401,
},
["The Fel Hammer Beam Event: Bottom Bunny Fel Orb & Grow Aura"] = {
197836,
},
["Rage des vents"] = {
197839,
198213,
},
["The Fel Hammer Beam Event: Shrink Aura"] = {
197843,
},
["The Fel Hammer Beam Event: Top Bunny Grow Aura"] = {
197844,
},
["The Fel Hammer Beam Event: Top Bunny Orb Aura"] = {
197845,
},
["Lumière la plus vive, ombre la plus sombre"] = {
197846,
},
["The Fel Hammer Beam Event: Lady-in-Waiting Beam"] = {
197847,
},
["Frappe submergeante surpuissante"] = {
197854,
},
["Rossée infernale"] = {
197856,
197857,
},
["Aller en Pandarie"] = {
197869,
201202,
206575,
220623,
220907,
},
["Limon pustulé"] = {
197870,
200422,
},
["Genn Outdoor Approach Conversation"] = {
197872,
197876,
},
["Bulle de sécurité"] = {
197875,
299344,
},
["Hache gravée de runes"] = {
197880,
197882,
},
["7.0 Artifacts - All Weapons - General Weapon Equipped Passive (CSA)"] = {
197886,
},
["Explosion de gluantine"] = {
197887,
},
["Send General Trigger 89"] = {
197888,
197893,
},
["Tonnerre focalisé"] = {
197895,
},
["Set Self to Clawdayshus Phase"] = {
197898,
},
["Silhouette"] = {
197899,
},
["Manteau de brume"] = {
197900,
},
["Warrior Order Formation - Dalaran Aura"] = {
197902,
},
["Paix de l’âme"] = {
197903,
},
["Botte poussiéreuse"] = {
197906,
},
["Kobold Quests: Leave Throne"] = {
197907,
},
["Puissance astrale"] = {
197911,
},
["Contresort focalisé"] = {
197913,
},
["Ombre la plus sombre"] = {
197914,
197917,
216212,
},
["Cycles de la vie"] = {
197915,
197916,
197919,
},
["Lumière la plus vive"] = {
197918,
},
["Meet with Saurfang Credit"] = {
197921,
},
["Crâne maudit"] = {
197926,
201841,
201861,
1299730,
1299732,
1299733,
1299736,
1303876,
1303886,
1305344,
1305352,
1305353,
},
["\"Meet with Vol'jin\" Credit"] = {
197927,
},
["Rage du cyclone"] = {
197929,
197930,
},
["Dessin : Célestite polyvalente"] = {
197931,
},
["Vents battants"] = {
197932,
197933,
251884,
251889,
404855,
},
["Cosmetic - Healing Wave"] = {
197935,
},
["Défier les rois vrykuls"] = {
197940,
},
["Conversation - Horde Leaders"] = {
197944,
},
["Drain de volonté"] = {
197950,
},
["Compassion"] = {
197951,
336674,
363566,
},
["Interaction : Fjolrik - ferme"] = {
197955,
},
["Prudent"] = {
197957,
},
["Interaction : Fjolrik - titille"] = {
197958,
},
["Image de cauchemar"] = {
197960,
204969,
204971,
207637,
209647,
},
["Marque runique"] = {
197961,
197963,
197964,
197965,
197966,
197967,
197968,
197971,
197972,
197975,
197977,
198381,
227483,
227484,
227485,
227487,
227488,
227602,
227610,
229197,
229198,
229199,
229200,
229201,
229601,
229602,
229603,
229604,
229605,
229612,
229613,
229614,
229615,
229616,
231297,
231311,
231342,
231344,
231345,
231346,
231384,
256885,
256887,
264104,
264105,
354926,
354927,
354928,
357046,
1224801,
1224842,
1224845,
1225787,
1225792,
1225796,
1268925,
},
["Rugissement discordant"] = {
197969,
197982,
197984,
197986,
197988,
197989,
208642,
},
["Bloquer la scène"] = {
197970,
},
["Rosalyn parle : pont"] = {
197973,
},
["Lancer l’escorte"] = {
197978,
205692,
285370,
},
["Invocation de Revil"] = {
197979,
197981,
198266,
198267,
198481,
198482,
199625,
199626,
199657,
},
["Cacophonie du Cauchemar"] = {
197980,
},
["Hors de portée"] = {
197983,
205697,
212822,
235173,
243749,
1290061,
},
["Contrôle de tornade"] = {
197987,
},
["Range Check Trigger"] = {
197990,
205693,
235175,
},
["Coup direct transperçant"] = {
197991,
},
["Chapeau de Jackie"] = {
197993,
},
["Accept Saurfang's Offer Credit"] = {
197994,
},
["Invocation d’un gardien des Titans"] = {
197998,
},
["Reprise de l’escorte"] = {
198001,
205700,
292203,
},
["Elan fulgurant"] = {
198002,
198003,
198004,
198007,
198009,
198093,
198102,
204881,
},
["Amis pour la vie (enfin, presque…)"] = {
198005,
},
["Armes"] = {
198008,
223045,
223048,
223049,
226692,
226693,
247917,
247922,
247928,
},
["Reprise de l’escorte (bas)"] = {
198012,
205699,
},
["Retour à l’envoyeur"] = {
198020,
198023,
198027,
},
["Téléportation dehors"] = {
198022,
1232027,
1248115,
},
["Sol cristallin"] = {
198024,
198028,
215898,
216470,
216488,
470381,
},
["Marteau divin"] = {
198034,
198137,
432929,
1236942,
1249047,
},
["Frappe du templier"] = {
198036,
407480,
444722,
1260091,
},
["Stage 1 RP"] = {
198043,
},
["Stage 2 RP"] = {
198044,
},
["Stage 3 RP"] = {
198045,
},
["Stage 4 RP"] = {
198046,
},
["Stage 5 RP"] = {
198047,
},
["Stage 6 RP"] = {
198048,
},
["Aura of Haste <NYI>"] = {
198055,
},
["Aura of Mastery <NYI>"] = {
198056,
},
["Aura of Vengeance <NYI>"] = {
198057,
},
["Cue Mylra Spawn Actions"] = {
198061,
},
["Armure de vent du Néant"] = {
198062,
},
["Détermination brûlante"] = {
198063,
221404,
233973,
},
["Cape prismatique"] = {
198064,
198065,
},
["Aura - Mylra has Fallen"] = {
198066,
},
["Puissance du côté obscur"] = {
198068,
198069,
225795,
277905,
},
["Les péchés de tous"] = {
198074,
198076,
280391,
280398,
},
["Fracasser les lances"] = {
198077,
231013,
231019,
},
["Fragment luminescent"] = {
198078,
198088,
205807,
227781,
227782,
315671,
315674,
315685,
315690,
315691,
315848,
315894,
},
["Regard haineux"] = {
198079,
331209,
339057,
},
["Charge haineuse"] = {
198080,
198250,
224188,
},
["7.0 Jewelcrafting - Startquest Choice 1"] = {
198082,
198218,
199429,
},
["7.0 Jewelcrafting - Startquest Choice 2"] = {
198083,
198219,
199430,
},
["7.0 Jewelcrafting - Startquest Choice 3"] = {
198084,
198220,
199431,
},
["Dessin : Ambre profond mortel"] = {
198085,
},
["1st Ambush Ping"] = {
198087,
},
["Invocation d’un cavalier noir"] = {
198089,
198090,
198091,
198191,
198192,
198193,
198195,
198205,
198206,
198210,
},
["Venin rampant"] = {
198092,
198097,
354895,
354896,
},
["Glace dense"] = {
198096,
},
["Renvoyer le sujet"] = {
198098,
},
["Récupération du glaive de guerre"] = {
198101,
},
["Impact fulgurant"] = {
198109,
},
["Bouclier temporel"] = {
198111,
401280,
1244673,
},
["Chute tellurique : scène vue - grands cristaux soulevés par un dragon"] = {
198113,
},
["Ondes temporelles"] = {
198116,
},
["Rokmora Ability Callout 01"] = {
198122,
},
["Fracture profonde"] = {
198123,
198124,
},
["Rokmora Ability Callout 02"] = {
198125,
},
["Dagues volantes"] = {
198128,
381631,
},
["Dessin : Azsunite rapide"] = {
198129,
},
["Dessin : Opale royale magistrale"] = {
198130,
},
["Vents déchaînés"] = {
198133,
384637,
386849,
401178,
401217,
401227,
},
["Rokmora Callout 01"] = {
198135,
},
["Rokmora Callout 02"] = {
198136,
},
["Jaillissement écrasant"] = {
198146,
},
["PvP Stats - Set Stats - Script Effect"] = {
198147,
},
["Froideur concentrée"] = {
198148,
},
["Tourment des faibles"] = {
198151,
252906,
252907,
},
["Puissance concentrée"] = {
198155,
228790,
414379,
1261448,
},
["Invisibilité de masse"] = {
198158,
327659,
327872,
327876,
328503,
333103,
414664,
},
["Retourner au Temple noir : rayon de la clé activé"] = {
198159,
},
["Trajet aérien : Totem-du-Tonnerre"] = {
198160,
},
["Invocation d’araignées sangsues"] = {
198164,
},
["Fermeture de dalle"] = {
198165,
},
["Ouverture de dalle"] = {
198167,
},
["Le vétéran"] = {
198173,
},
["Téléportation vers le fort Grommash"] = {
198174,
198175,
},
["Téléportation du marche-vent"] = {
198176,
},
["Invocation de val’kyr"] = {
198179,
274599,
274601,
},
["Retard de l’escorte"] = {
198181,
},
["Sujet : Eitrigg"] = {
198182,
},
["Vol vers Mur-Céleste"] = {
198183,
199305,
199309,
199310,
199506,
},
["2nd Ambush Trigger"] = {
198184,
},
["Réveil de la foudre"] = {
198186,
},
["Dette d’honneur"] = {
198187,
198188,
},
["Indigne"] = {
198189,
198190,
231755,
334016,
355951,
377744,
414022,
1312424,
},
["2nd Ambush Ping"] = {
198196,
},
["Genn Greymane Main Conversation"] = {
198197,
},
["Regain de dignité"] = {
198198,
},
["Ping Outdoor Genn and Retinue for Departure"] = {
198199,
},
["Escort Flavor Trigger"] = {
198200,
},
["3rd Ambush Trigger"] = {
198203,
},
["Araignée sangsue"] = {
198204,
},
["Conversation - Alfhild Saves Player"] = {
198208,
},
["Monter le griffon gilnéen"] = {
198209,
},
["Area Trigger 3"] = {
198212,
},
["Renvoi de Revil"] = {
198215,
198268,
199627,
},
["A récemment parlé"] = {
198223,
348000,
366817,
},
["Commencer le combat d’équipe"] = {
198224,
},
["Évanouissement récent"] = {
198225,
},
["Conversation de l’intro"] = {
198226,
198227,
205859,
},
["Geler la salle"] = {
198229,
},
["Voir le trésor"] = {
198230,
},
["Pellicule d’œuf"] = {
198231,
},
["Invocation de trappeur de démons"] = {
198232,
},
["Œufs d’araignée"] = {
198235,
198237,
214799,
},
["Forgé dans la lave"] = {
198236,
},
["Esprit du Maelström"] = {
198238,
198240,
204880,
},
["Windwalker - Intro"] = {
198246,
},
["Afflux de vent"] = {
198247,
},
["Soins élémentaires"] = {
198248,
198249,
},
["Tempête radieuse"] = {
198263,
201006,
201008,
},
["Chacun sa part"] = {
198265,
198368,
},
["Charge de pirate"] = {
198270,
198272,
198336,
228638,
},
["Follow Messenger Grozrug Credit"] = {
198274,
},
["Dessin : Jonc en célestite"] = {
198280,
},
["Dessin : Jonc en ambre profond"] = {
198281,
},
["Dessin : Jonc en azsunite"] = {
198282,
},
["Credit - Camp Investigated"] = {
198287,
},
["Intro du narrateur"] = {
198289,
},
["Scarabée orné de joyaux de Li Li"] = {
198291,
},
["Frappes des vents"] = {
198292,
198293,
262112,
262114,
},
["Kill Credit: \"Mglrgrs Of Our Grmlgrlr\""] = {
198295,
208920,
215134,
},
["Soins spirituels"] = {
198296,
},
["Tempêtes convergentes"] = {
198300,
384363,
420305,
},
["Dresser le bûcher funéraire de Throndyr"] = {
198301,
},
["Intro de Cordana"] = {
198309,
198312,
},
["See Treasure: Tracking Quest"] = {
198316,
198319,
198344,
},
["Jace's Escort Conversation"] = {
198325,
},
["Inciter Li Li à lancer Vent aveuglant"] = {
198326,
},
["Réglage de la boussole"] = {
198333,
198335,
198424,
198425,
198444,
198445,
},
["Rejeton flamécaille"] = {
198338,
},
["Vigueur de Brandolf"] = {
198346,
},
["Rassemblement du Maelström"] = {
198349,
},
["[UNUSED]Equip Fel-Infused Warglaives"] = {
198352,
},
["Attraction spirituelle"] = {
198354,
},
["Conversation: Immolanth Accept"] = {
198359,
},
["Saccage primordial"] = {
198360,
198376,
198379,
198386,
198387,
},
["Summon Quest Flavor NPC"] = {
198362,
},
["Déluge tempétueux"] = {
198367,
344357,
429038,
},
["Chevaucher Vorgos"] = {
198373,
},
["Broufpoing sombre-pierre"] = {
198380,
},
["Lancer de cristal sombre-pierre"] = {
198382,
198383,
213924,
},
["Runic Brand"] = {
198391,
},
["Discorde résonnante"] = {
198392,
},
["Placeholder Completion Button"] = {
198403,
},
["Cri à glacer les sangs"] = {
198405,
228609,
},
["Trait nécrotique"] = {
198407,
259602,
259771,
288210,
304244,
304258,
312674,
318243,
318822,
320170,
320171,
320462,
323724,
325386,
327188,
327532,
329041,
330784,
332650,
333544,
337647,
340365,
348017,
433053,
1216475,
1216476,
1217138,
1250666,
1250668,
1250672,
1250676,
1260738,
1261326,
1297055,
1297086,
},
["Imprégnation nécrotique"] = {
198410,
},
["Barrage nécrotique"] = {
198414,
328445,
328446,
339129,
350583,
350588,
361571,
361613,
},
["TBD <NYI>"] = {
198423,
},
["Mort de l’âme"] = {
198426,
},
["Festin d’énergie vitale"] = {
198427,
},
["Frappe de la montagne"] = {
198428,
198475,
216290,
216292,
},
["Maîtrise des bêtes"] = {
198433,
223727,
226324,
},
["Loup alpha"] = {
198434,
198453,
198455,
198486,
234994,
},
["Survie"] = {
198435,
208031,
223729,
226331,
},
["Tir d’élite"] = {
198436,
},
["Esseulé"] = {
198437,
198438,
198926,
},
["PvP Stats - Spec Stat Template - All Specs"] = {
198439,
},
["Geignement"] = {
198442,
239668,
338468,
344438,
},
["Point Trigger"] = {
198447,
},
["Point Area Trigger"] = {
198450,
},
["Hache runique"] = {
198451,
212342,
212368,
},
["Portail de la Légion - Téléporteur activé"] = {
198452,
},
["Arme sacrée équipée - technique passive"] = {
198456,
},
["Arme gangrenée équipée - technique passive"] = {
198457,
},
["Arme d’ombre équipée - technique passive"] = {
198458,
},
["Arme de sang équipée - technique passive"] = {
198459,
},
["Arme de feu équipée - passif"] = {
198460,
},
["Arme d’âme équipée - technique passive"] = {
198461,
},
["Arme de foudre équipée - technique passive"] = {
198463,
},
["Arme d’eau équipée - technique passive"] = {
198465,
},
["Arme de vent équipée - technique passive"] = {
198466,
},
["Arme arcanique équipée - technique passive"] = {
198467,
},
["Arme de glace équipée - technique passive"] = {
198468,
},
["Arme d’infusion équipée - technique passive"] = {
198469,
},
["Arme de brume équipée - technique passive"] = {
198471,
},
["Arme de nature équipée - technique passive"] = {
198472,
},
["Puissance infernale"] = {
198479,
198488,
228792,
228793,
},
["Morsure foudroyante"] = {
198485,
},
["Buvez, compagnons !"] = {
198489,
198491,
212210,
354425,
},
["Couloir de la mort"] = {
198490,
217959,
},
["Chasse sanglante"] = {
198492,
198498,
198708,
},
["Vomissures gangrenées"] = {
198501,
},
["Allonge mortelle"] = {
198504,
1264235,
},
["Loups funestes"] = {
198505,
226015,
},
["Posture de la montagne"] = {
198509,
198510,
198564,
198565,
198569,
198616,
198617,
198619,
198630,
198631,
198713,
214423,
216249,
216250,
225928,
},
["Piétinement fracturant"] = {
198511,
},
["Impact brutal"] = {
198512,
199553,
221144,
319719,
},
["Allumage du feu de joie"] = {
198513,
},
["Signal de gangroptère"] = {
198515,
},
["AOE Credit"] = {
198516,
198531,
},
["Les morts ne mentent pas"] = {
198517,
},
["Déclencheur de val’kyr"] = {
198522,
198523,
198536,
198539,
198540,
198542,
},
["Invocation d’une val’kyr"] = {
198526,
198527,
198528,
198530,
355051,
},
["Pillage d’armure"] = {
198529,
208535,
},
["Conversation - Necromancer Mystics"] = {
198532,
},
["Accept Quest (Ping Questgiver)"] = {
198534,
},
["Marque des Valkyras"] = {
198535,
},
["Conversation - Helarjar Sentry"] = {
198537,
},
["Conversation - Helarjar Commander"] = {
198538,
},
["Rituel d’ascension"] = {
198546,
278503,
278504,
},
["Taille sectionnante"] = {
198553,
},
["Revil Talk Trigger"] = {
198554,
},
["Fracasse-échine"] = {
198559,
198563,
},
["Conversation - Boss Spawn"] = {
198562,
},
["Attack Ping"] = {
198566,
234050,
},
["Phantasm Area Trigger"] = {
198567,
},
["Téléportation d’illusion"] = {
198570,
},
["Attendrisseur"] = {
198571,
198572,
},
["Equiper une épée"] = {
198573,
},
["Ysera To Nightmare - Talking Head"] = {
198574,
},
["Conversation - Helya and the Blades"] = {
198575,
},
["Coup commotionnant"] = {
198576,
},
["Coup fort"] = {
198577,
214575,
},
["Ysera Circling Nightmare - Talking Head 01"] = {
198578,
},
["Ysera Circling Nightmare - Talking Head 02"] = {
198581,
},
["Ysera Circling Nightmare - Talking Head 03"] = {
198582,
},
["Flight Conversation 2"] = {
198585,
},
["Flight Conversation 1"] = {
198586,
},
["Flight Conversation 3"] = {
198587,
},
["Flight Conversation 4"] = {
198588,
},
["Catacombs Spirit Visual"] = {
198591,
198721,
},
["Piège à esprit (base)"] = {
198592,
},
["Ysera dans la caverne - Une tête qui parle"] = {
198593,
},
["Trait de foudre"] = {
198595,
},
["Tuer Vorgos"] = {
198596,
},
["Frappe-tonnerre"] = {
198599,
198605,
215429,
215430,
215553,
387125,
397740,
399507,
399605,
430013,
430038,
437717,
437719,
437730,
437743,
455094,
462763,
},
["Canalisation de Piège à esprit"] = {
198601,
},
["Disparition d’Azoran"] = {
198602,
},
["Inspection du cadavre haut-elfe"] = {
198606,
},
["Chrono de mitraillage"] = {
198609,
},
["Conversation - Helya Post Fight 1"] = {
198611,
198612,
},
["Machine enragée"] = {
198613,
198614,
},
["Bruls Before Jewels - Kill Credit"] = {
198620,
},
["Valhallas - vers le terrain de chasse"] = {
198624,
},
["Cisaille infaillible"] = {
198635,
},
["Victory Line Conversation 1"] = {
198639,
},
["Victory Line Conversation 2"] = {
198640,
},
["Grand festin de Valhallas"] = {
198643,
},
["Victory Line Conversation 3"] = {
198644,
},
["Invocation de gardien - Jabrouf"] = {
198645,
},
["Maintien de l’invocation d’un gardien - Jabrouf"] = {
198646,
},
["Aggro Line Conversation 1"] = {
198648,
},
["Aggro Line Conversation 2"] = {
198649,
},
["Aggro Line Conversation 3"] = {
198650,
},
["Sales tours"] = {
198652,
198653,
},
["Esprits avides"] = {
198654,
199568,
199576,
224680,
224733,
},
["Esprits d’os"] = {
198661,
},
["Caresse de l’ombre"] = {
198665,
209427,
209708,
},
["Une dague dans la nuit"] = {
198675,
198688,
337149,
},
["Invocation de Harpies"] = {
198692,
},
["Esprit torturé"] = {
198702,
267226,
267227,
},
["Renforcement spectral"] = {
198704,
},
["Summon Harpies 02"] = {
198706,
},
["Frappe de Val’kyr"] = {
198715,
},
["Fuite au galop"] = {
198722,
198792,
278079,
},
["Tir de lance"] = {
198723,
},
["Colère déchaînée"] = {
198731,
198732,
262226,
262227,
354049,
354223,
356004,
390781,
390782,
},
["Imprégnation des éléments"] = {
198735,
},
["Déchaînement du destin"] = {
198736,
199055,
},
["Orbe des tempêtes détruit"] = {
198742,
},
["Lumière des Valeureux"] = {
198743,
},
["Ping Vorgos For Liftoff"] = {
198746,
},
["Bénédiction d’Odyn"] = {
198747,
202160,
},
["Zaurac"] = {
198749,
198840,
},
["Achever la quête"] = {
198751,
213132,
274764,
274765,
274766,
274767,
274768,
290060,
290061,
290062,
290063,
295644,
302885,
323455,
323456,
323457,
453167,
1301639,
1301640,
},
["Esprits"] = {
198753,
263222,
},
["Prancing Escape Target"] = {
198759,
},
["Prancing Escape Validation Aura"] = {
198763,
},
["Dessin : Saphir du maelström polyvalent"] = {
198797,
},
["Champignon infâme"] = {
198799,
198910,
198915,
198937,
198953,
220369,
},
["Démolisseurs"] = {
198802,
212991,
},
["Aura d’annulation de Charge brutale"] = {
198805,
},
["Ombre du colosse"] = {
198807,
429635,
},
["Catacombs Skull Visual"] = {
198809,
},
["Ularogg Ability Callout 03"] = {
198815,
},
["Canalisation de gardien runique"] = {
198816,
},
["Heurt de l’écho"] = {
198821,
198827,
},
["Ularogg Callout 01"] = {
198822,
},
["Ularogg Callout 03"] = {
198823,
},
["Ularogg Ability Callout 02"] = {
198824,
},
["Ularogg Ability Callout 01"] = {
198825,
},
["Ularogg Ability Callout 04"] = {
198826,
},
["Placement d’apparence"] = {
198829,
199694,
},
["Totem de mur terrestre"] = {
198838,
},
["Mur terrestre"] = {
198839,
201633,
201657,
},
["Summon Vereesa, trigger next spell"] = {
198848,
},
["Rage tenace"] = {
198877,
411764,
412591,
412595,
412598,
},
["Remove Passive Health Regen (50%)"] = {
198879,
},
["Blessures profondément corrompues"] = {
198880,
},
["Heavily Corrupted Wounds - AI Cast"] = {
198881,
},
["Guérir les blessures profondément corrompues"] = {
198882,
},
["Brumes dangereuses"] = {
198883,
},
["Super balayage"] = {
198884,
},
["Descente de monture de Zaurac"] = {
198887,
},
["Interact: Stokalfr Quest Accept"] = {
198890,
},
["Tempête crépitante"] = {
198892,
198895,
198899,
198900,
198901,
198903,
220129,
220130,
220132,
220133,
},
["Learn of the Fate of the Horde Credit"] = {
198893,
},
["Téléportation à l’enterrement de Durotar"] = {
198896,
198897,
200282,
},
["Chant de Chi Ji"] = {
198898,
198909,
},
["Lance de poison"] = {
198904,
205736,
273671,
},
["Déclencheur de champignon infâme"] = {
198907,
},
["Arrêtez le bombardement : repoussement de dévastateur"] = {
198908,
},
["Explosion infâme"] = {
198916,
},
["Maître brasseur"] = {
198921,
223240,
226726,
},
["Lumière guérisseuse"] = {
198930,
198931,
},
["En route pour l’aventure !"] = {
198932,
},
["Neutre avec Jandvik"] = {
198938,
},
["Pisto-crâne de transfert"] = {
198939,
198991,
199005,
},
["Saisir Shinfel"] = {
198940,
198942,
198949,
198951,
199175,
},
["Vol vers le Guet spirituel"] = {
198941,
218564,
},
["Sombre infusion"] = {
198943,
265397,
265401,
269006,
269007,
271059,
274456,
274908,
276167,
277074,
277135,
278312,
280596,
1229523,
1229524,
1229526,
},
["Téléportation du chasseur vers le scénario"] = {
198946,
},
["Tempête pestilentielle"] = {
198947,
199032,
199035,
213890,
213902,
213903,
213904,
},
["Vol vers Tornheim"] = {
198950,
199020,
207807,
209884,
209907,
209908,
210411,
210433,
210450,
224107,
},
["Voile de minuit"] = {
198952,
199027,
},
["Carrion Storm Visual"] = {
198957,
213891,
213893,
213894,
},
["Gravure"] = {
198959,
263943,
},
["Alanguissement d’âme"] = {
198961,
200905,
206303,
312582,
},
["Cieux putrides"] = {
198963,
},
["Grue"] = {
198964,
},
["Pisto-crâne tactique"] = {
198965,
198992,
199006,
},
["Pisto-crâne à verrou"] = {
198966,
198993,
199007,
},
["Pisto-crâne renforcé"] = {
198967,
198994,
199008,
},
["Canon crânien semi-automagique"] = {
198968,
198995,
199009,
},
["Canon crânien à fût scié"] = {
198969,
198996,
199010,
},
["Canon crânien à double détente"] = {
198970,
198997,
199011,
},
["Canon crânien matefer"] = {
198971,
198998,
199012,
},
["Distributeur de balles déployable"] = {
198972,
198999,
199013,
200271,
200297,
200341,
},
["Charge de poudre à canon"] = {
198973,
199000,
199014,
200285,
200299,
202039,
},
["Fusil à pompe lance-bandages"] = {
198974,
199001,
199015,
200287,
200300,
},
["Pisto-sac"] = {
198975,
199002,
199016,
199056,
199059,
199084,
200301,
},
["Auto-marteau"] = {
198976,
199003,
199017,
199109,
},
["Pylône de détection des échecs"] = {
198977,
199004,
199018,
199115,
199117,
199923,
},
["Pisto-bottes"] = {
198978,
202844,
},
["Générateur de tunnel spatiotemporel intra-Dalaran"] = {
198979,
},
["Didacticiel du dessin des circuits du Bling-o-tron"] = {
198980,
200015,
},
["Gâchette"] = {
198981,
210696,
262078,
312650,
364257,
},
["Batterie de Reeves"] = {
198982,
},
["Module de saccage-o-bot : mode Générateur de tunnel spatiotemporel"] = {
198983,
},
["Module de Reeves : mode Réparations"] = {
198984,
200087,
200158,
},
["Module de Reeves : mode Détection des échecs"] = {
198985,
200106,
200159,
},
["Module de Reeves : mode Feux d’artifice"] = {
198987,
200144,
200160,
},
["Module de Reeves : mode Distribution d’en-cas"] = {
198988,
200145,
200157,
},
["Module de Reeves : mode Bling-bling"] = {
198989,
200146,
200155,
},
["Module de Reeves : mode Combat piloté"] = {
198990,
200148,
200162,
},
["Puissance terrestre"] = {
199019,
199022,
409689,
452472,
},
["Tueur de moral"] = {
199023,
},
["Heurt d’empalement"] = {
199026,
358623,
358627,
358630,
358631,
},
["7.0 Artifacts - Dalaran Aura"] = {
199028,
},
["Avancée de Valkyra"] = {
199033,
199034,
241840,
358411,
358412,
358423,
358574,
358575,
364967,
},
["Speak to the Warchief Credit"] = {
199039,
},
["Speak with Jace Credit"] = {
199046,
},
["Conversation - Funeral"] = {
199047,
},
["Feign Death Ping"] = {
199048,
},
["Equarrissage mortel"] = {
199050,
},
["General Trigger 99 (Override Points) (AE)"] = {
199052,
},
["Déchaînement de lave"] = {
199053,
},
["Déchaînement de foudre"] = {
199054,
267205,
},
["Attend the Ceremony Credit"] = {
199057,
},
["Equarrissage d’âme"] = {
199061,
},
["Invocation d’Apata volante"] = {
199065,
},
["Sihouette corrompue"] = {
199075,
199081,
199082,
224079,
224080,
},
["Hidden Intentions - Kill Credit"] = {
199083,
},
["Sentier de la guerre"] = {
199085,
199086,
199088,
},
["Piétinement grondant"] = {
199090,
260275,
289511,
289515,
289519,
358475,
358477,
},
["Nuage hypnotique"] = {
199092,
199097,
199101,
199141,
199143,
204954,
},
["Récupération de cristaux"] = {
199098,
},
["Trait gangrené"] = {
199100,
217439,
224082,
229912,
235191,
235906,
237578,
239022,
240921,
423587,
},
["Hache destructrice"] = {
199102,
199169,
},
["Vortex funeste"] = {
199107,
199116,
199121,
},
["Corne frénétique"] = {
199108,
},
["Agonie inimitable"] = {
199111,
},
["Corruption hideuse"] = {
199112,
},
["Aura de détection des échecs"] = {
199118,
199119,
},
["Drain total"] = {
199120,
},
["Épée et bouclier"] = {
199127,
273444,
273445,
392533,
397843,
397844,
},
["Ombre pure"] = {
199131,
},
["Creeping Doom / Pinning Spears Conversation 1"] = {
199133,
},
["Creeping Doom / Pinning Spears Conversation 2"] = {
199134,
},
["Creeping Doom / Pinning Spears Conversation 3"] = {
199135,
},
["Creeping Doom / Pinning Spears Conversation 4"] = {
199136,
},
["Petrifying Curse / Penetrating Spears Conversation 1"] = {
199137,
},
["Petrifying Curse / Penetrating Spears Conversation 2"] = {
199138,
},
["Petrifying Curse / Penetrating Spears Conversation 3"] = {
199139,
},
["Petrifying Curse / Penetrating Spears Conversation 4"] = {
199140,
},
["Ruade et charge"] = {
199146,
},
["Barbare"] = {
199148,
280745,
280746,
},
["Adam's Hunter's Mark Invisible Camera"] = {
199149,
},
["Choc de Jagganoth"] = {
199150,
199154,
199156,
199162,
199166,
199170,
199189,
199190,
199191,
199192,
},
["Cornes perforantes"] = {
199151,
},
["Nature instable"] = {
199152,
},
["Graines funestes"] = {
199153,
},
["Lance d’acide"] = {
199159,
199161,
199164,
},
["Stinging Swarm Visual"] = {
199160,
},
["Incantations ténébreuses"] = {
199163,
},
["Ça gratte !"] = {
199168,
},
["Langue à pointes"] = {
199176,
199178,
199187,
199335,
205417,
205418,
216910,
276314,
},
["Saut à la gorge"] = {
199179,
199182,
},
["Elerion Intro Conversation"] = {
199181,
},
["Dynamisation de lien spirituel"] = {
199183,
},
["Fourberie de seigneur de l’effroi"] = {
199193,
},
["Brisé"] = {
199194,
278478,
300133,
338452,
339480,
344874,
},
["Summon Council/Calydus"] = {
199196,
},
["Sceptre de Toryl"] = {
199200,
},
["Rage sous contrôle"] = {
199201,
},
["Soif de combat"] = {
199202,
199203,
200847,
410311,
419602,
419603,
419604,
},
["Abattoir"] = {
199204,
280747,
352998,
354788,
},
["Ombres de la chair"] = {
199212,
},
["Nuit obscure de l’âme"] = {
199214,
},
["Vrykul noyé"] = {
199217,
},
["Ames aimables"] = {
199220,
199221,
},
["Renvoi de Zinnin"] = {
199223,
},
["Renvoi de Jubeka"] = {
199224,
},
["General Trigger 10 (Target Self and Summons)"] = {
199228,
},
["Mur de gangrefeu"] = {
199229,
199231,
199234,
},
["Teleport: Hub 1"] = {
199236,
},
["Conversation du seigneur de l’effroi"] = {
199239,
},
["Ravencrest Ghost Visual"] = {
199243,
},
["Lancer de pierres"] = {
199245,
372908,
383057,
},
["Vorace"] = {
199246,
273953,
274009,
276000,
290705,
294187,
428750,
428751,
447412,
1306308,
},
["Bond en lieu sûr"] = {
199247,
199248,
},
["Échos fatals"] = {
199257,
1260229,
},
["Rendu fou"] = {
199259,
199260,
},
["Pulsion de mort"] = {
199261,
331510,
},
["Tracking Quest - Stage 1 Demon Attack Complete"] = {
199262,
},
["Invocation du prophète Velen"] = {
199263,
},
["Attune: Start to Hub 1"] = {
199264,
},
["Attune: Hub 1 to 1-1a"] = {
199265,
},
["Attune: Hub 1 to 1-2"] = {
199266,
},
["Attune: Hub 1 to Hub 2"] = {
199267,
},
["Attune: Hub 2 to Hub 1"] = {
199268,
},
["Attune: Hub 2 to 2-2"] = {
199269,
},
["Attune: Hub 2 to 2-3"] = {
199270,
},
["Harmonisation : de 1-1a à 1-1b"] = {
199271,
},
["Attune: 1-1b to Hub 1"] = {
199272,
},
["Harmonisation : de 1-2 au début"] = {
199273,
},
["Attune: 2-1 to Hub 2"] = {
199274,
},
["Attune: 2-2 to Hub 2"] = {
199275,
},
["Attune: 2-3 to Hub 1"] = {
199276,
},
["Invocation de l’archidruide Hamuul Totem-Runique"] = {
199277,
224335,
},
["Téléportation : 1-1a"] = {
199278,
},
["Boisson de rénovation"] = {
199279,
},
["Crachat gangrené"] = {
199280,
201269,
201299,
211310,
211311,
213594,
213595,
213596,
213597,
213598,
213599,
230063,
230065,
250776,
250777,
253387,
1214545,
},
["Horreur confondante"] = {
199281,
199282,
231489,
},
["Téléportation : 1-1b"] = {
199283,
},
["Téléportation : 1-2"] = {
199285,
},
["Téléportation : Hub 2"] = {
199286,
},
["Téléportation : 2-1"] = {
199288,
},
["Déclencheur général"] = {
199289,
208872,
208948,
208949,
208950,
216522,
224248,
224334,
224345,
224351,
226545,
263335,
},
["Harmonisation de rayon : jaune"] = {
199291,
},
["Harmonisation de rayon : vert"] = {
199293,
},
["Harmonisation de rayon : violet"] = {
199294,
},
["Téléportation : début"] = {
199295,
},
["Pierre de lune supérieure"] = {
199296,
},
["Portail de sorts : Nature"] = {
199298,
},
["Ysera Portal State"] = {
199299,
},
["Création d’une pierre de portail de la Légion supérieur"] = {
199300,
},
["Activation du portail supérieur"] = {
199301,
222032,
},
["Chasseur de démons en train de planer"] = {
199303,
},
["Naissance d’un jeune dragonnet "] = {
199304,
},
["Requin !"] = {
199306,
199308,
199314,
199315,
262541,
262542,
262543,
262544,
},
["Invocation d’un tourbillon"] = {
199307,
211461,
},
["Ordre : Attaque !"] = {
199311,
},
["Eclosion de jeune dragonnet"] = {
199313,
},
["Mort du boss des archives"] = {
199317,
},
["Renvoi du conseil"] = {
199319,
},
["Vision divine"] = {
199324,
},
["Liberté déliée"] = {
199325,
305394,
},
["Attaque très pernicieuse"] = {
199327,
},
["Purification des faibles"] = {
199330,
199360,
199427,
228473,
236184,
},
["Asservissement de Beshtal"] = {
199336,
},
["Intro Conversation 2"] = {
199353,
},
["Intro Conversation 3"] = {
199354,
},
["Portail - étape 1"] = {
199358,
225152,
},
["Coup rapide"] = {
199361,
},
["Attraper le lapin"] = {
199363,
},
["Brumes coalescentes"] = {
199364,
},
["Voile de brume"] = {
199365,
214478,
},
["Voie du tisse-brume"] = {
199366,
},
["Protection de Shaohao"] = {
199367,
},
["Héritage des Corvaltus"] = {
199368,
},
["Ames des damnés"] = {
199369,
216463,
216721,
216722,
216724,
244840,
},
["Soins étendus"] = {
199372,
},
["Remèdes apaisants"] = {
199377,
},
["Pilote d’Ames des damnés"] = {
199378,
},
["Invocation du gardien du forestier Oreste"] = {
199381,
},
["Rugissement enragé"] = {
199382,
219121,
394423,
},
["Longe spirituelle"] = {
199384,
199387,
199391,
},
["Rugissement sismique"] = {
199385,
199389,
218587,
405332,
405336,
405349,
},
["En deuil"] = {
199386,
},
["Étreinte fugace"] = {
199388,
},
["Traînée de neige"] = {
199390,
},
["Barrel Callout Convo"] = {
199392,
},
["Choc écrasant"] = {
199394,
199410,
199414,
199462,
199467,
199504,
199505,
},
["Mylra"] = {
199395,
},
["Marche du progrès"] = {
199398,
},
["Portal Arrive Conversation"] = {
199399,
},
["Leaders Funeral Intro Mourning Conversation"] = {
199400,
},
["Fournaise gangrenée"] = {
199402,
254402,
},
["Spiked Tongue Check Auras"] = {
199403,
},
["Absorption de charge"] = {
199404,
},
["Affliction"] = {
199405,
223296,
226494,
278860,
408800,
409406,
410498,
},
["Démonologie"] = {
199406,
223301,
226497,
},
["Trésors de Suramar"] = {
199416,
},
["Dessin : Œil de prophétie mortel"] = {
199417,
},
["Dessin : Aubastre rapide"] = {
199418,
},
["Dessin : Rubistre magistral"] = {
199419,
},
["Rituel sacré"] = {
199422,
199423,
},
["Cœur pur"] = {
199424,
210540,
},
["Rituel de gangrène"] = {
199426,
199438,
},
["High Elf Corpse RP Finished"] = {
199434,
},
["Téléportation : 2-2"] = {
199436,
},
["Téléportation : 2-3"] = {
199437,
},
["Conversation: Arrival at Moonglade"] = {
199439,
},
["Moissonneur de Deuillevent"] = {
199440,
},
["Lumière vengeresse"] = {
199441,
199443,
},
["Dissonance temporelle"] = {
199442,
},
["Jace Exit Conversation"] = {
199444,
},
["Traumatisme psychique"] = {
199445,
247776,
247777,
},
["Sacrifice ultime"] = {
199450,
199452,
},
["Marche dérivée"] = {
199451,
},
["Bond de dérive"] = {
199453,
},
["Mains bénies"] = {
199454,
},
["Bénédiction de gloire"] = {
199455,
},
["La bonne parole"] = {
199456,
},
["Assistant du bûcher de Throndyr"] = {
199459,
},
["Cerf-volant de Li Li"] = {
199463,
199464,
202474,
202475,
311877,
},
["Retour chez soi du marche-vent"] = {
199468,
},
["Retraite bondissante"] = {
199470,
199474,
199551,
268346,
269036,
272418,
373946,
},
["Courroux de consomption"] = {
199472,
199646,
337128,
337130,
387065,
387066,
},
["Flamme du bûcher de Throndyr"] = {
199473,
},
["Shoulderl Charge Cancel Aura"] = {
199478,
},
["Lien psychique"] = {
199484,
199486,
},
["Essence des brumes"] = {
199485,
},
["Tisse-rêve"] = {
199488,
},
["Jace Intro Conversation"] = {
199489,
},
["Lance Des démons parmi nous"] = {
199491,
},
["Invocation d’un griffon"] = {
199492,
199691,
262048,
},
["Ping Jaina for Exit"] = {
199496,
200110,
},
["Prendre les Poings des cieux"] = {
199499,
199500,
199501,
200107,
},
["Al’burq"] = {
199502,
224657,
},
["Charge de dérive"] = {
199503,
},
["La bonne parole : Protection"] = {
199507,
},
["La bonne parole : Liberté"] = {
199508,
},
["Pièges améliorés"] = {
199518,
343247,
},
["Courroux du chevalier"] = {
199521,
},
["Pérégrin"] = {
199523,
199564,
},
["Vaillance du chevalier"] = {
199524,
213613,
},
["Dessin : Pierre-à-parole"] = {
199526,
},
["Visée sûre"] = {
199527,
199803,
338652,
},
["Communion avec la meute"] = {
199528,
},
["Cobra tueur"] = {
199532,
201422,
},
["Aspect of the Beast - NYI"] = {
199533,
},
["Begin Examining High Elf Corpse, Send Event and Fire Spell"] = {
199534,
},
["Misha, Charge! - NYI"] = {
199535,
},
["Bird of Prey - NYI"] = {
199538,
},
["Charge du croisé"] = {
199540,
},
["Palefroi de gloire"] = {
199542,
199544,
199545,
},
["Téléportation : la Sylverêve"] = {
199549,
204983,
},
["Can See Outdoor Genn"] = {
199550,
},
["Nova chargée"] = {
199554,
},
["Demon Attack Client Scene"] = {
199555,
},
["Fin de Désengagement"] = {
199558,
},
["Invocation d’un cerf-volant"] = {
199559,
266200,
267038,
},
["Sentiment d’injustice"] = {
199561,
199566,
},
["Lancer le scénario de Karazhan"] = {
199562,
},
["Brumes de vie"] = {
199563,
199565,
388548,
},
["Sombre oblitération"] = {
199567,
241672,
},
["Protocole de dévastation"] = {
199571,
199580,
},
["Brumes dansantes"] = {
199573,
388701,
},
["Lancer d’épée"] = {
199574,
199577,
199578,
356154,
356157,
356162,
356163,
356165,
368661,
},
["Chasse aux démons"] = {
199585,
},
["Tourbillon d’âmes"] = {
199589,
199594,
199595,
199596,
},
["Puissance du siège brutal"] = {
199590,
},
["Puissance des Falaises rocheuses"] = {
199591,
},
["Puissance de la Noire tempête"] = {
199592,
},
["Puissance des abîmes hurlants"] = {
199593,
},
["Dessin : Œil de sabre"] = {
199597,
},
["Conversation: Meet Arch Druid"] = {
199599,
},
["Trésor enfoui"] = {
199600,
},
["Tête de mort"] = {
199603,
},
["The Invasion Begins: Silent Assist - 02 Ping"] = {
199610,
},
["Visions fantomatiques"] = {
199612,
199616,
200885,
},
["Apparaître"] = {
199613,
241195,
453970,
},
["Lien des rois"] = {
199614,
199620,
199621,
199622,
},
["Assaut sur Mardum : explosion gangrenée de l’épandeur de corruption"] = {
199617,
},
["Transformation en garde démoniaque"] = {
199623,
199635,
199637,
199639,
222311,
},
["Mod Scale 15%"] = {
199624,
},
["Damage Self 10%"] = {
199630,
},
["Ping Revil"] = {
199631,
199734,
},
["Combat farouche"] = {
199649,
201403,
223258,
226747,
226774,
},
["Armes de légende : choix du personnage-joueur"] = {
199653,
},
["Dummy AOE Rat Alert"] = {
199655,
},
["Création de fragments de pierre supérieure"] = {
199659,
},
["Kill Credit: \"One Small step for Magic\" Ritual Complete"] = {
199660,
},
["Forge FX"] = {
199664,
},
["Bénédictions de Yu’lon"] = {
199665,
199668,
199671,
210110,
},
["Allumez-les"] = {
199666,
},
["Dague pernicieuse"] = {
199674,
},
["Tower Destroyed 2"] = {
199675,
},
["Tower Destroyed 3"] = {
199676,
},
["Arganoth Lands Conversation"] = {
199677,
},
["Fureur du tonnerre"] = {
199681,
},
["Porte-Cendres brisée"] = {
199684,
},
["Force Add Advert"] = {
199688,
199692,
199716,
219968,
219971,
219972,
219973,
219974,
224898,
224961,
224962,
224963,
224964,
224965,
224966,
},
["The Adventure Continues - Quest Complete"] = {
199696,
},
["Sujet : Li Li Brune d’Orage"] = {
199697,
},
["Le trappeur étourdit le personnage-joueur"] = {
199698,
},
["Le trappeur déclenche un effet d’étourdissement"] = {
199702,
},
["Ils sont Légion : rayon gangrené"] = {
199707,
},
["Their Numbers Are Legion: Fel Beam 001"] = {
199708,
},
["Téléportation : Temple du Repos du ver"] = {
199711,
},
["Artifact XP Missile Test Spell"] = {
199712,
},
["Artifact Destroy Object Test Spell"] = {
199713,
},
["Artifact Channel Test Spell"] = {
199714,
},
["Arme de lave équipée - technique passive"] = {
199715,
},
["Force Add Brain"] = {
199717,
224949,
},
["Move to Varian Conversation"] = {
199718,
},
["Voile de l’hiver"] = {
199719,
214975,
228579,
359011,
372114,
372115,
1235829,
},
["Aura de décomposition"] = {
199720,
199721,
228581,
232352,
},
["Fièvre de la crypte"] = {
199722,
},
["Vie et mort"] = {
199723,
288855,
},
["Hurlement indiscipliné"] = {
199726,
},
["Récupération…"] = {
199728,
203480,
213015,
259057,
280834,
298962,
298967,
298987,
300844,
300845,
300846,
375339,
409487,
409516,
409517,
414438,
414510,
414519,
415332,
415333,
415334,
417278,
419129,
427545,
428174,
428228,
428235,
428237,
},
["Etranglement de Revil"] = {
199735,
},
["Pierre gardienne runique"] = {
199739,
199769,
},
["Appel d’ancêtre"] = {
199741,
200969,
},
["Pourparlers"] = {
199743,
},
["Puissance de l’ancêtre"] = {
199747,
},
["Liens du Cauchemar"] = {
199752,
222687,
},
["Ulthalesh lâchée"] = {
199756,
199771,
},
["Gangrène ardente"] = {
199758,
199760,
199761,
199773,
222902,
1297667,
},
["Examen du tome"] = {
199759,
},
["[DNT] Literally Jurassic Ping"] = {
199763,
},
["Piéger l’âme"] = {
199764,
199766,
351145,
351206,
351209,
351210,
},
["Attaque puissante"] = {
199772,
},
["Drain d’âme (base)"] = {
199781,
},
["Vol vers les clairières de Tirisfal"] = {
199782,
199793,
199794,
},
["Dessin : Bague en aubastre"] = {
199783,
},
["Dessin : Bague prophétique"] = {
199784,
},
["Dessin : Bague du maelström"] = {
199785,
},
["Conduit"] = {
199787,
272450,
272451,
1214153,
1214154,
1214219,
1253625,
1253637,
1253654,
1253656,
1266599,
1270600,
1292463,
1302550,
},
["Disparition dans le Rêve d’émeraude"] = {
199790,
199791,
200640,
206552,
206553,
},
["Rune des Arcanes"] = {
199792,
200480,
200483,
200629,
221769,
228518,
254082,
},
["Je suis les armes de la tempête"] = {
199795,
},
["Ursoc's Lair: Spawn Scenario"] = {
199796,
},
["Orbe de protection"] = {
199797,
412997,
412999,
},
["Barre d’énergie"] = {
199800,
338726,
429974,
442274,
470364,
1310147,
},
["Brumes de sagesse de Shaohao"] = {
199806,
199875,
199877,
199878,
199879,
199880,
199881,
199882,
},
["Frappes de transfert"] = {
199809,
199810,
199811,
199812,
199864,
},
["Ursoc's Lair: Stage 1 Conversation"] = {
199821,
},
["Démon psychique"] = {
199824,
211522,
},
["Esprit gangrené"] = {
199829,
199831,
199836,
},
["Ursoc's Lair: Scenario Credit"] = {
199830,
},
["Toujours dégainée"] = {
199832,
},
["Rune d’activation"] = {
199840,
},
["Interaction leurre"] = {
199841,
},
["Annuler l’incantation"] = {
199843,
200467,
391336,
412385,
},
["Pointe glaciaire !"] = {
199844,
1222865,
},
["Fouet psychique"] = {
199845,
400572,
},
["Annulation de Da-Nel"] = {
199846,
},
["Cognement massif"] = {
199848,
},
["Délire persistant"] = {
199849,
},
["Faucheuse d’âmes"] = {
199853,
288307,
440002,
469172,
},
["San’layn"] = {
199855,
},
["Phase Change Conversation 1"] = {
199857,
},
["Phase Change Conversation 2"] = {
199858,
},
["Obtention des Armes de la tempête"] = {
199859,
199860,
199862,
199863,
},
["Fortification arcanique"] = {
199861,
199865,
},
["Casque"] = {
199867,
246839,
266932,
441807,
},
["Credit - Scenario Complete"] = {
199868,
200229,
},
["Absorption runique"] = {
199871,
},
["Warm Up For Shadow Priest Acquisition Scenario"] = {
199874,
},
["Foudre déchaînée"] = {
199884,
199886,
386918,
386919,
386920,
},
["Les brumes de Sheilun"] = {
199887,
199888,
199894,
},
["Meet with Khadgar Credit"] = {
199889,
},
["Boost 2.0 - UI Call - Unhighlight Spells"] = {
199891,
},
["Ursoc's Lair: Wave 1 Conversation"] = {
199897,
},
["Ursoc's Lair: Wave 2 Conversation"] = {
199898,
},
["Ursoc's Lair: Wave 3 Conversation"] = {
199899,
},
["Ursoc's Lair: Wave 4 Conversation"] = {
199900,
},
["Ursoc's Lair: Wave 5 Conversation"] = {
199901,
},
["Ursoc's Lair: Wave 6 Conversation"] = {
199902,
},
["Ursoc's Lair: Wave 7 Conversation"] = {
199903,
},
["Ursoc's Lair: Stage 4.1 Conversation"] = {
199904,
},
["Ursoc's Lair: Stage 4.3 Conversation"] = {
199906,
},
["Ursoc's Lair: Stage 4.5 Conversation"] = {
199909,
},
["Malfurion Escapes Conversation 1"] = {
199912,
},
["Generic Camera Scene With Text"] = {
199913,
397379,
463887,
},
["Ciblage de Déferlante d’ombre"] = {
199919,
288899,
288911,
312685,
},
["Pisteur véloce"] = {
199921,
231390,
261678,
441347,
441348,
441352,
441355,
441357,
444849,
},
["Domination de la nature"] = {
199922,
},
["Holy FX"] = {
199932,
},
["7.0 Zone Intro - Highmountain"] = {
199942,
},
["L’Œil d’Azshara"] = {
199944,
},
["Renforcé par l’Ombre"] = {
199951,
},
["Récupération des Griffes d’Ursoc"] = {
199953,
199960,
199963,
},
["Fléau de fragilité"] = {
199954,
},
["Conversation - Khadgar monte les escaliers"] = {
199955,
},
["Venin du Néant"] = {
199956,
200024,
200036,
200040,
},
["Panneau d’affichage"] = {
199958,
199959,
},
["Conversation - Summoned Khadgar Part 2 - Alliance"] = {
199961,
},
["Conversation - Summoned Khadgar Part 2 - Horde"] = {
199962,
},
["Cession de dessin : Pendentif en rubistre ensorceleur"] = {
199968,
},
["Cession de dessin : Médaillon en aubastre béni"] = {
199970,
},
["Captation de vie améliorée"] = {
199973,
199998,
},
["Cession de dessin : Sautoir en pandémonite tordu"] = {
199974,
},
["Cession de dessin : Pendentif en rubistre subtil"] = {
199975,
},
["Cession de dessin : Collier de prophétie tranquille"] = {
199976,
},
["Cession de dessin : Sautoir en pandémonite vindicatif"] = {
199977,
},
["Tunnel spatiotemporel intra-Dalaran"] = {
199978,
199981,
209230,
},
["Cession de dessin : Amulette du maelström sylvestre"] = {
199979,
},
["Actionner le canon"] = {
199980,
},
["Cession de dessin : Collier de prophétie intrépide"] = {
199982,
},
["Cession de dessin : Amulette du maelström ancienne"] = {
199983,
},
["Cession de dessin : Médaillon en aubastre vertueux"] = {
199984,
},
["Cession de dessin : Gorgerin en furite assoiffé de sang"] = {
199987,
},
["Cession de dessin : Gorgerin en furite funeste"] = {
199988,
},
["Arrêt de la canalisation"] = {
199989,
199990,
},
["Dessin : Collier de classe"] = {
199991,
},
["Boulet de gangrecanon"] = {
199993,
200009,
203701,
203702,
234463,
234523,
234527,
234546,
234549,
241320,
241325,
242051,
},
["Dysfonctionnement de portail"] = {
199994,
234815,
},
["Larry - temporaire"] = {
199995,
},
["Walk with Khadgar Credit"] = {
199996,
},
["Ticks Cosmetic"] = {
199997,
199999,
200000,
},
["Effacement ténébreux"] = {
200002,
200003,
},
["Éruption de portail"] = {
200005,
200104,
200353,
},
["Annihilation gangrenée"] = {
200006,
200007,
200008,
},
["Summoned Khadgar Part 2 Conversation Selector"] = {
200013,
},
["Saisir Zelifrax"] = {
200016,
200017,
200018,
},
["Conversation - Violet Citadel Leaders"] = {
200019,
},
["Spoils Visuals"] = {
200020,
},
["Camera Shake - Very Large"] = {
200021,
208454,
234539,
},
["Invocation de Tripever"] = {
200022,
},
["Guide de vertu"] = {
200025,
},
["Traînée corrosive"] = {
200031,
200034,
200037,
200042,
200043,
},
["Invocation du geôlier"] = {
200032,
200038,
200039,
202115,
209260,
},
["Emprisonnement"] = {
200033,
202622,
202625,
217832,
221527,
255945,
255949,
255951,
255955,
255957,
255958,
353446,
361880,
363886,
386745,
386754,
386761,
386787,
405218,
408944,
1217930,
1224572,
1233620,
1233622,
1233633,
1234091,
1234119,
1234319,
1234547,
1237836,
1237838,
1237843,
},
["Champ d’atténuation sacré"] = {
200035,
},
["Annuler Tripever"] = {
200044,
},
["Mobilisation générale - Abandon"] = {
200045,
},
["Activation de la pierre gardienne"] = {
200047,
},
["Cauchemar apocalyptique"] = {
200050,
200067,
204502,
221062,
221063,
221068,
221267,
221268,
431587,
431588,
},
["Œil d’Azzorok"] = {
200060,
},
["Invocation de Reeves"] = {
200061,
200246,
},
["Arcane FX"] = {
200065,
},
["Sang"] = {
200079,
223175,
226514,
412067,
412073,
1245001,
1245012,
1245053,
1245965,
1245969,
1245971,
1253221,
},
["Impie"] = {
200080,
223193,
226516,
},
["Téléportation : Chemin du Rêve"] = {
200083,
200085,
204960,
205045,
206989,
213309,
},
["Conversation - Ritual Announce"] = {
200089,
},
["Les morts et les damnés"] = {
200094,
202243,
},
["Extraction du cœur"] = {
200095,
},
["Listen to the Council of Six Credit"] = {
200097,
},
["Sacrifice d’âme"] = {
200099,
200105,
},
["Morsure énorme"] = {
200100,
},
["Ames empruntées"] = {
200101,
},
["Personnage-joueur écoutant les chefs"] = {
200102,
202552,
228893,
},
["Blessure sanglante"] = {
200103,
231999,
},
["Filet de forestier"] = {
200108,
206755,
},
["Livre mystérieux"] = {
200109,
231937,
},
["Feu apocalyptique"] = {
200111,
},
["Téléportation vers le rivage"] = {
200112,
234325,
234328,
},
["Prendre Gueule-du-Damné"] = {
200114,
200134,
200136,
200143,
201206,
},
["Téléportation : tanière d’Ursoc"] = {
200117,
},
["Cosmetic - Dalaran Portal"] = {
200127,
},
["Traînée de lumière"] = {
200128,
234946,
},
["Invocation d’un protecteur infernal"] = {
200129,
},
["Sound Test Object Spell"] = {
200137,
},
["Meet the Envoy Credit"] = {
200138,
},
["Conversation - Kirin Tor Envoy"] = {
200141,
},
["Grizzly Hills: Lea Arrival Conversation"] = {
200147,
},
["Module de Reeves : mode Générateur de tunnel spatiotemporel"] = {
200149,
200161,
},
["Dessin : Rossignol orné de joyaux"] = {
200151,
},
["Gueule-du-Damné"] = {
200152,
205138,
},
["Téléportation : sanctuaire d’Ursoc"] = {
200164,
},
["Conversation - Player Enters First Area"] = {
200165,
},
["Kill Credit: Relic of Ursoc"] = {
200168,
},
["Debris Falls 01"] = {
200169,
},
["Marque de la Première arcaniste"] = {
200170,
},
["Debris Falls 02"] = {
200173,
},
["Gangresabre"] = {
200175,
200176,
},
["Déchirure purulente"] = {
200182,
440084,
},
["Apothéose"] = {
200183,
},
["Assign Credit, Despawn Target"] = {
200184,
},
["Durotar Zone Aura"] = {
200187,
},
["Ichor cauchemardesque"] = {
200188,
200190,
200191,
212854,
222015,
222023,
222025,
222027,
},
["Siphonner l’âme"] = {
200189,
200242,
346854,
},
["Recyclage"] = {
200193,
200355,
205775,
209157,
265742,
269855,
269856,
291207,
1220752,
1220757,
1221313,
1229930,
},
["Nova de plaie"] = {
200194,
},
["Invocation d’un messager"] = {
200197,
},
["Blâme"] = {
200199,
317320,
317349,
317483,
317485,
317488,
317497,
326679,
326680,
330325,
330334,
331550,
334017,
337056,
339521,
1290151,
1290155,
1290156,
1290157,
},
["Transi jusqu’aux os"] = {
200202,
210268,
342736,
342744,
},
["Mode Auto-marteau"] = {
200204,
200205,
},
["[DNT] Pearl Throw"] = {
200207,
},
["Explosion d’eaux stagnantes"] = {
200208,
201397,
},
["Ange gardien"] = {
200209,
345108,
345201,
440151,
},
["Mode Détection des échecs"] = {
200210,
200211,
414476,
},
["Mode Feux d’artifice"] = {
200212,
200214,
367411,
},
["Mode Distribution d’en-cas"] = {
200215,
200216,
367415,
},
["Mode Bling-bling"] = {
200217,
200218,
367412,
},
["Mode Combat piloté"] = {
200219,
200220,
203465,
203466,
},
["Mode Génération de tunnel spatiotemporel"] = {
200221,
200222,
},
["Mode Enclume thermique"] = {
200223,
200225,
},
["L’appel à la guerre"] = {
200226,
},
["Toile enchevêtrée"] = {
200227,
200230,
200237,
200251,
200284,
200288,
248588,
248590,
248591,
248592,
},
["Invocation d’oculus"] = {
200228,
},
["Monkey Test Visual - Primal Rage"] = {
200236,
},
["Nourri par les faibles"] = {
200238,
214224,
214229,
},
["Monkey Test Visual - Bubble Shield"] = {
200240,
},
["Monkey Test Visual - Electrocute"] = {
200241,
},
["Invocation de gangregarde par le baron Lesquille"] = {
200245,
},
["Feu incontrôlé"] = {
200249,
200250,
},
["\"Learn the Fate of the Horde\" Credit"] = {
200252,
200253,
},
["Accepter le don de gangresabre"] = {
200255,
},
["Explosion phasée"] = {
200256,
219534,
235836,
},
["Traqueur"] = {
200258,
},
["Prochainement"] = {
200259,
264186,
265949,
268044,
270559,
271464,
275459,
279622,
319674,
322117,
432645,
1259001,
1264258,
1264973,
},
["Invocation d’un serviteur arcanique"] = {
200260,
230931,
231261,
},
["Frappe briseuse d’os"] = {
200261,
},
["Prendre Thas’dorah"] = {
200262,
200264,
200267,
200269,
},
["Turret Channel Aura"] = {
200266,
},
["Enfermer Jabrouf dans la caisse"] = {
200270,
},
["Accept Hitting the Books Quest Credit"] = {
200275,
},
["Conversation - Citadel Khadgar"] = {
200276,
},
["Effet de libération"] = {
200277,
233674,
},
["Ping Khadgar for Exit"] = {
200278,
},
["Thas’dorah"] = {
200279,
},
["Envoyer Jabrouf par courrier"] = {
200280,
},
["Harmonisation : du début à la fin"] = {
200281,
},
["Téléportation : du début à la fin"] = {
200283,
},
["Ouvrir la caisse"] = {
200286,
},
["Paranoïa croissante"] = {
200289,
},
["Amplification des afflictions"] = {
200290,
},
["Danse des couteaux"] = {
200291,
200325,
235823,
235824,
241064,
241065,
},
["Toucher habile"] = {
200293,
},
["Affliction durable"] = {
200295,
},
["Expulsion des ténèbres"] = {
200296,
1293614,
},
["Bénédictions de la Main d’argent"] = {
200298,
},
["Chevalier de la Main d’argent"] = {
200302,
211422,
218735,
218736,
218737,
},
["Soigne-forme"] = {
200308,
236245,
236248,
236303,
236310,
236311,
236312,
},
["Effet de Soigne-forme"] = {
200310,
},
["Templier de la Lumière"] = {
200311,
},
["Portal-Spawned Demon Visual"] = {
200312,
},
["Traitement de choc"] = {
200315,
},
["Sacrifice pour la justice"] = {
200316,
},
["Peau-de-charbon en fusion"] = {
200318,
},
["Soins focalisés"] = {
200326,
},
["Terreur accablante"] = {
200329,
241021,
241030,
},
["Piège du télémancien"] = {
200330,
296202,
296204,
301204,
301209,
},
["Disparition féline"] = {
200334,
},
["Toujours dégainée, main droite uniquement"] = {
200336,
},
["_Boost 2.0 - Despawn All"] = {
200337,
},
["Renforcement démoniaque amélioré"] = {
200339,
},
["Résilience démoniaque"] = {
200340,
389590,
1266307,
},
["Mourir en 10 secondes"] = {
200342,
},
["Jabrouf dans la boutique"] = {
200346,
},
["Flamme rugissante"] = {
200350,
},
["Charge démoniaque"] = {
200352,
253036,
253037,
253040,
},
["Paranoïa induite"] = {
200359,
},
["Rotation vers le haut"] = {
200360,
},
["Rotation vers le bas"] = {
200361,
},
["Rotation vers la gauche"] = {
200362,
},
["Rotation vers la droite"] = {
200363,
},
["Quitter la machine de taille de joyaux"] = {
200365,
},
["Protection de cristal"] = {
200367,
444951,
},
["Earthquake Camera Shake 10s"] = {
200368,
208447,
242604,
},
["Fouet infernal"] = {
200371,
},
["Diabolique"] = {
200372,
},
["Redresseur de torts"] = {
200373,
200376,
},
["Fight Banter Conversation 01"] = {
200375,
},
["Tracking Quest - W1 - Intro to Illidari Complete"] = {
200377,
228347,
},
["Fight Banter Conversation 02"] = {
200380,
},
["Prospérité"] = {
200383,
},
["Pluie de diablotins"] = {
200393,
200394,
200398,
},
["Fourrure renforcée"] = {
200395,
393618,
},
["Endurance d’Ursoc"] = {
200399,
280013,
280161,
280165,
393611,
},
["Chair sauvage"] = {
200400,
},
["Entêtement"] = {
200401,
314344,
},
["Printemps perpétuel"] = {
200402,
},
["Effacer le registre du marchand"] = {
200403,
},
["Protection de la Lumière"] = {
200407,
220073,
220103,
220108,
250893,
250895,
414382,
414397,
414399,
416799,
416806,
461243,
},
["Griffes dentelées"] = {
200409,
273624,
286673,
286674,
334971,
1237601,
1269908,
},
["Plan : Jeu des joyaux"] = {
200410,
},
["Robustesse bestiale"] = {
200414,
},
["Instincts aiguisés"] = {
200415,
},
["Afflux de totem"] = {
200416,
},
["Corruption infecte"] = {
200417,
200420,
250302,
250303,
},
["Lumière salvatrice"] = {
200421,
200423,
211426,
},
["Summon Wisp Vehicle"] = {
200427,
},
["Protection de Tyr"] = {
200430,
211210,
},
["Oculeth Talking Head 01"] = {
200432,
},
["Don du sélénien"] = {
200433,
},
["Piétinement sauvage"] = {
200436,
200437,
203916,
203917,
204562,
204563,
220959,
220961,
247106,
1258288,
},
["Morsures vicieuses"] = {
200440,
},
["Tourment corrupteur"] = {
200448,
},
["Peau de l’ours"] = {
200450,
},
["Pierre de sort"] = {
200451,
212225,
},
["Pierre de soins de la Légion"] = {
200452,
},
["Vider le lièvre"] = {
200454,
},
["Valendrel Quest Credit"] = {
200456,
},
["Capturer le lièvre"] = {
200457,
},
["Test Force Cast (JAK)"] = {
200458,
},
["Hellfire Cannons Periodic 2"] = {
200462,
},
["Hellfire Cannons Periodic 3"] = {
200464,
},
["Gangrefaille"] = {
200465,
224907,
},
["Améliorateur d’environnement sonique"] = {
200466,
210413,
210437,
210563,
210624,
225005,
225006,
},
["Recalibrage"] = {
200468,
200469,
291839,
291845,
291856,
291865,
296243,
299065,
300759,
302377,
302378,
303521,
363152,
},
["Activation de rune"] = {
200471,
259788,
259800,
259801,
259802,
},
["Aile de l’ombre"] = {
200472,
218451,
},
["Puissance de Main-d’Argent"] = {
200474,
200656,
200657,
},
["Mod Scale 25%"] = {
200477,
},
["Mod Scale 50%"] = {
200478,
},
["Seconde aurore"] = {
200482,
278074,
431474,
456766,
},
["Pas bouger"] = {
200484,
200593,
},
["Créer une imitation d’ambre profond mortel"] = {
200485,
},
["Créer une imitation d’azsunite rapide"] = {
200486,
},
["Créer une imitation d’opale royale magistrale"] = {
200487,
},
["Frénésie de traqueffroi"] = {
200489,
},
["Hurlement de l’abysse"] = {
200498,
},
["Trait du chaos amélioré"] = {
200501,
456951,
},
["Ame angoissée"] = {
200502,
200510,
204455,
204456,
208102,
253628,
},
["Oculeth Talking Head 02"] = {
200505,
},
["Souffle du marais"] = {
200507,
},
["Conversation : l’histoire de Kipp"] = {
200508,
},
["Ames angoissées"] = {
200511,
203697,
203698,
203699,
203700,
203789,
203792,
203918,
204457,
242034,
242035,
242036,
253627,
253629,
},
["Pattes sanglantes"] = {
200515,
214995,
},
["Canon à ions"] = {
200520,
},
["Hache du feu d’enfer"] = {
200525,
},
["Conversation : gardes kobolds"] = {
200534,
},
["Offrir la faux"] = {
200537,
},
["Éclaboussure de sang"] = {
200539,
200553,
257975,
257983,
257984,
257985,
257986,
267231,
317935,
1244532,
},
["Poignarder Valorn"] = {
200543,
},
["Plaie de tumulte"] = {
200546,
200548,
461917,
},
["Activer la balise"] = {
200547,
200556,
229400,
307953,
},
["Mort de Valorn"] = {
200558,
},
["Lèche ses blessures"] = {
200561,
},
["Collect Credit: Animal Bits"] = {
200563,
},
["Brûlure croissante"] = {
200567,
},
["Invocation de créatures arrivant par les airs"] = {
200569,
},
["Lame flamboyante"] = {
200570,
200573,
403594,
},
["Equilibre"] = {
200576,
223256,
226745,
226773,
},
["Weapon Trail Test"] = {
200577,
},
["Kill Credit: Mom'zula"] = {
200578,
},
["Braillement exaspérant"] = {
200580,
304101,
357503,
},
["Parler à Ardonu"] = {
200581,
},
["Oculeth Talking Head 03"] = {
200583,
},
["Téléportation : début (depuis dérive)"] = {
200584,
},
["Boost 2.0 [Mage] - Reduce Cooldowns - Blink, Frost Nova"] = {
200585,
},
["Balayage purulent"] = {
200589,
357505,
},
["Intro titre : tanière d’Ursoc"] = {
200590,
},
["Ouverture du gangreportail"] = {
200597,
},
["Gangreportail"] = {
200599,
},
["Oculeth Talking Head 04"] = {
200601,
},
["Oculeth Talking Head 05"] = {
200602,
},
["Ouverture du portail de l’ombre"] = {
200603,
},
["Oculeth Talking Head 06"] = {
200606,
},
["Oculeth Talking Head 07"] = {
200607,
},
["Cloud Cosmetics"] = {
200610,
},
["Portal Cosmetics"] = {
200611,
},
["Camera Cosmetics"] = {
200613,
},
["Résonance gangrenée"] = {
200615,
234464,
234476,
241654,
},
["Déchirure frénétique"] = {
200620,
357827,
},
["Start Credit: Relief for Parim"] = {
200622,
},
["Survol de la zone - Maître"] = {
200624,
},
["Enorme morsure"] = {
200626,
},
["Gangrène surpuissante"] = {
200627,
200634,
},
["Attraction de lucioles"] = {
200628,
},
["Hurlement perturbant"] = {
200630,
200631,
},
["Rage sombre"] = {
200632,
},
["Valhallas - du terrain de chasse"] = {
200633,
},
["Sculpteur de magma"] = {
200637,
200641,
},
["Fragrance de pavot"] = {
200645,
},
["Mutation impie"] = {
200646,
201934,
222372,
222393,
},
["Assault on Mardum: Destroying Fel Spreader 02"] = {
200649,
},
["Aura aléatoire de Marque du chasseur d’Adam"] = {
200650,
},
["Délivrance de Tyr"] = {
200652,
200653,
200654,
214855,
1241275,
},
["Pluie d’étoiles"] = {
200658,
204383,
204402,
204407,
213629,
213631,
213632,
213635,
278117,
278118,
278120,
278121,
417790,
417793,
417795,
424617,
424679,
424680,
440440,
440445,
1299372,
1299375,
1299376,
},
["Salive visqueuse"] = {
200661,
},
["Forme d’araignée"] = {
200666,
462934,
},
["Cristal fissuré"] = {
200672,
227168,
},
["Corrompre l’âme"] = {
200674,
296295,
387121,
387130,
392269,
392305,
},
["Tourner annule les bugs"] = {
200676,
},
["Cosmetic - Random 7XP Fel Ground Crack A01 or A02 [scale x0.50]"] = {
200681,
},
["Toxine du Cauchemar"] = {
200684,
},
["Visage démoli"] = {
200689,
200691,
200692,
200696,
200701,
200702,
},
["Recommandation des Vengeurs d’Hyjal"] = {
200706,
},
["Recommandation du clan Gueule-de-dragon"] = {
200708,
},
["Recommandation des Gardiens d’Hyjal"] = {
200709,
},
["Recommandation des Ramkahen"] = {
200711,
},
["Recommandation du Cercle terrestre"] = {
200712,
},
["Recommandation de Therazane"] = {
200713,
},
["Recommandation du clan des Marteaux-hardis"] = {
200714,
},
["Traverser le Vide"] = {
200718,
200719,
236993,
236994,
287275,
},
["Choc de magma"] = {
200723,
200732,
217353,
217357,
241900,
241903,
241904,
247673,
247674,
337552,
},
["Déluge céleste"] = {
200726,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat A - Watcher"] = {
200727,
},
["Marque de Mom’zula"] = {
200730,
},
["Invocation de chasseur de Mom’zula"] = {
200731,
},
["Irritant aéroporté"] = {
200733,
},
["Glide (TEST)"] = {
200734,
},
["Spider Scene"] = {
200735,
},
["Choix spécial"] = {
200736,
},
["Glide (TEST, FOTF)"] = {
200737,
},
["Tissage gangrené"] = {
200748,
200750,
},
["Activation de spécialisation"] = {
200749,
218386,
300166,
},
["Lob de poison"] = {
200751,
224453,
1305066,
1307347,
},
["Hidden No More: Eye Beam 01 [Female]"] = {
200754,
},
["Serviteur instable"] = {
200756,
},
["Serviteur explosif"] = {
200757,
},
["Triste-lame"] = {
200758,
246332,
1269214,
1269669,
},
["Ténèbres apaisantes"] = {
200759,
393970,
393971,
},
["Racines terrestres"] = {
200760,
284817,
},
["Pollinisation infâme"] = {
200764,
200766,
},
["Défier Odyn"] = {
200765,
227299,
},
["Charge propulsante"] = {
200768,
200769,
200770,
200771,
},
["Bouclier de mana volé"] = {
200773,
},
["Sorcelame sacrenuit"] = {
200777,
200779,
},
["Ombres enchevêtrées"] = {
200778,
},
["Technique amplifiée"] = {
200780,
},
["Crachat démoniaque"] = {
200782,
200783,
},
["« Boire » Potion ancienne"] = {
200784,
},
["Zombification"] = {
200787,
202888,
210128,
389075,
413830,
},
["Rituel d’invocation"] = {
200788,
202604,
208036,
306801,
327032,
472156,
1219523,
1250707,
1250762,
1250805,
1250842,
},
["Activation des Arcanes"] = {
200790,
},
["Mount Gilnean Gryphon (Tess)"] = {
200791,
},
["Bâton sacrenuit"] = {
200794,
200795,
},
["Bouclier sacrenuit"] = {
200796,
200797,
200823,
},
["Doug Test - Eye Beam"] = {
200798,
},
["Vol vers l’île Vagabonde"] = {
200799,
217818,
217819,
217820,
},
["Cata Timewalking Marker"] = {
200811,
200812,
},
["Griffes sanglantes"] = {
200814,
200815,
},
["Terre pourrissante"] = {
200817,
200822,
},
["Double éclat lunaire"] = {
200818,
372567,
},
["Étreinte de lianes"] = {
200826,
},
["Ames torturées"] = {
200827,
200828,
200830,
},
["Supplique"] = {
200829,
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
},
["Convo - Marksman - Orestes Dies"] = {
200832,
},
["Images du Cauchemar"] = {
200833,
200834,
},
["Weeping Angel Area Trigger"] = {
200835,
},
["Effet d’ange larmoyant"] = {
200837,
},
["Nourrir le basilic"] = {
200842,
},
["Boost 2.0 [Mage|Fire] - Advanced Combat B - Use Hot Streak Timer"] = {
200843,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat B - Watcher"] = {
200844,
},
["Rage des Valarjar"] = {
200845,
},
["Oreste Torvis"] = {
200848,
},
["Courroux et fureur"] = {
200849,
386045,
392936,
392937,
},
["Fourrure adaptative"] = {
200850,
200940,
200941,
200942,
200943,
200944,
200945,
},
["Rage du dormeur"] = {
200851,
214844,
219432,
},
["Fourrure ensanglantée"] = {
200854,
201671,
1307881,
},
["Étreinte du Cauchemar"] = {
200855,
},
["Rage incontrôlée"] = {
200856,
},
["Cicatrices de guerre"] = {
200857,
200954,
},
["Surcharge de bouclier"] = {
200858,
},
["Ivresse du sang"] = {
200859,
273420,
273423,
273428,
393950,
393951,
1254689,
1254690,
1254691,
},
["Force inégalée"] = {
200860,
200977,
},
["Berserker déchaîné"] = {
200861,
},
["Console surchargée"] = {
200862,
},
["Invocation de gardien d’Oculeth"] = {
200864,
},
["Maintien d’invocation : gardien d’Oculeth"] = {
200865,
},
["Deathstone Visual"] = {
200867,
},
["Maître de la triade"] = {
200868,
},
["Courroux de Helya"] = {
200870,
200980,
},
["Focalisation du chaos"] = {
200871,
200876,
383485,
383486,
},
["Champion d’Odyn"] = {
200872,
200986,
},
["Feux d’Odyn"] = {
200874,
200996,
},
["Mastodonte"] = {
200875,
201009,
280731,
383290,
383292,
393967,
393968,
},
["Lien d’image"] = {
200887,
},
["Ailes de chasseur de démons"] = {
200888,
},
["Dummy Interact Initiate- Nightfallen Valendrel"] = {
200890,
},
["Invocation de Jace Sombretisse"] = {
200891,
},
["Telemancer's Trap Cosmetic"] = {
200903,
},
["Ame alanguie"] = {
200904,
},
["Night Elf Statue Area Trigger"] = {
200915,
},
["Effet de statue d’Elfe de la nuit"] = {
200917,
},
["Explosion de bouclier gangrené"] = {
200918,
200919,
205080,
205081,
},
["La lumière de l’aube"] = {
200920,
},
["Atténuation de la lumière"] = {
200923,
},
["Valendrel Quest Credit 3"] = {
200925,
},
["Send Event - Orestes Begin Death RP"] = {
200927,
},
["Solstice d’été"] = {
200928,
},
["Entaille du chaos"] = {
200930,
222623,
},
["Pierre de mort"] = {
200932,
200957,
201248,
324346,
324365,
},
["Idole de rage"] = {
200933,
273809,
},
["Création de gemme"] = {
200934,
212125,
212134,
212137,
398430,
},
["Rempart à pointes"] = {
200936,
200938,
200939,
200950,
},
["Ciblage de pierre de mort"] = {
200952,
201036,
},
["Sujet en poste : Li Li"] = {
200955,
},
["Issu des tempêtes"] = {
200960,
200961,
200966,
212020,
212021,
212024,
212025,
},
["Idole de guérison"] = {
200962,
200964,
200965,
},
["Kill Credit: Speak to Dorion"] = {
200967,
},
["Invocation : Dorion"] = {
200973,
},
["Ça chauffe"] = {
200981,
308487,
},
["Valendrel death touch trigger"] = {
200982,
},
["Oculeth affronte Thwen"] = {
200983,
},
["Champ de Défense contre l’ombre"] = {
200984,
},
["Yeux explosifs de Kethrazor"] = {
200987,
200998,
200999,
},
["Treasure Goblin Visual"] = {
200989,
},
["Renforcement périodique"] = {
200991,
},
["Assaut sauvage"] = {
200992,
200994,
444687,
444694,
444696,
},
["Yeux verts"] = {
200995,
},
["Toucher les étoiles"] = {
200997,
201000,
},
["Cataclysm Timewalking Marker"] = {
201001,
},
["Martel-Scories est avec vous !"] = {
201002,
201004,
201005,
},
["Armure dimensionnelle"] = {
201011,
},
["Cancel Aura: Oculeth Maintain Summon"] = {
201017,
},
["Zap arcanique"] = {
201021,
420138,
1215977,
1236263,
1249818,
1250550,
1250553,
1250555,
1277451,
1278882,
},
["Lame d’effroi"] = {
201026,
},
["Œil suitant de Kethrazor"] = {
201033,
201035,
},
["Puits de folie"] = {
201040,
},
["Arcano-infusion"] = {
201053,
201059,
},
["Thwen affronte Oculeth"] = {
201054,
},
["Oculeth's Bolt (Dest)"] = {
201056,
},
["Vaisseau de la Légion (cosmétique)"] = {
201057,
207004,
},
["Rencontre de Thwen : transition"] = {
201058,
},
["Potion de frénésie"] = {
201061,
},
["Les quatre fers en l’air !"] = {
201062,
},
["Hyperactivité"] = {
201063,
201064,
},
["Flag Tracking Quest: Dorion Fed"] = {
201068,
},
["Lightforged Battery Cleanup"] = {
201069,
},
["Babiole luisante de Globulle"] = {
201072,
201323,
},
["Grasping Roots [NYI]"] = {
201073,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
201074,
230771,
},
["Chasseur de serpents (remplacer)"] = {
201078,
},
["Tactiques des Mok’Nathal"] = {
201081,
},
["Voie des Mok’Nathal"] = {
201082,
},
["Boost 2.0 - SendEvent - Enable Area trigger"] = {
201083,
},
["Rejoindre le groupe"] = {
201087,
201317,
207411,
207770,
210283,
212162,
212218,
235937,
235938,
235939,
},
["Piétinement du dragon"] = {
201088,
},
["Asservi"] = {
201089,
204831,
211680,
222424,
268192,
299156,
303622,
323961,
341129,
},
["Saccageur temporel infini"] = {
201098,
},
["Rallumer le feu : projectile de la garde de chasseur de démons"] = {
201109,
},
["Their Numbers Are Legion: Destroying Stabilizer 02 - Dummy"] = {
201111,
},
["Destruction du stabilisateur"] = {
201112,
},
["Meeting With the Queen: Quest Accept"] = {
201114,
},
["Orders For Your Captains: Quest Accept"] = {
201115,
},
["Ping Lili"] = {
201116,
},
["Jaillissement de racines"] = {
201123,
201129,
201145,
},
["Ping d’explosion 02"] = {
201130,
},
["Mort de Thwen"] = {
201131,
},
["Thwen Kill Credit"] = {
201132,
},
["Ping Legion Portal"] = {
201137,
201144,
206348,
206349,
},
["Kill Credit: FTW-001 located"] = {
201154,
},
["Rencontre de Thwen : téléportation à la sortie"] = {
201156,
},
["Goudron ultra collant"] = {
201158,
236699,
},
["Laser digital X-trême Delta"] = {
201159,
},
["Trigger at Health 11"] = {
201160,
},
["Réaction - points de vie supérieurs à 11"] = {
201161,
},
["Trigger at Health 99"] = {
201162,
},
["Sujet : Ritssyn Hargneflamme"] = {
201163,
},
["Réaction - points de vie supérieurs à 99"] = {
201164,
},
["Sujet : Lulubelle Flopboum"] = {
201166,
207253,
},
["Un maître invocateur"] = {
201169,
204551,
},
["Lancer d’artéfact inestimable"] = {
201175,
201176,
434659,
434661,
434662,
},
["Simulateur d’Aile de mort"] = {
201179,
201184,
},
["Vie rampante"] = {
201180,
201181,
201182,
201183,
},
["Floraison purulente"] = {
201185,
201186,
},
["Invocation d’une mordeuse"] = {
201187,
},
["Esprits jumeaux"] = {
201190,
},
["Explosion effroyable"] = {
201191,
},
["En train de porter Oculeth"] = {
201194,
225473,
},
["Porter Oculeth"] = {
201195,
},
["Ombrelien"] = {
201196,
252875,
252879,
270954,
1264041,
1264185,
1264186,
1264991,
},
["Jeu de jambes"] = {
201198,
201201,
388809,
1261543,
},
["Expert en pièges d’acier"] = {
201199,
},
["Ramasser Oculeth"] = {
201200,
},
["Double frappe"] = {
201203,
201225,
384157,
384177,
},
["Kill Credit: \"A Desperate Journey\" Wave 1"] = {
201204,
},
["Transition du domaine"] = {
201205,
205574,
},
["Messager de Ravenholdt"] = {
201208,
},
["Invocation de forge-foudre"] = {
201209,
201221,
},
["Ne tuez pas le messager"] = {
201212,
},
["Invocation d’oblitérateur forge-foudre"] = {
201215,
},
["Hibernation reconstituante"] = {
201216,
},
["Kill Credit: \"A Desperate Journey\" Wave 2"] = {
201218,
},
["Griffe écrasante"] = {
201219,
427670,
456257,
456258,
472544,
},
["Assaut de sang"] = {
201226,
201227,
201229,
201231,
436209,
},
["Ouverture…"] = {
201228,
210480,
247277,
257819,
311691,
311692,
311716,
382212,
},
["Décompte d’hibernation reconstituante"] = {
201230,
},
["Coups de pieds tourbillonnants"] = {
201233,
},
["Livraison du message"] = {
201234,
323382,
},
["Don de la nature"] = {
201236,
424997,
425397,
426983,
426984,
426985,
},
["Bombe-écureuil en élémentium"] = {
201240,
201241,
201243,
},
["Heaume d’Elfe de la nuit ancien"] = {
201244,
},
["Éclair d’eau fétide"] = {
201245,
},
["Jet infect"] = {
201246,
201247,
},
["Cognebrouf"] = {
201249,
201873,
},
["Explosion de cage"] = {
201252,
210482,
},
["Lettre scellée"] = {
201253,
201264,
214082,
},
["Effondrement des ombres"] = {
201255,
201256,
201287,
303517,
303519,
},
["Garde-courroux enchaîné"] = {
201258,
},
["Gangregarde enchaîné"] = {
201260,
},
["7.0 Artifacts - Death Knight"] = {
201261,
223398,
226528,
},
["Gangreseigneur enchaîné"] = {
201262,
},
["Désarmement…"] = {
201265,
320140,
1257119,
1264640,
1264642,
},
["Bombe de sang"] = {
201272,
201273,
254153,
254154,
1275964,
1302085,
1308982,
},
["Lettre détruite"] = {
201275,
201292,
},
["Never Leave a Knight Behind"] = {
201277,
},
["Kill Credit: \"A Desperate Journey\" Wave 3"] = {
201280,
},
["Cerf rochebois"] = {
201284,
},
["Explosion !"] = {
201291,
247068,
394675,
423629,
462877,
464682,
1273102,
1273141,
1273305,
1273306,
1315489,
},
["Détonation aqueuse"] = {
201293,
},
["Projectile brise-brume"] = {
201294,
},
["Bombe à écureuils-bombes"] = {
201302,
201303,
201305,
201311,
201313,
201443,
},
["Invocation d’éclat de Rogg"] = {
201307,
},
["Hurlement des profondeurs"] = {
201309,
},
["Digne"] = {
201314,
232214,
355794,
356415,
377746,
},
["Transformation : rôdeur des montagnes"] = {
201316,
},
["Boss Reveal Scene: Shadow Priest"] = {
201321,
},
["Cancel/Complete Scene - Shadow Priest Boss Reveal"] = {
201322,
},
["Activation de la porte secrète"] = {
201324,
209893,
},
["Permanent Feign Death (Spawn, Untrackable, No Stun)"] = {
201326,
},
["Bonus de Tourment - amélioration"] = {
201327,
},
["Combat"] = {
201346,
212700,
212702,
223586,
226393,
227005,
227006,
319729,
361280,
1228173,
1228195,
1228233,
},
["Pointe de l’épée de Brutarg"] = {
201348,
},
["Festin copieux"] = {
201351,
201515,
201542,
201562,
462857,
1232247,
},
["Somptueux festin de Suramar"] = {
201352,
201516,
201543,
201563,
},
["Planter la graine"] = {
201353,
206787,
208537,
},
["Essaims de poulets-fusées"] = {
201356,
201384,
201385,
201386,
201387,
},
["Double dragon"] = {
201357,
},
["Portail sacrenuit"] = {
201358,
210559,
},
["Morsure ténébrâme"] = {
201361,
},
["Drain ténébrâme"] = {
201365,
},
["Transformation : cerf rochebois"] = {
201366,
},
["Transformation : ours rebrousse-poil"] = {
201367,
},
["Fusée de poulet-fusée"] = {
201369,
201377,
},
["Jugement divin"] = {
201371,
201378,
271581,
448515,
},
["Portail d’invocation - Maga Miresol"] = {
201373,
},
["Nourrit les basilics."] = {
201383,
},
["Poulet-fusée en thorium"] = {
201392,
201393,
},
["Summon Niskara Portal Visual"] = {
201398,
},
["Brasier de l’effroi"] = {
201399,
201400,
315252,
315258,
316913,
},
["Fléau des démons"] = {
201404,
201405,
201407,
226842,
255653,
473355,
},
["Vision du Vide"] = {
201409,
201410,
299218,
299225,
299227,
299234,
299278,
},
["Déposer Oculeth"] = {
201412,
},
["Jarret sel et poivre"] = {
201413,
201524,
201544,
},
["Rempart de pureté"] = {
201414,
202052,
},
["Prototype X"] = {
201415,
},
["Excès d’énergie"] = {
201416,
1254596,
},
["Abandon de l’ange larmoyant"] = {
201417,
},
["Fel Hand Cosmetic With Sound"] = {
201418,
},
["Bourrasque larmoyante"] = {
201419,
},
["Moissonneuse d’âmes"] = {
201424,
218615,
},
["Déchirure démoniaque"] = {
201429,
},
["Bombe-écureuil en élémentium surchargée"] = {
201432,
201433,
},
["Surchargée !"] = {
201434,
201436,
},
["Destruction d’enclos"] = {
201437,
},
["Poulet-fusée en thorium renforcé"] = {
201438,
201439,
},
["Toxine d’abolition"] = {
201440,
201445,
1227799,
1227800,
},
["Blindage en thorium"] = {
201441,
},
["Etat de faim d’Oculeth"] = {
201446,
},
["Nourrir Oculeth"] = {
201448,
201449,
1270658,
},
["Renforcement d’Oculeth"] = {
201450,
201451,
},
["Fureur contenue"] = {
201454,
},
["Chaos critique"] = {
201455,
320413,
},
["Vision du chaos"] = {
201456,
},
["Glaives affûtés"] = {
201457,
},
["Rage de démon"] = {
201458,
},
["Connaissance illidari"] = {
201459,
389696,
},
["Démons déchaînés"] = {
201460,
},
["Vivats des pirates"] = {
201461,
201462,
},
["Fureur du Trompeur"] = {
201463,
202120,
},
["Fureur des Illidari"] = {
201467,
201627,
201628,
201789,
202796,
202799,
202809,
},
["Vitesse démoniaque"] = {
201469,
},
["Démons intérieurs"] = {
201471,
202387,
202388,
205598,
207128,
267216,
279917,
337548,
337549,
337550,
},
["Rage des Illidari"] = {
201472,
217060,
217070,
226948,
},
["Angoisse du Trompeur"] = {
201473,
},
["Larguer les amarres"] = {
201474,
201475,
202180,
206911,
206917,
},
["Puanteur fétide"] = {
201476,
201477,
},
["Embuscade de Worgen"] = {
201478,
201479,
201480,
201481,
201482,
201483,
201484,
},
["Toxine parasitaire"] = {
201485,
201487,
},
["Mainmise parasitaire"] = {
201486,
},
["Enchaînement larmoyant"] = {
201490,
316621,
},
["Courroux de Millificent"] = {
201491,
208114,
},
["Gélification"] = {
201495,
202265,
},
["Moussebranchie frite"] = {
201496,
201525,
201545,
},
["Raie-tempête marinée"] = {
201497,
201526,
201546,
},
["Soda de Faronaar"] = {
201498,
201527,
201547,
},
["Côte rôtie épicée"] = {
201499,
201528,
201548,
},
["Côtes telluriques façon BBQ"] = {
201500,
201529,
201549,
},
["Terre et mer de Suramar"] = {
201501,
201530,
201550,
},
["Barracuda Mrglgagh"] = {
201502,
201531,
201551,
},
["Raie-tempête au fumet de koï"] = {
201503,
201532,
201552,
},
["Saumon à la drogbar"] = {
201504,
201533,
201553,
},
["Le magistère affamé"] = {
201505,
201534,
201554,
},
["Salade azshari"] = {
201506,
201535,
201555,
},
["Spécialité culinaire des Sacrenuit"] = {
201507,
201536,
201556,
},
["Plat de poisson en croûte de graines"] = {
201508,
201537,
201557,
},
["Wisp Area Trigger"] = {
201509,
},
["Effet de feu follet"] = {
201510,
},
["Pêchebrouf spécial"] = {
201511,
201538,
201558,
},
["Aiguillettes de maquereau séché"] = {
201512,
201539,
201559,
},
["Tartare d’ours"] = {
201513,
201540,
201560,
},
["Développement"] = {
201518,
},
["Assaut anéantissant"] = {
201519,
},
["Mère de la tanière"] = {
201522,
236180,
236181,
},
["Boue tourbillonnante"] = {
201566,
201567,
},
["Vomissement gélifiant"] = {
201569,
201571,
201592,
201598,
201624,
},
["Set Health 25% with Death Anim (Spawn)"] = {
201570,
},
["Rage de Millificent"] = {
201572,
},
["Souffle pimenté"] = {
201573,
201580,
225621,
225622,
225623,
225624,
},
["Taillade caustique"] = {
201574,
},
["Conversation - Revil Escort"] = {
201575,
201576,
201577,
202016,
},
["Cosmetic Aura - Warglaive Visual"] = {
201578,
},
["Corruption arcanique"] = {
201579,
},
["Turbo-rayon de méga-miniaturisation"] = {
201581,
},
["Application d’un baume de Ventefeuille"] = {
201583,
},
["Schéma : Auto-marteau"] = {
201584,
},
["Schémas : Pisto-crânes"] = {
201585,
},
["Schéma : Distributeur de balles déployable"] = {
201587,
},
["Schéma : Charge de poudre à canon"] = {
201588,
},
["Schéma : Batterie de Reeves"] = {
201590,
},
["Schémas : Module de Reeves, mode Réparations"] = {
201593,
},
["Schéma : Améliorateur d’environnement sonique"] = {
201596,
},
["Kill Credit: Pathfinder Linny"] = {
201601,
},
["Schéma : Générateur de tunnel spatiotemporel intra-Dalaran"] = {
201602,
},
["Schéma : Fusil à pompe lance-bandages"] = {
201603,
},
["Effet de ciblage de la mère de la tanière"] = {
201604,
},
["Schéma : Module de Reeves, mode Feux d’artifice"] = {
201605,
},
["Schéma : Pisto-bottes"] = {
201606,
},
["Schéma : Pisto-sac"] = {
201607,
},
["Schéma : Pylône de détection des échecs"] = {
201608,
},
["Souffle fantasmatique"] = {
201609,
201620,
204825,
},
["Schémas : Pisto-crânes de meilleure qualité"] = {
201611,
},
["Schéma : Gâchette"] = {
201612,
},
["Schéma : Module de Reeves, mode Détection des échecs"] = {
201613,
},
["Schéma : Module de Reeves, mode Combat piloté"] = {
201614,
},
["Schéma : Didacticiel du dessin des circuits du Bling-o-tron"] = {
201615,
},
["Schéma : Module de saccage-o-bot, mode Bling-bling"] = {
201616,
},
["Fouille de cadavre"] = {
201621,
224063,
},
["Heurt de givre"] = {
201625,
1249695,
},
["Destruction des cachets de la garde de la Lune"] = {
201630,
},
["Casse-tête de Lumière"] = {
201645,
},
["Poussée polluée"] = {
201646,
201654,
201655,
201656,
201662,
},
["Neige"] = {
201649,
1259783,
},
["Frappe maudite"] = {
201651,
293458,
},
["Dargrul Ability Callout 01"] = {
201659,
},
["Dargrul Ability Callout 02"] = {
201661,
},
["Dargrul Ability Callout 03"] = {
201663,
},
["Dargrul Ability Callout 04"] = {
201665,
},
["Dargrul Ability Callout 05"] = {
201666,
},
["Manafiend Periodic Trigger"] = {
201667,
},
["Téléportation à Niskara"] = {
201674,
201678,
},
["Ysera To Nightmare - Talking Head Periodic Trigger"] = {
201675,
},
["Bacon"] = {
201676,
},
["Escargots à vendre"] = {
201682,
},
["Bacon croustillant"] = {
201683,
201684,
201685,
},
["Escargots mangeurs de chair"] = {
201687,
201688,
201689,
},
["Lancer de coquille d’escargot"] = {
201691,
},
["Réapprendre les quêtes de minage"] = {
201696,
280519,
},
["Alchimiste de la Légion"] = {
201697,
},
["Enchanteur de la Légion"] = {
201698,
},
["Forgeron de la Légion"] = {
201699,
},
["Ingénieur de la Légion"] = {
201700,
},
["Secouriste de la Légion"] = {
201701,
},
["Herboriste de la Légion"] = {
201702,
},
["Scribe de la Légion"] = {
201703,
},
["Joaillier de la Légion"] = {
201704,
},
["Travailleur du cuir de la Légion"] = {
201705,
},
["Mineur de la Légion"] = {
201706,
},
["Dépeceur de la Légion"] = {
201707,
},
["Tailleur de la Légion"] = {
201708,
},
["Archéologie de Legion"] = {
201709,
},
["Cuisinier de la Légion"] = {
201710,
},
["Clés de l’académie"] = {
201711,
201712,
},
["Champignons à vendre"] = {
201713,
},
["Miam !"] = {
201715,
256043,
},
["Limon débordant"] = {
201716,
201949,
201950,
320113,
320115,
334579,
341593,
341595,
343999,
344000,
},
["Invocation de manafiel de Tombelune"] = {
201717,
227375,
},
["Guérison de guetteuse verdoyante"] = {
201718,
},
["Invocation de tas maudit"] = {
201719,
},
["Attirail d’exploration sous-marine"] = {
201720,
201721,
},
["Insensibilité au poison"] = {
201723,
},
["Soins de raid"] = {
201725,
},
["Soulagement viridien"] = {
201726,
},
["Marteau de Khaz’goroth activé"] = {
201727,
},
["Larmes d’Elune activées"] = {
201728,
},
["Oh, oh…"] = {
201729,
201751,
},
["Égide d’Aggramar activée"] = {
201730,
},
["Pierre-des-Marées de Golganneth activée"] = {
201731,
},
["Cri de l’ouragan"] = {
201736,
201954,
},
["Piège à âmes"] = {
201737,
201739,
1293100,
},
["Flotteur remorqueur"] = {
201741,
231338,
},
["Rituel d’expectoration osseuse"] = {
201743,
201744,
},
["Lunette de fusil"] = {
201746,
},
["Peur panique"] = {
201747,
},
["Crâne rituel"] = {
201748,
},
["Canalisation avec lame"] = {
201750,
},
["Champypnotique"] = {
201755,
},
["Traquever"] = {
201757,
},
["Marque des cavaliers noirs"] = {
201763,
},
["Déliropignon"] = {
201766,
},
["Chapeau vert"] = {
201767,
},
["Collectionneur d’os"] = {
201768,
},
["Toucher incapacitant"] = {
201769,
},
["Prendre la lame"] = {
201775,
201776,
201777,
201778,
},
["Lame de l’Empire noir"] = {
201780,
205774,
285297,
291288,
},
["Champignon !"] = {
201781,
201782,
},
["Alerte, intrusion !"] = {
201785,
201786,
282974,
},
["Conversation - Death of the Deacon"] = {
201791,
},
["Révélation de l’amiral de l’effroi Eliza"] = {
201794,
},
["Camera Shake - Large"] = {
201795,
201797,
209055,
},
["Champignon court-sur-pattes"] = {
201798,
},
["Champignon rase-nuées"] = {
201799,
},
["Champiroche"] = {
201800,
},
["Champignon traquever"] = {
201801,
201802,
},
["Champiflottant"] = {
201803,
},
["Ongle de pied de Skrog"] = {
201804,
202047,
},
["Gelée de Murloc aromatique"] = {
201805,
},
["Conque perlescente"] = {
201806,
},
["Broche à talangs rouillée"] = {
201807,
},
["Arête de poisson pourrie"] = {
201808,
202082,
},
["Le miaulement du chat"] = {
201809,
},
["Marcheur de l’ombre cauchemardesque"] = {
201810,
},
["Chardofeuille noyé"] = {
201811,
},
["Escargot de mer puant"] = {
201812,
202078,
},
["Leurre à saumon"] = {
201813,
},
["Œuf de Murloc pêché"] = {
201814,
},
["Ver de givre"] = {
201815,
},
["Hameçon en corne d’élan"] = {
201816,
},
["Fretin sablargent"] = {
201817,
},
["Ancienne bague vrykule"] = {
201818,
},
["Écaille de drake détrempée"] = {
201819,
},
["Leurre enchanté"] = {
201820,
},
["Gifler le Murloc endormi"] = {
201821,
},
["Détritus démoniaque"] = {
201822,
},
["Leurre à poisson-hache"] = {
201823,
},
["Requin en colère étourdi"] = {
201824,
},
["Graisse de baleine en décomposition"] = {
201825,
},
["Rejeter à l’eau"] = {
201826,
221474,
228539,
},
["Hache enchantée"] = {
201827,
},
["Sombrelame maudite"] = {
201830,
},
["Faux fantôme"] = {
201831,
201833,
201947,
201984,
224724,
},
["Courroux noir"] = {
201834,
202074,
},
["Sort d’isolement"] = {
201839,
201842,
225568,
},
["Squelette express"] = {
201840,
201843,
},
["Gestation de couvée rapide"] = {
201844,
},
["Spawn Fake Artifact"] = {
201849,
},
["Insecticide"] = {
201854,
201857,
204482,
},
["Demon Lord Despawn"] = {
201855,
},
["Bombardement de la Voile sanglante"] = {
201856,
201860,
201871,
201906,
201907,
201908,
},
["Portail de téléportation - visuel"] = {
201859,
},
["Ame assombrie"] = {
201862,
206651,
222207,
222209,
222222,
},
["Appel de l’essaim"] = {
201863,
201866,
201868,
438249,
438801,
439381,
1310082,
1310083,
},
["Esprit maudit"] = {
201870,
409465,
},
["Elan des marées"] = {
201874,
201876,
},
["Pêche au talang maudit"] = {
201880,
201921,
201927,
},
["Pêche à la perche moussebranchie"] = {
201881,
201922,
201928,
},
["Pêche au saumon de Haut-Roc"] = {
201882,
201923,
201929,
},
["Pêche à la raie-tempête"] = {
201883,
201924,
201930,
},
["Pêche à la koï runécaille"] = {
201884,
201925,
201931,
},
["Pêche au barracuda noir"] = {
201887,
201926,
201932,
},
["Etat du leurre d’ombre"] = {
201888,
},
["Spores d’algues"] = {
201890,
},
["Courant sous-marin"] = {
201891,
216426,
216438,
382194,
383235,
},
["Canal saumâtre"] = {
201893,
},
["Feral Kin - NYI"] = {
201894,
},
["Spores algales"] = {
201895,
},
["Appel des profondeurs"] = {
201896,
266494,
270183,
270184,
270185,
270186,
270187,
270483,
270484,
271028,
278313,
290183,
310766,
369605,
},
["Cosmetic - Artifact Soul Attack"] = {
201899,
},
["Main brûlante"] = {
201900,
215785,
},
["Tir brûlant"] = {
201902,
203948,
220080,
220086,
220088,
383670,
383671,
393974,
},
["Écraser !"] = {
201903,
433708,
},
["Drain sombre"] = {
201904,
202747,
245442,
},
["Dark Drain 2"] = {
201905,
},
["Totemic Warrior - NYI"] = {
201911,
},
["Conversation - Death to Zakajz"] = {
201917,
},
["Guérisseur de basilic"] = {
201936,
},
["Viande de basilic"] = {
201937,
},
["Rugissement du protecteur"] = {
201939,
201940,
},
["Spawn Saboteur Visual"] = {
201942,
},
["Plus de chance la prochaine fois"] = {
201943,
},
["Tension de surface"] = {
201944,
216441,
1303626,
},
["Pêche au sang"] = {
201945,
},
["Maître des leurres"] = {
201946,
},
["Voie du flet"] = {
201952,
216425,
},
["Monticule de chair fraîche"] = {
201958,
},
["Prototype de pisto-crâne de Flintlocke"] = {
201963,
},
["Réactivation"] = {
201976,
210836,
210841,
237220,
241313,
311031,
311032,
384045,
397702,
1235818,
1240165,
},
["Lunettes à pisto-crâne"] = {
201979,
},
["Jarre de limon"] = {
201980,
201999,
},
["Cancel Aura - Headgun Goggles"] = {
201982,
},
["Pâleur cadavérique"] = {
201995,
213726,
245255,
},
["Appel d’observateur"] = {
201996,
},
["Don des maudits"] = {
201997,
201998,
},
["Festerface Aggro VO"] = {
202000,
},
["Mains corrompues"] = {
202001,
},
["Kit d’araignées"] = {
202008,
202009,
202010,
},
["Cosmetic - Holy Wards"] = {
202014,
202015,
},
["Prédateur"] = {
202021,
260257,
421693,
422137,
430664,
449864,
},
["Grand bocal d’araignées"] = {
202027,
},
["Send Event & Cancel Aura"] = {
202029,
},
["Compétence en pêche"] = {
202030,
456078,
1258847,
1258989,
1269417,
1290196,
},
["Dent de sabre"] = {
202031,
391722,
},
["Blessures sanguinolentes"] = {
202032,
1265044,
},
["Poussée d’adrénaline"] = {
202033,
273607,
297863,
470680,
1255888,
1257090,
},
["Points de vie à 10%"] = {
202035,
},
["Conversation de lancement du scénario des salles des Valeureux"] = {
202036,
},
["Destruction du tome"] = {
202038,
295970,
},
["Les lames d’effroi"] = {
202040,
202049,
202182,
202183,
224571,
224582,
},
["Protecteur de la meute"] = {
202043,
378986,
378987,
395336,
400202,
400204,
},
["Invocation d’un prêtre messager"] = {
202051,
226409,
226412,
},
["Cosmetic - Holy Precast and Holy Flash Cast"] = {
202053,
},
["Bénédiction des Murlocs"] = {
202056,
},
["Soutien d’Élune"] = {
202060,
273609,
393991,
},
["Arme d’os"] = {
202061,
255265,
},
["Vents algides"] = {
202062,
235224,
},
["Destruction du portail de la Légion"] = {
202064,
221472,
224094,
224095,
224096,
233170,
243550,
},
["Bénédiction des chardofeuilles"] = {
202067,
},
["Armure d’os"] = {
202068,
218992,
320657,
322743,
329366,
345044,
1305701,
1305761,
},
["Gestation d’œufs"] = {
202069,
},
["Lacérations profondes"] = {
202070,
},
["Frappe osseuse"] = {
202071,
208139,
},
["Tibia"] = {
202072,
208140,
},
["Mutilation enragée"] = {
202076,
202085,
236025,
236026,
},
["Barrage d’eaux stagnantes"] = {
202088,
202098,
},
["Druide de Lorlathil"] = {
202091,
},
["Déguisement 02"] = {
202096,
},
["Lâche le poisson"] = {
202099,
},
["Lancer d’os"] = {
202104,
221314,
260136,
267672,
370598,
372226,
372955,
1229728,
1229729,
},
["Microbreuvage"] = {
202107,
},
["Invocation de Faol à Tirisfal"] = {
202109,
202112,
},
["Déchirure gangrenée"] = {
202111,
202114,
202610,
203186,
203189,
203202,
203217,
203661,
205131,
216950,
219061,
219269,
251203,
},
["Mephistos 1"] = {
202116,
},
["Mephistos 2"] = {
202117,
},
["Mephistos 3"] = {
202118,
},
["Bastillax 4"] = {
202119,
},
["Charge de nuage hypnotique"] = {
202121,
},
["Lie chaude"] = {
202126,
202127,
202274,
410346,
410364,
},
["Séparation de l’âme"] = {
202128,
202177,
337667,
337668,
337670,
337671,
337672,
337673,
337674,
337675,
337676,
},
["Drog de déguisement"] = {
202129,
},
["Mouche vorace"] = {
202130,
202132,
},
["Pêche à la mouche vorace"] = {
202131,
},
["Métamorphose effroyable"] = {
202135,
220841,
},
["Sigil de silence"] = {
202137,
204490,
207682,
208709,
320417,
389809,
},
["Sigil de chaînes"] = {
202138,
204834,
204843,
207665,
208673,
208674,
389807,
1214200,
1223592,
1223599,
1223621,
1223624,
1223637,
1223639,
1240890,
1240891,
1240897,
1240900,
1241210,
1245529,
},
["Sigil de supplice"] = {
202140,
207684,
207685,
208714,
389813,
1223443,
1223451,
1223452,
1225303,
},
["Fonte de glaçons"] = {
202141,
},
["Trigger: Mal'kess Killed"] = {
202144,
},
["Empty Energy [DNT]"] = {
202146,
205270,
205283,
247142,
347774,
},
["Grâce des Sacrenuit"] = {
202148,
},
["Doug Test - Frontal Cone AOE Blizzard"] = {
202150,
},
["Invocation : de Brandolf au jarl"] = {
202151,
},
["Conversation suite à la défaite de Hymdall"] = {
202152,
},
["Voix d’Odyn - intro du terrain de chasse"] = {
202153,
},
["Remplir de gangrène"] = {
202154,
},
["Corrosif"] = {
202158,
},
["Odyn VO - Fenryr & Hymdall Defeated"] = {
202159,
},
["Prévention du mal"] = {
202162,
},
["Marche bondissante"] = {
202163,
202164,
},
["Victoire imminente"] = {
202166,
202168,
283429,
296920,
458055,
1217880,
1235382,
},
["Tout feu tout flamme"] = {
202169,
215478,
371875,
372450,
1257343,
1257348,
1257349,
1257350,
1271320,
},
["Legion Invasion (Small) Criteria Spell"] = {
202170,
},
["Cancel Legion Invasion (Small) Criteria Spell"] = {
202172,
},
["Fléau de Goliath"] = {
202173,
202323,
},
["Reset Invasion Quests (Small)"] = {
202176,
},
["Fendoir de l’apocalypse"] = {
202179,
},
["Kill Credit: Toryl Found"] = {
202186,
},
["Lance brise-géant"] = {
202187,
202189,
202190,
202191,
202194,
202201,
202259,
203117,
},
["Totem de résonance"] = {
202188,
202192,
262417,
262419,
},
["Méditation guidée"] = {
202200,
202248,
},
["Invocation d’un basilic par le chasseur"] = {
202203,
},
["Bombardement effroyable"] = {
202210,
202211,
202215,
},
["Cosmetic - Purple Cat Mark State (5.00)"] = {
202212,
},
["Players Cast VO Spell"] = {
202213,
},
["Ciel"] = {
202216,
207069,
280528,
281433,
},
["Frappe de mandibule"] = {
202217,
221380,
258222,
450718,
},
["Kill Credit: Toryl Found (Threat List)"] = {
202219,
},
["Transformation de Toryl"] = {
202221,
202865,
},
["Griffes entravantes"] = {
202226,
},
["Kill Credit: Toryl Found (Aura Threat List)"] = {
202234,
},
["Escargot de course recherché"] = {
202241,
},
["Morsure empoisonnée"] = {
202245,
316927,
367652,
368155,
},
["Conversation - Returned With Artifact"] = {
202250,
},
["Vivifié"] = {
202251,
},
["Courroux du tueur de géants"] = {
202258,
},
["Dague dimensionnelle"] = {
202260,
},
["Traînée de poussière d’étoile"] = {
202263,
},
["Gelée poisseuse"] = {
202266,
},
["Souffle d’incendie"] = {
202272,
},
["Holy Wrath <NYI>"] = {
202275,
},
["Suppression de l’aura de Calder"] = {
202276,
},
["Traînée de feux follets"] = {
202279,
},
["Invocation d’Eynar"] = {
202281,
202549,
},
["Suppression de l’aura d’Eynar"] = {
202282,
},
["Conversation - Revil Intro"] = {
202283,
},
["Chope d’hydromel"] = {
202284,
202285,
202287,
202298,
},
["Bâton de maître brasseur dégainé - technique passive"] = {
202286,
},
["Regain de fureur"] = {
202288,
202289,
},
["Plumes tranchantes"] = {
202302,
},
["Massacre rampant"] = {
202306,
202309,
227585,
},
["Prisonnier de la Légion"] = {
202308,
235305,
247174,
},
["Hyper Zap-o-matique Ultime Mod. III"] = {
202310,
},
["Destruction de bouclier"] = {
202312,
},
["Plume gelée"] = {
202313,
},
["Ferveur du combat"] = {
202316,
316045,
1243871,
1246780,
1295735,
},
["Maléfice éreintant"] = {
202318,
},
["Réanimation des morts"] = {
202319,
202326,
202330,
202333,
202413,
227659,
228620,
},
["Téléportation : domaine des prêtres"] = {
202324,
},
["Amusement de Milhouse"] = {
202329,
},
["Larry Test"] = {
202334,
202336,
235545,
},
["Double tonneau"] = {
202335,
202346,
},
["Aiguillons enfouis"] = {
202337,
},
["Seigneur des étoiles"] = {
202345,
279709,
},
["Flamboiement stellaire"] = {
202347,
212463,
366653,
1223418,
1223420,
},
["Recherches culinaires : jarret dégraissé"] = {
202349,
},
["Natures Balance - NYI"] = {
202356,
},
["Tourment cristallin"] = {
202358,
},
["Communion astrale"] = {
202359,
400636,
450598,
450599,
},
["Bénédiction des anciens"] = {
202360,
206492,
206498,
352105,
352106,
352107,
},
["Tombe peu profonde"] = {
202363,
},
["Annuler la Bénédiction d’Odyn"] = {
202366,
225585,
},
["Coup de pied surpuissant du buffle"] = {
202370,
202372,
227996,
361618,
397248,
397249,
397250,
},
["Invocation de voleurs"] = {
202373,
202374,
202375,
202376,
202377,
202378,
202379,
202380,
},
["Invocation de mages"] = {
202381,
202382,
202383,
},
["Face cachée de la lune"] = {
202384,
213062,
213063,
227688,
227689,
227690,
227691,
227692,
234668,
239306,
239307,
},
["Je suis Sheilun, le bâton des brumes"] = {
202385,
},
["Lueur du Crépuscule"] = {
202386,
310741,
},
["Feu du croisé"] = {
202390,
},
["Destruction des menottes"] = {
202391,
},
["Boost 2.0 - Teleport Into Dungeon"] = {
202392,
},
["Inspiration de Brandolf"] = {
202393,
},
["Recherches culinaires : œuf de sauvagine"] = {
202395,
},
["Recherches culinaires : grandes côtes de gibier"] = {
202396,
},
["Recherches culinaires : steak d’ours charnu"] = {
202397,
},
["Recherches culinaires : sang tellurique"] = {
202398,
},
["Recherches culinaires : talang maudit"] = {
202399,
},
["Recherches culinaires : perche moussebranchie"] = {
202400,
},
["Recherches culinaires : saumon de Haut-Roc"] = {
202401,
},
["Recherches culinaires : raie-tempête"] = {
202402,
},
["Recherches culinaires : koï runécaille"] = {
202403,
},
["Recherches culinaires : barracuda noir"] = {
202404,
},
["Recherches culinaires : morceau de bacon"] = {
202405,
},
["Aller au récif du Déclin"] = {
202407,
},
["Remède au thé"] = {
202415,
},
["Formation de l’ordre"] = {
202418,
},
["Guerrier d’Elune"] = {
202425,
},
["Poignard solaire"] = {
202426,
},
["Mod Scale 150%"] = {
202427,
},
["Neutralisation de la magie"] = {
202428,
353502,
353503,
},
["De Katarine à Brandolf"] = {
202429,
},
["Équilibre naturel"] = {
202430,
279649,
279652,
},
["Manger du pop-corn"] = {
202432,
},
["Faux des étoiles"] = {
202433,
},
["Obtention de Sheilun, bâton des brumes"] = {
202435,
202436,
202437,
202438,
},
["Lien sashj’tar"] = {
202450,
},
["Lien sashj’tar détruit"] = {
202452,
},
["Splash FX"] = {
202456,
},
["Formation d’ordre de prêtre"] = {
202457,
},
["De Fjolrik à Brandolf"] = {
202459,
},
["Bonne fortune"] = {
202460,
202468,
216913,
216915,
},
["Tranchants maudits"] = {
202463,
},
["Brûlures de feu solaire"] = {
202466,
},
["Laith Spawn Effect"] = {
202467,
},
["Criteria - Complete Criteria Dummy"] = {
202469,
},
["Téléportation de Solsten"] = {
202471,
202479,
},
["Atteint de la rage"] = {
202476,
204581,
204582,
256085,
},
["Mascarade"] = {
202477,
211086,
211135,
213213,
230370,
232767,
232951,
232967,
232968,
},
["Vol vers Uldum"] = {
202478,
},
["Vol vers le désert"] = {
202481,
},
["Limon caustique"] = {
202483,
202485,
202487,
358048,
358050,
358052,
},
["Balise de télémancie"] = {
202488,
202489,
202581,
222981,
223069,
223077,
230914,
230915,
230916,
298713,
},
["Manger le cadavre"] = {
202490,
265474,
},
["Téléportation : après la formation de l’ordre"] = {
202491,
},
["Guérison ancestrale"] = {
202495,
},
["Revil convaincu"] = {
202502,
204809,
},
["Revil vaincu"] = {
202503,
202504,
204810,
204811,
},
["Danse-lames"] = {
202507,
},
["La moisson"] = {
202509,
202511,
391760,
},
["Invocation de Nomi"] = {
202510,
},
["Invocation de scarabée suintant"] = {
202513,
202526,
},
["Soif du destin"] = {
202514,
},
["Congédier"] = {
202515,
},
["Frappe de la fortune"] = {
202521,
},
["Pistolero"] = {
202522,
},
["Brise rafraîchissante"] = {
202523,
353508,
353509,
353557,
},
["Porte-destin"] = {
202524,
265162,
},
["Frappes de la fortune"] = {
202530,
},
["Carapace fantomatique"] = {
202533,
202534,
202536,
},
["Ordre formé"] = {
202537,
},
["Championne : Vanessa VanCleef"] = {
202538,
},
["Toryl Random Lines Trigger"] = {
202546,
},
["Toryl - évènement lignes aléatoires"] = {
202547,
},
["Application de bandage"] = {
202550,
261622,
},
["Drain sashj’tar"] = {
202551,
},
["Carte au trésor"] = {
202554,
277457,
277460,
277506,
277513,
286788,
286792,
286793,
286794,
286795,
286796,
286797,
286798,
286830,
291150,
},
["Communion avec la Nature"] = {
202556,
},
["Crédit des eaux sombres"] = {
202558,
},
["Un plat qui se mange froid"] = {
202560,
},
["Jusqu’au bout"] = {
202561,
279996,
},
["Apparition de cadavre"] = {
202564,
202565,
},
["Vision perçante"] = {
202568,
411745,
420845,
421141,
},
["Vengeance : Revanche"] = {
202573,
},
["Vengeance : Dur au mal"] = {
202574,
},
["Dôme de brume"] = {
202577,
205655,
},
["Consommation de breuvage de marche-sous-l’eau"] = {
202578,
},
["Recherches culinaires : aiguillettes de maquereau séché"] = {
202580,
},
["Transport de la proue de Forgalash"] = {
202582,
},
["Invocation : proue de Forgalash"] = {
202584,
},
["Armure en écailles de dragon"] = {
202589,
},
["Mortel combo"] = {
202593,
262029,
262144,
339386,
401308,
401309,
},
["Charger le cristal"] = {
202594,
},
["Téléportation : Hub"] = {
202605,
232241,
},
["Ames tourmentées"] = {
202606,
202607,
202608,
202609,
214744,
216695,
},
["Ether énergique"] = {
202611,
},
["Pouvoir titanesque"] = {
202612,
},
["Schémas : Modules de Reeves"] = {
202616,
},
["[DND]Boost 2.0 - Target Dummy NPC Pointer"] = {
202617,
},
["Second Sight: Conversation"] = {
202620,
},
["Cage du geôlier"] = {
202621,
},
["Into The Heavens - Abandon"] = {
202629,
202632,
},
["Into the Heavens  - Abandon"] = {
202630,
},
["Effrayé !"] = {
202637,
},
["Invocation d’Ohn’ahra"] = {
202640,
},
["Credit - Karazhan Portal"] = {
202641,
},
["Oculeth Talking Head 08"] = {
202643,
},
["Téléportation au Trône de glace"] = {
202645,
205923,
236244,
},
["Prototype Pump-Action Bandage Gun - Heal Effect"] = {
202647,
},
["Prototype Pump-Action Bandage Gun - Version 1"] = {
202649,
},
["Prototype Pump-Action Bandage Gun - Version 2"] = {
202651,
},
["Baiser de vampire"] = {
202652,
202676,
202766,
215206,
},
["Calibrage d’arme à feu"] = {
202653,
202655,
},
["Prototype Pump-Action Bandage Gun - Version 3"] = {
202657,
},
["Essaim de sang"] = {
202659,
202785,
202944,
202947,
203364,
},
["Téléportation : ruines d’Elune’eth"] = {
202664,
},
["Malédiction des lames d’effroi"] = {
202665,
202668,
202669,
208245,
214862,
},
["Conversion du dieu du Vide"] = {
202678,
},
["Tête de l’hydre"] = {
202680,
202681,
},
["Résolution des héros"] = {
202685,
419265,
},
["Prototype de fusil à pompe lance-bandages - couverture"] = {
202686,
},
["Récupération ténébreuse"] = {
202691,
},
["Aura de fusil lance-bandages"] = {
202692,
},
["Invocation du cerf-volant de Tak-Tak (scénario TO)"] = {
202693,
},
["Invocation de cherche-sort"] = {
202696,
},
["Feu d’artifice vert"] = {
202697,
},
["Spell Seeker Dummy Aura"] = {
202699,
},
["Feu d’artifice rouge"] = {
202700,
},
["Feu d’artifice bleu"] = {
202701,
},
["Feu d’artifice violet"] = {
202702,
},
["Consécration profanée"] = {
202703,
202704,
239008,
239010,
},
["Destin des Lames-d’effroi"] = {
202710,
202732,
},
["Chance des Lames-d’effroi"] = {
202712,
202730,
},
["Kill Credit: \"A Desperate Journey\" Final Escort"] = {
202720,
},
["Etat luminescent"] = {
202722,
204258,
},
["Katarine's Trigger"] = {
202723,
},
["Fjolrik's Trigger"] = {
202724,
},
["Stokalfr's Trigger"] = {
202725,
},
["Pourriture et flétrissement"] = {
202727,
343713,
},
["Mort en sursis"] = {
202731,
212610,
},
["Offre impossible à refuser"] = {
202734,
202735,
279946,
},
["Poche d’air visqueuse"] = {
202736,
},
["Bénédiction d’Elune"] = {
202737,
},
["Bénédiction d’An’she"] = {
202739,
445200,
445206,
},
["Spell Seeker Dummy Aura 2"] = {
202741,
},
["Aller en Pandarie en cerf-volant"] = {
202742,
224985,
},
["Robustesse maudite"] = {
202744,
202745,
},
["Tactique de survie"] = {
202746,
202748,
},
["Barre de sorts du Drain sombre du dieu du Vide."] = {
202749,
204919,
},
["Rocheplume"] = {
202750,
},
["Teach Taxi Path to Hunter Lodge"] = {
202752,
},
["Lame secrète"] = {
202753,
202754,
},
["Attribution de la barre de sorts de prêtre"] = {
202756,
},
["Spell Seeker Dummy Aura 3"] = {
202759,
},
["Spell Seeker Dummy Aura 4"] = {
202760,
},
["Flétrissure de banshee"] = {
202761,
202762,
357595,
358090,
358126,
358135,
359180,
},
["Cri de Stokalfr"] = {
202764,
},
["Demi-lune"] = {
202768,
274282,
373255,
},
["Temps variable"] = {
202769,
202776,
},
["Fureur d’Élune"] = {
202770,
281871,
365640,
373269,
394111,
},
["Pleine lune"] = {
202771,
274283,
373258,
1283447,
1283448,
1327569,
},
["Frappes-ténèbres"] = {
202778,
202784,
202801,
228186,
228188,
228189,
},
["Essence de la princesse de sang"] = {
202779,
202781,
202810,
232617,
},
["Invocation de cible de rayon laser"] = {
202780,
},
["Compétences d’armure"] = {
202782,
366522,
},
["Compétences d’armes"] = {
202783,
352372,
},
["Harnais à basilic"] = {
202786,
},
["Annulation de Nouvelle lune"] = {
202787,
274295,
373256,
},
["Annulation de Demi-lune"] = {
202788,
274297,
373259,
},
["Annulation de Pleine lune"] = {
202789,
},
["Frappes bondissantes"] = {
202790,
390772,
},
["Effet de charge de Frappes bondissantes"] = {
202794,
},
["Princesse de sang - Contrôle mental"] = {
202798,
},
["Coffrebrouf"] = {
202806,
},
["Tripelix parle"] = {
202807,
202884,
203301,
203302,
},
["Vitalité primordiale"] = {
202808,
202812,
},
["Ouko Doukacque"] = {
202811,
202813,
},
["Récupération intense"] = {
202814,
},
["Agent : Lilian Voss"] = {
202815,
},
["Libération de têtards"] = {
202816,
},
["Cupidité"] = {
202820,
202822,
202823,
202824,
206356,
220050,
284940,
284943,
},
["Elite périodique de portail"] = {
202827,
},
["Summon Tak-Tak's Kite (FROM Scenario)"] = {
202828,
},
["Intro du scénario d’Apocalypse"] = {
202830,
},
["Aller jusqu’à la tortue en cerf-volant"] = {
202831,
},
["Ombres profondes"] = {
202832,
228668,
},
["Peut lancer un sort rituel"] = {
202835,
204544,
},
["Vivacité de velours"] = {
202836,
202838,
},
["Souffle de Stellagosa"] = {
202840,
202841,
202845,
},
["Innervation rapide"] = {
202842,
202890,
},
["Sang pour sang"] = {
202846,
233411,
356450,
356456,
},
["Impulsion de drake du Néant"] = {
202847,
},
["Tromblon"] = {
202848,
202895,
202897,
},
["Prototype de pisto-bottes"] = {
202851,
},
["Bandage en soie tissée"] = {
202853,
202855,
202857,
},
["Bande en soie tissée"] = {
202854,
202856,
202858,
},
["Invocation de démon inférieur"] = {
202860,
224475,
233304,
},
["Gangrebrûle"] = {
202861,
},
["Désespérance"] = {
202863,
202866,
},
["Hiver soudain"] = {
202864,
},
["Xavius Intro Conversation"] = {
202867,
},
["Invocation de ragéclat"] = {
202868,
204769,
},
["Afflux tellurique"] = {
202874,
202879,
},
["Evènement rituel de prêtre"] = {
202881,
},
["Boss 1 Death Conversation"] = {
202882,
},
["Boss 2 Death Conversation"] = {
202883,
},
["Parler le démoniaque"] = {
202885,
},
["Rempart de Brise-tempête"] = {
202889,
202891,
},
["Yang's Test Spell 01"] = {
202892,
},
["Bénédiction d’Uriah"] = {
202898,
202899,
},
["Soutien de Navarrogg"] = {
202904,
202905,
},
["Aubaine de la fortune"] = {
202907,
},
["Purification crin-de-rive"] = {
202908,
202909,
},
["Colère d’Elune"] = {
202911,
202912,
202916,
202917,
},
["Mortier gangrené"] = {
202913,
202920,
229595,
229597,
254400,
},
["Rase Sourd-Ding"] = {
202921,
},
["Lancer la conversation"] = {
202923,
202938,
323934,
325198,
325199,
325200,
334052,
349551,
1265905,
},
["Pré-incantation de Xavius"] = {
202924,
},
["Atténué"] = {
202925,
202981,
},
["AI Cast - Player Cast - Shaving Lowping"] = {
202926,
},
["Déflagration gangrenée aléatoire"] = {
202927,
},
["Copie le schéma"] = {
202929,
},
["AI Cast - Player Cast - Copy Head"] = {
202930,
},
["Conversation : braconniers 01"] = {
202931,
},
["Porter un harpon sashj’tar"] = {
202932,
},
["World Generic NPC Area Trigger - Player-Triggered - General Trigger 1 to Self - 120s Personal C/D"] = {
202935,
},
["Invocation de démons"] = {
202936,
224480,
241364,
308310,
332732,
},
["Folie de la lune"] = {
202937,
},
["Conversation : braconniers 02"] = {
202939,
},
["La lune et les étoiles"] = {
202940,
202941,
233750,
233756,
234084,
},
["Puissance de l’étoile"] = {
202942,
},
["Donner un ragéclat"] = {
202943,
},
["Kill Credit: Priest Promoted"] = {
202945,
},
["Ils sont Légion : explosion gangrenée de stabilisateur"] = {
202948,
},
["Invocation de démon"] = {
202949,
209986,
210077,
224482,
406758,
406760,
463942,
465780,
465781,
},
["Ils sont Légion : explosion gangrenée de moissonneur d’âmes"] = {
202951,
},
["Fell Emerge FX"] = {
202952,
},
["Invocation d’un esclave murloc"] = {
202954,
219344,
221398,
},
["Invocation de garde-courroux"] = {
202967,
},
["Souffle contaminé"] = {
202968,
202977,
202978,
204163,
},
["Bombe de force"] = {
202974,
202975,
},
["Invocation de langue-de-wyrm"] = {
202979,
202983,
202984,
205772,
205819,
205823,
205824,
205825,
},
["Gemme non raffinée"] = {
202980,
203005,
242152,
},
["Emprise sur la vie de Faol"] = {
202982,
},
["Conversation : braconniers 03"] = {
202985,
},
["Conversation : braconniers 04"] = {
202986,
},
["Conversation : braconniers 05"] = {
202987,
},
["Conversation : braconniers 06"] = {
202988,
},
["Invocation de mo’arg"] = {
202989,
202994,
},
["Conversation : braconniers 07"] = {
202990,
},
["Conversation : braconniers 08"] = {
202991,
},
["Leurre de lancer d’hippogriffe"] = {
202992,
},
["Cosmetic - Chains v2 (Left Hand --> Right Foot)"] = {
202993,
},
["Puissance de Goldrinn"] = {
202996,
394046,
},
["Eradication arcanique"] = {
202998,
210025,
},
["BlizzCon 15: Eye Beam for Gary"] = {
202999,
},
["Croc de Goldrinn"] = {
203001,
394047,
},
["Esprit de Goldrinn"] = {
203002,
204628,
},
["Invocation d’hippogriffe"] = {
203004,
279480,
},
["Chute de débris 01"] = {
203006,
},
["Monde de ténèbres"] = {
203007,
},
["Sauvetage de têtard"] = {
203008,
203009,
},
["Boost 2.0 - SendEvent - Spawn Wave 2"] = {
203010,
},
["Division arcanique"] = {
203011,
210026,
},
["Boost 2.0 - SendEvent - Spawn Wave 3"] = {
203012,
},
["Boost 2.0 - SendEvent - Spawn Wave 4"] = {
203013,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 2 - Start Conversation"] = {
203015,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 3 - Start Conversation"] = {
203016,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 4 - Start Conversation"] = {
203017,
},
["Toucher de la lune"] = {
203018,
213672,
},
["Scion du ciel nocturne"] = {
203019,
},
["Création de diablotins"] = {
203020,
},
["Tir de baliste sashj’tar"] = {
203021,
},
["Blade Dancer Spawn (B)"] = {
203022,
},
["Gemmes non raffinées"] = {
203023,
},
["Souffle corrompu"] = {
203028,
204767,
228564,
228565,
228566,
232418,
},
["Libération de Margrave"] = {
203030,
},
["Annulation de l’incantation du siège 1 personnalisé"] = {
203031,
},
["Conduite personnalisée de véhicule"] = {
203032,
},
["Invocation d’un hippogriffe de monte"] = {
203034,
},
["Cadavre vrykul"] = {
203038,
203058,
},
["Téléportation de la terre"] = {
203039,
},
["Boost 2.0 - Imp Spawn Point Effect"] = {
203042,
},
["De Stokalfr à Brandolf"] = {
203043,
},
["Sol contaminé"] = {
203044,
203045,
203078,
203537,
204377,
204476,
221803,
221804,
},
["Placement de tourelle"] = {
203046,
203183,
203184,
203185,
203187,
203188,
},
["Ping Slaves for Escape"] = {
203047,
},
["Traits de l’ombre"] = {
203049,
},
["Destruction de fragments"] = {
203051,
},
["Camelote"] = {
203053,
1223513,
},
["Piège archéologique - Tauren de Haut-Roc"] = {
203082,
238528,
},
["Marque d’Ysondre"] = {
203083,
203102,
},
["Marque d’Emeriss"] = {
203084,
203125,
224625,
},
["Marque de Taerar"] = {
203085,
203121,
224627,
},
["Marque de Léthon"] = {
203086,
203124,
224626,
},
["Détonation de force"] = {
203087,
},
["Boost 2.0 - General Aura"] = {
203089,
},
["Tir expansif"] = {
203092,
},
["Disparition des tourelles personnelles"] = {
203093,
},
["Invocation d’esprit de Tauren courroucé"] = {
203094,
},
["Piège archéologique – Bien-nés"] = {
203098,
238530,
},
["Invocation d’esprit de Bien-né en colère"] = {
203099,
},
["Piège archéologique – Démoniaque"] = {
203100,
238531,
},
["Invocation de collecteur langue-de-wyrm"] = {
203101,
},
["Rayon vers la pierre d’invocation"] = {
203103,
},
["Lancer une fiole"] = {
203104,
211994,
292446,
306959,
},
["Rayon inférieur de poste tellurique"] = {
203106,
},
["Enchaînement cristallin"] = {
203107,
},
["Déchirure de l’Ombre"] = {
203108,
203109,
228252,
430177,
},
["Torpeur cauchemardesque"] = {
203110,
210034,
},
["Apparition de chef"] = {
203111,
},
["Frappe du Crépuscule"] = {
203112,
},
["Larry Test Polymorph Morag Brute"] = {
203113,
281383,
},
["Tourbillon du Crépuscule"] = {
203114,
203115,
},
["Traumatisme sanglant"] = {
203116,
},
["Fil du Crépuscule"] = {
203118,
203119,
},
["Cible majeure"] = {
203120,
260912,
},
["Disparition de chef"] = {
203122,
},
["Convo Aggro Line"] = {
203127,
},
["Maîtrise de la précision"] = {
203129,
203132,
},
["Tir à l’aveugle"] = {
203133,
203135,
466544,
466545,
466546,
469369,
1221299,
1225930,
},
["Convo Ability Callout 01"] = {
203134,
},
["Convo MC 01"] = {
203136,
},
["Convo MC 02"] = {
203137,
},
["Convo Death"] = {
203138,
},
["Faille siphon"] = {
203146,
},
["Mana instable"] = {
203148,
203439,
220871,
220872,
220875,
227502,
},
["Instincts animaux"] = {
203149,
204315,
232646,
},
["Promesse d’allégeance"] = {
203156,
203240,
},
["Rayon de cristal"] = {
203158,
},
["Destruction du conduit"] = {
203159,
1239141,
},
["Gaine de cristal"] = {
203162,
},
["Lâcher les gangroptères"] = {
203163,
},
["Fixé !"] = {
203164,
},
["Invocation de chasseurs de démons"] = {
203165,
203167,
203169,
203170,
},
["Chaîne mortelle"] = {
203173,
203174,
203203,
},
["Capitulation"] = {
203175,
396071,
},
["Déflagration accélérée"] = {
203176,
},
["Lourdes répercussions"] = {
203177,
},
["Cancel/Complete Scene - Margrave's Release"] = {
203181,
},
["Aura de canalisation de tourelle"] = {
203193,
},
["Triple enchaînement"] = {
203195,
},
["Balayages furieux"] = {
203197,
203199,
},
["Trait d’Eau-froide"] = {
203200,
},
["Saignement"] = {
203204,
},
["Maître des étendues sauvages"] = {
203205,
},
["Vision du portail"] = {
203211,
203220,
203221,
203222,
203223,
},
["Appâter et échanger"] = {
203213,
203214,
457034,
},
["Siphon du Vide"] = {
203215,
203246,
206815,
215322,
1227310,
1237153,
1261763,
},
["Cosmetic - Earth Channel (ReadyUnarmed w/World effects)"] = {
203216,
},
["Dans une prison de glace"] = {
203218,
},
["S’évader"] = {
203219,
},
["Blessure récente"] = {
203224,
},
["Peau de dragon"] = {
203225,
},
["Intolérance"] = {
203227,
},
["Lumière du guetteur"] = {
203229,
},
["Géants bondissants"] = {
203230,
},
["Reflect Generates Rage Proc Trigger"] = {
203231,
},
["Meute de chasse"] = {
203235,
},
["Récolte de la viande"] = {
203236,
},
["Enraged Darkshard Spawn Visual"] = {
203237,
},
["Serres cruelles"] = {
203242,
},
["Bouillon d’onze heures"] = {
203251,
},
["Éclats de temps"] = {
203254,
},
["Transport d’œuf"] = {
203255,
},
["Bouclier géant"] = {
203257,
},
["Conversation - Dreadlord Fight"] = {
203262,
203265,
203417,
203420,
203421,
203422,
203424,
203444,
203446,
203488,
204489,
205514,
},
["Accélérant"] = {
203275,
203277,
203278,
453282,
453283,
},
["Pyrokinésie"] = {
203283,
},
["Canon lance-flammes"] = {
203284,
203285,
246976,
290872,
290873,
302849,
302850,
390343,
390344,
},
["On Accept: Testing the Waters"] = {
203287,
},
["Camera Shake - Small"] = {
203288,
203289,
203746,
},
["Libérer les bébés basilics"] = {
203293,
},
["Large entaille"] = {
203294,
204052,
263583,
},
["Impact de tir au harpon"] = {
203299,
},
["Griffes rasoirs"] = {
203303,
203304,
222790,
},
["Invocation de chaloupe de Jandvik"] = {
203305,
},
["Infested Breath - Grid Test Trigger"] = {
203307,
},
["Bourbie attrape un poisson"] = {
203308,
203309,
},
["Invocation de virmen vorace"] = {
203310,
},
["Attraper une plante frétillante"] = {
203311,
},
["Gardien de Tombelune"] = {
203314,
},
["Flammes de justice"] = {
203316,
209785,
},
["Apparition de culture - pouf"] = {
203322,
},
["Choc de gourdin"] = {
203323,
275882,
},
["Déchaîner"] = {
203333,
342826,
344391,
1225692,
},
["Croissance et provocation 1"] = {
203334,
},
["Glace diamant"] = {
203340,
},
["Attraper une plante sauteuse"] = {
203344,
},
["Bateau de Jandvik - fin d’entrée dans la bande"] = {
203345,
},
["Interaction leurre manafiel"] = {
203347,
},
["Rugissement exaspérant"] = {
203348,
},
["Aura de combat A l’assaut !"] = {
203349,
},
["Supprimer l’aura : A l’assaut !"] = {
203350,
},
["Control Panel FX"] = {
203351,
},
["Appel d’ombreflammes"] = {
203352,
203353,
},
["Blocage de portail"] = {
203358,
},
["Marque du Gardien"] = {
203363,
203390,
},
["Fange infectieuse"] = {
203366,
},
["Invocation d’un ver"] = {
203367,
265478,
327905,
377839,
395984,
1227198,
},
["Invocation de la matrone Maléficiae"] = {
203369,
},
["Détection d’aura"] = {
203370,
},
["Arbre de fortune"] = {
203371,
},
["Expulsion des ombres"] = {
203373,
205412,
223641,
223643,
243618,
317359,
},
["Sujet : Emmarel Ombregarde"] = {
203376,
},
["Retour sur la terre ferme"] = {
203379,
},
["Well of Souls FX"] = {
203380,
},
["Chen tient un tonneau"] = {
203383,
},
["Image d’ombre"] = {
203384,
203385,
203514,
217208,
217209,
217468,
226085,
226089,
310662,
310762,
},
["Chen tient un bâton"] = {
203386,
},
["Invocation d’assistant"] = {
203387,
203391,
203426,
203431,
203432,
203434,
203435,
},
["Activer le sceau"] = {
203389,
},
["Résine réactive"] = {
203399,
203406,
203407,
409785,
410063,
410065,
468146,
468152,
},
["Lancer d’arbre"] = {
203400,
1276505,
},
["Double dose"] = {
203412,
203414,
203486,
260402,
273007,
273009,
473370,
},
["Fureur de l’aigle"] = {
203413,
203415,
214848,
},
["Cosmetic - Fel Meteor (KMS)"] = {
203425,
},
["Mama Brune d’Orage"] = {
203427,
},
["Bière-chimiste Jung"] = {
203428,
},
["Ponshu"] = {
203430,
},
["Labyrinthes"] = {
203433,
203599,
},
["Etranglement de Meryl"] = {
203440,
},
["Drog fort"] = {
203441,
203575,
},
["Lait de mammouth"] = {
203443,
},
["Maintien de portail"] = {
203448,
},
["Création de déguisement"] = {
203449,
},
["Décharge énergisée"] = {
203450,
},
["Drog bleu"] = {
203451,
},
["Écorce fortifiée"] = {
203453,
203454,
},
["Congealed Blood Trigger"] = {
203456,
},
["Dissipation de marque"] = {
203458,
203461,
471499,
},
["Volonté infernale"] = {
203463,
},
["Spell Seeker Portal Area Trigger Summon"] = {
203464,
},
["Poursuite sans fin"] = {
203467,
},
["Repli imperceptible"] = {
203468,
354489,
354610,
},
["Congealed Blood Destruct Trigger"] = {
203469,
},
["Congealed Blood Destruct Effect"] = {
203471,
},
["Invocation d’un compagnon de beuverie"] = {
203472,
},
["Summon Portal Bunny"] = {
203473,
},
["Meldir"] = {
203474,
},
["Clé récupérée"] = {
203475,
},
["Ash'alah Kill Credit"] = {
203476,
},
["Invocation de Tyrande"] = {
203477,
},
["Invocation de la clé"] = {
203481,
},
["Mission Control FX"] = {
203483,
},
["Drog allégé"] = {
203491,
},
["Renforcement de géant des mers"] = {
203492,
},
["Kill Credit: Primal Payback"] = {
203496,
},
["Invocation de jeune araignée"] = {
203499,
217622,
221381,
239946,
},
["Pichet de drog"] = {
203501,
},
["Ping Communication Orb"] = {
203502,
203503,
},
["Invocation d’Aegira"] = {
203504,
},
["Échange d’impact"] = {
203506,
},
["Breuvage des tempêtes aigre"] = {
203507,
},
["Breuvage des tempêtes lavasse"] = {
203508,
},
["Breuvage des tempêtes flamboyant"] = {
203510,
},
["Rodéo de fruits"] = {
203511,
},
["Protections démoniaques"] = {
203513,
278386,
320381,
320382,
1227146,
1227161,
1277736,
},
["Goûter le breuvage des tempêtes flamboyant"] = {
203517,
},
["Goûter le breuvage des tempêtes lavasse"] = {
203521,
},
["Goûter le breuvage des tempêtes aigre"] = {
203522,
},
["Fureur de Neltharion"] = {
203524,
203526,
214872,
1223268,
1223269,
},
["Réutiliser Conversion de jouet"] = {
203531,
203532,
},
["Bling-bling de glace noire"] = {
203533,
},
["Générateur d’arc-en-ciel"] = {
203534,
219585,
1280276,
},
["Sphère du Cauchemar"] = {
203540,
},
["Explosion des Arcanes furieuse"] = {
203542,
},
["Champions : invocation de véhicule (chasseur Survie)"] = {
203544,
},
["Champions : invocation de véhicule (chaman)"] = {
203547,
},
["Choc de rivière"] = {
203548,
203549,
},
["Furie aveugle"] = {
203550,
},
["Combativité"] = {
203551,
203650,
},
["Cœur de l’essaim"] = {
203552,
203561,
203635,
203636,
203647,
204545,
364152,
364155,
},
["Croissance focalisée"] = {
203553,
203554,
347621,
351236,
},
["Lames du démon"] = {
203555,
203796,
290272,
},
["Maître du glaive"] = {
203556,
213405,
389763,
},
["Croc aiguisé"] = {
203566,
},
["Écailles du Gardeterre"] = {
203567,
203568,
},
["Cosmetic - Frosty Circle (Small)"] = {
203570,
},
["Disparition du focalisateur de mana"] = {
203572,
},
["Pommes empoisonnées"] = {
203573,
},
["Écailles de dragon"] = {
203576,
203581,
},
["Mon monstre bien-aimé"] = {
203577,
},
["Champions : invocation de véhicule (air corne-céleste)"] = {
203598,
},
["Immolation explosive"] = {
203603,
203609,
},
["Credit - Speak to Meryl"] = {
203604,
},
["Escrime"] = {
203605,
},
["Conversation - Formation Intro"] = {
203606,
204503,
},
["Cosmetic - Fel Explosion"] = {
203612,
240894,
},
["Bulles de Reeves"] = {
203614,
},
["Ombreflamme incendiaire"] = {
203615,
},
["Invocation de dame S’theno"] = {
203616,
},
["Immolation par l’ombreflamme"] = {
203617,
},
["Énergie chaotique"] = {
203618,
203619,
203622,
205048,
205049,
205050,
214829,
214831,
234107,
236482,
236551,
239339,
239340,
324989,
324990,
324991,
324998,
},
["Enchaînement expert"] = {
203621,
},
["Printemps précoce"] = {
203624,
},
["Explosion de scorie d’ombre"] = {
203625,
203626,
},
["Shaman Puzzle Level 01 Complete"] = {
203627,
},
["Shaman Puzzle Level 02 Complete"] = {
203628,
},
["Shaman Puzzle Level 03 Complete"] = {
203629,
},
["Shaman Puzzle Level 04 Complete"] = {
203630,
},
["Shaman Puzzle Level 05 Complete"] = {
203631,
},
["Serviteur : Dame S’theno"] = {
203633,
203663,
},
["Cri de raptor"] = {
203638,
203640,
},
["Arcanes"] = {
203642,
219834,
226028,
226029,
226030,
1239154,
},
["Chevalière noble en élémentium"] = {
203657,
},
["Champions : invocation de véhicule (guerrier)"] = {
203658,
},
["Start Interrogation Scene"] = {
203660,
},
["Attirer un Sacrenuit"] = {
203662,
},
["Charpie"] = {
203666,
215920,
},
["Floraison cauchemardesque"] = {
203667,
203672,
203686,
203687,
203690,
205278,
205945,
207681,
211497,
220938,
225699,
},
["En avant, Tout-Doux"] = {
203669,
218955,
},
["Force explosive"] = {
203670,
333791,
333792,
},
["Coup de gourdin"] = {
203671,
},
["Sculpte-enfer"] = {
203673,
},
["Scène de Sénégos"] = {
203674,
214276,
},
["Transport"] = {
203675,
235063,
235102,
236301,
241271,
245565,
245573,
259729,
279678,
295038,
317297,
337456,
339364,
350813,
356711,
365923,
365939,
365946,
384289,
384300,
384307,
384308,
384309,
397463,
397464,
397465,
397470,
397471,
397491,
415805,
429733,
429969,
431393,
431396,
437303,
438477,
443076,
1243086,
},
["Invocation du seigneur de bataille Gaardoun"] = {
203676,
203721,
},
["Renforcement de gangrefeu"] = {
203682,
},
["Touché par le gangrefeu"] = {
203683,
},
["Cosmetic - Shine Bright"] = {
203692,
},
["Lancer de bloc de pierre"] = {
203694,
203695,
},
["Etat de pattes d’ours"] = {
203696,
},
["Pacte d’amitié"] = {
203703,
203705,
336657,
},
["Rupture de mana"] = {
203704,
206645,
206711,
206748,
206749,
},
["Etat de corne"] = {
203708,
},
["Don du fauve"] = {
203709,
1262034,
},
["Vers l’infini et au-dessus"] = {
203710,
},
["Homme-fusée"] = {
203711,
},
["Level 01 Victory"] = {
203714,
},
["Level 02 Victory"] = {
203715,
},
["Level 03 Victory"] = {
203716,
},
["Level 04 Victory"] = {
203717,
},
["Level 05 Victory"] = {
203718,
},
["Pointes démoniaques"] = {
203720,
203819,
321028,
391159,
},
["Domaine de chasseur"] = {
203722,
},
["Invocation d’un guerrier cendrelangue"] = {
203725,
203726,
},
["Invocation du roi-singe"] = {
203730,
217304,
},
["Descente du maître"] = {
203732,
203734,
},
["Ascension du maître"] = {
203733,
203735,
},
["Cracher dans la boisson"] = {
203739,
},
["Bénédiction d’Aviana"] = {
203740,
203741,
},
["Anneau d’émeraude"] = {
203743,
203744,
},
["Maîtrise : Gangresang"] = {
203747,
321299,
},
["Ailes coupées"] = {
203748,
215094,
350748,
},
["Prime du chasseur"] = {
203749,
},
["Dissipation d’illusions"] = {
203750,
203887,
217756,
230392,
},
["Excellent trappeur"] = {
203751,
},
["Ruse du chasseur"] = {
203752,
},
["Déviation de lame"] = {
203753,
207709,
247253,
247254,
260066,
},
["Règles d’engagement"] = {
203754,
265895,
265896,
265898,
},
["Aspect du seigneur du ciel"] = {
203755,
203927,
},
["Dans le dos"] = {
203756,
},
["Morsure de l’aigle"] = {
203757,
},
["Percer à jour"] = {
203759,
391521,
391565,
},
["Détecteur"] = {
203761,
230368,
248705,
276675,
298085,
307007,
309748,
333670,
339781,
351410,
442041,
},
["Annuler l’incantation de pilotage du bateau de Jandvik"] = {
203763,
},
["Piloter le bateau de Jandvik"] = {
203764,
},
["Appel de l’esprit profané"] = {
203766,
207573,
},
["Esprit profané"] = {
203768,
203772,
},
["Lianes souillées"] = {
203770,
},
["Éruption souillée"] = {
203771,
},
["Kill Credit: Attack and Assail"] = {
203773,
},
["Premier vengeur"] = {
203776,
327225,
},
["Ejection du passager du canon de Jandvik"] = {
203781,
},
["Regarde"] = {
203790,
203802,
203803,
203804,
205274,
220442,
255985,
255986,
},
["Dernier défenseur"] = {
203791,
},
["Marqueur de Griffe-Serre"] = {
203807,
},
["Pennon honorable"] = {
203808,
203812,
203814,
},
["Corruption du Rêve"] = {
203809,
204008,
204009,
204010,
204245,
205528,
},
["Somnolent"] = {
203810,
206006,
427044,
},
["Un lapin tiré du chapeau"] = {
203811,
203818,
239529,
239540,
239560,
239561,
},
["Explosion corrompue"] = {
203817,
203827,
203828,
228053,
},
["Anneau éternel au diamant noir"] = {
203820,
},
["Yalia arrive"] = {
203821,
},
["Expulsion sylvestre"] = {
203822,
},
["Chrono Shard Spawn Visual"] = {
203823,
},
["Chapeau d’Akazamzarak"] = {
203826,
},
["Rien dans la manche"] = {
203830,
},
["Scission du temps"] = {
203833,
},
["Chrono Shard Pulse Visual"] = {
203835,
203878,
},
["Siphon d’esprit"] = {
203837,
203839,
203840,
203888,
205474,
224438,
319560,
319562,
319563,
319940,
1239739,
1239740,
1299316,
1299317,
},
["Despawn Dummy"] = {
203841,
},
["Pennon prestigieux"] = {
203843,
203846,
203849,
},
["Pennon d'élite"] = {
203844,
203847,
203850,
},
["Pennon d'estime"] = {
203845,
203848,
203852,
},
["Fléchetteur d’aventurier"] = {
203853,
},
["Ne faites jamais confiance à un mage"] = {
203857,
203863,
},
["Effort combiné"] = {
203860,
},
["Montgolfière pandarène"] = {
203866,
},
["Bénédiction de Shaohao"] = {
203870,
},
["Valtrois Talking Head 01"] = {
203873,
},
["Serviteur : Kayn Solfurie"] = {
203874,
},
["Serviteur : Altruis le Souffrant"] = {
203875,
},
["Téléportation : domaine des moines"] = {
203876,
},
["Invocation de montgolfière"] = {
203877,
},
["Décharge à étincelles"] = {
203879,
203880,
},
["Invocation d’éclat de temps"] = {
203881,
},
["Bannissement dans le temps"] = {
203882,
203883,
203922,
203941,
215627,
},
["Annuler la forme de félin"] = {
203885,
},
["Sens arcaniques"] = {
203886,
},
["Invocation d’un habitant de Jandvik 01"] = {
203889,
},
["Invocation d’un garde des Entrailles"] = {
203892,
},
["Lacération latérale"] = {
203898,
294335,
},
["Summon Jandvik Citizen 02"] = {
203899,
},
["Summon Jandvik Citizen 03"] = {
203900,
},
["Summon Jandvik Citizen 04"] = {
203901,
},
["Summon Jandvik Citizen 05"] = {
203902,
},
["Summon Jandvik Citizen 06"] = {
203903,
},
["Summon Jandvik Citizen 07"] = {
203904,
},
["Summon Jandvik Citizen 08"] = {
203905,
},
["Summon Jandvik Citizen 09"] = {
203906,
},
["Summon Jandvik Citizen 10"] = {
203907,
},
["Invocation d’un habitant de Jandvik - maître"] = {
203908,
},
["Heaume et bouclier"] = {
203910,
},
["Téléportation dans l’arène"] = {
203911,
},
["Prototype F"] = {
203912,
383668,
},
["Prototype D"] = {
203913,
},
["Banni dans le temps"] = {
203914,
},
["Thar She Blows Marker"] = {
203915,
},
["Talonclaw Debuff Driver"] = {
203919,
},
["Passer au scénario Armes"] = {
203920,
203921,
},
["Absorption de pouvoir"] = {
203925,
210093,
210105,
210453,
210467,
210485,
210489,
210499,
210502,
},
["Sort d’apparition de lentille"] = {
203926,
},
["Tourner"] = {
203928,
},
["Invocation d’un guerrier de Jandvik 01"] = {
203929,
},
["Invocation d’un guerrier de Jandvik 02"] = {
203930,
},
["Invocation d’un guerrier de Jandvik 03"] = {
203931,
},
["Invocation d’un guerrier de Jandvik 04"] = {
203932,
},
["Invocation d’un guerrier de Jandvik 05"] = {
203933,
},
["Invocation du maître des guerriers de Jandvik"] = {
203934,
},
["Summon Jandvik Warrior 06"] = {
203936,
},
["Summon Jandvik Warrior 07"] = {
203937,
},
["Summon Jandvik Warrior 08"] = {
203938,
},
["Summon Jandvik Warrior 09"] = {
203939,
},
["Summon Jandvik Warrior 10"] = {
203940,
},
["Complètement soigné"] = {
203942,
203943,
},
["Annulation de déguisement"] = {
203944,
},
["Aura d’esprit"] = {
203950,
267881,
},
["Ronces"] = {
203953,
203958,
213709,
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
["Entaille briseterre"] = {
203956,
278720,
},
["Cachette à la vue de tous"] = {
203959,
},
["Valtrois Talking Head 02"] = {
203960,
},
["Gardien galactique"] = {
203964,
213708,
},
["Lien de cauchemar"] = {
203966,
203969,
},
["Allumer le bûcher de Throndyr"] = {
203967,
},
["Piétiner sauvagement"] = {
203968,
203971,
},
["Custom AI"] = {
203970,
208726,
208740,
211407,
211492,
},
["Valtrois Talking Head 03"] = {
203973,
},
["Gardien de la terre"] = {
203974,
203975,
},
["Annuler la forme de voyage"] = {
203979,
255543,
287120,
},
["Fragments d’âme"] = {
203981,
210788,
1245577,
1245584,
},
["Voir Thisalee"] = {
203984,
},
["Téléportation depuis le vaisseau de la Légion"] = {
203985,
},
["Téléportation vers le vaisseau de la Légion"] = {
203986,
217014,
},
["Abandon d’Appel de la Nature"] = {
203987,
},
["Poussière magique"] = {
203988,
},
["Disparition du portail de la bibliothèque"] = {
203990,
},
["Cosmetic Phase Aura"] = {
203991,
204519,
204535,
},
["Jet de cristaux sombréclats"] = {
203993,
},
["Ajouter le houblon"] = {
203994,
},
["Ajouter la consoude"] = {
203995,
},
["Bouquet final"] = {
203996,
232894,
269313,
269314,
269315,
1237180,
1247566,
1250477,
1269656,
1278213,
1281974,
1281975,
1286099,
},
["Breuvage des tempêtes parfait"] = {
203997,
},
["Sujet : Chen Brune d’Orage"] = {
203998,
},
["Lancer le sac"] = {
203999,
},
["HMC TEST - KURT"] = {
204000,
},
["Intro Conversation"] = {
204004,
206691,
206692,
206693,
206703,
206736,
207015,
207019,
207021,
207024,
207026,
207211,
207482,
208251,
208254,
208259,
208261,
208263,
208265,
208267,
208303,
208305,
208310,
208441,
208449,
208457,
208484,
208502,
208603,
208632,
208711,
208745,
208750,
208754,
208976,
209051,
209053,
209074,
209077,
209143,
209265,
209305,
209327,
209361,
209397,
209550,
209588,
209710,
209736,
209750,
209759,
209761,
209763,
209770,
209772,
209774,
209776,
209899,
209922,
210192,
210407,
210440,
210561,
210627,
210709,
210869,
211323,
211351,
211355,
211358,
211360,
211363,
211373,
211518,
211595,
211604,
211608,
211620,
211651,
211889,
212249,
212344,
212345,
212346,
212347,
212417,
212446,
213067,
213069,
213071,
213073,
213346,
213926,
213928,
214387,
214981,
214983,
215340,
215360,
215371,
215473,
215610,
215612,
215614,
215616,
215676,
215823,
215894,
215958,
215989,
216049,
216052,
216061,
216081,
216083,
216102,
216148,
216737,
217405,
217406,
217407,
217408,
217409,
217775,
217797,
218030,
218031,
218032,
218033,
218034,
218037,
218044,
218045,
218046,
218047,
218048,
218049,
218050,
218066,
218067,
218068,
218069,
218070,
218071,
218074,
218364,
218978,
218980,
218981,
218982,
218984,
218985,
219850,
220798,
220800,
220804,
220806,
220809,
220811,
220813,
220818,
220820,
220822,
220824,
220826,
220828,
220830,
220833,
220837,
220858,
220863,
220866,
221066,
221072,
221073,
221074,
221077,
227831,
227835,
227863,
228892,
229047,
229068,
229364,
229446,
229482,
229552,
229668,
229672,
229801,
229891,
229896,
229901,
230019,
230127,
230128,
230129,
230130,
230131,
230151,
230278,
230279,
230402,
230426,
230427,
230485,
230494,
230856,
230876,
230895,
230938,
231128,
231274,
231365,
231366,
231471,
231472,
231473,
231474,
231475,
231476,
231477,
231478,
231712,
231883,
232064,
232288,
232410,
232420,
242095,
245641,
245896,
247657,
247658,
247659,
247662,
247664,
247665,
251424,
251426,
251428,
251430,
251432,
251434,
251436,
251438,
251440,
253017,
263804,
263879,
263888,
264842,
266302,
267130,
267284,
267392,
267438,
267505,
268289,
269190,
269209,
269211,
270937,
270940,
270943,
270944,
270947,
270948,
271060,
271065,
271067,
271118,
271119,
271122,
271123,
271124,
271125,
271126,
271127,
271128,
271129,
271130,
271131,
271150,
271151,
271153,
271155,
271159,
271161,
272158,
272159,
272160,
272963,
272964,
272965,
272966,
272967,
273158,
273163,
273187,
273205,
273207,
273210,
273212,
273399,
273407,
273425,
273575,
273579,
273638,
273789,
273801,
273877,
273883,
273965,
274028,
274035,
274422,
274950,
274966,
275048,
275114,
275285,
275289,
275501,
275503,
275505,
275519,
275520,
275521,
275533,
275534,
275536,
275626,
275643,
276043,
276044,
276052,
276062,
276063,
276064,
276073,
276075,
276077,
276269,
276271,
276284,
276288,
276843,
276875,
276877,
277640,
281337,
281339,
281856,
281857,
305610,
305614,
306966,
306993,
306997,
318284,
324674,
324675,
324711,
324799,
326850,
327969,
327971,
328810,
329055,
329179,
329356,
329897,
330949,
331358,
331373,
331466,
331625,
332138,
332219,
332348,
332587,
333324,
333822,
335666,
336018,
},
["Outro Conversation"] = {
204007,
205008,
205068,
206694,
206695,
206696,
206708,
206752,
207016,
207020,
207022,
207023,
207027,
207213,
208252,
208256,
208260,
208262,
208264,
208266,
208268,
208304,
208306,
208318,
208442,
208450,
208458,
208485,
208503,
208604,
208633,
208712,
208747,
208751,
208975,
208977,
209052,
209054,
209075,
209078,
209144,
209266,
209306,
209328,
209398,
209551,
209589,
209711,
209738,
209751,
209760,
209762,
209766,
209771,
209773,
209775,
209777,
209900,
209924,
210193,
210408,
210442,
210564,
210629,
210710,
210870,
211324,
211352,
211356,
211359,
211361,
211365,
211374,
211597,
211606,
211609,
211622,
211652,
211909,
212239,
212348,
212349,
212350,
212351,
212419,
212447,
213068,
213070,
213072,
213074,
213927,
213929,
214389,
214982,
214984,
215341,
215361,
215372,
215474,
215611,
215613,
215615,
215617,
215677,
215831,
215897,
215959,
215990,
216051,
216053,
216063,
216084,
216104,
216147,
216742,
217418,
217419,
217420,
217422,
217423,
218038,
218039,
218040,
218041,
218042,
218043,
218051,
218053,
218054,
218055,
218056,
218057,
218058,
218059,
218060,
218061,
218062,
218063,
218064,
218065,
218970,
218971,
218972,
218973,
218974,
218975,
219851,
220797,
220801,
220805,
220808,
220810,
220812,
220815,
220819,
220821,
220823,
220825,
220827,
220829,
220832,
220834,
220838,
220859,
220864,
220867,
221108,
221109,
221110,
221111,
221112,
229049,
229070,
229365,
229483,
229669,
229673,
229883,
229892,
229897,
229910,
230020,
230132,
230133,
230134,
230135,
230136,
230157,
230281,
230282,
230409,
230429,
230430,
230486,
230495,
230857,
230879,
230897,
230939,
231369,
231370,
231480,
231481,
231482,
231483,
231484,
231485,
231486,
231714,
231887,
231888,
232065,
232289,
232411,
232422,
242096,
245643,
245897,
249021,
251017,
251425,
251427,
251429,
251431,
251433,
251435,
251437,
251439,
251441,
253016,
257081,
263805,
263880,
263890,
264843,
267131,
267285,
267393,
267439,
267506,
269189,
269210,
269212,
270941,
270942,
270945,
270946,
270950,
270951,
271061,
271064,
271066,
271152,
271154,
271156,
271158,
271160,
271162,
272161,
272162,
272163,
273160,
273165,
273188,
273206,
273208,
273211,
273213,
273400,
273410,
273426,
273576,
273580,
273639,
273793,
273802,
273966,
274029,
274037,
274423,
274953,
274967,
275088,
275115,
275286,
275290,
275627,
275645,
276270,
276273,
276285,
276287,
277642,
281347,
306967,
306994,
306999,
324712,
326852,
326861,
327538,
327970,
327972,
328811,
329057,
329180,
329357,
329899,
330950,
331361,
331374,
331467,
331626,
332139,
332220,
332349,
332589,
333823,
334426,
335667,
336019,
},
["Rugissements gutturaux"] = {
204012,
},
["Bénédiction de salut"] = {
204013,
204015,
},
["King Mrgl Mrgl Intro Convo"] = {
204014,
204671,
},
["Voir le poisson"] = {
204016,
},
["King Mrgl Mrgl Outro Convo"] = {
204017,
204678,
},
["Marteau béni"] = {
204019,
204301,
229976,
250711,
250712,
250713,
250714,
264086,
264089,
290490,
332894,
332895,
343031,
343032,
343035,
343036,
343039,
343044,
362914,
362915,
397660,
397661,
397662,
397663,
397664,
397665,
420091,
420092,
},
["Marque enflammée"] = {
204021,
204022,
207744,
207771,
209245,
209247,
320962,
343010,
},
["Jugement du croisé"] = {
204023,
343113,
419876,
},
["Summon Test Vehicle"] = {
204026,
},
["Invocation d’un élan"] = {
204027,
},
["Œil-bombe"] = {
204032,
204039,
204118,
204121,
204123,
},
["Véhicule de fermier : maintien"] = {
204033,
204047,
204049,
},
["Véhicule de fermier : invocation"] = {
204034,
204037,
},
["_JKL - push action set to player"] = {
204038,
},
["Flamme rémanente"] = {
204050,
},
["Terre consacrée"] = {
204054,
268918,
268923,
343095,
343096,
343097,
400643,
402254,
403724,
414554,
414555,
419277,
419280,
419281,
436980,
440126,
},
["Trigger Brandolf Comment"] = {
204055,
},
["Scintillement fantomatique"] = {
204063,
204064,
1270630,
},
["Renforcement de pointe spirituelle"] = {
204072,
},
["Protecteur vertueux"] = {
204074,
},
["Reward Chest FX"] = {
204076,
},
["Résistance finale"] = {
204077,
204079,
271411,
278804,
326329,
406984,
},
["Froid de la mort"] = {
204080,
204085,
233395,
},
["A la trace"] = {
204081,
},
["Dans le mille"] = {
204089,
204090,
256846,
},
["Renforcement de pierre d’âme"] = {
204091,
},
["Lié par l’ombre"] = {
204093,
269935,
273432,
},
["Ombres de Taerar"] = {
204100,
204109,
204110,
},
["Ping Galarthus et NB"] = {
204102,
},
["Balayage glorieux"] = {
204114,
},
["Explosifs attachés"] = {
204120,
},
["Torture de l’ombre"] = {
204125,
},
["Invocation d’un leurre"] = {
204126,
},
["Soins de tank de donjon"] = {
204127,
},
["aedm2"] = {
204128,
},
["Traqueur de la toundra"] = {
204132,
279941,
279942,
},
["Conversation - Thoradin Torture"] = {
204134,
},
["Cœur gelé"] = {
204135,
232520,
355759,
1292228,
1293880,
1293883,
},
["Apparition de larve"] = {
204137,
},
["Bouclier de mana surpuissant"] = {
204138,
},
["Chevalier templier"] = {
204139,
},
["Bouclier d’yeux"] = {
204140,
},
["Flamme bondissante"] = {
204142,
204144,
389213,
},
["Machine meurtrière"] = {
204143,
},
["Désactiver l’IA personnalisée"] = {
204145,
},
["Summon Reward Chest FX"] = {
204146,
},
["Bébé Winston"] = {
204148,
},
["Pas leste"] = {
204149,
},
["Égide de Lumière"] = {
204150,
204335,
215995,
216109,
227558,
237379,
237384,
241186,
243393,
243598,
244085,
248691,
248850,
353367,
358934,
},
["Invocation de Slifna"] = {
204152,
},
["Spotlight (Blue - World)"] = {
204158,
},
["Séquence glaçante"] = {
204160,
204165,
204167,
204199,
305392,
426666,
427272,
},
["Conversation d’intro"] = {
204161,
204168,
204173,
204177,
204670,
204673,
204675,
204997,
205010,
205529,
206322,
206324,
206325,
206437,
206501,
206511,
206518,
206521,
206522,
206582,
207031,
208787,
208810,
208933,
209995,
221125,
221644,
221712,
221716,
221717,
221850,
221852,
221854,
221870,
221879,
221888,
221892,
221894,
222107,
222263,
222496,
222698,
222700,
222708,
222718,
222721,
222723,
222729,
222732,
222736,
222739,
222742,
222745,
222750,
222753,
222757,
222765,
222817,
222940,
223072,
223073,
223139,
223293,
223319,
223349,
223367,
223680,
223859,
223877,
223879,
223881,
223883,
223888,
223890,
223906,
223909,
223950,
224493,
224644,
224645,
226485,
226488,
226490,
226981,
226985,
226986,
248569,
254319,
257080,
257082,
257083,
258268,
258894,
258934,
259118,
262386,
262565,
263000,
263491,
263530,
264043,
264182,
270245,
270253,
270255,
277368,
277370,
327537,
},
["Déploiement de leurre"] = {
204162,
},
["Conversation de fin"] = {
204164,
204169,
204174,
204183,
204672,
204674,
204676,
204998,
205530,
205861,
206321,
206326,
206327,
206438,
206502,
206512,
206520,
206523,
206524,
206584,
207032,
207486,
208756,
208788,
208812,
213347,
221650,
221851,
221853,
221855,
221871,
221880,
221889,
221893,
221895,
222264,
222498,
222699,
222704,
222710,
222720,
222722,
222724,
222731,
222734,
222737,
222740,
222743,
222747,
222751,
222756,
222758,
222768,
222821,
222941,
223074,
223075,
223140,
223294,
223320,
223351,
223368,
223502,
223681,
223860,
223878,
223880,
223882,
223885,
223889,
223891,
223907,
223910,
224494,
226487,
226983,
229089,
229474,
230321,
231223,
231479,
231743,
232035,
232334,
232622,
232969,
233142,
233145,
233826,
233890,
234117,
234120,
234466,
234468,
234469,
234474,
234485,
234487,
234605,
234699,
234709,
234962,
234964,
234983,
234984,
234992,
235001,
235067,
235094,
235146,
235148,
235184,
235238,
235282,
235291,
235441,
235482,
235547,
235594,
235633,
235635,
235637,
235644,
235670,
235672,
235718,
235772,
235867,
236081,
236087,
236088,
236089,
236093,
236094,
236095,
236101,
236102,
236103,
236104,
236105,
236260,
236268,
236271,
236332,
236534,
236579,
236581,
236760,
237225,
237335,
237557,
237695,
237701,
237718,
237878,
238249,
239027,
239029,
239035,
239067,
239333,
239348,
239802,
239840,
239842,
239845,
239849,
239851,
239854,
239858,
239862,
239865,
239867,
239870,
239873,
239890,
239895,
240283,
240321,
240408,
240491,
240589,
240613,
240616,
240618,
240620,
240715,
240723,
240757,
241031,
241038,
241052,
241053,
241071,
241074,
241079,
241085,
241127,
258895,
258937,
259119,
263493,
263531,
264044,
264183,
270247,
270254,
270256,
277369,
277371,
},
["Loup de guerre prestigieux"] = {
204166,
},
["Emporté"] = {
204171,
},
["Renforcement de Valtrois"] = {
204176,
204178,
},
["Nourrir Valtrois"] = {
204182,
204184,
},
["Etat de faim de Valtrois"] = {
204185,
},
["Provocation de leurre"] = {
204186,
},
["Protecteur sauvage"] = {
204190,
204205,
204358,
},
["Invocation d’une rune piège"] = {
204192,
227722,
229048,
},
["Purge du mal"] = {
204197,
204213,
451738,
451740,
1250218,
1307439,
1307452,
1307453,
1307454,
1320475,
},
["Démantèlement de baliste"] = {
204214,
},
["Ombres envahissantes"] = {
204215,
251031,
307312,
307314,
307316,
307317,
307318,
307319,
391235,
449332,
449335,
449685,
453869,
453870,
472568,
},
["Dans le dos !"] = {
204216,
},
["Marque des Coursevent"] = {
204219,
},
["Frénésie enragée"] = {
204222,
204223,
322930,
322931,
323640,
323641,
},
["Rage de Sargeras"] = {
204225,
207417,
257869,
},
["Lame ensanglantée"] = {
204227,
214967,
241093,
260401,
458753,
460499,
460500,
},
["Odeur de Naralex"] = {
204228,
},
["Activation de la porte"] = {
204229,
},
["Camp de Naralex"] = {
204230,
},
["Suivre la piste"] = {
204231,
204233,
204234,
315143,
},
["Invocation d’anguille rok’nash"] = {
204232,
},
["Œil tourmenteur"] = {
204243,
234428,
240548,
},
["Invocation d’anguille rok’nash (instantanée)"] = {
204244,
},
["Peur tourmenteuse"] = {
204246,
},
["Event - Spawn Portals"] = {
204249,
},
["Annulation de Suivre la piste"] = {
204250,
},
["Sommeil de débris"] = {
204253,
},
["Suppression des clones"] = {
204259,
345758,
},
["Force rayonnante"] = {
204263,
},
["L’œil rivé sur l’objectif : Absorption de pouvoir 02"] = {
204265,
},
["Maîtrise du vaudou"] = {
204268,
},
["Vaguelettes"] = {
204269,
204281,
},
["World - Send General Trigger 1 To Self - 120s - 50% fail - Spawn"] = {
204272,
233476,
233477,
233478,
233479,
},
["Acclamations des clones"] = {
204274,
},
["Arcanentaille"] = {
204275,
205200,
},
["Projecteur de bouclier"] = {
204278,
},
["Invocation de portails"] = {
204279,
},
["Canon Tesla"] = {
204280,
230372,
},
["Piège sombre"] = {
204282,
},
["Fragment brisé"] = {
204284,
},
["Bloqueur de ligne de vue"] = {
204289,
204291,
},
["Fragments cristallins"] = {
204292,
204306,
204509,
209696,
209958,
},
["Serpent Queen Spawn Conversation"] = {
204299,
},
["Chasseur de gros gibier"] = {
204308,
},
["Conversation - Tomb Intro"] = {
204318,
},
["Totem de réplique"] = {
204331,
208990,
208997,
},
["Coup de cabas"] = {
204334,
},
["Morsure déchaînée"] = {
204339,
},
["En-cas d’Har’kess"] = {
204340,
},
["Frostbolt (Sarah test missile)"] = {
204342,
},
["Bassin d’ombre"] = {
204345,
355137,
},
["Conversation: Valtrois and Leylines (\"Feeding Shal'Aran\")"] = {
204346,
},
["Conversation: Quest Accept (\"Feeding Shal'Aran\")"] = {
204347,
},
["Fourche d’éclairs"] = {
204349,
204350,
220085,
274027,
327865,
428331,
1296719,
1311754,
},
["Déflagration runique"] = {
204351,
469131,
},
["Loup-tonnerre"] = {
204352,
204354,
},
["Annuler les auras"] = {
204353,
292342,
292470,
456232,
},
["Objectif atteint"] = {
204355,
219295,
225461,
230336,
251307,
350493,
},
["Cosmetic - Big Shadow Explosion"] = {
204356,
},
["Cosmetic - Soulgorged"] = {
204360,
},
["Conversation - Tomb Corruption"] = {
204363,
},
["Conversation - Miniboss Emerges"] = {
204364,
},
["Chef du clan"] = {
204365,
},
["Les prisonniers de Pierre-Grise"] = {
204367,
204368,
207243,
207245,
},
["Cambriolage de Mord-Pierre"] = {
204369,
204370,
},
["Appel des scorpides"] = {
204371,
204372,
210080,
210172,
},
["Longe arcanique"] = {
204373,
204378,
204529,
204531,
211659,
214966,
214977,
470216,
},
["Le butin du lieur de pierre"] = {
204374,
204375,
},
["Queue de scorpide"] = {
204376,
209787,
209791,
441604,
441607,
},
["Fragments acides"] = {
204381,
214651,
214652,
214654,
214657,
214718,
},
["Communion avec les éléments"] = {
204385,
1263288,
},
["Affinité aquatique"] = {
204388,
},
["Feu et glace"] = {
204389,
204391,
247526,
382886,
},
["Lancer le houblon"] = {
204392,
},
["Cosmetic - Miniboss Reveal"] = {
204394,
},
["Maîtrise de la lave"] = {
204395,
236746,
},
["Invocation du bateau de Chen"] = {
204396,
},
["Téléportation : hydromellerie d’Aegira"] = {
204401,
},
["Tempêtes errantes"] = {
204403,
},
["Chen tient un sac"] = {
204404,
},
["Machinations gangrenées : vortex d’âme"] = {
204405,
227056,
},
["Lasso de foudre"] = {
204437,
305483,
305484,
305485,
371792,
},
["Aegira Talking Head 1"] = {
204438,
},
["Chen Talking Head 2"] = {
204439,
},
["Mouvement phasé"] = {
204441,
204442,
},
["Entaille foudroyante"] = {
204443,
204444,
},
["Bassin sacré"] = {
204445,
},
["Exosquelette chitineux"] = {
204448,
204975,
206947,
},
["Fureur de l’orage"] = {
204450,
255740,
382098,
396006,
449100,
},
["Portail d’Akazamzarak"] = {
204454,
},
["Lancer Le retour du champion"] = {
204458,
},
["Vulnérabilité de l’exosquelette"] = {
204459,
},
["Pourriture explosive"] = {
204463,
204470,
204777,
},
["Tir de gel pestifère"] = {
204464,
},
["Chapeau de safari (test)"] = {
204467,
},
["Vaporisation de peste"] = {
204469,
204478,
},
["Ténèbres glaçantes"] = {
204472,
204479,
},
["Interruption de l’invocateur"] = {
204474,
},
["Drain d’orbe"] = {
204487,
},
["Furie des vents embrumée"] = {
204495,
204496,
204505,
},
["Inclinaison"] = {
204510,
},
["Bouclier de cauchemar"] = {
204511,
},
["Volonté d’Azshara"] = {
204515,
},
["Epuisement d’âme"] = {
204517,
},
["Formation d’ordre de druide"] = {
204538,
},
["Regard de purgation"] = {
204539,
220640,
},
["Nature's Confluence 2"] = {
204541,
},
["Confluence de la Nature"] = {
204542,
},
["Attribution de la barre de sorts de druide"] = {
204543,
},
["Sujet : Mog’dorg le Ratatiné"] = {
204547,
},
["Sujet : le grand Akazamzarak"] = {
204570,
},
["Création d’une rune piège"] = {
204575,
},
["Harpon de Naga"] = {
204579,
204580,
204586,
204587,
},
["Trident naga empalé"] = {
204589,
},
["Éclats crépitants"] = {
204592,
204602,
204603,
204609,
204692,
217611,
},
["Hache vrykule empalée"] = {
204594,
},
["Conversation - Madness Conversation"] = {
204595,
},
["Ping Apothecary Curseheart"] = {
204600,
},
["Bouclier de Khadgar"] = {
204601,
},
["Fel Prison Summon Trigger"] = {
204606,
},
["Source de Poigne de la mort"] = {
204610,
},
["Ombre factice de Poigne de la mort"] = {
204612,
204615,
204620,
},
["Mort instantanée de Prison gangrenée"] = {
204618,
},
["Voltigeur"] = {
204624,
204626,
221171,
},
["Ping Captured Vrykul Aura"] = {
204634,
},
["Ping Captured Vrykul"] = {
204639,
},
["Rempart supérieur"] = {
204640,
},
["Embedded Artifact Visual on Corpse"] = {
204641,
},
["Terre électrique"] = {
204647,
},
["Rempart inférieur"] = {
204648,
375995,
375996,
1239002,
},
["Téméraire"] = {
204653,
458580,
458592,
},
["Equilibré"] = {
204654,
},
["Moisson sanglante"] = {
204659,
204660,
},
["Adieu au totem runique"] = {
204662,
},
["Vol de totem runique"] = {
204663,
},
["Suppression de vol de totem runique"] = {
204664,
},
["Naga Intro Convo"] = {
204679,
},
["Récupération de la nature"] = {
204680,
267277,
},
["Naga Outro Convo"] = {
204681,
},
["Murmure sombre"] = {
204683,
},
["Lancer Mission accomplie"] = {
204687,
},
["Imprégnation de feu"] = {
204690,
409175,
409185,
410671,
},
["Nuée de scorpides"] = {
204697,
204698,
},
["Invocation de Galarthus pour Micro"] = {
204699,
},
["Invocation de PNJ"] = {
204701,
210441,
210620,
212664,
217285,
316409,
339110,
340044,
},
["Crochet rouillé"] = {
204702,
},
["Bloc de glace 1,5"] = {
204704,
},
["Véhicule de guerrier : maintien"] = {
204705,
},
["Véhicule de champion : téléportation"] = {
204706,
211273,
},
["Vortex cyclonique"] = {
204713,
204851,
204854,
247049,
247051,
},
["Naine portant un sac"] = {
204716,
},
["Aéricole"] = {
204720,
},
["Dummy Ping"] = {
204721,
258849,
},
["Chitine volatile"] = {
204733,
210165,
},
["Flèche du phénix"] = {
204734,
204850,
247048,
},
["Chitine toxique"] = {
204742,
204744,
204748,
204751,
},
["Boss Reveal Scene: Arms Warrior"] = {
204743,
},
["Cancel/Complete Scene - Arms Warrior Boss Reveal"] = {
204746,
},
["Ride Vehicle (Cancel Shapeshift)"] = {
204749,
},
["Déploiement de la bannière de Jandvik"] = {
204753,
204803,
204804,
204805,
204806,
204807,
205732,
},
["Autoriser l’incantation Pourriture"] = {
204755,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune) var2"] = {
204758,
},
["Malédiction d’Elune"] = {
204764,
},
["Vague d’énergie"] = {
204766,
384686,
384687,
396671,
1237011,
1237725,
1246457,
},
["Récupération de la lame"] = {
204771,
206357,
206360,
},
["Maelstrom Fly In Intro Scene"] = {
204772,
},
["Retrait personnel"] = {
204776,
},
["A la dérive"] = {
204779,
},
["Aller au Maelström avec Mylra"] = {
204780,
210079,
},
["Abandon Quest - Warrior Order Formation"] = {
204781,
205548,
},
["Abandon Quest - Prot Warrior"] = {
204782,
204783,
},
["Abandon Quest - Fury Warrior"] = {
204784,
204785,
},
["Abandon Quest - Shadow Priest"] = {
204786,
204787,
},
["Abandon Quest - Survival Hunter"] = {
204788,
204789,
},
["Malédiction des brumes"] = {
204795,
204802,
},
["Summon Test Burd DNT"] = {
204812,
},
["Intro du scénario d’Ulthalesh"] = {
204816,
},
["Annulation de Fondu au noir"] = {
204818,
},
["Ulthalesh"] = {
204819,
},
["Ride Sea Giant Vehicle"] = {
204821,
},
["Reverse Cast Ride Sea Giant Vehicle"] = {
204823,
},
["Summon Sea Giant Vehicle"] = {
204824,
},
["Lancement : mission terminée"] = {
204826,
},
["Gelée gangrenée"] = {
204828,
204829,
204840,
209020,
209021,
209139,
236359,
},
["Etourdissement"] = {
204833,
206361,
211328,
220876,
},
["Invocation de Remulos"] = {
204836,
205654,
205709,
},
["Incantation IA"] = {
204838,
216206,
216219,
216222,
216405,
223321,
223450,
224157,
224358,
234122,
236735,
236736,
236738,
259573,
339418,
342225,
342343,
342567,
},
["Maelström tournoyant"] = {
204839,
205318,
},
["Amalgame gangrené"] = {
204845,
204846,
204847,
228665,
228666,
228667,
},
["Racines animées"] = {
204852,
},
["Téléportation vers Courbe-Rive"] = {
204855,
},
["Gelée surpuissante"] = {
204856,
},
["Portail de Ritssyn"] = {
204857,
231030,
},
["Invocation du portail de Ritssyn"] = {
204858,
},
["Invocation de Ritssyn"] = {
204860,
},
["Ping Risstyn - Exit Portal"] = {
204861,
},
["Rugissement maternel"] = {
204866,
204869,
204907,
204908,
},
["Activation de la protection des Arcanes"] = {
204867,
},
["Protection des Arcanes"] = {
204868,
204870,
204887,
216836,
240706,
},
["Périmètre du chaton-huant"] = {
204871,
211795,
},
["Peur du chaton-huant"] = {
204872,
},
["Peau gelée"] = {
204875,
},
["Invocation d’un lancebile"] = {
204882,
},
["Combiner les pages"] = {
204888,
},
["Visuel de protection des Arcanes"] = {
204889,
},
["Combiner les chapitres"] = {
204890,
},
["Cosmetic - Shadow Wall Flame"] = {
204891,
},
["Gros filon"] = {
204893,
204924,
204931,
},
["Transformation d’insectes"] = {
204894,
220976,
},
["Entaille d’âme"] = {
204895,
},
["Lame-de-mort apocalyptique"] = {
204897,
},
["Champions : invocation de véhicule (mineur)"] = {
204900,
},
["Déchirement de l’âme"] = {
204909,
217996,
330880,
},
["Jet de bile"] = {
204913,
},
["Punisseur divin"] = {
204914,
216762,
},
["Invocation d’un nécrotraqueur fétide"] = {
204915,
},
["Ping de ventouse cérébrale sashj’tar"] = {
204916,
},
["Piège de mine - Enorme veine de tellurium"] = {
204918,
},
["Bras vengeur"] = {
204920,
},
["Bénédiction du séraphin"] = {
204927,
205069,
210532,
213646,
225057,
225120,
248878,
290788,
290789,
},
["Venin du cobra"] = {
204928,
204937,
},
["La loi et l’ordre"] = {
204934,
},
["Furie arcanique"] = {
204935,
212004,
304180,
389686,
},
["Marque de l’effroi"] = {
204936,
257024,
257026,
265879,
265880,
},
["Invocation de Naralex"] = {
204938,
205869,
219470,
},
["Marque des maudits"] = {
204943,
204944,
},
["Vents funestes"] = {
204945,
214284,
335902,
335903,
335904,
384352,
466772,
469270,
},
["Aura de la Sylverêve"] = {
204949,
},
["Poussière de sommeil"] = {
204952,
204953,
204955,
204958,
},
["Invocation de bêtes d’ombre"] = {
204965,
204966,
},
["Morsure barbelée"] = {
204967,
},
["Barbelures hémorragiques"] = {
204968,
},
["Tir de canon de géant des mers"] = {
204977,
},
["Impact de tir de canon de géant des mers"] = {
204978,
},
["Juridiction"] = {
204979,
204980,
402971,
},
["Piège de mine - Important gisement de tellurium"] = {
204981,
},
["Cosmetic - Oozeling"] = {
204985,
},
["Frappe de glace"] = {
204989,
342240,
384357,
466467,
466469,
470194,
},
["Déverrouillage d’une cache sashj’tar."] = {
204992,
},
["Riche filon"] = {
204993,
204994,
},
["Piétinement brise-monde"] = {
205006,
205303,
},
["Cœur du Magma"] = {
205007,
378172,
378281,
378282,
378301,
378311,
},
["Piège de mine - Affleurement de tellurium"] = {
205009,
},
["Mourir en 3 secondes"] = {
205012,
},
["Téléportation : bois de la Pénombre"] = {
205013,
},
["Frappe contre le mur"] = {
205017,
},
["Infested Corruptor Visuals"] = {
205018,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["Familier arcanique"] = {
205022,
210126,
},
["Hiver solitaire"] = {
205024,
},
["A glacer le sang"] = {
205027,
205766,
},
["Toucher gelé"] = {
205030,
},
["Chargé à bloc"] = {
205032,
216933,
356910,
},
["Brûlure contrôlée"] = {
205033,
280450,
424719,
},
["Garde glaciale"] = {
205036,
1259223,
},
["Trombe arctique"] = {
205038,
},
["Erosion"] = {
205039,
210134,
210154,
215702,
},
["Pierre de portail de Dalaran"] = {
205040,
},
["Esprit contaminé"] = {
205043,
225943,
409472,
},
["Cosmetic Empowering Aura"] = {
205052,
},
["Noyau de destructeur de soufre"] = {
205053,
206528,
206529,
206530,
206531,
206532,
206533,
206534,
206535,
206536,
206537,
206538,
206539,
206540,
206541,
},
["Etat de la lumière"] = {
205056,
},
["Pouvoir caché"] = {
205057,
216864,
},
["Piège de mine - Noyau de destructeur de soufre"] = {
205060,
},
["Collerette de domination"] = {
205061,
},
["Échange de faction (Alliance)"] = {
205062,
},
["Échange de faction (Horde)"] = {
205063,
},
["Torrent du Vide"] = {
205065,
214860,
263165,
289577,
304969,
305036,
307863,
307866,
317581,
317582,
317583,
1214665,
1214714,
1215010,
1215786,
1270344,
},
["Propagation de la contamination"] = {
205070,
},
["Annulation du contrôle"] = {
205072,
},
["DW Weapon Equipped Passive"] = {
205075,
},
["2H Weapon Equipped Passive"] = {
205076,
},
["1H Weapon Equipped Passive"] = {
205077,
},
["Bouclier du courroux"] = {
205082,
},
["Terreur du Vide"] = {
205084,
},
["Cécité gangrenée"] = {
205097,
},
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Alliance"] = {
205098,
},
["Guérison d’ombre"] = {
205099,
205100,
207166,
},
["Down to Azsuna: Zone Title Client-Side Scene"] = {
205104,
},
["Tisselame"] = {
205106,
},
["Assaut vorace"] = {
205107,
205108,
},
["Essence drainée"] = {
205110,
444426,
1228086,
},
["Tourbillon destructeur"] = {
205115,
205116,
226386,
226389,
232208,
232211,
392561,
392563,
392565,
},
["Forme d’ombre"] = {
205128,
207424,
269320,
284439,
304909,
450009,
1219514,
1227459,
1251209,
},
["Invocation d’un guide de chasseur"] = {
205137,
},
["Piège d’herboriste - Vulpille florissante"] = {
205139,
},
["Main lourde d'Archavon"] = {
205144,
},
["Fermentation sinistre"] = {
205147,
243943,
},
["Entropie inversée"] = {
205148,
266030,
},
["Equiper de force"] = {
205152,
208779,
211764,
214715,
},
["Plaie-des-Elfes - attaque de bâtiment"] = {
205153,
},
["Matrice d’impression de méca-lien"] = {
205154,
209646,
},
["Green Slime Cosmetics"] = {
205156,
},
["Guetteur"] = {
205158,
205162,
},
["Cri inspirant"] = {
205163,
},
["Rayon de gangrèche"] = {
205166,
},
["TEST Sea Giant Cannon Scatter Shot"] = {
205167,
},
["TEST Sea Giant Cannon Scatter Shot Controller"] = {
205168,
},
["Marche personnalisée d’ettin"] = {
205174,
},
["Grappe de vulpilles"] = {
205177,
},
["Effigie de l’âme"] = {
205178,
205247,
205260,
205277,
},
["Singularité fantomatique"] = {
205179,
205246,
205276,
},
["Invocation de Regard-noir"] = {
205180,
334183,
387278,
},
["Down to Azsuna: Teleport at End of Client-Side Scene"] = {
205182,
},
["Brasier rugissant"] = {
205184,
372476,
372487,
372490,
429360,
1244310,
},
["Révolte"] = {
205186,
205197,
},
["Morsure de l’effroi"] = {
205196,
271971,
1213251,
1213884,
},
["Peine de mort"] = {
205201,
348619,
403607,
403608,
},
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Horde"] = {
205203,
},
["En route pour Azsuna : invocation de Khadgar sous forme de corbeau"] = {
205204,
},
["Down to Azsuna: Naga Invasion Client-Side Scene"] = {
205206,
},
["Froid du tombeau"] = {
205209,
},
["Secret Door Channel - Staellis Left"] = {
205210,
},
["Secret Door Channel - Lady V Mid"] = {
205211,
},
["Secret Door Channel - Lord E Right"] = {
205212,
},
["Globule surpuissant"] = {
205213,
},
["Missile de globule surpuissant"] = {
205214,
},
["Empowered Globule Missile 02"] = {
205215,
},
["Invocation de globule surpuissant"] = {
205216,
},
["Cristal de stase"] = {
205225,
205226,
205230,
205346,
},
["Briser le cristal"] = {
205227,
},
["Water Spout Spawn Aura"] = {
205229,
},
["Mort de gangrepeau gargantuesque"] = {
205241,
206588,
206590,
206591,
206592,
206593,
206594,
206595,
206596,
206597,
206598,
206599,
206600,
206601,
206602,
},
["Charge de profondeur à l’hydroglycérine"] = {
205244,
},
["TEST Sea Giant Charge"] = {
205249,
205262,
},
["Annulation de la barre de sorts du rituel"] = {
205263,
},
["Annulation d’incantation : Baril de poudre"] = {
205269,
},
["Boss 3 Defeated Convo"] = {
205271,
},
["Traînée de cendres"] = {
205273,
205290,
209122,
214083,
218001,
255937,
255941,
316993,
322723,
357856,
405345,
405350,
430476,
453868,
1249280,
1326683,
1326688,
1326721,
},
["Boss 4 Intro Convo"] = {
205275,
},
["Energize (Long, DNT)"] = {
205281,
},
["Energize (Short, DNT)"] = {
205282,
},
["Energize (+Energy, DNT)"] = {
205284,
},
["Piège de dépeçage - Gangrepeau gargantuesque"] = {
205285,
},
["Explosion de baril de poudre"] = {
205286,
206202,
},
["Chute amortie du ver"] = {
205288,
},
["Faveur des scorpides"] = {
205289,
},
["Haardgrim"] = {
205295,
},
["Alrik"] = {
205296,
},
["Flammes d’Azzinoth"] = {
205312,
},
["Lance gangrenée"] = {
205313,
205315,
206966,
233810,
233821,
},
["Black Rook Hold Sun Test"] = {
205314,
},
["Frappe du seigneur des Vents"] = {
205320,
205414,
214854,
222029,
392983,
395519,
395521,
},
["Set Health (Random 15%-55%)"] = {
205322,
244971,
},
["Échec du sort"] = {
205323,
},
["7.0 Artifacts - Druid"] = {
205324,
223830,
226769,
226780,
},
["Aura de gardien de Sylvanas"] = {
205325,
},
["Cri vivifiant"] = {
205326,
205327,
},
["Obscurité"] = {
205329,
205866,
205868,
205870,
206758,
222873,
222876,
223197,
223200,
223201,
223205,
285477,
364031,
443399,
443403,
443724,
444523,
448078,
449374,
449795,
1245391,
1245417,
1245500,
1265877,
},
["Ping Jale"] = {
205333,
},
["Vol vers la crique de l’Epave"] = {
205336,
},
["Gelée résineuse"] = {
205338,
},
["Piqûre de calmar de Hel"] = {
205339,
},
["Écaille du Gardeterre"] = {
205340,
208562,
208571,
},
["Embrasement de déflagration"] = {
205345,
},
["Phase Nixxer Tracking Flag"] = {
205349,
},
["Chasseur de démons"] = {
205356,
212611,
217311,
},
["Tir de bola"] = {
205365,
},
["Envol vers le pavillon du Traqueur"] = {
205366,
},
["Téléportation : bastion du Freux"] = {
205373,
426400,
},
["Téléportation : fourré Sombrecœur"] = {
205374,
},
["Pilote"] = {
205375,
288065,
375266,
385340,
},
["Téléportation : Œil d’Azshara"] = {
205376,
},
["Téléportation : salles des Valeureux"] = {
205377,
213529,
228931,
232624,
},
["Téléportation : repaire de Neltharion"] = {
205379,
},
["Summon Guardian - Luron"] = {
205381,
},
["Disparition de Luron"] = {
205382,
},
["Faux d’Elune"] = {
205387,
},
["Jarre sashj’tar flottante"] = {
205388,
},
["Luron - Assign Kill Credit"] = {
205389,
},
["Téléportation : catacombes de Suramar"] = {
205390,
},
["Téléportation : Gueule des âmes"] = {
205392,
},
["Téléportation : fort Pourpre"] = {
205394,
},
["Téléportation : caveau des Gardiennes"] = {
205395,
},
["Chaton cloné"] = {
205396,
},
["Téléportation : palais de Suramar"] = {
205397,
},
["Téléportation : Cauchemar d’émeraude"] = {
205399,
},
["Spearfishing Credit"] = {
205401,
},
["Luron - Aura d’invocation"] = {
205402,
},
["Pêche à la lance"] = {
205405,
},
["Don de Sheilun"] = {
205406,
214483,
214501,
214502,
399491,
399494,
399496,
399497,
399510,
},
["Conjonction majeure"] = {
205408,
},
["Instinct désespéré"] = {
205411,
205478,
358528,
},
["Chasseur - mêlée"] = {
205413,
},
["Aura de choc"] = {
205416,
},
["En construction"] = {
205419,
315336,
},
["Flèche gémissante"] = {
205421,
205425,
278019,
347609,
348055,
348056,
348064,
354831,
355589,
355596,
355839,
357616,
357617,
357618,
392058,
392060,
392061,
398388,
459805,
459806,
459808,
},
["Globe of Azeroth Visual"] = {
205422,
},
["Communion avec Helya"] = {
205424,
209587,
},
["Intro du scénario de la faux"] = {
205426,
},
["Flag Treasure Quests"] = {
205427,
},
["Bitestone Enclave Crystal - Assign Kill Credit"] = {
205428,
},
["Signe astrologique : crabe"] = {
205429,
},
["Stonedark Grotto Crystal - Assign Kill Credit"] = {
205430,
},
["Rockcrawler Chasm Crystal - Assign Kill Credit"] = {
205431,
},
["Greystone Enclave Crystal - Assign Kill Credit"] = {
205432,
},
["Mucksnout Den Crystal - Assign Kill Credit"] = {
205433,
},
["Tir marqué"] = {
205441,
},
["Chasseur - à distance"] = {
205442,
},
["Epées de guerre de vaillance"] = {
205443,
208578,
},
["Signe astrologique : loup"] = {
205445,
},
["Conversation - Kathra Fight"] = {
205450,
205451,
205452,
205453,
205454,
205455,
205456,
},
["Despawn Kitten Ping"] = {
205463,
},
["Pêche à la raie avec des roquettes"] = {
205466,
222262,
},
["Glaçons"] = {
205473,
1246832,
},
["ID"] = {
205477,
205535,
},
["Nathanos Talking Head: Step 2"] = {
205479,
},
["Nathanos Talking Head: Step 3"] = {
205480,
},
["Nathanos Talking Head: Step 4 Part 1"] = {
205481,
},
["Nathanos Talking Head: Step 5 Part 1"] = {
205482,
},
["Nathanos Talking Head: Step 5 Part 2"] = {
205483,
},
["Explosion stellaire"] = {
205486,
},
["Voir le cadavre de la Colère de Dargrul"] = {
205489,
},
["Play Hub Intro Finale Scene"] = {
205490,
},
["Owlcat King Escort Dummy 1"] = {
205494,
},
["Owlcat King Escort Dummy 2"] = {
205496,
},
["Owlcat King Escort Dummy 3"] = {
205498,
},
["Réapprendre les quêtes de dépeçage"] = {
205500,
280520,
},
["Réapprendre les quêtes d’herboristerie"] = {
205501,
280517,
},
["Réapprendre les quêtes d’alchimie"] = {
205502,
},
["Réapprendre les quêtes de forge"] = {
205503,
},
["Réapprendre les quêtes d’enchantement"] = {
205504,
},
["Réapprendre les quêtes d’ingénierie"] = {
205505,
},
["Owlcat King Escort Dummy 4"] = {
205506,
},
["Réapprendre les quêtes de calligraphie"] = {
205507,
},
["Réapprendre les quêtes de joaillerie"] = {
205508,
},
["Réapprendre les quêtes de travail du cuir"] = {
205509,
},
["Réapprendre les quêtes de couture"] = {
205510,
},
["Owlcat King Escort Dummy 5"] = {
205511,
},
["Décoction cautérisante"] = {
205516,
},
["Nathanos Talking Head: Step 4 Part 2"] = {
205519,
},
["Pansement de campagne"] = {
205522,
236262,
},
["1H Weapon Equipped Passive - Dagger"] = {
205524,
},
["Désigner pour mourir"] = {
205531,
205616,
205619,
356690,
356692,
356712,
1293340,
},
["Lumière dans le brouillard"] = {
205534,
},
["Renforcement du pilier du Maelström"] = {
205538,
},
["Abandon Quest - Marks"] = {
205540,
},
["Les grands chefs - Nettoyage"] = {
205542,
},
["Aura fantôme"] = {
205543,
205544,
329441,
},
["Fureur d’Odyn"] = {
205545,
205546,
205547,
214871,
227625,
228902,
385059,
385060,
385062,
1223155,
1223156,
},
["Invocation de Wyrmie Langkins"] = {
205550,
},
["Ejection coronaire"] = {
205554,
205556,
206464,
208276,
},
["Lorna Talking Head 01"] = {
205555,
},
["Lorna Talking Head 02"] = {
205557,
},
["Lorna Talking Head 03"] = {
205558,
},
["Lorna Talking Head 04"] = {
205559,
},
["Lorna Talking Head 05"] = {
205560,
},
["Lorna Talking Head 07"] = {
205561,
},
["Coronal Ejection Visual"] = {
205563,
},
["Lorna Talking Head 06"] = {
205564,
},
["Rogers Talking Head 01"] = {
205565,
},
["Rogers Talking Head 02"] = {
205566,
},
["Rogers Talking Head 03"] = {
205568,
},
["Rogers Talking Head 04"] = {
205569,
},
["Lorna Talking Head 08"] = {
205570,
},
["Lorna Talking Head 09"] = {
205571,
},
["Kill Credit: Return to Dalaran"] = {
205575,
},
["The Dead and the Damned - Abandon"] = {
205576,
205577,
},
["Look at me"] = {
205578,
},
["Frimer"] = {
205579,
426423,
426479,
449231,
},
["Stop looking at me"] = {
205583,
},
["Annule les améliorations de l’aspirante"] = {
205586,
},
["Appel des cauchemars"] = {
205588,
223117,
223120,
},
["Griffe-Serre"] = {
205589,
208601,
208602,
},
["Caster Revamp - Precast Animation Test - Shaman"] = {
205590,
},
["Maelstrom Pillar Empowerment FX"] = {
205591,
},
["Écho des Valkyras"] = {
205592,
205593,
},
["PH - No Charge CD During Battle Cry/Berserker Rage"] = {
205597,
205620,
},
["Coming Soon"] = {
205599,
205623,
205624,
},
["Lancer de grenade sous-marine"] = {
205600,
},
["Saut fulgurant"] = {
205601,
},
["Chaos fulgurant"] = {
205602,
207532,
211495,
},
["Inversion de la magie"] = {
205604,
},
["Survolté"] = {
205607,
294949,
},
["Spawn Aura - Wyrmy Tunkins"] = {
205608,
},
["Miasme"] = {
205611,
212238,
272540,
341357,
341457,
358624,
358633,
358634,
377582,
1276325,
1276326,
1276327,
1276329,
1276330,
1276676,
1290231,
1290232,
},
["Assombri"] = {
205612,
},
["Summon Sea Turtle Vehicle"] = {
205615,
},
["Ride Sea Turtle Vehicle"] = {
205617,
},
["Reverse Cast Ride Sea Turtle Vehicle"] = {
205618,
},
["TEST Throw Depth Charge"] = {
205622,
},
["Purification par les flammes"] = {
205625,
208770,
},
["Traque éternelle"] = {
205626,
208769,
1270898,
1270900,
1270901,
1271092,
},
["Pointes crantées"] = {
205627,
208790,
208796,
212881,
},
["Piétinement démoniaque"] = {
205629,
208645,
213491,
280744,
},
["Emprise d’Illidan"] = {
205630,
208175,
208618,
208813,
1233409,
1233417,
1233418,
1233579,
1233589,
},
["TEST Impact Depth Charge"] = {
205634,
},
["Lance-fusée d’assassin"] = {
205635,
},
["Enchaînement gangrâme"] = {
205646,
205811,
236543,
239352,
},
["Ejection gangrenée"] = {
205649,
},
["Passage du temps"] = {
205653,
206819,
206828,
208640,
},
["Manchettes aveuglantes de Toravon"] = {
205658,
205659,
},
["Éclat givre-ombre"] = {
205660,
208414,
341852,
},
["Elan sauvage"] = {
205673,
},
["Anomalie chronomatique"] = {
205674,
},
["Pyrogénie d’Alythess"] = {
205675,
205678,
},
["Grappe d’aethrils"] = {
205685,
},
["Grappe de songefeuilles"] = {
205686,
},
["Grappe de fjarnskaggl"] = {
205687,
},
["Grappe de roses lumétoile"] = {
205688,
},
["Bête féroce : Basilic"] = {
205691,
209967,
1218223,
},
["Bête féroce : Gorille"] = {
205694,
208548,
},
["Piège d’herboriste - Aethril florissant"] = {
205695,
},
["Signal du chargement du pilier et voie de la destruction"] = {
205696,
},
["Retarder l’escorte"] = {
205701,
},
["Réceptacle des âmes"] = {
205702,
1250602,
1265513,
},
["Placer la lampe luminescente"] = {
205703,
},
["Ombres hantées"] = {
205706,
},
["Orbe temporel"] = {
205707,
212874,
213000,
213001,
216030,
216032,
216033,
227217,
376329,
},
["Piège d’herboriste - Songefeuille florissante"] = {
205712,
},
["Piège d’herboriste - Fjarnskaggl florissant"] = {
205713,
},
["Piège d’herboriste - Rose lumétoile florissante"] = {
205714,
},
["Abandon : En route pour la Sylverêve"] = {
205717,
205722,
},
["Angus Brassetempête"] = {
205719,
},
["Rituel récurrent"] = {
205721,
214811,
},
["Soif écarlate"] = {
205723,
},
["Invocation d’artéfact contrefait"] = {
205724,
},
["PH - Can Attack During Aspect of the Turtle"] = {
205730,
},
["Apparition inconcevable"] = {
205739,
},
["Éruption rampante"] = {
205741,
208237,
208322,
341544,
341547,
341548,
342497,
342498,
342499,
},
["Égide de Morgalash"] = {
205742,
205776,
},
["Saut céleste du guerrier - Saut final"] = {
205744,
},
["« Messire de Groopy »"] = {
205751,
},
["Corde de puissance de Lethtendris"] = {
205753,
205756,
},
["Arcane Barrier Post Visual"] = {
205764,
},
["Aspect of the Turtle - Pacify Aura"] = {
205769,
},
["Fixation tourmenteuse"] = {
205770,
205771,
},
["Refroidissement du moule"] = {
205778,
},
["Fonte d’une barre de métal"] = {
205779,
},
["Détonation affligeante"] = {
205780,
205782,
205794,
},
["Création d’une barre de métal"] = {
205781,
},
["Élémentaire"] = {
205787,
223054,
},
["Notes de Kel’danath 09-10"] = {
205789,
},
["Player Choice - Clear"] = {
205793,
},
["Chaperon de dédain éternel"] = {
205797,
},
["Barre énergétique ultra-concentrée"] = {
205798,
},
["Placer les explosifs"] = {
205799,
},
["Oppresseur"] = {
205800,
},
["Piège de mine - Affleurement de gangreschiste"] = {
205802,
},
["Piège de mine - Énorme veine de gangreschiste"] = {
205804,
},
["Piège de mine - Important gisement de gangreschiste"] = {
205805,
},
["Larry Test Polymorph Keeper"] = {
205808,
},
["Transport de cargaison d’élémentium"] = {
205810,
},
["Saut céleste vers Haut-Roc"] = {
205813,
205814,
},
["Tracking Quest - Highmountain Teleport"] = {
205815,
},
["Cuissards en os de Cliquettripes"] = {
205816,
216140,
},
["Sylvanas Attack Conversation - Intro 01"] = {
205831,
},
["Sylvanas Attack Conversation - Outro 01"] = {
205832,
},
["Greymane Attack Conversation - Intro 01"] = {
205833,
},
["Greymane Attack Conversation - Outro 01"] = {
205834,
},
["Tame Beast (Mechanical) Visual"] = {
205835,
},
["Réparation de baliste"] = {
205836,
},
["Baliste réparée"] = {
205837,
},
["Baliste endommagée"] = {
205839,
},
["En taper cinq avec le bossu"] = {
205840,
},
["Ballista Spawn Effect"] = {
205841,
205845,
},
["Le Rêve"] = {
205843,
206000,
206001,
206243,
},
["Cast - Plant Explosives"] = {
205846,
},
["Mise à l’eau du cuirassé"] = {
205847,
205966,
},
["Cuirassé de l’Alliance"] = {
205860,
},
["TEST Ride Ballista"] = {
205864,
},
["TEST Ballista Vehicle Missile"] = {
205867,
},
["Invocation des clés du bastion du Freux"] = {
205873,
},
["Slam - Right Hand Aura"] = {
205879,
},
["Slam - Left Hand Aura"] = {
205882,
},
["TEST Flight Aura"] = {
205883,
},
["Déchargé"] = {
205886,
230013,
},
["TEST Missile"] = {
205887,
},
["TEST Missile IMPACT"] = {
205889,
},
["Croissance pestilentielle"] = {
205902,
205903,
205931,
},
["Toutes voiles dehors"] = {
205909,
},
["Clomp – grave"] = {
205911,
},
["Clomp – moyen"] = {
205914,
},
["Clomp – aigu"] = {
205915,
},
["Incantation d’invocations d’artéfact"] = {
205920,
},
["Canons tribord"] = {
205921,
},
["Tenue de Hardrogg"] = {
205925,
},
["Bien lustré"] = {
205929,
},
["Immunité de la Légion"] = {
205940,
},
["Marque de l’archidruide"] = {
205944,
},
["Exosquelette imprégné"] = {
205947,
},
["Bop – aigu"] = {
205949,
},
["Bop – moyen"] = {
205950,
},
["Bop – grave"] = {
205951,
},
["Canon véloce"] = {
205959,
206163,
},
["Air chaud"] = {
205960,
},
["Canons bâbord"] = {
205961,
},
["Libérer du gaz"] = {
205962,
},
["Tink – grave"] = {
205973,
},
["Tink – moyen"] = {
205974,
},
["Tink – aigu"] = {
205975,
},
["Cuirassé de la Horde"] = {
205977,
},
["Vente"] = {
205997,
},
["Apparition du personnage-joueur en train de rêver"] = {
206002,
},
["Simulacre de rêve"] = {
206005,
1241669,
1242507,
},
["Tenue de Clomprouf"] = {
206007,
},
["Non-réveil"] = {
206008,
},
["Tenue de Boprouf"] = {
206009,
},
["Tenue de Tinkrouf"] = {
206010,
},
["Cancel/Complete Scene - Druid Cheers"] = {
206018,
},
["A bord"] = {
206024,
},
["Hackathon Racing Prototype (Sarah)"] = {
206025,
},
["Invocation de Clochette"] = {
206026,
},
["Honorer la mémoire de Firmament"] = {
206028,
},
["Poing à poing"] = {
206029,
},
["Bateau détruit"] = {
206048,
209429,
},
["Coup d’arc"] = {
206051,
},
["Flèche perforante"] = {
206061,
},
["Equipée cauchemardesque"] = {
206068,
},
["Naviguer"] = {
206077,
206084,
},
["Larry Test Polymorph Nymph"] = {
206098,
},
["Réveil dans le Cauchemar"] = {
206101,
206103,
206109,
},
["Possession de Jeremy"] = {
206124,
},
["Puissance du prétendant"] = {
206150,
},
["Fardeau du prétendant"] = {
206151,
},
["Tambour moyen"] = {
206156,
},
["Livraison de pierre solide"] = {
206157,
206158,
},
["Marque de trahison"] = {
206181,
206188,
206191,
206196,
206270,
},
["Soulever"] = {
206182,
206183,
211421,
258992,
280646,
287718,
1311785,
},
["Téléportation au bureau du maître de poste"] = {
206185,
260816,
260819,
},
["TURTLE 02 Bomb Create Bomb Creature"] = {
206199,
},
["Lancer de baril de poudre"] = {
206200,
348499,
348500,
348501,
348502,
348705,
},
["TURTLE 06 Bomb Time Cast at Bunny"] = {
206203,
},
["Flammes en fusion"] = {
206204,
206219,
206554,
206555,
206561,
206611,
206616,
206621,
206622,
206624,
243503,
243527,
280263,
280264,
280265,
},
["Auto-explosion de baril de poudre"] = {
206205,
},
["Powder Keg Visual Aura"] = {
206208,
},
["Remove Powder Keg Aura"] = {
206217,
},
["Flammes en fusion surpuissantes"] = {
206220,
206581,
206586,
209191,
},
["Liens de corruption surpuissants"] = {
206221,
206366,
206367,
206370,
206384,
209029,
209086,
},
["Liens de corruption"] = {
206222,
206223,
206330,
206339,
206340,
206354,
206373,
206383,
206392,
206401,
206850,
209011,
211961,
211962,
353753,
353788,
353807,
353813,
354088,
},
["Entité du Puits de la nuit"] = {
206225,
206255,
},
["Œil de Gul’dan"] = {
206226,
207718,
209270,
209277,
209324,
209454,
209463,
209518,
211133,
272131,
272142,
340761,
340762,
340764,
342535,
342536,
342537,
1250197,
1250208,
1250265,
1276700,
},
["Champ d’arrêt du temps"] = {
206228,
211832,
},
["Retour à la tortue de mer"] = {
206240,
},
["Hypnophobie"] = {
206242,
},
["Incantation d’invocations de coffre"] = {
206244,
},
["Tribune Peste"] = {
206253,
},
["Encounter Bounds Aura (Intact Room)"] = {
206261,
},
["Archidruide"] = {
206300,
},
["Toogus Spawn Aura"] = {
206301,
},
["Toogus Vehicle Spawn Aura"] = {
206302,
},
["Manifestation d’Azzinoth"] = {
206305,
221148,
221149,
221151,
226932,
},
["Invocation d’un élémentaire lié"] = {
206306,
},
["Météore corrupteur"] = {
206308,
206341,
206369,
207849,
224508,
},
["Nuit illusoire"] = {
206311,
206365,
206385,
206391,
465212,
466073,
467378,
},
["Invocation d’Immixtion"] = {
206314,
206489,
206550,
206551,
206643,
206644,
206646,
208695,
208784,
212832,
212876,
},
["Avantage déloyal"] = {
206317,
209417,
},
["Désolation corruptrice"] = {
206323,
206362,
207834,
207983,
207984,
},
["Appel de la Nature"] = {
206332,
336742,
359844,
361582,
361641,
361709,
361712,
362753,
362754,
},
["Chaîne de Thrayn"] = {
206338,
281573,
},
["Détonation gangrenée"] = {
206351,
206352,
206388,
206620,
206627,
},
["Marque de Malfurion"] = {
206353,
},
["Nova d’énergie"] = {
206358,
},
["Invocation de fragments d’artéfact"] = {
206359,
},
["Apparition de portail"] = {
206368,
},
["Breuvage de peste effervescente"] = {
206372,
},
["Cosmetic - Spawn Legion Structure"] = {
206375,
},
["Projectile de fragments d’artéfact"] = {
206379,
},
["Main de foi de Tyr"] = {
206380,
},
["Déclenchement d’explosion d’artéfact"] = {
206381,
},
["Vol de lumière"] = {
206387,
216944,
},
["PH - Healing Touch/Regrowth Reduce Swiftmend CD"] = {
206389,
},
["Renaissance de Zakajz"] = {
206390,
},
["Conversation - Boss Fight Start Conversation"] = {
206394,
},
["Création de globe"] = {
206395,
},
["Pêche à la dynamite"] = {
206396,
226650,
},
["Périple des Zann’esu"] = {
206397,
226852,
},
["Gangreflamme"] = {
206398,
206399,
208384,
208893,
208904,
211208,
211480,
216719,
233003,
236517,
241994,
242013,
252014,
253612,
403273,
},
["Invocation d’un gardien - Brann Barbe-de-Bronze"] = {
206404,
},
["Maintien de l’invocation d’un gardien - Brann Barbe-de-Bronze"] = {
206405,
},
["Kill Credit: The Skyhorn"] = {
206410,
},
["Marksman - Orestes Captured"] = {
206411,
},
["Hurlement de la maîtresse des marées"] = {
206413,
},
["Location Kill Criteria"] = {
206414,
},
["Death Aura: Test Location"] = {
206415,
},
["Premier sang"] = {
206416,
462151,
},
["Pêche à la bombe"] = {
206417,
206419,
206421,
206422,
206423,
206425,
242043,
242046,
242048,
242052,
242054,
},
["Cancel Criteria Spell"] = {
206418,
},
["Conversation - Boss Fight Final Phase Conversation"] = {
206426,
},
["Jandvik's Last Hope Update Aura"] = {
206428,
},
["Le Brise-guerre"] = {
206429,
206436,
206439,
},
["Rafale de froid"] = {
206431,
206432,
228365,
228366,
},
["Shadowy Ghost Cosmetic Spawn Spell Green"] = {
206435,
},
["Abandon Quest - Arms Warrior"] = {
206441,
206445,
},
["Aura de salutations"] = {
206443,
206449,
206450,
},
["Larmes"] = {
206447,
},
["Barre de sort d’Exécution du Dieu très ancien"] = {
206448,
},
["Dark Secrets - Brann Instruction 01"] = {
206451,
},
["Dark Secrets - Brann Instruction 02"] = {
206452,
},
["Dark Secrets - Brann Instruction 03"] = {
206453,
},
["Boost 2.0 - Wait For Player - Cover"] = {
206454,
},
["Exécution !"] = {
206455,
206456,
},
["Boost 2.0 - Wait For Player"] = {
206457,
},
["Ame cisaillée"] = {
206458,
206822,
227042,
},
["Invocation de Hess Haut-Roc"] = {
206461,
},
["Essence de nuit"] = {
206462,
206466,
465251,
465278,
},
["Frappes terrestres"] = {
206463,
207727,
},
["Dark Secrets - Kill Credit A"] = {
206465,
},
["Zakajz épuisé"] = {
206467,
},
["Kill Credit: Test Location"] = {
206468,
},
["Retirer le brise-vœux frémissant"] = {
206469,
},
["TalentName"] = {
206471,
},
["Suppuration"] = {
206473,
207690,
375838,
375840,
375841,
1239200,
},
["Essaim traqueur"] = {
206474,
213238,
465204,
465205,
466147,
},
["Enchaînement du chaos"] = {
206475,
236237,
},
["Exergie"] = {
206476,
208628,
},
["Appétit démoniaque"] = {
206478,
210041,
},
["Peste putride"] = {
206480,
212997,
223021,
465201,
465202,
},
["Ecoulement arcanique"] = {
206482,
206484,
206487,
206488,
208875,
214182,
},
["Disparition des objets de la Légion"] = {
206493,
206619,
},
["Flasque de gaz anesthésiant"] = {
206494,
},
["Death Aura: Crossroads Portal #1"] = {
206495,
},
["Kill Credit: Crossroads Portal #1"] = {
206496,
},
["Barrière de résonance"] = {
206497,
210296,
210336,
},
["Flammes de Sargeras"] = {
206499,
206503,
212686,
221603,
221605,
221606,
221783,
221784,
221785,
228190,
238074,
},
["Fuite de corruption"] = {
206513,
206514,
206515,
206525,
216952,
216953,
243505,
243506,
280248,
418122,
},
["Despawn Creep"] = {
206542,
},
["Le Rêve d’émeraude"] = {
206556,
206812,
},
["Le maniaque"] = {
206557,
},
["Le gardien"] = {
206559,
208095,
208098,
},
["Le nettoyeur"] = {
206560,
},
["Regard glacé"] = {
206565,
206569,
223411,
},
["Lumière volée"] = {
206567,
},
["Quest Credit: Derelict Powder Keg"] = {
206568,
},
["Nettoyeur"] = {
206570,
},
["Charge de dragon"] = {
206572,
206579,
1217487,
},
["Entaille résonnante"] = {
206574,
206580,
207261,
219617,
257703,
},
["Impact de comète"] = {
206577,
206628,
},
["Passage du temps accéléré"] = {
206578,
},
["Passage du temps ralenti"] = {
206587,
},
["Arrangement du chariot…"] = {
206605,
209013,
},
["Clear Tracking Quest: Where's Our Wine?"] = {
206606,
},
["Particules chronométriques"] = {
206607,
},
["Libération temporelle"] = {
206608,
206609,
206610,
219964,
219965,
219966,
},
["Explosion temporelle"] = {
206612,
206613,
206614,
214049,
214050,
219982,
219984,
376679,
384652,
385476,
431695,
431698,
},
["Racines cauchemardesques"] = {
206625,
218397,
},
["Kill Credit- Wagon Bunny"] = {
206626,
},
["Kill Credit- Barrel Bunny"] = {
206630,
},
["Collecte du grain…"] = {
206631,
},
["Rangement de caisse…"] = {
206632,
209040,
},
["Kill Credit- Crate Bunny"] = {
206633,
},
["Correction du banc…"] = {
206634,
209038,
},
["Kill Credit- Bench Bunny"] = {
206635,
},
["Œil de Leotheras"] = {
206649,
206650,
},
["Assombrissement obscurci"] = {
206652,
442498,
},
["Lames de cauchemar"] = {
206653,
206654,
206655,
206656,
209000,
209001,
209118,
211579,
211802,
341552,
341553,
341554,
341560,
341562,
342312,
342486,
342488,
},
["Bazar de Mord-Pierre"] = {
206659,
206660,
},
["Expérience éliminée"] = {
206662,
306600,
306715,
348443,
},
["Des renforts à la frontière"] = {
206666,
206667,
},
["Despawn Kitten Ping 2"] = {
206669,
},
["Flag Tracking Quest: Where's Our Wine?"] = {
206670,
},
["Manger des cailloux"] = {
206671,
},
["Fracassement d’essence"] = {
206675,
212519,
332239,
332250,
332255,
},
["Marque incendiaire"] = {
206677,
206678,
206679,
211633,
213145,
213148,
213152,
213157,
213166,
213179,
213181,
213182,
213227,
213566,
214341,
1235582,
},
["Purification de la Nature"] = {
206681,
},
["Résonance du Puits de la nuit"] = {
206682,
211452,
},
["Augmentation temporelle"] = {
206683,
},
["Réduction temporelle"] = {
206684,
},
["Crachat du cobra"] = {
206685,
264059,
},
["Boost 2.0 [Rogue|Sub] - Event - On Eviscerate With 5 Combo Points"] = {
206686,
},
["Summon Haste Add"] = {
206697,
206699,
},
["Summon Slow Add"] = {
206698,
206700,
},
["Brouillard asphyxiant"] = {
206702,
272004,
272005,
272006,
412331,
},
["Flammes de boss"] = {
206705,
},
["Rayons de flammes"] = {
206710,
},
["Véhicule de Corne-Céleste : maintien"] = {
206714,
},
["Véhicule de chasseur Survie : maintien"] = {
206715,
},
["Véhicule de chaman : maintien"] = {
206716,
},
["Invocation d’un véhicule aléatoire"] = {
206718,
211271,
},
["Téléportation depuis La guerre des Anciens (Haut-Roc)"] = {
206720,
234251,
234252,
234253,
},
["Véhicule de mineur : maintien"] = {
206721,
},
["Siège de folfurie"] = {
206724,
206726,
},
["Player Cast Scene Summon"] = {
206734,
208443,
},
["Obélisque gangrené"] = {
206737,
206841,
206875,
210273,
229945,
229946,
229947,
229948,
229951,
229952,
229953,
229990,
353601,
353602,
353646,
},
["Moisson noire"] = {
206744,
208806,
221807,
227757,
},
["Flammes perforantes"] = {
206750,
206753,
224249,
},
["Zap2"] = {
206754,
},
["Random Vehicle Pre (Zone Aura)"] = {
206759,
211272,
},
["Emprise de l’ombre"] = {
206760,
263656,
263658,
306965,
},
["Renouveau purificateur"] = {
206761,
},
["Cri effroyable"] = {
206762,
332165,
},
["Destruction de fétiche"] = {
206766,
},
["Cauchemar figé"] = {
206767,
},
["Corruption dégoulinante"] = {
206774,
206846,
},
["Séparation de l’essence"] = {
206775,
},
["Vide cauchemardesque"] = {
206776,
206777,
206778,
},
["Linceul d’ombre"] = {
206779,
208880,
426736,
1233735,
},
["Annulation de la chevauchée de ramepatte de Vent-d’Azur"] = {
206781,
},
["Présence corruptrice"] = {
206782,
207581,
207607,
267508,
271198,
273295,
},
["Tranche toxique"] = {
206788,
206789,
206792,
206796,
206798,
215062,
},
["Quêtes de Brytag terminées"] = {
206790,
},
["Limites de l’arène"] = {
206797,
},
["Libération de Brytag"] = {
206800,
},
["Pluie cinglante"] = {
206803,
206804,
206959,
1233185,
1233187,
1233188,
1247163,
1247171,
1247188,
1247195,
1247199,
1247201,
},
["Foudre éthérienne"] = {
206814,
},
["Rage purificatrice"] = {
206820,
206821,
206824,
206834,
215072,
},
["Bombe alchimique"] = {
206831,
206832,
206833,
},
["Festin succulent"] = {
206835,
206838,
207502,
207503,
207505,
},
["Regard de Vethriz"] = {
206840,
207627,
208533,
213910,
217770,
217771,
228286,
},
["Send Event - Orestes Death RP"] = {
206842,
},
["Lame corrompue par le Vide"] = {
206845,
},
["Blessure parasite"] = {
206847,
212294,
227035,
227036,
227037,
},
["Toucher du cauchemar"] = {
206855,
},
["Prendre G’Hanir l’Arbre-mère corrompu"] = {
206858,
206859,
},
["Ursol apparaît"] = {
206862,
},
["Éveil de gardien"] = {
206863,
},
["Toxine mentale"] = {
206869,
206870,
206871,
},
["Corruption : réalité insondable"] = {
206876,
206878,
206879,
207160,
225900,
},
["Raquettes d’Ullr en plumes"] = {
206889,
},
["Eau profanée"] = {
206890,
},
["Ephémère"] = {
206895,
326823,
},
["Ame arrachée"] = {
206896,
},
["Régénération entropique"] = {
206899,
},
["Prime de pétrichor"] = {
206902,
},
["Libérer la bête"] = {
206910,
271883,
},
["Tir de barrage inconstant"] = {
206912,
208839,
209279,
},
["Invocation de l’image de Kalec"] = {
206916,
},
["Jaillissement de glace"] = {
206921,
213796,
213807,
},
["PH - Serendipity Has Chance To Fully Reset CD"] = {
206924,
},
["TEST - Color Grading Aura"] = {
206926,
},
["Armure des Arcanes"] = {
206932,
206952,
221510,
},
["Représailles sanglantes"] = {
206935,
},
["Ejection glaciale"] = {
206936,
},
["Fissures du Vide"] = {
206941,
206944,
206946,
206948,
274439,
},
["Déclencheur de gluantine"] = {
206943,
},
["Nova algide"] = {
206949,
206953,
206954,
231205,
},
["PH Holy Words Trigger Serendipity On Other Holy Words"] = {
206950,
},
["Carapoisson-globe"] = {
206955,
206956,
},
["Gelée supérieure"] = {
206957,
},
["Tremblez devant moi"] = {
206961,
206962,
212390,
},
["Volonté de la nécropole"] = {
206967,
},
["Avarie"] = {
206972,
},
["Rempart infect"] = {
206974,
},
["Invocation de la gardienne de G’Hanir"] = {
206979,
206981,
206982,
},
["Regard ténébreux"] = {
206983,
},
["Engeance gangrenée indisciplinée"] = {
206984,
208869,
208882,
},
["Champ disperseur"] = {
206985,
210332,
217830,
},
["Téléportation : mont Hyjal"] = {
206987,
206988,
228274,
},
["Assaut sur Totem-du-Tonnerre"] = {
206992,
206993,
224824,
224827,
},
["Éruption marine"] = {
206995,
206996,
206997,
206998,
206999,
207000,
208986,
208987,
208988,
208989,
208991,
208992,
208993,
208994,
},
["Fulguration"] = {
207001,
},
["Ursol"] = {
207007,
207937,
},
["Vitesse : réduite"] = {
207011,
},
["Vitesse : normale"] = {
207012,
},
["Vitesse : élevée"] = {
207013,
},
["Défi alpha"] = {
207017,
},
["Intention de nuire"] = {
207018,
252191,
252202,
374134,
387464,
388680,
388684,
388685,
388707,
},
["Remontrance"] = {
207025,
},
["Tourmenteur"] = {
207029,
240798,
},
["Fouetté de tentacule"] = {
207041,
},
["Sashj'tar Cannon Aura"] = {
207050,
},
["Sashj'tar Cannon Aura Dead"] = {
207054,
},
["Vents sifflants"] = {
207055,
207056,
},
["Harpon sashj’tar"] = {
207059,
},
["Brouillard givrant"] = {
207060,
239891,
374628,
},
["Efficacité meurtrière"] = {
207061,
207062,
},
["Projection de tachyons"] = {
207063,
},
["Déflagration sashj’tar"] = {
207064,
},
["Énergie sacrée instable"] = {
207066,
},
["Tonnerre du Titan"] = {
207068,
207081,
207094,
207097,
218635,
218638,
},
["Petite charge de Colère divine"] = {
207070,
223673,
223675,
},
["Trigger at Health 34%"] = {
207075,
},
["Trigger at Health 99%"] = {
207077,
207107,
207534,
209379,
209380,
},
["Points de vie à 99%"] = {
207078,
},
["Points de vie à 34%"] = {
207080,
},
["Invocation : gardien de Theryn"] = {
207082,
},
["Maintien de l’invocation : Theryn"] = {
207083,
},
["Brûlure de Colère divine"] = {
207086,
},
["Chaînes des marées"] = {
207088,
},
["_JKL - No Agro"] = {
207089,
},
["Vagues battantes"] = {
207092,
},
["Main de gangreflamme"] = {
207098,
},
["Canalisation de Colère divine"] = {
207099,
},
["Vie écourtée"] = {
207100,
},
["Mains gangrenées"] = {
207101,
218209,
},
["Chevaucher Reeves à l’envers"] = {
207102,
224977,
},
["Chevaucher Reeves"] = {
207103,
},
["Atténuation runique"] = {
207104,
221322,
},
["Health At 16%"] = {
207105,
},
["Trigger at Health 16%"] = {
207106,
},
["Déclin"] = {
207108,
323438,
323488,
1315300,
},
["Health At 99%"] = {
207109,
207535,
},
["Bandages triple épaisseur"] = {
207112,
},
["Pile de bandages"] = {
207115,
},
["Désespoir de la fosse"] = {
207117,
208483,
},
["Attraction de la mer"] = {
207118,
210029,
210030,
210031,
210032,
210033,
},
["Invocation de rejeton de chair"] = {
207121,
},
["Invocation de Mylra à Dalaran"] = {
207124,
},
["Invocation de Foudrebec à Dalaran"] = {
207125,
},
["Chape de glace"] = {
207126,
},
["Arme runique affamée"] = {
207127,
},
["Random Power Boost Variant"] = {
207138,
},
["Destruction purificatrice"] = {
207141,
207327,
207328,
},
["Ejection du Vide"] = {
207143,
1231477,
1231482,
1231483,
},
["Proie immobilisée"] = {
207144,
207149,
},
["Éruption du Vide"] = {
207145,
207148,
207381,
228360,
228361,
284506,
284511,
284512,
285431,
296492,
303870,
304709,
309819,
310003,
310004,
310005,
310011,
310012,
310015,
426315,
458153,
458158,
458160,
467998,
468008,
1228248,
1228250,
1228263,
1243854,
1250212,
1250214,
1250215,
1250427,
1252102,
1252104,
1252105,
1252107,
1264806,
1264931,
1264941,
1264943,
1264951,
1281524,
1282415,
1290937,
1310208,
1310209,
},
["Conversation : arrivée de Valtrois"] = {
207152,
},
["La brume vous emporte"] = {
207154,
207155,
},
["Infestation de museaux-crasseux"] = {
207156,
207157,
},
["Cession"] = {
207158,
227027,
227029,
},
["Attaque furtive de Kobold"] = {
207159,
},
["Puissance de l’abomination"] = {
207161,
207165,
211831,
},
["Grésil aveuglant"] = {
207167,
317898,
},
["L’hiver approche"] = {
207170,
207171,
211794,
391805,
},
["Destroy Artifact: Outlaw Rogue"] = {
207176,
},
["Destroy Artifact: Ret Paladin"] = {
207177,
},
["Destroy Artifact: Resto Druid"] = {
207178,
},
["Destroy Artifact: Vengeance Demon Hunter"] = {
207179,
},
["Mirror Image Spawn Cosmetic"] = {
207180,
},
["Destroy Artifact: Havoc Demon Hunter"] = {
207181,
},
["Mirror Image Death Cosmetic"] = {
207182,
},
["Reconquête de Corne-Céleste"] = {
207183,
207184,
},
["Protection volatile"] = {
207188,
},
["Ping Tyrande 1"] = {
207189,
},
["Sujet : Taran Zhu"] = {
207190,
207217,
},
["Ping Tyrande 2"] = {
207191,
},
["Ping Tyrande 3"] = {
207192,
},
["Ping Tyrande 4"] = {
207193,
},
["Kell Quests Accepted"] = {
207198,
},
["Les armes d’Aile de mort"] = {
207201,
207202,
207204,
207205,
},
["Bouclier de givre"] = {
207203,
440857,
},
["Brisevague"] = {
207206,
},
["Ping Tyrande 0"] = {
207208,
},
["Destruction d’arme prodigieuse : Thas’dorah"] = {
207216,
},
["Destruction d’arme prodigieuse : Choc des Titans"] = {
207218,
},
["Sujet : le roi-singe"] = {
207219,
},
["Sujet : Angus Poing-de-Fer"] = {
207220,
},
["Sujet : Hiro"] = {
207222,
},
["Sujet : Sylara Chantacier"] = {
207223,
},
["Sujet : Aegira"] = {
207225,
},
["Râle d’anéantissement"] = {
207226,
207229,
215705,
},
["Construction de baliste"] = {
207227,
},
["Distorsion du Puits de la nuit"] = {
207228,
207234,
220925,
228335,
},
["Harpon artisanal"] = {
207231,
},
["Sujet : mande-foudre Mylra"] = {
207232,
211710,
},
["Sujet : seigneur Hydraxis"] = {
207233,
},
["Sujet : Célestos"] = {
207235,
},
["Sujet : Nobundo"] = {
207236,
},
["Sujet : Rehgar Rageterre"] = {
207237,
},
["Sujet : Brûlius"] = {
207238,
},
["Sujet : Avalanchion"] = {
207239,
},
["Sujet : Muln Rageterre"] = {
207240,
},
["Scission ténébreuse"] = {
207244,
207249,
207297,
207299,
},
["Sujet : Calydus"] = {
207247,
},
["Sujet : Jubeka Brisombre"] = {
207248,
},
["Sujet : Kira Irâme"] = {
207250,
},
["Sujet : Shinfel Chancrelige"] = {
207251,
},
["Sujet : Zinnin Smythe"] = {
207252,
},
["Sujets : jumelles érédars"] = {
207254,
},
["Gouttelettes surpuissantes"] = {
207255,
},
["Générateur de chauves-souris"] = {
207257,
},
["Décomposition imminente"] = {
207258,
207274,
207275,
},
["Le personnage-joueur invoque Vanessa"] = {
207259,
207270,
},
["Trigger at Health 5%"] = {
207262,
},
["Health At 5%"] = {
207263,
},
["Plaies purulentes"] = {
207264,
207267,
295878,
},
["Esprit émeraude"] = {
207266,
},
["Fièvre d’ébène"] = {
207269,
},
["Conseil du Titan noir"] = {
207271,
},
["Garde-mort"] = {
207273,
},
["Révélation de Destromath"] = {
207276,
},
["Dernier acte de Belo’vir"] = {
207277,
207283,
},
["Entrave des Arcanes"] = {
207278,
},
["Boost 2.0 - Drop Combat"] = {
207279,
},
["Rugissement des sept lions"] = {
207280,
207318,
},
["Ascendant de la reine"] = {
207285,
207288,
},
["Suramar"] = {
207286,
455253,
},
["Set Self to Deathwarder Phase"] = {
207287,
},
["Assaut impie"] = {
207289,
},
["Regard immobilisant"] = {
207293,
207488,
},
["Décalage temporel"] = {
207300,
225138,
225766,
225767,
225768,
225769,
225770,
225771,
225772,
419596,
},
["Disparition des invoqués"] = {
207301,
208217,
256020,
259334,
267582,
304458,
305417,
321961,
328555,
1282646,
1288456,
},
["Destruction d’arme prodigieuse : chevalier de la mort Sang"] = {
207303,
},
["Fustigateur"] = {
207305,
},
["Destroy Artifact: Frost Death Knight"] = {
207306,
},
["Destroy Artifact: Unholy Death Knight"] = {
207307,
},
["Destroy Artifact: Balance Druid"] = {
207308,
},
["Destroy Artifact: Feral Druid"] = {
207309,
},
["Destroy Artifact: Guardian Druid"] = {
207310,
},
["Griffes des ombres"] = {
207311,
1241567,
1241569,
},
["Conversation : Saurcroc"] = {
207312,
},
["Crache-vase"] = {
207313,
212027,
},
["Destruction d’arme prodigieuse : Griffe-Serre"] = {
207314,
231089,
},
["Bouclier cadavérique"] = {
207319,
212753,
},
["Tourment des mille âmes"] = {
207320,
207324,
207325,
},
["Dévoreur de sorts"] = {
207321,
},
["Tyrande and Elothir 1"] = {
207322,
},
["Destroy Artifact: Arcane Mage"] = {
207329,
},
["Destroy Artifact: Fire Mage"] = {
207330,
},
["Destroy Artifact: Frost Mage"] = {
207331,
},
["Destroy Artifact: Brewmaster Monk"] = {
207332,
},
["Destroy Artifact: Mistweaver Monk"] = {
207334,
},
["Destroy Artifact: Windwalker Monk"] = {
207335,
},
["Destroy Artifact: Holy Paladin"] = {
207336,
},
["Destroy Artifact: Protection Paladin"] = {
207337,
},
["Destroy Artifact: Discipline Priest"] = {
207338,
},
["Destroy Artifact: Holy Priest"] = {
207339,
},
["Destroy Artifact: Shadow Priest"] = {
207340,
},
["Esprit de Zéphyrus"] = {
207341,
},
["Création des Aldrachi"] = {
207343,
391409,
},
["Vol d’essence"] = {
207344,
347045,
355646,
},
["Essence volée"] = {
207345,
347046,
1244626,
1248061,
},
["Aura de souffrance"] = {
207347,
1227151,
1227154,
},
["Crue"] = {
207348,
},
["Sombre médiateur"] = {
207349,
212412,
},
["Fantôme des brumes"] = {
207351,
207524,
207527,
},
["Lames de guerre aiguisées"] = {
207352,
},
["Caresse de la mère des marées"] = {
207354,
209950,
},
["Sentiment d’urgence"] = {
207355,
208416,
},
["Courants rafraîchissants"] = {
207356,
376171,
},
["Tourbillons des marées"] = {
207358,
},
["PH - Denounce Increases Damage"] = {
207359,
207367,
},
["Décret de la reine"] = {
207360,
208899,
299250,
302161,
302266,
302267,
},
["Destruction d’arme prodigieuse : Lames du prince déchu"] = {
207361,
},
["Entretien cumulatif"] = {
207362,
208205,
228948,
},
["Destruction d’arme prodigieuse : Gueule-du-Damné"] = {
207363,
},
["Puissance des vagues"] = {
207364,
209842,
209843,
},
["Destruction d’arme prodigieuse : Felo’melorn"] = {
207365,
},
["Téléportation haut de la flèche de la citadelle Pourpre - Iles Brisées"] = {
207368,
},
["Destruction d’arme prodigieuse : Poings des cieux"] = {
207369,
},
["Téléportation bas de la flèche de la citadelle Pourpre - Iles Brisées"] = {
207370,
},
["Téléportation bas de la flèche de la citadelle Pourpre - Deuillevent"] = {
207371,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat A - Watcher"] = {
207372,
},
["Gangreciel"] = {
207373,
225515,
},
["Téléportation haut de la flèche de la citadelle Pourpre - Deuillevent"] = {
207374,
},
["Force infernale"] = {
207375,
},
["Destruction d’arme prodigieuse : Apocalypse"] = {
207377,
},
["Destruction d’arme prodigieuse : faux de Deuillevent"] = {
207378,
},
["Destruction d’arme prodigieuse : Faux d’Elune"] = {
207379,
},
["Abondance"] = {
207383,
207640,
396720,
396721,
430253,
462453,
462939,
462940,
470387,
1220518,
1239024,
1246779,
1248190,
1251294,
1279394,
},
["Floraison printanière"] = {
207385,
207386,
},
["Douloureuse"] = {
207387,
212988,
225413,
},
["Destroy Artifact: Assassination Rogue"] = {
207388,
},
["Destroy Artifact: Subtlety Rogue"] = {
207389,
},
["Destroy Artifact: Elemental Shaman"] = {
207390,
},
["Destroy Artifact: Enhancement Shaman"] = {
207391,
},
["Destroy Artifact: Restoration Shaman"] = {
207392,
},
["Destroy Artifact: Affliction Warlock"] = {
207393,
},
["Destroy Artifact: Demonology Warlock"] = {
207394,
},
["Destroy Artifact: Destruction Warlock"] = {
207395,
},
["Destroy Artifact: Arms Warrior"] = {
207396,
},
["Destroy Artifact: Fury Warrior"] = {
207397,
},
["Destroy Artifact: Protection Warrior"] = {
207398,
},
["Totem de protection ancestrale"] = {
207399,
},
["Vigueur ancestrale"] = {
207400,
207401,
},
["Pierre de sort de Kel’danath"] = {
207402,
207404,
207862,
223622,
223768,
224552,
224553,
},
["Décompte d’aura de gardien flétri"] = {
207403,
},
["Destruction de toutes les armes prodigieuses"] = {
207405,
},
["Déchirement d’âme"] = {
207407,
214740,
214743,
216188,
216192,
216196,
216218,
},
["Corruption : démence"] = {
207409,
},
["Nova du Vide"] = {
207410,
207439,
224055,
271724,
274842,
302319,
329740,
446858,
446859,
1233962,
1234195,
},
["Zakajz Phase 2 Handler"] = {
207414,
},
["Area Trigger Cylinder Increment Scale Test"] = {
207415,
},
["Marque du Cauchemar"] = {
207419,
},
["Ping Tyrande 5"] = {
207425,
},
["Ping Tyrande 6"] = {
207426,
},
["Tyrande Ride AshAlah"] = {
207427,
},
["Chef-d’œuvre de Xavaric"] = {
207428,
207472,
},
["Flétri charmé"] = {
207429,
},
["Énergie 100%"] = {
207430,
285891,
},
["S’équiper de G’Hanir l’Arbre-mère corrompu"] = {
207431,
},
["Créer une copie de G’Hanir l’Arbre-mère corrompu"] = {
207432,
208482,
},
["Énergie 50%"] = {
207434,
},
["Temp Cleansing Orb Visual"] = {
207435,
},
["Charme annulé - étourdi"] = {
207436,
},
["Énergie 75%"] = {
207437,
},
["Foulée d’Aggramar"] = {
207438,
226974,
1221407,
1221408,
},
["Absorber l’énergie"] = {
207448,
207459,
211692,
},
["Credit - Breach Absorbed"] = {
207449,
211693,
},
["Faille sacrée"] = {
207452,
},
["Dissolution cosmétique"] = {
207454,
},
["Apparition de graine de cauchemardelle"] = {
207455,
},
["Voyage de l’esprit vers Courbe-Rive"] = {
207457,
},
["Spores de cauchemardelle"] = {
207458,
223423,
223427,
228509,
},
["Semer des graines de cauchemardelle"] = {
207460,
207471,
},
["Pari de chasse"] = {
207461,
207473,
},
["Conversation: Saurfang"] = {
207463,
207466,
207747,
207848,
214279,
214958,
216190,
216191,
216199,
216201,
216202,
216203,
216207,
216208,
216238,
216239,
216280,
216281,
216283,
216284,
216285,
216286,
216287,
},
["Grande charge de Colère divine"] = {
207477,
},
["Health At 35%"] = {
207479,
},
["Trigger at Health 35%"] = {
207480,
},
["Téléportation depuis Voyage de l’esprit"] = {
207483,
},
["Annuler la forme d’ours"] = {
207484,
},
["Abandon Aura Cancels"] = {
207485,
},
["Hunting Challenge Complete"] = {
207489,
},
["Surcharge chronométrique"] = {
207491,
},
["Vide focalisé"] = {
207492,
244817,
244823,
244828,
244832,
244859,
244861,
244862,
},
["Expulsion d’énergie"] = {
207493,
216763,
216765,
216766,
216770,
216771,
216772,
216779,
386077,
386338,
393599,
393602,
},
["Credit - Energy Expelled"] = {
207494,
},
["Protection ancestrale"] = {
207495,
207498,
465022,
465023,
465024,
},
["Vide focalisé surchargé"] = {
207496,
},
["Entrer dans le canon"] = {
207497,
},
["Déflagration de harpon"] = {
207499,
207500,
207504,
},
["Vision de l’esprit"] = {
207507,
248865,
},
["Explosion de l’épandeur de corruption"] = {
207508,
},
["Décrassage"] = {
207513,
207531,
},
["Trigger at Health 65%"] = {
207515,
},
["Health At 65%"] = {
207517,
},
["Trigger at Health 90%"] = {
207518,
},
["Health At 90%"] = {
207519,
},
["Chevalière chatoyante"] = {
207523,
},
["Haine infinie"] = {
207528,
213479,
213480,
},
["Credit - Any Needle Destroyed"] = {
207529,
},
["PH - Penance Mana Cost Reduction"] = {
207538,
},
["Rayons"] = {
207544,
337710,
},
["Diadème de feu draconique de Darckli"] = {
207547,
},
["Tolérance à la souffrance"] = {
207549,
},
["Téléportation - Caveau du Nexus"] = {
207551,
208013,
211719,
},
["Renaissance totémique"] = {
207553,
255234,
},
["Transe d’An’juna"] = {
207555,
},
["Garde d'Uther"] = {
207558,
207559,
},
["G’Hanir, l’Arbre-mère"] = {
207560,
},
["G’Hanir"] = {
207561,
207562,
207563,
},
["Combe des Hurlements"] = {
207571,
207572,
},
["Appel de l’Arbre-Mère"] = {
207582,
207583,
},
["Approfondir les connaissances de l’arme prodigieuse"] = {
207586,
219978,
227852,
},
["Ilterendi, joyau de la couronne de Lune-d’Argent"] = {
207587,
207589,
},
["Fabrication de fétiche maléficieux"] = {
207596,
},
["Update Player Zone Auras"] = {
207597,
},
["Immortalité de Heathcliff"] = {
207599,
},
["Entaille purulente"] = {
207601,
},
["Roc immortel"] = {
207603,
},
["Lumière de Porte-Cendres"] = {
207604,
},
["Kill Credit: \"Apex Predator\""] = {
207605,
},
["Force de Ferren Marcus"] = {
207614,
},
["Don de la Val’kyr dorée"] = {
207628,
378279,
393879,
},
["Foulée sournoise"] = {
207629,
207706,
},
["Todd Borden Tribute - Spell Visual"] = {
207632,
},
["Murmure des nathrezims"] = {
207633,
207635,
},
["Réveil du Rêve"] = {
207634,
207636,
207814,
},
["Invocation d’un jeune féroce"] = {
207638,
},
["Summon Tak-Tak's Kite (TO Jade Forest 1)"] = {
207641,
},
["Summon Tak-Tak's Kite (TO Jade Forest 2)"] = {
207651,
},
["Invocation du messager (post-scénario)"] = {
207653,
},
["Blessures cauchemardesques"] = {
207662,
},
["Vision de cauchemar"] = {
207663,
210931,
219030,
219031,
},
["PH - Mind Blast Refreshes Shadow Word: Pain"] = {
207664,
},
["Sigils focalisés"] = {
207666,
},
["Invocation d’un clone"] = {
207668,
429713,
452115,
1220968,
1224778,
},
["Traquedrake"] = {
207670,
207671,
},
["Présence du gardien"] = {
207672,
},
["Pisteur d’énergie"] = {
207677,
268745,
270561,
287213,
287243,
296465,
348739,
},
["Dissolution"] = {
207679,
209267,
218089,
228572,
233280,
233680,
237075,
253647,
274467,
275271,
279492,
307472,
307478,
312518,
312520,
335910,
336481,
336553,
358125,
368161,
373572,
373574,
373575,
373576,
373577,
373621,
447249,
471246,
1223872,
1230573,
1231037,
1233506,
1233690,
1246992,
1251980,
1266147,
1266417,
1292629,
1301414,
},
["Descente vers le Trône des marées"] = {
207683,
},
["Liane-piège"] = {
207686,
},
["Invocation de totem liane-piège"] = {
207687,
},
["Caserne"] = {
207688,
218416,
227295,
282317,
285158,
},
["Dépérissement"] = {
207689,
254360,
254361,
1269304,
},
["Invocation d’Ursol"] = {
207691,
},
["Cinidaria, le symbiote"] = {
207692,
},
["Frappe de symbiote"] = {
207694,
},
["Flotteur boîte de vers"] = {
207695,
231291,
},
["Flotteur tête de chat"] = {
207696,
231319,
},
["Flotteur canard"] = {
207698,
231341,
},
["Flotteur murloc"] = {
207699,
231349,
},
["Flotteur surdimensionné"] = {
207700,
},
["Démence de Mangaza"] = {
207701,
},
["Obscurcir"] = {
207702,
},
["Éclaircir"] = {
207703,
},
["Frisson de la vitesse"] = {
207704,
},
["Apparition de loups"] = {
207708,
},
["ChannelCastDirected"] = {
207710,
},
["Augmentation du niveau d’objet"] = {
207713,
208142,
211996,
211997,
428324,
436448,
436449,
436450,
436451,
436452,
436453,
436454,
440514,
440538,
1219105,
},
["Témoin du Vide"] = {
207720,
},
["Touché douloureux des jumelles"] = {
207721,
207724,
237373,
},
["Sac à dos de voyageur"] = {
207725,
},
["Kill Credit: Kira Iresoul"] = {
207726,
209987,
},
["Trait répugnant"] = {
207729,
},
["Hydromel à gogo !"] = {
207733,
},
["Infusion des marais"] = {
207734,
},
["Cosmetic - Combat Attack 2HL - With Impact"] = {
207735,
},
["Duel ténébreux"] = {
207736,
207756,
210558,
},
["Ruine et trépas"] = {
207737,
},
["Brûlé vif"] = {
207739,
207760,
},
["Clé de Kalyndras"] = {
207745,
},
["Event - Azuregos Freed"] = {
207746,
},
["Ping Storm Drake"] = {
207749,
207751,
},
["Evènement - Azuregos soigné"] = {
207750,
},
["Transformation d’Azuregos"] = {
207752,
207763,
207897,
},
["Invocation d’Azuregos"] = {
207754,
207755,
207838,
211724,
211725,
},
["Conversation - Azuregos Greeting"] = {
207758,
},
["Sombre"] = {
207759,
278372,
},
["Contrôle de la pierre de sang"] = {
207761,
209985,
},
["Sérum cauchemardesque"] = {
207764,
},
["Cœur de pierre d’Ayala"] = {
207767,
},
["Impact du Vide"] = {
207768,
207813,
448065,
448066,
448071,
1220608,
1220611,
1220614,
1223166,
1223167,
1233881,
1233882,
1233903,
1233905,
1233943,
1234077,
1234078,
1234090,
1247615,
1247616,
1248084,
1262086,
1262087,
1277775,
1279518,
1279805,
1288181,
},
["Libération du Gris"] = {
207774,
207828,
},
["Fureur de Fujieda"] = {
207775,
207776,
},
["Giboulée"] = {
207778,
252159,
363895,
363897,
462486,
462488,
462603,
1252978,
},
["Rage de Ceann-Ar"] = {
207779,
207780,
},
["Rituel des vents"] = {
207781,
},
["Conversation - Azuregos Trapped"] = {
207782,
207783,
207784,
207785,
207786,
},
["Conversation - Azuregos Freed"] = {
207787,
207788,
207789,
207790,
211721,
211726,
},
["Ping Azuregos - Run to Librarium"] = {
207793,
},
["Invocation d’Allari la Dévoreuse d’âmes"] = {
207795,
},
["Invocation d’un adversaire"] = {
207796,
207823,
207829,
262608,
},
["Event - Energy Boss Pre-Spawn"] = {
207797,
},
["Event - Energy Boss Spawn"] = {
207798,
},
["Apparition de Jugement divin"] = {
207799,
},
["Pris par les Ténèbres"] = {
207801,
},
["Avertir le relais"] = {
207806,
},
["Trigger at Health 40"] = {
207808,
},
["React - Health Over 40"] = {
207809,
},
["Flacon de la nuit solennelle"] = {
207815,
208182,
210385,
215224,
},
["Aura de pistolet"] = {
207817,
},
["Lien de force"] = {
207819,
207850,
},
["Initialize - Normal"] = {
207821,
},
["Boost 2.0 - Temp - Damage Compensation"] = {
207822,
},
["Nova corruptrice"] = {
207830,
225896,
},
["Trigone majeur"] = {
207831,
},
["Conjonction"] = {
207832,
},
["Ping Azuregos - Run to Rift"] = {
207836,
},
["Conversation - Rift"] = {
207837,
211763,
},
["Event - Rift Reached"] = {
207839,
},
["Ping Azuregos - Post-Librarium RP"] = {
207840,
},
["Gantelets de Kakushan en écailles de tempête"] = {
207841,
207844,
},
["Mains sacrifiées de Kargath"] = {
207845,
207846,
},
["Piqué gangrené"] = {
207847,
},
["Bête intérieure"] = {
207852,
207854,
207855,
},
["Assombrissement noirci"] = {
207853,
},
["La deuxième épreuve"] = {
207858,
},
["Décharge assombrie"] = {
207859,
},
["Trémulation"] = {
207863,
369611,
1250766,
1250767,
1250959,
},
["Aura de tempête"] = {
207864,
207869,
207875,
},
["Fulminant"] = {
207867,
},
["Adam's Hunter's Mark Aura Player Name"] = {
207874,
},
["PH - Blocks Generate Rage"] = {
207877,
},
["PH - Blocks Generate Rage - Energize"] = {
207878,
},
["Récupérer le réceptacle"] = {
207882,
208364,
},
["Transformation en revenant"] = {
207884,
},
["Cristallin"] = {
207885,
309463,
},
["Rencontre d’Erunak et Bourbie"] = {
207894,
},
["Ping Azuregos - Nexus Portal RP"] = {
207896,
},
["PH - Radiance Heals More and Applies Full Duration Atonement"] = {
207898,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Initiate"] = {
207899,
},
["Build Troop - Student of Niuzao - Ox Initiate"] = {
207900,
},
["Teleport - Nexus Vault"] = {
207901,
},
["Invocation d’une cible défensive"] = {
207902,
},
["Explosion de lave brise-glace"] = {
207904,
},
["Membre du groupe de Léa"] = {
207905,
208528,
},
["Intensité brûlante"] = {
207906,
207907,
215813,
215815,
215816,
},
["Aft Rope Beam Beam"] = {
207910,
},
["Discours de Chute des Nuages"] = {
207911,
},
["Rejeton de Bilaal"] = {
207916,
},
["Bordée pestifère"] = {
207920,
207978,
},
["Ping Tyrande 7"] = {
207921,
},
["Fore Rope Beam Beam"] = {
207922,
},
["Summon Tak-Tak's Kite (TO Wandering Isle 1)"] = {
207924,
},
["Summon Tak-Tak's Kite (TO Wandering Isle 2)"] = {
207928,
},
["Etat des mains du diablotin"] = {
207929,
},
["Spellbar Aura: Metal Bar"] = {
207931,
},
["Larme pétrifiée d’Elune"] = {
207932,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat B - Watcher"] = {
207933,
},
["Déversement de scories"] = {
207934,
},
["Spellbar Aura: Molten Slag"] = {
207935,
},
["Spellbar Aura: Mold"] = {
207936,
},
["Edraith, liens d’Aglaya"] = {
207943,
},
["Courroux-de-Lumière - par défaut"] = {
207945,
},
["Contrôle"] = {
207949,
211759,
251385,
251387,
251566,
255574,
263791,
272689,
321675,
383378,
442390,
444765,
444766,
1215880,
1242020,
1255297,
1257999,
1262934,
1262938,
},
["Frappe noire de Sacrocingle"] = {
207952,
207953,
337111,
386986,
},
["Flammes de réprimande"] = {
207960,
},
["Kill Credit: The Grey One"] = {
207962,
},
["Etincelle de colère"] = {
207966,
},
["Éclat de l’Exodar"] = {
207970,
},
["Rage concentrée"] = {
207982,
},
["Nuage d’ombre"] = {
207986,
207987,
},
["Criteria: Barracks #1"] = {
207989,
},
["Cancel Aura: Barracks #1"] = {
207990,
},
["Mayla Haut-Roc est proche"] = {
207992,
},
["Courroux de la Lumière contrôlé"] = {
207993,
207996,
},
["Œil du Néant distordu"] = {
207994,
},
["Feu du Néant distordu"] = {
207995,
},
["Chaînes gelées"] = {
207997,
208003,
232730,
414191,
414192,
},
["Froid du Néant distordu"] = {
207998,
},
["Horion du Néant distordu"] = {
207999,
},
["Commencer l’épreuve"] = {
208000,
228814,
},
["Réceptacle de pouvoir"] = {
208002,
246978,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Initiate"] = {
208016,
},
["Build Troop - Student of Xuen - Tiger Initiate"] = {
208017,
},
["Create Shipment - Troop - Monk - Chi-Ji - Crane Initiate"] = {
208018,
},
["Build Troop - Student of Chi-Ji - Crane Initiate"] = {
208019,
},
["Ping Tyrande 6.5"] = {
208020,
},
["Kill Credit: Ritssyn Flamescowl"] = {
208021,
211645,
},
["Invocation de Mayla"] = {
208022,
208023,
},
["Invocation de Grisciel"] = {
208024,
208025,
},
["Lien du Vide"] = {
208026,
316635,
426893,
426938,
426968,
462661,
1225745,
1225786,
1243863,
1243881,
},
["Ping d’Azuregos - Course vers le Librarium"] = {
208029,
},
["Invocation d’un cyclone"] = {
208037,
},
["Eclipse de Katsuo"] = {
208045,
},
["Bile gangrenée"] = {
208049,
251018,
},
["Secret de Sephuz"] = {
208051,
208052,
226262,
228005,
234867,
236763,
},
["Invocation de Kal"] = {
208053,
},
["Libération chronométrique"] = {
208061,
},
["Invocation d’animaux"] = {
208062,
},
["Invocation d’Angus Poing-de-Fer"] = {
208063,
208417,
},
["Lumière de T’uure"] = {
208065,
210807,
},
["Invocation d’un ours"] = {
208066,
423783,
471990,
471993,
1225858,
},
["Destruction d’arme prodigieuse : Courroux de la Lumière"] = {
208067,
},
["Annuler l’invocation d’ours"] = {
208070,
208074,
208077,
},
["Invocation d’un roc"] = {
208073,
},
["Invocation d’un félin"] = {
208076,
329850,
329851,
329885,
329888,
423802,
},
["Démon des ombres parasite"] = {
208079,
208641,
210425,
221087,
221089,
},
["Couvre-bras d’assaut de Rhonin"] = {
208080,
208081,
},
["Invocation de Sylara Ombrecœur"] = {
208084,
},
["Credit - Portal Taken"] = {
208087,
},
["Enchaînement de Givre-ombre"] = {
208088,
},
["Stratagème intemporel"] = {
208091,
},
["Kill Credit: Shinfel Blightsworn"] = {
208092,
},
["Adelee parle à Erunak"] = {
208096,
},
["Image de Kalec"] = {
208097,
},
["Toucher brûlant de Koralon"] = {
208099,
},
["Conversation d’engagement du combat"] = {
208104,
},
["Conversation de lancement imminent"] = {
208105,
},
["Conversation intermédiaire"] = {
208106,
},
["Conversation de fin imminente"] = {
208107,
},
["Conversation de la mort d’Ysera"] = {
208108,
},
["Conversation - Prince-nexus"] = {
208110,
208111,
208112,
208113,
},
["Fâchée"] = {
208115,
},
["Très fâchée"] = {
208117,
},
["Vous ne faites qu’aggraver la situation !"] = {
208122,
},
["Cancel Tracking Aura"] = {
208124,
228351,
},
["Invasion de la Légion finalisée partagée/abandon de sort"] = {
208129,
},
["Invocation d’un cristal atténuant"] = {
208132,
208136,
},
["Invasion de la Légion finalisée partagée/abandon de sort 2"] = {
208138,
},
["Allumage de feu"] = {
208143,
1275548,
},
["Commencer"] = {
208144,
271648,
272068,
342976,
472364,
1215063,
1215064,
1246458,
1248314,
1248315,
1248316,
1317905,
1327605,
1327635,
1327636,
1327637,
},
["Lancer le chrono"] = {
208145,
228476,
},
["Emprise de dame Vashj"] = {
208146,
208147,
},
["Apparition de voyage de l’esprit"] = {
208150,
},
["Cancel T1 Tracking Aura"] = {
208152,
},
["Kill Credit: Ernest Carlisle"] = {
208153,
},
["Annuler l’invocation d’un cristal atténuant"] = {
208155,
},
["Téléportation vers la mesa"] = {
208156,
},
["Capturer"] = {
208159,
1239174,
},
["Brouillard de voyage de l’esprit"] = {
208160,
},
["Draugr, ceinturon du roi éternel"] = {
208161,
224166,
},
["Téléportation vers le Sépulcre"] = {
208162,
},
["Breuvage des tempêtes"] = {
208163,
208169,
208187,
218569,
218574,
233192,
},
["Libération du réceptacle"] = {
208164,
},
["Flétrissement d’âme"] = {
208165,
1253842,
1253844,
1293781,
},
["Rompre les liens"] = {
208171,
},
["Emprise d’Illidan : Lancer"] = {
208173,
},
["Pesanteur terrestre"] = {
208177,
},
["Tarides - site de sauvetage n° 1"] = {
208178,
208180,
},
["Exécution partagée/abandon de sort 2"] = {
208183,
},
["Exécution partagée/abandon de sort 1"] = {
208184,
},
["Chèvre grises-cornes"] = {
208185,
},
["Sombre présence"] = {
208186,
208196,
216264,
216265,
368986,
1227624,
},
["TEMPLATE - Hearth Return Tech"] = {
208188,
},
["Le Capturêve d’émeraude"] = {
208190,
224706,
},
["Essence d’infusion"] = {
208191,
},
["Mousquet à ferraille"] = {
208193,
},
["Rage isolée"] = {
208194,
208201,
208203,
208211,
},
["Chèvre attachée"] = {
208198,
},
["Énergie gangrenée manipulée"] = {
208199,
},
["Oter la corde"] = {
208204,
},
["Mue de Nazjatar intacte"] = {
208207,
},
["Coups de fouet d’Ailuro"] = {
208209,
226014,
},
["Evènement : sauver Hiro"] = {
208212,
208233,
208234,
208235,
208236,
},
["Prescience de Norgannon"] = {
208213,
208215,
234797,
236373,
236374,
236375,
236380,
236430,
236431,
1221409,
1221410,
1221413,
1221414,
1221415,
},
["Prise de Cielsec"] = {
208218,
208219,
},
["Sagesse d’Aman’Thul"] = {
208220,
208221,
214062,
},
["Coup de sabre"] = {
208222,
208223,
224807,
257616,
294741,
324405,
324406,
1233918,
},
["Percée"] = {
208224,
208225,
261231,
261232,
273301,
277571,
301525,
301530,
301536,
301580,
301581,
323943,
341178,
341185,
1239396,
1239405,
1239407,
},
["Tir de mousquet"] = {
208226,
208227,
},
["Double détermination"] = {
208228,
},
["Conversation: Give Elixir"] = {
208231,
},
["Invocation de Hiro : invocation"] = {
208238,
},
["Invocation d’Hiro"] = {
208239,
208421,
},
["Tête parlante de Kanthor"] = {
208249,
},
["Essence de G’Hanir"] = {
208253,
214845,
218889,
},
["Conduit de puissance arcanique"] = {
208274,
210466,
},
["Contamination débilitante"] = {
208278,
},
["Promesse d’Elune, déesse de la lune"] = {
208283,
},
["Puissance d’Elune, déesse de la lune"] = {
208284,
},
["Forme cauchemardesque"] = {
208288,
208289,
},
["Poussière cauchemardesque"] = {
208290,
},
["Clone miroir négatif"] = {
208293,
},
["Conduite de clone miroir négatif"] = {
208296,
208297,
},
["Death Aura: Rescue Site #1"] = {
208298,
},
["Les Lames de guerre des Aldrachi"] = {
208299,
208300,
208301,
208302,
208325,
225107,
},
["Possessed Murloc Conversation"] = {
208309,
},
["Shared Completion/Abandon Spell 1"] = {
208311,
},
["Barrens - Portal #1"] = {
208313,
208314,
},
["Étreinte du Modeleur"] = {
208319,
},
["Défiance de Toranaar"] = {
208323,
},
["Récupération de l’anneau"] = {
208327,
},
["Combat Logger"] = {
208328,
},
["Contrôlé mentalement"] = {
208330,
},
["Ajout de poison"] = {
208331,
208333,
},
["Drain en cours…"] = {
208334,
208335,
234072,
234073,
},
["Écrin éternel d’Elize"] = {
208342,
},
["Rupture du Vide"] = {
208345,
301395,
1249708,
1252156,
1261246,
1261249,
1262036,
1263730,
1263964,
1263965,
1270184,
1279889,
1279890,
1279931,
1283465,
},
["Décharge de corruption"] = {
208355,
208362,
208363,
208385,
208386,
208387,
212124,
},
["Appel d’aigle squelette"] = {
208357,
},
["Héros de l’Alliance"] = {
208359,
},
["Installation d’explosifs"] = {
208365,
208366,
1264533,
1264627,
},
["Échos du Vide"] = {
208369,
208413,
213531,
213534,
213650,
215668,
215669,
215875,
215879,
215906,
215918,
216295,
279157,
317092,
},
["Stage 3 Intro Conversation"] = {
208377,
},
["End of Stage Conversation"] = {
208379,
},
["Volonté indomptable"] = {
208380,
323775,
324650,
324928,
},
["Trigger at Health 49%"] = {
208381,
},
["Ténèbres nécrosombres"] = {
208392,
250243,
},
["Invocation de Li Li Brune d’Orage"] = {
208397,
},
["Volonté de Valeera"] = {
208402,
208403,
},
["Ombreglace volatile"] = {
208405,
208406,
208409,
},
["Flèche"] = {
208407,
372516,
373099,
373100,
373102,
373103,
373104,
373105,
373115,
373117,
373118,
373119,
},
["Fureur déchaînée de Liadrin"] = {
208408,
208410,
},
["Invocation de Sylara"] = {
208419,
},
["Effet - présentoir du disque"] = {
208423,
},
["Voile du Cauchemar"] = {
208424,
209951,
209957,
},
["Stage 3 Outro Conversation"] = {
208425,
},
["Siphonnage de magie"] = {
208427,
210241,
436106,
459462,
1257936,
},
["Conversation: Mayla & Ulan 01"] = {
208429,
},
["Conversation: Mayla & Ulan 02"] = {
208430,
},
["Corruption : descente dans la folie"] = {
208431,
},
["Marche du Satyre de l’ombre"] = {
208436,
208440,
224914,
},
["Val'sharah - Tyrande's Choice Scene - JSB"] = {
208444,
},
["Malfurion Kill Credit"] = {
208446,
},
["Griffesang"] = {
208451,
208465,
},
["Idole des ombres"] = {
208462,
208463,
},
["Rossée nécrotique"] = {
208470,
},
["Aura de cauchemar"] = {
208474,
212515,
212521,
},
["Éveiller les soupçons"] = {
208478,
248709,
254335,
276677,
307006,
333669,
351415,
442045,
},
["Invocation du conseil"] = {
208479,
},
["Felflame Bug Test"] = {
208481,
},
["The Necrodark - Wrap Up"] = {
208487,
},
["Héros de la Horde"] = {
208489,
253081,
},
["Stage 4 Intro Conversation"] = {
208490,
},
["Power in a Vessel 01"] = {
208492,
},
["Power in a Vessel 02"] = {
208493,
},
["Power in a Vessel 03"] = {
208494,
},
["Émergence de Krosus"] = {
208495,
},
["Réceptacle de pouvoir - Déclencheur de conversation"] = {
208497,
},
["Earthquake Camera Shake 3s"] = {
208509,
},
["Ame cristallisée"] = {
208510,
},
["Adieu à la Légion"] = {
208511,
},
["Stage 4 Krosus Conversation"] = {
208512,
},
["Rivage Brisé terminé"] = {
208513,
208516,
},
["Generic - Register with Target as Health Listener"] = {
208518,
},
["Generic - Unregister with Target as Health Listener"] = {
208519,
},
["Invocation de Léa"] = {
208521,
},
["Cancel Lea Aura"] = {
208526,
},
["Sylvanas Attack Conversation - Intro 02"] = {
208530,
},
["Greymane Attack Conversation - Intro 02"] = {
208531,
},
["Greymane Attack Conversation - Outro 02"] = {
208532,
},
["Parasurtenseur"] = {
208534,
},
["Marche d’émeraude"] = {
208538,
},
["Rempart runique"] = {
208542,
208544,
208547,
209177,
209307,
},
["Hemet Nesingwary - No Pants"] = {
208543,
},
["Esprits angoissés"] = {
208545,
208546,
213897,
213898,
216961,
},
["Bubble FX"] = {
208553,
},
["Invocation d’un vortex"] = {
208554,
},
["Ping Tyrande 1 (Horde)"] = {
208555,
},
["Ping Tyrande 2 (Horde)"] = {
208556,
},
["Ping Tyrande 3 (Horde)"] = {
208557,
},
["Ping Tyrande 4 (Horde)"] = {
208558,
},
["Invocation d’un véhicule élévateur"] = {
208560,
},
["Ping Tyrande 5 (horde)"] = {
208563,
},
["Ping Tyrande 6.5 (Horde)"] = {
208564,
},
["Quitter l’ascenseur"] = {
208565,
},
["Essence corruptrice"] = {
208568,
208569,
317358,
1233526,
1241520,
1242262,
1242264,
1261531,
},
["Porte cauchemardesque"] = {
208573,
208725,
},
["Kanthor Talking Head 1"] = {
208575,
},
["Kanthor Talking Head 2"] = {
208576,
},
["Kanthor Talking Head 3"] = {
208577,
},
["Caméra d’ascenseur"] = {
208580,
},
["En train de manger…"] = {
208584,
208585,
},
["Marche du Cauchemar"] = {
208586,
208688,
},
["Téléportation : boss changeforme"] = {
208587,
},
["Téléportation : boss arbre maléfique"] = {
208588,
},
["Téléportation : boss dragon de pestilence"] = {
208591,
},
["Téléportation : boss des dragons du Cauchemar"] = {
208592,
},
["Téléportation : boss Xavius"] = {
208593,
},
["Téléportation : boss Cénarius"] = {
208594,
},
["Téléportation : boss Ursoc"] = {
208595,
},
["Pelage de peau-roche tanné"] = {
208596,
},
["Déflagration corruptrice"] = {
208599,
},
["Souffle du Cauchemar"] = {
208620,
},
["Force distordue"] = {
208622,
352047,
352049,
363241,
},
["Ursoc's Lair: Reached Ursoc Conversation"] = {
208623,
},
["Souffle de sommeil"] = {
208627,
},
["Fumée de sommeil"] = {
208629,
},
["Invocation de bateau"] = {
208631,
258829,
262443,
270682,
271790,
287708,
},
["Sélecteur d’ajout d’apparition rare"] = {
208636,
},
["Remplacement du cristal de Kalec"] = {
208638,
},
["Écho"] = {
208639,
211022,
213445,
219173,
219175,
219177,
219179,
235694,
364343,
364446,
384092,
},
["Sentinelle aigle"] = {
208643,
},
["_JKL - Absorb Proc Test"] = {
208644,
},
["Bannissement de l’aigle"] = {
208649,
},
["Désorienté par le vol"] = {
208651,
},
["Bête féroce : Faucon"] = {
208652,
208679,
208684,
208819,
240698,
},
["Vague putride"] = {
208658,
208671,
208672,
},
["Anneau arcanétique"] = {
208659,
208666,
208675,
208807,
208808,
208809,
209330,
225650,
228877,
228881,
229107,
229109,
232881,
232882,
},
["Téléportation : scorpion de cristal"] = {
208660,
},
["Téléportation : anomalie chronomatique"] = {
208661,
},
["Téléportation : sentinelle des Arcanes"] = {
208662,
},
["Téléportation : sorcelame"] = {
208663,
},
["Téléportation : seigneur de l’effroi"] = {
208664,
},
["Téléportation : astromancien"] = {
208665,
},
["Téléportation : botaniste"] = {
208667,
},
["Téléportation : seigneur funeste"] = {
208668,
},
["Téléportation : magistrice"] = {
208669,
},
["Téléportation : Gul’dan"] = {
208670,
},
["Invocation de narrateur"] = {
208676,
215170,
},
["Push Item - Hide of Dresaron"] = {
208677,
},
["Test Grip"] = {
208680,
},
["Bandelettes de loofa"] = {
208681,
},
["Apprendre Médaillon de gladiateur"] = {
208682,
},
["Médaillon de gladiateur"] = {
208683,
277179,
336126,
},
["Grondement ravageur"] = {
208685,
},
["Liste de formules : Enchantements de cape"] = {
208686,
},
["Introduction du donjon - Conversation"] = {
208687,
240707,
},
["Boss 03 Defeated Convo"] = {
208691,
},
["Duperie du seigneur de l'effroi"] = {
208692,
},
["Duperie du seigneur de l’effroi"] = {
208693,
228224,
},
["Nightmare Spawn Cosmetics"] = {
208694,
},
["Formule : Cogneur tellurique"] = {
208698,
},
["Acrimonie d’Al’Akir"] = {
208699,
},
["Invocation de dryade et de tréant"] = {
208700,
},
["Sortir du bateau"] = {
208702,
208703,
},
["Moonbeam State World (3x)"] = {
208704,
},
["Service de Fielsang"] = {
208706,
},
["Volonté de la nature"] = {
208707,
},
["Membre du groupe de Mylune"] = {
208708,
},
["Leçon de Razuvious"] = {
208713,
},
["Doomhammer Off-hand Appearance Aura"] = {
208715,
},
["Membre du groupe du gardien"] = {
208716,
},
["Marteau-du-Destin dans la main gauche - active"] = {
208717,
},
["Liste de formules : Enchantements d’anneaux"] = {
208718,
},
["Échos de la Grande Fracture"] = {
208722,
208723,
336215,
336217,
384087,
384088,
},
["Rossée écrasante"] = {
208724,
},
["Tentacules d’agonie"] = {
208727,
},
["Marteau-du-Destin dans la main gauche - dissolution"] = {
208729,
},
["Traqueurs gangrenés"] = {
208736,
},
["Dans les ténèbres"] = {
208737,
360319,
363275,
363276,
},
["Noyau chargé d’Emalon"] = {
208741,
208742,
},
["Corruption : ombres écrasantes"] = {
208748,
208860,
},
["Ping Player Health"] = {
208752,
208753,
},
["Invocation de traqueurs gangrenés"] = {
208757,
208758,
208759,
208761,
},
["Mutilateur"] = {
208762,
},
["Rédemption de Nobundo"] = {
208763,
208764,
},
["Mettre à jour le changement de phase et la disparition des invoqués (Créateur de démons)"] = {
208768,
},
["Fleur"] = {
208773,
211112,
226738,
226744,
226751,
226753,
228292,
},
["Rééquilibreurs élémentaires"] = {
208776,
208777,
},
["Aura de gardien d’élan"] = {
208781,
},
["Volonté nouvelle de Koltira"] = {
208782,
208783,
},
["PH - Essence Font Channeled While Moving"] = {
208785,
},
["Uvanimor le Disgracieux"] = {
208786,
208800,
},
["Masque de fête enchanté"] = {
208791,
208824,
1219468,
},
["Destruction d’arme prodigieuse : Griffes d’Ursoc"] = {
208792,
},
["Quand les rêves tournent au cauchemar - Abandon"] = {
208797,
208798,
208799,
},
["Aura de distorsion"] = {
208801,
208835,
},
["Corrosion de l’âme"] = {
208802,
212140,
},
["PH - Soothing Mist Channeling Causes Instant Cast Enveloping Mist"] = {
208804,
208805,
},
["Pierre runique"] = {
208811,
268500,
277867,
},
["Activation de la pierre runique"] = {
208815,
208816,
216204,
},
["Harnais de fortune"] = {
208817,
208820,
},
["Quest Credit for Speaking to Tyrande at Shala'nir"] = {
208818,
},
["Démence de Streten"] = {
208821,
208822,
},
["Stabilisateurs bioniques mo’arg"] = {
208826,
},
["Colère des demi-géants"] = {
208827,
},
["Colère gigantesque"] = {
208828,
},
["Geôlier"] = {
208831,
209593,
212275,
},
["Kill Credit: Crossroads Portal #2"] = {
208832,
},
["Find the Book Credit"] = {
208833,
},
["Speak to Khadgar Credit"] = {
208834,
},
["Formule : Dépeçage de Legion"] = {
208836,
},
["Breuvage impérial de Gai Plin"] = {
208837,
208840,
383700,
383701,
},
["Heurtoir en cascade"] = {
208838,
219026,
219027,
219028,
219046,
333939,
},
["Lire"] = {
208841,
240226,
278436,
464912,
},
["Cenedril, réflecteur de haine"] = {
208842,
},
["Gravé dans le temps"] = {
208861,
210745,
},
["Orbe de nuit"] = {
208862,
},
["Quitter le Puits de la nuit"] = {
208863,
208865,
208866,
208867,
225485,
},
["Application de la phase"] = {
208864,
336454,
342365,
},
["Aigreur sin’dorei"] = {
208868,
208871,
},
["Rituel de flamme"] = {
208873,
},
["Sens enchantés"] = {
208874,
},
["Lien runique"] = {
208876,
350212,
350213,
},
["Observation fondamentale"] = {
208878,
387035,
},
["Application du déclencheur de zone"] = {
208879,
},
["Don de Veri’thas"] = {
208881,
},
["Purification de pétrification"] = {
208883,
},
["Masque vaudou du chasseur des ombres"] = {
208884,
},
["Invocation d’élémentaire du temps - lente"] = {
208885,
211614,
},
["Invocation d’élémentaire du temps - rapide"] = {
208886,
211616,
},
["Invocation d’élémentaires du temps"] = {
208887,
},
["Régénération du chasseur des ombres"] = {
208888,
},
["Création de poussière de trahison"] = {
208889,
},
["Déni des demi-géants"] = {
208892,
},
["Kill Credit: Crossroads Portal #3"] = {
208894,
},
["Souliers de Marchesoir"] = {
208895,
},
["Enchantements d’Aubevent"] = {
208896,
},
["Enchantements d’Alynebraise"] = {
208897,
},
["Enchantements de Driana"] = {
208898,
},
["Harpe"] = {
208900,
},
["Mort d’élémentaire du temps - lente"] = {
208906,
},
["Menottes de carnage de Mannoroth"] = {
208908,
},
["Rage revitalisante"] = {
208909,
},
["Liens en arc de cercle"] = {
208910,
208915,
208918,
208924,
208930,
209023,
},
["Mort d’élémentaire du temps - rapide"] = {
208911,
},
["Vue de la sentinelle"] = {
208912,
208913,
},
["Changement de mode - Élémentaire du temps - lent"] = {
208914,
},
["Changement de mode - Élémentaire du temps - rapide"] = {
208916,
},
["Champ d'arrêt du temps"] = {
208917,
},
["Joel Proxmap Debug"] = {
208919,
},
["Kill Credit: \"Delivering the Goods\" Objective 2"] = {
208921,
},
["Kill Credit: \"Delivering the Goods\" Objective 3"] = {
208922,
},
["Mort certaine"] = {
208927,
213394,
},
["Totem des marées"] = {
208932,
209069,
233487,
},
["Rites du compétiteur"] = {
208934,
},
["Plaies brûlantes"] = {
208935,
222079,
372860,
},
["Puits de la nuit"] = {
208936,
},
["Irruption de flammes"] = {
208938,
},
["Libération de spores"] = {
208939,
208940,
},
["Tribune d’astromancien 1"] = {
208952,
},
["Tribune d’astromancien 2"] = {
208955,
},
["Boost 2.0 [All] - Begin Scenario"] = {
208956,
},
["Tribune d’astromancien 3"] = {
208957,
},
["Révélation des flammes"] = {
208958,
208959,
208960,
208961,
208962,
},
["Révélation du blizzard"] = {
208965,
208966,
208967,
208968,
208969,
},
["Dévolution"] = {
208973,
208974,
227067,
},
["Braise surpuissante"] = {
208978,
208979,
211111,
},
["Racines de Shaladrassil"] = {
208980,
233665,
},
["Alimentation de Shaladrassil"] = {
208981,
},
["Sacrifice de Loramus Thalipedes"] = {
209002,
},
["Invocation de Valeera"] = {
209003,
},
["Conversation 1: Mayruna"] = {
209004,
},
["Summon Time Elemental - Slow"] = {
209005,
},
["Summon Time Elemental - Fast"] = {
209007,
},
["Liste de formules : Enchantements de cape avancés"] = {
209009,
},
["Kill Credit: Crossroads Portal #4"] = {
209010,
},
["Liste de formules : Compagnons enchantés"] = {
209012,
},
["Liste de formules : Enchantements d’anneaux avancés"] = {
209015,
},
["Détonation gangrenée volatile"] = {
209019,
209024,
},
["Frappe de refoulement"] = {
209027,
355637,
355638,
},
["Changement de couche temporelle"] = {
209030,
},
["Liens de terreur"] = {
209032,
209034,
210449,
210451,
},
["Fortification"] = {
209033,
213340,
213341,
307231,
1271523,
},
["Frénésie du sang"] = {
209037,
378739,
407412,
1265063,
},
["Récupération du grain…"] = {
209039,
},
["Insigne de Ravenholdt"] = {
209041,
209043,
},
["Conversation 4: Solendra"] = {
209042,
},
["Conversation 3: Mythandros"] = {
209044,
},
["Conversation 2: Mardranel"] = {
209045,
},
["Consomption de Thal’kiel"] = {
209046,
211714,
211715,
211717,
},
["Owlkitten Perimeter (Spawn)"] = {
209048,
},
["Kill Credit: Crossroads Portal #5"] = {
209049,
},
["[DND] Start"] = {
209050,
},
["Porte distordue"] = {
209056,
209065,
},
["Aria d’Aviana"] = {
209057,
},
["Présence annonciatrice"] = {
209058,
281718,
},
["Réveil brutal"] = {
209059,
281719,
},
["Invocation de Val’zuun"] = {
209060,
209830,
},
["PH - Marked Shot Always Hits Current Target"] = {
209061,
},
["Vents d’Hyjal"] = {
209062,
209430,
},
["Plaisanteries d’Aviana"] = {
209064,
227139,
},
["Portail vers la citadelle Sombre-Sang"] = {
209066,
},
["Autoriser l’interruption de Voile du Cauchemar"] = {
209079,
},
["Kill Credit: Crossroads Portal #6"] = {
209081,
},
["Frappe souillante"] = {
209082,
},
["Détonation chimérique"] = {
209083,
209084,
209120,
},
["Trouble arcanique"] = {
209085,
},
["Ping Echeyakee"] = {
209096,
},
["Kill Credit: Rescue Echeyakee"] = {
209100,
},
["Éclats du Cauchemar"] = {
209115,
},
["Kill Credit: Rescue Regthar Deathgate"] = {
209119,
},
["Couche temporelle supérieure"] = {
209123,
},
["Seigneur de l’effroi"] = {
209127,
209142,
209148,
},
["Perturbé"] = {
209128,
},
["Porte de l’enfer"] = {
209129,
211325,
211326,
},
["Comet Test"] = {
209131,
},
["Wave FX"] = {
209132,
},
["Invocation de vague (centre)"] = {
209133,
},
["Cosmetic - Layline A"] = {
209137,
},
["Plouf"] = {
209138,
},
["Comètes"] = {
209141,
},
["Frappe aveuglante"] = {
209149,
},
["Séjour des Illidari : rayon de Jace vers la protection anti-démoniaque"] = {
209151,
},
["Summon Wave (Left)"] = {
209155,
},
["Summon Wave (Right)"] = {
209156,
},
["Assombrissement de l’âme"] = {
209158,
},
["Scène : entrée dans la salle du trône de Fumeron"] = {
209159,
},
["Souffle du serpent"] = {
209162,
272868,
272869,
285176,
285178,
},
["Temps ralenti"] = {
209165,
240479,
306431,
361426,
361427,
377267,
},
["Temps accéléré"] = {
209166,
306427,
361428,
361429,
415089,
},
["Pris dans la vague"] = {
209167,
},
["Singularité chronique"] = {
209168,
209169,
209170,
209171,
209172,
209174,
209186,
209187,
209433,
209500,
227794,
232974,
233009,
233010,
233011,
233012,
233013,
233064,
233065,
233066,
233067,
233068,
},
["Représailles du Gardien"] = {
209173,
211984,
},
["Déguisement - vertex"] = {
209175,
},
["Kill Credit: Crossroads Portal #7"] = {
209176,
},
["Rune interdite"] = {
209182,
209183,
209189,
},
["Éclaboussure de pilier"] = {
209184,
},
["Kill Credit: Rescue Tinkerer Sniggles"] = {
209185,
},
["Blessures maudites gangrenées"] = {
209190,
},
["Flag Daily Cooldown Tracking Quest"] = {
209197,
},
["Œil de Tyr"] = {
209202,
214856,
387174,
},
["Déguisement - phalène"] = {
209213,
},
["Déguisement - zhévra"] = {
209214,
},
["Soigner la fièvre"] = {
209215,
211353,
221988,
},
["Bastion de vérité"] = {
209216,
},
["Jugement sévère"] = {
209217,
},
["Consécration dans les flammes"] = {
209218,
379022,
},
["Vortex gangrené"] = {
209219,
},
["Défense inébranlable"] = {
209220,
270531,
270532,
311052,
311073,
},
["PH Dodging An Attack Generates Energy"] = {
209221,
209222,
},
["Dissipation des ombres"] = {
209223,
1227652,
},
["Détermination de la vérité"] = {
209224,
278076,
},
["Armure de foi"] = {
209225,
211903,
211905,
211912,
211913,
211914,
211915,
211916,
239295,
239296,
379017,
406101,
},
["Croisé vertueux"] = {
209226,
213570,
213571,
213572,
213573,
213574,
239293,
239294,
},
["End Cosmetic Combat Trigger"] = {
209227,
},
["Entraves de Bryndaor"] = {
209228,
209232,
},
["Sorti des ombres"] = {
209240,
},
["Bannissement vers Helheim"] = {
209241,
},
["Rayon delphurique"] = {
209242,
209244,
209246,
209248,
213716,
214278,
214295,
225654,
423628,
423634,
423635,
423636,
423746,
423771,
},
["Kill Credit: Defend Gold Road Tower"] = {
209243,
},
["Kill Credit: Rescue Erk"] = {
209253,
},
["Manchon de corne à boire"] = {
209256,
391370,
},
["Gangrène non confinée"] = {
209261,
},
["Caster Revamp - Precast Animation Test - Mage"] = {
209272,
},
["Caster Revamp - Precast Animation Test - Druid"] = {
209273,
},
["Caster Revamp - Precast Animation Test - Priest"] = {
209274,
},
["Caster Revamp - Precast Animation Test - Warlock"] = {
209275,
},
["Kilt mystique du maître des runes"] = {
209280,
209302,
},
["Sigils accélérés"] = {
209281,
},
["Summon NPC"] = {
209283,
291279,
294053,
299503,
299897,
300115,
334461,
},
["Sacrifice des justes"] = {
209285,
384820,
},
["Dungeon Workers Intro Rope"] = {
209286,
},
["Sombre ruine"] = {
209288,
209294,
225898,
},
["Long-voyant Nobundo"] = {
209289,
},
["Duplication"] = {
209291,
209296,
209297,
1259171,
1259173,
1259174,
1259175,
},
["Écho temporel"] = {
209292,
281328,
435263,
},
["Dispersion de la Lumière"] = {
209293,
},
["Déguisement - phénix"] = {
209303,
},
["Couche de glace"] = {
209304,
},
["Lame-Néant"] = {
209308,
},
["End Conversation"] = {
209310,
279115,
279117,
},
["Corde d’infinité"] = {
209311,
209316,
281263,
},
["Wave Event Intro Conversation"] = {
209312,
},
["Dungeon Workers Break Rope"] = {
209313,
209314,
},
["Consomption du Vide"] = {
209315,
209874,
243212,
250790,
1236610,
1247424,
},
["Braises gangrenées"] = {
209317,
209318,
226495,
226506,
226683,
449756,
},
["Purchase the Book Credit"] = {
209321,
},
["Rayon putride"] = {
209325,
209326,
},
["Douloureuses vérités"] = {
209331,
209332,
209341,
},
["Brume maudite"] = {
209333,
209339,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat B - Watcher"] = {
209335,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat A - Watcher"] = {
209337,
},
["Absorption de l’âme"] = {
209342,
209343,
255517,
},
["Fel Orb Cosmetic"] = {
209344,
},
["Canalisation d’orbe gangrené"] = {
209346,
},
["Worker Intro Convo"] = {
209347,
},
["Kill Credit: Defend Ratchet"] = {
209348,
},
["Boost 2.0 [Paladin+Priest] - Watch for Shield"] = {
209352,
},
["Boost 2.0 [Paladin+Priest] - On Shield"] = {
209353,
},
["Folie des grandeurs"] = {
209354,
},
["Large Blue Aura with Windfury Base"] = {
209355,
},
["Magie pure"] = {
209359,
},
["Intro Sequence Trigger"] = {
209363,
},
["Appel des Val’kyrs"] = {
209364,
209375,
350467,
350744,
351288,
351301,
351304,
355597,
355713,
417303,
417329,
417333,
},
["Spawn Cosmetics"] = {
209367,
214746,
240130,
241351,
241353,
245088,
249105,
263443,
295107,
297562,
301016,
302083,
345265,
346791,
},
["Frappe titubante"] = {
209370,
356234,
},
["Kill Credit: Rescue Wenikee Boltbucket"] = {
209373,
},
["Boss 01 Intro Convo"] = {
209374,
},
["Dévotion longanime"] = {
209376,
},
["Totem Furie-des-vents (passif)"] = {
209386,
},
["Corruption suintante"] = {
209387,
212855,
226471,
430179,
430183,
430186,
433067,
458017,
},
["Rempart de l’ordre"] = {
209388,
209389,
387740,
453043,
},
["Boss 01 Intro Ularogg Cast"] = {
209390,
},
["Kill Credit: Crossroads Portal #8"] = {
209391,
},
["Cachet de lien"] = {
209393,
319743,
327409,
},
["Boss 01 Intro Emerge"] = {
209394,
},
["Ame"] = {
209399,
323674,
},
["Ping de Yowlon - Toujours plus loin"] = {
209401,
},
["Kill Credit: Defend Oil Rig"] = {
209403,
},
["Magie scellée"] = {
209404,
225801,
225802,
225803,
},
["Intuition d’Oneth"] = {
209405,
209406,
},
["Suffisance d’Oneth"] = {
209407,
},
["Event Trigger w/Validator"] = {
209408,
},
["Orbe tombe-nuit"] = {
209410,
},
["Kill Credit - Arch-Desecrator Malithar"] = {
209411,
},
["Supprimer"] = {
209413,
257403,
262217,
262218,
276923,
449262,
1237887,
},
["PH - Ferocious Bite Refreshes Rake/Thrash Duration Below 25%"] = {
209414,
},
["Invocation de Serre-d’Étoile avec validation"] = {
209415,
},
["Ping de Mayruna avec validation"] = {
209416,
},
["Remède crin-de-rive"] = {
209418,
},
["Canalisation de shivan"] = {
209419,
},
["Protège-poignets détrempés de Vertepeau"] = {
209420,
209423,
},
["Canalisation de projectile shivan"] = {
209421,
},
["Invocation de Croc-d’Argent"] = {
209422,
},
["Dummy Ping Solendra and Mythandros"] = {
209424,
},
["Création de mortier et pilon"] = {
209425,
},
["Lancement du vaisseau fantôme"] = {
209428,
},
["Caster Revamp - Precast Animation Test - Right"] = {
209431,
},
["Caster Revamp - Precast Animation Test - Left"] = {
209432,
},
["Mains de flammes"] = {
209435,
},
["Cyclone de sang"] = {
209436,
},
["Sélecteur d’animation du lanceur de feux d’artifice"] = {
209437,
},
["Mains arcaniques"] = {
209438,
},
["Gouttelette de sang"] = {
209439,
209440,
209446,
},
["Infusion de cauchemar"] = {
209443,
209444,
},
["Canalisation de gangrefeu"] = {
209448,
212361,
},
["Voleur de têtes"] = {
209449,
260065,
},
["Banderoles du roi-soleil"] = {
209450,
},
["Capacité ultime de Kael’thas"] = {
209455,
},
["Globe de soins"] = {
209456,
},
["Se faire ramasser par Grash"] = {
209457,
},
["dummy string ID"] = {
209458,
},
["Rage interminable"] = {
209459,
},
["L’ouvrier regrette d’avoir lâché la corde"] = {
209461,
},
["Seul contre tous"] = {
209462,
},
["Apparition de tentacules"] = {
209464,
},
["Sang instable"] = {
209466,
209467,
},
["Toucher de corruption"] = {
209469,
1231982,
1293510,
1293546,
},
["Oculus instable"] = {
209470,
209475,
209486,
209491,
209503,
209505,
209506,
},
["Coups écrasants"] = {
209472,
},
["Massacreur de Tyr"] = {
209474,
209478,
378285,
378286,
420426,
},
["Détonation sauvage"] = {
209477,
},
["Salon aquatique"] = {
209479,
},
["Puissance de Thoradin"] = {
209480,
},
["Harpon valarjar"] = {
209482,
209488,
},
["Avance tactique"] = {
209483,
209484,
327832,
328334,
330961,
346528,
},
["Drain de magie"] = {
209485,
209490,
},
["Se faire piétiner"] = {
209487,
},
["Œil de Gul’dan surpuissant"] = {
209489,
211107,
211132,
211152,
221728,
221731,
},
["Abus de faiblesse"] = {
209494,
383162,
},
["Pointe terrifiante"] = {
209496,
},
["Pointe en fer resplendissante"] = {
209497,
},
["Pointe consacrée"] = {
209498,
},
["Pointe enflammée"] = {
209499,
},
["« La Gangrelique »"] = {
209501,
},
["Electrocutor"] = {
209502,
},
["Cosmétique : Immolation"] = {
209504,
},
["Fibrille d’âme"] = {
209507,
},
["Fibrille immaculée"] = {
209509,
},
["Marque aquatique"] = {
209510,
},
["Marque straszienne"] = {
209511,
},
["Énergie disruptrice"] = {
209512,
224572,
},
["Ver dévorant un cadavre"] = {
209513,
},
["Navarrogg bloque le passage"] = {
209517,
},
["Lanterne"] = {
209519,
322726,
},
["Arts ancestraux de tisse-brume"] = {
209520,
233502,
},
["[DNT] Cup Throw Missile"] = {
209521,
},
["[DNT] Cup Throw Summon"] = {
209522,
},
["Signal…"] = {
209523,
209524,
258830,
258831,
},
["Perpétuité"] = {
209526,
209530,
209547,
},
["Anarchie"] = {
209527,
},
["Lumière des Titans"] = {
209528,
209539,
209540,
378405,
378412,
},
["Invocation de Corruption sanguine gangrenée"] = {
209529,
},
["Alerte du guetteur - Conversation"] = {
209531,
},
["Market Intro Convo"] = {
209536,
},
["Faire signe au bateau"] = {
209537,
},
["Patience"] = {
209538,
},
["Toucher de Zakajz"] = {
209541,
209933,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat A - Watcher"] = {
209542,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat B - Watcher"] = {
209543,
},
["Immolation surpuissante"] = {
209546,
},
["Volonté du premier roi"] = {
209548,
209553,
},
["Brûlure persistante"] = {
209549,
425574,
425575,
},
["Boss Death Conversation"] = {
209552,
},
["Focalisation au combat"] = {
209554,
},
["Déclencher Boros"] = {
209555,
},
["Periodic Skeleton Summon 1"] = {
209556,
},
["Periodic Skeleton Summon 2"] = {
209557,
},
["Conversation: Gryan Stoutmantle"] = {
209558,
209875,
209970,
210021,
210201,
214092,
214102,
217624,
217625,
217630,
217631,
217633,
217635,
217638,
217639,
217653,
217654,
217657,
217658,
217660,
217661,
217662,
217663,
},
["Mesures défensives"] = {
209559,
},
["Imprégnation de bénédictions"] = {
209562,
209883,
},
["Étriers en démonium"] = {
209563,
209564,
233043,
},
["Sang vicié de Zakajz"] = {
209566,
209567,
209569,
},
["Libération exothermique"] = {
209568,
209571,
},
["Création d’une pierre de Tahu"] = {
209570,
},
["Enchaînement du Vide"] = {
209573,
209700,
},
["Échec de l’emote à destination d’un personnage-joueur"] = {
209575,
227053,
},
["Utiliser - Bonne tombe"] = {
209576,
},
["Brise-guerre"] = {
209577,
214870,
262161,
404529,
405698,
1223103,
1223108,
1223110,
},
["Allonge de Strom’kar"] = {
209579,
209732,
209733,
},
["Sort"] = {
209580,
311916,
1288824,
},
["Debug Speed Boost"] = {
209581,
},
["Approche du ver - Conversation"] = {
209582,
},
["Thé de focalisation zen"] = {
209584,
468430,
},
["Kill Credit: \"Estate Jewelry: Fascinating Fascinators\""] = {
209585,
},
["Invocation d’un molosse de Hel"] = {
209586,
},
["Temps compressé"] = {
209590,
209591,
209594,
},
["Temporalysie"] = {
209595,
209596,
209623,
},
["Explosion convergente"] = {
209597,
209598,
209599,
},
["Gangreseigneur"] = {
209600,
209601,
212292,
},
["Jaillissement de lames"] = {
209602,
209613,
209667,
211335,
211337,
},
["Jonc en opale royale"] = {
209603,
209606,
209609,
},
["Pendentif en opale royale"] = {
209604,
209607,
209610,
},
["Bague en rubistre"] = {
209605,
209608,
209611,
},
["Image de vent"] = {
209614,
},
["Ablation"] = {
209615,
325029,
},
["Cadence infernale"] = {
209617,
209618,
226067,
},
["Armure démolie"] = {
209619,
},
["Récurrence"] = {
209620,
209621,
344740,
1309148,
1309150,
1309151,
},
["Psychose cauchemardesque"] = {
209622,
},
["Boss 03 Intro Mystic Cast"] = {
209625,
},
["Révélation d’Akaari"] = {
209626,
},
["Summon Creep Area Trigger"] = {
209627,
209631,
209734,
209735,
209880,
209889,
209916,
209917,
210178,
210179,
210404,
210405,
211806,
216126,
216127,
219165,
232868,
234690,
234691,
264691,
272750,
272751,
281849,
300118,
300119,
312475,
312476,
326000,
326001,
351051,
351052,
},
["Trombe perçante"] = {
209628,
209630,
209671,
209675,
210534,
},
["Boss 03 Intro Convo"] = {
209629,
},
["Aller à Dalaran"] = {
209633,
209634,
},
["Inquisiteur"] = {
209637,
212293,
},
["Conversation - Tomb Corruption - Precast"] = {
209638,
},
["Conversation - Pummeling Tendrils"] = {
209639,
},
["Conversation - Pummeling Tendrils - Precast"] = {
209640,
},
["Boss 03 Intro Emerge"] = {
209641,
},
["Boss 03 Intro Eats Mystic"] = {
209642,
},
["Bouée en tellurium"] = {
209645,
},
["Summon Orik 1"] = {
209652,
},
["Summon Orik 2"] = {
209653,
},
["Summon Orik 3"] = {
209654,
},
["Summon Tahu 1"] = {
209655,
},
["Summon Tahu 2"] = {
209656,
},
["Summon Tahu 3"] = {
209657,
},
["Broyage de masse d’aethril"] = {
209658,
},
["Broyage de masse de songefeuilles"] = {
209659,
},
["Broyage de masse de vulpilles"] = {
209660,
},
["Broyage de masse de fjarnskaggl"] = {
209661,
},
["Broyage de masse de roses lumétoiles"] = {
209662,
},
["Summon Gorvold 1"] = {
209663,
},
["Broyage de masse de gangrèches"] = {
209664,
},
["Summon Gorvold 2"] = {
209665,
},
["Summon Gorvold 3"] = {
209666,
},
["Je suis Sharas’dal, sceptre des marées"] = {
209668,
},
["Ravaudage du filtre - prendre les breuvages et le tissu"] = {
209669,
},
["Kill Credit: \"Estate Jewelery: A Braggart's Brooch\""] = {
209673,
},
["Maelström tranchant"] = {
209676,
209678,
209741,
209742,
214980,
214985,
},
["Course folle"] = {
209679,
209681,
392932,
392933,
392934,
},
["Conversation - Ghost Vrykul Ritual"] = {
209680,
},
["Navarrogg saute dans le trou"] = {
209682,
},
["Sharas’dal, sceptre des marées"] = {
209684,
209685,
},
["Kill Credit: Galius Miremoore"] = {
209686,
},
["DH_Template_Basic"] = {
209688,
},
["Druide de la Griffe"] = {
209690,
215200,
215202,
215203,
439460,
},
["Exosquelette chromatique"] = {
209691,
},
["Saccager !"] = {
209694,
209697,
210972,
263571,
1251429,
},
["Confession forcée"] = {
209695,
328330,
328331,
},
["Boss 04 Intro Convo"] = {
209698,
},
["Boss 04 Defeated Convo"] = {
209702,
},
["Vrykul Ghost Scene"] = {
209705,
},
["Coeur de givre"] = {
209707,
209721,
},
["Lien de ruse"] = {
209712,
209713,
},
["Lien de cruauté"] = {
209717,
209719,
},
["Invocation d’un écureuil du Cauchemar"] = {
209724,
},
["Complete Scene - Vrykul Ghost Scene"] = {
209726,
},
["Protecteur du Bosquet"] = {
209730,
209731,
},
["Invocation de Boros"] = {
209737,
209845,
217789,
},
["Akaari Empowerment FX"] = {
209739,
},
["Aura de sélénien"] = {
209740,
209746,
},
["Conversation du portail de retour"] = {
209743,
},
["Flammes revigorantes"] = {
209744,
209745,
},
["Laminer"] = {
209755,
209757,
209764,
209768,
295445,
302279,
},
["Tome gangrené"] = {
209756,
211082,
},
["Purification…"] = {
209765,
209767,
234079,
234080,
},
["Morsure de Gueulétripe"] = {
209782,
209783,
209784,
209786,
220901,
426591,
426592,
426593,
1269217,
1269674,
1309274,
1309309,
},
["Flèche givrante"] = {
209789,
209790,
},
["T.N.T."] = {
209793,
},
["Ping NPCs for Defeat"] = {
209796,
},
["Crocs du Dévoreur"] = {
209809,
209810,
209816,
209817,
209818,
209819,
},
["Arcane Shield State (Pink)"] = {
209811,
},
["Ping Azuregos"] = {
209821,
},
["Lueur"] = {
209826,
320177,
320184,
1266503,
},
["Ecrabouillage de jeune araignée"] = {
209828,
},
["Piétinement de jeune araignée"] = {
209829,
246449,
311575,
},
["Arcane Web Beam (Boss)"] = {
209833,
},
["Arcane Web Beam (Trash)"] = {
209834,
},
["Ame d’Akaari"] = {
209835,
209836,
209837,
212204,
},
["Diffusion brûlante"] = {
209839,
},
["Arrivée de Boros"] = {
209844,
},
["Barrage glacé"] = {
209846,
209847,
209848,
210996,
211001,
211003,
},
["Cancel Boros"] = {
209850,
},
["Blessure nécrotique"] = {
209858,
223929,
233409,
356528,
357610,
458212,
},
["Panache volcanique"] = {
209860,
209861,
209862,
357707,
357708,
371789,
},
["Force de la gravité"] = {
209863,
209864,
209865,
209866,
},
["Vent de travers"] = {
209867,
209868,
216748,
216749,
},
["Cristaux du chariot de mine"] = {
209876,
},
["Doug Test - Teleport"] = {
209877,
},
["Custom AI - Player Aura"] = {
209878,
},
["Time Elemental Dies - Slow"] = {
209881,
},
["Time Elemental Dies - Fast"] = {
209882,
},
["Création de cheveu de Khadgar"] = {
209886,
},
["Plateau - homme"] = {
209887,
216452,
},
["Course de l’entrée"] = {
209888,
},
["Abandon Quest - Prot Paladin"] = {
209890,
209891,
},
["Invocation de contenant actif"] = {
209894,
},
["Force Cast Summon Vessel"] = {
209896,
},
["Masque de serviteur"] = {
209898,
},
["Plateau - femme"] = {
209901,
216450,
},
["Sacrifice du fanatique"] = {
209902,
209906,
},
["Fixer Grash"] = {
209903,
},
["Disparition des cauchemars"] = {
209909,
},
["Essence des cauchemars"] = {
209915,
},
["Brise-magma"] = {
209920,
209921,
209926,
209930,
216368,
},
["Canalisation de cauchemar"] = {
209925,
225565,
},
["Globule (cosmétique)"] = {
209927,
},
["Cauchemar rampant"] = {
209928,
},
["Globules d’eau"] = {
209929,
209931,
209935,
209937,
209938,
209939,
209998,
},
["Invocation de globules d’eau"] = {
209934,
},
["Poigne du Cauchemar"] = {
209941,
212240,
},
["Faire sortir les alliés des globules d’eau"] = {
209942,
},
["Scenario - Summon Orik 1"] = {
209943,
},
["Invocation de Lespin"] = {
209944,
},
["Scenario - Summon Orik 2"] = {
209945,
},
["Scenario - Summon Orik 3"] = {
209946,
},
["Défiance de Rana"] = {
209949,
},
["Scenario - Summon Cato 1"] = {
209952,
},
["Scenario - Summon Cato 2"] = {
209953,
},
["Scenario - Summon Cato 3"] = {
209954,
},
["Summon Lespin Flunky 1"] = {
209955,
},
["Summon Lespin Flunky 2"] = {
209956,
},
["Forme de voyage : cerf"] = {
209959,
},
["Conversation : Gryan Roidemantel"] = {
209961,
},
["Libération de Sylendra"] = {
209962,
},
["Mur en cristal - collision"] = {
209963,
209964,
},
["Apparition de sang"] = {
209965,
209966,
255471,
},
["Impulsion ablative"] = {
209971,
},
["LOS Blocker"] = {
209972,
209974,
},
["Explosion ablative"] = {
209973,
211799,
},
["Tient un verre de vin"] = {
209976,
},
["Examen de l’autel de Malorne"] = {
209977,
},
["Invocation de Broll Mantelours"] = {
209978,
210183,
212687,
},
["Contrôle des pensées"] = {
209983,
},
["Poussière de mana préparée"] = {
209988,
},
["Mot de pouvoir : Expiation"] = {
209990,
},
["Exit Elevator (Cancel Scene)"] = {
209992,
},
["Cancel Execute Bar"] = {
209996,
},
["S’asseoir sur la chaise"] = {
210001,
210518,
271243,
279054,
},
["Pointes acérées"] = {
210003,
},
["General Trigger 46 to Hunter NPCs"] = {
210006,
},
["Élixir tellurique fortifié"] = {
210007,
},
["General Trigger 98 to Boss"] = {
210009,
},
["Maintien de Boros"] = {
210010,
},
["Activation de Boros"] = {
210011,
},
["Le salut venu des cieux"] = {
210016,
},
["Orbe percetrame"] = {
210022,
210023,
210024,
210275,
210577,
210578,
210581,
210582,
210588,
210589,
210591,
210592,
211618,
213739,
213955,
213956,
225655,
228944,
228949,
1261444,
},
["Scenario - Summon Orik 1a"] = {
210036,
},
["Scenario - Summon Cato 1a"] = {
210043,
},
["Azshara's Power - Abandon Teleport"] = {
210044,
},
["Azshara's Power - Abandon"] = {
210045,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat A - Watcher"] = {
210051,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat B - Watcher"] = {
210052,
},
["Bénédiction de protection supérieure"] = {
210054,
210059,
},
["Set Self to Slumbering Nightmare Phase"] = {
210058,
},
["NPCs Jumps Down Hole of Dungeon Intro"] = {
210061,
},
["Remplacer l’insigne"] = {
210062,
},
["Personnage-joueur accrédité"] = {
210063,
212420,
},
["Pénétrer dans la salle des Ombres"] = {
210064,
212422,
},
["Téléportation : Hinterlands"] = {
210066,
},
["Canalisation cosmétique d’âme en peine de mana"] = {
210069,
},
["Boost 2.0 [Warlock] - Pause Regen & Burn Mana"] = {
210070,
},
["_JKL - Live update crash test"] = {
210071,
},
["_JKL - live update crash test 2"] = {
210072,
},
["Téléportation : Féralas"] = {
210073,
},
["Énergie ancienne"] = {
210075,
},
["Passer la téléportation d’arrivée"] = {
210076,
},
["Suppression du sceau d’Ysondre"] = {
210078,
},
["Jorach invoqué"] = {
210082,
},
["Fusée de mamie"] = {
210084,
},
["Before We're Overrun: Doom Commander Beliash Dies 01"] = {
210087,
},
["Before We're Overrun: Taking Power 02"] = {
210091,
},
["Ping Illidari"] = {
210096,
},
["Clé de la porte de la cellule"] = {
210097,
},
["Jace Darkwaver Credit"] = {
210098,
},
["General Trigger 10 to Allies"] = {
210100,
},
["Hidden No More: Fel Lord Caza Dies 01"] = {
210101,
},
["Marchandises"] = {
210106,
211129,
},
["Hidden No More: Taking Power 02"] = {
210107,
},
["General Trigger 16 to Allies"] = {
210111,
},
["Emperor's Gift - Abandon"] = {
210114,
},
["Emperor's Gift - Abandon Teleport"] = {
210115,
},
["Broyage de masse de graines d’yseralline"] = {
210116,
},
["Shadowy Ghost Visual V2"] = {
210118,
},
["Leurre cône de froid"] = {
210120,
},
["Examen de l’indice 2"] = {
210123,
},
["Leurre Éclair de givre"] = {
210127,
},
["Lanterne luminescente"] = {
210129,
211095,
},
["Charge broyante"] = {
210131,
272272,
277530,
288518,
1255712,
1256086,
1257330,
1299674,
1299675,
1299676,
1299677,
1299679,
},
["Garde de Vérité"] = {
210132,
210133,
},
["Mains de vent"] = {
210140,
},
["Xavius tient les larmes"] = {
210142,
},
["Traces de pas : invisibles"] = {
210149,
},
["Vomi toxique"] = {
210150,
210159,
210164,
210166,
217828,
217851,
224719,
},
["Balayage mortel"] = {
210152,
210153,
210155,
334107,
393054,
393055,
},
["Footprints: See Aura"] = {
210163,
},
["Créer une boisson lunastre"] = {
210169,
},
["Kill Credit: Choose a Sixth"] = {
210174,
210175,
},
["Quitter la salle des Ombres"] = {
210176,
212425,
},
["Bouclier à pointes"] = {
210177,
213512,
277505,
},
["Téléportation vers Niskara"] = {
210180,
},
["Reconstitution du conseil"] = {
210181,
},
["Flamme bleue spéciale"] = {
210182,
},
["Invocation de Rana Hautsabot"] = {
210185,
210186,
},
["Abandonner"] = {
210188,
244753,
270440,
301903,
305283,
320849,
344491,
349108,
363512,
363513,
363862,
363863,
365525,
365526,
366630,
366637,
367566,
},
["Ailes de la Légion"] = {
210189,
},
["Forme du Vide 4"] = {
210196,
},
["Forme du Vide 3"] = {
210197,
},
["Forme du Vide 2"] = {
210198,
},
["Forme du Vide 1"] = {
210199,
},
["Puanteur infecte"] = {
210202,
},
["Niveau d’insanité 1"] = {
210203,
},
["Niveau d’insanité 2"] = {
210204,
},
["Infested Mind - Immunity Aura"] = {
210207,
},
["Invocation d’un veilleur de la nuit"] = {
210208,
210209,
210210,
210211,
},
["Disparition de glyphe"] = {
210212,
},
["Fracassant"] = {
210213,
210214,
289302,
289316,
},
["Cosmétique - Canalisation d’esprit de Tahu"] = {
210218,
},
["Conversation: Ritssyn's Speech"] = {
210221,
},
["Acclamer"] = {
210224,
216474,
241842,
387703,
418836,
419063,
453793,
453801,
453807,
466499,
},
["General Trigger 15 to Allies"] = {
210225,
},
["Décharge cauchemardesque"] = {
210227,
210234,
210236,
},
["Crochets dégoulinants"] = {
210228,
210229,
269788,
1280934,
1280935,
},
["Rémanence"] = {
210238,
},
["Téléportation vers Ulduar"] = {
210240,
292589,
},
["Toile de souffrance"] = {
210242,
210245,
210254,
215288,
215300,
215303,
215307,
218656,
233485,
},
["Conversation: Golarb's Speech"] = {
210244,
},
["Tenir Kaya"] = {
210246,
},
["Disparition de tous les sujets"] = {
210247,
},
["Neutraliser le relais"] = {
210253,
},
["Bénédiction de sanctuaire"] = {
210256,
},
["Neutralisé"] = {
210257,
350270,
},
["Paralysie du Vide"] = {
210258,
},
["General Trigger 20 to Allies"] = {
210259,
},
["Croissance arcanique"] = {
210260,
},
["Mort cauchemardesque"] = {
210262,
},
["Purifier l’esprit"] = {
210263,
210266,
262350,
267598,
426213,
440012,
},
["Corruption manifeste"] = {
210264,
},
["Mélange de pigments"] = {
210267,
},
["Boss Reveal Scene: Prot Paladin"] = {
210269,
},
["Parchemin détrempé"] = {
210270,
211087,
},
["Cancel/Complete Scene - Prot Paladin Boss Reveal"] = {
210271,
},
["Protections anciennes"] = {
210272,
226021,
227115,
227116,
302664,
},
["Poudre fermepatte"] = {
210274,
210276,
210381,
},
["Ciel du Cauchemar"] = {
210278,
},
["Cauchemars rampants"] = {
210279,
210280,
},
["Début de la transformation en araignée"] = {
210284,
},
["Invocation d’horreur cauchemardesque"] = {
210289,
},
["Ronces du Cauchemar"] = {
210290,
210311,
210312,
210315,
210316,
210331,
210337,
214308,
225808,
},
["Transformation en araignée"] = {
210292,
226055,
228523,
},
["Transformation en oiseau"] = {
210293,
226039,
228513,
},
["Faveur divine"] = {
210294,
210303,
460422,
1270916,
},
["Interagir"] = {
210295,
217187,
223975,
233554,
243909,
265713,
266291,
268294,
268714,
268728,
270234,
271444,
274094,
274158,
274486,
274512,
275855,
282066,
282076,
282185,
282402,
283114,
287191,
287484,
295016,
299901,
304602,
304855,
309682,
310211,
318063,
320306,
320472,
324738,
325308,
328047,
329861,
334096,
337586,
340534,
340560,
343797,
346995,
347634,
349843,
363428,
363433,
363435,
363438,
363439,
369455,
382790,
415507,
427128,
472730,
},
["Cycle d’Insanité"] = {
210297,
},
["Boost 2.0 [Hunter|Beast] - Set CD for BW for practice"] = {
210298,
},
["Forme du Vide de base"] = {
210299,
},
["Un cercle toujours vaillant - Abandon et téléportation"] = {
210300,
},
["Un cercle toujours vaillant - Abandon"] = {
210301,
},
["Champ de ronces"] = {
210302,
},
["Transport de blessés"] = {
210304,
},
["Méga-canalisation de givre"] = {
210306,
},
["Forme de sombraile"] = {
210308,
},
["Dissipation de transformation"] = {
210309,
},
["Golden Ghost Visual V2"] = {
210310,
},
["Transe du Crépuscule"] = {
210313,
},
["Vengeance personnelle"] = {
210318,
},
["Béhémoth de marée tué"] = {
210325,
},
["Forme d’arachnide"] = {
210326,
226020,
},
["Rampantes des toiles"] = {
210327,
210644,
224833,
},
["Vandalisme"] = {
210329,
210330,
},
["Glyphe du caméléon farouche"] = {
210333,
225532,
},
["Le caméléon farouche"] = {
210334,
},
["Épines d’effroi"] = {
210340,
210342,
210601,
},
["Floraison automnale"] = {
210343,
},
["Recette : Glyphe de flammes crépitantes"] = {
210344,
},
["Aura d’Épines d’effroi"] = {
210346,
},
["Invocation de chaton de mana"] = {
210348,
},
["Sujet : Zen’tabra"] = {
210349,
},
["Sujet : Naralex"] = {
210350,
},
["Sujet : Broll Mantelours"] = {
210351,
},
["Sujet : Sylendra Chanteclairière"] = {
210352,
},
["Rejoindre le groupe - Jace"] = {
210353,
212211,
},
["Sujet : Luisaile"] = {
210354,
},
["Sujet : Mylune"] = {
210355,
},
["Sujet : Hamuul Totem-Runique"] = {
210356,
},
["Sujet : Remulos"] = {
210357,
},
["Retour à Dalaran"] = {
210358,
210359,
210360,
211980,
213022,
},
["Déclencheur général 99 pour les alliés"] = {
210364,
},
["Invisibilité ?"] = {
210365,
},
["Incantation initiale de transformation en oiseau"] = {
210366,
},
["Attraper une jeune araignée"] = {
210367,
},
["Avant l’aube"] = {
210378,
210391,
},
["Assaut de la Lumière"] = {
210379,
212629,
},
["Tourment récurrent"] = {
210382,
210384,
210386,
210387,
210406,
210409,
210445,
210456,
210458,
211258,
211259,
211260,
211261,
225653,
},
["Suis-moi, adorable petite créature"] = {
210389,
210390,
},
["Invocation d’un captif flétri"] = {
210392,
},
["Invocation d’un dragon féerique"] = {
210393,
},
["Flacon empoisonné"] = {
210397,
},
["Cloué au sol"] = {
210399,
},
["Retire la flèche…"] = {
210402,
},
["Transformation de Zeryxia"] = {
210403,
},
["Return of the Light - Abandon Teleport"] = {
210419,
},
["Invocation d’actrice - Anarys"] = {
210420,
},
["Pris au dépourvu"] = {
210421,
},
["Destruction d’arme prodigieuse : Prêtre Sacré"] = {
210423,
},
["Return of the Light - Abandon"] = {
210424,
},
["Breuvage du rêve d’Ysera"] = {
210427,
},
["Téléportation : Trône du Crépuscule"] = {
210431,
},
["Invocation d’acteur d’Anarys - homme"] = {
210432,
},
["Téléportation : profondeurs du Crépuscule"] = {
210434,
},
["Appel de guetteur de nuit vigilant"] = {
210435,
},
["Appel de guetteur de nuit aux pieds plats"] = {
210436,
},
["Téléportation jusqu’au personnage-joueur"] = {
210438,
466149,
466150,
},
["Arrêtez Gul’dan ! : mort de Pilon 01"] = {
210439,
},
["Muln Rageterre"] = {
210443,
},
["End of Phase 2"] = {
210457,
},
["Arrêtez Gul’dan ! : absorption de pouvoir 02"] = {
210461,
},
["Soutenir Jace"] = {
210468,
},
["Activer le cristal"] = {
210469,
},
["heal10"] = {
210470,
},
["Objective 2 Complete"] = {
210474,
},
["Start Phase 3"] = {
210475,
},
["Roi de l’évasion"] = {
210476,
},
["Join the Party - Boja"] = {
210481,
212214,
},
["Forged in Fire: Immolanth Dies 01"] = {
210483,
},
["Forged in Fire: Taking Power 02"] = {
210486,
},
["Between Us and Freedom: Bastillax Dies 01"] = {
210493,
},
["Between Us and Freedom: Bastillax Dies 02"] = {
210496,
},
["Between Us and Freedom: Taking Power 02"] = {
210500,
},
["Puissance démoniaque"] = {
210508,
265273,
281870,
1276788,
},
["Marksman Temp Quiver Passive"] = {
210509,
},
["Holy Paladin Temp Libram Passive"] = {
210510,
},
["Objective 3 Boss Slain Convo"] = {
210511,
},
["Phase 3 - Boss Defeated"] = {
210512,
},
["Invocation de prisonnier de la garde de la Lune"] = {
210513,
},
["Activation de l’objet gangrené"] = {
210514,
},
["Capture de mana"] = {
210516,
},
["Invocation de boss de quête d’Anarys - homme"] = {
210521,
},
["Invocation de boss de quête d’Anarys - femme"] = {
210522,
},
["Dynamisation de gardien"] = {
210523,
},
["Empoisonné !"] = {
210524,
},
["Lever son verre"] = {
210531,
},
["Éruption de l’ombre"] = {
210541,
221732,
221734,
330106,
330299,
330456,
444269,
467936,
},
["Rallier les veilleurs de la nuit"] = {
210543,
210554,
},
["Esprit galvanisé"] = {
210544,
210549,
},
["Ping for Anarys Male"] = {
210545,
},
["Perte d’efficacité d’Orbe percetrame"] = {
210546,
},
["Aile tranchante"] = {
210547,
210553,
212842,
212853,
222140,
222142,
222143,
228743,
232747,
317908,
319275,
},
["Condition Aura"] = {
210548,
212732,
328044,
329045,
333934,
338281,
342029,
342030,
},
["Rituel de la Nature"] = {
210552,
},
["Instinct affûté"] = {
210557,
},
["Create Shipment - Troop - Warlock - Acolyte - Black Harvest Initiate"] = {
210560,
},
["Formation de soldats - Démoniste A - Acolytes de la Moisson noire"] = {
210562,
},
["Create Shipment - Troop - Warlock - Imp - Imp"] = {
210565,
},
["Build Troop - Imp - Imp"] = {
210566,
},
["Formation de soldats - Démoniste - Gangregardes"] = {
210567,
},
["Création d’envoi - Soldats - Démoniste - Gangregardes"] = {
210568,
},
["Crocs acérés"] = {
210570,
268803,
268816,
270836,
},
["Puissance farouche"] = {
210571,
},
["Couper l’arbre"] = {
210574,
210586,
},
["Énergie d’Ashamane"] = {
210579,
210583,
},
["Invocation d’ours"] = {
210585,
},
["Ping for Anarys Female"] = {
210587,
},
["Lacérer les chairs"] = {
210593,
},
["Aura de gardien d’Anarys"] = {
210596,
},
["Ménage de printemps"] = {
210598,
},
["Click Me Cosmetic"] = {
210599,
},
["Sécurisé"] = {
210600,
},
["Mande-flots de prétorien"] = {
210604,
},
["Balayer la cour"] = {
210605,
},
["Focalisateur de Jonat l’Ancien"] = {
210606,
},
["Focalisation de Jonat"] = {
210607,
},
["Chants de bataille"] = {
210608,
210653,
},
["En manque de mana"] = {
210615,
},
["Cauchemars destructeurs"] = {
210617,
210619,
216757,
},
["Porte d’émeraude"] = {
210625,
},
["Chants de paix"] = {
210626,
210654,
},
["Chants de la Légion"] = {
210628,
210656,
},
["Volonté inébranlable de Muze"] = {
210632,
},
["Bénédiction d’Aessina"] = {
210633,
},
["Coup de panne"] = {
210635,
},
["Racines endurcies"] = {
210638,
},
["Maîtrise des totems"] = {
210643,
226772,
262395,
333925,
},
["Plaie arcanique"] = {
210645,
},
["Discours de Malorne"] = {
210647,
},
["Tisse-tempête"] = {
210648,
},
["Protection d’Ashamane"] = {
210650,
210655,
213557,
214274,
},
["Totem d’orage"] = {
210651,
210652,
262396,
262397,
304673,
382765,
},
["Totem de braise"] = {
210657,
210658,
262398,
262399,
},
["Totem de vent arrière"] = {
210659,
210660,
262400,
262401,
},
["Flux instable"] = {
210662,
232072,
},
["Epervière boréale"] = {
210665,
},
["Ekospectre, créateur de mondes"] = {
210667,
},
["Petit hibou gardien"] = {
210669,
},
["Œil éteint"] = {
210671,
},
["Œil haineux"] = {
210672,
},
["Œil d’inquisition"] = {
210673,
},
["Jeune dragonnet du Rêve"] = {
210674,
},
["Jeune dragonnet de cauchemar"] = {
210675,
},
["Rossée d’ombre"] = {
210676,
210686,
210687,
},
["Méduse des égouts"] = {
210677,
},
["Porcelet à crête dorsale"] = {
210678,
},
["Porcelet brun"] = {
210679,
},
["Porcelet noir"] = {
210680,
},
["Porcelet thaumaturgique"] = {
210681,
},
["Robot d’alarme"] = {
210682,
},
["Bling-o-tron de contrefaçon"] = {
210683,
},
["Fixer une cible aléatoire"] = {
210685,
210744,
210746,
},
["Rejeton rouge"] = {
210690,
},
["Rejeton de ligne tellurique"] = {
210691,
},
["Rejeton violet"] = {
210692,
},
["Rejeton jaune"] = {
210693,
},
["Bébé noble-bois"] = {
210694,
},
["Val’kyr solnée"] = {
210695,
},
["Wyrmie Langkins"] = {
210697,
},
["Jeune hippo céleste"] = {
210698,
},
["Jeune gangroptère"] = {
210699,
},
["Jeune corgi"] = {
210701,
},
["Morsure d’Ashamane"] = {
210702,
},
["Etranglement d’ombre"] = {
210703,
},
["Déchirure d’Ashamane"] = {
210705,
224435,
},
["Étripage"] = {
210706,
374135,
374892,
385363,
439037,
474201,
1231311,
1242286,
1251585,
1303333,
},
["Ping Shae"] = {
210708,
},
["Furie-de-glace"] = {
210714,
462816,
462818,
},
["Jugement sacré"] = {
210715,
210718,
},
["Frénésie d’Ashamane"] = {
210722,
210723,
214843,
217363,
217364,
},
["Rituel de déliement"] = {
210724,
210763,
210768,
},
["Toucher des magi"] = {
210725,
210824,
210833,
321507,
343215,
},
["Marque d’Aluneth"] = {
210726,
211056,
211076,
211088,
214849,
224968,
},
["Pas si vite"] = {
210730,
210732,
},
["T’uure"] = {
210733,
210734,
},
["Phase 2 - Crystal Destroyed"] = {
210735,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat A - Watcher"] = {
210736,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat B - Watcher"] = {
210737,
},
["Introduction"] = {
210739,
397762,
},
["Tempête statique"] = {
210747,
210748,
210749,
},
["Aspect du renard"] = {
210751,
1219162,
1223907,
},
["Aspect du faucon-dragon"] = {
210752,
},
["Aspect du singe"] = {
210753,
435533,
},
["Aspect de la vipère"] = {
210754,
},
["Aspect du faucon de fer"] = {
210759,
},
["Frappe runique"] = {
210764,
274773,
316239,
},
["Cosse cauchemardesque"] = {
210766,
},
["Warm Up For Holy Paladin Acquisition Scenario"] = {
210769,
},
["Rituel des marées"] = {
210773,
210876,
},
["Abandon Quest - Holy Paladin"] = {
210779,
210784,
},
["Pire cauchemar"] = {
210780,
210786,
},
["Ombres distordues"] = {
210792,
210850,
210863,
210864,
210877,
214434,
221869,
316632,
316642,
316644,
316645,
316647,
316648,
316652,
341629,
342015,
},
["Tonnerre levant"] = {
210804,
},
["Irrégularité temporelle"] = {
210805,
383243,
},
["Irrégularité temporelle !"] = {
210808,
371736,
},
["Aura d’eau"] = {
210809,
},
["Recette : Broyage de masse de graines d’yseralline"] = {
210810,
},
["Recette : Broyage de masse d’aethril"] = {
210811,
},
["Recette : Broyage de masse de songefeuilles"] = {
210812,
},
["Recette : Broyage de masse de vulpilles"] = {
210813,
},
["Recette : Broyage de masse de fjarnskaggl"] = {
210814,
},
["Recette : Broyage de masse de roses lumétoiles"] = {
210815,
},
["Recette : Broyage de masse de gangrèches"] = {
210816,
},
["Invocation d’échelle"] = {
210821,
},
["Séismes du rituel des marées"] = {
210823,
},
["Final Boss Defeated Convo"] = {
210828,
},
["Pêche de la Légion"] = {
210829,
},
["Final Boss Convo Complete"] = {
210834,
},
["Pieds sur le site"] = {
210837,
},
["Generic Solo Experience Confirmation Dialogue"] = {
210839,
},
["Souillure de Razelikh"] = {
210840,
337544,
},
["Ping Ly'leth 03"] = {
210843,
},
["Remettre un os en place"] = {
210849,
211926,
221991,
},
["Création d’envoi - Soldats - Mage - Apprenti"] = {
210851,
},
["Drapés d’Achérus"] = {
210852,
210862,
},
["Assaut élémentaire"] = {
210853,
},
["Focalisation du gardien serpent"] = {
210855,
247571,
},
["Gardien serpent de Vol’jin"] = {
210858,
},
["Blessure gangrenée"] = {
210860,
},
["Espauliers de maître des runes"] = {
210867,
},
["Texte d’invocation"] = {
210871,
210872,
},
["Impulsion chargée"] = {
210875,
355584,
},
["Formation de soldats - Mage - Élémentaires d’eau"] = {
210878,
},
["Formation de soldats - Mage - Apprenti"] = {
210881,
},
["Build Troop - Mage C"] = {
210882,
},
["Formation de soldats - Chevalier de la mort - Goules"] = {
210883,
},
["Formation de soldats - Chevalier de la mort - Chevaliers d’ébène"] = {
210884,
},
["Build Troop - Death Knight C"] = {
210885,
},
["Formation de soldats - Chasseur de démons - Guerriers cendrelangues"] = {
210886,
},
["Formation de soldats - Chasseur de démons - Adepte illidari"] = {
210887,
},
["Build Troop - Demon Hunter C"] = {
210888,
},
["Formation de soldats - Druide - Dryades"] = {
210889,
},
["Formation de soldats - Druide - Druide de la Griffe"] = {
210890,
},
["Corne de Jale"] = {
210891,
210983,
},
["Formation de soldats - Druide - Gardiens du Bosquet"] = {
210892,
},
["Formation de soldats - Chasseur - Archers"] = {
210893,
},
["Formation de soldats - Chasseur - Pisteurs"] = {
210894,
},
["Build Troop - Hunter C"] = {
210895,
},
["Formation de soldats - Paladin - Ecuyers de la Main d’argent"] = {
210898,
},
["Formation de soldats - Paladin - Chevaliers de la Main d’argent"] = {
210899,
},
["Build Troop - Paladin C"] = {
210900,
},
["Formation de soldats - Prêtre - Acolytes"] = {
210901,
},
["Formation de soldats - Prêtre - Zélotes"] = {
210902,
},
["Build Troop - Priest C"] = {
210903,
},
["Formation de soldats - Voleur - Bandits"] = {
210904,
},
["Formation de soldats - Voleur - Pirates"] = {
210905,
},
["Build Troop - Rogue C"] = {
210906,
},
["Build Troop - Shaman A - Earthcallers"] = {
210907,
},
["Create Garrison and Confirm Solo Experience Package"] = {
210908,
},
["Formation de soldats - Chaman - Élémentaires inférieurs"] = {
210909,
},
["Formation de soldats - Chaman C - Ascendants"] = {
210910,
},
["Formation de soldats - Guerrier - Aspirant valarjar"] = {
210911,
},
["Formation de soldats - Guerrier - Vierges guerrières"] = {
210912,
},
["Build Troop - Warrior C"] = {
210914,
},
["Création d’envoi - Soldats - Mage - Élémentaires d’eau"] = {
210915,
},
["Racines liées"] = {
210921,
210946,
},
["Prodiguer des soins"] = {
210925,
210926,
381536,
},
["Attaque camouflée"] = {
210929,
212428,
},
["Chance du brasseur"] = {
210930,
},
["Cœur d’ombre"] = {
210932,
212352,
212458,
334076,
356235,
},
["Courroux d’Odyn"] = {
210935,
210937,
211316,
211393,
},
["Create Shipment - Troop - Mage - C"] = {
210936,
},
["Création d’envoi - Soldats - Chevalier de la mort - Goules"] = {
210938,
},
["Création d’envoi - Soldats - Chevalier de la mort - Chevaliers d’ébène"] = {
210939,
},
["Create Shipment - Troop - Death Knight - C"] = {
210940,
},
["Création d’envoi - Soldats - Chasseur de démons - Guerriers cendrelangues"] = {
210941,
},
["Création d’envoi - Soldats - Chasseur de démons - Adepte illidari"] = {
210943,
},
["Create Shipment - Troop - Demon Hunter - C"] = {
210944,
},
["Création d’envoi - Soldats - Druide - Dryades"] = {
210945,
},
["Visuel d’arbrisseau"] = {
210947,
},
["Cyclone ténébreux"] = {
210948,
211033,
211038,
211049,
211122,
211124,
213936,
},
["Création d’envoi - Soldats - Druide - Druide de la Griffe"] = {
210949,
},
["Création d’envoi - Soldats - Druide - Gardiens du Bosquet"] = {
210950,
},
["Création d’envoi - Soldats - Chasseur - Archers"] = {
210951,
},
["Création d’envoi - Soldats - Chasseur - Pisteurs"] = {
210952,
},
["Create Shipment - Troop - Hunter - C"] = {
210953,
},
["Création d’envoi - Soldats - Paladin - Ecuyers de la Main d’argent"] = {
210954,
},
["Création d’envoi - Soldats - Paladin - Chevaliers de la Main d’argent"] = {
210955,
},
["Create Shipment - Troop - Paladin - C"] = {
210956,
},
["Création d’envoi - Soldats - Prêtre - Acolytes"] = {
210957,
},
["Création d’envoi - Soldats - Prêtre - Zélotes"] = {
210958,
},
["Create Shipment - Troop - Priest - C"] = {
210959,
},
["Création d’envoi - Soldats - Voleur - Bandits"] = {
210960,
},
["Création d’envoi - Soldats - Voleur - Pirates"] = {
210961,
},
["Create Shipment - Troop - Rogue - C"] = {
210962,
},
["Create Shipment - Troop - Shaman - A - Earthcallers"] = {
210963,
},
["Création d’envoi - Soldats - Chaman - Élémentaires inférieurs"] = {
210964,
},
["Création d’envoi - Soldats - Chaman - Ascendants"] = {
210965,
},
["Création d’envoi - Soldats - Guerrier - Aspirant valarjar"] = {
210966,
},
["Création d’envoi - Soldats - Guerrier - Vierges guerrières"] = {
210967,
},
["Create Shipment - Troop - Warrior - C"] = {
210968,
},
["Kirel Narak"] = {
210970,
},
["Dark Whispers - Abandon - Teleport"] = {
210981,
},
["Dark Whispers - Abandon"] = {
210982,
},
["Œil du destin"] = {
210984,
},
["Dissipation initiale de purification"] = {
210988,
},
["Fureur de Helya"] = {
210990,
228027,
228032,
228055,
228291,
228300,
228313,
230356,
},
["Spallières en pierre d’obsidienne"] = {
210992,
210999,
},
["Barrière de l’Étincelle du tonnerre"] = {
210993,
},
["Ping Elder 2"] = {
210997,
},
["Ping Elder 3"] = {
210998,
},
["Blessure du Néant"] = {
211000,
},
["Potentialisation"] = {
211005,
},
["Masque d’image miroir"] = {
211006,
},
["Œil du Vortex"] = {
211007,
},
["Passer outre la faction"] = {
211021,
223228,
337140,
387019,
},
["Mettre à jour les interactions en fonction du pouls"] = {
211024,
},
["Ame d’ombre"] = {
211026,
},
["Ping Elder Reverse Cast 2"] = {
211030,
},
["Ping Elder Reverse Cast 3"] = {
211031,
},
["Ping Dreadlord"] = {
211035,
232762,
},
["Zone de célérité"] = {
211037,
211064,
215131,
215132,
},
["Item - Death Knight T19 Blood 2P Bonus"] = {
211039,
},
["Rune de la mort"] = {
211040,
},
["Item - Death Knight T19 Blood 4P Bonus"] = {
211041,
},
["Item - Death Knight T19 Frost 2P Bonus"] = {
211042,
},
["Annuler Conduire véhicule"] = {
211044,
211072,
234101,
},
["Item - Death Knight T19 Frost 4P Bonus"] = {
211045,
},
["Item - Death Knight T19 Unholy 2P Bonus"] = {
211047,
},
["Item - Death Knight T19 Unholy 4P Bonus"] = {
211050,
},
["Item - Demon Hunter T19 Havoc 2P Bonus"] = {
211054,
},
["Bug visuel d’état"] = {
211055,
},
["Marque du chasseur absolue d’Adam"] = {
211059,
},
["Démarrage"] = {
211066,
271941,
285845,
292066,
297318,
298897,
299112,
365637,
368837,
368839,
410534,
421539,
423655,
423733,
423812,
424179,
424511,
425367,
425797,
425877,
426103,
431564,
432906,
432960,
449599,
449600,
449601,
449602,
449603,
449649,
452135,
452140,
452141,
452159,
1217943,
1230122,
1279986,
},
["Malorne arrive"] = {
211069,
},
["Début de la canalisation"] = {
211070,
237909,
},
["Infusion de rose lumétoile"] = {
211071,
},
["Piétinement desséchant"] = {
211073,
226816,
226821,
},
["Item - Demon Hunter T19 Havoc 4P Bonus"] = {
211074,
},
["Item - Demon Hunter T19 Vengeance 2P Bonus"] = {
211075,
},
["Item - Demon Hunter T19 Vengeance 4P Bonus"] = {
211077,
},
["Lumière réconfortante"] = {
211080,
},
["Eaux courantes"] = {
211084,
},
["Renforcement lunaire"] = {
211091,
292664,
},
["Item - Druid T19 Balance 2P Bonus"] = {
211092,
},
["Protection sombre"] = {
211096,
301117,
407779,
},
["Gueule des ombres"] = {
211099,
},
["Cuisine succulente"] = {
211102,
},
["Item - Druid T19 Balance 4P Bonus"] = {
211104,
},
["Du sang sur les mains"] = {
211105,
},
["Funeste destin d’Azeroth"] = {
211106,
},
["Prouesses d’invocateur"] = {
211108,
},
["Spores ombreuses"] = {
211110,
},
["Create Shipment - Troop - Monk - Celestials"] = {
211114,
},
["Brèche de phase"] = {
211115,
},
["Build Troop - Celesital"] = {
211116,
},
["Fournaise infernale"] = {
211119,
},
["Crocs d’effroi aiguisés"] = {
211123,
215111,
},
["Dimension parallèle"] = {
211125,
},
["Courroux de la Légion"] = {
211126,
},
["Baston du Freux"] = {
211128,
211197,
211570,
220098,
},
["Ferme résolution"] = {
211131,
},
["Poussière de fée"] = {
211134,
211364,
284260,
319214,
319970,
320067,
323695,
332913,
},
["Vents infects"] = {
211137,
240229,
240238,
264572,
264576,
264604,
355127,
355128,
},
["Item - Druid T19 Feral 2P Bonus"] = {
211140,
},
["Item - Druid T19 Feral 4P Bonus"] = {
211142,
},
["Invocation d’un mage ivre"] = {
211143,
},
["Lien ouvert"] = {
211144,
},
["Item - Druid T19 Guardian 2P Bonus"] = {
211149,
},
["Item - Druid T19 Guardian 4P Bonus"] = {
211150,
},
["Empalé !"] = {
211153,
},
["Stabiliser"] = {
211155,
211696,
221990,
408960,
},
["Appel de garde-écaille"] = {
211157,
211159,
211163,
211164,
211166,
211167,
211175,
211281,
},
["Roi des diablotins"] = {
211158,
416230,
},
["Défenses naturelles"] = {
211160,
1233585,
},
["50 doses de mana ancestral"] = {
211161,
222929,
},
["Item - Druid T19 Restoration 2P Bonus"] = {
211165,
},
["Création de bouteille d’arquevin à moitié pleine"] = {
211168,
},
["Item - Druid T19 Restoration 4P Bonus"] = {
211170,
232469,
},
["Verre d’arquevin"] = {
211171,
},
["Item - Hunter T19 Beast Mastery 2P Bonus"] = {
211172,
},
["Rafale cauchemardesque"] = {
211178,
211180,
211182,
},
["Item - Hunter T19 Beast Mastery 4P Bonus"] = {
211181,
},
["Traqueur de démons"] = {
211184,
},
["Figé dans le temps"] = {
211187,
229899,
417587,
424924,
},
["Sillage destructeur"] = {
211191,
211198,
1277955,
1277956,
},
["Faille arcanique"] = {
211200,
388901,
388902,
1279418,
},
["Arcane Energy Big Fill"] = {
211201,
},
["Invocation d’étincelle astrale"] = {
211202,
},
["Tranchoir des Arcanes"] = {
211204,
211205,
211209,
211217,
211221,
211424,
},
["Arcane Energy Small Fill"] = {
211206,
},
["5P-2x3D activées"] = {
211207,
},
["Forcer la spécialisation"] = {
211211,
211214,
211215,
211222,
211223,
211225,
211226,
211227,
211228,
211229,
211230,
211231,
211232,
211233,
211234,
211235,
211236,
211237,
211238,
211239,
211240,
211241,
211242,
211243,
211244,
211245,
211246,
211247,
211248,
211249,
211250,
211251,
211252,
211253,
211254,
211255,
292644,
},
["Roi Tornheim"] = {
211212,
211213,
},
["Diablotins dispensables"] = {
211218,
211219,
228906,
387600,
387601,
},
["Téléchargement en cours"] = {
211257,
},
["Véhicule de Furbolg : maintien"] = {
211270,
},
["Champions: Summon Vehicle (Furbolg)"] = {
211276,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat A - Watcher"] = {
211277,
},
["Téléportation depuis La guerre des Anciens (Val’sharah)"] = {
211278,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat B - Watcher"] = {
211279,
},
["Obtenir un échantillon de sang"] = {
211284,
211467,
},
["Kill Credit: Speak to Empyrean Society"] = {
211287,
},
["Nalthanis - Enchantement cosmétique"] = {
211288,
},
["Griffe d’ours"] = {
211290,
211292,
},
["Sang drainé"] = {
211291,
},
["Regard embrasé"] = {
211293,
211296,
211297,
211298,
211299,
211300,
211303,
211304,
211305,
343912,
343913,
410126,
410201,
},
["Pose d’Arkethrax"] = {
211294,
},
["Véhicule d’Elfe de la nuit : maintien"] = {
211301,
},
["Champions: Summon Vehicle (Night Elf)"] = {
211302,
},
["Rayon de force"] = {
211307,
},
["Endurance artificielle"] = {
211309,
},
["Q:42128 Abandon"] = {
211312,
},
["Restitution de l’archevêque Benedictus"] = {
211317,
211336,
},
["Sarah Test"] = {
211318,
237549,
},
["Restitution"] = {
211319,
391124,
},
["Debug - Clear Hati Debuff"] = {
211320,
},
["Item - Hunter T19 Marksmanship 4P Bonus"] = {
211322,
},
["Item - Hunter T19 Marksmanship 2P Bonus"] = {
211331,
},
["Sarah Test 2"] = {
211334,
},
["Assaut hystérique"] = {
211338,
211339,
},
["Item - Hunter T19 Survival 2P Bonus"] = {
211340,
},
["Troubled Air Visual"] = {
211341,
},
["Point de fusion"] = {
211342,
211343,
211901,
212203,
},
["Empyrean Arcane Beam (Cosmetic)"] = {
211350,
},
["A lire"] = {
211366,
},
["Visuel fantomatique de marteau"] = {
211367,
},
["Toucher de vie altéré"] = {
211368,
211462,
},
["Evil Butler Ability Callout 01"] = {
211371,
},
["Evil Butler Ability Callout 02"] = {
211372,
},
["Good Butler Ability Callout 01"] = {
211376,
},
["Whirlwind Area Trigger Aura"] = {
211377,
},
["Good Butler Ability Callout 05"] = {
211378,
},
["Item - Mage T19 Arcane 2P Bonus"] = {
211379,
},
["Image de Calindris"] = {
211380,
},
["Technique en mode Maniaque - appel 01"] = {
211381,
},
["Saut du Brasier infernal"] = {
211384,
},
["Item - Mage T19 Arcane 4P Bonus"] = {
211386,
},
["Flaque du Brasier infernal"] = {
211387,
211391,
},
["Vent agité"] = {
211388,
},
["Combattant allié"] = {
211390,
},
["Pierre lourde"] = {
211392,
211413,
211465,
},
["Item - Mage T19 Fire 2P Bonus"] = {
211394,
},
["Item - Mage T19 Fire 4P Bonus"] = {
211395,
},
["Invocation d’un exilé de Suramar"] = {
211396,
},
["Champions: Summon Vehicle (Dryad)"] = {
211397,
},
["Véhicule de dryade : maintien"] = {
211398,
},
["Chance insolente"] = {
211399,
},
["Braises mouvantes"] = {
211401,
211408,
211412,
224375,
224376,
224377,
402736,
402738,
402742,
402745,
402746,
},
["Item - Mage T19 Frost 4P Bonus"] = {
211404,
},
["Chant empoisonné"] = {
211405,
},
["Item - Mage T19 Frost 2P Bonus"] = {
211411,
},
["Retraite trompeuse"] = {
211414,
211416,
},
["Item - Monk T19 Brewmaster 2P Bonus"] = {
211415,
},
["Item - Monk T19 Brewmaster 4P Bonus"] = {
211417,
},
["Item - Monk T19 Mistweaver 2P Bonus"] = {
211418,
},
["Déchaînement des vents"] = {
211419,
},
["Item - Monk T19 Mistweaver 4P Bonus"] = {
211423,
},
["Item - Monk T19 Windwalker 2P Bonus"] = {
211427,
},
["Item - Monk T19 Windwalker 4P Bonus"] = {
211430,
},
["Appel de Neige-Plume"] = {
211431,
},
["Maître des combos"] = {
211432,
238095,
240672,
401299,
401301,
},
["Arcane Barrage (cosmetic)"] = {
211434,
},
["Al’maiesh, corde de l’espoir"] = {
211435,
211440,
211442,
211443,
},
["Item - Paladin T19 Holy 2P Bonus"] = {
211436,
},
["Item - Paladin T19 Holy 4P Bonus"] = {
211438,
},
["Volonté du démon intérieur"] = {
211439,
227069,
228240,
},
["Déposer la pierre"] = {
211441,
},
["Item - Paladin T19 Retribution 2P Bonus"] = {
211444,
},
["Invocation de Malorne"] = {
211445,
},
["Communion avec la clairière"] = {
211446,
211447,
211580,
},
["Item - Paladin T19 Retribution 4P Bonus"] = {
211448,
},
["Pierre déposée"] = {
211458,
211460,
},
["Festin de créature"] = {
211459,
},
["Ping Whirlwind to Move"] = {
211468,
},
["Déposer ici"] = {
211469,
1276274,
},
["Toucher d’infamie"] = {
211471,
211472,
211487,
},
["Aura de la guerre des Anciens de Val’sharah"] = {
211474,
},
["Invocation d’un dragonnet"] = {
211475,
},
["Véhicule arboricole : maintien"] = {
211479,
},
["Aura de la guerre des Anciens de Haut-Roc"] = {
211481,
},
["Auto-transition - rencontre de Thwen"] = {
211482,
},
["Champions: Summon Vehicle (Tree)"] = {
211483,
},
["Trait foudroyant"] = {
211484,
211486,
211488,
},
["Dysfonctionnement critique"] = {
211485,
},
["Maîtrise des sigils"] = {
211489,
},
["Victory Condition Area Aura"] = {
211490,
},
["Enchevêtrement épineux"] = {
211493,
241750,
1266013,
},
["Entaille fulgurante"] = {
211494,
},
["Javelot cauchemardesque"] = {
211498,
211507,
},
["Transformation de nuage blanc duveteux"] = {
211500,
},
["Rayonnement d’orbe sacré"] = {
211502,
},
["Dorothée"] = {
211506,
},
["Solitude"] = {
211508,
211509,
211510,
221837,
},
["Baston du Freux - Téléportation"] = {
211514,
211576,
218880,
},
["En-cas électrique"] = {
211515,
211516,
},
["Troubled Air Victory Reward (Shrine 01)"] = {
211517,
},
["Tête de fer-blanc"] = {
211519,
},
["Test de Maîtrise"] = {
211521,
},
["La Mégère"] = {
211523,
},
["Romulo"] = {
211524,
},
["Julianne"] = {
211525,
},
["Costume d’opéra"] = {
211527,
},
["Formule : Mot de polyvalence"] = {
211528,
},
["Rêve éveillé d’Elune"] = {
211531,
},
["Tenue de parade d’arcaniste"] = {
211534,
},
["Tenue de combat de puissance"] = {
211535,
},
["Grande tenue du Gangrecœur"] = {
211536,
},
["Armure de traqueur de géant"] = {
211537,
},
["Armure judiciaire"] = {
211538,
},
["Grande tenue cénarienne"] = {
211539,
},
["Armure du tueur de la nuit"] = {
211540,
},
["Rageterre"] = {
211541,
},
["Habits de prophétie"] = {
211542,
},
["Costume de palier 1"] = {
211544,
},
["Fureur d’Elune"] = {
211545,
211547,
},
["Citoyen de Dalaran"] = {
211548,
},
["Reconquête de Morheim"] = {
211549,
211550,
},
["Parechoc"] = {
211551,
211552,
},
["Item - Paladin T19 Protection 2P Bonus"] = {
211553,
},
["Item - Paladin T19 Protection 4P Bonus"] = {
211554,
},
["Rayon de stabilisation"] = {
211555,
292595,
452989,
1234009,
},
["Item - Priest T19 Discipline 2P Bonus"] = {
211556,
},
["Regard de la justice"] = {
211557,
243573,
},
["Fel Frozen (cosmetic)"] = {
211559,
},
["Item - Priest T19 Discipline 4P Bonus"] = {
211563,
},
["Nouvelle opération de pompage"] = {
211568,
211569,
},
["Invocation d’Esara Verrix"] = {
211572,
},
["Esara Verrinde est proche"] = {
211573,
},
["Mâchouille cristalline"] = {
211574,
},
["Visuel du renforcement d’arme"] = {
211577,
},
["Au combat !"] = {
211585,
211586,
267389,
298583,
1233817,
},
["Emprunt d’arme prodigieuse"] = {
211587,
},
["Generic - Criteria - Complete"] = {
211590,
},
["Borrow Artifact Effect"] = {
211594,
},
["Borrow Artifact Cancel"] = {
211600,
},
["Completion: Survey Says..."] = {
211602,
},
["Objectif atteint : Un levé des plus précis"] = {
211603,
},
["Lueur sacrée consommée"] = {
211605,
},
["Galerie de ver tellurique"] = {
211611,
},
["Racines revigorantes"] = {
211612,
211619,
},
["Pétards enchantés"] = {
211613,
211814,
211817,
},
["Sequence Conversation"] = {
211621,
},
["Vol vers le temple des Tempêtes"] = {
211623,
211624,
211653,
211655,
},
["IA - annulation des cibles"] = {
211625,
},
["Invocation de faille dimensionnelle"] = {
211626,
},
["Force cinétique ignorée par le Cauchemar"] = {
211627,
},
["Conversation Force Cast"] = {
211630,
},
["Ablutions chaotiques"] = {
211631,
},
["Item - Priest T19 Holy 2P Bonus"] = {
211638,
},
["Incantation de sort bénéfique"] = {
211639,
},
["Item - Priest T19 Holy 4P Bonus"] = {
211640,
},
["Invocation de démon balafré par le temps"] = {
211641,
},
["Invocation de dévoreur quantique"] = {
211642,
},
["Terminer évènement"] = {
211644,
211679,
211892,
215436,
215437,
215438,
215439,
223916,
223927,
},
["Item - Priest T19 Shadow 2P Bonus"] = {
211646,
},
["Chaton-huant du périmètre (génération) - didacticiel"] = {
211648,
},
["Main du purificateur"] = {
211649,
},
["Launch Order Hall Tech Tree"] = {
211650,
},
["Item - Priest T19 Shadow 4P Bonus"] = {
211654,
},
["Explosion putride"] = {
211656,
242470,
242480,
242489,
242540,
334058,
347047,
376966,
376967,
376968,
383163,
383164,
383165,
472355,
1245593,
1307700,
},
["Conversation: Eredar Twins"] = {
211660,
},
["Item - Rogue T19 Subtlety 2P Bonus"] = {
211661,
},
["Gravé dans le sang"] = {
211662,
},
["Item - Rogue T19 Subtlety 4P Bonus"] = {
211663,
},
["Item - Rogue T19 Outlaw 2P Bonus"] = {
211667,
},
["Item - Rogue T19 Outlaw 4P Bonus"] = {
211668,
},
["Ferrailler"] = {
211669,
},
["Lien du destin"] = {
211670,
211683,
},
["Item - Rogue T19 Assassination 2P Bonus"] = {
211671,
},
["Mutilation de chair"] = {
211672,
340431,
381672,
394021,
},
["Item - Rogue T19 Assassination 4P Bonus"] = {
211673,
},
["Pointes des profondeurs du Vide"] = {
211674,
211675,
211676,
211677,
},
["Déchirure dans la réalité"] = {
211678,
},
["Chaînes de la Légion"] = {
211684,
211686,
211689,
236727,
},
["Transe focalisée"] = {
211685,
},
["Récupération des armes…"] = {
211687,
},
["Énergie arcanique instable"] = {
211691,
211748,
211755,
},
["General Trigger 99 to Allies"] = {
211697,
},
["Lié par le Vide"] = {
211698,
323008,
},
["Boss 1 Trigger"] = {
211700,
},
["Invocation d’ennemi supérieur"] = {
211701,
434587,
457578,
},
["Annuler l’incantation de Conduire véhicule"] = {
211703,
258344,
304226,
305113,
},
["Disparition des passagers"] = {
211704,
},
["Sujet : duc Hydraxis"] = {
211707,
},
["Follower: Duke Hydraxis - Added"] = {
211708,
},
["Bond affectueux"] = {
211709,
},
["Follower: Stormcaller Mylra - Added"] = {
211711,
},
["Attribution de la barre de sorts de démoniste"] = {
211718,
},
["Discorde de Thal’kiel"] = {
211720,
211727,
211729,
},
["Etincelle arcanique"] = {
211737,
},
["Ascension titanesque"] = {
211739,
},
["Large Camera Shake"] = {
211741,
},
["Skull of the Eredar - Summon"] = {
211743,
},
["Cosmetic Arcane Energy 1"] = {
211746,
236252,
},
["Cosmetic Arcane Energy 2"] = {
211747,
},
["Contempler les ténèbres"] = {
211749,
},
["Gangrepas"] = {
211752,
211754,
},
["Portail : Argus"] = {
211757,
211758,
},
["Aluneth - Par défaut"] = {
211760,
},
["Dissolution de gangrène"] = {
211762,
232302,
235664,
237765,
256583,
1242137,
1245632,
},
["Récupération du Crâne du Man’ari"] = {
211766,
},
["Apparition d’écho d’Aluneth"] = {
211768,
},
["Aluneth Controlled"] = {
211770,
211772,
},
["Funestes prophéties"] = {
211771,
},
["Œil de la Bête"] = {
211774,
211775,
},
["Rituel d’eau"] = {
211779,
274341,
274343,
287795,
287813,
430686,
},
["Tome exotique"] = {
211791,
},
["Lames du chaos"] = {
211796,
211797,
214796,
247938,
337567,
408122,
},
["Croissance miraculeuse"] = {
211798,
302222,
328015,
328016,
},
["Fragments volatils"] = {
211801,
214660,
214661,
214662,
214663,
226279,
},
["Coffre naga"] = {
211803,
},
["Éruption et manifestation"] = {
211804,
},
["Summon Creep Area Trigger Periodic, Spawn"] = {
211807,
},
["Mélange d’encres"] = {
211808,
},
["Lancer de coffre naga"] = {
211809,
},
["Réduit en cendres"] = {
211812,
227108,
387153,
387154,
1314283,
},
["Conversation: Sisters Controlled"] = {
211815,
},
["Lancer la suite de quêtes du didacticiel"] = {
211818,
211819,
212806,
212807,
213938,
214327,
214356,
214361,
215140,
216957,
218673,
218675,
218697,
218698,
},
["Cosmetic - Cataclysm Cast State"] = {
211821,
},
["Examen du livre exotique"] = {
211822,
},
["General Trigger 10 to Target"] = {
211825,
},
["Glyphe du sauveur flamboyant"] = {
211829,
225560,
},
["Sauveur flamboyant"] = {
211830,
},
["Main d’argent"] = {
211838,
211842,
},
["Bombe des Flammes infernales"] = {
211840,
211841,
211843,
211844,
211847,
211849,
211891,
211894,
211895,
211896,
},
["Fente de carnage"] = {
211845,
211846,
},
["Le Courroux d’Azshara : visuel d’état et de taille de la Pierre-des-Marées de Golganneth"] = {
211850,
},
["Garde sinistre"] = {
211861,
211864,
},
["Tombe de Tyr détruite"] = {
211862,
211867,
},
["Cosmetic - Falling Rocks"] = {
211871,
},
["Détonation purifiante"] = {
211878,
213403,
},
["Souffle de serpent"] = {
211879,
211886,
},
["Visuel de Faille dimensionnelle"] = {
211880,
},
["Fermer la faille dimensionnelle"] = {
211883,
},
["Gros hameçon"] = {
211885,
},
["Ablati"] = {
211887,
},
["Demonology Skull Visual"] = {
211888,
},
["Astiquage"] = {
211897,
211907,
211948,
271691,
272097,
288850,
},
["Glyphe de l’œil de l’inquisiteur"] = {
211899,
225554,
},
["Œil de l’inquisiteur"] = {
211900,
},
["Conversation: Use the Bloodstone"] = {
211902,
},
["Invocation de Thurox"] = {
211908,
},
["Glyphe de l’œil démoniaque"] = {
211910,
},
["Invocation de piège à rune de sort"] = {
211922,
263087,
},
["Invocation d’étincelle de distorsion"] = {
211923,
},
["Annuler l’invocation d’étincelle de distorsion"] = {
211924,
},
["Bonus Kill Credit Credit: Survey Says..."] = {
211925,
},
["Piège à rune de sort"] = {
211928,
263089,
},
["Visuel du dévoreur quantique"] = {
211929,
},
["Dévoreur quantique"] = {
211930,
},
["Botte majeure"] = {
211931,
},
["Rêve des anciens"] = {
211935,
211939,
216512,
216516,
},
["Amorce de lancer de trucs"] = {
211950,
},
["Item - Shaman T19 Elemental 2P Bonus"] = {
211951,
},
["Aluneth"] = {
211954,
},
["Interroger"] = {
211955,
217807,
220447,
440301,
1216647,
1216737,
},
["Lancer un livre"] = {
211958,
233489,
316716,
473512,
},
["Item - Shaman T19 Elemental 4P Bonus"] = {
211963,
},
["Earthquake Camera Shake"] = {
211965,
245935,
246247,
},
["Conversation - Sisters"] = {
211966,
},
["Lier l’esprit"] = {
211967,
255589,
375751,
1263634,
},
["Porter le butin"] = {
211968,
},
["PH - Rampage Fury Generation On Hit"] = {
211969,
211971,
},
["Affaires de brasseur"] = {
211972,
211973,
},
["Lancer un crâne"] = {
211975,
},
["Toucher délié"] = {
211976,
211989,
},
["Donner les graines"] = {
211977,
},
["Azuregos Elf Form Prevention Aura"] = {
211978,
},
["Cancel Azuregos Elf Form Prevention Aura"] = {
211979,
},
["Lien"] = {
211982,
211983,
285939,
285954,
312168,
318408,
318410,
321040,
321413,
321920,
326568,
327245,
328903,
335729,
335731,
335795,
335796,
335844,
335847,
335981,
337304,
337305,
348587,
348588,
348595,
348596,
350400,
374539,
440761,
1226440,
1231169,
1233302,
1248669,
1251028,
1288065,
},
["Lien foudroyant"] = {
211985,
474355,
1215128,
},
["Item - Shaman T19 Enhancement 2P Bonus"] = {
211987,
},
["Item - Shaman T19 Enhancement 4P Bonus"] = {
211988,
},
["Essence déliée"] = {
211990,
},
["Item - Shaman T19 Restoration 2P Bonus"] = {
211992,
},
["Item - Shaman T19 Restoration 4P Bonus"] = {
211993,
},
["Lancer une couverture"] = {
211995,
},
["Conversation - TH - Stage 4"] = {
211998,
},
["Lancer un gâteau"] = {
211999,
},
["Lancer Lame-tonnerre, épée bénie du Cherchevent"] = {
212001,
},
["Item - Warlock T19 Affliction 2P Bonus"] = {
212002,
},
["Item - Warlock T19 Affliction 4P Bonus"] = {
212003,
},
["Item - Warlock T19 Demonology 2P Bonus"] = {
212005,
},
["Lancer le Glaive de guerre d’Azzinoth"] = {
212006,
},
["Item - Warlock T19 Demonology 4P Bonus"] = {
212007,
},
["Lancer une botte"] = {
212008,
261017,
},
["Choc des Titans"] = {
212009,
212010,
212011,
212012,
212013,
},
["Item - Warlock T19 Destruction 4P Bonus"] = {
212017,
},
["Item - Warlock T19 Destruction 2P Bonus"] = {
212018,
},
["Étreinte du chaos"] = {
212019,
},
["Explosion chargée"] = {
212031,
342204,
370454,
370455,
},
["Frappe hardie"] = {
212033,
},
["Sournoiserie"] = {
212035,
212150,
213995,
},
["Decal Test"] = {
212038,
247241,
247244,
},
["Soigner l’équipier de l’Alliance"] = {
212041,
},
["Transformation du tonneau"] = {
212042,
218902,
},
["Soigner l’équipier de la Horde"] = {
212043,
},
["Aluneth s’abreuve"] = {
212044,
212220,
228421,
},
["Vapeurs curatives"] = {
212047,
212049,
212053,
},
["Vision ancestrale"] = {
212048,
405960,
1309117,
},
["Empyrean Door Conversation"] = {
212052,
},
["Empyrean Rotunda Conversation"] = {
212055,
},
["The New Blood - Abandon"] = {
212062,
},
["Effet de rituel"] = {
212066,
},
["Soigner les brûlures"] = {
212067,
212068,
221989,
},
["Renforcement temporel"] = {
212074,
392659,
},
["Bombe détonatrice"] = {
212075,
212122,
},
["Esprit enlevé"] = {
212078,
212120,
},
["Canalisation de tempête avec foudre - Cosmétique"] = {
212079,
},
["Enter Building Conversation"] = {
212080,
},
["Marché de dupe"] = {
212081,
213985,
354825,
354827,
},
["Dévastation gangrenée"] = {
212084,
212105,
212106,
320639,
333105,
333110,
333120,
346502,
346503,
393831,
393834,
1227117,
1227119,
},
["Exhortation"] = {
212089,
},
["Marées captives"] = {
212091,
212095,
212096,
212097,
212098,
212101,
212201,
},
["Crédit de Farondis"] = {
212092,
},
["Crédit d’Irisse"] = {
212093,
},
["Garuhod Credit"] = {
212094,
},
["Charge temporelle"] = {
212099,
226845,
},
["Arcane Font Area Aura"] = {
212102,
212221,
212248,
},
["Heurt temporel"] = {
212109,
212115,
222283,
},
["Mannequin d’effet de zone"] = {
212111,
},
["Formule : Faveur du collecteur"] = {
212114,
},
["Disparition hors combat"] = {
212121,
},
["Unisson"] = {
212123,
213804,
213872,
213884,
388477,
388478,
388479,
388480,
},
["Expédition - incantation de haut fait"] = {
212128,
},
["Marche de la légion"] = {
212132,
},
["Formule : Faveur du favori"] = {
212139,
},
["Item - Warrior T19 Arms 2P Bonus"] = {
212149,
},
["Item - Warrior T19 Arms 4P Bonus"] = {
212156,
},
["Item - Warrior T19 Fury 2P Bonus"] = {
212157,
},
["Item - Warrior T19 Fury 4P Bonus"] = {
212158,
},
["Sarah's Test Ashbringer Impact"] = {
212164,
},
["Fureur de marée"] = {
212165,
212177,
212184,
212185,
212186,
260599,
260691,
265235,
272960,
388532,
},
["Sol purifié"] = {
212170,
212639,
212681,
},
["Odr, châle des Ymirjars"] = {
212172,
212173,
337163,
337164,
},
["Mettre à jour les interactions, le changement de phase et les auras de zone"] = {
212176,
},
["Caveau du Nexus - Fin"] = {
212180,
},
["Mage Order Return Launch"] = {
212181,
},
["Invocation de feux follets"] = {
212187,
212188,
212191,
212192,
212194,
},
["Déclencheur de crédit d’œil-de-nuit"] = {
212189,
},
["Lance d’Egyl"] = {
212196,
212969,
},
["Empyrean Door Conversation - Guard"] = {
212202,
},
["Créer : fiole cramoisie"] = {
212205,
},
["Cosmetic - Greater Holy Channeling"] = {
212206,
},
["Griffe fracassante"] = {
212207,
256619,
256620,
270120,
275085,
288517,
},
["Activation d’orbe sacré"] = {
212208,
},
["Arcane Font FX - Small"] = {
212209,
},
["Join the Party - Boros"] = {
212212,
},
["Cosmetic - Big Holy Explosion"] = {
212213,
258781,
},
["Sceau de nécrofantaisie"] = {
212216,
},
["Tout est sous contrôle"] = {
212217,
354406,
354420,
},
["Arcane Font FX - Large"] = {
212222,
},
["Connexion d’âme"] = {
212223,
212224,
387073,
387118,
},
["Formule : Faveur du récolteur"] = {
212226,
},
["Rayon de gangrefeu"] = {
212228,
},
["Invocation de drake"] = {
212233,
212235,
},
["Item - Warrior T19 Protection 2P Bonus"] = {
212237,
},
["Invocation de dryade"] = {
212242,
212243,
},
["Item - Warrior T19 Protection 4P Bonus"] = {
212244,
},
["Blocage critique"] = {
212245,
},
["Statue fragilisée"] = {
212246,
},
["Regard doré"] = {
212247,
},
["Evil Butler Transform Callout 03"] = {
212259,
},
["Evil Butler Transform Callout 04"] = {
212260,
},
["Evil Butler Transform Callout 05"] = {
212261,
},
["Transformation en mode Maniaque - appel 02"] = {
212263,
},
["Transformation en mode Maniaque - appel 03"] = {
212264,
},
["Transformation en mode Maniaque - appel 04"] = {
212265,
},
["Transformation en mode Maniaque - appel 05"] = {
212266,
},
["Paroxysme de la baston"] = {
212270,
},
["Forme du Vide de Mordoth"] = {
212271,
},
["Armement resplendissant"] = {
212272,
},
["Longue veille"] = {
212273,
},
["Qa’pla, ordre de combat en érédun"] = {
212278,
336830,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Adept"] = {
212279,
},
["Cosmetic - Void Lightning 2"] = {
212280,
},
["Build Troop - Student of Niuzao - Ox Adept"] = {
212281,
},
["Crémation"] = {
212282,
212327,
466044,
466045,
470363,
1289875,
1295269,
1303163,
1306664,
},
["Symboles de mort"] = {
212283,
227151,
247895,
319063,
328077,
},
["Pierre de feu"] = {
212284,
},
["Forcer la réaction de Therazane"] = {
212285,
262703,
},
["Boîte cliquable"] = {
212286,
279597,
},
["Egoïste"] = {
212287,
},
["Légion ardente"] = {
212291,
},
["Volatilité temporelle"] = {
212297,
212302,
212320,
},
["Golem de chair"] = {
212298,
},
["Cosmetic - Void Lightning 1"] = {
212300,
},
["POI Intro Conversation"] = {
212301,
},
["Good Butler Transform Callout 02"] = {
212308,
},
["Good Butler Transform Callout 03"] = {
212309,
},
["Good Butler Transform Callout 04"] = {
212310,
},
["Enchantement du livre inerte"] = {
212315,
212360,
},
["Nukitsuke"] = {
212326,
},
["Portail arcanique"] = {
212328,
},
["Griffe du prédateur dominant"] = {
212329,
},
["Rotunda Mini Boss Completion Phase"] = {
212330,
},
["Fendoir"] = {
212333,
212335,
},
["Glyphe du trident"] = {
212339,
225543,
},
["Aura d’objet enchanté"] = {
212340,
},
["Trident"] = {
212343,
},
["Glyphe du crochet"] = {
212354,
225541,
},
["Crochet"] = {
212355,
212468,
212469,
212472,
221525,
221599,
256591,
256592,
321103,
343584,
},
["Glyphe du chasseur de têtes"] = {
212358,
},
["Check for Creep"] = {
212362,
},
["Enchantement de la caisse inerte"] = {
212363,
212372,
212374,
},
["Festin"] = {
212364,
212373,
212375,
213143,
214275,
214305,
214311,
259451,
259459,
289535,
297058,
298777,
300661,
300663,
308457,
308460,
313309,
313312,
327027,
327039,
327085,
327086,
327089,
360903,
360904,
360905,
360908,
377897,
437093,
450523,
451937,
455403,
455404,
1217241,
1217247,
1217252,
1262511,
1269223,
},
["Cancel Creep Stack"] = {
212369,
},
["Interrogé"] = {
212370,
},
["Pourriture et décomposition"] = {
212371,
},
["Artifact Respec Visual Effect"] = {
212377,
},
["Complètement givré"] = {
212378,
212416,
},
["Bile protectrice"] = {
212384,
212385,
},
["Siphon des Man’ari"] = {
212391,
},
["Enchantement de la plume inerte"] = {
212392,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Adept"] = {
212394,
},
["Build Troop - Student of Xuen - Tiger Adept"] = {
212395,
},
["Formule : Plume enchantée"] = {
212398,
},
["Hiro le guérisseur"] = {
212399,
213473,
},
["Breuvage d’Hiro"] = {
212400,
212401,
},
["Visuel d’invocation de dryade - projectile"] = {
212402,
212409,
212432,
212433,
213025,
},
["Transformation en infernal"] = {
212405,
},
["Glyphe d’arachnophobie"] = {
212407,
225535,
},
["Arachnophobie"] = {
212408,
1301593,
1301594,
},
["Glyphe des némésis de Nesingwary"] = {
212410,
225536,
},
["Némésis de Nesingwary"] = {
212411,
},
["EffacerTout d’Adam"] = {
212413,
},
["Champion des runistes"] = {
212415,
},
["Nether Rift <NYI>"] = {
212418,
},
["Rôde-falaise de monte des confins de la Tempête"] = {
212421,
},
["Tir furtif"] = {
212423,
248856,
},
["Haches runiques"] = {
212427,
},
["Attaque pandashan"] = {
212435,
},
["Invocation de monstres élémentaires"] = {
212450,
},
["Glyphe de fusée antigravité gobeline"] = {
212451,
225539,
},
["Fusée antigravité gobeline"] = {
212452,
},
["Appel de gangreseigneur"] = {
212459,
212460,
1217445,
},
["Dissipation initiale du Cauchemar"] = {
212461,
},
["Visuel d’invocation de feux follets"] = {
212466,
212467,
},
["Croc de boucher"] = {
212470,
212528,
212540,
},
["Appel d’asticots de sang"] = {
212473,
212475,
212476,
},
["Image projetée"] = {
212474,
1293950,
},
["Proximité du poste de garde"] = {
212479,
212480,
},
["Ravandwyr - Esara - Intro Conversation"] = {
212484,
},
["Formule : Herboristerie de Legion"] = {
212485,
},
["PH Barrier Applies Atonement"] = {
212486,
},
["Formule : Levé de Legion"] = {
212487,
},
["Formule : Minage de Legion"] = {
212488,
},
["Incantation à dos de monture"] = {
212493,
},
["Annihilé"] = {
212494,
215458,
},
["Création de gangrerune empyréenne"] = {
212510,
},
["Marins naufragés : lancement de la quête de l’Alliance"] = {
212516,
},
["Marins naufragés : lancement de la quête de la Horde"] = {
212517,
},
["Glyphe de glace fissurée"] = {
212524,
225522,
},
["Glace fissurée"] = {
212525,
},
["Glyphe de Glace carbonique"] = {
212526,
},
["Glace carbonique"] = {
212527,
},
["Rayon laser"] = {
212529,
},
["Duplication : Marque de givre"] = {
212530,
},
["Téléporteur d’Astoril"] = {
212534,
},
["Corruption de Serre-en-peine"] = {
212536,
},
["Create Smuggler Area Trigger"] = {
212538,
},
["Bottines malicieuses de Thraxi"] = {
212539,
},
["Sphère d’oblitération"] = {
212542,
1292829,
},
["Boost 2.0 - Unkillable Target Dummy"] = {
212543,
},
["Rituel du berserker"] = {
212544,
277480,
},
["BUG - Hide Damage Absorb UI"] = {
212545,
},
["Piqûre de rappel"] = {
212546,
},
["Emission gangrenée"] = {
212547,
251972,
},
["Projectile sacré"] = {
212548,
},
["Conversation - TH - Stage 5"] = {
212550,
},
["Marche spectrale"] = {
212552,
212654,
218999,
219006,
219014,
223804,
1289558,
1320553,
},
["Marque du berserker"] = {
212553,
277499,
},
["Charge percutante"] = {
212554,
212555,
212556,
212557,
},
["Invocation de fureur gangrenée"] = {
212558,
},
["Boost 2.0 - Unkillable Target Dummy - Death Effect"] = {
212560,
},
["Dissipation finale de purification"] = {
212562,
},
["Dissipation finale du Cauchemar"] = {
212563,
},
["Regard inquisiteur"] = {
212564,
212565,
214957,
234425,
234426,
234427,
},
["Invocation d’un orbe tourmenteur"] = {
212567,
212569,
214970,
216934,
216935,
216936,
},
["Étreinte sang-de-pierre"] = {
212572,
},
["Bottines de trappeur de Nesingwary"] = {
212574,
212575,
},
["Fût lourd"] = {
212578,
},
["Œil de l’observateur"] = {
212580,
},
["Téléportation : cauchemar de Malorne"] = {
212581,
},
["Lâcher le tonneau"] = {
212582,
289034,
},
["Incision rituelle"] = {
212583,
},
["Esara Summon Conversation"] = {
212584,
},
["Arena Bounds Level A"] = {
212585,
},
["Frappe aile-tempête"] = {
212586,
212906,
},
["Arena Bounds Level B"] = {
212588,
},
["Arena Bounds Level C"] = {
212589,
},
["Arena Bounds Level D"] = {
212590,
},
["Arena Bounds Level E"] = {
212591,
},
["Niveau d’insanité mythique A"] = {
212592,
},
["Niveau d’insanité mythique B"] = {
212593,
},
["Niveau d’insanité mythique C"] = {
212594,
},
["Niveau d’insanité mythique D"] = {
212595,
},
["Lâcher le tonneau (vigneron)"] = {
212596,
},
["Niveau d’insanité mythique E"] = {
212597,
},
["Transport de vin de mana"] = {
212598,
},
["Flashwyrm Scene"] = {
212602,
},
["Invocation de drakes"] = {
212603,
212604,
},
["Chasseur de démons Dévastation"] = {
212612,
},
["Chasseur de démons Vengeance"] = {
212613,
},
["Activer la tribune Vent"] = {
212614,
},
["Activer la tribune Ouragan"] = {
212615,
},
["Empyrean Fel Frost Beam (Cosmetic)"] = {
212616,
},
["Ho, hisse"] = {
212617,
257000,
257001,
257002,
257003,
257039,
257041,
257087,
257089,
257098,
},
["Délicieuse douleur"] = {
212618,
},
["Appel de chasseur corrompu"] = {
212619,
},
["Pisteur de type"] = {
212622,
212624,
226953,
226954,
},
["Maître invocateur"] = {
212628,
1240189,
},
["Sol purifiant"] = {
212630,
214249,
},
["Raptor spectral"] = {
212633,
},
["Gravillons"] = {
212634,
228353,
},
["Glyphe de gravillons"] = {
212635,
225552,
},
["Glyphe de lueur vacillante"] = {
212636,
225551,
},
["Lueur vacillante"] = {
212637,
228355,
237183,
},
["Filet de pisteur"] = {
212638,
361127,
},
["Bandage de soins"] = {
212640,
},
["Reine"] = {
212643,
},
["Explosion de marque de givre"] = {
212648,
},
["Récompense de participation à la course d’escargots"] = {
212657,
},
["Partie de chasse"] = {
212658,
},
["Cosmetic - Wyrmtongue Carrying Whelps"] = {
212659,
},
["Illumination de Dalaran"] = {
212660,
292848,
292849,
},
["Frappe intrépide"] = {
212661,
212671,
212672,
},
["Baron Brûlius"] = {
212665,
},
["Aura : suppression du gardien"] = {
212666,
213965,
},
["Nourrir Theryn"] = {
212674,
},
["Invocation de contenant inactif"] = {
212675,
},
["Zoom !"] = {
212677,
334251,
334253,
},
["Tir explosif : détonation !"] = {
212679,
},
["Cosmetic - SitChairMed and Read Scroll Breakable"] = {
212682,
},
["Anciens alliés : abandon"] = {
212684,
},
["Fil de braisetoile"] = {
212685,
},
["Invocation de Sylendra Chanteclairière"] = {
212689,
},
["Invocation de Zen’tabra"] = {
212691,
},
["Invocation de Mylune"] = {
212693,
219164,
},
["Tenue de Boumbrouf"] = {
212695,
},
["Création d’arquevin"] = {
212703,
},
["Création de fût d’arquevin"] = {
212705,
},
["Suppression du fût"] = {
212706,
},
["Accumulation nébuleuse"] = {
212707,
212708,
212709,
212710,
212711,
212712,
215294,
},
["Colère d’Yvelyn"] = {
212713,
212714,
215416,
215418,
215419,
215420,
},
["Bannière de puissance"] = {
212719,
},
["Purification du sol"] = {
212724,
295959,
},
["Projectiles de feu de l’âme"] = {
212725,
},
["Alliés du Cauchemar"] = {
212726,
212976,
212978,
},
["Explosion : Marque de givre"] = {
212734,
212735,
},
["Plaque de givre"] = {
212736,
222138,
341919,
341920,
341922,
341923,
1297648,
},
["Faucon infernal"] = {
212737,
},
["Charge des ténèbres"] = {
212740,
212741,
212742,
},
["Repoussement - porte du caveau O"] = {
212745,
},
["Libération de dragonnets"] = {
212748,
},
["Zoom"] = {
212749,
320543,
},
["Tuer le messager"] = {
212750,
},
["Houle de guérison"] = {
212751,
277036,
},
["Sacrifice ignoble"] = {
212756,
},
["Expédition - incantation de haut fait - apparence de Forcer incantation"] = {
212759,
212761,
},
["Conversation: Torok Taunt"] = {
212760,
212762,
},
["Marcheur blanc"] = {
212764,
212765,
},
["Mort de livre"] = {
212766,
},
["Drake-tempête en train de manger"] = {
212768,
},
["Téléportation vers la tour de commandement"] = {
212769,
},
["Soumettre"] = {
212773,
262976,
262977,
341867,
418711,
1250040,
1270556,
},
["Canalisation démoniaque"] = {
212774,
236660,
249060,
},
["Autorité du jarl"] = {
212775,
},
["Remplir l’outre d’arquevin"] = {
212779,
},
["Offrir du vin"] = {
212781,
},
["Entraînement à la baguette"] = {
212782,
},
["Création d’outre d’arquevin pleine"] = {
212783,
},
["Tempête d’yeux"] = {
212784,
212790,
212791,
},
["Déracinement"] = {
212786,
212788,
264038,
275720,
276028,
278849,
388923,
418030,
1244277,
1244278,
1244316,
1244318,
1244325,
1255205,
1266106,
1287091,
},
["Boost 2.0 [Warrior|Arms] - Set CD for CS for practice"] = {
212789,
},
["Marque d'Argus"] = {
212794,
212795,
213740,
215413,
220109,
},
["Détonation haine-née"] = {
212797,
},
["Piège marin"] = {
212798,
212844,
212851,
},
["Balise de déplacement"] = {
212799,
},
["Entre les pages"] = {
212804,
212949,
212956,
212957,
229726,
229731,
229735,
371003,
},
["Boost 2.0 - On Step Start Delay"] = {
212805,
},
["PINCÉ !"] = {
212808,
},
["Driftwood Kill Credit"] = {
212809,
},
["Récompense : perles"] = {
212810,
},
["Relents d’algues"] = {
212811,
},
["???"] = {
212812,
459549,
},
["Etat de Nova de givre"] = {
212815,
},
["Accepter la souffrance"] = {
212816,
},
["Trépas enflammé"] = {
212817,
212818,
389220,
414585,
465094,
465095,
465096,
465268,
465276,
471541,
1307369,
1307371,
1307372,
},
["Volonté des Illidari"] = {
212819,
389695,
},
["Dévoration des âmes"] = {
212821,
253504,
},
["De nouveau à portée"] = {
212823,
1290064,
},
["Range Checker - Far"] = {
212824,
228414,
},
["Too Close"] = {
212825,
},
["En alerte"] = {
212826,
232234,
1224465,
1238644,
1238656,
},
["Bris d’âmes"] = {
212827,
},
["Aura de gardien de la transition de Valtrois"] = {
212828,
},
["Pointes défensives"] = {
212829,
212871,
},
["Invocation de garde"] = {
212830,
},
["Impulsion de tachyons"] = {
212831,
},
["Disparition d’Immixtion"] = {
212833,
},
["Décharge crépitante"] = {
212837,
212838,
212841,
},
["Sabotage du portail"] = {
212839,
},
["Réduire la portée de détection"] = {
212843,
},
["Sagesse du Conseil"] = {
212846,
},
["Utilisation de magie de glace"] = {
212848,
},
["Grenade clone"] = {
212849,
},
["Pierre de combat de bestiole immaculée"] = {
212856,
},
["Pierre de combat élémentaire immaculée"] = {
212857,
},
["Pierre de combat magique immaculée"] = {
212858,
},
["Pierre de combat draconique immaculée"] = {
212859,
},
["Pierre de combat aérienne immaculée"] = {
212860,
},
["Pierre de combat mécanique immaculée"] = {
212861,
},
["Pierre de combat bestiale immaculée"] = {
212862,
},
["Pierre de combat aquatique immaculée"] = {
212863,
},
["Pierre de combat morte-vivante immaculée"] = {
212864,
},
["Phase de portail du Brasier infernal"] = {
212865,
},
["Pierre de combat humanoïde immaculée"] = {
212866,
},
["Barrissement explosif"] = {
212868,
},
["Sagesse partagée"] = {
212869,
212923,
},
["Estropieuses flamboyantes"] = {
212875,
236757,
},
["7.0 Pet Battles - Pet Supplies"] = {
212883,
},
["Mystic Conversation"] = {
212890,
212891,
212892,
},
["Vision de Zoth"] = {
212893,
},
["Flammes démoniaques"] = {
212894,
},
["Effet de Champ chatoyant"] = {
212896,
},
["Helya Conversation"] = {
212898,
212900,
212902,
212903,
212904,
212907,
212916,
212917,
212918,
212919,
},
["Choc de Déflagration gangrenée"] = {
212901,
},
["Champ chatoyant"] = {
212908,
},
["Book Credit 01"] = {
212912,
},
["Crédit de livre 02"] = {
212913,
},
["Crédit de livre 03"] = {
212914,
},
["Apparition d’un orbe statique (cosmétique)"] = {
212915,
},
["Débordement odieux"] = {
212920,
212928,
212930,
212933,
},
["Camouflage de Champ chatoyant"] = {
212922,
},
["Sigil d’angoisse"] = {
212926,
212927,
212931,
212932,
212934,
212937,
},
["Don de protection"] = {
212929,
},
["Force de Sal’salabim"] = {
212935,
383697,
},
["Bannière de protection"] = {
212936,
},
["Invocation de Lorin"] = {
212938,
},
["Invocation de Sylessa"] = {
212939,
},
["Invocation de Cyrille"] = {
212941,
},
["Réabsorption"] = {
212942,
382820,
382998,
},
["Brasero d’harmonie aquatique"] = {
212945,
212946,
},
["Beam - Test - Crash"] = {
212947,
},
["Désigner pour assassinat"] = {
212952,
},
["Don de récupération"] = {
212953,
212954,
},
["Invocation d’un trio d’assassins"] = {
212955,
},
["Délai d’interaction"] = {
212958,
},
["Invocation de trio de guérisseurs"] = {
212959,
},
["Invocation de trio de DPS"] = {
212960,
},
["Meryl Very Sick Conversation"] = {
212961,
},
["Corruption aquatique"] = {
212963,
},
["Bannière de récupération"] = {
212964,
},
["Annulation de l’incantation du siège 1 (CIBLE ACTUELLE)"] = {
212965,
325860,
},
["Vile putrescence"] = {
212967,
212973,
456057,
},
["Filet d’esclavagiste"] = {
212968,
},
["Leurre piégé"] = {
212970,
213002,
213004,
},
["Lamentation de Lana’thel"] = {
212974,
212975,
},
["Immobilisation de bélier"] = {
212977,
},
["Transfert d’enfer"] = {
212979,
212982,
212983,
},
["Repoussement de bélier"] = {
212980,
327099,
},
["Se cacher dans un panier"] = {
212984,
213204,
},
["Fin de l’invisibilité"] = {
212985,
213206,
},
["Plume chatoyante"] = {
212986,
212992,
212993,
213064,
221913,
221993,
221994,
222004,
},
["Invocation de panier"] = {
212990,
},
["Récupération des crocs d’Ashamane"] = {
212994,
},
["Ping Basket"] = {
212995,
},
["Conversation - Lanigosa Arrives at Chasm"] = {
212996,
},
["Détonation de piège"] = {
213005,
},
["Ejecter tous les passagers et disparaître"] = {
213007,
},
["Sagesse réticente d’Eldragosa"] = {
213008,
},
["Conversation - Jotun Defeated"] = {
213009,
},
["Lames de guerre calcinées"] = {
213010,
213011,
},
["Appel ténébreux"] = {
213012,
},
["Retenue de Varo’then"] = {
213014,
213019,
},
["Visuel de bouclier de graines"] = {
213016,
},
["Attisé par la souffrance"] = {
213017,
},
["Conversation - Lanigosa Begins Fight"] = {
213018,
},
["Kill Credit: Jotun Defeated"] = {
213020,
},
["Conversation - Lanigosa After Fight"] = {
213021,
},
["Visuel de toile"] = {
213023,
},
["Stop the Bombardment: Demon Ward Defense Missile 02"] = {
213024,
},
["Remplacement de l’animation des araignées"] = {
213027,
},
["Secret passif"] = {
213028,
},
["Secret"] = {
213030,
},
["Coffre à vêtements : citoyens de Dalaran"] = {
213031,
213035,
},
["Coffre de vêtements : Cœur du Magma"] = {
213032,
213037,
},
["Coffre de vêtements : opéra de Karazhan"] = {
213033,
213036,
},
["Grand Méchant Loup"] = {
213034,
},
["Descente en rappel"] = {
213041,
228841,
233523,
263705,
},
["Knockback / Knock Up"] = {
213042,
},
["Propulseurs de puissance"] = {
213043,
},
["Nettoyage vapeur"] = {
213045,
248782,
},
["Coup de pied tout-puissant"] = {
213047,
},
["Elastique"] = {
213048,
},
["Grand fracas"] = {
213050,
294645,
428887,
1241844,
},
["Poings d’obsidienne"] = {
213051,
},
["Ombres menaçantes"] = {
213052,
213056,
246940,
246941,
248523,
},
["Charge runique de Fiora"] = {
213053,
},
["Détonation de leurre piégé"] = {
213054,
},
["Démarche chancelante"] = {
213055,
},
["Retour de flammes de piège"] = {
213060,
},
["Bungee Cord Cancel"] = {
213065,
},
["Portail : retraite de l’archimage Vargoth"] = {
213075,
},
["Portal: Archmage Vargoth's Retreat (Teleport)"] = {
213076,
},
["Portal Effect: Archmage Vargoth's Retreat"] = {
213077,
},
["Véhicule de lancer de pierre"] = {
213078,
},
["Costume 01"] = {
213080,
},
["Répartiteur de costume"] = {
213081,
213091,
225472,
},
["Test Flamestrike (Sarah)"] = {
213084,
},
["Costume 09"] = {
213089,
},
["Viande !"] = {
213090,
},
["Annulation de résurrection"] = {
213094,
317433,
},
["Costume 02"] = {
213095,
},
["Costume 03"] = {
213096,
},
["Costume 04"] = {
213097,
},
["Costume 05"] = {
213098,
},
["Costume 06"] = {
213099,
},
["Costume 07"] = {
213100,
},
["Costume 08"] = {
213101,
},
["Costume 10"] = {
213102,
},
["Costume 11"] = {
213103,
},
["Costume 12"] = {
213104,
},
["Costume 13"] = {
213105,
},
["Costume 14"] = {
213106,
},
["Costume 15"] = {
213107,
},
["Costume 16"] = {
213108,
},
["Toucher interdit du maître caché"] = {
213112,
213114,
},
["Veuve croc-de-sang"] = {
213115,
},
["Jeu de paume"] = {
213116,
227679,
337569,
},
["Aura de canon glissefiel"] = {
213117,
},
["Tir de harpon"] = {
213118,
282887,
1253023,
1256708,
},
["Téléportation dans la retraite de l’archimage Vargoth"] = {
213119,
},
["Téléportation hors de la retraite de l’archimage Vargoth"] = {
213120,
},
["Invocation de l’œil"] = {
213122,
},
["Flaque venimeuse"] = {
213123,
213124,
213781,
213789,
213790,
215489,
215492,
222925,
223065,
224860,
225046,
225519,
},
["Regard givré"] = {
213126,
},
["Balles noires"] = {
213127,
419843,
419845,
},
["Bâton de Fillmaff"] = {
213128,
},
["Bungee Conversation"] = {
213129,
},
["Solide appétit"] = {
213133,
},
["Infernal du Brasier infernal"] = {
213134,
},
["Gros tas de viande avariée"] = {
213135,
},
["Disciple émérite"] = {
213136,
227678,
},
["Couvert de viande"] = {
213138,
},
["Taming Dummy Aura 1"] = {
213139,
},
["Taming Dummy Aura 2"] = {
213140,
},
["Taming Dummy Aura 3"] = {
213141,
},
["Taming Dummy Aura 4"] = {
213142,
},
["Ecrabouillage de demi-portions"] = {
213144,
},
["Regard noir"] = {
213146,
308669,
308670,
308673,
},
["Worg de monte des confins de la Tempête"] = {
213147,
},
["Attaque de Traquenard"] = {
213151,
},
["Saumehel, corde du maraudeur des brumes"] = {
213154,
},
["Marque de Saumehel"] = {
213156,
},
["Scrutesang prédateur"] = {
213158,
},
["Equité"] = {
213160,
},
["Célérité de l’eau vive"] = {
213161,
213177,
1263345,
1263346,
},
["Chasseur plume-neige"] = {
213163,
},
["Bec-sinistre brillant"] = {
213164,
},
["Serres-tranchantes viridien"] = {
213165,
},
["Libération de Cora"] = {
213169,
},
["Barre de commandement"] = {
213170,
260534,
344857,
},
["Conversation : acceptation de la quête Communion arcanique"] = {
213171,
},
["Lien empathique"] = {
213172,
},
["Téléportation : sanctuaire de Malorne"] = {
213176,
},
["Infusion de feu draconique"] = {
213183,
227681,
383994,
387621,
},
["Alanguissement du Cauchemar"] = {
213187,
},
["Malédiction des hantés"] = {
213188,
},
["Invocation d’un esprit maudit"] = {
213189,
},
["Taming Dummy Aura 5"] = {
213199,
},
["Liberté du troupeau"] = {
213200,
},
["Invocation de panier d’espionnage personnel"] = {
213203,
},
["Balayage cauchemardesque"] = {
213207,
},
["Claques et pilons"] = {
213208,
},
["Dévoreur lige-acier"] = {
213209,
},
["Invocation d’une sentinelle"] = {
213210,
274933,
275634,
275655,
292402,
302473,
},
["Invocation de Noisette"] = {
213211,
},
["Invocation d’Iadreth"] = {
213215,
},
["Regard de jugement"] = {
213221,
213222,
213223,
314647,
314650,
314656,
317595,
},
["Nova cauchemardesque"] = {
213224,
},
["Marque du Lys crépusculaire"] = {
213225,
},
["Recrue de la Société empyréenne"] = {
213226,
},
["Déguisement de Sacrenuit"] = {
213228,
},
["Invocation d’Horux"] = {
213230,
},
["Invocation de Zorux"] = {
213231,
},
["Œufs pourris"] = {
213232,
},
["Invité indésirable"] = {
213233,
213235,
340857,
},
["Bouclier relique"] = {
213234,
},
["Zone de vérité"] = {
213236,
213237,
},
["Voir la relique"] = {
213246,
},
["Conversation entre Ishpip et le maître"] = {
213247,
},
["Transmutation : minerai en tissu"] = {
213248,
213259,
251310,
},
["Transmutation : tissu en peaux"] = {
213249,
213260,
251314,
},
["Transmutation : peaux en minerai"] = {
213250,
213261,
},
["Transmutation : minerai en herbes"] = {
213251,
213262,
251309,
},
["Transmutation : tissu en herbes"] = {
213252,
213263,
},
["Transmutation : peaux en herbes"] = {
213253,
213264,
},
["Transmutation : poissons en gemmes"] = {
213254,
213266,
251822,
},
["Transmutation : viande en pantalon"] = {
213255,
213267,
},
["Transmutation : viande en mascotte"] = {
213256,
213268,
251808,
},
["Transmutation : Sang de Sargeras"] = {
213257,
213271,
},
["Pierre de faille instable"] = {
213258,
},
["Iadreth Ping - Intro"] = {
213265,
},
["Iadreth Ping - Wave 1 Complete"] = {
213269,
},
["Iadreth Ping - Wave 2 Complete"] = {
213270,
},
["Iadreth Ping - Banter Self"] = {
213272,
},
["Droits du sang"] = {
213273,
},
["Explosion : Marque incendiaire"] = {
213275,
213276,
},
["Répartition d’indice"] = {
213280,
213285,
225474,
},
["Radiation gangrenée"] = {
213282,
213284,
213287,
213292,
},
["Pour la gloire !"] = {
213289,
},
["Création d’étincelle"] = {
213293,
219297,
},
["Commander Area Trigger"] = {
213295,
},
["Cancel Commander Ping Aura"] = {
213296,
},
["Cuisson de viande"] = {
213297,
262246,
},
["Poils dressés"] = {
213299,
},
["Indignation justifiée"] = {
213304,
},
["Regard fuyant"] = {
213305,
},
["Steak consistant"] = {
213308,
},
["Vol vers la Chute d’Ashamane"] = {
213310,
213317,
213321,
213322,
},
["Iadreth Ping - Escort Complete"] = {
213311,
},
["Rugissement de la mère de la tanière"] = {
213312,
},
["Ping du corvursidé"] = {
213315,
},
["Hippogriffe de la Sylverêve"] = {
213318,
213319,
213330,
213332,
},
["Échec de la survie"] = {
213323,
},
["Explosion : orbe arcanique"] = {
213328,
213390,
},
["Tournoyer"] = {
213331,
},
["Mains en l’air"] = {
213333,
213360,
},
["Vol vers la Sylverêve"] = {
213335,
213336,
225016,
},
["Couchage pour mascotte"] = {
213337,
299578,
},
["Grand noble-bois du Nord"] = {
213339,
},
["Naissance d’horreur corruptrice"] = {
213345,
},
["Suramar Demon Reaction Ping - Citizen"] = {
213348,
},
["Infernal cœur-de-braise"] = {
213349,
},
["Infernal givréclat"] = {
213350,
},
["Rituel du corvursidé"] = {
213351,
},
["Memory Actor Visual"] = {
213352,
},
["Heurtoir sismique"] = {
213354,
213355,
213356,
},
["Mouvements de bras"] = {
213357,
},
["Justice absolue d’Akainu"] = {
213359,
},
["Expert en survie"] = {
213362,
},
["Le Rêve - chronomètre mode mythique"] = {
213364,
},
["Changement de danse"] = {
213365,
},
["Visuel de chauffard"] = {
213366,
},
["Fin de la danse"] = {
213367,
},
["Conversation avec le druide Farouche"] = {
213368,
},
["Soins de la Grue"] = {
213370,
213373,
},
["Annulation de la danse"] = {
213371,
},
["Dissipation de souvenir"] = {
213372,
},
["Vague d’aura d’interaction de souvenir 1"] = {
213374,
},
["Venez par ici"] = {
213375,
},
["Infusion vivifiante"] = {
213376,
},
["Tir tonitruant"] = {
213379,
},
["Échec du rituel"] = {
213383,
235036,
311898,
},
["Invocation de bière bourbeuse"] = {
213387,
213388,
},
["Pièges de dispersion"] = {
213396,
213401,
213402,
213406,
213412,
404533,
},
["Ame vagabonde"] = {
213404,
},
["Bière bourbeuse"] = {
213408,
},
["Démoniaque"] = {
213410,
321453,
426115,
},
["Pauvre âme en perdition"] = {
213413,
},
["Intoxication alimentaire"] = {
213416,
217846,
},
["Résultats de Naralex"] = {
213419,
},
["Fracassement de tentacules"] = {
213420,
},
["Essence d’âme"] = {
213422,
},
["Réaction au camp de Nesingwary"] = {
213425,
},
["Déflagration circulaire"] = {
213426,
360076,
360161,
360165,
360172,
360206,
360209,
367747,
},
["Dégâts artificiels"] = {
213428,
219655,
226829,
},
["Enlever objets"] = {
213429,
},
["Fouette-tempête"] = {
213430,
},
["Aigle avide"] = {
213431,
},
["Battle Worm 2 (Skyhorn)"] = {
213433,
},
["Cuvée spéciale du voyageur"] = {
213435,
213436,
213437,
213438,
},
["Battle Worm 1 (Rivermane)"] = {
213439,
},
["Battle Worm 3 (Stonedark)"] = {
213440,
},
["Ame damnée"] = {
213441,
},
["Totem crin-de-rive"] = {
213442,
213444,
},
["Saut de Zotstik"] = {
213446,
},
["Chronomètre de disparition de diablotin"] = {
213452,
},
["Amélioration de gangreforge"] = {
213453,
},
["Aura de souvenir"] = {
213454,
1225806,
1225807,
},
["Ping Thalyssra (Scenes from a Memory)"] = {
213455,
},
["Vague d’aura d’interaction de souvenir 2"] = {
213459,
},
["Vague d’aura d’interaction de souvenir 3"] = {
213461,
},
["Suppression de Mascarade"] = {
213462,
226740,
232769,
},
["Domination de démon"] = {
213463,
225561,
},
["Mitraillage de Corne-Céleste"] = {
213467,
213474,
241897,
},
["Vague d’aura d’interaction de souvenir 4"] = {
213468,
},
["Défense de Chen"] = {
213471,
},
["Magie simiesque"] = {
213472,
},
["Lancer de glande séricigène"] = {
213481,
},
["Création de diamant"] = {
213482,
},
["Filet de toile"] = {
213483,
213484,
},
["Création de rossignols"] = {
213485,
},
["Image démoniaque"] = {
213486,
},
["Détruire le démon"] = {
213488,
},
["Mort du corvursidé"] = {
213489,
},
["Mousse-tache"] = {
213494,
213495,
214372,
214373,
},
["Bombe de fortune"] = {
213500,
},
["Brouillard arcanique"] = {
213504,
},
["Trajet en bateau"] = {
213507,
229059,
229061,
229549,
258957,
262440,
287703,
287749,
287750,
},
["Fonts profanés"] = {
213515,
},
["Resurgence (debug)"] = {
213517,
},
["Nova de lave"] = {
213518,
},
["Pierre de combat immaculée"] = {
213521,
},
["Equipage maudit"] = {
213522,
213523,
213530,
249930,
249931,
249951,
},
["Brave-guerrier soigné"] = {
213524,
},
["Fracasser les matelots"] = {
213532,
213533,
},
["Drake Dead Aura"] = {
213536,
},
["Epinglage sanglant"] = {
213537,
},
["Tirs rapides"] = {
213538,
},
["Récupérer la clé de Mornath"] = {
213558,
},
["Tourbillon toxique"] = {
213559,
1316351,
1316352,
1316353,
1316354,
1316811,
1318637,
},
["Drake Dead Aura Effect (2)"] = {
213561,
},
["Kill Credit: \"Estate Jewelery: Haute Claw-ture\""] = {
213562,
},
["Kill Credit: Murloc Finale"] = {
213563,
},
["Animation : orbe arcanique"] = {
213564,
},
["Animation : Marque incendiaire"] = {
213567,
},
["Course folle du loup de mer"] = {
213580,
213581,
213584,
213588,
213590,
},
["Rafale stridente"] = {
213582,
238590,
336584,
},
["Barrage de corruption"] = {
213585,
213586,
213587,
213591,
213592,
},
["Invocation du pilier de la Création"] = {
213589,
},
["Masque"] = {
213601,
1231362,
},
["Kill Credit: Arrexis Note Found"] = {
213603,
},
["Complete Event"] = {
213604,
213671,
213684,
213827,
214149,
214150,
214151,
214152,
214153,
214154,
214155,
214156,
214157,
214159,
214160,
214161,
},
["Souffle d’Ombreflamme"] = {
213607,
213608,
216006,
},
["Protection sacrée"] = {
213610,
233473,
234682,
240521,
},
["Convocation de l’ombre"] = {
213612,
213637,
213639,
213641,
213643,
213647,
213649,
},
["Réanimation de cavalier"] = {
213614,
213633,
213679,
213930,
215173,
215174,
215175,
215181,
217690,
217691,
217692,
220560,
220561,
220562,
224211,
224227,
},
["Explosion d’arbrisseau"] = {
213615,
213619,
375591,
},
["Le sanctuaire en péril"] = {
213616,
213675,
228497,
},
["Disparition de porte"] = {
213618,
214818,
},
["Taillade cruelle"] = {
213620,
},
["Couvert de glace"] = {
213621,
213622,
},
["Expulsion d’âme"] = {
213625,
213638,
213648,
272233,
272234,
272238,
288857,
288858,
288859,
290085,
319390,
319414,
319420,
319633,
},
["Fureur du Crépuscule"] = {
213627,
301973,
301977,
302006,
302009,
1270250,
},
["Purifier la maladie"] = {
213634,
440006,
},
["Recrue du Buffle"] = {
213636,
213727,
213729,
218101,
218102,
218103,
218113,
218114,
218115,
},
["Purification des toxines"] = {
213644,
426184,
440013,
},
["Lame de flammes"] = {
213653,
},
["Barrière d’énergie arcanique"] = {
213655,
},
["Œil de l’effroi"] = {
213656,
220242,
446261,
},
["Rugissement de terreur"] = {
213657,
},
["Préparation : Breuvage de vivacité"] = {
213658,
289922,
},
["Last Bunny Ping"] = {
213659,
},
["Third Bunny Ping"] = {
213660,
},
["Second Bunny Ping"] = {
213661,
},
["First Bunny Ping"] = {
213662,
},
["Toiles suffocantes"] = {
213663,
373027,
373048,
373085,
395306,
},
["Breuvage de vivacité"] = {
213664,
224551,
354540,
},
["Brume maraudeuse"] = {
213665,
},
["Se révéler"] = {
213668,
213683,
214677,
},
["Boule de toile"] = {
213669,
227228,
},
["Téléportation : caveau d’Alodi"] = {
213681,
},
["Aveuglement solaire"] = {
213682,
},
["Appel de la couvée"] = {
213687,
224659,
224661,
225227,
241494,
438877,
438879,
438883,
},
["Millhouse Intro Conversation"] = {
213695,
},
["Cosmetic Arcane Lightning"] = {
213696,
},
["Aura de délai de vague 4"] = {
213700,
},
["Donner des rafraîchissements invoqués"] = {
213704,
225715,
225722,
},
["Fin de Communion arcanique"] = {
213705,
},
["Kill Credit:Ly'leth Lunastre"] = {
213706,
},
["Despawn All Memories"] = {
213707,
},
["Marche sur l’eau de trotteur aquatique"] = {
213710,
},
["Frappe prudente"] = {
213712,
},
["Eaux donneuses de vie"] = {
213713,
213714,
213722,
},
["S’équiper de l’épée en mousse verte"] = {
213715,
},
["Fourth Bunny Ping"] = {
213717,
},
["Fifth Bunny Ping"] = {
213718,
},
["Sixth Bunny Ping"] = {
213719,
},
["Seventh Bunny Ping"] = {
213720,
},
["Aura sanguinaire de Destin et Fortune"] = {
213721,
},
["Consumer les âmes"] = {
213723,
213732,
},
["Chant des profondeurs"] = {
213728,
264241,
},
["Scorie mobile"] = {
213730,
213731,
213733,
213734,
},
["Venin de jeune araignée"] = {
213741,
213758,
},
["Écaille de fer"] = {
213742,
},
["Sables sismiques"] = {
213743,
213748,
},
["Mana Wine Kill Credit"] = {
213751,
},
["Recrue du Tigre"] = {
213752,
213755,
213756,
218093,
218094,
218095,
218149,
218150,
218151,
},
["Update Player Phase/Auras After 1 Sec"] = {
213759,
},
["Brasier sacrificiel"] = {
213763,
213765,
213768,
},
["Amalgame rampant"] = {
213766,
},
["Recrue de la Grue"] = {
213767,
213774,
213775,
},
["Apparition d’horreur rampante"] = {
213773,
213776,
},
["Conjuration d’élémentaire"] = {
213783,
},
["Repas copieux"] = {
213787,
273803,
445120,
1226167,
},
["Création d’un mastodonte bleu"] = {
213792,
},
["Eau bouillonnante"] = {
213794,
240480,
},
["Explosion de givre de Kalecgos"] = {
213798,
},
["Création d’un mastodonte turquoise"] = {
213799,
},
["Création d’un mastodonte vert"] = {
213800,
},
["Création d’un mastodonte gris"] = {
213802,
},
["Eléments instables"] = {
213806,
},
["Jaillissement de magie"] = {
213808,
213809,
},
["Invocation d’un mastodonte bleu"] = {
213810,
},
["Tenir le fusil"] = {
213811,
253724,
},
["Invocation d’un mastodonte vert"] = {
213812,
},
["Invocation d’un mastodonte turquoise"] = {
213813,
},
["Invocation d’un mastodonte gris"] = {
213814,
},
["Explosion périodique de givre de Kalecgos"] = {
213817,
},
["En avant toute !"] = {
213818,
220185,
},
["Arme de poing"] = {
213819,
384391,
384404,
},
["Anneau curieusement chargé"] = {
213821,
},
["Hurlement massif"] = {
213822,
241876,
},
["Mandibules dévorantes"] = {
213823,
},
["Bond tranchant"] = {
213824,
},
["Invocation de lutins de flammes"] = {
213825,
213832,
213841,
},
["Eau jaillissante"] = {
213828,
},
["Porter le sac"] = {
213834,
},
["Malédiction de soie"] = {
213836,
},
["Cercle rituel ténu"] = {
213837,
237784,
},
["Grâce du feu follet"] = {
213838,
226314,
},
["Flammes rayonnantes"] = {
213839,
213840,
},
["Tenir une arme de poing"] = {
213845,
},
["Tirer avec une arme de poing"] = {
213848,
},
["Feu follet protecteur"] = {
213849,
},
["Broyage écrasant"] = {
213851,
213856,
},
["Duplication : orbe arcanique"] = {
213852,
},
["Animation : Marque de givre"] = {
213853,
},
["Décharge d’énergie"] = {
213855,
213863,
410083,
},
["Enchantement glacial"] = {
213864,
216389,
},
["Lave gangrenée"] = {
213865,
235263,
243091,
251701,
251702,
},
["Enchantement flamboyant"] = {
213867,
225726,
253582,
253583,
253654,
253664,
},
["Salve cristalline"] = {
213868,
},
["Enchantement magique"] = {
213869,
},
["Enchantement gangrené"] = {
213870,
},
["Kill Credit: Focus Taken"] = {
213880,
},
["Kyrtos Finale Cosmetic Phase"] = {
213881,
},
["Invocation d’une abomination arcanique"] = {
213885,
},
["Puissance accrue"] = {
213889,
},
["Boule de feu test"] = {
213892,
},
["Trait cristallin"] = {
213895,
},
["Expulsion de puissance"] = {
213900,
},
["Bienvenue à la Chute d’Ashamane"] = {
213906,
},
["Détermination inflexible"] = {
213907,
213908,
214374,
214376,
216424,
298614,
},
["Essence des défunts"] = {
213911,
},
["Invocation d’une âme en peine/banshee"] = {
213912,
},
["Harnais de chien du magma gangrené"] = {
213916,
},
["Application de shader d’interaction par les souvenirs"] = {
213917,
},
["Offrande de sang"] = {
213918,
},
["Réanimation de cavalier - Aura de givre"] = {
213919,
213920,
},
["The Shrine in Peril - Abandon"] = {
213922,
},
["Immortal Soul: Illidan Client-Side Scene - Altruis"] = {
213923,
},
["Fangs of the Devourer Demon React Aura"] = {
213925,
},
["Réanimation de cavalier - Aura"] = {
213932,
215201,
217693,
220847,
},
["Balayage de harpon"] = {
213933,
},
["Invocation de Rose Eau-Sage"] = {
213937,
214307,
},
["Voyager avec Croc-d’Ebène"] = {
213939,
213940,
213968,
214609,
},
["Glissement dans le temps"] = {
214324,
},
["Intro de tête qui parle (Ce qui se trouve à Tombelune)"] = {
213941,
},
["Aura d’arrêt d’invocation de Rose Eau-Sage"] = {
213943,
226404,
},
["Voyage vers Falanaar"] = {
213944,
213945,
},
["Toile enflammée"] = {
213946,
},
["Invocation de Corine"] = {
213948,
},
["General Trigger 20"] = {
213949,
},
["Traqueur de Corine"] = {
213950,
},
["General Trigger 21"] = {
213952,
},
["Remove Corine Tracker"] = {
213953,
},
["Tenir le plateau"] = {
213954,
},
["Q:42430 Start"] = {
213957,
},
["Appeler la monture"] = {
213960,
270237,
270239,
1220959,
},
["Worg en train de manger"] = {
213961,
},
["Attaque désespérée"] = {
213962,
265754,
271768,
},
["Chancre de flétrissement"] = {
213963,
341949,
},
["Millhouse Summon Conversation"] = {
213964,
},
["Invocation de Milhouse Tempête-de-Mana"] = {
213966,
},
["Milhouse Tempête-de-Mana est proche"] = {
213967,
},
["Don du martyr"] = {
213969,
},
["Rafale captivante"] = {
213975,
},
["Assassin fantôme"] = {
213986,
216883,
},
["Imprégnation d’essence"] = {
213987,
213991,
213992,
213993,
213994,
},
["Afflux titubant"] = {
213988,
},
["Interrupteur endommagé"] = {
213989,
213996,
},
["Trou d’éclat"] = {
213990,
},
["Plongeon du corbeau"] = {
214001,
214002,
},
["Jouer avec le feu"] = {
214004,
214005,
214006,
214007,
},
["Déverrouillage de portail"] = {
214008,
214009,
214010,
214011,
214012,
214013,
},
["Nuit d’horreur"] = {
214023,
214024,
},
["Sillage olfactif"] = {
214025,
214026,
},
["Obsédé"] = {
214029,
},
["Magie ténue"] = {
214030,
},
["Let it Go v2"] = {
214031,
},
["Chargé arcaniquement"] = {
214034,
214035,
},
["Mana volatil"] = {
214039,
214040,
214041,
214042,
214044,
474512,
1215904,
1223001,
1223002,
},
["Néant crépitant"] = {
214058,
214061,
214072,
214173,
},
["Kill Credit: Daio Challenge Won"] = {
214059,
},
["Transport de poisson"] = {
214064,
},
["Naissance cauchemardesque"] = {
214065,
},
["Bombe pesticide"] = {
214066,
214067,
214073,
214078,
},
["Invocation de sorcépée"] = {
214068,
214069,
214070,
214071,
214087,
},
["Chronomètre de murmures chargés d’Aluneth (30 minutes)"] = {
214074,
},
["Aura de barrière d’énergie arcanique"] = {
214075,
},
["Murmures chargés d’Aluneth"] = {
214077,
},
["Message codé"] = {
214079,
218892,
},
["Kill Credit: Seal A"] = {
214084,
},
["Kill Credit: Seal B"] = {
214085,
},
["Kill Credit: Seal C"] = {
214086,
},
["Blizzard de remplissage rect"] = {
214088,
},
["Scène : intro de Tombelune"] = {
214097,
},
["Invocation d’Aluneth - Lapin - charge"] = {
214098,
},
["Voler vers Faronaar"] = {
214099,
},
["Grapple Gun Visual"] = {
214101,
},
["Marque du Puits de la nuit"] = {
214104,
},
["Intro du scénario d’acquisition du mage Givre"] = {
214106,
},
["Abandonner la quête - Mage Givre"] = {
214107,
214108,
},
["Technique de couverture"] = {
214111,
},
["Millhouse Artifact Vault Conversation"] = {
214113,
},
["Brasier de grog"] = {
214116,
},
["Lancer le grog"] = {
214117,
294902,
294903,
},
["Ruisselant de grog"] = {
214118,
},
["Invocation d’un jeune drake"] = {
214119,
},
["Champ de transposition"] = {
214122,
214123,
},
["Pacte de sang du Trompeur"] = {
214131,
214134,
},
["Millhouse Artifact Vault Conversation 2"] = {
214132,
},
["Porte un tonneau"] = {
214133,
217059,
249732,
260516,
289024,
302318,
317266,
},
["PH - Beacons Get Full Mastery Lightbringer Benefit"] = {
214135,
},
["Antitoxine du Néant"] = {
214140,
214142,
},
["Bombe de vortex"] = {
214145,
214178,
224158,
224161,
224162,
},
["Musquard de bât"] = {
214146,
},
["Voyage spirituel"] = {
214147,
214170,
378106,
378107,
},
["Boost 2.0 [Warrior] - Full Rage"] = {
214148,
},
["Quête ajoutée : le bastion de Tombelune"] = {
214172,
214174,
},
["Mener des musquards"] = {
214176,
},
["Frappes démoniaques"] = {
214177,
214179,
214180,
},
["Projections bourbeuses"] = {
214181,
223865,
},
["Scène : fin de Tombelune OBSOLÈTE"] = {
214188,
},
["Fin du bastion de Tombelune terminée"] = {
214189,
},
["Dummy Test Spell"] = {
214192,
},
["Aura de gardien de la transition de marchevallon"] = {
214193,
},
["Couronne de l’ombre"] = {
214197,
214199,
214201,
314536,
314569,
314579,
456295,
456297,
456309,
},
["Règne de la loi"] = {
214202,
1249271,
1327766,
1327776,
1327779,
},
["Corruption volatile"] = {
214204,
214216,
214220,
214227,
214230,
214231,
312595,
},
["Trinité"] = {
214205,
290793,
},
["Boucle d’Ethel Eau-Sage - inactive"] = {
214207,
},
["Initialisation - Mythique"] = {
214209,
},
["Initialize - LFR"] = {
214210,
},
["Boucle d’Ethel Eau-Sage - en mouvement"] = {
214211,
225676,
},
["Invocation de tourmenteur 01 (diablotin serviteur)"] = {
214214,
},
["Invocation de tourmenteur 02 (diablotin serviteur)"] = {
214215,
},
["Invocation de tourmenteur 03 (diablotin serviteur)"] = {
214217,
},
["Invocation de tourmenteur 04 (diablotin serviteur)"] = {
214218,
},
["Invocation de tourmenteur (boss satyre)"] = {
214219,
},
["Protection du Puits de la nuit"] = {
214221,
},
["Malédiction ultime de Kazaak"] = {
214225,
214292,
387483,
},
["Lame arquée"] = {
214226,
224511,
262907,
262926,
},
["Déclencheur VO"] = {
214234,
},
["Illusion de seau"] = {
214242,
},
["Immortal Soul: Illidan Client-Side Scene - Kayn"] = {
214243,
},
["Protection rituelle géante"] = {
214246,
},
["Protection atténuant la gangrène activée"] = {
214247,
},
["Alha'ara Summoning Conversation"] = {
214250,
},
["Cosmetic Holy Cast"] = {
214252,
},
["Alha’ara fait apparaître des esprits"] = {
214258,
},
["Appel de démon"] = {
214259,
214267,
242645,
242646,
},
["Orage tempétueux"] = {
214260,
214265,
214273,
214452,
},
["Epuisement de l’âme"] = {
214261,
},
["Décharge des tempêtes"] = {
214262,
},
["Exécution démoniaque"] = {
214270,
},
["Séduction démoniaque"] = {
214271,
},
["Gigue de Mousi"] = {
214272,
},
["Adjuration"] = {
214277,
214283,
355066,
355080,
355082,
},
["Petite flaque d’huile"] = {
214280,
214281,
},
["Le chef des Illidari : salut illidari"] = {
214282,
},
["Boucle d’Ethel Eau-Sage - debout"] = {
214285,
},
["Suppression du Néant"] = {
214286,
218287,
225243,
},
["Conversation: Signal Flare"] = {
214287,
},
["S’équiper de l’arme récupérée"] = {
214290,
},
["Alha’ara ranime Barbe-Salée"] = {
214291,
},
["Grand-maman est là"] = {
214293,
},
["Liens démoniaques"] = {
214298,
},
["Taillade crépitante"] = {
214301,
224510,
},
["Éruption d'ombres"] = {
214302,
214312,
214313,
214315,
214477,
251033,
},
["Millhouse Random Conversation Trigger"] = {
214306,
},
["Cancel Ethel Summon"] = {
214309,
},
["Conversation - TH - Entrance"] = {
214314,
},
["Kill Credit: Emmarel Shadewarden"] = {
214317,
},
["Conversation - TH - Withered Stage 2"] = {
214318,
},
["Récompense en cas de victoire sur la Mer tourmentée (sanctuaire 02)"] = {
214319,
},
["Conversation - TH - One Switch Stage 2"] = {
214321,
},
["Chevaucher un élan"] = {
214322,
},
["Tonneau explosif"] = {
214326,
325153,
388867,
},
["Vile embuscade"] = {
214328,
214339,
214346,
214348,
215215,
215219,
215253,
},
["Ping Snaggle"] = {
214329,
},
["Aura ABS du sceptre des marées"] = {
214330,
},
["Hunter - Mech Pet Chat"] = {
214331,
},
["Incantation de portail démoniaque"] = {
214332,
},
["Entrée dans la zone de déclenchement de Rassemblement d’élans"] = {
214333,
214347,
},
["Perception des marées"] = {
214334,
},
["Amélioré"] = {
214338,
},
["Hunter - Treble Arrives"] = {
214343,
},
["Ping Guardians"] = {
214344,
307843,
312028,
312075,
314887,
},
["Sceau d’invocation supérieure de Wilfred"] = {
214345,
337020,
},
["Essence cauchemardesque"] = {
214349,
214350,
},
["Sujet : Ragnvald Drake-Né"] = {
214353,
},
["Sujet : Finna Bjornsdottir"] = {
214354,
},
["Déflagration démoniaque"] = {
214355,
},
["Lancer de bolas"] = {
214357,
214473,
214542,
214544,
220419,
220420,
},
["Uppercut démoniaque"] = {
214358,
},
["Anneau de gangregivre"] = {
214359,
214364,
},
["Bolas Launcher Test"] = {
214360,
},
["Orathis Holding Seed Visual"] = {
214362,
},
["Intro du scénario d’acquisition Voleur Assassinat"] = {
214363,
},
["Corps cristallin"] = {
214366,
},
["Lames d’assassin"] = {
214368,
},
["Grimoire de la voie des Arcanes"] = {
214370,
},
["Rapide comme l’éclair : gangreportail"] = {
214378,
},
["Inspection de la caisse"] = {
214379,
},
["Sujet : Svergan Ombrevoile"] = {
214381,
},
["Sujet : Hymdall"] = {
214382,
},
["Sujet : Nain de fer"] = {
214383,
},
["Sujet : roi Ymiron"] = {
214384,
},
["Sujet : Thorim"] = {
214385,
},
["Sujet : Hodir"] = {
214386,
},
["Téléporteur érédar sortant"] = {
214390,
},
["Mimétisme"] = {
214391,
345716,
412454,
},
["Regard léthargique"] = {
214392,
214401,
},
["Aura de gardien marchevallon"] = {
214393,
},
["Décharge de mana"] = {
214394,
},
["Barbe-Salée ressuscité"] = {
214395,
},
["Conversation - TH - Ruin Entrance"] = {
214398,
},
["Téléporteur de Vargoth sortant"] = {
214400,
},
["Gardienne Stellagosa + aura scénique"] = {
214402,
},
["Puissance de Magtheridon"] = {
214403,
214404,
},
["Conversation - TH - Jump End"] = {
214405,
},
["Invocation d’un gardien marchevallon"] = {
214406,
},
["Maintien d’invocation : gardien marchevallon"] = {
214407,
},
["Bond du tonnerre"] = {
214408,
214409,
},
["Tonneau plein"] = {
214428,
},
["Conversation - Arrived at Meryl"] = {
214432,
},
["Fist of Ra-Den AFK Aura"] = {
214438,
},
["Invocation de portail démoniaque"] = {
214442,
},
["Conversation - TH - Door Instructions Stage 2"] = {
214446,
},
["Cornes fracassantes"] = {
214448,
214453,
},
["Flammes asphyxiantes"] = {
214449,
214459,
},
["Cauchemars entravants"] = {
214454,
214460,
214462,
214463,
214505,
},
["Bêlement déchirant"] = {
214461,
},
["Conversation - Alodi Talk - Dogs - JMC"] = {
214465,
},
["Conversation - Alodi Talk - Upper Area - JMC"] = {
214466,
},
["Conversation - Alodi Talk - Cliff - JMC"] = {
214467,
},
["Sur le sentier Brise-Vent"] = {
214468,
},
["Ping Raging Tempests"] = {
214470,
},
["Piétinement pesant"] = {
214472,
},
["Conversation - TH - Enter Arachnid Section Stage 5"] = {
214474,
},
["Bolas enflammées"] = {
214476,
214479,
220467,
220468,
},
["Cristal tellurique radieux"] = {
214482,
},
["Corde de Maiev, prêtresse de la Lune"] = {
214484,
},
["Energize (Longer, DNT)"] = {
214487,
},
["Festin du Cauchemar"] = {
214488,
214490,
},
["Anomalie gênante"] = {
214489,
214491,
},
["Ames cauchemardesque"] = {
214497,
},
["Conversation - Boss Defeated"] = {
214498,
},
["Conversation finale de boss terminée"] = {
214499,
},
["Flammes infernales et soufre"] = {
214500,
214503,
214539,
},
["Kill Credit: Unseen Protection"] = {
214504,
},
["Ricochet stellaire"] = {
214508,
214519,
226104,
},
["Ping Ebonhorn"] = {
214509,
},
["Invisibilité démoniaque"] = {
214510,
},
["Suppression de barrière"] = {
214512,
220011,
334801,
1235643,
1235644,
},
["Lune cramoisie"] = {
214513,
214515,
214518,
214520,
214521,
214523,
},
["Colère céleste"] = {
214514,
},
["Brumes de sagesse"] = {
214516,
},
["Costume de Finley"] = {
214517,
},
["Lance des cauchemars"] = {
214529,
},
["Rapide comme l’éclair : explosion de la caisse"] = {
214531,
},
["Confrontation au Temple noir : téléportation au scénario du Temple noir - version d’Altruis"] = {
214536,
},
["Invocation de lance-bolas"] = {
214537,
214538,
219123,
},
["Effondrement de cauchemar"] = {
214540,
214543,
},
["Piétinement lourd"] = {
214541,
395936,
412283,
412614,
},
["Conversation - Alodi Talk - Flying To Scenario - JMC"] = {
214546,
},
["Soulèvement"] = {
214552,
257608,
257612,
257615,
257617,
259717,
259718,
259720,
268070,
270438,
272511,
272756,
273615,
274213,
280568,
319273,
375943,
376343,
376484,
376487,
386543,
396286,
396288,
408092,
409298,
410295,
410296,
410297,
410298,
419911,
424527,
431620,
445460,
1219253,
1219254,
1219255,
1219257,
1225014,
1233793,
1306008,
1306011,
1306015,
1306052,
1306329,
},
["Abandonner la quête des bolas"] = {
214554,
},
["Invocation de Baron"] = {
214555,
},
["Baron est proche"] = {
214556,
},
["Corine Escort Combat Ping"] = {
214558,
},
["Cancel Summon Aura"] = {
214562,
},
["Hunter - Rush Arrives"] = {
214563,
},
["Échelle : 90-110%"] = {
214567,
},
["Disparition de Corine"] = {
214568,
},
["Entraves d’exercice de la famille Zodyck"] = {
214569,
},
["Skjoldr, sanctuaire d’Ivagont"] = {
214576,
},
["Crotales cornus"] = {
214579,
214581,
214641,
240711,
},
["Enervement de cornerunes"] = {
214580,
214590,
},
["Capture de Verstok"] = {
214585,
},
["Cancel/Complete Scene - Verstok's Capture"] = {
214586,
},
["Essence du Rêve : Orneval"] = {
214587,
214588,
},
["Armure algide"] = {
214589,
289400,
},
["Arcane Channeling - Credit Scenario"] = {
214592,
},
["Niveau de rituel 1"] = {
214595,
},
["Charge territoriale"] = {
214596,
214597,
},
["Lancer de tonneau de poissons"] = {
214598,
},
["Essence du Rêve : bois de la Pénombre"] = {
214599,
214601,
},
["Niveau de rituel 2"] = {
214600,
},
["Niveau de rituel 3"] = {
214602,
},
["Fourche"] = {
214603,
},
["Essence du Rêve : Féralas"] = {
214604,
214605,
},
["Renforcement du Vide"] = {
214606,
251328,
383900,
403284,
403287,
403303,
403304,
403305,
403306,
403308,
404557,
404564,
406915,
406916,
406917,
406920,
406922,
408577,
410631,
410654,
411718,
450138,
450150,
1237083,
1238919,
1238921,
1238922,
},
["Barre de sorts de rituel géante"] = {
214607,
},
["Tribune pré-rivage Brisé"] = {
214608,
},
["Essence du Rêve : les Hinterlands"] = {
214610,
214612,
},
["En rogne !"] = {
214613,
275370,
455062,
},
["Piège d’énergie arcanique"] = {
214615,
},
["Essence du Rêve"] = {
214616,
214623,
423997,
424000,
424258,
424666,
},
["Pisteur endormi"] = {
214617,
},
["Décomposition purulente"] = {
214618,
},
["Rune piège d’énergie arcanique"] = {
214619,
},
["Poigne de Xalan le Redouté"] = {
214620,
},
["Robustesse du seigneur de guerre"] = {
214622,
214624,
},
["Explosion d'ombreflamme"] = {
214627,
214628,
242554,
242555,
242565,
242643,
242644,
},
["Éclairs fracassants"] = {
214629,
},
["Aura de piège d’énergie arcanique"] = {
214630,
},
["Inspiration de Dejahna"] = {
214633,
214637,
281456,
},
["Éclair d’ébène"] = {
214634,
214851,
228599,
257537,
257538,
284752,
284815,
},
["Bug de décal"] = {
214635,
},
["Brouillard rouge"] = {
214638,
},
["Siège du lance-bolas"] = {
214639,
},
["Disparition d’Iadreth"] = {
214640,
},
["Invocation de portail vers le Temple noir"] = {
214642,
},
["Écailles d’acier"] = {
214643,
},
["Évanouissement"] = {
214644,
214646,
214647,
251597,
251598,
251600,
},
["Epuisement du seigneur de guerre"] = {
214648,
},
["Baron le gardien"] = {
214650,
},
["Essence des bleus"] = {
214653,
},
["Glace IX"] = {
214664,
},
["Piquetage"] = {
214669,
},
["Petit tambour"] = {
214674,
},
["Dents de rasoir"] = {
214675,
214676,
258798,
},
["Transformation en mode Maniaque de serviteur rouge - appel 02"] = {
214678,
},
["Transformation en mode Maniaque de serviteur rouge - appel 03"] = {
214679,
},
["Transformation en mode Maniaque de serviteur rouge - appel 04"] = {
214680,
},
["Transformation en mode Maniaque de serviteur rouge - appel 05"] = {
214681,
},
["Voile de fumée"] = {
214682,
312266,
},
["Gardien de Khadgar"] = {
214684,
},
["Bandage béni"] = {
214689,
227820,
228760,
259483,
259484,
},
["Plaques fragiles"] = {
214691,
},
["Plaque résonnante"] = {
214693,
214698,
214700,
214704,
},
["Étreinte de Phyrix"] = {
214694,
214705,
234689,
234693,
},
["Gangreportail piégé"] = {
214695,
},
["Clés arcaniques"] = {
214696,
},
["Explosion lors de l’arrivée au gangreportail"] = {
214699,
},
["Explosion du gangreportail"] = {
214701,
},
["Lâcher les clés"] = {
214702,
},
["Protection contre Explosion de cauchemar"] = {
214706,
},
["Graine antique"] = {
214708,
1257875,
},
["Vandros Cosmetic Channel"] = {
214709,
},
["Rage de la tempête"] = {
214713,
217365,
1310784,
},
["Récupération des Crocs d’Ashamane"] = {
214714,
},
["Poigne gangrenée et téléportation"] = {
214719,
214730,
214751,
},
["Crocs d’Ashamane - Abandon"] = {
214722,
214724,
214727,
},
["Entrer dans Hurlevent"] = {
214723,
},
["Destruction d’arme prodigieuse : Crocs d’Ashamane"] = {
214725,
},
["Monter à bord du bateau"] = {
214728,
268925,
271618,
},
["Conversation - Fel Ambush"] = {
214729,
},
["Vision d’ailes d’ébène"] = {
214733,
},
["Crocs déchiqueteurs"] = {
214736,
},
["Mages trouvés"] = {
214741,
},
["Marqueur infini de Saumehel"] = {
214742,
},
["Etoile naissante"] = {
214747,
214748,
214749,
214757,
},
["Boss Reveal Scene: Frost Mage"] = {
214758,
},
["Invocation de tambour"] = {
214759,
},
["Set Self to Drum Phase"] = {
214760,
},
["Cancel/Complete Scene - Frost Mage Boss Reveal"] = {
214762,
},
["Création de pile de tomes"] = {
214763,
},
["Création de vaisselle de qualité"] = {
214764,
},
["Création de la robe de Thalyssra"] = {
214765,
},
["Parchemins récupérés"] = {
214767,
},
["Phase : « Un ancien secret » - Critère rempli"] = {
214768,
},
["Suppression du gardien de Milhouse"] = {
214770,
},
["Invocation de tambour - Liste des menaces"] = {
214772,
},
["Conversation - Lose the Staff"] = {
214773,
},
["Hakkar apparaît"] = {
214774,
},
["Frissébène"] = {
214775,
},
["Il fait si froid dehors"] = {
214776,
},
["Éclat dentelé"] = {
214777,
},
["Téléportation : sortie du royaume érédar"] = {
214778,
},
["Conversation - Get Out of Eredar Realm"] = {
214780,
},
["Eclosion d’œuf d’araignée"] = {
214781,
},
["Cancel Temp Aura"] = {
214783,
},
["Accept Conversation"] = {
214784,
219986,
243507,
243537,
},
["Dress Conversation"] = {
214785,
},
["Tomes Conversation"] = {
214786,
},
["Apparition de jeunes araignées"] = {
214787,
214792,
470366,
470368,
470374,
},
["Scrolls Conversation"] = {
214788,
},
["Saumefond benthique"] = {
214791,
},
["Vigilant"] = {
214793,
225489,
254338,
333693,
450384,
},
["Entaille de sabre d’abordage"] = {
214794,
269996,
274957,
277300,
},
["Glaives de guerre du chaos"] = {
214795,
},
["Lames ensanglantées"] = {
214797,
214801,
},
["Hurlement d’Ingvar"] = {
214802,
},
["Gémissement de Svala"] = {
214803,
},
["Balise de Fal’adora activée"] = {
214805,
},
["Complainte d’Angrboda"] = {
214807,
},
["Pyroponey XL"] = {
214813,
214814,
},
["Canalisation d’agenouillement"] = {
214819,
},
["Complete Conversation"] = {
214822,
217774,
227830,
227836,
242827,
245541,
250343,
},
["Transfert orphique"] = {
214824,
},
["Flèches de vent"] = {
214826,
},
["Jeremy's Test Area Trigger"] = {
214833,
},
["Vol d’avenir"] = {
214834,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 1"] = {
214835,
},
["Tonneau enflammé"] = {
214852,
},
["Courroux-de-Lumière "] = {
214858,
},
["Bulle d’aide temporaire et technique passive générale"] = {
214859,
214863,
214866,
214867,
},
["Lien enflammé"] = {
214873,
},
["Bêtes du Cauchemar"] = {
214876,
},
["Brouillard prenant"] = {
214877,
214878,
225797,
},
["Transfert de personnalité"] = {
214880,
215065,
},
["Assemblage désactivé"] = {
214881,
},
["Dédoublement de la personnalité"] = {
214882,
215066,
},
["Corruption d’alliés de la nature"] = {
214884,
},
["Confrontation au Temple noir : rayon de la porte de Maléficiae"] = {
214885,
},
["Confrontation au Temple noir : Rayon accablant [masculin]"] = {
214886,
},
["Confrontation au Temple noir : Akama capture les Illidari"] = {
214888,
},
["Piège d’éclair"] = {
214889,
},
["Invocation de portail vers le Marteau gangrené"] = {
214890,
},
["Confrontation au Temple noir : téléportation au Marteau gangrené"] = {
214891,
},
["Discussion de Thal’kiel - Traqueffroi"] = {
214902,
},
["La gueule affamée"] = {
214903,
},
["Mord-dans-l’âme"] = {
214904,
},
["Brûlechair"] = {
214906,
},
["Discussion de Thal’kiel - BLOQUEUR de traqueffroi"] = {
214908,
},
["Satiété spirituelle"] = {
214909,
},
["Fureur de Goldrinn"] = {
214910,
},
["Crocs du premier"] = {
214911,
},
["Lien d’Ursoc"] = {
214912,
},
["Floraison de G’Hanir"] = {
214913,
},
["Flèches de Volevent"] = {
214915,
},
["Voix des dieux sauvages"] = {
214916,
},
["Sorcelame surpuissante"] = {
214918,
},
["Sorcelien"] = {
214919,
},
["Robustesse du voyageur"] = {
214920,
},
["Coups portés par le vent"] = {
214922,
},
["Toucher d’argent"] = {
214923,
},
["Lumière implacable"] = {
214924,
},
["Flamme interdite"] = {
214925,
},
["Murmures assombris"] = {
214927,
},
["Précision de tueur"] = {
214928,
},
["Acier maudit"] = {
214929,
},
["Lame de la Légion"] = {
214930,
},
["Puissance du gardien des tempêtes"] = {
214931,
},
["Coups briseterre"] = {
214932,
},
["Flux des marées"] = {
214933,
382039,
},
["Voleur d’âmes"] = {
214934,
},
["Puissance rémanente de Thal’kiel"] = {
214935,
},
["Acier incassable"] = {
214937,
},
["Rempart incassable"] = {
214939,
},
["Poigne infernale"] = {
214940,
},
["Discussion de Thal’kiel - Invocation de traqueffroi"] = {
214941,
},
["Révélation de Melris"] = {
214942,
},
["Discussion de Thal’kiel - Asservissement de démon"] = {
214944,
},
["Discussion de Thal’kiel - BLOQUEUR d’asservissement de démon"] = {
214945,
},
["Discussion de Thal’kiel - Invocation d’asservissement de démon"] = {
214946,
},
["Discussion de Thal’kiel - Œil de Kilrogg"] = {
214947,
},
["Discussion de Thal’kiel - BLOQUEUR d’Œil de Kilrogg"] = {
214948,
},
["Discussion de Thal’kiel - Invocation d’Œil de Kilrogg"] = {
214949,
},
["Discussion de Thal’kiel - BLOQUEUR de porte des démons"] = {
214950,
},
["Discussion de Thal’kiel - Porte des démons"] = {
214951,
},
["Discussion de Thal’kiel - Invocation de porte des démons"] = {
214952,
},
["Rite de déliement"] = {
214953,
},
["Rage de Svergan"] = {
214954,
},
["Pisteur de combat"] = {
214955,
},
["Gardes hostiles"] = {
214959,
},
["Kill Credit: Ebyssian Flashback"] = {
214960,
},
["Fourreau de givre"] = {
214962,
},
["Réduction de dégâts invisible"] = {
214963,
},
["Bulle gazeuse"] = {
214971,
},
["DK Shadow Channel"] = {
214973,
},
["Rayon de chevalier de la mort"] = {
214978,
227814,
231506,
},
["Sujet : archimage Kalec"] = {
214986,
},
["Cancel Disguise"] = {
214987,
},
["Ingestion de vie"] = {
214993,
214999,
215000,
215018,
},
["Hibou gardien"] = {
214994,
},
["Champion : Akama"] = {
215001,
},
["Discussion de Thal’kiel - BLOQUEUR de rituel d’invocation"] = {
215002,
},
["Discussion de Thal’kiel - Invocation de rituel d’invocation"] = {
215003,
},
["Discussion de Thal’kiel - Rituel d’invocation"] = {
215004,
},
["Arrêter le temps"] = {
215005,
},
["Conversation - Vrykul Missing"] = {
215006,
},
["Piéger un gangrechien"] = {
215007,
215010,
},
["Sujet : archimage Modera"] = {
215009,
},
["Tourne"] = {
215012,
452007,
},
["Quête de mage Givre terminée"] = {
215019,
215095,
215520,
},
["Quête acceptée : le fardeau du marchevallon"] = {
215021,
},
["Débitage"] = {
215025,
},
["Demon Illusion Spawn Cosmetic"] = {
215026,
},
["Deactivated Construct Cosmetic Freeze"] = {
215039,
},
["Faim persistante"] = {
215041,
215059,
215063,
},
["Viscères magiques"] = {
215043,
},
["Dummy Meat Cast"] = {
215044,
},
["Circuits résistants"] = {
215045,
},
["Incantation des Arcanes omni"] = {
215046,
},
["Vague de l’ombre"] = {
215047,
215058,
215089,
458873,
458874,
458875,
458876,
1222964,
1222965,
1281552,
1281553,
1281555,
1281557,
1283636,
1283638,
1283783,
},
["Aura d’énergie - état 01"] = {
215048,
},
["Griffure tranchante"] = {
215056,
},
["Chute des murs"] = {
215057,
},
["Tenir une pierre"] = {
215060,
},
["Griffes de fer"] = {
215061,
},
["Invocation de morceau de viande"] = {
215067,
},
["Ordre de Tak’theritrix"] = {
215068,
215069,
215074,
},
["Entrée - Sillage olfactif"] = {
215071,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
