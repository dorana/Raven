local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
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
["Archibugio a Raggio"] = {
135967,
},
["Ammaliamento Kromthar"] = {
135968,
},
["Ammaliamento Nazgrim"] = {
135969,
},
["General Trigger 11 to Valve Bunny"] = {
135988,
},
["General Trigger 12 to Valve Bunny"] = {
135989,
},
["Increased Intellect 550"] = {
136002,
},
["Increased Agility 550"] = {
136003,
},
["Increased Strength 550"] = {
136004,
},
["Trap Randomizer"] = {
136005,
},
["Cosmetic - Putting Out Fires"] = {
136006,
},
["Cosmetic - Putting Out Fires Backpack"] = {
136007,
},
["Intro Scene"] = {
136027,
137570,
199357,
225150,
228719,
236522,
240155,
},
["Meter Visual Level 2"] = {
136034,
},
["Meter Visual Level 3"] = {
136035,
},
["Cancel Intro Scene"] = {
136039,
},
["Creazione Succo di Rospo"] = {
136040,
},
["Sargerei Disguise: Cancel"] = {
136041,
},
["Play Scene: Arcane Trail Path"] = {
136043,
},
["Pozza Mutagena"] = {
136049,
},
["Sangue Deforme"] = {
136050,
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
["Ammaliamento Rivett"] = {
136078,
},
["Ammaliamento Kiryn"] = {
136079,
},
["Ammaliamento Shokia"] = {
136080,
},
["Ferite Squarciate"] = {
136081,
},
["Ago e Filo"] = {
136083,
},
["Percezione Debolezza"] = {
136084,
183052,
},
["Protezione del Vapore"] = {
136085,
},
["Grazia dell'Arciere"] = {
136086,
},
["Cuore Caldo"] = {
136087,
252096,
},
["Mira Sanguinaria"] = {
136088,
174410,
175633,
256037,
256038,
256039,
256044,
256846,
321460,
},
["Vista Arcana"] = {
136089,
180443,
227080,
305022,
},
["Spirito del Curatore"] = {
136090,
},
["Valore Potente"] = {
136091,
},
["Resistenza Superiore"] = {
136092,
},
["Cautela"] = {
136102,
136105,
197957,
350238,
350271,
350523,
457399,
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
["Fiore Cremisi"] = {
136122,
},
["Alliance Banner Visual"] = {
136126,
},
["Horde Banner Visual"] = {
136127,
},
["Evocazione: Nebbia Cremisi"] = {
136128,
},
["Evocazione: Nebbia Gialla"] = {
136129,
},
["Evocazione: Nebbia Azzurra"] = {
136130,
},
["Parachute Backpack"] = {
136133,
},
["Auto Fire"] = {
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
["Invito Macchiato di Sangue"] = {
136149,
},
["Congelamento Ciclone"] = {
136153,
},
["Aculeo Corrosivo"] = {
136154,
},
["Ciclone Infuocato"] = {
136159,
},
["Grifone Grande"] = {
136163,
},
["Viverna Grande"] = {
136164,
},
["Happiness Cosmetic"] = {
136169,
},
["Armatura d'Ambra"] = {
136174,
},
["Rappresaglia d'Ambra"] = {
136175,
},
["Vista Debole"] = {
136181,
},
["Sinapsi Migliorate"] = {
136182,
},
["Sinapsi Offuscate"] = {
136183,
},
["Ossa Robuste"] = {
136184,
},
["Ossa Fragili"] = {
136185,
},
["Mente Lucida"] = {
136186,
160424,
160678,
},
["Mente Annebbiata"] = {
136187,
307784,
},
["Dardo di Sabbia"] = {
136189,
136190,
138739,
138740,
141264,
258139,
261920,
418605,
418607,
},
["Trigger Creature Despawn Actions [NO NOT LOCALIZE]"] = {
136191,
},
["Fulmine Arcuato"] = {
136193,
136198,
136199,
136224,
136226,
138434,
138435,
138473,
139106,
303127,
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
["Mutazione Primordius"] = {
136203,
137060,
},
["Sacche Ventrali"] = {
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
["Vescica di Gas"] = {
136215,
},
["Spine Acide"] = {
136218,
},
["Jade Guardian Reset Check"] = {
136223,
},
["Ghiandole Patogene"] = {
136225,
},
["Patogeno Instabile"] = {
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
["Incremento Metabolico"] = {
136245,
458915,
},
["Pustole Eruttive"] = {
136246,
},
["Eruzione Pustola"] = {
136247,
136248,
136249,
140499,
351094,
352095,
},
["Piattaforma Labirintica di Durumu"] = {
136251,
136315,
},
["Legendary Events Cleanup Spell [INTERNAL ONLY]"] = {
136262,
},
["Onore +250"] = {
136267,
},
["Occhio della Serpe Risplendente"] = {
136269,
},
["Occhio della Serpe Lucente"] = {
136270,
},
["Occhio della Serpe Caparbio"] = {
136272,
},
["Occhio della Serpe Teso"] = {
136273,
},
["Occhio della Serpe dell'Assassino"] = {
136274,
},
["Occhio della Serpe Misterioso"] = {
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
["Richiamo di Tortos"] = {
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
["Spegnimento Torcia della Forza"] = {
136312,
},
["Riaccensione Torcia della Forza"] = {
136313,
},
["Brawl Sound - Alliance, Pre-Fight (DNT)"] = {
136328,
},
["Brawl Sound - Horde, Fight (DNT)"] = {
136329,
},
["Lumbering Charge"] = {
136335,
145077,
183801,
},
["Nova ad Arco"] = {
136338,
149180,
},
["Scudo Statico"] = {
136341,
136342,
136343,
},
["Apertura Cancello"] = {
136344,
271375,
324721,
430561,
},
["Guided Missile"] = {
136348,
136352,
},
["Flaming Head Visuals"] = {
136354,
},
["Esplosione Testa Fiammeggiante"] = {
136356,
136365,
},
["Flaming Head Periodic"] = {
136369,
},
["Scared Pterodactyl Aura"] = {
136371,
},
["Dardo Rimbalzante Rimbalzato"] = {
136373,
},
["Reputazione con Hozen della Foresta"] = {
136375,
},
["Tocco della Lama Rituale"] = {
136377,
},
["Bonus di Nalak"] = {
136381,
},
["Bottino di Nalak"] = {
136382,
},
["Evocazione: Teste Fiammeggianti"] = {
136387,
},
["Fronteggia Personaggio Casuale"] = {
136393,
140764,
140772,
141064,
},
["Attivatore Dardo Rimbalzante"] = {
136397,
},
["Seconda Possibilità di Taradormi"] = {
136399,
},
["Urlacieli Corazzato"] = {
136400,
},
["Manipolazione dei Mogu"] = {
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
["Anima di Gara'jal"] = {
136423,
},
["Metamorfosi: Caprone"] = {
136426,
136794,
},
["Kirin Tor Perimeter Ward Area Trigger Aura"] = {
136427,
},
["Kirin Tor Perimeter Ward Player Ping"] = {
136430,
},
["Occhi del Kirin Tor"] = {
136432,
},
["Carica Guardia Perimetrale del Kirin Tor"] = {
136436,
},
["Folgore Potenziata"] = {
136438,
136607,
},
["Kirin Tor Perimeter Ward Despawn Ping"] = {
136440,
},
["Evocazione: Cornofurente"] = {
136443,
296977,
300562,
},
["Carica del Cornofurente"] = {
136444,
136649,
295093,
295094,
},
["Balzo del Saurok"] = {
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
["Pelle del Saurok"] = {
136461,
},
["Prole di Horridon"] = {
136471,
},
["Tiro di Contrasto"] = {
136473,
142699,
147362,
173892,
240569,
426240,
},
["Fendente Ardente"] = {
136475,
251473,
447395,
1264093,
},
["Taglio di Fusione"] = {
136478,
},
["Grimorio Vorticoso"] = {
136484,
},
["Twisted Spirit Charge at Summoner"] = {
136485,
},
["Detonazione dello Spirito"] = {
136486,
},
["Totem dell'Esplosione Fulminante"] = {
136487,
160854,
160864,
},
["Reverse Cast Twisted Spirit Summon"] = {
136488,
},
["Gigantosauro Legato"] = {
136496,
136497,
136499,
136529,
260709,
290895,
},
["Bardatura del Gigantosauro"] = {
136503,
},
["Destriero dell'Oltretomba"] = {
136505,
},
["Distorsione dello Spirito"] = {
136506,
140433,
258689,
259075,
259228,
},
["Portale Oscuro"] = {
136508,
1266028,
},
["Libertà!"] = {
136510,
170624,
264137,
},
["Maledizione della Confusione"] = {
136512,
136513,
},
["Jump to Nest Edge"] = {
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
["Evocazione: Schiavo Saurok"] = {
136527,
},
["Arma Conflagrata"] = {
136528,
136538,
},
["Pozione"] = {
136533,
396981,
},
["Urto dello Scarafaggio di Ihgaluk"] = {
136535,
},
["Ihgaluk Roach Aura"] = {
136536,
},
["Attacco Manichino"] = {
136537,
},
["Trasporto Uovo"] = {
136540,
158066,
298895,
},
["Ispirazione del Tenente"] = {
136542,
},
["Evocazione: Fulmine Globulare"] = {
136543,
},
["Altar Destroyed Burst Visual"] = {
136545,
},
["Fetid Meat Pile Visual"] = {
136547,
},
["Vincolo al Feticcio"] = {
136549,
136551,
},
["Zandalari Altar Destruction Effect"] = {
136550,
},
["Evocazione: Vermi del Sangue"] = {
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
["Sudicio"] = {
136563,
136565,
136571,
142661,
324190,
},
["Zandalari Altar 3 Credit"] = {
136567,
},
["Emissione Sporcizia"] = {
136568,
136595,
},
["Dardo Congelato"] = {
136572,
136573,
},
["Spira dello Spirito"] = {
136578,
},
["Raggio dell'Anima"] = {
136580,
136924,
192474,
231203,
232645,
245286,
250751,
},
["Folgore dell'Anima"] = {
136581,
},
["Cilindro di Lunacupa"] = {
136583,
},
["Kill Credit: Direhorn vs Devilsaur"] = {
136588,
},
["Richiamo: Ripi"] = {
136597,
},
["Sporcizia Vibrante Élite"] = {
136598,
},
["Cappello da Pesca di Lunacupa"] = {
136600,
},
["Abbandono Bandiera"] = {
136601,
},
["Sguardo Severo"] = {
136603,
136616,
136618,
136619,
},
["Sottomissione Pterodattilo"] = {
136605,
136631,
},
["Guardia dei Predatori del Sole"] = {
136608,
},
["Sunreaver Perimeter Ward Player Ping"] = {
136609,
},
["Sunreaver Perimeter Ward Despawn Ping"] = {
136610,
},
["Carica Guardia Perimetrale dei Predatori del Sole"] = {
136611,
},
["Sunreaver Perimeter Ward Area Trigger Aura"] = {
136612,
},
["Baruffa del Sauro"] = {
136613,
},
["Sparizione Cadaveri"] = {
136624,
},
["Rabbia Tormentata"] = {
136625,
183418,
1300590,
},
["Mantello dei Predatori del Sole"] = {
136626,
136627,
136628,
136629,
136635,
137123,
},
["Give Pterodactyl Participant Quest Credit"] = {
136633,
},
["Loa della Ferocia"] = {
136638,
},
["Loa delle Composizioni"] = {
136642,
},
["Ihgaluk Alfa"] = {
136643,
},
["Veleno Vivente"] = {
136645,
136646,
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
["Venomous Effusion Cosmetic Aura"] = {
136647,
},
["Liberazione Loa"] = {
136648,
},
["Canalizzazione sul Prigioniero"] = {
136650,
},
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["Ricarica Condensatore"] = {
136652,
},
["Carica Squarciante"] = {
136653,
136654,
164641,
164643,
168186,
168187,
175917,
175918,
175919,
175923,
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
["Timore dell'Occhio della Sentinella"] = {
136655,
},
["Soul Rides Vehicle"] = {
136660,
},
["Soul Shock: Reverse"] = {
136661,
},
["Condensatore Sovraccarico"] = {
136667,
},
["Spirit Claws Area Aura"] = {
136672,
},
["Condensatore Esaurito"] = {
136674,
},
["Artigli Spirituali"] = {
136676,
},
["Obnubilazione"] = {
136679,
},
["Alla Muraglia"] = {
136684,
},
["Evocazione: Pipistrelli"] = {
136685,
136686,
},
["Loto Lunare"] = {
136690,
136714,
136721,
137191,
137192,
452921,
},
["Elettrificazione"] = {
136691,
136693,
137892,
137895,
137896,
137897,
137901,
140139,
217344,
217352,
247542,
250078,
294239,
297861,
304746,
304747,
},
["Catene Elettrificate"] = {
136695,
},
["Cancel Mogu Manipulation on Death"] = {
136703,
},
["Evocazione: Macerie del Cimitero"] = {
136705,
},
["Abominio Incontrollato"] = {
136709,
},
["Piaga Letale"] = {
136710,
},
["Evocazione: Antenati Risorti"] = {
136715,
},
["Ruggito dell'Oltretomba"] = {
136716,
},
["Luce Solare Fiammeggiante"] = {
136719,
},
["Spore Soporifere"] = {
136722,
1292223,
},
["Urlacieli Spaventato"] = {
136726,
},
["Impeto Fantasma"] = {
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
["Impeto del Dinosauro Fantasma"] = {
136733,
136734,
136745,
},
["Rottura Offerte degli Zandalari"] = {
136735,
},
["Runa della Tempesta"] = {
136737,
},
["Doppia Spazzata"] = {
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
["Catene Fulminanti - Braccio Sinistro"] = {
136746,
},
["Brandello di Saurok"] = {
136747,
138398,
},
["Loa Possente"] = {
136749,
136931,
},
["Shackles - Right Arm"] = {
136750,
},
["Raffica Cosmica"] = {
136752,
136768,
137164,
137749,
411302,
1260286,
1260290,
1260301,
1260306,
1260741,
1263393,
1263614,
1263632,
},
["Rubanima"] = {
136754,
136756,
136757,
136758,
160590,
166353,
214934,
257226,
1297627,
1297628,
1297629,
},
["Morte del Colosso Divino"] = {
136755,
},
["Impatto Carica del Cornofurente"] = {
136759,
},
["Guerriero Cittadino"] = {
136760,
},
["Cornofurente Inarrestabile"] = {
136762,
},
["Idolo del Collegamento Spirituale"] = {
136764,
},
["Perforazione Tripla"] = {
136767,
138768,
260610,
},
["Pozione degli Zandalari"] = {
136772,
},
["Ferocia del Giaguaro"] = {
136775,
},
["Velocità del Giaguaro"] = {
136777,
},
["Furtività del Giaguaro"] = {
136778,
},
["Stella"] = {
136783,
352840,
453932,
},
["JZ TEST - Path Area Trigger"] = {
136785,
},
["Richiamo del Tuono"] = {
136789,
137984,
137997,
191493,
260068,
260897,
263540,
263544,
263563,
263600,
263603,
334564,
334566,
334568,
378241,
421740,
},
["Emancipazione Arcana"] = {
136792,
136798,
136804,
},
["Cura Preistorica"] = {
136797,
138770,
259417,
},
["Sewer Shark Spawn Spell"] = {
136802,
},
["Allarme Bestia da Guerra"] = {
136803,
136805,
},
["Carica della Bestia da Guerra"] = {
136809,
},
["Ammaliamento Urlacieli"] = {
136810,
},
["Evocazione: Basilisco"] = {
136811,
217612,
361074,
},
["Puzza di Carne"] = {
136816,
136818,
},
["Grido Bestiale"] = {
136817,
},
["Sciame di Sauridi!"] = {
136820,
},
["Lancia della Folgore"] = {
136828,
},
["SPLASH!"] = {
136831,
},
["Veleno di Sauride"] = {
136832,
271876,
},
["Spear Mouth Visual"] = {
136834,
},
["Jump to Gronn Jump Point"] = {
136835,
},
["Maligno"] = {
136840,
366853,
396070,
},
["Esplosione di Melma"] = {
136841,
193938,
266023,
},
["Impatto Vigoroso"] = {
136844,
},
["Frusta di Fulmini"] = {
136845,
136846,
136850,
137499,
201097,
201099,
201100,
201101,
201308,
212014,
212015,
},
["Quicksilver Area Trigger"] = {
136849,
},
["Sguardo Letale"] = {
136854,
},
["Summon Saurok Add"] = {
136858,
},
["Piastre Rinforzate Riflettenti"] = {
136865,
},
["Doppia Percossa"] = {
136866,
137328,
137330,
139973,
139976,
},
["Venti Impetuosi Violenti"] = {
136867,
136869,
136876,
136877,
136879,
136889,
},
["Scudo Possente"] = {
136868,
},
["Urto di Coda"] = {
136870,
1283467,
},
["Lightning Rod Summon Cosmetic"] = {
136873,
},
["Trasformazione Parafulmine"] = {
136874,
},
["Evocazione: Parafulmine"] = {
136875,
},
["Sprofondato"] = {
136878,
204195,
},
["Spoglie di Pandaria"] = {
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
["Evocazione: Tomba di Ghiaccio"] = {
136893,
136929,
},
["Lame Ricoperte di Argentovivo"] = {
136897,
},
["Create Shockwave - Center"] = {
136900,
},
["Assalto Gelido"] = {
136903,
136904,
136910,
136911,
378873,
},
["Attacco Turbinante"] = {
136905,
136906,
},
["Create Shockwave - Left"] = {
136907,
},
["Create Shockwave - Right"] = {
136908,
},
["Incanto di Gura"] = {
136909,
},
["Generazione Argentovivo"] = {
136912,
},
["Raccolta Camminatore Velenoso"] = {
136915,
},
["Pick Target For Ground and Pound"] = {
136916,
},
["Create Shockwave - Leftmost"] = {
136920,
},
["Create Shockwave - Rightmost"] = {
136921,
},
["Frostbite Screen Effect"] = {
136926,
},
["Rimozione Tombe"] = {
136927,
},
["Spostamento d'Anima"] = {
136930,
136947,
},
["Nearby Players"] = {
136936,
},
["Cattura dell'Anima"] = {
136945,
},
["Sbranato"] = {
136946,
},
["HMC Dummy Effect Demon Creator 2"] = {
136949,
},
["Lancio dello Strisciatore"] = {
136950,
},
["Anello dell'Anima"] = {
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
["Lancio dell'Invocatore delle Bestie"] = {
136963,
},
["Sovraccarico Calderone Traboccante"] = {
136965,
},
["Calderone Esplosivo"] = {
136966,
},
["Loot Pterodactyl Hatchling Ping"] = {
136968,
},
["Cristallo Risonante"] = {
136970,
147055,
},
["Spirito Interiore"] = {
136972,
},
["See Spirits Within (Mod Aura Vision 1)"] = {
136973,
},
["Scomparsa Sole"] = {
136975,
},
["Ruggito di Libertà"] = {
136976,
},
["Infusione del Sangue"] = {
136980,
143294,
151116,
151118,
164669,
164670,
164671,
164672,
164673,
164674,
169500,
202017,
202018,
202020,
252215,
1293969,
1298484,
},
["Luna"] = {
136982,
},
["Infusione di Loa"] = {
136988,
},
["Cura dell'Ombra"] = {
136993,
310842,
},
["Evocazione: Costrutto Disattivato"] = {
136994,
137688,
},
["Mutageno Mortale"] = {
136995,
},
["Evocazione: Costrutto Sepolto"] = {
136996,
137672,
},
["Evocazione: Costrutto Malfunzionante"] = {
136997,
137701,
},
["Evocazione: Costrutto Scarico"] = {
136998,
137695,
},
["Occhio Ardente Individuato"] = {
137002,
},
["Scomparsa Luna"] = {
137003,
},
["Cavaliere della Morte"] = {
137005,
205352,
462062,
},
["Cavaliere della Morte (Gelo)"] = {
137006,
},
["Cavaliere della Morte (Empietà)"] = {
137007,
},
["Cavaliere della Morte (Sangue)"] = {
137008,
},
["Druido"] = {
137009,
226997,
233340,
302329,
462069,
},
["Druido (Guardiano Ferino)"] = {
137010,
},
["Druido (Aggressore Ferino)"] = {
137011,
},
["Druido (Rigenerazione)"] = {
137012,
},
["Druido (Equilibrio)"] = {
137013,
},
["Cacciatore"] = {
137014,
226996,
295682,
462080,
},
["Cacciatore (Affinità Animale)"] = {
137015,
},
["Cacciatore (Precisione di Tiro)"] = {
137016,
},
["Cacciatore (Sopravvivenza)"] = {
137017,
},
["Mago"] = {
137018,
226995,
462084,
},
["Mago (Fuoco)"] = {
137019,
},
["Mago (Gelo)"] = {
137020,
},
["Mago (Arcano)"] = {
137021,
},
["Monaco (Mastro Birraio)"] = {
137023,
},
["Monaco (Misticismo)"] = {
137024,
},
["Monaco (Impeto)"] = {
137025,
},
["Paladino"] = {
137026,
205358,
226994,
462092,
},
["Paladino (Castigo)"] = {
137027,
412314,
},
["Paladino (Protezione)"] = {
137028,
},
["Paladino (Sacro)"] = {
137029,
},
["Sacerdote"] = {
137030,
226993,
462097,
},
["Sacerdote (Sacro)"] = {
137031,
},
["Sacerdote (Disciplina)"] = {
137032,
},
["Sacerdote dell'Ombra"] = {
137033,
},
["Ladro"] = {
137034,
226989,
462103,
472910,
},
["Ladro (Scaltrezza)"] = {
137035,
316590,
},
["Ladro Fuorilegge"] = {
137036,
462104,
1256947,
},
["Ladro (Assassinio)"] = {
137037,
},
["Sciamano"] = {
137038,
226987,
462106,
},
["Sciamano (Rigenerazione)"] = {
137039,
},
["Sciamano (Elementale)"] = {
137040,
},
["Sciamano (Potenziamento)"] = {
137041,
},
["Stregone"] = {
137042,
157902,
157903,
226977,
462112,
462481,
},
["Stregone (Afflizione)"] = {
137043,
},
["Stregone (Demonologia)"] = {
137044,
},
["Sovraccarico Condotti"] = {
137045,
137073,
137146,
137150,
138032,
139872,
},
["Stregone (Distruzione)"] = {
137046,
},
["Guerriero"] = {
137047,
205410,
226978,
299981,
452193,
458015,
458018,
462116,
},
["Guerriero (Protezione)"] = {
137048,
},
["Guerriero (Armi)"] = {
137049,
299985,
},
["Guerriero (Furia)"] = {
137050,
},
["Primordius Proximity Check"] = {
137051,
137052,
},
["Occhio Cieco Individuato"] = {
137053,
},
["Occhio Gelido Trovato"] = {
137054,
},
["Distruzione Giara d'Anime"] = {
137063,
245409,
},
["Primordius Intro Cosmetic"] = {
137064,
},
["Giara d'Anime"] = {
137065,
},
["Infusione di Vita"] = {
137068,
199380,
},
["Recupero Lancia"] = {
137070,
137072,
},
["Lancia Rotante"] = {
137077,
137079,
162055,
162057,
162058,
},
["Arcane Orb - Visual"] = {
137078,
},
["Test Spell 2"] = {
137080,
193646,
256466,
},
["Calore Corporeo"] = {
137084,
},
["Nebbie"] = {
137086,
},
["Occhio Pallido Trovato"] = {
137089,
},
["Evocazione: Nebbia Pallida"] = {
137090,
},
["Invisibilità Nebbia Pallida"] = {
137092,
},
["Spirito Irrequieto"] = {
137093,
137094,
146317,
467006,
467224,
468414,
1215055,
},
["Squarcio del Velo"] = {
137095,
341274,
341275,
1245483,
},
["Mod Scale 10%"] = {
137098,
},
["Vincolo dell'Acqua"] = {
137099,
137100,
287927,
},
["Shipyard Progression Scenario - Night Skybox"] = {
137101,
},
["Luce Violenta"] = {
137103,
137104,
137152,
},
["IoTK - Mines/Forge - Itoka Encounter - Ball Lightning - Create Area Trigger (NLC)"] = {
137109,
},
["Presa della Tomba"] = {
137110,
137111,
137112,
},
["Eruzione Elettrica Periodica"] = {
137113,
},
["Esca Elettrica"] = {
137114,
},
["Evocazione: Spirito Irrequieto"] = {
137116,
},
["Bocciolo di Loto Lunare"] = {
137118,
},
["Ingresso nel Sarcofago"] = {
137119,
},
["Cosmetic Black Cloud"] = {
137126,
},
["Evocazione: Spirito Prosciugante"] = {
137127,
},
["Stella Dirompente"] = {
137129,
137130,
139561,
139565,
408310,
468978,
468981,
},
["Colonna del Tuono"] = {
137132,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
},
["Evocazione: Alatonante"] = {
137136,
140559,
},
["Stato Stellare"] = {
137138,
138039,
138140,
},
["Sferzata Spirituale"] = {
137140,
137560,
1299749,
},
["Cielo Stellato"] = {
137141,
137193,
},
["Anello del Tuono"] = {
137142,
224862,
},
["Acqua Conduttiva"] = {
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
["Circuiti Sovraccarichi"] = {
137153,
137169,
137170,
137171,
137176,
140210,
},
["Fase 1 - Incontro"] = {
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
["Lancio Tonante"] = {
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
["Esplosione di Luce"] = {
137165,
191508,
194445,
197716,
228216,
235877,
251580,
358410,
427601,
427603,
1227876,
},
["Trasformazione Benedetta"] = {
137181,
137198,
137199,
},
["Generic - Despawn Persistent Area Auras (100 yards)"] = {
137182,
},
["Cielo Soleggiato"] = {
137183,
},
["Evocazione: Occhio Severo"] = {
137185,
},
["Fulmine Concentrato"] = {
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
385561,
385563,
385564,
},
["Nascondiglio Loto Lunare"] = {
137195,
},
["Riapparizione Loto Lunare"] = {
137196,
},
["Evocazione: Falco del Sangue dei Predatore del Sole"] = {
137197,
},
["Spirito Loa Benedetto"] = {
137200,
137201,
137202,
137203,
137287,
},
["Blessed Time Out Visual"] = {
137204,
},
["Fuoco e Zolfo"] = {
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
["Assemblamento Statua"] = {
137217,
},
["Cavalcatura Pterodattilo Volante"] = {
137218,
},
["Sovraccarico Fuso"] = {
137221,
},
["Floor Teleport Dummy"] = {
137222,
137234,
},
["Evocazione: Sfera del Teletrasporto Associata"] = {
137223,
},
["Trasformazione Sfera di Fulmini"] = {
137224,
},
["Trasporto Testa"] = {
137225,
},
["Summon Downward Transport Stalker"] = {
137235,
},
["Forma Preistorica"] = {
137237,
138771,
},
["Summon Upward Transport Stalker"] = {
137239,
},
["Armatura Incrinata"] = {
137240,
},
["Carica Muro"] = {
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
["Maschera Spiritica"] = {
137251,
138860,
245469,
248675,
},
["Sentinella"] = {
137254,
139808,
157609,
168430,
199130,
206817,
232176,
232185,
232398,
236348,
271783,
284720,
284721,
284727,
284728,
285846,
298200,
301410,
385438,
389539,
393504,
393505,
393506,
450369,
450387,
1253599,
1277684,
},
["Moganite Carica"] = {
137257,
},
["Force Passengers Back to Thunderwing"] = {
137258,
},
["Rilascio Moganite Carica"] = {
137259,
},
["Essenza di Vita"] = {
137262,
},
["Give Player Jump on Me Button"] = {
137264,
},
["Periodic Button Tech Applicator"] = {
137265,
},
["Voce del Re del Tuono"] = {
137270,
},
["Trasformazione Adombrata"] = {
137271,
137284,
},
["Create Zandalari Pursuers Wave 2"] = {
137272,
},
["Create Zandalari Pursuers Wave 3"] = {
137273,
},
["Tesori del Re del Tuono"] = {
137275,
},
["Sarcophagus Effect Dummy"] = {
137278,
},
["General Trigger 5 to Current Target"] = {
137279,
},
["Sepolto Vivo!"] = {
137280,
},
["Selettore Incantesimo"] = {
137281,
},
["Marchio di Taoshi"] = {
137282,
},
["Benedizione del Cornofurente"] = {
137291,
},
["Benedizione dell'Idra"] = {
137292,
},
["Benedizione del Falco"] = {
137293,
},
["Contusione Cranica"] = {
137294,
},
["Trigger Guardian Tak'u Event"] = {
137295,
},
["Beneficio Maestro"] = {
137296,
},
["Piazzamento Bomba di Mana Tattica"] = {
137297,
137487,
137489,
},
["See Tactical Mana Bomb Placement - Boat Locations"] = {
137298,
137515,
},
["Sacrificio Finale"] = {
137299,
137345,
199450,
199452,
299890,
304729,
306800,
318234,
322352,
},
["Dono Benedetto"] = {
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
["Rimozione Giorno"] = {
137308,
},
["Infiltrato all'Approdo della Tempesta"] = {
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
["Arcane Force Shield Yellow"] = {
137317,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Scale Passengers"] = {
137324,
137325,
},
["Saurok Despawn Trigger"] = {
137327,
},
["Barriera dello Spirito"] = {
137329,
273040,
},
["Bestia degli Incubi"] = {
137332,
137341,
137375,
},
["Evocazione: Spirito Guerriero Mogu"] = {
137333,
},
["Rabbia di Kros"] = {
137334,
},
["Saurok Death Trigger"] = {
137335,
},
["Esplosione Bomba di Mana Tattica"] = {
137337,
137486,
137488,
},
["Thunderstorm - Test"] = {
137343,
},
["Ira dei Loa"] = {
137344,
137347,
282736,
},
["Navi dell'Alleanza in Fiamme"] = {
137346,
},
["Remove Tak'u's Aura"] = {
137348,
},
["Remove Tak'u's Wind Buff"] = {
137349,
},
["Spirito Loa Adombrato"] = {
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
["Anima Marchiata"] = {
137359,
352316,
450629,
},
["Raccolta Oggetti"] = {
137373,
},
["Detonazione Fulmine Concentrato"] = {
137374,
139211,
},
["Lightning Field Trigger"] = {
137377,
},
["Face Breath Point"] = {
137379,
},
["Stato Guardingo"] = {
137380,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["Combo Magistrale"] = {
137384,
262107,
},
["Summon Mogu Warrior Spirit (Beam)"] = {
137386,
},
["Apparizione Guardingo"] = {
137387,
},
["Dono Adombrato"] = {
137390,
137407,
},
["Risveglio Guardinghi"] = {
137394,
},
["Oscuramento Guardinghi"] = {
137396,
},
["Ira dello Spirito"] = {
137397,
137400,
137402,
1308093,
1308125,
1308437,
1308479,
1308639,
},
["Shadowed Time Out Visual"] = {
137398,
},
["Lacrime del Sole"] = {
137404,
137405,
138744,
138745,
138746,
},
["Smascheramento Guardinghi"] = {
137406,
140128,
},
["Ventaglio di Fiamme"] = {
137408,
137409,
},
["Radiosità Accecante"] = {
137410,
137411,
137474,
137475,
139412,
155277,
155382,
155484,
1257367,
1257618,
},
["Fiamme della Passione"] = {
137412,
137414,
137415,
137416,
137417,
},
["Cometa di Ghiaccio"] = {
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
170032,
231413,
231414,
231419,
},
["Grandinata di Frecce"] = {
137424,
137509,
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
["Controllo Horridon"] = {
137433,
137442,
137443,
137444,
},
["Face Suen"] = {
137436,
137724,
},
["Ombre Ghiacciate"] = {
137439,
137440,
137725,
},
["Esplosivi Consegnati"] = {
137441,
},
["Evocazione: Globo del Controllo"] = {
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
["Ruggito Perforante"] = {
137457,
138766,
260344,
393832,
458092,
1281531,
},
["Ruggito Furente"] = {
137458,
},
["Fuoco della Serpe"] = {
137463,
137578,
},
["Ira del Cornofurente"] = {
137464,
137518,
},
["Ondate dell'Idra"] = {
137465,
},
["Raffiche del Falco"] = {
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
["Saluto dalla Giostra Cavalcabile"] = {
137471,
},
["Innervazione Tonante"] = {
137476,
137477,
},
["Stand Variation 0 Loop"] = {
137478,
},
["Fessura Fulminante"] = {
137479,
137480,
137484,
137485,
139464,
139467,
139468,
140031,
},
["Scena Esplosione Mura"] = {
137490,
},
["Inferno Nucleare"] = {
137491,
137492,
137524,
},
["Hail of Arrows Targetting"] = {
137496,
},
["Richiesta Cibo"] = {
137500,
},
["Costruzione Costrutto"] = {
137503,
},
["Decorazioni Esplosive"] = {
137505,
},
["Raggio di Fuocospirito"] = {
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
["Catena Spezzata"] = {
137522,
},
["Navi dell'Orda in Fiamme"] = {
137523,
},
["Esplosione Mura"] = {
137525,
},
["Nutrimento Pulcino"] = {
137528,
},
["Convogliamento Fulmine Concentrato"] = {
137530,
},
["Forza della Marea"] = {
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
["Vespro"] = {
137532,
137535,
148541,
148546,
232549,
236556,
259349,
},
["Evocazione: Scintilla del Potere"] = {
137538,
},
["Inizio Tornado"] = {
137540,
},
["Dardo Caricato"] = {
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
["Dardo Caricato Periodico"] = {
137543,
},
["Evocazione: Metallo Energizzato"] = {
137544,
},
["Metallo Energizzato"] = {
137545,
},
["Bersaglio Lancio Metallo Energizzato"] = {
137547,
},
["Wall Exploded: Scenario Credit"] = {
137548,
},
["Voglia di Vivere"] = {
137551,
},
["Scudo di Cristallo"] = {
137552,
137633,
137648,
},
["Bonus Undasta"] = {
137554,
},
["Overwhelming Power Visual Effect"] = {
137557,
},
["Caricamento Cristalli della Chiaroveggenza"] = {
137564,
231646,
},
["Panda Rosso"] = {
137568,
},
["Intro Scene Completion"] = {
137571,
},
["Livello Condotto"] = {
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
["Cargo Hauler"] = {
137589,
},
["Tempus Repit"] = {
137590,
},
["Attivazione Celerità"] = {
137592,
},
["Attivazione Fermezza"] = {
137594,
},
["Attivazione Cariche Assalto Folgorante"] = {
137595,
},
["Reattanza"] = {
137596,
266511,
306873,
1270724,
},
["Protezione del Re del Tuono"] = {
137598,
},
["Canalizzazione Forgia dei Fulmini"] = {
137599,
},
["Combat Dummy Count Down"] = {
137600,
},
["Controller Aura"] = {
137601,
},
["Elettrocuzione"] = {
137604,
155201,
161769,
190493,
193777,
260111,
268020,
},
["Acqua Elettrificata"] = {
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
["Terreno Infido"] = {
137614,
137629,
},
["Legion Invasion POI 1"] = {
137615,
208133,
},
["Trasformazione Ritualista"] = {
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
["Disattivazione"] = {
137622,
163144,
163163,
163346,
171796,
200763,
200774,
208370,
208371,
243086,
244026,
244027,
244028,
268240,
271965,
272438,
273247,
292785,
311672,
332145,
334072,
343731,
345358,
345360,
345362,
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
["Sovraccarico!"] = {
137632,
140973,
140974,
201434,
201436,
210538,
213896,
215428,
277473,
277474,
387977,
460582,
474419,
474430,
474432,
1300222,
},
["Sewer Entrance/Exit Visual"] = {
137634,
},
["Viaggio: Cittadella del Re del Tuono"] = {
137635,
},
["Viaggio: Ingresso delle Fogne"] = {
137636,
},
["Tempesta, Terra e Fuoco"] = {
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
229853,
229855,
229856,
229860,
229861,
229862,
231627,
236177,
236178,
236179,
411102,
},
["Anima Adombrata"] = {
137650,
},
["Ritorno Lancia"] = {
137651,
137712,
137713,
137714,
},
["Furia Battagliera"] = {
137653,
186480,
251350,
261175,
277038,
357870,
455869,
456513,
1234585,
1264036,
},
["Lancia Conficcata"] = {
137658,
},
["Esplosione di Legno"] = {
137662,
144381,
144382,
238464,
284489,
},
["Schegge di Legno"] = {
137665,
137667,
},
["Generazione Occhio di Durumu"] = {
137674,
139077,
},
["[TEST] Burst of Speed"] = {
137681,
137682,
},
["Difesa Indebolita"] = {
137683,
},
["Bersaglio Tiro Lancia"] = {
137684,
243552,
},
["Controllo Abilità"] = {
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
["Colpo d'Ascia"] = {
137732,
159137,
},
["Controllo Luce del Giorno"] = {
137738,
},
["Kill Credit: Scout Captain Daelin"] = {
137741,
},
["Sputo Arcano"] = {
137742,
137743,
1241596,
},
["Logorio Magico"] = {
137746,
},
["Elisir della Luna di Giada"] = {
137755,
},
["Schinieri d'Acciaio Infestato"] = {
137766,
},
["Copritesta d'Acciaio Infestato"] = {
137767,
},
["Stivaletti d'Acciaio Infestato"] = {
137768,
},
["Grandelmo d'Acciaio Infestato"] = {
137769,
},
["Stivali da Guerra d'Acciaio Infestato"] = {
137770,
},
["Copricapo Foderato d'Acciaio Infestato"] = {
137771,
},
["Guanti Lunghi di Scaglie Artigianali del Gladiatore Truce"] = {
137772,
},
["Elmo di Scaglie Artigianale del Gladiatore Truce"] = {
137773,
},
["Gambali Foderati di Scaglie Artigianali del Gladiatore Truce"] = {
137774,
},
["Spallacci di Scaglie Artigianali del Gladiatore Truce"] = {
137775,
},
["Fibbia dell'Atrocità Artigianale del Gladiatore Truce"] = {
137776,
},
["Fibbia della Meditazione Artigianale del Gladiatore Truce"] = {
137777,
},
["Schinieri dell'Alacrità Artigianali del Gladiatore Truce"] = {
137778,
},
["Schinieri della Meditazione Artigianali del Gladiatore Truce"] = {
137779,
},
["Bracciali dell'Abilità Artigianali del Gladiatore Truce"] = {
137780,
},
["Bracciali della Meditazione Artigianali del Gladiatore Truce"] = {
137781,
},
["Corazza Foderata Adornata Artigianale del Gladiatore Truce"] = {
137782,
},
["Guanti Adornati Artigianali del Gladiatore Truce"] = {
137783,
},
["Copritesta Adornato Artigianale del Gladiatore Truce"] = {
137784,
},
["Gambali Corazzati Adornati Artigianali del Gladiatore Truce"] = {
137785,
},
["Guardaspalle Adornati Artigianali del Gladiatore Truce"] = {
137786,
},
["Cinturone dell'Accuratezza Artigianale del Gladiatore Truce"] = {
137787,
},
["Cinturone dell'Abilità Artigianale del Gladiatore Truce"] = {
137788,
},
["Stivali da Guerra dell'Atrocità Artigianali del Gladiatore Truce"] = {
137789,
},
["Stivali da Guerra dell'Alacrità Artigianali del Gladiatore Truce"] = {
137790,
},
["Parabraccia Corazzati dell'Efficienza Artigianali del Gladiatore Truce"] = {
137791,
},
["Parabraccia Corazzati dell'Alacrità Artigianali del Gladiatore Truce"] = {
137792,
},
["Corazza a Piastre Artigianale del Gladiatore Truce"] = {
137793,
},
["Guanti Lunghi a Piastre Artigianali del Gladiatore Truce"] = {
137794,
},
["Elmo a Piastre Artigianale del Gladiatore Truce"] = {
137795,
},
["Gambali Foderati a Piastre Artigianali del Gladiatore Truce"] = {
137796,
},
["Spallacci a Piastre Artigianali del Gladiatore Truce"] = {
137797,
},
["Guanti di Pelle di Drago Artigianali del Gladiatore Truce"] = {
137809,
},
["Elmo di Pelle di Drago Artigianale del Gladiatore Truce"] = {
137810,
},
["Gambali Foderati di Pelle di Drago Artigianali del Gladiatore Truce"] = {
137811,
},
["Vesti di Pelle di Drago Artigianali del Gladiatore Truce"] = {
137812,
},
["Guardaspalle di Pelle di Drago Artigianali del Gladiatore Truce"] = {
137813,
},
["Cintura della Meditazione Artigianale del Gladiatore Truce"] = {
137814,
},
["Calzari di Cuoio Foderati della Meditazione Artigianali del Gladiatore Truce"] = {
137815,
},
["Manette della Meditazione Artigianali del Gladiatore Truce"] = {
137816,
},
["Guanti di Pelle di Kodo Artigianali del Gladiatore Truce"] = {
137817,
},
["Elmo di Pelle di Kodo Artigianale del Gladiatore Truce"] = {
137818,
},
["Gambali Foderati di Pelle di Kodo Artigianali del Gladiatore Truce"] = {
137819,
},
["Vesti di Pelle di Kodo Artigianali del Gladiatore Truce"] = {
137820,
},
["Guardaspalle di Pelle di Kodo Artigianali del Gladiatore Truce"] = {
137821,
},
["Cintura dell'Atrocità Artigianale del Gladiatore Truce"] = {
137822,
},
["Calzari di Cuoio Foderati dell'Alacrità Artigianali del Gladiatore Truce"] = {
137823,
},
["Manette dell'Abilità Artigianali del Gladiatore Truce"] = {
137824,
},
["Guanti di Dragonpelle Artigianali del Gladiatore Truce"] = {
137825,
},
["Elmo di Dragonpelle Artigianale del Gladiatore Truce"] = {
137826,
},
["Gambali Foderati di Dragonpelle Artigianali del Gladiatore Truce"] = {
137827,
},
["Vesti di Dragonpelle Artigianali del Gladiatore Truce"] = {
137828,
},
["Guardaspalle di Dragonpelle Artigianali del Gladiatore Truce"] = {
137829,
},
["Fusciacca dell'Atrocità Artigianale del Gladiatore Truce"] = {
137830,
},
["Stivali dell'Alacrità Artigianali del Gladiatore Truce"] = {
137831,
},
["Fasciature dell'Accuratezza Artigianali del Gladiatore Truce"] = {
137832,
},
["Guanti di Cuoioferro Artigianali del Gladiatore Truce"] = {
137833,
},
["Elmo di Cuoioferro Artigianale del Gladiatore Truce"] = {
137834,
},
["Gambali Foderati di Cuoioferro Artigianali del Gladiatore Truce"] = {
137835,
},
["Guardaspalle di Cuoioferro Artigianali del Gladiatore Truce"] = {
137836,
},
["Giubba di Cuoioferro Artigianale del Gladiatore Truce"] = {
137837,
},
["Guanti di Cuoiorame Artigianali del Gladiatore Truce"] = {
137838,
},
["Elmo di Cuoiorame Artigianale del Gladiatore Truce"] = {
137839,
},
["Gambali Foderati di Cuoiorame Artigianali del Gladiatore Truce"] = {
137840,
},
["Guardaspalle di Cuoiorame Artigianali del Gladiatore Truce"] = {
137841,
},
["Giubba di Cuoiorame Artigianale del Gladiatore Truce"] = {
137842,
},
["Fusciacca dell'Accuratezza Artigianale del Gladiatore Truce"] = {
137843,
},
["Stivali dell'Atrocità Artigianali del Gladiatore Truce"] = {
137844,
},
["Fasciature dell'Alacrità Artigianali del Gladiatore Truce"] = {
137845,
},
["Giubba di Cuoio Artigianale del Gladiatore Truce"] = {
137846,
},
["Guanti di Cuoio Artigianali del Gladiatore Truce"] = {
137847,
},
["Elmo di Cuoio Artigianale del Gladiatore Truce"] = {
137848,
},
["Gambali Foderati di Cuoio Artigianali del Gladiatore Truce"] = {
137849,
},
["Guardaspalle di Cuoio Artigianali del Gladiatore Truce"] = {
137850,
},
["Cinta dell'Atrocità Artigianale del Gladiatore Truce"] = {
137851,
},
["Cinta dell'Accuratezza Artigianale del Gladiatore Truce"] = {
137852,
},
["Calzari dell'Atrocità Artigianali del Gladiatore Truce"] = {
137853,
},
["Calzari dell'Alacrità Artigianali del Gladiatore Truce"] = {
137854,
},
["Polsiere Foderate dell'Alacrità Artigianali del Gladiatore Truce"] = {
137855,
},
["Polsiere Foderate dell'Accuratezza Artigianali del Gladiatore Truce"] = {
137856,
},
["Armatura Inanellata Artigianale del Gladiatore Truce"] = {
137857,
},
["Guanti Lunghi Inanellati Artigianali del Gladiatore Truce"] = {
137858,
},
["Elmo Inanellato Artigianale del Gladiatore Truce"] = {
137859,
},
["Gambiere Inanellate Artigianali del Gladiatore Truce"] = {
137860,
},
["Guardaspalle Inanellati Artigianali del Gladiatore Truce"] = {
137861,
},
["Cintura Foderata della Meditazione Artigianale del Gladiatore Truce"] = {
137862,
},
["Calzari di Maglia Foderati dell'Alacrità Artigianali del Gladiatore Truce"] = {
137863,
},
["Calzari di Maglia Foderati della Meditazione Artigianali del Gladiatore Truce"] = {
137864,
},
["Antibracci dell'Abilità Artigianali del Gladiatore Truce"] = {
137865,
},
["Antibracci della Meditazione Artigianali del Gladiatore Truce"] = {
137866,
},
["Armatura di Maglia Rinforzata Artigianale del Gladiatore Truce"] = {
137867,
},
["Guanti Lunghi di Maglia Rinforzata Artigianali del Gladiatore Truce"] = {
137868,
},
["Elmo di Maglia Rinforzata Artigianale del Gladiatore Truce"] = {
137869,
},
["Gambiere di Maglia Rinforzata Artigianali del Gladiatore Truce"] = {
137870,
},
["Guardaspalle di Maglia Rinforzata Artigianali del Gladiatore Truce"] = {
137871,
},
["Armatura Allacciata Artigianale del Gladiatore Truce"] = {
137872,
},
["Guanti Lunghi Allacciati Artigianali del Gladiatore Truce"] = {
137873,
},
["Elmo Allacciato Artigianale del Gladiatore Truce"] = {
137874,
},
["Gambiere Allacciate Artigianali del Gladiatore Truce"] = {
137875,
},
["Guardaspalle Allacciati Artigianali del Gladiatore Truce"] = {
137876,
},
["Cintura Foderata dell'Atrocità Artigianale del Gladiatore Truce"] = {
137877,
},
["Armatura di Maglia Artigianale del Gladiatore Truce"] = {
137878,
},
["Guanti Lunghi di Maglia Artigianali del Gladiatore Truce"] = {
137879,
},
["Elmo di Maglia Artigianale del Gladiatore Truce"] = {
137880,
},
["Gambiere di Maglia Artigianali del Gladiatore Truce"] = {
137881,
},
["Guardaspalle di Maglia Artigianali del Gladiatore Truce"] = {
137882,
},
["Evocazione: Essenza delle Tempeste"] = {
137883,
},
["Evocazione: Elementale del Fulmine"] = {
137885,
145000,
191716,
391410,
},
["Blood Beam Cosmetic"] = {
137886,
},
["Jeremy's Test Missile"] = {
137888,
},
["Force Cast Threat"] = {
137890,
},
["Fato Distorto"] = {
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
["Dispersione di Fulmini"] = {
137905,
},
["Cappa dell'Atrocità Artigianale del Gladiatore Truce"] = {
137907,
},
["Cappa dell'Abilità Artigianale del Gladiatore Truce"] = {
137908,
},
["Fascione dell'Atrocità Artigianale del Gladiatore Truce"] = {
137909,
},
["Fascione dell'Accuratezza Artigianale del Gladiatore Truce"] = {
137910,
},
["Fascione della Meditazione Artigianale del Gladiatore Truce"] = {
137911,
},
["Stivaletti dell'Atrocità Artigianali del Gladiatore Truce"] = {
137912,
},
["Stivaletti dell'Alacrità Artigianali del Gladiatore Truce"] = {
137913,
},
["Stivaletti della Meditazione Artigianali del Gladiatore Truce"] = {
137914,
},
["Polsiere dell'Accuratezza Artigianali del Gladiatore Truce"] = {
137915,
},
["Polsiere dell'Abilità Artigianali del Gladiatore Truce"] = {
137916,
},
["Polsiere della Meditazione Artigianali del Gladiatore Truce"] = {
137917,
},
["Drappo dell'Atrocità Artigianale del Gladiatore Truce"] = {
137918,
},
["Drappo dell'Abilità Artigianale del Gladiatore Truce"] = {
137919,
},
["Drappo della Meditazione Artigianale del Gladiatore Truce"] = {
137920,
},
["Guardamani Foderati di Seta Artigianali del Gladiatore Truce"] = {
137921,
},
["Copricapo di Seta Artigianale del Gladiatore Truce"] = {
137922,
},
["Calzoni di Seta Artigianali del Gladiatore Truce"] = {
137923,
},
["Tonaca di Seta Artigianale del Gladiatore Truce"] = {
137924,
},
["Amitto di Seta Artigianale del Gladiatore Truce"] = {
137925,
},
["Guanti di Telaluna Artigianali del Gladiatore Truce"] = {
137926,
},
["Elmo di Telaluna Artigianale del Gladiatore Truce"] = {
137927,
},
["Gambiere di Telaluna Artigianali del Gladiatore Truce"] = {
137928,
},
["Tonaca di Telaluna Artigianale del Gladiatore Truce"] = {
137929,
},
["Coprispalle di Telaluna Artigianali del Gladiatore Truce"] = {
137930,
},
["Guanti di Raso Artigianali del Gladiatore Truce"] = {
137931,
},
["Cappuccio di Raso Artigianale del Gladiatore Truce"] = {
137932,
},
["Gambiere di Raso Artigianali del Gladiatore Truce"] = {
137933,
},
["Tonaca di Raso Artigianale del Gladiatore Truce"] = {
137934,
},
["Coprispalle di Raso Artigianali del Gladiatore Truce"] = {
137935,
},
["Mantello dell'Alacrità Artigianale del Gladiatore Truce"] = {
137936,
},
["Mantello dell'Abilità Artigianale del Gladiatore Truce"] = {
137937,
},
["Guardamani Foderati di Viltela Artigianali del Gladiatore Truce"] = {
137938,
},
["Copricapo di Viltela Artigianale del Gladiatore Truce"] = {
137939,
},
["Calzoni di Viltela Artigianali del Gladiatore Truce"] = {
137940,
},
["Tunica di Viltela Artigianale del Gladiatore Truce"] = {
137941,
},
["Amitto di Viltela Artigianale del Gladiatore Truce"] = {
137942,
},
["Bloody Explosion (REALLY HUGE)"] = {
137968,
},
["Cosmetic - Health Equalize"] = {
137970,
},
["Sabbia Vivente"] = {
137977,
},
["Sangue Tossico"] = {
137980,
169218,
169267,
170759,
210504,
210505,
395997,
},
["Sangue Fatuo"] = {
137981,
},
["Electrically Charged Creature Counter Hidden Spell"] = {
137982,
},
["Electrically Charged Hidden Periodic Trigger Buff"] = {
137983,
},
["Elettricità Statica"] = {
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
["Fulmine Rituale a Lunga Gittata"] = {
137994,
},
["Fulmine Rituale a Corta Gittata"] = {
137995,
},
["Esplosione Concentrata"] = {
137996,
138000,
181912,
181913,
181927,
188043,
204468,
204471,
204483,
209932,
237353,
330755,
},
["Trappola della Palla di Fuoco"] = {
138001,
},
["Annulla Magia"] = {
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
["Rimozione Trappola"] = {
138005,
},
["Potenziamento Fulminante"] = {
138016,
222041,
},
["Reimpostazione Golem"] = {
138020,
},
["Teletrasporto: Isola del Tuono"] = {
138021,
138023,
140059,
140125,
},
["Effetto del Portale: Isola del Tuono"] = {
138022,
138024,
},
["Start Boss Fight"] = {
138031,
},
["Griglia di Difesa Cristallina"] = {
138034,
252184,
252186,
252187,
252188,
},
["Visione Orrifica"] = {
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
["Spirito Vendicativo"] = {
138043,
139003,
245383,
250501,
255482,
},
["Schiacciamento del Tuono"] = {
138044,
},
["Spilla Scarabeo"] = {
138046,
},
["Maschera Tribale"] = {
138047,
},
["Mappa Stellare"] = {
138048,
169468,
177938,
220936,
},
["Ammaliamento Spirito"] = {
138049,
},
["Sigillo Tonante"] = {
138050,
},
["Zandalari Rare Aura Multicaster"] = {
138051,
},
["Esecuzione Rituale"] = {
138054,
237572,
321072,
321075,
321087,
423935,
423936,
423937,
1289911,
1289912,
},
["Blue Shadowy"] = {
138059,
},
["Red Shadowy"] = {
138065,
},
["Missione Scenario: Assalto a Zeb'tula"] = {
138068,
},
["Yellow Shadowy"] = {
138069,
},
["Amplificatore"] = {
138070,
},
["Green Shadowy"] = {
138071,
},
["Aspirazione"] = {
138072,
215749,
219647,
239477,
294129,
294162,
302921,
324003,
326159,
339469,
363374,
1244330,
1244510,
1245248,
},
["Manto del Re del Tuono"] = {
138073,
138079,
},
["Crystal Siphon - Award Item"] = {
138075,
},
["Active Tile"] = {
138076,
},
["Microsentinella dei Predatori"] = {
138082,
},
["Mordirotule Zandalari"] = {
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
["Rune Counter"] = {
138093,
},
["Rune Counter Decrementer"] = {
138094,
},
["Sbarramento di Lance"] = {
138095,
138096,
138098,
154567,
154584,
154648,
},
["Balista d'Assedio"] = {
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
["Evocazione: Saurok"] = {
138101,
138115,
},
["Evocazione: Golem"] = {
138103,
288175,
},
["Ballista Fire - Scene"] = {
138105,
139305,
139393,
139394,
},
["Cento Lance"] = {
138108,
},
["Incanto di Haqin"] = {
138110,
},
["Invocazione Statua"] = {
138112,
139039,
},
["Moonbeam State World"] = {
138114,
},
["Visuale Sfera del Sangue"] = {
138116,
},
["Barriera d'Assedio"] = {
138117,
},
["Trasfusione"] = {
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
["Conduzione della Fessura Fulminante"] = {
138133,
},
["Item - Warlock T15 DPS 4P Bonus"] = {
138134,
},
["Item - Shaman T15 Enhancement 2P Bonus"] = {
138136,
},
["Cielo Scuro"] = {
138137,
},
["Frantumazione Brutale"] = {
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
["Benedizione dell'Animus"] = {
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
["Evocazione: Fantasma Mogu"] = {
138149,
},
["Item - Rogue T15 4P Bonus"] = {
138150,
},
["Frenesia Elettrica"] = {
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
["Decorazioni Barca degli Zandalari"] = {
138160,
},
["Figlio dell'Animus"] = {
138161,
},
["Item - Paladin T15 Retribution 4P Bonus"] = {
138164,
},
["Pozza di Guano"] = {
138171,
138173,
},
["Trappola del Tuono"] = {
138172,
138178,
138179,
},
["Item - Monk T15 Windwalker 2P Bonus"] = {
138177,
},
["Costellazione della Gru"] = {
138180,
},
["Pick Animal God"] = {
138182,
},
["Spirit Channeling Cosmetic"] = {
138183,
},
["Ininterattivo"] = {
138185,
138942,
140561,
181033,
249823,
253280,
253281,
336705,
},
["Invocazione Spirito della Gru"] = {
138186,
138189,
138207,
},
["Jump Up To Jump To Nest"] = {
138188,
},
["Turbine di Fulmini"] = {
138190,
138191,
138198,
},
["Item - Death Knight T15 Blood 2P Bonus"] = {
138195,
},
["Item - Death Knight T15 Blood 4P Bonus"] = {
138197,
},
["Stella 1"] = {
138199,
138200,
},
["Dono di Lei Shen"] = {
138201,
},
["Stella 2"] = {
138202,
138203,
},
["Stella 7"] = {
138204,
138205,
},
["Raggio di Polvere Stellare"] = {
138206,
},
["Sacca del Sopravvissuto"] = {
138208,
138213,
138215,
138243,
},
["Rilascio Pozza di Bolo"] = {
138209,
},
["Potenziamento Runico"] = {
138214,
189096,
195191,
242057,
},
["Item - Druid T15 Guardian 2P Bonus"] = {
138216,
},
["Rigenerazione Migliorata"] = {
138217,
},
["Stella 3"] = {
138218,
138219,
},
["Stella 4"] = {
138220,
138221,
},
["Item - Druid T15 Guardian 4P Bonus"] = {
138222,
},
["Stella 5"] = {
138223,
138224,
},
["Rabbia Profonda"] = {
138225,
},
["Stella 6"] = {
138226,
138227,
},
["Sfregio Cosmico"] = {
138229,
138232,
},
["Cancel Phase"] = {
138230,
254354,
},
["Item - Monk T15 Brewmaster 2P Bonus"] = {
138231,
},
["Trascuratezza"] = {
138233,
},
["Impulso Elettrico"] = {
138235,
138239,
146759,
154335,
154345,
469871,
1215017,
},
["Item - Monk T15 Brewmaster 4P Bonus"] = {
138236,
},
["Purificatore"] = {
138237,
246745,
300963,
300990,
303838,
},
["Item - Paladin T15 Protection 2P Bonus"] = {
138238,
},
["Scudo della Gloria"] = {
138242,
},
["Item - Paladin T15 Protection 4P Bonus"] = {
138244,
},
["Sparizione Chi-Ji"] = {
138245,
},
["Lightning Charge - Award Item"] = {
138247,
},
["Sparizione Niuzao"] = {
138251,
},
["Sparizione Xuen"] = {
138252,
},
["Sparizione Yu'lon"] = {
138253,
},
["Invocazione Spirito dello Yak"] = {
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
["Costellazione dello Yak"] = {
138260,
},
["Costellazione della Tigre"] = {
138261,
},
["Costellazione della Serpe"] = {
138262,
},
["Invocazione Spirito della Tigre"] = {
138263,
138264,
138265,
138656,
138657,
},
["Invocazione Spirito della Serpe"] = {
138266,
138267,
},
["Invocazione Serpe"] = {
138268,
},
["Onda Elettrica"] = {
138270,
293573,
293577,
293578,
293579,
},
["Cassa del Costrutto dei Predatori del Sole"] = {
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
["Istrice Spettrale"] = {
138285,
},
["Item - Druid T15 Restoration 4P Bonus"] = {
138286,
},
["Piccolo Cornofurente"] = {
138287,
},
["Anima Instabile"] = {
138288,
138294,
138295,
184437,
186634,
201521,
235117,
235125,
235133,
235138,
240170,
240209,
243275,
243276,
249912,
252280,
254062,
272248,
318893,
318894,
339639,
1249198,
1281512,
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
["Vita Instabile"] = {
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
["Fermezza dello Yak"] = {
138298,
138300,
144606,
144607,
1242197,
},
["Item - Priest T15 Healer 4P Bonus"] = {
138301,
},
["Apparizione Dorata"] = {
138302,
},
["Item - Shaman T15 Restoration 2P Bonus"] = {
138303,
},
["Item - Shaman T15 Restoration 4P Bonus"] = {
138305,
},
["Vitalità della Serpe"] = {
138306,
},
["Sfera d'Energia"] = {
138310,
138311,
140674,
327565,
},
["Stormo di Gru"] = {
138314,
138318,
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
["Pozza di Bolo"] = {
138319,
},
["Materiali della Creazione"] = {
138321,
},
["Anima Visual"] = {
138322,
},
["Evocazione: Essenza dell'Anima"] = {
138323,
},
["Evocazione: Essenza della Vita"] = {
138324,
},
["Assorbimento Anima"] = {
138325,
},
["Esplosione d'Anima"] = {
138329,
236158,
236160,
270617,
},
["Esplosione di Vita"] = {
138330,
306115,
},
["Infuso d'Animum"] = {
138331,
311179,
324623,
346390,
},
["Infuso di Vita"] = {
138332,
},
["Anima Ribollente"] = {
138335,
138336,
},
["Bengala Cauterizzante"] = {
138337,
306877,
},
["Evocazione: Orrore Sanguigno"] = {
138338,
},
["Evocazione: Inseguitore Crepitante"] = {
138339,
},
["Crepitio"] = {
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
["Raffica Sanguigna"] = {
138341,
},
["Zandalari Risorti"] = {
138342,
},
["Item - Death Knight T15 DPS 2P Bonus"] = {
138343,
},
["La Profezia degli Zandalari"] = {
138344,
},
["Rombi di Tuono"] = {
138345,
},
["Mostri e Divinità"] = {
138346,
},
["Item - Death Knight T15 DPS 4P Bonus"] = {
138347,
},
["Item - Druid T15 Balance 2P Bonus"] = {
138348,
},
["Ferita Statica"] = {
138349,
138389,
},
["Item - Druid T15 Balance 4P Bonus"] = {
138350,
},
["Grazia della Natura"] = {
138351,
218927,
219009,
219023,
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
["No Skipping"] = {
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
["Evocazione: Serpente del Tuono"] = {
138363,
},
["Saurok Dead Aura Effect (2)"] = {
138364,
},
["Item - Hunter T15 2P Bonus"] = {
138365,
},
["Freccia del Fulmine"] = {
138366,
},
["Item - Hunter T15 4P Bonus"] = {
138367,
},
["Piazzamento Arma dei Mogu"] = {
138368,
},
["Alter Item Test"] = {
138369,
},
["Sensibilità della Vita"] = {
138372,
},
["Inattività"] = {
138373,
183779,
},
["Item - Mage T15 4P Bonus"] = {
138376,
},
["Attacco Disarmato"] = {
138377,
1219715,
1248474,
},
["Panda del Sole"] = {
138380,
},
["Panda delle Nevi"] = {
138381,
},
["Panda di Montagna"] = {
138382,
},
["Saurok Dead Aura Mark"] = {
138383,
},
["Capacità Cariche d'Anima: 4"] = {
138384,
},
["Capacità Cariche d'Anima: 8"] = {
138385,
},
["Capacità Cariche d'Anima: 36"] = {
138386,
},
["Capacità Cariche d'Anima: 100"] = {
138387,
},
["Cristallo Difensivo"] = {
138388,
170920,
170922,
170923,
170924,
181073,
245842,
245844,
},
["Moltiplicatore Minaccia Difensore"] = {
138390,
413765,
},
["Maschio Alfa"] = {
138391,
},
["Ali Rosse dei Mantid"] = {
138392,
},
["Ali Blu dei Mantid"] = {
138393,
},
["Vertex Color Gray (100%)"] = {
138394,
},
["Maschera Ancestrale"] = {
138395,
},
["Danni Critici"] = {
138400,
138409,
1249411,
1249412,
1249413,
1249414,
1249415,
1249416,
1249569,
1331373,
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
["Evocazione: Aura Taoshi"] = {
138407,
},
["Stealth Spawn Spell"] = {
138416,
},
["Fregio degli Shandaren Rubato"] = {
138417,
},
["Fregio dei Klaxxi Rubato"] = {
138418,
},
["Fregio dei Venerabili Celestiali Rubato"] = {
138419,
},
["Fregio del Loto Dorato Rubato"] = {
138420,
},
["Fiducia di Kros"] = {
138422,
},
["Cornofurente Primordiale di Cobalto"] = {
138423,
},
["Cornofurente Primordiale d'Ambra"] = {
138424,
},
["Cornofurente Primordiale d'Ardesia"] = {
138425,
},
["Cornofurente Primordiale di Giada"] = {
138426,
},
["Frenesia Berserker"] = {
138427,
138540,
},
["Whole Room Slice Whole Slice -aktest B"] = {
138428,
},
["Whole Room Slice Whole Slice -aktest C"] = {
138429,
},
["Antica Conoscenza degli Zandalari"] = {
138430,
},
["Alliance Exalted Event - Lightning Beam"] = {
138431,
},
["Urto Brutale"] = {
138433,
169733,
240627,
},
["Lancio Rete"] = {
138436,
189459,
298559,
343565,
373484,
374860,
382762,
385850,
385851,
390883,
390888,
399228,
399933,
399935,
401380,
},
["Con Faretra"] = {
138441,
},
["Hotfix 138442"] = {
138442,
},
["Soffio della Rinascita"] = {
138443,
146446,
},
["Podling Carry Meat"] = {
138446,
},
["Energie Persistenti"] = {
138450,
309755,
},
["Legame d'Accelerazione"] = {
138451,
138452,
138453,
},
["Altalena Basculante"] = {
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
["Ondata di Fuoco della Forgia"] = {
138465,
},
["Forge Fire Wave Stalker Periodic"] = {
138466,
},
["Fuoco della Forgia"] = {
138468,
138469,
210347,
325694,
325702,
325719,
},
["Grande Forza di Volontà"] = {
138472,
},
["Periodic Stealth Trigger"] = {
138474,
},
["Aculeo Spinoso"] = {
138478,
},
["Raffica di Denti"] = {
138479,
138481,
},
["Risveglio Cremisi"] = {
138480,
138485,
138541,
},
["Risveglio Cremisi (Lento)"] = {
138482,
},
["Anima Oscura"] = {
138483,
201862,
206227,
},
["Risveglio Cremisi (Medio)"] = {
138484,
},
["Incanto di Deng"] = {
138487,
},
["Sand Channeling"] = {
138488,
},
["Piaga Divoratrice"] = {
138490,
369128,
},
["Sauresplosione"] = {
138492,
},
["Parola del Potere: Dinosauro"] = {
138493,
165169,
},
["Raggio Stellare"] = {
138494,
},
["Sand Ground"] = {
138495,
},
["Skin of the Saurok"] = {
138496,
},
["Fenditura Elettrica"] = {
138507,
138508,
138512,
},
["Internal Maze Test Slice 11 [DNT]"] = {
138520,
},
["Rare Chest Tracking Quest"] = {
138542,
},
["Rare Boss Tracking Quest"] = {
138543,
},
["Risveglio Cremisi (Veloce)"] = {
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
["Frammenti d'Anima"] = {
138556,
245402,
246985,
295443,
310681,
},
["Braci Ardenti"] = {
138557,
142298,
142692,
250128,
250691,
387028,
387036,
397376,
1243630,
1243631,
1243632,
1243633,
1243634,
},
["Maledizione della Rovina Finale"] = {
138558,
},
["Agonia Lancinante"] = {
138560,
340588,
340589,
},
["Aura di Onnipotenza"] = {
138563,
},
["Urto Esplosivo"] = {
138569,
},
["Summon Ball and Chain"] = {
138570,
},
["Splash Aura High"] = {
138581,
},
["Splash Aura Low"] = {
138582,
},
["Seme della Distruzione Terribile"] = {
138587,
138588,
},
["Stivali di Pelle di Quilen"] = {
138589,
},
["Elmo di Pelle di Quilen"] = {
138590,
},
["Calzari del Terrore Rapido"] = {
138591,
},
["Elmo del Terrore Rapido"] = {
138592,
},
["Calzari Foderati del Protettore dello Spirito"] = {
138593,
},
["Elmo del Protettore dello Spirito"] = {
138594,
},
["Calzari della Serpe delle Nubi"] = {
138595,
},
["Elmo della Serpe delle Nubi"] = {
138596,
},
["Stivaletti dei Boccioli Caduti"] = {
138597,
},
["Copricapo dei Boccioli Caduti"] = {
138598,
},
["Grancalzari dei Boccioli Caduti"] = {
138599,
},
["Cappuccio dei Boccioli Caduti"] = {
138600,
},
["Saggezza dei Predatori del Sole"] = {
138606,
},
["Scambio di Materia"] = {
138609,
138613,
138615,
138618,
145288,
145369,
145393,
},
["Nucleo Rovente"] = {
138610,
},
["Imp Fastidioso"] = {
138621,
},
["Teletrasporto: Sferzanubi"] = {
138623,
237605,
},
["Ruggito Celestiale"] = {
138624,
},
["Teletrasporto: Arena dei Combattenti"] = {
138625,
139432,
},
["Rare Boss War Effort Progress"] = {
138626,
138635,
},
["Fastidio"] = {
138629,
240584,
302893,
326756,
457425,
},
["Campione dei Predatori del Sole"] = {
138631,
},
["Calcio Letale"] = {
138632,
},
["Rare Boss War Effort Forcecast"] = {
138633,
},
["Raptor Primordiale Bianco"] = {
138640,
},
["Raptor Primordiale Rosso"] = {
138641,
},
["Raptor Primordiale Nero"] = {
138642,
},
["Raptor Primordiale Verde"] = {
138643,
},
["Lingotto d'Acciaio Fulminante"] = {
138646,
},
["Resurrezione Nalak"] = {
138648,
},
["Launch Riding Quest"] = {
138654,
},
["Tocco dell'Animus"] = {
138659,
},
["Impatto Carica"] = {
138661,
138847,
},
["Taoshi Jump to Ship"] = {
138663,
},
["Rare Boss Kill Tracker Aura"] = {
138665,
},
["Rare Chest Opened Tracker Aura"] = {
138666,
},
["Circolo Divino del Rinnovamento"] = {
138667,
},
["Barricata Gelida"] = {
138668,
},
["Rinnovamento Divino"] = {
138669,
},
["Rare Ritual Stone Flagquest, OnLoot"] = {
138670,
},
["Separazione Oscura"] = {
138677,
},
["Congelamento Glaciale"] = {
138678,
138687,
142321,
142322,
},
["Sparizione Cometa di Ghiaccio"] = {
138679,
},
["Piazzamento Nucleo d'Anima Potenziato"] = {
138680,
},
["Evocazione: Imp Selvaggi"] = {
138685,
138748,
},
["Camuffamento da Cornofurente"] = {
138686,
},
["Totem del Congelamento Glaciale"] = {
138690,
142320,
},
["Fonte dell'Anima"] = {
138691,
138694,
138697,
138707,
},
["Ossessione del Piccolo Sha"] = {
138692,
},
["Detonazione Terrestre"] = {
138696,
148105,
177158,
270459,
338864,
381837,
394730,
394731,
},
["Superluminale"] = {
138699,
},
["Gara'jal Spawn"] = {
138705,
},
["Channelcast"] = {
138709,
},
["Pugno Rotante"] = {
138717,
},
["Inseguimento Fulminante"] = {
138721,
},
["Summon Sentry Laser Bunny"] = {
138722,
139807,
157611,
232175,
298202,
300716,
},
["Evocazione: Costellazione"] = {
138723,
},
["Sangue Vitale"] = {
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
434246,
434260,
434273,
1264296,
1264304,
},
["Point of Light Visual"] = {
138725,
},
["Shadowy Minion Controller Spawn"] = {
138726,
},
["Cambio Tattico"] = {
138728,
},
["Evocazione: Servitori d'Ombra"] = {
138730,
},
["Ionizzazione"] = {
138732,
138733,
1219039,
},
["Mercante di Lame"] = {
138737,
},
["Conduzione Ionizzazione"] = {
138743,
},
["Evocazione: Vilsegugi"] = {
138751,
138752,
237855,
},
["Evocazione: Signore della Rovina"] = {
138754,
138755,
181281,
},
["Lame di Renataki"] = {
138756,
},
["Piume della Furia"] = {
138759,
},
["Vigoroso"] = {
138760,
400893,
1249169,
},
["Scossa Ostacolante"] = {
138763,
139867,
139869,
339311,
},
["Custom - Permanent Feign Death"] = {
138767,
192921,
},
["Carica a Tre Corna"] = {
138769,
138777,
255002,
255005,
260611,
260612,
},
["Golem Potenziato"] = {
138780,
286256,
},
["Fulmine di Wushoolay"] = {
138786,
},
["Evocazione: Signore delle Fosse"] = {
138787,
138789,
309482,
434400,
},
["Item - Proc Stacking Intellect"] = {
138790,
},
["Ascia del Mastro Forgiatore"] = {
138791,
},
["Generic Test Spell (DLA)"] = {
138800,
},
["Punto di Luce"] = {
138802,
},
["Anvil Click Dummy"] = {
138805,
},
["Brilliant Light Visual"] = {
138807,
},
["Evocazione: Angelo Vendicatore"] = {
138808,
138810,
},
["Despawn Sentry Laser Bunny"] = {
138809,
139811,
157612,
298244,
},
["Raggio Sentinella"] = {
138812,
139810,
157549,
157618,
232160,
232180,
232415,
232421,
286703,
298245,
298247,
310986,
401089,
1277013,
},
["Alito di Vilfiamma"] = {
138813,
138814,
186884,
1216512,
1216514,
},
["Teletrasporto: Guarnigione degli Shandaren"] = {
138815,
},
["Alito dei Cieli"] = {
138817,
},
["Cornofurente Pigmeo"] = {
138825,
},
["Detonazione Aerea"] = {
138828,
},
["Aspirazione Demoniaca"] = {
138829,
},
["Guardia dei Cieli del Kirin Tor"] = {
138830,
237350,
},
["Schianto Fulminante"] = {
138831,
138832,
204991,
242286,
},
["Nebbia Rampicante"] = {
138833,
},
["Eruzione Tonante"] = {
138834,
},
["Item - Proc Mana Per Time"] = {
138849,
},
["Feed Pool Spawn Spell"] = {
138854,
139284,
},
["Individuato!"] = {
138857,
138954,
139809,
157623,
168455,
201935,
213044,
225488,
232158,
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
1231279,
1243857,
1258376,
1277033,
},
["Uccisione Dohaman"] = {
138859,
},
["Sangue della Potenza"] = {
138864,
},
["Item - Proc Mastery On Dodge"] = {
138865,
},
["Elisir del Sangue di Demone"] = {
138866,
},
["Scatto d'Ira"] = {
138870,
166588,
184367,
184707,
184709,
201363,
201364,
218617,
222284,
222285,
222286,
222287,
235617,
235622,
235623,
235624,
235625,
235626,
236384,
316412,
316519,
336660,
336661,
352260,
352263,
352844,
352854,
464359,
464360,
467620,
467621,
1283335,
},
["Strike Anvil Cosmetic"] = {
138875,
},
["Ascia Planare Affilata Perfezionata"] = {
138876,
},
["Luna Crescente Perfezionata"] = {
138877,
},
["Ascia Planare Nera Perfezionata"] = {
138878,
},
["Mezzaluna Perfezionata"] = {
138879,
},
["Ascia Affilata del Fabbro Perfezionata"] = {
138880,
},
["Luna Piena Perfezionata"] = {
138881,
},
["Pugno del Drago Perfezionato"] = {
138882,
},
["Eco della Tempesta Perfezionata"] = {
138883,
},
["Fragore della Tempesta Perfezionato"] = {
138884,
},
["Fauce del Drago Perfezionata"] = {
138885,
},
["Cresta del Drago Perfezionata"] = {
138886,
},
["Ruggito della Tempesta Perfezionato"] = {
138887,
},
["Guardiafuoco Perfezionata"] = {
138888,
},
["Lama Cuor di Leone Perfezionata"] = {
138889,
},
["Guardiafiamma Perfezionata"] = {
138890,
},
["Campione Cuor di Leone Perfezionato"] = {
138891,
},
["Furiafiamma Perfezionata"] = {
138892,
},
["Spadone Cuor di Leone Perfezionato"] = {
138893,
},
["Item - Proc Haste"] = {
138894,
177090,
177104,
},
["Soffio delle Molte Menti"] = {
138898,
},
["Saggezza del Patto d'Argento"] = {
138899,
},
["Baluardo Divino"] = {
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
["Prole di G'nathus"] = {
138913,
},
["Beam to Jump Target (Non-Hatchling)"] = {
138914,
},
["Beam to Jump Target (Hatchling)"] = {
138915,
},
["Passo Nascosto"] = {
138916,
},
["Stato Pterodattilo Tonante"] = {
138917,
},
["Feed Appearance Spell (Alternate Color)"] = {
138918,
},
["Item - Proc Absorb"] = {
138924,
},
["Scudo degli Zandalari"] = {
138925,
},
["Essenza Bruciante"] = {
138927,
160211,
},
["Spec Test"] = {
138928,
},
["Riuscita!"] = {
138930,
},
["Fallito!"] = {
138933,
},
["Urto dalle Stelle"] = {
138935,
},
["Evocazione: Bastone di Antonidas"] = {
138936,
},
["Follia Juju"] = {
138938,
},
["Item - Attacks Proc Agility and Voodoo Gnomes"] = {
138939,
},
["Evocazione: Costellazioni"] = {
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
["Assorbimento Malvagità"] = {
138950,
},
["Fluttuazione"] = {
138951,
297892,
429472,
429473,
1230623,
},
["Personaggio Attaccato"] = {
138952,
},
["Taunt Targetting"] = {
138953,
},
["AI Reaction Aura"] = {
138955,
240207,
},
["Morso Oscuro"] = {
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
["Scintilla di Zandalar"] = {
138958,
},
["Guerriero Zandalari"] = {
138960,
},
["Create Wild Thunder Pterrorwing Hatchling Item"] = {
138961,
},
["Mira Perfetta"] = {
138963,
},
["Item - Spell Damage Proc 100% Critical Strike"] = {
138964,
},
["Benedizione di Zuldazar"] = {
138967,
},
["Item - Proc Charges For Use Absorb"] = {
138968,
},
["Item - Proc Heal Below 35%"] = {
138972,
},
["Vento in Crescita"] = {
138973,
},
["Meter Visual Level 2 (45s)"] = {
138974,
},
["Meter Visual Level 3 (45s)"] = {
138975,
},
["Folata Imminente"] = {
138976,
},
["Barriera d'Anima"] = {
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
["Missione Scenario: La Caduta di Shan Bu"] = {
138980,
139371,
},
["Caricato Elettricamente - Stato"] = {
138981,
},
["Martello del Mastro Forgiatore"] = {
138982,
},
["Bastone del Mastro Forgiatore"] = {
138983,
},
["Securing A Future - Abandon - Clean-Up"] = {
138984,
},
["Ciclone Turbinante"] = {
138985,
138986,
198371,
198409,
},
["Crane Rush Temp"] = {
138987,
},
["Fulmine - Stato"] = {
138988,
},
["Detonazione Violenta Fulmine Concentrato"] = {
138990,
},
["Forgiato nel Tuono"] = {
138991,
138992,
},
["Copy Beam"] = {
139001,
},
["Quadrante Nord"] = {
139006,
337813,
},
["Quadrante Est"] = {
139007,
337814,
},
["Quadrante Sud"] = {
139008,
337817,
},
["Quadrante Ovest"] = {
139009,
337818,
},
["Oscurità Oscura"] = {
139010,
245386,
},
["Raggomitolo"] = {
139014,
},
["Benedizione del Tuono"] = {
139015,
},
["Bastone della Tempesta di Antonidas"] = {
139030,
},
["Violette e Mirtilli"] = {
139031,
139033,
},
["Richiamo Essenza"] = {
139040,
},
["Piano Astrale"] = {
139041,
139050,
},
["Evocazione: Pannello Astrale"] = {
139043,
},
["Facing"] = {
139044,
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
["Fronteggia Personaggio"] = {
139053,
279804,
},
["Fallito: Braci Fiammeggianti"] = {
139054,
},
["Fallito: Sangue Congelato"] = {
139055,
},
["Fallito: Nube della Tempesta"] = {
139056,
},
["Fallito: Completamente Congelato!"] = {
139057,
},
["Fallito: Venti Impetuosi"] = {
139058,
},
["Divora Assoggettamento"] = {
139060,
},
["Controllo: Nube della Tempesta"] = {
139061,
},
["Controllo: Completamente Congelato!"] = {
139062,
},
["Controllo: Venti Impetuosi"] = {
139063,
},
["Controllo: Sangue Congelato"] = {
139064,
},
["Controllo: Braci Fiammeggianti"] = {
139065,
},
["Rimozione Fallimenti"] = {
139066,
},
["Vita Corrotta"] = {
139072,
},
["Anima Confusa"] = {
139075,
},
["Vita Confusa"] = {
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
["Dardo di Rovina"] = {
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
["Evocazione: Guardiano del Nido"] = {
139090,
},
["Save IDs"] = {
139101,
},
["Cosmetic Teleport (E)"] = {
139102,
},
["Cosmetic Teleport (N)"] = {
139103,
},
["Cosmetic Teleport (W)"] = {
139104,
},
["Cosmetic Teleport (S)"] = {
139105,
},
["Pugnali Mentali"] = {
139107,
139108,
},
["Morso Sanguinario"] = {
139113,
367481,
384136,
396654,
473067,
},
["Item - Attacks Proc Highest Rating"] = {
139116,
},
["Rioriginazione"] = {
139117,
139120,
139121,
253729,
256389,
366001,
369060,
369178,
369180,
369181,
369182,
369189,
369190,
369191,
},
["Dono del Tuono"] = {
139118,
139119,
},
["Squartamento Volante"] = {
139122,
139135,
},
["Evocazione: Pterrordattilo"] = {
139123,
259268,
},
["Resistenza Astrale"] = {
139127,
},
["Loot Room Key Tracking Quest"] = {
139131,
},
["Wall Scene Completion"] = {
139132,
},
["Mente Lesta"] = {
139133,
391151,
},
["Item - Crits Proc Intellect"] = {
139134,
},
["Electrical Storm Pre-Target"] = {
139137,
},
["Distruzione Demoni"] = {
139141,
},
["Presa Demoniaca"] = {
139142,
183872,
},
["Orange Fog Beast Invisibility"] = {
139143,
},
["Thunderwing Captured Tracking Quest"] = {
139145,
},
["Scarica Mutagena"] = {
139147,
139169,
},
["Cucciolo di Ji-Kun"] = {
139148,
},
["Purple Fog Beast Invisibility"] = {
139150,
},
["Invisibilità Nebbia Verde"] = {
139151,
},
["Trovato"] = {
139152,
},
["Cornofurente Giovane"] = {
139153,
243841,
},
["Summon Orange Fog Beast"] = {
139154,
},
["Summon Purple Fog Beast"] = {
139155,
},
["Summon Green Fog Beast"] = {
139156,
},
["Standing at Attention"] = {
139164,
},
["Dolce ma Deciso"] = {
139168,
289547,
},
["Occhio della Brutalità"] = {
139170,
},
["Item - Crits Proc Stacking Crit"] = {
139171,
},
["Aculeo Gelido"] = {
139174,
139177,
139180,
139181,
283889,
283891,
283892,
372314,
372315,
},
["Gamba Rotta di Anduin"] = {
139175,
},
["Fonte d'Energia Peculiare di Jard"] = {
139176,
143743,
},
["Bell Shake"] = {
139179,
},
["Passa"] = {
139183,
},
["Scudo Cristallino"] = {
139184,
300620,
},
["Polo Elettrico"] = {
139185,
139187,
},
["Esilio Eterno"] = {
139186,
139388,
215976,
215977,
215987,
216007,
228196,
},
["Item - Proc Charges For Smart Heal"] = {
139190,
},
["Salto Aereo"] = {
139191,
139194,
},
["Ricezione"] = {
139193,
289549,
},
["Rigenerazione dell'Infinito"] = {
139195,
362961,
},
["Frigorifero Avanzato"] = {
139197,
},
["5.2 Treasure Room Access"] = {
139199,
},
["Risucchio Energia Vile"] = {
139200,
219151,
234806,
},
["Tracciamento Luce Blu"] = {
139202,
},
["Tracciamento Luce Rossa"] = {
139204,
},
["Visioni di Grandezza"] = {
139205,
},
["Sigillo dei Loa"] = {
139212,
139213,
295973,
},
["Arma della Tempesta"] = {
139218,
139220,
139319,
139320,
},
["Chiazza di Sangue"] = {
139219,
146012,
151080,
153018,
200539,
200553,
267231,
291535,
317935,
398919,
},
["Gocciolio di Sangue"] = {
139221,
139222,
146011,
151039,
151040,
195601,
274396,
},
["Giudizio dei Loa"] = {
139223,
271689,
287882,
},
["Dropped"] = {
139224,
},
["Clear Quest (Dominance Offensive I)"] = {
139225,
},
["Luce dei Loa"] = {
139228,
271668,
271670,
286235,
},
["Illusione Troll"] = {
139229,
},
["Scudo Impenetrabile"] = {
139230,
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
["See Guards Upstairs"] = {
139246,
},
["Prendimi"] = {
139247,
},
["Clear Quest (Operation Shieldwall I)"] = {
139253,
},
["Egg Jump"] = {
139254,
},
["Egg Jump B"] = {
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
["Rottura Vertebrale"] = {
139260,
},
["Ritualist Death VO"] = {
139263,
},
["Prevenzione Danni da Caduta"] = {
139265,
355024,
},
["Piccone del Reliquiario"] = {
139267,
},
["Prevent Fall Damage Area Trigger"] = {
139268,
},
["Martelli Plasmaria"] = {
139269,
139270,
},
["Apertura Porta"] = {
139274,
140690,
163381,
218846,
218863,
218864,
218865,
218867,
218868,
218881,
222329,
230980,
254073,
286415,
331794,
331798,
340866,
440990,
440994,
},
["Kneeling Cosmetic"] = {
139276,
},
["Campo di Forza"] = {
139277,
360403,
360404,
367354,
367356,
},
["Join Player Party"] = {
139282,
144416,
},
["Trigger Sunreaver Captive"] = {
139287,
},
["Imprigionamento del Kirin Tor"] = {
139288,
},
["Imprigionamento dei Predatori del Sole"] = {
139289,
},
["Trigger Kirin Tor Captive"] = {
139290,
},
["Summon Fishing Target Bunny"] = {
139291,
},
["Moon Dust"] = {
139292,
},
["Evocazione: Collisione Muro di Ghiaccio"] = {
139293,
},
["Energizzazione Arraffa e Scappa"] = {
139294,
},
["Pigolio"] = {
139296,
139298,
140129,
140227,
140570,
},
["Consumo Feccia"] = {
139297,
},
["Set Horde/Alliance Flag"] = {
139299,
},
["Evocazione: Draghetto di Irathion"] = {
139300,
},
["Meteor Targetting"] = {
139301,
},
["Lightning Strike Targetting"] = {
139302,
},
["Tenwu Exit Triggered Credit"] = {
139303,
},
["Evocazione: Ippogrifo del Patto d'Argento"] = {
139308,
},
["Sputo di Fango"] = {
139309,
},
["Consunzione Frenetica"] = {
139311,
139313,
},
["Putridume"] = {
139316,
139317,
},
["Sensibilità dell'Anima"] = {
139318,
},
["Energia della Tempesta"] = {
139321,
139322,
139559,
395549,
395550,
},
["Sguardo Furtivo"] = {
139327,
},
["Vaso Inestimabile degli Zandalari"] = {
139329,
},
["Indicatore Taoshi"] = {
139338,
},
["Training Dummy Cosmetic Mask"] = {
139339,
},
["Falling Vase Explosion"] = {
139346,
},
["Raggio Sterminatore"] = {
139355,
139356,
},
["Thunder Smash Dummy"] = {
139357,
},
["Face Player"] = {
139359,
140749,
},
["Shadow Crash Targeting"] = {
139360,
199919,
312685,
},
["Carpa Rossa Piccina"] = {
139361,
},
["Carpa Blu Piccina"] = {
139362,
},
["Carpa Verde Piccina"] = {
139363,
},
["Lanterna dello Spirito"] = {
139364,
},
["Carpa Bianca Piccina"] = {
139365,
},
["Epurazione di Xerrath"] = {
139366,
},
["Essenza Aspirata di Yu'lon"] = {
139369,
},
["Essenza Aspirata di Xuen"] = {
139372,
},
["Essenza Aspirata di Niuzao"] = {
139373,
},
["Essenza Aspirata di Chi-Ji"] = {
139374,
},
["Evocazione: Introduzione di Irathion"] = {
139384,
},
["Ruggito Bestiale"] = {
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
["Glowing Jade Lungfish Spawn"] = {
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
["Zattera da Pesca"] = {
139391,
},
["Dinamite da Pesca"] = {
139392,
},
["Beneficio della Forgia dei Fulmini"] = {
139401,
139431,
},
["Ondate di Furia"] = {
139402,
139404,
139424,
139425,
139427,
139456,
},
["Serpe delle Nubi del Gladiatore Malevolo"] = {
139407,
},
["Beneficio Periodico della Forgia dei Fulmini"] = {
139422,
},
["Wild Fire Omni Channel"] = {
139426,
},
["Effetto del Portale: Terrazza Violacea"] = {
139428,
},
["Portale: Terrazza Violacea"] = {
139429,
218398,
},
["Wild Fire Balls"] = {
139433,
},
["Portale: Promontorio Albafurente"] = {
139434,
},
["Wild Fire Balls Impact"] = {
139435,
},
["Effetto del Portale: Promontorio Albafurente"] = {
139436,
},
["Teletrasporto: Club dei Combattenti di Bizmo"] = {
139437,
},
["Rappresaglia Oscura"] = {
139438,
},
["Wild Frost Omni Channel"] = {
139439,
},
["Wild Frost Balls"] = {
139440,
},
["Wild Frost Balls Impact"] = {
139441,
},
["Serpe delle Nubi Tonante di Cobalto"] = {
139442,
},
["Tempesta di Meteore"] = {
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
["Evocazione: Aggressore Wu Kao"] = {
139446,
},
["Grinfia di Ji-Kun"] = {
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
["Propellente Arcano"] = {
139459,
},
["Cavalcatura Dinosauro"] = {
139460,
},
["Luce dello Spirito"] = {
139461,
140444,
},
["Scintilla d'Anima"] = {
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
["Venti Oscuri"] = {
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
239417,
239418,
241988,
242002,
242008,
242017,
254249,
254251,
254252,
254253,
},
["Arma Benedetta dal Tuono"] = {
139487,
},
["Polvere del Sonno"] = {
139488,
165488,
173590,
173591,
204952,
204953,
204955,
204958,
275296,
275301,
312637,
},
["Apertura Porta Antica"] = {
139489,
},
["Trappola della Runa del Gelo"] = {
139490,
},
["Pozione dei Passi Leggeri"] = {
139492,
},
["Sasso Comune"] = {
139495,
},
["Wild Frost Directed Channel"] = {
139500,
},
["Wild Frost Ready Directed Channel"] = {
139501,
},
["Interruzione Scudo"] = {
139503,
140021,
},
["Wild Poison Balls"] = {
139504,
},
["Lancia da Pesca dei Lamalercia"] = {
139505,
},
["Imbozzolato"] = {
139506,
260791,
287444,
287446,
287455,
287457,
452075,
453474,
453475,
455508,
455509,
455518,
455519,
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
["Tempesta di Sangue"] = {
139512,
139514,
274802,
274804,
304584,
1299025,
},
["Wild Arcane Balls"] = {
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
["Lancio Dado"] = {
139519,
1216191,
1216196,
1216197,
1216198,
1216199,
1216200,
},
["Zattera Rubata"] = {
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
["Gurrggggle"] = {
139525,
139526,
},
["Swishhhh"] = {
139527,
139528,
},
["Shpshhh"] = {
139529,
},
["Marchio dei Wu Kao"] = {
139533,
},
["Spellblade Area Trigger"] = {
139534,
},
["Sequenza d'Attivazione"] = {
139537,
},
["Hu'seng il Guardiano delle Porte Addormentato"] = {
139538,
},
["Launch Horde Flying Quest"] = {
139539,
410195,
},
["Launch Alliance Flying Quest"] = {
139540,
410196,
},
["Launch Flying Quest"] = {
139541,
410194,
},
["Canalizzazione della Fune del Ninja"] = {
139542,
},
["Discesa dei Wu Kao"] = {
139543,
},
["Teletrasporto: Za'tual"] = {
139553,
139984,
},
["Teletrasporto: Freccia Marina"] = {
139554,
},
["Marchio di Hekima"] = {
139555,
},
["Teletrasporto: Corte delle Ossa"] = {
139556,
139987,
},
["Teletrasporto: Sperone Cremisi"] = {
139557,
},
["Sfera di Fulmini di Al'chukla"] = {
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
["Punto Combo Ritardato"] = {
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
["Missione Scenario: Assalto a Shaol'mara"] = {
139581,
},
["Sangue Elementale di Megaera"] = {
139586,
139587,
139588,
139589,
},
["Ping Al'Chukla"] = {
139591,
},
["Rabbia della Furia dei Predatori del Sole"] = {
139592,
},
["Rabbia della Rivalsa del Kirin Tor"] = {
139593,
},
["Alacremisi Corazzato"] = {
139595,
},
["Distruzione Collettore di Mana"] = {
139603,
},
["Meteor Storm Player Targeting"] = {
139606,
},
["Set Health to Demon Creator Health"] = {
139615,
},
["Spazzata della Catena"] = {
139629,
139630,
139632,
139634,
},
["Incanta Arma - Tirannia Gloriosa"] = {
139631,
},
["Strattone della Catena"] = {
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
["Mano di Fulmini di Al'chukla"] = {
139644,
},
["Collasso Termico"] = {
139645,
139911,
139970,
},
["Incanto di Vu"] = {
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
["Attrazione della Tempesta"] = {
139683,
139923,
139925,
},
["Ji'kun, the Ancient Mother  Bonus"] = {
139684,
},
["Arrivo Ancestrale"] = {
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
["Nalak Loot"] = {
139693,
},
["Oondasta Loot"] = {
139694,
140807,
},
["Innesco di Missili Arcani"] = {
139695,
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
["Scudo Missile"] = {
139718,
},
["Evocazione: Vereesa"] = {
139722,
139725,
},
["Urto Arcano"] = {
139724,
139862,
139863,
139864,
139887,
139898,
167279,
385344,
},
["Evocazione: Elsia"] = {
139726,
139727,
},
["Evocazione: Grunt Orco"] = {
139728,
},
["Evocazione: Popolano Umano"] = {
139729,
},
["Evocazione: Difensore del Loto Dorato"] = {
139730,
},
["Evocazione: Studente di Chi-Ji"] = {
139731,
},
["Lotta per Liberarsi"] = {
139732,
},
["Evocazione: Shandaren"] = {
139733,
},
["Evocazione: Klaxxi"] = {
139734,
},
["Evocazione: Cassa Piena"] = {
139735,
},
["Distruzione Focus di Mana"] = {
139736,
},
["Trasporto Scatola"] = {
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
["Missione Scenario: Verso il Cielo!"] = {
139742,
139743,
},
["Progetto d'Addestramento: Spilli di Ectoferro"] = {
139745,
},
["Progetto d'Addestramento: Posate Semplici"] = {
139746,
},
["Progetto d'Addestramento: Wok di Ectoferro"] = {
139747,
},
["Progetto d'Addestramento: Mestolo di Ectoferro"] = {
139748,
},
["Progetto d'Addestramento: Attizzatoio di Ectoferro"] = {
139749,
},
["Progetto d'Addestramento: Gancio di Ectoferro"] = {
139750,
},
["Progetto d'Addestramento: Spatole di Ectoferro"] = {
139751,
},
["Progetto d'Addestramento: Cucchiai Decorativi"] = {
139753,
},
["Progetto d'Addestramento: Badile di Ectoferro"] = {
139754,
},
["Progetto d'Addestramento: Punte di Ectoferro"] = {
139755,
},
["Progetto d'Addestramento: Barile di Ectoferro"] = {
139756,
},
["Progetto d'Addestramento: Sega di Ectoferro"] = {
139757,
},
["Rabbia di Megaera"] = {
139758,
139765,
139816,
139817,
139818,
139819,
139820,
139821,
},
["Progetto d'Addestramento: Filo di Ectoferro"] = {
139759,
},
["Progetto d'Addestramento: Pentolone di Ectoferro"] = {
139760,
},
["Progetto d'Addestramento: Boccale di Ectoferro"] = {
139761,
},
["Progetto d'Addestramento: Scodella di Ectoferro"] = {
139762,
},
["Progetto d'Addestramento: Campana di Ectoferro"] = {
139763,
},
["Progetto d'Addestramento: Cassa di Ectoferro"] = {
139764,
},
["Energia Latente"] = {
139766,
182008,
188908,
1239675,
},
["Lancio Pozione di Pesce"] = {
139768,
},
["Assalto Cosmico"] = {
139772,
139774,
139788,
139789,
139790,
139791,
364902,
},
["Stendardo dell'Impero dei Mantid"] = {
139773,
139775,
139776,
},
["Frantumazione di Pietra"] = {
139777,
213577,
213578,
216124,
216189,
289004,
},
["Antico Distributore di Linfa"] = {
139779,
},
["Mantid Religioso"] = {
139780,
},
["Faro Sonoro Inerte"] = {
139781,
},
["Resti di un Eletto"] = {
139782,
},
["Lampada dei Mantid"] = {
139783,
},
["Collettore di Polline"] = {
139784,
},
["Contenitore di Linfa dei Kypari"] = {
139785,
},
["Razziatore dei Cieli dei Mantid"] = {
139786,
},
["Generatore d'Impulso Sonico"] = {
139787,
},
["Bottino!"] = {
139792,
303778,
},
["Statue Chest Summon"] = {
139793,
},
["Frantumazione Selvaggia"] = {
139795,
139796,
139797,
1298922,
1298924,
1298933,
},
["Piastrella delle Fiamme"] = {
139799,
250450,
250452,
},
["Piastrella della Nuvola"] = {
139800,
250459,
250460,
330751,
464063,
},
["Piastrella del Fulmine"] = {
139801,
250456,
250457,
298303,
},
["Piastrella delle Frecce"] = {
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
["Ruggito Trionfale"] = {
139815,
140920,
140921,
203712,
354405,
},
["Braci"] = {
139822,
139834,
139835,
139836,
169012,
222572,
264364,
407314,
407315,
456311,
1278780,
1291113,
},
["Something Foul is Afoot"] = {
139825,
},
["Agonia e Anima"] = {
139826,
},
["Zao'cho il Perfido"] = {
139827,
},
["Rocks Fall, People Die"] = {
139828,
},
["Occhi del Re del Tuono"] = {
139829,
},
["Domare la Tempesta"] = {
139830,
},
["Lamento per la Regina"] = {
139831,
},
["Appiccicoso"] = {
139833,
141036,
448457,
448459,
468955,
},
["Pugno di Ghiaccio"] = {
139837,
216432,
},
["Lancio Soldi"] = {
139849,
},
["Teleport All to Depths"] = {
139852,
},
["Torrente di Ghiaccio"] = {
139857,
139866,
139870,
139889,
139890,
140213,
},
["Arrivo della Tempesta"] = {
139871,
139874,
},
["Player Farm - Summon Squatting Virmen (Stunned)"] = {
139879,
},
["Mod Scale -10% [DNT]"] = {
139880,
},
["Ahia!"] = {
139882,
404742,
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
["Assalto Termico"] = {
139894,
},
["Player Farm - Reverse Cast Summon Squatting Virmen (Stunned)"] = {
139896,
},
["Sbuffo di Polvere del Leproratto"] = {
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
["Termodinamica"] = {
139913,
},
["[DND] Pierre"] = {
139915,
},
["Evocazione: Contadino Yoon"] = {
139916,
},
["Espansione Termica"] = {
139917,
139921,
139971,
},
["[DND] Pierre 1"] = {
139918,
},
["Bersaglio: Scambio di Materia"] = {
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
["Tranciacaviglie Zandalari"] = {
139932,
},
["Falciapiedi Zandalari"] = {
139933,
},
["Mordidita Zandalari"] = {
139934,
},
["Intro Scene Prevention Aura"] = {
139935,
},
["Frenesia dell'Idra"] = {
139942,
},
["Summon Stern Eye Wrapper [DNT]"] = {
139946,
},
["Anim Replacement: Swim/Fly -> Walk"] = {
139950,
},
["Timed Run Started Spell"] = {
139955,
},
["Thunder Forged Spear Cosmetic Sparkles"] = {
139956,
},
["Potenziamento Lancia della Folgore"] = {
139959,
},
["Hozen Faction Set, Hated"] = {
139962,
},
["Oscurità Opprimente"] = {
139964,
160510,
181614,
181615,
181616,
251743,
252909,
353040,
353491,
359932,
436704,
447023,
447025,
447042,
447047,
447049,
447075,
447104,
447107,
447112,
447119,
447120,
447150,
447154,
447236,
447237,
450633,
450635,
463083,
1226947,
1248709,
1270255,
1286258,
1286263,
1286264,
},
["Lancio Semi di Fiorsonoro"] = {
139975,
},
["Lancio Semi di Radiserpe"] = {
139977,
},
["Lancio Semi di Enigma"] = {
139978,
},
["Lancio Semi di Magibulbo"] = {
139981,
},
["Lancio Semi di Cactus di Tagliavento"] = {
139983,
},
["Dest Facing Targeting Primer"] = {
139985,
},
["Lancio Semi di Foglia Carnivora"] = {
139986,
},
["See Anduin's Cane in Mason's Folly"] = {
139988,
},
["See Anduin at Mason's Folly"] = {
139989,
},
["Evocazione: Sha Prosciugante"] = {
139990,
},
["Mason's Folly Finale Event"] = {
139999,
},
["Tempo Limitato"] = {
140000,
},
["Possesso Lancia della Folgore"] = {
140004,
},
["Scenario Completion Blackout Aura"] = {
140005,
},
["Summon Treasure Saurok"] = {
140008,
},
["Improvvisamente, un Saurok del Tesoro!"] = {
140009,
},
["Sopore Eterno"] = {
140011,
},
["Assalto della Lancia della Folgore"] = {
140012,
},
["Al'chukla Credit"] = {
140015,
},
["Lancia della Folgore Infoderata"] = {
140017,
},
["Raggio Carico"] = {
140018,
},
["Raggio Carico (Mano Destra)"] = {
140020,
},
["Activate All Anvils"] = {
140027,
},
["Arcane Amplifier Visual"] = {
140028,
},
["Scaglia di Idra"] = {
140029,
},
["Catene Pesanti"] = {
140030,
140032,
218597,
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
["Potenziatore Arcano Malfunzionante"] = {
140039,
140042,
140045,
},
["Magnificenza del Cuoio"] = {
140040,
},
["Magnificenza delle Scaglie"] = {
140041,
},
["Assalto della Folgore Fulminante"] = {
140043,
},
["Cuore della Serpe"] = {
140050,
},
["Cinders Backup"] = {
140053,
},
["Evocazione: Cavalcatura Personaggio"] = {
140056,
140093,
140119,
140126,
},
["Diamante Primordiale"] = {
140060,
},
["Rigenerazione Celestiale"] = {
140065,
},
["Mano di Fuoco"] = {
140066,
},
["Teletrasporto: Cimitero"] = {
140072,
},
["Creazione Corona del Paradiso"] = {
140073,
},
["Fuori dall'Area Missione"] = {
140078,
},
["Scatto del Berserker"] = {
140079,
158986,
159001,
159002,
159004,
159028,
159029,
159055,
160460,
163180,
163823,
170208,
170211,
},
["Missili di Fuoco"] = {
140083,
},
["Respinta Lontana Sinistra"] = {
140085,
},
["Respinta Lontana Destra"] = {
140086,
},
["Protezione dall'Area Missione"] = {
140089,
140792,
},
["Summon Boardgame Event Bunny"] = {
140091,
},
["Artigli Infetti"] = {
140092,
140094,
150372,
150373,
158498,
167571,
207272,
247361,
247362,
432550,
432551,
454840,
454841,
1241786,
1241792,
},
["Stairway Action Trigger Delay"] = {
140096,
},
["Evocazione: Scena Introduttiva"] = {
140097,
140130,
142541,
146710,
},
["Teletrasporto: Landa Putrida"] = {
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
["Rabbia degli Zandalari"] = {
140108,
},
["Attivazione Incudine Casuale"] = {
140111,
},
["Energia Vile"] = {
140116,
140135,
140136,
140137,
140141,
140159,
140160,
140161,
140163,
140164,
215378,
224219,
233111,
239496,
240121,
},
["Postura a Barriera"] = {
140117,
},
["Defender Self Stun DND"] = {
140120,
},
["Expose Self"] = {
140131,
140133,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Scintilla di Vita di Zanza"] = {
140142,
},
["Fregio della Furia dei Predatori del Sole"] = {
140143,
},
["Fregio Superiore della Furia dei Predatori del Sole"] = {
140144,
},
["Fregio della Rivalsa del Kirin Tor"] = {
140145,
},
["Fregio Superiore della Rivalsa del Kirin Tor"] = {
140147,
},
["Nether Wyrm Spawn"] = {
140151,
},
["Fregio dell'Avanzata degli Shandaren"] = {
140152,
},
["Evocazione: Cavaliere Zandalari"] = {
140153,
},
["Veleno di Tristo Petalo"] = {
140154,
},
["Force Cast - Summon Zandalari Rider"] = {
140155,
},
["Apertura Tesoro Ritrovato"] = {
140156,
},
["Shoot - Zandalari Mount"] = {
140157,
},
["Shoot - Zandalari Troll"] = {
140158,
},
["Progetto d'Addestramento: Piccone di Ectoferro"] = {
140165,
},
["Progetto d'Addestramento: Cornice di Ectoferro"] = {
140166,
},
["Progetto d'Addestramento: Tegame di Ectoferro"] = {
140167,
},
["Progetto d'Addestramento: Statua di Ectoferro"] = {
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
["Creazione Pietre Rituali degli Shan'ze"] = {
140175,
},
["Create Shan'ze Ritual Stones Timer"] = {
140176,
},
["Aculeo Fatuo"] = {
140178,
203593,
211476,
211478,
246090,
246091,
246092,
},
["Tempesta Avvinghiante"] = {
140180,
},
["Zaino di Pelle Magnifica"] = {
140185,
},
["Bridge Event"] = {
140186,
},
["Evocazione: Immagine di Irathion"] = {
140195,
141591,
141593,
141595,
141596,
141603,
141605,
141670,
},
["Wrathion's Wings"] = {
140197,
140520,
},
["Maledizione della Pietra"] = {
140207,
182131,
224563,
259817,
369365,
},
["Vento Infuocato"] = {
140208,
1246227,
},
["Wrathion Comment"] = {
140214,
},
["Frantumazione Riverberante"] = {
140220,
140221,
140224,
140225,
},
["Grand'Encomio della Rivalsa del Kirin Tor"] = {
140226,
},
["Grand'Encomio della Furia dei Predatori del Sole"] = {
140228,
},
["Grand'Encomio dell'Avanzata degli Shandaren"] = {
140235,
},
["Rannuvolamento"] = {
140236,
140239,
140240,
140241,
140244,
140261,
212707,
212708,
212709,
212710,
212711,
212712,
215294,
436201,
},
["Zul'chaka Cosmetic"] = {
140237,
},
["Ra-den - LFR Rep Gain"] = {
140242,
},
["Spirito Eterno"] = {
140247,
},
["Cornofurente Primordiale Dorato"] = {
140249,
},
["Cornofurente Primordiale Cremisi"] = {
140250,
},
["Ondata di Forza"] = {
140254,
140256,
140257,
140259,
},
["Purple Fire Cosmetic"] = {
140255,
},
["Furto Ordini per l'Officina"] = {
140260,
},
["AICast Stealing Workshop Orders"] = {
140262,
},
["Force Cast - Summon Elemental"] = {
140264,
},
["Summon Thunder King Finale"] = {
140265,
},
["Colpo Dritto"] = {
140267,
140273,
140399,
},
["Estrazione Sangue"] = {
140278,
},
["Dispersione di Sangue"] = {
140279,
},
["Player Targeted Fire Balls"] = {
140280,
},
["Fontana di Teschi"] = {
140281,
140282,
140283,
140284,
},
["Player Targeted Frost Balls"] = {
140285,
},
["Player Targeted Poison Balls"] = {
140286,
},
["Player Targeted Arcane Balls"] = {
140287,
},
["Cura Ossea"] = {
140290,
},
["Rinforzo Osseo"] = {
140291,
},
["Faro del Kirin Tor"] = {
140292,
140294,
140295,
},
["Tira Ossa"] = {
140293,
},
["Scudo Conduttivo"] = {
140296,
},
["Faro dei Predatori del Sole"] = {
140297,
140298,
140300,
},
["Add to Participating Percentage"] = {
140302,
140303,
},
["Quest Turn-In Check"] = {
140304,
140305,
},
["Ossessionato"] = {
140306,
152838,
198162,
214029,
314731,
344767,
344768,
403749,
403778,
412447,
1299209,
1299211,
},
["Frustata Solare"] = {
140311,
},
["Ritirata Tattica"] = {
140312,
156220,
156883,
339651,
339654,
366866,
366869,
389688,
389890,
},
["Rotazione Potente"] = {
140313,
140314,
},
["Inno del Silenzio"] = {
140315,
},
["Frantumazione Elettrica"] = {
140316,
},
["Sguardo dello Spirito"] = {
140322,
140669,
140675,
},
["Scintilla dell'Arcanital"] = {
140324,
},
["Eruzione di Gas"] = {
140325,
140326,
140336,
},
["Ondate di Luce"] = {
140327,
140330,
},
["Alacrità Benedetta di Xuen"] = {
140331,
},
["Water Splash (Self) - Aura"] = {
140332,
},
["Carica della Forgia dei Fulmini"] = {
140334,
140382,
140487,
140489,
},
["Barile di Birra"] = {
140335,
422465,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["Holding the Heart"] = {
140338,
},
["Presa del Terrore"] = {
140340,
140341,
140342,
140344,
255189,
413046,
},
["Attivazione Incudine Vicina"] = {
140343,
},
["Evocazione: Bomba di Taoshi"] = {
140345,
},
["Sfregio Lunare"] = {
140346,
},
["Forza Proiettiva"] = {
140347,
},
["Rotazione Valorosa"] = {
140349,
},
["Deactivate All Anvils"] = {
140350,
140545,
},
["Aberserk"] = {
140352,
},
["Getti di Fuoco"] = {
140354,
140357,
140358,
140373,
},
["Scudo di Vento"] = {
140356,
140372,
},
["Dead Leviathan Cosmetic"] = {
140359,
},
["Trascinamento Arcano"] = {
140360,
385351,
385353,
},
["Jump to Target"] = {
140361,
},
["Stendardo della Rivalsa del Kirin Tor"] = {
140365,
},
["Stendardo della Furia dei Predatori del Sole"] = {
140370,
},
["Aculeo Glaciale"] = {
140377,
199509,
199786,
199844,
214325,
228600,
284840,
284844,
338488,
338493,
338560,
338561,
338622,
346529,
346531,
346534,
346544,
346578,
388033,
1236209,
1236211,
1262860,
1262862,
1292270,
1294151,
1294152,
1294155,
1294156,
},
["Affondo Fiammeggiante"] = {
140378,
},
["Quest Bang for PvE vs. PvP Choice"] = {
140379,
},
["Scudo di Sputo dell'Idra"] = {
140380,
},
["Destroy Staff of Antonidas"] = {
140386,
},
["Trigger Iris Cinematic"] = {
140388,
},
["Richiamo Pterrordattilo"] = {
140389,
253041,
281048,
},
["Spazzata Vigorosa"] = {
140390,
392338,
392341,
},
["Teletrasporto: Fossa di Creazione dei Saurok"] = {
140395,
},
["Scossa Sismica Fetida"] = {
140397,
140405,
140406,
140407,
},
["Batosta"] = {
140398,
161397,
162306,
174087,
174464,
257817,
257818,
260214,
363388,
432068,
456246,
458228,
458685,
459799,
1216186,
1252738,
1252741,
},
["Marchio del Profeta"] = {
140400,
},
["Urlo Stridulo"] = {
140408,
144039,
324293,
},
["Urto del Gigantosauro"] = {
140409,
},
["Ruggito del Gigantosauro"] = {
140411,
},
["Schianto della Gravità"] = {
140412,
140413,
140420,
},
["Forza dei Loa"] = {
140415,
140422,
},
["Loa del Devasauro"] = {
140417,
},
["Rigurgito Acido"] = {
140424,
140427,
},
["Risveglio Ubriaco"] = {
140426,
},
["Svenuto"] = {
140430,
174794,
332501,
1227179,
1253314,
},
["Sbronza"] = {
140432,
},
["Mal di Testa Lancinante"] = {
140434,
},
["Recupero Vitale"] = {
140435,
177928,
314597,
1231411,
1231418,
1248165,
},
["Assalto dalle Ombre"] = {
140437,
140438,
196958,
222775,
248139,
},
["Wipe Threat on Non Tanks"] = {
140440,
},
["Scrollamento"] = {
140448,
219109,
219111,
297284,
337832,
429878,
},
["Bombe Fumogene"] = {
140467,
140625,
},
["Summon Channel Target"] = {
140473,
},
["Target Channel Target"] = {
140477,
},
["Pull Nearby Targets"] = {
140479,
},
["Cosmetic - Submerge Emerge"] = {
140483,
179813,
281455,
390806,
},
["Create Frozen Rune Trap Area Trigger"] = {
140484,
},
["Trappola della Runa Congelata"] = {
140485,
},
["Flagello della Pietra"] = {
140486,
},
["Evocazione: Portale per l'Isola del Tuono"] = {
140491,
140492,
},
["Maledizione delle Lingue Blateranti"] = {
140496,
},
["Eredità di Sangue"] = {
140497,
140498,
},
["Disattivazione Campo di Forza"] = {
140500,
},
["Pozza Instabile"] = {
140506,
},
["Mutazione Instabile"] = {
140508,
141094,
268810,
374365,
374372,
376199,
376212,
376278,
408788,
409876,
},
["Mutazione Primordius Instabile"] = {
140509,
},
["Cessazione"] = {
140511,
140513,
140514,
140515,
140517,
140519,
},
["Cease Teleport"] = {
140512,
},
["Spirit Mask Death"] = {
140518,
},
["Fiumi di Sangue"] = {
140526,
140550,
140556,
},
["Desistenza"] = {
140531,
},
["Solido"] = {
140532,
253785,
},
["Veleno Incantato"] = {
140541,
223101,
1316541,
},
["Ascia Potenziata"] = {
140543,
},
["Abominio Mutato"] = {
140544,
},
["Completamente Mutato"] = {
140546,
140706,
},
["Save/Dismiss Pet"] = {
140557,
},
["Restore Pet"] = {
140558,
161132,
},
["Break Player Targetting"] = {
140562,
},
["Tocco di Ksu'la"] = {
140568,
},
["Lezione di Icaro"] = {
140571,
},
["Guardiano Eterno"] = {
140577,
267922,
267923,
269351,
269361,
},
["Bell Channel"] = {
140579,
},
["Sound Effect Aura 1"] = {
140585,
},
["Sound Effect Aura 2"] = {
140587,
},
["Sound Effect Aura 3"] = {
140588,
},
["Sound Effect Aura 4"] = {
140589,
},
["Sound Effect Aura 5"] = {
140590,
},
["Sound Effect Aura 6"] = {
140591,
},
["Dropped [DNT]"] = {
140593,
},
["Esplosione Fungina"] = {
140596,
140598,
174564,
415345,
415356,
425315,
425318,
425319,
1241213,
1292177,
1292292,
1305618,
1305772,
1310992,
},
["Richiamo Sonico"] = {
140600,
},
["Maestà di Moira"] = {
140602,
435177,
},
["Internal Maze Test CCW [DNT]"] = {
140603,
},
["Internal Maze Test CW [DNT]"] = {
140604,
},
["Reliquary Pick (Creature Visual)"] = {
140607,
},
["Generic Area Trigger (On Interact)"] = {
140610,
},
["Reliquary Pick (Create Area Trigger)"] = {
140611,
},
["Guarigione di Moira"] = {
140614,
448092,
448093,
448531,
},
["Frammenti Rocciosi"] = {
140616,
},
["Spore di Funghi"] = {
140620,
140621,
174539,
},
["Attivazione Campana"] = {
140627,
},
["Prigione Eterna"] = {
140629,
},
["Ali Brune dei Mantid"] = {
140633,
},
["Evocazione: Elementali"] = {
140634,
140635,
140636,
212450,
},
["Barriera dell'Arcanital"] = {
140661,
140662,
},
["Zero Probabilità di Critico"] = {
140664,
},
["Cancel Scene Aura"] = {
140670,
},
["Ruggito Orribile"] = {
140673,
},
["Urto del Tremore"] = {
140676,
},
["Lancio Stalattite"] = {
140677,
},
["Nebbie Soffocanti"] = {
140682,
186338,
186339,
186347,
241182,
241183,
241184,
},
["Soffio Corrosivo"] = {
140684,
140685,
140686,
162236,
162238,
174453,
176444,
176707,
283578,
283621,
283623,
298768,
298769,
385172,
413483,
1296957,
1301491,
1301493,
1303103,
},
["Flagquest The Mission"] = {
140698,
},
["Scudo di Cristallo: Livello Massimo!"] = {
140701,
},
["Defending the Rift Kill Credit - backup"] = {
140705,
},
["Channeling Storms"] = {
140708,
},
["Recluta della Squadra Gob"] = {
140713,
140714,
142021,
142022,
142783,
142784,
},
["See Chat Bubble on Toya"] = {
140723,
},
["[DNT] Tell Feather to Loop Hold"] = {
140732,
},
["Correzione Bevanda"] = {
140738,
},
["Bevanda Scorretta"] = {
140739,
},
["Mingus Actor Slain"] = {
140745,
},
["Fuoco dei Titani"] = {
140746,
140747,
},
["Bagliore dei Titani"] = {
140748,
140750,
},
["Sguardo dei Titani"] = {
140754,
140755,
},
["Palla Bersaglio"] = {
140770,
140771,
465285,
},
["Ping Quilen Statue Mount Bunny"] = {
140773,
},
["Helm of Command Protection"] = {
140782,
},
["Destroy Sceptre"] = {
140783,
},
["Cancel Taoshi Aura on Demon Creator"] = {
140785,
},
["Feed Appearance Spell (Alternate Color) [DNT]"] = {
140788,
},
["Cancel Thunderous Innervation on Players"] = {
140791,
},
["Start Seek the Singal"] = {
140793,
},
["Dippy/Doopy Actor Slain"] = {
140796,
},
["Blessed Transformation Light"] = {
140799,
},
["Start Infiltrate the Temple"] = {
140802,
},
["Hexagon Area 01"] = {
140822,
},
["Hexagon Area 02"] = {
140823,
},
["Hexagon Area 03"] = {
140824,
},
["Hexagon Area 04"] = {
140825,
},
["Hexagon Area 05"] = {
140826,
},
["Hexagon Area 06"] = {
140827,
},
["Hexagon Master"] = {
140828,
},
["Veleno Automatico"] = {
140829,
},
["Evocazione: Veleno"] = {
140830,
166108,
},
["Veleno Tremendo"] = {
140831,
140999,
141000,
141001,
141002,
141007,
141012,
},
["Esplosione Veleno Tremendo"] = {
140832,
},
["Internal Brawl Test"] = {
140840,
},
["Corazza di Scaglie Artigianale del Gladiatore Truce"] = {
140841,
},
["Spallacci a Piastre Oscure Artigianali del Gladiatore Truce"] = {
140842,
},
["Gambali Foderati a Piastre Oscure Artigianali del Gladiatore Truce"] = {
140843,
},
["Elmo a Piastre Oscure Artigianale del Gladiatore Truce"] = {
140844,
},
["Guanti Lunghi a Piastre Oscure Artigianali del Gladiatore Truce"] = {
140845,
},
["Corazza a Piastre Oscure Artigianale del Gladiatore Truce"] = {
140846,
},
["Stasi Oculare"] = {
140849,
143006,
},
["Cavalcatura Hexos"] = {
140850,
},
["[DNT] Durumu Entrance Stalker"] = {
140853,
},
["Teleport to Durumu [DNT]"] = {
140854,
},
["Scazzottata"] = {
140858,
},
["Schivata a Sinistra"] = {
140859,
},
["Schivata a Destra"] = {
140860,
},
["Schivata Indietro"] = {
140861,
},
["Gancio Destro"] = {
140862,
141100,
330264,
},
["I am Nibbly"] = {
140864,
},
["Beneficio di Nibbly"] = {
140865,
},
["Life Drain Warning[DNT]"] = {
140866,
},
["Effetto dell'Hozen-fu Estremo"] = {
140872,
},
["Schivata e Ritorno"] = {
140873,
},
["Evocazione: Veicolo di Ty'thar"] = {
140875,
},
["Carrello Minerario dell'Alleanza"] = {
140876,
},
["Admiral Rogers Script Effect"] = {
140885,
},
["Ty'thar Death Prevention Aura"] = {
140887,
},
["Kapow!"] = {
140889,
},
["MAZE STARTS HERE  - 1 [DNT]"] = {
140898,
},
["MAZE STARTS HERE  - 2 [DNT]"] = {
140899,
},
["MAZE STARTS HERE  - 3 [DNT]"] = {
140900,
},
["MAZE STARTS HERE  - 4 [DNT]"] = {
140901,
},
["MAZE STARTS HERE  - 5 [DNT]"] = {
140902,
},
["MAZE STARTS HERE  - 6 [DNT]"] = {
140903,
},
["MAZE STARTS HERE  - 7 [DNT]"] = {
140904,
},
["MAZE STARTS HERE  - 8 [DNT]"] = {
140905,
},
["MAZE STARTS HERE  - 9 [DNT]"] = {
140906,
},
["MAZE STARTS HERE  - 10 [DNT]"] = {
140907,
},
["MAZE STARTS HERE  - 11 [DNT]"] = {
140908,
},
["MAZE STARTS HERE  - 12 [DNT]"] = {
140909,
},
["MAZE STARTS HERE  - 13 [DNT]"] = {
140910,
},
["MAZE STARTS HERE  - Collected [DNT]"] = {
140911,
},
["Piazzamento Scatola Esplosiva"] = {
140912,
},
["Ritorno"] = {
140915,
221420,
230441,
237066,
239314,
243304,
261007,
267449,
273482,
275231,
277183,
285063,
285066,
292764,
306366,
361227,
366150,
369500,
369501,
374292,
401317,
404889,
406826,
406827,
406828,
411584,
418014,
443183,
458699,
461526,
471435,
1225694,
1230686,
1262257,
1262674,
1268892,
1268907,
1268908,
1268913,
1287705,
},
["Fusibili Leggeri"] = {
140918,
},
["Ingresso Sigillato"] = {
140923,
},
["Boom Boom in Scatola Migliorato"] = {
140924,
},
["Relog Catcher"] = {
140925,
},
["Test Cone Spell"] = {
140927,
},
["Canalizzazione Sigillo"] = {
140929,
},
["Scatola Esplosiva"] = {
140930,
},
["Evocazione: Spirito di Cornofurente"] = {
140945,
140947,
},
["Ossessione Furente"] = {
140946,
},
["Legame Debole"] = {
140948,
140949,
},
["Esplosione Carico dei Grumyan"] = {
140950,
298063,
},
["Portarovina"] = {
140954,
},
["Portabene Giusto"] = {
140955,
},
["Gloves Up"] = {
140957,
},
["Lancio Portabene"] = {
140962,
},
["Evocazione: Portabene"] = {
140964,
},
["Lancio Portamale"] = {
140967,
},
["Evocazione: Portamale"] = {
140968,
},
["Lancio Portachissà"] = {
140969,
},
["Portamale"] = {
140975,
},
["Corruzione Goblin"] = {
140980,
143386,
},
["Melodia del Flauto Dolce"] = {
140982,
},
["Sonata del Flauto Dolce"] = {
140983,
},
["Aura del Portabene Corrotto"] = {
140986,
},
["Lancio Piede Portabene"] = {
140988,
},
["Npc Join Player Party Test Spell (Internal Only)"] = {
140989,
},
["Smallest Bomb Slain"] = {
140992,
},
["Durumu Eye Trail - Orange [DNT]"] = {
141006,
},
["Durumu Eye Trail - Red [DNT]"] = {
141008,
},
["Durumu Eye Trail - Blue [DNT]"] = {
141009,
},
["Durumu Eye Trail - Yellow [DNT]"] = {
141010,
},
["Pozza di Sputo"] = {
141013,
},
["Exit Chamber [DNT]"] = {
141014,
},
["Cosmetic - Parachute (Chest)"] = {
141016,
},
["Sing"] = {
141017,
141018,
},
["Evocazione: Portabene Corrotto"] = {
141019,
},
["Richiamo Portabene Corrotto"] = {
141020,
},
["Portabene Corrotto"] = {
141027,
},
["Possesso Carico dei Grumyan"] = {
141029,
},
["Detonazione Piumata"] = {
141038,
141039,
},
["Jump Nearby on Spawn"] = {
141040,
},
["Pugni a Raffica"] = {
141046,
},
["Gnomish Tesla Coil Visual"] = {
141047,
},
["Stealth and Invisibility Detection [DNT]"] = {
141048,
141753,
141956,
413451,
},
["Effects Test"] = {
141049,
},
["Effects Test - Clean-Up"] = {
141050,
},
["Salto Inquietante"] = {
141053,
},
["Leave Player Party"] = {
141057,
144417,
221181,
},
["Sovraccaricato!"] = {
141059,
293935,
},
["Sasso, Carta, Forbici!"] = {
141060,
141206,
},
["Cast Filter[DNT]"] = {
141062,
289554,
},
["Lady Hat"] = {
141063,
},
["Sovraccarico Bobina Elettromagnetica"] = {
141065,
},
["Sasso"] = {
141067,
141070,
},
["Fuse Visual"] = {
141068,
141075,
},
["Carta"] = {
141071,
141072,
},
["Forbici"] = {
141073,
141074,
141358,
},
["Activate After Fight Feathers[DNT]"] = {
141079,
},
["Experimental: Glowing Wolf Eyes"] = {
141080,
},
["Corazzato"] = {
141084,
},
["Attivazione Barile Casuale"] = {
141099,
141847,
},
["Evocazione: Fusibile"] = {
141101,
},
["Colpo al Corpo"] = {
141102,
},
["Jeremy's Time Spell"] = {
141118,
},
["B.E.C.C.O. Elettrico"] = {
141129,
},
["Totem dello Sguardo Lontano"] = {
141130,
155101,
},
["Rimbalzo Critico!"] = {
141142,
},
["Parata di Stocco"] = {
141152,
},
["Esperimento Fallito"] = {
141155,
},
["Vase Artifact (Creature Visual)"] = {
141160,
},
["Vase Artifact (Create Area Trigger)"] = {
141161,
},
["Bonus Vaso"] = {
141163,
},
["Book Artifact (Creature Visual)"] = {
141164,
},
["Book Artifact (Create Area Trigger)"] = {
141165,
},
["Bonus Libro"] = {
141166,
},
["Bonus Pergamena"] = {
141169,
},
["Scroll Artifact (Create Area Trigger)"] = {
141171,
},
["Scroll Artifact (Creature Visual)"] = {
141172,
},
["Canalizzazione Sperimentale"] = {
141185,
},
["Nucleo d'Ambra"] = {
141186,
},
["Assalto Verticale"] = {
141187,
142894,
},
["Assalto Cieco"] = {
141189,
141290,
246120,
246377,
442913,
},
["Vagabondaggio"] = {
141191,
141292,
246122,
412464,
433030,
442915,
1315471,
},
["Fendente Cieco"] = {
141192,
442919,
},
["Cassa di Manufatti"] = {
141194,
},
["Crate of Artifacts (Create Area Trigger)"] = {
141195,
},
["Crate of Artifacts (Creature Visual)"] = {
141196,
},
["Attivazione Fendente"] = {
141197,
},
["Sassaiola"] = {
141200,
141201,
},
["Scudo di Urtharges"] = {
141203,
141387,
},
["Horde Flag Carrier Faction Reaction"] = {
141204,
},
["Alliance Flag Carrier Faction Reaction"] = {
141205,
},
["Shoot! Reverse Cast"] = {
141207,
},
["RPS Winner Check"] = {
141209,
},
["Carrello Minerario dell'Orda"] = {
141210,
},
["Marchio del Cecchino"] = {
141222,
141223,
},
["Scegli Sasso"] = {
141224,
141226,
},
["Venti Superiori"] = {
141225,
200931,
200947,
471545,
473837,
473922,
473934,
473935,
1217180,
},
["Artifact Pickup - Normal (Visual Only)"] = {
141227,
},
["Evocazione: Ninnola"] = {
141228,
},
["Pronto a Scaricare..."] = {
141230,
},
["Affondo Ascendente"] = {
141235,
315597,
},
["Evocazione: Venti Superiori"] = {
141236,
},
["Lancio Carta"] = {
141237,
262894,
321095,
},
["Coolup Slap"] = {
141238,
},
["Evocazione: Sassi Deboli"] = {
141239,
141240,
},
["Collezione di Manufatti"] = {
141241,
},
["Sassi Deboli"] = {
141242,
141247,
},
["Spellcast Omni Freeze"] = {
141245,
},
["Evocazione: Sassi"] = {
141246,
141248,
},
["Carta Avvolge Sasso"] = {
141249,
},
["Pareggio (Sasso)"] = {
141250,
},
["Allenamento"] = {
141252,
198217,
266116,
389581,
411113,
1224699,
1224707,
},
["Base di Venus Acchiappamosche"] = {
141253,
},
["Goren Visual"] = {
141254,
154451,
},
["Evocazione: Servitore della Sabbia"] = {
141257,
},
["Teletrasporto di Thatt"] = {
141260,
},
["Evocazione: Venus Acchiappamosche"] = {
141261,
},
["Bersaglio Bombe Sganciate"] = {
141263,
141443,
142859,
},
["Venus Acchiappamosche"] = {
141265,
},
["Scegli Carta"] = {
141267,
141338,
},
["Lancio Forbici"] = {
141268,
},
["Evocazione: Forbici Spezzate"] = {
141269,
141270,
},
["Reverse Cast Give Credit 1"] = {
141272,
},
["Cappello della Principessa"] = {
141273,
},
["Reverse Cast Give Credit 2"] = {
141275,
},
["Evocazione: Ga'nar"] = {
141279,
143664,
143891,
149075,
149567,
149760,
149774,
150151,
151700,
},
["Explosives Stash Cosmetic"] = {
141280,
143418,
},
["Run To Cache Dummy"] = {
141281,
},
["Dropping Gunpowder Cosmetic"] = {
141282,
},
["Sword Face"] = {
141283,
},
["Gunpowder Drop Channel Cosmetic"] = {
141284,
},
["Gunpowder Trail Channel Cosmetic"] = {
141285,
},
["Summon Vehicle to Ride to Exiles"] = {
141287,
},
["Artifact Pickup - Combo Bonus (Visual Only)"] = {
141289,
},
["Summon Vehicle to Ride to Canyon"] = {
141291,
},
["Spazzata Selvaggia"] = {
141293,
155290,
238246,
238660,
289384,
401366,
403790,
1237889,
},
["KneelLoop Anim Kit Flavor"] = {
141296,
},
["Reverse Cast Give Credit 3"] = {
141297,
},
["Give Wolf Credit 3 + Apply Aura"] = {
141298,
},
["Guscio"] = {
141303,
271173,
271338,
271340,
271341,
271342,
271343,
271344,
271345,
271346,
271347,
271348,
271349,
271350,
271351,
271352,
271353,
271354,
271355,
271356,
271357,
271358,
271359,
271360,
271361,
271362,
271363,
271939,
},
["Kill Credit: Frostwolf Exile"] = {
141312,
},
["Riproduzione Scena"] = {
141313,
1308558,
151119,
155901,
213175,
279645,
291067,
291237,
292153,
311007,
318810,
325363,
326252,
328645,
330502,
333035,
333196,
333309,
334087,
334571,
343493,
347672,
353709,
358532,
362977,
366397,
366414,
421099,
421138,
422707,
422708,
422709,
422710,
422711,
422715,
422718,
422719,
428527,
428528,
441666,
447386,
450046,
454467,
455916,
455918,
455920,
455921,
455922,
459951,
460128,
460192,
464916,
465656,
465846,
466936,
467652,
467654,
467659,
467661,
467702,
467703,
467706,
467711,
467712,
467713,
469988,
473018,
1242762,
1250547,
1282849,
1282851,
1287311,
1287338,
},
["Cannone Laser"] = {
141314,
},
["Ira Zandalari"] = {
141315,
},
["Liberazione Esploratore"] = {
141316,
},
["Individuazione Tracce di Sangue"] = {
141320,
141322,
143307,
},
["Tracking a Blood Trail - Clean Up"] = {
141321,
},
["Vampirico"] = {
141324,
142151,
},
["Elemental Death (General Trigger 1 on Boss)"] = {
141328,
},
["Stendardo dell'Ira Zandalari"] = {
141329,
142669,
},
["Chain Lightning Visual"] = {
141335,
415274,
},
["Hose Cosmetic Spell"] = {
141336,
},
["Il Re e il Concilio"] = {
141337,
},
["Il Capoguerra e l'Oscurità"] = {
141339,
},
["Evocazione: Libri Strappati"] = {
141343,
141344,
},
["Il Capoguerra e l'Oscurità - Completo"] = {
141347,
},
["Scegli Forbici"] = {
141348,
141349,
},
["Pareggio (Carta)"] = {
141350,
},
["Pareggio (Forbici)"] = {
141351,
},
["Evocazione: Forbici"] = {
141352,
141353,
},
["Razzo Abbastanza Preciso"] = {
141359,
141361,
},
["Creazione Minerale di Ectoferro"] = {
141363,
},
["Scenario: Lame nel Buio"] = {
141364,
},
["Scenario: Armarsi di Pazienza"] = {
141366,
},
["Scenario: Battaglia in Mare Aperto"] = {
141367,
},
["Scenario: Neve Insanguinata"] = {
141368,
},
["Scenario: Segreti di Fiamma Furente"] = {
141372,
},
["Scenario: Cuore Oscuro di Pandaria"] = {
141375,
},
["Consegna Rifornimenti"] = {
141378,
287474,
287572,
384297,
384328,
384402,
387875,
1239304,
},
["Fucilata"] = {
141381,
149308,
149309,
149317,
370291,
370292,
},
["Path of the Last Emperor: Summon Seer Hao Pham Roo"] = {
141384,
},
["Totem del Gelo"] = {
141386,
},
["Munizioni per Fucile"] = {
141389,
149310,
},
["Munizioni Esaurite"] = {
141390,
149311,
158340,
},
["Colpo al Lealista"] = {
141392,
},
["Modalità Assalto"] = {
141395,
},
["Assalto Intensificante"] = {
141396,
},
["Vento Congelante"] = {
141397,
},
["Modalità Artiglieria"] = {
141400,
246301,
},
["Artiglieria di Precisione"] = {
141401,
},
["Evocazione: H2-0"] = {
141402,
},
["Lancio Fuoco"] = {
141403,
141405,
},
["Creazione Kyparite"] = {
141406,
},
["Evocazione: Pozza di Fuoco"] = {
141408,
},
["Evocazione: Congelamento Solido"] = {
141409,
314873,
},
["Libri Strappati"] = {
141412,
},
["Amicone"] = {
141414,
},
["Frantumazione Magica"] = {
141421,
},
["Saggezza di Hekima"] = {
141423,
},
["Schizzo di Veleno"] = {
141427,
},
["Tormenta Gelaossa"] = {
141428,
},
["Taglietti di Carta"] = {
141429,
},
["Palla di Carta"] = {
141431,
},
["Fine Scena"] = {
141432,
},
["Piccolo Lupo Cattivo"] = {
141433,
},
["Custode del Serraglio"] = {
141434,
},
["Abissale dello Spaziofatuo"] = {
141435,
},
["Plasmamaree"] = {
141436,
},
["Ondina Corrotta"] = {
141437,
},
["Maledizione Buona"] = {
141444,
},
["Inseguitore Spiraguzza"] = {
141446,
},
["Razziatore Tascabile"] = {
141447,
},
["Invocatore del Vuoto Minore"] = {
141448,
},
["Cucciolo di Dragofalco Fenice"] = {
141449,
},
["Tito"] = {
141450,
},
["Imp Demoniaco"] = {
141451,
},
["50% Riduzione Minaccia"] = {
141453,
},
["Path of the Last Emperor: Summon Climbing Rope Bunny"] = {
141460,
},
["Rocce Cadenti"] = {
141461,
141463,
163897,
163900,
295465,
295469,
295534,
302971,
},
["Saggezza dell'Imperatore"] = {
141464,
},
["Sangue della Stirpe della Morte"] = {
141466,
141469,
141500,
},
["Taglio da Carta"] = {
141467,
262875,
312816,
},
["Sabotaggio Esplosione"] = {
141468,
},
["Forbici Taglienti"] = {
141470,
141471,
},
["Lacrime di Neltharion"] = {
141483,
141505,
143303,
143304,
143305,
143306,
},
["Razzo da Mortaio"] = {
141486,
141487,
},
["Evocazione: Rabbia Ardente"] = {
141488,
},
["Polvere Accecante da Assassino"] = {
141495,
141498,
141515,
},
["Acqua nel Serbatoio"] = {
141496,
},
["Test Event Trigger"] = {
141497,
},
["Goccia d'Acqua"] = {
141499,
},
["Prova di Yu'lon"] = {
141501,
141518,
141519,
141520,
141521,
141522,
141523,
141524,
141525,
141526,
141527,
},
["Trasporto Oro"] = {
141503,
167588,
},
["Phase Placement Script YU'LON"] = {
141506,
},
["Evaporazione"] = {
141507,
147971,
437450,
450853,
461542,
464311,
464315,
464320,
1266473,
},
["Polvere Sfuggente da Assassino"] = {
141508,
141509,
141516,
},
["Regno del Fuoco"] = {
141510,
141511,
141512,
141513,
142017,
142348,
143603,
143604,
},
["Barile di Arance"] = {
141514,
},
["Phase Prevention Aura - Jade Temple"] = {
141529,
},
["Path of the Last Emperor: Rope Anchor Visual"] = {
141530,
},
["Phase 01 Detector"] = {
141535,
141676,
141761,
141822,
},
["Via dell'Ultimo Imperatore"] = {
141543,
},
["Phase 02 Detector"] = {
141549,
141678,
141765,
141824,
},
["Visuale Alleanza"] = {
141551,
162651,
178737,
178738,
},
["Horde Visual"] = {
141555,
162660,
178736,
178739,
},
["Meccanoarmatura: Alfa"] = {
141558,
},
["Razorbite Facing"] = {
141560,
},
["Force Player to Summon H2-0"] = {
141568,
},
["Phase 03 Detector"] = {
141569,
141684,
141768,
141826,
},
["Evocazione: Campione del Sole Dezco"] = {
141570,
},
["Phase 04 Detector"] = {
141572,
141687,
141773,
141828,
},
["Phase 05 Detector"] = {
141573,
141692,
141779,
141830,
},
["Phase 06 Detector"] = {
141574,
141697,
141781,
141833,
},
["Phase 07 Detector"] = {
141575,
141699,
141783,
141835,
},
["Phase 08 Detector"] = {
141576,
141701,
141786,
141837,
},
["Phase 09 Detector"] = {
141592,
141704,
141788,
141839,
},
["Phase 10 Detector"] = {
141594,
141707,
141792,
141841,
},
["Vittoria di Lei Shi"] = {
141597,
},
["Alpha Fade Out"] = {
141608,
168015,
},
["Odio Fuso"] = {
141612,
141614,
143400,
},
["Acqua Ionizzata"] = {
141613,
},
["Arma"] = {
141617,
141638,
165943,
165946,
171934,
419889,
419890,
419891,
419892,
420072,
420073,
420074,
420075,
423956,
423957,
423958,
423959,
423960,
},
["Esplosione Dardo di Gelo"] = {
141621,
},
["Replica Ardente"] = {
141624,
},
["Bruciatura di Torcia"] = {
141627,
419452,
},
["Beneficio Tempo di Recupero"] = {
141639,
141649,
},
["Raccolta Esplosivi"] = {
141640,
179701,
},
["Esplorazione Barricata Dranosh'ar"] = {
141642,
},
["Evocazione: Barile Esplosivo"] = {
141644,
159741,
159742,
159743,
159744,
159746,
},
["Per un Pelo!"] = {
141647,
},
["\"A Little Field Work\" - Completion Credit"] = {
141652,
},
["Arco Deteriorante"] = {
141653,
},
["Remove Scouting Dranosh'ar and Clean-Up"] = {
141654,
},
["Salto di Irathion"] = {
141655,
},
["Creazione Papavero"] = {
141657,
},
["Creazione Erbaseta"] = {
141658,
},
["Creazione Giglio della Neve"] = {
141659,
},
["Creazione Fungo del Folle"] = {
141660,
},
["Creazione Erba Sconsacrata"] = {
141661,
},
["Rabbia Primordiale"] = {
141663,
204276,
243818,
244812,
264667,
272678,
275200,
288267,
288269,
289520,
357650,
1242159,
},
["Sangue Scuro"] = {
141665,
142150,
},
["Prova di Xuen"] = {
141666,
141671,
141677,
141680,
141685,
141690,
141695,
141698,
141700,
141703,
141706,
},
["Cosmetic - Kneel+Work Breakable"] = {
141667,
},
["Cosmetic - Kneel + Skinning Breakable"] = {
141668,
},
["Phase Placement Script XUEN"] = {
141669,
},
["Immagine"] = {
141672,
231619,
},
["Blindfold Image"] = {
141673,
},
["Phase Prevention Aura - Tiger Temple"] = {
141675,
},
["Orb of Power (Create Area Trigger)"] = {
141682,
},
["Orb of Power (Creature Visual)"] = {
141683,
},
["Globo della Guarigione"] = {
141688,
},
["Orb of Healing (Creature Visual)"] = {
141689,
},
["Orb of Healing (Create Area Trigger)"] = {
141691,
},
["Presenza della Stirpe del Drago"] = {
141696,
141705,
142487,
},
["Summon Healing Orb A (DNT)"] = {
141702,
},
["Colla Attaccatutto"] = {
141708,
},
["Zolfo Fuso"] = {
141709,
141710,
141716,
141717,
},
["Evocazione: Incursore della Carovana"] = {
141714,
},
["Summon Healing Orb B (DNT)"] = {
141718,
},
["Summon Healing Orb C (DNT)"] = {
141719,
},
["Summon Healing Orb D (DNT)"] = {
141720,
},
["Summon Destruction Orb A (DNT)"] = {
141721,
},
["Summon Destruction Orb B (DNT)"] = {
141723,
},
["Summon Destruction Orb C (DNT)"] = {
141724,
},
["Summon Destruction Orb D (DNT)"] = {
141725,
},
["Rock di Zulu"] = {
141728,
141734,
},
["Launch Task: Scorpar Husks"] = {
141729,
},
["Launch Task: Wooly Clefthoof Pelts"] = {
141730,
},
["Launch Task: Thunderlord Insignias"] = {
141731,
},
["Launch Task: Warm Frostpear Bulbs"] = {
141732,
},
["Launch Task: Kill Gron"] = {
141733,
},
["Add Summon Visual"] = {
141735,
},
["Lorewalker Cho Summons"] = {
141738,
},
["Sfida Accettata"] = {
141743,
},
["Balsamo dei Linguavile"] = {
141746,
},
["Add Summon Visual Wrapper"] = {
141747,
},
["Zulu"] = {
141752,
},
["Evocazione: Vol'jin"] = {
141755,
284180,
284480,
285299,
},
["Prova di Niuzao"] = {
141756,
141758,
141764,
141766,
141772,
141777,
141780,
141782,
141784,
141787,
141791,
},
["Phase Placement Script NIUZAO"] = {
141757,
},
["Phase Prevention Aura - Ox Temple"] = {
141759,
},
["Aggancio Corda"] = {
141760,
141790,
141814,
141907,
141908,
},
["Path of the Last Emperor: Cancel Lead Climber"] = {
141762,
},
["Zaino"] = {
141763,
472705,
},
["Torcia dei Linguavile"] = {
141767,
141769,
},
["Scene: Battle of Razor Hill Prelude"] = {
141774,
},
["Scene: Battle of Razor Hill Prelude - Clean Up"] = {
141776,
},
["Freccia Ardente"] = {
141785,
},
["Gahz'rooki"] = {
141789,
},
["Assalto dei Linguavile"] = {
141794,
},
["Evocazione Eletto: Skeer"] = {
141795,
},
["Evocazione Eletto: Hisek"] = {
141796,
},
["Evocazione Eletto: Ka'roz"] = {
141797,
},
["Evocazione Eletto: Korven"] = {
141798,
},
["Evocazione Eletto: Kaz'tik"] = {
141799,
},
["Evocazione Eletto: Xaril"] = {
141800,
},
["Evocazione Eletto: Rik'kal"] = {
141801,
},
["Evocazione Eletto: Iyyokuk"] = {
141802,
},
["Evocazione Eletto: Kil'ruk"] = {
141803,
},
["Evocazione: Eletti"] = {
141804,
},
["Applicazione Benda"] = {
141805,
},
["Possesso Bomba"] = {
141806,
466496,
},
["Phase Prevention Aura - Crane Temple"] = {
141808,
},
["Prova di Chi-Ji"] = {
141813,
141821,
141823,
141825,
141827,
141829,
141831,
141834,
141836,
141838,
141840,
},
["Phase Placement Script CHI-JI"] = {
141815,
},
["Caravan Credit Cover"] = {
141816,
},
["Lancia Scagliata"] = {
141818,
261710,
},
["Lancio dei Lanciascura"] = {
141819,
},
["Trasporto di Qualcosa"] = {
141842,
},
["Infusione Armatura - Cintura"] = {
141843,
},
["Ferma, Carovana!"] = {
141848,
},
["Evocazione: Stocco"] = {
141849,
},
["Occhio Composito"] = {
141852,
148651,
},
["Gambe Forti"] = {
141853,
143963,
143964,
148608,
148650,
},
["Maestro dell'Ambra"] = {
141854,
142616,
148649,
},
["Mente Dominante"] = {
141855,
148648,
205367,
},
["Vasta Conoscenza dello Speziale"] = {
141856,
148656,
},
["Scienziato Pazzo"] = {
141857,
143277,
144829,
148654,
433079,
},
["Ingegnoso"] = {
141858,
148653,
},
["Angelo della Morte"] = {
141859,
148652,
},
["Infusione Armatura - Pettorale Corazzato"] = {
141861,
},
["Infusione Armatura - Stivali"] = {
141863,
},
["Infusione Armatura - Guanti"] = {
141864,
},
["Infusione Armatura - Elmo"] = {
141865,
},
["Infusione Armatura - Gambiere"] = {
141866,
},
["Infusione Armatura - Spallacci"] = {
141867,
},
["Clean Up Phase"] = {
141869,
142020,
},
["Test OG Visual Effect"] = {
141871,
},
["Richiamo Elementale"] = {
141872,
},
["Target in Combat (DNT)"] = {
141875,
},
["Attach Cannon Ball 1"] = {
141879,
},
["Attach Cannon Ball 2"] = {
141880,
},
["Attach Cannon Ball 3"] = {
141881,
},
["Scatto dei Linguavile"] = {
141882,
141883,
141884,
},
["Attach Battery 1"] = {
141887,
},
["Attach Battery 2"] = {
141888,
},
["Aggancio Pony Gonfiabile"] = {
141889,
},
["Kick Master Out"] = {
141890,
},
["Aggiunta Tuorlo d'Uovo"] = {
141891,
},
["Pony Gonfiabile"] = {
141898,
155142,
271676,
},
["Batteria"] = {
141904,
153016,
153026,
208248,
1217260,
1234440,
},
["Rigetto del Tuorlo"] = {
141912,
},
["Frantumazione Tellurica"] = {
141913,
141916,
149945,
149956,
149963,
150292,
150294,
150295,
150296,
150322,
150323,
150324,
150325,
150344,
},
["Tuorlo d'Uovo"] = {
141914,
},
["Path of the Last Emperor: Climbing Rope"] = {
141915,
},
["Riduttore Corporeo"] = {
141917,
},
["Cosmetic - Beam (Purple)"] = {
141922,
},
["Trigger to Nazgrim"] = {
141924,
},
["Trigger to Riko"] = {
141925,
},
["Trigger to Dark Shaman"] = {
141926,
},
["Basic Damage: Bronze"] = {
141927,
},
["Mal di Crescita"] = {
141928,
},
["Parola del Potere: Arrrr"] = {
141929,
141959,
},
["Rivelazione Colori"] = {
141930,
142458,
142459,
142460,
142461,
142462,
142463,
},
["Make Real Wrathion"] = {
141935,
},
["Evocazione: Trivella di Transizione"] = {
141936,
},
["Lancio Palla di Cannone"] = {
141937,
160095,
261821,
},
["Aggiunta: Skeer"] = {
141938,
},
["Aggiunta: Hisek"] = {
141939,
},
["Aggiunta: Ka'roz"] = {
141940,
},
["Aggiunta: Korven"] = {
141941,
},
["Aggiunta: Kaz'tik"] = {
141942,
},
["Aggiunta: Xaril"] = {
141943,
},
["Aggiunta: Rik'kal"] = {
141944,
},
["Aggiunta: Iyyokuk"] = {
141945,
},
["Aggiunta: Kil'ruk"] = {
141946,
},
["Modalità Spia: Passo nell'Ombra"] = {
141948,
141953,
},
["Lancio Batteria"] = {
141949,
1277802,
1278135,
1295003,
},
["Lancio Pony Gonfiabile"] = {
141951,
385282,
465173,
},
["ENORME ESPLOSIONE"] = {
141954,
},
["Save/Dismiss Target Pet"] = {
141955,
},
["Path of the Last Emperor: Cancel Helping Seer Hao"] = {
141957,
},
["Trigger Player Defeat"] = {
141958,
143035,
},
["Dadi Maledetti dei Pirati"] = {
141961,
142060,
},
["Clean up Adds"] = {
141963,
},
["Set Self On Fire"] = {
141964,
},
["Doppio Uno"] = {
141967,
275846,
275858,
275863,
},
["Dono del Pirata"] = {
141968,
},
["Tamburi Spirituali di Sen'jin"] = {
141970,
},
["Caravan Credit 01"] = {
142001,
},
["Scorta della Carovana"] = {
142003,
},
["Caravan Credit 02"] = {
142006,
},
["Caravan Credit 03"] = {
142007,
},
["Caravan Credit 04"] = {
142008,
},
["Caravan Credit 05"] = {
142009,
},
["Caravan Credit 06"] = {
142010,
},
["Caravan Credit 07"] = {
142011,
},
["Caravan Credit 08"] = {
142012,
},
["Caravan Credit 09"] = {
142013,
},
["Caravan Credit 10"] = {
142014,
},
["Trigger Player Victory"] = {
142019,
},
["Fluido Vivente"] = {
142028,
},
["Orrore Viscoso"] = {
142029,
},
["Fecciola"] = {
142030,
},
["Raffica di Bombe Incendiarie"] = {
142041,
142042,
142044,
},
["Evocazione: Vol'jin e Baine"] = {
142045,
142051,
},
["Richiamo Squadra di Genieri"] = {
142056,
142076,
},
["Maledizione del Mare Aperto"] = {
142059,
},
["Tiro di Dadi Maledetti"] = {
142061,
},
["Scala -10%"] = {
142062,
295567,
},
["Basic Damage: Silver"] = {
142063,
},
["Basic Damage: Gold"] = {
142064,
},
["Basic Damage: Endless"] = {
142065,
},
["Trigger Advice 01"] = {
142066,
},
["Trigger Advice 02"] = {
142067,
},
["Trigger Advice 03"] = {
142068,
},
["Trigger Advice 04"] = {
142069,
},
["Trigger Advice 05"] = {
142070,
},
["Trigger Advice 06"] = {
142071,
},
["Destriero di Hearthstone"] = {
142073,
},
["Trigger Start VO"] = {
142075,
},
["Trigger Wrathion Speech"] = {
142079,
142080,
142082,
142334,
143496,
143520,
143521,
143522,
},
["Braci Devastate"] = {
142091,
142092,
142093,
142094,
},
["Old God/Sha Empowered"] = {
142098,
},
["Richiamo Mugg"] = {
142099,
},
["Razorgrin Hop"] = {
142100,
},
["Dream Brew Highlight"] = {
142101,
},
["Schianto del Tuono Titanico"] = {
142108,
},
["Guardiano Maledetto"] = {
142109,
},
["Mugghio Distraente"] = {
142111,
},
["Prova Fallita"] = {
142112,
147497,
149660,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Buff Self"] = {
142115,
142408,
142409,
143679,
143680,
},
["5.3 Heroic Scenario Loot"] = {
142116,
},
["Ascia Rotante"] = {
142123,
142125,
142127,
162155,
162156,
162157,
180882,
180883,
219166,
219193,
266191,
266192,
1251801,
1251805,
},
["Award - Kor'kron Command Posts"] = {
142126,
},
["Path of the Last Emperor: Create Seer Hao Checkpoint"] = {
142128,
},
["Award - Operation: Darkspear Destruction"] = {
142131,
},
["Award - Kor'kron Supply Lines"] = {
142133,
},
["Ambasciatore dell'Alleanza"] = {
142134,
},
["Grandine di Lame"] = {
142135,
142136,
142137,
},
["Pioggia di Sassi"] = {
142139,
167295,
167300,
313768,
},
["Vita da Pirata"] = {
142140,
142143,
},
["Arrivo di Elaglo"] = {
142141,
},
["Sciame di Razzi"] = {
142142,
142144,
142146,
142147,
},
["Path of the Last Emperor: GT 2 to Rope Bunny"] = {
142145,
},
["Ululato dell'Orrore"] = {
142152,
},
["Cuore di Y'shaarj"] = {
142154,
},
["Heart Corruption Visual"] = {
142155,
},
["Apparizione Teletrasporto"] = {
142156,
},
["Kill Credit - Anchor A"] = {
142165,
},
["Kill Credit - Anchor B"] = {
142166,
},
["Kill Credit - Anchor C"] = {
142167,
},
["Kill Credit - Anchor D"] = {
142168,
},
["Kill Credit - Anchor E"] = {
142169,
},
["Passo nell'Ombra Sanguinante"] = {
142171,
},
["Bersaglio Cannone"] = {
142176,
},
["Fune da Tartascooter d'Acqua"] = {
142179,
142183,
},
["Battle of Sen'jin - Prep"] = {
142182,
},
["Spawn Orbs (Force Cast)"] = {
142184,
},
["Turtle Jetski Water Jet Visual"] = {
142185,
},
["Maintain Wrathion"] = {
142186,
142188,
142277,
142289,
},
["A Cavallo delle Tartarughe di Mare"] = {
142187,
},
["Esplosione Globulo d'Ambra"] = {
142191,
},
["Catena del Guardiano"] = {
142192,
142883,
},
["Path of the Last Emperor: Phase Aura"] = {
142197,
},
["Scalata con la Corda"] = {
142198,
},
["Bombe Velenose"] = {
142199,
142200,
142209,
},
["Forza Malevola"] = {
142202,
142203,
142840,
},
["Integratore Inferiore"] = {
142204,
},
["Summon Uncle Bob Intro Controller"] = {
142206,
},
["Despawn Wrathion"] = {
142207,
},
["Tossina Aviotrasportata"] = {
142208,
},
["Challenge Kill Credit"] = {
142213,
},
["Wrathion Become Questgiver"] = {
142215,
},
["\"Gathering Intelligence\" - Riko Tracking Flagged"] = {
142223,
},
["\"Gathering Intelligence\" - Zaela Tracking Flagged"] = {
142224,
},
["Caccia dello Squalo"] = {
142225,
},
["\"Gathering Intelligence\" - Nazgrim Tracking Flagged"] = {
142226,
},
["Path of the Last Emperor: Maintain Summon and Vehicle Aura"] = {
142231,
},
["Gallina Occultante"] = {
142233,
},
["Campione dei Combattenti"] = {
142234,
142239,
142240,
142241,
142242,
142243,
142244,
142245,
142246,
142247,
142248,
142249,
143625,
},
["Disable Spec Swap"] = {
142236,
},
["Evocazione: Squalo Balena"] = {
142237,
},
["Cura Illusoria"] = {
142238,
142336,
},
["Test Reputation Set"] = {
142250,
},
["Resurrezione Imperfetta"] = {
142255,
},
["Val'kyr Impura"] = {
142256,
1294046,
},
["Concentrazione Val'kyr Impura"] = {
142258,
},
["Evocazione: Maestro Gadrin"] = {
142259,
},
["Dragofalco Corazzato Rosso"] = {
142266,
},
["Robustezza delle Savane"] = {
142271,
},
["Rutto da Orobirra"] = {
142274,
142275,
},
["Summon Wrathion"] = {
142276,
142288,
},
["Gonfiore da Orobirra"] = {
142278,
},
["Orobirra"] = {
142279,
},
["Rapidità delle Savane"] = {
142280,
},
["Letalità dello Scorpione"] = {
142286,
},
["Debuff Self"] = {
142291,
},
["Sconfitto"] = {
142292,
179844,
217410,
397752,
397754,
403669,
407893,
414651,
1268879,
1268880,
},
["Shuriken Avvelenato"] = {
142295,
},
["Mugghiata"] = {
142297,
},
["Chiusura Porte"] = {
142300,
},
["Febbre Emorragica"] = {
142302,
},
["Taglio Infetto"] = {
142303,
418226,
},
["Cancel Fevered Blood"] = {
142304,
},
["Player Summon Wrathion (Xuen Completion)"] = {
142305,
},
["Terra Spaccata"] = {
142306,
142307,
142308,
142309,
142310,
142311,
142316,
142766,
142768,
161893,
164934,
164936,
164937,
164938,
166530,
166533,
166534,
166535,
169334,
169342,
169343,
172078,
188912,
196553,
204666,
218407,
218409,
218410,
218412,
407015,
407086,
407979,
407980,
407990,
422583,
1237858,
},
["Summon Wrathion (Xuen Completion)"] = {
142312,
},
["Manto della Gallina Occultante"] = {
142313,
},
["Sangue Corrosivo"] = {
142315,
143791,
143795,
144072,
145855,
235679,
235681,
374327,
454813,
454816,
464446,
1283687,
1283690,
},
["Demoni del Passato"] = {
142319,
142390,
},
["Rimbalzo d'Ascia"] = {
142324,
},
["Sparageyser degli Shandaren"] = {
142325,
},
["Furia Crepitante"] = {
142327,
1269215,
},
["Terreno Elettrificato"] = {
142329,
145547,
303324,
1297034,
},
["Summon Deathwing Image"] = {
142330,
142332,
142441,
142443,
},
["Maintain Deathwing Image"] = {
142331,
142442,
},
["Trigger Deathwing Speech"] = {
142333,
},
["Ping Wrathion"] = {
142335,
376354,
},
["Apertura Porte"] = {
142337,
300793,
},
["Totem del Dardo di Veleno"] = {
142339,
142341,
145549,
},
["Totem del Magma Instabile"] = {
142340,
142342,
142344,
142346,
},
["Barriera Caotica"] = {
142343,
},
["Utilizzo Altalena Basculante"] = {
142347,
},
["Occhi del Distruttore"] = {
142349,
},
["Tortos Geyser Win Spell"] = {
142350,
},
["Evocazione: Elementale Fuso"] = {
142352,
142353,
142354,
142355,
142495,
142496,
142497,
142498,
},
["Illusione Goblin"] = {
142364,
},
["Wrathion Party Member"] = {
142369,
},
["Controllo Jerry"] = {
142372,
},
["Uno"] = {
142373,
},
["Due"] = {
142374,
},
["Tre"] = {
142375,
},
["Quattro"] = {
142376,
},
["Cinque"] = {
142377,
},
["Sei"] = {
142378,
},
["Sette"] = {
142379,
},
["Otto"] = {
142380,
376873,
},
["Dardo Inquietante"] = {
142382,
},
["Tornado Oscuro"] = {
142383,
142384,
142385,
220246,
220247,
220256,
220259,
220263,
220268,
},
["Calcolo"] = {
142386,
142514,
142517,
},
["Arco Fuso"] = {
142387,
},
["Tiny Hitbox"] = {
142394,
},
["Self Stun"] = {
142395,
142433,
},
["5.3 Scenario - Heroic - Push Loot"] = {
142397,
},
["Tornado Stalker Area Trigger"] = {
142399,
},
["Calore Infuocato"] = {
142400,
},
["Player Summon Wrathion (Yu'lon Completion)"] = {
142402,
},
["Summon Wrathion (Yu'lon Completion)"] = {
142404,
},
["Assalti Ardenti"] = {
142406,
142407,
},
["Rete dei Lanciascura"] = {
142410,
},
["Kor'kron Thrall Fodder"] = {
142411,
},
["Pozza di Braci"] = {
142413,
},
["Calcolo Folle: Confine Ardente"] = {
142416,
},
["Calcolo Folle:"] = {
142417,
},
["Custom - Cosmetic Net Self"] = {
142418,
},
["Zen'tabra Defense"] = {
142419,
},
["Zen'tabra Comment"] = {
142420,
},
["Calcio Nascente"] = {
142422,
},
["Trigger Wrathion's Attack"] = {
142425,
},
["Zen'tabra Intro Aura"] = {
142428,
},
["Sgranocchiamento"] = {
142445,
142446,
252783,
320655,
330636,
389572,
393609,
460977,
471185,
1227061,
1295398,
},
["New Test Spell"] = {
142454,
},
["Fire Channelling w/ Portal"] = {
142455,
},
["Transform - Druid Cat Form - Troll"] = {
142456,
},
["Remove Scouting Dranosh'ar - Final"] = {
142457,
},
["Viscido"] = {
142465,
154241,
1302083,
1302100,
1302280,
},
["Clear Dice Debuff"] = {
142467,
},
["Incanta Arma - Acciaio Danzante Sanguinario"] = {
142468,
},
["Incanta Arma - Spirito della Conquista"] = {
142469,
},
["Totem della Risacca"] = {
142472,
142473,
},
["Door Explosion (Sound Only)"] = {
142474,
},
["Fixate Beam Cosmetic"] = {
142477,
180876,
180877,
180878,
},
["Dragofalco Corazzato Blu"] = {
142478,
},
["Carica Sanguinaria"] = {
142484,
162594,
323575,
328032,
334023,
334025,
385832,
385833,
385834,
397099,
},
["Player Summon Wrathion (Niuzao Completion)"] = {
142485,
},
["Summon Wrathion (Niuzao Completion)"] = {
142486,
},
["Esposto!"] = {
142489,
271250,
271316,
},
["Feromoni Incapsulati"] = {
142492,
142524,
142559,
145285,
145747,
145748,
},
["Colpo di Catena"] = {
142499,
142505,
142506,
164579,
272902,
272905,
},
["Teletrasporto in Mischia"] = {
142502,
142503,
},
["Calcolo Folle: Calamità Cacofonica"] = {
142504,
},
["Ritualista dell'Ombra Mogu"] = {
142508,
142510,
144893,
145245,
149285,
149290,
149303,
},
["Calcolatore"] = {
142513,
},
["Carovana Ambulante del Custode del Focolare"] = {
142515,
},
["Conteggio"] = {
142518,
148807,
1295127,
},
["Grandpa Grumplefloot Challenge Card"] = {
142519,
142520,
},
["Potenziamento Primario"] = {
142523,
},
["Statua di Pietra"] = {
142526,
250488,
250489,
250494,
},
["Iniezione Tossica"] = {
142528,
},
["Sequenza Diagnostica"] = {
142529,
},
["Acciaio Danzante Sanguinario"] = {
142530,
},
["Bloody Dancing Steel (DND)"] = {
142531,
},
["Tossina: Blu"] = {
142532,
},
["Tossina: Rossa"] = {
142533,
},
["Tossina: Gialla"] = {
142534,
},
["Spirito della Conquista"] = {
142535,
},
["Spirito della Conquista (Passivo)"] = {
142536,
},
["Fumo del Ricognitore"] = {
142537,
},
["Generazione Draghetto"] = {
142538,
},
["Sciame dei Mantid"] = {
142539,
145806,
},
["Force Cast - Scouting Dranosh'ar"] = {
142543,
},
["Tornado di Thrall"] = {
142545,
},
["Speziale: Conoscenza"] = {
142546,
},
["Tossina: Arancione"] = {
142547,
},
["Tossina: Viola"] = {
142548,
},
["Tossina: Verde"] = {
142549,
},
["Purificazione dello Speziale: Blu"] = {
142553,
},
["Purificazione dello Speziale: Rossa"] = {
142554,
},
["Purificazione dello Speziale: Gialla"] = {
142555,
},
["Veleno: Blu"] = {
142556,
},
["Veleno: Rosso"] = {
142557,
},
["Veleno: Giallo"] = {
142558,
},
["Rivestimento d'Ambra"] = {
142564,
142566,
142618,
142619,
312243,
},
["Rigenerazione d'Ambra"] = {
142576,
144119,
297558,
297569,
307338,
307339,
},
["Circolo Divino"] = {
142581,
142583,
142585,
142586,
142593,
142602,
142603,
142605,
142606,
142607,
142609,
142610,
142611,
142612,
142614,
},
["Transform Visual"] = {
142592,
177819,
282352,
298529,
},
["Forgemaster Spawn Cosmetic"] = {
142594,
},
["Speziale: Intruglio Instabile"] = {
142598,
},
["Despawn Clone"] = {
142601,
245827,
},
["Spider Spawn"] = {
142604,
},
["Player Summon Wrathion (Chi-ji Completion)"] = {
142615,
},
["Summon Wrathion (Chi-ji Completion)"] = {
142620,
},
["Complete Heal"] = {
142621,
},
["Frantumazione del Crociato"] = {
142624,
},
["Bolla di Birra Maledetta"] = {
142626,
},
["Tempesta di Follia"] = {
142627,
142628,
142629,
142639,
},
["Fendente del Macellaio"] = {
142634,
},
["Potenziato da Y'shaarj"] = {
142635,
},
["Mushan Massiccio dei Combattenti"] = {
142641,
},
["Cucciolo di Dragofalco Fenice Passivo"] = {
142642,
},
["Soffio del Dragofalco Fenice"] = {
142643,
},
["Infiammazione del Sangue"] = {
142646,
},
["Terra Turbinante"] = {
142647,
142648,
453406,
},
["Teleport Target to Self"] = {
142653,
267414,
267415,
319517,
},
["Ondina Corrotta Passiva"] = {
142656,
},
["Abissale dello Spaziofatuo Passivo"] = {
142658,
},
["Fecciola Passiva"] = {
142660,
},
["Guscio Robusto"] = {
142667,
},
["Evocazione: Germoglio Bellicoso"] = {
142670,
},
["Evocazione: Spirito Ribelle"] = {
142674,
},
["Invocatore del Vuoto Minore Passivo"] = {
142675,
},
["Gear Icon (Player Name)"] = {
142677,
},
["Coilfang Stalker Passive"] = {
142680,
},
["Player Summon Tiger"] = {
142682,
},
["Evocazione: Tigre"] = {
142683,
},
["Player Summon Jade Serpent"] = {
142684,
},
["Launch Quest: War is Coming"] = {
142688,
},
["Spillatura Barile"] = {
142690,
},
["Trasformazione in Kil'rek"] = {
142697,
},
["Burattinaio"] = {
142701,
377387,
},
["Controllo Kunchong"] = {
142702,
144305,
},
["Custode del Serraglio Passivo"] = {
142703,
142704,
},
["Camuffamento Verde"] = {
142709,
},
["Tito Cosmetic Aura"] = {
142710,
},
["Player Summon Black Ox"] = {
142711,
},
["Player Summon Red Crane"] = {
142713,
},
["Erbaluce"] = {
142714,
},
["Shimmerweed (Create Area Trigger)"] = {
142715,
},
["Shimmerweed (Creature Visual)"] = {
142718,
},
["Gancio da Carico"] = {
142721,
146489,
146491,
146500,
},
["Sistemi di Difesa Instabili"] = {
142722,
144256,
144273,
144281,
144921,
145685,
145687,
145688,
145838,
146529,
147672,
147673,
148505,
149117,
},
["Camuffamento Blu"] = {
142724,
},
["Catalizzatore: Blu"] = {
142725,
},
["Catalizzatore: Rosso"] = {
142726,
},
["Catalizzatore: Giallo"] = {
142727,
},
["Catalizzatore: Arancione"] = {
142728,
},
["Catalizzatore: Viola"] = {
142729,
},
["Catalizzatore: Verde"] = {
142730,
},
["Catalizzatore: Bianco"] = {
142731,
},
["Camuffamento Giallo"] = {
142732,
},
["Camuffamento Rosso"] = {
142733,
},
["Reazione Catalizzatore: Blu"] = {
142735,
},
["Reazione Catalizzatore: Rossa"] = {
142736,
},
["Reazione Catalizzatore: Gialla"] = {
142737,
},
["Reazione Catalizzatore: Arancione"] = {
142738,
},
["Reazione Catalizzatore: Viola"] = {
142739,
},
["Reazione Catalizzatore: Verde"] = {
142740,
},
["Reazione Catalizzatore: Bianca"] = {
142741,
},
["Tornado Visual"] = {
142742,
},
["Wrathion Cloak Creation State"] = {
142743,
},
["Lancio di Tito"] = {
142744,
},
["Ping Xuen"] = {
142746,
},
["Ping Yu'lon"] = {
142747,
},
["Ping Niuzao"] = {
142748,
},
["Martello da Incudine dei Pandaren"] = {
142749,
},
["Ping Chi-ji"] = {
142750,
},
["Test Spell - For Russell"] = {
142751,
},
["Impatto Celestiale"] = {
142755,
},
["Meccanoarmatura: Beta"] = {
142756,
},
["Periodic Shrink"] = {
142758,
},
["Rabbia Furente"] = {
142760,
},
["Tito Annoying Yipping Passive"] = {
142762,
},
["Wrathion Celestial Spheres"] = {
142763,
},
["Demolizione Armatura"] = {
142764,
},
["Cloak Complete"] = {
142767,
},
["Raggio di Stasi"] = {
142769,
142776,
356031,
},
["Carica Frantumante"] = {
142773,
142774,
159518,
159519,
159520,
159551,
285277,
285301,
1234888,
1234889,
1234890,
1234917,
1234924,
},
["Nova"] = {
142775,
149277,
206794,
242396,
1232136,
1232145,
1272755,
},
["Meccanoarmatura: Gamma"] = {
142777,
},
["Meccanoarmatura: Delta"] = {
142778,
},
["Meccanoarmatura: Epsilon"] = {
142779,
},
["Meccanoarmatura: Omega"] = {
142780,
},
["Gnam Gnam Gnam Gnam Gnam Gnam Gnam"] = {
142788,
},
["Più Impegno, Più Velocità, Più Forza"] = {
142795,
},
["Path of the Last Emperor: Ask Seer Hao for Rope"] = {
142796,
},
["Vapori Nocivi"] = {
142797,
},
["Anello Esplosivo"] = {
142798,
142799,
142800,
142801,
142802,
142803,
144191,
144192,
144193,
144194,
144195,
},
["Grossa Beccata"] = {
142804,
},
["Path of the Last Emperor: Rope Anchor Boss Emote"] = {
142805,
},
["Aura Carovana"] = {
142806,
},
["Protezione dei Titani"] = {
142807,
},
["Confine Ardente"] = {
142808,
142809,
142811,
},
["Nebbia Innaturale"] = {
142812,
142813,
142945,
148095,
148110,
272539,
277105,
},
["Soffio di Y'shaarj"] = {
142816,
142842,
},
["kramer state kit beam test"] = {
142817,
},
["Schegge di Gelo"] = {
142825,
159032,
178520,
},
["Ghost Cow State"] = {
142827,
},
["Uccisore Illusorio"] = {
142828,
},
["Mistico Illusorio"] = {
142833,
},
["Caccianoci Illusorio"] = {
142834,
},
["Tessitore d'Ambra Illusorio"] = {
142835,
},
["Guardiano Illusorio"] = {
142836,
},
["Sha Illusorio"] = {
142837,
},
["Banshee Illusoria"] = {
142838,
},
["Lanciabanane Illusorio"] = {
142839,
},
["Objective Fail Dummy"] = {
142841,
},
["Scenario: Cuore Oscuro di Pandaria (Eroica)"] = {
142843,
},
["Corruzione di Y'shaarj"] = {
142848,
},
["Path of the Last Emperor: Zephyr Boss Emote"] = {
142860,
},
["Miasma Antico"] = {
142861,
142906,
143018,
143042,
143047,
143983,
149440,
149443,
},
["Barriera Antica"] = {
142862,
142864,
455293,
},
["Barriera Antica Debole"] = {
142863,
},
["Barriera Antica Forte"] = {
142865,
},
["Cosmetic - EmoteWork"] = {
142868,
},
["Territorio Conteso"] = {
142869,
},
["Give Malkorok Energy"] = {
142871,
},
["Ghost Pirate Cosmetic"] = {
142873,
},
["Brawler's Guild Unit Frame"] = {
142875,
},
["Cosmetic - Flies (All Over the Place)"] = {
142876,
},
["Intruglio Instabile"] = {
142877,
142897,
},
["Drago Fatato Incantato"] = {
142878,
},
["Antico Fiorente"] = {
142880,
},
["Fire Trap (Create Area Trigger)"] = {
142881,
},
["Distruggi Armatura"] = {
142882,
},
["Blossoming Ancient Visual Chooser"] = {
142899,
},
["5.3 Scenario - Heroic - Push Loot (Guaranteed Loot)"] = {
142901,
},
["Blossoming Ancient Passive"] = {
142903,
},
["Blossoming Ancient Passive Effect"] = {
142904,
},
["Palo di Ferro per Cavalli"] = {
142905,
},
["Utilizzo Palo di Ferro per Cavalli"] = {
142908,
},
["Evocazione: Cavallo da Guerra Ferreo"] = {
142909,
},
["Destriero Spettrale di Ferro"] = {
142910,
},
["Throw Gold (Visual)"] = {
142911,
},
["Energia Dispersa"] = {
142913,
142928,
},
["Cosmetic - Sleep Zzz Breakable 3x"] = {
142914,
},
["Stendardo da Battaglia dei Lanciascura"] = {
142915,
142916,
},
["Flauto di Xan'tish"] = {
142917,
},
["Lame a Rasoio"] = {
142918,
142922,
142930,
},
["Tubo della Pioggia"] = {
142920,
},
["Ossessione di Ty'thar"] = {
142921,
},
["Kil'ruk il Razziatore del Vento"] = {
142926,
},
["Colpi Pestacarne"] = {
142927,
142929,
},
["Vene Esposte"] = {
142931,
},
["Xaril la Mente Velenosa"] = {
142932,
},
["Posizionamento Cassa di Rifornimenti"] = {
142933,
},
["Catalizzatore Ritardato: Blu"] = {
142935,
},
["Catalizzatore Ritardato: Rosso"] = {
142936,
},
["Catalizzatore Ritardato: Giallo"] = {
142937,
},
["Catalizzatore Ritardato: Arancione"] = {
142938,
},
["Catalizzatore Ritardato: Viola"] = {
142939,
},
["Catalizzatore Ritardato: Verde"] = {
142940,
},
["Ritorno alla Pietra"] = {
142944,
144872,
144873,
145483,
145489,
145499,
145514,
145537,
148508,
148509,
148511,
333145,
},
["Ricostruzione Cremisi"] = {
142947,
145270,
145271,
},
["Gambiere della Nuvola Bianca"] = {
142951,
},
["Gambiere di Foglie di Menta"] = {
142952,
},
["Pantaloni del Predatore Krasari"] = {
142953,
},
["Schinieri di Trillio Benedetto"] = {
142954,
},
["Gambiere del Cielo Notturno"] = {
142955,
},
["Pantaloni di Gigli della Neve"] = {
142956,
},
["Gambali Corazzati dell'Inseguitrice della Gola"] = {
142957,
},
["Gambali Foderati di Trillio del Protettore"] = {
142958,
},
["Gambali Corazzati di Trillio del Giustiziere"] = {
142959,
},
["Cintura della Nuvola Bianca"] = {
142960,
},
["Cintura di Foglie di Menta"] = {
142961,
},
["Cintura del Predatore Krasari"] = {
142962,
},
["Cintura di Trillio Bendetto"] = {
142963,
},
["Cintura del Cielo Notturno"] = {
142964,
},
["Cintura di Gigli della Neve"] = {
142965,
},
["Cintura dell'Inseguitrice della Gola"] = {
142966,
},
["Cintura Foderata di Trillio del Protettore"] = {
142967,
},
["Cintura Corazzata di Trillio del Giustiziere"] = {
142968,
},
["Pelle Magnifica Indurita"] = {
142976,
},
["Energia Implodente"] = {
142980,
142986,
142987,
142988,
144069,
},
["Custom Error"] = {
142981,
},
["Wolf Pack Guardian Clean-Up"] = {
142982,
},
["Pronto a Esplodere"] = {
142997,
145987,
145993,
145996,
146365,
147404,
148054,
148055,
148056,
468549,
},
["Overcharged Crawler Mine Spawn Jump"] = {
143001,
},
["Detonazione!"] = {
143002,
144026,
149146,
281510,
},
["Challenge Accepted Skip"] = {
143003,
},
["Calcio della Corruzione"] = {
143007,
143009,
143010,
},
["Trigger Wrathion Speech Skip"] = {
143008,
143012,
},
["Tessuto Celestiale"] = {
143011,
},
["Birra Corrotta"] = {
143019,
143021,
143023,
145605,
145608,
145609,
145610,
145611,
145612,
145615,
145617,
},
["Meraviglia Infantile"] = {
143034,
144355,
},
["Challenge in Progress (Xuen)"] = {
143036,
},
["Challenge in Progress (Yu'lon)"] = {
143037,
},
["Challenge in Progress (Chi-Ji)"] = {
143038,
},
["Challenge in Progress (Niuzao)"] = {
143039,
},
["Resurrection"] = {
143041,
},
["Can Skip (Xuen)"] = {
143043,
},
["Can Skip (Yu'lon)"] = {
143044,
},
["Can Skip (Chi-Ji)"] = {
143045,
},
["Can Skip (Niuzao)"] = {
143046,
},
["Strip Auras"] = {
143049,
},
["Jeremy's Test Visual"] = {
143052,
},
["Cappa dell'Atrocità Artigianale del Gladiatore Malevolo"] = {
143053,
},
["Cappa dell'Abilità Artigianale del Gladiatore Malevolo"] = {
143054,
},
["Fascione dell'Atrocità Artigianale del Gladiatore Malevolo"] = {
143055,
},
["Fascione dell'Accuratezza Artigianale del Gladiatore Malevolo"] = {
143056,
},
["Fascione della Meditazione Artigianale del Gladiatore Malevolo"] = {
143057,
},
["Stivaletti dell'Atrocità Artigianali del Gladiatore Malevolo"] = {
143058,
},
["Stivaletti dell'Alacrità Artigianali del Gladiatore Malevolo"] = {
143059,
},
["Stivaletti della Meditazione Artigianali del Gladiatore Malevolo"] = {
143060,
},
["Polsiere dell'Accuratezza Artigianali del Gladiatore Malevolo"] = {
143061,
},
["Polsiere dell'Abilità Artigianali del Gladiatore Malevolo"] = {
143062,
},
["Polsiere della Meditazione Artigianali del Gladiatore Malevolo"] = {
143063,
},
["Drappo dell'Atrocità Artigianale del Gladiatore Malevolo"] = {
143064,
},
["Drappo dell'Abilità Artigianale del Gladiatore Malevolo"] = {
143065,
},
["Drappo della Meditazione Artigianale del Gladiatore Malevolo"] = {
143066,
},
["Guardamani Foderati di Seta Artigianali del Gladiatore Malevolo"] = {
143067,
},
["Copricapo di Seta Artigianale del Gladiatore Malevolo"] = {
143068,
},
["Calzoni di Seta Artigianali del Gladiatore Malevolo"] = {
143069,
},
["Tonaca di Seta Artigianale del Gladiatore Malevolo"] = {
143070,
},
["Amitto di Seta Artigianale del Gladiatore Malevolo"] = {
143071,
},
["Guanti di Telaluna Artigianali del Gladiatore Malevolo"] = {
143072,
},
["Elmo di Telaluna Artigianale del Gladiatore Malevolo"] = {
143073,
},
["Gambiere di Telaluna Artigianali del Gladiatore Malevolo"] = {
143074,
},
["Tonaca di Telaluna Artigianale del Gladiatore Malevolo"] = {
143075,
},
["Coprispalle di Telaluna Artigianali del Gladiatore Malevolo"] = {
143076,
},
["Guanti di Raso Artigianali del Gladiatore Malevolo"] = {
143077,
},
["Cappuccio di Raso Artigianale del Gladiatore Malevolo"] = {
143078,
},
["Gambiere di Raso Artigianali del Gladiatore Malevolo"] = {
143079,
},
["Tonaca di Raso Artigianale del Gladiatore Malevolo"] = {
143080,
},
["Coprispalle di Raso Artigianali del Gladiatore Malevolo"] = {
143081,
},
["Mantello dell'Alacrità Artigianale del Gladiatore Malevolo"] = {
143082,
},
["Mantello dell'Abilità Artigianale del Gladiatore Malevolo"] = {
143083,
},
["Guardamani Foderati di Viltela Artigianali del Gladiatore Malevolo"] = {
143084,
},
["Copricapo di Viltela Artigianale del Gladiatore Malevolo"] = {
143085,
},
["Calzoni di Viltela Artigianali del Gladiatore Malevolo"] = {
143086,
},
["Tunica di Viltela Artigianale del Gladiatore Malevolo"] = {
143087,
},
["Amitto di Viltela Artigianale del Gladiatore Malevolo"] = {
143088,
},
["Guanti di Pelle di Drago Artigianali del Gladiatore Malevolo"] = {
143089,
},
["Elmo di Pelle di Drago Artigianale del Gladiatore Malevolo"] = {
143090,
},
["Gambali Foderati di Pelle di Drago Artigianali del Gladiatore Malevolo"] = {
143091,
},
["Vesti di Pelle di Drago Artigianali del Gladiatore Malevolo"] = {
143092,
},
["Guardaspalle di Pelle di Drago Artigianali del Gladiatore Malevolo"] = {
143093,
},
["Cintura della Meditazione Artigianale del Gladiatore Malevolo"] = {
143094,
},
["Calzari Foderati della Meditazione Artigianali del Gladiatore Malevolo"] = {
143095,
143144,
},
["Manette della Meditazione Artigianali del Gladiatore Malevolo"] = {
143096,
},
["Guanti di Pelle di Kodo Artigianali del Gladiatore Malevolo"] = {
143097,
},
["Elmo di Pelle di Kodo Artigianale del Gladiatore Malevolo"] = {
143098,
},
["Gambali Foderati di Pelle di Kodo Artigianali del Gladiatore Malevolo"] = {
143099,
},
["Vesti di Pelle di Kodo Artigianali del Gladiatore Malevolo"] = {
143100,
},
["Guardaspalle di Pelle di Kodo Artigianali del Gladiatore Malevolo"] = {
143101,
},
["Cintura dell'Atrocità Artigianale del Gladiatore Malevolo"] = {
143102,
},
["Calzari Foderati dell'Alacrità Artigianali del Gladiatore Malevolo"] = {
143103,
143143,
},
["Manette dell'Abilità Artigianali del Gladiatore Malevolo"] = {
143104,
},
["Guanti di Dragonpelle Artigianali del Gladiatore Malevolo"] = {
143105,
},
["Elmo di Dragonpelle Artigianale del Gladiatore Malevolo"] = {
143106,
},
["Gambali Foderati di Dragonpelle Artigianali del Gladiatore Malevolo"] = {
143107,
},
["Vesti di Dragonpelle Artigianali del Gladiatore Malevolo"] = {
143108,
},
["Guardaspalle di Dragonpelle Artigianali del Gladiatore Malevolo"] = {
143109,
},
["Fusciacca dell'Atrocità Artigianale del Gladiatore Malevolo"] = {
143110,
},
["Stivali dell'Alacrità Artigianali del Gladiatore Malevolo"] = {
143111,
},
["Fasciature dell'Accuratezza Artigianali del Gladiatore Malevolo"] = {
143112,
},
["Guanti di Cuoioferro Artigianali del Gladiatore Malevolo"] = {
143113,
},
["Elmo di Cuoioferro Artigianale del Gladiatore Malevolo"] = {
143114,
},
["Gambali Foderati di Cuoioferro Artigianali del Gladiatore Malevolo"] = {
143115,
},
["Guardaspalle di Cuoioferro Artigianali del Gladiatore Malevolo"] = {
143116,
},
["Giubba di Cuoioferro Artigianale del Gladiatore Malevolo"] = {
143117,
},
["Guanti di Cuoiorame Artigianali del Gladiatore Malevolo"] = {
143118,
},
["Elmo di Cuoiorame Artigianale del Gladiatore Malevolo"] = {
143119,
},
["Gambali Foderati di Cuoiorame Artigianali del Gladiatore Malevolo"] = {
143120,
},
["Guardaspalle di Cuoiorame Artigianali del Gladiatore Malevolo"] = {
143121,
},
["Giubba di Cuoiorame Artigianale del Gladiatore Malevolo"] = {
143122,
},
["Fusciacca dell'Accuratezza Artigianale del Gladiatore Malevolo"] = {
143123,
},
["Stivali dell'Atrocità Artigianali del Gladiatore Malevolo"] = {
143124,
},
["Fasciature dell'Alacrità Artigianali del Gladiatore Malevolo"] = {
143125,
},
["Giubba di Cuoio Artigianale del Gladiatore Malevolo"] = {
143126,
},
["Guanti di Cuoio Artigianali del Gladiatore Malevolo"] = {
143127,
},
["Elmo di Cuoio Artigianale del Gladiatore Malevolo"] = {
143128,
},
["Gambali Foderati di Cuoio Artigianali del Gladiatore Malevolo"] = {
143129,
},
["Guardaspalle di Cuoio Artigianali del Gladiatore Malevolo"] = {
143130,
},
["Cinta dell'Atrocità Artigianale del Gladiatore Malevolo"] = {
143131,
},
["Cinta dell'Accuratezza Artigianale del Gladiatore Malevolo"] = {
143132,
},
["Calzari dell'Atrocità Artigianali del Gladiatore Malevolo"] = {
143133,
},
["Calzari dell'Alacrità Artigianali del Gladiatore Malevolo"] = {
143134,
},
["Polsiere Foderate dell'Alacrità Artigianali del Gladiatore Malevolo"] = {
143135,
},
["Polsiere Foderate dell'Accuratezza Artigianali del Gladiatore Malevolo"] = {
143136,
},
["Armatura Inanellata Artigianale del Gladiatore Malevolo"] = {
143137,
},
["Guanti Lunghi Inanellati Artigianali del Gladiatore Malevolo"] = {
143138,
},
["Elmo Inanellato Artigianale del Gladiatore Malevolo"] = {
143139,
},
["Gambiere Inanellate Artigianali del Gladiatore Malevolo"] = {
143140,
},
["Guardaspalle Inanellati Artigianali del Gladiatore Malevolo"] = {
143141,
},
["Cintura Foderata della Meditazione Artigianale del Gladiatore Malevolo"] = {
143142,
},
["Antibracci dell'Abilità Artigianali del Gladiatore Malevolo"] = {
143145,
},
["Antibracci della Meditazione Artigianali del Gladiatore Malevolo"] = {
143146,
},
["Armatura di Maglia Rinforzata Artigianale del Gladiatore Malevolo"] = {
143147,
},
["Guanti Lunghi di Maglia Rinforzata Artigianali del Gladiatore Malevolo"] = {
143148,
},
["Elmo di Maglia Rinforzata Artigianale del Gladiatore Malevolo"] = {
143149,
},
["Gambiere di Maglia Rinforzata Artigianali del Gladiatore Malevolo"] = {
143150,
},
["Guardaspalle di Maglia Rinforzata Artigianali del Gladiatore Malevolo"] = {
143151,
},
["Armatura Allacciata Artigianale del Gladiatore Malevolo"] = {
143152,
},
["Guanti Lunghi Allacciati Artigianali del Gladiatore Malevolo"] = {
143153,
},
["Elmo Allacciato Artigianale del Gladiatore Malevolo"] = {
143154,
},
["Gambiere Allacciate Artigianali del Gladiatore Malevolo"] = {
143155,
},
["Guardaspalle Allacciati Artigianali del Gladiatore Malevolo"] = {
143156,
},
["Cintura Foderata dell'Atrocità Artigianale del Gladiatore Malevolo"] = {
143157,
},
["Armatura di Maglia Artigianale del Gladiatore Malevolo"] = {
143158,
},
["Guanti Lunghi di Maglia Artigianali del Gladiatore Malevolo"] = {
143159,
},
["Elmo di Maglia Artigianale del Gladiatore Malevolo"] = {
143160,
},
["Gambiere di Maglia Artigianali del Gladiatore Malevolo"] = {
143161,
},
["Guardaspalle di Maglia Artigianali del Gladiatore Malevolo"] = {
143162,
},
["Corazza a Piastre Oscure Artigianale del Gladiatore Malevolo"] = {
143163,
},
["Guanti Lunghi a Piastre Oscure Artigianali del Gladiatore Malevolo"] = {
143164,
},
["Elmo a Piastre Oscure Artigianale del Gladiatore Malevolo"] = {
143165,
},
["Gambali Foderati a Piastre Oscure Artigianali del Gladiatore Malevolo"] = {
143166,
},
["Spallacci a Piastre Oscure Artigianali del Gladiatore Malevolo"] = {
143167,
},
["Corazza di Scaglie Artigianale del Gladiatore Malevolo"] = {
143168,
},
["Guanti Lunghi di Scaglie Artigianali del Gladiatore Malevolo"] = {
143169,
},
["Elmo di Scaglie Artigianale del Gladiatore Malevolo"] = {
143170,
},
["Gambali Foderati di Scaglie Artigianali del Gladiatore Malevolo"] = {
143171,
},
["Spallacci di Scaglie Artigianali del Gladiatore Malevolo"] = {
143172,
},
["Fibbia dell'Atrocità Artigianale del Gladiatore Malevolo"] = {
143173,
},
["Fibbia della Meditazione Artigianale del Gladiatore Malevolo"] = {
143174,
},
["Schinieri dell'Alacrità Artigianali del Gladiatore Malevolo"] = {
143175,
},
["Schinieri della Meditazione Artigianali del Gladiatore Malevolo"] = {
143176,
},
["Bracciali dell'Abilità Artigianali del Gladiatore Malevolo"] = {
143177,
},
["Bracciali della Meditazione Artigianali del Gladiatore Malevolo"] = {
143178,
},
["Corazza Foderata Adornata Artigianale del Gladiatore Malevolo"] = {
143179,
},
["Guanti Adornati Artigianali del Gladiatore Malevolo"] = {
143180,
},
["Copritesta Adornato Artigianale del Gladiatore Malevolo"] = {
143181,
},
["Gambali Corazzati Adornati Artigianali del Gladiatore Malevolo"] = {
143182,
},
["Guardaspalle Adornati Artigianali del Gladiatore Malevolo"] = {
143183,
},
["Cinturone dell'Accuratezza Artigianale del Gladiatore Malevolo"] = {
143184,
},
["Cinturone dell'Abilità Artigianale del Gladiatore Malevolo"] = {
143185,
},
["Stivali da Guerra dell'Atrocità Artigianali del Gladiatore Malevolo"] = {
143186,
},
["Stivali da Guerra dell'Alacrità Artigianali del Gladiatore Malevolo"] = {
143187,
},
["Parabraccia Corazzati dell'Efficienza Artigianali del Gladiatore Malevolo"] = {
143188,
},
["Parabraccia Corazzati dell'Alacrità Artigianali del Gladiatore Malevolo"] = {
143189,
},
["Corazza a Piastre Artigianale del Gladiatore Malevolo"] = {
143190,
},
["Guanti Lunghi a Piastre Artigianali del Gladiatore Malevolo"] = {
143191,
},
["Elmo a Piastre Artigianale del Gladiatore Malevolo"] = {
143192,
},
["Gambali Foderati a Piastre Artigianali del Gladiatore Malevolo"] = {
143193,
},
["Spallacci a Piastre Artigianali del Gladiatore Malevolo"] = {
143194,
},
["Barriera Artigianale del Gladiatore Malevolo"] = {
143195,
},
["Mastio Artigianale del Gladiatore Malevolo"] = {
143196,
},
["Scudo Muraglia Artigianale del Gladiatore Malevolo"] = {
143197,
},
["Espulsione Miasma"] = {
143199,
},
["Resurrect Summon"] = {
143211,
143212,
},
["Spirito Sollevato"] = {
143221,
333723,
},
["Summon Melody"] = {
143223,
},
["Terrie's Awesome 8 Yard Debug Spell"] = {
143244,
},
["Ali Viola dei Mantid"] = {
143246,
},
["Ali Gialle dei Mantid"] = {
143247,
},
["Evocazione: Lupo Alfa Guardiano"] = {
143248,
143249,
143250,
},
["Lingotto di Trillio Bilanciato"] = {
143255,
},
["Redini Ferree"] = {
143256,
},
["Trasformazione Cavalcatura Cavallo da Guerra Ferreo"] = {
143257,
},
["Battle Ring Trainee Defeated Credit"] = {
143259,
},
["Miniera di Fioreterno"] = {
143260,
},
["Summon Deactivated Laser Turret"] = {
143263,
},
["Carico Lama Rotante"] = {
143264,
171968,
},
["Cracked Earth Visual"] = {
143271,
},
["Boss Visual - Size"] = {
143272,
},
["Dissezione dei Nemici"] = {
143273,
},
["Dissezione"] = {
143274,
194488,
319957,
334002,
},
["Dissecato"] = {
143275,
},
["Alterazione Genetica"] = {
143278,
143279,
320248,
},
["Sha Colante"] = {
143281,
143286,
},
["Spruzzo Sha"] = {
143297,
143298,
},
["Ping Wrathion CLOAK ACCEPT"] = {
143299,
},
["Ping Wrathions SCRIPT EFFECT"] = {
143302,
},
["Trasformazione Inseguitore Invisibile"] = {
143315,
},
["Achievement - Fight Anger with Anger"] = {
143316,
},
["Fuoco Infernale Abissale"] = {
143325,
},
["Cammino Acquatico del Gerride"] = {
143333,
213710,
},
["Direhorn Passive"] = {
143334,
},
["Direhorn Passive Effect"] = {
143335,
},
["Iniezione"] = {
143339,
143340,
143383,
},
["Rigenerazione Potenza"] = {
143345,
143409,
},
["Mutazioni Genetiche"] = {
143355,
},
["Impulso Magnetico"] = {
143357,
143359,
143360,
143945,
143947,
147379,
147380,
147458,
147459,
285871,
285873,
285882,
},
["Ping Kadrak"] = {
143361,
},
["Player Summon Manticore"] = {
143363,
},
["Evocazione: Manticore"] = {
143364,
},
["Loto Dorato"] = {
143366,
143705,
},
["Finta morte"] = {
143370,
},
["Mutazione Genetica"] = {
143372,
143373,
},
["Presa Stretta"] = {
143375,
206970,
374776,
},
["Scheggia di Vetro"] = {
143380,
},
["Bagliore Inquietante"] = {
143382,
},
["Armatura Reattiva"] = {
143387,
},
["Y'Shaarj Heart Damage Area Trigger"] = {
143388,
},
["Defensive Matrix (Cosmetic Visual)"] = {
143389,
},
["Event Cleanup on Quest Abandon"] = {
143393,
},
["Item - Warlock PvP Set 4P Bonus"] = {
143395,
},
["Wrathion Ping for Ra-Den"] = {
143397,
},
["Abandon Plunder Quest"] = {
143398,
},
["Plunder Quest Tracker"] = {
143399,
},
["Folgore Letale"] = {
143401,
},
["Accelerated Archaeology Credit"] = {
143408,
},
["Dummy Spacer Aura - 0.5 Second, Always Allow"] = {
143416,
},
["Stendardo dei Lupi Bianchi Fantasma"] = {
143419,
},
["Tempesta di Ferro"] = {
143420,
143421,
145565,
145566,
182712,
182722,
},
["Bruciatura dello Sha"] = {
143423,
143424,
},
["Spiedo Rovente"] = {
143429,
},
["Traslazione Instabile"] = {
143433,
143471,
243245,
385081,
385082,
395730,
},
["Parola d'Ombra: Flagello"] = {
143434,
143438,
143443,
143446,
143879,
},
["Esplosione Corrosiva"] = {
143436,
143437,
143447,
},
["Laser"] = {
143444,
},
["Preparazione Cavalcata"] = {
143449,
},
["Ferite Insanguinate"] = {
143451,
},
["Insanguinato"] = {
143452,
148354,
150103,
167741,
167746,
297147,
297162,
297168,
297177,
297178,
298274,
298275,
320167,
335740,
1284613,
},
["Blind Strike Precast"] = {
143455,
},
["Energizzazione (-1)"] = {
143457,
},
["Melma Sha"] = {
143458,
},
["Pozzanghera di Sha"] = {
143460,
143461,
143462,
},
["Catena di Guarigione Potenziata"] = {
143473,
145555,
},
["Intento dell'Eletto"] = {
143482,
143483,
},
["Acquietato"] = {
143484,
},
["Open Pipe Handler"] = {
143485,
},
["Deactivated Spawn Handler"] = {
143486,
},
["Schiacciamento Magnetico"] = {
143487,
144466,
147369,
147370,
},
["Activated Spawn Handler"] = {
143488,
},
["Activated Fire Handler"] = {
143489,
},
["Activated Leave Handler"] = {
143490,
},
["Colpo Incrinante"] = {
143494,
259406,
261646,
274633,
390256,
1250394,
1270274,
1270351,
1315446,
},
["Spirito dei Pandaren"] = {
143495,
145574,
146041,
146045,
146052,
146056,
146076,
146077,
146089,
146094,
146095,
146096,
146097,
146100,
146101,
146102,
146103,
146105,
146138,
146139,
146140,
146143,
146144,
146145,
146146,
146147,
146148,
},
["Legame del Loto Dorato"] = {
143497,
},
["Sha Eruttivo"] = {
143498,
},
["Onda d'Urto Eroica"] = {
143500,
143713,
143715,
143716,
},
["Stendardo dei Kor'kron"] = {
143501,
143535,
143536,
143591,
},
["Canto di Guerra"] = {
143503,
369776,
369780,
},
["Tiro Ravvicinato"] = {
143505,
270197,
289575,
298017,
},
["Introduzione Ga'nar"] = {
143518,
},
["Ga'nar Intro - Teleport"] = {
143519,
},
["Residuo Purificato"] = {
143524,
},
["Summon Deactivated Rocket Turret"] = {
143526,
},
["Summon Deactivated Turret Vehicle"] = {
143528,
},
["Imposta Salute (10%)"] = {
143530,
},
["Siege Engineer Controller Periodic"] = {
143531,
},
["Martello dell'Ira Ardente"] = {
143534,
},
["Ancient Clefthoof Bones - Inspect"] = {
143541,
},
["Pronto a Combattere"] = {
143542,
151132,
272184,
287000,
345984,
393463,
},
["Salto in Mezzo"] = {
143545,
143969,
203437,
252559,
264710,
},
["Meditazione Oscura"] = {
143546,
143559,
143649,
143728,
143730,
143745,
143843,
174951,
},
["Cosmetic for Fight Starter"] = {
143548,
},
["Cyclone Stalker Area Trigger"] = {
143549,
151166,
},
["Summon Fight Starter"] = {
143552,
},
["Deactivated Turret Death Report"] = {
143558,
},
["Summon Activated Turret Vehicle"] = {
143560,
},
["Summon Activated Rocket Turret"] = {
143561,
146380,
},
["Sabbie Essiccanti"] = {
143562,
143567,
143736,
},
["Trasformazione: Inseguitore Invisibile"] = {
143563,
334636,
334651,
336633,
414161,
},
["Campo della Meditazione"] = {
143564,
},
["Summon Activated Turret Placeholder"] = {
143565,
},
["Raggio di Sabbia"] = {
143569,
},
["Calore Concentrato"] = {
143570,
143572,
143575,
143576,
},
["Corruzione Crescente"] = {
143574,
143578,
143581,
270447,
1223261,
1223290,
1227032,
},
["Launch Vignette: Scorpar Ritual"] = {
143577,
},
["Conquista Stendardo dei Lupi Bianchi"] = {
143584,
},
["Test Banner"] = {
143585,
205651,
},
["Morte al Contrario"] = {
143588,
157099,
236532,
},
["Energizzazione Nazgrim"] = {
143590,
143876,
143877,
},
["Generazione Rabbia"] = {
143597,
144278,
155534,
173204,
},
["Fendente Velenoso"] = {
143598,
},
["Aculeo della Meditazione"] = {
143599,
143600,
143602,
},
["Spada Rossa"] = {
143605,
},
["Spada Viola"] = {
143606,
},
["Spada Blu"] = {
143607,
},
["Spada Verde"] = {
143608,
},
["Spada Gialla"] = {
143609,
},
["Tamburo Rosso"] = {
143610,
},
["Tamburo Viola"] = {
143611,
},
["Tamburo Blu"] = {
143612,
},
["Tamburo Verde"] = {
143613,
},
["Tamburo Giallo"] = {
143614,
},
["Bomba Rossa"] = {
143615,
},
["Bomba Viola"] = {
143616,
},
["Bomba Blu"] = {
143617,
},
["Bomba Verde"] = {
143618,
},
["Bomba Gialla"] = {
143619,
},
["Mantid Rosso"] = {
143620,
},
["Mantid Viola"] = {
143621,
},
["Mantid Blu"] = {
143622,
},
["Mantid Verde"] = {
143623,
},
["Mantid Giallo"] = {
143624,
},
["Tessuto Celestiale e Sue Applicazioni"] = {
143626,
},
["Bastone Rosso"] = {
143627,
},
["Bastone Viola"] = {
143628,
},
["Bastone Blu"] = {
143629,
},
["Bastone Verde"] = {
143630,
},
["Bastone Giallo"] = {
143631,
},
["Zeradar"] = {
143637,
190762,
},
["Missile a Onda d'Urto"] = {
143639,
143640,
143641,
143642,
144658,
144660,
144661,
144662,
144663,
144664,
146149,
146152,
146153,
146154,
},
["Feed Frostwolf Mount Visual"] = {
143643,
},
["Pelle Magnifica Indurita e Sue Applicazioni"] = {
143644,
},
["Lingotto di Trillio Bilanciato e Sue Applicazioni"] = {
143646,
},
["Kill Credit: Vragor"] = {
143648,
},
["Inceppato!"] = {
143650,
},
["Activated Turret Vehicle Fire Notification"] = {
143651,
},
["Lancio Torcia della Fiamma Selvaggia"] = {
143654,
},
["Deathtoll Quest Credit"] = {
143656,
},
["Evocazione: Durotan"] = {
143663,
149297,
149298,
149320,
149764,
149773,
150150,
151687,
154239,
154240,
154346,
154347,
154500,
154502,
154518,
172923,
},
["Summon Event Bunny"] = {
143665,
155957,
},
["Vragor Exposition"] = {
143669,
},
["Skel'tik the Baleful Quest Credit"] = {
143670,
},
["Kul Bloodseeker Quest Credit"] = {
143676,
},
["Conquista Lancia di Ga'nar"] = {
143677,
},
["Sangue del Verme"] = {
143678,
},
["Speziale: Purificazione"] = {
143686,
},
["Terrie's Awesome 5 Yard Debug Spell"] = {
143690,
},
["Terrie's Awesome 40 Yard/60 Degree Cone Debug Spell"] = {
143692,
},
["Creazione Bomba d'Ambra"] = {
143696,
144245,
},
["Evocazione: Bersaglio Slancio"] = {
143697,
},
["Ardito"] = {
143698,
143699,
},
["Canagliabot"] = {
143703,
143714,
},
["Accumulo Energia Cinetica"] = {
143709,
154546,
154550,
},
["Pick Charge Target"] = {
143710,
},
["Summon Activated Laser Turret"] = {
143711,
},
["Puntamento"] = {
143717,
143720,
149469,
149470,
187469,
260096,
278390,
288422,
293859,
422992,
},
["Conferma Costruttore"] = {
143718,
},
["Evocazione: Fuciliere"] = {
143721,
},
["Spirito Collegato"] = {
143723,
143724,
144038,
},
["Crafty"] = {
143732,
},
["Lancio Ambra"] = {
143733,
143759,
143761,
143966,
},
["Ambra Corrosiva"] = {
143735,
143740,
312211,
312213,
312222,
},
["Conduttura di Trasferimento"] = {
143738,
143758,
143797,
143798,
143799,
144476,
145223,
145224,
145237,
145238,
148926,
},
["Manifestazione del Tormento"] = {
143746,
},
["Malkorok Deal 1 Damage"] = {
143747,
},
["Evocazione: Kor'scrage"] = {
143748,
143756,
},
["Assalti Aggressivi"] = {
143762,
},
["Proiezione Sonica"] = {
143765,
143768,
143778,
},
["Rituale del Ciclone"] = {
143769,
},
["Evocazione: Macigni"] = {
143772,
},
["Aggiustamento Aggressione"] = {
143774,
},
["Rimozione Congelamento Solido"] = {
143779,
},
["Scansione Amici"] = {
143787,
},
["Trasporto Cannone"] = {
143790,
259056,
},
["Sangue Ghiacciato"] = {
143800,
143801,
},
["Marchio dell'Angoscia"] = {
143808,
143812,
143822,
143840,
143842,
144365,
},
["Fortification Achievement"] = {
143809,
},
["Cho'gall Spawn Visual"] = {
143810,
},
["Darkness Cosmetic"] = {
143811,
},
["Pira Funeraria"] = {
143818,
447565,
447566,
447567,
447571,
},
["Corruzione Contorta"] = {
143826,
},
["Effetto ad Area Periodico del Laser"] = {
143829,
145734,
145741,
},
["Effetto ad Area del Laser"] = {
143830,
145736,
145742,
},
["Evocazione: Esploratore dei Lupi Bianchi"] = {
143832,
},
["Bersaglio Torretta Laser"] = {
143833,
143838,
145639,
145906,
},
["Rifleman Gossip"] = {
143839,
},
["Laser Turret Bunny Scriptcast Fixate"] = {
143844,
},
["Mietitura delle Anime"] = {
143845,
153977,
180353,
181880,
196098,
213724,
217167,
217227,
217230,
217237,
217240,
217254,
217283,
223079,
227169,
229905,
229906,
234225,
243883,
260512,
261580,
327056,
344870,
344876,
344878,
1307189,
1307190,
1307193,
1307195,
},
["Essenza di Y'shaarj"] = {
143846,
143848,
143850,
143857,
143902,
143908,
143913,
},
["Tower Size"] = {
143849,
},
["Evocazione: Vragor"] = {
143859,
143890,
},
["Launch Task: Kill Thunderlords"] = {
143861,
},
["Launch Task: Stomp Scorpions"] = {
143862,
},
["Launch Task: Warm Frostpear Bulbs (Delay Cover)"] = {
143863,
},
["Laser Visual Forcecast"] = {
143866,
},
["Laser Disintegrante"] = {
143867,
146680,
},
["Onda di Beneficio"] = {
143868,
},
["Devastatore"] = {
143872,
143873,
143874,
177466,
236279,
236282,
458006,
458008,
},
["Confirmation Prompt Trigger"] = {
143878,
},
["Evocazione: Occhio Arguto"] = {
143883,
},
["Summon Unit Trigger"] = {
143885,
},
["Launch Task: Two Task Test"] = {
143886,
},
["Frostpear Sap"] = {
143889,
},
["New Experimental Stats Driver"] = {
143893,
},
["Magic Gossip"] = {
143894,
},
["Splash Gossip"] = {
143895,
},
["Snare Gossip"] = {
143896,
},
["Evocazione: Catapulta"] = {
143897,
284783,
},
["Evocazione Magica"] = {
143898,
},
["Evocazione: Trappola"] = {
143899,
154097,
1227028,
},
["Breach"] = {
143901,
},
["Caduta Pacchetto"] = {
143903,
},
["Bile di Verme"] = {
143905,
143907,
143918,
143920,
143921,
197168,
216082,
221368,
221372,
221376,
221378,
449765,
449767,
449769,
449770,
},
["Replicazione"] = {
143911,
143912,
146059,
146176,
146177,
146178,
156977,
160324,
160341,
178406,
178407,
372425,
372426,
372429,
},
["Scorpar Young Aura"] = {
143915,
},
["Compensazione Vitale"] = {
143923,
},
["Force Cast - Toss Torch"] = {
143925,
},
["Thunderlord Cache Quest Credit"] = {
143926,
},
["Solidità"] = {
143928,
},
["Propagazione"] = {
143931,
146136,
148233,
148234,
148235,
301616,
},
["Tracking a Blood Trail - Error Test"] = {
143932,
},
["Across the Dunes: Intro - Summon Vragor"] = {
143933,
},
["Across the Dunes: Intro - Summon Ga'nar"] = {
143934,
},
["General Trigger 1 (Target Self and Summons)"] = {
143935,
177405,
},
["Summon Deactivated Magnet Turret"] = {
143936,
},
["Summon Activated Magnet Turret"] = {
143938,
},
["Ambush Tracking"] = {
143943,
},
["Sofferenza, Dolore e Tristezza"] = {
143946,
143948,
143949,
143955,
},
["Prova dell'Aliante"] = {
143951,
160277,
},
["Folgore della Corruzione"] = {
143958,
144018,
144020,
},
["Pustole Ghiacciate"] = {
143968,
},
["Pustole Infuocate"] = {
143970,
},
["Pustole Acide"] = {
143971,
},
["Pioggia di Cenere"] = {
143973,
143986,
143987,
163292,
163293,
163295,
175308,
175309,
385928,
},
["Kill Credit: Funeral Pyre"] = {
143976,
},
["Attacco Feroce"] = {
143977,
143979,
143980,
143981,
143982,
143984,
143985,
200348,
457796,
},
["Saurok Ferino"] = {
143978,
},
["Lose Item"] = {
143988,
143989,
},
["Geyser Infetto"] = {
143990,
143992,
143993,
},
["Flamethrower TEST"] = {
143994,
144021,
144023,
144025,
},
["Controllo Periodico Mina Strisciante"] = {
143995,
},
["Sfida di Mascotte"] = {
143999,
},
["Across the Dunes: Summon Exile Outrider A"] = {
144000,
},
["Across the Dunes: Summon Exile Outrider B"] = {
144001,
},
["Across the Dunes: Summon Exile Outrider C"] = {
144002,
},
["Across the Dunes: Summon Exile Outrider D"] = {
144003,
},
["Across the Dunes: Summon Exile Outrider E"] = {
144004,
},
["Tempesta Tossica"] = {
144005,
144006,
144017,
144019,
},
["Vampata Residua"] = {
144007,
},
["Salto Mina Strisciante"] = {
144008,
149161,
149837,
},
["Bersaglio Mira Mina Strisciante"] = {
144009,
149148,
},
["Mira Mina Strisciante"] = {
144010,
149147,
},
["Summon Activated Crawler Mine Controller"] = {
144011,
},
["Summon Disassembled Crawler Mine Vehicle"] = {
144012,
},
["Acqua della Purezza"] = {
144013,
},
["Fuoco degli Spiriti"] = {
144014,
},
["Scenario: Crafty"] = {
144015,
},
["Incanto di Akolik"] = {
144016,
},
["Across the Dunes: Taxi - Begin Ride"] = {
144022,
},
["Tornado Tossico"] = {
144029,
144030,
},
["Morso a Trivella"] = {
144031,
144033,
},
["Across the Dunes: Taxi - Summon Ga'nar"] = {
144034,
},
["Across the Dunes: Taxi - Summon Vragor"] = {
144035,
},
["Ping Boss"] = {
144037,
149874,
156500,
168873,
214352,
231732,
281704,
},
["Frantumazione Cristalli"] = {
144052,
385906,
},
["Spawn Dragon Turtle Boss"] = {
144055,
},
["Strangolamento Spiritico"] = {
144057,
144059,
},
["Muro Cinereo"] = {
144070,
144071,
},
["Tempesta di Giada Crepitante"] = {
144076,
144077,
},
["Lines in the Sand: Ga'nar's Wolf Anim Kit"] = {
144083,
},
["Squartatore Illusorio"] = {
144084,
145408,
},
["Depredatore Illusorio"] = {
144085,
},
["Aggressore Illusorio"] = {
144086,
},
["Guardia del Vento Illusoria"] = {
144087,
},
["Conquistatore Illusorio"] = {
144088,
145409,
},
["Flusso Infetto"] = {
144090,
},
["Invocatore delle Fiamme Illusorio"] = {
144091,
145401,
},
["Stendardo degli Spaccatuono"] = {
144092,
},
["Risonanza Sonica"] = {
144094,
159114,
},
["Calcolato"] = {
144095,
},
["Gronn Meat-Slam"] = {
144099,
},
["Calderone di Fuoco"] = {
144100,
},
["Utilizzo Calderone"] = {
144101,
},
["Jumpin' IN!"] = {
144102,
153920,
},
["Scarica del Chi Concentrata"] = {
144103,
199284,
},
["Calderone di Ghiaccio"] = {
144104,
},
["Calderone di Veleno"] = {
144105,
},
["Colpo d'Ali"] = {
144106,
275987,
335853,
396350,
399047,
},
["Tossicità"] = {
144107,
169219,
},
["Balzo degli Spaccatuono"] = {
144109,
153921,
},
["Cure Calcolate"] = {
144111,
149553,
},
["Sfoltire le Fila"] = {
144114,
},
["Rivestimento di Fiamme"] = {
144115,
144116,
},
["Acqua Rigenerativa"] = {
144117,
144118,
150020,
150022,
405097,
},
["Barriera d'Ambra"] = {
144120,
},
["Rimozione Colpi Pestacarne"] = {
144122,
},
["Rimozione Alterazione Genetica"] = {
144123,
},
["Rimozione Dissecato"] = {
144124,
},
["Controllo Calderone di Ghiaccio"] = {
144125,
},
["Summon Ice Boss"] = {
144128,
},
["Controllo Calderone di Fuoco"] = {
144135,
},
["Summon Fire Boss"] = {
144136,
},
["Summon Poison Boss"] = {
144137,
},
["Controllo Calderone di Veleno"] = {
144139,
},
["Vertex Color Lime Green"] = {
144140,
},
["Eruzione Rocciosa"] = {
144146,
144147,
144148,
395188,
395195,
395202,
},
["Fade To Black"] = {
144149,
},
["Cannone del Demolitore"] = {
144153,
144198,
144199,
146843,
146854,
146857,
271244,
271245,
271246,
277632,
286364,
},
["Cannoni Demolitori"] = {
144154,
148839,
148840,
148841,
148858,
148860,
148861,
},
["Landing Pose"] = {
144157,
},
["Feed Wolves Aura"] = {
144169,
},
["Feed Wolves - Clean Up"] = {
144170,
},
["Spirito Potenziato"] = {
144172,
144175,
288117,
},
["Morte Apparente di Grotan"] = {
144173,
},
["Angoscia Concentrata"] = {
144174,
1293233,
1293235,
1293236,
},
["Dust Puff When Moving"] = {
144177,
321100,
},
["Dust Puff While Moving Effect"] = {
144179,
321101,
},
["Coda Ardente"] = {
144181,
144182,
},
["Permanent Feign Death (No Anim, Stun, Untrackable)"] = {
144184,
374552,
},
["Latte di Madre della Stirpegelida"] = {
144185,
},
["Oasis Waterking Quest Credit"] = {
144186,
},
["Kurak'akan is Dead"] = {
144189,
},
["Summon Vragor (Companion Aura)"] = {
144196,
},
["Bubble Up"] = {
144197,
},
["Gorgrond Bugs"] = {
144211,
},
["Raggio Riparatore Automatico"] = {
144212,
144213,
145701,
},
["Dardo di Gelotuono"] = {
144214,
},
["Assalto di Gelotuono"] = {
144215,
},
["Stalker Clean-up Aura"] = {
144217,
},
["Stalker Clean-up Effect"] = {
144219,
},
["Ash Elemental Spawn"] = {
144222,
},
["Bubble Down"] = {
144223,
},
["Laser Sovraccarico"] = {
144228,
145721,
},
["Evocazione: Elementale Alcolico"] = {
144235,
},
["Riconoscimento"] = {
144236,
180982,
303522,
},
["Close Pipe Handler"] = {
144242,
},
["Progresso Scenario"] = {
144253,
},
["Trasportatore Raggio della Morte"] = {
144282,
144284,
149016,
},
["Sul Trasportatore"] = {
144287,
},
["Totem della Nebbia Tossica"] = {
144288,
},
["Totem del Flusso Infetto"] = {
144289,
},
["Totem del Bagliore Cinereo"] = {
144290,
},
["Totem del Ferro Logoro"] = {
144291,
},
["Turret Death Ping"] = {
144292,
},
["Firefly Light Test"] = {
144295,
},
["Evocazione: Urtok"] = {
144298,
},
["Casco da Immersione Danneggiato"] = {
144299,
144301,
216417,
245498,
293934,
293936,
293937,
},
["Generic Dummy Aura 3"] = {
144313,
},
["Voli del Signore delle Acque"] = {
144314,
},
["Lunga Portata"] = {
144325,
144326,
144332,
},
["Rimbalzo"] = {
144327,
144356,
144375,
213915,
230672,
234524,
234526,
255463,
258906,
271614,
271629,
272542,
275458,
308118,
367666,
368648,
391649,
432581,
432582,
432600,
1257924,
1258409,
1269907,
1269913,
1269947,
1297849,
1299854,
1299855,
},
["Tomba di Ferro"] = {
144328,
144329,
144334,
},
["Prigione di Ferro"] = {
144330,
144331,
},
["Raggio Purificante della Materia"] = {
144335,
},
["Orgoglio"] = {
144343,
166361,
173488,
305539,
340186,
},
["Summon Sunreaver Onslaught Rep"] = {
144345,
},
["Rimozione Missione (Furia dei Predatori del Sole I)"] = {
144346,
},
["Summon Kirin Tor Rep"] = {
144347,
},
["Rimozione Missione (Rivalsa del Kirin Tor I)"] = {
144348,
},
["Evocazione: Casco da Immersione"] = {
144349,
147196,
},
["Across the Dunes: Summon Intro"] = {
144350,
},
["Marchio dell'Arroganza"] = {
144351,
429241,
429252,
436461,
1234382,
1234383,
1234384,
1234385,
1234386,
},
["Dono dei Titani"] = {
144359,
144363,
146594,
146595,
254239,
307528,
313698,
443264,
472270,
},
["Birra della Morte dell'Elementale Alcolico"] = {
144361,
144368,
147371,
},
["Potenza dei Titani"] = {
144364,
},
["Quest - Default Interact Objective Placement Visual State"] = {
144373,
404406,
},
["Invocazione Lava"] = {
144374,
144376,
144377,
145402,
145404,
145405,
},
["Esplosione Beffarda"] = {
144379,
},
["Carica Egocentrica"] = {
144380,
},
["Lava Ardente"] = {
144383,
145403,
},
["Ali di Gru"] = {
144385,
},
["Crane Wings Starting Knockback"] = {
144387,
},
["Spaccarocce"] = {
144388,
405075,
405219,
405225,
405286,
1288484,
1288533,
1288538,
1289092,
1289153,
1289154,
1302772,
1310371,
},
["Scelto dalla Folla!"] = {
144389,
},
["Martello Spaccapietre"] = {
144393,
177407,
304934,
},
["Create Crane Feather Area Trigger"] = {
144395,
},
["Assalti Vendicativi"] = {
144396,
144397,
144437,
145584,
},
["Ventaglio di Banane"] = {
144398,
},
["Orgoglio Rigonfiante"] = {
144400,
},
["Contusione Potente"] = {
144401,
360070,
},
["Test Damage"] = {
144402,
},
["Basic Tank: Silver"] = {
144412,
},
["Basic Tank: Gold"] = {
144413,
},
["Basic Tank: Endless"] = {
144414,
},
["Basic Tank: Bronze"] = {
144415,
},
["Linfa Appiccicosa"] = {
144424,
211496,
},
["Reliquie di Terokk"] = {
144425,
},
["Scenario: Torneo dei Celestiali"] = {
144432,
},
["Fenditura di Dislocazione"] = {
144434,
144469,
144589,
144594,
144666,
144667,
},
["Item - Warrior T16 DPS 2P Bonus"] = {
144436,
},
["Rabbia Colossale"] = {
144438,
},
["Item - Warrior T16 DPS 4P Bonus"] = {
144441,
},
["Sentenza di Morte"] = {
144442,
198500,
217376,
217377,
360150,
360151,
360174,
360175,
360380,
361019,
363746,
363748,
363772,
363774,
368439,
368591,
368592,
368593,
368612,
368707,
},
["Spazzata d'Artiglio"] = {
144445,
166774,
176256,
177130,
252540,
454539,
},
["Combo Strike Override 1"] = {
144446,
},
["Combo Strike Override 2"] = {
144447,
},
["Tempesta d'Artigli"] = {
144453,
144454,
294288,
294289,
},
["Venti Spiritici"] = {
144455,
190842,
190843,
190845,
190850,
191822,
191844,
210880,
251070,
251071,
251113,
251114,
255533,
279705,
279706,
},
["Volo di Arakk"] = {
144457,
},
["Laser Disorientante"] = {
144458,
144460,
},
["Bruciatura Laser"] = {
144459,
291365,
},
["[DND] Shadowy Ghost Visual"] = {
144465,
180343,
203036,
},
["Fusione Armatura"] = {
144467,
},
["Canzone Motivante"] = {
144468,
426651,
},
["Canzone Fiammeggiante"] = {
144471,
144472,
426653,
},
["Lanterna della Speranza"] = {
144473,
144474,
144475,
362702,
365823,
365872,
},
["Spawn Victory Orb"] = {
144478,
144490,
144491,
145241,
145242,
145243,
146716,
},
["Corruzione Espulsa"] = {
144480,
144547,
145134,
370023,
370024,
370025,
},
["Strappo alla Realtà"] = {
144482,
207042,
207114,
207116,
207129,
207133,
207134,
207135,
211678,
},
["Attività Sismica"] = {
144483,
144484,
144557,
},
["Impulso Sismico"] = {
144485,
149296,
292270,
292279,
396328,
},
["Rivela Famiglia"] = {
144486,
},
["Catrame Esplosivo"] = {
144492,
144496,
144497,
144498,
144525,
146191,
},
["Esplosione Fiammeggiante"] = {
144493,
144494,
189699,
192003,
436897,
436899,
436964,
},
["Difesa Sprezzante"] = {
144499,
144500,
335582,
},
["[DND] Wolf Boss Visual"] = {
144501,
},
["Item - Warrior T16 Protection 4P Bonus"] = {
144502,
},
["Item - Warrior T16 Protection 2P Bonus"] = {
144503,
},
["Manifestazione della Disperazione"] = {
144504,
},
["Urlo Orrifico"] = {
144506,
},
["Scarica di Corruzione"] = {
144507,
144654,
203646,
394803,
1302826,
1314158,
},
["Instakill Vehicle"] = {
144508,
},
["Esplosione Torretta"] = {
144510,
1223179,
},
["Monkey Guru - Costume"] = {
144511,
},
["Assalto Posteriore"] = {
144512,
},
["Corruzione Persistente"] = {
144514,
311261,
},
["Teleport To East  Door"] = {
144518,
},
["Assaltatore"] = {
144521,
},
["Soffio di Giadafulgida"] = {
144530,
218035,
296782,
},
["Balzo Assassino"] = {
144531,
144535,
144546,
150612,
150613,
150614,
197425,
197426,
},
["Dardo di Giadafulgida"] = {
144532,
144541,
144545,
147454,
},
["Muro di Giadafulgida"] = {
144533,
144539,
},
["Fiamma di Giadafulgida"] = {
144537,
144538,
},
["Baia Oscura"] = {
144549,
},
["Prigione Corrotta"] = {
144550,
144552,
144559,
144574,
144615,
144636,
144683,
144684,
},
["Guardiascudo"] = {
144551,
},
["Raffica di Mortaio"] = {
144553,
144554,
144555,
},
["Appearance - Horde Tank"] = {
144560,
},
["Appearance - Horde Melee"] = {
144561,
},
["Appearance - Horde Caster"] = {
144562,
},
["Imprigionamento"] = {
144563,
202614,
202619,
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
332544,
361879,
363886,
386745,
386754,
386761,
386787,
405218,
408944,
1217930,
1233620,
1233622,
1233633,
1234091,
1234119,
1234319,
1234547,
},
["Ululato Tremendo"] = {
144564,
},
["Magus del Fuocobrado"] = {
144565,
},
["Item - Paladin T16 Protection 4P Bonus"] = {
144566,
},
["Sequenza di Fiamme"] = {
144571,
144572,
},
["Laser da Taglio"] = {
144573,
144575,
144576,
144918,
145190,
148824,
148825,
},
["Teleport To North Door"] = {
144577,
},
["Teleport To West Door"] = {
144578,
},
["Lacrime di Zannastrale"] = {
144579,
144702,
},
["Item - Paladin T16 Protection 2P Bonus"] = {
144580,
},
["Benedizione dei Guardiani"] = {
144581,
},
["Catena di Guarigione Ancestrale"] = {
144583,
},
["Furia Ancestrale"] = {
144585,
269976,
},
["Item - Paladin T16 Retribution 2P Bonus"] = {
144586,
},
["Guerriero della Luce"] = {
144587,
},
["Maledizione di Zannastrale"] = {
144590,
},
["A Cavallo del Vento"] = {
144591,
},
["Superman Wisp State"] = {
144592,
},
["Item - Paladin T16 Retribution 4P Bonus"] = {
144593,
},
["Piede di Gigante"] = {
144597,
},
["Gabbia d'Ossidiana"] = {
144598,
144603,
144620,
144621,
},
["Drift Run"] = {
144599,
},
["test spell"] = {
144600,
},
["test spell 2"] = {
144601,
},
["Richiamo del Branco"] = {
144602,
144604,
154975,
155668,
162942,
198615,
235886,
235887,
235888,
239669,
239671,
256488,
272189,
356386,
356387,
356388,
395265,
395288,
},
["Drift Aura"] = {
144605,
},
["Scossa Sismica Massiccia"] = {
144611,
144612,
168940,
195801,
195827,
195828,
195832,
279736,
},
["Item - Paladin T16 Holy 4P Bonus"] = {
144613,
},
["Armamento Pirostella"] = {
144616,
},
["HMC Dummy Effect Periodic Aura B"] = {
144617,
},
["HMC Dummy Effect Periodic Aura C"] = {
144618,
},
["Grazia dei Re"] = {
144622,
},
["Tesoro Sepolto degli Hozen"] = {
144623,
},
["Fede Incrollabile"] = {
144624,
},
["Item - Paladin T16 Holy 2P Bonus"] = {
144625,
},
["Frantumazione Titanica"] = {
144628,
223130,
394876,
400461,
},
["Folata di Giadafulgida"] = {
144630,
},
["Fulmine Crepitante"] = {
144633,
144634,
144635,
191213,
284106,
284112,
284117,
288205,
},
["Item - Hunter T16 2P Bonus"] = {
144637,
},
["Spazzata Spettrale"] = {
144638,
144652,
189150,
444333,
},
["Item - Hunter T16 4P Bonus"] = {
144641,
},
["Raffica di Chi"] = {
144642,
144643,
144644,
},
["Impatto Pirostella"] = {
144645,
144650,
144653,
148299,
149468,
},
["Shockwave Missile Visual"] = {
144647,
146155,
},
["Esperto Esplosivo"] = {
144648,
},
["Lancio Corruzione"] = {
144649,
},
["Ondata Infinita"] = {
144651,
144763,
145086,
},
["Impalamento Pirostella"] = {
144655,
},
["Corruzione Penetrante"] = {
144657,
},
["Battle Pet - Chaos"] = {
144665,
144902,
},
["Folgore del Guscio"] = {
144669,
274355,
274356,
274357,
},
["Affinità Brutale"] = {
144670,
145737,
},
["Item - Hunter T16 BM 4P Player Driver"] = {
144671,
},
["Mina Strisciante"] = {
144673,
144705,
470542,
470543,
},
["Muro d'Ossidiana"] = {
144675,
},
["Fuoco Rotolante"] = {
144677,
144678,
144679,
144680,
144681,
},
["Ordos Cosmetic State"] = {
144682,
},
["Schiacciamento del Magma"] = {
144688,
374735,
374741,
374753,
},
["Fiamma Antica"] = {
144691,
144695,
144699,
295365,
295367,
295369,
295372,
295381,
299348,
299350,
303380,
369990,
375583,
},
["Agonia Eterna"] = {
144696,
144697,
208598,
390268,
},
["Zanne della Luna"] = {
144700,
},
["Look Within"] = {
144717,
},
["Sequenza di Detonazione"] = {
144718,
144732,
144753,
144754,
144755,
157867,
157884,
},
["Sguardo Interiore"] = {
144724,
144725,
144726,
144727,
146826,
146827,
146828,
146829,
146830,
146831,
146832,
146833,
146834,
146835,
146836,
146837,
},
["Essenza della Corruzione"] = {
144733,
148452,
205294,
205297,
205298,
},
["Scintilla Temporale"] = {
144734,
144779,
144840,
},
["Punteggio Infinito"] = {
144735,
},
["Manifestazione della Corruzione"] = {
144739,
210264,
},
["Fenditura Corrotta"] = {
144741,
144742,
144982,
144984,
287417,
},
["Dissacrazione Potenziata"] = {
144749,
144816,
145829,
},
["Item - Druid T16 Balance 4P Bonus"] = {
144756,
},
["Tutte le Resistenze Migliorate 05"] = {
144757,
},
["Arma Dissacrata"] = {
144760,
145880,
},
["Zannina"] = {
144761,
},
["Dissacrato"] = {
144762,
144817,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["Esplosione Mina Strisciante"] = {
144766,
},
["Item - Druid T16 Balance 2P Bonus"] = {
144767,
},
["[DND] Moon Moon Jump"] = {
144769,
144830,
},
["Dummy to Fin Longpaw"] = {
144775,
},
["Generazione Manifestazione"] = {
144778,
},
["Displasia Temporale"] = {
144780,
},
["Runa Fantasma"] = {
144783,
144806,
},
["Manto di Zannastrale"] = {
144787,
},
["Esplosione Sommersa"] = {
144791,
},
["Esplosione Pirostella"] = {
144798,
177438,
280095,
},
["Lancia del Tuono"] = {
144805,
144807,
144811,
144812,
144987,
144988,
169232,
},
["Evocazione: Vilpetalo"] = {
144810,
},
["Arma Dissacrata Potenziata"] = {
144818,
},
["Potenza del Dio Antico"] = {
144819,
144820,
},
["Scatenato"] = {
144832,
144836,
146173,
146174,
},
["CLICK ME"] = {
144833,
},
["Been Clicked"] = {
144834,
},
["Item - Druid T16 Feral 4P Bonus"] = {
144841,
},
["Phase Two Transform"] = {
144842,
},
["Corruzione Titanica"] = {
144848,
},
["Prova di Serenità"] = {
144849,
},
["Prova di Affidabilità"] = {
144850,
146712,
},
["Prova di Fiducia"] = {
144851,
},
["Transition Visual"] = {
144852,
145222,
146756,
146845,
},
["Dono Finale"] = {
144854,
},
["Item - Druid T16 Feral 2P Bonus"] = {
144864,
},
["Ingresso nel Regno di Y'shaarj"] = {
144866,
144867,
144868,
144870,
144878,
147266,
},
["Item - Druid T16 Restoration 2P Bonus"] = {
144869,
},
["Guarigione Saggia"] = {
144871,
},
["Item - Druid T16 Restoration 4P Bonus"] = {
144875,
},
["Item - Druid T16 Guardian 2P Bonus"] = {
144879,
},
["Schianto Alcolico Puzzolente"] = {
144882,
146590,
},
["Item - Druid T16 Guardian 4P Bonus"] = {
144887,
},
["Potenza di Ursoc"] = {
144888,
},
["Guardiano Quilen"] = {
144889,
435115,
},
["Bug 365757 Fired!"] = {
144890,
},
["Bug 365757 Jump"] = {
144891,
},
["Teleport To South Door"] = {
144895,
},
["Item - Death Knight T16 DPS 2P Bonus"] = {
144899,
},
["Prigione della Furia"] = {
144900,
145376,
161613,
161624,
161627,
161647,
},
["Manto della Morte"] = {
144901,
243853,
323146,
331971,
447174,
463597,
1245824,
1250402,
1250403,
1251598,
},
["Item - Death Knight T16 DPS 4P Bonus"] = {
144907,
},
["Item - Death Knight T16 DPS 4P Bonus (Hidden)"] = {
144909,
},
["Orgoglio Esplosivo"] = {
144910,
144911,
329652,
329655,
329662,
},
["Esplosione Pece"] = {
144919,
},
["Protezione di Y'shaarj"] = {
144920,
144945,
},
["Indurimento Carne"] = {
144922,
145218,
},
["Scheggia Terrestre"] = {
144923,
},
["Bolas"] = {
144932,
144935,
158722,
167097,
167098,
215286,
215287,
253493,
253494,
},
["Item - Death Knight T16 Blood 2P Bonus"] = {
144934,
},
["Assorbimento Potere"] = {
144946,
224159,
224360,
},
["Potere Crescente"] = {
144947,
146999,
1238266,
},
["Muro d'Ossa"] = {
144948,
145719,
},
["Item - Death Knight T16 Blood 4P Bonus"] = {
144950,
},
["Araldo della Morte"] = {
144953,
238080,
413750,
},
["Regno di Y'shaarj"] = {
144954,
144958,
145647,
},
["Ambient FX"] = {
144955,
},
["Jump To Ground"] = {
144956,
},
["Zuppa di Spaghetti di Riso"] = {
144957,
146440,
149020,
149026,
},
["Zuppa di Spaghetti di Riso del Drago"] = {
144959,
146441,
},
["Zuppa di Spaghetti di Riso del Tesoro"] = {
144960,
146442,
},
["Item - Shaman T16 Enhancement 2P Bonus"] = {
144962,
},
["Soffio di Calore Bruciante"] = {
144963,
144965,
},
["Flusso degli Elementi"] = {
144964,
},
["Item - Shaman T16 Enhancement 4P Bonus"] = {
144966,
},
["Lava Lash Highlight (DND)"] = {
144967,
},
["Soffio della Morsa di Ghiaccio"] = {
144968,
144995,
},
["Combattente da Mischia"] = {
144975,
},
["Caster"] = {
144977,
},
["Corruzione Maggiore"] = {
144979,
},
["Corruzione Superiore"] = {
144980,
},
["Corruzione Turbinante"] = {
144985,
144989,
145036,
},
["Glyph Boss Credit"] = {
144990,
144991,
144992,
},
["Whirling Corruption Additional Missile"] = {
144994,
},
["Item - Shaman T16 Elemental 2P Bonus"] = {
144998,
},
["Scarica Elementale"] = {
144999,
},
["Item - Shaman T16 Elemental 4P Bonus"] = {
145003,
},
["Item - Monk T16 Windwalker 2P Bonus"] = {
145004,
},
["Rilascio Corruzione"] = {
145005,
145006,
145007,
145768,
145769,
306656,
306661,
306678,
306679,
429487,
429521,
},
["Energizzazione Combo Magistrale"] = {
145008,
},
["Riavvolgimento del Destino"] = {
145009,
145010,
145014,
145015,
145031,
},
["Trofeo Ogre"] = {
145011,
145013,
},
["Ogre Inspiration"] = {
145012,
145018,
145021,
},
["Item - Monk T16 Windwalker 4P Bonus"] = {
145022,
},
["Corruzione Turbinante Potenziata"] = {
145023,
145033,
145037,
145833,
},
["Concentrazione di Xuen"] = {
145024,
252768,
},
["Cecchino in Ginocchio"] = {
145028,
},
["Feign Death, Sha Victim, Untrackable"] = {
145034,
146331,
146348,
},
["Kit per Carretto degli Spaghetti"] = {
145038,
149108,
},
["Scalata"] = {
145040,
151038,
210874,
263823,
287428,
288445,
291200,
299545,
311726,
311727,
311731,
334234,
334242,
337589,
347549,
398273,
449796,
449802,
465806,
465814,
466610,
466611,
466613,
468800,
1215418,
1297639,
},
["Riding Chimaera"] = {
145041,
145042,
},
["Corruzione Potenziante"] = {
145043,
147564,
149536,
},
["Item - Monk T16 Brewmaster 2P Bonus"] = {
145049,
},
["Protezione di Niuzao"] = {
145051,
442747,
442749,
},
["Orgoglio Logorante"] = {
145053,
},
["Item - Monk T16 Brewmaster 4P Bonus"] = {
145055,
},
["Guarigione Purificata"] = {
145056,
},
["Kit per Carretto degli Spaghetti del Drago"] = {
145061,
149110,
},
["Kit per Carretto degli Spaghetti del Tesoro"] = {
145062,
149113,
},
["Carretto degli Spaghetti"] = {
145063,
145166,
146931,
146933,
146936,
},
["Tocco di Y'shaarj"] = {
145065,
145071,
145096,
145163,
145599,
147553,
149524,
},
["Guardiana dei Portali Hasabel"] = {
145069,
},
["Item - Warlock T16 2P Bonus"] = {
145072,
},
["Corruzione Residua"] = {
145073,
145074,
},
["Stretta Potenziata"] = {
145082,
},
["Carretto degli Spaghetti del Drago"] = {
145083,
145169,
146934,
146937,
},
["Carretto degli Spaghetti del Tesoro"] = {
145084,
145196,
146935,
146938,
},
["Ira Ardente"] = {
145085,
146043,
183854,
},
["Basic Healer: Silver"] = {
145087,
},
["Basic Healer: Gold"] = {
145088,
},
["Basic Healer: Endless"] = {
145089,
},
["Basic Healer: Bronze"] = {
145090,
},
["Item - Warlock T16 4P Bonus"] = {
145091,
},
["Veleno Reattivo"] = {
145092,
145093,
145094,
145095,
},
["Danza dei Fulmini"] = {
145101,
145102,
145104,
145105,
},
["Dono di Ysera"] = {
145108,
145109,
145110,
452978,
},
["Amalgama"] = {
145118,
184987,
331767,
331863,
},
["Richiesta Rinforzi!"] = {
145119,
},
["Corruzione Libera"] = {
145126,
145128,
145194,
145679,
},
["Kill Credit: Goren Wave"] = {
145130,
},
["Meteora Temporale"] = {
145131,
},
["Zannastrale"] = {
145133,
213630,
213645,
},
["Foglia Tagliente"] = {
145137,
275782,
1304559,
1304560,
1304561,
1304840,
1323029,
1323030,
1323031,
1323032,
},
["Estrazione Corruzione"] = {
145139,
145140,
145143,
145144,
145145,
145149,
155226,
},
["Esploratore"] = {
145148,
},
["Draka Exposition 1"] = {
145150,
},
["Grinfiarossa"] = {
145152,
319439,
},
["Sogno di Cenarius"] = {
145153,
145162,
158497,
158501,
158504,
372119,
372152,
372523,
},
["Barriera Elettromagnetica"] = {
145154,
146663,
},
["Rifusione Oscura"] = {
145159,
},
["Hunter's Mark Chest Test"] = {
145160,
},
["Maestro delle Braci"] = {
145164,
},
["Ember Master Hidden Cooldown"] = {
145165,
},
["Kit per Gran Carretto degli Spaghetti"] = {
145167,
},
["Lavalisk State"] = {
145168,
},
["Kit per Gran Carretto degli Spaghetti del Drago"] = {
145170,
},
["Tocco di Y'shaarj Potenziato"] = {
145171,
145175,
145710,
145832,
},
["Assalto degli Ogre"] = {
145173,
145181,
},
["Item - Priest T16 Shadow 2P Bonus"] = {
145174,
},
["Item - Priest T16 Shadow 4P Bonus"] = {
145179,
},
["Lancia Abbatti-giganti"] = {
145182,
145184,
145186,
145187,
145189,
},
["Disperazione Avvinghiante"] = {
145183,
145207,
},
["Item - Rogue T16 2P Bonus"] = {
145185,
},
["Lame Silenti"] = {
145193,
},
["Disperazione Avvinghiante Potenziata"] = {
145195,
145831,
149252,
},
["Kit per Gran Carretto degli Spaghetti del Tesoro"] = {
145197,
},
["Oratore dell'Alveare Illusorio"] = {
145198,
},
["Disperazione Esplosiva"] = {
145199,
145213,
},
["Acqualite Illusorio"] = {
145204,
},
["Steam Visual"] = {
145209,
},
["Item - Rogue T16 4P Bonus"] = {
145210,
},
["Forger Aura"] = {
145220,
},
["Magia Proibita"] = {
145230,
145240,
},
["Salto a Terra"] = {
145231,
161346,
181436,
248141,
439519,
439533,
441308,
441310,
},
["Portabandiera delle Fauci di Drago"] = {
145232,
},
["Lancio Ascia al Cuore"] = {
145235,
},
["Portabandiera Kor'kron"] = {
145239,
},
["Phase Three Transform"] = {
145246,
145598,
},
["Tossicologo"] = {
145249,
},
["Item - Mage T16 2P Bonus"] = {
145251,
},
["Magia Profonda"] = {
145252,
},
["Fiamme Potenti"] = {
145254,
},
["Aspetto di Zannastrale"] = {
145255,
},
["Item - Mage T16 4P Bonus"] = {
145257,
},
["Perforatore Illusorio"] = {
145258,
},
["Adepto del Fuoco"] = {
145261,
},
["Esplosione Rigida"] = {
145264,
297208,
329158,
},
["Ceature XForm"] = {
145265,
},
["Scene - Giantland Corpses"] = {
145268,
},
["Periodo d'Interruzione"] = {
145269,
},
["Create Conveyor Trigger"] = {
145272,
},
["Dubbio Incarnato"] = {
145275,
149347,
},
["Disperazione Incarnata"] = {
145276,
},
["Martello Fuso"] = {
145277,
145287,
},
["Campo Temporale: Veloce"] = {
145293,
},
["Globo di Luce"] = {
145299,
145345,
145705,
149008,
},
["Fette di Pomo d'Oro Marinato"] = {
145305,
},
["Item - Priest T16 Healer 2P Bonus"] = {
145306,
},
["Zuppa di Boccioli Speziati"] = {
145307,
},
["Gelato al Mango"] = {
145308,
},
["Delizia del Contadino"] = {
145309,
},
["Fungoli Ripieni"] = {
145310,
},
["Omelette Morbida con Piume Setose"] = {
145311,
},
["Frantumazione Prigione di Fuocogelo"] = {
145313,
},
["Evocazione: Tac"] = {
145316,
},
["Razor Hill - 5.4 - Shaman Heal Trigger"] = {
145321,
145326,
},
["Totem di Draka"] = {
145322,
},
["Fede Devota"] = {
145327,
},
["Guaritore Pio"] = {
145330,
},
["Debole di Mente"] = {
145331,
148440,
},
["Raccolta Birra"] = {
145333,
},
["Item - Priest T16 Healer 4P Bonus"] = {
145334,
},
["Assoluzione"] = {
145336,
170866,
210569,
212056,
235437,
235440,
235443,
235449,
310623,
312036,
313783,
321719,
325040,
325560,
329336,
341067,
341078,
341079,
342504,
342507,
342508,
345103,
345202,
346080,
},
["Shoot Magic Ritual Stuff"] = {
145338,
145339,
},
["Dono di Exurotus"] = {
145342,
146091,
},
["Speak with Rota Surehide"] = {
145343,
},
["Headcount: Summon Frostwolf Grunt Conversation Bunny"] = {
145348,
},
["Lazo Magnetico"] = {
145351,
145358,
},
["Trasporto Palla di Neve"] = {
145359,
},
["Permanent Feign Death (Stun, Untrackable, Uninteractible, Immune)"] = {
145362,
},
["Permanent Feign Death (Stun, Untrackable, Immune)"] = {
145363,
165097,
169093,
300332,
},
["Razor Hill - 5.4 - Attack Training Dummy"] = {
145364,
},
["Draka Exposition 2"] = {
145368,
},
["Razor Hill - 5.4 - Attack Archery Dummy"] = {
145372,
},
["Spirito Risoluto"] = {
145374,
},
["Acqua Eruttiva"] = {
145377,
},
["Item - Shaman T16 Restoration 2P Bonus"] = {
145378,
},
["Barriera della Natura"] = {
145379,
},
["Item - Shaman T16 Restoration 4P Bonus"] = {
145380,
},
["Item - Shaman T16 Restoration 4P Cosmetic"] = {
145384,
},
["Campione Spiritista"] = {
145385,
},
["Pale Capture Quest Credit"] = {
145387,
},
["Item - Shaman T16 Restoration 4P Summon Dummy Cast"] = {
145390,
},
["Item - Shaman T16 Restoration 4P Heal Trigger"] = {
145394,
},
["Iron March Light Visual"] = {
145395,
},
["Item - Shaman T16 Restoration 4P Heal Target Dummy"] = {
145399,
},
["Richiamo: Rapidino"] = {
145412,
},
["Chiamata delle Nebbie"] = {
145430,
},
["Item - Monk T16 Mistweaver 2P Bonus"] = {
145439,
},
["Barriera di Yu'lon"] = {
145441,
},
["Armatura Magica"] = {
145442,
164309,
183079,
},
["Item - Monk T16 Mistweaver 4P Bonus"] = {
145449,
},
["Onda di Nebbia"] = {
145450,
149112,
},
["Automated Shredder Death Notify"] = {
145453,
},
["Evocazione: Ahura"] = {
145454,
145463,
145473,
},
["Evocazione: Maluuf"] = {
145455,
145464,
},
["Evocazione: Hogo"] = {
145456,
145465,
145474,
145476,
145478,
},
["Runa Mogu del Potere"] = {
145458,
145460,
145461,
255475,
255476,
},
["Evocazione: Akama"] = {
145466,
145475,
145477,
148873,
164798,
165089,
222822,
},
["Sulla Piattaforma"] = {
145480,
},
["Prigione Elementale"] = {
145482,
},
["Draka e Drek'thar Vicini"] = {
145491,
},
["The Ascent - Clean up"] = {
145492,
},
["Kill Credit: Draka"] = {
145498,
},
["Into the Boneslag: Summon Lokra"] = {
145501,
},
["Kill Credit: Exurotus"] = {
145502,
},
["Into the Boneslag: Summon Asha"] = {
145503,
},
["Rituale di Drek'thar"] = {
145504,
},
["Fury of Frostfire - Clean up"] = {
145505,
172696,
},
["Trasporto del Totem di Drek'thar"] = {
145506,
},
["Fury of Frostfire - Anvillix Clean-Up"] = {
145507,
},
["Soffocamento dei Kor'kron"] = {
145509,
145510,
145511,
},
["Corruzione Calante"] = {
145516,
145517,
},
["Urto Macigno"] = {
145519,
},
["Macigno Antico"] = {
145521,
},
["Assalto Animato"] = {
145523,
250490,
1238293,
},
["Portale Minore"] = {
145524,
145531,
149564,
},
["Lusinga"] = {
145553,
294389,
294393,
325129,
},
["Cosmetic - Burning Hanging Warlock"] = {
145567,
},
["Cindermaw Quest Credit"] = {
145577,
},
["Pronto a Partire!"] = {
145580,
},
["Infusione del Granulo di Fuoco"] = {
145582,
},
["Nocche Brucianti"] = {
145583,
},
["Morte del Goren Fiammeggiante"] = {
145586,
145587,
},
["Nube di Sha"] = {
145590,
145591,
227623,
},
["Flaming Goren Death - Kill Credit"] = {
145596,
},
["Goblin Cosmetic"] = {
145597,
},
["Goblin Cosmetic (Dead)"] = {
145600,
},
["5.4 - Cosmetic - Healing Tide Totem Aura"] = {
145601,
},
["Profezia delle Terre Esterne"] = {
145607,
},
["Spruzzo di Lava"] = {
145618,
152809,
163111,
163112,
375247,
375251,
375397,
388296,
392217,
392225,
458636,
458638,
},
["Supremazia"] = {
145620,
145632,
328865,
386831,
410260,
431654,
431657,
1281364,
1281365,
},
["Liberazione Goblin"] = {
145623,
},
["Catena di Corruzione"] = {
145631,
145653,
},
["Inizio Quarantena"] = {
145633,
},
["Lava Bruciante"] = {
145636,
145673,
353247,
384449,
},
["Spazzata di Magma"] = {
145642,
155961,
464379,
470165,
},
["Controllo del Potente Servitore"] = {
145646,
},
["Tiro del Cobra"] = {
145654,
193455,
213829,
240950,
262838,
284223,
291363,
300646,
300647,
425649,
427406,
},
["Tormento Condiviso"] = {
145655,
},
["Gamon Cosmetic State"] = {
145662,
},
["Gamon Chain 1"] = {
145669,
},
["Gamon Chain 2"] = {
145670,
},
["Totem dell'Elementale della Terra di Draka"] = {
145678,
},
["10% health"] = {
145683,
},
["Nova Profetica"] = {
145686,
},
["Rutto di Magma"] = {
145693,
145695,
398461,
398462,
398463,
},
["Xu-Fu, Cucciolo di Xuen"] = {
145696,
},
["Chi-Chi, Prole di Chi-Ji"] = {
145697,
},
["Yu'la, Stirpe di Yu'lon"] = {
145698,
},
["Zao, Figlio di Niuzao"] = {
145699,
},
["Draka Exposition 3"] = {
145703,
},
["Bomba Vorticosa"] = {
145712,
145714,
145715,
145716,
145717,
145718,
},
["Glifo - Angeli"] = {
145722,
145724,
148275,
},
["Meet Us at Starfall Outpost: Quest Accept Client-Side Scene"] = {
145723,
},
["Pergamena della Resurrezione"] = {
145728,
442201,
},
["Totem della Resistenza"] = {
145729,
145730,
145732,
},
["Paura Raggelante"] = {
145733,
145735,
},
["Item - Hunter T16 BM 4P Pet Driver"] = {
145738,
},
["Mina a Spuntoni"] = {
145740,
146682,
154267,
},
["Catene da Schiavo"] = {
145744,
148616,
155136,
},
["Launch Task: Thunderlord Armbands"] = {
145745,
},
["Into the Boneslag: Summon Gana"] = {
145749,
},
["Into the Boneslag: Summon Makar"] = {
145750,
},
["Permanent Feign Death (No Anim)"] = {
145751,
},
["Detonazione Mina a Spuntoni"] = {
145752,
145770,
145772,
148506,
148664,
154269,
},
["Evocazione: Strappaossa Addestrato"] = {
145753,
},
["Predoni della Fiamma"] = {
145755,
},
["Land of Giants - Clean up"] = {
145756,
},
["Catena dell'Avanguardia"] = {
145761,
146306,
},
["Assalto dell'Avanguardia"] = {
145764,
},
["Tempesta dell'Avanguardia"] = {
145767,
145771,
},
["Misure di Quarantena"] = {
145773,
145776,
145779,
},
["Barriera di Terra"] = {
145778,
158708,
171647,
365214,
393305,
},
["Chain Trip"] = {
145788,
145837,
},
["Draka Vicina"] = {
145792,
325522,
326106,
},
["Soul Shards of Summoning: Event to Cordana Aura Spacer"] = {
145795,
},
["Companion Clean Up"] = {
145797,
},
["Evocazione: Orgrock"] = {
145798,
},
["Potere di Garrosh"] = {
145801,
},
["Iron March Client Scene"] = {
145811,
},
["Rabbia dell'Imperatrice"] = {
145812,
145813,
},
["Orgoglio Crescente"] = {
145818,
323548,
323549,
324659,
333423,
},
["Cancel Client Scene"] = {
145819,
204665,
},
["Guscio d'Ambra"] = {
145828,
},
["Respinta del Forgiatore"] = {
145854,
149873,
},
["Cordana Vilcanto"] = {
145859,
},
["Sistema Difensivo GB-11010 \"Armageddon\""] = {
145864,
},
["Stake Visual"] = {
145878,
},
["Birra Raccolta"] = {
145881,
},
["Inspaghettato"] = {
145883,
},
["Spaghetti di Riso"] = {
145884,
147143,
147144,
},
["Ciotole"] = {
145885,
145886,
},
["Brodo Bollente"] = {
145887,
145888,
},
["Tracotanza"] = {
145891,
145893,
145894,
145895,
145897,
361992,
},
["Raffica Serrata"] = {
145907,
145908,
},
["Immerseus Bonus"] = {
145909,
},
["Fallen Protectors Bonus"] = {
145910,
},
["Norushen Bonus"] = {
145911,
},
["Sha of Pride Bonus"] = {
145912,
},
["Galakras Bonus"] = {
145913,
},
["Iron Juggernaut Bonus"] = {
145914,
},
["Dark Shaman Bonus"] = {
145915,
},
["General Nazgrim Bonus"] = {
145916,
},
["Malkorok Bonus"] = {
145917,
},
["Siegecrafter Blackfuse Bonus"] = {
145918,
},
["Spoils of Pandaria Bonus"] = {
145919,
},
["Thok the Bloodthirsty Bonus"] = {
145920,
},
["Klaxxi Paragons Bonus"] = {
145921,
},
["Garrosh Hellscream Bonus"] = {
145922,
},
["Immerseus Bonus Loot"] = {
145923,
163435,
},
["Fallen Protectors Bonus Loot"] = {
145924,
163533,
},
["Norushen Bonus Loot"] = {
145925,
165021,
},
["Sha of Pride Bonus Loot"] = {
145926,
165037,
},
["Galakras Bonus Loot"] = {
145927,
165038,
},
["Iron Juggernaut Bonus Loot"] = {
145928,
165041,
},
["Dark Shaman Bonus Loot"] = {
145929,
165043,
},
["General Nazgrim Bonus Loot"] = {
145930,
165044,
},
["Malkorok Bonus Loot"] = {
145931,
165045,
},
["Siegecrafter Blackfuse Bonus Loot"] = {
145932,
165048,
},
["Spoils of Pandaria Bonus Loot"] = {
145933,
165046,
},
["Thok the Bloodthirsty Bonus Loot"] = {
145934,
165047,
},
["Klaxxi Paragons Bonus Loot"] = {
145935,
165049,
},
["Garrosh Hellscream Bonus Loot"] = {
145936,
165050,
},
["Rabbia del Fendicranio"] = {
145937,
},
["Assalto d'Ascia Primitivo"] = {
145938,
},
["Tracotanza Crescente"] = {
145940,
},
["Con Arroganza"] = {
145941,
},
["Per Vanità"] = {
145942,
},
["Vincolo di Battaglia"] = {
145943,
},
["Shadowy Ghost Cosmetic Spawn Spell"] = {
145945,
176005,
176006,
},
["Giantstalker - Clean up"] = {
145947,
},
["Garrosh Hellscream Push Loot 2"] = {
145952,
},
["Garrosh Hellscream Push Loot 2.1"] = {
145954,
},
["Garrosh Hellscream Push Loot 2.2"] = {
145956,
},
["Jump Charge 5 Yards in Front of Target"] = {
145970,
},
["Jump Charge 5 Yards in Front of/Away from Target"] = {
145972,
309863,
321003,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 1 - 10p Spawn"] = {
145973,
},
["Canalizzazione Porta"] = {
145979,
},
["Jump Charge 5 Yards Away from Target"] = {
145980,
321002,
},
["Spawn Dead"] = {
146007,
},
["Tracotanza Imminente"] = {
146009,
},
["Cosmetic - Chains (Above Base -> Left Hand, Thinner, Straight)"] = {
146013,
},
["Cosmetic - Chains (Above Base -> Right Hand, Thinner, Straight)"] = {
146014,
},
["Palla di Fuoco della Rovina"] = {
146018,
},
["Rottura Catene"] = {
146026,
147145,
149340,
183352,
192495,
201375,
222017,
308386,
308387,
360047,
363186,
},
["Proiettile Ardente"] = {
146028,
147073,
147160,
257641,
284184,
463811,
},
["Artigianato del Forgiatore"] = {
146030,
},
["Bbbomba"] = {
146033,
},
["Mente Aperta"] = {
146046,
1243557,
},
["Item - Attacks Proc Intellect"] = {
146047,
148898,
148907,
},
["Catching His Eye: Summon Cordana Felsong at Starfall Outpost"] = {
146048,
},
["Urloatroce"] = {
146058,
},
["Evocazione: Amalgama di Superbia"] = {
146062,
146084,
146086,
146087,
146088,
},
["Lama dei Cento Gradini"] = {
146068,
146081,
},
["Vieni Qui!"] = {
146078,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 2 - 10p Spawn"] = {
146079,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
146080,
},
["Hemet's Happy Hunting Grounds: Hemet's Chair & Base Anim Kit"] = {
146082,
},
["Kill Credit - Shadowmoon Valley - Kill Wolfkill - JP3"] = {
146085,
},
["Launch Quest Prune the Podlings"] = {
146090,
},
["Overcharged Visual"] = {
146092,
},
["Fragment - Cosmetic Toss Spell"] = {
146093,
},
["Bastone dell'Acqua Risonante"] = {
146098,
146099,
146582,
146679,
},
["Urto a Terra Magnetico"] = {
146107,
},
["Manata Suprema"] = {
146108,
},
["Catching His Eye: Cordana Felsong at Crossroads Area Trigger Client-Side Scene"] = {
146109,
},
["Evocazione: Essenza di Exurotus"] = {
146112,
},
["After Them!: Summon Lokra"] = {
146114,
},
["Evocazione: Essenza di Exurotus - Missile"] = {
146115,
},
["Assalto Missilistico"] = {
146119,
},
["Magnetic Crush Visual"] = {
146123,
},
["Dubbio Atroce"] = {
146124,
},
["Catching His Eye: Cordana Felsong at Cave Entrance Area Trigger Client-Side Scene"] = {
146129,
},
["Cosmetic - Fel Fire Channeling Omni"] = {
146130,
},
["Artiglio della Rabbia Ardente"] = {
146141,
146142,
},
["Hemet's Happy Hunting Grounds: Hemet Fires Grenade Launcher"] = {
146151,
},
["Cristallo Fogliatruce"] = {
146156,
146212,
},
["Tempesta Ombrale"] = {
146163,
146167,
146170,
},
["Catching His Eye: Event to Khadgar Aura Spacer"] = {
146165,
},
["Scatena la Furia"] = {
146168,
},
["Calcio della Gru Vorticoso"] = {
146180,
146182,
146185,
},
["Launch Task: Lighting the Way"] = {
146181,
},
["Ira dei Lanciascura"] = {
146184,
},
["Orgoglio Bestiale"] = {
146187,
},
["Eminenza"] = {
146189,
146190,
216255,
228729,
353584,
},
["Ominous Portents: Vial of Moonwater Blocking Aura"] = {
146192,
},
["Vigore di Niuzao"] = {
146193,
148010,
148958,
},
["Raffica di Xuen"] = {
146194,
146195,
147891,
148957,
149276,
452117,
452130,
452137,
},
["Shrouding Stones: Shrouding Stone Knockback on Open"] = {
146196,
},
["Essenza di Yu'lon"] = {
146197,
146198,
148008,
148954,
440835,
440836,
},
["Spirito di Chi-Ji"] = {
146199,
146200,
148009,
148956,
},
["Coniglietto Velenoso"] = {
146201,
},
["War Beast Killed"] = {
146203,
},
["Morso di Yu'lon"] = {
146218,
},
["Item - Spells Proc Crit"] = {
146219,
},
["Launch Quest Collect Karabor Axes"] = {
146224,
},
["Launch Quest Collect Karabor Weapons - JP3"] = {
146229,
},
["Launch Quest Deadly Bunnies"] = {
146231,
},
["Catching His Eye: Captured All-Seeing Eye's Chains"] = {
146234,
},
["Creazione Cintura"] = {
146236,
146259,
146268,
146276,
168682,
168705,
168718,
168731,
168744,
168757,
181719,
185216,
187906,
187918,
187926,
187934,
240417,
242854,
252887,
254631,
254632,
254633,
254778,
294412,
400676,
421766,
454413,
469455,
1270702,
},
["Creazione Stivali"] = {
146237,
146260,
146269,
146277,
168687,
168710,
168723,
168736,
168749,
168762,
181720,
185210,
187901,
187913,
187921,
187929,
240413,
242855,
252884,
254624,
254625,
254626,
254780,
294416,
400678,
421756,
454310,
469460,
1270713,
},
["Creazione Corazza"] = {
146238,
146261,
146270,
168688,
168711,
168724,
168737,
168750,
168763,
181722,
185209,
187900,
187912,
187920,
187928,
240412,
242856,
252891,
254641,
254642,
254645,
254775,
289093,
289094,
289095,
289145,
289146,
289147,
400668,
421761,
424326,
454408,
469461,
1270715,
},
["Creazione Guanti"] = {
146239,
146263,
146271,
146279,
168115,
168686,
168709,
168722,
168735,
168748,
168761,
181724,
185212,
187902,
187914,
187922,
187930,
240422,
242858,
252889,
254634,
254635,
254636,
254777,
294406,
400682,
421758,
454409,
469459,
1270712,
},
["Creazione Elmo"] = {
146240,
146264,
146272,
146280,
168685,
168708,
168721,
168734,
168747,
168760,
181725,
185213,
187903,
187915,
187923,
187931,
240414,
242859,
252895,
254646,
254648,
254649,
254783,
289097,
289098,
289099,
289148,
289150,
289151,
400665,
421763,
454410,
469458,
1270711,
},
["Creazione Gambiere"] = {
146241,
146265,
146273,
146281,
400671,
421764,
1270708,
},
["Creazione Spallacci"] = {
146242,
146266,
146274,
146282,
168683,
168706,
168719,
168732,
168745,
168758,
181731,
185215,
187905,
187917,
187925,
187933,
189834,
240416,
242863,
252893,
254637,
254638,
254639,
254773,
289027,
289090,
289092,
289142,
289143,
289144,
400673,
421765,
454412,
469456,
1270705,
},
["Creazione Bracciali"] = {
146243,
146267,
146275,
146283,
168084,
168712,
168725,
168738,
168751,
168764,
181721,
185205,
187899,
187911,
187919,
187927,
240411,
240433,
242842,
252890,
254617,
254622,
254623,
254776,
294418,
400674,
421760,
454414,
469454,
1270716,
},
["Creazione Anello"] = {
146244,
168103,
168681,
168704,
168717,
168730,
168743,
168756,
181730,
185217,
187907,
240418,
242862,
243301,
252883,
254781,
400686,
421773,
1270706,
},
["Oltraggio"] = {
146245,
253385,
261777,
},
["Creazione Mantello"] = {
146246,
168679,
168702,
168715,
168728,
168741,
168754,
181723,
185219,
187909,
240420,
242857,
252892,
254774,
294408,
400684,
421753,
1270714,
},
["Torretta Lanciamissili Sovraccaricata"] = {
146248,
},
["Sentiero dei Boccioli"] = {
146253,
146255,
146256,
146257,
},
["Assalti Fatali"] = {
146254,
},
["Moving Target: Summon Lokra"] = {
146258,
},
["Creazione Vesti"] = {
146278,
},
["Polline Velenoso"] = {
146284,
170901,
},
["Crudeltà"] = {
146285,
146293,
335070,
392931,
},
["Item - Proc Critical Strike"] = {
146286,
177071,
},
["Moving Target: Summon Makar"] = {
146287,
},
["Moving Target: Summon Asha"] = {
146288,
},
["Paralisi di Massa"] = {
146289,
},
["Polline Corrosivo"] = {
146290,
146291,
426390,
},
["Celerità Celestiale"] = {
146296,
},
["Shrouding Stones: Shrouding Stone Destroyed - Northern"] = {
146297,
},
["Shrouding Stones: Shrouding Stone Destroyed - Central"] = {
146301,
},
["Cosmetic - Moonbeam Blue State"] = {
146302,
},
["Fel Captive: Cancel Evl'ii Maintain Summon Aura"] = {
146303,
},
["Ominous Portents: Summon Vehicle"] = {
146304,
},
["Cosmetic - Moonbeam Blue State (scale x0.5)"] = {
146305,
},
["Trepidazione"] = {
146310,
},
["Maestria Celestiale"] = {
146312,
},
["Intelligenza Titanica"] = {
146314,
},
["Onestà Intellettuale"] = {
146319,
},
["Contemplazione Interiore"] = {
146323,
},
["Bersaglio Laser da Taglio"] = {
146325,
},
["Polline Soporifero"] = {
146328,
},
["Void Creature Summon Periodic Visual Effect"] = {
146334,
146336,
146337,
},
["Polline Paralizzante"] = {
146335,
},
["Polline Ipnotizzante"] = {
146340,
},
["Mina Strisciante Surriscaldata"] = {
146342,
},
["Manovre Difensive"] = {
146344,
},
["Raccolta Grano"] = {
146349,
206631,
209039,
413828,
},
["Polline Allucinogeno"] = {
146350,
146353,
},
["Arma del Vuoto"] = {
146351,
},
["Trasporto Grano"] = {
146357,
147336,
147337,
147338,
147339,
},
["Shadowmoon Valley - Karabor Temple - Orc Looter - JP3"] = {
146363,
},
["Deathdealer Turret Visual"] = {
146371,
},
["Bersaglio Laser"] = {
146372,
},
["Torretta della Morte"] = {
146373,
146374,
146375,
146376,
146377,
200846,
},
["Deathdealer Turret Control Periodic"] = {
146378,
},
["Evocazione: Torretta della Morte Disattivata"] = {
146381,
},
["Interrogatorio Demoniaco"] = {
146382,
188048,
189730,
},
["5.4 - Cooking - Noodle Cart - Lin Chao-Wei - Spawn Spell"] = {
146383,
},
["Nutrimento Senza Tempo"] = {
146385,
146426,
146492,
146493,
},
["Emote State - Bow"] = {
146388,
},
["Tatticismo"] = {
146395,
184783,
199854,
},
["Attesa Cliente"] = {
146396,
147457,
},
["Finale Leggendario"] = {
146397,
146816,
},
["Selezione Posto"] = {
146398,
},
["Posto Disponibile"] = {
146399,
},
["Impostazioni Gioco"] = {
146403,
},
["Apparizione Posto"] = {
146405,
},
["Evocazione: Cinghiospino"] = {
146407,
},
["Schiacciamento dell'Elekk"] = {
146410,
151110,
},
["Thunderfall: Summon Lokra Guardian"] = {
146412,
},
["Thunderfall: Lokra Guardian"] = {
146413,
},
["Assalto Kata"] = {
146415,
146416,
},
["Evocazione: Torretta della Morte Attivata"] = {
146418,
},
["Fiala di Acqua Lunare"] = {
146419,
},
["Scritti di Elune"] = {
146420,
},
["Preparazione Zuppa"] = {
146421,
146422,
146423,
},
["Chioschio degli Spaghetti"] = {
146424,
},
["Inizio Lavoro"] = {
146425,
147574,
455055,
460809,
460922,
1224372,
},
["Essenza di Irathion"] = {
146428,
},
["Battle Pet - Spectral"] = {
146429,
},
["Ritorno in Coda"] = {
146434,
},
["Ominous Portents: Moon Water Stacks"] = {
146435,
},
["Ominous Portents: Scripture Activator"] = {
146439,
},
["Drill-hand Visual"] = {
146447,
173111,
},
["In Attesa del Cibo"] = {
146448,
147408,
},
["Consegna Zuppa"] = {
146449,
},
["Ambra Risonante"] = {
146452,
146454,
146455,
146499,
146502,
},
["Carica della Trivella"] = {
146456,
146459,
146460,
146461,
},
["Rimozione Coda"] = {
146467,
},
["Ominous Portents: Master Aura"] = {
146468,
},
["Trivellazione Tempestosa"] = {
146469,
146470,
146476,
146479,
},
["Consumo Zuppa di Spaghetti di Riso"] = {
146472,
},
["Consumo Zuppa di Spaghetti di Riso del Drago"] = {
146473,
},
["Consumo Zuppa di Spaghetti di Riso del Tesoro"] = {
146474,
},
["Ascesa Oscura"] = {
146480,
146543,
},
["Folgore della Fenditura"] = {
146481,
},
["Ominous Portents: Scripture 1"] = {
146482,
},
["Ominous Portents: Scripture 2"] = {
146483,
},
["Ominous Portents: Scripture 3-4"] = {
146484,
},
["Ominous Portents: Summon the All-Seeing Eye"] = {
146485,
},
["Launch Quest Kill the Icewind Ogres (JP3)"] = {
146486,
},
["Assedio Cancello"] = {
146487,
},
["Spore Infuocate"] = {
146494,
},
["Guardia di Folletti"] = {
146495,
146496,
},
["Impaziente"] = {
146497,
422415,
422417,
422430,
422432,
},
["Parassita d'Ambra"] = {
146501,
},
["In Attesa in Coda"] = {
146506,
147401,
},
["Ritorno dall'Oscurità"] = {
146510,
244676,
},
["Score Me"] = {
146514,
},
["Punteggio"] = {
146515,
253689,
376285,
},
["Deselezione dei Clienti"] = {
146519,
},
["Rimozione Cibo"] = {
146521,
},
["Vilvomito"] = {
146523,
198446,
198499,
198502,
},
["Karabor Preparation Client Scene"] = {
146524,
},
["Ominous Portents: Scripture 5"] = {
146525,
},
["Indigestione"] = {
146526,
200913,
200914,
200958,
260793,
315215,
},
["Tempo Zuppa"] = {
146528,
},
["Vivisezione"] = {
146534,
},
["Assalto Annientante"] = {
146537,
180256,
180260,
183502,
187170,
201519,
274587,
274588,
},
["Attack Me"] = {
146539,
150425,
153324,
209879,
},
["Thrall Chain 01"] = {
146544,
},
["Thrall Chain 02"] = {
146545,
},
["Fase Lunare: Buio"] = {
146546,
},
["Fase Lunare: Luce"] = {
146547,
},
["Fase Lunare"] = {
146548,
146549,
},
["Thrall Chain 03"] = {
146551,
},
["Thrall Chain 04"] = {
146552,
},
["Thrall Chain 05"] = {
146553,
},
["Thrall Chain 06"] = {
146554,
},
["Tamburi della Rabbia"] = {
146555,
146613,
},
["Pensieri Congelati"] = {
146557,
},
["Cloak Transformation Spell 01"] = {
146560,
},
["Rocket Pack Visual"] = {
146561,
},
["Cloak Transformation Spell 02"] = {
146562,
},
["Cloak Transformation Spell 03"] = {
146563,
},
["Cloak Transformation Spell 04"] = {
146564,
},
["Cloak Transformation Spell 05"] = {
146565,
},
["Cloak Transformation Spell 06"] = {
146566,
},
["Lama Fogliatruce"] = {
146567,
},
["Reverse Cast 1 Damage"] = {
146568,
146569,
158906,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Kor'kron Cosmetic (Dead)"] = {
146587,
},
["Chiave Universale"] = {
146589,
148153,
153491,
296601,
1223075,
1237238,
},
["Sfera del Vuoto"] = {
146591,
154081,
271701,
271702,
271752,
1308085,
},
["Guisarma del Vuoto"] = {
146593,
},
["Ombre Sferzanti"] = {
146598,
403528,
403781,
403833,
403846,
407699,
},
["Lama del Vuoto"] = {
146601,
455195,
1241285,
1245412,
1245414,
},
["Taglio del Vuoto"] = {
146602,
146603,
165674,
165677,
458090,
1229037,
},
["Birra di Frumento Fuoriuscita"] = {
146604,
},
["Esplosione Arcuata"] = {
146607,
146609,
146612,
146637,
389082,
389097,
390597,
},
["Catching His Eye: Quest Abandon"] = {
146608,
},
["Pugnali del Vuoto"] = {
146610,
},
["Shadowmoonwell: Quest Completion"] = {
146611,
},
["Fiera da Guerra Malvagia Kaldorei"] = {
146615,
},
["Cavallo da Guerra Scheletrico Malvagio"] = {
146622,
},
["Essence of Wrathion (Aura)"] = {
146624,
},
["Aculeo del Vuoto"] = {
146626,
146627,
147113,
373279,
383896,
396895,
420495,
1246215,
},
["Evocazione: Presenza del Vuoto"] = {
146630,
212870,
309544,
},
["Potenziamento della Presenza del Vuoto"] = {
146632,
},
["Danza d'Ombra"] = {
146636,
},
["Medaglione della Tenacia Artigianale del Gladiatore Malevolo"] = {
146638,
},
["Shadowmoonwell: Moonwell State Visual"] = {
146647,
},
["Glifo - Scheletro"] = {
146652,
148266,
},
["Cosmetic - Chains to Draenor Wolf (Above Base -> Below Chest Blood Front)"] = {
146658,
},
["Glifo - Evaporazione"] = {
146662,
148271,
},
["Totem del Vuoto"] = {
146667,
146668,
146669,
146670,
147000,
170651,
170653,
170654,
170655,
170656,
170659,
176274,
},
["Totem del Vuoto Passivo"] = {
146671,
},
["Sferzata del Vuoto"] = {
146676,
147110,
160698,
201680,
265231,
265264,
265268,
267963,
309698,
309702,
309713,
312690,
317290,
317291,
319241,
1252436,
1252437,
1252438,
1252828,
1255434,
1282665,
1287943,
1287944,
1287945,
1287946,
},
["Kron'mar: Karg Torturer Dies"] = {
146678,
},
["Lancio Mina a Spuntoni"] = {
146681,
},
["Bersaglio Pistola Laser"] = {
146683,
146684,
},
["Restart Scenario"] = {
146685,
},
["Sorvolo"] = {
146687,
146693,
146694,
146698,
146699,
146700,
146702,
191465,
},
["Attacco Sorvolante"] = {
146689,
},
["Scintilla Instabile"] = {
146696,
146803,
146820,
146824,
390690,
},
["Fossa Senza Fondo"] = {
146701,
146703,
146705,
146793,
},
["Risata Avvilente"] = {
146707,
},
["Schianto del Vuoto"] = {
146713,
146714,
153296,
153297,
194266,
282395,
282398,
282403,
282405,
282407,
282409,
282413,
282416,
282417,
282418,
282419,
285408,
285409,
285410,
285411,
285412,
285413,
285414,
285415,
285416,
285417,
285418,
292962,
292965,
293967,
293968,
293969,
418318,
418350,
1251754,
1258838,
1260207,
},
["Lancio dell'Ascia di Lokra"] = {
146723,
154411,
},
["Cosmetic - Arcane Force Shield (Yellow 5x)"] = {
146724,
},
["Kron'mar: Force-Cast Karg Torturer Dies"] = {
146730,
},
["Monument Visual"] = {
146731,
},
["Stendardo di Guerra"] = {
146735,
146736,
147176,
147328,
159964,
236320,
236321,
236435,
236437,
236438,
236439,
270477,
},
["Void Wolf Aura"] = {
146737,
},
["Sparami!"] = {
146745,
376167,
},
["Monument Clean Up"] = {
146746,
},
["Thunderfall: Summon Karg Rescued Actor"] = {
146749,
},
["Thunderfall: Summon Karg Guardian"] = {
146766,
},
["Chiamata dello Spaccaossa"] = {
146769,
146775,
146778,
146780,
},
["Thunderfall: Karg Guardian"] = {
146777,
},
["Evocazione: Terrore dell'Ombra"] = {
146796,
155850,
},
["Spaccacrani"] = {
146797,
146848,
398749,
462686,
},
["Thunderfall: Torash Objective Complete"] = {
146800,
},
["Permanent Feign Death -Wolf Carry- JP3"] = {
146811,
},
["A Curse Upon the Woods: Cosmetic Tentacles for Cursed Wolf"] = {
146813,
},
["Aura d'Orgoglio"] = {
146817,
146818,
},
["Scintilla Fulminante"] = {
146821,
470092,
},
["Cursed Wolf: On Death or Combat Return"] = {
146838,
},
["Ogre holding Wolf ( JP3)"] = {
146841,
},
["Fendente Frantumante"] = {
146849,
},
["Kron'mar: Dead w/ Throwing Axe"] = {
146851,
},
["Kron'mar: See Karg Torturer Dead"] = {
146858,
},
["Taglio Sanguinante"] = {
146863,
147262,
147263,
147264,
147265,
184382,
465213,
1263527,
},
["Passo d'Ombra"] = {
146864,
150470,
171126,
232060,
259632,
},
["Assalto d'Ombra"] = {
146868,
146872,
185438,
202821,
231718,
235845,
238499,
245623,
312845,
313928,
345121,
429003,
429006,
429008,
1269336,
1269676,
},
["Cosmetic - Shrink 99% - Until Cancelled - Always Allow - DND"] = {
146870,
},
["Thunderfall: Summon Nerok Guardian"] = {
146871,
},
["Thunderfall: Nerok Guardian"] = {
146873,
},
["Rabbia Ferina"] = {
146874,
273623,
286357,
286358,
1249661,
},
["Lancio Farina"] = {
146886,
},
["Immaturo"] = {
146887,
},
["Evocazione: Kunchong Immaturo"] = {
146890,
},
["Evocazione: Kunchong Affamato"] = {
146891,
},
["Soul Shards of Summoning: Light Beam"] = {
146894,
},
["Esplosione di Farina"] = {
146895,
},
["Adam's Ribbon Bug"] = {
146900,
},
["Lame Velenifere"] = {
146902,
},
["Telescopio"] = {
146903,
146909,
146910,
146911,
146912,
146913,
147230,
147381,
262636,
},
["Void Wolf Death Aura"] = {
146907,
},
["Lento e Inesorabile"] = {
146908,
},
["Cosmetic - Chains v2 (Base --> Special 1)"] = {
146914,
},
["Trappola per l'Anima di Gul'dan"] = {
146915,
},
["See Celestials at Tree"] = {
146917,
},
["Pizzico di Spezie"] = {
146918,
146919,
147146,
147152,
},
["Spawn"] = {
146920,
182569,
209366,
209377,
209396,
237834,
272000,
272048,
272943,
273011,
274184,
276853,
281864,
281865,
319739,
336565,
336589,
343544,
343545,
344586,
345664,
350613,
350662,
350663,
350664,
350666,
350668,
350669,
350670,
351347,
351610,
351616,
369511,
462125,
1232899,
},
["Lingotto di Trillio Bilanciato Efficiente"] = {
146921,
},
["Pelle Magnifica Indurita Efficiente"] = {
146923,
},
["Tessuto Celestiale (Efficiente)"] = {
146925,
},
["Eco di Y'shaarj"] = {
146926,
},
["Mucchio di Libri"] = {
146928,
},
["Elisir della Saggezza Duraturo"] = {
146929,
146939,
},
["Schiuma Puzzolente"] = {
146940,
148584,
148585,
148586,
},
["Frostfire Ridge - Grimfrost Garrison - Wounded Ogre - JP3"] = {
146942,
},
["Generazione Melma"] = {
146944,
146949,
147141,
147166,
},
["Revoca della Luce"] = {
146956,
},
["Glifo - Colonna di Luce"] = {
146959,
148064,
148274,
},
["Phase Three De-Transform"] = {
146966,
146967,
147608,
147893,
148806,
},
["Phase 3 De-Transform Missile"] = {
146972,
},
["Glifo - Mastro d'Armi"] = {
146974,
148292,
},
["Glifo - Elementale Indomabile"] = {
146976,
148270,
},
["Eco di Y'shaarj: Rimozione"] = {
146980,
},
["Eletti dei Klaxxi"] = {
146983,
},
["Ingresso nel Regno di Garrosh"] = {
146984,
146985,
},
["Phase Four Transform"] = {
146987,
},
["Instakill Ooze"] = {
146990,
},
["Fiamme di Galakrond"] = {
146991,
146992,
147029,
147068,
148778,
},
["Fendente Seghettato"] = {
146995,
236975,
445492,
},
["Frostfire Ridge - Grimfrost Garrison- JP3 Summon Dead Orc - JP3"] = {
146997,
},
["Cosmetic - Chains v2 (Base --> Breath)"] = {
146998,
},
["Gul'var Chain Victim: Fel Chain to Right Foot"] = {
147001,
},
["Forgiatura Trappola"] = {
147002,
},
["Cave-in: Summon Treasure"] = {
147005,
},
["Forging the Soul Trap: Forging Gul'dan's Soul Trap 02"] = {
147006,
},
["Cave-in: Summon Spelurk"] = {
147008,
},
["Manifestazione di Rabbia"] = {
147011,
147013,
147035,
},
["Cave-in: Summon Canh Silentsky"] = {
147016,
},
["Tesoro di Canh"] = {
147020,
},
["Acque Impetuose"] = {
147023,
147185,
147213,
149164,
197228,
219914,
219915,
415158,
431623,
},
["Furia di Razzi"] = {
147026,
147027,
147030,
147031,
},
["Esplosione Frondosa"] = {
147037,
},
["Fiamma Berserker"] = {
147038,
147588,
},
["Fiamme Pulsanti"] = {
147042,
147043,
370410,
437965,
},
["Evocazione: Tomba"] = {
147044,
},
["Comunione Oscura"] = {
147045,
153153,
153164,
200805,
200809,
211722,
211723,
213971,
326794,
326802,
326806,
326822,
326832,
356021,
1263416,
},
["Lancio Pirostella Instabile"] = {
147047,
},
["Cratere Pirostella"] = {
147048,
},
["Lancio Pirostella"] = {
147053,
172349,
},
["Glifo - Inno Ispirato"] = {
147065,
147072,
148278,
},
["Flusso Impetuoso"] = {
147074,
394525,
394530,
},
["Ooze Killing Trigger"] = {
147077,
},
["General Trigger 2"] = {
147081,
258228,
259315,
262846,
275070,
298283,
316926,
},
["Residuo di Sha Inferiore"] = {
147083,
},
["Arma Massiccia"] = {
147085,
147086,
},
["Folgore del Vuoto"] = {
147089,
165702,
1246862,
},
["Dardo d'Argilla Vivente"] = {
147092,
149170,
},
["Start Siege Engineer Wing Intro"] = {
147094,
148571,
},
["Schianto di Magma"] = {
147097,
147101,
151386,
151387,
465065,
465067,
465068,
465321,
},
["Centrifuge NYI"] = {
147098,
147099,
},
["Fendente di Terra"] = {
147103,
174769,
184027,
},
["Dardo di Pietra"] = {
147104,
149368,
149369,
151018,
151019,
164592,
166585,
169730,
186269,
209910,
213516,
219091,
300439,
308875,
316836,
360569,
369399,
411958,
412285,
416254,
416256,
416257,
416258,
429422,
},
["Ordine Imperiale"] = {
147106,
},
["Scudo di Pietra"] = {
147107,
175163,
175164,
220631,
424893,
},
["Oscurità Nascente"] = {
147108,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["Rottura Bottiglia"] = {
147111,
147114,
},
["Frantumazione Scudo di Pietra"] = {
147112,
},
["Pilastro di Lava"] = {
147115,
147116,
},
["Brama di Sangue Primordiale"] = {
147118,
173526,
174561,
},
["Viso"] = {
147119,
},
["Ping Bottle"] = {
147121,
},
["Brillo"] = {
147124,
},
["Evocazione: Sylene"] = {
147128,
},
["Dread Ship Cosmetic"] = {
147137,
},
["Launch Quest Free the Frostwolves (JP3)"] = {
147142,
},
["Pirostella Instabile"] = {
147148,
147173,
147177,
147179,
},
["Urlo di Irathion"] = {
147149,
},
["Shadowmoon Glider Blaster Test"] = {
147150,
147151,
},
["Residuo Purificato Inferiore"] = {
147155,
},
["Fame da Lupi"] = {
147159,
},
["Health Watcher"] = {
147163,
},
["Why Do We Fight?"] = {
147165,
},
["See Wrathion Tantrum"] = {
147168,
},
["Onde Dirompenti"] = {
147169,
186540,
186543,
228853,
228869,
302622,
302623,
417365,
1253090,
},
["Canzone Penetrante"] = {
147170,
},
["Playful Water Toss"] = {
147171,
},
["The Tree of New Seasons"] = {
147172,
},
["Tainted Wolf in Gul'var: Chains"] = {
147174,
},
["Teleport Player to Tree"] = {
147175,
},
["Zona del Vortice N"] = {
147178,
},
["5.4 Cooking - Noodle Cart - Noodle Time - Stand Spawn"] = {
147180,
},
["Zona del Vortice NE"] = {
147181,
},
["Zona del Vortice NO"] = {
147182,
},
["Zona del Vortice"] = {
147184,
},
["Fenditura di Corruzione"] = {
147186,
147199,
147205,
147210,
147211,
},
["Richiamo Cannoniera"] = {
147187,
},
["Zona del Vortice SE"] = {
147189,
},
["Zona del Vortice SO"] = {
147191,
},
["Noodle Time Intro"] = {
147197,
},
["Cosmetic - Shadow Fissure (3x)"] = {
147212,
},
["Safe Passage: Summon Archmage Khadgar Outside Throm'var"] = {
147219,
},
["What Must Be Done: Play Burial Scene"] = {
147222,
},
["Libro delle Ere"] = {
147226,
},
["Saggezza delle Ere"] = {
147227,
147228,
243877,
441167,
},
["Attivazione Riquadro Unità"] = {
147233,
177629,
177630,
177631,
178310,
178311,
220669,
},
["Esplosione Maligna"] = {
147235,
},
["Potere Maligno"] = {
147236,
},
["Coalesce"] = {
147267,
147268,
147269,
147270,
147271,
147272,
147273,
147274,
},
["Nubetruce"] = {
147277,
},
["Elmo della Famiglia Nube Truce"] = {
147278,
},
["Protezione Spirituale"] = {
147279,
1294330,
1305071,
1306737,
},
["Saggezza Eterna"] = {
147280,
},
["Fermezza di Niuzao"] = {
147281,
264022,
264023,
440832,
440838,
},
["Saggezza di Yu'lon"] = {
147282,
},
["Speranza di Chi-Ji"] = {
147283,
},
["Forza di Xuen"] = {
147284,
195267,
},
["Sacrificio Ardente di Ordos"] = {
147285,
},
["Avvio Sfida"] = {
147286,
166508,
},
["Globulo d'Ambra Instabile"] = {
147287,
147292,
},
["Zanna Enorme"] = {
147288,
147289,
147290,
147291,
167429,
},
["Summon Fading Breath"] = {
147295,
147296,
},
["Wastes Rockworm: Submerge Aura"] = {
147298,
},
["Comsetic - Attack Unarmed w/Breath Blood Impact"] = {
147299,
},
["Garrosh Finale - Horde"] = {
147301,
147314,
147329,
149978,
},
["Garrosh Finale - Alliance"] = {
147302,
147331,
147332,
149979,
},
["test - hw"] = {
147303,
},
["Piuma Ariosa"] = {
147306,
148521,
},
["Canzone Curativa"] = {
147309,
},
["Colpo di Lava"] = {
147311,
},
["Strip See Invis - TONG"] = {
147315,
},
["Esplosione di Fiammata di Gloria"] = {
147316,
149332,
},
["In a Tower"] = {
147317,
},
["Ping Tong"] = {
147318,
},
["Paura Devastante"] = {
147319,
147320,
147324,
147325,
147326,
147327,
257930,
260982,
},
["Riquadro Selezione"] = {
147330,
},
["Cosmetic - Green Cat Mark State"] = {
147334,
},
["Spruzzo Furioso"] = {
147335,
},
["Disperazione Suprema"] = {
147341,
147342,
},
["Fardello dell'Eternità"] = {
147343,
},
["Pioggia Alcolica Puzzolente"] = {
147346,
147347,
147348,
},
["Agilità Senza Tempo"] = {
147355,
},
["Ping Tong 02"] = {
147356,
},
["Intelletto Senza Tempo"] = {
147357,
},
["Trasformazione del Glifo dell'Elementale dell'Acqua"] = {
147358,
},
["Forza Senza Tempo"] = {
147359,
},
["Tray Flip"] = {
147360,
},
["Tempra Senza Tempo"] = {
147361,
},
["Reverse Mirror Image Aura"] = {
147366,
},
["Mastro d'Armi"] = {
147367,
148114,
193536,
193537,
},
["Pelo Duro"] = {
147368,
},
["Cosmetic - Tiger Cloak"] = {
147375,
},
["Cosmetic - Crane Cloak"] = {
147376,
},
["Cosmetic - Dragon Cloak"] = {
147377,
},
["Cosmetic - Ox Cloak"] = {
147378,
},
["Spossatezza"] = {
147383,
172140,
},
["Fenditura Collassante"] = {
147388,
210688,
210750,
306987,
},
["The Sleeper Has Awakened: Ground Rumble Controller"] = {
147397,
},
["The Sleeper Has Awakened: Ground Rumble Effect"] = {
147399,
},
["Boccone"] = {
147400,
301234,
332656,
335863,
340631,
346861,
466308,
},
["Elisir degli Spiriti Erranti"] = {
147402,
147403,
147405,
147406,
147407,
147409,
147410,
147411,
147412,
},
["Gloria dei Naaru"] = {
147414,
147428,
147432,
147443,
147491,
147504,
149805,
},
["Amante della Natura"] = {
147420,
1287960,
},
["Creazione Elmo di Classe"] = {
147433,
147434,
147435,
},
["Eye Need That: Ogzor's Soul Ribbons"] = {
147436,
},
["Sangue di Y'shaarj"] = {
147437,
147554,
},
["Scoppiatore di Bolle"] = {
147445,
},
["Dardo di Fuocospirito"] = {
147446,
},
["Colpo Doloroso"] = {
147447,
261823,
},
["Assalto della Fiamma Spiritica"] = {
147448,
},
["The Crumble Bundle"] = {
147453,
},
["The Crumble Bundle - Clean-Up"] = {
147455,
},
["Assalto di Giadafulgida"] = {
147456,
},
["Stop the Flow: Summoning Circle Explosion"] = {
147460,
},
["Desecration of the Dead: Summon Fel Wolf Visual"] = {
147461,
},
["Stop the Flow: Summoning Circle Soul Ribbons Effect"] = {
147462,
},
["Indicatore di Raggio Minaccia"] = {
147466,
},
["Shrouding Stones: Shrouding Stone Destroyed - Southern"] = {
147474,
},
["Rugiada del Mattino Eterno"] = {
147476,
147482,
},
["Fendente Abbatti-giganti"] = {
147477,
},
["Gul'var Chain Victim: Fel Chain to Left Hand"] = {
147480,
},
["Healing Rain Visual"] = {
147490,
383343,
383345,
},
["Vuoto Spettrale"] = {
147495,
},
["Prova Superata"] = {
147499,
207918,
},
["Cosmetic - Burrow Earth Brown Missile V2 State"] = {
147505,
},
["Stendardo da Battaglia dei Lupi Bianchi"] = {
147507,
148884,
},
["The Sleeper Has Awakened: Cho'gall Area Trigger 2 Dummy to Cho'gall"] = {
147508,
},
["Torrente di Magma"] = {
147524,
147755,
147774,
},
["Carica di Profondità"] = {
147529,
147594,
147599,
182706,
182707,
182708,
182709,
207002,
207003,
207040,
289036,
309021,
},
["Zanna di Goren"] = {
147530,
},
["Set Health Random"] = {
147532,
},
["Assalto di Zanna"] = {
147533,
1301405,
},
["Evocazione: Vendicatrice Erryl"] = {
147548,
},
["Vincolo della Terra"] = {
147549,
},
["Test Flak Cannon"] = {
147550,
},
["Ira Somma"] = {
147562,
},
["Adorazione del Sole"] = {
147565,
},
["Evocazione: Sangue di Y'shaarj"] = {
147566,
147567,
},
["Assalto d'Abbattimento"] = {
147580,
},
["Ping Self 02"] = {
147593,
},
["Corvotonante"] = {
147595,
},
["Shadowmoon Intro: Rope Visual"] = {
147596,
},
["Apertura Cassa d'Armature"] = {
147597,
148099,
148103,
148104,
},
["Sacchettino di Monete Senza Tempo"] = {
147598,
},
["Bouncer"] = {
147602,
243596,
244202,
},
["Apertura Tesoro Sommerso"] = {
147604,
},
["Demolitore"] = {
147606,
147607,
147609,
147662,
147906,
147952,
148143,
148144,
148145,
180867,
215569,
215570,
},
["Esplosione Fiamma Berserker"] = {
147611,
},
["Arpione Improvvisato"] = {
147612,
207231,
},
["Correre Fa Schifo"] = {
147614,
147615,
},
["Mod Speed -80%"] = {
147616,
},
["Mod Damage Done 100%"] = {
147617,
},
["Potere del Gelo"] = {
147620,
192055,
287459,
321992,
},
["Timer Visual - 30"] = {
147621,
},
["Timer Visual - 25"] = {
147622,
},
["Timer Visual - 20"] = {
147623,
},
["Timer Visual - 16"] = {
147624,
},
["Placca Pressurizzata"] = {
147626,
147639,
193274,
197157,
},
["Gwarrr!"] = {
147628,
},
["Trofeo dell'Ammazzagiganti"] = {
147630,
147750,
147751,
147753,
},
["Elmetto da Immersione Maledetto"] = {
147636,
},
["Birrafuria degli Ogre"] = {
147637,
147663,
},
["Turbine Mietitore"] = {
147642,
170325,
171537,
},
["Elmetto da Sgobbone Maledetto"] = {
147643,
},
["Mietitore"] = {
147644,
391260,
436749,
436757,
436759,
436762,
1245040,
1245041,
1245042,
1245043,
1250845,
1250846,
1250847,
1250848,
1295754,
},
["Presa di Y'shaarj"] = {
147647,
147648,
},
["Balzo Difensivo"] = {
147650,
218953,
},
["Spazzata Superiore"] = {
147652,
147653,
174776,
},
["Pelle Tossica"] = {
147654,
},
["Tossina della Rana Famelica"] = {
147655,
147656,
},
["Cristallo d'Argonite Attivo"] = {
147660,
},
["Gul'var Chain Victim: Fel Chain to Left Foot"] = {
147664,
},
["Cosmetic - Chains (Base to Right Foot)"] = {
147667,
},
["Vignette - Ancient Ancestor Master"] = {
147668,
},
["Vignette - Ancient Ancestor - Send Event"] = {
147670,
},
["Cosmetic - Chains (Base to Wrist)"] = {
147671,
},
["Gul'var Chain Victim: Fel Chain to Right Hand"] = {
147675,
},
["Abbraccio dell'Eternità"] = {
147676,
147677,
147678,
147686,
147687,
},
["All is Revealed: Play Scene"] = {
147679,
},
["Leva di Rilascio Chiusa"] = {
147680,
},
["Giuramento di Protezione"] = {
147682,
},
["Scudo Difensivo"] = {
147689,
201319,
},
["Leva di Rilascio Aperta"] = {
147692,
},
["Cosmetic - Chains v2 Heavy Snow (Base --> Left Hand)"] = {
147693,
},
["Cosmetic - Chains v2 Heavy Snow (Base --> Right Hand)"] = {
147695,
},
["Area Trigger Teleport"] = {
147700,
248409,
248410,
254052,
},
["Carica Ardente"] = {
147704,
157347,
157402,
175377,
},
["Pioggia di Rane"] = {
147709,
147745,
},
["Cloak Reveal - Xuen"] = {
147710,
},
["Maledizione del Veleno"] = {
147711,
},
["Furia della Fiamma Nera"] = {
147717,
},
["Legendary Music 1"] = {
147718,
},
["Legendary Music 2"] = {
147719,
},
["Legendary Music 3"] = {
147721,
},
["Fiamme Cadenti"] = {
147723,
147724,
147725,
147726,
},
["Crunches"] = {
147727,
},
["Testa Mozzata di Scagliacremisi"] = {
147728,
},
["Test Beam 2"] = {
147729,
},
["Jeremy's Test Spell Five"] = {
147730,
},
["Esplosione Potere Maligno"] = {
147733,
},
["All is Revealed: Client-Side Scene Complete 01"] = {
147734,
},
["Pietra della Memoria"] = {
147737,
147738,
147742,
147743,
166944,
166950,
166958,
166960,
},
["Potere Vincolato di Y'shaarj"] = {
147754,
},
["Cosmetic - Legendary Cloak Effect"] = {
147761,
},
["Cloak Reveal - Nuizhao"] = {
147764,
},
["Cloak Reveal - Chiji"] = {
147766,
},
["Cloak Reveal - Yulon"] = {
147768,
},
["Nebbie Curative"] = {
147769,
},
["Cloak Reveal"] = {
147771,
},
["Break the Circle: Task Launcher"] = {
147773,
},
["Glifo - Spirito Sha"] = {
147776,
148276,
},
["Rapide Senza Tempo"] = {
147782,
147802,
147806,
147809,
147920,
147936,
147937,
147938,
147939,
147940,
147941,
147942,
147944,
147945,
},
["Glifo - Raptor Spirituali"] = {
147783,
148281,
},
["Glifo - Presenze Ancestrali"] = {
147784,
148282,
},
["See Wrathion's Flunkies in Tavern"] = {
147793,
},
["See Wrathion's Looted Hoard in Tavern"] = {
147795,
},
["Dummy Trap Spell"] = {
147796,
},
["Stato Gelato"] = {
147801,
},
["Nube Torbida"] = {
147805,
147807,
},
["Fenditura del Tempo"] = {
147812,
147840,
409045,
},
["Tempesta di Boccioli"] = {
147827,
147828,
147829,
},
["Attack Thrall"] = {
147831,
},
["Asfissia Acquatica"] = {
147834,
},
["Burn Frostwolf Bodies (Self)"] = {
147835,
},
["Fauci Rigettanti"] = {
147843,
147844,
},
["The Master of Disguise: Hat 1"] = {
147860,
},
["Karabor Scene - Draenei Attack Tank 01"] = {
147862,
},
["Bomba Adrenalinica"] = {
147868,
147871,
147876,
147877,
},
["The Master of Disguise: Hat 2"] = {
147869,
},
["The Master of Disguise: Hat 3"] = {
147870,
149364,
},
["The Master of Disguise: Hat 4"] = {
147872,
},
["The Master of Disguise: Hat 5"] = {
147873,
},
["Incandescente"] = {
147885,
},
["End Area Aura"] = {
147890,
},
["Attacco Garrosh"] = {
147892,
},
["Dardo di Rubino"] = {
147896,
},
["Bomba Più Complicata del Mondo"] = {
147897,
147916,
},
["Glifo - Apparenze Coese"] = {
147898,
},
["Difesa Contro Thrall"] = {
147899,
},
["Trasformazione Raptor"] = {
147908,
224845,
},
["Ancestor Visual"] = {
147943,
},
["Wrecking Ball Visual"] = {
147946,
},
["Scheletro"] = {
147963,
306811,
306813,
},
["Elementale Indomabile"] = {
147970,
},
["Colonna di Luce"] = {
147974,
1258597,
},
["Frenesia Vampirica"] = {
147977,
147978,
147980,
147981,
},
["Despawn Spirit Cat"] = {
147982,
},
["Runa dell'Ascendenza"] = {
147983,
},
["Fermatempo di Bronzo"] = {
147985,
147988,
},
["Utilizzo Leva"] = {
147986,
195273,
353090,
},
["Riot"] = {
147989,
},
["Tiro di Fucile"] = {
147990,
148309,
153974,
159085,
170121,
174412,
},
["Tiro Fragoroso"] = {
147991,
279507,
280473,
280476,
},
["Room is Upset"] = {
147992,
},
["Room is Less Upset"] = {
147993,
},
["Kill Jailers"] = {
147994,
},
["Interruzione Canalizzazione"] = {
147995,
171413,
},
["Evocazione: Golem del Nucleo di Fiamme"] = {
148001,
},
["Pirosfera Superiore"] = {
148002,
203286,
255998,
295231,
450421,
},
["Colpo Fiammeggiante"] = {
148003,
},
["Evocazione: Fornace Eterna"] = {
148004,
},
["Fuoco di Fornace"] = {
148005,
},
["Frammenti di Ghiaccio"] = {
148012,
148013,
148014,
148015,
148016,
148017,
148018,
148019,
148020,
148021,
148022,
148023,
198543,
198545,
205473,
214124,
214125,
214126,
214127,
214130,
214752,
214753,
214754,
214755,
214756,
1246832,
},
["Evocazione: Nave Fantasma Vazuvius"] = {
148026,
},
["Carica dell'Albatros"] = {
148027,
},
["Albatross Ride Trigger"] = {
148028,
},
["Urlo Stridente"] = {
148029,
236594,
260409,
265534,
},
["Schiantato"] = {
148030,
305464,
325136,
},
["Barriera della Fede"] = {
148039,
388536,
395180,
},
["Sacred Shield Overridde (Holy)"] = {
148040,
},
["Scherzo"] = {
148041,
148042,
188368,
},
["Spiritello Fogliacinerea"] = {
148046,
},
["Cucciolo di Gru Azzurra"] = {
148047,
},
["Robobomba di Miccianera"] = {
148049,
},
["Goccia di Rubino"] = {
148050,
},
["Tarassaco Giocherellone"] = {
148051,
},
["Cucciolo di Serpente della Morte"] = {
148052,
},
["Possesso Ratto"] = {
148057,
},
["Lacrima di Y'shaarj"] = {
148058,
},
["Shaolino Viscido"] = {
148059,
},
["Danzatore Giadanube"] = {
148060,
},
["Kovok"] = {
148061,
},
["Fiamma Inquietante"] = {
148062,
148551,
},
["Elementale Alcolico Puzzolente"] = {
148063,
},
["Falena del Cielo Fatuo"] = {
148065,
},
["Granchio Spinartiglio"] = {
148066,
},
["Ranetta Famelica"] = {
148067,
},
["Falena Alacinerea"] = {
148068,
},
["Falena Verardente"] = {
148069,
},
["Spirito Sha"] = {
148071,
},
["Malnutrito"] = {
148072,
},
["Inno Ispirato"] = {
148074,
},
["Lapide Maledetta"] = {
148078,
},
["Raptor Spirituali"] = {
148079,
},
["Presenze Ancestrali"] = {
148080,
},
["Nebulizzazione Curativa"] = {
148085,
},
["Scheletro Pirata Fantasma"] = {
148086,
},
["Guinzaglio di Cucciolo di Lupo"] = {
148089,
},
["Evocazione: Visuale Difettosa"] = {
148093,
},
["Cosmetic - Flies (Base, Forward/Up 0.5 yds)"] = {
148094,
},
["Elmion Elementale"] = {
148098,
148101,
},
["Ogre Carrying Logs"] = {
148102,
},
["Evocazione: Elmion Elementale"] = {
148118,
},
["Forza della Torre"] = {
148119,
148120,
148207,
},
["Cosmetic - Chains (Base to Right Hand)"] = {
148123,
},
["Cosmetic - Chains (Base to Left Hand)"] = {
148124,
},
["Finding Your Center: Quest Abandon"] = {
148125,
},
["The Golden Dream: Summon Outro Bunny"] = {
148126,
},
["Axed"] = {
148127,
148436,
149676,
149677,
},
["A Timeless Question Kill Credit"] = {
148129,
},
["Spazzata Devastante"] = {
148133,
158141,
158146,
175438,
222452,
230442,
237599,
357920,
375443,
},
["Skybox"] = {
148137,
199644,
243347,
297309,
310302,
},
["Passi nell'Ombra Avvelenati"] = {
148141,
},
["Ashwing Moth Visual (DNT)"] = {
148142,
},
["Player Farm - Reverse Cast Summon Squatting Virmen"] = {
148151,
},
["Estrusione di Lava"] = {
148160,
148161,
207296,
207298,
},
["Essenza Persistente della Gru"] = {
148162,
},
["Marcio's Test Live Update [DNL]"] = {
148163,
},
["Occhi di Teschio"] = {
148167,
},
["Dardo della Scoria"] = {
148169,
207315,
},
["Pirata Fantasma"] = {
148170,
},
["Cosmetic - HoldRifle and Shoot"] = {
148179,
},
["Trial End Kill Credit"] = {
148180,
},
["Phase Three De-Transform 4"] = {
148185,
},
["Stormsea Landing - Pet Caller"] = {
148189,
},
["Cancel Taxi"] = {
148194,
},
["Karabor Scene - Elekk Stampede 01"] = {
148195,
},
["\"Elegantone\""] = {
148206,
},
["Ordon Cosmetic Aura"] = {
148209,
},
["Orc Carrying Crate"] = {
148210,
},
["Karabor Scene - Draenei Attack Tank 02"] = {
148216,
},
["Karabor Scene - Draenei Attack Tank 03"] = {
148217,
},
["Karabor Scene - Elekk Stampede 02"] = {
148218,
},
["Karabor Scene - Elekk Stampede 03"] = {
148219,
},
["Karabor Scene - Simple Plume Explosion 01"] = {
148220,
},
["Karabor Scene - Simple Plume Explosion 02"] = {
148221,
},
["Karabor Scene - Simple Plume Explosion 03"] = {
148222,
},
["Karabor Scene - Simple Plume Explosion 04"] = {
148223,
},
["Karabor Scene - Simple Plume Explosion 05"] = {
148224,
},
["Karabor Scene - Simple Plume Explosion 06"] = {
148226,
},
["Karabor Scene - Simple Plume Explosion 07"] = {
148227,
},
["Karabor Scene - Simple Plume Explosion 08"] = {
148228,
},
["Karabor Scene - Simple Plume Explosion 09"] = {
148229,
},
["Karabor Scene - Simple Plume Explosion 10"] = {
148230,
},
["Frecce Sconsacrate"] = {
148231,
148239,
},
["Lancio Cassa"] = {
148236,
148237,
148358,
152169,
163691,
163697,
165915,
171193,
171569,
171570,
175435,
183459,
183460,
183464,
211959,
221293,
240088,
261779,
280146,
280213,
286786,
296745,
317747,
321404,
324786,
430535,
430537,
430542,
430543,
1259129,
},
["Consumo Squisito Manicaretto Ogre"] = {
148238,
},
["\"Piccola Principessa\""] = {
148244,
},
["\"Temibile Pirata\""] = {
148245,
},
["Grande Fiocco Rosa"] = {
148246,
},
["Squadra Efficace"] = {
148248,
148249,
},
["Grida!"] = {
148251,
},
["Frostfire Ridge - Grimfrost Hill - Ogre Wolf Spawn (JP3)"] = {
148297,
},
["Event - AO - Big Jump Aura"] = {
148306,
},
["Ordos Bonus Loot"] = {
148314,
151559,
},
["Ordos Bonus"] = {
148316,
},
["Celestials Bonus"] = {
148317,
},
["Celestials Push Loot"] = {
148318,
},
["Base delle Catene di Lokra"] = {
148319,
},
["Celestials Bonus Loot"] = {
148320,
},
["Big Jump UNUSED"] = {
148335,
},
["Mega Snail vs. Giant Dinosaur"] = {
148348,
148353,
148355,
},
["Punizione Schiavo"] = {
148349,
},
["Fuocodraco"] = {
148351,
148352,
148560,
},
["Bloodsplat"] = {
148356,
},
["Orc Carrying Rock"] = {
148357,
},
["Cosmetic - Druid Morph w/ Cast"] = {
148360,
},
["Maschera della Rabbia"] = {
148361,
},
["Cosmetic Missile"] = {
148364,
160886,
},
["Maschera della Paura"] = {
148366,
270455,
270456,
},
["Maschera dell'Odio"] = {
148367,
},
["Maschera della Violenza"] = {
148368,
},
["Difensore Celestiale"] = {
148369,
149228,
149229,
},
["Tecnica del Razziatore del Vento"] = {
148370,
148371,
},
["Babbo"] = {
148373,
},
["Battle Pet - Bonkers"] = {
148374,
},
["Emorragia Brutale"] = {
148375,
},
["Incensiere dell'Agonia Eterna"] = {
148385,
},
["Cenere Nera"] = {
148386,
},
["Giuramento del Custode del Fuoco"] = {
148387,
},
["Cenere Bianca"] = {
148388,
},
["Throw Wolf Dummy Spell (Jp3)"] = {
148389,
},
["Massacro Premeditato"] = {
148391,
148397,
148423,
148426,
},
["Prole di Galakras"] = {
148392,
},
["Lupo da Guerra Kor'kron"] = {
148396,
},
["Censura dell'Agonia Eterna"] = {
148398,
},
["The Master of Disguise: Chest 1"] = {
148401,
},
["The Master of Disguise: Chest 2"] = {
148402,
},
["The Master of Disguise: Chest 3"] = {
148403,
},
["Zaino da Campo"] = {
148404,
},
["The Master of Disguise: Chest 4"] = {
148405,
},
["The Master of Disguise: Chest 5"] = {
148406,
},
["The Master of Disguise: Legs 1"] = {
148407,
},
["The Master of Disguise: Legs 2"] = {
148408,
},
["The Master of Disguise: Legs 3"] = {
148409,
},
["The Master of Disguise: Legs 4"] = {
148410,
},
["The Master of Disguise: Legs 5"] = {
148411,
},
["Summon Master of Disguise Vehicle: Head"] = {
148412,
},
["Frostfire Ridge - Grimfrost - Summon wolf"] = {
148413,
},
["Aiuto"] = {
148414,
149392,
149539,
260693,
322064,
337326,
342888,
343954,
350208,
351499,
352978,
361223,
377375,
410174,
410175,
430254,
430626,
449764,
1224314,
1292043,
},
["Abbandona Gruppo"] = {
148416,
},
["Mastodonte Kor'kron"] = {
148417,
},
["Cappello Successivo"] = {
148419,
},
["Cosmetic - Chain Breaking"] = {
148420,
152335,
},
["Corazza Successiva"] = {
148421,
},
["Pantaloni Successivi"] = {
148422,
},
["Lancio Difesa di Karabor"] = {
148425,
160532,
},
["Istrice Vendicativa"] = {
148427,
},
["Mushan Mantocinereo"] = {
148428,
},
["Giuramento del Guardiano del Fuoco"] = {
148429,
},
["Portal Effect: Garrosh Raid Exit"] = {
148431,
},
["Start Siege Engineer Wing Intro Teleport"] = {
148432,
},
["Cosmetic - Seamus Goldenkicks Portal Cast"] = {
148433,
},
["The Master of Disguise: Exit Vehicle"] = {
148434,
},
["Evocazione: Belve del Vuoto"] = {
148442,
154001,
},
["Arma d'Argilla Vivente"] = {
148443,
148444,
},
["Trasporto Roccia"] = {
148445,
149867,
312038,
344408,
344657,
},
["Venti del Tempo"] = {
148446,
148447,
},
["Maestria Alchemica"] = {
148448,
148451,
148456,
},
["The Master of Disguise: Credit"] = {
148454,
},
["Morte del Mastodonte di Ferro"] = {
148459,
},
["Abbraccio d'Ossidiana"] = {
148461,
},
["Anima Furente"] = {
148463,
},
["Evocazione: Elementale delle Scorie"] = {
148464,
},
["Slag Elemental Spawn"] = {
148465,
},
["Serpe delle Nubi Tonante d'Onice"] = {
148476,
},
["Generic - Scale NPC by 133%"] = {
148486,
},
["Saurfang RP Event"] = {
148492,
},
["Saurfang RP Axe"] = {
148498,
},
["Armatura Fracassata"] = {
148510,
},
["Nebbia di Giada"] = {
148523,
240761,
},
["Erba Debolmente Luminosa"] = {
148525,
},
["Seta Appiccicosa"] = {
148526,
1226913,
1226915,
1227035,
1227036,
1231692,
},
["Brulicatore Gu'chi"] = {
148527,
},
["Guscio di Frettolino"] = {
148528,
},
["Ballata del Vecchio Marinaio Senza Tempo"] = {
148529,
},
["Istrice Armonioso"] = {
148530,
},
["Land Trigger"] = {
148531,
148532,
},
["Parola Ardente di Ordos"] = {
148533,
},
["Rintocco di Morte degli Ordon"] = {
148534,
148535,
148536,
},
["Fiamma Cadente"] = {
148537,
},
["Pugnali della Fiamma Nera"] = {
148538,
},
["Tempesta di Pioggia"] = {
148539,
148543,
272538,
385909,
434285,
434288,
434289,
1250268,
},
["Tempesta di Neve"] = {
148540,
148544,
162309,
198483,
211712,
341821,
373198,
381522,
381706,
385914,
},
["Tempesta di Cenere"] = {
148542,
148545,
422142,
},
["Pietra della Pioggia"] = {
148547,
},
["Pietra della Tempesta"] = {
148548,
},
["Pietra della Cenere"] = {
148549,
},
["Pietra del Vespro"] = {
148550,
},
["Spirito di Giadafulgida"] = {
148552,
},
["Fornace Eterna"] = {
148553,
},
["Strane Spore"] = {
148554,
},
["Golden Moss Effect 3"] = {
148555,
},
["Golden Moss Effect 2"] = {
148556,
},
["Golden Moss Effect"] = {
148557,
},
["Muschio d'Oro"] = {
148558,
},
["Golden Moss Effect 4"] = {
148559,
},
["Grog Spettrale"] = {
148563,
148564,
148565,
},
["Remove Saurfang RP Axe"] = {
148566,
},
["Piccolo Aiutante Putrido"] = {
148567,
},
["Esplosione Squarciante"] = {
148572,
148575,
148576,
},
["Battito del Cuore"] = {
148574,
148591,
178384,
260817,
271708,
},
["Utilizzo Telecomando dell'Aeroplano Radiocomandato"] = {
148577,
},
["Postbruciatori"] = {
148579,
},
["_JKL Blink Trail Missile Test"] = {
148580,
},
["Attacco a Razzo"] = {
148581,
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Tempesta di Giada"] = {
148582,
148583,
},
["Mutazione Fallita"] = {
148587,
148589,
},
["Rotten Little Helper Unsummon"] = {
148588,
},
["Kovok Swarm [REPLACE]"] = {
148592,
},
["Going Undercover: Force Reaction"] = {
148593,
150454,
},
["Apertura Cassa del Segatronchi"] = {
148595,
},
["Barnacle Crew Despawn Aura"] = {
148596,
},
["Evocazione: Ciurma del Cirripede"] = {
148597,
},
["Sciame di Kovok"] = {
148598,
},
["Barnacle Crew Despawn"] = {
148599,
},
["Travestimento da Orco"] = {
148600,
148601,
150455,
150456,
},
["Evocazione: Lupo del Vuoto"] = {
148602,
159125,
159138,
178707,
},
["Aura Martello"] = {
148603,
},
["We Ride For Vengeance"] = {
148604,
},
["Martellata Vicina"] = {
148606,
148802,
},
["Cavalca Segatronchi"] = {
148607,
149284,
},
["Martellata Lontana"] = {
148609,
148800,
},
["Quinto Martello"] = {
148613,
148757,
148758,
148759,
290485,
290486,
290488,
290489,
},
["Consegna Rapporto di Thurg"] = {
148614,
},
["Start Corrupted Vale Intro"] = {
148615,
},
["Melee Controller"] = {
148617,
},
["Serpe delle Nubi del Gladiatore Tirannico"] = {
148618,
},
["Serpe delle Nubi del Gladiatore Temibile"] = {
148619,
},
["Serpe delle Nubi del Gladiatore Orgoglioso"] = {
148620,
},
["Corrupted Vale Cutscene Phase"] = {
148621,
},
["Corrupted Vale Return to Normal Phase"] = {
148622,
},
["Nucleo Cauterizzante"] = {
148623,
},
["Utilizzo Nucleo"] = {
148624,
},
["Mushan Mantocinereo Furioso"] = {
148626,
},
["Segnale di Pericolo"] = {
148627,
148628,
148629,
148630,
148631,
148632,
148633,
148634,
148635,
148636,
148637,
148638,
148639,
148640,
148641,
148642,
148643,
148644,
148645,
148646,
148647,
176430,
176431,
176432,
176433,
176434,
176435,
176436,
176437,
183266,
183267,
183439,
470354,
},
["Karabor Scene - Karabor Prep"] = {
148657,
},
["\"Let the Hunt Begin\" - Pre-quest Flavor Spawns"] = {
148658,
},
["Corriere di Torvaluna"] = {
148659,
},
["Grab Hammers"] = {
148661,
},
["Hammer Hold Aura"] = {
148662,
148666,
148667,
148668,
148669,
148670,
148671,
148672,
148673,
},
["Summon Leifling Guardian (Jp3)"] = {
148665,
},
["Hammer Hold Right"] = {
148674,
148675,
},
["Lancio Martelli Lontano"] = {
148679,
148680,
148682,
148689,
148690,
148691,
148711,
148712,
148713,
},
["Lanterna Volante"] = {
148684,
},
["We Ride For Vengeance: Begin Intro - Timer"] = {
148686,
},
["We Ride For Vengeance: Begin Intro - Event"] = {
148687,
},
["Evocazione: Kuruna"] = {
148692,
148716,
},
["Flamering Moth Visual (DNT)"] = {
148693,
},
["Skywisp Moth Visual (DNT)"] = {
148694,
},
["Iron Horde Event: Summon Vorka"] = {
148695,
},
["Iron Horde Event: Summon Iron Horde 1"] = {
148696,
},
["Iron Horde Event: Summon Iron Horde 2"] = {
148697,
},
["Iron Horde Event: Summon Iron Horde 3"] = {
148698,
},
["Iron Horde Event: Summon Iron Horde 4"] = {
148699,
},
["Iron Horde Event: Forcecast Summon Vorka"] = {
148706,
},
["Kill Blackrock Iron Horde Forces: Task Launcher"] = {
148709,
},
["Destroy Iron Horde Banners: Task Launcher"] = {
148710,
},
["Fossa Infuocata"] = {
148718,
},
["Catching His Eye: Cordana Felsong's Warden Chain"] = {
148719,
},
["Evocazione: Mastro Birraio Spettrale"] = {
148732,
},
["Evocazione: Adepto dell'Impeto Spettrale"] = {
148733,
},
["Evocazione: Adepto del Misticismo Spettrale"] = {
148734,
},
["All is Revealed: Client-Side Scene Complete 02"] = {
148735,
},
["Have a Heart: Chain to Fernus - Left Hand"] = {
148737,
},
["Have a Heart: Chain to Fernus - Right Hand"] = {
148738,
},
["Creazione Lavalliere"] = {
148740,
},
["Tutti per Uno"] = {
148741,
148750,
148795,
271546,
271547,
271548,
271550,
324872,
369606,
369608,
369609,
424626,
424627,
424628,
},
["Creazione Curio"] = {
148746,
},
["Ominous Portents: Play Scene"] = {
148754,
},
["Nuvola di Feromoni"] = {
148760,
148762,
},
["Complete \"Taking Back What's Ours\" Clean Up"] = {
148766,
},
["Abandon  \"Taking Back What's Ours\" Clean Up"] = {
148769,
},
["Aiuto a Kuruna"] = {
148771,
},
["Aliante Dorato"] = {
148773,
},
["Relay Close Pipe Handler"] = {
148779,
},
["Ping Kuruna - Journal 1"] = {
148782,
},
["Ping Kuruna - Journal 2"] = {
148783,
},
["Ping Kuruna - Journal 3"] = {
148784,
},
["Base della Torretta dell'Annientamento"] = {
148788,
},
["Area RAF"] = {
148790,
},
["Piatti in Sequenza"] = {
148791,
},
["Kill Credit: Enter Foreling Forest Kill Credit"] = {
148792,
},
["Sedute in Sequenza"] = {
148793,
},
["Consegne in Sequenza"] = {
148794,
},
["Dummy to Foreman/Kill Credit for \"A Light In the Dark\""] = {
148796,
},
["Corno da Guerra"] = {
148797,
157965,
170909,
178385,
},
["Lava Esplosiva"] = {
148798,
151579,
305143,
},
["Catene Empie"] = {
148799,
326618,
},
["Orc Aggro Trigger"] = {
148801,
},
["Assalto Sfrenato"] = {
148805,
370594,
371562,
1251830,
1251893,
1251950,
},
["33% di Salute"] = {
148808,
},
["Conteggio (Bonus Sequenza)"] = {
148809,
},
["Timer Visual - 40"] = {
148811,
},
["Timer Visual - 12"] = {
148812,
},
["Timer Visual - 37.5"] = {
148813,
},
["Timer Visual - 50"] = {
148814,
},
["Vincolo d'Ombra"] = {
148816,
172181,
197396,
197400,
201196,
222685,
252875,
252879,
270954,
1246300,
1264041,
1264185,
1264186,
1264991,
},
["Item Dispaly Bug"] = {
148822,
},
["Penalità (Cibo Andato a Male)"] = {
148830,
},
["Big Leap (Front)"] = {
148832,
},
["Shadowmoon Valley - Foreling Forest - Evil Phlox Switch dummy - Jp3"] = {
148833,
},
["Summon Evil  Leifling Guardian (Jp3)"] = {
148834,
},
["Penalità"] = {
148835,
},
["Nuove Lance"] = {
148836,
},
["Pietraluna"] = {
148843,
},
["Birra Festiva di Chen"] = {
148846,
},
["Shadowmoon - Foreling Forest - Summon Captured Critter (Jp3)"] = {
148850,
},
["The Fel Crystals: Magical Barrier Visual"] = {
148851,
},
["Ner'zhul Event 1"] = {
148853,
},
["Skull Banner TEST"] = {
148854,
},
["Stormlash Totem TEST"] = {
148856,
},
["Apparizione d'Ombra"] = {
148859,
165428,
296844,
297007,
341263,
405746,
413231,
},
["Force Cast - Journal 1 Response"] = {
148863,
},
["Force Cast - Journal 2 Response"] = {
148864,
},
["Cosmetic - Chains (Base to Spell Right Hand)"] = {
148865,
},
["Force Cast - Journal 3 Response"] = {
148866,
},
["Cosmetic - Chains (Base to Spell Left Hand)"] = {
148867,
},
["Thresher Turret Destroyed"] = {
148881,
},
["Secchio di Mele"] = {
148885,
148886,
302192,
},
["Tempesta Acre"] = {
148888,
148889,
148890,
148891,
},
["Utilizzo"] = {
148892,
407754,
457472,
},
["Scintille"] = {
148893,
219574,
223131,
284432,
322812,
384738,
1237894,
1265002,
1265659,
1265660,
1265661,
1265662,
1265663,
1265664,
1265665,
1265666,
},
["Telescope Scene"] = {
148894,
},
["Visioni Stravaganti"] = {
148897,
},
["Pietra Volante"] = {
148900,
148902,
148905,
148929,
149061,
},
["Malvagità"] = {
148903,
355960,
355962,
355968,
373058,
374358,
},
["Potere Tossico"] = {
148906,
1292200,
1298955,
},
["Marchio della Salvezza"] = {
148908,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Potere Lenitivo"] = {
148911,
},
["The Fel Crystals: Southern Fel Crystal"] = {
148913,
},
["Delayed Pipe Rejection Jump"] = {
148920,
},
["Thresher Control"] = {
148921,
},
["Launch Task: Free Karabor Citizens"] = {
148924,
},
["The Fel Crystals: Central Fel Crystal"] = {
148925,
},
["3 Cariche"] = {
148927,
},
["Boulderbolt Visual"] = {
148928,
},
["Shanna Death Visual"] = {
148930,
},
["Flag Finale Tracking Quest"] = {
148931,
},
["Sangue Potenziante"] = {
148938,
148940,
},
["Scheggia di Radice"] = {
148941,
},
["Raggio di Congelamento"] = {
148942,
},
["Shadowmoon Valley - Foreling Forest - Use Standing JP3"] = {
148946,
},
["5.4 Tradeskills - Cooking - Noodle Cart - Vendor Chef Apparel"] = {
148947,
},
["Clone Me! - No Weapons"] = {
148948,
149716,
},
["Vilprotezione"] = {
148951,
183514,
208775,
210762,
229336,
250555,
},
["Remove Leifling Guardian (Jp3)"] = {
148953,
},
["Consumo Birra degli Shandaren"] = {
148961,
305428,
},
["Esplosione Porta"] = {
148964,
},
["Tractor to Dest"] = {
148973,
},
["Legame Infetto"] = {
148974,
149189,
},
["Immunità ai Pericoli"] = {
148975,
},
["Coraggio"] = {
148980,
148982,
148983,
345743,
},
["Matrice di Difesa Energizzata"] = {
148990,
},
["Fede"] = {
148991,
148992,
148994,
},
["Evocazione: Manichino Distraente NE"] = {
148993,
},
["Consumo Birra Amara"] = {
148995,
},
["Consumo Birra Triplo Malto"] = {
148996,
},
["Consumo Birra Unga"] = {
148997,
},
["Consumo Birra Arzilla"] = {
149000,
305441,
},
["Trappola di Radici Avvolgenti"] = {
149001,
},
["Speranza"] = {
149002,
149003,
149004,
183604,
183608,
1259994,
},
["Safe Passage: Summon Cordana Felsong in the Frostwind Dunes"] = {
149005,
},
["Consumo Birra Esplosiva"] = {
149006,
},
["Liberazione Animale"] = {
149007,
},
["Consumo Birra di Pietraverde"] = {
149009,
},
["Launch Quest Captured Critters (JP3)"] = {
149010,
},
["Coraggio Consumato"] = {
149011,
},
["Consumo Birra d'Ambra"] = {
149012,
},
["Rilevamento Pericoli - Salto"] = {
149013,
},
["Balzo Medio (Frontale)"] = {
149015,
},
["Slancio Pericoloso"] = {
149018,
149496,
},
["Evocazione: Animale"] = {
149019,
},
["Consumo Birra Fiammeggiante"] = {
149024,
},
["Corruzione Eterea"] = {
149027,
149031,
1289867,
},
["The Fel Crystals: Northern Fel Crystal"] = {
149029,
},
["Rilevamento Pericoli - Salto (In Acqua)"] = {
149030,
},
["Speranza Consumata"] = {
149032,
},
["Fede Consumata"] = {
149033,
},
["Evocazione: Cuore di Fernus"] = {
149036,
149073,
},
["Tè alle Bolle"] = {
149037,
},
["The Fel Crystals: Magical Barrier Explodes"] = {
149046,
},
["Launch Quest Collect Moonstones (JP3)"] = {
149048,
},
["General - Camera Shake: Large Explosion - Only Seen By Caster"] = {
149052,
},
["Indicatore 1"] = {
149057,
},
["Ritorno di Fiamma di Pietra Volante"] = {
149058,
},
["Quest Launch: Kill Orcs"] = {
149063,
},
["Cancellazione Corsa"] = {
149066,
},
["Shockwave Destruction Visual"] = {
149069,
},
["Assalto Furioso degli Shandaren"] = {
149070,
},
["Indicatore 2"] = {
149072,
},
["Siegecrafter Blackfuse Holiday Decoration"] = {
149077,
},
["Launch Quest: To The Last"] = {
149078,
},
["To Catch a Shadow: Gul'dan's Repulsor Field"] = {
149085,
},
["Sawblade Holiday Visual"] = {
149086,
},
["Creazione Cristallo Sha"] = {
149087,
},
["Urto a Terra degli Ogre"] = {
149090,
149095,
},
["Crawler Mine Holiday Visual"] = {
149091,
},
["Investigazione"] = {
149096,
164132,
167424,
167430,
167446,
167455,
167456,
167457,
181532,
183626,
283285,
293042,
293057,
},
["Speak with Ligra"] = {
149103,
},
["Flag Tom Bone Apart Tracking"] = {
149109,
},
["Shadowmoon Valley - Foreling Forest - Friend talks about Squirrel- (JP3)"] = {
149111,
},
["Evocazione: Catapulta di Drago"] = {
149115,
149129,
149247,
149248,
149259,
149260,
149263,
149264,
149269,
149270,
},
["Visione Profetica"] = {
149119,
160941,
},
["To Catch a Shadow: Gul'dan's Repulsor Foot Drag"] = {
149120,
},
["Flag Intro Tracking - Tom Bone Apart"] = {
149122,
},
["Esplosione del Tempo"] = {
149123,
149206,
149224,
149257,
149258,
149261,
149265,
149266,
149267,
149271,
149272,
149273,
149380,
149381,
149382,
149431,
149432,
149923,
149924,
149936,
150463,
},
["To Catch a Shadow: Quest Complete - Play Scene"] = {
149124,
},
["To Catch a Shadow: Razuun Growth Effect"] = {
149126,
},
["Stopping Kil'jaeden: Bone Missile"] = {
149128,
},
["Cosmetic - Demonic Circle"] = {
149133,
},
["Guardiano di Yrel"] = {
149134,
163757,
177725,
},
["To Catch a Shadow: Razuun Growth Controller"] = {
149135,
},
["Shadow Rise Chain Victim: Fel Chain to Neck"] = {
149136,
},
["Remove Kuruna Area Aura"] = {
149137,
},
["Force Cast - Remove Kuruna Area Aura"] = {
149138,
},
["Hit Marker ( In Multiplayer, Charge it)"] = {
149139,
},
["Fine Prova"] = {
149141,
},
["Cosmetic - Demonic Circle (scale x2)"] = {
149145,
},
["Raggio Celestiale"] = {
149149,
},
["Powerup Bunny onSpawn - Dash"] = {
149151,
},
["Non Lasciare Tracce"] = {
149152,
},
["Remove Powerup Bunny"] = {
149153,
},
["Apparizione Mina Strisciante"] = {
149154,
},
["Shadowmoon Join the Iron Horde: Play Scene"] = {
149155,
},
["Indicatore 3"] = {
149158,
},
["Indicatore 4"] = {
149159,
},
["In Celestial Arena"] = {
149162,
},
["Evil  Leifling Guardian Adds (Jp3)"] = {
149165,
},
["Auto Launch - \"A Little Action On the Side\""] = {
149166,
},
["Ping Kuruna - \"A Little Action On the Side\" - Quest Accept"] = {
149167,
},
["Ping Kuruna - \"A Little Action On the Side\" - Objective 1"] = {
149168,
},
["Ping Kuruna - \"A Little Action On the Side\" - Objective 2"] = {
149169,
},
["Esplosioni e Fiamme"] = {
149171,
},
["Picking Up Skull"] = {
149173,
},
["Urto Paralizzante"] = {
149174,
},
["Summon Spell"] = {
149177,
},
["Pedata di Ferro"] = {
149181,
},
["Ignored By Smart Heals"] = {
149182,
},
["Skull Rattle"] = {
149184,
},
["Colpo Spaccaossa"] = {
149186,
},
["Powerup Bunny onSpawn - Jump"] = {
149193,
},
["Scudo Solidale"] = {
149197,
149198,
149201,
149225,
},
["Morte Apparente Catapulta"] = {
149200,
},
["Trigger to Explosion Bunnies"] = {
149205,
},
["Inizio Missione Multigiocatore"] = {
149208,
},
["[UNUSED]Talk with Cordana"] = {
149211,
},
["Sfondamento di Scudo Atroce"] = {
149212,
171539,
},
["Kill Credit - Destroy Cannon"] = {
149214,
},
["Garrosh Raid - Paragons - Amber Bomb - Spawn"] = {
149215,
},
["Force Cast - Trigger to Explosion Bunnies"] = {
149216,
},
["Explosion - Cannon"] = {
149217,
},
["Richiesta d'Aiuto"] = {
149218,
261499,
267764,
444808,
444836,
444918,
445126,
445312,
448251,
449830,
449837,
463103,
463110,
1227400,
1318983,
},
["Sacca della Saggezza Duratura"] = {
149222,
},
["Sacca Enorme della Saggezza Duratura"] = {
149223,
},
["Cosmetic - Wearable Warsong Banner"] = {
149226,
},
["Cosmetic - Wearable Blackrock Banner"] = {
149227,
},
["Non in Coda"] = {
149234,
},
["Evocazione: Lupo di Ga'nar"] = {
149244,
},
["Metamorfosi: Scoiattolo"] = {
149246,
},
["GJC Dummy Effect 1"] = {
149251,
},
["Viticci Sporoide"] = {
149253,
},
["Demolitore di Fortilizi"] = {
149268,
},
["Sacrificato a Ordos"] = {
149274,
149275,
149624,
},
["Acido Cremisi"] = {
149280,
},
["Pet Roar (Zao)"] = {
149281,
149282,
},
["Evocazione: Korga"] = {
149286,
150153,
151716,
155269,
},
["Agente Operativo Fiammeggiante"] = {
149287,
},
["Grab Axe"] = {
149288,
},
["Evocazione: Tenente dei Lupi Bianchi"] = {
149289,
150587,
},
["Esplosione Rapida"] = {
149292,
},
["Powerup - Area Trigger - Generic - OnSpawn"] = {
149293,
},
["Powerup - Generic Effect"] = {
149294,
},
["Frantumazione del Carro"] = {
149295,
},
["Cavalca Segatronchi Dirottato"] = {
149299,
},
["Distruzione Carroragno"] = {
149300,
},
["Celestials Push Loot Nth time"] = {
149304,
},
["Apparizione Celestiali"] = {
149307,
},
["Calcio di Congelamento"] = {
149318,
},
["Venti Celestiali"] = {
149322,
},
["Kairoz Quest Complete Spell"] = {
149323,
},
["Dummy Aggro"] = {
149329,
161026,
},
["Trigger Nearby Barrels"] = {
149331,
},
["Scialle Cuorfiamma"] = {
149333,
},
["Cuor Fiammante"] = {
149335,
149339,
},
["Launch Task: Test Blackrock Creatures"] = {
149342,
},
["Kill Credit: Ogre King"] = {
149343,
},
["Launch Task: Under the Shadowmoon"] = {
149344,
},
["Tridente dell'Oratore del Fiume"] = {
149345,
},
["Orazione del Fiume"] = {
149346,
},
["Artigliata di Neve Lesta"] = {
149349,
},
["Artigli di Tigre di Neve Lesta"] = {
149350,
},
["Mischia"] = {
149356,
154121,
171438,
185657,
189012,
248229,
248230,
260421,
262046,
296348,
296477,
301622,
312600,
313008,
313009,
313011,
319903,
320580,
320591,
350163,
356309,
358214,
361294,
363720,
364678,
369543,
418991,
418992,
418993,
427989,
471485,
1226507,
1226508,
1226509,
1253873,
1253875,
1253877,
1258511,
1258512,
1259109,
1260755,
1261315,
1265509,
1278944,
1278950,
1282477,
1282478,
1282663,
1282664,
1311556,
1311572,
1317558,
},
["Evocazione: Ginni"] = {
149357,
},
["Camuffamento da Spaccatuono"] = {
149358,
},
["Ping Ginni: Correct"] = {
149359,
},
["Urlo di Vendetta"] = {
149360,
149362,
},
["Visione dei Naaru"] = {
149361,
},
["Vision of Time Scene 1"] = {
149370,
},
["Vision of Time Scene 2"] = {
149371,
},
["Vision of Time Scene 3"] = {
149372,
},
["Vision of Time Scene 4"] = {
149373,
},
["Vision of Time Scene 5"] = {
149374,
},
["Vision of Time Scene 6"] = {
149375,
},
["Shadowmoon Valley - Foreling Forest - Chief Attack (Jp3)"] = {
149376,
},
["Kron'mar: Despawn Karg Rescued Actor"] = {
149377,
},
["Brucia!"] = {
149378,
266132,
},
["Siege Engineer Cosmetic Death Explosion [DO NOT TRANSLATE]"] = {
149388,
},
["Trial Step Visual (Blue)"] = {
149390,
},
["Siege Engineer On Fire [DO NOT TRANSLATE]"] = {
149391,
},
["Siege Engineer Burnt [DO NOT TRANSLATE]"] = {
149393,
},
["Fiore Sporoide"] = {
149399,
149400,
149405,
151035,
},
["Polline Sporoide"] = {
149404,
},
["Maledizione del Mare"] = {
149406,
149408,
149409,
},
["Teletrasporto: Cripta di Y'shaarj"] = {
149407,
},
["Powerup Visual - Dash"] = {
149414,
},
["Powerup Visual - Jump"] = {
149415,
},
["Trial Step Visual (Red)"] = {
149423,
},
["Gronn Vincolato"] = {
149424,
149497,
},
["Trial Step Visual (Green)"] = {
149429,
},
["Trial Step Visual (Purple)"] = {
149430,
},
["Trial Step Visual (Blue) - Summon Bunny"] = {
149433,
},
["Trial Step Visual (Green) - Summon Bunny"] = {
149437,
},
["Bruciatura Propaganda"] = {
149439,
},
["Liberazione Gronn"] = {
149446,
152706,
},
["Trial Step Visual (Red) - Summon Bunny"] = {
149447,
},
["Trial Step Visual (Purple) - Summon Bunny"] = {
149448,
},
["Trial Step Visual (Camp)"] = {
149450,
},
["Trial Step Visual (Camp) - Summon Bunny"] = {
149452,
},
["Nuvola Gelida"] = {
149453,
149454,
},
["Cieli Neri"] = {
149455,
149456,
150274,
150280,
151691,
153578,
160741,
160742,
160781,
160782,
160783,
160785,
160786,
160790,
160927,
160928,
161165,
},
["Evocazione: Brazen"] = {
149461,
},
["Launch Task: Propaganda Tactics"] = {
149462,
},
["Consumo Creatura"] = {
149471,
211459,
},
["Arciere"] = {
149474,
149572,
218643,
218644,
218645,
272677,
},
["Purge of Grommar Scene - Orc Cluster Explosions"] = {
149478,
},
["Ascia Turbinante"] = {
149479,
},
["Evocazione: Manichino Distraente NO"] = {
149480,
},
["Launch Speak to Thrall"] = {
149484,
},
["Kill Credit: Speak to Thrall"] = {
149486,
},
["Jump Forward (Flying)"] = {
149487,
},
["Apply Chat Bubble"] = {
149488,
},
["Taunt Nearby"] = {
149493,
},
["Duro Colpo"] = {
149499,
149500,
175062,
253396,
},
["Send Event: Boss Battle Intro"] = {
149504,
},
["Send Event: Thrall Speak"] = {
149510,
},
["Marchiato"] = {
149512,
156225,
189502,
197996,
227490,
227491,
227498,
227499,
227500,
229579,
229580,
229581,
229582,
229583,
245410,
251136,
252602,
276244,
299813,
400275,
1252138,
1252793,
},
["Out of Sight: Summon Vehicle"] = {
149514,
},
["Cancel Telescope"] = {
149515,
},
["Sabotaggio Cannone"] = {
149517,
263783,
},
["Evocazione: Manichino Distraente N"] = {
149522,
},
["AE - General Trigger 101"] = {
149527,
},
["Launch Purge of Grommar (3 Player)"] = {
149529,
},
["Kill Credit:Thunderlord Supplies"] = {
149530,
},
["Faction Override -> Foreling"] = {
149534,
},
["Grotta del Gronn"] = {
149540,
},
["Launch General Problems Quests"] = {
149542,
},
["Powerup Visual - Heal"] = {
149549,
},
["Launch Task: Kill Ogres"] = {
149550,
},
["Powerup Visual - Bubble"] = {
149551,
},
["Powerup Visual - Shield"] = {
149554,
},
["Big Leap (Front, Large)"] = {
149559,
},
["Carica di Lame"] = {
149561,
},
["Inizio Prova"] = {
149562,
},
["Teletrasporto: Porto"] = {
149563,
},
["Cancel Powerup Visual"] = {
149566,
},
["Hall of the Hunter - Initialize Aura"] = {
149568,
},
["Alla Guarnigione"] = {
149573,
150624,
},
["Dummy - Ping Ga'nar"] = {
149574,
},
["Timer Blu"] = {
149576,
},
["Start Trial, Marker 1 (blue)"] = {
149578,
},
["Timer Rosso"] = {
149579,
},
["Timer Verde"] = {
149580,
},
["Timer Viola"] = {
149581,
},
["Timer Finale"] = {
149585,
},
["Tempo Totale"] = {
149587,
},
["Find Total Ticks"] = {
149588,
},
["Start Trial, Marker 3 (red)"] = {
149589,
},
["Kill Credit: Enter Foreling Cave Kill Credit"] = {
149598,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Trigger Toss Frostwolf"] = {
149607,
149608,
},
["Grab Frostwolf"] = {
149609,
149613,
},
["Lancio Lupo Bianco"] = {
149610,
},
["Force Cast Jump Charge"] = {
149611,
149612,
},
["Shadowmoon Stalker - Defensive Leap"] = {
149614,
},
["Event - ao - Nagle area draw test - cube"] = {
149619,
},
["Event - ao - Nagle area draw test - sphere - CRASH"] = {
149622,
},
["Evocazione: Ligra"] = {
149623,
150152,
},
["Iron March Bombing Run Scene"] = {
149625,
},
["Mod Threat 40"] = {
149626,
150237,
},
["Mod Threat 60"] = {
149627,
},
["Furia del Branco"] = {
149628,
222495,
260069,
},
["Start Trial, Marker 1 (blue), Long"] = {
149630,
},
["Ringhio Terrificante"] = {
149631,
},
["Kill Credit: Korga"] = {
149632,
},
["Fallimento o Successo Controllo Prova"] = {
149635,
},
["Tempo Limite: 15"] = {
149637,
},
["Successo Prova"] = {
149638,
},
["Fallimento di Tutte le Prove"] = {
149639,
},
["Tempo Limite: 12"] = {
149641,
},
["Voloardito"] = {
149643,
149651,
},
["Liberazione Aklana"] = {
149644,
},
["Schianto del Macigno Rotolante"] = {
149645,
149649,
150876,
},
["Dodg'em Area Trigger"] = {
149646,
},
["Evocazione: Voloardito"] = {
149647,
149652,
},
["Rintocco Campana"] = {
149648,
},
["Tempo Limite: 9"] = {
149650,
},
["Jump Forward - Land"] = {
149653,
},
["Carica dell'Elekk"] = {
149656,
149657,
151108,
151109,
152365,
152366,
1249130,
},
["Fallimento Controllo Prova"] = {
149658,
},
["Cadaveri di Goren"] = {
149659,
},
["Botto"] = {
149663,
149673,
213846,
455301,
},
["Powerup - Area Trigger - Start Arch"] = {
149665,
},
["Marker - Start Race"] = {
149666,
},
["2 Cariche"] = {
149667,
},
["Corsa"] = {
149669,
149821,
154944,
265531,
286032,
286061,
286062,
369968,
377560,
381455,
381533,
381539,
381540,
382177,
382488,
386383,
387551,
387797,
395101,
395124,
395126,
395127,
395128,
395698,
395701,
395702,
398031,
400188,
400197,
401166,
403199,
405111,
405223,
406264,
406490,
407007,
407012,
407016,
409880,
413676,
414424,
414534,
414881,
414882,
415042,
415043,
415232,
417342,
417349,
418283,
420350,
420353,
426043,
426044,
439335,
466411,
471634,
471914,
473873,
1254165,
1254166,
1254167,
1285129,
1285569,
1285727,
},
["1 Carica"] = {
149675,
},
["Urgenza dei Naaru"] = {
149678,
},
["Naaru's Urgency UNUSED"] = {
149679,
},
["Potenza dei Naaru"] = {
149680,
149681,
149683,
149686,
149687,
149688,
149689,
149691,
149692,
149693,
149694,
153591,
},
["See Start Arch Arrow"] = {
149685,
},
["Slancio dell'Elekk"] = {
149690,
},
["Liberazione Orco Prigioniero"] = {
149697,
},
["Cosmetic - Chains (Breath to Chest)"] = {
149698,
},
["Benevolenza di K'ara"] = {
149699,
149703,
149705,
149707,
149736,
},
["Jump Forward - Pre-Land"] = {
149704,
},
["Big Leap (Front, Large) test"] = {
149710,
},
["Big Leap (Front) test"] = {
149711,
},
["Frostwolf Movement Ping"] = {
149712,
149715,
},
["Kill Credit: Goren Wave 2"] = {
149718,
},
["Frantumazione dei Roccianera"] = {
149719,
149721,
},
["Powerup - Area Trigger - Marker"] = {
149720,
},
["Hit Marker Area Effect"] = {
149724,
},
["Onda d'Urto dei Roccianera"] = {
149726,
149728,
149730,
149731,
},
["Sit and Eat"] = {
149734,
},
["Kill Credit: Meet at Stairs"] = {
149735,
},
["Summon Phlox 001"] = {
149737,
},
["Charges Remaining: Abandon Quest"] = {
149739,
},
["Evocazione: Spettromanto"] = {
149740,
150162,
151535,
},
["Cavalca Spettromanto"] = {
149741,
150176,
},
["Charges Remaining: Client-Side Fire Controller at Train A"] = {
149742,
},
["Piazzamento Borsa Esplosiva"] = {
149743,
151591,
},
["Urto di Roccianera"] = {
149744,
149745,
149749,
149752,
},
["Powerup - Area Trigger - Camp"] = {
149746,
},
["Summon Phlox 002"] = {
149747,
},
["Charges Remaining: Summon Scene - Train A Fires"] = {
149748,
},
["Summon Phlox 003"] = {
149751,
},
["Aura Very Tall - Yellow - State"] = {
149754,
151532,
245672,
},
["Evocazione: Shelly Hamby 001"] = {
149756,
},
["Bagliore Gelato"] = {
149757,
},
["Charges Remaining: Summon Satchel Charge B"] = {
149758,
},
["Charges Remaining: Client Scene Train B"] = {
149759,
},
["Charges Remaining: Summon Scene - Train B Fires"] = {
149761,
},
["Force Cast General Trigger 1"] = {
149765,
},
["General Trigger 2 (Target Self and Summons)"] = {
149771,
172701,
177406,
},
["Force Cast Demon Creator General Trigger 2"] = {
149772,
},
["Barra del Vuoto"] = {
149780,
},
["Riempimento Vuoto"] = {
149782,
149808,
},
["Tempo Limite: 8"] = {
149783,
},
["Tempo Limite: 7"] = {
149784,
},
["Filling the Void: Kill Credit"] = {
149785,
},
["Avatar del Fuoco"] = {
149786,
},
["Cucciolo d'Alterac"] = {
149787,
},
["Charges Remaining: Client-Side Fire Controller at Train B"] = {
149788,
},
["Charges Remaining: Summon Scene - Train C Fires"] = {
149789,
},
["Charges Remaining: Client Scene Train C"] = {
149790,
},
["Bengala di D'kaan"] = {
149791,
},
["Foskillotto"] = {
149792,
},
["Strano Fungo"] = {
149793,
150094,
150119,
150654,
150656,
150657,
233565,
459684,
},
["Our Gun's Bigger: North Tower Flared"] = {
149794,
},
["Our Gun's Bigger: South Tower Flared"] = {
149795,
},
["Metalworker's Strike: Quest Accept Spacer to Maraad 01"] = {
149796,
},
["Ascia di Garloc"] = {
149797,
},
["Evocazione: Kara"] = {
149798,
},
["Teletrasporto: Karabor"] = {
149800,
165484,
},
["Ippogrifo di Smeraldo"] = {
149801,
},
["Blackfathom Deeps - Entrance - Wounded (Cosmetic)"] = {
149802,
},
["Fragore dei Roccianera"] = {
149803,
150075,
150079,
150080,
},
["Evocazione: Draka"] = {
149804,
149822,
154657,
154658,
172925,
325519,
326105,
350608,
357248,
},
["Gianstalker - Done"] = {
149806,
},
["Cancel Void Bar"] = {
149807,
},
["Goblin Predone"] = {
149810,
},
["Lavalisk Death"] = {
149815,
149816,
},
["Charges Remaining: Client Scene Train A"] = {
149817,
},
["Canalizzazione Terra"] = {
149820,
},
["Evocazione: Drek'thar"] = {
149823,
154322,
154323,
154562,
154563,
154651,
154652,
165179,
172904,
},
["Send General Trigger 10"] = {
149824,
152878,
},
["Trilo-Aliante"] = {
149825,
},
["Far From Invulnerable: Garloc's Axe 02"] = {
149826,
},
["Tempo Limite: 10"] = {
149829,
},
["Cura di Makar"] = {
149833,
},
["Immunità Mina Strisciante"] = {
149836,
},
["Occultamento"] = {
149838,
246748,
246753,
305606,
399745,
453373,
461865,
466199,
471882,
},
["Fetore Putrido"] = {
149839,
152136,
},
["Ambush Trigger"] = {
149840,
},
["Occultato"] = {
149843,
338030,
},
["Dolori di Pancia"] = {
149851,
151547,
},
["Event - AO - Northshire Sprint Official"] = {
149853,
},
["Senza Fiato"] = {
149854,
166227,
239775,
374425,
431958,
},
["Ali d'Acqua"] = {
149855,
},
["Morso Vorace"] = {
149856,
199185,
211877,
271782,
328072,
328084,
368514,
438471,
438945,
438949,
438950,
439200,
},
["Water Wings (Under Water)"] = {
149857,
},
["Esplosivi dei Roccianera"] = {
149858,
},
["Guscio Fulminante"] = {
149861,
149865,
149866,
149868,
149869,
149875,
151718,
},
["Big Leap (Front, Large) Water Wings"] = {
149863,
},
["Draka and Drek'Thar are near - Clean Up"] = {
149872,
},
["Water Wings Jump Buildup UNUSED"] = {
149876,
},
["Lama di Kroga"] = {
149882,
},
["Tempesta Infetta"] = {
149886,
149887,
149888,
152799,
231749,
231750,
231752,
231753,
},
["Event - AO - Elwynn Official"] = {
149889,
},
["Vincolo Fuso"] = {
149891,
151566,
},
["Fauci di Morte"] = {
149893,
149894,
152456,
},
["Barriera Protettiva"] = {
149895,
152973,
152975,
309054,
309300,
},
["Bloodsplat no bones"] = {
149899,
},
["Evocazione: Tick"] = {
149900,
},
["Time Portal Traversed"] = {
149901,
},
["Jump Forward - Land - Stun"] = {
149902,
},
["Launch Quest Clip King Pinguicula"] = {
149904,
},
["Start Trial, Marker 1 (red), Long"] = {
149905,
},
["Charges Remaining: PC Satchel Charge Controller"] = {
149906,
},
["Far From Invulnerable: Kroga's Blade 02"] = {
149907,
},
["Cattura del Giorno"] = {
149908,
149909,
149910,
149911,
232227,
302951,
302955,
302956,
},
["Send Event Spooky path sit down (Jp3)"] = {
149912,
},
["Pestacarne"] = {
149913,
},
["Urlo Frantumante"] = {
149916,
194534,
263785,
},
["Tempo Limite: 20"] = {
149917,
},
["Tempo Limite: 25"] = {
149918,
},
["Tempo Limite: 30"] = {
149919,
},
["Martello di Rakish"] = {
149926,
},
["Yrel Has A Plan: Quest Accept Spacer to Maraad 01"] = {
149928,
},
["Goc's Revenge: See Goc's Gifts Aura"] = {
149930,
},
["Piaga Torbida"] = {
149933,
149934,
151923,
},
["Assorbimento Danni - Aumento di Velocità"] = {
149935,
},
["Danni Assorbiti - Velocità Aggiuntiva"] = {
149940,
},
["Schianto Violento"] = {
149941,
},
["Cuore di Pietra"] = {
149942,
199227,
199230,
199233,
225947,
},
["Assalto del Carnefice"] = {
149943,
152550,
152592,
445579,
},
["Soffio della Pazzia"] = {
149944,
},
["Evocazione: Rituale"] = {
149946,
327032,
},
["Arma Avvelenata"] = {
149947,
149949,
},
["Oscurità Divorante"] = {
149955,
409177,
418134,
},
["Frantumazione Tellurica NE"] = {
149959,
},
["Evocazione: Sopravvissuto Draenei"] = {
149966,
},
["Frantumazione Tellurica NO"] = {
149968,
},
["Frantumazione Tellurica SE"] = {
149969,
},
["Frantumazione Tellurica SO"] = {
149970,
},
["Dummy 5.0 Talent B"] = {
149971,
},
["Dummy 5.0 Talent C"] = {
149972,
},
["Powerup - Area Trigger - Start Arch - DMF Multiplayer"] = {
149973,
},
["Marker - Start Race - DMF Multiplayer"] = {
149974,
},
["Provocazione Scheletri"] = {
149981,
1297413,
},
["Far From Invulnerable: Rakish's Hammer 02"] = {
149985,
},
["Rinnovamento Vitale"] = {
149988,
},
["Conteggio Schiavi"] = {
149991,
},
["Start Trial, Marker 1 (blue), Multiplayer"] = {
149993,
},
["Kill Credit: Speak to Durotan"] = {
149995,
},
["Save Wolf Home: Draenor Chimaera Chains Left Hand to Left Head"] = {
149999,
},
["Goc's Revenge: Goc's Agreement"] = {
150000,
},
["Raffica di Magma"] = {
150004,
150006,
150007,
150011,
150306,
167465,
409095,
},
["Cancel Timer Ticks"] = {
150008,
},
["Visione di Thrall"] = {
150012,
150109,
},
["Morte Goblin Predone"] = {
150013,
153317,
},
["Evocazione: Servitore Fiammeggiante"] = {
150015,
150016,
150067,
},
["Pet Drain Targeting Dummy"] = {
150018,
},
["Powerup Visual - Super Jump"] = {
150021,
},
["Frantumazione di Scorie"] = {
150023,
},
["Evocazione: Acqua Rigenerativa"] = {
150024,
},
["Scarico d'Acqua"] = {
150025,
150027,
},
["Perquisizione Toga"] = {
150026,
},
["Distorto nel Tempo"] = {
150028,
},
["Liberazione Lupo Prigioniero"] = {
150029,
},
["Fiamme Indebolenti"] = {
150032,
150524,
160374,
358243,
471927,
471930,
472006,
472009,
472197,
473278,
1233381,
},
["Scrollamento Calzoni"] = {
150033,
},
["Ceneri Soffocanti"] = {
150034,
},
["Assorbimento Cure"] = {
150035,
412998,
},
["Impatto Fuso"] = {
150038,
150045,
152170,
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
["Attacco in Mischia"] = {
150039,
150042,
},
["Caster Attack"] = {
150040,
150041,
},
["Evocazione: Illusione"] = {
150046,
150057,
150058,
411499,
},
["Collera Vulcanica"] = {
150048,
150049,
150050,
150051,
150052,
150053,
150055,
},
["Evocazione: Guardiano della Terra"] = {
150061,
},
["Evocazione: Guardiano delle Fiamme"] = {
150062,
},
["Bolas State"] = {
150064,
},
["Far From Invulnerable: Garloc's Axe Picked Up"] = {
150065,
},
["Far From Invulnerable: Kroga's Blade Picked Up"] = {
150066,
},
["Caught Cheating"] = {
150068,
},
["Got Away with it"] = {
150069,
},
["Fili di Ragnatela"] = {
150070,
150072,
150074,
214451,
434089,
434090,
434091,
434093,
434113,
439779,
439781,
439782,
439783,
439784,
439801,
442037,
442038,
451124,
456170,
459649,
465674,
1225339,
},
["Goc's Revenge: Summon Yrel at Quest Accept"] = {
150073,
},
["Lancio Macigno Elementale"] = {
150076,
},
["Lancio Fiamma Elementale"] = {
150078,
},
["Make Powerup Near Mineral Nodes"] = {
150081,
},
["Favore del Veterano"] = {
150083,
},
["Imbrigliamento della Furia"] = {
150086,
},
["Beam Bunny, Mineral Node"] = {
150087,
},
["Make Powerup Near Mineral Nodes, High Jump"] = {
150088,
},
["Permanent Feign Death (Drowned Anim Kit + Stun) (No Movement)"] = {
150090,
},
["Permanent Feign Death (Sleep Anim Kit + Stun) (No Movement)"] = {
150092,
257852,
},
["Far From Invulnerable: Rakish's Hammer Picked Up"] = {
150093,
},
["Flag Tracking Quest - Barrier Destroyed"] = {
150095,
},
["Cosmetic - Stun (Permanent)  No swirl above head"] = {
150099,
},
["Powerup Visual - Rocket"] = {
150104,
},
["Launch Task: Kill Goren"] = {
150107,
},
["Goc's Revenge: Quest Abandon"] = {
150112,
},
["Goc's Revenge: Maintain Summon Yrel at Quest Accept"] = {
150113,
},
["Cosmetic Pustule Scale"] = {
150115,
},
["Cosmetic Pustule"] = {
150116,
},
["Pustola Bruciante"] = {
150118,
152229,
},
["Cinghiale da Battaglia"] = {
150130,
},
["Summon Phlox 002A"] = {
150131,
},
["Emote Work Axe"] = {
150135,
},
["Ragnatela di Scagliatela"] = {
150138,
150139,
},
["Evocazione: Arkeddon"] = {
150149,
150190,
},
["Cosmetic Web Creator"] = {
150154,
},
["Goc's Revenge: Goc Mounted"] = {
150155,
},
["Generic - Dummy to Self and Summons"] = {
150156,
},
["Forge Binding"] = {
150157,
},
["Evocazione: Gor'thogg"] = {
150158,
},
["Shield Bash Melee"] = {
150159,
},
["Evocazione: Gelazanne"] = {
150161,
},
["Evocazione: Cavaliere dei Lupi Bianchi"] = {
150163,
150164,
150165,
},
["Emersione di Goren"] = {
150166,
175911,
175912,
},
["Ping Morkra 01"] = {
150167,
},
["Charges Remaining: Client-Side Fire Controller at Train C"] = {
150168,
},
["Evocazione: Furiagelida"] = {
150170,
153577,
163033,
},
["Cavalca Furiagelida"] = {
150173,
},
["Cavalca Lupi"] = {
150175,
},
["Cavalca Gelazanne"] = {
150177,
},
["Drek'thar, Curami!"] = {
150179,
},
["Furia di Draka"] = {
150182,
339014,
339017,
339022,
},
["Schegge"] = {
150184,
150185,
1308853,
1312363,
1312853,
1312868,
1313394,
},
["Beam to Target, green lightning"] = {
150186,
},
["Stravolto"] = {
150187,
160522,
},
["Smokebelcher Depot: Area Trigger Flavor - D'kaan to Maraad Spacer"] = {
150188,
},
["Cancel Aura"] = {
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
215839,
217871,
218616,
219421,
220010,
221727,
221861,
226784,
229444,
230956,
231639,
232206,
232814,
233108,
233345,
233852,
233964,
235057,
237629,
243156,
244118,
247404,
248215,
250971,
253858,
254217,
254518,
254740,
254957,
255520,
255959,
255964,
256023,
256169,
259345,
260484,
260558,
269923,
272579,
272922,
273311,
275474,
280603,
281453,
285941,
293061,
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
["Totem del Fuoco Cristallino"] = {
150194,
150214,
150221,
153525,
153526,
},
["Assalto Eruttivo"] = {
150200,
275174,
},
["Shadowmoon Valley 6.0 - Gloomshade Grove - Summon phlox 001 aura (JP3)"] = {
150201,
},
["Purificazione dalla Maledizione"] = {
150203,
},
["Reset Storming the Citadel"] = {
150206,
},
["Ululato Alfa"] = {
150207,
},
["Martello"] = {
150208,
175798,
259728,
281796,
363352,
375560,
375562,
1265374,
1312024,
},
["Camera Shake - Huge"] = {
150209,
166769,
},
["Potere Incessante"] = {
150210,
151255,
},
["Karabor Scene - Chronalis Crash"] = {
150213,
},
["Frammenti di Calore"] = {
150215,
150217,
},
["Forza Innaturale"] = {
150220,
},
["Evocazione: Borisari 001"] = {
150224,
},
["Occultamento Arma"] = {
150225,
},
["Salvataggio Figlio della Furia"] = {
150226,
150305,
},
["Peste Bubbonica"] = {
150229,
150230,
},
["Scarica di Fuoco Cristallino"] = {
150231,
150235,
150246,
150263,
153553,
153554,
153555,
153556,
},
["In Fumo"] = {
150232,
181734,
305788,
},
["Cosmetic Shadowform"] = {
150248,
},
["Sparizione Vomito"] = {
150249,
},
["Launch Quest Gloomshade Game Hunter"] = {
150251,
},
["Shadowcaster Cosmetics"] = {
150252,
},
["Catapult Vision"] = {
150253,
150254,
150255,
},
["Air Defense Crystal Scene"] = {
150257,
},
["Rampino degli Spaccatuono"] = {
150258,
},
["Save Wolf Home: Thunderlord Banner - Male Orc"] = {
150260,
},
["Smokebelcher Depot: Area Trigger Flavor - Maraad to Hansel Spacer"] = {
150266,
},
["Sommerso dal Ghiaccio"] = {
150268,
},
["Piazzamento Cristallo Risonante"] = {
150269,
},
["Air Defense Crystal Scene (Broken)"] = {
150270,
},
["Kill Credit: Speak to Ga'nar"] = {
150271,
},
["Ping Morkra 02"] = {
150272,
},
["Fuoco di Supporto: Cieli Neri"] = {
150273,
160743,
160929,
},
["Turbina del Vento"] = {
150275,
},
["Tiro Fiammeggiante"] = {
150278,
150279,
151630,
176796,
257144,
472750,
},
["Save Wolf Home: Thunderlord Banner - Female Orc"] = {
150282,
},
["Tractor Beam Pull"] = {
150285,
},
["Raffica della Natura"] = {
150286,
},
["Tractor Beam Root"] = {
150287,
},
["Fune del Viticcio"] = {
150301,
150304,
150510,
150646,
150650,
150651,
167234,
},
["Tractor Beam Pull Delay"] = {
150303,
},
["Gronn Theft Autocannon: Summon Draka on Goc"] = {
150308,
},
["Goc's Revenge: Summon Yrel on Goc"] = {
150310,
},
["Goc's Revenge: Maintain Yrel Summons on Goc"] = {
150311,
},
["Goc's Revenge: Player Seat Spell"] = {
150312,
},
["Sigillo di Karabor"] = {
150317,
},
["Creazione Sigillo di Karabor"] = {
150318,
},
["Cosmetic - Anthricyst-Style Fire (with Sound)"] = {
150321,
},
["Totem del Frammento Solare"] = {
150326,
150329,
153528,
153530,
},
["Slancio Distraente"] = {
150330,
150331,
150332,
},
["Find Total Speed"] = {
150336,
},
["Total Speed, Land Internal"] = {
150337,
},
["Siege Break Scene"] = {
150671,
},
["Back To Bladespire Fortress: Unlearned Taxi from Wor'gol"] = {
150340,
},
["Follow The Tracks: Ogre Corpses Investigated"] = {
150342,
},
["Evocazione: Progenie del Fuoco"] = {
150346,
},
["Velocità sul Terreno Totale"] = {
150347,
153705,
},
["Spawn Warlord"] = {
150348,
},
["Erryl Run Back A"] = {
150349,
},
["Erryl Run Back B"] = {
150350,
},
["Raggio del Frammento Solare"] = {
150351,
150352,
150353,
150354,
150356,
150357,
153547,
153548,
153549,
153550,
153551,
},
["OnDamage Proc Detector"] = {
150355,
},
["Yoraal Run Back A"] = {
150358,
},
["Yoraal Run Back B"] = {
150360,
},
["Taalo Run Back"] = {
150363,
},
["Giral Run Back"] = {
150364,
},
["Velocissimo!"] = {
150369,
152297,
},
["Tiro Potente"] = {
150378,
150379,
150381,
150384,
264574,
270535,
273907,
},
["Ombra Coesa"] = {
150383,
150385,
150386,
150388,
},
["Corruzione Infetta"] = {
150387,
},
["Impatto Pietra"] = {
150389,
150390,
},
["Assalto di Bile"] = {
150394,
215810,
},
["Ogre Barricade Death Event: Dust Explosion Effect"] = {
150395,
},
["Ogre Barricade Death Event: Dust Explosion Trigger"] = {
150396,
},
["Cosmetic Summon Splinterbone Skeleton"] = {
150398,
150412,
150413,
150802,
150803,
150804,
150805,
156375,
},
["Pozza Fusa"] = {
150399,
150400,
150401,
306824,
403383,
403384,
427898,
427900,
449536,
1214039,
1214075,
},
["Blackrock Flamethrower Periodic"] = {
150402,
},
["Flamethrower Facing"] = {
150403,
},
["Risolutezza Esasperante"] = {
150404,
},
["Incitamento alla Libertà"] = {
150406,
},
["Shadowmoon Valley 6.0 - Iron Horde - Taxi - (JP3)"] = {
150409,
},
["Folgore di Fuocogelo"] = {
150410,
},
["Cosmetic - Combat Attack Unarmed (ignore target requirements, impact)"] = {
150411,
},
["Save Wolf Home: Throw Torch"] = {
150416,
},
["Blackrock Flamethrower Visual"] = {
150417,
},
["Tempo Limite: 11"] = {
150420,
},
["Dardo Illusorio"] = {
150421,
160375,
309652,
373932,
433029,
},
["Spineling Knockback 15 (Self)"] = {
150422,
},
["Tempo Limite: 99"] = {
150423,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, impact)"] = {
150427,
},
["Powerup Visual - Blink"] = {
150430,
},
["Propulsore"] = {
150432,
249716,
249725,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, blood spurt impact)"] = {
150434,
},
["Cosmetic - Large Fire"] = {
150437,
},
["Rotazione Tagliente"] = {
150438,
150442,
},
["Grandine di Caos"] = {
150439,
150440,
150441,
150443,
170636,
170637,
170639,
183596,
183597,
183599,
183602,
183609,
185808,
185809,
185810,
},
["Flamethrower Fixate"] = {
150444,
},
["[DND] Shadowy Ghost Visual (Light)"] = {
150445,
},
["Damage Self 100%"] = {
150446,
},
["Carica Illusoria"] = {
150448,
150457,
150458,
},
["Evocazione: Lokra"] = {
150449,
150450,
},
["Sputo Cadaverico"] = {
150451,
150453,
},
["Frenzied Strikes Cooldown Trigger"] = {
150460,
150461,
},
["Liberazione Girocottero"] = {
150467,
},
["Potenziamento Volo Sospeso"] = {
150468,
},
["Flusso di Lava"] = {
150476,
150478,
370648,
370649,
395200,
395214,
395216,
395274,
416232,
426992,
426993,
426997,
426998,
},
["Scouting Clues: Area Trigger Dummy to D'kaan"] = {
150477,
},
["Salto del Crostaceo"] = {
150480,
150482,
150484,
},
["Marker Charge Up"] = {
150481,
},
["Marker Charge Up, Dash Internal"] = {
150491,
},
["Marker Charge Up, Dash"] = {
150492,
},
["Fade To Black (2 sec, Client Side)"] = {
150497,
153398,
154130,
},
["On a Trial, Multiplayer"] = {
150501,
},
["Summon Thaelin's Bomb 001"] = {
150503,
},
["Transizione"] = {
150505,
153399,
252569,
1312091,
},
["Ondata di Marea"] = {
150507,
150509,
152500,
302157,
},
["[DND] Maxima Jets"] = {
150512,
},
["Nova Velenosa"] = {
150513,
224460,
338937,
437417,
438676,
438784,
438789,
438804,
438947,
440699,
440701,
440703,
447278,
450950,
452291,
452392,
453587,
454019,
1309061,
1309067,
},
["Caduta Razzo Vile"] = {
150515,
150523,
},
["Partenza Razzo Vile"] = {
150516,
},
["Evocazione: Girocottero Esplodente"] = {
150518,
},
["Beam to Target, green lightning, 2 seconds High impact"] = {
150519,
},
["Summon Green Lightning Bunny"] = {
150520,
},
["Disputa"] = {
150525,
150530,
},
["Summon Thaelin's Bomb 002"] = {
150526,
},
["Evocazione: Girocottero Esplodente 002"] = {
150527,
},
["Potenziamento Aracneo"] = {
150528,
},
["Tailthrasher Basin: Maintain Summon Rangari D'kaan"] = {
150532,
},
["[DND] Maxima Armor"] = {
150535,
},
["Tailthrasher Basin: Summoned Rangari D'kaan's Guardian Aura"] = {
150538,
},
["Esame Cadavere"] = {
150539,
195759,
},
["Rimodellamento"] = {
150540,
294297,
428269,
},
["Evocazione Cavalcatura Preferita Casuale"] = {
150544,
},
["Potenziamento Casuale"] = {
150545,
},
["Scagliapietre"] = {
150546,
},
["Powerup Visual - Random"] = {
150547,
},
["Devastazione Eccezionale"] = {
150548,
150549,
},
["Summon Powerup -  Dash"] = {
150552,
},
["Impulso Rigenerativo"] = {
150554,
152745,
},
["Power Lobber Missile - Dash"] = {
150555,
},
["Taylor Text Trigger"] = {
150557,
},
["Esplosione di Maxima"] = {
150558,
},
["Corda dei Lupi Bianchi"] = {
150560,
},
["Frostwolf Rope Aura"] = {
150561,
},
["Trappola: Salto Indietro"] = {
150563,
},
["Powerup - Area Trigger - Generic TRAP"] = {
150564,
},
["Trappola - Nuvola Vagante"] = {
150566,
},
["Carica Avanti Tutta"] = {
150567,
},
["Powerup Visual - Wander Cloud"] = {
150571,
},
["Jump Charge"] = {
150574,
},
["Summon Powerup -  Wander Cloud - West"] = {
150576,
},
["Create Power Lobber: Wander Cloud"] = {
150577,
},
["Powerup Visual - Loot"] = {
150578,
},
["Bottino Casuale"] = {
150579,
},
["Create Power Lobber: Jump Back"] = {
150580,
},
["Pool of Visions: Play Scene"] = {
150581,
},
["Potenziamento Radice"] = {
150583,
},
["Akama Run To Staging Area"] = {
150586,
},
["Suicidio Cadaverico"] = {
150589,
150596,
151224,
184003,
184005,
184018,
},
["Guerriero Verrospino"] = {
150591,
150592,
150593,
},
["Raffica di Frecce"] = {
150598,
150599,
150604,
150606,
150610,
166039,
167249,
167250,
167251,
167266,
167290,
167293,
167294,
167354,
167368,
167369,
200343,
200344,
200345,
200643,
204492,
204500,
204501,
208068,
208069,
208071,
234051,
234058,
235838,
235839,
235840,
284052,
284053,
1308113,
1308116,
},
["Crushing Singularity Cosmetic Beam"] = {
150602,
},
["Treno"] = {
150605,
155926,
156632,
156635,
156650,
156651,
162455,
163868,
163870,
164263,
164265,
164266,
164319,
164320,
164342,
164343,
164550,
164551,
164553,
164620,
164689,
164690,
165231,
165232,
165233,
165234,
167632,
167633,
167634,
174643,
174806,
174807,
174809,
174810,
174812,
176080,
176081,
176082,
176083,
176865,
177416,
177417,
177420,
177421,
177424,
178189,
178215,
178231,
178232,
178255,
178260,
178261,
178264,
178265,
},
["Fuoco di Arcieria"] = {
150607,
150609,
},
["Cast Spell After Delay: Trap"] = {
150617,
},
["Barlume del Vuoto"] = {
150619,
},
["Dragonform"] = {
150621,
150622,
},
["Powerup Visual - Back Jump"] = {
150623,
},
["Benedizione dei Re Possenti"] = {
150629,
},
["Evocazione: Cannone in Fiamme"] = {
150632,
},
["Evocazione: Cavaliere"] = {
150633,
274320,
},
["Presa del Leviatano"] = {
150634,
150638,
},
["Cosmetic Souls"] = {
150635,
150636,
},
["Evocazione: Amnennar"] = {
150637,
150882,
},
["Attached Flora"] = {
150640,
},
["Rete del Viticcio"] = {
150641,
150711,
150712,
},
["Accensione Fiamme"] = {
150642,
160719,
245912,
},
["Reputazione con l'Alleanza di Teron'gor"] = {
150647,
},
["Strappo Femorale"] = {
150648,
},
["Reputazione con l'Orda di Teron'gor"] = {
150649,
},
["Create Selfie Cam Mk I"] = {
150653,
},
["Esplosione del Viticcio"] = {
150655,
150658,
151849,
},
["Calling Down the Dark God"] = {
150662,
},
["Suolo Redento"] = {
150663,
150664,
150665,
150666,
150853,
150865,
},
["Gargantuan Flora Test"] = {
150667,
},
["Pick Gargantuan Seat"] = {
150668,
},
["Get Gargantuan Flora Buff"] = {
150669,
},
["Controllo tra le Dita"] = {
150675,
},
["Nucleo Fuso"] = {
150678,
},
["Evocazione: Allucinazione"] = {
150692,
},
["Lava Distorta nel Tempo"] = {
150698,
150699,
},
["Rotolamento Macigno"] = {
150701,
150758,
150760,
},
["Cometa Gelida"] = {
150703,
150704,
217919,
217920,
217921,
217922,
217925,
217928,
217929,
218390,
},
["Arco d'Ombra"] = {
150706,
},
["Sopraffatto"] = {
150707,
152791,
314630,
429099,
445836,
451896,
1227181,
1240101,
1266468,
},
["Mercante di Forniture Commerciali"] = {
150708,
},
["Force Conclusion Scene"] = {
150713,
},
["Summon Gnome on Claw Copter"] = {
150718,
},
["Salto Temporale"] = {
150720,
385384,
404977,
409464,
},
["Velen Text Trigger"] = {
150721,
},
["Evocazione: Draenei sul Girocottero"] = {
150723,
},
["Summon Gnome Bomb Copter"] = {
150724,
},
["Summon Gnome Iron Horde Cannon"] = {
150726,
},
["Summon Thaelin's Bomb 003"] = {
150727,
},
["Summon Gnome Bomb Copter 001"] = {
150728,
},
["Summon Thaelin's Copter 001"] = {
150729,
},
["Summon Gnome Bomb Copter 003"] = {
150730,
},
["Assorbimento Fiamme"] = {
150732,
232498,
},
["Fiamme Sguinzagliate"] = {
150734,
151575,
},
["Cristallo della Scarica Velenosa"] = {
150735,
},
["Ping - Player is <= 10% Health"] = {
150742,
},
["Cristallo della Tempesta Mareale"] = {
150744,
},
["Blue Coloration"] = {
150747,
},
["Viticci di Lamaspina"] = {
150748,
151510,
151783,
154047,
},
["Frammento del Vuoto"] = {
150749,
150750,
151059,
151075,
151077,
151136,
151140,
151141,
151142,
151143,
151352,
250187,
250188,
251117,
251118,
299327,
299394,
299395,
299401,
},
["Contusione Selvaggia"] = {
150753,
},
["Flung Powerup - Find Multiplayer Target"] = {
150754,
},
["Evocazione: Scoria Instabile"] = {
150755,
},
["Enslave Slag"] = {
150756,
},
["Grido Feroce"] = {
150759,
204990,
223503,
},
["Magma Scatenato"] = {
150761,
150766,
150767,
150824,
150825,
150827,
150828,
151194,
151195,
},
["Risucchio Rituale"] = {
150765,
154183,
},
["Schiaffo a Terra"] = {
150770,
150790,
150793,
150794,
361211,
},
["Flung Powerup Periodic"] = {
150772,
},
["Flung Powerup, Ping"] = {
150773,
},
["Elementi Intrecciati"] = {
150774,
},
["Istigazione dei Minatori"] = {
150775,
150779,
150780,
150801,
},
["Portale del Vuoto"] = {
150781,
151842,
159571,
159781,
170485,
171920,
249973,
250012,
261614,
261615,
275025,
275246,
275284,
288635,
304301,
306074,
307510,
315269,
319029,
453701,
453755,
463496,
1231750,
1231751,
1233501,
1233509,
1234436,
1245062,
1245386,
1245845,
1245855,
1245873,
1245877,
1245882,
1245913,
1247533,
1254430,
1256846,
1265605,
1265609,
1265626,
1265628,
1267212,
1267229,
1267230,
1267274,
1269238,
1277953,
1281409,
1293389,
1293390,
},
["Portale del Vuoto 2"] = {
150782,
},
["Adam's - Test Channel"] = {
150788,
},
["Spirito di Fuocofuria"] = {
150789,
150806,
},
["Trappola di Corde"] = {
150792,
150809,
151818,
},
["Fuoco Fatuo"] = {
150798,
223509,
223510,
276240,
1265882,
},
["Maestro di Spade Roccianera"] = {
150800,
},
["Assalto Traumatico"] = {
150807,
151092,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Effetto Riduzione"] = {
150810,
},
["Volontà Indebolita"] = {
150811,
},
["Riduzione - Conteggio"] = {
150812,
},
["Lancio Riduzione"] = {
150814,
},
["Powerup Visual - Shrink"] = {
150815,
},
["Sollevazione dei Minatori"] = {
150816,
},
["Evocazione: Segugio da Guerra"] = {
150817,
},
["Dodg'em Boulder Vehicle Base"] = {
150819,
150821,
},
["Prigione del Vuoto"] = {
150820,
150829,
150888,
161835,
162093,
181098,
312110,
417212,
1232632,
1232633,
1247564,
},
["Evocazione: Draenei sul Girocottero 02"] = {
150831,
},
["Summon Thaelin on Claw Copter 02"] = {
150832,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Dodg'em Boulder 01"] = {
150836,
},
["Summon Powerup -  Wander Cloud - East"] = {
150837,
},
["Summon Powerup -  Wander Cloud"] = {
150838,
},
["Dodg'em Boulder 02"] = {
150840,
},
["Dodg'em Boulder 03"] = {
150841,
},
["Dodg'em Boulder 04"] = {
150842,
},
["Summon Zipfizzle Taxi Home (Jp3)"] = {
150844,
},
["Rigenerazione Mezza Potenza"] = {
150845,
},
["Rune Weapon Fixate"] = {
150846,
},
["Asservito"] = {
150847,
387244,
},
["Assalto Tetro"] = {
150848,
},
["Raffica di Frecce Avvelenate"] = {
150849,
},
["Arrampicata sulla Scala di Corda"] = {
150851,
},
["Summon Powerup - Jump Back"] = {
150856,
},
["Summon Powerup - Jump Back - East"] = {
150857,
},
["Summon Powerup - Jump Back - West"] = {
150858,
},
["Remove Powerup Visual"] = {
150860,
},
["Dodg'em Boulder Player Trigger"] = {
150862,
},
["Trap - Wander Cloud - Dest Area"] = {
150863,
},
["Coiled Rope Usable"] = {
150866,
},
["Consumo Fungo"] = {
150867,
174396,
},
["Evocazione: Scena"] = {
150870,
160226,
187468,
189997,
207598,
207657,
437149,
},
["Spazio Aereo"] = {
150871,
150872,
},
["Hold"] = {
150877,
},
["Amnennar Phylactery Cosmetics"] = {
150878,
},
["Lancio Macigni"] = {
150885,
336945,
336946,
336947,
456778,
},
["Trigger Devour Ogre"] = {
150890,
},
["Divoramento Ogre"] = {
150891,
},
["Raccolta Servitore Gelotetro"] = {
150895,
},
["Tavolo con Mappa dell'Alleanza"] = {
150900,
},
["Coda per le Isole (Modalità Normale)"] = {
150901,
268366,
},
["Uccisione Cultisti"] = {
150902,
231822,
},
["Garrosh"] = {
150903,
},
["Raggio del Vuoto"] = {
150905,
153259,
156920,
160082,
169905,
170898,
170900,
170902,
170904,
170910,
245175,
250591,
287229,
302633,
304214,
304215,
304216,
311338,
311363,
311366,
312597,
413431,
431633,
443925,
468720,
473728,
1213649,
1214595,
1220961,
1220970,
1220984,
1224352,
1233108,
1233156,
1233157,
1233158,
1233173,
1233174,
1233204,
1233207,
1237252,
1242157,
1242831,
1242832,
1249001,
1249003,
1266026,
1277826,
1284672,
1299686,
1300138,
1300156,
},
["Marker Passed Counter"] = {
150906,
},
["Sacrificio Oscuro"] = {
150913,
150919,
150922,
195069,
},
["Spruzzamento Cinghiale"] = {
150916,
150953,
},
["Torn Asunder"] = {
150924,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire"] = {
150925,
},
["Spine di Cristallo"] = {
150927,
150963,
},
["Power Lobber Missile - Tripwire"] = {
150929,
},
["Toccato dal Vuoto"] = {
150930,
159078,
166166,
175999,
186135,
200921,
203500,
294623,
300743,
303898,
313198,
313228,
407430,
1226720,
1264167,
1264426,
1312027,
},
["Raggio del Cristallo di Mellosite"] = {
150960,
150976,
150977,
150978,
150979,
151050,
151053,
151054,
151536,
151537,
151724,
151725,
},
["Sbudellamento Cinghiale"] = {
150967,
150968,
},
["Cancel Carrying Aura"] = {
150980,
},
["Divoramento Personaggio"] = {
150984,
},
["10° Anniversario di WoW"] = {
150986,
},
["Random Loot - Wheel of Fortune USE WHEN THERE'S MORE LOOT"] = {
150987,
},
["Random Powerup - Picked up Visual - Dash"] = {
150988,
},
["Digestione"] = {
150989,
181295,
189862,
312814,
},
["Grido di Battaglia dei Verrospino"] = {
150990,
},
["Random Powerup - Picked up Visual - Blink"] = {
150991,
},
["Random Powerup - Picked up Visual - Jump"] = {
150992,
},
["Random Powerup - Picked up Visual - Heal"] = {
150993,
},
["Random Powerup - Picked up Visual - Shield"] = {
150994,
},
["Random Powerup - Picked up Visual - Shrink"] = {
150995,
},
["Balzo Vigoroso"] = {
150996,
151002,
151067,
167069,
167070,
},
["Area di Nutrimento"] = {
151007,
151190,
},
["Turbinio Tagliente"] = {
151008,
},
["Random Powerup - Picked up Visual - Wander Cloud"] = {
151009,
},
["Random Powerup - Picked up Visual - Back Jump"] = {
151011,
},
["Contusione Massiccia"] = {
151012,
151014,
151015,
168083,
183791,
253523,
365870,
365907,
404472,
407011,
407733,
412117,
434252,
1214754,
1331716,
},
["Powerup Rotating Effect - DashJumpShield"] = {
151017,
},
["Slain Hero Cosmetic (Dead)"] = {
151020,
},
["Powerup - Area Trigger - Generic - Load Data"] = {
151025,
},
["Powerup Rotating Effect - BlinkRocketJump"] = {
151031,
},
["Gronn di Ferro"] = {
151032,
154136,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire Zap Visual"] = {
151034,
},
["Adam's - Test Chain Cast"] = {
151036,
},
["Loot Bag"] = {
151037,
272789,
},
["Summon Powerup - Tripwire Stake - E"] = {
151042,
},
["Summon Powerup - Tripwire Stake - W"] = {
151043,
},
["Adam's - Test Chain Cast - Dummy Spell"] = {
151046,
},
["Mod Scale 70-130%"] = {
151051,
},
["Random Loot - Base Visual"] = {
151055,
},
["Forza Rituale"] = {
151056,
},
["Kill Credit: Portal Destroyed"] = {
151057,
151544,
151727,
},
["Globo delle Fiamme"] = {
151058,
194461,
226754,
226755,
232632,
232635,
232770,
232771,
232772,
429936,
},
["Lava Burst (Left Hand)"] = {
151060,
},
["Carcassa Fresca"] = {
151064,
151121,
},
["Spruzzo di Fuoco"] = {
151066,
},
["Arrivo di Rakosh"] = {
151069,
},
["Ossa Trofeo"] = {
151073,
151078,
},
["Save Auchenai: Interaction Spell"] = {
151074,
},
["Inversione Gravità"] = {
151076,
},
["Unione del Vuoto"] = {
151081,
},
["Collana dell'Amore Proibito"] = {
151084,
},
["Vincolamento Talismani"] = {
151085,
},
["Impulso del Vuoto"] = {
151086,
151254,
152964,
242980,
450960,
1238879,
1238881,
1281373,
1281374,
},
["Evocazione: Pozza Vile"] = {
151089,
151095,
151096,
151177,
151178,
151179,
},
["Evocazione: Aberrazione Cristallina"] = {
151090,
},
["Evocazione: Scheggia Cristallina"] = {
151091,
},
["Frammento Cristallino"] = {
151093,
},
["Presa Costrittrice"] = {
151094,
151097,
151133,
151146,
152226,
152227,
152243,
},
["Fearguard Aura"] = {
151099,
},
["Climb the Chain"] = {
151102,
},
["Aberrazione Cristallina"] = {
151105,
},
["Carezze Rassicuranti"] = {
151106,
},
["Cavalca Elekk"] = {
151111,
},
["Vilraggio"] = {
151113,
157019,
180122,
182375,
182413,
182415,
182679,
187554,
189952,
194781,
194783,
194810,
194811,
197848,
198303,
198305,
198306,
198307,
198806,
205368,
205370,
205383,
205391,
213901,
219084,
221090,
221105,
221106,
229243,
229244,
229248,
239635,
239636,
244472,
249995,
418476,
418477,
418480,
1215871,
1215872,
1215961,
1215985,
1218187,
1218195,
1218996,
},
["Evocazione: Elekk"] = {
151115,
},
["Creazione"] = {
151120,
273381,
273382,
361424,
445276,
},
["Cancel Timers - turn in lasso"] = {
151123,
},
["Schegge di Terra"] = {
151124,
372718,
415489,
},
["Frammento di Terra"] = {
151125,
151135,
151139,
412373,
412377,
412379,
},
["Distruzione Barricata"] = {
151126,
151147,
151148,
336053,
336634,
},
["Update Nearby Powerup Area Triggers"] = {
151129,
},
["Schiacciamento Ascensore"] = {
151130,
},
["Cancel Beam"] = {
151134,
},
["Counter Aura Removed - ping powerup"] = {
151138,
},
["Cancel Flames"] = {
151145,
},
["Drive Powerup"] = {
151150,
},
["Tiro Spezzamura"] = {
151155,
151244,
151256,
152014,
164206,
},
["Richiamo dell'Oscurità"] = {
151157,
151159,
151161,
151172,
253917,
253921,
1282005,
1282009,
1282010,
},
["Drive Powerup - Dismount"] = {
151158,
},
["Cyclone Fodder"] = {
151162,
},
["Cyclone Stalker Area Trigger 2"] = {
151167,
},
["Evocazione: Immagine del Gran Maestro Vorpil"] = {
151168,
151296,
},
["Cyclone Stalker Area Trigger 1"] = {
151169,
},
["Fiamme Terrificanti"] = {
151173,
151578,
},
["Sputo del Calcolo"] = {
151180,
},
["Evocazione: Vilsangue Instabile"] = {
151183,
151184,
151185,
},
["Crafty Spell"] = {
151186,
},
["Resina Demoniaca"] = {
151188,
},
["Mura di Luce"] = {
151189,
},
["Piazzamento Totem del Ciclone"] = {
151192,
},
["Impeto degli Ogre"] = {
151201,
},
["Cosmetic - Green Cat Mark State (5.00)"] = {
151205,
},
["Riflusso di Magma"] = {
151207,
151208,
151209,
},
["Shadowmoon Scene - Orc Cluster Explosions"] = {
151212,
},
["Rottura del Collegamento"] = {
151218,
},
["Perfora Anima"] = {
151220,
},
["Spirito dei Verrospino"] = {
151223,
151225,
151233,
},
["Crystal Assignments Scene"] = {
151234,
},
["Evocazione: Girocottero Esplodente 003"] = {
151235,
},
["Roltal Summon Visual"] = {
151236,
164535,
},
["Evocazione: Romuul"] = {
151237,
155833,
},
["Evocazione: Frizzazip"] = {
151238,
},
["Morte di Gorr'thog"] = {
151243,
},
["Gocce di Vuoto"] = {
151248,
151249,
151250,
151251,
151252,
151280,
151281,
151282,
179194,
},
["Trasporto Servitore Gelotetro"] = {
151262,
},
["Bile Tossica"] = {
151267,
151268,
151269,
272167,
466808,
},
["Raccolta Maschera"] = {
151271,
152249,
},
["Wheel of Pain Knockback"] = {
151272,
},
["Peste"] = {
151275,
},
["See Dead Laughing Skull Sparkles"] = {
151276,
},
["Satchel Charges: Summon Thaelin Darkanvil"] = {
151277,
},
["Trigger Spells"] = {
151279,
},
["Esplosione Rifornimenti"] = {
151287,
},
["Amputazione"] = {
151290,
153386,
162618,
},
["Evocazione: Lorgosh (ora Durotan)"] = {
151291,
151292,
},
["Raccolta Borsa Esplosiva"] = {
151295,
},
["Satchel Charges: Throw Satchel to Thaelin"] = {
151297,
},
["Sganciamento Uncino"] = {
151298,
},
["Chain Vehicle Exit Teleport"] = {
151299,
},
["Satchel Charges: Thaelin Satchel Controller"] = {
151302,
},
["Apertura del Vuoto"] = {
151303,
151304,
151305,
151306,
},
["Messaggio Terribile"] = {
151308,
},
["Valore dei Lupi Bianchi"] = {
151310,
},
["Ascia Spirituale"] = {
151312,
151323,
},
["Fauci del Terrore"] = {
151314,
151315,
},
["Satchel Charges: 1 Satchel"] = {
151316,
},
["Satchel Charges: 2 Satchels"] = {
151317,
},
["Satchel Charges: 3 Satchels"] = {
151318,
},
["Satchel Charges: 4 Satchels"] = {
151319,
},
["Satchel Charges: 5 Satchels"] = {
151320,
},
["Satchel Charges: 6 Satchels"] = {
151321,
},
["Limbflayer Credit"] = {
151324,
151909,
},
["Mente Oscura"] = {
151326,
},
["Cancel Dark Mind"] = {
151328,
},
["Tramortimento Magico"] = {
151329,
190182,
},
["Gorgrond - Rock Forest - Spineling - Area Trigger Knockback (JP3)"] = {
151331,
},
["Limbflayer Has Gone Crazy...er"] = {
151333,
},
["Nuke Laughing Skull Scene"] = {
151338,
},
["Smoke Bomb test area trigger"] = {
151339,
},
["Smoke Bomb Test"] = {
151340,
},
["Esplosione della Forgia"] = {
151342,
151344,
151373,
151395,
151492,
151495,
151497,
151498,
},
["Controllo Pulsazioni"] = {
151343,
196421,
244630,
287942,
},
["Kill Credit: Laughing Skull Survivors"] = {
151345,
},
["Powerup Visual - Fork"] = {
151348,
},
["Powerup Visual - Fork - Beams"] = {
151351,
},
["Evocazione: Lorgosh"] = {
151354,
151714,
},
["Evocazione: Gol'kosh"] = {
151355,
151356,
151374,
151556,
151557,
151715,
},
["Vortex: Lord Magmathar On Death"] = {
151360,
},
["Powerup Visual - Fork - Beams Periodic Launch"] = {
151365,
},
["Jump to Powerup (Get Target) - Fork, Long"] = {
151366,
},
["Totem Camo"] = {
151379,
},
["Conversation Trigger to Liadrin"] = {
151382,
151383,
},
["Furia Rossa"] = {
151388,
},
["Jump to Powerup (Get Target) - Fork, Long, Widest"] = {
151394,
},
["The Big Cannon: Big Cannon Button Pushed 02"] = {
151402,
},
["Face Jump"] = {
151417,
151418,
151458,
151474,
151476,
},
["Evocazione: Fumo Primordiale"] = {
151420,
},
["Evocazione: Elementale Oleoso Primordiale"] = {
151422,
},
["Evocazione: Roccianera Primordiale"] = {
151423,
},
["Cancel Vehicle"] = {
151426,
},
["Jump Forward (Flying) - Powerup"] = {
151428,
},
["Thaelin Forgiacupa"] = {
151430,
},
["Kill Credit - Camp 001"] = {
151433,
},
["Macigno di Fuoco"] = {
151451,
151452,
151455,
151457,
},
["The Big Cannon: Cosmetic Cannon Fire"] = {
151453,
},
["Powerup Rotating Effect -JumpForkWander"] = {
151460,
},
["Ragnatela Rovente"] = {
151461,
},
["Ragnatela Strisciante"] = {
151471,
},
["Tanks: Cosmetic Cannon Fire"] = {
151477,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 002 (JP3)"] = {
151479,
},
["Bat Idle"] = {
151485,
151500,
},
["Conclusion Scene"] = {
151486,
},
["Evocazione: Ragno Saltatore Tessimorte Corrotto"] = {
151488,
},
["Reazione di Velen"] = {
151494,
151496,
},
["Evocazione: Jagahari (Jp3)"] = {
151504,
},
["Scouting Clues: Quest Accept Dummy to D'kaan"] = {
151508,
},
["Evocazione: Discepolo Razziatempesta"] = {
151515,
},
["Uovo Vuoto"] = {
151516,
456505,
},
["Evocazione: Ragno Saltatore Tessimorte"] = {
151518,
},
["Pozza di Fuocobrado"] = {
151523,
152185,
152187,
152349,
},
["Muro Sonico"] = {
151525,
},
["Controlled Burn"] = {
151530,
},
["The Big Cannon: Big Cannon Button Pushed 01"] = {
151533,
},
["Comando Cristallino"] = {
151534,
152035,
152090,
},
["Altar of Blood (Cosmetic)"] = {
151538,
},
["Cristallo dell'Inferno Fuso"] = {
151539,
},
["Cosmetic Scale"] = {
151540,
},
["Balzo Goffo"] = {
151541,
151542,
},
["Ruggito Spaventoso"] = {
151545,
152235,
171155,
386063,
448449,
448452,
},
["Respingimento Barriera"] = {
151546,
313318,
},
["Totem Cristallino"] = {
151549,
151554,
151555,
},
["Evocazione: Rokk"] = {
151550,
},
["Dominio Schiavista"] = {
151553,
},
["Tempesta Mareale"] = {
151560,
151562,
151564,
299778,
299881,
},
["Scarica Velenosa"] = {
151565,
151569,
151570,
151571,
151573,
151574,
151576,
276048,
276054,
276159,
314329,
340279,
340280,
340281,
340283,
340285,
340286,
1241301,
1241302,
},
["Cast Spell After Delay: Fork"] = {
151567,
},
["Before We Can Leave: War Machine Fire 01"] = {
151568,
},
["Distruzione Barriera"] = {
151572,
290510,
296176,
},
["Vincolo Elementale"] = {
151580,
151583,
151604,
151605,
151606,
286963,
399242,
400128,
406159,
},
["Campo di Soppressione"] = {
151581,
151582,
151638,
161306,
161328,
161330,
161331,
161345,
161358,
162588,
162595,
246677,
246685,
246688,
248529,
249081,
347359,
353448,
363740,
1232539,
1257747,
1269283,
1269286,
1282950,
1298991,
},
["Evocazione: Rifugiato di Telmor"] = {
151585,
},
["Conversation Trigger to Maladaar"] = {
151586,
151587,
},
["What the Draenei Found: Effects"] = {
151589,
},
["Turn Creature into Monster/Hostile"] = {
151590,
},
["Before We Can Leave: Explosive Timer"] = {
151592,
},
["Debole"] = {
151593,
},
["Conversation Trigger to Stormreaver Captive"] = {
151594,
151631,
151633,
151662,
},
["Conversation Trigger to Player"] = {
151595,
151596,
151632,
151634,
151635,
151663,
151664,
},
["No NPC Damage Below 45-90%"] = {
151597,
},
["Before We Can Leave: Satchel Charge Explosion"] = {
151599,
},
["Before We Can Leave: Iron War Machine Explosion"] = {
151600,
},
["Ping Creator"] = {
151603,
},
["Cosmetic Death"] = {
151607,
351625,
355194,
356795,
},
["Wants to Drive"] = {
151612,
},
["Esplosione di Ferro"] = {
151621,
151628,
151692,
},
["Interiora Carnose"] = {
151629,
151636,
151689,
151690,
},
["Remove Quest Invis 11"] = {
151642,
},
["Frostfire Ridge Intro Graveyard Aura"] = {
151645,
},
["Evocazione: Saccheggiatore Razziatempesta"] = {
151653,
},
["Frostfire Intro - Client-Side Flavor"] = {
151654,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 003 (JP3)"] = {
151655,
},
["Fuoco di Supporto: Cieli Nerissimi"] = {
151659,
},
["Cieli Nerissimi"] = {
151661,
151694,
},
["Limbs Akimbo"] = {
151665,
},
["Kill Credit - Gorgrond - Spineling Spires - Jagahari the Protector Quest - Kill Credit (JP3)"] = {
151671,
},
["3 Borse"] = {
151674,
},
["2 Borse"] = {
151677,
},
["1 Borsa"] = {
151678,
},
["Ammaccarmatura"] = {
151685,
},
["Evocazione: Lupi Bianchi"] = {
151688,
},
["Scouting Clues: Quest Accept"] = {
151695,
},
["Follow The Tracks: Quest Accept"] = {
151696,
},
["Evocazione: Igrimar"] = {
151713,
},
["Kill Credit - Gorgrond - Spineling Spires - Muddy Waters Quest - Kill Credit (JP3)"] = {
151717,
},
["Arco di Lava"] = {
151720,
},
["Fuoco della Macchina da Guerra"] = {
151721,
},
["Conversation Area Trigger"] = {
151723,
174817,
},
["Evocazione: Tenenti dei Lupi Bianchi"] = {
151728,
},
["Fuoco Razziatore"] = {
151730,
},
["Schiantato!"] = {
151733,
},
["Jagahari joins the group"] = {
151736,
},
["Raccolta di Gas"] = {
151738,
},
["Evocazione: Concentrazione Magica"] = {
151739,
},
["Chain Range"] = {
151740,
},
["Summon Frost Wolf Taxi"] = {
151741,
151743,
154276,
154277,
162072,
},
["Catene Avvinghianti"] = {
151749,
},
["Ingranaggi"] = {
151753,
155375,
},
["Telmor: Summon Nitrin Guardian"] = {
151754,
},
["Telmor: Maintain Summon - Nitrin Guardian"] = {
151759,
},
["Roccianera Ardente"] = {
151760,
151762,
151773,
},
["Spararocce degli Ogre"] = {
151768,
151770,
},
["Roccianera Caricata"] = {
151769,
},
["Evocazione: Roccianera Caricata"] = {
151771,
},
["Mortar Rocket TEST"] = {
151772,
},
["Send General Trigger 30"] = {
151776,
},
["Force Cast Threat List"] = {
151777,
151779,
151781,
},
["Send General Trigger 31"] = {
151778,
151780,
},
["Cleansing Ward"] = {
151782,
151784,
151785,
},
["Tempesta di Catene"] = {
151786,
151799,
},
["Send General Trigger 99"] = {
151787,
152398,
155117,
},
["Dono di Aku'mai"] = {
151792,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Mostruosità"] = {
151801,
152273,
},
["Telmor: Summon Blood Golem Guardian"] = {
151802,
},
["Telmor: Maintain Summon - Blood Golem Guardian"] = {
151803,
},
["Launch Task: Kill Stormreavers"] = {
151805,
},
["Tiro Catena"] = {
151806,
316057,
316059,
325882,
},
["Salto Frantumante"] = {
151809,
151811,
151817,
175450,
175451,
183700,
203945,
203946,
203947,
470727,
470756,
1245157,
},
["Bomba Congelata"] = {
151810,
152190,
152267,
},
["Medium Leap (Front, Short)"] = {
151812,
},
["Pioggia Penetrante"] = {
151813,
151814,
151815,
152884,
424969,
424972,
425001,
},
["Post Jump-to Slowfall"] = {
151819,
},
["Evocazione: Spiriti Draenei"] = {
151823,
151825,
},
["Martello delle Fiamme"] = {
151827,
151830,
151846,
151873,
151882,
},
["Anime Vincolate"] = {
151831,
284291,
288802,
288804,
288839,
288841,
1295909,
1295910,
1295911,
},
["Martello della Fiamma"] = {
151832,
151833,
151834,
151850,
},
["Esplosione di Lamaspina"] = {
151838,
},
["Boss Emote: Total Time"] = {
151841,
},
["Adam's Hunter's Mark Aura"] = {
151845,
},
["Jagahari Responds: Objective Completed- Spikey Club (JP3)"] = {
151851,
},
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Sirena Rilevamento Pericoli"] = {
151855,
},
["Pulling Strike"] = {
151856,
},
["Catapulte e Mammuceronti"] = {
151857,
},
["Collegamento Ardente"] = {
151859,
151867,
154961,
162308,
},
["Lenza"] = {
151865,
166855,
175303,
247830,
437883,
},
["Fire Line - I'm New"] = {
151866,
},
["Geomancer Visual"] = {
151868,
},
["Inseguitore"] = {
151869,
200258,
},
["Vai Vai Vai"] = {
151874,
229882,
},
["Estensione Attivatore"] = {
151876,
},
["Big Plant Death Response"] = {
151877,
},
["Nuke Laughing Skull Credit"] = {
151883,
},
["Clonazione"] = {
151884,
},
["Trasformazione Potenziamento: Generico"] = {
151885,
},
["Teletrasporto: Miniere dei Magliorosso"] = {
151895,
169762,
},
["Dominazione Ostentata"] = {
151896,
},
["Desummon Minions"] = {
151901,
},
["See Outcast Chat Bubbles"] = {
151902,
},
["Fossa di Braci Fiammeggianti"] = {
151907,
},
["Carica Fiammeggiante"] = {
151911,
151922,
151981,
151982,
151983,
176359,
176360,
176386,
176387,
176389,
176391,
233098,
255780,
263244,
375431,
375436,
375439,
375447,
375449,
375455,
375465,
375486,
419196,
419203,
},
["Drive Powerup - Autotarget"] = {
151912,
},
["Detonate Visual"] = {
151919,
},
["Cavalca Lupo Bianco"] = {
151920,
},
["Durotan Cosmetic Prevention Aura"] = {
151921,
},
["Detonate Aftermath"] = {
151926,
},
["Scoria Bruciante"] = {
151927,
151946,
151956,
152913,
152918,
152938,
152939,
153227,
163726,
163744,
},
["Melma Disgustosa"] = {
151928,
151929,
},
["Search for Kaz Clean-Up"] = {
151930,
},
["Pasto Cucinato"] = {
151931,
},
["Focus on Player"] = {
151932,
151938,
191157,
191158,
},
["Limbflayer Escort Control"] = {
151933,
151939,
},
["Trasporto Carne"] = {
151936,
408563,
1253620,
},
["Go go go Charged Visual 2"] = {
151940,
},
["Go go go Charged Visual"] = {
151941,
},
["Shadowmoon Gronn Warning Sound"] = {
151948,
},
["Shadowmoon Gronn Warning Aura"] = {
151950,
},
["Shadowmoon Gronn Threat"] = {
151951,
},
["Shadowmoon Gronn Threat Aura"] = {
151952,
},
["Cristallomanzia"] = {
151955,
151958,
},
["Ogre Drag"] = {
151959,
},
["Rabbia dello Schiavista"] = {
151965,
},
["What the Draenei Found: Summon Outro"] = {
151967,
},
["Arrive at Outcast Camp"] = {
151969,
},
["Occhio di Mordresh"] = {
151970,
},
["Shadowmoon Scene - Looming Army"] = {
151972,
},
["Volume a 11"] = {
151973,
151974,
151975,
151976,
},
["Spine della Scoria"] = {
151992,
},
["Veleno Putrescente"] = {
151998,
151999,
},
["Charges Remaining: Summon Satchel Charge C"] = {
152002,
},
["Spine d'Ossidiana"] = {
152015,
152037,
152065,
152066,
},
["Effetto Fango"] = {
152017,
},
["Rifornimenti dei Magliorosso"] = {
152022,
152034,
152036,
},
["Cognac d'Alterac Caldo"] = {
152028,
},
["Forbidden Knowledge: Complete"] = {
152053,
},
["Kura's Vengeance: Complete"] = {
152054,
},
["The Purge of Veil Shadar: Complete"] = {
152055,
},
["Trasporto Orchi"] = {
152056,
159541,
},
["Powerup Visual - Loot - Wander Cloud"] = {
152059,
},
["Shadow Orbs (Spawn Spell)"] = {
152064,
170643,
},
["What the Draenei Found: Complete"] = {
152068,
},
["Ping Iskar 1"] = {
152070,
},
["Bolas Folgoranti"] = {
152073,
152089,
},
["Ping Iskar 0"] = {
152074,
},
["Powerup Visual - Loot - Jump Back"] = {
152075,
},
["Barum and Melani Escape: Summon Barum"] = {
152076,
},
["Fiamme Potenziate"] = {
152091,
152092,
},
["Trappola di Radici Lanciata"] = {
152093,
},
["Sguardo Congelante"] = {
152094,
152095,
152096,
},
["Evocazione: Cucciolo della Stirpegelida"] = {
152097,
152098,
152099,
152102,
},
["I just threw Wander Clouds"] = {
152100,
},
["Evocazione: Veleno di Aku'mai"] = {
152103,
152104,
152105,
152106,
},
["Rito della Supremazia"] = {
152107,
325360,
325371,
325390,
325723,
325724,
325791,
327440,
},
["Bombardamento di Fuoco"] = {
152113,
},
["Lucidità d'Intento"] = {
152118,
},
["Sparkle Marker"] = {
152125,
},
["Throne Room Secondary Condition Aura"] = {
152134,
},
["Throne Room Backup Ogre Aura"] = {
152135,
},
["Optional Boss Killed Cosmetic"] = {
152137,
},
["Play Cyclone Scene"] = {
152138,
},
["Fire of Aku'mai Visual"] = {
152140,
},
["Fire of Aku'mai Smoke Visual"] = {
152141,
},
["Vision of Aku'mai Cosmetic"] = {
152142,
},
["Lava Caster Visual"] = {
152148,
},
["What the Draenei Found: Summon Darktalon A"] = {
152149,
},
["Scatto di Veleno"] = {
152152,
256522,
298543,
298544,
298545,
},
["Pugnale Fluttuante"] = {
152153,
},
["Powerup Visual - Drive"] = {
152155,
},
["Summon and Drive Powerup -  Jump Back"] = {
152156,
},
["Wants to Drive - Auto Overharge"] = {
152157,
},
["Rituale d'Ombra"] = {
152158,
160603,
425172,
435471,
1238244,
},
["What the Draenei Found: Summon Darktalon B"] = {
152159,
},
["Nuvola di Bile"] = {
152160,
152161,
152163,
},
["Drive Powerup, me, auto-charge"] = {
152162,
},
["Cosmetic - Orc Male Carrying Iron Horde Crate 01"] = {
152167,
180808,
180809,
},
["Morto Fluttuante"] = {
152171,
160467,
178094,
},
["Harness Crystals"] = {
152172,
153162,
},
["Pugno Rotante del Drago"] = {
152175,
158221,
196742,
451767,
},
["Kiln Kick"] = {
152177,
},
["Kiln Fire"] = {
152178,
},
["Gorgrond Clefthoof: Chain to Left Tusk"] = {
152181,
},
["Gorgrond Clefthoof: Chain to Right Tusk"] = {
152182,
},
["Spawn Dead and On Fire"] = {
152186,
167968,
},
["Wrought Iron Havoc: Black Powder Keg - Explosion"] = {
152197,
},
["Gazebosplosion Aura"] = {
152199,
160468,
},
["Karabor Aftermath Aura"] = {
152205,
},
["Rooter joins the group"] = {
152206,
},
["Kill Credit - Gorgrond - Stray Animal -  Rooter the Ravenous Quest - Kill Credit (JP3)"] = {
152207,
},
["Rampicante Costrittore"] = {
152210,
152218,
152224,
152231,
152232,
152233,
152287,
},
["Guardia del Corpo"] = {
152212,
152213,
188738,
211945,
212145,
213871,
216090,
217849,
218154,
218603,
219995,
220125,
220212,
220814,
221496,
221625,
221713,
222070,
222080,
222365,
222820,
222827,
222842,
222964,
229258,
231701,
},
["Spezzatino di Murloc"] = {
152214,
152215,
152303,
},
["Infiorescenza Ardente"] = {
152216,
417772,
426524,
427506,
427507,
},
["Evocazione: Radicus"] = {
152219,
},
["Euforia"] = {
152222,
331937,
338838,
},
["Wrought Iron Havoc: Iron Horde Crate - Open"] = {
152228,
},
["Raccolta Cristalli"] = {
152230,
152345,
152346,
199098,
},
["Idratazione Curativa"] = {
152241,
152242,
},
["Adattamento"] = {
152244,
195756,
195845,
195885,
195895,
214027,
234756,
235757,
264702,
273890,
273933,
274072,
274073,
274075,
274076,
274079,
336135,
336136,
336145,
336146,
},
["Detonazione Frammentata"] = {
152247,
152248,
158695,
158696,
},
["Schizzo"] = {
152251,
},
["Clean Up Throne Room Auras"] = {
152260,
},
["Sigilli Potenziati"] = {
152263,
172319,
},
["Climb the Chain Cancel"] = {
152264,
},
["Pugno ad Ago"] = {
152265,
},
["Pugno Perforante"] = {
152266,
},
["Setup"] = {
152271,
},
["Trial Step Road Sign (Green)"] = {
152272,
},
["Trial Step Road Sign State"] = {
152274,
},
["Cancel Secondary Phase Aura"] = {
152275,
},
["Gestione della Rabbia"] = {
152278,
},
["Soffio di Sindragosa"] = {
152279,
155166,
155168,
174552,
175546,
175796,
303753,
1226969,
1231316,
1234304,
1249658,
},
["Assalto del Viticcio"] = {
152282,
},
["Evocazione: Artigliocupo A"] = {
152285,
},
["Evocazione: Artigliocupo B"] = {
152286,
},
["Sbriciolamento"] = {
152289,
152322,
152323,
171028,
171032,
374013,
1293909,
},
["Spruzzo di Cenere"] = {
152298,
152299,
},
["Murloc Schiacciato"] = {
152300,
},
["Rituale Sacrificale"] = {
152308,
156708,
162584,
1306962,
1306965,
},
["Purple Shadowy"] = {
152311,
},
["Area Trigger - Baby Centipede"] = {
152321,
},
["Sabotaggio Macchina da Guerra"] = {
152324,
155930,
},
["Get the Ogre: Summon Cosmetic Slavemaster Ok'mok"] = {
152326,
},
["Carica Sbriciolante"] = {
152329,
152334,
},
["Get the Ogre: Chain to Demon Master"] = {
152330,
},
["Get the Ogre: Captured"] = {
152332,
},
["Get the Ogre: Vehicle Chain Bunny Force Cast"] = {
152337,
},
["Gorgrond - Giant Cauldron - Pick Up Centipede (JP3)"] = {
152340,
},
["Get the Ogre: Wrist Manacles"] = {
152342,
},
["Fuori dai Confini (Guinzaglio dell'Orda BlizzCon 6.0)"] = {
152344,
},
["Volo della Fenice"] = {
152348,
342474,
},
["Fuoco Medio"] = {
152352,
159946,
},
["Taglio Profondo"] = {
152354,
162295,
449584,
449585,
},
["Vortice di Lance"] = {
152362,
152363,
331718,
331721,
393432,
463193,
},
["Evocazione: Y'kish (Jp3)"] = {
152367,
},
["Raffica dell'Annientatore"] = {
152368,
152371,
152372,
152409,
},
["Carica dell'Annientatore"] = {
152373,
},
["Impulso Congelato"] = {
152746,
153173,
194909,
195750,
},
["Carica di Ferro"] = {
152747,
152754,
152766,
152798,
152912,
153011,
254162,
254163,
254164,
},
["Kill Credit - Gorgrond - Giant Cauldronl -  Live Centipede Quest - Kill Credit (JP3)"] = {
152377,
},
["Fuori dai Confini (Guinzaglio dell'Alleanza BlizzCon 6.0)"] = {
152381,
},
["Armatura dell'Annientatore"] = {
152387,
},
["Shadowy Ghost Visual (Purple)"] = {
152388,
250609,
278810,
284675,
295711,
},
["Rabbia Incontenibile"] = {
152393,
152400,
152413,
152415,
152416,
},
["Sharptusk Lake: Maintain Summon - Illona Guardian"] = {
152399,
},
["Talador Farm: Summon Illona Guardian"] = {
152401,
},
["Summon Swiftshadow Attack (Jp3)"] = {
152403,
},
["Send General Trigger 40"] = {
152408,
},
["Aura, Large Blue"] = {
152410,
},
["Aura, Large Green"] = {
152411,
},
["Aura, Large Red"] = {
152412,
},
["Behemoth"] = {
152419,
152420,
},
["Iceberg Galleggiante di Bipsi"] = {
152421,
},
["Rafting Visual (Ice)"] = {
152422,
},
["Send General Trigger 41"] = {
152424,
},
["Riempimento Barra"] = {
152435,
152465,
},
["Evocazione: Orda di Ferro"] = {
152436,
152450,
152454,
152459,
154642,
156695,
164467,
164472,
},
["Forcecast Summon Iron Horde Wave 1"] = {
152437,
},
["Cancel Progress Bar"] = {
152438,
},
["Bastion Rise: Nuke Client-Side Scene"] = {
152444,
},
["Bastion Rise: Client-Side Fire Scene Controller"] = {
152445,
},
["Cratere Martellante"] = {
152446,
152449,
152458,
152472,
},
["Forcecast Summon Iron Horde Wave 2"] = {
152451,
},
["Luce Curativa"] = {
152453,
196809,
196817,
198930,
198931,
231542,
276724,
383939,
430981,
1224761,
},
["Forcecast Summon Iron Horde Wave 3"] = {
152455,
},
["Forcecast Summon Iron Horde Boss Wave"] = {
152460,
},
["Crushto Dies Last"] = {
152463,
},
["Send General Trigger 42"] = {
152464,
},
["Macchina Sintonizzatrice"] = {
152466,
},
["Bastion Rise: Fires Scene"] = {
152467,
},
["Summon Visual Bunny"] = {
152473,
},
["Forcecast Summon Visual Bunny"] = {
152474,
},
["Prova di Fuocofuria"] = {
152475,
152604,
152664,
178626,
178627,
},
["Visual Bunny"] = {
152477,
152482,
},
["Clear Nearby Blocks"] = {
152479,
},
["Big Lightning Visual"] = {
152483,
},
["Lightning Finale"] = {
152485,
},
["Clear Elekk Lake Visual Bunny"] = {
152487,
},
["Forcecast Clear Elekk Lake Visual Bunny"] = {
152488,
},
["Sputo di Petrolio"] = {
152490,
},
["Cosmetic - Smoke Transform"] = {
152491,
},
["Borsa Esplosiva"] = {
152496,
152497,
152507,
},
["Bird Attack on Pride Leader Response"] = {
152501,
},
["Cannot Move Aura"] = {
152503,
},
["Powerup - Area Trigger - Checkpoint - OnSpawn"] = {
152504,
},
["Cannot Mine Aura"] = {
152505,
},
["Powerup Visual - Checkpoint"] = {
152506,
},
["Powerup - Generic Effect - no zap"] = {
152509,
},
["Trofeo del Cacciagronn"] = {
152510,
152512,
152513,
152514,
},
["Ritiro"] = {
152511,
312622,
},
["Polvere Nera"] = {
152520,
216230,
319175,
319178,
319190,
1269565,
1269634,
},
["Cosmetic - Autoattack Override - 1H Melee Attack"] = {
152522,
},
["Cosmetic - 1H Melee Attack Mainhand"] = {
152523,
},
["Cosmetic - 1H Melee Attack Offhand"] = {
152524,
},
["Provviste Bruciate"] = {
152525,
},
["Camp Burned"] = {
152527,
},
["Withdraw Eligible Ping"] = {
152529,
},
["Accensione Fiammifero"] = {
152536,
152537,
152596,
},
["Vaso di Petrolio"] = {
152541,
152546,
},
["Check Point Invis, Blue"] = {
152543,
},
["Check Point Invis, Green"] = {
152544,
},
["Check Point Invis, Red"] = {
152545,
},
["Check Point Invis, Purple"] = {
152547,
},
["Check Point Invis, End"] = {
152549,
},
["Summon Skreek on Red (Y'kish Owl)"] = {
152551,
},
["Piedi Ricoperti di Petrolio"] = {
152553,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Rituale d'Ombra 2"] = {
152557,
},
["Buco di Energia Nera"] = {
152558,
152588,
},
["Fuoco di Barricata"] = {
152559,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Refugee Concerns"] = {
152567,
152595,
},
["Marcio's Test Aura [DNL]"] = {
152570,
},
["Borseggio Difensore di Karabor"] = {
152572,
},
["Ordine di Morte: Sbudellamento"] = {
152575,
},
["Aggiornamento Movimento"] = {
152576,
},
["Magmolatus Dies Last"] = {
152582,
},
["Scivolata e Caduta"] = {
152583,
},
["Scadenza"] = {
152585,
},
["Schiacciamento Ragnetto delle Braci"] = {
152586,
},
["Piede Pesante"] = {
152597,
152720,
296817,
298626,
298651,
299057,
299060,
299164,
299261,
},
["Ordine di Morte: Calpestamento"] = {
152602,
},
["Soffio Fuso"] = {
152613,
152614,
152615,
},
["Mostra Storia Corsa"] = {
152616,
},
["Get the Ogre: Chain to Rangari D'kaan"] = {
152638,
},
["Ordine di Morte: Picchiata"] = {
152640,
},
["Avviso del Contadino"] = {
152641,
},
["Plant Attackers"] = {
152646,
},
["Cosmetic - Kick"] = {
152648,
},
["Animale in Gabbia"] = {
152651,
152653,
},
["Self Destruction: Play Scene"] = {
152652,
},
["Self Destruction: Thaelin's Cower - QZ-S 1 Aura Vision Rq'd"] = {
152655,
},
["Scudo della Pistola"] = {
152656,
},
["Dorogg Encounter Secondary Condition Aura"] = {
152659,
},
["Esplosione Scudo"] = {
152660,
152677,
152716,
204208,
312872,
},
["Armi dell'Orda di Ferro"] = {
152666,
152675,
},
["Evocazione: Mammuceronte"] = {
152667,
},
["Spazzata di Zanna"] = {
152668,
152669,
152670,
},
["Cancel Dorogg Encounter Secondary Condition Aura"] = {
152671,
},
["Self Destruction: Client-Side Fire Scene Controller"] = {
152673,
},
["Inizio Giro"] = {
152676,
},
["Frantumazione Punto di Staccionata"] = {
152678,
},
["Frantumazione di Manrovescio"] = {
152679,
},
["Chain Gronn"] = {
152680,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Runa dell'Ombra 1"] = {
152684,
170037,
},
["Runa dell'Ombra"] = {
152688,
152690,
152696,
164698,
164699,
164700,
170039,
170041,
170042,
227438,
},
["Runa dell'Ombra 2"] = {
152691,
170036,
},
["Jump to Safety"] = {
152692,
},
["Runa dell'Ombra 3"] = {
152695,
170038,
},
["Self Destruction: Prototype Fires Scene"] = {
152699,
},
["Purple Dark Banish State"] = {
152704,
},
["Wooden Explosion (Smaller)"] = {
152705,
161458,
},
["Sotto Attacco"] = {
152714,
268428,
367570,
},
["Sabotaggio Equipaggiamento del Gronn"] = {
152715,
},
["Forma di Drago"] = {
152718,
294505,
294875,
},
["Summon Red Saberon Servent Snip Scene (Jp3)"] = {
152719,
},
["Summon Saberon Holding Red 000 (Jp3)"] = {
152721,
},
["Summon Saberon Holding Red 001 (Jp3)"] = {
152722,
},
["Summon Saberon Holding Red 002 (Jp3)"] = {
152723,
},
["Assalto Lacerante"] = {
152724,
268007,
303501,
375937,
442442,
1288485,
1288486,
},
["Salto verso il Potenziamento"] = {
152725,
},
["Evocazione: Oliatore di Ferro"] = {
152729,
},
["Forcecast Summon Iron Oiler"] = {
152730,
},
["Ride Vehicle (Pacify)"] = {
152731,
},
["Magnetovuoto"] = {
152732,
152736,
152737,
152743,
152752,
},
["Kill Cultists Transform"] = {
152733,
152738,
},
["Dummy Spell - Y'kish responds to Greatscar Final Fight"] = {
152734,
},
["Sacrifice: Completion Spell"] = {
152739,
},
["Free Yrel: Unarmored 01"] = {
152740,
},
["Cavalcatura Legata"] = {
152751,
152936,
152957,
},
["Powerup Visual - Pitstop - Powermonger Basic"] = {
152756,
},
["Peone Armato"] = {
152758,
},
["Spasmi della Morte"] = {
152759,
},
["Powerup - Area Trigger - Pitstop - OnSpawn"] = {
152760,
},
["[UNUSED]Fog of War Machines: Quest Complete/Abandon"] = {
152761,
},
["DISATTIVATO"] = {
152762,
},
["Powerup Visual - Pitstop - Rocketeer Basic"] = {
152763,
},
["Powerup Visual - Pitstop - Wanderluster Standard"] = {
152764,
},
["Scala 135-150%"] = {
152765,
},
["Forma di Fantasma di Sah'rhee"] = {
152767,
},
["Ora di Mangiare"] = {
152774,
161196,
161530,
161531,
161534,
161539,
161540,
161553,
162415,
163166,
163189,
164014,
175169,
175170,
175171,
175172,
179382,
181936,
181938,
181939,
181940,
181941,
181942,
185199,
185200,
212364,
212373,
212375,
213143,
214275,
214305,
214311,
327027,
327039,
327085,
327086,
327089,
360903,
360904,
360905,
360908,
372803,
1228451,
1228468,
1228470,
1228471,
},
["Divampante Fulgore degli Ogre"] = {
152775,
},
["Gronnonata"] = {
152777,
152778,
},
["Saluti"] = {
152779,
152780,
152892,
225656,
307890,
461559,
},
["Aspetto del Guardiano"] = {
152782,
},
["Evocazione: Talbuk"] = {
152783,
},
["Scala Gronn"] = {
152784,
},
["Evocazione: Cavalcagronn"] = {
152788,
},
["Scala 65-80%"] = {
152790,
},
["Rapimento del Gronn"] = {
152793,
},
["Overwhelming"] = {
152794,
},
["Send Event"] = {
152795,
152802,
152810,
152924,
152926,
152928,
153619,
153633,
153682,
153729,
154141,
154156,
154364,
154366,
154388,
154404,
154704,
154707,
154710,
154770,
155537,
155541,
155547,
155804,
155887,
156024,
156616,
156794,
156808,
156809,
156812,
156813,
156873,
157046,
157499,
157500,
157565,
158129,
158551,
158552,
158561,
158572,
158582,
158583,
158650,
158651,
158793,
158865,
158868,
159764,
159767,
159976,
160023,
160831,
161046,
161047,
161051,
161054,
161055,
161058,
161463,
161490,
161491,
161492,
161743,
161754,
162556,
162564,
162635,
162790,
163380,
163548,
163549,
164382,
164386,
164475,
164633,
164658,
164661,
164679,
164680,
164970,
164992,
165157,
165172,
165270,
165852,
165856,
165992,
166410,
166411,
166412,
166776,
166777,
167658,
167662,
167743,
168053,
168055,
168152,
168220,
168221,
168268,
168497,
168818,
168917,
169296,
169314,
169323,
169347,
169618,
169619,
169915,
169947,
170948,
173198,
173970,
174012,
175081,
179305,
180497,
181030,
181109,
181110,
181111,
181898,
182386,
182394,
182396,
182397,
182402,
182403,
182553,
182555,
183177,
183178,
183184,
183186,
183380,
183382,
183387,
183388,
183714,
183716,
184208,
186395,
186664,
186707,
187046,
188834,
189678,
191345,
191356,
196066,
196399,
196825,
196826,
196886,
196887,
197120,
197337,
197338,
197339,
197340,
197519,
199316,
199326,
199605,
199632,
199757,
200096,
201320,
202280,
202492,
202962,
204124,
204129,
204130,
204131,
204191,
204193,
204194,
204200,
204202,
204203,
204322,
204323,
204325,
204326,
204815,
205130,
205193,
205194,
205195,
207467,
207568,
207570,
207950,
208312,
208315,
208316,
208317,
208324,
208491,
208496,
208982,
210200,
214745,
214943,
215091,
215574,
215577,
215579,
221386,
222304,
222429,
222435,
223328,
223452,
224020,
224021,
224058,
224160,
224262,
224361,
225475,
225483,
225490,
228349,
228544,
228580,
229505,
229715,
229719,
232764,
232824,
232914,
233148,
233425,
234407,
234590,
234593,
234595,
234832,
243678,
244082,
244083,
244119,
244563,
246788,
247265,
247295,
247297,
247299,
247903,
247907,
247979,
248109,
248388,
248391,
248393,
248613,
248708,
248710,
248717,
250371,
250860,
251001,
251168,
251169,
251991,
251996,
251997,
252657,
254004,
254096,
254371,
254938,
255347,
255348,
255353,
255355,
255356,
255357,
255358,
255359,
256412,
256426,
256431,
256448,
257009,
257796,
258129,
258392,
259924,
260236,
260238,
260239,
260298,
260299,
260346,
260424,
260499,
260500,
260501,
260502,
260743,
260744,
260745,
260746,
260747,
260748,
262352,
262353,
262354,
262355,
262356,
262452,
262453,
263354,
263726,
263968,
264414,
264852,
264853,
264854,
264856,
264978,
264979,
264980,
264981,
269196,
269385,
272141,
272328,
274620,
274652,
274653,
274654,
274655,
274656,
274657,
274658,
274659,
274660,
274661,
274662,
274663,
276670,
277727,
280804,
281552,
281618,
281619,
281623,
281624,
282693,
282696,
283639,
283788,
283841,
284746,
284982,
286307,
286677,
287529,
297926,
298560,
301732,
301733,
302541,
305568,
306450,
314781,
317028,
317036,
319270,
319561,
320292,
326117,
326119,
326687,
326688,
328598,
331739,
332286,
333592,
333665,
335405,
340610,
341376,
344062,
381345,
398596,
},
["Attivatore"] = {
152796,
152803,
152811,
152925,
152927,
152929,
154138,
187509,
312650,
364257,
},
["Forcecast"] = {
152797,
152804,
152826,
153406,
154338,
154342,
154387,
154408,
155805,
156811,
156815,
156874,
},
["Vortice del Vuoto"] = {
152800,
152801,
316754,
316755,
},
["Free Yrel: Unarmed"] = {
152805,
},
["Magma Instabile"] = {
152806,
164771,
164773,
164774,
164775,
164776,
164804,
462983,
},
["Schiavista Ok'mok"] = {
152807,
153168,
155875,
},
["Ossa Risonanti"] = {
152816,
192557,
274036,
},
["Parola d'Ombra: Fragilità"] = {
152819,
},
["Rescue Talbuk: Interaction Spell"] = {
152820,
},
["Rapimento del Gronn di Ferro"] = {
152823,
},
["Giro"] = {
152825,
207413,
210112,
213331,
245298,
245305,
247989,
},
["Scala 20-30%"] = {
152827,
},
["Smemorato"] = {
152828,
},
["Evocazione: Totem Vitale Corrotto"] = {
152830,
},
["Aura del Totem Vitale Corrotto"] = {
152833,
},
["Cure del Totem Vitale Corrotto"] = {
152834,
},
["CC Check"] = {
152844,
},
["Free Yrel: Setting It Up - Summon Cosmetic Slavemaster Ok'mok"] = {
152846,
},
["Break CC"] = {
152851,
},
["Spineling Crevice: Chain to Rangari D'kaan"] = {
152857,
},
["Talador Scene - Beach Explosions"] = {
152861,
},
["Ombra del Corvo"] = {
152862,
},
["Esplosione Suprema di Magma"] = {
152864,
178676,
},
["Rilevamento Pericoli"] = {
152874,
},
["Zona Pericolosa"] = {
152875,
},
["Jump Forward to Humanoid2 (Get Target)"] = {
152877,
},
["Raccolta Talbuk"] = {
152879,
},
["Auto-Detecting Parachute (Grounded)"] = {
152882,
},
["Auto-Detecting Parachute (Check)"] = {
152886,
},
["Aliante Autoincartante"] = {
152887,
},
["Auto-Detecting Parachute (Parent)"] = {
152889,
},
["Furtività Saberon"] = {
152891,
},
["Cura Solare"] = {
152893,
},
["Throw Y'kish Potion (JP3)"] = {
152895,
},
["Free Yrel: Force Reaction Controller"] = {
152898,
},
["Camuffamento da Schiavo"] = {
152899,
},
["Send Sah'rhee Spawn Event"] = {
152900,
},
["Aliante Autoincartante Iniziale"] = {
152901,
},
["Evocazione: Segatronchi di Ferro da Smantellare"] = {
152903,
152904,
161488,
161489,
},
["Creazione Monile dell'Aria"] = {
152906,
},
["Post Turn Update"] = {
152907,
},
["Auto-Detecting Parachute - Can Use"] = {
152909,
},
["Dissoluzione di Massa Totale"] = {
152910,
},
["Auto-Detecting Parachute - Can Use Cooldown"] = {
152915,
},
["Evocazione: Beldos"] = {
152920,
153403,
153404,
153446,
},
["Free Yrel: Unarmored 02"] = {
152922,
},
["Free Yrel: Unarmored 03"] = {
152923,
},
["Summon Greatscar Opening Snip Scene"] = {
152931,
},
["Lancio Ardente"] = {
152941,
},
["Rievocazione Potenziamento"] = {
152942,
},
["Potenziamento al Lazo"] = {
152943,
315643,
316043,
},
["Assalto Santificato"] = {
152954,
163559,
163583,
165064,
165065,
169705,
},
["Attacco del Corvo Sfregio"] = {
152956,
},
["Attivazione Ordigno"] = {
152958,
156075,
},
["You Can Summon Gazlowe's Solution"] = {
152959,
177843,
},
["Distorsione d'Anima"] = {
152960,
236658,
},
["Rovine Cadenti"] = {
152963,
152965,
152966,
152967,
162579,
162580,
162583,
162585,
162590,
193267,
193270,
193271,
193273,
198717,
198719,
202059,
202063,
202066,
202092,
202093,
202094,
251059,
259763,
259765,
259766,
304203,
306526,
306529,
349997,
350008,
365802,
365810,
369212,
436848,
436849,
452018,
452019,
},
["Esplosione Nova Gassosa"] = {
152968,
},
["Explosion Wind Impact"] = {
152969,
},
["Vortice Pungente"] = {
152971,
152972,
239402,
239405,
239406,
240919,
240920,
240922,
242482,
},
["Esistenza Anomala"] = {
152976,
},
["Jailor Quest: Accept"] = {
152977,
},
["You Can't Summon Gazlowe's Solution"] = {
152980,
152981,
},
["Sabotatore"] = {
152983,
},
["Autocannon Ready"] = {
152984,
},
["Sovrascrittura"] = {
152985,
},
["Explosion Wind Impact + Vertical Plume"] = {
152986,
154943,
},
["Tempesta del Distruttore"] = {
152987,
161121,
167819,
167935,
177380,
},
["Ultimi Riti"] = {
152992,
174559,
175550,
},
["Holy Fill Precast"] = {
152993,
},
["Evocazione: Difensore (Maschio)"] = {
152994,
152996,
},
["Evocazione: Difensore (Femmina)"] = {
152995,
152997,
},
["Lancio Mazza Ferrata"] = {
153003,
},
["Spellbar Cast Visual"] = {
153004,
},
["Luce Consacrata"] = {
153006,
153024,
156746,
},
["Riconquista Anima"] = {
153007,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit (JP3)"] = {
153017,
},
["Polvere Cadente"] = {
153019,
288603,
456177,
},
["Spirito Draenei"] = {
153020,
153021,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 02 (JP3)"] = {
153022,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 03 (JP3)"] = {
153023,
},
["Potenziamento Conservato"] = {
153025,
},
["Costrutto di Difesa di Auchindoun"] = {
153030,
156885,
156887,
156890,
156893,
},
["Stato Turibolo"] = {
153031,
},
["Anima Ritornata"] = {
153033,
},
["Polvere Cadente con Rocce"] = {
153036,
},
["Bersaglio: Potenza di Fuoco Massima"] = {
153050,
153078,
153081,
153083,
},
["UNUSED RJH"] = {
153054,
153056,
},
["Incendio e Saccheggio"] = {
153055,
},
["Abbattimento Muro"] = {
153059,
},
["Indegno"] = {
153060,
198189,
198190,
231755,
334016,
414022,
1312424,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Rottura Roccia"] = {
153062,
},
["Degno"] = {
153063,
232214,
355794,
356415,
},
["Powerup Visual - Jump, Grabbed"] = {
153065,
},
["Potenza Vapore"] = {
153066,
153290,
},
["Devastazione del Vuoto"] = {
153067,
153068,
153070,
153072,
313787,
1245153,
1245155,
},
["Powerup Visual - Dash, Grabbed"] = {
153069,
},
["Powerup Visual - Heal, Grabbed"] = {
153071,
},
["Evocazione: Segatronchi di Ferro Funzionante"] = {
153073,
153074,
},
["Powerup Visual - Shield, Grabbed"] = {
153075,
},
["Ingresso Turibolo"] = {
153076,
},
["Rovistamento Cespugli"] = {
153077,
153102,
153103,
},
["Aculeo della Morte"] = {
153079,
153089,
162696,
354731,
364926,
},
["Powerup Visual - Fork, Grabbed"] = {
153080,
},
["Powerup Visual - Super Jump, Grabbed"] = {
153082,
},
["Powerup Visual - Rocket, Grabbed"] = {
153085,
},
["Powerup Visual - Blink, Grabbed"] = {
153086,
},
["Powerup Visual - Random, Grabbed"] = {
153087,
},
["Attraverso lo Specchio"] = {
153088,
327712,
338738,
},
["Powerup Visual - Drive, Grabbed"] = {
153090,
},
["Attivatore Attacchi Elekk"] = {
153091,
},
["Sospiri della Stella Oscura"] = {
153093,
153094,
},
["Fog of War Machines: Summon Smoke"] = {
153095,
},
["Powerup Visual - Back Jump, Grabbed"] = {
153096,
},
["Powerup Visual - Shrink, Grabbed"] = {
153097,
},
["Powerup Visual - Wander Cloud, Grabbed"] = {
153098,
},
["Powerup Visual - Loot, Grabbed"] = {
153099,
},
["Powerup Visual - Loot - Wander Cloud, Grabbed"] = {
153100,
},
["Powerup Visual - Loot - Jump Back, Grabbed"] = {
153101,
},
["Aspetto del Chakram"] = {
153105,
},
["Lama Volteggiante"] = {
153114,
153123,
153125,
153130,
153131,
153132,
153535,
153536,
153537,
153538,
153544,
153582,
153583,
153584,
153585,
153586,
153587,
153588,
153589,
158190,
175627,
175629,
175638,
175643,
175644,
319689,
324041,
324049,
},
["Trasformazione Ultimo Potenziamento"] = {
153122,
},
["Gronn Theft Autocannon - Clean-uP"] = {
153126,
},
["Quest Start - Potion Preparation - Y'kish talks (Jp3)"] = {
153129,
},
["Quest Complete - Potion Preparation - Y'kish talks (Jp3)"] = {
153134,
},
["Objective Complete - Punishing the Pride - Find Skreek Dead - Y'kish talks (Jp3)"] = {
153135,
},
["Purple Shadowy Drown"] = {
153136,
},
["Quattro Venti"] = {
153139,
156634,
156636,
166623,
166664,
},
["Barum and Melani Escape: Begin"] = {
153140,
},
["Objective Complete - Punishing the Pride - Swiftshadow Escapes - Y'kish talks (Jp3)"] = {
153143,
},
["Cosmetic - Orc Male Carrying Frostwind Rock A01"] = {
153144,
},
["Barum and Melani Escape: Summon Melani"] = {
153145,
},
["Oleoso"] = {
153146,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Evocazione: Scatola Missione Cliccabile"] = {
153149,
153150,
153151,
248548,
248549,
},
["Train Depot/Pipeworks Choice"] = {
153152,
153156,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["Free Yrel: Proving Your Worth - Quest Accept"] = {
153158,
},
["What the Draenei Found: Accept"] = {
153159,
},
["Artigli Strazianti"] = {
153161,
153163,
},
["Cosmetic - Chains (Base -> Left Hand) - Breaks On Combat"] = {
153166,
},
["Cosmetic - Chains (Base -> Right Hand) - Breaks On Combat"] = {
153167,
},
["Free Yrel: Tracking Her Down - Summon Cosmetic Slavemaster Ok'mok"] = {
153169,
},
["Y'kish joins the group"] = {
153171,
},
["Kill Credit - Gorgrond - Giant Cauldron - Y'kish the Wingless Quest - Kill Credit (JP3)"] = {
153172,
},
["Summon Swiftshadow Taxi (Jp3)"] = {
153174,
},
["Scheggia Infuocata"] = {
153175,
153176,
153180,
153181,
153208,
153211,
153249,
170804,
188893,
460391,
460407,
460415,
460416,
460624,
460625,
},
["Piume Strappate"] = {
153177,
153178,
171432,
370150,
388594,
},
["Launch Wander Cloud Variable Dest"] = {
153179,
},
["Cosmetic - Dwarf Male Carrying Frostwind Rock A01"] = {
153182,
},
["Evocazione: Antenati"] = {
153183,
153184,
1264356,
},
["Cosmetic - Dwarf Female Carrying Frostwind Rock A01"] = {
153185,
},
["Cosmetic - Worgen Male Carrying Frostwind Rock A01"] = {
153186,
},
["Cosmetic - Worgen Female Carrying Frostwind Rock A01"] = {
153187,
},
["Cosmetic - Orc Female Carrying Frostwind Rock A01"] = {
153188,
},
["Evocazione: Arakkoa Popolano"] = {
153190,
170798,
},
["Aura"] = {
153192,
158030,
164341,
164488,
172749,
425472,
1231439,
},
["Unshackled: Slave Carrying Rock Master"] = {
153193,
},
["Unshackled: Cancel Slave Carrying Rock"] = {
153194,
},
["Sovrintendente"] = {
153195,
154368,
},
["Oversee"] = {
153197,
171420,
},
["Zona Arcana"] = {
153199,
157852,
},
["Caladaga"] = {
153200,
153216,
153225,
153232,
153236,
153240,
153335,
153369,
153370,
153373,
},
["Linea Verticale"] = {
153205,
},
["Linea Orizzontale"] = {
153206,
},
["Line Triggered"] = {
153207,
},
["Missile del Demolitore"] = {
153215,
153229,
153230,
153242,
153246,
153767,
153768,
},
["Evocazione: Polvere Furtiva"] = {
153218,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Evocazione: Orco"] = {
153220,
153221,
153222,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Morso Profondo"] = {
153226,
258147,
},
["Luogo di Sepoltura Profanato"] = {
153238,
},
["Free Yrel: Tracking Her Down - PC Area Trigger"] = {
153241,
},
["Centipede Invisible Transfrom (JP3)"] = {
153250,
},
["Search and Rescue: Interaction Spell"] = {
153252,
},
["Free Yrel: Tracking Her Down - Quest Accept 01"] = {
153254,
},
["Free Yrel: Tracking Her Down - Quest Accept 02"] = {
153255,
},
["Valore di Beldos"] = {
153258,
},
["Cristallo Perfezionato"] = {
153260,
},
["Benedizione di Muura"] = {
153261,
},
["Cristallo Lucidato"] = {
153262,
},
["Send General Trigger"] = {
153263,
153264,
153287,
153288,
154983,
157295,
175016,
175073,
175079,
175080,
175211,
175213,
175214,
175249,
},
["Cristallo Armonico"] = {
153265,
},
["Riesumazione Spiriti"] = {
153268,
153275,
153276,
},
["Molliccio"] = {
153270,
1251020,
},
["Distruzione Oggetto"] = {
153274,
175001,
383138,
},
["Slain Boss Cosmetic (Dead)"] = {
153277,
},
["Sentiero di Luce"] = {
153278,
},
["Estrazione Roccia"] = {
153279,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 01"] = {
153283,
},
["Scaltrezza di Illona"] = {
153284,
},
["Evocazione: Immagine Profetica"] = {
153291,
153321,
},
["Ripristino del Vuoto"] = {
153295,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 01"] = {
153298,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 02"] = {
153299,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 02"] = {
153300,
},
["Free Yrel: Tracking Her Down - Imperion ogre slain Completed 01"] = {
153301,
},
["Free Yrel: Tracking Her Down - Imperion ogre slain Completed 02"] = {
153302,
},
["Chain From Post"] = {
153303,
},
["Evocazione: Catene"] = {
153304,
},
["Free Yrel: Tracking Her Down - Speak with Shard Completed 01"] = {
153305,
},
["Free Yrel: Tracking Her Down - Speak with Shard Completed 02"] = {
153306,
},
["Free Yrel: Tracking Her Down - Blackiron Rock mined Completed 01"] = {
153307,
},
["Free Yrel: Tracking Her Down - Blackiron Rock mined Completed 02"] = {
153308,
},
["Tiro Frastornante"] = {
153310,
},
["Muro di Lame Ventose"] = {
153311,
153314,
153315,
153593,
153594,
153759,
191032,
261468,
261470,
261471,
261472,
261473,
261474,
261934,
261936,
288700,
288701,
288702,
288703,
288704,
288705,
},
["Chain Post"] = {
153313,
},
["Fossa del Sacrificio"] = {
153316,
153318,
153333,
153334,
153353,
153382,
153384,
},
["Moneta Caduta"] = {
153319,
178986,
274572,
},
["Caduta Monete"] = {
153322,
},
["Aggro Trigger"] = {
153325,
167892,
},
["Barriera di Cristallo"] = {
153326,
},
["Lancio Torcia Altamente Esplosiva"] = {
153327,
},
["Botta di Mazza Ferrata"] = {
153331,
},
["Protetto dal Vuoto"] = {
153332,
},
["Sotto lo Schiacciacorpi"] = {
153336,
153340,
},
["Goo Flow State Purple"] = {
153338,
},
["Martello di Ferro"] = {
153341,
},
["Moschetto di Ferro"] = {
153342,
},
["Free Yrel: PC Chain to Ok'mok"] = {
153345,
},
["Rimozione Paracadute"] = {
153347,
339157,
},
["Energia Armonica"] = {
153348,
153349,
},
["Free Yrel: Tracking Her Down - Quest Abandon"] = {
153350,
},
["Evocazione: Scopa"] = {
153355,
233158,
236458,
342988,
1261661,
},
["Ping Broom"] = {
153359,
},
["Free Yrel: Tracking Her Down - Mining Blackiron Rock - Cover"] = {
153361,
},
["Launch Wander Cloud - Find Target"] = {
153367,
},
["Launch Wander Cloud Fixed Dest"] = {
153374,
},
["Tailthrasher Basin: Summon Cosmetic Rangari D'kaan"] = {
153375,
},
["Yrel"] = {
153377,
154197,
},
["Evocazione: Attacco Centopiedi"] = {
153378,
},
["Evocazione: Yrel"] = {
153381,
154196,
155895,
155956,
158594,
158617,
158761,
160216,
161108,
162562,
168823,
169241,
169477,
172897,
},
["Strana Energia Cremisi"] = {
153383,
153388,
},
["Reagenti della Corsa"] = {
153385,
153387,
},
["Summon Ostrich Attack (Jp3)"] = {
153390,
},
["Cortina di Fuoco"] = {
153392,
153396,
153400,
213448,
213449,
213450,
},
["Salto verso il Pericolo"] = {
153397,
},
["Debug - Garrison - Create Townie, Female"] = {
153402,
},
["Free Yrel: Tracking Her Down - Cancel PC Chain to Ok'mok"] = {
153408,
},
["Timer della Bomba"] = {
153409,
1299973,
},
["Test Shadow Bolt Volley"] = {
153410,
},
["Protezione dell'Ombra"] = {
153415,
177763,
301676,
},
["Rimozione Potenza Vapore"] = {
153417,
},
["Free Yrel: Escape! - Summon Cosmetic Yrel"] = {
153424,
},
["Live Centipede Item Push"] = {
153427,
},
["Can See Sparkles"] = {
153428,
},
["Scintille delle Uova del Guardiano"] = {
153429,
},
["Terreno Benedetto"] = {
153430,
161457,
289655,
289657,
357481,
387479,
387480,
387486,
387795,
411372,
411374,
425556,
},
["Free Yrel: Escape! - Quest Accept 01"] = {
153435,
},
["Free Yrel: Escape! - Quest Accept 02"] = {
153436,
},
["Free Yrel: Escape! - Yrel's Armor"] = {
153438,
},
["Greatscar Sleep Visual"] = {
153447,
},
["Cosmetic Channel 01"] = {
153448,
},
["Free Yrel: Escape! - Yrel Returned - Event to Maraad 01"] = {
153449,
},
["Free Yrel: Escape! - Yrel Returned - Event to Maraad 02"] = {
153450,
},
["Cosmetic Channel 02"] = {
153451,
},
["Summon Swiftshadow Attack Bird(Jp3)"] = {
153455,
},
["Free Yrel: Escape! - Quest Abandon"] = {
153462,
},
["Launch Gorgrond Finale Scenario (H)"] = {
153468,
},
["Debug - Garrison - Remove Townie"] = {
153469,
},
["Debug - Garrison - Remove Townie, 5"] = {
153471,
},
["Debug - Garrison - Spellbar - NPCs"] = {
153472,
},
["Debug - Garrison - Create Townie, Spread, Female"] = {
153473,
},
["Debug - Garrison - Create Townie, Multi"] = {
153474,
},
["Cosmetic Shadow Channel (Left Hand)"] = {
153476,
},
["Sfera delle Anime"] = {
153477,
153888,
154187,
155327,
177549,
177550,
},
["Cosmetic Shadow Channel (Right Hand)"] = {
153479,
},
["Cosmetic Soul Missiles 01"] = {
153482,
},
["Istanza Completata"] = {
153483,
},
["Cosmetic Soul Missiles 02"] = {
153484,
},
["Sputo Fetido"] = {
153485,
153496,
153680,
153681,
1306381,
1308862,
},
["Reclamo dell'Anima"] = {
153486,
153487,
154921,
154925,
},
["Razziacieli di Ferro"] = {
153489,
},
["Zaino del Lanciatore di Lava"] = {
153490,
},
["La Vendetta è Mia!"] = {
153492,
},
["Schianto Malevolo"] = {
153499,
},
["Pozza Vile"] = {
153500,
153616,
183141,
183142,
184235,
184242,
184246,
184626,
186290,
},
["Rimozione Reagenti"] = {
153502,
},
["Evocazione: Robot Esasperante"] = {
153503,
153801,
},
["Summon Distraction Dummy, powermonger,  N"] = {
153504,
},
["Summon Distraction Dummy, powermonger, NE"] = {
153505,
},
["Summon Distraction Dummy, powermonger, NW"] = {
153506,
},
["Dummy Spell - Swiftshadow Lands"] = {
153507,
},
["Quest Complete - Punishing the Pride -  Y'kish Ending Text (Jp3)"] = {
153519,
},
["Powerup Visual - Blank"] = {
153520,
},
["Creazione Monile del Sole"] = {
153521,
},
["Creazione Monile del Ciclone"] = {
153522,
},
["Sputo della Piaga"] = {
153524,
197785,
201835,
270549,
},
["Free Yrel: Escape! - Maraad's Ready State - QZ-S 1 Aura Vision Rq'd"] = {
153532,
},
["Free Yrel: Escape! - Cancel See Maraad's Ready State"] = {
153533,
},
["Free Yrel - Slaves in Line Chains"] = {
153534,
},
["Pietra Tribale"] = {
153539,
153540,
153541,
153542,
153543,
},
["Powerup Visual - Pitstop - Tallstrider Basic"] = {
153552,
},
["Tallstrider, Basic Aura"] = {
153566,
},
["Free Yrel: Escape! - D'kaan Summon Controller"] = {
153567,
},
["Free Yrel: Escape! - Summon Cosmetic D'kaan"] = {
153569,
},
["Spellbar - Wanderluster, Tallstrider"] = {
153570,
},
["Free Yrel: Escape! - D'kaan's Kill Shot 01"] = {
153571,
},
["Free Yrel: Escape! - D'kaan's Kill Shot 02"] = {
153572,
},
["Powerup Visual - Pitstop - Wanderluster, Tallstrider Basic"] = {
153573,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Basic"] = {
153575,
},
["Powerup Visual - Pitstop - Powermonger, Tallstrider Basic"] = {
153576,
},
["Frecce"] = {
153579,
153580,
286081,
286082,
286089,
},
["Passo Luccicante"] = {
153592,
},
["Tempesta di Comete"] = {
153595,
153596,
167352,
167361,
216316,
216330,
216332,
216337,
223330,
223331,
228601,
242208,
242210,
242216,
285120,
285126,
285127,
287309,
287313,
287325,
287330,
287405,
320772,
320774,
320775,
320784,
321949,
321951,
321953,
321956,
322478,
326670,
326674,
326675,
329877,
329879,
438609,
1247777,
},
["Frantumazione Tonante"] = {
153599,
269816,
},
["Bersaglio di D'kaan"] = {
153601,
},
["Evocazione: Cavaliere di Ferro"] = {
153603,
},
["Purge of Grommar: Black Powder Keg - Explosion - Scalable 6.0"] = {
153615,
},
["Teleport Self"] = {
153621,
397554,
},
["Wind Ramp A"] = {
153622,
},
["Catene del Vuoto"] = {
153624,
153980,
1286239,
1286305,
1286306,
},
["Carica a Salto"] = {
153625,
154188,
190741,
190743,
202928,
213059,
227617,
230245,
308667,
308668,
317386,
323139,
323140,
323141,
331506,
346786,
},
["Antidoto della Vespa Invernale"] = {
153669,
154882,
154884,
154887,
},
["Tempesta di Pietra"] = {
153670,
153671,
153672,
153708,
153720,
1261266,
1261267,
1261268,
1261303,
},
["Rinforzo Armatura"] = {
153674,
201055,
472273,
},
["Tecnostruzzo Corridore"] = {
153675,
179252,
},
["Spellbar - Powermonger, Tallstrider"] = {
153676,
},
["Quiet Suicide (Arcane)"] = {
153678,
},
["Frantumazione Terrestre"] = {
153679,
153732,
153735,
167246,
167514,
279438,
279439,
334575,
407590,
407591,
407596,
407597,
407599,
407601,
},
["Send Trigger"] = {
153683,
234064,
},
["Soul Missile Visual"] = {
153684,
},
["Pece Necrotica"] = {
153689,
153690,
153691,
153692,
},
["Thunderfall Gronn Chains (Left Hand)"] = {
153695,
},
["Thunderfall Gronn Chains (Right Hand)"] = {
153696,
},
["Scarica d'Acqua"] = {
153699,
},
["Thunderfall Gronn Struggle"] = {
153700,
},
["Creazione Minerale di Ferro Draenoriano"] = {
153702,
},
["Evocazione: Lupo Bianco"] = {
153703,
153830,
},
["Boulder Cosmetic"] = {
153704,
},
["Impeto Devastatore"] = {
153709,
156287,
227876,
228920,
334769,
334934,
},
["Shadowmoon - MRN Test"] = {
153711,
},
["Thunderfall Gronn Break Free"] = {
153712,
},
["La Luce del Suo Amore"] = {
153715,
},
["Tremore"] = {
153717,
153786,
153793,
153808,
172871,
179632,
228801,
261984,
334872,
334874,
362336,
369660,
369662,
369663,
369664,
369665,
369725,
391147,
455622,
1218266,
1218487,
1287402,
},
["Struzzo Corridore"] = {
153722,
179283,
179750,
},
["Vilscintilla"] = {
153725,
153726,
195745,
},
["Fel Spark Periodic Creation"] = {
153727,
},
["Gronn Theft Autocannon: Maintain Draka Summons"] = {
153728,
},
["Chiave della Pena"] = {
153730,
},
["Cosmetic Throw"] = {
153734,
},
["Assalto di Lancia"] = {
153737,
},
["Contadino in Lacrime"] = {
153738,
154520,
},
["Rifugiato in Fuga"] = {
153740,
153744,
154525,
},
["Batteria Pulsante"] = {
153741,
153751,
},
["Create Area Trigger"] = {
153745,
180949,
180951,
244385,
266929,
292439,
302808,
446897,
},
["Sferzata Folgorante"] = {
153748,
153750,
},
["Racer, Basic"] = {
153756,
},
["Allerta Attacco"] = {
153758,
},
["Cantiere Navale"] = {
153760,
},
["Artigli di Argus"] = {
153762,
153764,
153772,
},
["Evocazione: Karmaan"] = {
153763,
},
["Crogiolo dei Roccianera"] = {
153771,
154111,
},
["Carica e Folata"] = {
153774,
},
["Bombe di Mokrik"] = {
153776,
},
["Stendardo dell'Adunata"] = {
153792,
153799,
153803,
174419,
174420,
174421,
303502,
303503,
303506,
},
["Armatura Perforata"] = {
153795,
167615,
},
["Event Controller Stack Wave 0"] = {
153796,
165332,
},
["Evocazione: Fenice Infuocata"] = {
153810,
153827,
160964,
},
["Creazione Minerale d'Argento"] = {
153811,
},
["Creazione Minerale di Stagno"] = {
153812,
},
["Creazione Minerale d'Oro"] = {
153813,
},
["Creazione Minerale di Ferro"] = {
153814,
},
["Creazione Minerale di Torio"] = {
153815,
},
["Creazione Minerale di Verargento"] = {
153816,
},
["Creazione Minerale di Mithril"] = {
153817,
},
["Creazione Minerale di Vilferro"] = {
153818,
},
["Creazione Minerale d'Adamantite"] = {
153819,
},
["Creazione Minerale d'Eternio"] = {
153820,
},
["Creazione Minerale di Korio"] = {
153821,
},
["Creazione Minerale di Cobalto"] = {
153822,
},
["Creazione Minerale di Saronite"] = {
153823,
},
["Creazione Minerale d'Obsidio"] = {
153824,
},
["Creazione Minerale d'Elementio"] = {
153825,
},
["Creazione Minerale di Pirite"] = {
153826,
},
["Granata Appiccicosa"] = {
153833,
153886,
153889,
153891,
168655,
168659,
168804,
},
["Event Controller Spawn Wave 1"] = {
153835,
165335,
},
["Event Controller Stack Wave 1"] = {
153836,
165343,
},
["Event Controller Spawn Wave 2"] = {
153837,
165342,
},
["Creazione Lingua di Vipera"] = {
153838,
},
["Creazione Lichene Antico"] = {
153839,
},
["Creazione Lacrima di Arthas"] = {
153840,
},
["Creazione Velo di Azshara"] = {
153841,
},
["Creazione Erbacieca"] = {
153842,
},
["Creazione Grandespina"] = {
153843,
},
["Creazione Erbalivida"] = {
153844,
},
["Creazione Sbocciacenere"] = {
153845,
},
["Creazione Ortica Contorta"] = {
153846,
},
["Creazione Dente di Drago"] = {
153847,
},
["Creazione Foglia Onirica"] = {
153848,
},
["Creazione Gloria d'Oro"] = {
153849,
},
["Creazione Bulboterro"] = {
153850,
},
["Creazione Foglia Eterea"] = {
153851,
},
["Creazione Erbavile"] = {
153852,
},
["Creazione Fogliafiamma"] = {
153853,
},
["Creazione Sbocciafuoco"] = {
153854,
},
["Creazione Fungo Fantasma"] = {
153855,
},
["Creazione Trifoglio d'Oro"] = {
153856,
},
["Creazione Sansam Dorato"] = {
153857,
},
["Creazione Orospino"] = {
153858,
},
["Creazione Muschio di Tomba"] = {
153859,
},
["Creazione Sangue di Grommash"] = {
153860,
},
["Creazione Cuorfiorito"] = {
153861,
},
["Creazione Corolla Invernale"] = {
153862,
},
["Creazione Gelaspina"] = {
153863,
},
["Creazione Ciuffo di Khadgar"] = {
153864,
},
["Creazione Sanguesacro"] = {
153865,
},
["Creazione Fiore del Lich"] = {
153866,
},
["Creazione Bulbovivo"] = {
153867,
},
["Creazione Magareale"] = {
153868,
},
["Creazione Cardomana"] = {
153869,
},
["Creazione Ramargento Montano"] = {
153870,
},
["Creazione Fiorfatuo"] = {
153871,
},
["Creazione Vite dell'Incubo"] = {
153872,
},
["Creazione Loto Purpureo"] = {
153873,
},
["Creazione Velorotto"] = {
153874,
},
["Creazione Muschiocupo"] = {
153875,
},
["Creazione Vite Tempestosa"] = {
153876,
},
["Creazione Algatorta"] = {
153877,
},
["Creazione Erbasole"] = {
153878,
},
["Creazione Sboccialesto"] = {
153879,
},
["Creazione Rosa di Talandra"] = {
153880,
},
["Creazione Terocone"] = {
153881,
},
["Creazione Giglio Tigrato"] = {
153882,
},
["Creazione Gelsomino del Crepuscolo"] = {
153883,
},
["Creazione Frustaliana"] = {
153884,
},
["Creazione Fiordiferro Selvatico"] = {
153885,
},
["Creazione Minerale di Titanio"] = {
153890,
},
["Debug - Garrison - Create Townie, Male"] = {
153893,
},
["Debug - Garrison - Create Townie, Spread, Male"] = {
153894,
},
["Fendente Squarciante"] = {
153897,
167815,
272273,
341827,
341833,
412505,
},
["Evocazione: Susanna"] = {
153900,
153951,
},
["Pestatura Orchidee Sbocciavita"] = {
153901,
},
["Orchidea Sbocciavita"] = {
153902,
},
["Dervishian"] = {
153905,
153907,
364661,
364662,
},
["Debug - Garrison - Spellbar - Objects - Loiter"] = {
153910,
},
["Ping Frostwolves"] = {
153911,
153912,
153919,
},
["Debug - Garrison - Spellbar- Parent"] = {
153915,
},
["Debug - Garrison - Create Object, Seat"] = {
153916,
},
["Debug - Garrison - Create Object, Campfire"] = {
153917,
},
["Teleport to 7"] = {
153922,
},
["Incitamento"] = {
153923,
},
["Esplosione Infiammata"] = {
153924,
},
["Consegna Armi ai Draenei"] = {
153925,
},
["Debug - Garrison - Create Object, Signpost"] = {
153927,
},
["Aggiunta Cuore di Bestia dei Fiumi"] = {
153928,
},
["Cuore Aggiunto"] = {
153930,
},
["Tiro a Spruzzo"] = {
153931,
},
["Aggiunta Veleno di Sporofago"] = {
153932,
},
["Veleno Aggiunto"] = {
153933,
},
["Aggiunta Viticci Ribelli"] = {
153934,
},
["Fronda Aggiunta"] = {
153935,
},
["Tempesta di Schegge"] = {
153936,
153941,
153942,
166999,
167000,
167001,
169415,
169416,
169417,
428884,
443783,
1247908,
},
["Adam's Hunter's Mark Invisible"] = {
153938,
},
["Aura Crescente"] = {
153939,
153940,
},
["Cosmetic - Blue Fog"] = {
153943,
},
["Play Rulkan Event"] = {
153947,
},
["Shadow Skeleton Aura"] = {
153948,
},
["Shadow Skeleton Death Aura"] = {
153949,
},
["Evocazione: Sporoide"] = {
153953,
153975,
},
["Caduta Libera"] = {
153954,
153955,
156789,
165845,
386819,
424277,
1253998,
},
["Give Weapon Item"] = {
153956,
},
["Fronda Scelta"] = {
153957,
},
["Veleno Scelto"] = {
153959,
},
["Erba Scelta"] = {
153960,
},
["Esplosione di Mokrik"] = {
153963,
154091,
},
["Save Wolf Home: Cosmetic Combat Attack Slam"] = {
153966,
},
["Cuore Scelto"] = {
153969,
},
["Aggiunta Erba Sboccialuna"] = {
153970,
},
["Teleport to 5"] = {
153972,
},
["Erba Aggiunta"] = {
153973,
},
["Debug - Garrison - Create Townie, Blacksmith"] = {
153976,
},
["Bastone delle Anime"] = {
153978,
154038,
155848,
},
["Debug - Garrison - Create Object, Blacksmith, Anvil"] = {
153979,
},
["Guscio Incendiario"] = {
153981,
},
["Spiriti Laceri"] = {
153991,
153992,
153994,
154000,
174328,
},
["Debug - Garrison - Create Object, Outhouse"] = {
153995,
},
["General Trigger"] = {
153997,
154004,
154005,
154006,
154360,
154601,
154618,
161701,
161708,
161745,
161812,
161853,
161858,
161913,
161949,
162063,
162107,
162464,
162468,
162469,
162492,
162511,
162655,
162721,
162722,
162723,
162724,
162773,
163013,
163014,
163015,
163459,
163461,
164272,
164701,
165252,
175044,
175045,
175046,
175048,
175049,
175050,
175083,
175084,
175201,
175203,
175204,
175205,
175206,
175239,
175242,
175243,
175244,
175251,
175252,
175253,
175254,
175255,
175257,
180738,
180948,
190891,
195316,
197904,
199289,
200206,
201232,
204950,
206527,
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
232588,
262221,
324873,
345012,
345016,
345017,
345018,
345101,
415411,
},
["Fracassa Ossa"] = {
153998,
167107,
259532,
394869,
394886,
},
["Debug - Garrison - Activate Object - Custom 1"] = {
154003,
},
["Give Item - Iron Horde Weapons"] = {
154007,
},
["Annegato"] = {
154010,
262262,
},
["Idrofobia dei Roccianera"] = {
154017,
},
["Senza Scampo"] = {
154021,
154022,
154024,
167492,
167497,
167498,
167499,
178927,
311326,
311327,
315930,
315931,
316437,
318458,
435215,
451204,
451210,
470337,
1244037,
1293941,
1330559,
},
["Taglio Insanguinato"] = {
154023,
},
["Strangolato"] = {
154026,
},
["Giudice"] = {
154028,
154050,
},
["Chiarore"] = {
154029,
154031,
154032,
154034,
154044,
156091,
156097,
156099,
165782,
1253531,
1253840,
},
["Kill Credit - Shadowmoon Valley 6.0 - Iron Horde -  Quest: Enslaved Draenei - Kill Credit (JP3)"] = {
154030,
},
["Spirito Ribelle"] = {
154033,
291515,
},
["Esplosione Carica in Picchiata"] = {
154035,
},
["Smart Heal Change"] = {
154036,
},
["Teleport to 12"] = {
154037,
},
["Disperazione Straziante"] = {
154039,
154041,
278755,
},
["Richiamo Thaelin Forgiacupa"] = {
154040,
154042,
},
["Terreno Fiammeggiante"] = {
154043,
236842,
},
["Shadow Channel"] = {
154045,
},
["Teleport to 3"] = {
154046,
},
["Teleport to 9"] = {
154048,
},
["Call Adds"] = {
154049,
156791,
},
["Magi"] = {
154053,
154056,
},
["Shadow Skeleton Giant Aura"] = {
154054,
},
["Teleport Logic"] = {
154057,
},
["Debug - Garrison - Create Object, Blacksmith, Forge"] = {
154061,
},
["Debug - Garrison - Create Object, Blacksmith, Trough"] = {
154062,
},
["Anacoreta"] = {
154065,
154082,
},
["Ride Black Iron Cannon Base"] = {
154071,
},
["Raggio"] = {
154072,
154074,
173303,
173304,
182908,
183062,
193372,
193373,
194180,
194261,
194262,
194272,
194463,
194468,
194523,
194953,
196366,
200077,
200081,
201042,
201043,
202046,
213218,
218431,
218433,
221153,
266972,
266973,
266992,
266993,
266994,
267807,
286503,
286504,
306314,
306904,
306905,
306907,
306908,
306909,
306912,
306913,
306914,
308089,
328370,
328412,
328720,
331216,
331503,
336218,
336482,
336547,
336554,
376763,
401173,
406466,
462399,
1252127,
1283607,
1302848,
1302868,
1304835,
1309286,
},
["Shadow Skeleton Giant Death Aura"] = {
154076,
},
["Dummy Spell - Thaelin Responds (Quest Start)"] = {
154077,
},
["Hologram-ify"] = {
154084,
154806,
155059,
167131,
179375,
201239,
207408,
},
["Cosmetic - Heavy Snow Chains v2 (Left Hand --> Special 1)"] = {
154085,
},
["Cosmetic - Heavy Snow Chains v2 (Left Hand --> Special 2)"] = {
154086,
},
["Save Wolf Home: Draenor Chimaera Chains Left Hand to Right Head"] = {
154087,
},
["Vortike"] = {
154088,
},
["The Eldest - Reset"] = {
154089,
},
["Detonazione Pistola"] = {
154090,
},
["Save Wolf Home: Go To Wor'gol Step Complete 01"] = {
154092,
},
["Save Wolf Home: Go To Wor'gol Step Complete 02"] = {
154093,
},
["Trappola Debole"] = {
154094,
},
["Save Wolf Home: Zhakta Slain Step Complete 01"] = {
154095,
},
["Save Wolf Home: Zhakta Slain Step Complete 02"] = {
154096,
},
["Save Wolf Home: Trokar Slain Step Complete 01"] = {
154098,
},
["Save Wolf Home: Trokar Slain Step Complete 02"] = {
154099,
},
["Crogioli dei Roccianera e Loro Usi"] = {
154100,
},
["Save Wolf Home: Korhol Slain Step Complete 01"] = {
154101,
},
["Save Wolf Home: Korhol Slain Step Complete 02"] = {
154102,
},
["Save Wolf Home: Thunderlord Raider's Slain Step Complete 01"] = {
154103,
},
["Save Wolf Home: Thunderlord Raider's Slain Step Complete 02"] = {
154104,
},
["Forcecast Summon Blackrock Elemental"] = {
154105,
},
["Evocazione: Elementale dei Roccianera"] = {
154106,
},
["The Farseer: Warleader Gargrak Slain Step Complete 01"] = {
154107,
},
["The Farseer: Warleader Gargrak Slain Step Complete 02"] = {
154108,
},
["Assalto Bruciante"] = {
154110,
154113,
154115,
154132,
},
["Evocazione: Pallido"] = {
154112,
154116,
154117,
154146,
},
["Purge of Grommar Scene - Garrosh and Ner'zhul"] = {
154122,
},
["Debug - Garrison - Create Townie, Infirmary"] = {
154123,
},
["Test - Safe Fall"] = {
154124,
},
["Debug - Garrison - Create Object, Infirmary, Cot"] = {
154126,
},
["Debug - Garrison - Spellbar - Objects - Blacksmith"] = {
154127,
},
["Debug - Garrison - Spellbar - Objects - Infirmary"] = {
154128,
},
["Debug - Garrison - Create Object, Infirmary, Operating Table"] = {
154133,
},
["Corpses - Daggermaw Ravine"] = {
154143,
},
["Corpses - Gronn Grotto"] = {
154144,
},
["Raffica di Ferro"] = {
154145,
154153,
154154,
154155,
167856,
167857,
169311,
169312,
272136,
272140,
272168,
272231,
272232,
272236,
272252,
277429,
277432,
277434,
277435,
277436,
277437,
},
["Pulsante Fuga"] = {
154148,
},
["Evocazione: Rok'nar"] = {
154151,
155104,
},
["Periodic Trigger"] = {
154157,
154365,
154367,
154405,
154600,
154625,
154682,
154703,
154705,
154706,
154708,
154709,
154711,
154712,
154771,
155538,
155542,
155548,
155888,
156122,
156810,
156814,
158447,
161464,
161702,
161709,
161744,
161746,
161755,
161756,
164387,
164388,
164487,
164659,
164662,
164681,
164971,
164993,
165173,
166804,
169324,
209259,
209271,
215877,
216536,
217479,
217510,
217675,
217872,
223407,
223455,
224455,
225255,
228441,
228499,
228530,
228574,
232765,
251300,
262079,
324719,
},
["Debug - Garrison - Job - Infirmary - Operating Table, Heal"] = {
154158,
},
["Acciaio Fuso"] = {
154160,
385273,
385281,
385292,
398086,
398096,
},
["Creazione Lingotti d'Acciaio Draenoriano"] = {
154161,
},
["Play Karabor Shield Event"] = {
154166,
},
["Summon Crucible Spell Focus"] = {
154167,
},
["Giornaliera di Forgiatura"] = {
154168,
},
["6.0 Archaeology - Dig site discovery"] = {
154169,
},
["Disposizione"] = {
154172,
157953,
},
["Kaliri Adulto"] = {
154180,
},
["Potenziamento Uccello da Guerra"] = {
154181,
154182,
156042,
156043,
156045,
167849,
167850,
167851,
167852,
167853,
},
["TEST"] = {
154184,
165726,
276253,
328566,
329994,
1271428,
},
["Debug - Garrison - Job - Infirmary - cot, Heal"] = {
154189,
},
["Call to Arms Alert Sentry"] = {
154190,
},
["Schianto dell'Oscurità"] = {
154191,
154192,
},
["Spotlight Visual"] = {
154198,
},
["Remove Banner Summons"] = {
154199,
},
["Schianto della Marea"] = {
154202,
154206,
154207,
154208,
154210,
154212,
259370,
259373,
259376,
427694,
},
["Evocazione: Zoccolo Tonante"] = {
154204,
},
["Evocazione: Roka"] = {
154205,
},
["Sentry Death"] = {
154209,
},
["Pale Cave: Maintain Summon - Roka Guardian"] = {
154211,
},
["Sentry Inactive"] = {
154213,
},
["Call to Arms Alert"] = {
154215,
},
["Nova Curativa Solare"] = {
154216,
},
["Return Roka"] = {
154220,
},
["Frustata di Coda"] = {
154224,
167439,
188281,
},
["Overseen no more"] = {
154225,
},
["Luminosità della Runa"] = {
154226,
},
["Debug - Garrison - Create Townie, Infirm Follower"] = {
154229,
},
["Debug - Garrison - Hover"] = {
154230,
},
["Spore Appiccicose"] = {
154231,
154233,
154234,
154249,
154250,
154251,
154252,
154254,
},
["Debug - Garrison - Create Object, Blacksmith, Worktable"] = {
154236,
},
["Cosmetic - Drink On Ground State"] = {
154242,
},
["Durotan Area Trigger"] = {
154245,
},
["Debug - Garrison - Create Object, Blacksmith, Ingot"] = {
154246,
},
["Benedizione del Lupo"] = {
154253,
154255,
154256,
154274,
},
["Debug - Garrison - Dowse At Trough"] = {
154258,
},
["Spirito del Lupo"] = {
154259,
154275,
155347,
260878,
260881,
260882,
},
["Furia Radiosa"] = {
154261,
154262,
154264,
154301,
155525,
157786,
157787,
157788,
157789,
231667,
299093,
},
["Catena del Custode"] = {
154263,
154639,
154683,
154831,
349910,
349920,
},
["Potenza Incontrollata"] = {
154265,
187701,
},
["Cavalca Radici"] = {
154278,
},
["Rituale di Ner'zhul"] = {
154281,
154966,
154979,
154985,
154995,
155023,
163882,
},
["Debug - Garrison - Create Townie, Infirm Follower, Operation table"] = {
154282,
},
["Cosmetic - Chains (Hand Right to Breath)"] = {
154283,
},
["Cosmetic - Chains (Hand Left to Breath)"] = {
154284,
},
["Force Demon Creator to Generate Orc Circle Cheer Event"] = {
154285,
154286,
},
["Mordresh Leash Aura"] = {
154287,
},
["Debug - Garrison - Create Object, Infirmary, Crate"] = {
154289,
},
["Condotto del Potere"] = {
154294,
154315,
166168,
177587,
},
["Molto Ben Nutrito"] = {
154295,
},
["Sigillatura Condotto"] = {
154296,
},
["Ner'zhul Finale Skybox"] = {
154297,
},
["Totally Generic Chains"] = {
154298,
},
["Suicide, Always"] = {
154299,
},
["Debug - Garrison - Create Object, Infirmary, Cloth Bolt"] = {
154300,
},
["Sigillo Condotto"] = {
154302,
154900,
154901,
},
["Spettro Vincolato"] = {
154303,
154310,
154355,
154369,
},
["Play 'The Beginning of the End' Event"] = {
154304,
154308,
},
["Debug - Garrison - Create Townie, Spread, Infirmary"] = {
154305,
},
["Debug - Garrison - Create Townie, Spread, Blacksmith"] = {
154306,
},
["Debug - Garrison - Create Object, Infirmary, Books"] = {
154307,
},
["Debug - Garrison - Infirmary - IV Visual"] = {
154309,
},
["Rantolo Stagnante"] = {
154311,
154377,
154379,
},
["Fauci Ansimanti"] = {
154312,
},
["Cranio Contundente"] = {
154313,
},
["Gozzo Stracolmo"] = {
154314,
},
["Debug - Garrison - Create Object, Infirmary, IV"] = {
154316,
},
["Kill Credit: 'The Beginning of the End'"] = {
154318,
},
["Chest Bump NPC"] = {
154319,
},
["Debug - Garrison - Infirmary - IV tube"] = {
154320,
},
["Play Ner'zhul Ritual On State"] = {
154321,
},
["Anima Sguinzagliata"] = {
154329,
1305631,
},
["Evocazione: Tess Mantogrigio"] = {
154330,
154344,
},
["Globo della Decadenza"] = {
154333,
154334,
154336,
154383,
154384,
154431,
394381,
394382,
394383,
},
["Evocazione: Kadus"] = {
154337,
154406,
},
["Last Steps: Cancel Scene"] = {
154339,
},
["Debug - Garrison - Create Object, Infirmary, IV with Docking Station"] = {
154340,
},
["General Trigger 20 (Target Self and Summons)"] = {
154341,
199421,
},
["Debug - Garrison - Push Advert - Dehydrate (NOT WORKING. NEEDS UNIQUE SCRIPT)"] = {
154348,
},
["Venomshade Copy Damage Aura"] = {
154349,
},
["Presagio di Morte"] = {
154350,
154351,
154352,
154353,
175988,
177691,
},
["Terrori Psichici"] = {
154354,
154356,
154359,
154362,
154382,
},
["Heal Passengers 100%"] = {
154358,
},
["Somministrazione Pozione"] = {
154361,
272656,
},
["Moving Target: Summon Iron Wolf"] = {
154378,
},
["Evocazione: Hemma"] = {
154380,
},
["Cavalca Zoccoloduro"] = {
154385,
154389,
},
["Raffica del Vuoto"] = {
154392,
154399,
154400,
166238,
200693,
200694,
200695,
200697,
273944,
273945,
276894,
278065,
278066,
278068,
278101,
283903,
304790,
304791,
432959,
439754,
443636,
443637,
443638,
443639,
451255,
451257,
457484,
457495,
1214742,
1214743,
1214744,
1214745,
1216699,
1216702,
1216705,
1216706,
1228133,
1228597,
1228864,
1230903,
1236425,
1236426,
1238047,
1238050,
1240401,
1242171,
1242173,
1242189,
1242836,
1242837,
1242838,
1247080,
1260000,
1269563,
},
["Esplosione Solare"] = {
154396,
165473,
169810,
275344,
312987,
312988,
312990,
313021,
313082,
},
["Evocazione: Hemma e Kadus"] = {
154401,
154402,
},
["Give Item - Ritual Remains"] = {
154407,
},
["Caldo Umido"] = {
154409,
},
["Iron Wolf Spear Toss"] = {
154412,
},
["Trafitto"] = {
154413,
353868,
404847,
},
["Lame d'Acciaio"] = {
154417,
},
["Raggi di Luce"] = {
154420,
158556,
158557,
198737,
241623,
241627,
},
["Debug - Garrison - Advert - Converse with passerby"] = {
154422,
},
["Vigore degli Antenati"] = {
154423,
154424,
154425,
154426,
155055,
},
["Debug - Garrison - Advert - Converse with passerby (target self)"] = {
154427,
},
["Spuntone di Magnetite"] = {
154428,
154435,
},
["PvP Test Buff 6.0"] = {
154429,
},
["Castigo dei Naaru"] = {
154430,
},
["Debug - Garrison - Create Object, Bench"] = {
154432,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Evocazione: Alasfregiata"] = {
154437,
},
["Shadowy Ghost Cosmetic Spawn Spell Purple"] = {
154441,
},
["Thunderfall: Torash and Karg 01"] = {
154443,
},
["Play Ga'nar Scene"] = {
154446,
},
["Nova a Frammentazione"] = {
154448,
},
["Vincolanima"] = {
154452,
},
["Child of Fury - Credit"] = {
154456,
},
["Sovraccarico Ghiandola"] = {
154460,
154473,
},
["Ondata di Cura Ancestrale"] = {
154461,
},
["Rituale delle Ossa"] = {
154462,
154468,
154469,
154559,
154671,
156312,
160445,
160537,
168639,
},
["Debug - Garrison - Create Townie, cat"] = {
154463,
},
["Debug - Garrison - Spellbar - NPCs 2"] = {
154464,
},
["Cavalca Madre dei Cinghiali"] = {
154465,
},
["Discesa dalla Madre dei Cinghiali"] = {
154466,
},
["Permanent Feign Death (Flies)"] = {
154470,
235678,
321196,
365932,
},
["Specializzazione Guarnigione: Portale del Richiamo"] = {
154471,
},
["Luce del Cristallo"] = {
154472,
154492,
},
["Consegna Armi"] = {
154475,
154485,
441028,
},
["Evocazione: Ganky Pugnomarcio"] = {
154476,
},
["Spawn Broodling"] = {
154479,
},
["Evocazione: Bozzolo di Ragnetto all'Attacco"] = {
154484,
},
["Evocazione: Bozzolo di Scheletro Morto"] = {
154486,
},
["Launch Frostfire Finale Scenario"] = {
154487,
},
["Corna Pungenti"] = {
154489,
},
["Spawn Ghosts Visual"] = {
154494,
},
["Sbobba Tossica"] = {
154508,
},
["Evocazione: Pozzo dell'Anima"] = {
154512,
},
["Fungo"] = {
154515,
154517,
154595,
179123,
179125,
1222409,
1327493,
1327496,
1327497,
},
["Funghi Prosciuganti"] = {
154519,
},
["Respiro di Morte"] = {
154522,
154523,
154533,
},
["Smorza Volontà"] = {
154527,
},
["Spore Prosciuganti"] = {
154536,
154541,
},
["Debug - Garrison - Create Townie, Guard"] = {
154539,
},
["Lavoro, Lavoro"] = {
154542,
},
["Terrore Urlante"] = {
154543,
},
["Debug - Garrison - Create Object, Guardpost - Brazier"] = {
154544,
},
["Debug - Garrison - Spellbar - Objects - Guards"] = {
154545,
},
["Debug - Garrison - Face Your Direction, unit Target"] = {
154551,
},
["Debug - Garrison - Face Your Direction, object Target"] = {
154553,
},
["Colpo di Catapulta a Grappolo"] = {
154556,
154557,
155263,
155264,
162710,
162711,
},
["Summon Client-Side Scene: Orc Boat to Wor'gol"] = {
154558,
},
["Weezer Ability Timer"] = {
154564,
},
["Sfondamento Difese"] = {
154568,
154585,
154589,
154596,
154597,
154598,
},
["Fungo Esplosivo"] = {
154571,
163777,
163796,
163813,
163815,
332946,
},
["Soul Reaper Visual"] = {
154572,
},
["Evocazione: Thrall, Drek'thar e Fiutofine"] = {
154573,
},
["Debug - Garrison - Create Townie, Vendor"] = {
154574,
},
["Debug - Garrison - Create Bunny, Vendor"] = {
154578,
},
["Debug - Garrison - Remove Bunny"] = {
154579,
},
["Debug - Garrison - Remove Bunny, 5"] = {
154580,
},
["Launch Quest The Spider's Venom"] = {
154581,
},
["Debug - Garrison - Create Bunny, Gather Cats"] = {
154582,
},
["Debug - Garrison - Spellbar - Bunnies"] = {
154583,
},
["Debug - Garrison - Push Advert - Catnip"] = {
154586,
},
["Cancel Summon Thrall, Drek'thar, Wise-ear"] = {
154587,
},
["Debug - Garrison - Spellbar - Adverts"] = {
154590,
},
["Portale di Kilrogg"] = {
154591,
},
["Piece of Cake Abandon Aura"] = {
154593,
},
["Dalle Stelle alle Stalle"] = {
154599,
},
["Trigger"] = {
154602,
154603,
154604,
203723,
262078,
263870,
281335,
},
["Energizzazione Periodica"] = {
154607,
266255,
415092,
1233969,
},
["Evocazione: Veicolo di Illona"] = {
154610,
},
["Biospore"] = {
154611,
},
["Segreti del Fungo"] = {
154614,
},
["Drek'Thar Summon Stopper Aura"] = {
154619,
},
["General Trigger 21 (Target Self and Summons)"] = {
154620,
},
["Pieno di Spore"] = {
154621,
154630,
252113,
},
["Ping Leafreader"] = {
154622,
},
["Guarigione del Vuoto"] = {
154623,
165031,
175809,
},
["Lancio Parti della Macchina"] = {
154624,
},
["Debug - Garrison - Align Facing with Closest Garrison Bunny"] = {
154627,
},
["Consumo Spore"] = {
154629,
},
["Fendente Massiccio"] = {
154632,
317151,
317188,
320729,
},
["Play Scene: Ga'nar Arrives at Beach"] = {
154634,
},
["Evocazione: Fiutofine"] = {
154637,
154638,
156207,
},
["SmeltCraft Scene"] = {
154640,
},
["Evocazione: Membro dei Rinforzi di Ferro"] = {
154643,
154644,
154645,
},
["Debug - Garrison - Populate, Increase"] = {
154649,
},
["Evocazione: Drek'thar, Thrall"] = {
154650,
},
["Debug - Garrison - Population, Remove People"] = {
154653,
},
["SmeltCraft - Ping"] = {
154654,
},
["Attivazione Torretta"] = {
154659,
165401,
},
["Profezia Oscura"] = {
154660,
154687,
154689,
154690,
154691,
154692,
154716,
347106,
461126,
461128,
},
["Cotenna"] = {
154661,
},
["Update Player Phase/Auras After 0.5 Sec"] = {
154665,
},
["Seguace: Fabbro d'Armi Na'shra"] = {
154672,
},
["Evocazione: Durotan e Thrall"] = {
154673,
},
["Evocazione: Deposito di Ectoferro"] = {
154675,
},
["Evocazione: Deposito di Trillio"] = {
154676,
},
["Evocazione: Deposito di Acciaio Vivente"] = {
154677,
},
["Dust Cosmetic"] = {
154678,
},
["Rantolo"] = {
154685,
},
["Scenario: Bastioni di Roccianera"] = {
154686,
},
["Debug - Garrison - Noodle Cart"] = {
154688,
},
["Debug - Garrison - Create Bunny, Noodle Cart"] = {
154693,
},
["Rotolatore Radiocomandato"] = {
154694,
},
["Spezzatutto Radiocomandato"] = {
154696,
},
["Cannone Radiocomandato"] = {
154697,
},
["Mortaio Radiocomandato"] = {
154698,
},
["Lanciafiamme Radiocomandato"] = {
154699,
},
["Creazione Carro Giocattolo Infernale"] = {
154701,
},
["Debug - Garrison - Create Bunny, Noodle Cart Vendor Station"] = {
154714,
},
["Debug - Garrison - Noodle Cart, Loiter Bunny"] = {
154717,
},
["Arm Tuurem Refugees: Interaction Spell"] = {
154721,
},
["Armato"] = {
154722,
165949,
179670,
192444,
196769,
265491,
267489,
278786,
291557,
350079,
396653,
441767,
472815,
1294731,
},
["Geyser d'Anima"] = {
154724,
154727,
154737,
154739,
},
["Debug - Garrison - Push Advert to Self - Vendor"] = {
154726,
},
["Martello del Custode"] = {
154729,
154730,
154738,
154740,
154741,
154773,
154775,
154852,
},
["Debug - Garrison - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
154732,
},
["Rituale della Distruzione"] = {
154733,
154734,
154735,
154805,
154822,
154823,
154974,
171717,
},
["Intuito Arcano"] = {
154742,
},
["Debug - Garrison - Visual - Eating Noodles"] = {
154750,
},
["Soul Geyser Visual"] = {
154751,
154752,
154753,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Helga - Kill Credit (JP3)"] = {
154754,
},
["Debug - Garrison - Cloud of Indigestion"] = {
154759,
},
["Spirito dei Lupi Bianchi"] = {
154760,
},
["Sistema d'Immunità Debole"] = {
154761,
},
["Evocazione: Anima Antica"] = {
154763,
},
["Evocazione: Spore"] = {
154765,
},
["Distruzione del Canyon"] = {
154776,
154777,
154778,
154783,
},
["Debug - Garrison - Suppress Advert - Converse"] = {
154779,
},
["Debug - Garrison - Suppress Advert on Self - Converse"] = {
154780,
},
["Sofferenza Antica"] = {
154781,
},
["Scudo di Jagahari"] = {
154782,
},
["Evocazione: Vincolaspiriti"] = {
154784,
},
["Debug - Garrison - Smelting"] = {
154786,
},
["Tuffo"] = {
154787,
275479,
},
["Fail Safe Immunity"] = {
154788,
},
["Vincolaspiriti"] = {
154789,
},
["Ondata d'Anima"] = {
154790,
154794,
},
["Amuleto di Jagahari"] = {
154791,
154792,
},
["Vincolo dello Spirito"] = {
154793,
154809,
307786,
},
["Animazione Furtività"] = {
154795,
},
["Tocco di Elune - Giorno"] = {
154796,
},
["Tocco di Elune - Notte"] = {
154797,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Greblin - Kill Credit (JP3)"] = {
154804,
},
["Sale di Rocciafonda"] = {
154807,
},
["Cavalcatura Vite"] = {
154812,
},
["Evocazione: Loto Gelido"] = {
154816,
},
["Applicatore Stato"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Bomba di Spore"] = {
154824,
154825,
154826,
231456,
231463,
231465,
231466,
231468,
},
["Vite Curatrice"] = {
154829,
154830,
},
["Gol'kosh Cosmetic Sustain Aura"] = {
154832,
},
["Lancio Ammaliamento"] = {
154833,
},
["Scissione Anima"] = {
154834,
224364,
224373,
},
["Scissione dell'Anima"] = {
154835,
322557,
340707,
1306147,
},
["Ondata dello Spirito"] = {
154836,
1305638,
},
["Anime Libere"] = {
154837,
154839,
},
["Ratto Matto"] = {
154838,
230240,
},
["Stasi del Vuoto"] = {
154840,
160633,
174223,
251353,
251354,
1288128,
1291511,
},
["Capture Point - Defending"] = {
154847,
},
["Debug - Garrison - Visual - Fishing"] = {
154848,
},
["Debug - Garrison - Create Object, Fishing Bucket"] = {
154861,
},
["Evocazione: Cadaveri"] = {
154862,
155461,
},
["Debug - Garrison - Target Says - Guard 01b"] = {
154869,
},
["Award - Frightened Volen"] = {
154871,
},
["Send Durotan Cheer Event"] = {
154872,
},
["Divinazione"] = {
154873,
1227628,
},
["Controllo Volta"] = {
154874,
154877,
154878,
154879,
},
["Play 'Crystal Assignments' Event"] = {
154875,
},
["Play Client-Side Scene: Orcs Wor'gol to Bladespire"] = {
154881,
},
["Meccanismo di Ricalibrazione del Bersaglio"] = {
154886,
},
["Frantumazione Saltante"] = {
154889,
154891,
},
["Debug - Garrison - Create Object, Tombstone"] = {
154893,
},
["Protocolli di Sicurezza"] = {
154894,
},
["Evocazione: Velen"] = {
154895,
155892,
155906,
155915,
155955,
158760,
241568,
244641,
245499,
},
["Madre dei Cinghiali Kuu'rat"] = {
154897,
},
["Cacofonia Tonante"] = {
154899,
332354,
},
["Debug - Garrison - Create Object, Look at Me Object"] = {
154902,
},
["Ologramma di Argus"] = {
154903,
},
["Fury of Frostfire: Summon Conversation Stalker"] = {
154905,
},
["Evocazione: Kil'jaeden Esperto"] = {
154908,
},
["Evocazione: Esperto di Velen"] = {
154909,
},
["Evocazione: Esperto dei Naaru"] = {
154910,
},
["Evocazione: Esperto dello Schianto"] = {
154911,
},
["Evocazione: Esperto di Argus"] = {
154912,
},
["Furia di Ga'nar"] = {
154913,
},
["Taglio di Lava"] = {
154914,
154915,
155297,
155314,
155318,
155357,
247084,
},
["Creazione Prisma Difensivo"] = {
154917,
154918,
},
["Evocazione: Portale Oscuro in Miniatura"] = {
154919,
},
["Aura dell'Anima"] = {
154920,
351471,
},
["Patto Vitale"] = {
154923,
154924,
159308,
159309,
159317,
159320,
159353,
},
["Evocazione: Elmion del Patto Vitale"] = {
154926,
},
["Patto Vitale: Sacrificio"] = {
154927,
159310,
},
["Tempesta Oscura"] = {
154928,
154929,
154930,
154931,
210948,
211033,
211038,
211049,
211122,
211124,
213936,
},
["Torrente Fuso"] = {
154932,
154938,
155402,
155847,
155849,
155852,
155890,
},
["Play Scene"] = {
154933,
156867,
157598,
157747,
158199,
158286,
158380,
158597,
158614,
159081,
159323,
159341,
159342,
159343,
159352,
159376,
161174,
161175,
161758,
161759,
161760,
161762,
162060,
163413,
165258,
166523,
166524,
167257,
169788,
170312,
172784,
176779,
178459,
187864,
207842,
216309,
218317,
219979,
226372,
229649,
229969,
239255,
239285,
241681,
283670,
289340,
289341,
289342,
289343,
289345,
289346,
308543,
316684,
357162,
357292,
},
["Tracking Quest Complete - Aklana Rescue"] = {
154937,
},
["Debug - Garrison - Populate, Plateau - Infirmary"] = {
154939,
},
["Debug - Garrison - Populate, Plateau - Blacksmith"] = {
154940,
},
["Play 'Moonbeam' Event"] = {
154941,
},
["Apply Area Trigger"] = {
154945,
208879,
},
["Senz'Anima"] = {
154947,
},
["Blocco sul Posto"] = {
154951,
154956,
155365,
155376,
210394,
210395,
210396,
210400,
210416,
210426,
210444,
210700,
210704,
},
["Debug - Garrison - Create Object, Event - Danger - Hide"] = {
154957,
},
["Evocazione: Cristallo d'Anima"] = {
154958,
},
["Animnado"] = {
154967,
154971,
154973,
154976,
},
["Recupero dell'Anima"] = {
154972,
362091,
},
["Debug - Garrison - Event - Danger - Headless Horseman"] = {
154977,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["Soffio Infernale"] = {
154988,
154989,
154991,
154997,
154998,
155026,
392284,
},
["Mietitura"] = {
154992,
155734,
184476,
184478,
184479,
184558,
184632,
184635,
184652,
202509,
202511,
247492,
259848,
277079,
332866,
337392,
337576,
342559,
345447,
345448,
364319,
377514,
391760,
403730,
434412,
1220859,
1223815,
1223830,
1223832,
1223838,
1223839,
1223840,
1223870,
1225823,
1226019,
1226731,
1228053,
1228055,
1228056,
1235261,
1242654,
1244519,
1261679,
1295749,
1301136,
1301137,
1301138,
1301139,
1301140,
1311839,
1311840,
1311841,
},
["Fuoco Avvolgente"] = {
154996,
155025,
155029,
155031,
155056,
},
["Evocazione: Ormuus"] = {
155001,
},
["Evocazione: Redenzione"] = {
155002,
250859,
},
["Torrente d'Ombra"] = {
155014,
155015,
155016,
155018,
183378,
207673,
233306,
},
["Skull Eater Cosmetic"] = {
155021,
},
["Catene Schiavizzanti"] = {
155024,
},
["Zanne Roventi"] = {
155028,
411730,
},
["Artigli Mostruosi"] = {
155032,
155033,
283091,
},
["Frostfire Finale Scenario - Attack Boss"] = {
155034,
},
["Evocazione: Orac"] = {
155035,
},
["Bomba d'Anima"] = {
155036,
346592,
346593,
346594,
346596,
346597,
346598,
346622,
346623,
},
["Potenza di Fortificazione"] = {
155040,
158012,
},
["Corno da Guerra del Signore dell'Arena"] = {
155042,
155043,
},
["Into the Boneslag: Abandon"] = {
155464,
},
["Debug - Garrison - Push Advert to Self - Infirmary Cot"] = {
155044,
},
["Evocazione: Cucciolo di Lupo Bianco"] = {
155045,
},
["Cosmetic - Arakkoa Scout Carrying Frostwind Rock A01"] = {
155048,
},
["Carica del Gladiatore"] = {
155054,
},
["Pozza di Magma"] = {
155057,
164173,
164177,
164189,
215679,
283957,
374545,
374554,
391476,
403103,
403105,
409878,
411701,
411707,
462984,
462985,
},
["Impatto Lacerante"] = {
155060,
155061,
155066,
155385,
155515,
155567,
162279,
162283,
162284,
162285,
190177,
204053,
265151,
270979,
1290981,
1290982,
},
["Esplosione Sanguinosa Frontale"] = {
155063,
},
["Riaccensione"] = {
155064,
185828,
225814,
253193,
374573,
},
["Artiglio Straziante"] = {
155065,
},
["Soffio Bruciacchiante"] = {
155074,
155745,
},
["Garrison Owner"] = {
155075,
},
["Fenditura Vile"] = {
155076,
228656,
228657,
},
["Colpi Travolgenti"] = {
155077,
155078,
},
["Fendente Infernale"] = {
155080,
158953,
162322,
194473,
219020,
239166,
252007,
},
["Evocazione: Ragno del Ghiaccio"] = {
155082,
},
["Rimozione Collare degli Schiavi"] = {
155083,
},
["Cosmetic - Sit (Anim Kit)"] = {
155085,
},
["Draenei Camp Explosion (Flag Quest)"] = {
155086,
},
["Play Client-Side Scene: Draenei Camp Explosion (Beach)"] = {
155087,
},
["Bivalve di Draenor Gigante"] = {
155089,
},
["Evocazione: Madre di Fremicoda"] = {
155090,
},
["Summon Found Pup 001"] = {
155091,
},
["Lama dell'Iniziato"] = {
155092,
},
["Summon Found Pup 002"] = {
155093,
},
["Summon Found Pup 000"] = {
155094,
},
["Esclamazione Gialla"] = {
155096,
155098,
196230,
196231,
},
["Rabbia del Gronn"] = {
155097,
155099,
},
["Tempesta d'Anima"] = {
155105,
155106,
155109,
155234,
155258,
155261,
155293,
155303,
155350,
1288806,
1288872,
1288880,
1288896,
1288897,
1288907,
1288939,
1288948,
},
["Scudo Fatuo"] = {
155110,
155113,
156729,
},
["Ologramma Personale"] = {
155111,
162214,
},
["Spazzata a Falce"] = {
155112,
155115,
},
["Debug - Garrison - Fullfill  Need Value: Converse"] = {
155116,
},
["Debug - Garrison - Face Me if Not Sitting"] = {
155120,
},
["Debug - Garrison - Get Sit State"] = {
155121,
},
["Salvataggio Volen"] = {
155122,
},
["Frightened Volen Rescued or Killed"] = {
155124,
},
["Aura Corda da Arrampicata"] = {
155125,
},
["Corda da Arrampicata"] = {
155126,
},
["Play Client-Side Scene: Telescope Orgrim"] = {
155137,
155477,
156010,
156142,
},
["Ragni"] = {
155139,
},
["Debug - Garrison - Target Stays in Place, 5 seconds"] = {
155143,
},
["Rafting Visual (Pool Pony)"] = {
155144,
},
["Potere Ineguagliabile"] = {
155147,
},
["Combustione Critica"] = {
155148,
1254194,
},
["Vuoto Termico"] = {
155149,
1247729,
1247730,
},
["Debug - Garrison - Face You if Not Sitting"] = {
155151,
},
["Marchio del Raccoglitore di Fiori"] = {
155154,
},
["Apertura Gabbia dei Draghetti"] = {
155155,
},
["Summon Named Frostwolf 001"] = {
155156,
},
["Update Phases/Remove Spirit World Debuff"] = {
155162,
},
["Scudo di Terra Reattivo"] = {
155171,
155173,
156966,
},
["Cosmetic (Dead)"] = {
155184,
},
["Cauterizzazione Ferite"] = {
155186,
392638,
},
["Dispositivo di Soppressione"] = {
155203,
},
["Liberazione Proto-Drago"] = {
155205,
},
["Frantumazione Intimidatoria"] = {
155206,
},
["Rimozione Invisibilità"] = {
155210,
},
["Evocazione: Amalgama Oscuro"] = {
155212,
155227,
},
["Suicide (No Log, Wood Burst)"] = {
155214,
},
["Distruzione Forniture d'Estrazione"] = {
155218,
},
["Semi della Dissonanza"] = {
155219,
155220,
},
["Lupo Solitario"] = {
155228,
164273,
295390,
},
["Palmo della Frana"] = {
155230,
},
["Corruzione Rimossa"] = {
155231,
155232,
},
["Dormiente"] = {
155233,
160641,
180159,
255700,
305362,
319129,
327456,
335864,
336357,
373634,
384085,
387456,
390297,
392094,
392199,
392201,
392202,
392204,
426987,
426988,
428042,
442224,
446123,
468790,
1235986,
1246379,
1246822,
},
["Play Client-Side Scene: Flowerpicker Homage"] = {
155237,
},
["Temprato"] = {
155240,
},
["Respingente Sinistro"] = {
155243,
},
["Flowerpicker Homage - Talador"] = {
155244,
},
["Flowerpicker Homage - Frostfire Ridge"] = {
155249,
},
["Flowerpicker Homage - Gorgrond"] = {
155250,
},
["Flowerpicker Homage - Nagrand"] = {
155251,
},
["Flowerpicker Homage - Shadowmoon Valley"] = {
155252,
},
["Flowerpicker Homage - Spires of Arak"] = {
155253,
},
["Flowerpicker Homage - Tanaan Jungle"] = {
155254,
},
["Respingente Destro"] = {
155255,
},
["Evocazione: Rakla"] = {
155257,
},
["Attacco da Invisibile"] = {
155262,
},
["Spiriti Propizi"] = {
155271,
},
["Ascia Vendicativa"] = {
155279,
155292,
},
["Raffica di Palle di Cannone"] = {
155280,
155281,
155282,
155283,
155284,
155295,
155296,
},
["Cuore della Fornace"] = {
155288,
},
["Pugno a Terra"] = {
155294,
},
["Kaz Visuals"] = {
155302,
},
["Corpo Bruciato"] = {
155304,
194072,
},
["Award Loot - PvP - Battleground - Winner - Gold"] = {
155306,
},
["Award Loot - PvP - Battleground - Loser - Bronze"] = {
155307,
},
["Piazzamento Carica Esplosiva"] = {
155308,
},
["Evocazione: Kaz"] = {
155309,
},
["Toccato dal Fuoco"] = {
155313,
155315,
155317,
},
["NLC Aura Test"] = {
155316,
},
["Inarrestabile"] = {
155320,
155321,
155823,
173538,
200853,
335522,
352471,
371791,
371890,
},
["Contusione Pietrificante"] = {
155323,
155326,
155798,
},
["Rubble Open Visual"] = {
155324,
},
["Rutto di Fuoco"] = {
155328,
395115,
},
["Toccato dal Ghiaccio"] = {
155333,
155334,
155335,
397441,
},
["Fermezza da Ogre"] = {
155337,
155345,
155346,
},
["Detonazione Carica Esplosiva"] = {
155338,
},
["Furia della Burrasca"] = {
155339,
155343,
155344,
},
["Benedizione del Lupo Scoperta"] = {
155348,
},
["Torce"] = {
155349,
},
["Spirito del Lupo Scoperto"] = {
155351,
},
["Furia della Burrasca Scoperta"] = {
155352,
},
["Fermezza da Ogre Scoperta"] = {
155353,
},
["Toccato dal Fuoco Scoperto"] = {
155354,
},
["Toccato dal Ghiaccio Scoperto"] = {
155355,
},
["Catena di Fiamme"] = {
155356,
},
["Polvere della Caverna della Miniera dei Draenei"] = {
155359,
},
["Lancio Fertilizzante"] = {
155372,
},
["Mantice"] = {
155373,
},
["Talador 6.x: JLR - Side Quest - Jorune Mine - Intro Sequence Flag Quest"] = {
155374,
},
["Marchio del Cacciatore di D'kaan"] = {
155386,
},
["Tonico dell'Agilità Draenoriano"] = {
155396,
156073,
156561,
},
["Contusione Rovesciata"] = {
155397,
155398,
155417,
155418,
},
["Follow The Tracks: Area Trigger Dummy to D'kaan"] = {
155420,
},
["Face Random Non-Tank"] = {
155423,
155603,
},
["General Trigger 77"] = {
155425,
155431,
155434,
275118,
},
["Survey The Battlefield: Play Scene"] = {
155428,
},
["Catene dell'Incenerimento"] = {
155429,
155430,
},
["Possesso Barile"] = {
155438,
156267,
156271,
156272,
156273,
156275,
156276,
},
["Nave di Ferro"] = {
155439,
},
["Arrivo Capsula"] = {
155440,
160773,
165666,
179581,
},
["Affinamento Meteorite"] = {
155445,
},
["Ombrafoglia"] = {
155446,
164676,
},
["Zanna di Elekk Corazzata"] = {
155447,
},
["Fungo del Destino"] = {
155449,
},
["Evocazione: Fuochi"] = {
155453,
},
["Furia della Montagna"] = {
155454,
155456,
155457,
155656,
},
["Esplosione delle Catene dell'Incenerimento"] = {
155455,
},
["Astuzia del Lupo"] = {
155458,
155565,
},
["Spirito del Rylak"] = {
155459,
},
["Furia dell'Elekk"] = {
155460,
163247,
},
["Cuore del Mammuceronte"] = {
155462,
},
["Dissacratore"] = {
155463,
},
["After Them!: Abandon"] = {
155465,
},
["Accensione d'Anima"] = {
155469,
155470,
155472,
345211,
345214,
345251,
369197,
369215,
423611,
},
["Generic - Summons Transfer Threat to Demon Creator"] = {
155473,
},
["Sega Rotante"] = {
155478,
155479,
155483,
155490,
155491,
282898,
282945,
291263,
320144,
320145,
330434,
450580,
452715,
452716,
1214653,
},
["Utilizzo Schiacciacorpi - Teletrasporto"] = {
155481,
},
["Utilizzo Schiacciacorpi"] = {
155482,
},
["Scoiattolo Bollito dal Vuoto"] = {
155485,
},
["Orgrim Exposition"] = {
155495,
},
["Give 99 Mana"] = {
155496,
},
["Frammento Surriscaldato"] = {
155497,
155499,
155500,
155501,
155502,
155503,
},
["Siero Rinvigorente"] = {
155498,
161203,
188938,
326376,
326377,
},
["Debilitato"] = {
155504,
},
["Sfondamento Costole"] = {
155510,
},
["Mazzuolamento Ossa"] = {
155513,
},
["Generic - 2H Melee Instakill"] = {
155516,
},
["Scontro con Orgrim"] = {
155533,
},
["The Iron Front: Flavor Area Trigger Summon Iron Front Survivor"] = {
155535,
},
["Generic - Timer Aura - 2 Seconds"] = {
155536,
},
["Furia Distruttiva"] = {
155539,
240928,
240948,
240951,
},
["Terremoto Globale"] = {
155540,
},
["Vindicator Maraad: Dummy Attack w/Knockback"] = {
155544,
},
["Emanazioni Oscure"] = {
155545,
},
["Iron Horde Raider: Maraad's Attackers Attack"] = {
155546,
},
["Armatura Potenziata di Ketya"] = {
155551,
},
["Spam Prevention"] = {
155552,
},
["Scatola Cliccabile"] = {
155554,
212286,
279597,
},
["Orgrim Fight Phase"] = {
155559,
},
["Orgrim's Chains"] = {
155560,
},
["Failure Aura"] = {
155562,
167451,
217247,
},
["Bastion Rise: Client-Side Incoming Event to Maraad"] = {
155566,
},
["Evocazione: Lupo delle Braci"] = {
155570,
},
["Jump Out of Lava"] = {
155571,
},
["Attacco di Yrel"] = {
155573,
},
["Yrel Aura"] = {
155574,
},
["Guardiano di Elune"] = {
155578,
213680,
},
["Ispirazione Lunare"] = {
155580,
155627,
},
["Schiavo del Vuoto"] = {
155591,
},
["Salto in Fiamme"] = {
155596,
155608,
},
["The Ascent - Clean up (self)"] = {
155602,
},
["Infusione di Fiamme"] = {
155604,
155650,
155653,
155657,
173974,
173980,
341399,
341401,
391018,
391247,
1293971,
1298489,
},
["Cosmetic Lava"] = {
155609,
},
["Braci Inseguitrici"] = {
155610,
155611,
},
["Cosmetic - Camouflage State"] = {
155632,
},
["Frantumazione Barriera"] = {
155637,
398186,
},
["Cosmetic Explosion"] = {
155638,
},
["Abbandono Missione"] = {
155639,
155642,
155660,
156518,
159117,
159154,
159370,
161170,
162396,
163161,
163396,
163406,
163449,
164291,
164293,
164486,
165527,
165528,
165539,
165541,
166525,
168936,
169602,
171175,
172137,
172669,
176618,
176621,
176733,
176737,
178400,
183836,
185793,
186014,
186149,
186171,
188430,
188826,
199206,
204329,
204759,
204761,
204796,
204797,
204798,
204799,
204800,
204801,
205469,
205539,
206719,
206806,
206975,
206976,
207214,
208657,
208995,
208996,
209145,
209146,
210008,
210454,
210455,
211274,
211275,
211598,
211599,
214310,
214365,
214367,
216321,
217388,
218024,
219651,
220474,
221624,
221848,
221849,
221897,
222013,
222055,
222096,
222161,
222184,
222246,
222301,
222315,
223167,
223323,
223489,
225180,
227957,
229723,
230405,
230896,
231076,
231077,
231078,
231079,
231080,
231081,
231082,
231083,
231084,
231085,
231087,
231088,
231091,
231092,
231095,
231096,
231097,
231098,
231099,
231101,
231102,
231103,
231105,
231106,
231107,
231108,
231109,
231110,
231111,
231113,
231116,
231117,
231118,
231119,
231120,
231121,
231122,
231123,
231125,
231126,
231131,
231132,
231134,
231135,
231138,
231139,
231140,
231141,
231148,
231149,
231560,
232042,
233122,
233231,
240129,
243649,
243650,
247210,
250461,
250462,
250587,
251199,
261584,
261585,
262779,
262780,
262792,
263166,
270990,
272387,
273171,
274630,
275694,
290324,
290326,
290327,
290329,
290330,
290331,
300148,
301724,
301980,
313456,
316619,
316683,
319969,
321682,
324924,
344683,
344684,
345038,
346563,
346567,
346765,
356887,
398160,
398163,
398164,
398165,
398166,
456343,
1293188,
1293284,
},
["Ingresso di Durotan a Mazzapietra"] = {
155640,
},
["Mosche di Elekk"] = {
155645,
},
["NPC Reaction"] = {
155647,
},
["Chest-Bump"] = {
155649,
},
["Armamento"] = {
155652,
167920,
169448,
169449,
234955,
237764,
257068,
260046,
262327,
263052,
263053,
265138,
265941,
269295,
291162,
291555,
348276,
348524,
441766,
1294841,
},
["Rage Builder"] = {
155654,
},
["Red CTF Flag Visual"] = {
155655,
},
["Utilizzo Maschera"] = {
155658,
155678,
},
["Pompato"] = {
155665,
},
["Debug - Garrison - Create Object, Wanted Poster"] = {
155667,
},
["Germinazione"] = {
155675,
173138,
173146,
173152,
210861,
210866,
210971,
210974,
212174,
212175,
388796,
388797,
388798,
388799,
419697,
419710,
419724,
419732,
419759,
419797,
419803,
419863,
419894,
419895,
1256732,
1256734,
1256739,
1256741,
1256743,
1256750,
1256751,
1256753,
1256754,
1256759,
},
["Generic Mount-Pet Love Trigger"] = {
155676,
190368,
230419,
230420,
230421,
230422,
241120,
241135,
241137,
241138,
241143,
},
["Replace Death with Drown"] = {
155677,
},
["Canalizzazione d'Ombra"] = {
155680,
161748,
163286,
169475,
234289,
440253,
1308656,
},
["Ruggito Sgretolante"] = {
155681,
155691,
155703,
155727,
155730,
155735,
155742,
157960,
157967,
157968,
157969,
157970,
158855,
158856,
158857,
158860,
158862,
158864,
158923,
158924,
170170,
170173,
},
["enchant gloves - test"] = {
155692,
},
["Iron Star Area Trigger"] = {
155693,
},
["Urto al Petto"] = {
155695,
155842,
155844,
155845,
},
["Launch Talador Iron Horde Finale Scenario"] = {
155696,
},
["Catena di Orgrim"] = {
155698,
},
["Seeding the Land"] = {
155699,
},
["Bersaglio Veicolo"] = {
155702,
},
["Lama Rimbalzante"] = {
155705,
155711,
284263,
285028,
285047,
285050,
285055,
285056,
285058,
285134,
333861,
},
["We Need Three Things: Black Powder Trail - Scene Aura"] = {
155717,
},
["Sbarco dal Treno"] = {
155719,
156164,
163827,
},
["Ciclone di Ferro Nero"] = {
155720,
155721,
155728,
166149,
},
["Nucleo di Magma"] = {
155723,
},
["Cattura Orgrim"] = {
155724,
},
["Tuurem Explosion (Flag Quest)"] = {
155725,
},
["Play Client-Side Scene: Tuurem Explosion"] = {
155726,
},
["Salto del Nucleo di Magma"] = {
155732,
},
["Pozza di Scorie"] = {
155738,
155743,
163532,
},
["Corvo del Terrore"] = {
155741,
},
["Cristallo Apexis Caricato"] = {
155744,
},
["Cucciolo del Terrore"] = {
155748,
},
["General Trigger 45 (Target Self and Summons)"] = {
155749,
},
["Cancel Summon Functional Iron Shredder"] = {
155750,
166076,
},
["Magma Primordiale"] = {
155754,
},
["Carica di Apexis"] = {
155755,
},
["Khadgar and Durotan Conversation"] = {
155761,
},
["Getto di Lava Antico"] = {
155763,
},
["Evocazione: Anima"] = {
155768,
196053,
196073,
306214,
306236,
306243,
310409,
310410,
318327,
335746,
},
["Give 49 Mana"] = {
155770,
},
["Creazione Dispositivo di Soppressione"] = {
155771,
},
["Debug - Garrison - NPC Takes Break - Current Target"] = {
155775,
},
["Evocazione: Lupi delle Braci"] = {
155776,
},
["Rinvigorimento (Germinazione)"] = {
155777,
419205,
},
["Autopaura Selvaggia"] = {
155778,
},
["Fauci Oscure"] = {
155779,
155781,
197383,
},
["Debug - Garrison - NPC Takes Break - Self Target"] = {
155780,
},
["Maestria: Guardiano della Natura"] = {
155783,
159195,
},
["Self Destruction: Trigger Scene Advance"] = {
155787,
},
["Geyser di Lava"] = {
155789,
155792,
216373,
216385,
216407,
402985,
403365,
403367,
422691,
422742,
422823,
},
["Slancio Tagliente"] = {
155794,
155830,
155840,
155841,
155843,
160796,
173878,
173879,
},
["Evocazione: Frammenti di Scoria"] = {
155799,
155800,
},
["Debug - Garrison - Push Need - 1-Shot, Despawn"] = {
155801,
},
["Debug - Garrison - Push Need - 1-Shot, Comfort"] = {
155806,
},
["Evocazione: Kaduz"] = {
155808,
},
["Inizio Analisi Dati"] = {
155811,
},
["Transition: Kaz leaving Stonemaul"] = {
155812,
},
["See Torture"] = {
155813,
},
["Reclutamento di Ferro"] = {
155817,
},
["Bruciature Ustionanti"] = {
155818,
159182,
161813,
161823,
456782,
},
["Guidato dalla Fame"] = {
155819,
165127,
},
["Frammenti di Scoria"] = {
155821,
},
["Dummy Consume Blackrock Spell"] = {
155822,
},
["Visioni dal Vuoto"] = {
155825,
155828,
155829,
155831,
},
["Instabile"] = {
155826,
162276,
},
["Arruffamento Pelliccia"] = {
155835,
204031,
362723,
362725,
},
["Pirostellina di Ferro"] = {
155838,
},
["Fire Victims"] = {
155839,
},
["Esilio di Samaara"] = {
155846,
},
["Evocazione: Kyresh"] = {
155851,
},
["Casco da Immersione di Pelle di Rana"] = {
155853,
},
["Aumento Calore"] = {
155855,
},
["Creazione Minerale di Roccianera"] = {
155856,
155857,
155859,
},
["Consumo Minerale di Roccianera"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["Prototipo di Granata a Impulsi"] = {
155864,
165190,
165191,
165194,
165195,
165206,
},
["Turbine Devastante"] = {
155865,
206851,
219114,
},
["Velen's Staff - PH MODEL"] = {
155867,
},
["Evocazione: Bastone di Velen"] = {
155871,
155896,
155904,
155914,
241612,
},
["Meeting Request: Summon Cosmetic Slavemaster Ok'mok"] = {
155874,
},
["Loot Sparkles"] = {
155876,
265052,
265054,
},
["Giglio d'Ombra"] = {
155877,
},
["Evocazione: Immagine di Velen"] = {
155880,
},
["RKS Dummy Effect Periodic Aura A"] = {
155882,
},
["RKS Dummy Effect Periodic Aura B"] = {
155883,
},
["RKS Dummy Effect Periodic Aura C"] = {
155884,
},
["Sabotage War Machine 02 - Dummy"] = {
155886,
},
["Ricarica di Velen"] = {
155891,
},
["No NPC Damage Below Override Points%"] = {
155893,
317703,
318002,
352930,
369446,
},
["Evocazione: Maraad"] = {
155894,
155941,
161665,
164797,
165800,
166059,
172898,
178326,
},
["Collisione Scuotiterra"] = {
155897,
},
["Furia Rotolante"] = {
155898,
155900,
174183,
1233460,
1233461,
1234099,
1234100,
},
["Espulsione Scoria Instabile"] = {
155907,
155908,
155916,
},
["Esplosione Scoria Instabile"] = {
155910,
155923,
},
["Allow Molten Torrent Cast"] = {
155912,
},
["Mine dell'Orda di Ferro"] = {
155918,
155919,
},
["Catene Sferzanti"] = {
155928,
},
["Wind Ramp B"] = {
155929,
},
["Launch Quest - The Iron March"] = {
155931,
},
["The Prototype: Summon Hansel Actor"] = {
155933,
},
["Finale Cinematic"] = {
155940,
176892,
177097,
177100,
177106,
177107,
},
["Limbflayer Stabbing Scenes"] = {
155944,
},
["Darkness Falls Completion"] = {
155953,
},
["Darkness Falls Completion Event"] = {
155954,
},
["Velen Holy State"] = {
155958,
},
["Rampa del Vento C"] = {
155964,
},
["Rampa del Vento D"] = {
155965,
},
["Rampa del Vento E"] = {
155966,
},
["Wind Ramp L"] = {
155968,
},
["Wind Ramp M"] = {
155969,
},
["Wind Ramp R"] = {
155970,
},
["Wind Ramp T"] = {
155971,
},
["The Iron Front: Powder Keg Explosion"] = {
155973,
},
["Debug - Garrison - Population, Remove People and Props"] = {
155975,
},
["Summon Thaelin Suit Transition"] = {
155979,
},
["To the Garrison - Clean Up"] = {
155980,
},
["Summon Suit Transition"] = {
155981,
},
["Summon Suit Guardian"] = {
155982,
},
["Spear Arm Visual"] = {
155983,
},
["Maintain Summon: The Suit Guardian"] = {
155988,
},
["Scudo della Stella Oscura"] = {
155993,
},
["Piastre Ustionanti"] = {
155994,
161570,
162538,
162545,
},
["Presse"] = {
155995,
158139,
158140,
160143,
160346,
160578,
160718,
174825,
174826,
178334,
},
["Creazione Polvere di Alascura"] = {
155999,
},
["Spear Arm Chain"] = {
156005,
},
["Give Boss Kill Credit"] = {
156014,
},
["Sguardo Tagliente"] = {
156015,
156017,
156019,
158242,
},
["Create Garrison: Shadowmoon Valley Alliance"] = {
156020,
},
["Luce di Ata'luur"] = {
156021,
},
["Spazzata Tripla"] = {
156022,
156023,
156027,
},
["Lancio Bombe di Scorie"] = {
156030,
156031,
156033,
156034,
156991,
156996,
156997,
156998,
156999,
159179,
},
["Bomba di Scorie"] = {
156032,
156035,
156036,
156037,
156044,
156053,
156057,
157015,
176133,
},
["Caduta del Martello"] = {
156038,
156039,
156040,
},
["Richiamo delle Ombre"] = {
156041,
156048,
207816,
331993,
},
["Pieno di Scorie"] = {
156047,
156420,
156548,
157018,
157322,
},
["Give Item - Barbed Thunderlord Spear"] = {
156049,
},
["Spaccamissile di Oglethorpe"] = {
156050,
156052,
156055,
162202,
},
["Cosmetic - Dark Portal"] = {
156051,
},
["Cosmetic - Shadow Beam - Duskfall Island"] = {
156054,
},
["Buco di Scorie"] = {
156056,
156065,
157021,
},
["Calcio Brutale"] = {
156058,
176194,
176688,
319167,
},
["Filamento di Megawatt"] = {
156059,
156060,
156061,
162203,
},
["Tonico Superiore dell'Agilità Draenoriano"] = {
156064,
156569,
},
["Tonico della Versatilità Draenoriano"] = {
156067,
156072,
},
["Canale Arcano"] = {
156068,
174998,
189573,
190953,
194229,
220439,
224431,
224434,
224861,
229527,
237383,
261633,
468595,
},
["Tonico della Celerità Draenoriano"] = {
156069,
},
["Tonico dell'Intelletto Draenoriano"] = {
156070,
156563,
},
["Tonico della Forza Draenoriano"] = {
156071,
156564,
},
["Tonico dell'Armatura Draenoriano"] = {
156074,
156567,
162289,
},
["You Can Summon Thaelin's Quick Fix"] = {
156076,
177844,
},
["Tonico della Tempra Draenoriano"] = {
156077,
156568,
},
["Tonico Superiore della Celerità Draenoriano"] = {
156078,
},
["Tonico Superiore dell'Intelletto Draenoriano"] = {
156079,
156571,
},
["Tonico Superiore della Forza Draenoriano"] = {
156080,
156572,
},
["Tonico Superiore della Versatilità Draenoriano"] = {
156081,
},
["Tonico Superiore dello Spirito Draenoriano"] = {
156082,
},
["UNUSED"] = {
156083,
156481,
156562,
156565,
156566,
156570,
156573,
156574,
156575,
156583,
160961,
160967,
160976,
160980,
160985,
160988,
163345,
163521,
281918,
284248,
296929,
311807,
316282,
316284,
316289,
316290,
316293,
316294,
316430,
316431,
322558,
336831,
1239280,
1239686,
},
["Tonico Superiore della Tempra Draenoriano"] = {
156084,
156576,
},
["Rituale di Ango'rosh"] = {
156087,
},
["Evocazione: Grimorio del Vincolo"] = {
156092,
},
["Esplosione Bomba Incendiaria"] = {
156101,
157004,
},
["Evocazione: Grimorio di Ango'rosh"] = {
156102,
},
["Lancio Impalante"] = {
156107,
156110,
156111,
156141,
168269,
168273,
168274,
175013,
},
["Baccello di Spora Gassosa"] = {
156108,
},
["Ombre Agitate"] = {
156109,
156112,
156214,
176874,
216106,
216107,
},
["Cosmetic - Red Beam"] = {
156117,
},
["Leash Aura"] = {
156118,
},
["Spore Gassose"] = {
156119,
156133,
156159,
},
["Evocazione: Spirito Ogre"] = {
156121,
},
["Cosmetic - Blue Beam"] = {
156124,
},
["Gancio per Carne"] = {
156125,
156127,
221226,
221231,
221232,
221239,
221462,
221463,
248148,
248151,
257340,
257342,
257348,
257354,
257367,
257394,
257405,
257431,
257434,
275107,
279370,
282065,
301820,
320208,
320314,
320317,
321102,
322548,
322560,
322681,
327028,
327041,
327088,
327461,
327463,
327952,
334606,
454544,
},
["Restringimondo"] = {
156132,
162206,
},
["Mannaia"] = {
156143,
156147,
212333,
212335,
},
["Submerged + 30% Grow"] = {
156145,
},
["Viticcio Selvatico"] = {
156148,
156149,
},
["Pensieri Fluenti"] = {
156150,
},
["Batticarne"] = {
156151,
198571,
198572,
},
["Ferite Zampillanti"] = {
156152,
156153,
158341,
194051,
194052,
},
["Vigore di Ango'rosh"] = {
156154,
},
["[DND] Shadowy Ghost Visual - Custom Talador"] = {
156155,
},
["Force Reaction"] = {
156161,
177138,
},
["Khadgar and Maraad Conversation"] = {
156166,
},
["Cremazione Cadaveri"] = {
156167,
156168,
160852,
},
["Scenario Queue/Kill Credit: Speak to Khadgar"] = {
156169,
},
["Roccianera Vomitata"] = {
156177,
156179,
156186,
156203,
},
["Debug - Garrison - Create Object, Lumberjack, wood"] = {
156183,
},
["Evocazione: Controllore Resti"] = {
156188,
},
["Individuazione Bestia"] = {
156190,
},
["Cosmetic - Large Fire 6FX"] = {
156191,
},
["Carica della Bestia"] = {
156192,
},
["Cosmetic - Large Fire 6FX 2.00"] = {
156196,
},
["Debug - Garrison - Port to Target"] = {
156200,
},
["Shadowy Ghost Cosmetic Spawn Spell Blue"] = {
156204,
},
["Evocazione: Zannabianca"] = {
156205,
},
["Evocazione: Predatore della Notte"] = {
156206,
},
["Ombra Persistente"] = {
156210,
156218,
382524,
385960,
386081,
405083,
405084,
409299,
453984,
},
["Attivazione Runa"] = {
156219,
199840,
200471,
259788,
259800,
259801,
259802,
343609,
},
["Debug - Garrison - Create Townie, Lumberjack"] = {
156221,
},
["Damaged Tanked Cosmetic"] = {
156224,
},
["Carro Danneggiato"] = {
156226,
156227,
156229,
156230,
156231,
156232,
158002,
},
["Ira Arcana"] = {
156234,
156238,
156239,
160369,
160370,
163968,
178419,
302270,
},
["Prefight Cosmetic Boss Aura"] = {
156237,
},
["Torrente Acido"] = {
156240,
156243,
156297,
156300,
156309,
156324,
160465,
},
["Prefight Cosmetics - Stalker Periodic Aura - MRN"] = {
156255,
},
["Screen Effect"] = {
156262,
},
["Update Phases and Zone Auras"] = {
156263,
},
["Boom del Barile Esplosivo"] = {
156265,
},
["Visuale Minerale"] = {
156268,
},
["Collisione Minerale"] = {
156269,
347298,
347352,
347582,
347585,
347588,
347589,
347591,
},
["Colpo di Carabina"] = {
156270,
1228037,
1233855,
},
["Rimprovero"] = {
156274,
156281,
164684,
166385,
169601,
193134,
221362,
227854,
301160,
302477,
316612,
319212,
319215,
319221,
322554,
322567,
418297,
},
["Lancio Campione"] = {
156284,
297171,
469242,
469243,
},
["Chest-Bump NPC"] = {
156298,
156299,
},
["Mortaio dei Roccianera"] = {
156301,
160963,
161258,
163541,
163544,
163550,
163741,
166084,
176116,
},
["Spingarda a Frammentazione"] = {
156303,
160943,
166675,
166676,
167516,
168910,
170750,
176283,
177001,
221357,
221358,
221432,
221433,
221438,
247923,
247927,
247929,
247932,
247939,
247944,
247949,
251223,
251224,
255641,
268222,
268223,
268224,
273778,
283868,
283869,
},
["Frantumazione Pesante"] = {
156305,
189079,
189282,
189284,
189788,
189791,
189793,
189798,
189801,
229611,
357108,
465905,
1263444,
},
["Furia di Ferro"] = {
156307,
156308,
159782,
},
["Folgore di Lava"] = {
156310,
273448,
273449,
273453,
},
["Chest-Bump VFX Stalker"] = {
156313,
156315,
156316,
},
["Force Player to Cast Rope"] = {
156317,
},
["Tiro Lancia - Corda"] = {
156318,
},
["Dardo Cauterizzante"] = {
156323,
160140,
160177,
1236116,
},
["Ali di Demone"] = {
156326,
},
["Mod Scale 10-30%"] = {
156328,
},
["Skall Trigger"] = {
156331,
},
["Mammina?"] = {
156339,
156342,
},
["Dummy to Confused Peachick"] = {
156343,
},
["Casco da Immersione di Grommar"] = {
156344,
},
["Tuta da Immersione di Grommar"] = {
156347,
156353,
},
["Bomba Vulcanica"] = {
156348,
156349,
156413,
458651,
458657,
458659,
},
["Chat Bubble"] = {
156354,
382694,
382695,
},
["Colpi a Frammentazione dei Roccianera"] = {
156357,
160996,
},
["Treno Frecciacupa"] = {
156363,
161181,
161287,
164736,
164739,
166293,
166324,
166328,
166329,
166583,
167027,
167030,
167042,
167044,
167045,
167046,
167591,
167663,
167665,
171568,
171756,
171774,
171941,
174940,
174941,
174943,
174944,
178417,
178494,
178745,
178746,
178747,
178799,
178800,
179033,
387282,
387287,
387366,
},
["Cosmetic"] = {
156365,
159522,
179296,
179300,
276983,
279498,
279592,
279594,
279601,
279602,
280326,
280597,
280925,
280998,
281040,
281348,
281401,
281421,
281434,
313317,
313328,
396723,
397075,
397492,
398071,
398072,
398073,
429361,
472404,
472405,
472411,
472412,
472413,
472414,
472415,
472418,
472419,
472420,
1215152,
1215638,
1215788,
1215851,
1216115,
1216128,
1216888,
1216889,
1223181,
1223185,
1249175,
},
["Turbinio di Sangue"] = {
156366,
},
["Vortice Insanguinato"] = {
156367,
},
["Thunderlord Outer Barrier Credit"] = {
156372,
},
["Scheggia Esplosiva"] = {
156374,
156388,
156390,
160453,
473009,
},
["Cosmetic - Chains (Base -> Breath) - Breaks On Combat"] = {
156376,
},
["Exercise: Force Cast"] = {
156378,
},
["Trasferimento Essenza"] = {
156381,
244494,
252776,
252777,
289573,
366744,
366749,
},
["Folgoratore Neurale"] = {
156385,
156387,
156389,
},
["Play Yuuri Scene"] = {
156394,
},
["Test Cup Visual"] = {
156397,
},
["Manrovescio di Ferro"] = {
156398,
},
["Esplosione della Sala dei Rifornimenti"] = {
156399,
},
["Scorie Fuse"] = {
156400,
156401,
156825,
177377,
229394,
229395,
403040,
403043,
427729,
},
["ANNIENTAMENTO"] = {
156406,
156439,
175139,
},
["Minefield Launcher"] = {
156407,
},
["Bomba Altamente Esplosiva"] = {
156408,
156409,
198720,
},
["Mina di Prossimità Piazzata"] = {
156416,
},
["Pozione dell'Agilità Draenoriana"] = {
156423,
156577,
},
["Pozione dell'Intelletto Draenoriana"] = {
156426,
156578,
},
["Scatto Robotico"] = {
156427,
},
["Pozione della Forza Draenoriana"] = {
156428,
156579,
},
["Pozione della Versatilità Draenoriana"] = {
156430,
156580,
},
["Debug - Garrison - Create Townie, Alchemist"] = {
156431,
},
["Pozione del Mana Canalizzato Draenoriana"] = {
156432,
156581,
},
["Debug - Garrison - Create Object, Alchemist - Chair"] = {
156433,
},
["Debug - Garrison - Create Object, Alchemist - Use Standing"] = {
156434,
},
["Evocazione: Veleno di Inseguitore Ombraculeo"] = {
156435,
156911,
},
["Pozione del Mana Draenoriana"] = {
156436,
156582,
},
["Frastornamento Robotico"] = {
156437,
},
["Tonico Curativo"] = {
156438,
172540,
1246659,
},
["Demolition Random"] = {
156440,
},
["Demolition Player"] = {
156441,
},
["Demolition Falloff"] = {
156442,
},
["Evocazione: Veleno di Ombraculeo"] = {
156443,
},
["Esplosione di Microonde"] = {
156444,
},
["Pozione del Rinvigorimento Draenoriana"] = {
156445,
156584,
},
["Ombraculeo di Ragno Velenoso"] = {
156447,
},
["Ipertrivella"] = {
156450,
},
["Corde Tritaossa"] = {
156456,
156459,
156462,
156463,
},
["Demolizione Massiccia"] = {
156460,
156479,
156503,
},
["Visioni Intossicanti"] = {
156461,
},
["Risonanza Distruttiva"] = {
156467,
156469,
156639,
156673,
156734,
156799,
156800,
156923,
156941,
159200,
160342,
164074,
174106,
174116,
178410,
178413,
},
["Prigione di Malacarne"] = {
156468,
},
["Energia Infernale"] = {
156470,
},
["Evocazione: Aberrazione Arcana"] = {
156471,
164318,
},
["Carneficina"] = {
156472,
156619,
175315,
175321,
202922,
244106,
244122,
321530,
321538,
329875,
329906,
356924,
356925,
458752,
459269,
459283,
1272099,
},
["Shockstart"] = {
156473,
156474,
},
["Pila di Macerie"] = {
156480,
},
["Personalità Magnetica"] = {
156482,
156483,
156484,
},
["Eruzione Magnetica"] = {
156485,
},
["Bomba a Scoppio Ritardato"] = {
156489,
158084,
159480,
159481,
159482,
160050,
162286,
174816,
},
["Evocazione: Lancia Tritaossa"] = {
156490,
},
["Create Reset Area Triggers"] = {
156492,
},
["Lancia Tritaossa"] = {
156495,
},
["Vuoto di Gravità"] = {
156499,
156502,
156516,
},
["Cosmetic Spear"] = {
156504,
},
["Visioni Striscianti"] = {
156512,
},
["Sparizione Illusioni"] = {
156514,
},
["Essenza Demoniaca"] = {
156519,
159803,
221431,
221434,
221436,
221437,
229293,
236493,
},
["Animazione Annientatore"] = {
156525,
},
["Send General Trigger 7"] = {
156526,
},
["Animazione Annientatore 2"] = {
156528,
},
["Controllo Fiamma"] = {
156532,
},
["Crescita Fiamma"] = {
156533,
},
["Evocazione: Fiamma"] = {
156535,
},
["Boss Emote To Player"] = {
156536,
156557,
156558,
},
["Stella Oscura"] = {
156539,
156545,
156551,
178607,
178609,
184540,
369774,
397631,
397632,
397633,
397634,
397635,
397636,
1225405,
1225452,
1225453,
1225473,
1226659,
1226660,
1248134,
1248137,
},
["Cavalca Gigante Pallido"] = {
156540,
},
["Fuoriuscita dal Gigante Pallido"] = {
156541,
},
["Presa Paralizzante"] = {
156542,
156543,
156546,
156547,
156609,
156611,
156612,
156613,
156938,
156971,
},
["Treno in Movimento"] = {
156553,
156554,
165197,
176312,
176822,
176823,
},
["Pietra Filosofale Draenoriana"] = {
156560,
157136,
},
["Olio Falciforme"] = {
156585,
},
["Calderone Alchemico"] = {
156586,
160434,
161535,
162796,
167622,
},
["Catalizzatore Alchemico"] = {
156587,
168042,
},
["Catalizzatore Alchemico - Erba del Fuoco"] = {
156588,
},
["Catalizzatore Alchemico - Acchiappamosche"] = {
156589,
},
["Catalizzatore Alchemico - Stellaria"] = {
156590,
},
["Alchimia Primordiale"] = {
156591,
},
["Catalizzatore Alchemico - Orchidea"] = {
156592,
},
["Catalizzatore Alchemico - Loto"] = {
156593,
},
["Libro Bruciato"] = {
156594,
},
["Bruciatura Grimorio"] = {
156595,
160016,
},
["Debug - Garrison - Create Townie, Laborer"] = {
156597,
},
["Blaze Check Valid Location"] = {
156602,
156625,
156627,
},
["Alchimia di Draenor"] = {
156608,
156614,
264247,
264248,
},
["Evocazione: Nemico"] = {
156615,
298766,
301790,
},
["Schiacciamento Ragnetto"] = {
156622,
209828,
},
["Aura di Ragnetto Tessimorte"] = {
156623,
},
["Siero della Mutazione"] = {
156624,
},
["Fuoco Rapido"] = {
156626,
156628,
156629,
156631,
156637,
},
["Palla con Catena"] = {
156638,
167049,
254966,
327863,
331014,
331165,
331170,
},
["Armamenti Ardenti"] = {
156642,
156765,
229352,
229354,
},
["Rapid Fire Target Visual"] = {
156649,
},
["Pegno del Veterano dei Lupi Bianchi"] = {
156654,
},
["Morso di Veleno di Ombraculeo"] = {
156658,
},
["Antitossina per Veleno di Ragno"] = {
156664,
},
["Tiro di Ferro"] = {
156666,
156669,
167239,
167365,
168994,
172327,
174177,
174209,
176285,
},
["Placcatura di Ferro Nero"] = {
156667,
},
["Evocazione: Helga"] = {
156668,
},
["Evocazione: Grulk"] = {
156670,
156697,
156700,
156703,
156865,
},
["6675"] = {
156675,
},
["Freccia Elementale"] = {
156677,
},
["Dispositivo Incendiario"] = {
156681,
156683,
156685,
156688,
},
["Intercettazione Fiammeggiante"] = {
156686,
},
["Detonazione Incendiaria"] = {
156687,
},
["Fiamma Insaziabile"] = {
156689,
156713,
298907,
},
["Helga Cosmetic"] = {
156690,
},
["Helga Leaves Cosmetic"] = {
156691,
},
["Force Player to Summon Helga"] = {
156693,
},
["Proiettile Esplosivo"] = {
156698,
156728,
156730,
156731,
261608,
261609,
261611,
},
["Bombardment Tracking Quest Complete"] = {
156699,
},
["Alex Force Skybox Debug"] = {
156707,
},
["Thunderlord Middle Barrier Credit"] = {
156711,
},
["Thunderlord Inner Barrier Credit"] = {
156712,
},
["Give Item - Baby Rylak"] = {
156714,
},
["Cucciolo di Rylak"] = {
156715,
},
["Ossessione del Globo"] = {
156716,
156721,
},
["Veleno di Morte"] = {
156717,
},
["Esplosione Necrotica"] = {
156718,
258543,
313261,
315907,
323038,
343165,
343169,
343171,
349861,
},
["Evocazione: Armamenti Incantati"] = {
156724,
156725,
161409,
163644,
},
["Ping Spear Stalker"] = {
156732,
},
["Chain - Baby Rylak"] = {
156735,
},
["\"Mole Machine, Go Home!\""] = {
156736,
},
["Wind Ramp S"] = {
157091,
},
["Fuori dai Confini -> Landa di Fuocogelo (Orda)"] = {
156737,
},
["Fuori dai Confini -> Valle di Torvaluna (Alleanza)"] = {
156740,
},
["Corrente di Terra"] = {
156741,
246262,
},
["Piume Roventi"] = {
156742,
159381,
159382,
1253362,
1253527,
1253528,
},
["Character Upgrade Spell Tier"] = {
156747,
},
["Debug - Garrison - Push Need - 1-Shot, LumberJack - Store Log"] = {
156748,
},
["Debug - Garrison - Push Need - 1-Shot, LumberJack - Store Log - Self"] = {
156749,
},
["P.O.S.T.A. per Tutti"] = {
156756,
},
["Esplosione Laboratorio"] = {
156760,
},
["Evocazione: Novellino dell'Orda di Ferro"] = {
156761,
},
["Difesa Laser"] = {
156771,
156786,
176565,
},
["Teletrasporto: Landa di Fuocogelo"] = {
156773,
171596,
},
["Teletrasporto: Portale Oscuro, Terre Devastate"] = {
156774,
347354,
},
["Sferzata del Vuoto Squarciante"] = {
156776,
},
["Fuochi Respingenti"] = {
156777,
156778,
173421,
},
["Silenziatore Neurale"] = {
156779,
},
["Ritrovamento Frammento delle Anime"] = {
156781,
},
["Debug - Garrison - Remove Need, LumberJack - Store Log - Self"] = {
156782,
},
["Podling Vignette Boss"] = {
156783,
},
["Garrison - Human Male - Carrying Lumber"] = {
156784,
},
["Oscurato"] = {
156785,
160131,
267050,
353846,
382799,
412223,
1254758,
1254824,
1300246,
},
["High Soulpriest Durem Visual"] = {
156787,
},
["Drain Soul Cosmetic"] = {
156792,
156862,
175502,
},
["Vortice di Chakram"] = {
156793,
1252843,
1281396,
1281411,
1281786,
1281809,
1281839,
1281845,
},
["Evocazione: Carro dell'Orda di Ferro"] = {
156795,
},
["Uncorrupted Spirit Visual"] = {
156797,
156798,
},
["Inondazione"] = {
156802,
156804,
159172,
159173,
159183,
207348,
221772,
224320,
224321,
224323,
224354,
224356,
295346,
299704,
299713,
378776,
378777,
388882,
422815,
422820,
422821,
1293792,
1294778,
1294880,
1294921,
},
["In Range"] = {
156805,
},
["Teleport to Center"] = {
156806,
},
["Cancel Summon Thrall, Drek'thar, Durotan"] = {
156820,
},
["Scarto Surriscaldato"] = {
156823,
},
["Pira Infernale"] = {
156824,
},
["Cratere di Scorie"] = {
156826,
156827,
},
["Debug - Garrison - Create Townie, Jewelcrafter"] = {
156828,
},
["In Acqua"] = {
156830,
1297722,
},
["Draenor Scaling Aura"] = {
156832,
},
["Spine di Roccianera"] = {
156834,
},
["Raggio della Corruzione"] = {
156835,
159437,
229665,
362506,
362507,
},
["Disenchant Visual - Indefinite"] = {
156837,
},
["Debug - Garrison - Push Need - 1-Shot, Laborer - Store Stone - Self"] = {
156847,
},
["Debug - Garrison - Remove Need, Laborer - Store Stone - Self"] = {
156848,
},
["Canale Sonico"] = {
156849,
},
["Garrison - Human Male - Carrying Stone"] = {
156850,
},
["Visuale Circolo Demoniaco"] = {
156860,
},
["Trasformazione di Afflizione"] = {
156863,
},
["Trasformazione Distruzione"] = {
156866,
},
["Evocazione: Cittadino di Telmor Urlante"] = {
156869,
},
["Applicazione Aura"] = {
156870,
156871,
156976,
205613,
205657,
205663,
205664,
205665,
205666,
205728,
},
["Evocazione: Restalaan e Guardie"] = {
156875,
},
["Script Effect"] = {
156876,
},
["Raffica di Roccianera"] = {
156877,
156878,
156879,
159289,
173459,
173461,
},
["Evocazione: Corki"] = {
156884,
},
["Schiacciamento Carro"] = {
156889,
},
["Evocazione Aura"] = {
156894,
},
["Newer Holy Hand Grenade of the Resistance"] = {
156899,
},
["Evocazione: Restalaan"] = {
156900,
},
["Sovraccarico di Pressione"] = {
156902,
},
["Scintille di Murmur"] = {
156904,
},
["Ride Out: Summon Suit Actor Outro"] = {
156905,
},
["Creazione Famiglio di Murmur"] = {
156906,
},
["Evocazione: Guardia 1"] = {
156907,
165615,
},
["Evocazione: Guardia 2"] = {
156908,
165616,
},
["Faro di Fede"] = {
156910,
295722,
1279303,
},
["Ride Out: Summon Thaelin Actor Outro"] = {
156912,
},
["Garrison - Human Male - Carrying Ingots"] = {
156915,
},
["Debug - Garrison - Push Need - 1-Shot, Mining - Store ingots - Self"] = {
156916,
},
["Termoregolatore"] = {
156918,
},
["Trasformazione Demonologia"] = {
156919,
},
["Seme della Malevolenza"] = {
156921,
156924,
166451,
},
["Egida dell'Anima"] = {
156922,
},
["Eruzione di Scorie"] = {
156928,
156930,
157029,
389059,
395656,
},
["Inizio Evento"] = {
156929,
159476,
159498,
185051,
197770,
209101,
209815,
209975,
210527,
210530,
212651,
240961,
241025,
261650,
270300,
270301,
272335,
281671,
281717,
291780,
292497,
307045,
307522,
307921,
313103,
315816,
323514,
343000,
349639,
414211,
},
["Helga Entrance Tmer"] = {
156942,
},
["Create Shipment Test"] = {
156944,
},
["Enorme Eruzione di Scorie"] = {
156948,
157032,
},
["Helga Mounts Gargatuan"] = {
156949,
156950,
},
["Garrison - LumberJack - Drop Lumber"] = {
156951,
},
["Helga Instant Kill Gargantuan"] = {
156952,
},
["Garrison - Create LumberPile"] = {
156953,
},
["Mina Replicante"] = {
156957,
},
["Mina Fortificante"] = {
156958,
},
["Mina della Dislocazione"] = {
156959,
},
["Mina Base"] = {
156961,
},
["Tocco del Caos"] = {
156967,
156968,
169028,
174754,
},
["Send General Trigger 333"] = {
156978,
156979,
},
["Runa della Terra Devastante"] = {
156980,
156981,
157042,
161807,
161839,
161841,
161923,
},
["Fortificazione"] = {
156982,
209033,
213340,
213341,
307231,
413420,
470062,
},
["Visuale Dislocazione"] = {
156983,
},
["Esplosione Ultrannientatore"] = {
156985,
},
["Giustizia di Turalyon"] = {
156987,
},
["Consapevolezza di Uther"] = {
156988,
},
["Rettitudine di Liadrin"] = {
156989,
},
["Verità di Maraad"] = {
156990,
},
["Rottura Sigillo"] = {
156992,
315838,
315844,
315846,
356221,
368944,
368945,
368946,
368947,
368948,
368949,
392420,
},
["Evocazione: Squartaviscere"] = {
156993,
},
["Griglia Aggiuntiva"] = {
156995,
},
["Applicazione Bombe di Scorie"] = {
157000,
},
["Ondata del Caos"] = {
157001,
157002,
177288,
177289,
217954,
217958,
218118,
248650,
248663,
248665,
},
["Caverna Vile"] = {
157003,
},
["Assalto Massiccio"] = {
157005,
173582,
292903,
320734,
347091,
},
["Thunderlord Barricade Destroyed - Inner"] = {
157009,
},
["Tiro Penetrante Acuminato"] = {
157013,
},
["template"] = {
157016,
},
["Ira Solare"] = {
157020,
158429,
177452,
204842,
264125,
283386,
292668,
292669,
312964,
326690,
387091,
1236972,
},
["Stelo di Erba del Gelo"] = {
157022,
},
["Stelo di Erba del Fuoco"] = {
157023,
},
["Icore di Acchiappamosche di Gorgrond"] = {
157024,
},
["Petalo di Stellaria"] = {
157025,
},
["Petalo di Fogliaspina di Nagrand"] = {
157027,
},
["Petalo di Orchidea di Talador"] = {
157028,
},
["Raggio Sacro"] = {
157030,
158565,
313569,
372969,
1234583,
1234897,
1235193,
},
["Ride Out: The Suit's Rockets"] = {
157033,
},
["Resilienza dei Naaru"] = {
157035,
},
["Rapidità dei Naaru"] = {
157038,
},
["Balzo Demoniaco"] = {
157039,
157040,
157041,
169157,
169183,
173207,
173697,
176020,
176022,
176340,
179936,
183391,
183408,
185512,
185515,
190011,
190012,
190042,
},
["Salvato dalla Luce"] = {
157047,
157128,
461578,
},
["Verdetto Finale"] = {
157048,
162221,
198038,
282124,
336872,
337228,
337247,
383327,
383328,
383329,
414949,
1251812,
},
["Colpi Tonanti"] = {
157054,
157055,
162355,
},
["Runa della Terra Ghermitrice"] = {
157056,
157059,
157060,
157061,
157212,
},
["Terra Ghermitrice"] = {
157062,
157063,
157064,
157065,
160957,
161163,
},
["Walter"] = {
157066,
},
["Nitronite di Roccianera"] = {
157067,
},
["Wormhole 01"] = {
157074,
},
["Wind Ramp F"] = {
157075,
},
["Wormhole 02"] = {
157079,
},
["Wormhole 03"] = {
157080,
},
["Assalti del Vuoto"] = {
157081,
157094,
157588,
157589,
166749,
},
["Wind Ramp G"] = {
157082,
},
["Wind Ramp H"] = {
157083,
},
["Wind Ramp I"] = {
157084,
},
["Wind Ramp J"] = {
157085,
},
["Wind Ramp K"] = {
157086,
},
["Wind Ramp N"] = {
157087,
},
["Wind Ramp O"] = {
157088,
},
["Wind Ramp P"] = {
157089,
},
["Wind Ramp Q"] = {
157090,
},
["Wind Ramp U"] = {
157092,
},
["Wind Ramp V"] = {
157093,
},
["Wormhole 04"] = {
157104,
},
["Wormhole 05"] = {
157105,
},
["Wormhole 06"] = {
157106,
},
["Wormhole 07"] = {
157107,
},
["Wormhole 08"] = {
157108,
},
["Wormhole 09"] = {
157109,
},
["Wormhole 10"] = {
157110,
},
["Wormhole 11"] = {
157111,
},
["Wormhole 12"] = {
157112,
},
["Wormhole 13"] = {
157113,
},
["Wormhole 14"] = {
157115,
},
["Wormhole 15"] = {
157116,
},
["Wormhole 16"] = {
157117,
},
["Teletrasporto Transizione Fase"] = {
157119,
157123,
},
["Savage Vengeance Accepted"] = {
157130,
},
["Salvato di Recente dalla Luce"] = {
157131,
},
["Salto sul Ponte"] = {
157137,
157198,
},
["Vertebre Spezzate"] = {
157139,
},
["Launch Fall of Shan Bu Finale Scenario"] = {
157140,
},
["Debug - Garrison - Create Townie, dog"] = {
157155,
},
["Teletrasporto: Tunnel Spaziotemporale"] = {
157157,
157186,
157187,
157189,
157190,
157192,
163833,
163834,
163835,
163836,
163837,
163838,
163839,
163840,
163841,
163842,
207123,
207130,
207131,
207132,
207136,
250796,
299083,
299084,
324031,
},
["Drill Engine A Death"] = {
157162,
},
["Drill Engine B Death"] = {
157164,
},
["Ferita ai Tendini"] = {
157165,
157167,
375430,
},
["Class Specific Res"] = {
157175,
},
["Presa del Vuoto"] = {
157176,
157204,
310246,
310247,
313280,
313291,
1233794,
1233797,
1250054,
1250055,
},
["Stasi d'Ombra"] = {
157177,
157179,
157188,
157196,
},
["Garrison - Farm - Fear Varmints"] = {
157185,
},
["Burn Them Down Accepted"] = {
157195,
},
["Dolore per una Leggenda Caduta"] = {
157201,
},
["Debug - Garrison - Suppress Advert - Dogs Chase Me"] = {
157205,
},
["Evocazione: Strappaossa"] = {
157213,
},
["Natura Competitiva"] = {
157224,
157658,
},
["Frenesia del Gufoide"] = {
157228,
231042,
},
["Guscio del Vuoto"] = {
157234,
160312,
165880,
430748,
430754,
430758,
445262,
1231932,
1237689,
1257181,
1264148,
1271770,
},
["Evocazione: Guardaselve Arepheon"] = {
157236,
},
["Thunderlord Barricade Destroyed - Middle"] = {
157237,
},
["Thunderlord Barricade Destroyed - Outer"] = {
157238,
},
["Scarica Caotica"] = {
157240,
243477,
289393,
290358,
407395,
407396,
407398,
407399,
1214959,
},
["Gemito dell'Irrequieto"] = {
157241,
},
["Riverberi"] = {
157246,
157247,
157248,
157250,
157257,
157410,
157567,
165554,
170372,
431615,
},
["Replicante"] = {
157249,
},
["Furia del Dimenticato"] = {
157251,
},
["Canzone dell'Incudine"] = {
157253,
173709,
176458,
},
["Incitato"] = {
157259,
},
["Aura Purple Short"] = {
157262,
},
["Phase Controller"] = {
157263,
},
["Anomalie Instabili"] = {
157265,
158503,
158512,
159158,
159159,
161376,
161377,
161378,
161380,
161381,
161382,
},
["Vigilant Submerge State"] = {
157266,
},
["Pietra Runica Risvegliata"] = {
157278,
158025,
},
["Consumo Preda"] = {
157285,
},
["Elementale della Tempesta"] = {
157299,
192249,
},
["Cosmetic - Evil Teleport Visual Only (Spawn)"] = {
157315,
},
["Nova Arcana"] = {
157316,
157320,
157325,
157327,
157349,
157353,
164227,
203090,
203139,
},
["Elementale della Tempesta Primordiale"] = {
157319,
},
["Benedizione di Raleen"] = {
157321,
},
["Nova Arcana: Fortificato"] = {
157323,
},
["Evocazione: Raleen"] = {
157324,
157456,
},
["Rituale di Corruzione"] = {
157326,
157419,
159439,
},
["Break the Seals - Abandon"] = {
157329,
},
["Anima Profanata"] = {
157330,
},
["Folata Ventosa"] = {
157331,
217185,
226180,
263806,
314120,
314123,
},
["Assalto Vitale"] = {
157344,
194588,
},
["Stato di Vuoto"] = {
157350,
157510,
160041,
250611,
255954,
256112,
256482,
},
["Puntura Paralizzante"] = {
157356,
295158,
362976,
},
["Nova Arcana: Replicazione"] = {
157357,
164240,
164254,
178416,
},
["Esplosione di Terrore"] = {
157360,
},
["Controlli di Velocità della Capriola"] = {
157361,
},
["Scia Ardente"] = {
157364,
157420,
167270,
170778,
170779,
170780,
176343,
176344,
176347,
181772,
},
["Ira del Vuoto"] = {
157368,
317019,
1226976,
1226990,
1227018,
1227730,
1227783,
1231581,
1232154,
1232435,
1232436,
1232450,
1232519,
1232838,
1232885,
1237127,
1237129,
1237255,
1244976,
1244979,
1266991,
1266992,
1283772,
},
["Kuu'rat"] = {
157385,
},
["Segnale dell'Esploratore"] = {
157386,
158374,
},
["Segnale del Cacciatore"] = {
157387,
158375,
},
["Segnale dell'Uccisore"] = {
157388,
158377,
},
["Segnale del Gran Condottiero"] = {
157390,
158378,
},
["Camminatore dell'Ombra"] = {
157405,
},
["Vuoto Crepitante"] = {
157406,
161632,
},
["Launch NPC Pet Battle"] = {
157417,
},
["Testa di Ombravenefica"] = {
157418,
},
["Ping Back"] = {
157423,
219103,
},
["Magma Crawler Squish"] = {
157429,
},
["Stomp Magma Crawler"] = {
157430,
},
["Colpi Critici"] = {
157442,
157443,
157444,
157445,
157447,
221351,
},
["Profanato"] = {
157448,
},
["Cosmetic Phase 3132"] = {
157463,
},
["Dardi Arcani"] = {
157505,
157506,
157507,
157508,
169614,
169615,
271694,
},
["Terretetre dei Magliorosso"] = {
157509,
157511,
},
["Scheggia di Roccianera"] = {
157516,
},
["Pepita di Puroferro"] = {
157517,
},
["Lancio Sacro"] = {
157518,
},
["Garrison Test Creature Spell 2"] = {
157519,
},
["Garrison Test Creature Spell 3"] = {
157520,
},
["Garrison Test Creature Spell 4"] = {
157521,
},
["Garrison Test Creature Spell 5"] = {
157522,
},
["Garrison Test Creature Spell 6"] = {
157523,
},
["Kill Credit / Aura"] = {
157524,
164814,
},
["Totem dello Scudo del Vuoto"] = {
157526,
},
["Contusione della Palude"] = {
157528,
},
["Tracking Quest: Blook"] = {
157539,
},
["Cancel Aura - Demon Creator"] = {
157540,
},
["Cosmetic Phase - Blook"] = {
157541,
},
["Segnale del Divinatore"] = {
157543,
},
["Debug - Garrison - Push Advert - Conga"] = {
157544,
},
["Dominio della Terra"] = {
157548,
157551,
374917,
396067,
396068,
396085,
396098,
},
["Evocazione: Sparachiodi"] = {
157550,
172926,
296876,
297516,
299856,
},
["Calore della Terra"] = {
157552,
},
["Evocazione: Girocottero di Schiaffo"] = {
157566,
},
["Test multistrike Buff"] = {
157574,
},
["Test crit Buff"] = {
157575,
},
["Test haste Buff"] = {
157577,
},
["Test mastery Buff"] = {
157579,
},
["Test Versatility Buff"] = {
157580,
167104,
},
["Test armor Buff"] = {
157587,
},
["NLC Script Test"] = {
157591,
},
["Colpo Ondulante"] = {
157592,
157659,
161049,
161437,
173812,
173813,
173825,
},
["Bug 383622 - No Apply Aura Root"] = {
157596,
},
["Bug 383622 - Bug? What bug?"] = {
157597,
},
["Drill Clutch A Open"] = {
157600,
},
["Drill Clutch B Close"] = {
157602,
},
["Evocazione: Tuulani e Mehlar"] = {
157626,
},
["Raggi del Vuoto"] = {
157628,
157638,
157639,
157647,
166232,
},
["Ping Void Claw"] = {
157635,
},
["Pirotecnica"] = {
157642,
157644,
228086,
228161,
420863,
},
["Squartamento della Realtà"] = {
157649,
157650,
157655,
},
["The Search for...: Slaves - On Gossip"] = {
157690,
},
["Informazioni sullo Schiavo"] = {
157691,
157692,
157693,
157694,
157706,
},
["General Trigger 99"] = {
157710,
219474,
234662,
255576,
275120,
},
["Debug - Garrison - Impose Need, Conga"] = {
157720,
},
["Cappello di Frutta Ipnotizzante"] = {
157737,
},
["In Armi"] = {
157739,
173331,
},
["Evocazione: Tuulani e Namuun"] = {
157746,
},
["Apparizione"] = {
157767,
158131,
158342,
167191,
167195,
181018,
181045,
181046,
181048,
189057,
193737,
207969,
208247,
210755,
210756,
211008,
213457,
216178,
216686,
216713,
227298,
236170,
236172,
236193,
236215,
240045,
241342,
245325,
245625,
246182,
246183,
246951,
246959,
246960,
247934,
250086,
255685,
259018,
259020,
259468,
259469,
259470,
259472,
261373,
261374,
263911,
264597,
265272,
265296,
265338,
265769,
266020,
266315,
266971,
267047,
267584,
267790,
268641,
268737,
271772,
271966,
278885,
279780,
279784,
284396,
288500,
289567,
291603,
292146,
303204,
319793,
319801,
320055,
320107,
320296,
320303,
320470,
320479,
320760,
320765,
320795,
323991,
324753,
324847,
325000,
325048,
325306,
325307,
326924,
326950,
326961,
327019,
327042,
327799,
327837,
327838,
327840,
327843,
327846,
327853,
327854,
327855,
327858,
327869,
327874,
327906,
327916,
328066,
328083,
328088,
328102,
328113,
328114,
328116,
328138,
328144,
328147,
328151,
328153,
328156,
328159,
328240,
328244,
328245,
328252,
328340,
328794,
329024,
329039,
329833,
329847,
330126,
330281,
330283,
330291,
330293,
330306,
330321,
330322,
330328,
330441,
330442,
330533,
330534,
330536,
330539,
330876,
331111,
331281,
331298,
331308,
331556,
331560,
331564,
331602,
331996,
332297,
332465,
333039,
333048,
333052,
333055,
333566,
333569,
333572,
333591,
333594,
333596,
334105,
334841,
336032,
336072,
336173,
336174,
336175,
337226,
338326,
339337,
339611,
340614,
342642,
349790,
350519,
350807,
351191,
351592,
352375,
352395,
352931,
355280,
355289,
355791,
357325,
358279,
358745,
358746,
359118,
359147,
362478,
362485,
363792,
367390,
376648,
376717,
388571,
406252,
406253,
406269,
420196,
430140,
432105,
432484,
434614,
434731,
434858,
434867,
435002,
447109,
450171,
458024,
471283,
473382,
1219465,
1225048,
1225049,
1225052,
1225053,
1231121,
1234346,
1237370,
1237821,
1237982,
1238820,
1238823,
1253944,
1257108,
1272745,
1282597,
1282926,
1283765,
1283768,
1292394,
1294259,
1302034,
1302070,
1302806,
1302866,
1303329,
1303508,
1303510,
1303514,
1303515,
1303516,
1303517,
1303518,
1303522,
1303525,
1304622,
1304686,
1304692,
1304730,
1304732,
1306003,
1307027,
1308124,
1308382,
1308612,
1310144,
1311166,
1311567,
1311652,
1311708,
1311784,
1311960,
1312231,
1312246,
1312352,
1312473,
1312480,
1312739,
1312744,
1312751,
1312847,
1315086,
1315735,
1316325,
1316603,
1316605,
1316607,
1316608,
1317672,
1317691,
1317698,
1317700,
1317706,
1317710,
1318223,
1318224,
1318828,
1318925,
1319338,
1319471,
1319494,
1319495,
1319496,
1319574,
1319599,
1319696,
1319698,
1319699,
1319795,
1319798,
1319799,
1319800,
1319801,
1319802,
1319808,
1320893,
1320985,
1320986,
1320987,
1321109,
1321110,
1321111,
1321533,
1321534,
1321536,
1321537,
1321538,
1321539,
1323712,
1323713,
1323714,
1323715,
1323716,
1323717,
1323718,
1323719,
1323720,
1323721,
1323722,
1323723,
1323724,
1323725,
1323905,
1323906,
1331350,
1331352,
},
["Debug - Garrison - Restore Needs"] = {
157806,
},
["Attivazione Runa della Dislocazione"] = {
157819,
},
["Replication Power Up Visual"] = {
157820,
},
["Evocazione: Schianto"] = {
157827,
},
["Tigrantide Anfibia"] = {
157829,
},
["Wanted: Gutsmash the Destroyer"] = {
157833,
157835,
},
["Wanted: Grondo's Bounty"] = {
157834,
157836,
},
["Richiamo Esploratore Cacciagronn"] = {
157847,
},
["Richiamo Esploratore Ricognitore"] = {
157848,
},
["Void State (50% Alpha)"] = {
157849,
},
["Debug - Garrison - Report ClockHour worldstate test"] = {
157850,
},
["Piano di Bombardamento: Alfa"] = {
157854,
157856,
},
["Vuoto Scatenato"] = {
157855,
171901,
307453,
307491,
307492,
428532,
428538,
},
["Guarigione di Ango'rosh"] = {
157864,
157865,
},
["Evocazione: Scheggia del Vuoto"] = {
157866,
157868,
},
["Owynn Stand"] = {
157869,
},
["Burned Cancel"] = {
157871,
},
["Debug - Garrison - Create Object, Seat - Inn"] = {
157873,
},
["Oltre il Velo"] = {
157874,
159396,
178509,
354841,
},
["Fly - !INTERNAL!"] = {
157875,
},
["Rinomina Demone Guardiano"] = {
157877,
},
["Mod Aura Vision - Quest Zone-Specific 1"] = {
157881,
163469,
172458,
209198,
250328,
250332,
},
["Adam Test Missile"] = {
157883,
},
["Consumo Boccale dell'Orda di Ferro"] = {
157885,
},
["Piano di Bombardamento: Omega"] = {
157886,
},
["Vilcatena al Collo"] = {
157887,
},
["Evocazione: Attacco del Ratto"] = {
157888,
},
["Sommerso dalla Neve"] = {
157889,
},
["Vilcatena alla Mano Destra"] = {
157890,
},
["Vilcatena alla Mano Sinistra"] = {
157891,
},
["Vilcatena al Piede Destro"] = {
157892,
},
["Vilcatena al Piede Sinistro"] = {
157893,
},
["Rinomina Guardia Maligna"] = {
157894,
},
["Rinomina Infernale"] = {
157895,
},
["Rinomina Abission"] = {
157896,
},
["Ali di Rexxar"] = {
157911,
},
["Seguace: Cacciatore dell'Ombra Rala"] = {
157914,
},
["Contusione a Salto"] = {
157922,
157923,
157925,
157926,
161906,
},
["Summon Owynn Graddock (Seeking The Truth)"] = {
157930,
},
["Fendicarne Corrotto"] = {
157932,
185977,
228068,
231304,
232162,
},
["Esca per Ratti"] = {
157933,
},
["Owynn"] = {
157935,
},
["Cosmetic - Smoke / Spark"] = {
157937,
},
["Ascia Boomerang"] = {
157949,
429411,
429413,
},
["Centracuori Inzuppato di Sangue"] = {
157950,
158008,
158009,
158010,
},
["Disposizione Aggressiva"] = {
157951,
},
["Addio, Ogron"] = {
157954,
},
["Evocazione: Thisalee"] = {
157955,
170311,
238701,
239120,
239203,
},
["Evocazione: Aren"] = {
157956,
171509,
},
["Maker's Mark: Credit Check"] = {
157958,
},
["Kill Credit 001"] = {
157963,
},
["Potenza di Replicazione"] = {
157964,
166389,
},
["Cosmetic - Druid Morph Impact"] = {
157966,
},
["Calore Incandescente"] = {
157973,
308094,
326332,
451898,
},
["Stand and Eat Meat"] = {
157989,
},
["Stand and Eat Bone"] = {
157990,
},
["Scavo del Goren"] = {
157991,
},
["Consumo di Rocce del Goren"] = {
157992,
},
["Earthquake Impact With Sound (Players Only)"] = {
157994,
},
["Debug - Garrison - Push Advert - NPC Banter (Self)"] = {
157996,
},
["Mola delle Anime"] = {
157999,
163157,
176585,
176601,
176602,
},
["Raggio della Morte della Mola delle Anime"] = {
158000,
},
["Evocazione: Rylak Giovane"] = {
158003,
},
["Centipede Snow Burrow"] = {
158004,
159282,
},
["Piazzamento Mina Ferroscuro"] = {
158005,
},
["Potenza di Dislocazione"] = {
158013,
},
["Carica Rampante"] = {
158014,
158020,
302972,
314852,
330394,
},
["Disposizione Feroce"] = {
158016,
},
["Disposizione Selvaggia"] = {
158017,
},
["Marked for Death Clear"] = {
158021,
},
["Percossa"] = {
158024,
310330,
387341,
387344,
},
["Ruggito Debilitante"] = {
158026,
158057,
357233,
1271101,
},
["Esca per Pescecauti Sdentati"] = {
158031,
},
["Rilevamento Temperatura"] = {
158033,
},
["Esca per Eleotridi Grassi"] = {
158034,
},
["Esca per Storioni di Lago Ciechi"] = {
158035,
},
["Esca per Ammoniti del Fuoco"] = {
158036,
},
["Esca per Scorpioni di Mare"] = {
158037,
},
["Esca per Anguille Abissali delle Profondità"] = {
158038,
},
["Esca per Frustaliane Nere"] = {
158039,
},
["Stone Cosmetic"] = {
158041,
167302,
167537,
168337,
},
["Raccolta Cuore di Pietra"] = {
158042,
},
["Orcs Pulled into the Ground"] = {
158043,
},
["Sollevamento Polvere"] = {
158045,
158046,
181353,
308966,
330405,
},
["Dissoluzione Totale"] = {
158047,
160208,
},
["Garrison - Banter with Target"] = {
158048,
},
["Dono del Talbuk"] = {
158050,
158056,
158058,
158059,
},
["Frantumazione Devastante Massiccia"] = {
158054,
176447,
},
["Teletrasporto: Auchindoun"] = {
158055,
164001,
169764,
172653,
172654,
172706,
},
["Sacrificio Volontario"] = {
158060,
260626,
1250957,
},
["Acque Benedette della Purezza"] = {
158061,
},
["Summon Rylak Taxi/Scene"] = {
158062,
},
["Evocazione: Guardiano di Sparachiodi"] = {
158064,
},
["Maintain Summon: Gazlowe Guardian"] = {
158065,
},
["Evocazione: Trasporto Rylak"] = {
158077,
},
["Sangue Cristallizzato"] = {
158080,
},
["_JKL GlobalScriptFunctionsTest"] = {
158081,
},
["Temprato dalla Battaglia"] = {
158082,
306272,
},
["Scatto Perforante"] = {
158085,
165328,
165731,
165732,
165733,
166982,
323752,
336029,
387965,
421400,
},
["Chakram Turbinante"] = {
158086,
158088,
},
["Corpse Phase"] = {
158092,
},
["Urlo Interrompente"] = {
158093,
158102,
162232,
162256,
162259,
183455,
302398,
304646,
321240,
458397,
1315273,
},
["Summon Owynn Graddock (The Shadow Gate)"] = {
158096,
},
["Chakram Elettrificato"] = {
158099,
158100,
158105,
158107,
},
["Nube Elettrificata"] = {
158103,
158115,
158116,
},
["Catene di Spezzavile"] = {
158109,
158121,
158122,
158123,
159000,
},
["Espulsione dal Razzo"] = {
158113,
283038,
1217190,
},
["Chakram Vincolato"] = {
158114,
158117,
158118,
},
["Turbinio Squarciante"] = {
158128,
},
["Runa del Geyser di Pietra"] = {
158130,
158132,
158135,
158137,
158138,
158169,
158170,
158173,
161886,
161892,
161909,
162382,
170469,
},
["Chakram"] = {
158142,
158143,
166998,
259391,
259396,
259398,
260420,
267605,
267617,
267666,
375891,
375892,
375893,
375894,
},
["Chain - Infant Rylak"] = {
158145,
},
["Iron Horde Engine Control Spanner"] = {
158147,
},
["Ventaglio del Chakram"] = {
158149,
},
["Incornata a Spazzata"] = {
158150,
162672,
329563,
},
["Kill Credit - Shadowmoon Valley 6.0 - Darktide Roost - Free Rylak (JP3)"] = {
158152,
},
["Caleidoscopio"] = {
158160,
158161,
158163,
158167,
158178,
158179,
158180,
158181,
158182,
160038,
},
["Gazlowe Throws Fuel to Thaelin"] = {
158164,
},
["Timpani Sfondati"] = {
158166,
},
["Debug - Garrison - Suppress Advert - Banter (self)"] = {
158174,
},
["Ride Beastbreaker"] = {
158184,
},
["Rilascio Rifornimenti"] = {
158191,
287475,
287477,
287483,
387873,
},
["Erba Luminosa"] = {
158192,
209826,
283307,
},
["Contusione Brutale"] = {
158193,
174478,
200424,
200425,
251246,
369811,
},
["Trasporto Cassa di Rifornimenti"] = {
158196,
},
["Richiamo Mamma"] = {
158197,
184038,
194861,
255209,
257554,
},
["Rituale Completato"] = {
158202,
173002,
},
["Disposizione Vendicativa"] = {
158203,
},
["Rifornimenti dei Lupi Bianchi"] = {
158211,
},
["Metamorfosi Vincolafiamme"] = {
158214,
},
["Richiamo della Montagna"] = {
158215,
158217,
},
["Send Event to Drek'Thar"] = {
158222,
},
["Of Wolves and Warriors"] = {
158228,
},
["Of Wolves and Warriors - Clean Up"] = {
158229,
},
["Bombe a Grappolo"] = {
158240,
158243,
158266,
213974,
},
["Lancio Bomba a Grappolo"] = {
158244,
158265,
166077,
166078,
172572,
},
["Sangue Caldo"] = {
158246,
158247,
213049,
227683,
227684,
227685,
227686,
227687,
239304,
239305,
299992,
},
["Garrison - Guard - Hold Ready Pose"] = {
158248,
},
["Scene: Rocket Chicken Carries Cog"] = {
158249,
},
["Debug - Garrison - Face Your Opposite Direction, object Target"] = {
158250,
},
["Controllo Equipaggiamento"] = {
158251,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Sovraccarico Cristallo"] = {
158255,
158262,
220006,
},
["Play Scene: End"] = {
158257,
},
["Equipaggia Armatura"] = {
158258,
},
["Mascottstein"] = {
158261,
},
["Codardo"] = {
158263,
194958,
},
["Soffio di Predastelle"] = {
158267,
158268,
},
["Ride Spell"] = {
158269,
},
["Camera Shake 1"] = {
158270,
},
["Bomba a Grappolo"] = {
158271,
158272,
158273,
160529,
163617,
166079,
166080,
177546,
244439,
244464,
246144,
},
["Camera Shake 2"] = {
158274,
},
["Camera Shake 3"] = {
158275,
},
["Consumo Elementale"] = {
158276,
158288,
},
["Purificazione Anima"] = {
158278,
196166,
196257,
323436,
},
["Ambient Camera Shakes"] = {
158279,
},
["RP Theater - Prop - House"] = {
158281,
},
["Anima Purificata"] = {
158282,
158520,
258121,
},
["Scene: Rocket Chicken Carries Carbonfrost Flamecore"] = {
158283,
},
["RP Theater - Prop - Tree"] = {
158284,
},
["Scene: Rocket Chicken Carries Condensed Geyser Gas"] = {
158289,
},
["test area trigger"] = {
158294,
},
["test area trigger effect"] = {
158295,
},
["test area trigger2"] = {
158296,
},
["Detonazione Intimidatoria"] = {
158302,
},
["Reverse Cast Ride Beastbreaker"] = {
158303,
},
["Rabbia Protettiva"] = {
158304,
214464,
242303,
},
["RP Theater - Chimney Smoke"] = {
158306,
},
["Ping Nearby Elekk"] = {
158308,
},
["RP Theater - Prop - Bush"] = {
158310,
},
["Ossessione Suicida"] = {
158311,
158422,
158427,
158451,
},
["RP Theater - Prop - Balcony"] = {
158312,
},
["rp theater - Make Prop Driver Emote - Talk"] = {
158313,
},
["rp theater - Make Prop Driver Emote - Exclaim"] = {
158314,
},
["Caccia Oscura"] = {
158315,
201517,
201564,
201595,
},
["Item - Dummy - 6.0 Ilvl Example Aura"] = {
158316,
},
["Scene: Mole Machine Ride"] = {
158317,
},
["test area trigger3"] = {
158318,
},
["Caccia Oscura: Esecuzione"] = {
158321,
},
["Resa dei Conti Gelida"] = {
158324,
},
["Evocazione: Owynn Graddock"] = {
158325,
158925,
},
["Apparizione Attaccanti"] = {
158326,
158327,
158672,
158673,
180521,
180522,
},
["Evocazione: Orlana Ciglioduro"] = {
158328,
158926,
},
["Legna Raccolta"] = {
158329,
},
["Granata Disorientante"] = {
158330,
158470,
158471,
},
["Detonazione Esplosiva"] = {
158335,
159293,
159295,
173228,
175635,
181306,
181324,
219463,
219852,
220013,
249447,
256101,
256105,
256128,
396078,
},
["Proiettili a Spruzzo"] = {
158339,
},
["Anima Frenetica"] = {
158344,
},
["Scudi Abbassati"] = {
158345,
},
["Summon Wave Event 001"] = {
158346,
},
["Lumberjack Test Phase Terrain Aura"] = {
158347,
},
["Wave Event Interaction Aura"] = {
158348,
},
["Corna Spinose"] = {
158349,
},
["Muschio Strisciante"] = {
158351,
159169,
163347,
163590,
164125,
164637,
165494,
165495,
173229,
173272,
173274,
},
["Item - Dummy - 6.0 Ilvl Example Aura [Wordy]"] = {
158352,
},
["Esplosivo di Ferro"] = {
158353,
163496,
163497,
170514,
},
["Summon Wave Event - Rylak Rider Boss"] = {
158354,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Drop Horn"] = {
158361,
},
["Equipaggia Lanciatore di Lava"] = {
158363,
},
["Evocazione: Presenza"] = {
158368,
198276,
198278,
198279,
1245796,
1270080,
},
["Nuvola di Gas"] = {
158369,
238443,
238445,
241804,
},
["Corno da Caccia degli Spaccatuono"] = {
158370,
},
["Dissoluzione Temporale"] = {
158379,
404141,
405478,
405696,
},
["Pulsing Battery Despawn"] = {
158383,
158384,
},
["Vincolo di Ferro"] = {
158388,
158393,
},
["Iron Binding Summon"] = {
158389,
158391,
},
["Iron Binding Instakill"] = {
158390,
},
["Iron Binding Visual"] = {
158394,
158399,
158400,
},
["Teletrasporto: Porta dell'Ombra"] = {
158396,
},
["Garrison - Guard - Hold Ready Pose - Bow"] = {
158401,
},
["Porta dell'Ombra Chiusa"] = {
158403,
},
["Client Scene Teleport"] = {
158406,
178093,
},
["Summon Rylak Wave 001"] = {
158426,
},
["Sparizione Nuvola di Gas"] = {
158428,
},
["Sparizione Spirito Risorto"] = {
158430,
},
["Lampo Accecante"] = {
158431,
167954,
324205,
364905,
},
["Radiazioni Solari"] = {
158433,
167708,
167710,
222399,
222402,
222405,
},
["Zona Solare"] = {
158438,
158439,
158440,
158441,
160281,
160935,
163330,
},
["Esplosione Cristallina"] = {
158443,
158444,
172077,
172108,
172109,
243689,
243690,
339693,
432364,
},
["Attack Unit"] = {
158446,
},
["Ultimo del Gregge"] = {
158456,
},
["Disperazione Soverchiante"] = {
158458,
158460,
343916,
},
["Void Horror Cosmetic"] = {
158462,
},
["Evocazione: Rylak Spaccatuono"] = {
158463,
},
["Summon Rylak Wave 002"] = {
158466,
},
["Summon Rylak Wave 003"] = {
158469,
},
["Cecità Temporanea"] = {
158472,
},
["Actor Dialogue"] = {
158473,
162803,
169873,
},
["Cappello da Safari Selvaggio"] = {
158474,
},
["Tracking Aura"] = {
158475,
159130,
161421,
331513,
353283,
},
["Tracking Aura Remove"] = {
158479,
161424,
},
["Tempesta di Vento Localizzata"] = {
158480,
158481,
158492,
174770,
},
["Orlana Event Complete"] = {
158482,
181993,
},
["Scagnozzo della Festa"] = {
158483,
},
["Patata che Scotta dei Goblin"] = {
158484,
158494,
},
["Vortice Turbinoso"] = {
158485,
158488,
160435,
160436,
},
["Cappello da Safari"] = {
158486,
},
["Festa!"] = {
158487,
401050,
},
["Ritorno di Fiamma della Patata che Scotta"] = {
158489,
158510,
},
["Gara di Body-Building dei Goblin"] = {
158490,
},
["Bodybuilder dei Goblin"] = {
158491,
},
["Schiacciamento Vincolante"] = {
158493,
158499,
158813,
},
["Contusione Saltellante"] = {
158502,
158811,
158812,
278703,
278705,
1257840,
1257841,
},
["Esplosione Nera"] = {
158505,
158585,
158588,
158593,
},
["Pozione della Libellula"] = {
158511,
},
["Play Client-Side Scene: Flight to Wor'gol"] = {
158513,
},
["Spirit Fade"] = {
158514,
},
["Pallone da Spiaggia di Cuoio"] = {
158515,
},
["Rituale dell'Ombra"] = {
158516,
158517,
158518,
158522,
158524,
269067,
269076,
269078,
269079,
269081,
},
["Taglio Doppio"] = {
158521,
164218,
167198,
},
["Taglio d'Albero Verticale"] = {
158523,
},
["Sorpresa dell'Orso Polare"] = {
158525,
158526,
158527,
158529,
158604,
},
["Annientamento Tossico"] = {
158528,
158531,
158532,
},
["Trasformazione in Libellula"] = {
158533,
158545,
},
["Fissione Fetida"] = {
158534,
},
["The Totems that Bind - Gossip"] = {
158536,
},
["The Totems that Bind - Accept"] = {
158538,
},
["Controllore Mentale"] = {
158539,
158581,
},
["Morso Polare"] = {
158541,
},
["Garrison - Attack - Leadership (Reinforcements) Bar - Horde"] = {
158543,
},
["Ping Dranei"] = {
158544,
},
["Onda d'Urto Devastante"] = {
158547,
},
["Mani Ustionate"] = {
158548,
256705,
},
["Imprigionato nell'Ombra"] = {
158550,
},
["Scene: Rocket Chicken Ride Out"] = {
158554,
},
["Pallone da Spiaggia di Cuoio ver. 2"] = {
158555,
},
["Pallone da Spiaggia di Cuoio ver. 3"] = {
158562,
},
["Garrison Lumberjack Test - Carrying Lumber"] = {
158568,
},
["Cosmetic: Arcane Siphon"] = {
158569,
},
["Garrison - Attack - Enemies Killed - Remove Power Bar"] = {
158577,
},
["Vincola Elementale del Magma"] = {
158586,
},
["Luce Radiosa"] = {
158589,
158611,
158612,
167167,
168967,
168968,
185003,
185013,
278365,
449026,
449027,
449042,
449073,
449215,
449498,
449528,
449570,
449684,
449686,
449720,
449722,
451096,
453862,
453864,
465366,
471458,
1246136,
1246137,
1246138,
1263762,
1267096,
1267097,
1267110,
},
["Dardo Fulminante Arcano"] = {
158592,
},
["Dominator Blast Timing Aura"] = {
158598,
},
["Piazzamento Torretta"] = {
158599,
159585,
203046,
203183,
203184,
203185,
203187,
203188,
},
["Esplosione del Dominio"] = {
158601,
158602,
},
["Scossa Elettrica"] = {
158606,
171176,
},
["Test - Larry's Prod"] = {
158613,
},
["Catena con Rampino"] = {
158615,
158616,
158618,
},
["Legame"] = {
158619,
211982,
211983,
374638,
374655,
388523,
389080,
1262442,
},
["Fine Intermezzo"] = {
158622,
},
["Void Horror Cosmetic Summon"] = {
158627,
},
["Test Garrison - Strike (Pierce Anim)"] = {
158629,
},
["Timber! [DNT]"] = {
158630,
},
["All is Revealed: Replay Scene"] = {
158633,
},
["Globi del Caos"] = {
158639,
160447,
178415,
1263940,
1263943,
1263950,
1263953,
1263958,
1264232,
},
["Dominator Turret Death Visual"] = {
158640,
},
["Sole Giallo"] = {
158642,
},
["Scene: Mole Machine Ride Out"] = {
158645,
},
["Ride Loading Chain"] = {
158646,
},
["Dissipazione Arcana"] = {
158647,
1236627,
},
["Globo del Caos"] = {
158648,
184972,
184974,
185001,
185024,
185028,
195050,
195052,
},
["Liberazione Fiamme"] = {
158653,
},
["Vincola Elementale"] = {
158654,
},
["Gonfiore Acido"] = {
158655,
},
["Non Pronto"] = {
158656,
},
["Arma Scagliata"] = {
158661,
},
["Debug - Garrison - Test Push Advert"] = {
158663,
},
["Lancia del Gran Condottiero"] = {
158667,
},
["Void Slave Cosmetic"] = {
158668,
},
["Evocazione: Guardiano del Ratto"] = {
158670,
158674,
},
["Stella Marina Parassitica"] = {
158671,
},
["Multiple Spells - Rat Guardians"] = {
158675,
},
["Preludio"] = {
158676,
},
["Garrison - Attack - Stage 2 - Enemies Killed (Send Event)"] = {
158677,
},
["Add Enemy Killed"] = {
158678,
},
["Reset"] = {
158679,
237747,
},
["Debug - Garrison - Attack Event - Spellbar"] = {
158680,
},
["Ondate di Fiamme"] = {
158685,
158697,
158700,
159104,
159460,
},
["Evocazione: Lupo Guardiano"] = {
158687,
},
["Multiple Spells - Wolf Guardians"] = {
158688,
},
["Feromoni di Pesce"] = {
158693,
},
["Entità Collassante"] = {
158703,
158705,
},
["Zona d'Ombra"] = {
158704,
158711,
158848,
158852,
183161,
183162,
183762,
190818,
},
["Terra Protettiva"] = {
158706,
158707,
},
["Evocazione: Spirito 001"] = {
158715,
},
["Incantamento di Draenor"] = {
158717,
161788,
264469,
264470,
},
["Evocazione: Statuette d'Ombra"] = {
158719,
158854,
},
["Throw Torch (grenade)"] = {
158720,
},
["End Ship Phase"] = {
158724,
},
["Imbarcato"] = {
158726,
246946,
246948,
247247,
},
["Evocazione: Statuetta d'Ombra"] = {
158728,
158853,
},
["Distruzione della Corazzata"] = {
158730,
178845,
178853,
},
["Blood Corruption Aura"] = {
158731,
},
["Disturbo Temporale Vicino"] = {
158736,
},
["Forgiatura di Draenor"] = {
158738,
169923,
263009,
264444,
264445,
},
["Ingegneria di Draenor"] = {
158740,
161787,
264487,
264488,
},
["Primo Soccorso di Draenor"] = {
158742,
160329,
},
["Pesca di Draenor"] = {
158744,
271664,
271665,
},
["Erbalismo di Draenor"] = {
158746,
265830,
},
["Runografia di Draenor"] = {
158749,
161789,
264504,
264505,
},
["Oreficeria di Draenor"] = {
158751,
169926,
264544,
264545,
},
["Conciatura di Draenor"] = {
158753,
169925,
264588,
264589,
},
["Estrazione di Draenor"] = {
158755,
265848,
},
["Scuoiatura di Draenor"] = {
158757,
265866,
},
["Sartoria di Draenor"] = {
158759,
169924,
264626,
264627,
},
["Archeologia di Draenor"] = {
158763,
},
["Cucina di Draenor"] = {
158766,
160360,
264642,
264643,
},
["Frozen Treasure Initiate"] = {
158767,
},
["Velen Cancels Grip of Death"] = {
158787,
},
["Seguace: Immagine dell'Arcimago Vargoth"] = {
158791,
},
["Dono di Gul'dan"] = {
158799,
},
["Pelle Velenosa"] = {
158806,
158808,
224481,
1295095,
1295096,
},
["Dardo del Fantasma"] = {
158809,
177287,
},
["Wolf Shled: Rope to Left Side"] = {
158814,
},
["Wolf Shled: Rope to Right Side"] = {
158815,
},
["Evocazione: Spirito 000"] = {
158817,
},
["Evocazione: Qiana"] = {
158818,
},
["Ice Fury Death Visual"] = {
158820,
},
["Ice Block Shatters Visual"] = {
158822,
},
["Pietra del Ritorno alla Guarnigione"] = {
158825,
171253,
171258,
171259,
171324,
171325,
171326,
},
["Ice Block Start Visual"] = {
158826,
},
["Ping Ner'zhul"] = {
158829,
},
["Oscurità Interiore"] = {
158830,
158844,
158845,
158846,
401344,
},
["Wizard Ping Velen"] = {
158832,
},
["Wizard Ping Ner'zhul"] = {
158833,
},
["Evocazione: Bersaglio Duello Maghi"] = {
158835,
},
["Warm Up Frostfire Finale Scenario"] = {
158837,
},
["Catene Sacre"] = {
158838,
422244,
1233178,
1233269,
},
["Temporale"] = {
158839,
161112,
374145,
374146,
374147,
409386,
429196,
1229074,
},
["Raggio di Ner'zhul"] = {
158840,
},
["Raggio di Velen"] = {
158841,
},
["Shamanstone Visual Effect"] = {
158842,
},
["Garrison Event"] = {
158843,
},
["Mod Aura Vision - Quest Zone-Specific 2"] = {
158847,
159198,
211295,
364316,
},
["Owynn Visual/Pause Aura"] = {
158858,
},
["Diretto al Fronte"] = {
158869,
158870,
},
["Utility Belt Visual Male"] = {
158875,
},
["Soffio del Colpo Critico"] = {
158877,
158880,
158892,
158907,
},
["Soffio della Celerità"] = {
158878,
158893,
158895,
158908,
},
["Soffio della Maestria"] = {
158879,
158894,
158909,
158910,
},
["Soffio della Versatilità"] = {
158881,
158896,
158911,
},
["Dono del Colpo Critico"] = {
158884,
158887,
158899,
158914,
},
["Dono della Celerità"] = {
158885,
158900,
158902,
158915,
1266966,
},
["Dono della Maestria"] = {
158886,
158901,
158916,
158917,
1266967,
},
["Distruzione Griglia"] = {
158888,
},
["Dono della Versatilità"] = {
158889,
158903,
158918,
1266969,
},
["Evocazione: Nisha"] = {
158921,
258266,
309503,
},
["Force Demon Creator to Ride Haratha"] = {
158922,
},
["Evocazione: Manduil"] = {
158930,
},
["Evocazione: Elandra"] = {
158932,
},
["Evocazione: Cristallo"] = {
158933,
165618,
},
["Giustapposizione Temporale"] = {
158935,
176849,
},
["Evocazione: Kaelynara"] = {
158937,
},
["Veleno di Assaltamorte"] = {
158939,
158940,
176072,
243120,
243121,
},
["Orlana Casting Visual"] = {
158941,
},
["Borgal's Totem Active Visual"] = {
158944,
},
["Award Achievement"] = {
158945,
},
["Nessun Beneficio!"] = {
158946,
},
["Entropia"] = {
158947,
165103,
165116,
296895,
296898,
296902,
296903,
296904,
296905,
312934,
314345,
314349,
423393,
457456,
457465,
1261684,
},
["Sfida al Colosso"] = {
158948,
},
["Garrison - Event - Attack - Torch - Building Burning"] = {
158949,
},
["Lacrima Abissale"] = {
158952,
158978,
},
["Respiro degli Antichi"] = {
158956,
159053,
},
["Coda per \"Pietraverde\""] = {
158957,
},
["Coda per \"Unga Ingu\""] = {
158958,
},
["Coda per \"Cripta degli Imperatori Dimenticati\""] = {
158959,
},
["Coda per \"Arena dell'Annientamento\""] = {
158960,
},
["Coda per \"Tempesta Alcolica\""] = {
158961,
},
["Coda per \"Assalto a Zan'vess\""] = {
158962,
442479,
442480,
},
["Coda per \"Festival di Birraluna\""] = {
158963,
},
["Coda per \"Caduta di Theramore\""] = {
158964,
442469,
442471,
},
["Coda per \"Lame nel Buio\""] = {
158965,
442470,
442472,
},
["Coda per \"Battaglia in Mare Aperto\""] = {
158966,
442475,
442476,
},
["Coda per \"Approdo del Leone\""] = {
158967,
},
["Coda per \"Presidio del Dominio\""] = {
158968,
},
["Coda per \"Armarsi di Pazienza\""] = {
158969,
442473,
442474,
},
["Coda per \"Neve Insanguinata\""] = {
158970,
},
["Coda per \"Cuore Oscuro di Pandaria\""] = {
158971,
},
["Coda per \"Segreti di Fiamma Furente\""] = {
158972,
},
["Evocazione: Rylakinatori Foscamarea-3000 Senza Pilota"] = {
158975,
158996,
},
["Hover Ogre Mage w. Staff"] = {
158976,
},
["Scarica della Vilombra"] = {
158977,
183598,
183634,
183795,
183817,
189430,
219143,
219145,
229060,
},
["Box Art Pose"] = {
158979,
},
["Evocazione: Borgal Manflagello"] = {
158980,
},
["To Capture Gul'dan: Portal to Throm'var"] = {
158981,
},
["Morso Corrosivo"] = {
158982,
183275,
205113,
205114,
432549,
},
["Dark Portal: Run In"] = {
158983,
},
["Dark Portal: Run Through"] = {
158984,
},
["Dark Portal: Run Away"] = {
158985,
},
["[DND] Warlord Zaela Dread Eye Visual"] = {
158990,
},
["To Capture Gul'dan: Quest Complete - Play Scene"] = {
158991,
},
["Respinta della Colonna di Fuoco"] = {
158994,
},
["Gul'dan's Dome Visual"] = {
158995,
164512,
},
["Carica Rotolante"] = {
158997,
158998,
167508,
167510,
328859,
328860,
},
["Kill Credit 002"] = {
159003,
},
["Scatto Berzerker"] = {
159009,
},
["Kaleidescope B"] = {
159010,
159011,
159012,
159013,
159014,
},
["Debug - Garrison - Push Need - 1-Shot, Gather Water"] = {
159020,
},
["Rito della Servitù"] = {
159021,
},
["Scudo della Negazione"] = {
159026,
},
["Fendente dell'Ira"] = {
159035,
},
["Cast Multiple Spells"] = {
159038,
159039,
},
["Teleport Visual"] = {
159040,
286210,
},
["Bwu'ja Stand"] = {
159042,
},
["Coda per \"Eroica: Battaglia in Mare Aperto\""] = {
159047,
442477,
442478,
},
["Coda per \"Eroica: Cuore Oscuro di Pandaria\""] = {
159048,
},
["Coda per \"Eroica: Segreti di Fiamma Furente\""] = {
159049,
},
["Coda per \"Eroica: Neve Insanguinata\""] = {
159050,
},
["Coda per \"Eroica: Tempesta Alcolica\""] = {
159051,
},
["Coda per \"Eroica: Cripta degli Imperatori Dimenticati\""] = {
159052,
},
["Cintura Utile"] = {
159057,
},
["Utility Belt Visual Female"] = {
159058,
},
["Garrison - Event - Roll Random Event, Stage 2"] = {
159059,
},
["Bwu'ja"] = {
159060,
},
["Viticcio Avvolgente"] = {
159061,
159064,
169610,
169611,
169617,
},
["Schegge di Fuoco"] = {
159062,
159065,
},
["Evocazione: Cacciatrice dell'Ombra Bwu'ja"] = {
159067,
},
["Frammenti di Pelle Grezza di Bestia"] = {
159069,
},
["Kargath Trigger"] = {
159070,
159073,
},
["Garrison - Event - Clear Random Event Worldstates"] = {
159071,
},
["Cosmetic Corrutped Growth"] = {
159072,
},
["Campo del Ragno"] = {
159076,
159181,
},
["Garrison - Event - Attack - Place Bomb"] = {
159077,
},
["Shoot Picker"] = {
159084,
},
["Loading Chain Visual"] = {
159086,
},
["Corteccia di Ferro"] = {
159089,
195041,
},
["Proiettili Incendiari"] = {
159090,
172802,
256201,
},
["Proiettili di Mortaio"] = {
159092,
},
["Proiettili Infuocati"] = {
159093,
},
["Cosmetic Aura"] = {
159095,
165942,
167079,
180047,
257568,
303973,
425743,
427101,
468738,
},
["Tiro Infuocato"] = {
159097,
159316,
468128,
},
["Oglom the Arm: Steam from Forge"] = {
159099,
},
["Allucinante"] = {
159102,
159109,
163592,
164694,
182791,
},
["Schegge Risonanti"] = {
159106,
159108,
163696,
163699,
},
["Ritorno d'Acido"] = {
159118,
},
["Pozza di Ritorno d'Acido"] = {
159119,
159121,
159686,
},
["Projected  Texture Test Bug - EP"] = {
159120,
},
["Evocazione: Bwu'ja"] = {
159122,
159132,
159143,
243356,
243615,
251185,
},
["Pianto"] = {
159124,
248944,
463987,
463989,
463991,
},
["Eastern Cage Scene"] = {
159126,
},
["Scena Gabbia a Sud"] = {
159127,
},
["Colpo d'Artiglieria"] = {
159135,
168338,
178665,
178666,
180080,
180082,
185649,
185658,
188886,
188896,
188898,
},
["Groviglio d'Ombra"] = {
159145,
},
["Void Idle Cosmetic 01"] = {
159146,
},
["Zainorazzo"] = {
159147,
},
["Garrison - Event - Roll Random Event, Stage 1"] = {
159149,
},
["Garrison - Event - Roll Random Event, Stage 3"] = {
159150,
},
["Colpo d'Ascia di Rexxar"] = {
159152,
},
["Bloody Explosion (No Vertex Color)"] = {
159155,
},
["Ciclone Arcano"] = {
159157,
159162,
159163,
161335,
162343,
167003,
167004,
167005,
},
["Phase Transition Safe Fall"] = {
159160,
161359,
},
["Rylak Sanguinante"] = {
159161,
},
["Maestria: Tenacia Primordiale"] = {
159164,
},
["Disarmo Esplosivi"] = {
159168,
159174,
},
["Cena!"] = {
159170,
},
["Chow down"] = {
159175,
},
["Blood Bowl Scene"] = {
159176,
},
["Rooftop Hatchet Scene"] = {
159177,
},
["Ferite Aperte"] = {
159178,
174125,
188400,
210666,
210670,
},
["Evocazione: Rylak Ferito"] = {
159185,
},
["Nutrimento Piccoli"] = {
159186,
},
["Cosmetic - Quench Blade"] = {
159187,
},
["Garrison - Event - Attack - Under Attack Icon"] = {
159189,
},
["Pezzacarne"] = {
159190,
},
["Evocazione: Rexxar 001"] = {
159191,
},
["Khadgar Transform"] = {
159196,
},
["Mod Aura Vision - Quest Zone-Specific 02"] = {
159197,
160008,
},
["Presa d'Anima"] = {
159201,
258113,
258119,
319298,
1290604,
1290609,
1290610,
},
["Ghost Image Cosmetic"] = {
159209,
170301,
216360,
},
["Garrison - Event - Attack - Bomb Exploded"] = {
159210,
},
["Nemico \"Pubblico\""] = {
159213,
160135,
174838,
177815,
},
["Tempesta Solare"] = {
159215,
159216,
159218,
159221,
159226,
},
["Soffio Necrotico"] = {
159219,
159220,
288376,
324787,
324788,
324816,
329332,
329333,
333488,
333489,
333493,
334674,
337047,
337073,
337074,
337108,
342137,
342149,
342152,
342154,
342163,
382712,
382720,
382805,
383107,
},
["Throw Slag Bombs Emote"] = {
159223,
},
["Rimozione Scudo della Negazione"] = {
159229,
},
["Orsa Maggiore"] = {
159233,
},
["Marchio degli Spaccatuono"] = {
159234,
159235,
159243,
},
["Marchio dei Manomozza"] = {
159236,
159239,
},
["Portale del Groviglio d'Ombra"] = {
159237,
},
["Sanguinamento Infranto"] = {
159238,
},
["Postura del Difensore"] = {
159241,
271884,
},
["Test: Upgrade Player Garrison"] = {
159244,
},
["Fungo Rinvigorente"] = {
159253,
177820,
252048,
252050,
252052,
},
["Daga di Ganahma"] = {
159254,
166322,
},
["Runa degli Spezzavile"] = {
159255,
159279,
},
["Corno di Kairozdormu"] = {
159256,
159281,
},
["Dark Portal: Gul'dan's Freedom"] = {
159260,
},
["Ping Kargath"] = {
159261,
170228,
},
["Turbine di Lame Gelide"] = {
159262,
},
["Divine Star area trigger test"] = {
159263,
},
["Cosmetic Water Toss"] = {
159264,
159267,
},
["Frantumazione Artica"] = {
159266,
},
["Corruzione di Gelofondo"] = {
159276,
},
["Summon Rexxar Summon 002"] = {
159277,
},
["Speak with Ariok Credit"] = {
159278,
},
["Fungo Vivente"] = {
159280,
160022,
},
["Scongelamento"] = {
159284,
159346,
159349,
},
["Disgelo"] = {
159285,
159347,
159348,
275810,
422617,
422632,
},
["Presa di Terra"] = {
159287,
160398,
160402,
236023,
354900,
354901,
354907,
409724,
410836,
},
["Spore Viventi"] = {
159291,
159463,
324824,
},
["Spore Rinvigorenti"] = {
159292,
159426,
},
["Rimasuglio"] = {
159296,
},
["Indicatore Fungo"] = {
159299,
},
["Riempimento Indicatore"] = {
159300,
},
["Spremitura"] = {
159303,
159305,
159306,
159614,
161549,
161550,
161551,
161554,
161557,
162225,
162226,
162235,
162237,
162240,
271831,
292794,
343833,
1231426,
1266800,
1283802,
1287548,
},
["Summon Great Rylak Finale"] = {
159312,
},
["Selettore Disimpegno"] = {
159321,
},
["Detonazione Congelante"] = {
159322,
337049,
337053,
371976,
},
["Qiana/Olin Credit"] = {
159324,
},
["Rinsecchimento"] = {
159327,
160399,
163113,
163122,
163124,
340363,
368081,
373753,
388300,
},
["Incendiary Cancel"] = {
159331,
},
["Volontà di Ferro"] = {
159336,
159337,
175429,
214105,
315532,
315933,
},
["Rexxar Lancia Goblin"] = {
159351,
},
["Ascia Vincolata nel Gelo"] = {
159354,
},
["Munizione Instabile"] = {
159355,
},
["Grandine"] = {
159356,
381244,
386118,
386120,
386131,
386134,
1247742,
},
["Fiamme della Forgia"] = {
159364,
159368,
189601,
246645,
246646,
338157,
358728,
359033,
},
["Dialog Trigger"] = {
159369,
},
["Morte di Urukag"] = {
159371,
},
["Combattimento Prolungato"] = {
159380,
},
["Rexxar Finale - Stop Rexxar Summon Aura"] = {
159383,
},
["Meccaniche di Combattimento Avanzate"] = {
159388,
},
["Meccaniche di Controllo"] = {
159389,
166313,
},
["Meccaniche Complesse"] = {
159390,
166314,
},
["Disvelamento"] = {
159397,
159398,
159399,
159400,
171165,
296823,
421368,
428623,
428625,
428631,
429655,
435028,
456571,
458494,
1264378,
1264379,
1292242,
1296386,
1296390,
1296393,
1314014,
1314070,
},
["Carica della Presa Paralizzante"] = {
159402,
159406,
},
["Evocazione: Ariok"] = {
159403,
161618,
},
["Ariok Summon Aura"] = {
159404,
},
["Combo Magistrale: Esplosione di Chi"] = {
159407,
},
["Birra Straziante"] = {
159410,
159412,
159413,
159414,
},
["Cestino di Frutta"] = {
159411,
},
["Cestino dei Draenei"] = {
159420,
},
["Manto di Gul'dan"] = {
159435,
164322,
},
["Evocazione: Sciamano Sanguinante"] = {
159440,
},
["Attacking Altar"] = {
159446,
},
["Bloody Ritualist Check"] = {
159447,
},
["Trascinamento Cadavere"] = {
159451,
},
["Sack of Draenor Herbs (TEMP)"] = {
159466,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Ability Timings"] = {
159472,
159512,
159516,
159524,
159529,
159554,
159576,
159590,
159595,
159601,
159694,
159711,
159716,
159719,
159725,
159726,
159779,
159798,
159801,
159917,
159940,
159945,
159950,
159971,
159977,
159983,
159999,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune)"] = {
159474,
188885,
193048,
193842,
196391,
208348,
245302,
246970,
248748,
311106,
321120,
407682,
413028,
},
["Pezzo di Cuore Corrotto"] = {
159477,
159478,
},
["Attacco Temerario"] = {
159483,
163750,
163751,
163752,
166377,
166378,
166379,
166380,
184822,
239855,
},
["Sciamanesimo"] = {
159488,
193876,
},
["Fungo della Mente"] = {
159489,
159499,
159500,
159501,
159570,
160136,
160179,
163138,
163140,
171862,
},
["Bridge Credit"] = {
159491,
},
["Shattered Hand: Run to Cave"] = {
159506,
},
["Shadowmoon: Run to Quarry"] = {
159507,
},
["Blackrock: Run to Tank"] = {
159508,
},
["Grommash: Run to Boat"] = {
159509,
},
["Movimento Continuo"] = {
159511,
},
["Fulmine del Vuoto"] = {
159514,
159695,
159696,
159698,
160717,
1250600,
},
["Assalto Accelerato"] = {
159515,
},
["Pirosfera!"] = {
159517,
},
["Chain - Sedated Rylak"] = {
159530,
},
["Orrore Ultraterreno"] = {
159532,
},
["Dono di Yu'lon"] = {
159534,
232879,
},
["Cavalcare il Vento"] = {
159535,
201372,
201376,
201381,
201394,
201435,
201447,
390586,
390783,
},
["Cosmetic - SitGround and Eat Meat Breakable"] = {
159549,
},
["Congeda Spirito"] = {
159553,
},
["Nube della Morte di Cerus"] = {
159555,
},
["Corno di Rexxar"] = {
159559,
},
["Cosmetic - Sit and Eat Meat Breakable Effect"] = {
159560,
},
["Evocazione: Mercante Goblin"] = {
159563,
159564,
159565,
159566,
},
["Chiamata di Rexxar"] = {
159574,
},
["Evocazione: Haratha"] = {
159577,
},
["Dismiss Haratha"] = {
159578,
},
["Carota Pazza"] = {
159581,
},
["Costo in Risorse"] = {
159591,
},
["Summon Hungry Wolf 001"] = {
159600,
},
["Corallo di Nagrand"] = {
159604,
},
["Corallo di Nagrand - Rimozione"] = {
159605,
},
["Nucleo Ardente"] = {
159609,
205007,
378172,
378281,
378282,
378301,
378311,
},
["Succo di Rospo"] = {
159619,
161544,
},
["Seguace: Mulverick"] = {
159622,
},
["Fame Insaziabile"] = {
159631,
159632,
159700,
258876,
299489,
299490,
299492,
299494,
327823,
353699,
353720,
353729,
361741,
364752,
372441,
1238799,
1238801,
1265629,
1269561,
1269568,
1269593,
1269625,
},
["Summon Rexxar Final Snip Scene"] = {
159633,
},
["Cacciatore in Branco"] = {
159639,
159641,
286001,
286007,
},
["Creatura Invisibile"] = {
159645,
},
["Ritorno alla Pace"] = {
159654,
159737,
1297446,
},
["Cassa di Cibo di Brotoculus"] = {
159664,
},
["Arm Prisoner Scene"] = {
159668,
161978,
},
["Marchio dei Cantaguerra"] = {
159671,
159675,
159682,
},
["Marchio dei Lupi Bianchi"] = {
159672,
159676,
159683,
},
["Marchio dei Torvaluna"] = {
159673,
159678,
159684,
},
["Marchio dei Roccianera"] = {
159674,
159679,
159685,
},
["Arm Prisoner Credit"] = {
159699,
},
["Fire Pillar Target Selector"] = {
159705,
159712,
},
["Colonna di Fuoco Attivata"] = {
159706,
},
["Taste for Blood"] = {
159714,
},
["Fire Pillar Killed"] = {
159717,
},
["The Pups are Free!"] = {
159718,
161651,
},
["Scaglie di Pietra"] = {
159733,
385192,
},
["Unsummon Ghost Wolf"] = {
159745,
},
["Ondate di Fuoco"] = {
159749,
159750,
159751,
159752,
159755,
159757,
159760,
221235,
221236,
221240,
221241,
221242,
249403,
249404,
249406,
249407,
249408,
},
["Raffica di Schegge"] = {
159769,
159775,
159921,
},
["Colpo dello Schermagliatore"] = {
159770,
},
["Bazwix Phase Aura"] = {
159771,
},
["Aura Torrente del Vuoto"] = {
159774,
},
["Velocità dello Schermagliatore"] = {
159780,
},
["Scudo di Leone"] = {
159783,
},
["Cuore del Leone"] = {
159784,
364416,
},
["Summon Anima Rexxars Mount 001"] = {
159785,
},
["Pelle Fusa"] = {
159786,
159788,
160124,
194315,
},
["Dirty Rats Accepted"] = {
159789,
},
["Ascia della Tempesta"] = {
159790,
434603,
434609,
434610,
},
["Spirito di Asha"] = {
159800,
},
["Spawn - Spirit of Asha"] = {
159806,
},
["Avanzata di Ferro"] = {
159847,
159857,
},
["Aiuto dei Lupi Bianchi"] = {
159890,
159891,
},
["Sentiero dei Magliorosso"] = {
159895,
},
["Sentiero della Prua di Ferro"] = {
159896,
},
["Sentiero del Vigilante"] = {
159897,
},
["Sentiero dei Cieli"] = {
159898,
},
["Sentiero della Luna Crescente"] = {
159899,
},
["Sentiero del Treno Oscuro"] = {
159900,
},
["Sentiero del Verdeggiante"] = {
159901,
},
["Sentiero del Massiccio Ardente"] = {
159902,
},
["Vortice Gelato"] = {
159904,
},
["Campagna del Signore della Guerra"] = {
159907,
159908,
159909,
159910,
159911,
159912,
159913,
159914,
},
["Assalto della Marcia di Ferro"] = {
159922,
},
["Ability Timings Targeted"] = {
159933,
},
["Morso Mortale"] = {
159936,
362413,
},
["Fauci Acide"] = {
159939,
173471,
},
["Accept Quest \"Downsizing the Darktide\""] = {
159941,
},
["Ring of Fire Scene"] = {
159942,
},
["Guida di Asha"] = {
159943,
},
["Difesa della Marcia di Ferro"] = {
159944,
},
["Lancio Catena"] = {
159947,
159948,
159995,
160061,
160062,
},
["Tiro della Marcia di Ferro"] = {
159949,
168699,
},
["Polvere di Vita"] = {
159956,
},
["Urto Scuotiterra"] = {
159958,
198073,
209895,
216430,
},
["Mappa del Tesoro: Landa di Fuocogelo"] = {
159960,
},
["Stendardo di Guerra della Marcia di Ferro"] = {
159962,
},
["Destino della Marcia di Ferro"] = {
159963,
},
["Fire w/ Smoke"] = {
159965,
},
["Bomba della Marcia di Ferro"] = {
159967,
},
["Vilfuocobomba"] = {
159968,
159969,
159980,
168191,
168192,
168198,
168199,
170091,
170092,
170095,
170834,
170835,
170836,
170837,
173210,
173211,
173212,
173546,
174878,
174879,
174880,
178633,
180869,
180870,
180871,
190643,
190644,
190650,
190654,
190656,
190658,
190659,
190661,
190662,
190663,
190665,
190666,
190667,
},
["Mangiatore di Carne"] = {
159972,
159973,
173245,
},
["Arma della Roccia Dura"] = {
159974,
},
["Armory/MageTower Choice"] = {
159975,
160028,
176503,
176587,
},
["Zucca Rinomata"] = {
159978,
},
["Zucca Toccata dal Vuoto"] = {
159979,
},
["Avamposto dell'Armeria"] = {
159984,
159985,
160026,
160027,
176505,
176506,
176589,
176590,
180992,
180995,
},
["Avamposto della Torre della Magia"] = {
159986,
159987,
160024,
160025,
176508,
176509,
176591,
176592,
180993,
180994,
},
["Proiezione di Magnaron"] = {
159989,
},
["Lightning Beam - The Great Rylak"] = {
159991,
},
["Ring of Fire Credit"] = {
159993,
},
["Aiuto del Lupo Bianco"] = {
159994,
},
["Spore Infestanti"] = {
159996,
163242,
},
["Ed Piper's Base Raid heal"] = {
159998,
},
["Torcia della Marcia di Ferro"] = {
160000,
160001,
},
["Summon Anima Final Taxi"] = {
160005,
},
["Arma Marchiata dal Fuoco"] = {
160009,
160010,
},
["Riflessi Pronti"] = {
160011,
358874,
1241851,
},
["Quest Bang for Talador Outpost Choice"] = {
160015,
},
["Morso Terribile"] = {
160018,
234669,
242114,
},
["Evocazione: Fungo Rinvigorente"] = {
160021,
},
["Resurrezione in Corso"] = {
160030,
160031,
160032,
160033,
391110,
},
["Cosmetic - Tend to Pumpkin"] = {
160037,
},
["Agilità Primordiale"] = {
160044,
},
["Armatura di Pietra"] = {
160048,
160049,
},
["Debug - Garrison - Push Need - Attack, Sneaky"] = {
160053,
},
["Debug - Garrison - Push Need - Attack, Approach Building"] = {
160054,
},
["Lupo da Guerra della Marcia di Ferro"] = {
160055,
},
["Percezione Nemici"] = {
160056,
},
["Morso del Lupo"] = {
160059,
},
["Puntura Mortale"] = {
160060,
},
["Guscio Solido"] = {
160063,
},
["Tiro di Spore"] = {
160064,
160180,
160254,
173241,
173244,
178696,
178697,
178698,
},
["Mina della Marcia di Ferro"] = {
160071,
},
["Lancia Squarciante"] = {
160079,
362139,
362150,
362188,
},
["Individuazione Vita"] = {
160081,
},
["Seguace: Cacciagronn Rokash"] = {
160086,
},
["Salva di Schegge"] = {
160087,
160088,
160228,
},
["Fiori Raccolti"] = {
160091,
},
["Taglio Squarciante"] = {
160092,
166185,
272106,
369408,
388377,
390194,
396641,
418624,
1233587,
1290138,
},
["Fiori Misteriosi"] = {
160093,
},
["Tracciatore di Furtività"] = {
160094,
},
["Seguace: Lokra"] = {
160096,
},
["Statua di Ogre"] = {
160105,
},
["Elekk da Combattimento"] = {
160106,
},
["Test - Debug Desaturation Bug - (LWB)"] = {
160108,
},
["Guscio della Madre della Stirpe"] = {
160110,
},
["Carica Vorace"] = {
160113,
160114,
160116,
160125,
160126,
316951,
316952,
},
["Take the Hill Credit"] = {
160115,
},
["Kargath Fight Scene"] = {
160117,
},
["Arena Stands"] = {
160118,
},
["Soffio Tetro"] = {
160119,
},
["Bengala della Forgia"] = {
160120,
},
["Shadowmoon Garrison Teleport 001"] = {
160121,
},
["Meatgut Needs Bones: Throw Bones in Cooking Pot"] = {
160122,
},
["Test Grow"] = {
160123,
},
["Stamping Presses Animation Trigger"] = {
160127,
},
["Timber! (JP3)"] = {
160130,
},
["Evocazione: Boscaiolo dell'Alleanza"] = {
160134,
167902,
167969,
168201,
170207,
170500,
},
["Cosmetic - Cower - Recast when out of Combat - MRN"] = {
160139,
},
["Vessillo della Marcia di Ferro"] = {
160145,
},
["Shredder Visual"] = {
160146,
},
["Evocazione: Segatronchi"] = {
160148,
165933,
165945,
178184,
265179,
265293,
287898,
470825,
},
["Distorsione Elettrostatica"] = {
160151,
160152,
173000,
173015,
},
["Razzi Pazzi"] = {
160153,
160154,
},
["Task ID: 70987 Test Cast"] = {
160155,
},
["Cosmetic - Ball & Chain (Right Foot)"] = {
160158,
},
["Ride Vehicle - Infinite Range"] = {
160159,
},
["Maraad Cosmetic Weapon"] = {
160160,
},
["Totem del Terremoto"] = {
160161,
188523,
204036,
220178,
223964,
},
["Bile di Cristallo"] = {
160163,
},
["Soffio Cristallino"] = {
160164,
215450,
309420,
},
["Attrazione Melma"] = {
160171,
160175,
160176,
},
["Richiamo Sciame"] = {
160172,
160173,
316021,
316022,
316023,
316024,
1296473,
},
["Porta Esplosiva"] = {
160174,
},
["Evocazione: Squadra del Mortaio Nanico"] = {
160178,
},
["Missile"] = {
160183,
166803,
167244,
287852,
328004,
328758,
331359,
336101,
427840,
1245360,
1325530,
1325541,
},
["Esplosione Secondaria"] = {
160185,
},
["Evocazione: Mortaio Nanico"] = {
160186,
},
["Potenziamento Armatura"] = {
160188,
165836,
168095,
168120,
168865,
168867,
171223,
171224,
171640,
171649,
173014,
173023,
178247,
181406,
181408,
181409,
181410,
181412,
181414,
187499,
187501,
187502,
187503,
187505,
187507,
187522,
187524,
187525,
187526,
187528,
187530,
187537,
187538,
187539,
187541,
187546,
187551,
188675,
188677,
225158,
225160,
225161,
239242,
239245,
239246,
239247,
239248,
},
["Controllo Manuale"] = {
160189,
},
["Carro di Telaar"] = {
160192,
},
["Portale della Faglia"] = {
160196,
171600,
171602,
181914,
181915,
181917,
181918,
185334,
185335,
198818,
199798,
223820,
223821,
},
["Mines After"] = {
160202,
160270,
},
["Set Self to All Phases"] = {
160207,
1234135,
},
["Vortice della Faglia"] = {
160212,
},
["Keg Pack Cosmetic"] = {
160213,
},
["<DEPRECATED> Raining Blood Trigger"] = {
160215,
},
["Evocazione: Vedetta dei Guardaselve"] = {
160217,
160220,
},
["Taglio di Veleno"] = {
160219,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Assalti Sanguinari"] = {
160222,
160223,
},
["Esplosione Manufatto"] = {
160224,
},
["Slancio della Faglia"] = {
160230,
160234,
},
["Tempo di Recupero del Demolitore di Wor'var"] = {
160232,
},
["Tempo di Recupero del Carro di Telaar"] = {
160238,
},
["Macchina d'Assedio di Telaar"] = {
160240,
},
["Demolitore di Wor'var"] = {
160241,
},
["Pioggia di Morte"] = {
160242,
160283,
177293,
280116,
280117,
456338,
456340,
456342,
},
["Bomb Pack Cosmetic"] = {
160249,
272895,
},
["Dislocazione Oculare"] = {
160252,
160258,
},
["Sputafuoco di Roccianera"] = {
160253,
168913,
},
["Emocarica"] = {
160257,
256144,
292344,
},
["Potere della Faglia"] = {
160267,
},
["Carica Acida"] = {
160271,
160272,
160273,
160280,
},
["Doccia Solare"] = {
160274,
160275,
313136,
313137,
313139,
},
["Ner'zhul Event 2"] = {
160276,
},
["Detonazione Solare"] = {
160282,
160288,
160303,
314721,
314722,
419675,
1256730,
},
["Infusione di Argentovivo"] = {
160286,
},
["Telaari Tank: Rain of Death - Extra Cosmetic Missiles"] = {
160289,
},
["Onda d'Urto Congelata"] = {
160290,
},
["Infusione di Ferro Congelato"] = {
160291,
},
["Beneficio di Critico"] = {
160292,
},
["Scia Acida"] = {
160293,
160294,
160295,
174938,
174958,
},
["Lame Gelide"] = {
160296,
},
["Richiamo Artiglieria"] = {
160297,
160300,
162333,
163637,
},
["Cosmetic Shaz'gul Void Portal"] = {
160301,
160302,
},
["Shaz'gul Void Portal Summon - Reaver"] = {
160304,
},
["Shaz'gul Void Portal Summon - Voidaxe"] = {
160307,
},
["Shaz'gul Void Portal Summon - Ritualist"] = {
160308,
},
["Trattato sull'Estrazione su Draenor"] = {
160315,
},
["Compendio delle Erbe di Draenor"] = {
160319,
},
["Guida alla Scuoiatura su Draenor"] = {
160321,
},
["Auchindoun Teleporter Visual"] = {
160322,
},
["Artigli Avvelenati"] = {
160323,
160325,
255894,
255895,
260018,
450441,
450442,
465882,
},
["Prontuario di Pesca su Draenor"] = {
160326,
160327,
},
["Ottenimento Corteccia"] = {
160328,
},
["Beat Prisoner"] = {
160330,
},
["Balzassalto"] = {
160334,
160335,
},
["Balzo dello Zefiro"] = {
160344,
},
["Scatto Tossico"] = {
160345,
252284,
},
["Pozza di Veleno"] = {
160347,
1222484,
1303448,
1303450,
},
["Schivare un Treno in Movimento"] = {
160350,
},
["Evocazione: Visuale Runa"] = {
160351,
},
["Amanita Ardente"] = {
160355,
},
["Tanaan Prisoner: Chain to Left Side"] = {
160356,
},
["Tanaan Prisoner: Chain to Right Side"] = {
160357,
},
["Lactarius del Volo"] = {
160361,
160362,
},
["Morso in Faccia"] = {
160364,
},
["Sbriciolamento Pietrificato"] = {
160365,
},
["Evocazione: Mago da Guerra"] = {
160366,
},
["Pulsazione d'Effetto"] = {
160367,
178418,
},
["Soul Absorption Cosmetic Effect"] = {
160368,
},
["Prosciugamento Vitale"] = {
160372,
},
["Sussurri Esasperanti"] = {
160378,
222046,
222050,
222052,
304774,
305408,
305409,
},
["Esplosione Invisibile"] = {
160380,
165472,
272522,
330936,
},
["Gelo Cinereo"] = {
160383,
},
["Vento Marcio"] = {
160384,
},
["Russula Celere"] = {
160385,
},
["Scudo della Vendetta"] = {
160387,
184662,
184689,
1261562,
},
["Tanaan Prisoner: Chain to Right Side, Dead"] = {
160391,
},
["Cambio Illusorio"] = {
160392,
},
["Forcecast Summon Metamorphic Ooze"] = {
160393,
},
["Evocazione: Melma Metamorfica"] = {
160394,
},
["Force Cast - Khadgar Opens the Portal"] = {
160395,
},
["Larry Test Polymorph Ancient"] = {
160396,
},
["Cosmetic - Ancient On Fire"] = {
160397,
},
["Cosmetic - Ancient Defeated"] = {
160401,
},
["Fendibecco Meccanico"] = {
160403,
162209,
},
["Summon - Alliance Garrison Guard"] = {
160404,
},
["Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
160405,
},
["Retroazione Elementale"] = {
160408,
160409,
160410,
},
["Onda d'Urto Sismica"] = {
160412,
160414,
335599,
335604,
335637,
335669,
335670,
335676,
335682,
},
["Richiamo delle Maree"] = {
160413,
160425,
163755,
163798,
263181,
274713,
297322,
},
["Tuulani Unlock Visual"] = {
160415,
},
["Summon - Alliance Garrison Guard 002"] = {
160416,
},
["Evocazione: Frizzazip (Evocazione Portale)"] = {
160417,
},
["Evocazione: Mulo da Soma (Evocazione Portale)"] = {
160418,
},
["Summon - Baros Alexston"] = {
160419,
},
["Esplosione in Dissolvenza"] = {
160428,
336257,
},
["Summon - Portal Effects Bunny"] = {
160429,
},
["Ammansimento"] = {
160430,
248951,
262239,
268299,
280299,
281874,
291331,
360517,
369724,
401104,
410979,
},
["Riflessi Infuocati"] = {
160433,
},
["Contusione di Cenere Gelida"] = {
160438,
},
["Urto Instabile"] = {
160439,
160443,
160458,
160463,
171890,
177949,
260000,
},
["Arma Invisibile"] = {
160440,
},
["Test - Give Sword"] = {
160441,
},
["Contusione del Vento"] = {
160442,
},
["Sparaspore"] = {
160446,
163594,
324825,
},
["Pranzo Gustoso"] = {
160448,
160449,
160450,
160459,
160461,
},
["Play Client Scene: Cordana Gul'dan Accept"] = {
160451,
},
["Venti Fatui"] = {
160452,
277055,
381585,
},
["Contusione Corrosiva"] = {
160457,
},
["Contusione Indebolente"] = {
160462,
},
["Sazio e Sonnolento"] = {
160464,
},
["Client Scene - Cluster Explosions"] = {
160466,
},
["Preso dal Panico"] = {
160469,
},
["Follower 001"] = {
160471,
},
["Spazzata Infuocata"] = {
160473,
390169,
},
["Soffiamma"] = {
160479,
160480,
},
["Nagrand Vehicle: Loot Corpses"] = {
160482,
},
["Nagrand Vehicle: Open Objects"] = {
160483,
},
["Tramortimento Incandescente"] = {
160484,
160485,
160487,
},
["Missile Swarm Test"] = {
160486,
},
["Morte di Zannatroce"] = {
160499,
160504,
},
["Manufatto di Ashran"] = {
160500,
},
["TEST - Kill Credit Highmaul Ogres"] = {
160501,
},
["TEST - Force Kill Credit Highmaul Ogres"] = {
160502,
},
["TEST - Lava Blast"] = {
160507,
},
["Anima Tormentata"] = {
160508,
166452,
188948,
199425,
277225,
347017,
347148,
386251,
386309,
1291793,
1291794,
1291795,
1306916,
},
["Magia"] = {
160511,
209580,
288018,
},
["TEST - Lava Bomb"] = {
160512,
},
["Biscotto Biscottoso di Gloria"] = {
160514,
},
["Balzo d'Ombra"] = {
160516,
160517,
},
["Kargath Trigger Cosmetic Aura"] = {
160519,
},
["Play Client Scene: Dagg Freed"] = {
160520,
160588,
},
["Void Wolf Aura - Vertex Color & Alpha"] = {
160524,
},
["Void Wolf Aura - Eyes and Void Form"] = {
160525,
},
["Aura di Scheletro del Vuoto"] = {
160530,
160531,
165419,
},
["Gelo Instabile"] = {
160534,
341897,
341904,
341905,
341906,
394819,
394820,
394821,
394823,
426919,
},
["TEST - Lava Grenade Impact"] = {
160536,
},
["Furia Impavida"] = {
160538,
160954,
176786,
},
["Jump Aura"] = {
160556,
160666,
},
["TEST -  Lava Grenade"] = {
160577,
},
["Forcecast Summon Savage Shark"] = {
160579,
},
["Abbraccio della Speranza"] = {
160580,
160583,
},
["Schivata dello Stampo"] = {
160582,
},
["Giudizio di Speranza"] = {
160584,
},
["TEST - Fire Vortex"] = {
160585,
},
["TEST - Fire Vortex Impact"] = {
160586,
},
["Fenditura d'Ombra"] = {
160589,
353293,
353294,
353821,
441806,
441808,
455671,
1291185,
1291186,
1291211,
},
["Vento Instabile"] = {
160591,
},
["Creazione Cimelio"] = {
160597,
},
["Shattered Hand: Run to Hill"] = {
160601,
},
["Garrison - Event - Attack - Destroyed Icon"] = {
160602,
},
["Rilascio Prigionieri"] = {
160604,
160607,
160608,
160609,
160610,
160612,
160613,
160614,
160615,
160616,
160617,
160618,
160619,
160620,
160621,
160622,
160623,
160624,
160625,
160626,
160627,
160628,
160629,
160630,
160631,
160632,
1259069,
1264901,
},
["Canalizzazione del Sacerdote dell'Artiglio"] = {
160605,
},
["Rilascio"] = {
160606,
192217,
192387,
192493,
210991,
211469,
212117,
234105,
261753,
262085,
267343,
268304,
285718,
289185,
294518,
300656,
302472,
315595,
346202,
347724,
361520,
361527,
363134,
363158,
372454,
374581,
391985,
393390,
440460,
470913,
1276274,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Garrison - Attack - Enemy - Has Torches (grenades)"] = {
160634,
},
["Forma d'Ombra del Sacerdote dell'Artiglio"] = {
160636,
},
["Dis Guys a Cage"] = {
160640,
174083,
},
["TEST - Fire Jet Pop"] = {
160643,
},
["Sono un Albero!"] = {
160645,
},
["TEST - Fire Jet Pop Impact"] = {
160647,
},
["Missile Abissale"] = {
160649,
},
["TEST - Comet Attack MAIN"] = {
160651,
},
["Portale del Vuoto Chiuso"] = {
160652,
},
["Dis Guys a Two-Head"] = {
160653,
},
["Arma d'Assedio degli Auchenai"] = {
160655,
},
["Evocazione: Boscaiolo dell'orda"] = {
160657,
},
["Hypnocroak Cosmetics"] = {
160658,
},
["Fiamme di Xandros"] = {
160659,
160696,
160697,
160700,
160706,
160709,
},
["Larry Test Polymorph Portal"] = {
160660,
},
["TEST - Summon Trap - JMC"] = {
160661,
},
["Ruggito Squassante"] = {
160662,
164108,
164109,
164111,
164112,
164113,
164114,
164115,
},
["Fight Started Credit"] = {
160663,
},
["Scatola Rotolante"] = {
160665,
},
["TEST - Aura of Stealth - JMC"] = {
160667,
},
["Ustione Acida"] = {
160668,
402770,
402771,
1264441,
1264442,
1292535,
},
["TEST - Movement Aura Cast - JMC"] = {
160669,
},
["TEST - Aura of Ghost - JMC"] = {
160670,
},
["Onda di Profanazione del Vuoto"] = {
160673,
},
["Profanazione del Vuoto"] = {
160675,
309777,
},
["Canalizzazione del Vuoto"] = {
160677,
167217,
170677,
173753,
173754,
207512,
207866,
207873,
236616,
241896,
244806,
245344,
255522,
274285,
276941,
287009,
299214,
305531,
310255,
313454,
417495,
447099,
448586,
1226122,
},
["Stivali Fumanti"] = {
160688,
},
["Crate Glow"] = {
160691,
},
["Divora Elementi"] = {
160694,
177951,
},
["Laser di Aeluun"] = {
160699,
},
["Garrison - Event - Clear Random Events, Stage 2"] = {
160701,
},
["Colpi da Mortaio dei Roccianera"] = {
160702,
160965,
},
["Granate dei Roccianera"] = {
160703,
160997,
},
["Proiettile Teleguidato"] = {
160705,
160776,
167688,
},
["Garrison - Event - Clear Random Events, Stage 1"] = {
160707,
},
["Garrison - Event - Clear Random Events, Stage 3"] = {
160710,
},
["Garrison - Event - Roll Random Event, Stage 1 (Force Alternate Stage 1 Attack)"] = {
160713,
},
["Portals Scene"] = {
160714,
},
["Draenei Shackle Visual"] = {
160716,
},
["Energia Caustica"] = {
160720,
161242,
},
["Carica della Runa"] = {
160721,
174415,
},
["Impatto Bomba"] = {
160733,
},
["Banchetto al Sangue"] = {
160740,
173978,
208230,
216421,
216423,
},
["Alcol Eccezionale"] = {
160748,
},
["The Might of the Warsong: Client-Side Knockdown"] = {
160751,
},
["Garrison - Event - Roll Random Event, Reset Event Table"] = {
160754,
},
["Mod Scale 140%"] = {
160758,
},
["Create Garrison: Frostfire Ridge Horde"] = {
160767,
},
["The Might of the Warsong: Quest Accept - Play Scene"] = {
160770,
},
["Ankova Credit"] = {
160774,
},
["Gazlowe Kill Credit"] = {
160775,
},
["Ceppo"] = {
160787,
},
["Ashran Currency Handler"] = {
160798,
},
["Evocazione: Shelly Hamby (Portale)"] = {
160800,
},
["Evocazione: Jarrod Hamby (Portale)"] = {
160801,
},
["Garrison - Attack - Enemy - Has Bombs"] = {
160803,
},
["Garrison - Event - Toggle Stage 2"] = {
160804,
},
["Inizio Combattimento dei Gladiatori"] = {
160805,
160806,
160807,
160808,
160809,
},
["Opposizione"] = {
160810,
195425,
232045,
232245,
},
["Apertura di Torvaluna"] = {
160811,
},
["Summon Velen 001 (Walk to Garrison)"] = {
160815,
},
["Corrosione Rapida"] = {
160818,
},
["Item - Attacks Proc Critical Strike"] = {
160819,
165835,
165838,
},
["Olin Combat Anim"] = {
160820,
},
["Zanna Perforante"] = {
161117,
398501,
449941,
},
["Garrison - Event - Roll Random Event, Stage 2 (Force Artillery)"] = {
160821,
},
["Richiamo Cinghiospino"] = {
160822,
},
["Bust Loose"] = {
160823,
160827,
160833,
},
["Richiamo Strappaossa"] = {
160824,
},
["Cura Personaggio"] = {
160825,
},
["Evocazione: Elekk di Karabor"] = {
160834,
},
["Force Demon Creator to Ride Elekk"] = {
160837,
},
["Summon Currency Area Trigger"] = {
160842,
},
["Rune Closed Credit"] = {
160849,
},
["Play Client-Side Scene: Iconics Go Up to Top of Hill [Cancel]"] = {
160851,
},
["Summon Maraad 001 (Walk to Garrison)"] = {
160855,
},
["Trigger Multi Spell - Garrison Intro (Walk to Garrison)"] = {
160856,
},
["Summon Yrel 001 (Walk to Garrison)"] = {
160857,
},
["Ghiandola Acida"] = {
160858,
},
["Summon Khadgar 001 (Walk to Garrison)"] = {
160859,
},
["[Deprecated] Summon Khadgar 001 (Walk to Garrison) [Deprecated]"] = {
160861,
},
["Summon Cordana Felsong 001 (Walk to Garrison)"] = {
160862,
},
["Ashran Lane Aura"] = {
160866,
},
["Set Health (Uses Override Points) - Emote State: Dead"] = {
160868,
},
["Garrison Attack - Debug Event - Begin"] = {
160870,
},
["Garrison Attack - Debug Event - Start Stage 1"] = {
160871,
},
["Garrison Attack - Debug Event - Progress - Stage 1"] = {
160873,
},
["Garrison Attack - Debug Event - Progress - Stage 2"] = {
160874,
},
["Garrison - Attack - Attack Cleanup"] = {
160875,
},
["Garrison Attack - Debug Event - Progress - Stage 1 and 2"] = {
160876,
},
["Debug - Garrison - Spellbar - Attack Debug Event"] = {
160878,
},
["Scene: Intro Laser"] = {
160882,
},
["Evocazione: Quartiermastro"] = {
160891,
},
["Evocazione: Nazgrel"] = {
160892,
},
["Chain Hurl NPC Knockdown"] = {
160904,
},
["Energia di K'ara"] = {
160909,
},
["Deposito Legna"] = {
160910,
160926,
},
["Parola Divina: Barriera"] = {
160912,
160993,
},
["Girocottero di Thaelin"] = {
160913,
160975,
},
["Banchetto Salmastro"] = {
160914,
173979,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Alliance 01"] = {
160919,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Alliance 01"] = {
160920,
},
["A Choice to Make: Choice - Stables/Workshop - Alliance"] = {
160921,
},
["Restituzione Valuta dell'Alleanza di Ashran"] = {
160922,
},
["Operation: Surprise Party: Copter Mini-Explosion"] = {
160923,
},
["Play Scene: End Camera"] = {
160931,
},
["Cancel Weather (Rainstorm, Snowstorm)"] = {
160934,
},
["Energia di K'aara"] = {
160936,
},
["Despawn All Summons (Garrison Intro Only)"] = {
160938,
},
["Dramatic Player Death"] = {
160939,
},
["Operation: Surprise Party: Thaelin's Copter Crash"] = {
160940,
},
["Seguace: Dagg"] = {
160946,
},
["Seguace: Qiana Lunascura"] = {
160947,
},
["Altoforno"] = {
160950,
177056,
375510,
},
["Seguace: Olin Manto Ombroso"] = {
160951,
},
["Scudo di Yrel"] = {
160955,
},
["Yrel's Glowy Aura"] = {
160956,
},
["Bistecca di Elekk"] = {
160958,
},
["Prosciutto dei Roccianera"] = {
160962,
},
["Talbuk Scottato in Padella"] = {
160966,
},
["Brasato di Bestia dei Fiumi"] = {
160968,
},
["Frittelle di Rylak"] = {
160969,
},
["Player Health Tracker - MRN"] = {
160970,
167855,
},
["Salsicce di Mammuceronte"] = {
160971,
},
["Essenza di K'ara"] = {
160972,
160974,
},
["Scorpione al Vapore"] = {
160973,
},
["Ladro d'Uova"] = {
160977,
161770,
},
["Anguilla alla Griglia"] = {
160978,
},
["Zuppa di Storione"] = {
160979,
},
["Crocchette di Eleotride Grasso"] = {
160981,
},
["Calamari Flambé"] = {
160982,
},
["Zuppa di Pescecauto"] = {
160983,
},
["Spadellata di Talador"] = {
160984,
},
["Barbecue dei Roccianera"] = {
160986,
},
["Zuppa Gelata"] = {
160987,
},
["Eleotride Ripieno"] = {
160989,
},
["Avvistatori Arcani"] = {
160990,
193936,
},
["Sfida!"] = {
160991,
192120,
192121,
},
["Contendente dell'Arena"] = {
160992,
},
["Avvistatore Arcano"] = {
160995,
161025,
161057,
161063,
161064,
193931,
193932,
193933,
193934,
193935,
382102,
401088,
},
["Frittelle di Calamari"] = {
160999,
},
["Guazzetto di Gorgrond"] = {
161000,
},
["Brodo di Pinnamozza"] = {
161001,
},
["Pinnamozza alla Griglia"] = {
161002,
},
["Throw Egg On Ground"] = {
161005,
},
["Portal Visual"] = {
161007,
189614,
189637,
189668,
190813,
202178,
232277,
232744,
233165,
235390,
235448,
246447,
446146,
},
["Illusione dell'Alleanza"] = {
161008,
},
["Utilizzo Torretta"] = {
161012,
165324,
},
["Illusione dell'Orda"] = {
161013,
},
["Mo'mor Might Know: Rappelling Rope - Down"] = {
161016,
},
["Mo'mor Might Know: Rappelling Rope Beam"] = {
161018,
},
["Garrison - Event - Danger - Gather at Garrison Owner"] = {
161019,
},
["Cosmetic - Slap"] = {
161022,
},
["Play!"] = {
161023,
},
["Play Scene: Ga'nar Arrives at Beach [Flag Quest]"] = {
161024,
},
["Pergamene di Percy"] = {
161028,
},
["Vincolato dal Sangue"] = {
161029,
161030,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["Presenza di K'ara"] = {
161032,
},
["Kill Credit - Shadowmoon Valley 6.0 - Garrison Intro - Establish you Garrison"] = {
161033,
},
["Scale"] = {
161037,
},
["Difesa di K'ara"] = {
161045,
161048,
161154,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Granata dei Roccianera"] = {
161060,
161062,
161073,
161150,
161153,
163539,
163742,
},
["Pergamene di Reshad"] = {
161061,
},
["Evocazione: Cordana"] = {
161065,
163448,
},
["Maladaar/Liadrin Credit"] = {
161066,
},
["The Others: Summon Caregiver Felaani"] = {
161067,
},
["The Others: Summon Isel"] = {
161068,
},
["Exploding Door Stalker"] = {
161070,
},
["Play Scene: End Orcs"] = {
161071,
},
["Animus Frenetico"] = {
161072,
193804,
},
["Alliance Summon Aura"] = {
161074,
},
["Maladaar Summon Aura"] = {
161075,
},
["[INTERNAL] - Destroy Supply Crate"] = {
161076,
},
["Cave Escort Credit"] = {
161078,
},
["Swirling Vortex Restriction Aura"] = {
161079,
},
["Operation: Just Arrowhead - Rangari Arrow Summon Controller"] = {
161081,
},
["Operation: Just Arrowhead - Summon Rangari Arrow Bunny"] = {
161082,
},
["Operation: Just Arrowhead - Rangari Arrow Kill Shot 01"] = {
161083,
},
["Operation: Just Arrowhead - Rangari Arrow Kill Shot 02"] = {
161084,
},
["Scene: Eggtender Thanks"] = {
161086,
},
["Piano B!"] = {
161091,
163927,
163929,
163930,
},
["Aggressione Sregolata"] = {
161092,
},
["Fessura Arcana"] = {
161096,
388537,
388545,
388546,
388547,
388651,
388653,
454314,
},
["Richiamo dalla Grande Oscurità"] = {
161097,
161098,
389478,
},
["Manifestazione Instabile"] = {
161099,
},
["Aspirazione Arcana"] = {
161101,
224934,
225300,
225304,
227073,
227074,
227075,
227590,
1228100,
1228103,
1231540,
1231543,
1269151,
1269162,
},
["Yrel Escort Credit"] = {
161107,
},
["Yrel Summon Aura"] = {
161109,
},
["Trionfo di K'ara"] = {
161114,
161115,
161116,
161130,
161138,
161151,
},
["Clear Arena Stands"] = {
161118,
},
["Keli'dan FX Scene"] = {
161119,
},
["Viltocco della Paura"] = {
161122,
161124,
161134,
161137,
161139,
161416,
161429,
},
["Quest - Ironfist Harbor - Peon Carrying Supply Crate"] = {
161125,
},
["Quest - Ironfist Harbor - Peon Drop Supply Crate"] = {
161126,
},
["The Others: Summon Hansel Heavyhands"] = {
161127,
},
["Piccolo Pinnamozza Falciforme"] = {
161131,
},
["Elisir della Lucidità"] = {
161135,
},
["Distruzione Elisir della Divinità"] = {
161136,
},
["Maladaar and Yrel Leave"] = {
161140,
},
["Play Scene: Epilogue"] = {
161144,
},
["Stand Variation 1 (Medium Priority Anim Kit)"] = {
161149,
},
["Hanz & Franz Doors, Open and loop Opened"] = {
161155,
},
["Testata Suina"] = {
161158,
},
["Munizioni dei Roccianera"] = {
161159,
167709,
167716,
167721,
462036,
},
["Charge Finder"] = {
161160,
},
["Evocazione: Olin"] = {
161166,
},
["Evocazione: Liadrin"] = {
161167,
},
["Horde Summon Aura"] = {
161168,
},
["Liadrin Summon Aura"] = {
161169,
},
["Shields Down!: Arkonite Shield - Play Scene"] = {
161171,
},
["Liadrin and Yrel Leave"] = {
161183,
},
["Shields Down!: Quest Accept 01"] = {
161185,
},
["Shields Down!: Quest Accept 02"] = {
161186,
},
["Shields Down!: Quest Accept 03"] = {
161190,
},
["Scatto dello Zefiro"] = {
161191,
161193,
161357,
161428,
161439,
},
["Summon Timothy Leens (Complete Menace in the Mine)"] = {
161194,
},
["Missile Test"] = {
161195,
},
["Detonazione dalla Torretta"] = {
161198,
161500,
277621,
},
["Ossessione Debilitante"] = {
161199,
161200,
177660,
},
["Saberon Prisoners - Interaction Spell"] = {
161201,
},
["Vortice Squarciante"] = {
161206,
},
["Siero di Vilsangue"] = {
161207,
161209,
161210,
161233,
161235,
161288,
},
["Raggio a Catena"] = {
161208,
161271,
164630,
164631,
165259,
165272,
165680,
165681,
165682,
165683,
166827,
166830,
166971,
167113,
167400,
167484,
167485,
167486,
167487,
167501,
167502,
167504,
167505,
167595,
167598,
167599,
167600,
167602,
167603,
167604,
167607,
167609,
167725,
167726,
184284,
184286,
184287,
184288,
218596,
219071,
226422,
271989,
306749,
312374,
312424,
321769,
321771,
329912,
329914,
329915,
334531,
340119,
346558,
},
["Incantamento della Guarnigione"] = {
161211,
},
["Evocazione: Minatore 001"] = {
161213,
},
["Evocazione: Minatore 002"] = {
161214,
},
["Evocazione: Minatore 003"] = {
161215,
},
["Trigger Multi Spell - Miners enter the cave"] = {
161216,
},
["Parola Divina: Effetto Barriera"] = {
161217,
},
["Maul Meaty Explosion 01"] = {
161219,
},
["Maul Meaty Explosion 02"] = {
161221,
},
["Pinnamozza Falciforme"] = {
161225,
},
["Enorme Pinnamozza Falciforme"] = {
161226,
},
["Maul Meaty Explosion 03"] = {
161227,
},
["Evocazione: Hedontron"] = {
161228,
161285,
},
["Piccolo Pescecauto Sdentato"] = {
161230,
},
["Piccolo Storione di Lago Cieco"] = {
161231,
},
["Piccolo Eleotride Grasso"] = {
161232,
},
["Piccola Ammonite del Fuoco"] = {
161234,
},
["Tagli Squarcianti"] = {
161236,
161239,
161243,
161298,
161309,
162910,
168184,
},
["Piccolo Scorpione di Mare"] = {
161237,
},
["Debug - Garrison - Create Townie, Male, Orc"] = {
161240,
},
["Piccola Anguilla Abissale delle Profondità"] = {
161241,
},
["Area 1"] = {
161244,
},
["Area 2"] = {
161245,
},
["Area 3"] = {
161246,
},
["Area 4"] = {
161247,
},
["Area 5"] = {
161248,
},
["Area 6"] = {
161249,
},
["Marchio della Nullificazione"] = {
161252,
172886,
},
["Piccola Frustaliana Nera"] = {
161261,
},
["Inseguitore dell'Alito di Fuoco"] = {
161262,
},
["[PH] Test"] = {
161265,
},
["Frustaliana Nera"] = {
161266,
},
["Anguilla Abissale delle Profondità"] = {
161267,
},
["Scorpione di Mare"] = {
161269,
},
["Ammonite del Fuoco"] = {
161270,
},
["Storione di Lago Cieco"] = {
161272,
},
["Eleotride"] = {
161273,
},
["Pescecauto Sdentato"] = {
161274,
},
["Enorme Frustaliana Nera"] = {
161275,
},
["Enorme Anguilla Abissale delle Profondità"] = {
161276,
},
["Enorme Scorpione di Mare"] = {
161277,
},
["Enorme Ammonite del Fuoco"] = {
161279,
},
["Evocazione: Bazwix"] = {
161280,
161432,
},
["Enorme Storione di Lago Cieco"] = {
161281,
},
["Enorme Eleotride Grasso"] = {
161283,
},
["Enorme Pescecauto Sdentato"] = {
161284,
},
["Caduta dal Frecciacupa"] = {
161289,
178486,
},
["Fiamma di Blutenebra"] = {
161291,
},
["Determinazione di Faglia"] = {
161292,
},
["Rabbia di Spaccaferro"] = {
161293,
},
["Rapidità di Zannacrudele"] = {
161294,
},
["Glitterwing Cosmetics"] = {
161296,
},
["Sputo Impattante"] = {
161299,
161304,
161305,
},
["Catena del Palo"] = {
161300,
},
["Sputo Appiccicoso"] = {
161308,
161310,
161311,
161314,
316361,
396819,
},
["Sputo Melmoso"] = {
161315,
161316,
161317,
161319,
161321,
161322,
1291993,
1291999,
1292005,
},
["Cosmetic Flamethrower"] = {
161320,
},
["Sputo Esplosivo"] = {
161323,
161324,
161325,
161327,
},
["Garrison - Orc Male - Carrying Lumber"] = {
161329,
},
["Sputo Fertile"] = {
161336,
161342,
161344,
},
["Salto al Secondo Piano"] = {
161347,
},
["Salto al Terzo Piano"] = {
161348,
},
["Spruzzo Naturale"] = {
161349,
161350,
},
["Apertura Gabbia di Morketh"] = {
161352,
},
["Seguace: Lantresor della Lama"] = {
161361,
},
["Sterminio"] = {
161362,
196142,
203649,
329107,
332603,
332609,
441378,
441416,
441424,
441426,
447954,
},
["Garrison - Attack -  Leadership (Reinforcements) Bar - Alliance"] = {
161374,
},
["Garrison - Attack - Reinforcements Bar - Branch"] = {
161375,
},
["Generic - Spawn Alpha (50%)"] = {
161396,
},
["Pistola S.N.U.R.F."] = {
161398,
},
["Scambio"] = {
161399,
313774,
1255971,
1264545,
1266608,
1293357,
},
["Creazione Progetto della Guarnigione: Alchimia, Livello 1"] = {
161400,
164105,
},
["Creazione Progetto della Guarnigione: Forgiatura, Livello 1"] = {
161401,
},
["Creazione Progetto della Guarnigione: Oreficeria, Livello 1"] = {
161402,
},
["Creazione Progetto della Guarnigione: Runografia, Livello 1"] = {
161403,
},
["Creazione Progetto della Guarnigione: Sartoria, Livello 1"] = {
161404,
},
["Creazione Progetto della Guarnigione: Incantamento, Livello 1"] = {
161405,
},
["Creazione Progetto della Guarnigione: Conciatura, Livello 1"] = {
161407,
},
["Creazione Progetto della Guarnigione: Ingegneria, Livello 1"] = {
161408,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
