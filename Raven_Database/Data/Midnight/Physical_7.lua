local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Candle Sanctuary"] = {
428225,
},
["Scars of Suffering"] = {
428232,
},
["Exhaust Vents"] = {
428239,
429467,
445541,
471583,
},
["Demon Hide"] = {
428241,
432671,
},
["[DNT] Summon Scalding Mornbrew Keg"] = {
428244,
},
["[DNT] Hide Me"] = {
428249,
},
["[DNT] Slippery Missiles"] = {
428253,
428254,
430357,
},
["Arsenal: Dreakbreaker's Spiked Hammer"] = {
428259,
},
["Underhanded Track-tics"] = {
428268,
429138,
442334,
},
["Woven Resonance"] = {
428273,
},
["Reset Seedplanting Diminishing Returns"] = {
428280,
},
["Self - Reset Seedplanting Diminishing Returns"] = {
428282,
},
["Tutorial - Started Q02 [DNT]"] = {
428284,
},
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
},
["Optimize Build"] = {
428292,
},
["Trident Flurry"] = {
428293,
428294,
},
["[DNT] Spellvis for Djaradin - Broken Torch 01"] = {
428295,
},
["[DNT] Spellvis for Djaradin - Bloody Mug"] = {
428296,
},
["Dynamite Cosmetic [DNT]"] = {
428298,
},
["[DNT] Spellvis for Djaradin - Ancient Bolt 01"] = {
428299,
},
["[DNT] Spellvis for Djaradin - Deteriorated Banner 01"] = {
428300,
},
["[DNT] Spellvis for Djaradin - Brittle Leather 01"] = {
428303,
},
["[DNT] Spellvis for Djaradin - Dessicated Scroll 01"] = {
428307,
},
["[DNT] Spellvis for Djaradin - Necklace 01"] = {
428310,
},
["[DNT] Spellvis for Djaradin - Amulet 01"] = {
428312,
},
["Accompanied by Vyranoth Cancel  [dnt]"] = {
428314,
},
["[DNT] Spellvis for Djaradin - Trinket 01"] = {
428317,
},
["[DNT] Leper Gnomes Scenario Marker"] = {
428320,
},
["[DNT] Cancel Order Up"] = {
428325,
},
["[DND] Altar Spawn In Effect"] = {
428330,
},
["Summon Leper Gnomes"] = {
428333,
428335,
},
["[DNT] Scene: Play Placeholder"] = {
428340,
465231,
473863,
1213938,
1216165,
},
["Summon Ink Boss"] = {
428346,
428347,
428348,
428349,
428356,
428357,
428590,
},
["Fel Invocation"] = {
428351,
},
["[DNT] Send O.D.I.E. Find Crown"] = {
428368,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 10+ Seconds (DTM)"] = {
428369,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 5+ Seconds (DTM)"] = {
428370,
},
["[DNT] Kill Credit: Departure Witnessed"] = {
428371,
},
["[DNT] Tour Credit"] = {
428372,
},
["Focused Tempest"] = {
428375,
},
["Punt!"] = {
428378,
428386,
428418,
430631,
430632,
443826,
454564,
460648,
1214313,
1214314,
1223347,
1223407,
1243709,
1249062,
1249063,
1250046,
1250047,
1252951,
1252977,
1253089,
1292522,
1330890,
},
["Kill Credit to Tap List - Prophet [DNT]"] = {
428385,
},
["Terrifying Pace"] = {
428387,
428389,
},
["Prepare to Trigger FBB [DNT]"] = {
428390,
},
["Generic - Cannot Follow Player"] = {
428391,
},
["Spiteful Reconstitution"] = {
428394,
},
["Blooming"] = {
428398,
1246343,
},
["Blotting Barrage"] = {
428399,
428401,
428406,
428407,
},
["Channel: Ancient Channel Green Magic [DNT]"] = {
428408,
},
["Summon Treasure"] = {
428411,
428432,
430742,
433657,
433661,
452835,
452851,
452852,
462631,
462632,
465330,
469206,
469335,
1213906,
1213907,
1213908,
1213909,
1216180,
1216854,
1217086,
1217428,
1238068,
1247231,
1247232,
1247238,
1247239,
1247240,
1247241,
1247242,
1247243,
1247245,
1247246,
1247248,
1257001,
1257002,
1259133,
1259134,
1259272,
1271461,
1278145,
1278146,
1280878,
1286133,
1294167,
1294169,
1298265,
1299575,
1309593,
1309594,
1309622,
1309623,
1309809,
1314035,
1317775,
1320397,
1322662,
1322663,
1322664,
1322665,
1322666,
},
["It's Pummeling Time!"] = {
428412,
},
["Fizz Buzz"] = {
428413,
428414,
},
["Vision of the Auchenai"] = {
428417,
430922,
},
["[DNT] Research - Site 02 - Aura"] = {
428419,
},
["Gone Fishing"] = {
428420,
},
["[DNT] Cancel Fishing"] = {
428421,
},
["[DNT] Goggles"] = {
428422,
},
["Maladaar Teleport [DNT]"] = {
428436,
},
["Rope Bindings - Akuda [DNT]"] = {
428443,
},
["[DNT] Pumpkin Ping"] = {
428445,
},
["Spawn Spell - Unique Find Bunny [DNT]"] = {
428446,
},
["Rope Bindings - Otharia [DNT]"] = {
428447,
},
["[DNT] Get Plagued"] = {
428449,
},
["Cancel All Candles [DNT]"] = {
428467,
430876,
},
["Wind Tunnel Visual [DNT]"] = {
428475,
},
["Wind Cower Visual [DNT]"] = {
428476,
},
["Lucid Vulnerability"] = {
428479,
},
["Exhilarating Execution"] = {
428486,
428487,
428488,
},
["Chaotic Disposition"] = {
428492,
},
["[DNT] Rose Buff"] = {
428494,
},
["[DNT] Teleport to Scenario"] = {
428496,
433190,
465496,
},
["Blazing Crescendo"] = {
428519,
428520,
},
["Ingredient A Visual"] = {
428509,
},
["Ingredient B Visual"] = {
428511,
},
["Ingredient C Visual"] = {
428512,
},
["Ingredient D Visual"] = {
428513,
},
["Diabolic Ritual"] = {
428514,
},
["Cloven Souls"] = {
428517,
},
["Secrets of the Coven"] = {
428518,
},
["Shadow Aura (DNT)"] = {
428529,
},
["Cleanup After Cutscene TPT [DNT]"] = {
428534,
},
["Combat Checker"] = {
428539,
437423,
1249144,
},
["Harmonizing"] = {
456491,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
},
["Tremorsense"] = {
428546,
428551,
429264,
429276,
431696,
},
["Scrap Cube"] = {
428547,
428555,
},
["[DNT] Teleport Out of Scenario Completed"] = {
428550,
},
["Cancel Fire Totem [DNT]"] = {
428552,
},
["[DNT] RP Scene"] = {
428554,
1281314,
1282065,
},
["Illuminated Sigils"] = {
428557,
428595,
},
["Tiki Mask Visual"] = {
428559,
},
["Launch Feast"] = {
428562,
},
["Launch Hunt"] = {
428573,
},
["Launch Siege"] = {
428574,
},
["Launch WQ"] = {
428575,
},
["Launch Vaults"] = {
428576,
},
["Launch Researchers"] = {
428578,
},
["Launch Sniffenseeking"] = {
428579,
},
["Launch Suffusion"] = {
428580,
},
["Launch Time Rift"] = {
428581,
},
["Launch Dreamsurge"] = {
428582,
},
["Launch Superbloom"] = {
428583,
},
["Launch Emerald Bounty"] = {
428584,
},
["[DNT] Green Hills Scenario Marker"] = {
428585,
},
["Fel Spreader Decal [DNT]"] = {
428586,
},
["Echo of Nihilam"] = {
428587,
},
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["Attack2H>CombatWound - interruptable"] = {
428593,
},
["Deluge of Filth"] = {
428594,
428617,
428619,
428632,
},
["Launch Fallback"] = {
428599,
449866,
},
["Ascending Flame"] = {
428603,
},
["Live by the Glaive"] = {
428607,
428608,
},
["[DNT] Hold Camera"] = {
428614,
471546,
},
["Encroaching Growth Beam"] = {
428624,
},
["Stormrider Ping <DNT>"] = {
428630,
},
["[DNT] Giant Robo Rust"] = {
428635,
},
["Wearing Rush'kah"] = {
428638,
448177,
},
["Comforted"] = {
428643,
},
["Exit the Halls of Awakening"] = {
428649,
},
["Chocolate Frenzy"] = {
428653,
},
["Cancel All Holding Ingredient Auras [DNT]"] = {
428662,
},
["[DNT]Cosmetic Salute"] = {
428664,
},
["Cleansing Flux"] = {
428668,
428672,
428674,
428694,
429332,
431368,
},
["[DNT] Void Zone - Creature Control - Aura - Disable Autoattack"] = {
428671,
},
["11.0 Dungeon - Kobold - Track Indicator - JZM"] = {
428678,
},
["Event if Gilneas Reclaim Q3a/b Both Accepted [DNT]"] = {
428684,
},
["Air Bubble"] = {
430239,
465541,
1306514,
1306516,
},
["The Machine Calls"] = {
428704,
},
["[DNT]Create Mini-Boss Location"] = {
428705,
1226845,
1226846,
},
["Group Visible [DNT]"] = {
428712,
},
["[DNT]Kagan Dummy"] = {
428714,
},
["Objective 1 - Step 3 Event [DNT]"] = {
428719,
},
["Weed Ring"] = {
428725,
},
["Objective 2- Step 3 Event [DNT]"] = {
428727,
},
["Weed Ring Attacker Ping"] = {
428729,
},
["Harmony of the Grove"] = {
428731,
428735,
428737,
},
["Ensemble: Heritage of the Draenei"] = {
1270287,
},
["Ensemble: Additional Tokens of Telhamat"] = {
428742,
},
["Ensemble: Additional Tokens of Lost Embaari"] = {
428744,
},
["Ensemble: Endurance of Temple Telhamat"] = {
428745,
},
["Flamespawn"] = {
428748,
428749,
},
["[DNT] Ahh, Bees!"] = {
428752,
},
["[DNT] Druid Owl RP Ability"] = {
428757,
},
["Port [DNT]"] = {
428759,
},
["Mount Block"] = {
428760,
},
["Feather Bomb"] = {
428766,
},
["Aiding the Accord Accepted"] = {
428772,
},
["Uninteractible Dummy Spell"] = {
428777,
428778,
},
["Rescued Whelp"] = {
428781,
},
["Archaeology Supplies"] = {
428790,
},
["Cancel Carrying Supplies [DNT]"] = {
428798,
},
["[DNT]Forge Cosmetic Missile"] = {
428800,
},
["Purified [DNT]"] = {
428808,
},
["Dancing Dreamtalon Kits Summon 2 NE[DNT]"] = {
428810,
},
["Dancing Dreamtalon Kits Summon 3 NW[DNT]"] = {
428811,
},
["Purifier Death [DNT]"] = {
428812,
},
["Dancing Dreamtalons"] = {
428814,
428883,
},
["Generic Hint"] = {
428821,
},
["Verdant Eruption"] = {
428822,
428823,
428825,
},
["Dancing Dreamtalon Kits Summon 1 N[DNT]"] = {
428824,
},
["[DNT]Make the Kits Dance"] = {
428833,
},
["[DNT] Licking Salt"] = {
428835,
},
["[DNT] Superbloom Dome Area Trigger Visual"] = {
428862,
},
["Dancing Dreamtalon Kits Summon 1 N BUNNY"] = {
428867,
},
["Activate Ventilation"] = {
428871,
428877,
},
["[DNT]Dreamtalon Kit 1 Maintain"] = {
428873,
},
["[DNT]Dreamtalon Kit 2 Maintain"] = {
428874,
},
["[DNT]Dreamtalon Kit 3 Maintain"] = {
428876,
},
["[DNT] Summon Tiger"] = {
428882,
},
["Shard Storm"] = {
428884,
},
["Artifact Delivery for Zenata!"] = {
428891,
},
["Stonebreaker Strike"] = {
428894,
},
["Ashen Devastation"] = {
428896,
},
["Forsaken Attack [DNT]"] = {
428897,
},
["Sprouting Dreamtrove"] = {
428903,
},
["Budding Dreamtrove"] = {
428905,
},
["Blossoming Dreamtrove"] = {
428906,
},
["Auctioned Page"] = {
428910,
},
["Soul-Etched Circles"] = {
428911,
},
["[DNT] Apply Costume"] = {
428923,
471666,
},
["Clenching Tentacles"] = {
428926,
428939,
428942,
},
["Bulk Auctioneering"] = {
428928,
428978,
428981,
},
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["Malfunctioning Safety Rope"] = {
428947,
},
["Vibrant Flourish"] = {
428948,
428949,
},
["Zenata Delivery Conversationn [DNT]"] = {
428950,
},
["Waxbeard Kill Taunt [DNT]"] = {
428953,
},
["Darkflame Shades"] = {
428954,
430441,
},
["[DNT] Sprucecrown Beam"] = {
428955,
},
["Molten Gauntlet"] = {
428962,
428963,
},
["Shadow Gauntlet"] = {
428965,
428966,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 0.75, Up 0.2) - Pets"] = {
428975,
},
["[DNT] Force Walk"] = {
428976,
},
["Vicious Thicket"] = {
428987,
428992,
},
["Elemental Death [DNT]"] = {
428990,
},
["Loot Page"] = {
429004,
},
["Presence of Change"] = {
429015,
},
["Candle Disperse"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
},
["Portal to Central Encampment"] = {
429034,
},
["Stormflurry Totem"] = {
429036,
429037,
},
["Stun Visuals - Cloudsong [DNT]"] = {
429042,
},
["Raining Darkness"] = {
429046,
429047,
},
["Plucky Duckling"] = {
429053,
},
["Wild Duckling"] = {
429055,
},
["Endmite"] = {
429058,
},
["Delay for Stun Visuals - Cloudsong [DNT]"] = {
429059,
},
["[DNT] Fiery Entrance"] = {
429060,
429065,
},
["Transform Invisible [DNT]"] = {
429061,
1281991,
},
["Concentrated Foliage"] = {
429062,
},
["Leyhart"] = {
429064,
},
["Relieving Frustration"] = {
429066,
},
["Fol'ya Pup"] = {
429068,
},
["Sapnibbler"] = {
429070,
},
["Molten Stone Barrier"] = {
429071,
},
["Annihilan's Bellow"] = {
429072,
},
["Scarlapod"] = {
429073,
},
["Cobbleshell"] = {
429074,
},
["[DNT] Threat Assignment"] = {
429076,
},
["Stun Visuals - Gnarlroot [DNT]"] = {
429080,
},
["Mueh'zala Aura"] = {
429081,
},
["Delay for Stun Visuals - Gnarlroot [DNT]"] = {
429082,
},
["Stun Visuals - Elderbranch [DNT]"] = {
429084,
},
["Delay for Stun Visuals - Elderbranch [DNT]"] = {
429085,
},
["Reset Trigger"] = {
429089,
},
["It's Gonna Blow! [DNT]"] = {
429095,
429096,
},
["[DNT] Invis Vision"] = {
429097,
473228,
},
["Lukou Aura (DNT)"] = {
429100,
},
["Master Zone Scenario Controller"] = {
429102,
445299,
450755,
},
["Master Zone Scenario Advance"] = {
429104,
445296,
450753,
},
["Lumbering Slam"] = {
429108,
429180,
},
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["Master Zone Scenario Shutdown"] = {
429112,
445298,
450751,
},
["Infernal Vitality"] = {
429115,
},
["[DNT] Periodic Scaling Spawn"] = {
429126,
429371,
429464,
429471,
432097,
432336,
432337,
432342,
433320,
433393,
433394,
436164,
436165,
436166,
436167,
440109,
440110,
440111,
440112,
445775,
445888,
463177,
464057,
1218296,
1234204,
1234205,
1234206,
1234207,
1237383,
},
["[DNT] Summon Envoy Spirit"] = {
429129,
},
["Infernal Bulwark"] = {
429130,
},
["Fire Barrage"] = {
1287790,
1287791,
},
["Concentrated Sophic Vellum"] = {
429239,
},
["Glyph of the Lunar Chameleon"] = {
429140,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["Summon Wyrmtongue Peddler"] = {
429181,
},
["[DNT] Blazing Soul"] = {
429185,
},
["[DNT] Normal Loot"] = {
429186,
},
["[DNT] Elite Loot"] = {
429187,
},
["[DNT] Rare Elite Loot"] = {
429188,
},
["[DNT] Zone Boss Loot"] = {
429189,
463134,
463142,
},
["Romantic Sunset"] = {
429190,
},
["Maintain Romantic Sunset"] = {
429191,
},
["Fireflies at Midnight"] = {
429192,
},
["[DNT] Ram Brother Butting"] = {
429193,
},
["Maintain Fireflies at Midnight"] = {
429194,
},
["Maintain Rainstorm"] = {
429197,
},
["Dancer Lukou Aura (DNT)"] = {
429203,
},
["Invisible Channel Beam [DNT]"] = {
429205,
},
["[DNT] Witness Ram Brothers Reunited"] = {
429208,
},
["Champion of the Glaive"] = {
429211,
},
["[DNT] Sound Smoketest Beam"] = {
429220,
},
["Tinkmaster's Shield"] = {
429231,
429232,
},
["Unbound Order(Other, Self)"] = {
429235,
},
["Primal Genesis"] = {
429246,
},
["Found Special Rock [DNT]"] = {
429253,
},
["Aqueous Dowsing"] = {
429648,
429649,
429650,
},
["[DNT] Local Stories Quest Unlock"] = {
429258,
},
["Aqueous Enrichment"] = {
429262,
},
["Heeeelllp!!!"] = {
429266,
},
["Xeri'tac's Defense"] = {
429268,
429594,
429595,
},
["[DNT] Portal Active"] = {
429269,
},
["Ancient Resurgence"] = {
429272,
},
["Portal to Vashj'ir"] = {
429274,
},
["Brutalized"] = {
429277,
},
["Thick Ground"] = {
429279,
},
["Gnarlroot Name Change [DNT]"] = {
429285,
},
["Elderbranch Name Change [DNT]"] = {
429287,
},
["Cloudsong Name Change [DNT]"] = {
429289,
},
["Artifact Delivery for Roska!"] = {
429291,
},
["Artifact Delivery for Nirobin!"] = {
429293,
},
["Nirobin Delivery Conversation [DNT]"] = {
429294,
},
["Lone Wolf's Courage"] = {
429296,
},
["Roska Delivery Conversation [DNT]"] = {
429299,
},
["Portal to Drustvar"] = {
429302,
},
["Portal to The Timeways"] = {
429322,
},
["Clear Leatherworking Auras"] = {
429331,
},
["Clear Enchanting Auras"] = {
429333,
},
["Clear Inscription Auras"] = {
429334,
},
["Remove Dodge and Parry"] = {
429342,
},
["Gilgoblin Cosmetics"] = {
429345,
},
["Return to Default Cosmetic"] = {
429362,
},
["Undergeared Memories"] = {
429376,
},
["[DNT] Hitch"] = {
429392,
},
["[DNT] Heart Visual Aura"] = {
429395,
429397,
},
["[DNT] Heart Visual"] = {
429396,
},
["Grove's Inspiration"] = {
429402,
},
["[DNT] Defias Bandanas++"] = {
429403,
},
["Axe Boomerang"] = {
429411,
429413,
},
["Potent Enchantments"] = {
429420,
},
["Lone Wolf's Insight"] = {
429424,
},
["Earth Burst Totem"] = {
429427,
},
["Not Used"] = {
455992,
},
["Blooming Infusion"] = {
429433,
429438,
429474,
},
["The Search for Knowledge!"] = {
429461,
},
["[DNT] Defias Bandanas Quest Activate"] = {
429463,
},
["[DNT] Any Quest Completed"] = {
429466,
},
["Nightmare Stab"] = {
429476,
},
["Squash Hook"] = {
429481,
442382,
},
["[DNT] Alliance Approach Harbor"] = {
429482,
},
["Korgran stealthing to cave"] = {
429484,
},
["Fire Conversation [DNT]"] = {
429486,
429915,
429923,
},
["Shove Rocks"] = {
429488,
},
["Squash Pulled"] = {
429489,
},
["Pile of Rubble"] = {
429490,
429494,
429495,
},
["[DNT] Devour Essence"] = {
429492,
},
["Teleport to Rubble [DNT]"] = {
429500,
440763,
},
["Rubble Pile Backup [DNT]"] = {
429502,
},
["Clear Rubble [DNT]"] = {
429506,
429508,
},
["Theater Troupe: OPT-IN Aura [DNT]"] = {
429507,
},
["Reset Auras [DNT]"] = {
429509,
453362,
},
["[DNT] Spellvis for Shovel 01"] = {
429510,
},
["Rock Eject [DNT]"] = {
429512,
},
["[DNT] Spellvis for Blacksmith Hammer 02"] = {
429513,
},
["Rubble Despawn [DNT]"] = {
429514,
},
["[DNT] Spellvis for Test Tube 02"] = {
429515,
},
["[DNT] Question Mark"] = {
429516,
},
["Summon Shadow-Sour Mite"] = {
429517,
429518,
},
["Lunar Calling"] = {
1253852,
},
["Korgran walks back home"] = {
429527,
},
["[DNT] Gold Dust++"] = {
429534,
},
["[DNT] Love Letters++"] = {
429535,
},
["Censoring Gear"] = {
452897,
},
["[DNT] Love Letter"] = {
429554,
},
["Energize Lodestone"] = {
429555,
},
["Stompin' Shoes"] = {
429558,
},
["Gear Area Trigger"] = {
429562,
429564,
429574,
},
["Orange Con!"] = {
429569,
429885,
},
["[DNT] Gold Dust Quest Activate"] = {
429571,
},
["[DNT] Love Letters Quest Activate"] = {
429572,
},
["Heavy Swing"] = {
429576,
},
["10.7 - promo - WAR Machine - Foil Heal up"] = {
429577,
},
["Abyssal Dominion"] = {
429581,
},
["[DNT] Sleepy Sheep Zzzs"] = {
429584,
},
["[DNT] Spellvis for Drakonid Spoon 01"] = {
429585,
},
["[DNT] Spellvis for Drakonid Brush 02"] = {
429587,
},
["[DNT] Spellvis for Garden Shovel 02"] = {
429590,
},
["[DNT] Spellvis for Blacksmith Tongs 01"] = {
429591,
},
["[DNT] Summon Faerin and Anduin"] = {
429605,
},
["[DNT]Beetle Pen Rewards Medium"] = {
429606,
},
["[DNT] Summon Faerin"] = {
429609,
},
["[DNT] Relaxed Sit with Drink"] = {
429612,
430464,
},
["Impending Loom"] = {
429615,
429681,
429682,
429684,
},
["Hex Totem"] = {
429622,
},
["Colossal Might"] = {
429634,
440989,
},
["Dominance of the Colossus"] = {
429636,
},
["Martial Expert"] = {
429638,
},
["Boneshaker"] = {
429639,
458480,
},
["Tide of Battle"] = {
429641,
},
["Mountain of Muscle and Scars"] = {
429642,
},
["Steamroller"] = {
429643,
},
["No Stranger to Pain"] = {
429644,
},
["Might Begets Might"] = {
429645,
},
["Mighty Lungs"] = {
429646,
},
["Practiced Strikes"] = {
429647,
},
["[DNT] Cancel Summon Faerin and Anduin"] = {
429653,
},
["[DNT]Award Currency 500 Beetle"] = {
429665,
},
["[DNT] Loom Node"] = {
429669,
},
["Candle Flame"] = {
429670,
429675,
429706,
},
["[DNT] Near a City Guard"] = {
429689,
},
["Cold Coffee"] = {
429691,
},
["[DNT] Marker Aura - Searing Gorge"] = {
429693,
},
["Theater Event [NNF]"] = {
429698,
},
["[DNT] Void Zone - Ranged Attacker Behavior Area Trigger Aura"] = {
429703,
},
["[DNT]Snail Go Home Ping"] = {
429705,
},
["[DNT] Void Zone - Ranged Attacker Flee Aura"] = {
429708,
},
["Forming Flames"] = {
429710,
},
["Master Zone Scenario Pre-Event Boss + Advertising"] = {
429715,
445297,
450750,
},
["Kobold Jump"] = {
429717,
429718,
429727,
},
["Void Bash"] = {
1264581,
1271976,
1272295,
},
["[DNT] Void Zone Creature Init"] = {
429738,
},
["Remy"] = {
429739,
451914,
},
["Charged Crystal"] = {
429744,
432902,
1236135,
1236169,
1236279,
1241240,
},
["[DNT] Beetle Health Reset"] = {
429745,
},
["Jaina Channel [DNT]"] = {
429751,
429752,
},
["[DNT]Award Small Amount of Beetle Currency"] = {
429755,
},
["Earth Barrage"] = {
429776,
},
["[DNT] Summon ODIE"] = {
429786,
},
["[DNT] Trade District Aura"] = {
429789,
},
["Brass Knuckle Sandwich"] = {
429799,
},
["Brax's Brass Knuckles"] = {
429802,
},
["Survivor Credit [DNT]"] = {
429810,
},
["Void Beam [DNT]"] = {
429814,
451443,
451810,
453198,
1254308,
1263483,
},
["[DNT] 10.2.5 AA Technoscrying - WQ - Cancel Scrying Mode"] = {
429815,
},
["Riding Beetle"] = {
429816,
},
["[DNT]Egg Sac Spell Visual"] = {
429833,
},
["Memories of Teldrassil"] = {
429873,
},
["Spirit of Teldrassil"] = {
429874,
431585,
},
["Shadow Orbs"] = {
429876,
},
["Windy Gust"] = {
429877,
429879,
},
["Shake It Off"] = {
429878,
},
["Air Sanctuary"] = {
429880,
430280,
443868,
443871,
452743,
452746,
},
["Breathable Air"] = {
429881,
},
["Throw Mana Potion"] = {
429882,
429883,
},
["Initiating Research"] = {
429887,
430355,
430889,
430898,
430920,
430933,
},
["[DNT]Controller Cast See Egg Sac"] = {
429888,
},
["[DNT] Surging Growth"] = {
429891,
429981,
430575,
},
["Touch of Rancora"] = {
429893,
},
["[DNT] Mythic Feather Dest Visual"] = {
429897,
},
["Gloom of Nathreza"] = {
429899,
},
["[DNT] Ramulost Rumors Kill Credit Kiespuch"] = {
429901,
},
["Cruelty of Kerxan"] = {
429902,
},
["Flamebound"] = {
452413,
},
["Dagran Credit [DNT]"] = {
429904,
},
["[DNT] Angry Chicken - Auto Attack"] = {
429909,
},
["Using Soulstone"] = {
429911,
},
["Soulstone Visual [DNT]"] = {
429912,
},
["[DNT]Player Cast View Egg Sacs"] = {
429914,
},
["Infernal Machine"] = {
429917,
},
["[DNT] Witherbark Raptor - Auto Attack"] = {
429918,
},
["[DNT] Target Point"] = {
429922,
},
["Over Caffeinated"] = {
429924,
},
["Trogg Train!"] = {
429925,
},
["Harvest Truffle"] = {
429927,
},
["Toss Antidote"] = {
429935,
429938,
},
["Enchanted Wyrm's Awakened Crest"] = {
429945,
},
["Enchanted Aspect's Awakened Crest"] = {
429947,
},
["Enchanted Whelpling's Awakened Crest"] = {
429948,
},
["Arcane Beam [DNT]"] = {
429954,
456511,
},
["[DNT] Ramulost Rumors Kill Credit 3X"] = {
429962,
},
["[DNT] Ramulost Rumors Kill Credit Kinnisant"] = {
429963,
},
["[DNT] Ramulost Rumors Kill Credit Langan"] = {
429964,
},
["[DNT] Ramulost Rumors Kill Credit Fuoleim"] = {
429965,
},
["[DNT] Ramulost Rumors Kill Credit Tofstrun"] = {
429966,
},
["[DNT] Ramulost Rumors Kill Credit Silbarspra"] = {
429967,
},
["[DNT] Ramulost Rumors Kill Credit Buhisan"] = {
429968,
},
["[DNT] Awake"] = {
429977,
},
["[DNT]Make Beetle Animkit"] = {
429978,
},
["Dig, Beetle, Dig!"] = {
429979,
},
["[DNT] Impending Loom"] = {
429986,
430367,
430368,
430369,
430370,
430371,
430372,
},
["Wild Missiles"] = {
429992,
429993,
},
["[DNT] Mysterious Entity"] = {
429994,
},
["[DNT] Slumbering Druid"] = {
429995,
},
["Flaming Scrap"] = {
430000,
462373,
462376,
},
["Aquatic Hex"] = {
430001,
430634,
452528,
1242668,
},
["Relic Cosmetic [DNT]"] = {
430015,
},
["Shovels for Eadweard!"] = {
430028,
},
["Books for Eadweard!"] = {
430033,
},
["Spearfish"] = {
430036,
430037,
430039,
},
["Searing Screams"] = {
431887,
431888,
},
["[DNT] Talking Head"] = {
430054,
445173,
464218,
1241054,
1242029,
1245165,
},
["[DNT] Death"] = {
430106,
430158,
430290,
1219173,
1330019,
},
["Working: Using Rope [DNT]"] = {
430111,
},
["Skardyn Void Visual"] = {
430112,
},
["Attack2HL Modified: Rope Pull [DNT]"] = {
430114,
},
["Soggy Repair Kit"] = {
430115,
},
["Remote Ride"] = {
430118,
433180,
436009,
446117,
1286576,
},
["Anti-Kobyss Cannon"] = {
430119,
430137,
430162,
430176,
},
["[DNT] Challenge to Duel 2"] = {
430122,
},
["Alt Seat"] = {
430123,
},
["[DNT] Teleport to Golem Factory"] = {
430124,
},
["Entropy Shield"] = {
430125,
450628,
},
["Emergency Repair"] = {
430128,
430148,
},
["Targeted Zap"] = {
430129,
430147,
},
["[DNT] Make Durzan Exhausted"] = {
430130,
},
["[DNT] Make Durzan Unexhausted"] = {
430132,
},
["Back Up Cannon"] = {
430138,
},
["Blizzcon 2023 Footage Phase (DTM)"] = {
430143,
},
["[DNT]Lost Whelp 1 RP Line Aura"] = {
430144,
},
["[DNT] Void Zone Pirate Captain Visuals"] = {
430151,
},
["[DNT]Lost Whelp 2 RP Line Aura"] = {
430152,
},
["[DNT]Lost Whelp 3 RP Line Aura"] = {
430153,
},
["[DNT]Lost Whelp 4 RP Line Aura"] = {
430154,
},
["[DNT]Lost Whelp 5 RP Line Aura"] = {
430155,
},
["[DNT]Lost Whelp 6 RP Line Aura"] = {
430156,
},
["Conversation Aura: Talk/Point/Cheer [DNT]"] = {
430159,
},
["[DNT] Phase Start Teleport"] = {
430187,
},
["Warband Mentored Leveling"] = {
430191,
},
["Mueh'zala Ritual (DNT)"] = {
430196,
},
["[DNT] Pogg Kill Credit"] = {
430198,
},
["[DNT] Make Sheep Unexposed"] = {
430200,
},
["[DNT] Rest Fail"] = {
430201,
},
["[DNT] Rest Success"] = {
430203,
},
["Grasped"] = {
430209,
},
["Cart Control Capture Point Unit West"] = {
430216,
},
["Bubbles (DNT)"] = {
430235,
},
["[DNT] Create Box"] = {
430237,
},
["Zealous Purification"] = {
430249,
430270,
430545,
},
["Bountiful"] = {
430253,
462453,
462939,
462940,
470387,
1239024,
1246779,
1279394,
},
["Command Void"] = {
432914,
},
["Healed a Soldier [DNT]"] = {
430258,
},
["Ram Carrying Crate [DNT]"] = {
430269,
},
["Ram Pulling Wagon [DNT]"] = {
430271,
},
["[DNT] Bad Liver"] = {
430273,
},
["Frozen Emerge"] = {
430274,
},
["Arathi Healer"] = {
430281,
},
["Ensemble: Gilnean Noble's Suit"] = {
430283,
},
["[PH] Spider"] = {
430294,
430295,
430296,
430297,
},
["[DNT] Reforge Started"] = {
430300,
},
["[DNT] Slag Scatter"] = {
430304,
430305,
430306,
430307,
},
["Thaumaturgy"] = {
430315,
},
["Delves"] = {
430317,
1221194,
},
["Tier 1"] = {
430319,
448921,
461219,
1260938,
1260939,
1260940,
1286722,
},
["Tier 3"] = {
430320,
448923,
461221,
1260946,
1260947,
1260948,
1286967,
},
["Tier 4"] = {
430321,
448925,
457771,
1260950,
1260951,
1260952,
1287584,
},
["Tier 5"] = {
430322,
448926,
1260954,
1260955,
1287585,
},
["Tier 6"] = {
430323,
448927,
1260957,
1260958,
},
["[DNT] Sword Trigger - H"] = {
430326,
},
["[DNT] Hug"] = {
430328,
},
["[DNT] All Done"] = {
430329,
},
["Summon Remy"] = {
430330,
},
["[DNT] Ringing Bell - Right Hand"] = {
430337,
},
["[DNT] Pirate Jump - Grounded Tracker Aura"] = {
430338,
},
["[DNT] Pirate Double Jump - Cast Aura - Calculate Destination"] = {
430339,
},
["Runes for Eadweard!"] = {
430344,
},
["Meticulous Experimentation"] = {
430345,
},
["[DNT] Controlled Burn"] = {
430347,
},
["Stomp Bugs - Damage Spell [DNT]"] = {
430349,
1246469,
1288327,
},
["Book Bug Stomp Aura [DNT]"] = {
430350,
},
["Repair Instructions"] = {
430765,
},
["Honey Collected [DNT]"] = {
430359,
},
["Cling"] = {
430360,
430450,
430451,
431061,
431078,
431116,
436272,
449973,
452765,
460783,
462621,
472805,
472821,
},
["Brushing Bones"] = {
430361,
},
["Charged Crystal [DNT]"] = {
430365,
},
["[DNT] Ram Brother Permanent FX"] = {
430418,
},
["[DNT] Summon Guardian: Magni Bronzebeard"] = {
430423,
430424,
},
["[DNT] Summon Guardian: Dagran Thaurissan II"] = {
430428,
430429,
},
["[DNT] Streamer Visual"] = {
430446,
},
["Teleporting..."] = {
430447,
430448,
},
["[DNT] Pirate Jump - Air Override Aura"] = {
430460,
},
["Runes Appear [DNT]"] = {
430461,
},
["Radiant Shatter"] = {
430462,
1280394,
},
["[DNT] Player Appearance Aura - Default"] = {
430467,
},
["[DNT] Pirate Double Jump - Jump Charge Dest"] = {
430468,
},
["Phase Shift Aura [DNT]"] = {
430469,
},
["Flame-Fueled Spite"] = {
430478,
},
["L2 Credit [DNT]"] = {
430480,
},
["R1 Credit [DNT]"] = {
430481,
},
["R2 Credit [DNT]"] = {
430483,
},
["[DNT] Reclamation"] = {
430484,
},
["Exquisite Love Boat"] = {
430487,
430489,
},
["Lodestone Interact [DNT]"] = {
430490,
},
["Windrunner's Protection"] = {
430498,
430500,
431428,
431429,
444048,
444049,
452425,
452429,
},
["Shadowflame Vomit"] = {
430503,
430507,
431253,
},
["[DNT] ARTC - KAD"] = {
430505,
1248119,
},
["Show the Light"] = {
430509,
},
["Ragged Retch [DNT]"] = {
430520,
},
["[DNT] Ephemeral Flora"] = {
430521,
430531,
430547,
430553,
430560,
430562,
},
["[DNT] Smoking"] = {
430527,
},
["Auto-Adjuster Highlight 1. Delay Spell [DNT]"] = {
430528,
},
["Ephemeral Flora"] = {
430533,
},
["[DNT] To Telogrus"] = {
430536,
},
["KC: Mining Rig"] = {
430540,
},
["10.2.5 HSAnn - HS Board - Minion Visual"] = {
430544,
},
["Crate Credit [DNT]"] = {
430552,
440439,
440472,
},
["Smashed Aside"] = {
430555,
},
["10.2.5 HSAnn - Whizbang Portal"] = {
430556,
},
["Whizbang Appears!"] = {
430557,
},
["Show The Lamp"] = {
430558,
},
["KC: Gate Opened"] = {
430561,
},
["Ping - Recruit"] = {
430564,
},
["Summon Valeir Steelshot"] = {
430567,
430568,
},
["[DNT] In Normal Phase"] = {
430569,
},
["Carrying Draenite"] = {
430572,
430578,
},
["Draenite Credit [DNT]"] = {
430577,
},
["Algari Healing Potion"] = {
430590,
},
["Algari Mana Potion"] = {
430591,
},
["Cavedweller's Delight"] = {
430592,
},
["Slumbering Soul Serum"] = {
430593,
},
["Draught of Silent Footfalls"] = {
430594,
},
["Draught of Shocking Revelations"] = {
430595,
},
["Grotesque Vial"] = {
430596,
},
["Potion of Unwavering Focus"] = {
430597,
},
["Frontline Potion"] = {
430598,
},
["Tempered Potion"] = {
430599,
},
["Potion of the Reborn Cheetah"] = {
430600,
},
["Flask of Tempered Aggression"] = {
430601,
},
["Flask of Tempered Swiftness"] = {
430602,
},
["Flask of Tempered Versatility"] = {
430603,
},
["Flask of Tempered Mastery"] = {
430604,
},
["Flask of Alchemical Chaos"] = {
430605,
},
["Disarming Cache"] = {
430609,
},
["Flask of Saving Graces"] = {
430612,
},
["Phial of Concentrated Ingenuity"] = {
430614,
},
["Phial of Truesight"] = {
430615,
},
["Phial of Enhanced Ambidexterity"] = {
430616,
},
["Phial of Bountiful Seasons"] = {
430617,
},
["Mercurial Blessings"] = {
430618,
},
["Mercurial Storms"] = {
430619,
},
["Volatile Weaving"] = {
430620,
},
["Volatile Stone"] = {
430621,
},
["Ominous Call"] = {
430622,
},
["Ominous Gloom"] = {
430623,
},
["Gleaming Glory"] = {
430624,
},
["Scene Placeholder"] = {
430625,
},
["Candle Hands"] = {
430629,
},
["Vigor Generation"] = {
430633,
},
["Preserved"] = {
430635,
},
["Summon Gaeret Velhan"] = {
430637,
430639,
},
["Summon Lallie Fireclad"] = {
430640,
430641,
},
["[DNT] Take Gift"] = {
430642,
},
["Anub'azal's Pheromones"] = {
430649,
440812,
},
["ChillWind Yeti Appears!"] = {
430653,
432249,
},
["Dr. Boom Appears!"] = {
430654,
432251,
},
["Patches Appears!"] = {
430656,
432248,
},
["[DNT] Spellvis for Drakonid Blade"] = {
430660,
},
["[DNT] Spellvis for Drakonid Spyglass"] = {
430661,
},
["10.2.5 HSAnn - Whizbang - Despawn Visual"] = {
430662,
},
["[DNT] Credit send"] = {
430665,
437031,
445155,
446347,
448408,
459334,
463649,
463965,
1243625,
1243837,
1244948,
1247727,
1248188,
1252627,
1258674,
1258675,
1258821,
1264965,
1266780,
1275844,
},
["Sign of Awakened Storms"] = {
430666,
},
["Sign of Awakened Embers"] = {
430668,
},
["Sign of Awakened Dreams"] = {
430669,
},
["[DNT] Clone clear"] = {
430670,
},
["Boom Bot Appears!"] = {
430675,
430691,
430693,
},
["Soul Ritual [DNT]"] = {
430680,
},
["Calling to the Loa"] = {
430682,
},
["Soul Ritual Beam [DNT]"] = {
430688,
},
["Major Finds - Clear All Auras [DNT]"] = {
430689,
},
["Embracing Entropy"] = {
430692,
},
["Loa Ritual [DNT]"] = {
430695,
},
["Riverbed Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430697,
},
["Cliffside - Clear All + Despawn [DNT]"] = {
430698,
},
["Tower Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430699,
},
["Cliffside Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430700,
},
["Embrace the Shadows"] = {
430704,
},
["Cliffside Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430705,
},
["Tower Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430706,
},
["Shadow Hounds"] = {
430707,
},
["Riverbed Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430708,
},
["Smoke Screen"] = {
430709,
},
["Taxi Visual [DNT]"] = {
430710,
},
["Dark Chains"] = {
430712,
442391,
442392,
442399,
},
["[DNT] Create Game Object"] = {
430724,
442540,
442796,
442911,
448414,
451972,
462378,
},
["[DNT] Flowers Trigger"] = {
430725,
430960,
},
["[DNT] Bront Kill Credit"] = {
430726,
},
["Portal: Gala of Gifts...?"] = {
430728,
430729,
1216696,
1216697,
},
["[DNT] Attention Trigger"] = {
430730,
},
["Rizzi is Talking"] = {
430731,
},
["She's Still Talking"] = {
430732,
},
["How Much Longer Can This Go On?"] = {
430733,
},
["Finally!"] = {
430734,
},
["Disguise: Kobold"] = {
430737,
430738,
431011,
431012,
431023,
},
["Boss 2 Runback"] = {
430739,
},
["Boss 2 Runback Teleport"] = {
430740,
},
["[DNT] Pirate Double Jump - Knockback Dest"] = {
430743,
},
["Boss 3 Runback"] = {
430744,
},
["Boss 3 Runback Teleport"] = {
430745,
},
["Wait a Minute..."] = {
430746,
448350,
458107,
},
["Boom Bot Checkin"] = {
430749,
},
["Abyssal Bubble"] = {
430750,
430761,
},
["Boom Bot Generator"] = {
430751,
},
["WQ - COMPLETE - Cancel Scrying AND Track for Trading Post [DNT]"] = {
430752,
},
["[DNT] Pirate Double Jump - Landing Recovery Aura"] = {
430753,
},
["Grant Kill Credit: Taelloch Investigation [DNT]"] = {
430756,
},
["Smite [DNT]"] = {
430759,
},
["[DNT] Throw Pillow"] = {
430763,
},
["Ping: Knock Door A [DNT]"] = {
430766,
},
["Auebry's Farshooter"] = {
430770,
430772,
430775,
430778,
},
["Chapel Phase"] = {
430774,
},
["Essence"] = {
430780,
},
["Ping: Knock Door B [DNT]"] = {
430783,
},
["Ping: Knock Door C [DNT]"] = {
430784,
},
["Ping: Knock Door D [DNT]"] = {
430785,
},
["Ping: Knock Door E [DNT]"] = {
430786,
},
["Ping: AT 1 - Enter Town [DNT]"] = {
430787,
},
["Ping: AT 2 - Market Stall [DNT]"] = {
430788,
},
["Ping: AT 3 - Fountain [DNT]"] = {
430789,
},
["Ping: AT 4 - Rubble [DNT]"] = {
430790,
},
["Ping: AT 5 - Forge [DNT]"] = {
430791,
},
["Ping: AT 6 - Tools [DNT]"] = {
430792,
},
["Ping: Interact 1 - Slate [DNT]"] = {
430793,
},
["Ping: Interact 2 - Cart [DNT]"] = {
430794,
},
["Exgi's Gizmo"] = {
430795,
},
["Ping: Interact 3 - Slate [DNT]"] = {
430796,
},
["Ping: Interact 4 - Dead Wildlife [DNT]"] = {
430797,
},
["Ping: Interact 5 - Slate [DNT]"] = {
430798,
},
["Entropic Inertia"] = {
430799,
},
["Ping: Interact 6 - Slate [DNT]"] = {
430800,
},
["Egzi's Gizmo"] = {
430802,
},
["Candle Ping"] = {
430804,
},
["[DNT] Pirate Jump - Jump Fall Override Aura"] = {
430807,
},
["Attracting Shadows"] = {
430834,
},
["Loa Ritual Bwonsamdi [DNT]"] = {
430813,
},
["It's Getting Dark In Here"] = {
430815,
430819,
438868,
438873,
},
["Memory Despawn [DNT]"] = {
430821,
},
["[DNT] Pirate Double Jump - Face Dest"] = {
430822,
},
["Water Pipe"] = {
430826,
430838,
},
["Water Barrel"] = {
430827,
},
["[DNT] Arcane Pop & Dissolve Effect"] = {
430829,
},
["Weaver's Wile"] = {
430832,
},
["Jani Aura (DNT)"] = {
430840,
},
["Korgran Running to Terrace"] = {
430842,
},
["KC: Weapon Crate [DNT]"] = {
430845,
},
["Empowered Soaring"] = {
430846,
},
["Ping Speaker [DNT]"] = {
430848,
431132,
},
["Interact with Weapon Crate [DNT]"] = {
430850,
},
["Lukou Impact (Impact Only - Large) [DNT]"] = {
430853,
},
["[DNT] Oops - H"] = {
430854,
},
["[DNT] Oops - A"] = {
430855,
},
["Ping Speaker via Event [DNT]"] = {
430857,
},
["[DNT] Arcane Pop & Dust Cloud"] = {
430860,
},
["Feed Cloudrook"] = {
430862,
},
["[DNT] Gurnot Guardian Aura"] = {
430863,
},
["[DNT] Pirate Double Jump - Face Vehicle Air Tracker Aura"] = {
430869,
},
["Delves Testing"] = {
430885,
1223297,
1224507,
1250727,
1265893,
},
["Near other table"] = {
430887,
},
["10.2.5 HSAnn - HS Table - Child Channel"] = {
430891,
},
["Learn Empowered Soaring [DNT]"] = {
430892,
},
["Interact with Weapon Crate 1 [DNT]"] = {
430893,
},
["Wax Absorb"] = {
430894,
},
["[DNT] Letter Trigger"] = {
430897,
},
["[DNT] Yellow Tint"] = {
430899,
430971,
},
["[DNT] Pirate Double Jump - Uncontrollable Speed Air Dodge"] = {
430900,
},
["Interact with Weapon Crate 2 [DNT]"] = {
430901,
},
["Interact with Weapon Crate 3 [DNT]"] = {
430902,
},
["Large Candle Final [DNT]"] = {
430905,
},
["Medium Candle Final [DNT]"] = {
430906,
},
["Small Candle Final [DNT]"] = {
430907,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Ground"] = {
430908,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Water"] = {
430909,
},
["[DNT] Dragon Isles - Sound Squisher - Creature Crusher"] = {
430910,
443942,
},
["Drop Seeds"] = {
430913,
430914,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead04 Looping at 0%)"] = {
430916,
},
["Throw Glass Pupil"] = {
430924,
},
["Play Common Card"] = {
430923,
},
["Plant"] = {
430934,
},
["Expedited Takeoff"] = {
430935,
},
["Summon Velhan"] = {
430956,
},
["Joined by Velhan"] = {
430957,
},
["[DNT] Gave Flowers"] = {
430961,
},
["[DNT] Flowers in Hair"] = {
430962,
},
["[DNT] Fishing"] = {
430963,
1224346,
1224497,
},
["[DNT] Lush Bee Flower"] = {
430964,
},
["[DNT] Lush Lasher Flower"] = {
430965,
},
["Thrill of the Wild"] = {
430966,
},
["Play Rare Card"] = {
430968,
},
["Play Epic Card"] = {
430969,
},
["Play Legendary Card"] = {
430970,
},
["10.2.5 HSAnn - HS Minion  - Transform - Chillwind Yeti"] = {
430972,
},
["10.2.5 HSAnn - HS Table onSpawn"] = {
430973,
},
["[DNT] Void Zone - Grant Experience - Kill Player"] = {
430974,
449492,
449495,
449496,
449499,
},
["Skitter's Aid"] = {
430977,
430978,
},
["Memory Glop"] = {
430980,
},
["[DNT] Evil Smashed"] = {
430986,
},
["[DNT] Despawn bugs"] = {
430987,
},
["Fluffing"] = {
430988,
},
["Assassin Aura"] = {
430993,
},
["[DNT] Proc Test Reaction"] = {
430994,
},
["[DNT] Aura - Proc Surge Forward"] = {
430995,
},
["[DNT] Fluff Pillow"] = {
430998,
},
["[DNT] Void Zone - Set Next Level Experience"] = {
431002,
},
["[DNT] Bugs"] = {
431004,
},
["[DNT] Aura - Proc Skyward Ascent"] = {
431006,
},
["[DNT] Aura - Proc Whirling Surge"] = {
431007,
},
["Webbed!"] = {
431014,
},
["Ping - Retreat!"] = {
431016,
},
["10.2.5 HSAnn - HS Minion  - Transform - Grover Tender"] = {
431020,
},
["Cosmetic Aura: Crown"] = {
431021,
},
["Summon Brinthe"] = {
431024,
431025,
432314,
432315,
},
["Summon Moira"] = {
431026,
431027,
435188,
435189,
},
["Candle Convo Ping 1"] = {
431028,
},
["Candle Convo Ping 2"] = {
431029,
},
["Holding Sargerite [DNT]"] = {
431036,
},
["10.2.5 HSAnn - HS Board - Minion Visual - Dies"] = {
431037,
},
["Frostfire Mastery"] = {
431038,
},
["Frost Mastery"] = {
431039,
},
["Fire Mastery"] = {
431040,
},
["Riders of Azeroth Netherwing Drake"] = {
431049,
},
["Riders of Azeroth Whimsydrake"] = {
431050,
},
["[DNT] Motes of Storm Rooks"] = {
431053,
},
["[DNT] Stormrider Mount Up"] = {
431054,
},
["[DNT] Remove Motes of Storm Rooks"] = {
431055,
},
["[DNT] Spiral Triburst Fireworks"] = {
431056,
},
["[DNT] Pink Fireworks"] = {
431057,
},
["Frostfire Affinity"] = {
431064,
},
["Imbued Warding"] = {
431066,
},
["Elemental Affinity"] = {
431067,
},
["Fluctuating Degrees"] = {
431068,
},
["Tangleweb Remnants"] = {
431070,
455520,
},
["Summon Game Piece 1"] = {
431080,
},
["Isothermic Core"] = {
431095,
},
["Flame and Frost"] = {
431105,
431112,
},
["Maintain Summon - Moira [DNT]"] = {
431113,
431114,
431115,
},
["Thermal Conditioning"] = {
431117,
},
["Maintain Summon - Dagran [DNT]"] = {
431120,
431121,
431122,
},
["Maintain Summon - Apply both Moira and Dagran [DNT]"] = {
431123,
},
["[DNT] Pirate - Scale Aura"] = {
431128,
},
["Poltergeist Jaw"] = {
431141,
},
["Cancel Summon - Moira and Dagran [DNT]"] = {
431143,
},
["Slash Swap"] = {
431149,
},
["Waxen Copy"] = {
431158,
431160,
431163,
431180,
431211,
459963,
},
["Maintain Summon - stormrook mount 1 [DNT]"] = {
431159,
431502,
431512,
},
["Kick Swap"] = {
431161,
},
["Frostfire Infusion"] = {
431166,
},
["Summon Game Piece 2"] = {
431170,
},
["Frostfire Empowerment"] = {
431176,
431177,
},
["Flash Freezeburn"] = {
431178,
},
["Wax Statue"] = {
431179,
454203,
},
["Summon Elemental [DNT]"] = {
431185,
},
["Steam - Cosmetic - All Versions"] = {
431188,
},
["Severe Temperatures"] = {
431189,
431190,
},
["Leave Current Vehicle and Ride Target's Vehicle"] = {
431193,
},
["Steam - Cosmetic - 0d rotation"] = {
431194,
},
["Steam - Cosmetic - 45d rotation"] = {
431196,
},
["Steam - Cosmetic - 90d rotation"] = {
431197,
},
["Steam - Cosmetic - 135d rotation"] = {
431198,
},
["Steam - Cosmetic - 225d rotation"] = {
431199,
},
["Steam - Cosmetic - 270d rotation"] = {
431201,
},
["Steam - Cosmetic - 315d rotation"] = {
431202,
},
["Steam - Cosmetic - Top Angle Versions"] = {
431204,
},
["[DNT] Random Fireworks"] = {
431208,
},
["Lightning Spark - Cosmetic - Top Angle Versions"] = {
431209,
},
["[DNT] Fireworks Glow"] = {
431210,
431215,
},
["Candle Convo Ping 3"] = {
431212,
},
["Create Backup Trigger [DNT]"] = {
431213,
},
["Spawn Portal [DNT]"] = {
431214,
},
["Spawn Portal Large [DNT]"] = {
431217,
},
["[DNT] 11.0 Z1 - Max Level - Storm Rook Sidewinder (RPS)"] = {
431234,
},
["[DNT] Void Zone - Cancel Racial Passives - BRUTE FORCE - Offset Racial Stats"] = {
431235,
},
["Voidflare"] = {
431240,
431241,
431249,
431259,
434210,
},
["Candle Convo Ping 4 - All Out"] = {
431242,
},
["Disguise Reminder"] = {
431243,
},
["Enter Wax Room Convo Ping"] = {
431244,
},
["Waximus Dead Convo Ping"] = {
431245,
},
["Enter Throne Room Convo Ping"] = {
431246,
},
["Dripear Dies Convo Ping"] = {
431247,
},
["Have Crown Convo Ping"] = {
431248,
},
["Cannon Fire!"] = {
431255,
},
["Quest Completer"] = {
431258,
},
["[DNT]Barn Debris Kill Credit"] = {
431265,
},
["[DNT] Summon Void Monsters"] = {
431267,
431269,
},
["[DNT]Barn Dust Missiles"] = {
431275,
},
["Bump - Slow Down"] = {
431276,
},
["Knocked Back"] = {
431278,
465855,
465857,
},
["[DNT]Periodic Aura - Barn Dust Missiles"] = {
431279,
},
["Warband Map to Everywhere All At Once"] = {
431280,
},
["Burning Flare"] = {
431700,
},
["Candle Slam"] = {
431291,
},
["KCtP: Weapon Crate [DNT]"] = {
431292,
},
["Ping Farmers to Equip via Event [DNT]"] = {
431306,
},
["Interact with Weapon Crate - Placing [DNT]"] = {
431307,
},
["[DNT] Large Fire"] = {
431310,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile (RPS)"] = {
431313,
},
["[DNT] Missile Target Strike"] = {
431316,
},
["Weapon Visual Swap [DNT]"] = {
431317,
431327,
431328,
},
["Knowledge Bomb"] = {
431318,
431321,
431343,
431344,
431361,
},
["Shadow Brazier"] = {
431319,
},
["Inspecting Hoe"] = {
431334,
},
["Frozen Stun"] = {
431336,
},
["Fel Brazier"] = {
431338,
},
["Flame Brazier"] = {
431339,
},
["[DNT] To Eredath"] = {
431342,
1310415,
},
["Fire Event"] = {
431345,
},
["Garb of the Tishataan"] = {
431346,
},
["Dump Area Trigger"] = {
431347,
1220532,
},
["[DNT] Pirate Double Jump - Landing Recovery Jump Override"] = {
431351,
},
["[DNT] Pirate Double Jump - Knockback Gravity"] = {
431356,
},
["[DNT] Alleria Shoots Bow - Missile"] = {
431363,
443861,
443863,
443873,
1233608,
1233872,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action"] = {
431367,
},
["Carry Chance"] = {
431370,
},
["Coiled Rope"] = {
431371,
},
["Inspecting Lamp"] = {
431374,
},
["Guard Stand"] = {
431378,
1279959,
1279960,
},
["Inspecting Bag"] = {
431379,
},
["Area Check"] = {
431385,
431387,
448641,
},
["Taxi Jump"] = {
431400,
431403,
},
["Heave!"] = {
431401,
442209,
446126,
446759,
},
["Will of the Dawn"] = {
431467,
},
["[DNT] Set Faction Reputation"] = {
431408,
431409,
434530,
434728,
434960,
434961,
434962,
434963,
436709,
436710,
436711,
436712,
436714,
442193,
442194,
444927,
},
["[DNT] Decoration"] = {
431410,
},
["[DNT] TEMPLATE - Set Faction Rep - Friendly"] = {
431411,
},
["[DNT] TEMPLATE - Set Faction Rep - Hostile"] = {
431412,
},
["10.2.5 HSAnn - Boss Fight - Trash Mob Dies"] = {
431417,
},
["Reanimate Remains"] = {
431420,
431421,
},
["Lynx Leash"] = {
431430,
},
["Runic Circle [DNT]"] = {
431431,
},
["Draenic Ceremonial Garb"] = {
431434,
},
["Summon Purrlock"] = {
431437,
431440,
},
["Grimoire"] = {
431439,
},
["Stone Trigger Visual [DNT]"] = {
431445,
},
["Guard Reassurance Choice Ping 01"] = {
431453,
},
["Guard Reassurance Choice Ping 02"] = {
431454,
},
["Guard Reassurance Choice Ping 03"] = {
431455,
},
["Guard Reassurance Choice Ping 04"] = {
431456,
},
["Zealous Vindication"] = {
431463,
},
["Templar's Watch"] = {
431464,
431469,
},
["Summon Shadowpouncer"] = {
431471,
431472,
},
["Hidden Aura [DNT]"] = {
431475,
},
["Throw Tinderbox"] = {
431485,
},
["Dawntower Light"] = {
431486,
441966,
},
["[DNT] 11.0 Z1 - Theater - Award Participation (RPS)"] = {
431490,
469235,
},
["Tainted Slash"] = {
431491,
},
["Illusory Lure"] = {
431495,
431521,
431528,
445131,
445135,
445136,
463312,
463313,
},
["Ping Vehicle to Cast Illusion"] = {
431499,
445128,
},
["Mana Sphere"] = {
440975,
},
["Nascent Memory"] = {
431503,
431506,
431509,
},
["Strange Fumes"] = {
431504,
},
["Witness Memory"] = {
431505,
431507,
431508,
},
["Kobyss Lure Creature Alpha"] = {
431511,
452170,
},
["[DNT] Void Zone - Teleport - Lobby"] = {
431514,
},
["[DNT] Void Zone - Teleport - Game"] = {
431515,
},
["Maintain Summon - stormrook mount 2 [DNT]"] = {
431523,
431524,
431525,
},
["Strange Container"] = {
431530,
431545,
},
["Shake the Heavens"] = {
431533,
431536,
},
["[DNT] Holding Flowers"] = {
431535,
},
["Precise Might"] = {
431548,
},
["Cries of Redemption"] = {
431550,
},
["Wrathful Descent"] = {
431551,
},
["Bully"] = {
431554,
431555,
431558,
431561,
440022,
440023,
440026,
},
["Shattered Hip"] = {
431569,
},
["Feasting on Flesh"] = {
431571,
442794,
},
["Calcify Cordyceps"] = {
431578,
},
["Visual: Impaled Human"] = {
431580,
},
["Convo Launcher"] = {
431590,
},
["Azerothian Archives: Riverbed, Concord Observatory, and Lost Anethenum Sites"] = {
431591,
},
["Azerothian Archives: Winglord's Perch, Forbidden Reach Site"] = {
431592,
},
["Azerothian Archives: Dragonskull Island, Forbidden Reach Site"] = {
431593,
},
["Azerothian Archives: Igira's Watch, Zaralek Cavern Site"] = {
431594,
},
["Azerothian Archives: Gaze of Neltharion, Zaralek Cavern Site"] = {
431595,
},
["Pushing Cart"] = {
431596,
},
["Shatter Radiant Remnant"] = {
431597,
431598,
},
["Summon Companions"] = {
431599,
},
["Dynamite!"] = {
431603,
431609,
447288,
},
["[DNT] Unpainted Scenery"] = {
431607,
},
["Grant Kill Credit: Interact 1 - Slate [DNT]"] = {
431614,
},
["[DNT] Theater - Painter (RPS)"] = {
431626,
},
["[DNT] Theater - Cancel Painter (RPS)"] = {
431627,
},
["Grant Kill Credit: Interact 2 - Minecart [DNT]"] = {
431628,
},
["[DNT/UNUSED] AICast"] = {
431629,
},
["[DNT] Glitched"] = {
431631,
},
["Grant Kill Credit: Interact 3 - Slate [DNT]"] = {
431632,
},
["Grant Kill Credit: Interact 4 - Dead Creature [DNT]"] = {
431634,
},
["Brutal Jab"] = {
431639,
451238,
451239,
},
["Grant Kill Credit: Interact 5 - Slate [DNT]"] = {
431642,
},
["Stone of the Hearth"] = {
431644,
},
["Grant Kill Credit: Interact 6 - Slate [DNT]"] = {
431646,
},
["Grant Kill Credit: Knock on Door E [DNT]"] = {
431661,
},
["Channel: Dark Water Magic to Target"] = {
431665,
452280,
},
["Wallclimb"] = {
431667,
435425,
1226763,
},
["Void Zone - Loot Chest - Kill Credit and Object Tracker"] = {
431671,
},
["Chitter Chant"] = {
431674,
},
["Plundering"] = {
431680,
432526,
432527,
432528,
437470,
437639,
437682,
437683,
},
["Stagshell Pheromones"] = {
431682,
},
["Flyer Pheromone"] = {
431686,
},
["Higher Calling"] = {
431687,
},
["Grimweave Shackles"] = {
431697,
456866,
},
["[DNT] Challenge Arathi Recruit"] = {
431701,
},
["ReverseCast: Challenge Arathi Recruit"] = {
431703,
},
["Silken Razorwire"] = {
431714,
},
["Thread of Fate"] = {
443590,
},
["[DNT] Credit"] = {
431717,
460776,
462022,
464737,
1240317,
1253823,
1258369,
1266532,
1268776,
1287502,
1293676,
},
["Summoned Crawler Mine"] = {
431719,
},
["[DNT] Theater - Carver (RPS)"] = {
431728,
},
["[DNT] Theater - Cancel Carver (RPS)"] = {
431729,
},
["Sacrosanct Crusade"] = {
431730,
461926,
},
["Cliffside Complete - Clear All + Despawn [DNT]"] = {
431736,
},
["Tower Complete - Clear All + Despawn [DNT]"] = {
431737,
},
["Riverbed Complete - Clear All + Despawn [DNT]"] = {
431738,
},
["Recruiting..."] = {
431739,
},
["Grant Kill Credit: Investigate Cry for Help [DNT]"] = {
431763,
},
["Play RTC: Magni Protects Dagran"] = {
431764,
1267075,
},
["Web Channel"] = {
431770,
},
["Create Area Trigger [DNT]"] = {
431780,
431784,
431787,
432066,
432067,
432166,
434703,
452878,
452880,
452886,
457019,
458202,
466711,
467288,
474405,
1215160,
},
["Gun - Nathan Test"] = {
431782,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["Race Times: Hellfire Hustle"] = {
431798,
},
["Race Times: Coilfang Caper"] = {
431799,
},
["Race Times: Blade's Edge Brawl"] = {
431800,
},
["Race Times: Telaar Tear"] = {
431801,
},
["Race Times: Razorthorn Rise Rush"] = {
431802,
},
["Race Times: Auchindoun Coaster"] = {
431803,
},
["Race Times: Tempest Keep Sweep"] = {
431804,
},
["Race Times: Shattrath City Sashay"] = {
431805,
},
["Race Times: Shadowmoon Slam"] = {
431806,
},
["Race Times: Eco-Dome Excursion"] = {
431807,
},
["Race Times: Warmaul Wingding"] = {
431808,
},
["Race Times: Skettis Scramble"] = {
431809,
},
["Race Times: Fel Pit Fracas"] = {
431810,
},
["Update Player Phase/Auras and Tracking Quest [DNT]"] = {
431814,
},
["Leaning"] = {
431815,
1286439,
},
["Boulderfist Ogre Appears!"] = {
431817,
432250,
},
["Brute Appears"] = {
431818,
},
["Performing"] = {
431819,
},
["Summon Lamplighter Skiff"] = {
431822,
431823,
444969,
444971,
447507,
447509,
447511,
},
["Lively Clutch of Wyrm's Dreaming Crests"] = {
431825,
},
["Harvester Part"] = {
431828,
431830,
431837,
},
["Summon Lamplighter Skiff, Reset"] = {
431831,
442145,
442154,
447524,
447527,
447528,
448059,
448070,
},
["[DNT] Kobold Steals Sack"] = {
431836,
},
["[DNT] Player Appearance Aura - Party Leader"] = {
431838,
},
["Pathing"] = {
431844,
},
["Spice Up"] = {
431847,
},
["[DNT] EAB Spot Transport"] = {
431850,
432641,
432826,
432833,
447263,
},
["Main Control-Gear"] = {
431855,
},
["Unpredicta'mole Machine"] = {
431860,
},
["Immutable"] = {
431864,
},
["[DNT] Summons Ride Skiff"] = {
431866,
441170,
441997,
442049,
442050,
447924,
447925,
},
["Stalwart"] = {
431870,
},
["Summon Faerin"] = {
431871,
439068,
},
["[DNT] 11.0 Z1 - Theater - Award Participation to Target - 1 (RPS)"] = {
431877,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T0"] = {
431878,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T1"] = {
431879,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2"] = {
431880,
},
["Hearty Hearties"] = {
431881,
},
["Steadfast"] = {
431885,
},
["[DNT] Blunted Weapons Collected"] = {
431889,
},
["[DNT] Theater - Weapon Collector (RPS)"] = {
431890,
},
["[DNT] Theater - Cancel Weapon Collector (RPS)"] = {
431891,
},
["Lesser KeyFlame"] = {
431892,
},
["Carrying Cinderbrew"] = {
431895,
437165,
},
["Rowdy Yell"] = {
431896,
431897,
452418,
},
["Toss Cinderbrew"] = {
431902,
431906,
},
["Snuffling"] = {
431908,
431909,
431922,
431959,
431961,
431967,
432025,
432482,
432485,
432488,
432516,
432517,
432518,
432523,
432578,
432583,
432612,
432614,
432617,
432618,
432653,
432654,
432657,
432659,
432660,
432666,
432667,
432792,
433227,
433228,
433270,
449473,
462622,
462677,
462678,
463026,
463027,
463028,
463029,
463030,
463031,
463032,
463033,
463034,
463035,
463036,
463037,
463038,
463039,
1287178,
1295428,
},
["Ascended Detection"] = {
431920,
},
["[DNT] Barrel Explosion - On Hit"] = {
431923,
},
["De-Waxify"] = {
431924,
},
["Quest Objective Push [DNT]"] = {
431928,
431956,
},
["Convoy move Timer [DNT]"] = {
431929,
431955,
},
["[DNT] Trigger Faerin and Anduin to Despawn"] = {
431933,
},
["Webbed Disengage"] = {
431934,
431935,
},
["Lamplighter's Blessing"] = {
431936,
431937,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action - Ground Cancel"] = {
431938,
},
["[DNT] Barrel Roll - Cancel"] = {
431940,
},
["[DNT] Barrel Roll - Area Trigger Collider"] = {
431943,
},
["Rowdy Patrons"] = {
431948,
1256706,
},
["Jump to platform"] = {
431952,
},
["Call Drones"] = {
431960,
449072,
458271,
},
["Flying Wax"] = {
431968,
431997,
432000,
},
["Flask"] = {
431970,
},
["[DNT] Win BULL-E"] = {
431976,
},
["[DNT] Win Barrels o' Fun"] = {
431977,
},
["Minecart Detector"] = {
431978,
},
["Ping Area Around"] = {
431983,
},
["[DNT] Theater - Set Striker (RPS)"] = {
431986,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 10 (RPS)"] = {
431987,
},
["[DNT] Theater - Cancel Striker (RPS)"] = {
431988,
},
["Phase Out (Delay Trigger)"] = {
431989,
},
["Ping Area Around (2)"] = {
432010,
},
["Carapace Shard"] = {
432026,
},
["Brutal Fang"] = {
432028,
},
["Venom Fang"] = {
1299187,
},
["Slashing Menace"] = {
432035,
432036,
},
["Candlelit Mending"] = {
432038,
},
["Race Times: Scalawag Slither"] = {
432043,
},
["Race Times: Daggercap Dart"] = {
432044,
},
["Race Times: Blackriver Burble"] = {
432045,
},
["Race Times: Zul'Drak Zephyr"] = {
432046,
},
["Race Times: Makers' Marathon"] = {
432047,
},
["Race Times: Crystalsong Crisis"] = {
432048,
},
["Race Times: Dragonblight Dragon Flight"] = {
432049,
},
["Race Times: Citadel Sortie"] = {
432050,
},
["Race Times: Sholazar Spree"] = {
432051,
},
["Race Times: Geothermal Jaunt"] = {
432052,
},
["Faerin - Spawn Aura"] = {
432053,
},
["Race Times: Gundrak Fast Track"] = {
432054,
},
["Race Times: Coldarra Climb"] = {
432055,
},
["[DNT] Void Zone - Creature Control - Aura - Rare Tracker"] = {
432057,
},
["Contaminating Good"] = {
432074,
},
["[DNT] Whizbang Kill Credit"] = {
432081,
},
["Water Sprayer"] = {
432090,
},
["[DNT] 10.2 - Weekly Seed Wrapper Quest Flagger"] = {
432102,
},
["[DNT] - Seedbloom Grant Spell"] = {
432104,
},
["[DNT] Creature Storm Aura"] = {
432107,
},
["[DNT] Hold Picket Sign - Right Arm"] = {
432108,
},
["[DNT] Hold Picket Sign - Left Arm"] = {
432111,
},
["[DNT] Creature Storm Fly"] = {
432112,
},
["Cosmic Singularity"] = {
447504,
},
["Wicked Cleave"] = {
432220,
},
["Bedrock Toss"] = {
432121,
432122,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ancient of Lore"] = {
432123,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baron Geddon"] = {
432126,
},
["10.2.5 HSAnn - HS Spell  - Buff - Blessing of Kings"] = {
432128,
},
["Dragonriding: AdvFlyFlapUp - Mounted (One-Shot) [DNT]"] = {
432157,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432158,
},
["Alarm"] = {
432159,
},
["Event if Ch3 Q05a/b Both Accepted [DNT]"] = {
432169,
},
["Let's Ride"] = {
432170,
},
["Bail Out"] = {
432172,
},
["Direct Troops"] = {
432173,
},
["Mark Target (DNT)"] = {
432174,
432175,
},
["Carrying A Box [DNT]"] = {
432176,
},
["Throw Cinderbrew"] = {
434573,
},
["Dragonriding: AdvFlyRollEnd >AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432184,
},
["Unwanted Heroes Personal Phase [DNT]"] = {
432188,
},
["Channel Void Bubble [DNT]"] = {
432192,
432200,
432201,
465601,
},
["Blazing Belch"] = {
432203,
},
["Harmonious Horticulture"] = {
432204,
},
["[DNT] Pick Up Loot Animation"] = {
432221,
},
["[DNT] Standing Still With Cane"] = {
432224,
},
["Venom Volley"] = {
1291480,
},
["[DNT] Killed a Lynchpin"] = {
432230,
},
["Free Memorial Tender"] = {
432244,
},
["Call Brann"] = {
432245,
433122,
440350,
440351,
},
["On a Wagon"] = {
432247,
432253,
},
["[DNT] Pirate Recovery Aura"] = {
432267,
},
["[DNT] Wheelchair"] = {
432278,
432279,
},
["[DNT] Wheels"] = {
432280,
},
["[DNT] Cancel Wheelchair"] = {
432282,
},
["[DNT] Wheelchair Moving"] = {
432283,
},
["[DNT] Wheelchair Still"] = {
432284,
},
["High Speaker Guard Ping [DNT]"] = {
432285,
},
["[DNT] Standing + Talking With Cane"] = {
432287,
},
["Whizbang Area Trigger"] = {
432307,
},
["Whizbang Track Taplist and Kill Credit"] = {
432309,
},
["[DNT] Cane Standing"] = {
432311,
},
["Especially Observant"] = {
432313,
},
["Carrying Crate [DNT]"] = {
432316,
432319,
435275,
436812,
464262,
1216926,
1297047,
},
["Channel: Lava Orb (Above Head - Omni) [DNT]"] = {
432318,
},
["[DNT] Adventurer Class Double Jump Visuals HARDCODED"] = {
432320,
},
["[DNT] Cane Walking"] = {
432321,
},
["[DNT] Cane"] = {
432322,
},
["[DNT] Creature - Attack Cooldown"] = {
432327,
},
["Guardian Brinthe Ping [DNT]"] = {
432331,
},
["Ironsong Injured"] = {
432335,
432358,
},
["[DNT] Periodic Scaling Summons"] = {
432343,
432344,
432345,
432346,
1288017,
1288019,
1288022,
1288023,
1288025,
1288026,
},
["Teleport Cosmetic [DNT]"] = {
432349,
},
["Brazier Ping"] = {
432354,
432390,
440891,
440932,
},
["Azeek on Shoulder [DNT]"] = {
432355,
},
["Teleport Cosmetic to Shoulder [DNT]"] = {
432357,
},
["Massive Remnant"] = {
432359,
432361,
432621,
432622,
443119,
443120,
443178,
},
["Sprinting"] = {
432366,
},
["Burning Brazier"] = {
432391,
432392,
},
["[DNT] Convince Actor 01A"] = {
432395,
},
["[DNT] Convince Actor 02A"] = {
432396,
},
["[DNT] Theater - Cancel Actors Dispute (RPS)"] = {
432399,
},
["[DNT] Convince Actor 02B"] = {
432400,
},
["[DNT] Convince Actor 02C"] = {
432401,
},
["Locking Bite"] = {
432406,
},
["10.2.5 HSAnn - HS Spell  - Attack - Arcane Shot"] = {
432408,
},
["[DNT] Convince Actor 02D"] = {
432409,
},
["[DNT] Convince Actor 01B"] = {
432410,
},
["[DNT] Convince Actor 01C"] = {
432411,
},
["[DNT] Convince Actor 01D"] = {
432412,
},
["Web Lash"] = {
432414,
},
["Treacherous Blow"] = {
432416,
},
["[DNT] Life Beam"] = {
432418,
},
["Vicious Flask"] = {
432429,
},
["Cruel Cleave"] = {
432432,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2 - Rare Elite"] = {
432436,
},
["Incendiary Terror"] = {
1249422,
},
["Nerubian Eggs"] = {
432451,
459303,
},
["[DNT] Remove a Poster"] = {
432453,
},
["Itching Waters"] = {
432458,
},
["Wrecking Avenger"] = {
432460,
},
["Hammerfall"] = {
432463,
1224051,
},
["10.2.5 HSAnn - HS Spell  - Buff - Preparation"] = {
432464,
},
["10.2.5 HSAnn - HS Spell  - Buff - Jive Insect"] = {
432469,
},
["Saving Graces"] = {
432475,
},
["[DNT] Read Message"] = {
432476,
},
["[DNT] Create Message"] = {
432477,
},
["Holy Armament Override"] = {
432478,
1289922,
1289943,
},
["Event to spawn mage [DNT]"] = {
432481,
436282,
},
["Mage Arrival [DNT]"] = {
432483,
},
["[DNT] Ping Guardian Alleria"] = {
432489,
443000,
},
["Searing Axe"] = {
432493,
432751,
432753,
432755,
},
["Duck Disguise"] = {
434348,
},
["10.2.5 HSAnn - Table - Stool - Aura"] = {
432498,
},
["Trigger RTC and apply Combat Phase [DNT]"] = {
432500,
},
["Naaru Cosmetic [DNT]"] = {
432501,
},
["Riding Abroad"] = {
432503,
},
["Righting Plant"] = {
432504,
432505,
},
["10.2 Dream - World Boss- Aurostor - Push Loot on WQ Complete [DNT] - UNUSED"] = {
432521,
},
["[DNT] Change Name"] = {
432524,
},
["[DNT] Actor Dispute Delay 01B"] = {
432533,
},
["[DNT] Actor Dispute Resolved 01"] = {
432534,
},
["[DNT] Actor Dispute Resolved 02"] = {
432535,
},
["[DNT] Actor Dispute Delay 02B"] = {
432536,
},
["Hurl Junk"] = {
432540,
},
["Explosive Caltrops"] = {
432542,
432544,
432758,
432761,
432763,
440628,
440629,
450015,
450024,
450026,
450027,
450028,
450029,
450030,
450032,
450033,
450035,
},
["[DNT] Despawn Channel Target"] = {
432543,
},
["Cultist Death [DNT]"] = {
432545,
},
["[DNT] Name/Title Override - Aspects"] = {
432548,
432552,
432554,
432556,
432557,
432560,
},
["Flint and Tinder"] = {
432561,
1272120,
},
["Manifested Fury"] = {
432563,
},
["Underwater Barrier"] = {
432566,
432570,
},
["No Tasks"] = {
432567,
432683,
},
["[DNT] Return"] = {
432572,
},
["Rage Subsided"] = {
432574,
},
["Waiting Room"] = {
432575,
},
["Guardian Ping [DNT]"] = {
432584,
432587,
432588,
1215187,
1215188,
1215189,
1215190,
1215191,
1215192,
},
["Ride Niffen"] = {
432590,
432591,
},
["Cannon Fodder"] = {
432593,
},
["Faeform"] = {
448906,
},
["Dig Visual: Urn (Sm)"] = {
432599,
},
["[DNT] Kill Credit - Golden Egg"] = {
432604,
},
["Endless Wrath"] = {
432615,
},
["Contribute Massive Remnant"] = {
432623,
432632,
},
["Undisputed Ruling"] = {
432626,
432629,
},
["Judicious Skies"] = {
432630,
},
["Out of Combat"] = {
432631,
1247606,
},
["[DNT] Start RP"] = {
432634,
433370,
1223683,
1223684,
1224069,
1224071,
1254315,
1254316,
1271659,
1271664,
1271665,
1272156,
1279345,
1279346,
},
["[DNT] Lukou Visual"] = {
432635,
},
["[DNT] Lukou Transport Aura"] = {
432636,
},
["[DNT] Throw Rotten Apple"] = {
432649,
},
["[DNT] Weaver Rep Turn-In"] = {
432669,
434577,
434583,
434804,
434805,
434806,
434807,
},
["Summon Razormouth"] = {
432670,
},
["Cosmetic Transform [DNT]"] = {
432672,
437483,
438307,
438314,
},
["Swipe Loot"] = {
432673,
},
["Summon Looter"] = {
432676,
432677,
},
["Digging Retreat"] = {
432678,
},
["Looting Remnants"] = {
432684,
432780,
},
["Embrace the Void"] = {
456468,
},
["Sarge Periodic"] = {
432803,
},
["Training Spell - Start Convo"] = {
432809,
},
["Visual: Faerin Channeled shield"] = {
432819,
},
["Shark Ambush Tell"] = {
432820,
432823,
432853,
},
["Fear No Evil"] = {
1265541,
},
["Idol of Final Will"] = {
432842,
458053,
459028,
459029,
459033,
459034,
459038,
459039,
},
["Shadow Link"] = {
432847,
},
["Ping: Foreman's office found [DNT]"] = {
432849,
},
["Training Spell - Visible Aura"] = {
432850,
},
["Training Spell - Invisible Aura"] = {
432851,
},
["Training Spell - Dual Effects"] = {
432852,
},
["Throw Flowers"] = {
432857,
432859,
},
["[DNT] On Throw Flowers"] = {
432858,
},
["[DNT] Theater - Cancel Throw Flowers (RPS)"] = {
432860,
},
["Grant Kill Credit: Office object investigated [DNT]"] = {
432861,
},
["Bulwark of the Weak"] = {
432868,
432870,
432874,
432905,
432953,
448352,
448354,
448370,
},
["10.2.5 HSAnn Send Mailer"] = {
432869,
},
["Slime pool"] = {
432910,
436868,
},
["Black Blood Orb"] = {
443029,
},
["Dig Visual: Jaw Bone (Med)"] = {
432880,
},
["Dig Visual: Tuskarr Figurine (Lg)"] = {
432881,
},
["Dig Visual: Tuskarr Box (Sm)"] = {
432882,
},
["Dig Visual: Tuskarr Dummy (Med)"] = {
432883,
},
["Construction Window: Algari Flask Cauldron"] = {
432884,
},
["Dig Visual: Statue Foot (Lg)"] = {
432885,
},
["[DNT] Ping Arathi Captive"] = {
432886,
},
["Dig Visual: Smith Hammer (Med)"] = {
432887,
},
["Dig Visual: Djaradin Jar (Sm)"] = {
432889,
},
["Dig Visual: Djaradin Tablet (Lg)"] = {
432890,
},
["Algari Flask Cauldron Tracker (DNT)"] = {
432893,
432894,
},
["[DNT] Summon Guardians: Magni & Dagran"] = {
432900,
},
["Viscous Darkness"] = {
441222,
},
["Deepsong Resonance"] = {
432926,
432928,
},
["Carry Egg basket [DNT]"] = {
432927,
441480,
},
["Create Flask of Tempered Aggression (DNT)"] = {
432930,
432937,
432944,
},
["Create Flask of Tempered Swiftness (DNT)"] = {
432931,
432938,
432945,
},
["Create Flask of Tempered Versatility (DNT)"] = {
432932,
432939,
432946,
},
["Create Flask of Tempered Mastery (DNT)"] = {
432933,
432940,
432947,
},
["Create Flask of Alchemical Chaos (DNT)"] = {
432934,
432941,
432948,
},
["Create Flask of Rampant Toxicity (DNT)"] = {
432935,
432942,
432949,
},
["Create Flask of Saving Graces (DNT)"] = {
432936,
432943,
432950,
},
["Rescue Injured Earthen"] = {
432955,
},
["[DNT] Kevo ya Siti's Empowerment"] = {
432956,
432983,
},
["Drew's Test Reverse Cone"] = {
432958,
432961,
},
["Algari Flask Cauldron"] = {
432962,
},
["Algari Potion Cauldron"] = {
432963,
},
["Alarm Shrill"] = {
432967,
},
["Phase Lunge"] = {
435403,
446819,
},
["Prayer Visual [DNT]"] = {
432970,
},
["Gunked! [DNT]"] = {
432986,
},
["Unrelenting Charger"] = {
432990,
},
["Bonds of Fellowship"] = {
432992,
},
["Streamlined Relic"] = {
432994,
439688,
439732,
440951,
459121,
459122,
459123,
459124,
459125,
459126,
459127,
459128,
459129,
459130,
459131,
459132,
},
["[DNT] Activate Keg Taps"] = {
432996,
},
["[DNT] Deactivate Keg Taps"] = {
432997,
},
["Extraction Strike"] = {
433002,
},
["Follow-Up Strike"] = {
433003,
},
["[DNT]End Fight"] = {
433004,
433005,
467189,
467190,
},
["Blessing of the Forge"] = {
434255,
},
["Portal to Mount Hyjal"] = {
433018,
},
["Portal to Darkshore"] = {
433023,
},
["Thick Fog"] = {
433026,
},
["[DNT] Safe Landing + Movement Slow"] = {
433032,
},
["[DNT] On Actor Dispute"] = {
433034,
},
["[DNT] Theater - Cancel Actor Dispute (RPS)"] = {
433035,
},
["[DNT] Void Zone Quest Step Complete"] = {
433036,
},
["Portal to Bel'ameth"] = {
433038,
433049,
433056,
433175,
433911,
444644,
444649,
444655,
444658,
444663,
1252942,
},
["[DNT] Large Site - Pick Stones - Rock Visual"] = {
433039,
},
["Illusive Step"] = {
433040,
444915,
},
["Pale Illusion"] = {
433041,
444928,
},
["Necrotic End"] = {
433054,
433057,
445252,
},
["Backpack Full of Rocks"] = {
433061,
},
["Cancel Rock Backpack [DNT]"] = {
433062,
},
["Carry Ribbon [DNT]"] = {
433069,
},
["Fishing (Blue Fishing Pole + Azsuna Bobber) [DNT]"] = {
433070,
},
["Hearthstone Win"] = {
433071,
},
["Fishing (Blue Fishing Pole + Suramar Bobber) [DNT]"] = {
433073,
},
["Hearthstone Loss"] = {
433074,
},
["Fishing (Bamboo Fishing Pole + Valsharah Bobber) [DNT]"] = {
433075,
},
["Formulated Courage"] = {
433087,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ragnaros"] = {
433092,
},
["[DNT] Highlight Aura"] = {
433093,
1268725,
},
["10.2.5 HSAnn - HS Minion  - Transform - Abomination"] = {
433101,
},
["10.2.5 HSAnn - HS Minion  - Deathrattle - Abomination"] = {
433103,
},
["[DNT] Character Fix"] = {
433108,
},
["Jani's Blessing"] = {
433109,
},
["Respawn Point"] = {
433110,
1248809,
},
["Click Eye"] = {
433112,
433488,
433490,
433492,
433495,
433498,
},
["Bearer of the Flame"] = {
433114,
466730,
466731,
466733,
467320,
467324,
467325,
1237817,
},
["[DNT] Ping Arathi Area Trigger Holder"] = {
433118,
1224482,
1263290,
},
["[DNT] Teleport: Skip Scenario"] = {
433119,
},
["Rope Visual [DNT]"] = {
433121,
457576,
463436,
463553,
1253490,
},
["Life Siphoning"] = {
433123,
},
["Minor Finds - Artifact Loot Controller [DNT]"] = {
433125,
},
["10.2.5 HSAnn - HS Minion  - Transform - Scarlet Crusader"] = {
433127,
},
["Ping: Interrupt [DNT]"] = {
433129,
},
["Grant Kill Credit: conversation heard [DNT]"] = {
433130,
},
["[DNT] Interjection Override Aura"] = {
433131,
},
["Let Them Finish"] = {
433132,
},
["Interject"] = {
433133,
},
["10.2.5 HSAnn - HS Minion  - Divine Shield"] = {
433134,
},
["[DNT] Finish Investigating pt. 2"] = {
433136,
},
["[DNT] Finish Investigating pt. 1"] = {
433137,
},
["10.2.5 HSAnn - HS Minion  - Transform - Alleycat"] = {
433138,
},
["Ping: outbreak started [DNT]"] = {
433139,
},
["Grant Kill Credit: magni dagran retreated [DNT]"] = {
433140,
},
["[DNT] Delayed kill credit: magni & dagran retreat"] = {
433141,
},
["[DNT] MDD post-scene teleport"] = {
433142,
},
["[DNT] Attach investigation area trigger"] = {
433143,
},
["[DNT] Guardian Ping + Root w/anim + Remove leash"] = {
433145,
},
["[DNT] Fog Aura"] = {
433148,
},
["10.2.5 HSAnn - HS Minion  - Transform - Tabby Cat"] = {
433150,
},
["Play Non-Collectible Card"] = {
433151,
},
["Grant Kill Credit: Clue Slate 01 [DNT]"] = {
433153,
},
["Grant Kill Credit: Clue Slate 02 [DNT]"] = {
433154,
},
["Grant Kill Credit: Clue Slate 03 [DNT]"] = {
433155,
},
["Grant Kill Credit: Clue Slate 04 [DNT]"] = {
433156,
},
["Grant Kill Credit: Clue Slate 05 [DNT]"] = {
433157,
},
["Grant Kill Credit: Clue Slate 06 [DNT]"] = {
433158,
},
["Grant Kill Credit: Clue Slate 07 [DNT]"] = {
433159,
},
["Grant Kill Credit: Clue Slate 08 [DNT]"] = {
433160,
},
["Grant Kill Credit: Foreman scroll Found (any) [DNT]"] = {
433161,
},
["[DNT] Taelloch Cave COMBAT PHASE aura"] = {
433162,
},
["Ping: Blockage inspected [DNT]"] = {
433163,
},
["[DNT] blockage destroyed"] = {
433164,
},
["Grant Kill Credit: Memory viewed [DNT]"] = {
433165,
},
["[DNT] Timeline Scene: The Foreman's Memory"] = {
433166,
},
["Grant Kill Credit: gem examined [DNT]"] = {
433167,
},
["Ping: Q8 accepted [DNT]"] = {
433168,
},
["Portal to Feathermoon Stronghold"] = {
433173,
},
["Holy Flamethrower"] = {
433176,
},
["Inspect Scout"] = {
433181,
},
["Potion Spillover"] = {
433187,
},
["Flask Spillover"] = {
433188,
},
["10.2.5 HSAnn - HS Minion  - Transform - Cairne Bloodhoof"] = {
433192,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baine Bloodhoof"] = {
433193,
},
["Darktide"] = {
433198,
433691,
442657,
448225,
466926,
466937,
467328,
467335,
1225399,
1230931,
1253569,
1258788,
1269636,
1279519,
1286883,
},
["Hazardous Beam"] = {
433200,
442528,
},
["[DNT] Quest - Kill Credit - Picked Up - Item"] = {
433201,
},
["[DNT] Quest - Kill Credit - Picked Up - Spell"] = {
433203,
},
["[DNT] Theater - Builder (RPS)"] = {
433218,
},
["[DNT] Theater - Cancel Builder (RPS)"] = {
433222,
},
["Invisible Aura"] = {
433229,
},
["Phial Spillover"] = {
433230,
},
["Conversation/Kill Credit"] = {
433231,
},
["Stalactite Smash"] = {
433236,
433238,
433260,
},
["[DNT] Darkness wave"] = {
433241,
433276,
},
["Rubble Credit [DNT]"] = {
433242,
},
["Summon Nightclaw"] = {
433243,
433247,
},
["Minecart Explosion"] = {
433245,
},
["[DNT] Scenario Aura"] = {
433250,
},
["Explosion Timer [DNT]"] = {
433258,
433259,
},
["Will of the Machine"] = {
433261,
},
["[DNT] Combat Phase - Aura"] = {
433262,
},
["Kuldas Channel [DNT]"] = {
433266,
},
["[DNT] Rocket Item"] = {
433268,
},
["[DNT] Rocket Item - Jump Charge"] = {
433269,
},
["[DNT] Rocket Item - Jump Charge - Land - Eject Passengers"] = {
433272,
},
["[DNT] Darkness wave visual"] = {
433277,
},
["Ore Toss"] = {
433285,
453857,
},
["Food Hit"] = {
433286,
},
["Spider Kill Credit [DNT]"] = {
433289,
},
["Nebb and Snubjaw Conversation [DNT]"] = {
433291,
},
["Construction Window: Algari Potion Cauldron"] = {
433295,
},
["Algari Potion Cauldron Tracker (DNT)"] = {
433296,
433297,
},
["Parasitic Infestation"] = {
433301,
},
["Holding an Egg [DNT]"] = {
433308,
},
["Not Visible Aura [DNT]"] = {
433318,
},
["Kill Credit and Conversation [DNT]"] = {
433319,
},
["Create Algari Mana Potion (DNT)"] = {
433322,
433332,
433342,
},
["Create Cavedweller's Delight (DNT)"] = {
433323,
433333,
433343,
},
["Create Slumbering Soul Serum (DNT)"] = {
433324,
433334,
433344,
},
["Create Draught of Silent Footfalls (DNT)"] = {
433325,
433335,
433345,
},
["Create Draught of Shocking Revelations (DNT)"] = {
433326,
433336,
433346,
},
["Create Grotesque Vial (DNT)"] = {
433327,
433337,
433347,
},
["Create Potion of Unwavering Focus (DNT)"] = {
433328,
433338,
433348,
},
["Create Frontline Potion (DNT)"] = {
433329,
433339,
433349,
},
["Create Tempered Potion (DNT)"] = {
433330,
433340,
433350,
},
["Create Potion of the Reborn Cheetah (DNT)"] = {
433331,
433341,
433351,
},
["[DNT] Item - Rocket - Land"] = {
433353,
},
["Return to Dungeon Entrance"] = {
433367,
},
["[DNT] Item - Rocket - Mount"] = {
433372,
},
["[DNT] Item - Rocket - Boost"] = {
433379,
},
["[DNT] Item - Rocket - Boost - Start"] = {
433381,
},
["Wall of Swarmspikes"] = {
433382,
433383,
433384,
433385,
},
["[DNT] Item - Rocket - Boost - Gravity"] = {
433386,
},
["[DNT] Bind"] = {
433388,
443315,
443316,
},
["Extract Gem"] = {
433397,
436521,
1223467,
},
["[DNT] Tutorial Complete"] = {
433399,
},
["Skitter Charge"] = {
433403,
433405,
433406,
450194,
450197,
450198,
},
["[DNT] Tracking"] = {
433404,
1245832,
1245944,
},
["Web Mine"] = {
433409,
433419,
},
["Evacuated"] = {
433413,
},
["Kill Credit - Large [DNT]"] = {
433415,
},
["Override Bar [DNT]"] = {
433416,
460465,
472569,
},
["Dismount Stormrook"] = {
433420,
434516,
},
["Nerubian Silk Baloon Mine - Long"] = {
433423,
},
["Summon Gryphadin"] = {
433424,
},
["Fade Web - 2.5"] = {
433429,
433437,
},
["Web - 2.5"] = {
433430,
},
["Spawn Corpse Marker"] = {
433431,
},
["Web - 5"] = {
433435,
453926,
},
["[DNT] Alleria holding blade"] = {
433439,
},
["Web - 10"] = {
433440,
453944,
},
["Fade Web - 10"] = {
433441,
},
["Web Launch"] = {
433448,
433449,
433450,
433513,
458982,
459000,
459004,
459006,
459012,
},
["Nerubian"] = {
433453,
433454,
434110,
439808,
441551,
446312,
446315,
449503,
449699,
451030,
452752,
452753,
452763,
453240,
453501,
455390,
464869,
1295497,
},
["[DNT] Revive Teammate - Override"] = {
433470,
},
["[DNT] Revive"] = {
433471,
},
["Phase Blades"] = {
433475,
433518,
433519,
433869,
433877,
433880,
433897,
434155,
435143,
442984,
454721,
460161,
464224,
464225,
464227,
464231,
464232,
464233,
},
["Teleport to Coreway [DNT]"] = {
433477,
},
["End Scene [DNT]"] = {
433478,
},
["[DNT] Web Wall - Aura"] = {
433493,
},
["Mount Getaway Flyer"] = {
433496,
442291,
},
["Fang's Bite"] = {
433509,
},
["Resurrecting Crew Member"] = {
433515,
434438,
436758,
},
["[DNT]Give Player Conch Whistle"] = {
433516,
},
["Frost Cosmetic [DNT]"] = {
433525,
},
["Kneel Working with Nail [DNT]"] = {
433538,
},
["Brushing [DNT]"] = {
433540,
471611,
1301524,
},
["Vigor Cache"] = {
433547,
},
["Crystallization"] = {
453210,
},
["Rite of Sanctification"] = {
433550,
},
["10.2.5 HSAnn - HS Minion  - Transform - Arcane Golem"] = {
433553,
},
["Towing Golden Egg"] = {
433555,
433556,
443308,
443463,
},
["10.2.5 HSAnn - HS Minion  - Transform - Hogger"] = {
433557,
},
["Golden Egg Visual"] = {
433561,
},
["Scrit Follower Summon [DNT]"] = {
433562,
},
["Golden Egg Movement"] = {
433563,
443467,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Grover Tender"] = {
433564,
},
["Nebb Follower Maintain Aura [DNT]"] = {
433566,
},
["Mole Machine Entrance"] = {
433567,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Arcane Golem"] = {
433570,
},
["Rite of Adjuration"] = {
433584,
},
["10.2.5 HSAnn - HS Table - Table Turn Aura"] = {
433601,
},
["Flame Visual"] = {
433602,
},
["For Whom the Bell Tolls"] = {
433618,
},
["Call Mole Machine"] = {
433642,
433643,
435558,
1217905,
1217906,
},
["Alternate End [DNT]"] = {
433645,
},
["10.2.5 HSAnn - HS Minion  - Transform - Gnoll - Hogger End of Your Turn"] = {
433652,
},
["10.2.5 HSAnn - HS Minion - Buff - Taunt"] = {
433663,
},
["[DNT] Ozumat"] = {
433664,
},
["10.2.5 HSAnn - HS Minion  - End of Your Turn - Baron Geddon"] = {
433675,
},
["[DNT] Clues Kill Credit"] = {
433680,
},
["[DNT] Player - Game Starting Aura"] = {
433686,
},
["Cancel Totem Marker Aura [DNT]"] = {
433687,
},
["Shadow Orb Visual"] = {
433690,
},
["Leave Minecart"] = {
433694,
},
["Despawn Totem Ping [DNT]"] = {
433695,
},
["Minor Find - Totem Area Trigger - Need Excavation Aura [DNT]"] = {
433696,
},
["[DNT] Pages Acquired"] = {
433697,
433698,
},
["10.2.5 HSAnn - HS Spell  - Ragnaros - EndYourTurn"] = {
433701,
},
["Channel: Show-Off (Shadow) [DNT]"] = {
433709,
},
["Earthrender"] = {
433712,
433714,
433715,
},
["One with the Darkness"] = {
433716,
},
["Aegis of Ironforge"] = {
434904,
},
["Cut Webbing"] = {
433727,
433756,
433836,
},
["[DNT] Eadweard Area"] = {
433735,
},
["Gnomish Gravity Launcher"] = {
433743,
433744,
433783,
433784,
433787,
433789,
433851,
},
["Ceaseless Swarm"] = {
433746,
433747,
1242046,
},
["[DNT]Pen Plant Kill Credit"] = {
433750,
},
["Holy Visual [DNT]"] = {
433754,
},
["10.2.5 HSAnn - HS Spell - Arcane Explosion"] = {
433760,
},
["Traitor's Ambition Risen"] = {
433763,
},
["Gryphon Ride [DNT]"] = {
433764,
433767,
439842,
1312039,
1312041,
},
["Eye of the Swarm"] = {
433765,
433766,
433779,
434408,
435151,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Ancient of Lore"] = {
433775,
},
["[DNT] 10FX Void Beam, Cosmic -> STATE_OMNI"] = {
433782,
},
["Grasping Slash"] = {
433785,
},
["Immune to Prey [DNT]"] = {
433788,
},
["Erratic Energy"] = {
433795,
433798,
},
["[DNT] Play Anduin Struggle RTC"] = {
433812,
},
["Loss!"] = {
433816,
},
["TEMP [DNT]"] = {
433818,
},
["Huge Shadow Portal Visual"] = {
433833,
},
["Kill Credit and Dummy Ping [DNT]"] = {
433837,
455517,
1225374,
},
["Phase: Kobyss Stealthed"] = {
433838,
},
["Eyes of the Sentinels"] = {
433839,
},
["Inspect Body"] = {
433842,
},
["Rites of Flame"] = {
433846,
},
["Rites of Lightning"] = {
433847,
},
["Rites of Metal"] = {
433848,
},
["Angle Test"] = {
433849,
},
["Sleep Zzz [DNT]"] = {
433852,
},
["10.2.5 HSAnn - HS Spell  - Attack - Forbidden Words"] = {
433854,
},
["Lightning Strike - Impact [DNT]"] = {
433860,
},
["Currency Drop [DNT]"] = {
433870,
},
["Currency Award [DNT]"] = {
433872,
},
["Companion Ability"] = {
433878,
},
["Boost!"] = {
433881,
},
["10.2.5 HSAnn - HS Spell  - Attack - Shadow Word: Ruin"] = {
433886,
},
["Vampiric Strike"] = {
433899,
434422,
434674,
},
["10.2.5 HSAnn - HS Spell  - Attack - Pyroblast"] = {
433902,
},
["Lifting Cat"] = {
433904,
440657,
440659,
440660,
472374,
},
["[DNT] Summon Cat"] = {
433906,
},
["[DNT] Get Thread"] = {
439862,
},
["[DNT] Kuldas Machine Speaker Ritual - Cosmetic Channel"] = {
433923,
},
["Warlock Visual [DNT]"] = {
433926,
},
["Breakable WAHammer - Kneeling - 01"] = {
433927,
},
["Moonwell Prayer [DNT]"] = {
433929,
},
["Unstable Barrage"] = {
433930,
},
["Nature Beam [DNT]"] = {
433933,
},
["Reading [DNT]"] = {
433937,
},
["[DNT] Play Restore the Flame RTC"] = {
433941,
},
["[DNT] Awakening The Machine Start/Teleport"] = {
433947,
},
["[DNT] Helm Credit - Elemental"] = {
433950,
},
["Mage Visual [DNT]"] = {
433952,
433959,
},
["[DNT] Summon - Random Chance"] = {
433953,
433960,
455506,
},
["Dig Up!"] = {
433964,
},
["Arathi Bomb"] = {
433966,
434670,
448462,
448465,
451077,
451089,
451090,
},
["[DNT] Alt Skip"] = {
433967,
},
["Crawler Venom"] = {
433968,
434080,
438941,
},
["[DNT] Broadcast Text"] = {
433971,
},
["[DNT] Teleport: Vale of Eternal Blossoms"] = {
433979,
441157,
},
["Dragging Webbed Victim [DNT]"] = {
433999,
434002,
},
["10.2.5 HSAnn - HS Spell  - Buff - Righteousness"] = {
434016,
},
["Worgen Flight Form"] = {
434017,
},
["Algari Prospecting"] = {
434018,
},
["Algari Crushing"] = {
434020,
},
["RAF No AI Re-evaluate"] = {
434023,
},
["[DNT] Mechano-Hog Timer"] = {
434026,
},
["World Quests & Adventure Mode"] = {
434027,
1234841,
},
["[DNT] Player Tracker - Has Not Killed"] = {
434032,
},
["Blood-Soaked Ground"] = {
434033,
434034,
},
["[DNT] Hold Dream Orb"] = {
434035,
},
["[DNT] Hold Nature Orb"] = {
434036,
},
["Widget Icons - Water [DNT]"] = {
434039,
},
["Widget Icons - Earth [DNT]"] = {
434040,
},
["Widget Icons - Air [DNT]"] = {
434041,
},
["Delves Ability"] = {
434042,
434043,
434240,
},
["Targeting Trigger"] = {
434046,
434848,
436131,
436135,
436137,
442369,
462793,
},
["[DNT] Summon - Drakonid"] = {
434047,
},
["Flame Trap"] = {
434048,
},
["Darkfire Barrage"] = {
434049,
},
["[DNT] Summon - Djaradin"] = {
434052,
},
["Summon Spiders from Grub Eggs [DNT]"] = {
434054,
},
["[DNT] Summon - Tuskarr A"] = {
434055,
},
["[DNT] Summon - Tuskarr B"] = {
434056,
},
["[DNT] Summon - Centaur"] = {
434057,
},
["[DNT] Summon - Scarabs"] = {
434058,
},
["[DNT] Summon - Gnolls"] = {
434059,
},
["10.2.5 HSAnn - HS Table - Stool - Your Turn"] = {
434066,
435764,
},
["10.2.5 HSAnn - HS Table - Stool - NOT Your Turn"] = {
434067,
},
["Summon Cannon Vehicle"] = {
434068,
},
["Large Site - Pull Weeds 1 - Talking Head"] = {
434074,
},
["Large Site - Pull Weeds 2 - Talking Head"] = {
434076,
},
["Dark Rebound"] = {
434078,
},
["[DNT] Awakening The Machine End/Teleport"] = {
434082,
},
["10.2.5 HSAnn - HS Minion - Buff - Hand of Protection"] = {
434086,
},
["Bottled Time"] = {
434097,
434099,
434104,
434117,
},
["Conversation Aura - Sitting: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
434103,
},
["Hold Parasol"] = {
434106,
},
["Wrangle Beetle"] = {
434115,
},
["Wrangled Beetle"] = {
434118,
},
["[DNT]Cancel Beetle Lasso"] = {
434121,
},
["[DNT]Wrangle Beetle Kill Credit"] = {
434124,
},
["Bloody Fortitude"] = {
434136,
},
["Earthen Healing Pool VFX [DNT]"] = {
434142,
},
["Infliction of Sorrow"] = {
434143,
460049,
},
["Parrot Snacks"] = {
434148,
434149,
434219,
434224,
},
["[DNT]Beetle Phase Kill Credit"] = {
434147,
435179,
},
["[DNT] Void Zone - Parrot Snacks - Spawn Setup"] = {
434150,
},
["Gift of the San'layn"] = {
434152,
434153,
},
["Work Orders"] = {
434158,
434161,
},
["Visceral Strength"] = {
434159,
461130,
1234532,
1237848,
},
["[DNT] Research Site 02 - Complete Cover"] = {
434169,
},
["[DNT] Research Site 02 - Tracking"] = {
434170,
434171,
434172,
},
["Chipped Tooth"] = {
434174,
},
["[DNT] Research Site 01 - Tracking"] = {
434175,
434176,
434177,
},
["[DNT] Research Site 01 - Complete Cover"] = {
434178,
},
["[DNT] Research Site 03 - Tracking"] = {
434179,
434180,
434181,
},
["[DNT] Research Site 03 - Complete Cover"] = {
434182,
},
["[DNT] Research Site 04 - Tracking"] = {
434183,
434184,
434185,
},
["[DNT] Research Site 04 - Complete Cover"] = {
434186,
},
["[DNT] Research Site 05 - Tracking"] = {
434187,
434188,
434189,
},
["[DNT] Research Site 05 - Complete Cover"] = {
434190,
},
["[DNT] Research Site 06 - Tracking"] = {
434191,
434192,
434193,
},
["[DNT] Research Site 06 - Complete Cover"] = {
434194,
},
["Channel: Read Floating Book [DNT]"] = {
434195,
},
["[DNT] Weekly Wrapper - Complete Cover"] = {
434197,
434198,
434199,
434200,
434201,
434202,
434203,
434750,
434928,
434929,
434930,
434931,
434932,
434933,
434934,
434936,
434937,
434938,
434939,
434940,
434944,
434945,
},
["[DNT] Dummy Aura - VFX"] = {
434204,
434205,
434206,
434207,
},
["Ambient Void"] = {
434213,
},
["[DNT] Dome"] = {
434214,
1232898,
},
["[DNT] Player Tracker"] = {
434216,
434217,
},
["Apply Pheromones"] = {
434225,
434232,
441850,
441852,
441853,
441857,
441955,
444978,
444980,
445199,
},
["Strange Snowman"] = {
434243,
434247,
},
["Blood Beast"] = {
434237,
439226,
460605,
},
["[DNT] Build the Set - Rock01"] = {
434241,
},
["Blood Clot"] = {
434242,
439209,
439210,
},
["The Blood is Life"] = {
434260,
},
["Control of the Dream"] = {
434249,
},
["Alleria's Dark Rush"] = {
434253,
},
["[DNT] Build the Set - Rock02"] = {
434256,
},
["[DNT] Build the Set - Haystack"] = {
434258,
},
["[DNT] Build the Set - Tree"] = {
434259,
},
["Pact of the San'layn"] = {
434261,
},
["[DNT]Complete Beetle Ranch Tracking Quests"] = {
434262,
},
["Sanguine Scent"] = {
434263,
},
["Rope Beam [DNT]"] = {
434265,
},
["Switch Focus"] = {
434266,
},
["Elements Unleashed"] = {
434271,
434272,
434282,
434287,
434290,
434297,
434305,
434307,
434308,
434309,
434331,
434332,
434334,
434335,
434336,
434342,
434343,
434344,
434345,
434346,
434347,
},
["Faerin's Spear Strike"] = {
434277,
},
["10.2.5 HSAnn - HS Table - Stool - Sit at Stool"] = {
434278,
},
["Holding Fuse"] = {
434279,
450651,
450652,
450653,
},
["Echo of Renilash"] = {
434281,
},
["Become Shadow"] = {
434283,
},
["[DNT]Ping Beetle Aura"] = {
434286,
},
["Reading Catalogue"] = {
434292,
},
["Ballista Strike"] = {
434294,
434296,
434364,
434365,
434366,
445458,
},
["[DNT]Scarab Lord Energy"] = {
434302,
},
["Eastern Hospitality"] = {
434303,
},
["[DNT]Scarab Lord Power Bar Color"] = {
434304,
},
["Territorial Spiderling"] = {
434311,
440396,
1277788,
},
["[DNT] Actor Dispute Delay 01D"] = {
434328,
},
["[DNT] Actor Dispute Delay 02D"] = {
434329,
},
["[DNT] Ping Guardian"] = {
434337,
442326,
443587,
471224,
},
["[DNT] 11.0 Z1 - Theater - Build the Set Increment (RPS)"] = {
434338,
},
["Deephaul Crystal"] = {
434339,
},
["[DNT] Currency Reward"] = {
434340,
434341,
},
["Apply Poultice Poison Splash [DNT]"] = {
434349,
},
["Surekian Tethers"] = {
441584,
442384,
442449,
442814,
},
["Ember Flash"] = {
434360,
434362,
434363,
},
["[DNT] CTF Turn In Circle Visual"] = {
434368,
},
["[DNT] Horde Capture"] = {
434375,
},
["Keg of Cinderbrew Mead"] = {
434378,
437172,
},
["Help Me!"] = {
434379,
434386,
},
["Overwriting Shadecaster"] = {
434380,
},
["[DNT] Holographic Emitter Projection"] = {
434389,
},
["Event if Ch3 Q08a/b Both Accepted [DNT]"] = {
434411,
},
["Awakened Raid"] = {
434417,
},
["[DNT] Grave Res Monitor"] = {
434419,
},
["Overclocked Reap"] = {
434421,
},
["Hook Slam"] = {
434437,
468587,
},
["Waterworks Final Lever Activation Credit [DNT]"] = {
434440,
},
["Hidden Form"] = {
434448,
},
["Rescue Arathi Villager  [DNT]"] = {
434450,
434472,
},
["World Boss - Strunraan"] = {
434451,
},
["World Boss - Basrikron"] = {
434452,
},
["Place Sticky Cinderhoney"] = {
434453,
},
["World Boss - Bazual"] = {
434455,
},
["World Boss - Liskanoth"] = {
434456,
},
["World Boss - Zaqali Elders"] = {
434457,
},
["World Boss - Aurostor"] = {
434458,
},
["Rescue Arathi Villager [DNT]"] = {
434463,
},
["Place Boiling Cinderbrew"] = {
434464,
},
["Place Explosive Pollen"] = {
434467,
},
["[DNT] RP Chat Bubble on Wrathion"] = {
434478,
},
["[DNT] Finale Client Scene - Unit Kill Credit"] = {
434480,
},
["Airship Client Scene"] = {
434483,
434797,
},
["Relative Scenes"] = {
434490,
437144,
},
["[DNT] Scene Complete"] = {
434491,
1261257,
},
["Summon Spiders on Infested Worm Death [DNT]"] = {
434494,
},
["Moon Brand"] = {
434496,
434497,
434501,
},
["[DNT] Serving Cinderbrew"] = {
434502,
},
["Guzzle Cinderbrew"] = {
434505,
},
["Full of Cinderbrew"] = {
434507,
},
["[DNT] Ladder Interact Kill Credit"] = {
434509,
},
["11.0 Z2 - Max Level - CH3 - Waterworks - Water Tornado"] = {
434510,
},
["Defense Credit [DNT]"] = {
434511,
},
["[DNT] Teleport Out Of Scenario"] = {
434513,
464530,
},
["Meadery Defense [DNT]"] = {
434514,
},
["Pause Preparations"] = {
434517,
},
["Remove Defense"] = {
434525,
},
["WAShovelLoop Channel w/ Shovel"] = {
434529,
1251327,
},
["Deadly Amber"] = {
434537,
},
["Quick Amber"] = {
434538,
},
["Masterful Amber"] = {
434539,
},
["Versatile Amber"] = {
434540,
},
["Deadly Emerald"] = {
434541,
},
["Quick Emerald"] = {
434542,
},
["Masterful Emerald"] = {
434543,
},
["Versatile Emerald"] = {
434544,
},
["Deadly Onyx"] = {
434545,
},
["Quick Onyx"] = {
434546,
},
["Masterful Onyx"] = {
434547,
},
["Versatile Onyx"] = {
434548,
},
["Deadly Ruby"] = {
434549,
},
["Quick Ruby"] = {
434550,
},
["Masterful Ruby"] = {
434551,
},
["Versatile Ruby"] = {
434552,
},
["Deadly Sapphire"] = {
434553,
},
["Quick Sapphire"] = {
434554,
},
["Masterful Sapphire"] = {
434555,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 3 (RPS)"] = {
434556,
},
["[DNT] RP Chat Bubble on Kalecgos"] = {
434557,
},
["Crawler Egg"] = {
434558,
},
["Versatile Sapphire"] = {
434563,
},
["[DNT] Spider Vehicle"] = {
434564,
},
["Shoot Web"] = {
434571,
1232646,
},
["Adjust Credit [DNT]"] = {
434572,
},
["Push Empty Cart"] = {
434575,
},
["Reset Credit [DNT]"] = {
434580,
},
["Mineral Pools"] = {
434581,
448314,
},
["Cancel Defense Scene [DNT]"] = {
434585,
},
["[DNT] Spiderling Summon"] = {
434590,
434591,
434592,
},
["[DNT] RP Chat Bubble on Shaw"] = {
434594,
},
["[DNT] Self Web Spinning"] = {
434596,
},
["Defense Blocker [DNT]"] = {
434597,
},
["Steel Traps"] = {
434642,
434680,
434682,
434683,
449137,
449138,
449181,
449189,
449195,
450579,
1226270,
},
["[DNT] RP Chat Bubble on Emberthal"] = {
434601,
},
["[DNT] Summon Vehicle"] = {
434605,
436212,
},
["Teleport Down [DNT]"] = {
434616,
},
["Stormrook Feather"] = {
434625,
},
["[DNT] Mask Carved"] = {
434626,
454569,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 5 (RPS)"] = {
434629,
},
["Event if Ch3 Q02a/b Both Accepted [DNT]"] = {
434641,
435225,
},
["Mineral Bath"] = {
434646,
434647,
434648,
},
["[DNT] Summon Nerubian"] = {
434658,
},
["Jump to Random Location [DNT]"] = {
434660,
},
["Cosmetic Blue Aura [DNT]"] = {
434663,
},
["View Telescope [DNT]"] = {
434665,
},
["Necrotic Dart"] = {
434673,
},
["[DNT] Drink Tray"] = {
434685,
},
["Scout's Fear"] = {
434686,
},
["Scout's Courage"] = {
434687,
},
["Drop Drinks"] = {
434692,
470006,
},
["Stormrooks Favor"] = {
461868,
},
["Brutal Crush"] = {
434697,
434702,
},
["Carry Earthen"] = {
434699,
434719,
434720,
},
["Fast Draw"] = {
434701,
},
["Tenderized"] = {
434705,
},
["Cancel Carry Earthen [DNT]"] = {
434716,
},
["Zekvir"] = {
434718,
463425,
464114,
470782,
},
["(DNT) Swirling Debris"] = {
434729,
},
["[DNT] Summon Rock Elementals"] = {
434730,
},
["Azj-Kahet Pheromones"] = {
434733,
434977,
434978,
434980,
434981,
434982,
434983,
443240,
443248,
443295,
},
["Compliments of the Chef"] = {
434743,
434745,
},
["Throw Chair"] = {
434756,
434758,
},
["[DNT] Summon Elemental Visual"] = {
434759,
},
["[DNT] Aggro Ping"] = {
434760,
434810,
434811,
434812,
},
["Apocalyptic Speech"] = {
434769,
434770,
},
["Mean Mug"] = {
434773,
},
["Carnivorous Contest"] = {
449268,
458129,
458458,
470667,
},
["Bring Down the Web"] = {
434781,
434783,
434785,
442227,
442243,
},
["Explosive Pollen"] = {
434784,
},
["Ground Credit [DNT]"] = {
434787,
},
["Large Credit [DNT]"] = {
434788,
},
["Play ATU Client Scene"] = {
434789,
434809,
474185,
},
["Flying Credit [DNT]"] = {
434790,
},
["Play ATU ARTC part 2"] = {
434791,
},
["Resonant Barrage"] = {
439347,
},
["Explorers' League Rope"] = {
434794,
443458,
444733,
444734,
444738,
444739,
446021,
459223,
1217163,
1220720,
1220722,
1247736,
},
["[DNT] Cancel Minigame"] = {
434795,
446037,
},
["Swarmspike Recoil"] = {
434798,
446036,
},
["Horrifying Shrill"] = {
434802,
},
["[DNT] Passenger Ping"] = {
434820,
434823,
},
["Attack Blocker [DNT]"] = {
434825,
},
["Cancel Attack Blocker [DNT]"] = {
434826,
},
["10.2.5 HSAnn - HS Spell  - Wounded"] = {
434836,
},
["10.2.5 HSAnn - HS Minion  - Transform - Charged Devilsaur"] = {
434840,
},
["[DNT] 11.0 Z1 - Max Level - 01B - Phasing Undo"] = {
434845,
},
["Generic - WAHammer"] = {
434847,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Triage Conversation"] = {
434850,
},
["[DNT] 11.0 Z1 - Max Level - Triage Conversation Ends"] = {
434853,
},
["[DNT] Void Zone - Teleport - Game - With Fall"] = {
434861,
},
["[DNT] Void Zone - Teleport - Game - With Glide"] = {
434862,
},
["Crash Landing!"] = {
434863,
},
["[DNT] Fall - Land- Explosion"] = {
434866,
},
["[DNT] 11.0 Z1 - Max Level - Lufsela Cornered"] = {
434870,
},
["[DNT] Void Zone - Ride Squad Leader Vehicle"] = {
434872,
},
["[DNT] Webbed Up Visual"] = {
434873,
},
["[DNT] 11.0 Z1 - Max Level - Lufsela Recruitment Conversation Ends"] = {
434874,
},
["Work Channel W/ Pickaxe"] = {
434875,
},
["[DNT] Player Vehicle Aura - Barrel"] = {
434878,
},
["[DNT] Ride Party Leader"] = {
434879,
},
["Star Bomb"] = {
434894,
434908,
434972,
434975,
1215075,
1215085,
},
["[DNT] Teleport to Party Leader"] = {
434885,
},
["Test Item B"] = {
434895,
434897,
434899,
},
["[DNT] Barrel Glider"] = {
434902,
},
["DNT In the game!"] = {
434911,
},
["Zirix Credit [DNT]"] = {
434917,
},
["Finish Zirix!"] = {
434918,
},
["Uncalibrated Zap"] = {
434921,
435516,
},
["Recently Zapped"] = {
434925,
},
["Void Swirl Visual [DNT]"] = {
434952,
},
["[DNT] Lufsela Guardian"] = {
434955,
},
["[DNT] Lufsela Guardian Aura"] = {
434956,
},
["[DNT] 11.0 Z1 - Max Level - 01C - Phasing Undo"] = {
434958,
},
["Steadfast as the Peaks"] = {
434970,
437152,
456303,
},
["Snuffle for Truffles"] = {
434989,
},
["[DNT] 11.0 Z1 - Max Level - 01D - Phasing Undo"] = {
434991,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Phasing Undo"] = {
434992,
},
["[DNT]Generic One-off Heart Visual"] = {
434997,
},
["High Steaks"] = {
434998,
434999,
435000,
435003,
435004,
},
["[DNT] Hold"] = {
435019,
1216187,
1216857,
1217007,
1217319,
},
["[DNT] Absorb Time"] = {
435026,
},
["Unraveling"] = {
446926,
458494,
1292242,
1296386,
1296390,
1296393,
1314070,
},
["The Void's Embrace"] = {
435041,
},
["Event if Ch3 Q08a/b Both Completed or ready to hand in [DNT]"] = {
435089,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Fly and Talk Conversation"] = {
435090,
},
["[DNT] 11.0 Z1 - Shraubendre Corkscrew (RPS)"] = {
435092,
},
["(DNT) dont use"] = {
435094,
},
["Grind Clay Brick"] = {
435096,
},
["No Owner"] = {
435114,
},
["[DNT]Feral Beetle Dig Visual"] = {
435121,
},
["Chef's Seasoning"] = {
435129,
435311,
},
["Delicious"] = {
435135,
},
["Into the Machine - Abandon"] = {
435140,
},
["Into the Machine - Abandon - Teleport"] = {
435142,
},
["[DNT] Bronze Hands"] = {
435170,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Phasing Undo"] = {
435171,
435554,
},
["[DNT] Spark"] = {
435172,
},
["[DNT] Growing"] = {
435174,
},
["[DNT] Timerunning Spawn"] = {
435176,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Despawn Clones"] = {
435181,
},
["[DNT] Champion of Eternus"] = {
435182,
},
["[DNT] Summon Eternus"] = {
435183,
},
["[DNT]Niffen Researcher"] = {
435184,
},
["Shadow Whirl Visual"] = {
435194,
},
["[DNT] Fall - Land - Explosion - Damage"] = {
435202,
},
["Waterworks - Wax Left Destruction Credit [DNT]"] = {
435207,
},
["[DNT] Unwind Injury - Cover"] = {
435209,
},
["[DNT] Void Zone - Teleport with Facing Script Effect"] = {
435216,
},
["Sloshmuck Wet Impact Dummy"] = {
435220,
},
["[DNT] Helm Credit - Dragonkin"] = {
435229,
},
["Insightful Blasphemite"] = {
435488,
},
["Summon ZZ-01-47"] = {
435231,
435236,
441581,
441582,
441753,
441754,
},
["Fearbreaker"] = {
435238,
435240,
435242,
},
["Rot Frenzy"] = {
435239,
},
["Dagran Holo Activate"] = {
435264,
},
["11.0 Z2 - CH3 - Q8 - Dagran Holo Creation"] = {
435266,
},
["Cosmetic Swirl"] = {
435267,
},
["Force Lock"] = {
435274,
1254729,
},
["Carrying Plank [DNT]"] = {
435277,
},
["Carrying Plank B [DNT]"] = {
435281,
},
["Shadowvein Power Substation Activation Credit [DNT]"] = {
435284,
},
["Tank Modifiers"] = {
435285,
1266066,
1266073,
},
["Kill Credit and Summon"] = {
435303,
},
["Spreading Shadows"] = {
435304,
435309,
},
["Eternal Flame Corrupted [DNT]"] = {
435306,
},
["Light Dash"] = {
435308,
441804,
453563,
1248158,
},
["Speech Client Scene"] = {
435315,
},
["[DNT] Speech Client Scene - Unit Kill Credit"] = {
435316,
},
["Culminating Blasphemite"] = {
435500,
},
["Elusive Blasphemite"] = {
435501,
},
["Enduring Bloodstone"] = {
435550,
435551,
},
["Gilded Vial"] = {
435323,
},
["Engraved Gemcutter"] = {
435324,
},
["Decorative Lens"] = {
435325,
},
["Marbled Stone"] = {
435326,
},
["Inverted Prism"] = {
435327,
},
["Hulking Crash"] = {
435341,
445123,
445290,
},
["Elemental Focusing Lens"] = {
461180,
},
["Prismatic Null Stone"] = {
436023,
},
["Captured Starlight"] = {
460527,
460529,
},
["Algari Amber Prism"] = {
435337,
},
["Algari Emerald Prism"] = {
435338,
},
["Algari Ruby Prism"] = {
435339,
},
["[DNT] Play Faerin Rallying Speech RTC"] = {
435340,
},
["Mix Honey and Clay"] = {
435347,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Totem Backpack (RPS)"] = {
435364,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Remove Totem (RPS)"] = {
435365,
},
["Timestorm"] = {
435366,
438549,
},
["Interact with Mortar"] = {
435368,
},
["Algari Onyx Prism"] = {
435369,
},
["Algari Sapphire Prism"] = {
435370,
},
["Radiant Loupes"] = {
435371,
},
["Incanter's Shard"] = {
435373,
},
["Right-Handed Magnifying Glass"] = {
435375,
},
["Storyteller's Glasses"] = {
435377,
},
["Malleable Band"] = {
435379,
},
["Malleable Pendant"] = {
435380,
},
["Ring of Earthen Craftsmanship"] = {
435384,
},
["Amulet of Earthen Craftsmanship"] = {
435385,
},
["Cubic Blasphemia"] = {
438874,
},
["Starless Night"] = {
435405,
435411,
435413,
435414,
436705,
438113,
440709,
},
["Gripping the Enemy"] = {
435412,
},
["Pressure Rising..."] = {
435416,
},
["And Rising..."] = {
435421,
},
["Blue Selection"] = {
435422,
},
["Fuse Warning [DNT]"] = {
435424,
},
["[DNT] Override Honey In Hands"] = {
435429,
},
["[TCC]"] = {
435433,
},
["The Crystal Changes"] = {
435434,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Saved (RPS)"] = {
435435,
},
["Battery Ping [DNT]"] = {
435436,
435497,
435498,
},
["Spawn Feign Death (Covered in insects)"] = {
435438,
},
["Battery Visible [DNT]"] = {
435441,
},
["Put Fire Honey Down"] = {
435456,
},
["Cinderbrew Keg"] = {
435458,
},
["First Rate Mate"] = {
435460,
1257559,
},
["(DNT) Cancel Aura - Cinderbrew Keg"] = {
435464,
},
["(DNT) Nerubian Burrow Explosion"] = {
435480,
},
["Silken Chain Weaver"] = {
439897,
},
["[DNT] Area Target Aura"] = {
435483,
},
["Ironfuse Bomb"] = {
435485,
},
["Regicide"] = {
435486,
435534,
436606,
436663,
436664,
436665,
436666,
436671,
436677,
440676,
},
["Huberta's Whistle"] = {
435490,
},
["Break a Leg!"] = {
435494,
436686,
},
["Bookbinding"] = {
435503,
},
["Bottle of Cinderbrew"] = {
435504,
435505,
451970,
},
["Apply Override Button (DNT)"] = {
435507,
},
["[DNT] NPC Credit"] = {
435508,
},
["Exclamation>Talk [DNT]"] = {
435517,
},
["Conversation Aura: Talk/Laugh/Exclaim [DNT]"] = {
435518,
},
["Channel: Cooking (Arathi Pan)"] = {
435519,
},
["Random Picker [DNT]"] = {
435521,
465280,
},
["Applying Honey Salve"] = {
435528,
},
["[DNT] 11.0 Z1 - Max Level - 03 Phasing"] = {
435553,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Undo All (RPS)"] = {
435555,
},
["See Landing Zone @ Ruptured Lake"] = {
435559,
},
["Spread the Love!"] = {
435560,
435566,
435567,
439517,
452705,
},
["Mandible Crunch"] = {
435568,
},
["[DNT] Cinderbrew Bomb"] = {
435588,
},
["Let It Hail!"] = {
435622,
436958,
442482,
442483,
},
["Fungal Constriction"] = {
435633,
},
["[DNT] Blow Up!"] = {
435639,
},
["[DNT] Shoot Bomb"] = {
435640,
},
["Cinder-BOOM!"] = {
435797,
435804,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Phasing Undo"] = {
435738,
},
["Convo - Arm pt 1"] = {
435787,
},
["Convo - Arm pt 2"] = {
435790,
},
["Ongoing Conversation"] = {
435795,
},
["Cancel Ongoing Convo Aura"] = {
435796,
},
["Cancel all Convos and Auras"] = {
435798,
},
["Holyfire Bombardment"] = {
435799,
},
["Convo - Arm pt 3"] = {
435805,
},
["Jury-Rigged"] = {
435807,
},
["Cover  - Arm pt 3"] = {
435808,
},
["Cover  - Arm pt 2"] = {
435809,
},
["Cover  - Arm pt 1"] = {
435810,
},
["Mycobloom"] = {
435811,
},
["Lush Mycobloom"] = {
435812,
},
["Cover  - Faerin Family"] = {
435814,
},
["Convo - Faerin Family"] = {
435815,
},
["Destroy Event"] = {
435817,
},
["Luredrop"] = {
435821,
},
["Orbinid"] = {
435822,
},
["Blessing Blossom"] = {
435823,
},
["Convo - Faerin Empire"] = {
435824,
},
["Cover  - Faerin Empire"] = {
435825,
},
["Arathor's Spear"] = {
435826,
},
["Lush Luredrop"] = {
435829,
},
["Lush Orbinid"] = {
435830,
},
["Lush Blessing Blossom"] = {
435834,
},
["Lush Arathor's Spear"] = {
435836,
},
["Crystallized Mycobloom"] = {
435838,
},
["Altered Mycobloom"] = {
435840,
},
["Irradiated Mycobloom"] = {
435843,
},
["Convo - Anduin Board Games"] = {
435845,
},
["Cover - Anduin Board Games"] = {
435846,
},
["Sporefused Mycobloom"] = {
435850,
},
["Camouflaged Mycobloom"] = {
435851,
},
["Convo - Anduin Board Games Pt 2"] = {
435852,
},
["Cover - Anduin Board Games Pt 2"] = {
435853,
},
["Convo - Anduin Board Games Pt 3"] = {
435855,
},
["Cover - Anduin Board Games Pt 3"] = {
435856,
},
["Crystallized Luredrop"] = {
435857,
},
["Altered Luredrop"] = {
435858,
},
["Irradiated Luredrop"] = {
435859,
},
["Camouflaged Luredrop"] = {
435860,
},
["Sporefused Luredrop"] = {
435861,
},
["Crystallized Orbinid"] = {
435862,
},
["Parachute Down"] = {
435863,
},
["Altered Orbinid"] = {
435864,
},
["Irradiated Orbinid"] = {
435865,
},
["Camouflaged Orbinid"] = {
435866,
},
["Sporefused Orbinid"] = {
435867,
},
["Crystallized Blessing Blossom"] = {
435870,
},
["Irradiated Blessing Blossom"] = {
435871,
},
["Camouflaged Blessing Blossom"] = {
435872,
},
["Sporefused Blessing Blossom"] = {
435873,
},
["Convo - Anduin Stormwind"] = {
435875,
},
["Cover - Anduin Stormwind"] = {
435876,
},
["Crystallized Arathor's Spear"] = {
435877,
},
["Irradiated Arathor's Spear"] = {
435878,
},
["Camouflaged Arathor's Spear"] = {
435879,
},
["Sporefused Arathor's Spear"] = {
435880,
},
["Convo - Anduin Wrathion"] = {
435887,
},
["Cover - Anduin Wrathion"] = {
435888,
},
["Taking Time"] = {
435987,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall CDI Swap (RPS)"] = {
435988,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig CDI Swap (RPS)"] = {
435989,
},
["Parasitic Infestation Jump Dummy"] = {
435990,
},
["Salty Swabbie"] = {
436005,
},
["[DNT] Conversation Begin"] = {
436010,
},
["Blimey!"] = {
436012,
},
["[DNT] Conversation Finish"] = {
436015,
},
["[DNT] PvP Pit Recovery Stun Aura"] = {
436016,
},
["Light's Gambit"] = {
436019,
448612,
457033,
457040,
457332,
},
["[DNT] Anvil Spark"] = {
436021,
436022,
},
["Hunter's Chains"] = {
436029,
436049,
436052,
436062,
436173,
436174,
436213,
436215,
436223,
436224,
436231,
436232,
436233,
436234,
436241,
436242,
436243,
436244,
443253,
443778,
443780,
443782,
443789,
},
["Summon Game Piece 0"] = {
436034,
},
["Scout Wayshelm - Spawn Aura"] = {
436038,
},
["Summon Enemy Piece 1"] = {
436040,
457035,
457335,
},
["Advertising the \"Debugger Hat\""] = {
436045,
},
["Lesser Keyflame"] = {
436047,
436048,
},
["Divine Explosion"] = {
436051,
448427,
},
["Holy Assault"] = {
436054,
436056,
436057,
436060,
449190,
},
["[DNT] Keg Leg Pose"] = {
436055,
},
["Arcane Debuff [DNT]"] = {
436058,
},
["Hunter's Advance"] = {
436061,
436063,
436144,
436225,
436226,
436227,
436235,
436236,
436237,
436245,
436247,
436248,
},
["TalkNoSheathe>TalkNoSheathe [DNT]"] = {
436066,
},
["Conversation Aura: TalkNoSheathe/Exclamation [DNT]"] = {
436067,
},
["[DNT] Salty Sima Pose"] = {
436071,
},
["Spawn Ballista Arrow"] = {
436077,
440713,
},
["[DNT] Pincushion Pose"] = {
436079,
},
["Bind Binding of Binding"] = {
436088,
},
["Bowblayze's Guardian"] = {
436086,
436092,
},
["[DNT] Jib Pirate Pose"] = {
436087,
},
["Binding of Binding Bound"] = {
436089,
},
["Unbind Binding of Binding"] = {
436090,
},
["[DNT] Gretchen Pose"] = {
436093,
},
["Leave Game Piece"] = {
436095,
448594,
448767,
},
["Place Down"] = {
436096,
},
["Holy Fire Placed"] = {
436099,
},
["Holding Healthstone [DNT]"] = {
436101,
},
["Fel Cosmetic [DNT]"] = {
436102,
},
["Burrow Spawn [DNT]"] = {
436105,
463265,
},
["Generic Beam [DNT]"] = {
436109,
1282569,
},
["Bubbling Water Beam"] = {
436110,
},
["Sandstorm Beam [DNT]"] = {
436111,
461619,
},
["[DNT] Cosmetic Lightning Beam"] = {
436113,
},
["Inexplicable Fragmentation"] = {
436118,
436121,
436125,
436839,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall Rename (RPS)"] = {
436119,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig Rename (RPS)"] = {
436120,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall Axe Swap (RPS)"] = {
436123,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig Hammer Swap (RPS)"] = {
436126,
},
["Smoke Flare"] = {
436127,
},
["Purge Shadows"] = {
436130,
1218018,
1218019,
},
["Dirt-Cracker Pick"] = {
436134,
436151,
},
["Drawing Power"] = {
436138,
1228500,
1228531,
1241141,
1241168,
},
["Arcane Missile [DNT]"] = {
436140,
},
["Ground Current"] = {
436148,
},
["Thorim's Might"] = {
436152,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Weapon Swaps (RPS)"] = {
436154,
},
["Enemy Actions"] = {
436155,
457070,
457391,
},
["Boon of Binding"] = {
436159,
},
["Charades..."] = {
436160,
},
["Storm Bolts"] = {
436162,
},
["Jaina Teleport [DNT]"] = {
436163,
449029,
},
["Screen Shake [DNT]"] = {
436169,
},
["Tunnel Borer"] = {
436170,
},
["Doused in Aggression Pheromones"] = {
436175,
441623,
},
["Vial of Aggression Pheromone"] = {
455949,
456629,
},
["[DNT] Barrel Glider - Gravity Force"] = {
436184,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Post RTC (RPS)"] = {
436185,
},
["Very Dead [DNT]"] = {
436187,
},
["[DNT] Trigger RTC"] = {
436196,
},
["[DNT] RP Spawn Trigger"] = {
436199,
},
["Fierce Stomping"] = {
436246,
459230,
},
["[DNT] Spawn Jump"] = {
436206,
439065,
1217329,
1217363,
},
["[DNT] Vehicle Anim"] = {
436210,
},
["Vehicle Power Bar [DNT]"] = {
436218,
436221,
436259,
},
["Cast Queue: Aegis of Ironforge"] = {
436219,
},
["Switch Piece"] = {
436222,
},
["[DNT[ Vomit"] = {
436253,
},
["Toxic Smackerel"] = {
443991,
443994,
443996,
443997,
},
["Glimpse of Renilash"] = {
436260,
},
["Darkfire"] = {
436265,
436267,
},
["You won!"] = {
436266,
457584,
457585,
},
["Did you lose?"] = {
436268,
448539,
458005,
},
["You Lost!"] = {
436270,
457582,
457583,
},
["Rumbling Awakening"] = {
436275,
},
["Transform: Visage -> Dragon (Eternus, Infinite) [DNT]"] = {
436290,
},
["[DNT] Infinite Breath"] = {
436291,
},
["Water Tension"] = {
436294,
},
["[DNT] Kobold Carry"] = {
436296,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Summoning Conversation Triggers (RPS)"] = {
436297,
},
["[DNT] Alt Skip - Teleport"] = {
436299,
},
["Applying Elemental Salve"] = {
436302,
436845,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Remove Summoning Conversation Triggers (RPS)"] = {
436303,
},
["Light Boost"] = {
436305,
455669,
},
["Light Boots"] = {
436313,
436317,
436318,
},
["Light Charge"] = {
436314,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Rook Ritual Approach Convo (RPS)"] = {
436315,
},
["Light Boost Re-apply"] = {
436319,
},
["[DNT] Da'kash Idle Pose"] = {
436320,
},
["[DNT] Time Anomaly"] = {
436328,
},
["[DNT]Summon"] = {
436331,
1246967,
},
["[DNT] Trigger RP"] = {
436337,
},
["Hyper Productive"] = {
436339,
},
["Titan-Wrought Frame"] = {
436340,
},
["Ingest Minerals"] = {
436341,
460840,
},
["Azerite Surge"] = {
436344,
452128,
},
["Kill Credit - XSmall [DNT]"] = {
436350,
},
["Long-Forgotten Memory Gem"] = {
436352,
},
["Witness Final Moments"] = {
436354,
},
["Memory Gem Visual"] = {
436357,
},
["Ping Trapcap"] = {
436361,
},
["[DNT]Summon Bloodfeasters"] = {
436362,
},
["[DNT] Void Zone Tutorial Proc Aura"] = {
436363,
},
["[DNT] Void Zone Tutorial - Use Item Kill Credit"] = {
436369,
},
["[DNT] Abandon Q6"] = {
436384,
},
["[DNT] 11.0 Z1 - Max Level - 06A - Trigger Sparring (RPS)"] = {
436388,
},
["[DNT] Void Zone Tutorial Complete"] = {
436389,
},
["[DNT] Alliance Movie + Port"] = {
436396,
},
["[DNT] 11.0 Z1 - Max Level - 07A - Trainee Rename (RPS)"] = {
436397,
},
["AUGH!"] = {
436401,
},
["[DNT] Detection Aura"] = {
436402,
458897,
},
["[DNT] Summon Ghost"] = {
436406,
442544,
},
["Summon Spiders on Egg Trap [DNT]"] = {
436407,
},
["[DNT] Ghost Spawn Spell"] = {
436409,
},
["[DNT] 11.0 Z1 - Max Level - Fight Circle Chosen (RPS)"] = {
436410,
},
["[DNT] Kobold Back Dynamite"] = {
436411,
},
["[DNT] Ghost Copy Appearance"] = {
436415,
},
["Mask Pheromones"] = {
436416,
},
["Kobyss Killed [DNT]"] = {
436417,
436418,
},
["Bowblayze Armaments [DNT]"] = {
436423,
439063,
1250977,
},
["[DNT] Revived Spell"] = {
436424,
},
["Extract Gem Override"] = {
436522,
},
["Unraveling Sands Override"] = {
436525,
},
["Memory of Vengeance"] = {
436584,
},
["Cash Cannon"] = {
436592,
436598,
436599,
436600,
436624,
436977,
436978,
436989,
},
["[DNT] Damage Proc Value Print"] = {
436593,
},
["[DNT] Coin Ricochet"] = {
436594,
},
["Goblin Glue Rockets"] = {
436601,
436602,
436604,
},
["[DNT] Captain Hozen Idle"] = {
436607,
},
["[DNT] Big Jim Idle"] = {
436613,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL1 (RPS)"] = {
436615,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL2 (RPS)"] = {
436616,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL3 (RPS)"] = {
436617,
},
["(DNT) Kill Credit: Burrow Collapsed"] = {
436618,
},
["The Ambush"] = {
436625,
436632,
436648,
436744,
436747,
436754,
436798,
443073,
443074,
},
["[DNT]Wayward Niffen Kill Creddit"] = {
436628,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B1 (RPS)"] = {
436629,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B2 (RPS)"] = {
436630,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B3 (RPS)"] = {
436631,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B0 (RPS)"] = {
436633,
},
["[DNT] Starter Pirate Gear - Offhand"] = {
436635,
},
["Tutorial Convo"] = {
436636,
436638,
},
["Burning Ricochet"] = {
436637,
436646,
436647,
436662,
437857,
},
["[DNT] Wargame Tutorial pt 1 kill credit"] = {
436639,
},
["(DNT) Wargame: Knight Spell Override"] = {
436649,
},
["[DNT]Ping Niffen to Talk"] = {
436650,
},
["Shoot Coin"] = {
436654,
},
["Fallback Task Duration"] = {
436656,
},
["[DNT] Learn Timerunning Utility Spells"] = {
436658,
},
["(DNT) Wargame: Cleric Spell Override"] = {
436659,
},
["(DNT) Wargame: Castle Spell Override"] = {
436660,
},
["Glazed and Blazed"] = {
436661,
},
["Defeaning Roar"] = {
436678,
},
["Throw Fire Honey"] = {
436681,
},
["Tell enemy to start actions"] = {
436682,
},
["Nav Aura [DNT]"] = {
436683,
},
["[DNT] Invis Transform"] = {
436684,
},
["Ravaging Spikes"] = {
436697,
436698,
436745,
436746,
436769,
},
["Vicious Jeweler's Setting - Upgrade"] = {
436701,
436702,
436725,
436726,
436727,
1280773,
1280775,
1280776,
},
["Vicious Jeweler's Setting - No More Upgrades"] = {
436703,
},
["Zee-Zee ZZ Scan"] = {
436721,
},
["Dagran Holo - Shadowvein Power Station"] = {
436729,
},
["[DNT] Cosmetic Bite"] = {
436733,
},
["[DNT] Cosmetic Bite (Jump)"] = {
436734,
},
["[DNT] RP Detection Aura"] = {
436738,
1238032,
},
["Essence of Mana"] = {
436740,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Shield (RPS)"] = {
436752,
},
["Tells No Tales"] = {
436753,
},
["<DNT> Teleport"] = {
436756,
439607,
440200,
440284,
440302,
445008,
445009,
445010,
445011,
447493,
449041,
451057,
463308,
1223508,
1228300,
1228307,
1240261,
1270978,
1270984,
1270986,
1270987,
1300070,
1300498,
1311617,
1311621,
1311623,
1311625,
},
["[DNT] Sonic Channel RP"] = {
436760,
436761,
436767,
},
["On Quest Accept - Korgran"] = {
436765,
},
["[DNT]Taking it to go"] = {
436772,
},
["[DNT] Maintain Stasis"] = {
436773,
},
["[DNT]Wrapping it up"] = {
436774,
},
["Spider Legs"] = {
436775,
},
["Bushwhack"] = {
436776,
436786,
},
["Void Crystal [DNT]"] = {
436780,
1218397,
},
["Infesting Swarm"] = {
436781,
436782,
436783,
},
["[DNT] Cosmetic Explosion"] = {
436788,
},
["Holding Bottle [DNT]"] = {
436790,
},
["Holding Mead Mug [DNT]"] = {
436791,
439015,
442720,
457734,
},
["On Quest Accept - Urtago"] = {
436797,
},
["[DNT] Override Button 2"] = {
436803,
},
["Roaring Cheer"] = {
436808,
},
["Infusing Honey [DNT]"] = {
436809,
},
["Carrying Keg [DNT]"] = {
436810,
},
["[DNT] Harmot Elemental Channel"] = {
436811,
},
["Contribute Shattered Remnant"] = {
436814,
436815,
},
["[DNT] Hold Earth Magic"] = {
436832,
464183,
464185,
},
["[DNT] Summon Elemental"] = {
436838,
465313,
1285463,
1285464,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Rifle (RPS)"] = {
436840,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Fire (RPS)"] = {
436842,
},
["Vignette Jump Aura [DNT]"] = {
436843,
},
["Vignette Send Event Spawn [DNT]"] = {
436847,
},
["Switch Flight Style"] = {
436854,
459987,
459988,
460002,
460003,
},
["slime pool"] = {
436856,
},
["Decay Channel Advert"] = {
436857,
},
["Raining Gold Visual (DNT)"] = {
436860,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Rifle (RPS)"] = {
436871,
},
["Dormant Gemstones"] = {
436875,
},
["Empowered Emerald"] = {
436878,
},
["Empowered Onyx"] = {
436879,
},
["Empowered Ruby"] = {
436880,
},
["Empowered Sapphire"] = {
436881,
},
["Strange Rumbling"] = {
436883,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Shield (RPS)"] = {
436884,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Sword (RPS)"] = {
436885,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Axe (RPS)"] = {
436886,
},
["Accept Ping [DNT]"] = {
436887,
439635,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Sword (RPS)"] = {
436888,
},
["Vignette Boss Rumble [DNT]"] = {
436894,
},
["Play Convo [DNT]"] = {
436898,
},
["Wrenching Thread"] = {
436905,
436911,
436921,
},
["Tunnel Access"] = {
436913,
436983,
451993,
},
["Strange Rumbling Visual [DNT]"] = {
436918,
},
["Weaving"] = {
436922,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Axe (RPS)"] = {
436924,
},
["Woven"] = {
436925,
},
["Vignette Boss Alive Check [HCR]"] = {
436947,
},
["On Quest Accept - Fallside Outpost -  Q11"] = {
436948,
},
["Warband Bank Summon CD Reduction 1 (DNT)"] = {
436955,
},
["[DNT] Award Approval"] = {
436962,
437453,
},
["[DNT] Bullet Ricochet"] = {
436965,
},
["Unearth Green Friend"] = {
436967,
},
["Strange Rumble Periodic Aura [DNT]"] = {
436974,
},
["Warband Bank Summon CD Reduction 2 (DNT)"] = {
436976,
},
["Arathi Tool"] = {
436988,
},
["Sureki War Banner"] = {
436991,
436994,
436995,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 01"] = {
436992,
},
["[DEPRECATED][DNT] Random Summon Cover"] = {
437000,
},
["Ushering"] = {
437004,
},
["[DNT] Ushering"] = {
437006,
},
["Crab Cage"] = {
437012,
437015,
},
["Tag!"] = {
437013,
1255972,
},
["Collecting Ore"] = {
437017,
451027,
},
["Kaheti War Banner"] = {
437019,
437020,
437021,
},
["Nerubian Swarmer - Carry Mine [DNT]"] = {
437022,
},
["Temp Explosion [DNT]"] = {
437026,
},
["[DNT] Portal to Paw'don Village"] = {
437036,
},
["[DNT] 11.0 Z1 - Max Level - 06A - Go Away Aura (RPS)"] = {
437037,
},
["[DNT] Acquire Renewed Proto-Drake"] = {
437039,
},
["[DNT] Acquire Windborne Velocidrake"] = {
437040,
},
["[DNT] Acquire Highland Drake"] = {
437041,
},
["[DNT] Acquire Cliffside Wylderdrake"] = {
437042,
},
["Drowning Life"] = {
437044,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Chosen (RPS)"] = {
437045,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Rifle (RPS)"] = {
437047,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by 2H (RPS)"] = {
437048,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by S&B (RPS)"] = {
437049,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Unarmed (RPS)"] = {
437050,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Fight Circle (RPS)"] = {
437051,
},
["Candle Light!"] = {
437052,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Load (RPS)"] = {
437056,
},
["Arathi Kids"] = {
437060,
437080,
1303863,
},
["[DNT] Dragonriding Tutorial 1"] = {
437061,
},
["Slimy Regrowth"] = {
437062,
},
["[DNT] Containment - Cover - Gliding"] = {
437066,
},
["Strength of the Mountain"] = {
437068,
},
["Green Fungal Friend"] = {
437069,
437196,
},
["Reading Plans"] = {
437076,
437085,
},
["Flashing Skies"] = {
437079,
},
["[DNT] Containment - Aura"] = {
437081,
},
["[DNT] Dragonriding Tutorial 2"] = {
437082,
},
["[DNT] Containment - Gliding Force"] = {
437083,
},
["[DNT] Dragonriding Tutorial 3"] = {
437088,
},
["Cosmetic Channel - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
437091,
},
["[DNT] Dragonriding Tutorial 4"] = {
437094,
},
["Throw Glue"] = {
437096,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 01 (RPS)"] = {
437098,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 02 (RPS)"] = {
437099,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 03 (RPS)"] = {
437100,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 04 (RPS)"] = {
437101,
},
["RP Chat Bubble on Umbric"] = {
437109,
},
["Keg Leg's Cannonade"] = {
437112,
437113,
437117,
437126,
437128,
437133,
437135,
437136,
},
["Valarjar Training"] = {
437111,
},
["RP Chat Bubble on Locus-Walker"] = {
437115,
},
["Burst of Power"] = {
437118,
437121,
},
["[DNT] Dragonriding Alt Skip"] = {
437119,
},
["RP Chat Bubble on Khadgar"] = {
437120,
},
["Death's Messenger"] = {
440422,
441511,
},
["Craving"] = {
437124,
437153,
},
["Relieve Pressure"] = {
437129,
},
["Hates nerubians [DNT]"] = {
437130,
},
["Hates kobyss [DNT]"] = {
437131,
},
["Wave to Player"] = {
437137,
},
["Unearth Blue Friend"] = {
437139,
},
["Unearth Red Friend"] = {
437140,
},
["Blue Fungal Friend"] = {
437141,
438702,
},
["Red Fungal Friend"] = {
437142,
438800,
453024,
},
["[DNT] Korgran Lantern"] = {
437145,
},
["[DNT] Keg Leg's Cannonade Exclusion Aura"] = {
437150,
},
["[DNT] Beat Up"] = {
437154,
469607,
},
["Realign the Console!"] = {
437155,
437973,
},
["Tighten the Pipe!"] = {
437156,
437947,
},
["[DNT] Korgran Horn"] = {
437157,
},
["Check the Readouts!"] = {
437158,
437975,
},
["Release the Pressure!"] = {
437159,
437977,
},
["Repairs Complete"] = {
437160,
},
["Learn Spell: Polly Roger"] = {
437164,
},
["[DNT] Korgran Shutdown"] = {
437166,
},
["Conversation: NPCs Move"] = {
437178,
443366,
},
["[DNT] Spotlight On Me"] = {
437208,
},
["Chicken Coup"] = {
437273,
437274,
437279,
437282,
437290,
441225,
441226,
},
["[DNT] Horde Movie + Port"] = {
437288,
},
["[DNT] Portal to Honeydew Village"] = {
437297,
},
["[DNT] Client - Harvestbot - Rush"] = {
437298,
437408,
},
["Summary Text [DNT]"] = {
437308,
},
["Extracting Venom Glands"] = {
437318,
},
["Queensbane"] = {
437343,
463273,
463276,
470503,
},
["Nether Phantom"] = {
1235278,
1235279,
},
["Quickdraw Ammo Pouch"] = {
437373,
},
["[DNT] Jetpack"] = {
437414,
461893,
461999,
1219056,
},
["[DNT] Rigged Chest Stalker"] = {
437422,
},
["Summoned Miner"] = {
437437,
441233,
},
["Web Swinging"] = {
437447,
437448,
},
["Bag of Snacks"] = {
437460,
437591,
},
["[DNT] Cleaning Mug"] = {
437466,
444817,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Complete - Horde (RPS)"] = {
437484,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Complete - Alliance (RPS)"] = {
437485,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Started - Horde (RPS)"] = {
437486,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Started - Alliance (RPS)"] = {
437488,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Conversations - Start (RPS)"] = {
437492,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Conversations - End (RPS)"] = {
437493,
},
["Dagran Holo - Quest Accept - Shadowvein Power Station"] = {
437494,
},
["Morphing Elements"] = {
437655,
437727,
437750,
437979,
438390,
438484,
},
["Plundered Bag of Tender"] = {
437507,
},
["Plundered Chest of Tender"] = {
437510,
},
["Learn Spell: Silver Tidestallion"] = {
437516,
},
["Learn Spell: Royal Seafeather"] = {
437517,
},
["Reactive Toxin"] = {
452278,
454044,
},
["Lithified"] = {
437550,
},
["Catchable"] = {
437578,
},
["[DNT] Duck Boss Summon"] = {
437599,
},
["Glamrok"] = {
439955,
},
["Paragon of Plunder"] = {
437606,
},
["[DNT] 11.0 Z1 - Max Level - 07 - Stray Kill Credit (RPS)"] = {
437608,
},
["Clear Rubble"] = {
437612,
},
["Reactive Froth"] = {
452277,
454305,
454308,
455954,
},
["Pulling Overgrowth KC [DNT]"] = {
437623,
},
["Pulling Overgrowth"] = {
437624,
437626,
},
["Hallowfall Signal Flare"] = {
437643,
},
["Dauntless Signal Flare"] = {
437636,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Small"] = {
437675,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Medium"] = {
437676,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Large"] = {
437678,
},
["[PH] Explosive"] = {
437687,
},
["Tremor Slam"] = {
438512,
438515,
447273,
447275,
},
["Battle Chest"] = {
437771,
437772,
},
["Air Grievance"] = {
437777,
437798,
438814,
438815,
438816,
438817,
438818,
438819,
},
["(DNT) Kill Credit: Log Entry Found"] = {
437782,
},
["Atomized"] = {
1225444,
1231092,
},
["Bombardment of Light"] = {
437815,
},
["[DNT] Client - Airship Bombardment"] = {
437816,
437946,
},
["Stand 0% at 0.6s"] = {
437826,
},
["[DNT] Containment Knockback - Cover"] = {
437827,
},
["[DNT] Containment Knockback - Knockback"] = {
437828,
},
["11.0 Z2 - Max Level - CH3 - Q3 - ZeeZee's De-Gunkifier"] = {
437836,
441586,
},
["De-Gunkification Beam"] = {
437842,
},
["Timer [DNT]"] = {
437895,
1252182,
},
["Get New Job [DNT]"] = {
437940,
},
["Fail Job [DNT]"] = {
437941,
},
["[DNT] Teleport - Distract - Face Center of Map"] = {
437942,
},
["[DNT] Break My Leg"] = {
437945,
},
["Arc Emitter"] = {
437962,
},
["[DNT] Player Spawn Mount - Cancel Aura"] = {
437966,
},
["Swabbie"] = {
438007,
},
["Hungering Bellows"] = {
438012,
458073,
},
["Light Scarred"] = {
438015,
},
["Snack Time"] = {
438025,
438593,
438651,
1227444,
1227695,
},
["First Mate"] = {
438029,
},
["Buccaneer"] = {
438034,
},
["Deck Hand"] = {
438037,
},
["Rannan and the party are heading to the island [DNT]"] = {
438067,
},
["Twilight Massacre"] = {
438139,
438141,
438153,
438245,
440685,
1237106,
1237107,
1237108,
},
["Call Candlenibbler"] = {
438174,
},
["[DNT] Timerunning Safe Zone"] = {
438209,
},
["Shadowvein - Rubble Cleared Credit [DNT]"] = {
438213,
},
["Mine Cart Ping"] = {
438242,
},
["Lord of the Swarm"] = {
438247,
},
["[DNT]Peaceful Beetle"] = {
438251,
},
["Empowered Carrier"] = {
438253,
440978,
},
["The Party's Knot Over!"] = {
438264,
},
["[DNT] On Fire!"] = {
438265,
446266,
},
["[DNT] Fire Trail"] = {
438278,
},
["Summon Furball"] = {
438281,
438284,
},
["Ping Orb [DNT] (reuse)"] = {
438311,
},
["[DNT]Niffen Kill Credit Spell"] = {
438315,
},
["Venomous Rain"] = {
438343,
438353,
454350,
},
["Cataclysmic Entropy"] = {
460629,
},
["Antitoxin"] = {
438357,
441887,
},
["[PH] Antitoxin"] = {
438359,
},
["[DNT] Out of Bounds!"] = {
438373,
443719,
452667,
},
["Portal: Silvermoon"] = {
438381,
1224058,
},
["Health Brew"] = {
439354,
439399,
},
["[DNT] Match Quest Started"] = {
438411,
},
["[DNT] Match Quest Ended"] = {
438412,
},
["[DNT] Daily Bonus Quest Started"] = {
438417,
},
["[DNT] Daily Bonus Quest Ended"] = {
438418,
},
["Inferno Sprayer Timing Aura"] = {
438444,
438500,
},
["Inferno Sprayer Turret"] = {
438445,
},
["Voracious Bite"] = {
438471,
438945,
438949,
438950,
439200,
},
["Gossamer Onslaught"] = {
438473,
438954,
438958,
438959,
},
["Alerting Shrill"] = {
438476,
438494,
438495,
439040,
439046,
439059,
},
["Inferno Sprayer"] = {
438483,
},
["Keg Leg's Crew Loot Renown"] = {
438485,
},
["Tremor Sense"] = {
438486,
},
["In Battle"] = {
438492,
449843,
449844,
450207,
450208,
450209,
450210,
462978,
462979,
462981,
463060,
465179,
465180,
1232997,
1232998,
1232999,
1233000,
1233001,
1233002,
1254065,
1254072,
1262399,
1263844,
1264641,
1301573,
},
["Lady of the Lake"] = {
438496,
},
["Chunky Viscera"] = {
438504,
438632,
438657,
456764,
},
["Rannan and Tuberros are excited about titan orb"] = {
438509,
},
["Orb Interaction Fails"] = {
438510,
},
["Orb Interaction Success"] = {
438511,
},
["[PH] Pheromones"] = {
438518,
438616,
},
["Violent Pheromones"] = {
438519,
},
["Rainstorm [DNT]"] = {
438559,
468770,
},
["Timerunner's Grip"] = {
438566,
},
["Flight Training"] = {
438573,
},
["Missile Target"] = {
438577,
},
["The Shovel In the Stone"] = {
438578,
},
["Signal Kelestra"] = {
438580,
},
["Trilling"] = {
438582,
},
["[DNT] Honey Barrel Spawn Cosmetics/Trigger"] = {
438585,
},
["Keep Your Feet on the Ground"] = {
438590,
438591,
},
["Excess Fire"] = {
438595,
438624,
},
["Bleeding Jab"] = {
438599,
1242153,
},
["Excess Frost"] = {
438600,
438611,
},
["[DNT] Flight Aura Removals"] = {
438610,
470273,
470513,
},
["Itchy Waters Warning Visual"] = {
438613,
},
["[DNT] Sessile"] = {
438614,
},
["[DNT]Niffen Ride Vehicle"] = {
438617,
},
["Stormproof Sloop"] = {
438791,
438836,
},
["[DNT]Niffen Exit Spell"] = {
438621,
},
["Amplification!"] = {
438622,
464119,
466364,
473555,
473641,
473748,
1216111,
1216122,
1216230,
1216262,
},
["Toxic Rupture"] = {
438675,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Aura"] = {
438627,
},
["Befriending Touch"] = {
438630,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Spell"] = {
438631,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shed Treasure"] = {
438655,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shrink Aura"] = {
438661,
},
["[DNT] Summon Bees Passive"] = {
438663,
438665,
},
["NPC Teleport [DNT]"] = {
438666,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shrink and Damage"] = {
438668,
},
["Abort Conversation + Reset Choice [DNT]"] = {
438670,
1248673,
},
["Black Sepsis"] = {
438679,
438682,
445582,
},
["Pain is a Treasure"] = {
438681,
438705,
438712,
},
["Thoughtful Touch"] = {
438684,
},
["Roughousing"] = {
453022,
},
["[DNT] Client Scene: Meeting The High Speaker"] = {
438686,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Attack - Treasure Missile 2a Items"] = {
438703,
},
["[DNT] Client - Gate B"] = {
438707,
},
["[PH] Pheromone Ping"] = {
438709,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Attack - Treasure Missile 2b Spells"] = {
438711,
},
["Create Conversation, conditioned [DNT]"] = {
438729,
},
["[DNT] Lufsela Supercharges Rooks"] = {
438736,
},
["Magnificent Jeweler's Setting - Upgrade"] = {
438738,
438739,
438741,
438742,
438743,
},
["Magnificent Jeweler's Setting - No More Upgrades"] = {
438740,
},
["Ride Beehicle"] = {
438745,
},
["Scarab Fixation"] = {
438749,
465172,
},
["Web Channel [DNT]"] = {
438750,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Self Damage"] = {
438752,
},
["[DNT]George Beetle Summon"] = {
438754,
},
["Truffle Digging with Helioceros"] = {
438755,
},
["[DNT]Paul Beetle Summon"] = {
438756,
},
["Truffle Digging with Rafflesian"] = {
438757,
},
["[DNT]John Beetle Summon"] = {
438758,
},
["Truffle Digging with Titannirum"] = {
438759,
},
["[DNT]Ringo Beetle Summon"] = {
438760,
},
["Truffle Digging with Bulbophyll"] = {
438761,
},
["[DNT]Stuart Beetle Summon"] = {
438762,
},
["Bee-Haw!"] = {
438763,
438797,
438813,
439418,
},
["Truffle Digging with Durania"] = {
438764,
},
["[DNT]Yoko Beetle Summon"] = {
438765,
},
["Truffle Digging with Stapellia"] = {
438766,
},
["[DNT] Client - Gate C"] = {
438774,
},
["[DNT] Maintain Summons 01"] = {
438776,
470441,
},
["[DNT] Summon - 01"] = {
438777,
470442,
},
["[DNT]Change Soil to Mushroom"] = {
438778,
},
["10.2.0 Mount Unlock - Flag Tracking Quest 77759"] = {
438779,
},
["Hold Opal Tongs [DNT]"] = {
438780,
},
["[DNT] DEBUG - Repel - AC"] = {
438782,
},
["Doubooms"] = {
438783,
},
["Despawn Grubtender [DNT]"] = {
438785,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Teleport to Start"] = {
438786,
},
["[DNT] Client - Gate D"] = {
438788,
},
["[DNT] Wearing Quiver"] = {
438790,
},
["Pheromone Mark"] = {
438792,
},
["[DNT] Emote Salute"] = {
438793,
},
["Ignite Hot Spring [DNT]"] = {
438796,
},
["[DNT] Candle King Ambushes Player at Dungeon"] = {
438798,
445589,
459241,
460018,
},
["[DNT] Magical Weapons"] = {
438799,
},
["Tainted Trail"] = {
438803,
438984,
1214853,
1232105,
},
["Cosmetic - WASit02 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
438805,
},
["[DNT]Ping Eels"] = {
438806,
},
["Got to Glow"] = {
438808,
438809,
438810,
},
["[DNT]Cancel Bug Auras"] = {
438820,
},
["Bash Money"] = {
438821,
},
["Oozing Darkness"] = {
438839,
1214371,
1214372,
},
["Toss Dice [DNT]"] = {
438840,
1220507,
1249167,
1253097,
1253100,
},
["Lots of Box on board [DNT]"] = {
438843,
},
["Despawn Green Friend"] = {
438851,
},
["Umbral Weave"] = {
439323,
459877,
459881,
},
["[DNT] Target Emote Salute"] = {
438867,
},
["[DNT] Flavor Conversation"] = {
438869,
438876,
},
["[DNT] Conversation and Prevention Aura"] = {
438870,
},
["Shoulder Rat"] = {
438887,
},
["Sticky Situation"] = {
438932,
},
["Push Loot - Nebb's Improved Poultice [DNT]"] = {
438936,
},
["Fog Wither Runaway Ping [DNT]"] = {
438939,
},
["Apply Poultice Healing Splash [DNT]"] = {
438943,
},
["Overload Crystallized Herb"] = {
438952,
},
["Overload Altered Herb"] = {
438953,
},
["Overload Irradiated Herb"] = {
438955,
},
["Overload Sporefused Herb"] = {
438961,
},
["Insta-Gib (Self)"] = {
438964,
},
["Abuse Channel"] = {
438967,
},
["Shredding Sting"] = {
438971,
438975,
441410,
441413,
},
["Client C"] = {
438972,
},
["Kobold Insta-Gib Name Change [DNT]"] = {
438977,
},
["Client B"] = {
438981,
},
["Client D"] = {
438982,
},
["Bow of the Ranger Captain"] = {
438985,
},
["[DNT] Talk to Momentus"] = {
438991,
},
["Box on board [DNT]"] = {
438992,
441819,
450067,
1277433,
},
["Huddle Ch01->Ch02"] = {
439004,
},
["Tamed"] = {
439006,
},
["[DNT] Flight Course Complete"] = {
439007,
},
["Alyza Ping (DNT)"] = {
439008,
},
["[DNT] Missile Range Complete"] = {
439013,
},
["[DNT] Bombing Run Complete"] = {
439014,
},
["Accept Absent Speaker"] = {
439018,
},
["Skardyn Void Channel"] = {
439019,
},
["Ferry Painful"] = {
439020,
439033,
},
["[DNT] Summon - 02"] = {
439022,
449653,
},
["[DNT] Maintain Summons 02"] = {
439023,
449654,
},
["[DNT] Summon - 03"] = {
439025,
},
["[DNT] Maintain Summons 03"] = {
439026,
},
["[DNT] Spawn Eggs"] = {
439027,
439034,
439039,
453216,
453222,
453224,
},
["Run From Fog Drogher Ping [DNT]"] = {
439030,
},
["Bottoms Uppercut"] = {
439031,
},
["[DNT] Screenshake"] = {
439035,
1217866,
1242569,
1266600,
1271395,
1275966,
1278153,
},
["Disembowel"] = {
439037,
},
["Azerothian Attunement"] = {
439038,
441369,
},
["Crystalline Portal"] = {
439043,
439055,
441371,
441373,
},
["Earthen - Carving"] = {
439049,
},
["Meta Gem"] = {
439052,
},
["Cogwheel Gem"] = {
439053,
},
["[DNT] Bomb Target Strike"] = {
439057,
},
["Polishing [DNT]"] = {
439062,
},
["Activate Golem"] = {
439064,
},
["Jump to box [DNT]"] = {
439071,
457037,
457074,
461864,
},
["Summon Maintain"] = {
439074,
},
["Hardly Suspicious Crate"] = {
439075,
457038,
457358,
},
["[DNT] Summon Vignette"] = {
439076,
},
["Arcane Influence"] = {
439139,
439169,
439185,
439186,
},
["Earthen - Smithing"] = {
439142,
449183,
},
["Earthen - Shovel"] = {
439144,
},
["Earthen - Mining"] = {
439146,
},
["[DNT] Stormrook Overloaded Override - Wider Cone"] = {
439150,
},
["Bubbles!"] = {
439152,
},
["Glam"] = {
439153,
},
["[DNT] Summon T3 Skardyn"] = {
439160,
},
["[DNT] Bronze Doorway"] = {
439161,
},
["Summon Fuzzy"] = {
439162,
439163,
},
["Hold This!"] = {
439167,
},
["[DNT] Summon arcane visual"] = {
439168,
},
["Mutagen Overload"] = {
439172,
441538,
},
["Covered in Dirt"] = {
439174,
439175,
439212,
439213,
},
["Pulling Silk"] = {
439178,
439180,
439184,
439206,
},
["[DNT] Cooking Pot"] = {
439179,
},
["Mole Charge Knockback"] = {
439181,
},
["Mole Charge"] = {
439182,
},
["Gear Palanquin Cosmetic"] = {
439187,
},
["Arcane Duplication - Mycobloom"] = {
439192,
},
["Arcane Duplication - Orbinid"] = {
439194,
},
["Arcane Duplication - Luredrop"] = {
439195,
},
["Arcane Duplication - Blessing Blossom"] = {
439196,
},
["Arcane Duplication - Arathor's Spear"] = {
439197,
},
["Silk Thread"] = {
439201,
},
["Burning Fermentation"] = {
439330,
},
["[DNT] Lobby Pirate Weapon Visual Swap"] = {
439204,
},
["[DNT] Lobby Pirate Weapon Idle"] = {
439207,
},
["Freshly Ascended"] = {
439211,
},
["[DNT] Fog Beast Red Visual"] = {
439225,
440039,
},
["[DNT] Fog Beast Black Visual"] = {
439227,
},
["Idol of the Earthmother"] = {
439237,
439668,
439818,
458917,
458918,
458919,
458922,
458923,
458924,
458926,
458927,
458928,
},
["[DNT] Lobby Pirate Weapon Disarm Ranged"] = {
439240,
},
["[DNT] Lobby Pirate Weapon Disarm Melee"] = {
439242,
},
["[DNT] Player Appearance Aura - Tier 1"] = {
439255,
},
["[DNT] Player Appearance Aura - Tier 2"] = {
439259,
},
["[DNT] Player Appearance Aura - Tier 3"] = {
439264,
},
["Candle Crown"] = {
439279,
439322,
439346,
439351,
},
["[DNT] Underwater Mount Rope Beam"] = {
439326,
},
["Light-Touched Idol"] = {
439327,
439674,
458967,
458968,
458970,
458971,
458973,
458974,
},
["Wobbly"] = {
439328,
441711,
},
["Combat Ping [DNT]"] = {
439340,
},
["[DNT] Combat Protection"] = {
439344,
439345,
},
["Hunting Scope"] = {
439348,
439352,
439353,
439374,
445598,
459025,
459026,
459027,
459030,
459031,
459032,
459035,
459036,
459037,
},
["Learn Transmog: Plunderlord Helm"] = {
439355,
},
["Periodic Bow Shoot [DNT]"] = {
439356,
439357,
},
["10.2.5 HSAnn - HS Table - Stool - Mirror Name"] = {
439358,
},
["I'm Zee-Zee Now!"] = {
439361,
},
["Periodic Smite [DNT]"] = {
439362,
439363,
},
["Ready Bow [DNT]"] = {
439364,
},
["Spouting Stout"] = {
439988,
442042,
},
["Rally the Forces!"] = {
439366,
439367,
},
["Learn Transmog: Plunderlord Robe"] = {
439370,
},
["Learn Transmog: Plunderlord Feet"] = {
439372,
},
["Learn Transmog: Plunderlord Waist"] = {
439373,
},
["Learn Transmog: Plunderlord Wrist"] = {
439375,
},
["Learn Transmog: Plunderlord Hand"] = {
439377,
},
["Learn Transmog: Plunderlord Legs"] = {
439378,
},
["Learn Transmog: Plunderlord Cloak"] = {
439379,
},
["Learn Transmog: Plunderlord Shoulders"] = {
439380,
},
["Calling the Swarm"] = {
439381,
},
["Learn Transmog: Plunderlord Staff"] = {
439382,
},
["Learn Transmog: Plunderlord Sword 1"] = {
439383,
},
["Learn Transmog: Plunderlord Sword 2"] = {
439384,
},
["Learn Transmog: Plunderlord Axe"] = {
439386,
},
["Learn Transmog: Plunderlord Gun"] = {
439388,
},
["Learn Transmog: Dagger"] = {
439389,
},
["Learn Transmog: Sword 1"] = {
439390,
},
["Learn Transmog: Sword 2"] = {
439391,
},
["Learn Transmog: Axe"] = {
439392,
},
["Learn Transmog: Gun 1"] = {
439393,
},
["Learn Transmog: Gun 2"] = {
439394,
},
["Summon Zee-Zee to become Vehicle"] = {
439400,
},
["Shifting Anomalies"] = {
439415,
439486,
439501,
439513,
},
["[DNT] Assent Bloke"] = {
439404,
},
["[DNT] Agree Gentleman"] = {
439405,
},
["[DNT] Concur Sir"] = {
439406,
},
["Dark Viscera"] = {
439409,
1232116,
},
["Hardened Netting"] = {
439412,
},
["Call Stormrider"] = {
439425,
},
["Ring Visual [DNT]"] = {
439421,
1225674,
1226789,
1227273,
},
["Ring Credit [DNT]"] = {
439422,
453117,
1223738,
},
["Lightning Trail [DNT]"] = {
439424,
},
["Turbo Boost Cosmetic"] = {
439442,
},
["Learn Transmog: Helm 1"] = {
439445,
},
["Learn Transmog: Helm 2"] = {
439446,
},
["Learn Transmog: Feet 1"] = {
439448,
},
["Learn Transmog: Feet 2"] = {
439450,
},
["Learn Transmog: Legs 1"] = {
439451,
},
["Learn Transmog: Legs 2"] = {
439452,
},
["Learn Transmog: Chest"] = {
439453,
},
["Learn Transmog: Shirt"] = {
439454,
},
["Learn Transmog: Cloak 1"] = {
439455,
},
["Learn Transmog: Cloak 2"] = {
439456,
},
["Learn Transmog: Glove 1"] = {
439457,
},
["Learn Transmog: Glove 2"] = {
439458,
},
["Downward Trend"] = {
439467,
439468,
439474,
},
["Olden Seeker Relic"] = {
439470,
439690,
459086,
459087,
459088,
459089,
459090,
459091,
},
["Learn Spell: Happy"] = {
439475,
},
["Storm-Charged"] = {
439476,
},
["Learn Spell: Bubbles"] = {
439477,
},
["Learn Spell: Glamrok"] = {
439478,
},
["[DNT] Failsafe Match Teleport (OJF)"] = {
439487,
},
["Void Beam - Cosmetic [DNT]"] = {
439489,
443690,
444512,
},
["Learn Toy: Warning Sign"] = {
439490,
},
["Holyfire Barrage"] = {
439496,
439549,
1312201,
},
["[DNT] Maintain Teleport and Ride Aura"] = {
439499,
},
["Interact Blocker [DNT]"] = {
439508,
453354,
},
["Captain's Flourish"] = {
439511,
},
["[DNT] Cancel Pandaria Event Shard"] = {
439514,
},
["Summon Shadow Trail"] = {
439515,
439516,
443460,
1240990,
},
["[DN] Jump to Ground"] = {
439519,
439533,
441308,
441310,
},
["Synergic Step"] = {
439522,
439534,
439983,
439985,
439989,
440049,
440153,
441381,
441384,
},
["Fluttering Wing"] = {
439524,
},
["Thriving Growth"] = {
439528,
},
["Bloodseeker Vines"] = {
439531,
},
["Update Interactions [DNT]"] = {
439532,
440454,
},
["[DNT] Fog Beast Green Visual"] = {
439537,
},
["Active Scanning"] = {
439538,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - 1. Ping Area Trigger Creator"] = {
439541,
},
["Mutiny!"] = {
439544,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR) - Unique"] = {
439551,
},
["Plunderlord"] = {
439552,
},
["Sense of Duty"] = {
439556,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Goblin Detect Kick"] = {
439557,
},
["Pit Lord - Cosmetic - Portal"] = {
439562,
441337,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - INSIDE POI 2. PING BACK TO VEHICLE"] = {
439563,
},
["Periodic duck despawn [DNT]"] = {
439564,
},
["Sizzling!"] = {
439565,
},
["Runeforge"] = {
439568,
},
["Devouring Residue"] = {
1252065,
},
["Sentry Flare Launcher"] = {
439573,
},
["Nexus Daggers"] = {
439576,
440197,
1245219,
1245240,
1245241,
1245291,
1250849,
1250850,
1250853,
1250854,
},
["Silenced Speaker"] = {
439577,
},
["Crimson Fog"] = {
439579,
440063,
},
["Wild Magic [DNT]"] = {
439580,
},
["Periodic Drain Energy"] = {
439582,
},
["[DNT] Can Start Q01/02 Conversation"] = {
439583,
},
["Call Golem"] = {
439584,
},
["[DNT] Start Q01/02 Conversation"] = {
439585,
},
["Pollinating, Immolating"] = {
439592,
},
["[DNT] Flamethrower Trigger"] = {
439593,
},
["Picking Up Flamethrower"] = {
439596,
},
["Bee Friend"] = {
439597,
},
["Assign"] = {
439602,
},
["[DNT] Flamethrower Visual"] = {
439603,
},
["Green Fog"] = {
439604,
},
["Dark Fog"] = {
439605,
},
["Flower Cosmetic"] = {
439609,
450701,
450702,
450703,
450704,
450705,
},
["Deploy Pheromones"] = {
439610,
},
["Call the Forces"] = {
439611,
439612,
439613,
439614,
},
["[DNT]Valdrakken Citizen Kill Credit Spell"] = {
439615,
},
["Rocket Barrage (Line)"] = {
439617,
},
["Looted Memory Gem"] = {
439619,
},
["[DNT] Hit Reaction - VFX - Damage"] = {
439620,
},
["Shade Slash"] = {
439621,
439686,
},
["Websling"] = {
439628,
440695,
},
["[DNT] Hit Confirmation - VFX - Damage"] = {
439631,
},
["[DNT] Hit Reaction - VFX - Poison"] = {
439633,
},
["[DNT] Hit Reaction - VFX - Knockback"] = {
439636,
},
["Echoing Shade"] = {
439637,
439647,
439752,
447254,
},
["[DNT] Hit Reaction - VFX - Stun"] = {
439638,
},
["[DNT] Hit Reaction - VFX - Pull"] = {
439639,
},
["[DNT] Hit Reaction - VFX - Slow"] = {
439641,
},
["[DNT] Hit Reaction - VFX - Silence"] = {
439642,
},
["Process of Elimination"] = {
439644,
439764,
},
["Thrall Leap [DNT]"] = {
439653,
439656,
},
["Summon Lilian [DNT]"] = {
439662,
},
["Summon Y'tekhi [DNT]"] = {
439664,
},
["Maintain Lilian + Y'tekhi Guardians [DNT]"] = {
439665,
},
["Stormrook Takeoff [DNT]"] = {
439666,
},
["Unbreakable Iron Idol"] = {
439669,
439837,
439883,
440997,
452727,
458046,
458939,
458940,
458941,
458942,
458943,
458945,
458946,
458947,
458948,
458949,
458951,
458952,
458953,
458954,
458955,
},
["Summon Miral Murder-Mittens"] = {
439675,
439676,
},
["[DNT] Timerunning Test Spell"] = {
439677,
},
["[DNT] Summon Test Aura 2"] = {
439678,
},
["[DNT] Return to Dragonriding Tutorial"] = {
439679,
},
["Duskbringer"] = {
439692,
},
["[DNT] Hit Reaction - Camera Shake - Extra Small"] = {
439699,
},
["[DNT] Hit Reaction - Camera Shake - Small"] = {
439700,
},
["[DNT] Catch"] = {
439701,
},
["Void Missiles"] = {
1282109,
1282112,
},
["Bismuth"] = {
439705,
},
["Aqirite"] = {
439707,
},
["Ironclaw"] = {
439708,
},
["Rich Bismuth"] = {
439709,
},
["Rich Aqirite"] = {
439710,
},
["Rich Ironclaw"] = {
439711,
},
["Bismuth Seam"] = {
439712,
},
["Aqirite Seam"] = {
439713,
},
["Ironclaw Seam"] = {
439714,
},
["Crystallized Bismuth"] = {
439715,
},
["Crystallized Aqirite"] = {
439716,
},
["Crystallized Ironclaw"] = {
439717,
},
["Weeping Bismuth"] = {
439718,
},
["Weeping Aqirite"] = {
439719,
},
["Weeping Ironclaw"] = {
439720,
},
["EZ-Mine Bismuth"] = {
439721,
},
["EZ-Mine Aqirite"] = {
439722,
},
["EZ-Mine Ironclaw"] = {
439723,
},
["Camouflaged Bismuth"] = {
439724,
},
["Camouflaged Aqirite"] = {
439725,
},
["Camouflaged Ironclaw"] = {
439726,
},
["Webbed Bismuth"] = {
439727,
},
["Webbed Aqirite"] = {
439728,
},
["Webbed Ironclaw"] = {
439729,
},
["Rich Theme"] = {
439735,
},
["Seam Theme"] = {
439736,
},
["Crystallized Theme"] = {
439737,
},
["Weeping Theme"] = {
439738,
},
["EZ-Mine Theme"] = {
439739,
},
["Camouflage Theme"] = {
439740,
},
["Webbed Theme"] = {
439741,
},
["Overload Crystallized"] = {
439742,
},
["Overload Weeping"] = {
439743,
},
["Overload Explosives"] = {
439744,
},
["Overload Webbed Deposits"] = {
439747,
},
["Unequip"] = {
439772,
},
["Slowed Fall"] = {
439802,
},
["[DNT] Celormu Up"] = {
439803,
},
["[DNT] Celormu Down"] = {
439804,
},
["[DNT] Restart Tutorial"] = {
439806,
},
["[DNT] Restart Tutorial No Breadcrumb"] = {
439807,
},
["[DNT] Archaios is Alive"] = {
439810,
},
["Erosive Spray"] = {
451471,
451479,
451499,
},
["Infested Spawn"] = {
455284,
},
["Wave Torch"] = {
439816,
},
["[DNT] Push Essence Tutorial"] = {
439828,
},
["Bloody Miasma"] = {
1305735,
1305769,
1305778,
},
["Cold Retort"] = {
439834,
439836,
},
["Looted Memory Gems"] = {
439849,
},
["[DNT] Storm Sudden Death Aura - Intensity One"] = {
439850,
439936,
},
["[DNT] Storm Sudden Death Aura"] = {
439853,
439909,
439937,
439938,
},
["Violent Lightning"] = {
439856,
},
["Dark Sermon"] = {
1301145,
1301155,
},
["[DNT] Push Thread Tutorial"] = {
439863,
},
["[DNT] Scare Spiderlings"] = {
439864,
},
["Angry Elemental"] = {
439866,
},
["Hunt Beneath the Open Skies"] = {
439868,
},
["Wildstalker's Persistence"] = {
439874,
},
["KC: Tab News Delivered [DNT]"] = {
439876,
},
["KC: Bosh [DNT]"] = {
439877,
},
["KC: Tab Cleared [DNT]"] = {
439878,
},
["KC: Innkeeper [DNT]"] = {
439879,
},
["Resilient Flourishing"] = {
439880,
},
["[DNT] Reverse Cast Mirror Image"] = {
439881,
},
["Root Network"] = {
439882,
439887,
439888,
},
["Strategic Infusion"] = {
439890,
439891,
},
["Bombing Credits [DNT]"] = {
439892,
},
["Entangling Vortex"] = {
439895,
},
["[DNT] Client Scene: Brinthe Becomes High Speaker"] = {
439896,
465025,
},
["Worm Gate"] = {
439899,
439900,
},
["Flower Walk"] = {
439901,
},
["KC: Shalea [DNT]"] = {
439906,
},
["KC: Valyka [DNT]"] = {
439907,
},
["KC: Svart [DNT]"] = {
439908,
},
["KC: Coal Delivered [DNT]"] = {
439910,
},
["KC: Tools Delivered [DNT]"] = {
439911,
},
["[DNT] Storm Sudden Death Aura - Intensity Two"] = {
439912,
},
["[DNT] Storm Sudden Death Aura - Intensity Three"] = {
439913,
},
["Ride the Worm"] = {
439914,
439916,
439923,
439925,
},
["[DNT] Storm Sudden Death Aura - Intensity Four"] = {
439915,
},
["Deadly Dagger"] = {
439919,
},
["Default Weapon"] = {
439921,
},
["Bloody Iron Cleaver"] = {
439922,
},
["Calcified Claymore"] = {
439924,
},
["Wildstalker's Power"] = {
439926,
},
["Blacksteel Saber"] = {
439927,
},
["Plunderlord's Gilded Sigil"] = {
439928,
},
["Bond with Nature"] = {
439929,
},
["Plunderlord's Fine Rapier"] = {
439930,
},
["Plunderlord's Silver Cutlass"] = {
439931,
},
["Plunderlord's Neck-Severer"] = {
439933,
},
["Shade Step"] = {
439940,
439941,
440417,
440418,
},
["Plunderlord's Hand Cannon"] = {
439949,
},
["Copper Cannon"] = {
439950,
},
["Marvelous Multi-Shot"] = {
439951,
},
["Default Gun"] = {
439952,
},
["Decoy_OLD [DNT]"] = {
439957,
},
["[DNT] Niffen Clone"] = {
439962,
443289,
455579,
},
["Daily Quests: Lion's Landing"] = {
439963,
439965,
},
["Daily Quests: Domination Point"] = {
439964,
439966,
},
["Daily Quests: Klaxxi"] = {
439967,
439969,
},
["[DNT] Reverse Cast Copy Brann"] = {
439968,
},
["[DNT] Undead Clone Shimmer"] = {
439970,
},
["Daily Quests: Order of the Cloud Serpents"] = {
439972,
439973,
},
["Daily Quests: Timeless Isle"] = {
439974,
439975,
},
["Daily Quests: Isle of Thunder"] = {
439976,
439977,
439978,
439979,
},
["Flaming Rain"] = {
439986,
},
["[DNT] Free Priest"] = {
439993,
},
["Summon Fathom"] = {
439999,
},
["Binding Webs"] = {
440001,
464748,
},
["Earthen Rain"] = {
440101,
},
["Peer Into Peace"] = {
440008,
},
["Blood Burst [DNT]"] = {
440011,
},
["[DNT] Priest Follow"] = {
440017,
},
["Web Remover"] = {
440018,
},
["Beguiling Lure Aura [DNT]"] = {
440024,
},
["[DNT] Barrel Explosion - Cancel"] = {
440029,
},
["Reduced Wild Wallop Damage [DNT]"] = {
440038,
},
["Xalan's Cruelty"] = {
440040,
},
["Blackened Soul"] = {
440043,
},
["Xalan's Ferocity"] = {
440044,
},
["Mark of Peroth'arn"] = {
440045,
},
["Mark of Xavius"] = {
440046,
},
["Weekly Awakened Activity"] = {
440047,
},
["Hatefury Rituals"] = {
440048,
},
["Bleakheart Tactics"] = {
440051,
},
["Seeds of Their Demise"] = {
440055,
},
["Curse of the Satyr"] = {
440057,
},
["Aura of Enfeeblement"] = {
440059,
449587,
},
["Zevrim's Resilience"] = {
440065,
},
["Illhoof's Design"] = {
440070,
},
["Remove Validation [DNT]"] = {
440075,
},
["[DNT] Pet Test"] = {
440076,
},
["Shale Step"] = {
440099,
440100,
},
["Fill 'Er Up"] = {
440104,
440147,
},
["Flight Aura [DNT]"] = {
440115,
460471,
1215271,
1256804,
},
["Harmonious Constitution"] = {
440116,
},
["Twin Sprouts"] = {
440117,
},
["Vigorous Creepers"] = {
440119,
},
["Bursting Growth"] = {
440120,
440122,
},
["[DNT] Desecrated Ground"] = {
440125,
},
["Consecrate Ground"] = {
440126,
},
["[DNT] Command Priest Override Aura"] = {
440127,
},
["[DNT] Consecrate Ground"] = {
440128,
},
["Ice Sickles"] = {
440129,
440132,
440136,
440145,
440218,
440234,
},
["[DNT] Call Priest"] = {
440133,
},
["Honey Marinade"] = {
440134,
440140,
},
["[DNT] Fire Impact Visual"] = {
440146,
},
["[DNT] Parrot Glider"] = {
440155,
},
["[DNT] Fall - Land- Explosion - Parrot"] = {
440157,
},
["Nerubian Blood Pool"] = {
440165,
},
["Glyph of Faeline Stomp"] = {
440170,
},
["Spore Collector"] = {
440173,
440174,
},
["Crystalline Empowerment"] = {
440183,
},
["High Five!"] = {
440186,
440198,
440199,
447014,
447015,
447459,
447463,
447534,
458653,
},
["[DNT] Player Vehicle Aura - Parrot"] = {
440190,
},
["[DNT] Ping Portal"] = {
440201,
},
["Bombing Line"] = {
440203,
},
["Notes Event Started Ping [DNT]"] = {
440209,
},
["[DNT] Summon Lava Slug"] = {
440211,
},
["Corrode Webbing"] = {
440214,
},
["Feign Death (No anim, Self)"] = {
440216,
},
["[DNT] Juiced Up"] = {
440223,
440536,
},
["[DNT] Nature Beam"] = {
440228,
445267,
},
["[DNT] Air Root Then Boost"] = {
440237,
},
["Covered in Spiders"] = {
440239,
},
["Freeing from Web"] = {
440240,
},
["[DNT]Survey the Surveyors Kill Credit"] = {
440241,
},
["Event Ended Ping [DNT]"] = {
440242,
},
["<DNT> Despawn"] = {
440243,
1245460,
1287695,
},
["Kobold Net"] = {
440248,
445925,
},
["Glyph of the Spear of Bastion"] = {
440250,
},
["Glyph of The Hunt"] = {
440251,
},
["Glyph of Fodder to the Flame"] = {
440255,
},
["Glyph of Elysian Decree"] = {
440256,
},
["Glyph of Mindgames"] = {
440257,
},
["Glyph of Abomination Limb"] = {
440258,
},
["Glyph of Death Chakram"] = {
440261,
},
["Glyph of Shifting Power"] = {
440262,
},
["Glyph of Radiant Spark"] = {
440264,
},
["Glyph of Weapons of Order"] = {
440265,
},
["Glyph of Divine Toll"] = {
440267,
},
["Glyph of Blessing of the Seasons"] = {
440268,
},
["Glyph of Echoing Reprimand"] = {
440270,
},
["Glyph of Sepsis"] = {
440272,
},
["Glyph of Flagellation"] = {
440275,
},
["Glyph of Primordial Wave"] = {
440276,
},
["Powerful Enrage"] = {
440277,
},
["Glyph of Soul Rot"] = {
440278,
},
["Opening Grate"] = {
440280,
},
["Rune Carved Plates"] = {
440282,
440289,
440290,
},
["Glyph of Convoke the Spirits"] = {
440286,
},
["Glyph of Adaptive Swarm"] = {
440287,
},
["Empowering Howl"] = {
440288,
},
["Peculiar Fungi"] = {
440294,
},
["Peculiar Fungi - Inspected"] = {
440298,
},
["Alchemy Event Started Ping [DNT]"] = {
440303,
},
["Shadow Bursts"] = {
440308,
},
["Exfiltrating"] = {
440320,
},
["Poison Device 01 Summon"] = {
440322,
440323,
440325,
},
["Xal'atath's Gift"] = {
440328,
},
["[DNT] Tank"] = {
440356,
},
["[DNT] Assist"] = {
440358,
},
["Enhanced Vision"] = {
440365,
},
["Dook Ookem's Banana Cannon"] = {
440369,
440374,
},
["Sporefused Visions"] = {
440379,
},
["Void Shredders"] = {
440377,
440403,
440407,
440413,
440566,
453683,
},
["Pink Elekk: Vehicle"] = {
440382,
},
["Sprinkled in Lashroom Dust"] = {
440383,
},
["Covered in Lashroom Dust"] = {
440385,
},
["[DNT] Storm Sudden Death Aura - V2"] = {
440392,
},
["Timerunner's Advantage"] = {
440393,
},
["Pink Elekk Charge"] = {
440394,
},
["[DNT] Negatively Charged"] = {
440410,
},
["Pink Elekk Ride"] = {
440415,
440423,
},
["Shadow Shunpo"] = {
440419,
440425,
440434,
},
["Dark Paranoia"] = {
440420,
441285,
},
["[DNT]Red Flower Kill Credit Spell"] = {
440428,
},
["Correctly Costumed"] = {
440429,
443348,
},
["[DNT]Blue Flower Kill Credit Spell"] = {
440430,
},
["[DNT]Green Flower Kill Credit Spell"] = {
440431,
},
["[DNT]Bronze Flower Kill Credit Spell"] = {
440432,
},
["[DNT]Black Flower Kill Credit Spell"] = {
440433,
},
["Hide and Seek"] = {
440436,
440542,
448524,
448753,
448796,
1303800,
1303814,
1305377,
},
["Force Cast Ceaseless Flame [DNT]"] = {
440441,
},
["Force Cast Pyro Pummel"] = {
440443,
},
["Earthen Unlock"] = {
440450,
440463,
},
["Evidence Credit [DNT]"] = {
440455,
},
["Kobold Mini-boss Jump Charge Approach [DNT]"] = {
440457,
},
["[PH] Rescuing"] = {
440461,
},
["Web Beam - Left Hand [DNT]"] = {
440464,
},
["Hide and Seek Ping (DNT)"] = {
440465,
448535,
468333,
468334,
468335,
1303782,
1305355,
},
["Rime Dagger"] = {
440468,
441295,
},
["Web Beam - Right Hand [DNT]"] = {
440475,
},
["[DNT] Kill Credit - Provide Rations"] = {
440478,
},
["[DNT] Investigate Override Aura"] = {
440480,
},
["Teleport + Kill Credit [DNT]"] = {
440482,
},
["Summon 1x Nerubian Beetle"] = {
440485,
},
["[DNT] Investigate Fail Ping"] = {
440500,
456315,
},
["Impaling Eruption"] = {
440503,
},
["Impaling Spike"] = {
440507,
},
["<DNT> Start Conversation>"] = {
440515,
},
["Air Pocket"] = {
440516,
},
["[DNT] Air Pocket Visuals"] = {
440517,
},
["<DNT> Play Scene"] = {
440518,
441593,
442155,
444955,
446026,
446855,
446875,
448196,
},
["Detonate Mine"] = {
440519,
},
["Found You!"] = {
440525,
448799,
1303808,
},
["<DNT> Phase Shift"] = {
440530,
1226958,
},
["Scale of Awakening"] = {
440532,
440573,
},
["Fire Blink Visual [DNT]"] = {
440534,
440540,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Ingress - Teleport Version [DNT]"] = {
440539,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Ingress - Teleport Version [DNT]"] = {
440541,
},
["Fire Bee"] = {
440544,
440546,
440548,
440565,
440568,
},
["Holding Supplies"] = {
440550,
},
["Kobold Lt Death Ping [DNT]"] = {
440554,
},
["Summon Kobyss Lure"] = {
440555,
},
["<DNT> Anduin Follow"] = {
440556,
440559,
},
["<DNT> Send Anduin to Turn in Spot"] = {
440570,
},
["Nerubian Flyer"] = {
440571,
},
["WOTLK Pet Unlock"] = {
440575,
},
["Chasmal Gash"] = {
440576,
},
["WOTLK Mount Unlock"] = {
440578,
},
["Towing Egg Movement Check [DNT]"] = {
440582,
443462,
},
["[DNT] Positively Charged"] = {
440611,
},
["Cauldron as Spell Focus (DNT)"] = {
440612,
},
["[DNT]Intel Report Kill Credit Spell"] = {
440614,
},
["Web Missile"] = {
440619,
},
["Light Tower"] = {
440621,
},
["Black Blood Summon"] = {
440644,
},
["Fire Flies"] = {
442055,
},
["Trial and Error"] = {
440647,
},
["Given Orders"] = {
440649,
},
["Complete Tracking Quest"] = {
461360,
461363,
461364,
461405,
461406,
461426,
461484,
462392,
462393,
462403,
462674,
463352,
463353,
},
["Empowered!"] = {
440655,
},
["Perfect Vision"] = {
440661,
},
["Preventive Measures"] = {
440662,
},
["Save the Day"] = {
440669,
},
["Divine Feathers"] = {
440670,
},
["Preemptive Care"] = {
440671,
},
["Waste No Time"] = {
440681,
},
["[DNT] Holding Mug"] = {
440682,
},
["[DNT]Emberthal Turn-in Conversation Aura"] = {
440688,
},
["Eternal Night"] = {
440689,
442275,
442276,
442277,
442278,
442584,
},
["Alchemical Bombardment"] = {
440691,
440694,
},
["Arcane Spell Visual"] = {
440706,
},
["Arcane Spell Visual 2"] = {
440708,
},
["Ballista"] = {
440714,
1244182,
1244213,
1244615,
1254395,
1254396,
},
["Tuning Wand"] = {
440716,
},
["Ward Nearby"] = {
440717,
},
["[DNT] Node Kill Credit"] = {
440718,
1232053,
},
["Brinthe Takeoff [DNT]"] = {
440719,
},
["Aligning Node"] = {
440723,
440736,
440737,
},
["Secure Shelves"] = {
440732,
},
["Loose Shelves"] = {
440733,
},
["Increase Appearance Modifier"] = {
440735,
},
["Foreseen Circumstances"] = {
440738,
},
["[DNT] Cancel Beckon Conversation"] = {
440740,
},
["Twinsight"] = {
440742,
},
["Fatebender"] = {
440743,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Decoy Detected - 1. Ping Area Trigger Creator"] = {
440750,
},
["[DNT] Void Zone - Grant Experience - Pirate Loot"] = {
440758,
},
["Teleport to Somewhere"] = {
440765,
446148,
},
["Assured Safety"] = {
440766,
},
["Dragging to Safety"] = {
440767,
440770,
},
["Alekk's Ride Home"] = {
440787,
},
["Arsenal: Voidtouched Weaponry"] = {
440797,
},
["[DNT] Wenren Helped Kill Credit"] = {
440799,
},
["Dark Abatement"] = {
440800,
454762,
458117,
458183,
},
["Darkrift Smash"] = {
440807,
458850,
},
["Summon Key"] = {
440808,
440811,
},
["Scroll Bearer"] = {
440814,
},
["No NPC Damage Below 100%"] = {
440816,
},
["Kindness of Chi-Ji"] = {
440834,
},
["[DNT] Unlearn Timerunning Utility Spells"] = {
440850,
},
["Frostshield"] = {
440857,
},
["A Feast of Souls"] = {
444072,
444842,
},
["Pipe Cap [DNT]"] = {
440863,
},
["Runelock Spawn"] = {
440866,
},
["Nerub-ar Front Gate"] = {
440867,
},
["Barrage Aura"] = {
440871,
440894,
},
["Put Me in the Water Aura [DNT]"] = {
440872,
440979,
},
["Nerub-ar Sanctum"] = {
440875,
},
["Rain of Honey"] = {
440876,
440880,
440881,
},
["Kill Trigger"] = {
440877,
},
["Nerub-ar Barracks"] = {
440878,
},
["Nerub-ar Bridge"] = {
440879,
},
["Ride to The Burrows"] = {
440889,
440890,
440893,
440960,
},
["[DNT] Mount Up Kill Credit"] = {
440901,
},
["[DNT] Advance Objective and Start Client Scene"] = {
440902,
},
["Put Me in the Water"] = {
440980,
},
["[DNT] Fearbreaker Aura"] = {
440907,
443627,
},
["Nerub-ar Evolution Chambers"] = {
440908,
},
["Phase: Murmuring Guards [DNT]"] = {
440909,
},
["Nerub-ar Opulent Hall"] = {
440910,
},
["Nerub-ar Blood Pools"] = {
440911,
},
["Timeless Chaos"] = {
440916,
},
["Fist Weapons [DNT]"] = {
440918,
},
["Timeless Touch"] = {
440920,
},
["Purged Violence"] = {
440940,
},
["Refine Chitin - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440942,
},
["Refine Chitin - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440943,
},
["Pick Me Up"] = {
440976,
},
["Sharpen Your Knife"] = {
440977,
1223388,
},
["Destroy Fish On Abandon [DNT]"] = {
440982,
},
["Order of Night Knockback"] = {
440984,
440985,
440986,
},
["Cosmetic - EmoteWave Sitting"] = {
440988,
},
["Unblock Door"] = {
440990,
440994,
},
["Earthquaker"] = {
440992,
},
["Veteran Vitality"] = {
440993,
},
["Arterial Bleed"] = {
440995,
},
["Enhanced Sight"] = {
441000,
},
["See Me!"] = {
441002,
1260813,
},
["Carrying Cloak"] = {
441006,
},
["Carrying Gloves"] = {
441007,
},
["Carrying Titan Device"] = {
441009,
},
["Holding Weapons [DNT]"] = {
441013,
},
["Berserker Pheremone"] = {
441016,
},
["Lamplighter"] = {
441022,
464575,
},
["Nerubian Pheromones"] = {
441428,
441430,
441507,
441508,
441690,
441696,
441700,
},
["Dressing [DNT]"] = {
441025,
},
["Give Cloak"] = {
441026,
},
["Give Gloves"] = {
441027,
},
["Give Weapons"] = {
441028,
},
["Give Titan Device"] = {
441029,
441854,
},
["Deliver Cinderbrew KC [DNT]"] = {
441034,
},
["[DNT] Create Cinderbrew Sampler"] = {
441036,
},
["Volatile Pheromones"] = {
441037,
441038,
441039,
441040,
},
["Purged Hatred"] = {
441046,
},
["Purged Pride"] = {
441048,
},
["Purged Anger"] = {
441050,
},
["Rune-Branded Tunic"] = {
441051,
},
["Rune-Branded Kickers"] = {
441052,
},
["Rune-Branded Grasps"] = {
441053,
},
["Rune-Branded Hood"] = {
441054,
},
["Rune-Branded Legwraps"] = {
441055,
},
["Rune-Branded Mantle"] = {
441056,
},
["Rune-Branded Waistband"] = {
441057,
},
["Rune-Branded Armbands"] = {
441058,
},
["Glyph-Etched Breastplate"] = {
441059,
},
["Glyph-Etched Stompers"] = {
441060,
},
["Glyph-Etched Gauntlets"] = {
441061,
},
["Glyph-Etched Guise"] = {
441062,
},
["Glyph-Etched Cuisses"] = {
441063,
},
["Glyph-Etched Epaulets"] = {
441064,
},
["Glyph-Etched Binding"] = {
441065,
},
["Glyph-Etched Vambraces"] = {
441066,
},
["[DNT] Cancel Stealth"] = {
441071,
},
["Memory Magnet"] = {
441075,
441078,
441095,
},
["Gem Recovery"] = {
441085,
441086,
453472,
453473,
},
["Magnetic Burst"] = {
441105,
},
["Lances Visual"] = {
441107,
},
["Ancient Strategies"] = {
441111,
},
["Bee-Zooka"] = {
441119,
441123,
},
["Summon Spiders on Face"] = {
441121,
},
["[DNT] Combat Section 1!"] = {
441122,
447530,
},
["Light Shield"] = {
441127,
441132,
},
["Trill of the Satiated Brood"] = {
441131,
460613,
},
["Small Egg"] = {
441138,
444332,
452661,
453962,
457547,
},
["Weapon Visual [DNT]"] = {
441139,
},
["Welts"] = {
441141,
},
["Medium Egg"] = {
441142,
442723,
446400,
452664,
453968,
458956,
},
["Unseen Blade"] = {
441144,
441146,
459485,
},
["Zee-Zee ZZ-01-47 Response Normal"] = {
441156,
},
["Zee-Zee ZZ-01-47 Response Brusque"] = {
441158,
},
["Zee-Zee ZZ-01-47 - Response BeepBoop"] = {
441159,
},
["Wisdom of Ages"] = {
441167,
},
["Large Egg"] = {
441174,
442691,
452665,
453969,
},
["Skardyn Lure"] = {
441178,
441218,
441220,
},
["Spill Drink"] = {
441214,
},
["Pulsing Aura"] = {
441217,
},
["Study the Altar [DNT]"] = {
441223,
441349,
441350,
},
["Fazed"] = {
441224,
},
["Weaver Friend"] = {
441227,
465376,
465720,
465721,
},
["Cosmetic - EmoteTalk Upper"] = {
441232,
441234,
},
["Cypher: Critical Strike"] = {
441236,
},
["Cypher: Haste"] = {
441237,
},
["Cypher: Mastery"] = {
441238,
},
["Cypher: Versatility"] = {
441239,
},
["Reset Combat [DNT]"] = {
441249,
},
["Mirrors"] = {
441250,
},
["Repair Kit"] = {
446113,
},
["Rejuvenating Honey"] = {
441311,
441627,
441646,
},
["Kill Ping [DNT]"] = {
441258,
},
["Boss Ping [DNT]"] = {
441262,
},
["Devious Distractions"] = {
441263,
},
["Giant Rampage"] = {
441264,
},
["Cave Creature"] = {
441267,
},
["Static Shroud"] = {
441269,
},
["Zap [DNT]"] = {
441271,
463861,
},
["Surprising Strikes"] = {
441273,
},
["Disorienting Strikes"] = {
441274,
},
["Hidden Kobold"] = {
441278,
},
["Summoned Kobold"] = {
441279,
},
["Summoned Skardyn"] = {
441280,
},
["[DNT] Burning Flames"] = {
441292,
441393,
},
["11.0 Z2 - Max Level - Ch 3 - Q02 - Detection Grace Period"] = {
441309,
},
["Lacerated Wound"] = {
441314,
},
["Razor-sharp Claws"] = {
441315,
},
["Leaping Frenzy"] = {
441316,
441319,
441341,
441343,
},
["Extraction [DNT]"] = {
441317,
},
["Flawless Form"] = {
441321,
441326,
},
["[DNT] Investigation Success"] = {
441322,
},
["[DNT] Vehicle Test Spell"] = {
441323,
},
["Inn Chair Vehicle"] = {
441328,
},
["Spawn Sound [DNT]"] = {
441331,
},
["[DNT] Attack2HL>CombatWound"] = {
441332,
},
["Explosive Awakening"] = {
441334,
},
["[DNT] Zarein Zaps Victims"] = {
441338,
},
["Thousand Cuts"] = {
441346,
},
["Bee-stial Wrath"] = {
441351,
441353,
},
["[DNT] Time Bubble"] = {
441356,
1241140,
},
["Hear Their Song"] = {
441358,
},
["Flickerstrike"] = {
441359,
},
["[DNT] Mechanohog Water Check"] = {
441361,
},
["Waterworks - Left Waterwheel Credit [DNT]"] = {
441363,
},
["Waterworks - Right Waterwheel Credit [DNT]"] = {
441364,
},
["Waterworks - Wax Right Destruction Credit [DNT]"] = {
441365,
},
["Nimble Flurry"] = {
441367,
459497,
},
["Spore Stunned"] = {
441374,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Post RTC (RPS)"] = {
441386,
441411,
},
["Scared of the Dark"] = {
441390,
441633,
},
["Concentrated Cold"] = {
441396,
441400,
},
["No Scruples"] = {
441398,
},
["So Tricky"] = {
441403,
},
["Shadow-Crazed"] = {
441405,
},
["[DNT] Countdown Aura"] = {
441407,
},
["Don't Be Suspicious"] = {
441415,
},
["Phase Transition P2 -> P1"] = {
441427,
},
["Cloud Cover"] = {
441429,
441587,
},
["Applying Pheromones"] = {
441431,
445014,
},
["Failed Batch"] = {
441434,
441496,
441501,
441505,
},
["Lance of Light"] = {
441435,
448053,
},
["Machine Speaker Speakeasy"] = {
441438,
},
["Spawn Machine Speaker [DNT]"] = {
441440,
},
["Light's Bounty"] = {
441442,
},
["Phase Transition P1 -> P2"] = {
441445,
1230231,
1253952,
},
["Blessed Weapon Grip"] = {
441460,
},
["Writhing Armor Banding"] = {
441461,
},
["[DNT] Infinites Disguise"] = {
441463,
441468,
},
["[DNT] Cosmetic Black Shadow Edge Glow"] = {
441473,
},
["Important Location [DNT]"] = {
441474,
},
["Start Conversation if conditions are true[DNT]"] = {
441484,
453330,
453449,
461813,
466942,
1225920,
},
["Winter Veil Suit [DNT]"] = {
441486,
},
["Vacuumizer"] = {
441488,
},
["Story's Over!"] = {
441494,
446746,
},
["Vacuumized"] = {
441495,
441500,
441516,
441603,
},
["Cutlery"] = {
441521,
},
["Cutlery Summon"] = {
441523,
441524,
441528,
},
["Web Beam - Between Bombs [DNT]"] = {
441525,
},
["[DNT] Spellvis for Clogged Delve Drain"] = {
441526,
},
["[DNT] Move to Shooting Vehicle"] = {
441533,
1216658,
},
["Noblegarden Suit [DNT]"] = {
441535,
},
["[DNT]Summon Husband"] = {
441536,
},
["[DNT]Husband Maintain Summons"] = {
441537,
},
["Ensemble: Loyalty of the Darkspear"] = {
441539,
},
["Archmage's Vision"] = {
441541,
},
["Unclog Drain"] = {
441542,
441550,
},
["Remove Chains"] = {
441544,
},
["Web Pull"] = {
441546,
441547,
450900,
},
["Drain Pull Complete"] = {
441549,
},
["Drain Area Trigger [DNT]"] = {
441552,
},
["Summon Kelp Boss"] = {
441555,
},
["Burnt"] = {
441558,
1253913,
},
["Overload Cyphers"] = {
441573,
},
["Surekian Strike"] = {
441611,
441621,
},
["Air-Powered Vacuum"] = {
441580,
},
["<DNT> KC"] = {
441592,
457131,
457499,
460844,
},
["Web Vortex"] = {
441644,
441788,
457327,
},
["Motherlode Accept - Ping ZZ"] = {
441629,
},
["Dagran Holo - Motherlode Quest Accept"] = {
441632,
},
["[DNT]Ping Wife to Eat Husband"] = {
441637,
},
["Unnatural Bloodlust"] = {
441645,
},
["[DNT]Kill and Eat Husband"] = {
441648,
},
["KC: Shinies Collected [DNT]"] = {
441649,
},
["Story Start"] = {
441651,
442246,
442546,
442978,
443072,
462299,
462302,
462323,
462324,
462325,
},
["Bad Fumes"] = {
441653,
},
["Shadowvein Mine Final Lever Activation Credit [DNT]"] = {
441655,
},
["Delayed Self Screen Shake"] = {
441658,
},
["Magni?"] = {
441660,
},
["Webbed Candle"] = {
441664,
},
["Baeny The Barrel"] = {
441665,
},
["Vial of Aggression Pheromones"] = {
441670,
},
["Fount of Strength"] = {
441675,
},
["Elekk Jump Pad"] = {
441677,
},
["Wildshape Mastery"] = {
441678,
441685,
441686,
},
["Empowered Shapeshifting"] = {
441689,
},
["Wildpower Surge"] = {
441691,
441704,
442562,
},
["Oppressive Void"] = {
1226952,
},
["Motherlode Complete - Ping ZZ"] = {
441694,
},
["Ursine Potential"] = {
441695,
441698,
},
["Dagran Holo - Motherlode Quest Complete"] = {
441697,
},
["Feline Potential"] = {
441701,
441702,
},
["Strange Images"] = {
441707,
441710,
},
["Cancel Magni"] = {
441708,
},
["Stop Controlling"] = {
441709,
},
["Summoned Expedition Member"] = {
441713,
},
["Victor's Pace"] = {
441714,
},
["Webbed Fall"] = {
441715,
},
["[DNT] Q6 Client Scene"] = {
441718,
},
["Ambush the Lured"] = {
441720,
},
["[DNT] Shraubendre Supercharge"] = {
441723,
},
["Web Leash"] = {
441724,
},
["[DNT] Robot Attack Complete"] = {
441729,
},
["Darkened Bolt"] = {
441730,
},
["[DNT] 11.0 Z1 - Max Level - 15 - Teleport to Start"] = {
441734,
},
["EZ-Mine Dynamite"] = {
441736,
441737,
441750,
441901,
441902,
},
["[DNT] Damage Titan Construct"] = {
441743,
470509,
},
["Stillstone Frog Trap"] = {
441761,
},
["[DNT] Pass Damage"] = {
441758,
470510,
},
["Maintenance Beam"] = {
441770,
441864,
442748,
},
["Trap Snap"] = {
441771,
},
["Entropic Barrage"] = {
460599,
},
["[DNT] \"Go Loud\" Explosion Timeline Scene"] = {
441778,
},
["Encased in Stone"] = {
441779,
},
["Strands of Reality"] = {
441780,
},
["Escalating Blade"] = {
441786,
},
["Burrowed Charge"] = {
441790,
451328,
},
["Burrowed Eruption"] = {
441791,
},
["Pheromone Veil"] = {
441795,
442178,
442185,
},
["Rock Fall"] = {
441798,
441799,
},
["Shadow Explosives"] = {
441803,
},
["Shadow Relic"] = {
441805,
},
["Dreadful Wound"] = {
441809,
441812,
451177,
},
["Ruthless Aggression"] = {
441814,
441817,
},
["Light Lance"] = {
441815,
441816,
441818,
},
["Shadow Enclosure"] = {
441820,
},
["Killing Strikes"] = {
441824,
441825,
441827,
},
["Play Conversation [DNT]"] = {
441826,
},
["Aggravate Wounds"] = {
441829,
},
["Send Event, conditioned [DNT]"] = {
441830,
459823,
459824,
464822,
1223920,
1238312,
1238314,
1251103,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 Ping to ZZ Interact"] = {
441833,
},
["Claw Rampage"] = {
441835,
},
["Bestial Strength"] = {
441841,
},
["Pack's Endurance"] = {
441844,
},
["Strike for the Heart"] = {
441845,
},
["Tear Down the Mighty"] = {
441846,
},
["Moulding"] = {
441849,
},
["[DNT] Finich combat section 1"] = {
441858,
},
["Ping ZZ for Battery"] = {
441863,
},
["[DNT] Finish combat either section"] = {
441866,
442121,
442148,
447525,
},
["Puppet"] = {
441879,
},
["Carrying Y'tekhi[DNT]"] = {
441886,
},
["Fire - cosmetic [DNT]"] = {
441888,
},
["Ping Battery to Explode"] = {
441889,
},
["Battery Explosion"] = {
441890,
},
["Nerubian Web Mine Hanging Long"] = {
441892,
},
["[DNT] Whiskerlash Skull Hat"] = {
441898,
},
["Cinderbrew Bomb"] = {
442053,
},
["Crushed by Stone"] = {
441926,
},
["Dig Out"] = {
441933,
},
["Free Food"] = {
441950,
},
["Unseen Disguise"] = {
441952,
},
["Catch Butterflies"] = {
441953,
},
["Frolicking Butterflies"] = {
441954,
},
["<DNT> Play Conversation"] = {
441956,
442189,
451182,
451184,
451186,
451192,
1226078,
1226750,
1238146,
1272117,
1272386,
1272963,
1276297,
1276955,
},
["Sparkbug Jar"] = {
441962,
442094,
442099,
442101,
},
["Pact Ability"] = {
441963,
},
["Ancient Techniques"] = {
441965,
},
["Ancient Savagery"] = {
441967,
},
["Ancient Swiftness"] = {
441968,
},
["Ancient Hunger"] = {
441977,
1233463,
1233466,
},
["Ancient Maneuvers"] = {
441981,
},
["Ensemble: Mask of Lukou"] = {
441987,
},
["Ensemble: Mask of Kevo ya Siti"] = {
441988,
},
["[DNT] Drain Cosmetic Phase"] = {
441989,
},
["A Light in the Dark"] = {
441991,
},
["Laboratory Access"] = {
441992,
},
["Maintain Pheromone Aura [DNT]"] = {
441993,
},
["[DNT] Combat Section 2!"] = {
442000,
},
["[DNT] Finish combat section 2"] = {
442035,
},
["Detect Illusion"] = {
442036,
},
["Woven Cocoon"] = {
442039,
442040,
442303,
442323,
},
["Unstable Concoction: Slumber"] = {
442044,
},
["[DNT] Splash Visual"] = {
442051,
},
["Sundering Ironslash"] = {
442052,
},
["Order's Up!"] = {
442077,
442078,
},
["Order's Up"] = {
442079,
},
["Spawn Ore Chunks"] = {
442086,
442087,
442088,
442089,
442090,
442091,
},
["Water Torrent"] = {
1272336,
1291261,
},
["[DNT] Summon Parrot"] = {
442109,
},
["Web Beam - Left Leg [DNT]"] = {
442110,
},
["Web Beam - Right Leg [DNT]"] = {
442112,
},
["[DNT] Summon Parrot - Only Summoner"] = {
442113,
},
["Shadow Kill"] = {
442114,
442115,
},
["Frothy"] = {
442117,
442122,
},
["Dig Too High"] = {
442118,
442165,
},
["[DNT] Awakening The Machine End/Teleport/Failstate"] = {
442120,
},
["Reporting In"] = {
442123,
},
["First Ascended Name Override [DNT]"] = {
442127,
},
["Unstable Concoction: Rejuvenate"] = {
442130,
},
["Unstable Concoction: Suffering"] = {
442131,
},
["Unstable Concoction: Indomitable"] = {
442132,
},
["Unstable Concoction: Ravenous"] = {
442133,
},
["<DNT> Placeholder Text"] = {
472799,
473884,
1220652,
1223369,
1227871,
1235680,
1262285,
},
["Lightning Volley"] = {
442142,
442922,
442943,
450925,
451129,
458958,
458959,
},
["<DNT> Send Event"] = {
442152,
},
["Soft Light"] = {
442167,
},
["Dark Obscuration"] = {
442169,
},
["Honor Inert Earthen"] = {
442170,
},
["Light Blindness"] = {
442172,
442173,
},
["Sand Extraction"] = {
442174,
},
["Kelp Extraction"] = {
442175,
},
["Water Extraction"] = {
442176,
},
["Threatened Skies"] = {
442187,
},
["[DNT]Cancel Husband Nerubian Summon"] = {
442195,
},
["Coast is Clear!"] = {
442196,
},
["Helping Klaskin"] = {
442198,
},
["Channel: Dark Water Magic to Target and cosmetic stun"] = {
442199,
},
["Summon Webslinger [DNT]"] = {
442200,
461340,
},
["[DNT] Player Mounts Shraubendre - 12"] = {
442220,
},
["Lighting Incense"] = {
442244,
1300835,
},
["Small Distraction - Credit"] = {
442245,
},
["Call Webmage"] = {
442249,
},
["[DNT] Cosmetic Spawn State Emerge Freeze"] = {
442252,
},
["[DNT]Hailing Klaskin"] = {
442256,
},
["[DNT] Clothing Shifter"] = {
442258,
},
["[DNT]Cancel Hail Klaskin Root Aura"] = {
442260,
},
["Spawn Parasites"] = {
442261,
},
["Energy to 100"] = {
442262,
1311506,
},
["Despawn Me (DNT)"] = {
442265,
},
["Mineshroom Eruption"] = {
442266,
442279,
},
["[DNT]Player Aura for Combat Tracking"] = {
442281,
},
["[DNT]Husband Aura for Combat Tracking"] = {
442282,
},
["[DNT]Cancel Combat Tracking Aura on Husband"] = {
442283,
},
["[DNT]Coast is Clear Kill Credit"] = {
442286,
},
["Ascended Flurry"] = {
442287,
},
["Test Weapon Sheathing"] = {
442288,
},
["Bloody End"] = {
442289,
},
["Art of the Glaive"] = {
442290,
444661,
444810,
},
["Reaver's Glaive"] = {
442294,
444686,
444764,
1283344,
},
["[DNT]Returned Husband Kill Credit Spell"] = {
442298,
},
["[DNT] Cosmetic Spell"] = {
442302,
},
["Web-Wrapped"] = {
442304,
442309,
},
["Scout Location"] = {
442307,
442311,
442313,
},
["Scout Umbral Bazaar"] = {
442308,
442310,
},
["Scout Twitching Gorge"] = {
442312,
},
["[DNT] Haimaz Flower Hat"] = {
442314,
},
["Conjured Rivers"] = {
455493,
},
["[DNT] 11.0 Z1 - Max Level - Stormriders Assessed"] = {
442317,
},
["Just a Story"] = {
442318,
442322,
},
["[DNT] Healer Threat Reduction"] = {
442320,
},
["[DNT] Trigger Shraubendre"] = {
442325,
},
["Refine Bismuth |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442328,
},
["Refine Bismuth |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442329,
},
["Refine Aqirite |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442330,
},
["Refine Aqirite |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442331,
},
["Refine Ironclaw Ore |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442332,
},
["Refine Ironclaw Ore |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442333,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Egress - Teleport Version [DNT]"] = {
442335,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Egress - Teleport Version [DNT]"] = {
442336,
},
["Launch Dragon Isles"] = {
442340,
},
["[DNT]Ping Guardian Klaskin to Despawn"] = {
442341,
},
["Launch Zaralek Caverns and Time Rift"] = {
442342,
},
["Launch Emerald Dream"] = {
442343,
},
["[DNT]Ping Snack Klaskin to Teleport"] = {
442344,
},
["[DNT] Hearing Whispers"] = {
442346,
},
["Firing the Cannon"] = {
442347,
},
["Dummy Interact with Point Anim"] = {
442349,
},
["[DNT]Cancel Maintain Aura Klaskin"] = {
442350,
},
["Gossip NPC Appearance - Noblegarden"] = {
442352,
},
["Gossip NPC Appearance - Love is in the Air [DNT]"] = {
442353,
},
["[DNT]Ping Husband and Wife to Clone for RP"] = {
442356,
},
["[DNT] Talk and Fly Delay"] = {
442357,
},
["[DNT]Aura for Player to see Snack Husband"] = {
442359,
},
["[DNT]Cancel Snack Husband Aura"] = {
442360,
},
["[DNT] Despawn Personal Clones"] = {
442365,
471708,
1265503,
1265946,
1278015,
},
["Summon Elmo Seedheart"] = {
442368,
442370,
},
["Lightning Bulwark"] = {
443239,
},
["Water - Cosmetic - 0d rotation"] = {
442374,
},
["Water - Cosmetic - 0d rotation - Red 1"] = {
442375,
},
["Water - Cosmetic - 0d rotation - Yellow 2"] = {
442376,
},
["Water - Cosmetic - 0d rotation - Blue 3"] = {
442377,
},
["<DNT> Choice"] = {
442383,
1261392,
1296066,
1301559,
1310051,
1310070,
},
["[DNT]Feign Death"] = {
442386,
},
["Star Glimmer Toss"] = {
442388,
},
["Star Glimmer"] = {
442389,
},
["<DNT> Delay Test"] = {
442394,
},
["Burrow Effect [DNT]"] = {
442398,
},
["Ironweave Lance"] = {
442418,
},
["[DNT] Player Tracker - Teammate In Storm"] = {
442420,
},
["Calm Down!"] = {
442427,
},
["Winter Veil Cracker"] = {
442433,
},
["Storm Archon"] = {
442485,
442494,
442550,
442552,
442575,
442594,
442597,
442598,
442600,
442820,
442823,
442824,
442826,
442827,
442828,
442830,
442832,
442833,
442835,
442836,
442838,
442842,
442844,
442845,
442846,
442855,
442857,
442858,
442860,
442865,
442867,
442868,
442869,
},
["Glaive Flurry"] = {
442435,
},
["Delve Companion"] = {
442446,
},
["KC: Helped Small [DNT]"] = {
442447,
},
["Grimweave Cage"] = {
450754,
},
["Silver Hand Stonehorn"] = {
442454,
},
["[DNT] Lightning Absorb"] = {
442458,
},
["Black Blood Power"] = {
442464,
},
["[DNT] Die Already"] = {
442467,
},
["[DNT] Summon Reward"] = {
442468,
457952,
457954,
458231,
458232,
458234,
458236,
458237,
458239,
458240,
458241,
458242,
},
["KC: Helped Large [DNT]"] = {
442481,
},
["Incisive Blade"] = {
442492,
},
["Keen Engagement"] = {
442497,
},
["Cruel [DNT]"] = {
442499,
442500,
},
["Warblade's Hunger"] = {
442502,
442503,
442507,
463765,
},
["Cleansing mossy earthen"] = {
442513,
},
["Asperity"] = {
442517,
453038,
},
["Happy Hour"] = {
442525,
442542,
442545,
},
["Glimmering Illumination"] = {
442529,
},
["Burning Flame"] = {
442534,
},
["[DNT] Summon Sweets-smelling mole"] = {
442537,
},
["Cosmetic Piece"] = {
442538,
442554,
442555,
442556,
442557,
1248618,
1248634,
1248635,
1248654,
1248656,
1248778,
1281498,
1281505,
1281507,
1281508,
1306322,
1306324,
1306326,
1306331,
},
["[DNT] Batzvara - Terrace Randoms - START PING"] = {
442541,
},
["[DNT] Push Actionset"] = {
442547,
},
["Corrupt Shadows"] = {
442553,
},
["Glimmer Shimmer"] = {
442564,
},
["Gloom Chitin"] = {
442566,
},
["Stormcharged Leather"] = {
442567,
},
["Convo Launcher - Midpoint [DNT]"] = {
442568,
},
["Sunless Carapace"] = {
442569,
},
["Maintain Summon - Batzvara [DNT]"] = {
442570,
442571,
},
["Thunderous Hide"] = {
442572,
},
["[DNT] Time Boss Non Interactable"] = {
442576,
},
["Feign Death (Sitting + Weapon Out)"] = {
442588,
},
["Storm Energy [DNT]"] = {
442590,
442591,
},
["Disregard"] = {
442611,
},
["Arouse Senses"] = {
442614,
},
["Reaver's Mark"] = {
442624,
442679,
},
["Skilled Sharpener"] = {
442626,
1226060,
},
["Master Sharpener"] = {
442630,
1226061,
},
["Spewing Hemorrhage"] = {
442631,
442635,
442656,
445936,
454848,
464223,
},
["Skilled Carver"] = {
442637,
},
["Expert Carver"] = {
442639,
},
["Master Carver"] = {
442640,
},
["Swarming Surprise"] = {
442641,
442995,
},
["What's That?"] = {
442642,
442653,
},
["Specular Rainbowfish Lure"] = {
442644,
},
["Quiet River Bass Lure"] = {
442645,
},
["Dornish Pike Lure"] = {
442646,
},
["Arathor Hammerfish Lure"] = {
442647,
},
["Roaring Anglerseeker Lure"] = {
442648,
},
["Infusion: Crystal"] = {
442649,
},
["Infusion: Spores"] = {
442650,
},
["Infusion: Writhing"] = {
442651,
},
["Elusive Creature Lure"] = {
442652,
},
["Beast Lure Scent"] = {
442654,
},
["Supreme Beast Lure"] = {
442655,
},
["Delve Key Pickup Credit"] = {
442658,
},
["Queue for Tear Down This Wall!"] = {
442667,
442668,
},
["Queue for Stormsea Landing"] = {
442669,
},
["Queue for Assault on Shaol'mara"] = {
442670,
},
["Queue for Assault on Zeb'tula"] = {
442671,
},
["Queue for To the Skies!"] = {
442672,
442673,
},
["Queue for The Fall of Shan Bu"] = {
442674,
442675,
},
["Queue for Troves of the Thunder King"] = {
442676,
},
["Mole Target [DNT]"] = {
442677,
},
["Marker Guide [DNT]"] = {
442681,
},
["Aldrachi Tactics"] = {
442683,
},
["Thrill of the Fight"] = {
442686,
442688,
442695,
1227062,
},
["Xuen's Guidance"] = {
442687,
},
["Alleria Timeline [DNT]"] = {
442692,
},
["Colossal Spider Birth"] = {
442697,
},
["AlleriaRemovedVoidBubble [ DNT]"] = {
442698,
443187,
},
["Juicy Grub"] = {
442700,
},
["Vengeful Fire Spirit"] = {
443100,
},
["AlleriaVoid"] = {
442707,
},
["No Visitors!"] = {
442709,
},
["11.0 Z2 - Max Level - Ch 3 - Q11 - No Visitors Kick Back"] = {
442712,
},
["Q06 Cancel [DNT]"] = {
442713,
},
["Army Unto Oneself"] = {
442714,
},
["Queue for Finding the Secret Ingredient"] = {
442716,
},
["Queue for Noodle Time"] = {
442717,
},
["Fury of the Aldrachi"] = {
442718,
444806,
},
["Restore Balance"] = {
442719,
},
["Voracious Worm Birth"] = {
442722,
},
["Blood Parasites"] = {
442728,
},
["[DNT] Cosmetic Dust Visual Attack No Target"] = {
442729,
},
["Incorruptible Spirit"] = {
442736,
442788,
},
["Egg Basket Wild"] = {
442741,
},
["Temple Training"] = {
442743,
},
["Power Snack!"] = {
442746,
442751,
},
["Niuzao's Protection"] = {
442747,
442749,
},
["11.0 Z2 - Ch 3 - Q11 - Boss - 2. Hold"] = {
442791,
},
["Sanguine Overflow"] = {
463067,
463096,
463295,
463318,
},
["[DNT] Summon Guidebian"] = {
442797,
},
["Quest Accept Timeline [DNT]"] = {
442798,
},
["11.0 Z2 - Ch 3 - Q11 - Boss - 1. Hold"] = {
442805,
},
["Wounded Quarry"] = {
442806,
474339,
},
["[DNT] War Golems Awaken [WGA]"] = {
442815,
},
["August Dynasty"] = {
442818,
442850,
},
["[DNT] Ping Beast Captive"] = {
442899,
},
["Keep Ending Scene Active [DNT]"] = {
442907,
},
["[DNT] The Water Flows"] = {
442920,
},
["[DNT] Robot Attack Conversation 04"] = {
442954,
},
["[DNT] Robot Attack Conversation 05"] = {
442955,
},
["[DNT] Robot Attack Conversation 06"] = {
442956,
},
["[DNT] Robot Attack Conversation 07"] = {
442957,
},
["[DNT] Robot Attack Conversation 08"] = {
442958,
},
["[DNT] Giant Robot Health Thresholds"] = {
442959,
},
["Patrol Torch"] = {
442963,
},
["[DNT] Ludwin VFX"] = {
442964,
},
["[DNT] Camera flash"] = {
442965,
1217569,
},
["[DNT] Fog 1"] = {
442966,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Lufsela Rename (RPS)"] = {
442967,
},
["Weaver's Tutelage"] = {
442981,
},
["General's Phalanx"] = {
442982,
442999,
443026,
},
["Vizier's Savvy"] = {
442983,
},
["Magical Mulch"] = {
442988,
1221179,
},
["Imbued Mulch"] = {
442989,
1221180,
},
["Empowered Mulch"] = {
442990,
1221181,
},
["Unleashed Swarm"] = {
442994,
443064,
},
["Faerin Combat Name Override [DNT]"] = {
443008,
},
["Faerin Override Force Reaction (DNT)"] = {
443009,
},
["Chronostabilizing"] = {
443010,
443096,
1241269,
},
["Thread"] = {
443011,
},
["Spending Timelessness Together"] = {
443013,
443025,
},
["Burning Fungal Pod"] = {
443018,
},
["Ironweave Tornado"] = {
443027,
443036,
},
["Celestial Conduit"] = {
448380,
1248989,
1248992,
},
["Grasp From Beyond"] = {
443031,
443042,
},
["[DNT] Weaver - Level 1 Unlock"] = {
443033,
},
["(DNT) Kill Credit: Horde Banner Placed"] = {
443035,
},
["[DNT] Weaver Minus 1500"] = {
443045,
},
["Expert Overloader"] = {
443047,
449025,
1223016,
1225600,
},
["Scamper"] = {
443051,
},
["Warp Slam"] = {
443052,
},
["Predator Slam"] = {
443054,
443057,
},
["[DNT] Invisible"] = {
443055,
1266671,
1290623,
1314304,
},
["Jade Sanctuary"] = {
443059,
448508,
},
["Collecting Staff"] = {
443062,
},
["Punt Helper"] = {
443067,
},
["Spike Eruption"] = {
443071,
443089,
443091,
},
["Courage of the White Tiger"] = {
443087,
443088,
457917,
460127,
},
["[DNT] End Q03/04 Conversation"] = {
443094,
},
["[DNT] Can Start Q03/04 Conversation"] = {
443095,
},
["[DNT] Ausgazur - Wax Gossip - START PING"] = {
443098,
},
["Pull Golden Egg"] = {
443101,
443103,
443307,
},
["[DNT] Brewery Cosmetic RP - Feed Bees"] = {
443108,
},
["Radiant-Twisted Mycelium"] = {
443109,
},
["Ram Charge"] = {
443114,
443115,
443185,
},
["Moose Charge"] = {
443116,
443117,
443146,
},
["[DNT] Winter Veil Cracker - Push Loot"] = {
443121,
},
["\"Defeat\" Prop"] = {
443129,
},
["No Keyflame"] = {
443131,
},
["[DNT] See Bonus Objective"] = {
443132,
},
["Auto-Gun"] = {
443133,
},
["Auto-Rocket"] = {
443134,
443135,
},
["[RP]Boss spawn"] = {
443261,
},
["Enshrouding Pulse"] = {
443138,
443172,
},
["[DNT] Remove Threat"] = {
443152,
},
["[DNT] Player Appearance Aura - Force Worgen Form"] = {
443155,
},
["Silken Thread"] = {
443159,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Kill Increment"] = {
443160,
},
["Dispel Form"] = {
443166,
},
["Disengage Thread"] = {
443167,
},
["Dark Devour"] = {
443175,
},
["Grant Kill Credit: Fog sample collected - ANY [DNT]"] = {
443173,
},
["Desecrating Blades"] = {
443179,
443182,
},
["(DNT) Kill Credit: Horde Decorations Placed"] = {
443180,
},
["Head Back"] = {
443183,
},
["SMAAAAASH! (Creature) [DNT]"] = {
443186,
},
["Pheromones Revealed"] = {
443190,
444905,
},
["Anub'zekt Insect RP [DNT]"] = {
443191,
},
["Crimson Rain"] = {
443203,
443305,
459953,
459955,
459956,
459969,
},
["Adjusting Gear"] = {
443219,
},
["Hail the Flame!"] = {
443231,
},
["Gelatinous Unguent"] = {
443269,
443310,
},
["Roiling Elixir"] = {
443268,
443271,
},
["Malodorous Philter"] = {
443270,
},
["Vulnerable Membrane"] = {
443245,
443298,
446003,
446016,
},
["Defiled Strikes"] = {
443246,
443247,
},
["Prepare and Port"] = {
443249,
443250,
443251,
443252,
445903,
454035,
454036,
454038,
454039,
454520,
},
["Flight of the Red Crane"] = {
443255,
443263,
443272,
443611,
443614,
457459,
},
["Titan's Gift"] = {
443264,
},
["[DND] Neutral Firework"] = {
443267,
},
["Lost Grip"] = {
443277,
443306,
452994,
},
["Summon Dander"] = {
443280,
443281,
},
["[DNT] Ping POI blob bunny"] = {
443283,
1224483,
},
["Shadow Arrows"] = {
443284,
443285,
443286,
443288,
},
["Heart of the Jade Serpent"] = {
443294,
},
["Sleeprunning"] = {
443301,
457026,
},
["Skardyn Jump [DNT]"] = {
443313,
454664,
},
["Hazard to Climbers"] = {
443314,
443477,
},
["[DNT] Timerunning - Set Bind to Hub 1"] = {
443317,
},
["[DNT] Tell Seagulls to Move"] = {
443318,
},
["SMAAAAASH! (Quest Object) [DNT]"] = {
443319,
},
["[DNT] Tell Seagulls to Disembark"] = {
443321,
},
["[DNT] Tell Seagulls to Board"] = {
443322,
},
["SMAAAAASH! (Helpful Spell-Giving Object) [DNT]"] = {
443323,
},
["Airship Munitions"] = {
443326,
},
["Throw Munitions"] = {
443327,
},
["[DNT] Cancel Sleep"] = {
443332,
},
["Teleport Outside (DNT)"] = {
443335,
},
["Skardyn Swarm - Jump Charge Land"] = {
443341,
},
["Wind Elemental Costume"] = {
443343,
},
["Map Icon Debug"] = {
443349,
},
["Place Fog Collector"] = {
443370,
},
["Faerin Vertex Alpha 0 [DNT]"] = {
443373,
},
["Learn Transmog: Plunderlord Tabard"] = {
443375,
},
["Learn Transmog: Plunderlord Eyepatch"] = {
443376,
},
["Sigil of Algari Concordance"] = {
452310,
452325,
452457,
452459,
452496,
452498,
},
["[DNT] Fog Collector summon"] = {
443379,
},
["Entropic Skardyn Core"] = {
449259,
449267,
},
["Cinderbrew Stein"] = {
443381,
446866,
450493,
450502,
450610,
},
["Ravenous Honey Buzzer"] = {
443387,
448903,
450038,
469579,
},
["Synergistic Brewterializer"] = {
449376,
449381,
449490,
},
["Dark Tower RTC"] = {
443400,
443406,
471096,
},
["Skarmorak Shard"] = {
449799,
},
["Gear-A-Rang Launcher"] = {
449842,
},
["Scrapsinger's Symphony"] = {
450002,
},
["High Speaker's Accretion"] = {
450922,
451247,
},
["Elemental Reverb"] = {
443418,
},
["Carrying Web Spool"] = {
443419,
},
["Ancient Fellowship"] = {
443423,
},
["Spiritwalker's Momentum"] = {
443425,
},
["Energizing Strikes"] = {
443439,
443440,
},
["Earthen Communion"] = {
443441,
},
["Routine Communication"] = {
443445,
},
["Final Calling"] = {
443446,
},
["Maelstrom Supremacy"] = {
443447,
},
["Primordial Capacity"] = {
443448,
},
["Latent Wisdom"] = {
443449,
},
["Offering from Beyond"] = {
443451,
},
["Ancestral Swiftness"] = {
448861,
448866,
},
["Copter Highlight"] = {
443466,
},
["[DNT] Oil well go dark"] = {
443470,
},
["[DNT] Korgran CDI change"] = {
443476,
},
["Permanent Feign Death (Blood Pool + arrows)"] = {
443479,
},
["Slow Suicide"] = {
443480,
443481,
},
["[DNT] Summon - South"] = {
443484,
},
["[DNT] Maintain Summons - South"] = {
443485,
},
["Cycle of Death"] = {
1290864,
},
["[DNT] Safety Teleport"] = {
443489,
},
["[DNT] Q01 - Accept Cover Spell"] = {
443490,
},
["[DNT] Giant Robot Calls Sundraskeld"] = {
443496,
},
["[DNT] Beehive Stalker Aura"] = {
443504,
},
["[DNT] Beehive"] = {
443505,
448243,
448254,
},
["Raging Waters"] = {
443508,
},
["[DNT] Mount Up on Supercharged Rook - North"] = {
443517,
},
["[DNT] Giant Robot Calls Austraskeld"] = {
443521,
},
["[DNT] Giant Robot Calls Nurdraskeld"] = {
443522,
},
["Candle Conductor's Whistle"] = {
450416,
450458,
450459,
450460,
},
["Burin of the Candle King"] = {
451808,
451856,
},
["Remnant of Darkness"] = {
451602,
},
["Tome of Light's Devotion"] = {
450674,
},
["Bursting Lightshard"] = {
450930,
},
["Mereldar's Toll"] = {
450551,
},
["[DNT] Summon - East"] = {
443542,
},
["[DNT] Maintain Summons - East"] = {
443543,
},
["Refracting Aggression Module"] = {
451779,
},
["[DNT] Summon - North"] = {
443547,
},
["[DNT] Maintain Summons - North"] = {
443548,
},
["Harvester's Edict"] = {
443549,
451991,
},
["Moose Charge Knockback"] = {
443553,
},
["Twin Fang Instruments"] = {
450157,
450204,
},
["Cirral Concoctory"] = {
452368,
452371,
},
["Carrying Suspicious Syringe"] = {
443561,
},
["Carrying Sewing Shear"] = {
443562,
},
["Releasing Rustmites"] = {
443563,
},
["Chi-Ji's Swiftness"] = {
443566,
443569,
},
["Inner Compass"] = {
443571,
},
["Crane Stance"] = {
443572,
},
["Ox Stance"] = {
443574,
455068,
455071,
},
["Tiger Stance"] = {
443575,
},
["Serpent Stance"] = {
443576,
},
["Weaving Fate"] = {
443578,
443579,
443580,
443581,
443582,
454360,
454363,
454398,
454399,
454400,
454401,
},
["Pouring Toxin"] = {
443583,
},
["Unity Within"] = {
443589,
443591,
443592,
},
["Setting Fire"] = {
443594,
},
["Water Elemental Costume"] = {
443597,
},
["Uncontrollable Rage"] = {
443598,
},
["Throw Paralytic Draught"] = {
443599,
443600,
443601,
},
["Swimmer Aura [DNT]"] = {
443607,
},
["[DNT] Ping Celle"] = {
443610,
},
["Gruesome Disgorge"] = {
459801,
463968,
},
["Dornogal Portal Cosmetic [DNT]"] = {
443618,
},
["Military Grunt Costume"] = {
443619,
461974,
},
["Dornogal Civilian Costume"] = {
443624,
461975,
},
["Yu'lon's Knowledge"] = {
443625,
},
["[DNT] Fog Collector Override Aura"] = {
443633,
},
["Recently Greeted"] = {
443642,
},
["Titanic Flak"] = {
443644,
444899,
},
["Titanic Flak - Start"] = {
443645,
},
["[DNT] Giant Robot Cosmetic Cannon"] = {
443648,
},
["[DNT] Homing Missile Aura"] = {
443651,
},
["[DNT] Shield"] = {
443652,
1253693,
},
["Brilliant Victory"] = {
443669,
443671,
},
["[DNT] Weaver - Level 2 Unlock"] = {
443674,
},
["[DNT] Weaver - Level 3 Unlock"] = {
443675,
},
["[DNT] Weaver - Level 4 Unlock"] = {
443676,
},
["[DNT] General - Level 1 Unlock"] = {
443677,
},
["[DNT] General - Level 2 Unlock"] = {
443679,
},
["[DNT] General - Level 3 Unlock"] = {
443680,
},
["[DNT] General - Level 4 Unlock"] = {
443681,
},
["[DNT] Vizier - Level 1 Unlock"] = {
443682,
},
["[DNT] Vizier - Level 2 Unlock"] = {
443683,
},
["[DNT] Vizier - Level 3 Unlock"] = {
443684,
},
["[DNT] Vizier - Level 4 Unlock"] = {
443686,
},
["Dragonblight - Sseratus Scenario Aura"] = {
443687,
},
["Toxic Victory"] = {
443711,
},
["Spelunker's Leather Jerkin"] = {
443695,
},
["Spelunker's Leather Footpads"] = {
443696,
},
["Spelunker's Practiced Mitts"] = {
443697,
},
["Spelunker's Practiced Hat"] = {
443698,
},
["Spelunker's Practiced Britches"] = {
443699,
},
["Spelunker's Practiced Shoulders"] = {
443700,
},
["Spelunker's Practiced Sash"] = {
443701,
},
["Spelunker's Leather Bands"] = {
443702,
},
["Tracker's Chitin Hauberk"] = {
443703,
},
["Tracker's Chitin Galoshes"] = {
443704,
},
["Tracker's Toughened Handguards"] = {
443705,
},
["Tracker's Toughened Headgear"] = {
443706,
},
["Tracker's Toughened Links"] = {
443707,
},
["Tracker's Toughened Shoulderguards"] = {
443708,
},
["Tracker's Toughened Girdle"] = {
443709,
},
["Tracker's Chitin Cuffs"] = {
443710,
},
["Glamrok Pet Unlock <DNT>"] = {
443712,
},
["Title Unlock <DNT>"] = {
443713,
},
["Pepe Unlock <DNT>"] = {
443714,
},
["Toy Unlock <DNT>"] = {
443715,
},
["Quest Unlock <DNT>"] = {
443716,
},
["Secret Treasure"] = {
443732,
},
["Ritual Flame"] = {
1218411,
1218431,
},
["11.0 Carry Crate - Arathi"] = {
443738,
},
["Splintering Sorcery"] = {
443739,
},
["Protection of Sseratus"] = {
443741,
443746,
},
["[DNT] Play Fight"] = {
443744,
},
["Ping Stormguard Death [DNT]"] = {
443756,
},
["On Quest Accept - Urtago to Outpost"] = {
443757,
},
["[DNT] Scorpion Boss Summon"] = {
443765,
},
["Glow Visual [DNT]"] = {
443767,
},
["Gundargaz Civilian Costume"] = {
443769,
461972,
},
["Splinterstorm"] = {
443783,
},
["Collecting Blessing"] = {
443791,
},
["Unfinished"] = {
443792,
},
["Console Malfunction"] = {
443799,
443800,
443802,
},
["[DNT] Summon Niffen"] = {
443805,
},
["Memory Zap"] = {
443810,
443811,
445955,
445957,
},
["[DNT] 11.0 Z1 - Ultra Rare Robot Attack - On Quest (RPS)"] = {
443815,
},
["[DNT] Cosmetic - Sleeping Giants"] = {
443817,
443821,
},
["[DNT] Giant Robot Fight Aura Removals"] = {
443818,
470512,
},
["[DNT] ARTC - ALW"] = {
443820,
},
["Fueling"] = {
443823,
456429,
456430,
},
["Swallowing Darkness"] = {
451409,
451411,
},
["Aphotic Communion"] = {
443832,
450051,
450054,
461078,
461218,
},
["Desolate Surge"] = {
443840,
},
["Air Purifier Disperse"] = {
443844,
},
["Gleaming [DNT]"] = {
443845,
},
["Recently Nourished"] = {
443857,
},
["Dragonblight - Purge Corpses - Scenario Aura [DNT]"] = {
443859,
},
["Purified Air"] = {
443862,
1217812,
},
["Carrying Fire Motes"] = {
443865,
},
["Throw Fuel"] = {
443867,
},
["Create Totem"] = {
443874,
443875,
1217842,
1217860,
},
["What hit me?!"] = {
443876,
},
["[DNT] Remove Giant Auras"] = {
443883,
443884,
443885,
},
["Abyssal Infusion"] = {
454037,
454040,
},
["[DNT] Slow"] = {
443890,
},
["[DNT] Death Board Conversation"] = {
443894,
},
["Portalkeeper Visual [DNT]"] = {
443904,
1218711,
1238025,
},
["[DNT] Cover Spell Nourishment"] = {
443912,
},
["Metal Splinters"] = {
443913,
},
["Ironweave Garrote"] = {
443924,
443926,
},
["[DNT] Disable Player Auto Attack"] = {
443927,
},
["[DNT] Player Idle Anim Replacement"] = {
443928,
},
["Seeking Scarabs"] = {
443929,
443943,
450364,
450365,
},
["[DNT] Deviate Fish Scenario Marker"] = {
443932,
},
["Spirit Transform [DNT]"] = {
443946,
443989,
444003,
444012,
},
["Spirit Visual [DNT]"] = {
443947,
},
["Weathered Stormfront Vest"] = {
443951,
},
["Soul Burst [DNT]"] = {
443955,
},
["Smoldering Pollen Hauberk"] = {
443961,
},
["Guardians: Baron (DNT)"] = {
443966,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
443967,
},
["Guardians"] = {
443968,
443974,
},
["Fog Tracer"] = {
443970,
},
["Bloodchill Toxin"] = {
443978,
},
["Honey Gorged"] = {
443983,
},
["Summon: Disc [DNT]"] = {
443987,
},
["Gossamer Weave"] = {
443998,
444029,
},
["[DNT] Talk To Me"] = {
444004,
1215607,
1224470,
1261314,
1265796,
1273012,
1280619,
},
["Rider's Champion"] = {
444005,
},
["Teleport to HIllside (2s Delay) [DNT]"] = {
444007,
},
["On a Paler Horse"] = {
444008,
444932,
448936,
},
["Death Charge"] = {
444010,
461461,
},
["[DNT] Normal Phase"] = {
444013,
444014,
},
["Chest Blocker [DNT]"] = {
444015,
},
["Administering Antiparalytic Serum"] = {
444021,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - South"] = {
444026,
},
["Cloud Farming"] = {
444027,
},
["[DNT] Cloud Farming Credit"] = {
444028,
},
["Wicked Flame"] = {
444031,
},
["[DNT] Aggro Puppets"] = {
444032,
},
["Whitemane's Famine"] = {
444033,
},
["Hungering Thirst"] = {
444037,
},
["Apocalypse Now"] = {
444040,
444244,
},
["Mograine's Might"] = {
444047,
},
["Nazgrim's Conquest"] = {
444052,
},
["Kill Credit: Drills Powered [DNT]"] = {
444053,
},
["[DNT] Shadowy Fog Beast"] = {
444058,
449478,
},
["[DNT] Giant Robot Fight Accessibility Aura Removals"] = {
444060,
},
["Wave Goodbye"] = {
444061,
444062,
},
["Despawn Shadeling [DNT]"] = {
444064,
},
["[DNT]Fireworks Celebration"] = {
444065,
},
["Fury of the Horsemen"] = {
444069,
},
["Horsemen's Aid"] = {
444074,
},
["Carapace-Backed Hide"] = {
444075,
},
["Crystalfused Hide"] = {
444076,
},
["Writhing Hide"] = {
444077,
},
["Sporecoated Hide"] = {
444078,
},
["Leyfused Hide"] = {
444079,
},
["[DNT] King Mosh Scenario Marker"] = {
444080,
},
["Pact of the Apocalypse"] = {
444083,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - East"] = {
444084,
},
["Chitin Armor Banding"] = {
444086,
},
["Storm-Touched Weapon Wrap"] = {
444087,
},
["Dragonblight - Rescue Tadpoles - Scenario Aura [DNT]"] = {
444092,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - North"] = {
444093,
},
["Trollbane's Icy Fury"] = {
444097,
},
["Mawsworn Menace"] = {
444099,
},
["Fungal Takeover"] = {
444100,
},
["Dual Layered Armor Kit"] = {
444104,
},
["Apothecary's Cap"] = {
444105,
},
["Steelsmith's Apron"] = {
444107,
},
["Scrapsmith's Gloves"] = {
444110,
},
["Gardener's Basket"] = {
444112,
},
["Gemcutter's Apron"] = {
444114,
},
["Hideshaper's Cover"] = {
444116,
},
["Hideseeker's Pack"] = {
444118,
},
["Hideseeker's Hat"] = {
444120,
},
["Thunderous Drums"] = {
444122,
},
["[DNT] Summon Guardian: Noli Marlen"] = {
444125,
444126,
},
["[DNT] Fog Tracer Override Aura"] = {
444129,
},
["Water Heal [DNT]"] = {
444130,
444133,
},
["[DNT] King Gordok Scenario Marker"] = {
444138,
},
["Race Times: Dornogal Drift"] = {
444141,
},
["Race Times: Storm's Watch Survey"] = {
444142,
},
["Race Times: Basin Bypass"] = {
444143,
},
["Race Times: The Wold Ways"] = {
444144,
},
["Uncontrolled Detonation"] = {
444145,
444175,
},
["Race Times: Thunderhead Trail"] = {
444146,
},
["Race Times: Orecreg's Doglegs"] = {
444147,
},
["Race Times: Earthenworks Weave"] = {
444148,
},
["Race Times: Ringing Deeps Ramble"] = {
444149,
},
["Race Times: Chittering Concourse"] = {
444150,
},
["Race Times: Cataract River Cruise"] = {
444151,
},
["Race Times: Taelloch Twist"] = {
444152,
},
["Blightstorm"] = {
444174,
444180,
},
["Race Times: Opportunity Point Amble"] = {
444154,
},
["Race Times: Dunelle's Detour"] = {
444155,
},
["Race Times: Tenir's Traversal"] = {
444156,
},
["Race Times: Light's Redoubt Descent"] = {
444157,
},
["Race Times: Stillstone Slalom"] = {
444158,
},
["Race Times: Mereldar Meander"] = {
444159,
},
["Race Times: Velhan's Venture"] = {
444161,
},
["Race Times: City of Threads Twist"] = {
444162,
},
["Race Times: Maddening Deep Dip"] = {
444163,
},
["Race Times: The Weaver's Wing"] = {
444164,
},
["Ky'veza's Cruel Implements"] = {
444166,
},
["Race Times: Rak-Ahat Rush"] = {
444167,
},
["Race Times: Pit Plunge"] = {
444168,
},
["Race Times: Siegehold Scuttle"] = {
444169,
},
["Voracious Stagshell Spawn"] = {
444170,
444179,
},
["Khaz Algar Milling"] = {
444181,
},
["Algari Treatise on Herbalism"] = {
444182,
},
["Algari Treatise on Mining"] = {
444183,
},
["Algari Treatise on Blacksmithing"] = {
444184,
},
["Algari Treatise on Leatherworking"] = {
444185,
},
["Algari Treatise on Tailoring"] = {
444186,
},
["Algari Treatise on Alchemy"] = {
444187,
},
["Algari Treatise on Enchanting"] = {
444188,
},
["Algari Treatise on Jewelcrafting"] = {
444189,
},
["Codified Greenwood"] = {
444190,
},
["Boundless Cipher"] = {
444191,
},
["Darkmoon Sigil: Ascension"] = {
444192,
},
["Darkmoon Sigil: Radiance"] = {
444193,
},
["Darkmoon Sigil: Symbiosis"] = {
444194,
},
["Darkmoon Sigil: Vivacity"] = {
444195,
},
["Inquisitor's Torch"] = {
444196,
},
["Vagabond's Torch"] = {
444197,
},
["Vagabond's Careful Crutch"] = {
444198,
},
["Vagabond's Bounding Baton"] = {
444199,
},
["Inquisitor's Crutch"] = {
444200,
},
["Inquisitor's Baton"] = {
444201,
},
["Vantus Rune: Nerub-ar Palace"] = {
444203,
457609,
458667,
458668,
},
["Lightweight Scribe's Quill"] = {
444204,
},
["Silver Tongue's Quill"] = {
444205,
},
["Hasty Alchemist's Mixing Rod"] = {
444206,
},
["Burnt Rolling Pin"] = {
444208,
},
["Algari Missive of the Aurora"] = {
444210,
},
["Algari Missive of the Feverflare"] = {
444211,
},
["Algari Missive of the Fireflash"] = {
444212,
},
["Algari Missive of the Harmonious"] = {
444213,
},
["Algari Missive of the Peerless"] = {
444214,
},
["Algari Missive of the Quickblade"] = {
444215,
},
["Shadow Ink"] = {
444221,
},
["Apricate Ink"] = {
444222,
},
["Algari Treatise on Engineering"] = {
444223,
},
["Transcribe: Ascension"] = {
444224,
},
["Transcribe: Vivacity"] = {
444225,
},
["Transcribe: Symbiosis"] = {
444226,
},
["Transcribe: Radiance"] = {
444227,
},
["Algari Treatise on Skinning"] = {
444236,
},
["[DNT] Gahz'rilla Scenario Marker"] = {
444237,
},
["Ingredient A Visuals"] = {
444239,
1246523,
},
["Ingredient B Visuals"] = {
444240,
1246525,
},
["Ingredient C Visuals"] = {
444241,
1246526,
},
["Splintering Orbs"] = {
444256,
},
["[DNT] Spider Eyes Scenario Marker"] = {
444262,
},
["Bronzebeard Family Compass"] = {
444312,
},
["[DNT] Desk Jump"] = {
444267,
444268,
},
["Azeroth's Voice"] = {
444270,
},
["Ping: First fog trace hit [DNT]"] = {
444272,
},
["[DNT] Spider Eyes Credit Normal"] = {
444279,
444300,
},
["Kobold Carry Scrap [DNT]"] = {
444281,
},
["Bot Teleport"] = {
444283,
463322,
},
["Archiving Memories"] = {
444287,
},
["PushActionset Spawn Kobold Scrounger [DNT]"] = {
444295,
},
["Offers Sargerite [DNT]"] = {
444299,
},
["Strand Dismount"] = {
444305,
},
["[DNT] Cancel Beckon Conversation + Despawn Clones + Send Event"] = {
444315,
},
["Demotivated"] = {
444317,
},
["[DNT] Rummaging"] = {
444320,
},
["[DNT] Become Active"] = {
444321,
},
["Lifecinders"] = {
444322,
},
["Stormheart"] = {
444325,
444326,
},
["[DNT] Cloud Farming Time"] = {
444334,
},
["[DNT] Check for Mount"] = {
444335,
},
["[DNT] Spawn Shadeling Event"] = {
444339,
},
["[DNT] Summon Shadeling Periodic Aura"] = {
444340,
},
["[DNT] Spider Eyes Credit Large"] = {
444342,
444343,
},
["[DNT] Spider Eyes Credit Small"] = {
444344,
444345,
},
["Detonate Fuel Crystals"] = {
444348,
},
["On Death Proc"] = {
444350,
},
["Need Sparks of War [DNT]"] = {
444352,
1305834,
},
["Spark of War"] = {
444353,
1305835,
},
["(DNT) Zen Pilgrimage"] = {
444357,
},
["Light of the Prophet"] = {
444358,
444361,
},
["[DNT] Unkillable"] = {
444359,
},
["Strength of the Krokul"] = {
444360,
444362,
},
["[DNT] Apply Volatile Fuel Periodic"] = {
444365,
},
["(DNT) Ride Earthen Power Suit"] = {
444367,
444371,
},
["[DNT] Volatile Fuel Dummy"] = {
444369,
},
["Dark Vigil"] = {
444374,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex (HCR)"] = {
444375,
449814,
},
["Hematemesis"] = {
444376,
},
["[DNT] Alleria Defend Dive"] = {
444384,
},
["Speaker's Wrath"] = {
444442,
444451,
},
["Grant Kill Credit: Photo taken [DNT]"] = {
444412,
},
["Ferocious Charge"] = {
444415,
444421,
444422,
1214529,
},
["Open Lock, Trigger Rummaging [DNT]"] = {
444417,
},
["Essence Drained"] = {
444426,
},
["Honored Citizen"] = {
444428,
},
["DNT Flag tracker"] = {
444437,
457755,
457812,
457823,
457824,
457825,
457826,
1279795,
1280735,
1280744,
1285663,
},
["[DNT] Event"] = {
444440,
1223233,
1223237,
1230107,
1244598,
1246373,
1300075,
},
["[DNT] Say"] = {
444441,
463524,
1266963,
},
["[DNT] Pause Idle Animation"] = {
444443,
},
["(DNT) Cancel Summons"] = {
444450,
1224103,
1231359,
1232476,
},
["Dragonblight - Champion's Call - Scenario Aura [DNT]"] = {
444459,
},
["Wave Spawn Blocker [DNT]"] = {
444472,
},
["Hysteric Screech"] = {
444473,
},
["[DNT] Fog teleport"] = {
444475,
},
["Controlled Instincts"] = {
444483,
},
["[DNT] Quilboar Scenario Marker"] = {
444485,
},
["Honey Drone Vac"] = {
444657,
444729,
444730,
444745,
444753,
},
["Frothing Gluttony"] = {
445946,
},
["Npc Join Player Party"] = {
444493,
1247322,
1247558,
1249690,
},
["Invoke Terrors"] = {
444497,
444712,
},
["Arathi Lynx"] = {
444498,
444499,
},
["Read The Vizier's Invitation"] = {
444500,
444501,
},
["Forgefire Turbocharge"] = {
444503,
},
["Dispensing Pheromones"] = {
444514,
},
["Stay a While [DNT]"] = {
444516,
},
["Delayed Update Zone Auras and Phase Shift and Start Convo"] = {
444560,
444562,
444564,
},
["Arathi Carry Torch"] = {
444572,
444630,
},
["Warmth of the Eternal Flame"] = {
444614,
},
["[DNT] Science Magic"] = {
444615,
},
["Empowered Purifying Light"] = {
444619,
},
["Titanic Flak - Missile"] = {
444620,
},
["Symbiosis: Dummy Spell"] = {
444623,
},
["Vivacity: Dummy Spell"] = {
444627,
},
["Evolution: Dummy Spell"] = {
444629,
},
["Shine: Dummy Spell"] = {
444632,
},
["Aura - PushActionset Spawn Kobold Scrounger [DNT]"] = {
444635,
},
["Titanic Plasma Bolt"] = {
444638,
},
["Trigger aggro {DNT}"] = {
444639,
},
["Infinite Arrows"] = {
444641,
444645,
444648,
},
["Lynxnip"] = {
444650,
},
["Discard Junk [DNT]"] = {
444660,
},
["Shifting Shards"] = {
444675,
},
["Stone Hide"] = {
444683,
1214697,
},
["Exhilarating Speed"] = {
444685,
1217500,
},
["Fracturing Leap"] = {
444688,
444692,
},
["[DNT] Cave Escaped Credit"] = {
444689,
},
["Savage Wound"] = {
444697,
444702,
458067,
},
["[DNT] Summon Rare"] = {
444699,
},
["Summon Titan Orb"] = {
444708,
444811,
},
["Orb Zap"] = {
444709,
444710,
444714,
},
["Carrying Fire Honey"] = {
444711,
},
["Dorn Movement"] = {
444718,
},
["Towing Dorn"] = {
444721,
444725,
},
["[DNT] Cave Escort ongoing"] = {
444723,
444724,
},
["Objective Completed [DNT]"] = {
444742,
444744,
444748,
444750,
},
["Love's Loss"] = {
444746,
},
["[PH] Summoning Eligibility"] = {
444749,
},
["Slippery Slinging"] = {
444752,
444754,
},
["Look Again"] = {
444756,
},
["Slayer's Dominance"] = {
444767,
},
["Imminent Demise"] = {
444769,
445606,
},
["Death Drive"] = {
444770,
445630,
},
["Show No Mercy"] = {
444771,
},
["Overwhelming Blades"] = {
444772,
},
["Fierce Followthrough"] = {
444773,
458689,
},
["Reap the Storm"] = {
444775,
446005,
},
["Vicious Agility"] = {
444777,
},
["Culling Cyclone"] = {
444778,
},
["Slayer's Malice"] = {
444779,
},
["Idle .5 sec - Explode [DNT]"] = {
444782,
1257686,
},
["Phantasmal Image"] = {
444784,
},
["Bloody Perch"] = {
444785,
},
["Crystalline Sturgeon"] = {
444786,
},
["Bismuth Bitterling"] = {
444787,
},
["Nibbling Minnow"] = {
444788,
},
["Whispering Stargazer"] = {
444789,
},
["Goldengill Trout"] = {
444790,
},
["Specular Rainbowfish"] = {
444791,
},
["Dilly-Dally Dace"] = {
444792,
},
["Dornish Pike"] = {
444793,
},
["Roaring Anglerseeker"] = {
444794,
},
["Arathor Hammerfish"] = {
444795,
456585,
},
["Regal Dottyback"] = {
444796,
},
["Kaheti Slum Shark"] = {
444797,
},
["Pale Huskfish"] = {
444798,
},
["Sanguine Dogfish"] = {
444799,
},
["Spiked Sea Raven"] = {
444800,
},
["Queen's Lurefish"] = {
444801,
},
["Cursed Ghoulfish"] = {
444802,
},
["Awoken Coelacanth"] = {
444803,
},
["Call For Aid"] = {
444808,
444836,
444918,
445126,
445312,
449830,
449837,
},
["[DNT] Cancel All Convos + Update Phase + Zone Auras"] = {
444818,
},
["Arathi Carry Crate (DEPRECATED)"] = {
444819,
},
["Dark Ranger's Trap"] = {
444820,
1228135,
},
["[DNT] Power Crystals Scenario Marker"] = {
444821,
},
["Earthen Can Cheer"] = {
444822,
},
["Recording Memory"] = {
444823,
445897,
445898,
449632,
},
["Reactive Barrier"] = {
444827,
},
["Summon Lost Watcher"] = {
444830,
},
["Summon Forgotten Harbinger"] = {
444835,
},
["[DNT] Abandon Lamplighter's Duty"] = {
444837,
444838,
465149,
},
["[DNT] Abandon 2A or 2B"] = {
444839,
},
["Conduit of Flame"] = {
444843,
},
["Expanded Lungs"] = {
444845,
},
["Demon Visual [DNT]"] = {
444847,
},
["Flame Visual [DNT]"] = {
444848,
},
["[DNT] Lightning Bolt - Target Lock - Cone - A1"] = {
444897,
},
["[DNT] Lightning Bolt - Target Lock - Aura"] = {
444898,
},
["[DNT] Flak Bunny Aura"] = {
444900,
},
["Activating Console"] = {
444901,
},
["<DNT> Cover"] = {
444902,
445519,
1300062,
1300499,
1311618,
1311622,
1311624,
1311626,
},
["Place Bait"] = {
444903,
},
["Pylon Power"] = {
444924,
},
["Evasive Action"] = {
444926,
444929,
},
["Dragonblight - Jaraxxus - Scenario Aura [DNT]"] = {
444930,
},
["Unhindered Assault"] = {
444931,
},
["Flawless Bug Disguise"] = {
444933,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone -12db"] = {
444934,
},
["Planting Flag"] = {
444937,
},
["Specialized Phials"] = {
444939,
},
["[DNT] Bug Disguise - Flappy"] = {
444942,
},
["Talon Shred"] = {
444944,
470383,
1216056,
1295274,
},
["[DNT] Bug Disguise - Sturdy"] = {
444948,
},
["Unerring Proficiency"] = {
444974,
444976,
444981,
},
["Preemptive Strike"] = {
444979,
444997,
},
["[DNT] Pheromone Cloud"] = {
444984,
444989,
444990,
},
["Spellfrost Teachings"] = {
444986,
458411,
460568,
471742,
},
["[DNT] Web Rim Ring"] = {
444993,
},
["Priory Chest Spawn Ping [DNT]"] = {
444994,
},
["Surging Totem"] = {
455593,
458600,
1221347,
1221348,
},
["Toxic Exoskeleton"] = {
444998,
},
["<DNT> In Aegwynn's Chamber"] = {
444999,
},
["Deep Dark Victory"] = {
445002,
445003,
},
["<DNT> Start Conversation"] = {
445004,
445520,
445873,
471840,
},
["PvP War Mode Event Chest [DNT]"] = {
445007,
},
["[DNT] Run Script"] = {
445012,
463430,
},
["Spectral Slam"] = {
445016,
},
["Remembered Blackjack"] = {
445018,
445057,
445058,
},
["Voracious Consumption"] = {
445019,
445132,
},
["Fungal Victory"] = {
445020,
445139,
445156,
},
["Whirling Elements"] = {
445024,
453399,
453400,
453403,
453404,
},
["Totemic Rebound"] = {
445025,
},
["Oversized Totems"] = {
445026,
458016,
},
["Swift Recall"] = {
445027,
457676,
457678,
457679,
457680,
},
["Imbuement Mastery"] = {
445028,
},
["Amplification Core"] = {
445029,
456369,
},
["Wind Barrier"] = {
445031,
},
["Pulse Capacitor"] = {
445032,
},
["Supportive Imbuements"] = {
445033,
},
["Lively Totems"] = {
445034,
458101,
458221,
461242,
467306,
},
["Splitstream"] = {
445035,
},
["Totemic Coordination"] = {
445036,
},
["Lean Anim [DNT]"] = {
445044,
},
["[DNT] Lazy Peons Scenario Marker"] = {
445056,
},
["Summon Mysterious Child"] = {
445059,
445061,
},
["Removing Scrap"] = {
445060,
},
["[DNT] Waxy Goo Aura"] = {
445062,
},
["Fighter Ping [DNT]"] = {
445063,
450775,
450970,
450996,
451013,
},
["Dragonblight - Thorim Scenario Aura"] = {
445064,
},
["Channel Webbing"] = {
445067,
},
["Wax-coated [DNT]"] = {
445072,
},
["Shape of Flame"] = {
445074,
},
["Skewered Fillet"] = {
445082,
},
["Simple Stew"] = {
445083,
},
["Unseasoned Field Steak"] = {
445084,
},
["Roasted Mycobloom"] = {
445085,
},
["Pan-Seared Mycobloom"] = {
445086,
},
["Hallowfall Chili"] = {
445087,
},
["Coreway Kabob"] = {
445088,
},
["Flashfire Fillet"] = {
445089,
},
["Meat and Potatoes"] = {
445090,
},
["Rib Stickers"] = {
445091,
},
["Sweet and Sour Meatballs"] = {
445092,
},
["Tender Twilight Jerky"] = {
445093,
},
["Zesty Nibblers"] = {
445094,
},
["Fiery Fish Sticks"] = {
445095,
},
["Ginger-Glazed Fillet"] = {
445096,
},
["Salty Dog"] = {
445097,
},
["Deepfin Patty"] = {
445098,
},
["Sweet and Spicy Soup"] = {
445099,
},
["The Sushi Special"] = {
445100,
},
["Fish and Chips"] = {
445101,
},
["Salt Baked Seafood"] = {
445102,
},
["Marinated Tenderloins"] = {
445103,
},
["Sizzling Honey Roast"] = {
445104,
},
["Mycobloom Risotto"] = {
445105,
},
["Stuffed Cave Peppers"] = {
445106,
},
["Angler's Delight"] = {
445107,
},
["Chippy Tea"] = {
445116,
},
["Chopped Mycobloom"] = {
445117,
},
["Portioned Steak"] = {
445118,
},
["Spiced Meat Stock"] = {
445119,
},
["Hearty Food"] = {
445120,
1226167,
},
["Molten Lance"] = {
445122,
},
["Fresh Fillet"] = {
445127,
},
["Fiery Exoskeleton"] = {
445130,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile - 1 (RPS)"] = {
445137,
},
["(DNT) Rubble Explosion"] = {
445140,
},
["Kill Credit: Sturdy Disguise Chosen [DNT]"] = {
445141,
},
["Kill Credit: Spiky Disguise Chosen [DNT]"] = {
445142,
},
["Kill Credit: Flappy Disguise Chosen [DNT]"] = {
445143,
},
["[DNT] Clear Disguise Tracking Quests"] = {
445144,
},
["Arathi Demolition Charge"] = {
446015,
},
["Pheromone Spray"] = {
445146,
},
["[DNT] EAB Spot"] = {
445147,
},
["[DNT] Crawling Brawl"] = {
445150,
445224,
445225,
},
["[DNT] Credit Timer"] = {
445157,
448407,
459333,
463966,
1248189,
1264963,
},
["[DNT]4.0 Dungeon - Grim Batol - General Umbriss Cosmetic Visual - ML"] = {
445160,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile FX"] = {
445166,
},
["[DNT] Cute Animals Scenario Marker"] = {
445167,
},
["Candlelit Victory"] = {
445169,
445179,
},
["[DNT] Kill Credit: Speak to Nebb"] = {
445172,
},
["Manifest Horror"] = {
445174,
445197,
},
["[DNT] Bug Disguise Area Aura"] = {
445175,
},
["Astral Jaunt"] = {
445176,
},
["Crawling Brawl"] = {
445180,
454488,
454489,
},
["Fire Spawn"] = {
445186,
},
["[DNT] Maintain Scrit Summon"] = {
445196,
},
["Molten Stinger"] = {
445205,
},
["Scorching Sting"] = {
445217,
},
["(DNT) Kill Credit: Rubble Destroyed"] = {
445219,
},
["[DNT]Boss spawn Fire ball"] = {
445226,
},
["[DNT] Teleport VFX"] = {
445229,
448016,
},
["Chest Spawn Ping [DNT]"] = {
445231,
445232,
445233,
},
["[DNT] Summon Brawl"] = {
445234,
445241,
445243,
},
["Reverberating Onslaught"] = {
445237,
445238,
445239,
},
["Shovelling Coal"] = {
445240,
},
["Fel Cone Barrage"] = {
445254,
445258,
},
["Ram Mount"] = {
445246,
},
["Rupturing Bite"] = {
445251,
1270873,
1281713,
},
["Worldsoul Memory"] = {
445256,
461913,
461941,
},
["Porcelain Arrowhead Idol"] = {
445259,
445260,
446839,
458441,
458442,
458443,
458445,
458446,
458447,
458448,
458449,
458450,
},
["[DNT]Flag Pixy Defeated"] = {
445274,
},
["[DNT] Open Web Barrier"] = {
445277,
},
["[DNT] Cancel All Conversations"] = {
445294,
464253,
},
["[DNT] Screen Smoke and Fire"] = {
445295,
},
["[DNT] Marker Aura - Dustwallow Marsh"] = {
445300,
},
["Tinderbox Aura"] = {
445301,
},
["[DNT] Candle Credit"] = {
445302,
},
["Vicous Shockwave"] = {
445304,
445305,
},
["Pincer Slice"] = {
445311,
},
["(DNT) Autopilot Return"] = {
445316,
},
["Stormrider's Fury"] = {
449095,
449096,
449097,
449099,
},
["Oil of Beledar's Grace"] = {
445318,
},
["Gleeful Glamour - Orc"] = {
445319,
1236477,
},
["Council's Intellect"] = {
449436,
449437,
449438,
},
["Enchanted Spearwood Wand"] = {
445324,
},
["Gleeful Glamour - Troll"] = {
445326,
1236480,
},
["Illusory Adornment: Crystal"] = {
463679,
},
["Gleeful Glamour - Vulpera"] = {
445329,
1236483,
},
["Authority of Air"] = {
448830,
448831,
448832,
448833,
},
["Gleeful Glamour - Goblin"] = {
445332,
1236468,
},
["Cavalry's March"] = {
449433,
449434,
449435,
},
["Authority of Storms"] = {
449018,
449019,
449020,
449022,
449023,
},
["Illusory Adornment: Shadow"] = {
463678,
},
["Algari Mana Oil"] = {
445338,
},
["Authority of Radiant Power"] = {
448623,
448710,
448714,
448716,
},
["Authority of the Depths"] = {
449218,
},
["Gleeful Glamour - Kul Tiran"] = {
445342,
1236471,
},
["Gleeful Glamour - Lightforged Draenei"] = {
445343,
1236472,
},
["Gleeful Glamour - Zandalari Troll"] = {
445345,
1236485,
},
["Gleeful Glamour - Undead"] = {
445350,
1236481,
},
["Oathsworn's Tenacity"] = {
449116,
449117,
449118,
449120,
},
["Gleeful Glamour - Human"] = {
445352,
1236470,
},
["Scepter of Radiant Magics"] = {
445355,
},
["Gleeful Glamour - Void Elf"] = {
445356,
1236482,
},
["Gleeful Glamour - Mechagnome"] = {
445357,
1236474,
},
["Illusory Adornment: Runes"] = {
463677,
},
["Runed Bismuth Rod"] = {
445361,
},
["Gleeful Glamour - Gnome"] = {
445362,
1236467,
},
["Gleeful Glamour - Night Elf"] = {
445363,
1236475,
},
["Gleeful Glamour - Pandaren"] = {
445365,
1236478,
},
["Gleeful Glamour - Tauren"] = {
445366,
1236479,
},
["Gleeful Glamour - Blood Elf"] = {
445367,
1236461,
},
["Attack Ctar'nis"] = {
445369,
},
["Gleeful Glamour - Mag'har Orc"] = {
445370,
1236473,
},
["Mirror Powder"] = {
445371,
},
["Runed Ironclaw Rod"] = {
445372,
},
["Gleeful Glamour - Highmountain Tauren"] = {
445377,
1236469,
},
["Council's Guile"] = {
449055,
449056,
449059,
449088,
},
["Gleeful Glamour - Earthen"] = {
1236594,
},
["Stonebound Artistry"] = {
449111,
449112,
449113,
449114,
},
["Chant of Winged Grace"] = {
449735,
449736,
449737,
},
["Chant of Burrowing Rapidity"] = {
449743,
449744,
449752,
},
["Gleeful Glamour - Nightborne"] = {
445390,
1236476,
},
["Gleeful Glamour - Draenei"] = {
445391,
1236465,
},
["Chant of Leeching Fangs"] = {
449739,
449740,
449741,
},
["Concentration Concentrate"] = {
445395,
},
["Gleeful Glamour - Worgen"] = {
445397,
1236484,
},
["Gleeful Glamour - Dark Iron Dwarf"] = {
445400,
1236463,
},
["Illusory Adornment: Radiance"] = {
463680,
},
["Gleeful Glamour - Dwarf"] = {
445402,
1236466,
},
["Authority of Fiery Resolve"] = {
449210,
449211,
449212,
449213,
},
["Shrill Cries"] = {
445410,
445413,
},
["Call Shrillwings"] = {
445421,
445425,
445524,
445583,
},
["Alleria's Hungering Void"] = {
445423,
},
["[DNT] Dread in the Den - Escape Aura"] = {
445427,
},
["Test Enchant - MM"] = {
445445,
},
["Chitin Burrower"] = {
445450,
},
["[DNT] Berrund Summon Maintain"] = {
445469,
},
["Suspension Web"] = {
445470,
445865,
459512,
464917,
},
["[DNT] Summon: Berrund"] = {
445471,
},
["Throw Rubble [DNT]"] = {
445473,
},
["[DNT] Stop Berrund"] = {
445476,
},
["Pep-In-Your-Step"] = {
462148,
},
["Rockslide Shake"] = {
462176,
},
["[DNT] Start Berrund"] = {
445485,
},
["Arachnoid Hatchling"] = {
445486,
},
["Nerubian Threadling"] = {
445487,
},
["[DNT] Crawling Brawl Protection"] = {
445500,
},
["[DNT] Maintain Summon - Lisky"] = {
445502,
},
["Maintain Summon - Lisky [DNT]"] = {
445503,
},
["Dragonblight - Frogs Scenario Aura"] = {
445512,
},
["[DNT] Despawn Summons"] = {
445515,
},
["Generic Cart Explode Despawn [DNT]"] = {
445521,
445562,
445568,
},
["[DNT] Finale Client Scene - Alleria Ability Kill Credit"] = {
445526,
},
["[DNT] Quest Accept Bundle"] = {
445529,
},
["Ping Zirix [DNT]"] = {
445533,
},
["Swarm Visuals [DNT]"] = {
445536,
},
["Challenging"] = {
445538,
1245827,
},
["Cancel All Highlights"] = {
445546,
},
["Shake [DNT]"] = {
445547,
},
["Tuning wand"] = {
445550,
},
["Delayed Shake [DNT]"] = {
445564,
},
["Unseeming Blight"] = {
445570,
},
["Omega Hammer"] = {
445576,
},
["Frenzied Swarm"] = {
445577,
},
["Slayer's Strike"] = {
445579,
},
["[DNT] Void Arrow Patch"] = {
445580,
},
["Trash Disposal"] = {
445586,
445590,
445596,
445604,
445612,
446290,
446302,
446323,
},
["[DNT] Carrying Keg"] = {
445587,
},
["[DNT] Play Scene ZKR"] = {
445588,
},
["Aberrant Spellforge"] = {
452030,
452037,
452057,
452059,
452060,
452061,
452062,
452063,
452064,
452065,
452066,
452067,
452068,
452069,
452070,
452071,
452072,
452073,
},
["[DNT] Webbed"] = {
445599,
},
["Light Maintain Aura - Nisa Cindersteel"] = {
445600,
1223719,
},
["Break Out!"] = {
445601,
445602,
453357,
453358,
462633,
},
["Update Cloak Appearance"] = {
445605,
445607,
445608,
445609,
445610,
445611,
445613,
445614,
445615,
445617,
445618,
445620,
445634,
445635,
445636,
445637,
445638,
445639,
445640,
445641,
445642,
445643,
445644,
445645,
445646,
445647,
445648,
445649,
445650,
445651,
445652,
445653,
445654,
445655,
445656,
445657,
445658,
445659,
445660,
445661,
445662,
445663,
445664,
445665,
445666,
445667,
445668,
445670,
445671,
445672,
445673,
445674,
445675,
445676,
445677,
445678,
},
["[DNT] Clear Auras"] = {
445616,
1330881,
},
["Titanic Precision"] = {
445625,
},
["[DNT] Despawn Nebb Guardian"] = {
445626,
},
["[DNT] Cleanup Auras"] = {
445627,
},
["Healer Modifiers"] = {
445633,
1266070,
},
["[DNT] Alpha Complete"] = {
445679,
},
["Oblivion Wave - (Reuse)"] = {
445680,
445681,
445682,
},
["Sparring Aura: AttackUnarmed/CombatWound [DNT]"] = {
445692,
},
["[DNT] Throwing Junk Aura"] = {
445694,
},
["Summon Effect [DNT]"] = {
445697,
},
["<DNT> Area Trigger"] = {
445709,
445712,
445713,
},
["Loosening"] = {
445711,
},
["Radiant Echo"] = {
445722,
450146,
450147,
450372,
450377,
450382,
450386,
450388,
450390,
450392,
},
["Radiant Chord 5x Keys"] = {
445726,
},
["Radiant Chord Challenge"] = {
445727,
},
["[DNT] Spider Guardian Summon"] = {
445733,
},
["[DNT] Spider Guardian Summon Maintain"] = {
445734,
},
["Stalker Aura"] = {
445767,
},
["Bubble Surge"] = {
445771,
},
["Thrashing Frenzy"] = {
445774,
},
["A Risky Kiss"] = {
445784,
},
["[DNT] Hallowfall - Hidden Sound Aura"] = {
445786,
},
["[DNT] Caught by Candlefly"] = {
445787,
},
["[DNT] Scenario Reset Auras"] = {
445789,
},
["Despawn Trapper [DNT]"] = {
445792,
},
["Shattered Essence"] = {
462700,
},
["Arathi Chicken"] = {
445803,
},
["Fanged Leap"] = {
445804,
445808,
445810,
445829,
451792,
451793,
},
["Slimed Strikes"] = {
445806,
},
["Summon Worldcarver Strongfist"] = {
445814,
},
["Greenlands Chicken"] = {
445815,
},
["Dust Cloud Impact (Giant)"] = {
445825,
},
["Dragonblight - Point Emote Cast"] = {
445827,
},
["[DNT] Send Event + Despawn"] = {
445831,
469287,
},
["Alchemical Accumulation"] = {
445833,
445844,
},
["Drowned Illusion"] = {
445834,
445840,
445854,
},
["Alchemical Consequence"] = {
445835,
},
["Summon Worldcarver Strongback"] = {
445842,
},
["Summon Worldcarver Sage"] = {
445843,
},
["[DNT] Start Convo 1"] = {
445845,
},
["[DNT] Start Convo 2 Faerin"] = {
445847,
},
["[DNT] Start Convo 3 Alleria"] = {
445848,
},
["[DNT] Start Convo 4 End"] = {
445849,
},
["Drowned Illusions"] = {
445851,
445860,
},
["Leave The Reckoning"] = {
445855,
},
["Summon Spider [DNT]"] = {
445856,
},
["Swarm-Maven's Symphony"] = {
445858,
},
["[DNT]Stomp Barrage"] = {
445863,
},
["Dark Harmony"] = {
445866,
},
["[DNT]Beam"] = {
445869,
},
["Dark Price"] = {
445878,
},
["Janky's Smoke Pump"] = {
445884,
445893,
450865,
},
["Summon Worldcarver Captain"] = {
445887,
},
["Spine Volley"] = {
445904,
445917,
},
["Summon Commander Artrude"] = {
445899,
},
["<DNT> Fog Test"] = {
445900,
},
["Knife Drop"] = {
445906,
},
["Void Ambush"] = {
445932,
445933,
446041,
446043,
1234018,
},
["Kill Streak"] = {
445943,
462139,
},
["Draconic Instincts"] = {
445958,
445959,
},
["Hasten Gestation"] = {
445962,
445963,
446641,
},
["Mite Infestation"] = {
445973,
446111,
},
["Smoke Pump"] = {
445977,
445978,
445979,
450624,
450673,
454602,
},
["Fading Torch"] = {
445982,
},
["Conversation Aura - Sitting: Talk Only [DNT]"] = {
445986,
},
["Forgotten Shadecaster"] = {
445989,
445997,
446014,
},
["[DNT] Scrit Returns to Camp"] = {
446007,
},
["[DNT] Phase Transition Effect"] = {
446010,
1224844,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone - Inverse Crusher"] = {
446011,
},
["Cinderhoney Disturbance"] = {
446020,
446028,
},
["[DNT] Q06 Accept Conversation"] = {
446025,
},
["Aubergine Scootlefish"] = {
446030,
},
["Hold Stormhammer"] = {
446063,
},
["Goblin Mini Fridge"] = {
450189,
},
["Verdant Scootlefish"] = {
446050,
},
["Lava Expulsion"] = {
446051,
447257,
},
["Delver's Dirigible"] = {
455563,
},
["Caustic Oozeling"] = {
446055,
},
["Shadowy Oozeling"] = {
446057,
},
["Voidling Ooze"] = {
446058,
},
["[DNT] Attack Me Aura"] = {
446061,
446062,
446116,
446118,
},
["Tunneling"] = {
446077,
},
["[DNT] Skitterling Sitting & Eating Leech"] = {
446082,
},
["[DNT] Play Scene and timer"] = {
446083,
472978,
},
["Brutal Finish"] = {
446085,
446918,
},
["[DNT] Awaken Golem"] = {
446110,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Trigger Stay a While (RPS)"] = {
446112,
},
["<DNT> Citizen of Dalaran"] = {
446114,
},
["Vile Bloodtick"] = {
446115,
},
["[DNT]Cancel Husband Nerubian Summon - DEMON CREATOR"] = {
446149,
},
["[DNT] Wenren Helped 2 Kill Credit"] = {
446152,
},
["Razortooth Shred"] = {
446154,
},
["(DNT) Nerubian Taxi to Dornogal"] = {
446161,
},
["[DNT]Cast Klaskin Summons Aura and Helping Klaskin"] = {
446175,
},
["Tier 7"] = {
446178,
448929,
1260960,
1260961,
},
["Tier 8"] = {
446180,
448930,
1260963,
1260965,
},
["Tier 9"] = {
446181,
448931,
1260967,
1260968,
},
["Tier 10"] = {
446182,
448932,
1260970,
1260971,
},
["The Shredded Strands"] = {
446184,
},
["[DNT] Threat Ping"] = {
446206,
1260601,
},
["Anomaly Detection"] = {
446208,
},
["[DNT] Kill Credit: Readying Interact"] = {
446216,
},
["[DNT] Bubbles"] = {
446218,
},
["Long road, weary eyes"] = {
446223,
},
["(DNT) Teleport to Dornogal"] = {
446225,
},
["(DNT) Nerubian Taxi to Dornogal (MA)"] = {
446227,
},
["Repelling Blast"] = {
446254,
},
["Carrion Distraction"] = {
446235,
},
["[DNT] Test Deadmines"] = {
446241,
},
["Conserve Power"] = {
446245,
},
["Mossy Snail"] = {
446247,
446248,
},
["Consuming Mass"] = {
446249,
446251,
446329,
},
["Mossy Sea Snail"] = {
446250,
},
["Congeal"] = {
446255,
},
["Beledar's Influence"] = {
446257,
452529,
},
["First Aid, Healing [DNT]"] = {
446259,
1315661,
},
["Arachnophobia Face Hider [DNT]"] = {
446262,
},
["[DNT] Berrund Stopped"] = {
446276,
},
["[DNT] Throw Glow Dust"] = {
446279,
},
["Tier 11"] = {
446280,
448933,
472931,
1226371,
1260973,
1260975,
1313197,
},
["Galan's Edict"] = {
446283,
},
["10FX - Weapon Enchant - Sha - All Weapons"] = {
446284,
},
["Earthen Servobot"] = {
446291,
},
["Deepsea Polyps"] = {
446306,
446307,
446309,
},
["[DNT] Player Control - Aura - Disable Auto Attack"] = {
446318,
},
["[DNT] Player Control - Aura - Set Stats"] = {
446320,
},
["Turn In Convo [DNT]"] = {
446330,
},
["[DNT] Flyer Carrying Box"] = {
446331,
},
["Scrit Follower Summon 2 [DNT]"] = {
446333,
},
["Stone of The Unbound"] = {
446337,
},
["North Watcher"] = {
446340,
},
["[DNT] Light Nova Cosmetic"] = {
446341,
},
["South Watcher"] = {
446343,
},
["Deep Clarity"] = {
446345,
},
["Satchel of Carved Harbinger Crests"] = {
446407,
},
["A Skull on a Sign"] = {
446350,
},
["Collapsed Tunnel"] = {
446353,
},
["Sacrificial Pyre"] = {
446359,
446368,
446379,
1225788,
1225816,
},
["[DNT] Camp Area Aura"] = {
446370,
},
["Submerged Sign"] = {
446371,
},
["Wax-Drenched Sign"] = {
446377,
},
["Worn-Down Sign"] = {
446380,
},
["[DNT] Toxic Fumes Proximity Warning"] = {
446381,
},
["[DNT] Kill cred for profession talk"] = {
446399,
},
["Firewall Protocol"] = {
446401,
},
["<DNT> Dust"] = {
446411,
1295181,
},
["Dummy Area Aura"] = {
446412,
},
["Candlefly Luminescence"] = {
446413,
},
["<DNT> Impact"] = {
446414,
1295183,
},
["Sucrose Secretion"] = {
446418,
446453,
},
["Destructible Explode (DNT)"] = {
446417,
},
["[DNT] Attack Ping"] = {
446421,
446443,
460784,
},
["Slobbering Grasp"] = {
446422,
446425,
446760,
446765,
},
["Last Flight of The Soundness"] = {
446423,
},
["Infesting Latcher Spawn"] = {
446426,
446432,
446433,
},
["[DNT] Lisky Whistle 01 - Button"] = {
446428,
446600,
},
["Worn-Down Journal"] = {
446429,
},
["Recall Lisky"] = {
446431,
},
["<DNT> Abandon"] = {
446437,
446441,
446442,
},
["A Weathered Tome"] = {
446439,
},
["Provoking Jeer"] = {
446447,
},
["Tossed Out"] = {
446449,
},
["[DNT] Cancel Button"] = {
446455,
446602,
},
["A Tattered Letter"] = {
446457,
},
["Swing Wide"] = {
446462,
},
["Waddles"] = {
1251806,
},
["Rupturing Ooze"] = {
446469,
446476,
446479,
446480,
},
["A Scout's Journal"] = {
446471,
},
["Ooze Reinforcements"] = {
446474,
446484,
446485,
446488,
},
["Expert Whirl"] = {
446478,
},
["Royal Protection"] = {
446481,
446482,
448565,
},
["Ebon Ploughworm"] = {
446490,
},
["Kaheti Bull Worm"] = {
446491,
},
["Common Ploughworm"] = {
446492,
},
["Sporbit"] = {
446496,
446497,
446499,
446502,
},
["Hemospore"] = {
446500,
},
["Flawless Bug Disguise Instant [DNT]"] = {
446505,
},
["Mad Nerubian"] = {
446507,
},
["Winged Arachnoid"] = {
446510,
},
["Stampeding Bellow"] = {
446519,
},
["[DNT] Conduit Clues Kill Credit 01"] = {
446520,
},
["[DNT] Conduit Clues Kill Credit 02"] = {
446521,
},
["[DNT] Conduit Clues Kill Credit 03"] = {
446522,
},
["[DNT] Conduit Clues Kill Credit 04"] = {
446523,
},
["[DNT] Conduit Clues Kill Credit 05"] = {
446524,
},
["[DNT] Conduit Clues Kill Credit 06"] = {
446526,
},
["[DNT] Conduit Clues Kill Credit 07"] = {
446527,
},
["[DNT] Conduit Clues Kill Credit 08"] = {
446529,
},
["[DNT] Conduit Clues Kill Credit 09"] = {
446530,
},
["Moldy Padding"] = {
446532,
},
["Azjol-Nerub Survivor"] = {
446539,
},
["Portal Effect: Dornogal"] = {
446542,
1286852,
},
["[DNT] Player Control - Cast - Cancel All Helpful and Passive Auras"] = {
446544,
},
["Haimaz's Keg"] = {
446547,
},
["Webbing"] = {
446550,
448567,
453477,
457781,
},
["[DNT] Player Control - Aura - Disable and Clear Rest XP"] = {
446551,
},
["Teleport to Dornogal"] = {
446554,
446557,
1213558,
1218710,
1295614,
},
["[DNT] Player Control - Aura - Mod Speed"] = {
446561,
},
["[DNT] Player Control - Aura - Mod Health Regen"] = {
446568,
},
["[DNT] Player Control - Cast - Cancel All Non Control Auras"] = {
446569,
},
["Tossing Torches"] = {
446571,
},
["[DNT] Vomit"] = {
446574,
},
["Fallowspark Glowfly"] = {
446583,
},
["Azure Flickerfly"] = {
446584,
},
["First Sabotage [DNT]"] = {
446588,
},
["Second Sabotage [DNT]"] = {
446589,
},
["[DNT] Ride Bunny"] = {
446599,
},
["Call Lisky"] = {
446608,
},
["Shadecaster: Nefferess"] = {
446614,
446647,
},
["[DNT] Character Control - Aura - Post Spell Recovery Stun"] = {
446616,
},
["[DNT] Character Control - Cast - Post Spell Recovery Stun - Cover"] = {
446617,
},
["[DNT] Aura Cleanup"] = {
446619,
},
["Worldbreaker Rampage [DNT]"] = {
446634,
},
["Prismatic Codex"] = {
446635,
446651,
449800,
454537,
462478,
1215222,
},
["Mass Teleportation"] = {
446636,
},
["Shadecaster: Anub'arak"] = {
446638,
},
["[DNT] Player Control - Aura - Jump Override"] = {
446642,
},
["[DNT] Player Control - Cast - Jump Override - Lock Jump"] = {
446643,
},
["[DNT] Player Control - Cast - Cancel All Control Auras"] = {
446644,
},
["Double Impact"] = {
446646,
446664,
},
["Torch Toss (land) 2.0"] = {
446652,
},
["Braziers Hit! 2.0"] = {
446654,
},
["<DNT> Invisible"] = {
446656,
467060,
},
["DUMMY - You're in Void! [DNT]"] = {
446659,
},
["Burn to Ash"] = {
446663,
},
["<DNT> Summon Bomb"] = {
446680,
446781,
446808,
1232753,
},
["Darkness Outburst"] = {
446684,
446692,
455902,
},
["Frenzy Pheromones"] = {
446693,
459256,
},
["[DNT] Clear Clues"] = {
446735,
},
["[DNT] Pilgrim Clue 01"] = {
446736,
},
["[DNT] Pilgrim Clue 02"] = {
446737,
},
["[DNT] Pilgrim Clue 03"] = {
446738,
},
["[DNT] Pilgrim Clue 03 Credit"] = {
446739,
},
["[DNT] Pilgrim Clue 02 Credit"] = {
446740,
},
["[DNT] Pilgrim Clue 01 Credit"] = {
446741,
},
["Magmashell Crawler"] = {
446744,
},
["Speedy Mushroom"] = {
446747,
},
["[DNT] Chest Opening"] = {
446748,
},
["Shimmering Crystal Summon (DNT)"] = {
446751,
1214429,
},
["On Death Proc (DNT)"] = {
446752,
465884,
465885,
465909,
},
["Knockdown and Quake [DNT]"] = {
446756,
},
["[DNT] Chest Closing"] = {
446757,
},
["Puntable Toy Summon CD [DNT]"] = {
446766,
},
["Subterranean Dartswog"] = {
446767,
},
["Carrying Bench [DNT]"] = {
446770,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - Cover"] = {
446774,
},
["Zee-Zee Name Override"] = {
446775,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - OnHit"] = {
446777,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Spawn AreaTrigger"] = {
446778,
},
["Oppressive Orator's Larynx"] = {
446822,
},
["Fragrant Stonelamb"] = {
446796,
},
["Sandstone Mosswool"] = {
446797,
},
["Cobalt Mosswool"] = {
446799,
},
["Shale Mosswool"] = {
446800,
},
["Gear-A-Rang Serration"] = {
446811,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 01 (RPS)"] = {
446812,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 02 (RPS)"] = {
446813,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 03 (RPS)"] = {
446814,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 04 (RPS)"] = {
446815,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 05 (RPS)"] = {
446816,
},
["[DNT] Hold Lantern"] = {
446818,
},
["[DNT] Brennok Summon"] = {
446825,
},
["[DNT] Maintain Brennok Summon"] = {
446826,
},
["Inky Blackness [DNT]"] = {
446827,
},
["Coreway Speed-Up FX"] = {
446828,
},
["[DNT] Cancel Inky Black"] = {
446829,
},
["(DNT) Jaina and Thrall arrive in Dornogal"] = {
446830,
},
["Infectious Bile"] = {
446831,
446844,
446845,
},
["Amorphous Relic"] = {
446835,
456620,
459051,
459052,
459055,
459056,
459060,
459061,
472195,
},
["[DNT] Stranded Pilgrim Aura"] = {
446840,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Buddy (RPS)"] = {
446854,
},
["[DNT] Ping Rescuer"] = {
446856,
},
["Summon Stormrook"] = {
446857,
460615,
462790,
},
["Whirling Sweep"] = {
446862,
446863,
446872,
},
["Moth Perch"] = {
446864,
},
["Unbound Spoils Open"] = {
446869,
},
["Detection (DNT)"] = {
446871,
},
["GENERIC - Cosmetic Use Standing Loop"] = {
446873,
},
["<DNT> Tracking"] = {
446874,
1299479,
},
["Alyza Ping - Go Home (DNT)"] = {
446876,
},
["Ki'katal the Harvester"] = {
446878,
},
["Immitate"] = {
446885,
},
["Elemental Pearl"] = {
446892,
},
["Carrying [DNT]"] = {
446895,
},
["Fungarian Chest (DNT)"] = {
446900,
},
["[DNT] Stranded Pilgrim Fade"] = {
446903,
},
["[DNT] Stranded Pilgrim Trigger Fade"] = {
446904,
},
["Alyza Can go on adventures (DNT)"] = {
446905,
},
["Alyza Ping - Quest Complete (DNT)"] = {
446907,
},
["[DNT] Council of Dornogal Renown Unlock"] = {
446910,
},
["Shoulder Marsuul"] = {
446911,
},
["Give Elemental Pearl"] = {
446914,
},
["Start Conversation: Noblegarden - Spring Collector - Talking Heads [DNT]"] = {
446922,
447217,
},
["Duskweave Bolt"] = {
446927,
},
["Dawnweave Bolt"] = {
446928,
},
["Weavercloth Bolt"] = {
446929,
},
["Grips of the Woven Dawn"] = {
446930,
},
["Treads of the Woven Dawn"] = {
446931,
},
["Gloves of the Woven Dusk"] = {
446932,
},
["Slippers of the Woven Dusk"] = {
446933,
},
["Warm Sunrise Bracers"] = {
446934,
},
["Cool Sunset Bracers"] = {
446935,
},
["Consecrated Slippers"] = {
446937,
},
["Consecrated Cuffs"] = {
446938,
},
["Consecrated Cord"] = {
446939,
},
["Consecrated Cloak"] = {
446940,
},
["Consecrated Hood"] = {
446941,
},
["Consecrated Robe"] = {
446942,
},
["Consecrated Leggings"] = {
446943,
},
["Consecrated Mantle"] = {
446944,
},
["Consecrated Gloves"] = {
446945,
},
["Pioneer's Cloth Slippers"] = {
446955,
},
["Pioneer's Cloth Cuffs"] = {
446956,
},
["Pioneer's Perfected Cord"] = {
446957,
},
["Pioneer's Perfected Cloak"] = {
446958,
},
["Pioneer's Perfected Hood"] = {
446959,
},
["Pioneer's Cloth Robe"] = {
446960,
},
["Pioneer's Perfected Leggings"] = {
446961,
},
["Pioneer's Perfected Mantle"] = {
446962,
},
["Pioneer's Perfected Gloves"] = {
446963,
},
["Weavercloth Gardening Hat"] = {
446964,
},
["Weavercloth Fishing Cap"] = {
446965,
},
["Weavercloth Enchanter's Hat"] = {
446966,
},
["Weavercloth Tailor's Coat"] = {
446967,
},
["Weavercloth Alchemist's Robe"] = {
446968,
},
["Weavercloth Chef's Hat"] = {
446969,
},
["Artisan Tailor's Coat"] = {
446975,
},
["Weavercloth Bag"] = {
446976,
},
["Dawnweave Reagent Bag"] = {
446977,
},
["Weavercloth Reagent Bag"] = {
446978,
},
["Duskweave Bag"] = {
446979,
},
["Darkmoon Duffle"] = {
464590,
},
["Dawnthread Lining"] = {
457666,
457667,
457669,
},
["Duskthread Lining"] = {
457674,
457675,
457681,
},
["Preserving Embroidery Thread"] = {
446995,
},
["Bright Polishing Cloth"] = {
446996,
},
["Weavercloth Embroidery Thread"] = {
446997,
},
["Gritty Polishing Cloth"] = {
446998,
},
["Weavercloth Spellthread"] = {
446999,
},
["Sunset Spellthread"] = {
447000,
},
["Daybreak Spellthread"] = {
447001,
457615,
457616,
457617,
},
["Weavercloth Bandage"] = {
447002,
},
["[DNT] Ausgazur Holding Gems"] = {
447004,
},
["Reins [DNT]"] = {
447006,
},
["Meek Bloodlasher"] = {
447008,
},
["Ghostcap Menace"] = {
447010,
},
["Junk [DNT]"] = {
447013,
},
["[DNT] Advance Waiting Miner"] = {
447017,
},
["Cracked Mandible"] = {
447018,
},
["Snapped Angler"] = {
447020,
},
["[DNT] Miner Wait"] = {
447021,
},
["[DNT] Stop Waiting Miner"] = {
447022,
},
["Kobyss Chest (DNT)"] = {
447026,
},
["Pillar of Might"] = {
447034,
447035,
447044,
447050,
447053,
447058,
447194,
},
["Force Summoner to Ride Stormrook"] = {
447038,
453075,
462800,
},
["[DNT] Thunder Elemental Alpha"] = {
447039,
},
["[DNT]Lit up Candle"] = {
447048,
},
["Secret Ingredient"] = {
447046,
447056,
447060,
447135,
447136,
447167,
447182,
447183,
},
["<DNT> Test"] = {
453293,
453295,
453297,
454580,
1245111,
},
["Massive Candle"] = {
447055,
},
["Bloodshatter Toxin"] = {
447071,
},
["Commence Duel"] = {
447063,
447065,
464146,
464147,
},
["(DNT) Horde Embassy Movers"] = {
447064,
},
["Mead-mad!"] = {
447072,
458830,
},
["Equip Earthen Armor"] = {
447073,
447080,
447084,
447089,
447090,
447116,
447117,
447121,
447122,
447123,
447124,
447125,
447126,
},
["Shattered Rocks"] = {
447074,
447078,
},
["Start Conversation if Both Quests Accepted [DNT]"] = {
447079,
},
["Boskroot Cap"] = {
447086,
},
["KCtP: Burial Stones Placed [DNT]"] = {
447087,
},
["Ravenous Scarab"] = {
447093,
},
["Spy Camera"] = {
447094,
449642,
449643,
},
["Abandon Vehicle [DNT]"] = {
447096,
447209,
448074,
1255173,
},
["KCtP: Barrowstone 1 Collected [DNT]"] = {
447098,
},
["KCtP: Barrowstone 2 Collected [DNT]"] = {
447100,
},
["KCtP: Barrowstone 3 Collected [DNT]"] = {
447101,
},
["KCtP: Barrowstone 4 Collected [DNT]"] = {
447102,
},
["Synergic Step (Stacks)"] = {
447114,
},
["Synergic Step (Scale Aura)"] = {
447115,
},
["Synergic Step (Scale)"] = {
447118,
},
["Thriving Vegetation"] = {
447131,
},
["War Pheromones"] = {
447137,
},
["Pulverizing Pounce"] = {
447139,
447141,
},
["Brightshade Potion of Many Limbed Strength"] = {
447168,
},
["Death Cloak"] = {
1250402,
1250403,
},
["[DNT] Recitation Active"] = {
447179,
},
["Suffocating Strands"] = {
447180,
},
["<DNT> Citizen"] = {
447186,
447191,
447196,
447197,
447199,
},
["[DNT] Cancel Recitation Auras - Demon"] = {
447192,
},
["[DNT] Cancel Recitation Auras"] = {
447193,
},
["[DNT] Test Stratholme Live-Side (Main Gate)"] = {
447198,
},
["Cosmetic Aura: Crab on Head [DNT]"] = {
447200,
},
["<DNT> Ping"] = {
447201,
1229366,
1237580,
1270922,
},
["Pheromone Aura - Visuals [DNT]"] = {
447212,
},
["Boss Summon Ceremony"] = {
447218,
},
["In the Clear [DNT]"] = {
447219,
},
["Boss Summon Ceramony"] = {
447220,
},
["Keep Listening"] = {
447221,
},
["Start Conversation: Noblegarden - Spring Gatherer - Talking Heads [DNT]"] = {
447222,
},
["[DNT] Recitation Override"] = {
447225,
},
["LOS"] = {
447227,
},
["See Treasures (DNT)"] = {
447229,
},
["Skarden Spawn RP"] = {
447230,
451728,
},
["[DNT] Pause Recitation"] = {
447234,
},
["Lost Mosswool"] = {
447235,
447410,
447428,
448292,
},
["Hold Torch [DNT]"] = {
447248,
1304436,
},
["Disolve In"] = {
447249,
},
["[DNT] Summon Orweyna Q07b"] = {
447251,
447253,
},
["RP Chat Bubble [DNT]"] = {
447276,
470112,
470120,
470123,
},
["[DNT] Barrel Hat"] = {
447277,
},
["Creature Chest (DNT)"] = {
447305,
},
["Kobold Chest (DNT)"] = {
447306,
},
["Nerubian Chest (DNT)"] = {
447307,
},
["Arathor Chest (DNT)"] = {
447308,
},
["Scour Through Scrap"] = {
447310,
},
["Pilfer Through Parts"] = {
447311,
},
["Invent"] = {
447312,
},
["Disassemble Invention"] = {
447313,
},
["Studious Brilliance Expeditor"] = {
447314,
},
["Overclocked Idea Generator"] = {
447315,
},
["Supercharged Thought Enhancer"] = {
447316,
},
["Dangerous Distraction Inhibitor"] = {
447317,
},
["Blasting Bracers"] = {
447318,
},
["Venting Vambraces"] = {
447319,
},
["Whirring Wristwraps"] = {
447320,
},
["Clanking Cuffs"] = {
447321,
},
["Spring-Loaded Bismuth Fabric Cutters"] = {
447322,
},
["Spring-Loaded Aqirite Fabric Cutters"] = {
447323,
},
["Bismuth Brainwave Projector"] = {
447324,
},
["Aqirite Brainwave Projector"] = {
447325,
},
["Bismuth Fisherfriend"] = {
447326,
},
["Aqirite Fisherfriend"] = {
447327,
},
["Lapidary's Bismuth Clamps"] = {
447328,
},
["Lapidary's Aqirite Clamps"] = {
447329,
},
["Bismuth Miner's Headgear"] = {
447330,
},
["Aqirite Miner's Headgear"] = {
447331,
},
["Bismuth-Fueled Samophlange"] = {
447332,
},
["Aqirite Fueled Samophlange"] = {
447333,
},
["Miner's Bismuth Hoard"] = {
447334,
},
["Miner's Aqirite Hoard"] = {
447335,
},
["Handful of Bismuth Bolts"] = {
447336,
},
["Whimsical Wiring"] = {
447337,
},
["Gyrating Gear"] = {
447338,
},
["Safety Switch"] = {
447339,
},
["Chaos Circuit"] = {
447340,
},
["Entropy Enhancer"] = {
447341,
},
["Potion Bomb of Speed"] = {
447342,
453051,
},
["Potion Bomb of Recovery"] = {
447343,
453166,
},
["Potion Bomb of Power"] = {
447344,
453245,
},
["Tinker: Earthen Delivery Drill"] = {
447350,
},
["Tinker: Heartseeking Health Injector"] = {
447351,
},
["P.0.W. x2"] = {
447352,
},
["Serrated Cogwheel"] = {
447353,
},
["Overclocked Cogwheel"] = {
447354,
},
["Impeccable Cogwheel"] = {
447355,
},
["Adjustable Cogwheel"] = {
447356,
},
["Recalibrated Safety Switch"] = {
447357,
},
["Blame Redirection Device"] = {
447358,
454454,
},
["Complicated Fuse Box"] = {
447360,
},
["Pouch of Pocket Grenades"] = {
447361,
453508,
},
["Concealed Chaos Module"] = {
447362,
},
["Energy Redistribution Beacon"] = {
447363,
455157,
},
["Irresistible Red Button"] = {
447364,
453959,
453964,
},
["Pausing Pylon"] = {
447365,
453003,
},
["Algari Repair Bot 11O"] = {
447367,
},
["Portable Profession Possibility Projector"] = {
447368,
},
["Defective Escape Pod"] = {
447370,
},
["Filmless Camera"] = {
447371,
},
["Wormhole Generator: Khaz Algar"] = {
447372,
},
["Crowd Pummeler 2-30"] = {
447373,
},
["Box o' Booms"] = {
447374,
},
["Acolyte's Goggles"] = {
447375,
},
["Spelunker's Goggles"] = {
447376,
},
["Tracker's Goggles"] = {
447377,
},
["Dredger's Goggles"] = {
447378,
},
["4UT0-41M3R"] = {
447379,
},
["Fatal Nightmare"] = {
447380,
447381,
447382,
447383,
462434,
462435,
},
["[DNT] Resting Miner Kill Credit"] = {
447384,
},
["Summon Goblin (DNT)"] = {
447387,
},
["Goblin Vignette Chest (DNT)"] = {
447388,
},
["Lucky 7 Dice"] = {
447389,
},
["[DNT] Cosmetic - Excavate Mind"] = {
447394,
},
["(DNT) Kill Credit: Alliance  Banner Placed"] = {
447398,
},
["Infesting Maw"] = {
447404,
},
["[DNT] Test Dire Maul East"] = {
447407,
},
["Wrest"] = {
452096,
452100,
459957,
},
["[DNT] Cosmetic - Grimweave Cage"] = {
447414,
},
["Slime Adherence"] = {
447417,
},
["Diagnostics Scan"] = {
447418,
},
["Scan Visual Test"] = {
447420,
},
["Summon Waterpool - Personal Boss"] = {
447421,
},
["Summon Waterpool Melee"] = {
447422,
},
["Summon Waterpool - Ranged"] = {
447423,
},
["Summon Waterpool - Caster"] = {
447424,
},
["[DNT] Remove Item - Broken Venom Flask"] = {
447437,
},
["[DNT] Remove Item - Pheromones"] = {
447438,
},
["(DNT) Kill Credit: Alliance  Decorations Placed"] = {
447442,
},
["Entropic Rift"] = {
447444,
450193,
459314,
},
["[DNT] Cosmetic - Nerubian - Channel Webbing Effect - ChannelDirected from Flyer"] = {
447453,
},
["Broodmother's Screech"] = {
447458,
},
["[DNT]Strength Potion Override"] = {
447470,
},
["Cognitive Scan"] = {
447473,
},
["Containment Program"] = {
447474,
},
["(DNT) Alliance Embassy Movers"] = {
447476,
},
["Attuned to the Deeps"] = {
447489,
},
["[DNT] Containment Knockback - Cancel Vehicles"] = {
447481,
},
["[DNT] Play Scene 01"] = {
447484,
},
["[DNT] Cancel Play Scene 01"] = {
447488,
448523,
472979,
1217018,
},
["<DNT> Fade to Black"] = {
447494,
1300210,
1300331,
},
["Awakening Scan"] = {
447497,
},
["Dangerous Skies"] = {
447498,
456486,
},
["Cobalt Ramolith"] = {
447499,
},
["Necrotic Burn"] = {
447500,
1277777,
},
["Granite Ramolith"] = {
447501,
},
["Alabaster Stonecharger"] = {
447502,
},
["Bedrock Stonecharger"] = {
447503,
},
["Carrying Sextant"] = {
447512,
},
["Wrecked"] = {
447513,
},
["Dummy Area Aura 2"] = {
447514,
},
["[DNT] Summon: Haimaz"] = {
447515,
},
["[DNT] Maintain Summon: Haimaz"] = {
447516,
},
["Summon Coastal - Melee"] = {
447517,
},
["[DNT] Grimlurk Slain Ping"] = {
447520,
},
["Discordant Song"] = {
447521,
},
["Summon Coastal - Ranged"] = {
447522,
},
["Summon Coastal - Caster"] = {
447523,
},
["Summon Coastal - Personal Boss"] = {
447526,
},
["[DNT] Unseeming Shift - 5 Stacks"] = {
447541,
447543,
457268,
},
["[DNT] Destroy Extractor"] = {
447542,
},
["[DNT] Name Override: Haimaz"] = {
447552,
},
["Spotlight for Memory RP [DNT]"] = {
447575,
469015,
},
["Cancel RP and everything [DNT]"] = {
447576,
},
["Bulwark of the Black Ox"] = {
447593,
447595,
447597,
447598,
447599,
},
["Bulwark of the Black ox"] = {
447596,
},
["Kah, King of the Deeps"] = {
447867,
},
["Algari Treatise on Inscription"] = {
447868,
},
["Secret Sauce"] = {
447873,
},
["NYI NAME NEEDED"] = {
447877,
447879,
447880,
447881,
447882,
447883,
447884,
447885,
447886,
447887,
},
["Shadow-Infused Gumbo"] = {
447878,
},
["[DNT] Rescued Lisky Teleport in"] = {
447897,
},
["Umbral Amalgam"] = {
447903,
},
["[DNT] Recitation Complete - Demon"] = {
447905,
},
["Molten Mortar"] = {
447909,
449153,
453059,
},
["[DNT] Ping Miners"] = {
447919,
},
["[DNT] Queue String 01"] = {
447936,
},
["[DNT] Queue String 02"] = {
447939,
},
["[DNT] Queue String 03"] = {
447940,
},
["[DNT] Queue String 04"] = {
447941,
},
["[DNT] Queue String 05"] = {
447942,
},
["[DNT] Queue String 06"] = {
447943,
},
["[DNT] Queue String 07"] = {
447944,
},
["[DNT] Queue String 08"] = {
447945,
},
["[DNT] Queue String 09"] = {
447946,
},
["[DNT] Queue String 10"] = {
447948,
},
["Weak Lionfish"] = {
447951,
448022,
},
["Ride Along - Enabled"] = {
447959,
},
["Ride Along - Inactive"] = {
447960,
},
["Stance - Surekian Flourish"] = {
447962,
},
["[DNT] Queue Advance"] = {
447964,
},
["Gloom Touch"] = {
464055,
},
["Unifying Flames"] = {
447968,
},
["[DNT] Gems Vendor Spawn Spell - Init"] = {
447971,
},
["[DNT]Speed Potion Override"] = {
447973,
},
["Name Change [DNT]"] = {
447974,
1241354,
1241471,
1241472,
1241473,
1241474,
1241475,
1241476,
1241477,
1241478,
1241479,
1241480,
1241481,
1241482,
1241483,
1241484,
1241485,
1241486,
1241487,
1241488,
1241489,
1241490,
1241491,
1241492,
1241493,
1241494,
1241495,
1241496,
1241497,
1241498,
1241499,
1254356,
},
["Brightshade Potion of Skittering Speed"] = {
447975,
},
["Brightshade Potion of Chitinous Defense"] = {
447976,
},
["[DNT]Defense Potion Override"] = {
447977,
},
["Stance - Surekian Decimation"] = {
447978,
},
["Inner Song"] = {
447989,
},
["Anomaly Purge Protocol"] = {
447992,
},
["Sleeping Sleep - Flayer Alternate"] = {
447994,
},
["Cosmetic - Submerged (Emerge on Cancel)"] = {
448003,
},
["Ride Desk"] = {
448004,
},
["[DNT] Test Zul'Farrak"] = {
448007,
},
["Arrow Visual"] = {
448008,
458426,
458428,
},
["Alchemical Innards Sack"] = {
448009,
462572,
},
["Call Over"] = {
448010,
},
["[DNT] Conditional Send Event"] = {
448011,
},
["[DNT] Ping Miners - Demon"] = {
448019,
},
["Gloom Eruption"] = {
448848,
457146,
457338,
457400,
},
["Stance - Surekian Barrage"] = {
448036,
},
["tobedeleted (DNT)"] = {
448039,
},
["Bestow Light"] = {
448040,
448088,
},
["[DNT] \"Here's the Plan\" - Bag of Betelsnax kill credit + conversation"] = {
448043,
},
["Delayed Credit [DNT]"] = {
448044,
448045,
},
["No Autoattack"] = {
448051,
},
["Cosmetic Aura: On Fire, No Smoke [DNT]"] = {
448052,
},
["Hex of Abhorrence"] = {
448099,
448100,
},
["Ping Skiff - Obj Complete"] = {
448061,
},
["Clone Despawn [DNT]"] = {
448063,
},
["Honeyspit"] = {
448067,
},
["Weak Lionfish - Treasure Tracking"] = {
448073,
},
["[DNT] Haimaz Visible Aura"] = {
448079,
},
["Player Experience"] = {
448400,
1247234,
1260881,
},
["[DNT] Throw Hammer and Shield - 1"] = {
448108,
},
["[DNT] Throw Hammer and Shield - 2"] = {
448110,
},
["Silken Trap"] = {
448111,
448250,
},
["[DNT] Throw Axe - 1"] = {
448112,
},
["[DNT] Throw Axe - 2"] = {
448113,
},
["[DNT] Throw Spear - 1"] = {
448114,
458156,
},
["[DNT] Throw Spear - 2"] = {
448115,
},
["[DNT] Throw Crossbow- 1"] = {
448117,
},
["[DNT] Throw Crossbow - 2"] = {
448118,
},
["Siphon Black Blood"] = {
448125,
},
["Portal to Isle of Dorn"] = {
448128,
},
["Portal to Ringing Deeps"] = {
448129,
},
["Portal to Hallowfall"] = {
448130,
},
["Portal to Azj-Kahet"] = {
448131,
},
["Portal to Undermine"] = {
448132,
1222984,
},
["Wormhole Generator Teleport"] = {
448133,
},
["Oust"] = {
448147,
451408,
},
["Fade Ping"] = {
448153,
},
["Shockwave Tremors"] = {
448155,
},
["[DNT] Liadrin at End"] = {
448163,
},
["[DNT] Arathi's End - Q03 - Area - Summon Faerin Lothar"] = {
448164,
},
["[DNT] Shadow Dissolve In"] = {
448168,
},
["Floral Decoration"] = {
448169,
},
["Sturdy Webbing"] = {
448174,
},
["[DNT] Trollbane at End"] = {
448182,
},
["[DNT] Teleport to Boss Room"] = {
448183,
},
["[DNT] Teleport Out Of Boss Room"] = {
448187,
464308,
},
["[DNT] Front of the Line"] = {
448189,
},
["Kill Credit: Priest Potion"] = {
448191,
},
["Kill Credit: Teacher Potion"] = {
448192,
},
["Kill Credit: Worker Potion"] = {
448193,
},
["[DNT] Axe Aura"] = {
448201,
},
["[DNT] Spear Aura"] = {
448202,
},
["[DNT] Crossbow Aura"] = {
448203,
},
["[DNT] Hammer and Shield Aura"] = {
448204,
},
["Equip Earthen Weapons"] = {
448205,
459397,
},
["Obliterate Prototype"] = {
448206,
},
["Drill Activate Explosion [DNT]"] = {
448209,
},
["Shell Refuge"] = {
448212,
},
["Equip Earthen Bags"] = {
448221,
448222,
},
["Friendly Thak"] = {
448236,
},
["Call for Aid"] = {
448251,
463103,
463110,
},
["Spear Stalker Visual (Impact)"] = {
448252,
},
["[ASC] Airship Stuck Cutscene"] = {
448256,
},
["[DNT] Stop Earthen Trainee Duel"] = {
448258,
},
["[DNT] Arathi's End - Q03 - Area - Summon Monte Gazlowe"] = {
448264,
},
["Friendly Thak - Treasure Tracking"] = {
448266,
},
["[DNT] Arathi's End - Q03 - Faerin Lothar Guardian Aura"] = {
448267,
},
["[DNT] Arathi's End - Monte Gazlowe Guardian Aura"] = {
448268,
},
["Burrowing Charge"] = {
448269,
448270,
448271,
448274,
},
["In Need of Aid"] = {
448272,
},
["Ping Faerin"] = {
448273,
460266,
463144,
463424,
},
["Light Cooldown"] = {
448275,
},
["Inner Quietus"] = {
448278,
},
["Hang"] = {
448284,
},
["Explorer's Medical Journal"] = {
448286,
454578,
},
["Explorer's Ammunition Journal"] = {
448287,
454579,
},
["[DNT] Ready to Sabotage"] = {
448290,
},
["[DNT] Sabotage"] = {
448291,
448296,
448299,
},
["2 Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
448293,
},
["2 [DNT] Conversation Ping"] = {
448294,
},
["[DNT] Bombing Run Lockout Aura"] = {
448298,
},
["Lost Mosswool - Treasure Tracking"] = {
448301,
},
["[DNT] Sabotaged"] = {
448302,
},
["Water Elementall - Treasure Tracking"] = {
448304,
},
["Ping Mount [DNT]"] = {
448316,
},
["[DNT] Teleport In - .5 sec In/Out Fade Black"] = {
448317,
},
["[DNT] Teleport Out - .5 sec In/Out Fade Black"] = {
448318,
464305,
},
["Mushroom Cap - Treasure Tracking"] = {
448319,
},
["Airship Fast Mover"] = {
448322,
465200,
1230352,
},
["[DNT] Slagshell Aggro Ping"] = {
448330,
},
["Thwack!"] = {
448341,
473149,
1217638,
},
["Placing Betelsnax"] = {
448342,
},
["\"BOOM Treats!\" - Summon Bomb Beetle"] = {
448344,
},
["Channel: Dark Water Magic, Hands Precast, Self"] = {
448345,
},
["Burning Cart"] = {
448348,
448353,
448374,
448375,
448376,
448377,
448410,
448411,
448417,
448421,
},
["Start Ch1 [DNT]"] = {
448349,
},
["Guardians: Theleon (DNT)"] = {
448356,
},
["[DNT] Test Stratholme Dead-Side (Service Entrance)"] = {
448357,
},
["Bluesberry Blast"] = {
448360,
},
["Combo Tracker [DNT]"] = {
448361,
},
["Combo Tracker Cancel [DNT]"] = {
448363,
},
["Death Masks"] = {
448364,
},
["Mangoro Madness"] = {
448367,
},
["Orange O-pocalypse"] = {
448368,
},
["Oyster Outbreak"] = {
448369,
},
["Scary Monster"] = {
448371,
448453,
},
["High Speaker Brinthe - Promotion - Title Override"] = {
448373,
},
["Bound by Fate"] = {
448378,
448379,
448383,
448385,
462852,
462855,
},
["[DNT] Storm Circle Screen Effect"] = {
448386,
},
["Face Bunny"] = {
448387,
},
["Reputation"] = {
448388,
472995,
1249784,
1260591,
},
["Companion Experience"] = {
1260883,
1270604,
1279348,
1286055,
},
["[DNT] Player In Combat"] = {
448413,
},
["Vehicle Preview [DNT]"] = {
448419,
},
["Teleport to Starting Loc (2s Delay) [DNT]"] = {
448422,
1248295,
},
["[DNT] \"BOOM Treats!\" - Nerurbian Bomb Beetle - Visual - Bomb on Back"] = {
448425,
},
["Purchase Price"] = {
448426,
},
["Gigablast"] = {
448428,
},
["[DNT] 10FX Void Beam, Impact"] = {
448432,
},
["Surekian Grace"] = {
448433,
448436,
},
["[DNT] Leash Credit"] = {
448437,
},
["Translocate In"] = {
448439,
},
["Translocate Out"] = {
448440,
},
["Scary Roar"] = {
448449,
448452,
},
["[DNT] Scrit Combat Bark Ping"] = {
448454,
},
["[DNT] Player In Combat Periodic"] = {
448455,
},
["Sticky"] = {
448457,
468955,
},
["Taunting Flex"] = {
448463,
448470,
},
["Holo Beam"] = {
448466,
},
["Death Screech"] = {
448468,
448469,
},
["Kaiju Chomp"] = {
448474,
448477,
},
["ForceCast to Taplist (DNT)"] = {
448475,
448478,
452004,
452005,
},
["Scared Monster!"] = {
448479,
448481,
},
["Dark Carnage"] = {
448480,
448484,
450666,
},
["Cancel - Feign Death"] = {
448490,
},
["[DNT]Guard Captain Suleyman Energy"] = {
448493,
},
["[DNT]High Priest Aemya Energy"] = {
448495,
},
["[DNT]Generic - Clear Energy"] = {
448497,
},
["[DNT] Cosmetic"] = {
448498,
449916,
452174,
464150,
1219302,
1221284,
1223427,
1223442,
1257985,
1297692,
1307580,
},
["[DNT]Generic Full Energy (15 sec)"] = {
448499,
},
["[DNT]Generic Full Energy (20 sec)"] = {
448500,
},
["[DNT]Generic Full Energy (25 sec)"] = {
448501,
},
["[DNT]Generic Full Energy (30 sec)"] = {
448502,
},
["[DNT]Generic Power Bar Color - Red/Rage"] = {
448503,
},
["[DNT]Generic Power Bar Color - Yellow/Energy"] = {
448504,
},
["[DNT]Generic Power Bar Color - Blue/Mana"] = {
448507,
},
["Skip Credit [DNT]"] = {
448513,
},
["Book of Light's Inspiration"] = {
448521,
448527,
},
["Storm Elemental Spawn VFX [DNT]"] = {
448525,
},
["BOOM!"] = {
448608,
},
["DEPRECATED Switch Piece"] = {
448544,
},
["Arrow 1 [DNT]"] = {
448550,
},
["Arrow 2 [DNT]"] = {
448551,
},
["Arrow 3 [DNT]"] = {
448552,
},
["Arrow 4 [DNT]"] = {
448553,
},
["Arrow Marker 2 [DNT]"] = {
448556,
},
["Arrow Marker 1 [DNT]"] = {
448557,
},
["Arrow Marker 3 [DNT]"] = {
448558,
},
["Arrow Marker 4 [DNT]"] = {
448559,
},
["Lane Beam [DNT]"] = {
448563,
},
["Pulsating Slime"] = {
448568,
448628,
},
["[DNT] Kill Cred for Bros"] = {
448578,
469163,
},
["Void Rock"] = {
452379,
},
["Floor is Undersea"] = {
448587,
448605,
448611,
448801,
448804,
},
["Beckon Drones"] = {
448588,
448599,
},
["[DNT] Heal Proc Value Print"] = {
448589,
},
["[DNT] Advance Waiting Trainee"] = {
448590,
},
["[DNT] Trainee Wait"] = {
448592,
},
["[DNT] Stop Waiting Trainee"] = {
448593,
},
["Playing Light's Gambit"] = {
448597,
},
["[DNT] Trigger Phase Transition Cover"] = {
448598,
1224843,
},
["Spellfire Spheres"] = {
448601,
449849,
},
["Spellfire Sphere"] = {
448604,
452321,
452323,
452326,
452328,
452331,
},
["[DNT] Dynamite"] = {
448606,
},
["Inciting Whisper"] = {
448607,
},
["Void Taint"] = {
448609,
1214747,
},
["Reckless Delivery"] = {
448619,
448920,
448935,
448983,
448987,
449090,
453827,
},
["[RP]Lit up Candle"] = {
448620,
},
["Channel: Dark Water Magic to Target, Target Empowered"] = {
448626,
},
["Enemy position"] = {
448631,
},
["Shield Stampede"] = {
448635,
448639,
448640,
448962,
448975,
464896,
},
["[DNT] Drill Explosion Delay"] = {
448636,
},
["Burrowing Tremors"] = {
448644,
448650,
},
["I made it!"] = {
448645,
},
["Floor is Lava Finished [dnt]"] = {
448646,
448844,
},
["[DNT] Correct Answer"] = {
448652,
},
["[DNT] The Assembly of the Deeps Renown Unlock"] = {
448654,
},
["Skardyn Curse"] = {
448655,
448690,
448713,
448715,
448780,
},
["[DNT] Remove Correct Answer Aura"] = {
448656,
},
["[DNT] Hallowfall Arathi Renown Unlock"] = {
448657,
},
["Invocation: Arcane Phoenix"] = {
448658,
},
["[DNT] Cosmetic Hearts"] = {
448661,
},
["Heated Pack"] = {
448662,
},
["Kobyss Cage"] = {
448664,
},
["Kablooey!"] = {
448666,
448681,
},
["Combo Flurry"] = {
448667,
448668,
448670,
},
["[DNT] Hammer and Shield"] = {
448671,
},
["[DNT] Spears"] = {
448676,
},
["[DNT] The Severed Threads Renown Unlock"] = {
448677,
},
["[DNT] Axes"] = {
448683,
},
["[DNT] Summon Chair"] = {
448719,
448720,
448721,
1252027,
1264960,
},
["Delayed Kill Credit [DNT]"] = {
448738,
448743,
},
["Mimic Treasure Chest (DNT)"] = {
448762,
},
["[DNT] Black Blood Burst"] = {
448778,
},
["[DNT] Swabbies Slain"] = {
448783,
},
["Old Earthen Texts"] = {
448788,
},
["[DNT] Dakash Knockback Prevention"] = {
448789,
},
["Worn Battle Guide"] = {
448795,
},
["Preserved Potions"] = {
448797,
},
["GUR Port (DNT)"] = {
448800,
},
["Bloodlust Proc Aura [DNT]"] = {
448803,
448805,
453582,
},
["Gutter Empowerment"] = {
448810,
},
["Stinky Shoe"] = {
448821,
450757,
},
["Stinky Shoes"] = {
448822,
},
["Mole Cage"] = {
448825,
448826,
448827,
448829,
},
["Channel: Dark Water Magic, Hands Precast, UseStanding, Self"] = {
448839,
},
["Group Finder"] = {
448840,
},
["<DNT> Missile"] = {
448841,
1244530,
1245542,
},
["Arathi Kids - Hard Mode"] = {
448842,
},
["[DNT] Range Circles 10,15,30"] = {
448853,
},
["Drop Shipment"] = {
448855,
},
["Stout Rage"] = {
448859,
450777,
},
["Oathsworn Orders"] = {
448867,
},
["Lucky Cursed Potion"] = {
448868,
459271,
},
["Strange Pheremones"] = {
448869,
},
["Rock Spike"] = {
448870,
448877,
448882,
},
["Summon Ancient Falls - Caster"] = {
448871,
},
["Summon Ancient Falls - Ranged"] = {
448872,
},
["Summon Ancient Falls - Melee"] = {
448874,
},
["Summon Candlemass Quarry - Caster"] = {
448875,
},
["Fungal Footpads"] = {
448876,
448879,
448881,
},
["Summon Candlemass Quarry - Melee"] = {
448878,
},
["Summon Candlemass Quarry - Ranged"] = {
448880,
},
["Summon Ancient Falls - Personal Boss"] = {
448883,
},
["Summon Candlemass Quarry - Personal Boss"] = {
448884,
},
["[DNT] Kick Hopper 1"] = {
448890,
},
["[DNT] Kick Hopper 2"] = {
448894,
},
["[DNT] Test Dire Maul West"] = {
448895,
},
["[DNT] Learn Evoker Quest Spells"] = {
448896,
},
["Cowardly Shove"] = {
448897,
},
["[DNT] Drop memory gem"] = {
448899,
},
["Umbra Bolt"] = {
1237745,
1277360,
},
["[DNT] Unseeming Shift Cosmetic - 20"] = {
448917,
},
["Candleflame"] = {
448919,
},
["Wide-Eyed Wonder"] = {
448924,
},
["Catalyst"] = {
448928,
1240814,
1266521,
1295818,
},
["Trusty Hat"] = {
448937,
454301,
},
["Carry Cinderbrew Barrel"] = {
448943,
},
["Smoke Visual [DNT]"] = {
448954,
},
["Recording Data [DNT]"] = {
448958,
},
["Table Work [DNT]"] = {
448968,
},
["Skyriding Glyph Resonance"] = {
448988,
},
["Shoveling [DNT]"] = {
448992,
1233777,
},
["Tending to Souls [DNT]"] = {
448993,
},
["[DNT] Unseeming Shift - 10 Stacks"] = {
448996,
448997,
457269,
},
["[DNT] Destroy Storage Rack"] = {
448998,
},
["[DNT] Near Boss"] = {
449000,
},
["Vanish Purge"] = {
449002,
},
["<DNT> Channel Shield"] = {
449028,
},
["[DNT] Wax Giant Cosmetics"] = {
449030,
},
["[DNT] Jaina Ice Beam"] = {
449035,
},
["[DNT] Waxy Goo Aura Big"] = {
449052,
},
["Summon Sacrifical Pit - Caster"] = {
449054,
},
["Summon Sacrifical Pit - Range"] = {
449057,
},
["Summon Sacrifical Pit - Melee"] = {
449058,
},
["Summon Sacrificial Pit - Personal Boss"] = {
449060,
},
["[DNT] Cosmetic - Thick Chains - Left Hand"] = {
449063,
},
["[DNT] Cosmetic - Thick Chains - Right Hand"] = {
449067,
},
["Blazing Wick"] = {
449071,
450616,
},
["Call Drone"] = {
449074,
449077,
458273,
458274,
},
["[DNT] Iceberg Aura (RPS)"] = {
449075,
},
["[DNT]Cosmetic - Invisible Channel Beam (No Interrupts)"] = {
449076,
},
["Ride Vehicle (DNT)"] = {
1236670,
},
["Conversation Aura: Talk/Point/Roarr to PET [DNT]"] = {
449082,
},
["Fire Ballista!"] = {
449087,
449105,
},
["Push Without Moving"] = {
449101,
},
["Delicate Brew Barrel"] = {
449106,
},
["Loader Slam"] = {
449110,
},
["[DNT] Giant Robot Coming Through (RPS)"] = {
449119,
},
["Distraught"] = {
449125,
449204,
},
["Barrel Break"] = {
449127,
},
["[DNT] Nerubian - Carry Empty Extractor Bulb"] = {
449134,
},
["Merciless Lash"] = {
449135,
449136,
449139,
},
["Nerubian Ballista"] = {
449144,
462034,
462523,
},
["[DNT] Ride Candlefly Dangling"] = {
449146,
},
["[DNT] Despawn Candlefly Mount"] = {
449151,
},
["Termination Protocol"] = {
449155,
449157,
},
["Interpreting"] = {
453521,
453527,
453534,
453539,
453543,
453550,
453802,
453803,
466963,
466965,
466967,
466969,
466971,
1248425,
},
["Ping guardian (DNT)"] = {
449159,
},
["Azeroth's Memories"] = {
449161,
},
["Fivefold Rewards"] = {
449164,
},
["Mythic Challenge"] = {
449166,
},
["Attending Class"] = {
449170,
},
["[DNT] Spawn Cosmetic"] = {
449172,
456053,
1268854,
1295937,
},
["Ursoc's Spirit"] = {
449182,
},
["Instincts of the Claw"] = {
449184,
},
["Lore of the Grove"] = {
449185,
},
["Isle of Dorn - Caster"] = {
449186,
},
["Isle of Dorn - Melee"] = {
449187,
},
["Isle of Dorn - Ranged"] = {
449188,
},
["Oakskin"] = {
449191,
},
["Sweet Smelling Spores"] = {
449192,
},
["Fluid Form"] = {
449193,
},
["Summon Isles of Dorn - Personal Boss"] = {
449194,
},
["Precious Bubble"] = {
449196,
},
["Arachnophobia Cancel [DNT]"] = {
449199,
},
["[DNT] \"Making of a Monster\" - Approach Queen Screen Shake & Kill Credit"] = {
449205,
},
["Skitterling - Carry Empty Extractor Bulb [DNT]"] = {
449206,
},
["Flight: Ground Mount Only [DNT]"] = {
449207,
},
["Flight: Ground + Flying Mount [DNT]"] = {
449208,
},
["[DNT] Ping Jaina"] = {
449214,
},
["[DNT] Signal Icebergs"] = {
449220,
},
["[DNT] Signal Bunny"] = {
449224,
},
["[DNT] finish Investigating pt. 3"] = {
449226,
},
["[DNT] Waves"] = {
449227,
},
["Grubs"] = {
449229,
},
["[DNT] Backflip Override Aura"] = {
449232,
},
["[DNT] Backflip Override Aura Cancel"] = {
449237,
},
["Khaz Algar Transmutation Mastery"] = {
449238,
449949,
449950,
},
["Flamestorm"] = {
449249,
449252,
449255,
449263,
},
["Activate Object - Opened"] = {
449244,
449338,
449360,
462870,
},
["Toxic Flourish"] = {
449245,
},
["[DNT]Spiderling Ping Spell"] = {
449247,
},
["Arathi Captive Name Override [DNT]"] = {
449253,
},
["Call of the Alliance"] = {
449256,
},
["Venom Coating"] = {
449273,
1307809,
},
["Fire Wall Visual [DNT]"] = {
449274,
},
["Nascent Empowerment"] = {
449275,
},
["Mana Cascade"] = {
449293,
449314,
449322,
},
["Carrying Supplies: Nitrogenated Rak-Ush Soil"] = {
449294,
},
["[DNT] Carrying Supplies, Interrupted"] = {
449296,
449548,
449552,
},
["Thaumaturgy Decision Aura (DNT)"] = {
449301,
449302,
449303,
449304,
449305,
449306,
449307,
449309,
449310,
449311,
449312,
449313,
449391,
449392,
449393,
},
["[DNT] Player Control - Aura - Force Altered Form - Worgen"] = {
449315,
},
["[DNT] Player Control - Cast - Force Secondary  Form - Cover"] = {
449316,
},
["[DNT]Toxic Egg Sac"] = {
449320,
},
["Chemical Explosion"] = {
449323,
},
["[DNT] Player Control - Aura - Force Visage Form - Dracthyr"] = {
449328,
},
["Merely a Setback"] = {
449330,
449336,
1246023,
},
["[DNT] Thread - Stat Upgrade - Visual"] = {
449345,
452255,
},
["Grace of the Machine - Impact Damage"] = {
449348,
},
["Sunfury Execution"] = {
449349,
},
["Void Portal Jump"] = {
449351,
449353,
},
["[DNT] Carrying Supplies, Delivery"] = {
449352,
449361,
449549,
449551,
449553,
449554,
},
["[DNT] Carrying Supplies, Delivery Aura"] = {
449357,
456282,
},
["On Quest Accept - Fallside Outpost -  Q1"] = {
449363,
},
["Thrall Costume"] = {
449364,
},
["Clear the Deck!"] = {
449365,
},
["Blood And Thunder!"] = {
449370,
},
["PH.Jump"] = {
449372,
},
["Ping Adds [DNT]"] = {
449373,
},
["Mushroom Bounce Enabled (DNT)"] = {
449375,
},
["Codex of the Sunstriders"] = {
449382,
},
["Ascended Add Name Override [DNT]"] = {
449384,
},
["Cast the Nets!"] = {
449385,
449387,
449388,
},
["[DNT] Name Override: Berrund"] = {
449389,
},
["Glorious Incandescence"] = {
449394,
451073,
451223,
},
["Illidan Costume"] = {
449395,
1253947,
},
["You Are Not Prepared"] = {
449396,
},
["[DNT] Stormriders Despawn"] = {
449401,
},
["[DNT] Stormriders Fade"] = {
449402,
},
["Pet Prowler"] = {
449403,
},
["[DNT] Stormriders Trigger Fade"] = {
449404,
},
["Vignette Chest Spawn (DNT)"] = {
449405,
},
["Call of the Horde"] = {
449407,
},
["Charm of the Underground Beast"] = {
449710,
},
["Incendiary Expulsion"] = {
449411,
451492,
},
["Savor the Moment"] = {
449412,
},
["[DND] Generic Trading Post Quest Suppression"] = {
449423,
1232814,
},
["Teleport to Scholomance"] = {
449424,
},
["Teleport to Scarlet Monastery"] = {
449428,
},
["[DNT] Player Mounts Shraubendre - 10"] = {
449442,
},
["Molten Flurry"] = {
449444,
449446,
449449,
449470,
449471,
},
["[DNT] \"Here's the Plan\" - Faerin Wearing Shield"] = {
449445,
},
["[DNT] Boss Cave Effect Aura"] = {
449450,
},
["Love Taker"] = {
449452,
449453,
449459,
},
["Stolen Heart"] = {
449454,
},
["[DNT] Missing Object Gold Aura"] = {
449458,
},
["[DNT] Investigation Prompt"] = {
449460,
},
["[DNT] Isle of Dorn - Sound Squisher - Game Object"] = {
449462,
},
["Cosmetic - Reading Book [DNT]"] = {
449464,
},
["Shattered Heart"] = {
449469,
449476,
},
["Skittish Sniffler"] = {
449472,
},
["Love Me..."] = {
449480,
},
["Love Me Not..."] = {
449481,
},
["[DNT] Boss Room Area Aura"] = {
449482,
},
["Molten Spark Pool"] = {
449483,
},
["(DNT) Kill Credit: Nerubian Flyer Taken (MA)"] = {
449491,
},
["Carrying Supplies: Killer Critter Biscuits"] = {
449493,
},
["Carrying Supplies: Non-Redacted Survey Maps"] = {
449500,
},
["Fungarian Mystic's Cluster"] = {
449753,
449856,
},
["[DNT] Summon Adventurer"] = {
449506,
},
["[DNT] Image"] = {
449507,
},
["Nostwin's Return Service"] = {
449508,
449510,
1225968,
1225969,
},
["[DNT] Remove Mirror"] = {
449512,
},
["Teleport to the Seat of Knowledge"] = {
449526,
},
["[DNT]Cosmetic Flavor"] = {
449529,
},
["[DNT] Fuel Loot Credit"] = {
449533,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Teleport to Start"] = {
449534,
},
["Coiled to Spring"] = {
449537,
},
["[DNT]Ping Nearby Worms"] = {
449539,
},
["Deephunter's Bloody Hook"] = {
449877,
449885,
449886,
},
["[DNT] Player Detection Aura"] = {
449544,
},
["Venom Charge"] = {
449545,
449546,
},
["Carrying Supplies: Salted Kobyss Shank"] = {
449547,
},
["[DNT] Cosmetic Bottle Throw"] = {
449557,
1227674,
},
["Ignite the Future"] = {
449558,
},
["Repairing Flames"] = {
449564,
},
["Mercurial Herbs"] = {
449571,
},
["Ominous Herbs"] = {
449572,
},
["Mercurial Coalescence"] = {
449573,
},
["Ominous Coalescence"] = {
449574,
},
["Volatile Coalescence"] = {
449575,
},
["Carrying Supplies: Larva Logs"] = {
449576,
},
["Ensemble: Unburied Aspirant's Cloak Rack"] = {
449755,
449773,
},
["Deliberate Incubation"] = {
449578,
},
["Hero Talents"] = {
449579,
},
["Carrying Supplies: Smuggled Warsilk"] = {
449580,
},
["Reckless Incubation"] = {
449581,
449593,
449594,
449595,
},
["Lighter Than Air"] = {
449582,
449586,
449590,
449609,
},
["Carrying Supplies: Slanderous Blackmail Material"] = {
449583,
},
["Deep Cut"] = {
449584,
449585,
},
["Carrying Supplies: Octoberry Nutrient Powder"] = {
449589,
},
["Carrying Supplies: Modular Carapace Attachments"] = {
449591,
},
["Web State VFX [DNT]"] = {
449592,
449652,
449656,
},
["Rondurmancy"] = {
449596,
},
["Gut and Carve"] = {
449604,
},
["Carrying Supplies: Polyhedral Chance Generators"] = {
449605,
},
["Carrying Supplies: \"Pottery Parts\" (FLAMMABLE)"] = {
449607,
},
["Carrying Supplies: Inn Registries with Notes"] = {
449608,
},
["Carrying Supplies: Bloodslug Livestock"] = {
449611,
},
["Carrying Supplies: Brutosaur Reins"] = {
449612,
},
["[DNT] Cosmetic - Woven Cocoon State"] = {
449618,
1232648,
},
["Memory of Al'ar"] = {
449619,
},
["Necrolyte Teachings"] = {
449620,
450563,
},
["Soul Anathema"] = {
449624,
},
["Lessons in Debilitation"] = {
449627,
},
["Demoniac's Fervor"] = {
449629,
},
["Wicked Reaping"] = {
449631,
},
["Sataiel's Volition"] = {
449637,
},
["Swarm Area Trigger Visual [DNT]"] = {
449641,
},
["Savage Fury"] = {
449645,
449646,
},
["Siegefire Bomb"] = {
449655,
449662,
},
["[DNT] Boss Defeat"] = {
449659,
},
["[DNT] Client Scene Start"] = {
449660,
},
["Void Buster"] = {
449664,
},
["[DNT] Hold + Repair Titan Projector"] = {
449665,
},
["Ancient Weapon Oil"] = {
449666,
451302,
463198,
},
["Spider wearing Bucket Hat [DNT]"] = {
449683,
},
["Molten Mace"] = {
449687,
457539,
},
["Molten Wake"] = {
449689,
},
["Twin Blade Strike"] = {
449690,
},
["[DNT] Summon - 03 - Done"] = {
449691,
},
["[DNT] Maintain Summons 03 - Done"] = {
449692,
},
["[DNT] Summon - Done"] = {
449694,
},
["[DNT] Maintain Summons - Done"] = {
449695,
},
["Devastating Dreadwave"] = {
449774,
},
["Imbued Blades"] = {
449697,
},
["Friends In Dark Places"] = {
449703,
},
["Eternal Servitude"] = {
449707,
},
["Swarm Beacon"] = {
449711,
449713,
449716,
},
["Abductor's Webs"] = {
449712,
},
["Feeding Larva"] = {
449714,
449717,
449728,
},
["Stormward's Protection"] = {
449721,
},
["[DNT] Hitsquad Summon"] = {
449723,
449725,
449727,
449760,
},
["Destroy Cocoon"] = {
449730,
449745,
449746,
449748,
449749,
},
["Hunger Pangs"] = {
449751,
449754,
449757,
},
["Pipe Cleaning"] = {
449761,
},
["Eat Grass"] = {
449763,
1295094,
},
["Radiant Fuel Crystal [DNT]"] = {
449766,
459712,
},
["[DNT] Radiant Fuel Crystal Summon Visual"] = {
449775,
},
["(DNT) Elemental Aura"] = {
449779,
},
["[DNT]Summon Worm"] = {
449787,
},
["Worm Boot Camp"] = {
449789,
},
["Crystalline Coalescense"] = {
449792,
},
["Glintwick Candle Gems [DNT]"] = {
449794,
},
["Green Stagshell"] = {
449809,
},
["Tan Stagshell"] = {
449810,
},
["Praying to the Flame"] = {
449812,
449845,
},
["Distress Call"] = {
449817,
449818,
449829,
449831,
},
["[DNT] Shadow Power Suit Death"] = {
449819,
},
["Hulking Might"] = {
449821,
},
["[DNT] Volatile Fuel Barrel Smoke"] = {
449841,
},
["Chat"] = {
449846,
449870,
449872,
449972,
1250558,
},
["Speakeasy Passrune"] = {
449854,
},
["Event if both objectives completed"] = {
449855,
},
["Launch WQ + Renown"] = {
449863,
},
["Carrying Arathi Goods"] = {
449868,
},
["[DNT] 11.0 Z1 - Max Level - 12 - Teleport to Start"] = {
449875,
},
["Jade Charged Lightning"] = {
449878,
},
["Voidheart"] = {
449880,
},
["Pheromone Cast [DNT]"] = {
449897,
},
["[DNT] Shooting Over"] = {
449906,
449917,
},
["[DNT] Rear Ouchpatcher Anim Aura"] = {
449909,
},
["Detonate Fuel Crystals Timer [DNT]"] = {
449910,
},
["Darkening Horizon"] = {
449912,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex - Geode (HCR)"] = {
449918,
},
["Howl of the Alpha"] = {
449937,
},
["Gleaming Chaos"] = {
449938,
},
["Realigning Nexus Convergence Divergence"] = {
449947,
},
["(DNT) Arcane Puzzle Solved"] = {
449951,
},
["Errant Manaforge Emission"] = {
462341,
},
["Arcane Crystal"] = {
449953,
},
["Discussion - Available to Talk (DNT)"] = {
449955,
},
["Set Partner Var (DNT)"] = {
449956,
},
["Fresh Cut"] = {
449960,
},
["Improved Demonic Tactics"] = {
453800,
},
["[DNT] Ride Trap Vehicle"] = {
449963,
},
["Rescue Rope"] = {
449968,
450300,
1289675,
},
["[DNT] Sinking Guard Rescued"] = {
449969,
},
["[DNT]Nexus Priestess Conversation"] = {
449971,
},
["[DNT] Rescue Guard Area Trigger Aura"] = {
449977,
},
["Anub'arash Energize"] = {
449981,
},
["[DNT] PING"] = {
449984,
452824,
457789,
1217186,
1226881,
1245327,
1263432,
},
["Flag Blocker Quest [DNT]"] = {
449988,
},
["Reset Splinter Tracker Aura"] = {
449989,
},
["[DNT]Raid Boss Conversation"] = {
449991,
},
["Corrupted Visage"] = {
449992,
},
["Skeinspinner Takazj Energize"] = {
450008,
},
["Summon Madenning Deep - Ranged"] = {
450016,
},
["Summon Madenning Deep - Melee"] = {
450017,
},
["Summon Madenning Deep - Caster"] = {
450018,
},
["Summon Madenning Deep - Personal Boss"] = {
450019,
},
["Skittering Leap"] = {
450039,
450045,
450061,
},
["Launch Exploration Isle of Dorn"] = {
450056,
},
["[DNT] Clear Webs"] = {
450057,
464579,
},
["Launch Exploration Ringing Deeps"] = {
450058,
},
["Launch Exploration Hallowfall"] = {
450059,
},
["Launch Exploration Azj-kahet"] = {
450060,
},
["Launch Theater"] = {
450062,
},
["Launch Snuffling"] = {
450063,
},
["Launch Spreading the Light"] = {
450064,
},
["Notoriety"] = {
450065,
},
["[DNT] Backup Guardian"] = {
450068,
450069,
},
["Spawn Impact [DNT]"] = {
450070,
},
["Cancel Backup [DNT]"] = {
450071,
},
["Caught in a Web"] = {
450075,
450076,
450808,
},
["Depth's Grasp"] = {
450082,
},
["[DNT] AFK Aura"] = {
450112,
},
["[DNT] Summon Fog Creature"] = {
450117,
},
["[DNT] Summon Loader"] = {
450120,
},
["[DNT] Player Mounts Shraubendre - 15"] = {
450123,
},
["Venom Flurry"] = {
450125,
450126,
450127,
},
["Frigid Flurry"] = {
450134,
450135,
450136,
},
["Inertia Protocols"] = {
450139,
},
["Bogmire Charge"] = {
450153,
450178,
},
["Rushing Reflexes"] = {
450154,
450156,
},
["[DNT] Blocking Aura"] = {
450160,
},
["Clear ZZ-01-47 Name Override on Abandon"] = {
450164,
},
["[DNT]Generic Power Bar Color - Rage"] = {
450167,
450168,
},
["Worldsout Resonance"] = {
450173,
},
["[DNT] Generic Power Bar Color - Rage"] = {
450181,
},
["Bubbling Leap"] = {
450182,
450186,
468003,
},
["Greater Alignment"] = {
450184,
},
["Clawing Pounce"] = {
450196,
450200,
450205,
},
["Nether Munitions"] = {
450206,
454004,
},
["Stellar Amplification"] = {
450212,
450214,
},
["Core Alloy"] = {
450216,
},
["Charged Alloy"] = {
450217,
},
["Sanctified Alloy"] = {
450218,
},
["Ironclaw Alloy"] = {
450219,
},
["Everforged Sabatons"] = {
450220,
},
["Everforged Breastplate"] = {
450221,
},
["Everforged Greatbelt"] = {
450222,
},
["Everforged Defender"] = {
450223,
},
["Everforged Helm"] = {
450224,
},
["Everforged Legplates"] = {
450225,
},
["Everforged Vambraces"] = {
450226,
},
["Everforged Pauldrons"] = {
450227,
},
["Everforged Gauntlets"] = {
450228,
},
["Everforged Stabber"] = {
450229,
},
["Everforged Dagger"] = {
450230,
},
["Everforged Longsword"] = {
450231,
},
["Everforged Warglaive"] = {
450232,
},
["Everforged Mace"] = {
450233,
},
["Everforged Greataxe"] = {
450234,
},
["Sanctified Steps"] = {
455212,
},
["Ironclaw Stiletto"] = {
450251,
},
["Ironclaw Dirk"] = {
450252,
},
["Ironclaw Sword"] = {
450253,
},
["Ironclaw Knuckles"] = {
450254,
},
["Ironclaw Great Mace"] = {
450255,
},
["Ironclaw Axe"] = {
450256,
},
["Ironclaw Great Axe"] = {
450257,
},
["Dredger's Plate Sabatons"] = {
450258,
},
["Dredger's Plate Breastplate"] = {
450259,
},
["Dredger's Developed Greatbelt"] = {
450260,
},
["Dredger's Developed Defender"] = {
450261,
},
["Dredger's Developed Helm"] = {
450262,
},
["Dredger's Developed Legplates"] = {
450263,
},
["Dredger's Plate Vambraces"] = {
450264,
},
["Dredger's Developed Pauldrons"] = {
450265,
},
["Dredger's Developed Gauntlets"] = {
450266,
},
["Proficient Sickle"] = {
450267,
},
["Proficient Pickaxe"] = {
450268,
},
["Proficient Skinning Knife"] = {
450269,
},
["Proficient Needle Set"] = {
450270,
},
["Proficient Leatherworker's Knife"] = {
450271,
},
["Proficient Leatherworker's Toolset"] = {
450272,
},
["Proficient Blacksmith's Hammer"] = {
450273,
},
["Proficient Blacksmith's Toolbox"] = {
450274,
},
["Artisan Blacksmith's Hammer"] = {
450281,
},
["Artisan Blacksmith's Toolbox"] = {
450282,
},
["Earthen Master's Hammer"] = {
450283,
},
["Forged Framework"] = {
450284,
},
["Ironclaw Whetstone"] = {
450285,
},
["Ironclaw Razorstone"] = {
450286,
},
["Ironclaw Weightstone"] = {
450287,
},
["Adjustable Framework"] = {
450288,
},
["Tempered Framework"] = {
450289,
},
["Coreforged Repair Hammer"] = {
450291,
},
["Rookery"] = {
450294,
450305,
450315,
},
["Monastery"] = {
450295,
450306,
450316,
},
["Kobold"] = {
450296,
450307,
450317,
},
["Foundry"] = {
450297,
450308,
450318,
},
["[DNT] Rescue Rope Ping"] = {
450298,
1289677,
},
["[DNT] Rescue Rope Beam"] = {
450299,
1289725,
},
["City of Threads"] = {
450301,
450309,
450320,
},
["Cinderbrew Meadery"] = {
450302,
450310,
450321,
},
["Ara-kara"] = {
450303,
450311,
450322,
},
["Dawnbreaker"] = {
450304,
450312,
450323,
},
["Awakening Machine"] = {
450314,
},
["World Boss + Rares"] = {
450326,
},
["Raid Normal"] = {
450328,
},
["Raid Heroic"] = {
450329,
},
["Death's Chill"] = {
450331,
},
["Crashing Momentum"] = {
450334,
450335,
450342,
},
["Royal Weave"] = {
450337,
450341,
},
["[DNT] RP Chat Bubble on Merrix"] = {
450351,
},
["[DNT] End Conversation"] = {
450363,
450371,
471290,
471291,
},
["[DNT] RP Chat Bubble on Lufsela"] = {
450370,
},
["Don't Look Back"] = {
450373,
},
["Extrapolated Shots"] = {
450374,
},
["Sentinel Precision"] = {
450375,
},
["Release and Reload"] = {
450376,
},
["Sideline"] = {
450378,
},
["Invigorating Pulse"] = {
450379,
451173,
},
["Eyes Closed"] = {
450381,
},
["Symphonic Arsenal"] = {
450383,
},
["Wounded Militia Despawn Timer [DNT]"] = {
450396,
},
["Merciless Blade"] = {
450400,
},
["+20 Khaz Algar Fishing"] = {
450401,
},
["[DND] Talk"] = {
450413,
},
["Kill Credit: Warding Shadelings [DNT]"] = {
450415,
},
["Umbral Inspiration"] = {
450418,
},
["[DNT] Puzzle Indicator Light Aura"] = {
450420,
450422,
450423,
},
["Viscous Drippings"] = {
450425,
},
["Chi Proficiency"] = {
450426,
},
["Martial Instincts"] = {
450427,
},
["Candle Conductor's Collision"] = {
450429,
},
["Final Ascension"] = {
450435,
450436,
1292778,
1292779,
1297075,
1297372,
1297380,
1298400,
},
["Percussive Maintanence [DNT]"] = {
450438,
},
["Spear Stalker Visual (Area Trigger)"] = {
450444,
},
["[DNT] Haywire Bot Knockback"] = {
450445,
},
["[DNT] Periodic Knockback Aura"] = {
450446,
},
["Peace and Prosperity"] = {
450448,
},
["Wild Dash"] = {
450450,
},
["Claw Smash"] = {
450451,
455305,
},
["Tectonic Roar"] = {
450454,
450473,
},
["[DNT] Open Present"] = {
450455,
},
["[DNT] Present Selector"] = {
450456,
},
["[DNT] Present Visuals - Unopened"] = {
450465,
},
["Warm Winter Veil Sweater"] = {
450467,
450525,
450649,
},
["Crashin' Thrashin' Crew"] = {
450468,
450549,
450555,
450556,
450557,
450562,
450768,
},
["Greatfather Winter's Weapon Set"] = {
450470,
450679,
450771,
},
["Speed Trainy Set"] = {
450471,
},
["Baaaa!"] = {
450488,
450490,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Raise Fist and Kneel (Hufton)"] = {
450489,
},
["Lifting Rock"] = {
450491,
},
["Channel: LootHold [DNT]"] = {
450494,
},
["[DNT] Rock Jump Knockback"] = {
450498,
},
["Quick Footed"] = {
450503,
},
["Aspect of Harmony"] = {
450508,
450521,
450526,
450531,
450567,
450711,
},
["Whirling Rage"] = {
450513,
450515,
},
["Wind's Reach"] = {
450514,
},
["Angler's Web"] = {
450524,
450537,
450682,
450685,
450691,
450693,
450725,
450727,
450735,
450758,
450773,
457887,
457921,
460661,
},
["Bounding Agility"] = {
450520,
},
["Shred Reality"] = {
450530,
450543,
450582,
450822,
},
["[DNT] Push Quest"] = {
450533,
451134,
451135,
451136,
451138,
451139,
451140,
451141,
451142,
451143,
451144,
451145,
451146,
451147,
451148,
451149,
451150,
451151,
451152,
451153,
451154,
451155,
451156,
451157,
451158,
451159,
451161,
451162,
451163,
451164,
451165,
451166,
451167,
451168,
451170,
451171,
451172,
1246445,
},
["[DNT] Lure Credit"] = {
450539,
},
["Summon Remote-Controlled Golems"] = {
450542,
},
["Webbed Aegis"] = {
450546,
},
["On Quest Accept - Freywold - on accept -  Q2"] = {
450547,
},
["Jade Walk"] = {
450552,
450553,
},
["Harmony of the Heavens"] = {
450558,
},
["Flamey Blast"] = {
450565,
452712,
452713,
},
["Call Web Terror"] = {
450568,
457949,
472002,
472158,
472159,
},
["Flow of Chi"] = {
450569,
450571,
450572,
450574,
450581,
450584,
450586,
},
["Web Terror"] = {
450573,
450575,
450578,
450592,
465878,
},
["Spirit's Essence"] = {
450595,
450596,
},
["Cano Ball"] = {
450611,
452707,
452708,
},
["Flurry Strikes"] = {
1309590,
1309591,
1309605,
1309621,
1309625,
},
["Flurry Strike"] = {
450617,
450620,
},
["Jug Jug Rocket"] = {
450621,
452718,
452719,
},
["Swift Art"] = {
450622,
450627,
},
["Play Completed"] = {
450623,
},
["Celestial Determination"] = {
450638,
},
["Rupturing Runes"] = {
450677,
450861,
450862,
},
["Jagged Barbs"] = {
450681,
450710,
450712,
450714,
},
["Wearing Ore Bucket"] = {
450683,
},
["Attack Duel [DNT]"] = {
450694,
},
["KCtP: Citizen Interviewed Tally [DNT]"] = {
450695,
},
["\"The 50 Verses of Resilience\""] = {
450696,
},
["\"The 50 Verses of Radiance\""] = {
450699,
},
["Focused Fury"] = {
450707,
},
["Igneous Rock"] = {
450730,
},
["[DNT] Baelgrim's Fall Phase"] = {
450732,
},
["[DNT] Level 60 XP Amp"] = {
450740,
},
["[DNT] Kill Credit: Readying"] = {
450765,
},
["Scouting"] = {
450772,
450839,
450841,
},
["Delve System - Looted Treasure"] = {
450776,
},
["[DNT] Haimaz Dismount Ladder"] = {
450778,
},
["Cheer [DNT]"] = {
450780,
},
["Shovel Swipe"] = {
450781,
},
["Speedy Train Set"] = {
450782,
450803,
},
["Perfume Toss"] = {
450791,
},
["[DNT] Ore stack cast visuals"] = {
450787,
},
["Entropy Bolt"] = {
450790,
450792,
},
["Quickflame"] = {
450807,
},
["Red Rider Rocket Rifle"] = {
450809,
450815,
450829,
},
["Ashen Feather"] = {
450813,
},
["Lance Mine"] = {
450817,
},
["Candlelight Shower"] = {
450823,
},
["Vizier's Scouting Shadecaster"] = {
450825,
},
["Fire's Ire"] = {
450831,
453385,
},
["Hold Broom [DNT]"] = {
450833,
459530,
},
["General's Scouting Shadecaster"] = {
450837,
},
["Weaver's Scouting Shadecaster"] = {
450844,
},
["[DNT] Robot Approach Convo"] = {
450868,
},
["[DNT] Robot Takeoff Convo"] = {
450869,
},
["Harmonic Gambit"] = {
450870,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
450871,
},
["Unending Spines"] = {
450872,
450873,
450886,
450887,
},
["Manifestation"] = {
450875,
},
["Traversing the Shadows"] = {
450878,
450879,
},
["See Chest (DNT)"] = {
450880,
},
["Bolstered by the Light"] = {
450882,
},
["[DNT] Trigger Convos"] = {
450888,
450894,
},
["Balanced Stratagem"] = {
450889,
451514,
},
["Cheese Impact"] = {
450890,
},
["Throw Cheese"] = {
450891,
},
["Endless Draught"] = {
450892,
},
["Throw Cheese Vehicle"] = {
450893,
},
["Chunky"] = {
450895,
},
["[DNT] Conversation Auras"] = {
450896,
},
["Call The Hive"] = {
450899,
},
["[DNT] Flap Upward Hint"] = {
450911,
},
["Path of Resurgence"] = {
450912,
451084,
},
["Fresh Smell"] = {
450918,
1217574,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - OmniCast and Cower (Hufton)"] = {
450919,
},
["Mountain's Grasp"] = {
450924,
450929,
451696,
},
["Bursting Brood"] = {
450927,
},
["Spore Proc (DNT)"] = {
450932,
},
["Toll of Persecution"] = {
450939,
},
["Cinder Charge"] = {
450941,
450946,
450948,
450955,
},
["Throw!"] = {
450953,
450954,
},
["[DNT] Drop 1 ore"] = {
450963,
},
["Way of a Thousand Strikes"] = {
450965,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - OUTSIDE POI 2. PING BACK TO VEHICLE"] = {
450966,
},
["11.0 Z2 - Max Level - CH3 - Q2 - OUTSIDE POI - Goblin Detect Kick"] = {
450967,
},
["Crashin' Thrasin Speedster"] = {
450968,
450971,
450977,
451012,
},
["Smash Crate [DNT]"] = {
450972,
},
["Old God Aura to Boss"] = {
450976,
},
["Pride of Pandaria"] = {
450979,
},
["Shatter Existence"] = {
450980,
451080,
},
["High Impact"] = {
450982,
451037,
451039,
},
["Protect and Serve"] = {
450984,
},
["Lead from the Front"] = {
450985,
},
["Against All Odds"] = {
450986,
451061,
},
["Veteran's Eye"] = {
450987,
},
["One Versus Many"] = {
450988,
},
["Efficient Training"] = {
450989,
},
["Martial Precision"] = {
450990,
},
["Predictive Training"] = {
450992,
451230,
},
["Vigilant Watch"] = {
450993,
451233,
},
["Wisdom of the Wall"] = {
450994,
451242,
452684,
452685,
452688,
1250493,
1250530,
1250961,
1272821,
},
["Fractured Spark of Omens"] = {
450997,
},
["Blazing Oil Summon [DNT]"] = {
450999,
},
["Cooking with the Steelstrikes"] = {
451000,
451187,
452293,
},
["Blazing Oil"] = {
451002,
},
["[DNT] Player Mounts Shraubendre - 11"] = {
451007,
},
["Clarity of Purpose"] = {
451017,
451181,
},
["[DNT] Kill Credit  - To Bridge Earth and Sky"] = {
451022,
},
["Overwhelming Force"] = {
451024,
452225,
452333,
},
["[DNT] WQ Summon Skardyn T0"] = {
451025,
},
["[DNT] Ping Haimaz"] = {
451028,
},
["Mantra of Tenacity"] = {
451029,
},
["Ramping Rage"] = {
451033,
},
["Mantra of Purity"] = {
451036,
451253,
},
["Arcane Soul"] = {
451038,
453413,
1223522,
},
["Tiger's Vigor"] = {
451041,
},
["Roar from the Heavens"] = {
451043,
452701,
},
["[DNT] Ore Timer Visual"] = {
451045,
},
["The Gift of Giving"] = {
451046,
451051,
451054,
451056,
},
["Health Drain"] = {
451047,
465568,
},
["[DNT] Dropped Ore Picked Up"] = {
451048,
},
["Throw Water Vehicle"] = {
451053,
},
["Is Moving (DNT)"] = {
451059,
},
["Moving Check (DNT)"] = {
451062,
},
["Honey Buddies"] = {
451064,
451065,
},
["<DNT> Push Loot"] = {
451066,
451068,
463137,
463139,
463159,
463160,
},
["Surekian Gavel"] = {
451069,
451072,
451422,
451908,
},
["Raid LFR"] = {
451081,
},
["Delve Callout (DNT)"] = {
451087,
451088,
},
["Arathi Bomb Detonation"] = {
451094,
},
["Melting"] = {
451095,
},
["Tactician's Rage"] = {
451112,
},
["Discard Weaklings"] = {
451130,
451131,
451702,
},
["Stumbling"] = {
451174,
},
["[DNT] Shadowvein Point Inn Area"] = {
451175,
},
["Entropic Backlash"] = {
451176,
},
["Stability"] = {
451179,
},
["39.5 Ton Smash"] = {
451183,
451185,
451188,
451202,
451216,
451217,
451219,
451220,
},
["[DNT] Light Stumble Periodic"] = {
451189,
},
["Summon Fire 1"] = {
451191,
},
["Despawn Fire"] = {
451195,
},
["[DNT] Medium Stumble Periodic"] = {
451196,
},
["No Fire"] = {
451197,
},
["[DNT] Heavy Stumble Periodic"] = {
451198,
},
["Spymaster's Report"] = {
451199,
},
["Vine Cosmetic [DNT]"] = {
451200,
},
["[DNT] No Stumble dummy"] = {
451201,
},
["Fly Desync [DNT]"] = {
451205,
451206,
},
["[DNT] Cosmetic - Web Beam Channel --> Left Hand"] = {
451208,
},
["[DNT] Cosmetic - Web Beam Channel --> Right Hand"] = {
451209,
},
["Starlight Conduit"] = {
451211,
},
["[DNT] Remove all stumbles"] = {
451212,
},
["Void Rush"] = {
451218,
451221,
451222,
451252,
460051,
1229175,
1232619,
1232622,
1232628,
1235308,
},
["reuse"] = {
451225,
},
["[DNT] Cosmetic - Web Beam Channel --> Special 1"] = {
451226,
},
["[DNT] Grant Kill Credit"] = {
451228,
458649,
460522,
460533,
460534,
460535,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Special 1"] = {
451229,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Right Hand"] = {
451231,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Left Hand"] = {
451232,
},
["Delves - Check Object (DNT)"] = {
451236,
},
["Cosmetic - Holding Light Orb [DNT]"] = {
451237,
},
["Present Pandemonium"] = {
451249,
451251,
451254,
451455,
451465,
451467,
451469,
451470,
451476,
451477,
451478,
451480,
451481,
451493,
451494,
451503,
451506,
451509,
451521,
},
["Demonsurge"] = {
452402,
452435,
452443,
452489,
1245496,
},
["Boot"] = {
451265,
},
["[DNT] Apply pickup trigger to dropped ore"] = {
451267,
},
["Spike Storm"] = {
451273,
451277,
},
["Surekian Weapon"] = {
451279,
451283,
452055,
452056,
},
["Rotting Charge"] = {
451280,
451284,
451291,
},
["Black Bulwark"] = {
451288,
451310,
459186,
},
["Stellar Inertia"] = {
451289,
},
["<DNT> Remembered"] = {
451290,
},
["<DNT> Name Override"] = {
451293,
1227201,
},
["Momentum Boost"] = {
451294,
451297,
451298,
},
["Visibility Aura 1"] = {
451300,
},
["Visibility Aura 2"] = {
451301,
},
["Order of Night Invisible [DNT]"] = {
451307,
},
["Depth of Shadows"] = {
451308,
},
["Eye of the Queen"] = {
451309,
},
["Summon Apparition"] = {
451314,
451700,
451860,
451861,
451862,
451864,
451865,
},
["Kicked [DNT]"] = {
451316,
},
["Molten Engine"] = {
451317,
},
["Knockdown Dust [DNT]"] = {
451318,
},
["Stolen Loader (DNT)"] = {
451322,
},
["Teleport 5 yards behind  Target"] = {
451323,
},
["Kick [DNT]"] = {
451325,
},
["Generic Timer [DNT]"] = {
451326,
},
["Void Excursion"] = {
451332,
451333,
451335,
451510,
},
["Strained Exertion"] = {
451334,
},
["Convert Tentacled Hat"] = {
451336,
},
["Convert  Hightfish Cap"] = {
451337,
},
["Convert  Nat's Drinking Hat"] = {
451338,
},
["Convert  Boots of the Bay"] = {
451339,
},
["Convert  Worn Fishing Hat"] = {
451340,
},
["Convert  Nat Pagle's Extreme Anglin' Boots"] = {
451341,
},
["Convert Weather-Beaten Fishing Hat"] = {
451342,
},
["Convert  Nat's Hat"] = {
451343,
},
["Convert  Darkmoon Fishing Cap"] = {
451344,
},
["Convert  Anglin' Art's Stompers"] = {
451345,
},
["Convert  Anglin' Art's Waders"] = {
451346,
},
["Convert  Anglin' Art's Treads"] = {
451347,
},
["Convert  Anglin' Art's Sandals"] = {
451348,
},
["Waterworks Restored Conversation"] = {
451363,
},
["Candle Comfort"] = {
451367,
451368,
},
["Empowering Darkness"] = {
451369,
1238182,
1246912,
},
["[DNT] Stability new application"] = {
451370,
},
["[DNT] Remove Stability"] = {
451371,
},
["Stabilize!"] = {
451372,
451373,
451374,
451375,
},
["Perfect Balance!"] = {
451376,
},
["[DNT] Stabilize! Override"] = {
451377,
},
["Reckless Tactic"] = {
451379,
},
["[DNT] Big Stumble"] = {
451388,
},
["[DNT] Lose Stability (minor)"] = {
451390,
},
["[DNT] Lose Stability (medium)"] = {
451399,
},
["[DNT] Lose Stability (major)"] = {
451400,
},
["[DNT] WQ Summon Skardyn T2"] = {
451401,
},
["Invasive Sporecap (DNT)"] = {
451404,
},
["Blocker Aura 3 [DNT]"] = {
451416,
},
["Autographed Strategy Manual"] = {
451418,
},
["Just a Bag of Wax"] = {
451419,
},
["Gossamer Barrage"] = {
451423,
451427,
451428,
451429,
},
["Succeed Job"] = {
451424,
},
["11.0 Delves - Fungarian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
451431,
},
["Acclamation"] = {
451432,
451433,
},
["Majesty of the Phoenix"] = {
451440,
453329,
},
["[DNT] Depositing Aura"] = {
451444,
},
["[DNT] Ore Deposited"] = {
451446,
},
["[DNT] Ore Deposit Visual"] = {
451449,
},
["Martial Mixture"] = {
451454,
451457,
},
["Ordered Elements"] = {
451462,
451463,
451754,
},
["Beetle Breach [DNT]"] = {
451482,
451537,
},
["Breaching Tunnel"] = {
451483,
},
["Brawler's Intensity"] = {
451485,
},
["Courageous Impulse"] = {
451495,
},
["Null Slam"] = {
451496,
451532,
451533,
},
["Emerging..."] = {
451497,
},
["Burgle-burgle!"] = {
451501,
},
["Sequenced Strikes"] = {
451515,
},
["Catch Out"] = {
451516,
},
["[DNT] REMOVE Carrying Ore"] = {
451518,
},
["[DNT] Leper Gnome Setup"] = {
451520,
},
["Revolving Whirl"] = {
451524,
},
["Knowledge of the Broken Temple"] = {
451529,
451859,
},
["Crescent Steel"] = {
451530,
451531,
},
["[DNT] Ride Floating Vehicle"] = {
451535,
},
["Playful Bubble"] = {
451538,
},
["Summon Elusive Swifthoof Shalehorn"] = {
451541,
},
["Summon Elusive Cavern Borer"] = {
451542,
},
["Sentinel Watch"] = {
451546,
},
["Summon Elusive Kaheti Burrower"] = {
451547,
},
["Summon Elusive Tempestrook"] = {
451548,
},
["Summon Elusive Kaheti Skitterer"] = {
451549,
},
["Summon Elusive Smoldering Cinderbee"] = {
451550,
},
["Summon Elusive Kaheti Undercrawler"] = {
451551,
},
["Summon Elusive Shalehorn"] = {
451552,
},
["Summon Elusive Stormfathom Worm"] = {
451553,
},
["Summon Elusive Krolusk"] = {
451554,
},
["Summon Elusive Storm Wolf"] = {
451555,
},
["Summon Elusive Lurker"] = {
451556,
},
["Summon Elusive Kaheti Stoneborer"] = {
451557,
},
["Summon Elusive Stormrook"] = {
451558,
},
["Summon Elusive Steelclaw Borer"] = {
451559,
},
["Summon Elusive Razortusk Krolusk"] = {
451560,
},
["Summon Elusive Maelstrom Wolf"] = {
451561,
},
["Summon Elusive Cinderbee"] = {
451562,
},
["Loot Enabler [DNT]"] = {
451563,
},
["Web Orb"] = {
451567,
},
["Refracting Resistance"] = {
451568,
},
["Embrace the Shadow"] = {
451569,
},
["Protective Stormshroud"] = {
451570,
},
["Singularly Focused Jade"] = {
451573,
},
["Wounded in Battle"] = {
451575,
},
["Communion With Wind"] = {
451576,
},
["[DNT] Aggro Pull"] = {
451578,
},
["Throw Sparksalts"] = {
451586,
},
["Hold Book [DNT]"] = {
451587,
1250404,
1253167,
1258328,
1258412,
},
["Surveying [DNT]"] = {
451588,
},
["Lightspring"] = {
451595,
},
["Cosmetic - Smoke / Spark - Base Attachment"] = {
451603,
},
["Web Bomb Target"] = {
451611,
},
["Twilight Ember"] = {
451616,
},
["[DNT] Ausgazur Covered in Wax"] = {
451697,
},
["E.D.N.A. Energize"] = {
451705,
},
["Pet Disguise"] = {
451707,
},
["[DNT] Set Visual"] = {
451731,
},
["Alarm!"] = {
451732,
},
["Summon Elusive Ironhide Maelstrom Wolf"] = {
451733,
},
["Gooey Membrane"] = {
451734,
},
["Successful Interrupt"] = {
451735,
},
["[DNT] Fog Effect"] = {
451737,
},
["[DNT] Void area hazard visual"] = {
451739,
},
["Stormrider Flight Badge"] = {
451748,
},
["Earthen Tabard"] = {
451744,
451745,
451746,
451747,
451749,
},
["Ping Pet Feeder [DNT]"] = {
451756,
},
["Cratermaker"] = {
451757,
},
["Explosive Ingenuity"] = {
451760,
},
["Food Toss [DNT]"] = {
451762,
},
["Radiant Flame"] = {
1254661,
1254663,
},
["[DNT]Blue Dragon Teleport In Cosmetic"] = {
451765,
},
["[DNT] Reset Gnomes"] = {
451772,
},
["Throw Gear"] = {
451778,
},
["Shadowvein Power Substation INVESTIGATION Credit [DNT]"] = {
451780,
},
["Infinite Horror"] = {
451791,
451794,
451795,
451796,
451801,
},
["Dim Ritual"] = {
451784,
451785,
451788,
451789,
},
["Destroy Rubble"] = {
451786,
},
["[DNT]Braunpyke Res Cosmetic"] = {
451787,
},
["Convert Wildercloth Hat"] = {
451797,
},
["Convert Master Wildercloth Hat"] = {
451798,
},
["Arsenic Green"] = {
451813,
},
["Bloat Burst"] = {
451814,
451815,
},
["[DNT] hazard stop ping"] = {
451819,
},
["Sticky Storm"] = {
451820,
451834,
},
["Pulverizing Slam"] = {
451822,
},
["Dual Threat"] = {
451823,
451835,
451839,
},
["Restored Coffer Key"] = {
453185,
1219467,
1239571,
1280013,
},
["Devour Matter"] = {
451840,
},
["Roof Rockets"] = {
451842,
451852,
},
["Deephaul Ravine Quest"] = {
451844,
},
["Royal Purple"] = {
451851,
},
["Carmine Red"] = {
451853,
451863,
},
["[DNT]Holy Cosmetic Missiles"] = {
451855,
451858,
},
["[DNT] Aemyra Gossip Script"] = {
451857,
},
["[DNT] Wagon Event Wave 1"] = {
451867,
451870,
},
["Spontaneous Combustion"] = {
451875,
},
["Blue Lightning"] = {
451885,
},
["Chum The Waters"] = {
451878,
},
["[DNT] Wagon Event Active"] = {
451879,
},
["Assemble Bot"] = {
451883,
451890,
},
["Yellow Ochre"] = {
451891,
},
["Grimweave Orb"] = {
451893,
451913,
451936,
452045,
},
["[DNT]Grand Gluttony Energy"] = {
451899,
},
["Spark Bolt"] = {
451900,
},
["Surekian Gavel (ground visual)"] = {
451907,
},
["Wax Ward"] = {
451924,
},
["Fishing Journal - Learn - Dilly-Dally Dace"] = {
451935,
},
["Umbral Wind"] = {
456539,
},
["[DNT] Wagon Event Credit"] = {
451941,
},
["Jade Swiftness"] = {
451943,
},
["Fishing Journal - Learn - Bloody Perch"] = {
451944,
},
["Fishing Journal - Learn - Crystalline Sturgeon"] = {
451945,
},
["Fishing Journal - Learn - Bismuth Bitterling"] = {
451946,
},
["Fishing Journal - Learn - Dornish Pike"] = {
451947,
},
["Fishing Journal - Learn - Quiet River Bass"] = {
451948,
},
["Fishing Journal - Learn - Arathor Hammerfish"] = {
451949,
},
["Fishing Journal - Learn - Azj-Kahet Slum Shark"] = {
451950,
},
["Fishing Journal - Learn - Goldengill Trout"] = {
451951,
},
["Fishing Journal - Learn - Nibbling Minnow"] = {
451952,
},
["Fishing Journal - Learn - Pale Huskfish"] = {
451953,
},
["Fishing Journal - Learn - Regal Dottyback"] = {
451954,
},
["Fishing Journal - Learn - Roaring Anglerseeker"] = {
451955,
},
["Fishing Journal - Learn - Specular Rainbowfish"] = {
451956,
},
["Fishing Journal - Learn - Whispering Stargazer"] = {
451957,
},
["Fishing Journal - Learn - Sanguine Dogfish"] = {
451958,
451967,
},
["Fishing Journal - Learn - Spiked Sea Raven"] = {
451959,
},
["Fishing Journal - Learn - Queen's Lurefish"] = {
451960,
},
["Fishing Journal - Learn - Cursed Ghoulfish"] = {
451961,
},
["Fishing Journal - Learn - Kah, King of the Deeps"] = {
451962,
},
["Cancel Chunky Viscera"] = {
451973,
},
["Summon Kobyss Monsters"] = {
451979,
},
["Practice Ravager"] = {
451987,
451988,
},
["[DNT] Courier Hazard Knockdown"] = {
451986,
},
["[DNT] Apply knockdown area trigger"] = {
451990,
},
["Random Mount - Periodic [DNT]"] = {
451995,
},
["Forge Axe"] = {
452017,
},
["Viscous Overflow"] = {
451997,
},
["[DNT] Ride River Raft"] = {
451998,
},
["Light Fragment"] = {
453956,
},
["[DNT] Summon River Raft"] = {
452000,
},
["Encourage!"] = {
452002,
},
["Reset Pipe Puzzle"] = {
452006,
},
["[DNT] Shadowy Effect"] = {
452011,
},
["Recently Encouraged"] = {
452015,
},
["[DNT] Push Kobyss Loot"] = {
452020,
},
["Arcane Phoenix - Dissolve Spell - In"] = {
452021,
},
["Play Failure Sound - Sad or Annoyed"] = {
452022,
},
["Play Success Sound - Happy"] = {
452026,
},
["Ensemble: Earthen Copper Regalia"] = {
452029,
},
["Storm Pounce"] = {
452031,
452033,
452035,
},
["[DNT]Large Egg Collision"] = {
452038,
452856,
},
["Harvesting Innards"] = {
452040,
},
["Arcane Phoenix - Dissolve Spell - State Out"] = {
452042,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay"] = {
452046,
},
["[DNT] Conversation Ping - Longer Delay"] = {
452047,
},
["[DNT] Bungee Jump 01"] = {
452051,
},
["[DNT] Bungee Jump 02"] = {
452052,
},
["[DNT] Bungee Jump"] = {
452053,
},
["[DNT] Raft Motor Cosmetic"] = {
452074,
},
["Surekian Decapitator"] = {
452084,
452085,
452090,
452167,
},
["[DNT]Twilight Drake RP"] = {
452087,
},
["Viscous Manipulation"] = {
452091,
},
["[DNT] Lisky is with Player"] = {
452092,
},
["[DNT] Cancel Lisky is with player aura"] = {
452093,
},
["[DNT] Drake Trap Area Trigger"] = {
452095,
},
["[DNT] Jump In Place"] = {
452097,
452102,
},
["Steam Summon [DNT]"] = {
452106,
452110,
},
["Classic Timewalking Marker"] = {
452107,
472070,
},
["In Sync"] = {
452108,
},
["Defended"] = {
452111,
},
["Grim Fang"] = {
452118,
},
["[DNT] \"Special Assignment: A Pound of Cure\" - Stalactite Rockets 03 - Stalactite Falls"] = {
452120,
},
["Randomly Select Elite Eel"] = {
452122,
},
["[DNT] Trigger Conversation"] = {
452123,
},
["Randomly Select Elite Slime Skeleton"] = {
452124,
},
["Randomly Select Elite Crab"] = {
452125,
},
["[DNT]I'm Listening"] = {
452126,
},
["[DNT]Get outta here!"] = {
452129,
},
["Randomly Select Elite Makrura"] = {
452131,
},
["Randomly Select Elite Salamanther"] = {
452132,
},
["[DNT] Carrying Gear Aura"] = {
452138,
},
["Give 'Em The Boot!"] = {
452142,
},
["Egg Sac"] = {
452146,
452251,
452842,
452846,
452847,
452848,
452850,
},
["[DNT]Stop Yapping"] = {
452147,
},
["Rigorous Jab"] = {
452151,
},
["That Was Too Easy!"] = {
452152,
},
["Raging Pitchfork"] = {
452158,
},
["Chemical Splash"] = {
452160,
},
["Surekian Decapitator (ground visual)"] = {
452163,
},
["Doom Dirge"] = {
452164,
},
["Deafening Shriek"] = {
452169,
452176,
},
["[DNT] Placeholder Derby Aura"] = {
452175,
},
["Fervent Charge"] = {
452177,
452178,
},
["10.2.7 - Troll - Heritage - Northern Stranglethorn - Ward of Laze (ZCS)"] = {
452179,
},
["[DNT] Bubble Illusion"] = {
452180,
452181,
},
["Wizened Wit"] = {
452183,
},
["Leysight"] = {
452187,
},
["Bag of Angry Fungus"] = {
452197,
452199,
452200,
},
["Bursting with Light"] = {
452203,
},
["Light Burst"] = {
452206,
},
["[DNT]Black Blood Nozzle On"] = {
452211,
},
["Selected Dragonflight"] = {
452212,
452213,
},
["Anomalous Scan"] = {
452214,
},
["[DNT] Player Can See Ausgazur's Gems - Aura"] = {
452216,
},
["[DNT] AFK Aura - Checking"] = {
452217,
},
["Cosmetic - Reading Book - All Races [DNT]"] = {
452224,
454034,
},
["Spiderfling"] = {
452227,
},
["[DNT]Medium Egg Collision"] = {
452234,
452853,
},
["Preyseeker's Shriek"] = {
452235,
},
["[DNT] Spawn Fog Ambusher"] = {
452236,
},
["Bloodcurdle"] = {
452239,
452245,
452299,
},
["[DNT] REMOVE courier auras"] = {
452238,
},
["[DNT] Spooked Cow -  Ping Spell"] = {
452240,
},
["[DNT] Roaming Mongrel -  Ping Spell"] = {
452241,
456316,
},
["Build Stall [DNT]"] = {
452246,
460232,
},
["Approach RP"] = {
452249,
},
["Creature Eating/Chopping"] = {
452264,
453001,
453004,
},
["Cancel all Auras [DNT]"] = {
452265,
},
["Tier ??"] = {
452267,
1260977,
},
["[DNT]Personal Tabard Kill Credit Spell"] = {
452268,
},
["Deepgrove Rose"] = {
452269,
},
["Quickchange Artist"] = {
452271,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Talk and Talk"] = {
452273,
},
["[DNT] Theater Area Trigger"] = {
452281,
},
["Titan Containment [DNT]"] = {
452282,
},
["[DNT] Sit + Eat Meat"] = {
452283,
1294730,
},
["Locus Transference"] = {
452286,
452292,
},
["Strand of the Lord"] = {
452288,
},
["Enslave Earth"] = {
452294,
},
["[DNT] Z'kaxt Area Trigger"] = {
452295,
},
["[DNT] Tox Area Trigger"] = {
452296,
},
["[DNT] Van'atka Area Trigger"] = {
452297,
},
["[DNT] Kahtex Area Trigger"] = {
452298,
},
["Mount Matches"] = {
452302,
},
["Cosmetic - Sleep Zzz - Break on Combat"] = {
452303,
},
["Heritage of the Earthen"] = {
452304,
},
["Blessed Bladework"] = {
452306,
452308,
},
["Sign of the Past"] = {
452307,
},
["Infected Expulsion"] = {
452314,
452317,
},
["[DNT] Dummy Aura - Ribbon obtained"] = {
452322,
},
["Mount Assistance"] = {
452324,
452327,
},
["[DNT] Flap"] = {
452329,
},
["Strand of the Ascended"] = {
452337,
},
["[DNT] Kobyss Pause Animation"] = {
452338,
},
["[DNT] Arathi Pause Animation"] = {
452342,
},
["[DNT] Eyes Aura"] = {
452344,
},
["[DNT] Earthen Pause Animation"] = {
452345,
},
["Eyes Aura [DNT]"] = {
452346,
},
["They're Watching..."] = {
452347,
},
["[DNT] Nerubian Pause Animation"] = {
452348,
},
["[DNT] Human Pause Animation"] = {
452352,
},
["[DNT] Goblin Pause Animation"] = {
452353,
},
["[DNT] Orc Pause Animation"] = {
452354,
},
["[DNT] Player Control - Aura - Disable Health Regen"] = {
452355,
},
["[DNT] Draenei Pause Animation"] = {
452357,
},
["[DNT]Flag Personal Tabard Tracking Quest"] = {
452358,
},
["Strand of the Queen"] = {
452360,
},
["Strand of the Sundered"] = {
452361,
452365,
452366,
},
["Summon Savagetalon"] = {
452362,
},
["[DNT] DEPRECATED"] = {
452364,
},
["Strand of the Sage"] = {
452367,
},
["Not Attacking Aura [DNT]"] = {
452373,
},
["Stiff Strike"] = {
452378,
},
["[DNT]Void Rock smoke"] = {
452383,
},
["Stomp Beetles - Damage Spell [DNT]"] = {
452386,
},
["Rider of the Apocalypse - Dissolve Spell - In - Frost"] = {
452387,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Special Egg"] = {
452388,
},
["Rider of the Apocalypse - Dissolve Spell - Out - Frost"] = {
452390,
},
["Rider of the Apocalypse - Dissolve Spell - In - BLOOD"] = {
452391,
},
["Rider of the Apocalypse - Dissolve Spell - Out - BLOOD"] = {
452393,
},
["Rider of the Apocalypse - Dissolve Spell - In - DECAY"] = {
452394,
},
["[DNT] Wagon Event Wave 2"] = {
452396,
452397,
},
["[DNT] Wagon Event Wave 3"] = {
452398,
452399,
},
["[DNT] Create Gales"] = {
452400,
},
["Wave of Debilitation"] = {
452403,
453263,
},
["Pursuit of Angriness"] = {
452404,
},
["Focused Hatred"] = {
452405,
},
["Set Fire to the Pain"] = {
452406,
},
["Improved Soul Rending"] = {
452407,
},
["Violent Transformation"] = {
452409,
},
["Enduring Torment"] = {
452410,
453314,
},
["Untethered Fury"] = {
452411,
},
["Student of Suffering"] = {
452412,
453236,
453239,
},
["Monster Rising"] = {
452414,
452550,
},
["Demonic Intensity"] = {
452415,
},
["Scorpion Explosion"] = {
452417,
},
["[DNT] Dynamite Summon"] = {
452420,
},
["Earthen Explosives"] = {
452421,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Roar and Cower (Hufton)"] = {
452431,
},
["Weave-Rat Caches"] = {
452446,
},
["Treasure: Weave-Rat Caches"] = {
452447,
},
["Rider of the Apocalypse - Dissolve Spell - Out - DECAY"] = {
452453,
},
["Rider of the Apocalypse - Dissolve Spell - In - UNHOLY"] = {
452455,
},
["Plant Bug"] = {
452465,
452510,
},
["Rider of the Apocalypse - Dissolve Spell - Out - UNHOLY"] = {
452467,
},
["Restoring Earth"] = {
452468,
},
["Mending the Cracks"] = {
452469,
},
["Basket of Draconic Flowers"] = {
452473,
},
["[DNT] Ward Stone Aura 01"] = {
452477,
},
["[DNT] Ward Stone Aura 02"] = {
452478,
},
["[DNT] Ward Stone Aura 03"] = {
452479,
},
["Sigil of Doom"] = {
452490,
469991,
},
["Fight Through the Flames"] = {
452494,
},
["[DNT] Caught That Kills You"] = {
452500,
},
["Caught That Kills You"] = {
452501,
},
["Interface Assignment"] = {
452504,
464242,
464243,
464244,
464245,
464246,
464247,
},
["Weaver's Parcel"] = {
452505,
},
["General's Warchest"] = {
452507,
},
["Hero Memorials"] = {
452508,
},
["Bounties & Memorials"] = {
452509,
},
["[DNT] Shalewing"] = {
452512,
},
["Earthen Ire"] = {
452514,
452518,
},
["[DNT] Greench Died"] = {
452517,
},
["Inventor's Guile"] = {
452519,
},
["Summon Stoneborn Colossus"] = {
452520,
},
["Summon Queen's Enforcer"] = {
452521,
},
["Vizier's Coffers"] = {
452522,
},
["Diplomatic Exchange"] = {
452523,
},
["Disruption & Excavation"] = {
452525,
},
["Cocooned - TESTING [DNT]"] = {
452527,
},
["Summon Ancient  T3"] = {
452531,
},
["Summon Ancient Watcher"] = {
452534,
},
["Hand of Fate"] = {
452536,
},
["Flag Timer"] = {
452551,
},
["Summon Corrupted Soul"] = {
452553,
},
["Summon Dark Sentinel"] = {
452564,
},
["Eligibility Aura [DNT]"] = {
452569,
1312040,
},
["Start Event for Linked Quests [DNT]"] = {
452572,
454457,
467495,
468217,
469157,
474458,
1213953,
1216899,
1219106,
1269177,
1269344,
1270106,
},
["[DNT]Grim Batol Elementalist RP Channel"] = {
452577,
},
["Lumberjack Freed [DNT]"] = {
452579,
},
["[DNT]Rain of Fire RP"] = {
452580,
452581,
},
["[DNT] grant item: mangled taro"] = {
452582,
},
["Grabbing Taro"] = {
452585,
},
["[DNT] grant item: pristine taro"] = {
452586,
},
["Grabbing taro"] = {
452587,
},
["[DNT]Lava Burst"] = {
452588,
452589,
452628,
452629,
452630,
452631,
},
["Grant Kill Credit + item: garlic collected [DNT]"] = {
452590,
},
["Spool of Eternal Thread"] = {
452591,
457989,
457992,
457994,
457995,
457996,
},
["[DNT]Lava Hand Visual"] = {
452627,
},
["Grant Kill Credit: Sous progress [DNT]"] = {
452632,
},
["Peel Garlic"] = {
452633,
},
["Cube Taro"] = {
452634,
},
["Mince Herbs"] = {
452635,
},
["Chop Chard"] = {
452636,
},
["Ask Question: Cave?"] = {
452637,
},
["Ask Question: Recipe?"] = {
452638,
},
["Ask Question: Vegetables?"] = {
452639,
},
["[DNT] Sous override"] = {
452640,
},
["Grant Kill Credit: Question asked [any] [DNT]"] = {
452641,
},
["Area Trigger visual (Circle + Arrow) [DNT]"] = {
452644,
},
["[DNT] \"Here's the Plan\" - Listen to Faerin - Gossip Controller Aura"] = {
452646,
},
["KC: Helped Small - House [DNT]"] = {
452648,
},
["[DNT] Credit: Fog Dispersed"] = {
452652,
},
["Alchemist's Lab Bench"] = {
452655,
},
["Antifogmatic"] = {
452657,
},
["Call Klanker!"] = {
452658,
452659,
},
["Memory Appear"] = {
452660,
452663,
},
["Ride Klanker"] = {
452662,
},
["[DNT] cooking done ping"] = {
452669,
},
["[DNT]Cosmetic Black Blood Missile"] = {
452670,
},
["Blacksmith's Forge"] = {
452673,
},
["Enchanter's Lectern"] = {
452674,
},
["Tinker's Workbench"] = {
452675,
},
["Scribe's Drafting Table"] = {
452676,
},
["Jeweler's Bench"] = {
452677,
},
["Leatherworker's Tool Bench"] = {
452678,
},
["Tailor's Work Table"] = {
452679,
},
["[DNT] Credit: Start Maintenance"] = {
452680,
},
["[DNT] Danagh Summon"] = {
452682,
},
["[DNT] Maintain Danagh Summon"] = {
452683,
},
["Event if Ch3 Q06.5 Both Completed [DNT]"] = {
452690,
},
["[DNT] Spawn Ooze Send Event"] = {
452695,
},
["[DNT] Cancel Maintenance Auras"] = {
452696,
},
["Cooking Fire Hazard"] = {
452697,
},
["[DNT] Volatile Barrel"] = {
452700,
},
["Cover Pulse (DNT)"] = {
452703,
452704,
},
["[DNT] Summon Guardian: Cave Chef"] = {
452709,
452710,
},
["Arcane Phoenix - Dissolve Delay and Transport"] = {
452714,
},
["Dragonblight - Webbed Crusader Scenario Aura"] = {
452717,
},
["11.0 Delves - Kobyss - Slippery Syphoner - Submerge and Emerge (Hufton)"] = {
452726,
},
["[DNT] Player In Cave"] = {
452728,
},
["Domineering Gore"] = {
452730,
},
["Webbed Crusader Death - Summon Freed Crusader"] = {
452731,
},
["[DNT] Shortcut 01"] = {
452732,
},
["Webbed Crusader Death - Summon Ambusher"] = {
452734,
},
["[DNT] first taro pull ping"] = {
452744,
},
["Fake Bubble (DNT)"] = {
452747,
},
["Summon Elusive Gargantuan Stormscale"] = {
452749,
},
["Transform (DNT)"] = {
452756,
},
["Air Sanctuary (DNT)"] = {
452758,
453195,
},
["[DNT] Cosmetic - AI Face Target"] = {
452759,
},
["Scrabbling!"] = {
452762,
453032,
},
["[DNT]Shadow Channel Beam (Sparring)"] = {
452770,
},
["[DNT] Cancel Gear Carry"] = {
452771,
},
["Summon Elusive Gloomstinger"] = {
452773,
},
["Test Slot"] = {
452775,
452783,
},
["Summon Elusive Terrorwing Stinger"] = {
452776,
},
["Otherworldly Rage"] = {
452785,
},
["Summon Elusive Kaheti Battle Tank"] = {
452787,
},
["[DNT] Bountiful"] = {
452796,
463584,
463585,
463586,
463587,
463588,
463589,
463590,
463591,
463592,
463593,
463594,
466981,
469986,
1226982,
1240040,
},
["Catalyze Mutation"] = {
452802,
453960,
},
["[DNT] Sparring Shadow Periodic Aura"] = {
452805,
},
["[DNT] Pause Wave Aura"] = {
452807,
},
["[DNT] Creator Pause Ping"] = {
452808,
},
["[DNT] Creator Start Ping"] = {
452809,
},
["Shifting Carapace"] = {
452812,
452813,
},
["Jump to Point"] = {
452811,
},
["[DNT] machine despawn ping"] = {
452814,
},
["Caustic Globule"] = {
452818,
},
["Memory of Ancient Weapons"] = {
452819,
452859,
453554,
},
["Memory VFX"] = {
452821,
},
["Z2 - World Boss Area Trigger Aura"] = {
452825,
},
["Emptiness of the Void Targeting [DNT]"] = {
452826,
},
["[DNT] DONATE 5 Carrying Ore"] = {
452827,
},
["Emptiness of the Void visual  [DNT]"] = {
452829,
},
["Showoff (Spark/Machine Speaker)>Applaud [DNT]"] = {
452836,
},
["AMP Unit Condition Test Spell [DNT]"] = {
452838,
},
["Befriend Lynx"] = {
452841,
},
["Handing out Flyer"] = {
452849,
1306980,
},
["[DNT]Small Egg Collision"] = {
452854,
452855,
},
["Face Grab"] = {
452858,
452875,
452877,
},
["Corpse Catcher [DNT]"] = {
452861,
452864,
},
["Tinkers"] = {
452863,
},
["[DNT] Honey Barrel Spawn Conditional Visuals"] = {
452866,
},
["Earthen Delivery Drill"] = {
452944,
452948,
452949,
},
["[DNT] Workshop Area Trigger"] = {
452873,
},
["[DNT] Machine Console Explosion"] = {
452874,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Absorb Increment"] = {
452876,
},
["[DNT] Dead Dragon Visual"] = {
452879,
},
["[DNT] Puppet"] = {
452885,
},
["[DNT] murroch inkeeper movekit replacement"] = {
452889,
},
["[DNT] Puppet Strings"] = {
452892,
452908,
455442,
},
["[DNT] Cosmetic - Nerubian Carriage Reins to Beetle"] = {
452893,
},
["Demonic Tactics"] = {
452894,
},
["[DNT] Player Vehicle for Mole"] = {
452899,
},
["Complete Objectives [DNT]"] = {
452901,
1303867,
},
["Swift Artifice"] = {
452902,
},
["[DNT]Bugs Be Upon Ye"] = {
452906,
},
["Crushing Jaws"] = {
452910,
},
["Affectionate"] = {
452911,
452931,
},
["Lamplighter's Protection"] = {
452915,
452918,
},
["[DNT] Cosmetic - Purple Web Beam"] = {
452925,
},
["[DNT]Achievement Tracker"] = {
452935,
1246717,
1272859,
},
["Triangulation Matrix"] = {
452940,
},
["11.0 Delves - Kobold - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
452942,
},
["11.0 Delves - Kobold - NPCs Interact - Ad on Aura - Roar and Cower (Hufton)"] = {
452950,
},
["[DNT] Boss Golem Cosmetic"] = {
452951,
},
["[DNT] Murroch inkeeper ping"] = {
452952,
},
["Webbing [DNT]"] = {
452964,
},
["[DNT] Ogre Warlock Channel"] = {
452973,
},
["[DNT] AOE Cower"] = {
452974,
452975,
},
["Fury of the Roots"] = {
452977,
452983,
453031,
453106,
453368,
453415,
},
["[DNT] Corrupted Egg Periodic Aura"] = {
452979,
},
["[DNT] Lisky and Skorthuz walk off (SRO)"] = {
452984,
},
["[DNT]Void Beam Channel"] = {
452991,
},
["Call R-K-MEDES!"] = {
452995,
},
["[DNT] Web Orb"] = {
452996,
},
["Energized Familiar"] = {
452997,
},
["[DNT] Lihtgat Eating"] = {
453006,
},
["Nerubian Swarmer - Carry Spool [DNT]"] = {
453008,
},
["[DNT] Murroch repair dialogue 1"] = {
453011,
},
["[DNT] Energy Reading Override"] = {
453023,
},
["[DNT]  Energy Reading Area Trigger Aura"] = {
453026,
},
["Constrained Rage"] = {
453027,
},
["Volatile Agony"] = {
453034,
},
["Conductive Pursuit"] = {
453041,
},
["Clearing..."] = {
453047,
},
["[DNT] Mist Channel"] = {
453058,
},
["[DNT] Summon Cogwalker"] = {
453060,
},
["[DNT] Maintain Cogwalker Summon"] = {
453061,
},
["Void-tinged Slam"] = {
453062,
},
["Bandana [DNT]"] = {
453065,
},
["Empowered Unstable Affliction"] = {
453070,
453077,
},
["Knockback + 3 sec stun [DNT]"] = {
453078,
},
["Improved Shadow Bolt"] = {
453080,
},
["Relinquished"] = {
453083,
},
["Expel Ooze"] = {
453084,
},
["Summon Balloon [DNT]"] = {
453089,
453111,
453312,
460186,
460188,
460189,
},
["[DNT] Cosmetic - Ascended Nerubian Eating Leech"] = {
453104,
},
["Summoner's Embrace"] = {
453105,
},
["Jagged Rock"] = {
453121,
},
["[DNT] Puppetmaster Web Beam"] = {
453127,
},
["Kobyss Puzzle (DNT)"] = {
453128,
},
["Lob Glob"] = {
453129,
453130,
473918,
473921,
473923,
473933,
},
["Rewards Cutoff"] = {
453132,
},
["[DNT] Fury of N'Zoth"] = {
453133,
453186,
},
["[DNT] Q03 Draenei Conversation"] = {
453134,
},
["Wrapped Spool"] = {
453135,
1232286,
},
["[DNT] Q03 Goblin Conversation"] = {
453136,
},
["[DNT] Q03 Human Conversation"] = {
453137,
},
["[DNT] Q03 Orc Conversation"] = {
453138,
},
["Cancel Puzzle (DNT)"] = {
453139,
462932,
1216663,
},
["[DNT] murroch saurolisk ping area"] = {
453143,
},
["[DNT] Cogwalker Anim Replacement"] = {
453148,
},
["Gossamer Webbing"] = {
453149,
},
["[DNT] Cogwalker Mount Anim Replacement"] = {
453150,
},
["[DNT] Cogwalker Anim Replacement Auras"] = {
453151,
},
["Cool Glasses"] = {
453155,
},
["Cunning Cruelty"] = {
453172,
},
["Jump Defense Point"] = {
453178,
},
["Contribute Wax"] = {
453180,
},
["[DNT]Smokey Soil"] = {
453181,
},
["Fracturing Crags"] = {
453187,
453188,
453190,
453192,
},
["Necro Warning (DNT)"] = {
453197,
},
["[DNT] Q04 Beckon Conversation"] = {
453201,
},
["Crush Windpipe"] = {
453202,
453203,
453262,
},
["[DNT] Cindering Wounds"] = {
453204,
},
["[DNT] Player Can Move Through Cave Door"] = {
453238,
},
["Root Renewal"] = {
453242,
453252,
},
["Ride [DNT]"] = {
453256,
459719,
},
["[DNT] Fog Beast Effect"] = {
453269,
},
["Trungally Spore Bomb"] = {
453291,
},
["Personal Phase Aura [DNT]"] = {
453276,
},
["Arathor Courier's Satchel"] = {
453281,
},
["Captain of the Sureki"] = {
453287,
453288,
},
["[DNT] Wicklighter Stand anim change"] = {
453296,
},
["Engaging Return Protocols"] = {
453299,
},
["Summon Cogwalker"] = {
453300,
453301,
},
["Tied Up (DNT)"] = {
453308,
},
["Silkent Shot"] = {
453309,
},
["Bountiful!"] = {
453315,
},
["Ejected From City"] = {
453316,
453351,
453819,
459043,
459044,
},
["Webbed Up"] = {
453317,
453318,
453349,
453818,
459041,
},
["Nerubian Swarmer - Carry Scroll [DNT]"] = {
453322,
},
["Abandoned Loot"] = {
453325,
},
["[DNT] Arbauch's Ward Visual"] = {
453347,
},
["Web Visuals Despawn [DNT]"] = {
453361,
},
["Clear Web Cocoon [DNT]"] = {
453363,
},
["Clear Web Visuals [DNT]"] = {
453364,
},
["Web Eject [DNT]"] = {
453365,
},
["Achievement Listener"] = {
453370,
},
["Shut Down Personal Phase [DNT]"] = {
453379,
},
["Erosion-Polished Slate"] = {
453381,
},
["Memory of Thorns"] = {
453386,
453559,
},
["[DNT] Ping Cogwalker - Walkoff"] = {
453389,
},
["Eradicator's Mark"] = {
453391,
454666,
},
["[DNT] Tending the Bar"] = {
453397,
},
["Memory of a Frenzied Battle"] = {
453401,
453410,
},
["[DNT] Final Vanishing Stalker Slain"] = {
453402,
},
["Whirling Fire"] = {
453405,
},
["Whirling Water"] = {
453407,
465843,
},
["Whirling Air"] = {
453409,
},
["Launch Quest - The Dragon Isles Await [DNT]"] = {
453412,
453519,
465294,
465296,
},
["Finalize Dish [DNT]"] = {
453414,
},
["Pulling weeds..."] = {
453417,
},
["Shut Down set Ping Aura [DNT]"] = {
453421,
},
["Check for Players [DNT]"] = {
453422,
},
["[DNT] Scenario - Send Event - Progress Increment 3"] = {
453423,
},
["Feeling the Side Effects"] = {
453425,
453427,
},
["Mean Streak"] = {
453428,
},
["Volatile Ooze"] = {
453429,
453431,
},
["Nerubian Priest - Hold Scroll [DNT]"] = {
453434,
},
["Goblin Ice Mine"] = {
453436,
453438,
},
["Unstable Presence"] = {
453439,
},
["[DNT]Dummy Test"] = {
453446,
},
["Vanguard of Justice"] = {
453451,
},
["Edge Case"] = {
453457,
},
["Recently Punished"] = {
453463,
},
["Summon Rook [DNT]"] = {
453470,
},
["Speak to Shipwright [DNT]"] = {
453476,
},
["Remove Cocoon [DNT]"] = {
453479,
},
["[DNT] Summon Mineral Elemental"] = {
453480,
},
["Gone with the Wind"] = {
453481,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
453483,
},
["Memory of Sustained Life"] = {
453485,
453486,
453557,
},
["Memory of Cheated Death"] = {
453555,
},
["Car Phone"] = {
453491,
},
["Deathstalker"] = {
453494,
},
["[DNT] Questline Complete Send Event"] = {
453500,
},
["Shroom Destroyed (DNT)"] = {
453502,
},
["11.0 Delves - Nerubian - Submerge and Emerge (Hufton)"] = {
453504,
},
["Sureki Shockwaves"] = {
453507,
453509,
},
["Decay Swirl"] = {
453511,
453514,
},
["[DNT] Summon Alternative Vignette Stalker"] = {
453515,
},
["[DNT] Start Scenario - Silithus"] = {
453516,
},
["Radiant Chord Toy"] = {
453517,
},
["Shadowcaster"] = {
453518,
},
["[DNT] Scenario - Send Event - Mid Boss Kill Credit"] = {
453520,
},
["Bloodletting Rend"] = {
453551,
},
["Memory of Frenzied Battle"] = {
453552,
},
["Dyed Royal Purple"] = {
453558,
},
["Dyed Carmine Red"] = {
453561,
},
["Dyed Arsenic Green"] = {
453566,
},
["Pact of the Ered'ruin"] = {
453568,
},
["[PH] Erupting Protection Seal"] = {
453569,
},
["[PH] Arathor Armor Patch"] = {
453570,
},
["[PH] Crystal Gazer's Gauntlets"] = {
453571,
},
["Beledar's Blessing"] = {
453572,
466608,
466612,
},
["[PH] Avoiding Grasp"] = {
453574,
},
["[PH] Entangled Claymore"] = {
453576,
},
["[DNT] Get POI Bunnies"] = {
453578,
},
["Scrape"] = {
453580,
},
["Blood Walking"] = {
453595,
},
["[DNT] The Black Blood Power Bar Color"] = {
453596,
},
["Draw!"] = {
453597,
},
["Arcane Debilitation"] = {
453598,
},
["Aether Attunement"] = {
453600,
453602,
1243307,
},
["Ping Victory (DNT)"] = {
453603,
},
["Munchies"] = {
453604,
},
["Extermination Protocol"] = {
453611,
453612,
},
["Monk Windwalker 11.0 Class Set 4pc"] = {
454505,
},
["[DNT] Shortcut 1 Progress"] = {
453661,
},
["Evoker Augmentation 11.0 Class Set 4pc"] = {
456220,
456221,
},
["[DNT] Accepting Donations"] = {
453686,
},
["Absolute Murder"] = {
453687,
453693,
},
["Ferocity of F'harg"] = {
453704,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
453711,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
453712,
},
["[DNT] Bombing Run Drake Guard Tracking Aura"] = {
453725,
},
["Everburning Ignition"] = {
453727,
453762,
453764,
453765,
453796,
453797,
453836,
453837,
453838,
453839,
},
["Radiant Song"] = {
453731,
},
["Kelpsplosion"] = {
453745,
453749,
458788,
},
["Kick Salt"] = {
453739,
},
["Aerial Defense Orbs"] = {
453742,
453743,
453750,
453756,
},
["Quickwick Quick Candle Kit"] = {
453753,
},
["Kill Credit: Kick Salt"] = {
453775,
},
["[DNT] Nerubian Carry Food Tray 01"] = {
453794,
},
["Gathering Tools"] = {
453812,
463323,
},
["Concealed Chaos Component"] = {
453817,
455326,
},
["[DNT] Cruisin' for a Bruisin'"] = {
453815,
453816,
453831,
},
["Royal Thread"] = {
453825,
},
["Concealed Chaos Cooldown"] = {
453823,
},
["Awakening Calling"] = {
453840,
453841,
},
["Abort Conversations [DNT]"] = {
453842,
469374,
},
["Periodic Webbing Aura [DNT]"] = {
453853,
},
["Mountain Jump"] = {
453854,
453855,
},
["Ocean's Reckoning"] = {
453863,
},
["[DNT] Donating Aura"] = {
453866,
},
["Trade Inspector"] = {
453873,
},
["Regurgitate Souls"] = {
453875,
453882,
453892,
453965,
},
["Militant Green"] = {
453878,
453879,
},
["Cinderbrew Reserve"] = {
453877,
453971,
},
["[DNT] Alhainr Flower Aura"] = {
453881,
454604,
},
["Cancel Ribbon Spell Override Aura [DNT]"] = {
453886,
},
["Silkspin"] = {
453888,
453889,
},
["[DNT] Alhainr Ghost Effect"] = {
453890,
},
["Informing"] = {
453893,
},
["Midnight Purple"] = {
453894,
},
["[DNT] REMOVE Donating Aura"] = {
453895,
},
["Haranir Transform"] = {
453896,
456427,
468982,
474041,
},
["Sporesong"] = {
453897,
453945,
453946,
454417,
454597,
1222734,
1222738,
},
["See Harronir Transformed Phase"] = {
453903,
},
["[DNT] Tornado"] = {
453904,
},
["Huge Foot Kick"] = {
453906,
},
["Demonic Brutality"] = {
453908,
},
["Port to Zandalar [DNT]"] = {
453914,
462349,
},
["Port to Depot [DNT]"] = {
453915,
462345,
},
["Cosmic Infusion"] = {
453920,
1234571,
},
["Sovereign Finery Chest"] = {
455871,
},
["[DNT] Shortcut 1 Activation"] = {
453928,
},
["Adventurer's Warbound Battlegear Drop"] = {
453929,
},
["Superstar"] = {
453932,
},
["Purchaseable Restored Coffer Key"] = {
453933,
467093,
1224304,
},
["Discounted Restored Coffer Key"] = {
453934,
467087,
},
["Hatching..."] = {
453937,
},
["Web Shackled"] = {
453941,
},
["Resonance Crystal Lump"] = {
453963,
467198,
},
["Warmother's Cry"] = {
453967,
},
["Sanguine Rage"] = {
453972,
},
["[DNT]Shadow Visual"] = {
453973,
},
["Web Beam - Guard to Prisoners[DNT]"] = {
453974,
},
["Bubble Visual [DNT]"] = {
453975,
},
["Summon D.O.G.G.O."] = {
453977,
},
["D.O.G.G.O."] = {
453978,
453979,
453988,
},
["Mass Summon Cuddles"] = {
453980,
},
["[DNT] Alhainr Nature Dissolve"] = {
453982,
},
["[DNT] Stomp Slime"] = {
453991,
},
["[DNT] Despawn Summoned Spores"] = {
453992,
},
["Recently Dosed"] = {
453996,
},
["Alhainr's Grasp"] = {
453998,
},
["Sleepy D.O.G.G.O."] = {
454005,
},
["Boiling Lava"] = {
454013,
454215,
},
["[DNT] Faerin Sheathe"] = {
454018,
},
["[DNT] Nature Dissolve Out + Transform Invis Stalker"] = {
454031,
},
["Special Assignment Unlocked"] = {
454041,
468772,
1240182,
1258416,
1271554,
1277255,
1278022,
1289808,
},
["Barrel Collected [DNT]"] = {
454045,
},
["Tunnel Collapsed [DNT]"] = {
454046,
},
["Generic Ride Aura Seat 1 (DNT)"] = {
454048,
},
["Luch Convo (DNT)"] = {
454054,
},
["Hearty Refreshment"] = {
454094,
454096,
462660,
1233769,
1233770,
1305159,
},
["Hearty Well Fed"] = {
454188,
462180,
462181,
462182,
462183,
462184,
462185,
462186,
462187,
462188,
462189,
462190,
462191,
462192,
462193,
462194,
462195,
462196,
462197,
462198,
462199,
462200,
462201,
462202,
462203,
462204,
462205,
462206,
462207,
462208,
462209,
462210,
1232076,
1232078,
1232080,
1232082,
1233703,
1233704,
1233705,
1233706,
1233707,
1233708,
1233709,
1233710,
1233711,
1233712,
1233713,
1233714,
1233715,
1233716,
1233717,
1233718,
1233719,
1233720,
1233721,
1233722,
1233723,
1233724,
1233725,
1233726,
1233727,
1233728,
1233729,
1233730,
1233731,
1233732,
1233733,
1284641,
1284642,
1284643,
1284644,
1284647,
1284648,
1284649,
1284650,
1285644,
1305150,
1305153,
1305155,
1305157,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Force Choke and Strangle (Hufton)"] = {
454190,
},
["Muck Charge"] = {
454198,
454201,
454205,
454206,
454212,
454213,
454304,
},
["Cosmetic - Frozen Anim Book Read"] = {
454218,
},
["Teach Engineering Schematic (DNT)"] = {
454222,
454223,
454224,
454225,
454226,
454227,
454228,
454229,
454230,
454231,
454232,
454233,
454234,
454235,
454236,
454237,
454238,
454239,
454240,
454241,
454242,
454243,
454244,
454245,
454246,
454247,
454248,
454249,
454250,
454251,
454252,
454253,
454254,
454255,
454256,
454257,
454258,
454259,
454260,
454261,
454262,
454263,
454264,
454265,
454266,
454267,
454268,
454269,
454270,
454271,
454272,
454273,
454274,
454275,
454276,
454277,
454278,
454279,
454280,
454281,
459300,
461726,
},
["Tempted Fate"] = {
454286,
},
["[DNT] Cosmetic - Desaturate, Vertex (HCR)"] = {
454302,
},
["[DNT] Force Summoner to Cast Radiant Crystal"] = {
454303,
},
["[DNT] Clear"] = {
454306,
},
["[DNT]Check Aura"] = {
454307,
},
["Hold Chest"] = {
454309,
},
["Barbed Webs"] = {
454311,
},
["[DNT] Thunderstorm Allowance"] = {
454313,
},
["Standing on the Tracks [DNT]"] = {
454315,
},
["Big Cat Whistle"] = {
454490,
},
["Bog Trap"] = {
454340,
454742,
},
["[PH]Aura >=75"] = {
454346,
},
["[PH]75>Aura >=50"] = {
454347,
},
["[PH]50>Aura >=25"] = {
454348,
},
["Radiant Glory"] = {
454353,
458359,
462048,
},
["Searing Sludge"] = {
454374,
},
["Improved Malefic Rapture"] = {
454378,
},
["Thundering Crash"] = {
454383,
454384,
454386,
},
["Exquisite Weavercloth Bolt"] = {
454397,
},
["Jump to Platform"] = {
454402,
},
["Unga"] = {
454403,
454415,
454420,
454458,
},
["Click Spider Silk Grub"] = {
454406,
},
["[DNT] 11.0 Z5 - Cosmetic - 11GFX_Web_BuffChest_State"] = {
454407,
},
["Create Hand"] = {
454409,
},
["Create Head"] = {
454410,
},
["Create Waist"] = {
454413,
},
["Create Wrist"] = {
454414,
},
["Grub fear aura [DNT]"] = {
454416,
454418,
},
["Deal Fate"] = {
454419,
454421,
},
["The Severed Satchel"] = {
454431,
},
["Inexorable March"] = {
454432,
},
["Death's Arrival"] = {
454433,
457333,
457343,
},
["Destiny Defined"] = {
454435,
},
["Becoming an Algari Angler"] = {
454441,
},
["Fishing Skill and You"] = {
454442,
},
["Quiet River Bass"] = {
454443,
},
["[DNT] WTF Storm"] = {
454444,
},
["[DNT] Droghun Cosmetic Cast"] = {
454449,
},
["[DNT] Highlight"] = {
454452,
1297325,
},
["[DNT] Clear the Bar"] = {
454456,
454459,
},
["[DNT] Gather Fuel Complete Credit"] = {
454460,
},
["Complete Event for Linked Quests [DNT]"] = {
454461,
469203,
},
["Flight Master (DNT)"] = {
454470,
},
["Airship: Wings 05 - Lantern Wing"] = {
454473,
},
["Airship: Back 02 - Multi-Exhaust"] = {
454474,
},
["Airship: Front 05 - Lantern"] = {
454475,
},
["Airship: Top 03 - Zeppelin"] = {
454476,
},
["Skardyn Jump - Rear Chasm 01 [DNT]"] = {
454477,
},
["Airship: Body Color 01 - Brown"] = {
454478,
},
["Skardyn Jump - Rear Chasm 02 [DNT]"] = {
454479,
},
["Rain of the Crusade"] = {
454481,
454486,
454487,
},
["[DNT] Wardstone Death"] = {
454482,
},
["One With the Wind"] = {
454484,
},
["Tiger Strikes"] = {
454485,
},
["Twilight-Spiced Grouper"] = {
454497,
455542,
},
["Tiger's Ferocity"] = {
454502,
454508,
},
["Malformed Sundering"] = {
454521,
},
["[DNT] Skardyn Kill Counter"] = {
454532,
456837,
},
["Theater Troupe: CANCEL OPT-IN Aura [DNT]"] = {
454538,
},
["Pile of Barrels VFX [DNT]"] = {
454540,
},
["Rubble Spawned [DNT]"] = {
454545,
},
["Improved Ciphers"] = {
454547,
},
["Improved Milling"] = {
454548,
},
["Improved Inks"] = {
454549,
},
["Improved Contracts"] = {
454550,
},
["Improved Missives"] = {
454551,
},
["Improved Vantus Runes"] = {
454552,
},
["Amateur Actor's Chest"] = {
454553,
},
["Novice Actor's Chest"] = {
454554,
},
["Expert Actor's Chest"] = {
454555,
},
["Kissing"] = {
454567,
},
["Throw Goblet"] = {
454572,
454573,
},
["Throw Tapestry"] = {
454574,
454575,
},
["Waxbeard Charge No Provoke [DNT]"] = {
454581,
},
["Skiff Flight"] = {
454582,
},
["[DNT] Choice Complete Credit"] = {
454590,
463432,
},
["Devouring Pursuit"] = {
454596,
454598,
454599,
},
["Carrying Oil Barrel"] = {
454601,
},
["Template Aura Fixer"] = {
454603,
},
["Kill Passenger [DNT]"] = {
454607,
},
["[DNT] Dead Shredder Flower Cosmetc"] = {
454608,
454623,
454624,
},
["Mechanical Failure"] = {
454614,
454644,
},
["Blade Rhapsody"] = {
454628,
454665,
},
["Toggle Scrap Magnet"] = {
454631,
},
["Flag Tracking  Quest [DNT]"] = {
454635,
},
["Noon"] = {
454637,
},
["Devouring Chorus"] = {
454638,
},
["[DNT] Dead Shredder Flower Cosmetic"] = {
454640,
},
["[DNT] Question 1 Icon Highlight"] = {
454641,
},
["[DNT] Question 2 Icon Highlight"] = {
454642,
},
["[DNT] Question 3 Icon Highlight"] = {
454645,
},
["VFX - Pile of Barrels Explosion [DNT]"] = {
454646,
},
["[DNT] remove highlight auras"] = {
454648,
},
["VFX - Rocks Falling [DNT]"] = {
454651,
},
["Barrel Explosion [DNT]"] = {
454652,
},
["Show Blast Radius"] = {
454654,
1232886,
1263829,
},
["[DNT] Alpha 12 Percent"] = {
454655,
},
["[DNT] Alpha 24 Percent"] = {
454656,
},
["[DNT] Alpha 36 Percent"] = {
454657,
},
["[DNT] Alpha 48 Percent"] = {
454658,
},
["[DNT] Alpha 60 Percent"] = {
454659,
},
["[DNT] Alpha 72 Percent"] = {
454660,
},
["[DNT] Alpha 84 Percent"] = {
454661,
},
["[DNT] Alpha 96 Percent"] = {
454662,
},
["[DNT] Summon Alhainr Ghost on Loot"] = {
454672,
},
["Skardyn Jump - Through Camp 02 [DNT]"] = {
454674,
},
["Skardyn Jump - Through Camp 01 [DNT]"] = {
454676,
},
["<DNT> Arrow"] = {
454681,
455475,
},
["Oration"] = {
454689,
},
["Teleport to Ground Floor [DNT]"] = {
454692,
},
["Rise From Ash"] = {
454693,
},
["[DNT] Alpha 0 Percent"] = {
454695,
},
["[DNT] Ping Spawngroup"] = {
454696,
1256511,
1290356,
},
["Spinning Webs"] = {
454700,
454722,
454751,
},
["Hardened Crust"] = {
454705,
},
["[DNT] Idle Check"] = {
454712,
456978,
457009,
},
["[DNT] Kill Me Ping"] = {
454723,
},
["Lynx Holding Meat"] = {
454727,
},
["Zoomies"] = {
454729,
454732,
454736,
458133,
},
["[DNT] Cosmetic - Nerubian Carry Food Tray 04"] = {
454739,
},
["Friendly Size"] = {
454740,
},
["Distributing ticket"] = {
454743,
},
["Emberstorm"] = {
454744,
},
["[DNT] Cosmetic - Nerubian Carry Food Cocktails"] = {
454745,
},
["Whoopsie Bite"] = {
454764,
},
["Teleport to the Archives (MA)"] = {
454773,
},
["Soulfuse"] = {
454774,
},
["Teleport Back to Dornogal (MA)"] = {
454775,
},
["[DNT] Cosmetic - Nerubian Mechanic - Suspension Web - Beam - 30' Range"] = {
454777,
},
["[DNT] Hallowfall Crystal Inverse Sound Squisher"] = {
454779,
},
["Powered Up (DNT)"] = {
454781,
1217854,
},
["Stomping Shoes (DNT)"] = {
454784,
},
["Lightning Sheath"] = {
454792,
},
["Free Lamplighter from Webs [DNT]"] = {
454797,
},
["Flickering Flame Holder"] = {
454954,
454961,
},
["[DNT] Alhainr Summon Flowers"] = {
454805,
},
["[DNT] Alhainr Flower Aura - Targeting"] = {
454806,
},
["[DNT] Throw Mole"] = {
454811,
},
["[DNT] Mole Bite Cosmetic"] = {
454812,
},
["Vine Beam [DNT]"] = {
454814,
},
["Hammer of Opportunity"] = {
454817,
454849,
454850,
454852,
},
["Swarm of Beetles"] = {
454818,
},
["Stone Beam [DNT]"] = {
454819,
},
["[DNT] Mole Rides Player"] = {
454820,
},
["Subduing Grasp"] = {
454822,
454824,
},
["Vicious Nibbling"] = {
454825,
},
["[DNT] Kick Out Blocker Aura"] = {
454827,
},
["[DNT] Ping Mole Trap"] = {
454828,
},
["[DNT] Mole Trap Area Trigger"] = {
454829,
},
["Baron Braunpyke Start Energy"] = {
454834,
},
["[DNT] Mole Rider Count"] = {
454836,
},
["Infectious Claws"] = {
454840,
454841,
},
["Null Magic"] = {
454842,
},
["[DNT] Decrement Mole Count on Creator"] = {
454846,
},
["Vestigial Shell"] = {
454851,
},
["[DNT] Beekeeper Room Audio Aura"] = {
454853,
},
["Title Card [DNT]"] = {
454855,
},
["[DNT] Cancel Vicious Nibbling"] = {
454856,
},
["Vivacity"] = {
454859,
},
["Scorching Beam"] = {
454861,
},
["Vivacity of Fire"] = {
454862,
},
["Earthen Skewers"] = {
454864,
454870,
},
["Create Key [DNT]"] = {
454869,
},
["<DNT> Cancel Arrow 1"] = {
454874,
},
["Takt'ik-al Webbing"] = {
454876,
},
["Glyph of Jab"] = {
454885,
468603,
},
["Takt'ik Slash"] = {
454888,
},
["Raise Hand"] = {
454895,
454896,
454898,
},
["Tesla Tower"] = {
454899,
},
["Sundered Wrath"] = {
454902,
454903,
454904,
454906,
},
["Carrying Tesla Coil"] = {
454908,
},
["Deploy Tesla Coil"] = {
454909,
},
["[DNT] Mole Nibble Effect"] = {
454913,
},
["[DNT] Remove Items 01"] = {
454914,
},
["[DNT] Remove Items 02"] = {
454915,
},
["[DNT] Remove Items 03"] = {
454916,
},
["[DNT] Low Harmony"] = {
454918,
},
["Tiger's Strength"] = {
454943,
},
["Web-Vandal's Spinning Wheel"] = {
454956,
},
["Skewer Flesh"] = {
454951,
},
["Kill Credit: Tap List [DNT]"] = {
454952,
},
["Rumble - Sound"] = {
454955,
},
["Fell Prey"] = {
454957,
},
["Spawn Shadow Reward [DNT]"] = {
454958,
454959,
},
["Rumble - Sound + Visual"] = {
454960,
},
["Harmonic Note"] = {
454963,
454966,
458031,
458063,
458064,
},
["Greater Harmonic Note"] = {
454964,
454971,
},
["A One-Earthen Show"] = {
454967,
},
["Center Stage"] = {
454968,
},
["Memory of the Monastery"] = {
454969,
454970,
},
["[DNT] Lightspark Report Choice"] = {
454972,
},
["Spoken to (DNT)"] = {
454973,
},
["Mushroom (DNT)"] = {
454974,
},
["Vivacity of Shadow"] = {
454975,
},
["Vivacity of Nature"] = {
454976,
},
["Vivacity of Frost"] = {
454977,
},
["Vivacity of Light"] = {
454978,
},
["Vivacity of Arcane"] = {
454979,
},
["Vivacity of Force"] = {
454980,
},
["Vivacity of the Faire"] = {
454982,
},
["Arcane Reach"] = {
454983,
},
["Summon Derill [DNT]"] = {
454984,
},
["Maintain Summon: Derill [DNT]"] = {
454985,
},
["[DNT] 11.0 Z1 - Giant Robot - Scorching Beam - 1 (RPS)"] = {
454992,
},
["[DNT] Surge Forward Hint"] = {
454993,
},
["[DNT] Whirling Surge Hint"] = {
454996,
},
["Guardian's Tenacity"] = {
455011,
},
["<DNT> Marker"] = {
455014,
},
["[DNT] Scorching Beam Aura"] = {
455015,
},
["Wicked Dive"] = {
455016,
455027,
463272,
463274,
1309655,
1309701,
1309704,
},
["Cancel Auras By Label"] = {
455017,
},
["[DNT] Force Cast Auras"] = {
455018,
},
["WoW's Anniversary"] = {
455020,
},
["[DNT] Q03a/b/c - Quest Accept Conversation"] = {
455024,
},
["Ensnaring Net"] = {
455026,
455032,
},
["Despawn Summon"] = {
455030,
470536,
},
["Darkness from Light"] = {
455033,
},
["Summon Prickles"] = {
455035,
455036,
},
["Summon Fluffy"] = {
455037,
455038,
},
["Summon Twinkle"] = {
455039,
455040,
},
["Summon Gustavo"] = {
455041,
455042,
},
["Strike At Dawn"] = {
455043,
},
["Pickup Flag"] = {
455045,
},
["Blessings of the Bronze Dragonflight"] = {
455050,
465631,
},
["Start Job"] = {
455055,
460809,
},
["Eat Grub Achievement Aura [DNT]"] = {
455063,
},
["Knitty Naggy"] = {
455065,
},
["Ping Caterpillar [DNT]"] = {
455067,
},
["Power of the Forest"] = {
455070,
},
["Rapid Injection"] = {
455072,
},
["Infested with Spores"] = {
455073,
},
["Festerbloom Call [DNT]"] = {
455074,
},
["Free Pets [DNT]"] = {
455076,
},
["Scarab Lord's Perseverance"] = {
455080,
},
["Black Ox Adept"] = {
455079,
},
["Heightened Guard"] = {
455081,
},
["[DNT] Fog collector canceled warning"] = {
455082,
},
["Shattershell Scarab Energize"] = {
455083,
},
["Portal NPC appearance - BC"] = {
455087,
455106,
},
["[DNT] Golf Ball + Arrows"] = {
455095,
},
["Light Halo"] = {
455100,
},
["Crushing Waves"] = {
455102,
455133,
},
["Portal NPC appearance - DF"] = {
455103,
},
["Portal NPC appearance - WoD"] = {
455105,
},
["Mote of Energy"] = {
455107,
},
["[DNT] Goblin Mole Cosmetic"] = {
455109,
},
["Portal NPC appearance - MoP"] = {
455112,
},
["Portal NPC appearance - Legion"] = {
455113,
},
["Portal NPC appearance - BFA"] = {
455114,
},
["Portal NPC appearance - SL"] = {
455115,
},
["[DNT] Goblin Summon Mole Passenger"] = {
455118,
},
["Dark Tide"] = {
455120,
455125,
455127,
455128,
455275,
},
["Permafrost Lances"] = {
460590,
},
["Shadowheart"] = {
455131,
},
["Menacing Magus"] = {
455135,
},
["[DNT]Truffle Scented"] = {
455142,
},
["Acrobatic Strikes"] = {
455143,
455144,
},
["[DNT] Collect Page"] = {
455145,
},
["Adopt Marbleheart Ramolith"] = {
455146,
},
["Restarting the Console"] = {
455149,
},
["(DNT) Puzzle Solved, Credit"] = {
455150,
},
["Vicious Crunch"] = {
455153,
},
["[DNT]Energize Purple"] = {
455154,
},
["Call Brood"] = {
455158,
455164,
},
["Night Haze"] = {
455159,
},
["[DNT] Page Visual"] = {
455160,
},
["[DNT]Energize"] = {
455161,
460175,
1216506,
1216984,
1263535,
1283128,
},
["[DNT] EPE RTC"] = {
455165,
},
["Underworld Guide"] = {
455171,
455172,
},
["[DNT]Energize Start"] = {
455173,
460179,
1216507,
1216983,
},
["Annihilation Barrage"] = {
455188,
455196,
},
["[DNT] Necropolis Visuals"] = {
455189,
456857,
},
["Deathbud"] = {
455190,
455192,
455230,
455231,
},
["[DNT] Thick Fog Aura"] = {
455193,
},
["Look At Me! (DNT)"] = {
455194,
},
["Mind Slurped"] = {
455197,
455283,
},
["[DNT] Antifogmatic Override Aura"] = {
455200,
},
["Mine Crush"] = {
455202,
455203,
},
["Advert Follow"] = {
455205,
},
["Dismounting Surge"] = {
455207,
},
["Poison Trap (DNT)"] = {
455210,
},
["Feeding Snack"] = {
455215,
},
["Tainted Waters"] = {
455219,
},
["[DNT] Tidal Guardian Lightning Cosmetic"] = {
455224,
},
["Crystals"] = {
455225,
455226,
},
["[DNT] Suspicious Rock Rumble"] = {
455240,
},
["The Storm Peaks"] = {
455241,
},
["Dragonblight - Lumber - Scenario Aura [DNT]"] = {
455243,
},
["Mod Speed 500%"] = {
455244,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Dyed Silk Spool - Random Color"] = {
455246,
},
["Carrying Suspiciously Light Lumber"] = {
455247,
},
["Lumber Swing"] = {
455248,
},
["[DNT] Big Arrows"] = {
455254,
},
["Stormheim"] = {
455257,
},
["Val'sharah"] = {
455258,
},
["Tiragarde Sound"] = {
455259,
472122,
},
["Sporefield"] = {
455260,
455278,
455298,
},
["Drustvar"] = {
455261,
1262217,
},
["Stormsong Valley"] = {
455262,
},
["Revendreth"] = {
455264,
},
["Ardenweald"] = {
455265,
},
["Zereth Mortis"] = {
455266,
},
["[DNT] Cask-cruncher Landing Knockback"] = {
455270,
},
["Ohn'ahran Plains"] = {
455271,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Spool04"] = {
455276,
},
["[DNT] Spook Eagles - Ping Spell"] = {
455280,
},
["[DNT] Cask-cruncher Leap"] = {
455282,
},
["[DNT] High Jump"] = {
455285,
455286,
1217543,
},
["Sweet Eclipse"] = {
455290,
455297,
455541,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 02"] = {
455292,
},
["Total Healing Done"] = {
455294,
},
["Depositing..."] = {
455295,
455303,
},
["Total Damage Done"] = {
455296,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn06"] = {
455299,
},
["[DNT]Remove Potion Overrides"] = {
455300,
},
["Personal Healing Done to Icarus"] = {
455306,
},
["[DNT] Cogwalker Projection pt 2"] = {
455309,
},
["[DNT] Q01 - Abandon Cover Spell"] = {
455311,
},
["Personal Damage Done to Icarus"] = {
455312,
},
["Revitalizing Poison"] = {
455313,
},
["[DNT] Cogwalker Projection pt 1"] = {
455319,
},
["Until Canceled Uber DoT"] = {
455320,
},
["Lumber Hit"] = {
455321,
},
["[DNT] Q03a/b - Accept Spell"] = {
455324,
},
["Darkstem Stew"] = {
455325,
455331,
},
["Revealed Chaos Mine"] = {
455327,
},
["Delver's Determination"] = {
455329,
1249691,
},
["Silverbrook Curse"] = {
455330,
},
["Barreling Through!"] = {
455333,
},
["Uppies!"] = {
455336,
455342,
455343,
},
["Pick Pocket: Bubbling Wax"] = {
455337,
},
["Interact 2 [DNT]"] = {
455341,
},
["Total Healing Done to Icarus"] = {
455347,
},
["Total Damage Done to Icarus"] = {
455348,
},
["Interact 1 [DNT]"] = {
455349,
},
["Serrated Bone Spikes"] = {
455352,
},
["Summon Elusive Razormouth Steelhide"] = {
455353,
},
["[DNT] Holding Bell"] = {
455356,
},
["Nx's Shadow"] = {
455361,
455364,
},
["Queen's Proclamation"] = {
455363,
},
["[DNT] Time Extra Action"] = {
455379,
455381,
455382,
},
["Sprocket Punch"] = {
455380,
},
["Pheromone Clouds"] = {
455385,
},
["Doomed Bidding"] = {
455386,
},
["Symbiosis"] = {
455534,
455535,
},
["Foul Infections"] = {
455396,
},
["Festering Scythe"] = {
455397,
458123,
459238,
1235165,
},
["Decomposition"] = {
455398,
458233,
},
["[DNT] Generic - RP - General Trigger: 32 - Area Trigger (ELM)"] = {
455405,
},
["11.0 Delves - Evolved Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
455407,
},
["Earthen Flag"] = {
455409,
},
["Blocker Aura 2 [DNT]"] = {
455410,
},
["Blocker Aura 1 [DNT]"] = {
455411,
1243377,
},
["Crystal Visual"] = {
455412,
},
["Atrophic Debasment"] = {
455598,
},
["[DNT] Tadpole Freed Counter"] = {
455418,
},
["Soothing..."] = {
455421,
},
["Freed Tadpoles"] = {
455422,
},
["[DNT] Test Mana-Tombs"] = {
455423,
},
["Summon Tadpoles"] = {
455425,
},
["Barrier Diffusion"] = {
455428,
},
["Harpoon Strike"] = {
455430,
},
["Harpoon Impact"] = {
455431,
1253047,
1293624,
1293638,
1293640,
1293643,
1293647,
},
["Candle Confidant"] = {
455445,
455448,
455453,
},
["Unstable Power Suit Core"] = {
455441,
455454,
455455,
455456,
},
["Restricted Targeting"] = {
455439,
},
["Mark of Shatug"] = {
455449,
},
["Mark of F'harg"] = {
455450,
},
["Lethal Preservation"] = {
455461,
455466,
},
["Siphoned Light"] = {
455468,
},
["[DNT] Pause Anim"] = {
455473,
455492,
},
["<DNT> Cancel Arrow 2"] = {
455477,
},
["<DNT> Cancel All Arrows"] = {
455478,
460837,
1233032,
},
["Overpowering Might"] = {
455483,
},
["Lethal Blows"] = {
455485,
},
["Gloom Slash"] = {
455489,
},
["Bloody Rampage"] = {
455490,
},
["Deep Thirst"] = {
455495,
},
["Delay Credit Trigger [DNT]"] = {
455497,
455498,
},
["Expert Strategist"] = {
455499,
},
["Brutal Follow-Up"] = {
455501,
},
["[DNT] Summon Wasp"] = {
455505,
},
["Dummy Ping Gossip [DNT]"] = {
455510,
},
["Lifeless Necrotic Relic"] = {
455511,
455512,
455514,
455516,
456699,
458279,
459092,
459093,
459094,
459095,
459096,
459097,
459098,
459099,
459100,
459101,
459102,
459103,
459104,
459105,
459106,
},
["Woven Dawn"] = {
455521,
455522,
457627,
},
["Woven Dusk"] = {
455523,
457628,
457630,
457655,
},
["Dawnweaving"] = {
455526,
455527,
},
["Duskweaving"] = {
455529,
455530,
},
["[DNT] Test Underbog"] = {
455540,
},
["Blossoming Delight"] = {
455544,
},
["[DNT] Shurrai Weapon"] = {
455547,
},
["[DNT] Shredder Launch"] = {
455550,
},
["[DNT] Ride Shredder"] = {
455556,
},
["[DNT] Ride Shredder - Aura"] = {
455557,
},
["Column of Wind"] = {
455558,
},
["Highly Explosive"] = {
455559,
455562,
455565,
455567,
470033,
},
["Earthrage"] = {
455564,
},
["Fiendish Oblation"] = {
455569,
},
["The Houndmaster's Gambit"] = {
455572,
455611,
},
["Top Hat"] = {
455574,
1305997,
},
["Blood Invocation"] = {
455576,
},
["[DNT] Catch a Ride - Ping Prospera"] = {
455582,
},
["Doom Eternal"] = {
455585,
},
["Alhainr's Skull"] = {
455591,
},
["Time Lost Relic"] = {
455597,
456659,
459067,
459068,
459071,
459072,
459075,
459076,
},
["[DNT] Scenario: Codex of Chromie Queue"] = {
455600,
},
["Relicblood of Zekvir"] = {
455601,
456682,
456684,
456685,
456686,
459134,
459135,
459136,
459137,
459138,
459140,
459141,
459142,
459143,
459144,
459146,
459147,
459148,
459149,
459150,
},
["Relic of Sentience"] = {
455602,
456708,
459108,
459109,
459112,
459113,
459116,
459117,
},
["Niffen's Aid"] = {
455606,
455612,
1242351,
1242354,
},
["[DNT] Shurrai Energy"] = {
455608,
},
["Crankshaft Assault"] = {
455613,
455644,
},
["Call Niffen (DNT)"] = {
455614,
},
["[DNT] Cosmetic - 11GFX Web Root State - Base"] = {
455616,
},
["Geezle Gigazap"] = {
455618,
},
["Triangulating"] = {
455620,
},
["[DNT] Triangulating VFX Small"] = {
455623,
},
["[DNT] Q01ab Accept Event"] = {
455624,
},
["[DNT] Triangulating VFX Large"] = {
455625,
},
["Show Cinderhoney [DNT]"] = {
455627,
},
["[DNT] Q06ab Accept Conversation"] = {
455628,
},
["[DNT] Q07ab Accept Conversation"] = {
455629,
},
["Rough Winds"] = {
455631,
},
["[DNT] Summon Triangulation Matrix"] = {
455633,
},
["[DNT] Triangulation Enemies Ping"] = {
455637,
},
["[DNT] Triangulation Enemies Aura"] = {
455638,
},
["Shroud of the Drowned"] = {
455639,
455642,
},
["[DNT] Widget Controller"] = {
455645,
},
["Unbothered and Moisturized"] = {
455646,
},
["Empowered Legion Strike"] = {
455647,
},
["Appropriate Stolen Skiff"] = {
455648,
455652,
},
["[DNT] Clean Up Q80566"] = {
455658,
},
["Riding Stolen Skiff"] = {
455659,
},
["Grasping Shadows"] = {
459541,
},
["History Finder"] = {
455665,
},
["[DNT] Cogwalker Close to Rubble Ping"] = {
455668,
},
["[DNT] Force Summoner to Ping Energy Reading Bunny"] = {
455672,
},
["[DNT] Ping Energy Reading Bunny + Cogwalker"] = {
455673,
},
["Scaling Skill Test (DNT)"] = {
455675,
},
["Assault From Below"] = {
455676,
455682,
},
["Curio"] = {
455680,
456522,
456525,
},
["Intuition"] = {
455681,
455683,
1223797,
1223798,
1223799,
},
["[DNT] Name Override: Dormant Golem"] = {
455685,
},
["Grant Kill Credit: History found (any) [DNT]"] = {
455687,
},
["Prof Gear Skill Bonus (DNT)"] = {
455704,
455705,
455717,
455755,
455758,
455761,
455765,
455774,
455777,
455788,
455790,
},
["Voidfield (DNT)"] = {
455792,
1218001,
},
["Enshrouding Darkness"] = {
455793,
},
["Whispers of The Silken Court"] = {
455794,
455796,
455798,
455807,
455811,
},
["[DNT] Void Dissolve + Transform Invis Stalker"] = {
455795,
},
["Cenarius' Might"] = {
455797,
455801,
},
["Call Rift"] = {
455809,
},
["Smash Cabbage"] = {
455812,
},
["Hold Bag [DNT]"] = {
455813,
1219444,
1253291,
},
["Harvest Cabbage"] = {
455815,
},
["Uncommon Treasure"] = {
455820,
455840,
},
["Rare Treasure"] = {
455826,
},
["Epic Treasure"] = {
455827,
},
["Algari Weaverline"] = {
455830,
455832,
456706,
},
["Give Severed Threads Rep [DNT]"] = {
455833,
},
["[DNT]Summon Neurbians"] = {
455834,
},
["Give Assembly of the Deeps Rep [DNT]"] = {
455835,
},
["Give Council of Dornogal Rep [DNT]"] = {
455836,
},
["Give Hallowfall Arathi Rep [DNT]"] = {
455837,
},
["[DNT]Unnamed Beetle Summon"] = {
455844,
},
["Truffle Digging with a Stagshell"] = {
455845,
},
["Battered and Bruised"] = {
455847,
},
["Mark of Paranoia"] = {
455849,
},
["Mark of Rage"] = {
455850,
},
["Unstable Formation"] = {
455854,
455856,
},
["Tiny Form"] = {
455874,
},
["Find The Cache"] = {
455882,
456056,
456063,
456066,
456071,
456075,
456080,
456085,
456093,
456096,
456099,
456104,
463929,
},
["[DNT] Weave-Rat Control - Resume Ping"] = {
455886,
},
["Voltaic Stormcaller"] = {
455888,
},
["[DNT] Weave-Rat Control - Area Trigger"] = {
455889,
463996,
},
["[DNT] Weave-Rat Control - Summon"] = {
455890,
456055,
456062,
456065,
456070,
456074,
456079,
456084,
456092,
456095,
456098,
456103,
463993,
464012,
464013,
464014,
464015,
464016,
464018,
464019,
464020,
464021,
464022,
464023,
},
["Mark Checker"] = {
455897,
455898,
},
["Gut Stab"] = {
455901,
1283406,
},
["Seeping Goop"] = {
455904,
},
["Voltaic Stormstrike"] = {
455910,
},
["[DNT] Weave-Rat Control - Stop Ping"] = {
455911,
},
["Congealed Goop"] = {
455914,
},
["[DNT] Weave-Rat Control - Summon Object"] = {
455919,
456054,
456060,
456064,
456067,
456073,
456077,
456082,
456090,
456094,
456097,
456102,
},
["Precision Impale"] = {
455923,
455925,
455926,
455930,
},
["Return to the Lair"] = {
455927,
455929,
459289,
},
["Shadow Sting"] = {
455937,
},
["Commander's Carapace"] = {
455939,
456119,
},
["[DNT] Steam Aura"] = {
455942,
},
["Patching"] = {
455944,
469296,
1289298,
},
["Absolute Serenity"] = {
455945,
456499,
},
["[DNT] Patching SFX Aura"] = {
455947,
},
["[DNT] Patching SFX Periodic"] = {
455948,
},
["Stolen Light Bomb"] = {
455957,
455958,
},
["[DNT] Test Blood Furnace"] = {
455963,
},
["[DNT] Boss Cave Area Aura"] = {
455968,
},
["Fractured Stone"] = {
455971,
},
["[DNT] Danagh Holding Mem Gem"] = {
455973,
},
["[DNT] Console Sparks"] = {
455980,
1221056,
},
["Repairing Console"] = {
455981,
456001,
456002,
456004,
456005,
456006,
},
["Finding a Cache"] = {
455982,
463933,
},
["Shard Shower"] = {
455984,
455985,
455986,
},
["[DNT] Ping Chive: Dig Spot A"] = {
455988,
},
["Fixed in Time"] = {
455995,
},
["Anub'arash Start Energy"] = {
455997,
},
["[DNT] Q05a+b Complete Ping"] = {
456000,
},
["Progression Tracker"] = {
456003,
},
["[DNT] Smoke and Sparks on Console"] = {
456007,
456029,
456030,
456031,
456032,
456033,
},
["Repair Possibility Projector"] = {
456017,
},
["Take to the Skies - Beginnings"] = {
456020,
},
["[DNT] summon Chive"] = {
456022,
},
["[DNT] maintain summon Chive"] = {
456023,
},
["Derby Dasher"] = {
456024,
},
["[DNT] Set Pact Levels, All"] = {
456025,
},
["[DNT] Weave-Rat Control - Aura Cancel"] = {
456026,
},
["Fishing Trophy"] = {
456034,
},
["Zoom-Zoom Safety Glider"] = {
456035,
},
["Zoom-Zoom Booster Pack"] = {
456036,
456041,
},
["Zekvir's Influence"] = {
456037,
464346,
},
["Zoom-Zoom Dive"] = {
456039,
456040,
},
["Take to the Skies - Comfortable Aloft"] = {
456042,
},
["Take to the Skies - Beyond Infinity"] = {
456043,
},
["[DNT] Test The Botanica"] = {
456050,
},
["Rak-Ush Stagshell World Quests Unlocked"] = {
456051,
},
["[DNT] Spawn Reverse Cast"] = {
456059,
},
["[DNT] Summoner Cosmetic Channel"] = {
456061,
},
["Yearning For The Sky"] = {
456123,
},
["Barbed Carapace"] = {
456124,
},
["Throwing Spices"] = {
456129,
},
["Remove Electrifying [DNT]"] = {
456134,
},
["Volcanic Upsurge"] = {
456142,
},
["What is an Algari Weaverline?"] = {
456150,
},
["Fishing Journal - Learn - What is an Algari Weaverline?"] = {
456151,
},
["Seekerthread"] = {
456152,
},
["Fishing Journal - Learn - Seekerthread"] = {
456153,
},
["Anglerthread"] = {
456154,
},
["Fishing Journal - Learn - Anglerthread"] = {
456155,
},
["[DNT] Summon History Holder"] = {
456160,
},
["Half Teleported"] = {
456163,
},
["[DNT] History attachment: brick"] = {
456165,
},
["Local - Routine Maintenance - Feign Death (Sitting) [DNT]"] = {
456166,
},
["[DNT] poof"] = {
456167,
},
["[DNT] Arbauch Holo Effect"] = {
456168,
},
["Subterranean Eruption"] = {
456171,
},
["Scanning Anomaly"] = {
456173,
},
["[DNT]Grim Batol Death Plane Teleport"] = {
456175,
456196,
},
["Erratic Transposition"] = {
456176,
},
["[DNT] history de-summon ping"] = {
456178,
},
["Mereldar Fishing Derby"] = {
456180,
},
["Fishing Journal - Learn - Mereldar Fishing Derby"] = {
456181,
},
["Push Loot + Complete Quest"] = {
456185,
},
["[DNT] Golem Holding Memory Gem"] = {
456191,
},
["Vaelisia Ping (DNT)"] = {
456192,
},
["[DNT] Generic - Knockback (Points: 50, Horizontal Speed: 150) with Knockdown Visual"] = {
456199,
},
["Isle of Dorn"] = {
456200,
456588,
459835,
},
["The Ringing Deeps"] = {
456201,
456589,
459814,
},
["Hallowfall"] = {
456202,
456590,
},
["Azj-Kahet"] = {
456203,
456591,
},
["Double Pincer"] = {
456211,
},
["[DNT] Arbauch Cogwalker Interact"] = {
456217,
},
["[DNT]Very Hungry Ploughworm"] = {
456218,
},
["Activate Recombobulatron"] = {
456225,
},
["Climbing Counter"] = {
456234,
},
["Stinging Delirium"] = {
456235,
456245,
},
["Cryogenic Chamber"] = {
456237,
456370,
},
["Hyperpyrexia"] = {
456238,
},
["[DNT] kobold rummaging visual"] = {
456239,
},
["The Long Winter"] = {
456240,
},
["Discombobulated"] = {
456247,
1216627,
},
["Despawn Clones, Cancel Conversations, Update Phases"] = {
456248,
},
["Teleporter Mishap"] = {
456251,
456260,
},
["Claw Crush"] = {
456257,
456258,
},
["Firefly Beacon"] = {
456259,
462638,
462639,
},
["[DNT] Final Sting"] = {
456264,
},
["Severing Thrash"] = {
456265,
},
["Climbing Success"] = {
456266,
},
["Hurry Hurry!"] = {
456267,
},
["Climbing Checker"] = {
456268,
},
["Snap Induction"] = {
456270,
},
["Heroic Slash"] = {
456284,
},
["Duel Play Completed"] = {
456285,
},
["Odyssey Play Completed"] = {
456287,
},
["Comedy Play Completed"] = {
456288,
},
["Melodrama Play Completed"] = {
456289,
},
["Tragedy Play Completed"] = {
456290,
},
["Overseer's Volley"] = {
456292,
},
["Overload Webbed Ore Deposit"] = {
456294,
},
["Summon Spindlespiders"] = {
456296,
},
["[DNT] Summon Superfan"] = {
456299,
},
["[DNT] Speed - Spawn Spell"] = {
456300,
},
["[DNT] Superfan Waiting"] = {
456304,
},
["[DNT]Despawn Ping"] = {
456305,
},
["Spindlespider"] = {
456307,
},
["\"History Detector\""] = {
456313,
},
["[DNT] History Finder override aura"] = {
456314,
},
["[DNT] Evil Goat Trigger Aura"] = {
456318,
},
["Clump Wax"] = {
456331,
},
["[DNT] Say Chive found something"] = {
456334,
},
["[DNT] It's a...."] = {
456335,
},
["[DNT] Rock!"] = {
456336,
},
["[DNT] Debuff Kill Credit"] = {
456345,
},
["Delve Seaon Credit (DNT)"] = {
456353,
},
["[DNT] Achievement Credit: Wave 10"] = {
456354,
},
["[DNT] Q06b Kill Credit"] = {
456355,
},
["Cancel Scene (DNT)"] = {
456365,
467581,
},
["Create Clump O' Wax"] = {
456367,
},
["Normalizing"] = {
456390,
},
["[DNT] Cave Aura"] = {
456391,
},
["Normalize"] = {
456392,
},
["Wary Angler"] = {
456407,
},
["[DNT] Ping Chive: Dig Spot B"] = {
456415,
},
["[DNT] Ping Chive: Dig Spot C"] = {
456416,
},
["[DNT] Ping Chive: Dig Spot D"] = {
456417,
},
["[DNT] Ping Chive: Dig Spot E"] = {
456418,
},
["[DNT] Ping Chive: Dig Spot F"] = {
456419,
},
["Shattering Sweep"] = {
458295,
464442,
},
["Archaic Quandary"] = {
456421,
456422,
456423,
},
["[DNT] Titan Aura"] = {
456424,
},
["Vile Vial of Kaheti Bile"] = {
456442,
},
["[DNT] Old shell!"] = {
456432,
},
["[DNT] Clay pot!"] = {
456433,
},
["[DNT] Bit of wood!"] = {
456434,
},
["[DNT] Land mine!"] = {
456435,
},
["[DNT] Ping Fuel Bunny 01 for Credit"] = {
456436,
},
["[DNT] Rope?"] = {
456437,
},
["[DNT] Ping Fuel Bunny 02 for Credit"] = {
456439,
},
["[DNT] Ping Fuel Bunny 03 for Credit"] = {
456440,
},
["Clumb Wax"] = {
456441,
},
["Vile Vial's Bile"] = {
456444,
},
["RedBerry Credit [DNT]"] = {
456446,
},
["[DNT] History attachment: shells"] = {
456448,
},
["Arcane Dome"] = {
456450,
1304372,
},
["[DNT] History attachment: clay pot"] = {
456454,
},
["[DNT] History attachment: wood"] = {
456455,
},
["[DNT] History attachment: land mine"] = {
456456,
},
["[DNT] History attachment: rope"] = {
456457,
},
["Leaving Area Warning"] = {
456460,
},
["Citrusy Zing"] = {
456464,
},
["Nicky Wave Start Ping [DNT]"] = {
456465,
},
["Cart Exhaustion"] = {
456466,
},
["Channel (DNT)"] = {
456467,
456500,
456527,
456528,
462900,
},
["Steelstrike - Spawn Aura"] = {
456469,
},
["[DNT] Clive tosses landmine"] = {
456475,
},
["Frostfire Essence"] = {
456476,
456534,
},
["[DNT] Cosmetic - Fire Wings"] = {
456490,
},
["Elemental (DNT)"] = {
456495,
},
["Brute Force Idol"] = {
456497,
456498,
456517,
456520,
457967,
458460,
458461,
458462,
458463,
458464,
458465,
458466,
458467,
458468,
458469,
458470,
458471,
458472,
458473,
458474,
459528,
},
["[DNT] delayed kill credit: history found"] = {
456507,
},
["[DNT] Cosmetic - Body All Blue"] = {
456508,
},
["[DNT] Ping Chive: Dig Spot MONSTER"] = {
456510,
},
["KC: Summon Evil Twin Backup"] = {
456512,
},
["Fragile Prison"] = {
456518,
},
["Combat Curios"] = {
456542,
},
["Utility Curios"] = {
456543,
},
["Tasty Pocket Tart"] = {
456573,
},
["Slow it Down!"] = {
456593,
},
["Slowed Down"] = {
456594,
},
["Whispers of the Deep"] = {
456595,
},
["Collecting Dull Gemstone"] = {
456597,
},
["[DNT] Enemy Wave Alive Aura"] = {
456599,
},
["[DNT] Enemy Wave Alive Area Trigger"] = {
456600,
},
["[DNT] Question"] = {
456602,
},
["Grant Kill Credit: Gem treated [DNT]"] = {
456603,
},
["[DNT] Gem treatment override aura"] = {
456604,
},
["Heat Treatment"] = {
456605,
},
["Linked Circuit"] = {
456606,
456607,
},
["[DNT] gem summon"] = {
456608,
},
["Heat Treating Gem"] = {
456610,
},
["Queue for the Queen Ansurek"] = {
456613,
},
["[DNT] Gem Jump"] = {
456616,
},
["Winner Announcement [DNT]"] = {
456618,
},
["[DNT] Fouled Coolant Spawn"] = {
456621,
},
["[DNT] Memory Leak Spawn"] = {
456622,
},
["Placing Matrix"] = {
456624,
456631,
456633,
},
["Ride Pummeler"] = {
456625,
460112,
},
["Many Bullets"] = {
456630,
456634,
456689,
},
["[DNT] Ping Gem: Aura expired"] = {
456628,
},
["Keep Out!"] = {
456632,
456650,
},
["[DNT] Cosmetic - Submerge Emerge (Cave Borer)"] = {
456644,
},
["[DNT] Lava Summon"] = {
456645,
},
["Miniature"] = {
456651,
459049,
459053,
459058,
472184,
},
["Bag of Helpful Goods"] = {
456660,
},
["[DNT] Root Mount"] = {
456661,
},
["Time Warped"] = {
456666,
459064,
459069,
459073,
},
["Channel Bubbles"] = {
456667,
},
["[DNT] Rallying Cry"] = {
456669,
},
["[DNT] Serrated Axe"] = {
456670,
},
["[DNT] Test Magisters' Terrace"] = {
456674,
},
["[DNT] Flag Intro Quests"] = {
456687,
},
["Bloodstained Blessing"] = {
456688,
459133,
459139,
459145,
},
["[DNT] Gem pickup summon"] = {
456693,
},
["Obsidian Stomp"] = {
456696,
456697,
456701,
},
["Rising Wrath"] = {
456700,
},
["[DNT] Codex Appearance"] = {
456705,
},
["Fury Slam"] = {
456714,
},
["Phase Walking"] = {
456717,
},
["[DNT] Fire the Missiles"] = {
456724,
463317,
},
["Power of Friendship!"] = {
456726,
456923,
456924,
456925,
456926,
456928,
},
["Stumbled!"] = {
456727,
},
["Hounds of War!"] = {
456731,
456732,
},
["[DNT] \"Here's the Plan\" - Faerin's Shield Worn by Invisible Stalker"] = {
456733,
},
["[DNT] Taxi Nodes Unlock"] = {
456738,
},
["[DNT] Achievement Credit: Wave 20"] = {
456741,
},
["[DNT] Achievement Credit: Wave 30"] = {
456742,
},
["[DNT] Achievement Credit: Wave 40"] = {
456743,
},
["[DNT] Achievement Credit: Wave 50"] = {
456744,
},
["Looted [DNT]"] = {
456749,
},
["Returning to the Flame"] = {
456750,
},
["Battle Roar!"] = {
456755,
},
["Grab Viscera"] = {
456757,
},
["Heightened Wrath"] = {
456759,
},
["[DNT] Zone Selected"] = {
456761,
},
["Totem Rage!"] = {
456763,
},
["Twilight Wind"] = {
456765,
456769,
},
["[DNT] Zone 1 Selected"] = {
456768,
},
["Carrying Faerin's Shield"] = {
456771,
},
["[DNT] Zone 2 Selected"] = {
456774,
},
["[DNT] Zone 3 Selected"] = {
456775,
},
["[DNT] Zone 5 Selected"] = {
456776,
},
["Light's Gambit Local Story Version"] = {
456785,
},
["[DNT] Flag Intro + TP to Dornogal"] = {
456787,
},
["Splash!"] = {
456788,
456789,
456792,
456793,
1298522,
1298523,
1304370,
},
["[DNT] Cosmetic Channel - Chromie Channels at Codex"] = {
456802,
},
["Glimmerling Gatherer"] = {
456805,
},
["Rocket Hop Pack"] = {
456807,
456809,
},
["Totem Power!"] = {
456808,
},
["E.D.N.A Start Energy"] = {
456814,
},
["Tremorfist Barrage"] = {
456817,
},
["[DNT] Conversation: Codex Unstable"] = {
456819,
},
["Waxbeard RP Intro [DNT]"] = {
456822,
},
["Orweyna's Wings"] = {
456824,
456922,
460596,
460598,
461167,
},
["[DNT] Conversation: Codex Break Knockback"] = {
456825,
},
["Paint the Town [DNT]"] = {
456826,
},
["[DNT] Conversation: Cancel Chromie Cast at Codex"] = {
456827,
},
["[DNT] Conversation: Cancel Codex Unstable Cosmetic"] = {
456828,
},
["[DNT] TP to Dornogal Delver's Headquarters"] = {
456832,
},
["Bubble Heal!"] = {
456833,
},
["Paint The Town"] = {
456834,
},
["[DNT] Glimmer Moth Despawn"] = {
456846,
},
["Macro-Missile Massacre"] = {
456856,
456935,
456944,
457138,
457141,
},
["[DNT] Hannan's Scythe"] = {
456860,
},
["Frost Bombs"] = {
456863,
},
["Grounding Web"] = {
456867,
},
["Azeroth's Pain"] = {
456872,
456887,
460807,
},
["Hidden Fear Aura [DNT]"] = {
456876,
},
["2 Hammer of Opportunity"] = {
456878,
},
["Enmrgl!"] = {
456883,
1257926,
},
["Royal Silkwing"] = {
456885,
},
["[DNT]Ping Swarms"] = {
456886,
},
["Dimensional Transfer"] = {
456894,
},
["Forge Mace"] = {
456901,
},
["Forge Swords"] = {
456904,
},
["Cerebral Sweep"] = {
456905,
1218051,
},
["Necklace Visual [DNT]"] = {
456906,
},
["[DNT] Q07b Kill Credits"] = {
456908,
},
["Kobold Tunnel Destroyed"] = {
456909,
457047,
},
["Kalec Anim [DNT]"] = {
456911,
},
["Splattered"] = {
456912,
},
["[DNT] Clean Up Q82143"] = {
456914,
},
["[DNT] Q80566 On Accept"] = {
456915,
},
["[DNT] Sparkles and Glow (SRO)"] = {
456916,
1226087,
},
["Scouting Mission"] = {
456918,
},
["[DNT] Scout Mission Time"] = {
456919,
},
["[DNT] Zone 2 Bread Crumb Completed Organically"] = {
456929,
},
["[DNT] Zone 3 Bread Crumb Completed Organically"] = {
456930,
},
["[DNT] Scouting Map Zone 2 Abandon"] = {
456931,
},
["[DNT] Scouting Map Zone 3 Abandon"] = {
456932,
},
["Blistering Atrophy"] = {
456939,
},
["Fiendish Cruelty"] = {
456943,
1245633,
},
["Demonfire Mastery"] = {
456946,
},
["[DNT] Scouting Map Zone 1 Abandon"] = {
456953,
},
["Gift of the Sun King"] = {
456954,
},
["[DNT] Zone 1 Bread Crumb Completed Organically"] = {
456955,
},
["Become Well Fed"] = {
456961,
1219179,
},
["Teleport to Pocket Dimension (DNT)"] = {
456964,
},
["Screen Effect (DNT)"] = {
456974,
},
["[DNT] Nerubian Sage - Cosmetic - Read"] = {
457000,
},
["[DNT] Moth Killcredit"] = {
457011,
},
["[DNT] Complete Easy Tracking Quest"] = {
457014,
},
["[DNT] Complete Medium Tracking Quest"] = {
457015,
},
["[DNT] Complete Hard Tracking Quest"] = {
457016,
},
["Island Event Choice"] = {
457024,
459846,
},
["Cancel Ribbon votes aura [DNT]"] = {
457045,
},
["[DNT] Scenario - Send Event - Progress Increment 5"] = {
457050,
},
["[DNT] Scenario - Send Event - Progress Increment 10"] = {
457051,
},
["Deathstalker's Mark"] = {
457052,
457129,
},
["Hunt Them Down"] = {
457054,
},
["Singular Focus"] = {
457055,
},
["Darkest Night"] = {
457058,
457280,
469637,
},
["Flame Rift [NYI]"] = {
457059,
},
["Lessons of Space-Time [NYI]"] = {
457060,
},
["Waxbeard Carts/Adds VO [DNT]"] = {
457061,
},
["Shroud of Night"] = {
457063,
},
["Unstable Rifts"] = {
457064,
},
["Did you win?"] = {
457065,
},
["Momentum of Despair"] = {
457067,
457115,
},
["Follow the Blood"] = {
457068,
},
["Towel in Hand [DNT]"] = {
457069,
},
["Harmonize"] = {
457072,
457101,
1245447,
1245926,
},
["Weapon on Shoulder"] = {
457084,
1304363,
},
["<DNT> Arrow to Destination"] = {
457086,
457092,
457098,
460811,
460836,
463664,
464081,
464101,
470378,
470386,
470716,
470886,
470917,
470982,
471134,
471252,
471324,
471371,
471493,
471601,
472031,
473590,
473600,
473603,
473604,
473605,
473606,
473607,
473608,
473609,
473610,
473611,
474263,
474426,
474454,
474509,
1222339,
1222856,
},
["[DNT] Nerubian Sage - Cosmetic - Scrolls"] = {
457087,
},
["Waxbeard Shut Up Aura [DNT]"] = {
457089,
},
["Nascent Magma"] = {
457260,
},
["<DNT> Cancel Arrow to Destination"] = {
457095,
457099,
457100,
463665,
464084,
464102,
470380,
470389,
470717,
470891,
470919,
470983,
471135,
471253,
471325,
471372,
471494,
471602,
472032,
473591,
473601,
473612,
473613,
473614,
473615,
473616,
473617,
473618,
473619,
473620,
1222342,
1225206,
1233033,
1233034,
1233035,
1233036,
1233043,
1233045,
1233046,
1233047,
1233048,
1233052,
1233053,
1233054,
1233056,
1233057,
1233058,
1233059,
1233060,
1233061,
1233062,
1233064,
1233065,
},
["[DNT] Push Guard Signpost Bark"] = {
457109,
},
["Death Anim Waxbeard [DNT]"] = {
457113,
},
["Indiscriminate Flames"] = {
457114,
},
["Moving Target"] = {
457116,
474293,
474296,
},
["<DNT> Aura"] = {
457121,
},
["[DNT] Shurrai Jump"] = {
457139,
},
["Blackwater Cannon"] = {
457140,
1213602,
},
["[DNT] Nerubian Sage - Cosmetic - Spools"] = {
457142,
},
["Fury of the Aspect"] = {
457145,
},
["[DNT] Wagon Beckon Ping"] = {
457147,
},
["Blackwater Blast"] = {
457148,
},
["[DNT] Book Beetle - Cosmetic - Books"] = {
457182,
},
["[DNT] Summon Skitterlings Master"] = {
457184,
},
["[DNT] Summon Nerubians Master"] = {
457185,
},
["[DNT]Thread Beetle - Cosmetic - Spools"] = {
457188,
},
["[DNT] Collect Fragment"] = {
457190,
464145,
464148,
464169,
464170,
464171,
464172,
464173,
464174,
464175,
},
["[DNT] Clean Up Q80565"] = {
457194,
},
["[DNT] Q80565 On Accept"] = {
457195,
},
["[DNT] Scroll Beetle - Cosmetic - Spools"] = {
457196,
},
["Flow of Battle"] = {
457257,
457271,
},
["[DNT] Cancel Unseeming Enemy Aura"] = {
457262,
},
["Azeroth's Rage"] = {
457265,
457275,
},
["[DNT] Fragment Visual"] = {
457270,
1213184,
},
["Anub'zekt Insect RP 2 [DNT]"] = {
457274,
},
["Here's a Boost!"] = {
457276,
464168,
},
["[DNT] Fragment Event Dome Visuals"] = {
457278,
},
["Serrated Shark Tooth"] = {
457304,
},
["[DNT] send boss spawn event on fail"] = {
457318,
},
["[DNT] Shurrai Land"] = {
457320,
},
["[DNT] Shurrai Spawn Cleanup"] = {
457330,
},
["[DNT] Test The Nexus"] = {
457340,
},
["Sons of Flame"] = {
457341,
},
["Listen In"] = {
457345,
460991,
},
["[DNT] Summon Hot Rod 1"] = {
457346,
},
["Marked for Harvest"] = {
457354,
457357,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn05"] = {
457356,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn04"] = {
457360,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn03"] = {
457392,
},
["Ensemble: Earthen Adventurer's Copper Drapery"] = {
457395,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn02"] = {
457396,
},
["Regurgitate Honey"] = {
457398,
},
["Wariness"] = {
457399,
},
["Zekvir's Corruption"] = {
457421,
},
["Grant Kill Credit: Earthen Tool [DNT]"] = {
457422,
},
["Conjure Sandstorm"] = {
457423,
},
["Unstable Whispers"] = {
457426,
},
["[DNT]Can Ride Hotrod"] = {
457433,
},
["Conjure Dustdevil"] = {
457434,
},
["Nether Summons"] = {
457438,
},
["[DNT] Hotrod Disable"] = {
457439,
},
["Devours"] = {
457445,
},
["Viscous Ejection"] = {
457451,
},
["Weapons of Conquest: Controller"] = {
457453,
},
["Weapons of Conquest: On Aura Removed Start Quest"] = {
457454,
},
["Zekvir's Grasp"] = {
457457,
},
["[DNT] Ride Recitation Seat Vehicle"] = {
457463,
},
["[DNT] Nerubian Sage - Cosmetic - Read - T3"] = {
457466,
},
["Umbral Fountain"] = {
457470,
457498,
},
["Return from Queen Ansurek"] = {
457471,
1214080,
},
["Unbroken"] = {
457473,
},
["Summon Ping [DNT]"] = {
457474,
457477,
},
["[DNT] Maintain Stool Summon"] = {
457483,
},
["[DNT] Recitation Stool Summon"] = {
457486,
},
["[DNT] Create Conversation + Give Item"] = {
457492,
},
["Unravel Thread"] = {
457497,
457500,
457634,
},
["Piledriver"] = {
457506,
},
["[DNT] Cosmetic Elemental Shrink"] = {
457508,
457556,
},
["Sanguine Stratagem"] = {
457512,
},
["Zekvir's Infestation"] = {
457516,
457519,
},
["Hold Teacup [DNT]"] = {
457527,
},
["Alleria's Aid"] = {
457543,
457545,
},
["[DNT] Artifact Dig Treasure"] = {
457554,
457760,
457762,
457764,
457766,
457770,
457774,
457776,
457778,
457780,
457783,
457785,
},
["Conjure Water Globe"] = {
457557,
},
["Dark Web Connection"] = {
457564,
},
["Teleport Back (DNT)"] = {
457568,
},
["Archaic Revelation"] = {
457579,
457580,
},
["[DNT] Cosmetic - Nerubian Skitterling Eating Leech"] = {
457581,
},
["Lexicon of Mysteries"] = {
457587,
},
["Initiate Defense Protocol"] = {
457588,
},
["Enveloped in Light"] = {
457589,
457590,
457662,
462637,
462643,
463438,
463439,
463440,
463442,
},
["Bile-Soaked Viscera"] = {
457597,
},
["Vantus Rune: Ulgrax the Devourer"] = {
457610,
457611,
},
["Queen Summon - Sound Only"] = {
457631,
},
["Cloudrook Updraft"] = {
457636,
457637,
},
["[DNT] In Recitation Seat"] = {
457638,
},
["[DNT] Cancel: In Recitation Seat"] = {
457639,
},
["[DNT] Ping Creator for In Seat Aura"] = {
457640,
},
["[DNT] Recitation Seat Sparkle"] = {
457644,
},
["Light's Gambit camera"] = {
457653,
},
["Searing Ember"] = {
1254645,
},
["[DNT] Excavating - Ping"] = {
457670,
470720,
},
["[DNT]Valion Charge To Ground"] = {
457671,
},
["[DNT] Steam and Fire Elemental Battle - Ping Spell"] = {
457672,
},
["[DNT] Excavating Treasure"] = {
457682,
457759,
457761,
457763,
457765,
457769,
457773,
457775,
457777,
457779,
457782,
457784,
},
["Sureki Zealot's Oath"] = {
457684,
457686,
},
["Bilgewater Bravery"] = {
457685,
457687,
},
["Newborn Cloudrook FX"] = {
457691,
},
["(DNT) Kill Credit: Portal Stabilized"] = {
457701,
},
["(DNT) Kill Credit: Portal 02 Stabilized"] = {
457702,
},
["(DNT) Kill Credit: Portal 03 Stabilized"] = {
457703,
},
["Other You [DNT]"] = {
457714,
1253073,
},
["Maelstrom Surge"] = {
457727,
},
["Sparking Cinders"] = {
457728,
},
["Successful Trip"] = {
457731,
},
["Heat Shimmer"] = {
457735,
},
["Squirming Swarm Sac"] = {
457740,
},
["[DNT] Excavating"] = {
457743,
},
["Leave this place"] = {
457758,
},
["Showoff (Arcane)>Applaud [DNT]"] = {
457772,
},
["Reading Aloud"] = {
457786,
},
["Stolen Skiff"] = {
457790,
457798,
},
["Kill Credit: Bombing Run"] = {
457791,
},
["Summon Frenzied Swarmbot"] = {
457793,
},
["Summon Tactical Swarmbot"] = {
457794,
},
["Summon Utility Swarmbot"] = {
457795,
},
["Ferocious Attack"] = {
457796,
},
["Resupplied"] = {
457797,
},
["Deployable Battle Supplies"] = {
458829,
},
["[DNT] Unseeming Shift - Check"] = {
457807,
},
["Wind-Wrangling Spire"] = {
457808,
},
["[DNT] Nerubian - Carry Full Extractor Bulb"] = {
457809,
},
["Skitterling - Carry Full Extractor Bulb [DNT]"] = {
457810,
},
["[DNT] Cosmetic - Nerubian Beetle - Carry 11NB_Nerubian_Special_ExtractorMachine01_Bulb01"] = {
457811,
},
["Cosmetic - Reading"] = {
457822,
},
["Carrying Hand of Gob Beacon"] = {
457837,
},
["Deploy Hand of Gob"] = {
457838,
},
["Hand of Gob"] = {
457839,
457840,
},
["Beacon Laser - Cosmetic"] = {
457842,
},
["Incite Workers"] = {
457853,
},
["Lurking Impale"] = {
457858,
457867,
457868,
},
["Halt!"] = {
457875,
},
["[DNT] Q07 Accept Event"] = {
457879,
},
["Kaheti Memorial"] = {
457888,
457889,
457890,
457891,
457892,
457893,
457894,
457895,
457896,
457897,
457898,
457899,
},
["[DNT] 11.0 Z3 Hallowfall - Wasp/Bear Fighting Trigger Spell"] = {
457903,
457905,
},
["[DNT] Have Played Light's Gambit"] = {
457904,
},
["Wind at Your Back"] = {
457913,
},
["[DNT]Empowered Blood Parasites"] = {
457923,
},
["Fresh Recovery"] = {
457924,
},
["Venomous Potential"] = {
457925,
},
["Recovery Keg"] = {
457929,
},
["[DNT] Give Access Aura to Threat List"] = {
457930,
},
["[DNT] Access Aura"] = {
457931,
},
["Leaving"] = {
457935,
},
["[DNT] Force Summon Reward to Threat List"] = {
457940,
},
["Web Terrors"] = {
457943,
},
["[DNT] Delay Reward Summon"] = {
457944,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_BookStack01"] = {
457946,
},
["Limb-shredder Tornado"] = {
457947,
457948,
},
["Zekvir's Watchful Gaze"] = {
457955,
457962,
},
["Jaina Portal [DNT]"] = {
457953,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_ScrollStack01"] = {
457957,
},
["[DNT] World State Script - Skardyn Swarm - Breaker Complete Tally"] = {
457963,
},
["[DNT]Egg Glow"] = {
457964,
},
["Summon Hot Rod"] = {
457968,
},
["[DNT] Summon Grimla"] = {
457970,
},
["Zekvir's Fury"] = {
457971,
},
["[DNT] Decrease Unseeming Enemy Aura"] = {
457976,
},
["Summon Heavy Cannon"] = {
457980,
458851,
},
["Gluttonous Upheaval"] = {
457990,
457993,
458001,
458002,
1236576,
1236579,
1236580,
1236581,
1236582,
},
["[DNT] On Aura Removed Start Quest"] = {
457999,
},
["Mind Claw"] = {
458004,
},
["[DNT] Cosmetic Spawn"] = {
458009,
458026,
},
["Breaker Beam"] = {
458012,
},
["[DNT] Seeping Fragment"] = {
458014,
458159,
},
["Call adventurers [DNT]"] = {
458020,
},
["Call Liadrin [DNT]"] = {
458022,
},
["Guard Technique [DNT]"] = {
458023,
},
["Blade Technique [DNT]"] = {
458025,
},
["Malefic Touch"] = {
458029,
},
["Call Dezco [DNT]"] = {
458030,
},
["Call Kyron [DNT]"] = {
458032,
},
["Circle Visual"] = {
458033,
458042,
},
["Improved Haunt"] = {
458034,
},
["Malign Omen"] = {
458041,
},
["[DNT] Spook Beetles - Ping Spell"] = {
458047,
},
["Semi-Deluxe Noggenfogger Elixir"] = {
458052,
458484,
458485,
458486,
464297,
464299,
464300,
},
["Teleport to Azj-Kahet (DNT)"] = {
458051,
},
["Water Shredder"] = {
458057,
458059,
458060,
458061,
},
["[DNT] 11.0 Z1 - Opalcreg - Opalcreg Worker Saved (DRM)"] = {
458062,
},
["[DNT] 11.0 Z1 - Opalcreg - Q05 - Opalcreg Worker (DRM)"] = {
458065,
},
["Seafury Tempest"] = {
458069,
460072,
470516,
},
["Crust Burst"] = {
458077,
458084,
458085,
458108,
},
["Stormrider's Charge"] = {
458089,
458254,
},
["Bounding Slam"] = {
458080,
458086,
},
["[DNT] Bile-Soaked Viscera"] = {
458081,
},
["[DNT]Critter Despawn Aura"] = {
458100,
},
["Lives Remaining"] = {
458103,
},
["[DNT] NPC Ride Hotrod"] = {
458105,
},
["Remote Warband Bank Summon CD Reduction 1 (DNT)"] = {
458109,
},
["Remote Warband Bank Summon CD Reduction 2 (DNT)"] = {
458110,
},
["[DNT] Wait a Minute Ping"] = {
458111,
},
["[DNT] Wait a Minute Distract"] = {
458114,
},
["Punt Object"] = {
458118,
458121,
},
["Hunter's Footwork"] = {
458124,
458126,
},
["[DNT] Summon Convoy Treasure"] = {
458127,
},
["[DNT] Test Sky"] = {
458134,
1284542,
},
["Ping Catnapper [DNT]"] = {
458135,
},
["[DNT] Pheromone SFX Aura"] = {
458137,
},
["Phero-Escape"] = {
458142,
458144,
},
["[DNT] Ping Waiting Miner Queue"] = {
458143,
},
["Cascading Geyser"] = {
458149,
458165,
458181,
458185,
},
["Polymorph Poultice"] = {
458162,
},
["Grand Rampart"] = {
458167,
},
["Favorable Citizen"] = {
458170,
},
["Call CFP [DNT]"] = {
458172,
},
["[DNT] Convoy Treasure - Dummy to PC"] = {
458177,
},
["Queen's Pheromone"] = {
459199,
},
["Shellguard"] = {
458192,
458215,
458216,
},
["Tidal Outrage"] = {
458193,
},
["Tala's Voidshell"] = {
458198,
},
["[DNT] Ouchpatcher Hock Hat Visual"] = {
458203,
},
["[DNT] Drendar Cosmetic Aura"] = {
458208,
},
["Overcharged Lasers"] = {
458209,
458217,
458695,
},
["Bed [DNT]"] = {
458210,
},
["Royal Silkwing Nest"] = {
458229,
458230,
},
["Call Fareeya [DNT]"] = {
458251,
},
["Frost Channeling (DNT)"] = {
458255,
},
["Torn from Reality"] = {
458265,
},
["Cosmic Simulacrum"] = {
458272,
460452,
460453,
},
["Uncalibrated Sparks"] = {
458288,
},
["Darkrift Explosion"] = {
458293,
},
["<DNT> Stage 1"] = {
458294,
458330,
458334,
},
["Call Stelin [DNT]"] = {
458296,
},
["<DNT> Stage 2"] = {
458297,
458331,
458336,
},
["<DNT> Stage 3"] = {
458298,
458332,
458337,
},
["<DNT> Stage 4"] = {
458299,
458333,
458338,
},
["Ping Ball [DNT]"] = {
458300,
},
["Captain Garrick"] = {
458306,
},
["[DNT] Venomous Crunch"] = {
458307,
},
["Clam Digging"] = {
458308,
},
["Warlord Breka Grimaxe"] = {
458309,
},
["Crenna Earth-Daughter"] = {
458313,
},
["Henry Garrick"] = {
458314,
},
["Random"] = {
458315,
458317,
458341,
458379,
458380,
},
["Ball Roll [DNT]"] = {
458316,
},
["Titanic Impact"] = {
458320,
458327,
458329,
},
["Follower"] = {
458324,
},
["Evasive Dance"] = {
458325,
},
["<DNT> Dummy"] = {
458326,
459324,
},
["[DNT] Summon Renzik"] = {
458328,
},
["[DNT] Summon Gazlowe"] = {
458339,
},
["Meredy Huntswell"] = {
458342,
},
["Shuja Grimaxe"] = {
458346,
},
["Austin Huxworth"] = {
458348,
},
["Kybel"] = {
458349,
},
["Attack NPC [DNT]"] = {
458360,
},
["Summon Hotrod, Reset 1"] = {
458363,
},
["[DNT] \"Here's the Plan\" - Backup \"Listen to Faerin\" Conversation"] = {
458367,
},
["Thorned"] = {
458372,
458376,
458483,
459154,
},
["Mounted Defense"] = {
458374,
},
["[DNT] Female Earthen/Dwarf Taking Notes"] = {
458385,
463562,
},
["Even You Have Limits"] = {
458386,
},
["Goring Horn"] = {
458409,
},
["Despawn Clones, Cancel Conversations, Update Phases, Leave Vehicles"] = {
458420,
},
["Grease Palm"] = {
458422,
},
["Lotus Infusion"] = {
458431,
},
["Nerub-ar Air Traffic Control"] = {
458440,
},
["[DNT] Awakening The Machine - Wave Reward"] = {
458453,
},
["Hobgoblin Crate Hold [DNT]"] = {
458457,
},
["Vile Tincture"] = {
458475,
},
["Thrombotic Tincture"] = {
458476,
},
["Override Mana Bar Color - Red"] = {
458490,
},
["Venom Blades"] = {
458504,
},
["[DNT] 11.0 Z1 - Max Level - 05 - Lufsela Totem Backpack (RPS)"] = {
458506,
},
["Cosmic Tear"] = {
458509,
},
["[DNT] Generic - Creature - Alpha Fade Out (1 sec) - Immune + Uninteractible - Combat/Move Interrupts"] = {
458511,
},
["[DNT] Faction Change Cleanup"] = {
458515,
},
["Ride Skittershaw"] = {
458518,
458546,
},
["[DNT] World State Script - Skardyn Swarm - Breaker EAST Complete"] = {
458519,
},
["[DNT] Faction Change Timeline Fix"] = {
458520,
},
["[DNT] World State Script - Skardyn Swarm - Breaker CENTER Complete"] = {
458521,
},
["[DNT] World State Script - Skardyn Swarm - Breaker WEST Complete"] = {
458522,
},
["Breaker ANY Complete Credit"] = {
458543,
},
["Anub'arash Plushy"] = {
458562,
458622,
},
["Takazj's Favorite Candy"] = {
458596,
458779,
},
["Binding Song"] = {
458602,
458766,
},
["Resist the Song"] = {
458607,
},
["Plushy Extra Button"] = {
458609,
},
["Delver's Pouch of Valorstones"] = {
458611,
},
["Throw Plushy"] = {
458615,
},
["No Place Like Home"] = {
458619,
},
["Ferociousness"] = {
458623,
},
["Let them Cook"] = {
458627,
},
["Frying Pan Spawn [DNT]"] = {
458640,
458647,
},
["[DNT] Party Test Spell"] = {
458641,
},
["Hot Hot Hot!"] = {
458644,
},
["Sonic Scrambler"] = {
458655,
458772,
},
["Sunflower - Spawn Aura"] = {
458652,
},
["Auralia - Spawn Aura"] = {
458658,
},
["Bo"] = {
458660,
},
["Panhandled"] = {
458661,
},
["Captured Arathi"] = {
458663,
},
["Captured Waxtail"] = {
458664,
},
["Captured Oathsworn"] = {
458665,
},
["Arcane Lasers"] = {
458686,
458693,
458700,
458716,
458787,
458794,
459235,
},
["Call Auralia [DNT]"] = {
458691,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 02 - Success --> Seat 3"] = {
458696,
},
["Vantus Rune: The Bloodbound Horror"] = {
458701,
458709,
},
["Vantus Rune: Sikran, Captain of the Sureki"] = {
458702,
458710,
},
["Vantus Rune: Rasha'nan"] = {
458703,
458711,
},
["Vantus Rune: Broodtwister Ovi'nax"] = {
458704,
458712,
},
["Vantus Rune: Nexus-Princess Ky'veza"] = {
458705,
458713,
},
["Vantus Rune: The Silken Court"] = {
458706,
458714,
},
["Vantus Rune: Queen Ansurek"] = {
458707,
458715,
},
["Call Sunflower [DNT]"] = {
458708,
},
["Call Skitter [DNT]"] = {
458723,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 01 - Periodic Dummy --> Seat 3"] = {
458727,
},
["Tier ?"] = {
458732,
1260976,
},
["Call Rannan  [DNT]"] = {
458736,
},
["Ossified Vitriol"] = {
458744,
458745,
},
["[DNT] Elemental Channel"] = {
458751,
},
["Candy Extra Button"] = {
458773,
},
["Throw Candy"] = {
458774,
},
["Love Detection Aura"] = {
458789,
},
["Call Ravagelings"] = {
458792,
458795,
},
["Cancel Bond of Friendship"] = {
458797,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 01 - Periodic Dummy --> Seat 4"] = {
458801,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 02 - Success --> Seat 4"] = {
458802,
},
["[DNT] 11.0 Z1 - Earthen Shoveling (RPS)"] = {
458803,
},
["Interviewee Name Change [DNT]"] = {
458815,
},
["[DNT] Trigger Laugh"] = {
458817,
458892,
458893,
458895,
},
["Title: Witness of the Kirin Tor"] = {
458818,
},
["Reverse Ping Test [DNT]"] = {
458823,
458824,
},
["Visual: Unsheathe + Ready 2h"] = {
458825,
},
["Reverse Ping [DNT]"] = {
458827,
458828,
458847,
463595,
463596,
472665,
472666,
1229281,
1229282,
1249159,
1249160,
1255436,
1255437,
},
["Shadowspin"] = {
458834,
},
["Supression Burst"] = {
458838,
458844,
458845,
},
["[DNT] 11.0 Z5 - Arathi's End - Cosmetic Void Channeling"] = {
458839,
},
["Administering Test"] = {
458852,
},
["Throw Weapon [DNT]"] = {
458858,
},
["IGNORE AI BRAIN"] = {
458861,
},
["Lurking Call"] = {
458866,
458867,
458869,
},
["Energized Freedom"] = {
458887,
},
["[DNT] Spawn Ravageling Visual"] = {
458889,
},
["Ravaging Frenzy"] = {
458891,
},
["[DNT] Trigger Alliance Laughter"] = {
458894,
},
["[DNT] Trigger Horde Laughter"] = {
458896,
},
["[DNT] Ping Gem: Aura interrupted"] = {
458899,
},
["<Candles> [DNT]"] = {
458900,
},
["[DNT] gem treatment fail"] = {
458901,
},
["[DNT] Gem Jump to slime"] = {
458903,
},
["[DNT] slime gem attachment"] = {
458908,
},
["Abandon Blocker Aura [DNT]"] = {
458914,
},
["[DNT] Stormrook Overloaded Override - Narrow Cone"] = {
458957,
},
["Illusion Dissolve"] = {
458977,
},
["[DNT] Test Gundrak"] = {
458995,
},
["[DNT] Slime drops gem visual"] = {
458997,
},
["Rush of Freedom"] = {
459001,
},
["Tampering"] = {
459007,
459008,
459010,
459011,
1263624,
},
["Web - Expand and Shrink"] = {
459014,
},
["Jetpack-Out-of-a-Box"] = {
459017,
463760,
},
["Cheer Alliance"] = {
459018,
459019,
459020,
},
["Terrace of Majesty"] = {
459023,
},
["Websplode (DNT)"] = {
459040,
},
["Kill Slimes"] = {
459042,
},
["Push Cart"] = {
459047,
459048,
},
["Summon Ore Cart"] = {
459057,
459062,
},
["Backup Credit [DNT]"] = {
459077,
1255895,
},
["Roar Horde"] = {
459078,
459079,
459080,
},
["Clear All Shapeshifts, Transforms and Mirror Images - Self [DNT]"] = {
459084,
},
["[DNT] Wagon Bot Aura"] = {
459167,
},
["[DNT] Parachute Failsafe"] = {
459169,
},
["Val'kyr Massacre"] = {
459171,
459493,
},
["[DNT] Earthen Laborer Carry Cosmetic"] = {
459180,
},
["[DNT] Wagon Hauler Summon"] = {
459181,
},
["[DNT] Wagon Maintain Hauler Summon"] = {
459182,
},
["[DNT] Summon Hot Rod 2"] = {
459201,
},
["[DNT]Summon Hot Rod 2"] = {
459202,
},
["[DNT] Summon Grimla 2"] = {
459203,
},
["[DNT] Summon Renzik 2"] = {
459204,
},
["[DNT] Summon Gazlowe 2"] = {
459205,
},
["[DNT] Wagon Test Aura"] = {
459212,
},
["[DNT] Ride Bot Hauler Wagon"] = {
459213,
},
["[DNT] Attack Players"] = {
459219,
459225,
},
["Scroll of Momentum"] = {
459227,
},
["Building Momentum"] = {
459224,
},
["Full Momentum"] = {
459228,
},
["[DNT] RP Chat Bubble on Alleria"] = {
459237,
460447,
},
["[DNT] Rappelling Cosmetic"] = {
459243,
},
["Slain - Convoy Guard"] = {
459249,
},
["[DNT] Radlock End Battle Knockback 1. Target Discovery"] = {
459252,
},
["Boss End Battle Knockback 2. Knockback"] = {
459253,
464208,
},
["Loader Signal"] = {
459254,
459263,
},
["[DNT] Pause Aura"] = {
459257,
},
["[DNT] Ping Spawngroup 02"] = {
459259,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Alchemy_Glass01_Full01"] = {
459260,
},
["Slain - Skittershaw"] = {
459262,
},
["Kobold Carry Goods [DNT]"] = {
459265,
},
["Say Ping [DNT]"] = {
459268,
459270,
},
["Empowering Coalescence"] = {
459281,
},
["Enter the Ringing Deeps"] = {
459287,
},
["[DNT] Ritual Preparation Visuals"] = {
459294,
},
["[DNT] Test Halls of Lightning"] = {
459297,
},
["Bottled Brilliance"] = {
459299,
},
["[DNT] Teleport Out of Scenario Anytime"] = {
459304,
},
["KC: Candle Crown [DNT]"] = {
459306,
},
["Web Spreaders"] = {
459307,
1224766,
},
["The Ascending Reach"] = {
459311,
},
["Summon Hotrod, Reset 2"] = {
459317,
},
["[DNT] Pressure Plate Active VFX"] = {
459319,
},
["[DNT] Cancel Channel"] = {
459323,
},
["Kili-zar Arena"] = {
459325,
},
["[DNT] Spawn Bubble"] = {
459326,
},
["[DNT] Summon Hot Rod 3"] = {
459327,
},
["[DNT] Bubble Aura"] = {
459328,
},
["[DNT]Summon Hot Rod 3"] = {
459329,
},
["[DNT] Summon Grimla 3"] = {
459330,
},
["[DNT] Summon Renzik 3"] = {
459331,
},
["[DNT] Summon Gazlowe 3"] = {
459332,
},
["[DNT] Despawn Bubble"] = {
459336,
},
["Timerunner's Mastery"] = {
459337,
},
["[DNT] Summoner Missile"] = {
459339,
},
["[DNT]Rappeling Rope Channel (current target, Spell Hand Left caster, Chest target)"] = {
459346,
},
["Broodmother's Cry"] = {
459347,
459348,
459355,
},
["[DNT] Timeline Scene: Stay a While - Magni & Dagran"] = {
459351,
},
["Titan Despawn"] = {
459353,
},
["Kordac Combat Start RP [DNT]"] = {
459356,
},
["Activating Shadecaster"] = {
459363,
459364,
459366,
},
["[DNT] Acid Spit"] = {
459368,
},
["Perpetual Unstability"] = {
459376,
},
["Blood Globule"] = {
1300981,
},
["Critical Condition"] = {
459404,
},
["Ravenous Afflictions"] = {
459440,
},
["Riding the Bike"] = {
459445,
},
["Overseer's Desk"] = {
459446,
459447,
},
["<DNT> Burst of Experience"] = {
459451,
},
["[DNT] Shortcut 02"] = {
459454,
},
["[DNT] Shortcut 2 Progress"] = {
459458,
},
["[DNT] Shortcut 2 Activation"] = {
459459,
},
["Leaping Charge"] = {
459464,
},
["Wild Magic Visual [DNT]"] = {
459476,
1304356,
},
["[DNT] Web Visual"] = {
459477,
},
["[DNT] Award Participation - 150"] = {
459480,
},
["[DNT] Quest Abandon"] = {
459482,
462605,
462977,
464573,
465793,
1239092,
1266138,
1266141,
1266416,
1266636,
1267109,
1277541,
1280080,
},
["[DNT] Mount Up on Supercharged Rook - South"] = {
459483,
470683,
},
["[DNT] Mount Up on Supercharged Rook - East"] = {
459484,
},
["Moment of Opportunity"] = {
1267208,
},
["[DNT] Ping Robot"] = {
459491,
},
["[DNT] Cancel Ping"] = {
459492,
},
["Caustic Bomb"] = {
459505,
459510,
459516,
},
["Territorial Instincts"] = {
462153,
},
["[DNT] Summon Infiltrator"] = {
459511,
},
["[DNT] Dueling Enemies"] = {
459513,
459514,
},
["Dismount Rider [DNT]"] = {
459518,
},
["Jump Charge Nearby"] = {
459519,
},
["[DNT] Lower Stability by 2"] = {
459520,
},
["Weaver's Loom"] = {
459523,
},
["Fatal Arrow"] = {
459524,
459772,
459773,
},
["[DNT] Test Shattered Halls"] = {
459536,
},
["[DNT] Test Forge of Souls"] = {
459540,
},
["[DNT] Test Utgarde Keep"] = {
459543,
},
["[DNT] Test Azjol-Nerub"] = {
459544,
},
["[DNT] Wold Shutdown"] = {
459548,
},
["[DNT] Explosion Cosmetic"] = {
459551,
459553,
1304355,
},
["[DNT] Gazlowe Throws Toolbox"] = {
459557,
459558,
},
["Phantom Reach"] = {
459559,
},
["Find Tool"] = {
459563,
1224323,
1224326,
},
["Mega-Savor 21 Thou-Plus"] = {
459568,
},
["[DNT]Rappeling Rope Channel (current target, Chest caster, Chest target)"] = {
459570,
},
["[DNT] Hail Wagon"] = {
459573,
},
["Bilgewater Auto-Grappler"] = {
463907,
},
["[DNT] Cosmetic - Balloon String - Base --> Chest Blood Back"] = {
459578,
},
["[DNT] Summon Stationary Murloc Balloon (ELM)"] = {
459579,
},
["[DNT] Deed Thrown"] = {
459580,
459581,
468220,
},
["Acquiring Gallagio Deed"] = {
459582,
},
["[DNT] Acquire Deed"] = {
459583,
},
["Fatal Aim"] = {
459585,
},
["Mega-Savor 21 Thou-Plus-ing"] = {
459588,
1224351,
},
["Make Folks Talk"] = {
459629,
459630,
462598,
462599,
1227046,
1227047,
},
["Nerubian Anvil"] = {
459631,
459633,
},
["Holding Arathi Mug [DNT]"] = {
459634,
},
["Chitinous Plating"] = {
459637,
459638,
},
["[DNT] Wounded"] = {
459639,
1231787,
},
["[DNT] Notoriety Treasures - Trading Post Hook"] = {
459641,
},
["[DNT] Notoriety Rumor Task - Trading Post Hook"] = {
459642,
},
["[DNT] Notoriety Caravan - Trading Post Hook"] = {
459643,
},
["[DNT] Waterbending"] = {
459644,
},
["[DNT] Shortcut 03"] = {
459647,
},
["[DNT] Coreway Transition"] = {
459650,
1279942,
},
["[DNT] Zipline beam visual"] = {
459651,
},
["[DNT] Shortcut 3 Progress"] = {
459653,
},
["[DNT] Shortcut 3 Activation"] = {
459654,
},
["Sureki Royal Jewel"] = {
459655,
459664,
},
["[DNT] RP Chat Bubble on Anduin"] = {
459657,
},
["[DNT] Conversation: Start 01"] = {
459659,
},
["Mix Noggenfogger Deluxe Maintain [DNT]"] = {
459662,
},
["[DNT] Cancel Summon Veteran Slimediver"] = {
459663,
},
["[DNT] Broken Heart"] = {
459665,
},
["[DNT] cancel zipline aura"] = {
459675,
},
["Phase Cage"] = {
459677,
},
["[DNT] Map Purchase Check"] = {
459680,
},
["One with the Fungus"] = {
459707,
},
["Explosive Venom"] = {
459689,
},
["Thundering Hooves"] = {
459693,
},
["Kill Credit: Delivery Goblin 1"] = {
459696,
},
["Kill Credit: Delivery Goblin 2"] = {
459697,
},
["Kill Credit: Delivery Goblin 3"] = {
459698,
},
["[DNT]Klaskin Is Close Enough"] = {
459704,
},
["Guardians Aura [DNT]"] = {
459708,
},
["[DNT]Cancel Klaskin Close Enough"] = {
459711,
},
["Summon Gazlowe [DNT]"] = {
459715,
},
["Summon Renzik [DNT]"] = {
459716,
470506,
},
["Necrotic Cauldron"] = {
459720,
},
["[DNT] Scatter Treasure"] = {
459721,
459723,
459763,
459764,
},
["Reset Piping"] = {
459724,
},
["Huntmaster's Call"] = {
459730,
459731,
},
["[DNT] Investigate"] = {
459732,
474674,
474675,
474676,
},
["Summon Fenryr"] = {
459733,
459735,
},
["Summon Hati"] = {
459738,
459739,
},
["Phase Trap [DNT]"] = {
459740,
},
["[DNT] Clear Paperwork"] = {
459742,
},
["Black Blood Container"] = {
459744,
},
["[DNT] Conversation: Start 02"] = {
459745,
},
["[DNT] Conversation: Start 03"] = {
459746,
},
["Teleport to near Stormwind Harbor"] = {
459749,
459750,
459752,
},
["Boomball"] = {
459754,
465557,
1221380,
},
["Teleport to Dranosh'ar Blockade"] = {
459765,
459766,
459767,
},
["[DNT] Earthen Carry Cosmetic Random"] = {
459770,
463612,
},
["[DNT] Trigger Spell"] = {
459774,
},
["Pop [DNT]"] = {
459775,
1233275,
1233276,
},
["Cosmic Residue"] = {
459782,
},
["Penetrating Shots"] = {
459783,
},
["Ash Pile [DNT]"] = {
459786,
1225799,
},
["[DNT] Horde Skiff Crates"] = {
459788,
},
["[DNT] Horde Carry"] = {
459795,
},
["Rapid Fire Barrage"] = {
459800,
},
["Small Game Hunter"] = {
459802,
},
["[DNT] Quest Phase Interaction"] = {
459804,
},
["Power of the Thunder King"] = {
459809,
},
["Aiding Goblin"] = {
459812,
459815,
459816,
459817,
},
["[DNT] Enter Coreway Hall"] = {
459813,
},
["Severed Strands"] = {
459819,
462513,
462517,
462875,
474748,
},
["Send Events [DNT]"] = {
459820,
1232139,
1232912,
},
["[DNT] Ballista fire"] = {
459825,
},
["[DNT] Ballista area trigger"] = {
459826,
},
["Absorbing Engineers"] = {
459833,
459836,
},
["Darting Hurricane"] = {
459839,
459841,
},
["Companion Progression Grant"] = {
459840,
1222901,
},
["Driving Punch"] = {
459842,
},
["Grenade Juggler"] = {
470488,
470492,
1253246,
},
["Skewering Spikes"] = {
459849,
459853,
470388,
470399,
470402,
},
["[DNT] Credit send batch 2"] = {
459855,
},
["[DNT] Credit send Batch 3"] = {
459856,
},
["Add Page"] = {
459858,
},
["Teleport - Earthcrawl Mines (DNT)"] = {
459860,
},
["Teleport - Fungal Folly (DNT)"] = {
459863,
},
["Teleport - Kriegval's Rest (DNT)"] = {
459865,
},
["Teleport - Dread Pit - (DNT)"] = {
459866,
},
["Teleport - The Waterworks- (DNT)"] = {
459867,
},
["Merciless Blow"] = {
459870,
1217375,
1243770,
1249859,
},
["Teleport - The Sinkhole - (DNT)"] = {
459869,
},
["Teleport - Mycomancer Cavern - (DNT)"] = {
459871,
},
["Teleport - Nightfall Sanctum - (DNT)"] = {
459872,
},
["Vendor Stalker [DNT]"] = {
459873,
},
["Teleport - Skittering Breach - (DNT)"] = {
459874,
},
["Teleport - Spiral Weave - (DNT)"] = {
459876,
},
["[DNT] High Hollows Proximity Convo"] = {
459879,
},
["Teleport - The Underkeep- (DNT)"] = {
459880,
},
["Teleport - Tak-Rethan Abyss - (DNT)"] = {
459882,
470816,
},
["[DNT] Block Out Of Bounds"] = {
459883,
},
["Sic 'Em"] = {
461409,
1253138,
},
["Reaping Claws"] = {
459925,
},
["[DNT] Clear Hint Credit"] = {
459927,
462410,
463741,
465105,
465258,
468696,
469126,
472092,
},
["Carrying Plank"] = {
459928,
},
["[DNT] Horde Mug"] = {
459929,
},
["GBBG Scanner"] = {
459930,
},
["Sifting Through Muck"] = {
459935,
},
["Call Bikers"] = {
459943,
},
["[DNT] Summon Bikers"] = {
459945,
},
["Jetpack Joyride"] = {
459946,
471596,
471597,
},
["[DNT] Update Phases and Zone Auras"] = {
459947,
},
["Play Scene [MMD]"] = {
459951,
460128,
},
["Costume Change: Kobold"] = {
459965,
},
["Costume Change: Earthen General"] = {
459966,
},
["Costume Change: Lamplighter"] = {
459968,
},
["[DNT] Alliance Carry"] = {
459970,
},
["[DNT]Rappeling Rope Cosmetic (caster hand left to caster hand right)"] = {
459972,
1304343,
},
["[DNT] cancel Carrying Plank aura"] = {
459973,
},
["Winner BCT [DNT]"] = {
459979,
},
["Pre-mount BCT [DNT]"] = {
459980,
},
["[DNT] Ping Clone"] = {
459981,
},
["Kill Credit: Shipment Searched"] = {
459984,
},
["Manipulation"] = {
459985,
1262062,
},
["Hot Wheels"] = {
466368,
},
["Bilge Rat Banner"] = {
459996,
},
["[DNT]Snail Drogbar 1"] = {
460000,
},
["[DNT] Boss Above Ground"] = {
460007,
},
["[DNT] Summon Skitterling 01"] = {
460009,
},
["[DNT] Summon Skitterling 02"] = {
460010,
},
["[DNT] Summon Skitterling 03"] = {
460011,
},
["[DNT]Snail Drogbar 2"] = {
460012,
},
["G-99 Breakneck"] = {
1215279,
1215281,
1218373,
1218376,
1225618,
},
["[DNT] Clone Cleanup"] = {
460015,
},
["[DNT] Summon Nerubian 01"] = {
460016,
},
["[DNT] Summon Nerubian 02"] = {
460017,
},
["Costume Change: Kobyss"] = {
460019,
},
["Brace"] = {
460020,
1281377,
},
["Costume Change: Earthen Hero"] = {
460025,
},
["Costume Change: Skardyn"] = {
460029,
},
["Celebratory FX [DNT]"] = {
460030,
},
["(DNT) Kalecgos Arrives"] = {
460032,
},
["Beetle Swarm"] = {
460034,
460048,
460050,
},
["Inquire About Job Satisfaction"] = {
460037,
460042,
},
["Shock Maintenance"] = {
460044,
460046,
460061,
460454,
460489,
469428,
1215791,
1215792,
},
["Phase Shift [DNT]"] = {
460052,
},
["Picking Up Pick"] = {
460054,
},
["[DNT] Pickaxe Interact"] = {
460055,
460078,
},
["Claw Bash"] = {
460057,
},
["[DNT] Buried Object"] = {
460062,
460067,
460068,
460069,
460071,
},
["Aerial Onslaught"] = {
460063,
460065,
},
["[DNT] Torch Activation"] = {
460066,
},
["Doom Storm"] = {
460075,
462394,
462450,
462463,
462464,
463051,
472449,
472450,
472452,
},
["Slot Mining"] = {
460077,
1224373,
},
["AMP Test Spell 3 [DNT]"] = {
460079,
},
["Mining Slots"] = {
460080,
},
["Real Thing"] = {
460088,
460117,
},
["[DNT] AOE Snap"] = {
460089,
},
["[DNT] AOE Snapping"] = {
460090,
},
["Checking Leaderboard"] = {
460091,
},
["[DNT] Check Leaderboard"] = {
460093,
},
["For Da Horde"] = {
460095,
},
["Kill Anything Dat Squirms!"] = {
460096,
},
["Vol'jin Costume"] = {
460097,
},
["[DNT] Ride Boat"] = {
460098,
},
["[DNT] Detective Transition"] = {
460101,
},
["Earth Slam"] = {
460102,
},
["Burn Poster"] = {
460104,
},
["Lok'tar Ogar!"] = {
460113,
460713,
},
["What Magic Is This?"] = {
460114,
},
["Be Gone"] = {
460115,
},
["Tune-Up"] = {
460116,
465953,
},
["Carry Canister"] = {
460125,
468668,
469892,
},
["Give Debt Marker"] = {
460131,
},
["Explosive Treasure"] = {
460132,
},
["Give Back Debt Markers"] = {
460137,
460139,
460141,
1221439,
1221440,
},
["Crawler Mine Swarm"] = {
460138,
},
["Khadgar Costume"] = {
460147,
},
["Together, We Fight!"] = {
460148,
},
["Stop That"] = {
460149,
},
["Genn Greymane Costume"] = {
460151,
},
["This One's Mine!"] = {
460154,
},
["You Cannot Hide From Me!"] = {
460155,
},
["Jumpstart"] = {
460156,
462314,
469974,
1213591,
},
["E.M.P. Mortar"] = {
460159,
460165,
},
["Gallywix Costume"] = {
460166,
},
["Let That Be A Lesson To Ya!"] = {
460167,
},
["I Own This Town"] = {
460168,
},
["Say Hello To My Little Friend!"] = {
460169,
},
["Pay-Line"] = {
460181,
460418,
460619,
460620,
460621,
460660,
460672,
460674,
460779,
467942,
469982,
471407,
471408,
471411,
471414,
471415,
1215351,
1215352,
1215353,
},
["Play Scene [MMC]"] = {
460192,
},
["Prehistoric Comet"] = {
460196,
460202,
460206,
460224,
460225,
460226,
460227,
},
["[DNT] Time Dissolve In"] = {
460197,
},
["[DNT]Priory Entrance Conversation"] = {
460207,
},
["[DNT]Priory Entrance Conversation B"] = {
460208,
},
["[DNT]Priory Entrance Conversation C"] = {
460209,
460210,
},
["[DNT]Priory Dailcry LTs Defeated"] = {
460211,
},
["[DNT]Priory Dailcry Defeated"] = {
460212,
},
["Shadowgate"] = {
460370,
},
["[DNT]Priory Braunpyke Defeated"] = {
460214,
},
["[DNT]Priory Braunpyke Defeated B"] = {
460215,
},
["[DNT]Priory Braunpyke Resurrected"] = {
460216,
},
["[DNT]Priory Murrpray Defeated"] = {
460217,
},
["[DNT]Priory Murrpray Defeated B"] = {
460219,
},
["Important NPC [DNT]"] = {
460231,
},
["Washed Ashore"] = {
460233,
460236,
},
["[DNT] Summon Pit Crew"] = {
460237,
460238,
473643,
},
["[DNT] Noggenfogger's Recommendation"] = {
460242,
460243,
468883,
},
["[DNT] Bungee Jump Summon"] = {
460244,
460274,
460384,
460441,
},
["[DNT] Bungee Jump Ride"] = {
460245,
},
["[DNT] Create Recommendation"] = {
460246,
},
["Fog Veil"] = {
460250,
},
["Gritstorm"] = {
460251,
},
["<DNT> Invisible then Fade In [Earth]"] = {
460252,
},
["[DNT] Gain Review Cards"] = {
460253,
},
["Request Diner Review Cards"] = {
460255,
},
["[DNT] Bungee Jump Beam"] = {
460256,
460270,
},
["[DNT] Create Diner Card"] = {
460257,
460260,
},
["Retrieve Diner Cards"] = {
460259,
},
["Mote of Unrelenting Rage"] = {
460261,
460263,
460272,
},
["[DNT] fog field visual"] = {
460264,
},
["<DNT> Invisible - Teleport FX on cast then Fade In [Earth]"] = {
460268,
},
["Rising Dragon Sweep"] = {
460276,
460280,
},
["[DNT] Aemyra Gossip Reply"] = {
460279,
460284,
460292,
460293,
460294,
460295,
460296,
460297,
460299,
460300,
460301,
460302,
},
["[DNT] Stealth field Progress"] = {
460283,
},
["Delver's Bounty"] = {
460285,
460823,
460824,
460825,
460826,
460829,
460830,
460831,
473218,
1246363,
},
["[DNT] Stealth field Activation"] = {
460287,
},
["[DNT] 11.0 Z1 - Max Level - Fight Circle Chosen - Kor (RPS)"] = {
460307,
},
["[DNT] Ride Abandoned Minecart"] = {
460317,
},
["[DNT] Despawn Bungee Target Summon"] = {
460326,
},
["[DNT] Orweyna Bat Form Transform"] = {
460334,
1234234,
1234240,
},
["Pick Vehicle Seat Checking Creator [DNT]"] = {
460337,
},
["Toxic Effusion"] = {
460347,
460348,
},
["Mote of Overwrought Paranoia"] = {
460356,
460357,
463502,
},
["Void Degeneration"] = {
460358,
},
["Skittering Leap Avoidance"] = {
460361,
},
["Dimensional Bounds"] = {
460378,
},
["Summon Orweyna"] = {
460397,
460398,
1264634,
},
["Varian Wrynn Costume"] = {
460404,
},
["[DNT] Bungee Jump Cooldown"] = {
460405,
},
["The Game Has Changed"] = {
460410,
},
["Back Where You Came From!"] = {
460411,
},
["[DNT] Interrogation Aura"] = {
460412,
},
["[DNT] In cave Entrance"] = {
460414,
},
["[DNT] Abandon Bungee and Jump"] = {
460419,
},
["(DNT) Complete Objectives, Clear Props"] = {
460421,
},
["Binding Webs Edge"] = {
460425,
},
["Machine Oil"] = {
460429,
},
["Dissolve (DNT)"] = {
460434,
},
["[DNT] Found Scrapes"] = {
460437,
},
["High Roller!"] = {
460444,
},
["[DNT] Red Exclamation"] = {
460451,
},
["Activate B.I.R.D."] = {
460463,
},
["Deactivate B.I.R.D."] = {
460467,
},
["Hand of Provocation"] = {
460468,
463161,
463164,
},
["The Big Hit"] = {
460472,
},
["Shocking Field"] = {
461008,
461021,
471745,
471746,
1216655,
},
["(DNT) Complete Objectives, Clear Props 2"] = {
460479,
},
["(DNT) Complete Objectives, Clear Props 3"] = {
460483,
},
["Toss Ingredients"] = {
460484,
460832,
460834,
1214692,
1214701,
},
["(DNT) Ingredients Credit"] = {
460488,
1214710,
},
["E.N.H.A.N.C.E."] = {
460491,
},
["Weapon Safety Compliance Scan"] = {
460493,
},
["Uploadin' the Datas"] = {
460495,
},
["System Integrity Metric"] = {
460497,
},
["De-Energize [DNT]"] = {
460498,
460919,
},
["Bucket Armor"] = {
460518,
460519,
},
["Camouflaging Bucket"] = {
460520,
},
["Blackhand Costume"] = {
460524,
},
["Thieving Strike"] = {
460525,
},
["The Furnace Will Consume You!"] = {
460526,
},
["[DNT] Maintenance"] = {
460528,
460617,
1304336,
},
["That's All You Can Muster?"] = {
460530,
},
["Burn - You Will All BURN!"] = {
460532,
},
["Depleted Starlight"] = {
460536,
},
["Gul'dan Costume"] = {
460538,
},
["Rid Me Of These Pests!"] = {
460539,
},
["Costume Change: Nerubian"] = {
460540,
},
["Costume Change: Machine Speaker"] = {
460541,
},
["Let The Endgame Begin!"] = {
460542,
},
["Illegal Polish"] = {
460544,
},
["Velen Costume"] = {
460546,
},
["Carrying Spanner"] = {
460547,
},
["All Unite Under The Light"] = {
460548,
},
["Show Yourselves!"] = {
460549,
},
["Durotan Costume"] = {
460552,
},
["[DNT] RP Chat Bubble on Turalyon"] = {
460554,
},
["Reckless Brother!"] = {
460559,
},
["Kael'thas Costume"] = {
460563,
},
["This Was Child's Play"] = {
460564,
},
["Merely A Setback"] = {
460565,
},
["Arthas Costume"] = {
460570,
},
["Triple-Strength Cinderbrew"] = {
460571,
460579,
460606,
},
["Frostmourne Hungers..."] = {
460572,
},
["How Long Can You Fight It?"] = {
460573,
},
["Hope Wanes..."] = {
460574,
},
["Hardened Battlelynx"] = {
460575,
},
["Tirion Costume"] = {
460578,
},
["You Must Become... The Ashbringer..."] = {
460580,
},
["Help... Me..."] = {
460581,
},
["Felonious Fungus"] = {
460584,
},
["Professor Putricide Costume"] = {
460586,
},
["Great News, Everyone!"] = {
460588,
},
["That Was Unexpected!"] = {
460589,
},
["Mechanical Breakdown"] = {
460603,
},
["Unattended Contraband"] = {
460604,
},
["[DNT] Cosmetic - Drink In Chair"] = {
460611,
},
["Garrosh Hellscream Costume"] = {
460626,
},
["I Cannot Be Defeated"] = {
460627,
},
["I Am Your Death"] = {
460628,
},
["[DNT] Kill Tracker Visual"] = {
460634,
},
["Chen Stormstout Costume"] = {
460644,
},
["Children! Behave Yourselves!"] = {
460645,
},
["Oh. Are We There Already?"] = {
460646,
},
["Let's Roll!"] = {
460647,
},
["Captain Lancekat"] = {
460655,
460678,
460679,
465886,
465894,
},
["[DNT] Cosmetic Aura"] = {
460662,
460667,
460924,
460929,
467781,
467853,
467858,
1224651,
1224652,
1224686,
1227651,
1263896,
1270401,
1270410,
1270415,
1270417,
1270433,
1275628,
1275629,
1277253,
1277254,
1287457,
1301086,
},
["Chillburst Toss"] = {
460668,
1214847,
1223814,
1239307,
},
["Big Bada BOOM!"] = {
460669,
460781,
460854,
460867,
472664,
473524,
473526,
1221452,
1221454,
},
["Torn From Reality"] = {
460675,
},
["For The Alliance!"] = {
460680,
},
["You Need To Stop"] = {
460681,
},
["Anduin Wrynn Costume"] = {
460682,
},
["Summon Caretaker"] = {
460689,
},
["HELP!"] = {
460691,
},
["This Is The Price You Pay!"] = {
460695,
},
["Cosmic Simulacrum Ping"] = {
460696,
},
["RETREAT!"] = {
460701,
},
["Cosmic Simulacrum Ping (Movement)"] = {
460702,
},
["This Is Too Far!"] = {
460704,
},
["Baine Bloodhoof Costume"] = {
460705,
},
["Ebonhorn Costume"] = {
460706,
},
["[DNT] Cover Summon Caretaker"] = {
460707,
},
["We Should Really Keep Moving"] = {
460708,
},
["Together, We Will Banish Your Darkness!"] = {
460709,
},
["Saurfang Costume"] = {
460710,
},
["We Are The True Might Of Kalimdor"] = {
460711,
},
["I'm Too Old For This Nonsense"] = {
460712,
},
["Tyrande Costume"] = {
460714,
},
["Our Foes Will Know Our Fury"] = {
460715,
},
["Elune-adore"] = {
460716,
},
["We Will Kill Them All"] = {
460717,
},
["Magni Costume"] = {
460718,
},
["Send Event, trigger spell with delay [DNT]"] = {
460719,
460721,
},
["I'm Gonna Be Needin' Me Hammer"] = {
460722,
},
["That Doesnae Sound Good..."] = {
460723,
},
["Fight For Azeroth"] = {
460729,
},
["What News?"] = {
460730,
},
["Bolvar Costume"] = {
460731,
},
["Summon Stonebound"] = {
460732,
},
["[DNT] Cover Summon Stonebound"] = {
460733,
},
["Summon Depths Worker"] = {
460734,
},
["[DNT] Cover Summon Deeps Worker"] = {
460735,
},
["Summon Peacekeeper"] = {
460736,
},
["[DNT] Cover Summon Peacekeeper"] = {
460737,
},
["Summon Artisan"] = {
460738,
},
["[DNT] Cover Summon Artisan"] = {
460739,
},
["Summon Stormrider"] = {
460740,
},
["[DNT] Cover Summon Stormrider"] = {
460741,
},
["Summon Machine Speaker"] = {
460743,
},
["[DNT] Cover Summon Machine Speaker"] = {
460744,
},
["Summon Archivist"] = {
460745,
},
["[DNT] Cover Summon Archivist"] = {
460746,
},
["Summon Freysworn"] = {
460747,
},
["[DNT] Cover Summon Freysworn"] = {
460748,
},
["[DNT] Candle King Ambushes Player at Dungeon - Cancel"] = {
460775,
},
["[DNT] Summon Enzo"] = {
460777,
},
["[DNT] Maintain Summon: Enzo"] = {
460778,
},
["[DNT] Biker Wall Aura"] = {
460780,
},
["[DNT] Player Out of Bounds"] = {
460785,
},
["[DNT] Hologram On"] = {
460786,
1303003,
},
["Deflagration"] = {
460812,
},
["[DNT] Delayed Torch Activation"] = {
460792,
},
["Hologram Emitter"] = {
460796,
},
["Theater Troupe: CANCEL FALLBACK TIMER Aura [DNT]"] = {
460801,
},
["Update Zone Auras [DNT]"] = {
460810,
},
["[DNT] Skip Level Up Campaign"] = {
460816,
},
["Orweyna's Mark"] = {
460817,
},
["Uncovered Bounty"] = {
460818,
},
["[DNT] Cosmetic Aura - Blood Smash"] = {
460828,
460833,
},
["Cosmetic Wind"] = {
460841,
},
["[DNT] Skip Level Up Campaign + Launch Bread Crumb"] = {
460843,
},
["Cauldron Explosion (DNT)"] = {
460849,
},
["[DNT] Summon Sandworm"] = {
460853,
},
["[DNT] Rocket Shooter"] = {
460855,
1215472,
1215476,
},
["[DNT] Nerubian Cosmetic Aura"] = {
460857,
},
["Surveillance Target [DNT]"] = {
460861,
},
["Enhance Enable [DNT]"] = {
460870,
},
["Beach Trigger [DNT]"] = {
460874,
},
["Platform Trigger [DNT]"] = {
460875,
},
["Cave Trigger [DNT]"] = {
460876,
},
["[DNT] Match Minigame Visuals"] = {
460877,
},
["[DNT] Glow - All Classes"] = {
460882,
},
["[DNT] Heroes of Old Bronze Shader"] = {
460888,
},
["Superheated Coil"] = {
472938,
},
["Summon Fel Hunter (MA)"] = {
460897,
},
["Warband Bank Distance Inhibitor"] = {
460905,
465226,
},
["<DNT> On Task"] = {
460908,
},
["<DNT> Start Job"] = {
460911,
460915,
},
["Learn Warband Bank Distance Inhibitor (DNT)"] = {
460917,
465207,
},
["Unsteady Weaving"] = {
460920,
},
["<DNT> Cancel Task"] = {
460921,
},
["[DNT] Cosmetic Blood Pool"] = {
460934,
1304333,
},
["Talk to Lorewalker Cho"] = {
460935,
473765,
474136,
1215622,
},
["Exit Lorewalking"] = {
460937,
467538,
472432,
1271818,
1285819,
},
["[DNT] Data Bank"] = {
460943,
},
["Azerite Vein"] = {
460944,
},
["Mine Azerite"] = {
460945,
460946,
},
["[DNT] Data Brain"] = {
460947,
},
["[DNT] Check Paladins"] = {
460948,
},
["[DNT] Check Mages"] = {
460949,
},
["[DNT] Class Check Success"] = {
460950,
},
["[DNT] Check Warriors"] = {
460951,
},
["[DNT] Check Rogues"] = {
460952,
},
["[DNT] Check Hunters"] = {
460953,
},
["[DNT] Check Warlocks"] = {
460954,
},
["[DNT] Check Druids"] = {
460955,
},
["[DNT] Check Shamans"] = {
460956,
},
["[DNT] Check Priests"] = {
460957,
},
["[DNT] Boss Emote Passed Points 0 @ 300 yds"] = {
460958,
},
["[DNT] Spawn Warning"] = {
460959,
},
["Calibrate"] = {
460961,
},
["Level-up Campaign Skip"] = {
460971,
},
["Dark Lined Cuirass"] = {
460973,
460985,
},
["Theotar Costume"] = {
460978,
},
["Would You Care For A Spot Of Tea?"] = {
460979,
},
["How Rude!"] = {
460980,
},
["Denathrius Costume"] = {
460981,
},
["Ominous Laugh"] = {
460982,
},
["Well, What Have We Here?"] = {
460983,
},
["Clone Actionset"] = {
460986,
},
["(DNT) Water Elemental - Summon"] = {
460987,
},
["[DNT]Kill everything"] = {
460993,
},
["Jaina Summons Water Elemental [DNT]"] = {
460994,
},
["[DNT] Teleport to Zee-Zee Start Location"] = {
460995,
},
["Wrathion Costume"] = {
460996,
},
["Well Then. Let Us Get This Over With"] = {
460997,
},
["[DNT] Teleport + Fade to Black"] = {
460998,
468192,
468307,
},
["Ugh! I've Got Muck In My Boots. Disgusting!"] = {
460999,
},
["[DNT] Energy Override"] = {
461000,
},
["(DNT) Maintain Water Elemental"] = {
461001,
},
["Nozdormu Costume"] = {
461002,
},
["Another Time, Perhaps"] = {
461003,
},
["Time Is Of The Essence, Champion"] = {
461004,
},
["Kalecgos Costume"] = {
461007,
},
["Not Today!"] = {
461009,
},
["Fair Skies And Strong Winds"] = {
461010,
},
["Heated Hearthstone Hustle - On Accept"] = {
461011,
},
["Screen Effect - Abandon ZZ Vehicle and Return [DNT]"] = {
461012,
},
["Cosmetic - Reading - Upper Only [DNT]"] = {
461014,
},
["Dark Iron From Above - Abandon [DNT]"] = {
461015,
},
["Controlling the Water Elemental"] = {
461016,
},
["Story Node"] = {
461017,
},
["Empowered Frost Nova"] = {
461018,
},
["[DNT] Skip NO - Brann Response"] = {
461023,
},
["Bubble Geyser/Relic Hoarder"] = {
461024,
},
["[DNT] Skip YES - Brann Response"] = {
461025,
},
["(DNT) Summon Raging Gemsplitter"] = {
461026,
},
["Call Upon"] = {
461044,
},
["(DNT) Ping Elemental"] = {
461045,
},
["Spin To Win!"] = {
461060,
471720,
472102,
472180,
472181,
472182,
},
["Quiet Contemplation"] = {
461063,
},
["Operator Candle"] = {
461066,
},
["Fraud Detected!"] = {
461068,
464776,
},
["Lightning Swirl"] = {
461081,
461085,
},
["Reward: Shock and Flame"] = {
461083,
464772,
},
["Reward: Shock and Bomb"] = {
461091,
464801,
},
["Jaina Costume"] = {
461094,
},
["You Asked For It"] = {
461095,
},
["Bubble Geyser"] = {
461096,
},
["Reward: Coin and Shock"] = {
461101,
464809,
},
["The Swaying Span"] = {
461118,
461119,
467091,
},
["Lost Favor"] = {
461122,
},
["Cone of Webs - Silken Chain Weaver copy [DNT]"] = {
461136,
},
["Alleria's Void Portal [DNT]"] = {
461149,
},
["[DNT] Eye VFX"] = {
461157,
},
["[DNT] Eye Gouge"] = {
461159,
461160,
461161,
461162,
},
["[DNT] Lufsela speaks in unison"] = {
461169,
},
["(DNT) Kill Credit Repair Refiners"] = {
461171,
},
["Relic Hoarder"] = {
461175,
461182,
461184,
461186,
461204,
},
["Reward: Flame and Bomb"] = {
461176,
464804,
},
["Phase 2 Start Spell"] = {
461194,
},
["Phase 3 Start Spell"] = {
461195,
},
["Anub'arash Energize P2"] = {
461198,
},
["[DNT]11.0 Battle Pet Items and Unlock"] = {
461199,
},
["Skeinspinner Takazj Energize P2"] = {
461200,
},
["Skeinspinner Takazj Energize P3 First Loop"] = {
461201,
},
["[DNT] Cancel Glow"] = {
461210,
},
["[DNT] Pre-Event Cosmetic Visuals"] = {
461211,
464093,
},
["Anub'arash Energize P3"] = {
461212,
},
["Skeinspinner Takazj Energize P3 Second Loop"] = {
461213,
},
["[TEMPLATE] UI Event Toast"] = {
461222,
},
["Light (DNT)"] = {
461234,
},
["Summon Emerge"] = {
461236,
},
["Vicious Spiderling Emerge"] = {
461238,
},
["(DNT) Kill Credit: Memento Placed"] = {
461255,
},
["Summon Boats (DNT)"] = {
461259,
},
["Brainstorm"] = {
1215423,
1217227,
},
["Truth Prevails"] = {
461273,
},
["Low Power Aura [DNT]"] = {
461274,
},
["Explode [DNT]"] = {
461275,
473755,
},
["Carrying Towels [DNT]"] = {
461286,
1304326,
},
["Liberation"] = {
461287,
461471,
1256761,
},
["Emote Kneel Proto Ram [DNT]"] = {
461296,
},
["Carrying Scrap"] = {
461310,
},
["Scrap Collector"] = {
461311,
},
["[DNT] Fighting"] = {
461319,
},
["[DNT] Scrap VFX"] = {
461320,
},
["Pickup Scrap"] = {
461321,
},
["Start Conversation: Khadgar and Jaina Summon Boats (DNT)"] = {
461331,
},
["(DNT) Kill Credit: Player Picked Items"] = {
461332,
},
["Torch of Pyrreth"] = {
461356,
},
["Apply Phase [DNT]"] = {
461380,
},
["Cosmic Simulacrum Ping (Damage)"] = {
461385,
},
["Reward: Flame and Coin"] = {
464806,
},
["Stormwind"] = {
461393,
470994,
},
["Reward: Coin and Bomb"] = {
461395,
464810,
},
["[DNT][DNT] Sad Face Aura"] = {
461398,
},
["[DNT] UI Event Toast"] = {
461399,
461400,
461410,
461411,
461412,
461413,
461414,
461415,
461416,
1215264,
1215293,
1215294,
1215295,
1215296,
1215297,
1215298,
1215299,
1215300,
1215301,
1215302,
1215303,
},
["Campaign [DNT]"] = {
461417,
},
["[DNT] Bounty Rumor - Completion"] = {
461418,
},
["[DNT] Bounty Rumor - Accept"] = {
461419,
},
["[DNT] Espionage Rumor - Accept"] = {
461420,
},
["[DNT] Espionage Rumor - Completion"] = {
461421,
},
["[DNT] Disruption Rumor - Accept"] = {
461422,
},
["[DNT] Disruption Rumor - Completion"] = {
461423,
},
["Convoy Conversation Timer [DNT]"] = {
461427,
},
["Quest Convo Push [DNT]"] = {
461428,
},
["Stagshell Pheromones - Triggered [DNT]"] = {
461429,
},
["Flyer Pheromone - Triggered [DNT]"] = {
461430,
},
["(DNT) Items Placed Kill Credit"] = {
461435,
},
["KC: Talk to Gnawbles"] = {
461436,
},
["Free Wax"] = {
461440,
},
["Debug Vehicle Power [DNT]"] = {
461441,
},
["Portal to Dornogal"] = {
461443,
},
["Reading Pamphlet"] = {
466422,
},
["(DNT) Toss Spanner Credit"] = {
461449,
},
["(DNT) Toss Bolts Credit"] = {
461450,
},
["Ruby Chip"] = {
461451,
},
["(DNT) Carry Kaja Credit"] = {
461452,
},
["Speed Bonus [DNT]"] = {
461455,
},
["Conditioned Kneel [DNT]"] = {
461468,
},
["Explosive Escape"] = {
461472,
461473,
},
["Rolling Rubbish"] = {
461479,
461536,
464733,
465344,
465434,
465621,
465622,
465623,
465624,
465625,
465742,
465744,
465745,
465746,
465840,
465842,
467736,
1217684,
1217686,
1218325,
1218326,
1218327,
},
["[DNT] Nola's Last Wish"] = {
461483,
},
["Cultivated Poisons"] = {
461501,
461504,
461950,
},
["Diminucap Spores"] = {
461488,
},
["Pick up Bomb"] = {
461494,
},
["Pick up Hand of Gob Beacon"] = {
461495,
},
["Pick up Tesla"] = {
461497,
},
["Rope Pull"] = {
461503,
},
["Flame [DNT]"] = {
461509,
},
["Mushroom Visual [DNT]"] = {
461514,
},
["Water Visual [DNT]"] = {
461527,
},
["Seen!"] = {
461539,
},
["Trash Pile"] = {
461545,
464850,
464859,
},
["Armament Removal"] = {
461547,
},
["[DNT] Entry Sound"] = {
461548,
},
["More Rubbish"] = {
461549,
},
["[DNT][DNT] Detect Sad Face Aura"] = {
461550,
},
["Alexstrasza Costume"] = {
461556,
},
["Embrace Hope"] = {
461557,
},
["Do You Think I Have Big Mom Energy?"] = {
461558,
},
["Do You Not See?"] = {
461560,
},
["Sylvanas Costume"] = {
461561,
},
["Convenient"] = {
461562,
},
["We Will Bring The Alliance To Its Knees"] = {
461563,
},
["Alyx Zone [DNT]"] = {
461568,
},
["[DNT] Achievement Dummy"] = {
461573,
},
["Ja'serah Starting Energy"] = {
461582,
},
["Nerubian Air Traffic Control"] = {
461583,
},
["Boon of the Earthborn"] = {
461584,
461589,
},
["Corpse Catcher Teleport [DNT]"] = {
461585,
},
["Corpse Catcher Trigger [DNT]"] = {
461586,
},
["Ah, My Loyal Hero"] = {
461592,
},
["I Always Hit My Mark"] = {
461593,
},
["Mix Noggenfogger Deluxe Convo [DNT]"] = {
461595,
},
["You Had Your Chance To Run"] = {
461597,
},
["I Know What Must Be Done"] = {
461599,
},
["Cataloger Complete"] = {
461603,
461609,
461610,
461611,
465617,
465618,
465619,
465620,
},
["Kill Credit - Basalteous"] = {
461612,
},
["Tough Battle"] = {
461639,
},
["(DNT) Summon Jazz Mokkitz"] = {
461732,
},
["[DNT] Despawn Enzo"] = {
461745,
},
["Gatling Wand"] = {
461757,
461759,
},
["R.P.G.G."] = {
461780,
461790,
461792,
1216038,
1216039,
1216040,
},
["Jump! (DNT)"] = {
461786,
},
["[DNT][DNT] Fear Face Aura"] = {
461794,
},
["[DNT][DNT] Mad Face Aura"] = {
461795,
},
["Glyph of Dread"] = {
461799,
461831,
461846,
},
["Shrunk!"] = {
1249009,
},
["[DNT][DNT] Detect Mad Face Aura"] = {
461802,
},
["[DNT][DNT] Detect Fear Face Aura"] = {
461803,
},
["[DNT][DNT] Need Item Aura"] = {
461804,
},
["[DNT][DNT] Detect Need Item Aura"] = {
461806,
},
["(DNT) Instakill T0"] = {
461811,
},
["Web Bomb Checker"] = {
461832,
},
["(DNT) De-Summon QG Jazz"] = {
461835,
},
["[DNT] Whispers of Xal'atath"] = {
461837,
},
["Phase Stun"] = {
461838,
464121,
},
["Trigger Stun [DNT]"] = {
461840,
},
["[DNT]Xal'atath Keystone Start"] = {
461847,
},
["Weekly Activity"] = {
461848,
1239744,
},
["[DNT] Summon Ooze"] = {
461871,
},
["Seeping Transfusion"] = {
461876,
},
["Axe Strike"] = {
461882,
},
["Fire Bolt!"] = {
461883,
461912,
},
["Man Ballista"] = {
461887,
},
["Forging a Pact"] = {
461898,
},
["Credit Validation [DNT]"] = {
461901,
462651,
},
["Shadowing"] = {
461908,
},
["[DNT]Xal'atath Timer Failed"] = {
461909,
},
["Loaded"] = {
461911,
},
["Call for Caustic Bolt"] = {
461915,
},
["Xal'atath's Bargain: Ascendant"] = {
461916,
461918,
461930,
461936,
1272893,
},
["[DNT]Xal'Atath Dissolve In"] = {
461952,
461987,
},
["Call for Frostshard Bolt"] = {
461954,
},
["Call for Barbed Bolt"] = {
461955,
},
["Caustic Bolt"] = {
461963,
462024,
471178,
},
["[DNT] 11.0 Raid - Sound Squisher"] = {
461965,
471295,
},
["Accurately Costumed"] = {
461967,
},
["Cancel Fade Out + In (Until Canceled)"] = {
461969,
},
["[DNT]Xal'Atath Dissolve Out"] = {
461979,
461988,
},
["Warband Contract"] = {
461991,
},
["[DNT] Hardhead Mole Defeated Cosmetic"] = {
461995,
},
["[DNT][DNT] You've Got Mail Aura"] = {
461996,
},
["[DNT][DNT] Detect You've Got Mail Aura"] = {
461997,
},
["[DNT] Jetpack Flames"] = {
462000,
},
["Frostshard Bolt"] = {
462025,
471179,
},
["Barbed Bolt"] = {
462018,
462026,
471180,
},
["(DNT) Weaken Enemy Spell Override"] = {
462019,
},
["Azj-Kahet's Whisper"] = {
462028,
462029,
},
["Dungeon"] = {
462046,
1242420,
},
["Cosmetic Zaps [DNT]"] = {
462047,
},
["Darktide Pebble"] = {
462051,
},
["Kill Credit: Queen Ansurek"] = {
462054,
},
["Sunspark Candle"] = {
462057,
},
["Bubbling Mycobloom Culture"] = {
462121,
},
["Petal Powder"] = {
462122,
},
["Smothered Light"] = {
462129,
},
["Kneel Channel"] = {
462133,
},
["Dispatch (Coup de Grace)"] = {
462140,
462239,
462240,
},
["Ebb of Energy"] = {
462147,
},
["Hone the Movement"] = {
462152,
},
["Grant Healthstone [DNT]"] = {
462157,
},
["Terrible Visage"] = {
462159,
},
["Summon Ordained"] = {
462170,
},
["[DNT] Cover Summon Ordained"] = {
462171,
},
["Best Friend"] = {
462173,
},
["Food and Drink"] = {
462177,
},
["[DNT][DNT] Happy Face Aura"] = {
462217,
},
["[DNT][DNT] Detect Happy Face Aura"] = {
462218,
},
["Corrosive Spittle"] = {
462232,
1240566,
},
["Eviscerate (Coup de Grace)"] = {
462241,
462242,
462243,
},
["Blood Discharge"] = {
462267,
463897,
464604,
464605,
464610,
464612,
464616,
},
["Carrying Caustic Bolt"] = {
462269,
},
["Carrying Frostshard Bolt"] = {
462270,
},
["Carrying Barbed Bolt"] = {
462271,
},
["[DNT] Gun"] = {
462284,
},
["Corpse Phase Viewer Aura [DNT]"] = {
462288,
},
["Corpse Phase Enabler Aura [DNT]"] = {
462290,
},
["[DNT][DNT] Needs Information Aura"] = {
462291,
},
["[DNT][DNT] Detect Needs Information Aura"] = {
462292,
},
["Trigger Phase Trap"] = {
462296,
462297,
462298,
462304,
464217,
464221,
},
["Kalecgos' Mirror Images"] = {
462300,
},
["[DNT]Place Retainer - Dog"] = {
462301,
},
["[DNT][DNT] 95.0 - Housing - Summon Dog Aura (RPS)"] = {
462303,
},
["The Unseeming"] = {
462306,
},
["Scrying for Survivors"] = {
462313,
},
["Arachnophobia Confirmation [DNT]"] = {
462315,
},
["Small Ebb"] = {
462336,
},
["Small Flow"] = {
462338,
},
["[DNT] Finale Client Scene - will watch cutscene kill credit"] = {
462339,
},
["Cyrce's Circlet"] = {
468666,
},
["Ambush! (DNT)"] = {
462343,
},
["Living Magma"] = {
469764,
},
["Bomb-and-Chain"] = {
462347,
462436,
462437,
462451,
},
["Grant Crystalforged Cauldron"] = {
462350,
},
["Elemental Resistance"] = {
462368,
462568,
},
["Phase Trap"] = {
462382,
1246577,
},
["Nerub-ar Finery Catchup"] = {
462389,
462390,
},
["[DNT] Kill Credit - Progress Bar"] = {
462406,
464959,
465103,
465257,
},
["Ancient Runes"] = {
462413,
462414,
462417,
},
["[DNT]Q01 Proxy Convo"] = {
462421,
},
["[DNT]Q01 Accept Convo & Event Push"] = {
462427,
},
["[DNT] Gain Renown Rank"] = {
462431,
},
["Seahorn Credit [DNT]"] = {
462432,
462433,
},
["First Ascendant"] = {
462440,
},
["Preeminence"] = {
462443,
},
["[DNT] Cancel Prismatic Codex"] = {
462444,
},
["[DNT]Despawn self"] = {
462447,
},
["RestartQuest [DNT]"] = {
462452,
},
["Reactive Warding"] = {
462454,
462477,
462479,
},
["[DNT] Earthen Metal Bar Cosmetic Aura"] = {
462456,
},
["[DNT]Q04 Copters Destroyed"] = {
462458,
},
["Entrepreneur Inc."] = {
462465,
464720,
},
["[DNT] General - Level 5 Unlock"] = {
462466,
},
["[DNT] General - Level 6 Unlock"] = {
462468,
},
["[DNT] General - Level 7 Unlock"] = {
462470,
},
["[DNT] General - Level 8 Unlock"] = {
462471,
},
["[DNT] Vizier - Level 5 Unlock"] = {
462473,
},
["[DNT] Vizier - Level 6 Unlock"] = {
462474,
},
["[DNT] Vizier - Level 7 Unlock"] = {
462475,
},
["[DNT] Vizier - Level 8 Unlock"] = {
462476,
},
["Benatauk Zone [DNT]"] = {
462483,
},
["Nerubian Flyers Scene Static (DNT)"] = {
462487,
},
["[DNT] Weaver - Level 5 Unlock"] = {
462490,
},
["[DNT] Weaver - Level 6 Unlock"] = {
462491,
},
["[DNT] Weaver - Level 7 Unlock"] = {
462492,
},
["[DNT] Weaver - Level 8 Unlock"] = {
462493,
},
["[DNT] Ready to Interact"] = {
462496,
},
["Ruby Gift"] = {
462499,
},
["Imbued Iron Energy"] = {
462500,
},
["[DNT] Summon Inventor"] = {
462502,
},
["[DNT] Maintain Summon Inventor"] = {
462503,
},
["[DNT] Cancel Summon Inventor"] = {
462507,
},
["Dark Prayer"] = {
462640,
462663,
464291,
472235,
},
["[DNT][DNT] Hearts"] = {
462512,
},
["Howl of the Pack"] = {
462515,
},
["Cancel Rats Transform [DNT]"] = {
462524,
},
["Seabed Leviathan's Citrine"] = {
462963,
},
["Legendary Skipper's Citrine"] = {
462962,
},
["Cosmic Rupture"] = {
462554,
},
["No Combat Despawn"] = {
462544,
},
["[DNT] Can Start Q05 Conversation"] = {
462550,
},
["Caustic Bolts"] = {
462551,
},
["[DNT] Start Q05 Conversation"] = {
462557,
},
["11.1 - LS03 - Ping Humphrey for Rat Transform Conv [DNT]"] = {
462559,
},
["[DNT] High Hollows NPC Convo Proximity"] = {
462571,
},
["Portal to Twilight Highlands"] = {
462573,
},
["11.1 - LS03 - Ping Alley Rat for Gossip Response [DNT]"] = {
462574,
},
["[DNT]Q06 Proxy Convo"] = {
462575,
},
["White Water"] = {
462587,
},
["Mod Scale 80%"] = {
462591,
},
["Mod Scale 60%"] = {
462592,
},
["Pre-Expert Goldmine"] = {
462595,
},
["[DNT] In RP Combat"] = {
462597,
},
["Breakable WA2HIdle"] = {
462601,
},
["Mod Scale 20%"] = {
462602,
},
["[DNT] Arena Leash Trigger"] = {
462604,
},
["11.1 - LS03 - Ping Objective Rat for Quest Complete [DNT]"] = {
462606,
},
["Barbed Bolts"] = {
462607,
},
["Frostshard Bolts"] = {
462608,
},
["Here Fishy!"] = {
462612,
},
["Can Load Ballista"] = {
462613,
},
["Signal Flare Cosmetic"] = {
462616,
},
["Swooning"] = {
462617,
},
["Portal to Silvermoon"] = {
462618,
1234255,
1258128,
1262778,
1286187,
},
["Break Outttt!"] = {
462624,
},
["Reaching Into the Portal"] = {
462625,
462731,
},
["Reduce Size - Cosmetic - Kevin Is Hungry"] = {
462626,
},
["RP Chat Bubble on Moira (MMD)"] = {
462629,
},
["Hot Dog On a Stick"] = {
462641,
},
["Enveloped in Darkness"] = {
462642,
462646,
463441,
463443,
},
["[DNT] Arena Leash Cosmetics"] = {
462645,
},
["[DNT] Dummy Cosmetic Aura (KGR)"] = {
462648,
471261,
},
["[DNT]Shield"] = {
462662,
1279221,
},
["[DNT]Despawn Explosion"] = {
462669,
},
["Xal'atath's Bargain: Voidbound"] = {
462670,
462671,
462828,
463409,
463410,
1263417,
1263419,
1263422,
},
["Wax Grab"] = {
462672,
462676,
},
["Aqua Beam [DNT]"] = {
462680,
},
["Crystal of Oblivion"] = {
462681,
463693,
463703,
463770,
464002,
465532,
474316,
474324,
},
["Hitting Up Lil Wick"] = {
462682,
},
["Disoriented (DNT)"] = {
462688,
},
["Spontaneous Explosion"] = {
462690,
462706,
},
["Commune With Azeroth"] = {
462694,
462702,
463302,
},
["[DNT] Applying Honey Salve - Sound"] = {
462703,
},
["Lil Wick Out"] = {
462705,
},
["Rich Wax Vein"] = {
462732,
462738,
462749,
462751,
},
["Blood-Infused Strikes"] = {
462735,
},
["(DNT) Complete Objectives, Clear Portals"] = {
462740,
},
["Skardyn Swarm"] = {
462743,
},
["Alice Grillspark Name [DNT]"] = {
462745,
},
["Frequency Fury"] = {
462747,
},
["Stone and Rock"] = {
462756,
462809,
},
["Encasing Cold"] = {
462762,
},
["Arctic Snowstorm"] = {
462764,
462767,
},
["RP Chat Bubble on Moira (MMC)"] = {
462766,
},
["Trial of Burning Light"] = {
462783,
},
["RP Chat Bubble on Magni (MDH)"] = {
462769,
},
["Surveying Beam"] = {
462770,
462771,
},
["Malfunctioning Defense Turret"] = {
462772,
462794,
462795,
},
["Note Read Credit"] = {
462773,
},
["Reading..."] = {
462774,
},
["Targeting Trigger (DNT)"] = {
462775,
462777,
462789,
1232063,
},
["Ascending Air"] = {
462791,
},
["Enhanced Imbues"] = {
462796,
},
["Send Event (DNT)"] = {
462798,
1236997,
1240346,
},
["Dispel Polymorph"] = {
462801,
},
["Create Kaja Can [DNT]"] = {
462805,
},
["Vizier's Supremacy"] = {
462806,
},
["Weaver's Prodigy"] = {
462810,
},
["[DNT] Quiet Suicide"] = {
462812,
1232041,
},
["[DNT] Player Detection"] = {
462819,
1217757,
},
["General's Bulwark"] = {
462821,
462823,
},
["Cracked Carapace"] = {
462822,
1279516,
1280275,
},
["Breakable WAGuardStand 02"] = {
462825,
},
["0.x.x - Quest - Template - Uproot Interact (Copy Me) [DNT]"] = {
462829,
},
["Firelord's Shield"] = {
462836,
},
["Cosmetic - WABound02 (With Shackles) Breakable"] = {
462837,
},
["Fusion of Elements"] = {
462840,
},
["Broodmother's Barrier"] = {
462842,
},
["Lich King's Bulwark"] = {
462849,
},
["Skyfury"] = {
465660,
465661,
},
["Pot Shot"] = {
462859,
},
["Elemental Unity"] = {
462866,
},
["Everlasting Elements"] = {
462867,
},
["Queen's Coffers"] = {
462874,
},
["Abandon Titan Contaiment [DNT]"] = {
462876,
},
["Summon Handsome Crog"] = {
462878,
},
["Handsome Crog"] = {
462880,
},
["Arcane Entanglement"] = {
462884,
},
["Cemetery Override (DNT)"] = {
462886,
},
["[DNT] Arcane Dome"] = {
462888,
1273122,
},
["[DNT] Idol Active But Mounted"] = {
462889,
},
["Create Garrison: Artifact, Alliance"] = {
462919,
},
["Create Garrison: Artifact, Horde"] = {
462920,
},
["[DNT] Medpack"] = {
462930,
},
["Throw Medpack"] = {
462931,
},
["[DNT] Area Triggers"] = {
462945,
1267071,
},
["[DNT] Run Detection"] = {
462946,
},
["Spawn of Bael'Gar"] = {
462966,
},
["Molten Heart"] = {
463115,
463130,
},
["Giant Strike"] = {
462974,
466824,
},
["Black Blood Infusion"] = {
462998,
},
["Waxy Motherload"] = {
463015,
463016,
463017,
463018,
463019,
463020,
463023,
},
["Already Got Normal Reward"] = {
463021,
},
["Kill Credit to Party [DNT]"] = {
463046,
},
["Kill Credit to Self [DNT]"] = {
463047,
},
["Bellowing Slam"] = {
463052,
},
["Steelshard Grenade"] = {
463055,
},
["Bloodthirsty Cackle"] = {
463058,
463061,
464996,
},
["Entropic Empowerment"] = {
463062,
},
["Loyal"] = {
463070,
},
["[DNT] You've done it now"] = {
463072,
},
["Worldsoul Motes"] = {
463076,
463089,
},
["Earthshaking Charge"] = {
463081,
463084,
463088,
463093,
463094,
463099,
},
["[DNT] Form Bounds Trigger"] = {
463091,
},
["[DNT] Applying Elemental Salve - Sound"] = {
463097,
},
["[DNT] Find Friend"] = {
463106,
463107,
},
["Cast Queue: Relic of Uldum"] = {
463114,
},
["Disentangling"] = {
463125,
},
["Meadery Transition [DNT]"] = {
463147,
},
["Cast Queue: Brann's Epic Egg"] = {
463151,
},
["Snapping Leash"] = {
463153,
},
["Kaheti Excavation"] = {
463166,
},
["Buoyed"] = {
463167,
1217135,
},
["Windy Vortex"] = {
463170,
},
["Mana Bomb Channel - Scroll  (DNT)"] = {
463172,
},
["[DNT] Artifact Fragments Found"] = {
463174,
},
["Stag Flip"] = {
463176,
},
["(DNT) Mana Bomb Puzzle Solved"] = {
463180,
},
["Mass Bombardment"] = {
463184,
},
["[DNT] Attempt Dig"] = {
463187,
},
["[DNT] See"] = {
463188,
},
["[DNT] Dig"] = {
463189,
},
["Cast Queue: Ancient Weapon Oil"] = {
463197,
},
["Protector of the Mists"] = {
463208,
},
["Expeditionary Spoils"] = {
463212,
463213,
},
["Break Shell"] = {
463216,
463222,
},
["Wind Door"] = {
463225,
},
["Abandon Vehicle and Return [DNT]"] = {
463226,
},
["Splintered"] = {
463227,
},
["Waterwalking"] = {
463229,
463231,
1216701,
},
["Cast Queue: Gryphadin's Battle Harness"] = {
463234,
},
["(DNT) Kill credit: Artifacts Destroyed"] = {
463235,
},
["Mist Ward"] = {
463256,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - INSIDE BAY 2. PING BACK TO VEHICLE"] = {
463237,
},
["Inside Bay - Teleport and Screen Effect [DNT]"] = {
463238,
},
["Major Ability CDR"] = {
463240,
463241,
},
["Steam Boost"] = {
463243,
463246,
},
["Assist Orweyna"] = {
463259,
463279,
463282,
463284,
463421,
1219529,
},
["Assisting Orweyna"] = {
463260,
463280,
463281,
463283,
},
["Play Video [DNT]"] = {
463263,
474079,
},
["[DNT] Reward Credit: Wave 5"] = {
463264,
},
["[DNT] Reward Credit: Wave 10"] = {
463266,
},
["[DNT] Reward Credit: Wave 15"] = {
463267,
},
["[DNT] Reward Credit: Wave 20"] = {
463268,
},
["Unlock Pacts"] = {
463271,
},
["Nature Cosmetic [DNT]"] = {
463277,
},
["[DNT] Terrors of Old Bronze Shader"] = {
463286,
},
["[DNT] Pre-Event Cosmetic Visuals (Boss)"] = {
463287,
},
["[DNT] Kel'Thuzad Spawn In"] = {
463288,
},
["[DNT] Chromie Cast Cosmetic"] = {
463289,
},
["[DNT] No Fall Damage"] = {
463290,
1237185,
},
["[DNT] Collect Projection"] = {
463291,
},
["[DNT] Player Choice"] = {
463296,
1225212,
},
["[DNT] Complete Quest"] = {
463305,
463306,
463309,
},
["[DNT] Weave-Rat Cache Complete"] = {
463314,
},
["Shutdown Personal Phase"] = {
463319,
},
["Orweyna Roots Spell Maintain [DNT]"] = {
463321,
463337,
},
["Orweyna Ritual"] = {
463333,
463340,
},
["Ability: Woven Cocoon"] = {
463343,
},
["City Rumors"] = {
463344,
463372,
463385,
},
["Pheromones: High Hollows"] = {
463345,
463386,
},
["Treasures: Weave-Rat Caches"] = {
463346,
},
["[DNT]Cancel Orweyna Summon Aura"] = {
463347,
},
["The Weaver's Request"] = {
463348,
},
["Notoriety Pays Off"] = {
463349,
463378,
463390,
},
["AI Objective Found"] = {
463350,
},
["World Buff: Weaver's Prodigy"] = {
463354,
},
["The Weaver's Legacy"] = {
463355,
},
["Mount: Widow's Undercrawler"] = {
463358,
},
["Title: Silksinger"] = {
463359,
},
["Spymaster's Severed Thread"] = {
463360,
},
["World Buff: Weaver's Tutelage"] = {
463361,
},
["[DNT] Create Trait Config"] = {
463363,
463566,
463567,
1278802,
1279717,
1279726,
1284177,
1291789,
},
["Potion of Intense Emotions"] = {
463364,
},
["Potion of Truth"] = {
463368,
},
["Rasha'nan"] = {
463369,
463398,
},
["Test Marker"] = {
463370,
},
["Ability: Heavy Ordnance"] = {
463371,
},
["Pheromones: The Skeins"] = {
463374,
},
["Treasures: Forgotten Memorials"] = {
463375,
},
["The General's Order"] = {
463376,
},
["World Buff: General's Phalanx"] = {
463377,
},
["World Buff: General's Bulwark"] = {
463379,
},
["The General's Conviction"] = {
463380,
},
["Mount: Heritage Undercrawler"] = {
463381,
},
["Title: Anub"] = {
463382,
},
["Crypt Lord's Severed Thread"] = {
463383,
},
["Ability: Unstable Concoction"] = {
463384,
},
["Treasures: Kaheti Excavations"] = {
463387,
},
["The Vizier's Entreaty"] = {
463388,
},
["World Buff: Vizier's Savvy"] = {
463389,
},
["World Buff: Vizier's Supremacy"] = {
463391,
},
["The Vizier's Resolve"] = {
463392,
},
["Mount: Royal Court Undercrawler"] = {
463393,
},
["Title: Hand of the Vizier"] = {
463394,
},
["Executor's Severed Thread"] = {
463395,
},
["[DNT] Zone Aura: Data Clean Up"] = {
463401,
468567,
1217006,
},
["Rock Reviver"] = {
463405,
474679,
},
["Cosmetic - Teleport - Bomb (Bigger)"] = {
463411,
},
["Bad Monkey"] = {
463427,
463431,
464124,
},
["[DNT] Confirmation"] = {
463450,
463451,
463452,
463453,
463454,
},
["Enrage Countdown Hidden Aura [DNT]"] = {
463456,
},
["11.1 - LS03 - Ping Alice the Rat for Non Rat Gossip Response [DNT]"] = {
463458,
},
["Apex of Entropy"] = {
463459,
},
["Has Aura 01 - Crystal (DNT)"] = {
463460,
},
["Entropic Vulnerability"] = {
463461,
},
["Cancel Aura - 01 - Crystals (DNT)"] = {
463463,
},
["Seismic Vulnerability"] = {
463464,
},
["[DNT] Flag quest"] = {
463467,
},
["[DNT] Fog Cave Teleport Safety"] = {
463468,
},
["[DNT] Dodge"] = {
463474,
},
["Has Aura 02 - Necklace (DNT)"] = {
463476,
},
["[DNT][DNT] Remove Beans from Inventory"] = {
463477,
},
["Has Aura 03 - Notes (DNT)"] = {
463478,
},
["Cancel Aura - 02 - Necklace (DNT)"] = {
463479,
},
["Cancel Aura - 03 - Notes (DNT)"] = {
463480,
},
["Souvenir Seafarer's Hat"] = {
463483,
},
["[DNT] Gray Exclamation"] = {
463485,
},
["Cancel Aura - All Props (DNT)"] = {
463494,
},
["[DNT] Button"] = {
463511,
},
["[DNT] Flavor - Holding Ingot"] = {
463521,
},
["Prismatic Blessing"] = {
463525,
},
["Ruby Blessing"] = {
463526,
463528,
},
["[DNT] Earthen Pitchfork Shoveling"] = {
463527,
},
["[DNT] Flavor - Holding Gem"] = {
463530,
},
["Flex! [DNT]"] = {
463532,
},
["Flex!"] = {
463533,
},
["Obsidian Blessing"] = {
463534,
},
["[DNT] Inspect Gem"] = {
463535,
},
["[DNT] Incorrect"] = {
463538,
463727,
},
["Stomped!"] = {
463539,
},
["[DNT] Alarm Visual"] = {
463540,
},
["Emerald Blessing"] = {
463541,
463542,
},
["[DNT]Kordac Energy"] = {
463544,
},
["Azure Blessing"] = {
463545,
},
["Arcane Interference"] = {
463547,
},
["1"] = {
463549,
463551,
},
["<DNT> Flag Tracking Quest"] = {
1243964,
1277864,
1277865,
1277866,
1277867,
},
["[DNT] Update Name"] = {
463575,
},
["Show Experience Bar"] = {
463583,
},
["Health Balancer [DNT]"] = {
463601,
},
["[DNT] UI Dummy Spell"] = {
463614,
},
["Coffee"] = {
463616,
},
["The Weaver's Trove"] = {
463619,
},
["Summon Restless Pebbles"] = {
463630,
},
["Delete Items (DNT)"] = {
463635,
463636,
},
["Steam Immunity"] = {
463637,
},
["Elemental Revival"] = {
463642,
},
["Tear Down This Garish Statue"] = {
463646,
1213781,
1224128,
},
["Void Stealth [DNT]"] = {
463647,
},
["Statue Kill Credit [DNT]"] = {
463648,
},
["Dummy Ping - Current Target [DNT]"] = {
463650,
1217465,
},
["AICast - Current Target [DNT]"] = {
463651,
1217466,
},
["[DNT] Coward Trigger"] = {
463653,
},
["Summon Hot Air Balloon [DNT]"] = {
463654,
1217467,
},
["Summon Aysa [DNT]"] = {
463655,
1217488,
},
["[DNT] Flag"] = {
463656,
464263,
464264,
464265,
464266,
1302814,
1302828,
1302855,
},
["[DNT] Unflag"] = {
463657,
1218065,
},
["Observed"] = {
463658,
},
["The General's Trove"] = {
463659,
},
["Reverse Cast Ride Vehicle, Seat 2 [DNT]"] = {
463660,
1217471,
},
["[DNT]Affix Version Picker"] = {
463662,
},
["[DNT] Silithus Skybox"] = {
463666,
},
["The Vizier's Trove"] = {
463668,
},
["Play Conversation (DNT)"] = {
463671,
},
["Input Sequence"] = {
463672,
470840,
470841,
},
["Pull It Down!"] = {
463675,
},
["[DNT]Enemy Targeter"] = {
463687,
},
["Vehicle Ride - Dummy Ping [DNT]"] = {
463688,
1217468,
},
["Vehicle Ride - Teleport [DNT]"] = {
463689,
1217492,
},
["[DNT]Orb Summoner"] = {
463690,
},
["[DNT] Treasure Found"] = {
463702,
},
["Crystal Of Oblivion"] = {
463704,
463705,
},
["2"] = {
463707,
463716,
},
["3"] = {
463708,
463717,
},
["4"] = {
463709,
463718,
},
["5"] = {
463710,
463719,
},
["6"] = {
463711,
463720,
},
["7"] = {
463712,
463721,
},
["8"] = {
463713,
463722,
},
["9"] = {
463714,
463723,
},
["[DNT] Kill Drone"] = {
463729,
},
["Coagulating Blood"] = {
463730,
},
["(DNT) Jaina Summons Boats"] = {
463735,
},
["[DNT] RP Chat Bubble on Moira"] = {
463739,
},
["Provoked!"] = {
463742,
},
["Reverse Cast Ride Vehicle, Seat 3 [DNT]"] = {
463744,
1217472,
},
["Reverse Cast Ride Vehicle, Seat 4 [DNT]"] = {
463745,
1217477,
},
["[DNT] Profession Table"] = {
463747,
463783,
463788,
463791,
463792,
463793,
463794,
463795,
},
["[DNT] NPC Cast Cosmetic - Transform"] = {
463751,
},
["Blowout"] = {
463753,
},
["Shrink Spark Missile Cover Targeting (DNT)"] = {
463759,
},
["Shrink Spark Missile Periodic Trigger (DNT)"] = {
463761,
},
["Accept Gazlowe Quests [DNT]"] = {
463763,
},
["Turn In Both Bilgewater Quests [DNT]"] = {
463764,
},
["Executive Package"] = {
463769,
463899,
},
["Xal'atath's Bargain: Oblivion"] = {
463774,
463927,
463928,
472287,
472288,
472300,
},
["Skiffrider Knockback Area [DNT]"] = {
463776,
},
["Lightning Bash"] = {
463798,
1217918,
},
["Zapbolt"] = {
463800,
470056,
470064,
470129,
474712,
},
["(DNT) Spanner Carry Credit"] = {
463801,
},
["(DNT) Hold Down Ray Gun"] = {
463802,
},
["Summon Restless Stones"] = {
463807,
},
["Arms Execute FX Test"] = {
463814,
463815,
},
["Fury Execute FX Test"] = {
463816,
463818,
},
["Fury Execute Off-Hand FX Test"] = {
463817,
},
["Thunderdrum Salvo"] = {
463840,
463900,
463909,
463910,
463912,
463913,
466224,
},
["Bird Scanning [DNT]"] = {
463857,
},
["Summon Chen [DNT]"] = {
463862,
1217489,
},
["Summon Li Li [DNT]"] = {
463863,
1217490,
},
["[DNT] Construct Table"] = {
463878,
},
["[DNT] Numbers"] = {
463879,
},
["Carrying Kaja'mite"] = {
463880,
},
["Holding the Ray Gun"] = {
463882,
},
["[DNT] Anima Echo"] = {
463885,
},
["Crumbling Ceiling"] = {
463891,
},
["Haywire Spark"] = {
464531,
},
["[DNT] Summon Maru"] = {
463915,
},
["[DNT] Maintain Summon: Maru"] = {
463916,
},
["Ping Release [DNT]"] = {
463917,
465974,
},
["Lingering Electricity"] = {
463919,
},
["Generic - Scale NPC by 50%"] = {
463920,
},
["Generic - Scale NPC by 20%"] = {
463921,
},
["Testing the Drill"] = {
463922,
},
["Lorewalking Choice"] = {
463923,
},
["[DNT] Quest Start"] = {
463924,
469904,
469905,
469906,
469907,
469908,
469909,
469910,
469911,
469912,
469913,
469914,
},
["Launch Xal'atath"] = {
463926,
463932,
467482,
467493,
472434,
472435,
1214051,
1285470,
1285737,
1285749,
1285850,
},
["Return to Chromie"] = {
463934,
463935,
463937,
463938,
472149,
},
["Thimble's Nimble Pheromones"] = {
463940,
463954,
},
["[DNT] Teleport to Tirisfal"] = {
463941,
473061,
},
["Lorewalking"] = {
463943,
467444,
467445,
1216497,
},
["[DNT] Orweyna Transform to Bat"] = {
463953,
},
["Boss Emote [DNT]"] = {
463959,
463982,
463985,
463986,
464491,
1213861,
1222935,
1225628,
1225866,
1233031,
1237845,
1250560,
1269332,
1271236,
1271262,
},
["Hot Dog! [DNT]"] = {
463962,
},
["Periodic Emotes [DNT]"] = {
463963,
463964,
},
["[DNT] Orweyna Transform to Normal"] = {
463969,
},
["Boo"] = {
463976,
463978,
463979,
},
["[DNT] Teleport to Nyalotha"] = {
463980,
473065,
},
["Answering the Call"] = {
463984,
1232933,
1290448,
},
["Jailbreak"] = {
463988,
},
["[DNT] Scenario - On Added"] = {
463990,
},
["Distributed Denial"] = {
463992,
464030,
},
["Dropped Packet"] = {
463994,
464712,
},
["Check for Player Distance (DNT)"] = {
463998,
},
["Trigger Play Scene Delay [DNT]"] = {
464017,
1225409,
1305915,
},
["Proc Test (DNT)"] = {
464026,
},
["B.I.R.D. Watching"] = {
464032,
464039,
},
["Fungal Footpads (DNT)"] = {
464033,
},
["Scanning in Progress"] = {
464034,
464042,
},
["Fragmented Time"] = {
464115,
},
["Goblin Crate Hold [DNT]"] = {
464048,
},
["Delayed Convo [DNT]"] = {
464053,
464054,
},
["[DNT] Trash Pile"] = {
464058,
464842,
},
["[DNT] Correct"] = {
464061,
1219426,
},
["Stab of Rubenstein"] = {
464064,
},
["[DNT] Conveyor Weapon FX Test"] = {
464066,
464068,
464085,
},
["(DNT) Throw Spanner Dummy"] = {
464072,
},
["[DNT] Conveyor Weapon Cannon FX Test"] = {
464074,
464075,
464076,
},
["(DNT) Throw Spanner Collect"] = {
464078,
},
["(DNT) Throw Bolt Dummy"] = {
464079,
},
["(DNT) Throw Bolt Collect"] = {
464080,
},
["Chuck Hot Dog"] = {
464082,
},
["Chuck Burger"] = {
464083,
},
["<DNT> teleport"] = {
464089,
},
["Wind Tunnel Visuals"] = {
464092,
464290,
464292,
464318,
464326,
464355,
1219306,
},
["(DNT) Replace Shrunk! with Partially Shrunk"] = {
464094,
},
["Knocked Out [DNT]"] = {
464095,
},
["[DNT]Q05 Cache Proxy Convo"] = {
464096,
},
["[DNT] Lorewalking Icon"] = {
464097,
},
["Carry Target Visual (Circle + Arrow) [DNT]"] = {
464098,
},
["Burger! [DNT]"] = {
464100,
},
["[DNT] Skyriding Treasure Test (DELETE ME WHEN DONE)"] = {
464103,
},
["Helping Joel Hotrocket"] = {
464104,
},
["Helping Cole Hotrocket"] = {
464105,
},
["<DNT> Cancel Auras"] = {
464107,
},
["Sands of Power"] = {
464111,
464118,
},
["Portal to Dragon Isles"] = {
464117,
464137,
},
["Noise Pollution"] = {
464120,
465570,
465573,
465795,
1216986,
1221226,
1221236,
},
["Jawsplosion"] = {
464140,
469452,
},
["Opalcreg on accept"] = {
464143,
},
["[DNT]Reinforced"] = {
464144,
},
["[DNT]Vicious Bite"] = {
464152,
},
["Maintain Summon - Aysa [DNT]"] = {
464160,
464161,
},
["Maintain Summons - Aysa and Ji [DNT]"] = {
464162,
464864,
},
["[DNT] Dissolve Test"] = {
464177,
},
["[DNT] Worldsoul Memory Score Aura"] = {
464178,
},
["[DNT] Add 3 Points to Worldsoul Memory Score"] = {
464184,
},
["Counter Block [DNT]"] = {
464186,
},
["[DNT] Add 5 Points to Worldsoul Memory Score"] = {
464190,
},
["[DNT] Add 10 Points to Worldsoul Memory Score"] = {
464193,
},
["[DNT] Targeting Functionality Test Pt1 (DELETE ME)"] = {
464195,
},
["[DNT] Worldsoul Memory Reward"] = {
464196,
},
["RP Chat Bubble on Lufsela"] = {
464197,
},
["[DNT] Add 1 Point to Worldsoul Memory Score"] = {
464201,
},
["Pact Treasure Map Bundle"] = {
464202,
464203,
464204,
},
["[DNT]Q013 Proxy Convo"] = {
464207,
},
["[DNT] RP Chat Bubble on Dagran in Vault of Mem"] = {
464211,
},
["[DNT] RP Chat Bubble on Merrix at Coreway"] = {
464213,
},
["Kill Credit and Push ActionSet [DNT]"] = {
464215,
},
["[DNT] Clean Up Worldsoul Memory Reward"] = {
464216,
},
["Dark Heart"] = {
464235,
1233494,
1233498,
1233503,
1234332,
1234339,
1234340,
1234341,
1234342,
1234439,
1235511,
1235512,
},
["Kaja Beam [DNT]"] = {
464237,
},
["Event + Convo [DNT]"] = {
464239,
},
["Hot Garbage"] = {
464249,
},
["[DNT] Stay Awhile"] = {
464252,
1224876,
1225770,
1250233,
},
["Rocket Drill"] = {
464261,
},
["[DNT][DNT] Rep with Roasts and Boasts"] = {
464272,
},
["Quintained"] = {
464273,
},
["KC: Joust Target [DNT]"] = {
464276,
},
["Mole Steed"] = {
464278,
464295,
464314,
},
["Season Widget (DNT)"] = {
464281,
1283626,
1283644,
1283675,
1283685,
},
["[DNT] No Placer Facing"] = {
464283,
},
["[DNT] Teleport to BfA"] = {
464284,
466484,
466485,
473062,
473063,
},
["[DNT] Weapons Stockpile Stalker"] = {
464293,
464303,
},
["[DNT] GO"] = {
464316,
},
["[DNT] RESET"] = {
464317,
},
["[DNT]Kneel and Use - 2s"] = {
464321,
},
["Slime Jousted"] = {
464322,
},
["[DNT]Carry Barrel"] = {
464323,
},
["Carry Barrel [DNT]"] = {
464324,
1253507,
},
["[DNT]Carry Torch"] = {
464325,
},
["[DNT] Jetpack Cosmetics"] = {
464328,
},
["Explosive Impact"] = {
464382,
1215025,
},
["Blazing Shrapnel"] = {
464392,
},
["Electromagnetic Sorting"] = {
464399,
},
["[DNT] Durability Checker"] = {
464400,
},
["Highlight Aura (DNT)"] = {
464419,
},
["Commanding Aura"] = {
464425,
464426,
},
["Firing Line"] = {
464431,
466658,
466663,
467419,
467423,
469940,
469943,
469944,
},
["Premonition (DNT)"] = {
464432,
},
["[DNT] High Durability"] = {
464433,
},
["[DNT] Medium Durability"] = {
464434,
},
["[DNT] Low Durability"] = {
464435,
},
["Cosmetic Sleep [DNT]"] = {
464440,
1223526,
},
["Orgrimmar"] = {
464441,
470995,
},
["Small Garbage Pile"] = {
464447,
},
["[DNT] Haulbot Helmet"] = {
464454,
},
["[DNT] Anima Echo - No Fade"] = {
464455,
},
["[DNT][DNT] Rep with Lillistrasza"] = {
464457,
},
["Feeding Insurance [DNT]"] = {
464458,
},
["[DNT] Light"] = {
464461,
464462,
464463,
464464,
464465,
1280938,
1318299,
},
["Out of Bounds Missile"] = {
464471,
1216288,
},
["[DNT] Anima Echo Area"] = {
464472,
},
["Flame Symbol"] = {
464475,
472812,
},
["Shock Symbol"] = {
464476,
472813,
},
["Fanfare"] = {
464479,
468360,
},
["Coin Symbol"] = {
464482,
472811,
},
["Populate Conveyor Belt"] = {
464483,
},
["Bomb Symbol"] = {
464484,
472809,
},
["(DNT) Knockback Self"] = {
464490,
1216098,
},
["Congealing Languor"] = {
464510,
},
["[DNT] A Winner Is You"] = {
464511,
},
["KC: Mole-nure [DNT]"] = {
464519,
},
["[DNT] Has Rope"] = {
464520,
},
["[DNT] Statue Interact"] = {
464521,
},
["Drain Spittle"] = {
464526,
},
["KC: Polish Treasure [DNT]"] = {
464524,
},
["The General's Standard"] = {
464533,
},
["[DNT]Ping Lumberjack"] = {
464535,
},
["Catalyst Widget (DNT)"] = {
464537,
},
["Sparring Challenge"] = {
464539,
465131,
465134,
1214484,
1214496,
1230946,
1230947,
1254103,
},
["Portal to Mechagon Island"] = {
464540,
},
["DNT Beledar's Blessing"] = {
464545,
},
["Shrink Spark Missile Cover (DNT)"] = {
464543,
},
["Sparring Victory"] = {
464544,
},
["Portal to Maldraxxus"] = {
464547,
1215143,
},
["Negation Symbol"] = {
464549,
},
["Vehicle Ride - Fade to Black [DNT]"] = {
464550,
1217491,
},
["Shocking Demise"] = {
464552,
},
["Shock Icon"] = {
464554,
472095,
},
["Open Delves Page (DNT)"] = {
464557,
1281718,
1281719,
1281720,
1284068,
1295047,
},
["Brush"] = {
464561,
},
["[DNT] Clear Hint Credit - Day 2"] = {
464562,
},
["Command the Dead"] = {
464563,
464565,
464567,
464568,
},
["Toe-Slash"] = {
464570,
},
["Dance Aura (DNT)"] = {
464578,
},
["Hobgoblin Kaja Hold [DNT]"] = {
464580,
},
["Blunderblast"] = {
464581,
},
["Unreliable Goblin Waveshredder"] = {
464582,
},
["Spotlight [DNT]"] = {
464583,
},
["Sound Cloud"] = {
464584,
1213817,
},
["Spotlight Small [DNT]"] = {
464585,
},
["[DNT] Echoes Visible Aura"] = {
464596,
},
["[DNT] Cancel: Echoes Visible Aura"] = {
464598,
},
["[DNT]Complete Tracking Quest"] = {
464599,
},
["Lance Charge"] = {
464600,
},
["Grog Bomb"] = {
464601,
},
["[DNT][DNT] Remove Sacks from Inventory"] = {
464602,
},
["[DNT] Take Ring"] = {
464603,
},
["[DNT] Surveying Override"] = {
464606,
465358,
},
["Cosmetic - Chef Hat [DNT]"] = {
464617,
},
["Note Cast"] = {
464632,
},
["Knife Cast"] = {
464635,
},
["Spinning Reels"] = {
464648,
464654,
464656,
464680,
464681,
464683,
464684,
464685,
464686,
464867,
465314,
465315,
465316,
465317,
465819,
465984,
1214554,
1214561,
1215918,
},
["Pausing for Effect"] = {
464649,
},
["Resume"] = {
464652,
},
["Flame Reels"] = {
464660,
},
["Rage-Filled Idol"] = {
464661,
464662,
464664,
464665,
464693,
464694,
464695,
464777,
464778,
464781,
464782,
464783,
464784,
464785,
464786,
464787,
464788,
464789,
464790,
464791,
464792,
464793,
464794,
464795,
},
["11.1 - LS03 - Q05 Ping Humphrey Quest Complete [DNT]"] = {
464663,
},
["Shock Reels"] = {
464668,
},
["Coin Reels"] = {
464670,
},
["Bomb Reels"] = {
464671,
},
["Challenging Squeal"] = {
464672,
},
["Negation Reels"] = {
464674,
},
["Bakar Pup Summon [DNT]"] = {
464676,
469916,
},
["Rage Reels"] = {
464677,
},
["Channel: Carry Potion  [DNT]"] = {
464678,
},
["Alice Note Read Credit [DNT]"] = {
464687,
},
["Carry Dog Toy [DNT]"] = {
464688,
},
["Escort Clean Up"] = {
464691,
},
["Gold Token"] = {
464698,
},
["Golems Offline"] = {
464699,
},
["Hot Air Balloon"] = {
464704,
464706,
},
["Golden Ticket"] = {
464705,
},
["Reset the Wheels"] = {
464707,
},
["Soar Squadron"] = {
464708,
},
["Brutal Headbutt"] = {
464710,
},
["[DNT]Ping Danath and Faerin"] = {
464713,
},
["[DNT]Danath Walk Kill Credit"] = {
464714,
},
["Ripsnoodle"] = {
464721,
},
["Skedgit Cinderbangs"] = {
464722,
},
["Ethereal Teleport Out [DNT]"] = {
464724,
},
["Sharpen Spines"] = {
464739,
},
["[DNT] Crystal Fragment"] = {
464740,
},
["Start the Wheels"] = {
464742,
},
["Clear the Wheels"] = {
464745,
},
["Shovel Pull"] = {
464747,
468227,
468230,
},
["[DNT] Echo Trail Aura"] = {
464751,
},
["Ripsnoodle's Slow Fall"] = {
464752,
468262,
},
["Rally Crew"] = {
464753,
},
["Squadron - Inactive"] = {
464754,
},
["Squadron - Enabled"] = {
464755,
},
["Baleful Bellow"] = {
464757,
},
["Wingman"] = {
464758,
464759,
},
["[DNT]Ping Danath"] = {
464760,
},
["[DNT]Aura to See Danath"] = {
464762,
},
["[DNT]Cancel Danath Aura"] = {
464763,
},
["[DNT]Ping Danath CLone"] = {
464770,
},
["[DNT]Ping Faerin"] = {
464774,
464832,
},
["Accept the Deathblow"] = {
464807,
464813,
},
["Deliver the Deathblow"] = {
464811,
464952,
464979,
468504,
468596,
},
["Goldmine's Getaway Wheels"] = {
464814,
464816,
465218,
465220,
471556,
473079,
},
["[DNT] Kill and Knockback from Dest"] = {
464815,
464818,
464823,
464828,
},
["Loot Radar"] = {
464820,
},
["Target Ping [DNT]"] = {
464821,
},
["Skarmorak Defeated"] = {
464824,
},
["Large Garbage Pile"] = {
464826,
466006,
},
["E.D.N.A. Defeated"] = {
464827,
},
["[DNT] Grant Quest from Gossip"] = {
464830,
},
["Root [DNT]"] = {
464838,
1239344,
1270519,
},
["Darkfuse Rider"] = {
464843,
464845,
1219508,
1219509,
},
["Darkfuse Pursuit Mech"] = {
464844,
464846,
},
["Look Back"] = {
464848,
},
["Look Forward"] = {
464849,
470961,
470962,
},
["Burrowed"] = {
464851,
1213885,
1285935,
},
["Garbage Pile"] = {
464853,
464856,
},
["[DNT] Doomsplosive"] = {
464857,
},
["Discarded Doomsplosive"] = {
464858,
464863,
1217977,
},
["Maintain Summon - Ji [DNT]"] = {
464860,
464861,
},
["[DNT] Emote"] = {
464866,
1258373,
1258374,
1258375,
1258756,
1258758,
1258759,
1258760,
1258774,
1284951,
1286126,
1292329,
1292330,
1292331,
1298160,
1298162,
1298163,
1298169,
1298170,
1298171,
1298173,
1298174,
1298175,
1298178,
1298179,
1298180,
1298181,
1298186,
1298187,
1298188,
1298189,
1298190,
1298191,
1298192,
1298193,
1298194,
1298195,
1298196,
1298197,
1298198,
1298200,
1298201,
1298254,
1298255,
1298256,
1298259,
1298260,
1298275,
1298276,
1298283,
1298285,
1298286,
1298287,
1298310,
1298311,
1298316,
1298319,
1298320,
1298324,
1298342,
1298347,
1298350,
1298351,
1298352,
1298353,
1298354,
1298355,
1306442,
1306443,
1306444,
1306445,
1306446,
1315802,
1316090,
1316091,
1316095,
1316096,
1316282,
1316284,
1316285,
1316286,
1320884,
1320885,
1330342,
1330344,
1330347,
},
["Blood-Infused Heartpiercer"] = {
464870,
464871,
},
["Bombworks"] = {
464875,
},
["Goblin Drink  KajaCola [DNT]"] = {
464878,
},
["Web Wall"] = {
464897,
},
["Goblin Sign hold [DNT]"] = {
464899,
},
["[DNT] Grip"] = {
464914,
},
["Lantha Shadeborne"] = {
464927,
},
["Empowering Stream"] = {
464934,
},
["Operational"] = {
464940,
},
["Crystalline Displacement"] = {
464953,
},
["[DNT] Complete Quest Nearby"] = {
464954,
},
["Beseech Favor"] = {
464955,
464956,
464957,
464964,
464965,
465002,
},
["Lucas TEST Spell [DNT]"] = {
464960,
},
["[DNT] Send Event - Q02a+b Completed"] = {
464962,
},
["Write Letter Sound [DNT]"] = {
464971,
},
["Disable (DNT)"] = {
464974,
},
["[DNT] Q03 Accept"] = {
464975,
},
["Goblin hold luggage [DNT]"] = {
464976,
},
["[DNT] Goblin Hold Broom + Sweep"] = {
464994,
},
["Document"] = {
465001,
468209,
474054,
1221221,
1262502,
},
["Documenters Camera"] = {
465004,
468058,
474055,
1221222,
},
["Conversation Aura: Exclaim>Laugh/Yes/No [DNT]"] = {
465008,
},
["Explosive Gaze"] = {
465009,
466491,
},
["Goblin hold luggage or sack [DNT]"] = {
465014,
},
["Goblin Hold Clipboard/notes/paper [DNT]"] = {
465020,
},
["Goblin Hold Clipboard/notes/paper + write [DNT]"] = {
465021,
},
["Gibbering Roar"] = {
465030,
465033,
},
["[DNT] Cleaning Rubble"] = {
465034,
},
["[DNT] Rat Tricks"] = {
465037,
465038,
465039,
465040,
},
["The Moneymaker"] = {
465041,
},
["[DNT] Fortune Marker - 00 - Main"] = {
465044,
},
["[DNT] Fortune Marker - 01 - Suit: Air"] = {
465045,
},
["[DNT] Fortune Marker - 01 - Suit: Fire"] = {
465046,
},
["[DNT] Fortune Marker - 01 - Suit: Frost"] = {
465047,
},
["[DNT] Fortune Marker - 01 - Suit: Earth"] = {
465048,
},
["Aggro Radius [DNT]"] = {
465049,
},
["Xal'atath's Bargain: Devour"] = {
465052,
465185,
465187,
},
["[DNT] Generic - Devourer Beam"] = {
465053,
},
["[DNT][DNT] Boss Emote at Self"] = {
465054,
},
["Let Him Have It"] = {
465055,
465058,
},
["Sundering Bash"] = {
465071,
465102,
},
["Call Imperial Guard"] = {
465077,
465078,
465556,
465558,
},
["[DNT] AreaTrigger Visual"] = {
465104,
465227,
1287015,
1289988,
1294031,
1294520,
},
["[DNT] Skylance"] = {
465106,
465121,
},
["[DNT] Play Soundkit"] = {
465107,
1218251,
1224519,
1232217,
1242038,
1242077,
1291334,
},
["[DNT] War Tank Intro"] = {
465109,
},
["Ping Ringleader [DNT]"] = {
465113,
},
["HobGoblin KajaCola Hold [DNT]"] = {
465115,
},
["[DNT] Remove Reliquary Seal"] = {
465116,
},
["Rat On a Stick"] = {
465125,
},
["Earthen Allied Race"] = {
465129,
},
["Fiery Wave"] = {
465130,
465446,
465467,
470223,
470301,
471694,
1222312,
},
["Rat On a LONG Stick"] = {
465133,
},
["[DNT] Force Player Forward"] = {
465137,
},
["Eject Say [DNT]"] = {
465138,
},
["Dead Say [DNT]"] = {
465139,
},
["[DNT] Grilling"] = {
465142,
1224606,
},
["[DNT] Anima Echo v2"] = {
465143,
},
["[DNT] Conversation Ping - Longer Delay - Longer Range"] = {
465144,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay -Longer Range"] = {
465145,
},
["Planting Bait..."] = {
465148,
},
["Shrinking Device Impact"] = {
465150,
470318,
1221353,
},
["11.1 - LS04 - Teleport Up from Sewer"] = {
465151,
},
["[DNT]Dummy Ping"] = {
465152,
},
["Throw Shrinking Device"] = {
465153,
465154,
470319,
1221354,
},
["Coin and Bomb"] = {
465156,
465158,
},
["Flame and Bomb"] = {
465159,
465160,
},
["[DNT]Cave Stalker Trigger"] = {
465161,
},
["Warp (DNT)"] = {
465162,
465164,
},
["One-Armed Bandit"] = {
465163,
},
["Big Finish"] = {
465167,
},
["Grievous Thrashing"] = {
465166,
465168,
465174,
465177,
465189,
465272,
},
["[DNT]Drill Captain Say Random"] = {
465169,
},
["Goblin Gravi-Gun"] = {
465170,
465171,
},
["Blistering Show"] = {
469420,
},
["[DNT]Ingest Black Blood"] = {
465178,
},
["Goblin Push Cart [DNT]"] = {
465181,
},
["Boar Rush"] = {
465186,
465188,
},
["[DNT] Footprint Credit - South"] = {
465197,
},
["[DNT] Southern Trail Credit"] = {
465198,
},
["[DNT] Footprint Credit - North"] = {
465199,
},
["Convo Launcher [DNT]"] = {
465206,
468822,
},
["[DNT] Shahata Stealth"] = {
465208,
},
["Rescue Tenant [DNT]"] = {
465215,
},
["Goldmine's Totems [NYI]"] = {
465216,
465217,
},
["Boomballs"] = {
465219,
1219493,
},
["Brave Boon"] = {
465222,
},
["Blood Tithe"] = {
465223,
1306199,
1306200,
1306305,
},
["Vascular Rupture"] = {
465228,
},
["Sonic Ba-Boom"] = {
465232,
},
["[DNT]Accept Tour Kill Credit"] = {
465241,
},
["[DNT]Tour Credit 2"] = {
465242,
},
["[DNT]Ping Faerin Nials Danath and Brewston to Walk"] = {
465243,
},
["[DNT]Ping Brewston Faerin to Walk Tour 2"] = {
465244,
},
["Gravitational Heavyfication"] = {
465245,
465291,
465293,
},
["Leg Rip"] = {
465247,
},
["Sanguine Rejuvenation"] = {
465249,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
465253,
},
["Report to Monte Gazlowe"] = {
465254,
},
["Introduce Yourself to Rosebud"] = {
465255,
465409,
468194,
468202,
1223616,
},
["Foundation 1 - Spawn Aura"] = {
465256,
},
["Set Data"] = {
467726,
467727,
467728,
467729,
469070,
469073,
469079,
469080,
469081,
469082,
472958,
472959,
472960,
472961,
472962,
473397,
474035,
474036,
474037,
474038,
474039,
474040,
474045,
474046,
474047,
474048,
474049,
474050,
474051,
1216578,
1216579,
1216580,
1216581,
1216582,
1216583,
1216584,
1216585,
1216586,
1216587,
1220454,
1220456,
1220457,
1220459,
1220460,
1220461,
1220462,
1220463,
1220464,
1220465,
1220466,
1220471,
1220473,
1220474,
1220475,
1220476,
1220477,
1220478,
1220479,
1220480,
1221118,
1221119,
1221120,
1221121,
1221122,
1221123,
1235989,
1253730,
1253737,
},
["Perforate Flesh"] = {
465261,
465370,
},
["Heart Shot"] = {
465271,
},
["Dam Water"] = {
465279,
468261,
468975,
},
["Searching Contraband"] = {
465282,
},
["[DNT] Summon Crab"] = {
465288,
},
["[DNT] Summon Gnome"] = {
465299,
},
["[DNT] Clean-Up Bikes"] = {
465300,
},
["Showing Brewston's Seal"] = {
465303,
},
["Cheat to Win!"] = {
465309,
},
["Bodyguard Protection"] = {
465310,
},
["[DNT] Ping Bikers"] = {
465311,
},
["Playing Ball"] = {
465312,
473391,
1217088,
},
["Hot Hot Heat"] = {
465322,
465457,
},
["Rabid Charge"] = {
465328,
471442,
},
["[DNT]Send Event - End of Tour Quest"] = {
465331,
},
["Maintain Summon - Mr. Crane [DNT]"] = {
465332,
465333,
},
["[DNT]Aura to See Brewston Leave"] = {
465334,
},
["[DNT]Cancel Brewston See Aura"] = {
465335,
},
["[DNT] Final Echoes Visible"] = {
465342,
},
["Bloody Demise"] = {
465343,
},
["[DNT] Jump Up"] = {
465345,
},
["Sorted"] = {
465346,
1218180,
},
["Maintain Summon - Jojo [DNT]"] = {
465348,
465349,
465350,
},
["Within Respawn Point"] = {
465353,
},
["[DNT] Summon Earthen Barricade"] = {
465355,
},
["[DNT] Build Barricade"] = {
465356,
},
["Daily Reading"] = {
465357,
},
["[DNT] Attune Credit"] = {
465361,
},
["[DNT] Empower Credit"] = {
465364,
},
["Curse of Locusts"] = {
465369,
466166,
466181,
},
["Flashbang Grenade"] = {
465371,
465372,
465378,
},
["[ph] Tank Mechanic"] = {
465381,
465382,
465428,
465442,
465454,
465493,
},
["[DNT][DNT] Create Lawn Gnome"] = {
465383,
},
["Reshii Ribbon"] = {
465386,
},
["Cluster Missiles"] = {
465387,
},
["[DNT] Ossirian Crystal"] = {
465390,
},
["[DNT] Jump Back 2 yd"] = {
465391,
},
["Crystal Weakness"] = {
465392,
466087,
},
["[DNT]Cain Tubal Event"] = {
465393,
},
["[DNT]Sheryl Grantower Event"] = {
465394,
},
["[DNT]Jacob Davis Event"] = {
465395,
},
["[DNT]Lily Gilbreath Event"] = {
465396,
},
["[DNT]Luma Noss Event"] = {
465397,
},
["[DNT]Matthew Fernigold Event"] = {
465398,
},
["[DNT][DNT] Create Tea Set"] = {
465399,
},
["[DNT]Eleanor Furthson Event"] = {
465400,
},
["[DNT] Jump Forward 2 yd"] = {
465401,
},
["[DNT] Player in Boss Cave"] = {
465405,
},
["Rapid Construction"] = {
465407,
465408,
},
["Maintain G.O.L.E.M. [DNT]"] = {
465415,
465416,
},
["[DNT] Spawn Crystal"] = {
465419,
},
["[DNT] Summon Echo Surveyor"] = {
465422,
},
["[DNT] Attuning Credit"] = {
465423,
},
["[DNT] Attuning Force Demon Creator Cast"] = {
465425,
},
["Throw Brick"] = {
465426,
},
["[DNT] World Quest Cooldown Aura"] = {
465427,
},
["Shoot me"] = {
465429,
},
["[DNT] High Ground Cancel"] = {
465431,
1224904,
},
["Linked Machines"] = {
465432,
465482,
473182,
473186,
473187,
473195,
474667,
1215347,
1215348,
1223399,
1223402,
},
["[DNT] Pet Saver"] = {
465433,
1222084,
},
["[DNT][DNT] Added to Calendar"] = {
465435,
},
["[DNT] Jump to Chair"] = {
465436,
},
["[DNT] Q07a+b Complete Ping"] = {
465437,
},
["[DNT]Send Event - Faerin Tour Accept"] = {
465443,
},
["Ultimate Armor Mk II"] = {
465444,
},
["[DNT]Faerin Tour Accept Phase Kill Credit"] = {
465445,
},
["[DNT]Pickpocket Pouch Kill Credit"] = {
465450,
},
["Summon Water and Earth Spirits [DNT]"] = {
465452,
},
["Shovel Proc Counter [DNT]"] = {
465458,
},
["Shoveling Trash"] = {
465460,
465465,
},
["SCRAP Started"] = {
465473,
},
["Returning Valuable..."] = {
465475,
},
["[DNT]Cower Aura"] = {
465476,
467104,
},
["Houndmaster Dies"] = {
465477,
},
["[DNT]Ping Alveria to Fight"] = {
465479,
},
["[DNT] Riding the Bike"] = {
465480,
},
["[DNT] Bubbles Jump"] = {
465486,
},
["Bubbles Smash"] = {
465487,
},
["Dig through Trash [DNT]"] = {
465490,
465491,
},
["Fire Event [DNT]"] = {
465494,
465525,
465526,
},
["Energy Controller [DNT]"] = {
465498,
470046,
},
["Paparazzi Camera"] = {
465500,
},
["Documenting Camera"] = {
465501,
1249945,
},
["[DNT]Faerin Caught Someone"] = {
465513,
},
["[DNT]Spar"] = {
465514,
},
["[DNT]Spar 1"] = {
465515,
},
["[DNT]Moving to Danath"] = {
465516,
},
["[DNT] Echo Surveyor Location Marker"] = {
465517,
},
["Putter"] = {
465519,
},
["Increment Objective [DNT]"] = {
465520,
1213283,
1213774,
1213801,
},
["Ready Putter"] = {
465523,
},
["Intense Watching"] = {
465524,
},
["Caddie Crate"] = {
465527,
},
["Crystal Reading"] = {
465533,
466585,
466586,
},
["[DNT]Joseph Say Random"] = {
465535,
},
["<DNT> WoW Anniversary"] = {
465536,
},
["[DNT]Joseph Speak"] = {
465537,
},
["Clear Paperwork"] = {
465543,
},
["Putt"] = {
465554,
},
["Drive"] = {
465555,
},
["[DNT]Move Downstairs Kill Credit"] = {
465560,
},
["[DNT]Move Upstairs Kill Credit"] = {
465564,
},
["Contribute To Shuddering Hollow"] = {
465578,
},
["[DNT] Marty Throws Deed"] = {
465566,
},
["Goblin Eat Hot Dog [DNT]"] = {
465569,
},
["Contribute To The Drain"] = {
465669,
},
["Contribute To The Flooded Lair"] = {
465671,
},
["Mod Scale 30%"] = {
465575,
},
["Hole-In-One"] = {
465577,
465579,
},
["Scattered Payout"] = {
465580,
465583,
473362,
473363,
473364,
473365,
473374,
473375,
},
["[DNT] Intro Quest Complete"] = {
465581,
},
["Explosive Jackpot"] = {
465687,
465688,
465690,
},
["Goblin Drink Pineapple Tiki [DNT]"] = {
465598,
1214005,
1225304,
},
["Battery Discharge"] = {
465599,
465602,
465603,
1216607,
1216610,
1216612,
},
["Rolled!"] = {
465611,
},
["Garbage Disposal"] = {
465612,
},
["Destroy Item [DNT]"] = {
465613,
},
["Ensnaring Shot"] = {
465615,
1218635,
},
["[DNT]Throngus Unsheath"] = {
465632,
},
["<DNT> Daily Credit"] = {
465633,
465634,
465635,
465636,
465640,
470950,
470955,
470959,
1248217,
},
["[DNT] Dummy Cosmetic Aura - Mounted  (KGR)"] = {
465637,
},
["Floating Around"] = {
465638,
},
["Play Scene [ETS]"] = {
465656,
},
["[DNT] Trash Delivery"] = {
465662,
465728,
465731,
465732,
},
["[DNT] Dump Trash"] = {
465665,
},
["[DNT] Ground Pick Up"] = {
465667,
},
["[DNT][DNT] Rep with Lillistrasza - No Hearts"] = {
465676,
},
["[DNT][DNT] Player Has Danced for Lilli"] = {
465677,
},
["[DNT][DNT] Gifted"] = {
465679,
},
["Surprise Inspection"] = {
465680,
465681,
},
["[DNT] Talk to Chromie"] = {
465689,
},
["Challenge Mode - Disable Periodic Affix"] = {
465692,
},
["Dracthyr Custodian - Spawn Aura"] = {
465695,
},
["Capture Device"] = {
471229,
471338,
},
["Dracthyr Movie"] = {
465698,
},
["Carrion's Call"] = {
465705,
465707,
},
["AI Brain - Riding Vehicle (DNT)"] = {
465708,
1226335,
1226336,
1226337,
},
["Dracthyr Custodian - Spawn Aura - Alliance"] = {
465709,
},
["Wattage"] = {
465713,
},
["Dreadful Shriek"] = {
465718,
},
["Blessing of Waterwalking"] = {
465722,
},
["Song of Discord"] = {
465723,
},
["Chains of Torment"] = {
465724,
},
["Resilient Roar"] = {
465740,
465749,
},
["Garbage Dump"] = {
465743,
},
["Beak Gouge"] = {
465751,
},
["Seal Slam"] = {
465752,
},
["Stunner Cosmetic"] = {
465753,
},
["Stasis Dracthyr - Spawn Aura"] = {
465756,
},
["Shell Ward"] = {
465758,
},
["Event if Still Upstairs [DNT]"] = {
465759,
},
["Rig the Game!"] = {
465761,
465769,
},
["[DNT]Fox Friends"] = {
465762,
},
["Maintenance Cycle"] = {
465765,
},
["Rolling Coal"] = {
465767,
},
["[DNT] Spawn Litterlings"] = {
465768,
},
["Crab Dance"] = {
465771,
},
["Override Sequence"] = {
465776,
465777,
467183,
},
["[DNT] Sniper Cosmetic"] = {
465778,
},
["Slot Machine"] = {
465792,
466089,
466214,
466216,
466217,
466218,
},
["Chomping Jaws"] = {
465796,
},
["Complete return objective"] = {
465800,
},
["Destroy Magic"] = {
465805,
},
["[PH] Hover Loop"] = {
465809,
},
["[PH] Hover Loop Cancel"] = {
465810,
},
["Maternal Rage"] = {
465811,
},
["[DNT] Reset Factions"] = {
465812,
},
["Scything Cleave"] = {
465815,
},
["[DNT] Client - Dauntless Bombardment"] = {
465816,
},
["Dauntless Departure"] = {
465817,
472311,
},
["Spawned (DNT)"] = {
465818,
},
["Crossfire"] = {
465822,
465824,
465826,
},
["The Reel Deal"] = {
465823,
465825,
},
["Warp Blood"] = {
465827,
467906,
467937,
},
["[DNT] Scenario - Generic Object Interact - Credit"] = {
465831,
},
["Porcine Tenacity"] = {
465832,
},
["Colossal Clash"] = {
465833,
465837,
465863,
465872,
465873,
468234,
469580,
469778,
469781,
469784,
469847,
470044,
473201,
473202,
1218441,
1219076,
1220626,
1220627,
1222074,
1222076,
},
["High Priest [DNT]"] = {
465834,
465987,
},
["Summon Ingredient Quest Giver [DNT]"] = {
465838,
},
["Maintain Ingredient Quest Giver [DNT]"] = {
465839,
},
["Crabby"] = {
465844,
465845,
},
["Play Scene [ARS]"] = {
465846,
},
["Bombshell"] = {
465847,
1219588,
1219628,
},
["[DNT] Temporal Distortion"] = {
465850,
467888,
1221671,
1235851,
},
["Coalesce Blood"] = {
465862,
465866,
465867,
469088,
469092,
},
["[DNT] Start conversation"] = {
465868,
465892,
466057,
466257,
466321,
471277,
471278,
471279,
471280,
472425,
472426,
472807,
472879,
472945,
472969,
1218070,
1238280,
1262498,
1270387,
1272379,
1272449,
1286080,
1286259,
1286262,
1286412,
1286420,
1286979,
1287001,
1287052,
1287053,
1287308,
1287313,
1287340,
1287344,
1287346,
1287400,
1287467,
1291363,
1291364,
1292906,
1322752,
},
["Arathi Cannon"] = {
465869,
},
["Caustic Spit"] = {
465870,
},
["Event if Player drops off before accepting quest [DNT]"] = {
465877,
},
["Launch Ethereals"] = {
465880,
468532,
468534,
468535,
468536,
469036,
1214124,
},
["Destructive Roar"] = {
465881,
},
["[DNT] Summon Beholder"] = {
465883,
},
["Arathi Entertainer's Flame"] = {
465888,
466386,
1231504,
},
["[DNT][DNT] Roasts and Boasts Contribution"] = {
465890,
},
["[DNT] Check Death Knights"] = {
465895,
},
["[DNT] Check Monks"] = {
465896,
},
["[DNT] Check Demon Hunters"] = {
465897,
},
["[DNT] Check Evokers"] = {
465898,
},
["[DNT] - Destroy Item"] = {
465899,
465900,
466037,
466038,
},
["On Dance Proc (DNT)"] = {
465902,
465903,
},
["Burning Gale"] = {
465904,
466375,
467040,
467041,
469611,
472124,
1217795,
},
["[DNT] Despawn Oil and Smoke"] = {
465906,
},
["[DNT] Cosmic Void"] = {
465908,
},
["Gravi-Gunk"] = {
465917,
},
["Big Bad Buncha Bombs"] = {
466029,
466148,
467934,
1223862,
1223946,
1224115,
},
["Gravi-Grip"] = {
465942,
465950,
465951,
465955,
465958,
466048,
466051,
},
["Flaming Updraft"] = {
466556,
},
["Ignited Embers"] = {
467120,
472121,
},
["[DNT] Generic Large Creature Poof"] = {
465959,
},
["[DNT] Bronze Vertical Impact"] = {
465960,
},
["[DNT] Bronze Nova Low"] = {
465965,
},
["Charge Batteries"] = {
465966,
},
["[DNT] Talking Head: Scenario"] = {
465970,
472129,
472131,
472132,
472134,
472135,
472136,
472137,
472138,
472139,
472140,
472141,
472142,
472143,
472144,
472145,
1215804,
1215805,
1215808,
1215811,
1215812,
},
["Turbo Bolt"] = {
465978,
465980,
466088,
466121,
1219724,
},
["Lucky 7 Reels"] = {
465983,
},
["Eco-Friendly"] = {
465989,
466763,
1214248,
1215326,
1223339,
},
["[DNT] Teleport to Netherstorm"] = {
465993,
},
["[DNT] Scrubbing"] = {
465995,
},
["[DNT] Fixate Enabled"] = {
465997,
},
["[DNT] Trigger Radius"] = {
466008,
},
["[DNT] Idol Disabled"] = {
466032,
},
["[DNT] Torch Disabled"] = {
466033,
},
["[DNT] Cap Disabled"] = {
466034,
},
["Respecting the Theater"] = {
466035,
},
["Corpsefire"] = {
466045,
},
["Concentrate Surge"] = {
466050,
},
["Brann Bronzebeard"] = {
466052,
},
["Robot"] = {
466053,
},
["Void Excursion [DNT]"] = {
466055,
},
["Gravitational Shift"] = {
466056,
},
["Summon Void Glass"] = {
466059,
},
["X-treme Fire Blaster"] = {
466068,
471703,
},
["Slime Hat"] = {
466070,
},
["Summon Void Shards"] = {
466074,
},
["On Combat Proc (DNT)"] = {
466085,
466090,
466092,
1284750,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Play with Dog (Hufton)"] = {
466099,
},
["Musken Charge"] = {
466101,
466102,
},
["Activate Defenses"] = {
466105,
},
["Red Chip Defense"] = {
466114,
466162,
466163,
466184,
466281,
466360,
466363,
466399,
466439,
466450,
466458,
466461,
466478,
},
["Carrying Shipment"] = {
466115,
466567,
},
["AI Brains - UseStanding Breakable (DNT)"] = {
466125,
},
["[DNT] Invisible Walls Visuals"] = {
466127,
},
["[DNT]Taskmaster Captain Say Random"] = {
466130,
},
["On Quest Accept - Outcast Hizfran"] = {
466131,
466318,
},
["[DNT] Summon Mishi"] = {
466135,
466267,
466268,
466274,
466275,
466510,
466512,
471376,
471561,
472871,
472872,
1213888,
1213889,
1222138,
1222139,
1222171,
1222172,
1238131,
1239771,
1239772,
1240186,
1240209,
1258272,
1258274,
1292881,
1292883,
1293409,
1293410,
},
["Ask Lorewalker Cho a Question"] = {
466138,
},
["Biggest Baddest Bomb Barrage"] = {
466151,
},
["[DNT] Spawn Crystal With Delay"] = {
466157,
},
["[DNT] Check Crystals"] = {
466159,
},
["Residual Crystal Energy"] = {
466160,
},
["1500-Pound \"Dud\""] = {
466204,
466251,
468190,
468200,
},
["Blue Chip Defense"] = {
466167,
466168,
466174,
466205,
466284,
466285,
},
["Gold Chip Defense"] = {
466170,
466171,
466176,
466209,
466238,
},
["Purple Chip Defense"] = {
466172,
466173,
466175,
466207,
466278,
466280,
},
["Curse of Boils"] = {
466182,
466186,
},
["Thunder Punch"] = {
466189,
466190,
466197,
},
["AI Brains - Sit Breakable (DNT)"] = {
466194,
},
["Kill Credit - Priest Ritual"] = {
466198,
474705,
474707,
},
["AI Brains - Eat  Breakable (DNT)"] = {
466201,
},
["AI Brains - Kneel - Breakable (DNT)"] = {
466202,
},
["AI Brains - Talk - Breakable (DNT)"] = {
466206,
},
["AI Brains - Idle - Breakable (DNT)"] = {
466208,
1284803,
1284809,
},
["AI Brains - Kneel + UseStanding Breakable (DNT)"] = {
466210,
},
["AI Brains - WALean Breakable (DNT)"] = {
466213,
},
["AI Brains - Read Breakable (DNT)"] = {
466215,
},
["[DNT] Jump to hiding spot"] = {
466221,
},
["AI Brains - Fishing Breakable (DNT)"] = {
466222,
},
["Boomballing"] = {
466225,
},
["Choice Menu [DNT]"] = {
466226,
},
["Hole Flag"] = {
466231,
},
["Clear All [DNT]"] = {
466232,
1230199,
},
["Wire Transfer"] = {
1218419,
},
["[DNT] Cast on Player - Jump and Hide"] = {
466237,
},
["Trash Collection"] = {
466239,
466244,
470445,
470446,
},
["Gray"] = {
466241,
},
["[DNT][DNT] Daily Hint Timeout"] = {
466250,
},
["[DNT][DNT] Daily Hint"] = {
466253,
},
["Knockback 499"] = {
466260,
},
["[DNT][DNT] Rain"] = {
466271,
},
["Detangle"] = {
466282,
},
["[DNT] Teleport to Vol'dun"] = {
466287,
466289,
},
["Explosive Drive"] = {
466290,
},
["[DNT] Rollable Garbage"] = {
466295,
466300,
},
["[DNT] More Rubbish"] = {
466297,
},
["[DNT] Teleport to Crucible of Storms"] = {
466301,
473064,
},
["Learn Warband Map to Everywhere All At Once (DNT)"] = {
466302,
466304,
},
["[DNT] Avoidance Warning"] = {
466306,
},
["[DNT]Barrel of Tar Kill Credit"] = {
466309,
},
["Move Spot 01  (DNT)"] = {
466310,
},
["[DNT] Dormant"] = {
466315,
469698,
},
["[DNT] Show teleport option"] = {
466320,
},
["[DNT] Summon and sit in bench vehicle"] = {
466322,
466323,
1258858,
1258860,
},
["[DNT] Summon Bench"] = {
466324,
1239703,
1248059,
1289549,
},
["Return to the Story"] = {
466325,
},
["Electrified Lock"] = {
466327,
1222872,
1222876,
1222877,
1222878,
},
["Scatterblast Canisters"] = {
1213156,
},
["Line Is Open (DNT)"] = {
466346,
},
["[DNT][DNT] Cosmetic - Hold Drink"] = {
466347,
},
["Move Spot 02  (DNT)"] = {
466348,
},
["Move Spot 03  (DNT)"] = {
466349,
},
["Move Spot 04  (DNT)"] = {
466350,
},
["Move Spot 05  (DNT)"] = {
466351,
},
["Radiant Presence"] = {
466352,
},
["Ping Line Owner (DNT)"] = {
466353,
},
["(DNT) Talk to Jazz Kill Credit"] = {
466358,
},
["Rocket Line Trigger"] = {
466359,
},
["[DNT] Idle"] = {
466361,
},
["Head Honcho"] = {
466376,
466679,
468927,
471055,
1215785,
1218994,
1221858,
1222407,
},
["Moxie"] = {
466377,
466385,
},
["Taking Charge"] = {
466378,
},
["Arrived in Line (DNT)"] = {
466383,
},
["Portal to K'aresh"] = {
466384,
},
["[DNT] Big Wind"] = {
466389,
},
["Well Fed & Inspired"] = {
466400,
},
["[DNT] Soul"] = {
466401,
},
["[DNT]Faerin Summon 1"] = {
466402,
},
["[DNT] Maw 1"] = {
466403,
},
["[DNT]Faerin Tour 1 Maintain Summons"] = {
466404,
},
["[DNT] Maw 2"] = {
466405,
},
["Move Spot 06  (DNT)"] = {
466406,
},
["[DNT]Cancel Faerin Summon 1"] = {
466407,
},
["Move Spot 07  (DNT)"] = {
466408,
},
["[DNT] Item"] = {
466409,
},
["Move Spot 08 (DNT)"] = {
466410,
},
["Move Spot 09 (DNT)"] = {
466412,
},
["Move Spot 10 (DNT)"] = {
466413,
},
["[DNT] Success"] = {
466414,
1266956,
1266958,
},
["[DNT] Spirit Satisfied"] = {
466415,
},
["Ephemeral Stasis"] = {
466417,
466466,
},
["Line Advertisement (DNT)"] = {
466418,
466426,
},
["Unstable Rocket"] = {
466423,
466481,
},
["Line Holder (DNT)"] = {
466424,
},
["Hotel Line Trigger"] = {
466425,
},
["[DNT] Clear Cooldowns"] = {
466428,
},
["Stink Cloud"] = {
466429,
},
["Black Blood Bite"] = {
466432,
},
["Lock Rewired"] = {
466441,
1222871,
1222873,
1222874,
1222875,
},
["Head Honcho: Mug"] = {
466459,
},
["Head Honcho: Zee"] = {
466460,
},
["[DNT] Xal'aport"] = {
466463,
466465,
},
["Unstable Rocketpack"] = {
466464,
},
["Frostshatter Boots"] = {
1223236,
},
["[DNT]Brewston Area Trigger Kill Credit"] = {
466474,
},
["[DNT]Ping Faerin when Meeting Brewston"] = {
466479,
},
["Ethereal Ghost Vis [DNT]"] = {
466482,
},
["[DNT]Bag of Parcels Spawntracking Credit"] = {
466483,
},
["[DNT] Cosmetic - Fire Wings, Small"] = {
466487,
466488,
},
["[Do not Use][DNT]Spinning Strike"] = {
466490,
466547,
466570,
466616,
468154,
},
["Defibrillators"] = {
466506,
},
["Stormfury Finger Gun"] = {
466508,
466509,
467253,
1221302,
},
["Stormfury Cloud"] = {
466515,
466516,
468052,
471023,
471031,
},
["Molten Gold Knuckles"] = {
466518,
466519,
},
["[DNT] Teleport to Drustvar"] = {
466522,
466523,
1238159,
1238160,
},
["Metal Sheet"] = {
466524,
},
["Hype the Band"] = {
466527,
466534,
1218083,
},
["Inspired Champion"] = {
466529,
},
["Goblin-guided Rocket"] = {
466532,
467379,
467380,
467418,
1216188,
},
["Unstable Crawler Mines"] = {
466536,
466537,
466538,
466539,
466540,
466573,
466597,
469061,
472061,
472339,
472446,
472458,
},
["[DNT]Speak With Citizen"] = {
466543,
},
["Ping Golem - Deliver Crates [DNT]"] = {
466548,
},
["[DNT]Guardian Faerin Leaves"] = {
466551,
},
["AI Brains - Rude (DNT)"] = {
466553,
},
["I Am a Gnome"] = {
466554,
},
["Cleanup After Cutscene FWO [DNT]"] = {
466557,
},
["Ping Golem - Pick Up Crates [DNT]"] = {
466564,
},
["Flail Arms"] = {
466566,
},
["Ping Golem - Open Slime Valve [DNT]"] = {
466572,
},
["[DNT] Check for Tichs"] = {
466582,
},
["Reset Phase + Teleport out of Vault [DNT]"] = {
466584,
},
["[DNT][DNT] Cloudy"] = {
466587,
},
["Explosive Ordnance Disposal"] = {
466591,
},
["Toss Egg"] = {
466593,
1284661,
},
["[DNT] All Complete"] = {
466598,
},
["Void Laser"] = {
466602,
},
["Activating..."] = {
466614,
466894,
466912,
},
["Protective Plating"] = {
466615,
471500,
},
["[DNT]Ping Mage to Open Portal"] = {
466617,
},
["Teleport to the Arathi Highlands"] = {
466618,
},
["KCtP: Creating Portal [DNT]"] = {
466621,
},
["Worldsoul Memory Dismount [DNT]"] = {
466623,
},
["Shredder Fuel"] = {
466628,
466644,
466649,
},
["[DNT][Do not use]Wreckless Leap"] = {
466633,
466664,
1216863,
1216864,
1216865,
1216866,
},
["[DNT] Ping Cho"] = {
466635,
468385,
468386,
472966,
},
["[DNT]Geyarah Wall Walk"] = {
466636,
},
["[DNT]Geyarah Walk Kill Credit"] = {
466637,
},
["[DNT]Faerin Summon 2"] = {
466641,
},
["[DNT]Faerin Tour 2 Maintain Summons"] = {
466642,
},
["[DNT]Cancel Faerin Summon 2"] = {
466643,
},
["RP Chat Bubble on Arathi Crafter"] = {
466648,
},
["Teleport: Tanaris"] = {
466651,
},
["Fuel Low"] = {
466654,
},
["Fuel Empty"] = {
466656,
},
["Void Rocket Barrage"] = {
466657,
466659,
466660,
},
["[Do not Use][DNT]PH.Cone"] = {
466667,
466702,
466714,
467733,
469669,
},
["Scrapfield Vortex"] = {
466673,
},
["Portal to Stormsong Valley"] = {
466678,
},
["Race Times: Skyrocketing Sprint"] = {
466683,
},
["Race Times: The Heaps Leap"] = {
466684,
},
["Race Times: Scrapshop Shot"] = {
466685,
},
["Race Times: Rags to Riches Rush"] = {
466686,
},
["Slime Spout [DNT]"] = {
466694,
},
["Faceless One [DNT]"] = {
466696,
472211,
472212,
1215309,
},
["Ping Golem - Defend Gart[DNT]"] = {
466697,
},
["[DNT]Leaving Fight STRING ID"] = {
466698,
},
["Ping Golem - Follow [DNT]"] = {
466699,
},
["[DNT]Danath Start Conversation"] = {
466701,
},
["Phase Two"] = {
466706,
1293480,
1293481,
},
["Jetpack to Exotics Market"] = {
466707,
470853,
},
["[DNT]Ping Guardian Faerin"] = {
466708,
},
["[DNT] K'aresh Trust Renown Unlock"] = {
466720,
},
["Sentry Totem"] = {
466721,
466724,
466922,
466997,
473632,
473633,
474297,
},
["Blowout!"] = {
466722,
468026,
470405,
1221231,
},
["Dumpster Dive"] = {
466725,
466737,
466742,
},
["Conversation send if Condition Met [DNT]"] = {
466727,
467398,
467515,
1216768,
1216903,
1220523,
1223609,
1224578,
},
["[DNT] Leave"] = {
466729,
},
["Path of the Chosen"] = {
466732,
466734,
466735,
466736,
467321,
471455,
471456,
472234,
472259,
1233662,
1237819,
},
["[DNT]Thoradin's Wall Send Event"] = {
466741,
},
["[DNT]Danath Faerin Wall Tracker Kill Credit"] = {
466744,
},
["Junkyard Smash"] = {
466750,
},
["Shatter Cave Entrance"] = {
466755,
},
["Kill Credit: Cave Collapse DNT"] = {
466757,
},
["Goblin Escape"] = {
466758,
},
["Beta Launch"] = {
466765,
},
["[ph] Intermission Start Push"] = {
466767,
466780,
1225050,
},
["Red Casino Chip"] = {
466768,
466770,
},
["Ve'nari Communicator"] = {
466769,
466817,
467242,
467243,
},
["RP Chat Bubble on Angorla"] = {
466773,
},
["Blue Casino Chip"] = {
466788,
466795,
},
["Purple Casino Chip"] = {
466798,
466801,
},
["Gold Casino Chip"] = {
466803,
466805,
},
["[DNT]Phase Out Marrin Conversation"] = {
466813,
466816,
},
["[DNT]Phase Out Faerin Gives Chase"] = {
466814,
466818,
},
["[DNT]Start Marrin Conversation"] = {
466815,
},
["[DNT] Ping Guardian Earthen"] = {
466822,
472058,
},
["[DNT] Debug Active Bikers"] = {
466826,
},
["`Launch"] = {
466827,
},
["Ping Golem - Golem Breaks [DNT]"] = {
466831,
},
["Start Conversation + Ping Guardian [DNT]"] = {
466832,
},
["Power Smash"] = {
466835,
472215,
},
["Cleanup Crew"] = {
466849,
},
["Plunk"] = {
466852,
466856,
},
["I'm In The Band!"] = {
466854,
},
["Lights!"] = {
466855,
474164,
474173,
474177,
474178,
},
["[DNT]Cancel Combat Phase"] = {
466861,
},
["[ph] Beam Trigger"] = {
466862,
},
["Summon Invasive Worms [DNT]"] = {
466864,
},
["Echoing Chant"] = {
466866,
},
["Breath of Shadow"] = {
466868,
467218,
467220,
472217,
},
["Spotter's Mark"] = {
471429,
},
["Sea Squall"] = {
466878,
},
["[DNT] Floating Projections Bronze Effects"] = {
466884,
},
["Black Bloodstream"] = {
466889,
},
["More Trianbell"] = {
466897,
},
["Backup Vocals"] = {
466898,
},
["Spell Cast if Condition Met [DNT]"] = {
466899,
467244,
474043,
474202,
1225180,
1225184,
1225185,
},
["Roadie Operations"] = {
466900,
},
["Loose Grip On Reality"] = {
466905,
},
["Stimulant"] = {
466929,
},
["NO ENCORES"] = {
466911,
466915,
470469,
},
["Runecaster's Eye"] = {
466916,
466917,
470857,
470864,
470865,
470892,
471858,
472051,
473750,
473751,
},
["[DNT] Floating Projections Area Trigger"] = {
466923,
467067,
},
["N.U.K.U.L.A.R Device"] = {
466925,
467520,
},
["Kill credit [DNT]"] = {
466928,
1214242,
1219736,
1272184,
},
["[ph] Stop Belt Periodic"] = {
466933,
},
["Mulligan"] = {
466934,
},
["[Do not Use][DNT]Ferocious Groundbreaker"] = {
466935,
468196,
471730,
471748,
471848,
},
["Play Scene [GTS]"] = {
466936,
},
["Bail Out!"] = {
466949,
},
["[DNT]Update Phase Self"] = {
466952,
},
["[DNT]Phase out Faerin"] = {
466953,
},
["Ego Check"] = {
466956,
466958,
467011,
1223995,
1225926,
},
["Faulty Zap"] = {
467113,
},
["[DNT] Maintain Phase"] = {
466962,
},
["Gold Knuckles"] = {
466976,
},
["RP Chat Bubble on Goblin Crafter"] = {
466988,
},
["[DNT]Ready 1H Breakable"] = {
466993,
},
["Accept Gazlowe Quest [DNT]"] = {
466995,
},
["[DNT]Flagging Loyalist"] = {
466998,
},
["[DNT]Frightened Citizen"] = {
466999,
},
["[DNT]Destroy Weapon Caches"] = {
467001,
},
["Void Surging"] = {
467007,
},
["Ping Golem - Into Workshop[DNT]"] = {
467009,
},
["[DNT] Stone"] = {
467014,
},
["[DNT] Collect Legal Papers"] = {
467016,
},
["[DNT] Collect Legal Book"] = {
467017,
},
["[DNT] Collect Battle Plan"] = {
467018,
},
["[DNT] Moving Stone"] = {
467019,
},
["[DNT]Ambush Faerin Phase"] = {
467022,
},
["Generic - Alpha 0% [DNT]"] = {
467023,
},
["Kaja'Cola Carrier"] = {
467024,
1214434,
1214698,
1214699,
1214700,
1214703,
1214705,
1214707,
1248402,
},
["Goblomagnetic Bouncing Grenade"] = {
467026,
1215588,
1215594,
1215598,
1215627,
1215659,
1215795,
1215796,
1215797,
1215798,
1215799,
1215800,
1219018,
},
["[DNT]Phase Out Ambush"] = {
467027,
},
["Impact Conversion Matrix"] = {
467029,
1215304,
1215308,
1215631,
1215861,
1215863,
1215864,
1215919,
1215921,
1215928,
},
["Egg Fire"] = {
467032,
},
["L00T RAID-R"] = {
467033,
468233,
473679,
1213486,
1213487,
1213488,
1213493,
1213494,
1213495,
1219068,
},
["Reverse Engineered Goblin Death Bomb"] = {
467034,
1214930,
1214932,
1214972,
1214975,
1214994,
1215105,
1215106,
1215107,
1215108,
1215109,
1215110,
1215111,
1215112,
1215114,
1215115,
1215116,
1215117,
1215118,
1215119,
1215120,
},
["Comically Large Magnet"] = {
467035,
1215268,
1215273,
1215942,
1215946,
1215947,
1215948,
1215950,
1215951,
},
["Biofuel Rocket Gear"] = {
467036,
1216676,
1216677,
1216678,
1216680,
1216681,
1216682,
},
["Pinged Augment Chip"] = {
467037,
1214502,
1214796,
1214802,
1214814,
1214827,
1214902,
1214903,
1214904,
1214905,
1214906,
1214907,
1227114,
},
["Carry Garbage (Goblin)"] = {
467043,
},
["Greater Shell Ward"] = {
467054,
},
["Modify Aura Stacks [DNT]"] = {
467062,
},
["Checked Ego"] = {
467064,
1220835,
},
["Reef Rage"] = {
467065,
},
["Drain Crystal"] = {
467069,
},
["Ride to Court"] = {
467071,
467072,
467074,
471039,
},
["Goblin Airship: Body Color 01 - Green"] = {
467076,
},
["Ve'nari Package Delivery"] = {
467078,
},
["Goblin Airship: Top 01 - Balloon"] = {
467080,
},
["Goblin Airship: Front 01 - Harpoon"] = {
467081,
},
["Goblin Airship: Back 01 - Pipes"] = {
467082,
},
["Goblin Airship: Wings 01 - Flamethrower"] = {
467083,
},
["Veteran's Warbound Battlegear Drop"] = {
467089,
1224320,
},
["Warband Campsite - Nightfall Sanctum"] = {
467092,
},
["Lingering Voltage"] = {
1216966,
1219022,
},
["Fixing Crystal"] = {
467095,
},
["Delve-O-Bot 7001"] = {
467097,
},
["[DNT]Flagging Soldier Visual"] = {
467102,
},
["[DNT]Ready 1H Aura"] = {
467110,
},
["Socket Ring"] = {
467111,
},
["Kill Credit: Socket Ring"] = {
467112,
},
["[DNT] Kill Credit: Unsocket Ring"] = {
467114,
},
["Unsocket Ring"] = {
467115,
},
["Alaenra's Guardian"] = {
467118,
467119,
},
["[DNT] Dead"] = {
467122,
1256365,
1271891,
},
["Faceless One"] = {
467134,
},
["After Supply Crate, Ping Nearby Creature [DNT]"] = {
467139,
},
["Pressing Button"] = {
467162,
},
["[DNT] Stink Smoke"] = {
467163,
},
["[DNT] Sparklesmoke"] = {
467164,
},
["[DNT] Aggro Enemy"] = {
467165,
471559,
1246255,
},
["Bone Thumper Barrage"] = {
467168,
467169,
467170,
467171,
467172,
467173,
467175,
},
["Override Failure"] = {
467185,
},
["Attempt Override"] = {
467186,
},
["[DNT] Dramatic Failure"] = {
467187,
},
["An Egg?"] = {
467188,
},
["[DNT] Bird's Tail Complete"] = {
467196,
},
["[DNT] Show Complete"] = {
467197,
},
["Botanist Ping (DNT)"] = {
467200,
},
["Molten Reign"] = {
467210,
467212,
467213,
},
["Swift as the Hunt"] = {
467222,
1215315,
1215316,
},
["Placing in Jar"] = {
467228,
},
["Queen in a Jar [DNT]"] = {
467229,
},
["Crap Shoot"] = {
467231,
},
["Summon Queen [DNT]"] = {
467232,
},
["Riddled Darkness"] = {
467234,
},
["[DNT]Healing Potion Kill Credit"] = {
467240,
},
["[DNT] Cosmetic - Sleep Zzz Breakable Death Anim"] = {
467245,
},
["Killer Discount"] = {
467246,
467247,
},
["Mister Pick-Me-Up"] = {
474753,
},
["Slime-Covered!"] = {
467252,
},
["[DNT] Cosmetic Fel Transform"] = {
467254,
},
["Sanity Decrease (DNT)"] = {
467256,
467257,
467258,
},
["Cancel Loose Grip On Reality"] = {
467261,
},
["Lowering Insanity"] = {
467262,
},
["Incinerating"] = {
467273,
},
["Explosive Victory"] = {
467292,
},
["Experimental Go-Pack"] = {
467294,
469806,
469807,
469809,
1216418,
},
["[DNT] Cyan Beam"] = {
467296,
},
["Protection (DNT)"] = {
467298,
},
["[DNT]Signet Ring Answer Kill Credit"] = {
467299,
},
["Spectral Summon"] = {
467302,
467313,
},
["Busted Open!"] = {
467303,
1215801,
},
["[DNT] FX - Hype Hustle!"] = {
467305,
},
["Rushing Wind Kick"] = {
1250554,
1250566,
},
["Create Invention [DNT]"] = {
467308,
},
["[DNT]Refuge Joseph Say Random"] = {
467311,
},
["Feed the Queen"] = {
467314,
},
["Jade Empowerment"] = {
467316,
467317,
},
["[DNT]Alveria STOP PLEASE"] = {
467322,
},
["[DNT]Alveria CALM YOURSELF"] = {
467323,
},
["Ghostly Affliction"] = {
467327,
467336,
467337,
467338,
467391,
},
["Ping Pitz - Golem Breaks [DNT]"] = {
467339,
},
["[DNT] Knife"] = {
467340,
},
["Ingredient B - Invention [DNT]"] = {
467342,
},
["[DNT] Lorewalking Teleport to Capital"] = {
467344,
1238290,
},
["[DNT] Forging Hammer"] = {
467377,
},
["Place Void Bait"] = {
467384,
},
["Earthen Toolbox"] = {
467392,
},
["Void Boss Explosion"] = {
467393,
},
["Gob-Glider"] = {
467395,
},
["[DNT] Battlefield Creature LOD Cover Spell"] = {
467396,
},
["Compelling Banishment"] = {
467397,
467433,
467434,
467517,
473681,
},
["[DNT] Demon"] = {
467402,
},
["Backtrace the Signal"] = {
467408,
470518,
470519,
1218636,
1219648,
},
["[DNT] Enforce LOD 1 - Allow Dead"] = {
467416,
},
["[DNT] Enforce LOD 2 - Allow Dead"] = {
467417,
},
["Captured Stalker"] = {
467420,
},
["Creeper Lasso: Area Trigger Dummy"] = {
467421,
},
["Creeper Lasso: Interaction Spell"] = {
467429,
},
["Tagging"] = {
467431,
},
["[DNT] Abandoned"] = {
467435,
},
["Another Happy Landing"] = {
467436,
467438,
467439,
467462,
},
["[DNT] Scenario Completed Aura"] = {
467440,
},
["Cement Shoes"] = {
467441,
1219399,
1219400,
},
["NoCho"] = {
467455,
},
["[DNT] Scenario - Show Player Score"] = {
467456,
},
["Summon Delve-O-Bot 7001"] = {
467465,
},
["Mister Lock-N-Stalk"] = {
1215637,
},
["Yipee!"] = {
467481,
},
["Arathi Crystal Box"] = {
467490,
},
["Precision Blasting"] = {
467492,
},
["Pow-Arr Wash"] = {
467496,
467618,
1220433,
},
["Mass Destruction"] = {
467497,
1249423,
1249424,
1249425,
1249449,
1249453,
1251237,
},
["Sonic Crush"] = {
467501,
467510,
467560,
467564,
467565,
},
["Netherward"] = {
467521,
},
["Blaring Drop"] = {
467537,
467580,
467583,
467584,
467991,
467992,
473260,
1217928,
},
["[DNT]Ping Faerin Soldier and Beggar (LAG)"] = {
467556,
},
["[DNT]Ping Faerin Sermon"] = {
467557,
},
["Dynamo"] = {
467558,
},
["[DNT] Anima Echo w/ Sparkles"] = {
467569,
},
["[DNT] Debug - Clear Mythic Shield"] = {
467573,
},
["Sickening Cloud"] = {
467574,
},
["11.0.7 Void Zone - Player Control - Take the Reins"] = {
467579,
},
["Volatile Void Shard"] = {
467585,
467587,
},
["Poised to Pounce"] = {
467589,
467593,
},
["Launch Elves"] = {
467590,
467591,
467592,
1214128,
1229053,
1285851,
},
["Void Shard Detonation"] = {
467594,
},
["Zombie Stomp"] = {
467596,
467597,
},
["Shadowforge Torch"] = {
467601,
467607,
467622,
},
["Sound Cannon"] = {
467602,
467606,
467615,
469380,
},
["[DNT] Laser Temp Cosmetics"] = {
467610,
},
["[DNT] Spellvis for Scent Trail"] = {
467617,
},
["[DNT] End of Any Story"] = {
467625,
},
["Ready to Rip"] = {
467626,
467628,
},
["[DNT] End of Story 01"] = {
467627,
},
["[DNT] End of Story 02"] = {
467629,
},
["[DNT] End of Story 03"] = {
467630,
},
["Horrible Howl"] = {
467639,
},
["Shadowforge Brazier"] = {
467640,
467643,
467645,
467649,
469950,
},
["The Bell Tolls"] = {
1232992,
},
["[Do not use][DNT]Whirlwind"] = {
467648,
467653,
467701,
468967,
471719,
471743,
},
["[DNT] Aggro Collector"] = {
467658,
},
["[DNT] Warning Collector"] = {
467660,
},
["Warning Knockback"] = {
467662,
},
["Collector's Warning"] = {
467664,
},
["Swelling Tide"] = {
467665,
},
["Mechanical Suit ZX-11100"] = {
467705,
},
["[DNT]Refuge Point Entrance Kill Credit"] = {
467707,
},
["Diggy Doink"] = {
467709,
},
["[DNT]Aelthayste Walk Event"] = {
467710,
},
["Take the Reins"] = {
467722,
467833,
467864,
},
["Mechalizard Line"] = {
467734,
467744,
},
["Canonized"] = {
467750,
},
["Deploy Mole Machine"] = {
467755,
467756,
467757,
467758,
469955,
471465,
},
["[DNT] Debug - Spawn TRAP (Zero Power)"] = {
467760,
},
["Wayward Vrykul's Lantern"] = {
472360,
},
["[DNT] Debug - Spawn TRAP (Half Power)"] = {
467770,
},
["New Delve Companion"] = {
467772,
},
["Pious Pursuit"] = {
467773,
467779,
467780,
1224540,
1224541,
},
["Team Flarendo"] = {
467775,
1221293,
},
["Job's Done!"] = {
467776,
},
["Team Torq"] = {
467783,
1221300,
},
["Overdrive Pylon"] = {
467784,
1215531,
1215548,
1215556,
1215807,
1215819,
1215820,
1215822,
1215823,
1215824,
1222985,
1222986,
1222987,
},
["Gorilla Line"] = {
467785,
},
["Summon Scene (DNT)"] = {
467786,
},
["[DNT] Debug - Spawn TRAP (Near MAX Power)"] = {
467791,
},
["[DNT] Lorewalking Teleport to Drustvar"] = {
467795,
},
["Summon Mana Ray"] = {
467806,
},
["[DNT] Lorewalking Teleport to Freehold"] = {
467812,
},
["Intercepting Charge"] = {
467815,
1277785,
},
["[Do not Use][DNT]Chase"] = {
467816,
},
["[DNT] Lorewalking Teleport to Vol'dun"] = {
467825,
},
["11.0.7 Void Zone - Immobilize"] = {
467838,
},
["Summon Golem[DNT]"] = {
467842,
},
["[DNT] Echo Area Visual"] = {
467843,
},
["Oil Coated"] = {
467848,
},
["[DNT] Summon Xal'atath"] = {
467850,
},
["Holding Void Bomb"] = {
467851,
},
["Faction Override - Horde (DNT)"] = {
467855,
},
["[DNT] Void Sapperbot - Spawn Cosmetics"] = {
467856,
},
["Take Back the Reins"] = {
467857,
467859,
},
["Sunrise Sudser"] = {
467860,
467865,
467872,
467874,
467979,
467984,
},
["Food Fight"] = {
467862,
},
["Waggle Dance"] = {
467867,
467977,
467980,
},
["Wastelander Trap"] = {
467869,
},
["[DNT] Kill Guard"] = {
467878,
},
["[DNT] Arcane Shot Cosmetic - Impact"] = {
467881,
},
["Undead Call"] = {
467886,
468018,
468022,
},
["Omnom"] = {
467887,
},
["Penitent Charge"] = {
467890,
467915,
1300843,
1300849,
1301141,
},
["Gift of the Life-Binder"] = {
467892,
},
["[DNT] Wind Dissolve + Transform Invis Stalker"] = {
467893,
},
["Antorus, the Burning Throne"] = {
467894,
},
["Anti Gravity Zone"] = {
467895,
467898,
},
["Flarendo's Biggest Fan"] = {
467901,
},
["Torq's Biggest Fan"] = {
467903,
},
["ENHANCE"] = {
467904,
467905,
},
["Void Claw"] = {
467908,
},
["Bleak Powder"] = {
467912,
467913,
},
["Hotrod Chest"] = {
467920,
},
["Rekindled Duty"] = {
467921,
467932,
467933,
},
["Overstuffed"] = {
467925,
},
["Livewire"] = {
472982,
472988,
472993,
473005,
473020,
},
["Sustaining Water"] = {
467931,
},
["Purifying Storm"] = {
467935,
},
["Mechalizard Defeated"] = {
467940,
},
["s[DNT] chloe movement force test"] = {
467981,
},
["Rescuing Judge Landro"] = {
467985,
467986,
468007,
468010,
1223583,
},
["[DNT] Codex Spawn Cosmetic Visual"] = {
467989,
},
["Gorilla Defeated"] = {
467993,
},
["Soul Sheer"] = {
467996,
},
["Bubbling Rush"] = {
468002,
},
["[DNT] Sonic Screen FX"] = {
468004,
470394,
},
["[UNUSE]Throw Axe"] = {
468005,
468024,
468032,
},
["[DNT] Codex Overloaded Cosmetic Visual"] = {
468011,
468014,
468015,
468020,
},
["<DNT> Trading Post Credit"] = {
468013,
},
["Darktide Wavebender's Orb"] = {
472336,
},
["Cursed Pirate Skull"] = {
472228,
},
["[DNT] Chromie Stabilize Codex"] = {
468036,
},
["Ping Bees (DNT)"] = {
468042,
},
["[DNT] Chromie Maintains Codex: Chromie"] = {
468043,
},
["[DNT] Trading Post Credit"] = {
468047,
1219007,
1288423,
1288435,
},
["Ping Bees Done (DNT)"] = {
468051,
},
["Rallying Bellow"] = {
468053,
468059,
468070,
468134,
468221,
469804,
469832,
470867,
472043,
472044,
472045,
472046,
1251211,
1251464,
1251472,
1283271,
},
["Goblin Grapnel"] = {
468064,
},
["Up and Away"] = {
468073,
},
["Leap from Zeppelin"] = {
468081,
},
["[DNT] Send Event - Q02 Accepted"] = {
468082,
},
["[DNT] Beckon"] = {
468083,
},
["Resonant Echoes"] = {
468119,
468120,
472714,
1213814,
1218694,
1221441,
},
["Lost in Thought"] = {
468122,
1293351,
},
["Ask a Question"] = {
468124,
1215711,
1242675,
1263291,
1281995,
1295002,
1295242,
1295250,
1295326,
1322965,
},
["[DNT] Debug - Amplification Sequence"] = {
468132,
},
["[DNT] Tracking: Identified Rogue's Thistle"] = {
468137,
},
["[DNT] Tracking: Identified Banana Rum Berries"] = {
468138,
},
["[DNT] Tracking: Identified Fire Breathing Chili Sac"] = {
468139,
},
["[DNT] Tracking: Identified Koatin's OIl"] = {
468140,
},
["[DNT] Tracking: Identified Deadwind Catfish"] = {
468141,
},
["[DNT] Tracking: Identified Giant Growth Fish"] = {
468142,
},
["[DNT] Tracking: Identified Sholazar Nettles"] = {
468143,
},
["[DNT] Tracking: Identified Highland Crawdaddies"] = {
468144,
},
["Burning Boo-Boo"] = {
468145,
},
["[DNT] Ping Duelist Boss"] = {
468150,
},
["Satchel of Carved Undermine Crests"] = {
474279,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Full Path Version"] = {
468160,
},
["11.1 UM - LS03 - Q02 - CREDIT: Rat Underground Travel"] = {
468161,
},
["Leviathan Axe"] = {
468162,
473656,
},
["Generic - Alpha 0% - No Aggro (30s) [DNT]"] = {
468163,
},
["Hand Over Gallagio Deed"] = {
468171,
470946,
},
["Buckshot Blast"] = {
468173,
468176,
468933,
},
["Chopped Liver"] = {
468180,
468182,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Abbreviated Path Version"] = {
468188,
},
["Rat Burrow - Alpha 0% - No Aggro (30s) [DNT]"] = {
468189,
},
["[DNT] Teleport to Burrow Exit"] = {
468191,
},
["What's That Ticking?"] = {
468193,
},
["Vehicle Knockback"] = {
468203,
},
["Incendiary Fire"] = {
468207,
468214,
468486,
468487,
},
["Vulnerability Detected"] = {
468210,
1213370,
1213371,
1213372,
},
["[DNT]Zeppelin"] = {
468212,
},
["Using Invention"] = {
468213,
},
["Slashing Prices"] = {
468229,
},
["Sunken Surge"] = {
468231,
468232,
468250,
},
["[DNT]Switch Phase"] = {
468238,
},
["[Do not Use][DNT]Explosive Smash"] = {
468239,
},
["Throw Leftovers [DNT]"] = {
468241,
},
["Check Location"] = {
468243,
468244,
468419,
468420,
468423,
468424,
},
["Looking for a New Hive Location"] = {
468251,
},
["[Do not Use][DNT]PH.Summon"] = {
468257,
},
["Throw Oil [DNT]"] = {
468259,
},
["Throw Wrench [DNT]"] = {
468265,
},
["Dam!"] = {
468276,
468608,
},
["Put Your Feet Up!"] = {
468290,
},
["Unpolished"] = {
468292,
},
["[DNT] Pillow"] = {
468296,
},
["Azeroth's Resolve"] = {
468302,
},
["[DNT]Place Posters Kill Credit"] = {
468305,
},
["11.1 UM - LS03 - Q02 - Vendor -> Alley Abbreviated Path Version"] = {
468306,
},
["[DNT] Teleport to Burrow Entrance"] = {
468308,
},
["Fishcan's Favor"] = {
468311,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Azerite Powder [DNT]"] = {
468313,
},
["\"Applied Mixology\" - Use Azerite Powder Controller [DNT]"] = {
468319,
},
["Explusion Beam"] = {
468326,
},
["Searching through Pack..."] = {
468340,
},
["[DNT] Hey Everyone"] = {
468346,
},
["\"Applied Mixology\" - Use Mana Cell Energy Controller [DNT]"] = {
468356,
},
["\"Applied Mixology\" - Use Void Essence Controller [DNT]"] = {
468357,
},
["Mark of the Hunted"] = {
468370,
468371,
},
["Ride Chair"] = {
468374,
1252023,
1264958,
},
["Conversation Aura: Talk/Question/Salute [DNT]"] = {
468384,
},
["[DNT]Ping Goblin HOA for Chance Say Random"] = {
468389,
},
["The Speaker Scene"] = {
468390,
},
["[DNT] Subwoofer Visual State"] = {
468396,
},
["Queen's Guardian [DNT]"] = {
468402,
468403,
},
["Brutal Impale"] = {
468405,
},
["Queen Update"] = {
468406,
468410,
},
["Ping Queen"] = {
468413,
},
["Bullseye Windblast"] = {
1251788,
1251798,
1280001,
},
["Barrel of Goodies"] = {
468432,
468437,
472292,
},
["Billowing Wind"] = {
1279961,
},
["Bark!"] = {
468449,
1238814,
1241247,
},
["Beyond the Grave"] = {
468450,
1289360,
},
["Sanctum of Domination"] = {
468451,
},
["Bear the Burden"] = {
468454,
},
["[DNT] Despawn Passengers"] = {
468470,
},
["[DNT] Anima Echo v3"] = {
468476,
},
["[DNT] Wayshrine Sparkle"] = {
468480,
},
["Infusing New Energy Drink"] = {
468496,
},
["[DNT] Floating Book Aura"] = {
468497,
},
["Axe Proof"] = {
468501,
},
["[DNT] Soulbinder Boss Cosmetic"] = {
468502,
},
["Alleria Windrunner"] = {
468510,
468511,
1236216,
1241842,
1279163,
1279170,
1279171,
1282498,
},
["[DNT] Trading Post Tracking - Photo Booth"] = {
468514,
},
["[DNT] Trading Post Tracking - Vista Point Prop"] = {
468515,
},
["\"Applied Mixology\" - Azerite Powder Use Visual [DNT]"] = {
468516,
},
["[DNT] Aura Animkit - Open -> Stand Loop"] = {
468517,
},
["\"Applied Mixology\" - Mana Cell Energy Use Visual [DNT]"] = {
468519,
},
["Vortex Storm"] = {
468520,
468521,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Mana Cell Energy [DNT]"] = {
468522,
},
["[DNT] Echo Device Missile Cosmetic"] = {
468525,
},
["\"Applied Mixology\" - Void Essence Use Visual [DNT]"] = {
468527,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Void Essence [DNT]"] = {
468529,
},
["[DNT] Echo Device Trail Scene"] = {
468530,
},
["[DNT] Boost Bunny Aura"] = {
468542,
},
["ReverseCast: Challenge Alpha [DNT]"] = {
468547,
468548,
},
["[DNT] Trading Post Traker - Anniversary Title Obtained"] = {
468550,
},
["Summon Locus-Walker"] = {
468551,
},
["Repulse"] = {
1250968,
1263528,
1269902,
1332069,
},
["Not Quite Dead"] = {
468565,
},
["Forged Hope"] = {
468566,
},
["Designed Disaster"] = {
468575,
468802,
468818,
},
["Shattering Sweep [DNT]"] = {
468577,
},
["Double Smash"] = {
468579,
468580,
},
["[DNT] Quest End/Abandoned"] = {
468582,
},
["[DNT] Cone Slash"] = {
468583,
},
["Empowering Lash"] = {
468585,
},
["[DNT] Trading Post Tracker - HS Game Complete"] = {
468586,
},
["Naga Curse"] = {
468589,
},
["[DNT] Darkfuse Demolitionist Cosmetic"] = {
468599,
},
["Dam Rubble"] = {
468604,
468606,
},
["Glyph of Tiger Palm"] = {
468605,
},
["Playing Ball [DNT]"] = {
468607,
473392,
1217089,
},
["Glyph Dummy Aura"] = {
468609,
},
["Cleanup After Cutscene MCS [DNT]"] = {
468610,
},
["[DNT]In Chains"] = {
468612,
},
["Leaping Spark"] = {
468613,
468616,
468618,
468619,
468648,
468844,
468845,
1218598,
},
["Defiant Roar"] = {
468617,
},
["Greater Tear"] = {
468623,
},
["Greater Rip"] = {
468624,
},
["[DNT] Water Cosmetic"] = {
468628,
},
["[DNT] Set World State"] = {
468629,
},
["KC: Civilian Rescued [DNT]"] = {
468634,
},
["[DNT] Tripwire"] = {
468636,
1242833,
1257118,
},
["[DNT] Tripwire Beam"] = {
468637,
},
["[DNT]Q01 Belx Proxy Convo"] = {
468641,
},
["[DNT] Ping Tripwire Creator"] = {
468642,
1257120,
},
["[DNT] Attune Fizzle"] = {
468645,
},
["[DNT] Attune Success"] = {
468646,
},
["Disarming Tripwire"] = {
468650,
},
["Black Blood Bombardment"] = {
468651,
470302,
},
["Indicating"] = {
468652,
},
["[DNT]Summon Keets"] = {
468657,
},
["Elemental Carnage"] = {
468658,
472312,
},
["[DNT]Keets Explsion"] = {
468662,
},
["[DNT]Keets Explosion Do Not Use"] = {
468664,
},
["[DNT]Explosion Effect"] = {
468669,
},
["Blackrock Depths (Normal Raid)"] = {
468675,
468676,
},
["Crabsplosion"] = {
468679,
},
["[DNT] Attune Explode"] = {
468681,
},
["Augmented Crystal Scanner"] = {
468682,
471161,
},
["Boomerang Wrench"] = {
468691,
},
["Dark Iron Dynamite"] = {
468692,
468795,
},
["Uncontrolled Destruction"] = {
468694,
},
["Snakeskin Quiver"] = {
468695,
},
["[DNT]Darkfuse Smuggler Attack"] = {
468699,
},
["Serpentine Strikes"] = {
468701,
1282710,
},
["[DNT] Can See Renzik and Gazlowe End Loc 2"] = {
468702,
},
["Serpentine Ryhthm"] = {
468703,
},
["Serpentine Blessing"] = {
468704,
},
["[DNT] Floating Projections Bronze Effects - Tanaris"] = {
468706,
},
["[DNT] Chromie Changes Codex CDI"] = {
468708,
},
["[DNT]Summon Glizza"] = {
468709,
},
["[DNT]Summon Razi"] = {
468711,
},
["[DNT] Pamsy's Crew"] = {
468712,
},
["[DNT] Chromie Changes Codex CDI - Passenger"] = {
468715,
},
["Icky Sticky Slime"] = {
468721,
},
["Balloon Burst (DNT)"] = {
474648,
},
["Plant Seaforium Charge"] = {
468724,
468726,
},
["Mug Taking Charge"] = {
468728,
},
["Gooey Slam"] = {
468730,
468734,
},
["[DNT] Summon Gold-Crazed Creatures"] = {
468731,
},
["[DNT] Ping Vrykul Area Trigger"] = {
468744,
},
["Bazooka Visual (DNT)"] = {
468752,
},
["[DNT] Crystalline Zap Visual"] = {
468753,
},
["Crystalline Zap"] = {
468754,
},
["Bazooka Blast"] = {
468755,
468756,
1225223,
},
["Bazooka Ping (DNT)"] = {
468760,
},
["Splatter Stomp"] = {
468765,
},
["[DNT] Ping Inert Guard Area Trigger"] = {
468786,
},
["Vrykul Spawn [DNT]"] = {
468787,
},
["[DNT] Cosmetic - Rummage Dirt"] = {
468788,
},
["Zee Taking Charge"] = {
468794,
},
["Green Sash"] = {
468797,
},
["Cheating"] = {
468801,
},
["Viscous Upheaval"] = {
468803,
},
["[DNT] Ride Mana Ray"] = {
468804,
470256,
},
["Gigazap"] = {
468811,
468812,
468813,
468824,
468831,
468863,
469083,
469084,
},
["Blow Up"] = {
468814,
},
["[DNT] Ping Duelists"] = {
468819,
},
["[DNT] Ping Duelists - On Death/Leave Combat"] = {
468821,
},
["[DNT] Kill Credit: Open Chest"] = {
468834,
},
["[DNT]Q02 Turn In Proxy Convo"] = {
468835,
},
["Leaping Sparks"] = {
468841,
468846,
},
["Cheer on Cast [DNT]"] = {
468847,
},
["Sodie Pop"] = {
468855,
468857,
},
["[DNT]Flag Tracking Quest - Cauldron"] = {
468856,
},
["[DNT]Flag Tracking Quest - Abandoned Toolbox"] = {
468858,
},
["[DNT]Flag Tracking Quest - Unsupervised Takeout"] = {
468859,
},
["[DNT]Flag Tracking Quest - Golf Club"] = {
468860,
},
["[DNT]Flag Tracking Quest - Cocktail"] = {
468861,
},
["[DNT]Flag Tracking Quest - Kaja Cooler"] = {
468864,
},
["[DNT]Flag Tracking Quest - Barbecue"] = {
468865,
},
["[DNT]Flag Tracking Quest - Cards"] = {
468866,
},
["DeLux L-A-Vator"] = {
468868,
},
["[DNT] Use Spring Taxi"] = {
468870,
468871,
},
["Red Asphalt"] = {
468872,
469794,
469829,
1263617,
},
["Summon Vrykul [DNT]"] = {
468876,
469366,
},
["Double Whammy Shot"] = {
468877,
469490,
469491,
469601,
1220398,
1220399,
1220447,
1223085,
},
["Xal'atath teleporting"] = {
468878,
},
["Quake and Quell"] = {
468886,
468907,
468920,
470656,
},
["\"Market Research\" - Hips Stand and Drink [DNT]"] = {
468905,
},
["Memoric Awakening"] = {
468906,
1217307,
},
["[DNT]Summon 3 Minus Slimes"] = {
468910,
},
["[DNT]Summon Random Slimes"] = {
468911,
},
["Ear Splitter"] = {
468915,
},
["[DNT] Stave Bunny - Maintain Summon"] = {
468916,
},
["[DNT] Stave Bunny - Summon"] = {
468917,
},
["[DNT] Start Heaps Arrival Conversation"] = {
468918,
},
["[DNT]Summon 2 Regular Slimes"] = {
468921,
},
["[DNT]Summon 1 Big Slime"] = {
468922,
},
["Relentless Order"] = {
468931,
468935,
},
["Wrench Wallop"] = {
468932,
},
["Sunseeker Mushroom"] = {
468936,
},
["[DNT] In Own Plot"] = {
468939,
},
["SILENCE!"] = {
468940,
},
["Unsealing"] = {
468941,
1223691,
1223692,
1265303,
},
["[DNT] Stave Bunny Target - Maintain Summon"] = {
468943,
},
["[DNT] Stave Bunny Target - Summon"] = {
468944,
},
["Vrykul Spawn Memory Test [DNT]"] = {
468950,
},
["[DNT] Teleport Random"] = {
468956,
},
["Look Down"] = {
468957,
},
["Wonder Ball"] = {
468958,
468968,
468970,
473032,
},
["Astronomical Impact"] = {
468960,
},
["[Do not use][DNT]Ferocious Slam"] = {
468972,
},
["Berserk [DNT]"] = {
468973,
},
["Break It Up"] = {
468979,
468989,
468991,
470973,
},
["Shrieking Decibels"] = {
468980,
470701,
},
["[DNT]Phase Joseph Kill Credit"] = {
468996,
},
["[DNT] Spawn Wave Bunnies"] = {
468998,
},
["Wailing Pipes"] = {
469001,
469002,
},
["Shadowguard Cannon"] = {
469003,
},
["Hail of Stars"] = {
469004,
},
["Shadowguard Skiff"] = {
469011,
},
["Ralia Dreamchaser"] = {
469014,
},
["Maintain Ingredient Quest Giver"] = {
469017,
},
["[DNT] Mech Electric VFX"] = {
469022,
1217966,
},
["[DNT] Q07a - Echoes Visible"] = {
469027,
},
["[DNT] Echo Surveyor Blastoff"] = {
469040,
},
["Agonizing Torture"] = {
469108,
469117,
},
["Searing Shrapnel"] = {
469043,
472333,
},
["Apply Goblin Mask [DNT]"] = {
469044,
},
["[DNT] Board Game Cosmetic"] = {
469050,
},
["On Quest Accept - Alleria Windrunner"] = {
469071,
},
["[DNT] Battlefield Explosion - Trigger Random Explosion"] = {
469078,
},
["[DNT] Battlefield Explosion - 001"] = {
469089,
},
["Luminous Ward"] = {
469095,
},
["[DNT] Can Start Q07/08 Conversation"] = {
469096,
},
["[DNT] Start Q07/08 Conversation"] = {
469097,
},
["[DNT] Trigger on Missle"] = {
469100,
},
["[DNT] Battlefield Explosion - 002"] = {
469102,
},
["[DNT] Battlefield Explosion - 003"] = {
469103,
},
["[DNT] Battlefield Explosion - 004"] = {
469104,
},
["Vrykul Rune"] = {
469109,
469111,
},
["[DNT] Battlefield Explosion - 005"] = {
469116,
},
["[DNT]Q09 Proxy Convo"] = {
469118,
},
["Crystalline Absence"] = {
469120,
},
["[DNT] Chromie Transforms"] = {
469125,
},
["Power Chord"] = {
469136,
469137,
},
["[DNT] Close to Durzan"] = {
469164,
},
["[DNT] Cancel Close to Durzan"] = {
469165,
},
["\"Market Research\" - Bakishroth Clone Name Change [DNT]"] = {
469171,
},
["[DNT] Tuning Stave Bunny Visual"] = {
469175,
},
["[DNT] Can Start Q010/011 Conversation"] = {
469176,
},
["[DNT] Start Q010/011 Conversation"] = {
469177,
},
["[DNT] Summon Stave"] = {
469178,
},
["[DNT] Maintain - Summon Stave"] = {
469179,
},
["\"An Eye for Trouble\" - Bakishroth the Empowered Flavor Beam [DNT]"] = {
469185,
},
["Mechanical Debris"] = {
469192,
},
["J-16 Buster Rocket Tag"] = {
469196,
},
["[DNT]Q013 Turn In Proxy Convo"] = {
469197,
},
["J-16 Buster Rocket"] = {
469200,
469281,
469282,
},
["Salvage from Above!"] = {
469205,
469408,
},
["[DNT]Chain Beam"] = {
469207,
},
["Brutal Club"] = {
469213,
469214,
469215,
1219406,
1219419,
},
["[DNT] Visiting Neighbor Plot"] = {
469226,
},
["Cleanup After Cutscene FWT [DNT]"] = {
469240,
},
["Cleanup After Cutscene FID [DNT]"] = {
469241,
},
["Sample Toss"] = {
469243,
},
["[DNT] Summon Guard"] = {
469244,
},
["[DNT] Ping Big Kinook"] = {
469249,
},
["[DNT] Ping Lorewalker Cho"] = {
469250,
},
["[DNT] Ping Maru"] = {
469251,
},
["[DNT] Ping Reshad"] = {
469252,
},
["[DNT] Ping Jepetto"] = {
469253,
},
["Letters"] = {
469255,
},
["[DNT] Inert Area Trigger"] = {
469264,
469267,
469268,
469269,
},
["Amped"] = {
469274,
},
["[DNT] Summon Companion"] = {
469275,
},
["Worthy Sacrifice"] = {
469279,
469283,
},
["Giga Coils"] = {
1219100,
},
["[DNT] Leaky Gasket Interact"] = {
469288,
469289,
},
["Giga Blast"] = {
471619,
1218433,
},
["Summon Hyena - Sound Only"] = {
469291,
},
["Summon T0 Slime (3) [DNT]"] = {
469292,
},
["Summon T1 Slime (1) [DNT]"] = {
469294,
},
["Summon Corpse Bird - Sound Only"] = {
469298,
},
["Spawn Debris"] = {
469300,
469323,
},
["Steed of Liberty"] = {
469304,
},
["Carrying Fireworks"] = {
469307,
},
["[DNT] Combat Role Unset"] = {
469310,
},
["[DNT] No Curio Selected"] = {
469315,
},
["Stand Against Evil"] = {
469317,
},
["Purging Blaze"] = {
469318,
469572,
},
["Fireworks Vehicle"] = {
469319,
},
["Righteous Protection"] = {
469321,
},
["Light's Countenance"] = {
469325,
},
["Ingredient A - Visuals"] = {
469336,
},
["Sacred Strength"] = {
469337,
},
["Infused Cinderbrew"] = {
469338,
},
["Web-Wrapped Axe"] = {
469339,
},
["Shattering Reverb"] = {
469340,
},
["Gravekeeper's Axe"] = {
469341,
},
["Opal Lily"] = {
469342,
},
["Jade Pearl"] = {
469343,
},
["Molten Thunder"] = {
469344,
469346,
1220842,
},
["[DNT] Shadowcrown Suicide Spell"] = {
469354,
},
["Giga Bomb"] = {
469359,
469361,
1218983,
1218984,
1226627,
},
["Fling Giga Bomb"] = {
471592,
1226597,
1226633,
1226634,
},
["[DNT] Trigger on Missile"] = {
469367,
},
["I'm Dead !(DNT)"] = {
469368,
},
["Explosive Payload"] = {
469375,
469384,
470047,
470049,
470158,
},
["Carrying Boomball!"] = {
469381,
469412,
},
["Poke Boomball"] = {
469383,
1225112,
1225119,
1225120,
1225121,
},
["Perforating Wound"] = {
469391,
469393,
},
["Heavy Bass"] = {
469392,
},
["11.1 Undermine - WQ - Simple 07 - Bilgewater - Credit and Aura Remove [DNT]"] = {
469394,
},
["Return Boomball - COSMETIC"] = {
469398,
},
["Reverberating Ad-Lib"] = {
469399,
},
["[DNT] Wastelanders Dissolve Out"] = {
469401,
},
["[DNT] Sand Camera Effect"] = {
469402,
},
["[DNT] Sand Dissolve Long"] = {
469403,
},
["Shoutout!"] = {
469405,
},
["[DNT] Wastelanders Dissolve Out - No Anim"] = {
469406,
},
["[DNT] Moira Thaurissan"] = {
469407,
469418,
469437,
469448,
469450,
469501,
469502,
469503,
469504,
469505,
469506,
469507,
469508,
469509,
469510,
469511,
469512,
469513,
469514,
469515,
469516,
469517,
469518,
469519,
469520,
469522,
469523,
469524,
469525,
469526,
469527,
469528,
469529,
469530,
469531,
469532,
469533,
469534,
469535,
469536,
469538,
469539,
469540,
469541,
469542,
469543,
469544,
469545,
469546,
469547,
469549,
469550,
469551,
469552,
469553,
469554,
469555,
469556,
469557,
469558,
469559,
469560,
469561,
469562,
469563,
},
["Divine Spurs"] = {
469409,
},
["A Just Reward"] = {
469411,
},
["Lightbearer"] = {
469416,
},
["Remove Costume"] = {
469424,
},
["Resonant Wave"] = {
469425,
469426,
469427,
470964,
471221,
},
["Resonant Waves"] = {
469429,
},
["Cyrce's Zephyr"] = {
470168,
},
["[DNT] Cosmetic - Emote Reading Book [5sec]"] = {
469432,
},
["[DNT] Force Kelsey Yance: Read a Book"] = {
469438,
},
["Inspired Guard"] = {
469439,
},
["Holy Reprieve"] = {
469445,
},
["Absolute Aegis"] = {
469447,
},
["PH.Cone"] = {
469449,
},
["[DNT] In Area"] = {
469451,
},
["Ingredient B - Visuals"] = {
469453,
},
["Ingredient C - Visuals"] = {
469462,
},
["[DNT] Fortune Marker - 02 - Face: 01 Ace"] = {
469464,
},
["[DNT] Fortune Marker - 02 - Face: 02 Two"] = {
469465,
},
["[DNT] Fortune Marker - 02 - Face: 03 Three"] = {
469466,
},
["[DNT] Fortune Marker - 02 - Face: 04 Four"] = {
469467,
},
["Ingredient D - Visuals"] = {
469468,
},
["[DNT] Fortune Marker - 02 - Face: 05 Five"] = {
469469,
},
["[DNT] Fortune Marker - 02 - Face: 06 Six"] = {
469470,
},
["[DNT] Fortune Marker - 02 - Face: 07 Seven"] = {
469471,
},
["[DNT] Fortune Marker - 02 - Face: 08 Eight"] = {
469472,
},
["Black Trickshot"] = {
469473,
469594,
},
["Divine Reach"] = {
469476,
},
["[DNT] Low Breath Warning"] = {
469477,
},
["Sludge Claws"] = {
469478,
469479,
472878,
},
["[DNT][DNT] Earthen Female Spyglass"] = {
469482,
},
["[DNT] Wastelander Dissolve In"] = {
469483,
},
["[DNT] Crate"] = {
469485,
},
["[DNT] Writ-weaver Dissolve In"] = {
469488,
},
["[DNT] Summoner Reverse Cast"] = {
469494,
},
["[DNT] Ping Stave Bunnies"] = {
469495,
},
["Cave Aura"] = {
469498,
469500,
},
["Righteous Slash"] = {
469564,
469568,
},
["[DNT] Hammering"] = {
469565,
469567,
1260350,
},
["Sound Check"] = {
469573,
469631,
},
["[DNT][DNT] Random Teleport"] = {
469574,
},
["Inhyldir the Cursed"] = {
469589,
469590,
},
["[DNT] Ale Spill"] = {
469591,
469603,
},
["[DNT] Wastelanders Dissolve Out 02"] = {
469596,
},
["[DNT] Wind Dissolve + Transform Invis Stalker - Fast"] = {
469598,
},
["[DNT] Mopping"] = {
469600,
},
["Flaming Twisters"] = {
469608,
469621,
469633,
470175,
1251260,
1283558,
1283561,
1310119,
},
["Door VFX"] = {
469609,
},
["Carry Mini Amp"] = {
469639,
},
["Drop Mini Amp"] = {
469640,
469641,
},
["Weapon Test"] = {
469645,
},
["Orweyna's Fury"] = {
469747,
473911,
},
["Too Much Hype..."] = {
469650,
1218045,
},
["Destructive Roots"] = {
469654,
},
["Potion Progress"] = {
469655,
},
["Remove a Stack [DNT]"] = {
469656,
1270698,
1270777,
},
["Echo Distortion"] = {
469671,
469705,
},
["Beating"] = {
469692,
},
["[DNT] Brawl Aura"] = {
469693,
},
["Throw Ale"] = {
469694,
469695,
},
["[DNT]Stomp Termite"] = {
469696,
},
["[DNT]Termite Aura"] = {
469697,
},
["Tempered in Battle"] = {
469701,
},
["Grapple Hold"] = {
469702,
},
["[DNT] Invisible Vehicle"] = {
469720,
},
["Backwash"] = {
469721,
469812,
},
["Cancel Arc Emitter [DNT]"] = {
469727,
},
["[DNT] Surveyor Destroy"] = {
469738,
},
["[DNT] Echo Surveyor Object Attachment"] = {
469745,
},
["[DNT] Balloon Aura - Trading Post - Light Blue"] = {
469748,
},
["Holding Firework"] = {
469749,
},
["Ingredient Needed!"] = {
469750,
},
["[DNT] Balloon Aura - Trading Post - Light Blue - Trading Post Credit"] = {
469751,
},
["[DNT] Balloon Aura - Trading Post - Dark Blue - Trading Post Credit"] = {
469752,
},
["[DNT] Balloon Aura - Trading Post - Bronze - Trading Post Credit"] = {
469755,
},
["[DNT] Balloon Aura - Trading Post - Gold - Trading Post Credit"] = {
469756,
},
["[DNT] Balloon Aura - Trading Post - Dark Blue"] = {
469757,
},
["[DNT] Balloon Aura - Trading Post - Bronze"] = {
469760,
},
["[DNT] Balloon Aura - Trading Post - Gold"] = {
469763,
},
["Cauterizing Magma"] = {
469765,
},
["Iron Strength"] = {
469769,
},
["Blessed Calling"] = {
469770,
},
["Lead the Charge"] = {
469780,
},
["Cosmetic - Goo Spash (Green) [DNT]"] = {
469782,
},
["Cosmetic - Goo Spash (Purple) [DNT]"] = {
469783,
},
["Cosmetic - Goo Spash (Blue) [DNT]"] = {
469785,
},
["11.1 Undermine - Bilgewater - Simple 06 - Cancel Firework Aura"] = {
469786,
},
["Cosmetic - Goo Spash (Red) [DNT]"] = {
469787,
},
["[DNT] Dance Party"] = {
469790,
},
["[DNT]Gryphon Corruption Beam"] = {
469791,
},
["For the Alliance"] = {
469801,
472307,
},
["Pocket Sand"] = {
469802,
},
["Bubble Burp"] = {
469816,
469818,
},
["Transcribing Scientific Data"] = {
469827,
},
["Story Attendance - Story 01"] = {
469830,
},
["Mega Lava Barrage"] = {
469835,
469842,
469851,
469864,
},
["Entranced!"] = {
469834,
472298,
472299,
1218351,
},
["Anim Replacement - WAWalk over Walk"] = {
469836,
},
["Story Attendance - Story 02"] = {
469837,
},
["Story Attendance - Story 03"] = {
469838,
},
["[DNT]Gryphon Visual Spell"] = {
469839,
},
["Customspell02 > Customspell04 [DNT]"] = {
469844,
},
["Sentinel - Owl - Dissolve In"] = {
469845,
},
["Sentinel - Owl - State Out"] = {
469846,
},
["[DNT] Debug"] = {
469852,
},
["|cffFFD200Drop Candle"] = {
469853,
},
["|cffFFD200Drop Air Totem"] = {
469854,
},
["[DNT] Barge Visual"] = {
469856,
},
["[DNT] Ride Barge - Pt 3"] = {
469860,
},
["[DNT] Ride Barge - Pt 2"] = {
469861,
},
["[DNT] Ride Barge - Pt 0"] = {
469862,
},
["[DNT] Ride Barge - Pt 1"] = {
469863,
},
["Blackrock Depths (LFR Raid)"] = {
469866,
469867,
469868,
},
["Swift Steady Flight"] = {
469875,
},
["Barbed Scales"] = {
469880,
},
["Eye of Kezan"] = {
469889,
},
["Leveling Earth"] = {
469894,
},
["[DNT] Crystalline Charge Visual"] = {
469896,
},
["Crystalline Charge"] = {
469897,
},
["Fel Hunger"] = {
469898,
},
["Scrap Dump"] = {
469900,
469901,
},
["[DNT] FX"] = {
469902,
},
["Winding Up"] = {
469917,
1300670,
},
["[DNT] Fireworks"] = {
469923,
},
["Ghostly Ambush"] = {
469924,
},
["Magma Strike"] = {
469935,
},
["Guided By Critical Strike"] = {
469937,
},
["Guided By Haste"] = {
469938,
},
["Guided By Mastery"] = {
469941,
},
["Guided By Versatility"] = {
469942,
471531,
},
["Lingering Grace"] = {
469945,
469946,
469947,
},
["[DNT] Barge Interact"] = {
469949,
},
["[DNT] General Angerforge"] = {
469953,
},
["[DNT]Teleport Void Fragment"] = {
469960,
469961,
},
["Fractured"] = {
469966,
469967,
},
["[DNT] Wounded Ray"] = {
469969,
},
["[DNT] Warp Stalker Emerge"] = {
469972,
},
["[DNT] Shahata - Summon"] = {
469975,
},
["[DNT] Shahata - Maintain Summon"] = {
469976,
},
["On the Job"] = {
469977,
},
["[DNT] Summon Shahata + Bunny"] = {
469978,
},
["[DNT] Spawn Warpstalker"] = {
469979,
},
["Holding Drink [DNT]"] = {
469980,
},
["Kill-o-Block Barrier"] = {
469981,
472481,
1214843,
1214850,
},
["[DNT]Rouse Worker"] = {
469983,
},
["Toughened Tempest Pelt"] = {
469989,
},
["[DNT][DNT] Select Scenario Step"] = {
470000,
},
["Heroic Kick"] = {
470013,
},
["Summon Subwoofer"] = {
470019,
},
["Signature Spell"] = {
470021,
},
["[DNT] Dawnbreaker Interior Player Remover"] = {
470023,
470030,
},
["Echo Stomp"] = {
470025,
473689,
},
["Razorchoke Vines"] = {
470038,
470039,
470041,
470043,
472819,
472858,
473508,
},
["Crystal Slam"] = {
470040,
},
["Periodic Check (DNT)"] = {
470045,
},
["Energy to 0 [DNT]"] = {
470048,
},
["Fortify"] = {
470062,
},
["Coalescing Water"] = {
470076,
470077,
},
["[DNT] Crash - Fade to Black"] = {
470083,
},
["[DNT] Phase Transition Cover"] = {
470084,
},
["Marking Bingo Card"] = {
470086,
},
["Molten Gold Pool"] = {
470088,
},
["Divided Duo"] = {
470090,
470091,
},
["[DNT] Reliquary Cosmetic Attachment"] = {
470093,
},
["Unstable Prototype"] = {
470096,
470097,
470102,
470298,
470390,
470400,
473664,
473667,
474252,
1216404,
},
["Breaking Control"] = {
470110,
1219273,
},
["[DNT] Cosmetic Channel Effect"] = {
470111,
},
["[DNT] Exit Mount Spell"] = {
470114,
1231026,
},
["[DNT] Disable Auto Attack"] = {
470115,
},
["Chasting Strike"] = {
470116,
},
["Toy Sword and Shield"] = {
470119,
},
["Warglaive of Azzinoth"] = {
470130,
},
["[DNT]Flag Tracking Quest - Unexploded Firework"] = {
470133,
},
["Deliver Newspaper"] = {
470135,
470139,
},
["Falling Grace"] = {
470137,
470138,
},
["Informed Citizen - Name Override [DNT]"] = {
470140,
},
["Cosmetic - Reading Scroll, Upper Only"] = {
470141,
},
["Mug"] = {
470142,
},
["Little Sawblade"] = {
470143,
},
["Malinformed Citizen - Name Override [DNT]"] = {
470145,
},
["[DNT] Lightning Teleport Visual"] = {
470148,
},
["Latched On"] = {
470154,
},
["[DNT] Teleport to Ground"] = {
470155,
},
["Gruesome Wound"] = {
470159,
},
["Superjuiced"] = {
470167,
},
["Thieves of the Siren"] = {
470169,
},
["Wings of the Siren"] = {
470170,
},
["Bomb Squad"] = {
470172,
473075,
473077,
473078,
},
["[DNT]Flag Tracking Quest - Inert Plunger Activated"] = {
470174,
},
["Tidal Channel"] = {
470178,
},
["Surging Tempest"] = {
470183,
},
["[DNT] Test Black Rook Hold"] = {
470185,
},
["Act 1 - Q04a/b - Quest Accept Conversation [DNT]"] = {
470189,
},
["Bird Purchase Confirmed [DNT]"] = {
470192,
470193,
},
["Bird Purchase Maintain [DNT]"] = {
470195,
},
["Bird Summon [DNT]"] = {
470196,
},
["Shock Tether"] = {
470202,
},
["Hurl Magma"] = {
470210,
},
["Corrosive Heat"] = {
470211,
},
["Magic Missile"] = {
470215,
},
["Harrowing Grasp"] = {
470217,
},
["Whispering Madness"] = {
470221,
},
["Shadowflame Burn"] = {
470225,
},
["Heretical Magma"] = {
470227,
},
["Shadowlava Channel"] = {
470229,
},
["Divine Message"] = {
470231,
},
["Bird Purchase Event [DNT]"] = {
470232,
},
["Blackwater Net"] = {
470236,
},
["Arathi Airship"] = {
470239,
},
["Dark Curse"] = {
470243,
},
["Zoomies!"] = {
470248,
470251,
470252,
470254,
},
["[DNT] Empowering Visual"] = {
470249,
},
["Frantic Punch"] = {
470250,
},
["Pained by Vision"] = {
470255,
},
["[DNT] Cosmetics"] = {
470268,
},
["[DNT] Teleport to Store Location"] = {
470275,
},
["[DNT] Q04a+b Complete Conv"] = {
470278,
},
["[DNT] Interact Condition Test Spell"] = {
470281,
},
["Summon Seahorn"] = {
470282,
470283,
},
["[DNT] Interact Condition Test Interaction Spell"] = {
470285,
},
["Maw Walk"] = {
470291,
470292,
470293,
},
["[DNT] Intimidation"] = {
470299,
},
["Swarm Spin"] = {
470303,
},
["[DNT] Trigger Aura"] = {
470304,
},
["Forced Evulsion"] = {
470308,
470321,
},
["Serving Food"] = {
470309,
470311,
},
["Flea Dip Barrel Controler"] = {
470313,
},
["Flea Dip Barrel Usage Counter"] = {
470315,
},
["Unsolved Amethyst Runelock"] = {
470322,
},
["Back Off"] = {
470323,
470333,
471872,
471892,
471929,
1213798,
1213799,
},
["Frenzied Burrow"] = {
470335,
470336,
470339,
470357,
},
["Cancel Serving Food [DNT]"] = {
470342,
},
["Supercharger"] = {
470347,
},
["Crashing Surge"] = {
470351,
1293210,
},
["Gallywix"] = {
470365,
470444,
471584,
1214768,
1219113,
1219127,
1219128,
1219129,
1219130,
1219131,
1219132,
1219133,
1219134,
1219135,
1219136,
1219137,
1219138,
1219139,
1219140,
1219141,
1219142,
1219143,
1219144,
1219145,
1219146,
1219147,
1219148,
1219149,
1219151,
1219152,
1219282,
1222953,
1223659,
1241430,
},
["Water Sphere"] = {
470372,
1293208,
},
["Trash Piledrive"] = {
470382,
470384,
470385,
470393,
470906,
},
["Alarming Screech"] = {
470397,
},
["Hitting buttons!"] = {
470404,
},
["Freed Citizen"] = {
470407,
},
["Excavating [DNT]"] = {
470408,
470571,
},
["Posing for Painting"] = {
470410,
},
["Cosmetic - Explode, then Burn (Small) [DNT]"] = {
470413,
},
["Kill Credit: Posed for Painting [DNT]"] = {
470417,
},
["Assisted Highlighting Elemental"] = {
470418,
},
["Lightning Bolt Highlight"] = {
470419,
},
["Chain Lightning Highlight"] = {
470420,
},
["Flame Shock Highlight"] = {
470421,
},
["Lava Burst Highlight"] = {
470422,
},
["Earth Shock Highlight"] = {
470423,
},
["Earthquake Highlight"] = {
470424,
},
["Stormkeeper Highlight"] = {
470425,
},
["Storm Elemental Highlight"] = {
470426,
},
["Ascendance Highlight"] = {
470427,
},
["Blood Visual [DNT]"] = {
470428,
},
["Summon Zoatroids"] = {
470429,
470430,
470580,
},
["Delver's Journey EXP"] = {
470431,
1258137,
1309854,
},
["Conversing"] = {
470432,
},
["Eldritch Power"] = {
470433,
},
["Final Mile Delivery"] = {
470434,
},
["[DNT] Reliquary Cosmetic Attachment - No Bubble"] = {
470436,
},
["[DNT] Projection Cosmetic"] = {
470437,
},
["[DNT] Knowledge"] = {
470439,
},
["[DNT] Fennad Chain - Left"] = {
470440,
},
["[DNT] Fennad Chain - Right"] = {
470443,
},
["Compact Trash"] = {
470447,
471175,
471177,
471289,
},
["[DNT] Stay A While Aura"] = {
470448,
},
["<DNT> Launch Player Choice Menu"] = {
470450,
},
["Act 1 - Q04+ - Area - Oztan Isle - Summon Arator [DNT]"] = {
470452,
},
["Act 1 - Q04+ - Oztan Isle - Summoned Arator Guardian Aura [DNT]"] = {
470456,
},
["Hunting with a Fox"] = {
470461,
470463,
470482,
},
["Disassemble Armor"] = {
470464,
470465,
},
["Reassemble Armor"] = {
470467,
},
["[DNT] Wind Effect"] = {
470470,
},
["Holyfire Strike"] = {
470471,
},
["Scorching Penance"] = {
470472,
},
["Web Strike"] = {
470473,
},
["Sticky Tether"] = {
470474,
},
["[DNT] Cancel All Barge Auras"] = {
470476,
},
["Acid Corrosion"] = {
470477,
},
["Kill"] = {
470483,
470501,
},
["[DNT] Trading Post Kill Credit"] = {
470485,
},
["Unrelenting Storms"] = {
470490,
470491,
},
["Dispense Bomblets"] = {
470498,
470499,
470502,
},
["Guardian Aura [DNT]"] = {
470505,
470577,
},
["[DNT] Maw - Arator Guardian Aura"] = {
470507,
},
["[DNT] Area - The Maw - Summon Arator"] = {
470508,
},
["Resplendent Guardian"] = {
470511,
},
["Leave the Storm"] = {
470514,
471413,
},
["Web Grip"] = {
470515,
470561,
470563,
470565,
470567,
470569,
470576,
470583,
470584,
470585,
470586,
470708,
470711,
},
["Triangulate the Signal"] = {
470520,
1219637,
1219638,
},
["Exit Storm"] = {
470521,
1216157,
},
["Defuse Bomb"] = {
470522,
470525,
470526,
470527,
470528,
470529,
},
["Storm Approaches"] = {
470523,
},
["Hunt Cancel [DNT]"] = {
470524,
},
["[DNT] Luke Geoset Change Test"] = {
470531,
},
["Suzie Boltwrench"] = {
470533,
},
["Channel: Earth Beam to Target [DNT]"] = {
470539,
},
["Twinleaf"] = {
470540,
},
["Ping Renzik [DNT]"] = {
470544,
},
["Improved Swiftmend"] = {
470549,
},
["Missile: Earth [DNT]"] = {
470550,
},
["Channel: Holy Beam to Target [DNT]"] = {
470551,
1225373,
1259354,
},
["Missile: Holy [DNT]"] = {
470552,
},
["Channel: Lava Beam to Target [DNT]"] = {
470553,
},
["Missile: Lava [DNT]"] = {
470554,
},
["Channel: Lightning Beam to Target [DNT]"] = {
470555,
},
["Missile: Lightning [DNT]"] = {
470557,
},
["12.0 Z2 - BESTIARY SPAWNS ACTIVE"] = {
470560,
},
["Renewing Surge"] = {
470562,
},
["Command Mine"] = {
470564,
},
["Choking on Smoke [DNT]"] = {
470572,
470573,
},
["Summon Alleria [DNT]"] = {
470578,
},
["Inspected [DNT]"] = {
470589,
},
["Forced Induction"] = {
470668,
},
["Goblin Gearbox"] = {
470673,
},
["[DNT] Detective Vision Test"] = {
470681,
},
["[DNT] Detective Vision Target"] = {
470682,
},
["Mech-a-Zoomies"] = {
470686,
470691,
470693,
470695,
},
["Summon Bound Voidminion"] = {
470689,
},
["Hijacking"] = {
470694,
},
["Void Incursion"] = {
470697,
},
["[DNT] Winner Name Callout"] = {
470699,
470822,
},
["Ping Alleria [DNT]"] = {
470707,
1221567,
1221569,
},
["<DNT> Arrow to Destination - T07"] = {
470709,
},
["<DNT> Cancel Arrow to Destination - T07"] = {
470710,
1233037,
},
["Snuffling Weekly Tracker<DNT>"] = {
470714,
},
["Kill Credit: Fruit Jumped On (ERW)"] = {
470718,
},
["Jump on Fruit - Proc [DNT]"] = {
470721,
470767,
},
["Act 1 - Q04a - Combat Conversation Area Trigger [DNT]"] = {
470722,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Dance and Applaud (Hufton)"] = {
470725,
},
["Gleaming Shatter"] = {
470726,
},
["Jump Smash"] = {
470727,
470756,
},
["Gas Diffuser"] = {
470734,
470740,
},
["Jump on Fruit - Boss Emote [DNT]"] = {
470741,
},
["<DNT> Fear Nearby"] = {
470742,
},
["<DNT> Knockback"] = {
471446,
1272064,
},
["<DNT> Bounce Nearby"] = {
470752,
},
["Ping Targets [DNT]"] = {
470754,
1239515,
1266119,
1295758,
},
["Ablation Beam"] = {
470760,
470761,
},
["Wonderball"] = {
470762,
473034,
},
["Cosmetic - BarPatronStand and Drink Breakable (Draenei Female, Bar Drink)"] = {
470768,
},
["[Do not Use][DNT]Earth Trap"] = {
470809,
470812,
470835,
472498,
},
["<DNT> Arrow to Destination - T08"] = {
470770,
},
["<DNT> Cancel Arrow to Destination - T08"] = {
470771,
1233038,
},
["<DNT> Arrow to Destination - T09/T16"] = {
470774,
},
["<DNT> Cancel Arrow to Destination - T09/T16"] = {
470775,
1233039,
1233044,
},
["Tedious Chatter"] = {
470776,
470801,
},
["Align Crystals"] = {
470777,
470779,
},
["[DNT] Soul Sickness"] = {
470803,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
470805,
},
["<DNT> Cancel Gas Diffuser Aura"] = {
470811,
},
["<DNT> Cancel Arrow to Destination AND Cancel Aura"] = {
470813,
470887,
470924,
470992,
474266,
1233040,
1233042,
},
["[DNT] UIAction Test"] = {
470819,
},
["Pluck Out Singing Citrine"] = {
470821,
},
["Noxious Ooze"] = {
470831,
470839,
},
["Spawn cast [DNT]"] = {
470838,
},
["Slobber Volley"] = {
470845,
470846,
},
["[Do not Use][DNT]Wild Bite"] = {
470851,
},
["Kill Credit: Crystal Aligned (ERW)"] = {
470852,
},
["Phase Lock"] = {
470862,
},
["Remove Hero of the People"] = {
470863,
},
["AI Say To Player (Override Points) to Demon Creator"] = {
470869,
},
["Goblin Work [DNT]"] = {
470870,
},
["Festering Uppercut"] = {
470873,
},
["RP Chat Bubble on Xal'atath [DNT]"] = {
470874,
1217182,
1235748,
},
["Xal'atath Broken Dome Stay Awhile Heard [DNT]"] = {
470875,
},
["Dramatic Entrance"] = {
470878,
1251293,
},
["Reshii Cloak"] = {
470879,
},
["Generic: Root Self for 10 Seconds (Hufton)"] = {
470880,
},
["Engine: The Pozzik Standard"] = {
470881,
},
["Engine: GNZ Airmaster 9000"] = {
470882,
},
["Engine: G77C Ultra"] = {
470883,
},
["Open the Garage"] = {
470884,
},
["Transition Start Spell [DNT]"] = {
470885,
},
["Handling Extra Fireworks"] = {
470888,
},
["[DNT] Forge Device"] = {
470893,
},
["<DNT> Area Trigger Visibility - O2a"] = {
470894,
},
["<DNT> Area Trigger Visibility - O2b"] = {
470896,
},
["<DNT> Area Trigger Visibility - O2c"] = {
470897,
},
["<DNT> Cancel Arrow - O2a"] = {
470898,
},
["<DNT> Cancel Arrow - O2b"] = {
470899,
},
["<DNT> Cancel Arrow - O2c"] = {
470900,
},
["<DNT> Cancel All Auras and Channels - T11 - Party Time"] = {
470901,
1233041,
},
["Phantom Strikes"] = {
470902,
470903,
1239906,
1239907,
},
["[DNT] Placed Crystal Scanner"] = {
470904,
},
["Fireworks Dispensed"] = {
470905,
},
["Notarizing Document"] = {
470911,
},
["Newspaper Bundle"] = {
470920,
},
["<DNT> Cancel Newspaper Delivery Aura"] = {
470921,
},
["Paper Delivered Ping"] = {
470922,
},
["Daily Break - Springhost"] = {
470927,
},
["Wheels: Tread-B-Gon"] = {
470928,
},
["Wheels: 22H Slicks"] = {
470929,
},
["Wheels: GE86 Advance"] = {
470931,
},
["Turbo: Wildfuel Mk. 0"] = {
470932,
},
["Collect Notarized Deed"] = {
470933,
},
["Turbo: Handcrank"] = {
470934,
},
["Turbo: Steamboil"] = {
470935,
},
["Basic Horn"] = {
470938,
},
["The Buzzer"] = {
470939,
1223295,
},
["The Whole Brass Band"] = {
470940,
1223299,
},
["The Ol' Low-and-Slow"] = {
470941,
1223294,
},
["Maniacal Melodies"] = {
470942,
1223296,
},
["[DNT] Costumed"] = {
470951,
},
["Shear Power"] = {
470952,
},
["[DNT] Ice Rink"] = {
470956,
},
["[DNT] Scarab Gong Cooldown"] = {
470958,
},
["Rattling"] = {
470960,
},
["Thumping"] = {
470965,
},
["Dragon Stomp"] = {
470967,
},
["Glyph of Arcane Familiar"] = {
470971,
},
["[DNT] Unbound Dissolve Out 2 sec"] = {
470972,
},
["<DNT> Learn Mount"] = {
470975,
},
["Transit Authority Privateer"] = {
470984,
},
["Vehicle Hit Ping"] = {
470985,
},
["Dumpster Diving"] = {
470986,
470988,
470989,
},
["[DNT] Void Heart Cosmetic"] = {
470987,
471158,
},
["<DNT> Cancel Vehicle Mod Aura"] = {
470991,
},
["Soul-Scribe's Allowance"] = {
470996,
},
["[DNT] High Priest Cosmetic"] = {
470997,
},
["[DNT] High Priest Attach Cosmetic"] = {
470998,
},
["Midnight Alchemy"] = {
471003,
471016,
},
["Midnight Blacksmithing"] = {
471004,
471017,
},
["Midnight Cooking"] = {
471005,
471018,
1257771,
},
["Midnight Enchanting"] = {
471006,
471019,
},
["Midnight Engineering"] = {
471007,
471020,
},
["Midnight Fishing"] = {
471008,
471021,
1257770,
},
["Midnight Inscription"] = {
471010,
471025,
},
["Midnight Jewelcrafting"] = {
471011,
471026,
},
["Midnight Leatherworking"] = {
471012,
471027,
},
["Midnight Mining"] = {
471013,
471028,
},
["Midnight Skinning"] = {
471014,
471029,
},
["Midnight Tailoring"] = {
471015,
471030,
},
["Midnight Herbalism"] = {
471022,
},
["Act 2 - Q01 - K'aresh - Summoned Arator Guardian Aura [DNT]"] = {
471033,
},
["Act 2 - Q01 - Area - K'aresh - Summon Arator [DNT]"] = {
471035,
},
["Notarizing Deed"] = {
471049,
},
["Following the Song"] = {
471053,
471054,
471474,
},
["K'areshi Gateway"] = {
471060,
471061,
471062,
},
["Highlight Blocker [DNT]"] = {
471065,
1229284,
},
["Glyph of Traditional Ascendance"] = {
471067,
},
["[DNT] Dig Override"] = {
471068,
},
["[DNT] Crystal Scanner Missile"] = {
471069,
},
["Alleria's Void Hunter Trap"] = {
471079,
},
["Defunct Warble"] = {
471081,
471082,
},
["Ankle Snapper"] = {
471088,
471467,
471470,
471477,
},
["Equip Fishing Rod"] = {
471090,
},
["<DNT> Arrow to Destination - T14 - O1"] = {
471092,
},
["Pet 1"] = {
471094,
},
["Binoculars [DNT]"] = {
471095,
1228099,
1258397,
},
["Pet 2"] = {
471099,
},
["Pet 3"] = {
471100,
},
["[DNT] Root Cosmetic"] = {
471101,
},
["<DNT> Cancel Arrow to Destination - T14 - 01"] = {
471104,
},
["CANCEL Pet 1"] = {
471105,
},
["CANCEL Pet 2"] = {
471106,
},
["CANCEL Pet 3"] = {
471107,
},
["<DNT> Arrow to Destination - T14 - O2a"] = {
471110,
},
["<DNT> Cancel Arrow to Destination - T14 - 02a"] = {
471111,
},
["<DNT> Arrow to Destination - T14 - O2b"] = {
471112,
},
["<DNT> Cancel Arrow to Destination - T14 - 02b"] = {
471113,
},
["<DNT> Arrow to Destination - T14 - O2c"] = {
471114,
},
["<DNT> Cancel Arrow to Destination - T14 - 02c"] = {
471115,
},
["<DNT> Cancel Arrow to Destination AND Cancel Auras"] = {
471116,
},
["[DNT] Push ActionSet O2a - Food Stall Vendor"] = {
471119,
},
["[DNT] Push ActionSet O2b - Cherry Garcia"] = {
471120,
},
["[DNT] Push ActionSet O2c - Skedgit Cinderbangs"] = {
471122,
},
["Agent of the Siren"] = {
471123,
},
["Character Clean Up Action"] = {
471129,
},
["[DNT] Waterwalk"] = {
471133,
},
["pscar test trinket 2"] = {
471140,
},
["[DND] Greench Pet Summon"] = {
471144,
},
["Erasing"] = {
471157,
},
["Soul-Sick"] = {
471159,
},
["Act 2 - Q03 - Group Stealth 01 - Alleria's Stealth Area Trigger [DNT]"] = {
471171,
},
["(DNT) Lightning Beam"] = {
471172,
},
["Bargus Collapse Cave"] = {
471173,
},
["[DNT] Rune VFX"] = {
471184,
},
["Wailing Horribly"] = {
471187,
},
["Repairing Battery"] = {
471191,
1223933,
},
["Thief of the Siren"] = {
471192,
},
["<DNT> Tutorial"] = {
471196,
},
["<DNT> Maintain Area Trigger"] = {
471201,
},
["Missile: Posion [DNT]"] = {
471202,
},
["Channel: Poison Beam to Target [DNT]"] = {
471203,
1270396,
1286540,
},
["Channel: Necromancy Beam To Target [DNT]"] = {
471204,
1223649,
},
["Missile: Nercromancy [DNT]"] = {
471205,
},
["Missile: Water [DNT]"] = {
471207,
},
["Channel: Water Beam to Target [DNT]"] = {
471208,
},
["[DNT] Ringing Deeps to Undermine"] = {
471209,
1213686,
},
["Junkmaestro's Mega Magnet"] = {
1219661,
},
["[DNT] Reshii Cloak Bark"] = {
471215,
},
["Tiny Tussle"] = {
471218,
471219,
471714,
471716,
471721,
471723,
471724,
471725,
471756,
471757,
1215497,
1215869,
1215933,
1215938,
1215944,
1215945,
1215952,
1218235,
1218242,
1220991,
1220997,
1220999,
1221000,
1221006,
1221826,
},
["On Quest Accept - Xal'atath"] = {
471220,
},
["Gatling Cannon"] = {
471225,
1224669,
},
["[DNT] Capture Device - Impact"] = {
471230,
},
["[DNT] Capture Device - Channel, Self"] = {
471233,
},
["Act 2 - Q03 - Area - Fracture of Laacuna - Summon Arator [DNT]"] = {
471234,
},
["Act 2 - Q03 - Area - Fracture of Laacuna - Summon Alleria [DNT]"] = {
471235,
},
["Act 2 - Q03 - Fracture of Laacuna - Summoned Alleria Guardian Aura [DNT]"] = {
471237,
},
["[DNT] Capture Device - Dissolve"] = {
471238,
},
["Act 2 - Q03 - Fracture of Laacuna - Summoned Arator Guardian Aura [DNT]"] = {
471239,
},
["Harvest Scrap"] = {
471243,
471254,
471255,
471260,
471292,
},
["Light Dash(DNT)"] = {
471244,
},
["[DNT] Flag Tracking Quest - Flame Gasket Closed"] = {
471248,
},
["[DNT] Flag Tracking Quest - Simple 05 - Treasure Looted"] = {
471249,
},
["[DNT]Flag Tracking Quest - Plunger Looted"] = {
471250,
},
["Hawker Cosmetic"] = {
471251,
},
["Golf Fling"] = {
471256,
},
["Heads-Up Shot"] = {
471257,
},
["Void Anti-Air"] = {
471262,
},
["Act 2 - Q03 - Spy on Shadowlord Vesheen - Kill Credit to Player Only [DNT]"] = {
471281,
},
["Act 2 - Q03 - Alleria's Void Portal - Teleport to Quest Completion [DNT]"] = {
471284,
},
["Lightning Frenzy"] = {
471285,
},
["[DNT] Capture Device - Override Aura"] = {
471288,
},
["Hulking Flail"] = {
471293,
1232794,
},
["[DNT] Spellvis for Fireworks Hat"] = {
471297,
},
["Blisterizer Mk. II"] = {
471299,
},
["[DNT] Zuldazar To Undermine"] = {
471300,
},
["Void Metamorphosis"] = {
1217605,
1217607,
1261907,
},
["Windy State [DNT]"] = {
471307,
},
["[DNT] Undermine to Zuldazar"] = {
471310,
1213698,
},
["Grabbing desperately"] = {
471312,
471328,
},
["[DNT] Undermine to Ringing Deeps"] = {
471314,
1213682,
},
["Steeled Mind 1"] = {
471317,
},
["Steeled Mind 2"] = {
471318,
},
["Steeled Mind 3"] = {
471320,
},
["Steeled Mind 4"] = {
471321,
},
["Steeled Mind 5"] = {
471322,
},
["Act 2 - Q03 - Devouring Seeker - Stealth Detection Circle [DNT]"] = {
471326,
},
["[DNT] Assist Crew - Wave Trigger Ping (REM)"] = {
471329,
},
["[DNT] Flag Tracking Quest - Simple 03 - Treasure Looted"] = {
471330,
},
["[DNT] Reverse Ping Player"] = {
471331,
},
["[DNT] Ping Importer"] = {
471332,
},
["PH.Throw Axe"] = {
471334,
},
["Insta-Bush 9000"] = {
471336,
},
["Push Actionset - Suggest Names 01 [DNT]"] = {
471339,
},
["Push Actionset - Suggest Names 02 [DNT]"] = {
471340,
},
["Push Actionset - Suggest Names 03 [DNT]"] = {
471343,
},
["Fishing Journal - Learn - \"Gold\" Fish"] = {
471349,
},
["Obsidian Arrowhead"] = {
471350,
},
["[DNT] Spellvis for Tub Fire"] = {
471353,
},
["Learn Transmog: Swabbie's Shovel"] = {
471354,
},
["Learn Transmog: Swabbie's Oar"] = {
471356,
471357,
},
["Lightning Rage"] = {
471358,
},
["\"Gold\" Fish"] = {
471359,
},
["No Winner BCT [DNT]"] = {
471362,
},
["Undermine"] = {
471365,
},
["[DNT] Flag Tracking Quest - Simple 06 - Treasure Looted"] = {
471367,
},
["Blair's \"Gold\" Fish Exchange"] = {
471368,
},
["Precision Detonation"] = {
474199,
},
["Learn Transmog: Plunderlord's Stormridden Neck-Serverer"] = {
471377,
},
["Learn Transmog: Plunderlord's Stormridden Rapier"] = {
471378,
},
["Learn Transmog: Plunderlord's Stormridden Cutlass"] = {
471379,
},
["Learn Transmog: Plunderlord's Stormridden Sigil"] = {
471380,
},
["Learn Transmog: Plunderlord's Stormridden Hand Cannon"] = {
471381,
},
["Learn Transmog: First Mate's Dashing Cap"] = {
471384,
},
["Learn Transmog: First Mate's Dashing Headgear"] = {
471385,
},
["Learn Transmog: Plunderlord's Stormridden Tricorne"] = {
471386,
},
["Learn Transmog: Plunderlord's Old Eye Patch"] = {
471387,
},
["Learn Transmog: Plunderlord's Old Hat"] = {
471388,
},
["Learn Transmog: Plunderlord's Stormridden Spaulders"] = {
471389,
},
["Learn Transmog: Plunderlord's Stormridden Drapery"] = {
471390,
},
["Learn Transmog: Plunderlord's Stormridden Waistcoat"] = {
471391,
},
["Learn Transmog: Plunderlord's Stormridden Cuffs"] = {
471392,
},
["Learn Transmog: Plunderlord's Stormridden Pilferers"] = {
471393,
},
["Learn Transmog: Plunderlord's Stormridden Cinch"] = {
471395,
},
["Learn Transmog: Plunderlord's Stormridden Trousers"] = {
471396,
},
["Learn Transmog: Plunderlord's Stormridden Muckscrapers"] = {
471397,
},
["Summon Drone"] = {
471398,
1216105,
},
["Unrelenting CAR-nage"] = {
471403,
471506,
471507,
471509,
471510,
},
["Blackwater Pirate"] = {
471404,
472090,
},
["[DNT] Stomp Dust"] = {
471405,
},
["[DNT] Roller Ball"] = {
471406,
},
["[DNT] Strange Storm"] = {
471409,
},
["Storm-Tossed"] = {
471412,
},
["Infused Claw"] = {
471417,
},
["Act 2 - Q03 - Gloom Hunter Transform + Name [DNT]"] = {
471418,
},
["[DNT] Curious Cloud"] = {
471420,
},
["[DNT] Ping Cloud Bunny"] = {
471422,
},
["Dark Coating"] = {
471423,
1216557,
},
["Focused Storm"] = {
471425,
},
["Focused Barrage"] = {
471426,
},
["Improved Streamline"] = {
471427,
},
["Accuracy By Volume"] = {
471428,
},
["[DNT] Spellvis for Suspicious Book"] = {
471430,
},
["Channel: Broker Beam to Target [DNT]"] = {
471431,
1249241,
},
["[NYI] Nitro Boost"] = {
471448,
},
["Enter Riot Phase [DNT]"] = {
471451,
},
["Exit Riot Phase [DNT]"] = {
471452,
},
["<DNT> Test Bar"] = {
471457,
},
["Boltwrench Broiler"] = {
471459,
471460,
471486,
},
["Player Copy [DNT]"] = {
471469,
471471,
471472,
472685,
472687,
472689,
1231068,
1231069,
1231071,
1231177,
1231180,
},
["Using Controller [DNT]"] = {
471475,
},
["Missile: Cosmic Void [DNT]"] = {
471476,
},
["Channel: Cosmic Void Beam to Target [DNT]"] = {
471478,
1231209,
1240150,
1256248,
1259353,
1263864,
1269129,
1269131,
1269132,
1269133,
1269147,
1278122,
1286609,
},
["Sparklesnap"] = {
473464,
},
["Learn Spell: Sparklesnap"] = {
471488,
},
["[DNT]Cosmic spawn missile"] = {
471489,
472796,
472826,
},
["Ursol's Warding"] = {
471492,
},
["Slime Bubble [DNT]"] = {
471496,
},
["Lasting Words"] = {
471504,
},
["[DNT] Ghost Purple"] = {
472438,
},
["Act 2 - Q05a - Ancestral K'areshi Relic repossessed Kill Credit [DNT]"] = {
471515,
},
["<DNT> Energize"] = {
471519,
},
["<DNT> Energize Aura"] = {
471520,
},
["Sign of the Explorer"] = {
471521,
},
["Glyph of Energetic Ascendance"] = {
471527,
},
["Act 2 - Q05a/b - Quest Accept Conversation [DNT]"] = {
471529,
},
["[DNT] Ambush Jump"] = {
471532,
471533,
},
["Cancel Beam [DNT]"] = {
471539,
},
["Mug's Moxie Jug"] = {
474376,
},
["Flickering Lantern"] = {
471549,
},
["Summon: Void Spark [DNT]"] = {
471550,
},
["Enhance Zone [DNT]"] = {
471551,
471558,
},
["Channel: Necromancy Nova (Low) [DNT]"] = {
471552,
},
["Crates [DNT]"] = {
471553,
},
["Phase Diving"] = {
471554,
474435,
1214374,
1220442,
1228066,
1230109,
1232742,
1236571,
1236777,
1237673,
1237674,
1237781,
1237787,
1240870,
1243380,
},
["King of Carnage"] = {
471557,
1220677,
1220733,
},
["Leash Area Trigger [DNT]"] = {
471560,
},
["Void Spark - Destroyed [DNT]"] = {
471569,
},
["[DNT]Player Ping"] = {
471581,
471582,
},
["Mobilize Mechadrones"] = {
471585,
471593,
471595,
472036,
472038,
472103,
472109,
472110,
472349,
472862,
473386,
473839,
},
["Act 2 - Q07 - Alleria Throw Trap 01 - Throw [DNT]"] = {
471586,
},
["Act 2 - Q07 - Alleria Throw Trap 03 - Demon Creator Summon Personal Invis Trap [DNT]"] = {
471589,
},
["Riot!"] = {
471590,
},
["Enter Combat Phase [DNT]"] = {
471591,
},
["Cosmetic - Oily Smoke with Sparks (Chest)"] = {
471599,
},
["Ironforge Express"] = {
471605,
473705,
1293516,
},
["[DNT] Xal'athat's Gaze"] = {
471607,
},
["Teleport to Ironforge"] = {
471608,
},
["[DNT] Bee on Head"] = {
471612,
},
["[DNT] Despawn Clone"] = {
471613,
},
["[DNT] Freeze Tag - Vulpin Cosmetics"] = {
471615,
},
["Arena Boss Death Tracker"] = {
471617,
},
["[DNT] Exhaust Vents Missiles"] = {
471618,
},
["Storm Rush"] = {
471620,
471622,
},
["Dummy Aura - Disable Costume VOs [DNT]"] = {
471624,
},
["Celestial Barrage"] = {
471636,
471644,
471680,
471682,
471752,
471753,
471754,
471844,
471861,
472353,
472391,
472392,
472393,
472394,
472395,
472397,
472398,
472399,
472400,
472401,
472407,
472408,
472409,
472410,
472417,
472424,
1214832,
},
["[DNT] Xal'atath's Gaze"] = {
471637,
471642,
},
["Inferno-Blaster 3000"] = {
471647,
},
["Act 2 - Q07 - Combat Start Area Trigger [DNT]"] = {
471649,
},
["[DNT] Accept Conversation"] = {
471651,
1220505,
1221777,
1223734,
1224010,
1272857,
1284000,
1285062,
},
["Broadcast Orders"] = {
471652,
471659,
1216413,
},
["Climbing Power"] = {
471654,
},
["Launch Lich King"] = {
471655,
471656,
471657,
471658,
1214132,
1285800,
},
["Raised Guard"] = {
471660,
},
["Sustained Volley"] = {
471663,
471670,
471674,
471677,
471678,
},
["Swift as the Night"] = {
471664,
471672,
472224,
472226,
472227,
},
["Depth's Grasp Immunity"] = {
471676,
},
["Ve'nari's Portation Tag"] = {
471679,
1220617,
1224021,
},
["Strength of the Deep"] = {
471681,
},
["On Quest Accept - Flying Segment"] = {
471686,
},
["ThermaCell"] = {
471687,
471688,
},
["Power Plant"] = {
471689,
471690,
},
["ElectroShield-3000"] = {
471692,
},
["Overclock!"] = {
471693,
},
["Learn Spell: Hooktalon"] = {
471697,
},
["Act 2 - Q07 - Summon Shadowlord Vesheen [DNT]"] = {
471700,
},
["Act 2 - Q07 - Summon Arator [DNT]"] = {
471702,
},
["Silenced Rocket Launcher"] = {
471704,
471705,
471709,
},
["[DNT] Force Cast Clone Despawn"] = {
471710,
},
["Coral Regrowth"] = {
471732,
},
["Restorative Algae"] = {
471733,
},
["Jettison Kelp"] = {
471736,
471738,
471739,
},
["[DNT] Test Sound Gold Channel Omni"] = {
471737,
},
["Learn Spell: Plunderlord's Midnight Crocolisk"] = {
471747,
},
["Thermal Battery"] = {
471749,
471856,
471869,
},
["Emperor's Favor"] = {
471761,
},
["Learn Spell: Parley (Pet)"] = {
471799,
},
["Race Times: Breakneck Bolt"] = {
471801,
},
["Race Times: Junkyard Jaunt"] = {
471802,
},
["Race Times: Casino Cruise"] = {
471803,
},
["Race Times: Sandy Scuttle"] = {
471804,
},
["Repair Wiring"] = {
471841,
471845,
},
["Violent Percolation"] = {
471847,
471850,
471854,
471855,
471857,
},
["Siphoning Memories"] = {
471859,
},
["On Quest Accept - Ch2 - start"] = {
471866,
},
["RP Scene 0002 Convo"] = {
471871,
},
["[DNT] Inspect Crystal"] = {
471873,
},
["Emerge VFX"] = {
471874,
},
["Howl of the Pack Leader"] = {
471876,
471877,
471878,
472324,
472325,
1223786,
},
["RP Scene No Casino Convo"] = {
471880,
},
["Wyvern's Cry"] = {
471881,
1222271,
},
["Hiding Away"] = {
471882,
},
["RP Scene Wrong Way Convo"] = {
471883,
471884,
471885,
471886,
471887,
471888,
},
["RP Scene 0003 Convo"] = {
471890,
},
["Wily Rat"] = {
471893,
},
["Acid-Drenched Rat"] = {
471896,
},
["Underroach"] = {
471897,
},
["Alchemical Runoff"] = {
471898,
1221526,
},
["Throw Junk [DNT]"] = {
471905,
},
["Junk with Potential"] = {
471906,
},
["Venture Crab"] = {
471908,
},
["Bombshell Crab"] = {
471909,
},
["Cave Crab"] = {
471910,
},
["Kaja Crab"] = {
471911,
},
["Tropical Frog"] = {
471912,
},
["Just Trash"] = {
471913,
},
["Paleshell Crab"] = {
471917,
},
["Mr. DELVER"] = {
1213429,
},
["Leaking Pipe"] = {
471928,
473212,
},
["Varmint Mark II"] = {
471932,
},
["Lime Roboclucker"] = {
471934,
},
["Ultrahopper EX"] = {
471937,
},
["Spring-Loaded Ribbitron"] = {
471943,
},
["Crocolopulence"] = {
471948,
},
["RP Scene 0004 Convo"] = {
471949,
},
["RP Scene 0005 Convo"] = {
471950,
},
["Traveling Flames"] = {
471953,
471957,
471992,
},
["RP Scene 0006 Convo"] = {
471955,
},
["RP Scene Halfway Convo"] = {
471956,
},
["RP Scene 0007 Convo"] = {
471958,
471989,
},
["Bear Summon"] = {
471990,
471993,
1225858,
},
["RP Scene 0008 Convo"] = {
471991,
},
["RP Scene 0009 Convo"] = {
471994,
},
["Gold Tooth Bite"] = {
471996,
472069,
},
["Light and Shadow"] = {
471997,
472000,
},
["Global - Replace Stand With ReadyUnarmed (Spawn)"] = {
472003,
},
["Global - Replace Stand With Ready2H (Spawn)"] = {
472004,
},
["RP Scene 0010 Convo"] = {
472007,
},
["RP Scene 0011 Convo"] = {
472008,
},
["RP Scene 0012 Convo"] = {
472016,
},
["Energetic Gluttony"] = {
472019,
},
["RP Scene 0013 Convo"] = {
472024,
},
["RP Scene 0014 Convo"] = {
472025,
},
["Void Spark - Complete [DNT]"] = {
472026,
},
["RP Scene 0015 Convo"] = {
472027,
},
["RP Scene 0016 Convo"] = {
472029,
},
["RP Scene 0017 Convo"] = {
472033,
},
["RP Scene 0018 Convo"] = {
472034,
},
["RP Scene 0019 Convo"] = {
472037,
},
["[DNT] Xal'aport on Player"] = {
472040,
},
["[Do not use][DNT]Intrepid Strike"] = {
472055,
},
["Hot Mess"] = {
472056,
},
["Singing Runes"] = {
472065,
},
["Locked In: Shock"] = {
472075,
},
["Locked In: Coin and Bomb"] = {
472076,
},
["Unstable Haste"] = {
472077,
472085,
472086,
},
["Locked In: Flame"] = {
472078,
},
["Locked In: Coin"] = {
472079,
},
["Locked In: Bomb"] = {
472080,
},
["Locked In: Coin and Shock"] = {
472082,
},
["Locked In: Flame and Bomb"] = {
472083,
},
["Locked In: Flame and Coin"] = {
472087,
},
["Locked In: Shock and Bomb"] = {
472088,
},
["Locked In: Shock and Flame"] = {
472089,
},
["Raise Skeletons"] = {
472093,
472105,
472106,
472107,
472108,
472119,
472147,
},
["[PH] Strengthen Cyrce's Circlet - REUSE"] = {
472099,
},
["Goblin Boss"] = {
472100,
472101,
1216936,
},
["Debilitating Blow"] = {
472111,
},
["Not Locked In"] = {
472123,
},
["Turbo-Drain 5000"] = {
472350,
472580,
},
["Singular Sanitation Expertise 3"] = {
472152,
},
["The Big Shot"] = {
472153,
472169,
1322569,
},
["Commanding Roar [PH]"] = {
472155,
},
["Singular Sanitation Expertise 2"] = {
472160,
},
["Expansive Mind 2"] = {
472163,
},
["Expansive Mind 3"] = {
472164,
},
["[DNT] Ping Bargus"] = {
472168,
},
["[DNT] Awaken Construct"] = {
472176,
},
["Breaking Vesheen's Will"] = {
472192,
},
["Stormcast"] = {
472199,
472207,
},
["[DNT] Guide Flame"] = {
472200,
},
["[DNT] Guide Flame - Visual"] = {
472201,
},
["[DNT][DNT] Kill Aura Credit Test - Desolace"] = {
472202,
},
["Deploy Lifterbot"] = {
472204,
472206,
472208,
},
["[DNT] Flag Tracking Quest 01"] = {
472209,
},
["Redeployment Module"] = {
1215463,
},
["Goldmine's Sketchy Water Totem"] = {
472221,
},
["Goldmine's New Earth Totem"] = {
472230,
},
["Blastburn Roarcannon"] = {
472231,
472233,
472237,
474602,
1218505,
1220510,
},
["Empowering Alleria"] = {
472240,
},
["[DNT] - disable flying"] = {
472249,
},
["Empower Alleria"] = {
472250,
},
["Pollutants Quarantined"] = {
472251,
472252,
},
["Goldmine's Repaired Fire Totem"] = {
472260,
},
["Survive Void Storm!"] = {
472262,
},
["Act 2 - Q08 - Void storm survived 04 - Trigger Spell on Missile Impact [DNT]"] = {
472268,
1221323,
},
["Act 2 - Q08 - Void storm survived 06 - Kill Credit with Label to Player Only [DNT]"] = {
472272,
},
["Reinforce Armor"] = {
472273,
},
["Carrying De-Pollutant"] = {
472275,
},
["Throw De-Pollutant"] = {
472276,
},
["[DNT] Raz'ida CDI change"] = {
472278,
},
["Stomp Trigger [DNT]"] = {
472279,
472280,
},
["Carrying Pollutants"] = {
472281,
},
["Pickup Trigger [DNT]"] = {
472282,
472283,
},
["Small Visual [DNT]"] = {
472285,
},
["Large Visual [DNT]"] = {
472286,
},
["Excitement"] = {
472291,
1214164,
},
["Sparkblast Ignition"] = {
472295,
472306,
},
["Flame Icon"] = {
472308,
},
["Coin Icon"] = {
472309,
},
["Bomb Icon"] = {
472310,
},
["[DNT] Clear Zaps"] = {
472313,
},
["Act 2 - Q08 - Area - Shan'dorah - Summon Arator [DNT]"] = {
472314,
},
["Act 2 - Q08 - Arator's Resist Vesheen's Power Area Trigger [DNT]"] = {
472316,
},
["Assist Arator"] = {
472318,
},
["11.0 Delves - Nerubian01 - Stuck Goblin Flailing (Hufton)"] = {
472319,
},
["Veteran of Ironforge"] = {
472321,
472650,
473169,
473233,
473234,
473237,
473241,
473250,
1223582,
},
["[NYI] Lasso Ability"] = {
472322,
},
["Resisting Vesheen's Power"] = {
472328,
472344,
},
["Resentful Strike"] = {
472329,
},
["[DNT] Brother 01 Credit"] = {
472341,
},
["[DNT] Brother 02 Credit"] = {
472342,
},
["[DNT] Brother 03 Credit"] = {
472343,
},
["Shock and Bomb"] = {
472346,
472347,
473030,
473140,
473141,
},
["Pacifist Rig"] = {
473021,
473031,
473033,
473041,
473048,
473055,
1213551,
1215044,
1215045,
1215050,
1215052,
1215054,
1215240,
1215958,
1215959,
1215960,
1215962,
1215963,
1215964,
1215970,
1221255,
1221261,
1221264,
1221285,
1221286,
1232542,
1232684,
},
["Dire Summons"] = {
472352,
},
["Divine Procession"] = {
472361,
},
["Brann's Point of View"] = {
472362,
472422,
472964,
},
["[DNT] Unseeming Shift - +5 Stacks"] = {
472363,
},
["Get Out Of There!"] = {
472365,
},
["Don't Stand In Those Webs"] = {
472366,
},
["Act 2 - Q08 - Arator Halfway to Shadowlord Vesheen 02 - Conversation [DNT]"] = {
472367,
},
["Johnny Awesome"] = {
472369,
},
["Goldmine's Overused Air Totem"] = {
472371,
},
["Oil Splash [DNT]"] = {
472372,
},
["Counter Check [DNT]"] = {
472373,
472377,
1215764,
1215765,
1215777,
1215778,
},
["Completion Event [DNT]"] = {
472375,
1215763,
1215780,
},
["Preload (DNT)"] = {
472376,
472379,
473167,
473174,
473175,
1286940,
},
["Pause Story"] = {
472380,
},
["Missile [DNT]"] = {
472382,
1215935,
1232340,
},
["[DNT] Unbound Dissolve Out 3 sec"] = {
472383,
},
["[DNT] Flickering Lantern - NPC"] = {
472385,
},
["[DNT] Treasure - Complex 01 Complete"] = {
472386,
},
["Holding Clothes [DNT]"] = {
472427,
},
["Piercing Force Implosion"] = {
472428,
1244993,
},
["Holding Cards [DNT]"] = {
472429,
},
["Holding Pool Floaties [DNT]"] = {
472430,
},
["[DNT] Sahra Color"] = {
472436,
},
["[DNT] Ghost Blue"] = {
472437,
},
["Web Hook Test"] = {
472441,
472444,
},
["[DNT] Inner Sanctum Arcane Storm"] = {
472442,
},
["Hey Buddy!"] = {
472445,
},
["Carrying an Unconscious Goblin"] = {
472448,
},
["Cosmetic - Goblin - Sleep (Dead Anim+ZzZ)"] = {
472451,
},
["Bunny Arrow Visual"] = {
472455,
472473,
472494,
473588,
},
["Comfy Hat"] = {
472456,
1283801,
},
["Missile Loader"] = {
472460,
},
["Darkfuse Re-Grabber"] = {
472461,
472462,
},
["Grappling-Grabber 9000"] = {
472464,
},
["[DNT] Rage"] = {
472469,
},
["Vile Fuel"] = {
472474,
472510,
},
["Ursine Fury"] = {
472476,
472478,
},
["DPS Modifiers"] = {
472483,
1266068,
1266075,
},
["Activating Gateway"] = {
472486,
},
["[DNT]Radiant Light Cancel Flying Aura"] = {
472502,
},
["[DNT] Drain Reshii"] = {
472503,
},
["Vantus Rune: Liberation of Undermine"] = {
472517,
472534,
472535,
},
["[DNT] Lifeless"] = {
472520,
},
["Vantus Rune: Chrome King Gallywix"] = {
472521,
472591,
},
["11.1 Delves - Nerubians01 - V05 - Hookshot: Pt 2. Jump Charge (Hufton)"] = {
472522,
},
["Envenomed Fangs"] = {
472539,
},
["Earthshaker Gaol"] = {
472528,
472542,
472545,
472551,
472630,
},
["Act 2 - Q10 - Maw Gateway used 01 - Despawn Personal Invis Clones + AICast [DNT]"] = {
472529,
},
["[DNT] Crackling Activation"] = {
472530,
},
["Deth Lazor'd"] = {
472532,
1216151,
},
["Arrow Rain"] = {
1216449,
1216450,
1216451,
1216454,
1279950,
1279967,
1280012,
1297810,
1297811,
1297812,
},
["Vantus Rune: Vexie and the Geargrinders"] = {
472541,
472604,
},
["Player Launch"] = {
472543,
},
["Fury of the Wyvern"] = {
472550,
472552,
},
["Control Defuser"] = {
472557,
472646,
},
["Clearing Trash"] = {
472565,
472657,
474166,
},
["Smash Yellow Button"] = {
472572,
},
["Smash Red Button"] = {
472573,
},
["Smash Green Button"] = {
472574,
},
["Smash Blue Button"] = {
472575,
},
["Gazlowe Hold Clipboard/notes/paper + write [DNT]"] = {
472579,
},
["Green Visual [DNT]"] = {
472581,
},
["Blue Visual [DNT]"] = {
472582,
},
["Red Visual [DNT]"] = {
472583,
},
["Yellow Visual [DNT]"] = {
472584,
},
["Submerged [DNT]"] = {
472585,
1229742,
},
["Defusing Protocol"] = {
472587,
},
["Vantus Rune: Mug'Zee, Heads of Security"] = {
472592,
472598,
},
["Vantus Rune: One-Armed Bandit"] = {
472593,
472599,
},
["Vantus Rune: Sprocketmonger Lockenstock"] = {
472594,
472600,
},
["Vantus Rune: Stix Bunkjunker"] = {
472595,
472601,
},
["Vantus Rune: Rik Reverb"] = {
472596,
472602,
},
["Vantus Rune: Cauldron of Carnage"] = {
472597,
472603,
},
["[DNT] Wounded Broker Effect"] = {
472605,
},
["Replacement Hat"] = {
472624,
},
["11.1 Delves - Nerubians01 - V05 - Squishy Grub (Hufton)"] = {
472638,
},
["Hogstrider"] = {
472639,
472640,
},
["Deploy Profit M.A.X.-Miner 9000"] = {
472641,
472643,
472644,
472645,
472851,
},
["Test Hotfix bug 10/2/24"] = {
472655,
},
["Shakedown"] = {
1224443,
},
["Gust Strike"] = {
472663,
},
["Bolt Gale"] = {
1282886,
1282893,
1282895,
1283130,
},
["Holding Remote Control [DNT]"] = {
472680,
472698,
1215166,
},
["Strut Your Stuff"] = {
472693,
},
["Helper"] = {
472701,
},
["Rip Reality"] = {
472704,
472854,
472860,
472864,
},
["Backpack"] = {
472705,
},
["Umbral Wave"] = {
472706,
474423,
1214608,
},
["Shell Cover"] = {
472707,
472708,
472710,
},
["Repeatable Event - Dastardly Duos - Score Placard"] = {
472711,
},
["Up the Ante"] = {
472718,
472720,
472721,
},
["Slicked Shoes"] = {
472719,
},
["Horsehair Tether"] = {
472729,
472731,
},
["S4F3-T Inspection"] = {
472748,
},
["Pulling Cracker"] = {
472738,
},
["Lead From the Front"] = {
472743,
},
["Toss Goblin Crate"] = {
472760,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Fast"] = {
472769,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Slow"] = {
472771,
},
["[DNT] Imbedded Crystal"] = {
472774,
},
["Leak Visual [DNT]"] = {
472775,
},
["Spark Visual [DNT]"] = {
472778,
},
["Respects"] = {
472779,
},
["Outline Validation [DNT]"] = {
472780,
},
["Token: Shock"] = {
472783,
},
["Holding Scrolls"] = {
472786,
},
["[DNT] Firebud Pollen Collect"] = {
472788,
},
["Summon Flametouched Mana Ray [DNT]"] = {
472789,
},
["Heaving Yank"] = {
472792,
472793,
472795,
472817,
472818,
472822,
472825,
472827,
472829,
472831,
472836,
472840,
474080,
474286,
474313,
1215845,
1219609,
1253305,
1269927,
1269932,
1270114,
1299667,
},
["COSMETIC - Flametouched Mana Ray [DNT]"] = {
472797,
},
["Grand Brann Slam"] = {
472803,
473634,
473645,
473646,
1213202,
},
["Kill Credit: Tablet"] = {
472804,
},
["Innervating Siphon"] = {
472808,
},
["[DNT] Unraveling Cosmetic"] = {
472810,
},
["Profit M.A.X.-Miner 9000"] = {
472814,
},
["Channel: Carry Sack [DNT]"] = {
472820,
},
["[DNT] Issam Cosmetic"] = {
472823,
},
["Token: Flame"] = {
472828,
},
["Coin"] = {
472830,
},
["Token: Coin"] = {
472832,
},
["Token: Bomb"] = {
472837,
},
["Whiffed Yank"] = {
472841,
},
["Neat Rope Trick"] = {
472848,
473716,
473721,
474076,
},
["Insert Bomb Token"] = {
472868,
},
["Explorer's Survival Journal"] = {
472873,
472874,
},
["Proximity Charge"] = {
472875,
472884,
472887,
472890,
},
["Clean up all spawns"] = {
472876,
},
["Insert Shock Token"] = {
472882,
},
["Undermine Arena Reaction Trigger - Low Health"] = {
472883,
},
["Undermine Arena Reaction Trigger"] = {
472885,
},
["Insert Flame Token"] = {
472886,
},
["Bone Hack"] = {
472888,
474065,
},
["Insert Coin Token"] = {
472889,
},
["Undermine Arena VO Cooldown Aura"] = {
472905,
},
["G.R.A.V. Glove"] = {
472909,
472914,
473039,
473044,
473050,
},
["80 Percent Health"] = {
472911,
},
["Undermine Arena VO Cooldown Aura Player Death"] = {
472913,
},
["[DNT] Ping Ritual Site"] = {
472925,
},
["[DNT] Arcane Meltdown"] = {
472926,
},
["Earth Warden"] = {
472929,
},
["Hunter - Pack Leader - Bear Summon - Dissolve"] = {
472934,
},
["[DNT] Ping Wastelanders for Barks"] = {
472936,
},
["Shock and Flame"] = {
472944,
472948,
473139,
},
["[DNT] Arcane Explosion on Stave"] = {
472946,
},
["Random Arcane Beam Visual"] = {
472950,
1215891,
},
["Nemesis Strongbox"] = {
472952,
1239535,
1270179,
},
["Cast Spell if Condition Met [DNT]"] = {
472963,
},
["Vehicle Bar - Forward"] = {
472968,
},
["Latch"] = {
472970,
473006,
473007,
473008,
},
["Kill Credit Timer 01 [DNT]"] = {
472973,
},
["Kill Credit Timer 02 [DNT]"] = {
472976,
},
["[DNT] Boss Channeling Visual"] = {
472977,
},
["Clear Lorewalking"] = {
472996,
472998,
473000,
473001,
473759,
1256716,
1258360,
1285044,
1285664,
1285926,
},
["Portal to Mmarl"] = {
472997,
},
["Dynamite-Laden Coil"] = {
472999,
473027,
},
["Premium Currency Coil"] = {
473002,
},
["[DNT] Mech Debuff"] = {
473003,
},
["[DNT] Q02a+b Complete Ping"] = {
473004,
},
["Explosive Shrapnel"] = {
473009,
},
["Premium Currency"] = {
473017,
},
["Coin and Shock"] = {
473029,
473142,
473143,
474664,
},
["Dominating Beats"] = {
473035,
473037,
1216646,
},
["Skewering Root"] = {
473047,
},
["Rushing Tide"] = {
473052,
},
["Seeking Refreshments"] = {
473056,
},
["Awaken the Swamp"] = {
473070,
},
["Entertaining!"] = {
473073,
},
["[DNT] Blocker"] = {
473083,
473084,
1249082,
},
["[DNT] Distance Tracker"] = {
473085,
473367,
473368,
1229071,
},
["Leaky Acid"] = {
473086,
},
["Nesting Bombshells"] = {
473087,
},
["Rabid Flamingos"] = {
473088,
},
["Expired Food"] = {
473089,
},
["Cleanup A [DNT]"] = {
473094,
1218676,
1218677,
},
["Cleanup B [DNT]"] = {
473095,
1218678,
1218679,
},
["Cleanup C [DNT]"] = {
473097,
1218680,
1218681,
},
["Cleanup D [DNT]"] = {
473098,
1218682,
1218683,
},
["Cleanup E [DNT]"] = {
473099,
1218684,
1218685,
},
["Cleanup F [DNT]"] = {
473100,
1218686,
1218687,
},
["Cleanup G [DNT]"] = {
473101,
1218688,
1218689,
},
["Validation Aura - Credit [DNT]"] = {
473102,
},
["Mudslide"] = {
473112,
473114,
473116,
1217802,
},
["Swabbie's Shovel"] = {
473118,
},
["Swabbie's Oar"] = {
473120,
},
["Plunderlord's Stormridden Neck-Severer"] = {
473121,
},
["Plunderlord's Stormridden Rapier"] = {
473122,
},
["Plunderlord's Stormridden Cutlass"] = {
473123,
},
["Plunderlord's Stormridden Sigil"] = {
473124,
},
["Plunderlord's Stormridden Hand Cannon"] = {
473125,
},
["Pillaged Parrot"] = {
473128,
},
["[DNT] TP To Player"] = {
473129,
},
["[DNT] Arcane Meltdown - NPC"] = {
473130,
},
["Bomb Pile"] = {
473132,
1214345,
},
["Aura [DNT]"] = {
473136,
},
["Crystal Matrix Alignment"] = {
473145,
},
["Complete Siren Isle Puzzle [DNT]"] = {
473146,
},
["Explored (DNT)"] = {
473151,
},
["Rock-in-a-Bottle"] = {
473162,
},
["Hyper Coil"] = {
473164,
},
["Rapid Extraction"] = {
473168,
473176,
473177,
},
["Greasy Well Fed"] = {
473173,
473181,
473183,
473184,
},
["Knuckle Duster"] = {
473179,
},
["Azerite Eruption"] = {
473196,
1213138,
1227386,
},
["Placing trophy"] = {
473204,
1226254,
1226257,
1226258,
},
["Eerie Presence"] = {
473206,
},
["Rune Shatter"] = {
473207,
},
["Summon Slimes [DNT]"] = {
473208,
},
["Thwacked!"] = {
473209,
},
["Activating - Rune Shatter"] = {
473210,
},
["Boomstick Blitz"] = {
473211,
},
["[DNT] Summon Void Creeper"] = {
473213,
473731,
},
["[DNT] Transform non party members"] = {
473225,
},
["Maximum Output"] = {
473227,
},
["Summon Hotrod, Reset 3"] = {
473231,
},
["[DNT] Summon Distressed Fox"] = {
473236,
},
["Rally Supporters"] = {
473239,
},
["Headline Slam"] = {
473242,
473243,
473246,
},
["RP Scene 0001 Jetpacks"] = {
473247,
},
["[DNT] Spellguard Aura"] = {
473249,
},
["[DNT] Red Caution"] = {
473255,
},
["Summon Bound Creeper"] = {
473272,
},
["Summon Bound Observer"] = {
473274,
},
["Activate Inventions!"] = {
473276,
1215199,
},
["Bronzebeard's Brown Bear"] = {
473280,
473281,
473521,
473703,
1222803,
1222804,
},
["Wave Scrambler 2000"] = {
473282,
},
["Hazardous Wreckage"] = {
473284,
},
["Walk and Talk [DNT]"] = {
473292,
},
["[DNT] Boss Aura"] = {
473296,
},
["Landlubber"] = {
473303,
},
["[DNT] Reverse Cast Petting"] = {
473308,
},
["[DNT] Spellvis for Croc Trophy"] = {
473310,
},
["[DNT] Spellvis for Rat Trophy"] = {
473311,
},
["[DNT] Spellvis for Captain Trophy"] = {
473318,
},
["Bear Dressing"] = {
473326,
},
["Move Position [DNT]"] = {
473329,
},
["\"Applied Mixology\" - Arcane Swirly State Visual [DNT]"] = {
473334,
},
["Hide Feedback Effects (DNT)"] = {
473336,
},
["\"Applied Mixology\" - Azerite Swirly State Visual [DNT]"] = {
473337,
},
["\"Applied Mixology\" - Void Swirly State Visual [DNT]"] = {
473339,
},
["Wyvern Dressing"] = {
473340,
},
["the Treasured"] = {
473341,
},
["Set Bit [DNT]"] = {
473344,
},
["Voidstorm [DNT]"] = {
473345,
1223300,
},
["Periodic Black Blood Missile"] = {
473346,
},
["Blood Release"] = {
473347,
1270258,
},
["Electrocrush"] = {
473838,
},
["Listen in"] = {
473360,
},
["[DNT] Container 1 Filled"] = {
473361,
},
["Portal to Westfall"] = {
474319,
},
["Eagle's Accuracy"] = {
473369,
},
["[DNT] Artifact Ping"] = {
473371,
473372,
473373,
},
["Bullet Hell"] = {
473378,
},
["Target Acquisition"] = {
473379,
},
["[DNT] Artifact Visible"] = {
473381,
},
["No Scope"] = {
473385,
},
["Warding Void"] = {
473389,
},
["[DNT] Void Barrier"] = {
473393,
},
["Cheating!"] = {
473402,
},
["Inspect Crystal"] = {
473418,
},
["Summon Alleria During Attack"] = {
473422,
},
["Alleria during Attack"] = {
473423,
},
["Following the Darkness"] = {
473430,
},
["Validation Aura - Recent [DNT]"] = {
473437,
},
["Teleport - Gate of the Setting Sun"] = {
473442,
473542,
},
["Teleport - Mogu'Shan Palace"] = {
473444,
473559,
},
["Teleport - Scarlet Halls"] = {
473445,
473560,
},
["Teleport - Scarlet Monastery"] = {
473446,
473562,
},
["Teleport - Scholomance"] = {
473447,
473563,
},
["Teleport - Shado-Pan Monastery"] = {
473452,
473564,
},
["Teleport - Siege of Niuzao Temple"] = {
473455,
473565,
},
["Teleport - Stormstout Brewery"] = {
473456,
473566,
},
["Teleport - Temple of the Jade Serpent"] = {
473457,
473567,
},
["Teleport - Mogu'Shan Vaults"] = {
473458,
473569,
},
["Teleport - Heart of Fear"] = {
473460,
473571,
},
["Summon Wyvern - FX"] = {
473461,
},
["Teleport - Terrace of Endless Spring"] = {
473462,
473572,
},
["Teleport - Throne of Thunder"] = {
473463,
473573,
},
["Teleport - Siege of Orgrimmar"] = {
473465,
473575,
},
["11.2 K'aresh - LS06 - Q03 - Flamethrower Backpack (SMART)"] = {
473470,
},
["Cancel Following The Darkness"] = {
473471,
},
["Pungent Putrigill"] = {
473474,
473475,
},
["Active Event [DNT]"] = {
473483,
},
["Wave Start Backup [DNT]"] = {
473484,
},
["Wave Start Backup Credit [DNT]"] = {
473485,
},
["Wave 1 Complete Ping [DNT]"] = {
473486,
},
["Overloading the Siphon"] = {
473489,
},
["From Death, Life"] = {
473491,
1221200,
},
["Spin the Reels"] = {
473492,
},
["Recently Cheated"] = {
473497,
},
["Ride the Skypiercer"] = {
473502,
},
["Wave 2 Complete Ping [DNT]"] = {
473505,
},
["Wave 3 Complete Ping [DNT]"] = {
473509,
},
["Wave 4 Complete Ping [DNT]"] = {
473511,
},
["Kill Credit: Waves Complete [DNT]"] = {
473514,
473517,
473528,
},
["[DNT] Intro - Swap Amps"] = {
473515,
},
["Windrunner Quiver"] = {
473523,
},
["Empty Tank"] = {
473531,
1214332,
},
["Flurry of Punches"] = {
473539,
473541,
},
["Well of Darkness"] = {
473576,
},
["[DNT] Player Appearance Aura - Tier 4"] = {
473545,
},
["Sleepy Liu"] = {
473547,
},
["B.B.B.F.G."] = {
473549,
473594,
473651,
1217652,
1217653,
1217743,
1217748,
1218403,
},
["[DNT] Unreliable Goblin Waveshredder"] = {
473578,
},
["[DNT] Unreliable Goblin Waveshredder Explosion"] = {
473580,
},
["Elevator Down"] = {
473582,
},
["Departing Runes"] = {
473585,
},
["Vault Departure"] = {
473586,
},
["Carry Battery"] = {
473587,
473807,
},
["Carrying Battery"] = {
473592,
1294429,
},
["Holding Sniper Rifle"] = {
473593,
},
["Treasure!"] = {
473597,
},
["Count Aura [DNT]"] = {
473599,
},
["Event Checker [DNT]"] = {
473623,
},
["Abandon To the Veiled Market [DNT]"] = {
473625,
},
["Dark Walker"] = {
473627,
},
["Throw Charged Battery"] = {
473628,
473711,
473712,
},
["Event Choice Debugger [DNT]"] = {
473635,
},
["High Maintenance"] = {
473636,
473638,
},
["Fierce Slash"] = {
473640,
},
["Shattered Phial"] = {
473648,
},
["Scrapbomb"] = {
473650,
473654,
1213681,
1214083,
1217753,
1217755,
1217765,
1217773,
},
["Hype Fever!"] = {
473655,
473797,
1218060,
},
["[DNT] Lorewalking Teleport to Stormwind"] = {
473665,
},
["Prismatic Disc"] = {
473675,
},
["Bear Charge"] = {
473677,
473678,
},
["Bear Stomp"] = {
473680,
473706,
474124,
},
["[DNT] Cosmetic Object"] = {
473682,
},
["Cogstorm"] = {
473684,
473686,
},
["Kinetic Explosive Gel"] = {
473688,
473690,
},
["Spanner Slam"] = {
473691,
},
["[DNT] Power Gain Lockout"] = {
473692,
},
["Electro-Charged Gadgets"] = {
473707,
473708,
473709,
473710,
473720,
474082,
474357,
1215335,
},
["[DNT] Tool Rack Visual"] = {
473723,
473732,
473733,
473734,
473735,
},
["Hazard Counter [DNT]"] = {
473727,
},
["Hazard Counter - Remove [DNT]"] = {
473730,
},
["[DNT] Crash Explosion"] = {
473736,
473737,
},
["Damaged Explosives"] = {
473738,
},
["Using force"] = {
473746,
},
["Swift Kick"] = {
473753,
},
["Launch Training"] = {
473760,
473761,
473762,
},
["pause for chat [DNT]"] = {
473766,
473771,
1217662,
},
["The Getaway - Denouement"] = {
473767,
},
["Kill Credit - Biome D-28"] = {
473768,
},
["Stomp Fire"] = {
473770,
},
["Cleaving Slice"] = {
473772,
},
["Searching Trash Bag"] = {
473773,
},
["[DNT] Abandon Teleport Pt 2 (JBO)"] = {
473774,
1214184,
},
["Turning Console On"] = {
473775,
},
["Rescued the Cat!"] = {
473785,
},
["Fetid Bile"] = {
473788,
},
["Hold Umbrella"] = {
473790,
},
["Hype Hustle"] = {
473791,
},
["Taplist Aura [DNT]"] = {
473792,
},
["Hype Hustle!"] = {
473793,
473796,
},
["Spawn Rare [DNT]"] = {
473798,
},
["SCRAP Ended"] = {
473799,
},
["Cleanup [DNT]"] = {
473800,
556605,
1231274,
1257082,
1264282,
},
["Hazard Starts [DNT]"] = {
473801,
},
["Hazard Ends [DNT]"] = {
473802,
},
["Enemies Spawn [DNT]"] = {
473803,
},
["One Minute Warning [DNT]"] = {
473804,
473805,
},
["Drop Battery"] = {
473808,
473809,
},
["Aura of Zealotry"] = {
473812,
473814,
473818,
473822,
473826,
1214919,
1223890,
1223891,
1223893,
1223894,
},
["Zealot's Smite"] = {
1214911,
},
["Summon Narathe"] = {
473833,
},
["Narathe's Protection"] = {
473834,
1221590,
},
["Portside Winds"] = {
473842,
},
["Starboard Winds"] = {
473843,
},
["Shadowrive"] = {
473845,
473864,
473867,
473868,
473899,
473902,
473915,
473916,
1253800,
},
["Gold Counter [DNT]"] = {
473889,
473890,
473891,
473892,
473893,
},
["Reglobify"] = {
473895,
473903,
473913,
1297306,
1297309,
1297310,
},
["Globsorption Shield"] = {
473904,
1297307,
},
["Fel Pursuit"] = {
473969,
473987,
473988,
1218185,
1223665,
1223668,
1224285,
},
["Bot Shovel [DNT]"] = {
473929,
},
["Bot Activated [DNT]"] = {
473936,
},
["Channel: Cosmic Void Hands [DNT]"] = {
473938,
1251891,
},
["Channel: Cosmic Void Ball (With Pool) [DNT]"] = {
473939,
},
["Channel: Cosmic Void Beam From Target [DNT]"] = {
473940,
},
["Channel: Cosmic Void Ball [DNT]"] = {
473941,
1220606,
},
["Deploy Flame Laser"] = {
473954,
473955,
},
["[DNT] Scene: Play Cinematic"] = {
473956,
},
["[DNT] Lorewalking Teleport to Orgrimmar"] = {
473971,
},
["Kobold Priest Friend"] = {
473974,
},
["Multi-Pack of Kaja'Cola"] = {
473981,
473985,
},
["Orgrimmar Express"] = {
473999,
474000,
1293517,
},
["Drill Quake"] = {
474004,
},
["[DNT]Copy Appearance"] = {
474010,
474063,
},
["[DNT]Move to boss"] = {
474011,
},
["[DNT]Trigger"] = {
474012,
1219613,
1219614,
},
["[ph]Trigger effect"] = {
474014,
},
["Complainer Container 9000"] = {
474020,
474058,
},
["Ultra-Pasteurized Flesh Substitute"] = {
474023,
474027,
1220579,
},
["Sit on Crate"] = {
474024,
474139,
1215460,
1223054,
1244066,
1244080,
1281675,
},
["Arathi Crate"] = {
474025,
},
["Customer Retrival Harpoons"] = {
474029,
474030,
},
["Hillsbrad Express"] = {
474066,
474077,
474078,
},
["Cast Queue: Bronzebeard's Brown Bear"] = {
474067,
},
["Cast Queue: Lightning Link"] = {
474070,
},
["Bot Cleanup [DNT]"] = {
474071,
},
["Teleport to Hillsbrad"] = {
474073,
},
["Heaving Chop"] = {
474075,
},
["Black Blood Collector"] = {
474081,
474083,
474090,
474167,
474172,
474288,
474290,
},
["11.1 Delves - Nerubians01 - V05 - Stuck Goblin Web Shackles (Hufton)"] = {
474088,
},
["Purify Candle"] = {
474091,
474093,
474094,
},
["Septic Swell"] = {
474092,
474125,
},
["Waste Management License"] = {
474096,
},
["Trash Knockback"] = {
474097,
},
["Blood Missile 3"] = {
474101,
},
["Call Galefeather"] = {
474372,
474603,
474644,
474645,
},
["Repeatable Event - Dastardly Duos - Score Placard - bunny"] = {
474128,
},
["[DNT]Cosmic"] = {
474132,
},
["[DNT] Camp Assignment - Complete Spell"] = {
474137,
},
["11.1.7 Lorewalking - Elves - Kill Credit - Teldrassil Quests (NJS)"] = {
474138,
},
["Put Down Hallowfall Crate"] = {
474144,
},
["Throw Hallowfall Crate"] = {
474145,
},
["Noire Royal"] = {
1215125,
},
["Warbreaker FX TEST"] = {
474158,
},
["Waste"] = {
474165,
},
["Drop Black Blood"] = {
474200,
474205,
},
["Toxic Additives"] = {
474203,
474209,
474211,
474212,
},
["Create Transcribed Kul Tiran Journal"] = {
474207,
},
["Barely Holding Together"] = {
474215,
474216,
},
["[DNT]Generic Power Bar Color - Purple/Shadow"] = {
474225,
},
["Illicit Infusion"] = {
1216919,
1230557,
1230560,
},
["Empty Stomach"] = {
474251,
},
["[UNUSED] Innovation Volunteer"] = {
474255,
474258,
474259,
474261,
},
["Kirin Tor Campaign Countdown Widget (DNT)"] = {
474256,
},
["Overload Turrets"] = {
474264,
},
["<DNT> Arrow to Destination 2"] = {
474265,
},
["<DNT> Cancel ALL Arrow to Destination AND Cancel Aura"] = {
474267,
474442,
474455,
474510,
1222858,
1233049,
1233050,
1233051,
},
["Pile of Barrels of Tar VFX [DNT]"] = {
474269,
},
["Drillstrike"] = {
474271,
},
["Kill Credit: Door Rune"] = {
474281,
},
["Unstable Formula"] = {
474283,
},
["Call Peon"] = {
474284,
},
["Moxie Frenzy"] = {
474285,
},
["Flywheel"] = {
474289,
474291,
474301,
474302,
},
["Put Down Barrel of Tar"] = {
474299,
},
["Cast Portal [DNT]"] = {
474303,
},
["Instant Kill"] = {
474307,
},
["Abyssal Grasp"] = {
474317,
474321,
474329,
1283940,
1283945,
1303400,
1303593,
1303595,
},
["[DNT] Reset Camp Assignment Quest Spell"] = {
474323,
},
["ReverseCast: Challenge Matriarch [DNT]"] = {
474327,
474328,
},
["Shreddation"] = {
474336,
474337,
1219721,
},
["Rage Generation"] = {
474340,
},
["Refueling Protocol"] = {
474345,
},
["Kill Credit - Amirdrassil Quests (NJS)"] = {
474348,
},
["Shreddation Sawblade"] = {
474350,
474351,
},
["Lightning Link"] = {
474355,
1215128,
},
["Deploy Drones"] = {
474360,
474361,
474362,
},
["[DNT]Cosmetic Void Channel"] = {
474363,
},
["Fel Crazed"] = {
474365,
},
["Lost Mind Follow Advert"] = {
474368,
},
["Push & Shove"] = {
474389,
},
["[DNT] Hold Device"] = {
474392,
},
["[DNT] Fishing Pole"] = {
474394,
},
["Gear Grinder"] = {
474406,
},
["Optional Credit [DNT]"] = {
474411,
},
["Spread Ashes"] = {
474413,
},
["Energy Absorber"] = {
474415,
},
["Repeatable Event - Dastardly Duos - Prop - Palm Tree 01"] = {
474427,
},
["Force Stand [DNT]"] = {
474428,
},
["Spreading Ashes"] = {
474433,
474443,
},
["Repeatable Event - Dastardly Duos - Prop - destroyed"] = {
474434,
},
["Conversation Start if Condition Met [DNT]"] = {
474439,
1214249,
1214266,
1224127,
},
["Feather Feet"] = {
474441,
},
["Nemesis Invader Repelled"] = {
474446,
1255265,
},
["Rumbling Impact"] = {
474448,
},
["[DNT] Cast Around a Player"] = {
474450,
474452,
},
["Mega Blast"] = {
474451,
},
["Fingers of Gul'dan"] = {
474462,
1218203,
},
["So Fancy!"] = {
474460,
474468,
},
["Abyssal Grasp Immunity"] = {
474469,
},
["Gallagio Goon"] = {
474471,
},
["Well-Crafted Lockbox"] = {
474472,
474474,
},
["Start Energy"] = {
474477,
1253889,
1253919,
},
["Refuel Energize"] = {
474479,
},
["Unstable Mech"] = {
474480,
},
["Energizer"] = {
474488,
},
["Freshly Toweled"] = {
474491,
474493,
},
["Kill Credit - Thalyssra Quests (NJS)"] = {
474505,
},
["Crowd Clearer"] = {
474514,
},
["Heartstop Poison"] = {
1223560,
1223607,
},
["Diving Suit"] = {
474520,
474533,
},
["Wraithgrasp Hand"] = {
474522,
474523,
474531,
},
["Grievous Wounds"] = {
474526,
1223676,
1253954,
1278133,
1303804,
},
["Kill Credit - Stellagosa (NJS)"] = {
474529,
},
["Circle of the Wild"] = {
474530,
},
["Super Fly"] = {
474535,
1218205,
},
["Repeatable Event - Dastardly Duos - Prop - Get Hit"] = {
474538,
},
["Circle of the Heavens"] = {
474541,
},
["Murder in a Row"] = {
474545,
474635,
474714,
474737,
474740,
474763,
734276,
1218347,
1218348,
1222598,
1227012,
1323829,
},
["[DNT] Summon Boss"] = {
474547,
474549,
1294513,
1295549,
},
["Shaken Earth"] = {
474551,
},
["Repeatable Event - Dastardly Duos - Prop - Planter 01"] = {
474555,
},
["[DNT] Black Blood Crates Back Attached"] = {
474556,
},
["Silver Gearglider"] = {
474560,
},
["Pilfered Gearglider"] = {
474566,
},
["[DNT] Noise Pollution"] = {
474569,
1213706,
},
["Greater Implosion"] = {
474575,
474647,
},
["Repeatable Event - Dastardly Duos - Prop - Palm Light"] = {
474597,
},
["Send Event, 1A and 1B Accepted"] = {
474598,
},
["Kill Credit - Runas Quests (NJS)"] = {
474604,
},
["Pneumatic Boots"] = {
474630,
},
["Blood Elves Teleport: Accept [DNT]"] = {
474632,
},
["Kill Credit - Lor'themar (NJS)"] = {
474636,
},
["[DNT] Blood of K'aresh Crust"] = {
474642,
},
["[DNT] Trigger Delay"] = {
474661,
474720,
},
["[DNT] Send Event + Blocker"] = {
474663,
},
["Kill Credit - Dentaria (NJS)"] = {
474689,
},
["Kill Credit - Auspicious Gathering"] = {
474692,
},
["[DNT] Test Sound Goblin Energy Channel Omni"] = {
474697,
},
["Poison Snail"] = {
474700,
474702,
1217352,
},
["The Best Offense"] = {
474710,
},
["[DNT] Repeatable Quest Active Aura"] = {
474718,
},
["[DNT] Talking Head: Repeatable"] = {
474719,
474732,
474733,
474734,
474735,
},
["Void Cleansed"] = {
474725,
},
["Someone's Influence"] = {
474726,
},
["Demon Aura"] = {
474741,
},
["Inhyldir's Rush"] = {
474745,
},
["Solitary Companion"] = {
474746,
},
["0.x.x - Quest - Template - Placeholder Scrolling Text RTC (Copy Me) [DNT]"] = {
474752,
},
["Electro-Charged Shield"] = {
474755,
},
["Renzik and Gazlow Scene"] = {
474761,
},
["Delve Bountiful Debug (DNT)"] = {
474764,
},
["Same-Day Delivery"] = {
474765,
474766,
556607,
},
["Summon Vehicle [DNT]"] = {
474770,
},
["Succubus Focus"] = {
734275,
1213827,
},
["Shining Revelation"] = {
936051,
1049296,
},
["Fel-Infused Freight"] = {
1201553,
1219631,
},
["Frighten Cliffreach Cub"] = {
1213135,
},
["Scared Wyvern Cub Aura"] = {
1213137,
},
["Electrified Floor"] = {
1213153,
},
["Score [DNT]"] = {
1213158,
1213186,
},
["Gold Return"] = {
1213162,
},
["Harpoon Impale"] = {
1213168,
},
["Harpoon Recharge"] = {
1213179,
},
["Repressurize Harpoon"] = {
1213181,
},
["Golden Aura"] = {
1213193,
},
["[DNT] Unstable Prototype Countdown"] = {
1213194,
},
["Golden Hubris"] = {
1213195,
1213197,
1213198,
1227600,
},
["Sniper Rifle Visual [DNT]"] = {
1213199,
},
["Take Fragment"] = {
1213203,
1213216,
1213217,
1213219,
},
["Spinning Blade (DNT)"] = {
1213206,
},
["Enchanted Gold"] = {
1213239,
},
["[DNT] Ping Nearby"] = {
1213249,
},
["Drill Piercer"] = {
1213270,
},
["Unstable Excavation"] = {
1213285,
},
["Harppon Cannon"] = {
1213286,
1213348,
},
["Pressurizing Tank"] = {
1213292,
},
["Override Test [DNT]"] = {
1213302,
},
["Dr. Scrapheal"] = {
1213423,
1213424,
1214057,
1214140,
1214908,
},
["Flashbang"] = {
1213327,
},
["Classic Delving Phrase"] = {
1213330,
},
["Attached"] = {
1213337,
1215597,
},
["Glass"] = {
1213338,
1217728,
1217729,
},
["Manual Shutdown"] = {
1213345,
},
["Mr. DELVER Pilot"] = {
1213350,
1220967,
1220969,
},
["Scream Saw"] = {
1213354,
},
["Kill Credit - Void Elf Quests (NJS)"] = {
1213359,
},
["Alpha Build"] = {
1213363,
},
["Faction Override - Alliance (DNT)"] = {
1213368,
1216062,
1216164,
},
["[DNT] Forge Gather"] = {
1213373,
},
["RP Chat Bubble on Gazlowe"] = {
1213378,
},
["Electro-Magnetic Pulse"] = {
1213380,
},
["[DNT] Book"] = {
1213382,
1214291,
},
["Destroyed (DNT)"] = {
1213389,
},
["Generating Electricity (DNT)"] = {
1213394,
},
["Ping Cranky Nan - Pick Up Crates [DNT]"] = {
1213399,
},
["Ping Pitz - Pick Up Crates [DNT]"] = {
1213404,
},
["Felfire Orb"] = {
1220578,
1220580,
1263156,
},
["Ping Hostage"] = {
1213416,
},
["Strong Eyes"] = {
1213430,
},
["Funhouse Lens"] = {
1213433,
1213434,
},
["Hold Clipboard and Quill"] = {
1213435,
1217298,
1224427,
},
["WoW Remix: Legion"] = {
1213439,
},
["Me Go Mad"] = {
1213497,
1217971,
},
["Attach"] = {
1213508,
1215345,
1215599,
},
["Glyph of the Twilight Pistol Shot"] = {
1213567,
},
["Glyph of the Gilded Pistol Shot"] = {
1213568,
},
["Glyph of the Admiral's Pistol Shot"] = {
1213569,
},
["Glyph of the Ashvane Pistol Shot"] = {
1213556,
},
["Song of Faith"] = {
1213528,
},
["Teleport to Undermine"] = {
1213535,
},
["[DNT] Can Travel Across Districts"] = {
1213542,
},
["Energizing Rift"] = {
1213543,
},
["Evergreen Glyph Template"] = {
1213549,
},
["Automatic Footbomb Dispenser"] = {
1213554,
1214572,
1214573,
1214581,
1214600,
1214624,
1214667,
1216123,
1216129,
1216130,
1216169,
1216176,
1216177,
1225791,
1234217,
1248362,
1248372,
},
["Mechasaur EZ-Build Kit"] = {
1213555,
1215339,
1215365,
1215366,
1215367,
1215368,
1215369,
1215370,
},
["Sacred Observation"] = {
1213557,
},
["Glyph of the Bloodsail Pistol Shot"] = {
1213570,
},
["Vehicle Ride - Create Conversation [DNT]"] = {
1213590,
1217478,
},
["Perfectly-Honed Instincts"] = {
1213597,
},
["Electro-Discharge"] = {
1213614,
},
["Stealth Burst"] = {
1213615,
1213703,
1284123,
},
["Delver's Cosmetic Surprise Bag"] = {
1298426,
},
["Devourer Demon Hunter"] = {
1213636,
1256964,
1256968,
},
["Big Smashy"] = {
1213641,
},
["Electric Fields"] = {
1213652,
},
["Unsatisfied Customer"] = {
1213658,
},
["Poltergeist Chase"] = {
1213672,
1213677,
1213849,
1213855,
1213872,
},
["[DNT] Stealth Walk Anim Replacement"] = {
1213685,
},
["[DNT] Zuldazar to Undermine"] = {
1213687,
},
["[DNT] Zeppelin Targeting Trigger"] = {
1213693,
},
["Earthcrusher"] = {
1213694,
1213695,
1215850,
1215852,
},
["Unanswered Call"] = {
1213700,
1213838,
1289686,
1289687,
1289704,
},
["Zeppelin Barrage"] = {
1213704,
1213772,
},
["Tear It Down"] = {
1213707,
},
["Sacredite's Compass"] = {
1213753,
},
["Core Recycling Unit"] = {
1213758,
},
["Emergency Heal Bot"] = {
1213764,
},
["AI Brains - Talk, Question, Yes, No - Pt 02  [DNT]"] = {
1213765,
1282473,
},
["AI Brains - Talk, Question, Yes, No - Pt 01 - Breakable [DNT]"] = {
1213766,
1284816,
},
["Archivists Observation"] = {
1213767,
},
["KC: Bilgewater Boss Spawn [DNT]"] = {
1213769,
},
["KC: Steamwheedle Boss Spawn [DNT]"] = {
1213770,
},
["Bark Trigger [DNT]"] = {
1213777,
},
["Cancel Quest (DNT)"] = {
1213782,
},
["Tower"] = {
1213783,
},
["Throw Goods [DNT]"] = {
1213784,
},
["Tear it Down"] = {
1213785,
1289689,
},
["[DNT] Unstable Prototype Ground State"] = {
1213786,
},
["Conversation Post Teleport [DNT]"] = {
1213788,
1215650,
1215653,
1215656,
1215662,
1215665,
1215668,
},
["Dyed Green"] = {
1213794,
1214330,
},
["Dyed Purple"] = {
1213796,
1214333,
},
["Nailed"] = {
1213803,
},
["Nailgun"] = {
1213805,
},
["AI Brains - WALean01 Breakable (DNT)"] = {
1213811,
},
["Siphon - COSMETIC [DNT]"] = {
1213812,
},
["[DNT] Broker Read Scroll"] = {
1213819,
1213979,
},
["Dye Hard"] = {
1213823,
1213824,
1213825,
},
["Kill Credit - Magic Message (NJS)"] = {
1213835,
},
["Repeatable Event - Dastardly Duos - Trash - Highlight"] = {
1213836,
},
["Energy Lock"] = {
1213837,
1213847,
1213856,
1252116,
1252137,
},
["Energy Ball"] = {
1213841,
1270479,
1270481,
1270483,
},
["FF - Devourer Attack - 3 - Boss Spawn - COSMETIC"] = {
1213846,
},
["Mail Overflow"] = {
1213857,
},
["11.2 K'aresh - Tazavesh - Treasure - Complex 03 - Area Trigger Visual [DNT]"] = {
1213876,
},
["[DNT]Flamethower Stalker Fixate"] = {
1213877,
1213878,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213882,
},
["Distribute Mail"] = {
1213883,
1213911,
1213920,
1213942,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213887,
},
["[DNT] Hold Luggage"] = {
1213899,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213905,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213913,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213919,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213921,
},
["Wretched Spew"] = {
1213928,
1213959,
1213961,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213940,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213943,
},
["Disperse Crowd"] = {
1213950,
},
["Ride Unreliable Goblin Waveshredder"] = {
1213954,
},
["Molten Cannon"] = {
1213969,
1214043,
},
["Black Blood Cannon"] = {
1214025,
},
["Archival Protocol"] = {
1213973,
},
["[DNT] The Cartels of Undermine Renown Unlock"] = {
1213980,
},
["Darkfuse Explosives"] = {
1213981,
},
["[DNT] Market Inspector Cosmetic"] = {
1213983,
},
["[DNT] Inspector Read Scroll"] = {
1213984,
},
["[DNT] Gazlowe Tinkering"] = {
1213985,
},
["[DNT] Panic Portal"] = {
1213989,
},
["Voltaic Image"] = {
1213991,
1213992,
1213993,
1213994,
1214009,
1218613,
},
["[DNT] Shady Deal Interrupt"] = {
1213995,
},
["Electro-Shield"] = {
1214000,
},
["Goblin Eat Hot Dog, Sit Chair [DNT]"] = {
1214014,
},
["11.2 - FF - Devourer Attack - COSMETIC - Shadow Impact"] = {
1214018,
},
["Loose Hook"] = {
1214023,
},
["Destroy Assault Targets"] = {
1214030,
1214031,
},
["Ethereal Shackles"] = {
1214034,
},
["Power Connected"] = {
1214044,
},
["Generic - Despawn if Aura Expired [DNT]"] = {
1214047,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214054,
},
["Brewston's Deputies"] = {
1214056,
},
["Goblin Hold KajaCola and Talk [DNT]"] = {
1214062,
},
["[DNT] Take Meat"] = {
1214064,
},
["[DNT] Ping Gazlowe"] = {
1214065,
},
["Call Flock"] = {
1214078,
1214084,
},
["Territorial Shriek"] = {
1214099,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214103,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214104,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214105,
},
["Undermine - Kajamite - Caster"] = {
1214106,
},
["Undermine - Kajamite - Melee"] = {
1214107,
},
["Undermine - Kajamite - Ranged"] = {
1214108,
},
["Undermine - Cartels - Ranged"] = {
1214109,
},
["Undermine - Cartels - Caster"] = {
1214111,
},
["Undermine - Cartels - Melee"] = {
1214112,
},
["[DNT] Ping Nearby Cops"] = {
1214113,
},
["[DNT] Rat!"] = {
1214114,
1214121,
1218545,
1218547,
1218548,
},
["Summon Undermine - Kajamite - Personal Boss"] = {
1214116,
},
["Summon Undermine - Cartels - Personal Boss"] = {
1214119,
},
["[DNT] Maintain Summon Rat!"] = {
1214127,
},
["Rat-tastic Tunes"] = {
1214129,
1214134,
},
["Make It Rain!"] = {
1214135,
},
["Treasure - Complex 03 - P.O.S.T. Master 2.0 Teleport Back Impact [DNT]"] = {
1214141,
},
["Yuletide Dreams"] = {
1214142,
},
["Time Bomb Launcher"] = {
1214149,
1217885,
},
["Weapons [DNT]"] = {
1214167,
},
["[DNT] Give Snapdragon Treat"] = {
1214175,
},
["Torch Light"] = {
1214180,
},
["Abandon Teleport[DNT]"] = {
1214186,
},
["OLD OLD"] = {
1214189,
},
["Eruption Stomp"] = {
1221383,
},
["Test Removal (DNT)"] = {
1214191,
},
["Load Web"] = {
1214192,
},
["Mailroom Flavor - Mail Chute 01 - Activate Object [DNT]"] = {
1214193,
},
["Summon Object (DNT)"] = {
1214194,
},
["Mailroom Flavor - Mail Chute 02 - Activate Object [DNT]"] = {
1214195,
},
["Mailroom Flavor - Mail Chute 03 - Activate Object [DNT]"] = {
1214196,
},
["Mailroom Flavor - Mail Chute 04 - Activate Object [DNT]"] = {
1214197,
},
["Seal Relic"] = {
1214203,
1216190,
},
["Dark Fumes"] = {
1214209,
},
["11.1 Delves - Nerubians04 - V05 - Pickup Object + Load Ballista: Summon Object (Hufton)"] = {
1214211,
},
["[DNT]Bronze Dragon Sleep Aura"] = {
1214212,
},
["Captured!"] = {
1214221,
1224385,
},
["Remote Teleporter"] = {
1214227,
},
["Remote Button (DNT)"] = {
1214230,
1225846,
},
["Ping Supporter Proximity [DNT]"] = {
1214232,
},
["Root Aura Bunny Aura [DNT]"] = {
1214235,
},
["Harden Shell"] = {
1214238,
},
["[DNT] Crab Spawn"] = {
1214243,
},
["[DNT] Covered in Kaja'mite"] = {
1214247,
},
["Kaja'Might"] = {
1214250,
1214252,
},
["Taking Orders"] = {
1214253,
},
["Ping Ottuk (DNT)"] = {
1214255,
},
["Elated!"] = {
1214260,
},
["Slime Geyser"] = {
1214264,
},
["Black Bloodsplatter"] = {
1214265,
},
["Land Effect Chooser"] = {
1214277,
},
["Black Blood Beam Cosmetic"] = {
1214282,
},
["Forgemaster's Focus"] = {
1214288,
},
["Void Collector"] = {
1214311,
1214312,
},
["Void Spore Collector"] = {
1214316,
},
["Grounding Bolt"] = {
1214319,
},
["Removing Shadowguard Device"] = {
1214321,
},
["Miniature Shards of Amorphous Relic"] = {
1214334,
},
["[DNT] Destroy Items"] = {
1214335,
1214461,
1221459,
1221460,
1224575,
1246565,
},
["Shard of Porcelain Arrowhead Idol"] = {
1214336,
},
["Plant Bombs"] = {
1214337,
},
["Bomb Pile Explosion"] = {
1214338,
},
["Shards of the Not-So-Unbreakable Iron Idol"] = {
1214339,
},
["Curio Shards"] = {
1214342,
},
["Revolution!"] = {
1214346,
},
["Treasure (DNT)"] = {
1214348,
1214356,
1248331,
},
["Massive Shards of Amorphous Relic"] = {
1214350,
},
["Hobgoblin Crate Hold (Top Only) [DNT]"] = {
1214353,
},
["Ephemera Shift"] = {
1214358,
1214367,
},
["Loading Ballista"] = {
1214359,
},
["Goblin  Chest (DNT)"] = {
1214360,
},
["Black Bloodwave"] = {
1214363,
1214412,
},
["Ping AWAY [DNT]"] = {
1214368,
},
["[DNT] Cancel Maintain Danagh Summon"] = {
1214375,
},
["Holding Chon's Brew"] = {
1214396,
1214516,
1214517,
},
["Holding Chen's Brew"] = {
1214420,
1214514,
1214515,
},
["Repeatable Event - Dastardly Duos - First Run - Quest Credit"] = {
1214431,
},
["Setting dial"] = {
1214433,
},
["Demonfire Infusion"] = {
1214442,
},
["[DNT] Give Meat"] = {
1214449,
},
["Setting Dial"] = {
1214452,
},
["Arthas Transform [DNT]"] = {
1216626,
1218333,
},
["Bloodtwist"] = {
1214458,
},
["Trickshot"] = {
1214464,
},
["Ping RETURN [DNT]"] = {
1214465,
},
["Void Leash"] = {
1214469,
1247512,
1282779,
1282783,
},
["Training Strike"] = {
1214474,
},
["Prince's Pride"] = {
1214476,
},
["Expert Backhand"] = {
1214478,
},
["Sinister Coatings"] = {
1214483,
},
["Awaiting Service"] = {
1214487,
},
["Scathing Review"] = {
1214492,
1257877,
1257981,
},
["Not on Fire"] = {
1214498,
},
["Goblin Sign hold and Sit [DNT]"] = {
1214499,
},
["Portal Effect: Voidstorm"] = {
1214506,
},
["Workplace Accident"] = {
1214508,
1217992,
1227480,
},
["Void Portal [DNT]"] = {
1214511,
1245870,
},
["Hold Pouch [DNT]"] = {
1214518,
},
["[DNT] Testing Dummy Anim Kit"] = {
1214524,
1233083,
1233087,
},
["Turn to Phase Energy"] = {
1214525,
1214526,
},
["Phase Observant"] = {
1214528,
},
["Act 1 - Q03 - Play Scene - RTC - \"Vereesa's Radiant Song Vision\" [DNT]"] = {
1214534,
},
["Missile: Shadow Void [DNT]"] = {
1214543,
},
["Reels"] = {
1214544,
},
["Hot Dog On a LONG Stick"] = {
1214552,
},
["Stun Reels"] = {
1214553,
},
["Explosive Fixation"] = {
1214558,
1214562,
},
["Skull Reels"] = {
1214560,
},
["[DNT] Skitterling Roll"] = {
1214563,
1214569,
},
["Channel: Shadow Void Beam to Target [DNT]"] = {
1214564,
},
["Channel: Shadow Void Beam From Target [DNT]"] = {
1214565,
},
["Channel: Shadow Void Ball [DNT]"] = {
1214566,
},
["Channel: Cosmic Shadow Ball (With Pool) [DNT]"] = {
1214567,
},
["Channel: Shadow Void Hands [DNT]"] = {
1214568,
},
["[DNT] ReadyRifle anim replacement"] = {
1214571,
1215024,
},
["Kaja'Cola Energy Crash"] = {
1214577,
1248411,
},
["Kaja'Cola Sugar Rush"] = {
1214578,
1248412,
},
["Kaja'Cola Flavor Surge"] = {
1214579,
1248413,
},
["Kaja'Cola Sweetness Spike"] = {
1214580,
1248414,
},
["Void Mote"] = {
1214582,
1214610,
1214619,
},
["Introducing the Goblin Guard Deluxe!"] = {
1214585,
},
["Kaja'Cola Fan Badge"] = {
1214596,
},
["Void Mote A"] = {
1214597,
},
["Goblin Snorkel"] = {
1214605,
},
["Summon Fel Worm"] = {
1214606,
1214613,
},
["Bigger Badder Bomb Blast"] = {
1214616,
1216445,
},
["Cancel Aura: Carrying an Unconscious Goblin"] = {
1214615,
},
["(DNT) Override - Put Down the Goblin"] = {
1214617,
},
["Whooping Rally"] = {
1214620,
1214625,
},
["Putting Down"] = {
1214626,
},
["Void Mote Socket"] = {
1214627,
},
["Bounce Pad"] = {
1214633,
1214635,
1214639,
1214648,
},
["Gold Slide"] = {
1214643,
},
["Fel Light"] = {
1214646,
},
["Aggravating Growl"] = {
1214656,
},
["Gold!"] = {
1214660,
},
["Premium Shield Tech"] = {
1214670,
1214672,
},
["Shake and Spray"] = {
1214677,
},
["[DNT] Evolved Spawn Spell"] = {
1214678,
},
["Pickaxe Smack"] = {
1214679,
},
["[DNT] Snapdragon Progress Update"] = {
1214684,
},
["[DNT] Teleporter: Set Data Element"] = {
1214709,
},
["[DNT] Devour"] = {
1214721,
1217636,
},
["Ping Supporter Gossip [DNT]"] = {
1214723,
},
["Spray Medicine"] = {
1214729,
},
["Demoralizing Taunt"] = {
1214738,
1214739,
},
["Faulty Archivist's Orb"] = {
1214753,
},
["Work on Molten Ore (Dwarf/Earthen Male) [DNT]"] = {
1214769,
},
["[DNT] Prologue Skip Prompt"] = {
1214773,
1301622,
1301624,
1301628,
1311820,
},
["Goblin Hold Candle and Talk [DNT]"] = {
1214775,
},
["Maximum Distortion"] = {
1214780,
1214801,
},
["Goblin Hold Potion and Talk [DNT]"] = {
1214782,
},
["Goblin Hold Dynamite and Talk [DNT]"] = {
1214786,
},
["Mechano-Core Amplifier"] = {
1214806,
1214807,
1214808,
1214810,
},
["Summon Arthas Bunny [DNT]"] = {
1214791,
},
["Summon Arthas Speaker [DNT]"] = {
1214792,
},
["Repeatable Event - Dastardly Duos - Mob - Damage Tracker"] = {
1214793,
},
["Rowdy Crowd (DNT)"] = {
1214795,
1220486,
},
["Cancel Aura: Spray Medicine"] = {
1214797,
},
["Energy form"] = {
1214803,
},
["[DNT] Summoning Dead Meat AI Advert"] = {
1214815,
},
["Lich King Transform [DNT]"] = {
1214816,
1215338,
1218632,
1218639,
1241426,
},
["Enter Anti-Anti-Freeze Shredder"] = {
1214820,
1214821,
},
["I Did That!"] = {
1214823,
},
["No, I Did That!"] = {
1214826,
},
["Feedback Nullifier"] = {
1214829,
},
["[DNT] A Threatening Letter"] = {
1214833,
},
["Heave Container"] = {
1214834,
},
["Three Dimensional Bioprinter"] = {
1214836,
1214852,
1214857,
1214864,
1214873,
1215232,
1215247,
1215248,
1215251,
1215253,
1215254,
1215255,
1215256,
1215257,
1215258,
1216399,
1216401,
},
["Chillburst Bomb"] = {
1214837,
},
["Chillburst"] = {
1214838,
1214984,
},
["[DNT] Interrupt Proc Checker"] = {
1214840,
},
["[DNT] Misplaced Work Order"] = {
1214841,
},
["Filthy Pool"] = {
1214842,
},
["[DNT] Extractor Drill X-78 Safety Guide"] = {
1214846,
},
["Winds of Mysterious Fortune"] = {
1214848,
1287282,
},
["Piloting Shredder"] = {
1214854,
},
["Chillburst Detonate"] = {
1214855,
1214870,
},
["Paint: Neutral"] = {
1214860,
},
["Paint: Body Roll Blue"] = {
1214861,
},
["Paint: Goblin Green"] = {
1214862,
},
["Anti-Anti-Freeze Missile"] = {
1214863,
},
["Paint: Redlining Red"] = {
1214865,
},
["Paint: Yellow Cake Yellow"] = {
1214866,
},
["Pyro Party Pack"] = {
1214878,
},
["Biofuel"] = {
1214892,
1216666,
1216667,
1216668,
1248433,
},
["Concussion"] = {
1214893,
1310321,
},
["Low Gravity"] = {
1214896,
1246566,
},
["[DNT] Rocket Drill Safety Manual"] = {
1214898,
},
["[DNT] Second Half of Noggenfogger's Journal"] = {
1214899,
},
["[DNT] First Half of Noggenfogger's Journal"] = {
1214912,
},
["<DNT> Cover Spell"] = {
1214914,
},
["Repeatable Event - Dastardly Duos - Score - Current (during fight)"] = {
1214915,
},
["[DNT] Gallywix's Notes"] = {
1214916,
},
["Collect Canister"] = {
1214923,
},
["Slug Breath"] = {
1214926,
1216468,
1216469,
},
["[DNT] Skip: 9.0 Campaign"] = {
1214929,
},
["One of a Kind"] = {
1214933,
},
["Double Trouble"] = {
1214934,
},
["Jackpot"] = {
1214937,
},
["Blastmaster3000"] = {
1214945,
},
["Dredgequake"] = {
1214943,
},
["Decisive Punch"] = {
1214953,
},
["Decisive Sweep"] = {
1214954,
},
["Illicit Rain"] = {
1216938,
},
["[DNT] Boss Check"] = {
1214973,
},
["Instrument"] = {
1215001,
},
["Map"] = {
1215003,
1224752,
},
["Horn of the High Seas"] = {
1215004,
1215008,
},
["Energy Form destroyed"] = {
1215005,
},
["Lightning Turret"] = {
1218299,
},
["Energy Form destroyed - Teleport"] = {
1215007,
},
["Activate Slimetanker"] = {
1215009,
},
["Bomb Potion"] = {
1215011,
},
["Riding Slimetanker"] = {
1215012,
},
["Cosmetic - Hold Book"] = {
1215013,
},
["Abandon Cleanup [DNT]"] = {
1215014,
1226989,
1229297,
},
["This One, Boss?"] = {
1215015,
},
["Vacuum Slime"] = {
1215018,
1215019,
1215020,
1223213,
},
["Ohn'ahran Winds"] = {
1215021,
},
["Mote Creation"] = {
1215027,
1243126,
},
["Mote Creation A"] = {
1215028,
},
["Mote Creation B"] = {
1215029,
},
["Mote Creation C"] = {
1215030,
},
["Mote Creation D"] = {
1215031,
},
["Killer Mark"] = {
1215032,
},
["Long Fuse Missiles"] = {
1215033,
1215036,
1215037,
1215056,
1215060,
1215062,
},
["Recently Stole Credit"] = {
1215043,
},
["Dead Slime [DNT]"] = {
1215046,
},
["Summon Puddle [DNT]"] = {
1215047,
},
["11.1 Delves - Nerubians01 - V05: TNT Barrel - Bot Ignore + Barrel Health (Hufton)"] = {
1215049,
},
["LifeLink Emergency Activator"] = {
1215051,
1215066,
},
["Platinum Pummel"] = {
1215065,
},
["Boosting Unlocked"] = {
1215077,
},
["<DNT> Small Selected"] = {
1215079,
},
["<DNT> Medium Selected"] = {
1215081,
},
["<DNT> Large Selected"] = {
1215083,
},
["Darkfuse Cocktail"] = {
1215084,
},
["[DNT] Electrified Water"] = {
1215088,
},
["Evasive Tactics"] = {
1215090,
},
["[DNT] In Rift Event"] = {
1215098,
},
["Steeled Mind - Stormwind"] = {
1215113,
},
["[DNT] Rat Knife"] = {
1215123,
},
["Completion Cleanup [DNT]"] = {
1215126,
1215131,
},
["Silencing Potion"] = {
1215127,
1215134,
1215135,
1215276,
1215287,
},
["Steeled Mind - Orgrimmar"] = {
1215138,
},
["Pacifire-Spitter"] = {
1215139,
},
["Golden Parachute"] = {
1215140,
1215144,
1215149,
},
["Spilled Drink"] = {
1215153,
1215833,
},
["Invisibility [DNT]"] = {
1215162,
},
["Black Blood Parasite"] = {
1215165,
},
["[DNT] Void Zone - Player Drop - Spawn Initial Spell"] = {
1215169,
},
["Dugg Guardian [DNT]"] = {
1215170,
1215171,
},
["[DNT]Energy Gain"] = {
1215172,
1229345,
},
["Equipment Spot [DNT]"] = {
1215173,
},
["KCtP: Request Delivered [DNT]"] = {
1215175,
},
["Too-Safe Equipment Locator"] = {
1215178,
},
["Equipment Ping [DNT]"] = {
1215181,
1215182,
1215183,
1215184,
1215185,
1215186,
},
["Disintegration Ray"] = {
1215197,
1215830,
},
["The Illicit Rain's Stars"] = {
1215203,
},
["RP Scene 0013 War Tank Crash"] = {
1215207,
},
["Expedition Compass"] = {
1215211,
},
["Priory Censer"] = {
1215214,
},
["Arathi Tinderbox"] = {
1215215,
},
["Airship Blueprints"] = {
1215216,
},
["Lamplighter's Torch"] = {
1215217,
},
["Freysworn River Globe"] = {
1215219,
},
["Handheld Astroglobe"] = {
1215220,
},
["[DNT] Cancel Cosmetic Beams"] = {
1215221,
},
["[DNT] Om'nil Aura"] = {
1215223,
},
["[DNT] Whirlwind Knockback Fall Damage"] = {
1215225,
},
["Repeatable Event - Dastardly Duos - Player - Triggers and No Dur Loss"] = {
1215233,
},
["Quest Push: O'Thanagor [DNT]"] = {
1215234,
},
["WQ - Complex 03 - Throw Mail at Mailbox [DNT]"] = {
1215243,
},
["[DNT] Oculeth Hungers"] = {
1215246,
},
["Dispersing Light"] = {
1215265,
},
["Energy Form spawn - Teleport"] = {
1215269,
},
["Discarded Plating"] = {
1215274,
},
["Holy Celerity"] = {
1215275,
},
["Comically Large Shield"] = {
1215277,
1215331,
},
["Repeatable Event - Dastardly Duos - Open Gate"] = {
1215280,
},
["Repeatable Event - Dastardly Duos - Close Gate"] = {
1215282,
},
["Interrupting Potion Visual (DNT)"] = {
1215283,
},
["Reach of N'Zoth"] = {
1215284,
1215285,
},
["Locate Too-Safe Equipment"] = {
1215286,
},
["[DNT] Event Kill Count Increaser"] = {
1215290,
},
["[DNT] Event Kill Count Tracker Aura"] = {
1215291,
},
["Prototype Heroism Canister"] = {
1215320,
},
["Location Credit [DNT]"] = {
1215312,
},
["Repeatable Event - Dastardly Duos - Time Remaining Widget"] = {
1215318,
},
["[DNT] Summon Lieutenant"] = {
1215322,
},
["TEST invisible (Hufton)"] = {
1215323,
},
["[DNT] Summon Local Boss"] = {
1215324,
},
["Roiling Energy"] = {
1215325,
},
["Shield Alert Version 0.76"] = {
1215327,
1215328,
1215332,
1215334,
},
["[DNT] Stabilizing Beam"] = {
1215330,
},
["<DNT> Unlock Hotrod"] = {
1215333,
},
["Papa Would Be Proud"] = {
1215336,
},
["Clanker Bomb"] = {
1215337,
},
["Insurance!"] = {
1215349,
1215354,
1215503,
1215515,
1215518,
1215534,
1215535,
1215539,
1215540,
1215544,
1215545,
1215550,
1215553,
1217013,
},
["Chaotic Overflow"] = {
1215350,
},
["Thistle Twist"] = {
1215381,
},
["Suntouched Special Reserve"] = {
1215386,
1219516,
1219517,
1223585,
},
["Impatient Patron"] = {
1215398,
},
["Drink Missile"] = {
1215399,
},
["Mecha Stomp"] = {
1215403,
},
["Ensemble: Awakened Earthen Regalia"] = {
1215407,
},
["Ensemble: Stonebound Earthen Regalia"] = {
1215408,
},
["[DNT]Sleep Aura"] = {
1215416,
},
["Zeppelin Rope"] = {
1215419,
},
["Machinist's Lantern"] = {
1215458,
},
["Glittering Gemstone"] = {
1215459,
},
["Archivist's Databank"] = {
1215462,
},
["[DNT] Phase Crystal"] = {
1215466,
},
["[DNT] Phase Diving Summon"] = {
1215469,
1217497,
},
["Glittering Vault Shard"] = {
1216785,
},
["[DNT] Summon Missile"] = {
1215471,
1254549,
},
["Wind Runners"] = {
1215478,
},
["[DNT] Summon Reinforcements"] = {
1215479,
},
["<DNT> Highlight Mount Aura"] = {
1215480,
},
["<DNT> Driving"] = {
1215483,
},
["<DNT> Point to DRIVE"] = {
1215489,
},
["<DNT> Area Trigger Indicator"] = {
1215493,
1219618,
1219632,
1219652,
},
["Signal Cronies"] = {
1215521,
1215522,
1215523,
1216434,
1216437,
1216438,
1217661,
1230645,
1230651,
},
["<DNT> Cancel Aura"] = {
1215525,
},
["[DNT]Croney Leap"] = {
1215526,
1215528,
1215570,
},
["<DNT> Drifting"] = {
1215527,
},
["Screw Up"] = {
1215547,
1216508,
1216511,
1216513,
},
["<DNT> Disable Jobs"] = {
1215552,
},
["Unarmed Fury"] = {
1215560,
},
["<DNT> Detect Turbo"] = {
1215565,
},
["<DNT> Not On Job"] = {
1215571,
},
["Mana Vents"] = {
1215572,
},
["Mechasaur Ez-Build Kit"] = {
1215574,
1215580,
1215581,
},
["<DNT> Highlight Boost Small"] = {
1215575,
},
["Explosive Present"] = {
1215577,
1215584,
},
["<DNT> Highlight Boost"] = {
1215579,
},
["<DNT> Highlight Boost Medium"] = {
1215582,
},
["<DNT> Highlight Boost Large"] = {
1215583,
},
["Faulty Wiring"] = {
1215591,
1215595,
},
["[DNT]Arena Boss Energy"] = {
1215593,
},
["[DNT]Arena Boss Energy (Rage)"] = {
1215596,
},
["Exploding Fireworks"] = {
1215603,
},
["<DNT> Lock Mount"] = {
1215606,
},
["Thinking"] = {
1215612,
},
["Ready to Order"] = {
1215614,
},
["Priest Discipline 11.1 Class Set 4pc"] = {
1217031,
},
["Hobgoblin Paint Bucket Hold [DNT]"] = {
1215640,
1215648,
},
["Door!"] = {
1215641,
1215642,
1215643,
1216670,
1216672,
1216673,
1221367,
1221368,
1221369,
},
["Take Order"] = {
1215646,
},
["Repeatable Event - Dastardly Duos - Powerup - Time Bomb (UNUSED)"] = {
1215649,
},
["Sludge Bomb"] = {
1215686,
},
["Warlock Demonology 11.1 Class Set 4pc"] = {
1217647,
},
["Warlock Affliction 11.1 Class Set 4pc"] = {
1219036,
},
["Precision Targeting"] = {
1215690,
},
["Death Knight Frost 11.1 Class Set 4pc"] = {
1222722,
},
["Necessary Sacrifice"] = {
1217055,
},
["[DNT]Arena Boss Tracking Aura"] = {
1215746,
},
["Final Will"] = {
1215748,
},
["[DNT]Generic Power Override Energy -> Mana"] = {
1215749,
},
["[DNT]Generic Power Override Energy -> Rage"] = {
1215750,
},
["[DNT] Curious Cloud - Area Trigger Impact"] = {
1215751,
},
["[DNT] Cosmetic Arcane Beam"] = {
1215754,
1247278,
},
["Charge Accumulated"] = {
1215761,
1215770,
},
["[DNT] grant item: Harvested Energy"] = {
1215767,
},
["[DNT] Run Away"] = {
1215769,
1215771,
1215802,
1215876,
1253876,
1257660,
},
["Carrying Batteries"] = {
1215775,
},
["Arcane Crackles"] = {
1215784,
},
["Goblin Refurbishment"] = {
1215789,
},
["Repeatable Event - Dastardly Duos - Pyrotechnics Aura"] = {
1215794,
},
["Really Rowdy Rocket"] = {
1215806,
1215809,
},
["Hero of the People"] = {
1215815,
1215821,
},
["Repeatable Event - Dastardly Duos - Camera"] = {
1215827,
},
["Dark Entity"] = {
1215831,
1219590,
},
["Holding Plate [DNT]"] = {
1215832,
},
["[NOT USED] Push Loot: Welcome Bundle Drop"] = {
1215843,
},
["Collect Harvested Energy"] = {
1215854,
},
["Turn Guardian into NPC [DNT]"] = {
1215856,
1269447,
},
["Mega Magnetize"] = {
1215858,
1216503,
},
["Sprocket Smash"] = {
1215870,
},
["Repeatable Event - Dastardly Duos - Camera Bunny - Approach Me"] = {
1215873,
},
["Shouting at Ground"] = {
1215875,
},
["Repeatable Event - Dastardly Duos - Animatronic"] = {
1215882,
},
["Floatie"] = {
1215883,
1222909,
1298521,
},
["Repeatable Event - Dastardly Duos - Animatronic - steam vent"] = {
1215886,
},
["Pocket Deth Lazor"] = {
1215887,
1215917,
},
["<DNT> Unlock Car Parts"] = {
1215892,
},
["Devouring Entropy"] = {
1215896,
1269629,
1269642,
1269647,
1284558,
},
["<DNT> Unlock Parts"] = {
1215894,
},
["Imbue Harvested Energy"] = {
1215900,
},
["Devouring Entropy Vuln"] = {
1215911,
},
["Repeatable Event - Dastardly Duos - Animatronic - create gear"] = {
1215913,
1234246,
},
["Repeatable Event - Dastardly Duos - Animatronic - lose gear"] = {
1215914,
1234247,
},
["Null Bomb"] = {
1215922,
1215929,
1215932,
1215937,
1215949,
1243600,
1243619,
},
["<DNT> Create Trait Config"] = {
1215936,
},
["Cutting Steak"] = {
1215955,
},
["Tremor Claw"] = {
1215957,
},
["Cutting the Cheese"] = {
1215968,
},
["Steak"] = {
1215972,
},
["Cheese"] = {
1215974,
},
["Juice It Up!"] = {
1215975,
1215979,
},
["Performance Missile"] = {
1215998,
1224307,
},
["Performance!"] = {
1216001,
},
["[DNT] Summon Warp Stalker"] = {
1216037,
},
["[DNT]Arcane Beam to Broom"] = {
1216041,
},
["[DNT] Soup Spoon Dummy Bunny"] = {
1216045,
},
["[DNT]Arcane Beam to Spoon"] = {
1216046,
},
["Null Explosion"] = {
1247419,
},
["Goblin Hold Robot Toy and Talk [DNT]"] = {
1216052,
},
["Entropy Blast"] = {
1271065,
1271066,
},
["Ve'nari sees soul-shard"] = {
1216057,
},
["(DNT) General Credit"] = {
1216058,
},
["Featherstorm"] = {
1216059,
1216087,
},
["Repeatable Event - Dastardly Duos - Score - After Fight"] = {
1216060,
},
["{DNT] Void Decal 01"] = {
1216061,
},
["(DNT) Override - Deploy Bot 01"] = {
1216072,
},
["Spill Zone"] = {
1216073,
1216077,
},
["Food Missile"] = {
1216078,
1219115,
},
["(DNT) Override - Deploy Bot 02"] = {
1216079,
},
["(DNT) Override - Deploy Bot 03"] = {
1216081,
},
["(DNT) Override - Deploy Bot 04"] = {
1216082,
},
["(DNT) Override - Deploy Bot 05"] = {
1216084,
},
["(DNT) Override - Deploy Bot 06"] = {
1216085,
},
["[DNT] Light Beam"] = {
1216086,
},
["Cleansed"] = {
1216088,
1301963,
},
["Seahorn Knockback Area [DNT]"] = {
1216090,
},
["Queue for the Chrome King"] = {
1216094,
},
["Return from the Chrome King"] = {
1216095,
},
["Fireworks Hat"] = {
1216102,
},
["Hobgoblin Incense hold [DNT]"] = {
1216100,
},
["Repeatable Event - Dastardly Duos - Spotlight"] = {
1216101,
},
["WQ - Complex 04 - Uncollected Mana - Kill Credit to Player Only [DNT]"] = {
1216107,
},
["[DNT] Researcher Working"] = {
1216109,
},
["Fountain Spray"] = {
1216116,
},
["Skiffrider Missile Aura [DNT]"] = {
1216120,
},
["Disembodied Scream"] = {
1216124,
1216126,
1226783,
},
["Armor Shearer"] = {
1216132,
},
["Shear Armor"] = {
1216133,
},
["[UNUSED]Mana Collection"] = {
1216134,
},
["Drop Stink Bomb"] = {
1216136,
},
["Barrage Shadow Point"] = {
1216145,
1216146,
},
["Particularly Bright Idea"] = {
1216147,
},
["WQ - Complex 04 - Barrage Mana Forge 02a - Required Aura from Area Trigger [DNT]"] = {
1216149,
},
["Steeled Mind"] = {
1216153,
},
["Well Hydrated"] = {
1216159,
},
["Goblin hold Scroll [DNT]"] = {
1216160,
},
["Init"] = {
1216161,
},
["[DNT] Void Lightning Pool"] = {
1216163,
},
["Exploded Plunger"] = {
1216166,
},
["Impressive Strength"] = {
1216167,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216168,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216171,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216173,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny D [DNT]"] = {
1216174,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny E [DNT]"] = {
1216175,
},
["[DNT]Brann Hat"] = {
1216181,
},
["Winning Streak!"] = {
1216182,
1216552,
1216561,
1216813,
1216828,
1216859,
1216874,
1217003,
1217011,
1217078,
1217236,
1217897,
1218143,
1218439,
1218616,
1220706,
1224560,
},
["Incrementing"] = {
1216195,
1309596,
1309597,
},
["Oozing Void"] = {
1219494,
1219567,
1225550,
1225551,
1225562,
1231754,
1231755,
},
["WQ - Complex 04 - Barrage Mana Forge 03  - Dummy to Mana Forge Bunny [DNT]"] = {
1216205,
},
["Hobgoblin Crystal Bucket Hold (Top Only) [DNT]"] = {
1216206,
},
["Echo of N'Zoth"] = {
1216215,
1216217,
1216218,
1216219,
1216221,
1216222,
1216223,
1216224,
1216225,
1216226,
},
["Gilded Stash"] = {
1216211,
1221100,
},
["Hyped"] = {
1216212,
},
["Unlucky"] = {
1216216,
},
["[DNT]Generic Power Bar Color - Light Blue/Storm"] = {
1216220,
},
["[DNT]Generic Full Energy (45 sec)"] = {
1216227,
},
["Hobgoblin Crate02 Hold (Top Only) [DNT]"] = {
1216228,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216232,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216237,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216238,
},
["Shattered Shards"] = {
1224342,
1224343,
1224375,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny D [DNT]"] = {
1216240,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny E [DNT]"] = {
1216241,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny A [DNT]"] = {
1216243,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny B [DNT]"] = {
1216245,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny C [DNT]"] = {
1216246,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny D [DNT]"] = {
1216247,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny E [DNT]"] = {
1216248,
},
["[DNT] Wastelander Smoke"] = {
1216249,
},
["[DNT] Nikki Despawn Timer"] = {
1216255,
},
["Rat Vial in Mouth [DNT]"] = {
1216257,
},
["Debug - Trait Test 1"] = {
1216268,
},
["Debug - Trait Test 2"] = {
1216270,
},
["Debug - Trait Test 3"] = {
1216271,
},
["Goblin KajaCola Hold, Sit medium [DNT]"] = {
1216281,
},
["Thief's Fortune"] = {
1216289,
},
["[DNT] Leave Area"] = {
1216295,
},
["Cutpurse"] = {
1216300,
},
["Megacluster Munitions"] = {
1216302,
1216307,
},
["[DNT] Ping Goblin"] = {
1216304,
},
["Blackwater Free Trial"] = {
1216305,
},
["Crimson Glaive"] = {
1216318,
1216502,
1216558,
1216918,
1229472,
1287453,
},
["Scrap Snack"] = {
1216334,
},
["Tar Turret"] = {
1216562,
},
["[DNT] Broker Hold Drink"] = {
1216392,
},
["A Light Touch"] = {
1216393,
1216394,
},
["Detained"] = {
1216400,
},
["Score Bonus Area Trigger"] = {
1216403,
},
["Score Bonus"] = {
1216405,
},
["[UNUSED] Prototype Volunteer"] = {
1216407,
1216408,
1216409,
1216410,
},
["Riding Pool Floaties + Drinking [DNT]"] = {
1216412,
},
["Swimming + Cheering [DNT]"] = {
1216423,
},
["Swimming + Shouting [DNT]"] = {
1216426,
},
["Power Funnel"] = {
1216457,
},
["Ephemeral Bloodlust"] = {
1216459,
},
["Precise Cut"] = {
1216462,
},
["Lacerated"] = {
1216467,
},
["[DNT] Torch - In Combat"] = {
1216477,
},
["Holding Takeout Box [DNT]"] = {
1216478,
},
["Electrocution Matrix"] = {
1216491,
1216524,
1217508,
1217766,
1217791,
1217793,
},
["Slug Slime"] = {
1216493,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Laugh and Beg (Hufton)"] = {
1216496,
},
["Cashout!"] = {
1216498,
1219264,
},
["Bombfield"] = {
1216505,
},
["[DNT] Cosmetic Hat"] = {
1216530,
},
["Emblem Acquired [DNT]"] = {
1216543,
},
["<DNT> Summon Sand Elemental"] = {
1216545,
},
["<DNT> Summon Random (LQM)"] = {
1216546,
},
["<DNT> Summon Treasure"] = {
1216551,
1251912,
1260327,
},
["[DNT] KC: Larger Interact"] = {
1216553,
},
["[DNT] KC: Small Interact"] = {
1216554,
},
["Pay Them Back"] = {
1216556,
},
["Precast Growth"] = {
1216560,
},
["Double Down"] = {
1216565,
1216569,
},
["Bloodthirst Reset"] = {
1216567,
},
["Raging Blow Reset"] = {
1216568,
},
["Bomb Voyage"] = {
1216574,
1218558,
},
["Gorilla Fan Cosmetic"] = {
1216575,
},
["[DNT]Generic Full Energy (35 sec)"] = {
1216588,
},
["Sacred Grove"] = {
1216591,
},
["Bankroll"] = {
1216601,
},
["Conditional AnimKit - Surrender [DNT]"] = {
1216616,
},
["Snitch Disposal Unit"] = {
1216623,
1216688,
1216690,
1219401,
},
["Suspicious Energy Drink"] = {
1216650,
},
["Gallagio Aquarium"] = {
1216628,
1216629,
},
["Decontaminate"] = {
1216631,
},
["Chest Game"] = {
1216632,
},
["Fish Stix"] = {
1216634,
1219402,
},
["Near the Fishes"] = {
1216635,
1216700,
},
["<DNT> Arrow Renderer"] = {
1216636,
},
["Gore Whirl"] = {
1216637,
1216643,
1270805,
},
["Shahata's Spear"] = {
1216644,
1216645,
},
["Set Up Camp"] = {
1217504,
1217506,
},
["Excessive Pollutants"] = {
1216652,
1216662,
},
["Reveal Intruders"] = {
1216654,
1216659,
},
["Place Crates"] = {
1216664,
},
["Silence Potion (DNT)"] = {
1216665,
},
["Slept with the Fishes"] = {
1216669,
},
["Gold In Hand"] = {
1216671,
},
["Trigger Line [DNT]"] = {
1216689,
},
["[DNT] Summon Windhunter"] = {
1216695,
1218204,
1221434,
},
["Repeatable Event - Dastardly Duos - Glubtok Teleport (50% Health)"] = {
1216704,
},
["Heroism Cannister (DNT)"] = {
1216711,
},
["Abyssal Volt"] = {
1216770,
1216772,
1216774,
},
["Ping Ray (DNT)"] = {
1216713,
},
["Shield Alert"] = {
1216717,
},
["Oil Canister"] = {
1216731,
1216738,
1216739,
},
["[DNT] Ping Locus"] = {
1216751,
},
["Channel: Read Scroll"] = {
1216754,
},
["BIG Burner Clock"] = {
1238804,
},
["Slimediver Goggles"] = {
1216771,
1218483,
},
["[DNT] Devouring Host - Void Terror Cosmetic"] = {
1216777,
},
["A New Paint-Job"] = {
1216781,
},
["Forward Charge"] = {
1216784,
1216790,
1216791,
1216792,
1216793,
},
["Gold Aura"] = {
1216798,
},
["Purple Aura"] = {
1216799,
},
["Aura!"] = {
1216800,
},
["Carrying Cargo"] = {
1216801,
1223422,
1223430,
},
["Polarization Generator"] = {
1216802,
1216887,
1216893,
1217355,
},
["Carrying Clipboard"] = {
1216803,
},
["There's the Door"] = {
1216806,
},
["[DNT] Battery Positive Charge Cosmetics"] = {
1216808,
},
["[DNT] Battery Negative Charge Cosmetics"] = {
1216814,
},
["Void Pulsar"] = {
1216853,
1216858,
},
["Chomp!"] = {
1253148,
},
["Contort Blood"] = {
1216826,
1216833,
},
["[DNT] Vexie Jump Charge"] = {
1216830,
1216835,
},
["All in!"] = {
1216837,
1216841,
},
["Holding a Wrench"] = {
1216846,
},
["Lumbering Rage"] = {
1216852,
},
["Maintain Summon - Narathe [DNT]"] = {
1216861,
1216862,
},
["Cheery Bomb"] = {
1216867,
},
["Channel: Read Book"] = {
1216868,
},
["Channel: Summon Void Rock"] = {
1216869,
},
["Faceless Mask of Multitudes"] = {
1216877,
1216878,
1216880,
},
["Strike it Rich"] = {
1216879,
},
["[DNT] PvP Override"] = {
1216883,
},
["Deaths (DNT)"] = {
1216886,
},
["Control of the Dream - Reset Tracker"] = {
1216895,
},
["WQ - Complex 05 - Summon Assistant Engineer Om'vek [DNT]"] = {
1216897,
},
["Daily Break - Ferrfont"] = {
1216902,
},
["[DNT] 11.2 K'aresh - Cosmetic - Broker - Carry 11ET_Ethereal_Storage_Crate01_Open"] = {
1216904,
},
["WQ - Complex 05 - Throw Random Tool [DNT]"] = {
1216908,
},
["Posi-Polarization"] = {
1216911,
1221001,
1223141,
},
["[DNT]Skardyn Spawn Cosmetic"] = {
1216912,
},
["Extended Bankroll"] = {
1216914,
},
["[DNT]Voidstone Cosmetic Spawn"] = {
1216915,
},
["Ominous Oil Residue"] = {
1216921,
},
["Conversation Aura: Talk/Point/Question/Showoff(SHADOW) [DNT]"] = {
1216924,
},
["Showoff(Shadow)>Applaud [DNT]"] = {
1216925,
},
["Khaz Algar Blacksmithing Specialization Reset"] = {
1216927,
},
["Spore Dispersal"] = {
1216930,
},
["Nega-Polarization"] = {
1216934,
1221002,
1223144,
},
["WQ - Complex 05 - Quest Item Loot Proc Aura [DNT]"] = {
1216935,
},
["Rally Call"] = {
1216948,
1217093,
},
["Foul Flames"] = {
1216950,
},
["Placing Crystal"] = {
1216952,
},
["Void Orbs"] = {
1216964,
},
["Polarization Blast"] = {
1216965,
},
["[DNT] Amp Interact Toggle"] = {
1216969,
},
["Back to Work!"] = {
1216970,
},
["Sleep (bigger Z's)"] = {
1216972,
1224672,
},
["DNT - Edge Glow Visual"] = {
1216975,
},
["Wattage (Trash Version)"] = {
1216977,
},
["Puncturing Bite"] = {
1216985,
1271749,
},
["[DNT]Energize Earth"] = {
1216990,
},
["Reveal the Unseen"] = {
1216991,
1216994,
1216995,
},
["Channel: Shadow Hands + Party Face and Kneel [DNT]"] = {
1216992,
},
["Ferocious Pounce"] = {
1216996,
1217004,
1217010,
1217014,
1217021,
1253775,
1265305,
1265306,
1265308,
},
["0.x.x - Quest - Template - Item Loot Proc Aura (Copy Me) [DNT]"] = {
1217002,
},
["Channel: Shadow Hands + Party Face and Channel Omni [DNT]"] = {
1217008,
},
["Khaz Algar Alchemy Specialization Reset"] = {
1217009,
},
["Xal'atath's Bargain: Pulsar"] = {
1217015,
1217019,
},
["Khaz Algar Enchanting Specialization Reset"] = {
1217020,
},
["Khaz Algar Engineering Specialization Reset"] = {
1217022,
},
["Khaz Algar Herbalism Specialization Reset"] = {
1217023,
},
["Khaz Algar Inscription Specialization Reset"] = {
1217024,
},
["Khaz Algar Jewelcrafting Specialization Reset"] = {
1217025,
},
["Khaz Algar Leatherworking Specialization Reset"] = {
1217026,
},
["Khaz Algar Mining Specialization Reset"] = {
1217027,
},
["Khaz Algar Skinning Specialization Reset"] = {
1217028,
},
["Khaz Algar Tailoring Specialization Reset"] = {
1217029,
},
["Midnight Blacksmithing Specialization Reset"] = {
1217033,
1306101,
},
["Midnight Alchemy Specialization Reset"] = {
1217034,
1306100,
},
["Midnight Enchanting Specialization Reset"] = {
1217035,
1306102,
},
["Midnight Engineering Specialization Reset"] = {
1217036,
1292554,
1306103,
},
["Midnight Herbalism Specialization Reset"] = {
1217037,
1306104,
},
["Midnight Inscription Specialization Reset"] = {
1217038,
1306105,
},
["Midnight Jewelcrafting Specialization Reset"] = {
1217039,
1306106,
},
["Midnight Leatherworking Specialization Reset"] = {
1217040,
1306107,
},
["Midnight Mining Specialization Reset"] = {
1217041,
1306108,
},
["Midnight Skinning Specialization Reset"] = {
1217042,
1306109,
},
["Midnight Tailoring Specialization Reset"] = {
1217043,
1306110,
},
["Dragon Isles Blacksmithing Specialization Reset"] = {
1217044,
},
["Dragon Isles Alchemy Specialization Reset"] = {
1217045,
},
["Dragon Isles Enchanting Specialization Reset"] = {
1217046,
},
["Dragon Isles Engineering Specialization Reset"] = {
1217047,
},
["Dragon Isles Herbalism Specialization Reset"] = {
1217048,
},
["Dragon Isles Inscription Specialization Reset"] = {
1217049,
},
["Dragon Isles Jewelcrafting Specialization Reset"] = {
1217050,
},
["Dragon Isles Leatherworking Specialization Reset"] = {
1217051,
},
["Dragon Isles Mining Specialization Reset"] = {
1217052,
},
["Dragon Isles Skinning Specialization Reset"] = {
1217053,
},
["Dragon Isles Tailoring Specialization Reset"] = {
1217054,
},
["Foot-Blasters"] = {
1217083,
1217115,
1217231,
1219004,
1219054,
},
["Ethereal Protection"] = {
1217096,
1251553,
},
["Ethereal Reaping"] = {
1217101,
1223419,
1251545,
},
["Sniper's Advantage"] = {
1217102,
1217104,
},
["Ethereal Reconstitution"] = {
1217103,
1223440,
1251549,
},
["[PH] Drain Interact"] = {
1217106,
},
["Test Spell 2 [DNT]"] = {
1217121,
},
["Maintain Summon - Air Spirit [DNT]"] = {
1217133,
1217134,
},
["Wind Fall"] = {
1217136,
},
["Xal'atath Stay Awhile Heard [DNT]"] = {
1217168,
},
["Ethereal Trigger [DNT]"] = {
1217176,
},
["[DNT] Narathe - The Wastes - START PING"] = {
1217179,
},
["Area Limit [DNT]"] = {
1217183,
},
["[DNT]Underpin Player Entrance Conversation"] = {
1217187,
1217188,
},
["Kick Can"] = {
1217193,
1217218,
1217233,
1218137,
1218138,
1218139,
1218144,
1218145,
1218146,
1218147,
},
["[DNT]Underpin Death"] = {
1217194,
},
["[DNT] Courier Visual"] = {
1217198,
},
["[DNT] RP Chat Bubble on Aethas"] = {
1217208,
},
["Springy Rolls"] = {
1217209,
},
["[DNT] Domesticated"] = {
1217210,
},
["[DNT] Eat or Drink - Boar"] = {
1217211,
},
["Hearty Baos"] = {
1217212,
},
["Sauced Crab"] = {
1217213,
},
["C.H.E.T.T. List"] = {
1219071,
1219077,
1219079,
1220582,
},
["Normal Hat"] = {
1217215,
},
["Well Feasted NOT USED"] = {
1217219,
},
["Necroray Lasso: Interaction Spell"] = {
1217220,
},
["[DNT] Kicked"] = {
1217221,
1217234,
},
["Necroray Lasso: Area Trigger Dummy"] = {
1217222,
},
["Well Feasted"] = {
1217224,
},
["Cosmetic - Loot Sparkles (Base, 0.5)"] = {
1217228,
},
["[DNT] RP Chat Bubble on Khadgar"] = {
1217238,
},
["Picking up Keeza's B.B.B.F.G."] = {
1217243,
},
["[DNT] Gun Visual"] = {
1217244,
},
["Big Winner!!!"] = {
1217245,
},
["Keeza's B.B.B.F.G."] = {
1217246,
1217250,
1217253,
1217312,
1218380,
1218390,
},
["Empty Pockets"] = {
1217249,
},
["Locking On..."] = {
1217251,
},
["FIRE!!!"] = {
1217254,
1217258,
1218416,
1218417,
1218422,
1224131,
},
["Bullies Deterred - Start Conversation [DNT]"] = {
1217256,
},
["Bullies Deterred - Start Conversation OR Ping Golem [DNT]"] = {
1217257,
},
["Screwed!"] = {
1217261,
1220396,
},
["[DNT] Promoter RP Intro"] = {
1217263,
1217270,
},
["Crates Moved - Start Conversation [DNT]"] = {
1217267,
},
["Crates Moved - Start Conversation OR Ping Golem [DNT]"] = {
1217269,
},
["[DNT] Despawn Timer Reset"] = {
1217271,
},
["Children Slimed - Start Conversation [DNT]"] = {
1217272,
},
["Children Slimed - Start Conversation OR Ping Golem [DNT]"] = {
1217273,
},
["[DNT] Malfunctioning"] = {
1217274,
},
["Kill Credit: Delivery Goblin 4"] = {
1217276,
},
["Nikki Kill Credit Aura [DNT]"] = {
1217277,
},
["[DNT] 8.0 Carry Sack New Anim"] = {
1217299,
},
["Phase Orb"] = {
1217305,
},
["S.P.H.E.R.E."] = {
1217306,
},
["[DNT] Cosmetic Passenger"] = {
1217308,
},
["[DNT] Mirror Image Reverse Cast"] = {
1217309,
},
["[DNT] Ping Player Clone"] = {
1217310,
},
["Kick to the Shins"] = {
1217311,
},
["[DNT] Ride Vehicle Seat 2"] = {
1217314,
},
["[DNT] Summon Passenger"] = {
1217315,
},
["[DNT] Zeppelin"] = {
1217317,
1217588,
1218164,
},
["[DNT] Cancel Auras + Despawn Summons"] = {
1217318,
},
["Unmoored"] = {
1217321,
1217616,
1217623,
1313487,
},
["Set Element to see Random Hats (DNT)"] = {
1217323,
},
["Set Element to not see Random Hats (DNT)"] = {
1217324,
},
["Invading Shriek"] = {
1217327,
1217330,
1217331,
1231850,
},
["Summon Arator The Redeemer"] = {
1217332,
1217334,
},
["Paint - Green [DNT]"] = {
1217338,
},
["Malefic Wave"] = {
1217345,
1224478,
1226465,
1315369,
},
["Hobgoblin Paint Bucket Dripping Hold (Left Hand) [DNT]"] = {
1217346,
},
["[DNT] Phase Diving Cosmetic"] = {
1217347,
},
["[DNT] Phase Saboteur Cosmetic"] = {
1217349,
1237904,
},
["Ignition Burst"] = {
1217359,
},
["Stockpile Protection Coil"] = {
1217378,
},
["[DNT] Amp Aura Cancel"] = {
1217385,
},
["Tracking Quest - Pandaren Heritage - Alliance [DNT]"] = {
1217416,
},
["Tracking Quest - Pandaren Heritage - Horde [DNT]"] = {
1217417,
},
["Call Thwack Jack"] = {
1217427,
},
["Call Pocket Ace"] = {
1217431,
},
["Call Snake Eyes"] = {
1217432,
},
["Toxic Regurgitation"] = {
1244627,
},
["Conversation: Shul'Ka Leaves [DNT]"] = {
1217448,
},
["Golden Ghost Visual"] = {
1217455,
1220632,
},
["Captain's Orders"] = {
1217461,
1217463,
},
["Eitrigg's Memories"] = {
1217469,
1217486,
},
["Waves Done Ping LW [DNT]"] = {
1217473,
},
["Teleport from Eitrigg Flashback"] = {
1217483,
},
["[DNT] Eat"] = {
1217498,
},
["[DNT]Rare Killed"] = {
1217499,
},
["[DNT] Ping Summon - Speed Boost"] = {
1217501,
},
["[DNT] Ping Speed Boost Bunny"] = {
1217503,
},
["Hobgoblin SludgeContainer01 Hold [DNT]"] = {
1217507,
},
["Party Rocket"] = {
1217512,
1217561,
1223122,
1223123,
1230349,
},
["Party Crashing Rocket"] = {
1217513,
1223124,
},
["[DNT] Trolltides Active"] = {
1217519,
},
["Eitrigg's Memories - Teleport"] = {
1217521,
},
["Dire Cleave"] = {
1217524,
},
["Despawn Lava Waves [DNT]"] = {
1217527,
},
["[DNT] Ping Sphere Target"] = {
1217529,
},
["Demoralised"] = {
1217530,
},
["[DNT] Summoned Orb Area Trigger Creation"] = {
1217531,
},
["[DNT] Death Cosmetic"] = {
1217532,
},
["Poisoned Barbs"] = {
1217535,
},
["[DNT] Summoned Orb Area Trigger Special Action Button Controller"] = {
1217540,
},
["[DNT] Ground Slam"] = {
1217541,
1217550,
},
["[DNT] Ground Slam - Ping"] = {
1217542,
},
["Fel Gorge"] = {
1217547,
},
["Turalyon's Tale - Teleport"] = {
1217557,
},
["Juiced!"] = {
1217564,
1217797,
1218233,
1220988,
},
["Activating Free Trial"] = {
1217568,
},
["Health Boost (DNT)"] = {
1217576,
},
["Spore Proc V2 (DNT)"] = {
1217577,
},
["[DNT] Dummy Ping - Apply Costume"] = {
1217580,
},
["[DNT] Venture Barrel"] = {
1217581,
},
["Grow V2 (DNT)"] = {
1217582,
},
["Well-Connected"] = {
1217583,
},
["Turalyon's Tale"] = {
1217585,
1217586,
1217599,
},
["Whispering Waves"] = {
1217598,
1223524,
},
["Lothar's Bane"] = {
1217609,
1217620,
1217621,
},
["[DNT] Mech Boss Stalker"] = {
1217612,
},
["Dastardly Duos"] = {
1217613,
1240336,
},
["Refinery Fast Mover"] = {
1217614,
},
["Demonic Hunger"] = {
1217617,
},
["Goblin hold Broom [DNT]"] = {
1217618,
1223688,
1223690,
},
["[DNT] Sweep"] = {
1217619,
},
["Therazane's Resilience"] = {
1217622,
},
["[DNT] Unmoored"] = {
1217624,
},
["RP Scene Tribute Convo"] = {
1217628,
},
["[DNT] Gun Held"] = {
1217630,
},
["Escape Dragon Hawk"] = {
1217631,
},
["Flesh Feast"] = {
1217635,
1217643,
},
["Repeatable Event - Dastardly Duos - Animatronic - Gear Grabbed"] = {
1217637,
1234245,
},
["Shadowlands Intro"] = {
1217640,
},
["Shadowlands Factions"] = {
1217641,
},
["Dragonflight Intro"] = {
1217642,
},
["Dragonflight - Amirdrasill Planted"] = {
1217644,
},
["Dragonflight - Iridikron and the Dark Heart"] = {
1217645,
},
["Arcanomatrix Atomizer"] = {
1217649,
1226331,
1231803,
1232268,
1235178,
1235822,
},
["Congealing Glop"] = {
1217658,
1217659,
},
["Thwack Thwack Thwack!"] = {
1217665,
},
["Elemental Fire Raptor Transform"] = {
1217668,
},
["Elemental Frost Raptor Transform"] = {
1217669,
},
["Elemental Lightning Raptor Transform"] = {
1217670,
},
["Hobgoblin KajaCola Hold, Sit Ground [DNT]"] = {
1217671,
},
["Gutstab"] = {
1217675,
},
["Fan of Stabs"] = {
1217676,
},
["Flesh Wound"] = {
1217677,
},
["TEMP BLOCKOUT PHASE AURA - npcs at amani pass end [DNT]"] = {
1217681,
},
["Messed Up"] = {
1217685,
},
["[DNT] Snowball Orb Transform - Broker"] = {
1217690,
},
["Place Enchanted Candle"] = {
1217691,
},
["Holding Candles"] = {
1217692,
},
["Thwackin' Time"] = {
1217695,
},
["[DNT] Hazard Missile"] = {
1217697,
},
["Stabbin' Time"] = {
1217698,
},
["[DNT] Hazard Periodic Aura"] = {
1217700,
},
["[DNT] Transmitter"] = {
1217701,
},
["Repeatable Event - Dastardly Duos - Score Placard - Area Trigger"] = {
1217702,
},
["[DNT] Hazard Impact"] = {
1217703,
},
["[DNT] Push Loot from Orb"] = {
1217706,
},
["Pick Up Bundle of Candles"] = {
1217708,
},
["[DNT] Harandir Ghost Effect"] = {
1217709,
1235544,
1235550,
},
["Demolition Dome - Summoned Public Client Scene Crowd [DNT]"] = {
1217710,
},
["[DNT] Malfuncitoning Equipment Cosmetic"] = {
1217712,
},
["[DNT] Transmitter Communication"] = {
1217713,
1217716,
},
["[DNT] Worm Idle"] = {
1217714,
},
["[DNT] Bio Worm Spawm Spell"] = {
1217717,
},
["[DNT] Bio Worm Idle Missile"] = {
1217718,
},
["Shootin' Time"] = {
1217721,
},
["Trick Shot"] = {
1217723,
},
["[DNT] Water Cannon"] = {
1217726,
1217800,
},
["Slicing Pie"] = {
1217730,
},
["Pie"] = {
1217734,
},
["RP Skip Credit [DNT]"] = {
1217736,
},
["[DNT] Boss to Clip Beam Aura"] = {
1217737,
},
["[DNT] Cosmetic Arcane Lightning FX"] = {
1217738,
},
["[DNT] Prelaunch 01 Rift Event"] = {
1217741,
},
["[DNT] Clip Active Visual"] = {
1217742,
},
["Fungal Trail"] = {
1217744,
1217745,
},
["Holding Object"] = {
1217747,
},
["Hold Burger [DNT]"] = {
1217749,
1217764,
},
["(DNT) Knockback"] = {
1217754,
1233430,
1291830,
},
["Ghoul Birth"] = {
1217759,
},
["[DNT] Arcane Glow"] = {
1217761,
},
["Temp Candle aura (DNT)"] = {
1217767,
},
["Cosmetic - SitChairHigh (Lower Body Anim Kit) - Breakable [DNT]"] = {
1217768,
},
["Jackpot!"] = {
1217769,
1217798,
1218033,
1218612,
},
["Mod Speed -5% to 5%"] = {
1217770,
},
["[DNT] Cosmetic Death Nova"] = {
1217782,
},
["Trigger Circle [DNT]"] = {
1217785,
1248691,
1249496,
1249497,
1249498,
1281548,
},
["Manhunter"] = {
1217788,
},
["Grievous Injury"] = {
1217789,
},
["Holding Totems"] = {
1217807,
},
["Place Air Totem"] = {
1217815,
},
["Fiery Jaws"] = {
1217817,
1217819,
},
["Bullies Deterred - Talked to Bully Conversation [DNT]"] = {
1217818,
},
["Goon Squad, Roll Out!"] = {
1217823,
},
["Cancel Convo 1 [DNT]"] = {
1217825,
},
["Cancel Convo 2 [DNT]"] = {
1217826,
},
["Cancel Convo 3 [DNT]"] = {
1217827,
},
["Cancel Convo 4 [DNT]"] = {
1217828,
},
["Picking Lock"] = {
1217831,
},
["[DNT]Generic Power Bar Color - Blueish Black/Void"] = {
1217834,
},
["[DNT] Patron Rename Spell"] = {
1217838,
},
["Ensemble: Template"] = {
1217839,
},
["[DNT] Ground Slam - Force Summoner Cast"] = {
1217840,
},
["Create Parts"] = {
1217841,
1217861,
},
["Rain [DNT]"] = {
1217845,
},
["[DNT] Bike Controller"] = {
1217849,
1217851,
},
["[DNT] News Hawker"] = {
1217850,
},
["[DNT] Clear Voltage"] = {
1217865,
},
["[DNT] Lost Tourist Helped"] = {
1217867,
},
["[DNT] Maintain Advert - I'm Lost"] = {
1217870,
},
["Bad Omens"] = {
1217882,
1217902,
},
["[DNT] Void Crystal"] = {
1217886,
},
["[DNT] KC: Flying Target"] = {
1217887,
},
["Experimental Goblin-FUEL Supplement"] = {
1218267,
1218269,
1218270,
1218272,
},
["Repeatable Event - Dastardly Duos - Powerup - Cheery Bomb onInteract"] = {
1217908,
},
["[NOT USED] Open Mysterious Satchel"] = {
1217910,
},
["Open Mysterious Satchel"] = {
1217911,
1219030,
},
["[DNT] Ground Flyer Spawn Spell"] = {
1217912,
},
["[DNT] Flyer Spawn Spell"] = {
1217914,
},
["Gather Contraband"] = {
1217916,
},
["Large Webbing"] = {
1217917,
1217919,
1217920,
1217921,
1217922,
},
["Score Stats"] = {
1217924,
},
["Task Complete!"] = {
1217931,
1217935,
1217944,
1217945,
1217946,
1217947,
1217955,
1219246,
1219249,
1219252,
1219256,
1219258,
1219262,
},
["Puntable Toy Area Trigger Aura [DNT]"] = {
1217934,
},
["Release Demon"] = {
1217937,
},
["Light Infused"] = {
1217938,
},
["Lifetreading"] = {
1217941,
},
["Start Up"] = {
1217943,
},
["Lean [DNT]"] = {
1217957,
},
["Loaded Pistol"] = {
1217960,
1217963,
1217983,
},
["Look Here Visual [DNT]"] = {
1217967,
},
["Slime Pool [DNT]"] = {
1217976,
},
["Road Rage!"] = {
1217985,
},
["[DNT] Conditional CTR Aura"] = {
1217986,
},
["Luck of the Draw!"] = {
1217990,
1218114,
1218115,
1218163,
1218553,
1218601,
1219012,
1226058,
},
["Throw Shipment"] = {
1217991,
},
["12.1 Drew Test"] = {
1217997,
},
["Goblin - Wearing Chef Hat [DNT]"] = {
1218000,
},
["Heretic Detector"] = {
1218005,
},
["[DNT] Void Cosmetic"] = {
1218006,
},
["Repeatable Event - Dastardly Duos - Spotlight, Large"] = {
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
["Pay 2 Air"] = {
1218034,
1218037,
1230773,
1230775,
},
["Throw 11XP_Special_JunkYard_Bomb01 [DNT]"] = {
1218035,
},
["Woven-in Grenades"] = {
1218039,
},
["KC: Flight Target [DNT]"] = {
1218040,
},
["Primordial Storm"] = {
1218047,
1218090,
1218125,
},
["Goon Squad's Strength"] = {
1218049,
},
["Gold [DNT]"] = {
1218058,
1218059,
},
["Diseased Larva Burst"] = {
1218063,
},
["Bullet"] = {
1218076,
1218077,
},
["Refraction Module"] = {
1218084,
},
["Tempest Unleashed"] = {
1218088,
},
["KC: Supplies Destroyed [DNT]"] = {
1218095,
},
["Disapproval of the Crowd"] = {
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
["Primordial Fire"] = {
1218113,
},
["Primordial Frost"] = {
1218116,
},
["Primordial Lightning"] = {
1218118,
},
["KC: Portal Controller [DNT]"] = {
1218126,
},
["Junksaws"] = {
1218127,
1218140,
},
["Burning Candles"] = {
1218130,
1218132,
1218135,
},
["Explosive Powder"] = {
1218150,
1218151,
},
["Flaming Wreckage"] = {
1219470,
},
["\"Garbage\" Collection"] = {
1218173,
},
["Payday"] = {
1218175,
},
["[DNT] Cannister Cosmetics"] = {
1218188,
},
["Incrementing Account Data"] = {
1218192,
},
["Incrementing Character Data"] = {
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
["Metallic Crunch"] = {
1218202,
},
["Summon Bound Void Terror"] = {
1218206,
},
["[DNT] Summon Random Void Pet"] = {
1218207,
},
["Summon Bound Voidstalker"] = {
1218208,
},
["Scale Up 1"] = {
1218213,
},
["Scale Up 2"] = {
1218214,
},
["Scale Up 3"] = {
1218215,
},
["Cannister Channel"] = {
1218222,
},
["Magnetic Rampage"] = {
1218224,
1218227,
1218231,
},
["AICast [DNT]"] = {
1218228,
},
["Nexus Fracture"] = {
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
["Haywire Wattage"] = {
1218250,
},
["Nasty Sneeze"] = {
1218252,
1218261,
1218263,
1218265,
},
["Giant Punch"] = {
1218258,
},
["Immune Toy [DNT]"] = {
1218262,
},
["Tiny Punch"] = {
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
["Fel Ground"] = {
1218290,
1224000,
1231192,
},
["[DNT] Search Credit"] = {
1218292,
},
["Not Feeling Quite Right"] = {
1218294,
1218298,
},
["Prototype Auto-Advertiser"] = {
1218304,
},
["Punctured"] = {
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
["Thunderous Outrage"] = {
1218335,
1218337,
},
["[DNT] Splatball Explosion"] = {
1218339,
1218340,
},
["Upgraded Bloodtech"] = {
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
["Time Flicker"] = {
1218368,
},
["[DNT] Time Flicker"] = {
1218369,
},
["Mysterious Celerity"] = {
1296483,
},
["Choosing Weapon"] = {
1218391,
},
["Darkfuse Bazooka"] = {
1218392,
1218398,
},
["Darkfuse Shockrod"] = {
1218393,
1218399,
},
["Darkfuse Firecrackers"] = {
1218394,
1218400,
},
["Darkfuse Powershot"] = {
1218395,
1218401,
},
["Darkfuse Neckslicer"] = {
1218396,
1218402,
},
["Call Xal'atath"] = {
1218404,
1218474,
1218480,
},
["Marked as Prey"] = {
1263168,
},
["Ritual Shielding"] = {
1218407,
1259928,
},
["Repeatable Event - Dastardly Duos - Score - Kill Score, Bonus (after the fight)"] = {
1218408,
},
["[DNT] Xal'atath - Skiff"] = {
1218410,
1218475,
1218481,
},
["Throwin' Sawblade"] = {
1218413,
},
["Personal Fishing Barge"] = {
1218424,
1218425,
},
["Splendid Fireworks"] = {
1218421,
},
["Faerin  Name Change [DNT]"] = {
1218430,
},
["Joseph Name Change [DNT]"] = {
1218434,
},
["Storefront-in-a-Box"] = {
1218436,
},
["Chew Scrap"] = {
1218438,
},
["D.I.S.C.O."] = {
1218440,
1218446,
},
["Fulminous Roar"] = {
1218447,
},
["Jot Notes"] = {
1218459,
},
["Trash Heap Volley"] = {
1218461,
1218462,
},
["Server"] = {
1218465,
},
["Entertainer"] = {
1218467,
},
["Dam Depths"] = {
1218472,
1218473,
},
["Geya'rah Name Change [DNT]"] = {
1218486,
},
["Scatterbomb Canisters"] = {
1218492,
1220445,
1220446,
},
["Discharged Giga Bomb"] = {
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
["Giga Charge"] = {
1218519,
},
["[DNT] Flute!"] = {
1218520,
},
["Eligible for the Daily Bonus"] = {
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
["Weighty Variable Rod"] = {
1218526,
1218529,
1219455,
},
["Collect Gunk"] = {
1218530,
},
["[DNT] Ballista Fire"] = {
1218535,
},
["Score Stats, Bonus"] = {
1218536,
},
["Stacked Deck"] = {
1218537,
1219158,
},
["Guard Wall"] = {
1218539,
},
["Bowl"] = {
1218540,
},
["Zone Summon"] = {
1218541,
},
["Ineligible for Daily Mysterious Bonus"] = {
1218542,
},
["Channel: Shadow Void Hands while Kneeling [DNT]"] = {
1218549,
},
["Expulsion Zone"] = {
1218552,
1218557,
1219466,
1246113,
},
["Food Bowl"] = {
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
["Sureki Ballista Impact"] = {
1218561,
},
["Lassoed Necroray"] = {
1218562,
1218578,
},
["Conversation Aura: Talk/Point/Roar [DNT]"] = {
1218564,
},
["Drop Weighty Variable Rod"] = {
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
["Energy Cutter"] = {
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
["Prototype Powercoil"] = {
1218600,
1218704,
1219081,
1221324,
},
["Death's Cold Embrace"] = {
1218603,
},
["Rod of Weighty Variables"] = {
1218607,
},
["Faltering Soul"] = {
1218614,
},
["Shadow Flak"] = {
1218621,
1218633,
},
["Stage"] = {
1218622,
},
["Displacement Matrix"] = {
1227910,
},
["Fraying Soul"] = {
1218627,
},
["Remove the Barrier"] = {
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
["Explosive Adrenaline"] = {
1218713,
},
["Ensemble: Scavenged Chains of Karazhan"] = {
1218734,
},
["Posi-fied"] = {
1218999,
},
["[DNT] Pick Up Missile"] = {
1219001,
},
["Nega-fied"] = {
1219011,
},
["Apply Displayed Aura"] = {
1219015,
},
["G-99 Breakneck Passenger"] = {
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
["Arcane Sieve Movement Controller"] = {
1219032,
1219033,
},
["[Do not use]Soul Energy"] = {
1219049,
},
["Extraction Collected"] = {
1219050,
},
["[DNT] Prelaunch 02 Rift Event"] = {
1219064,
},
["[DNT] Prelaunch Skybox Changer"] = {
1219065,
},
["[DNT] Mouthpiece Visual State"] = {
1219067,
},
["Summon Myi Koo"] = {
1219070,
1228043,
},
["Abyssal Breach"] = {
1234562,
1234563,
1234811,
1234845,
},
["Cutter Summon"] = {
1219084,
},
["[Do not use]Follow my command"] = {
1219091,
},
["Plant Explosion"] = {
1219092,
},
["Throw Dumpster"] = {
1219094,
1219096,
1219097,
1219116,
},
["Darkfuse Medichopper"] = {
1219104,
1220539,
1220592,
1220641,
},
["Preemptive Maneuver"] = {
1219122,
},
["Lapbug"] = {
1219126,
},
["Ping Striders (DNT)"] = {
1219154,
},
["Bug"] = {
1219157,
},
["Eviscerating Slice"] = {
1219163,
},
["Summon Void Residue"] = {
1219167,
},
["<DNT> area trigger summon maintain"] = {
1219177,
},
["Gather 'Round"] = {
1219180,
1219181,
},
["[DNT] Ping Unit"] = {
1219186,
},
["Mi Koo Bash"] = {
1219197,
},
["Look How Cute it Is!"] = {
1219202,
1219203,
},
["Berserker Roar"] = {
1219209,
1227751,
},
["Adopt a Lapbug!"] = {
1219213,
1219214,
},
["Donate!"] = {
1219215,
},
["Donate to the Oasis!"] = {
1219216,
},
["Come to the Oasis"] = {
1219218,
},
["Come to the Oasis!"] = {
1219219,
},
["Venture Acts Up Timeline Scene"] = {
1219220,
},
["Atomize"] = {
1221110,
1226334,
1246120,
},
["Carrying Sign"] = {
1219240,
},
["Mi Koo Blocker"] = {
1219251,
},
["Obliteration Arcanocannon"] = {
1219439,
1233999,
1252407,
},
["Destroy Amp"] = {
1219271,
},
["Amp Destroyed"] = {
1219272,
},
["[DNT] Vehicle Explodes"] = {
1219276,
1219277,
},
["Experimental Plating"] = {
1219283,
1225927,
1225928,
},
["Call Cronies"] = {
1219284,
},
["DEBUG Attack Speed"] = {
1219285,
},
["CoT Stratholme Skip [DNT]"] = {
1219292,
},
["Garbagemancer's Last Resort"] = {
1219301,
1219314,
},
["Carrying Fuel Barrel"] = {
1219297,
},
["Double Pay Contract"] = {
1219298,
},
["Garbocalypse"] = {
1219299,
},
["Born of Flame"] = {
1219307,
},
["Summon Shadowguard Assassin"] = {
1219310,
1219371,
1219372,
},
["Mmm, Tacos..."] = {
1219312,
},
["[DNT] Swarm Summon"] = {
1219315,
},
["Event: Spawn Arthas"] = {
1219316,
},
["[DNT] Swarm Summon - Periodic Aura"] = {
1219317,
},
["Fate Reversal"] = {
1219323,
},
["Quest Push: Ascent of the Lich King [DNT]"] = {
1219324,
},
["Pompous Mage Add Name Override [DNT]"] = {
1219327,
},
["Summon Void Mass"] = {
1219328,
},
["Swimming [DNT]"] = {
1219332,
},
["Commercialist Disguise"] = {
1219339,
},
["[DNT] Sylvanas Shoots Bow - Missile"] = {
1219341,
},
["Ping for Assassin"] = {
1219349,
},
["Potent Mana Residue"] = {
1223313,
},
["Scrap Rockets"] = {
1219384,
1219385,
},
["Revenge of the Fish"] = {
1219391,
1219398,
},
["Fish Flop"] = {
1219395,
},
["Throw Up"] = {
1219404,
},
["Drooling Slime"] = {
1219405,
},
["Beastmaster's Bond"] = {
1219416,
1219417,
},
["Holding Kaja Pack [DNT]"] = {
1219431,
},
["Translocating"] = {
1219433,
1295815,
1296557,
1296559,
1296560,
1300515,
1300523,
},
["Highlight Evidence"] = {
1219435,
},
["Fire Starters"] = {
1219438,
1219442,
1219445,
1219447,
1219448,
},
["Manifest Matrices"] = {
1219449,
},
["Get Outta Here!"] = {
1219452,
1220604,
},
["Holding Potion [DNT]"] = {
1219453,
},
["[DNT] Dismount Jump Charge"] = {
1219456,
},
["Chef's Special"] = {
1219458,
},
["KCtP: Arrive at Arathi [DNT]"] = {
1219460,
},
["Cosmetic - Sleep Zzz (Breath)"] = {
1219463,
},
["Repeatable Event - Dastardly Duos - Zeppelin Sign"] = {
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
["Rift Claws"] = {
1219535,
},
["[DNT]Disapproval of the Crowd"] = {
1219489,
1219490,
},
["Drink Ooze"] = {
1219497,
},
["VFX"] = {
1259912,
1264103,
},
["Weapons Visual [DNT]"] = {
1219498,
},
["Cancel Tour Conversation"] = {
1219502,
},
["Shadow Shape"] = {
1219514,
},
["Revolution Waiver [DNT]"] = {
1219525,
},
["Impressed"] = {
1219527,
},
["[DNT]Chromatic Dragon Sleep Aura"] = {
1219530,
},
["Eradicating Salvo"] = {
1219531,
1219605,
1219607,
1229387,
1229761,
1229762,
1249211,
},
["Binding Javelin"] = {
1219536,
1220691,
1234857,
1234860,
1236126,
1236130,
},
["Warp Strike"] = {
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
["ReverseCast: Challenge"] = {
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
["Corporealize"] = {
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
["Inkbound Codex Trail"] = {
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
["Abyssal Backhand"] = {
1219598,
1219599,
},
["Enlarged by Ve'nari"] = {
1219606,
1219610,
1219615,
1219625,
},
["Emergency Exit Button"] = {
1219608,
},
["Hook Yank"] = {
1219612,
1251320,
},
["11.2.9 - Housing Endeavors - Gather Dragon Isles - (JKM)"] = {
1219619,
},
["Spellbook Companion"] = {
1219629,
1303857,
},
["[DNT] Summon Broodlings"] = {
1219635,
},
["[DNT] Send Event: Q04a+b Accepted"] = {
1219644,
},
["Backhand Target"] = {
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
["Port to Camp"] = {
1219666,
},
["[DNT] AICast - Stabilizing"] = {
1219668,
},
["Off Course"] = {
1219672,
},
["Summon Lash'ir [DNT]"] = {
1219677,
},
["Kaja'might"] = {
1219679,
},
["Maintain Summon: Lash'ir [DNT]"] = {
1219681,
},
["[DNT] Delayed Zone Aura Updater"] = {
1219683,
},
["Hubris"] = {
1219685,
1219690,
},
["Keystone Legend Attained"] = {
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
["Under Her Power"] = {
1219699,
},
["Exit Phase Diving"] = {
1250247,
1250255,
1257664,
1257665,
},
["Port to Camp (visual on porter)"] = {
1219702,
},
["Launch Arthas"] = {
1219709,
1285801,
},
["Charged Lightning"] = {
1219712,
},
["Repeatable Event - Dastardly Duos - Port to Camp (prompt)"] = {
1219714,
},
["Unarmed Attack"] = {
1219715,
1248474,
},
["Head-On Collision"] = {
1219717,
},
["Azure Celerity"] = {
1219723,
},
["Seeking..."] = {
1219725,
},
["Om Custodian"] = {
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
["Void Fall"] = {
1219746,
},
["[DNT] Scattered Rubbish"] = {
1219750,
1219765,
},
["Tim's Test Aoe Spell"] = {
1220373,
},
["Distracting"] = {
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
["Crystaline Backhand"] = {
1220379,
1227542,
},
["[DNT] Energy"] = {
1220385,
1228866,
1230196,
1305046,
},
["Chaotic Revelation"] = {
1220389,
},
["Hot Co'latea"] = {
1220391,
},
["Shattering Backhand"] = {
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
["Turbo-Charged"] = {
1220413,
1220871,
},
["Cosmetic - Frozen Anim Book Read, top only"] = {
1220414,
},
["Turbo-Actuation"] = {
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
["Void Meteor"] = {
1220484,
},
["Overcharged Assault"] = {
1220482,
},
["Protocol: Purge"] = {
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
["Cartel Xy Plunderer"] = {
1220493,
},
["Erupting Edifice"] = {
1220494,
1220500,
},
["Cancel Ironforge Bubbles"] = {
1220495,
},
["Cancel Orgrimmar Bubbles"] = {
1220504,
},
["Screaming Brutality"] = {
1220506,
},
["Abyssal Yeet!"] = {
1220508,
1220644,
},
["Spellbook Death Replacement (DNT)"] = {
1220509,
},
["[DNT] Quest - Delay Aura"] = {
1220522,
},
["More Black Blood Timeline Scene"] = {
1220527,
},
["[DNT] Z2 Quest Accept"] = {
1220528,
},
["[DNT] Timer - Pause Aura"] = {
1220530,
},
["One Too Many"] = {
1220531,
1220590,
},
["Unstable Cluster Bomb"] = {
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
["Gorged with Strife"] = {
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
["Challenge Torentia"] = {
1220583,
},
["To Burning Steppes"] = {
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
["Consume Sigil"] = {
1220609,
1220766,
},
["Bronze Power"] = {
1220615,
},
["Took Potion"] = {
1220616,
},
["[DNT] Torentia Key Cosmetic"] = {
1220619,
},
["Bottle of Invisibility"] = {
1234058,
},
["Consume Torentia's Sigil"] = {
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
["Identity Scan"] = {
1220636,
1220709,
1223908,
},
["Identity Clone"] = {
1220639,
},
["Void Frayed"] = {
1220640,
},
["Resilient Keystones"] = {
1220643,
},
["Marked For \"Recycling\""] = {
1220648,
},
["Horrific Sand of Time"] = {
1220660,
},
["Horrific Sands of Time"] = {
1220661,
1220690,
1232931,
},
["Corrupt Allegiance"] = {
1220663,
},
["Overcharged Slam"] = {
1220664,
1220665,
},
["[DNT] Cosmetic Weapon Enchant"] = {
1220676,
},
["Took Ordered Food"] = {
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
["Overpowered Barrier"] = {
1220739,
},
["The Recycler"] = {
1220752,
1221313,
},
["Bear Equipped"] = {
1220753,
},
["Take-Home Torq"] = {
1220760,
},
["[DNT] Cool Move"] = {
1220762,
1232022,
},
["Take-Home Flarendo"] = {
1220767,
},
["RP Chat Bubble on Gazlowe MBB"] = {
1220771,
},
["Summon Fel Lord"] = {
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
["Socially Expected Tip Chest"] = {
1220786,
},
["Generous Tip Chest"] = {
1220787,
},
["Extravagant Tip Chest"] = {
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
["Awaiting"] = {
1220847,
},
["Purpled"] = {
1220849,
},
["Greened"] = {
1220851,
},
["Act 2 - Q08 - Cancel Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220852,
},
["Hungry Trashmite"] = {
1220857,
},
["Clear Player Appearance"] = {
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
["C.H.E.T.T."] = {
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
["Leaping Slash"] = {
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
["Tremorshards"] = {
1221008,
},
["Soul-Scribe Stay Awhile Heard [DNT]"] = {
1221011,
},
["Tremorshard"] = {
1221014,
},
["Channel: Arcane Beam to Target"] = {
1221015,
1252706,
1270441,
},
["Channel: Capture Shadow with Arcane"] = {
1221018,
1239085,
},
["Channel: Infuse Area With Arcane"] = {
1221023,
},
["Captured Ethereal Prison"] = {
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
["Kaja'6 Pack Outage"] = {
1221059,
},
["Act 2 - Q08 - Arator - Spawn E - Ready2H State w/Observer Condition [DNT]"] = {
1221062,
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
["Gossip Confirm Conversation"] = {
1221077,
},
["X-TREME Transit System"] = {
1221078,
1221102,
1221138,
},
["Seduce"] = {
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
["Lintel Sprocket Dismount"] = {
1221112,
},
["Beefy Burger"] = {
1221113,
},
["\"Challenging\" Shrimpy Fish"] = {
1221114,
},
["11.1.5 Repeatable Event - Dastardly Duos - Eat Food 3 (Hot Dog)"] = {
1221115,
},
["Hearty Haunch"] = {
1221116,
},
["Cake from a Fan"] = {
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
["Take Horseshoe"] = {
1221153,
1221157,
1221158,
1221159,
},
["Whirling Sand"] = {
1221161,
1221164,
1221165,
},
["Lintel Sprocket Callouts"] = {
1221175,
},
["Cursed Horseshoe"] = {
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
["Seasonal Dungeon"] = {
1221188,
},
["Repeatable Event - Dastardly Duos - Score - During Fight"] = {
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
["Zo'kita Safety Gear"] = {
1221271,
1221273,
},
["[DNT] Get Ready"] = {
1221203,
1221204,
},
["Midnight Scaling Aura"] = {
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
["Activating Mr. DELVER"] = {
1221220,
},
["You Monster..."] = {
1221232,
},
["The Weaver"] = {
1221233,
1238123,
1259730,
},
["The General"] = {
1221234,
1238125,
1259734,
},
["The Vizier"] = {
1221235,
1238126,
1259735,
},
["Undermine World Quest"] = {
1221239,
},
["Storm Lunge"] = {
1221241,
1221242,
1221246,
1221247,
1221258,
},
["Forging Shield"] = {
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
["Undermine Explorer"] = {
1221265,
},
["Stink"] = {
1221268,
},
["World Bosses"] = {
1221269,
},
["Pick Zo'Kita Fruit"] = {
1221279,
},
["Repeatable Event - Dastardly Duos - Score - After Fight, Bonus"] = {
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
["Aloft Anklets"] = {
1221308,
},
["Flying High [DNT]"] = {
1221310,
},
["Trigger Screw Visual (DNT)"] = {
1221311,
},
["Bioprint I"] = {
1221350,
1221397,
1221398,
},
["Electric Missile [DNT]"] = {
1221351,
},
["Channel: Void Beam to Target"] = {
1221352,
1237344,
1245876,
1253987,
1258135,
},
["Recently Washed"] = {
1221374,
},
["Gallagio-licensed Token"] = {
1221381,
},
["[DNT] Undermine Countdown Widget"] = {
1221387,
},
["Bioprint II"] = {
1221399,
1221400,
},
["Voidcaller's Bond"] = {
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
["Cheesed to Meet You?"] = {
1221472,
},
["[DNT] Feed Rat"] = {
1221473,
},
["Phantom Step"] = {
1221474,
1221475,
},
["K'areshi Surge"] = {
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
["Fel-Singed"] = {
1221490,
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
["Talebound Player Aura"] = {
1221512,
},
["[DNT] Drop Loot"] = {
1221513,
1235849,
},
["Drink Up!"] = {
1221516,
},
["Gender Fluid"] = {
1221521,
},
["On Hob"] = {
1221522,
},
["[DNT] Q04a + b Accepted - Send Event"] = {
1221523,
},
["Rat Mode"] = {
1221524,
},
["Cosmetic Aura [DNT]"] = {
1221525,
},
["Smelt"] = {
1221530,
},
["Erratic Ritual"] = {
1244414,
1244415,
1291762,
1291763,
},
["[DNT] Voluntary Barge Exit"] = {
1221537,
},
["[DNT] Create Shirt"] = {
1221538,
},
["Scrubbing Floor (w/ brush + bubbles) (Elf)"] = {
1221539,
1303850,
},
["Bad Sludge"] = {
1221543,
},
["Despawn Timer [DNT]"] = {
1221545,
},
["Soul Strafe"] = {
1221556,
1221558,
1236385,
},
["Black Blood Hold [DNT]"] = {
1221557,
},
["Soul Ravel"] = {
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
["Infinite Vigor"] = {
1221613,
1250231,
},
["[DNT] Ready for Clone"] = {
1221616,
},
["Awaken Fungi"] = {
1221622,
1221758,
1300035,
},
["Shroomling"] = {
1221639,
},
["Presenting Evidence"] = {
1221643,
},
["Alleria Shoot [DNT]"] = {
1221663,
},
["[DNT] Spawn FX"] = {
1221673,
},
["Hunter's Leap"] = {
1221676,
},
["Lightspire Spear"] = {
1221677,
1221678,
1221692,
},
["Farstalker's Leap"] = {
1221679,
1229369,
},
["[DNT] Visual - Projection"] = {
1221681,
},
["Present Evidence"] = {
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
["Repairing Transmogrifier"] = {
1221719,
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
["Cutie Petootie"] = {
1221768,
},
["Crate Drop Down"] = {
1221775,
},
["Putrid Fist"] = {
1221781,
1222289,
},
["Bursting Pustules"] = {
1221787,
1281443,
},
["Sun-Blessed Arbalist"] = {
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
["Repeatable Event - Dastardly Duos - Confirm Start Countdown"] = {
1221842,
},
["Repeatable Event - Dastardly Duos - Start Countdown"] = {
1221846,
},
["Take Saddle"] = {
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
["Take Bag"] = {
1221879,
},
["Tattered Wolf Rider Gear"] = {
1221899,
},
["Void Boost"] = {
1221908,
},
["Investigate Rug"] = {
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
["Bursting Shroom"] = {
1286106,
},
["Sporebounce"] = {
1222006,
1222037,
},
["Cosmic Spike"] = {
1222085,
},
["Festering Vines"] = {
1222091,
},
["Nether Dash"] = {
1222098,
1222100,
1222105,
1241224,
1241355,
1296901,
1298673,
},
["Rainbow Tornado"] = {
1222126,
1222128,
1222131,
1222133,
1222152,
},
["Horde Housing District Wildlife Sleep"] = {
1222146,
},
["Logic"] = {
1222154,
},
["Horde Housing District Wildlife Eat"] = {
1222156,
},
["Horde Housing District Wildlife Work"] = {
1222157,
},
["Test Vignette Flash"] = {
1222170,
},
["[DNT] See Sky Rings"] = {
1222174,
},
["[DNT] No Sky Rings"] = {
1222175,
},
["Partaking in Free Food"] = {
1222178,
},
["Check Bind (DNT)"] = {
1222186,
},
["Prod"] = {
1222210,
},
["Devourer's Ire"] = {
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
["Sporadic Growth"] = {
1222264,
1222279,
1295050,
},
["Wild Bond"] = {
1222265,
},
["[DNT] Visual Hit React"] = {
1222267,
},
["Honk the Horn!"] = {
1222275,
1223284,
1223285,
1223287,
1223288,
1223289,
},
["Sporecloud"] = {
1222286,
1243167,
1243169,
1263307,
},
["Fungal Ritual"] = {
1222311,
},
["<DNT> Delay T15"] = {
1222340,
},
["Rotten Smash"] = {
1222352,
1222368,
},
["Refurbished Rocket Glider"] = {
1222358,
},
["Cancel Stormwind TP (DNT)"] = {
1222359,
},
["Check Mount (DNT)"] = {
1222363,
1248597,
},
["Provoke Creeper"] = {
1222371,
1222519,
},
["Take a Breather!"] = {
1222380,
1222381,
1222745,
},
["Idle: Ready1H"] = {
1222384,
},
["Shipping & Handling: Time Trial"] = {
1222388,
},
["Shipping & Handling: Job Streak"] = {
1222389,
},
["Head Honcho: Mug'Zee"] = {
1222408,
1225932,
},
["Fungus"] = {
1222409,
},
["Infested Spit"] = {
1222470,
},
["Success Heal [DNT]"] = {
1222489,
},
["Leaking Fluid"] = {
1222510,
1222514,
},
["Paint Parry"] = {
1222534,
},
["Tendril Slap"] = {
1222539,
},
["Cosmetic - Chef Hat (Cockroach) [DNT]"] = {
1222544,
},
["Boom Shrooms"] = {
1222566,
1222586,
1222594,
},
["NEW Goblin Hot Potato"] = {
1222622,
},
["Boom Shroom"] = {
1222661,
},
["[DNT] Broker Portal Closed"] = {
1222656,
},
["Cross Fertilization"] = {
1222684,
},
["Toxic Aura"] = {
1222693,
1247420,
1247423,
},
["Murderous Frenzy"] = {
1222698,
},
["Fungal Thrashing"] = {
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
["Void Cascade"] = {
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
["Frenzied Swings"] = {
1222827,
1222828,
},
["Disposable Hamburger"] = {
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
["RP Scene 0013 War Tank Destroyed"] = {
1222869,
},
["RP Scene 0013 War Tank Jump"] = {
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
["Voidlust"] = {
1222927,
},
["Sea's Bounty"] = {
1222913,
},
["Depleted Voidlust"] = {
1222915,
},
["Grabbed Rat"] = {
1222916,
1222917,
1222918,
1222919,
1222920,
},
["Ineffable Voidlust"] = {
1222921,
},
["Emboldened Voidlust"] = {
1222926,
},
["Aether Fragment"] = {
1222947,
},
["[DNT] Go Home"] = {
1222956,
1224953,
},
["Set Helm 01"] = {
1222973,
},
["Green Murloc Disguise"] = {
1222978,
},
["Grey Fox Disguise"] = {
1222979,
},
["Grey Shark Disguise"] = {
1222980,
},
["<DNT> Random Line"] = {
1223003,
},
["[DNT] Set Energy & Run Replacement"] = {
1223005,
},
["Burrowing Eruption"] = {
1223006,
1226289,
1227777,
1227779,
},
["Port to Camp (from Dome)"] = {
1223011,
},
["Aerial Dive"] = {
1223012,
1223013,
1326525,
1326531,
},
["Overload Infused Herb"] = {
1223014,
},
["Idle: ReadyFL"] = {
1223015,
},
["Generic: Dest Knockback - Heavy"] = {
1223017,
},
["Single Charge Seismic Leap Piston"] = {
1223018,
},
["Wicked Assault"] = {
1223027,
1223029,
},
["[DNT] Cancel Conversation!"] = {
1223028,
},
["[DNT] Broker Portal Open"] = {
1223035,
},
["Void Shielded K'arroc"] = {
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
["Detailed Schematics"] = {
1223055,
},
["Arcane Turbine"] = {
1223056,
1232673,
},
["[DNT] Terminas Void Grab"] = {
1223057,
},
["Street Lantern"] = {
1223058,
},
["[DNT] Arena Phase Transition - IN - Alleria"] = {
1223059,
},
["Boomball Putter"] = {
1223060,
},
["[DNT] Arena Phase Transition - IN - Alleria - Jump Charge 02"] = {
1223061,
},
["[DNT] Phase Transition - Pt 04 - Knockback from Vehicle"] = {
1223063,
},
["Clock Out"] = {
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
["Summon Nemesis"] = {
1223092,
1223094,
1223107,
},
["Bomb Run"] = {
1223093,
},
["Shattering Tantrum"] = {
1223096,
1225203,
},
["Tranquility Bloom"] = {
1223099,
1223101,
},
["Sanguithorn"] = {
1223104,
1223135,
},
["[DNT] Bomb Explosion"] = {
1223105,
1253985,
},
["Azeroot"] = {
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
["Argentleaf"] = {
1223129,
1223138,
},
["Strom'kar's Might"] = {
1223131,
},
["Mana Lily"] = {
1223132,
1223139,
},
["Overload Golem"] = {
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
["Lush Herbs"] = {
1223140,
},
["Lush Argentleaf"] = {
1223146,
},
["Lush Tranquility Bloom"] = {
1223148,
},
["Lush Mana Lily"] = {
1223149,
},
["Lush Azeroot"] = {
1223150,
},
["Lush Sanguithorn"] = {
1223151,
},
["Entropic Miasma"] = {
1223160,
},
["Godly Rage"] = {
1223161,
},
["Ram Racing Vehicle [DNT]"] = {
1223162,
},
["Void Charge"] = {
1223164,
},
["Go Long"] = {
1223170,
1248358,
},
["Guile"] = {
1285692,
},
["Faceless Mask of the Nemesis"] = {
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
["Encroaching Oblivion"] = {
1223196,
1235042,
1239650,
},
["Void Sting"] = {
1223205,
1223206,
},
["Entropic Conjunction"] = {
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
["Haywire Energy Pulse"] = {
1223219,
},
["Arcane Gash"] = {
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
["Haywire Explosion"] = {
1223238,
},
["Escalating Corruption"] = {
1223261,
1223290,
1227032,
},
["Unbridled Fury of the Earth-Warder"] = {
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
["Loud and Clear"] = {
1223292,
},
["Gravitic Orbs"] = {
1223298,
1263982,
},
["Rip Piping"] = {
1223302,
},
["Time Out!"] = {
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
["Electrostatic Wager"] = {
1223332,
1223410,
},
["[DNT] Clear Void Power Auras"] = {
1223333,
},
["[DNT] Q04b - Ping Captive"] = {
1223338,
},
["On a Hawkstrider"] = {
1223345,
},
["Cancel Hawkstrider"] = {
1223346,
},
["[DNT] Terminas Trap - Jump - NPCs"] = {
1223356,
},
["Bot Follow"] = {
1223359,
},
["Override Hemet's Look [DNT]"] = {
1223361,
},
["Failsafe"] = {
1223362,
},
["[DNT] Goo Aura"] = {
1223365,
1266295,
},
["Applying Failsafe"] = {
1223378,
1223449,
1223509,
},
["[DNT] Energy to 100"] = {
1223392,
1252214,
},
["Lightbloom Activation"] = {
1223400,
1282188,
},
["Enter Battle of the Bridge"] = {
1223409,
},
["Overwhelming Void"] = {
1232957,
1242134,
1284468,
},
["Carry Shipment"] = {
1223428,
},
["Q02a/b - Quest Accept Conversation [DNT]"] = {
1223429,
1235812,
},
["Leave Battle of the Bridge"] = {
1223434,
},
["Searching Junk"] = {
1223435,
1223438,
},
["Finish Battle of the Bridge"] = {
1223439,
},
["[DNT] Light Orb Visual"] = {
1223447,
},
["Ethereal Guard"] = {
1223453,
},
["Treatise of the Council's Wisdom"] = {
1223472,
1223473,
},
["Column A Aura"] = {
1223483,
},
["Column B Aura"] = {
1223484,
},
["Column C Aura"] = {
1223485,
},
["Column D Aura"] = {
1223486,
},
["Column E Aura"] = {
1223489,
},
["Column F Aura"] = {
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
["Torchbearer"] = {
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
["Destabilized Void"] = {
1223623,
},
["Felstone"] = {
1223536,
1223537,
},
["[DNT] Kill Torentia"] = {
1223550,
},
["[DNT] Void Dissolve In - Quick"] = {
1223552,
},
["Exquisite Painting"] = {
1223553,
1223554,
},
["Shhhh!"] = {
1223557,
1270750,
1270762,
1270763,
},
["Heartstop Dagger"] = {
1223562,
},
["Felwyrm Egg"] = {
1223570,
1223571,
},
["Portal to the Atrium"] = {
1223572,
},
["Kill Credit: Arrive at Sanctum of Light [DNT]"] = {
1223591,
},
["Fallen Food"] = {
1223593,
},
["Skrog Tooth"] = {
1223601,
1223603,
},
["[DNT] Egg Explosion"] = {
1223605,
},
["Ethereal Exhaustion"] = {
1223611,
},
["Ethereal Barrier"] = {
1223612,
1226567,
1226569,
},
["Ethereal Barricade"] = {
1223614,
},
["Drop and Roll"] = {
1223626,
},
["Summon Circle"] = {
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
["Synaptic Nexus"] = {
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
["Strange Creatures"] = {
1223678,
},
["Recently Petted"] = {
1223681,
1311821,
},
["Torentia's Ambition"] = {
1223685,
},
["Severum's Hunger"] = {
1223686,
},
["Loved but Escaped"] = {
1223693,
},
["Forced Sunburst"] = {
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
["Interacted with Console"] = {
1223729,
},
["Explosive Barrels"] = {
1223744,
},
["Goblin Problems"] = {
1223745,
},
["[DNT]Battle Shout"] = {
1223752,
},
["[DNT]Thunder Clap"] = {
1223754,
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
["Luring the Snakes"] = {
1223820,
},
["[DNT] Celestial Barrage Cooldown"] = {
1223821,
1223825,
1223826,
1223827,
},
["Triplicate"] = {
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
["Sign of Azeroth"] = {
1223878,
},
["Wild Perception"] = {
1223879,
1225704,
},
["[DNT] Quest - Push Quest/Scenario"] = {
1223895,
1242697,
1242874,
1243537,
},
["Traits"] = {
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
["Carrying Radiant Remnants"] = {
1223938,
},
["Cosmetic Aura: Necromancy [DNT]"] = {
1223941,
},
["Phase Feast"] = {
1223942,
1223943,
1223944,
1223949,
1223970,
},
["Repeatable Event - Dastardly Duos - Vinnie Option - Famous"] = {
1223947,
},
["Channel: Show-Off (Necromancy) [DNT]"] = {
1223951,
},
["[DNT] The Apothecary Area Trigger Visuals"] = {
1223956,
},
["Cosmic Sting"] = {
1223961,
},
["[DNT] Crystal Catch"] = {
1223962,
},
["Drop Radiant Remnants"] = {
1223964,
},
["[DNT] RESET - Quests/Auras"] = {
1223966,
1242885,
1243539,
},
["Watered"] = {
1223971,
},
["Q09a/b - Quest Accept Conversation [DNT]"] = {
1223972,
},
["Repeatable Event - Dastardly Duos - Powerup - Cheery Bomb - Near Famous"] = {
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
["Out of Time"] = {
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
["Repeatable Event - Dastardly Duos - Vinnie Option - Duo Darling"] = {
1224008,
},
["[DNT]Spawn H loop 4"] = {
1224022,
},
["Repeatable Event - Dastardly Duos - Vinnie Option - Duo Darling, Underdog"] = {
1224023,
},
["Mystic Lash"] = {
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
["Magic Watering Can"] = {
1224045,
},
["Magic Watering"] = {
1224047,
1303849,
},
["Deactivating Console"] = {
1224049,
},
["Sabotaging Condenser"] = {
1224052,
},
["Overloaded Void"] = {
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
["Radiant Rejuvenation"] = {
1224063,
},
["Glyph of the Strix"] = {
1224066,
1234337,
},
["BFA Timewalking Marker"] = {
1224077,
1224084,
},
["Repeatable Event - Dastardly Duos - Achievement Progress - Connections"] = {
1224085,
},
["Void Secretions"] = {
1224088,
1224095,
1224100,
1253851,
},
["(DNT) Ride M'arla"] = {
1224091,
1224092,
},
["Shrapnel Round"] = {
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
["Dispel Disguises"] = {
1224106,
},
["Close Wall"] = {
1224109,
},
["Lane Visual A"] = {
1224117,
},
["Embedded Coal"] = {
1224119,
},
["Repeatable Event - Dastardly Duos - Prop - Connections Gift"] = {
1224121,
},
["Astral Grasp"] = {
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
["Overriding"] = {
1224291,
},
["Ethereal Airship: Wings 01 - Canister"] = {
1224293,
},
["Ethereal Airship: Back 01 - Energy Thrusters"] = {
1224294,
},
["Ethereal Airship: Front 01 - Emitter"] = {
1224295,
},
["[DNT] Target Num"] = {
1224297,
},
["Ethereal Airship: Top 01 - Quad Glider"] = {
1224298,
},
["Q11a - Quest Interaction Teleport Visual - Comfy Snake Bed [DNT]"] = {
1224308,
},
["Performance Special"] = {
1224309,
},
["Q11a - Quest Interaction Teleport Visual - Extra Cushiony Moss [DNT]"] = {
1224310,
},
["Q11a - Quest Interaction Teleport Visual - Cozy Heat Lamp [DNT]"] = {
1224311,
},
["Entertained"] = {
1224312,
},
["[DNT] Dungeon Complete"] = {
1224318,
},
["Ethereal Airship: Body Color 01 - Void"] = {
1224319,
},
["Tales of Valor"] = {
1224321,
},
["Q11a - Ready to Turn In Flavor Event 01 [DNT]"] = {
1224325,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Ember [DNT]"] = {
1224327,
},
["Refulgent Whetstone"] = {
1230758,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Scarlet [DNT]"] = {
1224329,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Madame Noodles [DNT]"] = {
1224330,
},
["Refulgent Weightstone"] = {
1230759,
},
["Refulgent Razorstone"] = {
1230760,
},
["Refulgent Repair Hammer"] = {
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
["Light Beam"] = {
1224345,
1233876,
},
["[DNT] Fishing Rod"] = {
1224348,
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
["Void Gate"] = {
1224394,
1224395,
1224538,
1226313,
1226324,
1283270,
1283275,
1283328,
1283329,
},
["Pyrotechnics Spray"] = {
1224450,
},
["Vial Toss"] = {
1224411,
1224412,
1224548,
1226530,
},
["Calling to Dinner"] = {
1224416,
},
["0.0 - Onboarding Training Spell - Spell Visuals - Book in hand (DAS)"] = {
1224418,
},
["Rescued Civilian"] = {
1224423,
},
["Clearing Debris"] = {
1224424,
1224425,
1224426,
},
["Throw Gravity Bomb"] = {
1224433,
},
["[DNT] Burrow - Combat Leave Leash"] = {
1224435,
1224436,
1224437,
1224438,
},
["Silvermoon Patron"] = {
1224441,
1224442,
},
["Bar"] = {
1224448,
1224461,
},
["Shadowalker's Aegis"] = {
1227803,
},
["[Do not use]Void Corrosion"] = {
1224460,
},
["One of the Devout"] = {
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
["Summon Rescued Civilian"] = {
1224473,
1224485,
1224487,
},
["Summon Scared Citizen"] = {
1224475,
1224484,
1224486,
},
["Radiant Inspiration"] = {
1224480,
},
["Summon Scared Civilian"] = {
1224488,
},
["Summon Rescued Citizen"] = {
1224489,
},
["Repeatable Event - Dastardly Duos - Sky Dive"] = {
1224491,
},
["Repeatable Event - Dastardly Duos - Sky Dive, Launch"] = {
1224493,
},
["Sky Dive"] = {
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
["Repeatable Event - Dastardly Duos - Sky Dive, Land"] = {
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
["Terminas' Dominion"] = {
1224533,
},
["Faceless Mask of Vengeance"] = {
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
["Void Resonance"] = {
1224544,
1242018,
1242021,
},
["Tick Feast"] = {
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
["Festering Lightbloom Roots"] = {
1224562,
},
["[DNT] Conversation: The Dragon Isles Awaits"] = {
1224573,
},
["[DNT] Deadly Lunge"] = {
1224582,
1224601,
},
["Phase Locked"] = {
1224584,
1242978,
},
["Light's Strangulation"] = {
1224603,
},
["[DNT] Housing - On or Near Road"] = {
1224654,
},
["[DNT]9.0 Dungeon - Theater of Pain - Lich Boss - Door Visual - ML"] = {
1224655,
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
["Summon Sunwell Dragonhawk"] = {
1224696,
1224705,
},
["Breath Meter"] = {
1271620,
},
["[DNT] Carry Slop Bucket"] = {
1224710,
},
["[DNT] Carry Empty Water Bucket"] = {
1224711,
},
["Purging Smash"] = {
1224719,
},
["Shatter Wall"] = {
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
["Protected Core"] = {
1231234,
},
["[DNT] Fishkeeping"] = {
1224739,
},
["Sunwell Dragonhawk"] = {
1224751,
},
["King's Thrall"] = {
1249240,
},
["Summon Void Hole"] = {
1224768,
1224772,
},
["[DNT] Holding Pitchfork"] = {
1224769,
1224770,
},
["Void Hole Fishing"] = {
1224771,
},
["Oceanic Vortex"] = {
1303632,
},
["Spiraling Light"] = {
1224774,
},
["[DNT] Berserker Collar"] = {
1224779,
},
["Summon Clone Ping"] = {
1224786,
},
["Conquer"] = {
1224791,
1232503,
1233491,
},
["Nexus-King's Vigil"] = {
1224792,
1234816,
1234948,
1250899,
},
["Whispers of Fate"] = {
1224823,
},
["Order Being Taken"] = {
1224805,
},
["Vanquish"] = {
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
["Behead"] = {
1224827,
1224828,
1224855,
1224857,
1224858,
1224859,
1224860,
1224862,
1224864,
1225055,
1225056,
1225057,
1225058,
1225059,
1225060,
1228364,
1239101,
1239109,
1247216,
},
["Void-Touched Fragment"] = {
1224918,
},
["Crystallized[NOT USED]"] = {
1224861,
},
["Five Star Review!"] = {
1224863,
},
["Fatebound"] = {
1245141,
},
["[DNT] Q01 - Stay Awhile RP Chat Bubble"] = {
1224869,
},
["Soulbreaker's Sigil"] = {
1225151,
},
["Carry Wood VFX [TEMP]"] = {
1224871,
1224873,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead06)"] = {
1224872,
},
["Phase Diving Puzzle - Start"] = {
1224875,
},
["Lightfused Herbs"] = {
1224877,
},
["Primal Herbs"] = {
1224878,
},
["Wild Herbs"] = {
1224879,
},
["Void Herbs"] = {
1224880,
},
["Lightfused Argentleaf"] = {
1224882,
},
["Lightfused Tranquility Bloom"] = {
1224883,
},
["Lightfused Mana Lily"] = {
1224884,
},
["Lightfused Azeroot"] = {
1224885,
},
["Lightfused Sanguithorn"] = {
1224886,
},
["Primal Argentleaf"] = {
1224887,
},
["Primal Tranquility Bloom"] = {
1224888,
},
["Primal Mana Lily"] = {
1224889,
},
["Primal Azeroot"] = {
1224890,
},
["Primal Sanguithorn"] = {
1224891,
},
["Wild Argentleaf"] = {
1224892,
},
["Wild Tranquility Bloom"] = {
1224893,
},
["Wild Mana Lily"] = {
1224894,
},
["Wild Azeroot"] = {
1224895,
},
["Wild Sanguithorn"] = {
1224896,
},
["Voidbound Argentleaf"] = {
1224897,
},
["Voidbound Tranquility Bloom"] = {
1224898,
},
["Voidbound Mana Lily"] = {
1224899,
},
["Voidbound Azeroot"] = {
1224900,
},
["Voidbound Sanguithorn"] = {
1224901,
},
["Suppression Zone"] = {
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
["Cosmic Flight"] = {
1224969,
1224971,
},
["Fancy Coffee"] = {
1224976,
},
["Q11a - Quest Interaction Teleport Visual - Fragrant Dreaming Glory [DNT]"] = {
1224997,
},
["Ethereal Shards"] = {
1225054,
1225078,
},
["Heaving Heroics"] = {
1225018,
},
["[DNT] Severum's Hunger"] = {
1225019,
1225021,
},
["Tribute"] = {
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
["Portal to the Oasis"] = {
1225104,
},
["DNT  Podium Vehicle Rec"] = {
1225111,
},
["Stasis Mine"] = {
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
["Overload Lightfused Herb"] = {
1225128,
},
["[DNT] Exit Vehicle - Voluntary"] = {
1225129,
},
["[DNT] Exit Vehicle"] = {
1225134,
1253610,
},
["Overload Primal Herb"] = {
1225137,
},
["Healing Heave"] = {
1225138,
},
["Overload Voidbound Herb"] = {
1225144,
},
["Overload Wild Herb"] = {
1225150,
},
["Stomp on Vial"] = {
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
["Ceremonial Dagger"] = {
1225174,
},
["Repeatable Event - Dastardly Duos - Podium - bunny"] = {
1225165,
},
["[DNT] Res Spell"] = {
1225178,
},
["Thalassian Phoenix Tail"] = {
1225182,
},
["Foundation 6 Repeatable Completed"] = {
1225188,
},
["Foundation 2 Repeatable Completed"] = {
1225189,
},
["Foundation 3 Repeatable Completed"] = {
1225190,
},
["Foundation 4 Repeatable Completed"] = {
1225191,
},
["Foundation 1 Repeatable Completed"] = {
1225192,
},
["Wave of Silence"] = {
1244569,
1244570,
},
["Foundation 5 Repeatable Completed"] = {
1225194,
},
["[DNT] Heal Injured Arathi"] = {
1225195,
},
["Foundation 7 Repeatable Completed"] = {
1225197,
},
["[DNT] Player AreaTrigger"] = {
1225202,
},
["Dread of the Unknown"] = {
1235815,
},
["Phase 3 Gate"] = {
1225224,
},
["Prey [DNT]"] = {
1225229,
1229225,
1231697,
},
["Wyrmfish"] = {
1225244,
},
["Sin'dorei Swarmer"] = {
1225245,
1225259,
},
["Blood Hunter"] = {
1225246,
1225274,
},
["Twisted Tetra"] = {
1225247,
1225280,
},
["Sunwell Fish"] = {
1225248,
1225278,
},
["Lucky Loa"] = {
1225249,
1225284,
},
["Hollow Grouper"] = {
1225250,
1225267,
},
["Tender Lumifin"] = {
1225251,
1225281,
},
["Warping Wise"] = {
1225252,
1225279,
1235208,
1235210,
},
["Fungalskin Pike"] = {
1225253,
1225276,
},
["Null Voidfish"] = {
1225254,
1225268,
},
["Shimmer Spinefish"] = {
1225255,
1225272,
},
["Wiggle Puffer"] = {
1225256,
},
["Restored Songfish"] = {
1225257,
1225277,
},
["Ominous Octopus"] = {
1225258,
1225273,
},
["Bloomtail Minnow"] = {
1225260,
1225266,
},
["Shimmersiren"] = {
1225261,
1225271,
},
["Gore Guppy"] = {
1225262,
1225275,
},
["Lynxfish"] = {
1225263,
1225270,
},
["Eversong Trout"] = {
1225264,
1225283,
},
["Root Crab"] = {
1225269,
},
["Arcane Wyrmfish"] = {
1225282,
},
["Loyal Customer"] = {
1225298,
1225299,
1225300,
},
["Fast Food"] = {
1225301,
1225543,
},
["[DNT] Challenge Torentia Area Trigger"] = {
1225302,
},
["Void Charge Knockback"] = {
1225307,
},
["Galactic Smash"] = {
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
1248128,
1248132,
1248210,
},
["[DNT] Webbed State"] = {
1225320,
},
["Eversong Woods"] = {
1225322,
},
["[DNT] Remove Web"] = {
1225324,
},
["Zul'Aman"] = {
1225335,
},
["Voidstorm"] = {
1225336,
1226380,
1227729,
1259263,
1259408,
1263767,
},
["Harandar"] = {
1225337,
},
["Midnight Anglin'"] = {
1225340,
},
["Refulgent Copper"] = {
1225343,
},
["Arator's Protection"] = {
1231211,
1238155,
1260770,
},
["Umbral Tin"] = {
1225347,
},
["Brilliant Silver"] = {
1225348,
},
["Rich Refulgent Copper"] = {
1225349,
},
["Refulgent Copper Seam"] = {
1225350,
},
["Lightfused Refulgent Copper"] = {
1225351,
},
["Voidbound Refulgent Copper"] = {
1225352,
},
["Wild Refulgent Copper"] = {
1225353,
},
["Primal Refulgent Copper"] = {
1225354,
},
["Rich Brilliant Silver"] = {
1225355,
},
["[DNT] Beam Finished"] = {
1225356,
},
["Brilliant Silver Seam"] = {
1225357,
},
["Lightfused Brilliant Silver"] = {
1225359,
},
["Primal Brilliant Silver"] = {
1225361,
},
["Voidbound Brilliant Silver"] = {
1225362,
},
["Wild Brilliant Silver"] = {
1225363,
},
["Rich Umbral Tin"] = {
1225365,
},
["Umbral Tin Seam"] = {
1225366,
},
["Lightfused Umbral Tin"] = {
1225367,
},
["Wild Umbral Tin"] = {
1225368,
},
["Primal Umbral Tin"] = {
1225369,
},
["Voidbound Umbral Tin"] = {
1225370,
},
["Grabbing Web"] = {
1225375,
},
["Shadecaster Projection"] = {
1225380,
},
["Arator's Watch"] = {
1225383,
},
["Arator Proc Aura"] = {
1225384,
},
["Under Repair"] = {
1225386,
},
["[DNT] Kill Arena Combatant"] = {
1225388,
},
["Exploit Area Trigger Damage"] = {
1225391,
},
["Overload Infused Deposit"] = {
1225392,
},
["Reclaim Fate"] = {
1225404,
},
["Phase Warp"] = {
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
["Fate's Aegis"] = {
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
["Boss Skirt Knockback"] = {
1225441,
},
["RP Chat Bubble on Alleria [DNT]"] = {
1225463,
},
["Burning Holy Fire"] = {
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
["Interact  (Summon Saddle Ready Hawkstrider)"] = {
1225514,
},
["[DNT] Gallagio Loyalty Rewards Renown Unlock"] = {
1225515,
},
["Wreckless Experimentation"] = {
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
["The Light's Mercy"] = {
1225535,
},
["<DNT> Take Increased Damage from Caster"] = {
1225539,
},
["Consuming Nalorakk's Totem"] = {
1225541,
},
["Nalorakk's Fury"] = {
1225545,
},
["Aid of the Loa"] = {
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
["Cashing Out"] = {
1225559,
},
["Botanist Bee on Head"] = {
1225564,
},
["Severed Void"] = {
1225570,
},
["Vision Walk"] = {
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
["Gift of Aln'hara"] = {
1225578,
1225579,
1225664,
1238438,
1238445,
},
["Soul Calling"] = {
1225582,
},
["Body Image"] = {
1225585,
1264625,
},
["Cast After Teleport Broker VFX [DNT]"] = {
1225588,
},
["Column A Marker"] = {
1225594,
},
["11.2 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1225597,
},
["Abyss Angler"] = {
1253064,
1256189,
1281946,
1294525,
1294534,
},
["Despawn Body"] = {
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
["Breath Meter - Passive Loss"] = {
1225603,
},
["Breath Meter - 0%"] = {
1225610,
},
["[DNT] Slash Combo One - Range Check"] = {
1225612,
},
["Exhaust Beam"] = {
1233186,
},
["Diver - CANCEL ALL"] = {
1225614,
},
["Soulfire Convergence"] = {
1225623,
1235120,
},
["World in Twilight"] = {
1225634,
},
["Pyre Visual"] = {
1225637,
1225661,
1225746,
1225747,
1225749,
},
["Sovereign Dark"] = {
1225642,
},
["Enraged Shattering"] = {
1225673,
},
["Prohibition"] = {
1225675,
},
["Ruutani"] = {
1225678,
},
["[DNT] Area - Eversong Woods - Summon Orweyna"] = {
1225680,
},
["Column B Marker"] = {
1225682,
},
["Active A1 [DNT]"] = {
1225683,
},
["[DNT]Savage Mauling"] = {
1225685,
},
["Column C Marker"] = {
1225686,
},
["Column D Marker"] = {
1225687,
},
["Column E Marker"] = {
1225688,
},
["Column F Marker"] = {
1225689,
},
["Active A2 [DNT]"] = {
1225691,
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
["Temporarily Stumped"] = {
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
["Start Dive"] = {
1225742,
1225743,
1256208,
},
["Teleport Back to Play Area [prototype]"] = {
1225748,
},
["Open Eye of Sethraliss"] = {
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
["Engine: Controlled Cruiser"] = {
1225753,
},
["[DNT] Player Close Ping"] = {
1225755,
},
["Skinning - Despawn Ping"] = {
1225757,
},
["[DNT] Delete Neighborhood Charter"] = {
1225765,
},
["Chihuahua Summon - Set Display"] = {
1225768,
},
["Locus of Shadow"] = {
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
["Cash Back"] = {
1225809,
},
["Update Phase Shift and Update Interaction [DNT]"] = {
1225812,
},
["Empower Eye"] = {
1225813,
},
["Clue Missile [DNT]"] = {
1225814,
},
["Overload Primal Deposits"] = {
1225817,
},
["Overload Lightfused Deposits"] = {
1225818,
},
["Overload Wild Deposits"] = {
1225819,
},
["Overload Voidbound Deposits"] = {
1225820,
},
["Kill Credit - puzzle solved [DNT]"] = {
1225824,
},
["[DNT] Stay A while - AVL Begin"] = {
1225833,
},
["Potion of Invulnerability"] = {
1296728,
1331903,
},
["Pulling Feeling"] = {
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
["Soul Teather"] = {
1225859,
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
["Purple Murloc Disguise"] = {
1225877,
},
["[DNT] Hologram Aura - Transform - Crypt Lord - Despawn"] = {
1225882,
},
["Red Fox Disguise"] = {
1225884,
},
["[DNT] Hologram Aura - Transform - Evolved - Despawn"] = {
1225885,
},
["Blue Shark Disguise"] = {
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
["Eradicate the Weak"] = {
1225895,
1277402,
},
["Void-Tempered Scales"] = {
1225897,
},
["Void-Tempered Leather"] = {
1225901,
},
["Void-Tempered Hide"] = {
1225902,
},
["Void-Tempered Plating"] = {
1225903,
},
["Fine Void-Tempered Hide"] = {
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
["Arcane Technomancy"] = {
1225918,
},
["[DNT] 12.0 Z4 - Local 01 - Matrean eats meat (DAS)"] = {
1225936,
},
["Empty Battery"] = {
1225937,
1225973,
},
["Lightbloom Diffuser"] = {
1225939,
},
["Primal Diffuser"] = {
1225940,
},
["Wild Diffuser"] = {
1225941,
},
["Void Diffuser"] = {
1225942,
},
["Majestic Eversong Lure"] = {
1225943,
},
["Majestic Zul'Aman Lure"] = {
1225944,
},
["Majestic Harandar Lure"] = {
1225945,
},
["Majestic Voidstorm Lure"] = {
1225946,
},
["Quest Launch: Eversong"] = {
1225947,
},
["Grand Beast Lure"] = {
1225948,
},
["Righteous Wrath"] = {
1225949,
1253060,
},
["Transport Battery"] = {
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
["Quest Launch: Zul'Aman"] = {
1225957,
},
["Quest Launch: Harandar"] = {
1225958,
},
["Quest Launch: Voidstorm"] = {
1225963,
},
["Quest Launch: Arator"] = {
1225964,
},
["Arcing Translocation"] = {
1225966,
},
["[DNT] Teleport: Dalaran"] = {
1225977,
},
["Halazzi's Camoflauge"] = {
1225999,
},
["Starkiller Swing"] = {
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
["Despawn Lassoed Rays"] = {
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
["Septarian Nodule"] = {
1226062,
},
["Rich Deposits"] = {
1226065,
},
["Seam Deposits"] = {
1226066,
},
["Invite Menu [DNT]"] = {
1226067,
},
["Lightfused Deposits"] = {
1226068,
},
["Wild Deposits"] = {
1226069,
},
["Primal Deposits"] = {
1226070,
},
["Voidbound Deposits"] = {
1226072,
},
["Volatile Crystal Nexus"] = {
1226088,
},
["Crystal Nexus"] = {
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
["Gift of Sethraliss"] = {
1226131,
},
["Send Event, conditioned [DNT] TO DEPRECATE"] = {
1226142,
1226374,
1227601,
1227611,
1227613,
},
["Activate Collector"] = {
1226152,
1231570,
},
["Reset Collector and Manaforge"] = {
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
["Lucky Loa Lure"] = {
1235312,
},
["Amani Angler's Ward"] = {
1237920,
},
["Blood Hunter Lure"] = {
1226160,
},
["[DNT] Torentia Key Consume Override"] = {
1226162,
},
["Maintain Summon - Halduron [DNT]"] = {
1226163,
1226164,
},
["Farstrider Rations"] = {
1226166,
},
["Quel'dorei Medley"] = {
1226168,
},
["Blooming Feast"] = {
1226169,
1237104,
},
["Champion's Bento"] = {
1226170,
},
["Royal Roast"] = {
1226171,
},
["Braised Blood Hunter"] = {
1226172,
},
["Crimson Calamari"] = {
1226173,
},
["Tasty Smoked Tetra"] = {
1226174,
},
["Harandar Celebration"] = {
1226175,
},
["Buttered Root Crab"] = {
1226176,
},
["Glitter Skewers"] = {
1226177,
},
["Null and Void Plate"] = {
1226178,
},
["Sun-Seared Lumifin"] = {
1226179,
},
["Void-Kissed Fish Rolls"] = {
1226180,
},
["Warped Wise Wings"] = {
1226181,
},
["Fel-Kissed Filet"] = {
1226182,
},
["Arcano Cutlets"] = {
1226183,
},
["Twilight Angler's Medley"] = {
1226184,
},
["Spellfire Filet"] = {
1226185,
},
["Wise Tails"] = {
1226186,
},
["Fried Bloomtail"] = {
1226187,
},
["Eversong Pudding"] = {
1226188,
},
["Sunwell Delight"] = {
1226189,
},
["Felberry Figs"] = {
1226190,
},
["Hearthflame Supper"] = {
1226191,
},
["Bloodthistle-Wrapped Cutlets"] = {
1226192,
},
["Mana Lily Tea"] = {
1226193,
},
["Sanguithorn Tea"] = {
1226195,
},
["Tranquility Bloom Tea"] = {
1226196,
},
["Azeroot Tea"] = {
1226197,
},
["Bloom Skewers"] = {
1226198,
},
["Mana-Infused Stew"] = {
1226199,
},
["Spiced Biscuits"] = {
1226200,
},
["Silvermoon Standard"] = {
1226201,
},
["Forager's Medley"] = {
1226202,
},
["Quick Sandwich"] = {
1226203,
},
["Portable Snack"] = {
1226204,
},
["Infinity Blades"] = {
1226216,
1227671,
1227672,
1227675,
1258746,
},
["Awakening Runes"] = {
1226222,
1226231,
1226233,
1226249,
},
["Capture!"] = {
1226225,
1271084,
},
["Cosmic Infuser"] = {
1226232,
1242255,
1242261,
1258761,
},
["Summon Eversong Majestic Beast"] = {
1226234,
},
["Summon Zul'Aman Majestic Beast"] = {
1226235,
},
["Summon Harandar Majestic Beast"] = {
1226236,
},
["Summon Voidstorm Majestic Beast"] = {
1226237,
},
["Summon Grand Beast"] = {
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
["Miss!"] = {
1226243,
},
["Freshly Wrapped"] = {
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
["Dreadful Command"] = {
1226285,
1226287,
},
["Enter Portal"] = {
1226293,
1226639,
1226642,
1226702,
1226706,
1226708,
},
["Summoning Bark"] = {
1226301,
1226302,
1226329,
},
["Consumptor"] = {
1226299,
},
["Infusion Tether"] = {
1226312,
1226314,
1226315,
1230505,
1237173,
1237891,
1238923,
1239800,
},
["Netherstrand Longbow"] = {
1226316,
1242279,
1242281,
1258844,
},
["Living Silk"] = {
1226318,
1226322,
},
["Wave Event: Orweyna (DNT)"] = {
1226319,
},
["Arcane Ichor"] = {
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
["Titanic Attunement"] = {
1226333,
1226348,
},
["Staff of Disintegration"] = {
1226342,
1227632,
1227636,
1258836,
},
["Warp Slicer"] = {
1226351,
1241326,
1241328,
1241335,
1241341,
1258935,
},
["Twilight Scar"] = {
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
["Collector Activated"] = {
1226386,
},
["Errant Zap"] = {
1226389,
1239139,
1244109,
},
["Overinfusion Burst"] = {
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
["Starshattered"] = {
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
["Null Rupture"] = {
1226441,
1226443,
},
["Echoing Aegis"] = {
1226445,
},
["Aspect of Scales"] = {
1226448,
},
["Aspect of Fangs"] = {
1226450,
},
["Malefic Empowerment"] = {
1226469,
},
["Soul Reunion"] = {
1226478,
1235769,
1243479,
1245957,
},
["Shard of Naaru"] = {
1226494,
},
["[DNT] Void Teleport In"] = {
1226506,
1266670,
},
["Holy Empowered Zone"] = {
1226512,
},
["Earthcrawl Mines"] = {
1226516,
1226573,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Enable"] = {
1226535,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Disable"] = {
1226536,
},
["Hide Location"] = {
1226541,
},
["The Dread Pit"] = {
1226542,
1226579,
},
["Skittering Breach"] = {
1226543,
1226577,
},
["Spiral Weave"] = {
1226544,
1226583,
},
["The Underkeep"] = {
1226545,
1226570,
},
["Fungal Folly"] = {
1226546,
1226571,
},
["Mycomancer Caverns"] = {
1226547,
1226575,
},
["Kriegval's Rest"] = {
1226548,
1226572,
},
["The Waterworks"] = {
1226549,
1226578,
},
["The Sinkhole"] = {
1226550,
1226576,
},
["Tak-Rethan"] = {
1226551,
1226582,
},
["Nightfall Sanctum"] = {
1226552,
1226568,
},
["Sidestreet Sluice"] = {
1226553,
1226588,
},
["Excavation Site 9"] = {
1226555,
1226584,
},
["Hide in Grass"] = {
1226556,
},
["Archival Assault"] = {
1226558,
1226599,
},
["Ethereal Picture Mode"] = {
1226559,
},
["Ethereal S.E.L.F.I.E"] = {
1226561,
},
["Hiding in Grass"] = {
1226564,
},
["Cancel Aura: Phase Diving"] = {
1226581,
1243146,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q6 Complete"] = {
1226592,
},
["Shul'ka Puff Of Smoke"] = {
1226604,
},
["Detector Reaction"] = {
1226622,
},
["Cosmic Fragment"] = {
1226656,
},
["[DNT] Tracking Data Flag: G-99 Breakneck Upgrade"] = {
1226661,
},
["Incontinental Hot Sauce"] = {
1226665,
1226667,
1226668,
},
["Cartel Jumper Cables"] = {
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
["Within the Flames"] = {
1226693,
1267045,
},
["[DNT] Boss Jump"] = {
1226698,
1226707,
},
["Anti-gravity"] = {
1226703,
},
["Anti-gravity Area Trigger (DNT)"] = {
1226704,
},
["Sustain the Sunwell"] = {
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
["Summon Glowstipe"] = {
1226714,
},
["Periodic Shadow Missile"] = {
1226717,
},
["[DNT] Void Bait Boss Emote"] = {
1226723,
},
["Arcane Override"] = {
1242151,
},
["[DNT] Lock Conversation Ping"] = {
1226732,
},
["Portal Guardian"] = {
1226733,
},
["Soul-Scribe- Dead"] = {
1226736,
},
["[DNT] Exit Vehicle - Involuntary"] = {
1226748,
},
["Flame's Warmth"] = {
1226753,
},
["Repeatable Events - Dastardly Duos - Reward Chest - Already Opened"] = {
1226759,
},
["Repeatable Event - Dastardly Duos - Port to Camp - from Dome (prompt)"] = {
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
["Fleeing!"] = {
1226776,
1255678,
1255681,
},
["Titanic Gaze"] = {
1226777,
},
["[DNT] Pet Detection"] = {
1226784,
},
["Touched by the Rift"] = {
1226790,
1226937,
},
["[Do not use]Astral Infusion Burst"] = {
1226817,
1228441,
},
["Wey'nan's Ward"] = {
1226822,
1226835,
1226987,
1228028,
},
["[DNT] End Q02a"] = {
1226828,
},
["Gemstone Shards"] = {
1226831,
},
["Mourning Melody"] = {
1226839,
},
["Restrained"] = {
1226840,
},
["Repeatable Event - Dastardly Duos - Rideable Vehicle - UNUSED"] = {
1226847,
},
["Summon Leona Darkstrider"] = {
1227356,
1227357,
1258569,
1258570,
1261656,
1261657,
},
["Repeatable Event - Dastardly Duos - Rideable Vehicle - Drive (Master Key)"] = {
1226860,
},
["Primal Spellstorm"] = {
1226862,
1226867,
1226875,
1226876,
1226908,
1230115,
},
["For Light's Hope"] = {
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
["Fading Magic"] = {
1226887,
},
["[DNT] Leaving Scrying Area - Cancel Aura"] = {
1226888,
},
["[DNT] Leaving Scrying Area - Wrapper"] = {
1226889,
},
["Silk Cube"] = {
1226900,
},
["Harvesting Slice"] = {
1226903,
},
["Send Event - Quests Accepted"] = {
1226904,
},
["Untethered Space"] = {
1226906,
},
["Dimensional Shred"] = {
1226909,
1227005,
},
["Silk-Filled Container"] = {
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
["Tier 1 + Transfer"] = {
1226925,
},
["Tier 2 + Transfer"] = {
1226926,
},
["Tier 3 + Transfer"] = {
1226927,
},
["Tier 4 + Transfer"] = {
1226928,
},
["Tier 5 + Transfer"] = {
1226929,
},
["Tier 6 + Transfer"] = {
1226930,
},
["Tier 7 + Transfer"] = {
1226932,
},
["Tier 8 + Transfer"] = {
1226933,
},
["Tier 9 + Transfer"] = {
1226934,
},
["Tier 10 + Transfer"] = {
1226935,
},
["Tier 11 + Transfer"] = {
1226936,
},
["Alndust Reacts"] = {
1226939,
},
["Lost Legends - Reaccept"] = {
1226940,
},
["<Phased to Combat>"] = {
1226944,
},
["Blind Madness"] = {
1226946,
},
["<DNT> Channel Beam"] = {
1226953,
},
["<DNT> Play ARTC"] = {
1226966,
},
["Wrath of Void"] = {
1226976,
1227018,
1227730,
1231581,
1232154,
1232435,
1232436,
1232885,
1244976,
1266992,
},
["Conversation: Setup [DNT]"] = {
1226980,
1277273,
},
["Syncing"] = {
1226993,
1226996,
1227037,
},
["Under Cover of Darkness"] = {
1226995,
},
["Stop the Crusade"] = {
1227000,
1227004,
},
["[DNT] Q02ab Accept Event"] = {
1227002,
},
["Liadrin's Light"] = {
1227007,
1227009,
},
["Void Snare"] = {
1227026,
},
["Shul'ka Event [DNT]"] = {
1227034,
},
["Voidblade Ambush"] = {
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
["Crunching"] = {
1227061,
},
["Void Covered"] = {
1227065,
1232179,
},
["[DNT] Devourer Vortex"] = {
1227068,
},
["Yolked"] = {
1227069,
},
["Accompanied by Zul'jarra"] = {
1227071,
},
["Winner's Podium, High Score"] = {
1227073,
},
["Gain Measure: Average Item Level"] = {
1227074,
},
["<DNT> Zul'jarra Summon"] = {
1227075,
},
["Voidborn"] = {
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
["Casting from the Despoiled Notebook"] = {
1227100,
},
["Corrupt Essence"] = {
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
["Halazzi's Blessing"] = {
1227122,
1250998,
},
["Writhing Wave"] = {
1227226,
1227227,
},
["Runestone Event Increment"] = {
1227143,
1233493,
1233593,
1238805,
1240398,
},
["In Your Neighborhood"] = {
1227147,
},
["Void Lure"] = {
1235967,
},
["[DNT] Void Tug of War"] = {
1227173,
},
["[DNT] Summon voidspawn"] = {
1227195,
},
["Cosmic Crash"] = {
1227264,
},
["Senn's Shield"] = {
1227208,
1232974,
},
["Portal to Amani Hub"] = {
1227213,
},
["Ravenous Upheaval"] = {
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
["Bellamy's Shield"] = {
1227243,
},
["Leader"] = {
1227246,
},
["Phase Step"] = {
1227250,
},
["Magical Projection"] = {
1227253,
},
["[DNT] Restart Quest"] = {
1227255,
1227260,
},
["Piercing Strand"] = {
1227263,
1227265,
1237212,
1237907,
1245602,
},
["Soulfray Annihilation"] = {
1227276,
1227279,
},
["Arcanerune Infusion"] = {
1227285,
},
["Faol's Shield"] = {
1227287,
1232975,
},
["Repeatable Event - Dastardly Duos - Spotlight, Angled"] = {
1227307,
},
["Phase 4"] = {
1227318,
1239420,
},
["Glutted"] = {
1227319,
1227566,
},
["Phase 4 Broken Sun"] = {
1227320,
},
["Arcane Projector - Aura Required [DNT]"] = {
1227321,
},
["Arcane Projector"] = {
1227322,
1227324,
},
["Collector Deactivated"] = {
1227323,
},
["Arcane Projector - Cancel Everything [DNT]"] = {
1227325,
},
["Collector Energized"] = {
1227332,
},
["Kick Up Dirt"] = {
1227341,
1227342,
},
["Frenzy Ray"] = {
1227344,
},
["Astral Cataclysm"] = {
1227347,
1237131,
1237134,
},
["Field of Fire"] = {
1227363,
1227366,
},
["Shattershell"] = {
1227367,
},
["Crystal Encasement"] = {
1227378,
},
["Voidspawn"] = {
1227381,
},
["In Combat"] = {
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
["Teleport Phase 1"] = {
1227398,
},
["[DNT] Stack of aura visual"] = {
1227399,
1227402,
1227403,
1227404,
1227405,
},
["Taunt Reset"] = {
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
["Fleeting Empowerment"] = {
1235627,
1235629,
},
["Arcane Disrupter"] = {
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
["Hungering Presence"] = {
1227420,
1251978,
},
["Gaze from Above"] = {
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
["Awakening Rune Tracker"] = {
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
["Busted Rune Dispenser"] = {
1227451,
},
["Win!"] = {
1227452,
},
["Win Big!"] = {
1227453,
},
["Win Bigger!"] = {
1227454,
},
["Lose!"] = {
1227455,
},
["Lose Big!"] = {
1227456,
},
["Harrower Transform"] = {
1227461,
},
["Harrower Leap"] = {
1227465,
1227467,
},
["Repeatable Event - Dastardly Duos - Firework Tank Dismount"] = {
1227473,
},
["11.2 Faction Feature - Set Level and Gear Level Boss Whisper Warning [DNT]"] = {
1227474,
},
["Awakening Ritual"] = {
1227477,
1227479,
1227668,
},
["Void Tornado"] = {
1227482,
},
["Brewing Elixir"] = {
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
["Empowering Pheromones"] = {
1227511,
},
["Carrying Lightwood"] = {
1227519,
},
["Shul'ka's Spikes"] = {
1227521,
},
["Amarakk's Intervention"] = {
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
["Flying Death"] = {
1227533,
1275631,
},
["Battle Ring Attacker Summon"] = {
1227536,
},
["Lightwood Javelin"] = {
1227538,
1227539,
1227588,
},
["[DNT] Arcane Ritual"] = {
1227544,
},
["Jumpcharge"] = {
1227547,
},
["Devouring Cosmos"] = {
1227555,
1227556,
1227559,
1238865,
1261387,
1261388,
},
["Withering Frost"] = {
1227560,
},
["Repeatable Event - Dastardly Duos - Toy - Banner - In Dome - Threat"] = {
1227561,
1233838,
},
["Unrelenting Rage"] = {
1227563,
},
["Carry Crate Naga (Swim)"] = {
1227569,
},
["Taking Watch"] = {
1227570,
1227625,
},
["Plant Stomp"] = {
1227577,
},
["Gemstone Strikes"] = {
1227582,
},
["Gemstone Strike"] = {
1227586,
},
["Winter's Howl"] = {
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
["Entropic Conjunction Fun Distributor"] = {
1227604,
},
["Energy Bar [DNT]"] = {
1227605,
1309059,
},
["Nether Hardening Fun Distributor"] = {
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
["Shoo Hawkstrider"] = {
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
["Start Ritual Phase"] = {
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
["Readying Up"] = {
1227656,
},
["Conversation: Payoff [DNT]"] = {
1227657,
},
["Fists of the Voidlord"] = {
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
["Carry Crate Naga (Stand)"] = {
1227678,
},
["Carl's Culling"] = {
1227679,
1227697,
1227701,
1227937,
1227938,
},
["[DNT] Dissolve Out"] = {
1227680,
},
["Hungering Slash"] = {
1227681,
1227682,
},
["Shard Slam Blocker"] = {
1227683,
},
["[DNT] Kill Credit - Wood Chopped"] = {
1227687,
},
["Volatile Oblivion"] = {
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
["Silken Onslaught"] = {
1227689,
},
["Entangling Roots Casting [DNT]"] = {
1227693,
},
["[DNT] Kill Credit - Javelin Placed"] = {
1227706,
},
["Apply Dragonhawk Ash Oil"] = {
1227708,
1227709,
1227711,
},
["Coalesce Voidwing"] = {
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
["Spectral Form"] = {
1227721,
1229378,
},
["Applying Alndust"] = {
1227725,
},
["[DNT] Cosmetic Light"] = {
1227726,
},
["Waygate"] = {
1227890,
1227899,
1230367,
1230806,
1230808,
1233319,
1233363,
1233373,
1234803,
1239568,
1239573,
1239576,
1239580,
1239638,
1239639,
1240107,
1240149,
1240589,
1241130,
1247095,
1247630,
1247631,
1247697,
1247700,
1247704,
1247706,
1247707,
1247708,
1249898,
1249899,
1249900,
1249901,
1249902,
1250249,
1250250,
1251035,
1300340,
1301301,
1301630,
1301632,
},
["Conversation Aura: Talk/Salute [DNT]"] = {
1227731,
},
["Stun DR Tracker"] = {
1227732,
},
["The Flame Calls"] = {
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
["Arcane Outrage"] = {
1233978,
},
["[DNT] Void Debuffed"] = {
1227788,
},
["Lightwood Empowered"] = {
1227797,
},
["Player Adverts (DNT)"] = {
1227801,
},
["[DNT] Material Collection - TEST POINTS"] = {
1227802,
},
["Vengeful"] = {
1227821,
},
["Stop and Evaluate"] = {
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
["Excess Mass"] = {
1227865,
1227866,
1228206,
},
["[DNT] Arcane Holo Cosmetic"] = {
1227869,
},
["Speak to Carl"] = {
1227872,
},
["11.1.7 Lorewalking - Elves - Sunwell Visual (AS)"] = {
1227873,
},
["Test Cone Explosion 2 Not USED"] = {
1227877,
},
["Entropic Shockwave"] = {
1227881,
},
["Relic Beam"] = {
1227893,
1228101,
1228102,
},
["Firing Ballista"] = {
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
["Basic Skyriding"] = {
1227912,
},
["Void Death"] = {
1227913,
},
["Food Processor 3000"] = {
1227923,
1227925,
1227932,
1227936,
},
["[DNT] Bronze Teleport Visual"] = {
1227924,
},
["Arcanoweave Bolt"] = {
1227926,
},
["Grappling Rope"] = {
1227927,
1227934,
},
["Surviving Crewhand"] = {
1227929,
},
["Rootwalking"] = {
1227930,
1227931,
1228145,
1260226,
1260227,
1266797,
1307042,
},
["Arcanoweaving"] = {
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
["Fishy Smash Ambush"] = {
1227945,
},
["Matrean Name Override [DNT]"] = {
1227949,
},
["Summon Haranir Mount"] = {
1227957,
1227960,
},
["Mask State"] = {
1227959,
},
["Alndust Toss"] = {
1227965,
},
["Bombing Run UI"] = {
1227966,
},
["Reset Haranir Mount"] = {
1227968,
1286534,
},
["Carrying Void Shard"] = {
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
["Looking Good"] = {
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
["Add Dust - Left"] = {
1228013,
},
["Add Dust on the Left"] = {
1228014,
},
["Add more"] = {
1228015,
1228018,
1228022,
},
["Add a lot"] = {
1228016,
1228019,
1228023,
},
["Add Dust in the Middle"] = {
1228017,
},
["Add Dust - Middle"] = {
1228020,
},
["Add Dust on the Right"] = {
1228021,
},
["Add Dust - Right"] = {
1228024,
},
["Collector Energize"] = {
1228027,
},
["Standing on Rune"] = {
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
["Unbound Rage"] = {
1228059,
1228069,
1228070,
1228144,
1240194,
1240215,
1240260,
1245693,
},
["Sunfire Silk Bolt"] = {
1228060,
},
["Sunfire Silk Weaving"] = {
1228062,
1228064,
},
["Invite Rep Script [DNT]"] = {
1228071,
},
["Void Confluence [DNT]"] = {
1228073,
},
["Nexus Beams"] = {
1228081,
},
["[DNT] Artifact Swap"] = {
1228078,
},
["Final Ritual"] = {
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
["Influencing"] = {
1228107,
},
["Netherbreaker"] = {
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
["Macestorm"] = {
1228126,
1228127,
1261645,
1261652,
1310309,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - High Score"] = {
1228137,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Last Score"] = {
1228138,
},
["Reintroduce Crocolisk"] = {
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
["The Customer Wants a Drink"] = {
1228159,
1240302,
},
["Silencing Tempest"] = {
1228166,
},
["Swarming Vermin"] = {
1228172,
},
["[DNT] Dummy Aura - Brew Obtained"] = {
1228175,
1240301,
},
["Purple Peat"] = {
1228204,
},
["Collective Gravity"] = {
1228207,
1247217,
1247218,
},
["Astral Harvest"] = {
1228209,
1228210,
1229049,
1229177,
},
["[DNT] Wrapper Viewed"] = {
1228227,
},
["Ethereal Chest Open"] = {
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
["King's Hunger"] = {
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
["Placing Shard"] = {
1228273,
},
["Waystone"] = {
1228297,
},
["Fishplosion"] = {
1228301,
},
["Hidden in Sight"] = {
1228305,
},
["Reattuning"] = {
1228306,
},
["Call Giant Eagle"] = {
1228313,
},
["Tectonic Fault"] = {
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
["Nightfall Scenario"] = {
1228329,
},
["Madness of the Void"] = {
1228345,
},
["Unfathomable Strike"] = {
1228348,
1228354,
},
["11.1 Character Cleanup Action  - Brann Bronzebeard Season 1 -> Season 2 Faction Standing Rollover"] = {
1228350,
},
["Unfathomable Strikes"] = {
1228351,
},
["Prey Hunt Meter"] = {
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
["Elementium Fist"] = {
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
["Ve'sto's Pack"] = {
1228383,
},
["Om'sto's Pack"] = {
1228384,
},
["(WIP) Channel: Ogre, Cosmic Void Hands [DNT]"] = {
1228432,
},
["Resonance Vulnerability"] = {
1228458,
},
["Prey Meter"] = {
1228461,
1231638,
},
["Void Cosmetic - Stage 2"] = {
1228464,
},
["Resonating Detonation"] = {
1228465,
},
["Void Cosmetic - Stage 3"] = {
1228469,
},
["Equip Glaive"] = {
1228474,
},
["PvP - Racial + PvP Trinket Shared Trigger (Healers)"] = {
1228476,
},
["Open Void Portal"] = {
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
["Teleporter West"] = {
1228488,
},
["[DNT] Wagon Bot Aura (Founder's Point)"] = {
1228491,
},
["[DNT] Terminas Grab Visual"] = {
1228494,
1234910,
},
["Summon Skibbles"] = {
1228496,
},
["Locate Prey"] = {
1228498,
1228499,
1289356,
},
["[DNT] Material Collection - Small"] = {
1228515,
},
["Rift's Protector"] = {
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
["Teleporter East"] = {
1228530,
},
["Ping Adarus - Kicked!"] = {
1228731,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Bonus (on player)"] = {
1228797,
},
["Bright Linen Bolt"] = {
1228939,
},
["Imbued Bright Linen Bolt"] = {
1228940,
},
["Bright Linen Bandage"] = {
1228941,
},
["Martyr's Crown"] = {
1228942,
},
["Martyr's Gloves"] = {
1228943,
},
["Martyr's Waistwrap"] = {
1228944,
},
["Martyr's Bindings"] = {
1228945,
},
["Martyr's Vestments"] = {
1228946,
},
["Martyr's Leggings"] = {
1228947,
},
["Martyr's Slippers"] = {
1228948,
},
["Martyr's Mantle"] = {
1228949,
},
["Adherent's Silken Shroud"] = {
1228950,
},
["Courtly Helm"] = {
1228951,
},
["Courtly Gloves"] = {
1228952,
},
["Courtly Belt"] = {
1228953,
},
["Courtly Wrists"] = {
1228954,
},
["Courtly Robes"] = {
1228955,
},
["Courtly Pants"] = {
1228956,
},
["Courtly Slippers"] = {
1228957,
},
["Courtly Cloak"] = {
1228958,
},
["Courtly Shoulders"] = {
1228959,
},
["Sunfire Silk Lining"] = {
1230364,
1286623,
},
["Arcanoweave Lining"] = {
1229511,
1230205,
},
["Bright Linen Alchemy Apron"] = {
1228968,
},
["Chef's Bright Linen Cooking Chapeau"] = {
1228969,
},
["Bright Linen Enchanting Hat"] = {
1228970,
},
["Bright Linen Fishing Hat"] = {
1228971,
},
["Bright Linen Herbalism Hat"] = {
1228972,
},
["Bright Linen Tailoring Robe"] = {
1228973,
},
["Arcanoweave Spellthread"] = {
1229450,
1229452,
},
["Bright Linen Spellthread"] = {
1228976,
},
["Imbued Bright Linen Backpack"] = {
1228977,
},
["Bright Linen Reagent Satchel"] = {
1228978,
},
["Arcanoweave Reagent Rucksack"] = {
1228979,
},
["Sunfire Silk Backpack"] = {
1228980,
},
["Sunfire Bracers"] = {
1228981,
},
["Sunfire Cloak"] = {
1228982,
},
["Sunfire Treads"] = {
1228983,
},
["Arcanoweave Cloak"] = {
1228985,
},
["Arcanoweave Treads"] = {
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
["Wardbreaking"] = {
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
["Splat!"] = {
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
["Triggered Ward"] = {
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
["Offering ritual dagger"] = {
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
["Teleporter Done"] = {
1229178,
},
["[DNT] Void Teleport Out"] = {
1229179,
1250252,
},
["Teleporter Transform"] = {
1229183,
},
["Ethereal Energy Converter"] = {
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
["Mana-Tinted Glasses"] = {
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
["Quizzical Device"] = {
1229193,
1229194,
1229195,
1229196,
1231109,
1233898,
1233938,
1233948,
},
["Hatarang"] = {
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
["Nether Overlay Matrix"] = {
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
["Sands of K'aresh"] = {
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
["Temporal Decelerator Crystal"] = {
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
["Battered Aegis"] = {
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
["Audio Amplification Crystal"] = {
1229217,
1229218,
1229219,
1229220,
1229461,
1233895,
1233935,
1233945,
},
["Tailwind Conduit"] = {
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
["Ink Cloud"] = {
1229229,
},
["Ping Leona - Q02 - Quest Accept Conversation 2. Ping"] = {
1229231,
},
["Ping Leona - Q02 - Quest Accept Conversation 1. Delay Cover"] = {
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
["Exhaust Wardbreaker"] = {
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
["Pre-Glutted"] = {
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
["Blessing of Abundance"] = {
1229266,
1229501,
1229681,
1289575,
},
["[DNT] Apply large traveler triggers"] = {
1229267,
},
["Etheric Zephyr"] = {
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
["Flame's Radiance Reward"] = {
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
["Hunting for Prey"] = {
1229363,
},
["Scent of Prey"] = {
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
["Single-Button Assistant"] = {
1229376,
},
["Light Circle"] = {
1229377,
1256029,
},
["Channel: Stun-Eat"] = {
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
["Center of Attention"] = {
1229421,
},
["Center of Attention (Tier 2)"] = {
1229422,
},
["Center of Attention (Tier 3)"] = {
1229424,
},
["[DNT] 12.0 Blacksmithing Recipe Spell Template"] = {
1229427,
},
["Made For Walking"] = {
1229445,
},
["Made For Walking (Tier 2)"] = {
1229447,
},
["Made For Walking (Tier 3)"] = {
1229448,
},
["Made For Walking (Tier 4)"] = {
1229449,
},
["Undefeatable"] = {
1229455,
},
["Undefeatable (2 times)"] = {
1229458,
},
["Undefeatable (3 times)"] = {
1229459,
},
["Cave Shard Beam"] = {
1229460,
},
["Travelling Merchant [DNT]"] = {
1229464,
},
["Do better!"] = {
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
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Survival Length"] = {
1229492,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Time in Spotlight"] = {
1229493,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Yards"] = {
1229494,
},
["[DNT] Remix Credit - Turn In Wrapper"] = {
1229495,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Time in Spotlight"] = {
1229496,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest Yards"] = {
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
["Accelerated Spawning"] = {
1229502,
1230088,
1230094,
},
["Bursting Spider Egg"] = {
1229507,
},
["Abundance Buff - Controller"] = {
1229514,
},
["Sun-Blessed Blacksmith's Hammer"] = {
1229598,
},
["Sun-Blessed Leatherworker's Knife"] = {
1229599,
},
["Sun-Blessed Skinning Knife"] = {
1229600,
},
["Sun-Blessed Pickaxe"] = {
1229601,
},
["Sun-Blessed Sickle"] = {
1229602,
},
["Sun-Blessed Blacksmith's Toolbox"] = {
1229603,
},
["Sun-Blessed Leatherworker's Toolset"] = {
1229604,
},
["Sun-Blessed Needle Set"] = {
1229605,
},
["Thalassian Blacksmith's Hammer"] = {
1229606,
},
["Thalassian Leatherworker's Knife"] = {
1229607,
},
["Thalassian Skinning Knife"] = {
1229608,
},
["Thalassian Pickaxe"] = {
1229609,
},
["Thalassian Sickle"] = {
1229610,
},
["Thalassian Blacksmith's Toolbox"] = {
1229611,
},
["Thalassian Leatherworker's Toolset"] = {
1229612,
},
["Thalassian Needle Set"] = {
1229613,
},
["Primalforged Heavy Axe"] = {
1229614,
},
["Dawnforged Splitter"] = {
1229615,
},
["Dawnforged War Mace"] = {
1229616,
},
["Primalforged Knuckles"] = {
1229617,
},
["Dawnforged Long Blade"] = {
1229618,
},
["Dawnforged Edge"] = {
1229619,
},
["Dawnforged Ritual Knife"] = {
1229620,
},
["Blood-Tempered Gauntlets"] = {
1229621,
},
["Blood-Tempered Pauldrons"] = {
1229622,
},
["Blood-Tempered Bracers"] = {
1229623,
},
["Blood-Tempered Leggings"] = {
1229624,
},
["Blood-Tempered Basinet"] = {
1229625,
},
["Blood-Tempered Bulwark"] = {
1229626,
},
["Blood-Tempered Greatbelt"] = {
1229627,
},
["Blood-Tempered Chestplate"] = {
1229628,
},
["Blood-Tempered Greaves"] = {
1229629,
},
["Farstrider's Chopper"] = {
1229646,
},
["Spellbreaker's Ultimatum"] = {
1229656,
},
["Spellbreaker's Warglaive"] = {
1229657,
},
["Spellbreaker's Blade"] = {
1229658,
},
["Farstrider's Mercy"] = {
1229659,
},
["Spellbreaker's Resolve"] = {
1229660,
},
["Spellbreaker's Mantle"] = {
1229661,
},
["Spellbreaker's Bracers"] = {
1229662,
},
["Spellbreaker's Legguards"] = {
1229663,
},
["Spellbreaker's Cover"] = {
1229664,
},
["Spellbreaker's Rebuke"] = {
1229665,
},
["Spellbreaker's Girdle"] = {
1229666,
},
["Spellbreaker's Shelter"] = {
1229667,
},
["Spellbreaker's March"] = {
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
["[DNT] Debug Out Of Intermission"] = {
1229687,
},
["[DNT] Arena Phase Transition - IN - Active"] = {
1229703,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - ilvl"] = {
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
["Lightbloom Infestation"] = {
1229735,
1229943,
1253826,
1254038,
},
["Block [DNT]"] = {
1229740,
},
["Arcanoweave Insight"] = {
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
["Timely Portal Maintenance"] = {
1229751,
},
["[DNT] 12.0 Inscription Recipe Spell Template"] = {
1229752,
},
["Song Gear"] = {
1229755,
},
["Soul Sprocket"] = {
1229853,
},
["Lumiflux"] = {
1229855,
},
["Perfected Cogwheel"] = {
1229856,
},
["Greased Cogwheel"] = {
1229857,
},
["Consistent Cogwheel"] = {
1229858,
},
["Flux Cogwheel"] = {
1229859,
},
["Evercore Zoomshroud"] = {
1229862,
},
["Evercore Shade"] = {
1229863,
},
["Evercore Reconnaissance"] = {
1229864,
},
["Evercore Vision Guard"] = {
1229865,
},
["Evercore Wrist Latch"] = {
1229866,
},
["Evercore Binding"] = {
1229867,
},
["Evercore Chainguards"] = {
1229868,
},
["Evercore Gear Weight"] = {
1229869,
},
["Aetherlume Eye Wrap"] = {
1229870,
},
["Aetherlume Optics"] = {
1229871,
},
["Aetherlume Vision Shroud"] = {
1229872,
},
["Aetherlume Sun Guard"] = {
1229873,
},
["Aetherlume Silken Cuffs"] = {
1229874,
},
["Aetherlume Bands"] = {
1229875,
},
["Aetherlume Bracelets"] = {
1229876,
},
["Aetherlume Guards"] = {
1229877,
},
["Aetherlume Softsteppers"] = {
1229878,
},
["Aetherlume Runners"] = {
1229879,
},
["Aetherlume Clonkers"] = {
1229880,
},
["Aetherlume Stompers"] = {
1229881,
},
["Quel'dorei Cloth Goggles"] = {
1229882,
},
["Quel'dorei Leather Optics"] = {
1229883,
},
["Quel'dorei Mail Shroud"] = {
1229884,
},
["Quel'dorei Visor"] = {
1229885,
},
["Quel'dorei Silken Cuffs"] = {
1229886,
},
["Quel'dorei Bands"] = {
1229887,
},
["Quel'dorei Bracelets"] = {
1229888,
},
["Quel'dorei Guards"] = {
1229889,
},
["Quel'dorei Softsteppers"] = {
1229890,
},
["Quel'dorei Runners"] = {
1229891,
},
["Quel'dorei Clonkers"] = {
1229892,
},
["Quel'dorei Stompers"] = {
1229893,
},
["Sin'dorei Headlamp"] = {
1229894,
},
["Farstrider Hobbyist Rod"] = {
1229895,
},
["Junker's Multitool"] = {
1229896,
},
["Sin'dorei Gilded Hardhat"] = {
1229897,
},
["Farstrider Clampers"] = {
1229898,
},
["Farstrider Rock Satchel"] = {
1229899,
},
["Farstrider Fabric Cutters"] = {
1229900,
},
["Junker's Junk Visor"] = {
1229901,
},
["Sin'dorei Angler's Rod"] = {
1229902,
},
["Turbo-Junker's Multitool"] = {
1229903,
},
["Farstrider Hardhat"] = {
1229904,
},
["Sin'dorei Clampers"] = {
1229905,
},
["Junker's Big Ol' Bag"] = {
1229906,
},
["Sin'dorei Snippers"] = {
1229907,
},
["Lucky Keychain"] = {
1229916,
},
["M3DDY, Travel-Sized"] = {
1229917,
},
["Kinetic Ankle Primers"] = {
1229919,
1246303,
1246304,
1246305,
1246306,
1246307,
},
["HU5H, Nonchalant Pup"] = {
1229921,
},
["B1P, Scorcher of Souls"] = {
1229922,
},
["Emergency Soul Link"] = {
1229923,
},
["M3DDY"] = {
1229924,
1286390,
},
["W-47CH D0G"] = {
1229926,
1259647,
},
["Curious Red Button"] = {
1229927,
},
["Wormhole Generator: Quel'Thalas"] = {
1229928,
},
["Recycling"] = {
1229930,
},
["[DNT] 12.0 Engineering Recipe Spell Template"] = {
1229931,
},
["Evercore Swiftfeet"] = {
1229935,
},
["Evercore Stitchwraps"] = {
1229936,
},
["Evercore Turbochains"] = {
1229937,
},
["Evercore Greaseplates"] = {
1229938,
},
["Sienna Ink"] = {
1230016,
},
["Munsell Ink"] = {
1230017,
},
["Codified Azeroot"] = {
1230018,
},
["Soul Cipher"] = {
1230019,
},
["Hobbyist Rolling Pin"] = {
1230020,
},
["Hobbyist Alchemist's Mixing Rod"] = {
1230021,
},
["Hobbyist Scribe's Quill"] = {
1230022,
},
["Sin'dorei Rolling Pin"] = {
1230023,
},
["Sin'dorei Alchemist's Mixing Rod"] = {
1230024,
},
["Sin'dorei Quill"] = {
1230025,
},
["Thalassian Treatise on Blacksmithing"] = {
1230026,
},
["Thalassian Treatise on Mining"] = {
1230027,
},
["Thalassian Treatise on Herbalism"] = {
1230028,
},
["Thalassian Treatise on Jewelcrafting"] = {
1230029,
},
["Thalassian Treatise on Enchanting"] = {
1230030,
},
["Thalassian Treatise on Leatherworking"] = {
1230031,
},
["Thalassian Treatise on Inscription"] = {
1230032,
},
["Thalassian Treatise on Tailoring"] = {
1230033,
},
["Thalassian Treatise on Alchemy"] = {
1230034,
},
["Thalassian Treatise on Skinning"] = {
1230035,
},
["Thalassian Treatise on Engineering"] = {
1230036,
},
["Thalassian Missive of the Quickblade"] = {
1230037,
},
["Thalassian Missive of the Peerless"] = {
1230038,
},
["Thalassian Missive of the Harmonious"] = {
1230039,
},
["Thalassian Missive of the Fireflash"] = {
1230040,
},
["Thalassian Missive of the Feverflare"] = {
1230041,
},
["Thalassian Missive of the Aurora"] = {
1230042,
},
["Vantus Rune: Radiant"] = {
1230050,
1276718,
1277389,
},
["Faunatender's Baton"] = {
1230055,
},
["Floratender's Crutch"] = {
1230056,
},
["Rootwarden's Lamp"] = {
1230057,
},
["Faunatender's Trust"] = {
1230058,
},
["Aln'hara Pikestaff"] = {
1230059,
},
["Aln'hara Cane"] = {
1230060,
},
["Aln'hara Lantern"] = {
1230061,
},
["Aln'hara Sprigshot"] = {
1230062,
},
["Darkmoon Dominion: Blood"] = {
1230070,
},
["Darkmoon Dominion: Rot"] = {
1230071,
},
["Darkmoon Dominion: Hunt"] = {
1230072,
},
["Darkmoon Dominion: Void"] = {
1230073,
},
["Darkmoon Sigil: Blood"] = {
1230074,
},
["Darkmoon Sigil: Rot"] = {
1230075,
},
["Darkmoon Sigil: Hunt"] = {
1230076,
},
["Darkmoon Sigil: Void"] = {
1230077,
},
["Transcribe: Void"] = {
1230078,
},
["Inscribe: Void"] = {
1230079,
},
["Transcribe: Rot"] = {
1230080,
},
["Inscribe: Rot"] = {
1230081,
},
["Transcribe: Hunt"] = {
1230082,
},
["Inscribe: Hunt"] = {
1230083,
},
["Transcribe: Blood"] = {
1230084,
},
["Inscribe: Blood"] = {
1230085,
},
["Casting from the Restored Notebook"] = {
1230096,
1240764,
},
["[DNT] Hold Loop High Priority"] = {
1230103,
},
["Thieving Scurrier"] = {
1230104,
},
["Reevaluate"] = {
1230111,
},
["Event End"] = {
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
["Summon Destien"] = {
1230149,
},
["[DNT] Scoreboard - End - Calculation"] = {
1230152,
1253231,
},
["Killing Streak"] = {
1230153,
1230916,
},
["Void Beam - Between Wards 1 and 2 [DNT]"] = {
1230159,
},
["Mortal Fragility"] = {
1230168,
},
["Destien Guardian Aura"] = {
1230175,
},
["Threadis Guardian Aura"] = {
1230176,
},
["Skibbles Guardian Aura"] = {
1230177,
},
["Kitzy Guardian Aura"] = {
1230178,
},
["Summon Theadis"] = {
1230182,
},
["Summon Kitzy"] = {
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
["[DNT] Void Frayed Hand"] = {
1230211,
},
["Consume Severum's Sigil"] = {
1230214,
},
["Summon Goblin Hunter"] = {
1230220,
},
["Howling Blades"] = {
1230223,
},
["Experimental Sample"] = {
1230227,
},
["[DNT] Alleria Kill Arena Combatant"] = {
1230232,
},
["Gathering Information"] = {
1230233,
},
["Phase Transition P2 -> P1B"] = {
1230234,
},
["[DNT] Kill Arena Combatant - Periodic"] = {
1230235,
},
["Manaforge Translocator"] = {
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
["Aligning Ward"] = {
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
["Summon Dracthyr Evoker"] = {
1230260,
},
["Netherblast"] = {
1230261,
},
["[DNT] Torentia Phase Aura"] = {
1230262,
},
["Icy Onslaught"] = {
1230272,
1230273,
},
["[DNT] Summon Beast"] = {
1230282,
1270252,
},
["Northwinds"] = {
1230284,
},
["Extract Pheromone"] = {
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
["Escaping Civilians"] = {
1230356,
1230363,
},
["[DNT] Face Random Direction"] = {
1230359,
},
["Radiant Acumen"] = {
1230366,
},
["[DNT] Pseudopod Cosmetic"] = {
1230368,
},
["Quick Peridot"] = {
1230437,
},
["Deadly Peridot"] = {
1230439,
},
["Masterful Peridot"] = {
1230440,
},
["Versatile Peridot"] = {
1230441,
},
["Flawless Quick Peridot"] = {
1230442,
},
["Flawless Deadly Peridot"] = {
1230443,
},
["Flawless Masterful Peridot"] = {
1230444,
},
["Flawless Versatile Peridot"] = {
1230445,
},
["Quick Lapis"] = {
1230446,
},
["Deadly Lapis"] = {
1230447,
},
["Masterful Lapis"] = {
1230448,
},
["Versatile Lapis"] = {
1230449,
},
["Flawless Quick Lapis"] = {
1230450,
},
["Flawless Deadly Lapis"] = {
1230451,
},
["Flawless Masterful Lapis"] = {
1230452,
},
["Flawless Versatile Lapis"] = {
1230453,
},
["Quick Amethyst"] = {
1230454,
},
["Deadly Amethyst"] = {
1230455,
},
["Masterful Amethyst"] = {
1230456,
},
["Versatile Amethyst"] = {
1230457,
},
["Flawless Quick Amethyst"] = {
1230458,
},
["Flawless Deadly Amethyst"] = {
1230459,
},
["Flawless Masterful Amethyst"] = {
1230460,
},
["Flawless Versatile Amethyst"] = {
1230461,
},
["Quick Garnet"] = {
1230462,
},
["Deadly Garnet"] = {
1230463,
},
["Masterful Garnet"] = {
1230464,
},
["Versatile Garnet"] = {
1230465,
},
["Flawless Quick Garnet"] = {
1230466,
},
["Flawless Deadly Garnet"] = {
1230467,
},
["Flawless Masterful Garnet"] = {
1230468,
},
["Flawless Versatile Garnet"] = {
1230469,
},
["Powerful Eversong Diamond"] = {
1258209,
},
["Telluric Eversong Diamond"] = {
1258210,
},
["Kaleidoscopic Prism"] = {
1230474,
},
["Sin'dorei Lens"] = {
1230475,
},
["Sunglass Vial"] = {
1230476,
},
["Prismatic Focusing Iris"] = {
1252383,
},
["Harandar Peridot Prism"] = {
1230481,
},
["Amani Lapis Prism"] = {
1230482,
},
["Tenebrous Amethyst Prism"] = {
1230483,
},
["Sanguine Garnet Prism"] = {
1230484,
},
["Masterwork Sin'dorei Band"] = {
1230485,
},
["Masterwork Sin'dorei Amulet"] = {
1230486,
},
["Gleaming Copper Band"] = {
1230489,
},
["Nocturnal Charm"] = {
1230490,
},
["Silvermoon Focusing Shard"] = {
1230491,
},
["Silvermoon Loupes"] = {
1230492,
},
["Fantastic Font Focuser"] = {
1230493,
},
["Bold Biographer's Bifocals"] = {
1230494,
},
["Monologuer's Chalice"] = {
1230499,
1235264,
1235266,
},
["[DNT] Pseudopod Eject"] = {
1230508,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Glubtok"] = {
1230514,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Walden"] = {
1230516,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Silverlaine"] = {
1230518,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Gargolmar"] = {
1230519,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Thespia"] = {
1230520,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Steamrigger"] = {
1230521,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Foe Reaper"] = {
1230522,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Chrono-Lord"] = {
1230523,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Broggok"] = {
1230524,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Rattlegore"] = {
1230525,
},
["Increment Quest Objective (DNT)"] = {
1230528,
},
["Rommath Anim [DNT]"] = {
1230540,
},
["Against the Dark Horde"] = {
1230541,
1230542,
},
["Taking Projector"] = {
1230543,
},
["Spore-flecked"] = {
1230544,
},
["[DNT] Fungal Feast"] = {
1230546,
},
["[DNT] Void Gate Destroyed"] = {
1230547,
},
["Niblet"] = {
1230555,
},
["Void Flesh"] = {
1230553,
1230556,
},
["\"Challenging\" Hot Dog"] = {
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
["Race Times: Oasis Overdrive"] = {
1230599,
},
["Ethereal Core"] = {
1230600,
1230648,
},
["Portal Set [DNT]"] = {
1230602,
},
["Book in Dog Mouth"] = {
1230607,
},
["Dazing Gauntlet"] = {
1230608,
},
["Assign Portal World States [DNT]"] = {
1230618,
},
["Nullbpmb - Override"] = {
1230627,
},
["Tracking Aura - Cooking [DNT]"] = {
1230629,
1240295,
},
["Odd Infection"] = {
1230631,
},
["[DNT] Frayed Thread Acquired Aura"] = {
1230644,
},
["Satchel of Carved Ethereal Crests"] = {
1245639,
},
["DUMMY - You're in a Dome! [DNT]"] = {
1230672,
},
["Spaghettification"] = {
1230674,
1230675,
},
["[DNT] Scrying End Summon"] = {
1230682,
},
["[DNT] Monstrous Voidscythe Attack"] = {
1230684,
},
["Righteous Faith"] = {
1230685,
},
["Let's Head Back"] = {
1230686,
},
["[DNT] Gorging - Anim"] = {
1230687,
},
["Ordered Vigilance"] = {
1230688,
},
["[DNT] Gorging - Meat"] = {
1230689,
},
["Cosmic Crush"] = {
1230692,
},
["[DNT] Fear Area"] = {
1230694,
},
["DUMMY - You're Crossing a Dome Threshold! [DNT]"] = {
1230701,
},
["Void Gorged"] = {
1230707,
},
["Sand Devil"] = {
1230713,
},
["[DNT] Gorged with Strife Proc Aura"] = {
1230715,
},
["Distribute Lots of Leaflets"] = {
1230718,
},
["Refulgent Copper Ingot"] = {
1230761,
},
["Gloaming Alloy"] = {
1230762,
},
["Sterling Alloy"] = {
1230763,
},
["Thalassian Master Repair Hammer"] = {
1230765,
},
["Murder Row Fleet Feet"] = {
1237361,
},
["Knight-Commander's Palisade"] = {
1239399,
},
["Murder Row Fishhook"] = {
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
["Summon Bronze Drake"] = {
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
["[DNT] Lothraxion Fire Fists"] = {
1230803,
},
["Camberon Explains His Cauldron"] = {
1230805,
},
["Entropic Extract"] = {
1230854,
},
["Composite Flora"] = {
1230855,
1248781,
},
["Wondrous Synergist"] = {
1230856,
},
["Voidlight Potion Cauldron"] = {
1230857,
},
["Light's Preservation"] = {
1230858,
},
["Potion of Recklessness"] = {
1248832,
},
["Draught of Rampant Abandon"] = {
1230860,
1248834,
},
["Primal Philosopher's Stone"] = {
1230861,
1244876,
},
["Potion of Devoured Dreams"] = {
1230862,
1248831,
},
["Potion of Zealotry"] = {
1230863,
1248796,
},
["Lightfused Mana Potion"] = {
1230865,
1244942,
},
["Silvermoon Health Potion"] = {
1230866,
},
["Void-Shrouded Tincture"] = {
1230867,
1248839,
},
["Refreshing Serum"] = {
1230868,
},
["Light's Potential"] = {
1230869,
1243219,
},
["Haranir Phial of Finesse"] = {
1230870,
},
["Haranir Phial of Ingenuity"] = {
1230872,
1248848,
},
["Haranir Phial of Perception"] = {
1248849,
},
["Cauldron of Sin'dorei Flasks"] = {
1230874,
},
["Flask of Thalassian Resistance"] = {
1230875,
},
["Flask of the Magisters"] = {
1230876,
1248845,
},
["Flask of the Blood Knights"] = {
1230877,
1248842,
},
["Flask of the Shattered Sun"] = {
1230878,
1248840,
},
["Magister's Alchemist Stone"] = {
1230885,
},
["Enlightenment Tonic"] = {
1230886,
},
["Transmute: Mote of Wild Magic"] = {
1230887,
},
["Transmute: Mote of Pure Void"] = {
1230888,
},
["Transmute: Mote of Primal Energy"] = {
1230889,
},
["Transmute: Mote of Light"] = {
1230890,
},
["Box of Rocks"] = {
1230891,
},
["Bouquet of Herbs"] = {
1230892,
1248784,
},
["School of Gems"] = {
1230893,
1248787,
},
["Lothraxion's Holy Flame"] = {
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
["Enter GM3"] = {
1230920,
},
["Nexus Detonation"] = {
1232115,
1232129,
1232208,
1232209,
1232212,
},
["In Progress State"] = {
1230928,
},
["Domanaar Stronghold"] = {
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
["Installing Engine"] = {
1230981,
},
["Installing Exhaust"] = {
1230982,
},
["Installing Battery"] = {
1230983,
},
["Installing Seat"] = {
1230984,
},
["Installing Wheels"] = {
1230985,
},
["Installing Handlebars"] = {
1230986,
},
["Learn Spell: Voidfire Deathcycle"] = {
1230987,
1231019,
},
["Fission"] = {
1231004,
1231005,
},
["Summon Arcane Manifestation"] = {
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
["Crash!"] = {
1231032,
},
["Tracking Aura - Gathering [DNT]"] = {
1231034,
1240296,
},
["[DNT] Phase Rampager"] = {
1231039,
},
["Move?"] = {
1231041,
},
["Weapons!"] = {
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
["Tail Flip"] = {
1231061,
},
["Abundant Kickstart"] = {
1231062,
},
["Tagged for Extraction"] = {
1231063,
},
["Get Back in the Fight!"] = {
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
["Quizzical Help"] = {
1231115,
},
["Summon Army"] = {
1231116,
},
["Quizzical Life"] = {
1231117,
},
["Quizzical Boost"] = {
1231118,
},
["[DNT] Interact Buffer"] = {
1231125,
},
["Midnight Prospecting"] = {
1231127,
},
["Midnight Crushing"] = {
1231132,
},
["Null Breath"] = {
1238895,
1247555,
},
["[DNT] Velf Carry Box"] = {
1231145,
},
["Oblivion Claws"] = {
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
["Black Blood Blower"] = {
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
["Push the Button!"] = {
1231257,
},
["Felfire Core"] = {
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
["Fireworks!"] = {
1231271,
},
["Revealed!"] = {
1231279,
},
["AI Brains - WALean Upper, Stand Lower - Breakable (DNT)"] = {
1231290,
},
["Summon Swarmer"] = {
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
["Summoning Void Scryer"] = {
1231300,
},
["Shadowguard Assassin"] = {
1231307,
},
["Equip Untethered Weapon"] = {
1231308,
},
["Wind Grasp"] = {
1231318,
1231319,
},
["Pull Down Statue Creature Effect [DNT]"] = {
1231325,
},
["Shattered Core"] = {
1231328,
1231334,
},
["Ima Bird"] = {
1231331,
},
["Rally the Pack"] = {
1231333,
1241599,
},
["Relic of Power"] = {
1231340,
1232265,
},
["Summon Relic"] = {
1231344,
1231345,
},
["[DNT] Node and Wires Visibility"] = {
1231348,
},
["Mana Gorge"] = {
1231352,
},
["Equipping Untethered Weapon"] = {
1231354,
},
["Mana Feast"] = {
1231361,
1242629,
1244644,
},
["Follow Periodic"] = {
1231364,
},
["Signal Kuri"] = {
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
["Obtain Mask"] = {
1231372,
},
["[DNT] Accept Quest Credit - Legion Remix - Paladin Craft Barding Cover"] = {
1231373,
},
["Move to Console"] = {
1231391,
1231392,
1231393,
},
["[DNT] Demoralizing Shout - Cosmetic"] = {
1231395,
},
["Phase-Hardened"] = {
1231396,
},
["Silk Blast"] = {
1231403,
},
["[DNT] 11.2 - Karesh - Eco Dome - Sound Squisher"] = {
1231410,
},
["Turbulent Void"] = {
1231412,
},
["Discarded Land Mine"] = {
1231413,
},
["[DNT] Gomphusta Decay"] = {
1231415,
},
["Smoldering Devotion"] = {
1231437,
},
["Disposing of Explosives"] = {
1231440,
1231627,
},
["Not Sneaking"] = {
1231442,
1235117,
},
["Errant Explosion"] = {
1231443,
1231446,
1231478,
1231496,
},
["Sanding"] = {
1231447,
},
["Scry Highlight [DNT]"] = {
1231450,
},
["Ping Bunny for Objective"] = {
1231452,
},
["Get Zarat's Head"] = {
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
["Zapper's Zapper"] = {
1231499,
1238945,
},
["Vengeful Fury"] = {
1231506,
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
["Start Console"] = {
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
["Marking with Flare"] = {
1231576,
},
["[DNT] Ping Stormrider"] = {
1231577,
},
["[DNT] Destroy Ping"] = {
1231606,
},
["Void Swarm"] = {
1231610,
1231680,
},
["Swarming Void"] = {
1231613,
1231679,
},
["Cancel Tether [DNT]"] = {
1231619,
},
["Enspored"] = {
1231626,
},
["Behold!"] = {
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
["Kickbomb"] = {
1231631,
},
["[DNT] Maintain Scry Highlight Aura"] = {
1231640,
},
["Disturbed Sands"] = {
1231664,
},
["Stomp Kelp"] = {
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
["Calculated Recuperation"] = {
1231690,
},
["Untethered Charge"] = {
1231691,
},
["Prey Teleport - Eversong - Suncrown [DNT]"] = {
1231693,
},
["Extinguish The Stars"] = {
1231716,
1231717,
},
["Activate Manaforge 01"] = {
1231718,
},
["Boss Energize"] = {
1231724,
1254022,
},
["Defeated Aura"] = {
1231725,
},
["[DNT] Maella Backflip"] = {
1231727,
},
["Tasting"] = {
1231747,
1266884,
},
["[DNT] Anims: AdvFly Replacements to Fly"] = {
1231756,
},
["Mana Tangle"] = {
1233160,
1233372,
1233792,
},
["Repeatable Event - Dastardly Duos - Achievement Created enough tombstones"] = {
1231766,
},
["Fly to Krasus' Landing"] = {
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
["Dark Alacrity"] = {
1231804,
},
["Uncontrolled"] = {
1231811,
},
["Vehicle Destroyed- Teleport"] = {
1231812,
1232471,
1232629,
},
["Inspect Ward"] = {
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
["Call Out the Baddies"] = {
1231828,
},
["Call Out the Baddies 2"] = {
1231829,
},
["[DNT] Lamplighter's Torch"] = {
1231830,
},
["Call Out the Baddies 3"] = {
1231831,
},
["Placing Manacell"] = {
1231846,
},
["[DNT] Hold Chest"] = {
1231848,
},
["Fade In/Out"] = {
1231857,
1232472,
1232630,
1232750,
},
["Ping Ethereal Game Object [DNT]"] = {
1231861,
},
["Attuning Wardbreaker"] = {
1231862,
1231864,
},
["Shockwave Slam"] = {
1231871,
1240005,
},
["Lance Throw"] = {
1231875,
},
["Teleport From the Future"] = {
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
["Voidstar"] = {
1231909,
1231921,
1231925,
1232397,
},
["Corespark Impale"] = {
1231915,
1231917,
1231919,
1257112,
1257113,
1257115,
},
["[DNT] Push Item Template"] = {
1231926,
},
["[DNT] Give Khaz Algar Orphan Whistle"] = {
1231927,
},
["Remove Skibbles Guardian Aura"] = {
1231928,
},
["Skibbles's Sword"] = {
1231943,
},
["Silk Drip"] = {
1231944,
},
["Destien's Glasses"] = {
1231945,
1234028,
},
["Barrier Swap"] = {
1231949,
},
["Attune Wrappings"] = {
1231955,
},
["Enchant Silk"] = {
1231956,
},
["Write Letter Sound + Work emote [DNT]"] = {
1231959,
},
["Threadis's Bot"] = {
1231965,
},
["Threadis's Rocket Drill Picture"] = {
1231966,
},
["Threadis's Cast Web"] = {
1231967,
},
["Security's Held Clipboard"] = {
1231968,
1263159,
},
["Wrapping up the Food!"] = {
1231970,
},
["Nerubian Silk Weaving"] = {
1231971,
},
["Complete Wonderous Weave Puzzle [DNT]"] = {
1231972,
},
["Remove Destien Guardian Aura"] = {
1231974,
},
["Remove Threadis Guardian Aura"] = {
1231975,
},
["Remove Kitzy Guardian Aura"] = {
1231976,
1234241,
},
["Versatile Arcanocrystal Cluster"] = {
1231978,
},
["Azshara's Riptide"] = {
1231979,
1231980,
},
["Legion's Brand"] = {
1231981,
1234402,
1234403,
1234404,
1234405,
1234406,
},
["Fel Touched"] = {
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
["Mark of the Prey"] = {
1231992,
},
["Sleep While Sitting Chair"] = {
1231996,
1303845,
},
["Untethered Xy'bucha"] = {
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
["Visions"] = {
1232011,
},
["Serrated Fists"] = {
1232012,
},
["[DNT] Water Pool"] = {
1232016,
},
["Prey Affix: Grounded!"] = {
1232035,
},
["[DNT] Astre Void Transform"] = {
1232042,
},
["Scroll in Cat Mouth"] = {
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
["Fashion Sin"] = {
1232110,
},
["Scale the Spire"] = {
1232123,
1232124,
1232174,
},
["Combat Phase Aura [DNT]"] = {
1232131,
},
["Failsafe Casting"] = {
1232147,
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
["Echo of the Prowler"] = {
1232206,
},
["[DNT] Arena Transition Stumble"] = {
1232210,
},
["Awakening Manifestations"] = {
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
["Echo of the Lumberer"] = {
1232223,
},
["[DNT] Bubble Attack Target Finder"] = {
1232224,
},
["[DNT] Bubble Attack Periodic Aura"] = {
1232226,
},
["Shadowtrade Imports"] = {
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
["Shadowtrade Import"] = {
1232231,
1232652,
1232659,
1232665,
},
["[DNT] Override Aura - Bear"] = {
1232233,
},
["Drinking Tea"] = {
1232236,
1232264,
1282991,
},
["Temporal Retaliation"] = {
1232259,
1234417,
1257172,
},
["Floating Book"] = {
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
["Friendly Fire"] = {
1232294,
},
["[DNT] Summon Arator"] = {
1232296,
1232297,
1232347,
},
["Play Nice, Play Fair"] = {
1232299,
1234016,
},
["Combat Anim [DNT]"] = {
1232304,
},
["Send to Taplist"] = {
1232314,
},
["Null Mantle"] = {
1232315,
1263269,
},
["Arator Summon"] = {
1232341,
},
["Remove Collector Energize"] = {
1232342,
},
["Void Screech"] = {
1232343,
1232348,
1232359,
},
["Lady Liadrin Dragonhawk"] = {
1232344,
},
["[DNT] Cancell All"] = {
1232350,
},
["Rogue Appears"] = {
1232357,
},
["Suffocating Void"] = {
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
["Dread Mortar"] = {
1232399,
1232404,
1232405,
},
["Quick Arcanocrystal Cluster"] = {
1232416,
},
["[DNT] Umbric Create Portal"] = {
1232417,
},
["Deadly Arcanocrystal Cluster"] = {
1232418,
},
["Masterful Arcanocrystal Cluster"] = {
1232419,
},
["Hungering Shard of Ancient Mana"] = {
1232420,
},
["Energized Ley Crystal"] = {
1232421,
},
["Blossom of the Emerald Dream"] = {
1232422,
},
["Mana Gem of the Kirin Tor"] = {
1232423,
},
["Blessed Argunite"] = {
1232424,
},
["Fortified Arcanocrystal Shard"] = {
1232425,
},
["Powerful Arcanocrystal Shard"] = {
1232426,
},
["Remix Time"] = {
1232427,
1236723,
},
["Push Action Set to Guard"] = {
1232428,
},
["[PH] Placeholder"] = {
1232430,
},
["[DNT] Torentia Death Cosmetic"] = {
1232431,
},
["Battle-Weary"] = {
1232434,
},
["Deposit Resources"] = {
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
["Cove Seagull Appears"] = {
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
["Collector Alive"] = {
1232460,
},
["Cosmetic - Void Breath"] = {
1232461,
},
["Grasp of Emptiness"] = {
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
["Deactivate Manaforge"] = {
1232468,
},
["Fear of Seagulls"] = {
1232469,
},
["Kal'shin"] = {
1232474,
1232475,
},
["Epoch Memento"] = {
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
["Scornful"] = {
1232506,
},
["[DNT] Cancel Q07 Spells"] = {
1232511,
},
["Brewgarden - Cooking aura - Pretzels [DNT]"] = {
1232512,
},
["Arcane Collector"] = {
1232518,
},
["[DNT] Summon Lothraxion"] = {
1232523,
1232530,
},
["[DNT] Lorewalker Cho Reading"] = {
1232526,
},
["Placing Festival Hot Air Balloon"] = {
1232532,
},
["Ping Arator to STOP Supporting Void Elf"] = {
1232537,
},
["Radiating Power"] = {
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
["Knockback Trigger"] = {
1232573,
1242372,
1250184,
1250196,
1250198,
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
["Volatile Outburst"] = {
1232611,
1243151,
},
["Pillars of Light"] = {
1232616,
},
["Doubly Ailing"] = {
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
["Barnyard Frenzy"] = {
1232660,
1232661,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Fade Away (Hufton)"] = {
1232662,
},
["Azure Sea Skiff"] = {
1232668,
1232669,
},
["Cosmetic - Nod Off Standing Sleep Zzz"] = {
1232672,
},
["Aligned Views - Combat Phase"] = {
1232675,
},
["Light Deflection"] = {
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
["Festival Hot Air Balloon"] = {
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
["Broken Aegis"] = {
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
["Summon Xy'guts"] = {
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
["Lindormi's Aid"] = {
1232726,
},
["Brewgarden - Cooking vehicle - Pretzels [DNT]"] = {
1232730,
},
["Hermit's Whistle"] = {
1232731,
},
["Maintain Xy'guts"] = {
1232732,
},
["Brewfest pretzels - leave vehicle [DNT]"] = {
1232733,
},
["Wildspeaker"] = {
1232739,
},
["12.0 Z4 - Bladeburrows - Void Touched Creature (DAS)"] = {
1232746,
},
["[DNT] [AUTOGEN] Add Decor 1080 To Storage"] = {
1232747,
},
["Ethereal Barrel Carry"] = {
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
["Brood Dreadcall"] = {
1232765,
1232766,
1232767,
},
["[DNT] Void Dissolve Out/In 1 Second"] = {
1232768,
},
["Shrouding Allies"] = {
1232777,
},
["Umbral Beckoning"] = {
1232778,
1232779,
1232780,
1232787,
1232789,
1232790,
},
["Bursting Emptiness"] = {
1255392,
1255402,
1260057,
1260059,
},
["[DNT] Meditation Orb"] = {
1232786,
},
["[DNT] Meditation Missile"] = {
1232788,
},
["[IGC] The Fall"] = {
1232793,
},
["Metal Pile"] = {
1232804,
},
["[DNT] Unraveling Sands Override"] = {
1232809,
},
["[DNT] Check Remove Extra Legion Trash"] = {
1232811,
},
["Obliterum Portal"] = {
1232812,
1232813,
},
["[DNT]Flaming Wreckage"] = {
1232821,
},
["\"Borrowed\" Artifact Weapon"] = {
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
["Neighborhood Initiative"] = {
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
["Phenomenal Cosmic Power"] = {
1232888,
},
["Lycara's Inspiration"] = {
1232897,
},
["[DNT] AI Brain - Musician"] = {
1232911,
},
["[DNT] Ping Portal Clone"] = {
1232923,
},
["Wrapreaper"] = {
1232929,
},
["<DNT> Searing Light Aura [Unused]"] = {
1232930,
},
["Blood of K'aresh"] = {
1232935,
1232940,
},
["[DNT] [AUTOGEN] Add Decor 1081 To Storage"] = {
1232936,
},
["[DNT] Shredclaw Collar"] = {
1232937,
},
["Echoing Soul"] = {
1232941,
},
["Relic"] = {
1232943,
1234292,
1234293,
1272675,
},
["[DNT] Jump Forward"] = {
1232949,
},
["Kourth's Shield"] = {
1232950,
},
["12.0 Max Campaign - Ch 1 - Dissolve out cosmetic aura"] = {
1232951,
},
["[DNT] [AUTOGEN] Add Decor 1083 To Storage"] = {
1232954,
},
["Unmatched Precision"] = {
1232955,
},
["[DNT] Quest Cancelled"] = {
1232956,
},
["Mountainfist's Shield"] = {
1232962,
},
["Phase Image"] = {
1232964,
1232966,
1232970,
1232972,
1239901,
1239902,
1239924,
1239925,
},
["Kill Blast"] = {
1233014,
},
["[DNT] Emote State - Sit"] = {
1233024,
},
["[DNT] Emote State - Sleep"] = {
1233026,
},
["Void Surge contamination"] = {
1233030,
},
["Phase Transition P2 -> P3"] = {
1233072,
1258965,
},
["Dark Singularity"] = {
1241296,
},
["Ride Rook"] = {
1233082,
},
["[DNT] I'm Busy (Moving Cancels)"] = {
1233090,
},
["Q07a - Gossip Controller Aura + Send Event + Drone Kill Credit [DNT]"] = {
1233094,
},
["Whispers of the Void"] = {
1233436,
},
["[DNT] Shredclaw Leash"] = {
1233101,
},
["Deactivate Manaforge Final Phase"] = {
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
["Recycle Potions"] = {
1233129,
},
["Recycle Flasks"] = {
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
["Phase Skimming"] = {
1233167,
},
["Retrieve Stolen Tech"] = {
1233169,
1248988,
1249000,
},
["Holy Restraints"] = {
1233178,
1233269,
},
["[DNT] Show Torentia Attention Widget"] = {
1233183,
},
["11.2 Ka'resh - Quest \"Stealing What is Ours\" - Packed Blue Berry (MDE)"] = {
1233192,
},
["Clinging Wrath"] = {
1233194,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q2Q3 Accepted (DAS)"] = {
1233200,
},
["Synthesis Synergy"] = {
1233201,
1233203,
1233205,
1233206,
},
["Packing"] = {
1233208,
},
["Summon Blue Barry"] = {
1233210,
1233211,
},
["Common Fit"] = {
1233212,
},
["Uncommon Fit"] = {
1233213,
},
["Common Witch"] = {
1233215,
},
["Rare Witch"] = {
1233216,
},
["Uncommon Witch"] = {
1233217,
},
["Epic Witch"] = {
1233219,
},
["Legendary Witch"] = {
1233221,
},
["Rare Slayer"] = {
1233228,
},
["Uncommon Slayer"] = {
1233229,
},
["Legendary Slayer"] = {
1233234,
},
["Epic Slayer"] = {
1233235,
},
["Common Slayer"] = {
1233236,
},
["Summon Escaped Import"] = {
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
["Blisterburst"] = {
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
},
["Start Conversation if conditions are tru e[DNT]"] = {
1233258,
},
["Charge Blast"] = {
1233259,
},
["Activate Manaforge 02"] = {
1233260,
},
["Durable Information Securing Container"] = {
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
["Accretion Disk"] = {
1233266,
1233397,
},
["Lunar Eclipse"] = {
1233272,
},
["Summon Mice"] = {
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
["Offer Kafaccino"] = {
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
["Solar Eclipse"] = {
1233346,
},
["Wrap Tear"] = {
1233352,
},
["Lunar Eclipse Override"] = {
1233353,
},
["[DNT] Name and Weapon Override: Seething Ultradon"] = {
1233356,
},
["Eradicating Arcanocore"] = {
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
["Mad Shriek"] = {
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
["Holding a Mouse"] = {
1233446,
1233449,
1234003,
},
["Arcane Essence"] = {
1233450,
},
["Rolling Rampage"] = {
1233460,
1233461,
1234099,
1234100,
},
["Void Beam to Bunny [DNT]"] = {
1233469,
},
["Umbral Tether"] = {
1233482,
1233953,
},
["Rip and Slice"] = {
1233471,
1233472,
1233474,
1269413,
1311778,
},
["Locus-Walker Gives [DNT]"] = {
1233473,
},
["Blood Rune"] = {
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
["Mouse Paste"] = {
1233499,
},
["[DNT] Cosmetic Relic Aura"] = {
1233522,
},
["[DNT] Relic Channel"] = {
1233524,
},
["Holy Dissolve In"] = {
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
["Shred Defense"] = {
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
["Stealing Supplies"] = {
1233555,
},
["Density"] = {
1233557,
},
["[DNT] Cosmetic Fog"] = {
1233565,
1235240,
},
["Uncommon Inquisitor"] = {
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
["Silverstrike Arrow"] = {
1257540,
1257575,
1259872,
1278954,
},
["Story Time Audience"] = {
1233604,
},
["Create Storytime Zone"] = {
1233611,
},
["Cosmetic - Sleep Zzz - Breath - (JKM)"] = {
1233626,
},
["[DNT] Missile Test"] = {
1233634,
},
["Spawn Wood"] = {
1233635,
1233638,
},
["Teleport Home"] = {
1233637,
},
["Tasty Mushroom Soup"] = {
1233641,
},
["Nether Prism"] = {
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
["Legendary Fit"] = {
1233686,
},
["Rare Fit"] = {
1233687,
},
["[DNT] Collector Channel"] = {
1233688,
},
["Silver Residue"] = {
1235013,
1235014,
1235015,
1239647,
},
["11.2 Delves - Fungarians01 - V04 - Power Pylon: Summon Collision (Hufton)"] = {
1233692,
},
["Escorting Nadia"] = {
1233697,
},
["Summon Nadia"] = {
1233698,
},
["Naran's Everdisc"] = {
1233775,
1234283,
},
["[DNT] Cosmetic - Sleeping Frog"] = {
1233776,
},
["Nadia's Watchful Eye"] = {
1233779,
},
["Wall Visual Stalker 6 Beam"] = {
1233780,
},
["Ping Nadia to Heal You"] = {
1233781,
},
["[DNT] Cancel SAW"] = {
1233785,
},
["Icy Terrain"] = {
1233786,
},
["Dark Hand"] = {
1233787,
},
["Frightened!"] = {
1233788,
},
["Wall Visual Stalker 7 Beam"] = {
1233796,
},
["Phased Ethereal Bow"] = {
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
["Trapping Lynx"] = {
1233806,
1233821,
},
["Rift Walk"] = {
1233833,
1233843,
1248003,
1248004,
},
["[DNT] Override Name: Ravenous Predator"] = {
1233836,
},
["Void Beam to Ward Focus [DNT]"] = {
1233845,
},
["11.2 Delves - Fungarians01 - V04 - Scenario: Set Step (Hufton)"] = {
1233856,
},
["Warp Mind"] = {
1233857,
},
["[DNT] Burning Spectator"] = {
1233858,
},
["[DNT] Summon Legion Portal"] = {
1233859,
},
["Null Corona"] = {
1238183,
},
["Ping Nadia to Slowfall"] = {
1233874,
},
["12.0 Max Campagn - Ch 1 - Q07 - COSMETIC - Void Ambiance"] = {
1233879,
},
["Ping Nadia to Endpoint next to Alleria"] = {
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
["Sheltered"] = {
1233904,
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
["Drift"] = {
1233916,
},
["Crystaline Overcharge"] = {
1233917,
},
["[DNT] Remix Artifact Weapon"] = {
1250213,
},
["Ping Freed Void Elf"] = {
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
["Void Ward"] = {
1233960,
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
["Blackwater Swing"] = {
1233980,
},
["Ping Ethereal Fodder"] = {
1233985,
},
["[DNT]Fall Damage Reduction Aura"] = {
1233994,
},
["Roar of the Lynx"] = {
1233995,
},
["Hold Mining Tool"] = {
1234001,
},
["Wind of the Eagle"] = {
1234004,
},
["Holy Ram"] = {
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
["Earthshatter Slam"] = {
1235123,
1253268,
1270428,
},
["Environment Test"] = {
1234023,
},
["Portal: Return to Dalaran"] = {
1234038,
},
["DNT Repeatable Event - Dastardly Duos - Firework Tank (Pyro Machine) Death"] = {
1234043,
},
["[DNT] Beam Origin"] = {
1234045,
},
["Shadowquake"] = {
1234053,
},
["Mana Revitalization"] = {
1234059,
1234311,
},
["Brew Bash"] = {
1234060,
},
["Bone Pile"] = {
1234068,
1276319,
1276498,
1276502,
1276504,
1276506,
1276510,
1278748,
1278749,
1278994,
},
["Meat Pile"] = {
1234070,
},
["Coaxing"] = {
1234073,
},
["Coax Pet Ping (DNT)"] = {
1234075,
1234080,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Teleport (RPS)"] = {
1234076,
},
["Void Fade"] = {
1234079,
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
["Carrying Funny Candle"] = {
1234107,
},
["[DNT] Scry Outline Hostile"] = {
1234111,
},
["[DNT] Scrying Outline Target - Hostile"] = {
1234112,
},
["Dome of the Vanguard (Small)"] = {
1234122,
},
["Void Summons"] = {
1234124,
},
["Dome of the Vanguard (Large)"] = {
1234125,
},
["Mana Ray Collection Completed"] = {
1234190,
},
["Mana Ray Collection Abandon"] = {
1234191,
},
["Exit House"] = {
1234193,
},
["Separating"] = {
1234201,
},
["Mushroom Pile"] = {
1234216,
},
["[DNT] Summon Plants"] = {
1234221,
1234224,
},
["Back Sacks"] = {
1234223,
},
["Spoiled Supplies"] = {
1234233,
1234730,
1234738,
1234843,
},
["Gravitational Distortion"] = {
1234242,
},
["Crushing Gravity"] = {
1234243,
},
["Inverse Gravity"] = {
1234244,
1234252,
1248483,
},
["Multi-Boss Bonus"] = {
1234250,
},
["Maintaining Portal"] = {
1234257,
1241593,
},
["Nightborne Ritual"] = {
1234258,
1234259,
},
["Objective Marker"] = {
1234262,
1234302,
},
["Cosmic Fragility"] = {
1234266,
},
["Reassuring"] = {
1234267,
1251519,
1287985,
},
["Uncover Illusion"] = {
1234272,
},
["Sail to Bel'ameth"] = {
1234276,
},
["[DNT] Artifact Weapon"] = {
1234277,
},
["Present Bow"] = {
1234278,
1234280,
1234285,
1248263,
1248264,
},
["Moonwell Offering"] = {
1234279,
1234288,
1248262,
},
["Present Thas'alann"] = {
1234282,
},
["[DNT] Arena Phase Transition - Begin - Transition Blocker"] = {
1234284,
},
["Highmountain Fortitude"] = {
1234432,
1234683,
},
["Summon Imperatus"] = {
1234289,
},
["Maintain Imperatus"] = {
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
["Defiant Disposition"] = {
1234308,
},
["Defiant Inspiration"] = {
1234309,
},
["Photon Blast"] = {
1234328,
},
["[DNT] Battlefield Portal Cosmetic"] = {
1234322,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static (Hufton)"] = {
1234330,
},
["Mind Eruption"] = {
1234348,
},
["Arcane Inspiration"] = {
1234351,
1242146,
},
["I Am My Scars!"] = {
1234357,
1241996,
1242022,
},
["Touch of Malice"] = {
1234362,
1245385,
},
["Storm Surger"] = {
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
["Drogbar Kindling"] = {
1234377,
1234378,
1234379,
1234380,
1234381,
},
["Flame of Valhallas"] = {
1234387,
1234388,
1234389,
1234390,
1234391,
},
["Azshara's Ire"] = {
1234392,
1234393,
1234394,
1234395,
1234396,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234407,
1234408,
1234409,
1234410,
},
["Volatile Magics"] = {
1234412,
},
["Souls of the Caw"] = {
1234427,
},
["Cosmetic - EmoteTalkSubdued"] = {
1234523,
},
["Mana-Bound Ethergate"] = {
1234692,
},
["[DNT] Arator Attack"] = {
1234528,
},
["Cosmic Maw"] = {
1234529,
1234533,
},
["[DNT] Arator Shield"] = {
1234530,
},
["Etherize"] = {
1234535,
},
["Void Leap"] = {
1234538,
1234555,
1248206,
1248207,
},
["Dimension Glare"] = {
1234539,
1234543,
},
["Tormentor Presence [DNT]"] = {
1234544,
},
["Silversunder Catastrophe"] = {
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
["Silverstrike Barrage"] = {
1276210,
1276211,
},
["Tethers"] = {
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
["Exhilarated"] = {
1234618,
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
["[DNT] Patiently Rewarded"] = {
1235380,
1269522,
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
["Ethereal Attack Pylon"] = {
1235599,
},
["[DNT] Alleria + Lothraxion Arrive - Conditional Event"] = {
1234676,
},
["Ethereal Defense Pylon"] = {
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
["Ravenous Bellow"] = {
1234681,
1235118,
},
["Stone Strength"] = {
1234685,
},
["Shadowbind Lance"] = {
1234777,
1237877,
},
["Reshii Harmonization"] = {
1234690,
},
["Boss Root [DNT]"] = {
1234693,
},
["Grain Masher"] = {
1234697,
1240481,
},
["Unfriendly Skies"] = {
1234707,
1320787,
},
["Cleanse the Chamber"] = {
1234713,
1234733,
1235510,
},
["Astral Antenna"] = {
1239640,
},
["Empty Frost Relic Slot"] = {
1234716,
},
["No Stealth"] = {
1234721,
},
["Primal Slam"] = {
1234729,
},
["Void Osmosis"] = {
1234735,
},
["Rotten Mushroom"] = {
1234740,
1245569,
},
["Spawn Fish Basket"] = {
1234748,
},
["Bedrock Slam"] = {
1234753,
1234778,
},
["Boss Body Connection [DNT]"] = {
1234757,
},
["[DNT] Screenshake and Kill Credit"] = {
1234764,
},
["Armor Specialization"] = {
1234769,
},
["Deepsurge Crash"] = {
1234771,
},
["Cancel All EABs by Label"] = {
1234779,
},
["[DNT] Phase Transition - Pt 00 - Cover"] = {
1234781,
},
["Fertile Loam"] = {
1234782,
1253657,
1253669,
},
["Start Trail 01 (DNT)"] = {
1234784,
1305205,
},
["Reinforce Barrier"] = {
1234788,
},
["[DNT] Phase Transition - Pt 01 - Stun + Sanctuary"] = {
1234789,
},
["Power Through Adversity"] = {
1234791,
},
["[DNT] Phase Transition - Pt 02a - Screen Fade + Teleport"] = {
1234794,
},
["[DNT] summon grain"] = {
1234795,
1240482,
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
["Lightsower Dash"] = {
1234850,
1234851,
1234858,
1235373,
1235542,
},
["Gravity Siphon"] = {
1234853,
1234923,
},
["Return Light"] = {
1234861,
},
["Void Control"] = {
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
["Smashing Charge"] = {
1234888,
1234889,
1234890,
1234917,
1234924,
},
["[DNT] Traits Changed"] = {
1234909,
},
["[DNT] Phase Transition - Alleria - Jump Charge"] = {
1234911,
},
["Empty Fel Relic Slot"] = {
1234912,
},
["Empty Iron Relic Slot"] = {
1234913,
},
["Empty Fire Relic Slot"] = {
1234914,
},
["[DNT] Phase Transition Bunny Cosmetiic"] = {
1234916,
},
["The Void: Creation"] = {
1234921,
1234925,
},
["Warrant"] = {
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
["Temperature Control"] = {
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
["Diamantine Voidcore"] = {
1239233,
1239234,
},
["[DNT] Legion Remix Start"] = {
1235009,
},
["Add a Pinch of Hops"] = {
1235019,
1240484,
},
["[DNT] End Run"] = {
1235025,
},
["Cosmetic Portal Back Piece [DNT]"] = {
1235036,
},
["Resourceful Measures"] = {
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
["Red Right Hand"] = {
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
["Unyielding Stance"] = {
1235047,
},
["[DNT] Shatter Fates"] = {
1235069,
},
["Lay In Wait"] = {
1235091,
},
["[DNT] Ability Cover"] = {
1235098,
},
["Overflowing Supplies"] = {
1235105,
},
["[DNT]Soulfire Convergence"] = {
1235112,
1245008,
},
["Soaring Reshii"] = {
1235114,
1238981,
1238982,
},
["Hearty Bellow"] = {
1235125,
1235127,
},
["Bonespike Slam"] = {
1235192,
},
["Shards of the Void"] = {
1235130,
},
["Rootquake"] = {
1235131,
1235135,
1235142,
},
["War Club"] = {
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
["Manipulate Oblivion"] = {
1235149,
},
["Glasses Test [DNT]"] = {
1235160,
},
["Start Conversation: Ch 2 Q01 Innkeeper [DNT]"] = {
1235166,
},
["Summon Rootland Crabs"] = {
1235168,
},
["Blessing of Jan'alai"] = {
1235170,
1235186,
1235508,
},
["Ancient Growth"] = {
1235171,
1235175,
},
["Rootcrab"] = {
1235172,
},
["[DNT] Light Barrier Aura"] = {
1235174,
},
["Ethereal State"] = {
1235176,
},
["Void Stricken"] = {
1235182,
},
["Abandon Vehicle (0.3 sec)"] = {
1235184,
},
["<DNT> Fire Particles"] = {
1235185,
},
["Mana Intake"] = {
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
["Void Comet"] = {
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
["Anomaly Filament"] = {
1235238,
1235239,
},
["Summon Angler's Anomaly"] = {
1235228,
},
["Cosmic Void Dissolve In"] = {
1235229,
},
["Start Conversation: Q02 Quest Accept [DNT]"] = {
1235247,
},
["<DNT> Target of Halazzi"] = {
1235248,
1235588,
},
["Blessing of Halazzi"] = {
1235249,
1235499,
},
["Lynx Strike"] = {
1235250,
},
["Glaivestorm"] = {
1235255,
1235257,
},
["Phase Rush"] = {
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
["Crafting Simulacrum"] = {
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
["Purged of Dalaran"] = {
1235300,
},
["Burden of Guilt"] = {
1235301,
1269937,
},
["Umbral Gate"] = {
1235302,
1235463,
1235466,
1235467,
},
["Harbinger's Embrace"] = {
1235303,
1235468,
1243348,
},
["Serve Soup"] = {
1235314,
1240306,
},
["Serve Pretzel"] = {
1235315,
1235668,
1240303,
1240545,
},
["The Customer Wants Soup"] = {
1235319,
1240308,
},
["The Customer Wants a Pretzel"] = {
1235323,
1235667,
1240309,
1240544,
},
["Disrupting Screech"] = {
1235326,
},
["Phase Transition None"] = {
1235338,
1261012,
1295074,
},
["Hagar Stay Awhile Heard [DNT]"] = {
1235350,
},
["RP Chat Bubble on Hagar [DNT]"] = {
1235352,
},
["Cosmic Prison"] = {
1235370,
},
["Carrying Shard of Beladar"] = {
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
["Patiently Rewarded"] = {
1235378,
1269521,
},
["[DNT] Test Cancel"] = {
1235381,
},
["Ethereal Seamless Transfer Screen Effect (DNT)"] = {
1235389,
1249575,
},
["Untethered Visuals"] = {
1235398,
},
["Bonespiked"] = {
1235405,
},
["Summon Present"] = {
1235406,
},
["Silkworm Phase Transition Trigger [DNT]"] = {
1235410,
},
["Place Lodestar"] = {
1235412,
},
["Summon Mischievous Present"] = {
1235417,
},
["Silkworm Body Anim Override [DNT]"] = {
1235418,
},
["Darkwell"] = {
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
["Deposit Brew"] = {
1235475,
1236298,
1240541,
1240543,
},
["Deposit Soup"] = {
1235478,
1236295,
1240516,
1240518,
},
["Soup"] = {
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
["Deposit Pretzel"] = {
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
["Astrophysical Jet"] = {
1235490,
1235491,
1237089,
},
["[DNT] Remix Intro Complete"] = {
1235495,
},
["Hide in Bush"] = {
1235496,
},
["Seamless Transfer (DNT)"] = {
1235501,
1235502,
},
["<DNT> Jan'alai visibility"] = {
1235505,
},
["Thick Canopy"] = {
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
["Brand of Ire"] = {
1235527,
},
["Adding Hops"] = {
1235528,
1235547,
1240483,
1240488,
},
["Stop Adding Hops"] = {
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
["Phase Modulation"] = {
1235535,
1235578,
1235580,
1246807,
1249482,
1249679,
},
["Add a Dash of Hops"] = {
1235540,
1240493,
},
["Phase Adjustment"] = {
1235541,
1235543,
1235573,
1235575,
1246329,
},
["Glacial Torment"] = {
1235548,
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
["Lightblossom Beam"] = {
1235564,
1235577,
},
["Phase Conduit - Phase"] = {
1235569,
},
["Portal to Horde Housing District"] = {
1235590,
1288632,
},
["Portal to Alliance Housing District"] = {
1235595,
1288631,
},
["Spear Rain"] = {
1235611,
},
["Akil'zon's Blessing"] = {
1235600,
1235602,
1235605,
},
["Trigger for Lor'themar Moment [DNT]"] = {
1235603,
},
["Channeling Akil'zon's Might"] = {
1235609,
},
["[DNT] Broker Glow"] = {
1235612,
},
["Channeling Halazzi's Might"] = {
1235618,
},
["Channeling Jan'alai's Might"] = {
1235619,
},
["Singularity Eruption"] = {
1235622,
1235624,
},
["Raging Squall"] = {
1235623,
1235625,
1235638,
1270809,
1296649,
},
["Black Eye"] = {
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
["Thornblade"] = {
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
["Blinding Zealotry"] = {
1235659,
},
["[DNT] Guide"] = {
1235662,
},
["Alliance Wagon Decoration [DNT]"] = {
1235663,
},
["Drop Pretzel"] = {
1235671,
1236300,
1240546,
},
["Serving Tutorial - Plate Visual [DNT]"] = {
1235672,
},
["Broken World"] = {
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
["Glory of the Unending Hunt"] = {
1235683,
},
["Domanaar Presence"] = {
1235686,
1235691,
},
["[DNT] Dummy Aura - Pretzel Cooking Table"] = {
1235687,
1240502,
},
["Domanaar Fatigue"] = {
1235688,
},
["Phase Diving - Tutorial - On Quest Accept - Event"] = {
1235690,
},
["Set Energy to 10%"] = {
1235701,
},
["Load Advert"] = {
1235709,
},
["Knead the Dough"] = {
1235710,
},
["Stop Kneading the Dough"] = {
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
["The Emptiness"] = {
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
["Light-Gorged"] = {
1235729,
},
["Orweyna Stay Awhile Heard [DNT]"] = {
1235732,
},
["Fell Off The Asteroid"] = {
1235740,
1235742,
},
["Magister Token Turn-In [DNT]"] = {
1235741,
},
["Lightbloom Overgrowth"] = {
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
["Galactic Pressure"] = {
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
["Etheric Pylon"] = {
1235821,
},
["Add a Handful of Hops"] = {
1235781,
1240494,
},
["Shattering Frostspike"] = {
1235783,
1235786,
1235792,
1235795,
},
["Shadowgrafted"] = {
1235785,
1258365,
1259176,
1264202,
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
["Angered"] = {
1235790,
},
["11.2 Delves - Kobolds01 - V04 - Funny Candle: Cancel Aura (Hufton)"] = {
1235791,
},
["[DNT] Defeat Devourers"] = {
1235794,
},
["Plasma Rift"] = {
1235798,
},
["Defense Ring"] = {
1235799,
},
["Arcane Vitality"] = {
1235801,
1235804,
},
["Light-Scorched Earth"] = {
1235814,
},
["Add Load Need [DNT]"] = {
1235824,
},
["Rune of Polymorph"] = {
1235825,
1235830,
},
["Defense Position"] = {
1235831,
},
["Knead"] = {
1235845,
1240514,
},
["Knead Dough"] = {
1235846,
1240507,
},
["[DNT] Dummy Aura - Kneading complete"] = {
1235847,
1240506,
},
["Wastelander's Torch"] = {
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
["Add Salt"] = {
1235857,
1240505,
},
["Cook the Dough"] = {
1235860,
1240504,
},
["Defense Deploy"] = {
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
["Stirring the Pot"] = {
1235866,
1235867,
1240525,
1240529,
},
["Stop Stirring"] = {
1235868,
1240535,
},
["Oozing Chaos"] = {
1235872,
1235874,
1235876,
},
["Stacks of Stirs [DNT]"] = {
1235873,
1240524,
},
["Stir Counter Clockwise"] = {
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
["Stir Clockwise"] = {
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
["Light Barricade"] = {
1235968,
1244096,
},
["Vengeful Void Barrier"] = {
1235973,
},
["Basket Dog"] = {
1235978,
},
["Screen Shake (All within 40 yards)"] = {
1235979,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Dome - Sound Squisher"] = {
1235984,
1329330,
1329371,
1329377,
},
["Illusory Adornment - Blooming Light"] = {
1236743,
},
["Illusory Adornment - Nature's Embrace"] = {
1236744,
},
["Illusory Adornment - Voidtouched"] = {
1236745,
},
["Charged Bolts"] = {
1236108,
1236109,
1236110,
1241244,
},
["Cauterizing Bolts"] = {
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
["Critical Chain"] = {
1236123,
1236142,
1236272,
1241246,
},
["Spark Burst"] = {
1236124,
1236144,
1236273,
1236936,
1241251,
},
["Electric Current"] = {
1236129,
1236148,
1236276,
1236937,
1236961,
1241243,
},
["Culling"] = {
1236150,
},
["Light Portal Visual [DNT]"] = {
1236171,
},
["Galactic Crush"] = {
1236178,
1236184,
1236187,
1236199,
1236202,
1236203,
1236206,
},
["Handing Over Seed"] = {
1236180,
},
["Rune of Explosive Force"] = {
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
["Galactic Flight"] = {
1236213,
1236230,
1239538,
1252823,
1260268,
1260355,
},
["Dunebreak Leap"] = {
1236244,
1236247,
},
["Death Knight Deathbringer 11.2 Class Set 4pc"] = {
1236992,
},
["Slipping and Slidin"] = {
1236274,
},
["Step 3 Cancel Auras for Boss Fight [DNT]"] = {
1236288,
1252660,
},
["Blizzard's Wrath"] = {
1236323,
},
["Drop Soup"] = {
1236301,
},
["Kill Credit - puzzle 1 - solved [DNT]"] = {
1236303,
},
["Apply RPE Walking (DNT)"] = {
1236321,
},
["Rune of Stasis"] = {
1236322,
1236575,
},
["Channeling Nalorakk's Might"] = {
1236325,
},
["View Next Adventure"] = {
1236329,
},
["[DNT]Frost Cosmetic Missiles"] = {
1236341,
1236344,
},
["Preparing to Strike"] = {
1236342,
},
["Port Detective Grapple"] = {
1236346,
},
["Blessing of Nalorakk"] = {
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
["Renew Ally"] = {
1236386,
},
["Barrier Protection"] = {
1236388,
1236561,
},
["Shaman Farseer 11.2 Class Set 2pc"] = {
1238285,
},
["Shaman Stormbringer 11.2 Class Set 4pc"] = {
1238156,
},
["Runed Refulgent Copper Rod"] = {
1236486,
},
["Runed Brilliant Silver Rod"] = {
1236487,
},
["Thalassian Spellweaver's Wand"] = {
1236489,
},
["Magister's Grand Focus"] = {
1236490,
},
["Thalassian Phoenix Oil"] = {
1236491,
},
["Oil of Dawn"] = {
1236492,
},
["Cosmic Breath"] = {
1236497,
1251624,
},
["Stormarion Citadel"] = {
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
["Port Detective Grapple 2"] = {
1236506,
},
["Blood Elf - Hold Scroll [DNT]"] = {
1236507,
},
["[DNT] Add to Scenario Defense"] = {
1236535,
},
["Fel Detection"] = {
1236550,
1238072,
},
["[DNT] Cosmic Void Warning"] = {
1236552,
},
["Fel Senses"] = {
1236553,
},
["Cosmic Void Dissolve In + Poof"] = {
1236555,
1247918,
},
["<DNT> Explosion Visual"] = {
1236562,
},
["Grizzled Fur"] = {
1236564,
},
["Hasted Hooves"] = {
1236565,
},
["Sharpened Fangs"] = {
1236566,
1264774,
1264775,
},
["Hold Anim"] = {
1236569,
},
["Arcane Bulwark"] = {
1260783,
1293677,
},
["Q04a - Area - Rift of Aln - Summon En'liahn [DNT]"] = {
1236577,
},
["[DNT] Phase Diving Interactible"] = {
1236585,
},
["Gluttonous Eruption"] = {
1236586,
1239791,
1243310,
},
["[DNT]Container Spawn Visual"] = {
1236588,
},
["Small Closet 1 Spawn"] = {
1236595,
1236596,
},
["Generic - Test Mount - Gearglider Player Standing Position"] = {
1236604,
},
["Generic - Test Mount - Kah, Legend of the Deep Player Position"] = {
1236606,
},
["Void Consumed"] = {
1236610,
},
["Carrying Books"] = {
1236611,
},
["Silver and Void"] = {
1236612,
1236621,
},
["Summon Bruvk (DNT)"] = {
1236619,
1236620,
},
["L00T RAID-R Mini"] = {
1236625,
},
["Tossing Pumpkins"] = {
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
["Boon of Elune"] = {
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
["Bloodthorn Roots"] = {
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
["Collapsing the Tear"] = {
1236657,
},
["Sending Home"] = {
1236659,
},
["Horde Wagon Decoration [DNT]"] = {
1236664,
},
["Summon Pumpkin (DNT)"] = {
1236666,
},
["Taken Captive"] = {
1236668,
1239676,
},
["Ravage Rampage"] = {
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
["Shadowy Dissolution"] = {
1237677,
},
["Shattered Pieces"] = {
1236699,
},
["Eternal Weave"] = {
1236703,
1236705,
1236710,
},
["Mark of the Magister"] = {
1236707,
1236708,
},
["Thorncaller Roar"] = {
1236709,
1236715,
},
["Singularity Fragment"] = {
1236714,
1236716,
},
["Small Closet 2 Spawn"] = {
1236718,
1236719,
},
["Core Empowered"] = {
1236720,
1266014,
},
["Jan'alai's Precision"] = {
1236724,
1236725,
1241722,
},
["Worldsoul's Tenacity"] = {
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
["Strength of Halazzi"] = {
1236733,
1236734,
1241721,
},
["Worldsoul Cradle"] = {
1236735,
1236736,
1241724,
},
["Worldsoul Aegis"] = {
1236737,
1236738,
1241725,
1261443,
},
["Flames of the Sin'dorei"] = {
1236739,
1236740,
1241728,
},
["Acuity of the Ren'dorei"] = {
1236741,
1236742,
1241710,
},
["Verdant Stomp"] = {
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
["Arcane Geyser"] = {
1236770,
1236774,
1236779,
1236780,
1236782,
},
["Inner Flame"] = {
1236776,
1242745,
1242747,
},
["Bonked"] = {
1236781,
},
["Brittle Nexus"] = {
1236784,
},
["Void-Infused Nexus"] = {
1236785,
},
["Eavesdrop"] = {
1236789,
1236790,
1236791,
1236793,
1236794,
1236795,
},
["Acting Inconspicuous"] = {
1236796,
1236797,
1236798,
},
["Void Fury"] = {
1236802,
},
["Power of the Domanaar"] = {
1236804,
},
["Ingenuity of the Domanaar"] = {
1236805,
},
["Dryad's Favor"] = {
1236807,
1252024,
},
["Absorb Power"] = {
1236811,
},
["[DNT] Gain Power"] = {
1236812,
},
["Cover Credit [DNT]"] = {
1236820,
1237130,
},
["Powered Core"] = {
1236824,
},
["Preparing to Jump"] = {
1236829,
},
["[DNT] Preparing to Jump"] = {
1236832,
},
["Practiced Strike"] = {
1236849,
},
["[Do not use][DNT]Become Tank"] = {
1236876,
},
["Petting...?"] = {
1236883,
},
["Vantus Rune: Manaforge Omega"] = {
1236889,
1236890,
1236891,
},
["Vantus Rune: Plexus Sentinel"] = {
1236892,
1236900,
},
["Vantus Rune: Loom'ithar"] = {
1236893,
1236901,
},
["Vantus Rune: Soulbinder Naazindhri"] = {
1236894,
1236902,
},
["Vantus Rune: Forgeweaver Araz"] = {
1236895,
1236903,
},
["Vantus Rune: The Soul Hunters"] = {
1236896,
1236904,
},
["Vantus Rune: Fractillus"] = {
1236897,
1236905,
},
["Vantus Rune: Nexus-King Salhadaar"] = {
1236898,
1236906,
},
["Vantus Rune: Dimensius, the All-Devouring"] = {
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
["Igniting the fallen"] = {
1236934,
},
["Critical Overload"] = {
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
["Power Absorbed"] = {
1236951,
},
["Skiff"] = {
1236952,
},
["[DNT]Statue Collision"] = {
1236960,
},
["[DNT] Emote Replacement - Duck"] = {
1236963,
},
["Blighted Quiver"] = {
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
["Gathering Moonlight"] = {
1236989,
},
["Moonlight Suffusion"] = {
1236990,
},
["Empowered Soul"] = {
1236996,
},
["Crystal [DNT]"] = {
1236999,
},
["Connection"] = {
1237007,
},
["[DNT] Test Sound Void Channel Omni"] = {
1237026,
},
["Voidstalker Sting"] = {
1238180,
},
["Violence Infusion"] = {
1237044,
1239595,
1239597,
},
["Command of the Domanaar"] = {
1237050,
1237070,
},
["Kneel (DNT)"] = {
1237057,
},
["Fall to Void [DNT]"] = {
1237066,
},
["Lightcrazed Frenzy"] = {
1237073,
},
["Ravenous Slam"] = {
1331742,
},
["Ward Repulsion"] = {
1237085,
},
["Carry Lightwood Weapon"] = {
1237087,
1263750,
},
["Nullgaze Surge"] = {
1237088,
},
["Bloodthirsty Gaze"] = {
1237090,
1237091,
1237092,
1253410,
1253418,
1257310,
1317906,
},
["Phase Energy"] = {
1237096,
},
["Worldsoul Consumption"] = {
1237102,
1237111,
},
["[DNT] Ping Roots"] = {
1237112,
},
["Unleashed Detonation"] = {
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
["Bear Idol"] = {
1237132,
1237133,
},
["Taking Core"] = {
1237139,
},
["[DNT] Ping Followers - Photo Spot"] = {
1237141,
},
["[DNT] Match Leader's Facing"] = {
1237143,
},
["Siphoning Void"] = {
1237153,
},
["The Void's Toll"] = {
1237157,
1263342,
},
["Rift Simulacrum"] = {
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
["Incise"] = {
1237166,
1237167,
1237267,
},
["[DNT] Scoreboard - Points - Token Used"] = {
1237169,
},
["Activate Bear Idol"] = {
1237170,
},
["Overbloom"] = {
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
["Slow Shroomed"] = {
1237219,
},
["[DNT] Ain't No Rest..."] = {
1237222,
},
["Speed Shroomed"] = {
1237227,
},
["[DNT] Cast Random Aura"] = {
1237228,
},
["[dnt] Eth Barrel applies extra action aura"] = {
1237230,
},
["Sparkle Shroomed"] = {
1237231,
},
["Used Skyward Ascent (DNT)"] = {
1237234,
},
["Shrink Shroomed"] = {
1237237,
},
["Draconic Inspiration"] = {
1237241,
},
["Scrying Across Worlds"] = {
1237247,
},
["Void Bombardment"] = {
1237253,
1254854,
1254858,
},
["Empower Zone"] = {
1237259,
},
["Untethered Retreat"] = {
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
["Lair Weaving"] = {
1237272,
1237285,
1237286,
1237309,
1237310,
1237339,
1237903,
},
["Used Skyward Ascent For Real  (DNT)"] = {
1237290,
},
["Used Surge Forward  (DNT)"] = {
1237292,
},
["Borrow Power"] = {
1237294,
1237299,
},
["Gamma Burst"] = {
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
["Haranir - Allied Race"] = {
1237342,
},
["Permanent Feign Death (Lightbloom, Lynx)"] = {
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
["Permanent Feign Death (Lightbloom, Dragonhawk)"] = {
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
["Spawn Mushrooms"] = {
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
["Smuggler's Leather Tunic"] = {
1237499,
},
["Smuggler's Leather Footpads"] = {
1237500,
},
["Smuggler's Reinforced Gloves"] = {
1237501,
},
["Smuggler's Reinforced Hood"] = {
1237502,
},
["Smuggler's Reinforced Pants"] = {
1237503,
},
["Smuggler's Reinforced Shoulderguards"] = {
1237504,
},
["Smuggler's Reinforced Binding"] = {
1237505,
},
["Smuggler's Leather Wristbands"] = {
1237506,
},
["Silvermoon Agent's Coat"] = {
1237507,
},
["Silvermoon Agent's Sneakers"] = {
1237508,
},
["Silvermoon Agent's Handwraps"] = {
1237509,
},
["Silvermoon Agent's Cover"] = {
1237510,
},
["Silvermoon Agent's Leggings"] = {
1237511,
},
["Silvermoon Agent's Mantle"] = {
1237512,
},
["Silvermoon Agent's Utility Belt"] = {
1237513,
},
["Silvermoon Agent's Deflectors"] = {
1237514,
},
["Scout's Scaled Boots"] = {
1237529,
},
["Scout's Polished Gauntlets"] = {
1237530,
},
["Scout's Polished Skullcap"] = {
1237531,
},
["Scout's Polished Legguards"] = {
1237532,
},
["Scout's Polished Spaulders"] = {
1237533,
},
["Scout's Polished Wrap"] = {
1237534,
},
["Scout's Scaled Bracers"] = {
1237535,
},
["Farstrider's Scouting Vest"] = {
1237536,
},
["Farstrider's Razor Talons"] = {
1237537,
},
["Farstrider's Sharpened Claws"] = {
1237538,
},
["Farstrider's Unwavering Visage"] = {
1237539,
},
["Farstrider's Reinforced Faulds"] = {
1237540,
},
["Farstrider's Brilliant Plumes"] = {
1237541,
},
["Farstrider's Trophy Belt"] = {
1237542,
},
["Farstrider's Plated Bracers"] = {
1237543,
},
["Blood Knight's Armor Kit"] = {
1237545,
},
["Thalassian Scout Armor Kit"] = {
1237546,
},
["Void-Touched Drums"] = {
1237547,
},
["Chemist's Cap"] = {
1237548,
},
["Apprentice Smith's Apron"] = {
1237551,
},
["Tinker's Handguard"] = {
1237554,
},
["Eversong Botanist's Satchel"] = {
1237557,
},
["Apprentice Jeweler's Apron"] = {
1237560,
},
["Hideworker's Cover"] = {
1237563,
},
["Skinner's Backpack"] = {
1237566,
},
["Scalewoven Hide"] = {
1237572,
},
["Infused Scalewoven Hide"] = {
1237573,
},
["Sin'dorei Armor Banding"] = {
1237574,
},
["Silvermoon Weapon Wrap"] = {
1237575,
},
["Devouring Banding"] = {
1237579,
},
["Shul'ka Warding"] = {
1237583,
1237587,
},
["Etheric Victory"] = {
1237613,
},
["<DNT> Stun Cover Spell"] = {
1237585,
},
["Veil of Void"] = {
1237586,
1237588,
1237594,
1237595,
},
["Q05 - Summon Coalesced Spirit 000 [DNT]"] = {
1237596,
},
["Test Missiles"] = {
1237597,
},
["Serrated Claws"] = {
1269908,
},
["Template - Character Data Elements (DNT)"] = {
1237604,
},
["Reality Bound"] = {
1237610,
1237620,
},
["Q05 - Summon Rift Shade 000 [DNT]"] = {
1237612,
},
["Ranger Captain's Mark"] = {
1237623,
1237625,
1259861,
1259863,
1260010,
},
["Overflowing Void"] = {
1237615,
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
["Coal of Jan'alai"] = {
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
["Teleport to the Darkwell"] = {
1237675,
},
["Start Conversation - Truth Response [DNT]"] = {
1237685,
},
["Start Conversation - Lie Response [DNT]"] = {
1237686,
},
["Entropic Wrath"] = {
1237697,
1237698,
1237699,
},
["[DNT] Put on a raincloak (random color)"] = {
1237709,
},
["Twisted Crusade"] = {
1242247,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Explosion (Hufton)"] = {
1237714,
},
["[DNT] Test Sound Holy Retribution Channel Beam"] = {
1237715,
},
["Silverstrike Ricochet"] = {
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
["Team Up!"] = {
1237723,
},
["[PH] Pitlord Finisher"] = {
1237724,
},
["CONVERSATION 07 - ON SENTRY APPROACH - Rommath Spawn"] = {
1237732,
},
["Velaryn's Soul"] = {
1237735,
1237750,
},
["Null Ruptures"] = {
1237737,
},
["Emerge from the Twisting Nether"] = {
1237738,
},
["Consumed by Mana"] = {
1237739,
1237740,
1237753,
1238243,
},
["Echoes of Shattrath"] = {
1237741,
1237744,
},
["[DNT] Soul Stacking"] = {
1237742,
},
["Siege Turret"] = {
1237746,
},
["Adarus' Soul"] = {
1237754,
1237765,
},
["Ilyssa's Soul"] = {
1237756,
1237758,
},
["[DNT] Spawn 8 mythic Unbound Soul"] = {
1237757,
},
["Void Summoning"] = {
1237761,
},
["<DNT> Ping Bosses on Quest Accept"] = {
1237768,
},
["Echoing Invocation"] = {
1237770,
},
["[DNT] Spawn Rifts"] = {
1237771,
},
["Heavy Draw"] = {
1237772,
},
["Lynx Frenzy"] = {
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
["Drain Shield"] = {
1237842,
1251306,
1254246,
},
["The Hunger"] = {
1237847,
},
["I Have To Make Sure"] = {
1237851,
},
["Display Cynosure"] = {
1237852,
},
["Earthrupture Strike"] = {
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
["Remote Overload"] = {
1237881,
},
["[DNT] Phased Enraged Lapbug"] = {
1237883,
},
["Burrowing..."] = {
1237884,
},
["[DNT] Phased Creatures"] = {
1237890,
1237892,
},
["Veilshatter Roar"] = {
1237893,
1238078,
1238079,
},
["Carry Amani Crate"] = {
1237908,
},
["Reverse Cast Summoned Mirror Image"] = {
1237909,
},
["Behind Enemy Lines"] = {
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
["Etheric Brannmorpher"] = {
1237975,
1240273,
},
["Brann Bronzebeard Costume"] = {
1237945,
},
["Rootland Crab Lure"] = {
1237963,
},
["Tempo Charged"] = {
1237978,
},
["Spawn Flowers"] = {
1237981,
},
["Ethereal Brannmorpher"] = {
1237983,
1237984,
},
["Brannmorphed"] = {
1237986,
},
["Mystical Haze"] = {
1237990,
1238023,
1238029,
1284993,
},
["Ethereal Control Zone 01 Visual [DNT]"] = {
1238001,
1319510,
},
["Arcane Leak"] = {
1238002,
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
["Rift Madness"] = {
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
["Caught Red Handed"] = {
1238027,
},
["Back at it!"] = {
1238028,
},
["Hang in there!"] = {
1238034,
},
["Might not... make it..."] = {
1238035,
},
["I'll fix what's got ye down."] = {
1238036,
},
["[DNT] Snack"] = {
1238037,
},
["Hey! Be careful."] = {
1238038,
},
["Don't stand there!"] = {
1238040,
},
["Gift of Aln"] = {
1238045,
},
["Little too close for my taste!"] = {
1238046,
},
["Time tae go all out!"] = {
1238048,
},
["Ol' Brann's got your back!"] = {
1238049,
},
["Cosmetic - Submerged/Emerge"] = {
1238051,
},
["Mother's Wrath"] = {
1238053,
},
["Pick Event [DNT]"] = {
1238054,
},
["Watcher Distracted"] = {
1238055,
},
["Ritual of Severing"] = {
1238056,
},
["Q1 Indicator [DNT]"] = {
1238086,
},
["Q2 Indicator [DNT]"] = {
1238087,
},
["Fierce Stomp"] = {
1238091,
},
["Q01 - See En'liahn's Rift Madness Aura [DNT]"] = {
1238093,
},
["Beastly"] = {
1238100,
},
["Trapper"] = {
1238102,
},
["Rich"] = {
1238103,
},
["Throw Object"] = {
1238113,
},
["[DNT] Affix Placard"] = {
1238136,
},
["Energy Coil"] = {
1238137,
},
["Push Loot Arcane Transfer Staff (DNT)"] = {
1238138,
},
["Lightbloom Pollination"] = {
1238158,
},
["Pyromastery"] = {
1238171,
1238187,
},
["Pollen Surge"] = {
1238173,
},
["Collect/Loot Event"] = {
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
["Piercing Earth"] = {
1238231,
},
["Frantic Blooming"] = {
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
["The Delver Within"] = {
1238213,
},
["Carrying Arcandor Casks"] = {
1238227,
},
["Tied"] = {
1238239,
},
["Cursing"] = {
1238241,
},
["Summon Guardians [DNT]"] = {
1238245,
},
["Summon Zul'jarra"] = {
1238246,
},
["Encounter Done (DNT)"] = {
1238253,
},
["The Dawnwell"] = {
1238254,
1242592,
},
["Thornclaw Leap"] = {
1238261,
1238262,
1238263,
1269123,
1269126,
},
["Ancestral Wisdom"] = {
1238279,
},
["Rune Carved Weapon"] = {
1238281,
1238673,
},
["Swift End"] = {
1238286,
},
["Carry Empty Bowl"] = {
1238288,
1249993,
},
["Deathly Intent"] = {
1238295,
},
["[DNT] [AUTOGEN] Add Decor 1696 To Storage"] = {
1238344,
},
["Barrelborn Fury"] = {
1238362,
},
["[DNT] Cosmetic - Use (flying compat)"] = {
1238365,
},
["[DNT] Put on a raincloak (neighborhood watch)"] = {
1238383,
},
["Razor Dive"] = {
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
["Scarred Strikes"] = {
1238462,
},
["Heroic World Tier"] = {
1238465,
1238841,
1238853,
1238860,
1238870,
1241193,
},
["Woven Ward"] = {
1238502,
},
["Inoculating Alndust"] = {
1238538,
1239029,
1285991,
},
["Bullet Seeds"] = {
1238626,
1238630,
1238642,
},
["On Guard"] = {
1238644,
1238656,
},
["One With Nature"] = {
1238648,
},
["Generic - Root Self: 30 seconds (Hufton)"] = {
1238674,
},
["Subterranean Predator"] = {
1238677,
},
["Frostbound Will"] = {
1238680,
},
["Aether Step"] = {
1238684,
},
["Invasive Cultivation"] = {
1238698,
},
["Leona Report on Adarus to Verana"] = {
1238707,
},
["Epic Inquisitor"] = {
1238717,
},
["Rare Inquisitor"] = {
1238718,
},
["Legendary Inquisitor"] = {
1238722,
},
["Epic Fit"] = {
1238723,
},
["Common Inquisitor"] = {
1238724,
},
["[DNT] Vote To Abandon Stun Visual - LSH"] = {
1238738,
},
["Aether Dance"] = {
1238741,
1238745,
1238748,
},
["Ankle Sever"] = {
1238744,
},
["[DNT] Cosmetic Rutaani Holy Missile"] = {
1238746,
},
["Kidney Gouge"] = {
1238747,
},
["Liver Stab"] = {
1238749,
},
["Earthshattering Spear"] = {
1238779,
1238780,
1238781,
1238782,
},
["[DNT] Ping Sheep"] = {
1238783,
},
["Cauldron of Echoes"] = {
1238789,
},
["Overcharged Delves"] = {
1238795,
},
["Lost Legends - Complete"] = {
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
["Enemy Type and Crowd Control"] = {
1238815,
},
["[DNT] Azerite Shader"] = {
1238822,
},
["Swift Spectral Dragonhawk"] = {
1238827,
},
["[DNT] Transparent VFX Ghostly Cosmetic"] = {
1238839,
},
["Hymn of Departure"] = {
1238846,
},
["Hynm of Departure"] = {
1238848,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - FIXUP  Reset Stats and Scores"] = {
1238850,
},
["Mastery: Monster Within"] = {
1238855,
},
["Normal World Tier"] = {
1238856,
1238862,
1305100,
},
["Frenzied Roots"] = {
1238857,
},
["[DNT] Cosmetic Saptor Jump Charge"] = {
1238863,
},
["Echoing Tempest"] = {
1238875,
},
["[DNT] Cosmetic Grovecrawler Spit Missile Dest"] = {
1238877,
},
["Concentrated Mistfall"] = {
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
["The Wards"] = {
1238899,
},
["Grave Mastery"] = {
1238900,
1238902,
},
["Jade Serpent's Blessing"] = {
1238901,
},
["Masterwork"] = {
1238903,
1271387,
},
["[DNT] Emote WorkNoSheathe + Cloud"] = {
1238905,
},
["Small Red Button"] = {
1238939,
1238940,
1246977,
},
["[DNT] Flying Enabled"] = {
1238916,
},
["Summon Goblin Trap"] = {
1238941,
},
["Trapper Missile"] = {
1238942,
1238952,
1238953,
},
["A Visitor Appears!"] = {
1238961,
1238966,
1238967,
1239693,
1241045,
1241046,
1241047,
},
["Reinforcements Are Near!"] = {
1238963,
},
["DNT Rally Portal"] = {
1238965,
},
["Vengeful Oath"] = {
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
["Gather Berries"] = {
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
["Fend"] = {
1239027,
},
["Void Fallout"] = {
1239036,
1239037,
},
["Channeling (DNT)"] = {
1239042,
1239043,
},
["Salmon Pool"] = {
1239051,
1239053,
1239214,
1239218,
},
["Siphoned Already! [DNT]"] = {
1239063,
},
["Tasty Bouquet"] = {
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
["Ankle Shot"] = {
1239079,
},
["Aspect of the End"] = {
1239111,
1239112,
1239119,
1239128,
1239129,
1239167,
},
["Gravity Collapse"] = {
1239089,
1255453,
},
["Windforce"] = {
1239099,
},
["Deafening"] = {
1239117,
},
["[DNT] Cosmetic - Sleeping Murloc"] = {
1239118,
},
["Fall go splat [DNT]"] = {
1239124,
1239125,
},
["Something is not quite right"] = {
1239126,
},
["Voidlight Surger"] = {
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
["Critical Conclusion"] = {
1239144,
},
["You Want Axe?"] = {
1239145,
},
["Guest of Zul'Aman"] = {
1239146,
},
["Overloaded..."] = {
1239148,
},
["Blessing: Nalorakk's Pressure"] = {
1239152,
1239223,
1239295,
},
["Deeper Wounds"] = {
1239153,
},
["Blessing: Halazzi's Guile"] = {
1239158,
1239217,
1239293,
},
["Blessing: Akil'zon's Gale"] = {
1239164,
1239215,
1239292,
},
["Elemental Overflow"] = {
1239170,
},
["Blessing: Jan'alai's Everburn"] = {
1239171,
1239180,
1239181,
1239220,
1239294,
},
["Rolling Snowball"] = {
1240712,
},
["Blessing: Everburned"] = {
1239178,
},
["Tempestuous"] = {
1239182,
},
["Teleport Clone Behind (DNT)"] = {
1239189,
},
["<DNT> Learn 1st and 2nd Durable Information Storage Container Abilities"] = {
1239198,
},
["Cosmic Tether"] = {
1239211,
1239213,
},
["Death's Study"] = {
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
["Dark Echo"] = {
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
["Conqueror's Cross"] = {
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
["Voidwarding"] = {
1239268,
1249246,
},
["Channel: Void Orb (Can Move) [DNT]"] = {
1239277,
1239369,
},
["[DNT] Cosmetic - Suspended in shadow"] = {
1239285,
},
["Toss Book"] = {
1239289,
},
["[DNT] Skyriding Slipstreams Active"] = {
1239297,
},
["Gather Apples"] = {
1239300,
},
["Alluring Scent"] = {
1239302,
1239349,
},
["Gathering Supplies"] = {
1239303,
},
["Handing Out Supplies"] = {
1239304,
},
["Throw Elixir (Impact)"] = {
1239308,
},
["Entropic Rupture"] = {
1239309,
1239310,
1239312,
},
["Heavy Mists"] = {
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
["Phase Stabilization"] = {
1239358,
},
["Gravity Zephyr"] = {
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
["Gravity Anomaly"] = {
1239363,
},
["[DNT] Queue is Moving"] = {
1239373,
},
["[DNT] First in Line"] = {
1239374,
},
["Lingering Death"] = {
1239377,
},
["Send Runaway Automaton Defeat Event (DNT)"] = {
1239379,
},
["Tell Player Send Final RP Event (DNT)"] = {
1239380,
},
["Chromatic Splash"] = {
1239386,
},
["Channel: Void Orb (Boss Carrying) [DNT]"] = {
1239391,
},
["Ride Snowball"] = {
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
["Teleport Phase 4"] = {
1239417,
},
["Overloading Siphon..."] = {
1239418,
1239419,
1242886,
},
["Scuttle That One!"] = {
1239426,
1239427,
},
["Ready Anim [DNT]"] = {
1239441,
},
["Harmonic Surge"] = {
1270958,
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
["Potential Energy"] = {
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
["Food Offering"] = {
1239489,
},
["Accept Offering"] = {
1239491,
},
["Chaotic Incursion"] = {
1239492,
},
["Forlorn Lyre"] = {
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
["Phase 1,2,3 Corpses"] = {
1239501,
},
["Silver Shot"] = {
1239502,
1260723,
},
["Corpses"] = {
1239505,
1241708,
1258851,
},
["Create Offering"] = {
1239511,
},
["Draw the Essence"] = {
1239513,
},
["Aether Slam"] = {
1239514,
1239516,
},
["Pouring"] = {
1239517,
},
["10.1.0 Diablo Promo - Summon TG - Spawn Jump"] = {
1239518,
},
["[DNT] Food Supply Tracker"] = {
1239522,
},
["A Portal Appears!"] = {
1239530,
1239712,
},
["Faint Fog"] = {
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
["Crushing Skulls"] = {
1239575,
},
["Unshakable"] = {
1239581,
},
["Frostmourne RP Credit [DNT]"] = {
1239584,
},
["[DNT] Fire: Line Wall"] = {
1239600,
},
["Carry Fish Bowl"] = {
1239605,
1250000,
},
["[DNT] Cosmetic Bonfire Aura"] = {
1239607,
1257705,
},
["Prompt Prognosis"] = {
1246799,
},
["Connected"] = {
1239611,
},
["Combat Phase - Void Decal 02 [DNT]"] = {
1239621,
},
["Remove Supplies"] = {
1239642,
},
["Light Madness"] = {
1239648,
1242550,
1243188,
},
["Rough Kisses"] = {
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
["Sic Em!"] = {
1239678,
},
["Cleave in Twain"] = {
1239681,
},
["Woodchopping"] = {
1239682,
},
["Lightwood Splitter"] = {
1239684,
},
["Throw Lightwood Splitter"] = {
1239685,
},
["Another Portal Appears!"] = {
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
["Void Fog"] = {
1239705,
1269590,
1271416,
},
["K'areshi Memory Crystal"] = {
1240555,
1240556,
1240557,
1240558,
1240559,
1241321,
1244024,
},
["Higher!"] = {
1239719,
},
["Flickergate"] = {
1239725,
1239752,
1256937,
},
["Lightbloom Vortex"] = {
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
["Summon Flickergate"] = {
1239749,
},
["PORTAL STORM!"] = {
1239753,
},
["Soul Impale"] = {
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
["Cancel Guardians"] = {
1239765,
},
["Arcane Sweep"] = {
1292515,
},
["Summon Paladins (DNT)"] = {
1239767,
},
["Stomp Shadows"] = {
1239770,
},
["Wave At Player"] = {
1239781,
},
["[DNT] Teleport to Oribos"] = {
1239784,
1239785,
},
["Cheer Player"] = {
1239801,
},
["Terraformed Earth"] = {
1239802,
},
["Lightfire"] = {
1239824,
1256260,
},
["Lightfire Beams"] = {
1239830,
1253796,
},
["Aerial Assault"] = {
1239831,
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
["Sky Strike"] = {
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
["Shapeshift: Moonkin"] = {
1239882,
1260585,
},
["Shapeshift: Haranir"] = {
1239883,
},
["Shapeshift: Bear"] = {
1239885,
},
["[DNT] Nature Casting"] = {
1239898,
},
["Charm of Proficiency"] = {
1239930,
},
["Charm of Savagery"] = {
1239932,
},
["Charm of Adaptability"] = {
1239935,
},
["Bat's Grand Charm"] = {
1239937,
},
["Mongoose's Grand Charm"] = {
1239940,
},
["Hash'ey Shrine"] = {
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
["Void Turret"] = {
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
["Healing Word: Glory"] = {
1240020,
},
["For the Brotherhood!"] = {
1240021,
1240022,
1240341,
1240342,
1240343,
},
["[DNT] Rainbow Teleport Impact"] = {
1240024,
},
["Unbound Fury"] = {
1240025,
1240027,
},
["Infinite Potential"] = {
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
["Blessed Bladestorm"] = {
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
["Construction Window: Midnight Flask Cauldron"] = {
1240090,
},
["Darkened Waters"] = {
1240091,
},
["Midnight Flask Cauldron Tracker (DNT)"] = {
1240092,
},
["Lightfall"] = {
1240098,
1240100,
},
["Noticing You"] = {
1240110,
},
["Arcane Redirection"] = {
1240115,
},
["11.2 Delves - Ethereals01 - V04 - Stuck in Pit Guidance (Hufton)"] = {
1240117,
},
["Summon Loot"] = {
1240118,
},
["Summon Shadow Clone"] = {
1240119,
},
["Drain Lodestar"] = {
1240123,
},
["[DNT] Faerin and Eitrig [FAE] [TLS] temp convo"] = {
1240125,
},
["Self Screen Shake - Strong + Chat Emote + Boss Spawn"] = {
1240128,
},
["Enchant Visual - Test - RONQ"] = {
1240130,
},
["Self Screen Shake - Weak"] = {
1240132,
},
["Self Screen Shake - Weak + ChatEmote"] = {
1240133,
},
["Titan Fragment Meld"] = {
1240134,
1245245,
1245252,
1245271,
},
["Self Screen Shake - Medium + ChatEmote"] = {
1240135,
},
["Self Screen Shake - Medium"] = {
1240136,
},
["Void Influenced"] = {
1240138,
},
["[DNT] Heroic Spirit Healer Visual"] = {
1240147,
},
["Slayer's Draught"] = {
1240148,
},
["Honorable Vigilance"] = {
1240157,
},
["Power Cosmic"] = {
1240158,
},
["Restorative Vapors"] = {
1240164,
1251599,
},
["11.2 K'aresh - Complex 01 - Rare - Malek'ta - Area Trigger"] = {
1240176,
},
["Celestial Fire"] = {
1240185,
},
["Devourer's Pact"] = {
1240187,
1241345,
},
["Sculpt the Stars"] = {
1240188,
},
["Decaying Presence"] = {
1240232,
},
["[DNT] Heroic Spirit Healer"] = {
1240207,
},
["Pulverizing Strikes"] = {
1240210,
1240222,
1240257,
},
["The Ephemeral Flame"] = {
1240217,
},
["Voidborn Swarmers"] = {
1240229,
1240231,
1240321,
1240322,
1241525,
1241526,
1241942,
1241943,
},
["The Fractured Earth"] = {
1240233,
},
["The Callous Gale"] = {
1240235,
},
["The Bracing Spray"] = {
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
["Horrower Teleport"] = {
1240254,
},
["Feign Death [DNT]"] = {
1240256,
1250209,
},
["Midnight Potion Cauldron Tracker (DNT)"] = {
1240258,
},
["Elune's Challenge"] = {
1240283,
1240285,
},
["Quaking Rampage"] = {
1240286,
},
["<DNT> Belt Acquire - Set 1st Element for Tootlip"] = {
1240293,
},
["Total Destruction"] = {
1240310,
},
["[DNT] Cowering from Weather pt. 0"] = {
1240316,
},
["[DNT] Cowering from Weather pt. 3"] = {
1240318,
},
["Building Waygate"] = {
1240320,
1248062,
},
["Horrific Visions"] = {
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
["Energy Crystal Beam"] = {
1240362,
},
["Ping - Velen"] = {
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
["Imperious"] = {
1240379,
},
["Imperiously Empowered"] = {
1240381,
},
["[Do not use]Living Silk Barrier"] = {
1240382,
1240393,
},
["Cancel Elemental Auras [DNT]"] = {
1240402,
},
["Lightning Mother's Gaze"] = {
1240406,
},
["Prayer of the Lightning Mother"] = {
1240407,
},
["[DNT] Alert Visual"] = {
1240411,
},
["Shadow Clone Spawn"] = {
1240435,
},
["Block Fog (DNT)"] = {
1240441,
},
["Summon Challenge Room"] = {
1240447,
},
["Hold The Line"] = {
1240533,
},
["Foggy"] = {
1240553,
},
["Enshroomed"] = {
1240569,
},
["[DNT] [Object Name]"] = {
1240575,
},
["Tachyon Slip"] = {
1240576,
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
["Pylon Destruction"] = {
1240693,
},
["Slicing Pursuit"] = {
1240714,
1240717,
1240718,
1240726,
},
["Ether-Plate"] = {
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
["Withered Plant Vine Pulling"] = {
1240769,
},
["Removing Fungi"] = {
1240775,
},
["Fel Raiser"] = {
1240777,
1240778,
1247691,
},
["Suppressed"] = {
1240779,
},
["[DNT] Legion Remix - Global Creature Spawn"] = {
1240780,
},
["Channel: Cosmic Void Books Flying [DNT]"] = {
1240799,
},
["Energized Slam"] = {
1240837,
},
["Dummy Ping, conditioned [DNT]"] = {
1240829,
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
["Phasing Invocation"] = {
1240904,
1241172,
},
["Improved Eclipse"] = {
1240906,
},
["Meteorites"] = {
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
["Erratic Barrage"] = {
1240998,
},
["Flickering Waygate"] = {
1240991,
1240995,
},
["Arcane Dizziness"] = {
1240993,
},
["Unsolicited Power"] = {
1240999,
},
["Create Item - Outsider's Gear [DNT]"] = {
1241001,
},
["Snowball Despawn Effect"] = {
1241006,
},
["UI Toast [DNT]"] = {
1241010,
},
["Howl From Hell"] = {
1241014,
},
["Final Warning"] = {
1241023,
},
["Raise Fallen"] = {
1241033,
},
["[DNT]Solution Display Filter Aura"] = {
1241034,
},
["Lease on Life"] = {
1241035,
},
["Fallen Fear"] = {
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
["Reinforcement Are Near!"] = {
1241048,
},
["[DNT] Prelaunch 04 Boss Event"] = {
1241052,
},
["Grievous Thrash"] = {
1241058,
},
["[DNT] Lightbloom Boss 3 Spirit Cosmetic State"] = {
1241064,
},
["Quest Bang [DNT]"] = {
1241065,
},
["Drop Sword"] = {
1241066,
},
["Spirits of the Vale"] = {
1241067,
1241075,
},
["[DNT] Available for Petting"] = {
1241068,
},
["Pet Animal"] = {
1241073,
},
["Offering of the Assassin"] = {
1241078,
},
["Combat Phase - Void Fire (Small) [DNT]"] = {
1241085,
},
["Dream Spores"] = {
1241091,
},
["Combat Phase - Void Fire (Large) [DNT]"] = {
1241092,
},
["Add Leave Need [DNT]"] = {
1241094,
},
["Niuzao's Resolve"] = {
1241097,
},
["Assassin's Prowess"] = {
1241101,
},
["You Can Leave [DNT]"] = {
1241110,
1289288,
},
["Leave Advert"] = {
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
["Compromised"] = {
1241135,
},
["In a Safer Time"] = {
1241138,
},
["Gore Burst [DNT]"] = {
1241145,
},
["Covered in Gore [DNT]"] = {
1241146,
},
["Rancid Rush"] = {
1241155,
1241249,
},
["Interrogation (DNT)"] = {
1241156,
1241158,
},
["Light Feather"] = {
1282400,
1282401,
1282407,
},
["Void Feather"] = {
1282409,
1282410,
1282411,
},
["Use Force"] = {
1241164,
},
["Void Storage: Veilscrolls"] = {
1241165,
1241166,
},
["Offering of Restoration"] = {
1241187,
},
["Endless Darkness"] = {
1241188,
},
["Fortified Reshii"] = {
1241190,
},
["Offering of Swiftness"] = {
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
["Shroomspolsion"] = {
1241213,
},
["[DNT] Butterfly Druid Ping"] = {
1241215,
},
["[DNT] Vision of Self"] = {
1241218,
},
["Matriarch's Vigil"] = {
1241219,
},
["Bursting Inoculation"] = {
1241220,
},
["[DNT] Summon Vision of Self"] = {
1241222,
},
["Ooze Assault"] = {
1241223,
},
["Bloodrush"] = {
1241226,
},
["Arcanoweave Trappings"] = {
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
["Hexlord Staff"] = {
1241235,
},
["[DNT] Two Stacks"] = {
1241236,
},
["[DNT] One Stacks"] = {
1241237,
},
["12.0 Delves - DevouringHost01 - V01 - Carry Object: Summon (Hufton)"] = {
1241256,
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
["Razor Maw"] = {
1241278,
},
["Ashen Egg"] = {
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
["Voidblade"] = {
1241285,
1245412,
},
["Arcanoweave Audacity"] = {
1241289,
1241467,
},
["[DNT] Maintain Advert - Converse with Me"] = {
1241290,
},
["Arcane Burrow"] = {
1241294,
1241297,
1241307,
1241310,
1241330,
},
["Vision of True Calling"] = {
1241295,
},
["Charging Cleave"] = {
1241298,
1241299,
1241308,
1241309,
},
["[DNT] OC Delve Belt Initial Setting"] = {
1241315,
},
["Falling Void"] = {
1241317,
1250982,
1250993,
1250994,
},
["Legacy Stone of True Calling - Vision"] = {
1241327,
},
["[DNT] Prelaunch 05 Boss Event"] = {
1241332,
},
["Death Drop"] = {
1241333,
1241875,
1246709,
},
["Dustcoil Burrow"] = {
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
["Vision of the Goddess Guidance"] = {
1241353,
},
["[DNT] Prelaunch 18 Boss Event"] = {
1241364,
},
["Demonic Hearthstone"] = {
1241367,
},
["Beacon of Chaos"] = {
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
["Evasive Reposition"] = {
1241419,
1241420,
1241513,
},
["Cosmetic - Entangling Roots Visual - At Feet"] = {
1241424,
},
["Temporal Retreat"] = {
1241425,
},
["Mourning Strike"] = {
1241427,
},
["Void Beam to Focus [DNT]"] = {
1241461,
},
["Glacial Tomb"] = {
1241463,
1241468,
1241533,
1241556,
},
["Azurefire Brand"] = {
1241500,
1241555,
1241559,
1241563,
},
["No Highlight Exclusion Aura [DNT]"] = {
1241516,
},
["Opening capital city portals"] = {
1241527,
},
["Enchanted Slumber"] = {
1241536,
1241539,
},
["Blessings of the Sunwell"] = {
1241545,
1241552,
},
["Twilight Blade Strategy Training"] = {
1241557,
},
["Active Ambush [DNT]"] = {
1241561,
},
["The Twilight Bulwark"] = {
1241564,
},
["Witherdusk Surge"] = {
1241565,
},
["Ambush Blocker [DNT]"] = {
1241566,
},
["Spiritstrike"] = {
1241578,
},
["Blood Elf - Hold Void Crystal [DNT]"] = {
1241579,
},
["Fixated Ambush"] = {
1241591,
},
["Vindictive Resolve"] = {
1241600,
},
["Fallback"] = {
1241601,
},
["Prepared to Enter Tazavesh, the Veiled Market"] = {
1241604,
1241859,
1241861,
},
["Scroll of Resistance"] = {
1241625,
},
["Leaping Swipes"] = {
1241641,
1241644,
1241647,
},
["Light Edict"] = {
1265781,
},
["Sacrifice Voidwalker"] = {
1241648,
},
["Retrieve Binding"] = {
1241650,
},
["Shadow Vexed"] = {
1241658,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Spawn Spell (Hufton)"] = {
1241673,
},
["Sermons on Wisdom"] = {
1241674,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Interact (Hufton)"] = {
1241675,
},
["Void Edict"] = {
1265793,
},
["Sendrax History (DNT)"] = {
1241684,
},
["Shadowclaw Slam"] = {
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
["Outnumber"] = {
1241705,
},
["March of Madness"] = {
1241707,
1244158,
},
["Corpses Phase 4"] = {
1241709,
},
["[DNT] Obelisk Visuals"] = {
1241731,
},
["[DNT] Void Orb Visual"] = {
1241746,
1242519,
},
["Request Offering"] = {
1241752,
1241814,
1252196,
},
["Portal Infusion"] = {
1241776,
1241778,
1242162,
1242185,
},
["Shadowguard Portal"] = {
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
["Smashing Frenzy"] = {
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
["Halazzi's Claws"] = {
1241784,
},
["[DNT] Arriving to Cave"] = {
1241804,
},
["[DNT] Entering the Cave"] = {
1241811,
},
["Carrying a Polearm"] = {
1241816,
},
["Timewarped Obelisk of Swiftness"] = {
1241820,
},
["Sea Sphere"] = {
1241823,
},
["Timewarped Obelisk of Restoration"] = {
1241825,
},
["Timewarped Obelisk of the Assassin"] = {
1241826,
},
["[DNT] Give me your buff!"] = {
1241827,
},
["Wave Striding"] = {
1241830,
},
["Twilight's Blade Reaction Training"] = {
1241835,
},
["\"Burning\""] = {
1241839,
},
["Essence of Aln'hara"] = {
1241846,
1259755,
1259762,
},
["Quick Reflexes"] = {
1241851,
},
["Unholy Devotion"] = {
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
["Caught by Surprise"] = {
1241884,
},
["[DNT] Kobyss Movement Speed Boost - Cosmetic"] = {
1241885,
},
["Slowed Reflexes"] = {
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
["Void View"] = {
1241929,
},
["Portal Problems"] = {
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
["Scry for Allies"] = {
1241944,
},
["Sacrifice Hydra"] = {
1241947,
},
["Start RTC: Allies [DNT]"] = {
1241950,
},
["Jump: Allies [DNT]"] = {
1241951,
},
["Blessing of Replenishment"] = {
1241952,
},
["Q04b - First Aln'haran Tear collapsed - Kill Credit with Label to Player Only [DNT]"] = {
1241953,
},
["Replenishing Orb"] = {
1241956,
},
["[DNT] Spawn M loop 3"] = {
1241963,
},
["Credit: Injured Allies Observed [DNT]"] = {
1241970,
},
["Scry for Enemies"] = {
1241971,
},
["Scry for the Captured"] = {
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
["Kareshi Timebomb"] = {
1241991,
1242024,
},
["Offering of the Challenger"] = {
1241993,
},
["Line Detect"] = {
1241994,
},
["[DNT] Prelaunch 07 Boss Event"] = {
1242001,
},
["Attempting to Disarm Trap"] = {
1242005,
1259286,
1259477,
},
["[DNT] Prelaunch 13 Boss Event"] = {
1242007,
},
["Explosive Ember"] = {
1242010,
},
["Summoned Blazewing"] = {
1242012,
},
["[DNT] Fade"] = {
1242014,
1244256,
},
["[DNT] 11.1.7 Diablo Promo Treasure Goblin - Affix - Health Globes - Bunny"] = {
1242015,
},
["Crash Me"] = {
1242017,
},
["Shadowburst Lance"] = {
1242028,
1242045,
1242070,
},
["Ominous Twitching"] = {
1242030,
},
["Twin Echoes"] = {
1242031,
1242759,
},
["[DNT] Inscribed Oar"] = {
1242037,
},
["Offering of the Void"] = {
1242042,
},
["Fool's Gold Frenzy"] = {
1242043,
},
["Intensifying Aggression"] = {
1242072,
1242074,
},
["Contamination"] = {
1242073,
1269352,
1269355,
},
["[DNT] Speed Boost - Fake - Revealed"] = {
1242103,
},
["[DNT] Speed Boost - Fake - Warning"] = {
1242113,
},
["Dreamweaving"] = {
1242114,
1242115,
1242116,
},
["Galvanic Tide"] = {
1242118,
},
["Waking Frenzy"] = {
1242119,
1242122,
1242125,
},
["Goal Area Trigger (DNT)"] = {
1242132,
},
["Soul Engorgement"] = {
1242133,
},
["Grievous Gash"] = {
1242135,
},
["[TEMP] Abundance - Enchanting - Combat Phase"] = {
1242141,
},
["Sunbath Ray"] = {
1242149,
},
["[DNT] M loop 1 pre"] = {
1242150,
},
["[DNT] LT Shine before spawn"] = {
1242155,
},
["Dawnwell Aftermath"] = {
1242160,
},
["[dnt] Ethereal missile"] = {
1242166,
},
["Necrotic Coil"] = {
1242172,
1242174,
1242175,
},
["Lightwarden's Blight"] = {
1242180,
1242213,
},
["[DNT] Orweyna Walking to War Gear"] = {
1242181,
},
["Oppressive"] = {
1242182,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Spawn Spell (Hufton)"] = {
1242190,
},
["Savage Upheaval"] = {
1242192,
1275887,
},
["Drain Potential"] = {
1242201,
1245476,
1253738,
},
["Nostwin's Impatience"] = {
1242240,
},
["Blight Propagation"] = {
1242244,
},
["Timerunning"] = {
1242245,
1243496,
},
["Fuel Binding"] = {
1242250,
},
["Picking Up Weapon"] = {
1242253,
},
["[DNT] 1 Hour Spawn Timer"] = {
1242256,
},
["Infused Quills"] = {
1282768,
1282776,
},
["Vision Walking"] = {
1242263,
},
["Lesser Ghoul Despawn"] = {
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
["Lord of the Dead"] = {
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
["Writhing Swathe"] = {
1242303,
},
["Custom Hunt [DNT]"] = {
1242305,
},
["Flow Surge"] = {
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
["Speed Siphoner"] = {
1242340,
1242341,
1242342,
},
["Attuned to the Aether"] = {
1242344,
1242345,
1242346,
},
["[DNT] Ping Compressed Air"] = {
1242348,
},
["Tsunami of Arcane"] = {
1245422,
},
["Infernal Leap"] = {
1242371,
1277058,
},
["Summon Anguish [DNT]"] = {
1242379,
1242380,
1242385,
},
["Erratic Rift"] = {
1242388,
1243941,
1244112,
1246616,
},
["Sean's Blocking Aura (DNT)"] = {
1242392,
},
["Phase Hop"] = {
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
["Quest Accept Conversation from Arator Guardian"] = {
1242435,
},
["Angry Charge"] = {
1242453,
1242543,
},
["Serene Vitality"] = {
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
["Cosmic Hearthstone"] = {
1261068,
},
["Off the Page"] = {
1242510,
},
["Duneflyer Call"] = {
1242521,
1244891,
},
["Is A Broom"] = {
1242527,
},
["Summon Warpstalker"] = {
1242534,
},
["Phantom Claws"] = {
1242547,
1242552,
},
["Dissolve In Visual"] = {
1242548,
},
["[DNT] Stop dressing like that"] = {
1242549,
},
["Scythe of Decay"] = {
1242561,
1282565,
},
["Darkmaw Frenzy"] = {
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
["Festering Corruption"] = {
1242601,
},
["Scourging"] = {
1242604,
},
["Timewarped Obelisk of Brutality"] = {
1242607,
},
["Timewarped Obelisk of the Void"] = {
1242609,
},
["Timewarped Obelisk of the Challenger"] = {
1242610,
},
["Timewarped Obelisk of the Pact"] = {
1242611,
},
["Blightfall"] = {
1242616,
1271974,
1271975,
},
["[DNT] Leviathan Cosmetic Aura"] = {
1242620,
},
["Summon Doomguard Challenger"] = {
1242621,
},
["Wrath of Void (DNT)"] = {
1242626,
},
["Picking up"] = {
1242639,
1243820,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: ChannelCastDirected and Cower (Hufton)"] = {
1242665,
},
["Shadowblades"] = {
1242678,
},
["Bloomrot"] = {
1242691,
1242749,
1242969,
},
["Assisting Alleria"] = {
1242696,
1242709,
},
["Synchronize Harmonics"] = {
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
["Blood Elf Guard Shield Force Equip"] = {
1242746,
1303836,
},
["Empowered Hex of Leeching"] = {
1242751,
1242754,
1242755,
1242760,
},
["Unworthy Vessel"] = {
1242752,
},
["Bracing Surge"] = {
1242757,
1242761,
1242767,
},
["Lasherate"] = {
1242766,
},
["Empowered Rune of Avoidance"] = {
1242772,
1242773,
1242774,
},
["Farstrider's Step"] = {
1242775,
},
["Umbral Atrium Day 1"] = {
1242786,
},
["Barrelling Slash"] = {
1242790,
1242797,
1242810,
},
["Incubation of Flames"] = {
1283491,
},
["Empowered Blessing of Speed"] = {
1242798,
1242799,
1242800,
1242807,
},
["Ephemeral Firewind"] = {
1242804,
},
["[DNT] Outsider Found"] = {
1242818,
},
["Living Mass"] = {
1242823,
1242989,
},
["Steal Soul"] = {
1249995,
},
["Imbuing Reshii Energy"] = {
1242841,
1242842,
},
["Unexpected Treasure"] = {
1242844,
1242845,
},
["12.0 Delves - DevouringHost - Submerge (Hufton)"] = {
1242846,
},
["Skiff Rider"] = {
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
["Parasite Expulsion"] = {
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
["Aln'hara's Bloom"] = {
1242855,
},
["Echoing Maul"] = {
1242860,
1242868,
1242869,
1242976,
1256331,
},
["Scritches and Scratches On Me (DNT)"] = {
1242863,
},
["AI Brains - DruidCatRake"] = {
1242870,
},
["Activated Portal"] = {
1242877,
},
["Gnashing Petals"] = {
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
["Felspike"] = {
1242909,
1242916,
1242973,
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
["Freight Train"] = {
1242921,
},
["Echo of Nalorakk"] = {
1242953,
},
["Gang Up"] = {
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
["Fury of the War God"] = {
1243011,
1243015,
1243029,
1243273,
1243488,
},
["Momentus's Perseverance"] = {
1243005,
1243008,
},
["Predatory Speed"] = {
1243012,
},
["Twin Talons"] = {
1243020,
},
["Fury of the War Gods"] = {
1243025,
},
["Hanging Relic"] = {
1243061,
},
["The Fate of the Devoured"] = {
1243062,
},
["[DNT] Checkpoint Stone Despawn"] = {
1243065,
},
["Burden of War"] = {
1243078,
1249100,
},
["Battle Meditation"] = {
1243097,
},
["Flowing Spirit"] = {
1243104,
},
["[DNT] Challenge Venel Lightblood"] = {
1243107,
},
["Mist Dispersion"] = {
1243110,
1243112,
},
["Incorporeal Warpclaw"] = {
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
["Rearming"] = {
1243129,
},
["[DNT] Brain Channel - SitGround and Talk Breakable"] = {
1243132,
},
["Void Mote B"] = {
1243134,
},
["Void Mote C"] = {
1243135,
},
["Void Mote D"] = {
1243136,
},
["Vengeful Pummel"] = {
1243140,
1243141,
1243142,
1243340,
},
["Eat My Corpse (DNT)"] = {
1243152,
},
["Way of the Serpent"] = {
1243155,
},
["Silk Ball [DNT]"] = {
1243160,
},
["Blessing: Victorious Health"] = {
1243161,
1273317,
},
["Accompanied by Chana and Iz'ken"] = {
1243163,
},
["<DNT> Summon Chana"] = {
1243168,
},
["Blessing: Victory of Relaxation"] = {
1243171,
1273336,
},
["<DNT> Summon Iz'ken"] = {
1243172,
},
["Blessing: Victorious Waves"] = {
1243173,
1273348,
},
["Blessing: Victor's Presence"] = {
1243174,
1276083,
},
["Blessing: Packpeddle of Victory"] = {
1243175,
},
["Blessing: Victory Through Subterfuge"] = {
1243176,
1273372,
},
["Blessing: Abundant Rush"] = {
1243177,
1273402,
},
["Blessing: Victory at Any Cost"] = {
1243178,
1273699,
1283756,
},
["Blessing: Victorious Growth"] = {
1243179,
1274177,
},
["Blessing: Neverending Hunt"] = {
1243184,
1273318,
},
["Blessing: Hunt for Simplicity"] = {
1243185,
1273339,
},
["Blessing: Devoted Adaptation"] = {
1243186,
1277714,
},
["Blessing: Guaranteed Yield"] = {
1243187,
1276094,
},
["Blessing: Packpeddle of the Hunt"] = {
1243189,
},
["Blessing: The Cunning Hunt"] = {
1243190,
1273391,
},
["Blessing: Guide of the Harvest"] = {
1243191,
1273404,
1281578,
},
["Blessing: Predator's Gamble"] = {
1243192,
1274009,
1280904,
},
["Blessing: Patient Hunter"] = {
1243193,
1274308,
1274311,
},
["Blessing: Flame of Vitality"] = {
1243194,
1273324,
},
["Blessing: Flowing Flame"] = {
1243195,
1277707,
},
["Blessing: Buoyant Flame"] = {
1243196,
1273353,
},
["Blessing: Ensorcelling Flame"] = {
1243197,
1276099,
},
["Blessing: Packpeddle of Fire"] = {
1243198,
},
["Blessing: Creeping Flame"] = {
1243200,
1273395,
},
["Blessing: Harvest Haste"] = {
1243201,
1273405,
},
["Blessing: Ravenous Glass"] = {
1243202,
1273696,
},
["Blessing: Everthrive Flame"] = {
1243203,
1274391,
1274452,
},
["Blessing: War of Attrition"] = {
1243204,
1273332,
},
["Blessing: War Against Threats"] = {
1243205,
1273345,
1273346,
1273347,
1276233,
},
["Blessing: War on the Currents"] = {
1243206,
1273354,
},
["Blessing: War-Spoiled"] = {
1243207,
1276107,
},
["Blessing: Packpeddle of War"] = {
1243208,
},
["Blessing: Wartime Preparations"] = {
1243209,
1273399,
},
["Blessing: Abundance Permanence"] = {
1243210,
1273457,
1273519,
1273535,
},
["Blessing: Reckless Feast"] = {
1243211,
1274138,
},
["Blessing: Command Experience"] = {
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
["Vereesa is Near"] = {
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
["Sling Filth"] = {
1243267,
},
["Sling Scraps"] = {
1243275,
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
["Vereesa is Near (Clean Up)"] = {
1243279,
},
["Unstable Entropy"] = {
1243282,
},
["[DNT] Collect"] = {
1243303,
},
["Bombing Run ClientScene"] = {
1243313,
},
["Aethas is Near"] = {
1243321,
1243324,
},
["K'aresh Intro"] = {
1243322,
},
["Aethas is Near (Clean Up)"] = {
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
["Silversun Compact"] = {
1243335,
},
["Void Suffusion"] = {
1243336,
1264038,
},
["[DNT] Torment Dragonhawk"] = {
1243341,
},
["Veilbreak Buffet"] = {
1243346,
},
["Take Off"] = {
1243349,
},
["Floral Phenomena"] = {
1243352,
},
["[DNT] Solentino go home"] = {
1243363,
},
["[DNT] Phase Lost Creeper"] = {
1243364,
},
["Trash Hacking I"] = {
1243365,
},
["Trash Hacking II"] = {
1243366,
},
["Trash Hacking III"] = {
1243367,
},
["[DNT] Excite Crowd Location Marker"] = {
1243378,
},
["[DNT] Targeting Trigger"] = {
1243382,
},
["Mulch!"] = {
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
["Spying on Shadowlord Vesheen"] = {
1243399,
},
["[DNT] Ethereal Challenge Room - Initialization"] = {
1243401,
1252804,
},
["Echoing Fury"] = {
1243405,
1243447,
1255485,
1265855,
},
["Skip to Phase 02"] = {
1243406,
},
["Devouring Lunge"] = {
1243409,
1243470,
},
["Skip to Phase 03"] = {
1243410,
},
["Skip to Final Phase"] = {
1243420,
},
["Phase-Port"] = {
1243432,
},
["Orb Mastery"] = {
1243435,
1272960,
},
["Page Blast"] = {
1243443,
1243446,
},
["Oath of Vengeance"] = {
1243448,
},
["Void Convergence"] = {
1243453,
},
["Savage Whirl"] = {
1243462,
1243464,
1243782,
},
["Suiting Up"] = {
1243463,
},
["[DNT] Piloting Warframe Creature - Maintain"] = {
1243465,
},
["[DNT] Piloting Warframe Creature - Summon"] = {
1243466,
},
["Riding the Warframe"] = {
1243467,
},
["Decapitatoad"] = {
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
["Hunt the Weak"] = {
1243482,
1243483,
1249998,
1249999,
},
["Flame Douse"] = {
1243486,
},
["Steady Hands"] = {
1243494,
1249432,
},
["Mash Potatoad"] = {
1243501,
1243521,
},
["The Silversun Compact - Clean Up"] = {
1243543,
},
["[DNT] Jump Charge Into Arena - Knockback"] = {
1243555,
1243558,
},
["Overwhelming Onslaught"] = {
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
["Reverse Gravity"] = {
1243571,
1243577,
1243580,
},
["Airborne"] = {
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
["Deft Strikes"] = {
1243658,
},
["Resonant Voice"] = {
1243660,
},
["Trigger Visual [DNT]"] = {
1243661,
},
["Echo Charging FX [DNT]"] = {
1243664,
},
["Head Hunting: The Soul Hunters"] = {
1243675,
},
["Head Hunting: Nexus-King Salhadaar"] = {
1243676,
},
["Head Hunting: Forgeweaver Araz"] = {
1243677,
},
["Head Hunting: Horrors of the Forge"] = {
1243678,
},
["Head Hunting: Dimensius, the All-Devouring"] = {
1243679,
},
["Head Hunting: Loom'ithar"] = {
1243684,
},
["Pouch of Veteran Dawncrests"] = {
1272085,
},
["Shattered Space"] = {
1243689,
1243690,
1243692,
},
["Spatial Fragment"] = {
1243695,
1243696,
1243697,
1243698,
},
["Antimatter"] = {
1243700,
1243701,
1243703,
1250051,
},
["Aegis Breaking"] = {
1243707,
},
["[DNT] Jump Charge - Kicked"] = {
1243708,
1248024,
},
["Arcanist's Potion"] = {
1243710,
1326902,
1326922,
},
["Barricade"] = {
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
["Unstable Spores"] = {
1243727,
1245336,
1245337,
},
["Title: Definitely Not a Cultist"] = {
1243738,
},
["Permanent Feign Death (Desaturate, Void Dissolve)"] = {
1243745,
},
["Icy Slick"] = {
1243751,
},
["Ravenous Abyss"] = {
1243766,
1243795,
},
["Sight of Halazzi"] = {
1243762,
1243764,
},
["[DNT] Argus Campaign Skip"] = {
1243767,
},
["Gnomish Fence"] = {
1243780,
},
["Gnomish Fencepost"] = {
1243783,
},
["12.0 Delves - DevouringHost01 - V01 - On Scenario Step 5 (Hufton)"] = {
1243785,
},
["[DNT] Animkit Safety (moving cancels)"] = {
1243786,
},
["Mechanical Gnomish Lamppost"] = {
1243788,
},
["Perpetual Motion Crate"] = {
1243793,
},
["Mechagon Armory Rack"] = {
1243801,
},
["Mechagnome Sustenance Distributor"] = {
1243803,
},
["Pollen of Reinvigoration"] = {
1243806,
},
["Frantic Frenzy"] = {
1243807,
1243995,
1243996,
1244004,
1244023,
1244079,
1278969,
},
["Bathing in the Waters of Har'kuai"] = {
1243809,
},
["Screams of Anguish"] = {
1243811,
1243813,
1243819,
1255898,
},
["Leave Warframe"] = {
1243816,
},
["Speak with Halazzi"] = {
1243826,
1243827,
},
["Azhiccaran Mite"] = {
1243828,
1243839,
1243849,
},
["(DNT) Kill Credit: Boat Destroyed (MA)"] = {
1243834,
},
["Building Bonfire"] = {
1243855,
},
["Aggro Boss [DNT]"] = {
1243858,
},
["Immune to Daze [DNT]"] = {
1243865,
},
["Battle Fervor"] = {
1246780,
1295735,
},
["Void Harvest"] = {
1243915,
},
["Ranger-General's Call"] = {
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
["Fetid Quillstorm"] = {
1249474,
1249475,
1256157,
},
["Azerothian Power"] = {
1246739,
},
["Smashing Frenzy Target"] = {
1243914,
1243918,
1243921,
1281856,
1281857,
1295278,
},
["Void Invasion Weather"] = {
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
["Dastardly Rotstalk"] = {
1243961,
},
["Flicker Clone Mirror Image"] = {
1243990,
},
["Murder Row Materials"] = {
1244005,
},
["Shadowguard's Twisted Harvester"] = {
1246543,
1246545,
1246868,
},
["Chaotic Nethergate"] = {
1246649,
1246851,
},
["Recharge Time"] = {
1244009,
},
["Completion [DNT]"] = {
1244010,
},
["Target Accept Shared [DNT]"] = {
1244011,
},
["Tazavesh, the Veiled Market, Hard Mode"] = {
1244018,
},
["Undying Embers"] = {
1272405,
},
["[DNT] Raid Warning - It Could Be Anything"] = {
1244020,
},
["Improved Conjuration"] = {
1244025,
},
["Woven Fate"] = {
1244057,
},
["Spatial Manipulation"] = {
1244031,
},
["Crate Carry"] = {
1244032,
1244040,
},
["12.0 Delves - DevouringHost01 - V02 - Intro NPC: Spawn Spell (Hufton)"] = {
1244035,
},
["Flicker Clone"] = {
1244038,
1244046,
1244050,
},
["Eilixir Sample Tray"] = {
1244067,
},
["Dockmaster's Manifest"] = {
1244068,
},
["Improved Ice Barrier"] = {
1244069,
},
["Tazaveshi Customs Lamp"] = {
1244071,
},
["Smuggled Contraband"] = {
1244073,
},
["Cartel Xy Quandrix"] = {
1244074,
},
["Rolling Shockwave"] = {
1244077,
},
["Model Eco-Dome"] = {
1244081,
},
["Handheld Energy Cage"] = {
1244082,
},
["K'areshi Energy Vase"] = {
1244083,
},
["K'areshi Runic Missive"] = {
1244084,
},
["Ethereal Stall"] = {
1248030,
},
["Time Walk"] = {
1244087,
},
["Interpose"] = {
1244088,
1244091,
},
["[DNT] Ethereal Beam Crawler"] = {
1244089,
},
["Temporal Realignment"] = {
1244090,
1244092,
1244093,
},
["Charm of Aegwynn"] = {
1244105,
},
["Spinning Manasilk"] = {
1244106,
},
["Charm of Medivh"] = {
1244107,
},
["Glacial Bulwark"] = {
1244110,
},
["[DNT] Magic Paintbrush 1"] = {
1244111,
},
["Play Movie (DNT)"] = {
1244159,
},
["Giant Eye"] = {
1244164,
1310469,
},
["Nexus Eruption"] = {
1244165,
},
["[DNT] Quest Completed"] = {
1244173,
},
["Research Promotion"] = {
1244174,
1248762,
1248763,
1248764,
},
["[DNT] Orange on Head"] = {
1244180,
},
["Shadowtrade Mercenary"] = {
1244194,
1244195,
1244199,
1252800,
1252801,
1272902,
},
["Dimensius, the All-Devouring - Story Mode"] = {
1244202,
},
["[DNT] Invisible model"] = {
1244206,
},
["Ethereal Siege"] = {
1244208,
1247731,
},
["Disguising"] = {
1244216,
1244219,
},
["Chair Smack"] = {
1244227,
},
["[DNT] Magic Paint"] = {
1244242,
},
["Charge Through"] = {
1244249,
1244252,
1244265,
1244964,
},
["Arcane Siege Blast"] = {
1244251,
},
["Deepfreeze Containment"] = {
1244257,
1244294,
},
["Stinging Bite"] = {
1244267,
},
["[DNT]Sigar Respawn"] = {
1244270,
},
["[DNT] Sync"] = {
1244273,
},
["Taunt Crowd"] = {
1244274,
},
["[DNT] In Ethereal Challenge Room"] = {
1244279,
},
["Chomp Controller"] = {
1244292,
},
["Ride Skiff"] = {
1244304,
},
["Phase Conduit"] = {
1244306,
1250111,
},
["Torrential Energy"] = {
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
["Colossal Throw"] = {
1244346,
1244366,
1252119,
1257835,
1259292,
1260733,
1261304,
},
["Cursed Gates"] = {
1244353,
},
["Shadowcurse Buffet"] = {
1244357,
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
["Chomp Enabler"] = {
1244393,
},
["Chomp Disabler"] = {
1244394,
},
["Threat Towards"] = {
1244395,
},
["[DNT] Arcane Right Hand"] = {
1244399,
},
["Ballista Bolt"] = {
1244400,
1244616,
},
["Ballista Impact"] = {
1244401,
},
["Manaforged Aethercell"] = {
1245397,
},
["Symbiotic Ethergauze"] = {
1245431,
},
["Incorporeal Essence-Gorger"] = {
1247207,
},
["Twisted Mana Sprite"] = {
1247081,
1247297,
1247500,
1247511,
},
["Student Spawn Spell"] = {
1244420,
},
["[DNT] Temp Lower Aggro Radius"] = {
1244430,
},
["eject (hufton)"] = {
1244450,
},
["Social Meter"] = {
1244454,
},
["Social Meter Drain [DNT]"] = {
1244457,
},
["Socially Drained"] = {
1244458,
},
["12.0 Delves - DevouringHost01 - V02 - Pickup and Carry: Summon (Hufton)"] = {
1244466,
},
["Stormarion Core"] = {
1244467,
},
["Panther's Guile"] = {
1244475,
1280316,
1280352,
},
["Eco-Dome Al'dani"] = {
1244479,
},
["Lizard Hands"] = {
1244480,
},
["A Dog-eared Book"] = {
1244481,
},
["Rage of Nature"] = {
1244494,
1244503,
1244560,
1245118,
1245143,
},
["Shifting Shadows"] = {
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
["Portal to the Twilight Highlands"] = {
1244524,
},
["<DNT> Spawn"] = {
1244526,
},
["Blood Spattered"] = {
1244532,
},
["Bramble Fang"] = {
1244538,
},
["[DNT] Test Sound Water Bubbling Channel Beam"] = {
1244539,
},
["[DNT] Market Adds Ping"] = {
1244540,
1244542,
},
["Hunger for Battle"] = {
1244547,
1244550,
1244553,
},
["Offer Skyshards"] = {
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
["Void Innoculation"] = {
1244564,
},
["[DNT] Test Sound Water Channel Beam"] = {
1244568,
},
["Null bomb"] = {
1244594,
},
["Screeching Note"] = {
1244596,
},
["Void Glass"] = {
1244617,
},
["Runic Fracture"] = {
1244623,
},
["Carefully Harvesting"] = {
1244624,
},
["Sound Blast"] = {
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
["Mount Saddled Hawkstrider"] = {
1244807,
},
["Victory Lap"] = {
1244862,
},
["Void Stabilizer"] = {
1244869,
},
["Graftshaper Tongs"] = {
1244880,
1277820,
},
["Graftshaper Hammer"] = {
1244881,
1277821,
},
["Graftshaper Chisel"] = {
1244884,
1277822,
},
["Ethereal Laurels"] = {
1244887,
},
["Warpstalker Call"] = {
1244892,
},
["Early Death Transition [DNT]"] = {
1244894,
1244898,
},
["Mote of Pure Void"] = {
1244895,
},
["<DNT> Scale Aura"] = {
1244899,
},
["Violent Smash!"] = {
1244901,
1277825,
},
["<DNT> Missile to Trigger scale"] = {
1244903,
},
["Runic Wound"] = {
1244906,
},
["Runic Glaive"] = {
1270858,
},
["Impaling Chisel"] = {
1244914,
1277824,
},
["Graftshaper's Rip"] = {
1244919,
1277823,
},
["Geologist Field Journal"] = {
1244930,
},
["Checklist of Minor Pleasures"] = {
1244932,
},
["Student Scarer"] = {
1244935,
},
["Reevaluate Quest [DNT]"] = {
1244937,
1244957,
1316611,
},
["Mote of Primal Energy"] = {
1244939,
},
["Mote of Light"] = {
1244940,
},
["Summon Shadra"] = {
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
["Anomaly Collector"] = {
1244969,
1244971,
1244973,
},
["Anomaly Missile"] = {
1244984,
1244995,
1245014,
},
["Dummy - Can Siphon [DNT]"] = {
1244987,
},
["Call for a Stormhammer"] = {
1244991,
},
["Farstrider's Guile"] = {
1245025,
},
["Dark Massacre"] = {
1245032,
1245033,
1245034,
1245035,
1245036,
1245037,
1245038,
1290002,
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
["Manifestation Discordance"] = {
1245071,
},
["[DNT] Underwater Walking"] = {
1245082,
},
["Lingering Felgaze"] = {
1245094,
1245163,
1246913,
},
["Paint Pool"] = {
1245091,
},
["Ethereal Boss"] = {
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
["Improvised Arcane Device"] = {
1245136,
},
["[DNT] Hey, Free Artifact Weapon!"] = {
1245139,
},
["[DNT] Entry Door - Spawn Visual"] = {
1245144,
},
["Mind-Fracturing Odium"] = {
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
["Predatory Nature"] = {
1245178,
},
["Darkmote"] = {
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
["Burdensome Rot"] = {
1245181,
1271960,
},
["[DNT] Combat Keeper"] = {
1245182,
},
["[DNT] Reinforced Barrier"] = {
1245184,
},
["Carrying Cursed Effigies"] = {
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
["Focused Beam"] = {
1245310,
1245428,
1245434,
},
["Churning Waters"] = {
1245323,
1245328,
},
["Widget Activator"] = {
1245329,
1245331,
1245334,
1245335,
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
["Primal Puncture"] = {
1245362,
},
["Challenging to a \"Spar\""] = {
1245366,
},
["[DNT] Override Spells"] = {
1245373,
},
["Arcane Hunter"] = {
1245376,
},
["[DNT]Portal Teleport"] = {
1245379,
},
["[DNT]DespawnRelocators"] = {
1245380,
},
["Lightbloom Snare"] = {
1245387,
},
["Infernal Slash"] = {
1245388,
1245389,
},
["[DNT] Summon Petalwing"] = {
1245390,
},
["<DNT> Totem"] = {
1245399,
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
["Reverse Cast Ride Seat 1 (Kidnap Target String ID)"] = {
1245415,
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
["Trespassed"] = {
1245436,
},
["[DNT] Perma Portal Visual"] = {
1245442,
},
["Ping Celestial Drifter"] = {
1245444,
1245445,
},
["Corrupted Devastation"] = {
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
["Bomb Spore"] = {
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
["Hexed!"] = {
1245472,
},
["<DNT> Summon Totem"] = {
1245473,
1245475,
},
["Erus's Aggression"] = {
1245477,
1245561,
},
["12.0 Delves - DevouringHost01 - V03 - Delayed Cancel Aura P2 (Hufton)"] = {
1245487,
},
["Focusing Lens"] = {
1245490,
},
["Feral Roar"] = {
1245492,
1245505,
},
["Cosmetic - Alpha State 0% - W/Sound"] = {
1245501,
},
["Rising Sun Kick Check"] = {
1245502,
},
["Spinning Crane Kick Check"] = {
1245503,
},
["Blackout Kick Check"] = {
1245504,
},
["Tiger Palm Check"] = {
1245506,
},
["Wenalo's Haste Potion"] = {
1245507,
},
["Ilomai's Finesse Elixir"] = {
1245515,
},
["Nayeli's Critical Ointment"] = {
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
["Reset Energy"] = {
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
["Crystallized Memory"] = {
1245562,
1245566,
1245831,
},
["12.0 Delves - DevouringHost01 - V03 - Bomb: Spawn Spell (Hufton)"] = {
1245564,
},
["Ripping Talons"] = {
1245565,
},
["[dnt] Meat to Cauldron"] = {
1245571,
},
["Cancel Weapons"] = {
1245589,
},
["[dnt] Signal Meat to Cauldron"] = {
1245600,
},
["Kill Credit to Demon Creator (DNT)"] = {
1245620,
},
["Powder Pressure"] = {
1245629,
},
["Sanguithorn Gale"] = {
1245635,
},
["Arcane Insanity"] = {
1245643,
},
["Rakfang"] = {
1245645,
1245647,
1264892,
1280355,
},
["[DNT] Fill Reliquary"] = {
1245648,
},
["Saddled Up!"] = {
1245649,
},
["Cancel Saddled Up [DNT]"] = {
1245650,
},
["Hunter's Momentum"] = {
1245658,
},
["Energy Regeneration"] = {
1245659,
1295303,
},
["Hawkstrider Vehicle - Ping Self and Summons [DNT]"] = {
1245661,
},
["Reverse Cast Taplist (DNT)"] = {
1245663,
},
["Regurgitate Kobold"] = {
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
["Alnsight"] = {
1264920,
},
["Runestone Visual"] = {
1245699,
},
["[dnt] Signal Mushroom to Cauldron"] = {
1245701,
},
["Alnshroud"] = {
1245727,
1270820,
1276114,
},
["Corrupted Feathers"] = {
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
["Approaching Exhaustion"] = {
1245745,
},
["Alndust Energy"] = {
1245748,
},
["Blightcap Bash"] = {
1245749,
},
["Singularity Lens"] = {
1245750,
},
["Play Client Scene (DNT)"] = {
1245755,
1245783,
},
["[DNT] In Reality"] = {
1245762,
},
["Bloody Command"] = {
1245767,
1245779,
},
["Bloody Debt"] = {
1245769,
},
["Blightroot Rupture"] = {
1245772,
},
["Aspore's Fury"] = {
1245774,
},
["[DNT]Technique Enabling Aura"] = {
1245776,
},
["Shadowy Fingers [DNT]"] = {
1245777,
1268902,
},
["Echo of Predation"] = {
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
["Ring Out"] = {
1245825,
1245826,
1247670,
},
["Cosmic Orb"] = {
1245829,
1245841,
},
["Generic: Camera Shake with Rumble Sound (Hufton)"] = {
1245833,
},
["[dnt] Snack to Player"] = {
1245836,
},
["Runestone Choice"] = {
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
["Cannibalized Essence"] = {
1245842,
1245844,
1255546,
},
["Crumbling Rubble"] = {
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
["Alndust Essence"] = {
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
["Catch (Part 1)"] = {
1245865,
1303834,
},
["Catch (Part 2)"] = {
1245866,
},
["Orbiting Matter"] = {
1245874,
1245925,
},
["Being Summoned"] = {
1245875,
},
["Catch Part 1 (Reverse Cast 2) (DNT)"] = {
1245878,
},
["Catch Part 2 (Reverse Cast 1) (DNT)"] = {
1245879,
},
["Minor Blessing of Halazzi"] = {
1245881,
},
["Minor Blessing of Jan'alai"] = {
1245884,
},
["Major Blessing of Halazzi"] = {
1245885,
},
["Toss Skyshards"] = {
1245915,
},
["Nightbreaker's Power"] = {
1254007,
},
["Teardown"] = {
1245922,
},
["Attunement Pod"] = {
1245927,
1245936,
1245942,
},
["Defeat"] = {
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
["Act of Service"] = {
1245937,
},
["[DNT] Aln'sharan's Call"] = {
1245946,
},
["Limits Unbound"] = {
1245947,
},
["Ephemeral Blessing"] = {
1245950,
},
["Ride Kalgorg"] = {
1245953,
},
["[DNT] Loot Spore - Spawn Warning"] = {
1245966,
},
["[DNT] Change Research Preferences"] = {
1245970,
},
["Explosive Spheres"] = {
1245980,
1245997,
1245999,
},
["[DNT] NPC Ride Kalgorg"] = {
1245990,
},
["Earthen Hospitality Cheese-Like Brick"] = {
1245994,
},
["Dornic Sliced Mineloaf"] = {
1245995,
},
["Echoes"] = {
1245996,
},
["Unlocking Hidden Trove"] = {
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
["Shattered Spawn"] = {
1246025,
},
["Push Loot Farstrider Rec (DNT)"] = {
1246034,
},
["Fuel Up"] = {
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
["Command: Exercise Dominance"] = {
1246061,
1246164,
1246253,
},
["Abyssal Polearm"] = {
1246068,
},
["[DNT] Moldering Fighter Aura"] = {
1246073,
},
["Crackuelin"] = {
1246076,
},
["Fury of Silvermoon"] = {
1246078,
1246079,
1246080,
},
["Push Loot Blood Knight Rec (DNT)"] = {
1246081,
},
["Delver's Headquarters"] = {
1246082,
1251977,
},
["Push Loot Magister Rec (DNT)"] = {
1246083,
},
["Triple Cast Rec Loot (DNT)"] = {
1246084,
},
["[DNT] Summon Chunks"] = {
1246090,
},
["Cosmetic - Void Teleport Away"] = {
1246091,
},
["Allegiance"] = {
1246099,
1247773,
},
["Portal Advert (DNT)"] = {
1246107,
1246109,
},
["Signal Vereesa"] = {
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
["The Echoless Flame"] = {
1246116,
1246220,
1246251,
1255177,
},
["Light's Admonishment"] = {
1246117,
},
["Suramar Stasis"] = {
1246123,
},
["Shrieking Quartz"] = {
1246124,
},
["[DNT]Waystone Visual"] = {
1246125,
},
["Call of Ohn'ahra"] = {
1246126,
},
["[DNT] Call for Help"] = {
1246127,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Talk & Talk (Hufton)"] = {
1246129,
},
["Shadow Clone Debuff"] = {
1246130,
},
["Call of Al'Akir"] = {
1246131,
},
["Touch of Oblivion"] = {
1246143,
},
["Remove Binding"] = {
1246144,
},
["Alndust Upheaval"] = {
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
["Summon Za'hran"] = {
1246153,
1247674,
1247675,
1247676,
1247677,
1269552,
},
["Wildroot Weave"] = {
1246154,
1246156,
1246157,
1263711,
1263714,
1263759,
},
["Repossessed"] = {
1246159,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Elves"] = {
1246163,
},
["Burning Effigies"] = {
1246170,
1246177,
1257901,
},
["[DNT] Lucia Kalgorg Beam"] = {
1246171,
},
["Entropic Unraveling"] = {
1247907,
},
["Echo of Memory"] = {
1246176,
},
["Echo of Memory Maintain"] = {
1246178,
},
["Play Ship Cannons Scene (DNT)"] = {
1246180,
},
["Flickergate Activated"] = {
1246187,
},
["Relic 04 - Attune to the Echoless Flame (CHANGE TO START MINI-GAME!) [DNT]"] = {
1246189,
},
["Cosmetic Belf Wine Glass"] = {
1246205,
},
["Brutal Snap"] = {
1246209,
},
["Summoned Trapbot"] = {
1246236,
},
["Summoned Voidstalker"] = {
1246237,
},
["Summoned Creeper"] = {
1246238,
},
["Summoned War-Bear"] = {
1246239,
},
["Summoned Storm"] = {
1246240,
},
["Summoned Dragonhawk"] = {
1246241,
},
["Summoned Grovecrawler"] = {
1246242,
},
["Summoned Lightspawn"] = {
1246243,
},
["Summoned Voidwraith"] = {
1246244,
},
["Summoned Voidwalker"] = {
1246245,
},
["Summoned Ghoul"] = {
1246246,
},
["Summoned Manafiend"] = {
1246247,
},
["Summoned Drustleaper"] = {
1246248,
},
["Summoned Shadow"] = {
1246249,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Critter"] = {
1246252,
},
["[DNT] Spawn H 3 loop"] = {
1246254,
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
["Shadow Bind"] = {
1246300,
},
["AI Advert - Endeavor - Mechagon -  Mechagnome Teleport"] = {
1246310,
},
["Summon Mini-Medical Team"] = {
1246313,
},
["[dnt] Fear"] = {
1246314,
1277156,
},
["[dnt] Despawn (with Delay)"] = {
1246315,
},
["Medicalize"] = {
1246316,
1246319,
},
["Meddy Dialogue (DNT)"] = {
1246317,
},
["Mini-Medical Team"] = {
1246320,
1246321,
},
["Spotlight (Scaled to Creature)(50% Alpha)"] = {
1246322,
},
["Phase Cutter"] = {
1246323,
1246324,
1247713,
},
["Phase Skimmer"] = {
1246325,
},
["Mortified!"] = {
1246326,
},
["First Vision Trigger"] = {
1246330,
},
["Second Vision"] = {
1246331,
1246449,
},
["Third Vision"] = {
1246332,
1246450,
},
["KC: Clues [DNT]"] = {
1246334,
},
["Pressed the Button"] = {
1246336,
},
["[DNT] 11.2.7 - Neighborhood - Intiaitive - Mechagon - Phase Aura - (JKM)"] = {
1246337,
},
["Horde Delve"] = {
1246340,
},
["Alliance Delve"] = {
1246341,
},
["Letting People Hide"] = {
1246342,
},
["Phaseblood Potion"] = {
1246345,
1246346,
1248290,
1248291,
1248294,
1248303,
1248308,
},
["Voidlink"] = {
1246349,
1246350,
},
["Hunger from Beyond"] = {
1248322,
},
["Street Smart"] = {
1246366,
},
["[DNT]Disqualified Aura"] = {
1246368,
},
["Phase Hunt"] = {
1246369,
1246371,
},
["Morta'ka Contained"] = {
1246370,
},
["Awaken the Lightbloom"] = {
1246372,
1246382,
1246527,
1246559,
},
["Remnants of Conquest"] = {
1246374,
},
["Remnants of Entropy"] = {
1246375,
},
["Half-formed Blade"] = {
1246376,
1257506,
},
["Devourer's Heart"] = {
1246377,
},
["Listen for Bloodlust"] = {
1246381,
1246383,
1246465,
1246467,
},
["Seekers 01 (DNT)"] = {
1246420,
},
["Lightbloom Tainted"] = {
1246443,
},
["Update Interaction [DNT]"] = {
1246444,
},
["First Vision"] = {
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
["Rift Slash"] = {
1246461,
1246462,
1258401,
},
["Bramble Blade"] = {
1246468,
1260787,
},
["[DNT] Remix Intro"] = {
1246470,
},
["[DNT] Apparatus Missile"] = {
1246471,
},
["Arcanomatrix Sieve Sound Stalker"] = {
1246489,
1246511,
},
["Bramble Step"] = {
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
["Root Awakening"] = {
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
["Entropic Unity"] = {
1246536,
1246537,
},
["Null Binding"] = {
1246541,
},
["[DNT] Object Cosmetic"] = {
1246546,
1246548,
},
["Empyrean Zapper"] = {
1246552,
},
["Spontaneous Immolation"] = {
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
["Mecha-Bomb"] = {
1246575,
},
["Imploding Void"] = {
1246576,
},
["Nalorakk's Roar"] = {
1246578,
},
["Conductive Totem"] = {
1246579,
},
["Heart-Seeking Arrows"] = {
1246581,
},
["Binding Roots"] = {
1246582,
},
["Eruption of Light"] = {
1246583,
},
["Sudden Freeze"] = {
1246586,
},
["Wild Mana"] = {
1246587,
},
["Bursting Thorns"] = {
1246588,
},
["[DNT]Empowered Broker Qualifying Aura"] = {
1246590,
},
["[DNT]Aura Checks"] = {
1246606,
},
["Concentrated Lightbeam"] = {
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
["Celestial Carver"] = {
1246610,
1246758,
},
["Arcanic Precision"] = {
1246611,
},
["Energy Splinter"] = {
1246612,
},
["Overloading Mana Siphon"] = {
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
["Scrying Activation"] = {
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
["Affected"] = {
1246651,
},
["Yu'relen's Elixir"] = {
1246655,
},
["Lightsap"] = {
1246660,
},
["Rend [DNT]"] = {
1246662,
},
["Holding Letter [DNT]"] = {
1246668,
},
["Focus Potion"] = {
1246702,
1293868,
},
["Sanguine Catalyst"] = {
1246674,
},
["Savant's Potion"] = {
1296729,
1331902,
},
["Effervescent Brew"] = {
1246688,
1251425,
},
["Energy Potion"] = {
1246707,
1319597,
},
["Feared"] = {
1246711,
},
["[DNT]check stack of aura visual"] = {
1246712,
},
["Voted"] = {
1246718,
},
["[DNT] Create Flower"] = {
1246721,
},
["[DNT] Breath Facing"] = {
1246743,
},
["Persuade"] = {
1246748,
},
["Floating Teapot [DNT]"] = {
1246750,
},
["Magic Shackle"] = {
1246756,
1246997,
1247000,
1247001,
},
["Arcane Precision"] = {
1246757,
},
["Residual Void"] = {
1246759,
},
["Fel Dampening Ward - Apply Shader Aura"] = {
1246766,
},
["Recently Tested"] = {
1246770,
},
["Corrupted!"] = {
1246771,
},
["Ghostflower Tea"] = {
1247739,
},
["Ping Corrupted Creature [DNT]"] = {
1246782,
},
["Stellar Core"] = {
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
["Temporal Tear"] = {
1246796,
},
["[DNT] Infernal Spawn"] = {
1246800,
},
["Summoning Heka'tamos"] = {
1246808,
},
["Ritual Cosmetic"] = {
1246809,
1246812,
1246814,
},
["Drink Tea"] = {
1246810,
1249583,
1249586,
},
["Improved Shatter"] = {
1246811,
},
["Void Spore"] = {
1246813,
},
["The 1 Ring"] = {
1246815,
},
["Armoire of Invincibility"] = {
1246818,
},
["Searing Magma"] = {
1246821,
},
["Journey's End (Season 3)"] = {
1246824,
},
["Knee Seeking Arrow"] = {
1246826,
1246833,
},
["[DNT] Unstable Mixture Ping"] = {
1246828,
},
["Shadowguard Sapper"] = {
1246835,
},
["Boots of Speedy Blinding"] = {
1246841,
1246844,
},
["Overload Arcane Barrier"] = {
1246843,
},
["[DNT] Arcane Barrier Cosmetic"] = {
1246846,
},
["[DNT]Energy"] = {
1246848,
},
["Deck of Several Things"] = {
1246850,
1246853,
1246854,
1246859,
},
["Fake Fixate"] = {
1246857,
1246880,
},
["Lightbloom's Essence"] = {
1246858,
1246866,
1247036,
1308388,
},
["Martin Fury"] = {
1246861,
},
["Withered Plant Pulling"] = {
1246867,
},
["Akil'zon, Loa of Victory"] = {
1246869,
},
["[DNT]Relocator Cooldown Aura"] = {
1246873,
},
["Jug of Endless Mayonnaise"] = {
1246876,
},
["Overwhelm Prey"] = {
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
["Grief's Impact"] = {
1246887,
},
["Tenebrous Ren'dorei Armillary"] = {
1246889,
},
["Brilliant Phoenix Harp"] = {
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
["Ensorcelled Broom"] = {
1246904,
},
["Font of Gleaming Water"] = {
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
["Infusion Pylons"] = {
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
["Halazzi, Loa of the Hunt"] = {
1246931,
},
["Jan'alai, Loa of Magic"] = {
1246932,
},
["Nalorakk, Loa of War"] = {
1246933,
},
["Kulzi, Loa of Medicine"] = {
1246934,
},
["Filo, Loa of Childhood"] = {
1246935,
},
["Pahk, Loa of the Depths"] = {
1246936,
},
["Embossed Sin'dorei Fur Rug"] = {
1246937,
},
["Leather-Bound Haranir Wall Shelf"] = {
1246938,
},
["Mot'amra, Loa of Pestilence"] = {
1246944,
},
["Arm Arcano Emitter"] = {
1246945,
},
["Abysslick"] = {
1246955,
},
["Primal Echo"] = {
1246957,
},
["[DNT] Throw Missile"] = {
1246958,
},
["[DNT] Warp Stalker Catch"] = {
1246961,
1246964,
},
["Blindfolded"] = {
1246980,
},
["Poison Spear Volley"] = {
1246986,
1246987,
1247028,
1253315,
1253326,
},
["[DNT] Rescue Bark - Ethereal"] = {
1247009,
},
["Harbinger of the End Times"] = {
1247010,
},
["[DNT] Rescue Bark - Void Elf"] = {
1247017,
},
["Merging Void"] = {
1247018,
},
["Called"] = {
1247019,
},
["[DNT] Bonfire - HWT"] = {
1247020,
},
["Hauling Rope"] = {
1247034,
},
["Astalor's Challenge"] = {
1247041,
1248063,
},
["12.0 Max - Q02a/Q02b - Quest Accept VO"] = {
1247042,
},
["Void Siphoning"] = {
1247046,
},
["Fluorescent Shield"] = {
1247050,
},
["Frigid Focus"] = {
1247055,
},
["Filleting"] = {
1247064,
},
["Translocator"] = {
1247065,
1247079,
},
["Shadow Jump"] = {
1247078,
1247115,
1247117,
},
["Void Whirlwind"] = {
1247085,
},
["[DNT] Siphon Stave Trail - West"] = {
1247088,
},
["Cone of Frost"] = {
1247090,
},
["[DNT] Siphon Stave Trail - Central"] = {
1247092,
},
["[DNT] Siphon Stave Trail - Eastern"] = {
1247096,
},
["Painting Mural"] = {
1247108,
},
["Cute?"] = {
1247128,
},
["Scary?"] = {
1247129,
},
["Efficient Prayers"] = {
1247131,
},
["Transformation Ritual"] = {
1247134,
},
["Root Dash Delivery!"] = {
1247135,
},
["Bend Roots to Ruilla's Will"] = {
1247148,
},
["Relic 06 - Wire Uncrossing Mini-Game 03 - Kill Credit to Player Only + Cancel Aura [DNT]"] = {
1247151,
},
["Player Aura"] = {
1247155,
1293467,
},
["Arcane Manifestation Death Cosmetic"] = {
1247158,
},
["Slaughter Prey"] = {
1247161,
1247191,
},
["Void Manifestation Death Cosmetic"] = {
1247162,
},
["[DNT] Outsiders Leave"] = {
1247165,
},
["Return Grief"] = {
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
["Rejuvenating Burned Lasher"] = {
1247185,
},
["Harrowing Arrow"] = {
1247196,
},
["Soothing the Land"] = {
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
["Russula's Outreach"] = {
1247270,
},
["Root of the World"] = {
1247271,
},
["On'ohia's Call"] = {
1247272,
},
["[DNT] Bonfire - Silly"] = {
1247273,
},
["Sky's Hope"] = {
1247274,
},
["[DNT] Bonfire - Nothing"] = {
1247276,
},
["Purifying Beam"] = {
1247282,
},
["Timerunner's Mayhem"] = {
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
["Drum of Renewed Bonds"] = {
1247951,
1269166,
},
["Relic 06 - Accepting Guardianship 01 - Root + Client-Side Scene [DNT]"] = {
1247314,
},
["Relic 06 - Accepting Guardianship 02 - Kill Credit with Label to Player Only [DNT]"] = {
1247315,
},
["Blackcore"] = {
1247370,
1247375,
},
["Chosen of Nalorakk"] = {
1247374,
1267088,
1282836,
},
["Volatile Totem"] = {
1247376,
1247516,
},
["Relic 06 - Root Path Client-Side Scenes [DNT]"] = {
1247380,
},
["Relic 06 - PC BattleRoar Animkit to Chase away Poison from Above [DNT]"] = {
1247388,
},
["K'aresh World Quest"] = {
1247398,
},
["[DNT]So'leah Great Vault Credit Aura"] = {
1247399,
},
["Portal to Eversong Woods"] = {
1247406,
},
["Portal to Z2"] = {
1247407,
},
["Portal to Z3"] = {
1247408,
},
["Portal to Z4"] = {
1247409,
},
["Portal to Fun"] = {
1247410,
},
["Red Veil, Ready Hand"] = {
1247421,
},
["Doomsayer Phase"] = {
1247502,
},
["Vile Root"] = {
1247517,
1259067,
},
["Summon Voidstalkers [DNT]"] = {
1247518,
},
["Explosive Combustion"] = {
1247522,
},
["Chunky Soul Bits"] = {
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
["Freeing Nadia"] = {
1247572,
},
["[DNT] Feed Tea"] = {
1247573,
},
["Akil'zon's Clarity"] = {
1247577,
},
["Halazzi's Swiftness"] = {
1247578,
},
["Jan'alai's Warmth"] = {
1247579,
},
["Nalorakk's Resolve"] = {
1247580,
},
["Arcanomatrix Sound Descending"] = {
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
["Gravity Wave"] = {
1247611,
1247612,
1250836,
1250838,
},
["Equip Transmog Outfit"] = {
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
["Shadra's Gift"] = {
1248161,
},
["Star-in-a-Jar"] = {
1247632,
},
["[DNT] [Do not use] UX test break all machine"] = {
1247633,
},
["Eternus' Trial: Sands of Time"] = {
1247636,
1247643,
},
["Adarus' Spare Blindfold"] = {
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
["I See... Absolutely Nothing"] = {
1247671,
},
["[DNT] Taunt Crowd - On Channel Interrupted"] = {
1247678,
},
["[DNT] [Do not use] UX test break 1 machine"] = {
1247682,
},
["Thornspike"] = {
1247746,
},
["Moldering"] = {
1247688,
},
["Protect and Heal Harandar"] = {
1247696,
},
["Scared Away"] = {
1247701,
},
["Moratari's Calculation"] = {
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
["Clear Catch Up"] = {
1247718,
},
["Launch The War Within Catch Up"] = {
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
["Eternus' Trial: Timeways Manifested"] = {
1247752,
1247755,
},
["Lightmadness"] = {
1247753,
1247960,
1253902,
1253903,
1255708,
1255710,
},
["Timeways Manifested"] = {
1247758,
1255767,
},
["[DNT]Silkworm Power Bar Color"] = {
1247763,
},
["Winter's End"] = {
1247775,
},
["[DNT] Hex Glow"] = {
1247801,
},
["Summon Hungry Mercenary"] = {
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
["Repulsive Echo"] = {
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
["Clear Current Transmogrifications"] = {
1247917,
},
["Collect Berries"] = {
1247920,
1247941,
},
["Cancel Bombing Run Clientscene [DNT]"] = {
1247927,
},
["Purifying Beam (Impact Visual) [DNT]"] = {
1247936,
},
["Umbral Lash"] = {
1247937,
1248006,
1252885,
1271388,
},
["[DNT] Close to Steward"] = {
1247950,
},
["Portal to Hate Spire"] = {
1247954,
},
["Burden of Loss"] = {
1247957,
},
["Return Loss"] = {
1247958,
},
["Doomsayer: Option 1"] = {
1247961,
},
["12.0 Max Campaign - Ch 1 - Technicians Servicing Warframe"] = {
1247962,
},
["[DNT] Ping Steward - Cover"] = {
1247964,
},
["Doomsayer: Option 2"] = {
1247968,
},
["Doomsayer: Option 3"] = {
1247969,
},
["Lightscar Flare"] = {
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
["Collect Microwell"] = {
1247977,
1247986,
},
["Eternus' Trial: Dusk of the Infinite"] = {
1247979,
1247980,
},
["Overzeal"] = {
1247982,
},
["Dusk of the Infinite"] = {
1247983,
},
["Risen Spirit"] = {
1247992,
1247995,
1247996,
1248005,
},
["Motivated Murderer"] = {
1247993,
},
["Eternus' Trial: Twilight Reflections"] = {
1247994,
1248051,
},
["Heat Sink"] = {
1248002,
},
["Dualcasting Adept"] = {
1248014,
},
["Astral Scouting"] = {
1248015,
},
["[DNT] Lightbloom Teleport"] = {
1248022,
},
["Ooze Boot"] = {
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
["Repair Protocols Available"] = {
1248034,
},
["[DNT] Ping Thornmaw"] = {
1248036,
},
["Catch Up Choice"] = {
1248038,
},
["Summon Tome"] = {
1248048,
1257537,
},
["Consult the Tome"] = {
1248049,
1255165,
},
["Orb Breaker"] = {
1248052,
},
["Twilight Reflections"] = {
1248054,
},
["[DNT] Massive Damage"] = {
1248056,
},
["Portal to Grief Spire"] = {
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
["Nether-warped Seedling"] = {
1248105,
1248107,
},
["Blood Contract"] = {
1248108,
1248109,
1249932,
},
["Unstable Singularity"] = {
1248116,
1248121,
1263984,
1264191,
1282770,
},
["Portal to Pit of Spite (Dungeon: Voidscar Arena)"] = {
1248113,
},
["Twilight Spy"] = {
1248114,
1266712,
},
["Launch Harbinger"] = {
1248118,
},
["[DNT] Cosmetic Attack"] = {
1248124,
},
["Paid in Blood"] = {
1248126,
},
["Holy Dissolve In + Poof"] = {
1248127,
},
["Stay While - Family Drama"] = {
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
["Out-of-Bounds"] = {
1248155,
1254406,
1254407,
},
["Throw Sign"] = {
1248157,
},
["What's For Lunch"] = {
1248164,
},
["[PH] Trigger Minigame"] = {
1248170,
},
["Dagger to the Throat"] = {
1248172,
1249933,
},
["Collect Furious Tiki Mask"] = {
1306499,
},
["[DNT] Slow Aura"] = {
1248183,
1295373,
},
["[DNT]anim swap overwrite"] = {
1248185,
},
["Teleport: Murder Row"] = {
1253942,
},
["Call Witherbark"] = {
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
["Phase Slash"] = {
1248209,
1248211,
},
["Teleport to Entrance (DNT)"] = {
1248212,
},
["Bloodsworn"] = {
1248214,
},
["[DNT]Littler machine on"] = {
1248216,
},
["Wingthem"] = {
1248222,
1248731,
},
["Summon Astre"] = {
1248227,
1248732,
},
["Soulbinder's Anger"] = {
1248236,
},
["Infinite Possibilities"] = {
1248240,
1248244,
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
1271557,
1271597,
1271708,
},
["Aggro Nearby"] = {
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
["Sail to Silvermoon"] = {
1248297,
},
["[DNT] House Purchased"] = {
1248306,
1265354,
},
["Inhibiting Touch"] = {
1248333,
},
["Ethereal Chest (DNT)"] = {
1248326,
},
["Prison Beams"] = {
1248332,
},
["Loom'ithar[DNT]"] = {
1248336,
},
["Damaged Automatic Footbomb Dispenser"] = {
1248340,
},
["Fly Like an Eagle"] = {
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
["Cosmic Wave"] = {
1248418,
},
["[DNT] Haranir Allied Race Border"] = {
1248426,
},
["[DNT] Haranir Allied Race Border - Area Trigger"] = {
1248427,
},
["Three Dimensional Misprint"] = {
1248428,
1248429,
},
["Damaged Biofuel Rocket Gear"] = {
1248431,
},
["[DNT] 11.2 Raid - Manaforge - Electric Pipe - Sound Squisher"] = {
1248441,
},
["[DNT] Cancel Weapon Visuals"] = {
1248454,
},
["Reciprocal Power"] = {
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
["Poison of the Forgotten Master"] = {
1248501,
1248517,
1249934,
},
["[DNT] Shotgun Visual"] = {
1248503,
},
["Weapon Glow"] = {
1248504,
1248653,
},
["RPE Intro Scene Done (DNT)"] = {
1248512,
},
["Flightripper Hook"] = {
1248513,
},
["Throw Midsummer Torch"] = {
1248524,
},
["[DNT] Cancel Weapon Auras"] = {
1248563,
},
["No Witnesses"] = {
1248595,
1249946,
},
["[DNT] Spores"] = {
1248596,
},
["[DNT] Spore Fog"] = {
1248600,
},
["No Witnesses Proc"] = {
1248601,
},
["Grinding Bog Herbs"] = {
1248608,
1248609,
1281519,
1281520,
},
["Ren'dorei Void Projector"] = {
1248610,
},
["Ren'dorei Lightpost"] = {
1248611,
},
["Ambient Aethercharged Crystal"] = {
1248612,
},
["Ren'dorei Stargazer"] = {
1248613,
},
["Small Telogrus Lamp"] = {
1248614,
},
["Ren'dorei Crafting Framework"] = {
1248615,
},
["Ren'dorei Warp Orb"] = {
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
["Honoring the Flame"] = {
1248648,
},
["[DNT] Sheathing/Unsheathing Test"] = {
1248658,
},
["Ghost Gear"] = {
1248660,
},
["Cast Queue: Unrelenting"] = {
1248662,
},
["Placing Rune"] = {
1248670,
},
["Pour Death Rite Mixture"] = {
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
["Hastening Ward"] = {
1248689,
},
["Skyfire Heel"] = {
1248704,
1248705,
1248712,
},
["Leeching Jaws"] = {
1248706,
1248708,
},
["Holding Wine"] = {
1248707,
},
["Heavenly Flames"] = {
1248716,
},
["Sounding Alarm"] = {
1248717,
},
["Cosmic Vitality"] = {
1248720,
1248725,
1248729,
1248730,
1248733,
1248744,
},
["Scorching Suns"] = {
1248724,
},
["[DNT] Decimus Conversation Choice"] = {
1248727,
},
["Malignant Catalyst"] = {
1282509,
1282518,
1282600,
1282624,
1291736,
1294107,
1297226,
1297227,
},
["Crashing Fists"] = {
1248747,
},
["Cyclone's Drift"] = {
1248749,
},
["Unshakeable Drive"] = {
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
["Corrupt the Blood"] = {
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
["Clear the Witnesses"] = {
1248793,
},
["Personal Phase - Aura [DNT]"] = {
1248794,
},
["Expedient Arcanocrystal Shard"] = {
1248795,
},
["Dealbreaker"] = {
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
["Jadefire Fists"] = {
1248823,
},
["[DNT] Research Count"] = {
1248824,
},
["Airborne Rhythm"] = {
1248833,
1248835,
},
["Hurricane's Vault"] = {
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
["Ouroboric Curse"] = {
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
["Spectral Decay"] = {
1248857,
},
["Mantle of Stars"] = {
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
["Deathgorged Vessel"] = {
1248863,
1252864,
},
["Sanctum's Edict"] = {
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
["Nether Entropic Kris"] = {
1248871,
1248872,
1248873,
1248874,
1248915,
1266072,
1266077,
1266078,
},
["Corrosive Bilespear"] = {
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
["Motionless Nulltide"] = {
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
["Mandate of Sacred Death"] = {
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
["Ebon Crown of Subjugation"] = {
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
["Dundun's Favor"] = {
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
["Soul-Cracking Dreamcatcher"] = {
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
["Lucky Coin"] = {
1248970,
},
["Clean Streets of Dalaran"] = {
1248972,
},
["[DNT] Test Interact Aura"] = {
1248978,
},
["Uninterrupted Working"] = {
1248984,
},
["Wild Bloom"] = {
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
["Interruptable Shock"] = {
1249013,
1249021,
},
["Eclipsing Step"] = {
1249014,
1249020,
1249027,
1249043,
1261560,
},
["Elemental Strikes"] = {
1249016,
1249099,
1249161,
1249170,
},
["Tiny Ball of Rage"] = {
1249018,
},
["Musical Merrymaker"] = {
1249023,
},
["Interrupt Check (DNT)"] = {
1249028,
},
["[DNT] Marker: Spawned Version of Creature"] = {
1249030,
},
["Left Swing"] = {
1249036,
},
["[DNT] Skyriding Area Trigger"] = {
1249038,
},
["Right Swing"] = {
1249039,
},
["Reset Interrupt (DNT)"] = {
1249042,
},
["Now Perform \"Left Swing\""] = {
1249045,
1331083,
},
["Now Perform \"Right Swing\""] = {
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
["Fatebound Coin Flips"] = {
1249093,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Quest Summons Pulse"] = {
1249096,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Corpse Return Void Missiles"] = {
1249097,
},
["Free Umbric"] = {
1249098,
},
["[DNT] Summon Zul'jarra"] = {
1249101,
1249151,
1268708,
},
["Zapped!"] = {
1249104,
},
["Make Interactible - Targeted"] = {
1249109,
},
["Receive Wraps"] = {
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
["Ping Zul'jarra"] = {
1249131,
},
["Remove Nanea Helm"] = {
1249132,
},
["Arena Smoke Bomb Aura"] = {
1249139,
},
["Channel: Void Focus on Self"] = {
1249153,
},
["Beam to Ley Channel"] = {
1249158,
},
["Tone Deaf"] = {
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
["Activate Nalorakk"] = {
1249177,
},
["Lightbloom Bramble"] = {
1249179,
},
["[DNT] Dummy Ping - Eagles"] = {
1249180,
},
["[DNT] Manaforge Vandals Rewards Renown Unlock"] = {
1249181,
},
["Pactsworn"] = {
1249185,
},
["[DNT] Snow Storm"] = {
1249187,
},
["{DNT} Teleport to Meadery"] = {
1249188,
},
["Overflowing Purse"] = {
1249190,
},
["Delivered Doom"] = {
1249194,
},
["Chosen's Revelry"] = {
1249201,
},
["Rush to the Inevitable"] = {
1249204,
1249208,
},
["{DNT} Teleport to Taelloch"] = {
1249205,
},
["Discordant Roar"] = {
1249207,
1255164,
},
["[DNT] Timewarped Obelisk Despawn Visual"] = {
1249210,
},
["Fate Intertwined"] = {
1249215,
},
["Submerge (DNT)"] = {
1249222,
},
["Gore Slash"] = {
1249223,
},
["Dirt Credit [DNT]"] = {
1249224,
},
["[DNT] Cloak Currency"] = {
1249244,
1249245,
},
["Boundless"] = {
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
["Void Breach"] = {
1249257,
1253798,
1253838,
},
["Support of the Hash'ey"] = {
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
["Guilt"] = {
1249270,
},
["Destructive Technique"] = {
1249278,
1332605,
},
["To The Bone"] = {
1249279,
1327339,
},
["Trail of Cinders"] = {
1249280,
1326683,
1326688,
1326721,
},
["Parting Gambit"] = {
1249281,
1326511,
1326512,
1326529,
},
["Infernal Surgeon"] = {
1249282,
1326743,
},
["Silver Bullet"] = {
1249284,
1326939,
1326942,
},
["Stygian Fireworks"] = {
1249285,
1332903,
},
["Sawed Off"] = {
1249286,
1326953,
},
["Fatal Bond"] = {
1249287,
1329461,
1329466,
1329490,
1329491,
},
["Dance with the Devil"] = {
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
["Max Health"] = {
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
["Max Focus"] = {
1249349,
1249350,
1249351,
1249352,
1249353,
},
["Critical Strike Chance"] = {
1249359,
1249407,
1249408,
1249409,
1249410,
1249568,
},
["Called Demon"] = {
1249362,
1249366,
},
["Training Fatigue"] = {
1249363,
},
["Stay Awhile Push [DNT]"] = {
1249364,
},
["[DNT] Mor'duun Cosmetic Aura"] = {
1249368,
},
["Salt and Sulfur"] = {
1249370,
1327008,
},
["Spider Mines"] = {
1249371,
1327024,
},
["Greet Vanguard"] = {
1249375,
},
["Briar Hex"] = {
1249378,
1328403,
1328413,
1328443,
},
["Agonizing Thorns"] = {
1249379,
1329613,
},
["Nocturne"] = {
1249383,
1329626,
},
["Bloated Toads"] = {
1249386,
1329184,
1329194,
1329195,
1329198,
1329329,
},
["Lunar Moths"] = {
1249388,
1316399,
},
["Night's Portent"] = {
1249389,
},
["Crusader's Benedictions"] = {
1249392,
},
["Sanguine Reliquary"] = {
1249393,
},
["Herald's Puzzle Box"] = {
1249394,
},
["[DNT] Skip Credit"] = {
1249397,
1278088,
},
["Critical Strike Damage"] = {
1249411,
1249412,
1249413,
1249414,
1249415,
1249416,
1249569,
1331373,
},
["Dodge Chance"] = {
1249417,
1249418,
1249419,
1249420,
1249421,
1249570,
},
["Oracular Fish"] = {
1249426,
},
["Satyr's Harp"] = {
1249427,
},
["World Tree's Leaf"] = {
1249428,
},
["Crone's Familiar"] = {
1249429,
},
["Giant's Sprout"] = {
1249431,
1332124,
},
["Unburdened Step"] = {
1249434,
1249435,
},
["Starshard Nova"] = {
1251619,
1251627,
},
["Starshard"] = {
1249455,
1254379,
1254382,
},
["Ghostflower Reverie"] = {
1249460,
},
["Create Translocator [DNT]"] = {
1249461,
},
["Deal: Cartel Zo"] = {
1291477,
},
["Deal: Cartel Ba"] = {
1291474,
},
["Deal: Cartel Om"] = {
1291475,
},
["Zo Dead Drop"] = {
1249470,
},
["Ba Dead Drop"] = {
1249471,
},
["Om Dead Drop"] = {
1249472,
},
["Carrion Swoop"] = {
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
["Memory of Fire"] = {
1249484,
},
["Following Awe'ohna's Path"] = {
1249499,
},
["{DNT} Teleport to Halls of Awakening"] = {
1249527,
},
["Tools of the Trade"] = {
1249528,
1251603,
},
["Battle Drums"] = {
1249529,
1270850,
},
["Fiery Assault"] = {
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
["Improved Guard"] = {
1249547,
1249548,
1249549,
1249551,
1319337,
},
["Barrier Improvement"] = {
1249552,
1249553,
1249554,
1249555,
},
["Evade Charge"] = {
1249556,
1249557,
1249559,
},
["Evade Charges"] = {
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
["Touch of Lake Elrendar"] = {
1249610,
},
["Relic 07 - Awe'ohna's Flight Path Completed [DNT]"] = {
1249616,
},
["{DNT} Teleport to Orweyna"] = {
1249624,
},
["Zenith"] = {
1249625,
},
["{DNT} Teleport to Weaver"] = {
1249628,
},
["{DNT} Teleport to Overlook"] = {
1249636,
},
["Mana Battery"] = {
1249639,
1257124,
},
["Summon Cerul"] = {
1249647,
},
["Boon of the Reshii"] = {
1249651,
},
["Tail Thwap"] = {
1249657,
},
["Arcano Barrier"] = {
1249667,
},
["Communing with Fire"] = {
1249668,
},
["[DNT] Ping Other Fence Posts"] = {
1249676,
},
["[DNT] Bright trigger"] = {
1249678,
},
["Conical Webbing"] = {
1249685,
1288955,
},
["[DNT] Free Animal"] = {
1249687,
},
["Cuddly Webspinner"] = {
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
["Receive Fibers"] = {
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
["Wobble"] = {
1249735,
},
["Infused Feathers"] = {
1249741,
1267007,
1283587,
},
["Waiting for Energy"] = {
1249752,
},
["Combo Strikes: Rising Sun Kick"] = {
1249753,
},
["Combo Strikes: Spinning Crane Kick"] = {
1249754,
},
["Combo Strikes: Tiger Palm"] = {
1249756,
},
["Combo Strikes: Blackout Kick"] = {
1249757,
},
["Combo Strikes: Fists of Fury"] = {
1249758,
},
["Combo Strikes: Slicing Winds"] = {
1249759,
},
["Personal Phase - Spawn Boss [DNT]"] = {
1249760,
1281522,
},
["Combo Strikes: Storm, Earth, and Fire"] = {
1249762,
},
["Combo Strikes: Zenith Stomp"] = {
1249763,
},
["Combo Strikes: Crackling Jade Lightning"] = {
1249764,
},
["Combo Strikes: Whirling Dragon Punch"] = {
1249765,
},
["Combo Strikes: Strike of the Windlord"] = {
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
["Combo Strikes: Celestial Conduit"] = {
1249790,
},
["Combo Strikes: Touch of Death"] = {
1249791,
},
["12.0 Delves - TwilightsBlade02 - V01 - Spear Trap: Closed (Hufton)"] = {
1249794,
},
["Domed Webbing"] = {
1249795,
1288947,
},
["Razor Wire"] = {
1249802,
},
["{DNT} Teleport to Undermine"] = {
1249807,
},
["[DNT] Summon Own Spirit"] = {
1249808,
},
["Finish the Job"] = {
1249809,
1249810,
},
["Candy Cane Brigade"] = {
1249811,
1330937,
},
["Bringing the Brigade"] = {
1249813,
1330988,
},
["Taz'Rah Entry"] = {
1249814,
1249835,
1249992,
},
["Corrosive Spatter"] = {
1249820,
},
["Neighborhood Gift Giver"] = {
1249826,
},
["Elemental Arcane Shader - Visual - KM"] = {
1249827,
1249830,
},
["Obsidian Spiral"] = {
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
["Blessing of the Rutaani"] = {
1249895,
},
["Blessing of the Fungarians"] = {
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
["Delivery Broom"] = {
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
["Vampiric Reaping"] = {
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
["Reaped Orb"] = {
1249969,
1302595,
},
["{DNT} Teleport to Taz'avesh"] = {
1249970,
},
["Collecting Arcane Charge"] = {
1249971,
},
["Midsummer Fireworks"] = {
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
["Serving Rations"] = {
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
["Remix Points Aura"] = {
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
["Shell Guard"] = {
1250021,
},
["Whirling Tempest"] = {
1250024,
},
["{DNT} Teleport to Shadow Point"] = {
1250025,
},
["Drink Wine [DNT]"] = {
1250028,
},
["Revive Timer"] = {
1250031,
},
["[DNT] Dummy Ping - Ogre"] = {
1250035,
},
["Inspiring Strike"] = {
1250036,
},
["Medic Pack"] = {
1250037,
},
["Harmonic Combo"] = {
1250041,
},
["Echo Technique"] = {
1250042,
},
["Voidgrasp"] = {
1250054,
},
["Broom Ride [DNT]"] = {
1250057,
},
["Catch Ghost"] = {
1250058,
},
["Ghost Ray"] = {
1250059,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [1]"] = {
1250066,
},
["Ghosts Collected"] = {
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
["[DNT] Skybox Test"] = {
1250097,
},
["Tongue Toss"] = {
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
["Secondary Poisoning"] = {
1250141,
1250216,
},
["Crimson Vial Fumes"] = {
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
["Ice Ray"] = {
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
["Unburdened Agility"] = {
1250187,
},
["Wine Tray [DNT]"] = {
1250192,
},
["Toadspawn"] = {
1250199,
1250200,
},
["[dnt] 12.0 - Silvermoon - Jet Says A - Sig Roth B"] = {
1250202,
},
["[dnt] 12.0 - Silvermoon - Roth Says B - Sig Jet C"] = {
1250205,
},
["Kill Bubbles"] = {
1250210,
},
["Laying Traps"] = {
1250211,
},
["Sit + Hold Wine [DNT]"] = {
1250217,
},
["Taxi Node: Phase Diving"] = {
1250235,
1255779,
},
["Fel Rune of Protection"] = {
1250244,
1250251,
1250258,
},
["Void Anomaly"] = {
1250259,
1250523,
1251914,
1251916,
1253962,
},
["Resilient Load"] = {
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
["Phantom Bloom"] = {
1250314,
},
["Frost Conditioning"] = {
1250315,
},
["Lush Phantom Bloom"] = {
1250317,
},
["Poisoner's Drive"] = {
1250318,
1250319,
},
["Regicide's Reward"] = {
1250325,
1250331,
},
["Desolate Deposit"] = {
1250351,
},
["Rich Desolate Deposit"] = {
1250356,
},
["Avulsion"] = {
1250358,
},
["Canny Strikes"] = {
1250359,
},
["Elemental Tempo"] = {
1250364,
},
["Spectral Illusion"] = {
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
["Assassin Revealed"] = {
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
["Phased Mount"] = {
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
["Phased Diving Mount"] = {
1250484,
},
["High-Value Beast"] = {
1250486,
},
["Find High-Value Beasts"] = {
1250491,
},
["Tormenting Whispers"] = {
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
["Domestic Phaserover"] = {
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
["Latch's Crooked Hook"] = {
1250561,
1254328,
1255298,
},
["Kroluk's Warbanner"] = {
1255816,
},
["Xathuux's Last Roar"] = {
1254180,
},
["Nalorakk's Rage"] = {
1258222,
},
["Core Breach"] = {
1250568,
1257692,
},
["Wear Helmet"] = {
1250569,
},
["Seed of the Devouring Wild"] = {
1259352,
},
["Ready to Retaliate"] = {
1250586,
},
["Permafrost Reservoir"] = {
1260321,
},
["[DNT] Console FX"] = {
1250605,
1250606,
},
["Diverting Power..."] = {
1250607,
1250609,
1250610,
1260303,
},
["Throw Gold Fabric [DNT]"] = {
1250608,
},
["Console Power"] = {
1250611,
},
["Throw Purple Fabric [DNT]"] = {
1250612,
},
["Anomalous Force"] = {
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
["Phase Diving Mount"] = {
1250635,
},
["[DNT] Show Energy"] = {
1250642,
1250644,
},
["Takedown"] = {
1253859,
1253860,
1253862,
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
["Swarming Hunger"] = {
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
["Arcanomatrix Sieve"] = {
1250671,
},
["[DNT] Channel Up Arcane Energy - Left Hand - No Anim"] = {
1250673,
},
["[DNT] Channel Up Arcane Energy - Right Hand - No Anim"] = {
1250674,
},
["Collector's Bounty"] = {
1250683,
},
["Greedy Emissary"] = {
1250685,
},
["Eternus's Ambition"] = {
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
["[DNT] Housing - Tutorials - 03 - Decorating Started"] = {
1250703,
},
["[DNT] Housing - Tutorials - 03 - Decorating Midpoint"] = {
1250704,
},
["[DNT] Housing - Tutorials - 03 - Decorating Complete"] = {
1250705,
},
["Arcane Ritual"] = {
1250706,
1279710,
},
["Necrotic Convergence"] = {
1250708,
1250713,
1251139,
1251144,
1251611,
1256324,
1277556,
},
["Lady Marilin's Arcwine Reserve"] = {
1250711,
1257810,
},
["Mending Fence"] = {
1250714,
},
["Kill Credit: Hieron Approached (DNT)"] = {
1250716,
},
["Wrangled... For Now"] = {
1250720,
},
["[DNT] Summon Hunter"] = {
1250730,
},
["Unlit Lantern"] = {
1250734,
},
["Mental Anguish"] = {
1250735,
1250737,
},
["Lit Lantern"] = {
1250736,
},
["FX - Helpers - Dawnwell - 01 - Pool - Aura - EZ"] = {
1250743,
},
["Summon Storm Feather, Reset (SELF)"] = {
1250749,
1290953,
},
["Pain Killer"] = {
1250763,
1250823,
},
["Rare 08 - Solo - Blooming Lattice - Fish, Deep Sea - Speed Increase +Custom Spell 01 Animation [DNT]"] = {
1250771,
},
["Gamescom 2025 [DNT]"] = {
1250774,
},
["Shattering Twilight"] = {
1253024,
1268992,
1271739,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy"] = {
1250804,
},
["False Autonomy"] = {
1250806,
},
["Soulthirst Venom"] = {
1250826,
1251862,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy - Caster"] = {
1250809,
},
["Revealed Power"] = {
1250817,
},
["Strength of Resolve"] = {
1250820,
},
["Decimus Revealed"] = {
1250827,
},
["Void Exposure"] = {
1250832,
1273001,
},
["Potad-Toss"] = {
1250829,
1250831,
},
["[DNT] Cosmetic - Obliterum Forge - Despawn Enemy"] = {
1250830,
},
["Dark Enlightenment"] = {
1250835,
},
["Throw Sequins[DNT]"] = {
1250841,
},
["Fetching"] = {
1250844,
},
["Throw Shears [DNT]"] = {
1250852,
},
["Scar of Kathra'natir"] = {
1250892,
1251118,
1279081,
1279084,
1322550,
},
["Flier Toss"] = {
1250895,
},
["Memory of Ysera"] = {
1250906,
1250913,
},
["Timewarped Essence of Wyrmtongue"] = {
1250908,
},
["[PH] Void Ritual"] = {
1250909,
},
["Timewarped Wyrmtongue"] = {
1250915,
},
["Ward of the Forest"] = {
1250923,
},
["Swing Net"] = {
1250929,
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
["Bronze Frenzy"] = {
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
["Shackles of War"] = {
1250983,
},
["Combo Strikes: Rushing Wind Kick"] = {
1250987,
},
["Spiritbreaker"] = {
1250992,
1251023,
1251024,
1253767,
},
["Phase Aura [DNT]"] = {
1250995,
},
["Silvermoon Wartable"] = {
1251016,
},
["Squished"] = {
1251019,
},
["Destroying Altar"] = {
1251022,
},
["Mindpierce"] = {
1251029,
},
["Painful Invocation"] = {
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
["Vindicator's Judgment"] = {
1251408,
},
["Your First Mistake"] = {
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
["Twin Disciplines"] = {
1251077,
},
["ModBlood-Stained Blades"] = {
1251079,
},
["Blood-Stained Blades"] = {
1251081,
1251122,
},
["Currency"] = {
1251089,
},
["Hemorrhaging Strikes"] = {
1251091,
1251683,
},
["[DNT] Witness"] = {
1251094,
},
["Lynx Visual [DNT]"] = {
1251095,
},
["Lynx's Shroud"] = {
1251096,
},
["Attack from the Shadows"] = {
1251101,
1251102,
1251121,
},
["Bloodcrypt Toxin"] = {
1251111,
1251113,
1251120,
1251997,
},
["[DNT] Ping Brightwing"] = {
1251124,
},
["Venom and Purity"] = {
1251132,
},
["Artisan Mining"] = {
1251134,
1251135,
1251136,
1251137,
},
["[DNT] Antenorian Portal Cosmetic"] = {
1251142,
},
["Glory Granted"] = {
1251143,
},
["Artisan Harvesting"] = {
1251147,
1251148,
1251150,
1251151,
},
["Artisan Disenchanting"] = {
1251152,
1257759,
},
["[DNT] Artisan Node"] = {
1251153,
1251154,
1251155,
},
["Artisan Skinning"] = {
1251156,
1251157,
1251158,
1251159,
1257758,
},
["[DNT] Event Bonus - Random Reward"] = {
1251171,
},
["Leyline Array"] = {
1251183,
1251558,
1251579,
1251804,
1251832,
1255817,
1265841,
},
["Rain of Abundance"] = {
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
["Emerging from the Void"] = {
1251199,
},
["Wrest Phantoms"] = {
1251201,
1251204,
},
["Opening a Void Portal"] = {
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
["Unlock Abundant Chest"] = {
1251258,
},
["Wave 1 Conversation"] = {
1251261,
},
["Wave 2 Conversation"] = {
1251262,
},
["Wave 3 Conversation"] = {
1251263,
},
["[DNT] Kill Credit Prep Defense"] = {
1251280,
1276150,
},
["[DNT] Explode + Dissolve"] = {
1251301,
},
["Ready to Siphon"] = {
1251303,
},
["Event Prep Start Conversation"] = {
1251304,
},
["[DNT] Abundance Tutorial - Q02 - Abandon Spell"] = {
1251308,
1251722,
},
["[DNT] RESET - Auras"] = {
1251310,
},
["Plot Armor"] = {
1251328,
1332067,
1332068,
},
["[dnt] tracking buff for Heals on Hand"] = {
1251330,
},
["Elven Bandage"] = {
1251336,
},
["Darkwell Beam"] = {
1251337,
},
["GLORIOUS ABUNDANCE"] = {
1251339,
},
["[DNT] Kill Cred: Stage 1"] = {
1251349,
},
["Fairy Queen's Pillow"] = {
1251352,
},
["Endless Agony"] = {
1251359,
},
["Heals on Hand"] = {
1251363,
},
["Particularly Speedy"] = {
1251371,
},
["Adrenal Overflow"] = {
1251373,
},
["Lingering Stimulant"] = {
1251377,
1332066,
},
["Spatial Anomaly"] = {
1251379,
},
["Rune Matching"] = {
1251382,
},
["Chowdown Seats Empty [DNT]"] = {
1251383,
},
["Gravitational Anomaly"] = {
1251384,
1272378,
},
["Sunwell Beam"] = {
1251387,
},
["Safeguard Matrix"] = {
1251388,
1251389,
1294321,
},
["Storming Skyfall"] = {
1251391,
1264788,
},
["[DNT] Mechagon Haze"] = {
1251401,
},
["Channel Void"] = {
1251403,
},
["Calibrate Defenses"] = {
1251410,
},
["Activate Defense Positions"] = {
1251411,
},
["<DNT> Bear Mount"] = {
1251421,
},
["Weapons Racked"] = {
1251423,
1295929,
},
["Take Weapons"] = {
1251424,
1295930,
},
["<DNT> Instakill"] = {
1251430,
},
["Burning Blossom"] = {
1251432,
},
["Photoprotection"] = {
1251435,
},
["Numbing Agent"] = {
1251441,
1332065,
},
["Paralytic"] = {
1251462,
1332064,
},
["Bloody Catalyst"] = {
1251465,
1332061,
},
["Pain Is Weakness"] = {
1251466,
1332062,
},
["Sorcerous Talent"] = {
1251467,
1332059,
1332060,
},
["Vehicle Invis [DNT]"] = {
1251480,
},
["Berserker Smash"] = {
1251481,
1251502,
},
["Carrying Body - Blood Elf [DNT]"] = {
1251482,
},
["[DNT] Abundance - Collection Bar"] = {
1251494,
},
["Emergency Waygate"] = {
1251499,
1251909,
1254408,
1254409,
},
["Magic Hands [DNT]"] = {
1251501,
},
["Selune's Stormarion Core"] = {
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
["Wicked Bite"] = {
1251537,
},
["Summon Ethereal Shock Pylon"] = {
1251540,
},
["Echo of the Bravest"] = {
1251542,
},
["[DNT] Tutorial Q02 - Area Trigger"] = {
1251546,
1251548,
},
["[DNT] Dundun Spawn Jump"] = {
1251547,
},
["Portal to Tazavesh"] = {
1251551,
},
["Valeera Sanguinar"] = {
1251557,
},
["[DNT] Dundun's Abundance"] = {
1251560,
1251580,
},
["Summon Black Eye"] = {
1251564,
},
["Dundun's Abundance"] = {
1251566,
},
["Berserker Grip"] = {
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
["March of the Endless"] = {
1253793,
},
["[DNT] Abundance Tutorial - Q02 - Quest Complete"] = {
1251587,
},
["[UNUSE]Whirlwind"] = {
1251589,
},
["Infinite Meetings with Moratari"] = {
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
["Midnight Crystal"] = {
1251652,
},
["Bind Echoes"] = {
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
["Summoning Sickness"] = {
1251709,
},
["Bottled Rage"] = {
1251715,
1332058,
},
["Strike as One"] = {
1251717,
},
["Two Against Many"] = {
1251718,
},
["[DNT] Fix Fence"] = {
1251719,
},
["[dnt] Hand Crystal"] = {
1251720,
},
["Potadpounce"] = {
1251761,
},
["Reflux Charge"] = {
1251767,
1251785,
},
["Final Pursuit"] = {
1251773,
1251775,
1251797,
1256336,
1261361,
},
["Heap of Bronze"] = {
1251776,
},
["Strike As One"] = {
1251779,
},
["Presenting Crystal"] = {
1251786,
},
["Spectral Dissolution"] = {
1251787,
},
["[dnt] Astalor Absorbs Blood Crystal"] = {
1251796,
},
["Consuming Earth"] = {
1251799,
},
["[DNT] Create Purple Hawkstrider"] = {
1251816,
},
["Light Company Guidon"] = {
1262496,
},
["Heart of Ancient Hunger"] = {
1262753,
},
["Soulrot"] = {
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
["Gift of an Ancient Guardian"] = {
1251876,
1251877,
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
["Dusk Frights"] = {
1251917,
},
["Lightforged"] = {
1251920,
},
["Depthsroot"] = {
1251939,
},
["Fury Strike"] = {
1251952,
},
["Cyclone Axe"] = {
1251953,
1251982,
},
["Dissolve Away"] = {
1251980,
},
["[DNT] Grapple Point"] = {
1251985,
},
["[DNT] Valeera Bark - Charge"] = {
1251988,
},
["Examining Sunflower..."] = {
1251999,
},
["[DNT] Dummy Sound Aura"] = {
1252001,
},
["Whispering Chair"] = {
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
["Haunted?"] = {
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
["Explosive Shriek"] = {
1252067,
1277773,
1277774,
},
["Dark Beckoning"] = {
1252076,
},
["Begone!"] = {
1252081,
},
["Glowing With Abundance"] = {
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
["Untangling Circuits"] = {
1252086,
},
["Severe Thunder"] = {
1252096,
},
["Cutting Vines"] = {
1252109,
},
["Consumption Brand"] = {
1252115,
},
["[DNT] Exit Taxi"] = {
1252120,
1252123,
},
["Undermine Electrician's Practice Board"] = {
1252121,
},
["Hidey-Hole"] = {
1252124,
},
["Rebind"] = {
1252125,
},
["Phoenix Rising"] = {
1252136,
1252143,
1252144,
},
["Find Crystals Ping (DNT)"] = {
1252142,
},
["Crystal Hunt"] = {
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
["Summon Stormarion Maintenance"] = {
1252184,
},
["Mop"] = {
1252187,
},
["[DNT]Generic Full Energy (120 sec)"] = {
1252201,
},
["Boon of Azerothian Blessings"] = {
1252202,
},
["Summon Singularity Conniver"] = {
1252203,
},
["Leech Veil"] = {
1252204,
1252211,
1252213,
1252218,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Tripped (Hufton)"] = {
1252209,
},
["Overcome with Anguish"] = {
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
["Entrance [DNT]"] = {
1252379,
1293663,
},
["Subduing Blow"] = {
1252390,
},
["Spirit of K'aresh"] = {
1252394,
},
["Nullwark Blast"] = {
1252414,
1252417,
1252425,
},
["Grave Marker"] = {
1252420,
1263823,
1263831,
1263834,
1263837,
1263841,
1263865,
1306419,
1306423,
},
["Flailstorm"] = {
1252450,
1252621,
1252622,
1282677,
1282678,
1282679,
},
["Spinner (Vehicle)"] = {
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
["Free From Webs"] = {
1252478,
},
["Climbing Vine"] = {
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
["Hasty Hunt"] = {
1252486,
},
["Focused Hunt"] = {
1252487,
},
["Masterful Hunt"] = {
1252488,
},
["Versatile Hunt"] = {
1252489,
},
["Clean Oil Spill"] = {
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
["Orbital Burst"] = {
1252701,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Tripped (Hufton)"] = {
1252523,
},
["Blessing of the Capybara"] = {
1252524,
},
["Cosmetic Orb"] = {
1252528,
1264179,
},
["Ingrediants Gathered"] = {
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
["World Soul"] = {
1252540,
},
["Dissociated"] = {
1252541,
},
["Butchery!"] = {
1252542,
},
["[dnt] Silvermoon gardener loop - Shovel"] = {
1252547,
},
["Uproot Carrot"] = {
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
["Into The Dream"] = {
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
["Shredding Pounce"] = {
1252564,
1252567,
},
["Wind Bobbin"] = {
1252574,
},
["Spent Wyrm Name Override [DNT]"] = {
1252579,
},
["[dnt] Silvermoon artist loop - painting actively"] = {
1252582,
1298365,
},
["Rooting Through Barrel"] = {
1252603,
1252619,
1252620,
},
["Exit The Dream"] = {
1252615,
1252682,
1252689,
1252692,
},
["Sit (ground) + Hold Wine [DNT]"] = {
1252623,
},
["Luring the entity..."] = {
1252626,
},
["Ambush Command!"] = {
1252629,
1252643,
1252644,
},
["Waverly's Crown"] = {
1252632,
},
["[DNT] Creature Blocker"] = {
1252636,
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
["Crush Souls"] = {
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
["Enter the Fray"] = {
1252694,
1252697,
},
["Gale Surge"] = {
1252733,
1258216,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Tripped (Hufton)"] = {
1252693,
},
["Null Vanguard"] = {
1252703,
},
["Illegal Cosmic Emitter"] = {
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
["Mycelial Attunement"] = {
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
["Path of the Mongoose"] = {
1252742,
},
["Infinite Knowledge"] = {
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
["Orbital Rupture"] = {
1252757,
},
["Lightbound Passage"] = {
1252762,
1252767,
},
["Harpoon Rope - Channel"] = {
1253139,
1260097,
1293632,
1293634,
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
["Bring Her Home"] = {
1252789,
},
["12.0.5 Event - Prop Hunt - Player - Port out of play area"] = {
1252795,
},
["Lament"] = {
1252796,
},
["Prey Drop"] = {
1252809,
},
["[DNT] Pathing Aura"] = {
1252812,
},
["Claws of Halazzi"] = {
1252814,
},
["Akil'zon's Cry of Victory"] = {
1252818,
},
["Bursting Bounty Bundle"] = {
1252858,
},
["Debilitating Reciprocation"] = {
1252824,
},
["Stop Dundun"] = {
1252827,
},
["Dust Cloud (DNT)"] = {
1252830,
},
["Nalorakk's Call to War"] = {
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
["Calm Waters"] = {
1252841,
},
["[DNT] Green Spirit VFX"] = {
1252842,
},
["12.0.5 Event - Prop Hunt - Label Bunny - New Round"] = {
1252845,
},
["Domineer"] = {
1252846,
1252860,
1260216,
1273084,
1273085,
1281780,
},
["Soulrending Roar"] = {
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
["Rended Soul"] = {
1252857,
1259708,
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
["Soothing Rain"] = {
1252874,
},
["Double Dip"] = {
1252882,
},
["Devour the Unworthy"] = {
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
["Forest Roots"] = {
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
["Eager Voidwalker"] = {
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
["Label - Seek Phase"] = {
1252923,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Game Over"] = {
1252924,
},
["Abundant Overflow"] = {
1252925,
},
["Reality Break"] = {
1252933,
1254836,
},
["Scattering Birdseed"] = {
1252934,
},
["Within Map Bounds"] = {
1252935,
},
["[DNT]  Treasure Hunt Refresh"] = {
1252937,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Ongoing Love from Spawned Rescued Baby Potadpole"] = {
1252938,
},
["Portal to Silverglade Refuge"] = {
1252940,
},
["Orb Absorbed"] = {
1252944,
},
["Wildfire Imbuement"] = {
1252943,
1252947,
1252976,
},
["Off The Page"] = {
1252945,
1252959,
1279802,
1286887,
1304315,
},
["Location Checker"] = {
1252946,
},
["Hold Gem [DNT]"] = {
1252948,
},
["[DNT] Void Sphere Cosmetic"] = {
1252949,
},
["Trapping Hawkstrider Fledgling"] = {
1253011,
1253012,
},
["[dnt] Carrying Hay Stack Bale 11EA_Earthen_Storage_HayStack01"] = {
1253013,
},
["Water Expulsion"] = {
1253014,
},
["Abyss Anglers - Vehicle"] = {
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
["Thicket's Trinity"] = {
1253028,
},
["[dnt] Grooming Livestock"] = {
1253034,
},
["Harnessed Rage"] = {
1253035,
},
["Nu'lan"] = {
1253038,
1253039,
},
["Scales"] = {
1253046,
},
["Create Bonfire"] = {
1253049,
1253051,
1253075,
1253078,
1253083,
1266984,
},
["Speed of the Light"] = {
1253055,
},
["Summon Add 01"] = {
1253058,
1253061,
1253063,
},
["Mastery of the Light"] = {
1253059,
},
["Accuracy of the Light"] = {
1253062,
1285656,
},
["Rupturing Blow"] = {
1253074,
1253161,
1253166,
1256931,
},
["Shadow Phalanx"] = {
1253076,
1264237,
1264322,
1264326,
1264754,
1265586,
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
["Domineering Presence"] = {
1253098,
},
["Add Ingredient 3 (DNT)"] = {
1253088,
},
["Add Ingrediant 4 (DNT)"] = {
1253091,
},
["Current Control"] = {
1253093,
},
["Quickstream"] = {
1253099,
},
["Dawnlight Barrier"] = {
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
["Withered Saptor's Paw"] = {
1255226,
},
["Lost Idol of the Hash'ey"] = {
1282913,
},
["Sealed Chaos Urn"] = {
1259442,
1259443,
},
["Gift of Light"] = {
1259228,
1259741,
},
["Farstrider Bowmaster name override [DNT]"] = {
1253134,
},
["Trigger Remove Ingredient 1 Aura (DNT)"] = {
1253135,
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
["Puffer Bubble"] = {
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
["Reaching Inside"] = {
1253198,
},
["[DNT] Sporbit Despawn - Cosmetic"] = {
1253215,
},
["Sun Blossom's Spark"] = {
1253226,
},
["Null-Magic Missiles"] = {
1253227,
1253228,
1253229,
},
["[DNT] Door VFX"] = {
1253235,
},
["Corruption of the Engorged"] = {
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
["Sun Blossom's Rush"] = {
1253252,
},
["Chose Slam Ability"] = {
1253258,
},
["Rootburst"] = {
1253267,
},
["Areyn's Elrendar Red"] = {
1253282,
1257808,
},
["Zalene's Twilight Claret"] = {
1253287,
1257830,
1257894,
},
["Quit / Give up"] = {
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
["Learn Sprint"] = {
1253297,
},
["Sheri's Laughing Rose"] = {
1253299,
1257828,
},
["Curse of Vertigo"] = {
1253303,
},
["Kill Credit - Dead Scar (NJS)"] = {
1253309,
},
["Cheer Enforcer"] = {
1253323,
},
["Vicious Regrowth"] = {
1253320,
},
["Hardened Heart"] = {
1253322,
},
["Wagon Reigns to Hawkstrider [DNT]"] = {
1253324,
},
["Trigger Ingredient 2 Visual (DNT)"] = {
1253328,
},
["Hunter's Bravery"] = {
1253329,
1254098,
},
["Limien's Arcane Infusion"] = {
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
["Kryenna's Khadgar's Imitation"] = {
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
["Landraelanis' Muskmelon Draught"] = {
1253344,
1253345,
1257811,
},
["Heron's Vision of Cloudwalking"] = {
1253347,
1257801,
},
["Nara's Essence of Butterfly"] = {
1253350,
1257824,
},
["Duskwither's Dancing Merlot"] = {
1253352,
1257823,
},
["Arcane Cupcake [DNT]"] = {
1253353,
},
["Vehn's Shimmerveil Blanc"] = {
1253354,
1257829,
},
["Portal to Sanctum of Light"] = {
1253355,
},
["Quarelestra's Sanguine Affair"] = {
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
["Learn Shield"] = {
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
["Herd Immunity"] = {
1253431,
1253432,
1253434,
},
["Wila'ma, Loa of Travelers"] = {
1253437,
},
["Shadra, Loa of Subterfuge"] = {
1253438,
},
["Dundun, Loa of Abundance"] = {
1253439,
},
["Puul, Loa of Peril"] = {
1253440,
},
["Oe, Loa of Growth"] = {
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
["Withering Circle"] = {
1318985,
1320903,
},
["Logistics Scroll"] = {
1253492,
},
["Apex Corruption"] = {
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
["Sanctified Quarterstaff"] = {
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
["Mana Core Depleted"] = {
1253571,
},
["House Purchase Cover Spell [DNT]"] = {
1253572,
},
["The Blinding Vale"] = {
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
["Imposter!"] = {
1253611,
},
["Teamwork"] = {
1253612,
1253633,
1253635,
1256636,
1256638,
1256641,
},
["Teammate Brakko"] = {
1253615,
},
["House Purchase Moment"] = {
1253617,
1260705,
},
["[DNT] Alpha'd Out"] = {
1253622,
1254932,
},
["Shattered Shadows"] = {
1253624,
},
["[DNT] HS Missile Spawn Spell - Beam Visual"] = {
1253627,
},
["[DNT] Distant Boss Cosmetic (HCR)"] = {
1253631,
},
["Teammate Tuktuk"] = {
1253632,
},
["Teammate Ziny"] = {
1253634,
},
["Shadehunt"] = {
1253647,
},
["[DNT] Flag House Purchased"] = {
1253658,
},
["Grimgrow Deweeder"] = {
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
["Greywake's Journal"] = {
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
["Neural Link"] = {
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
["Greater Smite"] = {
1253724,
1253725,
},
["[DNT] Shrink Portal"] = {
1253727,
},
["[DNT] Lysikas Stealth"] = {
1253728,
},
["Nightbreaker's Mercy"] = {
1253729,
},
["[DNT] Housing - Tutorials - Send Goodbye Ping"] = {
1253731,
},
["Lunar Storm"] = {
1253732,
},
["[DNT] Ping My Steward Guardian"] = {
1253735,
},
["Shred Flesh"] = {
1253739,
},
["[DNT] Force React - All Friendly"] = {
1253742,
},
["Has Learned Artifact Ability"] = {
1253747,
},
["Stargazer"] = {
1253751,
},
["Join Battle"] = {
1253752,
},
["[DNT] Roll"] = {
1253758,
},
["Grab Ley Line Focuser"] = {
1253762,
},
["Cosmic Break"] = {
1253764,
},
["Allow Vehicle Combat"] = {
1253766,
},
["Repair Leyline Conduit"] = {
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
["Sundering Roar"] = {
1253799,
1253982,
},
["Luminbulb"] = {
1253801,
1253865,
},
["[DNT] Arcane Charge Pickup - Summoned"] = {
1253802,
},
["[DNT] Summon Arcane Charge - Missile"] = {
1253806,
},
["Open Fire"] = {
1253807,
},
["[DNT] Summon Arcane Charge"] = {
1253808,
},
["[DNT] Summon Arcane Charge - Multi"] = {
1253810,
},
["Leyline Technician's Spectacles"] = {
1253816,
1269720,
1277790,
},
["Dark Star Cosmetics"] = {
1253818,
},
["Realign Leylines"] = {
1253819,
},
["Exit Visual [DNT]"] = {
1253821,
},
["Moon's Blessing"] = {
1253825,
},
["Can't Miss, Won't Miss"] = {
1253830,
},
["Sanctified Armaments"] = {
1253831,
},
["[DNT] Block Stun"] = {
1253837,
1253849,
},
["Arcane Talons"] = {
1253846,
},
["Brilliant Dispersion"] = {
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
["Conditioning"] = {
1253887,
},
["Scout's Vigil"] = {
1253892,
},
["Energy Consumer"] = {
1253893,
},
["Soul Expulsion"] = {
1253909,
1279514,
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
["But I Refuse!"] = {
1253930,
},
["Incomplete"] = {
1253935,
},
["Mongoose Rounds"] = {
1253945,
},
["Channel: Arcane Hands [DNT]"] = {
1253948,
},
["12.0.5 Event - Prop Hunt - Prop - Pick up Furniture (Drop)"] = {
1253949,
},
["Yak Sized Maw"] = {
1253957,
},
["Arcane Hands [DNT]"] = {
1253963,
},
["Lightscarred"] = {
1253965,
},
["Void Flight"] = {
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
["Trash"] = {
1253980,
},
["[DNT] Bomb"] = {
1253983,
1253993,
1253997,
},
["Wikket Kick"] = {
1253988,
},
["Cries of the Fallen"] = {
1253996,
1254200,
1259729,
1259733,
},
["Eternal Suffering"] = {
1254016,
1254025,
1254043,
},
["Banana Blast!"] = {
1254050,
},
["Void Wings"] = {
1254020,
},
["Blood Spit"] = {
1254023,
},
["No Time to Paws"] = {
1254034,
},
["Predator's Pursuit"] = {
1254035,
},
["Banana Trap"] = {
1254052,
},
["[DNT] Override Name: Kalgorg"] = {
1254055,
},
["Mud Sling"] = {
1254058,
1254060,
1254062,
1254067,
},
["Heir of the Midnight Sky"] = {
1254061,
},
["Mud Puddle"] = {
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
["Aether Tricks"] = {
1254074,
1254078,
},
["Summon Void Lord"] = {
1254080,
},
["Void Laceration"] = {
1254093,
},
["Forfeit Essence"] = {
1254096,
1257268,
1284797,
},
["Lightforged Phase Beacon"] = {
1254117,
1254118,
},
["Singularity Collapse"] = {
1254410,
},
["Fractured Proliferation"] = {
1254169,
},
["[DNT] Fish"] = {
1254171,
},
["12.0 Delves - TwilightsBlade02 - V02 - Intro Enemy: Reset (Hufton)"] = {
1254190,
},
["Shadow Struggle"] = {
1254204,
},
["[DNT] Scale +50%"] = {
1254209,
},
["Earthweaver"] = {
1254210,
},
["[DNT] Void Rift Decal"] = {
1254226,
},
["Burstbind"] = {
1254240,
1254241,
},
["Jump Target"] = {
1254242,
},
["Void Recoil"] = {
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
["Star Crash"] = {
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
["Learn Evade"] = {
1254335,
},
["Aether Treachery"] = {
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
["Umbral Propulsion"] = {
1254370,
},
["Fearful Roar"] = {
1254373,
},
["[DNT]Inactive Book"] = {
1254393,
},
["Potatoad Egg"] = {
1254394,
},
["Potatoad Toss"] = {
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
["Restless Masses"] = {
1254441,
},
["12.0.5 Event - Prop Hunt - Furniture - Walking"] = {
1254454,
},
["Voidscar Raze"] = {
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
["Burn It All"] = {
1254512,
},
["Guardian of the Timeways"] = {
1254513,
},
["Coalesced Jelly"] = {
1254514,
},
["Prop Hunt - Get Furniture - Tombstone"] = {
1254515,
},
["Mark Survivor"] = {
1254519,
},
["Gelatinous Protection"] = {
1254520,
},
["[DNT] Destroy Explosion"] = {
1254522,
},
["Arcane Overcharge!"] = {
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
["Dire Screech"] = {
1254566,
1254569,
},
["[DNT] Spawn Drust Native Female"] = {
1254568,
},
["[DNT]RP Fighting"] = {
1254587,
},
["Crystal Spawn"] = {
1254592,
},
["[DNT] Mysterious Iridescence - Contagion Checker"] = {
1254593,
},
["[DNT] Outro"] = {
1261408,
},
["Trovehunter's Bounty"] = {
1254631,
1293799,
},
["Disenchant [DNT]"] = {
1254634,
},
["Solar Core Igniter"] = {
1257988,
},
["Awakened Disobedience"] = {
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
["Galesong"] = {
1254685,
},
["Bloodcrazed"] = {
1254689,
1254690,
1254691,
},
["[DNT] Brain Channel - Applaud Anim - 3 sec"] = {
1254692,
},
["[DNT] Summon Invasive Roots"] = {
1254693,
},
["Fix Mechanotank"] = {
1254695,
},
["[DNT] Launch Quest - HWT"] = {
1254696,
},
["[DNT] Oil Spill Cooldown"] = {
1254698,
},
["Evasive Elixir"] = {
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
["Break Illusion"] = {
1254707,
},
["Midnight Zeal"] = {
1254711,
1254712,
},
["Nightborne Seamless Transfer Screen Effect (DNT)"] = {
1254713,
},
["Rejuvenating Rain"] = {
1254714,
},
["Twilight's Bulwark"] = {
1254718,
},
["[DNT] Dirt Cosmetic"] = {
1254717,
1254753,
},
["[DNT] Quest Complete, Push Quest"] = {
1254723,
},
["Twilight's Devotion"] = {
1254724,
},
["Eye of Revelation"] = {
1254731,
1254733,
1254751,
1254755,
},
["Drink From Jug"] = {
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
["Paranoid Strike"] = {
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
["Scrubbing Floor (w/ sponge + bubbles) (Haranir)"] = {
1254778,
},
["[DNT] Arcane Blistercreep Cosmetic"] = {
1254781,
},
["Claw Rush"] = {
1254816,
},
["TEST - Material Orb"] = {
1254821,
},
["Decommissioning"] = {
1254825,
},
["12.0.5 Event - Prop Hunt - Prop - Hiding (invis to non hiders)"] = {
1254831,
},
["[TEST] Mysterious Opalescent Aura"] = {
1254835,
},
["Unending Song"] = {
1254841,
1254843,
1255203,
1255204,
},
["[DNT] Storm LT Cosmetic Spawning"] = {
1254842,
1254845,
},
["Zone Choice Made"] = {
1254861,
},
["Zone Choice Reset"] = {
1254863,
},
["Astral Gateway"] = {
1254872,
1254873,
},
["[DNT]Deathless Chest Interaction Aura"] = {
1254875,
},
["[DNT]Cancel Deathless Chest Aura"] = {
1254876,
},
["Research Surplus"] = {
1254877,
1254878,
1254879,
1254880,
},
["[DNT] Riding Yak Pack Aura"] = {
1254881,
},
["Warm Summer Winds"] = {
1254882,
1254961,
1256928,
1256929,
1256930,
1256932,
},
["Hen Holder"] = {
1254883,
},
["[DNT] Riding Yak - Summon"] = {
1254885,
},
["Twilight Slash"] = {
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
["Twilight's Might"] = {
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
["Gooey"] = {
1266464,
},
["Null Zone"] = {
1256000,
1256013,
1256014,
1286512,
1287010,
},
["Hen Count"] = {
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
["Is Caster"] = {
1254931,
},
["Incapacitate"] = {
1254937,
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
["Casting Ritual Magic"] = {
1254947,
1255180,
},
["Cast Ritual"] = {
1254949,
},
["[DNT] Salute"] = {
1254950,
},
["12.0 Delves - TwilightsBlade02 - V03 - Bound Loa: Xray Vision (Hufton)"] = {
1254952,
},
["Incinerate Roots"] = {
1254955,
},
["[DNT] Berry Cluster"] = {
1254958,
},
["Catching Up"] = {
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
["Exit Recap"] = {
1255153,
},
["Exit Catch Up"] = {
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
["Time Twist"] = {
1255166,
},
["Hanging Bat"] = {
1255182,
},
["[dnt] Fettered Domanaar Dies"] = {
1255185,
},
["JumpCharge"] = {
1255192,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
