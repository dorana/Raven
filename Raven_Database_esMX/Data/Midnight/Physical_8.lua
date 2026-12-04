local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Nova de nucleochispa"] = {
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
["Herboristería de artesano"] = {
1257756,
},
["Desuello artesano"] = {
1257758,
},
["Desencantamiento artesano"] = {
1257759,
},
["Sastrería de artesano"] = {
1257760,
},
["Alquimia de artesano"] = {
1257761,
},
["Herrería de artesano"] = {
1257762,
},
["Ingeniería de artesano"] = {
1257763,
},
["[DNT] First Time Home Entry"] = {
1257764,
},
["Juego de ingredientes - Tapa"] = {
1257765,
},
["[DNT] First Time Home Entry Credit"] = {
1257766,
},
["Peletería artesana"] = {
1257767,
},
["Inscripción de artesano"] = {
1257768,
},
["Joyería artesana"] = {
1257769,
},
["[DNT]Bubble trigger"] = {
1257773,
},
["Dragonflight Catch Up Teleport (DNT)"] = {
1257778,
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
["Trampa: esfera del Vacío"] = {
1257798,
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
["Antorcha de la memoria"] = {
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
["Observando segunda cura"] = {
1257867,
},
["Observando tercera cura"] = {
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
["Aplastamiento ancestral"] = {
1257895,
},
["Engendrar pena"] = {
1257902,
},
["Drink Cover (DNT)"] = {
1257907,
},
["Estallido de carne"] = {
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
["Patógeno de transmisión sanguínea"] = {
1257927,
},
["[DNT] Gold Enemy Stun"] = {
1257934,
},
["[DNT] 12.0 Z2 - Local 08 - Q05 - Bindings Released KC"] = {
1257935,
},
["¡Festín!"] = {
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
["Eliminar infección de Natosangre"] = {
1257941,
},
["Toque del archimago"] = {
1257942,
1257947,
1257950,
},
["Tragar carbón"] = {
1257945,
1257946,
1282650,
1282651,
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
["Agitapavor"] = {
1257986,
},
["Invocar águila vilrama"] = {
1258005,
},
["Tirar de rienda"] = {
1258006,
1258007,
1258008,
},
["¡Tirar!"] = {
1258010,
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
["Asalto en enjambre"] = {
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
["En la Falla"] = {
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
["Ungiendo"] = {
1258071,
1283268,
1283272,
},
["Arator Teleport (DNT)"] = {
1258073,
},
["[DNT] Wyvern Anim Replacements"] = {
1258075,
},
["Establecer valor necesitado"] = {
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
["Cada cual por su cuenta"] = {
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
["Reseña de tres estrellas"] = {
1258145,
},
["Reseña de una estrella"] = {
1258146,
},
["Portal aterrador"] = {
1258147,
1258157,
1258167,
},
["Chakram de viento"] = {
1258152,
},
["Trazar círculo ritual"] = {
1258151,
1258156,
},
["[DNT] Boss 1 RP Stalker Cosmetics"] = {
1258155,
},
["[DNT] Boss 1 RP Caster Cosmetics"] = {
1258165,
},
["Salto con Golpe"] = {
1258168,
},
["Embate de salto"] = {
1258173,
},
["Engendrar arrepentimiento"] = {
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
["Engendrar pérdida"] = {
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
["Fuego del sol"] = {
1258218,
1258219,
},
["[DNT]Boss RP Aura"] = {
1258221,
},
["Vara aojadora vilrama"] = {
1258230,
1258246,
},
["No de nuevo"] = {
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
["Letanía de cólera cegada por la luz"] = {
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
["¡Haz un tonel volado!"] = {
1258282,
},
["Recolectando hierbas"] = {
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
["[DNT] Send Event - Q0203 Accepted"] = {
1258335,
},
["Baratijólogo"] = {
1258337,
},
["[DNT] Send Event - Q0203 Complete"] = {
1258341,
},
["Escape de Durnholde"] = {
1258342,
1260571,
},
["Poza de engendración"] = {
1258343,
1258384,
1258393,
1258396,
},
["[DNT] Self Ping"] = {
1258348,
},
["Eliminar utilería"] = {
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
["Hoja de afilar"] = {
1258357,
1258405,
},
["Invocar señuelo de ruiseñor"] = {
1258358,
},
["Comenzar Loa"] = {
1258361,
1258363,
1258364,
1258368,
1261186,
1261188,
1261192,
},
["Trampa: ruiseñor"] = {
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
["Regresa a la fortaleza"] = {
1258383,
},
["Infección abrumadora"] = {
1258385,
},
["Rana frenética"] = {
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
["Deflagración radiante - Marcar"] = {
1258422,
},
["Ataque hendidor"] = {
1258435,
},
["Impacto segador"] = {
1258438,
},
["Tajo escarchado"] = {
1258439,
1282170,
},
["Tajo arremetedor"] = {
1258449,
1258450,
1258451,
},
["Vínculo inmortal"] = {
1258454,
1258455,
1258456,
1258457,
1277258,
},
["Ataques putrefactos"] = {
1258459,
1262930,
},
["Carrera desprolija"] = {
1258473,
},
["Teletransporte a Punto del Fundador"] = {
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
["Próximo silbido"] = {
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
["[DNT] Bloody Explosion"] = {
1258524,
1318456,
},
["Cancelar primeros auxilios"] = {
1258532,
},
["Enter Voidspire Raid Story Mode"] = {
1258536,
},
["Invocar vermis"] = {
1258537,
1258538,
},
["[DNT] Channel: Infuse Area With Shadow"] = {
1258542,
},
["Joyería preciosa"] = {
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
["Tormenta amenazante"] = {
1258587,
1258589,
1258591,
1258592,
1258767,
1258892,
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
["¡Extragruñón!"] = {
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
["Sanguijuelas explosivas"] = {
1258750,
},
["[DNT] Channel: Draw Shadow Missiles from Target"] = {
1258765,
},
["Lanzador de calabazas"] = {
1258778,
1258782,
},
["[DNT] Maintain Anais Summon"] = {
1258790,
},
["[DNT] Summon Anais"] = {
1258792,
},
["Muro de olor"] = {
1258794,
},
["Embate de tres cabezas"] = {
1258797,
1258799,
1264248,
1264249,
1300706,
1300707,
},
["Aprender habilidades de combate"] = {
1258800,
1258801,
},
["Marca de fuego ritual"] = {
1258813,
1262421,
},
["[DNT] Reevaluate Treasure Hunt Criteria"] = {
1258807,
},
["Impacto descomunal"] = {
1258808,
1258809,
},
["Pingüinos emperador gemelos"] = {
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
["Filos despiadados"] = {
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
["[DNT] Hold Head"] = {
1258879,
},
["Cepo necrótico"] = {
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
["Reparada"] = {
1258900,
},
["Furia de la muerte"] = {
1258903,
},
["Robando poder de la muerte"] = {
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
["Agresión enfocada"] = {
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
["Estrujamiento aplastante"] = {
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
["Trampa: muerte de ruiseñor"] = {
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
["¡Zas de Zed!"] = {
1259087,
1259088,
},
["Rito de agonía"] = {
1259102,
},
["Vendas de locura cósmica"] = {
1263475,
},
["[DNT] Replace Auto Attack"] = {
1259108,
},
["[DNT]Player Update Interaction"] = {
1259114,
},
["Protección del Vacío"] = {
1259118,
1296408,
},
["[DNT] Alnsight Cosmetic Alpha"] = {
1259121,
},
["Azote astillahuesos"] = {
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
["Apuesta de agente de desafíos"] = {
1259156,
},
["Envolviendo un regalo de alegría"] = {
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
["Haranir - Allied Race - No Mount"] = {
1259181,
},
["Destroy Envelope (DNT)"] = {
1259191,
},
["Cama de nido dracónico"] = {
1259195,
},
["Efecto de portal: Ciudad de Lunargenta"] = {
1259201,
},
["[DNT] Fatal Strike - Knockback"] = {
1259203,
},
["Phase Transition P4 Fail State"] = {
1259204,
},
["Resurgimiento de zedeznos"] = {
1259206,
},
["Exploración fásica"] = {
1259207,
},
["Highlight Whirling Surge (DNT)"] = {
1259208,
},
["Reanimación vil"] = {
1259209,
},
["Invocar orbes sagrados"] = {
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
["Acceder a la fase B"] = {
1259248,
},
["En fase B"] = {
1259249,
},
["[dnt] Boss Pull Ping AoE Ping (DAS)"] = {
1259250,
},
["En fase C"] = {
1259258,
},
["Acceder a la fase C"] = {
1259259,
},
["Heridas infectadas con Vacío"] = {
1259260,
1259402,
},
["En fase D"] = {
1259261,
},
["Acceder a la fase D"] = {
1259262,
},
["Espacio desprotegido"] = {
1259278,
},
["Portal to the Isle of Thunder [DNT]"] = {
1259281,
},
["[DNT] Grant Item"] = {
1259282,
1299787,
},
["Terror del alma del mundo"] = {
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
["Orbes de Midnight"] = {
1259298,
},
["Tentación del caminafallas"] = {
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
["Agregando gajo"] = {
1259415,
},
["Sofocación envolvente"] = {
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
["Apariencia escarchada"] = {
1259424,
},
["Pila de bienes robados"] = {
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
["Barril con anillos de Valdrakken"] = {
1259441,
},
["Cortando en gajos"] = {
1259446,
},
["No beber té"] = {
1259447,
},
["[DNT] Sense Callum"] = {
1259450,
},
["Cajón de almacenamiento de Valdrakken"] = {
1259451,
},
["Salud baja de víctima"] = {
1259453,
},
["Pista de hielo"] = {
1259456,
},
["Buscar la oportunidad"] = {
1259457,
},
["Muebles"] = {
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
["Subidón agudizado"] = {
1259465,
},
["Trampa desarmada"] = {
1259467,
},
["[DNT] Mail Countdown"] = {
1259470,
},
["Súplica de fragmentos de cielo"] = {
1259475,
1259476,
},
["Acción rápida"] = {
1259480,
},
["Dados de hueso de dragón"] = {
1259481,
},
["Ritos finales"] = {
1259482,
1259483,
1264234,
},
["Precisión extrema"] = {
1259485,
1259486,
},
["Parche helado"] = {
1259488,
},
["[PH] Summon Attacker Red (Ice)"] = {
1259490,
},
["Acero oscilante"] = {
1259492,
1259493,
},
["Duelista experto"] = {
1259498,
},
["Crescendo de violencia"] = {
1259499,
},
["Reproducir EeTR: Cap 1 M02 Lady Liadrin y Lothemar (RRN) OBSOLETO; NO USAR"] = {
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
["Prop Hunt - Get Furniture - [BE Glass Lamp]"] = {
1259568,
},
["Prop Hunt - Get Furniture - [BE Cooking Pot]"] = {
1259569,
},
["Prop Hunt - Get Furniture - [Empty Tookbox]"] = {
1259570,
},
["Persecución letal"] = {
1259612,
1259613,
1259614,
},
["Expansión cósmica"] = {
1259616,
1260022,
1260023,
1260075,
},
["Protección atiborrada"] = {
1259620,
},
["Vara de polimorfia de entrenamiento"] = {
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
["Cautivo fugado"] = {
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
["Asado increíblemente real"] = {
1259654,
},
["Filete thalassiano"] = {
1259655,
},
["Jacuzzi de Manantiales Peñascosos"] = {
1259673,
},
["Banco atornillado oxidado"] = {
1259675,
},
["Cofre de almacenamiento de rueda trituradora"] = {
1259681,
},
["Réplica de célula de estasis de la Máquina del Despertar"] = {
1259690,
},
["Ingreso a la realidad"] = {
1259711,
},
["Aplique colgante de Dornogal"] = {
1259715,
},
["Play RTC: Ch 1 Q08 Zul'jarra Brings Down the Wind (DNT)"] = {
1259717,
},
["Balista de bendición solar"] = {
1259720,
},
["Guirnalda de luces goblin elegantes"] = {
1259724,
},
["Pasando el tiempo con Ani"] = {
1259760,
1259763,
},
["Llega a la cascada con Ani"] = {
1259770,
},
["Réplica de taladro de los Páramos Rugientes"] = {
1259778,
},
["Canastas del mercado de las Tierras Forjadoras"] = {
1259784,
},
["Montar caballo balancín"] = {
1259787,
},
["Colapso de escudo"] = {
1259788,
},
["Árbol quemado"] = {
1259793,
},
["Biblioteca de Dornogal"] = {
1259796,
},
["[DNT] Rally the Shadowguard"] = {
1259798,
1259800,
},
["Cofre de almacenamiento de hidromielería"] = {
1259805,
},
["Periodic Attack (DNT)"] = {
1259806,
},
["Act 1 Testing Prep"] = {
1259808,
},
["[DNT] Tree - Alive"] = {
1259809,
},
["Frenesí tocado por Aln"] = {
1259814,
1259819,
},
["Mesa de Bosques de Freya"] = {
1259818,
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
["Simulacro de plata"] = {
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
["Tambores rituales"] = {
1259882,
1262900,
},
["Jugo de ciruela espinosa"] = {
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
["Arcanocristal estable"] = {
1259935,
},
["Inicio del modo desafío"] = {
1259952,
},
["Acrobacias arcanas"] = {
1259978,
},
["[DNT] Air Control"] = {
1259982,
},
["Trigger Wrathion (DNT)"] = {
1259996,
},
["Cerca algari"] = {
1260005,
},
["Conversación de cocina con Ani"] = {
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
["Persecución más rápida"] = {
1260021,
},
["[DNT][No Visual]Cancel Aura"] = {
1260025,
},
["[DNT] Personal Phase Aura - Mor'duun Fight"] = {
1260032,
},
["Poste de cerca algari"] = {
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
["Flor escudada por la luz"] = {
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
["Candelabro de Gundargaz"] = {
1260172,
},
["Potenciamiento inestable"] = {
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
["Recuperar abalorio"] = {
1260239,
},
["Recuperación de fuerza"] = {
1260245,
1260302,
},
["Distinción de belicista"] = {
1260249,
},
["Medidor de aire - Reducir"] = {
1260252,
1293688,
},
["Medidor de aire - Aumentar"] = {
1260253,
},
["Registro sangriento de los Descoronados"] = {
1260257,
1260258,
},
["Cenizas de inspiración"] = {
1260272,
},
["Vivir la historia como un trol"] = {
1260305,
1261150,
1281859,
1281860,
},
["Honda"] = {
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
["Demasiado pesado para un puntapié"] = {
1260315,
},
["¡Estirar elástico!"] = {
1260317,
1260318,
1260486,
1260570,
},
["Teletransporte a Tierras Altas de Arathi"] = {
1260320,
},
["Sillón puf de Minahonda"] = {
1260326,
},
["Alfombra con patrón de zhevra"] = {
1260328,
},
["[DNT] Boss Corpse Phase Shift"] = {
1260329,
},
["Bandeja con fruta floral de Valdrakken"] = {
1260331,
},
["[DNT] Netherstorm Horde Wagon"] = {
1260332,
},
["Bandeja con costillas de brúfalo"] = {
1260333,
},
["Plato de fideos con menta y caramelo"] = {
1260334,
},
["[DNT] Air Control - Forward Nudge"] = {
1260336,
},
["Bandeja de langostas al estilo de Boralus"] = {
1260337,
},
["Recalibrador atómico desactivado"] = {
1260349,
},
["Megabobina de Tesla gnómica"] = {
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
["Miniatura de sol artificial de Mecalópolis"] = {
1260425,
},
["¡Salir a la superficie!"] = {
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
["Alfombra de Dazar'alor roja"] = {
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
["Tapiz zanchuli"] = {
1260475,
},
["Aceptar el regalo"] = {
1260476,
},
["Retornamático de Umbric"] = {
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
["Tambor ritual zandalari"] = {
1260485,
},
["Squishable Stompable Aura [DNT]"] = {
1260489,
},
["Lámpara de fuego craneal zandalari"] = {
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
["Máscara pequeña de Bwonsamdi, loa de las tumbas"] = {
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
["Viento succionante"] = {
1260569,
1260572,
1260594,
},
["Mesa zandalari dorada"] = {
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
["Rasguño de gato"] = {
1260589,
},
["Pluma radiante"] = {
1260615,
},
["Cajón de embalaje Valiente"] = {
1260593,
},
["Estantería de Boralus"] = {
1260596,
},
["¡Entrega nívea!"] = {
1260598,
},
["[DNT] Leona Returns"] = {
1260613,
},
["Andanada piroarcana"] = {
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
["Prontitud vilrama"] = {
1260631,
},
["Impulso totémico"] = {
1260644,
},
["Aura de repulsión de patada de gnomo"] = {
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
["Armando la bola de nieve perfecta"] = {
1260672,
},
["Pirocosmos"] = {
1260673,
},
["Xal'atath"] = {
1260687,
},
["Picadora de Presabrenna"] = {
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
["Atravesando planos"] = {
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
["Mesa de Suramar cuadrada con mantel"] = {
1260711,
},
["[DNT] DEV - 12.0 Z2 Campaign NOT Complete"] = {
1260717,
},
["Mesa de joyero natonocturna"] = {
1260719,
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
["Ventana opaca de Suramar"] = {
1260757,
},
["Haranir Child - Cancel Aura"] = {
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
["Corte dentado de acechador"] = {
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
["Ojos de centinela"] = {
1260810,
},
["[DNT] Void Swirls and Precast Hand"] = {
1260812,
},
["[DNT] Remove Item - A Tattered Ball"] = {
1260822,
},
["Trampa: esfera del Vacío [original]"] = {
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
["Acribillador invernal eXtremo"] = {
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
["Catalizador primordial"] = {
1260874,
1260880,
},
["[DNT] Teleport to Echo Isles"] = {
1260921,
},
["Nivel ??"] = {
1260977,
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
["Potenciación de kaiju"] = {
1261009,
},
["Potenciación de Salhadaar"] = {
1261010,
},
["Abanico de espinas"] = {
1261011,
1261015,
},
["Sin transición de fase"] = {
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
["Haranir Hunter - Cancel Aura"] = {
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
["Entrada en calor"] = {
1261048,
},
["Impulso poderoso"] = {
1261050,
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
["Mini loa"] = {
1261072,
1276972,
},
["Códice alquímico de los Descoronados"] = {
1261073,
1261074,
},
["Manual de artimañas de los Descoronados"] = {
1261076,
1261077,
},
["Etheric Victory [DNT]"] = {
1261078,
},
["Astillas infundidas"] = {
1261080,
},
["Enfoque pulido"] = {
1261082,
},
["Anciano haranir"] = {
1261095,
},
["Familiar armonizado"] = {
1261106,
},
["Luz interior"] = {
1261111,
1261113,
1261159,
},
["Haranir Elder - Cancel Aura"] = {
1261121,
},
["[DNT] Remove Item - A Rolled-Up Pillow"] = {
1261152,
},
["[DNT] Gift of the Cycle - Treasure Tracking"] = {
1261157,
},
["Gran teletransportación"] = {
1261162,
},
["[DNT] Challenge 02 Visual"] = {
1261170,
},
["Patas pegajosas"] = {
1261184,
},
["[DNT] Cancel Scenes"] = {
1261187,
},
["Bocarda"] = {
1261193,
1261215,
},
["Orbes de Midnight - En carrera"] = {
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
["Proyectiles de fuego salvaje"] = {
1261229,
},
["Retorta de alquimista pandaren"] = {
1261233,
},
["Chimenea pandaren"] = {
1261234,
},
["Brasero de señal pandaren"] = {
1261235,
},
["Olla de El Alcor"] = {
1261236,
},
["Faroles de papel colgantes"] = {
1261237,
},
["Mesa de madera pandaren"] = {
1261238,
},
["Mesa pandaren cuadrada"] = {
1261239,
},
["Banco de viajero de la suerte"] = {
1261240,
},
["Biblioteca de eremita"] = {
1261241,
},
["Fuente de dragón del Templo de Jade"] = {
1261242,
},
["Pared de piedra pandaren"] = {
1261243,
},
["Poste de piedra pandaren"] = {
1261244,
},
["Tienda de Cumbre Serenidad"] = {
1261245,
},
["Cama de pandaren sabio"] = {
1261248,
},
["Alfombra de meandro pandaren"] = {
1261250,
},
["Caldero gilneano"] = {
1261255,
},
["Horqueta gilneana"] = {
1261256,
},
["Solucionador de problemas gilneano"] = {
1261258,
},
["Mesa de madera gilneana"] = {
1261259,
},
["Liturgia oscura"] = {
1261260,
},
["Bombear fuelles"] = {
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
["Estante de pared gilneano"] = {
1261288,
},
["[DNT]Add 1 murloc to bubble"] = {
1261290,
},
["[DNT] Shadow Chisel Impact"] = {
1261297,
},
["Candelero de humo"] = {
1261305,
},
["Esporas paralizantes"] = {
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
["Otorgar Mandato de muerte sagrada"] = {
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
["Holocamino draenei"] = {
1261340,
},
["Estandarte de bronce del exiliado"] = {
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
["Náuseas de teletransporte"] = {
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
["Salva de floraluz"] = {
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
["Buen guiso"] = {
1261445,
},
["[DNT]  Teleport - Purple Visual"] = {
1261447,
},
["Recogiendo uvas"] = {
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
["Poción negra con tapón"] = {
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
["Fogata de valle de Tirisfal"] = {
1261501,
},
["Cama de vapor gnómica"] = {
1261504,
},
["Sierra de mesa de los Hierro Negro"] = {
1261509,
},
["Phased (DNT)"] = {
1261512,
},
["[DNT] Clean Up Corpses"] = {
1261519,
},
["Justicia amani"] = {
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
["Luz de Moira"] = {
1261563,
},
["Eclipses ascendientes"] = {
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
["Biblioteca de Kharanos"] = {
1261587,
},
["Aliento de fin veloz"] = {
1261589,
},
["Mesa de madera de Forjaz"] = {
1261644,
},
["[DNT] Bubble Cosmetic"] = {
1261649,
},
["Sombra cercenada"] = {
1261655,
},
["Candelabro de Forjaz"] = {
1261659,
},
["Cola para sitio de ritual: Reposo del Portavoz"] = {
1261662,
},
["Invocar serpiente alada"] = {
1261666,
},
["Farola de Roca Negra"] = {
1261667,
},
["Salir de sitio de ritual"] = {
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
["Desenrollando"] = {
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
["Reconocimiento de la Corte de Lunargenta"] = {
1261718,
},
["Agregar al yunque"] = {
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
["Teletransporte nigromántico"] = {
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
["Punta del filo de porcelana"] = {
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
["Comenzar Zul'Aman"] = {
1261798,
},
["[DNT] Event Boundary - Cancel All"] = {
1261801,
1284942,
},
["Ventaja en la altura"] = {
1261802,
},
["Near Delve [DNT]"] = {
1261805,
},
["[DNT] Void Orb - Ground Effect - Spawning  (JTL)"] = {
1261814,
},
["Pistola fantasma"] = {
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
["Comenzar Harandar"] = {
1261841,
},
["Comenzar Tormenta del Vacío"] = {
1261842,
},
["Criopisotón"] = {
1261847,
},
["Conjure Refreshment - COSMETIC ONLY [DNT]"] = {
1261862,
},
["Ojo de halcón de errante"] = {
1261866,
1262336,
1262337,
1262338,
1262339,
},
["Retorta de alquimista nerubiano"] = {
1261878,
},
["Activar defensa"] = {
1261879,
1261880,
1261881,
},
["Botella de elíxir de dragón"] = {
1261882,
},
["Estabilización de singularidad"] = {
1261883,
1262599,
},
["[DNT] Stabilize Singularity"] = {
1261884,
1261886,
1261887,
1262608,
},
["Jarrón de Valdrakken glauco"] = {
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
["Caldero colgante de Valdrakken"] = {
1261892,
},
["Ojo de lince de contrabandista"] = {
1261893,
1262294,
1262295,
1262298,
1262299,
},
["Prestodisparos envenenados"] = {
1261895,
},
["Brasero de señal de Reposo Alado"] = {
1261896,
},
["[DNT] Maella Attack"] = {
1261897,
},
["Armas embrujadas"] = {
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
["Cúmulos de Tormenta del Vacío"] = {
1261902,
},
["[DNT] Flight Ring Visual Only"] = {
1261904,
1264112,
},
["Filovacío devorador"] = {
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
["Empezar a mezclar ingredientes"] = {
1261910,
},
["[DNT] Ethereal Gate Attachment (inactive)"] = {
1261912,
},
["Bombabalas pesadas"] = {
1261913,
},
["Grimorio de los cinco Vuelos"] = {
1261919,
},
["Entrando en el Espacio Desatado"] = {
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
["Fuente de escriba dracónico"] = {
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
["B0P, curador de bums"] = {
1261945,
1262512,
},
["Descarga convocante"] = {
1262702,
},
["Bellota de ánima asegurada con velo"] = {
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
["Falla avasallante"] = {
1261986,
1261987,
},
["Velas de sebo pecaminoso"] = {
1261972,
},
["Caído por un pez"] = {
1261974,
},
["[DNT] Phase Dive Bunny Area Trigger"] = {
1261975,
},
["[DNT] Snowroller Table Visual"] = {
1261978,
},
["Cáliz venthyriano con joyas"] = {
1261980,
},
["Estanque de meditación de aspirante"] = {
1261982,
},
["[DNT][No visual]Bubble pull bubble"] = {
1261989,
},
["Lanzar pétalo de sangre"] = {
1261991,
},
["Botella de ánima venthyriana"] = {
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
["Lámpara de botella de Boralus"] = {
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
["Combustible para el fuego"] = {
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
["¡Entrega acribilladora!"] = {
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
["Ketan"] = {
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
["Granada de mano de inmovilización sagrada"] = {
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
["Recolección de trampa de caza de utilería: humo y espejos"] = {
1262102,
},
["Recolección de trampa de caza de utilería: esfera del Vacío"] = {
1262103,
},
["Recolección de trampa de caza de utilería: distorsión de arena"] = {
1262106,
},
["Recolección de trampa de caza de utilería: ruiseñor"] = {
1262107,
},
["Edicto perdido en el tiempo"] = {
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
["Mezclando ingredientes"] = {
1262117,
1262219,
1262225,
},
["Recoger prensa de kafa de Dalaran"] = {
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
["Cargamento de botellas zandalari"] = {
1262151,
},
["Estanque de adivinación estrellado"] = {
1262152,
},
["Fuente de alta presión del arcan'dor"] = {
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
["Fuente de la Aguja de la noche"] = {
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
1266149,
1266158,
},
["Trampa elegida"] = {
1262254,
},
["[DNT] Hold Crystal in Hand"] = {
1262269,
},
["Marco de curtidor de Altamontaña"] = {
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
["Rebosante"] = {
1262281,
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
["Misil de ola de falla"] = {
1262304,
1266430,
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
["Lata de fuego crepuscular"] = {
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
["Botella de vidrio de piroleña"] = {
1262331,
},
["11.2.5 Remix - Legion - Debug/Internal - Stamina Test - Cheat Add Stamina"] = {
1262333,
},
["Destello de jade"] = {
1262334,
},
["Molino gilneano pequeño"] = {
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
["Tapiz \"Unidad de las espinas\""] = {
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
["Arrancar repollo"] = {
1262403,
},
["Infección bizarra"] = {
1262404,
},
["[DNT] Create Carrot"] = {
1262405,
},
["Dilucidando sueño"] = {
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
["Chispa de resplandor"] = {
1262418,
1283429,
},
["[DNT]  Quest Complete"] = {
1262420,
},
["Recogiendo coco"] = {
1262423,
},
["Recogiendo bananas"] = {
1262430,
},
["Hurgando entre bananas"] = {
1262432,
1262433,
1262434,
},
["Alquitrán de fuego salvaje"] = {
1262435,
},
["Recogiendo manzana de pino"] = {
1262440,
},
["Unión"] = {
1262442,
},
["[DNT] Ping Truffles"] = {
1262443,
},
["Arrancar lechuga gigante"] = {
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
["Llevando espora explosiva"] = {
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
["Marca de señor de la Plaga"] = {
1262582,
},
["Cancel Highlights (DNT)"] = {
1262587,
},
["Attack1H>Dodge [DNT]"] = {
1262589,
},
["Sparring Aura: 1H>Wound/1H>Dodge (Faster)"] = {
1262590,
},
["Cavatumbas"] = {
1263400,
1265861,
1265862,
1265863,
1265935,
1276646,
1276647,
1279356,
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
["Nulirrayo"] = {
1283856,
},
["Salpicadura de saco de huevo"] = {
1262627,
},
["Espíritu del despertar"] = {
1262628,
1263631,
},
["[DNT] Untethered Tether Spawn Visual"] = {
1262631,
},
["Campo quebradizo"] = {
1262632,
1270246,
},
["Tumbas poco profundas"] = {
1262646,
1263115,
1276640,
},
["Extinguir almas"] = {
1262648,
1262652,
1262663,
1262665,
},
["[DNT] Phase Visuals"] = {
1262657,
},
["Gran mordedura vieja"] = {
1262658,
},
["Embate aplacador"] = {
1262660,
},
["Void Rift RP Text"] = {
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
["Feed - Override"] = {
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
["Complete Warlock Step (DNT)"] = {
1262748,
},
["Template - Trinket - Stat Effect"] = {
1262752,
},
["Estampida de los ancestros"] = {
1262756,
},
["Carga de escondido"] = {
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
["Portal postal de Estampisilbato"] = {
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
["Cloroforma"] = {
1262834,
1262835,
1262838,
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
["Escalofrío de arrabio"] = {
1262844,
},
["Vapuleo espiritual"] = {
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
["¡¡Fuera!!"] = {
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
["Círculo demoníaco: teletransporte"] = {
1262866,
},
["Stand Here Area Trigger Properties Visual [DNT]"] = {
1262893,
},
["Rehabilitar a Gruñón"] = {
1262898,
},
["Congregar sombras"] = {
1262901,
1263593,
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
["Verificar"] = {
1262934,
1262938,
},
["[dnt] shadow power no stance"] = {
1262936,
},
["Cargando poder"] = {
1262940,
},
["Reaparición del encuentro"] = {
1262959,
},
["Loa de la guerra"] = {
1262986,
},
["Movimiento rápido"] = {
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
["Sombrolince irritado"] = {
1263081,
},
["Búsqueda de madera"] = {
1263084,
},
["Cancel Vanish and Reapper (With Sound)"] = {
1263091,
},
["Llamado fúngico"] = {
1263092,
1263094,
1263108,
},
["[DNT] Void Orb - Ground Effect - FX (JTL)"] = {
1263097,
},
["Azote floraluz"] = {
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
["Fuente de Fuerte Tyr titánica"] = {
1263237,
},
["Farola de Ardenweald"] = {
1263238,
},
["Barril de ánima kyriano"] = {
1263239,
},
["Cajón de captura del cártel Xy"] = {
1263240,
},
["Hexamesa de negociante"] = {
1263241,
},
["Ritmo de tambores"] = {
1263242,
1263279,
1263283,
1263314,
1263340,
},
["Biblioteca del cártel Ta"] = {
1263243,
},
["Corazón del buey"] = {
1263245,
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
["Vanguard - Devouring Host Name Override"] = {
1263267,
},
["[DNT] summon candy - Periodic"] = {
1263268,
},
["[DNT] Vanguard Cosmetic Phase"] = {
1263270,
},
["Silla de alma aspirante"] = {
1263272,
},
["Viviendas"] = {
1263273,
},
["[DNT] Spore Stalker Cosmetics"] = {
1263274,
},
["Invocación de martillo de tormenta"] = {
1263276,
},
["Cajón de almacenamiento de Revendreth grande"] = {
1263278,
},
["Tomo de rituales maldraxxi"] = {
1263285,
},
["Inspiración esperanzadora"] = {
1263287,
},
["Santuario de noctifeéricos vacío"] = {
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
["[DNT] Decorating - Disable All the Things - Decor Editor"] = {
1263303,
},
["Defensa reforzada"] = {
1263306,
},
["Alfombra de cuero cosida de margrave"] = {
1263308,
},
["[DNT]Energy Aura"] = {
1263311,
},
["Cajón maldraxxi"] = {
1263313,
},
["Empuñar arma"] = {
1263315,
},
["[DNT] Decorating - Disable All the Things - Room Editor"] = {
1263316,
},
["Viento despierto"] = {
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
["Estantes de exhibición de Dalaran"] = {
1263344,
},
["Surtido de joyero de Suramar"] = {
1263351,
},
["AI Brain - Twilights Blade - NPCs Interact - Ad on Aura: ChannelCastOmni and Birth (Hufton)"] = {
1263354,
},
["Marcado para ejecución"] = {
1263355,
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
["3 de Vacío"] = {
1263367,
},
["2 de Vacío"] = {
1263368,
},
["1 de Vacío"] = {
1263370,
},
["0 de Vacío"] = {
1263371,
},
["Hiding Things (DNT)"] = {
1263379,
1282318,
},
["Estrellas ascendientes"] = {
1263382,
1263401,
},
["Subir la escalera"] = {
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
["Destrozos y porrazos"] = {
1263444,
},
["Infusión de crepusculánima"] = {
1263447,
},
["Arrojar arma"] = {
1263448,
},
["Gancho gravitacional"] = {
1263451,
},
["Pies en llamas"] = {
1263476,
1263491,
},
["[DNT] Toss Weapon - Impact on Guards"] = {
1263479,
},
["Quemadura de pie en llamas"] = {
1263490,
},
["[DNT]Energy Controller"] = {
1263504,
},
["Carrera fásica"] = {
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
["Aura de rayos"] = {
1263513,
1263515,
},
["Tajo hemorrágico"] = {
1263527,
},
["Fuerza repulsora"] = {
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
["Red de pesca pandaren"] = {
1263553,
},
["[DNT] Forgotten Oubliette - Missile"] = {
1263557,
},
["Orbe de sangre san'layn"] = {
1263558,
},
["Lata de peste de Corona de Hielo"] = {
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
["Cartel de calle de Dalaran"] = {
1263564,
},
["[DNT] Forgotten Oubliette - Feeding Time - Final Meat Missiles"] = {
1263565,
},
["[DNT] Forgotten Oubliette - Feeding Time - Treasure Missile"] = {
1263567,
},
["Biblioteca de erudito de Dalaran"] = {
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
["Mesa de vidrio del Kirin Tor"] = {
1263577,
},
["Player Action React (DNT)"] = {
1263578,
1265011,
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
["Golpe alentador"] = {
1263591,
},
["Pluma en mano"] = {
1263599,
},
["Candelabro solar del Kirin Tor"] = {
1263605,
},
["Cosmetic Luminbulb [DNT]"] = {
1263608,
},
["Bolsa postal de wolvar"] = {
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
["Dominar almas"] = {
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
["Alfombra del Campamento Narache"] = {
1263633,
},
["Eructar esporas"] = {
1263636,
1263637,
1263639,
},
["Criocápsula del Castillo de la Tempestad"] = {
1263643,
},
["Semilla de esperanza radiante"] = {
1263652,
},
["En realidad"] = {
1263649,
},
["Pedestal de holoproyección draenei"] = {
1263654,
},
["Housing Reaction Debug - Show Table - (STM)"] = {
1263655,
},
["Depredador invisible"] = {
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
["Conjunto: Legado de la Isla Errante"] = {
1272412,
},
["Summon Students [DNT]"] = {
1263668,
1263672,
},
["Gran estandarte de los exiliados"] = {
1263669,
},
["Juicio de señor de la Plaga"] = {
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
["Mordisco cercenador"] = {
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
["Himno disonante"] = {
1263718,
1263722,
1263724,
},
["Niebla de sangre"] = {
1263743,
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
["Gresca a puro puño"] = {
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
["Cerradura del Vacío"] = {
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
["Adentrarse en la Luz"] = {
1263963,
},
["Eco sagrado"] = {
1263783,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5]"] = {
1263790,
},
["Comunidad"] = {
1263791,
},
["Arremetida de luz"] = {
1263800,
1263801,
1263802,
1263804,
},
["Biblioteca de los Aldor"] = {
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
["Farola de Shattrath"] = {
1263815,
},
["Aplique de Shattrath"] = {
1263817,
},
["Espantapájaros señuelo arakkoa"] = {
1263818,
},
["Estandarte mag'har de Terrallende"] = {
1263819,
},
["Corte invisible"] = {
1263827,
1263840,
1263884,
1263885,
1263890,
1271863,
},
["Daño de cristal"] = {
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
["Cojín cilíndrico de aspirante kyrian"] = {
1263853,
},
["Peluche de raptor amado"] = {
1263858,
},
["Estandarte de diplomático furiarena"] = {
1263859,
},
["Tótem de maresabio"] = {
1263870,
},
["Vara de encantador drust"] = {
1263877,
},
["Alkahest"] = {
1263882,
},
["Anhelo desolador"] = {
1263897,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Missiles to boss"] = {
1263899,
},
["Flagelo invisible"] = {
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
["Armamentos viles"] = {
1263935,
1263938,
},
["Ansia del depredador invisible"] = {
1263939,
},
["Orbes del caos"] = {
1263940,
1263943,
1263950,
1263953,
1264232,
},
["Fuera..."] = {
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
["Depredador al acecho"] = {
1263962,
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
["Entrar en el modo historia de la banda Marcha sobre Quel'Danas"] = {
1264010,
},
["Hold Blood Elf Crate [DNT]"] = {
1264020,
},
["Última luz"] = {
1264024,
1308834,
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
["Fauces hostigadoras"] = {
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
["Recuperación subterránea"] = {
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
["Celeridad renacida"] = {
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
["Auxilio de Nalorakk"] = {
1266516,
1266571,
1266572,
},
["Jarra D.I.A.B.L.I.L.L.O."] = {
1264174,
},
["Orbe cosmético"] = {
1264179,
},
["Masticando un hueso"] = {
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
["Mordida succionante"] = {
1264222,
},
["Begin Despawn"] = {
1264224,
},
["Alcance letal"] = {
1264235,
},
["[DNT] I'm a Cradenza"] = {
1264239,
},
["Protección siniestra"] = {
1264240,
1284604,
1324100,
},
["Alpha Out"] = {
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
["Bendición modesta de la astuta"] = {
1264302,
},
["Juramento de venganza de los capibaras"] = {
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
["Danza de medianoche"] = {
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
["¡A ellos, Agh!"] = {
1264454,
1264508,
},
["Espíritu aniñado"] = {
1264373,
1264375,
1264410,
},
["Bendición común de la astuta"] = {
1264399,
},
["Espíritu anciano"] = {
1264406,
1264408,
},
["Espíritu de cazadora"] = {
1264411,
},
["Bendición generosa de la astuta"] = {
1264444,
},
["Fijación pesada"] = {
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
["Casi agotado"] = {
1264471,
},
["test (Hufton)"] = {
1264473,
},
["Capturador de hazañas"] = {
1264477,
1264726,
},
["Cambiar de buscador"] = {
1264493,
},
["Sorteando..."] = {
1264500,
1264624,
},
["Cambiar de buscador (raíz)"] = {
1264509,
},
["Sobrecargando..."] = {
1264537,
1264629,
},
["Veneno divino"] = {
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
["Muda de cenizas"] = {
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
["Receptáculo de Caminante del Sol"] = {
1264567,
},
["Conditional Emote - Meditate [DNT]"] = {
1264577,
},
["Use - Upper Body Only"] = {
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
["Llamado silvano"] = {
1264614,
1264680,
},
["Guanteletes de centinela revientacabezas"] = {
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
["Clonar"] = {
1264637,
1265070,
},
["Autodesplazamiento"] = {
1264638,
1266108,
1278250,
},
["Velocipangolín"] = {
1264648,
1264656,
1264982,
},
["[DNT] Twister Charge"] = {
1264654,
},
["Reverse Cast Copy Weapons"] = {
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
["Don natural"] = {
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
["Tinte verde azulado vórtice"] = {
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
["Tinte verde frondoso"] = {
1264720,
},
["Tinte dorado"] = {
1264721,
1264760,
},
["Tinte calabaza Elwynn"] = {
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
["Danza de dríade"] = {
1264776,
},
["Piedra rúnica antigua"] = {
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
["Atrapacadáveres"] = {
1264787,
1275454,
},
["Un pergamino desgarrado"] = {
1264789,
},
["Mirada de dracoleón"] = {
1264792,
},
["Pezuña y espada"] = {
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
["Rescatando a Ani"] = {
1264883,
1264884,
1264893,
},
["Tinte negro obsidium"] = {
1264885,
},
["Tinte gris Stormheim"] = {
1264886,
},
["Tinte gris lirio crepuscular"] = {
1264889,
},
["Tinte azul céfirus"] = {
1264891,
},
["Tinte azul medianoche"] = {
1264894,
},
["Tinte azul marino Nazjatar"] = {
1264895,
},
["Sostener juguete"] = {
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
["Vuelve a la aldea con Ani"] = {
1264908,
},
["Clonar (invocar)"] = {
1264910,
},
["Tinte abedul básico"] = {
1264912,
1277205,
},
["Tinte abedul de las Tierras Altas"] = {
1264913,
1277204,
},
["Tinte mármol altonato"] = {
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
["Tinte leñoscuro"] = {
1264921,
1277215,
},
["[DNT]Void Gate"] = {
1264922,
},
["Tinte ocre pálido"] = {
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
["Tinte oro oscuro"] = {
1264936,
1265111,
},
["Tinte marrón terráneo"] = {
1264938,
},
["Tinte marrón pellejo de kodo"] = {
1264940,
},
["Tinte gris pardo Vol'dun"] = {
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
["Tinte arena Kalimdor"] = {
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
["12.0.5 Event - Prop Hunt - Prop - Clipboard"] = {
1264977,
},
["Puerta de maleficio"] = {
1265316,
},
["Miasma debilitante"] = {
1264987,
},
["Ingenio"] = {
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
["Inventiva"] = {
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
["Energizante de artesano"] = {
1264998,
1265812,
},
["Delicadeza"] = {
1265000,
1265720,
1265722,
1265723,
},
["Percepción"] = {
1265001,
1265724,
1265725,
1265726,
1265727,
},
["Fabricación múltiple"] = {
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
["Afiladas como cuchillas"] = {
1265052,
},
["Tinte garraférrea"] = {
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
["Tinte verde moho de tumba"] = {
1265081,
},
["Tinte verde Colinas Pardas"] = {
1265082,
},
["Tinte fucsia Tormenta Abisal"] = {
1265084,
},
["Tinte violeta Vacío"] = {
1265085,
},
["Tinte lila arrullanoche"] = {
1265086,
},
["Tinte arcavino"] = {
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
["Tinte rojo marregal profundo"] = {
1265093,
1265122,
},
["Tinte nogal de las Tierras del Interior"] = {
1265094,
},
["Tinte rojo amapola de lluvia"] = {
1265097,
},
["Tinte ensoñación Esmeralda"] = {
1265098,
},
["Tinte aceromenta"] = {
1265099,
1265116,
},
["Tinte acero kultirano"] = {
1265100,
1265117,
},
["Tinte verde azulado maresabio"] = {
1265101,
},
["Tinte pinar"] = {
1265102,
1277200,
},
["Tinte tostado de roble sagrado"] = {
1265103,
1277201,
},
["Tinte oro zandalari"] = {
1265104,
1265119,
},
["Tinte latón"] = {
1265105,
1265120,
},
["Tinte amarillo furiarena"] = {
1265106,
},
["Tinte amarillo solea"] = {
1265107,
},
["[DNT] Decimus Flight Transform"] = {
1265108,
1265110,
},
["Tinte oro sabana"] = {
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
["Otra ronda más"] = {
1265129,
1265138,
1265141,
},
["Lince de batalla"] = {
1265130,
1265134,
},
["Alavael"] = {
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
["Estado de nucleochispa"] = {
1265321,
1265322,
1265324,
},
["Pantano de desesperación"] = {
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
["Beberrabia"] = {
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
["Ingreso de energía"] = {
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
["Rayo discordante"] = {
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
["Sed de sangre de la naturaleza"] = {
1265481,
},
["[DNT] Cancel Vehicle Aura"] = {
1265483,
},
["[DNT] Add \"Go Home\" Need"] = {
1265486,
},
["Despellejamiento de espíritu"] = {
1265488,
1265501,
},
["[DNT] Add \"Close Up Shop\" need / advert"] = {
1265489,
},
["Piedra de juramento rebotadora"] = {
1265494,
},
["[DNT] Cosmetic - Ball & Chain (Inherit Alpha/Visuals)"] = {
1265498,
},
["[DNT] Force Reaction - Murlocs are Ambient"] = {
1265502,
},
["Coro lúgubre"] = {
1265504,
1265505,
1265512,
1265519,
},
["[DNT] Attack Aura"] = {
1265507,
},
["Envenenamiento"] = {
1265510,
1265516,
1265518,
1265520,
1265521,
1265522,
},
["Esfera de permaescarcha"] = {
1265517,
},
["Asistir invocación"] = {
1265524,
},
["PH: Prop Hunt - 2 players"] = {
1265526,
},
["Recoger esencia"] = {
1265533,
1265535,
1267126,
1267135,
},
["Miseria interminable"] = {
1265543,
},
["Acometida de depredador"] = {
1265544,
},
["Regresar a Lunargenta"] = {
1265546,
},
["Fervor de la sangre"] = {
1265547,
},
["KC: Summoning Complete [DNT]"] = {
1265548,
},
["Sacar a la luz"] = {
1265549,
},
["[DNT] Add Sit Advert"] = {
1265550,
},
["Alma sometida"] = {
1265563,
},
["[DNT]Arcane Hands"] = {
1265564,
},
["Coraje de tomarreliquias"] = {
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
["Monólogo impactante"] = {
1265644,
},
["Potenciando altar"] = {
1265648,
1266357,
1277676,
},
["Energizante de alquimista artesano"] = {
1265667,
},
["Energizante de artesano herrero"] = {
1265668,
},
["Energizante de artesano encantador"] = {
1265669,
},
["Energizante de artesano ingeniero"] = {
1265670,
},
["Energizante de artesano joyero"] = {
1265671,
},
["Energizante de artesano peletero"] = {
1265672,
},
["Energizante de artesano escriba"] = {
1265673,
},
["Energizante de artesano sastre"] = {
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
["Saliendo del ritual"] = {
1265761,
},
["Credit Area Trigger Visual [DNT]"] = {
1265762,
},
["Pasorraíz"] = {
1265764,
},
["Una luz aflora en el jardín"] = {
1265773,
},
["Ojos de Antenorian"] = {
1265777,
},
["Saliendo del sitio de ritual"] = {
1265782,
},
["Edicto del sagrario: matar"] = {
1265783,
},
["Golpes implacables"] = {
1265787,
1265795,
1310754,
1310755,
},
["Curse of Exhaustion [NYI]"] = {
1265797,
},
["Añublo de debilidad"] = {
1265799,
},
["Acero templado"] = {
1265800,
},
["Viajero frecuente"] = {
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
["Boca abyecta"] = {
1265813,
},
["Energizante de artesano herborista"] = {
1265814,
},
["Energizante de artesano minero"] = {
1265815,
},
["Espiral mortal mejorada"] = {
1265816,
},
["Energizante de artesano desollador"] = {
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
["Arterias arcanas"] = {
1265829,
},
["[DNT] Void Power Credit - T2"] = {
1265838,
1265846,
},
["[DNT] Flower Bloom Trigger"] = {
1265845,
},
["Potenciar altar"] = {
1265853,
},
["[DNT] Summon Beach Chair"] = {
1265858,
},
["Determinación gélida"] = {
1265859,
1289932,
},
["Hambre frígida"] = {
1265860,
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
["Puños mágicos"] = {
1265910,
1265912,
1265914,
},
["[dnt] Channel: Fire Beam to Target"] = {
1265917,
},
["Golpe de bribón"] = {
1265918,
},
["Cosmetic - Attack1H (Target Hit)"] = {
1265923,
},
["Espíritu reclamado"] = {
1265928,
},
["Espíritu despellejado"] = {
1265929,
},
["Balas ocultas"] = {
1265931,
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
["Andar floreciente"] = {
1265942,
1265943,
},
["Telogrus Rift - Wrap Up [DNT]"] = {
1265944,
},
["Que reine el terror"] = {
1265949,
},
["Estandarte de conocimiento"] = {
1265951,
},
["Espíritus enfurecidos"] = {
1265962,
1266022,
1266023,
},
["¡Montar o morir!"] = {
1265959,
},
["¡Reacciona!"] = {
1265965,
},
["Despertar al anciano del conocimiento"] = {
1265966,
},
["Señuelo encantado"] = {
1265967,
},
["Echar ingredientes"] = {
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
["Represalia encantada"] = {
1265976,
},
["[DNT] Remove Need after 5 sec- Setup Shop"] = {
1265986,
},
["[DNT] Remove Need- Setup Shop"] = {
1265987,
},
["Open L'ura's Door Conversation V2"] = {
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
["Sinfonía de la noche eterna"] = {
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
["Infundir magia vil"] = {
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
["Zancarboleda bebé"] = {
1266080,
},
["Engendrando brote bélico"] = {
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
["Golpes de las sombras"] = {
1292226,
1296035,
1296051,
1296056,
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
["Tomar sopa (SIN SONIDO)"] = {
1266144,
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
["Rendirse a la guerra"] = {
1266172,
1275807,
1275808,
1277229,
},
["Rendirse a la llama"] = {
1266173,
1275820,
1275821,
1277224,
1284720,
},
["Rendirse a la victoria"] = {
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
["Lince"] = {
1266197,
},
["Auxiliares de batalla"] = {
1266206,
1266215,
1266239,
},
["Llamado del crepúsculo"] = {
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
["Brotes de floraluz"] = {
1266230,
},
["[DNT] Flak Missile 01"] = {
1266233,
},
["[DNT] Flak Missile 02"] = {
1266236,
},
["Explosión de cargamento"] = {
1266250,
},
["[DNT] Flak Missile 03"] = {
1266242,
},
["Mostachosol desplazado"] = {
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
["Guja del cielo"] = {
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
["¿Embrujado?"] = {
1266270,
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
["Rabia concentrada"] = {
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
["Fuego curativo"] = {
1266316,
1266618,
},
["[DNT]Alleria Blasts Door"] = {
1266317,
},
["Asalto feroz"] = {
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
["Sin remordimientos"] = {
1266328,
},
["Mutilador de almas"] = {
1266330,
},
["Descarga de Vacío resonante"] = {
1266338,
},
["[DNT] Prop Hunt: Spellbreaker Outfit"] = {
1266335,
},
["Reclamar espíritus"] = {
1266848,
},
["Desgarro de talón"] = {
1266343,
},
["Mazo fúngico"] = {
1266347,
},
["Bobinas de singularidad"] = {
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
["Águila"] = {
1266371,
},
["[DNT] Prop Hunt: Arcane Ranger Aura"] = {
1266376,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit"] = {
1266377,
},
["Vientos de los loa"] = {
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
["Fingir muerte permanente (Desaturar, Disolución necrótica)"] = {
1266393,
},
["Libro de leyes de Anasterian"] = {
1266400,
1266410,
},
["Anular juramento"] = {
1266405,
},
["El tiempo vuela"] = {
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
["Ver libro de leyes de Anasterian"] = {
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
["Presentar la corona"] = {
1266470,
},
["Lanza lateral"] = {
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
["Purga espiritual"] = {
1266496,
1266617,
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
["Catalizador"] = {
1266521,
1295818,
},
["[DNT] Flag Decor Tracking"] = {
1266522,
},
["Quemaduras de los loa"] = {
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
["Anima a Ani... ¡de nuevo!"] = {
1266551,
},
["Bandeja con kebab de draco"] = {
1266555,
},
["Cheer Ani On - O2 - EAB - [DNT]"] = {
1266556,
},
["PH: Prop Hunt - ANY players"] = {
1266557,
},
["Pila de dumplings de mushan"] = {
1266563,
},
["[DNT] Summon Sparring Partner"] = {
1266564,
},
["Anim Replace - Force Walk Var 1"] = {
1266577,
},
["[DNT] Cancel Sparring Partner Aura"] = {
1266589,
},
["Prop Hunt - Tutorial - Become a Chair 00"] = {
1266594,
},
["Desvanecimiento del alma del mundo"] = {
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
["Serpiente alada"] = {
1266610,
},
["Agregando fragmentos"] = {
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
["Fish Missle"] = {
1266678,
},
["Espíritu olvidado"] = {
1266679,
1266688,
},
["Prop Hunt - Quest Choice - Spellbreaker"] = {
1266689,
},
["Huevo de la Fuente del Sol"] = {
1266695,
1266798,
1266807,
},
["[DNT] 11.2.7 Housing - Sound Squisher - Game Object - RTPC Aura"] = {
1266699,
1277476,
1282270,
},
["Manifestación de desdeñados de Aln"] = {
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
["Despejar cielos"] = {
1266721,
},
["Espiral de paso tranquilo"] = {
1266733,
},
["Regreso a la sala de espera (raíz)"] = {
1266737,
},
["Claridad vital"] = {
1266748,
},
["[DNT] Carry Box"] = {
1266750,
},
["Felicitaciones"] = {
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
["Imaginario del Vacío"] = {
1266776,
},
["Equip Glaive - Leona as Trainer [DNT]"] = {
1266788,
},
["A través de la vid vil"] = {
1266799,
},
["Iniquidad de Alzzin"] = {
1266803,
},
["Fruta del diablo"] = {
1266805,
},
["Clamaneblina"] = {
1266811,
},
["RP Chat Bubble on Liadrin [DNT]"] = {
1266813,
},
["Resistencia mortal"] = {
1266818,
},
["Notas mortales"] = {
1266819,
},
["Recolección de Luz"] = {
1266820,
1296952,
},
["Recolección de Vacío"] = {
1266823,
},
["Jabalí ampollacero"] = {
1266826,
},
["Chisel Work [DNT]"] = {
1266829,
},
["Infusión vacioluz"] = {
1266839,
},
["Apresurar la fatalidad"] = {
1266843,
1266844,
},
["Decrease Blessing by 5 [DNT]"] = {
1266863,
},
["Abriendo con inquietud..."] = {
1266864,
1266867,
},
["Sombras abrumadoras"] = {
1266883,
},
["Quitando tesoros"] = {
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
["Favor de poder"] = {
1279753,
},
["Lanzamiento arcano"] = {
1266981,
},
["Grito fantasmal"] = {
1266989,
},
["Andanada de reciclaje"] = {
1266994,
1266996,
1266999,
},
["Tentáculos explosivos"] = {
1267001,
1267013,
},
["[DNT] Razorgrin Hop"] = {
1267006,
},
["Potion Tray [DNT]"] = {
1267015,
},
["Tótem corretormenta"] = {
1267016,
1267089,
1267093,
1267120,
},
["Bendición de Décimo"] = {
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
["Invocación de arboleda"] = {
1267029,
},
["[DNT] Large traveler trigger controller"] = {
1267037,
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
["Inspirar el espíritu"] = {
1267129,
},
["Espíritu inspirador"] = {
1267131,
},
["Suppression [DNT]"] = {
1267132,
},
["Portazo"] = {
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
["Gloria de la vanguardia"] = {
1267203,
1267211,
1267215,
1307639,
},
["Ataque desde las alturas"] = {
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
["Rajadura de sombra"] = {
1267225,
1267227,
},
["[DNT]Shark eat the murloc"] = {
1267310,
},
["Golpes reflejados"] = {
1267744,
},
["Tentación más profunda"] = {
1268058,
},
["Clear all Tasks [DNT]"] = {
1268366,
},
["Increase Blessing by 10 [DNT]"] = {
1268404,
},
["Disparo en ráfaga"] = {
1268660,
1269076,
1269078,
},
["Pigmento de tinte negro"] = {
1268662,
1269228,
},
["Renovación enfurecida"] = {
1268663,
},
["Proyector de pigmentos"] = {
1268664,
1268675,
1268683,
},
["[DNT] Locked"] = {
1268665,
},
["Barrida poderosa de pigmentos"] = {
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
["Auxilio de Zul'jarra"] = {
1268700,
},
["[DNT][No Visual]Check all adds die or not"] = {
1268701,
},
["Llamado magistral"] = {
1268705,
},
["[DNT] Enter Public Transit vehicle"] = {
1268706,
},
["Óculos diabólicos"] = {
1268709,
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
["En peligro"] = {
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
["Atadura sombría"] = {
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
["Personalización eredar"] = {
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
["Recoger hoguera armilar"] = {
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
["Avaricia manifestada"] = {
1268884,
},
["KCP: Collect Tools [DNT]"] = {
1268888,
},
["Cuerpo compartido"] = {
1268889,
},
["Rastro del Vacío"] = {
1268891,
},
["KCP: Collect Spare Wood [DNT]"] = {
1268893,
},
["Recolectando suministros"] = {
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
["Pilar del Vacío"] = {
1268928,
},
["Artes ancestrales"] = {
1268932,
1268936,
1268939,
1269163,
},
["Chirrido cósmico"] = {
1270341,
},
["Recolección de suministros completada"] = {
1268962,
},
["[DNT] Summon Dancer"] = {
1268966,
1268967,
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
["Pigmento de tinte verde azulado"] = {
1268999,
1269232,
},
["[DNT] Egg Aura"] = {
1269000,
},
["[DNT] Kill Credit to Pilot"] = {
1269004,
},
["Viaje a la Isla de Colmillos"] = {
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
["Regurgitar crías"] = {
1269038,
1269040,
},
["Estofado vilrama abundante"] = {
1269056,
1269118,
},
["Pigmento de tinte púrpura"] = {
1269057,
1269231,
},
["[DNT] Glow FX"] = {
1269068,
},
["La bendición de una segunda oportunidad"] = {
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
["Relajado"] = {
1269152,
1269167,
1269168,
1269170,
1269171,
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
["Quest Campaign Turn in Bang"] = {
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
["Un Vacío de curiosidad constante"] = {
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
["Rabioso arrasador"] = {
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
["Tenacidad de los shul'ka"] = {
1269409,
},
["Poderío de la ofensiva de la Fuente del Sol"] = {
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
["Perforación de colmillo"] = {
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
["Traición repentina"] = {
1269442,
},
["Raíces estranguladoras"] = {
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
["[DNT] Stop It"] = {
1269461,
},
["[DNT] Cancel Tokka  Aura"] = {
1269463,
},
["Gran sedal de pescador de Midnight"] = {
1269475,
},
["[DNT] Wagon Bot Aura (Razorwind Shores)"] = {
1269481,
},
["Canalizar: Haz necrótico al objetivo"] = {
1269482,
},
["Cleanup After Cutscene EKK ZAK [DNT]"] = {
1269483,
},
["Play Scene EKK ZAK [DNT]"] = {
1269484,
},
["Apaleada"] = {
1269486,
},
["Agua azul, cielo azul"] = {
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
["Tótem ahuyentador de la tribu Avalancha"] = {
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
["Llamado de las almas perdidas"] = {
1269512,
},
["Trampa congelante masiva"] = {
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
["Mosaico crepuscular escamado"] = {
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
["Fuente de línea ley"] = {
1269766,
},
["Rotar interconexión"] = {
1269769,
},
["AI Brain - Time To Go Home (DNT)"] = {
1269771,
1297428,
},
["Deshaciéndose"] = {
1269773,
},
["Apply Key Trigger [DNT]"] = {
1269822,
},
["Embestida del terror"] = {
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
["Tehd Summon Spell"] = {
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
["Puente de huesos"] = {
1269980,
1270093,
},
["[DNT] Dance Region 03"] = {
1270010,
},
["Yugo del cosmos"] = {
1270013,
},
["Dispelled Anomaly [DNT]"] = {
1270043,
},
["La barrera se desploma"] = {
1270063,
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
["Moneda de deseos"] = {
1270101,
1270103,
},
["Portal al peligro"] = {
1270126,
},
["Chispa arcana inestable"] = {
1270166,
1285713,
},
["Clear and Finish Quest (DNT)"] = {
1270172,
},
["Preferencia de Azeroth"] = {
1270181,
},
["Tehd & Marius Wrap Up"] = {
1270192,
},
["Adorno de protector kaldorei"] = {
1270193,
},
["Misión de Alto del Asesino"] = {
1270194,
},
["Recoger habitación cuadrada mediana"] = {
1270196,
},
["Recoger habitación octogonal grande"] = {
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
["Pinchazo salvaje"] = {
1270248,
},
["Reactivar orbe"] = {
1270251,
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
["Corte ocular"] = {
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
["Divisón del Vacío"] = {
1270290,
},
["Dispositivo de reclamación"] = {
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
["Encantamiento menor de monedas"] = {
1270333,
},
["Personalización de forestal oscuro"] = {
1270347,
},
["Ropajes de Campeón de los Renegados"] = {
1270348,
},
["Imbuimientos instintivos"] = {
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
["Hoja incomparable"] = {
1270413,
1270414,
1270416,
},
["Colección de \"tintas\" del Vacío de Leona"] = {
1270423,
},
["Colección de vitalidad del Vacío"] = {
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
["Furia liberada"] = {
1270444,
1270448,
1270449,
1270476,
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
["Brasero místico de maestro oscuro"] = {
1270459,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected (Hufton)"] = {
1270472,
},
["[DNT] Akil'zon Name Change - If Player Hasn't complete Quest"] = {
1270477,
},
["La poción mas fuerte"] = {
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
["Ira incontenible"] = {
1270547,
},
["Ping Cauldron Bunny [DNT]"] = {
1270549,
},
["Estallido de estofado"] = {
1270555,
},
["¡Cúbrete!"] = {
1270561,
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
["Engendrar bola"] = {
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
["Pedir entrega de pescado"] = {
1270649,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected, Right Hand (Hufton)"] = {
1270654,
},
["Entregar pescado"] = {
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
["Restricción de jaula"] = {
1270668,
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
["Conclusión acelerada"] = {
1270710,
1270843,
1270846,
},
["Euforia violenta"] = {
1270717,
1270731,
},
["Enfoque letal"] = {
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
["Conformación venenosa"] = {
1270743,
1290345,
},
["Presa: Dificultad difícil"] = {
1270744,
},
["Presa: Dificultad pesadilla"] = {
1270745,
},
["Aullido aturdidor"] = {
1270764,
},
["Astucia de Astalor"] = {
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
["Cronograma desactivado"] = {
1270833,
},
["Sillón del Incontinental bien iluminado"] = {
1270836,
},
["Fase 1 del cronograma"] = {
1270837,
},
["[DNT] Incapacitate Jaz'di"] = {
1270838,
},
["Recoger habitación circular diurna"] = {
1270839,
},
["[DNT] Magnetic Re-pull Cooldown"] = {
1270844,
},
["Confluencia de maná"] = {
1270845,
},
["Eliminar maldición mejorado"] = {
1270847,
},
["Vibras"] = {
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
["Soldado agraviado"] = {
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
["Desmalezar"] = {
1270894,
},
["Enloquecido por envenenamiento"] = {
1311121,
1311122,
},
["Relic 04 - The Echoless Flame located - Cave Entrance POI Marker Controller [DNT]"] = {
1270897,
},
["Cacería eterna"] = {
1270898,
1270900,
1270901,
1271092,
},
["Comprobación de desmalezamiento"] = {
1270902,
},
["Decrease Blessing by 10 - Self-Resurrect [DNT]"] = {
1270909,
},
["Lanzamiento de El Pacto de Plata"] = {
1270911,
},
["Ayuda de Dak'zor"] = {
1270917,
1270920,
},
["[DNT]Ignition"] = {
1270919,
},
["Portal a la Arena Rajavacío"] = {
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
["Divergencia crepuscular"] = {
1270980,
1270981,
1270982,
},
["Temeridad de fuego solar"] = {
1270985,
1285051,
},
["Marcarse para opciones de acciones de Q04A"] = {
1270989,
},
["Q04A Collect Complete - Q04B Complete or Ready to Turn In"] = {
1270991,
},
["¡No retrocedan!"] = {
1270994,
},
["Marcarse para opciones de acciones de Q04B"] = {
1270996,
},
["Q04B Collect Complete - Q04A Complete or Ready to Turn In"] = {
1270997,
},
["Q04B Collect Complete - Q04A Not Complete"] = {
1270999,
},
["Baliza arcana"] = {
1271003,
},
["Engendrar enfocador de línea ley"] = {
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
["Abandonar forma de torturador"] = {
1271027,
},
["Launch Hakkar Delay"] = {
1271056,
},
["Comenzar Hakkar"] = {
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
["Garras machacadoras"] = {
1271099,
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
["Déjenmelo a mí: Nullaeus"] = {
1271114,
1284796,
},
["Rugido diminuto"] = {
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
["Extenuación abrasadora"] = {
1271177,
},
["Aparición de furibundo vaciofundido"] = {
1271184,
},
["Furibundo vaciofundido"] = {
1271189,
},
["Atiborramiento de Vacío"] = {
1271194,
},
["[DNT] Chasing Kill Thief"] = {
1271203,
1271204,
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
["Módulo protector descompuesto"] = {
1271237,
},
["Unidad de reparación averiada"] = {
1271240,
},
["Iniciar logro"] = {
1271242,
},
["Repulsión poderosa"] = {
1271260,
},
["Intensificación penumbral"] = {
1271261,
},
["[DNT] Teleport to Facing"] = {
1271263,
},
["Polimorfia rápida: oveja"] = {
1271265,
},
["Hacer una pregunta (demora)"] = {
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
["Respuesta de brujo + cazador de demonios"] = {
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
["Enlistarse"] = {
1271304,
},
["Deleite lunar"] = {
1271305,
},
["Teletransporte al portal 2"] = {
1271310,
},
["Beam to Portal 3 [DNT]"] = {
1271311,
},
["Beam to Portal 4 [DNT]"] = {
1271313,
},
["Regalo de Eternus: Protector"] = {
1271318,
},
["Baño de sangre primigenio"] = {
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
["Regalo de Eternus: Asesino"] = {
1271324,
},
["Regalo de Eternus: Salvador"] = {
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
["Iniciar el viaje de Arator"] = {
1271406,
},
["Martillo del Vacío"] = {
1271409,
},
["[DNT] Tutorial Quest Complete"] = {
1271415,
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
["Conditioned Fighting Visual"] = {
1271448,
1271452,
1271462,
},
["Ahorcar guardia"] = {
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
["Reflejo de radiancia"] = {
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
["Tiránico"] = {
1271524,
},
["Astucia de Xal'atath"] = {
1271525,
},
["TEST - Underwater Walking"] = {
1271536,
},
["Quemar incienso"] = {
1271538,
1271548,
},
["AI Brain - TwilightsBlade - Spell Visual: ChannelCastOmniUp (Hufton)"] = {
1271539,
},
["Una extremidad a la vez"] = {
1271540,
},
["Medidor de aire - 5%"] = {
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
["Credencia perdida entre fases"] = {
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
["Salto ralentizador"] = {
1271661,
1271662,
1271671,
1271692,
},
["Marcar Décimo de campaña"] = {
1271669,
1271752,
},
["Modo de guerra revisado"] = {
1271673,
1271675,
},
["Hongorrojo rabiaseta"] = {
1287298,
},
["Abrasión nívea"] = {
1271683,
},
["Halcón zancudo calmo"] = {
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
["Golpe torbellino"] = {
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
["Heridas exacerbantes"] = {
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
["Resaltar Abrasacielos"] = {
1271904,
},
["[DNT] Housing - Tutorials - Push Back to Adventure"] = {
1271905,
},
["[DNT] Remove Object Aura"] = {
1271906,
},
["Intelecto arcano destacado"] = {
1271907,
},
["Grito de guerra destacado"] = {
1271909,
},
["Resaltar Marca de lo salvaje"] = {
1271910,
},
["Resaltar Palabra de poder: entereza"] = {
1271911,
},
["Resaltar Bendición de bronce"] = {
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
["Lanzajabalinas"] = {
1271948,
1277104,
1277108,
},
["Comenzar base"] = {
1271965,
},
["Victoria dominante"] = {
1271970,
},
["Dominating Victory [DNT]"] = {
1271971,
},
["[DNT] Visibility"] = {
1271977,
1271979,
},
["Invocar vendedor de abismo"] = {
1271983,
1271984,
},
["Salto del campeón"] = {
1271985,
},
["Proyección ren'dorei"] = {
1271986,
},
["Abandono de Alto del Asesino - Aviso de desactivación de modo de guerra"] = {
1271989,
1278112,
},
["Almohada perdida entre fases"] = {
1271991,
},
["Bandeja de queso perdida entre fases"] = {
1271992,
},
["Flamenco de jardín decorativo perdido entre fases"] = {
1271993,
},
["Silla artesanal perdida entre fases"] = {
1271994,
},
["Olla perdida entre fases"] = {
1271995,
},
["Candelabro perdido entre fases"] = {
1271996,
},
["Diarios perdidos entre fases"] = {
1271997,
},
["Marido perdido entre fases"] = {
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
["Plomería etérea"] = {
1272036,
},
["Tecnología etérea"] = {
1272037,
},
["Hoja del traidor"] = {
1272065,
1272080,
},
["12.0 Z3 - Legends - Relic 07 - Course Client Scene - Delayed Boss Whisper to Mount Up [DNT]"] = {
1272070,
},
["Velocidad atronadora"] = {
1272101,
},
["[DNT] Twilight Cultist Garb"] = {
1272103,
},
["Disfraz ingenioso"] = {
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
["Cóctel paralizante"] = {
1272142,
1272146,
},
["Play RTC: CH 5 Q07 Epilogue (LQM)"] = {
1272134,
},
["Recarga veloz"] = {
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
["Favor de velocidad"] = {
1279752,
},
["Arte de la espada"] = {
1272153,
},
["Oleada primigenia"] = {
1272154,
},
["Apagar vela"] = {
1272157,
},
["Energía universal"] = {
1272175,
},
["Pulso excentrimágico (no comprado)"] = {
1272179,
},
["Crear señuelo (no comprado)"] = {
1272180,
},
["Encantar señuelo (no comprado)"] = {
1272181,
},
["Disfraz parcial de cultista crepuscular"] = {
1272225,
1272226,
},
["Finalizando disfraz"] = {
1272227,
},
["Tomando capucha"] = {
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
["[DNT] Clear Auras - Complete"] = {
1272264,
},
["Garras mutilador"] = {
1272265,
},
["Sosteniendo a Rayito"] = {
1272267,
},
["Exangustiar"] = {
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
["Devolviendo a Rayito"] = {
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
["Masticado"] = {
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
["Escudo bendecido por la Luz"] = {
1272298,
},
["Bendición de potencia"] = {
1272300,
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
["Sobrevuelo necrótico"] = {
1272314,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 02 Splash Visual [DNT]"] = {
1272316,
},
["Nigromancia crepuscular"] = {
1272319,
},
["AI Brain - Generic - Spell Visual: Sleep, 2 min"] = {
1272323,
},
["Espuma primordial"] = {
1272325,
1272344,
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
["Bendición de fanatismo"] = {
1272388,
},
["Bendición de Ori'kassi"] = {
1272351,
},
["Recoger habitación cuadrada grande"] = {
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
["Tridente fulminante"] = {
1280256,
},
["Vaciado"] = {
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
["Root Self & Invis (Permanent)"] = {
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
["Estante de pared de Valdrakken"] = {
1272572,
},
["[DNT] Destroy Summoning Pylon Cosmetic"] = {
1272573,
},
["[DNT] Ping Reinforcements"] = {
1272574,
},
["Estandarte de Corazón del Bosque"] = {
1272575,
},
["Estandarte listón de aspirante"] = {
1272578,
},
["Silla de montar de repuesto gilneana"] = {
1272580,
},
["Oscuro y tormentoso"] = {
1272583,
},
["Alfombra de escarabajo enrollada"] = {
1272588,
},
["[dnt] Q03 - salt ai cast trigger"] = {
1272589,
},
["Tormentas proféticas"] = {
1272592,
1280911,
1280912,
},
["Fervor sagrado"] = {
1272609,
},
["[DNT] Gossip Cooldown Aura"] = {
1272610,
},
["[dnt] 12.0 Z1 - Q03 - Extra Action Button Aura (DAS)"] = {
1272612,
},
["Aplique solar de Dalaran"] = {
1272614,
},
["Quitar atuendo de transfiguración"] = {
1272615,
1283375,
},
["Canalizar angustia"] = {
1272616,
},
["Empujar volante"] = {
1272650,
},
["[DNT] Detect Invis - Quest Zone-Specific 1"] = {
1272661,
},
["Puerta de cloacas de Dalaran"] = {
1272662,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Full Round [MARKER]"] = {
1272663,
},
["Muro de trenes de juguete de Jugarreta"] = {
1272676,
},
["Arma de viento"] = {
1272678,
},
["Atracción de agua"] = {
1272679,
},
["Calabozo: Aguja Brisaveloz"] = {
1272680,
},
["Agilidad marcial"] = {
1272685,
},
["Dispositivo de defensa hogareño"] = {
1272688,
},
["Visión umbría"] = {
1272691,
},
["[DNT] Umbral Sight - Distract"] = {
1272692,
},
["Pisotón cenital"] = {
1272694,
1291484,
},
["FX Testing - Enchant Visual [DNT]"] = {
1272695,
},
["Espíritu del vindicativo"] = {
1272699,
},
["Espíritu de la defensora"] = {
1272700,
},
["[DNT] Misplaced Unit Despawn Timer (30 sec)"] = {
1272706,
},
["Engranaje multiusos redimensionable"] = {
1272707,
},
["Channel: Shadow Necromancy Ball (With Pool) [DNT]"] = {
1272709,
},
["Vial sin'dorei esmaltado"] = {
1272712,
},
["Channel: Void Necro Hands [DNT]"] = {
1272714,
},
["Bolsa de alga estranguladora"] = {
1272715,
},
["Revelar enemigos ocultos"] = {
1272717,
},
["Calabozo: Frontal de la Muerte"] = {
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
["Calabozo: Bancal del Magister"] = {
1272725,
},
["Calabozo: Cavernas de Maisara"] = {
1272727,
},
["Teach Taxi Nodes - Both Neighborhoods - (POC)"] = {
1272728,
},
["Calabozo: Guarida de Nalorakk"] = {
1272730,
},
["Calabozo: El Valle Enceguecedor"] = {
1272731,
},
["[DNT] Launch Threshold Breadcrumb"] = {
1272732,
},
["[DNT] To Launch or Not to Launch Breadcrumb"] = {
1272733,
},
["Calabozo: Arena Rajavacío"] = {
1272734,
},
["Calabozo: Punto del Nexo Xenas"] = {
1272735,
},
["Aura de arreglo de viviendas"] = {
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
["Resguardo de luz"] = {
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
["Wall 1 Trigger"] = {
1272774,
},
["Colmillo de tigre"] = {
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
["Acumulación de aura"] = {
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
["+1000 de aura"] = {
1272811,
},
["Cautivado."] = {
1272816,
},
["+10.000 de aura"] = {
1272833,
},
["Aura máxima"] = {
1272834,
},
["-10.000 de aura"] = {
1272841,
},
["Legado de los haranir"] = {
1272845,
},
["Furia frenética de Aln"] = {
1272846,
},
["Ventaja del iniciador"] = {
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
["Aura de luz"] = {
1272867,
},
["[DNT] Destroy Summoning Pylon - Ping Bunny"] = {
1272898,
},
["[DNT] Niffen Loamm Wheelpot"] = {
1272901,
},
["Herida del Vacío"] = {
1272936,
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
["Cazador de demonios elfo del Vacío"] = {
1272958,
},
["Curse Surge 02 - Scenario Aura"] = {
1272961,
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
["El Paso Oscuro - Cabeza parlante de Thalyssra - Paso 2"] = {
1272985,
},
["El Paso Oscuro - Cabeza parlante de Thalyssra - Paso 3"] = {
1272986,
},
["El Paso Oscuro - Cabeza parlante de Thalyssra - Paso 4"] = {
1272987,
},
["Asesino preciso"] = {
1272989,
},
["Recoger habitación circular nocturna"] = {
1273003,
1276735,
},
["Impacto de Tromba de veneno"] = {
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
["Bajas en masa"] = {
1273035,
},
["Lanzar el otro brazo"] = {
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
["Refuerzos sagrados"] = {
1273058,
1273066,
},
["Botella de alquimista arakkoa"] = {
1273064,
},
["Brebaje de alquimista arakkoa"] = {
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
["Golpe de Guerrero de la Luz"] = {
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
["Resolución inquebrantable"] = {
1273148,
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
["Potenciación de plagafragmento"] = {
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
["Calidez de un fuego frío"] = {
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
["Hacer tu ofrenda"] = {
1273321,
},
["Llama del éter"] = {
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
["Flujo de relajación"] = {
1273337,
1286521,
},
["Momento de simplicidad"] = {
1273340,
},
["Bloqueo de resaltado de potenciador de banda"] = {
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
["Filo mejorado"] = {
1273390,
},
["Llama crepitante"] = {
1273394,
},
["Preparativos confiables"] = {
1273396,
},
["[DNT] Talking Head: Scenario C1 S1"] = {
1273397,
},
["Piedra de hogar de guardanúcleos"] = {
1273403,
},
["Reclamo de angustia"] = {
1273407,
1283553,
},
["Fase uno"] = {
1273408,
},
["¡Aceleración gloriosa!"] = {
1273418,
},
["Fase cuatro"] = {
1273446,
},
["Fase cinco"] = {
1273452,
},
["Plenitud permanente"] = {
1273481,
},
["Aparición periódica"] = {
1273728,
1276347,
},
["Engendro reptante"] = {
1273804,
1276351,
},
["Impacto de Engendro reptante"] = {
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
["Traslocador del sagrario"] = {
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
["Área de vibración de pantalla"] = {
1275686,
},
["Luximaestro 5000"] = {
1275698,
},
["[DNT] Generic Invis"] = {
1275702,
},
["Quitar escudos del Nexo"] = {
1275708,
},
["Caracol de carrera"] = {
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
["Summon Add 05"] = {
1275783,
1275784,
},
["Entregar correspondencia"] = {
1275790,
1275829,
1276296,
1276316,
1276349,
1276350,
1276362,
1276497,
},
["Peso de la Guerra"] = {
1275813,
1275814,
},
["Estampida alocada"] = {
1275817,
1275818,
},
["[DNT] Kill Credit Area Trigger"] = {
1275819,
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
["Quitar cosmético de escudo del Nexo"] = {
1275849,
},
["Rendirse ante el vencedor"] = {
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
["Conversación del despertar de los ancianos"] = {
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
["Incursión en lo desconocido"] = {
1276075,
1311901,
},
["Soltar incienso"] = {
1276077,
},
["Presencia del vencedor"] = {
1276084,
},
["Escape de lo desconocido"] = {
1276090,
1311902,
},
["Bendición: Rédito garantizado"] = {
1276094,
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
["Cría alimentada"] = {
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
["Nulo olfato"] = {
1276179,
},
["Armed [DNT]"] = {
1276187,
},
["Sobrecarga de nucleochispa"] = {
1276209,
},
["Cambio de turno de guardia"] = {
1276227,
},
["Logro conseguido"] = {
1276229,
},
["Iniciar la Congregación de los elfos"] = {
1276235,
},
["[DNT] Object of Interest Outline"] = {
1276236,
},
["Disfraz de orco de la Arcantina"] = {
1276240,
1276253,
},
["Iniciar la Batalla del Puente"] = {
1276244,
},
["Iniciar El amanecer de una nueva fuente"] = {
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
["Sónar"] = {
1276337,
},
["Baba venenosa"] = {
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
["Montones de huesos infundidos"] = {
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
["Bendiciones de las profundidades"] = {
1276572,
},
["Bendiciones de pestilencia"] = {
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
["Salir del Espacio Desatado"] = {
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
["Aburrimiento de delfín"] = {
1276591,
},
["Invocación venenosa"] = {
1276603,
},
["Triquiñuela"] = {
1276626,
},
["Avanzar al nivel 90 en Midnight"] = {
1276629,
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
["Cara de inocente"] = {
1276649,
},
["[DNT]Spirit Encounter Start"] = {
1276656,
},
["Runa vantus: Belo'ren, hijo de Al'ar"] = {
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
["Combatiente astuto"] = {
1276679,
},
["Runa vantus: Cae la medianoche"] = {
1276682,
},
["Runa vantus: L'ura"] = {
1276683,
},
["Runa vantus: Quimerus, el Dios Jamás Soñado"] = {
1276685,
1276686,
},
["Runa vantus: Imperator Averzian"] = {
1276687,
1276688,
},
["Pausa de olfabúsqueda 01"] = {
1276690,
},
["Runa vantus: Vorasius"] = {
1276691,
1276698,
},
["Entrega resbaladiza"] = {
1276694,
1276696,
1276697,
1276703,
},
["Pausa de olfabúsqueda 02"] = {
1276695,
},
["Pausa de olfabúsqueda 03"] = {
1276699,
},
["Runa vantus: Rey Caído Salhadaar"] = {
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
["Zonas dinámicas"] = {
1276787,
},
["Acuñación de Ravenholdt"] = {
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
["Angustia estremecedora"] = {
1276883,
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
["Transmutar núcleo del Vacío elemental"] = {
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
["Resto del Vacío"] = {
1276978,
1277015,
1277029,
},
["[DNT] Flower Area Trigger"] = {
1276979,
},
["Impacto de Icor mutagénico"] = {
1277001,
},
["Invocar conejito de línea ley con fallas"] = {
1277004,
},
["Dictamen"] = {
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
["Suerte ocasional"] = {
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
["Ataques hendidores"] = {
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
["Rondadores palosavia"] = {
1277243,
},
["Cinosura del Crepúsculo"] = {
1277264,
},
["Presa: Dificultad normal"] = {
1277272,
},
["[DNT] Set Facing"] = {
1277276,
},
["Brisa temprana"] = {
1277302,
},
["Gafas de técnico"] = {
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
["La forja del Vacío"] = {
1277384,
},
["Escudo floraluz"] = {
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
["Portal a Ciudadela de la Corona de Hielo"] = {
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
["Bolsón del alma del mundo"] = {
1277436,
},
["<DNT> Direct"] = {
1277438,
},
["Armería de la Luz"] = {
1277443,
},
["Protección de chi"] = {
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
["Expulsión de Midnight"] = {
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
["Lanzamiento de luximadera"] = {
1277649,
},
["Generic - Spawn Alpha (25%)"] = {
1277653,
},
["Orweyna Hates Amarakk Scene (DNT)"] = {
1277656,
},
["Infección reptante"] = {
1277661,
},
["Orweyna Can Apologize Scene (DNT)"] = {
1277667,
},
["[DNT] Quest Tracking"] = {
1277680,
},
["¡Energía arcana!"] = {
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
["Un poquito de dolor"] = {
1277700,
},
["[DNT] Talking Head: ZA Scenario C1 S1"] = {
1277703,
},
["Tesoro de otro"] = {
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
["Bestias valiosas"] = {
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
["Esporulado"] = {
1277747,
},
["Rasguñado"] = {
1277767,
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
["Wind Beam - [DNT]"] = {
1277786,
},
["Conversación en esquife"] = {
1277789,
},
["Never Say Sorry Scene (DNT)"] = {
1277793,
},
["Golpe cortante brutal"] = {
1277799,
},
["Thisalee And Zen'Tabra Scene (DNT)"] = {
1277800,
},
["Transportando una batería etérea"] = {
1277801,
},
["Arrojar batería"] = {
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
["Cortes feroces"] = {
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
["Pezagalla"] = {
1277952,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Exit"] = {
1277973,
},
["Glow [DNT]"] = {
1277974,
},
["Impulso con lanza"] = {
1277993,
1278006,
1278008,
},
["Lanza arrojadiza"] = {
1278002,
1296395,
1296411,
1296414,
1296417,
},
["Energizar a Fractilus"] = {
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
["Falla ley inestable"] = {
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
["Dormir de área (TEST)"] = {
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
["Caída de inmersión"] = {
1278147,
},
["Fauces del Vacío caótico"] = {
1278151,
1278152,
},
["Emparejar las cartas"] = {
1278155,
},
["Exponiendo líneas ley"] = {
1278211,
},
["Siphoning Visual"] = {
1278212,
},
["Proyectos estudiantiles"] = {
1278216,
},
["[SOL] Reproducir película"] = {
1278217,
},
["Hongomanía"] = {
1278218,
},
["Sobrevivientes de la Guardia de las Sombras"] = {
1278219,
},
["Cosmetic Healing Touch (Caster)"] = {
1278222,
},
["Cosmetic Healing Touch (Target)"] = {
1278224,
},
["Llevar barril etéreo"] = {
1278226,
1279058,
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
["Accesorios de ritual"] = {
1278260,
},
["[DNT] Fire Clean Ping"] = {
1278261,
},
["[DNT] Oil Burn"] = {
1278266,
},
["Alternar posición de haz alto"] = {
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
["Favores malévolos"] = {
1278772,
1291098,
},
["Peligros en los alrededores"] = {
1278774,
},
["Campanas de alarma mágicas"] = {
1278775,
1291112,
},
["Tesoros de las profundidades"] = {
1278776,
1279964,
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
["Resiliencia natural"] = {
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
["[DNT] Chloe Test"] = {
1278885,
},
["Guía onírica"] = {
1278886,
1278914,
1292031,
},
["Tuberías de energía: explosión"] = {
1278890,
},
["Cosmético de teletransportación de Fuera de los límites"] = {
1278911,
},
["Activador de Fuera de los límites"] = {
1278912,
},
["[DNT] Skip Eversong Intro - Flag Campaign"] = {
1278916,
},
["Choque arcano"] = {
1278936,
},
["Apariencia de jugador"] = {
1278961,
},
["[DNT] Reuse"] = {
1278962,
},
["Vehículo con apariencia de jugador"] = {
1278966,
},
["Chirrido tembloroso"] = {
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
["Elegir objetivo sustituto"] = {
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
["Estandarte de la Hueste Devoradora"] = {
1279076,
},
["[DNT] Force Resurrection"] = {
1279077,
},
["[DNT] Attack Ethereal"] = {
1279101,
1279105,
},
["Invocación de Ulan"] = {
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
["Salto de Ulan"] = {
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
["Festín de líneas ley"] = {
1279121,
},
["[DNT] Convert Accolade Fragments to Field Accolades"] = {
1279122,
},
["Channel: Confused Sleep (With Aggro Change) - Breath"] = {
1279139,
},
["Compañero enmascarado"] = {
1279144,
},
["Start Event + Cast Summon [DNT]"] = {
1279160,
},
["[DNT] Cancel Treasure Aura - Alliance"] = {
1279182,
},
["Sadismo placentero"] = {
1279216,
},
["Omitir campaña para subir de nivel"] = {
1279190,
1291689,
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
["Caída de cadáveres"] = {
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
["Faro de fe"] = {
1279303,
},
["Seguido por el mal"] = {
1279344,
},
["[DNT] Arcane Dome - Miniboss"] = {
1279349,
},
["Sitio de ritual"] = {
1279351,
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
["Transportando un fármaco fúngico"] = {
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
["En la Carrera Lanza Negra"] = {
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
["Alimenta el Vacío"] = {
1299724,
},
["[DNT] Flag Level Up Campaign"] = {
1279520,
1279948,
},
["Luego de Arator"] = {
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
["Runa de orbes tocados por el Vacío"] = {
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
["Runa de autoalivio"] = {
1279603,
},
["Runa de coraza corrompida por el Vacío"] = {
1279604,
},
["Runa de reflejos de lince"] = {
1279605,
1287978,
},
["Runa de poder crítico"] = {
1279609,
1287772,
},
["Runa de celeridad ardiente"] = {
1279610,
1287774,
},
["Runa de astucia magistral"] = {
1279612,
1287771,
},
["Runa de versatilidad marcial"] = {
1279613,
1287770,
},
["Runa de sobrecarga"] = {
1279614,
},
["Runa de energía residual"] = {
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
["Cargando la celda de maná sobrecargada"] = {
1279687,
1279689,
1282371,
},
["Hidratado"] = {
1279691,
1280337,
},
["Generación de portales"] = {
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
["Eres el objetivo de torretas de Tormenta del Vacío"] = {
1279714,
1279716,
},
["Grof acerca de Zul'jan"] = {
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
["Favor de entereza"] = {
1279751,
},
["Favor de vitalidad"] = {
1279750,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell"] = {
1279749,
},
["Tokka acerca de los desaparecidos"] = {
1279759,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [1] NO WORLD TEXT"] = {
1279762,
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
["Mensaje urgente de exploradora errante"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["Paracaídas a gancho"] = {
1279801,
},
["Canalizar: Estrangular"] = {
1279803,
},
["Necro Explosion - Destroyed [DNT]"] = {
1279804,
},
["Desprendimiento de rocas"] = {
1279809,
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
["Cancelar Aura bloqueadora"] = {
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
["Recupera enfocadores de línea ley para activar"] = {
1279951,
},
["Extracción de cartílago"] = {
1279953,
1287683,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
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
["Traicionar a mentor"] = {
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
["Carga magnoestática"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["Favores"] = {
1280098,
},
["Convocación de tropas"] = {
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
["Sendero arcoíris"] = {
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
["Familiar ígneo de Ofi"] = {
1280143,
},
["Invocar al familiar ígneo de Ofi"] = {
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
["Extracción de cartílago (versión de máscara)"] = {
1280153,
},
["Marcar la máscara de Ofi"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["Aplastamiento cáustico"] = {
1280161,
1280534,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["Augurios abundantes"] = {
1280165,
},
["Rueda arcoíris"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["Erosionado"] = {
1280187,
},
["Atraparla..."] = {
1280190,
},
["Zul'jan, tras la cinemática"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["Salto grácil"] = {
1280206,
1280208,
1280209,
1280210,
1284989,
},
["Efecto de estatua"] = {
1280251,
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
["Iniciar transporte"] = {
1280280,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Periodic > Missile > Summon"] = {
1280283,
},
["[DNT] Magnostatic Charge Share (current target - 5 stacks)"] = {
1280284,
},
["Reconocimiento con la tribu Amani"] = {
1280327,
},
["Reconocimiento con los Hara'ti"] = {
1280328,
},
["Reconocimiento de la Singularidad"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["Portal a la gran carrera de Gnomeregan"] = {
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
["Destrozo del alba"] = {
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
["Silenciamiento neuronal"] = {
1280436,
},
["Advertencia de jefe - Crítica"] = {
1280439,
},
["Advertencia de jefe - Media"] = {
1280440,
},
["Advertencia de jefe - Menor"] = {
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
["Listo para rodar"] = {
1280462,
},
["Rueda trol"] = {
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
["¡Construye!"] = {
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
["Esclavina de explorador"] = {
1280543,
},
["Cubierta bordada de errante"] = {
1280544,
},
["Capa templada en sangre"] = {
1280545,
},
["Sudario de rompehechizos"] = {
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
["Putritallo despreciable"] = {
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
["Proyección gnómica"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["Atavío del Pacto Solargenta"] = {
1280609,
},
["Teletransportación de Mojo"] = {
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
["Buceador: puntos de CANCELACIÓN/RESTABLECIMIENTO"] = {
1280630,
},
["¡A punto de explorar!"] = {
1280640,
},
["¡Poder gnomo!"] = {
1280642,
1283443,
},
["Acceso concedido"] = {
1280667,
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
["Furia de la madre serpiente"] = {
1280852,
1282454,
},
["[DNT] Drowned"] = {
1280867,
},
["Secuestrar taumaturgo"] = {
1280870,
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
["Salespuma ahogada"] = {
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
["Dominio de estilos"] = {
1280961,
},
["Recoger pináculo sólido"] = {
1280962,
},
["Recoger pináculo elegante"] = {
1280964,
},
["Recoger chimenea extravagante"] = {
1280965,
},
["Recoger chimenea acampanada"] = {
1280966,
},
["Recoger chimenea alada sólida"] = {
1280967,
},
["Recoger chimenea majestuosa"] = {
1280968,
},
["Recoger chimenea alada"] = {
1280969,
},
["Recoger buhardilla abovedada"] = {
1280970,
},
["Recoger buhardilla majestuosa"] = {
1280971,
},
["Recoger ventana de fénix majestuosa"] = {
1280972,
},
["Recoger ventana de fénix abovedada"] = {
1280973,
},
["Recoger entrada sutil"] = {
1280974,
},
["Recoger entrada majestuosa"] = {
1280975,
},
["Recoger entrada elegante"] = {
1280976,
},
["Recoger techo abovedado"] = {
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
["Recoger grabados"] = {
1280978,
1280989,
1280990,
},
["Recoger techo facetado"] = {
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
["Recoger artesano"] = {
1280980,
1280986,
1280995,
},
["Recoger arcos"] = {
1280981,
1280987,
1280993,
},
["Recoger techo escalonado"] = {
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
["Recoger ventana de filigrana"] = {
1280996,
},
["Recoger ventana con macetero"] = {
1280997,
},
["Recoger ventana alada"] = {
1280998,
},
["Recoger buhardilla elegante"] = {
1280999,
},
["Recoger pináculo simple"] = {
1281000,
},
["Recoger pináculo facetado"] = {
1281001,
},
["Recoger pináculo arqueado"] = {
1281002,
},
["Recoger ventana de fénix abovedada - Ciruela"] = {
1281004,
},
["Recoger ventana de fénix majestuosa - Ciruela"] = {
1281005,
},
["Recoger ventana de fénix abovedada - Gris oscuro"] = {
1281006,
},
["Recoger ventana de fénix majestuosa - Gris oscuro"] = {
1281007,
},
["Recoger ventana de fénix abovedada - Esmeralda"] = {
1281008,
},
["Recoger ventana de fénix majestuosa - Esmeralda"] = {
1281009,
},
["Recoger ventana de fénix abovedada - Océano"] = {
1281011,
},
["Recoger ventana de fénix majestuosa - Océano"] = {
1281012,
},
["Recoger ventana de fénix abovedada - Zafiro"] = {
1281014,
},
["Recoger ventana de fénix majestuosa - Zafiro"] = {
1281015,
},
["Recoger buhardilla majestuosa - Ciruela"] = {
1281016,
},
["Recoger buhardilla majestuosa - Gris oscuro"] = {
1281017,
},
["Recoger buhardilla majestuosa - Esmeralda"] = {
1281018,
},
["Recoger buhardilla majestuosa - Océano"] = {
1281019,
},
["Recoger buhardilla majestuosa - Zafiro"] = {
1281020,
},
["Recoger pináculo arqueado - Ciruela"] = {
1281021,
},
["Recoger pináculo arqueado - Carbón"] = {
1281022,
},
["Recoger pináculo arqueado - Esmeralda"] = {
1281023,
},
["Recoger pináculo arqueado - Océano"] = {
1281024,
},
["Recoger pináculo arqueado - Zafiro"] = {
1281025,
},
["Recoger buhardilla elegante - Ciruela"] = {
1281027,
},
["Recoger buhardilla abovedada - Ciruela"] = {
1281028,
},
["Recoger buhardilla elegante - Gris oscuro"] = {
1281029,
},
["Recoger buhardilla abovedada - Gris oscuro"] = {
1281030,
},
["Recoger buhardilla elegante - Esmeralda"] = {
1281031,
},
["Recoger buhardilla abovedada - Esmeralda"] = {
1281032,
},
["Recoger buhardilla elegante - Océano"] = {
1281033,
},
["Recoger buhardilla abovedada - Océano"] = {
1281034,
},
["Recoger buhardilla elegante - Zafiro"] = {
1281035,
},
["Recoger buhardilla abovedada - Zafiro"] = {
1281036,
},
["Recoger pináculo simple - Ciruela"] = {
1281038,
},
["Recoger pináculo facetado - Ciruela"] = {
1281039,
},
["Recoger pináculo sólido - Ciruela"] = {
1281040,
},
["Recoger pináculo elegante - Ciruela"] = {
1281041,
},
["Recoger pináculo simple - Gris oscuro"] = {
1281042,
},
["Recoger pináculo facetado - Gris oscuro"] = {
1281043,
},
["Recoger pináculo sólido - Gris oscuro"] = {
1281044,
},
["Recoger pináculo elegante - Gris oscuro"] = {
1281045,
},
["Recoger pináculo simple - Esmeralda"] = {
1281046,
},
["Recoger pináculo facetado - Esmeralda"] = {
1281047,
},
["Recoger pináculo sólido - Esmeralda"] = {
1281049,
},
["Recoger pináculo elegante - Esmeralda"] = {
1281050,
},
["Recoger pináculo simple - Océano"] = {
1281051,
},
["Recoger pináculo facetado - Océano"] = {
1281052,
},
["Recoger pináculo sólido - Océano"] = {
1281053,
},
["Recoger pináculo elegante - Océano"] = {
1281054,
},
["Recoger pináculo simple - Zafiro"] = {
1281056,
},
["Recoger pináculo facetado - Zafiro"] = {
1281057,
},
["Recoger pináculo sólido - Zafiro"] = {
1281058,
},
["Recoger pináculo elegante - Zafiro"] = {
1281060,
},
["Recoger entrada elegante - Ciruela"] = {
1281112,
},
["Recoger entrada elegante - Gris oscuro"] = {
1281113,
},
["Recoger entrada elegante - Esmeralda"] = {
1281114,
},
["Recoger entrada elegante - Océano"] = {
1281115,
},
["Recoger entrada elegante - Zafiro"] = {
1281116,
},
["Recoger entrada majestuosa - Ciruela"] = {
1281117,
},
["Recoger entrada majestuosa - Gris oscuro"] = {
1281118,
},
["Recoger entrada majestuosa - Esmeralda"] = {
1281119,
},
["Recoger entrada majestuosa - Océano"] = {
1281120,
},
["Recoger entrada majestuosa - Zafiro"] = {
1281121,
},
["Recoger chimenea de piedra - Nuez moscada"] = {
1281125,
},
["Recoger chimenea de piedra - Óxido"] = {
1281126,
},
["Recoger chimenea de piedra - Océano"] = {
1281127,
},
["Recoger chimenea de piedra - Mostaza"] = {
1281128,
},
["Recoger chimenea de piedra - Verde bosque"] = {
1281129,
},
["Recoger entrada de chatarra - Nuez moscada"] = {
1281130,
},
["Recoger entrada de chatarra - Óxido"] = {
1281132,
},
["Recoger entrada de chatarra - Océano"] = {
1281133,
},
["Recoger entrada de chatarra - Mostaza"] = {
1281134,
},
["Recoger entrada de chatarra - Verde bosque"] = {
1281135,
},
["Recoger entrada de puente levadizo - Óxido"] = {
1281136,
},
["Recoger entrada de puente levadizo - Nuez moscada"] = {
1281137,
},
["Recoger entrada de puente levadizo - Océano"] = {
1281138,
},
["Recoger entrada de puente levadizo - Mostaza"] = {
1281139,
},
["Recoger entrada de puente levadizo - Verde bosque"] = {
1281140,
},
["Recoger entrada cubierta - Nuez moscada"] = {
1281141,
},
["Recoger entrada cubierta - Óxido"] = {
1281142,
},
["Recoger entrada cubierta - Océano"] = {
1281143,
},
["Recoger entrada cubierta - Mostaza"] = {
1281144,
},
["Recoger entrada cubierta - Verde bosque"] = {
1281145,
},
["Recoger madera del bosque"] = {
1281146,
1281149,
1281152,
},
["Recoger ornamentos"] = {
1281147,
1281150,
1281153,
},
["Recoger piedra"] = {
1281148,
1281151,
1281154,
},
["Recoger chimenea de madera - Violeta"] = {
1281155,
},
["Recoger chimenea de madera - Nuez moscada"] = {
1281156,
},
["Recoger chimenea de madera - Verde bosque"] = {
1281157,
},
["Recoger chimenea de madera - Ciruela"] = {
1281158,
},
["Recoger chimenea de madera - Océano"] = {
1281159,
},
["Recoger chimenea de madera - Ocre"] = {
1281160,
},
["Recoger chimenea antigua alta - Violeta"] = {
1281161,
},
["Recoger chimenea antigua alta - Nuez moscada"] = {
1281162,
},
["Recoger chimenea antigua alta - Verde bosque"] = {
1281163,
},
["Recoger chimenea antigua alta - Ciruela"] = {
1281164,
},
["Recoger chimenea antigua alta - Océano"] = {
1281165,
},
["Recoger chimenea antigua alta - Ocre"] = {
1281166,
},
["Recoger chimenea rústica - Violeta"] = {
1281167,
},
["Recoger chimenea rústica - Nuez moscada"] = {
1281168,
},
["Recoger chimenea rústica - Verde bosque"] = {
1281169,
},
["Recoger chimenea rústica - Ciruela"] = {
1281170,
},
["Recoger chimenea rústica - Océano"] = {
1281171,
},
["Recoger chimenea rústica - Ocre"] = {
1281172,
},
["Recoger chimenea ornamentada - Violeta"] = {
1281173,
},
["Recoger chimenea ornamentada - Nuez moscada"] = {
1281174,
},
["Recoger chimenea ornamentada - Verde bosque"] = {
1281175,
},
["Recoger chimenea ornamentada - Ciruela"] = {
1281176,
},
["Recoger chimenea ornamentada - Océano"] = {
1281177,
},
["Recoger chimenea ornamentada - Ocre"] = {
1281179,
},
["Recoger chimenea antigua baja - Violeta"] = {
1281180,
},
["Recoger chimenea antigua baja - Nuez moscada"] = {
1281181,
},
["Recoger chimenea antigua baja - Verde bosque"] = {
1281182,
},
["Recoger chimenea antigua baja - Ciruela"] = {
1281183,
},
["Recoger chimenea antigua baja - Océano"] = {
1281185,
},
["Recoger chimenea antigua baja - Ocre"] = {
1281186,
},
["Recoger entrada de madera del bosque - Violeta"] = {
1281187,
},
["Recoger entrada de madera del bosque - Nuez moscada"] = {
1281188,
},
["Recoger entrada de madera del bosque - Verde bosque"] = {
1281189,
},
["Recoger entrada de madera del bosque - Ocre"] = {
1281190,
},
["Recoger entrada de madera del bosque - Ciruela"] = {
1281191,
},
["Recoger entrada de madera del bosque - Océano"] = {
1281192,
},
["Recoger entrada ornamentada - Violeta"] = {
1281193,
},
["Recoger entrada ornamentada - Nuez moscada"] = {
1281195,
},
["Recoger entrada ornamentada - Verde bosque"] = {
1281196,
},
["Recoger entrada ornamentada - Ocre"] = {
1281197,
},
["Recoger entrada ornamentada - Ciruela"] = {
1281198,
},
["Recoger entrada ornamentada - Océano"] = {
1281199,
},
["Recoger entrada rústica - Violeta"] = {
1281200,
},
["Recoger entrada rústica - Nuez moscada"] = {
1281201,
},
["Recoger entrada rústica - Verde bosque"] = {
1281202,
},
["Recoger entrada rústica - Ocre"] = {
1281203,
},
["Recoger entrada rústica - Ciruela"] = {
1281204,
},
["Recoger entrada rústica - Oceano"] = {
1281205,
},
["Recoger techo de madera del bosque"] = {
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
["Recoger techo ornamentado"] = {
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
["Recoger techo rústico"] = {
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
["Recoger buhardilla de madera del bosque - Violeta"] = {
1281261,
},
["Recoger buhardilla de madera del bosque - Nuez moscada"] = {
1281262,
},
["Recoger buhardilla de madera del bosque - Verde bosque"] = {
1281263,
},
["Recoger buhardilla de madera del bosque - Ocre"] = {
1281264,
},
["Recoger buhardilla de madera del bosque - Ciruela"] = {
1281265,
},
["Recoger buhardilla de madera del bosque - Océano"] = {
1281266,
},
["Recoger buhardilla antigua"] = {
1281267,
},
["Recoger buhardilla ornamentada - Violeta"] = {
1281268,
},
["Recoger buhardilla ornamentada - Nuez moscada"] = {
1281269,
},
["Recoger buhardilla ornamentada - Verde bosque"] = {
1281270,
},
["Recoger buhardilla ornamentada - Ocre"] = {
1281271,
},
["Recoger buhardilla ornamentada - Ciruela"] = {
1281272,
},
["Recoger buhardilla ornamentada - Océano"] = {
1281273,
},
["Recoger torre de madera del bosque - Violeta"] = {
1281274,
},
["Recoger torre de madera del bosque - Nuez moscada"] = {
1281275,
},
["Recoger torre de madera del bosque - Verde bosque"] = {
1281276,
},
["Recoger torre de madera del bosque - Ocre"] = {
1281277,
},
["Recoger torre de madera del bosque - Ciruela"] = {
1281278,
},
["Recoger torre de madera del bosque - Océano"] = {
1281279,
},
["Recoger torre de madera ornamentada - Violeta"] = {
1281280,
},
["Recoger torre de madera ornamentada - Nuez moscada"] = {
1281281,
},
["Recoger torre de madera ornamentada - Verde bosque"] = {
1281282,
},
["Recoger torre de madera ornamentada - Ocre"] = {
1281283,
},
["Recoger torre de madera ornamentada - Ciruela"] = {
1281284,
},
["Recoger torre de madera ornamentada - Océano"] = {
1281285,
},
["Recoger torre de piedra rústica - Violeta"] = {
1281286,
},
["Recoger torre de piedra rústica - Nuez moscada"] = {
1281287,
},
["Recoger torre de piedra rústica - Verde bosque"] = {
1281288,
},
["Recoger torre de piedra rústica - Ocre"] = {
1281289,
},
["Recoger torre de piedra rústica - Ciruela"] = {
1281290,
},
["Recoger torre de piedra rústica - Océano"] = {
1281291,
},
["Recoger torre de madera rústica - Violeta"] = {
1281292,
},
["Recoger torre de madera rústica - Nuez moscada"] = {
1281293,
},
["Recoger torre de madera rústica - Verde bosque"] = {
1281294,
},
["Sector de Observación"] = {
1281747,
},
["Recoger torre de madera rústica - Ocre"] = {
1281295,
},
["Recoger torre de madera rústica - Ciruela"] = {
1281296,
},
["Recoger torre de madera rústica - Océano"] = {
1281297,
},
["Recoger torre de piedra ornamentada - Violeta"] = {
1281298,
},
["Recoger torre de piedra ornamentada - Nuez moscada"] = {
1281299,
},
["Bramido de Nalorakk"] = {
1281300,
},
["Recoger torre de piedra ornamentada - Verde bosque"] = {
1281301,
},
["Recoger torre de piedra ornamentada - Ocre"] = {
1281302,
},
["Recoger torre de piedra ornamentada - Ciruela"] = {
1281303,
},
["Recoger torre de piedra ornamentada - Océano"] = {
1281304,
},
["Recoger ventana de madera del bosque"] = {
1281305,
},
["Recoger ventana antigua"] = {
1281306,
},
["Recoger ventana arqueada"] = {
1281307,
},
["Recoger ventana con entramado"] = {
1281308,
},
["Recoger ventana ornamentada"] = {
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
["Invocar vitela"] = {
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
["[DNT] Tree B - Present Marker"] = {
1281370,
},
["Sumersión en el Vacío"] = {
1281371,
1281375,
1287837,
},
["Atraer Vacío"] = {
1281379,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["Boss Kill RP Event"] = {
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
["Abismos de pretemporada de Midnight"] = {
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
["Ira del protector"] = {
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
["Dar órdenes al lince"] = {
1281515,
},
["Arma infundida con Vacío"] = {
1281517,
1281760,
},
["Acometida del olvido"] = {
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
["Ataduras de vacioluz"] = {
1281574,
1281580,
},
["Zarpazo de gravedad"] = {
1281582,
},
["Cazaserpientes"] = {
1281600,
},
["Picada relámpago"] = {
1281602,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["Por poco..."] = {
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
["Equipo de anotación encantado"] = {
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
["Nutriendo"] = {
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
["Portal a Feeris"] = {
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
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["Paquete de suministros de aprendiz ávido"] = {
1281792,
},
["Tempestad devastadora"] = {
1281841,
},
["Objetivo pequeño de Frenesí aplastante"] = {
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
["Espuma de plaga"] = {
1281907,
1281910,
1282078,
1295672,
},
["Recordar"] = {
1281915,
},
["Viento tenaz"] = {
1281919,
},
["Antídoto A de Ula'tek"] = {
1281936,
},
["Antídoto B de Ula'tek"] = {
1281938,
},
["Antídoto C de Ula'tek"] = {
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
["Summon Add 06"] = {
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
["Rey Caído Salhadaar"] = {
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
["Néctar de flor reliquia"] = {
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
["Explosión floreciente"] = {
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
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Pause"] = {
1282196,
},
["[DNT] Cancel Clientscene + Abandon Vehicle (No Teleport)"] = {
1282197,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Add Minute"] = {
1282200,
},
["Fuerza en las sombras"] = {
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
["Corte doble"] = {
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
["Inundación de floraluz"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["Familiar eléctrico de Ofi"] = {
1282299,
},
["Invocar al familiar eléctrico de Ofi"] = {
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
["Ayuda de centinelas"] = {
1282344,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
},
["Vorágine implacable"] = {
1282364,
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
["Cosmético - Estado alfa 15% en sigilo"] = {
1282379,
},
["Arrojar panal"] = {
1282388,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["Sangre supurante"] = {
1282427,
1282480,
1282499,
},
["Crea una celda de maná sobrecargada"] = {
1282438,
},
["[DNT] Event Bonus - Random Event Triggered"] = {
1282443,
1282445,
1282446,
},
["Mareo leve"] = {
1282462,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["Colmillos del Altar Serpenteante"] = {
1282487,
1282500,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["Favor de perseverancia"] = {
1282488,
1282490,
},
["Favor de prontitud"] = {
1282491,
1282492,
},
["Favor de prosperidad"] = {
1282493,
1282494,
1286184,
1286218,
},
["Favor de gloria"] = {
1282496,
1282497,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["Toxina doblecolmillo"] = {
1282520,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["Cancelar invis."] = {
1282524,
},
["Cosmético - Interrumpible con llave inglesa"] = {
1282575,
},
["Suicidio fantasmal"] = {
1282578,
},
["Construyendo un lanzahielo"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["Suelta el cañón"] = {
1282586,
},
["Fuentes de locura"] = {
1282613,
1282673,
},
["Invocar cartera"] = {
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
["Contrarreloj"] = {
1282696,
},
["Patrullas"] = {
1282714,
1291109,
},
["Cadáveres maculados"] = {
1282739,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["Núcleo del Vacío ascendente"] = {
1282778,
},
["Forjado por el Vacío ascendente"] = {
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
["Botas de pesca de Gral"] = {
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
["Ráfaga de línea ley"] = {
1282880,
},
["Situaciones del Desafío de estilos"] = {
1282881,
},
["Equipar atuendo de transfiguración del Desafío de estilos"] = {
1282882,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Spawn Spell"] = {
1282884,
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
["Sentarse + Pescar"] = {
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
["Caldero burbujeante"] = {
1285455,
1288466,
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
["Fuente de almas tormentosa"] = {
1282932,
1282934,
1282942,
1282963,
},
["[DNT] Ambush Alert"] = {
1282933,
},
["Aluvión criofilo"] = {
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
["Debilidad acumulada"] = {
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
["Control de acceso"] = {
1282960,
1282961,
1282962,
},
["Orbes propagatormenta"] = {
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
["Ofrendas máximas obtenidas"] = {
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
["Cielos rasgados por líneas ley"] = {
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
["Atadura venenosa"] = {
1283131,
},
["Oleada torrencial"] = {
1283149,
1311644,
},
["Embeber"] = {
1283164,
1284663,
1284669,
1284670,
1284671,
1292137,
1292138,
1292143,
1292197,
1292201,
1292208,
1293172,
1308956,
},
["Combinar fragmentos del Vacío ascendentes"] = {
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
["Suelo nocivo"] = {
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
["Ataca a este"] = {
1283282,
},
["Cohesión espiritual"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["Marea enfurecida"] = {
1283296,
1299530,
},
["Resguardo de polvo de Aln reducido"] = {
1283314,
},
["Controla el santuario"] = {
1283317,
},
["Lluvia de escombros"] = {
1283351,
1283353,
1283355,
1283360,
},
["Carencia de Luz"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["Fragmento de luz consagradora"] = {
1283378,
},
["Sobrecarga de reliquia"] = {
1283381,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["Erupción de maná"] = {
1283396,
1283397,
},
["Rayo desplazador"] = {
1283411,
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
["Fin del juego de Midnight"] = {
1283431,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["Preparación final"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["Velocista de los gnomos"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["¡Así se hace!"] = {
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
["Fe extinta"] = {
1283473,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["Esquife del nexo"] = {
1283519,
},
["Acariciar a cachorro callejero"] = {
1283524,
},
["Campo de minas"] = {
1289671,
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
["Descarga del nexo"] = {
1283538,
},
["Barrera del nexo"] = {
1283539,
1283543,
},
["Crear celda de maná sobrecargada"] = {
1283540,
1289848,
},
["Cargando celda de maná sobrecargada"] = {
1283545,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["Guiar al cachorro"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["Energía agotada"] = {
1283554,
},
["¡Infiltración!"] = {
1283556,
},
["Transportar \"ingrediente\" excéntrico"] = {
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
["Juguete más preferido"] = {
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
["Martillo de la nada ascendente"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["Potenciación de amenaza"] = {
1283720,
},
["Golpe de kapara"] = {
1283722,
},
["Visitar cachorro callejero"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["Teletransporte a Sagrario de Astalor"] = {
1283730,
},
["Elección de trampa de caza de utilería: esfera del Vacío"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["Beneficio de la victoria"] = {
1283753,
},
["Precio de la victoria"] = {
1283754,
},
["Elección de trampa de caza de utilería: trampa de arena"] = {
1283759,
},
["Elección de trampa de caza de utilería: humo y espejos"] = {
1283760,
},
["Elección de trampa de caza de utilería: ruiseñor"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["Transmutar olvido hambriento"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["Estrujando"] = {
1283802,
1287548,
},
["Burbuja de pulmohinchado"] = {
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
["Sujetar al cachorro con una correa"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["Verificación de reinicio"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["Muelehachas"] = {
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
["Estación de chucherías preparada"] = {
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
["Periódico de elemental de tierra emocionado"] = {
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
["Crear grilla"] = {
1283886,
},
["Erupción de rocas"] = {
1283887,
1283889,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["Grilla de mago: Decoración de pared"] = {
1283890,
},
["Roca muy grande"] = {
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
["Use Hotel Back Entrance (DNT)"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["Magia coalescente"] = {
1283942,
},
["Impulso purificador"] = {
1283944,
},
["Abundancia de salud"] = {
1283946,
},
["Magias ágiles"] = {
1283947,
},
["Resiliencia de ritual"] = {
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
["Jefe de la Hueste Devoradora"] = {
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
["Llevar cesta"] = {
1284028,
},
["Pozo enrollaalmas"] = {
1284032,
1285620,
1285623,
1300735,
},
["Ritual enrollaalmas"] = {
1284033,
1288780,
1290407,
},
["Ira desenrollada"] = {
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
["Onda radiactiva"] = {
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
["Pasear al cachorro"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["Nebulosa atrapante"] = {
1284101,
1284104,
1284105,
1284106,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["Ráfaga de posesión"] = {
1284103,
1292055,
1306988,
},
["Golpes de vaciamiento"] = {
1284110,
},
["Un poco hueco"] = {
1284120,
},
["Muy hueco"] = {
1284121,
},
["MUY, muy hueco"] = {
1284122,
},
["Yugo de zarcillo"] = {
1284130,
},
["Crecimiento lento"] = {
1284131,
},
["Cadáveres secos"] = {
1284132,
},
["Antitoxinas"] = {
1284133,
},
["Pergamino otorgado"] = {
1284134,
},
["Interferencia de favor"] = {
1284137,
},
["Trueque de potenciaciones"] = {
1284138,
},
["Protección abrumadora"] = {
1284139,
},
["Tajo devastador"] = {
1284140,
},
["Versatilidad de ritual"] = {
1284141,
},
["Amparo de guardianes"] = {
1284144,
},
["Batalla general"] = {
1284145,
},
["No te metas"] = {
1284146,
},
["Eliminación peligrosa"] = {
1284147,
},
["Magias invertidas"] = {
1284152,
},
["Equilibrio de estandartes"] = {
1284153,
},
["Desprecio por el ejército"] = {
1284154,
},
["Destreza de ritual"] = {
1284155,
},
["Campaña de cordura"] = {
1284159,
},
["Cuidados de cordura"] = {
1284160,
},
["Magias menos opresivas"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["Brechas mágicas"] = {
1284171,
},
["Peligros adicionales"] = {
1284172,
},
["Peligros reducidos"] = {
1284173,
},
["Exploración de tesoros"] = {
1284174,
},
["Lluvia de tesoros"] = {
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
["Aura: Clic en escamas habilitado"] = {
1284187,
},
["Aura: Clic en agallas habilitado"] = {
1284188,
},
["Aura: Clic en perla habilitado"] = {
1284189,
},
["Cóctel hediondo"] = {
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
["Coagulación venenosa"] = {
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
["Arrojar al fuego"] = {
1284304,
},
["Agregar ingredientes"] = {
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
["Preparación de huevo"] = {
1284378,
},
["Crías"] = {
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
["Poder de los amani"] = {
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
["Gotas tóxicas"] = {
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
["Tutorial de núcleo del Vacío nebuloso aceptado"] = {
1284478,
},
["Inyección de veneno de sangre"] = {
1284487,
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
["Llevando baba ponzoñosa"] = {
1284546,
},
["Lanzar baba ponzoñosa"] = {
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
["Muerte de larva"] = {
1284572,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["Hemorrágico"] = {
1284586,
},
["Llevando urna de espíritus"] = {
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
["Lanzar urna de espíritus"] = {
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
["Baba ponzoñosa"] = {
1284651,
},
["Bloodsoaked FX"] = {
1284653,
},
["Huevo petrificado"] = {
1284654,
},
["Arrojar urna de espíritus"] = {
1284657,
},
["Lanzar baba"] = {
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
["Bomba de maná saltarina"] = {
1284714,
1284718,
},
["Charco de maná"] = {
1284715,
},
["Amago magistral"] = {
1284726,
1284730,
},
["Energía de veneno"] = {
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
["Expulsión penumbrosa"] = {
1284785,
1284795,
},
["Expulsión de conflagración"] = {
1284815,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["Matriz de ejecución"] = {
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
["Disparador de aturdimiento en ráfaga"] = {
1284991,
},
["Pesca de Midnight +20"] = {
1284998,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["Esfera del alma liberada"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["Esfera del alma"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["Comenzar Jaina"] = {
1285045,
1285046,
1285048,
1285049,
},
["Invocar vuelo paranormal"] = {
1285050,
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
["Cuorespora de Cienagadumbre"] = {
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
["Peligro de agua"] = {
1285145,
},
["Lanzamiento de cuchillos"] = {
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
["Celeridad postal"] = {
1285160,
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
["Enviando al raptor perdido a casa"] = {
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
["Rompiendo velo"] = {
1285404,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["Llevado por el Vacío"] = {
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
["Cascada cósmica"] = {
1285580,
},
["Collar del Vacío"] = {
1285496,
},
["Mordiscos frenéticos"] = {
1285499,
1286034,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["Paso precipitado"] = {
1285571,
},
["A toda máquina"] = {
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
["Calma helada"] = {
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
["Regresar a forma"] = {
1285609,
1285611,
1315104,
1315106,
},
["Pináculo del nexo"] = {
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
["Bolsa sospechosamente movediza"] = {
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
["Comenzar Tyr"] = {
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
["Carrera potenciada"] = {
1285669,
},
["¡Oculto en una bolsa!"] = {
1285671,
},
["Cancelar ¡Oculto en una bolsa!"] = {
1285673,
},
["Ignición enrollaalmas"] = {
1285681,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["Corrida potenciada"] = {
1285686,
},
["[DNT] Arcane Aura"] = {
1285689,
},
["[DNT] Nexus Charged"] = {
1285690,
},
["Prisa"] = {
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
["Escape reptante"] = {
1285752,
1285759,
},
["Impacto de escape reptante"] = {
1285753,
1285760,
},
["¡Serpientes en fuga!"] = {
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
["Cancelar cámara pin-o-mática"] = {
1285768,
},
["Liberar a las bestias"] = {
1285794,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["Limpieza de juguete"] = {
1285809,
},
["[DNT][Not show]"] = {
1285822,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["Manifestación del pavor"] = {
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
["¡Vuelve a la pista!"] = {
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
["Modo de marco vertical"] = {
1285910,
},
["Fijación inquietante"] = {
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
["Modo de marco cuadrado"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["Comenzar Titanes"] = {
1285927,
1285928,
1285929,
1285930,
},
["Void - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1285932,
},
["Explosión de esquife"] = {
1285966,
1297371,
},
["Invocaciones espectrales"] = {
1285971,
1286136,
},
["Oleada cáustica"] = {
1285985,
},
["Misiles venenosos"] = {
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
["Teletransporte: Tol Dagor O Base de los eremitas"] = {
1286061,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["Mostrar widget"] = {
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
["¡En piedra!"] = {
1286180,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["¡En piedra 2!"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["Iniciar control"] = {
1286228,
},
["Grilletes del Vacío"] = {
1286305,
},
["Agregar a gesta"] = {
1286248,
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
["Activador de detección de fantasmas"] = {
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
["Colmillo oscuro"] = {
1286308,
1286310,
1286324,
1286326,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["Dissolve Delay and Transport"] = {
1286314,
},
["Bastón de grilletes"] = {
1286315,
},
["Llevando bastón de grilletes"] = {
1286317,
},
["Ataduras opresivas"] = {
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
["Cuenta regresiva para salir"] = {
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
["Reacción sanguínea"] = {
1286355,
1291547,
},
["Llevar bastón de veneno"] = {
1286359,
},
["Bastón de veneno"] = {
1286360,
},
["Llevando bastón de veneno"] = {
1286364,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["Reacción ardiente"] = {
1286368,
},
["Goteo de vileza"] = {
1286369,
1286775,
1294652,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["Acceder a los archivos"] = {
1286385,
1286387,
1292074,
},
["Recién medicalizado"] = {
1286395,
1286401,
},
["Llanto de terror"] = {
1308011,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["Evadir relámpagos"] = {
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
["Danzante de relámpagos"] = {
1286434,
},
["Espíritus jocosos"] = {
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
["Enrollaalmas rencoroso"] = {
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
["Falla cavernosa"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["Faltriquera de niebloemblemas de veterano"] = {
1296002,
},
["Ira aqir"] = {
1286619,
},
["División de coágulo"] = {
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
["Bodoque"] = {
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
["Final poseído"] = {
1286662,
1307883,
},
["Monedas ilusorias"] = {
1286664,
},
["Teletransporte a la Puerta occidental exterior"] = {
1286676,
},
["Teletransporte a la Puerta occidental interior"] = {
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
["Recoger banco de peces"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["Pesca de pescador abisal"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["Invocar burbuja abisal"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["Cepo tóxico"] = {
1286728,
1286731,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["La marca del sacrificio"] = {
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
["Ritual infundido de energía arcana"] = {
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
["Tejido tembloroso"] = {
1286794,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["Completo"] = {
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
["Recoger burbuja abisal"] = {
1286822,
},
["Emboscada en manada"] = {
1286825,
},
["Cancelar corcho"] = {
1286826,
1293619,
},
["Ping Fishing Bubble - Despawn"] = {
1286830,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["Tumbaunión"] = {
1286837,
1286840,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["Infestación glacial"] = {
1286853,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["Explosión de cadáver serpentina"] = {
1286849,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["Contorno del equipo"] = {
1286865,
},
["Carro de suministros en peligro"] = {
1286870,
},
["Risa de Jaktu - Evento"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["Bomba penumbrosa"] = {
1286901,
1310881,
},
["Velo del crepúsculo"] = {
1286912,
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
["Agarre de pescador"] = {
1286943,
},
["Nevatrueno"] = {
1286948,
},
["Planeador de esporas"] = {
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
["Marca del señor aojador"] = {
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
["Colocar bastón de veneno"] = {
1287040,
},
["Colocando bastón de veneno"] = {
1287048,
},
["Cultista latente"] = {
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
["Colocar bastón de grilletes"] = {
1287061,
},
["Colocando bastón de grilletes"] = {
1287062,
},
["Avisar a Zul'jarra"] = {
1287064,
},
["Bastón de serpientes"] = {
1287066,
},
["Llevar bastón de grilletes"] = {
1287067,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["Colocando bastón de serpientes"] = {
1287069,
},
["Gracia de los loa"] = {
1287070,
1314938,
},
["Protección adicional"] = {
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
["Llevar bastón de serpientes"] = {
1287098,
1287163,
},
["Barrera elemental"] = {
1287117,
},
["Llenar vida"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["Reacción umbría"] = {
1287145,
1287146,
},
["Llamas turbulentas"] = {
1287147,
1294018,
1294020,
},
["Torbellino de hielo"] = {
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
["Trampa para espíritus"] = {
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
["El corazón de los med'jai"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["Renovación de la serpiente"] = {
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
["Escupitajo nocivo"] = {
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
["Marca de las ascuas"] = {
1287209,
1289240,
1289252,
},
["[DNT] Riding Yak - Summon 2"] = {
1287214,
},
["Cordaje"] = {
1287235,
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
["Muerte instantánea de otro objetivo"] = {
1287274,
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
["Fuerza del Sargeras"] = {
1287291,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["Impulso venenoso"] = {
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
["Fisura de escarcha"] = {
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
["Recarga de aire"] = {
1287404,
1287408,
},
["Medidor de aire - Aumentar 30"] = {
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
["Barrier B3 Monster"] = {
1287415,
},
["Barrier B Monster"] = {
1287416,
1287441,
},
["Barrier C Monster"] = {
1287423,
1287424,
},
["Orbes tocados por el Vacío"] = {
1287425,
},
["Barrier B2  Monster"] = {
1287429,
1287442,
},
["Barrier B3  Monster"] = {
1287432,
},
["Vacío rasgado"] = {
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
["Acelerón aéreo"] = {
1287500,
},
["[DNT] Destroying"] = {
1287501,
},
["Pisotón de huevo"] = {
1287505,
},
["Crear señuelo"] = {
1287507,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["Avance de tumbaunión"] = {
1287558,
1288792,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["Estético: Autodeflagración del Vacío"] = {
1287554,
},
["Runa persistente"] = {
1287555,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["Invocaciones oscuras"] = {
1287562,
},
["Llamado de eclosión"] = {
1287563,
1287567,
1287577,
},
["Imagen residual arcana"] = {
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
["Interrumpir posesión"] = {
1287572,
1287580,
},
["Perturbada"] = {
1287574,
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
["Lanza de ritual perdida"] = {
1287611,
1287703,
},
["Telequinesis pétrea"] = {
1287615,
1287616,
1287636,
1288330,
1288331,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["Esparcir corrosión"] = {
1287641,
1287642,
1287644,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["Desencadenando"] = {
1287647,
1292525,
1292543,
},
["Coloso desatado"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["Inmortalidad furiosa"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["Exhalar muerte"] = {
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
["Boca de dragón acechaabismos"] = {
1287693,
},
["Nombre aleatorio"] = {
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
["Habilidad 1"] = {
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
["Falla desatada"] = {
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
["Inmunidad al aura de germinación de Tindral"] = {
1287784,
},
["Tabla de surf de Bajíos Colmisalobre"] = {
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
["Desenrollarse"] = {
1287805,
},
["[DND] Invis Clone"] = {
1287816,
},
["Carne helada"] = {
1287819,
},
["Marca ritualista"] = {
1287820,
},
["El Sidéreo"] = {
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
["Habilidad 2"] = {
1287853,
},
["Atracción intergaláctica"] = {
1287857,
1287862,
1287871,
},
["Porción de pastel de carne abundante con pan crujiente"] = {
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
["Arreglo de suculentas en flor"] = {
1287877,
},
["Habilidad 3"] = {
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
["Habilidad 4"] = {
1287898,
},
["Mojo'ito"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["Habilidad 5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["Alfombra de piel de lobo"] = {
1287909,
},
["Balacera cósmica"] = {
1287913,
},
["Invocar visitante amani"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["Vencer al Vacío"] = {
1287917,
1287919,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["Temblor en cascada"] = {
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
["Entusiasta de la madera"] = {
1287958,
},
["Curioso"] = {
1287959,
},
["Amante de la naturaleza"] = {
1287960,
},
["Entusiasta botánico"] = {
1287965,
},
["Aficionado a los muebles"] = {
1287971,
},
["Marca de Gral"] = {
1287977,
1288012,
1290337,
},
["Portal a la bóveda"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["Sobrevivir al Espacio Nulo"] = {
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
["Aparición de topo"] = {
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
["Activación de portal del Vacío"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["Lectura de huesos"] = {
1288122,
1288187,
},
["Eco de Ula'tek"] = {
1288125,
1298876,
},
["Ira de Ula'tek"] = {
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
["Carga de salvajismo"] = {
1288190,
},
["Forma familiar de Philippa"] = {
1290351,
},
["Nueva oportunidad"] = {
1288210,
1300040,
},
["Freno aéreo"] = {
1288217,
},
["Woldo's Wartcraft"] = {
1288218,
},
["Pausa aérea"] = {
1288224,
},
["Rocío venenoso"] = {
1288231,
1288236,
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
["Establecer salud entre 25 y 45"] = {
1288258,
},
["Orbe machacador de Mogor"] = {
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
["Cuenco de ensalada con cordero crujiente"] = {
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
["Sidra con kafeína"] = {
1288317,
},
["Cojín encantador"] = {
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
["Murcalipsis de Tormenta de Maná"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["Revestimiento de piel de serpiente"] = {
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
["Interferencia fantasmal"] = {
1288376,
1288377,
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
["Equipamiento"] = {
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
["Genuflexo"] = {
1288473,
},
["Ayuda contractualmente obligatoria de Niby"] = {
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
["Astucia del monje tortollano"] = {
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
["Equitación simple"] = {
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
["Invocar baba ponzoñosa"] = {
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
["Cola para El Baluarte Primigenio"] = {
1288699,
},
["Cola para Cavernas de Infusión"] = {
1288706,
},
["Cola para Furia de la Tormenta"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["Cola para Trabajos desechados"] = {
1288710,
},
["Cola para Furia de gigantes"] = {
1288714,
},
["Cola para La sombra de Neltharion"] = {
1288715,
},
["Cola para El filo del Vacío"] = {
1288716,
},
["Cola para El despertar de la encarnación"] = {
1288717,
},
["Cola para El tejido veridiano"] = {
1288718,
},
["Cola para El destino de Amirdrassil"] = {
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
["Cola para La incursión fundida"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["Aura del exánime"] = {
1288779,
},
["Infusión ponzoñosa"] = {
1288781,
1288782,
1288783,
1288785,
1288786,
1296184,
1305687,
1305688,
1305689,
1307817,
1315065,
1315187,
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
["Ídolo de serpentisca"] = {
1288794,
1288796,
1288797,
1288798,
1313649,
1314550,
1314570,
1314573,
},
["Tótem de los loa polvoriento"] = {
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
["Investigación de fragmento de poder"] = {
1288808,
},
["Bóvedas"] = {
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
["Despejar"] = {
1288868,
},
["Florecimiento micelial"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["Matriz del Vacío galáctico"] = {
1288902,
1296214,
},
["Desafío a desbloquear: Zarcillos"] = {
1288893,
},
["Desafío a desbloquear: Cadáveres maculados"] = {
1288895,
},
["Desafío a desbloquear: Manifestaciones"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["Desafío a desbloquear: Reforzado"] = {
1288912,
},
["Telaraña colgante"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["Desafío a desbloquear: Campanas de alarma mágicas"] = {
1288916,
},
["Desafío a desbloquear: Patrullas"] = {
1288917,
},
["Desafíos para desbloquear: Favores malévolos"] = {
1288918,
},
["Desafío a desbloquear: Ascuas"] = {
1288920,
},
["Telaraña de esquina"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["Cocinando pescado"] = {
1288927,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["Activador de área de rejilla de las sombras"] = {
1288960,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["Araña agotada"] = {
1289038,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["Empaquetando"] = {
1289052,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["Efecto visual de desaparición de pilar"] = {
1289070,
1289071,
},
["Fuente mejorada GENERAL activa"] = {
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
["Velo venenoso"] = {
1289098,
},
["Escupitajo relampagueante"] = {
1289587,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["[UNUSE]Trueno de cielocaída"] = {
1289111,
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
["Potenciación de ritual"] = {
1289234,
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
["Regresa a la Ciudad de Lunargenta"] = {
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
["Agrega efecto visual de desaparición"] = {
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
["Remendando"] = {
1289298,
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
["Lanzamiento de rapirrayas"] = {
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
["Recoger elemento fijo de viviendas: puerta de casa del árbol de jardín frondoso"] = {
1289359,
},
["Recoger elemento fijo de viviendas: techo de casa del árbol de jardín frondoso"] = {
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
["Agitar las profundidades"] = {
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
["A pedido de:"] = {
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
["Donar cera de la comunidad"] = {
1289475,
},
["Recibir cera de la comunidad"] = {
1289476,
},
["Donación de cera recibida recientemente"] = {
1289477,
},
["Donación de cera hecha recientemente"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["¡Dejar en caldero de cera!"] = {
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
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["Seguridad presta"] = {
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
["Pasoánima"] = {
1289558,
1320553,
},
["[DNT] Jump Attack"] = {
1289559,
},
["Teletransporte de ánima"] = {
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
["Emerger de madriguera"] = {
1289585,
},
["Aliento y sangre"] = {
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
["Sostener portavelas con cera"] = {
1289663,
},
["Adorno de perla"] = {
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
["Desgarro espacial"] = {
1324571,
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
["[DNT] Summon Large Rock Object"] = {
1289721,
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
["Arnés de oso de guerra secacorteza"] = {
1289737,
1289799,
},
["Agarre saviaférreo"] = {
1289743,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["Tirada de bonus de arca abundante"] = {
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
["Forma humanoide de batalla"] = {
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
["Recoger Escrito de reyes"] = {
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
["Escolta secreto"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["Rastreador de escolta secreto a distancia"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["Pesadilla eterna"] = {
1289915,
},
["Amani sin reposo"] = {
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
["Llamado de devoción"] = {
1289971,
1291558,
},
["Hedor del llamavides"] = {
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
["Cera muy pegajosa"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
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
["Atrapaalmas"] = {
1290469,
},
["Ayuda de Nalorakk"] = {
1290025,
},
["¡Cera en el portavelas!"] = {
1290027,
},
["Agarre necrótico"] = {
1290032,
},
["Glóbulo de veneno"] = {
1290033,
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
["Advertencia: Fuera de alcance"] = {
1290062,
},
["Black Hole Trigger"] = {
1290069,
},
["Advertencia de cercanía"] = {
1290087,
},
["Libertad espiritual"] = {
1290093,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["De vuelta a tiro óptimo"] = {
1290098,
},
["Proyectil de vómito de serpiente"] = {
1290108,
},
["Malestar estomacal"] = {
1290109,
},
["Dar un bocado"] = {
1290111,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["Ahora toca \"Sonar ambos\""] = {
1290141,
1331085,
},
["Sonar ambos"] = {
1290142,
},
["Seguir avanzando"] = {
1290143,
},
["Corazón repleto de música"] = {
1290148,
1290204,
},
["Esperar a Thromnil"] = {
1290158,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["Dominio de Ula'tek"] = {
1290189,
1290193,
},
["Clímax de haz de evento de Algalon"] = {
1290192,
1290317,
1290402,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["Evento de encender la baliza"] = {
1290206,
},
["Firmeza de la flor de vid"] = {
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
["¡Portavelas lleno!"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["¡Mecha en el portavelas!"] = {
1290238,
},
["¡Cera muy caliente!"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["¡Portavelas no lleno!"] = {
1290246,
},
["¡Portavelas con una mecha caliente!"] = {
1290248,
},
["¡Portavelas frío!"] = {
1290249,
1290305,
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
["Inspeccionando alga"] = {
1290262,
},
["Hay algo malo adentro"] = {
1290266,
},
["Cascabel"] = {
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
["Colgada"] = {
1290353,
1290376,
},
["Alma enrollada"] = {
1292751,
1292760,
1311788,
1313728,
},
["Inspeccionando arbustos"] = {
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
["Extinguir sombra fusionada"] = {
1290397,
},
["Aura de sombra fusionada"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["Material de forja de maná"] = {
1290406,
},
["Aqir en estampida"] = {
1290412,
},
["Aire venenoso"] = {
1290415,
},
["Ayuda de Anduin y Faerin"] = {
1290416,
},
["Una noble velada"] = {
1290417,
},
["Curiosidad de Astalor"] = {
1290418,
},
["Disparar saeta"] = {
1290419,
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
["Recalibrando con cuidado"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["Desenredar mecha"] = {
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
["Oír la conversación"] = {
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
["Rugido reverberante"] = {
1290552,
1290558,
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
["Mordedura doble"] = {
1290570,
1298361,
1299067,
1301065,
},
["Residuo de gomámbar"] = {
1290572,
},
["Desenredando..."] = {
1290580,
},
["¡Desenredada!"] = {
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
["Locura chirriante"] = {
1290611,
},
["Todo listo para bañar cachorros"] = {
1290615,
},
["Silbato de hueso de Minchi"] = {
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
["Medición del campo de camuflaje"] = {
1290653,
},
["Burbujas de veneno"] = {
1290655,
},
["Etiqueta - Fase de búsqueda (con demora)"] = {
1290657,
},
["Invocar criatura alimaña"] = {
1290660,
},
["Sumergir -> Emerger"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["Escupitajo de nidada"] = {
1290666,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["Atadura comprobada"] = {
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
["Iniciar misiones"] = {
1290739,
},
["Portal a Asalto Rayogélido"] = {
1290741,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["Explosión de megatones"] = {
1290775,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["¡Rayo de aprendizaje!"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["¿Dónde está el portavelas?"] = {
1290764,
},
["Portal a Monte Mugamba"] = {
1290765,
},
["Atadura de invisibilidad rota"] = {
1290768,
},
["Portal a Vol'dun"] = {
1290769,
},
["Tomar portavelas de cera"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["Atrapar cachorros"] = {
1290795,
},
["¡Hacer velas!"] = {
1290796,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["Desvío arcano"] = {
1290808,
},
["Armonía espectral de Leona"] = {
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
["Preparación para el vuelo"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["Armonía espectral umbría"] = {
1290886,
1290971,
},
["Destino ineludible"] = {
1290890,
},
["Frío gélido"] = {
1290894,
},
["Baila mientras todos te miran"] = {
1290939,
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
["Proyección de Décimo"] = {
1291025,
},
["Manifestar pergamino ren'dorei"] = {
1291032,
},
["Capítulo 1 del Trecho Azur completado"] = {
1291047,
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
["Colocar el relicario en el altar"] = {
1291079,
},
["Llevando reliquia: Guja llameante"] = {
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
["Fixup [DNT]"] = {
1291122,
},
["Push Flier"] = {
1291123,
},
["Anillos de tormenta"] = {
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
["¡Cierren las escotillas!"] = {
1291158,
},
["¡Lanzamiento de sopa!"] = {
1291159,
1291443,
},
["¡Fuego inminente!"] = {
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
["Atrapaalmas: Expulsión"] = {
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
["Sumersión intermedia"] = {
1291260,
},
["Colocando anclaje de partículas oscuras"] = {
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
["Llevando reliquia: Dagas"] = {
1291272,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["Llevando reliquia: Gran hacha"] = {
1291307,
},
["Llevando reliquia: Lanza"] = {
1291314,
},
["[DNT] Hour of Need"] = {
1291332,
},
["Abrir la falla"] = {
1291333,
1291424,
},
["Al otro lado de la falla"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["Capa veloluz"] = {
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
["Surgimiento venenoso"] = {
1291397,
},
["Arremetida dentada"] = {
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
["Diluvio ácido"] = {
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
["Humo virulento"] = {
1291461,
},
["Disparar rayo"] = {
1291473,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["Apariencia de clon de cachorro"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["Glóbulo de alma"] = {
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
["Rastro de alma nueva"] = {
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
["[DNT] TEST May delete later"] = {
1291592,
},
["Corpse Extender [DNT]"] = {
1291606,
1292033,
},
["Explosión serpentina"] = {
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
["Llevando relicario"] = {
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
["Apariencia de clon de vehículo cachorro"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["¡Soltar el portavelas!"] = {
1291653,
},
["[UNUSE]Catalizador de tormenta"] = {
1291654,
},
["Definir velocidad 2.5"] = {
1291655,
},
["Definir velocidad 10"] = {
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
["Desestabilizar y aturdir"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["Piedra de ritual de caza"] = {
1295897,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["Ojo de serpiente enrollada"] = {
1297385,
},
["Amolito pulido"] = {
1301037,
1301039,
},
["Concentración serpentina"] = {
1291693,
},
["¡Liberar vela!"] = {
1291695,
},
["Llamado del Señor de linaje"] = {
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
["Mirada de gorgona"] = {
1302873,
1303469,
},
["Mordedura de Zul'jan"] = {
1291726,
},
["Alimentar pezlince"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["Ráfaga corrupta"] = {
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
["Inundación de veneno"] = {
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
["Receptáculo de ritual enrollaalmas"] = {
1307599,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["Batacazo poderoso"] = {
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
["¡Vela atascada!"] = {
1291937,
},
["¡Vela completada!"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["Comunicación"] = {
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
["Escupitajo supurante"] = {
1291993,
},
["Cosmetic - Chef Hat - Amani [DNT]"] = {
1291994,
},
["Llamado de la muerte"] = {
1291998,
},
["Veneno supurante"] = {
1292007,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["Rayos viles"] = {
1292018,
},
["[DNT] Reward Treats - 5"] = {
1292026,
},
["[DNT] Reward Treats - 10"] = {
1292027,
},
["Recoger detector"] = {
1292037,
},
["Inventario"] = {
1292038,
1292632,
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
["Impulso corrosivo"] = {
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
["Restos en pena"] = {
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
["Lanzamiento de champiñones"] = {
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
["Chispa de Omnium"] = {
1292113,
},
["Tormenta de tormento"] = {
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
["Regreso devoto"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["Pergaminos tortollanos"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["Poder enfurecido"] = {
1292199,
},
["Golpes atormentadores"] = {
1292202,
1298972,
},
["Petulancia"] = {
1292203,
1298974,
},
["Exposición arcana"] = {
1292204,
1298978,
},
["Heridas serias"] = {
1292205,
1298984,
},
["Eructo de miasma"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["Toque gélido"] = {
1292217,
},
["Tótem del despertar"] = {
1292218,
1295150,
},
["Red micelial"] = {
1292221,
},
["Escudos del Vacío"] = {
1292224,
},
["Grilletes de gravedad"] = {
1293565,
1293843,
},
["Sacrificio arcano"] = {
1292227,
1295987,
},
["Faucevacío"] = {
1292231,
1293947,
1294004,
},
["Ataduras cósmicas"] = {
1292232,
1294036,
1294037,
1294039,
1294040,
},
["Hongomancia"] = {
1292238,
},
["Replicación dimensional"] = {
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
["Recoger el hacha de Shadra'kor"] = {
1292269,
},
["Corrientes de vapor"] = {
1292271,
},
["Horror cósmico"] = {
1292272,
1294643,
},
["Cuásar giratorio"] = {
1292273,
1294681,
},
["Vid espinosa"] = {
1292274,
1297708,
1297711,
1297720,
},
["Cultivo de champrimaverales"] = {
1292275,
1297754,
1297755,
1297756,
},
["Elevadora de veneno"] = {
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
["Burbuja de remanentes"] = {
1292290,
},
["[DNT] Reacting"] = {
1292294,
},
["Caracola bien afilada"] = {
1292299,
1308341,
},
["Tótem de Torga frágil"] = {
1292300,
},
["Adquiere lazo de control mental"] = {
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
["Recoger el bastón de vigilia del águila"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["Recogiendo el brasero de la llama olvidada"] = {
1292347,
},
["Recogiendo la corona de las siete peticiones"] = {
1292351,
},
["Lazo de control mental de devorador"] = {
1292354,
1292355,
},
["Recogiendo los huesos de la orientación"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["Recogiendo la espada del reflejo de Zan'jali"] = {
1292364,
},
["Toc, toc; ¿quién anda ahí?"] = {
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
["Control de devorador"] = {
1292408,
},
["Embestida de la muerte"] = {
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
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
["Impacto de fuego"] = {
1292488,
},
["Pez repugnante"] = {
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
["Aura de brillo caótico"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["Investigar montón maléfico"] = {
1292538,
},
["[DNT] Hex Pile Knock Over"] = {
1292542,
},
["Marcar misión de seguimiento"] = {
1292545,
1294673,
1298241,
1298242,
},
["Ghostly Ritual Circle Area Trigger Visual [DNT]"] = {
1292551,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Crashing Damage"] = {
1292555,
},
["Miasma alteramentes"] = {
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
["Ruptura del control mental"] = {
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
["Ácido por sangre"] = {
1292642,
},
["Vínculo de sacrificio"] = {
1292643,
},
["Protección de los med'jai"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["No importa."] = {
1292658,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["Tirar con fuerza"] = {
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
["Fin aterrador"] = {
1292682,
},
["Incitador de furia"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["Caos encantado"] = {
1292697,
},
["Profession Heartbeat"] = {
1292704,
},
["Llama encantada"] = {
1292740,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["Alma sin descanso"] = {
1292744,
},
["Barrido de escarcha"] = {
1292747,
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
["Llamas escalofriantes"] = {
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
["Estallido de hielo subterráneo"] = {
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["Coraza contraveneno"] = {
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
["Boleadoras con peso"] = {
1292841,
1293095,
1293417,
1293419,
},
["Toxina escarchada"] = {
1292844,
},
["Colocando ancla de enfoque"] = {
1292845,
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
["Ectoralentización"] = {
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
["Portal anclado"] = {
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
["Trampas para el alma"] = {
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
["Lluvia de sssacrificio de Ula'tek"] = {
1293018,
},
["Devorador controlado"] = {
1293019,
},
["Corpse Trap - Visual"] = {
1293026,
},
["Transporte embrujado"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["Aluvión de tormento"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["Serpentormenta"] = {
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
["Detección del Vacío"] = {
1293066,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["Cápsula de remanentes"] = {
1293097,
},
["Activar trampas para el alma"] = {
1293114,
},
["Llevando la espada del reflejo de Zan'jali"] = {
1293120,
},
["Saltación"] = {
1293122,
},
["Cascabel cruento"] = {
1298559,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["Llamada de la tormenta de la serpiente"] = {
1293131,
},
["Vial sanguíneo"] = {
1293135,
1293138,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["Llevando el hacha de Shadra'kor"] = {
1293193,
},
["Llevando el bastón de vigilia del águila"] = {
1293195,
},
["Ataduras del despertar"] = {
1293197,
},
["Llevando el brasero de la llama olvidada"] = {
1293200,
},
["Llevando los huesos de la orientación"] = {
1293201,
},
["Llevando la corona de las siete peticiones"] = {
1293202,
},
["Caída lejana"] = {
1293203,
1293205,
},
["Profundidades atrapantes"] = {
1293212,
1300470,
1300508,
},
["Desentraña el resguardo mágico"] = {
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
["Estandarte de guerra amani andrajoso"] = {
1295770,
},
["Nieveloz"] = {
1293335,
},
["Experimento vil"] = {
1293338,
1293339,
},
["Represalia sin descanso"] = {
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
["Automuerte instantánea - Veneno"] = {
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
["¡Dirige el barco!"] = {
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
["Atraco del ejecutor"] = {
1293457,
},
["Abrir bóveda"] = {
1293463,
},
["Puntapié de repulsión"] = {
1293466,
1293469,
},
["Compañía de Thaze'ala"] = {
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
["Infusión de esencia de hal'hadar"] = {
1293498,
},
["Ka'bubb"] = {
1293503,
1293504,
},
["Expreso de Forjaz"] = {
1293516,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["Procesión"] = {
1293533,
},
["Guarda del hablallamas"] = {
1293534,
},
["Patada de craneobalón"] = {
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
["Habilitador de Marca de muerte"] = {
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
["Llevar canoa reforzada de Colatinta"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["Resaltar Lanzamiento aniquilador"] = {
1293603,
},
["Resaltar Lanzamiento destrozador"] = {
1293610,
},
["Expulsar oscuridad"] = {
1293614,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["Agarrar mecha"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["Frentes falsos"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["Inmunidad rotativa"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["Soplo de vida"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["Escucha otra historia"] = {
1293744,
1293766,
1321550,
1321551,
1321552,
1321553,
1321554,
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
["Golpe de la serpiente"] = {
1293825,
1294982,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["[DNT] Death World"] = {
1293837,
},
["Protegido por la vida"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["Viajero indeseado"] = {
1293854,
},
["Canoa desvencijada"] = {
1293869,
1294083,
},
["Lanzar larva"] = {
1293873,
},
["Charco de potenciación"] = {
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
["Lanza resguardo de rompedor de hechizos"] = {
1293894,
},
["Dificultad"] = {
1293896,
},
["Notificación de elección de jugador"] = {
1293897,
},
["Nivel de mundo: heroico"] = {
1293898,
1295714,
},
["Nivel de mundo: mítico"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["Gemelo natoveneno"] = {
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
["Recompensa de acertijo"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["Agregar veneno a la izquierda"] = {
1293951,
},
["Agregar veneno en el medio"] = {
1293952,
},
["Agregar veneno a la derecha"] = {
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
["Cascada marchita"] = {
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
["Muertes en rituales"] = {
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
["Explosión de procesadores fúngicos"] = {
1294049,
},
["Oleadas en lamento"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
},
["Paso espiritual"] = {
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
["Baraat, el Tirolargo"] = {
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
["Chispa de mareas"] = {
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
["Orden mortal"] = {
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
["Alcance sombrío"] = {
1294279,
},
["Talismán de guía de almas"] = {
1294286,
},
["Canalización de sanación estética"] = {
1294294,
},
["Bilis sanguínea"] = {
1294296,
1294298,
1294306,
1295951,
},
["Colocando la reliquia"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["Óculo del buscador de pulsos"] = {
1296971,
},
["Silbato de hueso de ofidio"] = {
1296890,
},
["Veneno desgarraespíritus"] = {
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
["Visualización de puntaje"] = {
1294424,
},
["Destruye la plataforma central"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["¡Ataca el portavelas!"] = {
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
["Orden epidémica"] = {
1294478,
1294480,
},
["Rastreador de corrupción contenida"] = {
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
["Impulso ardiente"] = {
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
["Siseo perforador"] = {
1294557,
},
["Creación del pergamino curativo"] = {
1294564,
},
["Embate doble"] = {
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
["Ula'entrañas"] = {
1294614,
},
["Monstruosidad atroz"] = {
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
["Oleada ponzoñosa"] = {
1294637,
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
["Hal'hadar atrapado"] = {
1294733,
},
["Criatura atrapada"] = {
1294734,
},
["Jugador atrapado"] = {
1294735,
},
["Desactivada"] = {
1294737,
},
["Desplegable"] = {
1294741,
},
["Viento implacable del rey"] = {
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
["Imbuido de veneno"] = {
1294756,
},
["Frenesí venenoso"] = {
1294762,
1294764,
},
["Generic: Interact"] = {
1294772,
},
["Enjambre estruendoso"] = {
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
["Cascabeleo"] = {
1294849,
1294859,
1294876,
1294920,
},
["Zarpa glacial"] = {
1294851,
1294852,
},
["Provocación humillante"] = {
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
["Creación del pergamino curativo, toma dos"] = {
1294885,
},
["Despertar crepuscular"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["Erradicador de infestación de Ruma"] = {
1295253,
},
["Lanzacaparazones en llamas"] = {
1294908,
},
["Destreza incomparable"] = {
1294905,
},
["Comida recolectada abundante"] = {
1294926,
1297381,
},
["Llama reptante"] = {
1295395,
},
["Réplica incomparable"] = {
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
["Azta'rec Spawn [DNT]"] = {
1294959,
},
["12.1 Delves - TwilightsBlade01 - V04 - T3 Taxi: Anim Replace"] = {
1294960,
},
["Aniquilación quelónica"] = {
1294962,
1294974,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["Tomar baño"] = {
1294985,
},
["Armamentos recuperados"] = {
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
["Cristal agitado"] = {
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
["Infección drenadora"] = {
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
["Exploración olvidada"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["Corte de zarpa"] = {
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
["Vapor inyectado con escarcha"] = {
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
["Vapor del Hambriento del Vacío"] = {
1295256,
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
["Neutralización de veneno"] = {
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
["Proyector de barrera de maná"] = {
1295295,
},
["Amplificador de ola de choque"] = {
1295296,
},
["Pluma de alaespíritu"] = {
1295297,
},
["Craneobalón"] = {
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
["Balón en falta"] = {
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
["Exprimespora"] = {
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
["¡Agarre supremo!"] = {
1295402,
},
["Instinto anormal"] = {
1295403,
},
["Mortipez moteado"] = {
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
["Pez fangoso sulfúrico"] = {
1295407,
1295415,
},
["Devoraestrellas enrollado"] = {
1295408,
1295416,
},
["Dardero sucio"] = {
1295409,
1295417,
},
["Pez globo contaminado"] = {
1295410,
1295418,
},
["Enjambrista de plaga"] = {
1295411,
1295419,
},
["La Isla Serpenteante"] = {
1295420,
},
["Pesca venenosa"] = {
1295421,
1306775,
},
["Pesca de templo"] = {
1295422,
1306779,
},
["Estrella de mar dorada"] = {
1295424,
},
["[DNT] Summon Wick"] = {
1295438,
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
["Transporte de Solsticio de Verano"] = {
1295458,
1296289,
},
["Levantamiento galáctico"] = {
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["Teletransporte a Los Baldíos"] = {
1295466,
1297706,
},
["Acelerante del Vacío"] = {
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
["Calidez"] = {
1295528,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["Cavar raíz marchita"] = {
1295573,
},
["Vapor del hambriento del Vacío"] = {
1295575,
},
["Enfoque de Ula'tek"] = {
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
["Trinchante de Vacío"] = {
1295599,
},
["Bombardeo nebuloso"] = {
1295602,
1295642,
1295646,
1295648,
1295652,
},
["Aferrarse"] = {
1295604,
1295605,
},
["Golpe serpenteante"] = {
1295619,
},
["Exploración del laberinto activa"] = {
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
["Paso distorsionado"] = {
1295631,
1295634,
1295637,
},
["Vendaval fortalecedor"] = {
1295649,
},
["Máscara antifúngica"] = {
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
["Adquirir información"] = {
1295709,
1301248,
},
["Hackeando la consola"] = {
1295712,
},
["Drenaje de 5 minutos"] = {
1295726,
},
["Ningún cobarde"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["Golpe entrópico"] = {
1295748,
},
["Recorrido"] = {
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
["Ola de peste"] = {
1306875,
1312427,
},
["Bendición de uróboros"] = {
1295803,
},
["Llamas chorreantes"] = {
1295806,
},
["Tecnología trasladada"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["Facción de tormentas"] = {
1295827,
},
["Vid elástica estirada"] = {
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
["Soltar vid elástica"] = {
1295853,
},
["Fragmentos desgarradores"] = {
1295854,
},
["Somnolencia de esporas"] = {
1295855,
},
["Agarrando vid elástica"] = {
1295871,
},
["Salva de pirofrío"] = {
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
["Misiva hechicera del magíster"] = {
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
["Ritual apresurado"] = {
1295900,
},
["Ritual maestro"] = {
1295901,
},
["Mapa de estrellas proyectado"] = {
1295915,
1300236,
1303893,
},
["Multiresguardo de Tokka"] = {
1305857,
},
["Descarga prismática"] = {
1295944,
1295946,
},
["Destello de Lindormi"] = {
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
["Muere por mí"] = {
1298270,
},
["Teletransportar a Tormenta del Vacío"] = {
1295992,
1295993,
},
["Orden tóxica"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["Orden para la bestia"] = {
1296000,
},
["Misil de esporas"] = {
1296007,
},
["Capibarrera"] = {
1296032,
},
["Reproducir Legends of Azeroth"] = {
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
["Apagar rocola"] = {
1296044,
1296074,
},
["Armando detonador a distancia"] = {
1296075,
},
["Reproducir The Burning Legion"] = {
1296080,
1296081,
},
["Traslado telemétrico"] = {
1296082,
},
["Protocolo de salva"] = {
1296085,
1296086,
},
["Reproducir Wrath of the Lich King"] = {
1296090,
1296091,
},
["Reproducir The Shattering"] = {
1296096,
1296097,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Periodic"] = {
1296098,
},
["Reproducir Heart of Pandaria"] = {
1296100,
1296101,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Summon"] = {
1296102,
},
["Reproducir A Siege of Worlds"] = {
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
["Reproducir Angelic"] = {
1296122,
1296123,
},
["Reproducir Ghost"] = {
1296125,
1296126,
},
["Plantando detonador a distancia"] = {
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
["Obligar a equipar lanza amani"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["Activar los detonadores"] = {
1296194,
1297375,
},
["Orgullo del soldado"] = {
1296209,
},
["Fiebre necrótica"] = {
1296213,
1296229,
1296230,
1296387,
1296436,
},
["Essscarbar"] = {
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
["Intensificación incansable"] = {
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
["Evasión y oportunidad"] = {
1296237,
},
["Identificar consumibles"] = {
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
["Defensas y evasión de daño"] = {
1296246,
},
["Pala aplastante"] = {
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
["Protocolo antifiltraciones hal'hadar"] = {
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
["Cuchilla segadora"] = {
1296318,
1296366,
1296388,
},
["Veneno despellejador"] = {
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
["Prepárate para evacuar"] = {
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
["Cáscara eruptiva"] = {
1296391,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - level 1"] = {
1296399,
},
["[DNT]Cancel Cast Down Targeting Aura"] = {
1296406,
},
["Baba despellejadora"] = {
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
["Proteína de plantas"] = {
1296450,
},
["Hongo misterioso"] = {
1296454,
1296457,
1296517,
},
["Fijación sin descanso"] = {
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
["Coágulo de veneno neutralizado"] = {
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
["Sopor misterioso"] = {
1296487,
},
["Cáscara resucitada"] = {
1296490,
},
["Potenciación de robo de alma"] = {
1296492,
1296552,
1296587,
},
["Sudario veloluz"] = {
1296516,
},
["Distrito de viviendas"] = {
1296528,
1319119,
1319120,
},
["Portal del nexo"] = {
1296530,
},
["Aguas tormentosas"] = {
1296538,
},
["Egg Clones Despawn"] = {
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
["Ritmo inquebrantable"] = {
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
["Trampas de sangre"] = {
1296727,
},
["¡Cuenta regresiva!"] = {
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
["Acelerón de colmillos"] = {
1296884,
},
["Sombras etéreas"] = {
1296891,
},
["[DNT] Tortollan Trinket Found Text"] = {
1296894,
},
["[DNT] Cosmetic Gear"] = {
1296904,
1296907,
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
["Controlador meteorológico de Canto Tormenta"] = {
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
["¡Poco equipado!"] = {
1297020,
},
["Erupción de veneno purgado"] = {
1297021,
},
["Aplicando traslocador"] = {
1297023,
},
["¡Hambriento!"] = {
1297032,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["Faro de mano veloluz"] = {
1297041,
},
["Encender antorcha de las sombras"] = {
1297043,
},
["Encender antorcha sombría"] = {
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
["Azote de gravedad"] = {
1297116,
1297117,
},
["Almas amani"] = {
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
["Erupción de veneno purgada"] = {
1297215,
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
["Vínculo eterno"] = {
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
["Ojo apresurado"] = {
1297388,
},
["Ojo maestro"] = {
1297389,
},
["Redireccionando energía arcana"] = {
1297390,
},
["Al matadero"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["Seguir ruta de vuelo - Punto del Fundador"] = {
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
["Reflejo arcano"] = {
1297440,
},
["In Founders Point (DNT)"] = {
1297444,
1297452,
},
["Regresar a Reposo"] = {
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
["Infundir con Vacío"] = {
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
["Deceso demorado"] = {
1297618,
},
["Gema de alma ennegrecida"] = {
1297635,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["Formado en escaleras"] = {
1297643,
},
["Defensa unida"] = {
1297644,
1297645,
1297646,
1300175,
},
["Esparcir llamas"] = {
1314061,
},
["Rito de los hash'ey"] = {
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
["¡Al agua!"] = {
1297722,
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
["Teletransporte a Tormenta del Vacío"] = {
1297765,
1297766,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["Abundancia - Misil"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["Despertar guardián de alma"] = {
1297772,
},
["Ruptura repentina"] = {
1297779,
1297780,
1297781,
},
["¡ABUNDANCIA GLORIOSA!"] = {
1297788,
1299207,
},
["Resonancia de los enrollaalmas"] = {
1297789,
1297949,
1297950,
1298033,
1298061,
1298062,
1298063,
},
["Embate vigoroso"] = {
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
["Conocimiento sobre ganchos"] = {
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
["Lanzamiento de gancho veloluz"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["Desplegar planeador de esporas"] = {
1297857,
},
["Cancelar despliegue de planeador de esporas"] = {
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
["Superabundante"] = {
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
["Sangrado mortal"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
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
["Toxina de sapo explosiva"] = {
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
["Veneno coraescarcha"] = {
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
["Invocar Abism-O-bot 8002"] = {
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
["Jan'thrazet, el Colmillo Espiritual"] = {
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["Llevar madera de barricada amani"] = {
1298088,
},
["Prueba: Destrucción de la plataforma principal"] = {
1298096,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["Tripulante del contramaestre Nema"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["10 por ciento de salud"] = {
1298115,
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
["Presencia de élite - Legión Estrella Negra"] = {
1298150,
},
["Presencia de élite - Jinetes de distorsión"] = {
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
["Flauta de heraldo vinculaescama"] = {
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
["Reacción escamosa"] = {
1298228,
},
["Misiones de mundo de Val"] = {
1298232,
},
["Misiones de mundo de Naigtal"] = {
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
["Orden perforadora"] = {
1298249,
},
["Tromba de cristales"] = {
1298267,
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
["Mutilación contagiada"] = {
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
["Salto abrasador"] = {
1298300,
1298301,
},
["[DNT] In Ragewater Springs"] = {
1298328,
},
["Barrera de veneno"] = {
1298372,
},
["Profanación del Altar Serpenteante"] = {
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
["Leer tablilla amani"] = {
1298382,
1303897,
},
["Toxina corrompida"] = {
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
["Rebote 2"] = {
1298524,
},
["[DNT] Beach ball charge 2"] = {
1298525,
},
["Bote chocón"] = {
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
["Hora de un respiro"] = {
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
["Orden de los hash'ey"] = {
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
["Golpe de hidra"] = {
1298675,
1298677,
1298683,
},
["Daño residual"] = {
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
["Flagelo agitado"] = {
1298789,
},
["Pergamino de teletransporte de Ruma"] = {
1298793,
1299297,
},
["Toxina inestable"] = {
1298812,
},
["Carga de Falange"] = {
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
["Erupción corrompida"] = {
1298859,
},
["Bendición de Tok'Jara"] = {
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
["Persuadir para salir"] = {
1298904,
},
["Pedrero"] = {
1298926,
},
["Cascabeleo sincrónico"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["Dundunado"] = {
1298943,
1299019,
},
["Guadaña de cola"] = {
1298949,
},
["Dundunación"] = {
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
["Runa brincosaltos"] = {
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
["Collar de injerto sombrío reconvertido"] = {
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
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Summon"] = {
1299028,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Interact, Missile"] = {
1299029,
},
["Célebre déjenmelo a mí: Azta'rec"] = {
1299041,
1299681,
},
["Baluarte de Ula'tek"] = {
1299043,
},
["Cascabeleo mortal"] = {
1299053,
1299080,
},
["Colisión caótica"] = {
1299077,
1299078,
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
["Decoración de Pepe"] = {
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
["Abundancia - Devolver misil"] = {
1299254,
},
["Guillotina macabra"] = {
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
["Visual Q2"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["Muestra de Solsticio de Verano"] = {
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
["Gol"] = {
1299355,
1299362,
},
["Invocar tesoro en abundancia"] = {
1299386,
1299387,
1299388,
},
["Colmillo de cobra"] = {
1299389,
},
["Llevar báculo"] = {
1299394,
},
["Corte de cobra"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["Reparar resguardo"] = {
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
["Atadura vinculada al entramado"] = {
1299457,
1299458,
1299543,
},
["Contador de sombrillas"] = {
1299459,
},
["Controlador de fase"] = {
1299471,
},
["El jefe recupera vida entre fases"] = {
1299472,
},
["Fase del jefe sin vida"] = {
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
["Simulación del Omnium Caminante del Sol"] = {
1299503,
1300727,
},
["Sentencia ancestral"] = {
1299506,
},
["Fungulino"] = {
1299508,
},
["Supremacía"] = {
1299509,
},
["Faro de hoguera veloluz"] = {
1299514,
},
["Faro de regreso veloluz"] = {
1300188,
1300189,
},
["Corazón ponzoñoso"] = {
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
["Decoración abundante"] = {
1299554,
},
["Suministros abundantes"] = {
1299555,
},
["Gasto vital"] = {
1299572,
},
["Tierras y aguas malditas"] = {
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
["El Abrevadero"] = {
1299690,
},
["Liberar espíritu amani"] = {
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
["Maldición de enrollaalmas"] = {
1303159,
},
["¡Fuerza!"] = {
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
["Favor de la madre"] = {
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
["Teletransportar de regreso desde Recuerdo Maldito"] = {
1299774,
},
["Nubes tóxicas"] = {
1299777,
},
["Desenfreno osuno"] = {
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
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
["Arrojar disco"] = {
1299903,
},
["Fel Secrets: Devourer Spec Chosen"] = {
1299931,
},
["Agresión vindicativa"] = {
1299940,
},
["Inundación tóxica"] = {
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
["Vigilancia de Gal'fon"] = {
1300042,
1300159,
},
["Invocar a Let'aka"] = {
1300056,
},
["Calidez de la presencia de Let'aka"] = {
1300057,
1300160,
},
["Basiliscos de Ula'tek"] = {
1300061,
},
["Gambito en la' sombras"] = {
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
["Astucia de depredador"] = {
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
["Pisotón supurante"] = {
1300166,
},
["Runa vantus: Cienagadumbre"] = {
1300173,
1300174,
},
["RP Chat Bubble"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["Flujo elemental"] = {
1300219,
},
["Sismo subterráneo"] = {
1300227,
1300228,
},
["Florecimiento oscuro"] = {
1300260,
1300261,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["Soltar gran huevo"] = {
1300324,
},
["Fataliescama voraz"] = {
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
["Fuerza de jinete implacable"] = {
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
["Tormenta en cierne'"] = {
1300374,
1300376,
1301993,
1304644,
},
["Vigilante vacío"] = {
1300386,
},
["Demostración"] = {
1300397,
},
["Escupitajo energizado"] = {
1301229,
1301552,
},
["[DNT] Vine Grip Movement Force"] = {
1300421,
},
["Hojas de trincheta"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["Zambullida de esporas"] = {
1300482,
},
["Fango supurante"] = {
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["Caza maliciosa"] = {
1300503,
1308781,
},
["Teletransporte al punto de inicio de la fase 03"] = {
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
["Bendición ofrecida"] = {
1300559,
},
["Misil de bendición"] = {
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
["Castigo sangriento"] = {
1300690,
},
["Bloquear y cargar: Disparo explosivo"] = {
1300701,
},
["Azotasombras"] = {
1300702,
},
["Azote sombrío"] = {
1300708,
},
["Prueba: Eliminar huevos"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["Invocar tesoro amenazante"] = {
1300756,
},
["Marcar tesoro amenazante"] = {
1300757,
},
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
},
["Saltar por unos aros"] = {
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
["Golpe corrompido"] = {
1300803,
},
["[DNT] Open Player Choice"] = {
1300826,
},
["Extinguiendo incienso"] = {
1300836,
},
["Carga del penitente"] = {
1300843,
1300849,
1301141,
},
["Prueba: posiciones de Espirales espectrales"] = {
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
["Logro: Toque mortífero"] = {
1301056,
},
["Invocar veneno de serpiente sólida"] = {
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
["Ocho eclipses"] = {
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
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["Apoteosis profana"] = {
1301295,
1329236,
},
["Congregación ansiaplasma"] = {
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
["Cambio de piel de las sombras"] = {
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
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["Agonía de Sethraliss"] = {
1301245,
1301254,
1301256,
},
["Elegidos de la Luz"] = {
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
["Garras cruentas"] = {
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
["Invocaciones monstruosas"] = {
1301360,
1301363,
1301364,
1301365,
1322493,
},
["Égida amani"] = {
1301376,
1301380,
1301394,
},
["[DNT] Free Miniboss"] = {
1301377,
},
["Tocar los tambores"] = {
1301398,
1315981,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["Mutilahuesos"] = {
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
["Sobrecarga de depósitos malditos"] = {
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
["Comenzar ritual fantasmal"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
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
["Sangrespina maldita"] = {
1301654,
},
["Flor de tranquilidad maldita"] = {
1301655,
},
["Sobrecarga de hierba maldita"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["Eliminación"] = {
1301696,
1310740,
},
["Palabra bendita"] = {
1301732,
1301739,
},
["Aerojos"] = {
1301740,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["Defensa de corazón"] = {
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
["Hacha sanguinaria"] = {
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
["Rescate de mascota"] = {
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
["Pulverización de almas"] = {
1302028,
},
["¡Vengan, amani!"] = {
1302036,
},
["Engendrar nodos"] = {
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
["Espíritu deambulante"] = {
1302081,
},
["Babosón"] = {
1302083,
1302100,
1302280,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["¡Cruac!"] = {
1302099,
},
["|cnIQ4:Núclelo del Vacío nebuloso|h|R"] = {
1302116,
},
["[DNT] Check Totals"] = {
1302125,
},
["[DNT] Cleanse Corruption"] = {
1302126,
},
["¡Tímido!"] = {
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
["¡Tentempiés!"] = {
1302149,
1302150,
1302159,
1302163,
},
["Hash'ey o no hash'ey"] = {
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
["12.1 Delves - Ethereals02 - V04 - Ula'tek Poison Pool, Summoned, Electrified: Spawn [FX]"] = {
1302188,
},
["Colocando cebo de hidra"] = {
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
["Oleada del tormento"] = {
1302287,
1302289,
},
["Absorber a los débiles"] = {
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
["Tejido del Vacío"] = {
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
["Ráfaga estigia"] = {
1302487,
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
["Oscuridad etérea"] = {
1302519,
},
["Protección de ola de espuma de plaga"] = {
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
["Moco virulento"] = {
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
["Bendición de Ula'tek"] = {
1302646,
},
["Abandonar historia"] = {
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
["Fuego rabioso"] = {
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
["Bloqueo de los loa"] = {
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
["Bloqueo de los loa: Halazzi"] = {
1302860,
},
["Bloqueo de los loa: Akil'zon"] = {
1302861,
},
["Bloqueo de los loa: Jan'alai"] = {
1302862,
},
["Bloqueo de los loa: Nalorakk"] = {
1302863,
},
["Fisura empaladora"] = {
1302872,
},
["¡Ve, mula!"] = {
1302879,
},
["Rugido de veneno"] = {
1302884,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["Encender el brasero de Jan'alai"] = {
1302928,
1308381,
},
["Baluarte refulgente"] = {
1302952,
},
["Cuidacontortios"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["Extraer veneno"] = {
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
["Presa: Maldición de la isla"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
},
["Participandi"] = {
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
["Tósigo"] = {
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
["Activación de clase"] = {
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
["¡Esfúmate!"] = {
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
["Runa vantus: Nek'zali, la Enrollaalmas"] = {
1303172,
1303180,
},
["Runa vantus: Centinelas sepultados"] = {
1303173,
1303181,
},
["Runa vantus: Exploradores tortollanos"] = {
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
["La senda de la serpiente"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["Flujo acelerante"] = {
1303284,
},
["Nieblas de ocultamiento"] = {
1303285,
},
["KC: botines"] = {
1303287,
},
["Génesis serpentina"] = {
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
["Estético de prisión del alma"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["Oro abrasador"] = {
1303372,
},
["Baluarte espinoso"] = {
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
["Ventana de construcción: Festín"] = {
1303404,
},
["Defecto: debilitado"] = {
1303410,
},
["Picadura petrificante"] = {
1305163,
},
["De vuelta al inicio"] = {
1303438,
},
["Hoguera acogedora"] = {
1303439,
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
["Exhibición desgraciada"] = {
1303494,
},
["Puñalada brutal"] = {
1303496,
},
["Engendrar paneles"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["Inmune a la repulsión"] = {
1303536,
},
["Champiñones rebotadores"] = {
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
["Muda de piel"] = {
1303601,
1303611,
1306480,
},
["Gancho forjaluz"] = {
1303597,
},
["Red de traslocador de forja de maná"] = {
1303600,
},
["Puentes de portal"] = {
1303602,
},
["Saltafallas"] = {
1303604,
},
["Mercancía de tecnomantes"] = {
1303605,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["Lo mejor de lo salobre"] = {
1303630,
},
["Huevo crece y resplandece"] = {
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
["Empuñar trinchante"] = {
1303828,
},
["Arrojar tierra"] = {
1303831,
},
["Equipo de fuerza: escudo de guardia elfo de sangre"] = {
1303836,
},
["Silla para dormir sentado"] = {
1303845,
},
["Fregar piso (con cepillo y burbujas) (Elfo)"] = {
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
["Vinculación agitada"] = {
1303955,
},
["Explosión de rocas"] = {
1303963,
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
["Regeneración espantosa"] = {
1304498,
1311082,
},
["Punzada de mente"] = {
1304035,
},
["Horrores atroces"] = {
1304044,
1304045,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Energized FX"] = {
1304074,
},
["Pool Visual Aura"] = {
1304115,
},
["Preparando elixir"] = {
1304120,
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
["Repudio sin sangre"] = {
1304378,
},
["Test Phase Transition Intermission 01 -> Stage 02"] = {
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
["Engendrar bloques"] = {
1304621,
1306001,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
},
["Coagulante"] = {
1304656,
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
["Pisotón rezumante"] = {
1304839,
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
["Sumersión de hash'ey"] = {
1304891,
},
["Surgimiento de hash'ey"] = {
1304896,
},
["Poseer urna"] = {
1304919,
},
["Rajavacío"] = {
1304949,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["Espíritu corroído"] = {
1305004,
1310494,
},
["Controlar corrosión"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["Lanzamiento de veneno"] = {
1305068,
1307365,
},
["Vientos espectrales"] = {
1305075,
},
["Maestro de linaje"] = {
1305084,
},
["Corredor de las Bóvedas"] = {
1305107,
},
["Llamado baboso"] = {
1305120,
},
["Brillando con orgullo"] = {
1305147,
},
["Salobre"] = {
1305160,
},
["Bendición enrollada"] = {
1305165,
},
["Golpes terraforjados"] = {
1305215,
},
["Inspiración amani"] = {
1305218,
},
["Golpes tectónicos"] = {
1305223,
},
["Revoltijo estomacal"] = {
1305224,
1305354,
1305378,
1305380,
},
["Golpe tectónico"] = {
1305225,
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
["Regalo de veneno"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["Objetivo de Niños arathi 02"] = {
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
["[DNT]Poison Tornado"] = {
1305406,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["Gracia luminosa"] = {
1305428,
},
["Desterrar la oscuridad"] = {
1305430,
},
["Ritmo envenenado"] = {
1305440,
},
["Alaespíritu de transporte"] = {
1305613,
},
["Disparador de muerte oculto"] = {
1305626,
},
["[DNT] Horizontal Jump Charge Vis"] = {
1305632,
},
["[DNT] Vertical Jump Charge Vis"] = {
1305636,
1305676,
},
["Oleada de espíritus"] = {
1305638,
},
["[DNT]Defeated Marker"] = {
1305652,
},
["Sacos de veneno inestable"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["Destrucción estética"] = {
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
["Teletransporte de asistencia de Rabioso V2"] = {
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
["Engendro ansiaplasma"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["Estandarte de la prole de Ula'tek"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["Gobio supurante"] = {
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
["Platija de muchos ojos"] = {
1305976,
1305987,
},
["Núcleos del Vacío nebulosos"] = {
1305977,
},
["Trompetero de dos cabezas"] = {
1305978,
1305988,
},
["Rape repugnante"] = {
1305979,
1305989,
},
["Letrero de los vuelos"] = {
1305981,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["test proc spell"] = {
1306018,
},
["[DNT] Pathway Visual"] = {
1306066,
},
["Soltar roca"] = {
1306071,
1311720,
1311721,
},
["Estallido de alas salvaje"] = {
1306074,
},
["Implosión aislada"] = {
1309532,
},
["Título: Fiel a la Luz"] = {
1306123,
1307647,
},
["Marcador de eliminación de Levantamiento"] = {
1306130,
},
["Constreñido"] = {
1306132,
},
["Constreñida"] = {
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
["Tragón desastroso"] = {
1306226,
1306227,
1306307,
1306330,
},
["Lanzamiento pútrido"] = {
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
["Veneno tortuoso"] = {
1306298,
1306306,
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
["Destruye los huevos de la plataforma central"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["Detenerse"] = {
1306348,
},
["Reflexión"] = {
1306360,
},
["Poseer cuenco"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["Derramar"] = {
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
["Completaste la misión \"Potencial prismático\""] = {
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
["Maleficio: Dracohalcón"] = {
1306489,
1306491,
1307029,
},
["Recoger guja de maestro de forja amani"] = {
1306496,
},
["Recoger estante de maestro de forja amani"] = {
1306497,
},
["Recoger trucha de Canción Eterna encantada"] = {
1306500,
},
["Recoger disparo de anzuelo enrollado amani"] = {
1306501,
},
["Recoger botella de capitán delicada"] = {
1306502,
},
["Recoger farol de campo de eterlumo"] = {
1306503,
},
["Recoger lapislázuli amani penetrante"] = {
1306504,
},
["Recoger exhibidor de piel de serpiente estirada"] = {
1306509,
},
["Recoger ballena embalsamada"] = {
1306510,
},
["Recoger saco con bandolera tortollano"] = {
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
["Tinte de vivienda púrpura"] = {
1306629,
},
["Fragmento toximaldito"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["Tinte de vivienda negro"] = {
1306642,
},
["Serpiente derrotada"] = {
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
["Llamado de las olas"] = {
1306673,
1306674,
1309613,
},
["Pisotear detector"] = {
1306688,
1310034,
1311983,
},
["Registro de tortollano"] = {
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
["Portal por cerrarse"] = {
1306774,
},
["Carga de salto al punto"] = {
1306782,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["Tinte de vivienda azul"] = {
1306796,
},
["Tinte de vivienda marrón"] = {
1306797,
},
["Tinte de vivienda verde"] = {
1306799,
},
["Tinte de vivienda naranja"] = {
1306801,
},
["Tinte de vivienda rojo"] = {
1306802,
},
["Tinte de vivienda blanco"] = {
1306803,
},
["Tinte de vivienda amarillo"] = {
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
["Vientos de recuperación"] = {
1306823,
},
["Ráfaga emergente"] = {
1306830,
1306831,
},
["Energía del Vacío inestable"] = {
1306843,
},
["Caparazones perforantes"] = {
1306848,
1306849,
1306850,
1306851,
},
["Rayo tóxico"] = {
1306854,
1306855,
},
["Caída devastadora"] = {
1306861,
},
["Poción de retorno venenoso"] = {
1306865,
},
["Infestación del Vacío"] = {
1306869,
1307016,
},
["Pergamino tortollano hecho trizas"] = {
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
["Fin de la fase 2"] = {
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
["Pez pequeño"] = {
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
["Tejedores de redes"] = {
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
["Agrandarse"] = {
1307087,
1307092,
},
["Peso de la codicia"] = {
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
["Celeridad de depredador"] = {
1307141,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["Textos pomposos"] = {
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
["Ataque retributivo"] = {
1307281,
},
["Rayo láser de línea ley"] = {
1307422,
},
["Trigger Jeytha 02"] = {
1307355,
},
["¡QUÍTAMELO!"] = {
1307357,
},
["Solo gritar"] = {
1307360,
},
["Instintos asesinos"] = {
1307361,
},
["Tejido de red"] = {
1307368,
},
["[DNT] Ignited"] = {
1307377,
},
["Cola al corazón de Ula'tek"] = {
1307382,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["Todo pago"] = {
1307424,
},
["Línea ley"] = {
1307428,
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
["Himno de los indestructibles"] = {
1307522,
1307525,
1307528,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["Activar logro"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["Refinar vidrio cristalino |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307462,
},
["Refinar piedra ocasovelada |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307466,
},
["[DNT] Amani Windcaller Crouching"] = {
1307472,
},
["Pisoteador de trueno"] = {
1307476,
},
["[DNT] Spiritwalk Cosmetic Ping"] = {
1307477,
},
["12.1.5 Labyrinth - Breakable - Ice Wall - ZGS"] = {
1307495,
},
["Disección"] = {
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
["Golpes de espíritu"] = {
1307557,
1307563,
1307588,
1307595,
1307596,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["Barrera enrollaalmas"] = {
1307650,
},
["Huevos inquietos"] = {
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
["Hoja de la matriarca de los Caballeros de sangre"] = {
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
["Campo de entrenamiento de Arena"] = {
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
["Cacería venenosa"] = {
1307823,
},
["Desborde de volatilidad"] = {
1307833,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["Misiones de mundo de la Isla Serpenteante"] = {
1307877,
},
["Error de ritual"] = {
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
["Peluche múrloc"] = {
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
["Mención de Abdumati"] = {
1308010,
},
["Piedra de Gral resbaladiza y viscosa"] = {
1308012,
},
["Salmón de medianoche de 50 lb"] = {
1308013,
},
["Vacialetas podrido"] = {
1308014,
},
["Gestación masiva"] = {
1308038,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["Empuje en masa"] = {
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
["Excavadores aqir"] = {
1308083,
},
["Esfera del Vacío"] = {
1308085,
},
["Summon Affixes (DNT)"] = {
1308086,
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
["Malignos enredados"] = {
1308139,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["Conducto onírico"] = {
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
["Despertar a la prole"] = {
1308355,
},
["Obispo sangriento"] = {
1308368,
1322480,
1329151,
},
["Mochila cohete de Pernoxidado perdida entre fases"] = {
1308395,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
1308407,
},
["Cancelar: Propulsor"] = {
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
["El Foso de la Masacre"] = {
1308544,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["Esquirla de fragmento sombrío"] = {
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["Furia desenfrenada"] = {
1308583,
1308711,
},
["Poción de ultratumba líquida"] = {
1308590,
1308594,
},
["Una escarcha antigua"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["Engendrar joyas"] = {
1308613,
},
["Fragmento de eclipse"] = {
1308671,
1308672,
1308673,
1314849,
},
["Buen descanso"] = {
1308719,
},
["Raíces furibundas"] = {
1308737,
1308747,
},
["Inmunidad de jefe de banda: purga efectos de inmunidad"] = {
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
["Familiar de máscara de maleficio llameante"] = {
1308804,
},
["Invocar familiar de máscara de maleficio llameante"] = {
1308805,
},
["Extenuada"] = {
1308827,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["Fin de lluvia de sangre"] = {
1308871,
},
["Puerta nula"] = {
1308872,
1308873,
1308878,
1308879,
},
["Fragmentos nulos"] = {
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
["Familiar de máscara de maleficio congelada"] = {
1308967,
1309122,
},
["Familiar de máscara de maleficio atronadora"] = {
1308968,
},
["Invocar familiar de máscara de maleficio atronadora"] = {
1308972,
},
["Invocar familiar de máscara de maleficio congelada"] = {
1308981,
1309121,
},
["Vientos frígidos de Atal'Utek"] = {
1308984,
},
["Agarre ineludible"] = {
1309006,
1309008,
},
["Baba persuasiva"] = {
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
["Engaste de joyero venenoso"] = {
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
["Embate de sismo"] = {
1309260,
1309264,
},
["Piedra de veneno ascendente"] = {
1309282,
},
["Guardia del comandante"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["Forjado en ponzoña ascendente"] = {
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
["Enjambre tormentoso"] = {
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
["Ahorcar serpiente"] = {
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
["EXP de travesía de laberinto"] = {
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
["Piedras de veneno ascendentes"] = {
1309508,
},
["[DNT] Naga Boss - Entrance Spell 01 - Landing"] = {
1309510,
},
["[DNT] Naga Boss - Entrance Spell 02"] = {
1309516,
},
["Extraño"] = {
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
["Limpieza de peces"] = {
1309656,
},
["Invoca al mutagenitor amenazante - Solo sonido"] = {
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
["Arrodillarse y sujetar antorcha"] = {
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
["Victoria bendita"] = {
1309826,
},
["Base para recuerdos"] = {
1309839,
},
["Saeta mortal"] = {
1309845,
1315058,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["Baila a la vista de todos"] = {
1309902,
1309904,
},
["Evitar el final"] = {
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
["Limpiando derrames de cera"] = {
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
["Perturbar huesos"] = {
1309983,
},
["Elixir de mutación"] = {
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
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
["Teletransportarse al abandonar combate"] = {
1310035,
1310036,
1310037,
1310634,
},
["Teletransportarse cuando el encuentro es exitoso"] = {
1310038,
1310039,
1310040,
},
["[DNT] Necro Fade"] = {
1310065,
},
["Invocar al enjambre"] = {
1310083,
},
["Daakajin Health Trigger"] = {
1310108,
},
["Baluarte Amani del Norte"] = {
1310125,
},
["Bengala de rastreo"] = {
1310127,
1310130,
},
["[DNT] Book Channel"] = {
1310135,
},
["Puesto de Avanzada Amani del Este"] = {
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
["Altar de corrosión"] = {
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
["Transformación de piedra de hogar del nacido en enjambre"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["Recongelación veloz"] = {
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
["Botín de engendro"] = {
1310312,
},
["Las Bóvedas de Atal'Utek"] = {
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
["Zarcillo de horror retorcido"] = {
1310830,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["Establecer como amistoso"] = {
1310432,
},
["Runa vantus: Nymrissa Clamaolas"] = {
1310437,
1310439,
},
["Desengendrar"] = {
1310453,
},
["Desvanecer"] = {
1310455,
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
["Restablecer combate contra Mannoroth"] = {
1310545,
},
["El llamado de los skardyn"] = {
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
["Preparar sangre"] = {
1310665,
},
["Preparar fuego"] = {
1310670,
},
["Preparar sombra"] = {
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
["Carcaj del Equipo Siete Exploradores"] = {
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
["Recoger lágrima de Jan'alai"] = {
1310768,
},
["Llevando una lágrima de Jan'alai"] = {
1310771,
1327707,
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
["Completaste la misión Desbloqueo de piedra de veneno"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["Postre tembloroso"] = {
1310977,
1310978,
},
["Máscara de loa de los osos"] = {
1311005,
},
["Máscara de loa de los linces"] = {
1311006,
},
["Máscara de loa de los dracohalcones"] = {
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
["Clavo filoso"] = {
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
["Invocar altar de abismo"] = {
1311713,
},
["Orbe de la perturbación"] = {
1311726,
},
["Manos desempolvantes"] = {
1311761,
},
["Maldición de cooperación"] = {
1311795,
1311798,
1311800,
},
["Controlador de vínculo de máscara"] = {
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
["Animar carnicero"] = {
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
["Ingresar al modo historia de la banda del Abismo Venenoso"] = {
1311939,
},
["[DNT]Targeting CD"] = {
1311959,
},
["Recoger historia del primer Jefe de Guerra"] = {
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
["Fase 02 completada"] = {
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
["Rugido de alma"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["Cascada de fuego"] = {
1312068,
1312072,
1312073,
1312076,
1312077,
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
["Anular color de barra de maná - Sagrado"] = {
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
["Espadas divinas"] = {
1312383,
},
["Actitud de ataque"] = {
1312389,
},
["Purga de las bóvedas"] = {
1312393,
},
["Escudo imperfecto"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["Sobrecarga de motor"] = {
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
["Teletransportar"] = {
1312470,
1327183,
1327188,
1327191,
1327194,
1327196,
1327198,
},
["Preparar teletransporte"] = {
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
["Cercenado"] = {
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
["Observándote"] = {
1312989,
},
["Visual de roca"] = {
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
["Regreso de Vindicaar"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["Sellado por veneno"] = {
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
["Páramo de la Corte de la Noche"] = {
1313325,
},
["Amparo Umbrío"] = {
1313326,
1318344,
1318345,
},
["Expedición de Estelagris"] = {
1313327,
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
["Arremetida de taladro"] = {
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
["Rollo de tejido de luz decorativo"] = {
1313524,
},
["Lata templeluz resplandeciente"] = {
1313525,
},
["Farol de argunita colgante"] = {
1313526,
},
["Faro de regreso templeluz"] = {
1313527,
},
["Pesadillas ambulantes"] = {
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
["[DNT] Bar Sweep"] = {
1313635,
},
["Garfas de Akil'zon"] = {
1313759,
1313761,
1319080,
1319081,
},
["Peste infecta"] = {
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
["Engendrar bolsa antigua de Keyper"] = {
1313829,
1313830,
},
["Bajo llave"] = {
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
["Quemado hasta las cenizas"] = {
1314283,
},
["[DNT] Dissolving"] = {
1314284,
},
["Conducto de viento espiritual"] = {
1314332,
},
["Cuerda antigua"] = {
1314334,
1314360,
},
["Potenciación maligna"] = {
1314345,
},
["Conducto de tierra espiritual"] = {
1314346,
},
["Conducto de niebla espiritual"] = {
1314353,
},
["Sudario de Halazzi"] = {
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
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
["Agresividad desanclada"] = {
1314745,
1314751,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["Armamento de los loa bendecido"] = {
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
["Conductos de espíritus de los loa"] = {
1314910,
},
["Cámaras del laberinto"] = {
1314915,
},
["Kindo'Jan"] = {
1314916,
1318593,
},
["Enfurecer ensangrentado"] = {
1314932,
},
["Poder de los loa"] = {
1314933,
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
["Pielférrea de osuno"] = {
1315094,
1315096,
},
["Ojo de lince"] = {
1315099,
},
["Golpes de halcón"] = {
1315100,
},
["[DNT] Gloombomb"] = {
1315157,
},
["Consumido por el resentimiento"] = {
1315202,
},
["Glifo de alas de la matriarca"] = {
1315210,
},
["¡Doble salto!"] = {
1315219,
},
["Interrupción de ataques enemigos"] = {
1315220,
},
["Mantener presionado para lanzar hechizos"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["Oculto por la niebla"] = {
1315266,
},
["Frenesí caótico"] = {
1315278,
1315279,
1315293,
},
["Yunque potenciado con ánima"] = {
1315292,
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
["Pergamino ramalunar feérico"] = {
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
["Parrilla de fogata de nómada"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["¡Arrollado!"] = {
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
["Cojín de nómada redondo"] = {
1315445,
},
["Pergamino vulpera cerrado"] = {
1315465,
},
["Forja de acero de nómada"] = {
1315468,
},
["[DNT] Bomb Crate Ping"] = {
1315470,
},
["Deambular"] = {
1315471,
},
["[DNT] Submerge - Emerge Loop"] = {
1315472,
},
["[DNT] Crucible - Void Shrine"] = {
1315477,
1315478,
1315724,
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
["Juicio de almas"] = {
1315721,
},
["Tiempo de reutilización para el intercambio del asiento derecho"] = {
1315743,
},
["Tiempo de reutilización para el intercambio del asiento izquierdo"] = {
1315745,
},
["Muñeca de peluche amada"] = {
1315757,
},
["Salto de araña"] = {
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
["Decreto de Shadra"] = {
1315949,
1316401,
1316411,
1316419,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["Aspecto de Misha"] = {
1316155,
},
["Aspecto de Bufar"] = {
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
["Expositor de alquimia venthyriano"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["Aura de autoridad"] = {
1316390,
},
["Escarcha paralizadora"] = {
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
["Tormenta sagrada"] = {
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
["Aparecen en"] = {
1316603,
1316605,
1316607,
1316608,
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
["Hilos mortales"] = {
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
["Oleada de convicción"] = {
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
["Las garras del imperio"] = {
1319285,
1319287,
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
["Marcar como malo"] = {
1316988,
},
["Drust - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1317014,
},
["Golpe crítico maldito por el veneno"] = {
1317036,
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
["Armamento de los loa venerado"] = {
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
["Fragmento de alma mítica"] = {
1317439,
},
["Lanza de acechador"] = {
1317449,
},
["[DNT] Death Checker"] = {
1317585,
},
["Picacorazones"] = {
1317753,
},
["Justicar déspota"] = {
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
["Todas las minas son mías"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["Senda justiciera"] = {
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
["El Big Bum Bum"] = {
1318122,
},
["[DNT] Void Shrine - On Enter"] = {
1318141,
1318170,
},
["[DNT] Beg - Looping"] = {
1318142,
},
["Palazo explosivo"] = {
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
["Pasajero de la oscuridad"] = {
1318195,
1318197,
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
["Obtener equipo fantasmal"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["Célebre déjenmelo a mí: Kindo'jan"] = {
1318449,
},
["[DNT] Invis Transform + Stun"] = {
1318451,
},
["[DNT] Jump Charge - Forward - Rat Explosion"] = {
1318452,
},
["La arcanista"] = {
1318454,
},
["El proveedor"] = {
1318455,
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
["La anticuaria"] = {
1318564,
},
["El escriba"] = {
1318577,
},
["Égida de los Caballeros de sangre"] = {
1318606,
},
["El jugador murió"] = {
1318717,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["Engendros"] = {
1318749,
1318750,
1318751,
1318752,
},
["Ataque agitado"] = {
1318796,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["Engendro personalizado: rana"] = {
1318812,
1318845,
},
["Cuarto del tesoro de laberinto"] = {
1318816,
1318821,
1318830,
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
["Engendro personalizado: araña"] = {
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
["Flechazo sangriento"] = {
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
["Prueba de llave de arca restaurada"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["Fragmentos de alma de laberinto"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["Cuarto del tesoro de Laberinto"] = {
1319772,
},
["Can de caza"] = {
1319857,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["Llave amani arcaica"] = {
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["Regresar a Tumbapluma"] = {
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
["El mercader"] = {
1320449,
},
["Artesanos de Tumbapluma"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["Fijar enemigos como objetivos"] = {
1320481,
},
["Muerte y resurrección"] = {
1320500,
},
["Experiencia y niveles"] = {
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
["Habilidad definitiva"] = {
1320712,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["Vale de la tribu Amani"] = {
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
["No más lazos"] = {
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
["¡Machaque de Mobog!"] = {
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
["Bruma de sangre"] = {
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
["La oscuridad te envuelve"] = {
1322131,
},
["Grito"] = {
1322315,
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
["Eco de natovendaval"] = {
1323444,
},
["Vinculo de natovendaval"] = {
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
["Runa de potenciación"] = {
1324888,
},
["Runa de masa crítica"] = {
1324904,
1325478,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["Capítulo de Amparo Umbrío"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["Relatos del narrador"] = {
1325221,
1325222,
1325223,
1325224,
},
["Capítulo de Cardoverde"] = {
1325242,
},
["Capítulo de Estelagris"] = {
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
["Recompensa repleta de música"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["Capítulo de Corte de la Noche"] = {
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
["Nevada"] = {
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
["Escuchar otro relato"] = {
1327160,
1327176,
1327189,
1327192,
1327195,
1327197,
},
["[DNT] Hide Object"] = {
1327293,
},
["El destino de Tumbapluma"] = {
1327486,
},
["[DNT] Teleport Finish"] = {
1327643,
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
["Pócima enturbiada"] = {
1328985,
1332154,
1332166,
1332167,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["Recoger guarida almavil"] = {
1329320,
},
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["Miedo a las arañas"] = {
1329771,
},
["Miedo a dientes faltantes"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["Pociones de carga"] = {
1330028,
},
["Mezclas fortificantes"] = {
1330031,
},
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] End Combat Music"] = {
1330089,
},
["Rastreador de conteo de pociones"] = {
1330107,
},
["Defensa motivadora"] = {
1330134,
1330136,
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
["Sangre torrencial"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["Niebla feérica"] = {
1331313,
1331342,
1331371,
1331372,
},
["Libaciones feéricas"] = {
1331344,
},
["Portal a Z5"] = {
1331355,
},
["Protección feérica"] = {
1331361,
},
["Niebla invasiva"] = {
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
["Azote siniestro"] = {
1331562,
1331571,
1331579,
},
["El Proveedor"] = {
1331586,
},
["Vitalidad siniestra"] = {
1331589,
},
["Orbe de enfoque"] = {
1331600,
1331603,
},
["La Arcanista"] = {
1331604,
},
["El Mercader"] = {
1331605,
},
["El Escriba"] = {
1331606,
},
["La Anticuaria"] = {
1331608,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["Embate frenético"] = {
1331731,
1331732,
},
["Potencial liberado"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["Temblores aterradores"] = {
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
["Comunión con el alma del mundo"] = {
1302254,
},
["Destello del alma del mundo"] = {
1302263,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["Conjurar runa de aumento juramareas"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["Agujero en el hielo"] = {
1294446,
},
["Pesca en agujero en el hielo"] = {
1294463,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
