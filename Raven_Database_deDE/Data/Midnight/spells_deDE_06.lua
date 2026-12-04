local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Stiller Selbstmord"] = {
115372,
149421,
163832,
167319,
173279,
177623,
186875,
204576,
241441,
241442,
245885,
257510,
257511,
257520,
257521,
257523,
257524,
258045,
258046,
265245,
265246,
283087,
283089,
290407,
291103,
291104,
291259,
291260,
298149,
325159,
328036,
328041,
331371,
339099,
344817,
346363,
349877,
349878,
349897,
352307,
352313,
352314,
361529,
361530,
361637,
362335,
362340,
362923,
363745,
363747,
366579,
373122,
373125,
456524,
1245160,
1245162,
1249819,
1250955,
1256755,
1256758,
1289091,
},
["Player Farm - Criteria Debug - All Tutorial Untilled"] = {
115383,
},
["Tutorial Tended"] = {
115387,
},
["Picken"] = {
115388,
121908,
134537,
162921,
171186,
222179,
229126,
255975,
256498,
258823,
265347,
316974,
331044,
331046,
340798,
355664,
377344,
392322,
394628,
429803,
1243939,
1244958,
1250996,
1264402,
},
["Pfeilschneller Karpfen - Tod"] = {
115389,
},
["Player Farm - Criteria Debug - All Tutorial Parched"] = {
115390,
},
["Player Farm - Criteria Debug - All Tutorial Growing"] = {
115391,
},
["Manaleuchtfeuer"] = {
115394,
218449,
},
["Mogumarodeur beschwören"] = {
115395,
},
["Schwarzochsengebräu"] = {
115399,
},
["Mogutodesrufer beschwören"] = {
115400,
},
["Ji-Lus Karrenladung"] = {
115402,
},
["Jadegeisterstoß"] = {
115405,
},
["Cancel Necrotic Pact"] = {
115406,
},
["Schattenvorhang"] = {
115407,
},
["Shadow Curtain Stalker Cosmetic"] = {
115409,
},
["Fluch der Shan'ze"] = {
115417,
},
["Trigger Hermit Hut NPCs"] = {
115420,
},
["Geistererscheinung der Shan'ze"] = {
115423,
115432,
115434,
115439,
},
["Hee Samtfuß beschwören"] = {
115424,
126846,
},
["Summon Mandori Door"] = {
115426,
},
["Krastinovian Achievement Spell"] = {
115427,
},
["Focus Energy Aura Canceller"] = {
115429,
},
["Cosmetic - Red Arrow"] = {
115431,
},
["Summon Pei-Wu Door"] = {
115435,
},
["Wilder Spalter"] = {
115436,
265019,
},
["Mandori Gate Entrance Credit"] = {
115442,
},
["Pei-Wu Gate Entrance Credit"] = {
115443,
},
["Lilian Voss Achievement Spell"] = {
115444,
},
["Ji-Lus Karren"] = {
115445,
},
["Entgiftung"] = {
115450,
173335,
209192,
218164,
},
["Alter Müffel freilassen"] = {
115452,
116424,
},
["It Does You No Good In The Keg: Holding 8 Kegs"] = {
115454,
},
["It Does You No Good In The Keg: Holding 6 Kegs"] = {
115461,
},
["It Does You No Good In The Keg: Holding 4 Kegs"] = {
115462,
},
["It Does You No Good In The Keg: Holding 2 Kegs"] = {
115463,
},
["Heilende Sphäre"] = {
115464,
123033,
123055,
125355,
128641,
128643,
128824,
163212,
202531,
205234,
224863,
386049,
386057,
},
["Ji-Lus Wagen beschwören"] = {
115468,
},
["Nimmerlaya-Wagenkarawane"] = {
115475,
},
["In Bewegung"] = {
115479,
123733,
154955,
},
["Altmodisches Insektenvernichtungsmittel"] = {
115481,
},
["Befallen!"] = {
115483,
},
["Player Farm - Summon Infested Green Cabbage"] = {
115484,
},
["Wackler"] = {
115489,
},
["Player Farm - Summon Wiggling Green Cabbage"] = {
115490,
},
["Summon Hermit Hut NPCs"] = {
115491,
},
["In Tents Channeling: Jilvici Fire Beam"] = {
115499,
},
["Wackelnde Feldfrucht ergreifen"] = {
115503,
203311,
},
["Start Quest"] = {
115508,
},
["Donnerfaust"] = {
115509,
116007,
238131,
242387,
242390,
392985,
393565,
393566,
455250,
},
["Geisterfalle der Shan'ze"] = {
115510,
117741,
117743,
},
["Sherpen freilassen"] = {
115512,
},
["Player Farm - Wiggling Demon Ping"] = {
115513,
},
["Ji-Lus Yaks beschwören"] = {
115514,
},
["Stacheliger Kugelfisch - Tod"] = {
115516,
},
["Behindernder Sprung"] = {
115517,
115521,
},
["Player Farm - Summon Voracious Virmen"] = {
115518,
},
["Wiggling Effect"] = {
115520,
},
["Rasender Geist"] = {
115523,
115524,
115542,
115570,
134534,
},
["Wiggling Trigger Aura"] = {
115525,
},
["Summon Ji-Lu's Yak 2"] = {
115526,
},
["Stacheliger Kugelfisch - Flucht"] = {
115527,
},
["Geisterspalten"] = {
115530,
},
["Stachelkette"] = {
115531,
115534,
138142,
176552,
178045,
178046,
182529,
},
["Attack Me"] = {
115532,
116344,
116418,
116458,
136411,
146539,
150425,
153324,
209879,
},
["Cosmetic - Ball & Chain"] = {
115533,
},
["Moguwegelagerer beschwören"] = {
115538,
},
["Pandaren Prisoners: Interaction Spell"] = {
115540,
},
["Yaks Get Moving"] = {
115541,
},
["Schläge des Ungleichgewichts"] = {
115545,
},
["Provokation"] = {
115546,
116189,
118635,
173338,
196727,
202517,
204181,
209892,
},
["Explosives Fass"] = {
115550,
127858,
142262,
146981,
149330,
149338,
156283,
187308,
187309,
1232751,
},
["Barrels of Fun: Wear Barrel Visual"] = {
115553,
},
["Qilenwut"] = {
115561,
},
["Den Affen treten"] = {
115562,
},
["Player Farm - Wiggling Crop Complete Script Cast"] = {
115563,
},
["Despawn Visual"] = {
115564,
187968,
201956,
},
["Player Farm - Wiggling Crop Complete"] = {
115566,
},
["Monkey Idol: Explode Idol 004"] = {
115567,
},
["Explode Statue Demon Creator Forcecast"] = {
115568,
},
["Player Farm - Crop Appears Poof"] = {
115571,
},
["Shado-Pan-Späher beschwören"] = {
115577,
},
["Stählerner Blitz"] = {
115579,
115581,
115582,
115614,
115615,
115616,
115617,
115627,
115629,
268352,
268355,
268356,
268357,
268359,
268373,
268408,
},
["Creature - Snow Visual on Cart"] = {
115584,
},
["Trigger Snow Visual"] = {
115585,
},
["Freund starten"] = {
115587,
},
["Verlockend"] = {
115588,
260160,
},
["Player Farm - Summon Alluring Cabbage"] = {
115589,
},
["Mantiskoloss beschwören"] = {
115590,
},
["Verlockende Feldfrucht beschützen"] = {
115591,
},
["Im Käfer"] = {
115592,
},
["Player Farm - Summon Swooping Plainshawk"] = {
115594,
},
["Player Farm - Alluring Demon Ping"] = {
115595,
},
["Player Farm - Alluring Crop Complete Script Cast"] = {
115596,
},
["Player Farm - Alluring Crop Complete"] = {
115597,
},
["Mogu ins Gesicht schlagen"] = {
115600,
},
["Ho-zen-Kämpfer beschwören"] = {
115601,
},
["The Savior of Stoneplow: Bug Death"] = {
115603,
},
["Fräulein Fanny"] = {
115605,
},
["The Savior of Stoneplow: Eye Injury"] = {
115608,
},
["Den anderen Hufeisen beschwören"] = {
115609,
},
["Auntie Stormstout Cosmetic"] = {
115618,
},
["Gezeitennebelsprung"] = {
115619,
115620,
},
["Forderndes Wasser"] = {
115622,
},
["Verstauchung"] = {
115623,
},
["Jin'yu Corpse Cosmetic"] = {
115624,
},
["Geschwächte Verteidigung"] = {
115630,
137683,
159709,
167179,
418755,
},
["Meisterschaft: Comboschläge"] = {
115636,
},
["Unstable Energy Cosmetic"] = {
115637,
},
["Sabbern"] = {
115639,
441517,
441519,
441529,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["Laben"] = {
115642,
115643,
159953,
159954,
175216,
236497,
236574,
236575,
325470,
1262511,
1269223,
},
["CSA Area Trigger Dummy Timer Aura, Self"] = {
115644,
118501,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["Launch Quest - Silverback Payback"] = {
115653,
},
["Klingenzähne"] = {
115656,
115657,
126922,
170373,
},
["Winkend"] = {
115658,
213360,
},
["Barrels of Fun: Explosion Check"] = {
115659,
},
["Gepfefferter Schlag"] = {
115660,
},
["Grünsteinsplitter"] = {
115661,
115662,
115663,
117761,
117762,
},
["Barrels of Fun: Eastern Oil Rig Kill Credit"] = {
115669,
},
["Monkey Idol: Abandon"] = {
115671,
},
["Animal Pillar Weapon"] = {
115672,
},
["Moshpit"] = {
115674,
},
["Grenzenloser Glaube"] = {
115675,
},
["Spurtender Schlag"] = {
115676,
115704,
115735,
115736,
115739,
115769,
120789,
120794,
120800,
120807,
120813,
122329,
122519,
122520,
220470,
220471,
261528,
261529,
351567,
433821,
},
["Barrels of Fun: Oil Gusher"] = {
115683,
},
["Barrels of Fun: Eastern Oil Rig Cosmetic Aura"] = {
115684,
},
["Barrels of Fun: Cosmetic Phasing Area Check"] = {
115685,
},
["Monkey Idol: Abandon 2"] = {
115686,
},
["Barrels of Fun: Southern Oil Rig Cosmetic Aura"] = {
115688,
},
["Barrels of Fun: Western Oil Rig Cosmetic Aura"] = {
115690,
},
["Packing a Packer Pack"] = {
115711,
},
["Floß"] = {
115716,
116032,
},
["Rafting Visual, Basic"] = {
115720,
},
["Mogutränen"] = {
115724,
},
["Player Farm - Summon Plump Green Cabbage"] = {
115726,
},
["Umkehr: Blitzende Fäuste"] = {
115730,
118302,
},
["Zapfhahn freischalten"] = {
115732,
},
["Betäubende Faust"] = {
115734,
},
["Unbeladenen Packer beschwören"] = {
115737,
},
["Geist des Speers"] = {
115740,
},
["Geist des Schildes"] = {
115741,
},
["Geist des Stabs"] = {
115742,
},
["Geist der Faust"] = {
115743,
},
["Trunkene Rauferei"] = {
115744,
},
["In Stein verwandelt"] = {
115745,
120162,
319611,
1235273,
},
["Stolpern"] = {
115747,
215655,
451174,
},
["Packless Packer Check"] = {
115749,
},
["Hurrikantritt"] = {
115753,
115754,
},
["Vorratssperrfeuer"] = {
115759,
115805,
115806,
116066,
},
["Chischlag"] = {
115761,
126644,
},
["Ho-zen-Piratenhut"] = {
115762,
},
["Schattenhafter Hinterhalt"] = {
115763,
115765,
325245,
331818,
333353,
333442,
333443,
333444,
361189,
361191,
361192,
1272283,
},
["Teufelspeitsche"] = {
115770,
119913,
153234,
174872,
177120,
177121,
188011,
188125,
188505,
188512,
213447,
230403,
240914,
247604,
},
["Wahre Gestalt"] = {
115771,
115791,
115792,
115827,
115828,
115829,
151334,
419661,
},
["Zackenklingen"] = {
115773,
},
["Unbeladener Grummel"] = {
115777,
},
["Peitschenzunge"] = {
115778,
},
["Rafting Visual, Raccoon"] = {
115779,
},
["Packless Packer pack ping"] = {
115783,
},
["Packless Packer pack ping aura"] = {
115784,
},
["Create Rusty Watering Can"] = {
115785,
131060,
},
["Barrels of Fun: Lit Fuse"] = {
115786,
},
["Sherp it Up Credit"] = {
115787,
},
["Streich"] = {
115788,
115809,
115813,
115814,
115816,
115825,
126750,
126751,
126752,
},
["Undurchdringlicher Schild der Zornmesa"] = {
115789,
},
["Create Vintage Bug Sprayer"] = {
115794,
},
["Barrels of Fun: Southern Oil Rig Kill Credit"] = {
115795,
},
["Barrels of Fun: Western Oil Rig Kill Credit"] = {
115796,
},
["Zauberverwundbarkeit"] = {
115797,
},
["Supply Barrage Impact"] = {
115807,
115880,
115883,
},
["Sherpen Packages Ping"] = {
115810,
},
["Nullifikationsbarriere"] = {
115811,
115817,
115856,
120472,
156803,
163134,
163612,
183126,
183131,
264422,
462846,
462847,
462856,
},
["Cart Control"] = {
115815,
115900,
},
["Moguscharfrichter beschwören"] = {
115818,
115819,
115820,
115822,
},
["Verdorrt"] = {
115824,
159327,
251787,
271835,
338137,
},
["Zornsturm"] = {
115831,
115832,
119915,
159033,
159034,
},
["Rettet Yombo"] = {
115835,
},
["Tapferkeit der Matriarchin"] = {
115838,
},
["Yombo-Gefährten beschwören"] = {
115839,
},
["Kobaltüberladung"] = {
115840,
},
["Floß stoßen"] = {
115841,
116528,
},
["Jadeüberladung"] = {
115842,
},
["Jaspisüberladung"] = {
115843,
},
["Amethystüberladung"] = {
115844,
},
["Yombo Rescue Credit"] = {
115845,
},
["Easterly Rest: Area Trigger Shademaster Kiryn Talk Controller Aura"] = {
115847,
},
["Forcecast Yombo Rescue Credit"] = {
115849,
},
["Geschwindigkeit des Silberhorns"] = {
115850,
},
["Kobaltversteinerung"] = {
115852,
115861,
115864,
131268,
},
["Zorn des Staren"] = {
115853,
},
["Yombo Yak: General Trigger to Yombo 01"] = {
115854,
},
["Ziehen!"] = {
115857,
},
["Player Farm - Summon Stubborn Weed"] = {
115858,
},
["Stubborn Periodic Trigger"] = {
115863,
},
["Cosmetic - Sit Chair High (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
115865,
},
["Kamu beschwören"] = {
115872,
},
["Wütende Entschlossenheit"] = {
115876,
},
["Totalversteinerung"] = {
115877,
125091,
210138,
},
["Gierige Spinnlinge"] = {
115878,
115881,
115884,
},
["Dickköpfig"] = {
115894,
126077,
282831,
},
["Killed It With Fire"] = {
115895,
},
["Kill It With Fire"] = {
115896,
},
["Yak Herd Quest Credit"] = {
115897,
},
["Forcecast Yak Herder Credit"] = {
115898,
},
["Weißen Tiger beschwören"] = {
115901,
},
["Furor des Weißen Tigers"] = {
115903,
115960,
},
["Cart Cap"] = {
115904,
116488,
116490,
116491,
116492,
},
["Despawn Area Triggers"] = {
115905,
124044,
138175,
144200,
165609,
170844,
171034,
172595,
276861,
},
["Boden gesäubert"] = {
115906,
},
["Schutz des Schreins"] = {
115908,
117750,
117751,
},
["Wolke der Umkehrung"] = {
115911,
115958,
115972,
},
["Weisheit der Vier Winde"] = {
115913,
115916,
},
["Travel Incense: Summon Incense"] = {
115919,
},
["Sha-Infested Yaungol: Sha-Infested"] = {
115920,
},
["Snatch Master's Flame Say Trigger"] = {
115930,
},
["Chomp Chomp Chain"] = {
115938,
},
["Raubtierhiebe"] = {
115939,
118455,
118459,
268877,
433984,
433998,
},
["Fieses Knurren"] = {
115949,
},
["Beute"] = {
115957,
144285,
144286,
159165,
159166,
178503,
190347,
205910,
213302,
255610,
256162,
256164,
295637,
316606,
316611,
344794,
361920,
362269,
362657,
363759,
366755,
366775,
390903,
390905,
390906,
390991,
425085,
449066,
467471,
467472,
467473,
467474,
467475,
467476,
467477,
467478,
467479,
1225022,
1225026,
1225030,
1225157,
1225160,
1225173,
1225701,
1227885,
1228279,
1228302,
1228315,
1228337,
1228340,
1230918,
1230922,
1231131,
1231134,
1256727,
},
["Auf beanspruchten Boden stampfen"] = {
115961,
},
["Player Farm - Summon Squatting Virmen"] = {
115963,
},
["Mächtiges Mojo"] = {
115964,
},
["Junge beschützen"] = {
115965,
115968,
},
["Player Farm - Occupied Demon Ping"] = {
115966,
},
["Player Farm - Occupied Soil Complete Script Cast"] = {
115967,
},
["Player Farm - Summon Occupied Soil"] = {
115969,
},
["Player Farm - Occupied Soil Complete"] = {
115970,
},
["Geschützt"] = {
115971,
221484,
229584,
262305,
280072,
363582,
462132,
1233904,
1250023,
},
["Kätzchenkrallen"] = {
115973,
},
["Player Farm - Summon Smothered Cabbage"] = {
115975,
},
["Zorn der Jadeschlange"] = {
115976,
115988,
},
["Überwuchert"] = {
115977,
429009,
},
["Dornen schießen"] = {
115981,
115983,
115984,
117772,
117773,
},
["Spirituelle Umklammerung"] = {
115982,
116158,
118421,
},
["Player Farm - Summon Encroaching Weed"] = {
115985,
},
["Player Farm - Reverse Cast Summon Encroaching Weed"] = {
115987,
},
["Erschütterndes Brüllen"] = {
115990,
167427,
240577,
257732,
458113,
1281545,
1290801,
},
["Player Farm - Smothered Crop Complete"] = {
115991,
},
["Encroaching Weed Pulled"] = {
115992,
},
["Voodoopuppen"] = {
115999,
116000,
},
["Carrot Door"] = {
116005,
},
["Jadeversteinerung"] = {
116006,
116008,
116009,
131269,
},
["Jadelichtgift"] = {
116010,
},
["Donnerfaustrage"] = {
116013,
},
["Epizentrum"] = {
116018,
116040,
116937,
142551,
142552,
159043,
159044,
159045,
162277,
374819,
},
["Damage Self 30k"] = {
116020,
},
["Damage Self 100k"] = {
116021,
},
["Damage Self 10k"] = {
116022,
},
["Experienced Guide Despawn Trigger"] = {
116024,
},
["Despawn Experiended Guide"] = {
116025,
},
["Sumpffieber"] = {
116026,
183695,
256034,
},
["Grummle Threat Nuke"] = {
116028,
},
["Grummle Threat Nuke Aura"] = {
116029,
},
["Grummle Ambusher Threat Nuke"] = {
116030,
},
["Grummle Ambusher Threat Nuke Aura"] = {
116031,
},
["Schlaflied"] = {
116034,
},
["Rafting Visual, Bombs & Fishing Barrel"] = {
116035,
},
["Jaspisversteinerung"] = {
116036,
116038,
116044,
131270,
},
["Player Farm - Summon Wild Green Cabbage"] = {
116037,
},
["Amethystversteinerung"] = {
116057,
116060,
116063,
131255,
},
["Gormaliflammen"] = {
116070,
116071,
},
["Big Monkey Idol Impact"] = {
116072,
},
["Rankenkampf"] = {
116073,
},
["Schreien"] = {
116075,
148978,
167814,
167823,
167824,
167826,
167827,
427586,
427587,
427599,
466521,
1322315,
},
["Brennender Blick des verärgerten Affen!"] = {
116076,
},
["Rokko beschwören"] = {
116083,
},
["Rankenschlag"] = {
116084,
152282,
1222539,
},
["Control Visual (Horde)"] = {
116085,
430220,
},
["Control Visual (Alliance)"] = {
116086,
430221,
},
["Yakräucherwerk"] = {
116088,
},
["Schwazen Ochsen beschwören"] = {
116090,
},
["Stärke des Schwarzen Ochsen"] = {
116091,
116096,
443110,
443112,
443113,
443127,
},
["Leben nach dem Tode"] = {
116092,
117032,
322719,
},
["Yak Incense (lit)"] = {
116093,
},
["Lähmen"] = {
116095,
116706,
343731,
1257121,
1257122,
1257123,
1257755,
1262680,
1262681,
1262683,
1280040,
1286125,
},
["Ochsensturm"] = {
116098,
116099,
},
["Vorherrschaft"] = {
116100,
145620,
145632,
273672,
274803,
328865,
386831,
},
["The Hozen King: Summon Tassle"] = {
116101,
},
["The Hozen King: Summon Yakshoe 02"] = {
116102,
},
["The Hozen King: Summon Rabbitsfoot 01"] = {
116103,
},
["The Hozen King: Summon Exposition Controller"] = {
116104,
},
["The Hozen King: Summon Actors"] = {
116106,
},
["Player Farm - Wild Crop Dominated"] = {
116109,
},
["Player Farm - Wild Crop Complete"] = {
116110,
},
["Goblinangelbombe"] = {
116111,
},
["The Hozen King: Summon Chomp Chomp"] = {
116112,
},
["Goblin Fishing Bomb Impact"] = {
116113,
},
["Besetzt"] = {
116114,
276034,
309515,
1282608,
},
["The Hozen King: Chomp Chomp Credit"] = {
116115,
},
["Player Farm - Summon Runty Green Cabbage"] = {
116116,
},
["Winzig"] = {
116117,
},
["Runty Crop Jump Proc Trigger"] = {
116118,
},
["Verkümmerte Feldfrucht ergreifen"] = {
116119,
},
["Runty Crop Complete"] = {
116120,
},
["Runty Crop Cleanup Aura"] = {
116137,
},
["Holed Up: Cosmetic Phasing Area Check"] = {
116138,
},
["Blutzorn"] = {
116140,
124019,
127953,
127955,
127956,
148295,
242952,
242953,
251937,
263187,
385827,
465211,
},
["Runty Crop Complete Script Cast"] = {
116141,
},
["Holed Up: Summon Jin Warmkeg"] = {
116145,
},
["Holed Up: Jin Warmkeg Aura"] = {
116146,
},
["Holed Up: Summon Mayor Firebough"] = {
116147,
},
["Holed Up: Summon Old Lady Fung"] = {
116149,
},
["Im Versteck: Sya Zhong beschwören"] = {
116151,
},
["Houndmaster Base Vehicle Record"] = {
116152,
},
["Himmlische Kraft"] = {
116153,
},
["Blitzende Fäuste"] = {
116157,
116200,
116225,
116282,
116283,
116291,
116292,
116295,
118533,
118570,
388854,
},
["Runty Crop Boss Whisper"] = {
116159,
},
["Glitzerndes Gift"] = {
116160,
},
["Übergetreten"] = {
116161,
116260,
},
["Runty Visual: Cabbage"] = {
116165,
},
["Übertreten"] = {
116166,
116195,
216094,
216108,
242866,
245205,
245213,
245249,
250841,
253032,
255441,
255442,
373025,
373026,
373033,
413771,
413772,
},
["Small Dust Puff"] = {
116169,
},
["Dog Reposition 1"] = {
116171,
},
["Geistertotem beschwören"] = {
116173,
116174,
116964,
},
["Schaum"] = {
116178,
116179,
116182,
},
["Summon Child 1"] = {
116190,
116196,
163602,
},
["Summon Child 2"] = {
116191,
116197,
163603,
},
["Toxischer Nebel"] = {
116192,
116193,
116194,
117777,
117778,
144089,
300665,
300670,
300675,
},
["Lebendes Kobalt"] = {
116199,
},
["Summon Child 3"] = {
116201,
163604,
},
["Player Farm - Summon Tangled Green Cabbage"] = {
116215,
},
["Erstickender Nebel"] = {
116217,
206702,
272004,
272005,
272006,
278823,
412331,
},
["CSA Area Trigger Dummy Timer Aura A"] = {
116219,
127973,
131599,
131654,
137519,
194571,
},
["CSA Area Trigger Dummy Timer Aura B"] = {
116220,
127974,
131600,
138041,
},
["CSA Area Trigger Dummy Timer Aura C"] = {
116221,
127975,
138053,
},
["Hundespalten"] = {
116222,
},
["Jadesplitter"] = {
116223,
},
["Gefletschte Zähne"] = {
116224,
357938,
},
["Beute werfen"] = {
116226,
117995,
},
["Am seidenen Faden"] = {
116227,
121475,
},
["Dog Reposition 2"] = {
116229,
},
["Umschlungen"] = {
116233,
203321,
263196,
265277,
408556,
408777,
412051,
440179,
463278,
1237380,
1247202,
1252101,
1259356,
1303827,
1306132,
1306134,
},
["Amethystteich"] = {
116235,
130774,
132301,
},
["Schlingrankenstrahl"] = {
116236,
203320,
},
["Despawn Summons"] = {
116237,
118263,
230899,
230978,
239634,
321961,
328555,
358286,
},
["Schlingranken herausziehen"] = {
116242,
203318,
},
["Reverse Cast Tanglevine Beam"] = {
116243,
},
["Tangled Crop Complete"] = {
116248,
},
["Schwingen der Hoffnung"] = {
116252,
116253,
116254,
},
["Hassstachel"] = {
116255,
116256,
},
["Smaragdgift"] = {
116258,
},
["Yeast Spawn Cosmetic"] = {
116259,
},
["BLACKSMITHING TEMPLATE"] = {
116266,
},
["Golden Verming Achievement Spell"] = {
116270,
},
["Clinger Achievement Spell"] = {
116271,
},
["Seele trennen"] = {
116274,
116275,
116276,
116278,
131673,
131675,
131677,
189533,
239810,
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
["Kobaltminenexplosion"] = {
116281,
},
["Smash! Achievement Spell"] = {
116286,
},
["Finale Completion Phase"] = {
116289,
116290,
135646,
135820,
},
["Pein"] = {
116293,
239741,
239745,
239750,
305792,
305794,
306455,
},
["Flag Control Visual"] = {
116296,
},
["Hopling Despawner"] = {
116299,
},
["Lebende Jade"] = {
116301,
},
["Lebender Jaspis"] = {
116304,
},
["Leven Morgenklinge beschwören"] = {
116306,
},
["Player Farm - Plots 5-8"] = {
116309,
},
["Player Farm - Summon Plot 3"] = {
116310,
},
["Player Farm - Summon Plot 4"] = {
116311,
},
["Player Farm - Summon Plot 5"] = {
116314,
},
["Player Farm - Summon Plot 6"] = {
116315,
},
["Player Farm - Summon Plot 7"] = {
116316,
},
["Horde Hub Swap Scene"] = {
116317,
},
["Sha's Corruption"] = {
116318,
128240,
},
["Golden Verming Cosmetic"] = {
116320,
},
["Lebender Amethyst"] = {
116322,
},
["Monkey Idol: Statue 1 Destroyed"] = {
116326,
},
["Monkey Idol: Idol Status Check"] = {
116327,
},
["Player Farm - Plot 3 Guardian Aura"] = {
116331,
},
["Player Farm - Plot 4 Guardian Aura"] = {
116332,
},
["Player Farm - Plot 5 Guardian Aura"] = {
116333,
},
["Player Farm - Plot 6 Guardian Aura"] = {
116334,
},
["Player Farm - Plot 7 Guardian Aura"] = {
116336,
},
["Player Farm - Plot 3 Harvest Cooldown"] = {
116337,
},
["Player Farm - Plot 4 Harvest Cooldown"] = {
116338,
},
["Player Farm - Plot 5 Harvest Cooldown"] = {
116339,
},
["Player Farm - Plot 6 Harvest Cooldown"] = {
116340,
},
["Player Farm - Plot 7 Harvest Cooldown"] = {
116341,
},
["Nahassa Injured Anim"] = {
116342,
},
["Fiebriger Todesbiss"] = {
116343,
},
["Player Farm - Plots 9-12"] = {
116347,
},
["Dying"] = {
116348,
},
["Speer einsammeln"] = {
116350,
116353,
},
["Grünkohlsamen auswerfen"] = {
116356,
},
["Meisterpflug"] = {
116357,
},
["Master Plow Effect - Untilled Soil"] = {
116358,
},
["Plow Charge Trigger"] = {
116359,
},
["Monkey Idol: Statue 2 Destroyed"] = {
116360,
},
["Monkey Idol: Statue 3 Destroyed"] = {
116361,
},
["Stärke des Geistes"] = {
116363,
274762,
274771,
274774,
387276,
},
["Arkane Geschwindigkeit"] = {
116364,
116365,
116939,
},
["Boss Emote - PH"] = {
116368,
},
["Magerer Karpfen beschwören"] = {
116369,
},
["Monkey Idol: Statue 5 Destroyed"] = {
116370,
},
["Ho-zen-Angeln"] = {
116371,
119734,
},
["Trägt einen Fisch"] = {
116375,
129722,
184091,
},
["USE ME"] = {
116391,
116395,
},
["Packless Packer Cleanup"] = {
116400,
},
["Trigger Snow Visual (Off)"] = {
116402,
},
["The Show Must Go On!: Fire Rockets"] = {
116407,
},
["Fisch ins Wasser"] = {
116408,
},
["Feuern"] = {
116413,
142950,
189100,
263397,
263701,
271926,
279640,
290203,
452681,
452689,
452694,
},
["Forcecast Attack Me"] = {
116419,
},
["Physical Proc Trinket"] = {
116420,
},
["Meditation Timer Bar"] = {
116421,
},
["Trinket Buff 1"] = {
116422,
},
["Hozen Scavenging Idle"] = {
116425,
},
["All Caster Proc Trinket"] = {
116426,
},
["Healer Proc Trinket"] = {
116427,
},
["Spell DPS Proc Trinket"] = {
116428,
},
["Medaillon der zirpenden Grille"] = {
116431,
116432,
117642,
117652,
},
["Hainvipernmedaillon"] = {
116435,
116436,
117643,
117653,
},
["Korallnattermedaillon"] = {
116437,
116438,
117644,
117654,
},
["The Show Must Go On!: Cannon A Aura"] = {
116440,
},
["The Show Must Go On!: Cannon A Kill Credit"] = {
116442,
},
["The Show Must Go On!: Reset Cannon Animation"] = {
116443,
},
["The Show Must Go On!: Cannon B Aura"] = {
116444,
},
["The Show Must Go On!: Cannon B Kill Credit"] = {
116445,
},
["The Show Must Go On!: Cannon C Aura"] = {
116446,
},
["The Show Must Go On!: Cannon C Kill Credit"] = {
116447,
},
["Flammenbräumedaillon"] = {
116448,
116449,
117645,
117655,
},
["Bernfliegengötze"] = {
116450,
116451,
117646,
117656,
},
["Seidenperlenemblem"] = {
116452,
116453,
117647,
117657,
},
["Spiegelschreiteremblem"] = {
116454,
116455,
117648,
117658,
},
["Grünpfotenemblem"] = {
116456,
116457,
},
["Sprossen des Lebens"] = {
116460,
116461,
117650,
117660,
},
["Nebeljadegötze"] = {
116462,
116463,
117651,
117661,
},
["Huck Fish Visual"] = {
116465,
129726,
},
["Holed Up: Goo Flow State Wheat Beer"] = {
116466,
},
["Shado-Pan Retreat: Area Trigger Master Chong Talk Controller Aura"] = {
116469,
},
["Totem des wütenden Affen"] = {
116470,
},
["Augen des Götzen"] = {
116472,
121892,
122390,
},
["Grummel-Yakherde beschwören"] = {
116473,
},
["Stachelfalle der Flussklingen"] = {
116474,
},
["Completed Trial"] = {
116477,
},
["Make Vehicle"] = {
116480,
160363,
},
["Korbexplosion"] = {
116482,
},
["Golden Banana FX"] = {
116483,
},
["Die Goldene Banane"] = {
116484,
116485,
},
["Ride Player"] = {
116489,
},
["Mysteriöse Essenz"] = {
116497,
},
["Ätherischer Splitter"] = {
116498,
},
["Sha-Kristall"] = {
116499,
},
["Flussklingenfalle anstoßen"] = {
116500,
},
["Abandon Trial"] = {
116502,
},
["Bombenabwurf"] = {
116503,
352361,
},
["Kämpft um Euer Leben"] = {
116504,
116506,
},
["Aufgeladene Bodenplatten"] = {
116505,
116507,
116509,
116541,
116542,
116561,
116579,
},
["Grummel losschneiden"] = {
116511,
},
["Zhi beschwören"] = {
116517,
},
["Zhi the Harmonious Aura"] = {
116519,
},
["Summon Golden Lotus Warrior"] = {
116520,
116521,
},
["Deaktivierung"] = {
116529,
127260,
127321,
200763,
200774,
263780,
},
["Kobeyak-Bräu"] = {
116532,
},
["Haistoß"] = {
116533,
},
["Halbplatte"] = {
116537,
},
["Vollplattierung"] = {
116540,
},
["Visual: Punch Shark"] = {
116544,
},
["Trollsprengstoff"] = {
116545,
},
["Energieleiter"] = {
116546,
116598,
116604,
116661,
116663,
132265,
},
["Clear the Battlements: Spearthrower Spear Cosmetic"] = {
116547,
},
["Phalanxwall"] = {
116549,
135339,
},
["Aufgeladenes Schmettern"] = {
116550,
116556,
},
["Move Slide"] = {
116552,
},
["Flakgeschütz abfeuern"] = {
116553,
},
["Feuerflakgeschütz"] = {
116554,
116555,
},
["Deaktivierte Energieleitung"] = {
116558,
},
["Trollbombe beschwören"] = {
116564,
},
["Lightning Spear"] = {
116570,
116614,
116625,
},
["Segen des Wasserschreiters"] = {
116571,
},
["Blitzwaffen"] = {
116580,
},
["Wildfeuerfunke"] = {
116583,
116586,
116587,
116717,
116784,
116924,
},
["Old Poot Poot Aura"] = {
116585,
},
["Cosmetic - Hiding Grummle Hat"] = {
116588,
},
["Alter Müffel reiten"] = {
116589,
},
["Lehrensuchernebel"] = {
116590,
},
["Old Poot Poot Aura Ping"] = {
116597,
},
["Schnelle Reaktion"] = {
116600,
},
["Timer Aura to Teleport"] = {
116601,
117755,
},
["Timer Aura to Update"] = {
116603,
},
["Aufgeladen"] = {
116605,
134852,
134889,
140323,
140328,
151226,
171899,
172178,
173264,
173676,
174407,
190678,
190765,
205032,
216933,
294949,
297318,
361573,
365637,
365653,
365655,
405826,
429086,
429177,
429384,
446824,
},
["Trollansturm"] = {
116606,
116607,
116608,
120942,
},
["Bergsteigen"] = {
116609,
},
["See Lorewalker Mist"] = {
116611,
},
["Swirling Mists Visual"] = {
116613,
},
["Croc Tale: Summon Actor A"] = {
116618,
},
["Croc Tale: Summon Actor B"] = {
116619,
},
["Great Wall Boss 3 Big Add Spawn Periodic Effect"] = {
116620,
},
["Great Wall Boss 3 Big Add Spawn Periodic Trigger"] = {
116621,
},
["Croc Tale: Summon Actor C"] = {
116622,
},
["Croc Tale: Transform to Crocolisk"] = {
116623,
},
["Jadekreis"] = {
116624,
116632,
},
["Croc Tale: Transform to Fish"] = {
116626,
},
["Croc Tale: Transform to Shark"] = {
116627,
},
["Croc Tale: Transform to Hozen"] = {
116628,
},
["Croc Tale: Transform to Pandaren"] = {
116629,
},
["Croc Tale: Summon Controller"] = {
116630,
},
["Bombardieren"] = {
116633,
120199,
120200,
120202,
120559,
126824,
126826,
126827,
126828,
126829,
126830,
126831,
126837,
129244,
133556,
133557,
148301,
148302,
148310,
148311,
165855,
165857,
165858,
178103,
265918,
265919,
265921,
265922,
265925,
265926,
265930,
267271,
267447,
275471,
275588,
275591,
275592,
275656,
275657,
275658,
275663,
275664,
275668,
275669,
279616,
279617,
280631,
285826,
285827,
285828,
286279,
286281,
286292,
286299,
286300,
286329,
286360,
286362,
286383,
286384,
286385,
289779,
290030,
290233,
290236,
290237,
290239,
468131,
468135,
468136,
473714,
},
["Lehren des Klosters"] = {
116645,
202090,
},
["Shark Ride Grip Aura"] = {
116668,
},
["Beleben"] = {
116670,
157851,
242693,
242694,
283006,
283775,
287624,
287629,
290817,
302570,
302650,
307951,
307970,
307972,
312785,
458601,
1311855,
},
["Festhalten"] = {
116671,
151421,
269442,
292198,
356151,
357003,
371801,
400210,
406852,
},
["Haizappeln"] = {
116672,
},
["Energie der Schöpfung"] = {
116673,
116805,
117734,
117735,
117766,
127758,
176794,
177478,
},
["Energy Cascade Targeting"] = {
116674,
},
["Shark Ride Periodic Energize Trigger"] = {
116679,
},
["Donnerfokustee"] = {
116680,
231876,
},
["Shark Grip Periodic Controller Aura"] = {
116682,
},
["Gänseblümchen pflanzen"] = {
116683,
},
["Push Daisy Aura"] = {
116684,
},
["Keg Bob-Omb!: Treelauncher Spear Cosmetic"] = {
116687,
},
["Blitzwelle"] = {
116688,
116689,
116690,
116691,
116692,
116693,
116698,
116699,
116713,
116786,
116789,
116790,
116791,
137115,
139804,
139805,
139806,
140469,
243581,
243604,
243605,
243610,
243637,
243639,
243672,
469957,
},
["Water Spout Warning"] = {
116695,
118029,
},
["Water Spout Burst"] = {
116696,
118030,
},
["Trigger Random Water Spout"] = {
116697,
},
["Präsenz von Chi-Ji"] = {
116701,
},
["Presence of Chi-Ji Aura"] = {
116702,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 2)"] = {
116703,
},
["Himmelblaue Gabe des Kranichs"] = {
116704,
},
["Speerhandstoß"] = {
116705,
131772,
173320,
209150,
282315,
283774,
},
["Bronzene Gabe des Kranichs"] = {
116707,
},
["Purpurrote Gabe des Kranichs"] = {
116708,
},
["Behände"] = {
116710,
},
["Flamme anziehen"] = {
116711,
},
["Trinket Buff 2"] = {
116718,
},
["Trinket Buff 3"] = {
116719,
},
["Medaillon des Plünderers"] = {
116720,
116763,
},
["Emblem des Plünderers"] = {
116721,
116764,
},
["Medaille des Plünderers"] = {
116722,
116765,
},
["Insigne des Plünderers"] = {
116723,
116766,
},
["Abzeichen des Plünderers"] = {
116724,
116767,
},
["Zorn der Bruchzahn"] = {
116738,
},
["Grummel opfern"] = {
116758,
},
["Blackout-Tritt!"] = {
116768,
},
["Fokussierte Verteidigung"] = {
116778,
1259226,
1259254,
1259256,
1259279,
1259288,
1278754,
},
["Titanengas"] = {
116779,
116782,
116803,
118320,
118327,
},
["USEME"] = {
116780,
},
["Regaining Honor: Zhen's Banner - Player"] = {
116785,
},
["Archimonde Fire"] = {
116787,
},
["Regaining Honor: Summon Zhen's Banner"] = {
116788,
},
["Affenhinterhalt"] = {
116792,
},
["Affenhinterhalt beschwören"] = {
116794,
116795,
116796,
},
["Zandalarisches Reittier"] = {
116797,
116806,
116807,
116884,
},
["Auf Kher Shan reiten"] = {
116798,
},
["Kafa'zäge-Vorkommen markieren"] = {
116799,
},
["Regaining Honor: Carrying Zhen's Banner"] = {
116800,
},
["AICast: Get Kafa'goot Beans"] = {
116801,
},
["Jadeavatar"] = {
116802,
},
["Opportunistischer Schlag"] = {
116808,
116809,
274254,
316322,
1217999,
},
["Wasserfontäne beschwören"] = {
116810,
},
["Magnetische Rüstung"] = {
116815,
117193,
},
["Wildfeuerinfusion"] = {
116816,
116817,
116821,
116927,
116929,
116940,
},
["Magnetisiert"] = {
116818,
117195,
386756,
386773,
},
["Ambushed State"] = {
116820,
},
["Übergang in das Geisterreich"] = {
116827,
122180,
122181,
},
["Regaining Honor: Zhen's Banner - Humongous"] = {
116828,
},
["Fokussierte Energie"] = {
116829,
295246,
295248,
295251,
295252,
299335,
299337,
},
["Flotschen"] = {
116830,
116831,
116832,
},
["Verwüstender Bogen"] = {
116835,
117003,
117005,
117006,
124946,
126032,
141653,
142387,
},
["Unterjochen"] = {
116838,
151697,
250592,
258854,
263344,
263362,
275300,
308179,
310586,
311775,
311848,
315257,
330931,
330938,
330948,
423256,
434722,
434723,
},
["Tigerrausch"] = {
116841,
124009,
},
["Ring des Friedens"] = {
116844,
142895,
237371,
},
["Banamerang"] = {
116845,
125311,
125317,
},
["Rolling Downhill: Quest Accept"] = {
116846,
},
["Rauschender Jadewind"] = {
116847,
148187,
163316,
163317,
237618,
261715,
281955,
443626,
451505,
},
["Fassbombe überbringen"] = {
116848,
},
["Lebenskokon"] = {
116849,
165128,
209194,
343744,
},
["Negative Shark Grip Boss Emote"] = {
116861,
},
["Kafa-Schub"] = {
116863,
116958,
117164,
1254941,
1277385,
1277388,
},
["Kafa-Einbruch"] = {
116864,
116952,
},
["Kafa-Crazy Effect"] = {
116865,
},
["Kafa-verrückt"] = {
116866,
116953,
},
["Teach Visual (DNT)"] = {
116882,
},
["Läuterndes Fegefeuer"] = {
116888,
},
["Platz wechseln - 1"] = {
116891,
},
["Platz wechseln - 2"] = {
116894,
},
["Platz wechseln - 3"] = {
116895,
},
["Platz wechseln - 4"] = {
116896,
},
["Platz wechseln - 5"] = {
116897,
},
["Platz wechseln - 6"] = {
116898,
},
["Platz wechseln - 7"] = {
116899,
},
["Platz wechseln - 8"] = {
116900,
},
["Quest - Kun-Lai Summit - Summon Keg Bomb"] = {
116913,
},
["Fassbombe"] = {
116914,
121010,
121011,
122425,
125279,
},
["Rolling Downhill: Keg Bomb Run -> Walk"] = {
116919,
},
["Umkehr: Wildfeuerfunke"] = {
116922,
118307,
},
["Tigerbombe"] = {
116923,
117037,
117060,
},
["Wildfire Spark"] = {
116925,
},
["Keg Bob-Omb!: Keg Bomb Exit Spell"] = {
116928,
},
["Keg Bob-Omb!: Keg Bomb Exit Master"] = {
116930,
},
["Keg Bob-Omb!: Proximity Master"] = {
116933,
},
["Keg Bob-Omb!: Proximity Master Effect"] = {
116934,
},
["Vollbewaffneter mechanischer Begleiter"] = {
116935,
},
["Umkehr: Epizentrum"] = {
116936,
118300,
},
["Umkehr: Arkane Geschwindigkeit"] = {
116938,
118305,
},
["Roten Kranich beschwören"] = {
116941,
142716,
},
["Tiger Master Weapon Aura (Left)"] = {
116944,
},
["Tiger Master Weapon Aura (Right)"] = {
116945,
},
["Keg Bob-Omb!: Shoot Me Master"] = {
116950,
},
["Keg Bob-Omb!: Shoot Me Master Effect"] = {
116951,
},
["Energy Pulse (Positive)"] = {
116954,
},
["Energy Pulse (Negative)"] = {
116955,
},
["Pandaren Alliance Teleport"] = {
116957,
},
["Keg Bob-Omb!: Cosmetic Shoot - Always Miss"] = {
116959,
},
["Tiger Wind Slash"] = {
116960,
116961,
},
["Teleport für Hordepandaren"] = {
116962,
346952,
},
["Zandalari-Großtroll"] = {
116966,
},
["Schwingen der Sicherheit"] = {
116967,
},
["Linker Bogen"] = {
116968,
},
["Reißender Biss"] = {
116970,
161973,
161975,
196064,
270424,
270425,
270427,
277075,
309801,
322965,
},
["Rechter Bogen"] = {
116971,
},
["Bogenmitte"] = {
116972,
},
["Energiekaskade"] = {
116973,
116975,
116976,
116978,
116991,
117318,
119722,
122198,
122199,
},
["Ausgefahrene Krallen"] = {
116974,
309760,
369909,
},
["Zerschmetternder Stein"] = {
116977,
309802,
334858,
334860,
334932,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Blake Talk Controller Aura"] = {
116979,
},
["Aura des harten Gesteins"] = {
116980,
},
["Tiger Bomb Return"] = {
116981,
},
["Schützende Raserei"] = {
116982,
145365,
161182,
175586,
},
["Gate of Winter's Blossom: Area Trigger Tiger Adept Leesa Li Talk Controller Aura"] = {
116983,
},
["Cradle of Chi-Ji: Summon Thelonius"] = {
116984,
},
["Cradle of Chi-Ji: Summon Kuo-Na"] = {
116986,
},
["Cradle of Chi-Ji: Summon Yan"] = {
116987,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Maikee Talk Controller Aura"] = {
116988,
},
["Trigger Ji Guardian Exit"] = {
116992,
},
["Onyxflammen"] = {
116996,
},
["Gangschatten"] = {
116999,
},
["Become Boss Shadow"] = {
117001,
},
["In die Geisterwelt gezogen"] = {
117002,
},
["Avatar der Verzweiflung"] = {
117007,
},
["Stand Anim Replacement"] = {
117008,
1217447,
},
["Urelementarist"] = {
117013,
},
["Fat Long-Fat"] = {
117015,
},
["Summon Aysa, Cave of Scrolls Intro COVER"] = {
117016,
},
["Challenge Accepted: See Invis 16 Aura"] = {
117017,
},
["Easterly Rest: Area Trigger Rivett Clutchpop Talk Controller Aura"] = {
117029,
},
["Trigger Jump to Front Right"] = {
117033,
},
["Trigger Jump to Front Left"] = {
117034,
},
["Trigger Jump to Back Right"] = {
117035,
},
["Trigger Jump to Back Left"] = {
117036,
},
["Trigger Continuous Water Spouts"] = {
117038,
},
["Easterly Rest: Area Trigger General Nazgrim Talk Controller Aura"] = {
117049,
},
["Fortschrittlicher Tieftauchhelm"] = {
117053,
},
["Water Spout Quest Credit"] = {
117054,
},
["Water Spout Geyser Aura"] = {
117057,
118031,
},
["Cradle of Chi-Ji: Friendly Aura"] = {
117074,
},
["Tigerwind"] = {
117078,
117079,
117089,
},
["Westerly Rest: Area Trigger Sully Talk Controller Aura"] = {
117082,
},
["Schlechter Traum von der Narrenkappe"] = {
117100,
},
["Westerly Rest: Area Trigger Mishka Talk Controller Aura"] = {
117107,
},
["Westerly Rest: Area Trigger Admiral Taylor Talk Controller Aura"] = {
117117,
},
["Entziehender Schild"] = {
117203,
117209,
117240,
117716,
117717,
117736,
117740,
117744,
117754,
117763,
118071,
118384,
118523,
121296,
},
["Rechte Gerade"] = {
117215,
},
["Kritische Masse"] = {
117216,
201668,
231630,
276900,
278407,
304841,
},
["Fegender Tritt"] = {
117222,
},
["Leerenreflexe"] = {
117225,
},
["Kanalisierter Furor"] = {
117275,
},
["Tigerbombe: EXPLODIEREN!"] = {
117279,
},
["Läuterndes Wasser"] = {
117283,
},
["Tiefseeschmettern"] = {
117287,
},
["Tiger Wind Return"] = {
117298,
},
["Phase Transition (Shield)"] = {
117303,
},
["Kampfrolle"] = {
117312,
117314,
117326,
},
["Blutdurstheilung"] = {
117313,
1283442,
},
["Seelentrennung"] = {
117337,
154803,
190485,
198703,
1286573,
1286617,
1286620,
1286628,
1286725,
1297885,
1307959,
1307967,
1308809,
1312630,
1312824,
1312825,
},
["Energy Cascade Summon"] = {
117338,
117339,
122200,
},
["Überwältigende Verderbnis"] = {
117351,
117353,
291233,
},
["Zwingzange"] = {
117372,
129438,
},
["Krabbeln!"] = {
117380,
},
["Sich in Verzweiflung suhlen"] = {
117385,
},
["Tiger Wind Target Picker"] = {
117391,
},
["Energy Matrix (Negative)"] = {
117393,
},
["Energy Matrix (Positive)"] = {
117394,
},
["A Fair Trade: Summon Kota Kon"] = {
117397,
},
["Summon Deep Sea Aggressor"] = {
117400,
},
["Forcecast Summon Deep Sea Aggressor"] = {
117403,
},
["A Fair Trade: Summon Burrberry"] = {
117404,
},
["Aggressiver Sprung"] = {
117407,
},
["A Fair Trade: Pick up Burrberry"] = {
117410,
},
["Suppentopf vergiften"] = {
117426,
},
["Fackel drehen"] = {
117428,
},
["Grüne Blasen"] = {
117429,
},
["See Broken Torch"] = {
117432,
},
["Dojani Eel Zap"] = {
117434,
},
["Desecration Sputter"] = {
117440,
},
["Tiefseeriss"] = {
117456,
117467,
},
["Sumpfbinsennebellauerer beschwören"] = {
117458,
},
["Fackel beschwören"] = {
117461,
174517,
174518,
},
["Fackel erbeuten"] = {
117469,
},
["Pandarisches Heilgebräu"] = {
117472,
},
["Es kommt direkt auf uns zu!"] = {
117474,
117475,
},
["Flüssiger Zorn"] = {
117476,
456933,
1304364,
},
["Torch Trigger"] = {
117477,
},
["Hindernder Stoß"] = {
117485,
},
["Waffe entreißen"] = {
117488,
},
["Speerwerfert"] = {
117490,
},
["Deep Sea Nightmare Completion, See Invis 10"] = {
117491,
},
["See Invis: Deep Sea Nightmare Completion"] = {
117492,
},
["Aysa Crashed Ship Guardian Aura"] = {
117496,
},
["A Fair Trade: Completion Event"] = {
117498,
},
["Forcecast Summon Aysa, Cinematic Intro"] = {
117499,
},
["Mistlurker Spawn"] = {
117502,
},
["Unsterbliche Schatten"] = {
117504,
117506,
117514,
117529,
250502,
250503,
},
["Xiao Li Healing Tracker Proc"] = {
117505,
},
["Xiao Heal Tracker Dummy"] = {
117508,
},
["Berührung des Sha"] = {
117510,
117519,
},
["Sturzflugangriff"] = {
117516,
190250,
190254,
196618,
196655,
324407,
324408,
364547,
364548,
364637,
377513,
377516,
377520,
377523,
377524,
377742,
377743,
449522,
449524,
449640,
449644,
449650,
1216463,
1216464,
1216683,
1216684,
1216685,
1216733,
1218081,
1218094,
1279233,
1294655,
},
["Phase Shift: Destroyed Fishing Village Intro State"] = {
117527,
},
["Quest - Kun-Lai Summit - Emergency Care:Award Heal Credit"] = {
117534,
},
["Ancient Evil Quest Abandon"] = {
117535,
},
["Vereinigende Schatten"] = {
117539,
117558,
117590,
391242,
391243,
391244,
},
["Xiao Follower Summon"] = {
117542,
},
["Spirituelle Anregung"] = {
117543,
117544,
117545,
117546,
117547,
117548,
117549,
117687,
117688,
121068,
121070,
121071,
121072,
121089,
121091,
121111,
121112,
},
["Stapler schrumpfen"] = {
117550,
117554,
},
["Deep Sea Boss Death Invis/Phase"] = {
117555,
},
["Ride Me"] = {
117559,
117560,
117893,
117894,
},
["Wachsender Zweifel"] = {
117570,
117571,
126143,
126147,
},
["Ping Beast"] = {
117578,
134928,
},
["Keulen"] = {
117586,
259872,
288819,
},
["Golgoss Summon FX"] = {
117593,
},
["Ji Crashed Ship Guardian Aura"] = {
117598,
},
["Forcecast Summon Ji, Cinematic Intro"] = {
117600,
},
["Zorn des Sha"] = {
117609,
},
["Forcecast Cinematic Blackout"] = {
117610,
},
["Binding Shot Visual"] = {
117614,
118306,
},
["Cinematic End Credit/Teleport"] = {
117615,
},
["The Burlap Grind: Begin Ride"] = {
117621,
},
["Schmettersprung"] = {
117623,
117632,
151809,
151811,
175450,
175451,
183700,
203945,
203946,
203947,
458080,
458086,
1245157,
},
["Suicide, No Blood, No Logging"] = {
117624,
290671,
},
["Quest - Kun-Lai Summit - Emergency Care:Escort Despawn Force"] = {
117641,
},
["Laubtatzengötze"] = {
117649,
117659,
},
["Quest - Kun-Lai Summit - Emergency Care: Despawn Summons"] = {
117662,
},
["Setzlinge beschwören"] = {
117664,
119093,
131110,
},
["Grenzen der Realität"] = {
117665,
131498,
},
["Summon Shado-Pan 1"] = {
117670,
},
["Ho-zen-Imbiss"] = {
117671,
117673,
},
["Hozen Snack - Stun and Trigger"] = {
117672,
},
["Ride Vehicle Seat 2 (Death Cancels)"] = {
117674,
},
["Mit harter Hand"] = {
117675,
117676,
},
["Poison Visual Effect"] = {
117678,
},
["Düsterschuppengift"] = {
117681,
},
["Düsterfieber"] = {
117682,
},
["Aufgeladene Schatten"] = {
117684,
117685,
},
["Trigger Ambush Event"] = {
117686,
},
["Mogukrieger beschwören"] = {
117689,
117742,
},
["Sha Mask - Anger"] = {
117691,
},
["Banner"] = {
117692,
255296,
378085,
394130,
394132,
394133,
394290,
394812,
394813,
394815,
421899,
422539,
422540,
422543,
},
["Schild der Dunkelheit"] = {
117697,
219646,
1302825,
},
["Jadekristallfragment"] = {
117702,
},
["Sho Lien beschwören"] = {
117703,
},
["Rauchbombe!"] = {
117704,
},
["Wahnsinnerweckender Schrei"] = {
117708,
},
["Crush Trigger"] = {
117709,
},
["Energievortex"] = {
117713,
129472,
129473,
132233,
},
["Schlägel der Verzweiflung"] = {
117715,
},
["Schwache Seele"] = {
117723,
},
["Vortex aufladen"] = {
117727,
118965,
118983,
},
["Übertritt"] = {
117730,
},
["Rudelführer"] = {
117738,
117760,
140070,
197080,
202626,
202636,
289241,
317110,
345115,
452155,
452195,
},
["Alliance Hub Swap Scene"] = {
117745,
},
["Titanenfunken beschwören"] = {
117746,
},
["Nazgrim Chat Timer Aura"] = {
117764,
},
["Taxi Spline - Neverrest Peak -> Valley of Emperors"] = {
117768,
},
["Light Wall Ready"] = {
117770,
117775,
},
["Mit harter Hand (Passiv)"] = {
117771,
},
["Schild entziehen"] = {
117776,
},
["Gebt ihnen die Hörner zu spüren!"] = {
117779,
},
["Wildes Heulen"] = {
117780,
155198,
155208,
183282,
286810,
290605,
471287,
473533,
},
["Siphoning Shield"] = {
117781,
},
["Die Heilung von Shen-zin Su"] = {
117783,
},
["Shen-zin Sus Wunde heilen"] = {
117784,
117932,
},
["Taylor Chat Timer Aura"] = {
117785,
},
["Tier schlachten"] = {
117787,
},
["Stabile Energie"] = {
117789,
},
["Start Turtle Healed Scene"] = {
117790,
},
["Throw Torches A"] = {
117792,
},
["Throw Torches B"] = {
117794,
},
["Throw Torches C"] = {
117796,
},
["Throw Torches D"] = {
117798,
},
["Throw Torches E"] = {
117800,
},
["Throw Torches F"] = {
117802,
},
["Fackeln werfen"] = {
117805,
446571,
},
["Fackeln tragen"] = {
117806,
},
["Vormachtstellung"] = {
117809,
144569,
},
["Super-Entweihung"] = {
117811,
},
["Jaheshs Rückstoß"] = {
117813,
},
["Will of the Mistlurkers Effect"] = {
117815,
},
["Wille der Nebellauerer"] = {
117817,
},
["Jaheshs Strahlenschild"] = {
117820,
},
["Brennendes Juteräucherwerk"] = {
117821,
},
["Cosmetic - Fireball to Random Loc"] = {
117822,
},
["Bier werfen"] = {
117830,
469694,
469695,
},
["Verrückter Gedanke"] = {
117833,
},
["Im Delirium"] = {
117837,
295850,
},
["Remove Wreckage Ping"] = {
117848,
},
["Schattentritt"] = {
117851,
117852,
},
["Ich wurde getroffen!"] = {
117853,
},
["Günstige Gelegenheit"] = {
117854,
132422,
},
["Lose Trümmer"] = {
117855,
},
["Summon Possessed Loose Wreckage"] = {
117857,
},
["Ox Target Summon"] = {
117859,
},
["Ox Target Summon Trigger"] = {
117860,
},
["Lichtmauer"] = {
117865,
},
["Champion des Lichts"] = {
117866,
120268,
},
["Glitzerrückenangriff"] = {
117867,
117872,
},
["Ochsenansturm"] = {
117868,
117869,
147385,
147386,
196728,
},
["Berührung der Titanen"] = {
117870,
117874,
117875,
117876,
130287,
},
["Unbalanced Strike Periodic Check Forcecast"] = {
117871,
},
["Fliegende Trümmer"] = {
117873,
},
["Orbiss' Speer"] = {
117879,
},
["Bauchauswurf"] = {
117880,
117881,
},
["Summon Shadow Kick"] = {
117883,
117884,
},
["Brew Bubble Visual"] = {
117890,
},
["Fischfutter"] = {
117897,
117898,
222682,
},
["Dampf sammeln"] = {
117901,
},
["Gather Steam Aura"] = {
117902,
},
["Ghostly Visual"] = {
117904,
},
["Große verderbte Essenz"] = {
117905,
118190,
},
["Meisterschaft: Flüchtiger Kämpfer"] = {
117906,
},
["Meisterschaft: Nebelschwall"] = {
117907,
},
["Flankierbefehle"] = {
117910,
},
["Stabilitätsfluss"] = {
117911,
117912,
},
["Bodenstampfer"] = {
117913,
127228,
127229,
127236,
127244,
129375,
131976,
133045,
134920,
221327,
275897,
276995,
356408,
425107,
},
["Totale Vernichtung"] = {
117914,
129711,
132232,
},
["Überhandschlag"] = {
117917,
117918,
342570,
357932,
},
["Überspringende Energie"] = {
117919,
117944,
117945,
258220,
258226,
1221483,
1221484,
},
["Massiver Angriff"] = {
117920,
117921,
175745,
175756,
},
["Hübsches Mädchen"] = {
117922,
},
["Taran beschwören"] = {
117927,
},
["Taoshi beschwören"] = {
117929,
119745,
121549,
121675,
121773,
122467,
124158,
125248,
129220,
129221,
138405,
138944,
302853,
},
["Schlammatem"] = {
117931,
},
["Mists' Opportunity: Summon Orbiss"] = {
117937,
},
["Mists' Opportunity: Summon Golgoss"] = {
117938,
},
["Mists' Opportunity: Summon Arconiss"] = {
117939,
},
["Cosmetic - Caster Death"] = {
117940,
},
["Mists' Opportunity: Complete"] = {
117941,
},
["Ausgestoßene Verderbnis"] = {
117943,
117955,
144480,
144547,
145134,
370023,
370024,
370025,
},
["Cosmetic - Grummlecrate"] = {
117947,
},
["Geschlossener Stromkreis"] = {
117949,
117951,
},
["Fighting Healer Rescued Aura"] = {
117950,
},
["Knisternder Jadeblitz"] = {
117952,
117953,
117959,
123333,
131576,
172724,
209181,
390255,
},
["Beschützer materialisieren"] = {
117954,
117958,
},
["Falle entschärfen"] = {
117956,
},
["Himmlischer Atem"] = {
117960,
124947,
199640,
199641,
199656,
214411,
325210,
325212,
325213,
},
["Undurchdringlicher Schild"] = {
117961,
139230,
},
["Knisternder Jadeschock"] = {
117962,
449891,
},
["Quest - Start Funeral Event"] = {
117963,
},
["Lichtwand"] = {
117964,
117999,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 2"] = {
117965,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 3"] = {
117966,
},
["Quest - Kun-Lai Summit - Spawn Incense"] = {
117968,
},
["Shen-zin Su Pain Shake"] = {
117969,
},
["Quest - Kun-Lai Summit - Spawn Li Po"] = {
117970,
},
["Suna beschwören"] = {
117974,
},
["Verderbnis ausstoßen"] = {
117975,
144479,
144548,
145064,
258165,
258177,
258190,
258194,
},
["Quest - Kun-Lai Summit - Funeral:Escort Despawn Force"] = {
117978,
},
["Quest - Kun-Lai Summit - Funeral: Despawn Summons"] = {
117981,
},
["In Windeseile"] = {
117983,
},
["Troll Door Smasher Recoil"] = {
117985,
},
["Cancel Injured Sailor Rescue Aura"] = {
117987,
},
["Drachengebrüll"] = {
118000,
163011,
167242,
177477,
189302,
290764,
},
["Control Visual (Neutral)"] = {
118001,
185401,
430178,
},
["Kopfangriff"] = {
118002,
},
["Bananenwurf"] = {
118006,
127412,
127413,
},
["Kerne beschwören"] = {
118010,
118011,
118012,
118013,
118014,
118015,
118016,
},
["Abandon Jung Duk"] = {
118017,
},
["Spectre Kill Credit"] = {
118020,
},
["Entladung"] = {
118023,
118299,
136692,
136935,
137166,
137172,
138820,
139398,
139399,
161629,
190493,
193777,
223579,
260111,
260262,
260267,
261714,
283005,
291540,
299986,
314357,
332196,
344334,
368956,
404188,
1278010,
},
["Core Checker"] = {
118024,
},
["SpecialUnarmed w/ Gong Song"] = {
118026,
},
["Shus Wasserspritzer"] = {
118027,
},
["Water Spout Laugh Trigger"] = {
118033,
128576,
},
["Water Spirit Laugh"] = {
118035,
},
["Despawn Water and Earth"] = {
118037,
},
["Durch das Schwert umkommen"] = {
118038,
236385,
315948,
},
["Terracotta Stone Cosmetic"] = {
118039,
138401,
},
["Terracotta Spawn Visual Spawned"] = {
118042,
},
["Fieberbiss"] = {
118043,
},
["Plündern"] = {
118045,
118047,
118049,
131190,
151222,
151797,
155380,
166787,
173847,
178479,
179185,
181399,
191778,
203719,
228929,
243707,
243711,
254389,
325798,
345071,
362928,
408738,
410251,
415678,
415679,
415680,
415681,
415682,
415683,
415684,
415685,
427300,
431680,
432526,
432527,
432528,
434747,
437470,
437639,
437682,
437683,
439757,
443866,
449121,
452956,
452957,
452958,
452959,
452960,
452961,
452962,
454516,
454517,
454518,
459628,
465774,
1218106,
1261772,
1282123,
1296412,
},
["Geplündert"] = {
118048,
118050,
118856,
321199,
},
["Core Controller"] = {
118052,
},
["Chomp Chomp Credit - Event"] = {
118056,
},
["Voodooschaden"] = {
118058,
118059,
},
["Terracotta Spawn Visual Skybeam Medium"] = {
118060,
},
["Permanent Feign Death (Sit High Anim Kit + Stun)"] = {
118062,
},
["Terracotta Spawn Visual Skybeam Small"] = {
118063,
},
["Terracotta Spawn Visual Skybeam Large"] = {
118065,
},
["Verärgerter Affe!"] = {
118072,
},
["Der Arzt ist da"] = {
118076,
},
["Modified Gear Level (5.0 Testing Only)"] = {
118078,
},
["Shadowy Minion Cosmetic Spell"] = {
118086,
138719,
},
["Summon Shadowy Minion Orb"] = {
118087,
},
["Azurblauer Wasserschreiter"] = {
118089,
},
["Sand in Euren Augen"] = {
118090,
},
["Pursue Lowests Council"] = {
118095,
},
["Fass auf!"] = {
118099,
},
["Feuer legen"] = {
118103,
443594,
},
["Force Reaction Sparring Trainees BACKUP"] = {
118107,
},
["Force Reaction Jaomin Ro BACKUP"] = {
118108,
},
["Force Reaction Tushui Monks BACKUP"] = {
118109,
},
["Minion of Fear Controller"] = {
118110,
},
["Xiao Tu beschwören"] = {
118115,
118119,
},
["Hohe Energie"] = {
118118,
},
["Core Charge"] = {
118120,
},
["Pfeilregen"] = {
118121,
118122,
118138,
118151,
119525,
137424,
137509,
174632,
174633,
174635,
174637,
219287,
219288,
219289,
219291,
261572,
269324,
269325,
269334,
269338,
274937,
274939,
306774,
306777,
306779,
330102,
330103,
330111,
330112,
384476,
384477,
384479,
384866,
432239,
432353,
438965,
439559,
440021,
440032,
453258,
453261,
453264,
1261577,
1261590,
1261643,
},
["Core Tracking"] = {
118124,
118129,
},
["Schneelilienräucherwerk"] = {
118131,
127768,
127772,
},
["Dahinziehende Dämpfe der Schneelilie"] = {
118132,
},
["Incense: Snow Lily"] = {
118133,
},
["Minion of Fear Summon"] = {
118134,
},
["Festgenagelt"] = {
118135,
118136,
118145,
154960,
210399,
},
["Rain of Arrows Instakill"] = {
118137,
},
["Wutentbrannte Mutter"] = {
118139,
229904,
},
["Zwicken!"] = {
118140,
},
["Festsetzender Pfeil"] = {
118141,
},
["Dicker Panzer"] = {
118142,
142667,
},
["Talgeist beschwören"] = {
118143,
},
["Dankbaren Geist beschwören"] = {
118148,
},
["Unruhigen Geist beschwören"] = {
118149,
},
["Tomb Spirit Summon"] = {
118150,
},
["Fingerfertigkeit"] = {
118162,
145211,
295108,
341543,
381839,
391983,
397132,
413407,
},
["Ausgeraubt"] = {
118163,
},
["Grabung"] = {
118164,
130732,
167553,
},
["Terracotta Spawn Visual Spawn-In"] = {
118165,
},
["Transform: Invisible Stalker"] = {
118169,
271570,
},
["Cosmetic - Combat Attack Unarmed"] = {
118179,
153797,
},
["Cosmetic - Combat Attack Unarmed Special"] = {
118180,
},
["Cosmetic - Combat Attack Monk Off. Unarmed"] = {
118182,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Off"] = {
118183,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Special"] = {
118184,
},
["Training Target Impact"] = {
118185,
},
["Große Essenz der Angst"] = {
118186,
},
["Cosmetic - Combat Special Attack 2H"] = {
118187,
},
["Trigger Phase A1"] = {
118188,
},
["Trigger Phase A"] = {
118189,
},
["Verderbte Essenz"] = {
118191,
},
["Cosmetic - Combat Attack 2HL"] = {
118192,
},
["Umkehr: Arkane Resonanz"] = {
118194,
118304,
},
["Umkehr: Flammenspeer"] = {
118197,
118308,
},
["Essenz der Angst"] = {
118198,
151137,
},
["Find Mei Kill Credit"] = {
118199,
},
["Find Wu Peng Kill Credit"] = {
118200,
},
["Cosmetic - Combat Attack Offhand (Thrust)"] = {
118201,
},
["Turtle Healed Cinematic Timer Aura"] = {
118202,
},
["Pipe Burst Visual"] = {
118203,
},
["Inactive Visual"] = {
118205,
118861,
118862,
119310,
},
["Aktivierung"] = {
118212,
147814,
158367,
163966,
170517,
170734,
179491,
179537,
180266,
315131,
361212,
1289427,
1310572,
},
["Cancel Activation"] = {
118219,
},
["Sha-Maske"] = {
118221,
},
["Perle werfen"] = {
118222,
},
["Umhüllende Nebel"] = {
118223,
},
["Teich der Harmonie"] = {
118224,
118321,
118369,
},
["Waffenwurf"] = {
118225,
176805,
},
["Harmonisches Licht"] = {
118226,
405799,
},
["Start Turtle Healed Stun/Phase Update"] = {
118232,
},
["Turtle Healed Phase Timer Aura"] = {
118233,
},
["Mysteriöse Diffusion"] = {
118237,
},
["Ätherzerschmettern"] = {
118238,
},
["Sha-Zerschmettern"] = {
118239,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Yalia beschwören"] = {
118246,
},
["Troll Scene - Reclaiming Thunder God"] = {
118249,
},
["Der Dampfer"] = {
118251,
125899,
},
["The Mantidote: Mask Visual"] = {
118252,
},
["See Totems"] = {
118254,
},
["Spawn Milkpool"] = {
118255,
},
["Sha-Präsenz"] = {
118258,
},
["Blinder Hass"] = {
118259,
145226,
145227,
145571,
145573,
145613,
},
["Dampfende Pfütze"] = {
118260,
},
["Bitter Brew Aura"] = {
118262,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
["Abbrechen"] = {
118266,
119069,
121971,
163520,
202695,
215606,
229898,
229921,
232606,
244753,
247473,
256159,
261941,
263068,
345030,
357598,
363512,
367566,
369041,
369042,
388506,
397202,
406811,
416135,
427372,
439750,
441911,
464987,
464988,
471000,
473419,
1215862,
1221471,
1232735,
1232932,
1234298,
1241919,
1244992,
1281871,
1290468,
1293954,
1295829,
1299623,
},
["Aufmerksamkeitsverlust"] = {
118269,
},
["Espressoduft"] = {
118270,
},
["Der Duft von Espresso"] = {
118272,
118278,
},
["Attention Span Lost"] = {
118274,
},
["Grandy"] = {
118276,
},
["Seeker's Folly Weather - Heavy Snow"] = {
118277,
},
["Wasserkampf"] = {
118279,
},
["Urfeuerelementar"] = {
118291,
383421,
},
["Totem beschwören"] = {
118293,
118294,
118295,
118296,
374057,
375065,
},
["Summon Battle Pet"] = {
118301,
},
["Strahlungsenergie"] = {
118310,
118313,
118992,
122741,
},
["Moguschild"] = {
118314,
121242,
},
["Quest - North Fissure Kill Credit"] = {
118315,
},
["Quest - East Fissure Kill Credit"] = {
118317,
},
["Quest - South Fissure Kill Credit"] = {
118318,
},
["Inactive Visual Freeze"] = {
118319,
},
["Urerdelementar"] = {
118323,
},
["Harmonie"] = {
118329,
118332,
128182,
},
["Totem der Harmonie platzieren"] = {
118330,
118527,
},
["Günstige Winde"] = {
118331,
},
["Dancing Steel (DND)"] = {
118333,
},
["In den Wind flüstern"] = {
118336,
},
["Schneebrocken"] = {
118338,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker"] = {
118341,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Despawn Summons"] = {
118344,
},
["Weg des Windes"] = {
118346,
},
["Tragfass des Braumeisters"] = {
118348,
},
["Ausbruch des Hasses"] = {
118349,
124257,
},
["Harmonische Infusion"] = {
118351,
},
["Snow Boulder to Bounce"] = {
118352,
},
["Schneller Hinterhalt"] = {
118353,
118355,
},
["Whisperwind Periodic"] = {
118354,
},
["Snow Boulder Generator Visual"] = {
118356,
},
["Quest - Unsettled Spirit - Kill Credit"] = {
118362,
},
["Snow Boulder to End"] = {
118363,
},
["Quest - Father and Son Reunion - Summon Wu-Peng"] = {
118364,
},
["Energize 1/s"] = {
118365,
},
["Quest - Fall of Shai Hu - Unit Frame"] = {
118366,
},
["Hundertpfotenstoß"] = {
118367,
118368,
},
["Geruchsmarkierung"] = {
118383,
},
["Schneller Stoß"] = {
118385,
128238,
141190,
141199,
246121,
246180,
257462,
333841,
},
["Umkehr: Entziehender Schild"] = {
118386,
118389,
118464,
118465,
118471,
},
["Eisenmagen"] = {
118387,
},
["Bauchblockade"] = {
118388,
},
["Summon Sha Precast"] = {
118392,
118508,
118971,
119005,
},
["Sha beschwören"] = {
118393,
118422,
118970,
134439,
398296,
398298,
},
["Entlaufenes Lamm beschwören"] = {
118394,
},
["Außerhalb der Grenzen -> Jadewald (Allianz)"] = {
118396,
},
["Außerhalb der Grenzen -> Jadewald (Horde)"] = {
118398,
},
["Klauen entfliehen"] = {
118400,
},
["Boogiedonner"] = {
118401,
140890,
},
["Donnerstock werfen"] = {
118402,
140891,
},
["Der Donnerboogie"] = {
118403,
140894,
},
["Vom Hass verzehrt"] = {
118406,
127470,
128813,
},
["Biberjährling"] = {
118413,
},
["Stachelschweinchen"] = {
118414,
},
["Waschbärjunges"] = {
118417,
},
["Winziger Wasserschreiter"] = {
118418,
},
["Otterjunges"] = {
118419,
},
["Tank suchen"] = {
118423,
},
["Core Beam"] = {
118430,
},
["Stärkung durch Wut"] = {
118431,
},
["Donnerstockrucksack der Ho-zen"] = {
118432,
140895,
},
["Erstschlag"] = {
118434,
325069,
325381,
330681,
330783,
},
["Die Donnerbox"] = {
118436,
},
["Cosmetic - Shadow Nova"] = {
118437,
159167,
186854,
},
["Eiskalte Winde"] = {
118438,
118441,
136260,
192033,
192037,
192038,
192052,
327364,
327478,
375654,
382103,
382106,
1216953,
1247554,
},
["Seething Hatred Guardian Aura"] = {
118439,
},
["Abgepackte Donnerstöcke"] = {
118440,
},
["Urn Breaking Dust Cloud"] = {
118445,
},
["Lha-Po beschwören"] = {
118447,
},
["Quest - Kun-Lai Summit - Shai Hu Kill Credit"] = {
118453,
},
["Segen der Großen Mutter"] = {
118454,
},
["Endstation"] = {
118469,
},
["Maschine neu starten"] = {
118476,
},
["Stab aufladen"] = {
118484,
118487,
118492,
118684,
118761,
118904,
},
["Phase Transition (Spear)"] = {
118485,
},
["Phase Transition (Staff)"] = {
118486,
},
["Activating Rod"] = {
118488,
},
["Hat sich etwas gewünscht"] = {
118496,
},
["Münze werfen"] = {
118497,
138170,
173930,
177475,
238566,
345053,
345055,
},
["Coin Sparkle"] = {
118498,
},
["Wirbelnder Dornstab"] = {
118502,
},
["Tod von oben"] = {
118505,
126743,
126744,
142232,
142263,
142264,
142265,
144126,
144208,
144210,
147010,
152150,
156327,
156527,
160156,
160157,
163786,
164061,
173021,
173022,
175245,
175246,
175247,
178070,
178153,
178236,
215212,
269512,
269513,
283019,
311767,
311774,
1216709,
1216734,
1216735,
1216743,
1216747,
1227426,
1227430,
1244098,
1250732,
1253310,
1277696,
},
["Sha-Inspiration"] = {
118507,
},
["Böser Blick"] = {
118509,
118510,
161940,
1264005,
1276730,
},
["Cannoneer Spawn"] = {
118511,
},
["Stabschmetterer"] = {
118512,
},
["Mogu Ghost Cosmetic"] = {
118516,
134090,
},
["Seidennetz spucken"] = {
118518,
129916,
},
["Kill Credit - Kang Bramblestaff"] = {
118520,
},
["Von Wut besessen"] = {
118521,
118775,
118987,
121154,
131901,
},
["Elementarschlag: Kritischer Trefferwert"] = {
118522,
},
["Schmettern des Zorns"] = {
118525,
},
["Steinblock"] = {
118529,
177626,
196161,
204899,
204905,
313762,
313763,
313765,
},
["Geistblitz"] = {
118530,
121224,
136509,
151253,
154450,
294453,
322767,
323057,
326319,
341084,
348020,
417310,
1216135,
1270408,
1299464,
1299465,
},
["Infektiöser Hieb"] = {
118532,
},
["Celestial Boss Status Checker"] = {
118534,
118536,
},
["Sha-Eruption"] = {
118535,
118537,
118626,
118629,
130061,
130062,
130063,
130065,
130066,
130069,
133558,
133559,
133566,
133567,
133570,
135300,
395869,
397503,
},
["Verunsicherungstaktik"] = {
118538,
118539,
129434,
},
["Entwaffnet"] = {
118542,
179667,
196892,
204724,
223559,
243158,
409694,
1217979,
1245347,
},
["Sha des Hasses beschwören"] = {
118543,
},
["Panikstoß"] = {
118544,
},
["Blessing of the Inkgill Cosmetic"] = {
118545,
},
["Um sich schlagen"] = {
118546,
118547,
193090,
193109,
307345,
333431,
1238623,
1250178,
1259830,
},
["Serpent Wave Summon (N)"] = {
118549,
},
["Battle Keg"] = {
118550,
131732,
},
["Serpent Wave Summon"] = {
118551,
},
["Fleisch zu Stein"] = {
118552,
127249,
129782,
203685,
250499,
300722,
309055,
314587,
314589,
314591,
319602,
319603,
327411,
328206,
},
["Netzwurf"] = {
118558,
122254,
127667,
127668,
204790,
},
["Frieden"] = {
118559,
},
["Karottenwurf"] = {
118560,
460618,
},
["Doppeltreffer"] = {
118561,
126556,
126568,
126572,
260431,
336963,
},
["Lebensstrom"] = {
118564,
118566,
},
["General Trigger to Shen-zin Su + Talk Anim 1"] = {
118571,
},
["General Trigger to Shen-zin Su + Turn Head"] = {
118572,
},
["Knirscher"] = {
118573,
118576,
266288,
455487,
1323192,
1328843,
},
["Hüpfsprung"] = {
118578,
118579,
},
["Geisterportal"] = {
118581,
118661,
},
["Blickduell"] = {
118582,
118583,
},
["Kill Credit - Brewmaster Chani"] = {
118588,
},
["Quest - The Fall of Shai Xu - Summon Shai Hu"] = {
118589,
},
["Water Cosmetic"] = {
118595,
},
["Schutz des Zian"] = {
118596,
},
["Möp!"] = {
118597,
},
["Ernte werfen"] = {
118602,
},
["Kill Credit - The Streetfighter"] = {
118603,
},
["Medaillon der Nebelinkarnation"] = {
118606,
118616,
},
["Blauspitzenmedaillon"] = {
118607,
118617,
},
["Honigdachsabzeichen"] = {
118608,
118618,
},
["Raufermedaillon"] = {
118609,
118619,
},
["Lichtungssängermedaillon"] = {
118610,
118620,
},
["Seidenbrutschnitzerei"] = {
118611,
118621,
},
["Emblem des Archivars"] = {
118612,
118622,
},
["Feder des Karpfenjägers"] = {
118613,
118623,
},
["Feder des Lichtungszwickers"] = {
118614,
118624,
},
["Idol der Dschungeljägerin"] = {
118615,
118625,
},
["Kaiserliche Wache wiederbeleben"] = {
118628,
},
["Heiliss-Öl"] = {
118630,
118631,
},
["In Wut gebadet"] = {
118633,
},
["Dschungelarznei"] = {
118634,
},
["Zornschild"] = {
118638,
},
["Heilende Sphäre des schlauen Ashyo"] = {
118639,
118640,
},
["Kill Credit - Ken-Ken"] = {
118641,
},
["Ruthers Aura"] = {
118642,
},
["Ken-Kens Toben"] = {
118644,
118645,
},
["Gegner ergreifen"] = {
118647,
},
["In die Ecke!"] = {
118648,
},
["Gepackt!"] = {
118649,
},
["Giant Growth - 500%"] = {
118652,
141920,
},
["Forcecast Body Slam"] = {
118653,
},
["Auf den Boden!"] = {
118654,
},
["Perlenexplosion werfen"] = {
118659,
},
["Wackelflop"] = {
118663,
},
["Schwanzdreher"] = {
118665,
},
["Rettichwurf"] = {
118667,
},
["Stäbe zurücksetzen"] = {
118668,
},
["Die Herde loslassen"] = {
118671,
118673,
},
["Phase 1"] = {
118677,
268250,
1227401,
1273408,
},
["Damage Disciple of Tian"] = {
118678,
},
["Ehrenschrein"] = {
118680,
},
["Foreign Object!"] = {
118681,
},
["Stampft einmal kräftig auf!"] = {
118682,
},
["Schwanzhüpfer"] = {
118686,
},
["Der Erfrischungseimer"] = {
118687,
},
["Krallenhieb!"] = {
118693,
},
["Geläutertes Wasser"] = {
118714,
},
["Phase 3"] = {
118716,
269803,
1225222,
1273378,
},
["Pandarendrachen"] = {
118737,
130985,
247124,
283673,
},
["Hektischer Hüpfer"] = {
118748,
118749,
},
["Medaillon des bleichen Waldes"] = {
118750,
118762,
},
["Emblem des bleichen Waldes"] = {
118751,
118763,
},
["Medaille des bleichen Waldes"] = {
118752,
118764,
},
["Insigne des bleichen Waldes"] = {
118753,
118765,
},
["Abzeichen des bleichen Waldes"] = {
118754,
118766,
},
["Karawane reiten"] = {
118767,
},
["Bratpfannenwurf"] = {
118781,
},
["Schattenhafte Ketten"] = {
118783,
},
["Troll Scene - Resurrecting Thunder God"] = {
118786,
},
["Harzexplosion"] = {
118787,
},
["Eject Passengers 1-4"] = {
118792,
},
["Verzögerte Aktivierungsrute"] = {
118794,
119497,
},
["Harzreste"] = {
118795,
},
["Achievement Complete"] = {
118797,
},
["Herbeigezauberte Gegenstände"] = {
118812,
},
["Pollenpuffer"] = {
118819,
},
["Zin-Wirbel"] = {
118823,
118851,
},
["Activate Focus Cosmetic"] = {
118853,
118896,
118898,
},
["Glückbringende Springschwanzpfote"] = {
118866,
118876,
},
["Blatt von einem Korndieb"] = {
118867,
118877,
},
["Schattenfuchsschwanz"] = {
118868,
118878,
},
["Mushanhorn"] = {
118869,
118879,
},
["Tiefbisszahn"] = {
118870,
118880,
},
["Seidenbrutflügel"] = {
118871,
118881,
},
["Feder eines Ebenenfalken"] = {
118872,
118882,
},
["Glückbringende \"Hasen\"-Pfote"] = {
118873,
118883,
},
["Zwingzangenpanzer"] = {
118874,
118884,
},
["Lohfellgeweihstange"] = {
118875,
118885,
},
["Caravan Visual"] = {
118891,
},
["Essenzdiebstahl"] = {
118894,
137799,
167844,
167845,
207344,
347045,
355646,
},
["Caravan Guardian Aura"] = {
118900,
},
["Mushan beschwören"] = {
118901,
},
["Verbleibendes Seil"] = {
118902,
},
["Verhexung der Lethargie"] = {
118903,
284470,
},
["Totem der Energiespeicherung"] = {
118905,
125720,
135622,
192058,
292164,
362919,
397230,
397231,
397232,
},
["Stärke erobern"] = {
118906,
118907,
129046,
},
["Summon Caravan 2"] = {
118908,
},
["Delay Timer"] = {
118909,
},
["Summon Mushan 2"] = {
118910,
},
["Kill Credit - Clever Ashyo"] = {
118911,
},
["Kill Credit - Master Boom Boom"] = {
118913,
},
["Shuriken werfen"] = {
118914,
121300,
},
["Immolate (Blue) (Only visible to Caster)"] = {
118915,
},
["Ho-zen-Hut"] = {
118916,
},
["Dunkles Geschoss"] = {
118917,
125238,
242471,
252438,
253932,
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
1213469,
},
["Respekt"] = {
118918,
279852,
279853,
279858,
279859,
279860,
279861,
279862,
279863,
279864,
279865,
279866,
472779,
},
["Smoke From Fire Slow, Small"] = {
118923,
},
["Geistergespräch"] = {
118927,
},
["Kill Credit - The Wrestler"] = {
118928,
},
["Blind vor Wut"] = {
118937,
129356,
},
["Falle der blendenden Wut"] = {
118938,
},
["Passive Skalierung"] = {
118939,
},
["Loremaster Happy Cloud"] = {
118943,
},
["Tablet Kill Credit"] = {
118949,
},
["Ängstlich gestorben"] = {
118950,
118951,
},
["Ruhet in Frieden"] = {
118952,
121297,
},
["The Tongue of Ba-Shon: Summon Lorewalker Cho"] = {
118953,
},
["The Tongue of Ba-Shon: Objective Complete"] = {
118957,
},
["Eiserner Beschützer"] = {
118958,
},
["Eiserne Verteidigung"] = {
118960,
},
["Glintrok Anim Replacement Set"] = {
118967,
},
["Skalpieren"] = {
118972,
},
["Kill Credit - Master Windfur"] = {
118978,
},
["Macht des Kommandanten"] = {
118982,
},
["Maske stehlen"] = {
118984,
},
["Add Steal Mask Spell"] = {
118985,
},
["Macht gibt recht"] = {
118986,
},
["Leichtsinnige Inspiration"] = {
118988,
129262,
},
["Kieferschnapper"] = {
118990,
},
["Quest - Kun-Lai Summit - Malevolent Fury Killed"] = {
118991,
},
["Quest - Kun-Lai Summit - Malevolent Fury Leash"] = {
118993,
},
["Saurok Achievement Aura"] = {
118994,
},
["ClearAllStringIDs"] = {
118995,
},
["The Tongue of Ba-Shon: Begin"] = {
118996,
},
["Portal Effect: Hellscream's Hope"] = {
118998,
},
["The Tongue of Ba-Shon: Cho's Meditation"] = {
118999,
},
["Portal Effect: Wayward Landing"] = {
119000,
},
["Activate Sorcerer"] = {
119003,
},
["Heftiger Hieb"] = {
119004,
},
["Wilder Tritt"] = {
119006,
},
["ALCHEMY TEMPLATE"] = {
119009,
},
["Übler Tritt"] = {
119010,
},
["Lei Shen's Tomb - Remains Intact"] = {
119011,
},
["Awesome Potion"] = {
119013,
},
["Seeker's Point: See Quest Invis 5"] = {
119016,
},
["The Tongue of Ba-Shon: Cancel See Cho Aura"] = {
119017,
},
["Trigger Phase B1"] = {
119020,
},
["Schießpulverfass"] = {
119033,
119034,
396301,
},
["Cosmetic - Gunpowder Cask Smoke"] = {
119035,
},
["Waffen explodieren lassen"] = {
119037,
},
["Fliegende Mantiswaffe"] = {
119038,
119039,
},
["Copy Threat List To Target"] = {
119044,
},
["Flag on Corpse"] = {
119045,
},
["Fliegende Mantiseier"] = {
119046,
},
["Fake Stealth Despawn"] = {
119047,
},
["Transcendence Clone Target"] = {
119051,
},
["Transcendence Clone Target Trigger"] = {
119052,
},
["Transcendence Clone Visual"] = {
119053,
},
["Zunge von Ba-Shon erhalten"] = {
119056,
},
["Fat Long-Flop"] = {
119057,
},
["Gauntlet Setup"] = {
119058,
},
["Taxi Spline - Valley -> Whispercloud Rise"] = {
119059,
},
["Tai Ho beschwören"] = {
119061,
122092,
},
["Taxi Spline - Whispercloud Rise to Zouchin Village"] = {
119066,
},
["Sha verspotten"] = {
119067,
},
["Sturmbock"] = {
119070,
},
["Permanent Feign Death (Stun, Untrackable)"] = {
119073,
133407,
154633,
},
["Hunderthandschlag"] = {
119074,
119075,
},
["Glintrok Scout Warning Visual"] = {
119076,
},
["Überflüssig"] = {
119077,
},
["Stille Wasser sind tief"] = {
119078,
132225,
},
["Dunkles Bollwerk"] = {
119083,
149601,
248804,
},
["Durchbohrender Blitz"] = {
119086,
129075,
129077,
},
["Brisantes Grünsteinbräu"] = {
119090,
119091,
},
["Ausgeburten des Schreckens beschwören"] = {
119108,
119312,
119317,
119370,
119371,
119372,
},
["Standard Protocol Explosion Aura"] = {
119295,
},
["Pandaren Mug"] = {
119296,
},
["Verderbte Elemente"] = {
119300,
142296,
},
["Rücksichtsloser Rundumtritt"] = {
119301,
},
["Teufelsmeteor"] = {
119302,
169276,
169277,
169300,
178624,
178669,
186471,
186472,
187121,
199031,
199036,
199044,
199049,
212379,
214048,
214052,
214054,
214057,
214060,
218962,
218966,
218969,
222325,
1322286,
1322288,
1322290,
},
["Fackel des Herausforderers"] = {
119303,
},
["Fackel des Herausforderers abbrechen"] = {
119304,
},
["Klingenfluss"] = {
119311,
119314,
119315,
119337,
119338,
123126,
123127,
123128,
124320,
124321,
},
["Giant Cave Bat Cosmetic"] = {
119319,
},
["Glintrok Treasure - Goblet"] = {
119341,
},
["Glintrok Treasure - Chest"] = {
119343,
},
["Shado-Pan Spike Trap Open"] = {
119344,
},
["Belagern"] = {
119345,
119346,
119347,
1227330,
1227331,
1227384,
1227470,
1227472,
1237120,
1247194,
},
["Shado-Pan Spike Trap Armed"] = {
119348,
},
["Stachelfalle der Shado-Pan bereitmachen"] = {
119349,
},
["Glintrok Treasure - Sack"] = {
119350,
},
["Sik'thik-Schlag"] = {
119354,
},
["Macht fokussieren"] = {
119358,
304951,
},
["Jadestatue"] = {
119364,
},
["Activate Warlord"] = {
119375,
},
["Belagerungssprengstoff"] = {
119376,
119377,
119380,
119386,
119388,
119393,
},
["Activate Bandit"] = {
119378,
},
["Activate Mad"] = {
119379,
},
["Fußfeger"] = {
119381,
128787,
134823,
164392,
174417,
189467,
197251,
214989,
285270,
292306,
397899,
458605,
},
["Jadeansprung"] = {
119382,
131209,
},
["Sklaventreiberschlag"] = {
119389,
},
["Shado-Pan Spike Trap"] = {
119391,
},
["Anstürmende Ochsenwelle"] = {
119392,
123687,
125084,
},
["Schreckenssplitter"] = {
119394,
119401,
119402,
},
["Odem der Furcht"] = {
119414,
125786,
129098,
},
["Zero Energy + Custom Regen"] = {
119417,
120284,
133958,
},
["Shado-Pan Spike Trap Explosion Forcecast"] = {
119421,
},
["Shado-Pan Spike Trap Object Summon"] = {
119422,
},
["Stealth Mantid Transform"] = {
119423,
},
["Shado-Pan Spike Trap Summon Forcecast"] = {
119429,
},
["Leuchtfeuer der Shado-Pan"] = {
119431,
119432,
123193,
},
["Moguskalvenkette"] = {
119435,
},
["Raise Lava (Splash)"] = {
119436,
},
["Zin'Juns Augenbinde"] = {
119437,
119617,
},
["Kill Credit - Hackiss"] = {
119439,
},
["Kill Credit - Tankiss"] = {
119440,
},
["Zin'Jun's Blindfold APPLY"] = {
119441,
},
["Kill Credit - Healiss"] = {
119442,
},
["Endlose Wut"] = {
119446,
119586,
119587,
119592,
202296,
280283,
456105,
456106,
456107,
456108,
},
["Hacke"] = {
119452,
119453,
},
["Update Stage"] = {
119461,
},
["Kampfhaustiertraining"] = {
119467,
125610,
},
["Schatz finden"] = {
119473,
166352,
199736,
},
["Activate a Clan Leader"] = {
119475,
},
["Bollwerk"] = {
119476,
158198,
160523,
160533,
204652,
265010,
265013,
270839,
279410,
373905,
373914,
381649,
395093,
},
["Grayson beschwören"] = {
119484,
},
["Sieden"] = {
119487,
391195,
411607,
456109,
},
["Entfesselter Zorn"] = {
119488,
119489,
135698,
145212,
145214,
145216,
190642,
198731,
198732,
262226,
262227,
334938,
354049,
354223,
356004,
390781,
390782,
456281,
456283,
1228059,
1228069,
1228070,
1228144,
1240194,
1240215,
1240260,
1245693,
1286905,
1295004,
},
["Energize -1/s"] = {
119490,
},
["Unheimlicher Schädel"] = {
119495,
119519,
119534,
},
["Pfotenhieb"] = {
119496,
},
["Initialize Clan Leaders Encounter"] = {
119501,
},
["Selbsthieb"] = {
119504,
},
["Euch treten"] = {
119506,
},
["Jade Serpent Wave"] = {
119508,
},
["Hammer"] = {
119510,
119511,
150208,
175798,
259728,
281796,
363352,
375560,
375562,
},
["Zermalmender Angriff"] = {
119513,
},
["Zermalmende Angriffe"] = {
119514,
},
["Schubkarrenrolle"] = {
119517,
119520,
119540,
},
["Radhieb"] = {
119526,
},
["CPR: Breathe"] = {
119527,
},
["Rivalisierenden Klan angreifen"] = {
119533,
},
["Sonnenfackeltritt"] = {
119535,
119536,
},
["Chaos hervorrufen"] = {
119537,
119679,
},
["Feuerring"] = {
119541,
119544,
119549,
119567,
119573,
119590,
353082,
353084,
353102,
353103,
},
["Quest - Kun-Lai Summit - Sha Pool Effect"] = {
119542,
},
["Energize 2/s"] = {
119545,
472515,
},
["Energize -4/s"] = {
119546,
},
["Wounded Crewman Healing Tracker Proc"] = {
119550,
},
["Wounded Crewman Heal Tracker Dummy"] = {
119551,
},
["Überwältigende Traurigkeit"] = {
119556,
},
["Ping Zin'Jun's Left Hand"] = {
119562,
},
["Quest - Kun-Lai Summit - Loremaster Staff Bunny Visual"] = {
119563,
},
["Erstklassige Bandagen"] = {
119564,
},
["Wilde Stöße"] = {
119569,
180163,
180170,
190683,
190684,
382946,
392778,
},
["Despawn Persistent/Area Triggers"] = {
119581,
},
["Reinigendes Gebräu"] = {
119582,
},
["Quest - Kun-Lai Summit - Summon Staff Pers. Invis"] = {
119585,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Staff"] = {
119588,
},
["Quest - Kun-Lai Summit - Jinyu Mere Staff Event Dummy"] = {
119591,
},
["Ominöses Lachen"] = {
119593,
119692,
119693,
129147,
129234,
129235,
129236,
460982,
},
["Picker"] = {
119594,
},
["Bittere Gedanken"] = {
119601,
119610,
456639,
},
["Shadow on Ground Visual"] = {
119606,
122106,
},
["Sha-Extraktion"] = {
119613,
120030,
},
["Quest - Kun-Lai Summit - Gorai Event Summon Sha"] = {
119614,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Sha"] = {
119615,
},
["Späher Wei-chin beschwören"] = {
119616,
},
["Schattenriss"] = {
119619,
119620,
126290,
126291,
126292,
126347,
160589,
351505,
351998,
352000,
352002,
353293,
353294,
353821,
355067,
355136,
441806,
441808,
455671,
464507,
464508,
464512,
464513,
1291185,
1291186,
1291211,
},
["Quest - Kun-Lai Summit - Start Gorai Event"] = {
119621,
},
["Wachsender Zorn"] = {
119622,
119637,
456112,
456113,
},
["Späher Jai-Gan beschwören"] = {
119623,
},
["Späher Ying beschwören"] = {
119624,
},
["Späher Long beschwören"] = {
119625,
},
["Aggressives Verhalten"] = {
119626,
456291,
},
["Bodenrunen"] = {
119627,
},
["Reflektierende Schilde"] = {
119630,
119632,
},
["Quest - Kun-Lai Summit - Cancel Mei Stun"] = {
119631,
},
["It Takes A Village Quest Credit"] = {
119636,
},
["Helping Shu Quest Credit"] = {
119644,
},
["Helping Doshu Quest Credit"] = {
119646,
},
["Shomi beschwören"] = {
119648,
129570,
},
["Energieverbrauch"] = {
119650,
},
["Mana Usage"] = {
119651,
},
["Schild des Schutzes"] = {
119661,
422943,
},
["Donnerlunte"] = {
119663,
},
["Nehmt den Schatz!"] = {
119664,
},
["Cosmetic - Rope (Base -> Base)"] = {
119666,
},
["Feuerfalle"] = {
119667,
120309,
155623,
},
["Schatzwurf"] = {
119668,
},
["Boom Defuse"] = {
119672,
},
["Boom Defuse Area"] = {
119680,
},
["Im Knatz gefiddelt!"] = {
119681,
},
["Fiddelt das Dorf!"] = {
119683,
},
["Forcecast Boom Defuse"] = {
119687,
},
["Schallspitze"] = {
119688,
119694,
},
["Kraftpfeil"] = {
119695,
},
["Trägt Sprengstoff"] = {
119698,
121986,
346686,
},
["Kraftpfeile"] = {
119699,
},
["Segen der Tintenkiemen"] = {
119701,
},
["Bombe scharfgemacht"] = {
119702,
},
["Mantissoldaten beschwören"] = {
119706,
119781,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Trigger Waterspeaker"] = {
119718,
},
["Niuzao's Knockback Aura"] = {
119726,
},
["Niuzaos Rückstoß"] = {
119727,
},
["Jade auf Boden werfen"] = {
119728,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Dummy"] = {
119729,
},
["Abandon \"Make A Fighter Out of Me\" Clean Up"] = {
119730,
},
["Cancel Make Vehicle"] = {
119735,
},
["Cancel Fight For Your Life"] = {
119736,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Summon Sha"] = {
119737,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Force Player Summon Sha"] = {
119738,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Kill Pool"] = {
119739,
},
["Feuerkrug"] = {
119743,
},
["Taoshi Guardian Aura"] = {
119744,
129110,
},
["Losen Mauerstein anheben"] = {
119746,
},
["Blitzfalle"] = {
119747,
119748,
120354,
266483,
},
["Quest - Kun-Lai Summit - Accept Waterspeaker's Staff"] = {
119753,
},
["Quest - Kun-Lai Summit - Rescue Dissenter"] = {
119777,
},
["AICast Summon Taoshi"] = {
119779,
},
["Heilende Sphäre beschwören"] = {
119796,
},
["Wounded NPC Healing Tracker Proc"] = {
119800,
},
["Wounded NPC Heal Tracker Dummy Aura"] = {
119802,
},
["Gezahnte Klingen"] = {
119840,
294901,
1246225,
},
["CSA Area Trigger Dummy Timer Aura D"] = {
119844,
127976,
138066,
},
["CSA Area Trigger Dummy Timer Aura E"] = {
119846,
127977,
},
["Waffen fallenlassen"] = {
119847,
119848,
},
["Anim Replacement - Walk to Sprint"] = {
119851,
},
["Tower Interact"] = {
119854,
},
["Fass wegwerfen"] = {
119855,
119857,
120457,
120508,
},
["Brüchig"] = {
119858,
270063,
374504,
374557,
386744,
386746,
386749,
386752,
396379,
396380,
436578,
436580,
436581,
436582,
462734,
},
["Slow Bomb Visual"] = {
119863,
},
["Rollt"] = {
119865,
136823,
},
["Trigger Taoshi Final Exit"] = {
119868,
},
["Sha of Anger Clear-Out Spell Effect"] = {
119870,
},
["Sha of Anger Clear-Out Spell Main"] = {
119871,
},
["Orkan"] = {
119875,
179417,
179514,
},
["Trapped: Dusty SleepUp"] = {
119876,
},
["Quest - Kun-Lai Summit - Finish Gorai Event"] = {
119877,
},
["Quest - Kun-Lai Summit - Summon Mei for Event"] = {
119878,
},
["Sha-Lichtsignal"] = {
119879,
},
["Geistereisendietrich"] = {
119880,
},
["Stärke des Steins"] = {
119881,
},
["Quest - Kun-Lai Summit - Clean Up Ritual Event"] = {
119882,
},
["Trigger Mantid Bombs"] = {
119883,
},
["Xuen-Finale beschwören"] = {
119889,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker (Area Version)"] = {
119891,
},
["Yakmilch"] = {
119892,
},
["Raise Lava (No Splash)"] = {
119896,
},
["Brennender Trog"] = {
119897,
},
["Dämon kommandieren"] = {
119898,
},
["Meister kauterisieren"] = {
119899,
137179,
159017,
},
["Streichelfisch beschwören"] = {
119900,
119926,
},
["Verderbte Lavaeruption"] = {
119903,
},
["'Dämon kommandieren' aufheben"] = {
119904,
},
["Taoshi Force Stealth"] = {
119908,
},
["Sanft streicheln"] = {
119912,
},
["Essen anbieten"] = {
119916,
256177,
261420,
},
["Leichtes Anstoßen"] = {
119917,
},
["Vorsichtig annähern"] = {
119918,
},
["Mit Ruthers interagieren"] = {
119919,
},
["Teich des Lebens"] = {
119920,
119921,
127957,
128011,
128016,
},
["Mann's Man: Summon Hao Rubble"] = {
119923,
},
["Bubble"] = {
119924,
172702,
},
["Schwäche"] = {
119925,
409765,
458036,
458219,
},
["Zweifel entfernen"] = {
119934,
},
["Quest - Kun-Lai Summit - Shai-Hu Death Ping"] = {
119935,
},
["Jinyuangeln"] = {
119936,
},
["Saftpfütze"] = {
119939,
120591,
120593,
123112,
},
["Saftrest"] = {
119941,
120070,
},
["Momo Appears Cloud"] = {
119947,
},
["Ruthers' Rückstoß"] = {
119950,
},
["Ruthers' Biss"] = {
119951,
},
["Überspringendes Licht"] = {
119952,
158409,
158410,
},
["Ruthers beschwören"] = {
119953,
120108,
},
["Blausattel beschwören"] = {
119954,
},
["Beutel mit Steinen beschwören"] = {
119955,
},
["Schreckenssalve"] = {
119956,
119958,
119983,
119985,
120047,
268443,
268927,
268928,
268933,
268940,
268944,
273557,
273558,
273560,
273561,
273660,
273661,
273662,
273663,
279568,
281393,
324417,
339162,
},
["Quilen Pounce Targeting"] = {
119957,
},
["Segen der Perlenflossen"] = {
119966,
},
["Jade Mines Cave-In"] = {
119967,
},
["Summon Experienced Guide (Gossip)"] = {
119968,
},
["Quest - Father and Son Reunion - Wu-Peng Rescued"] = {
119969,
},
["Quilen Pounce Recovery"] = {
119970,
},
["Jade Mines Cave-In Dustfall"] = {
119972,
},
["Umwandlung"] = {
119975,
119980,
162313,
290218,
290886,
290908,
290911,
290918,
290921,
290924,
290927,
290930,
290933,
290936,
290939,
290942,
290945,
290948,
290951,
290954,
290958,
290961,
290964,
290967,
290970,
290976,
290979,
290982,
290985,
290988,
290991,
290994,
290997,
291000,
291003,
291006,
291009,
291012,
291015,
291018,
291021,
291024,
291027,
291030,
291033,
291036,
291039,
291042,
291045,
291048,
291051,
291054,
291057,
291631,
291632,
291633,
291634,
291635,
291636,
291637,
291638,
291639,
291640,
291642,
291643,
291644,
291645,
291646,
291647,
291648,
291649,
291650,
291651,
291652,
291653,
291654,
291655,
291656,
291657,
291658,
291659,
291661,
291662,
291663,
291664,
291665,
291666,
291667,
291668,
291669,
291670,
291671,
291672,
291673,
291674,
291675,
291676,
291677,
291678,
291679,
294956,
295029,
1237987,
1237988,
},
["Quest - Father and Son Reunion - Award Kill Credit"] = {
119977,
},
["Fire Lotus Incense (Visual)"] = {
119978,
},
["Wirbelnder Derwisch"] = {
119981,
119982,
119994,
120063,
121251,
121252,
135696,
261506,
261508,
261510,
261511,
},
["Jinyufloß"] = {
119987,
},
["Angelrute"] = {
119989,
150189,
225317,
253105,
253128,
377829,
454446,
454447,
457186,
457311,
457312,
457313,
457314,
457315,
457316,
1214875,
1237759,
},
["Schössling beschwören"] = {
119990,
119991,
120071,
165219,
},
["Transzendenz: Transfer"] = {
119996,
434766,
},
["Summon Mogu Fleshrender Event"] = {
120012,
},
["Ruhe vor dem Sturm"] = {
120014,
},
["Blutiger Selbstmord"] = {
120022,
},
["Seismischer Schlag"] = {
120024,
142849,
142851,
143586,
162228,
175289,
262054,
263692,
272433,
272434,
274018,
297746,
297747,
308454,
308455,
308463,
374073,
374075,
407502,
407503,
408543,
408544,
409397,
409438,
409601,
450183,
1276317,
1276320,
1276323,
1276863,
},
["Gefängnisausbruch"] = {
120025,
470910,
},
["Quest - Father and Son Reunion - Summon Completion Wu-Peng"] = {
120028,
},
["Jade Spirit (Passive)"] = {
120033,
},
["Quest - Kun-Lai Summit - Gorai to Staff Beam Dummy"] = {
120039,
},
["Juwelenbesetzter Onyxpanther"] = {
120043,
120045,
},
["Fresco Scene"] = {
120049,
120134,
132208,
},
["Schwerfälliger Sturmangriff"] = {
120051,
120052,
134526,
134527,
136335,
142587,
142588,
145077,
145079,
145081,
183802,
183805,
274951,
274952,
274954,
274955,
1232597,
1232600,
1232601,
1232603,
},
["Quest - Kun-Lai Summit - The Ritual - Cleansing Corpse Kill Credit + Phase"] = {
120058,
},
["Trog fressen"] = {
120064,
},
["Furchtsam"] = {
120065,
218958,
},
["Moschuswolke"] = {
120066,
120067,
120068,
},
["Himmlische Kätzchen bändigen"] = {
120072,
},
["Quest - Kun-Lai Summit - Corpse Cleansing Dummy"] = {
120073,
},
["Terrortränen"] = {
120076,
},
["Yaktritt"] = {
120077,
},
["Boss Emote - Emperor 5"] = {
120078,
},
["Yaklasso"] = {
120084,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Despawn Summons"] = {
120085,
},
["Raserei entfachen"] = {
120093,
206725,
},
["Klingen beschwören"] = {
120094,
},
["Verderbter Stoß"] = {
120096,
206727,
},
["Mantishinrichtung"] = {
120104,
},
["Quest - Kun-Lai Summit - Player Summon Quest Staff"] = {
120105,
},
["Adjules Fütterungszeit"] = {
120113,
},
["Horde Intro Scene"] = {
120114,
},
["Quest - Kun-Lai Summit - Force Player Cleanup Sha"] = {
120116,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pools"] = {
120121,
},
["Waffenregal"] = {
120122,
},
["Trank der brutalen Kraft"] = {
120125,
},
["Instabiler Heiltrank"] = {
120126,
},
["Trank der überwältigenden Stärke"] = {
120127,
},
["What's Mined Is Yours: Completion"] = {
120128,
},
["Mantid Marker Blue"] = {
120130,
},
["Mantid Marker Red"] = {
120133,
},
["Mantid Marker Green"] = {
120135,
},
["Armbrust"] = {
120137,
191757,
334920,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pool Visual"] = {
120138,
},
["Armbrüste beschwören"] = {
120139,
},
["Pfeilgeschoss"] = {
120142,
120143,
307335,
332598,
},
["Portal Effect: Dalaran, Ancient"] = {
120144,
228507,
},
["Alter Teleport: Dalaran"] = {
120145,
},
["Altes Portal: Dalaran"] = {
120146,
121848,
221237,
228508,
},
["Wounded Defender Despawn Aura"] = {
120150,
},
["What's Mined Is Yours: Ping Foreman"] = {
120153,
},
["Ku-Mo beschwören"] = {
120154,
122096,
127968,
},
["Wounded Defender Heal Tracker Dummy Aura"] = {
120156,
},
["What's Mined Is Yours: Mann Love"] = {
120158,
},
["Geist ausgeworfen"] = {
120164,
},
["Gezackte Klinge"] = {
120166,
167978,
172657,
181533,
192315,
277073,
298739,
298756,
313673,
365877,
},
["Münze der Segnung"] = {
120171,
120181,
},
["Münze der glücklichen Fügung"] = {
120172,
120182,
},
["Münze des Glücksfalls"] = {
120173,
120183,
},
["Münze des Glücks"] = {
120174,
120184,
},
["Glückbringende Münze"] = {
120175,
120185,
},
["Mal des Lehrensuchers"] = {
120176,
120186,
},
["Emblem des Lehrensuchers"] = {
120177,
120187,
},
["Siegel des Lehrensuchers"] = {
120178,
120188,
},
["Medaillon des Lehrensuchers"] = {
120179,
120189,
},
["Insigne des Lehrensuchers"] = {
120180,
120190,
},
["Drachenkanone"] = {
120205,
120232,
120706,
120707,
125644,
125646,
},
["Affenstark"] = {
120210,
120213,
121513,
289050,
},
["Todesmacht"] = {
120215,
120783,
},
["Pure Light Visual"] = {
120216,
},
["Odem des Hasses"] = {
120222,
120223,
120929,
},
["Track Switch Visual (Opened)"] = {
120228,
},
["Track Switch Visual (Closed)"] = {
120229,
},
["Spawn Fodder 01"] = {
120230,
120231,
},
["Spawn Fodder 02"] = {
120233,
120234,
},
["Spawn Fodder 03"] = {
120239,
120240,
},
["Spawn Fodder 04"] = {
120241,
120242,
},
["General Trigger - 30 - Self"] = {
120253,
},
["Mal des Bergsteigers"] = {
120254,
120259,
},
["Medaille des Bergsteigers"] = {
120255,
120260,
},
["Emblem des Bergsteigers"] = {
120256,
120261,
},
["Insigne des Bergsteigers"] = {
120257,
120262,
},
["Abzeichen des Bergsteigers"] = {
120258,
120263,
},
["Flammen des Eroberers"] = {
120266,
},
["Ätzender Teer"] = {
120269,
120778,
128359,
},
["Verlangsamt"] = {
120270,
128358,
136878,
204195,
206826,
212600,
239448,
255304,
288560,
456594,
},
["Dragon Cannon AICast"] = {
120276,
},
["Jeweled Macaw Aura"] = {
120279,
},
["Jeweled Macaw Aggro"] = {
120280,
},
["Ping Jeweled Macaw"] = {
120281,
},
["Summon Sik'thik Limb"] = {
120282,
},
["Lichttransfer"] = {
120285,
},
["Cosmetic Fighting"] = {
120286,
120287,
},
["Schreckensweite"] = {
120289,
},
["Pearlfin Completion"] = {
120290,
},
["Flag Fireworks"] = {
120291,
120294,
120295,
},
["Welle schicken"] = {
120293,
},
["Staubexplosion"] = {
120296,
165427,
283759,
298776,
327169,
393856,
440704,
},
["Spawn Fodder Master"] = {
120297,
120307,
},
["Saat des Hasses"] = {
120298,
},
["Voodoo Dolls in 5"] = {
120299,
},
["Geist binden"] = {
120300,
122024,
122025,
124822,
211967,
228394,
228395,
228470,
255589,
375751,
1263634,
},
["Entsetzlicher Ruf"] = {
120304,
120310,
},
["Quest - Kun-Lai Summit - Defense of Shado-Pan Completion Ping (NLC)"] = {
120311,
},
["Test Amber State"] = {
120313,
},
["Voodoo Dolls Recast"] = {
120323,
},
["Mal des Imperators"] = {
120325,
120329,
120330,
120331,
},
["Quest - Arrow Visual"] = {
120326,
},
["Save Cliffhanger 1"] = {
120327,
},
["Save Cliffhanger 2"] = {
120328,
},
["Stormwind Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120346,
},
["Trigger Fire Trap"] = {
120349,
},
["Varian beschwören"] = {
120352,
135297,
},
["Alliance Ship Periodic"] = {
120356,
},
["Voodoo Doll Manager"] = {
120357,
},
["Sperrfeuer"] = {
120360,
120361,
150881,
150884,
160681,
160683,
160684,
160685,
161220,
173273,
173300,
185281,
185282,
185284,
186274,
188822,
216149,
216150,
216151,
218947,
218959,
229701,
264953,
264984,
285053,
285054,
312467,
312468,
312473,
350108,
358306,
358308,
358312,
358317,
358318,
363350,
363351,
459796,
1258489,
1258495,
1258499,
1260642,
1260643,
1260648,
1260701,
1290573,
1299830,
},
["Quest - Kun-Lai Summit - Light Incense Kill Credit"] = {
120362,
},
["Reines Licht"] = {
120363,
120366,
442960,
442961,
454653,
},
["Rückstoßfalle"] = {
120365,
137744,
149489,
},
["Das nehme ich!"] = {
120368,
},
["Trigger Zuni Whisper"] = {
120370,
},
["Säulenfeger"] = {
120372,
},
["Wilde Magien"] = {
120373,
},
["Mod Scale 105-110%"] = {
120374,
123169,
},
["Mod Scale 115-120%"] = {
120375,
123168,
},
["Trigger Guards to Jump"] = {
120376,
},
["Geistangriff"] = {
120377,
},
["Mod Scale 95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
},
["Säulenschlag"] = {
120383,
},
["Nagma untertauchen"] = {
120384,
},
["Set Spawn Location"] = {
120385,
},
["Reverse General Trigger 1"] = {
120386,
253614,
258014,
},
["Trigger Guards to Jump 1"] = {
120387,
},
["Sucht das Licht"] = {
120388,
120392,
120441,
129122,
},
["Trigger Guard 3"] = {
120393,
},
["Ewige Finsternis"] = {
120394,
120406,
201153,
201172,
227179,
307048,
307533,
307540,
307547,
307808,
307809,
428266,
428267,
428276,
428283,
},
["Grüne Drachenschildkröte"] = {
120395,
},
["Trigger Guard 4"] = {
120396,
},
["Dread Spawn Visual"] = {
120397,
},
["Sha-besessen"] = {
120398,
},
["Barrel Holder"] = {
120399,
},
["Sprite Holding Volatile Orb, Both Hands Holding"] = {
120401,
},
["Trägt atzenden Teer"] = {
120402,
123032,
},
["Barrel Ride Vehicle, Ready"] = {
120403,
},
["Fass greifen"] = {
120405,
},
["Volle Energie"] = {
120409,
},
["Sprite Holding Volatile Orb"] = {
120412,
},
["Fass vorbereiten"] = {
120413,
},
["Flüchtige Kugel werfen"] = {
120416,
120429,
120430,
120495,
128184,
128219,
128225,
},
["Reverse General Trigger 3"] = {
120417,
},
["Varian's Phase/Invis Aura"] = {
120418,
},
["Interact Transition"] = {
120419,
},
["Shado-Pan-Schwert werfen"] = {
120431,
120432,
},
["Schattenschinden"] = {
120435,
},
["Sha-Stachel"] = {
120438,
131031,
131032,
},
["Verheerung löschen"] = {
120439,
},
["Mogusprung"] = {
120443,
120444,
},
["Fass leeren"] = {
120447,
120448,
120462,
120474,
},
["Trockengelaufen"] = {
120450,
},
["Looney Toons Smoke Combat"] = {
120452,
},
["Schreckensbrut beschwören"] = {
120453,
132018,
},
["Challenge Mode Start - Channel"] = {
120454,
},
["Zero Energy"] = {
120470,
},
["Drain Barrel (Base)"] = {
120473,
},
["Shado-Pan Sword Flavor Aura"] = {
120486,
},
["Schwerterwirbel"] = {
120487,
120489,
},
["Wutanfallstritt"] = {
120488,
},
["Sword Whirl Allowed Aura"] = {
120490,
},
["Taxi: Serpent's Spine to East Temple"] = {
120491,
},
["Letzte Riten durchführen"] = {
120492,
1225869,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals"] = {
120493,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals pt. 2"] = {
120494,
},
["Quest - Kun-Lai Summit - Liu of the Thousand Blows Kill Credit"] = {
120496,
},
["Quest - Kun-Lai Summit - Summon Liu Spirit"] = {
120497,
},
["Quest - Kun-Lai Summit - Force Player to Summon Liu Spirit"] = {
120498,
},
["Schockwellenziel auswählen"] = {
120499,
},
["Räubermushan beschwören"] = {
120500,
},
["Shado-Pan-Schwert fallenlassen"] = {
120503,
120504,
},
["Das Fass treten"] = {
120505,
122419,
},
["Quest - Kun-Lai Summit - To The Wall! Flight Path"] = {
120506,
},
["Saphirjunges"] = {
120507,
131898,
},
["Reinigung"] = {
120509,
138237,
300963,
300990,
303838,
350468,
},
["Forcecast Drain Barrel"] = {
120511,
120513,
},
["Strahlenkranz"] = {
120517,
120644,
120692,
120696,
157762,
157795,
161172,
390964,
390971,
449840,
453094,
},
["Large Blue Aura"] = {
120518,
},
["Quest - Kun-Lai Summit - Shado-Master Zhiyao Kill Credit"] = {
120535,
},
["Quest - Kun-Lai Summit - Summon Zhiyao Spirit"] = {
120536,
},
["Quest - Kun-Lai Summit - Force Player to Summon Zhiyao Spirit"] = {
120537,
},
["Bombenauslöser"] = {
120538,
},
["Haut sie von der Mauer!"] = {
120546,
},
["Verteidiger des Tors"] = {
120547,
},
["Valley of Power Scenario: Skybox Effect"] = {
120549,
},
["Rising Serpent Fist Effect"] = {
120550,
},
["Der bescheidene Grummel"] = {
120557,
},
["Bombardierungsschutz"] = {
120561,
},
["Transform to Grummle Effect"] = {
120565,
},
["In einen Grummel verwandeln"] = {
120566,
},
["Varian Gets Punched Scene"] = {
120568,
},
["Zitronengetränkte Bandage"] = {
120573,
},
["Lorewalker Story Actor"] = {
120576,
},
["Storytime: The Humble Grummle"] = {
120580,
},
["Glyphe 'Jindujun'"] = {
120581,
124433,
124466,
},
["Forcecast The Humble Grummle"] = {
120582,
},
["Sap Spray"] = {
120586,
},
["Elementarschlagüberladung"] = {
120588,
429697,
},
["Geschichtenzeit"] = {
120589,
433172,
441492,
441793,
451240,
1298009,
1301003,
},
["Resin Weave Cosmetic"] = {
120596,
},
["Posieren"] = {
120613,
120650,
120651,
1289473,
},
["Quest - Kun-Lai Summit - Shiya Boldblade Kill Credit"] = {
120622,
},
["Quest - Kun-Lai Summit - Summon Shiya Spirit"] = {
120623,
},
["Quest - Kun-Lai Summit - Force Player to Summon Shiya Spirit"] = {
120625,
},
["Schreckensspinnermauerkriecher beschwören"] = {
120627,
},
["Furchterfülltes Kauern"] = {
120629,
132608,
},
["Waterspout and Huddle Timing"] = {
120638,
},
["Bronze"] = {
120661,
415564,
443452,
443453,
443520,
1229352,
1229353,
1229354,
1254431,
},
["Stein"] = {
120663,
138155,
141067,
141070,
168975,
173540,
173584,
190832,
267336,
267377,
279973,
279976,
338290,
338292,
338299,
338314,
338316,
340062,
344974,
381720,
381843,
386121,
386122,
},
["Nackt und ängstlich"] = {
120669,
131852,
131853,
},
["Unerbittlicher Stoß"] = {
120672,
},
["Horde Intro Cannonfire"] = {
120673,
},
["Summon Soul Severer Orb"] = {
120674,
},
["Soul Severer Cosmetic Spell"] = {
120677,
131692,
},
["Alphatier"] = {
120679,
120694,
121118,
122802,
122804,
122806,
122807,
122809,
122811,
126213,
126214,
126215,
126216,
132764,
138574,
138580,
139226,
139227,
149365,
170357,
170358,
170359,
170360,
170361,
170362,
170363,
170364,
191184,
204397,
204409,
204410,
204411,
204412,
204413,
204415,
204416,
204417,
204418,
204419,
204420,
204422,
204423,
204424,
204425,
204426,
204427,
204428,
204429,
204430,
204431,
204432,
204433,
204434,
204480,
204494,
204507,
204512,
204514,
204516,
204518,
204520,
204521,
204522,
204523,
204524,
204525,
204526,
204527,
204528,
204530,
204532,
204533,
204534,
204546,
204548,
204550,
204552,
204554,
204555,
204556,
204557,
204558,
204560,
204561,
204565,
204568,
204569,
204571,
204572,
204583,
204584,
204585,
204614,
204619,
204621,
204622,
204623,
204627,
204629,
204630,
204632,
204633,
204636,
212381,
212382,
212386,
212388,
212389,
212396,
212397,
215778,
219199,
224573,
224574,
224575,
224576,
224577,
224578,
255283,
281036,
290138,
290139,
290140,
290141,
290142,
290143,
290144,
290145,
290146,
290148,
304051,
306229,
306230,
347914,
347915,
347916,
347917,
347918,
347919,
347920,
347921,
459556,
459562,
459566,
459569,
459884,
1283814,
1283816,
1283817,
1283818,
1306960,
1308188,
},
["Ghost Essence"] = {
120681,
120764,
120805,
120808,
120943,
121109,
121131,
121132,
},
["Horde Intro Cannonfire HITS"] = {
120682,
},
["Crocolisk Sleep"] = {
120683,
},
["Shoot Me Aura"] = {
120685,
},
["Shadow Explosion, Cosmetic"] = {
120686,
},
["Explosive Mixtur werfen"] = {
120688,
},
["Shadow Explosion, Cosmetic (CREATURE)"] = {
120689,
},
["Zouchin Village - Zandalari Attack"] = {
120690,
},
["Zornesfeuer"] = {
120698,
},
["Knockback, Area 150"] = {
120702,
},
["Transformation Smoke Visual"] = {
120704,
},
["Horde Intro Alliance Cannonfire"] = {
120705,
},
["Seelenrückkehr"] = {
120715,
364263,
},
["Revitalisierter Geist"] = {
120717,
},
["Reverse Cast Ride (Allow Aura While Dead)"] = {
120718,
},
["Cosmetic - Eat Raw Meat"] = {
120719,
129363,
},
["Lorewalker Stage Effect - Light Beam: Feralas Blue"] = {
120720,
},
["Dreadspinner Ping"] = {
120737,
},
["Bums"] = {
120738,
133160,
},
["Summon Yak - Neverrest Cart - 1"] = {
120739,
},
["Summon Yak - Neverrest Cart - 2"] = {
120740,
},
["Summon Ji-Lu's Cart -> Vehicle"] = {
120741,
},
["Zornwolke"] = {
120743,
120824,
142432,
},
["Hate Periodic (DNT)"] = {
120744,
},
["Mantid Army"] = {
120745,
123463,
},
["Orgrimmar Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120750,
},
["Drachengewehr der Shado-Pan"] = {
120751,
120754,
120876,
120964,
129115,
129116,
},
["Glevenwurf"] = {
120755,
120756,
120761,
121414,
135559,
135582,
136062,
196916,
213831,
273608,
273771,
275316,
275317,
289895,
289896,
424234,
1295035,
1295048,
1295060,
1309913,
},
["Wilder Kämpfer"] = {
120757,
340609,
340613,
},
["Zunehmendes Tempo"] = {
120758,
},
["Quest - Kun-Lai Summit - Taxi Path Off Wall"] = {
120762,
},
["Quest - Kun-Lai Summit - Summon Lao-Chen for Transition off Wall"] = {
120763,
},
["Verstärkung"] = {
120765,
120803,
120804,
120806,
146051,
179934,
205786,
209033,
213340,
213341,
223052,
242992,
242993,
307231,
354328,
413420,
},
["Bernzauberformel"] = {
120766,
120814,
},
["Nadeln"] = {
120769,
120770,
244829,
244830,
340666,
340668,
},
["Launch Quest - The Lorewalkers"] = {
120771,
},
["Caustic Tar Clear Boss Buff"] = {
120772,
},
["Kleiner Schuft"] = {
120776,
120777,
},
["Flamme kanalisieren"] = {
120784,
},
["Kaskade"] = {
120786,
120840,
121135,
121146,
121148,
127628,
127630,
127631,
127632,
260883,
260884,
260885,
260886,
277190,
277191,
277192,
277197,
},
["Nope: Dragon Gun Area Flames"] = {
120796,
},
["Qualen erzeugen"] = {
120810,
},
["Quest - Kun-Lai Summit - Keg Bomb Movement Tracker"] = {
120812,
},
["Unerbittlich"] = {
120817,
196029,
221419,
240956,
316877,
326597,
336128,
369564,
370086,
372600,
372717,
372775,
372778,
386332,
391755,
393895,
1248169,
1249646,
1265385,
1265386,
1265387,
1298870,
},
["Große rote Drachenschildkröte"] = {
120822,
},
["Immunität fixieren"] = {
120832,
318060,
},
["Blauen Glücksfaden beschwören"] = {
120833,
},
["Total zerbombt"] = {
120841,
},
["Fass entzünden"] = {
120842,
},
["Fassdetonation"] = {
120843,
},
["Absinthzauberformel"] = {
120848,
120849,
},
["Zauberformel des Geräuschs"] = {
120850,
120851,
120883,
120884,
},
["Windzauberformel"] = {
120852,
120853,
},
["Pandaren Arrows 01 Stack"] = {
120856,
},
["Quest - Kun-Lai - Move Player Back to Start Point"] = {
120857,
},
["Eisbluts Rückstoß"] = {
120859,
},
["Frozengore's Knockback Aura"] = {
120860,
},
["Replace Stand with Dance"] = {
120861,
},
["Replace Stand with Cheer"] = {
120862,
},
["Replace Stand with Rude"] = {
120863,
},
["Replace Stand with Shout"] = {
120864,
},
["Replace Stand with Laugh"] = {
120866,
},
["Replace Stand with Applaud"] = {
120867,
},
["Nope: Pop Sound"] = {
120874,
},
["Nope: Dragon Gun Area Flames Hatchling"] = {
120889,
},
["Ping Aura"] = {
120915,
121256,
133481,
144354,
},
["Spawn Invisibility, 5 sec"] = {
120918,
},
["Spawn Invisibility, 8 sec"] = {
120919,
},
["Spawn Invisibility, 10 sec"] = {
120920,
},
["Spawn Invisibility, 2 sec"] = {
120921,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lao-Chen (Start)"] = {
120922,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Ban"] = {
120923,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Suna"] = {
120924,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lin"] = {
120925,
},
["Saurok MountSelf Anim"] = {
120927,
},
["Geschnitten!"] = {
120928,
},
["Quest - Generic Quest Ping"] = {
120931,
},
["Explodierender Hass"] = {
120932,
},
["Quest - Kun-Lai Summit - Summon Barrel Bunny"] = {
120933,
},
["Quest - Kun-Lai Summit - Force Creator to Summon Barrel Bunny"] = {
120934,
},
["Schwarzseher!"] = {
120936,
},
["Quest - Kun-Lai Summit - Launch Yaungol Oil Barrel"] = {
120937,
},
["Residue Aura"] = {
120940,
},
["Bodenplatte"] = {
120941,
},
["Sha"] = {
120944,
148071,
},
["Muh-Saft"] = {
120945,
},
["Harzpanzer"] = {
120946,
120955,
121095,
},
["Cho Cho, los, los!"] = {
120947,
},
["Rutschige Falle"] = {
120950,
},
["Steinfalle"] = {
120951,
},
["Quest - Generic Quest Ping 2"] = {
120952,
},
["Falling Down: Lann's Web"] = {
120953,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup"] = {
120956,
},
["Quest - Kun-Lai Summit - Force Demon Creator Cleanup"] = {
120957,
},
["Makeshift Pandaren Grenade"] = {
120963,
},
["Rauchbombe des Osttempels"] = {
120967,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup 2"] = {
120973,
},
["Detect Player"] = {
120979,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Camera"] = {
120988,
},
["Quest - Kun-Lai Summit - Board Camera"] = {
120991,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Camera Vehicle"] = {
120992,
},
["Quest - Kun-Lai Summit - Camera Channel Beam"] = {
120999,
},
["Remove 85% Flag on Mantid"] = {
121001,
},
["Periodic Aura, Remove 85% Flag on Mantid"] = {
121002,
},
["Tobenden Yeti beschwören"] = {
121003,
},
["Trigger Rampaging Yeti"] = {
121005,
},
["Fassbombe treten"] = {
121009,
},
["Luftventil"] = {
121029,
},
["Manaadaption"] = {
121039,
},
["Überwältigende Wut"] = {
121073,
307673,
374037,
382767,
},
["Clear Ghost Essence"] = {
121088,
},
["Quest - Generic Quest Ping 3"] = {
121096,
},
["Feuert mich ab"] = {
121098,
},
["Köpfendes Fegen"] = {
121100,
},
["Quest - Kun-Lai Summit - Launch Finish This!"] = {
121108,
},
["Challenge Mode - 3 Second Warning"] = {
121110,
},
["Harzweben"] = {
121114,
},
["In Harz eingeschlossen"] = {
121116,
121448,
},
["Hellscream's Gift: Teleport Out Blackout"] = {
121123,
},
["Benachrichtigung: Berührung des Todes"] = {
121125,
1221044,
},
["Benachrichtigungstreiber: Berührung des Todes"] = {
121128,
},
["Set Focus"] = {
121136,
},
["Shoot Focus"] = {
121137,
},
["Force Summon Garrosh"] = {
121139,
},
["Quest - Kun-Lai Summit - Summon Suna for Transition"] = {
121140,
},
["Quest - Kun-Lai Summit - Summon Ban for Ride"] = {
121142,
},
["Quest - Kun-Lai Summit - Board Balloon"] = {
121143,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon"] = {
121144,
},
["Quest - Kun-Lai Summit - Summon Baloon for Ride"] = {
121145,
},
["Quest - Kun-Lai Summit - Board Balloon Seat 3"] = {
121149,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon Seat 3"] = {
121150,
},
["Quest - Kun-Lai Summit - End Baloon Ride"] = {
121151,
},
["Challenge Mode - 2 Second Warning"] = {
121155,
},
["Challenge Mode - 1 Second Warning"] = {
121156,
},
["Challenge Mode - 0 Second GO"] = {
121157,
},
["Challenge Mode - Completed Emote"] = {
121158,
},
["Challenge Mode - Difficulty Aura"] = {
121159,
},
["Despawn"] = {
121169,
150822,
272919,
284807,
286159,
},
["Schild schleudern"] = {
121173,
},
["Ausbrechende Flamme"] = {
121174,
},
["Gu'jaw beschwören"] = {
121178,
},
["Gor'jaw beschwören"] = {
121179,
},
["Nachsinnen"] = {
121183,
342175,
},
["Quest - Kun-Lai Summit - Summon Ban Guardian"] = {
121187,
},
["Summon Spawn of Gu'jaw"] = {
121191,
},
["Große Inschrift des Tigerzahns"] = {
121192,
126997,
},
["Große Inschrift der Tigerklaue"] = {
121193,
126996,
},
["Große Inschrift des Ochsenhorns"] = {
121194,
126994,
},
["Große Inschrift der Kranichschwinge"] = {
121195,
126995,
},
["Paragon 5"] = {
121198,
},
["Quest - Kun-Lai Summit - Ban Summons Cleanup"] = {
121199,
},
["Tägt einen Heuballen"] = {
121202,
121204,
121206,
121207,
121208,
121209,
},
["Gor'jaw Arrival"] = {
121203,
},
["Quest - Kun-Lai Summit - Summon Ban for Monastery"] = {
121205,
},
["Tägt einen Picknickkorb"] = {
121210,
121211,
121212,
121213,
121214,
121215,
},
["Tägt einen Getreidekorb"] = {
121216,
121218,
121222,
121225,
121226,
121227,
},
["Yellow Ball Aura"] = {
121217,
},
["Purple Ball Aura"] = {
121219,
},
["Green Ball Aura"] = {
121220,
},
["Orange Ball Aura"] = {
121221,
},
["Geringer Geistblitz"] = {
121229,
},
["Hawkmaster with Hawk Aura"] = {
121240,
},
["Into the Mists Scene"] = {
121243,
},
["Geist des Zorns"] = {
121244,
155636,
},
["Wachsende Wut"] = {
121246,
333069,
342728,
},
["Into the Mists MASTER"] = {
121248,
},
["Gepikt!"] = {
121249,
},
["Fasshieb"] = {
121253,
121255,
123063,
128847,
131124,
165148,
172780,
202482,
202484,
209152,
242686,
317495,
330911,
432228,
432229,
},
["Quest - Kun-Lai Summit - Yaungol Oil Effect"] = {
121258,
},
["Heuballen werfen"] = {
121264,
},
["Picknickkorb werfen"] = {
121266,
},
["Getreidekorb werfen"] = {
121269,
},
["Niuzaokraftprotz beschwören"] = {
121270,
},
["Spawn Mantid Fliers Aura"] = {
121276,
},
["Quest - Kun-Lai Summit - Ban Quest Ping"] = {
121277,
},
["Kräftige Schläge"] = {
121283,
},
["Grummle Floot"] = {
121294,
},
["Nurongs Kanonenschuss"] = {
121298,
121299,
},
["Mogu Spectre Visual"] = {
121303,
},
["Summon Personal Nurong's Gun Vehicle"] = {
121307,
},
["Nurong's Gun Vehicle Visual Aura"] = {
121321,
},
["Zouchin Village (Cloudy/Light Rain)"] = {
121323,
},
["Formbares Harz"] = {
121421,
121422,
},
["Ätzendes Pech"] = {
121440,
121441,
121442,
121443,
126336,
},
["Furioser Schlag"] = {
121445,
},
["Schnelltrocknendes Harz"] = {
121447,
122063,
},
["Schattenklinge (Schildhand)"] = {
121474,
},
["Segen des Wassersprechers"] = {
121483,
216528,
},
["Bramm sie!"] = {
121484,
},
["Stimmgabel der Klaxxi"] = {
121490,
121527,
122779,
122796,
126372,
126377,
},
["Resonierender Puls"] = {
121491,
121492,
121503,
121515,
121516,
121530,
121531,
121539,
121540,
128460,
128461,
},
["Resonating Pulse Despawn"] = {
121493,
},
["ScaryCam"] = {
121529,
},
["Angst vor der Dunkelheit"] = {
121532,
296800,
441390,
441633,
},
["Bernauswurf"] = {
121533,
123472,
},
["Ping Random Unburrow Bunny"] = {
121534,
},
["Dunkeleisenscharfschützengewehr"] = {
121535,
},
["Engelsfeder"] = {
121536,
121557,
158624,
},
["See Quest Invis 05 (Paragon 1)"] = {
121537,
},
["Self Submerge Trigger"] = {
121538,
},
["Summon Fei Li"] = {
121542,
},
["Into the Mists TELEPORT TIMER"] = {
121543,
},
["Into the Mists MASTER 02"] = {
121544,
},
["Into the Mists Scene - JF"] = {
121545,
},
["Jade Forest - Unlearned Flight to Cliffside 01"] = {
121553,
},
["Jade Forest - Unlearned Flight to Cliffside 02"] = {
121554,
},
["Jade Forest - Unlearned Flight to Cliffside 03"] = {
121555,
},
["Jade Forest - Unlearned Flight to Cliffside 04"] = {
121556,
},
["Replace Stand with No"] = {
121568,
},
["Replace Stand with Cry"] = {
121569,
},
["Replace Stand with Ready 1H"] = {
121571,
},
["Portal Effect: Wreck of the Sky Shark"] = {
121574,
121606,
},
["Kanonensperrfeuer"] = {
121577,
121600,
121605,
121607,
121608,
121609,
121610,
121611,
121613,
127529,
127530,
127531,
156128,
156129,
168129,
168148,
168384,
168385,
168390,
168511,
168514,
168515,
168537,
168539,
168540,
168541,
168552,
168820,
168822,
168927,
168929,
169079,
172593,
172594,
172596,
172597,
173470,
173477,
173479,
175118,
175119,
175144,
175145,
176126,
176127,
176128,
176129,
176131,
256369,
256371,
256372,
257304,
257305,
257309,
257310,
257453,
257540,
257583,
257585,
257753,
257962,
257963,
257964,
257965,
258850,
259301,
260283,
260341,
260343,
260956,
274421,
274488,
274490,
275883,
280673,
280674,
280676,
280677,
280678,
280679,
281591,
281926,
282363,
282377,
282378,
284820,
286290,
347370,
433047,
1312590,
1312593,
1312594,
},
["Böswilligkeit"] = {
121580,
154439,
154440,
154442,
154922,
226447,
342377,
350427,
350469,
355151,
355166,
356521,
356523,
430014,
442708,
442726,
443371,
446285,
474724,
},
["Wutblitz"] = {
121596,
357135,
},
["Saftfliegenbiss"] = {
121602,
},
["Create Archery Target"] = {
121618,
},
["Galleon Anim Replacement Set"] = {
121619,
},
["Der Biss in den Saurokapfel"] = {
121626,
},
["Forcecast Between a Saurok and a Hard Place"] = {
121627,
},
["Riot Shield Throw Away"] = {
121628,
121629,
},
["The Klaxxi Council: Begin Taxi"] = {
121637,
},
["Storytime: Between a Saurok and a Hard Place"] = {
121643,
124938,
},
["Forcecast Riot Shield Throw Away"] = {
121649,
},
["Drop All Remaining Archery Targets"] = {
121654,
},
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
121724,
},
["Grunt Aura - Ranged"] = {
121662,
},
["Taran Zhu beschwören"] = {
121676,
122468,
125252,
129611,
130890,
130891,
130963,
131735,
131758,
141571,
208411,
},
["Cosmetic - Small Dust (Thunder King Tablet)"] = {
121684,
},
["Söckchen"] = {
121717,
},
["Mount/Morph World Impact Only"] = {
121720,
},
["Grunt Aura - Periodically Check for Players"] = {
121746,
},
["Grunt Aura - Periodic Check for Players"] = {
121748,
},
["Grunt Aura - Player Jump Charge"] = {
121752,
},
["To Bridge Earth and Sky: Cancel Aura"] = {
121766,
},
["Schicksal der Kor'thik"] = {
121774,
121782,
121784,
},
["Ring Worm Intro Teleport"] = {
121776,
},
["Start Ring Worm Intro Camera"] = {
121780,
},
["Ring Worm Intro Camrea Teleport Timer"] = {
121781,
},
["Ring Worm Intro Guardian Ping and Phase Update"] = {
121785,
},
["Ring Worm Quest Start Guardian Ping"] = {
121786,
},
["Shado-Pan Rope"] = {
121798,
130559,
},
["Schicksal der Sra'thik"] = {
121802,
121803,
121804,
},
["'Werbt einen Freund'-Reittier III"] = {
121805,
},
["Schicksal der Zar'thik"] = {
121807,
121809,
121812,
},
["Kämpferische Weisheit"] = {
121817,
129914,
453327,
453328,
453334,
},
["Obsidiannachtschwinge"] = {
121820,
},
["Shado-Pan Rope Aura"] = {
121831,
},
["Resonanzkristall der Klaxxi sockeln"] = {
121833,
},
["Saphirpanther"] = {
121836,
121842,
},
["Jadepanther"] = {
121837,
121844,
},
["Rubinpanther"] = {
121838,
121841,
},
["Sonnensteinpanther"] = {
121839,
121843,
},
["Fass aufheben"] = {
121863,
},
["Becher aufheben"] = {
121864,
},
["Uuken werd' ich dich!"] = {
121865,
127657,
127659,
},
["Pulverfass beschwören"] = {
121868,
},
["Spawn Unga Totem Corpse"] = {
121869,
},
["Pulverfass werfen"] = {
121870,
206200,
348499,
348500,
348705,
},
["Spaltbeilwurf"] = {
121871,
121872,
121888,
},
["Powder Keg Target State"] = {
121873,
},
["Berngefängnis"] = {
121874,
121876,
121881,
121885,
127266,
129078,
278818,
279558,
417736,
417759,
417778,
417786,
},
["Ihr wurdet geuukt!"] = {
121875,
},
["Hook Landing Effect"] = {
121877,
},
["Ungadschungelbräu eingesammelt"] = {
121878,
130268,
},
["BA-BAM!"] = {
121879,
121918,
},
["Zerschmettert werden"] = {
121883,
},
["Chaosherz"] = {
121884,
},
["Ungadschungelbräu in Kessel werfen"] = {
121886,
},
["Eye Trigger Ping"] = {
121887,
},
["Powder Keg Targeting"] = {
121889,
},
["Augen liegen auf Euch"] = {
121890,
},
["Zerbrochene Flasche werfen"] = {
121891,
},
["Bekommt Skorbut!"] = {
121893,
},
["Lori beschwören"] = {
121894,
},
["Skorbut-Orange beschwören"] = {
121895,
},
["Vögel beschwören"] = {
121899,
271980,
},
["Summon Scurvy Orange (Player)"] = {
121901,
},
["Cancel Throw Cleaver"] = {
121904,
},
["Orangengriff"] = {
121905,
},
["Becher eingesammelt"] = {
121906,
},
["Fass eingesammelt"] = {
121907,
131760,
},
["Orange essen"] = {
121909,
},
["Skorbut"] = {
121910,
121914,
141962,
},
["Die Vögel rufen"] = {
121911,
},
["Vitamin C"] = {
121913,
141517,
142132,
},
["Schädeltritt"] = {
121915,
137707,
},
["Spukverwandlung"] = {
121916,
127534,
},
["Unga Jungle Brew Keg Scaling Aura"] = {
121917,
},
["Summon Zipline"] = {
121919,
121944,
121952,
121956,
},
["Glyphe 'Horn des Winters'"] = {
121920,
},
["Banane essen"] = {
121921,
121925,
393938,
1216998,
1217000,
},
["Break Amber: Initiate"] = {
121922,
132572,
},
["Respond to Orange Throw"] = {
121923,
},
["Respond to Orange Pickup"] = {
121924,
},
["Unga Brew Keg Scaling Aura Cover"] = {
121926,
},
["Force Player to Ping Throw"] = {
121927,
},
["Force Player to Ping Pickup"] = {
121928,
},
["Kapitän Uuk betäuben"] = {
121929,
},
["Fixate on Orange Carrier"] = {
121930,
},
["Cannon State"] = {
121932,
},
["Babam Keg Aura"] = {
121933,
},
["Ungadschungelbräu"] = {
121934,
},
["Affeninseltotem"] = {
121936,
},
["Blick des verärgerten Affen"] = {
121937,
},
["Bräu fallenlassen"] = {
121938,
122131,
123538,
130262,
217067,
1236302,
},
["Bräu beschwören"] = {
121939,
130263,
},
["Orange stehlen"] = {
121940,
},
["Bos Erfrischung"] = {
121941,
},
["Boss Keg Collected"] = {
121942,
},
["Unga Brew Progress Bar"] = {
121943,
},
["Send Event Cauldron Event Completion"] = {
121945,
},
["Babam Powder Kegs Aura"] = {
121946,
},
["Ein Apfel am Tag..."] = {
121947,
},
["Welle des stürmenden Ochsen"] = {
121948,
},
["Parasitäres Wachstum"] = {
121949,
122359,
123227,
123265,
123278,
123279,
123280,
123409,
123410,
123411,
123412,
123413,
123414,
123415,
124366,
124367,
124374,
124376,
168885,
},
["Frustration"] = {
121950,
1280821,
},
["Braumeister Bos Heilung"] = {
121953,
},
["Ba-Bam-Rakete"] = {
121954,
121958,
},
["Brewmaster Bo's Healing Aura"] = {
121955,
},
["Chihozen Binono - Costume"] = {
121959,
},
["Faustspalter"] = {
121960,
},
["Wirbelwind-Raketenbeschuss"] = {
121962,
},
["Verschüttetes Ungabräu in Kessel werfen"] = {
121963,
},
["Spawn Pool of Bad Brew"] = {
121964,
},
["Dschungelbomber"] = {
121965,
},
["Summon Spilled Brew"] = {
121969,
123204,
},
["Throw Keg Explosion"] = {
121972,
},
["Skorbut heilen"] = {
121973,
},
["Bräu verschütten"] = {
121974,
},
["Fassbrechen"] = {
121975,
},
["Chihozen Binono Keg Aura"] = {
121976,
},
["Despawn Orange"] = {
121977,
},
["Ausgewachsener Skorbut!"] = {
121978,
},
["Tropensturm"] = {
121979,
121983,
121985,
},
["Remove Grab Aura"] = {
121980,
},
["Instabiler Schlag"] = {
121981,
121982,
121984,
424077,
424195,
},
["Waffe - Magische Waffe"] = {
121988,
},
["Magic Weapon (DND)"] = {
121992,
},
["Bernskalpell"] = {
121994,
121995,
},
["Geschmolzener Bern"] = {
122004,
122005,
},
["Enchantment Passive Test"] = {
122008,
},
["Flammenden Krug werfen"] = {
122010,
122022,
},
["Mantid Wave Controller"] = {
122019,
},
["The Klaxxi Council: Taxi Broadcasts"] = {
122020,
},
["Haustiere aufspüren"] = {
122026,
1244920,
1244922,
},
["Set Alternate Power to 0"] = {
122040,
},
["Hozen Pirate Ship Sail"] = {
122060,
},
["Ätzendes Harz"] = {
122064,
122123,
128425,
128427,
128428,
129005,
},
["Brudergriff"] = {
122068,
},
["The Klaxxi Council: Kill Credit"] = {
122070,
},
["Gesundheit kopieren"] = {
122074,
},
["Proc on Any Harmful Hit"] = {
122077,
},
["Todesangst"] = {
122078,
296810,
},
["Bombenläufer"] = {
122079,
},
["Strandbombe"] = {
122080,
},
["The Klaxxi Council: Trigger Set 01"] = {
122084,
},
["The Klaxxi Council: Trigger Kil'ruk 01"] = {
122085,
},
["Strandbombe Kabumm"] = {
122087,
},
["Escort In Progress"] = {
122088,
122089,
},
["Fiery Aura LARGE"] = {
122091,
},
["Bambusion"] = {
122099,
},
["Kanonenleuchtfeuer"] = {
122101,
},
["Cannon Impact"] = {
122103,
125456,
},
["Batu beschwören"] = {
122104,
},
["Erwählter der Elune"] = {
122114,
},
["Angst vorm Alleinsein"] = {
122119,
},
["Höhenangst"] = {
122120,
1301304,
1301323,
1301325,
1301327,
1301329,
1302835,
1313538,
1321888,
1329772,
},
["Sehr böses Yak"] = {
122124,
},
["Ätzende Harzpfütze"] = {
122125,
},
["Throw Keg Visual"] = {
122129,
},
["Schlange befreien"] = {
122132,
},
["Holzhülle"] = {
122134,
},
["Summon Ghosts from Urns - Summons"] = {
122137,
},
["Ungawegelagerer beschwören"] = {
122148,
},
["Geschwindigkeitsverbesserung"] = {
122149,
},
["Unterstützung der Rikkitun"] = {
122153,
},
["Kil'ruk-Irreführung"] = {
122156,
},
["Stahlklauen"] = {
122157,
},
["Todesengel"] = {
122158,
123075,
131767,
141859,
148652,
166062,
387223,
387235,
408376,
},
["Pandarenbräurucksack"] = {
122159,
},
["Bombe los!"] = {
122160,
122207,
124439,
},
["Schnitt"] = {
122161,
142228,
142269,
142270,
142272,
148676,
148677,
148681,
157742,
157744,
157756,
449248,
449276,
449277,
449279,
1222466,
1222468,
},
["Motherseed Visual Aura"] = {
122162,
},
["Fass reiten"] = {
122163,
122169,
},
["Muttersaat schweben lassen"] = {
122165,
},
["Reverse Cast Reave"] = {
122166,
},
["Fass beschwören"] = {
122167,
369354,
},
["Cosmetic - Loot Sparkles - GREEN"] = {
122170,
},
["Rikkitun Chant"] = {
122171,
},
["Uralte Heimsuchung beschwören"] = {
122172,
},
["Forcecast Summon Ancient Haunt"] = {
122173,
},
["Überreste einsammeln"] = {
122177,
122187,
122188,
},
["Großen Vogel beschwören"] = {
122178,
},
["Kugel des Schattens"] = {
122183,
},
["Summon Barrel Stalker"] = {
122184,
125918,
},
["Health Stalker"] = {
122185,
},
["Portal Effect: Unga Ingoo"] = {
122186,
},
["Traditionsmedizin der Ho-zen"] = {
122190,
},
["Bos verjüngender Nebel"] = {
122192,
122194,
123898,
123908,
126667,
},
["Kill Credit WEST"] = {
122195,
},
["Kill Credit SOUTHEAST"] = {
122196,
},
["Kill Credit NORTHEAST"] = {
122197,
},
["Schallziel"] = {
122201,
},
["Quest - Townlong Steppes - Destroy Yak"] = {
122202,
},
["Fasszielerfassung"] = {
122205,
122537,
},
["Eisenbauchs Spirituosen"] = {
122206,
},
["Jadelohfeuer"] = {
122208,
122210,
},
["Den Windschnitter rufen"] = {
122209,
},
["Jadebrand"] = {
122211,
},
["Jade Blaze Periodic (DNT)"] = {
122212,
},
["Riesiger Hui"] = {
122213,
},
["Set Anchor Point"] = {
122219,
},
["Reverse Cast Ride S3 (Seat 1 target)"] = {
122227,
},
["Reverse Cast Ride S4 (Seat 2 Target)"] = {
122228,
},
["Kristallisiertes Pech"] = {
122246,
},
["Scan for Cannonneers"] = {
122247,
},
["Light's Hammer Cosmetic"] = {
122257,
122258,
158407,
158408,
338929,
},
["Verfluchtes Bräu"] = {
122260,
},
["PRK Test II"] = {
122261,
},
["Horde Intro Alliance Cannonfire Trails"] = {
122262,
},
["Complete \"Make A Fighter Out of Me\" Clean Up"] = {
122264,
},
["Cancel Aura: Angel of Death Preview"] = {
122265,
},
["Relikt der Einöde"] = {
122266,
122273,
},
["Siegel der Einöde"] = {
122267,
122274,
},
["Emblem der Einöde"] = {
122268,
122275,
},
["Insigne der Einöde"] = {
122269,
122276,
},
["Abzeichen der Einöde"] = {
122270,
122277,
},
["Shomi Kill Credit"] = {
122271,
124304,
124306,
},
["Shomi Quest Giver Record On"] = {
122272,
},
["Schaden dämpfen"] = {
122278,
123715,
175395,
},
["Heilendes Elixier"] = {
122280,
122281,
},
["Fass festhalten"] = {
122297,
155438,
},
["Fei Li Guardian Aura"] = {
122298,
},
["Cancel Impaling Spear"] = {
122299,
},
["Psyfiend Visual"] = {
122300,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts"] = {
122308,
},
["Mal der Katakomben"] = {
122309,
122319,
},
["Siegel der Katakomben"] = {
122310,
122320,
},
["Emblem der Katakomben"] = {
122311,
122321,
},
["Medaillon der Katakomben"] = {
122312,
122322,
},
["Symbol der Katakomben"] = {
122313,
122323,
},
["Siegel des Mitgefühls"] = {
122314,
122324,
},
["Siegel der Treue"] = {
122315,
122325,
},
["Siegel der Anmut"] = {
122316,
122326,
},
["Siegel der Geduld"] = {
122317,
122327,
},
["Siegel der Hingabe"] = {
122318,
122328,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 4"] = {
122330,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 3"] = {
122331,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 2"] = {
122332,
},
["Sonic Ring Visual [DNT]"] = {
122334,
},
["Cosmetic - Soul Trap"] = {
122335,
},
["Schallring"] = {
122336,
},
["Tausend Fäuste"] = {
122337,
},
["Fei Li auswählen"] = {
122338,
},
["Schneeblüte auswählen"] = {
122339,
},
["Yalia Weisenwisper auswählen"] = {
122340,
},
["Scene Timer 01"] = {
122341,
},
["Locate Paragon 4 Quest Credit"] = {
122342,
},
["Cut to Black"] = {
122343,
},
["Fasszuordnung"] = {
122345,
},
["Fasszuteilung"] = {
122346,
122347,
130294,
},
["Korrosive Aura"] = {
122348,
122349,
},
["Barrels"] = {
122353,
},
["Schneeblüte beschwören"] = {
122356,
},
["Yalia Weisenwisper beschwören"] = {
122357,
},
["Hozen Pirate Ship Sail Back"] = {
122361,
},
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Clear Barrel Delivery"] = {
122363,
},
["Todesebene"] = {
122364,
140833,
140834,
140835,
140836,
140837,
140838,
157359,
415821,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
},
["Lebensverformung"] = {
122370,
122784,
},
["Ho-zen-Bann"] = {
122373,
},
["Forcecast Hozenbane"] = {
122374,
},
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Fassfall"] = {
122376,
},
["Summon Sonic Rings - Ripple"] = {
122377,
},
["Zhu's Despair: Quintessence Repo Yi-Mo"] = {
122384,
},
["Forcecast Barrel Drop"] = {
122385,
},
["Eisenschuppenbeinrüstung"] = {
122386,
124128,
},
["Schattenlederbeinrüstung"] = {
122387,
124129,
},
["Zornbalgbeinrüstung"] = {
122388,
124127,
},
["Bernstoß"] = {
122389,
},
["Shoot Crossbow"] = {
122391,
},
["Großer himmelblauer Zauberfaden"] = {
122392,
125555,
},
["Großer Perlmuttzauberfaden"] = {
122393,
125554,
},
["Ringen um Kontrolle"] = {
122395,
},
["Den Verteidiger abfeuern"] = {
122397,
},
["Bernexplosion"] = {
122398,
122402,
133603,
143967,
146511,
312246,
312261,
},
["Feiglinge!"] = {
122399,
},
["Fischraserei"] = {
122404,
},
["Klingenregen"] = {
122406,
122407,
239081,
239082,
239083,
393270,
393278,
393282,
393289,
},
["Kor'thik-Stoß"] = {
122409,
123962,
123963,
},
["Hauptwaffe werfen"] = {
122410,
},
["Rik Rik verrückt"] = {
122411,
},
["Bräu ausspuckend"] = {
122414,
},
["Spewing Brew (Catch)"] = {
122417,
},
["Pechgetränkter Pfeil"] = {
122423,
126328,
129119,
},
["Entzündetes Braufeuer"] = {
122424,
},
["Summon Sonic Rings - Zig Zag - Leg B"] = {
122426,
},
["Summon Sonic Rings - Zag Zig - Leg B"] = {
122427,
},
["Summon Sonic Rings - Zig Zag - Leg C"] = {
122428,
},
["Summon Sonic Rings - Zag Zig - Leg C"] = {
122429,
},
["Summon Sonic Rings - Zig Zag - Leg D"] = {
122430,
},
["Summon Sonic Rings - Zag Zig - Leg D"] = {
122431,
},
["Summon Sonic Rings - 72 Left"] = {
122432,
},
["Summon Sonic Rings - 72 Right"] = {
122433,
},
["Summon Sonic Rings - 90 Left"] = {
122434,
},
["Summon Sonic Rings - 90 Right"] = {
122435,
},
["Entfernter Korken"] = {
122436,
},
["Summon Sonic Rings - Quad Shot"] = {
122437,
},
["Sha Active"] = {
122438,
},
["Abschwächung"] = {
122440,
122444,
122448,
122454,
122474,
122479,
122496,
122497,
122513,
122514,
123721,
123722,
127834,
386941,
394514,
},
["Quest - Townlong Steppes - Summon Protector Yi"] = {
122441,
},
["Lao-Chen beschwören"] = {
122442,
122459,
122463,
125250,
},
["Energy Drain & 50% HP"] = {
122452,
},
["Gold Active"] = {
122453,
124176,
},
["Schildkrötenstampfer"] = {
122462,
122466,
122469,
},
["Karmaberührung"] = {
122470,
124280,
125174,
},
["Ping - Player is <= 50% Health"] = {
122471,
},
["Ping - Player is <= 25% Health"] = {
122472,
},
["Generic - Register with Demon Creator as Health Listener"] = {
122476,
},
["Ookie's Keg Aura"] = {
122478,
},
["Snatch Master's Flame Backup Aura Timer"] = {
122483,
},
["Forced Open Edict of Temperance"] = {
122484,
},
["Fisch essen"] = {
122485,
122493,
164468,
168473,
182518,
182520,
210187,
214223,
348925,
1307051,
},
["Forced Open Edict of Temperance Aura"] = {
122486,
},
["Aspekt des Falken"] = {
122487,
204593,
204597,
},
["Aspekt des Geparden"] = {
122489,
186257,
186258,
186283,
203233,
263829,
343241,
356781,
391082,
391337,
},
["Aspekt des Rudels"] = {
122490,
},
["Summon Sonic Rings - Five Spokes"] = {
122491,
},
["Summon Sonic Rings - 144 Left"] = {
122494,
},
["Summon Sonic Rings - 144 Right"] = {
122495,
},
["Cosmetic Shadow Channel"] = {
122499,
177757,
184330,
184801,
},
["Größer machen"] = {
122500,
},
["Karottenkraft"] = {
122501,
},
["Raketenreis"] = {
122502,
},
["Brennender Bern"] = {
122503,
122504,
123020,
},
["Generic - Unregister with Demon Creator as Health Listener"] = {
122505,
},
["Trigger Lao-Chin Holdout Finished Line"] = {
122508,
},
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
},
["Bern verzehren"] = {
122516,
123156,
},
["Clear Has Barrel"] = {
122518,
},
["Trigger Lao-Chin Holdout Turn-in Despawn"] = {
122521,
},
["Drain Barrel (Top)"] = {
122522,
},
["Mantis-Leichnam verbrennen"] = {
122523,
},
["Summon Mantid Shooting Gallery Boss Aura"] = {
122525,
},
["Summon Mantid Shooting Gallery Boss"] = {
122526,
},
["Feengeist"] = {
122529,
122564,
122567,
123309,
123311,
},
["Rude Wakening: Boss Whisper 1"] = {
122530,
},
["Erwecken"] = {
122531,
339465,
360283,
361979,
387434,
387521,
389638,
389640,
389641,
389644,
389645,
390913,
392392,
392826,
430942,
1253341,
1308121,
},
["Flying Boss Kill Credit"] = {
122533,
},
["Rude Wakening: Sonic Pulse"] = {
122536,
},
["Bernpanzer"] = {
122540,
},
["Rude Wakening: Malik Rises"] = {
122544,
},
["See Quest Invis 06 (Paragon 2)"] = {
122545,
},
["Quest - Brew Explosion Visual"] = {
122546,
},
["Boss Proximity Aura"] = {
122548,
},
["Teleport des Braumondfestivals"] = {
122549,
},
["Rude Wakening: Trigger Malik 01"] = {
122550,
},
["Putzen des Regals"] = {
122553,
},
["The Challenger's Ring: Summon Snow Blossom Actor"] = {
122554,
},
["Konzentrierte Mutation"] = {
122556,
},
["The Challenger's Ring: Summon Snow Blossom Fighter"] = {
122557,
},
["Generic - Timer Aura"] = {
122558,
},
["See Corpse Aura"] = {
122559,
},
["Invisible Corpse Aura"] = {
122560,
},
["Force Nearby Players to Phase Update"] = {
122561,
},
["Nurong beschwören"] = {
122563,
124159,
125249,
129162,
},
["Shomi trainieren"] = {
122565,
},
["Start Spyglass Camera"] = {
122566,
},
["Geisterwachenhelm"] = {
122568,
},
["Geisterwachenschultern"] = {
122569,
},
["Geisterwachenbrustplatte"] = {
122570,
},
["Geisterwachenstulpen"] = {
122571,
},
["Geisterwachenbeinplatten"] = {
122572,
},
["Geisterwachenarmschienen"] = {
122573,
},
["Geisterwachenstiefel"] = {
122574,
},
["Geisterwachengürtel"] = {
122575,
},
["Geistergeschmiedeter Helm"] = {
122576,
},
["Geistergeschmiedete Schultern"] = {
122577,
},
["Geistergeschmiedete Brustplatte"] = {
122578,
},
["Geistergeschmiedete Stulpen"] = {
122579,
},
["Geistergeschmiedete Beinplatten"] = {
122580,
},
["Geistergeschmiedete Armschienen"] = {
122581,
},
["Geistergeschmiedete Stiefel"] = {
122582,
},
["Geistergeschmiedeter Gürtel"] = {
122583,
},
["Lichtstahlhelm"] = {
122584,
},
["Lichtstahlschultern"] = {
122585,
},
["Lichtstahlbrustplatte"] = {
122586,
},
["Lichtstahlstulpen"] = {
122587,
},
["Lichtstahlbeinplatten"] = {
122588,
},
["Lichtstahlarmschienen"] = {
122589,
},
["Lichtstahlstiefel"] = {
122590,
},
["Lichtstahlgürtel"] = {
122591,
},
["Meisterhafter Geisterwachenhelm"] = {
122592,
},
["Meisterhafte Geisterwachenschultern"] = {
122593,
},
["Meisterhafte Geisterwachenbrustplatte"] = {
122594,
},
["Meisterhafte Geisterwachenstulpen"] = {
122595,
},
["Meisterhafte Geisterwachenbeinplatten"] = {
122596,
},
["Meisterhafte Geisterwachenarmschienen"] = {
122597,
},
["Meisterhafte Geisterwachenstiefel"] = {
122598,
},
["Meisterhafter Geisterwachengürtel"] = {
122599,
},
["Meisterhafter Lichtstahlhelm"] = {
122608,
},
["Meisterhafte Lichtstahlschultern"] = {
122609,
},
["Meisterhafte Lichtstahlbrustplatte"] = {
122610,
},
["Meisterhafte Lichtstahlstulpen"] = {
122611,
},
["Meisterhafte Lichtstahlbeinplatten"] = {
122612,
},
["Meisterhafte Lichtstahlarmschienen"] = {
122613,
},
["Meisterhafte Lichtstahlstiefel"] = {
122614,
},
["Meisterhafter Lichtstahlgürtel"] = {
122615,
},
["Klagegeisthelm des Rivalen"] = {
122616,
},
["Klagegeistschultern des Rivalen"] = {
122617,
},
["Klagegeistbrustplatte des Rivalen"] = {
122618,
},
["Klagegeiststulpen des Rivalen"] = {
122619,
},
["Klagegeistbeinplatten des Rivalen"] = {
122620,
},
["Klagegeistarmschienen des Rivalen"] = {
122621,
},
["Klagegeiststiefel des Rivalen"] = {
122622,
},
["Klagegeistgürtel des Rivalen"] = {
122623,
},
["Geisterhelm des Rivalen"] = {
122624,
},
["Geisterschultern des Rivalen"] = {
122625,
},
["Geisterbrustplatte des Rivalen"] = {
122626,
},
["Geisterstulpen des Rivalen"] = {
122627,
},
["Geisterbeinplatten des Rivalen"] = {
122628,
},
["Geisterarmschienen des Rivalen"] = {
122629,
},
["Geisterstiefel des Rivalen"] = {
122630,
},
["Geistergürtel des Rivalen"] = {
122631,
},
["Gürtelschnalle aus lebendigem Stahl"] = {
122632,
131467,
},
["Geisterhafter Dietrich"] = {
122633,
130100,
},
["Lichtstahlschild"] = {
122635,
},
["Geisterwachenschild"] = {
122636,
},
["Schmiededrahtaxt"] = {
122637,
},
["Geistergeschmiedete Klinge"] = {
122638,
},
["Geisterhafter Hammer"] = {
122639,
},
["Geisterklingendezimator"] = {
122640,
},
["Geistersplitter"] = {
122641,
},
["Meisterhafter Lichtstahlschild"] = {
122642,
},
["Meisterhafter Geisterwachenschild"] = {
122643,
},
["Meisterhafte Schmiededrahtaxt"] = {
122644,
},
["Meisterhafte geistergeschmiedete Klinge"] = {
122645,
},
["Meisterhafter geisterhafter Hammer"] = {
122646,
},
["Meisterhafter Geisterklingendezimator"] = {
122647,
},
["Meisterhafter Geistersplitter"] = {
122648,
},
["Brustplatte des Geisterhäschers"] = {
122649,
},
["Stulpen des Geisterhäschers"] = {
122650,
},
["Brustplatte aus lebendigem Stahl"] = {
122651,
},
["Stulpen aus lebendigem Stahl"] = {
122652,
},
["Brustplatte aus uraltem Stahl"] = {
122653,
},
["Stulpen aus uraltem Stahl"] = {
122654,
},
["Villagers Greet You"] = {
122657,
122658,
},
["Cosmetic - Drink In Chair"] = {
122659,
},
["JEWELCRAFTING TEMPLATE"] = {
122660,
},
["Verziertes Band"] = {
122661,
},
["Schattenfeuerhalskette"] = {
122662,
},
["Sehercharoit"] = {
122663,
},
["Herz der Erde"] = {
122664,
},
["Charoitschattenband"] = {
122665,
},
["Fürstliches Signet"] = {
122666,
},
["Ring des Falls des Löwen"] = {
122667,
},
["Band des Blutes"] = {
122668,
},
["Spiegelung des Meers"] = {
122669,
},
["Golembrecheramulett"] = {
122670,
},
["Witwenkette"] = {
122671,
},
["Himmelsmagierreif"] = {
122672,
},
["Chiastolithanhänger"] = {
122673,
},
["Feingeschliffener Serpentin"] = {
122674,
},
["Klobiger Serpentin"] = {
122675,
},
["Glänzender Serpentin"] = {
122676,
},
["Funkelnder Serpentin"] = {
122677,
},
["Gediegener Serpentin"] = {
122678,
},
["Fragiler Serpentin"] = {
122679,
},
["Glatter Serpentin"] = {
122680,
},
["Massiver Serpentin"] = {
122681,
},
["Spiegelnder Serpentin"] = {
122682,
},
["Präziser Serpentin"] = {
122683,
},
["Frakturierter Serpentin"] = {
122684,
},
["Scheinender Serpentin"] = {
122685,
},
["Furchtwurmrelikt"] = {
122686,
122696,
},
["Glücksbringer von den Zehn Gesängen"] = {
122687,
122697,
},
["Flechtband von den Zehn Gesängen"] = {
122688,
122698,
},
["Knoten von den Zehn Gesängen"] = {
122689,
122699,
},
["Furchtwurmabzeichen"] = {
122690,
122700,
},
["Relikt von Kypari Zar"] = {
122691,
122701,
},
["Siegel von Kypari Zar"] = {
122692,
122702,
},
["Emblem von Kypari Zar"] = {
122693,
122703,
},
["Insigne von Kypari Zar"] = {
122694,
122704,
},
["Abzeichen von Kypari Zar"] = {
122695,
122705,
},
["Schallschutz"] = {
122706,
122707,
},
["Großes Expeditionsyak"] = {
122708,
122729,
},
["Kraft und Schwung"] = {
122713,
122718,
314333,
314385,
314431,
314432,
},
["Eifer der Lehrensucher"] = {
122714,
},
["Portal Effect: Shado-Pan Garrison"] = {
122716,
138816,
138819,
},
["Portal: Shado-Pan-Garnison"] = {
122717,
138818,
},
["Schatten sammeln"] = {
122720,
122721,
122722,
122723,
122724,
308268,
308351,
394961,
1262901,
1263593,
},
["Schatten aussenden"] = {
122725,
},
["Portal: Shan'ze Dao"] = {
122726,
},
["Portal Effect: Shan'ze Dao"] = {
122727,
},
["A Cry in the Dark: Trigger Set 01"] = {
122728,
},
["Yakritt"] = {
122730,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Jade Raccoon Despawn Aura - HW"] = {
122732,
},
["Jade Raccoon Despawn"] = {
122733,
},
["Kegel durchbrochen"] = {
122737,
},
["Konvertieren"] = {
122740,
123119,
308380,
},
["The Challenger's Ring: Despawn Summons"] = {
122742,
},
["The Challenger's Ring: Summon Yalia Sagewhisper Fighter"] = {
122746,
},
["Ruf der klagenden Geister"] = {
122747,
},
["Fischi"] = {
122748,
},
["Mystiker Vogelhut zum Gehen auffordern"] = {
122750,
},
["Cousin Träghand zum Gehen auffordern"] = {
122751,
},
["Schwachpunkte"] = {
122757,
123424,
123425,
123427,
},
["Ausatmen"] = {
122760,
122761,
418269,
418308,
},
["Abandon Challenger's Ring"] = {
122762,
},
["Snow Blossom Guardian Aura"] = {
122765,
},
["Yalia Guardian Aura"] = {
122766,
},
["Schreckensschatten"] = {
122767,
122768,
125843,
},
["Forcecast Ping Fighter"] = {
122772,
},
["Ping Fighter"] = {
122776,
},
["Magiediffusion"] = {
122783,
1243287,
},
["Bernstrahl"] = {
122785,
128110,
},
["Beinbruch"] = {
122786,
163685,
},
["The Challenger's Ring: Summon Yalia Actor"] = {
122787,
},
["Update Phases and Summon Rocks"] = {
122788,
},
["Blubbernder Bern"] = {
122790,
122977,
125719,
128912,
},
["Yi Guardian Aura"] = {
122793,
},
["Bernrückstoß"] = {
122798,
},
["Bound With Wood: Create Wood"] = {
122817,
},
["Flatterlingsstaub"] = {
122823,
122825,
122826,
122833,
},
["Test Vehicle"] = {
122824,
147984,
},
["Shado-Pan-Verband"] = {
122829,
},
["Chao Guardian Aura"] = {
122830,
},
["Flatterling schlagen"] = {
122834,
},
["Blasterboot Jump 02"] = {
122836,
},
["Summon Kaz'tik Visual"] = {
122837,
},
["Sturmschlitzer"] = {
122838,
122839,
122842,
122850,
122853,
122854,
125689,
125690,
125692,
172885,
172889,
377991,
384113,
384117,
392712,
472662,
1218087,
1258449,
1258450,
1258451,
},
["Sha Active Sky"] = {
122841,
},
["Blasterboot Jump 01"] = {
122846,
},
["Blasterboot Visual"] = {
122848,
},
["Hundeknurren"] = {
122849,
},
["Raid Warning: I'm Standing In Cleansing Waters"] = {
122851,
},
["Sonnenodem"] = {
122855,
123105,
},
["Dogs Hate Me"] = {
122856,
},
["Cancel Fixate Aura on Players"] = {
122859,
},
["Banner des Goldenen Lotus"] = {
122863,
},
["QA Test Stun"] = {
122865,
},
["QA Test Root"] = {
122866,
},
["QA Test Proc Root"] = {
122867,
},
["QA Test Proc Stun"] = {
122868,
},
["QA Test Fear"] = {
122869,
},
["QA Test Horror"] = {
122870,
},
["Hundespott"] = {
122875,
},
["QA Test Disarm"] = {
122876,
},
["QA Test Cyclone"] = {
122878,
},
["QA Test Incapacitate (Mez DR)"] = {
122879,
122880,
},
["Instabiles Geschoss"] = {
122881,
122907,
122938,
},
["QA Test Silence"] = {
122882,
},
["QA Test Charm"] = {
122883,
},
["QA Test 50% snare"] = {
122885,
},
["QA Test 70% Snare"] = {
122886,
},
["QA Test Interrupt"] = {
122887,
},
["QA Test 25% Heal Reduction"] = {
122889,
},
["QA Test Sprint"] = {
122891,
},
["QA Test Damage Absorb"] = {
122892,
},
["QA Test Heal Absorb"] = {
122893,
},
["Relikt des Huschers"] = {
122896,
122901,
},
["Siegel des Huschers"] = {
122897,
122902,
},
["Emblem des Huschers"] = {
122898,
122903,
},
["Insigne des Huschers"] = {
122899,
122904,
},
["Abzeichen des Huschers"] = {
122900,
122905,
},
["QA Test -100% Energy Regen"] = {
122906,
},
["QA Test Cast 50% Speed Reduction"] = {
122909,
},
["QA Test Cast 100% Speed Reduction"] = {
122910,
},
["Hundemeister Hund Chow"] = {
122911,
},
["Shinyseed Visual Aura"] = {
122915,
},
["Hundemeister Braun gefressen"] = {
122916,
},
["Relikt des goldenen Traums"] = {
122917,
122922,
},
["Siegel des goldenen Traums"] = {
122918,
122923,
},
["Emblem des goldenen Traums"] = {
122919,
122924,
},
["Insigne des goldenen Traums"] = {
122920,
122925,
},
["Abzeichen des goldenen Traums"] = {
122921,
122926,
},
["Dog Leap Boss"] = {
122927,
122929,
122932,
},
["Räuspern"] = {
122933,
},
["Blume pflücken"] = {
122934,
},
["Keg Delivery Credit"] = {
122935,
},
["Rescue Captive Spirit Ping"] = {
122937,
},
["Felsen schweben lassen"] = {
122940,
},
["Summon Kaz'tik Precast"] = {
122943,
},
["Iyyokuk's Amber State"] = {
122945,
},
["Instabiles Sha beschwören"] = {
122946,
122952,
122953,
122954,
},
["Statue Freeze Standing Anim Kit"] = {
122947,
},
["Unsichtbarer Stoß"] = {
122949,
122982,
122994,
123017,
125242,
},
["Mama Stormstout's Amber State"] = {
122951,
},
["Rikkitungesang"] = {
122957,
128415,
},
["Anstachelndes Brüllen"] = {
122959,
309675,
},
["Elder Shu Bandage Visual"] = {
122961,
},
["Schalldämpfer"] = {
122970,
},
["Quest - Townlong Steppes - Summon Chao the Voice"] = {
122971,
},
["Sicherung"] = {
122972,
122973,
223657,
223658,
259121,
335196,
335198,
401467,
424654,
424655,
},
["Himmlischer Sturm"] = {
122976,
123013,
138634,
138637,
198053,
1234752,
},
["Fleischgewordenen Schrecken beschwören"] = {
122995,
122996,
},
["Himmlische Verderbnis"] = {
122997,
},
["Arkaner Linguist"] = {
122998,
122999,
210086,
1235476,
1257704,
1302361,
},
["Terrorisieren"] = {
123011,
123012,
123018,
434779,
434808,
},
["Flüchtiger Bern"] = {
123014,
123198,
},
["Han's Amber State"] = {
123015,
},
["Himmlischer Fokus"] = {
123016,
},
["Schallsturzflug"] = {
123021,
123029,
123057,
123065,
128112,
},
["Winzschrecken beschwören"] = {
123026,
123027,
123038,
123508,
},
["Zorn der Shan'ze"] = {
123031,
},
["Dunkelsphäre"] = {
123034,
123364,
123366,
},
["Mantid Barrel Interact"] = {
123035,
},
["Player Throw Barrel"] = {
123039,
},
["Geistbeuger"] = {
123040,
132604,
200174,
284485,
292573,
382109,
1230339,
1280137,
},
["Create Stunned White Petal Carp Item"] = {
123041,
},
["Check Combat"] = {
123042,
123650,
},
["Quest - Townlong Steppes - Summon Lao-Chin"] = {
123046,
},
["Lao-Chin Guardian Aura"] = {
123047,
},
["Han Sturmbräu beschwören"] = {
123048,
},
["Machtraub"] = {
123050,
200010,
262484,
262485,
284621,
284622,
343727,
382126,
},
["Kaz'tik Emerges Ground Effect"] = {
123053,
},
["Betäubten Weißblütenkarpfen beschwören"] = {
123056,
},
["Destabilisieren"] = {
123059,
157657,
163466,
263902,
334688,
334695,
351091,
351092,
352886,
359688,
372632,
408805,
413070,
},
["Losreißen"] = {
123060,
131681,
139732,
146708,
154147,
154152,
168509,
175051,
193017,
257256,
},
["Rens Fischerei"] = {
123061,
},
["Grünstein-Aufwecker"] = {
123064,
},
["Himmlischer Regen"] = {
123067,
125075,
},
["Eat Gazelle: Meat"] = {
123068,
},
["Eat Gazelle: Bone"] = {
123069,
},
["Gazelle essen"] = {
123070,
},
["Item - Death Knight T14 DPS 2P Bonus"] = {
123077,
},
["Item - Death Knight T14 DPS 4P Bonus"] = {
123078,
},
["Item - Death Knight T14 Blood 2P Bonus"] = {
123079,
},
["Item - Death Knight T14 Blood 4P Bonus"] = {
123080,
},
["Geruchsintensiv"] = {
123081,
},
["Item - Druid T14 Balance 2P Bonus"] = {
123082,
},
["Item - Druid T14 Balance 4P Bonus"] = {
123083,
},
["Item - Druid T14 Feral 2P Bonus"] = {
123084,
},
["Item - Druid T14 Feral 4P Bonus"] = {
123085,
},
["Item - Druid T14 Guardian 2P Bonus"] = {
123086,
},
["Item - Druid T14 Guardian 4P Bonus"] = {
123087,
},
["Item - Druid T14 Restoration 2P Bonus"] = {
123088,
},
["Item - Druid T14 Restoration 4P Bonus"] = {
123089,
},
["Item - Hunter T14 2P Bonus"] = {
123090,
},
["Item - Hunter T14 4P Bonus"] = {
123091,
},
["Sonic Divebomb Visual"] = {
123094,
},
["Taran Zhu Kill - Achievement"] = {
123095,
},
["Master Snowdrift Kill - Achievement"] = {
123096,
},
["Item - Mage T14 2P Bonus"] = {
123097,
},
["Item - Mage T14 4P Bonus"] = {
123101,
},
["Item - Paladin T14 Holy 2P Bonus"] = {
123102,
},
["Item - Paladin T14 Holy 4P Bonus"] = {
123103,
},
["Item - Paladin T14 Protection 2P Bonus"] = {
123104,
},
["Item - Paladin T14 Protection 4P Bonus"] = {
123107,
},
["Item - Paladin T14 Retribution 2P Bonus"] = {
123108,
},
["Item - Paladin T14 Retribution 4P Bonus"] = {
123110,
},
["Item - Priest T14 Healer 2P Bonus"] = {
123111,
},
["Item - Priest T14 Healer 4P Bonus"] = {
123113,
},
["Item - Priest T14 Shadow 2P Bonus"] = {
123114,
},
["Item - Priest T14 Shadow 4P Bonus"] = {
123115,
},
["Item - Rogue T14 2P Bonus"] = {
123116,
},
["Sha Corruption Cosmetic"] = {
123117,
},
["Fontäne"] = {
123121,
160932,
266017,
},
["Item - Rogue T14 4P Bonus"] = {
123122,
},
["Item - Shaman T14 Elemental 2P Bonus"] = {
123123,
},
["Item - Shaman T14 Elemental 4P Bonus"] = {
123124,
},
["Cosmetic Sha Corruption"] = {
123125,
},
["CK TEST STATE FX"] = {
123131,
},
["Item - Shaman T14 Enhancement 2P Bonus"] = {
123132,
},
["Item - Shaman T14 Enhancement 4P Bonus"] = {
123133,
},
["Item - Shaman T14 Restoration 2P Bonus"] = {
123134,
},
["Item - Shaman T14 Restoration 4P Bonus"] = {
123135,
},
["Item - Warlock T14 2P Bonus"] = {
123136,
},
["Stiehlt Bräu"] = {
123137,
},
["Item - Warlock T14 4P Bonus"] = {
123141,
},
["Item - Warrior T14 DPS 2P Bonus"] = {
123142,
},
["Gestohlenes Fass beschwören"] = {
123143,
},
["Item - Warrior T14 DPS 4P Bonus"] = {
123144,
},
["Schreckensbräu"] = {
123145,
},
["Item - Warrior T14 Protection 2P Bonus"] = {
123146,
},
["Item - Warrior T14 Protection 4P Bonus"] = {
123147,
},
["Schreckensbräu herstellen"] = {
123148,
},
["Item - Monk T14 Windwalker 2P Bonus"] = {
123149,
},
["Item - Monk T14 Windwalker 4P Bonus"] = {
123150,
},
["Schreckensbräu ausgießen"] = {
123151,
},
["Item - Monk T14 Mistweaver 2P Bonus"] = {
123152,
},
["Item - Monk T14 Mistweaver 4P Bonus"] = {
123153,
},
["Fists of Fury Visual Target"] = {
123154,
},
["Schmerzmittel"] = {
123155,
123211,
123688,
127703,
127704,
128202,
1250763,
1250823,
},
["Item - Monk T14 Brewmaster 2P Bonus"] = {
123157,
},
["Item - Monk T14 Brewmaster 4P Bonus"] = {
123159,
},
["Scharlachroter Reitkranich"] = {
123160,
},
["Cosmetic - Sit Chair Med (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
123161,
},
["Kill Credit - Widow Greenpaw"] = {
123163,
},
["Geisterstaub verstreuen"] = {
123164,
},
["Lya beschwören"] = {
123172,
123186,
},
["Kill Credit - Pandriarch Windfur"] = {
123174,
},
["Kill Credit - Pandriarch Bramblestaff"] = {
123176,
},
["Kill Credit - Pandriarch Goldendraft"] = {
123178,
},
["Ängstlich"] = {
123181,
123263,
},
["Kafayak"] = {
123182,
},
["Schutz vor spurtendem Schlag"] = {
123183,
},
["Dissonanzfeld"] = {
123184,
123255,
123596,
123627,
124856,
124945,
128353,
},
["Sun Breath Trigger"] = {
123185,
},
["Olon beschwören"] = {
123187,
},
["Vu beschwören"] = {
123188,
},
["Verstecken"] = {
123189,
123213,
123233,
123244,
132362,
132363,
171125,
176388,
265661,
274147,
305606,
362717,
362781,
378819,
378820,
399745,
409388,
453373,
461865,
466199,
471882,
1229684,
1268971,
1268972,
1268976,
1268977,
1319465,
},
["Kill Credit 01"] = {
123190,
},
["Kill Credit 02"] = {
123191,
},
["Brewmaster 03 Stage 1 Complete"] = {
123195,
},
["Brewmaster Bo Escorted"] = {
123196,
123201,
},
["Explosives Fass werfen"] = {
123199,
},
["Preserved in Amber: Summon Bunny"] = {
123200,
},
["Transform: Kil'ruk the Wind-Reaver"] = {
123202,
},
["Dominierten Saurok beschwören"] = {
123203,
},
["Shao-Tien-Beherrschung"] = {
123205,
125156,
},
["Mogu'shan Palace - Loot Jade Quilen"] = {
123206,
},
["Mogu'shan Palace - Achievement - Jade Quilen Looted"] = {
123207,
},
["Mogu'shan Palace - Achievement - Jade Quilen Summon"] = {
123208,
},
["Referee Aura"] = {
123209,
},
["Aktualisierung für Weltstatus"] = {
123210,
},
["Uferkriecher"] = {
123212,
},
["Gilnearischer Rabe"] = {
123214,
},
["Mantid Barrel Active"] = {
123215,
},
["Kampfeshymne"] = {
123216,
123219,
123223,
},
["Mantid Barrel Inactive"] = {
123218,
},
["Iyyokuk's Mind Control Beam"] = {
123220,
},
["Summon Jade Quilen for Looting"] = {
123224,
},
["Ruingabel"] = {
123226,
},
["Mantid Stasis Beam"] = {
123228,
},
["Sha Can Awe: Anduin Guardian Controller"] = {
123230,
},
["Schwachstellen"] = {
123235,
123423,
123426,
123428,
},
["Grummle Booth A"] = {
123236,
},
["Grummle Booth B"] = {
123240,
},
["Cho's Teapot MASTER"] = {
123246,
},
["Summon Dominated Saurok Boss"] = {
123247,
},
["Sprühen"] = {
123249,
141355,
141415,
141426,
141492,
141493,
141494,
},
["Beschützen"] = {
123250,
123505,
182740,
221521,
221524,
221528,
361836,
},
["Streit"] = {
123251,
123253,
},
["Dread Shadows Cancel"] = {
123252,
},
["Papa Rikkitun beschwören"] = {
123256,
},
["Forked Blade Visual"] = {
123261,
},
["Gegabelte Klinge beschwören"] = {
123264,
},
["Snow Mound State Visual"] = {
123269,
},
["Zauberformel der Rikkitun"] = {
123270,
},
["Moguritualstrahl"] = {
123271,
},
["Golden Mogu Statue Opened Aura"] = {
123276,
},
["Goldene Statue zerschmettern"] = {
123277,
123283,
123284,
123285,
},
["Golden Mogu Statue Closed Aura"] = {
123281,
},
["Summon Chao for Ring Transition"] = {
123282,
},
["Summon Chao for Fight"] = {
123286,
},
["Golden Mogu Statue Destroyed Aura"] = {
123291,
},
["Cancel Chao Fight Aura"] = {
123294,
},
["Summon Saurok Attacker"] = {
123295,
},
["Summon Mogu Caster Attacker"] = {
123296,
},
["Summon Mogu Melee Attacker"] = {
123297,
},
["Forcecast Summon Saurok Attacker"] = {
123298,
},
["Forcecast Summon Mogu Melee Attacker"] = {
123299,
},
["Forcecast Summon Mogu Caster Attacker"] = {
123300,
},
["Shao-Tien-Banner verbrennen"] = {
123301,
},
["Haustier aus dem Käfig lassen"] = {
123302,
},
["Beschneiden"] = {
123303,
123304,
},
["Baum wird beschnitten"] = {
123305,
},
["Summmon Vehicle"] = {
123306,
},
["Baum beendet"] = {
123307,
},
["See Shapeless Tree"] = {
123308,
},
["See Shaped Tree"] = {
123310,
},
["Stay A While Scene"] = {
123312,
},
["Player Farm - Criteria Debug - All Parched Green Cabbage"] = {
123313,
},
["Force Player to Summon Scene"] = {
123314,
},
["Jägerin beschwören"] = {
123315,
},
["Player Farm Quest Invisibility 27"] = {
123316,
},
["Nachthimmel"] = {
123318,
},
["Ping Cho: Start"] = {
123319,
},
["Ping Cho: Tree Start"] = {
123320,
},
["Ping Cho: Tree Finish"] = {
123321,
},
["Ping Cho: Paint Start"] = {
123322,
},
["Ping Cho: Paint Finish Anduin"] = {
123323,
},
["Ping Cho: Paint Finish Sexy"] = {
123324,
},
["Ping Cho: Paint Finish Abstract"] = {
123325,
},
["Ping Cho: Paint Finish Heroic"] = {
123326,
},
["Ping Cho: Bird Start"] = {
123327,
},
["Ping Cho: Bird Finish"] = {
123328,
},
["Ping Cho: UNUSED"] = {
123329,
},
["Summon Personal Cho"] = {
123331,
132354,
},
["Player Farm - Summon Parched Juicycrunch Carrot"] = {
123335,
},
["Player Farm - Summon Infested Juicycrunch Carrot"] = {
123336,
},
["Ambush Quest Credit"] = {
123337,
},
["Player Farm - Summon Wiggling Juicycrunch Carrot"] = {
123338,
},
["Player Farm - Summon Alluring Juicycrunch Carrot"] = {
123339,
},
["Player Farm - Summon Smothered Juicycrunch Carrot"] = {
123340,
},
["Player Farm - Summon Wild Juicycrunch Carrot"] = {
123341,
},
["Summon Lao-Chin for Ring Transition"] = {
123342,
},
["Malen"] = {
123343,
123346,
123925,
123926,
123927,
431586,
431616,
444022,
445631,
445779,
1231753,
1239195,
1257125,
1272819,
},
["Runty Visual: Carrot"] = {
123345,
},
["Player Farm - Summon Runty Juicycrunch Carrot"] = {
123347,
},
["Picture Being Painted 01"] = {
123348,
},
["Player Farm - Summon Tangled Juicycrunch Carrot"] = {
123349,
},
["Player Farm - Summon Growing Juicycrunch Carrot"] = {
123350,
},
["Summon Lao-Chin for Fight"] = {
123351,
},
["Picture Being Painted 02"] = {
123352,
},
["Saftigleckere Karotten ernten"] = {
123353,
},
["Player Farm - Summon Ripe Juicycrunch Carrot"] = {
123354,
},
["Fetten Grünkohl ernten"] = {
123355,
},
["Fette saftigleckere Karotte ernten"] = {
123356,
},
["Player Farm - Summon Plump Juicycrunch Carrot"] = {
123357,
},
["Player Farm - Summon Bursting Green Cabbage"] = {
123358,
},
["Cancel Aura"] = {
123359,
150192,
150205,
155019,
155020,
155945,
156696,
156872,
156898,
157407,
157434,
157531,
161264,
161286,
161717,
161747,
161757,
166004,
166252,
166390,
180742,
181034,
181108,
184081,
188015,
198610,
200453,
200785,
201235,
201987,
202002,
203992,
205705,
208208,
210806,
213384,
215022,
229444,
250971,
255520,
255964,
265627,
266503,
269923,
272579,
272922,
273311,
275474,
280397,
280399,
280558,
280603,
281453,
285941,
293061,
296353,
298547,
299798,
300040,
307942,
309487,
309489,
314097,
318283,
319907,
320043,
327680,
329901,
330337,
330993,
332844,
334055,
337950,
338188,
340487,
344212,
344364,
344365,
344515,
344623,
345051,
345587,
345746,
348942,
352333,
352910,
353042,
354110,
355163,
355800,
373841,
373844,
382300,
},
["Player Farm - Summon Bursting Juicycrunch Carrot"] = {
123360,
},
["Saftigleckere Karotte pflanzen"] = {
123361,
},
["Saftigleckere Karottensamen auswerfen"] = {
123362,
},
["Activate General Lien Aura"] = {
123363,
},
["Remove General's Aura"] = {
123365,
},
["Runty Visual: Scallions"] = {
123370,
},
["Gemälde beendet"] = {
123371,
123922,
123923,
123924,
},
["Player Farm - Summon Alluring Scallions"] = {
123372,
},
["See Painting - Anduin"] = {
123373,
},
["See Cho's Art"] = {
123374,
},
["Frühlingszwiebeln ernten"] = {
123375,
},
["Player Farm - Summon Bursting Scallions"] = {
123376,
},
["Player Farm - Summon Growing Scallions"] = {
123377,
},
["Player Farm - Summon Infested Scallions"] = {
123378,
},
["Player Farm - Summon Parched Scallions"] = {
123379,
},
["Fette Frühlingszwiebeln ernten"] = {
123380,
},
["Player Farm - Summon Plump Scallions"] = {
123381,
},
["Player Farm - Summon Ripe Scallions"] = {
123382,
},
["Player Farm - Summon Runty Scallions"] = {
123383,
},
["Player Farm - Summon Smothered Scallions"] = {
123384,
},
["Player Farm - Summon Tangled Scallions"] = {
123385,
},
["Player Farm - Summon Wiggling Scallions"] = {
123386,
},
["Player Farm - Summon Wild Scallions"] = {
123387,
},
["Frühlingszwiebeln pflanzen"] = {
123388,
},
["Frühlingszwiebelsamen auswerfen"] = {
123389,
},
["Quest - Townlong Steppes - Bravo Summon Lao-Chin"] = {
123396,
},
["Quest - Townlong Steppes - Bravo Summon Chao the Voice"] = {
123397,
},
["Quest - Townlong Steppes - Bravo Summon Protector Yi"] = {
123398,
},
["Wirbelnde Feuerblüte"] = {
123407,
202077,
},
["Entfernte Rüstung"] = {
123417,
},
["Launch Capper Quest"] = {
123418,
128958,
},
["Rüstung entfernen"] = {
123419,
},
["Blutschläge"] = {
123421,
},
["Ride Vehicle (Front Right Leg)"] = {
123430,
},
["Ride Vehicle (Front Left Leg)"] = {
123431,
},
["Ride Vehicle (Back Left Leg)"] = {
123432,
},
["Ride Vehicle (Back Right Leg)"] = {
123433,
},
["Gurgelwurf"] = {
123434,
},
["Unscharfer Schnitt"] = {
123437,
},
["Verschwindet!"] = {
123441,
123461,
123467,
287772,
352159,
},
["Runty Visual: Mogu Pumpkin"] = {
123442,
},
["Re-Animate Visual"] = {
123443,
},
["Player Farm - Summon Alluring Mogu Pumpkin"] = {
123444,
},
["Mogukürbis ernten"] = {
123445,
},
["Player Farm - Summon Bursting Mogu Pumpkin"] = {
123446,
},
["Re-Animate Channel Visual 1"] = {
123447,
},
["Player Farm - Summon Growing Mogu Pumpkin"] = {
123448,
},
["Player Farm - Summon Infested Mogu Pumpkin"] = {
123449,
},
["Player Farm - Summon Parched Mogu Pumpkin"] = {
123450,
},
["Fetten Mogukürbis ernten"] = {
123451,
},
["Player Farm - Summon Plump Mogu Pumpkin"] = {
123452,
},
["Player Farm - Summon Ripe Mogu Pumpkin"] = {
123453,
},
["Player Farm - Summon Runty Mogu Pumpkin"] = {
123454,
},
["Player Farm - Summon Smothered Mogu Pumpkin"] = {
123455,
},
["Test"] = {
123456,
134816,
142210,
149025,
155568,
161360,
163570,
182000,
185404,
186282,
186284,
187976,
194066,
199479,
199480,
199482,
200030,
202362,
210215,
220836,
222594,
226756,
227504,
235657,
235830,
236758,
241920,
243439,
249913,
250927,
255919,
258652,
263427,
264927,
269299,
275510,
276648,
277254,
288816,
293513,
295015,
295219,
297248,
297250,
297251,
300587,
303089,
303094,
303927,
306308,
307209,
307415,
308568,
309861,
311287,
316514,
321184,
324310,
344828,
361906,
361907,
361908,
395073,
395384,
400000,
413223,
416075,
416106,
425698,
427825,
429238,
430146,
434267,
436653,
436685,
437545,
438951,
452025,
453352,
453789,
453795,
453805,
453806,
456471,
456678,
462293,
469729,
1213284,
1225971,
1226643,
1232551,
1233431,
1241798,
1256372,
1257743,
1260213,
1272354,
1274960,
1290539,
1305954,
},
["Player Farm - Summon Wiggling Mogu Pumpkin"] = {
123457,
},
["Player Farm - Summon Wild Mogu Pumpkin"] = {
123458,
},
["Cho beschwören"] = {
123464,
123630,
123932,
460936,
465799,
466137,
469064,
473781,
474134,
1215620,
},
["Bern brechen"] = {
123469,
123786,
124106,
},
["Intensivieren"] = {
123470,
123471,
132254,
},
["Überwältigender Angriff"] = {
123474,
252331,
},
["Player Farm - Summon Tangled Mogu Pumpkin"] = {
123478,
},
["Korven den Ersten beschwören"] = {
123479,
123677,
},
["Geisterernte"] = {
123480,
123559,
},
["Mantisklingen beschwören"] = {
123482,
},
["Mantid Blades Visual"] = {
123484,
},
["Mogukürbis pflanzen"] = {
123485,
},
["Mogukürbissamen auswerfen"] = {
123486,
},
["Kieferzerschmetterer"] = {
123490,
},
["Wirbelsturmrüstung"] = {
123491,
},
["Schützen"] = {
123493,
123494,
130589,
130590,
130592,
},
["Sturmwinde"] = {
123497,
368463,
376726,
376728,
376729,
376730,
376732,
389600,
389617,
389633,
389962,
389967,
390176,
390182,
390187,
390202,
394066,
395187,
1306116,
},
["Lebendiger Bern"] = {
123498,
123501,
291556,
},
["Unsterbliche Hingabe"] = {
123502,
1291727,
},
["Bernückstände"] = {
123503,
},
["Schallentladung"] = {
123504,
123506,
123591,
123592,
123593,
123594,
},
["Gu Cloudstrike Teleport Cosmetic"] = {
123507,
},
["Dominierten Pandaren beschwören"] = {
123511,
125149,
},
["Runty Visual: Red Blossom Leek"] = {
123512,
},
["Player Farm - Summon Alluring Red Blossom Leek"] = {
123513,
},
["Trigger Controlled Pandaren Freedom"] = {
123515,
},
["Winterblütenbaum ernten"] = {
123516,
},
["Player Farm - Summon Bursting Red Blossom Leek"] = {
123517,
},
["Player Farm - Summon Growing Red Blossom Leek"] = {
123518,
},
["Controlled Pandaren Freedom Credit"] = {
123519,
},
["Player Farm - Summon Infested Red Blossom Leek"] = {
123520,
},
["Player Farm - Summon Parched Red Blossom Leek"] = {
123521,
},
["Fetten Rotblütenlauch ernten"] = {
123522,
},
["Player Farm - Summon Plump Red Blossom Leek"] = {
123523,
},
["Rotblütenlauch ernten"] = {
123524,
},
["Player Farm - Summon Ripe Red Blossom Leek"] = {
123525,
},
["Player Farm - Summon Runty Red Blossom Leek"] = {
123526,
},
["Player Farm - Summon Smothered Red Blossom Leek"] = {
123527,
},
["Player Farm - Summon Tangled Red Blossom Leek"] = {
123528,
},
["Player Farm - Summon Wiggling Red Blossom Leek"] = {
123529,
},
["Auf Kypari Vos abstimmen"] = {
123531,
},
["Player Farm - Summon Wild Red Blossom Leek"] = {
123532,
},
["Rotblütenlauch pflanzen"] = {
123535,
},
["Rotblütenlauchsamen auswerfen"] = {
123537,
},
["Futter für die Bestie"] = {
123539,
},
["Runty Visual: Pink Turnip"] = {
123541,
},
["QA Test -100% Focus Regen"] = {
123543,
},
["Monolith 02 Master"] = {
123544,
},
["Monolith 02 Kill Credit"] = {
123546,
},
["Spirit Spiral Visual"] = {
123547,
},
["Rosa Rübe ernten"] = {
123548,
},
["Fette rosa Rübe ernten"] = {
123549,
},
["Player Farm - Summon Alluring Pink Turnip"] = {
123550,
},
["Player Farm - Summon Bursting Pink Turnip"] = {
123551,
},
["Player Farm - Summon Growing Pink Turnip"] = {
123552,
},
["Player Farm - Summon Infested Pink Turnip"] = {
123553,
},
["Player Farm - Summon Parched Pink Turnip"] = {
123554,
},
["Player Farm - Summon Plump Pink Turnip"] = {
123555,
},
["Player Farm - Summon Ripe Pink Turnip"] = {
123556,
},
["Player Farm - Summon Runty Pink Turnip"] = {
123557,
},
["Player Farm - Summon Smothered Pink Turnip"] = {
123558,
},
["Player Farm - Summon Tangled Pink Turnip"] = {
123560,
},
["Player Farm - Summon Wiggling Pink Turnip"] = {
123561,
},
["Player Farm - Summon Wild Pink Turnip"] = {
123562,
},
["Floating Vortex Effect"] = {
123563,
},
["Bernmutation"] = {
123564,
128035,
128043,
},
["Rosa Rübe pflanzen"] = {
123565,
},
["Rosa Rübensamen auswerfen"] = {
123566,
},
["Weiße Rübensamen auswerfen"] = {
123567,
},
["Weiße Rübe pflanzen"] = {
123568,
},
["Runty Visual: White Turnip"] = {
123569,
},
["Weiße Rübe ernten"] = {
123570,
},
["Fette weiße Rübe ernten"] = {
123571,
},
["Player Farm - Summon Alluring White Turnip"] = {
123572,
},
["Player Farm - Summon Bursting White Turnip"] = {
123573,
},
["Player Farm - Summon Growing White Turnip"] = {
123574,
},
["Player Farm - Summon Infested White Turnip"] = {
123575,
},
["Player Farm - Summon Parched White Turnip"] = {
123576,
},
["Player Farm - Summon Plump White Turnip"] = {
123577,
},
["Player Farm - Summon Ripe White Turnip"] = {
123578,
},
["Player Farm - Summon Runty White Turnip"] = {
123579,
},
["Player Farm - Summon Smothered White Turnip"] = {
123580,
},
["Player Farm - Summon Tangled White Turnip"] = {
123581,
},
["Player Farm - Summon Wiggling White Turnip"] = {
123582,
},
["Player Farm - Summon Wild White Turnip"] = {
123583,
},
["Summon Blue Puzzle Rune"] = {
123587,
},
["Monolith 01 Master"] = {
123589,
},
["Monolith 03 Master"] = {
123590,
},
["Summon Red Puzzle Rune"] = {
123595,
},
["Entfesselter Sturm"] = {
123597,
123598,
123599,
123600,
123616,
123639,
123640,
123643,
123644,
123645,
123805,
123814,
123815,
123820,
124023,
124024,
124025,
124033,
124305,
124324,
124783,
124785,
130908,
190782,
190783,
471382,
471394,
1252373,
1252413,
1262713,
1262761,
1262830,
},
["Summon Fung's Kite (Red)"] = {
123601,
},
["Sauroksprung"] = {
123603,
136448,
136453,
136454,
136455,
136456,
136457,
136458,
136459,
136460,
},
["Monolith 02 Stun"] = {
123606,
},
["Rückkehr nach Halbhügel"] = {
123608,
147511,
},
["Neu formen"] = {
123609,
150540,
428269,
},
["Summon Fung's Kite (Blue)"] = {
123611,
},
["Cancel Blue Rune Stack"] = {
123612,
},
["Runenschaltung"] = {
123613,
349813,
435211,
435255,
},
["Summon Fung's Kite (Yellow)"] = {
123614,
},
["Cosmetic - Earth Channel Unburrying (Omni w/World effects)"] = {
123615,
287100,
},
["Summon Fung's Kite (Green)"] = {
123617,
},
["Letzte Momente"] = {
123619,
},
["Umwölktes Abbild"] = {
123620,
},
["Eifriger Ansturm"] = {
123622,
123626,
123638,
},
["Ping Cho - Monolith 02"] = {
123623,
},
["Umwölkter Einschlag"] = {
123625,
},
["Purifying Brew Cosmetic"] = {
123631,
},
["Super Purifying Brew Cosmetic"] = {
123634,
},
["Super-Blackout-Tritt"] = {
123635,
},
["Shuffle Cosmetic"] = {
123636,
},
["Super Guard Cosmetic"] = {
123637,
},
["Despawn Korven"] = {
123641,
},
["Elusive Brew Cosmetic"] = {
123642,
},
["Kolbenkracher"] = {
123649,
282900,
282942,
282943,
},
["Dampen Harm Cosmetic"] = {
123653,
},
["Traumatischer Schlag"] = {
123655,
},
["Dizzying Haze Cosmetic"] = {
123656,
},
["Breath of Fire Cosmetic"] = {
123657,
},
["Ox Statue Shield Cosmetic"] = {
123658,
},
["Keg Smash Cosmetic"] = {
123662,
},
["Summon Thunder Cleft Conversation Bunny 1"] = {
123666,
},
["Summon Thunder Cleft Conversation Bunny 2"] = {
123672,
},
["Bernrückstände"] = {
123674,
},
["Invisibility Detection 11"] = {
123675,
},
["Invisibility Detection 29"] = {
123678,
},
["Objekt Uraltes Moguartefakt erzeugen"] = {
123681,
},
["Open Anim, Freeze on Final Frame"] = {
123683,
},
["Demon Creator Update Auras and Phases"] = {
123684,
},
["Der Familenstab"] = {
123691,
},
["Seuche entziehen"] = {
123693,
123694,
},
["Kriegswagen abfeuern"] = {
123700,
},
["Ätzenden Teer aufräumen"] = {
123701,
},
["Schallimpuls"] = {
123703,
123704,
124673,
143226,
143227,
143228,
143229,
143230,
143231,
143232,
143233,
143234,
143236,
143237,
143238,
143240,
151407,
151429,
151454,
153214,
},
["Unheimlicher Nebel"] = {
123705,
123712,
123797,
},
["Augen der Kaiserin"] = {
123707,
},
["Entsättigen"] = {
123708,
124663,
125650,
129290,
129291,
129292,
164429,
326120,
},
["Mazus Atem"] = {
123709,
123710,
},
["Diener der Kaiserin"] = {
123713,
123723,
},
["Das Licht des Tages"] = {
123716,
123717,
123816,
131988,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["Daggle Sprengschreiter beschwören"] = {
123724,
},
["Script Cast Family Tree Spell"] = {
123732,
},
["Summon Whispercloud's Balloon -> Vehicle"] = {
123734,
},
["Kreischen des Grauens"] = {
123735,
248831,
466063,
},
["Kreischwellen des Grauens"] = {
123743,
},
["Tigertempelgong schlagen"] = {
123744,
},
["Orcs sehen"] = {
123749,
},
["Untote sehen"] = {
123751,
},
["Tauren sehen"] = {
123752,
},
["Troll sehen"] = {
123753,
},
["Blutelfen sehen"] = {
123754,
},
["Goblin sehen"] = {
123755,
},
["Pandaren sehen"] = {
123756,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Down)"] = {
123758,
},
["Script See Invis - Race Specific"] = {
123759,
},
["+1 Manatee"] = {
123760,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Up)"] = {
123769,
},
["Goldenes Saatgut pflanzen"] = {
123771,
},
["Samen des harmonischen Saatguts pflanzen"] = {
123772,
},
["Schlangenwurzsamen pflanzen"] = {
123773,
},
["Rätselhafte Samen pflanzen"] = {
123774,
},
["Magieknollensamen pflanzen"] = {
123775,
},
["Sojabohnensamen pflanzen"] = {
123776,
},
["Ominösen Samen pflanzen"] = {
123777,
},
["Übelrübe"] = {
123778,
},
["Glyphe 'Feuerspur'"] = {
123779,
123781,
},
["Feuerspur"] = {
123780,
197521,
231911,
231912,
293594,
376754,
376756,
388728,
388759,
},
["Herbstblütenbaum pflanzen"] = {
123782,
},
["Fässer auf einem Schiff"] = {
123783,
},
["Rote Grille"] = {
123784,
},
["Break Amber: Summon Amber"] = {
123785,
124105,
},
["Schreckensschrei"] = {
123788,
123792,
242724,
282690,
303543,
},
["Arena betreten"] = {
123789,
165271,
326132,
},
["Gesang der Kaiserin"] = {
123790,
123791,
123793,
127551,
130133,
132236,
218263,
314304,
314305,
314306,
},
["Trigger Lightning Trap"] = {
123800,
},
["Frühlingsbummler"] = {
123806,
},
["Pheromone der Leidenschaft"] = {
123811,
123812,
123833,
124018,
},
["Sha-Energie"] = {
123819,
125296,
125464,
145809,
145810,
437544,
},
["Statue Frozen Kneel"] = {
123821,
},
["Statue Frozen Ready2H"] = {
123822,
},
["Statue Frozen Ready2HL"] = {
123823,
},
["Statue Frozen ReadyBow"] = {
123824,
},
["Statue Frozen Sheath"] = {
123825,
},
["Statue Frozen Special 2H, Ver 1"] = {
123826,
},
["Statue Frozen Special 2H, Ver 2"] = {
123827,
},
["FX Test - Missile - Target"] = {
123828,
},
["Damaged Threat Copy"] = {
123834,
123835,
},
["Vizier Death Line State"] = {
123837,
},
["Jungtierinfusor"] = {
123838,
},
["Herz der Angst"] = {
123840,
123845,
123846,
125638,
125639,
130680,
},
["Vizier Death Line 1"] = {
123841,
},
["Jungtier krümmen"] = {
123842,
},
["Vizier Death Line 2"] = {
123843,
},
["Vizier Death Line 3"] = {
123844,
},
["Zerfleischungsangriff"] = {
123849,
123985,
123988,
344922,
344950,
344951,
446533,
446535,
446537,
1302645,
1302649,
1302658,
},
["Fleischfresser der Salzschuppen beschwören"] = {
123850,
},
["Zermalmender Ansturm"] = {
123851,
159015,
159025,
159027,
160244,
160245,
160246,
163236,
175920,
175924,
176526,
176527,
176528,
262493,
262500,
262506,
278751,
278824,
278826,
299212,
302221,
302223,
302232,
302236,
436271,
447128,
447130,
447148,
447172,
447177,
465006,
465011,
},
["Durchbohrt"] = {
123852,
124015,
136445,
136761,
360775,
368401,
},
["Immolate Visual Silent"] = {
123853,
},
["Cosmetic - On Fire - Silent"] = {
123855,
},
["Cosmetic - Flame Patch - Small"] = {
123859,
},
["Smoke From Fire Fast - Small"] = {
123860,
},
["Nach Muscheln graben"] = {
123864,
},
["Jungtierhüpfer"] = {
123872,
},
["Glutnetz-Spinnennester verbrennen"] = {
123873,
123878,
123879,
123881,
},
["Farm Magic Dust Poof"] = {
123880,
},
["Bernskorpion"] = {
123886,
},
["Goat Twitch Trigger"] = {
123887,
},
["Bo's Rejuvenating Mist Check Aura"] = {
123888,
},
["Bo's Rejuvenating Mist Check Aura Ping"] = {
123889,
},
["Frühlingsblütenbaum pflanzen"] = {
123890,
},
["Winterblütenbaum pflanzen"] = {
123891,
},
["Herbstblütensetzling pflanzen"] = {
123892,
},
["Frühlingsblütensamen pflanzen"] = {
123893,
},
["Winterblütensetzling pflanzen"] = {
123894,
},
["Kyparitsamen pflanzen"] = {
123895,
},
["Summon Shomi (Balloon Ride)"] = {
123896,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["Trigger Shomi Ruins Response"] = {
123899,
},
["Xuen den Weißen Tiger beschwören"] = {
123904,
331643,
358518,
},
["Sprite Sit"] = {
123906,
},
["Statue Frozen SitGround"] = {
123907,
},
["Face Snake"] = {
123909,
},
["Achievement Updater"] = {
123910,
123912,
},
["Gesichtsfresserschlangenfalle"] = {
123913,
},
["Treantzorn"] = {
123914,
},
["Locker werden"] = {
123915,
},
["Trägdampffalle"] = {
123917,
},
["See Painting - Sexy"] = {
123919,
},
["See Painting - Abstract"] = {
123920,
},
["See Painting - Hero"] = {
123921,
},
["Steinkreisel"] = {
123928,
123929,
},
["Übellaunig"] = {
123933,
},
["Barrel Explosion Periodic Trigger"] = {
123935,
},
["Banane zurückbringen"] = {
123942,
},
["Blasting Barrel (Kick Me Visual)"] = {
123943,
},
["Fütterung"] = {
123945,
204449,
468237,
1271289,
},
["Vögel beendet"] = {
123946,
},
["Desaturate 100%"] = {
123948,
},
["Vogelfutter werfen"] = {
123949,
},
["Wasserkugel schrumpfen"] = {
123950,
},
["Spawn Water Globe"] = {
123953,
},
["Fear Self Forever"] = {
123954,
},
["Flammenlinie"] = {
123959,
123960,
288288,
288291,
},
["Cosmetic - Kneel and Use"] = {
123964,
230497,
281448,
},
["Flammende Schneise"] = {
123968,
123969,
123970,
123972,
123973,
123976,
},
["Wegbrand"] = {
123971,
123975,
123977,
},
["Mod Scale 95-120%"] = {
123978,
127595,
127596,
191450,
},
["Unheil"] = {
123981,
1248726,
1328164,
1328184,
1328197,
1328199,
1328202,
1328204,
1328250,
},
["Ho-zen-Fraktionsset"] = {
123984,
124141,
},
["Chistoß"] = {
123986,
125817,
130654,
148135,
148729,
207533,
260535,
261682,
353938,
460485,
460490,
461404,
},
["AI Cast Hozen Faction"] = {
123989,
},
["Garalon Cosmetic Intro"] = {
123991,
},
["Azurwolkenschlange"] = {
123992,
},
["Goldwolkenschlange"] = {
123993,
},
["Knisternder Tigerblitz"] = {
123996,
125930,
125932,
},
["Wildes Spalten"] = {
123997,
123998,
369563,
395753,
},
["Crackling Tiger Lightning Driver"] = {
123999,
},
["Winziger Goldfisch"] = {
124000,
},
["Ho-zen-Töter"] = {
124001,
124013,
},
["Test - Holy Avenger Cosmetic"] = {
124006,
},
["Tigersprung"] = {
124007,
128272,
128273,
163162,
},
["Ping Mogu Statue Mount Bunny"] = {
124008,
},
["Mogu Statue Falling Dust Explosion"] = {
124016,
136700,
},
["Mogu Statue Falling Start"] = {
124020,
136699,
},
["Mogu Statue Dummy Ping"] = {
124021,
},
["Storm Unleashed Ride Me"] = {
124026,
124027,
124258,
},
["Zwingzangensuppe"] = {
124029,
},
["Krasarangbeignets"] = {
124032,
},
["+8 Angelfertigkeit"] = {
124034,
},
["Rafting Visual, Fishing Barrel"] = {
124035,
},
["Anglerfloß"] = {
124036,
},
["Quest - Kun-Lai - Move Player Back to Start Point (halfway)"] = {
124037,
},
["Teich aufwühlen"] = {
124039,
},
["Create Fire Trap Area Trigger"] = {
124042,
},
["Create Lightning Trap Area Trigger"] = {
124043,
},
["Create Cloud Trap Area Trigger"] = {
124045,
},
["Create Arrow Trap Area Trigger"] = {
124046,
},
["Ginsengtee"] = {
124052,
},
["Jadehexenbräu"] = {
124053,
},
["Wahnsinniges Brauerfrühstück"] = {
124054,
},
["Pheromone Cant Be Hit Aura"] = {
124056,
},
["Quest - Start Post-Barrel Yaungol Boss Scene"] = {
124057,
},
["Quest - Start Scene Event on Objective Completion"] = {
124059,
},
["Quest - End Post-Barrel Boss Cutscene"] = {
124063,
},
["Cosmetic - Reading Pandaren Book"] = {
124064,
},
["Catapult Channel"] = {
124067,
},
["Tapferer Verteidiger"] = {
124071,
395182,
},
["Durchwehen"] = {
124072,
171180,
171183,
},
["Update Zone Auras and Phase Shift on Tap List"] = {
124074,
},
["DEBUG - Evaluate Condition"] = {
124076,
125338,
},
["Cosmetic - Camera State Visual"] = {
124078,
},
["Dawn's Blossom Conversation Starter 1"] = {
124079,
},
["Zenimpuls"] = {
124081,
198487,
388609,
388668,
405426,
405430,
405441,
446326,
446334,
},
["Dawn's Blossom Conversation Starter 2"] = {
124082,
},
["Catapult Precast"] = {
124083,
},
["Zephyr beschwören"] = {
124085,
},
["Summon Curious Cub 1"] = {
124088,
},
["Sha-Rüstungsset"] = {
124091,
124628,
},
["Klebeharz"] = {
124092,
124095,
124097,
124310,
124695,
124706,
124748,
127875,
},
["Cosmetic - Pandaren Drink PA Gourd"] = {
124093,
},
["Interessierte Jungtiere"] = {
124094,
},
["Quest - Summon Ban's Balloon"] = {
124096,
},
["Test Project"] = {
124102,
},
["Zandalari Behemoth Kill Credit"] = {
124103,
},
["Ping Nazgrim"] = {
124109,
131591,
132358,
132405,
132619,
},
["Ping Nazgrim 02"] = {
124110,
},
["Quest - Kun-Lai Summit - Cancel Baloon Ride"] = {
124111,
},
["See Quest Invisibility 16"] = {
124113,
},
["Lorewalker Cho Tracking Quest Flagged"] = {
124114,
},
["Gekräftigte Beinrüstung"] = {
124116,
124125,
},
["Sha Can Awe: Despawn Anduin Guardian"] = {
124117,
},
["Sha-berührte Beinrüstung"] = {
124118,
124124,
},
["Brutale Beinrüstung"] = {
124119,
124126,
},
["Schmiedwaffe anzeigen"] = {
124120,
},
["Kugelerschöpfung"] = {
124121,
},
["Quest - Kun-Lai Summit - Despawn Balloon"] = {
124122,
},
["Quest - Teleport Player to Vehicle Dest"] = {
124123,
},
["Summon Curious Cub 2"] = {
124130,
},
["Summon Curious Cub 3"] = {
124131,
},
["Summon Curious Cub 4"] = {
124132,
},
["Summon Curious Cub 5"] = {
124133,
},
["Leben neu formen"] = {
124136,
},
["Rucksackstatus"] = {
124143,
},
["Test Summon Current Area"] = {
124144,
},
["Emote Shout (No Sheathe)"] = {
124145,
},
["Cosmetic - Snowshoe on Foot"] = {
124148,
},
["Kochrezept"] = {
124149,
},
["Kleiner wilder Shed-Ling"] = {
124152,
130800,
},
["Gesichtshieb"] = {
124156,
},
["Tenwu beschwören"] = {
124157,
},
["Schurkenschleier"] = {
124165,
},
["Assassinenschleier"] = {
124166,
},
["Tarnung der Wukao"] = {
124167,
},
["Exhausted Villagers Action Trigger"] = {
124168,
},
["Tenwu auswählen"] = {
124169,
},
["Taoshi auswählen"] = {
124170,
},
["Nurong auswählen"] = {
124171,
},
["Wille der Kaiserin"] = {
124172,
124173,
},
["Shao-Tien-Zelt verbrennen"] = {
124174,
},
["Spearthrower Cosmetic"] = {
124177,
},
["Shao-Tien-Käfig öffnen"] = {
124178,
},
["Trigger Shomi Ruins Response 01"] = {
124179,
},
["+4 Kürschnerei"] = {
124181,
},
["Zorneshast"] = {
124182,
124183,
124186,
124187,
124192,
368406,
368408,
},
["Summon Golden Lotus Captive, 2HL"] = {
124189,
},
["Vorräte beschwören"] = {
124191,
279143,
},
["Summon Golden Lotus Captive, Sword/Shield"] = {
124193,
},
["Summon Golden Lotus Captive, Healer"] = {
124194,
},
["Summon Golden Lotus Captive, Archer"] = {
124195,
},
["Despawn Spawned Captive"] = {
124203,
},
["Affenmönchhut"] = {
124204,
},
["Rückkehr nach Klaxxi'vess"] = {
124206,
128697,
128698,
},
["Cosmetic - Rope (Base -> LeftHand, Demon Creator)"] = {
124209,
},
["Stampfreiskuchen"] = {
124223,
},
["Yakmilchquark"] = {
124224,
},
["Gerösteter Trockenfisch"] = {
124225,
},
["Getrocknete Pfirsiche"] = {
124226,
},
["Getrocknete Nadelpilze"] = {
124227,
},
["Gekochte Seidenraupenpuppe"] = {
124228,
},
["Anko-Daifuku"] = {
124229,
},
["Scharf gewürzter Joghurt"] = {
124230,
},
["Grünes Fischcurry"] = {
124231,
},
["Pfirsichpastete"] = {
124232,
},
["Blanchierte Nadelpilze"] = {
124233,
},
["Hühnchenspieß mit Erdnusssoße"] = {
124234,
},
["Mitreißend"] = {
124236,
},
["Retter von Kun-Lai"] = {
124251,
},
["Xaril den vergifteten Geist beschwören"] = {
124256,
124435,
},
["Flammenbeschwörung"] = {
124260,
124270,
124284,
124286,
},
["Sra'vess-Rauch"] = {
124272,
},
["Schwere Staffelung"] = {
124273,
},
["Moderate Staffelung"] = {
124274,
},
["Leichte Staffelung"] = {
124275,
},
["Toya beschwören"] = {
124276,
},
["Sra'vess Smoke, Small"] = {
124279,
},
["Transformation aufheben"] = {
124281,
},
["Phiole trinken"] = {
124282,
124298,
124299,
315780,
315782,
315783,
315784,
315785,
},
["Heimtückische Stöße"] = {
124292,
124296,
},
["Zornesbrüllen"] = {
124297,
128106,
},
["Gasbombe platzieren"] = {
124301,
},
["Hui-Knöchel"] = {
124303,
},
["Hees Giftfalle"] = {
124308,
},
["Berserkerbrüllen"] = {
124309,
},
["Kargesh-Klananführer"] = {
124311,
},
["Referee Spawn Spell"] = {
124313,
},
["He's Poison Trap Credit"] = {
124314,
},
["Gasbombenrauch"] = {
124316,
},
["Großes Springen"] = {
124319,
124322,
124666,
384529,
384531,
384558,
454527,
},
["Auge einsammeln"] = {
124323,
},
["Zum Mogu'shanpalast teleportieren"] = {
124325,
124328,
},
["Sumpflauererauge erschaffen"] = {
124329,
},
["Pandaren Fish Trap"] = {
124332,
},
["Animiert"] = {
124338,
},
["Shado-Pan-Sprengstoff platzieren"] = {
124340,
124369,
124370,
124371,
124391,
124392,
124393,
124394,
},
["Explode Statue A"] = {
124343,
},
["Berntopf beschwören"] = {
124344,
124364,
},
["Fliegender Steinbrocken"] = {
124345,
124346,
124358,
124361,
},
["Drachenkanonenflammen"] = {
124347,
},
["Bernstrom"] = {
124348,
},
["+4 Bergbau"] = {
124349,
},
["+3 Bergbau, Kürschnerei und Kräuterkunde"] = {
124351,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["+4 Kräuterkunde"] = {
124353,
},
["Sap Extractor"] = {
124354,
},
["Geisthafter Bergbau"] = {
124357,
124360,
},
["Fliegender Bernbrocken"] = {
124362,
},
["Schmutzig"] = {
124368,
464536,
1222245,
},
["Explode Statue B"] = {
124372,
},
["Explode Statue C"] = {
124373,
},
["Explode Statue D"] = {
124375,
},
["Quirbelwind"] = {
124378,
124380,
},
["Ältesten Hou beschwören"] = {
124383,
},
["Älteste Chi beschwören"] = {
124384,
},
["Anglers Wharf - Saurok Camp - Panda Help AOE"] = {
124385,
},
["Hozen Tiger Summon"] = {
124386,
},
["Mordstritt"] = {
124387,
},
["Explode Tank A"] = {
124395,
},
["Explode Tank B"] = {
124396,
},
["Explode Tank C"] = {
124397,
},
["Explode Tank D"] = {
124398,
},
["Fliegende Panzerfront"] = {
124399,
124404,
},
["Fliegende Panzermitte"] = {
124400,
124405,
},
["Fliegende Panzernachhut"] = {
124401,
124406,
},
["Fliegendes Panzerrad"] = {
124402,
124407,
},
["Set Glyph"] = {
124403,
},
["Donnernde Jadewolkenschlange"] = {
124408,
},
["Enemies At Our Door - Abandon Clean Up"] = {
124410,
},
["Blaues Signalleuchtfeuer"] = {
124411,
},
["Enemies At Our Door - Abandon Clean Up (Summon)"] = {
124413,
},
["Ignore Combat Until Hit by Player or Pet"] = {
124418,
},
["Trigger Shom Whisper"] = {
124419,
},
["Combat Attack Unarmed"] = {
124421,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 1"] = {
124422,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 2"] = {
124423,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 3"] = {
124424,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 4"] = {
124426,
},
["Mjampignonstaub"] = {
124427,
},
["Periodic Grookin Ping"] = {
124437,
},
["Ping Grookin"] = {
124438,
},
["Dämonisches Verbrennen"] = {
124472,
128658,
179096,
},
["Chaosregen"] = {
124473,
124474,
181226,
182225,
185275,
185276,
186041,
186042,
187107,
187108,
187244,
189213,
189953,
190002,
190003,
190051,
190052,
190053,
205628,
220942,
220943,
232538,
266086,
266087,
360596,
360597,
360600,
360606,
360638,
363796,
363811,
},
["Zenfokus"] = {
124487,
124488,
209583,
},
["Rastlose Verfolgung"] = {
124489,
125127,
},
["Auge der Kaiserin zertreten"] = {
124493,
},
["Eye of Empress Stealth"] = {
124496,
},
["Ping Target"] = {
124498,
193866,
241831,
327211,
330955,
333014,
344492,
},
["Eye of Empress Pheromone Trail"] = {
124499,
},
["Ping Paratrooper"] = {
124500,
},
["Gabe des Ochsen"] = {
124502,
124503,
124506,
124507,
178173,
213458,
213460,
213464,
213816,
214416,
214417,
214418,
214420,
219556,
},
["Hawk SitGround"] = {
124504,
},
["Regelmäßig anwenden"] = {
124509,
},
["Kohlenbeckenfeuer"] = {
124510,
124512,
124513,
},
["Kohlenbeckenfeuer austreten"] = {
124511,
},
["Fackel!"] = {
124514,
},
["Schnabelfeuer"] = {
124515,
},
["Schnabelschlag"] = {
124516,
},
["Nadeltorpedo"] = {
124517,
124522,
},
["Summon Brazier Fire"] = {
124518,
},
["Pheromonfährtensuche"] = {
124519,
124688,
},
["Pheromone Tracking Proc Aura"] = {
124520,
},
["Leuchtender Edelstein"] = {
124524,
},
["Gestohlenes Fass von Nebelhauch beschwören"] = {
124525,
},
["Geheimer Verteidigungsmechanismus"] = {
124527,
},
["Kohlenbeckenfeuer löschen"] = {
124528,
},
["Eisenmantis"] = {
124529,
},
["Captain Jack Summon Hozen"] = {
124530,
},
["Klingen abstellen"] = {
124531,
124534,
124540,
},
["Ho-zen zerstören"] = {
124533,
},
["Red Bang: Captain Jack"] = {
124535,
},
["Generic Mod Aura Vision Detection - Quest Zone-Specific 01"] = {
124536,
},
["Mechanismus aktivieren"] = {
124537,
},
["Trigger Shield Throw Away"] = {
124545,
},
["Zwielichtdrache des kataklysmischen Gladiators"] = {
124550,
},
["Mal von Skeer"] = {
124555,
},
["Betrunkener Tiefschlaf"] = {
124557,
},
["Urzeitliche Beinverstärkung"] = {
124559,
124564,
124567,
},
["Drakonische Beinverstärkung"] = {
124561,
124566,
124569,
},
["Schwere Beinverstärkung"] = {
124563,
124565,
124568,
},
["Verteidigungseinrichtung"] = {
124570,
},
["Nebelbalghelm"] = {
124571,
},
["Nebelbalgschultern"] = {
124572,
},
["Nebelbalgbrustschutz"] = {
124573,
},
["Nebelbalghandschuhe"] = {
124574,
},
["Nebelbalggamaschen"] = {
124575,
},
["Nebelbalgarmschienen"] = {
124576,
},
["Nebelbalgstiefel"] = {
124577,
},
["Nebelbalggürtel"] = {
124578,
},
["Sturmschuppenhelm"] = {
124579,
},
["Sturmschuppenschultern"] = {
124580,
},
["Sturmschuppenbrustschutz"] = {
124581,
},
["Sturmschuppenhandschuhe"] = {
124582,
},
["Sturmschuppengamaschen"] = {
124583,
},
["Sturmschuppenarmschienen"] = {
124584,
},
["Sturmschuppenstiefel"] = {
124585,
},
["Sturmschuppengürtel"] = {
124586,
},
["Wyrmbalghelm des Rivalen"] = {
124587,
},
["Wyrmbalgschultern des Rivalen"] = {
124588,
},
["Wyrmbalgbrustschutz des Rivalen"] = {
124589,
},
["Wyrmbalghandschuhe des Rivalen"] = {
124590,
},
["Wyrmbalggamaschen des Rivalen"] = {
124591,
},
["Wyrmbalgarmschienen des Rivalen"] = {
124592,
},
["Wyrmbalgstiefel des Rivalen"] = {
124593,
},
["Wyrmbalggürtel des Rivalen"] = {
124594,
},
["Schuppenhelm des Rivalen"] = {
124595,
},
["Schuppenschultern des Rivalen"] = {
124596,
},
["Schuppenbrustschutz des Rivalen"] = {
124597,
},
["Schuppenhandschuhe des Rivalen"] = {
124598,
},
["Schuppengamaschen des Rivalen"] = {
124599,
},
["Schuppenarmschienen des Rivalen"] = {
124600,
},
["Schuppenstiefel des Rivalen"] = {
124601,
},
["Schuppengürtel des Rivalen"] = {
124602,
},
["Lederhelm des Rivalen"] = {
124603,
},
["Lederschultern des Rivalen"] = {
124604,
},
["Lederbrustschutz des Rivalen"] = {
124605,
},
["Lederhandschuhe des Rivalen"] = {
124606,
},
["Ledergamaschen des Rivalen"] = {
124607,
},
["Lederarmschienen des Rivalen"] = {
124608,
},
["Lederstiefel des Rivalen"] = {
124609,
},
["Ledergürtel des Rivalen"] = {
124610,
},
["Drachenschuppenhelm des Rivalen"] = {
124611,
},
["Drachenschuppenschultern des Rivalen"] = {
124612,
},
["Drachenschuppenbrustschutz des Rivalen"] = {
124613,
},
["Drachenschuppenhandschuhe des Rivalen"] = {
124614,
},
["Drachenschuppengamaschen des Rivalen"] = {
124615,
},
["Drachenschuppenarmschienen des Rivalen"] = {
124616,
},
["Drachenschuppenstiefel des Rivalen"] = {
124617,
},
["Drachenschuppengürtel des Rivalen"] = {
124618,
},
["Grauschattenbrustschutz"] = {
124619,
},
["Grauschattenhandschuhe"] = {
124620,
},
["Wildblutweste"] = {
124621,
},
["Wildbluthandschuhe"] = {
124622,
},
["Robe des Lebensbewahrers"] = {
124623,
},
["Handschuhe des Lebensbewahrers"] = {
124624,
},
["Brustschutz der irdenen Harmonie"] = {
124625,
},
["Handschuhe der irdenen Harmonie"] = {
124626,
},
["Nebelbalgtuch"] = {
124635,
},
["Sturmschuppentuch"] = {
124636,
},
["Schnellschlagumhang"] = {
124637,
},
["Brustschutz der Nemesis"] = {
124638,
},
["Handschuhe des Mörders"] = {
124639,
},
["Nachtfeuerrobe"] = {
124640,
},
["Lederhandschuhe mit Lebensrunen"] = {
124641,
},
["Sturmbrecherbrustschutz"] = {
124642,
},
["Blitzfäuste"] = {
124643,
},
["Gewandung von Blut und Knochen"] = {
124644,
},
["Handschuhe des Rabenfürsten"] = {
124645,
},
["Quest - General Trigger 1 to Farmhand QG"] = {
124646,
},
["Great Wall Corner B Destroyed"] = {
124656,
},
["Trank aus Mazus Atem"] = {
124657,
},
["Kaiserqilen"] = {
124659,
},
["Glückbringendes Qilenchen"] = {
124660,
},
["Mogugefängnisrune"] = {
124665,
129579,
},
["Sonic Pulse Visual"] = {
124668,
},
["Summon Sonic Pulse"] = {
124669,
},
["Boshaftes Ende"] = {
124674,
131409,
},
["Rope Beam State"] = {
124676,
},
["Great Wall Bonfire Dummy Flame"] = {
124677,
},
["Hacken"] = {
124678,
130406,
130521,
276887,
279039,
284232,
296260,
298693,
304630,
319906,
321874,
328799,
332836,
429910,
},
["Bernextrakt"] = {
124679,
},
["Einhüllender Nebel"] = {
124682,
209193,
212414,
227345,
231605,
274062,
317602,
344008,
344240,
},
["Verzehrender Hass"] = {
124683,
124685,
},
["Infiziert"] = {
124689,
124696,
182098,
202167,
266008,
388461,
},
["Reiner Hass"] = {
124690,
},
["Weg des Grills"] = {
124693,
124694,
145279,
},
["Krasarangwildbräu aufstellen"] = {
124697,
124703,
},
["Bernwurm beschwören"] = {
124699,
},
["Bernlarvensprung"] = {
124705,
},
["Nyan-Ti's Rainbow"] = {
124709,
},
["Hemmende Klingen"] = {
124710,
},
["Cancel Pheromone Tracking"] = {
124712,
},
["Hemmendes Gift"] = {
124715,
},
["Das Leuchtfeuer aktivieren"] = {
124718,
},
["Nyan-Ti's State"] = {
124719,
},
["Quest - Krasarang Wilds - Anglers Fishing - Summon Shark"] = {
124720,
},
["Schallemission"] = {
124729,
},
["Honig klauen!"] = {
124735,
},
["Quest - Kun-Lai Summit - Round 'em Up Dummy Aura"] = {
124740,
},
["Burrow Cosmetic"] = {
124752,
},
["Mantismine"] = {
124774,
124776,
124780,
124781,
124788,
126739,
},
["Krasarangwildbräu"] = {
124782,
124791,
124792,
124853,
},
["Double Phase Update! What does it mean?!"] = {
124784,
},
["Schattendetonation"] = {
124797,
124956,
124975,
232512,
232513,
232514,
},
["Gliederkneifer"] = {
124800,
},
["Matsch und Brei"] = {
124809,
},
["Massenzauberreflexion"] = {
124817,
172497,
},
["Regenerierendes Harz"] = {
124820,
},
["Giftdurchtränkte Rüstung"] = {
124821,
},
["Willen zerstören"] = {
124824,
},
["Bräuschlag"] = {
124825,
124828,
124830,
124831,
124834,
124848,
125263,
},
["Kaz'tik Force Cast on Player"] = {
124826,
},
["Giftschwaden"] = {
124827,
},
["Erschütternder Hieb"] = {
124829,
},
["Knöchelbiss"] = {
124832,
130306,
1217344,
1235245,
},
["Erfülltes Gift"] = {
124833,
},
["Klauenangriff"] = {
124839,
},
["Jungtier ärgern"] = {
124840,
},
["Dunkelheit ansammeln"] = {
124842,
124843,
124844,
},
["Kaltbissbrütlinge beschwören"] = {
124846,
},
["Verzehrender Schrecken"] = {
124847,
124849,
125459,
},
["By The Sea Abandon Clean Up Master"] = {
124852,
},
["Fass mit Feuerwerkskörpern"] = {
124858,
124901,
125035,
180802,
443461,
443465,
443475,
443478,
447369,
},
["Zersetzender Stich"] = {
124859,
384474,
},
["Regentanz"] = {
124860,
124864,
124866,
124867,
290250,
1264306,
1264316,
1264317,
1264318,
},
["Todesvisionen"] = {
124862,
124863,
124868,
140115,
140385,
154635,
154636,
},
["Fass mit Feuerwerkskörpern vorbereiten"] = {
124870,
124871,
124900,
},
["NEW The Mission: Summon Stealth Bomber 1"] = {
124898,
},
["Feuerwerksexplosion"] = {
124904,
},
["Sha der Angst"] = {
124905,
},
["Shao-Tien-Fackel"] = {
124906,
},
["Dachfeuer löschen"] = {
124907,
309357,
},
["Dachfeuer"] = {
124908,
126857,
},
["Grünes Glitzern"] = {
124909,
125143,
148188,
},
["Super-Chischlag"] = {
124910,
124911,
124914,
124970,
125267,
125337,
},
["Cosmetic - Drink On Ground"] = {
124918,
},
["Lorewalker Stage Effect - Gold Light"] = {
124919,
},
["Kaltbissbrütling beschwören"] = {
124920,
124921,
124922,
124923,
124924,
},
["Mortar Team Active Visual"] = {
124925,
},
["Bräu herstellen"] = {
124926,
},
["Sword Mount Special"] = {
124928,
},
["Grain Added Visual"] = {
124936,
},
["Water Added Visual"] = {
124937,
},
["Snot Added Visual"] = {
124941,
},
["Mortar Team Asleep Visual"] = {
124942,
},
["Mörsermannschaft"] = {
124943,
125280,
},
["Pandarenbräu"] = {
124950,
131798,
149021,
},
["Ekliger Speichel"] = {
124951,
},
["Speichelpfütze"] = {
124952,
124953,
},
["Fire Mortar Periodic Trigger"] = {
124957,
},
["Mörser abfeuern"] = {
124958,
124961,
},
["Crab Trap Visual"] = {
124959,
},
["Notfallboje der Nebelhüpfer"] = {
124960,
},
["Speichelpfütze Beschwören"] = {
124962,
},
["Mörserexplosion"] = {
124963,
144315,
144316,
144556,
145407,
146027,
148869,
148870,
148871,
148872,
156531,
159112,
159307,
160191,
},
["Uralte pandarische Angelrute geben"] = {
124964,
124973,
},
["Quest - Shadow Detonation Targetting"] = {
124965,
},
["Wache der Natur"] = {
124974,
124988,
124991,
199297,
},
["Titanenstärke"] = {
124976,
},
["Steam Visual"] = {
124978,
145209,
},
["Qilen beschwören"] = {
124980,
},
["Jade Forest Skybox"] = {
124985,
},
["Pulswellenemitter platzieren"] = {
124992,
125025,
125026,
},
["Great Wall Corner A Destroyed"] = {
124995,
},
["Rescue Cornerered Villager Ping"] = {
124996,
},
["Great Wall Corner C Destroyed"] = {
124999,
},
["Versklavte Ernter beschwören"] = {
125002,
},
["Versklavten Ernter beschwören"] = {
125003,
125006,
125007,
125008,
125009,
},
["Schallblitz"] = {
125011,
},
["Schnappklauenimbiss"] = {
125016,
},
["Die Frühlingsbummler"] = {
125019,
},
["Geschenk des Bern"] = {
125021,
},
["Dog Food: Kill Credit"] = {
125022,
},
["Pulswellenemitter"] = {
125027,
125029,
125284,
},
["Quest - Deep Breath Targetting"] = {
125031,
},
["Pulswelle"] = {
125032,
125034,
},
["Schildträger"] = {
125037,
125285,
157945,
},
["Deep Breath Effect"] = {
125040,
},
["Verteidigungsposition"] = {
125041,
298670,
420508,
1235831,
},
["Hol' die Beute!"] = {
125048,
125050,
125056,
},
["Drescherzähne ziehen"] = {
125055,
},
["Test - Exorcism Cosmetic"] = {
125057,
},
["Into the Mists CANCEL"] = {
125060,
},
["Schlangenfeger"] = {
125063,
125990,
},
["Kaz'tik den Manipulator beschwören"] = {
125064,
},
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["Kovok aufwecken"] = {
125066,
125636,
},
["Perfekt gekochte Fertignudeln"] = {
125067,
},
["Bern speien"] = {
125069,
125072,
},
["Gerösteter Gerstentee"] = {
125078,
},
["Perlmilchtee"] = {
125080,
},
["Netzwerfer"] = {
125082,
125086,
172775,
},
["Net Launcher Periodic"] = {
125083,
},
["Invasion Eures Geistes"] = {
125088,
},
["Bern versprühen"] = {
125093,
131655,
},
["Cancel Celestial Rain"] = {
125101,
},
["Taxi: East Temple to Grookin' Hill"] = {
125111,
},
["Mistweaver Event"] = {
125112,
},
["Pfirsich in Scheiben"] = {
125117,
},
["Nebelwirken"] = {
125118,
125125,
125128,
125272,
167732,
214921,
},
["Scharfer Lachs"] = {
125120,
},
["Wildgeflügelsuppe mit Ginseng"] = {
125121,
},
["Milchreis"] = {
125122,
},
["Scharfe Gemüsechips"] = {
125123,
},
["Qilenwirbel"] = {
125124,
},
["Quest - Shado-Pan Finale - Award Join Battle Credit"] = {
125131,
132765,
},
["Taxi: East Temple to Glassfin Village"] = {
125132,
},
["Uralte pandarische Holzfälleraxt geben"] = {
125134,
125135,
},
["Drecksschuppenjäger beschwören"] = {
125136,
},
["Kraft auf 100% setzen"] = {
125137,
307028,
},
["Drecksschuppenschamanen beschwören"] = {
125138,
},
["Drecksschuppenreißer beschwören"] = {
125139,
},
["Drecksschuppenschlächter beschwören"] = {
125140,
},
["Grillbankett"] = {
125141,
126492,
126532,
},
["Großes Grillbankett"] = {
125142,
126494,
},
["Stone Guard Bonus"] = {
125144,
},
["Stone Guard Loot"] = {
125145,
},
["Tenwus Entschlossenheit"] = {
125146,
125295,
},
["Springender Tigertritt"] = {
125152,
},
["Pandarisches Edelsteinschürfen"] = {
125153,
},
["Carrying Grouper"] = {
125157,
},
["Quest - Shado-Pan Finale - Update Zone Auras and Phase Shift to Tap List"] = {
125158,
},
["Dominated Pandaren Freedom Credit"] = {
125159,
},
["Quest - Shado-Pan Finale - Summon Induction Scene Bunny"] = {
125162,
},
["Uralter pandarischer Angelköder"] = {
125164,
},
["Köcher eines Bogenschützen von Zouchin"] = {
125165,
},
["Uralter pandarischer Angelglücksbringer"] = {
125167,
},
["Paragon Amber State"] = {
125175,
},
["Segen der Schlange"] = {
125178,
125261,
137290,
},
["Summon Villager 1"] = {
125181,
},
["Mächtiges Spalten"] = {
125182,
146605,
},
["Steppenläufer beschwören"] = {
125183,
},
["Summon Villager 2"] = {
125184,
},
["Schriftstück des Gifts"] = {
125185,
},
["Bonus Roll Test"] = {
125186,
},
["Schattennester-Megaschläger beschwören"] = {
125187,
},
["Forcecast Summon Megabrute"] = {
125190,
},
["Play Jade Forest Battle Movie"] = {
125191,
},
["Überbräu"] = {
125194,
125287,
},
["Brewmaster Bo Escort Started"] = {
125205,
},
["Zouchin Village Intro Tracking Quest Flagged"] = {
125208,
},
["Shomi Ruins Tracking"] = {
125210,
},
["Ich bin ein Schwachpunkt"] = {
125211,
},
["Trigger Shomi Beach Response 01"] = {
125213,
},
["Shomi Beach Tracking"] = {
125214,
},
["Trigger Shomi Strand Response 01"] = {
125216,
},
["Shomi Strand Tracking"] = {
125217,
},
["In Höhle"] = {
125235,
},
["Geisterstich"] = {
125236,
},
["Grummel in Panik"] = {
125239,
},
["Tear through reality"] = {
125240,
},
["Leerewolke"] = {
125241,
},
["Harpunenkanone"] = {
125243,
474540,
474544,
474548,
474550,
474634,
1213161,
1213286,
1213287,
1213311,
1213348,
},
["Leviathan Weak Point Hit Confirm Face"] = {
125246,
},
["Schriftrolle des Schriftrollenträgers"] = {
125247,
},
["Ban Bärenherz beschwören"] = {
125251,
},
["Rons's Test Misc"] = {
125255,
},
["Kafapresse übergeben"] = {
125264,
125266,
},
["Nehmt die Beute und lauft!"] = {
125265,
125772,
139812,
},
["Schriftstück der Zerstreuung"] = {
125274,
},
["Tadel der Agonie"] = {
125278,
},
["Netze werfen"] = {
125281,
},
["Kafa-Verstärkung"] = {
125282,
450669,
},
["Doppelklingenschlag"] = {
125286,
125288,
},
["Klammerfinger"] = {
125290,
},
["Sha Bombing Run Initialize"] = {
125294,
},
["Vorstoßen"] = {
125304,
125306,
125307,
237849,
238432,
382295,
382296,
426302,
},
["Leviathan Weak Point Hit Confirm Left"] = {
125308,
},
["Leviathan Weak Point Hit Confirm Right"] = {
125309,
},
["Mogu'shan Palace - Spotlight"] = {
125313,
},
["The Mariner's Revenge: Summon Mist-Hopper Jr."] = {
125319,
},
["Instakill Defense"] = {
125320,
},
["Bananerang"] = {
125321,
},
["Flinkflügelhinterhalt"] = {
125323,
125326,
276903,
276904,
},
["Leviathan Weak Point Hit Confirm Rear"] = {
125328,
},
["Yetikracher"] = {
125330,
125331,
},
["Quilen Reaction - Melee"] = {
125332,
},
["Quilen Aura - Melee"] = {
125333,
},
["Quilen Aura - Periodic Check for Players"] = {
125334,
},
["Quilen Aura - Periodically Check for Players"] = {
125335,
},
["Verstohlenheitsstil der Mantis"] = {
125336,
},
["Test - Crusader Strike Cosmetic"] = {
125339,
},
["Explodierendes Notfallfass"] = {
125341,
125342,
},
["Verschwinde, blinder Passagier!"] = {
125348,
},
["Übler Biss"] = {
125353,
251953,
1282244,
},
["Lehrling pandarischer Kochkünste"] = {
125354,
},
["Student of Pandaren Cooking 2"] = {
125356,
},
["Klebriger Speichel"] = {
125357,
125375,
336252,
436263,
439459,
439498,
439504,
441575,
},
["Speichelball"] = {
125358,
},
["Geistesschwächung"] = {
125360,
},
["Weg der Yaungol"] = {
125364,
125366,
},
["Erholung"] = {
125367,
125368,
189687,
248636,
255082,
271237,
278105,
278106,
298674,
307315,
328421,
338026,
375339,
375864,
1282865,
},
["Der Kun-Lai-Hammer"] = {
125369,
},
["Kun-Lai-Hammer"] = {
125371,
},
["Mishi beschwören"] = {
125374,
125747,
125796,
125812,
125821,
125944,
125952,
125966,
129254,
129260,
130259,
130549,
},
["Mishi Voluntary Exit - Blackout"] = {
125378,
},
["Fly and Invis"] = {
125380,
},
["Mishi Voluntary Exit - Master"] = {
125381,
},
["Raggis Ride Vehicle"] = {
125386,
},
["Qobis Axt"] = {
125395,
125401,
125412,
125414,
125416,
},
["QUAD Wield Fishing"] = {
125396,
},
["Sha Effects"] = {
125397,
},
["Burrow Charge - Pick a Target"] = {
125400,
},
["Feuerlinien"] = {
125404,
125405,
133610,
133611,
133614,
},
["Sha Portal Effects"] = {
125406,
},
["Bodensturm"] = {
125408,
433677,
433683,
433688,
433689,
433731,
434284,
435095,
439506,
448537,
1237195,
1237199,
},
["Summon Personal Crane 1"] = {
125411,
},
["Eine tapfere Truppe"] = {
125417,
125419,
125422,
125892,
128973,
},
["Ölfleck"] = {
125418,
125421,
196749,
196750,
196751,
266975,
266976,
266979,
266985,
278087,
278089,
278100,
293723,
338873,
413853,
459679,
459683,
459685,
467844,
468129,
1215673,
1215674,
1216332,
1216333,
1216441,
1218516,
},
["Summon Personal Crane 2"] = {
125420,
},
["Can Trim Tree"] = {
125423,
},
["Jadedurchdrungene Klinge übergeben"] = {
125424,
125425,
},
["Bernausstrahlung"] = {
125426,
125429,
},
["Berninfusion"] = {
125432,
},
["Can Paint Picture"] = {
125434,
},
["Can Feed Birds"] = {
125435,
},
["Chos Handfeuerwaffe"] = {
125437,
},
["Haustiere beleben"] = {
125439,
133994,
},
["Trigger Elder Chi"] = {
125442,
},
["Trigger Elder Hou"] = {
125443,
},
["Trigger Prisoner"] = {
125445,
},
["Interrogation Tracking"] = {
125447,
},
["Mantissprengstoff werfen"] = {
125448,
},
["Geistteilung"] = {
125450,
125615,
125616,
125617,
125618,
},
["Ultimative Verderbnis"] = {
125451,
},
["Katapultsprengstoff"] = {
125453,
},
["Geistbruchstück"] = {
125454,
},
["Reeltime Strategy: Summon Jiao Spawn"] = {
125455,
},
["Reverse Cast Copy Damage with Summons"] = {
125457,
},
["Leine ziehen"] = {
125460,
131712,
131715,
131718,
},
["Reeltime Strategy: AICast Tug Line 1"] = {
125461,
},
["Gesprengtes Portal"] = {
125463,
},
["Reeltime Strategy: General Trigger to Ju Lien"] = {
125465,
},
["Reeltime Strategy"] = {
125466,
},
["Root Self (Permanent)"] = {
125467,
},
["Reeltime Strategy: Objective Complete"] = {
125468,
},
["Lorewalker Cho Aura"] = {
125469,
},
["Eject Teleport  Boss Emote"] = {
125472,
},
["Delay Aura"] = {
125473,
},
["Eimer mit entflammbarem Öl"] = {
125475,
},
["Shado-Pan-Fackel"] = {
125476,
128944,
128996,
},
["Entflammbares Öl"] = {
125477,
},
["Sumpflilie pflücken"] = {
125479,
},
["Sengender Hieb"] = {
125480,
233228,
246444,
},
["Leuchtgarn"] = {
125487,
},
["Dunkles Glühen"] = {
125488,
},
["Brandstich"] = {
125490,
},
["Bratpfannenschlag"] = {
125494,
},
["Bernkugel"] = {
125498,
125501,
},
["Bernleuchtfeuer"] = {
125502,
},
["Rotation der Sterne"] = {
125504,
},
["Totale Bernichtung"] = {
125508,
},
["Tempo der Jinja"] = {
125509,
125510,
},
["Clear Riot Shield"] = {
125514,
},
["Summon Personal Gong"] = {
125515,
},
["Force Player to Summon Gong"] = {
125516,
},
["TAILORING TEMPLATE"] = {
125519,
},
["Windwollkapuze"] = {
125523,
},
["Windwollschultern"] = {
125524,
},
["Windwolltunika"] = {
125525,
},
["Windwollhandschuhe"] = {
125526,
},
["Windwollhosen"] = {
125527,
},
["Windwollarmschienen"] = {
125528,
},
["Windwollstiefel"] = {
125529,
},
["Windwollgürtel"] = {
125530,
},
["Seidene Gugel des Rivalen"] = {
125531,
},
["Seidene Amicia des Rivalen"] = {
125532,
},
["Seidenes Gewand des Rivalen"] = {
125533,
},
["Seidene Handwickel des Rivalen"] = {
125534,
},
["Seidene Hosen des Rivalen"] = {
125535,
},
["Seidene Manschetten des Rivalen"] = {
125536,
},
["Seidene Fußwickel des Rivalen"] = {
125537,
},
["Seidener Gürtel des Rivalen"] = {
125538,
},
["Satingugel des Rivalen"] = {
125539,
},
["Satinamicia des Rivalen"] = {
125540,
},
["Satingewand des Rivalen"] = {
125541,
},
["Satinhandwickel des Rivalen"] = {
125542,
},
["Satinhosen des Rivalen"] = {
125543,
},
["Satinmanschetten des Rivalen"] = {
125544,
},
["Satinfußwickel des Rivalen"] = {
125545,
},
["Satingürtel des Rivalen"] = {
125546,
},
["Große Robe des Zauberwinders"] = {
125547,
},
["Handschuhe des Zauberwinders"] = {
125548,
},
["Roben der Schöpfung"] = {
125549,
},
["Handschuhe der Schöpfung"] = {
125550,
},
["Windwollstoffballen"] = {
125551,
},
["Perlmuttzauberfaden"] = {
125552,
131863,
},
["Himmelblauer Zauberfaden"] = {
125553,
131862,
},
["Königlicher Ranzen"] = {
125556,
},
["Kaiserliche Seide"] = {
125557,
},
["Robe der ewigen Herrschaft"] = {
125558,
},
["Kaiserliche Seidenhandschuhe"] = {
125559,
},
["Vermächtnis des Kaisers"] = {
125560,
},
["Saurokwasserfall"] = {
125563,
},
["Strudel"] = {
125564,
125566,
167206,
167207,
167208,
167210,
168214,
168226,
168228,
168229,
276957,
394439,
394467,
394475,
394477,
424516,
456889,
456893,
1286672,
1286674,
1287249,
},
["Cosmetic - Sleep Zzz - Small Zs"] = {
125567,
189742,
},
["Krachender Schnitt"] = {
125568,
},
["Sammelt Bern"] = {
125569,
125573,
},
["Wildes Fixieren"] = {
125570,
},
["Clear Riot Shield Anims"] = {
125577,
},
["Zyklontritt"] = {
125579,
125580,
},
["Nimbus"] = {
125581,
131685,
},
["Jadeblitzeinschlag beschwören"] = {
125582,
},
["Kreis"] = {
125583,
1286217,
1287263,
1288208,
},
["Weg des Woks"] = {
125584,
125585,
145283,
},
["Weg des Topfes"] = {
125586,
125590,
145281,
},
["Weg des Dämpfens"] = {
125587,
125591,
145282,
},
["Weg des Ofens"] = {
125588,
125592,
145280,
},
["Weg des Gebräus"] = {
125589,
125593,
145278,
},
["Wokbankett"] = {
125594,
126495,
126541,
},
["Großes Wokbankett"] = {
125595,
126496,
},
["Topfbankett"] = {
125596,
126497,
126542,
},
["Großes Topfbankett"] = {
125597,
126498,
},
["Dämpferbankett"] = {
125598,
126499,
126543,
},
["Großes Dämpferbankett"] = {
125599,
126500,
},
["Ofenbankett"] = {
125600,
126501,
126544,
},
["Großes Ofenbankett"] = {
125601,
126502,
},
["Braubankett"] = {
125602,
126503,
126545,
},
["Großes Braubankett"] = {
125603,
126504,
},
["Leichter Regen"] = {
125604,
246794,
},
["Schwerer Regen"] = {
125605,
338343,
338344,
},
["Zielen!"] = {
125609,
},
["Ruk-Ruks Rakete"] = {
125612,
125613,
},
["Kill Credit - Heal Battle Pets Quest"] = {
125614,
},
["Cart Control Capture Point Unit East"] = {
125620,
},
["Jadeblitzeinschlag"] = {
125626,
},
["Cosmetic Jade Lightning"] = {
125628,
},
["Sha-Verderbnisfontäne"] = {
125630,
125631,
125651,
125666,
},
["Rauchklinge"] = {
125633,
125657,
},
["Nach Nomi rufen"] = {
125634,
},
["Barrel of Fish on Back"] = {
125635,
},
["Waking Kovok Trigger"] = {
125637,
},
["Kovok beschwören"] = {
125641,
125922,
125989,
},
["Kovok Force Cast Summon"] = {
125642,
},
["Arkane Beseitigung"] = {
125645,
},
["Parasitäres Festhalten"] = {
125652,
},
["The Mariner's Revenge: Phase Aura"] = {
125653,
},
["Umschließender Nebel"] = {
125668,
125693,
},
["Emissive Bug Test"] = {
125682,
},
["Nebelhüpfer Jr."] = {
125685,
},
["Bananenrum"] = {
125686,
126655,
},
["Cart Control Capture Point Unit North"] = {
125695,
},
["Cart Control Capture Point Unit South"] = {
125696,
},
["Player Vehicle Aura"] = {
125697,
},
["Uuksplosion"] = {
125699,
125885,
125887,
},
["Chos Feuerwerk"] = {
125700,
125923,
},
["Kleine Harzvereinigung"] = {
125701,
125703,
},
["Große Harzvereinigung"] = {
125704,
125705,
},
["Verderbniskanal"] = {
125706,
125713,
130022,
130023,
279189,
},
["The Mariner's Revenge: Summon Soggy"] = {
125709,
},
["Resin Trap Trigger"] = {
125711,
},
["Großes Harz beschwören"] = {
125712,
},
["Windhieb"] = {
125714,
125716,
126419,
126421,
126426,
131594,
131595,
131596,
276901,
304167,
385315,
385711,
385716,
385719,
},
["Ping Victim"] = {
125715,
125925,
},
["Macht der Verderbnis"] = {
125718,
},
["Hot Oil Cauldron Torch (and Stun)"] = {
125721,
},
["Giftstich"] = {
125722,
177575,
256364,
256367,
313744,
456125,
456198,
},
["Giftstichwolke"] = {
125723,
},
["Enttäuschender Angriff"] = {
125728,
},
["Delay Update"] = {
125729,
},
["Cancel Amber"] = {
125730,
},
["Schneller Schritt"] = {
125734,
125741,
125742,
419959,
420084,
420086,
420100,
420113,
},
["Ehrenhafte Verbeugung"] = {
125735,
},
["Nachtschrecken"] = {
125736,
125745,
277953,
},
["Nazgrim Kill Credit Strip See Invis"] = {
125737,
},
["Sumpfnagetierüberraschung"] = {
125738,
125749,
},
["Kovok Tracking"] = {
125743,
},
["The Mariner's Revenge: Boat Exit Spell"] = {
125744,
},
["Force Cast Summon (Vehicle Seat)"] = {
125746,
},
["Schafverkleidung"] = {
125748,
},
["Die Rache des Seemanns"] = {
125750,
},
["The Mariner's Revenge: Reverse Cast Ride and Controller Aura"] = {
125751,
},
["Krungko beschwören"] = {
125752,
},
["Player Summon Nazgrim and Mishi"] = {
125757,
},
["Überwältigende Angst"] = {
125758,
1304046,
1304047,
1308669,
},
["test"] = {
125761,
127469,
162941,
163001,
244059,
},
["The Mariner's Revenge: Bow Destroyed"] = {
125776,
},
["The Mariner's Revenge: Port Side Destroyed"] = {
125777,
},
["The Mariner's Revenge: Starboard Side Destroyed"] = {
125778,
},
["The Mariner's Revenge: Stern Destroyed"] = {
125779,
},
["The Mariner's Revenge: Objectives Complete"] = {
125780,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Eifriger Parasit"] = {
125785,
},
["Test - Highlighting Test - Highlighting On"] = {
125788,
},
["Test - Highlighting Test - Highlighting Off"] = {
125789,
},
["Player Summon Kiryn and Mishi"] = {
125793,
},
["Test World FX Aura"] = {
125795,
},
["Kampfhaustier heilen"] = {
125801,
},
["Heilnebel"] = {
125802,
130770,
148728,
239765,
263496,
},
["Bernfalle"] = {
125803,
125826,
127880,
129161,
129191,
},
["Kyrin Kill Credit Strip See Invis"] = {
125804,
},
["Erschütterndes Geräusch"] = {
125805,
276882,
},
["Player Summon Shokia and Mishi"] = {
125807,
},
["Fast unsichtbarer Stoß"] = {
125809,
125810,
125811,
},
["Shokia Kill Credit Strip See Invis"] = {
125814,
},
["Player Summon Rivett and Mishi"] = {
125815,
},
["Rivett Kill Credit Strip See Invis"] = {
125818,
},
["Experienced Guide Despawn Aura"] = {
125819,
},
["Bernfalle beschwören"] = {
125823,
},
["Ätzende Spritzer"] = {
125825,
125845,
276890,
276898,
},
["Mazubüste"] = {
125828,
},
["Ätzende Rückstände"] = {
125830,
1296602,
1296667,
1306721,
},
["Auf Euch"] = {
125836,
},
["Spiel mit dem Feuer"] = {
125844,
125852,
125861,
214004,
214005,
214006,
214007,
},
["Harter Arbeiter"] = {
125864,
},
["Toxische Schwarmbombe"] = {
125865,
125866,
125875,
125876,
125908,
},
["Hoch wie ein Drachen"] = {
125868,
},
["Toxische Spucke"] = {
125870,
125871,
137735,
137736,
259500,
373051,
1250937,
},
["Kampfstellung"] = {
125874,
},
["Frisches Brot"] = {
125879,
},
["Warm und knusprig"] = {
125880,
},
["Zenflug"] = {
125883,
195197,
223445,
},
["Summon Nurong for Ring Transition"] = {
125884,
},
["Schallklinge"] = {
125886,
125888,
},
["Lehrlingskochbuch"] = {
125889,
125890,
},
["Sha des Hasses freilassen"] = {
125891,
},
["Summon Nurong for Fight"] = {
125897,
},
["Gesellenkochbuch"] = {
125898,
},
["Sha Cosmetic Smoke"] = {
125904,
},
["Alarm schlagen"] = {
125907,
135166,
179822,
195349,
210261,
262483,
441287,
441288,
444298,
1248717,
},
["Bitterbräufass beschwören"] = {
125911,
},
["Bitterbräufass reiten"] = {
125912,
125913,
},
["Verwüsterschuss"] = {
125914,
125915,
133432,
165980,
245879,
248395,
252097,
},
["Bitterbräuexplosion"] = {
125916,
},
["Ka Pao Gong"] = {
125917,
},
["Bitter Brew Barrel Targeting"] = {
125919,
},
["Affe im Gesicht!"] = {
125921,
125926,
125929,
},
["Kaz'tik beschwören"] = {
125924,
},
["Player Summon Taylor and Mishi"] = {
125928,
},
["Wachsames Auge"] = {
125933,
125935,
125936,
225346,
225347,
225348,
225349,
299066,
308658,
308660,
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
["Summon Transition Cho"] = {
125934,
},
["Summon Tenwu for Ring Transition"] = {
125938,
},
["Summon Tenwu for Fight"] = {
125939,
},
["Abandon \"Kovok Training\" Clean Up"] = {
125940,
},
["Schweißschleuder"] = {
125943,
},
["Schweißpfütze beschwören"] = {
125945,
},
["Schleimfüße"] = {
125946,
},
["Taylor Kill Credit Strip See Invis"] = {
125947,
},
["Player Summon Mishka and Mishi"] = {
125948,
},
["Vollkontakt-Intervention"] = {
125951,
125954,
},
["Mishka Kill Credit Strip See Invis"] = {
125956,
},
["Tankiss-Wachsamkeit"] = {
125957,
},
["Chifaust"] = {
125959,
},
["Overpacked Firework Launcher Ping"] = {
125961,
},
["Player Summon Sully and Mishi"] = {
125963,
},
["Firework Launcher Inactive"] = {
125964,
},
["Sully Kill Credit Strip See Invis"] = {
125968,
},
["Overpacked Firework Launcher Successful Ping"] = {
125969,
},
["AICast Overpacked Firework"] = {
125970,
},
["Bodenhammer"] = {
125971,
133238,
},
["Floot Toot"] = {
125975,
125976,
125977,
141559,
141563,
141564,
141565,
},
["Kovoks gebrochenes Herz"] = {
125979,
},
["Wasserblüte"] = {
125980,
125981,
125982,
125984,
147439,
147440,
147441,
147442,
},
["Wirbelnde Flamme"] = {
125985,
125999,
126004,
1279180,
1279181,
},
["Zunderklinge"] = {
125987,
},
["Durch Feuerwerk betäubt"] = {
125992,
},
["Somewhere Inside: Interaction Spell"] = {
125993,
},
["Feeding Kovok Credit"] = {
125994,
},
["Blitzschlagteich"] = {
126006,
128141,
128142,
129655,
129657,
129695,
132020,
309667,
309668,
309669,
},
["Fass bersten lassen"] = {
126010,
126521,
130834,
},
["Artefakt aktivieren"] = {
126022,
},
["Gelöscht"] = {
126025,
424820,
428516,
},
["Klebriger Glibber"] = {
126026,
265569,
265574,
405905,
},
["Gorejowl Sword Cosmetic"] = {
126028,
},
["Achievement Verification Aura"] = {
126029,
},
["Schutzhülle"] = {
126030,
130728,
133615,
219060,
},
["Zerschlagene Hülle"] = {
126035,
},
["Rauferei"] = {
126037,
383725,
383867,
1217794,
1217801,
},
["Mogu Runes (Horizontal)"] = {
126038,
},
["Rostige Stichwaffe"] = {
126042,
127513,
147645,
147694,
},
["Dafeng beschwören"] = {
126043,
},
["Soundeffekt: Reisegestalt"] = {
126044,
},
["Blutlefzensprung"] = {
126047,
},
["Zorn des Manipulators"] = {
126049,
128853,
128854,
},
["Soundeffekt: Hirschgestalt"] = {
126056,
},
["Pheromone Trail Test"] = {
126057,
},
["Köstliches Filet!"] = {
126058,
},
["Nebelhaftes Gebrüll"] = {
126061,
},
["Versengende Sonne"] = {
126064,
},
["Verzehrende Rune"] = {
126065,
},
["Schnelligkeit des Gleiters"] = {
126066,
},
["Test - Scale Stack Removal"] = {
126067,
},
["Mogurunenzauberschutz"] = {
126068,
},
["Dispel Magic Test"] = {
126070,
},
["AICast: Socket Klaxxi Resonating Crystal"] = {
126071,
},
["Bösartiger Schlägel"] = {
126072,
267637,
},
["Enable Stalker Search"] = {
126073,
},
["Eisendunst"] = {
126076,
126078,
},
["Summon Chat Bunny"] = {
126081,
146345,
146719,
147627,
197566,
},
["Mogumachtrune"] = {
126082,
},
["Heilrune"] = {
126085,
},
["Mogu Blue Rune"] = {
126092,
},
["Mogu Red Rune"] = {
126093,
},
["Glyphe 'Val'kyr'"] = {
126094,
126696,
},
["Chomp Checker"] = {
126100,
126101,
},
["Qilen beleben"] = {
126102,
},
["Zermalmender Anfall"] = {
126107,
126108,
},
["Ablenkende Münze"] = {
126109,
},
["Flag Wodins Mantisentbeiner"] = {
126110,
},
["Glowing Amber Effect"] = {
126116,
},
["Faules Ei"] = {
126117,
286675,
456504,
},
["Pfeil der Lethargie"] = {
126118,
},
["Verderbtes Dissonanzfeld"] = {
126121,
126122,
126125,
130715,
},
["Beichte"] = {
126123,
197708,
},
["Füttert mich"] = {
126124,
312325,
},
["Flammen des Zweifels"] = {
126128,
126130,
398300,
398301,
},
["Bird Perch"] = {
126129,
},
["Lichtbrunnen"] = {
126135,
126141,
372835,
372838,
439820,
440616,
},
["Blitz binden"] = {
126136,
},
["Lightspring Trigger"] = {
126137,
},
["Lightspring Driver"] = {
126138,
},
["Sha-Blitz"] = {
126139,
128872,
131376,
134826,
143290,
143293,
143295,
},
["Bräu der vier Sinne"] = {
126144,
126654,
},
["Bird Eating"] = {
126146,
},
["Krokoimbiss"] = {
126148,
126157,
126158,
126178,
},
["Überwältigender Zweifel"] = {
126151,
},
["Talking Skull: Skull State Visual"] = {
126155,
},
["Unfehlbare Klingen"] = {
126156,
},
["Summon Faction Choice Lead-in Controller"] = {
126162,
},
["Firework Cosmetic 1"] = {
126169,
267315,
},
["Keg Aura"] = {
126176,
},
["Dominierender Stoß"] = {
126177,
126189,
126194,
169117,
169119,
},
["Himmelsplitter verschmelzen"] = {
126180,
},
["Überwältigende Stärke"] = {
126181,
},
["Schutz entfernen"] = {
126182,
},
["Mogu Runes (Vertical)"] = {
126183,
},
["Schnittwunde"] = {
126184,
126815,
320007,
320019,
320465,
1250379,
},
["Versklavte Seele rufen"] = {
126185,
},
["Bird Scratching"] = {
126186,
},
["Schraubstockkiefer"] = {
126187,
127620,
},
["Nimbuswolke"] = {
126188,
},
["Versklavte Seelen rufen"] = {
126190,
126192,
},
["Unseen Force"] = {
126196,
},
["Skill Step Minimum"] = {
126197,
},
["Skill Step"] = {
126198,
},
["Seelenzerfetzer"] = {
126199,
126224,
126230,
126231,
249921,
249923,
249924,
259145,
259182,
259186,
259187,
259190,
259191,
346330,
},
["Abgetrennte Seele"] = {
126200,
126228,
206506,
229524,
229534,
230951,
230981,
262966,
267196,
267622,
278275,
337687,
367769,
},
["Schock der zehn Donner"] = {
126205,
},
["Hammer der zehn Donner"] = {
126207,
},
["Jadedurchdrungene Klinge"] = {
126208,
},
["Schattenhieb"] = {
126209,
1235211,
},
["Yaungolfeuer"] = {
126211,
126212,
},
["Hält Mausi"] = {
126217,
},
["Mausi beschwören"] = {
126219,
},
["Mausi werfen"] = {
126221,
},
["Kreischendes Krächzen"] = {
126223,
287174,
},
["Cooking Cheat"] = {
126225,
},
["Gewicht des Steins"] = {
126226,
},
["Emote - Attack Unarmed State"] = {
126234,
},
["Zerschmetterndes Krachen"] = {
126235,
127480,
131377,
},
["Celestial Experience MASTER"] = {
126238,
},
["Große Shao-Tien-Beherrschung"] = {
126245,
},
["Hopfling"] = {
126247,
},
["Clear Tracking Quests - A Celestial Experience ABANDON"] = {
126248,
},
["Wasserschreiter"] = {
126249,
},
["Erzählstunde vorbei"] = {
126250,
},
["Schleifer"] = {
126251,
},
["Combat Sound Loop"] = {
126252,
},
["Fleisch zerfetzen"] = {
126253,
128533,
128538,
131108,
138410,
138411,
223967,
299923,
314531,
386640,
1253739,
},
["Instinkte der Wildnis"] = {
126254,
},
["Quest - Townlong Steppes - Give Stealth Daily Items"] = {
126258,
},
["Flammendes Herz"] = {
126260,
},
["Seelen entfesseln"] = {
126263,
126264,
126265,
126299,
},
["Fleisch durchbohren"] = {
126269,
344003,
344004,
346305,
},
["Phiole mit eitrigem Blut"] = {
126270,
},
["Summon Event Bunny 00"] = {
126273,
},
["Knisternde Schatten"] = {
126274,
},
["Stich des Leichenhäschers"] = {
126275,
126563,
},
["Kraftvoller Tritt"] = {
126277,
},
["Summon Freezing Water Area Trigger"] = {
126280,
},
["Elementare Zerstörung"] = {
126281,
126282,
126284,
168038,
},
["Gefrierendes Wasser"] = {
126285,
},
["Quest - Townlong Steppes - Flag Wu Kao Loot Tracking Quest"] = {
126286,
},
["Schwelende Ruine"] = {
126287,
126289,
126296,
},
["Goblindrachengewehr - Nr. II"] = {
126293,
126294,
127128,
},
["Schädelteilung"] = {
126295,
},
["Test - Townlong Steppes - Give Stealth Daily Items"] = {
126302,
},
["Mantisflügel"] = {
126303,
126315,
126320,
127498,
129605,
132272,
132273,
132274,
132441,
142480,
279559,
279630,
279633,
279967,
281330,
},
["Flagquest Xuen Chat"] = {
126306,
},
["Die Eisenfaust"] = {
126307,
},
["Paralysierendes Serum"] = {
126308,
126310,
},
["Oberflächenspannung"] = {
126311,
201944,
216441,
1303626,
},
["Ätzende Spritze"] = {
126312,
},
["Ätzende Wolke"] = {
126313,
},
["Quest - Townlong Steppes - Shado-Pan Stealth Daily Started"] = {
126314,
},
["Grüne Mantisflügel"] = {
126316,
},
["Hornstoß"] = {
126318,
197828,
240288,
297242,
297418,
},
["Gefrorener Pfeil"] = {
126321,
},
["Verheerender Wurf"] = {
126322,
126876,
},
["Umwerfender Sprung"] = {
126323,
126329,
126334,
},
["Mysteriös schmackhafte Mischung"] = {
126324,
},
["Sha Fight 01 MASTER"] = {
126327,
},
["Voodoogebräu"] = {
126331,
127638,
127639,
},
["Teleport to Combat Spot"] = {
126333,
},
["Sha Birth 01"] = {
126335,
},
["Lotusstoß"] = {
126338,
},
["Verwundbarkeit aufdecken"] = {
126340,
253077,
},
["Meistersammler"] = {
126342,
},
["Talking Skull: Gandling Dead"] = {
126343,
},
["Die Berührung des Verhexers"] = {
126344,
},
["Geist der Gewalt beschwören"] = {
126349,
},
["Schwert halten"] = {
126351,
164455,
164911,
164912,
214969,
426899,
},
["Schwert werfen"] = {
126352,
199574,
199577,
199578,
},
["Kriegsschrei des Imperions"] = {
126353,
},
["Schmetterschlag"] = {
126356,
127492,
149599,
158301,
169736,
169737,
172982,
172983,
174930,
176296,
176727,
176728,
177182,
186777,
186779,
186780,
186974,
217238,
232209,
232210,
248375,
251096,
277273,
306377,
335097,
335098,
335100,
342395,
347221,
372730,
382592,
382593,
382723,
384400,
396752,
423431,
423432,
430113,
1215563,
1270646,
1299117,
1299144,
1305213,
},
["Madenschlamm"] = {
126357,
126361,
126363,
},
["Manacles"] = {
126359,
},
["Tausend Schläge"] = {
126366,
126367,
},
["Flagquest Violence Kill"] = {
126368,
},
["Leicht entzündbares Öl"] = {
126369,
},
["Verborgener Stoß"] = {
126374,
126376,
},
["Krähensturm"] = {
126379,
126394,
126399,
126424,
1276366,
1276367,
1276370,
1276371,
1276374,
1276375,
1276376,
1276915,
},
["Bruchstückhafte Kristallisierung"] = {
126380,
},
["Segen von Shek'zeer"] = {
126381,
},
["Ho-zen im Nebel"] = {
126382,
},
["Fischschwänke"] = {
126383,
},
["Roter Granit"] = {
126384,
},
["Dunkles Herz der Mogu"] = {
126385,
},
["Wofür es sich zu kämpfen lohnt"] = {
126386,
},
["Gesang der Yaungol"] = {
126387,
},
["Das Herz des Mantisschwarms"] = {
126388,
},
["Goblingleiter"] = {
126389,
126392,
292427,
391616,
1217107,
1217113,
1217114,
1218606,
},
["TAR Pedestal - Trainer, Monk"] = {
126391,
},
["Die sieben Bürden von Shaohao"] = {
126395,
},
["Die Ballade von Liu Lang"] = {
126396,
},
["Hervorschnellender Angriff"] = {
126397,
},
["Grüner Granit"] = {
126401,
},
["Blauer Granit"] = {
126405,
},
["Hesik Emerges Ground Effect"] = {
126407,
},
["Schubkraft"] = {
126408,
144391,
168361,
185732,
222859,
226873,
256529,
274115,
334751,
336241,
351134,
352154,
352165,
352170,
352176,
352356,
352477,
352478,
352697,
354235,
354321,
393801,
456844,
469825,
1264272,
},
["Sha Fight 02 MASTER"] = {
126409,
},
["Leichtsinniger Eifer"] = {
126410,
},
["Sha Birth 02"] = {
126411,
},
["Nicht fallen"] = {
126412,
278975,
},
["Geist des Ärgers beschwören"] = {
126413,
},
["Flammenpfoten"] = {
126414,
},
["Flammenpfote"] = {
126416,
},
["Bruchstück"] = {
126417,
126418,
126422,
194325,
194327,
194344,
194345,
194375,
194381,
194847,
198551,
225482,
},
["Flagquest Anger Kill"] = {
126425,
},
["Theramore Fire Bunny Visual A"] = {
126427,
},
["Flag Tracking for Hisek"] = {
126428,
},
["Theramore Fire Bunny Visual B"] = {
126431,
},
["Theramore Fire Bunny Visual C"] = {
126432,
},
["Tushui-Champion"] = {
126434,
},
["Huojin-Champion"] = {
126436,
},
["Ätzendes Gas"] = {
126437,
126441,
126442,
136216,
},
["Flag Tracking for Zarik"] = {
126438,
},
["Kor'ik beschwören"] = {
126439,
},
["Dread Wastes - Despawn All Summons & Update Auras"] = {
126446,
},
["Hesik Tracking Cleared"] = {
126447,
},
["Atem des Schwarzen Prinzen"] = {
126448,
126716,
131808,
131809,
136204,
136205,
136206,
},
["Aufstand niederschmettern"] = {
126455,
},
["Nebeldurchdringung"] = {
126457,
},
["Blingtron 4000"] = {
126459,
127129,
},
["Pandarenaufstand"] = {
126460,
},
["Thermischer Amboss"] = {
126462,
127131,
},
["Summon Hisek (Version 2)"] = {
126464,
},
["Geisterkäfig"] = {
126466,
126485,
126486,
126510,
},
["Mana aufladen"] = {
126467,
},
["Price of Progress - Item - Proc Mana Energize"] = {
126468,
},
["Die Schwachen unterdrücken"] = {
126471,
126479,
},
["Prädation"] = {
126473,
447061,
447066,
447068,
447076,
447085,
447091,
447111,
447140,
447207,
447208,
447231,
455191,
459932,
459936,
465050,
},
["Raub"] = {
126476,
},
["Blitzfrost"] = {
126478,
245518,
},
["Die Wahrheit sehen"] = {
126481,
},
["Item - Attacks Proc Haste"] = {
126482,
165821,
},
["Windgepeitschte Seiten"] = {
126483,
},
["Blitzender Stahl"] = {
126484,
245998,
1276630,
},
["Theramore Embers Bunny Visual"] = {
126488,
},
["Item - Attack Crits Proc Agi"] = {
126490,
250075,
},
["Rope Visual"] = {
126493,
169304,
191279,
191283,
},
["Curruption of War Clean-up"] = {
126505,
},
["Corruption Within Clean Up (Despawn Zarik)"] = {
126506,
},
["Rakete mit abgereichertem Kyparium"] = {
126507,
127138,
},
["Geosynchroner Weltendreher"] = {
126508,
127139,
},
["Kunchongsturm"] = {
126512,
126515,
126517,
126518,
126560,
},
["Auf der Lauer"] = {
126513,
288079,
288146,
288158,
288202,
302331,
},
["Item - Attacks Proc Crit"] = {
126516,
},
["Lektionen des Dunkelmeisters"] = {
126519,
250047,
},
["Gifttropfen"] = {
126523,
126527,
126529,
126574,
259146,
},
["Sha Fight 03 MASTER"] = {
126530,
},
["Unerschöpfliches Resteessen"] = {
126546,
126547,
},
["Sha Birth 03"] = {
126548,
},
["Geist des Hasses beschwören"] = {
126549,
126550,
},
["Seil reiten"] = {
126553,
},
["Yaungolwindspiel"] = {
126555,
},
["Yaungolsturm"] = {
126558,
},
["Reißende Klauen"] = {
126561,
127601,
136753,
153161,
153163,
259597,
265529,
278397,
465829,
},
["Garrosh Transform"] = {
126562,
},
["Varian Transform"] = {
126564,
},
["Yaungol Wind Chime Cancel"] = {
126565,
},
["Arkanen Familiar beschwören"] = {
126566,
126589,
161986,
296255,
},
["Feurigen Familiar beschwören"] = {
126569,
126587,
},
["Eisigen Familiar beschwören"] = {
126570,
126586,
},
["Brennt!"] = {
126573,
149378,
223299,
293593,
312466,
},
["Flammenteich beschwören"] = {
126575,
},
["Feuertopf"] = {
126576,
},
["Innere Brillanz"] = {
126577,
},
["Familiar beschwören"] = {
126578,
159268,
159269,
159270,
159271,
159272,
159273,
159274,
159275,
263773,
},
["Item - Periodics Proc Int"] = {
126579,
},
["Verkrüppelnder Schlag"] = {
126580,
149174,
166766,
338637,
338973,
395449,
395458,
395460,
},
["Höllenfeuerpfeil"] = {
126581,
},
["Unnachgiebige Macht"] = {
126582,
},
["Klebrige Netze"] = {
126584,
434096,
436072,
436073,
436075,
439780,
},
["Arkane Geheimnisse"] = {
126588,
},
["Item - Heals Proc Int"] = {
126590,
146315,
146321,
148912,
},
["Flagquest Hatred Kill"] = {
126592,
},
["Präzisionsschlag"] = {
126596,
197235,
},
["Jadefigur eines Kriegsfürsten"] = {
126597,
},
["Mal des Verräters"] = {
126598,
},
["Schwertangriff"] = {
126601,
},
["Blüte"] = {
126605,
418227,
423710,
423714,
423717,
426692,
429860,
},
["Rolle der geachteten Vorfahren"] = {
126606,
},
["Quest - Townlong Steppes - Summon N Shado-Pan Trainee"] = {
126607,
},
["Quest - Townlong Steppes - Summon C Shado-Pan Trainee"] = {
126609,
},
["Nesselhaut"] = {
126615,
},
["Wegspringen"] = {
126617,
},
["Sturmklauenschlag"] = {
126619,
126620,
},
["Kampfkönnen"] = {
126623,
},
["Quest - Townlong Steppes - Summon S Shado-Pan Trainee"] = {
126624,
},
["Hasserfüllte Explosion"] = {
126628,
},
["Wirbelwind der Zorns"] = {
126632,
126633,
},
["Summon Event Bunny 01"] = {
126635,
},
["Summon Event Bunny 02"] = {
126637,
},
["Summon Event Bunny 03"] = {
126638,
},
["Item - Heals Proc Versatility"] = {
126641,
},
["Cosmetic Flame"] = {
126642,
126645,
},
["Kriegswagenexplosion"] = {
126643,
},
["Unberührbar"] = {
126646,
295277,
295278,
},
["Item - Hits Proc Dodge"] = {
126647,
},
["Unablässige Attacken"] = {
126649,
},
["Item - Hits Proc Critical Strike"] = {
126650,
},
["Trigger Hisek Farewell"] = {
126651,
},
["Cosmetic Visual"] = {
126653,
138274,
138275,
154273,
266070,
311345,
435564,
435572,
435583,
},
["Die Fackel der Stärke"] = {
126656,
},
["Item - Hits Proc Haste"] = {
126658,
146295,
},
["Gelöste Zungen"] = {
126659,
},
["Item - Spell Hits Proc Haste"] = {
126660,
138704,
},
["Warrior Charge Drop Fire Periodic"] = {
126661,
},
["Resonanzkristall erschaffen"] = {
126662,
},
["Giftige Spucke"] = {
126669,
258945,
270479,
272699,
277201,
377335,
438618,
1249712,
1250640,
1256518,
1268707,
1268804,
1300393,
},
["Summon Wrathion - A"] = {
126670,
135794,
135805,
},
["Summon Wrathion - H"] = {
126671,
135795,
135806,
},
["Summon Correct Scene"] = {
126672,
173154,
},
["Tong beschwören"] = {
126673,
135793,
135803,
147322,
},
["Summon Main FX Bunny"] = {
126674,
126715,
},
["Dornenhaut"] = {
126675,
168041,
168491,
},
["Summon Rock FX Bunny"] = {
126676,
},
["Summon Flag - A"] = {
126677,
},
["Summon Flag - H"] = {
126678,
},
["Tong hält ein Tablett"] = {
126680,
},
["Tong hält Furorions Kelch"] = {
126682,
},
["Furorion ist trinkfest"] = {
126685,
},
["Globe FX Pre-Explosion"] = {
126686,
},
["Globe FX Spell 02"] = {
126688,
},
["Globe FX Spell Explosion"] = {
126689,
},
["Globe FX Rock Spell 01"] = {
126691,
},
["Globe FX Rock Spell 02"] = {
126692,
},
["Misc Event Spell 01"] = {
126693,
126711,
},
["Teeny Tiny Fel Meteors Visual"] = {
126694,
},
["Val'kyr"] = {
126695,
278107,
},
["Kill Credit and Cleanup"] = {
126698,
135792,
135802,
167842,
169319,
169472,
169746,
170199,
170590,
170610,
180336,
186593,
186787,
},
["Schlange verzaubern"] = {
126709,
},
["Kill Chat Bunny"] = {
126710,
},
["Quest Complete Trigger"] = {
126712,
135808,
},
["Finale Spell Effects Scene"] = {
126713,
},
["Furorions Strahl"] = {
126717,
},
["Power Spell FX"] = {
126718,
186630,
},
["Wisdom Spell FX"] = {
126719,
},
["Angstbolzen"] = {
126720,
},
["Spell FX State 01"] = {
126721,
},
["Spell FX State 02"] = {
126722,
},
["Wrathion's Spellcast"] = {
126723,
},
["Spricht mit Furorion"] = {
126724,
},
["Furorions Feueratem"] = {
126725,
},
["Cleanup and Kill Credit"] = {
126726,
},
["Furorions Transformation"] = {
126729,
},
["Lichtungstempo"] = {
126730,
},
["Saurokbanner"] = {
126732,
},
["Leerengestalt"] = {
126733,
126738,
185916,
194249,
218413,
227386,
228260,
228264,
250844,
284508,
427168,
435080,
1223398,
1228072,
1235796,
1241877,
1244537,
},
["Synapsenfedern"] = {
126734,
},
["Verstärkende Präsenz"] = {
126735,
},
["Verstärkt"] = {
126736,
205607,
214337,
291293,
303952,
409463,
410951,
469272,
469274,
1271523,
1278773,
1291104,
1309499,
},
["Alle Bomben detonieren lassen"] = {
126737,
},
["Beschützende Präsenz"] = {
126740,
},
["Bewacht"] = {
126741,
},
["Giftschlag"] = {
126742,
131979,
146606,
160219,
176271,
216510,
224459,
259006,
396475,
443397,
443401,
1287102,
1287116,
1287118,
1287121,
1287122,
1297622,
1298894,
},
["Glyphe 'Schattenhafte Freunde'"] = {
126745,
126800,
},
["Markierung der Klaxxi"] = {
126749,
},
["Feenschwarm"] = {
126753,
209749,
},
["Pool of Flame"] = {
126754,
},
["Wurmloch: Pandaria"] = {
126755,
},
["Teleport (DNT)"] = {
126756,
126757,
126758,
126759,
126760,
126761,
126762,
126763,
126764,
126765,
126766,
126767,
126768,
126769,
126770,
126771,
126772,
126773,
126774,
126775,
126776,
126777,
126778,
126779,
126780,
126781,
126782,
126783,
126784,
126785,
169523,
169524,
169525,
169526,
169527,
169528,
169529,
169530,
169531,
169532,
169533,
169534,
169535,
169536,
169537,
169538,
169539,
169540,
169541,
169542,
169543,
169544,
169545,
169546,
169547,
169548,
169549,
169550,
169551,
169552,
169553,
169554,
169555,
169556,
169557,
169558,
169559,
169560,
169561,
169562,
284418,
288148,
288167,
289663,
289673,
289675,
301138,
305891,
312548,
319030,
322082,
342656,
346954,
346956,
351058,
351409,
352737,
354526,
357227,
359330,
359956,
363274,
371236,
371237,
372178,
373674,
404214,
404265,
405938,
411438,
418635,
438699,
467714,
467715,
467721,
467723,
467725,
467731,
468499,
468862,
468928,
472421,
474359,
474484,
474524,
474525,
474633,
474729,
1213243,
1213244,
1213340,
1213341,
1213653,
1213655,
1213789,
1213945,
1213948,
1213987,
1215651,
1215652,
1215654,
1215655,
1215657,
1215658,
1215661,
1215663,
1215664,
1215666,
1215667,
1215669,
1215670,
1215671,
1219303,
1240328,
1240583,
1240899,
1247771,
1255969,
1259832,
1259834,
1260875,
1261031,
1261651,
1261809,
1261810,
1285465,
1285984,
1286164,
1286189,
1286192,
1288209,
},
["Lotusspalten"] = {
126786,
},
["Klingen des Gesalbten"] = {
126787,
126843,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Corpse Spell Focus"] = {
126789,
},
["Sha-Sputum"] = {
126790,
126792,
130914,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Soul Target"] = {
126791,
},
["Steinklaue"] = {
126793,
291513,
},
["Sra'thikabwehr"] = {
126794,
},
["Unto Dust Thou Shalt Return: Soul Missile"] = {
126795,
},
["Das Glühen"] = {
126796,
},
["Schattenhafte Freunde"] = {
126797,
},
["Schlitzender Hieb"] = {
126799,
},
["Unto Dust Thou Shalt Return: Summon Unquenchable"] = {
126802,
},
["Kunchongkäfig öffnen"] = {
126803,
},
["Singen"] = {
126804,
245524,
257795,
282952,
332343,
358428,
358429,
1246327,
},
["Cosmetic - Arcane Blast (No Log - Impact Only)"] = {
126807,
},
["Willen brechen"] = {
126808,
181697,
224507,
255671,
337107,
351907,
352492,
352891,
357157,
},
["Vergänglicher Wille"] = {
126809,
},
["Gate Scene"] = {
126811,
},
["Speed Limit Minimum 75%"] = {
126812,
},
["Gebrochener Wille"] = {
126813,
150813,
181702,
211020,
225003,
235891,
235946,
357160,
},
["Dämpfendes Feld"] = {
126816,
407428,
},
["Statue Frozen Slam Prep"] = {
126817,
139778,
288983,
},
["Ohrenbetäubendes Heulen"] = {
126818,
214431,
296523,
318995,
},
["Jadeangriff"] = {
126822,
},
["Nach Luftunterstützung rufen"] = {
126823,
},
["Schallstörung"] = {
126825,
},
["Unto Dust Thou Shalt Return: Summon Hand of Providence"] = {
126832,
},
["Create Statue Smash Area Trigger"] = {
126836,
140171,
},
["Alles schicken!"] = {
126838,
},
["Klaxxiresonanz"] = {
126841,
},
["Berntäubungsmittel"] = {
126842,
276888,
},
["Lotustanz"] = {
126844,
126847,
},
["Shek'zeersaftprobe"] = {
126845,
},
["Ritual der Reinigung"] = {
126848,
},
["Unerschütterliche Blutplatte"] = {
126850,
},
["Stulpen des Schlachtbefehls"] = {
126851,
},
["Verschnörkelte Kampfplatte des Meisters"] = {
126852,
},
["Blutgeschmiedete Kriegsfäuste"] = {
126853,
},
["Brustplatte des grenzenlosen Glaubens"] = {
126854,
},
["Stulpen der unbändigen Hingabe"] = {
126855,
},
["Bataarifackel"] = {
126860,
126897,
126898,
126899,
},
["Ren Feuerzunge beschwören"] = {
126861,
},
["Orange Achievement"] = {
126863,
},
["Verbrannte Erde aufhalten"] = {
126868,
},
["Gefaltetes Geistereisen"] = {
126869,
},
["Temposchub!"] = {
126870,
},
["Create Speed Boost Area Trigger"] = {
126871,
},
["Pheromonmine"] = {
126873,
126875,
},
["Gewagte Entschärfung"] = {
126874,
126878,
},
["Glitzern, etc."] = {
126879,
130213,
},
["Granitstärke"] = {
126880,
},
["Die Macht des Donnerkönigs"] = {
126881,
126883,
},
["Drohnen verspotten"] = {
126882,
},
["Drohnen säubern"] = {
126884,
},
["Mechanischer Pandarendrachling"] = {
126885,
127135,
},
["Seitenschnitt"] = {
126887,
},
["Schwingenbrecher"] = {
126889,
},
["Uralte Lehren des Klosters"] = {
126890,
337172,
347553,
347572,
},
["Zenpilgerfahrt"] = {
126892,
131367,
194004,
194011,
200617,
239211,
293866,
},
["Zen Pilgrimage/Death Gate/Moonglade Storage Aura I"] = {
126893,
},
["Zenpilgerfahrt: Rückkehr"] = {
126895,
126896,
},
["I Can Have An Icon"] = {
126900,
},
["Tödliches Reißen"] = {
126901,
1256388,
1312082,
},
["Zerstörerischer Angriff"] = {
126905,
126906,
},
["Wut der Schatten"] = {
126911,
126914,
126916,
224529,
224530,
},
["Ruf des Donners"] = {
126913,
126915,
126917,
136789,
191493,
224523,
224524,
260897,
334564,
334566,
334568,
378241,
421740,
},
["Gedankenstachel"] = {
126919,
145550,
154415,
157043,
171852,
175812,
194519,
194527,
201038,
201039,
204028,
235825,
},
["Aegis des Schwarmwächters"] = {
126926,
},
["Anmut des Singvogels"] = {
126927,
},
["Lied des Kranichs"] = {
126929,
126931,
},
["Restauriertes Artefakt verpacken"] = {
126935,
196451,
196452,
},
["Zurückeroberte Magie"] = {
126936,
126940,
},
["Bernsalve"] = {
126937,
126938,
126939,
126941,
},
["Taran Zhu Challenge Mode Credit"] = {
126942,
},
["Tödliche Hiebe"] = {
126946,
126947,
310712,
311166,
311167,
311177,
311192,
311197,
311198,
311201,
},
["Strife+Peril Challenge Mode Credit"] = {
126948,
},
["Trial of the King Challenge Mode Credit"] = {
126952,
},
["Kraftvoller Hieb"] = {
126955,
},
["Leitstein des Lehrensuchers"] = {
126956,
126993,
},
["Karte des Lehrensuchers"] = {
126957,
126992,
},
["Berührung von Nalak'sha"] = {
126958,
126966,
},
["Netzseile"] = {
126964,
},
["Geschenk der Kraft"] = {
126967,
126972,
126974,
212718,
1290972,
1290973,
},
["Lamplighter Aura"] = {
126968,
126986,
},
["Zorn des Wächters"] = {
126970,
278511,
279540,
279541,
},
["Rohe Energie"] = {
126973,
},
["Flüssige Jade"] = {
126975,
126976,
},
["Verbesserte Rekonstruktion"] = {
126978,
126980,
},
["Unvollständige Rekonstruktion"] = {
126979,
},
["Ellas Bräu"] = {
126987,
127141,
},
["Origamikranich"] = {
126988,
126990,
130918,
},
["Origamifrosch"] = {
126989,
126991,
130957,
},
["Festliche Lampe tragen"] = {
126998,
126999,
131104,
},
["Festliche Lampe entzünden"] = {
127000,
},
["Vortexsichtbarkeit"] = {
127005,
},
["Yu'londrachen"] = {
127006,
127007,
},
["Chi-Ji-Drachen"] = {
127008,
127009,
},
["Inschrift des Ochsenhorns"] = {
127012,
127019,
},
["Inschrift der Kranichschwinge"] = {
127013,
127018,
},
["Inschrift der Tigerklaue"] = {
127014,
127017,
},
["Inschrift des Tigerzahns"] = {
127015,
127016,
},
["Lebensmittel zusammenpacken"] = {
127025,
127026,
127027,
127028,
127029,
127030,
127031,
127032,
127033,
127034,
127035,
127036,
127037,
127038,
127039,
127040,
127041,
127042,
127043,
127044,
127045,
127046,
127047,
127049,
127050,
127051,
127052,
127053,
127054,
127055,
127056,
127057,
127058,
127059,
127060,
127061,
127062,
127063,
127064,
127065,
127066,
127067,
140087,
},
["Zutatenbeutel"] = {
127068,
},
["Beutel mit Pandarenpfirsichen öffnen"] = {
127070,
},
["Beutel mit schwarzem Pfeffer öffnen"] = {
127071,
},
["Beutel mit Reismehl öffnen"] = {
127072,
},
["Beutel mit Hackfleisch öffnen"] = {
127073,
},
["Beutel mit rohem Tigersteak öffnen"] = {
127074,
},
["Beutel mit Mushansteak öffnen"] = {
127075,
},
["Beutel mit rohem Schildkrötenfleisch öffnen"] = {
127076,
},
["Beutel mit rohem Krabbenfleisch öffnen"] = {
127077,
},
["Beutel mit Wildgeflügelbrust öffnen"] = {
127078,
},
["Beutel mit Grünkohl öffnen"] = {
127079,
},
["Beutel mit saftigleckeren Karotten öffnen"] = {
127080,
},
["Beutel mit Mogukürbissen öffnen"] = {
127081,
},
["Beutel mit Frühlingszwiebeln öffnen"] = {
127082,
},
["Beutel mit Rotblütenlauch öffnen"] = {
127083,
},
["Beutel mit Ginseng öffnen"] = {
127084,
},
["Beutel mit Hexenbeeren öffnen"] = {
127085,
},
["Beutel mit Jadekürbissen öffnen"] = {
127086,
},
["Beutel mit Streifenmelonen öffnen"] = {
127087,
},
["Beutel mit rosa Rüben öffnen"] = {
127088,
},
["Beutel mit weißen Rüben öffnen"] = {
127089,
},
["Beutel mit Reis öffnen"] = {
127090,
},
["Beutel mit Yakmilch öffnen"] = {
127091,
},
["Beutel mit hundert Jahre alter Sojasoße öffnen"] = {
127092,
},
["Beutel mit Fertignudeln öffnen"] = {
127093,
},
["Beutel mit Jadelungenfisch öffnen"] = {
127094,
},
["Beutel mit riesigen Mantisgarnelen öffnen"] = {
127095,
},
["Beutel mit Kaiserlachs öffnen"] = {
127096,
},
["Beutel mit Rotbauchmandarinen öffnen"] = {
127097,
},
["Beutel mit Tigergurami öffnen"] = {
127098,
},
["Beutel mit Juwelendanios öffnen"] = {
127099,
},
["Beutel mit Riffkraken öffnen"] = {
127100,
},
["Beutel mit Krasaranglöffelstör öffnen"] = {
127101,
},
["Beutel mit Goldkarpfen öffnen"] = {
127102,
},
["Beutel mit zarter Rinderbrust öffnen"] = {
127103,
},
["Beutel mit Sirloin-Steak öffnen"] = {
127104,
},
["Beutel mit Stachelfisch öffnen"] = {
127105,
},
["Beutel mit Zwingzangenfleisch öffnen"] = {
127106,
},
["Beutel mit Nadelpilzen öffnen"] = {
127107,
},
["Beutel mit Seidenraupenpuppen öffnen"] = {
127108,
},
["Beutel mit roten Bohnen öffnen"] = {
127109,
},
["Beutel mit Hofeiern öffnen"] = {
127110,
},
["Geistereisenbolzen"] = {
127113,
},
["Hochexplosives Schwarzpulver"] = {
127114,
},
["Leichte Retinarüstung"] = {
127117,
},
["Agile Retinarüstung"] = {
127118,
},
["Tarnende Retinarüstung"] = {
127119,
},
["Tödliche Retinarüstung"] = {
127120,
},
["Energiegeladene Retinarüstung"] = {
127121,
},
["Bifokale Retinarüstung"] = {
127122,
},
["Verstärkte Retinarüstung"] = {
127123,
},
["Nebeldurchdringende Brille"] = {
127130,
},
["Wurmlochgenerator: Pandaria"] = {
127132,
},
["Geistereisendrachling"] = {
127134,
},
["Großwildjäger"] = {
127136,
204308,
},
["Trilliumlangstreckenpräzisionsgewehr"] = {
127137,
},
["Fass des Ehrenbraumeisters"] = {
127145,
305690,
},
["Fangen üben"] = {
127152,
},
["Onyxwolkenschlange"] = {
127154,
},
["Purpurwolkenschlange"] = {
127156,
},
["Himmlische Onyxwolkenschlange"] = {
127158,
},
["Desorientieren"] = {
127159,
156266,
},
["Aus Lache teleportieren"] = {
127160,
},
["Himmlische Purpurwolkenschlange"] = {
127161,
},
["Himmlische Goldwolkenschlange"] = {
127164,
},
["Yu'lei, Tochter der Jade"] = {
127165,
},
["Himmlische Azurwolkenschlange"] = {
127169,
},
["Astrale Wolkenschlange"] = {
127170,
},
["Ancient Guo-Lai Cache Reputation"] = {
127172,
},
["Uralte Guo-Lai-Truhe öffnen"] = {
127173,
},
["Azurblauer Reitkranich"] = {
127174,
},
["Ich hab 'ne Bombe!"] = {
127175,
127226,
127231,
127232,
127235,
127242,
},
["Goldener Reitkranich"] = {
127176,
435123,
},
["Königlicher Reitkranich"] = {
127177,
},
["Dschungelreitkranich"] = {
127178,
},
["Albinoreitkranich"] = {
127180,
},
["Zerschmetternder Stoß"] = {
127189,
},
["Erinnerung an Handlanger Pein"] = {
127196,
127205,
127206,
127207,
129571,
},
["Schwarzes Reityak"] = {
127209,
},
["Bescheidenes Expeditionsyak"] = {
127213,
},
["Graues Reityak"] = {
127216,
},
["Falbes Reityak"] = {
127220,
},
["Visionen des Wahnsinns"] = {
127230,
273949,
273950,
273951,
274004,
274016,
274052,
1282609,
},
["Befreite Welpen"] = {
127233,
},
["Fatal Blow Trigger"] = {
127234,
},
["[PH] Mogu Pain Barrier"] = {
127237,
},
["Kidnapped Puppy Cosmetic"] = {
127238,
127239,
127240,
127241,
},
["Tödlicher Schlag"] = {
127243,
127245,
127246,
306734,
315206,
},
["Terrakottakrieger beschwören"] = {
127247,
},
["Uraltes Wissen"] = {
127250,
221646,
221648,
},
["Blitzvortex"] = {
127251,
189063,
},
["Blitzhieb"] = {
127253,
463798,
466178,
1217918,
1217933,
},
["Donnerndes Gebrüll"] = {
127254,
384318,
397364,
},
["Jadetreffer"] = {
127258,
},
["Jadestampfer"] = {
127259,
},
["Steinbindung"] = {
127261,
},
["Schmerzstecher"] = {
127262,
},
["Uraltes Ritual"] = {
127263,
129861,
334280,
341387,
},
["Schmerz"] = {
127264,
185244,
187724,
249194,
350766,
},
["Klingenwind beschwören"] = {
127265,
},
["Ewige Raserei"] = {
127269,
},
["Schocktherapie"] = {
127270,
200315,
},
["Purpurroter Wasserschreiter"] = {
127271,
},
["Orangefarbener Wasserschreiter"] = {
127272,
},
["Jadewasserschreiter"] = {
127274,
},
["[PH] Mogu Pain Barrier Periodic"] = {
127277,
},
["Goldener Wasserschreiter"] = {
127278,
},
["Pick Shock Therapy Target"] = {
127279,
},
["Spaltzungenstachel"] = {
127280,
},
["Stibitzte Magie"] = {
127281,
},
["Entfesselter Tornado"] = {
127282,
},
["Stürmende Raserei"] = {
127283,
399052,
399053,
462695,
},
["Symbiotisches Wachstum"] = {
127284,
129712,
129713,
129714,
129715,
129716,
129717,
129718,
129719,
129720,
129721,
},
["Glitzerndes Wasser"] = {
127285,
},
["Schwarze Drachenschildkröte"] = {
127286,
},
["Blaue Drachenschildkröte"] = {
127287,
},
["Braune Drachenschildkröte"] = {
127288,
},
["Purpurne Drachenschildkröte"] = {
127289,
},
["Rote Drachenschildkröte"] = {
127290,
},
["Wassersicht"] = {
127292,
196963,
},
["Große grüne Drachenschildkröte"] = {
127293,
},
["Lehrensucherschlag"] = {
127294,
},
["Große schwarze Drachenschildkröte"] = {
127295,
},
["Spawn Flash 1"] = {
127296,
},
["Spawn Flash 2"] = {
127297,
},
["Spawn Flash 3"] = {
127298,
},
["Unaufhaltsame Macht"] = {
127299,
},
["RP Event Spell 04"] = {
127300,
},
["RP Event Spell 05"] = {
127301,
},
["Große blaue Drachenschildkröte"] = {
127302,
},
["Focus State Cosmetic - Initial Inactive State"] = {
127303,
},
["Focus State Cosmetic - Damaged State"] = {
127304,
},
["Focus State Cosmetic - Activate State"] = {
127305,
},
["Focus State Cosmetic"] = {
127306,
127307,
},
["Große braune Drachenschildkröte"] = {
127308,
},
["Stibitztes Schmuckstück"] = {
127309,
127312,
127317,
},
["Große purpurne Drachenschildkröte"] = {
127310,
},
["Kriegsspäher von Salyis beschwören"] = {
127311,
},
["Kriegsschrei von Salyis"] = {
127313,
129867,
129868,
},
["Execution Sentence"] = {
127314,
},
["Himmelsspiegelbild"] = {
127315,
129803,
},
["Schnelligkeit der Natur"] = {
127316,
132158,
378081,
448898,
},
["Leichte Brise"] = {
127318,
129659,
},
["Geist des Tals"] = {
127319,
},
["Magische Banane"] = {
127320,
129618,
129620,
},
["Friedensgabe"] = {
127322,
},
["Strandgammler"] = {
127323,
130157,
130158,
},
["Hilfreiches Nupsi beschwören"] = {
127325,
130195,
},
["Fieberbissjunges beschwören"] = {
127326,
},
["Trigger Scenario Achievement 01"] = {
127327,
},
["Schleier der Wukao"] = {
127330,
},
["Schmerzhaftes Ziehen"] = {
127333,
},
["Welle des Schmerzes beschwören"] = {
127334,
},
["Sha-Stoß"] = {
127335,
127707,
128017,
128200,
131532,
131580,
131584,
},
["Sha-Vortex"] = {
127336,
146024,
146029,
146034,
146037,
149142,
149220,
149221,
},
["Sha-Sturz"] = {
127337,
134829,
134831,
},
["Rudimente des Hasses erwecken"] = {
127338,
},
["Sha der Lanze"] = {
127339,
},
["Erzürnte Fixierung"] = {
127340,
},
["Katastrophale Anomalie"] = {
127341,
132256,
},
["Gallelache"] = {
127343,
},
["Leichendetonation"] = {
127344,
},
["Sicherheitsnetz"] = {
127345,
127346,
127347,
127348,
174945,
203801,
203805,
203806,
246002,
246003,
246004,
246321,
255772,
256532,
320568,
321206,
329584,
334613,
343472,
},
["Giftnebel"] = {
127349,
127350,
146996,
168933,
463833,
463837,
},
["Marionettenspieler"] = {
127351,
127355,
127811,
127822,
142701,
},
["Phalanxverteidigung"] = {
127352,
274834,
},
["Explosive Schriftrolle"] = {
127353,
127371,
127381,
},
["Stein des Wasserschreiters"] = {
127354,
},
["Suchen und zerstören"] = {
127356,
127357,
127358,
127359,
127859,
127860,
127861,
262377,
262391,
279825,
311530,
311531,
311533,
311534,
311535,
311570,
463733,
463734,
463738,
471434,
471437,
1215356,
1215357,
1217689,
1219526,
1219528,
1219538,
},
["Schreckensmacht"] = {
127360,
},
["Greifende Energietentakel"] = {
127362,
127364,
127366,
127367,
127369,
129724,
},
["Schreckensweisheit"] = {
127365,
},
["Schreckensschnelligkeit"] = {
127368,
},
["Blutregen"] = {
127370,
174124,
294576,
294577,
294579,
294584,
294590,
454024,
454030,
454032,
},
["Instabiles Serum"] = {
127372,
127373,
127767,
170308,
170320,
170336,
446342,
452816,
},
["Rampensprung"] = {
127374,
},
["Tempokönig"] = {
127375,
127376,
},
["Auftragsgemälde"] = {
127378,
128924,
},
["Kinder des Grabes"] = {
127379,
127794,
127795,
131324,
},
["Stille Klarheit"] = {
127382,
},
["Jemanden zum Heilen auswählen"] = {
127383,
},
["Machterfüllende Rolle"] = {
127384,
127392,
},
["Survival Ring Blades Area"] = {
127385,
},
["Survival Ring Blades Power Bar"] = {
127386,
},
["Survival Ring Blades Success Credit"] = {
127387,
},
["Survival Ring Thunder Area"] = {
127388,
},
["Survival Ring Thunder Power Bar"] = {
127389,
},
["Survival Ring Thunder Success Credit"] = {
127390,
},
["Gravierte Jadescheibe"] = {
127391,
128925,
},
["Springball"] = {
127394,
},
["Shado-Pan-Sprengstoff"] = {
127396,
},
["Spätzündende Splitterbombe"] = {
127397,
127851,
},
["Mantiskäfig aufbrechen"] = {
127400,
},
["Zerbrochener Mantiskäfig"] = {
127402,
},
["Goldener Speer"] = {
127404,
},
["Keg Runner Achievement"] = {
127406,
},
["Spill No Evil Achievement"] = {
127407,
},
["Improvisierte Sprengladungen"] = {
127408,
264955,
264970,
},
["Feuer schleudern"] = {
127409,
141403,
141405,
},
["Don't Shake the Keg Achievement"] = {
127410,
},
["Party of Six Achievement"] = {
127411,
},
["Urtümlicher Ruf"] = {
127414,
},
["Türbrecher"] = {
127417,
},
["Tür durchbrechen"] = {
127418,
127419,
127420,
127421,
},
["Aura des rasenden Angriffs"] = {
127423,
},
["Pfeilfalle"] = {
127426,
127473,
127478,
220147,
298295,
298297,
},
["Schienbeintritt"] = {
127434,
332394,
},
["Getarnt"] = {
127438,
128434,
141606,
141610,
251833,
251835,
254045,
256026,
256028,
288022,
373011,
},
["Basiliskenspuren"] = {
127439,
127440,
},
["Wasserschreiterspuren"] = {
127441,
127442,
},
["Fennschreiterspuren"] = {
127443,
127444,
},
["Kranichspuren"] = {
127445,
127446,
},
["Stachelschweinspuren"] = {
127448,
127449,
},
["Qilenspuren"] = {
127451,
127452,
},
["Ziegenspuren"] = {
127454,
127455,
},
["Drachenschildkrötenspuren"] = {
127458,
127459,
},
["Sibirischer Tigerspuren"] = {
127460,
127461,
},
["Jadestärke"] = {
127462,
},
["Eisige Zerstörung"] = {
127463,
},
["Martar beschwören"] = {
127464,
},
["Steifgefroren"] = {
127465,
},
["Uralte Magie"] = {
127466,
},
["Hass entfesseln"] = {
127474,
},
["Fleischfarbene Tinte"] = {
127475,
128926,
},
["Wirbelnde Klingen des Häuptlings"] = {
127476,
127477,
},
["Gepanzerte Front"] = {
127479,
},
["Beschriebener Monumentstein"] = {
127481,
128928,
},
["Gedankenfolter"] = {
127483,
},
["Sich den Schatten ergeben"] = {
127484,
},
["Schattenstärkung"] = {
127485,
127486,
170579,
},
["Befehlende Präsenz"] = {
127489,
127490,
127491,
},
["Echo von Zor'lok"] = {
127496,
127541,
127542,
127543,
127544,
130297,
130298,
136208,
},
["Kyparitrüstung"] = {
127500,
},
["Quest - Kun-Lai Summit - Despawn Farmhands"] = {
127501,
132964,
},
["Transformation des unsichtbaren Mannes"] = {
127503,
225199,
290274,
291066,
445839,
},
["Korvens experimentale Granate"] = {
127506,
},
["Ho-zen-Messerkampf"] = {
127509,
127510,
},
["Armeeumwandlung"] = {
127517,
},
["Bananenboot"] = {
127520,
127523,
},
["Transform"] = {
127524,
127535,
347329,
},
["Stachelghulumwandlung"] = {
127525,
},
["Superzombieumwandlung"] = {
127526,
},
["Skelettverwandlung"] = {
127527,
147157,
},
["Nordendskelettumwandlung"] = {
127528,
},
["Yak Passenger Seat B"] = {
127532,
},
["Fleischbestienumwandlung"] = {
127533,
},
["Lightning Trap Barker (TEST)"] = {
127537,
},
["Yak Passenger Seat A"] = {
127539,
},
["Echo"] = {
127545,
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
["Großzügigkeit"] = {
127549,
},
["Geteiltes Schicksal"] = {
127557,
179907,
179908,
179909,
179910,
179914,
179924,
181085,
185053,
187859,
387467,
387471,
387477,
449704,
450591,
450593,
450630,
1226830,
1226842,
},
["Ausgerutstcht!"] = {
127558,
},
["Bananabearance"] = {
127559,
},
["Rasende Schläge"] = {
127560,
127561,
140148,
150380,
150382,
173897,
258398,
294029,
1217377,
},
["Mogu Runes (Pitch Forward 120) DNT"] = {
127566,
},
["Mogu Runes (Pitch Forward 180) DNT"] = {
127567,
},
["Schimmern"] = {
127569,
},
["Flüstern der Geister"] = {
127570,
177592,
},
["Karma"] = {
127572,
},
["Item - Healing Proc Spellpower"] = {
127573,
},
["Perfektion"] = {
127575,
},
["Lichtender Rauch"] = {
127576,
},
["Das letzte Wort"] = {
127577,
},
["Kranichbegleiter"] = {
127579,
},
["Stachelschweinbegleiter"] = {
127580,
},
["Wasserschreiterbegleiter"] = {
127581,
},
["Qilenbegleiter"] = {
127582,
},
["Ziegenbegleiter"] = {
127583,
},
["Basiliskenbegleiter"] = {
127584,
},
["Sha Suicide"] = {
127585,
},
["Stellung halten"] = {
127586,
127587,
325070,
325374,
325601,
325612,
325613,
1240533,
},
["Furchtsporenknolle stören"] = {
127588,
},
["Sha of Anger Skybox"] = {
127589,
127592,
},
["Dreadspore Bulb Open"] = {
127593,
},
["Rope Right"] = {
127594,
},
["Ancestral Brewmaster Cosmetic (Male Pandaren)"] = {
127600,
},
["Freeze Battle Helm"] = {
127602,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
},
["Furchtsporenknolle"] = {
127606,
},
["Zauberschutz der Shao-Tien"] = {
127607,
},
["Gear Icon"] = {
127610,
},
["Horde Hub Swap Cancel"] = {
127613,
},
["Horde Hub Swap Complete"] = {
127614,
},
["Alive Aura - Refresh (DNT)"] = {
127615,
},
["Dead Aura - Refresh (DNT)"] = {
127616,
},
["Dreadspore Bulb: Summon Sha"] = {
127617,
},
["Zerbröselt"] = {
127619,
},
["Red Mogu Rune Statue Activation Marker"] = {
127624,
},
["Forcecast See Totems"] = {
127633,
},
["Seelenversklaver"] = {
127640,
},
["Shattered Amber Base"] = {
127641,
128831,
},
["Soul Fuse Missile"] = {
127642,
},
["Reversecast Soul Fuse Missile"] = {
127644,
},
["Bernkrankheit"] = {
127646,
},
["Timer Delay"] = {
127651,
127656,
},
["Sha Emerge"] = {
127653,
},
["Hatred Delay"] = {
127660,
127661,
},
["Roter Rauch der Wukao"] = {
127664,
},
["Verschleiernder Rauch der Wukao"] = {
127669,
},
["Forcecast Timer Delay"] = {
127670,
127671,
},
["Hee Samtfuß herbeirufen"] = {
127673,
},
["Cage Capture Blackout Aura"] = {
127675,
128310,
},
["Forcecast Blackout"] = {
127677,
},
["Create Statue Aggro Area Trigger"] = {
127686,
},
["Summon Sha Precast Camera Shake"] = {
127689,
},
["Create Twirling Blade Area Trigger"] = {
127695,
},
["Bouncer Ball"] = {
127696,
},
["Tanking Proc Trinket"] = {
127697,
},
["Hatred Delayed"] = {
127698,
},
["Frost Visual"] = {
127700,
},
["Atem des Hasses"] = {
127706,
},
["Terracotta Army Force Into Arena Spell"] = {
127708,
127712,
},
["Wassermelonenbombe"] = {
127721,
128519,
128520,
},
["Melonensaft überall"] = {
127723,
},
["Cosmetic Lightning Spell"] = {
127732,
},
["Generic - 3 Sec. Dummy Aura (Self)"] = {
127736,
},
["Verhexte Sphäre"] = {
127737,
127741,
},
["Matriarcheninjektion"] = {
127742,
},
["Cosmetic Breakdown Spell"] = {
127743,
},
["Skorpid beschwören"] = {
127745,
127747,
127748,
127749,
127750,
127751,
127752,
127753,
},
["Skorpidenmatriarchinnen beschwören"] = {
127746,
},
["Freund des Waldes"] = {
127757,
},
["Defekte Konsole"] = {
127760,
},
["Jump to Boss Fight Position [DNT]"] = {
127761,
},
["Achievement Spell"] = {
127762,
},
["Eingewebt"] = {
127763,
139496,
},
["Infinite Energy Spawn"] = {
127764,
},
["Infinite Energy Summon"] = {
127765,
},
["Kühnbohns Kafaschuss"] = {
127770,
},
["Akklimatisierung"] = {
127773,
373926,
},
["Mist Visual"] = {
127774,
},
["Character Procedural Effect Bug"] = {
127775,
},
["Force Cast Target to General Trigger on Summoned Wu-Peng"] = {
127779,
},
["Spawn Flash 3 Periodic"] = {
127781,
},
["Braumondfestheilung"] = {
127782,
},
["Spawn Flash 2 Periodic"] = {
127783,
},
["Grummelkuchen"] = {
127784,
127843,
},
["Spawn Flash 1 Periodic"] = {
127785,
},
["Flammenbräus Sommerbier"] = {
127787,
127788,
127791,
127844,
128444,
},
["Fass mit Flammenbräus Sommerbier"] = {
127789,
},
["Infinite Energy Transform"] = {
127790,
},
["Orange angemalte Rübe"] = {
127792,
127821,
},
["Bierwuts Reservefass"] = {
127793,
},
["Eisensprung"] = {
127798,
},
["Jeremy's Animkit Bug"] = {
127799,
},
["Rübensandsack"] = {
127800,
},
["Kompostieren"] = {
127801,
},
["Rübensprühpistole"] = {
127803,
},
["Jadeform"] = {
127804,
},
["Elegon Spawn Cosmetic"] = {
127808,
},
["Donnerndes Schlangenjunges"] = {
127813,
},
["Zirpende Grille"] = {
127815,
},
["Jadekranichküken"] = {
127816,
},
["Summon Roll Club Vehicle, Great Wall"] = {
127817,
},
["Angemalte Rübe"] = {
127819,
127820,
128521,
128522,
},
["Entschlossenheit des Packers"] = {
127825,
},
["Plumpes Murmeltier ausrüsten"] = {
127826,
},
["Plumpes Murmeltier"] = {
127829,
},
["Murmeltier kicken"] = {
127831,
127832,
127849,
131259,
133300,
},
["Taxidermie"] = {
127833,
},
["Schallhaken"] = {
127840,
127867,
127869,
},
["Revive Pets - Pet Heal Visual"] = {
127841,
},
["Psycho Mantid: Summon Lann"] = {
127845,
},
["Dread Buff"] = {
127846,
},
["Flammenbräus Leichtes"] = {
127848,
},
["Thaumaturgistenaura"] = {
127850,
},
["Hozu Party Hat 2"] = {
127852,
},
["Hozu Party Hat 3"] = {
127853,
},
["Hozu Party Hat 4"] = {
127854,
},
["Tretbares Fass"] = {
127863,
127864,
},
["Flying Kick Dummy"] = {
127866,
},
["Leicht entzündliches Fass"] = {
127868,
288240,
463218,
463220,
463223,
},
["Shushens Spucknapf"] = {
127871,
127874,
},
["Borrowed Time (DND)"] = {
127873,
},
["Ekliges Gefühl"] = {
127881,
},
["Ekliger Gaumenschmaus"] = {
127882,
},
["Klassisches Murmeltier"] = {
127888,
},
["1001 Nadeln"] = {
127889,
},
["Preserved in Amber: Tik Dies"] = {
127892,
},
["Preserved in Amber: Phase Transition"] = {
127893,
},
["Schallaura"] = {
127898,
},
["Preserved in Amber: Kil'ruk Waken 01"] = {
127899,
},
["Break Amber"] = {
127900,
},
["Sengender Knatzblick"] = {
127902,
127978,
127979,
127980,
127981,
127982,
127983,
127984,
127985,
127986,
127988,
127989,
127990,
127991,
127993,
128018,
128024,
128054,
},
["Fokussierter Blick"] = {
127903,
127912,
127916,
127921,
127994,
127995,
127996,
127997,
127998,
127999,
128000,
128001,
128002,
128004,
128005,
128007,
128008,
128009,
139340,
139344,
139345,
139347,
139532,
198006,
204996,
321384,
336068,
},
["Shattered Amber State"] = {
127904,
},
["Monströser Unterbiss"] = {
127905,
},
["Preserved in Amber: Objective Effect"] = {
127906,
},
["Phosphoreszenz"] = {
127907,
127913,
},
["Stimme der Kaiserin"] = {
127908,
},
["Zerschmetternde Klinge"] = {
127909,
},
["Kil'ruk Visual State"] = {
127911,
},
["Critter Explosion: Bone"] = {
127917,
},
["Seeking Father: Summon Ku-Yao"] = {
127918,
},
["Critter Explosion: Meat"] = {
127919,
},
["Critter Explision: Bloody Meat"] = {
127920,
},
["Erschütterungswelle"] = {
127922,
314527,
},
["Haut abziehen"] = {
127934,
171204,
1295426,
1295427,
},
["Schwanzstoß"] = {
127935,
385386,
385905,
405971,
},
["Hunter Fireworks Red Streak (DND)"] = {
127936,
},
["Hunter Fireworks Roman Candle (DND)"] = {
127937,
},
["Hunter Fireworks Yellow Rose (DND)"] = {
127951,
},
["Blendender Staub"] = {
127952,
353202,
},
["Jiaoverderbnis"] = {
127954,
},
["Gekkan Challenge Mode Credit"] = {
127958,
},
["Rückkehr zur Garnison der Untergehenden Sonne"] = {
127960,
},
["Hunter Fireworks Blue Dots (DND)"] = {
127961,
},
["Summon Guide Cast"] = {
127964,
},
["Summon Guide Force Cast"] = {
127965,
},
["Erste Erfahrungen"] = {
127966,
},
["Ku-Yau beschwören"] = {
127969,
},
["Mantid Cryochamber State"] = {
127970,
},
["Roll Course Start Blackout Aura"] = {
127971,
},
["Blutiger Biss"] = {
127987,
128013,
139113,
367481,
384136,
396654,
},
["Blutrünstigkeit"] = {
127992,
128006,
},
["Teleport to Questgiver"] = {
128003,
},
["Hab einen!"] = {
128010,
},
["Gap Jump"] = {
128019,
},
["Roll Course End Blackout Aura"] = {
128020,
},
["Schreckensklatscher"] = {
128022,
},
["Symbiotische Subsistenz"] = {
128023,
},
["Schreckensklaue"] = {
128026,
},
["Besudelte Wasser"] = {
128027,
128028,
},
["Summon Dream Brew Bunny"] = {
128029,
},
["Kaiserlicher Stoß"] = {
128031,
},
["Harzspucke"] = {
128032,
},
["Teufelswichtel umbenennen"] = {
128036,
},
["Alliance Hub Swap Cancel"] = {
128037,
},
["Leerenfürsten umbenennen"] = {
128038,
},
["Shivarra umbenennen"] = {
128039,
},
["Alliance Hub Swap Complete"] = {
128040,
},
["Beobachter umbenennen"] = {
128041,
},
["Zornwächter umbenennen"] = {
128042,
},
["Schnelle Stöße"] = {
128046,
128047,
333839,
383459,
},
["Create Gap Jump Area Trigger"] = {
128048,
},
["Schwarzer Nebel"] = {
128049,
},
["Dröhnen"] = {
128050,
128053,
470965,
},
["Durchdringender Blick"] = {
128056,
183135,
297003,
297053,
297057,
300768,
300784,
300785,
336497,
},
["Forcecast Mouthwatering Brew"] = {
128060,
},
["Dreck und Morast"] = {
128061,
128063,
},
["Create Tar Pool Area Trigger"] = {
128062,
},
["Stechendes Gift"] = {
128064,
257892,
257893,
275836,
},
["Teerpfütze!"] = {
128065,
},
["Bodenbrecher"] = {
128067,
389113,
389117,
389133,
},
["Preserved in Amber: Kil'ruk Waken 02"] = {
128068,
},
["The Klaxxi Council: Kil'ruk Taxi Ride Aura"] = {
128069,
},
["Schreckensgalle"] = {
128075,
128076,
},
["Schreckensnetz"] = {
128079,
131986,
},
["Alchemische Annäherungsbombe"] = {
128086,
},
["Wildes Knabbern"] = {
128087,
},
["Immune AoE"] = {
128095,
},
["Giftiges Toxin"] = {
128103,
},
["Himmelsschrei"] = {
128105,
},
["Erde anheben"] = {
128107,
128116,
128117,
128121,
128125,
},
["Morastpeitsche"] = {
128108,
},
["Mushanansturm"] = {
128118,
128119,
},
["Schalleinstimmung"] = {
128120,
},
["Chirurgische Veränderungen"] = {
128122,
129023,
129027,
},
["Morast"] = {
128124,
},
["Raise Earth Targeting"] = {
128126,
128127,
},
["Suhle"] = {
128128,
128129,
},
["Schallgeflüster"] = {
128133,
},
["Kaz'tik Exit Trigger"] = {
128138,
},
["Kaz'tik Exit Force Cast"] = {
128139,
},
["Clear Gate Tracking Quest"] = {
128140,
},
["Lightning Pool Primer Aura"] = {
128147,
},
["Schattenfeld"] = {
128148,
128149,
128154,
},
["Gokk'loks Muschel"] = {
128150,
128151,
128152,
},
["Klaxxi Councilor State"] = {
128155,
},
["Klaxxigeistesvision"] = {
128160,
},
["Trigger Shou Gossip"] = {
128161,
},
["Resonanzkristall der Zan'thik aktivieren"] = {
128162,
},
["Trägt Eimer"] = {
128164,
},
["Gedenkbaum"] = {
128165,
},
["Saat der Verzweiflung"] = {
128166,
},
["Kunchongfalle"] = {
128167,
128172,
},
["Leere der Verzweiflung"] = {
128170,
},
["Hatred Sha Aura"] = {
128175,
},
["Eimer mit fleischigem Hundefutter"] = {
128176,
128179,
},
["Geisteredelstein der Shan'ze"] = {
128178,
},
["Totem der Harmonie"] = {
128180,
},
["Quest - Knockdown"] = {
128183,
},
["Feeding the Beast"] = {
128185,
},
["Goldversprechen: Start"] = {
128186,
},
["Circle Target"] = {
128187,
},
["Nibbler Cosmetic"] = {
128188,
},
["Salzflossenflitzer beschwören"] = {
128189,
},
["Nurong's Gun Player Visual Aura"] = {
128190,
},
["Nurongs Waffenschuss"] = {
128191,
},
["Wie bin ich hierher gekommen?"] = {
128197,
},
["Brewery Re-Entry Jumpcharge"] = {
128198,
},
["Kleines Sha beschwören"] = {
128204,
134679,
},
["Nephew Bentnail Dialog 1"] = {
128208,
},
["Force Cast 1"] = {
128209,
},
["Triumphale Überwältigung"] = {
128211,
139803,
},
["Von Angst besessen"] = {
128212,
},
["Trigger Instruction"] = {
128214,
},
["Dodge Test"] = {
128215,
},
["See Invis: Sha of Hatred Completion"] = {
128221,
},
["Sha of Hatred Invis/Phase"] = {
128223,
},
["Staying Connected Clean-Up"] = {
128226,
},
["Schlangenherzfeuerwerk"] = {
128227,
128262,
146641,
},
["Großfeierfeuerwerk"] = {
128228,
128261,
146642,
},
["Himmlisches Feuerwerk"] = {
128229,
128260,
146640,
1246888,
},
["Quest - Dread Wastes - Dreadspore Bulb Script Effect"] = {
128230,
},
["Unstable Energy Idle Cosmetic"] = {
128234,
128235,
},
["[DNT] Periodically Drop Bombs"] = {
128241,
},
["Cosmetic Wheat Brew Spawn"] = {
128242,
},
["Cosmetic Medium Brew Spawn"] = {
128243,
},
["Cosmetic Dark Brew Spawn"] = {
128244,
},
["Brew Finale Wheat Main"] = {
128253,
},
["Brew Finale Wheat Effect"] = {
128254,
},
["Brew Finale Medium Main"] = {
128255,
},
["Brew Finale Medium Effect"] = {
128256,
},
["Brew Finale Dark Main"] = {
128257,
},
["Brew Finale Dark Effect"] = {
128258,
},
["Cosmetic - Channel Omni, Orange"] = {
128263,
},
["Cosmetic - Channel Omni, Blue"] = {
128264,
},
["Cosmetic - Channel Omni, Red"] = {
128265,
},
["Sik'vess Door Opening Aura"] = {
128266,
},
["Schrecken"] = {
128268,
242391,
292963,
299966,
302503,
303619,
341492,
404300,
404307,
404310,
450097,
1301354,
1320915,
1329781,
1329859,
},
["Dance Party Animkit"] = {
128271,
},
["Explosives Fässchen"] = {
128274,
},
["Mutieren"] = {
128276,
128284,
143336,
143337,
187153,
310092,
310118,
310119,
310120,
},
["Welpensprung"] = {
128277,
},
["[DNT] Explosion"] = {
128280,
411297,
413199,
413439,
414291,
428774,
439521,
},
["Schreckensschub"] = {
128282,
128803,
},
["Waldgeist verschlingen"] = {
128283,
},
["Ice Skating Effect"] = {
128285,
128976,
},
["Waffenkette aus lebendigem Stahl"] = {
128286,
131929,
},
["Verödender Schrecken"] = {
128287,
204729,
204731,
},
["Achievement Stone Guard Kill"] = {
128288,
},
["Pandarenpicknick"] = {
128289,
128321,
},
["Krasser Nappel"] = {
128290,
},
["Angstreaktion"] = {
128291,
},
["Sha-bemächtigter Mantis"] = {
128293,
},
["Dreifach destilliertes Gebräu"] = {
128295,
},
["Egg Clutch"] = {
128296,
},
["Verkrüppelnder Schrecken"] = {
128297,
},
["Jin Warmfass' Gebräu"] = {
128298,
128301,
128320,
},
["Macht des Schreckens"] = {
128299,
},
["Grässliche Stöße"] = {
128300,
},
["Agoraphobie"] = {
128302,
},
["Instabiler Stoß"] = {
128303,
128322,
128324,
128325,
128326,
329521,
329836,
329858,
},
["[DNT] Roundhouse Picker"] = {
128306,
},
["Sprudelndes Getränk"] = {
128307,
},
["Sprudelwasser"] = {
128308,
128312,
},
["Firework Cosmetic 2"] = {
128313,
267318,
},
["Firework Cosmetic 3"] = {
128314,
267322,
},
["Firework Cosmetic 4"] = {
128315,
},
["Firework Cosmetic 5"] = {
128316,
},
["Firework Cosmetic 6"] = {
128317,
},
["Firework Cosmetic 7"] = {
128318,
},
["Firework Cosmetic 8"] = {
128319,
},
["Feeder 0 Gathered Aura"] = {
128323,
},
["Eisenbauchs Spirituosen werfen"] = {
128327,
},
["Ken-Kens Maske"] = {
128328,
},
["Summon Tuskarr Fishing Spear"] = {
128329,
},
["R. P. Walker Interact Credit"] = {
128330,
},
["Feeder 1 Gathered Aura"] = {
128331,
},
["Feeder 2 Gathered Aura"] = {
128332,
},
["Feeder 3 Gathered Aura"] = {
128333,
},
["Feeder 4 Gathered Aura"] = {
128334,
},
["Feeder 5 Gathered Aura"] = {
128335,
},
["Tasse Kafa"] = {
128337,
},
["Aus dem Dunkel"] = {
128339,
128340,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Leerenenergie"] = {
128343,
186072,
267255,
267260,
283173,
283174,
283179,
285973,
285980,
285982,
286314,
301643,
301644,
432225,
432226,
1225836,
1233771,
1233813,
1233998,
1234957,
1235498,
1235514,
1236143,
1236147,
1236149,
1238130,
1238150,
1238151,
1239478,
1239495,
1241895,
1241896,
1242124,
1242126,
1247040,
1253784,
1257097,
1259839,
1259840,
1260263,
1260725,
1261319,
1276169,
1281901,
},
["Yuans Alchemieexplosion"] = {
128345,
},
["Geschärfter Tuskarrspeer"] = {
128357,
},
["Kriegsschrei"] = {
128360,
201597,
257383,
265081,
276699,
276873,
277203,
314217,
410496,
412479,
1299744,
},
["[DNT] Summon Mini Storm"] = {
128362,
},
["Ausgestopfter Wolf"] = {
128363,
},
["Ausgestopfter Fuchs"] = {
128364,
},
["Bans Bombe"] = {
128365,
},
["Nats Anglertagebuch"] = {
128366,
},
["Xaos Kekse"] = {
128367,
},
["Kor'thik Havoc Anims"] = {
128369,
},
["In Her Clutch: Trigger Vor 01"] = {
128370,
},
["In Her Clutch: Trigger Vor 02"] = {
128372,
},
["In Her Clutch: Trigger Vor 03"] = {
128373,
},
["Pagoda Blackout Aura"] = {
128374,
},
["In Her Clutch: Completion Event"] = {
128375,
},
["Schallfeld"] = {
128381,
128384,
128385,
129097,
151431,
151432,
151465,
152748,
},
["Cosmetic - Shadow Summon"] = {
128382,
},
["Mantisgift"] = {
128386,
128387,
},
["Gemüsomat 4000"] = {
128389,
128390,
128507,
},
["Sonniger Tag"] = {
128393,
128394,
128396,
},
["Zorn der Kaiserin"] = {
128395,
145812,
145813,
},
["Theramore Scene Complete"] = {
128397,
},
["Bernschutz"] = {
128398,
},
["Giftiger Stachel"] = {
128407,
277248,
366419,
},
["Dampfstoß"] = {
128408,
213046,
248781,
288277,
336394,
336395,
396302,
419771,
442487,
442488,
},
["Verteidigung des Rivalen"] = {
128410,
128411,
},
["Trash Advance"] = {
128412,
},
["Ho-zen-Schock"] = {
128413,
},
["Demonstration des Furors"] = {
128414,
128416,
},
["Schattengeysir"] = {
128417,
128421,
},
["Shadow Geyser [DNT]"] = {
128420,
},
["Zähler"] = {
128422,
128423,
373661,
373670,
373671,
373672,
373845,
},
["Schlag mit der Rückhand"] = {
128424,
},
["Horn"] = {
128429,
350658,
},
["In Tents Channeling: Jilvici Fire Channel"] = {
128430,
},
["Aufstampfen"] = {
128431,
},
["Halbkreistritt"] = {
128436,
},
["Trocknen"] = {
128437,
},
["Quest - Hammer in Hand - Cosmetic"] = {
128439,
},
["Durchbohrende Schläge"] = {
128440,
},
["Minimonsun"] = {
128441,
},
["Feuerspeier"] = {
128443,
242580,
242581,
373272,
375698,
397625,
397626,
397627,
397628,
397629,
397630,
},
["Reliquie von Xuen"] = {
128445,
128989,
},
["Theramore Explosion Scene"] = {
128446,
},
["Deathknell - Monk Intro Trigger"] = {
128447,
},
["Phlogiston"] = {
128448,
},
["Gurthans Wachhund"] = {
128449,
},
["Gurthan's Watch Ping"] = {
128452,
},
["Biberschlag"] = {
128459,
},
["Zuckerschock"] = {
128465,
},
["Kerne spucken"] = {
128466,
128467,
128484,
},
["Doppelstoß"] = {
128510,
},
["Mottallus' Spinndrüsen"] = {
128524,
128525,
},
["Nördliche Winde"] = {
128527,
128528,
128532,
131742,
},
["Flamelager Kegwell Despawn Aura"] = {
128529,
},
["Flamelager Keg Despawn"] = {
128530,
},
["Söckchens Absorption"] = {
128534,
},
["Söckchens Sprung"] = {
128535,
128536,
},
["Cosmetic - Drink Undead Plague Brew"] = {
128537,
},
["Jade Raccoon Despawn Self"] = {
128539,
},
["Achievement Credit"] = {
128545,
163440,
171631,
173444,
173445,
173446,
173447,
173451,
176251,
176331,
186386,
208120,
219241,
220169,
220171,
232699,
232700,
261953,
261968,
296413,
298285,
314181,
328803,
366295,
392319,
392729,
1223307,
1313428,
1313432,
},
["Summon Kor'ik and Players"] = {
128546,
},
["Garalon Cosmetic Intro Done"] = {
128547,
},
["Instakill Panda Defender 1"] = {
128548,
},
["Garalon Cosmetic Intro Done 2"] = {
128549,
},
["Kraftvoller Wurf"] = {
128550,
},
["Summon Adjunct"] = {
128552,
},
["Ambush Event Trigger"] = {
128553,
},
["Mantismanipulation"] = {
128554,
},
["Massives Zermalmen"] = {
128555,
183001,
346813,
472896,
},
["Extending Our Coverage - Abandon"] = {
128556,
},
["Summon Wingblade 1"] = {
128557,
},
["Summon Wingblade 2"] = {
128558,
},
["Trigger Shek'zeer Wingblades"] = {
128559,
},
["Ambush Clean-Up Despawn"] = {
128561,
},
["Cosmetic - Loot Sparkles (5.00)"] = {
128571,
},
["Gurthan's Watch Aggro"] = {
128572,
},
["Drei Meter lange Stange"] = {
128575,
},
["Remove Fight Aura Stack"] = {
128578,
},
["Saat der Angst"] = {
128579,
},
["Tigerprügel!"] = {
128580,
},
["Trigger Kor'ik Despawn"] = {
128581,
},
["Tigertempelmönch beschwören"] = {
128585,
},
["Aysa Congrats Trigger Aura"] = {
128588,
},
["Aysa Congrats Timer"] = {
128589,
},
["Legt die drei Meter lange Stange an"] = {
128590,
},
["Herausforderer rufen"] = {
128592,
},
["Gurthan's Watch Emote"] = {
128593,
},
["Kampfkonditionierung"] = {
128595,
},
["Weak Points Cosmetic"] = {
128596,
128599,
128600,
128601,
},
["Aysa Cave of Scrolls Comp Timer Aura"] = {
128598,
},
["Shed-Ling-Sprung"] = {
128602,
128604,
128605,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Cancel Unit Frame"] = {
128618,
},
["The Savior of Stoneplow: Head Break"] = {
128619,
},
["Gewaltige Reaktion"] = {
128620,
403694,
403845,
450664,
},
["Shed-Ling-Brüllen"] = {
128621,
},
["Bern ernten"] = {
128623,
},
["Rune der Sonne"] = {
128624,
},
["Rune der Erde"] = {
128625,
172684,
172687,
172812,
172815,
172821,
},
["The Savior of Stoneplow: Eat Player"] = {
128626,
},
["The Savior of Stoneplow: Eye Injury State"] = {
128627,
},
["The Savior of Stoneplow: Head Break State"] = {
128628,
},
["Erdlochflucht"] = {
128629,
128633,
},
["Schwarmling beschwören"] = {
128636,
128637,
},
["Sealed Plate Transform"] = {
128638,
},
["Im Besitz einer Rübe"] = {
128639,
},
["Tribut der Sonne"] = {
128642,
},
["Tribut der Erde"] = {
128645,
},
["Defending Cart Aura"] = {
128646,
},
["Jungtierverderbnis"] = {
128647,
},
["Summon Mantid Swarm: Linear"] = {
128649,
},
["Three for Three Complete"] = {
128650,
},
["Taxi to Briny Muck"] = {
128655,
},
["Spider's Web[DNT]"] = {
128659,
},
["Cosmetic - Green Ghost Aura"] = {
128665,
},
["Selbstentzündung"] = {
128667,
},
["Taxi to Lake of Stars"] = {
128671,
},
["Sha-Strahl"] = {
128676,
},
["[DNT] Mantid Spear"] = {
128677,
},
["Weapon Equip Timed Instruction Aura"] = {
128680,
},
["Geplünderte Vorräte"] = {
128699,
},
["Summon Mantid Swarm: Small"] = {
128707,
},
["Der vergiftete Geist abbrechen"] = {
128710,
},
["Der Himmel verfinstert sich abbrechen"] = {
128711,
},
["Amber Despawn"] = {
128713,
},
["Windstoßvortex"] = {
128716,
128717,
393809,
393812,
393819,
393823,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["Captor Nuke"] = {
128724,
},
["Einsames Murmeltier"] = {
128725,
128727,
},
["Panda vom Turm werfen"] = {
128726,
128728,
},
["Quest - Kun-Lai Summit - Summon Doshu"] = {
128729,
},
["Quest - Kun-Lai Summit - Summon Li Hai"] = {
128730,
},
["Quest - Kun-Lai Summit - Summon Elder Chi"] = {
128731,
},
["Quest - Kun-Lai Summit - Summon Shu"] = {
128732,
},
["Quest - Kun-Lai Summit - Summon Elder Hou"] = {
128733,
},
["Quest - Kun-Lai Summit - Summon Koa"] = {
128734,
},
["Quest - Kun-Lai Summit - Summon Liu Ze"] = {
128735,
},
["Quest - Kun-Lai Summit - Summon Lorewalker Cho"] = {
128736,
},
["Hisek Quest Giver Record - ON"] = {
128737,
},
["Balance Pole Landing Impact"] = {
128738,
},
["In Bereitschaft"] = {
128741,
263404,
263924,
267930,
1262603,
},
["Replace the Fire Lotus Incense"] = {
128743,
},
["Strammstehen"] = {
128744,
139164,
},
["Wrath of the Empress Periodic Impact"] = {
128745,
},
["Sha of Doubt Scene"] = {
128746,
},
["Traum in Rot"] = {
128751,
128753,
},
["The Klaxxi Council: Completion Event"] = {
128752,
},
["The Klaxxi Council: Trigger Set 02"] = {
128754,
},
["The Klaxxi Council: Trigger Set 03"] = {
128755,
},
["The Klaxxi Council: Trigger Kil'ruk 02"] = {
128756,
},
["The Klaxxi Council: Trigger Kil'ruk 03"] = {
128757,
},
["The Klaxxi Council: Trigger Vor 01"] = {
128758,
},
["The Klaxxi Council: Trigger Vor 02"] = {
128759,
},
["The Klaxxi Council: Trigger Vor 03"] = {
128760,
},
["Generic Ping"] = {
128761,
209849,
},
["Stoneplow Finale Scene"] = {
128763,
},
["Stoneplow Finale Scene: Leave Cinematic"] = {
128764,
},
["In Her Clutch: Malik Visual State"] = {
128765,
},
["In Her Clutch: Summon Malik"] = {
128767,
},
["Talisman des Manipulators geben"] = {
128769,
128770,
},
["In Her Clutch: Despawn Malik"] = {
128771,
},
["In Her Clutch: Abandon Cleanup"] = {
128772,
},
["Tigertempelmenge"] = {
128773,
},
["Status Checker"] = {
128775,
128776,
},
["Spawn Generator A (1)"] = {
128777,
},
["Ausgeburt des Zorns"] = {
128778,
},
["Sha-Kanalisierung"] = {
128779,
129580,
129581,
134841,
},
["Teleport to Bonfire"] = {
128780,
},
["Spawn Generator A (0)"] = {
128781,
},
["Sha Imapct  State"] = {
128782,
},
["Tisch umstoßen"] = {
128783,
128855,
128857,
128876,
128877,
128878,
128879,
129338,
129339,
},
["In Her Clutch: AICast Waken Malik"] = {
128786,
},
["Intro Visual"] = {
128788,
},
["Mogu Caster Thrown Anim Replacement Set"] = {
128789,
},
["Zeppy beschwören"] = {
128791,
},
["Außerhalb der Grenzen -> Tal der Vier Winde (Horde)"] = {
128792,
},
["Fuchsikopter"] = {
128793,
},
["Außerhalb der Grenzen -> Tal der Vier Winde (Allianz)"] = {
128794,
},
["Fuchsikopter beschwören"] = {
128797,
},
["Trigger Aysa Wind Chamber Rear, Summon"] = {
128801,
},
["Level to 86"] = {
128802,
},
["In Her Clutch: Dread Quickening Visual"] = {
128804,
},
["Rat Selection Aura"] = {
128805,
},
["Mogu Patrol Cosmetic"] = {
128807,
},
["Forcecast Summon Master Shang Xi, Dragon Fight Completion"] = {
128808,
},
["Verletztes Ego"] = {
128809,
},
["The Most Interesting Questgiver In The World"] = {
128811,
},
["Sha Rift Beam"] = {
128812,
},
["AICast Summon Hot Air Balloon"] = {
128815,
},
["Carrying Dread Amber"] = {
128817,
},
["Heilende Sphären"] = {
128822,
128825,
128826,
128828,
1243418,
},
["Zum Tempel der Jadeschlange teleportieren"] = {
128832,
128833,
},
["Strafing Run Visual 2"] = {
128840,
},
["Strafing Run Visual Periodic 1"] = {
128841,
},
["Aufprall"] = {
128843,
128844,
128845,
128846,
143027,
143028,
143030,
324312,
324382,
324383,
324384,
324385,
328975,
330909,
355919,
361143,
},
["Jojo Headbash, Blocks Cast"] = {
129294,
},
["Forcecast Summon Walking Stick, Blossoming"] = {
128850,
},
["Master Shang Spirit Transform"] = {
128851,
},
["Tischverzierung beschwören"] = {
128856,
},
["Kranker Schleim von Qi'tar"] = {
128858,
},
["Pool of Life Progress Bar"] = {
128864,
},
["Ruf des Todes"] = {
128865,
128869,
188375,
188398,
},
["Sha-Verderbnis von Qi'tar"] = {
128866,
},
["Fass anzünden"] = {
128873,
},
["A Cry From Darkness: Trigger Qi'tar"] = {
128875,
},
["Schnelle des Schwarmwächters"] = {
128882,
128887,
},
["Uraltes Erwachen"] = {
128884,
128891,
128900,
128901,
211943,
315195,
315202,
},
["Quilen Freeze Sit Anim Kit"] = {
128886,
136704,
},
["Trigger Kovok Summon Visual"] = {
128892,
},
["Bezwungenes Sha"] = {
128894,
},
["Kovok Summon Visual - Force Cast"] = {
128895,
},
["Wut des Blutsuchers"] = {
128896,
128897,
},
["Aura Multi-Canceller"] = {
128898,
},
["Gerösteter Hammel"] = {
128899,
},
["Mutton Counter"] = {
128902,
},
["Uraltes Verlies öffnen"] = {
128908,
},
["Sha Hands Cosmetic"] = {
128909,
},
["Sha-bemächtigter Schwarmgeborener der Mantis"] = {
128915,
},
["Rastlosen Leng beschwören"] = {
128920,
},
["Pool of Life Credit"] = {
128921,
},
["Porträt von Madame Goya"] = {
128922,
128927,
},
["Qilenurnenwächter aktivieren"] = {
128923,
},
["Lightning Trap (Create Area Trigger)"] = {
128929,
},
["Aufladung von 'Eisenhautgebräu'"] = {
128939,
},
["Tigerbluttinktur"] = {
128940,
},
["Brewmaster Bo Razzled"] = {
128941,
},
["Stürmische Inspiration"] = {
128943,
131526,
},
["Test Area Fill Spell (For Terrie)"] = {
128945,
},
["Egbert herbeirufen"] = {
128946,
},
["Himmlische Lichter"] = {
128948,
165320,
},
["Flammenträger"] = {
128949,
419127,
},
["East Temple Arrival Scene"] = {
128950,
},
["Hieb des Foltermeisters"] = {
128954,
},
["Bloody Explosion Base"] = {
128956,
},
["In a Trail of Smoke"] = {
128959,
},
["Rune des Leidens"] = {
128962,
128964,
},
["Bodenkracher"] = {
128963,
128965,
128966,
136901,
},
["Kohlenbecken entzündet"] = {
128968,
},
["Shado-Pan-Tiger"] = {
128971,
},
["[DNT] Green Mist"] = {
128974,
},
["Boss Whisper to Tap List"] = {
128975,
},
["East Temple Arrival: Teleport Delay"] = {
128977,
},
["Sha-Geist"] = {
128980,
},
["[DNT] Fireflies"] = {
128981,
},
["Klaxxi'vessschwarm"] = {
128983,
},
["Segen der Erhabenen"] = {
128984,
128985,
128986,
128987,
},
["Schutz der Erhabenen"] = {
128988,
},
["Reliquie von Yu'lon"] = {
128990,
},
["Reliquie von Chi-Ji"] = {
128991,
},
["Mantisexplosion: Kopf"] = {
128992,
},
["Mantisexplosion: Bein"] = {
128993,
},
["Mantisexplosion: Schere"] = {
128994,
},
["Mantisexplosion"] = {
128995,
},
["Reave: Cosmetic Attacks"] = {
129004,
},
["Angel of Death: Heartbeat Ping"] = {
129006,
},
["Zijinstich"] = {
129007,
},
["Sonic Tower Fire"] = {
129008,
},
["Hüpfender Geist"] = {
129010,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
},
["Virmen Hat"] = {
129015,
},
["Siegessprung"] = {
129017,
},
["Jade Serpent Scene"] = {
129021,
},
["Uralte Rune des Angriffs"] = {
129024,
129031,
129942,
},
["Unkontrollierter Zorn"] = {
129025,
},
["Im Besitz einer Wassermelone"] = {
129026,
},
["Energischer Krallenhieb"] = {
129030,
167062,
},
["Krallenwirbel"] = {
129034,
129036,
},
["Mogu Rune Prison"] = {
129039,
},
["Leckeres Bräu beschwören"] = {
129047,
},
["Leckeres Bräu"] = {
129048,
},
["Schlange retten"] = {
129049,
},
["Free Webbed Creature ON QUEST"] = {
129063,
},
["Free Webbed Creature NOT ON QUEST"] = {
129065,
},
["Cosmetic Sha Bolt"] = {
129067,
},
["Sha Cosmetic Casting"] = {
129072,
},
["Shurikentod"] = {
129074,
},
["Arkanbohrer"] = {
129079,
412455,
412457,
412461,
412462,
412465,
},
["Schnabelstich"] = {
129081,
129083,
465751,
},
["Schild des Kaisers"] = {
129085,
},
["Amber Channel"] = {
129086,
},
["Wählt einen Shado-Pan-Gefährten"] = {
129087,
},
["Sha-Niveau messen"] = {
129089,
},
["Eingefroren"] = {
129091,
129092,
129148,
184641,
184799,
187776,
196314,
200354,
202037,
219812,
222538,
236666,
245530,
251709,
283375,
295807,
298018,
305781,
335952,
353116,
374005,
374118,
374886,
374986,
375659,
384390,
390532,
395608,
400554,
411308,
440579,
463407,
463426,
466571,
1221389,
1244439,
1259638,
1271762,
1271763,
},
["Taoshi Boss Summon Backup"] = {
129093,
},
["Geisterangriff"] = {
129095,
246884,
246889,
},
["Heuschreckenbeine"] = {
129099,
},
["Sha-Kristallgeschoss"] = {
129102,
},
["Heuschreckensprung"] = {
129107,
129108,
},
["Schädelschlag"] = {
129111,
},
["[DNT] Blackout Kick Selector"] = {
129114,
},
["Schaf reißen"] = {
129117,
},
["Fallende Schafe"] = {
129118,
129123,
},
["Vertex Color Dark Red"] = {
129128,
},
["Schafmatsch"] = {
129129,
},
["Trigger Lao-Chin Holdout Starting Line"] = {
129133,
},
["Federfächer"] = {
129135,
129137,
},
["Trigger Lao-Chin Holdout Finished Line Timer"] = {
129136,
},
["Sha Visual"] = {
129142,
},
["Krah!"] = {
129145,
129146,
},
["Klebriges Harz"] = {
129150,
130136,
261658,
261660,
261662,
},
["Collateral Damage Aura"] = {
129151,
},
["Collateral Damage Credit"] = {
129152,
},
["Flying Boss Health Check"] = {
129158,
},
["Schwarzwachenschutz"] = {
129159,
},
["Weißfeders Segen"] = {
129163,
},
["Trüber Teich"] = {
129165,
129167,
},
["Sha-Kugel"] = {
129178,
129183,
129187,
129189,
129190,
132214,
132220,
},
["Sha Energy Low Visual PH"] = {
129185,
},
["Klaxxigedankenverschmelzung"] = {
129204,
129226,
129231,
130281,
},
["Dunkler Erzengel"] = {
129208,
197871,
197874,
1218211,
},
["Klaxxi Mind Meld Sonic Missile"] = {
129217,
},
["Klaxxi Mind Meld Sonic Missile 02"] = {
129228,
},
["Klaxxi Mind Meld Sonic Missile 03"] = {
129230,
},
["Klaxxi Mind Meld Periodic 03"] = {
129233,
},
["Sweet as Honey: Force Reaction"] = {
129237,
},
["Klaxxi Mind Meld Periodic"] = {
129238,
},
["Klaxxi Mind Meld Preiodic"] = {
129239,
},
["Scorched Earth Random Forcecast"] = {
129245,
},
["Scorched Earth Periodic Aura"] = {
129246,
129248,
},
["Scorched Earth Exclusion Aura"] = {
129247,
},
["Fass mit flüchtigem Rachenputzer"] = {
129255,
129256,
},
["Giftgetränkte Klingen"] = {
129258,
},
["Cosmetic - Amber Bug Zap"] = {
129263,
130192,
},
["State Visual: Mogu Statue 01 Broken Base"] = {
129271,
},
["Jojo Headbash, Reeds Cast"] = {
129272,
},
["Mogu Statue Break: Head Missile"] = {
129273,
},
["Dest Dust Explosion"] = {
129274,
},
["Mogu Statue Break: Shoulder Missile"] = {
129275,
},
["Mogu Statue Break: Arm Missile"] = {
129276,
},
["AICast: Kick Vacant Destroyer"] = {
129278,
},
["Pet Jump Charge"] = {
129279,
},
["Durch den Reifen springen"] = {
129280,
129312,
129313,
},
["Pet Charge"] = {
129281,
},
["Unterwegs mit den Shado-Pan"] = {
129288,
},
["See Wrathion in Tavern"] = {
129289,
},
["Jojo Headbash, Planks Cast"] = {
129293,
},
["Mogu Statue Break: Weapon Missile"] = {
129295,
},
["Jojo Headbash, Pillar Cast"] = {
129297,
},
["Kill Credit: Blackguard Stalwart"] = {
129299,
},
["Kill Credit: Omnia Mage"] = {
129300,
},
["Kill Credit: Omnia Mage (frost)"] = {
129301,
},
["Kill Credit: Wu Kao Hawkmaster"] = {
129302,
},
["Kill Credit: Blackguard Battlemaster"] = {
129303,
},
["Jojo Knocked Out State"] = {
129304,
},
["Kill Credit: Omnia Priest"] = {
129305,
},
["Kill Credit: Wu Kao Rogue"] = {
129306,
},
["Angeknuspert!"] = {
129307,
},
["Kill Credit: Blackguard Brewmaster"] = {
129308,
},
["Kill Credit: Wu Kao Assassin"] = {
129309,
},
["Wolkenring erzeugen"] = {
129314,
},
["Orc trägt Bambus"] = {
129315,
},
["Herz aus Gold"] = {
129324,
},
["Lightning Storm Visual 1"] = {
129326,
},
["Soul Jar Conjure"] = {
129327,
},
["Spiritbind Missile"] = {
129328,
},
["Lightning Visual"] = {
129329,
152476,
},
["Kypariresonanz"] = {
129331,
},
["Delora Yell Exclusion 1"] = {
129332,
},
["Delora Yell Exclusion 2"] = {
129333,
},
["Delora Yell Exclusion 3"] = {
129334,
},
["Delora Yell Exclusion 4"] = {
129335,
},
["Summon Race Flag"] = {
129336,
129435,
},
["Summon Race Finish Line"] = {
129337,
129436,
},
["AICast Rescue Injured Sailor Based on Gender"] = {
129341,
},
["Auf einer Wolke"] = {
129342,
129600,
},
["Yak Attack Credit"] = {
129344,
},
["Honey"] = {
129349,
},
["Honig platzieren"] = {
129350,
},
["Geist der Harmonie herstellen"] = {
129352,
},
["[DNT] Kick Players into Play"] = {
129353,
129354,
},
["[DNT] Jump into Play"] = {
129355,
},
["Bäm!"] = {
129358,
},
["Fire in the Yaung-Hole! Aura"] = {
129360,
},
["Yaungol Boss Scene"] = {
129361,
},
["Wukaosprengstoff platzieren"] = {
129362,
},
["Summon Seething Sha Trigger"] = {
129364,
},
["Siedendes Sha beschwören"] = {
129365,
129366,
},
["Wukaobombenexplosion"] = {
129367,
},
["Leis Hoffnung"] = {
129368,
},
["Segen des Schwarzen Ochsen"] = {
129369,
},
["Fuse Sound"] = {
129370,
},
["Segen der Jadeschlange"] = {
129371,
1238901,
},
["Segen des Weißen Tigers"] = {
129372,
},
["Segen des Roten Kranichs"] = {
129374,
},
["Brennende Kanone"] = {
129380,
},
["Kite Creature"] = {
129387,
},
["Klaxxi Head Explode Event"] = {
129388,
},
["Saurok werfen"] = {
129389,
},
["Ein dringendes Anliegen: Stab einsammeln"] = {
129390,
},
["Vortex Cleanup"] = {
129391,
},
["Surging Light Visual"] = {
129392,
},
["Stormcaller Channel"] = {
129393,
},
["Kai Conversation"] = {
129395,
},
["Stormcaller Skybox"] = {
129397,
},
["Klaxxi Head Explode Event Setup"] = {
129398,
},
["Forcecast Klaxxi'va Ik Head Explode"] = {
129400,
},
["Stormcaller Small Lightning Effect"] = {
129401,
},
["Stormcaller Destroyed Aura"] = {
129402,
},
["Stormcaller 1 Credit"] = {
129403,
},
["Stormcaller 2 Credit"] = {
129404,
},
["Stormcaller 3 Credit"] = {
129405,
},
["Stormcaller 4 Credit"] = {
129406,
},
["Stormcaller Destroyed Burst Visual"] = {
129407,
},
["Celestalon"] = {
129408,
148625,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["To Bridge Earth and Sky: Abandon Cleanup"] = {
129416,
},
["Haustierkette"] = {
129417,
},
["Schreckensresonanz"] = {
129419,
},
["Schreckensgedankenstrahl"] = {
129420,
},
["Schreckenskommunikation"] = {
129421,
},
["Dread Mind Meld Sonic Missile"] = {
129422,
},
["Kobaltmine"] = {
129424,
129425,
129426,
129428,
129455,
129460,
},
["Wut der Ältesten"] = {
129427,
},
["Fauchen und Spucken"] = {
129437,
},
["Seeker's Body Shrine Trigger"] = {
129446,
},
["Pei-Back: Trigger PZ Warn"] = {
129447,
},
["Seeker's Breath Shrine Trigger"] = {
129448,
},
["Blitzfolter"] = {
129450,
129451,
280601,
},
["Seeker's Heart Shrine Trigger"] = {
129452,
},
["Reset Faction Change"] = {
129454,
130099,
},
["Mogu Jump Cloud"] = {
129458,
},
["Sauroknetz"] = {
129459,
},
["Krabbe fangen"] = {
129461,
},
["Kranichtritt"] = {
129463,
},
["Waldgesang"] = {
129464,
},
["Celestial Gate Scene"] = {
129465,
},
["Floß rudern"] = {
129466,
},
["Kunchongwalze"] = {
129477,
129478,
},
["Rafting Wake (Small)"] = {
129479,
},
["See Tong in Tavern"] = {
129483,
},
["Trigger Cho Instructions"] = {
129484,
},
["Ätzender Geruch"] = {
129488,
},
["Trigger Cho Instructions/Phase Update"] = {
129489,
},
["Tomb of Conquerors - Discovery Credit"] = {
129490,
},
["Cosmetic - Drink Pandaren Mug"] = {
129491,
},
["Auf die Beute stürzen"] = {
129496,
},
["Angesprungen"] = {
129497,
354349,
},
["Erneuernder Bern"] = {
129498,
},
["Weitreichende Angst"] = {
129499,
},
["Fürchterliches Heulen"] = {
129502,
176603,
183303,
184076,
217462,
297018,
298844,
320600,
330438,
355212,
455013,
1258624,
},
["Was lauert in der Tiefe"] = {
129504,
129510,
},
["Zouchin Invasion"] = {
129506,
},
["Hamstern"] = {
129508,
},
["Zouchin Invasion Clean-UP"] = {
129509,
},
["Trigger Cho Despawn"] = {
129511,
},
["Player Farm - Plot 8 Guardian Aura"] = {
129514,
},
["Player Farm - Plot 9 Guardian Aura"] = {
129516,
},
["Player Farm - Plot 10 Guardian Aura"] = {
129517,
},
["Player Farm - Plot 11 Guardian Aura"] = {
129518,
},
["Player Farm - Plot 12 Guardian Aura"] = {
129519,
},
["Player Farm - Plot 13 Guardian Aura"] = {
129520,
},
["Player Farm - Plot 14 Guardian Aura"] = {
129521,
},
["Player Farm - Plot 15 Guardian Aura"] = {
129522,
},
["Player Farm - Plot 16 Guardian Aura"] = {
129523,
},
["Player Farm - Plot 8 Harvest Cooldown"] = {
129524,
},
["Player Farm - Plot 9 Harvest Cooldown"] = {
129525,
},
["Player Farm - Plot 10 Harvest Cooldown"] = {
129526,
},
["Player Farm - Plot 11 Harvest Cooldown"] = {
129527,
},
["Player Farm - Plot 12 Harvest Cooldown"] = {
129528,
},
["Player Farm - Plot 13 Harvest Cooldown"] = {
129529,
},
["Player Farm - Plot 14 Harvest Cooldown"] = {
129530,
},
["Wehtun!"] = {
129531,
},
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
},
["VO Idle"] = {
129535,
},
["Knack!"] = {
129537,
},
["Gyrocopter Landing FX"] = {
129538,
},
["VO Idle ALLIANCE"] = {
129540,
},
["Player Farm - Summon Plot 8"] = {
129543,
},
["Player Farm - Summon Plot 9"] = {
129544,
},
["Player Farm - Summon Plot 10"] = {
129545,
},
["Player Farm - Summon Plot 11"] = {
129546,
},
["Player Farm - Summon Plot 12"] = {
129547,
},
["Player Farm - Summon Plot 13"] = {
129548,
},
["Player Farm - Summon Plot 14"] = {
129549,
},
["Player Farm - Summon Plot 15"] = {
129550,
},
["Player Farm - Summon Plot 16"] = {
129551,
},
["Purpurroter Pandarenphönix"] = {
129552,
},
["Mogurune der Paralyse"] = {
129554,
},
["Heiße Sohlen!"] = {
129555,
129556,
},
["Portal zum Kun-Lai"] = {
129557,
},
["Sha-Hände"] = {
129558,
},
["Player Farm - Plots 13-16"] = {
129559,
},
["Taxi Spline - Zouchin -> Isle of Reckoning"] = {
129561,
},
["Cosmetic - Earth Channel (World Effect Only)"] = {
129563,
},
["Flammender Stoß"] = {
129564,
244899,
326455,
},
["Taxi Spline - Isle of Reckoning -> Zouchin"] = {
129565,
},
["Flammenzunge"] = {
129567,
155209,
155239,
158259,
173764,
176031,
176032,
176033,
176034,
176038,
176039,
194084,
295541,
295543,
357506,
},
["Hat Kopf"] = {
129573,
},
["Verteidiger des Goldenen Lotus beschwören"] = {
129574,
139730,
},
["Folterketten"] = {
129575,
129577,
},
["Lao Samtfuß herbeirufen"] = {
129576,
},
["Ox Cart Cargo 1"] = {
129582,
},
["Ox Cart Lotuses 2"] = {
129583,
},
["Stufenanstieg!"] = {
129584,
},
["Cart Cargo Vehicle Record"] = {
129585,
},
["[DNT] Jump to Center"] = {
129588,
},
["Force Target to Summon Taran Zhu"] = {
129599,
},
["Bound with Wood: Withered Husk Interaction Spell"] = {
129604,
},
["Furchterregender Hieb"] = {
129606,
},
["Dreadspore Bulb Trigger Effect"] = {
129607,
},
["Zasha's Stew - Calm"] = {
129610,
},
["Shao-Tien-Bombardement"] = {
129613,
},
["Fischhäppchen"] = {
129617,
},
["Scherwindkaktussamen pflanzen"] = {
129623,
},
["Banner von Theramore"] = {
129624,
},
["Zasha's Stew - Splash"] = {
129625,
},
["Rennfahne 1"] = {
129627,
},
["Raptorblatt pflanzen"] = {
129628,
},
["Hat Wassereimer"] = {
129629,
130837,
136008,
},
["Minimanabombe"] = {
129635,
129739,
},
["Mächtiges Hacken"] = {
129636,
129859,
},
["Himmelsfaust"] = {
129638,
129639,
129869,
},
["Rennfahne 2"] = {
129640,
},
["Rennfahne 3"] = {
129641,
},
["Rennfahne 4"] = {
129642,
},
["Rennfahne 5"] = {
129644,
},
["Rennfahne 6"] = {
129645,
},
["Rennfahne 7"] = {
129646,
},
["Rennfahne 8"] = {
129647,
},
["Rennfahne 9"] = {
129648,
},
["Rennfahne 10"] = {
129649,
},
["Beruhigender Gesang des Sängers"] = {
129656,
133073,
},
["Player Farm - Summon Alluring Enigma Seed"] = {
129660,
},
["Fisch tragen"] = {
129661,
204006,
214064,
274513,
385849,
438942,
},
["Player Farm - Summon Growing Enigma Seed"] = {
129662,
},
["Player Farm - Summon Infested Enigma Seed"] = {
129663,
},
["Player Farm - Summon Parched Enigma Seed"] = {
129664,
},
["Player Farm - Summon Runty Enigma Seed"] = {
129665,
},
["Player Farm - Summon Smothered Enigma Seed"] = {
129666,
},
["Player Farm - Summon Tangled Enigma Seed"] = {
129667,
},
["Player Farm - Summon Wiggling Enigma Seed"] = {
129668,
},
["Federschlag"] = {
129669,
},
["Player Farm - Summon Wild Enigma Seed"] = {
129670,
},
["Lorewalker Achievement Reward"] = {
129671,
},
["Goldlotus ernten"] = {
129673,
},
["Narrenkappe ernten"] = {
129674,
},
["Schneelilie ernten"] = {
129675,
},
["Seidenkraut ernten"] = {
129676,
},
["Pandaren Firework Cosmetic 1 Main"] = {
129677,
},
["Verzauberte Essenz"] = {
129678,
129688,
},
["Pandaren Firework Cosmetic 1"] = {
129679,
},
["Pandaren Firework Cosmetic 2"] = {
129680,
},
["Pandaren Firework Cosmetic 3"] = {
129681,
},
["Pandaren Firework Cosmetic 4"] = {
129682,
},
["Pandaren Firework Cosmetic 5"] = {
129683,
},
["Pandaren Firework Cosmetic 6"] = {
129684,
},
["Pandaren Firework Cosmetic 7"] = {
129685,
},
["Pandaren Firework Cosmetic 8"] = {
129686,
},
["Teepflanze ernten"] = {
129687,
},
["Player Farm - Summon Golden Lotus"] = {
129689,
},
["Player Farm - Summon Fool's Cap"] = {
129690,
},
["Player Farm - Summon Green Tea Leaf"] = {
129691,
},
["Player Farm - Summon Silkweed"] = {
129692,
},
["Player Farm - Summon Snow Lily"] = {
129693,
},
["Zünder für Feuerwerk beschwören"] = {
129694,
131984,
},
["Zenheilung"] = {
129700,
},
["Schleichender Nebel"] = {
129701,
129729,
},
["Pandaren Firework Cosmetic 2 Main"] = {
129702,
},
["Pandaren Firework Cosmetic 3 Main"] = {
129703,
},
["Pandaren Firework Cosmetic Main"] = {
129704,
131982,
},
["Regenmohn ernten"] = {
129705,
},
["Player Farm - Summon Rain Poppy"] = {
129706,
},
["Pandaren Firework Cosmetic 4 Main"] = {
129707,
},
["Pandaren Firework Cosmetic 5 Main"] = {
129708,
},
["Pandaren Firework Cosmetic 6 Main"] = {
129709,
},
["Pandaren Firework Cosmetic 7 Main"] = {
129710,
},
["Drachenstrahl"] = {
129725,
194685,
194803,
},
["Corrupted Tower Visual"] = {
129728,
},
["Golden Fleece Main"] = {
129737,
},
["Golden Fleece Effect"] = {
129743,
},
["Golden Fleece Effect 2"] = {
129750,
},
["Golden Fleece Effect 3"] = {
129751,
},
["Golden Fleece Effect 4"] = {
129752,
},
["Transform: Male Strongarm Private"] = {
129753,
},
["Klingenschutz"] = {
129754,
},
["Steingebunden"] = {
129755,
236514,
},
["Ryan's Test Spell"] = {
129756,
217827,
},
["Schlangenwurz ernten"] = {
129757,
},
["Ryan's Test Spell 2"] = {
129759,
232394,
},
["Player Farm - Summon Alluring Snakeroot"] = {
129760,
},
["Player Farm - Summon Growing Snakeroot"] = {
129761,
},
["Player Farm - Summon Infested Snakeroot"] = {
129762,
},
["Player Farm - Summon Parched Snakeroot"] = {
129763,
},
["Player Farm - Summon Snakeroot"] = {
129764,
},
["Player Farm - Summon Runty Snakeroot"] = {
129765,
},
["Player Farm - Summon Smothered Snakeroot"] = {
129766,
},
["Player Farm - Summon Tangled Snakeroot"] = {
129767,
},
["Player Farm - Summon Wiggling Snakeroot"] = {
129768,
},
["Player Farm - Summon Wild Snakeroot"] = {
129769,
},
["Pandaren Kid Carrying Sack"] = {
129770,
},
["Wettlauf gegen die Zeit"] = {
129772,
},
["Troll Scene - Resurrecting Thunder God - Clean-up"] = {
129774,
},
["Honigpfütze"] = {
129775,
129776,
130134,
130135,
},
["Yaungol Boss Scene Cleanup"] = {
129778,
},
["Yaungol Boss Scene Fade Back"] = {
129779,
},
["Kranichtempelverteidiger inspirieren"] = {
129783,
129786,
129791,
},
["Statue Ritual Channel, Front Right"] = {
129784,
},
["Statue Ritual Channel, Back Right"] = {
129788,
},
["Statue Ritual Channel, Back Left"] = {
129789,
},
["Statue Ritual Channel, Front Left"] = {
129790,
},
["Statue Ritual Charging Aura"] = {
129792,
},
["Mattigkeit"] = {
129793,
240102,
},
["Hoffnungsvolle Stärke"] = {
129794,
},
["Magieknolle ernten"] = {
129796,
},
["Player Farm - Summon Alluring Magebulb"] = {
129797,
},
["Player Farm - Summon Growing Magebulb"] = {
129798,
},
["Player Farm - Summon Infested Magebulb"] = {
129799,
},
["Player Farm - Summon Parched Magebulb"] = {
129800,
},
["Player Farm - Summon Runty Magebulb"] = {
129801,
},
["Player Farm - Summon Smothered Magebulb"] = {
129802,
},
["Player Farm - Summon Magebulb"] = {
129804,
},
["Player Farm - Summon Tangled Magebulb"] = {
129805,
},
["Player Farm - Summon Wiggling Magebulb"] = {
129806,
},
["Player Farm - Summon Wild Magebulb"] = {
129807,
},
["Giant Statue Suicide"] = {
129808,
},
["Alpha Visual for Players in Spirit Realm"] = {
129810,
},
["Geisterleere"] = {
129811,
},
["Hunger"] = {
129812,
143358,
213320,
302302,
438490,
439069,
439070,
439333,
},
["Captive Pandaren Spirit Visual State"] = {
129813,
},
["Scherwindkaktus ernten"] = {
129814,
},
["Player Farm - Summon Alluring Windshear Cactus"] = {
129818,
},
["Player Farm - Summon Growing Windshear Cactus"] = {
129819,
},
["Player Farm - Summon Infested Windshear Cactus"] = {
129820,
},
["Player Farm - Summon Parched Windshear Cactus"] = {
129821,
},
["Player Farm - Summon Runty Windshear Cactus"] = {
129822,
},
["Player Farm - Summon Smothered Windshear Cactus"] = {
129823,
},
["Player Farm - Summon Windshear Cactus"] = {
129824,
},
["Player Farm - Summon Tangled Windshear Cactus"] = {
129825,
},
["Player Farm - Summon Wiggling Windshear Cactus"] = {
129826,
},
["Player Farm - Summon Wild Windshear Cactus"] = {
129827,
},
["Stun and Invis Player"] = {
129829,
},
["Panflötenmelodie"] = {
129836,
},
["Scene Complete"] = {
129838,
154695,
},
["Heranziehen"] = {
129839,
129840,
129841,
351060,
351320,
351328,
351330,
395744,
395745,
441481,
},
["Raptorblatt ernten"] = {
129843,
},
["Player Farm - Summon Alluring Raptorleaf"] = {
129845,
},
["Player Farm - Summon Growing Raptorleaf"] = {
129846,
},
["Player Farm - Summon Infested Raptorleaf"] = {
129848,
},
["Player Farm - Summon Parched Raptorleaf"] = {
129849,
},
["Player Farm - Summon Runty Raptorleaf"] = {
129850,
},
["Player Farm - Summon Smothered Raptorleaf"] = {
129852,
},
["Player Farm - Summon Raptorleaf"] = {
129853,
},
["Player Farm - Summon Tangled Raptorleaf"] = {
129854,
},
["Player Farm - Summon Wiggling Raptorleaf"] = {
129855,
},
["Player Farm - Summon Wild Raptorleaf"] = {
129856,
},
["Machtwelle"] = {
129858,
},
["Klangglöckchen pflanzen"] = {
129863,
},
["Ablenkung von Salyis"] = {
129864,
},
["Brett zerbrechen"] = {
129865,
129871,
},
["Kaputt"] = {
129866,
129913,
},
["Test Beam"] = {
129870,
134893,
},
["Break Board: Wood"] = {
129872,
},
["Biertastisch"] = {
129874,
},
["Bao den Großen beschwören"] = {
129875,
},
["Ningna beschwören"] = {
129876,
},
["Qua-Ro beschwören"] = {
129878,
},
["Suchi beschwören"] = {
129879,
},
["Flitze beschwören"] = {
129880,
},
["Summon Kovok -> Vehicle"] = {
129882,
},
["Geisterschlag"] = {
129883,
137140,
137560,
196883,
274817,
1241575,
1241578,
1241587,
1299749,
},
["Uuna Buuna"] = {
129884,
},
["Klangglöckchen ernten"] = {
129887,
},
["Captive Spirit Rescued Light Beam (CSA)"] = {
129890,
},
["Zerstörbare Holzbretter"] = {
129892,
},
["Zerstörbare Bambusbretter"] = {
129893,
},
["Stapel zerstörbarer Blöcke"] = {
129894,
},
["PvP-Macht 300"] = {
129895,
},
["Abhärtung 600"] = {
129896,
},
["PvP-Macht 400"] = {
129897,
},
["PvP-Power 1000"] = {
129898,
},
["Player Farm - Summon Alluring Songbell"] = {
129900,
},
["Player Farm - Summon Growing Songbell"] = {
129902,
},
["Player Farm - Summon Infested Songbell"] = {
129903,
},
["Player Farm - Summon Songbell"] = {
129904,
},
["Player Farm - Summon Parched Songbell"] = {
129905,
},
["Player Farm - Summon Runty Songbell"] = {
129906,
},
["Player Farm - Summon Smothered Songbell"] = {
129907,
},
["Player Farm - Summon Tangled Songbell"] = {
129908,
},
["Player Farm - Summon Wiggling Songbell"] = {
129910,
},
["Player Farm - Summon Wild Songbell"] = {
129911,
},
["Break Board: Stone"] = {
129912,
},
["Zorn von Chi-Ji"] = {
129917,
},
["Donnernde erhabene Wolkenschlange"] = {
129918,
},
["Segen von Chi-Ji"] = {
129919,
},
["Create Mogu Rune Red Area Trigger"] = {
129920,
},
["Flut der Verzweiflung"] = {
129921,
129930,
},
["Sha Transform FX Base"] = {
129925,
130458,
133945,
135634,
},
["Gabe von Chi-Ji"] = {
129926,
129929,
159931,
},
["Starting Camera"] = {
129931,
},
["Grüner Shado-Pan-Reittiger"] = {
129932,
},
["Sha Transform FX Right Arm"] = {
129933,
130459,
135490,
},
["Blauer Shado-Pan-Reittiger"] = {
129934,
},
["Roter Shado-Pan-Reittiger"] = {
129935,
},
["Sha Transform FX Left Arm"] = {
129941,
130460,
},
["Sha-Verwandlung"] = {
129943,
130461,
135633,
135635,
135636,
135637,
135639,
},
["Runenfalle"] = {
129945,
139798,
287412,
353348,
},
["Spielercharakter teleportieren"] = {
129947,
170303,
170392,
217765,
246089,
272114,
305326,
305597,
316718,
319082,
347277,
347295,
},
["Quid Kill Credit"] = {
129949,
},
["Aetha Kill Credit"] = {
129950,
},
["Folgeschlag"] = {
129953,
},
["Leugnungsexplosion"] = {
129957,
129965,
},
["Flux"] = {
129960,
},
["Ratte beschwören"] = {
129961,
270146,
412374,
412375,
412376,
},
["Sha Transform FX Bubbles"] = {
129967,
130462,
133977,
},
["Emote - '3'"] = {
129968,
},
["Emote - '2'"] = {
129969,
},
["Emote - '1'"] = {
129970,
},
["Thunder King Resurrection 2"] = {
129971,
},
["Ocean Teleport"] = {
129972,
130005,
130006,
130007,
130009,
},
["Hexenbeeren pflanzen"] = {
129974,
},
["Letzter Atmer"] = {
129975,
},
["Jadekürbis pflanzen"] = {
129976,
},
["Streifenmelone pflanzen"] = {
129978,
},
["Dynastie des Stahls"] = {
129980,
},
["Hexenbeeren ernten"] = {
129983,
},
["Vollreife Hexenbeeren ernten"] = {
129984,
},
["Ruhe"] = {
129985,
},
["Ocean Blackout Aura"] = {
129986,
},
["Klingenwind"] = {
129987,
139125,
139136,
},
["Threat of Thassarian Cooldown"] = {
129989,
132709,
},
["Might of the Frozen Wastes Cooldown"] = {
129990,
},
["Player Farm - Summon Wild Witchberries"] = {
129991,
},
["Player Farm - Summon Wiggling Witchberries"] = {
129992,
},
["Player Farm - Summon Alluring Witchberries"] = {
129993,
},
["Player Farm - Summon Bursting Witchberries"] = {
129994,
},
["Player Farm - Summon Growing Witchberries"] = {
129995,
},
["Player Farm - Summon Infested Witchberries"] = {
129996,
},
["Player Farm - Summon Parched Witchberries"] = {
129997,
},
["Ocean Teleport NPC Phase"] = {
129998,
},
["Player Farm - Summon Plump Witchberries"] = {
129999,
},
["Player Farm - Summon Ripe Witchberries"] = {
130000,
},
["Player Farm - Summon Runty Witchberries"] = {
130001,
},
["Ocean Teleport NPC Ping"] = {
130002,
},
["Player Farm - Summon Smothered Witchberries"] = {
130003,
},
["Player Farm - Summon Tangled Witchberries"] = {
130004,
},
["Entfesselte Sha-Explosion"] = {
130008,
},
["Every Day I'm Pand-A-Ren Tracking Aura"] = {
130010,
},
["Das Dunkel der Nacht"] = {
130013,
},
["Schadenssphären"] = {
130014,
130015,
130016,
130017,
130018,
130019,
130020,
},
["Schadenssphäre"] = {
130021,
},
["Kraft projizieren"] = {
130024,
},
["Jadekürbis ernten"] = {
130025,
},
["Vollreifen Jadekürbis ernten"] = {
130026,
},
["Comboschlag"] = {
130027,
},
["Player Farm - Summon Alluring Jade Squash"] = {
130028,
},
["Player Farm - Summon Bursting Jade Squash"] = {
130029,
},
["Player Farm - Summon Growing Jade Squash"] = {
130030,
},
["Player Farm - Summon Infested Jade Squash"] = {
130031,
},
["Player Farm - Summon Parched Jade Squash"] = {
130032,
},
["Player Farm - Summon Plump Jade Squash"] = {
130033,
},
["Player Farm - Summon Ripe Jade Squash"] = {
130034,
},
["Player Farm - Summon Runty Jade Squash"] = {
130035,
},
["Player Farm - Summon Smothered Jade Squash"] = {
130036,
},
["Player Farm - Summon Tangled Jade Squash"] = {
130037,
},
["Player Farm - Summon Wiggling Jade Squash"] = {
130038,
},
["Player Farm - Summon Wild Jade Squash"] = {
130039,
},
["Combotritt"] = {
130040,
},
["Yaksalberei"] = {
130041,
},
["Streifenmelone ernten"] = {
130042,
},
["Vollreife Streifenmelone"] = {
130043,
},
["Player Farm - Summon Alluring Striped Melon"] = {
130045,
},
["Player Farm - Summon Bursting Striped Melon"] = {
130046,
},
["Player Farm - Summon Growing Striped Melon"] = {
130047,
},
["Player Farm - Summon Infested Striped Melon"] = {
130048,
},
["Player Farm - Summon Parched Striped Melon"] = {
130049,
},
["Player Farm - Summon Plump Striped Melon"] = {
130050,
},
["Player Farm - Summon Ripe Striped Melon"] = {
130051,
},
["Player Farm - Summon Runty Striped Melon"] = {
130052,
},
["Player Farm - Summon Smothered Striped Melon"] = {
130053,
},
["Player Farm - Summon Tangled Striped Melon"] = {
130054,
},
["Player Farm - Summon Wiggling Striped Melon"] = {
130055,
},
["Player Farm - Summon Wild Striped Melon"] = {
130056,
},
["Terracotta Warrior Despawn Aura"] = {
130067,
},
["Terracotta Warrior Despawn"] = {
130068,
},
["Whirlwind of Blades Despawn Aura"] = {
130070,
},
["Whirlwind of Blades Despawn"] = {
130071,
},
["Feuerfasshieb"] = {
130073,
131120,
131453,
131664,
131831,
131832,
131833,
},
["Balanciert auf Pfahl"] = {
130074,
130076,
131163,
},
["Thunder King Resurrection 1"] = {
130075,
},
["Verkohlung"] = {
130080,
},
["Gestohlener Notfalltaucherhelm"] = {
130082,
},
["Feurige Vernichtung"] = {
130083,
404833,
418217,
},
["Braune Reitziege"] = {
130086,
},
["Add Counter"] = {
130090,
},
["Rote Flugwolke"] = {
130092,
},
["Ominous Seedling State"] = {
130093,
},
["Remove Add Counter"] = {
130094,
},
["Player Farm - Summon Ominous Seedling"] = {
130095,
},
["Monk Jab Override Glyph Clearing"] = {
130097,
},
["Image of Visual State"] = {
130101,
},
["Anji Herbstlicht beschwören"] = {
130102,
131176,
},
["Flag Quest to See Doors"] = {
130103,
},
["Kun Herbstlicht beschwören"] = {
130104,
131175,
},
["Sun Zartherz beschwören"] = {
130105,
},
["Tracking Quest Timer Aura"] = {
130106,
},
["Martar Despawn"] = {
130107,
},
["Martar Despawn Aura"] = {
130108,
},
["Übelrübe ernten"] = {
130109,
},
["Player Farm - Summon Terrible Turnip"] = {
130110,
},
["Feverbite Despawn Aura"] = {
130112,
},
["Feverbite Despawn"] = {
130113,
},
["Griff der Angst"] = {
130115,
},
["Schaufelschlag"] = {
130116,
},
["Kidnapped Puppies Despawn"] = {
130118,
},
["Kidnapped Puppies Despawn Aura"] = {
130119,
},
["Entfesselter Schrecken"] = {
130120,
},
["Scottys Glücksmünze"] = {
130121,
},
["Weiße Reitziege"] = {
130137,
},
["Schwarze Reitziege"] = {
130138,
},
["Launch Wasps"] = {
130139,
130161,
},
["Herbstblütenbaum ernten"] = {
130140,
},
["Sha-Atem"] = {
130142,
131027,
131627,
131631,
},
["Player Farm - Summon Autumn Blossom Tree"] = {
130143,
},
["Spinnen infizieren"] = {
130144,
},
["+10 Kochkunst von Pandaria"] = {
130145,
130147,
130704,
},
["Ruhigen Sprössling beschwören"] = {
130146,
},
["Player Farm - Summon Autumn Blossom Sapling"] = {
130148,
},
["Summon Master Disarm"] = {
130152,
},
["Welle der Verzweiflung"] = {
130153,
},
["Tranquil Sprout Despawn"] = {
130155,
},
["Tranquil Sprout Despawn Aura"] = {
130156,
},
["Feenberührung"] = {
130159,
},
["Vollautomatik"] = {
130163,
130630,
133705,
},
["Autumn Blossom Sapling Visual"] = {
130164,
},
["Spring Blossom Sapling Visual"] = {
130167,
},
["Frühlingsblütenbaum ernten"] = {
130168,
},
["Frühlingsblütensetzling pflanzen"] = {
130170,
},
["Player Farm - Summon Spring Blossom Sapling"] = {
130171,
},
["Player Farm - Summon Spring Blossom Tree"] = {
130172,
},
["Glücksbringerpuppe"] = {
130173,
},
["Winter Blossom Sapling Visual"] = {
130174,
},
["Player Farm - Summon Winter Blossom Sapling"] = {
130175,
},
["Player Farm - Summon Winter Blossom Tree"] = {
130176,
},
["Intelligenzbestie"] = {
130177,
},
["Tollkopfs Tollheit"] = {
130178,
},
["Launch Wasp Martyrs"] = {
130179,
},
["Waldgeisthaft"] = {
130181,
130184,
},
["Zuckerbruch"] = {
130183,
},
["Chirurgenklinge"] = {
130185,
},
["Hilfreiches Nupsi"] = {
130186,
130194,
},
["Sägeklingenschlitzer"] = {
130187,
},
["The Final Power: Area Trigger Jaluu Warning Controller Aura"] = {
130190,
},
["The Final Power: Area Trigger Jaluu Has Wings Talk Controller Aura"] = {
130193,
},
["Helpful Wikky Kill Counter"] = {
130200,
},
["Player Farm - Tool - Cast Sprinkler 1"] = {
130204,
},
["Player Farm - Tool - Cast Sprinkler 2"] = {
130206,
},
["Korn werfen"] = {
130207,
130208,
130209,
130212,
},
["Todesbrüllen"] = {
130214,
},
["Quest Invis Detection"] = {
130215,
},
["Player Farm - Summon Tools"] = {
130217,
},
["Unverständliches Kauderwelsch"] = {
130218,
},
["Tritt vors Knie"] = {
130219,
130220,
},
["Aspekt des Wildtiers"] = {
130221,
191384,
},
["Player Farm - Tool - Summon Sprinkler 1"] = {
130222,
},
["Player Farm - Tool - Despawn Sprinkler 1"] = {
130223,
},
["Force Summon Master Disarm"] = {
130224,
},
["Player Farm - Tool - Summon Sprinkler 2"] = {
130225,
},
["Player Farm - Tool - Despawn Sprinkler 2"] = {
130226,
},
["Teng Donnermalz beschwören"] = {
130229,
},
["Teng Thundermalt Guardian Aura"] = {
130230,
},
["Test - Summon Goober Personal Vis"] = {
130232,
},
["Cannon Explosion Reversecast"] = {
130233,
},
["Cannon Explosion Trigger"] = {
130234,
},
["Pulse Wave Emitter 1"] = {
130235,
},
["Snow Pile Aggro Trigger"] = {
130236,
},
["Kanonenexplosion"] = {
130237,
132807,
274338,
276291,
286505,
},
["Pulse Wave Emitter 2"] = {
130240,
},
["Destroy + Destroyed Loop"] = {
130242,
},
["Rikkitunparade"] = {
130243,
},
["Player Farm - Criteria Debug - 02 All Infested"] = {
130244,
},
["Player Farm - Criteria Debug - 01 All Parched"] = {
130245,
},
["Barrel Explosion Reversecast"] = {
130246,
},
["Barrel Explosion Trigger"] = {
130247,
},
["Bierleck"] = {
130251,
130255,
},
["Player Farm - Tool - Despawn Pulse Wave Emitter 1"] = {
130252,
},
["Player Farm - Tool - Summon Pulse Wave Emitter 1"] = {
130253,
},
["Player Farm - Tool - Summon Pulse Wave Emitter 2"] = {
130254,
},
["Player Farm - Tool - Despawn Pulse Wave Emitter 2"] = {
130256,
},
["Reverse Cast Ride Vehicle (Seat 2 Alliance, Seat 3 Horde)"] = {
130258,
},
["Zweifel"] = {
130267,
313189,
329438,
401492,
443438,
448562,
1278214,
},
["Summon Master Runaway"] = {
130270,
},
["Monk Quest Invis"] = {
130271,
},
["Summon Master Tod"] = {
130272,
},
["Summon Master Interrupt"] = {
130273,
},
["Summon Master Stun"] = {
130274,
},
["Summon Master Pullem"] = {
130275,
},
["Summon Master Roll"] = {
130276,
},
["Balancierpfahl beschwören"] = {
130278,
130279,
131471,
},
["Elegon Achievement Pulse"] = {
130284,
},
["Purge All Debuffs"] = {
130286,
},
["Schwermutswirbel"] = {
130288,
130289,
},
["Woge der Verzweiflung"] = {
130292,
130293,
},
["[DNT] Create Noise Cancelling Zone on Zor'lok"] = {
130296,
},
["Rumsbums"] = {
130299,
},
["Bumsrums"] = {
130302,
},
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
},
["Despawn All Summons (anglers shark quest)"] = {
130304,
},
["MoP: Horde Intro Movie Start Aura"] = {
130305,
},
["Despawn Taylor & Lusshan"] = {
130307,
},
["Dreckige Tatzen"] = {
130308,
130313,
},
["Dreckklumpen"] = {
130310,
},
["Machterfüllende Flammen"] = {
130317,
130388,
},
["The Mission: Teleport Player"] = {
130321,
},
["Crane Keg"] = {
130322,
},
["Summon Skyfire Gyrocopter"] = {
130323,
},
["Lied der Harmonie"] = {
130325,
},
["Stahlherstellung"] = {
130326,
},
["Luftschlag anfordern"] = {
130373,
131071,
131072,
275356,
275357,
275387,
275426,
275427,
275438,
275449,
448017,
},
["Heißes Feuer spucken"] = {
130389,
},
["Jaspisketten"] = {
130395,
130403,
130404,
},
["Torpedorakete"] = {
130396,
130721,
131284,
131458,
133728,
133730,
133941,
157601,
157603,
},
["Leerenaura"] = {
130397,
163535,
174857,
427555,
451695,
463270,
},
["Spring Bounce"] = {
130398,
},
["Geheimnis der Nebel"] = {
130407,
},
["MoP: Horde Intro Movie PLAY"] = {
130409,
},
["Xhu'daggab beschwören"] = {
130410,
131868,
},
["Art of War Movie Aura"] = {
130412,
},
["Nazgrims Leuchtpistole"] = {
130415,
130871,
},
["Cosmetic - HoldRifle and Kneel"] = {
130416,
},
["Schlitzen und stoßen"] = {
130417,
},
["Schildschwung"] = {
130419,
},
["Pandaren Balloon Exit Movie"] = {
130420,
132212,
},
["Pandaren Balloon Exit Movie Timer Aura"] = {
130422,
132211,
},
["Push Peak of Serenity Quest"] = {
130425,
130426,
130427,
130428,
130429,
130430,
130431,
131473,
},
["Tränke brauen"] = {
130435,
},
["Ruhige Reflexion"] = {
130436,
},
["Self-Immolate"] = {
130443,
},
["Sully's Flaregun Effect"] = {
130444,
130545,
},
["War Wagon Explode"] = {
130445,
},
["Summon Gyrocopter Turret"] = {
130446,
},
["Gyrocopter Anti-Bob Aura"] = {
130455,
},
["Xhu'daggabs Runen"] = {
130456,
},
["Wildwichtelrunen"] = {
130457,
},
["Zornexplosion"] = {
130464,
130465,
},
["Ivory Starling Cosmetic"] = {
130467,
},
["Sullys Leuchtpistole"] = {
130469,
130546,
},
["Unbändiger Biss"] = {
130478,
},
["Geplanter Schlag"] = {
130479,
},
["Trigger Explosions Dummy"] = {
130482,
},
["Quilen Statuette Despawn Aura"] = {
130484,
},
["Quilen Statuette Despawn"] = {
130485,
},
["Schildstoß"] = {
130488,
},
["Ga'truls Blick"] = {
130489,
},
["Cosmetic - Combat Attack Unarmed Variant"] = {
130490,
},
["Cosmetic - Kneel (Force Tier)"] = {
130491,
},
["Artilleriefeuer"] = {
130495,
130496,
130497,
159135,
285669,
285670,
442710,
},
["Rogers' Gyrokopter beschwören"] = {
130499,
},
["Achievement Passive [DNT]"] = {
130501,
},
["Ship Explosion 1"] = {
130502,
},
["War Wagon Cargo"] = {
130504,
},
["Root with Tinted Freeze"] = {
130508,
},
["Don't Cast On Me"] = {
130509,
},
["War Wagon Barrel Missile"] = {
130511,
},
["War Wagon Drunken Rockets"] = {
130512,
},
["Schiffsexplosion"] = {
130513,
139560,
205995,
},
["Explosives Firework 3"] = {
130520,
},
["Supplies Explode Effect"] = {
130523,
},
["Random Player Target"] = {
130526,
},
["Sprung ins Getümmel"] = {
130528,
130530,
},
["Zeug in Brand setzen"] = {
130529,
135453,
},
["Sha Pillar Channel"] = {
130531,
},
["Ship Explosion 2"] = {
130532,
},
["Ship Explosion 3"] = {
130533,
},
["Schnelligkeit des Geistes"] = {
130534,
139794,
276266,
},
["Create Mogu Rune Green Area Trigger"] = {
130535,
},
["Ship Explosion - Ship 10"] = {
130536,
},
["Ship Explosion - Final"] = {
130537,
},
["Facing Channel Beam"] = {
130538,
},
["Ship Explosion - Ship 11"] = {
130540,
},
["Ship Explosion - Ship 8"] = {
130541,
},
["Ship Explosion - Ship 9"] = {
130542,
},
["Gesprengte Barrikade"] = {
130547,
130867,
},
["Holzexplosion"] = {
130548,
130556,
137662,
144381,
144382,
238464,
284489,
},
["Summon Barricade Missile Bunny 1"] = {
130553,
130862,
141299,
},
["Summon Barricade Missile Bunny 2"] = {
130554,
130876,
141300,
},
["Feuerzelte"] = {
130555,
},
["Kypari Pillars Channel"] = {
130557,
},
["Summon Barricade Explode Bunny 1"] = {
130558,
130864,
141302,
},
["Barrikadenexplosion"] = {
130561,
},
["Schnelle Barrikadenexplosionen"] = {
130562,
},
["Munition tragen"] = {
130563,
172396,
172469,
172581,
256496,
285497,
348494,
462521,
1241255,
},
["Haikotze"] = {
130564,
},
["Summoner Distance Despawn"] = {
130569,
},
["Summon Slimy Fish-Getter"] = {
130571,
},
["General Trigger 10 to Spies Leave Actors"] = {
130573,
},
["Force General Trigger 10 to Spies Leave Actors"] = {
130574,
},
["Mantid Summon Visual"] = {
130575,
},
["Mantid Scent Visual"] = {
130576,
},
["Unerträglicher Gestank"] = {
130577,
407189,
407351,
407426,
407437,
411940,
411947,
411950,
411964,
411965,
411966,
412049,
},
["Summon Barricade Missile Bunny 3"] = {
130579,
130879,
141304,
},
["Summon Barricade Missile Bunny 4"] = {
130580,
130880,
141305,
},
["Summon Barricade Explode Bunny 2"] = {
130581,
130882,
141307,
},
["Immolate - Self"] = {
130585,
},
["Summon Slimy Brewstealer"] = {
130591,
},
["Trigger Barricade Missile Bunnies 1-2"] = {
130605,
130863,
141301,
},
["Trigger Barricade Missile Bunnies 3-4"] = {
130606,
130881,
141306,
},
["[DNT] Injured"] = {
130607,
},
["Tapferkeit der Uralten"] = {
130609,
},
["Mönch"] = {
130610,
137022,
462088,
},
["[DNT] Dummy Heal"] = {
130612,
},
["Brewmaster Vendor Visual Aura"] = {
130619,
},
["Meat Explosion"] = {
130620,
130622,
151953,
151957,
},
["Ga'trul herausgefordert"] = {
130623,
},
["Großer dämonischer Zirkel: Teleportieren"] = {
130624,
},
["Ga'trul teleportiert"] = {
130625,
},
["The Right Tool For The Job: Summon Ga'trul"] = {
130626,
},
["The Right Tool For The Job: Summon Rell"] = {
130627,
},
["Angriff auf Garrosh'ar"] = {
130628,
},
["Segelmesser"] = {
130632,
},
["Seilrutschenblätter"] = {
130633,
},
["Braumeister Bo bedrohen"] = {
130635,
},
["Encumbered Warning"] = {
130638,
},
["Dicke Wumme"] = {
130639,
130640,
},
["Horde Intro Alliance Cannonfire HITS"] = {
130641,
},
["Horde Intro Alliance Cannonfire HITS (VISUAL)"] = {
130642,
},
["Der Uukhaken"] = {
130643,
131083,
},
["Dread Spray Marker (Cheng Kang)"] = {
130644,
},
["Dread Spray Marker (Yang Guoshi)"] = {
130645,
},
["Dread Spray Marker (Jinlun Kun)"] = {
130646,
},
["Lebensgeist"] = {
130649,
},
["Wassergeist"] = {
130650,
224204,
},
["Glück des Lotus"] = {
130653,
},
["Launischer Charoit"] = {
130655,
},
["Charoit des Assassinen"] = {
130656,
},
["Kunzit des Assassinen"] = {
130657,
},
["Launischer Kunzit"] = {
130658,
},
["Jinyu: Holding 3 Barrels"] = {
130659,
},
["Jinyu: Holding 2 Barrels"] = {
130660,
},
["Jinyu: Holding 1 Barrel"] = {
130661,
},
["Shredder Anti-Air Fire"] = {
130663,
},
["Seide spinnen"] = {
130665,
326009,
453888,
453889,
},
["Widerspenstiges Ungetüm"] = {
130678,
},
["Cleaning House: Jooga Barrel Aura Anim Kit"] = {
130681,
},
["Wrecked Gyrocopter"] = {
130682,
130894,
},
["Wrecked Gyrocopter 2"] = {
130683,
},
["General Trigger 7 to Hisek"] = {
130684,
},
["General Trigger 29 to Hisek"] = {
130685,
},
["Force General Trigger 7 to Kor'ik"] = {
130689,
},
["Force General Trigger 29 to Kor'ik"] = {
130694,
},
["Portal: Honigtau"] = {
130696,
},
["General Trigger 11 to Hisek"] = {
130697,
},
["Portal Effect: Honydew Village"] = {
130698,
},
["Force General Trigger 11 to Hisek"] = {
130699,
},
["Aura der Gewalt"] = {
130700,
355841,
355849,
355855,
},
["Schlechter Einfluss"] = {
130701,
145075,
},
["Portal: Pel'zin"] = {
130702,
},
["Portal Effect: Paw'don Village"] = {
130703,
},
["Verschleiert"] = {
130706,
156785,
160131,
267050,
367512,
367572,
371446,
},
["[DND] Tentacle Pet Movement"] = {
130707,
130708,
130709,
},
["Grillin'"] = {
130713,
},
["Horde Intro Alliance Cannonfire Trails SPECIAL"] = {
130717,
},
["Summon Skyfire Gyrocopter Master, Town South"] = {
130720,
},
["Blutiger Mushankadaver"] = {
130722,
},
["Into the Mists Scene End"] = {
130723,
},
["Saurok Poacher Chop"] = {
130724,
},
["Summon Skyfire Gyrocopter Master, Shredder 1"] = {
130725,
},
["Jadetentakel"] = {
130726,
},
["Sturm auf Garrosh'ar"] = {
130729,
130797,
},
["Kafa-berauschte Ziege"] = {
130730,
},
["Spyro-Rockets"] = {
130731,
},
["Corrupt Swarmborn"] = {
130744,
},
["Versucht Tasche auszurüsten"] = {
130747,
},
["Außergewöhnliche Stärke (skaliert)"] = {
130749,
},
["Pedestal of Hope: Chi-Ji's Teleport for Ghosts"] = {
130751,
},
["Dome Balrissa: Chi-Ji's Teleport for Ghosts"] = {
130752,
},
["Angkhal Pavilion: Chi-Ji's Teleport for Ghosts"] = {
130753,
},
["Cosmetic Gunship Fires"] = {
130755,
},
["Großes Parieren"] = {
130758,
},
["Venus"] = {
130759,
},
["Kunzen Ritual Cosmetic"] = {
130765,
},
["Schafsbock"] = {
130769,
},
["The Mariner's Revenge: Jiao Wounded All"] = {
130771,
},
["Mother Moth Visual"] = {
130776,
},
["Kreissäge"] = {
130778,
282898,
282945,
284158,
291263,
320144,
320145,
330434,
450580,
452715,
452716,
1214653,
},
["Mein Auge!"] = {
130785,
},
["Gib mir Hosen!"] = {
130788,
},
["Ping Sully"] = {
130789,
},
["HMC Dummy Effect Periodic Aura A"] = {
130792,
199826,
},
["Summon Skyfire Gyrocopter Master, Town Global"] = {
130794,
},
["Summon Banana Trap"] = {
130802,
},
["The King's Command Movie Aura"] = {
130804,
},
["MoP: Alliance Intro Movie PLAY"] = {
130805,
},
["Summon Ghosts from Urns - Master"] = {
130806,
},
["Cosmetic - HoldRifle and Kneel and Shoot"] = {
130808,
130809,
168048,
},
["Teleport Prep"] = {
130810,
130832,
},
["Cancel Blackout"] = {
130812,
},
["Exploding Barrels - Flying"] = {
130813,
},
["Envoy of the Alliance: Summon Mishka"] = {
130814,
},
["The Cost of War: Summon Rell"] = {
130815,
},
["Exploding Boxes - Flying"] = {
130816,
},
["Exploding Bags - Flying"] = {
130817,
},
["Du Nicht Nehmen!"] = {
130818,
},
["Schicker Hut"] = {
130819,
130820,
130822,
},
["Verdorben"] = {
130825,
427764,
},
["Explosive Flaregun Effect"] = {
130826,
130873,
},
["Summon Skyfire Gyrocopter Master, Ship 1"] = {
130829,
},
["Igitt!"] = {
130830,
338183,
},
["Rotten Turnip Explode"] = {
130831,
},
["Dämonischer Teleport"] = {
130833,
130842,
},
["Wassereimer werfen - Peons"] = {
130835,
},
["Übergeschwappt"] = {
130836,
},
["Quest - Shado-Pan Finale - Ping - Player is <= 25% Health"] = {
130839,
},
["Quest - Shado-Pan Finale - Ping - Player is <= 50% Health"] = {
130841,
},
["Tentakelhaustier"] = {
130843,
},
["Summon Skyfire Gyrocopter Master, Ship 2"] = {
130847,
},
["Verletzt"] = {
130851,
138919,
138920,
155569,
163790,
168215,
182726,
189201,
190251,
191344,
209720,
218268,
229079,
233537,
233839,
235560,
245970,
246309,
250085,
261835,
267154,
273873,
279598,
297249,
297945,
298676,
298686,
298687,
309890,
310672,
336702,
350661,
352852,
352980,
365354,
370226,
377142,
377945,
384892,
389956,
403831,
426863,
434087,
434094,
1239143,
1265409,
1303841,
},
["Schlimm verletzt"] = {
130852,
},
["Cosmetic - Warm Hands"] = {
130853,
369922,
},
["Tödlich verletzt"] = {
130855,
},
["Explosives Marker"] = {
130856,
},
["Envoy of the Alliance: Ping Teng 01"] = {
130858,
},
["Envoy of the Alliance: Ping Sunke Khang"] = {
130859,
},
["Skyfire Defense Patrols"] = {
130860,
},
["Permanent Feign Death (Stun, Anim Only)"] = {
130865,
},
["Envoy of the Alliance: Completion Event"] = {
130866,
},
["Envoy of the Alliance: Summon Daniel"] = {
130868,
},
["Envoy of the Alliance: Summon Stanton"] = {
130869,
},
["Envoy of the Alliance: Carrying Marine 01"] = {
130870,
},
["Envoy of the Alliance: Carrying Marine 02"] = {
130872,
},
["Envoy of the Alliance: Carrying Marine 03"] = {
130874,
},
["Set Rogue Rep"] = {
130877,
},
["Rübenmatsch"] = {
130878,
},
["Fallschirm der Himmelsfeuer beschwören"] = {
130883,
},
["Summon Barricade Missile Bunny 5"] = {
130884,
},
["Summon Barricade Missile Bunny 6"] = {
130885,
},
["Trigger Barricade Missile Bunnies 5-6"] = {
130886,
},
["Summon Barricade Explode Bunny 3"] = {
130887,
},
["Wildgewordenes Yak"] = {
130895,
},
["Envoy of the Alliance: Ping Stanton"] = {
130901,
},
["Linderndes Eis"] = {
130902,
130968,
},
["Envoy of the Alliance: Ping Daniel"] = {
130903,
},
["Envoy of the Alliance: Ping Mishka 01"] = {
130904,
},
["Envoy of the Alliance: Ping Mishka 02"] = {
130905,
},
["Nagende Zweifel"] = {
130906,
130910,
130911,
130912,
259868,
},
["Envoy of the Alliance: Ping Teng 02"] = {
130907,
},
["Envoy of the Alliance: Ping Sunke Khang 02"] = {
130909,
},
["Dispel"] = {
130920,
},
["forcecast"] = {
130921,
},
["make the crane do something"] = {
130922,
},
["Wurzel"] = {
130924,
130964,
},
["Zurückweisung"] = {
130925,
1270528,
1270529,
},
["Envoy of the Alliance: Clean Up"] = {
130927,
},
["Flatterfliegen"] = {
130928,
130930,
130931,
130934,
},
["Pumpkin Submerge"] = {
130929,
130932,
},
["Demolish Demolishers"] = {
130933,
133089,
},
["Dämonisches Tor (Teleport)"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["Gunship Crash Movie"] = {
130937,
},
["Dornenranken"] = {
130939,
164621,
203953,
203958,
213709,
1246228,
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
["flight"] = {
130941,
},
["Wrathion's Spellcast 02"] = {
130942,
},
["Deselect Self"] = {
130949,
},
["Wrathion's Spellcast 03"] = {
130950,
},
["Summon Alliance Gunship"] = {
130951,
},
["Ga'trul Phase Shift"] = {
130954,
},
["General Nazgrim Trigger 1"] = {
130959,
},
["Abseilstrick"] = {
130960,
261721,
},
["Summon Alliance Gunship - Exit"] = {
130961,
},
["Nazgrim beschwören"] = {
130962,
221766,
444252,
454392,
},
["Sohn von Galleon"] = {
130965,
},
["Dispel 2"] = {
130967,
},
["Rappelling Rope Aura"] = {
130970,
131992,
},
["Pulvergeschoss"] = {
130973,
130994,
},
["Sha Ground Effect 1"] = {
130974,
},
["Schlafender Shed-Ling"] = {
130979,
130983,
},
["Glückliches Schwein"] = {
130984,
},
["Piggy Eat"] = {
130986,
},
["Schläfriges Schweinchen"] = {
130990,
},
["Doren Kill Credit"] = {
130992,
},
["Ping Doren"] = {
130993,
},
["Summon Gunship Turret, Left"] = {
130996,
},
["Summon Gunship Turret, Middle"] = {
130997,
},
["Summon Gunship Turret, Right"] = {
130998,
},
["Nazgrim beschwören (MEISTER)"] = {
131001,
},
["Zin beschwören"] = {
131006,
},
["Konk Phase Shift"] = {
131008,
},
["Spider Egg Cosmetic"] = {
131009,
},
["Sha-Tentakel"] = {
131011,
131012,
},
["Eierbeutelexplosion"] = {
131013,
},
["Cut Scene - Naval Finale"] = {
131014,
},
["Gyrocopter Anim Set, MountFlightRun"] = {
131017,
},
["Gyrocopter Anim Set, MountFlightBackwards"] = {
131018,
},
["Gyrocopter Anim Set, CustomSpell01"] = {
131019,
},
["Gyrocopter Anim Set, Takeoff + MountFlightRun"] = {
131020,
},
["Verfrüht"] = {
131021,
},
["Echonetzspinnenjunges beschwören"] = {
131023,
},
["Gyrocopter Anim Set, Ground"] = {
131025,
},
["Echonetztoxin"] = {
131033,
},
["[DNT] Make Player Vehicle"] = {
131035,
},
["Aschezähne"] = {
131036,
},
["Permanent Feign Death (Blood Pool and Flies)"] = {
131041,
},
["Challenge Gong"] = {
131042,
},
["Sha-Ansturm"] = {
131044,
},
["Player Farm - Harvest Rep"] = {
131047,
},
["Mönchsring"] = {
131048,
},
["Gongbar"] = {
131049,
131050,
},
["Das starke Kohlenbecken anzünden"] = {
131051,
},
["Mal von Korven"] = {
131052,
},
["The Mission Scene - JF"] = {
131057,
},
["The Mission Scene End"] = {
131059,
},
["Carry Pandaren Cannon State"] = {
131062,
},
["Altmodisches Insektenvernichtungsmittel halten"] = {
131063,
},
["Gießkanne halten"] = {
131064,
163424,
},
["Pflug halten"] = {
131065,
},
["Starkarmfausthieb"] = {
131066,
313795,
339926,
352322,
},
["Meisterschaft: Wildgeist"] = {
131073,
},
["Gyrokopterangriff"] = {
131074,
131075,
},
["Schirm halten"] = {
131076,
473790,
},
["Spirit Detection"] = {
131082,
},
["Eisiger Atem"] = {
131084,
221297,
386992,
392281,
},
["Bernkorrosion"] = {
131085,
},
["Hexenbeerensamen auswerfen"] = {
131093,
},
["Jadekürbissamen auswerfen"] = {
131094,
},
["Streifenmelonensamen auswerfen"] = {
131095,
},
["Summon Master Ox"] = {
131102,
},
["Schleichende Zweifel"] = {
131105,
131106,
131107,
},
["Haibiss"] = {
131109,
142293,
223968,
302880,
},
["[DNT] Shark Attack"] = {
131111,
},
["Gebräublase"] = {
131127,
131143,
131157,
},
["Cosmetic - Parachute Back-Pack"] = {
131129,
},
["Klauenriss"] = {
131130,
400050,
},
["Tiererholung"] = {
131132,
},
["Chen trägt ein Fass"] = {
131144,
},
["Blutiges Opfer"] = {
131145,
},
["Blutdurstig"] = {
131147,
135544,
445909,
445916,
471186,
},
["Brew Bubble Summon Trigger"] = {
131148,
},
["Brew Bubble Summon Effect"] = {
131149,
},
["Blutwahnsinnig"] = {
131150,
268604,
268605,
378063,
},
["Mal des Geparden"] = {
131151,
},
["Glyphe 'Gepard'"] = {
131152,
},
["Pikser"] = {
131154,
265699,
},
["Mount Pole Dummy"] = {
131158,
},
["Brew Bubble Instakill"] = {
131161,
},
["Schreckensruf"] = {
131164,
131167,
387391,
387392,
387393,
},
["Knock on Wood: Force Reaction"] = {
131165,
},
["Pandarenvogelscheuche"] = {
131171,
},
["Horrorschuppengift"] = {
131173,
},
["Schreckensstärke"] = {
131174,
},
["Trennen"] = {
131177,
199652,
1234201,
},
["Pandaren Scarecrow - Crow"] = {
131178,
},
["Announce Akkokoz Spawn"] = {
131179,
},
["Announce Shoxtik Spawn"] = {
131180,
},
["Announce Terror Spawn"] = {
131181,
},
["Bernsplitter"] = {
131182,
131183,
131184,
131185,
131186,
},
["Pflanzen entfernen"] = {
131187,
},
["Schaufel halten"] = {
131188,
},
["Schiffsexplosion 4"] = {
131189,
},
["Airship Crash 1"] = {
131192,
},
["Dorens Gyrokopter beschwören"] = {
131194,
},
["Eingedellte Schaufel erstellen"] = {
131195,
},
["Malik beschwören"] = {
131196,
131427,
},
["Zor'lok beschwören"] = {
131197,
},
["Ruf der Höhlenmutter"] = {
131199,
},
["Jadeblütenfeuerwerk"] = {
131200,
131258,
146649,
},
["Zor'loks Ruf"] = {
131201,
},
["Pfad der Jadeschlange"] = {
131204,
},
["Pfad des Starkbiers"] = {
131205,
},
["Pfad der Shado-Pan"] = {
131206,
},
["Cosmetic Fire"] = {
131207,
},
["Betroffen"] = {
131208,
1246651,
},
["Herbstblumenfeuerwerk"] = {
131210,
131256,
146651,
},
["Scheinendes Tüftlergetriebe"] = {
131211,
},
["Frakturiertes Tüftlergetriebe"] = {
131212,
},
["Präzises Tüftlergetriebe"] = {
131213,
},
["Spiegelndes Tüftlergetriebe"] = {
131214,
},
["Massives Tüftlergetriebe"] = {
131215,
},
["Glattes Tüftlergetriebe"] = {
131216,
},
["Funkelndes Tüftlergetriebe"] = {
131217,
},
["Fragiles Tüftlergetriebe"] = {
131218,
},
["Zenteleportation"] = {
131220,
},
["Zen"] = {
131221,
},
["Pfad des Mogukönigs"] = {
131222,
},
["Runty Visual: Witchberries"] = {
131224,
},
["Pfad der Untergehenden Sonne"] = {
131225,
},
["Runty Visual: Striped Melon"] = {
131227,
},
["Pfad des Schwarzen Ochsen"] = {
131228,
},
["Pfad der Scharlachroten Mitra"] = {
131229,
},
["Tausend Jahre altes Wasser einsammeln"] = {
131230,
},
["Pfad der Scharlachroten Klinge"] = {
131231,
},
["Pfad des Nekromanten"] = {
131232,
},
["Schattig"] = {
131233,
449682,
},
["In die Schatten"] = {
131235,
176519,
176521,
176522,
183666,
183789,
192323,
197414,
245856,
245864,
245871,
422965,
1267009,
1267012,
1267021,
},
["kil'ruk beschwören"] = {
131236,
},
["Runty Visual: Jade Squash"] = {
131237,
},
["Runty Visual: Enigma Seed"] = {
131238,
},
["Runty Visual: Magebulb"] = {
131239,
},
["Runty Visual: Raptorleaf"] = {
131240,
},
["Runty Visual: Snakeroot"] = {
131242,
},
["Runty Visual: Songbell"] = {
131243,
},
["Runty Visual: Windshear Cactus"] = {
131244,
},
["Pfad der Herausforderung"] = {
131245,
131246,
131247,
131248,
131249,
131250,
131251,
131252,
131253,
},
["Jade Blossom Channel"] = {
131254,
},
["Arbeiter rufen"] = {
131257,
368763,
},
["Aus den Schatten springen"] = {
131266,
131271,
131276,
},
["Käferschwarm"] = {
131272,
131273,
131274,
131275,
454818,
460034,
460047,
460048,
460050,
},
["Gina Lehmkrall beschwören"] = {
131280,
},
["Vote 1 Complete"] = {
131281,
},
["Meisterpirscher"] = {
131283,
},
["Schalleruption"] = {
131287,
131290,
131292,
},
["Todesschutz"] = {
131288,
},
["Gyrocopter Bombing Run Doppleganger"] = {
131291,
},
["Player Farm - Criteria Debug - 03 All Wiggling"] = {
131293,
},
["Player Farm - Criteria Debug - 04 All Alluring"] = {
131294,
},
["Player Farm - Criteria Debug - 05 All Smothered"] = {
131295,
},
["Player Farm - Criteria Debug - 06 All Wild"] = {
131296,
},
["Player Farm - Criteria Debug - 07 All Runty"] = {
131297,
},
["Player Farm - Criteria Debug - 08 All Tangled"] = {
131298,
},
["Player Farm - Criteria Debug - 09 All Bursting"] = {
131299,
},
["Player Farm - Criteria Debug - 10 All Growing"] = {
131300,
},
["Player Farm - Criteria Debug - 11 All Ripe"] = {
131301,
},
["Player Farm - Criteria Debug - 12 All Plump"] = {
131302,
},
["Monk Quest Invis (TEST)"] = {
131304,
},
["Player Farm - Criteria Debug - 00 All Tilled Soil"] = {
131305,
},
["Summon Debug Mob"] = {
131306,
},
["Magisches Leckerli"] = {
131307,
},
["Voller Zweifel"] = {
131308,
131812,
},
["Gebräuspritzer"] = {
131309,
},
["Wasser speien"] = {
131315,
},
["Verschüttetes Bier"] = {
131316,
},
["Allianzfeuerwerk"] = {
131317,
171072,
},
["Hordenfeuerwerk"] = {
131318,
171073,
},
["Klingen ermächtigen"] = {
131320,
},
["Vote 3 Complete"] = {
131323,
},
["Leichnam ausgraben"] = {
131325,
},
["Shed-Ling gefangen"] = {
131327,
},
["Ebenenfalken gefangen"] = {
131328,
},
["Zottelhorn gefangen"] = {
131330,
},
["Summon Nana Mudclaw"] = {
131332,
},
["Vote 4 Complete"] = {
131334,
},
["Xarils Feuertrank"] = {
131337,
131340,
},
["Brawl Sound - Alliance, Fight (DNT)"] = {
131338,
},
["Stofffetzen"] = {
131339,
282088,
},
["Priorities - Update Phases/Flag Tracking"] = {
131341,
},
["Priorities - Update Phases/Un-Flag Tracking"] = {
131342,
},
["Xarils Heiltrank"] = {
131343,
131344,
},
["Meet the Mayor Credit"] = {
131345,
},
["Hand des Manipulators"] = {
131346,
},
["Congealed Terror Visual"] = {
131348,
},
["Vote 5 Complete"] = {
131349,
},
["Vote 6 Complete"] = {
131351,
},
["Pandariafeuerwerk"] = {
131353,
},
["Airship Crash 2"] = {
131354,
},
["Schlingrankenstaub"] = {
131355,
203319,
},
["Geronnener Schrecken"] = {
131356,
},
["Kai-Lin beschwören"] = {
131357,
},
["Airship Crash 3"] = {
131358,
},
["General Trigger 7 to Gi-Oh"] = {
131362,
},
["Force General Trigger 7 to Gi-Oh"] = {
131363,
},
["Summon Tour Guide"] = {
131365,
},
["Gina beschwören"] = {
131373,
},
["Nana beschwören"] = {
131374,
},
["Märchenstunde"] = {
131378,
},
["Fluch von Ga'trul"] = {
131379,
131380,
},
["Nazgrim Sha Effects"] = {
131382,
},
["Pheromonteich"] = {
131383,
131384,
},
["Pheromonschauer"] = {
131386,
},
["Nachwirkungen"] = {
131388,
131389,
131393,
157853,
194431,
194432,
362025,
369650,
369651,
373500,
386398,
386400,
395667,
395668,
395669,
},
["Ga'truls Verdammnis"] = {
131391,
131392,
},
["Schwärmende Insekten"] = {
131394,
251730,
251735,
},
["Gi-Oh beschwören"] = {
131396,
131426,
},
["Gi-Oh in der Nähe von Ellie beschwören"] = {
131397,
},
["Verteidigungsstellung"] = {
131399,
},
["World Generic Dismount/Cancel Shapeshift (Self)"] = {
131403,
},
["Hartnäckiger Krautstaub"] = {
131405,
},
["Fass schleudern"] = {
131406,
131851,
203574,
1237849,
},
["Bernstachel"] = {
131407,
131408,
},
["Force Cast - Toss Barrel"] = {
131413,
},
["Encroaching Weed Buddy Aura"] = {
131416,
},
["Priorities - Gi-Oh Holding 1 Keg"] = {
131417,
},
["Priorities - Gi-Oh Holding 3 Kegs"] = {
131418,
},
["Priorities - Gi-Oh Holding 5 Kegs"] = {
131419,
},
["Gepanzerte Vorderseite"] = {
131421,
},
["Priorities - Quest Credit"] = {
131423,
},
["Überkopfhieb"] = {
131424,
},
["CKS Area Trigger Dummy Timer Aura, Self"] = {
131425,
131778,
},
["Voress'thaliks Hass"] = {
131428,
},
["Priorities - Gi-Oh Holding 2 Kegs"] = {
131433,
},
["Priorities - Gi-Oh Holding 4 Kegs"] = {
131434,
},
["Priorities - Gi-Oh Holding 6 Kegs"] = {
131435,
},
["Ship 1 Explosive Check Stacker"] = {
131439,
},
["Ship 2 Explosive Check Stacker"] = {
131443,
},
["Teufelsenergien"] = {
131446,
},
["Abandon \"Priorities\" Clean Up"] = {
131449,
},
["Nektarprobe"] = {
131450,
},
["The Final Blow: General Trigger to Actors"] = {
131454,
},
["The Final Blow: General Trigger Convo Bunny"] = {
131456,
},
["Priorities - Gi-Oh - Idle Chatter"] = {
131457,
},
["Sumpflilie beschwören"] = {
131461,
},
["Holding Archery Target"] = {
131462,
},
["Priorities - Completion Trigger"] = {
131463,
},
["Geistereisenschildstachel"] = {
131464,
131465,
131928,
},
["Ping Honeydew Village Actors"] = {
131466,
},
["Ping Taran Zhu Completion Event"] = {
131470,
},
["Capper Boss Jump"] = {
131472,
},
["Peitschenknall"] = {
131485,
183751,
},
["Aufreizend"] = {
131486,
187725,
},
["Allerbeste Freunde"] = {
131493,
},
["Player Farm - Initial Critiera Setup"] = {
131494,
},
["Pink Bow Cosmetic"] = {
131495,
},
["Zur Mauer springen"] = {
131496,
131497,
},
["Delora Lionheart Healing Phase Ping Area Trigger"] = {
131501,
},
["Korga Strongmane Healing Phase Ping Area Trigger"] = {
131502,
},
["Wassersprechen"] = {
131503,
143860,
},
["Fearless Enabler"] = {
131504,
},
["Turtle Rumble"] = {
131505,
},
["Shaplosion"] = {
131506,
},
["Try To Ride Vehicle"] = {
131507,
},
["Unkontrolliertes Verbannen"] = {
131510,
},
["Stechen wie eine Biene"] = {
131511,
},
["Debug Mine Cart Speed"] = {
131518,
},
["Goldener Traumzustand"] = {
131519,
},
["Trank des verrückten Tempos"] = {
131520,
},
["Ashyo's Vision: Summon Golden Dream Visual Bunny"] = {
131525,
},
["Alliance Insignia Visual"] = {
131527,
},
["Horde Insignia Visual"] = {
131528,
},
["Sha Shooter Spawn [DNT]"] = {
131531,
},
["Fensterstoß"] = {
131533,
},
["Airship Crash 1b"] = {
131535,
},
["Item - Druid PvP Set Balance 4P Bonus"] = {
131536,
},
["Item - Druid PvP Set Feral 4P Bonus"] = {
131537,
},
["The Golden Dream: Ping Yan 01"] = {
131539,
},
["The Golden Dream: Ping Yan 02"] = {
131540,
},
["The Golden Dream: Ping Yan 03"] = {
131541,
},
["Unerbittlicher Griff"] = {
131542,
131547,
136410,
},
["Eisige Kugel"] = {
131543,
},
["Eisige Splitter"] = {
131545,
131546,
165085,
165086,
375876,
375877,
375878,
380179,
},
["Verbessertes Gewitter"] = {
131549,
},
["Eisige Kugeln beschwören"] = {
131550,
},
["Eisige Kugel beschwören"] = {
131551,
131552,
},
["Hitzeblitz"] = {
131553,
},
["Waffe der Frostflamme"] = {
131554,
},
["Aegis des Geistwandlers"] = {
131557,
131558,
378077,
378078,
},
["Eissäule"] = {
131559,
},
["Klopfen und Hächseln"] = {
131560,
131568,
131569,
131571,
131585,
},
["Manatee bei Bannung"] = {
131561,
},
["Reichweitenbonus für 'Furorfäuste'"] = {
131562,
},
["Bausatz des Tüftlers"] = {
131563,
},
["Arkane Intensität"] = {
131564,
142978,
375618,
},
["Vergiftetes Messer werfen"] = {
131565,
},
["Item - Priest PvP Set Discipline/Holy 4P Bonus"] = {
131566,
},
["Hofplünderer von Kunzen beschwören"] = {
131573,
},
["Nazgrims Axt"] = {
131579,
},
["Muschelschalenband"] = {
131582,
},
["Den Scherenfürsten beschwören"] = {
131583,
},
["Become Tapped by Target (1 dmg) - Current Target"] = {
131586,
},
["Gabe aus der Tiefe"] = {
131587,
262997,
303587,
},
["Sha Twist[DNT]"] = {
131588,
},
["Pandarischer Wassergeist"] = {
131590,
},
["Chrysokoll"] = {
131593,
},
["[DNT] Sha Transform FX Both Weapons (Until Cancelled)"] = {
131598,
},
["Sha-induzierte Raserei"] = {
131601,
131602,
},
["Berneruption"] = {
131614,
131620,
131622,
276871,
276930,
276931,
},
["Item - Mage PvP Set 2P Bonus"] = {
131618,
},
["Item - Mage PvP Set 4P Bonus"] = {
131619,
},
["Generic Dummy Aura 2"] = {
131621,
134577,
143823,
},
["Doren beschwören"] = {
131625,
},
["Cosmetic Shield"] = {
131628,
131629,
},
["Schallsturm"] = {
131630,
},
["Item - Warlock PvP Set 2P Bonus"] = {
131632,
},
["Item - Paladin PvP Set Retribution 2P Bonus"] = {
131633,
},
["Kreuzzug"] = {
131634,
384392,
1253598,
},
["Theramore Scene Prevention Aura"] = {
131636,
},
["Die Vögel"] = {
131637,
131894,
131900,
131951,
131952,
213835,
289738,
289739,
289741,
459759,
459760,
1232993,
},
["Sha-Regen"] = {
131640,
131641,
},
["Force General Trigger to Paratroopers"] = {
131645,
},
["Summon Rogers for Rally Speech"] = {
131647,
},
["Doren Phase Shift"] = {
131648,
},
["Nazgrim's Axe - Sheathed"] = {
131651,
},
["Faustschlag"] = {
131652,
136146,
136147,
},
["Fokussierte Verderbnis"] = {
131653,
},
["Verspielt"] = {
131658,
},
["Switch Flags"] = {
131663,
},
["Item - Paladin PvP Set Holy 4P Bonus"] = {
131665,
},
["Item - Warrior PvP Set 4P Bonus"] = {
131668,
133277,
},
["Rubellit"] = {
131686,
},
["Rot"] = {
131687,
243755,
261129,
309971,
466243,
},
["Dioptas"] = {
131688,
},
["Aragonit"] = {
131690,
},
["Kunzit"] = {
131691,
},
["Goldberyll"] = {
131695,
},
["Schattenrune"] = {
131696,
152688,
152690,
152696,
163143,
164698,
164699,
164700,
170039,
170041,
170042,
227438,
453744,
},
["Summon Swallowed Spearscamp"] = {
131709,
},
["Reeltime Strategy: AICast Tug Line 2"] = {
131713,
},
["Reeltime Strategy: AICast Tug Line 3"] = {
131716,
},
["Reeltime Strategy: AICast Tug Line 4"] = {
131719,
},
["Staubnova"] = {
131721,
},
["Reeltime Strategy: Summon Jiao Tentacle"] = {
131722,
},
["Reeltime Strategy: Summon Master Angler Ju Lien"] = {
131723,
},
["Krötaklysmus"] = {
131725,
},
["Verderbter Hieb"] = {
131726,
135728,
135807,
},
["Reeltime Strategy: Ju Lien's Catch"] = {
131728,
},
["Zehrender Hass"] = {
131729,
135776,
},
["Reeltime Strategy: Serpent Rod Missile"] = {
131730,
},
["Blindes Herumfuchteln"] = {
131733,
131734,
},
["Verringerte Abklingzeit für 'Eisenborke'"] = {
131739,
},
["Reeltime Strategy: Ride Jiao Tentacle"] = {
131741,
},
["Toxischer Stoß"] = {
131743,
},
["Reeltime Strategy: Summon Jiao Spawn 02"] = {
131746,
},
["Reeltime Strategy: Summon Jiao Spawn 03"] = {
131747,
},
["Reeltime Strategy: Summon Jiao Spawn 04"] = {
131748,
},
["Ten Foot Pole Vehicle Visual"] = {
131750,
},
["Psycho Mantid: Summon Tik vs Kree'zot Bunny"] = {
131751,
},
["Psycho Mantid: Ping Kree'zot 01"] = {
131752,
},
["Psycho Mantid: Ping Kree'zot 02"] = {
131753,
},
["Psycho Mantid: Ping Tik 01"] = {
131754,
},
["The Right Tool for the Right Job: General Trigger to Actors"] = {
131756,
},
["Geheimnisse des Steins"] = {
131759,
},
["Zweihandstoß"] = {
131762,
140112,
},
["Einhandstoß"] = {
131763,
},
["Schnelligkeit der Wildnis"] = {
131768,
},
["Bloody Water Cosmetic"] = {
131770,
},
["Divine Hymn"] = {
131773,
},
["Bloß ein Bananenbaum..."] = {
131775,
},
["Serpentin"] = {
131776,
},
["Zu groß geratener Saurok"] = {
131777,
},
["Teleport Player to Klaxxi'vess"] = {
131779,
},
["Kovok den Zerstörer beschwören"] = {
131780,
},
["Abandon Test Drive"] = {
131782,
},
["Brauhelm"] = {
131785,
278290,
},
["The Mariner's Revenge: Ping Soggy 01"] = {
131789,
},
["The Mariner's Revenge: Ping Soggy 02"] = {
131793,
},
["The Mariner's Revenge: Ping Soggy 03"] = {
131794,
},
["The Mariner's Revenge: Ping Soggy 04"] = {
131795,
},
["The Mariner's Revenge: Ping Soggy 05"] = {
131796,
},
["Water Spout Targeting"] = {
131799,
131802,
},
["The Mariner's Revenge: Summon Jiao Actor"] = {
131805,
},
["Pandarenbräu werfen"] = {
131806,
},
["Despawn Kovok"] = {
131807,
},
["Harpunenfieber"] = {
131810,
},
["The Mariner's Revenge: Ping Soggy 06 (Completion)"] = {
131811,
},
["Windbombe"] = {
131813,
131814,
131830,
131835,
131836,
131842,
},
["The Mariner's Revenge: Jiao Lightning"] = {
131815,
},
["The Mariner's Revenge: Summon Lightning Bunny"] = {
131816,
},
["The Mariner's Revenge: Summon Lightning Bunny 2"] = {
131817,
},
["The Mariner's Revenge: Abandon Boat"] = {
131818,
},
["Affenbande"] = {
131819,
},
["Carry Keg"] = {
131820,
},
["Affenbandenbraufass"] = {
131821,
},
["Mazu's Bounty: Summon Ju Lien"] = {
131822,
},
["Mazu's Bounty: Summon Ka'roz"] = {
131823,
},
["Mazu's Bounty: Completion"] = {
131824,
},
["Mazu's Bounty: Summon Ka'roz Amber"] = {
131825,
},
["Ka'roz Visual State"] = {
131826,
},
["Mazu's Bounty: Get off me, insolent crabs!"] = {
131827,
},
["Dynamitexplosion"] = {
131838,
133215,
133986,
257863,
279186,
311818,
},
["Paragon Chat Reverse Cast"] = {
131839,
},
["Paragon Chat Ping - Kil'ruk and Ka'roz"] = {
131840,
},
["Paragon Chat - Kil'ruk and Ka'roz"] = {
131841,
},
["Von einem Speer aufgespießt"] = {
131843,
},
["Von einem Schwert aufgespießt"] = {
131846,
301093,
},
["Kriegsmaschine"] = {
131847,
262231,
262232,
},
["Ruderbootwelle"] = {
131850,
},
["Teng Holding 1 Keg"] = {
131855,
},
["Teng Holding 2 Keg"] = {
131856,
},
["Teng Holding 3 Keg"] = {
131857,
},
["Teng Holding 4 Keg"] = {
131858,
},
["Teng Holding 5 Keg"] = {
131859,
},
["Teng Holding 6 Keg"] = {
131860,
},
["Defense Nuke"] = {
131864,
},
["Prächtiger Balg"] = {
131865,
},
["Rells Gyrokopter herbeirufen"] = {
131866,
},
["Kanonenkugeltragender Orc"] = {
131870,
},
["Paragon Chat: Kil'ruk 01"] = {
131872,
},
["Paragon Chat: Kil'ruk 02"] = {
131873,
},
["Paragon Chat: Ka'roz 01"] = {
131874,
},
["Paragon Chat: GT to Kaz'tik"] = {
131875,
},
["Paragon Chat: GT to Rik'kal"] = {
131876,
},
["Paragon Chat: GT to Skeer"] = {
131877,
},
["Paragon Chat: GT to Xaril"] = {
131878,
},
["Paragon Chat: GT to Hisek"] = {
131879,
},
["Paragon Chat: GT to Korven"] = {
131880,
},
["Paragon Chat: GT to Iyyokuk"] = {
131881,
},
["Leckgeschlagen"] = {
131882,
},
["Paragon Chat Ping - Rik'kal and Skeer"] = {
131884,
},
["Paragon Chat - Rik'kal and Skeer"] = {
131885,
},
["Paragon Chat Ping - Xaril and Hisek"] = {
131886,
},
["Paragon Chat Ping - Kaz'tik and Korven"] = {
131887,
},
["Paragon Chat Ping - Rik'kal and Kaz'tik"] = {
131888,
},
["Paragon Chat Ping - Skeer and Iyyokuk"] = {
131889,
},
["Ping Saurok"] = {
131892,
},
["Paragon Chat - Xaril and Hisek"] = {
131893,
},
["Zerfleischender Stoß"] = {
131895,
},
["Zerfleischende Stöße"] = {
131896,
},
["Fies"] = {
131899,
},
["Paragon Chat - Kaz'tik and Korven"] = {
131902,
},
["Kearnen's Sniper Rifle"] = {
131904,
},
["Paragon Chat - Rik'kal and Kaz'tik"] = {
131906,
},
["Müffelnd"] = {
131909,
328053,
470373,
470376,
1218064,
},
["Aggressiv"] = {
131911,
243192,
243193,
243557,
243559,
},
["Fies und wütend"] = {
131913,
},
["Aggressiv und müffelnd"] = {
131914,
},
["Wütend und aggressiv"] = {
131917,
},
["Fies und müffelnd"] = {
131918,
},
["Fies, müffelnd, wütend und aggressiv"] = {
131920,
},
["Paragon Chat - Skeer and Iyyokuk"] = {
131921,
},
["Gezüchtigt"] = {
131924,
},
["[DNT] Shado-pan Jump"] = {
131927,
131937,
131938,
131939,
},
["Tapferkeitspunkte +20"] = {
131933,
},
["Tapferkeitspunkte +10"] = {
131935,
},
["Tapferkeitspunkte +5"] = {
131936,
},
["Klumpen aus klebrigem Schleim"] = {
131940,
131941,
},
["Waterspeaker Staff Visual"] = {
131943,
},
["Alliance Intro Cannonfire"] = {
131945,
},
["Force Cast - Dummy to Rocks"] = {
131953,
},
["The Dissector Wakens: Summon Rik'kal"] = {
131958,
},
["The Dissector Wakens: Boss Whisper 1"] = {
131959,
},
["Trigger Force Cast - Summon Kaz'tik"] = {
131964,
},
["Force Cast - Summon Kaz'tik"] = {
131965,
},
["Kaz'tik Summon Kovok Trigger"] = {
131967,
},
["Force Cast - Summon Kovok - Feed or Be Eaten"] = {
131969,
},
["Anmut des Windes"] = {
131970,
131971,
131972,
382516,
414607,
414609,
414610,
414614,
414615,
414619,
414627,
},
["Teleport Player to Ji"] = {
131974,
},
["Teleportauslöser"] = {
131975,
},
["Ally/Horde Argument Trigger Aura"] = {
131983,
},
["Summon Feast Visual"] = {
131989,
},
["Heilender Gesang des Sängers"] = {
131990,
},
["Stärkungseffekte aufheben"] = {
131997,
338327,
},
["Schreckenshiebe"] = {
132000,
132007,
262150,
315961,
315962,
},
["Generic Area Trigger Aura"] = {
132001,
},
["Fiery Explosion w/ Projectile"] = {
132002,
133844,
},
["Selbstwurzelung"] = {
132014,
},
["Windgepeitscht"] = {
132019,
235019,
235021,
288329,
288391,
382817,
390421,
466846,
},
["Become Tapped by Target's Passed GUID (1 dmg) - Current Target"] = {
132033,
},
["Donnernde Rubinwolkenschlange"] = {
132036,
},
["General Trigger 3 to Raccoon"] = {
132038,
},
["Force General Trigger 3 to Raccoon"] = {
132039,
},
["Cancel Lordaeron Cutscene"] = {
132043,
},
["Kovok wächst - 5%"] = {
132049,
},
["Kovok wächst - 10%"] = {
132050,
},
["Kovok wächst - 15%"] = {
132051,
},
["Kovok wächst - 20%"] = {
132052,
},
["Kovok wächst - 25%"] = {
132053,
},
["Kovok wächst - 30%"] = {
132054,
},
["Jump to Combat Spot 02"] = {
132055,
},
["Player Farm - Horde Phase Cast"] = {
132056,
},
["Qobi's Axe Aura DNT"] = {
132057,
},
["Player Farm - Horde Phase 0"] = {
132058,
},
["Player Farm - Horde Phase 1"] = {
132059,
},
["Player Farm - Horde Phase 2"] = {
132060,
},
["Kovok Jump Charge"] = {
132062,
},
["Player Farm - Horde Phase 3"] = {
132063,
},
["Player Farm - Horde Phase 4"] = {
132064,
},
["Player Farm - Horde Phase 5"] = {
132065,
},
["Player Farm - Horde Phase 6"] = {
132066,
},
["Player Farm - Horde Phase 7"] = {
132067,
},
["Player Farm - Horde Phase 8"] = {
132068,
},
["Player Farm - Horde Phase 9"] = {
132069,
},
["Player Farm - Horde Phase 10"] = {
132070,
},
["Player Farm - Horde Phase 11"] = {
132071,
},
["Player Farm - Horde Phase 12"] = {
132072,
},
["Player Farm - Horde Phase 13"] = {
132073,
},
["Player Farm - Horde Phase 14"] = {
132074,
},
["Player Farm - Horde Phase 15"] = {
132075,
},
["Player Farm - Alliance Phase 0"] = {
132076,
},
["Player Farm - Alliance Phase 1"] = {
132077,
},
["Player Farm - Alliance Phase 2"] = {
132078,
},
["Player Farm - Alliance Phase 3"] = {
132079,
},
["Player Farm - Alliance Phase 4"] = {
132080,
},
["Player Farm - Alliance Phase 5"] = {
132081,
},
["Player Farm - Alliance Phase 6"] = {
132082,
},
["Player Farm - Alliance Phase 7"] = {
132083,
},
["Player Farm - Alliance Phase 8"] = {
132084,
},
["Player Farm - Alliance Phase 9"] = {
132085,
},
["Player Farm - Alliance Phase 10"] = {
132086,
},
["Player Farm - Alliance Phase 11"] = {
132087,
},
["Player Farm - Alliance Phase 12"] = {
132088,
},
["Player Farm - Alliance Phase 13"] = {
132089,
},
["Player Farm - Alliance Phase 14"] = {
132090,
},
["Player Farm - Alliance Phase 15"] = {
132091,
},
["Player Farm - Alliance Phase Cast"] = {
132092,
},
["Geronnene Verzweiflung"] = {
132093,
},
["Congealed Despair Visual"] = {
132094,
},
["Verzweiflungsruf"] = {
132095,
},
["Silent Assassin - Tracking Aura"] = {
132097,
},
["Feiger Ausweg"] = {
132098,
},
["Silent Assassin - Forcecast Tracking Aura"] = {
132100,
},
["Silent Assassin Credit"] = {
132101,
},
["Abgeschirmt"] = {
132103,
133249,
298013,
368860,
406304,
412754,
433412,
434396,
435443,
435584,
1250061,
1312578,
},
["Zone Restriction - Redridge"] = {
132108,
},
["Silent Assassin - Tracking Aura - Credit Ready"] = {
132110,
},
["Buch bergen"] = {
132111,
},
["[DNT] Clear .EchoLocation on my creator"] = {
132112,
},
["Adjunct Sha Spawn Visual"] = {
132114,
},
["Silent Assassin"] = {
132115,
},
["Aschegrauer Pandarenphönix"] = {
132117,
},
["Smaragdgrüner Pandarenphönix"] = {
132118,
},
["Violetter Pandarenphönix"] = {
132119,
},
["Jump to Combat Spot 01"] = {
132121,
},
["Jump to Combat Spot 03"] = {
132122,
},
["The Rumpus: Count Combatants"] = {
132126,
},
["The Debriefing 01: Credit"] = {
132159,
},
["Generic - Despawn Guardian when Aura Removed from Demon Creator"] = {
132160,
},
["Summon Zin'Jun - Area Aura"] = {
132161,
},
["Abandon - Clean Up All Spawns"] = {
132166,
},
["Airship Crash 1c"] = {
132170,
},
["Feng the Accursed Loot"] = {
132171,
},
["Gara'jal the Spiritbinder Loot"] = {
132172,
},
["Spirit Kings Loot"] = {
132173,
},
["Elegon Loot"] = {
132174,
},
["Will of the Emperor Loot"] = {
132175,
},
["Imperial Vizier Zor'lok Loot"] = {
132176,
},
["Blade Lord Tayak Loot"] = {
132177,
},
["Garalon Loot"] = {
132178,
},
["Wind Lord Mel'jarak Loot"] = {
132179,
},
["Amber-Shaper Un'sok Loot"] = {
132180,
},
["Grand Empress Shek'zeer Loot"] = {
132181,
},
["Protectors of the Endless Loot"] = {
132182,
},
["Tsulong Loot"] = {
132183,
},
["Lei Shi Loot"] = {
132184,
},
["Sha of Fear Loot"] = {
132185,
},
["Protectors of the Endless (Elite) Loot"] = {
132186,
},
["Sha of Anger Loot"] = {
132187,
132336,
},
["Galleon Loot"] = {
132188,
132335,
},
["Feng the Accursed Bonus"] = {
132189,
},
["Gara'jal the Spiritbinder Bonus"] = {
132190,
},
["Spirit Kings Bonus"] = {
132191,
},
["Elegon Bonus"] = {
132192,
},
["Will of the Emperor Bonus"] = {
132193,
},
["Imperial Vizier Zor'lok Bonus"] = {
132194,
},
["Blade Lord Tay'ak Bonus"] = {
132195,
},
["Garalon Bonus"] = {
132196,
},
["Wind Lord Mel'jarak Bonus"] = {
132197,
},
["Amber-Shaper Un'sok Bonus"] = {
132198,
},
["Grand Empress Shek'zeer Bonus"] = {
132199,
},
["Protectors of the Endless Bonus"] = {
132200,
},
["Tsulong Bonus"] = {
132201,
},
["Lei Shi Bonus"] = {
132202,
},
["Sha of Fear Bonus"] = {
132203,
},
["Protectors of the Endless (Elite) Bonus"] = {
132204,
},
["Sha of Anger Bonus"] = {
132205,
},
["Galleon Bonus"] = {
132206,
},
["Airship Crash 1e (aura)"] = {
132207,
},
["Visual Effect: Tree of Life"] = {
132213,
},
["Lorewalker Cho riding Cloud Despawn Ping"] = {
132216,
},
["Ping Zouchin Village Actors"] = {
132217,
},
["Ein Treffer!"] = {
132219,
},
["FX_Uni_Zeppelin_Propeller_Blades_Loop"] = {
132221,
},
["Destabilisierende Energien"] = {
132222,
},
["FX_AllianceGunship_Idle_Main_Loop"] = {
132223,
},
["FX_Hordegunship_Idle_Loop"] = {
132224,
},
["Destabilisiert"] = {
132226,
369631,
369632,
1219731,
1245292,
1264427,
1264431,
1265412,
},
["Erstickt"] = {
132230,
1292151,
1294487,
1302703,
1307465,
},
["Schallturm von Kypari Zar"] = {
132231,
},
["Himmlischer Fokusstrahl"] = {
132234,
},
["[DNT] Summon Sonic Rings - 45 Left"] = {
132238,
},
["[DNT] Summon Sonic Rings - 45 Right"] = {
132239,
},
["[DNT] Summon Sonic Rings - 30 Left"] = {
132241,
},
["[DNT] Summon Sonic Rings - 30 Right"] = {
132242,
},
["[DNT] Summon Sonic Rings - 23 Right"] = {
132248,
},
["[DNT] Summon Sonic Rings - 23 Left"] = {
132249,
},
["Klebriges Chlorophyll herstellen"] = {
132251,
},
["Verbundener Fokus"] = {
132257,
132258,
},
["Cancel Scene"] = {
132261,
191991,
200644,
},
["Paragon 09-  Force Cast Summon"] = {
132262,
},
["Relikt von Guo-Lai"] = {
132278,
},
["Relikt des Donnerkönigs"] = {
132279,
},
["Teleport Alliance"] = {
132290,
},
["Umkehr: Schattenbrand"] = {
132292,
132296,
},
["Umkehr: Blitzpeitsche"] = {
132293,
132297,
},
["Umkehr: Arkaner Schock"] = {
132294,
132298,
},
["Dummy Nothing"] = {
132304,
132394,
132395,
132396,
132397,
132398,
},
["Old Age and Treachery: Ping Soggy 01"] = {
132309,
},
["Old Age and Treachery: Ping Soggy 02"] = {
132310,
},
["Old Age and Treachery: Ping Soggy 03"] = {
132311,
},
["Old Age and Treachery: Ping Soggy 04"] = {
132312,
},
["Old Age and Treachery: Ping Soggy 05"] = {
132313,
},
["Old Age and Treachery: Ping Soggy 06"] = {
132314,
},
["Old Age and Treachery: Ping Soggy 07"] = {
132315,
},
["Old Age and Treachery: Ping Soggy 08"] = {
132316,
},
["Old Age And Treachery: Completion Event"] = {
132317,
},
["Old Age and Treachery: Ping Soggy 09"] = {
132318,
},
["Old Age and Treachery: Ping Soggy 10"] = {
132320,
},
["Old Age and Treachery: Soggy Reading"] = {
132325,
},
["Cheer Up Yi-Mo Abandon"] = {
132326,
},
["Cancel Ashyo Invis Aura + Trigger Summon"] = {
132330,
},
["Shadow Hopper"] = {
132332,
},
["Cancel Ashyo Invis Aura + Trigger Summon (Vision)"] = {
132333,
},
["Sha Can Awe - Abandon Clean Up"] = {
132337,
},
["Player Farm - Alluring Crop Reset"] = {
132340,
},
["Player Farm - Alluring Crop Reset Script Cast"] = {
132341,
},
["Player Farm - Wiggling Crop Reset"] = {
132343,
},
["Player Farm - Wiggling Crop Reset Script Cast"] = {
132344,
},
["Erhöhte Intelligenz 500"] = {
132346,
},
["Erhöhte Stärke 500"] = {
132348,
},
["Erhöhte Beweglichkeit 500"] = {
132349,
},
["FX_JF_SquadronBunny_Flavor"] = {
132350,
},
["Create Scrutiny Replacement"] = {
132351,
},
["Player Farm - Occupied Soil Reset"] = {
132352,
},
["Player Farm - Occupied Soil Reset Script Cast"] = {
132353,
},
["GO_TU_River_Blood_Loop"] = {
132373,
},
["GO_PA_TurtleShrine_01_Spell2_FireLoop"] = {
132376,
},
["GO_PA_TurtleShrine_01_Spell6_EarthLoop"] = {
132377,
},
["GO_PA_TurtleShrine_01_Spell8_AirLoop"] = {
132378,
},
["Cosmetic - Emote Death (Only Seen By Target)"] = {
132381,
},
["Gates of Grim Batol Quest Flagging, Alliance"] = {
132385,
},
["Clear Visit with Lorewalker Cho Quest [INTERNAL ONLY]"] = {
132386,
},
["Cleansing Breath [Do Not Translate]"] = {
132387,
},
["Traumbräuszene"] = {
132401,
},
["Force Player to Enter Dream Cutscene [INTERNAL ONLY]"] = {
132426,
},
["What's Mined Is Yours: Summon Foreman Mann Actor"] = {
132427,
},
["Kill Credit to Demon Creator"] = {
132447,
132448,
132449,
132450,
155480,
},
["Lied der Sonnenlaute"] = {
132452,
},
["Reverse Cast Ride Seat 3 (DEMON CREATOR)[INTERNAL ONLY]"] = {
132470,
},
["Football werfen"] = {
132480,
},
["Footballrückpass"] = {
132483,
},
["Summon Transition Cho - Clean Up"] = {
132562,
},
["Fußball schießen"] = {
132563,
1221338,
},
["Fußballrückkehr"] = {
132564,
},
["Dunkelmond-Pfeife blasen"] = {
132568,
},
["Kaisermotte"] = {
132574,
},
["Niuzao den Schwarzen Ochsen beschwören"] = {
132578,
196729,
331642,
358520,
395267,
},
["Seidenraupenkokon"] = {
132579,
},
["Kaiserliche Seidenraupe"] = {
132580,
},
["Increased PVP Power (2H PVP Weapon Budget)"] = {
132586,
},
["Summon Rainbow Target"] = {
132601,
},
["Sha-ttengeist"] = {
132602,
},
["The Dissector Wakens: Rik'kal Guardian Aura"] = {
132611,
},
["Paragon 04 -  Force Cast Summon"] = {
132617,
},
["Portal: Tal der Ewigen Blüten"] = {
132620,
132622,
132624,
132626,
},
["Teleport: Tal der Ewigen Blüten"] = {
132621,
132627,
},
["Portaleffekt: Tal der Ewigen Blüten"] = {
132623,
132625,
},
["Hineinteleportieren"] = {
132629,
193869,
300738,
346256,
448439,
1230316,
1278086,
},
["Swarmling Anim Override"] = {
132631,
},
["Hinausteleportieren"] = {
132632,
142193,
198022,
245039,
247349,
248640,
257338,
300621,
389272,
1232027,
1248115,
},
["In the Arena (Fight)"] = {
132633,
},
["Zum Kämpfen eingereiht"] = {
132639,
},
["Announcer Control Aura"] = {
132640,
134727,
},
["Reset Forest Hozen to Hated"] = {
132645,
},
["Player Farm - 3am Update"] = {
132654,
},
["Blitzschwall"] = {
132673,
384622,
384626,
384634,
384642,
384647,
},
["Inselschild"] = {
132675,
},
["Abstürzender Gyrokopter"] = {
132678,
},
["Schildstrahl"] = {
132685,
132692,
151699,
241023,
265153,
},
["Erfolg nicht erreichen"] = {
132688,
},
["Faules Obst"] = {
132689,
132690,
},
["Trägt Kiste"] = {
132693,
145619,
162706,
163078,
163941,
163958,
167539,
169187,
171187,
171198,
171205,
172990,
173166,
178039,
178182,
188220,
189451,
},
["Der 9. Geburtstag von WoW"] = {
132700,
},
["Öllache"] = {
132701,
269401,
295153,
295172,
},
["Rutscht auf Öl aus"] = {
132702,
},
["Geronnenen Nebel beschwören"] = {
132703,
},
["Schleichender Schrecken"] = {
132704,
},
["Ogudeis Zorn"] = {
132710,
},
["HaT Bot Combo Point Generator"] = {
132713,
},
["HaT Bot Trigger Buff Spell"] = {
132716,
},
["Reverse Cast Growing Aura"] = {
132727,
},
["Öl beschwören"] = {
132733,
},
["Ölwerfen"] = {
132734,
},
["Heilende Kugel"] = {
132742,
132744,
139249,
274151,
354341,
354343,
354344,
354347,
354348,
1241959,
1241961,
1241964,
1241969,
},
["Uralter Ritus"] = {
132753,
},
["Spektraljunges"] = {
132759,
},
["Dunkelmond-Jungtier"] = {
132762,
132783,
132784,
},
["Amboss"] = {
132772,
132774,
},
["Geschärfte Klingen"] = {
132775,
272911,
272913,
272916,
383341,
},
["Seilschaukel beschwören"] = {
132776,
132822,
132823,
132949,
132968,
132969,
141133,
142852,
142853,
142854,
142886,
142887,
142888,
},
["Dunkelmond-Glühwürmchen"] = {
132785,
},
["An Bord springen"] = {
132786,
},
["Netzkletterer beschwören"] = {
132787,
},
["Spezialmixtur"] = {
132790,
},
["Schatzjäger"] = {
132791,
},
["Kanone!"] = {
132808,
},
["Kanonenabschuss"] = {
132811,
132814,
141812,
142450,
142451,
142452,
142464,
},
["Trägt Vorräte"] = {
132816,
},
["Interrupt Passenger 1"] = {
132819,
},
["Schwungseilhieb"] = {
132824,
},
["Schwungseilsprung"] = {
132825,
},
["Ogudei beschwören"] = {
132826,
},
["Ruderboot beschwören"] = {
132828,
217902,
284776,
},
["Kanoniersfackel"] = {
132830,
132831,
},
["Goblinlandekapsel"] = {
132933,
},
["Gelandete Goblinlandekapsel"] = {
132934,
},
["Three Quarter Circle Area Trigger"] = {
132937,
},
["Säbelrasseln"] = {
132941,
132942,
141438,
222501,
412346,
},
["Papagei beschwören"] = {
132944,
256056,
},
["Goblin Drill Boss Aura"] = {
132945,
},
["Schwert im Mund"] = {
132948,
},
["Abklingzeitabschluss"] = {
132953,
134001,
138997,
138998,
},
["Köcher voller Spitzhacken"] = {
132954,
},
["Antigravitationsbrunnen"] = {
132970,
},
["Brennendes Segel"] = {
132973,
},
["Leer"] = {
132976,
294152,
325967,
},
["Accuracy Falloff"] = {
132978,
132979,
},
["Eisstacheln"] = {
132980,
141416,
},
["Schuss"] = {
132982,
132983,
183397,
191754,
206097,
269416,
269420,
269984,
308299,
316960,
375619,
382620,
383679,
384493,
394625,
398631,
412087,
},
["Bombe!"] = {
132991,
132993,
133923,
133925,
208004,
208006,
412273,
412274,
},
["Gasbombe beschwören"] = {
132992,
},
["Kanonen der Herrschaftsfeste"] = {
132994,
},
["Kompanie aufstellen"] = {
132997,
},
["Klebebombe"] = {
132998,
132999,
141674,
},
["Heilungszauberschutz beschwören"] = {
133006,
133007,
134595,
134662,
},
["Bombenrucksack"] = {
133013,
283884,
},
["Instabile Minen beschwören"] = {
133015,
},
["Instabile Mine"] = {
133016,
133019,
},
["Von instabilen Minen geschützt"] = {
133018,
},
["Low Hurdle"] = {
133020,
},
["Jadegrüner Pandarendrachen"] = {
133023,
},
["Schnappwurzknolle"] = {
133024,
},
["Launch Quest: Ancient's Fall (H)"] = {
133025,
},
["Launch Quest: End of an Elder (H)"] = {
133026,
},
["Launch Quest: Colossal Victory (H)"] = {
133027,
},
["Launch Quest: Ancient's Fall (A)"] = {
133028,
},
["Launch Quest: End of an Elder (A)"] = {
133029,
},
["Launch Quest: Colossal Victory (A)"] = {
133030,
},
["Instabilen Portalsplitter einpflanzen"] = {
133036,
},
["Zot!"] = {
133038,
160184,
},
["Player Farm - Summon Unstable Portal Shard"] = {
133039,
},
["Portal Shard Visual"] = {
133041,
},
["Portalsplitter stabilisieren"] = {
133043,
},
["Player Farm - Unstable Portal Shard Reset"] = {
133044,
},
["Saurokschwarm"] = {
133046,
133394,
},
["Stasisfalle beschwören"] = {
133047,
},
["Stasisfalle"] = {
133049,
365014,
133051,
133054,
133055,
247637,
247641,
248224,
326271,
326272,
326274,
326275,
326302,
326303,
342920,
362857,
362882,
362883,
362884,
362885,
362892,
362894,
362895,
363687,
364993,
365006,
403570,
1294835,
1294839,
},
["Kolossaler Panzer"] = {
133058,
133060,
},
["Hordevorräte retten"] = {
133061,
},
["Panzerung zerschmettern"] = {
133064,
1318607,
1318613,
1318618,
},
["Schockfeld"] = {
133065,
133150,
133156,
133159,
160197,
460474,
460576,
461008,
461021,
471745,
471746,
1216655,
},
["Ingenieur/Pionier-Kit"] = {
133067,
},
["Ohrenbetäubender Gesang des Sängers"] = {
133068,
},
["Dreifachschuss"] = {
133083,
142222,
336727,
1296220,
1297854,
1297869,
1297876,
1298632,
1298633,
1307573,
},
["Doppelschuss"] = {
133084,
325232,
},
["Verwüster markieren"] = {
133086,
},
["Brückenkopfverwüster \"ausprobiert\""] = {
133090,
},
["Summon Adds Dummy"] = {
133091,
},
["Send Trigger to Vol'jin"] = {
133092,
},
["Player Farm - Summon Portal Shard"] = {
133094,
},
["Fünffachschuss"] = {
133095,
},
["Force Vol'jin Reactions"] = {
133102,
},
["Portalsplitter ernten"] = {
133106,
},
["Stein erstellen"] = {
133107,
},
["Rock Projectile to Explosion"] = {
133108,
},
["Autokanone"] = {
133111,
133113,
133114,
133116,
133117,
133148,
133149,
133153,
},
["Improvisierte Gesundheitsverbindung"] = {
133124,
133125,
133304,
},
["Special Ability Dummy"] = {
133126,
},
["Send Explosion Trigger to Nearby Rocks"] = {
133127,
133894,
},
["Distract-o-matic 9000 - Bone Visual"] = {
133128,
},
["Illusionist"] = {
133129,
},
["Eingefangen"] = {
133130,
133142,
133151,
136857,
378278,
406069,
},
["Alten Krasaritiger beschwören"] = {
133132,
},
["Player Farm - Summon Stable Portal Shard"] = {
133134,
},
["Bombenhagel"] = {
133135,
435465,
435468,
435469,
435557,
},
["Ruhemodus"] = {
133136,
},
["Aktiv"] = {
133137,
334099,
},
["Player Farm - Reverse Cast Summon Rift Stalker"] = {
133138,
},
["Player Farm - Summon Rift Stalker"] = {
133140,
},
["Healing Device Self Destruct"] = {
133141,
},
["Uralten Blutkronenkranich beschwören"] = {
133143,
},
["Ablenk-o-matik 9000"] = {
133144,
},
["Ablenk-o-matik 9000 - Säuberung"] = {
133145,
},
["Volles Mana"] = {
133146,
},
["Regenerationsfeld"] = {
133147,
},
["Kolossale Zwingzange beschwören"] = {
133152,
},
["Gnom getötet"] = {
133155,
},
["Lepröses Speien"] = {
133157,
},
["Notfallteleport"] = {
133161,
133162,
133264,
304941,
},
["Herrschaftsfeste infiltrieren"] = {
133163,
},
["Durchgraben zur Herrschaftsfeste"] = {
133164,
},
["Gerät aktivieren"] = {
133166,
391240,
},
["Ultra-Tunneller Typ V"] = {
133170,
},
["Entschlossenes Schlurfen"] = {
133171,
},
["Trap Crane Event (H)"] = {
133173,
},
["Trap Tiger Event (H)"] = {
133174,
},
["Wounded Alliance Healing Tracker Proc"] = {
133175,
},
["Trap Crab Event (H)"] = {
133177,
},
["Trap Crane Event (A)"] = {
133178,
},
["Trap Tiger Event (A)"] = {
133179,
},
["Trap Crab Event (A)"] = {
133180,
},
["Belager-o-matik 4000 beschwören"] = {
133185,
},
["Belager-o-matik 4000"] = {
133186,
},
["Augenbarriere"] = {
133192,
},
["Eye of Warding Transform"] = {
133193,
},
["Optischer Schlag"] = {
133195,
133198,
133199,
169903,
170918,
211776,
211777,
211778,
219426,
253634,
253640,
253644,
},
["Epicus Maximus beschwören"] = {
133200,
},
["Cancel Shroud of Eyes Visual"] = {
133201,
},
["Feinster Rock'n'Roll"] = {
133202,
133203,
133204,
133205,
},
["Böses Starren"] = {
133206,
133207,
133208,
133210,
133211,
},
["Goblinischer Raketenbeschuss"] = {
133212,
133223,
133225,
133226,
133228,
133229,
133234,
},
["Energiestrahl"] = {
133214,
1213871,
1216342,
1259985,
1259986,
1259987,
1300375,
},
["Spawn Boss Emote"] = {
133217,
},
["Shroud Down Boss Emote"] = {
133218,
},
["Goblinische Landminen"] = {
133219,
133220,
133221,
133235,
},
["Destruktolaser"] = {
133222,
133232,
133233,
133250,
234780,
1259725,
1259736,
1259780,
},
["Goblingerät"] = {
133227,
},
["Player Farm - Unstable Portal Shard Complete"] = {
133239,
},
["Player Farm - Unstable Portal Shard Complete Script Cast"] = {
133241,
},
["Player Farm - Unstable Portal Shard Reset Script Cast"] = {
133242,
},
["Player Farm - Unstable Demon Ping"] = {
133243,
},
["Belagerungsdaten hochladen"] = {
133244,
},
["Belagerungsmaschine konfigurieren"] = {
133245,
133257,
133301,
133337,
},
["Beschuss"] = {
133246,
133258,
364374,
364375,
},
["Portalsplitter: Orgrimmar"] = {
133247,
136259,
},
["Stand Variation 1 Loop"] = {
133252,
},
["Kollision"] = {
133254,
133255,
234501,
293544,
293545,
293720,
1228292,
1247198,
},
["Zurück hüpfen"] = {
133256,
},
["Blaue Vernichtung"] = {
133262,
133263,
1279412,
},
["Portalsplitter: Sturmwind"] = {
133266,
136258,
},
["Mörserteamfeuer"] = {
133267,
133358,
133857,
},
["Epicus' Hologram beschwören"] = {
133269,
},
["Summon Charge Target"] = {
133270,
},
["Portalsplitter: Donnerfels"] = {
133271,
136257,
},
["Portalsplitter: Unterstadt"] = {
133272,
136256,
},
["Portalsplitter: Silbermond"] = {
133273,
136253,
},
["Portalsplitter: Eisenschmiede"] = {
133274,
136255,
},
["Portalsplitter: Darnassus"] = {
133275,
136254,
},
["Portalsplitter: Exodar"] = {
133276,
136252,
},
["Configure Siege - Clean Up"] = {
133280,
},
["Eingrabungsvorbereitung"] = {
133281,
},
["Mekkadrills Übertragung"] = {
133283,
},
["Vollständig eingegraben"] = {
133284,
},
["Ping Jinyu"] = {
133285,
},
["Glühende Schüreisen"] = {
133286,
133287,
},
["Garstige Geheimnisse"] = {
133288,
},
["Flammen des verblassten Ruhms"] = {
133289,
133292,
},
["Atem des verblassten Ruhms"] = {
133290,
133310,
133334,
},
["Flüchtige Flammen"] = {
133294,
133299,
133303,
133430,
133531,
134740,
134744,
360677,
1309931,
1309932,
},
["Clear Smoke From Queue"] = {
133295,
},
["Rasender Riddoh"] = {
133296,
},
["Sprechblase"] = {
133297,
140584,
140722,
140812,
206770,
211565,
383101,
384528,
394090,
394125,
394142,
},
["Nachwirkungen des Schrumpfstrahls"] = {
133306,
},
["Soldatenharnisch"] = {
133307,
},
["Jinyu Construction Progress"] = {
133311,
},
["Zielstrahl"] = {
133316,
},
["Periodic Construction Check"] = {
133317,
133850,
134087,
134568,
135262,
},
["Construction Bar Movement"] = {
133318,
133852,
134088,
134569,
135270,
},
["Rückstoßeffekt"] = {
133331,
},
["Ba-Bombe beschwören"] = {
133340,
133367,
},
["Schattenhaftes Unheil"] = {
133341,
},
["Bevorstehende Kersplosion"] = {
133342,
},
["Übler Schock"] = {
133345,
},
["Dunkelzone"] = {
133346,
133349,
},
["Terrakottawächter - Tod"] = {
133353,
},
["Photoplasma-Todesstrahl"] = {
133357,
133361,
},
["Anstachelnde Flammen"] = {
133359,
134543,
134545,
134717,
134718,
},
["Megafantastischer Diskombobumorphonator"] = {
133362,
},
["Elektrisches Dynamit"] = {
133363,
133576,
1264968,
},
["Stapelbarer Hirsch"] = {
133370,
136136,
},
["Stapelbaren Hirsch beschwören"] = {
133371,
},
["Cancel Tenwu Fight Aura"] = {
133374,
},
["Cancel Nurong Fight Aura"] = {
133375,
},
["Cancel Lao-Chin Fight Aura"] = {
133376,
},
["Die Macht ist überwältigend"] = {
133379,
},
["Training Bell Pole Exit Exclusion Aura"] = {
133381,
},
["Gut versorgt"] = {
133383,
134104,
134474,
134802,
134888,
},
["Machtanreicherung"] = {
133384,
},
["Peasant w/ Wood Flee"] = {
133389,
},
["Fleeing Peasant Wood Summon"] = {
133390,
},
["Bauholzstapelverwandlung"] = {
133391,
},
["Well Supplied Bunny Report"] = {
133392,
134108,
134625,
},
["Pulverfässer"] = {
133393,
},
["Schwarzpulverexplosion"] = {
133395,
},
["Machtkristalle beschwören"] = {
133398,
133399,
133639,
133648,
},
["Machtstoß"] = {
133400,
230160,
},
["Clear Player Auras"] = {
133401,
},
["Hordevorräte zerstören"] = {
133402,
},
["Brennende Vorräte"] = {
133403,
150426,
171861,
},
["Hordevorräte"] = {
133404,
},
["Mechanischer Funke"] = {
133405,
},
["Vorräte verbrennen"] = {
133406,
254450,
263846,
},
["Präsenz des Kranichs beschwören"] = {
133409,
},
["Präsenz des Kranichs"] = {
133410,
},
["Präsenz der Krabbe beschwören"] = {
133411,
},
["Präsenz der Krabbe"] = {
133412,
},
["Präsenz des Tigers beschwören"] = {
133413,
},
["Präsenz des Tigers"] = {
133414,
},
["Instabiles Portal"] = {
133415,
133417,
133514,
133515,
133516,
133517,
207139,
226797,
255802,
255804,
255805,
464998,
464999,
1272599,
1272601,
1272602,
1272611,
},
["Refresh Purchasable Bonus"] = {
133416,
},
["Flucht von Grunzer Korkog"] = {
133419,
},
["Teleport zur Löwenlandung"] = {
133420,
},
["Teleport zum Außenposten Zündmine"] = {
133421,
},
["Teleport zur Himmelsfeuer"] = {
133422,
},
["Teleport zur Herrschaftsfeste"] = {
133423,
},
["Teerschwall"] = {
133424,
},
["Licht des Wächters"] = {
133426,
},
["Enchant Test Finding Instant Procs"] = {
133429,
},
["Well Fed Bunny Report - JINYU"] = {
133431,
},
["Rucksackeffekt"] = {
133445,
141258,
},
["Cave Discovery Trigger"] = {
133453,
},
["Water Walking Area Trigger"] = {
133454,
},
["Überlegenheit der Horde"] = {
133455,
134956,
},
["Überlegenheit der Allianz"] = {
133456,
134946,
},
["Explosionsüberladung"] = {
133458,
133459,
},
["Held Azeroths"] = {
133460,
},
["Kiste zerschlagen"] = {
133462,
170058,
},
["Explodierende Rakete"] = {
133463,
},
["Auraverhinderung"] = {
133466,
},
["Rache der Entschwundenen"] = {
133467,
},
["Mogumacht"] = {
133468,
133475,
133869,
138013,
138017,
},
["Holoprojektor des Handelsprinzen"] = {
133469,
},
["Mogurune"] = {
133471,
243632,
248005,
248006,
248007,
248008,
248009,
248010,
248126,
},
["Verderbte Mogumacht"] = {
133472,
133477,
134037,
134038,
136265,
},
["Flammenspeerwerfer"] = {
133473,
},
["Flammenspeereinschlag"] = {
133474,
},
["Umprogrammierter Ausgrabungsbot"] = {
133476,
134130,
},
["Verderbte Schwarmlinge schlüpfen"] = {
133478,
133490,
},
["Der große Geruchsangriff"] = {
133479,
},
["Transform Paratrooper Boss"] = {
133487,
},
["Bankett"] = {
133493,
},
["Jinyu Trap Attack - Boss Emote"] = {
133497,
},
["Dunkler Schutz"] = {
133499,
133500,
263654,
270421,
},
["Explosiver Wyvern"] = {
133502,
},
["Transform Paratrooper"] = {
133503,
},
["Explosives Wyvernplüschtier"] = {
133504,
},
["Der Bilgewässer Molotow"] = {
133505,
},
["Molotow!"] = {
133507,
},
["Teufelsinfusion"] = {
133508,
150700,
176084,
176085,
180635,
180663,
180669,
197180,
197181,
200916,
202079,
202301,
202348,
214032,
214033,
229875,
235081,
235082,
235240,
235253,
236682,
236684,
236685,
240219,
241316,
244176,
1215384,
1223613,
},
["Dämonenenergie auffüllen"] = {
133509,
202154,
},
["Dämonenenergie abbrechen"] = {
133510,
},
["Fel Infusion: Kill Credit"] = {
133511,
},
["Docks Sentry Point Tracker Aura"] = {
133512,
},
["Test Area Trigger"] = {
133518,
},
["Angeheuerter Söldner"] = {
133519,
133520,
133521,
133522,
133523,
133524,
133525,
133718,
133719,
133720,
133721,
133722,
133723,
133724,
},
["Inspired Bunny Report"] = {
133526,
133930,
134117,
135420,
},
["Flüchtige Rüstung"] = {
133527,
133532,
},
["Barracks Floor 2 Sentry Point Tracker Aura"] = {
133528,
},
["Precious Resource: Oil Leak"] = {
133529,
},
["Precious Resource Trigger"] = {
133534,
},
["Zauberschutz platzieren"] = {
133536,
133543,
133544,
229170,
464277,
},
["Force Cast Attacker Summon"] = {
133537,
},
["Gellender Schlachtruf"] = {
133540,
},
["Signal der Schnellklinge"] = {
133541,
},
["Bindender Elementarer Schwur"] = {
133545,
},
["Die Klinge der Tapferkeit - brennt"] = {
133546,
},
["Die Kühnheit - brennt"] = {
133547,
},
["Remove Mod Aura Vision"] = {
133549,
135487,
136974,
},
["Radius Marker"] = {
133550,
},
["Pulvermagazin sabotieren"] = {
133552,
},
["Boat Targeting Dummy"] = {
133553,
},
["Periodic Boat Targetting Dummy Trigger"] = {
133554,
},
["Schiff sprengen"] = {
133555,
},
["Teleport zum Schrein der Zwei Monde"] = {
133560,
},
["Sha Eruption Targeting"] = {
133561,
133562,
},
["Teleport zum Schrein der Sieben Sterne"] = {
133563,
},
["Teleport to Orgrimmar"] = {
133565,
135383,
},
["Nach Sturmwind teleportieren"] = {
133568,
135384,
},
["Torch Visual"] = {
133569,
},
["Strandexplosion"] = {
133571,
},
["Magier anheuern"] = {
133574,
133781,
},
["Paladin anheuern"] = {
133575,
133782,
},
["Priester anheuern"] = {
133577,
133783,
},
["Fill Fel: Forcecast"] = {
133578,
},
["Druiden anheuern"] = {
133579,
133784,
},
["Krieger anheuern"] = {
133580,
133785,
},
["Schurken anheuern"] = {
133581,
133786,
},
["Schamanen anheuern"] = {
133582,
133787,
},
["Kriegsschiffwelle"] = {
133583,
},
["Portal betreiben: Außenposten Zündmine"] = {
133584,
},
["Portal betreiben: Orgrimmar"] = {
133585,
},
["Portal betreiben: Schrein der Zwei Monde"] = {
133586,
},
["Teufelsenergie entziehen"] = {
133588,
139200,
212673,
217104,
219151,
220144,
240952,
},
["Cast Water Walking on Self"] = {
133589,
},
["Bankett der Herrschaftsfeste"] = {
133590,
133591,
},
["Dunkle Parasiten"] = {
133597,
},
["Sammelt Eisen"] = {
133599,
},
["Eingestochen"] = {
133600,
},
["Durumu Debuff 2A"] = {
133601,
},
["Durumu Debuff 2B"] = {
133602,
},
["Sechsrohrschuss"] = {
133604,
},
["Gathering Iron - Force Cast"] = {
133605,
},
["Sprengbombe"] = {
133612,
},
["Cosmetic - Large Puff Of Smoke"] = {
133616,
},
["Eierschlupfauslöser"] = {
133620,
},
["Verderbter Schwarmling schlüpft"] = {
133621,
},
["Eier in der Nähe auslösen"] = {
133622,
},
["Luftabwehrheckenschützenfeuer"] = {
133623,
},
["Heckenschützenwarnung"] = {
133624,
},
["Wenn es fliegt, sagt den Heckenschützen Bescheid"] = {
133625,
},
["Runnin' On Empty Trigger Gossip"] = {
133626,
},
["Herrschaftsaura"] = {
133629,
},
["Erlesene Fähigkeit"] = {
133630,
},
["Item - Attacks Proc Mastery"] = {
133631,
146313,
165825,
},
["Körperliche Arbeit"] = {
133632,
},
["Trigger JINYU Trap: Master"] = {
133637,
},
["Jinyufalle"] = {
133640,
133641,
133642,
133643,
133644,
133645,
},
["Missile Tracker"] = {
133646,
},
["Reduce Vol'jin Threat"] = {
133647,
},
["Verfluuuuuuucht!"] = {
133649,
133650,
133651,
},
["Crate Visual"] = {
133652,
},
["Trigger Driver to Throw Bomb"] = {
133657,
},
["Summon Bubble-Trap Vehicle"] = {
133659,
},
["Blood Pool Transform"] = {
133660,
},
["Alle Passagiere abwerfen"] = {
133664,
},
["Placeholder Spell"] = {
133665,
133666,
133667,
133668,
133669,
},
["Blaue Strahlen"] = {
133672,
133675,
133677,
133678,
134122,
134236,
136119,
139126,
},
["Seidenraupenspuren"] = {
133673,
133674,
},
["Trap Prevention Aura"] = {
133680,
},
["Angeheuerte Wache"] = {
133690,
133691,
133692,
133693,
133745,
133746,
133747,
133748,
134400,
134401,
134402,
134403,
203894,
},
["Wachen anheuern"] = {
133695,
133696,
133697,
133698,
134404,
134405,
},
["Summon Ambusher - Precious Resource"] = {
133699,
},
["Summon Ambusher - Runnin' On Empty"] = {
133701,
},
["Mogurune beschwören"] = {
133706,
},
["Vol'jin Boat Trigger"] = {
133709,
133761,
},
["Flakbeschusseinschlag"] = {
133710,
},
["Signalfeuer entzünden"] = {
133712,
},
["Attentäter töten"] = {
133715,
},
["Bankett der Löwenlandung"] = {
133727,
133791,
},
["Infrarotlicht"] = {
133731,
133732,
133733,
133734,
134123,
136120,
139128,
},
["Helles Licht"] = {
133737,
133738,
133739,
133740,
134124,
136121,
139129,
260475,
},
["Untersuchung"] = {
133749,
133750,
272251,
272253,
272254,
},
["Stechender Blick"] = {
133765,
202568,
},
["Arterienschnitt"] = {
133768,
},
["Marker Dummy Aura"] = {
133773,
},
["Desintegrationsstrahl"] = {
133775,
133776,
133778,
134169,
136316,
136317,
136318,
175275,
183653,
183656,
207980,
207981,
310341,
310347,
1215197,
1215226,
1215228,
1215481,
1215488,
1215517,
1215830,
1236979,
},
["Portal beschwören: Himmelsfeuer"] = {
133788,
},
["Portal beschwören: Schrein der Sieben Sterne"] = {
133789,
},
["Portal beschwören: Sturmwind"] = {
133790,
},
["Verweilender Blick"] = {
133792,
133793,
134040,
134626,
138467,
140495,
194942,
194945,
194946,
196460,
196502,
196503,
196504,
201395,
201396,
392193,
1215490,
1215494,
1215585,
1296964,
1296965,
},
["Summon Visages"] = {
133797,
},
["Ping Gnomes"] = {
133799,
},
["Schwermetall"] = {
133800,
134955,
135078,
152517,
152519,
152770,
152772,
189266,
189267,
448416,
},
["Todesnova"] = {
133804,
318900,
344875,
456346,
1215096,
},
["Banner verbrennen"] = {
133805,
255736,
},
["Folianten binden"] = {
133806,
},
["Quecksilberspritzer"] = {
133809,
133810,
},
["Annäherungszünder"] = {
133811,
},
["Fallschirmspringer Beschwören"] = {
133812,
136188,
},
["Schlangenfalle beschwören"] = {
133814,
},
["Summon Goob Assistant"] = {
133815,
133862,
},
["Quecksilber"] = {
133816,
197479,
197481,
},
["Verheerender Schlag"] = {
133817,
133819,
133820,
356306,
},
["Bauholz schleudern"] = {
133818,
},
["Stack 'Em High! - Quest Credit"] = {
133821,
},
["Stack 'Em High - Goob Carrying Lumber - 1"] = {
133824,
},
["Kegel"] = {
133827,
133828,
133829,
469449,
1213927,
},
["Visage Tracker"] = {
133835,
},
["[DND] Wolf Elite Visual"] = {
133836,
},
["Hekimas Verachtung"] = {
133837,
142623,
434884,
},
["Stack 'Em High - Goob Carrying Lumber - 2"] = {
133842,
},
["Stack 'Em High - Goob Carrying Lumber - 3"] = {
133846,
},
["Stack 'Em High - Goob Carrying Lumber - 4"] = {
133848,
},
["GNOME Construction Progress"] = {
133849,
},
["Stack 'Em High - Goob Carrying Lumber - 5"] = {
133851,
},
["Stack 'Em High - Goob Carrying Lumber - 6"] = {
133853,
},
["Stack 'Em High - Goob Carrying Lumber - 7"] = {
133854,
},
["Stack 'Em High - Goob Carrying Lumber - 8"] = {
133855,
},
["Stack 'Em High - Goob Carrying Lumber - 9"] = {
133856,
},
["Harden Skin Check"] = {
133861,
},
["Abandon \"Stack 'Em High\" Clean Up"] = {
133863,
},
["\"Stack 'Em High\" - Completion Trigger"] = {
133864,
},
["Harden Skin Cancel"] = {
133865,
},
["Well Fed Bunny Report - GNOME"] = {
133866,
},
["Stack 'Em High - Completion Trigger"] = {
133867,
},
["Force Cast - Stack 'Em High - Completion Trigger"] = {
133868,
},
["Stack 'Em High - Completion Trigger to Trixel"] = {
133871,
},
["Force Cast - Stack 'Em High - Completion Trigger to Quickchop"] = {
133872,
},
["Lumber Collection Tracking Complete"] = {
133873,
},
["Gut geölt"] = {
133876,
135075,
},
["Well Lubricated Bunny Report"] = {
133877,
},
["Schlangenöl einsammeln"] = {
133878,
},
["Widerwärtige Ratte anziehen"] = {
133881,
},
["Gnomischer Mechanoknaller"] = {
133882,
133885,
133886,
133934,
133935,
},
["Brennendes Schiff"] = {
133884,
222247,
},
["Sanistrahl"] = {
133889,
},
["Schutzfeld"] = {
133890,
285339,
303048,
331315,
331322,
331344,
},
["Feuer der Wut"] = {
133893,
},
["Arbeitsstaub"] = {
133906,
},
["Gerätverwandlung"] = {
133907,
},
["Gasbombenaktivierer"] = {
133914,
},
["Versorgungsgüterlieferung der Allianz beschwören"] = {
133921,
},
["Bomben!"] = {
133922,
277459,
277462,
},
["Gnome Trap Attack - Boss Emote"] = {
133924,
},
["Goblin, der Bauholz trägt"] = {
133927,
},
["Bombenbot aufstellen"] = {
133932,
},
["Heimlich, heimlich"] = {
133936,
},
["\"Neue\" und \"verbesserte\" Infrarot-Hitzebrille"] = {
133937,
133938,
},
["Wütender Steinatem"] = {
133939,
133946,
},
["Remove Goggles Aura"] = {
133940,
},
["Trigger GNOME Trap: Master"] = {
133947,
},
["Gnomenfalle"] = {
133948,
133949,
133950,
133951,
133952,
133953,
},
["Universalfernbedienungsexplosion"] = {
133955,
},
["Eiderdaus!"] = {
133956,
},
["Orcexplosion"] = {
133959,
},
["Kurzschluss!"] = {
133961,
},
["Force Cast - Explode the Machine"] = {
133962,
},
["Waffe austauschen"] = {
133966,
},
["Inherit Vehicle's Threat List"] = {
133967,
},
["Bomber"] = {
133968,
277255,
},
["Panzerblock"] = {
133971,
140054,
},
["Goremaw Spawned - Boss Emote"] = {
133972,
},
["Morian Spawned - Boss Emote"] = {
133973,
},
["Wirbelnder Panzer"] = {
133974,
134011,
140443,
},
["Jadespalten"] = {
133976,
},
["Soldier Area Trigger"] = {
133978,
},
["Sprengkapsel"] = {
133979,
},
["Sprengkapselexplosion"] = {
133980,
},
["Reinigende Berührung"] = {
133985,
},
["Undo Sha Transform FX Right Arm"] = {
133987,
},
["Threat to All Players"] = {
133988,
},
["Undo Sha Transform FX Left Arm"] = {
133995,
},
["Ihr seht aber nicht gut aus..."] = {
133996,
},
["Wagen anzünden"] = {
133999,
},
["Varian Interact Spell"] = {
134009,
},
["Erinnerung an das Schattenmondtal"] = {
134013,
140217,
},
["Summon Dark Spawn"] = {
134014,
},
["Jinyu Trap COMPLETION SPELL"] = {
134015,
},
["Gnome Trap COMPLETION SPELL"] = {
134016,
},
["Pandaren Trap COMPLETION SPELL"] = {
134017,
},
["Night Elf Trap COMPLETION SPELL"] = {
134018,
},
["Dwarf Trap COMPLETION SPELL"] = {
134019,
},
["Human Trap COMPLETION SPELL"] = {
134020,
},
["Luftbombardement"] = {
134021,
338695,
338696,
338697,
440263,
440283,
},
["Mortar Controller Aura"] = {
134022,
},
["Erinnerung an den Schergrat"] = {
134023,
140216,
},
["Vol'jins Ruhestein"] = {
134026,
},
["Fledermaus herbeirufen"] = {
134027,
},
["Anstarren"] = {
134029,
352535,
},
["Panzer treten"] = {
134030,
134031,
134073,
},
["Gebräustärke"] = {
134033,
},
["Erinnerung an den Nethersturm"] = {
134039,
140215,
},
["The Might of the Warchief: Gro'tash Kill Credit"] = {
134041,
},
["The Might of the Warchief: Trigger Garrosh - Gro'tash Found"] = {
134042,
},
["The Might of the Warchief: Trigger Garrosh - Grizzle Found"] = {
134043,
},
["Gebräuwut"] = {
134045,
},
["Beistand des Sturms beschwören"] = {
134047,
},
["Sturmreiter"] = {
134048,
168440,
},
["The Might of the Warchief: Grizzle Kill Credit"] = {
134049,
},
["Gebräugeschwindigkeit"] = {
134050,
},
["Forcecast Ride the Tempest"] = {
134051,
},
["Gebräuverteidigung"] = {
134052,
},
["Darnassus-Infiltrator"] = {
134053,
},
["The Horde is Family - Abandon"] = {
134054,
134669,
},
["Portaltalisman der Sonnenhäscher"] = {
134055,
},
["Ruf des Sturms"] = {
134060,
190863,
190865,
190881,
266977,
266978,
278582,
285259,
392382,
},
["Trägt eine Kanonenkugel"] = {
134062,
},
["Ping Dwarves"] = {
134063,
},
["The Might of the Warchief: Summon Garrosh Guardian"] = {
134064,
},
["Hydra Boss Status Checker"] = {
134065,
},
["The Might of the Warchief: Trigger Gro'tash Salute"] = {
134067,
},
["The Might of the Warchief: Trigger Grizzle 01"] = {
134068,
},
["The Might of the Warchief: Trigger Grizzle 02"] = {
134069,
},
["Head Dead"] = {
134072,
134095,
},
["Stealing the Bells Phase"] = {
134074,
},
["Schnelle Teleportation"] = {
134075,
},
["Darnassus Invasion: Credit"] = {
134076,
},
["Akupunktur"] = {
134077,
},
["The Might of the Warchief: Summon Garrosh Guardian Nearby"] = {
134078,
},
["Horde Safety Bubble Phase"] = {
134079,
},
["Akupunktur sehen"] = {
134081,
},
["Domination Point: Horde Landing Cinematic [UNUSED]"] = {
134082,
},
["Domination Point: Teleport and Phase Update"] = {
134083,
},
["Geistbindung"] = {
134084,
143723,
143724,
144038,
263141,
},
["Cosmetic - Crystalsong Sparkles (1.25)"] = {
134085,
},
["Dwarf Construction Progress"] = {
134086,
},
["Meet the Scout: Garrosh Lands"] = {
134089,
136170,
},
["Panzererschütterung"] = {
134091,
134092,
136431,
},
["Mit Nahrung versorgen"] = {
134093,
},
["Die Lösung des Problems"] = {
134096,
},
["Well Fed Bunny Report - DWARF"] = {
134097,
},
["Destroy Meaty Haunch"] = {
134098,
},
["Destroy Battle Rations"] = {
134100,
},
["Mit Holz versorgen"] = {
134103,
},
["Destroy Brittle Root"] = {
134105,
},
["Aufdeckungsimpuls"] = {
134109,
},
["Suche nach Eindringlingen"] = {
134110,
},
["Bubble Trap Death Aura"] = {
134114,
},
["Dwarf Trap Attack - Boss Emote"] = {
134115,
},
["Shield Channel Point State"] = {
134121,
},
["Schlachtbefehle der Löwenlandung"] = {
134125,
},
["Schlachtbefehle der Herrschaftsfeste"] = {
134126,
},
["Kämpfer der Horde"] = {
134127,
},
["Kämpfer der Allianz"] = {
134128,
},
["Nagerkiste"] = {
134132,
134137,
134142,
134148,
},
["Obelisk der Täuschung"] = {
134133,
134138,
134143,
134149,
},
["Gedankensichtaltar"] = {
134134,
134139,
134144,
134150,
},
["Umprogrammierte Ausgrabungsbots"] = {
134135,
134140,
134146,
134151,
},
["Luftschiffteleport"] = {
134152,
},
["Mit Munition versorgen"] = {
134153,
},
["Durchgeladen und entsichert"] = {
134155,
134160,
134479,
},
["Destroy Unexploded Cannonball"] = {
134161,
},
["Loaded for Bear Bunny Report"] = {
134162,
},
["Bootteleport"] = {
134163,
361030,
387780,
},
["Splitterschuss"] = {
134164,
246140,
246148,
246151,
246158,
248730,
268081,
268082,
338593,
340641,
},
["Volley Effect"] = {
134170,
},
["Summon Main Fire Head"] = {
134176,
},
["Summon Main Frost Head"] = {
134177,
},
["Summon Main Poison Head"] = {
134178,
},
["Summon Main Arcane Head"] = {
134179,
},
["Und siehe! Das Metallgebräu!"] = {
134180,
},
["Manamine der Sonnenhäscher"] = {
134181,
},
["Create Sunreaver Mana Mine Area Trigger"] = {
134182,
},
["Sunreaver Mana Mine Poke Trigger"] = {
134183,
},
["Fliegender Affentritt"] = {
134187,
},
["Head Location Reserved"] = {
134189,
},
["Trigger DWARF Trap: Master"] = {
134190,
},
["Zwergenfalle"] = {
134191,
134192,
134193,
134194,
134195,
134196,
},
["Head Move"] = {
134197,
},
["Ping Cannon 01"] = {
134198,
},
["Ping Cannon 02"] = {
134199,
},
["Ping Cannon 03"] = {
134200,
},
["Ping Cannon 00"] = {
134201,
},
["Das Vertrauen der Aschenzungen"] = {
134206,
},
["Zehrendes Seelenfragment beschwören"] = {
134207,
},
["Seelenspalt"] = {
134208,
},
["Erinnerung an das Reliquiar"] = {
134210,
},
["Spawn the Reliquary"] = {
134211,
},
["Manafluss"] = {
134212,
},
["Manainfusion"] = {
134217,
185765,
227413,
227414,
231850,
},
["Deaggro > 60yds"] = {
134218,
153565,
326652,
326653,
},
["Head Front"] = {
134221,
},
["Anduin 1 beschwören"] = {
134222,
},
["Hopping Gost Summon Visuals"] = {
134226,
},
["Springenden Geist beschwören"] = {
134227,
},
["Kill Credit: Anduin Escort"] = {
134228,
},
["Despawn Spirit Summon Bunnies"] = {
134231,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Meng-dos Wut"] = {
134240,
},
["Gen-lis Einblick"] = {
134241,
},
["Neid des Champions"] = {
134242,
},
["Wilde Teleportation"] = {
134243,
},
["Set Health Relative to Master"] = {
134246,
},
["Donnernder Feger"] = {
134249,
},
["Wahnsinniger Einschlag"] = {
134250,
134478,
},
["Jump to target"] = {
134253,
140575,
},
["Den Metallbraumeister beschwören"] = {
134254,
},
["Vollgeschleimt"] = {
134255,
1315378,
134256,
138309,
153413,
228650,
242666,
325994,
326437,
336415,
411117,
445811,
},
["Summon Feed Pool"] = {
134259,
139020,
139285,
139286,
140578,
},
["Spürt den Geschmack"] = {
134261,
134262,
},
["Fass der Freundschaft"] = {
134263,
},
["Test Current Location"] = {
134264,
},
["Ho-zen-Schaukel"] = {
134275,
},
["Kill Credit: The Monkey King"] = {
134276,
},
["Destroy All Punder"] = {
134278,
},
["Schätzung"] = {
134280,
},
["Duftendes Parfüm"] = {
134281,
},
["Billiges Duftwasser"] = {
134282,
},
["Kostbarer Rubin"] = {
134283,
},
["Funkelnder Saphir"] = {
134284,
},
["Jadekätzchen"] = {
134285,
},
["Rubinhalskette"] = {
134286,
},
["Zaubersteinhalskette"] = {
134287,
},
["Diamantring"] = {
134288,
137372,
},
["Rubinring"] = {
134289,
},
["Goldring"] = {
134290,
},
["Kleiner Haufen Münzen"] = {
134291,
},
["Großer Haufen Münzen"] = {
134292,
},
["Goldener Kelch"] = {
134293,
},
["Goldene Hochelfenstatue"] = {
134294,
},
["Goldtrank"] = {
134295,
},
["Goldteller"] = {
134296,
},
["Glänzendes Garn"] = {
134297,
},
["Familienjuwelen"] = {
134298,
},
["Goldene Obstschale"] = {
134299,
},
["Kunstvolles Porträt"] = {
134300,
},
["Seilfesseln"] = {
134301,
},
["Uralter Orcschild"] = {
134302,
},
["Runenklinge"] = {
134303,
337680,
338469,
},
["Ping My Summoner"] = {
134317,
},
["Fressen"] = {
134321,
285307,
298777,
300661,
300663,
311190,
312451,
312461,
313309,
313312,
317008,
322350,
361184,
420040,
438308,
438324,
438340,
1262701,
},
["Beute!"] = {
134323,
139792,
303778,
},
["Bebrütet"] = {
134335,
134347,
},
["Federn fallenlassen"] = {
134338,
140016,
},
["Dädalische Schwingen"] = {
134339,
140014,
},
["Unterbrochen"] = {
134340,
395751,
},
["Vereister Boden"] = {
134341,
134694,
139875,
139877,
139909,
139922,
216310,
336973,
372053,
372055,
372545,
374466,
385169,
388175,
394783,
395317,
},
["Akamas Vertrauen"] = {
134342,
},
["Säureklumpen"] = {
134343,
134344,
},
["Spawn - Ride Demon Creator Vehicle"] = {
134348,
},
["Himmelsgolem"] = {
134359,
139192,
},
["Krallenreißen"] = {
134366,
139100,
163716,
203525,
203560,
203563,
203800,
219396,
251176,
259374,
264681,
270331,
271145,
311109,
317077,
330815,
331045,
331072,
340016,
375201,
384366,
454613,
1232354,
1264398,
},
["Abwind"] = {
134370,
199345,
199348,
199351,
214340,
214342,
215024,
220855,
},
["Dwarf Trap Complete - Boss Emote"] = {
134371,
},
["Alpha"] = {
134374,
177646,
219197,
},
["Krächzen"] = {
134375,
138923,
138926,
152360,
311130,
311131,
311132,
},
["Federkiele"] = {
134380,
134381,
138052,
138620,
138638,
138639,
138650,
140801,
140934,
158540,
158542,
158564,
158567,
311110,
311112,
311117,
330699,
330702,
},
["Ölbaron"] = {
134382,
},
["Befehl der Mogu"] = {
134383,
134934,
},
["Klitzeknaller"] = {
134384,
},
["Hochwürgen"] = {
134385,
297982,
308927,
308928,
308931,
310969,
313093,
333895,
1276185,
1276193,
1276220,
1278054,
1278055,
1278056,
1296050,
1296058,
1296067,
1296069,
1304491,
},
["Snickleblaster - Summon"] = {
134386,
},
["Klitzeknall"] = {
134387,
},
["Horde Exit Plane Teleport"] = {
134388,
},
["Glut"] = {
134389,
134390,
134391,
139822,
139834,
139835,
139836,
169012,
222572,
},
["Schleimspur"] = {
134397,
134398,
142466,
196237,
196238,
320305,
344001,
363080,
363084,
363194,
364004,
399692,
412424,
412425,
441855,
441856,
446252,
446253,
474153,
474154,
474155,
1217746,
1246981,
},
["Cinder Trigger"] = {
134406,
134629,
},
["Ray of Frost Trigger"] = {
134407,
134630,
},
["Acid Rain Trigger"] = {
134408,
134631,
},
["Nether Bomb Trigger"] = {
134409,
134632,
},
["Permanent Feign Death (Death Var 1 Anim Kit + Stun)"] = {
134413,
},
["Raue Radula"] = {
134414,
},
["Jadeschmettern"] = {
134416,
},
["Affenkönig befreien"] = {
134417,
134418,
},
["Grünes Mal des Jägers"] = {
134419,
},
["Den Jadekriegsherrn bekämpfen"] = {
134420,
},
["Genn Graumähne beschwören"] = {
134435,
197648,
},
["Scharfseher Nobundo beschwören"] = {
134436,
217895,
},
["Tyrande Wisperwind beschwören"] = {
134437,
},
["Jaina Prachtmeer beschwören"] = {
134438,
},
["Force Cast Summon Farseer Nobundo"] = {
134441,
},
["Force Cast Summon Genn Greymane"] = {
134442,
},
["Force Cast Summon Jaina Proudmoore"] = {
134443,
},
["Force Cast Summon Tyrande Whisperwind"] = {
134444,
},
["Force Cast Summon Sha"] = {
134445,
},
["Larven schlüpfen"] = {
134446,
},
["Makelloser Elementarkampfstein"] = {
134448,
212857,
},
["Sandige Verderbnis"] = {
134452,
},
["König Varian beschwören"] = {
134468,
},
["Force Cast Summon King Varian"] = {
134469,
},
["Luciferase"] = {
134470,
134472,
139536,
},
["Ping Pandaren"] = {
134471,
},
["Abandon Heart Of The Alliance"] = {
134480,
},
["Corpse Spider Spawn"] = {
134481,
},
["Makelloser Wildtierkampfstein"] = {
134482,
212862,
},
["Corpse Spider Web Spawn"] = {
134483,
},
["Makelloser Kleintierkampfstein"] = {
134484,
212856,
},
["Makelloser Flugkampfstein"] = {
134486,
212860,
},
["Makelloser Magiekampfstein"] = {
134487,
212858,
},
["Makelloser Aquatikkampfstein"] = {
134488,
212863,
},
["Makelloser Mechanikkampfstein"] = {
134489,
212861,
},
["Makelloser Untodkampfstein"] = {
134490,
212864,
},
["Makelloser Humanoidenkampfstein"] = {
134491,
212866,
},
["Makelloser Drachkinkampfstein"] = {
134492,
212859,
},
["Complete Heart Of The Alliance"] = {
134493,
},
["Polierter Elementarkampfstein"] = {
134494,
},
["Polierter Wildtierkampfstein"] = {
134495,
},
["Polierter Kampfstein"] = {
134496,
},
["Polierter Flugkampfstein"] = {
134497,
},
["Polierter Magiekampfstein"] = {
134498,
},
["Polierter Aquatikkampfstein"] = {
134499,
},
["Head Recently Cast"] = {
134500,
},
["Polierter Mechanikkampfstein"] = {
134501,
},
["Polierter Untodkampfstein"] = {
134502,
},
["Polierter Humanoidenkampfstein"] = {
134503,
},
["Polierter Drachkinkampfstein"] = {
134504,
},
["Head Trigger Cast"] = {
134507,
},
["Perfekter Aquatikkampfstein"] = {
134508,
},
["Sha-Stasis"] = {
134511,
},
["Perfekter Wildtierkampfstein"] = {
134512,
},
["Sha-Beschwörer"] = {
134513,
},
["Perfekter Kleintierkampfstein"] = {
134514,
},
["Perfekter Drachkinkampfstein"] = {
134515,
},
["Perfekter Elementarkampfstein"] = {
134516,
},
["Perfekter Flugkampfstein"] = {
134517,
},
["Perfekter Humanoidenkampfstein"] = {
134518,
},
["Perfekter Magiekampfstein"] = {
134519,
},
["Perfekter Mechanikkampfstein"] = {
134520,
},
["Perfekter Untodkampfstein"] = {
134521,
},
["Aufgebrezelt"] = {
134522,
222256,
},
["Ambient Corpse Spider Spawn"] = {
134523,
},
["Ambient Corpse Anchor Spawn"] = {
134529,
},
["Netzstrang"] = {
134531,
192703,
218072,
218203,
},
["Rohe Emotion"] = {
134533,
333802,
},
["Glutkätzchen"] = {
134538,
},
["Saurer Schleim"] = {
134540,
},
["Bombenmarkierung"] = {
134541,
},
["Höllschreis Kriegsschrei"] = {
134542,
},
["Ruins Portal Click"] = {
134550,
},
["Spawn Conversation Stalker"] = {
134553,
134575,
135777,
},
["Party Trigger"] = {
134557,
},
["Blingtronmusik"] = {
134558,
134559,
},
["Lor'themars Ansprache beschwören"] = {
134560,
},
["Cancel Lor'themar Speech"] = {
134561,
},
["Sparkrocket Portal Click"] = {
134562,
},
["Preisgeldbeutel"] = {
134565,
},
["Praller Preisgeldbeutel"] = {
134566,
},
["Pandaren Construction Progress"] = {
134567,
},
["Schnelles Windross"] = {
134573,
},
["Erinnerung an die Tempelspitze"] = {
134574,
},
["Icewall Spawn Spell"] = {
134576,
137361,
},
["Lion's Landing Defense Skybox"] = {
134578,
},
["Distance Tracker"] = {
134579,
},
["5.1 Intro Quest - Horde"] = {
134582,
},
["5.1 Intro Quest - Alliance"] = {
134583,
},
["Emotionale Barriere"] = {
134584,
},
["Bipsis Handschuhe"] = {
134585,
},
["Eiswall beenden"] = {
134586,
},
["H.A.I.-Ausrüstung"] = {
134590,
},
["Summon Conversation Stalker"] = {
134606,
135907,
146318,
147225,
148024,
149898,
151368,
151960,
151961,
154880,
155765,
163818,
165054,
165063,
169046,
},
["Abandon \"The Path Less Traveled\" Clean Up"] = {
134607,
},
["In den Schwarzen Tempel"] = {
134608,
},
["Fran/Riddoh getötet"] = {
134612,
},
["Kalt"] = {
134614,
},
["Warm"] = {
134615,
149880,
},
["Heiß"] = {
134616,
400746,
},
["Das Schicksal Dalarans"] = {
134617,
},
["The Fate of Dalaran - Credit"] = {
134618,
},
["Fortbewegungsmittelsetup"] = {
134620,
},
["Well Fed Bunny Report - PANDAREN"] = {
134622,
},
["Pech gehabt"] = {
134624,
},
["Portal Effect: Lion's Landing"] = {
134627,
},
["+10% Kampfhaustiererfahrung"] = {
134635,
},
["Arkane Anomalie beschwören"] = {
134638,
1230132,
},
["Fass befüllen"] = {
134641,
},
["Stützgebräu"] = {
134642,
134701,
},
["Destroy Misplaced Keg"] = {
134643,
},
["Makelloser Kampfstein"] = {
134644,
213521,
},
["Perfekter Kampfstein"] = {
134645,
},
["Brennende Späne"] = {
134648,
134756,
134758,
135052,
136330,
137668,
162476,
162477,
162478,
162498,
162558,
},
["Anomaly Visual"] = {
134649,
},
["Schildwaller"] = {
134650,
},
["Lion's Landing: Teleport and Phase Update"] = {
134652,
},
["Lion's Landing: Cinematic Aura"] = {
134653,
},
["Detected (Sound)"] = {
134654,
},
["Destroy Krasari Iron"] = {
134655,
},
["Hair of the Dog Bunny Report"] = {
134657,
},
["Gegner gefunden"] = {
134659,
},
["Legt Flüssiges Feuer ab"] = {
134661,
},
["Flüssiges Feuer einsammeln"] = {
134663,
},
["Angenagt"] = {
134668,
},
["Cauldron Deposit Check"] = {
134670,
134922,
},
["Wächter erschaffen"] = {
134671,
},
["Summon Sha - Random - Master"] = {
134672,
},
["Versorgungskessel"] = {
134673,
134684,
134923,
},
["Großes Sha beschwören"] = {
134675,
},
["Flüssiges Feuer zerstören"] = {
134676,
},
["Mit Metall versorgen"] = {
134680,
},
["Legt Dschungelhopfen ab"] = {
134681,
},
["Dschungelhopfen zerstören"] = {
134682,
},
["Seelenbrecher beschwören"] = {
134683,
},
["Forcecast Summon Soulbreaker"] = {
134685,
},
["Legt geistgeküsstes Wasser ab"] = {
134686,
},
["Geistgeküsstes Wasser zerstören"] = {
134687,
},
["Verwüstender Schlag"] = {
134688,
185509,
204235,
421865,
421867,
},
["Wach"] = {
134689,
134700,
134746,
200566,
235595,
},
["Eingenickt"] = {
134690,
134702,
134747,
},
["Ray of Frost Area Trigger"] = {
134692,
},
["Pandaren wecken"] = {
134695,
},
["Wake Pandaren Effect"] = {
134696,
134855,
},
["Melken"] = {
134697,
268830,
276716,
},
["Frische Yakmilch herstellen"] = {
134698,
},
["Brewing Visual"] = {
134703,
},
["Pandaren Trap ASLEEP - Boss Emote"] = {
134704,
},
["Finanzielle Unterstützung: Held"] = {
134719,
},
["Finanzielle Unterstützung: Gegner"] = {
134720,
},
["Wettfieber"] = {
134723,
},
["Entschädigung des Geldgebers"] = {
134724,
134725,
},
["Kor'kron-Verkleidung herstellen"] = {
134731,
},
["Entkräftung"] = {
134732,
147383,
172140,
206868,
207650,
378079,
378080,
},
["Kor'kron-Verkleidung"] = {
134733,
134734,
134736,
141886,
141892,
141893,
},
["PvP Rules Enabled (HARDCODED)"] = {
134735,
},
["Pick Charge Target Summon Dest"] = {
134737,
},
["Samen der Lebensgeister"] = {
134743,
134745,
},
["Erblühen der Lebensgeister"] = {
134748,
},
["Zandalari Spell Focus Cosmetic"] = {
134749,
},
["Near Cone Slice"] = {
134751,
196308,
},
["Near Mid Cone Slice"] = {
134752,
196309,
},
["Mid Cone Slice"] = {
134753,
},
["Far Mid Cone Slice"] = {
134754,
},
["Schandfleck"] = {
134755,
140502,
196306,
203064,
203065,
203066,
203067,
203068,
203069,
203070,
203071,
203072,
203073,
203074,
203075,
203076,
203077,
203079,
229954,
229967,
229968,
247330,
247332,
247358,
247360,
253703,
1249587,
},
["Augenwächtermuster"] = {
134757,
196303,
},
["Proc Test"] = {
134760,
381462,
},
["Polierter Kleintierkampfstein"] = {
134761,
},
["Begin Day E Questing"] = {
134764,
},
["Soulbreaker Clean-Up"] = {
134765,
},
["Waffen verfügbar"] = {
134766,
},
["Ketten des Glaubens"] = {
134767,
247702,
247730,
},
["Nicht anfassen!"] = {
134772,
},
["Begin Day E Questing pt. 2"] = {
134773,
},
["Entziehen"] = {
134776,
149194,
186693,
186694,
215749,
219647,
239477,
314021,
325737,
326971,
326975,
332253,
333584,
336180,
336181,
336192,
336193,
337276,
337371,
339469,
352909,
360930,
365614,
392250,
392254,
399312,
409907,
409908,
416111,
455471,
1231833,
1244330,
1244510,
1245248,
},
["Verwüstender Stoß"] = {
134777,
},
["Begin Day E Questing pt. 3"] = {
134783,
},
["Izus Raben"] = {
134784,
134785,
},
["Zermalmender Schlag"] = {
134788,
147674,
244882,
254317,
},
["Gefallene Brüder"] = {
134789,
},
["Gefiederte Tobsucht"] = {
134790,
},
["Orestes Guardian Aura"] = {
134792,
},
["Aenea Guardian Aura"] = {
134793,
},
["Desorientierendes Kreischen"] = {
134795,
165203,
220060,
1238294,
1252805,
},
["König Varian Wrynns Kampfschrei"] = {
134796,
},
["König Varian Wrynns Banner"] = {
134797,
},
["A King Among Men: Summon Varian Guardian"] = {
134798,
},
["A King Among Men: Summon Varian Guardian Nearby"] = {
134799,
},
["Elektrische Leitung"] = {
134800,
134803,
134808,
},
["Begin Day E Questing pt. 4"] = {
134801,
},
["Schwarmmentalität"] = {
134805,
},
["Clear Death Beam Visual"] = {
134806,
},
["Tower Test"] = {
134807,
},
["Radius Marker (and Bomb)"] = {
134809,
},
["Far Cone Slice"] = {
134814,
},
["JIPPIE!"] = {
134815,
290058,
290167,
423942,
},
["A King Among Men: Trigger Varian - Troteman Found"] = {
134817,
136025,
},
["A King Among Men: Trigger Varian - Hilda Found"] = {
134818,
},
["Entladene Energie"] = {
134820,
134821,
137446,
},
["Discharge Visual"] = {
134824,
134825,
134827,
},
["AK Test"] = {
134830,
},
["Eisenfäuste"] = {
134832,
134833,
134859,
},
["Iron Fisted Bunny Report"] = {
134834,
},
["Swarm Mentality Hidden Periodic Trigger Buff"] = {
134835,
},
["Swarm Mentality Creature Counter Hidden Spell"] = {
134836,
},
["A King Among Men: Troteman Kill Credit"] = {
134837,
},
["A King Among Men: Trigger Troteman 01"] = {
134838,
},
["A King Among Men: Trigger Troteman 02"] = {
134839,
},
["A King Among Men: Hilda Kill Credit"] = {
134840,
},
["A King Among Men: Trigger Hilda 01"] = {
134842,
},
["Energy Drain + Meter Visual"] = {
134843,
},
["A King Among Men: Trigger Hilda 02"] = {
134844,
},
["A King Among Men: Trigger Hilda 03"] = {
134845,
},
["A King Among Men: Trigger Hilda 04"] = {
134846,
},
["Mechanischer Partylöwe"] = {
134847,
},
["Merkwürdige Energie"] = {
134850,
146427,
165313,
},
["Merkwürdiges Gefühl"] = {
134851,
134882,
134883,
231746,
231765,
231766,
},
["Wolkenreittier"] = {
134854,
},
["Kriegsschrei der Zandalari"] = {
134856,
},
["Zeitfeld: Verlangsamung"] = {
134858,
},
["Kill Credit: Rommath"] = {
134861,
},
["Kill Credit: Aethas"] = {
134862,
},
["Bauchstoß"] = {
134864,
134872,
},
["Memory Wine Scene"] = {
134866,
},
["Den Emotionen erliegen"] = {
134867,
},
["Memory Wine Scene: Init"] = {
134868,
},
["Memory Wine Scene: Dummy Aura"] = {
134869,
},
["Ermächtigung"] = {
134870,
202464,
235111,
235115,
269670,
316918,
316920,
321073,
321930,
322332,
322334,
329907,
343291,
343292,
343766,
346298,
349900,
350504,
350516,
350524,
350551,
350620,
350621,
350782,
350783,
350785,
350786,
350787,
350788,
352185,
355654,
355655,
355656,
355657,
355658,
355659,
355660,
359271,
359279,
362547,
362548,
362549,
362550,
362551,
362552,
371854,
},
["Innere Ruhe"] = {
134875,
},
["Überwachung starten"] = {
134877,
},
["Sha-Blitze"] = {
134878,
},
["Überwachung"] = {
134879,
333693,
398048,
450384,
1218374,
1220409,
},
["Reverse Sha Channeling"] = {
134880,
135844,
},
["Boss Emote - Use Disguise"] = {
134881,
},
["Sprenggebraut"] = {
134884,
},
["Grummelverkleidung"] = {
134886,
},
["Drachenkanonenfeuer"] = {
134890,
},
["Pandarischer Feuergeist"] = {
134892,
},
["Pandarischer Luftgeist"] = {
134894,
},
["Pandarischer Erdgeist"] = {
134895,
},
["Trigger PANDAREN Trap: Master"] = {
134899,
},
["Pandarenfalle"] = {
134901,
134902,
134903,
134904,
134905,
134906,
},
["Den Jahrmarkt verlassen"] = {
134908,
},
["Guard Area Trigger"] = {
134909,
},
["FLEISCHKLOPS WÜTEND!"] = {
134911,
},
["Bauchmagier beschwören"] = {
134914,
},
["Teleport: Borts Wolkenschloss"] = {
134917,
},
["Gebräupfütze"] = {
134918,
},
["Schlangenöl zerstören"] = {
134924,
},
["Speer des eisernen Qon"] = {
134927,
},
["Dunkelmond-Schreiter"] = {
134931,
},
["Don't Trigger Again"] = {
134939,
},
["Mr. Bigglesworth Frost Aura"] = {
134940,
},
["Ping Garrosh"] = {
134942,
168783,
},
["Entschlossenheit des Fußsoldaten"] = {
134944,
},
["SI:7-Ausbildung"] = {
134945,
},
["Heulender Wind"] = {
134947,
136569,
143929,
143937,
288099,
288169,
288199,
289861,
289866,
290053,
290284,
290535,
341355,
341459,
341509,
341510,
},
["Sha-Griff"] = {
134948,
},
["Shan Kien vs. Player Reverse Sha Channeling"] = {
134949,
},
["Garrosh Höllschrei beschwören"] = {
134951,
},
["Mit Schwermetall versorgen"] = {
134952,
},
["Zähigkeit des Grunzers"] = {
134953,
},
["Elitesoldat der Kor'kron"] = {
134954,
},
["Heavy Metal Bunny Report"] = {
134957,
},
["Blutrausch"] = {
134959,
134963,
134974,
135548,
142879,
142890,
151548,
172623,
175743,
219033,
219034,
219035,
219037,
253254,
257797,
259275,
259284,
329038,
371727,
465237,
465240,
1236822,
1241226,
},
["Ping Garrosh - Reaction"] = {
134960,
},
["Garrosh Smells You Area Trigger"] = {
134961,
},
["Garroshs Sprung"] = {
134968,
},
["Arkaner Beistand"] = {
134969,
},
["Schlau getarnte Wanze"] = {
134970,
},
["Cosmetic - Heroic Leap Effect"] = {
134971,
},
["Absolute Sicherheit"] = {
134976,
135080,
},
["Voice of the Gods Scene: Init"] = {
134978,
},
["Voice of the Gods Scene: Dummy Aura"] = {
134979,
},
["Voice of the Gods Scene"] = {
134980,
},
["Meet the Scout: Varian Lands"] = {
134985,
},
["Trank des Schwergewichts"] = {
134986,
},
["Trank des Taktikers"] = {
134987,
},
["A King Among Men: Trigger Lynna Salute"] = {
134988,
},
["Trank des Aggressors"] = {
134989,
},
["Dekodieren"] = {
134993,
167981,
303556,
},
["Meet the Scout: Summon Hilda Actor"] = {
134996,
},
["Die Nase weiß"] = {
134997,
},
["Heiltrank des Grubenkämpfers"] = {
134998,
},
["Dreiviertel-Kreissegment"] = {
134999,
196307,
},
["Versehren"] = {
135001,
328302,
},
["Unvollständiger Unantastbarkeitsundulator"] = {
135002,
},
["Ray of Frost Cleanup"] = {
135010,
},
["Helix' chemische Kafalösung der Beschleunigung"] = {
135011,
},
["Ping Nero"] = {
135012,
},
["Jadekriegsherrn besiegt"] = {
135013,
},
["Faules Obst werfen"] = {
135014,
},
["Garroshs Tritt"] = {
135020,
},
["Agent Townsley Credit"] = {
135021,
},
["Karusselldrache"] = {
135022,
},
["Karussellgreif"] = {
135023,
},
["Lor'themar beschwören"] = {
135024,
135204,
138088,
138097,
139721,
282535,
282536,
298486,
301779,
301780,
},
["Karussellmurloc"] = {
135025,
},
["Karussellrakete"] = {
135026,
},
["Karussellwyvern"] = {
135027,
},
["Clear Shan Kien Aura"] = {
135028,
},
["Arcane Cast Visual - Instant"] = {
135030,
},
["Hund beschwören"] = {
135037,
235079,
256912,
314487,
314496,
},
["Trägt eine Rose"] = {
135038,
},
["Hübsche Blume"] = {
135040,
307181,
},
["Trägt eine Brille"] = {
135041,
},
["Trägt einen albernen Hut"] = {
135042,
},
["Partymaschine beschwören"] = {
135043,
},
["Ping \"To Catch A Spy\" Actors - 1"] = {
135044,
},
["Ping \"To Catch A Spy\" Actors - 2"] = {
135045,
},
["Ping \"To Catch A Spy\" Actors - 3"] = {
135046,
},
["Ping \"To Catch A Spy\" Actors - 4"] = {
135047,
},
["Ping \"To Catch A Spy\" Actors - 5"] = {
135048,
},
["Ping \"To Catch A Spy\" Actors - 6"] = {
135049,
},
["See the Monkey King"] = {
135050,
},
["Gefangenenketten"] = {
135051,
},
["Der Sitz des Königs"] = {
135054,
},
["Der Griff"] = {
135055,
},
["Interdimensionaler Sprung"] = {
135056,
},
["Schlaghammer zusammensetzen"] = {
135057,
},
["Tritt!"] = {
135062,
},
["Getränk trinken - Mogumelonenüberraschung"] = {
135063,
},
["Take Drink - Rusty Dagger"] = {
135064,
},
["Take Drink - Pink Marmot"] = {
135065,
},
["Getränk herstellen - Das rosarote Murmeltier"] = {
135066,
},
["Getränk herstellen - Der rostige Dolch"] = {
135067,
},
["Getränk herstellen - Mogumelonenüberraschung"] = {
135068,
},
["Find Connelly - Kill Credit"] = {
135069,
},
["Connelly beschwören"] = {
135070,
},
["Alliance Exit Plane Teleport"] = {
135071,
},
["Einladung in die VIP-Lounge"] = {
135072,
},
["Mega-mächtiger Heiltrank des Grubenkämpfers"] = {
135081,
},
["Freundschaftsdienst"] = {
135082,
},
["The Harmonic Mallet"] = {
135087,
},
["Angriffvorhersehungsalgorithmusgenerator"] = {
135088,
},
["The Harmonic Mallet - Clean-up"] = {
135089,
},
["Donneraxt"] = {
135091,
135095,
135096,
135098,
},
["Uralter Pandarensegen"] = {
135094,
},
["Darnassus Dome Edge FX"] = {
135099,
},
["Die Schwachen schröpfen"] = {
135101,
135102,
135103,
1302291,
1302292,
1302296,
1302298,
1302299,
1302300,
},
["Selbstentwaffnung"] = {
135104,
140569,
189017,
197795,
334662,
},
["Speer ziehen"] = {
135111,
},
["Flammenverlängerung"] = {
135112,
136309,
},
["Summon Sha from Energized Iron pt. 1"] = {
135113,
},
["Summon Sha from Rock pt. 2"] = {
135117,
},
["Sarannha beschwören"] = {
135119,
135126,
135198,
135208,
},
["Summon Ore from Energized Iron pt. 3"] = {
135122,
},
["Summon Ore from Energized Iron pt. 2"] = {
135123,
},
["Ruby Shards Visual"] = {
135125,
},
["Rommath beschwören"] = {
135127,
135128,
135130,
135131,
135192,
135195,
135202,
},
["Magierhand"] = {
135129,
135173,
135174,
135177,
},
["Avartu beschwören"] = {
135135,
},
["Egomanie"] = {
135137,
145861,
},
["Instance Portal Dummy"] = {
135139,
135209,
},
["Gefrorene Abhärtung"] = {
135142,
135144,
},
["Grollender Donner"] = {
135143,
135150,
135151,
135153,
396423,
397110,
436707,
1214324,
1214325,
1214326,
},
["Totzone"] = {
135147,
137226,
137227,
137228,
137229,
137230,
137231,
137232,
},
["Externer Verbrennungsmotor"] = {
135148,
135149,
},
["Kanonenkugelwirbel"] = {
135154,
135160,
},
["Auf Segacedi reiten"] = {
135155,
},
["Kampfmaschine"] = {
135156,
},
["Tarnfeld"] = {
135157,
156136,
164675,
},
["Anim Replacement - Swim to Fall"] = {
135159,
},
["Divine Bell Completion Phase"] = {
135165,
135167,
135231,
135232,
},
["The Divine Bell - Alliance Scene"] = {
135169,
},
["Jainas Teleportation"] = {
135170,
},
["Bücher werfen"] = {
135171,
},
["Jaina's Teleport Aura"] = {
135172,
},
["Tränke werfen"] = {
135175,
},
["Schwerter werfen"] = {
135178,
},
["Silberblitz"] = {
135193,
},
["In die Kanalisation teleportieren"] = {
135194,
},
["Aethas beschwören"] = {
135196,
135203,
135278,
138102,
139723,
195454,
},
["Drachenfalke"] = {
135197,
1266372,
},
["Totzone: links"] = {
135199,
},
["Halduron beschwören"] = {
135205,
136045,
},
["Ping Night Elves"] = {
135210,
},
["Aryna Teleport"] = {
135211,
135221,
},
["Ishi beschwören"] = {
135212,
135214,
},
["Summon Orestes Area Aura"] = {
135215,
},
["Summon Aenea Area Aura"] = {
135216,
},
["Häscherbomben"] = {
135219,
135222,
},
["Verzauberter Schuss"] = {
135220,
138781,
},
["Totzone: rechts"] = {
135223,
},
["Praktisches \"Kratz-Ab\"-Spray"] = {
135224,
},
["Totzone: hinten"] = {
135225,
},
["Schiefersplitter beschwören"] = {
135226,
},
["Risiken und Nebenwirkungen"] = {
135227,
},
["Summon Controller Delay"] = {
135247,
},
["Häuptling Ingu Ingu"] = {
135248,
},
["Akkretionsenergien"] = {
135250,
},
["Zuschnappen"] = {
135251,
147568,
147569,
147589,
167929,
167933,
169163,
169164,
169441,
169443,
169444,
182829,
202293,
250208,
389562,
392733,
},
["Riesige Knochenspinne"] = {
135254,
},
["Fungusmonstrosität"] = {
135255,
},
["Mr. Bigglesworth"] = {
135256,
},
["Flickenwelpe"] = {
135257,
},
["Herold der Flamme"] = {
135258,
},
["Kernfeuerwichtel"] = {
135259,
},
["Night Elf Construction Progress"] = {
135260,
},
["Aschesteinkern"] = {
135261,
},
["Ungezähmtes Jungtier"] = {
135263,
},
["Chrominius"] = {
135264,
},
["Welpenwache der Todeskrallen"] = {
135265,
},
["Visciduströpfchen"] = {
135266,
},
["Götze des Anubisath"] = {
135267,
},
["Miniwillensbrecher"] = {
135268,
},
["Salve abschießen"] = {
135269,
161447,
},
["Dampfwalze"] = {
135271,
170448,
170449,
170464,
170475,
170483,
172351,
200875,
201009,
280731,
383290,
383292,
393967,
393968,
},
["Jaina beschwören"] = {
135277,
135295,
135893,
139026,
139027,
139720,
298088,
302560,
302561,
302909,
302911,
356714,
},
["Summon Sunreaver A"] = {
135280,
},
["Summon Sunreaver B"] = {
135281,
},
["Summon Sunreaver C"] = {
135282,
},
["Summon Sunreaver D"] = {
135283,
},
["Summon Sunreaver E"] = {
135284,
},
["Mit Klauen und Zähnen"] = {
135286,
135288,
135601,
162245,
162246,
391602,
},
["Frostgefängnis"] = {
135289,
178077,
179056,
197644,
},
["Dynamite Visual"] = {
135290,
},
["Well Fed Bunny Report - NIGHT ELF"] = {
135291,
},
["Sprengstoffzünder"] = {
135292,
},
["Teerfalle"] = {
135299,
187698,
187699,
187700,
256678,
256679,
256682,
256688,
454591,
454592,
454593,
},
["Sonnenhäscherbürger evakuiert"] = {
135301,
},
["Sonnenhäscherbürger einschüchtern"] = {
135303,
},
["Bürger der Sonnenhäscher belästigen"] = {
135304,
},
["Gefallenen Soldaten durchsuchen"] = {
135305,
},
["Verpflanzt"] = {
135306,
135307,
135441,
},
["Grafted In Bunny Report"] = {
135308,
},
["Brennender Pirscher"] = {
135311,
},
["Schießpulverbrand"] = {
135314,
},
["Auf Wyvern reiten"] = {
135316,
274103,
306164,
},
["Eimer füllen"] = {
135317,
420052,
421030,
},
["Schießpulververbrennung"] = {
135318,
},
["Fill Bucket Effect"] = {
135319,
},
["Gewässert"] = {
135320,
135437,
1223971,
},
["Water Bucket Bunny Report"] = {
135321,
},
["Dirt Mound Deposit Check"] = {
135322,
},
["Boden düngen"] = {
135323,
},
["Sonnenhäscherbürger schlagen"] = {
135324,
},
["Fruchtbarer Boden"] = {
135325,
135439,
},
["Fertile Ground Bunny Report - NIGHT ELF"] = {
135326,
},
["Träne der Sin'dorei"] = {
135330,
},
["HMC Dummy Effect Current Target 5"] = {
135332,
},
["HMC Dummy Effect Current Target 6"] = {
135333,
},
["HMC Dummy Effect Current Target 7"] = {
135334,
},
["HMC Dummy Effect Current Target 8"] = {
135335,
},
["Summon Tak-Tak's Kite B"] = {
135336,
},
["Mjam Mjam Mjam"] = {
135342,
},
["Blutige Messer"] = {
135343,
},
["Reißt es heraus!"] = {
135344,
},
["Interne Blutungen"] = {
135345,
270343,
381627,
381628,
},
["Verbündetenbeistand"] = {
135351,
},
["Phalanxformation"] = {
135356,
},
["Undurchdringliche Verteidigung"] = {
135360,
},
["Totzone: vorne"] = {
135361,
},
["Phalanx Formation - Phalanx Wall Area Trigger"] = {
135363,
},
["Summon Tak-Tak's Kite C"] = {
135364,
},
["Summon Tak-Tak's Kite D"] = {
135365,
},
["Summon Tak-Tak's Kite E"] = {
135366,
},
["Summon Tak-Tak's Kite F"] = {
135367,
},
["Summon Tak-Tak's Kite H"] = {
135368,
},
["Summon Tak-Tak's Kite I"] = {
135369,
},
["Summon Tak-Tak's Kite L"] = {
135370,
},
["Verstümmelung"] = {
135371,
},
["Schlechter Verlierer"] = {
135372,
135379,
},
["Schwirrende Spitzhacke"] = {
135374,
135375,
135402,
},
["Was für eine Flasche!"] = {
135376,
},
["Summon Fennie's Kite C"] = {
135380,
},
["Anheizen"] = {
135387,
135408,
294312,
309019,
},
["Verzauberter Schlafsand"] = {
135388,
},
["Summon Fennie's Kite E"] = {
135390,
},
["Summon Fennie's Kite F"] = {
135391,
},
["Summon Fennie's Kite G"] = {
135392,
},
["Summon Fennie's Kite H"] = {
135393,
},
["Summon Fennie's Kite J"] = {
135394,
},
["Summon Fennie's Kite L"] = {
135395,
},
["Blutdurstiger Stoß"] = {
135396,
},
["Hozen Brawler Ping"] = {
135398,
},
["Hozen Braler - Engaged"] = {
135399,
},
["Kanonenkugeleinschlag"] = {
135400,
},
["Supermurmeltier"] = {
135401,
},
["Ping Loose Soil"] = {
135409,
},
["Wilde Ranke beschwören"] = {
135410,
},
["Night Elf Trap Attack - Boss Emote"] = {
135411,
},
["Arcane Submission Bunny State"] = {
135412,
},
["Arkane Unterwerfung"] = {
135413,
135482,
135485,
},
["Großer gepanzerter Greif"] = {
135416,
},
["Kettenkanone"] = {
135417,
135465,
135466,
135467,
135468,
135469,
135470,
},
["Großer gepanzerter Wyvern"] = {
135418,
},
["Lorewalker Stage Effect - Light Beam: Feralas Green"] = {
135419,
},
["Brutaler Sturmangriff"] = {
135421,
135427,
135429,
},
["Schock mit der umfunktionierten Fernbedienung"] = {
135422,
},
["Ping the Jade Warlord"] = {
135423,
},
["Drachenfalken retten"] = {
135424,
},
["Niedrig zielen"] = {
135426,
},
["Ho-zen-Fu-Effekt"] = {
135430,
},
["Ho-zen-Fu"] = {
135432,
},
["Ehrenwache"] = {
135433,
},
["Stiefel an den Kopf"] = {
135434,
135865,
},
["Erdrosselt sie!"] = {
135443,
},
["Erdrosselt sie"] = {
135444,
},
["Faulen Apfel werfen"] = {
135445,
454496,
454709,
454710,
},
["Faule Wassermelone werfen"] = {
135446,
},
["Faule Banane werfen"] = {
135447,
},
["Evocation"] = {
135449,
243070,
},
["Ihr stinkt!"] = {
135451,
},
["Abandon The Monkey King"] = {
135452,
},
["Haupttank anstürmen"] = {
135454,
},
["Instabilen Sprengstoff werfen"] = {
135458,
},
["Update Phases"] = {
135460,
143944,
155164,
190978,
284644,
291217,
294488,
295441,
295442,
296611,
308985,
308987,
368681,
370256,
},
["Radius Marker (with arrow)"] = {
135464,
135913,
},
["Trigger NIGHT ELF Trap: Master"] = {
135471,
},
["Nachtelfenfalle"] = {
135474,
135475,
135476,
135477,
135478,
135479,
},
["Necessary Breaks Trigger"] = {
135480,
},
["Anduin 2 beschwören"] = {
135481,
},
["Necessary Breaks: Oil Leak"] = {
135483,
},
["Kill Me Awesome"] = {
135488,
},
["Entangliing Root Visual"] = {
135489,
},
["Gleveneinschlag"] = {
135492,
},
["Twinbraid Kill Credit"] = {
135493,
},
["Schlechter Atem"] = {
135499,
135500,
142994,
184464,
188476,
200781,
200786,
200789,
208504,
208505,
219583,
219598,
221303,
221304,
},
["Periodic Abort Trigger"] = {
135501,
136793,
180212,
},
["Trigger Connelly Farewell"] = {
135505,
},
["Trigger Connelly Greeting"] = {
135506,
},
["Gedankenspielchen"] = {
135507,
},
["Uralte Wurzeln"] = {
135508,
},
["Peinigende Gedanken"] = {
135510,
},
["Exploding Crates - Flying"] = {
135512,
},
["Ölfontäne"] = {
135514,
294863,
340274,
340275,
340277,
340278,
396451,
},
["Schildrausch"] = {
135519,
135521,
},
["Drängt sie zurück!"] = {
135522,
},
["Kampfdynamik"] = {
135524,
},
["Neu geschmiedeter Körper"] = {
135529,
},
["Quarrypounder Ejector Seat Landing"] = {
135530,
},
["Neu geschmiedete Seele"] = {
135531,
},
["Neu geschmiedeter Geist"] = {
135532,
},
["Hot Oil Cauldron Ride Vehicle Aura"] = {
135539,
},
["Ishis Verwandlung"] = {
135541,
135543,
},
["Durchbrochener Schild"] = {
135542,
1294563,
},
["Kraftbarriere"] = {
135545,
210716,
227173,
1213815,
},
["Lenkrakete"] = {
135546,
135547,
136348,
136352,
},
["Glevenschlag"] = {
135552,
135554,
135555,
135577,
135578,
135579,
223333,
226670,
240958,
241714,
242780,
244623,
250913,
},
["Feuerwehrschlauch"] = {
135553,
},
["Reforged Marker"] = {
135556,
},
["Himmelsgleve"] = {
135563,
135564,
135580,
135581,
},
["Geschmeidiger Jäger"] = {
135568,
},
["Flinke Finger"] = {
135569,
1267210,
},
["Rauschende Winde"] = {
135570,
135583,
136161,
136574,
136590,
136591,
136592,
136596,
137654,
137656,
137710,
137711,
376346,
382118,
383871,
384910,
384935,
384940,
384946,
385154,
467341,
1254670,
},
["Wilde Treants beschwören"] = {
135571,
},
["Tragbares Wurmloch"] = {
135572,
},
["Wormhole Pull Target"] = {
135573,
136095,
136096,
136097,
136308,
},
["Streurakete"] = {
135574,
136109,
136110,
136284,
136297,
},
["War Boat Cosmetics"] = {
135575,
},
["Extra Action Button Cover Spell"] = {
135576,
},
["Transform - Cosmetic Visual"] = {
135586,
},
["Granate"] = {
135592,
273918,
273919,
},
["Fluss der Schmerzen"] = {
135595,
},
["Stage 2 - Boss Emote"] = {
135598,
},
["Tragbare Landmine"] = {
135599,
136106,
136107,
},
["Explodierendes Schaf aufgestellt"] = {
135604,
},
["Schaf detonieren"] = {
135605,
},
["Unsterbliche Geheimnisse"] = {
135607,
},
["Feuer spucken"] = {
135612,
135613,
},
["Pierre"] = {
135615,
138824,
139196,
},
["Artillerieschuss"] = {
135616,
285928,
},
["Sturmangriffsschwung"] = {
135617,
},
["Siegreicher Stoß"] = {
135619,
},
["Große Verhexung"] = {
135625,
135626,
},
["Periodic Garrosh Yell"] = {
135627,
},
["Sha-Wellen"] = {
135628,
135629,
135630,
136112,
136114,
136115,
},
["Unterhebelschießeisen"] = {
135631,
135632,
},
["Ishi verwandelt sich"] = {
135638,
},
["Bern bezaubern"] = {
135641,
},
["Mishka bezaubern"] = {
135642,
},
["Unsterbliche Rache"] = {
135643,
},
["5.1 Finale Scene - Horde"] = {
135648,
},
["Heckenschützenkugel"] = {
135651,
},
["Im Visier des Heckenschützen"] = {
135652,
},
["Sully bezaubern"] = {
135653,
},
["Raketen platzieren"] = {
135654,
},
["Bomben platzieren"] = {
135655,
220137,
220215,
220216,
220217,
474546,
1233414,
},
["Schießeisen platzieren"] = {
135656,
},
["Häscherbomben beschwören"] = {
135657,
},
["Schießeisen beschwören"] = {
135658,
},
["Raketen beschwören"] = {
135659,
},
["Time Expired Keep Working - Boss Emote"] = {
135660,
},
["Manual Labor Boss Emote"] = {
135661,
},
["Progress Rate Boss Emote"] = {
135662,
},
["A King Among Men: Varian Guardian Controller"] = {
135668,
},
["Thralls Wächteraura"] = {
135669,
},
["Yakstoß"] = {
135675,
},
["Quest - Generic Quest Ping Self"] = {
135677,
},
["Yakattacke"] = {
135679,
135686,
},
["Diffusionskette"] = {
135681,
135990,
135991,
135992,
135993,
135994,
},
["Sprungblitz"] = {
135683,
136361,
136366,
136372,
136391,
136395,
138706,
389675,
389678,
},
["Sunny beschwören"] = {
135687,
},
["Leutnant Jakobsons Stock"] = {
135688,
},
["Stock holen"] = {
135690,
},
["Plus Five Boss Emote"] = {
135697,
},
["Portal Effect: Domination Point"] = {
135702,
},
["Großes Belobigungsabzeichen der Angler"] = {
135704,
},
["Prevention Aura - Laborer's Tool"] = {
135706,
},
["Laborer's Tool Boss Emote"] = {
135708,
},
["Summon Fetching Stick"] = {
135709,
},
["Großes Belobigungsabzeichen der Operation Schildwall"] = {
135710,
},
["Großes Belobigungsabzeichen der Herrschaftsoffensive"] = {
135711,
},
["Großes Belobigungsabzeichen der Lehrensucher"] = {
135712,
},
["Großes Belobigungsabzeichen des Ordens der Wolkenschlange"] = {
135713,
},
["Großes Belobigungsabzeichen der Ackerbauern"] = {
135714,
},
["Großes Belobigungsabzeichen der Shado-Pan"] = {
135715,
},
["Großes Belobigungsabzeichen der Himmlischen Erhabenen"] = {
135716,
},
["Großes Belobigungsabzeichen des Goldenen Lotus"] = {
135717,
},
["Ride Vehicle - Lt Ethan Jacobson"] = {
135718,
},
["Großes Belobigungsabzeichen der Klaxxi"] = {
135719,
275036,
},
["Ride Vehicle - Sunny"] = {
135720,
},
["Battle Rations Boss Emote"] = {
135721,
},
["Prevention Aura - Battle Rations"] = {
135722,
},
["A King Among Men: Complete"] = {
135723,
},
["Brittle Roots Boss Emote"] = {
135724,
},
["Prevention Aura - Brittle Roots"] = {
135725,
},
["Cosmetic - Lightning State"] = {
135727,
},
["Jungle Hops Boss Emote"] = {
135729,
},
["Prevention Aura - Jungle Hops"] = {
135730,
},
["Forcecast Summon Conversation Stalker"] = {
135735,
},
["Krasari Iron Boss Emote"] = {
135736,
},
["Prevention Aura - Krasari Iron"] = {
135737,
},
["Sha-Lohe"] = {
135738,
135750,
135753,
135754,
135766,
135767,
},
["Klingenmeisteransturm"] = {
135739,
135749,
},
["Liquid Fire Boss Emote"] = {
135740,
},
["Prevention Aura - Liquid Fire"] = {
135741,
},
["Reißende Drehung"] = {
135742,
135743,
},
["Meaty Haunch Boss Emote"] = {
135744,
},
["Prevention Aura - Meaty Haunch"] = {
135745,
},
["Misplaced Keg Boss Emote"] = {
135747,
},
["Prevention Aura - Misplaced Keg"] = {
135748,
},
["Snake Oil Boss Emote"] = {
135751,
},
["Prevention Aura - Snake Oil"] = {
135752,
},
["Rettung des Beschützers"] = {
135755,
135759,
135760,
135763,
},
["Spirit-Kissed Water Boss Emote"] = {
135756,
},
["Prevention Aura - Spirit-Kissed Water"] = {
135757,
},
["Summon Conversation Stalker 2"] = {
135758,
},
["Unexploded Cannonball Boss Emote"] = {
135761,
},
["Prevention Aura - Unexploded Cannonball"] = {
135762,
},
["Adorned Sceptre Boss Emote"] = {
135765,
},
["Soggy Journal Boss Emote"] = {
135768,
},
["Shaverwüstung"] = {
135769,
},
["Aura Tall - Yellow [BASE]"] = {
135770,
},
["Sha-Zone"] = {
135771,
},
["See Thrall"] = {
135772,
},
["Zehrender Zweifel"] = {
135773,
},
["Orestes' Mal"] = {
135774,
},
["Zehrende Verzweiflung"] = {
135775,
},
["Zehrende Angst"] = {
135778,
},
["Unendliche Traurigkeit"] = {
135779,
135784,
135811,
},
["Unendliche Alpträume"] = {
135780,
135809,
},
["Bloodhilt Kill Credit"] = {
135785,
},
["Besiegt den Metallbraumeister"] = {
135786,
},
["Battleground Kill Credit - Mine"] = {
135787,
},
["Battleground Kill Credit - Kotmogu"] = {
135788,
},
["Anduin - Guardian Aura"] = {
135789,
},
["Generic Effects Spell 01"] = {
135790,
135800,
},
["Generic Effects Spell 02"] = {
135791,
135801,
},
["See Tong's Food in Tavern"] = {
135796,
},
["Tong serviert eine Mahlzeit"] = {
135797,
},
["Monkey King Statue Spell"] = {
135798,
},
["Alliance Epilogue Scene"] = {
135799,
},
["See Jewel Chest in Tavern"] = {
135804,
136145,
},
["Quest Completion Check"] = {
135812,
136398,
142214,
},
["Lion's Landing: Varian Scene - Summon Varian"] = {
135814,
},
["Launch Quest: The Sacred Mallet (tracking)"] = {
135819,
},
["Kill Credit: The Harmonic Ointment"] = {
135823,
},
["Verteidigung gebaut"] = {
135824,
},
["Kill Credit: The Head"] = {
135825,
},
["Kill Credit: The Handle"] = {
135826,
},
["Rebuilding the Mallet - Clean-up"] = {
135827,
},
["Zusammensetzung des Schlaghammers"] = {
135828,
},
["Lion's Landing: Varian Scene - Summon Anduin"] = {
135829,
},
["Lion's Landing: Varian Scene - Summon Hilda"] = {
135830,
},
["Berthas Mörsersalve"] = {
135832,
135833,
135834,
135835,
135836,
135837,
135838,
},
["Endgültige Verzweiflung"] = {
135839,
135841,
135842,
136067,
},
["Quest - VoEB 5.1 - Sha Pool Effect"] = {
135840,
},
["Unausweichlichkeit"] = {
135843,
253021,
278683,
279720,
305128,
321432,
407295,
407341,
407343,
407346,
407347,
407348,
411784,
},
["B.E.R.T.H.A. aktivieren"] = {
135845,
},
["Advice Prevention Aura"] = {
135846,
},
["Endlose Wellen"] = {
135847,
135848,
144651,
144763,
145086,
},
["Tag"] = {
135850,
},
["Pub Discovery Credit"] = {
135854,
},
["5.1 Finale Scene - Alliance"] = {
135858,
},
["Treibstoff entzünden"] = {
135862,
135868,
135872,
},
["Klingenraserei"] = {
135863,
135864,
},
["Klingenschwung"] = {
135867,
248606,
311399,
311400,
339368,
},
["Unterminiert"] = {
135873,
135875,
135876,
},
["Aroma der beruhigenden Winde"] = {
135874,
},
["Weihrauch der beruhigenden Winde"] = {
135877,
},
["Aroma des heulenden Sturms"] = {
135879,
},
["Weihrauch des heulenden Sturms"] = {
135880,
},
["Angezündeter Weihrauch der beruhigenden Winde"] = {
135881,
},
["Angezündeter Weihrauch des heulenden Sturms"] = {
135882,
},
["Herablassende Bemerkung"] = {
135883,
},
["Bizmo's Boom Room Teleport Trap Call"] = {
135884,
},
["Portal nach Darnassus öffnen"] = {
135888,
},
["Geschlossene Gesellschaft!"] = {
135891,
},
["Was getan werden musste"] = {
135894,
},
["What Had To Be Done - Scene, Clean-up"] = {
135895,
},
["Abandon The Divine Bell"] = {
135896,
},
["Bizmos Knallkammer - Teleportfalle"] = {
135898,
},
["Sparkly"] = {
135903,
},
["Fennie beschwören"] = {
135912,
},
["Domination Point: Garrosh Scene - Summon Garrosh"] = {
135915,
},
["Domination Point: Garrosh Scene - Summon Rak'gor"] = {
135916,
},
["Domination Point: Garrosh Scene - Summon Vol'jin"] = {
135917,
},
["Domination Point: Garrosh Scene - Summon Kor'kron Bodyguard"] = {
135919,
},
["One Last Grasp - Scene"] = {
135923,
},
["One Last Grasp - Scene Clean Up"] = {
135924,
},
["Segenswort: Strafe"] = {
135925,
},
["Scenario Breadcrumb - Horde"] = {
135926,
},
["Scenario Breadcrumb - Alliance"] = {
135927,
},
["Bußfertigkeit"] = {
135928,
135929,
332737,
},
["Entfesselte Macht"] = {
135931,
136038,
206477,
229511,
232697,
277340,
296894,
302465,
349918,
1226834,
1259196,
},
["Gefühlsausbruch"] = {
135932,
311537,
},
["A King Among Men: Summon Alliance Flag"] = {
135933,
},
["The Might of the Warchief: Summon Horde Flag"] = {
135934,
},
["Ellas Kleintierleckerlis"] = {
135935,
},
["Alliance Fire Warning Area Trigger"] = {
135942,
},
["Horde Fire Warning Area Trigger"] = {
135943,
},
["Haters Gonna Hate Trigger"] = {
135947,
},
["DLA Hotfix 000"] = {
135948,
},
["DLA Hotfix 001"] = {
135949,
},
["DLA Hotfix 002"] = {
135950,
},
["DLA Hotfix 003"] = {
135951,
},
["DLA Hotfix 004"] = {
135952,
},
["Lion's Landing: Cinematic"] = {
135953,
},
["Domination Point: Horde Landing Cinematic"] = {
135954,
135955,
},
["JLR Hotfix 000"] = {
135956,
},
["JLR Hotfix 001"] = {
135957,
},
["JLR Hotfix 002"] = {
135958,
},
["JLR Hotfix 003"] = {
135959,
},
["JLR Hotfix 004"] = {
135960,
},
["JLR Hotfix 005"] = {
135961,
},
["JLR Hotfix 006"] = {
135962,
},
["Ping Bouncers Reject"] = {
135963,
},
["Ping Bouncers Admission"] = {
135964,
},
["[DND] A.C.E. Kit"] = {
135965,
},
["[DND] A.C.E. Jets"] = {
135966,
},
["Strahlengewehr"] = {
135967,
},
["Kromthar bezaubern"] = {
135968,
},
["Nazgrim bezaubern"] = {
135969,
},
["General Trigger 11 to Valve Bunny"] = {
135988,
},
["General Trigger 12 to Valve Bunny"] = {
135989,
},
["Erhöhte Intelligenz 550"] = {
136002,
},
["Erhöhte Beweglichkeit 550"] = {
136003,
},
["Erhöhte Stärke 550"] = {
136004,
},
["Fallenzufallsgenerator"] = {
136005,
},
["Cosmetic - Putting Out Fires"] = {
136006,
},
["Cosmetic - Putting Out Fires Backpack"] = {
136007,
},
["Wallender Zorn"] = {
136010,
137502,
147082,
},
["Kettenblitz"] = {
136017,
136018,
136019,
136020,
136021,
136022,
138210,
},
["Intro Scene"] = {
136027,
137570,
199357,
236522,
238486,
240155,
},
["Meter Visual Level 2"] = {
136034,
},
["Meter Visual Level 3"] = {
136035,
},
["Urzeitlicher Stoß"] = {
136037,
},
["Cancel Intro Scene"] = {
136039,
},
["Krötensaft herstellen"] = {
136040,
},
["Sargereiverkleidung: Abbrechen"] = {
136041,
},
["Play Scene: Arcane Trail Path"] = {
136043,
},
["Mutagenpfütze"] = {
136049,
},
["Missgebildetes Blut"] = {
136050,
},
["Blutgerinnung"] = {
136051,
273451,
278548,
278550,
278553,
278557,
},
["The Might of the Warchief: Garrosh Guardian Controller"] = {
136065,
},
["The Might of the Warchief: Complete"] = {
136066,
},
["Hit By Missile"] = {
136076,
},
["Tag Bell Credit"] = {
136077,
},
["Nieti bezaubern"] = {
136078,
},
["Kiryn bezaubern"] = {
136079,
},
["Shokia bezaubern"] = {
136080,
},
["Wundenreißer"] = {
136081,
},
["Nadel und Faden"] = {
136083,
},
["Schwäche wittern"] = {
136084,
},
["Dampfbläschen"] = {
136085,
},
["Anmut des Schützen"] = {
136086,
},
["Herzwärmer"] = {
136087,
},
["Zielwasser"] = {
136088,
174410,
175633,
256037,
256038,
256039,
256044,
321460,
},
["Arkane Sicht"] = {
136089,
180443,
227080,
305022,
},
["Glücksbringer des Heilers"] = {
136090,
},
["Ritterliche Tapferkeit"] = {
136091,
},
["Überragende Widerstandsfähigkeit"] = {
136092,
},
["Abschätzung"] = {
136102,
136105,
},
["Red Fog Beast Invisibility"] = {
136116,
},
["Yellow Fog Beast Invisibility"] = {
136117,
},
["Blue Fog Beast Invisibility"] = {
136118,
},
["Purpurroter Schleier"] = {
136122,
},
["Gelbe Ausschüttung"] = {
136123,
},
["Alliance Banner Visual"] = {
136126,
},
["Horde Banner Visual"] = {
136127,
},
["Summon Fog Beast - Red"] = {
136128,
},
["Summon Fog Beast - Yellow"] = {
136129,
},
["Summon Fog Beast - Blue"] = {
136130,
},
["Parachute Backpack"] = {
136133,
},
["Autofeuer"] = {
136139,
136140,
},
["Meet the Scout: Varian Exit Spell"] = {
136142,
},
["Invite to Brawl'gar Arena [DNT]"] = {
136143,
236113,
},
["Invite to Bizmo's Brawlpub [DNT]"] = {
136144,
236112,
},
["Blutverschmierte Einladung"] = {
136149,
},
["Zyklon einfrieren"] = {
136153,
},
["Ätzender Stachel"] = {
136154,
},
["Zyklon entzünden"] = {
136159,
},
["Großer Greif"] = {
136163,
},
["Großer Wyvern"] = {
136164,
},
["Happiness Cosmetic"] = {
136169,
},
["Bernrüstung"] = {
136174,
},
["Gelbe Vergeltung"] = {
136175,
},
["Mutation"] = {
136178,
184894,
},
["Scharfe Sicht"] = {
136180,
378004,
},
["Schwache Sicht"] = {
136181,
},
["Reaktive Synapsen"] = {
136182,
},
["Blockierte Synapsen"] = {
136183,
},
["Starke Knochen"] = {
136184,
},
["Klarer Geist"] = {
136186,
160424,
160678,
},
["Benebelter Geist"] = {
136187,
307784,
},
["Sandblitz"] = {
136189,
136190,
138739,
138740,
},
["Trigger Creature Despawn Actions [NO NOT LOCALIZE]"] = {
136191,
},
["Cancel Aura - Memory of Shadowmoon"] = {
136200,
},
["Cancel Aura - Memory of Blade's Edge"] = {
136201,
},
["Cancel Aura - Memory of Netherstorm"] = {
136202,
},
["Primordius mutieren"] = {
136203,
137060,
},
["Ventralbeutel"] = {
136210,
136211,
},
["Wrathion - OCL - Add Prismatic Socket Dummy"] = {
136212,
},
["Wrathion - OCL - Add Prismatic Socket Effect"] = {
136213,
},
["Landing"] = {
136214,
},
["Gasblase"] = {
136215,
},
["Säurestachel"] = {
136218,
},
["Säureexplosion"] = {
136219,
136220,
136856,
441080,
441083,
441084,
442111,
460782,
},
["Jade Guardian Reset Check"] = {
136223,
},
["Erregerdrüsen"] = {
136225,
},
["Flüchtiges Pathogen"] = {
136228,
136231,
},
["Whole Room Slice 1"] = {
136232,
},
["Whole Room Slice 2"] = {
136233,
},
["Whole Room Slice 3"] = {
136234,
},
["Whole Room Slice 4"] = {
136235,
},
["Whole Room Slice 5"] = {
136236,
},
["Whole Room Slice 6"] = {
136237,
},
["Whole Room Slice 7"] = {
136238,
},
["Whole Room Slice 8"] = {
136239,
},
["Whole Room Slice 9"] = {
136240,
},
["Whole Room Slice 10"] = {
136241,
},
["Whole Room Slice 11"] = {
136242,
138534,
},
["Whole Room Slice 12"] = {
136243,
138535,
},
["Whole Room Slice 13"] = {
136244,
138536,
},
["Metabolismusschub"] = {
136245,
458915,
},
["Pusteleruption"] = {
136246,
136247,
136248,
136249,
140499,
351094,
352095,
},
["Durumu Platform Maze"] = {
136251,
136315,
},
["Sengende Winde"] = {
136261,
246195,
246196,
246197,
246198,
246199,
},
["Legendary Events Cleanup Spell [INTERNAL ONLY]"] = {
136262,
},
["Ehrenpunkte +250"] = {
136267,
},
["Prunkvoller Serpentin"] = {
136269,
},
["Transparenter Serpentin"] = {
136270,
},
["Eigenwilliger Serpentin"] = {
136272,
},
["Launischer Serpentin"] = {
136273,
},
["Serpentin des Assassinen"] = {
136274,
},
["Geheimnisvoller Serpentin"] = {
136275,
},
["Honorary Brewmaster Keg"] = {
136280,
136281,
136285,
136288,
136290,
136291,
},
["Ruf von Tortos"] = {
136294,
},
["Jaina Guardian Aura"] = {
136299,
},
["Jinyu Trap Kill Credit for Achievement"] = {
136300,
},
["Dwarf Trap Kill Credit for Achievement"] = {
136301,
},
["Pandaren Trap Kill Credit for Achievement"] = {
136302,
},
["Gnome Trap Kill Credit for Achievement"] = {
136303,
},
["Night Elf Trap Kill Credit for Achievement"] = {
136304,
},
["Unangezündete Fackel der Stärke"] = {
136312,
},
["Fackel der Stärke neu entzünden"] = {
136313,
},
["Aufkochender Zorn"] = {
136323,
136324,
},
["Brawl Sound - Alliance, Pre-Fight (DNT)"] = {
136328,
},
["Brawl Sound - Horde, Fight (DNT)"] = {
136329,
},
["Bogennova"] = {
136338,
149180,
},
["Statischer Schild"] = {
136341,
136342,
136343,
},
["Tor aufschließen"] = {
136344,
},
["Flaming Head Visuals"] = {
136354,
},
["Flaming Head Explode"] = {
136356,
136365,
},
["Flaming Head Periodic"] = {
136369,
},
["Scared Pterodactyl Aura"] = {
136371,
},
["Sprungblitz - gesprungen"] = {
136373,
},
["Ruf bei den Wald-Ho-Zen"] = {
136375,
},
["Berührung der Ritualklinge"] = {
136377,
},
["Nalak Bonus"] = {
136381,
},
["Nalak Loot"] = {
136382,
139693,
},
["Feurige Köpfe beschwören"] = {
136387,
},
["Bouncing Bolt Trigger"] = {
136397,
},
["Taradormis zweite Chance"] = {
136399,
},
["Gepanzerter Himmelskreischer"] = {
136400,
},
["Mogumanipulation"] = {
136401,
},
["Summon Flaming Heads SetFacing"] = {
136402,
},
["Taradormi - Go Back in Time Flag"] = {
136404,
},
["Taradormi - Back to the Future Flag"] = {
136406,
},
["Taradormi - Go Back in Time Teleport"] = {
136407,
},
["Taradormi - Back to the Future Teleport"] = {
136408,
},
["Reverse Cast Attack Me"] = {
136412,
},
["Willensstärke"] = {
136413,
136932,
368913,
444719,
469931,
469932,
},
["Gara'jals Seele"] = {
136423,
},
["Verwandlung: Ziege"] = {
136426,
136794,
},
["Kirin Tor Perimeter Ward Area Trigger Aura"] = {
136427,
},
["Kirin Tor Perimeter Ward Player Ping"] = {
136430,
},
["Augen der Kirin Tor"] = {
136432,
},
["Schutzzauber der Kirin Tor aufladen"] = {
136436,
},
["Verstärkter Schock"] = {
136438,
136607,
},
["Kirin Tor Perimeter Ward Despawn Ping"] = {
136440,
},
["Terrorhorn beschwören"] = {
136443,
296977,
300562,
},
["Terrorhornansturm"] = {
136444,
136649,
295093,
295094,
},
["Gefrorenes Blut"] = {
136449,
136450,
136451,
136452,
136520,
137664,
295795,
},
["In der Haut eines Saurok"] = {
136461,
138496,
},
["Bleibende Berührung"] = {
136467,
},
["Ausgeburt von Horridon"] = {
136471,
},
["Gegenschuss"] = {
136473,
142699,
147362,
173892,
426240,
},
["Fusionsschnitt"] = {
136478,
},
["Die Bestie rufen"] = {
136483,
136776,
137428,
270987,
},
["Windstoßgrimoire"] = {
136484,
},
["Twisted Spirit Charge at Summoner"] = {
136485,
},
["Geisterdetonation"] = {
136486,
},
["Totem der Blitznova"] = {
136487,
160854,
160864,
},
["Reverse Cast Twisted Spirit Summon"] = {
136488,
},
["Teufelssaurier aufzäumen"] = {
136496,
136497,
136499,
136529,
260709,
290895,
},
["Teufelssaurierharnisch"] = {
136503,
},
["Geisterhaftes Streitross"] = {
136505,
},
["Geist verdrehen"] = {
136506,
140433,
},
["Dunkles Portal"] = {
136508,
1266028,
},
["Freiheit!"] = {
136510,
170624,
264137,
},
["Verhexung der Konfusion"] = {
136512,
136513,
},
["Auf Nestrand springen"] = {
136518,
},
["Force Demon Creator to Ride Me"] = {
136522,
149079,
152139,
154279,
155737,
164022,
164023,
167605,
167606,
230341,
248281,
265716,
287276,
},
["Safety Net Trigger"] = {
136524,
},
["Sauroksklaven beschwören"] = {
136527,
},
["Feuersbrunstwaffe"] = {
136528,
136538,
},
["Trank"] = {
136533,
396981,
},
["Stomp Ihgaluk Roach"] = {
136535,
},
["Ihgaluk Roach Aura"] = {
136536,
},
["Attack Dummy!"] = {
136537,
},
["Trägt Ei"] = {
136540,
298895,
},
["Vom Leutnant inspiriert"] = {
136542,
},
["Kugelblitz beschwören"] = {
136543,
},
["Altar Destroyed Burst Visual"] = {
136545,
},
["Fetid Meat Pile Visual"] = {
136547,
},
["Fetischbindung"] = {
136549,
},
["Zandalari Altar Destruction Effect"] = {
136550,
},
["An Fetisch binden"] = {
136551,
},
["Blutwürmer beschwören"] = {
136552,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 1x"] = {
136553,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 2x"] = {
136554,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 3x"] = {
136555,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 4x"] = {
136556,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 5x"] = {
136557,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 6x"] = {
136558,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 7x"] = {
136559,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 8x"] = {
136560,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 9x"] = {
136561,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 10x"] = {
136562,
},
["Dreckig"] = {
136563,
136565,
136571,
142661,
324190,
},
["Zandalari Altar 3 Credit"] = {
136567,
},
["Dreck ausstoßen"] = {
136568,
136595,
},
["Gefrorener Blitz"] = {
136572,
136573,
},
["Geisterstachel"] = {
136578,
},
["Seelenzerfetzung"] = {
136579,
},
["Seelenstrahl"] = {
136580,
136924,
192474,
231203,
245286,
250751,
259786,
},
["Seelenschock"] = {
136581,
},
["Dunkelmond-Zylinder"] = {
136583,
},
["Kill Credit: Direhorn vs Devilsaur"] = {
136588,
},
["Ripi herbeirufen"] = {
136597,
},
["Wabernder Elitedreck"] = {
136598,
},
["Dunkelmond-Anglermütze"] = {
136600,
},
["Flagge fallenlassen"] = {
136601,
},
["Erhebt Euch"] = {
136602,
},
["Strenger Blick"] = {
136603,
136616,
136618,
136619,
},
["Pterodaktylus unterwerfen"] = {
136605,
136631,
},
["Zauberschutz der Sonnenhäscher"] = {
136608,
},
["Sunreaver Perimeter Ward Player Ping"] = {
136609,
},
["Sunreaver Perimeter Ward Despawn Ping"] = {
136610,
},
["Schutzzauber der Sonnenhäscher aufladen"] = {
136611,
},
["Sunreaver Perimeter Ward Area Trigger Aura"] = {
136612,
},
["Saurier bändigen"] = {
136613,
},
["Elektrifiziert"] = {
136615,
136691,
136693,
137892,
137895,
137896,
137897,
137901,
138788,
138821,
140139,
200445,
291258,
300952,
303864,
394826,
1216461,
},
["Despawn Corpses"] = {
136624,
},
["Gequälte Raserei"] = {
136625,
183418,
1300590,
},
["Schleier der Sonnenhäscher"] = {
136626,
136627,
136628,
136629,
136635,
137123,
},
["Verdunkeln"] = {
136630,
335500,
},
["Give Pterodactyl Participant Quest Credit"] = {
136633,
},
["Loa der Wildheit"] = {
136638,
},
["Loa der Zähigkeit"] = {
136642,
},
["Ihgalukalpha"] = {
136643,
},
["Lebende Giftlache"] = {
136645,
136646,
},
["Venomous Effusion Cosmetic Aura"] = {
136647,
},
["Loa freilassen"] = {
136648,
},
["Channel to Prisoner"] = {
136650,
},
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["Aufladender Kondensator"] = {
136652,
},
["Verwundender Ansturm"] = {
136653,
136654,
164641,
164643,
168186,
168187,
406315,
406317,
406318,
406358,
406362,
406365,
406370,
406372,
406373,
406999,
413076,
},
["Augenwachenvorahnung"] = {
136655,
},
["Soul Rides Vehicle"] = {
136660,
},
["Seelenschock: Umkehrung"] = {
136661,
},
["Geisterhafter Führer"] = {
136671,
},
["Spirit Claws Area Aura"] = {
136672,
},
["Erschöpfter Kondensator"] = {
136674,
},
["Geisterklauen"] = {
136676,
},
["Bewusstlos schlagen"] = {
136679,
137311,
139335,
211139,
},
["Schlitzender Schlag"] = {
136680,
},
["An Wand klammern"] = {
136684,
},
["Fledermäuse herbeirufen"] = {
136685,
136686,
},
["Mondlotus"] = {
136690,
136714,
136721,
137191,
137192,
452921,
},
["Elektrisierte Ketten"] = {
136695,
},
["Cancel Mogu Manipulation on Death"] = {
136703,
},
["Grabgeröll beschwören"] = {
136705,
},
["Unkontrolliertes Scheusal"] = {
136709,
},
["Tödliche Seuche"] = {
136710,
},
["Auferstandene Urahnen beschwören"] = {
136715,
},
["Geisterhaftes Gebrüll"] = {
136716,
},
["Gleißendes Sonnenlicht"] = {
136719,
},
["Schlummersporen"] = {
136722,
1292223,
},
["Himmelskreischer erschrecken"] = {
136726,
},
["Geisterstampede"] = {
136727,
136736,
},
["Lightning Elemental Cosmetic"] = {
136731,
140753,
},
["Cosmetic - Freeze Legs (no anim)"] = {
136732,
140658,
},
["Geisterdinosaurierstampede"] = {
136733,
136734,
136745,
},
["Zandalariopfergabe zerstören"] = {
136735,
},
["Rune des Sturms"] = {
136737,
},
["Doppelfeger"] = {
136739,
136740,
136741,
136770,
138772,
138773,
138774,
143940,
162138,
162139,
162140,
251022,
251023,
260604,
260605,
260606,
307289,
307291,
307292,
},
["Blitzfesseln - Linker Arm"] = {
136746,
},
["Fleisch hächseln"] = {
136747,
138398,
},
["Mächtiges Loa"] = {
136749,
136931,
},
["Fesseln - Rechter Arm"] = {
136750,
},
["Kosmischer Beschuss"] = {
136752,
136768,
137164,
137749,
139772,
139774,
139788,
139789,
139790,
139791,
1260286,
1260290,
1260301,
1260306,
1260741,
1261182,
1263393,
1263614,
1263632,
},
["Seelenraub"] = {
136754,
136756,
136757,
136758,
152962,
156755,
160590,
160674,
231146,
231156,
231159,
231160,
231162,
231164,
231181,
231194,
237631,
257226,
288311,
303909,
1297627,
1297628,
1297629,
},
["God-Hulk Death"] = {
136755,
},
["Terrorhorn Ansturm Aufprall"] = {
136759,
},
["Bürgermiliz"] = {
136760,
},
["Unaufhaltsames Terrorhorn"] = {
136762,
},
["Götze der Geistverbindung"] = {
136764,
},
["Dreifachstich"] = {
136767,
138768,
260610,
},
["Zandalaritrank"] = {
136772,
},
["Jaguarwildheit"] = {
136775,
},
["Jaguargeschwindigkeit"] = {
136777,
},
["Jaguarpirscher"] = {
136778,
},
["Schwachpunkt"] = {
136780,
136781,
},
["Stern"] = {
136783,
352840,
},
["JZ TEST - Path Area Trigger"] = {
136785,
},
["Saurierheilung"] = {
136797,
138770,
259417,
},
["Sewer Shark Spawn Spell"] = {
136802,
},
["Schlachtbestie alarmieren"] = {
136803,
136805,
},
["Schlachtbestienansturm"] = {
136809,
},
["Himmelskreischer bezaubern"] = {
136810,
},
["Basilisk beschwören"] = {
136811,
217612,
361074,
},
["Fleischgeruch"] = {
136816,
136818,
384425,
},
["Bestialisches Gebrüll"] = {
136817,
},
["Schwärmender Saurid!"] = {
136820,
},
["Blitzlanze"] = {
136828,
},
["SPRITZ!"] = {
136831,
},
["Sauridengift"] = {
136832,
271876,
},
["Schiebt"] = {
136833,
},
["Spear Mouth Visual"] = {
136834,
},
["Jump to Gronn Jump Point"] = {
136835,
},
["Heimtückisch"] = {
136840,
},
["Schlammexplosion"] = {
136841,
193938,
248236,
},
["Heftige Kollision"] = {
136844,
},
["Quicksilver Area Trigger"] = {
136849,
},
["Spannungstrichter"] = {
136853,
},
["Todesstarren"] = {
136854,
},
["Saurokadd beschwören"] = {
136858,
},
["Gefestigt"] = {
136864,
},
["Reflektive Panzerung"] = {
136865,
},
["Zweischneidiger Schlag"] = {
136866,
137328,
137330,
139973,
139976,
},
["Tosende Windböen"] = {
136867,
136869,
136876,
136877,
136879,
136889,
},
["Mächtiger Schild"] = {
136868,
235121,
},
["Schwanzschmettern"] = {
136870,
1283467,
},
["Lightning Rod Summon Cosmetic"] = {
136873,
},
["Blitzableiter Transform"] = {
136874,
},
["Blitzableiter beschwören"] = {
136875,
},
["Die Schätze Pandarias"] = {
136882,
142482,
142560,
142941,
142943,
144838,
145121,
145125,
145997,
146584,
148761,
149038,
149039,
149040,
149041,
149044,
149045,
149050,
149051,
},
["Damage Self 50%"] = {
136890,
},
["Call Lightning (Cosmetic, 4.0 scale)"] = {
136891,
},
["Eisgrab beschwören"] = {
136893,
136929,
},
["Quecksilberüberzogene Klingen"] = {
136897,
},
["Create Shockwave - Center"] = {
136900,
},
["Kalte Angriffe"] = {
136903,
136904,
136910,
136911,
},
["Wirbelnder Angriff"] = {
136905,
136906,
},
["Create Shockwave - Left"] = {
136907,
},
["Create Shockwave - Right"] = {
136908,
},
["Zauberformel von Gura"] = {
136909,
},
["Quicksilver Spawn"] = {
136912,
},
["Giftkriecher aufheben"] = {
136915,
},
["Zielauswahl für 'Bodenkracher'"] = {
136916,
},
["Create Shockwave - Leftmost"] = {
136920,
},
["Create Shockwave - Rightmost"] = {
136921,
},
["Erfrieren"] = {
136922,
136937,
136990,
137575,
},
["Frostbite Screen Effect"] = {
136926,
},
["Gräber leeren"] = {
136927,
},
["Seelenverschiebung"] = {
136930,
136947,
},
["Spielercharaktere in der Nähe"] = {
136936,
},
["Übung"] = {
136941,
140667,
140700,
140702,
258859,
},
["Gefressenwerden"] = {
136946,
},
["HMC Dummy Effect Demon Creator 2"] = {
136949,
},
["Giftkriecher werfen"] = {
136950,
},
["Animaring"] = {
136954,
136955,
136956,
136957,
136958,
136959,
136960,
136962,
138671,
138672,
138673,
138674,
138675,
138676,
138978,
},
["Bestienruferwurf"] = {
136963,
},
["Geworfene Axt"] = {
136964,
},
["Überschwappender Kessel explosion"] = {
136965,
},
["Explodierender Kessel"] = {
136966,
},
["Loot Pterodactyl Hatchling Ping"] = {
136968,
},
["Resonanzsiphon"] = {
136970,
},
["Eingeschlossener Geist"] = {
136972,
},
["See Spirits Within (Mod Aura Vision 1)"] = {
136973,
},
["Sonne ausblenden"] = {
136975,
},
["Gebrüll der Freiheit"] = {
136976,
459001,
},
["Mond"] = {
136982,
},
["Blutblitz"] = {
136985,
165122,
174574,
256099,
260879,
263502,
264737,
264741,
265084,
274017,
274284,
274992,
274993,
276435,
276436,
277643,
278963,
288962,
308355,
453874,
455588,
1214362,
1301762,
1301764,
},
["Mit Loa beseelen"] = {
136988,
},
["Ausgeschaltetes Konstrukt beschwören"] = {
136994,
137688,
},
["Tödliches Mutagen"] = {
136995,
},
["Begrabenes Konstrukt beschwören"] = {
136996,
137672,
},
["Fehlerhaftes Konstrukt beschwören"] = {
136997,
137701,
},
["Bedrängtes Konstrukt beschwören"] = {
136998,
137695,
},
["Brennendes Auge gefunden"] = {
137002,
},
["Mond ausblenden"] = {
137003,
},
["Todesritter"] = {
137005,
205352,
462062,
},
["Frosttodesritter"] = {
137006,
462063,
1256915,
},
["Unheiligtodesritter"] = {
137007,
462064,
1256918,
},
["Bluttodesritter"] = {
137008,
462061,
1256916,
},
["Druide"] = {
137009,
226997,
302329,
462069,
},
["Wächterdruide"] = {
137010,
462071,
1256993,
},
["Wildheitsdruide"] = {
137011,
462070,
1256992,
},
["Wiederherstellungsdruide"] = {
137012,
462073,
1256995,
},
["Gleichgewichtsdruide"] = {
137013,
462068,
1256996,
},
["Jäger"] = {
137014,
226996,
295682,
462080,
},
["Tierherrschaftsjäger"] = {
137015,
462079,
1256939,
},
["Treffsicherheitsjäger"] = {
137016,
462081,
1256940,
},
["Überlebensjäger"] = {
137017,
462082,
1256941,
},
["Magier"] = {
137018,
226995,
462084,
},
["Feuermagier"] = {
137019,
169830,
462085,
1256911,
},
["Frostmagier"] = {
137020,
169831,
462086,
1256913,
1285457,
},
["Arkanmagier"] = {
137021,
169832,
462083,
1256909,
},
["Braumeistermönch"] = {
137023,
462087,
1256978,
1258153,
},
["Nebelwirkermönch"] = {
137024,
428200,
462090,
1258138,
},
["Windläufermönch"] = {
137025,
462091,
1222923,
1258122,
},
["Paladin"] = {
137026,
205358,
226994,
462092,
},
["Vergeltungspaladin"] = {
137027,
412314,
462096,
1258011,
},
["Schutzpaladin"] = {
137028,
462095,
1256936,
1305063,
},
["Heiligpaladin"] = {
137029,
428076,
462093,
1258016,
},
["Priester"] = {
137030,
226993,
462097,
},
["Heiligpriester"] = {
137031,
462099,
1238052,
},
["Disziplinpriester"] = {
137032,
462098,
1256903,
},
["Schattenpriester"] = {
137033,
462101,
1256905,
},
["Schurke"] = {
137034,
226989,
462103,
472910,
},
["Täuschungsschurke"] = {
137035,
316590,
462105,
1256946,
},
["Gesetzloser Schurke"] = {
137036,
462104,
1256947,
},
["Meuchelschurke"] = {
137037,
462102,
1256950,
},
["Schamane"] = {
137038,
226987,
462106,
},
["Wiederherstellungsschamane"] = {
137039,
462110,
1256945,
},
["Elementarschamane"] = {
137040,
462107,
1231772,
},
["Verstärkungsschamane"] = {
137041,
462108,
},
["Hexenmeister"] = {
137042,
157902,
157903,
226977,
462112,
462481,
},
["Gebrechenhexenmeister"] = {
137043,
462111,
1256906,
},
["Dämonologiehexenmeister"] = {
137044,
462113,
1256907,
},
["Leitungen überspannen"] = {
137045,
137073,
137146,
137150,
138032,
139872,
},
["Zerstörungshexenmeister"] = {
137046,
462114,
1256908,
},
["Krieger"] = {
137047,
205410,
226978,
299981,
452193,
458015,
458018,
462116,
},
["Schutzkrieger"] = {
137048,
462119,
1256935,
1258163,
},
["Waffenkrieger"] = {
137049,
299985,
462115,
1256919,
},
["Furorkrieger"] = {
137050,
462117,
1257520,
},
["Primordius Proximity Check"] = {
137051,
137052,
},
["Blindes Auge aufgedeckt"] = {
137053,
},
["Kaltes Auge gefunden"] = {
137054,
},
["Seelengefäß zerstören"] = {
137063,
245409,
},
["Primordius Intro Cosmetic"] = {
137064,
},
["Seelengefäß"] = {
137065,
153477,
153888,
154187,
155327,
177549,
177550,
},
["Leben einhauchen"] = {
137068,
},
["Speer holen"] = {
137070,
137072,
},
["Speerwirbel"] = {
137077,
137079,
},
["Arcane Orb - Visual"] = {
137078,
},
["Test Spell 2"] = {
137080,
193646,
256466,
},
["Körperwärme"] = {
137084,
},
["Trübes Auge aufgedeckt"] = {
137089,
},
["Summon Fog Beast - White [DNT]"] = {
137090,
},
["White Fog Beast Invisibility"] = {
137092,
},
["Ruheloser Geist"] = {
137093,
137094,
137116,
146317,
467006,
467224,
468414,
1215055,
},
["Den Schleier lüften"] = {
137095,
341274,
341275,
1245483,
},
["Aufgedeckt"] = {
137097,
192752,
216744,
332361,
359243,
386150,
413175,
},
["Mod Scale 10%"] = {
137098,
295563,
},
["Wasser binden"] = {
137099,
137100,
},
["Shipyard Progression Scenario - Night Skybox"] = {
137101,
},
["IoTK - Mines/Forge - Itoka Encounter - Ball Lightning - Create Area Trigger (NLC)"] = {
137109,
},
["Umklammerung des Grabes"] = {
137110,
137111,
137112,
},
["Lightning Surge Periodic"] = {
137113,
},
["Blitzanzieher"] = {
137114,
},
["Erblühender Mondlotus"] = {
137118,
},
["In nahen Sakrophag steigen"] = {
137119,
},
["Stern abfeuern"] = {
137120,
137139,
},
["Geist entziehen"] = {
137125,
137128,
138872,
185287,
185722,
307790,
310163,
319310,
},
["Cosmetic Black Cloud"] = {
137126,
},
["Schröpfender Geist"] = {
137127,
},
["Rasender Stern"] = {
137129,
137130,
139561,
139565,
408310,
468978,
468981,
},
["Donnersäule"] = {
137132,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
},
["Donnerflügel beschwören"] = {
137136,
140559,
},
["Sternstatus"] = {
137138,
138039,
138140,
},
["Sternbedeckter Himmel"] = {
137141,
137193,
},
["Ring des Donners"] = {
137142,
224862,
},
["Leitfähiges Wasser"] = {
137145,
137168,
137276,
137277,
137340,
137676,
137694,
137978,
138470,
138568,
138647,
},
["Netzwerküberlastung"] = {
137153,
137169,
137170,
137171,
137176,
140210,
},
["Phase 1 - Rendezvous"] = {
137156,
},
["Phase 2 Credit"] = {
137157,
},
["Phase 3 Credit"] = {
137158,
},
["Scenario Completion Credit"] = {
137159,
139547,
140173,
},
["Donnernder Wurf"] = {
137161,
137167,
137173,
137175,
137180,
137370,
137371,
140567,
140580,
140594,
140595,
140597,
140605,
140606,
140612,
},
["Lichtexplosion"] = {
137165,
191508,
194445,
197716,
228216,
235877,
251580,
358410,
361316,
361393,
361654,
427601,
427603,
1227876,
1230609,
1230612,
1230640,
1237284,
1246549,
1282897,
1284126,
1284176,
},
["Gesegnete Verwandlung"] = {
137181,
137198,
137199,
},
["Generic - Despawn Persistent Area Auras (100 yards)"] = {
137182,
},
["Sonniger Himmels"] = {
137183,
},
["Strenges Auge"] = {
137185,
},
["Gebündelter Blitz"] = {
137194,
137389,
137399,
137422,
137423,
137425,
137429,
137437,
139203,
139206,
139209,
139210,
139233,
193611,
193617,
201297,
201301,
215630,
215631,
215632,
338322,
},
["Mondlotus verstecken"] = {
137195,
},
["Mondlotus einblenden"] = {
137196,
},
["Blutfalken der Sonnenhäscher beschwören"] = {
137197,
},
["Gesegneter Loageist"] = {
137200,
137201,
137202,
137203,
137287,
},
["Blessed Time Out Visual"] = {
137204,
},
["Feuer und Schwefel"] = {
137209,
196408,
348519,
348528,
348532,
348539,
351808,
351810,
351811,
351824,
351833,
},
["Statue zusammensetzen"] = {
137217,
},
["Fliegenden Pterodaktylus reiten"] = {
137218,
},
["Geschmolzene Überladung"] = {
137221,
},
["Floor Teleport Dummy"] = {
137222,
137234,
},
["Doppelte Teleportkugel beschwören"] = {
137223,
},
["Blitzkugel Transformation"] = {
137224,
},
["Den Kopf tragen"] = {
137225,
},
["Summon Downward Transport Stalker"] = {
137235,
},
["Saurierform"] = {
137237,
138771,
},
["Summon Upward Transport Stalker"] = {
137239,
},
["Gesprungener Panzer"] = {
137240,
},
["Wand rammen"] = {
137241,
137242,
137243,
137244,
},
["Create Zandalari Pursuer"] = {
137245,
},
["Clearcasting Trigger"] = {
137248,
},
["Spirit Mask"] = {
137251,
138860,
},
["Aufgeladenes Moganit"] = {
137257,
},
["Force Passengers Back to Thunderwing"] = {
137258,
},
["Aufgeladenes Moganit fallenlassen"] = {
137259,
},
["Moganitessenz"] = {
137262,
},
["Give Player Jump on Me Button"] = {
137264,
},
["Periodic Button Tech Applicator"] = {
137265,
},
["Jump to Ship"] = {
137266,
},
["Stimme des Donnerkönigs"] = {
137270,
},
["Schattenhafte Verwandlung"] = {
137271,
137284,
},
["Create Zandalari Pursuers Wave 2"] = {
137272,
},
["Create Zandalari Pursuers Wave 3"] = {
137273,
},
["Schatzkammer des Donnerkönigs"] = {
137275,
},
["Sarcophagus Effect Dummy"] = {
137278,
},
["General Trigger 5 to Current Target"] = {
137279,
},
["Lebendig begraben!"] = {
137280,
},
["Zauberauswahl"] = {
137281,
274318,
},
["Mal von Taoshi"] = {
137282,
},
["Segen des Terrorhorns"] = {
137291,
},
["Segen der Hydra"] = {
137292,
},
["Segen des Falken"] = {
137293,
},
["Kopfschmerz"] = {
137294,
1251620,
1251622,
1251623,
},
["Trigger Guardian Tak'u Event"] = {
137295,
},
["Meisterstärkungszauber"] = {
137296,
},
["Taktische Manabombe absetzen"] = {
137297,
137487,
137489,
},
["See Tactical Mana Bomb Placement - Boat Locations"] = {
137298,
137515,
},
["Letztes Opfer"] = {
137299,
137345,
299890,
304729,
306800,
318234,
322352,
},
["Segensgabe"] = {
137303,
},
["Golem Event - Fire Beam"] = {
137304,
},
["Golem Event - Earth Beam"] = {
137305,
},
["Golem Event - Water Beam"] = {
137306,
},
["Golem Event - Wind Beam"] = {
137307,
},
["Tag abbrechen"] = {
137308,
},
["Infiltration des Sturmgepeitschten Hafens"] = {
137309,
140639,
140683,
},
["Create Zandalari Pursuer Boss"] = {
137310,
},
["Ambush Override Aura"] = {
137312,
},
["Ping Boss For Dismount"] = {
137316,
},
["Arkankraftschild - gelb"] = {
137317,
},
["Nebelwirker"] = {
137319,
198920,
223241,
226727,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Passagiere skalieren"] = {
137324,
137325,
},
["Saurok Despawn Trigger"] = {
137327,
},
["Geisterbarriere"] = {
137329,
273040,
},
["Alptraumbestie"] = {
137332,
137341,
137375,
},
["Mogukriegergeist beschwören"] = {
137333,
137386,
},
["Zorn von Kros"] = {
137334,
},
["Saurok Death Trigger"] = {
137335,
},
["Taktische Manabombe: Explosion"] = {
137337,
137486,
137488,
},
["Gewitter - Test"] = {
137343,
},
["Zorn der Loa"] = {
137344,
137347,
1289870,
1289874,
},
["Brennende Allianzschiffe"] = {
137346,
},
["Remove Tak'u's Aura"] = {
137348,
},
["Remove Tak'u's Wind Buff"] = {
137349,
},
["Schattenhafter Loageist"] = {
137350,
137351,
137352,
137353,
137395,
137520,
},
["Remove Tak'u's Fire Buff"] = {
137355,
},
["Remove Tak'u's Earth Buff"] = {
137356,
},
["Remove Tak'u's Water Buff"] = {
137357,
},
["Cosmetic - Turn Invisible"] = {
137358,
},
["Markierte Seele"] = {
137359,
450629,
},
["Verderbte Heilung"] = {
137360,
},
["Pickup Items"] = {
137373,
},
["Gebündelten Blitz explodieren"] = {
137374,
139211,
},
["Lightning Field Trigger"] = {
137377,
},
["Face Breath Point"] = {
137379,
},
["Lauererstatus"] = {
137380,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["Combobrecher"] = {
137384,
262107,
},
["Lauerer erschaffen"] = {
137387,
},
["Schattengabe"] = {
137390,
137407,
},
["Lauerer wecken"] = {
137394,
},
["Lauerer verdunkeln"] = {
137396,
},
["Geisterrache"] = {
137397,
137400,
137402,
},
["Shadowed Time Out Visual"] = {
137398,
},
["Licht des Tages"] = {
137401,
137403,
137432,
137493,
137494,
138801,
138803,
138804,
138822,
138823,
},
["Tränen der Sonne"] = {
137404,
137405,
138744,
138745,
138746,
},
["Lauerer aufdecken"] = {
137406,
140128,
},
["Flammenfächer"] = {
137408,
137409,
},
["Sengendes Strahlen"] = {
137410,
137411,
137474,
137475,
139412,
155277,
155382,
155484,
},
["Flammen der Leidenschaft"] = {
137412,
137414,
137415,
137416,
137417,
},
["Eiskomet"] = {
137418,
137419,
137420,
137495,
137722,
137723,
137739,
138795,
138797,
138798,
138799,
140855,
150703,
150704,
170032,
231413,
231414,
231419,
},
["Geschmolzenes Eis"] = {
137421,
},
["Shadowy Suicide - Visual Only"] = {
137426,
},
["Guardian Tak'u 0% Energy"] = {
137430,
},
["Guardian Tak'u - Regen Energy"] = {
137431,
},
["Horridon kontrollieren"] = {
137433,
137442,
137443,
137444,
},
["Suen zuwenden"] = {
137436,
137724,
},
["Eisige Schatten"] = {
137439,
137440,
137725,
469072,
},
["Sprengstoff abgeliefert"] = {
137441,
},
["Kugel der Kontrolle beschwören"] = {
137445,
137447,
137448,
137449,
},
["Follow Slowing Aura"] = {
137450,
},
["Reverse Cast Follow Slowing Aura"] = {
137451,
},
["Golem Re-Animate Dust Explosion"] = {
137453,
},
["Advance to Step 3"] = {
137454,
},
["Durchdringendes Gebrüll"] = {
137457,
138766,
260344,
393832,
458092,
1281531,
},
["Terrorgebrüll"] = {
137458,
},
["Feuer der Schlange"] = {
137463,
137578,
},
["Zorn des Terrorhorns"] = {
137464,
137518,
},
["Wellen der Hydra"] = {
137465,
},
["Windstoß des Falken"] = {
137466,
137537,
137539,
},
["See Tactical Mana Bomb Placement - Crate Locations"] = {
137467,
137513,
},
["See Tactical Mana Bomb Placement - Construct Locations"] = {
137468,
137514,
},
["Wall Explosion Scene Phase"] = {
137469,
},
["Event Dummy Controller"] = {
137470,
},
["Karussellfahrtjubel"] = {
137471,
},
["Zündschnur zünden"] = {
137472,
288201,
},
["Bombe explodieren"] = {
137473,
},
["Donnernde Anregung"] = {
137476,
137477,
},
["Stand Variation 0 Loop"] = {
137478,
},
["Blitzspalt"] = {
137479,
137480,
137484,
137485,
139464,
139467,
139468,
140031,
},
["Wall Explosion Scene"] = {
137490,
},
["Nukleares Inferno"] = {
137491,
137492,
137524,
},
["Hail of Arrows Targetting"] = {
137496,
},
["Nach Futter schreien"] = {
137500,
},
["Konstrukt bauen"] = {
137503,
},
["Kragenangriff"] = {
137505,
254970,
},
["Geisterfeuerstrahl"] = {
137508,
137511,
139895,
254971,
254979,
255007,
255008,
265455,
265456,
267305,
},
["Unterbrochene Kette"] = {
137522,
},
["Brennende Hordenschiffe"] = {
137523,
},
["Wall Explosion"] = {
137525,
},
["Bebrüten"] = {
137526,
212231,
},
["Junge füttern"] = {
137528,
},
["Gebündelten Blitz leiten"] = {
137530,
},
["Gezeitenkraft"] = {
137531,
137715,
137716,
137717,
137718,
138688,
138689,
140863,
220628,
220636,
220638,
246729,
277044,
277045,
},
["Dämmerung"] = {
137532,
137535,
236556,
259349,
},
["Funken der Macht beschwören"] = {
137538,
},
["Tornadoanfang"] = {
137540,
},
["Geladener Blitz"] = {
137542,
162257,
162261,
162263,
220569,
220581,
220597,
259744,
266056,
288128,
288129,
303607,
368294,
1237033,
},
["Charged Bolt Periodic"] = {
137543,
},
["Aufgeladenes Metall beschwören"] = {
137544,
},
["Aufgeladenes Metall werfen"] = {
137545,
},
["Blitzbarriere"] = {
137546,
140851,
1216787,
},
["Aufgeladenes Metall werfen, Zielerfassung"] = {
137547,
},
["Wall Exploded: Scenario Credit"] = {
137548,
},
["Kristallpanzer"] = {
137552,
137633,
137648,
139184,
398391,
},
["Oondasta Bonus"] = {
137554,
},
["Overwhelming Power Visual Effect"] = {
137557,
},
["Seherkristalle laden"] = {
137564,
231646,
},
["Roter Panda"] = {
137568,
},
["Intro Scene Completion"] = {
137571,
},
["Unterbrechen"] = {
137574,
183752,
183781,
189435,
195439,
218903,
267257,
291253,
421241,
433133,
1295390,
1295600,
},
["Heal"] = {
137577,
149230,
149231,
149232,
149548,
235092,
},
["Leitungsstufe"] = {
137581,
137606,
137607,
137611,
139271,
139272,
139273,
},
["DEBUG - Evaluate Modifier Tree"] = {
137583,
},
["Lastenträger"] = {
137589,
},
["Tempus Repit"] = {
137590,
},
["Haste Trigger"] = {
137592,
},
["Fortitude Trigger"] = {
137594,
},
["Lightning Strike Charges Trigger"] = {
137595,
},
["Kapazität"] = {
137596,
266511,
306873,
1270724,
},
["Schutz des Donnerkönigs"] = {
137598,
},
["Donnerschmiede kanalisieren"] = {
137599,
},
["Combat Dummy Count Down"] = {
137600,
},
["Controller Aura"] = {
137601,
},
["Elektrisiertes Wasser"] = {
137605,
137608,
137609,
137610,
138006,
141086,
141087,
141088,
141089,
141090,
141091,
141092,
141093,
292964,
303471,
362970,
398760,
1215071,
1215089,
1215124,
1215137,
},
["Trügerischer Boden"] = {
137614,
137629,
},
["Legionsinvasion POI 1"] = {
137615,
208133,
},
["Ritualistenverwandlung"] = {
137618,
137898,
137899,
137900,
137902,
137903,
137904,
137906,
137944,
137945,
137946,
137947,
137948,
137949,
137951,
137952,
137953,
137954,
137955,
137956,
137957,
137958,
137959,
137960,
},
["Deaktivieren"] = {
137622,
163144,
163163,
163346,
171796,
185904,
201919,
203297,
203543,
206722,
235820,
240933,
243086,
244026,
244027,
244028,
251684,
285353,
291076,
292785,
298538,
298555,
298557,
311403,
311672,
314180,
322744,
330428,
330429,
330433,
332145,
332183,
334072,
345358,
345360,
345362,
362310,
374872,
407415,
432242,
439889,
440034,
447203,
1230535,
1247229,
1249674,
1277830,
1286388,
1288117,
1291481,
},
["Trigger Guardian Tak'u Event - Instruction"] = {
137624,
},
["Lightning Empowerment Cast"] = {
137625,
},
["Trigger Guardian Tak'u Event - Instruction - Stop"] = {
137628,
},
["Trigger Guardian Tak'u Event - Reset Scout"] = {
137630,
},
["Lightning Empowerment Impact"] = {
137631,
},
["Überladung!"] = {
137632,
140973,
140974,
277473,
277474,
460582,
474419,
474430,
474432,
1300222,
},
["Sewer Entrance/Exit Visual"] = {
137634,
},
["Zur Zitadelel des Donnerkönigs reisen"] = {
137635,
},
["Zu Kanalisationseingang reisen"] = {
137636,
},
["Sturm, Erde und Feuer"] = {
137639,
138080,
138081,
138083,
138104,
138121,
138123,
138130,
178452,
178453,
196860,
229852,
229860,
229861,
229862,
231627,
411102,
},
["Verdunkelte Seele"] = {
137650,
201862,
},
["Speer zurückbringen"] = {
137651,
137712,
137713,
137714,
},
["Eingestochener Speer"] = {
137658,
},
["Holzsplitter"] = {
137665,
137667,
},
["Speerwerfen"] = {
137673,
},
["Durumu Eye Spawn"] = {
137674,
139077,
},
["[TEST] Burst of Speed"] = {
137681,
137682,
},
["Launch Spear Targeting"] = {
137684,
},
["Fähigkeitssteuerung"] = {
137719,
},
["Trigger Lu'lin"] = {
137720,
},
["Trigger Suen"] = {
137721,
},
["Cancel Submerge"] = {
137726,
},
["Kill Credit: Scout Captain Elsia"] = {
137728,
},
["Axtschlag"] = {
137732,
159137,
},
["Frostiges Sputum"] = {
137733,
137734,
},
["Licht des Tages (Steuerung)"] = {
137738,
},
["Kill Credit: Scout Captain Daelin"] = {
137741,
},
["Arkanes Sputum"] = {
137742,
137743,
},
["Verzehrende Magie"] = {
137746,
},
["Elixier des Jademondes"] = {
137755,
},
["Heimgesuchte Stahlbeinschützer"] = {
137766,
},
["Heimgesuchte Stahlkopfbedeckung"] = {
137767,
},
["Heimgesuchte Stahltreter"] = {
137768,
},
["Heimgesuchter Stahlgroßhelm"] = {
137769,
},
["Heimgesuchte Stahlkriegsstiefel"] = {
137770,
},
["Heimgesuchter Stahlkopfschutz"] = {
137771,
},
["Hergestellte Schuppenstulpen des schrecklichen Gladiators"] = {
137772,
},
["Hergestellter Schuppenhelm des schrecklichen Gladiators"] = {
137773,
},
["Hergestellte Schuppenbeinschützer des schrecklichen Gladiators"] = {
137774,
},
["Hergestellte Schuppenschultern des schrecklichen Gladiators"] = {
137775,
},
["Hergestellter Grausamkeitsschnallengürtel des schrecklichen Gladiators"] = {
137776,
},
["Hergestellter Meditationsschnallengürtel des schrecklichen Gladiators"] = {
137777,
},
["Hergestellte Eiferschienbeinschützer des schrecklichen Gladiators"] = {
137778,
},
["Hergestellte Meditationsschienbeinschützer des schrecklichen Gladiators"] = {
137779,
},
["Hergestellte Schlagkraftarmschienen des schrecklichen Gladiators"] = {
137780,
},
["Hergestellte Meditationsarmschienen des schrecklichen Gladiators"] = {
137781,
},
["Hergestellter Zierratbrustschutz des schrecklichen Gladiators"] = {
137782,
},
["Hergestellte Zierrathandschuhe des schrecklichen Gladiators"] = {
137783,
},
["Hergestellte Zierratkopfbedeckung des schrecklichen Gladiators"] = {
137784,
},
["Hergestellte Zierratbeinplatten des schrecklichen Gladiators"] = {
137785,
},
["Hergestellte Zierratschiftung des schrecklichen Gladiators"] = {
137786,
},
["Hergestellter Präzisionsgurt des schrecklichen Gladiators"] = {
137787,
},
["Hergestellter Schlagkraftgurt des schrecklichen Gladiators"] = {
137788,
},
["Hergestellte Grausamkeitskriegsstiefel des schrecklichen Gladiators"] = {
137789,
},
["Hergestellte Eiferkriegsstiefel des schrecklichen Gladiators"] = {
137790,
},
["Hergestellte Kompetenzarmplatten des schrecklichen Gladiators"] = {
137791,
},
["Hergestellte Eiferarmplatten des schrecklichen Gladiators"] = {
137792,
},
["Hergestellter Plattenbrustharnisch des schrecklichen Gladiators"] = {
137793,
},
["Hergestellte Plattenstulpen des schrecklichen Gladiators"] = {
137794,
},
["Hergestellter Plattenhelm des schrecklichen Gladiators"] = {
137795,
},
["Hergestellte Plattenbeinschützer des schrecklichen Gladiators"] = {
137796,
},
["Hergestellte Plattenschultern des schrecklichen Gladiators"] = {
137797,
},
["Hergestellte Drachenlederhandschuhe des schrecklichen Gladiators"] = {
137809,
},
["Hergestellter Drachenlederhelm des schrecklichen Gladiators"] = {
137810,
},
["Hergestellte Drachenlederbeinschützer des schrecklichen Gladiators"] = {
137811,
},
["Hergestellte Drachenlederroben des schrecklichen Gladiators"] = {
137812,
},
["Hergestellte Drachenlederschiftung des schrecklichen Gladiators"] = {
137813,
},
["Hergestellter Meditationsgürtel des schrecklichen Gladiators"] = {
137814,
},
["Hergestellte Meditationslederfußschützer des schrecklichen Gladiators"] = {
137815,
},
["Hergestellte Meditationsbindungen des schrecklichen Gladiators"] = {
137816,
},
["Hergestellte Kodobalghandschuhe des schrecklichen Gladiators"] = {
137817,
},
["Hergestellter Kodobalghelm des schrecklichen Gladiators"] = {
137818,
},
["Hergestellte Kodobalgbeinschützer des schrecklichen Gladiators"] = {
137819,
},
["Hergestellte Kodobalgroben des schrecklichen Gladiators"] = {
137820,
},
["Hergestellte Kodobalgschiftung des schrecklichen Gladiators"] = {
137821,
},
["Hergestellter Grausamkeitsgürtel des schrecklichen Gladiators"] = {
137822,
},
["Hergestellte Eiferlederfußschützer des schrecklichen Gladiators"] = {
137823,
},
["Hergestellte Schlagkraftbindungen des schrecklichen Gladiators"] = {
137824,
},
["Hergestellte Wyrmbalghandschuhe des schrecklichen Gladiators"] = {
137825,
},
["Hergestellter Wyrmbalghelm des schrecklichen Gladiators"] = {
137826,
},
["Hergestellte Wyrmbalgbeinschützer des schrecklichen Gladiators"] = {
137827,
},
["Hergestellte Wyrmbalgroben des schrecklichen Gladiators"] = {
137828,
},
["Hergestellte Wyrmbalgschiftung des schrecklichen Gladiators"] = {
137829,
},
["Hergestellter Grausamkeitsgürtelbund des schrecklichen Gladiators"] = {
137830,
},
["Hergestellte Eiferstiefel des schrecklichen Gladiators"] = {
137831,
},
["Hergestellte Präzisionsarmwickel des schrecklichen Gladiators"] = {
137832,
},
["Hergestellte Eisenhauthandschuhe des schrecklichen Gladiators"] = {
137833,
},
["Hergestellter Eisenhauthelm des schrecklichen Gladiators"] = {
137834,
},
["Hergestellte Eisenhautbeinschützer des schrecklichen Gladiators"] = {
137835,
},
["Hergestellte Eisenhautschiftung des schrecklichen Gladiators"] = {
137836,
},
["Hergestellte Eisenhauttunika des schrecklichen Gladiators"] = {
137837,
},
["Hergestellte Kupferhauthandschuhe des schrecklichen Gladiators"] = {
137838,
},
["Hergestellter Kupferhauthelm des schrecklichen Gladiators"] = {
137839,
},
["Hergestellte Kupferhautbeinschützer des schrecklichen Gladiators"] = {
137840,
},
["Hergestellte Kupferhautschiftung des schrecklichen Gladiators"] = {
137841,
},
["Hergestellte Kupferhauttunika des schrecklichen Gladiators"] = {
137842,
},
["Hergestellter Präzisionsgürtelbund des schrecklichen Gladiators"] = {
137843,
},
["Hergestellte Grausamkeitsstiefel des schrecklichen Gladiators"] = {
137844,
},
["Hergestellte Eiferarmwickel des schrecklichen Gladiators"] = {
137845,
},
["Hergestellte Ledertunika des schrecklichen Gladiators"] = {
137846,
},
["Hergestellte Lederhandschuhe des schrecklichen Gladiators"] = {
137847,
},
["Hergestellter Lederhelm des schrecklichen Gladiators"] = {
137848,
},
["Hergestellte Lederbeinschützer des schrecklichen Gladiators"] = {
137849,
},
["Hergestellte Lederschiftung des schrecklichen Gladiators"] = {
137850,
},
["Hergestellter Grausamkeitskettengürtel des schrecklichen Gladiators"] = {
137851,
},
["Hergestellter Präzisionskettengürtel des schrecklichen Gladiators"] = {
137852,
},
["Hergestellte Grausamkeitssabatons des schrecklichen Gladiators"] = {
137853,
},
["Rachsüchtiger Geist"] = {
138043,
139003,
245383,
250501,
255482,
},
["Hergestellte Eifersabatons des schrecklichen Gladiators"] = {
137854,
},
["Hergestellte Eiferhandgelenksschützer des schrecklichen Gladiators"] = {
137855,
},
["Hergestellte Präzisionshandgelenksschützer des schrecklichen Gladiators"] = {
137856,
},
["Hergestellte Kettenrüstung des schrecklichen Gladiators"] = {
137857,
},
["Hergestellte Kettenstulpen des schrecklichen Gladiators"] = {
137858,
},
["Hergestellter Kettenhelm des schrecklichen Gladiators"] = {
137859,
},
["Hergestellte Kettengamaschen des schrecklichen Gladiators"] = {
137860,
},
["Hergestellte Kettenschiftung des schrecklichen Gladiators"] = {
137861,
},
["Hergestellter Meditationstaillenschutz des schrecklichen Gladiators"] = {
137862,
},
["Hergestellte Eiferpanzerfußschützer des schrecklichen Gladiators"] = {
137863,
},
["Hergestellte Meditationspanzerfußschützer des schrecklichen Gladiators"] = {
137864,
},
["Hergestellte Schlagkraftarmbinden des schrecklichen Gladiators"] = {
137865,
},
["Hergestellte Meditationsarmbinden des schrecklichen Gladiators"] = {
137866,
},
["Hergestellte Ringpanzerrüstung des schrecklichen Gladiators"] = {
137867,
},
["Hergestellte Ringpanzerstulpen des schrecklichen Gladiators"] = {
137868,
},
["Hergestellter Ringpanzerhelm des schrecklichen Gladiators"] = {
137869,
},
["Hergestellte Ringpanzergamaschen des schrecklichen Gladiators"] = {
137870,
},
["Hergestellte Ringpanzerschiftung des schrecklichen Gladiators"] = {
137871,
},
["Hergestellte gekettelte Rüstung des schrecklichen Gladiators"] = {
137872,
},
["Hergestellte gekettelte Stulpen des schrecklichen Gladiators"] = {
137873,
},
["Hergestellter gekettelter Helm des schrecklichen Gladiators"] = {
137874,
},
["Hergestellte gekettelte Gamaschen des schrecklichen Gladiators"] = {
137875,
},
["Hergestellte gekettelte Schiftung des schrecklichen Gladiators"] = {
137876,
},
["Hergestellter Grausamkeitstaillenschutz des schrecklichen Gladiators"] = {
137877,
},
["Hergestellte Panzerrüstung des schrecklichen Gladiators"] = {
137878,
},
["Hergestellte Panzerstulpen des schrecklichen Gladiators"] = {
137879,
},
["Hergestellter Panzerhelm des schrecklichen Gladiators"] = {
137880,
},
["Hergestellte Panzergamaschen des schrecklichen Gladiators"] = {
137881,
},
["Hergestellte Panzerschiftung des schrecklichen Gladiators"] = {
137882,
},
["Essenz der Stürme herbeirufen"] = {
137883,
},
["Blitzelementar beschwören"] = {
137885,
145000,
191716,
391410,
},
["Blood Beam Cosmetic"] = {
137886,
},
["Complete Quest"] = {
137887,
161822,
161870,
162463,
165885,
165887,
165888,
167134,
},
["Jeremys Testgeschoss"] = {
137888,
},
["Force Cast Threat"] = {
137890,
},
["Übles Schicksal"] = {
137891,
137893,
137943,
137950,
137962,
137963,
137964,
137965,
137967,
137972,
137975,
137986,
},
["Blitzdiffusion"] = {
137905,
},
["Hergestelltes Grausamkeitscape des schrecklichen Gladiators"] = {
137907,
},
["Hergestelltes Schlagkraftcape des schrecklichen Gladiators"] = {
137908,
},
["Hergestellte Grausamkeitskordel des schrecklichen Gladiators"] = {
137909,
},
["Hergestellte Präzisionskordel des schrecklichen Gladiators"] = {
137910,
},
["Hergestellte Meditationskordel des schrecklichen Gladiators"] = {
137911,
},
["Hergestellte Grausamkeitstreter des schrecklichen Gladiators"] = {
137912,
},
["Hergestellte Eifertreter des schrecklichen Gladiators"] = {
137913,
},
["Hergestellte Meditationstreter des schrecklichen Gladiators"] = {
137914,
},
["Hergestellte Präzisionsmanschetten des schrecklichen Gladiators"] = {
137915,
},
["Hergestellte Schlagkraftmanschetten des schrecklichen Gladiators"] = {
137916,
},
["Hergestellte Meditationsmanschetten des schrecklichen Gladiators"] = {
137917,
},
["Hergestelltes Grausamkeitstuch des schrecklichen Gladiators"] = {
137918,
},
["Hergestelltes Schlagkrafttuch des schrecklichen Gladiators"] = {
137919,
},
["Hergestelltes Meditationstuch des schrecklichen Gladiators"] = {
137920,
},
["Hergestellte seidene Handschützer des schrecklichen Gladiators"] = {
137921,
},
["Hergestellte seidene Gugel des schrecklichen Gladiators"] = {
137922,
},
["Hergestellte seidene Beinkleider des schrecklichen Gladiators"] = {
137923,
},
["Hergestellte seidene Robe des schrecklichen Gladiators"] = {
137924,
},
["Hergestellte seidene Amicia des schrecklichen Gladiators"] = {
137925,
},
["Hergestellte Mondstoffhandschuhe des schrecklichen Gladiators"] = {
137926,
},
["Hergestellter Mondstoffhelm des schrecklichen Gladiators"] = {
137927,
},
["Hergestellte Mondstoffgamaschen des schrecklichen Gladiators"] = {
137928,
},
["Hergestellte Mondstoffrobe des schrecklichen Gladiators"] = {
137929,
},
["Hergestellte Mondstoffmantelung des schrecklichen Gladiators"] = {
137930,
},
["Hergestellte Satinhandschuhe des schrecklichen Gladiators"] = {
137931,
},
["Hergestellte Satinkapuze des schrecklichen Gladiators"] = {
137932,
},
["Hergestellte Satingamaschen des schrecklichen Gladiators"] = {
137933,
},
["Hergestellte Satinrobe des schrecklichen Gladiators"] = {
137934,
},
["Hergestellte Satinmantelung des schrecklichen Gladiators"] = {
137935,
},
["Hergestellter Eiferumhang des schrecklichen Gladiators"] = {
137936,
},
["Hergestellter Schlagkraftumhang des schrecklichen Gladiators"] = {
137937,
},
["Hergestellte teufelsgewebte Handschützer des schrecklichen Gladiators"] = {
137938,
},
["Hergestellte teufelsgewebte Gugel des schrecklichen Gladiators"] = {
137939,
},
["Hergestellte teufelsgewebte Beinkleider des schrecklichen Gladiators"] = {
137940,
},
["Hergestellte teufelsgewebte Gewandung des schrecklichen Gladiators"] = {
137941,
},
["Hergestellte teufelsgewebte Amicia des schrecklichen Gladiators"] = {
137942,
},
["Bloody Explosion (REALLY HUGE)"] = {
137968,
},
["Cosmetic - Health Equalize"] = {
137970,
},
["Verbergender Nebel"] = {
137973,
288812,
336556,
},
["Lebendiger Sandling"] = {
137977,
},
["Netherblut"] = {
137981,
},
["Electrically Charged Creature Counter Hidden Spell"] = {
137982,
},
["Electrically Charged Hidden Periodic Trigger Buff"] = {
137983,
},
["Donner rufen"] = {
137984,
137997,
260068,
},
["Statische Elektrizität"] = {
137985,
212190,
258886,
258888,
381965,
},
["Trigger Ritual Lightning"] = {
137992,
137993,
},
["Langer Ritualblitz"] = {
137994,
},
["Kurzer Ritualblitz"] = {
137995,
},
["Feuerballfalle"] = {
138001,
},
["Fluidität"] = {
138002,
},
["Magie neutralisieren"] = {
138004,
176476,
1256009,
1256026,
1269637,
1277795,
1277796,
1294516,
1294519,
1294630,
1294631,
},
["Falle bannen"] = {
138005,
},
["Lightning Empowerment"] = {
138016,
},
["Golem zurücksetzen"] = {
138020,
},
["Teleport: Insel des Donners"] = {
138021,
138023,
},
["Portaleffekt: Insel des Donners"] = {
138022,
138024,
},
["Bosskampf starten"] = {
138031,
},
["Kristallverteidigungsraster"] = {
138034,
},
["Skarabäenschwarm"] = {
138036,
138061,
313746,
366302,
366303,
},
["Schreckliche Fratze"] = {
138040,
140480,
216881,
216882,
216884,
228555,
264407,
408817,
410294,
},
["Meteorschauer"] = {
138042,
138045,
138107,
139248,
165864,
214553,
214560,
214561,
214564,
214565,
284408,
1264126,
1264128,
1264129,
1264130,
1288400,
1291767,
1291769,
1291770,
1291771,
},
["Skarabäusbrosche"] = {
138046,
},
["Stammesmaske"] = {
138047,
},
["Sternenkarte"] = {
138048,
169468,
177938,
220936,
},
["Geisterhafter Glücksbringer"] = {
138049,
},
["Donnerndes Siegel"] = {
138050,
},
["Zandalari Rare Aura Multicaster"] = {
138051,
},
["Ritual ausführen"] = {
138054,
321072,
321075,
321087,
423935,
423936,
423937,
1289911,
1289912,
},
["Blauschattig"] = {
138059,
},
["Rotschattig"] = {
138065,
},
["Szenarioquest: Angriff auf Zeb'tula"] = {
138068,
},
["Gelbschattig"] = {
138069,
},
["Verstärker"] = {
138070,
},
["Grünschattig"] = {
138071,
},
["Kristallsiphon"] = {
138072,
},
["Mantel des Donnerkönigs"] = {
138073,
138079,
},
["Crystal Siphon - Award Item"] = {
138075,
},
["Aktives Feld"] = {
138076,
},
["Mikrowache der Sonnenhäscher"] = {
138082,
},
["Wadenbeißer der Zandalari"] = {
138087,
},
["Cosmetic - Lightning Pillar Beam"] = {
138090,
},
["Cosmetic - Lightning Pillar Spark"] = {
138091,
138152,
138153,
},
["Runenzähler"] = {
138093,
},
["Runenzähler absteigend"] = {
138094,
},
["Speersalve"] = {
138095,
138096,
138098,
154567,
154584,
154648,
},
["Belagerungsballiste"] = {
138100,
321564,
321565,
325477,
325529,
325558,
325574,
326190,
326224,
326230,
327790,
345237,
345238,
345239,
345242,
345243,
345244,
},
["Saurok beschwören"] = {
138101,
138115,
},
["Golem beschwören"] = {
138103,
288175,
},
["Ballista Fire - Scene"] = {
138105,
139305,
139393,
139394,
},
["Hundert Speere"] = {
138108,
},
["Zauberformel von Haqin"] = {
138110,
},
["Statuenanrufung"] = {
138112,
139039,
},
["Moonbeam State World"] = {
138114,
},
["Blood Orb Visual"] = {
138116,
},
["Belagerungsbarriere"] = {
138117,
},
["Transfusion"] = {
138118,
138378,
138399,
138908,
138909,
255575,
255577,
255835,
255836,
256958,
260665,
260666,
260667,
260668,
274795,
274797,
274806,
288977,
1265574,
1265577,
1280386,
},
["Cosmetic - Blood Beam"] = {
138119,
},
["General Trigger 7 to Aethas"] = {
138124,
},
["Force General Trigger 7 to Aethas"] = {
138125,
},
["Item - Warrior T15 DPS 4P Bonus"] = {
138126,
},
["Abandon \"Life Blood\" Clean-Up"] = {
138128,
},
["Item - Warlock T15 DPS 2P Bonus"] = {
138129,
},
["Blitzspalt leiten"] = {
138133,
},
["Item - Warlock T15 DPS 4P Bonus"] = {
138134,
},
["Item - Shaman T15 Enhancement 2P Bonus"] = {
138136,
},
["Dunkler Himmel"] = {
138137,
},
["Brutaler Schlag"] = {
138138,
176947,
176968,
176989,
176995,
177033,
258135,
258172,
275358,
309882,
315932,
424621,
},
["Item - Shaman T15 Enhancement 4P Bonus"] = {
138141,
},
["Segen des Animus"] = {
138143,
138147,
},
["Item - Shaman T15 Elemental 4P Bonus"] = {
138144,
},
["Item - Shaman T15 Elemental 2P Bonus"] = {
138145,
},
["Item - Rogue T15 2P Bonus"] = {
138148,
},
["Mogugeist beschwören"] = {
138149,
},
["Item - Rogue T15 4P Bonus"] = {
138150,
},
["Elektrische Raserei"] = {
138154,
},
["Item - Priest T15 Shadow 2P Bonus"] = {
138156,
},
["Item - Priest T15 Shadow 4P Bonus"] = {
138158,
},
["Item - Paladin T15 Retribution 2P Bonus"] = {
138159,
},
["Zandalari Boat Decorations"] = {
138160,
},
["Sohn des Animus"] = {
138161,
},
["Item - Paladin T15 Retribution 4P Bonus"] = {
138164,
},
["Glibberpfütze"] = {
138171,
138173,
},
["Donnerfalle"] = {
138172,
138178,
138179,
},
["Item - Monk T15 Windwalker 2P Bonus"] = {
138177,
},
["Sternbild des Kranichs"] = {
138180,
},
["Tiergott auswählen"] = {
138182,
},
["Geist kanalisieren kosmetisch"] = {
138183,
},
["Unbenutzbar"] = {
138185,
138942,
140561,
181033,
249823,
253280,
253281,
336705,
},
["Kranichgeist herbeirufen"] = {
138186,
138189,
138207,
},
["Jump Up To Jump To Nest"] = {
138188,
},
["Blitzwirbelwind"] = {
138190,
138191,
138198,
},
["Lightning Storm Visual"] = {
138192,
138193,
138194,
},
["Item - Death Knight T15 Blood 2P Bonus"] = {
138195,
},
["Item - Death Knight T15 Blood 4P Bonus"] = {
138197,
},
["Stern 1"] = {
138199,
138200,
},
["Lei Shens Geschenk"] = {
138201,
},
["Stern 2"] = {
138202,
138203,
},
["Stern 7"] = {
138204,
138205,
},
["Sternenstaubstrahl"] = {
138206,
},
["Beutel eines Überlebenden"] = {
138208,
138213,
138215,
138243,
},
["Futter werfen"] = {
138209,
396203,
},
["Item - Druid T15 Guardian 2P Bonus"] = {
138216,
},
["Verbesserte Regeneration"] = {
138217,
},
["Stern 3"] = {
138218,
138219,
},
["Stern 4"] = {
138220,
138221,
},
["Item - Druid T15 Guardian 4P Bonus"] = {
138222,
},
["Stern 5"] = {
138223,
138224,
},
["Tiefe Wut"] = {
138225,
},
["Stern 6"] = {
138226,
138227,
},
["Cancel Phase"] = {
138230,
254354,
},
["Item - Monk T15 Brewmaster 2P Bonus"] = {
138231,
},
["Staffelung"] = {
138233,
},
["Elektrischer Puls"] = {
138235,
138239,
},
["Item - Monk T15 Brewmaster 4P Bonus"] = {
138236,
},
["Item - Paladin T15 Protection 2P Bonus"] = {
138238,
},
["Prunkschild"] = {
138242,
},
["Item - Paladin T15 Protection 4P Bonus"] = {
138244,
},
["Chi-Ji despawnen"] = {
138245,
},
["Lightning Charge - Award Item"] = {
138247,
},
["Despawn Niuzao"] = {
138251,
},
["Despawn Xuen"] = {
138252,
},
["Despawn Yu'lon"] = {
138253,
},
["Ochsengeist herbeirufen"] = {
138254,
138256,
138259,
},
["Dummy Aura - Restrict Event"] = {
138255,
},
["Trigger Thunder King Dias"] = {
138258,
},
["Sternbild des Ochsen"] = {
138260,
},
["Sternbild des Tigers"] = {
138261,
},
["Sternbild der Schlange"] = {
138262,
},
["Tigergeist herbeirufen"] = {
138263,
138264,
138265,
138656,
138657,
},
["Schlangengeist herbeirufen"] = {
138266,
138267,
138268,
},
["Elektrische Welle"] = {
138270,
293573,
293577,
293578,
293579,
},
["Kiste mit Konstrukt der Sonnenhäscher"] = {
138278,
},
["Item - Warrior T15 Protection 2P Bonus"] = {
138280,
},
["Item - Warrior T15 Protection 4P Bonus"] = {
138281,
},
["Cancel Beams"] = {
138283,
},
["Item - Druid T15 Restoration 2P Bonus"] = {
138284,
},
["Geisterhaftes Stachelschweinchen"] = {
138285,
},
["Item - Druid T15 Restoration 4P Bonus"] = {
138286,
},
["Verkümmertes Terrorhorn"] = {
138287,
},
["Instabile Anima"] = {
138288,
138294,
138295,
338730,
338739,
338783,
1236512,
1236513,
1236514,
1236515,
},
["Item - Monk T15 Mistweaver 4P Bonus"] = {
138289,
},
["Item - Monk T15 Mistweaver 2P Bonus"] = {
138290,
},
["Item - Paladin T15 Holy 2P Bonus"] = {
138291,
},
["Item - Paladin T15 Holy 4P Bonus"] = {
138292,
},
["Item - Priest T15 Healer 2P Bonus"] = {
138293,
},
["Animaexplosion"] = {
138296,
140998,
319155,
319156,
340061,
353592,
364194,
368731,
},
["Instabile Vita"] = {
138297,
138308,
138370,
138371,
306202,
306211,
306257,
306273,
306798,
316003,
316005,
},
["Seelenstärke des Ochsen"] = {
138298,
138300,
},
["Item - Priest T15 Healer 4P Bonus"] = {
138301,
},
["Goldene Erscheinung"] = {
138302,
},
["Item - Shaman T15 Restoration 2P Bonus"] = {
138303,
},
["Item - Shaman T15 Restoration 4P Bonus"] = {
138305,
},
["Lebenskraft der Schlange"] = {
138306,
},
["Energiesphäre"] = {
138310,
138311,
140674,
327565,
},
["Kranichschwarm"] = {
138314,
138318,
138987,
144470,
144495,
436852,
436855,
436865,
},
["Item - Monk T15 Windwalker 4P Bonus"] = {
138315,
},
["Item - Mage T15 2P Bonus"] = {
138316,
},
["Futterpfütze"] = {
138319,
},
["Material der Schöpfung"] = {
138321,
},
["Anima Visual"] = {
138322,
},
["Animaessenz beschwören"] = {
138323,
},
["Vitaessenz beschwören"] = {
138324,
},
["Anima absorbieren"] = {
138325,
339276,
341147,
},
["Vita absorbieren"] = {
138326,
},
["Anima heranziehen"] = {
138327,
},
["Vita heranziehen"] = {
138328,
306090,
},
["Entfesselte Anima"] = {
138329,
323011,
323060,
327274,
327275,
},
["Entfesselte Vita"] = {
138330,
306115,
},
["Mit Anima erfüllt"] = {
138331,
358188,
},
["Mit Vita erfüllt"] = {
138332,
},
["Mörderischer Schlag"] = {
138333,
},
["Schäumende Anima"] = {
138335,
138336,
},
["Kauterisierendes Aufflammen"] = {
138337,
306877,
},
["Bluthorror beschwören"] = {
138338,
},
["Knisternden Pirscher herbeirufen"] = {
138339,
},
["Knistern"] = {
138340,
192637,
199805,
199807,
199808,
199818,
355577,
355579,
355581,
428609,
428610,
428611,
428612,
1235052,
1235058,
},
["Blutsalve"] = {
138341,
},
["Erweckter Zandalari"] = {
138342,
},
["Item - Death Knight T15 DPS 2P Bonus"] = {
138343,
},
["Die Zandalariprophezeiung"] = {
138344,
},
["Götter und Monster"] = {
138346,
},
["Item - Death Knight T15 DPS 4P Bonus"] = {
138347,
},
["Item - Druid T15 Balance 2P Bonus"] = {
138348,
},
["Statische Wunde"] = {
138349,
138389,
},
["Item - Druid T15 Balance 4P Bonus"] = {
138350,
},
["Anmut der Natur"] = {
138351,
344352,
393958,
393959,
450347,
},
["Item - Druid T15 Feral 2P Bonus"] = {
138352,
},
["Saurok Dead Aura"] = {
138353,
},
["Kein Abkürzen"] = {
138356,
},
["Item - Druid T15 Feral 4P Bonus"] = {
138357,
},
["Jump to Boss Platform"] = {
138359,
},
["Jump to Boss Platform Area Trigger"] = {
138360,
},
["Donnerfalken beschwören"] = {
138363,
},
["Saurok Dead Aura Effect (2)"] = {
138364,
},
["Item - Hunter T15 2P Bonus"] = {
138365,
},
["Blitzpfeil"] = {
138366,
},
["Item - Hunter T15 4P Bonus"] = {
138367,
},
["Moguwaffe rammen"] = {
138368,
},
["Alter Item Test"] = {
138369,
},
["Vitaempfindlichkeit"] = {
138372,
},
["Leblos"] = {
138373,
229606,
},
["Item - Mage T15 4P Bonus"] = {
138376,
},
["Angriff ohne Waffen"] = {
138377,
},
["Sonnenpelzpanda"] = {
138380,
},
["Schneepanda"] = {
138381,
},
["Bergpanda"] = {
138382,
},
["Saurok Dead Aura Mark"] = {
138383,
},
["Animakapazität: 4"] = {
138384,
},
["Animakapazität: 8"] = {
138385,
},
["Animakapazität: 36"] = {
138386,
},
["Animakapazität: 100"] = {
138387,
},
["Verteidigungskristall"] = {
138388,
170920,
170922,
170923,
170924,
181073,
245842,
245844,
},
["Tankbedrohungsmultiplikator"] = {
138390,
},
["Alphamännchen"] = {
138391,
},
["Rote Mantisflügel"] = {
138392,
},
["Blaue Mantisflügel"] = {
138393,
},
["Vertex Color Gray (100%)"] = {
138394,
},
["Ahnenerscheinung"] = {
138395,
},
["Schwer beschädigt"] = {
138400,
138409,
286289,
},
["Durumu Platform Maze -aktest"] = {
138402,
},
["Whole Room Slice Whole Slice -aktest"] = {
138403,
},
["Force Player to Jump to Boss Platform"] = {
138406,
},
["Summon Taoshi Aura"] = {
138407,
},
["Stealth Spawn Spell"] = {
138416,
},
["Gestohlenes Insigne der Shado-Pan"] = {
138417,
},
["Gestohlenes Insigne der Klaxxi"] = {
138418,
},
["Gestohlenes Insigne der Erhabenen"] = {
138419,
},
["Gestohlenes Insigne des Goldenen Lotus"] = {
138420,
},
["Kros' Selbstvertrauen"] = {
138422,
},
["Kobaltblaues Urterrorhorn"] = {
138423,
},
["Goldgelbes Urterrorhorn"] = {
138424,
},
["Schiefergraues Urterrorhorn"] = {
138425,
},
["Jadegrünes Urterrorhorn"] = {
138426,
},
["Berserkerraserei"] = {
138427,
138540,
274472,
},
["Whole Room Slice Whole Slice -aktest B"] = {
138428,
},
["Whole Room Slice Whole Slice -aktest C"] = {
138429,
},
["Uraltes Wissen der Zandalari"] = {
138430,
},
["Alliance Exalted Event - Lightning Beam"] = {
138431,
},
["Flammenkanalisierung"] = {
138432,
151131,
1293448,
1296446,
},
["Rohlingsschlag"] = {
138433,
},
["Mit Köcher"] = {
138441,
},
["Hotfix 138442"] = {
138442,
},
["Blühender Atem"] = {
138443,
146446,
},
["Prügelhagel"] = {
138444,
138445,
450615,
450617,
450620,
451250,
470670,
1309590,
1309591,
1309605,
1309621,
1309625,
},
["Podling Carry Meat"] = {
138446,
},
["Energierückstände"] = {
138450,
309755,
},
["Beschleunigungsverbindung"] = {
138451,
138452,
138453,
},
["Abstoßend"] = {
138454,
138471,
},
["Wippe"] = {
138455,
139997,
142096,
144323,
144390,
144399,
},
["Forge Fire Summon Controller"] = {
138456,
},
["Forge Fire Wave Summon"] = {
138457,
},
["Forge Fire Wave Summon (N)"] = {
138458,
},
["Forge Fire Wave Summon (E)"] = {
138459,
},
["Forge Fire Wave Summon (S)"] = {
138460,
},
["Forge Fire Wave Summon (W)"] = {
138461,
},
["Forge Fire Wave Visual"] = {
138462,
},
["Forge Fire Wave Periodic"] = {
138463,
},
["Schmiedefeuerwelle"] = {
138465,
},
["Forge Fire Wave Stalker Periodic"] = {
138466,
},
["Schmiedefeuer"] = {
138468,
138469,
160120,
210347,
325694,
325702,
325719,
381482,
},
["Starker Wille"] = {
138472,
},
["Periodic Stealth Trigger"] = {
138474,
},
["Zahnhagel"] = {
138479,
138481,
},
["Purpurwelle"] = {
138480,
138485,
138541,
},
["Purpurwelle (langsam)"] = {
138482,
},
["Finstere Seele"] = {
138483,
206227,
},
["Purpurwelle (mittel)"] = {
138484,
},
["Zauberformel von Deng"] = {
138487,
},
["Sandkanalisierung"] = {
138488,
},
["Verschlingende Seuche"] = {
138490,
369128,
},
["Saurierschlag"] = {
138492,
},
["Machtwort: Dinosaurier"] = {
138493,
165169,
},
["Sandiger Boden"] = {
138495,
},
["Voltriss"] = {
138507,
138508,
138512,
},
["Internal Maze Test Slice 11 [DNT]"] = {
138520,
},
["Sturmatem"] = {
138539,
138573,
138583,
139605,
139613,
188404,
192959,
192961,
192984,
192992,
192993,
212513,
212852,
213058,
231009,
237913,
311163,
311168,
311173,
371951,
376134,
391726,
391727,
392701,
394988,
394993,
},
["Rare Chest Tracking Quest"] = {
138542,
},
["Rare Boss Tracking Quest"] = {
138543,
},
["Purpurwelle (schnell)"] = {
138544,
},
["Rare Drop Tracking Quest"] = {
138545,
},
["Jump Detection"] = {
138546,
138552,
138567,
},
["Start P3"] = {
138547,
177489,
},
["Ball and Chain Visual"] = {
138551,
},
["Instabile Funken"] = {
138557,
142298,
142692,
369110,
369116,
369198,
404007,
404010,
404404,
405748,
408447,
460409,
460420,
1215371,
},
["Fluch der ultimativen Verdammnis"] = {
138558,
},
["Entsetzliche Qualen"] = {
138560,
340588,
340589,
},
["Aura der Allmacht"] = {
138563,
},
["Explosives Schmettern"] = {
138569,
},
["Summon Ball and Chain"] = {
138570,
},
["Spritzeraura hoch"] = {
138581,
},
["Spritzeraura niedrig"] = {
138582,
},
["Saat der schrecklichen Zerstörung"] = {
138587,
138588,
},
["Qilenbalgstiefel"] = {
138589,
},
["Qilenbalghelm"] = {
138590,
},
["Schreckensläufersabatons"] = {
138591,
},
["Schreckensläuferhelm"] = {
138592,
},
["Geistbewahrerfußschützer"] = {
138593,
},
["Geistbewahrerhelm"] = {
138594,
},
["Wolkenschlangensabatons"] = {
138595,
},
["Wolkenschlangenhelm"] = {
138596,
},
["Treter der fallenden Blüten"] = {
138597,
},
["Gugel der fallenden Blüten"] = {
138598,
},
["Sandalen der fallenden Blüten"] = {
138599,
},
["Kapuze der fallenden Blüten"] = {
138600,
},
["Weisheit der Sonnenhäscher"] = {
138606,
},
["Materientausch"] = {
138609,
138613,
138615,
138618,
},
["Flammender Kern"] = {
138610,
191192,
191193,
},
["Fehlzündung"] = {
138619,
},
["Nerviger Wichtel"] = {
138621,
},
["Auf Windbeutel teleportieren"] = {
138623,
237605,
},
["Himmlisches Brüllen"] = {
138624,
319727,
},
["Zur Shlae'gararena teleportieren"] = {
138625,
},
["Rare Boss War Effort Progress"] = {
138626,
138635,
},
["Fangen"] = {
138627,
191246,
191273,
208159,
248965,
260536,
290695,
295903,
298558,
312508,
317224,
318207,
334675,
339745,
343564,
360720,
366681,
369947,
374651,
381562,
396205,
417894,
437491,
437581,
437653,
437732,
437810,
438131,
443468,
451402,
463043,
470702,
1249075,
1253891,
1267204,
1269002,
},
["Nervigkeit"] = {
138629,
},
["Astrale Verteidigung"] = {
138630,
},
["Champion der Sonnenhäscher"] = {
138631,
},
["Tödlicher Tritt"] = {
138632,
},
["Rare Boss War Effort Forcecast"] = {
138633,
},
["Knochenweißer Urraptor"] = {
138640,
},
["Roter Urraptor"] = {
138641,
},
["Schwarzer Urraptor"] = {
138642,
},
["Grüner Urraptor"] = {
138643,
},
["Anima entziehen"] = {
138644,
306892,
310984,
315393,
315394,
317926,
317944,
319572,
319573,
319574,
319620,
319625,
319728,
320419,
321114,
321116,
324167,
327617,
327658,
328195,
328684,
329391,
334256,
335856,
335859,
340701,
350074,
351938,
352908,
353988,
354230,
354279,
355554,
},
["Xuens gesegnete Geschwindigkeit"] = {
138645,
138855,
},
["Donnerstahlbarren"] = {
138646,
},
["Nalak wiederbeleben"] = {
138648,
},
["Launch Riding Quest"] = {
138654,
},
["Berührung des Animus"] = {
138659,
},
["Ansturmaufprall"] = {
138661,
138847,
},
["Taoshi auf Schiff springen"] = {
138663,
},
["Rare Boss Kill Tracker Aura"] = {
138665,
},
["Rare Chest Opened Tracker Aura"] = {
138666,
},
["Göttlicher Kreis der Erneuerung"] = {
138667,
},
["Frostbollwerk"] = {
138668,
},
["Göttliche Erneuerung"] = {
138669,
},
["Rare Ritual Stone Flagquest, OnLoot"] = {
138670,
},
["Dunkles Zerreißen"] = {
138677,
},
["Gletschereis"] = {
138678,
138687,
142321,
142322,
},
["Eiskomet despawnen"] = {
138679,
},
["Verstärkten Seelenkern platzieren"] = {
138680,
},
["Wildwichtel beschwören"] = {
138685,
138748,
399319,
},
["Terrorhornverkleidung"] = {
138686,
},
["Totem des Gletschereises"] = {
138690,
142320,
},
["Animaquell"] = {
138691,
138694,
138697,
138707,
339331,
339332,
339333,
339334,
343394,
343395,
343396,
344414,
},
["Kleines Sha fixieren"] = {
138692,
},
["Superluminal"] = {
138699,
},
["Ausgeburt Gara'jals"] = {
138705,
},
["Kanalisieren"] = {
138709,
331173,
331182,
331235,
334268,
337380,
337382,
337386,
337394,
337451,
339464,
339492,
341389,
344146,
344637,
374474,
384952,
443309,
463255,
1250718,
1285407,
1289512,
1298321,
1298404,
1314419,
},
["Blitzjagd"] = {
138721,
},
["Summon Sentry Laser Bunny"] = {
138722,
139807,
157611,
232175,
298202,
401086,
405427,
},
["Konstellation beschwören"] = {
138723,
},
["Lebensblut"] = {
138724,
274418,
274419,
274420,
295078,
295117,
295132,
295137,
295165,
295166,
298627,
299333,
305694,
386646,
386647,
1264296,
1264304,
},
["Point of Light Visual"] = {
138725,
},
["Shadowy Minion Controller Spawn"] = {
138726,
},
["Überraschungstaktik"] = {
138728,
},
["VOLLE MACHT"] = {
138729,
138734,
138738,
138749,
339315,
339317,
339318,
339319,
},
["Schattenhafte Diener beschwören"] = {
138730,
},
["Ionisierung"] = {
138732,
138733,
1219039,
},
["Klingen"] = {
138737,
},
["Ionisierungsleitung"] = {
138743,
},
["Verdammnislord beschwören"] = {
138754,
138755,
181281,
},
["Renatakis Klingen"] = {
138756,
},
["Federfurie"] = {
138759,
},
["Mächtig"] = {
138760,
145050,
148714,
1249169,
},
["Unterbrechender Schlag"] = {
138763,
139867,
139869,
184381,
339311,
382454,
1320361,
},
["Custom - Permanent Feign Death"] = {
138767,
192921,
},
["Dreihornansturm"] = {
138769,
138777,
255002,
255005,
260611,
260612,
},
["Golem aufladen"] = {
138780,
},
["Wushoolays Blitzschlag"] = {
138786,
},
["Grubenlord beschwören"] = {
138787,
138789,
309482,
434400,
},
["Item - Proc Stacking Intellect"] = {
138790,
},
["Axt des Schmiedemeisters"] = {
138791,
},
["Generic Test Spell (DLA)"] = {
138800,
},
["Lichtpunkt"] = {
138802,
},
["Anvil Click Dummy"] = {
138805,
},
["Brilliant Light Visual"] = {
138807,
},
["Racheengel beschwören"] = {
138808,
138810,
},
["Despawn Sentry Laser Bunny"] = {
138809,
139811,
157612,
298244,
},
["Wächterstrahl"] = {
138812,
139810,
157549,
157618,
286703,
298245,
298247,
310986,
401089,
1277013,
},
["Teufelsflammenatem"] = {
138813,
138814,
186884,
211713,
1216512,
1216514,
},
["Teleport: Shado-Pan-Garnison"] = {
138815,
},
["Himmelsruf"] = {
138817,
},
["Winziges Terrorhorn"] = {
138825,
279214,
},
["Himmelsexplosion"] = {
138828,
237352,
},
["Dämonischer Siphon"] = {
138829,
},
["Himmelszauberschutz der Kirin Tor"] = {
138830,
237350,
},
["Anhaftender Nebel"] = {
138833,
},
["Donnerwoge"] = {
138834,
},
["Item - Proc Mana Per Time"] = {
138849,
},
["Feed Pool Spawn Spell"] = {
138854,
139284,
},
["Entdeckt!"] = {
138857,
138954,
139809,
157623,
168455,
201935,
213044,
225488,
232158,
236733,
241829,
245310,
264786,
264798,
271247,
273372,
310992,
311300,
321738,
335900,
335970,
401087,
441129,
1243857,
1258376,
1277033,
},
["Dohaman töten"] = {
138859,
},
["Blut der Macht"] = {
138864,
},
["Item - Proc Mastery On Dodge"] = {
138865,
},
["Teufelsblutelixier"] = {
138866,
},
["Strike Anvil Cosmetic"] = {
138875,
},
["Die wiedergeborene Planaraxt"] = {
138876,
},
["Wiedergeborene Mondsichel"] = {
138877,
},
["Die wiedergeborene schwarze Planaraxt"] = {
138878,
},
["Wiedergeborenes Mondspaltbeil"] = {
138879,
},
["Tückische wiedergeborene Schneide der Ebenen"] = {
138880,
},
["Wiedergeborener Blutmond"] = {
138881,
},
["Wiedergeborene Drachenfaust"] = {
138882,
},
["Wiedergeborener Donner"] = {
138883,
},
["Wiedergeborener Donnergroll"] = {
138884,
},
["Wiedergeborenes Drachenmal"] = {
138885,
},
["Wiedergeborener Drachenschlag"] = {
138886,
},
["Wiedergeborener Bote des Sturms"] = {
138887,
},
["Wiedergeborene Brandwache"] = {
138888,
},
["Wiedergeborene Löwenherzklinge"] = {
138889,
},
["Wiedergeborener lodernder Wächter"] = {
138890,
},
["Wiedergeborener Löwenherzchampion"] = {
138891,
},
["Wiedergeborener lodernder Zorn"] = {
138892,
},
["Wiedergeborene Löwenherzrichtklinge"] = {
138893,
},
["Item - Proc Haste"] = {
138894,
177090,
177104,
},
["Atem vieler Geister"] = {
138898,
},
["Weisheit des Silberbunds"] = {
138899,
},
["Göttliches Bollwerk"] = {
138901,
138902,
160638,
160644,
394101,
},
["Feed Jumps Down to Hatchling"] = {
138904,
},
["Jump to Target Above Hatchling, Drop"] = {
138907,
},
["Ausgeburt von G'nathus"] = {
138913,
},
["Beam to Jump Target (Non-Hatchling)"] = {
138914,
},
["Beam to Jump Target (Hatchling)"] = {
138915,
},
["Verhüllter Schritt"] = {
138916,
},
["Thunder Pterodactyl State"] = {
138917,
},
["Feed Appearance Spell (Alternate Color)"] = {
138918,
},
["Item - Proc Absorb"] = {
138924,
},
["Zandalarischutz"] = {
138925,
},
["Brennende Essenz"] = {
138927,
160211,
389175,
389233,
389235,
389236,
},
["Spec Test"] = {
138928,
},
["Erfolg!"] = {
138930,
287004,
},
["Versagt!"] = {
138933,
},
["Sternenschlag"] = {
138935,
224387,
225374,
372283,
},
["Antonidas' Stab beschwören"] = {
138936,
},
["Jujuwahnsinn"] = {
138938,
},
["Item - Attacks Proc Agility and Voodoo Gnomes"] = {
138939,
},
["Konstellationen beschwören"] = {
138940,
},
["Alliance Exalted Event - Lightning Beam - 02"] = {
138943,
},
["Summon Taoshi Maintain Aura"] = {
138945,
},
["Summon Taoshi Area Trigger Aura"] = {
138946,
},
["Böses absorbieren"] = {
138950,
},
["Angegriffener Spieler"] = {
138952,
},
["Spott Zielfindung"] = {
138953,
},
["AI Reaction Aura"] = {
138955,
},
["Dunkler Biss"] = {
138956,
331412,
357124,
388743,
394463,
440266,
},
["Item - Proc Charges For Strength Transform"] = {
138957,
},
["Funken von Zandalar"] = {
138958,
},
["Krieger der Zandalari"] = {
138960,
},
["Create Wild Thunder Pterrorwing Hatchling Item"] = {
138961,
},
["Absolute Treffsicherheit"] = {
138963,
},
["Item - Spell Damage Proc 100% Critical Strike"] = {
138964,
},
["Segen von Zuldazar"] = {
138967,
},
["Item - Proc Charges For Use Absorb"] = {
138968,
},
["Item - Proc Heal Below 35%"] = {
138972,
},
["Der auffrischende Wind"] = {
138973,
},
["Meter Visual Level 2 (45s)"] = {
138974,
},
["Meter Visual Level 3 (45s)"] = {
138975,
},
["Aufkommender Windstoß"] = {
138976,
},
["Seelenbarriere"] = {
138979,
187603,
263648,
333856,
333857,
333878,
333879,
336350,
1265924,
},
["Szenarioquest: Der Sturz von Shan'Bu"] = {
138980,
139371,
},
["Lightning Charged - State"] = {
138981,
},
["Hammer des Schmiedemeisters"] = {
138982,
},
["Stab des Schmiedemeisters"] = {
138983,
},
["Securing A Future - Abandon - Clean-Up"] = {
138984,
},
["Wirbelnder Zyklon"] = {
138985,
138986,
198371,
198409,
},
["Lightning - State"] = {
138988,
},
["Gebündelten Blitz heftig explodieren"] = {
138990,
},
["Donnergeschmiedet"] = {
138991,
138992,
},
["Strahlkopie"] = {
139001,
},
["Im Nordquadranten"] = {
139006,
},
["Im Ostquadranten"] = {
139007,
},
["Im Südquadranten"] = {
139008,
},
["Im Westquadranten"] = {
139009,
},
["Finsterste Finsternis"] = {
139010,
245386,
},
["Kauern"] = {
139014,
381959,
},
["Segen des Donners"] = {
139015,
139118,
139119,
},
["Antonidas' Sturmstab"] = {
139030,
},
["Veilchen und Blaubeeren"] = {
139031,
139033,
},
["Essenz rufen"] = {
139040,
},
["Astralebene"] = {
139041,
139050,
},
["Astralebene beschwören"] = {
139043,
},
["Ausrichtung"] = {
139044,
305745,
305746,
305748,
360645,
},
["PvE Choice Tracking Quest"] = {
139045,
139047,
},
["PvP Choice Tracking Quest"] = {
139046,
139048,
},
["Launch PvE/PvP Choice"] = {
139049,
139861,
140461,
140462,
140463,
140464,
140465,
140466,
},
["Erfolg verfehlen"] = {
139052,
},
["Spieler anschauen"] = {
139053,
139359,
140749,
279804,
},
["Versagt: Brennende Späne"] = {
139054,
},
["Versagt: Gefrorenes Blut"] = {
139055,
},
["Versagt: Sturmwolke"] = {
139056,
},
["Versagt: Zu Eis erstarrt!"] = {
139057,
},
["Versagt: Rauschende Winde"] = {
139058,
},
["Versklavung verschlingen"] = {
139060,
},
["Check: Sturmwolke"] = {
139061,
},
["Check: Zu Eis erstarrt!"] = {
139062,
},
["Check: Rauschende Winde"] = {
139063,
},
["Check: Gefrorenes Blut"] = {
139064,
},
["Check: Brennende Späne"] = {
139065,
},
["Fehlschläge zurücksetzen"] = {
139066,
},
["Verderbte Anima"] = {
139071,
},
["Verderbte Vita"] = {
139072,
},
["Ruin"] = {
139073,
139074,
211383,
309852,
309854,
350447,
351228,
355540,
355545,
355546,
355587,
355588,
387103,
},
["Verzerrte Anima"] = {
139075,
},
["Verzerrte Vita"] = {
139078,
},
["Durumu Has Eye Passenger 1"] = {
139079,
},
["Durumu Has Eye Passenger 2"] = {
139080,
},
["Durumu Has Eye Passenger 3"] = {
139081,
},
["Durumu Has Eye Passenger 4"] = {
139082,
},
["Durumu Has Eye Passenger 5"] = {
139083,
},
["Durumu Has Eye Passenger 6"] = {
139084,
},
["Durumu Has Eye Passenger 7"] = {
139085,
},
["Durumu Has Eye Passenger 8"] = {
139086,
},
["Ruingeschoss"] = {
139087,
179101,
336630,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
},
["Durumu Spawn Spell"] = {
139089,
},
["Nestwächter beschwören"] = {
139090,
},
["IDs speichern"] = {
139101,
},
["Kosmetischer Teleport (O)"] = {
139102,
},
["Kosmetischer Teleport (N)"] = {
139103,
},
["Kosmetischer Teleport (W)"] = {
139104,
},
["Kosmetischer Teleport (S)"] = {
139105,
},
["Gedankendolche"] = {
139107,
139108,
},
["Item - Attacks Proc Highest Rating"] = {
139116,
},
["Sprunghieb"] = {
139122,
139135,
162227,
},
["Pterrorschwinge beschwören"] = {
139123,
},
["Astrale Belastbarkeit"] = {
139127,
},
["Loot Room Key Tracking Quest"] = {
139131,
},
["Wall Scene Completion"] = {
139132,
},
["Genie"] = {
139133,
141858,
148653,
391151,
},
["Item - Crits Proc Intellect"] = {
139134,
},
["Electrical Storm Pre-Target"] = {
139137,
},
["Dämonen vernichten"] = {
139141,
},
["Dämonischer Griff"] = {
139142,
183872,
},
["Orangefarbene Nebelbestie - Unsichtbarkeit"] = {
139143,
},
["Thunderwing Captured Tracking Quest"] = {
139145,
},
["Blut entfesseln"] = {
139146,
},
["Mutagenausbruch"] = {
139147,
139169,
},
["Küken von Ji-Kun"] = {
139148,
},
["Violette Nebelbestie Unsichtbarkeit"] = {
139150,
},
["Unsichtbarkeit des Grünen Nebellauerers"] = {
139151,
},
["Gefunden"] = {
139152,
1255850,
},
["Terrorhörnchen"] = {
139153,
},
["Orangefarbene Nebelbestie beschwören"] = {
139154,
},
["Violette Nebelbestie beschwören"] = {
139155,
},
["Grüne Nebelbestie beschwören"] = {
139156,
},
["Zart und doch hart"] = {
139168,
},
["Auge der Brutalität"] = {
139170,
},
["Item - Crits Proc Stacking Crit"] = {
139171,
},
["Froststachel"] = {
139174,
139177,
139180,
139181,
265174,
283889,
283891,
283892,
372314,
372315,
},
["Anduins gebrochenes Bein"] = {
139175,
},
["Jards merkwürdige Energiequelle"] = {
139176,
143743,
},
["Glocke schütteln"] = {
139179,
},
["Weitergeben"] = {
139183,
289552,
},
["Ewige Verbannung"] = {
139186,
139388,
215976,
215977,
215987,
216007,
228196,
},
["Die Macht des Sturms"] = {
139188,
},
["Item - Proc Charges For Smart Heal"] = {
139190,
},
["Luftsprung"] = {
139191,
139194,
230263,
230346,
232039,
245072,
245074,
320535,
471074,
},
["Entgegennahme"] = {
139193,
289549,
},
["Wiederherstellung der Endlosen"] = {
139195,
},
["Fortschrittliche Kühleinheit"] = {
139197,
},
["5.2 Treasure Room Access"] = {
139199,
},
["Blaue Strahlen - Verfolgung"] = {
139202,
},
["Infrarotlicht - Verfolgung"] = {
139204,
},
["Visionen der Herrlichkeit"] = {
139205,
},
["Siegel des Loas"] = {
139212,
295973,
},
["Mal des Loas"] = {
139213,
},
["Sturmwaffe"] = {
139218,
139220,
139319,
139320,
},
["Blutpfütze"] = {
139219,
146012,
151080,
153018,
291535,
},
["Tropfendes Blut"] = {
139221,
139222,
146011,
151039,
151040,
195601,
274396,
},
["Richturteil der Loa"] = {
139223,
271689,
287882,
},
["Fallengelassen"] = {
139224,
149860,
205515,
208774,
210728,
210729,
289548,
},
["Clear Quest (Dominance Offensive I)"] = {
139225,
},
["Licht der Loa"] = {
139228,
271668,
271670,
286235,
},
["Trollillusion"] = {
139229,
},
["Zandalari Eyeball Cosmetic"] = {
139232,
},
["See Wrathion Upstairs"] = {
139244,
},
["Periodic Taunt Targetting"] = {
139245,
},
["Wachen oben besuchen"] = {
139246,
},
["Fang mich"] = {
139247,
},
["Omen"] = {
139250,
},
["Clear Quest (Operation Shieldwall I)"] = {
139253,
},
["Eisprung"] = {
139254,
},
["Eisprung B"] = {
139255,
},
["Clear Quest (Golden Lotus I)"] = {
139256,
},
["Clear Quest (Shado-Pan I)"] = {
139257,
},
["Clear Quest (August Celestials I)"] = {
139258,
},
["Clear Quest (The Klaxxi I)"] = {
139259,
},
["Ritualistentod VO"] = {
139263,
},
["Prevent Fall Damage"] = {
139265,
},
["Schmiede"] = {
139266,
292070,
370508,
452673,
},
["Archäologische Spitzhacke"] = {
139267,
},
["Prevent Fall Damage Area Trigger"] = {
139268,
},
["Himmelsgeschmiedete Hämmer"] = {
139269,
139270,
},
["Torwächterkugel"] = {
139274,
140690,
},
["Kneeling Cosmetic"] = {
139276,
},
["Kraftfeld"] = {
139277,
360403,
360404,
367354,
367356,
},
["Spielergruppe beitreten"] = {
139282,
144416,
413568,
430678,
},
["Trigger Sunreaver Captive"] = {
139287,
},
["Gefangennahme der Kirin Tor"] = {
139288,
},
["Gefangennahme der Sonnenhäscher"] = {
139289,
},
["Trigger Kirin Tor Captive"] = {
139290,
},
["Summon Fishing Target Bunny"] = {
139291,
},
["Mondstaub"] = {
139292,
429538,
},
["Summon Ice Wall Collision"] = {
139293,
},
["Beutezug Energie"] = {
139294,
},
["Tschirpen"] = {
139296,
139298,
140129,
140227,
140570,
},
["Dreck fressen"] = {
139297,
},
["Set Horde/Alliance Flag"] = {
139299,
},
["Furorions Welpen beschwören"] = {
139300,
},
["Meteor Zielfindung"] = {
139301,
},
["Lightning Strike Targetting"] = {
139302,
},
["Tenwu Exit Triggered Credit"] = {
139303,
},
["Hippogryphendes Silberbunds beschwören"] = {
139308,
},
["Schlammspucke"] = {
139309,
},
["Rasendes Verschlingen"] = {
139311,
139313,
},
["Animaempfindlichkeit"] = {
139318,
},
["Sturmenergie"] = {
139321,
139322,
139559,
395549,
395550,
},
["Außer Kontrolle"] = {
139324,
139325,
335282,
386628,
1231030,
},
["Augen zusammenkneifen"] = {
139327,
},
["Unbezahlbare Zandalarivase"] = {
139329,
},
["Markierung - Taoshi"] = {
139338,
},
["Training Dummy Cosmetic Mask"] = {
139339,
},
["Falling Vase Explosion"] = {
139346,
},
["Auslöschungsstrahl"] = {
139355,
139356,
272109,
272110,
272115,
274113,
279887,
279896,
280935,
},
["Thunder Smash Dummy"] = {
139357,
},
["Dunkle Fesseln"] = {
139358,
},
["Shadow Crash Targeting"] = {
139360,
},
["Winziger roter Karpfen"] = {
139361,
},
["Winziger blauer Karpfen"] = {
139362,
},
["Winziger grüner Karpfen"] = {
139363,
},
["Geisterlaterne"] = {
139364,
},
["Winziger weißer Karpfen"] = {
139365,
},
["Xerrath austreiben"] = {
139366,
},
["Überwältigende Macht"] = {
139368,
171480,
197432,
206623,
206657,
206658,
206664,
206665,
206668,
211927,
219823,
221655,
221656,
228770,
237139,
282914,
320780,
320782,
320785,
320786,
329605,
329607,
329831,
336225,
342359,
350146,
351064,
351086,
351108,
387279,
387283,
422594,
455483,
1225802,
},
["Entzogene Essenz Yu'lons"] = {
139369,
},
["Entzogene Essenz Xuens"] = {
139372,
},
["Entzogene Essenz Niuzaos"] = {
139373,
},
["Entzogene Essenz Chi-Jis"] = {
139374,
},
["Summon Wrathion Intro"] = {
139384,
},
["Bestialisches Brüllen"] = {
139385,
225393,
225395,
396991,
},
["Event Cleanup"] = {
139386,
140001,
140098,
140132,
140266,
142542,
146711,
},
["Leuchtender Jadelungenfischlaich"] = {
139387,
},
["Player Kill Handler"] = {
139389,
},
["Player Kill Credit"] = {
139390,
283324,
283326,
316669,
},
["Angelfloß"] = {
139391,
},
["Angeldynamit"] = {
139392,
},
["Thunder Forge Buff"] = {
139401,
139431,
},
["Wellen der Wut"] = {
139402,
139404,
139424,
139425,
139427,
139456,
},
["Wolkenschlange des bösartigen Gladiators"] = {
139407,
},
["Thunder Forge Buff Periodic"] = {
139422,
},
["Wild Fire Omni Channel"] = {
139426,
},
["Portaleffekt: Violette Erhebung"] = {
139428,
},
["Portal: Violette Erhebung"] = {
139429,
},
["Teleport: Shlae'gararena"] = {
139432,
},
["Wilde Feuerkugeln"] = {
139433,
},
["Portal: Morgensucherkap"] = {
139434,
},
["Wild Fire Balls Impact"] = {
139435,
},
["Portaleffekt: Morgensucherkap"] = {
139436,
},
["Teleport: Bizmos Boxbar"] = {
139437,
},
["Dunkle Linderung"] = {
139438,
},
["Wild Frost Omni Channel"] = {
139439,
},
["Wilde Frostkugeln"] = {
139440,
},
["Wild Frost Balls Impact"] = {
139441,
},
["Donnernde Kobaltwolkenschlange"] = {
139442,
},
["Meteoritensturm"] = {
139443,
139445,
139447,
139602,
139658,
179215,
179217,
215534,
215555,
238537,
238538,
248333,
248334,
248335,
248336,
255965,
255969,
255973,
284912,
432402,
432424,
432425,
432426,
433358,
447491,
1240262,
},
["Sha Boss Cosmetic Spawn"] = {
139444,
},
["Attentäter der Wu Kao herbeirufen"] = {
139446,
},
["Kralle von Ji-Kun"] = {
139448,
},
["GT to Taran Zhu"] = {
139449,
},
["GT to Taoshi"] = {
139450,
},
["GT to Lor'themar"] = {
139451,
},
["Wild Poison Omni Channel"] = {
139452,
},
["Wild Arcane Omni Channel"] = {
139453,
},
["Wild Fire Directed Channel"] = {
139454,
},
["Wild Fire Ready Directed Channel"] = {
139455,
},
["Horde Shipyard Scenario Breadcrumb"] = {
139457,
},
["Arkaner Treibstoff"] = {
139459,
},
["Dinosaurier reiten"] = {
139460,
},
["Geisterlicht"] = {
139461,
140444,
},
["Seelenfunken"] = {
139462,
},
["Launch Alliance Panda Riding Quest"] = {
139471,
},
["Launch Blood Elf Riding Quest"] = {
139472,
},
["Launch Draenei Riding Quest"] = {
139473,
139486,
},
["Launch Dwarf Riding Quest"] = {
139474,
},
["Launch Gnome Riding Quest"] = {
139475,
},
["Launch Goblin Riding Quest"] = {
139476,
},
["Launch Horde Pandaren Riding Quest"] = {
139478,
},
["Launch Human Riding Quest"] = {
139479,
},
["Launch Night Elf Riding Quest"] = {
139480,
},
["Launch Orc Riding Quest"] = {
139481,
},
["Launch Tauren Riding Quest"] = {
139482,
},
["Launch Troll Riding Quest"] = {
139483,
},
["Launch Undead Riding Quest"] = {
139484,
},
["Dunkle Winde"] = {
139485,
139499,
139535,
140781,
167884,
167885,
176238,
176250,
177131,
177494,
254249,
254251,
254252,
254253,
},
["Donnergesegnete Waffe"] = {
139487,
},
["Schlafsand"] = {
139488,
173590,
173591,
204952,
204953,
204955,
204958,
312637,
},
["Uraltes Tor öffnen"] = {
139489,
},
["Frostrunenfalle"] = {
139490,
},
["Trank des leichten Fußes"] = {
139492,
},
["Ein gewöhnlicher Stein"] = {
139495,
},
["Wild Frost Directed Channel"] = {
139500,
},
["Wild Frost Ready Directed Channel"] = {
139501,
},
["Unterbrechungsschild"] = {
139503,
140021,
},
["Wilde Giftkugeln"] = {
139504,
},
["Speerfischen der Skumklingen"] = {
139505,
},
["Eingesponnen"] = {
139506,
191989,
200738,
260791,
262122,
287444,
287446,
287455,
287457,
297857,
303603,
319262,
328314,
433809,
434003,
435420,
438349,
445742,
445744,
445765,
445766,
452075,
453317,
453318,
453349,
453474,
453475,
453818,
455508,
455509,
455518,
455519,
459041,
1252477,
1304384,
},
["Wild Poison Balls Impact"] = {
139507,
},
["Wild Poison Directed Channel"] = {
139509,
},
["Wild Poison Ready Directed Channel"] = {
139510,
},
["Blutsturm"] = {
139512,
139514,
270288,
270290,
274802,
274804,
304584,
1299025,
1306872,
1306876,
1313532,
1313533,
1330867,
1331075,
},
["Wilde Arkankugeln"] = {
139513,
},
["Wild Arcane Balls Impact"] = {
139515,
},
["Wild Arcane Directed Channel"] = {
139517,
},
["Wild Arcane Ready Directed Channel"] = {
139518,
},
["Gestohlenes Floß"] = {
139520,
},
["Flavor Event Tracking Aura"] = {
139521,
},
["Play Event if Eligible"] = {
139523,
},
["Play Event after turning in Reputation Quest"] = {
139524,
},
["Gurrggggel"] = {
139525,
139526,
},
["Swusssch"] = {
139527,
139528,
},
["Schpschhh"] = {
139529,
},
["Zeichen der Wu Kao"] = {
139533,
},
["Spellblade Area Trigger"] = {
139534,
},
["Aktivierungssequenz"] = {
139537,
},
["Hu'seng der Torwächter schläft"] = {
139538,
},
["Launch Horde Flying Quest"] = {
139539,
},
["Launch Alliance Flying Quest"] = {
139540,
},
["Launch Flying Quest"] = {
139541,
},
["Ninja Rope Channel"] = {
139542,
},
["Abstieg der Wu Kao"] = {
139543,
},
["Teleport nach Za'Tual"] = {
139553,
139984,
},
["Teleport zur Meereskeil"] = {
139554,
},
["Hekimas Mal"] = {
139555,
},
["Teleport zum Hof der Knochen"] = {
139556,
139987,
},
["Teleport zur Blutläufer"] = {
139557,
},
["Al'Chuklas Blitzkugel"] = {
139562,
},
["Face Vehicle"] = {
139563,
},
["Fail Trigger Aura"] = {
139564,
},
["Alliance Shipyard Scenario Breadcrumb"] = {
139566,
},
["GT to Jaina"] = {
139567,
},
["Verzögerter Combopunkt"] = {
139569,
},
["Shipyard Scenario Credit"] = {
139572,
},
["To the Skies Credit"] = {
139573,
},
["Warlord Teng Credit"] = {
139575,
},
["Electromancer Ju'le Credit"] = {
139576,
},
["Incomplete Drakkari Colossus Credit"] = {
139577,
},
["Szenarioquest: Angriff auf Shaol'mara"] = {
139581,
},
["Elementarblut der Megaera"] = {
139586,
139587,
139588,
139589,
},
["Ping Al'Chukla"] = {
139591,
},
["Wut des Sonnenhäscheransturms"] = {
139592,
},
["Zorn der Offensive der Kirin Tor"] = {
139593,
},
["Gepanzerte Blutschwinge"] = {
139595,
},
["Manasammler der Sonnenhäscher zerstören"] = {
139603,
},
["Meteor Storm Player Targeting"] = {
139606,
},
["Set Health to Demon Creator Health"] = {
139615,
},
["Kettenpeitsche"] = {
139629,
139630,
139632,
139634,
},
["Waffe - Glorreiche Tyrannei"] = {
139631,
},
["Kettenzug"] = {
139635,
139636,
139637,
154186,
158414,
163007,
167241,
167283,
174034,
175022,
177379,
178081,
182119,
182122,
190344,
252070,
},
["5.2 Intro Quest - Horde"] = {
139638,
},
["5.2 Intro Quest - Alliance"] = {
139640,
},
["Al'Chuklas Blitzhand"] = {
139644,
},
["Thermaler Kollaps"] = {
139645,
139911,
139970,
},
["Zauberformel von Vu"] = {
139657,
},
["Horridon Loot"] = {
139659,
},
["Zandalari Troll Council Loot"] = {
139661,
},
["Tortos Loot"] = {
139662,
},
["Magaera Loot"] = {
139663,
},
["Ji'kun, the Ancient Mother Loot"] = {
139664,
},
["Durumu the Forgotten Loot"] = {
139665,
},
["Primordious Loot"] = {
139666,
},
["Dark Animus Loot"] = {
139667,
},
["Ra-den Loot"] = {
139668,
},
["Iron Qon Loot"] = {
139669,
},
["The Empyreal Queens Loot"] = {
139670,
},
["Lei Shen, The Thunder King Loot"] = {
139671,
},
["Jin'rokh the Breaker Loot"] = {
139673,
},
["Jin'rokh the Breaker Bonus"] = {
139674,
},
["Horridon Bonus"] = {
139677,
},
["Zandalari Troll Council Bonus"] = {
139679,
},
["Tortos Bonus"] = {
139680,
},
["Magaera Bonus"] = {
139682,
},
["Sturmanziehung"] = {
139683,
139923,
139925,
},
["Ji'kun, the Ancient Mother  Bonus"] = {
139684,
},
["Ankunft der Urahnen"] = {
139685,
},
["Durumu the Forgotten Bonus"] = {
139686,
},
["Primordious Bonus"] = {
139687,
},
["Dark Animus Bonus"] = {
139688,
},
["Iron Qon Bonus"] = {
139689,
},
["The Empyreal Queens Bonus"] = {
139690,
},
["Lei Shen, The Thunder King Bonus"] = {
139691,
},
["Ra-den Bonus"] = {
139692,
},
["Oondasta Loot"] = {
139694,
140807,
},
["Arcane Missile Primer"] = {
139695,
},
["Lanze werfen"] = {
139696,
139697,
139698,
316779,
},
["Jin'rokh the Breaker - LFR Rep Gain"] = {
139699,
},
["Horridon - LFR Rep Gain"] = {
139700,
},
["Zandalari Troll Council - LFR Rep Gain"] = {
139701,
},
["Tortos - LFR Rep Gain"] = {
139702,
},
["Magaera - LFR Rep Gain"] = {
139703,
},
["Ji'kun, the Ancient Mother - LFR Rep Gain"] = {
139704,
},
["Durumu the Forgotten - LFR Rep Gain"] = {
139705,
},
["Primordious - LFR Rep Gain"] = {
139706,
},
["Dark Animus - LFR Rep Gain"] = {
139708,
},
["Iron Qon - LFR Rep Gain"] = {
139709,
},
["The Empyreal Queens - LFR Rep Gain"] = {
139710,
},
["Lei Shen, The Thunder King - LFR Rep Gain"] = {
139711,
},
["Stand Variant"] = {
139716,
139717,
139719,
},
["Geschossschild"] = {
139718,
},
["Vereesa beschwören"] = {
139722,
139725,
},
["Arkanes Schmettern"] = {
139724,
139862,
139863,
139864,
139887,
139898,
167279,
1270356,
},
["Elsia beschwören"] = {
139726,
139727,
},
["Orcgrunzer beschwören"] = {
139728,
},
["Menschenarbeiter beschwören"] = {
139729,
},
["Schüler von Chi-Ji beschwören"] = {
139731,
},
["Shado-Pan beschwören"] = {
139733,
},
["Klaxxi beschwören"] = {
139734,
},
["Gefülle Kiste beschwören"] = {
139735,
},
["Manafokus der Kirin Tor zerstören"] = {
139736,
},
["Trägt eine Kiste"] = {
139737,
139738,
139739,
139740,
139741,
144392,
144394,
153899,
168204,
227358,
290580,
427283,
},
["Szenarioquest: In die Lüfte!"] = {
139742,
139743,
},
["Übungsprojekt: Geistereisenstecknadeln"] = {
139745,
},
["Übungsprojekt: Einfaches Besteck"] = {
139746,
},
["Übungsprojekt: Geistereisenwok"] = {
139747,
},
["Übungsprojekt: Geistereisenkelle"] = {
139748,
},
["Übungsprojekt: Geistereisenschürhaken"] = {
139749,
},
["Übungsprojekt: Geistereisenhaken"] = {
139750,
},
["Übungsprojekt: Geistereisenspachtel"] = {
139751,
},
["Übungsprojekt: Dekorative Löffel"] = {
139753,
},
["Übungsprojekt: Geistereisenspaten"] = {
139754,
},
["Übungsprojekt: Geistereisennadeln"] = {
139755,
},
["Übungsprojekt: Geistereisenfass"] = {
139756,
},
["Übungsprojekt: Geistereisensäge"] = {
139757,
},
["Megaeras Zorn"] = {
139758,
139765,
139816,
139817,
139818,
139819,
139820,
139821,
},
["Übungsprojekt: Geistereisendraht"] = {
139759,
},
["Übungsprojekt: Geistereisentopf"] = {
139760,
},
["Übungsprojekt: Geistereisentassen"] = {
139761,
},
["Übungsprojekt: Geistereisenschalen"] = {
139762,
},
["Übungsprojekt: Geistereisenglocken"] = {
139763,
},
["Übungsprojekt: Geistereisenkiste"] = {
139764,
},
["Latente Energie"] = {
139766,
182008,
188908,
1239675,
},
["Fischtrank werfen"] = {
139768,
},
["Sturmtruhe öffnen"] = {
139770,
},
["Banner des Mantisreiches"] = {
139773,
139775,
139776,
},
["Steinschmettern"] = {
139777,
213577,
213578,
216124,
216189,
289004,
351862,
357136,
357137,
357138,
357139,
},
["Uralter Harzspender"] = {
139779,
},
["Die alte Gottesanbeterin"] = {
139780,
},
["Inaktiver Schallsignalgeber"] = {
139781,
},
["Überreste eines Getreuen"] = {
139782,
},
["Mantislampe"] = {
139783,
},
["Pollensammler"] = {
139784,
},
["Kypariharzbehälter"] = {
139785,
},
["Himmelshäscher der Mantis"] = {
139786,
},
["Schallimpulsgenerator"] = {
139787,
},
["Statue Chest Summon"] = {
139793,
},
["Wildes Schmettern"] = {
139795,
139796,
139797,
150753,
1298922,
1298924,
1298933,
},
["Flammenkachel"] = {
139799,
250450,
250452,
298301,
},
["Wolkenkachel"] = {
139800,
250459,
250460,
330751,
464063,
},
["Blitzkachel"] = {
139801,
250456,
250457,
298303,
},
["Pfeilkachel"] = {
139802,
298296,
},
["Saurok Treasure Summon"] = {
139813,
},
["Sit"] = {
139814,
149278,
149279,
},
["Triumphales Brüllen"] = {
139815,
140920,
140921,
203712,
354405,
},
["Was riecht denn hier so?"] = {
139825,
},
["Angst und Anima"] = {
139826,
},
["Zao'cho der Hinterhältige"] = {
139827,
},
["Ton, Steine, Sterben"] = {
139828,
},
["Augen des Donnerkönigs"] = {
139829,
},
["Requiem für eine Königin"] = {
139831,
},
["Gefrorene Faust"] = {
139837,
},
["Arktischer Frost"] = {
139841,
139842,
139843,
139844,
},
["Geld werfen"] = {
139849,
},
["Teleport All to Depths"] = {
139852,
},
["Eisige Sturzflut"] = {
139857,
139866,
139870,
139889,
139890,
140213,
},
["Zusammenbrauen"] = {
139871,
139874,
},
["Player Farm - Summon Squatting Virmen (Stunned)"] = {
139879,
},
["Mod Scale -10% [DNT]"] = {
139880,
},
["Autsch!"] = {
139882,
423654,
1215576,
},
["Reduce Critical Strike Damage"] = {
139883,
},
["Increased PVP Power (2H PVP Weapon Budget) Tyrannical Elite"] = {
139891,
},
["Master Plow Effect - Occupied Soil"] = {
139892,
},
["Player Farm - Criteria Debug - 00 All Occupied Soil"] = {
139893,
},
["Thermalstoß"] = {
139894,
},
["Player Farm - Reverse Cast Summon Squatting Virmen (Stunned)"] = {
139896,
},
["Virmen Dust Puff"] = {
139897,
},
["Player Farm - Summoned Demon Aura Removed"] = {
139905,
},
["Player Farm - Occupied Soil Ping (Stunned)"] = {
139906,
},
["Sha Boss Cosmetic Missile"] = {
139907,
},
["Sha Boss Stalker Cosmetic"] = {
139908,
},
["Weekly 5-Man Boss Tracking Quest"] = {
139912,
},
["Thermodynamik"] = {
139913,
},
["[DND] Pierre"] = {
139915,
},
["Bauer Yoon herbeirufen"] = {
139916,
},
["Thermale Expansion"] = {
139917,
139921,
139971,
},
["[DND] Pierre 1"] = {
139918,
},
["Zielgerichtet: Materientausch"] = {
139919,
},
["[DND] Pierre 2"] = {
139920,
},
["[DND] Summon Basic Campfire - Pierre"] = {
139929,
},
["[DND] Despawn Basic Campfire - Pierre"] = {
139930,
},
["Knöchelreißer der Zandalari"] = {
139932,
},
["Fußschlitzer der Zandalari"] = {
139933,
},
["Zehenknabberer der Zandalari"] = {
139934,
},
["Intro Scene Prevention Aura"] = {
139935,
},
["Hydrenraserei"] = {
139942,
},
["Summon Stern Eye Wrapper [DNT]"] = {
139946,
},
["Anim Replacement: Swim/Fly -> Walk"] = {
139950,
},
["Linker Rückstoß"] = {
139953,
},
["Rechter Rückstoß"] = {
139954,
},
["Timed Run Started Spell"] = {
139955,
},
["Thunder Forged Spear Cosmetic Sparkles"] = {
139956,
},
["Blitzlanze verzaubern"] = {
139959,
},
["Hozen Faction Set, Hated"] = {
139962,
},
["Überwältigende Dunkelheit"] = {
139964,
181614,
181615,
181616,
252909,
353040,
353491,
359932,
1286258,
1286263,
1286264,
},
["Klangglöckchensamen auswerfen"] = {
139975,
},
["Schlangenwurzsamen auswerfen"] = {
139977,
},
["Rätselhafte Samen auswerfen"] = {
139978,
},
["Magieknollensamen auswerfen"] = {
139981,
},
["Scherwindkaktussamen auswerfen"] = {
139983,
},
["Dest Facing Targeting Primer"] = {
139985,
},
["Raptorblattsamen auswerfen"] = {
139986,
},
["See Anduin's Cane in Mason's Folly"] = {
139988,
},
["See Anduin at Mason's Folly"] = {
139989,
},
["Schröpfendes Sha beschwören"] = {
139990,
},
["Diffusion"] = {
139991,
139992,
139993,
139994,
209725,
209831,
209832,
209838,
209841,
},
["Mason's Folly Finale Event"] = {
139999,
},
["Begrenzte Zeit"] = {
140000,
},
["Blitzlanze halten"] = {
140004,
},
["Scenario Completion Blackout Aura"] = {
140005,
},
["Schatzsaurok beschwören"] = {
140008,
},
["Plötzlich: ein Schatzsaurok!"] = {
140009,
},
["Ewiger Schlaf"] = {
140011,
339372,
},
["Blitzlanzenstoß"] = {
140012,
},
["Al'chukla Credit"] = {
140015,
},
["Weggesteckte Blitzlanze"] = {
140017,
},
["Geladener Strahl"] = {
140018,
473178,
},
["Charged Beam (Right Hand)"] = {
140020,
},
["Amboss Klickdummy"] = {
140027,
},
["Arcane Amplifier Visual"] = {
140028,
},
["Hydragröße"] = {
140029,
},
["Schwere Ketten"] = {
140030,
140032,
299059,
340100,
},
["Pet Saver Aura"] = {
140033,
145318,
},
["Ji-Kun Pet Saver Area Triggers [DNT]"] = {
140035,
140037,
},
["Clear Phase"] = {
140038,
},
["Malfunctioning Arcane Amplifier Visual"] = {
140039,
},
["Pracht des Leders"] = {
140040,
},
["Pracht der Schuppen"] = {
140041,
},
["Defekter Arkanverstärker"] = {
140042,
140045,
},
["Blitzschlag - Baum"] = {
140043,
},
["Schlangenherz"] = {
140050,
},
["Cinders Backup"] = {
140053,
},
["Summon Player Mount"] = {
140056,
140093,
140119,
140126,
},
["Teleport zur Insel des Donners"] = {
140059,
140125,
},
["Bergkristall"] = {
140060,
},
["Electric Discharge Visual"] = {
140061,
},
["Himmlische Wiederherstellung"] = {
140065,
},
["Feurige Hand"] = {
140066,
},
["Teleport zum Friedhof"] = {
140072,
},
["Krone der Himmel - Erschaffung"] = {
140073,
},
["Missionsgebietwarnung"] = {
140078,
},
["Berserkerrausch"] = {
140079,
158986,
159001,
159002,
159004,
159009,
159028,
159029,
159055,
160460,
163180,
163823,
170208,
170211,
},
["Feurige Geschosse"] = {
140083,
},
["Linker Rückstoß (außen)"] = {
140085,
},
["Rechter Rückstoß (außen)"] = {
140086,
},
["Mission Bounds Protection"] = {
140089,
140792,
},
["Summon Boardgame Event Bunny"] = {
140091,
},
["Infizierte Krallen"] = {
140092,
140094,
158498,
167571,
},
["Stairway Action Trigger Delay"] = {
140096,
},
["Summon Intro Scene"] = {
140097,
140130,
142541,
146710,
},
["Teleport ins Düstermoor"] = {
140099,
140756,
},
["Thunder Forged Spear Cosmetic (Lightning Strikes)"] = {
140100,
},
["Lightning Strike (Cosmetic)"] = {
140101,
140507,
140527,
140540,
140678,
140681,
140857,
},
["See Anduin Upstairs"] = {
140104,
},
["Zorn der Zandalari"] = {
140108,
},
["Zufälligen Amboss aktivieren"] = {
140111,
},
["Barrierenhaltung"] = {
140117,
},
["Defender Self Stun DND"] = {
140120,
},
["Sich verraten"] = {
140131,
140133,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Zanzas Lebensfunke"] = {
140142,
},
["Insigne des Sonnenhäscheransturms"] = {
140143,
},
["Großes Insigne des Sonnenhäscheransturms"] = {
140144,
},
["Insigne der Offensive der Kirin Tor"] = {
140145,
},
["Großes Insigne der Offensive der Kirin Tor"] = {
140147,
},
["Netherwyrm erzeugen"] = {
140151,
},
["Insigne des Shado-Pan-Vorstoßes"] = {
140152,
},
["Summon Zandalari Rider"] = {
140153,
},
["Kummerblütengift"] = {
140154,
},
["Force Cast - Summon Zandalari Rider"] = {
140155,
},
["Lei Shens Grabbeigaben aufschließen"] = {
140156,
},
["Shoot - Zandalari Mount"] = {
140157,
},
["Shoot - Zandalari Troll"] = {
140158,
},
["Übungsprojekt: Geistereisenspitzhacken"] = {
140165,
},
["Übungsprojekt: Geistereisenrahmen"] = {
140166,
},
["Übungsprojekt: Geistereisenpfannen"] = {
140167,
},
["Übungsprojekt: Geistereisenstatue"] = {
140168,
},
["Create Tile Trap Area Trigger"] = {
140170,
140786,
298298,
},
["Loot Room Completion Area"] = {
140172,
},
["Bonus Burial Trove Key"] = {
140174,
},
["Create Shan'ze Ritual Stones"] = {
140175,
},
["Create Shan'ze Ritual Stones Timer"] = {
140176,
},
["Netherstachel"] = {
140178,
203593,
211476,
211478,
246090,
246091,
246092,
},
["Reißender Sturm"] = {
140180,
},
["Prächtige Balgtasche"] = {
140185,
},
["Bridge Event"] = {
140186,
},
["Summon Image of Wrathion"] = {
140195,
},
["Wrathion's Wings"] = {
140197,
140520,
},
["Fluch des Steins"] = {
140207,
182131,
224563,
259817,
369365,
},
["Windbrand"] = {
140208,
218519,
1246227,
},
["Wrathion Comment"] = {
140214,
},
["Donnernder Schlag"] = {
140220,
140221,
140224,
140225,
153599,
255630,
265496,
265497,
265512,
265519,
273748,
273750,
273751,
273756,
273757,
281100,
},
["Erschütterung"] = {
140222,
140223,
153673,
265709,
1214893,
1310321,
},
["Großes Belobigungsabzeichen der Offensive der Kirin Tor"] = {
140226,
},
["Großes Belobigungsabzeichen des Sonnenhäscheransturms"] = {
140228,
},
["Großes Belobigungsabzeichen des Shado-Pan-Vorstoßes"] = {
140235,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
