local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Insignia de prontitud de Combatiente verdeante"] = {
419040,
},
["Emblema de Combatiente verdeante"] = {
419041,
},
["Gafas de tela de Combatiente verdeante"] = {
419042,
},
["Gafas de cuero de Combatiente verdeante"] = {
419043,
},
["Gafas de malla de Combatiente verdeante"] = {
419044,
},
["Gafas de placas de Combatiente verdeante"] = {
419045,
},
["Crear chispa de sueños"] = {
419168,
},
["Sedas del culto sin nombre"] = {
419178,
},
["Uniforme de ónice de sangre"] = {
419220,
},
["Arcana del sumo erudito"] = {
419249,
},
["Desgarro del jefe de guerra"] = {
419261,
},
["Luz del León"] = {
419267,
},
["Cronoestasis"] = {
419271,
},
["Cronogolpe"] = {
419290,
},
["Aullavísceras, Poderío del Jefe de Guerra"] = {
419341,
},
["Montura espectral de Eve"] = {
419345,
},
["Talismán de cuidasueños"] = {
419368,
420740,
},
["Dominio del Infinito"] = {
419421,
},
["Fyrn"] = {
419467,
},
["Enredo purificador"] = {
419528,
},
["Consume Infinitea [DNT]"] = {
419543,
},
["Metronógrafo de Melly+++"] = {
419549,
},
["Grrloc grlenorme"] = {
419567,
},
["Sortija incondicional"] = {
419734,
},
["Sello de teúrgo"] = {
419739,
},
["Mini Alaescarcha"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Indumentaria: Atavío de acólito del Infinito"] = {
419820,
},
["Fogata encendida"] = {
419822,
},
["Fragancias de las esporas"] = {
420046,
},
["Medalla de conquista"] = {
471864,
},
["Floración creciente"] = {
420085,
},
["Hielamundos azur"] = {
420097,
},
["[DNT] Secrets - Toast - Found Clue"] = {
420213,
},
["[DNT] Secret Complete"] = {
420215,
},
["Espejo de humildad"] = {
420343,
},
["Vestimentas de renacimiento de Crinceniza"] = {
420359,
},
["Bendición de renacimiento de Crinceniza"] = {
420361,
},
["Exoesqueleto de saronita enredado"] = {
420362,
},
["Armamento de saronita enredado"] = {
420365,
},
["Llamas de blasfemo de Nathreza"] = {
420366,
},
["Gujas de blasfemo de Nathreza"] = {
420367,
},
["Disfraz de vigía poseído"] = {
420368,
},
["Arsenal de vigía poseído"] = {
420369,
},
["Joyas de la llamada atrayente"] = {
420370,
},
["Instrumentos de la llamada atrayente"] = {
420371,
},
["Trofeos de campeón salvaje"] = {
420372,
},
["Agresión de campeón salvaje"] = {
420373,
},
["Piedra de hogar terránea de habitante las profundidades"] = {
420418,
},
["Atavío del magister de batalla"] = {
420520,
},
["Encantamiento del magister de batalla"] = {
420521,
},
["Tótem druídico"] = {
420578,
},
["Escamas del acaparador plateado"] = {
420596,
},
["Tesoro del acaparador plateado"] = {
420597,
},
["Camuflaje de guerrero zancacuerno"] = {
420598,
},
["Preferencia del guerrero zancacuerno"] = {
420599,
},
["Inminencia de ejecutor de Krag'wa"] = {
420600,
},
["Herramientas de ejecutor de Krag'wa"] = {
420601,
},
["Colocar notas de Eadward"] = {
420649,
},
["[DNT]  Prologue Skip Prompt"] = {
420655,
},
["Borrascoso"] = {
420759,
},
["Llenando el cubo"] = {
421030,
},
["Hojas kaldorei de tradicionalista"] = {
421070,
},
["Invocar disco titánico"] = {
421085,
},
["Piedra de hogar de Medivh"] = {
421147,
},
["Trazar el circuito"] = {
421225,
},
["Llave de los titanes de Tyr"] = {
421255,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Maggzito"] = {
421516,
},
["Cervecasco"] = {
421645,
},
["Indumentaria: Adorno de protector kaldorei"] = {
421666,
},
["Grifo de tormenta de arenero"] = {
421692,
},
["Arsenal: alijo de armas cósmicas"] = {
421823,
},
["Regadera encantada"] = {
421843,
},
["Cristal de enfoque de los titanes"] = {
421889,
},
["Llave de bloqueo de los titanes"] = {
421891,
},
["Cubo de energía de los titanes"] = {
421892,
},
["Condensador de los titanes grande"] = {
421894,
},
["Ofrenda de venganza osuna"] = {
421990,
},
["Poner sombrero sigilosamente"] = {
422008,
},
["Iniciador de teleportal"] = {
422059,
},
["Sorbete de aguardiente sin azúcar"] = {
422075,
},
["Esqueje humeante"] = {
422081,
422083,
},
["Belor'relos, invocador del sol"] = {
422141,
},
["Remolino solar"] = {
422146,
},
["Piedra de hogar de la Llama"] = {
422284,
},
["Bandolera de cuchillas retorcidas"] = {
422297,
},
["Hoja hundida"] = {
422303,
},
["Guía de Erden"] = {
422326,
},
["Guía de Lydiara"] = {
422327,
},
["Guía de Shalasar"] = {
422328,
},
["Indumentaria: Atuendo de campeón renegado"] = {
422437,
},
["Rama del anciano atormentado"] = {
422440,
},
["Raíces del anciano atormentado"] = {
422441,
},
["Marca de sello cataclísmico"] = {
422479,
},
["Rinoceronte blindado verdeante"] = {
422486,
},
["Indumentaria: Hologafas con calibración cromática"] = {
422554,
},
["Indumentaria: Matasombras bio-óptico con calibración cromática"] = {
422556,
},
["Indumentaria: Armadura de retina con calibración cromática"] = {
422557,
},
["Indumentaria: Cañones craneales con calibración cromática"] = {
422579,
},
["Indumentaria: Lentes ectoplásmicas con calibración cromática"] = {
422580,
},
["Corazón colérico corrupto"] = {
422652,
},
["Indumentaria: Atuendo de jinete de la tormenta"] = {
422666,
},
["Indumentaria: Atuendo de jinete de la tormenta atronador"] = {
422722,
},
["Combinar restos de elemental"] = {
422739,
},
["Druid Feral 10.2 Class Set 2pc"] = {
422747,
},
["Druid Feral 10.2 Class Set 4pc"] = {
422748,
},
["Ira de llama de las Sombras"] = {
422750,
},
["Champiñón sano"] = {
422840,
},
["Champiñón de maestría"] = {
422842,
},
["Champiñón apresurado"] = {
422843,
},
["Death Knight Blood 10.2 Class Set 2pc"] = {
422850,
},
["Death Knight Blood 10.2 Class Set 4pc"] = {
422851,
},
["Death Knight Frost 10.2 Class Set 2pc"] = {
422852,
},
["Death Knight Frost 10.2 Class Set 4pc"] = {
422853,
},
["Death Knight Unholy 10.2 Class Set 2pc"] = {
422854,
},
["Death Knight Unholy 10.2 Class Set 4pc"] = {
422855,
},
["Demon Hunter Havoc 10.2 Class Set 2pc"] = {
422857,
},
["Distintivo de amistad esmeralda de Pip"] = {
422858,
},
["Demon Hunter Havoc 10.2 Class Set 4pc"] = {
422859,
},
["Demon Hunter Vengeance 10.2 Class Set 2pc"] = {
422860,
},
["Demon Hunter Vengeance 10.2 Class Set 4pc"] = {
422861,
},
["Druid Balance 10.2 Class Set 2pc"] = {
422862,
},
["Druid Balance 10.2 Class Set 4pc"] = {
422863,
},
["Druid Guardian 10.2 Class Set 2pc"] = {
422864,
},
["Druid Guardian 10.2 Class Set 4pc"] = {
422865,
},
["Druid Restoration 10.2 Class Set 2pc"] = {
422866,
},
["Druid Restoration 10.2 Class Set 4pc"] = {
422867,
},
["Evoker Augmentation 10.2 Class Set 2pc"] = {
422868,
},
["Evoker Augmentation 10.2 Class Set 4pc"] = {
422869,
},
["Conjunto de clase de evocador Devastación 10.2 (2 piezas)"] = {
422870,
},
["Conjunto de clase de evocador Devastación del 10.2 (4 piezas)"] = {
422871,
},
["Evoker Preservation 10.2 Class Set 2pc"] = {
422872,
},
["Evoker Preservation 10.2 Class Set 4pc"] = {
422873,
},
["Hunter Beast Mastery 10.2 Class Set 2pc"] = {
422874,
},
["Hunter Beast Mastery 10.2 Class Set 4pc"] = {
422875,
},
["Hunter Survival 10.2 Class Set 2pc"] = {
422878,
},
["Hunter Survival 10.2 Class Set 4pc"] = {
422879,
},
["Mage Arcane 10.2 Class Set 2pc"] = {
422880,
},
["Mage Arcane 10.2 Class Set 4pc"] = {
422881,
},
["Mage Fire 10.2 Class Set 2pc"] = {
422882,
},
["Mage Fire 10.2 Class Set 4pc"] = {
422883,
},
["Mage Frost 10.2 Class Set 2pc"] = {
422884,
},
["Mage Frost 10.2 Class Set 4pc"] = {
422885,
},
["Monk Brewmaster 10.2 Class Set 2pc"] = {
422886,
},
["Monk Brewmaster 10.2 Class Set 4pc"] = {
422887,
},
["Monk Mistweaver 10.2 Class Set 2pc"] = {
422889,
},
["Monk Mistweaver 10.2 Class Set 4pc"] = {
422890,
},
["Monk Windwalker 10.2 Class Set 2pc"] = {
422891,
},
["Monk Windwalker 10.2 Class Set 4pc"] = {
422892,
},
["Paladin Holy 10.2 Class Set 2pc"] = {
422893,
},
["Paladin Holy 10.2 Class Set 4pc"] = {
422894,
},
["Paladin Protection 10.2 Class Set 2pc"] = {
422895,
},
["Paladin Protection 10.2 Class Set 4pc"] = {
422896,
},
["Priest Discipline 10.2 Class Set 2pc"] = {
422899,
},
["Priest Discipline 10.2 Class Set 4pc"] = {
422900,
},
["Priest Holy 10.2 Class Set 2pc"] = {
422901,
},
["Priest Holy 10.2 Class Set 4pc"] = {
422902,
},
["Priest Shadow 10.2 Class Set 2pc"] = {
422903,
},
["Priest Shadow 10.2 Class Set 4pc"] = {
422904,
},
["Rogue Assassination 10.2 Class Set 2pc"] = {
422905,
},
["Rogue Assassination 10.2 Class Set 4pc"] = {
422906,
},
["Rogue Outlaw 10.2 Class Set 2pc"] = {
422907,
},
["Rogue Outlaw 10.2 Class Set 4pc"] = {
422908,
},
["Rogue Subtlety 10.2 Class Set 4pc"] = {
422909,
},
["Rogue Subtlety 10.2 Class Set 2pc"] = {
422910,
},
["Shaman Elemental 10.2 Class Set 2pc"] = {
422911,
},
["Shaman Elemental 10.2 Class Set 4pc"] = {
422912,
},
["Shaman Enhancement 10.2 Class Set 2pc"] = {
422913,
},
["Shaman Enhancement 10.2 Class Set 4pc"] = {
422914,
},
["Shaman Restoration 10.2 Class Set 2pc"] = {
422915,
},
["Shaman Restoration 10.2 Class Set 4pc"] = {
422916,
},
["Warlock Affliction 10.2 Class Set 2pc"] = {
422917,
},
["Warlock Affliction 10.2 Class Set 4pc"] = {
422918,
},
["Warlock Demonology 10.2 Class Set 2pc"] = {
422919,
},
["Warlock Demonology 10.2 Class Set 4pc"] = {
422920,
},
["Warlock Destruction 10.2 Class Set 2pc"] = {
422921,
},
["Warlock Destruction 10.2 Class Set 4pc"] = {
422922,
},
["Warrior Arms 10.2 Class Set 2pc"] = {
422923,
},
["Warrior Arms 10.2 Class Set 4pc"] = {
422924,
},
["Warrior Fury 10.2 Class Set 2pc"] = {
422925,
},
["Warrior Fury 10.2 Class Set 4pc"] = {
422926,
},
["Warrior Protection 10.2 Class Set 2pc"] = {
422927,
},
["Warrior Protection 10.2 Class Set 4pc"] = {
422928,
},
["Huso desovillado de Nymue"] = {
422953,
422956,
},
["Frozenheart's Wrath - 1 [DNT]"] = {
422973,
},
["Cenizas del Ascuaalma"] = {
423021,
},
["Indumentaria: Vestiduras de Amirdrassil"] = {
423067,
},
["Cristal fulgurante"] = {
423074,
},
["Augurio de la Llama primigenia"] = {
423124,
},
["Cristal de dispersión despojado"] = {
423404,
},
["Orbe restaurado"] = {
423408,
},
["Flor de Amirdrassil"] = {
423418,
},
["Susurros de ensueño distantes"] = {
423532,
},
["Susurros de ensueño tangibles"] = {
423537,
},
["Poción de caminar sobre el agua inestable"] = {
423637,
},
["Pepe festivo"] = {
423674,
},
["Recuerdo difuso de Pico Onírico"] = {
423721,
},
["Atrapapicos"] = {
423764,
},
["Conocimiento de las líneas temporales"] = {
423860,
471543,
1229052,
1258529,
},
["Defensores del Pico Amistoso"] = {
423865,
},
["Sueñovenado en flor"] = {
423871,
},
["Sueñovenado tocado por el sol"] = {
423873,
},
["Invocar guardián de la primavera"] = {
423875,
},
["Invocar bastión del invierno"] = {
423876,
},
["Sueñovenado reavivado"] = {
423877,
},
["Marca de Q'onzu"] = {
423878,
},
["Guardián de la primavera"] = {
423880,
},
["Sueñovenado lunar"] = {
423891,
},
["Bastión del invierno"] = {
423902,
},
["Flores del Sueño danzantes"] = {
423905,
},
["Roca favorita de Moragh"] = {
423920,
},
["Pluma verdeante de Ori"] = {
423921,
},
["Colmillo del garranoche enloquecido"] = {
423925,
},
["Runa del umbramelena"] = {
423926,
},
["Pellizco de magia onírica"] = {
423927,
},
["Compartir frondasueño ajada"] = {
423947,
},
["Señor del Fuego vincularrunas"] = {
424009,
},
["Estandarte de celebración gélido"] = {
424022,
},
["Empuñadura de esporas brillantes simbiótica"] = {
424024,
429135,
},
["Semilla del Sueño intemporal"] = {
424029,
},
["Ristra de manjares"] = {
424051,
},
["Sudario de somnobúho"] = {
424056,
},
["Kris ígneo de Fystia"] = {
424073,
},
["Aviones a reacción de Mimiron"] = {
424082,
},
["Fusión de aviones a reacción"] = {
424084,
},
["Indumentaria: Cargas temporales"] = {
424097,
},
["Raíz de fuego"] = {
424105,
},
["Lanza de la espesura"] = {
424213,
},
["Aplicar zumo de fruta"] = {
424219,
},
["Establecer mapa de piedra angular: Trono de las Mareas"] = {
424249,
},
["Abrigo caliente de Henri"] = {
424297,
},
["Llama de las Sombras voraz"] = {
424320,
},
["Tejedor del destino"] = {
443568,
1240695,
},
["Orden desatado"] = {
424385,
},
["Garra Clamaespinas"] = {
424406,
425177,
},
["Sable onírico del anochecer sombrío"] = {
424474,
},
["Sable onírico de la noche invernal"] = {
424476,
},
["Sable onírico del sol de poniente"] = {
424479,
},
["Sable onírico del florecer matutino"] = {
424482,
},
["Anu'relos, Guía de la Llama"] = {
424484,
},
["Paladin Retribution 10.2 Class Set 2pc"] = {
424513,
},
["Bestia lunar sañosa"] = {
424534,
424535,
},
["Draco del Gladiador dracónico"] = {
424539,
},
["Atuendo formal de capitán del cielo"] = {
424542,
},
["Atuendo de mascarada de capitán del cielo"] = {
424544,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Bakar con púas de pelo marrón"] = {
424601,
},
["Taivan"] = {
424607,
},
["[PH] White-Furred Bakar"] = {
424608,
},
["[PH] Yellow-Furred Spiky Bakar"] = {
424610,
},
["[PH] YellowBlack-Furred Bakar"] = {
424611,
},
["Vínculo de ataduraspiral"] = {
424845,
},
["Devorasueños"] = {
424846,
},
["Frondasueño restaurada"] = {
425023,
},
["Pluma de hada de Q'onzu"] = {
425126,
},
["Devolver elemento resuelto"] = {
425135,
},
["Estabilidad despierta"] = {
425248,
},
["Contrato: Celadores Oníricos"] = {
425263,
425305,
425306,
425308,
},
["Draco extravagante floreciente"] = {
425338,
},
["¡Bombomba!"] = {
425347,
},
["Control remoto del S.O.D.I."] = {
425399,
428367,
430206,
430227,
},
["Reptadraco de Gladiador verdeante"] = {
425416,
},
["Sargento Galletita"] = {
425454,
},
["Semilla de rápido crecimiento"] = {
425503,
},
["Presencia enriquecedora"] = {
425579,
},
["Insignia de los Celadores Oníricos"] = {
425586,
425587,
425588,
425590,
429240,
},
["[DNT] First Clue Found"] = {
425635,
},
["[DNT] Second Clue Found"] = {
425636,
},
["[DNT] Third Clue Found"] = {
425637,
},
["¡Bombombas fuera!"] = {
425641,
},
["Cuna de la Naturaleza"] = {
425693,
},
["Botella de luz"] = {
425813,
},
["Esencia incandescente"] = {
425838,
426327,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Aliento del Sueño"] = {
425847,
},
["Runa vantus: Amirdrassil, la Esperanza del Sueño"] = {
425914,
425915,
425916,
425954,
},
["Reptadraco sinuoso: barbilla peluda"] = {
425958,
},
["Draco Ala Abisal de las grutas: mandíbula con pinchos"] = {
425959,
},
["Draco Ala Abisal de las grutas: barbilla con zarcillos"] = {
425961,
},
["Grímpola de Leyenda Verdeante"] = {
425994,
},
["Potenciación de esencia efímera en eco"] = {
425996,
},
["Ensoñito"] = {
426037,
},
["Azulaco"] = {
426060,
},
["Marca del somnobúho durmiente"] = {
426075,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Establecer mapa de piedra angular: Amanecer del Infinito: la Caída de Galakrond"] = {
426122,
},
["Establecer mapa de piedra angular: Amanecer del Infinito: el Ascenso de Murozond"] = {
426123,
},
["Escarabajo natosueño"] = {
426137,
},
["Pezuñasueño"] = {
426148,
},
["Hiedra"] = {
426156,
},
["Memorie"] = {
426168,
},
["Crear fibra de plumas de somnobúho"] = {
426169,
},
["Crear marca del somnobúho durmiente"] = {
426172,
},
["Siestez"] = {
426187,
},
["Ronquidos"] = {
426193,
},
["Chi-Ji, la Grulla Roja"] = {
437072,
437108,
},
["Delirios de grandeza de Arderon"] = {
426288,
},
["Kal'andu"] = {
426319,
},
["Pluma de amigo"] = {
426328,
},
["Yelmo de sueño floreciente"] = {
426332,
426386,
},
["Marca del umbramelena"] = {
426335,
},
["Semillita"] = {
426343,
},
["Marca del sable onírico de mirada aguda"] = {
426354,
},
["Polvoristo"] = {
426355,
},
["Somnolillo"] = {
426357,
},
["Antorcha de cueva de Attica"] = {
443037,
},
["Calcetines festivos"] = {
426377,
},
["Marca del sable onírico perenne"] = {
426426,
},
["Atadura verdeante"] = {
426434,
426552,
},
["Marca del garfasueño azabache"] = {
426439,
},
["[DNT] Conversation Trigger"] = {
426440,
428754,
428755,
428756,
1227057,
},
["Marca de la matriarca garfasueño"] = {
426455,
},
["Marca del garfasueño floreciente"] = {
426457,
},
["Escama del pezbigotes prismático"] = {
426459,
},
["Marca del erizapúas verdeante"] = {
426460,
},
["Muestra de pelaje de erizapúas polinizado"] = {
426462,
},
["Marca del garrasombría margoso"] = {
426465,
},
["Marca del garrasombría nevado"] = {
426473,
},
["Marca del sueñovenado exuberante"] = {
426475,
},
["Marca del sueñovenado áurico"] = {
426476,
427956,
},
["Marca del sueñovenado humeante"] = {
426477,
},
["Pluma del somnobúho llameante"] = {
426478,
},
["Marca del oso rúnico hibernante"] = {
426483,
},
["Garra bendecida por la luna"] = {
426485,
},
["Hociquete"] = {
426539,
},
["Elmer"] = {
426540,
},
["Enebro"] = {
426545,
},
["Hologema de repuesto"] = {
426620,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["Poste para búhos"] = {
426679,
},
["Emblema de celador onírico"] = {
426729,
427475,
428818,
428836,
428839,
428890,
428980,
},
["Cámara prestada"] = {
426767,
},
["Ídolo de serpiente enroscada"] = {
426827,
},
["Bolsa reluciente de blasones de ensueño de draco"] = {
426882,
},
["Nidada centelleante de blasones de ensueño de vermis"] = {
426937,
},
["Ramo veridiscente de blasones de ensueño de Aspecto"] = {
426939,
},
["Garfasueño de primarea"] = {
426955,
},
["Bolsa de blasones de ensueño de draco"] = {
426966,
},
["Garfasueño ocre"] = {
427041,
},
["Garfasueño nevadito"] = {
427043,
},
["Tótem de viento de Roska"] = {
427046,
},
["Oportunista"] = {
427054,
},
["Ankh de la reencarnación"] = {
427064,
443858,
},
["Abrazo de Fyr'alath"] = {
427075,
},
["Ronqui"] = {
427104,
},
["Vinculasueños, telar del gran ciclo"] = {
427110,
},
["Telaraña de sueños"] = {
427113,
},
["Xena, el pezbigotes de grandes dotes"] = {
427125,
},
["Indumentaria: Ropa de abrigo elegante de dragón verde"] = {
427129,
},
["Esencia de pez lunar"] = {
427130,
},
["Esencia de pezsol"] = {
427134,
},
["Piedra de alquimista algariana"] = {
427185,
432421,
},
["Raudal"] = {
427222,
},
["Garfón"] = {
427224,
},
["Rumiantestelar"] = {
427226,
},
["Tótem de tierra de Roska"] = {
427228,
},
["Trinchasueños cruel"] = {
427265,
},
["Collar uroboreal"] = {
427267,
},
["Cama de hojas improvisada"] = {
427288,
},
["Mitzita"] = {
427289,
},
["Indumentaria: Ajuar de zelote Escarlata"] = {
427383,
},
["Faltriquera de blasones de ensueño de vástago"] = {
427431,
},
["Bálsamo refrigerante adaptable"] = {
427434,
},
["Pieltitilo carmesí"] = {
427435,
},
["Nidada de blasones de ensueño de vermis"] = {
427476,
},
["Mammyth"] = {
427546,
},
["Imaginala"] = {
427549,
},
["Tótem de fuego de Roska"] = {
427611,
428525,
},
["Alara'shinu"] = {
427676,
},
["Mini Wrathion"] = {
427682,
},
["Salamatrance"] = {
427724,
},
["Recuerdo despojado"] = {
427731,
},
["Raya de maná buscacorazones"] = {
427777,
},
["Ojos solo para ti"] = {
427779,
},
["Invocar modulador de simulación de citas"] = {
427782,
},
["Combinar los viales"] = {
427813,
},
["Luz lunar fusionada"] = {
427844,
},
["Yelmo despojado"] = {
427849,
},
["Creatravesuras varios de Bayalunar"] = {
427939,
},
["Talismán de Kevo ya Siti"] = {
427968,
},
["Bengala centinela"] = {
427993,
},
["Escarabajo de cobre con joyas"] = {
428005,
},
["Incognitro, la vilcicleta indescifrable"] = {
428013,
},
["Hilo de poder"] = {
428022,
443201,
443211,
443221,
452596,
452604,
452612,
452620,
},
["Marca del garfasueño boreal"] = {
428045,
},
["Marca del garfasueño auroral"] = {
428050,
},
["Escarabajo regio dorado"] = {
428060,
},
["Escarabajo de zafiro con joyas"] = {
428062,
},
["Escarabajo de jade con joyas"] = {
428065,
},
["Motoinfernal odioforjada"] = {
428067,
},
["Mortocicleta de fuego del Vacío"] = {
428068,
},
["Indumentaria: Carga de justicia implacable"] = {
428081,
},
["Indumentaria: Kit de rastreador Vagayermo"] = {
428119,
},
["[DNT] Bomb Credit"] = {
428127,
},
["Omnitormenta"] = {
428181,
},
["Indumentaria: Armadura de placas de rompedracos"] = {
428218,
},
["Indumentaria: Armadura de placas de guardiaescama"] = {
428222,
},
["Indumentaria: Armadura de malla de rompedracos"] = {
428234,
},
["Indumentaria: Armadura de malla de guardiaescama"] = {
428236,
},
["Indumentaria: Armadura de cuero de rompedracos"] = {
428240,
},
["Indumentaria: Armadura de cuero de guardiaescama"] = {
428246,
},
["Indumentaria: Armadura de tela de rompedracos"] = {
428247,
},
["Indumentaria: Armadura de tela de guardiaescama"] = {
428248,
},
["[DNT] Big Relax Kill Credit"] = {
428251,
},
["Arsenal: martillo con pinchos de rompedracos"] = {
428262,
},
["Arsenal: garrote de rompedracos"] = {
428260,
},
["Arsenal: cuchillo de rompedracos"] = {
428264,
},
["Arsenal: guja de guerra de rompedracos"] = {
428265,
},
["Arsenal: hacha de rompedracos"] = {
428270,
},
["Arsenal: escudo de rompedracos"] = {
428272,
},
["Arsenal: arma de asta de rompedracos"] = {
428274,
},
["Arsenal: espada magna de rompedracos"] = {
428275,
},
["Arsenal: báculo de rompedracos"] = {
428277,
},
["Arsenal: mano izquierda de rompedracos"] = {
428286,
},
["Arsenal: varita de rompedracos"] = {
428287,
},
["Arsenal: pistola de rompedracos"] = {
428289,
},
["Arsenal: pistola de guardiaescama"] = {
428301,
},
["Arsenal: varita de guardiaescama"] = {
428302,
},
["Arsenal: mano izquierda de guardiaescama"] = {
428305,
},
["Arsenal: báculo de guardiaescama"] = {
428306,
},
["Arsenal: espada magna de guardiaescama"] = {
428308,
},
["Arsenal: arma de asta de guardiaescama"] = {
428311,
},
["Arsenal: escudo de guardiaescama"] = {
428313,
},
["Arsenal: hacha de guardiaescama"] = {
428315,
},
["Arsenal: guja de guerra de guardiaescama"] = {
428318,
},
["Arsenal: daga de guardiaescama"] = {
428319,
},
["Arsenal: maza de guardiaescama"] = {
428321,
},
["Arsenal: garrote de guardiaescama"] = {
428322,
},
["Arsenal: espada corta de guardiaescama"] = {
428323,
},
["Vela despojada"] = {
428379,
453791,
},
["Venda de corredor temporal"] = {
428448,
},
["Arsenal: martillos de tormenta de jinete de la tormenta"] = {
428460,
},
["Rosa del romance"] = {
428495,
},
["Pluma de la luna roja de humo"] = {
428622,
},
["Revelando los presagios"] = {
428667,
},
["Arsenal: hojas del Templo Susurrante"] = {
428681,
},
["Arrojar somnofruta"] = {
428702,
},
["Indumentaria: Legado de los draenei"] = {
428734,
},
["Ceniza de compañerismo"] = {
428736,
},
["Cuentas de oración divina"] = {
428768,
},
["Caparazón de escarabajo"] = {
428788,
},
["Gigantizador"] = {
428791,
},
["Rosa de la amistad"] = {
428817,
},
["Rosa de la pureza"] = {
428826,
},
["Rosa de la alegría"] = {
428827,
},
["Conexión a tierra"] = {
428854,
443957,
},
["Rosa de la independencia"] = {
428830,
},
["Rosa de los sueños cumplidos"] = {
428831,
},
["Rosa de la tragedia"] = {
428832,
},
["Runa vinculasombras"] = {
429136,
},
["Vitela sófica concentrada"] = {
429137,
},
["Glifo del camaleón lunar"] = {
429149,
},
["El camaleón lunar"] = {
429141,
},
["[DNT] Normal Loot"] = {
429702,
},
["Floritura de Caminante del Sol"] = {
429214,
436465,
},
["Esporas de prontitud"] = {
429225,
},
["Escudo del maestro manitas"] = {
429230,
436466,
},
["Sangre de genosaurio coagulada"] = {
429244,
},
["Búsqueda acuosa"] = {
429257,
},
["Defensa de Xeri'tac"] = {
429267,
},
["Filo del arcanista"] = {
429270,
436459,
},
["Protección anciana"] = {
429271,
},
["Estandarte onírico de los Aspectos"] = {
429364,
},
["Fuego de la victoria"] = {
429410,
436467,
},
["Teele"] = {
429423,
},
["Indumentaria: Legado de los Lanza Negra"] = {
429468,
},
["Gancho de calabacín"] = {
429561,
},
["Zapatos despojados"] = {
429656,
},
["Crear chispa del despertar"] = {
429921,
},
["Amuleto con joyas de Combatiente dracónico"] = {
430055,
},
["Sello con joyas de Combatiente dracónico"] = {
430056,
},
["Máscara resistente de Combatiente dracónico"] = {
430057,
},
["Pechera resistente de Combatiente dracónico"] = {
430058,
},
["Calzas resistentes de Combatiente dracónico"] = {
430059,
},
["Hombreras resistentes de Combatiente dracónico"] = {
430060,
},
["Guantes resistentes de Combatiente dracónico"] = {
430061,
},
["Botas resistentes de Combatiente dracónico"] = {
430062,
},
["Cubremuñecas resistentes de Combatiente dracónico"] = {
430063,
},
["Cinturón resistente de Combatiente dracónico"] = {
430064,
},
["Capucha de adamantita de Combatiente dracónico"] = {
430065,
},
["Malla de anillas de adamantita de Combatiente dracónico"] = {
430066,
},
["Leotardos de adamantita de Combatiente dracónico"] = {
430067,
},
["Cubrehombros de adamantita de Combatiente dracónico"] = {
430068,
},
["Guanteletes de adamantita de Combatiente dracónico"] = {
430069,
},
["Botines de adamantita de Combatiente dracónico"] = {
430070,
},
["Puños de adamantita de Combatiente dracónico"] = {
430071,
},
["Faja de adamantita de Combatiente dracónico"] = {
430072,
},
["Capa de tela salvaje de Combatiente dracónico"] = {
430073,
},
["Guerrera de tela salvaje de Combatiente dracónico"] = {
430074,
},
["Botines de tela salvaje de Combatiente dracónico"] = {
430075,
},
["Guantes de tela salvaje de Combatiente dracónico"] = {
430076,
},
["Caperuza de tela salvaje de Combatiente dracónico"] = {
430077,
},
["Leotardos de tela salvaje de Combatiente dracónico"] = {
430078,
},
["Hombreras de tela salvaje de Combatiente dracónico"] = {
430079,
},
["Fajín de tela salvaje de Combatiente dracónico"] = {
430080,
},
["Braciles de tela salvaje de Combatiente dracónico"] = {
430081,
},
["Guardabrazos de draconio de Combatiente dracónico"] = {
430082,
},
["Coraza de draconio de Combatiente dracónico"] = {
430083,
},
["Guanteletes de draconio de Combatiente dracónico"] = {
430084,
},
["Grebas de draconio de Combatiente dracónico"] = {
430085,
},
["Yelmo de draconio de Combatiente dracónico"] = {
430086,
},
["Espaldares de draconio de Combatiente dracónico"] = {
430087,
},
["Escarpes de draconio de Combatiente dracónico"] = {
430088,
},
["Guardarrenes de draconio de Combatiente dracónico"] = {
430089,
},
["Medallón de Combatiente dracónico"] = {
430090,
},
["Insignia de prontitud de Combatiente dracónico"] = {
430091,
},
["Emblema de Combatiente dracónico"] = {
430092,
},
["Gafas de tela de Combatiente dracónico"] = {
430093,
},
["Gafas de cuero de Combatiente dracónico"] = {
430094,
},
["Gafas de malla de Combatiente dracónico"] = {
430095,
},
["Gafas de placas de Combatiente dracónico"] = {
430096,
},
["Rama de Secacorteza"] = {
430142,
},
["Crear cieno elemental"] = {
430164,
},
["Kit despojado"] = {
430190,
},
["Merodeador gilneano"] = {
430225,
},
["Recuerdos de Gilneas"] = {
430265,
},
["Selección de profundidad"] = {
430308,
},
["Instrucciones para la reparación"] = {
430351,
},
["Barca del amor exquisita"] = {
430488,
},
["Grímpola de Leyenda dracónica"] = {
430508,
},
["Mostrar la Luz"] = {
430551,
},
["Poción de sanación algariana"] = {
431416,
},
["Poción de maná algariana"] = {
431418,
},
["Deleite de morador de cuevas"] = {
431419,
},
["Suero de alma durmiente"] = {
431422,
},
["Jarabe de revelaciones sorprendentes"] = {
431432,
},
["Vial grotesco"] = {
460074,
},
["Poción de concentración inquebrantable"] = {
431914,
},
["Poción de vanguardia"] = {
431925,
},
["Poción templada"] = {
431932,
},
["Poción del guepardo renacido"] = {
431941,
},
["Frasco de agresión templada"] = {
431971,
},
["Frasco de presteza templada"] = {
431972,
},
["Frasco de versatilidad templada"] = {
431973,
},
["Frasco de maestría templada"] = {
431974,
},
["Frasco de caos alquímico"] = {
432021,
},
["Frasco de espíritus clásicos sañoso"] = {
430607,
432403,
},
["Frasco de honor sañoso"] = {
430608,
432430,
},
["Frasco de la bola de demolición sañoso"] = {
430611,
432452,
},
["Frasco de excepciones redentoras"] = {
432473,
},
["Ampolla de ingenio concentrado"] = {
432306,
},
["Ampolla de vista verdadera"] = {
432265,
},
["Ampolla de ambidexteridad mejorada"] = {
432304,
},
["Ampolla de estaciones generosas"] = {
432286,
},
["Cuerno de clamasimas"] = {
430760,
},
["Rifle de tirador de Auebry"] = {
460610,
},
["Cachivache de Exgi"] = {
430801,
},
["Invocar mesa de juego"] = {
430884,
},
["Lanzar pupila de cristal"] = {
430921,
},
["Create Item and Kill Credit [DNT]"] = {
431009,
},
["Barretechos"] = {
431013,
},
["Jugar un comodín"] = {
431019,
},
["Lanzar ráfagas brillantes rosas"] = {
431058,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Conjunto de clase de cazador Puntería 10.2 (2 piezas)"] = {
431168,
},
["Conjunto de clase de cazador Puntería 10.2 (4 piezas)"] = {
431172,
},
["Mención honorífica dracónica"] = {
431284,
},
["Indumentaria: Atavío de sombraflagelo de Señor del Terror"] = {
431325,
},
["Indumentaria: Atavío de venenoflagelo de Señor del Terror"] = {
431326,
},
["Indumentaria: Atuendo de bruja del amor"] = {
431329,
},
["Indumentaria: Atuendo de bruja del cielo"] = {
431330,
},
["Indumentaria: Atuendo de bruja crepuscular"] = {
431331,
},
["Zorro coleguita"] = {
431357,
},
["Zorro estelar volador"] = {
431359,
},
["Merodeador del cielo crepuscular"] = {
431360,
},
["Caminando con cuidado"] = {
431424,
},
["Correa de lince"] = {
431465,
},
["Esfera de maná"] = {
431501,
432730,
432737,
432744,
},
["Tarro despojado"] = {
431553,
},
["Posibilidades infinitas"] = {
431709,
},
["Capa de potencial infinito"] = {
431760,
},
["Nidada de blasones despiertos de vermis"] = {
431789,
},
["Cesta amplia de blasones despiertos de Aspecto"] = {
431857,
},
["Bolsa inquieta de blasones despiertos de draco"] = {
431859,
},
["Nidada vivaz de blasones despiertos de vermis"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["Parasol de seda delicado"] = {
431949,
},
["Rosa de los vientos"] = {
431992,
},
["Parasol de jade delicado"] = {
431994,
},
["Parasol carmesí delicado"] = {
431998,
},
["Parasol de ébano delicado"] = {
432001,
},
["Arsenal: hojas natocielo de Quel'Serrar"] = {
432347,
},
["Saltar hasta la última fase de la gesta"] = {
432350,
},
["Terror incendiario"] = {
432438,
433360,
},
["Alfombra voladora noble"] = {
432455,
},
["Combinar mitades de llave"] = {
432471,
},
["Sarge"] = {
432486,
},
["Hacha abrasadora"] = {
432490,
432752,
432754,
432756,
},
["Disfraz de pato"] = {
432494,
436280,
},
["Frasco de furia manifestada sañoso"] = {
432497,
},
["Abrojos explosivos"] = {
432541,
432759,
432762,
432764,
},
["Fundido a sombra"] = {
432547,
432765,
432766,
432767,
},
["Pavo real azur majestuoso"] = {
432558,
},
["Pavo real de ráfaga solar luminoso"] = {
432562,
},
["Pavo real crepuscular estrellado"] = {
432564,
},
["Forma de sílfide"] = {
432594,
432768,
432769,
432770,
},
["Zancacuerno escamarcilla"] = {
432610,
},
["Manantial congelado"] = {
432775,
},
["Nelle"] = {
432844,
},
["Preparar caldera de frascos algariana"] = {
432877,
432878,
432879,
},
["Bichi"] = {
432888,
},
["Grimorio del observador antiguo"] = {
432954,
},
["Algo no encaja"] = {
433648,
},
["Grimorio del tirano vil"] = {
433076,
},
["Grimorio del tirano sanguinario"] = {
433077,
},
["Fragmentación misteriosa"] = {
433080,
},
["Grimorio del tirano bruto vil"] = {
433081,
},
["Grimorio del tirano caminante abisal"] = {
433083,
},
["Patito precioso"] = {
433085,
},
["Abejatriz"] = {
433098,
},
["Pútrido"] = {
433649,
},
["A cada pez le llega su vez"] = {
433650,
},
["Mena despojada"] = {
433179,
},
["Carta de Hearthstone: Cruzada Escarlata"] = {
433197,
},
["Carta de Hearthstone: Palabra de Sombras: ruina"] = {
433202,
},
["Tortuga de batalla azul salvaje"] = {
433281,
},
["Preparar caldera de pociones algariana"] = {
433292,
433293,
433294,
},
["Carta de Hearthstone: Yeti Viento Gélido"] = {
433298,
},
["Carta de Hearthstone: Gato callejero"] = {
433299,
},
["Carta de Hearthstone: Cuidadora de arboleda"] = {
433300,
},
["Carta de Hearthstone: Abominación"] = {
433302,
},
["Carta de Hearthstone: Gólem Arcano"] = {
433303,
},
["Carta de Hearthstone: Anciano del Conocimiento"] = {
433304,
},
["Carta de Hearthstone: Hogger"] = {
433305,
},
["Carta de Hearthstone: Barón Geddon"] = {
433306,
},
["Carta de Hearthstone: Bendición de reyes"] = {
433307,
},
["Carta de Hearthstone: Misiles Arcanos"] = {
433309,
},
["Carta de Hearthstone: Deflagración Arcana"] = {
433310,
},
["Carta de Hearthstone: Disparo Arcano"] = {
433311,
},
["Carta de Hearthstone: Piroexplosión"] = {
433312,
},
["Carta de Hearthstone: Ventisca"] = {
433313,
},
["Carta de Hearthstone: Rectitud"] = {
433314,
},
["Carta de Hearthstone: Preparación"] = {
433315,
},
["Carta de Hearthstone: Demosaurio cargado"] = {
433316,
},
["Carta de Hearthstone: ¡BAILA, INSECTO!"] = {
433317,
},
["Indumentaria: Colección lavanda de juerguista primaveral"] = {
433352,
},
["Grimorio del observador maldito"] = {
433451,
},
["Grimorio del observador fervoroso"] = {
433452,
},
["Grimorio del observador atiborrado de maná"] = {
433456,
},
["Grimorio del observador temible"] = {
433467,
},
["Grimorio del observador apestado"] = {
433468,
},
["Grimorio del observador susurrante"] = {
433469,
},
["Decor Item Test"] = {
433476,
},
["Antorcha despojada"] = {
433500,
436338,
440810,
},
["Grimorio del miradaoscura de Xoroth"] = {
433532,
},
["Grimorio del miradaoscura de Eredath"] = {
433533,
},
["Grimorio del miradaoscura abisal"] = {
433534,
},
["Grimorio del miradaoscura moldeafallas"] = {
433535,
},
["Carta de Hearthstone: Cairne Pezuña de Sangre"] = {
433543,
},
["Cristalización"] = {
453250,
},
["¡Salpicado!"] = {
433651,
},
["Hilo de golpe crítico"] = {
433609,
443197,
443207,
443216,
452599,
452607,
452615,
463469,
},
["Hilo de celeridad"] = {
433610,
443195,
443205,
443214,
452593,
452601,
452609,
452617,
},
["Hilo de parasitar"] = {
433611,
443194,
443204,
443213,
452594,
452602,
452610,
452618,
},
["Hilo de maestría"] = {
433612,
443193,
443202,
443212,
452595,
452603,
452611,
452619,
},
["Hilo de velocidad"] = {
433613,
443200,
443210,
443220,
452623,
452624,
452625,
452626,
},
["Hilo de aguante"] = {
433614,
443199,
443209,
443218,
452597,
452605,
452613,
452621,
},
["Hilo de versatilidad"] = {
433615,
443198,
443208,
443217,
452598,
452606,
452614,
452622,
},
["Indumentaria: Vestimentas lavanda de juerguista primaveral"] = {
433644,
},
["Tesoro despojado"] = {
433659,
436108,
436238,
436250,
},
["Tótem de agua de Roska"] = {
433676,
},
["Lanzador de gravedad gnómico"] = {
433793,
},
["Bolsa de blasones despiertos de draco"] = {
433790,
},
["Reese"] = {
433791,
},
["Faltriquera de blasones despiertos de vástago"] = {
433800,
},
["Hap'he"] = {
433802,
},
["TEMP [DNT]"] = {
1217174,
},
["Indumentaria: Equipo de la general forestal oscura"] = {
433822,
},
["[DNT] Get Thread"] = {
433916,
},
["Un cáliz dracónico pequeño"] = {
433944,
},
["Aplicar cataplasma"] = {
433951,
434045,
},
["Un sombrero de expedicionario pequeño"] = {
433972,
},
["Un gorro orejero pequeño"] = {
433975,
},
["Carta de Hearthstone: Mano de protección"] = {
434088,
},
["Tiempo embotellado"] = {
434134,
},
["Tentempiés de loro"] = {
434146,
},
["Pedidos"] = {
434156,
},
["Caramelo dracónido antiguo"] = {
434173,
},
["Muñeco de nieve extraño"] = {
434228,
},
["Rinoceronte blindado infinito"] = {
434462,
},
["Garfasueño sañoso"] = {
434470,
434477,
},
["Ámbar sólido"] = {
434536,
},
["Trampas de acero"] = {
434598,
434679,
434681,
434684,
},
["Bomba de fuego antihongos"] = {
434736,
},
["TBD Earthen DPS Trinket effect"] = {
434764,
},
["Saltito"] = {
434792,
},
["Bomba estrella"] = {
434880,
435030,
435032,
435034,
},
["Objeto de prueba A"] = {
434886,
434891,
},
["Objeto de prueba B"] = {
434887,
434893,
},
["Sombrero de fumigador"] = {
434916,
},
["[DNT] Hold"] = {
474099,
},
["Vial de aceite esencial"] = {
435035,
435055,
},
["Disco dorado"] = {
435044,
},
["Quemanieblas mogu"] = {
435082,
},
["Surfista del cielo"] = {
435084,
},
["Corcel del viento gallardo"] = {
435103,
},
["Corcel del viento del bosque"] = {
435107,
},
["Corcel del viento de tormenta"] = {
435108,
},
["Surfista emplumado"] = {
435109,
},
["Quilen de mármol"] = {
435118,
},
["Grulla de montar lujosa"] = {
435124,
},
["Grulla de montar tropical"] = {
435125,
},
["Grulla de montar plateada"] = {
435126,
},
["Grulla de montar rosada"] = {
435127,
},
["Grulla de montar pálida"] = {
435128,
},
["Cabra de montar de las nieves"] = {
435131,
},
["Cabrita de montar roja"] = {
435133,
},
["Vociferador de cielos sangriento"] = {
435145,
},
["Pterrorala nocturno"] = {
435146,
},
["Pterrordáctilo de jade"] = {
435147,
},
["Gigante cobalto"] = {
435149,
},
["Gigante férreo vil"] = {
435150,
},
["Tigre de montar del Shadopan púrpura"] = {
435153,
},
["Mushan caminarríos"] = {
435160,
},
["Bestia mushan pellejopálido"] = {
435161,
},
["Luz cristalizada"] = {
435228,
},
["Blasfemita perspicaz"] = {
435230,
},
["Desatar vientofrey"] = {
435273,
435773,
},
["Indumentaria: Carga de justicia implacable resplandeciente"] = {
435299,
},
["Indumentaria: Carga de justicia implacable de luz de luna"] = {
435300,
},
["Blasfemita culminante"] = {
435318,
},
["Blasfemita esquiva"] = {
435319,
},
["Sangrita duradera"] = {
435320,
},
["Sangrita cognitiva"] = {
435321,
},
["Sangrita decidida"] = {
435322,
},
["Arena de cueva tamizada"] = {
435329,
},
["Cristal de energía ominoso"] = {
435330,
},
["Lente de enfoque elemental"] = {
435331,
461177,
},
["Piedra nula prismática"] = {
435332,
435992,
},
["Luz estelar capturada"] = {
435333,
460521,
},
["Engarce de joyero magnífico"] = {
435334,
438737,
},
["Plantar semilla de Khaz Algar"] = {
435343,
},
["Lentes de aumento extravagantes"] = {
435372,
},
["Cristal de encantador"] = {
435374,
},
["Inspector de fuente de forjador"] = {
435376,
},
["Lentes de novelista"] = {
435378,
},
["Anillo de vinculación"] = {
435382,
},
["Guardapelo de gema fracturada"] = {
435383,
},
["Sello de competidor algariano"] = {
435386,
},
["Amuleto de competidor algariano"] = {
435387,
},
["Iris de embellecimiento"] = {
435391,
435608,
},
["Blasfemia cúbica"] = {
435392,
},
["Flauta de amigo fúngico"] = {
435479,
},
["Tejido de anillas sedoso"] = {
435482,
},
["Suero de placer desenfrenado"] = {
438592,
},
["Brebaje: beso de la muerte"] = {
435493,
},
["Cuchillo de ritual vinculasombras"] = {
435502,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Original"] = {
435574,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Purple"] = {
435575,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Red"] = {
435576,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Blue"] = {
435577,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Green"] = {
435578,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Red"] = {
435580,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - Blue"] = {
435581,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - Original"] = {
435582,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - White"] = {
435587,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Green"] = {
435589,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Purple"] = {
435590,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Red"] = {
435591,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Blue"] = {
435592,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Green"] = {
435593,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Red"] = {
435594,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Blue"] = {
435595,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Original"] = {
435596,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Purple"] = {
435597,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Green"] = {
435598,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Red"] = {
435599,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Tan"] = {
435600,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Blue"] = {
435601,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Dark"] = {
435602,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Original"] = {
435603,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Discipline"] = {
435604,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Shadow"] = {
435605,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Holy"] = {
435606,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Green"] = {
435612,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Purple"] = {
435613,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Red"] = {
435614,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Brown"] = {
435616,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Purple"] = {
435617,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Grey"] = {
435618,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Gold"] = {
435619,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Red"] = {
435621,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Blue"] = {
435623,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Black"] = {
435624,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Blue"] = {
435625,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Yellow"] = {
435626,
},
["Ensemble: 5.0 - CLOTH_SHADOWPAN_A_01 - Dark"] = {
435627,
},
["Ensemble: 5.0 - CLOTH_SHADOWPAN_A_01 - Original"] = {
435628,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Black"] = {
435629,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Original"] = {
435630,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Red"] = {
435631,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Yellow"] = {
435632,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Dark"] = {
435634,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Light"] = {
435635,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Original"] = {
435636,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Red"] = {
435637,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Black"] = {
435641,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Brown"] = {
435642,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Crimson"] = {
435643,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Indigo"] = {
435644,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - Blue (No Head / Shoulder)"] = {
435645,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - Red (No Head / Shoulder)"] = {
435646,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - White (No Head / Shoulder)"] = {
435647,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Blue"] = {
435648,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Brown"] = {
435650,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Red"] = {
435652,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Aqua"] = {
435653,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Yellow"] = {
435654,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Red"] = {
435656,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Green"] = {
435658,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Red"] = {
435659,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Blue"] = {
435660,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Dark"] = {
435662,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Original"] = {
435663,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Light"] = {
435664,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - White"] = {
435665,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - Brown"] = {
435666,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - Black"] = {
435667,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Yellow"] = {
435668,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Black"] = {
435669,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Red"] = {
435670,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Blue"] = {
435671,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Original"] = {
435672,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Red"] = {
435673,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - Blue"] = {
435674,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - Black"] = {
435675,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - White"] = {
435676,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - Original"] = {
435677,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - Shadow"] = {
435678,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - White"] = {
435679,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Green"] = {
435680,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Blue"] = {
435681,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Red"] = {
435682,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Black"] = {
435683,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Gold"] = {
435684,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Jade"] = {
435685,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Cool"] = {
435686,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Warm"] = {
435687,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Yellow"] = {
435688,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Black"] = {
435689,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Gold"] = {
435690,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Green"] = {
435691,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - White"] = {
435692,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Blue"] = {
435693,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Purple"] = {
435694,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Red"] = {
435695,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Green (No Head / Shoulder)"] = {
435696,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Red (No Head / Shoulder)"] = {
435697,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Yellow (No Head / Shoulder)"] = {
435698,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Blue"] = {
435699,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Brown"] = {
435700,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Red"] = {
435701,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Yellow"] = {
435702,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Original"] = {
435703,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Black"] = {
435704,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Red"] = {
435705,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Red"] = {
435706,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Green"] = {
435707,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Blue"] = {
435708,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Grey"] = {
435709,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Black"] = {
435710,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Red"] = {
435711,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Green"] = {
435712,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Black"] = {
435713,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Red"] = {
435714,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Red"] = {
435715,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Black"] = {
435717,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Bronze"] = {
435719,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Green"] = {
435720,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Blue"] = {
435721,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Orange"] = {
435722,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Dark"] = {
435723,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Light"] = {
435724,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Original"] = {
435725,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Blue"] = {
435726,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Gold"] = {
435727,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Silver"] = {
435728,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Green"] = {
435730,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Purple"] = {
435732,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Red"] = {
435734,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Yellow"] = {
435735,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Black"] = {
435736,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Blue"] = {
435739,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Green"] = {
435740,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Red"] = {
435741,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Brown"] = {
435743,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Green"] = {
435744,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Red"] = {
435745,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Yellow"] = {
435746,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - Blue"] = {
435747,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - Green"] = {
435748,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - White"] = {
435749,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Blue"] = {
435750,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Original"] = {
435751,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Red"] = {
435752,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Green"] = {
435753,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Red"] = {
435754,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Blue"] = {
435755,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Green"] = {
435756,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Blue"] = {
435759,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Red"] = {
435760,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - Red"] = {
435766,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - Black"] = {
435767,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - White"] = {
435768,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - White"] = {
435769,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - Gold"] = {
435770,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - Silver"] = {
435771,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Blue"] = {
435772,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Original"] = {
435774,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Dark"] = {
435775,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Gold"] = {
435776,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Black"] = {
435777,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Red"] = {
435778,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Silver"] = {
435779,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Gold"] = {
435780,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Silver"] = {
435781,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Dark"] = {
435782,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Purple"] = {
435783,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Red"] = {
435784,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Brown"] = {
435785,
},
["Vela con aroma a café"] = {
435882,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["Cadenas de cazador"] = {
436031,
436211,
436229,
436240,
},
["Vincular anillo de vinculación"] = {
436085,
},
["Bendición vinculante"] = {
436132,
},
["Pico rompetierra"] = {
436133,
},
["Vial de feromonas hostiles"] = {
436176,
},
["Pezñetazo tóxico"] = {
436254,
436308,
436310,
436312,
},
["Combinar gemas"] = {
436535,
436544,
436546,
436547,
436548,
436549,
436550,
436551,
436552,
436553,
436554,
436555,
436556,
436557,
436558,
436559,
436560,
436561,
445307,
445308,
445309,
445310,
445313,
445315,
},
["Recuerdo de venganza"] = {
436583,
436585,
},
["Cohetes de pegamento goblin"] = {
436603,
},
["La emboscada"] = {
436626,
},
["Objeto de prueba C"] = {
436651,
},
["Cebo de arañita"] = {
436717,
},
["Gemas fracturadas"] = {
436869,
},
["Play Convo [DNT]"] = {
468254,
},
["Tormenta de vida"] = {
437014,
437016,
},
["[DNT] Portal to the Windward Isle"] = {
437035,
},
["Mero sombraceguera"] = {
437097,
},
["Cañoneo de Patabarril"] = {
437110,
},
["Polly, el loro pirata"] = {
437162,
},
["Gallinero letal"] = {
437263,
},
["Elementos transformadores"] = {
437495,
438489,
},
["Pompas"] = {
437600,
},
["Petrogilito"] = {
437601,
},
["Bengala de señalización de Santificación"] = {
437628,
},
["Disfrazador de pato"] = {
437726,
},
["Explosivos despojados"] = {
437759,
},
["Cofre de batalla"] = {
437770,
},
["Desbloquear disfraz de pato negro"] = {
437903,
},
["Desbloquear disfraz de pato marrón"] = {
437910,
},
["Desbloquear disfraz de ánade real"] = {
437911,
},
["Desbloquear disfraz de pato rosa"] = {
437967,
},
["Desbloquear disfraz de pato blanco"] = {
437970,
},
["Desbloquear disfraz de pato amarillo"] = {
437974,
},
["Tricornio emplumado diminuto"] = {
438055,
},
["Granada de olor"] = {
438274,
},
["Brebaje de salud"] = {
438407,
},
["Señal de advertencia atezada"] = {
438546,
},
["Agarre de asaltante temporal"] = {
438570,
},
["Hologema draénica"] = {
438606,
},
["Navío antitormentas"] = {
438619,
},
["Indumentaria: Armadura andrajosa de Gladiador"] = {
438746,
},
["Indumentaria: Armadura destrozada de Gladiador"] = {
438747,
},
["Cuerno de la declaración"] = {
438753,
},
["Agujito"] = {
438775,
},
["[DNT] Push Socket Gem Tutorial"] = {
438882,
},
["[DNT] Socket Gem Tutorial Credit"] = {
438884,
},
["Leotardos de tela de competidor algariano"] = {
438889,
},
["Hombreras de tela de competidor algariano"] = {
438890,
},
["Botines de tela de competidor algariano"] = {
438891,
},
["Braciles de tela de competidor algariano"] = {
438892,
},
["Caperuza de tela de competidor algariano"] = {
438893,
},
["Guantes de tela de competidor algariano"] = {
438894,
},
["Guerrera de tela de competidor algariano"] = {
438895,
},
["Fajín de tela de competidor algariano"] = {
438896,
},
["Capa de tela de competidor algariano"] = {
438897,
},
["Botas de cuero de competidor algariano"] = {
438898,
},
["Pechera de cuero de competidor algariano"] = {
438899,
},
["Máscara de cuero de competidor algariano"] = {
438900,
},
["Hombreras de cuero de competidor algariano"] = {
438901,
},
["Cinturón de cuero de competidor algariano"] = {
438902,
},
["Calzas de cuero de competidor algariano"] = {
438903,
},
["Guantes de cuero de competidor algariano"] = {
438904,
},
["Cubremuñecas de cuero de competidor algariano"] = {
438905,
},
["Botines de anillas de competidor algariano"] = {
438906,
},
["Malla de anillas de anillas de competidor algariano"] = {
438907,
},
["Capucha de anillas de competidor algariano"] = {
438908,
},
["Cubrehombros de anillas de competidor algariano"] = {
438909,
},
["Faja de anillas de competidor algariano"] = {
438910,
},
["Leotardos de anillas de competidor algariano"] = {
438911,
},
["Guanteletes de anillas de competidor algariano"] = {
438912,
},
["Puños de anillas de competidor algariano"] = {
438913,
},
["Coraza de placas de competidor algariano"] = {
438914,
},
["Escarpes de placas de competidor algariano"] = {
438915,
},
["Guanteletes de placas de competidor algariano"] = {
438916,
},
["Yelmo de placas de competidor algariano"] = {
438917,
},
["Grebas de placas de competidor algariano"] = {
438918,
},
["Espaldares de placas de competidor algariano"] = {
438919,
},
["Guardarrenes de placas de competidor algariano"] = {
438920,
},
["Guardabrazos de placas de competidor algariano"] = {
438921,
},
["Gafas de tela de competidor algariano"] = {
438922,
},
["Gafas de cuero de competidor algariano"] = {
438923,
},
["Gafas de malla de competidor algariano"] = {
438924,
},
["Gafas de placas de competidor algariano"] = {
438925,
},
["Brazales de tela de competidor algariano"] = {
438926,
},
["Brazales de cuero de competidor algariano"] = {
438927,
},
["Brazales de malla de competidor algariano"] = {
438928,
},
["Brazales de placas de competidor algariano"] = {
438929,
},
["[DNT] Push Scrapping Tutorial"] = {
438978,
},
["Kill Credit: Improved Poultice Acquired [DNT]"] = {
439011,
},
["Ala de piedra del despertar"] = {
439058,
},
["Ala de rubí del despertar"] = {
439060,
},
["Reorganizar las fuerzas"] = {
439137,
},
["Salvajizo viajero"] = {
439138,
},
["Reloj de arena fugaz"] = {
439228,
},
["Piedra de bronce acelerada"] = {
439229,
},
["Cronógrafo desacelerado"] = {
439230,
},
["Hiperesfera efímera"] = {
439231,
},
["Hebra temporal sincrónica"] = {
439232,
},
["Coraje intrépido"] = {
439413,
},
["Residuo devorador"] = {
450905,
},
["Residuo voraz"] = {
450903,
},
["Residuo famélico"] = {
450904,
},
["Lanzador de bengalas centinela"] = {
439572,
},
["Indumentaria: Calzas de bucanero intrépido"] = {
439634,
},
["Vela de sangre negra"] = {
439819,
},
["Calabacín despojado A"] = {
439833,
441446,
},
["Calabacín despojado B"] = {
439839,
},
["Calabacín despojado C"] = {
439844,
},
["Bota vieja despojada"] = {
439855,
},
["Invocar cavapozos de cueva bicéfalo"] = {
439898,
},
["Invocar a Profundo"] = {
439994,
},
["Motor fantástico"] = {
440003,
},
["Cepillo polvoriento"] = {
440009,
},
["Bolsa grande de blasones de ensueño de draco"] = {
440088,
},
["Faltriquera grande de blasones despiertos de vástago"] = {
440103,
},
["Una bota vieja"] = {
440230,
},
["Carretilla"] = {
440244,
},
["Escoba"] = {
440245,
},
["Pergamino intemporal de intelecto"] = {
440354,
},
["Pergamino intemporal de entereza"] = {
440355,
},
["Pergamino intemporal de lo salvaje"] = {
440361,
},
["Pergamino intemporal de grito de batalla"] = {
440364,
},
["Comealmas de Zovaal"] = {
440444,
},
["Escama del despertar"] = {
440537,
440572,
},
["Completar misión de rastreo"] = {
440654,
},
["Combinar piedra nula"] = {
440698,
},
["Vendas recogidas"] = {
440729,
},
["Hilo de experiencia"] = {
440831,
443196,
443206,
443215,
452592,
452600,
452608,
452616,
},
["Amabilidad de Chi-Ji"] = {
440839,
},
["Pergamino intemporal de caos"] = {
440851,
},
["Pergamino intemporal de poder místico"] = {
440852,
},
["Oración de desesperación purgada"] = {
440853,
},
["Oración de duda purgada"] = {
440854,
},
["Oración de miedo purgado"] = {
440855,
},
["Llévame al agua"] = {
440905,
},
["Indumentaria: Placas del Vengador sagrado"] = {
440944,
},
["Indumentaria: Sedas del culto abisal"] = {
440946,
},
["Indumentaria: Uniforme de ónice ígneo"] = {
440947,
},
["Indumentaria: Vestimentas de renacimiento de Ela'lothen"] = {
440948,
},
["Indumentaria: Llamas de blasfemo Aldrachi"] = {
440949,
},
["Indumentaria: Disfraz de vigía del Shadopan"] = {
440950,
},
["Indumentaria: Joyas de la llamada de la tentación"] = {
440952,
},
["Indumentaria: Trofeos de campeón fanático"] = {
440953,
},
["Indumentaria: Exoesqueleto forjado con almas enredado"] = {
440954,
},
["Indumentaria: Atavío de magister sin'dorei"] = {
440955,
},
["Indumentaria: Escamas del acaparador de oro"] = {
440956,
},
["Indumentaria: Camuflaje de cazador graznaterror"] = {
440957,
},
["Indumentaria: Inminencia de discípulo de Krag'wa"] = {
440958,
},
["Arsenal: armamentos del Vengador sagrado"] = {
440959,
},
["Arsenal: secretos del culto abisal"] = {
440961,
},
["Arsenal: hojas de ónice ígneo"] = {
440962,
},
["Arsenal: bendición de renacimiento"] = {
440963,
},
["Arsenal: gujas de blasfemo Aldrachi"] = {
440964,
},
["Arsenal: arsenal de vigía del Shadopan"] = {
440965,
},
["Arsenal: instrumentos de la llamada de la tentación"] = {
440966,
},
["Arsenal: agresión de campeón fanático"] = {
440967,
},
["Arsenal: armamento forjado con almas enredado"] = {
440968,
},
["Arsenal: encantamiento de magister sin'dorei"] = {
440969,
},
["Arsenal: tesoro del acaparador de oro"] = {
440970,
},
["Arsenal: preferencia de cazador graznaterror"] = {
440971,
},
["Arsenal: herramientas de discípulo de Krag'wa"] = {
440973,
},
["Ofensiva: Flecha de hielo"] = {
440983,
},
["Feromonas nerubianas"] = {
441023,
},
["Botella despojada"] = {
441031,
},
["Tambores intemporales"] = {
441076,
},
["Vial de asaltante temporal"] = {
441079,
},
["Jarabe de poder de asaltante temporal"] = {
441108,
},
["Jarabe de salud de asaltante temporal"] = {
441109,
},
["Golosina de draco"] = {
441117,
1225965,
},
["¿Abejas?"] = {
441148,
},
["Vale de Nostwin"] = {
441154,
1225967,
},
["Pergamino de invocación"] = {
441169,
},
["Furia de rectitud"] = {
441198,
441199,
},
["Mártir sagrado"] = {
441209,
441210,
},
["Kit de reparación"] = {
441251,
},
["Inscribir piqueta"] = {
441296,
},
["Grifo dorado recordado"] = {
441324,
},
["Jinete del viento recordado"] = {
441325,
},
["Huevo delicioso"] = {
441330,
},
["Propaganda de la Orden de la Noche"] = {
441366,
},
["Modo Aracnofobia"] = {
441437,
},
["Mejillón sabroso"] = {
441443,
},
["Saco de especias"] = {
441444,
},
["Empuñadura de arma bendita"] = {
443743,
},
["Banda de armadura temblorosa"] = {
443902,
},
["Tirón de telaraña"] = {
450901,
},
["Controlador de Remy"] = {
441563,
},
["Zarparrío recordado"] = {
441643,
},
["Granada de feromonas"] = {
441663,
},
["Trampa para ranas de Piedraserena"] = {
441756,
},
["Pterrordáctilo ámbar"] = {
441794,
},
["Casco resistente"] = {
441807,
},
["Tumbona playera colorida"] = {
441839,
},
["Ojo del despertar"] = {
441871,
},
["Tarro de chispabichos"] = {
442106,
},
["Ofensiva: Rompesuelos"] = {
441970,
},
["Ofensiva: Remolino de fuego"] = {
441971,
},
["Ofensiva: Escudo Sagrado"] = {
441972,
},
["Ofensiva: Esfera de maná"] = {
441973,
},
["Ofensiva: Hacha abrasadora"] = {
441974,
},
["Ofensiva: Vientos cortantes"] = {
441975,
},
["Ofensiva: Bomba estrella"] = {
441976,
},
["Ofensiva: Pezñetazo tóxico"] = {
441978,
},
["Utilidad: Abrojos explosivos"] = {
441979,
},
["Utilidad: Fundido a sombra"] = {
441980,
},
["Utilidad: Forma de sílfide"] = {
441982,
},
["Utilidad: Cadenas de cazador"] = {
441983,
},
["Utilidad: Salto sísmico"] = {
441984,
},
["Utilidad: Repeler"] = {
441985,
},
["Utilidad: Ventisquero"] = {
441986,
},
["Utilidad: Trampas de acero"] = {
441995,
},
["Utilidad: Tormenta de viento"] = {
441996,
},
["Objeto: Tiempo embotellado"] = {
442057,
},
["Objeto: Barril giratorio"] = {
442070,
},
["Objeto: Gallinero letal"] = {
442071,
},
["Objeto: Lanzador de gravedad gnómico"] = {
442072,
},
["Objeto: Cohetes de pegamento goblin"] = {
442073,
},
["Objeto: Cañoneo de Patabarril"] = {
442074,
},
["Objeto: Meca-jarly"] = {
442075,
},
["Objeto: Tentempiés de loro"] = {
442076,
},
["Objeto: Cofre manipulado"] = {
442080,
},
["Objeto: Bomba de humo"] = {
442081,
},
["Objeto: Navío antitormentas"] = {
442082,
},
["Objeto: Muñeco de nieve extraño"] = {
442083,
},
["Objeto: La emboscada"] = {
442085,
},
["Fragmento despojado"] = {
442093,
},
["Fragmento resplandeciente"] = {
442136,
},
["Extracción elemental"] = {
442171,
},
["Jeringa de contaminador"] = {
442205,
},
["Telaraña reactiva"] = {
442208,
},
["Estandarte dracónico de los Aspectos"] = {
442240,
},
["Ensamblaje recordado"] = {
442327,
},
["Engendro recordado"] = {
442337,
},
["Mecatraje de la Petrocámara"] = {
442358,
},
["Baluarte de relámpagos"] = {
442371,
442404,
442407,
442411,
},
["Escrito dracónico del despertar"] = {
442401,
},
["Utilidad: Baluarte de relámpagos"] = {
442413,
},
["Mecha de fuego salvaje"] = {
442429,
},
["Arconte de tormenta"] = {
442445,
442816,
442819,
442840,
442862,
},
["Caja de cosas pateables"] = {
442444,
},
["Cebo de pez arcoíris especular"] = {
451523,
},
["Cebo de lubina de río tranquila"] = {
451525,
},
["Cebo de lucio de Dorn"] = {
451526,
},
["Cebo de pez martillo de Arathor"] = {
451527,
},
["Cebo de buscapescadores rugiente"] = {
451528,
},
["Cebo de criatura esquiva"] = {
442680,
},
["Rastro de cebo de bestias"] = {
442807,
},
["Cebo de bestia supremo"] = {
460482,
},
["Espíritu de fuego vengativo"] = {
442701,
},
["Indumentaria: Conocimiento de educador rojo cardenal"] = {
442753,
},
["Indumentaria: Conocimiento de educador lila"] = {
442754,
},
["Indumentaria: Conocimiento de educador verde hoja"] = {
442755,
},
["Indumentaria: Conocimiento de educador cobalto"] = {
442756,
},
["Indumentaria: Conocimiento de educador de medianoche"] = {
442757,
},
["Indumentaria: Atuendo de diario de color arena"] = {
442758,
},
["Indumentaria: Atuendo de diario granate"] = {
442759,
},
["Indumentaria: Atuendo de diario de color tierra"] = {
442760,
},
["Indumentaria: Atuendo de diario ocre oscuro"] = {
442761,
},
["Indumentaria: Atuendo de diario gris topo"] = {
442762,
},
["Indumentaria: Elegancia de cliente bermellón"] = {
442763,
},
["Indumentaria: Elegancia de cliente real"] = {
442764,
},
["Indumentaria: Elegancia de cliente verdeante"] = {
442765,
},
["Indumentaria: Elegancia de cliente celestial"] = {
442766,
},
["Indumentaria: Elegancia de cliente de la corte"] = {
442767,
},
["Indumentaria: Abalorios de vendedor ambulante versátiles"] = {
442768,
},
["Indumentaria: Abalorios de vendedor ambulante Arcanos"] = {
442769,
},
["Indumentaria: Abalorios de vendedor ambulante curiosos"] = {
442770,
},
["Indumentaria: Abalorios de vendedor ambulante peculiares"] = {
442771,
},
["Indumentaria: Abalorios de vendedor ambulante ocultos"] = {
442772,
},
["Indumentaria: Uniforme caqui de trabajador tenaz"] = {
442773,
},
["Indumentaria: Uniforme ocre de trabajador tenaz"] = {
442774,
},
["Indumentaria: Uniforme borgoña de trabajador tenaz"] = {
442775,
},
["Indumentaria: Uniforme beige de trabajador tenaz"] = {
442776,
},
["Indumentaria: Uniforme azul marino de trabajador tenaz"] = {
442777,
},
["Indumentaria: Talento de artesano moldeado"] = {
442778,
},
["Indumentaria: Talento de artesano tejido"] = {
442779,
},
["Indumentaria: Talento de artesano fundido"] = {
442780,
},
["Indumentaria: Talento de artesano manchado"] = {
442781,
},
["Indumentaria: Talento de artesano tiznado"] = {
442782,
},
["Indumentaria: Orientación de cartógrafo azafranada"] = {
442783,
},
["Indumentaria: Orientación de cartógrafo oceánica"] = {
442784,
},
["Indumentaria: Orientación de cartógrafo carmesí"] = {
442785,
},
["Indumentaria: Orientación de cartógrafo profunda"] = {
442786,
},
["Indumentaria: Orientación de cartógrafo musgosa"] = {
442787,
},
["Emblema de terráneo estimado"] = {
442792,
},
["Ofensiva: Arconte de tormenta"] = {
442809,
},
["Plantar semilla de Khaz Algar cristalina"] = {
442854,
},
["Plantar semilla de Khaz Algar irradiada"] = {
442888,
},
["Plantar semilla de Khaz Algar imbuida de esporas"] = {
442889,
},
["Establecer mapa de piedra angular: Priorato de la Llama Sagrada"] = {
442933,
},
["Establecer mapa de piedra angular: El Grajero"] = {
442934,
},
["Establecer mapa de piedra angular: La Petrocámara"] = {
442935,
},
["Establecer mapa de piedra angular: Ciudad Tejida"] = {
442936,
},
["Establecer mapa de piedra angular: Ara-Kara, Ciudad de los Ecos"] = {
442938,
},
["Establecer mapa de piedra angular: Grieta de Flama Oscura"] = {
442939,
},
["Establecer mapa de piedra angular: El Rompealbas"] = {
442940,
},
["Establecer mapa de piedra angular: Lagar de Tragoceniza"] = {
442941,
},
["Antorcha de patrulla"] = {
442962,
},
["Mantillo mágico"] = {
443019,
1223396,
},
["Mantillo imbuido"] = {
443023,
1223395,
},
["Mantillo potenciado"] = {
443024,
1223394,
},
["[DNT] Set Thread Count to Expected"] = {
443104,
},
["Gula abisal"] = {
443124,
},
["Mandato de la reina loca"] = {
443128,
},
["Desbloquear ayudante podrido"] = {
443153,
},
["Desbloquear yeti de bola de nieve"] = {
443161,
},
["Desbloquear muñeco de nieve diminuto"] = {
443164,
},
["Desbloquear Grinch peque"] = {
443165,
},
["Ungüento gelatinoso"] = {
443241,
},
["Elixir enturbiado"] = {
443242,
},
["Filtro maloliente"] = {
443243,
},
["Pluma de tormengrajo cargada"] = {
460469,
},
["Sello de concordancia algariana"] = {
443378,
},
["Núcleo skardyn entrópico"] = {
443380,
},
["Jarra de Tragoceniza"] = {
446648,
},
["Aguja de tejido profético"] = {
443384,
},
["Zumbón de miel voraz"] = {
448904,
},
["Enclave de poder"] = {
443417,
443426,
},
["Birraterializador sinergético"] = {
443393,
},
["Fragmento de Skarmorak"] = {
443407,
443409,
},
["Lanzador de equiporang"] = {
443411,
},
["Sinfonía de cantachatarra"] = {
443414,
},
["Acrecentamiento de alto orador"] = {
443415,
462035,
},
["Oración de ira purgada"] = {
443455,
},
["Oración de orgullo purgado"] = {
443456,
},
["Oración de odio purgado"] = {
443457,
},
["Oración de violencia purgada"] = {
443483,
},
["Establecer mapa de piedra angular: Grim Batol"] = {
443501,
},
["Flujollamas 7000"] = {
443513,
},
["Silbato de conductor de vela"] = {
443525,
},
["Cera del Llamakon tallada"] = {
443527,
},
["Punzón del Rey Vela"] = {
443529,
462044,
},
["Remanente de oscuridad"] = {
443530,
},
["Luz reforzadora"] = {
443531,
},
["Tomo de devoción de la Luz"] = {
443533,
443535,
},
["Fragmento de luz detonante"] = {
443536,
450916,
},
["Piedra del pacto del Vacío"] = {
443537,
},
["Cristal potenciador de Anub'ikkaj"] = {
443538,
},
["Campana de Mereldar"] = {
450561,
450641,
},
["Saco eclosionador de Ara-Kara"] = {
443541,
},
["Módulo de agresión refractante"] = {
443544,
},
["Glándula de enjambre incesante"] = {
443545,
},
["Oración opresiva"] = {
443552,
},
["Instrumentos de colmillos gemelos"] = {
443556,
450044,
},
["Coágulo viscoso"] = {
443557,
},
["Membrana coagulada"] = {
443558,
},
["Brebaje cirroso"] = {
443559,
},
["Farol petrificado"] = {
443570,
453265,
},
["Mensajero encantador"] = {
443660,
},
["Vela sagrada"] = {
443688,
},
["Victoria tóxica"] = {
443689,
},
["Rastreador de bestias de niebla"] = {
443721,
},
["Ascuas unificadoras"] = {
443735,
},
["Chispa de Beledar"] = {
443736,
},
["Llama ritual"] = {
443737,
},
["Aumento suprarrenal"] = {
443762,
},
["Tejevientos"] = {
443770,
443787,
},
["Sustento de Freya"] = {
443814,
},
["Cubremuñecas de pluma de grajo"] = {
443949,
},
["Garfas de impacto de trueno enturbiadas"] = {
443950,
},
["Hebilla de laboriosidad"] = {
443958,
},
["Voladores de pelambre reforzados"] = {
443960,
},
["Brigada sagrada"] = {
450964,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
444025,
},
["Administrando suero antiparalizante"] = {
451574,
},
["Contrato de segador del Vacío"] = {
444067,
},
["Avambrazos de oscuridad creciente"] = {
444068,
},
["Cinto de aumento suprarrenal"] = {
444070,
},
["Perniles de la llama unificadora"] = {
444071,
},
["Mandiletes de portador de antorcha santificados"] = {
444073,
},
["Refuerzo para armadura vinculado a la tormenta"] = {
444102,
},
["Refuerzo para armadura de defensor"] = {
444103,
},
["Sombrero de alquimista nerubiano"] = {
444106,
},
["Delantal de maestro de forja terráneo"] = {
444108,
},
["Guanteletes cargados de maestro desguazador"] = {
444111,
},
["Morral de herborista petrificado"] = {
444113,
},
["Protector de joyero terráneo"] = {
444115,
},
["Guardapolvo de peletero arathi"] = {
444117,
},
["Mochila de rastreador de las profundidades"] = {
444119,
},
["Gorro de rastreador de las profundidades"] = {
444121,
},
["Tambores atronadores"] = {
444257,
},
["Espíritu incansable"] = {
444136,
444137,
},
["Hoja de distorsión de segador del Vacío"] = {
444135,
},
["Runa vantus: Palacio Nerub'ar"] = {
458642,
458674,
458694,
},
["Vara de mezclado de alquimista paciente"] = {
444207,
},
["Rodillo de chef con inscripciones"] = {
444209,
},
["Contrato: Asamblea de las Profundidades"] = {
444217,
454934,
454935,
454936,
},
["Contrato: Arathi de Santificación"] = {
444218,
454937,
454938,
454939,
},
["Contrato: Los Hilos Cortados"] = {
444219,
454940,
454941,
454942,
},
["Contrato: Consejo de Dornogal"] = {
444220,
454931,
454932,
454933,
},
["Misiva algariana de inventiva"] = {
444229,
},
["Misiva algariana de ingenio"] = {
444230,
},
["Misiva algariana de multifabricación"] = {
444231,
},
["Misiva algariana de velocidad de fabricación"] = {
444232,
},
["Misiva algariana de sutileza"] = {
444233,
},
["Misiva algariana de percepción"] = {
444234,
},
["Misiva algariana de destreza"] = {
444235,
},
["Quelícera de behemoth infecto"] = {
444258,
},
["Veneno digestivo"] = {
444264,
},
["Brújula de la familia Barbabronce"] = {
444265,
444266,
},
["Coágulo reptante"] = {
444271,
444282,
},
["Arma de fuego de prendelámparas"] = {
444274,
},
["Jeringuilla truculenta"] = {
444276,
452839,
},
["Autoridad de señor de enjambre"] = {
444292,
},
["Medallón de competidor algariano"] = {
444336,
},
["Insignia de prontitud de competidor algariano"] = {
444337,
},
["Emblema de competidor algariano"] = {
444338,
},
["Órgano corrosivo de aterracielos"] = {
444488,
},
["Marcado con ácido"] = {
444489,
},
["Aspiradora de zángano de miel"] = {
444491,
},
["Égida de salvación"] = {
444621,
445055,
},
["Combinar ofrendas"] = {
444691,
},
["Invocar muerte"] = {
444700,
},
["Cera burbujeante"] = {
444755,
},
["Ojoestelar susurrante"] = {
456158,
},
["Pez martillo de Arathor"] = {
456584,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Precipicio de la locura"] = {
444977,
444982,
},
["Red de maestro de espías"] = {
444958,
444959,
},
["Huevo volátil de Ovi'nax"] = {
445066,
},
["Especial de sushi"] = {
457302,
},
["Abundancia de Beledar"] = {
445108,
},
["Despedida de la emperatriz"] = {
445109,
},
["Tabla de bufón"] = {
445110,
},
["Provisiones de forastero"] = {
445111,
},
["Festín del día divino"] = {
445112,
457283,
},
["Festín de la mascarada de medianoche"] = {
445113,
457285,
},
["Estofado de ropa vieja"] = {
445115,
455960,
},
["Pescadito con patatitas"] = {
457301,
},
["Carga de demolición arathi"] = {
445165,
},
["Arsenal infinito de Sikran"] = {
445203,
447970,
},
["Tromba de bellotas viles"] = {
445245,
},
["Furia de jinete de la tormenta"] = {
445317,
},
["Aceite de la gracia de Beledar"] = {
451925,
451926,
451927,
},
["Celeridad radiante"] = {
445320,
},
["Fuerza de Juramentado"] = {
445321,
},
["Intelecto del consejo"] = {
445322,
},
["Vara de piedra nula con runas"] = {
445323,
462040,
},
["Cántico de parasitar armado"] = {
445325,
},
["Adorno ilusorio: Cristal"] = {
445327,
},
["Sutileza algariana"] = {
445328,
},
["Cántico de velocidad armada"] = {
445330,
},
["Autoridad del aire"] = {
445331,
},
["Resplandor cristalino"] = {
445333,
},
["Cántico de evasión armada"] = {
445334,
},
["Marcha de la caballería"] = {
445335,
},
["Autoridad de tormentas"] = {
445336,
},
["Adorno ilusorio: Sombra"] = {
445337,
},
["Aceite de maná algariano"] = {
451869,
451873,
451874,
},
["Autoridad de poder radiante"] = {
445339,
},
["Versatilidad brillante"] = {
445340,
},
["Autoridad de las profundidades"] = {
445341,
},
["Arrullo de evasión sedosa"] = {
445344,
},
["Aceite de toxinas profundas"] = {
445346,
451882,
451901,
451902,
},
["Blasón de la Presagista con runas encantado"] = {
445347,
},
["Arrullo de parasitar sedoso"] = {
445348,
},
["Versatilidad radiante"] = {
445349,
},
["Tenacidad de juramentado"] = {
445351,
},
["Agilidad de jinete de la tormenta"] = {
445353,
},
["Blasón de la Presagista dorado encantado"] = {
445354,
},
["Golpe crítico brillante"] = {
445358,
},
["Maestría maldita"] = {
445359,
},
["Adorno ilusorio: Runas"] = {
445360,
},
["Destreza algariana"] = {
445364,
},
["Marcha del explorador"] = {
445368,
},
["Arrullo de velocidad sedosa"] = {
445373,
},
["Arrullo de parasitar armado"] = {
445374,
},
["Maestría radiante"] = {
445375,
},
["Arrullo de velocidad armada"] = {
445376,
},
["Inventiva algariana"] = {
445378,
},
["Astucia del consejo"] = {
445379,
},
["Percepción algariana"] = {
445380,
},
["Maestría brillante"] = {
445381,
},
["Encantamento alegre - Terráneo"] = {
445382,
},
["Versatilidad maldita"] = {
445383,
},
["Celeridad brillante"] = {
445384,
455488,
},
["Arte vinculado a la piedra"] = {
445385,
},
["Cántico de gracia alada"] = {
445386,
},
["Golpe crítico radiante"] = {
445387,
},
["Celeridad maldita"] = {
445388,
},
["Cántico de rapidez enterradora"] = {
445389,
},
["Arrullo de evasión armada"] = {
445392,
},
["Cántico de colmillos parasitarios"] = {
445393,
},
["Golpe crítico maldito"] = {
445394,
},
["Marcha del defensor"] = {
445396,
},
["Ingenio algariano"] = {
445398,
},
["Blasón de la Presagista desgastado encantado"] = {
445399,
},
["Adorno ilusorio: Resplandor"] = {
445401,
},
["Autoridad de resolución fiera"] = {
445403,
},
["Néctar cinéreo"] = {
445479,
456574,
},
["Energizante"] = {
445480,
456575,
},
["Batido de avalancha"] = {
445482,
456413,
},
["Dulce pegajoso"] = {
445483,
456577,
},
["Barrita de cera derretida"] = {
445484,
456363,
},
["Malarañita"] = {
445488,
},
["Brincador de musgo"] = {
445493,
},
["Barrica de demolición arathi"] = {
445516,
},
["Ajustando defensas"] = {
445549,
},
["Incubación suspendida"] = {
445560,
},
["Forjahechizos aberrante"] = {
445593,
445619,
},
["Tiberius"] = {
445823,
},
["Vainilla"] = {
445826,
},
["Argos"] = {
445828,
},
["Escaparate de pistolas de agua extremas"] = {
445938,
},
["Antorcha chisporroteante"] = {
445981,
},
["Arsenal: martillos de tormenta oscuros de jinete de la tormenta"] = {
445983,
},
["Arsenal: martillos de tormenta de bronce de jinete de la tormenta"] = {
445990,
},
["Bonus de experiencia"] = {
445991,
445993,
452720,
452721,
452722,
452723,
452724,
452725,
463056,
1228143,
},
["Arsenal: martillos de tormenta de plata de jinete de la tormenta"] = {
445992,
},
["Alebrilla santificada"] = {
446004,
},
["Ilusión: Corrupción del sha"] = {
446009,
1251395,
},
["Fénix augusto"] = {
446017,
},
["Dragón del emperador astral"] = {
446022,
},
["Bolsa triunfal de blasones de la Presagista tallados"] = {
446023,
},
["Oop'lajax"] = {
446027,
},
["Saltarín de pantano sombrío"] = {
446031,
},
["Sostener martillo de tormenta"] = {
446033,
},
["Faltriquera de celebración de blasones de la Presagista con runas"] = {
446038,
},
["Cúmulo glorioso de blasones de la Presagista dorados"] = {
446045,
},
["Hilador"] = {
446046,
},
["Anub'Rebonito"] = {
446047,
},
["Redecillas"] = {
446048,
},
["Picamordisco"] = {
446049,
},
["Dirigible de explorador de profundidades"] = {
446052,
},
["Transmutagen tembloroso"] = {
446059,
},
["Garrapata de sangre frenética"] = {
446119,
},
["Mono de múrloc abrazaleta verde"] = {
446137,
},
["Mono de múrloc abrazaleta morado"] = {
446151,
},
["Transmisor traicionero"] = {
446209,
},
["Bolsa de blasones de la Presagista tallados"] = {
446346,
},
["Trituraolas relajado de Kezan"] = {
446352,
},
["Pelines"] = {
446435,
},
["Saltarón"] = {
446438,
},
["Fleco"] = {
446440,
},
["Saltapaso cuellirrojo"] = {
446452,
},
["Skippy"] = {
446463,
},
["Anadeo"] = {
446465,
},
["Mascahuesos pequeño"] = {
446493,
},
["Espórbita violeta"] = {
446498,
},
["Espórbita esmeralda"] = {
446501,
},
["Alaveneno"] = {
446512,
},
["Sceaduthax"] = {
446513,
},
["Bebehuesos nidopilar"] = {
446514,
},
["Alebrilla vibrante"] = {
446585,
},
["Faltriquera de blasones de la Presagista desgastados"] = {
446686,
},
["Faltriquera de blasones de la Presagista con runas"] = {
446691,
},
["Ceravela"] = {
446734,
},
["Derrapillo"] = {
446750,
},
["Medidor de lo profundo"] = {
446755,
},
["Ranaglodita"] = {
446768,
},
["Laringe de orador opresivo"] = {
446787,
},
["Saltarín a rayas"] = {
446791,
},
["Lanamusguita Rosi"] = {
446798,
},
["Margoso"] = {
446801,
},
["Tejeraña de Rak-Ush"] = {
446820,
},
["Reliquia amorfa"] = {
472120,
},
["Brazales del alba cálido"] = {
457629,
},
["Brazales del atardecer frío"] = {
455524,
},
["Sombrero de jardinería de artesano"] = {
446970,
},
["Gorro de pesca de artesano"] = {
446971,
},
["Sombrero de encantador artesano"] = {
446972,
},
["Toga de alquimista artesano"] = {
446973,
},
["Gorro de cocinero artesano"] = {
446974,
},
["Bolso de preparador"] = {
446982,
},
["Bolsa de ignición"] = {
446983,
455663,
},
["Bolsa de trabajo de moldeapieles"] = {
446984,
455979,
},
["Mensajero mágicamente \"infinito\""] = {
446985,
456873,
},
["Caja de herramientas de prodigio"] = {
446986,
},
["Petate de la Luna Negra"] = {
446987,
455664,
},
["Bolsa de semillas de jardinero"] = {
446988,
456164,
},
["Escarcela de excavador"] = {
446989,
},
["Bolso de joyero"] = {
446990,
},
["Forro de hilo del alba"] = {
446991,
457665,
},
["Forro de hilo crepuscular"] = {
446992,
457677,
},
["Hilo de hechizo de tejetela"] = {
457624,
457625,
457626,
},
["Hilo de hechizo del ocaso"] = {
457621,
457622,
457623,
},
["Hilo de hechizo del alba"] = {
457618,
457619,
457620,
},
["Venda de tejetela"] = {
462166,
},
["Crecimiento de granja nocturna"] = {
447009,
},
["Capullo de añublo"] = {
447012,
},
["Chester"] = {
447016,
},
["Indumentaria: Conjunto playero tropical negro"] = {
447027,
},
["Indumentaria: Tropical azul"] = {
447028,
},
["Indumentaria: Tropical rosa"] = {
447029,
},
["Indumentaria: Conjunto playero tropical soleado"] = {
447030,
},
["Cenizabeja humeante"] = {
447057,
},
["NOT USED ANYMORE"] = {
447092,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Abejalagar planeador"] = {
447151,
},
["[PH] Firebee Mount (White Skin, White Saddle)"] = {
447156,
},
["Cenizabeja furibunda"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Polibrilla anciana"] = {
447173,
},
["Polibrilla cian"] = {
447176,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Enjambrille de aguamarina"] = {
447185,
},
["Enjambrille de nido"] = {
447189,
},
["Enjambrille ensombrecido"] = {
447190,
},
["Enjambrille depredacielos"] = {
447195,
},
["Alunira"] = {
447213,
},
["[PH] Gryphon_Air_Mount (White Skin, Gold Saddle)"] = {
447214,
},
["Bomba de poción de velocidad"] = {
453040,
},
["Bomba de poción de recuperación"] = {
453162,
},
["Bomba de poción de poder"] = {
453205,
},
["Dispositivo de redirección de la culpa"] = {
454450,
},
["Caja de fusibles complicada"] = {
454455,
},
["Faltriquera de granadas de bolsillo"] = {
453503,
},
["Baliza de redistribución de energía"] = {
455147,
},
["Botón rojo irresistible"] = {
453949,
},
["Pilón pausante"] = {
452993,
},
["Robot de reparación algariano 11O"] = {
453942,
},
["Cápsula de escape defectuosa"] = {
452311,
},
["Cámara sin carrete"] = {
455023,
},
["Repartetundas 2-30"] = {
448186,
},
["Despellejador del cielo sañoso"] = {
447405,
449325,
},
["Trituraolas goblin perlescente"] = {
447413,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
},
["Reguero de flores de cerezo"] = {
447446,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Indumentaria: Traje de baño tropical negro"] = {
447468,
},
["Armonizado con las profundidades"] = {
447479,
447904,
448241,
448242,
},
["Sincronizar gema de engranaje"] = {
447558,
},
["Sincronizar gema meta"] = {
447559,
},
["Sincronizar gema de manitas"] = {
447560,
},
["Baluarte del Buey Negro"] = {
447592,
447594,
},
["Polvo de huevo fino"] = {
447869,
},
["Pinchito de todo un poco"] = {
447870,
},
["Mejunje de proteínas"] = {
447871,
456576,
},
["Revuelto esponjoso"] = {
447872,
},
["Galletas de coleguitas"] = {
447874,
},
["El especial de Azj-Kahet"] = {
447875,
456578,
},
["Delicia de pez demonio"] = {
447876,
},
["Bolsa del buscapieles"] = {
447888,
456864,
},
["Sir Sombra Mrgglton júnior"] = {
447902,
},
["Cargapiedras de arcilla"] = {
447933,
},
["Cabrolito de arenisca"] = {
447934,
},
["[PH] CaveBorerWormMount (Blue Skin, Purple Saddle)"] = {
447938,
},
["[PH] CaveBorerWormMount (Forest Skin, Blue Saddle)"] = {
447956,
},
["Reptafauces feroz"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Experiencia de jugador"] = {
448095,
1261502,
},
["Indumentaria: Traje de baño de amanecer tropical"] = {
448120,
},
["Indumentaria: Traje de baño tropical rosa"] = {
448121,
},
["Indumentaria: Traje de baño tropical soleado"] = {
448123,
},
["Generar agujero de gusano"] = {
448126,
1247149,
},
["Unidad de defensa mecanizada 1-11"] = {
448188,
},
["[PH] Firebee Mount (Blue Variant)"] = {
448265,
},
["Arsenal: armamento de fuego vil llameante"] = {
448277,
},
["Reorganizar notas"] = {
448280,
448282,
},
["Marrlok"] = {
448355,
},
["Bolsa de semillas de la tormenta"] = {
448389,
},
["Experiencia de compañero"] = {
448393,
461172,
461173,
461174,
464873,
1217109,
1217110,
1217111,
1217548,
1228437,
1239894,
1258623,
1258625,
1258626,
1258805,
1258939,
1258942,
1261503,
1277957,
},
["Infrarreptador de la viuda"] = {
448680,
},
["[PH] SpiderUndergroundMount (Green)"] = {
448682,
},
["Infrarreptador dinástico"] = {
448685,
},
["Infrarreptador de la corte real"] = {
448689,
},
["Purificar mugre"] = {
448727,
},
["Indumentaria: Traje de buzo profundo"] = {
448781,
},
["Indumentaria: Traje de buzo de la profundidad insondable"] = {
448782,
},
["Indumentaria: Traje de buzo verde"] = {
448784,
},
["Indumentaria: Traje de buzo cobre"] = {
448785,
},
["Montura pez azul de dios antiguo"] = {
448845,
},
["El Vigilante en las Olas"] = {
448849,
},
["Kah, Leyenda de las Zonas profundas"] = {
448850,
},
["Behemoth corrupto Sondaluz"] = {
448851,
},
["Baba de Salien atomizada"] = {
448856,
},
["Sombra de la Duda"] = {
448934,
},
["Sombrero fiable"] = {
448938,
},
["Sombra encadenada"] = {
448939,
},
["Engendro de Beledar"] = {
448941,
},
["Lince imperial bermellón"] = {
448978,
},
["Lince imperial intrépido"] = {
448979,
},
["[PH] ArathiLynxMount (Gold Fur, Yellow Armor)"] = {
448980,
},
["[PH] ArathiLynxMount (White Fur, Purple Armor)"] = {
448981,
},
["[PH] ArathiLynxMount (Black Fur, Black Armor)"] = {
448984,
},
["Recolectar magia"] = {
448991,
},
["Reparaciones urgentes"] = {
449036,
},
["Trishi"] = {
449046,
},
["Arsenal: hojas marinas de Quel'Serrar"] = {
449103,
},
["Arsenal: hojas natofuego de Quel'Serrar"] = {
449104,
},
["Sable de guerra Kor'kron"] = {
449126,
},
["Sable de guerra Roca Negra"] = {
449132,
},
["Lobo de guerra de centinela"] = {
449140,
},
["Defensor del Santuario de Goldrinn"] = {
449141,
},
["Lobo de guerra kaldorei"] = {
449142,
},
["Interpretando"] = {
449158,
449333,
453522,
453523,
453524,
453525,
453526,
453528,
453529,
453530,
453531,
453532,
453533,
453535,
453536,
453537,
453538,
453540,
453541,
453542,
453544,
453545,
453546,
453547,
453548,
453549,
455132,
466964,
466966,
466968,
466970,
466972,
473377,
1224273,
1224274,
1224275,
1224276,
1224277,
1224279,
1226426,
1226429,
},
["Gracia de la máquina"] = {
449163,
},
["Establecer nivel de piedra angular: 2"] = {
449168,
1289311,
},
["Establecer nivel de piedra angular: 6"] = {
449171,
},
["Worgli el Aprensivo"] = {
449173,
},
["Establecer nivel de piedra angular: 4"] = {
449174,
},
["Establecer nivel de piedra angular: 5"] = {
449175,
},
["Establecer nivel de piedra angular: 7"] = {
449176,
},
["Establecer nivel de piedra angular: 8"] = {
449177,
},
["Forja interior"] = {
449178,
},
["Establecer nivel de piedra angular: 9"] = {
449179,
},
["Establecer nivel de piedra angular: 3"] = {
449180,
},
["Trompeta de recluta"] = {
449257,
},
["Rufus, el viejo topo"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Morrolodo carmesí"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Wupi"] = {
449280,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Sigilo de Rasganorte curtido"] = {
449284,
},
["Mini Manny"] = {
449286,
},
["Edicto de celeridad"] = {
449297,
},
["Edicto de aguante"] = {
449340,
},
["Edicto de prontitud"] = {
449341,
},
["Edicto de regeneración"] = {
449342,
},
["Edicto de ira"] = {
449343,
},
["Colocar coraza y caja de yesca"] = {
449354,
},
["Excavador pielrosada"] = {
449369,
},
["Cuerno de guerra de recluta"] = {
449406,
},
["Encanto de la bestia del subsuelo"] = {
449410,
},
["Cabrolito de pizarra"] = {
449415,
},
["Cabrolito de pellejo de ébano"] = {
449416,
},
["Cabrolito de esquisto"] = {
449418,
},
["[PH] Proto Ram Earthen (White Skin, Grand Horns, White Saddle)"] = {
449419,
},
["[PH] Proto Ram Earthen (Sand Skin, Grand Horns, Dark Saddle)"] = {
449421,
},
["[PH] Silver Armored Fel Bat Gladiator Mount"] = {
449465,
},
["Murciélago vil de Gladiador forjado"] = {
449466,
},
["Olisquitos"] = {
449475,
},
["Guacamole"] = {
449477,
},
["Racimo de místico fungárico"] = {
449504,
},
["Aguijonero crepitante del Foldeceniza"] = {
449511,
},
["Cenizamiel aguijoneascuas"] = {
449513,
},
["Garfio sangriento de cazador de lo profundo"] = {
449541,
},
["Cría de zarpa lanuda"] = {
449550,
},
["Dardo nerubiano de punta envenenada"] = {
449563,
},
["Indumentaria: Expositor de capas de aspirante insepulto"] = {
449577,
},
["Indumentaria: Expositor de capas de Gladiador insepulto"] = {
449588,
},
["Combinar recuerdos"] = {
449621,
449623,
449628,
},
["Cría de dragón del emperador astral"] = {
449626,
},
["Imbuir recuerdos"] = {
449639,
},
["Invocar caja de herramientas"] = {
449718,
},
["Cornaconcha con ojos de rubí"] = {
449807,
},
["Concha de batalla de Rak-Ush"] = {
449808,
},
["Llevando objetos arathi"] = {
449867,
},
["Instrucciones crípticas"] = {
449946,
},
["Sincronizar gema prismática"] = {
450099,
},
["Espada embrujada cargada"] = {
450235,
},
["Hacha rúnica cargada"] = {
450236,
},
["Machacacaras cargado"] = {
450237,
},
["Mandoble cargado"] = {
450238,
},
["Alabarda cargada"] = {
450239,
},
["Trituradora cargada"] = {
450240,
},
["Convocadora cargada"] = {
450241,
},
["Cercenadora cargada"] = {
450242,
},
["Pasos santificados"] = {
450245,
455211,
},
["Baluarte de Beledar"] = {
450246,
},
["Estilete succionador"] = {
450250,
453573,
},
["Hoz de artesano"] = {
450275,
},
["Piqueta de artesano"] = {
450276,
},
["Cuchillo para desollar de artesano"] = {
450277,
},
["Juego de agujas de artesano"] = {
450278,
},
["Cuchillo de peletería de artesano"] = {
450279,
},
["Herramientas de peletería de artesano"] = {
450280,
},
["Martillo de reparaciones de forja de núcleo"] = {
455531,
},
["Llave esqueleto de forja de núcleo"] = {
450292,
455532,
},
["Anélido susurrante"] = {
450402,
},
["Arsenal: garrote de florinferno"] = {
450472,
},
["Arsenal: martillo de florinferno"] = {
450474,
},
["Arsenal: cuchillo de florinferno"] = {
450475,
},
["Arsenal: varita de florinferno"] = {
450476,
},
["Arsenal: arma de asta de florinferno"] = {
450477,
},
["Arsenal: escudo de florinferno"] = {
450478,
},
["Arsenal: bastón de florinferno"] = {
450479,
},
["Arsenal: arco de florinferno"] = {
450481,
},
["Arsenal: guja de guerra de florinferno"] = {
450482,
},
["Arsenal: espada de florinferno"] = {
450484,
},
["Arsenal: espada magna de florinferno"] = {
450485,
},
["Arsenal: hacha de florinferno"] = {
450486,
},
["Arsenal: rama de florinferno"] = {
450487,
},
["Galleta de superviviente"] = {
450770,
},
["Agua purificada de superviviente"] = {
450774,
},
["Poción de sanación de superviviente"] = {
450794,
},
["Poción de maná de superviviente"] = {
450802,
},
["Succionar embozo de tormenta"] = {
450843,
},
["Sello del priorato"] = {
450877,
},
["Presa de algas"] = {
450906,
},
["Tornado de arena"] = {
450907,
},
["Lo mejor de Cutri"] = {
450959,
},
["Vela escupechispas"] = {
450974,
},
["Fílido marrón"] = {
451193,
},
["Holy Fire Flashbang - 1 [DNT]"] = {
451269,
},
["Cuchilla del cielo sureki"] = {
451486,
},
["Cuchilla del cielo readiestrada"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Cuchilla del cielo ascendente"] = {
451491,
},
["Disfraz de mascota"] = {
451708,
},
["Distintivo de vuelo de jinete de la tormenta"] = {
451742,
451750,
},
["Aplicar refuerzo para armadura vinculado a la tormenta"] = {
451821,
451824,
451825,
},
["Aplicar refuerzo para armadura de defensor"] = {
451826,
451827,
451828,
},
["Aplicar refuerzo para armadura de doble capa"] = {
451829,
451830,
451831,
},
["Llave de arca restaurada"] = {
451838,
1254739,
1269905,
1269906,
},
["Guía crustácea"] = {
451876,
},
["Diario de pesca - Aprender - Anotación"] = {
451969,
},
["Cerveza fuerte de Kreeg"] = {
451981,
},
["Practicar ataque devastador"] = {
451985,
},
["Marcador de Paseo en el tiempo de Classic"] = {
454925,
},
["Recuerdo propio"] = {
452114,
},
["Lápida nerubiana"] = {
452143,
},
["Leche con miel ígnea imbuida"] = {
452172,
},
["Bolsa de hongos enfadados"] = {
452191,
},
["Thundo"] = {
452223,
},
["Hacha de defensor de la tormenta"] = {
452381,
},
["Combinar fragmentos de combustible"] = {
452385,
},
["Notas de estudio"] = {
452422,
},
["Flor rubí"] = {
452480,
},
["Lirio azur"] = {
452481,
},
["Flor veridiana"] = {
452482,
},
["Iris obsidiana"] = {
452483,
},
["Margarita tocada por el tiempo"] = {
452484,
},
["Bobina de hilo eterno"] = {
457985,
},
["Hipogrifo Plumavieja"] = {
452643,
},
["Oso de caza Amani"] = {
452645,
},
["Invocar proyector de posibilidades de profesión portátil"] = {
452647,
},
["Hociquín"] = {
452711,
},
["Asistencia de caminahierro"] = {
452735,
},
["Inyector de salud buscacorazones"] = {
452767,
452871,
},
["[PH] NerubianBeetleLargeMount (Blue)"] = {
452768,
},
["[PH] NerubianBeetleLargeMount (Green)"] = {
452777,
},
["Goliathus de marfil"] = {
452779,
},
["[PH] NerubianBeetleLargeMount (Purple)"] = {
452780,
},
["Eco de Domamiedo"] = {
452867,
452872,
},
["Cámara SELFI sobrecargada"] = {
452869,
},
["Taladro de entrega terráneo"] = {
452870,
452929,
},
["Piedra de salud demoníaca"] = {
452930,
},
["Asistencia de andangranajes"] = {
452992,
},
["Tortuga de cloaca de Dalaran"] = {
453076,
},
["Armonización de Beledar"] = {
453156,
},
["Antorcha de espeleólogo"] = {
453163,
},
["Cetro de resquicio de esperanza"] = {
453193,
},
["Mención honorífica de la Hermandad del Torio"] = {
453215,
},
["Mención honorífica de la Tribu Zandalar"] = {
453217,
},
["Mención honorífica de los Rapiñadores"] = {
453218,
},
["Mención honorífica de la Liga de Arathor"] = {
453219,
},
["Mención honorífica de El Alba Argenta"] = {
453220,
},
["Mención honorífica del Bastión Fauces de Madera"] = {
453221,
},
["Mención honorífica de los Instructores de Sableinvernales"] = {
453223,
},
["Mención honorífica de los Instructores de Ravasaurios"] = {
453225,
},
["Mención honorífica del Clan Lobo Gélido"] = {
453226,
},
["Mención honorífica de la Guardia Pico Tormenta"] = {
453227,
},
["Mención honorífica de los Señores del Agua de Hydraxis"] = {
453228,
},
["Mención honorífica de los Escoltas Grito de Guerra"] = {
453229,
},
["Mención honorífica de los Centinelas Ala de Plata"] = {
453230,
},
["Mención honorífica del Linaje de Nozdormu"] = {
453231,
},
["Tortuga de batalla de ébano salvaje"] = {
453255,
},
["Llamitas"] = {
453266,
},
["Restablecer tiempos de reutilización de alquimia"] = {
453274,
},
["Trozo de zafiro enorme"] = {
453304,
},
["Prisma pentáureo del profesor"] = {
453313,
},
["Champiñones de azúcar"] = {
453324,
},
["Holograma de Trotecitos"] = {
453419,
},
["Torrente de lava"] = {
453435,
},
["Fusibles de seguridad recalibrados"] = {
453488,
},
["Bendición de Beledar"] = {
466607,
},
["Vela para mascotas"] = {
453621,
},
["Conjunto de clase de monje Maestro cervecero 11.0 (2 piezas)"] = {
453623,
},
["Conjunto de clase de monje Maestro cervecero 11.0 (4 piezas)"] = {
453624,
},
["Conjunto de clase de monje Viajero del viento 11.0 (4 piezas)"] = {
453625,
},
["Conjunto de clase de monje Viajero del viento 11.0 (2 piezas)"] = {
453626,
},
["Conjunto de clase de monje Tejedor de niebla 11.0 (4 piezas)"] = {
453627,
},
["Conjunto de clase de monje Tejedor de niebla 11.0 (2 piezas)"] = {
453628,
},
["Conjunto de clase de caballero de la Muerte Sangre 11.0 (2 piezas)"] = {
453629,
},
["Conjunto de clase de caballero de la Muerte Sangre 11.0 (4 piezas)"] = {
453630,
},
["Conjunto de clase de caballero de la Muerte Escarcha 11.0 (4 piezas)"] = {
453631,
},
["Conjunto de clase de caballero de la Muerte Profano 11.0 (4 piezas)"] = {
453632,
},
["Conjunto de clase de caballero de la Muerte Profano 11.0 (2 piezas)"] = {
453633,
},
["Conjunto de clase de caballero de la Muerte Escarcha 11.0 (2 piezas)"] = {
453634,
},
["Conjunto de clase de guerrero Armas 11.0 (2 piezas)"] = {
453636,
},
["Conjunto de clase de guerrero Armas 11.0 (4 piezas)"] = {
453637,
},
["Conjunto de clase de guerrero Furia 11.0 (4 piezas)"] = {
453638,
},
["Conjunto de clase de guerrero Furia 11.0 (2 piezas)"] = {
453639,
},
["Conjunto de clase de guerrero Protección 11.0 (2 piezas)"] = {
453640,
},
["Conjunto de clase de guerrero Protección 11.0 (4 piezas)"] = {
453641,
},
["Conjunto de clase de brujo Aflicción 11.0 (4 piezas)"] = {
453642,
},
["Conjunto de clase de brujo Aflicción 11.0 (2 piezas)"] = {
453643,
},
["Conjunto de clase de brujo Demonología 11.0 (2 piezas)"] = {
453644,
},
["Conjunto de clase de brujo Demonología 11.0 (4 piezas)"] = {
453645,
},
["Conjunto de clase de brujo Destrucción 11.0 (4 piezas)"] = {
453646,
},
["Conjunto de clase de brujo Destrucción 11.0 (2 piezas)"] = {
453647,
},
["Conjunto de clase de cazador Puntería 11.0 (2 piezas)"] = {
453648,
},
["Conjunto de clase de cazador Puntería 11.0 (4 piezas)"] = {
453650,
},
["Conjunto de clase de cazador Bestias 11.0 (4 piezas)"] = {
453651,
},
["Conjunto de clase de cazador Supervivencia 11.0 (2 piezas)"] = {
453652,
},
["Conjunto de clase de cazador Supervivencia 11.0 (4 piezas)"] = {
453653,
},
["Conjunto de clase de cazador Bestias 11.0 (2 piezas)"] = {
453654,
},
["Conjunto de clase de paladín Reprensión 11.0 (2 piezas)"] = {
453655,
},
["Conjunto de clase de paladín Reprensión 11.0 (4 piezas)"] = {
453656,
},
["Conjunto de clase de paladín Protección 11.0 (2 piezas)"] = {
453657,
},
["Conjunto de clase de paladín Sagrado 11.0 (2 piezas)"] = {
453658,
},
["Conjunto de clase de paladín Sagrado 11.0 (4 piezas)"] = {
453659,
},
["Conjunto de clase de paladín Protección 11.0 (4 piezas)"] = {
453662,
},
["Conjunto de clase de druida Guardián 11.0 (4 piezas)"] = {
453664,
},
["Conjunto de clase de druida Guardián 11.0 (2 piezas)"] = {
453665,
},
["Conjunto de clase de druida Equilibrio 11.0 (2 piezas)"] = {
453666,
},
["Conjunto de clase de druida Equilibrio 11.0 (4 piezas)"] = {
453667,
},
["Conjunto de clase de druida Restauración 11.0 (4 piezas)"] = {
453668,
},
["Conjunto de clase de druida Restauración 11.0 (2 piezas)"] = {
453669,
},
["Conjunto de clase de druida Feral 11.0 (2 piezas)"] = {
453670,
},
["Conjunto de clase de evocador Aumento 11.0 (4 piezas)"] = {
453671,
},
["Conjunto de clase de evocador Aumento 11.0 (2 piezas)"] = {
453672,
},
["Conjunto de clase de evocador Preservación 11.0 (2 piezas)"] = {
453673,
},
["Conjunto de clase de evocador Preservación 11.0 (4 piezas)"] = {
453674,
},
["Conjunto de clase de evocador Devastación 11.0 (4 piezas)"] = {
453675,
},
["Conjunto de clase de evocador Devastación 11.0 (2 piezas)"] = {
453676,
},
["Conjunto de clase de sacerdote Sagrado 11.0 (2 piezas)"] = {
453677,
},
["Conjunto de clase de sacerdote Sagrado 11.0 (4 piezas)"] = {
453678,
},
["Conjunto de clase de sacerdote Disciplina 11.0 (4 piezas)"] = {
453679,
},
["Conjunto de clase de sacerdote Disciplina 11.0 (2 piezas)"] = {
453680,
},
["Conjunto de clase de sacerdote Sombra 11.0 (2 piezas)"] = {
453681,
},
["Conjunto de clase de sacerdote Sombra 11.0 (4 piezas)"] = {
453682,
},
["Conjunto de clase de chamán Elemental 11.0 (2 piezas)"] = {
453684,
},
["Conjunto de clase de chamán Elemental 11.0 (4 piezas)"] = {
453685,
},
["Conjunto de clase de chamán Restauración 11.0 (2 piezas)"] = {
453705,
},
["Conjunto de clase de chamán Restauración 11.0 (4 piezas)"] = {
453706,
},
["Conjunto de clase de cazador de demonios Venganza 11.0 (2 piezas)"] = {
453707,
},
["Conjunto de clase de chamán Mejora 11.0 (4 piezas)"] = {
453708,
},
["Conjunto de clase de cazador de demonios Venganza 11.0 (4 piezas)"] = {
453710,
},
["Conjunto de clase de pícaro Asesinato 11.0 (2 piezas)"] = {
453713,
},
["Conjunto de clase de pícaro Asesinato 11.0 (4 piezas)"] = {
453714,
},
["Conjunto de clase de pícaro Forajido 11.0 (2 piezas)"] = {
453715,
},
["Conjunto de clase de pícaro Sutileza 11.0 (2 piezas)"] = {
453716,
},
["Conjunto de clase de pícaro Sutileza 11.0 (4 piezas)"] = {
453717,
},
["Conjunto de clase de pícaro Forajido 11.0 (4 piezas)"] = {
453718,
},
["Conjunto de clase de mago de Escarcha 11.0 (2 piezas)"] = {
453719,
},
["Conjunto de clase de mago de Escarcha 11.0 (4 piezas)"] = {
453720,
},
["Conjunto de clase de mago Fuego 11.0 (4 piezas)"] = {
453721,
},
["Conjunto de clase de mago Fuego 11.0 (2 piezas)"] = {
453722,
},
["Conjunto de clase de mago Arcano 11.0 (2 piezas)"] = {
453723,
},
["Conjunto de clase de mago Arcano 11.0 (4 piezas)"] = {
453724,
},
["Ignición de llama perpetua"] = {
453734,
},
["Perro fiel"] = {
453741,
},
["Kit de vela rápida Mechaveloz"] = {
453759,
},
["Componente de caos oculto"] = {
453813,
},
["Tembleques"] = {
453913,
},
["Cofre de galas soberanas"] = {
453922,
},
["Peniques"] = {
453923,
},
["Indumentaria de rey esqueleto"] = {
453930,
},
["Indumentaria de señor dorado"] = {
453961,
},
["Indumentaria de aristocrático sanguino"] = {
453966,
},
["Administrar dosis con poción"] = {
453985,
},
["Refrigerio copioso"] = {
1233738,
1233739,
1233740,
1233741,
1233742,
1233743,
1233744,
1233745,
1233746,
1233747,
1233748,
1233749,
1233750,
1233751,
1233752,
1233753,
1233754,
1233755,
1233756,
1233757,
1233758,
1233759,
1233760,
1233761,
1233762,
1233763,
1233764,
1233765,
1233766,
1233767,
1233768,
},
["Tubería de fontanero terráneo"] = {
454291,
},
["Silbato de felino grande"] = {
454320,
},
["Talismán de la Llama"] = {
454349,
},
["Restablecer tiempos de reutilización de ingeniería"] = {
454387,
},
["Piqueta maldita"] = {
454396,
461368,
},
["Crear objeto para cabeza"] = {
469458,
},
["Crear objeto para cintura"] = {
469455,
},
["Crear objeto para muñecas"] = {
469454,
},
["La bolsa cercenada"] = {
455548,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
454616,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
454626,
},
["Micifuz tocado por las estrellas"] = {
454682,
},
["Bolsa de oro tintineante"] = {
454738,
1282128,
},
["Cohetes de llama de las Sombras"] = {
454750,
},
["Lectura mental"] = {
454798,
},
["Portallamas chisporroteante"] = {
454799,
},
["Bolsa de ingeniería"] = {
454801,
},
["Bolsa de alquimia"] = {
454802,
},
["Bolsa de joyería"] = {
454803,
},
["Bolsa de minería"] = {
454804,
},
["Shaman Enhancement 11.0 Class Set 2pc"] = {
454838,
},
["Druid Feral 11.0 Class Set 4pc"] = {
454839,
},
["Can See Smuggler Treasure [DNT]"] = {
454854,
},
["[DNT] Kill Credit 02"] = {
454892,
},
["[DNT] Kill Credit 01"] = {
454893,
},
["[DNT] Kill Credit 03"] = {
454894,
},
["Rueca de vándalo de telaraña"] = {
454947,
},
["Piqueta de competidor algariano"] = {
454997,
},
["Daga de competidor algariano"] = {
454998,
},
["Cetro de competidor algariano"] = {
454999,
},
["Escudo de competidor algariano"] = {
455000,
},
["Hacha de competidor algariano"] = {
455001,
},
["Pincho de competidor algariano"] = {
455002,
},
["Espada magna de competidor algariano"] = {
455003,
},
["Espada de competidor algariano"] = {
455004,
},
["Rifle de competidor algariano"] = {
455005,
},
["Lámpara de competidor algariano"] = {
455006,
},
["Pilar de competidor algariano"] = {
455007,
},
["Bastón de competidor algariano"] = {
455008,
},
["Comenzar a trabajar"] = {
460922,
1224372,
},
["Succión mental"] = {
455184,
},
["Aglomerar"] = {
455256,
},
["Ofrenda de llama pura"] = {
455272,
},
["Ensamblaje anciano"] = {
455291,
},
["Simbiosis"] = {
455392,
463232,
463610,
},
["Resplandor"] = {
455393,
},
["Vela menguante de espeleólogo"] = {
455419,
},
["Músculo exquisitamente arrancado"] = {
455424,
},
["Cebo kobismal ilusorio"] = {
455426,
},
["Insignia de Arathor brillante"] = {
455432,
},
["Confidente de vela"] = {
455435,
},
["Núcleo de traje de poder inestable"] = {
455436,
},
["Marca de luz succionadora"] = {
455446,
},
["Truco rápido de paseo de Mechaveloz"] = {
455451,
},
["Emblema de tejesombras kaheti"] = {
455452,
455467,
},
["Vela apestosa temible"] = {
455472,
},
["Colmillo desmontable"] = {
455484,
},
["Colección de libros arathi"] = {
455494,
},
["Incensario de brillo dorado"] = {
455500,
},
["Sombrerete brillibrilli"] = {
455632,
},
["Esencia ensombrecida"] = {
455640,
},
["Prof Gear Skill Bonus (DNT)"] = {
455688,
455689,
455690,
455691,
455692,
455693,
455694,
455695,
455696,
455697,
455698,
455699,
455700,
455701,
455702,
455703,
455706,
455707,
455708,
455709,
455710,
455711,
455712,
455713,
455714,
455715,
455716,
455718,
455719,
455720,
455721,
455722,
455723,
455724,
455725,
455726,
455727,
455728,
455729,
455730,
455731,
455732,
455733,
455734,
455735,
455736,
455737,
455738,
455739,
455740,
455741,
455742,
455743,
455744,
455745,
455746,
455747,
455748,
455749,
455750,
455751,
455752,
455753,
455754,
455756,
455757,
455759,
455760,
455762,
455763,
455764,
455766,
455767,
455768,
455769,
455770,
455771,
455772,
455773,
455775,
455776,
455778,
455779,
455780,
455781,
455782,
455783,
455784,
455785,
455786,
455787,
455789,
455791,
1234137,
1234138,
1234139,
1234140,
1234141,
1234142,
1234143,
1234144,
1234145,
1234146,
1234147,
1234148,
1234149,
1234150,
1234151,
1234152,
1234153,
1234154,
1234155,
1234156,
1234157,
1234158,
1234159,
1234160,
1234161,
1234162,
1234163,
1234164,
1234165,
1234166,
1234167,
1234168,
1234169,
1234170,
1234171,
1234172,
1234173,
1234174,
1234175,
1234176,
1234177,
1234178,
1234179,
1234180,
1234181,
1234182,
1234183,
1234184,
1234185,
1234186,
1234187,
1234188,
1237933,
1237934,
1237935,
},
["Manto de la Luz"] = {
455818,
},
["Interdicción de cosechador"] = {
455819,
},
["Estrobo algariano"] = {
455829,
},
["Clamatormentas voltaico"] = {
455887,
},
["Naipe de la Luna Negra costroso"] = {
456068,
},
["Traducción polimórfica: nerubiano"] = {
456122,
},
["Buscacebos algariano"] = {
456126,
},
["Pescacebos algariano"] = {
456127,
},
["Carnada habilidosa"] = {
456156,
1303623,
},
["Carnada ensangrentada"] = {
456157,
458864,
},
["Maldición de pez demonio"] = {
456216,
},
["Lanzar pez demonio"] = {
456408,
},
["Vial vil de bilis kaheti"] = {
456431,
},
["Huevo marcado con ácido"] = {
456501,
},
["Huevo distorsionado"] = {
456502,
},
["Huevo chasqueador"] = {
456503,
},
["Huevo inmundo"] = {
456504,
},
["Delicia de píleo"] = {
456572,
},
["Carnada perceptiva"] = {
456586,
1303624,
},
["Carnada real"] = {
456587,
},
["Tesoro de pezcascarón"] = {
456592,
},
["Susurros de las profundidades"] = {
458863,
},
["Bendición branquidorada"] = {
456596,
},
["Visión etérea"] = {
456739,
},
["¡Salpicadura!"] = {
1215906,
},
["Grímpola de Leyenda Forjada"] = {
456798,
},
["Bandera de victoria forjada"] = {
457156,
},
["Bocaditos cítricos suculentos"] = {
457401,
},
["Filete confitado con jengibre suculento"] = {
457402,
},
["Viejo lobo de mar suculento"] = {
457403,
},
["Hamburguesa de Aleta Profunda suculenta"] = {
457404,
},
["Sopa agripicante suculenta"] = {
457405,
},
["Pescado con patatas fritas suculento"] = {
457406,
},
["Marisco a la sal suculento"] = {
457407,
},
["Solomillos marinados suculentos"] = {
457408,
},
["Asado a la miel crepitante suculento"] = {
457409,
},
["Pimientos de cueva rellenos suculentos"] = {
457410,
},
["Delicia del pescador suculenta"] = {
457411,
},
["Plato contundente suculento"] = {
457412,
},
["Carne con patatas suculenta"] = {
457413,
},
["Albóndigas agridulces suculentas"] = {
457414,
},
["Cecina tierna del ocaso suculenta"] = {
457415,
},
["Pescadito con patatitas suculento"] = {
457416,
},
["Risotto de micoflor suculento"] = {
457417,
},
["Comida suculenta de nivel 1"] = {
457418,
},
["Comida suculenta de nivel 2"] = {
457419,
},
["Indumentaria: Galas radiantes de Adalid del Botín"] = {
457435,
},
["Comida suculenta de nivel 4.2"] = {
457482,
},
["Maestro de manada de las Colinas Pardas"] = {
457485,
},
["Estofado de ropa vieja suculento"] = {
457487,
},
["Alas de pena destrozada"] = {
457489,
},
["Tarro de pepinillos"] = {
457509,
},
["Palitos de pescado picantes suculentos"] = {
457528,
},
["Revelación arcaica"] = {
457577,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Crocolisco dorado de Adalid del Botín"] = {
457650,
},
["Crocolisco radiante de Patabarril"] = {
457654,
},
["Crocolisco de medianoche de Adalid del Botín"] = {
457656,
},
["Crocolisco curtido de Adalid del Botín"] = {
457659,
},
["Insignia de zelote sureki"] = {
457683,
},
["Claudio"] = {
457689,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Vial de traslación casero"] = {
457733,
},
["Saco de enjambre retorcido"] = {
457737,
},
["Bomba de fusión elemental"] = {
457757,
},
["Suministros de batalla desplegables"] = {
457800,
},
["Sello del pacto envenenado"] = {
457815,
457918,
},
["Aguja canalizadora de viento desplegable"] = {
457916,
},
["Estación de recuperación desplegable"] = {
457926,
},
["Bobina de hilo eterno menor"] = {
457983,
},
["Bobina de hilo eterno inferior"] = {
457984,
},
["Bobina de hilo eterno superior"] = {
457986,
},
["Elixir de semilujo de Tragonublo"] = {
458049,
},
["Feromonas del cuadrado de seda"] = {
458132,
},
["Ferohuida"] = {
458140,
},
["Influencia del visir"] = {
458146,
},
["Cataplasma polimórfica"] = {
458155,
},
["Fachada de la Tejedora"] = {
458164,
},
["Exfoliante de Venenos Dhan"] = {
458171,
},
["Perspicacia del general"] = {
458174,
},
["Pericia del general"] = {
458175,
},
["Feromonas de la reina"] = {
458178,
},
["Mapa de rumores: espionaje"] = {
458179,
},
["Correa de telaraña para mascotas"] = {
458182,
},
["Mapa del tesoro: alijo de tejerratas"] = {
458186,
},
["Mapa de rumores: recompensa"] = {
458187,
},
["Mapa del tesoro: monumento olvidado"] = {
458188,
},
["Mapa de rumores: perturbación"] = {
458189,
},
["Mapa del tesoro: excavación kaheti"] = {
458190,
},
["Mecatraje de diamante"] = {
458335,
},
["¡Cortar!"] = {
458424,
},
["Looted Treasure (DNT)"] = {
458427,
472947,
472971,
472972,
1231246,
1232211,
1235217,
},
["Volviendo a encuadernar"] = {
458507,
},
["Piedra catalizadora nerubiana luminosa"] = {
458517,
},
["Faltriquera de componentes de explorador de profundidades"] = {
458612,
},
["Faltriquera de cristales de resonancia de explorador de profundidades"] = {
458613,
},
["Faltriquera de oro de explorador de profundidades"] = {
458614,
},
["Codificador sónico"] = {
458645,
},
["Disfraz de Ventura y Cía."] = {
458737,
},
["Destilar elixir de lujo de Tragonublo"] = {
458811,
},
["Elixir de Tragonublo eterno"] = {
458812,
},
["Marca de competición"] = {
458859,
},
["Mochila cohete empaquetada"] = {
458865,
},
["Herramienta de colmilloférreo mejorada"] = {
458929,
458930,
458931,
},
["Arma de colmilloférreo afilada"] = {
458932,
458933,
458934,
},
["Arma de colmilloférreo equilibrada"] = {
458935,
458936,
458937,
},
["Indumentaria: Gólem de la cosecha andrajoso"] = {
458981,
},
["Indumentaria: Gólem de la cosecha arreglado"] = {
459021,
},
["Indumentaria: Gólem de la cosecha mugriento"] = {
459081,
},
["Indumentaria: Gólem de la cosecha maltrecho"] = {
459082,
},
["Añadir afijo de piedra angular: Enfocada"] = {
459174,
},
["Añadir afijo de piedra angular: Espinada"] = {
459175,
},
["Añadir afijo de piedra angular: Temeraria"] = {
459176,
},
["Añadir afijo de piedra angular: Armonizada"] = {
459177,
},
["Tejegemas nerubiano"] = {
459187,
},
["Mano de Reshkigaal"] = {
459193,
},
["Blindaje de cera reforzado"] = {
459206,
},
["Hologema parcialmente cargada"] = {
459211,
},
["Pergamino de inercia"] = {
459222,
},
["Sudario de infiltrado"] = {
459531,
},
["Gancho automático de Pantoque"] = {
459577,
},
["Cenizas doradas de Al'ar"] = {
459784,
},
["Añadir página"] = {
459857,
},
["Rompecuellos G-99"] = {
460013,
},
["Grímpola de Leyenda desvinculada"] = {
460082,
},
["Grímpola de Estratega desvinculada"] = {
460083,
},
["Por la Horda"] = {
1277849,
},
["Colmillos de Mannoroth"] = {
460105,
},
["[DNT] Debt Marker Collected"] = {
460121,
},
["Encender cerillo"] = {
460239,
},
["Teletransportándose a Silithus"] = {
460271,
},
["Looted Priceless Pumpkin (DNT)"] = {
460309,
},
["Examinar prototipo"] = {
460969,
},
["Distorsión temporal potenciada"] = {
461202,
},
["Indumentaria: Vestiduras eternas de némesis"] = {
461365,
},
["Indumentaria: Armadura eterna de sentencia"] = {
461366,
},
["Indumentaria: Armadura eterna Colmillo de Sangre"] = {
461367,
},
["Indumentaria: Equipo de batalla eterno de cólera"] = {
461369,
},
["Indumentaria: Equipo de batalla eterno de acólito de los Augustos"] = {
461370,
},
["Indumentaria: Armadura eterna del Guardián de la Tierra"] = {
461371,
},
["Indumentaria: Armadura eterna de acechadragón"] = {
461372,
},
["Indumentaria: Armadura eterna de diez tormentas eternas"] = {
461374,
},
["Indumentaria: Vestimentas eternas de trascendencia"] = {
461375,
},
["Indumentaria: Atavío eterno de viento abisal"] = {
461376,
},
["Indumentaria: Armadura eterna de Tempestira"] = {
461377,
},
["Indumentaria: Armadura eterna de caminante abisal"] = {
461378,
},
["Indumentaria: Armadura eterna del Jinete Pálido"] = {
461379,
},
["Panfletos contra Gallywix"] = {
461431,
},
["Objeto comprado"] = {
461462,
},
["Oración de Nola"] = {
461481,
},
["¡Encogido!"] = {
461800,
},
["Administrar elixir de lujo de Tragonublo"] = {
461823,
},
["Roca feliz"] = {
462052,
},
["Vela de chispasol"] = {
462056,
},
["Vela de pirobicho"] = {
462120,
},
["Mapa de exploración de las Islas Dragón"] = {
462136,
},
["Cebo de lampíridos"] = {
462145,
},
["Usar piedra de salud"] = {
462156,
},
["Apariencia terrible"] = {
462158,
},
["Roca embarrada"] = {
462169,
},
["Mejor amigo"] = {
462172,
},
["Especial de sushi suculento"] = {
462211,
},
["Festín del día divino suculento"] = {
462212,
},
["Festín de la mascarada de medianoche suculento"] = {
462213,
},
["Aro de Cyrce"] = {
462342,
1215495,
},
["Magma viviente"] = {
469762,
},
["Poción para comprender a las ratas."] = {
462407,
},
["Cofre de suministros de las Ratas de Pantoque"] = {
462442,
},
["Citrino de la reina guerrera rugidora"] = {
462526,
},
["Citrino de leviatán del fondo marino"] = {
462527,
},
["Citrino de capitán legendario"] = {
462528,
},
["Citrino santificado de marinero"] = {
462530,
},
["Citrino bárdico de lobo de mar"] = {
462531,
},
["Citrino de estancamiento tormentoso"] = {
462532,
},
["Citrino con runas de Vientocantor"] = {
462534,
},
["Citrino con runas de Moraprofundidades"] = {
462535,
},
["Citrino con runas de invocatormentas"] = {
462536,
},
["Citrino de sobrestante submarino"] = {
462538,
},
["Citrino de marinero de borrasca"] = {
462539,
},
["Citrino chisporroteante de señor del trueno"] = {
462540,
},
["Gafas aracnofílicas"] = {
462576,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["Llamando a Mechita"] = {
462683,
},
["Piedra y roca"] = {
462924,
},
["Juicio de luz abrasadora"] = {
462768,
},
["Aracnoforma"] = {
462934,
},
["Gizmo el Puro"] = {
462942,
},
["Grrloc colosal"] = {
463025,
},
["Parrlok"] = {
463079,
},
["Tempestad de Llama fría"] = {
463133,
},
["Gomi"] = {
463148,
},
["Agitabot 9000"] = {
463242,
},
["Friobot 9000"] = {
463251,
},
["Vitalidad dudosa"] = {
463329,
},
["Hilo cortado de maestro de espías"] = {
463493,
},
["Hilo cortado de señor de la cripta"] = {
463497,
},
["Hilo cortado de ejecutor"] = {
463498,
},
["Reviverrocas"] = {
1216891,
},
["Piedra de hogar de los hilos famosos"] = {
463481,
},
["Mesa de profesión de la Guarida de la Tejedora"] = {
463510,
},
["Mapa de rumores"] = {
463513,
},
["Fardo de mapas de rumores"] = {
463514,
},
["Mapa del tesoro de Pacto"] = {
463516,
},
["Fardo de mapas del tesoro"] = {
463517,
},
["<DNT> Flag Tracking Quest"] = {
463559,
},
["[DNT] Flag"] = {
1269781,
1282290,
},
["Gafas estrelladas"] = {
463749,
},
["[DNT][DNT] Rep with Meerah"] = {
464067,
464070,
464071,
},
["Reliquia de conexiones cristalinas"] = {
464106,
},
["Arsenal: blasones del reino"] = {
464296,
},
["Oso de saludos armoniosos"] = {
464443,
},
["Incienso espiritual"] = {
464634,
},
["[DNT][DNT] Destroy Small Bag and Make Beans"] = {
464764,
},
["[DNT][DNT] Destroy Medium Bag and Make Beans"] = {
464766,
},
["[DNT][DNT] Destroy Large Bag and Make Beans"] = {
464767,
},
["Reforzar arco de Cyrce"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Gill'el"] = {
464808,
},
["Gallybusto pulido"] = {
464833,
},
["Gallybusto oxidado"] = {
464834,
},
["Gallybusto dorado"] = {
464835,
},
["Gallybusto grasiento"] = {
464836,
},
["Gallybusto sangriento"] = {
464837,
},
["DNT Fishing Lure Dummy"] = {
464862,
},
["Amplificador neural"] = {
464886,
},
["Cámara de documentador"] = {
465005,
468060,
474056,
1221223,
},
["Trato de Xal'atath: Devorar"] = {
465051,
},
["Lanzar dispositivo reductor"] = {
470320,
1221355,
},
["Brutosaurio dorado de comerciante"] = {
465235,
},
["Aspiradora de ánima"] = {
465340,
1221228,
},
["Arsenal: blasones dorados del reino"] = {
465518,
},
["Título de la celebración bronce: Montañista de las Colinas Pardas"] = {
465629,
},
["Título de la celebración bronce: Superviviente de las Tierras de la Peste"] = {
465630,
},
["Joya de Blizzard"] = {
465642,
},
["Globos del aniversario"] = {
465643,
},
["Globo azul claro"] = {
465644,
},
["Globo azul oscuro"] = {
465645,
},
["Globo dorado"] = {
465646,
},
["Dispositivo de captura"] = {
465697,
},
["Anillo de prueba"] = {
465714,
},
["Traje de \"Prro-Saron\""] = {
465854,
},
["Llama de animador arathi"] = {
465887,
},
["Rugidor acorazado carmesí"] = {
465999,
},
["Zampador de Fundisombras"] = {
466000,
},
["Aplastahuesos de Aguasnegras"] = {
466001,
},
["Rugidor acorazado violeta"] = {
466002,
},
["Flarendo el Furioso"] = {
466011,
},
["Casquillo de tambor atronador"] = {
466012,
},
["Cohete para envíos ocre"] = {
466013,
},
["Suministrador de Bonvapor"] = {
466014,
},
["Especial de Suprarrayador"] = {
466016,
},
["Investigador de innovaciones"] = {
466017,
},
["Demoledor Fundisombras"] = {
466018,
},
["Trituradora de Aguasnegras deluxe Mk. 2"] = {
466019,
},
["C.H.A.T.A.R.R.A.dor goblin personalizado"] = {
466020,
},
["Trituradora goblin violeta"] = {
466021,
},
["Coordinador de Ventura y Cía."] = {
466022,
},
["Defensor de recursos"] = {
466023,
},
["Bombardero de Pantoque"] = {
466024,
},
["Manipulador de márgenes"] = {
466025,
},
["Máquina voladora de muchimillonario goblin saqueada"] = {
466026,
},
["Ojo espía de Fundisombras"] = {
466027,
},
["Máquina voladora verde y malvada"] = {
466028,
},
["Trotón de explorador de profundidades"] = {
466133,
},
["Murciélago vil de Gladiador preciado"] = {
466144,
},
["Electroanguila sañosa"] = {
466145,
466146,
},
["Azulón"] = {
466179,
},
["Desastrito"] = {
466575,
},
["Mini Kazzak"] = {
466576,
},
["Silbato del foso de Vexie"] = {
466646,
},
["Fosobot Engranajo"] = {
466652,
},
["Chatarrador 9001"] = {
466671,
},
["Castillo de naipes"] = {
466680,
466681,
},
["Traje a prueba de bombas cromobustible"] = {
466693,
466810,
},
["Cargar eco"] = {
466700,
},
["Indumentaria: Casco medianoche de merodeador"] = {
466766,
},
["Indumentaria: Casco azur de merodeador"] = {
466775,
},
["Indumentaria: Casco sepia de merodeador"] = {
466776,
},
["Indumentaria: Casco verdeante de merodeador"] = {
466777,
},
["Indumentaria: Casco nebuloso de merodeador"] = {
466778,
},
["Indumentaria: Casco profundo de merodeador"] = {
466779,
},
["Indumentaria: Casco de camuflaje de merodeador"] = {
466781,
},
["Indumentaria: Casco anaranjado de merodeador"] = {
466782,
},
["Indumentaria: Casco vivaz de merodeador"] = {
466783,
},
["Indumentaria: Casco descolorido de merodeador"] = {
466784,
},
["Indumentaria: Casco gélido de merodeador"] = {
466785,
},
["Indumentaria: Casco rosa de merodeador"] = {
466786,
},
["Indumentaria: Casco naranja de merodeador"] = {
466787,
},
["Indumentaria: Casco rosado de merodeador"] = {
466789,
},
["Indumentaria: Casco ciruela de merodeador"] = {
466790,
},
["Indumentaria: Casco carmesí de merodeador"] = {
466791,
},
["Indumentaria: Casco violeta de merodeador"] = {
466792,
},
["Indumentaria: Casco acuático de merodeador"] = {
466793,
},
["Indumentaria: Casco nevado de merodeador"] = {
466796,
},
["Indumentaria: Casco soleado de merodeador"] = {
466797,
},
["Grifo forjado por el caos"] = {
466811,
},
["Hipogrifo forjado por el caos"] = {
466812,
},
["Alatemible forjado por el caos"] = {
466838,
},
["Jinete del viento forjado por el caos"] = {
466845,
},
["Añadir afijo de piedra angular: Trato de Xal'atath: Ascendiente"] = {
466873,
},
["Añadir afijo de piedra angular: Trato de Xal'atath: Ligada al Vacío"] = {
466874,
},
["Añadir afijo de piedra angular: Trato de Xal'atath: Olvido"] = {
466875,
},
["Añadir afijo de piedra angular: Trato de Xal'atath: Devorar"] = {
466876,
},
["Añadir afijo de piedra angular: Argucia de Xal'atath"] = {
466877,
},
["Añadir afijo de piedra angular: Temeridad de contendiente"] = {
466879,
},
["Teletransportador de emergencia"] = {
466946,
},
["Launch Quest [DNT] NOT USED"] = {
466996,
},
["D3SP-0-J4-D0-R"] = {
468187,
},
["Equipamiento propulsor de biocombustible"] = {
1214882,
},
["Título de la celebración bronce: Entusiasta Clásico"] = {
467151,
},
["Título de la celebración bronce: Entusiasta de Terrallende"] = {
467152,
},
["Título de la celebración bronce: Entusiasta de Rasganorte"] = {
467153,
},
["Título de la celebración bronce: Entusiasta del Cataclismo"] = {
467154,
},
["Título de la celebración bronce: Entusiasta de Pandaria"] = {
467155,
},
["Título de la celebración bronce: Entusiasta de Draenor"] = {
467156,
},
["Título de la celebración bronce: Entusiasta de las Islas Abruptas"] = {
467157,
},
["Título de la celebración bronce: Entusiasta de Zandalar"] = {
467158,
},
["Título de la celebración bronce: Entusiasta de Kul Tiras"] = {
467159,
},
["Título de la celebración bronce: Entusiasta de las Tierras Sombrías"] = {
467160,
},
["Título de la celebración bronce: Entusiasta de las Islas Dragón"] = {
467161,
},
["Don Recogedor"] = {
467250,
},
["Victoria explosiva"] = {
467285,
},
["Mochila cohete experimental"] = {
469820,
},
["¡Usa el invento!"] = {
467300,
},
["Rastrear la señal"] = {
467406,
},
["Invocar Profundibot 7001"] = {
467470,
},
["Don Carga y Acecha"] = {
467469,
467485,
},
["Redoblar la apuesta"] = {
467635,
},
["Indumentaria: Armadura de tela de aspirante carmesí"] = {
467668,
},
["Indumentaria: Armadura de cuero de aspirante carmesí"] = {
467669,
},
["Indumentaria: Armadura de malla de aspirante carmesí"] = {
467670,
},
["Indumentaria: Armadura de placas de aspirante carmesí"] = {
467671,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador carmesí"] = {
467672,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador carmesí"] = {
467673,
},
["Indumentaria: Armadura de druida de Gladiador carmesí"] = {
467674,
},
["Indumentaria: Armadura de evocador de Gladiador carmesí"] = {
467675,
},
["Indumentaria: Armadura de cazador de Gladiador carmesí"] = {
467676,
},
["Indumentaria: Armadura de mago de Gladiador carmesí"] = {
467677,
},
["Indumentaria: Armadura de monje de Gladiador carmesí"] = {
467678,
},
["Indumentaria: Armadura de paladín de Gladiador carmesí"] = {
467679,
},
["Indumentaria: Armadura de sacerdote de Gladiador carmesí"] = {
467680,
},
["Indumentaria: Armadura de pícaro de Gladiador carmesí"] = {
467681,
},
["Indumentaria: Armadura de chamán de Gladiador carmesí"] = {
467682,
},
["Indumentaria: Armadura de brujo de Gladiador carmesí"] = {
467683,
},
["Indumentaria: Armadura de guerrero de Gladiador carmesí"] = {
467684,
},
["Indumentaria de élite: Armadura de caballero de la Muerte de Gladiador carmesí"] = {
467685,
},
["Indumentaria de élite: Armadura de cazador de demonios de Gladiador carmesí"] = {
467686,
},
["Indumentaria de élite: Armadura de druida de Gladiador carmesí"] = {
467687,
},
["Indumentaria de élite: Armadura de evocador de Gladiador carmesí"] = {
467688,
},
["Indumentaria de élite: Armadura de cazador de Gladiador carmesí"] = {
467689,
},
["Indumentaria de élite: Armadura de mago de Gladiador carmesí"] = {
467690,
},
["Indumentaria de élite: Armadura de monje de Gladiador carmesí"] = {
467691,
},
["Indumentaria de élite: Armadura de paladín de Gladiador carmesí"] = {
467692,
},
["Indumentaria de élite: Armadura de sacerdote de Gladiador carmesí"] = {
467693,
},
["Indumentaria de élite: Armadura de pícaro de Gladiador carmesí"] = {
467694,
},
["Indumentaria de élite: Armadura de chamán de Gladiador carmesí"] = {
467695,
},
["Indumentaria de élite: Armadura de brujo de Gladiador carmesí"] = {
467696,
},
["Indumentaria de élite: Armadura de guerrero de Gladiador carmesí"] = {
467697,
},
["Arsenal: armas de aspirante carmesí"] = {
467698,
},
["Arsenal: armas de Gladiador carmesí"] = {
467699,
},
["Arsenal de élite: armas de Gladiador carmesí"] = {
467700,
},
["Farol de vrykul descarriado"] = {
467767,
},
["Nudillos fundidos de capo"] = {
467774,
},
["Establecer mapa de piedra angular: Operación: Compuerta"] = {
467808,
},
["Indumentaria: Armadura de tela de aspirante obsidiana"] = {
467943,
},
["Indumentaria: Armadura de cuero de aspirante obsidiana"] = {
467944,
},
["Indumentaria: Armadura de malla de aspirante obsidiana"] = {
467945,
},
["Indumentaria: Armadura de placas de aspirante obsidiana"] = {
467946,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador obsidiana"] = {
467947,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador obsidiana"] = {
467948,
},
["Indumentaria: Armadura de druida de Gladiador obsidiana"] = {
467949,
},
["Indumentaria: Armadura de evocador de Gladiador obsidiana"] = {
467950,
},
["Indumentaria: Armadura de cazador de Gladiador obsidiana"] = {
467951,
},
["Indumentaria: Armadura de mago de Gladiador obsidiana"] = {
467952,
},
["Indumentaria: Armadura de monje de Gladiador obsidiana"] = {
467953,
},
["Indumentaria: Armadura de paladín de Gladiador obsidiana"] = {
467954,
},
["Indumentaria: Armadura de sacerdote de Gladiador obsidiana"] = {
467955,
},
["Indumentaria: Armadura de pícaro de Gladiador obsidiana"] = {
467956,
},
["Indumentaria: Armadura de chamán de Gladiador obsidiana"] = {
467957,
},
["Indumentaria: Armadura de brujo de Gladiador obsidiana"] = {
467958,
},
["Indumentaria: Armadura de guerrero de Gladiador obsidiana"] = {
467959,
},
["Indumentaria de élite: Armadura de caballero de la Muerte de Gladiador obsidiana"] = {
467960,
},
["Indumentaria de élite: Armadura de cazador de demonios de Gladiador obsidiana"] = {
467961,
},
["Indumentaria de élite: Armadura de druida de Gladiador obsidiana"] = {
467962,
},
["Indumentaria de élite: Armadura de evocador de Gladiador obsidiana"] = {
467963,
},
["Indumentaria de élite: Armadura de cazador de Gladiador obsidiana"] = {
467964,
},
["Indumentaria de élite: Armadura de mago de Gladiador obsidiana"] = {
467965,
},
["Indumentaria de élite: Armadura de monje de Gladiador obsidiana"] = {
467966,
},
["Indumentaria de élite: Armadura de paladín de Gladiador obsidiana"] = {
467967,
},
["Indumentaria de élite: Armadura de sacerdote de Gladiador obsidiana"] = {
467968,
},
["Indumentaria de élite: Armadura de pícaro de Gladiador obsidiana"] = {
467969,
},
["Indumentaria de élite: Armadura de chamán de Gladiador obsidiana"] = {
467970,
},
["Indumentaria de élite: Armadura de brujo de Gladiador obsidiana"] = {
467971,
},
["Indumentaria de élite: Armadura de guerrero de Gladiador obsidiana"] = {
467972,
},
["Arsenal: armas de Gladiador obsidiana"] = {
467973,
467974,
},
["Disfraz de gánster de Minahonda"] = {
467987,
},
["Arsenal de élite: armas de Gladiador obsidiana"] = {
468006,
},
["Misil atado a la espalda"] = {
468016,
},
["Runa vinculada a la tormenta de taumaturgo de runas"] = {
468033,
},
["Orbe de doblegaolas Marea Oscura"] = {
468034,
},
["Calavera de pirata maldito"] = {
468035,
},
["Bolsa triunfante de blasones de Minahonda tallados"] = {
468040,
},
["Mochila de celebración de blasones de Minahonda con runas"] = {
468045,
},
["Rezón goblin"] = {
468063,
},
["Meca magnético de maestro chatarrero"] = {
468068,
},
["Indumentaria: Armadura de tela de aspirante verdeante"] = {
468085,
},
["Indumentaria: Armadura de cuero de aspirante verdeante"] = {
468086,
},
["Indumentaria: Armadura de malla de aspirante verdeante"] = {
468087,
},
["Indumentaria: Armadura de placas de aspirante verdeante"] = {
468088,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador verdeante"] = {
468089,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador verdeante"] = {
468090,
},
["Indumentaria: Armadura de druida de Gladiador verdeante"] = {
468091,
},
["Indumentaria: Armadura de evocador de Gladiador verdeante"] = {
468092,
},
["Indumentaria: Armadura de cazador de Gladiador verdeante"] = {
468093,
},
["Indumentaria: Armadura de mago de Gladiador verdeante"] = {
468094,
},
["Indumentaria: Armadura de monje de Gladiador verdeante"] = {
468095,
},
["Indumentaria: Armadura de paladín de Gladiador verdeante"] = {
468096,
},
["Indumentaria: Armadura de sacerdote de Gladiador verdeante"] = {
468097,
},
["Indumentaria: Armadura de pícaro de Gladiador verdeante"] = {
468098,
},
["Indumentaria: Armadura de chamán de Gladiador verdeante"] = {
468099,
},
["Indumentaria: Armadura de brujo de Gladiador verdeante"] = {
468100,
},
["Indumentaria: Armadura de guerrero de Gladiador verdeante"] = {
468101,
},
["Indumentaria de élite: Armadura de caballero de la Muerte de Gladiador verdeante"] = {
468102,
},
["Indumentaria de élite: Armadura de cazador de demonios de Gladiador verdeante"] = {
468103,
},
["Indumentaria de élite: Armadura de druida de Gladiador verdeante"] = {
468104,
},
["Indumentaria de élite: Armadura de evocador de Gladiador verdeante"] = {
468105,
},
["Indumentaria de élite: Armadura de cazador de Gladiador verdeante"] = {
468106,
},
["Indumentaria de élite: Armadura de mago de Gladiador verdeante"] = {
468107,
},
["Indumentaria de élite: Armadura de monje de Gladiador verdeante"] = {
468108,
},
["Indumentaria de élite: Armadura de paladín de Gladiador verdeante"] = {
468109,
},
["Indumentaria de élite: Armadura de sacerdote de Gladiador verdeante"] = {
468110,
},
["Indumentaria de élite: Armadura de pícaro de Gladiador verdeante"] = {
468111,
},
["Indumentaria de élite: Armadura de chamán de Gladiador verdeante"] = {
468112,
},
["Indumentaria de élite: Armadura de brujo de Gladiador verdeante"] = {
468113,
},
["Indumentaria de élite: Armadura de guerrero de Gladiador verdeante"] = {
468114,
},
["Arsenal: armas de Gladiador verdeante"] = {
468115,
468116,
},
["Arsenal de élite: armas de Gladiador verdeante"] = {
468117,
},
["Faltriquera de blasones de Minahonda desgastados"] = {
468148,
},
["Bolsa de blasones de Minahonda tallados"] = {
468151,
},
["Mochila de blasones de Minahonda con runas"] = {
468153,
},
["Cúmulo glorioso de blasones de Minahonda dorados"] = {
468158,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Reven"] = {
468186,
},
["Serpiente alada de madera"] = {
468205,
},
["Culebrilla alada de madera"] = {
468228,
},
["Silla de jardín cómoda"] = {
468291,
},
["Succionador de Karazhan"] = {
468338,
},
["Alfombra de tejechizo encantada"] = {
468353,
},
["Bendición serpenteante"] = {
1305166,
},
["Ignición astral"] = {
468717,
},
["Abriendo cofre de objetos perdidos"] = {
468732,
},
["Cuerno de Sentencia"] = {
468739,
},
["Rechazar Sombras"] = {
468827,
},
["Bola de maravilla"] = {
473040,
},
["Título de la celebración bronce: Prospector del Núcleo de Magma"] = {
469046,
},
["Título de la celebración bronce: Graduado de Karazhan"] = {
469048,
},
["Resguardo luminoso"] = {
469098,
},
["Lanzamiento de muestra"] = {
469242,
},
["Cartas"] = {
469256,
},
["Crear objeto para las manos"] = {
469459,
},
["Estandarte templado algariano"] = {
469612,
},
["Estandarte preciado algariano"] = {
469613,
},
["Estandarte desvinculado algariano"] = {
469614,
},
["Estandarte algariano de la [temporada]"] = {
469615,
},
["Estandarte prestigioso de Campeón forjado"] = {
469616,
},
["Estandarte prestigioso de Campeón preciado"] = {
469617,
},
["Estandarte prestigioso de campeón astral"] = {
469618,
},
["Estandarte prestigioso de campeón de la [temporada]"] = {
469619,
},
["Regando planta"] = {
469643,
},
["Indumentaria: Atavío de vinculahechizos de Gelidar"] = {
469657,
},
["Placa de batalla de rabioso de Jotunheim"] = {
469658,
},
["Placa de batalla de libramorte Ymirjar"] = {
469659,
},
["Indumentaria: Equipo de exploradora Brunnhildar"] = {
469660,
},
["Indumentaria: Ajuar de acechador Drakkari"] = {
469661,
},
["Indumentaria: Vestimentas de brujo Sombraluna"] = {
469663,
},
["Indumentaria: Vestiduras de sacerdote Auchenai"] = {
469664,
},
["Indumentaria: Vestiduras de anacoreta de Telhamat"] = {
469665,
},
["Indumentaria: Equipo de batalla de místico Puño de Roca"] = {
469666,
},
["Indumentaria: Equipo de batalla de ensalmador Cenarion"] = {
469667,
},
["Corazón de Roccor"] = {
469768,
},
["Por la Alianza"] = {
1267100,
},
["Ojo de Kezan"] = {
469888,
},
["Caja mecanizada de gólem"] = {
469915,
},
["Runa invocadora de Drog'rel"] = {
469922,
},
["Frente de magma"] = {
469933,
},
["Báculo de sabiduría orientadora"] = {
469936,
},
["Punta ardiente"] = {
469951,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["Gran botón rojo de Torq"] = {
470042,
470286,
},
["D.I.E."] = {
470055,
},
["Salir de la tormenta"] = {
470530,
},
["Daga abrasadora"] = {
470634,
},
["Espada de Lord General"] = {
470639,
},
["Elixir exclusivo de lujo de Tragonublo"] = {
470675,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 1"] = {
470757,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 3"] = {
470758,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 2"] = {
470759,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
470763,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 3"] = {
470764,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 2"] = {
470765,
},
["[DNT] Loot Real Eel"] = {
470799,
470802,
},
["Razeshi B."] = {
470914,
},
["Glifo de Familiar Arcano"] = {
470970,
},
["Estabilizador de biodomo"] = {
470993,
},
["Piloto de Flarendo"] = {
471057,
471142,
},
["Llaves a distancia del Cadenas"] = {
471058,
471059,
},
["Palanca de la suerte"] = {
471063,
},
["Ascensión tradicional"] = {
471066,
},
["Grunch"] = {
471121,
},
["Contrato: Cárteles de Minahonda"] = {
471128,
471130,
471131,
471132,
},
["Megaimán de maestro chatarrero"] = {
471211,
471212,
},
["Servicio de botellas de El Gallagio"] = {
471213,
471214,
},
["Contaminación vil"] = {
471316,
},
["Mochila de piloto de pruebas"] = {
471383,
},
["Crujechispa"] = {
471479,
},
["Ascensión energética"] = {
471528,
},
["Abejorro temporal"] = {
471538,
},
["Jarra Moxie de Mug"] = {
471548,
},
["Thrayir, Ojos de la Sirena"] = {
471562,
},
["Radio reverberante"] = {
471567,
},
["Disfraz de especulador"] = {
471610,
},
["Ataque de combo"] = {
471633,
},
["Tromba celestial"] = {
471717,
472390,
472403,
472406,
},
["Ofensiva: Tromba celestial"] = {
471665,
},
["Corvagarfio"] = {
471696,
},
["Regalo portentoso"] = {
471751,
},
["Indumentaria: Armadura de tela de aspirante forjado"] = {
471764,
},
["Indumentaria: Armadura de cuero de aspirante forjado"] = {
471765,
},
["Indumentaria: Armadura de malla de aspirante forjado"] = {
471766,
},
["Indumentaria: Armadura de placas de aspirante forjado"] = {
471767,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador forjado"] = {
471768,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador forjado"] = {
471769,
},
["Indumentaria: Armadura de druida de Gladiador forjado"] = {
471770,
},
["Indumentaria: Armadura de evocador de Gladiador forjado"] = {
471771,
},
["Indumentaria: Armadura de cazador de Gladiador forjado"] = {
471772,
},
["Indumentaria: Armadura de mago de Gladiador forjado"] = {
471773,
},
["Indumentaria: Armadura de monje de Gladiador forjado"] = {
471774,
},
["Indumentaria: Armadura de paladín de Gladiador forjado"] = {
471775,
},
["Indumentaria: Armadura de sacerdote de Gladiador forjado"] = {
471776,
},
["Indumentaria: Armadura de pícaro de Gladiador forjado"] = {
471777,
},
["Indumentaria: Armadura de chamán de Gladiador forjado"] = {
471778,
},
["Indumentaria: Armadura de brujo de Gladiador forjado"] = {
471779,
},
["Indumentaria: Armadura de guerrero de Gladiador forjado"] = {
471780,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador de élite forjado"] = {
471781,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador de élite forjado"] = {
471782,
},
["Indumentaria: Armadura de druida de Gladiador de élite forjado"] = {
471783,
},
["Indumentaria: Armadura de evocador de Gladiador de élite forjado"] = {
471784,
},
["Indumentaria: Armadura de cazador de Gladiador de élite forjado"] = {
471785,
},
["Indumentaria: Armadura de mago de Gladiador de élite forjado"] = {
471786,
},
["Indumentaria: Armadura de monje de Gladiador de élite forjado"] = {
471787,
},
["Indumentaria: Armadura de paladín de Gladiador de élite forjado"] = {
471788,
},
["Indumentaria: Armadura de sacerdote de Gladiador de élite forjado"] = {
471789,
},
["Indumentaria: Armadura de pícaro de Gladiador de élite forjado"] = {
471790,
},
["Indumentaria: Armadura de chamán de Gladiador de élite forjado"] = {
471791,
},
["Indumentaria: Armadura de brujo de Gladiador de élite forjado"] = {
471792,
},
["Indumentaria: Armadura de guerrero de Gladiador de élite forjado"] = {
471793,
},
["Indumentaria: Armadura de tela de aspirante preciado"] = {
471794,
},
["Indumentaria: Armadura de cuero de aspirante preciado"] = {
471795,
},
["Indumentaria: Armadura de malla de aspirante preciado"] = {
471796,
},
["Indumentaria: Armadura de placas de aspirante preciado"] = {
471812,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador preciado"] = {
471813,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador preciado"] = {
471814,
},
["Indumentaria: Armadura de druida de Gladiador preciado"] = {
471815,
},
["Indumentaria: Armadura de evocador de Gladiador preciado"] = {
471816,
},
["Indumentaria: Armadura de cazador de Gladiador preciado"] = {
471817,
},
["Indumentaria: Armadura de mago de Gladiador preciado"] = {
471818,
},
["Indumentaria: Armadura de monje de Gladiador preciado"] = {
471819,
},
["Indumentaria: Armadura de paladín de Gladiador preciado"] = {
471820,
},
["Indumentaria: Armadura de sacerdote de Gladiador preciado"] = {
471821,
},
["Indumentaria: Armadura de pícaro de Gladiador preciado"] = {
471822,
},
["Indumentaria: Armadura de chamán de Gladiador preciado"] = {
471823,
},
["Indumentaria: Armadura de brujo de Gladiador preciado"] = {
471824,
},
["Indumentaria: Armadura de guerrero de Gladiador preciado"] = {
471825,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador de élite preciado"] = {
471826,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador de élite preciado"] = {
471827,
},
["Indumentaria: Armadura de druida de Gladiador de élite preciado"] = {
471828,
},
["Indumentaria: Armadura de evocador de Gladiador de élite preciado"] = {
471829,
},
["Indumentaria: Armadura de cazador de Gladiador de élite preciado"] = {
471830,
},
["Indumentaria: Armadura de mago de Gladiador de élite preciado"] = {
471831,
},
["Indumentaria: Armadura de monje de Gladiador de élite preciado"] = {
471832,
},
["Indumentaria: Armadura de paladín de Gladiador de élite preciado"] = {
471833,
},
["Indumentaria: Armadura de sacerdote de Gladiador de élite preciado"] = {
471834,
},
["Indumentaria: Armadura de pícaro de Gladiador de élite preciado"] = {
471835,
},
["Indumentaria: Armadura de chamán de Gladiador de élite preciado"] = {
471836,
},
["Indumentaria: Armadura de brujo de Gladiador de élite preciado"] = {
471837,
},
["Indumentaria: Armadura de guerrero de Gladiador de élite preciado"] = {
471838,
},
["Rata de laboratorio"] = {
471895,
},
["Crujidos"] = {
471899,
},
["Gafas"] = {
471900,
},
["Peludo"] = {
471901,
},
["Supervisor"] = {
471902,
},
["Sonrisas"] = {
471903,
},
["Dormilón"] = {
471904,
},
["Chucho"] = {
471907,
},
["Mecapuño"] = {
471918,
},
["Muevebarriles de Aguasnegras"] = {
471920,
},
["Empleado de Ventura y Cía."] = {
471921,
},
["Sr. EXPLORADOR DE PROFUNDIDADES"] = {
471922,
},
["Zapador de uso personal"] = {
471923,
},
["Lacayo Bonvapor"] = {
471924,
},
["Chatarrero de Pantoque"] = {
471925,
},
["Flarendo pequeñito"] = {
471933,
},
["Megamecagorila"] = {
471935,
},
["Mecasaurio escarlata"] = {
471939,
},
["Profesor Puños"] = {
471940,
},
["Mecarroedor"] = {
471941,
},
["Mecasaurio rompeolas"] = {
471942,
},
["Mecasaurio viridiano"] = {
471944,
},
["Torq en miniatura"] = {
471945,
},
["Pollo de hierro"] = {
471946,
},
["Indumentaria: Armadura de tela de aspirante astral"] = {
471959,
},
["Indumentaria: Armadura de cuero de aspirante astral"] = {
471960,
},
["Indumentaria: Armadura de malla de aspirante astral"] = {
471961,
},
["Indumentaria: Armadura de placas de aspirante astral"] = {
471962,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador astral"] = {
471963,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador astral"] = {
471964,
},
["Indumentaria: Armadura de druida de Gladiador astral"] = {
471965,
},
["Indumentaria: Armadura de evocador de Gladiador astral"] = {
471966,
},
["Indumentaria: Armadura de cazador de Gladiador astral"] = {
471967,
},
["Indumentaria: Armadura de mago de Gladiador astral"] = {
471968,
},
["Indumentaria: Armadura de monje de Gladiador astral"] = {
471969,
},
["Indumentaria: Armadura de paladín de Gladiador astral"] = {
471970,
},
["Indumentaria: Armadura de sacerdote de Gladiador astral"] = {
471971,
},
["Indumentaria: Armadura de pícaro de Gladiador astral"] = {
471972,
},
["Indumentaria: Armadura de chamán de Gladiador astral"] = {
471973,
},
["Indumentaria: Armadura de brujo de Gladiador astral"] = {
471974,
},
["Indumentaria: Armadura de guerrero de Gladiador astral"] = {
471975,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador de élite astral"] = {
471976,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador de élite astral"] = {
471977,
},
["Indumentaria: Armadura de druida de Gladiador de élite astral"] = {
471978,
},
["Indumentaria: Armadura de evocador de Gladiador de élite astral"] = {
471979,
},
["Indumentaria: Armadura de cazador de Gladiador de élite astral"] = {
471980,
},
["Indumentaria: Armadura de mago de Gladiador de élite astral"] = {
471981,
},
["Indumentaria: Armadura de monje de Gladiador de élite astral"] = {
471982,
},
["Indumentaria: Armadura de paladín de Gladiador de élite astral"] = {
471983,
},
["Indumentaria: Armadura de sacerdote de Gladiador de élite astral"] = {
471984,
},
["Indumentaria: Armadura de pícaro de Gladiador de élite astral"] = {
471985,
},
["Indumentaria: Armadura de chamán de Gladiador de élite astral"] = {
471986,
},
["Indumentaria: Armadura de brujo de Gladiador de élite astral"] = {
471987,
},
["Indumentaria: Armadura de guerrero de Gladiador de élite astral"] = {
471988,
},
["Arsenal: armas de aspirante forjado"] = {
472010,
},
["Arsenal: armas de Gladiador forjado"] = {
472011,
},
["Arsenal de élite: armas de Gladiador de élite forjado"] = {
472012,
},
["Arsenal: armas de aspirante preciado"] = {
472013,
},
["Arsenal: armas de Gladiador preciado"] = {
472014,
},
["Arsenal: armas de Gladiador de élite preciado"] = {
472015,
},
["Reserva de Minahonda"] = {
472017,
},
["Arsenal: armas de aspirante astral"] = {
472021,
},
["Arsenal: armas de Gladiador astral"] = {
472022,
},
["Arsenal: armas de Gladiador de élite astral"] = {
472023,
},
["No más sangre"] = {
1219478,
},
["Turbodrenaje 5000"] = {
472125,
},
["Murciélago vil de Gladiador astral"] = {
472157,
},
["Maculada"] = {
472194,
},
["Módulo de redespliegue"] = {
1217281,
},
["Cohete lunar"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Rosa viviente"] = {
472439,
},
["Indumentaria: Sobrehombros verdaderamente sinceros"] = {
472477,
},
["Escoba de bruja del amor"] = {
472479,
},
["Barredor de Lunargenta"] = {
472487,
},
["Escoba de bruja crepuscular"] = {
472488,
},
["Escoba de bruja del cielo"] = {
472489,
},
["Contratando"] = {
472491,
472612,
472613,
472614,
},
["Indumentaria: Sobrehombros sinceros de bruja del cielo"] = {
472509,
},
["Indumentaria: Sobrehombros sinceros de bruja crepuscular"] = {
472514,
},
["Runa vantus: Minahonda"] = {
472516,
1222234,
1222239,
},
["Runa vantus: Liberación de Minahonda"] = {
472951,
},
["Marmaduke"] = {
472536,
},
["Galleta"] = {
472725,
},
["Inspección de S3G-UR1-D4D"] = {
472737,
},
["Canción del Destructor"] = {
472752,
},
["Cortar insectos en trozos"] = {
472756,
},
["Contenedor de fango muy rentable"] = {
472770,
},
["Cajón de fango algo rentable"] = {
472772,
},
["Caja de fango ligeramente rentable"] = {
472773,
},
["Utilidad: Desgarro del Vacío"] = {
472869,
},
["Guante G. R. A. V."] = {
472908,
},
["¡Arrrrde!"] = {
472989,
},
["Indumentaria: Vestimentas relucientes de los cielos"] = {
473025,
},
["Indumentaria: Vestimentas radiantes de los cielos"] = {
473026,
},
["Limpiacadáveres"] = {
473069,
},
["[DNT] Blocker"] = {
1247021,
},
["Can pétreo Mica"] = {
473127,
},
["Trituraolas selecto de Soweezi"] = {
473137,
},
["Piedra en una botella"] = {
473163,
},
["Trituraolas goblin de bronce"] = {
473188,
},
["Errante Liu"] = {
473300,
},
["Dispersor de feromonas"] = {
473353,
474034,
},
["Reconfiguración para lanzamiento de hechizos"] = {
473400,
},
["Reconfiguración para combate cuerpo a cuerpo"] = {
473401,
},
["G.Ó.L.E.M. Jr."] = {
473407,
},
["Zumo energético"] = {
473434,
},
["Hedor de branquipodre"] = {
473468,
},
["Montón de basura de Jani"] = {
473472,
},
["Bomba de anulación"] = {
473548,
},
["Peloerizado meeksi"] = {
473739,
},
["Patasuave meeksi"] = {
473741,
},
["Patarrodante meeksi"] = {
473743,
},
["Copeté meeksi"] = {
473744,
},
["Ladrón de té meeksi"] = {
473745,
},
["Atuendo de relojería cobalto"] = {
473777,
},
["Atuendo de relojería dorado"] = {
473778,
},
["Atuendo de relojería verde"] = {
473779,
},
["Atuendo de relojería violeta"] = {
473780,
},
["Aura de fanatismo"] = {
473810,
473813,
473819,
473823,
473828,
},
["Ofensiva: Aura de fanatismo"] = {
473811,
},
["Tortuga de batalla de alabastro salvaje"] = {
473861,
},
["Colección de artilugios de relojería verdes"] = {
473926,
},
["Ladriditos de cuerda"] = {
473942,
},
["Ladrador de cuerda"] = {
473945,
},
["\"Amigo patito\""] = {
473953,
},
["Kaja'Cola Extrema"] = {
473977,
},
["Megalata de Kaja'Cola Extrema"] = {
473978,
},
["Paquete de varias Kaja'Colas"] = {
473980,
},
["Bocadragón prismático"] = {
474086,
},
["Alijo de suministros de Santificación"] = {
474100,
},
["Golosina de bocadragón cian"] = {
474103,
},
["Golosina de bocadragón fangosa"] = {
474106,
},
["Golosina de bocadragón tintosa"] = {
474108,
},
["Golosina de bocadragón a la Kaja'Cola"] = {
474109,
},
["Golosina de bocadragón imbuida de tormenta"] = {
474110,
},
["Golosina de bocadragón real"] = {
474111,
},
["Golosina de bocadragón carmesí"] = {
474112,
},
["Golosina de bocadragón arenosa"] = {
474113,
},
["Llamar a Plumagalerna"] = {
474121,
474650,
474651,
474652,
},
["Disfraz de explorador de profundidades"] = {
474420,
},
["Atuendo del Festival Lunar"] = {
474638,
},
["Atuendo del Festival Lunar - Rosa"] = {
474639,
},
["Atuendo del Festival Lunar - Púrpura"] = {
474640,
},
["Atuendo del Festival Lunar - Cian"] = {
474641,
},
["Utilidad: Llamar a Plumagalerna"] = {
474653,
},
["Desbloquear gruñoncito"] = {
474688,
},
["Doctor Curachatarra"] = {
1213303,
1213431,
},
["Lentes divertidas"] = {
1213432,
1214603,
},
["Mocogranada goblin"] = {
1213437,
1214609,
},
["Glifo de Disparo de pistola crepuscular"] = {
1213512,
1213581,
},
["Glifo de Disparo de pistola dorada"] = {
1213514,
1213582,
},
["Glifo de Disparo de pistola de almirante"] = {
1213515,
1213583,
},
["Glifo de Disparo de pistola de Gobernalle"] = {
1213517,
1213561,
},
["Dispensador de bombalones automático"] = {
1234022,
},
["Glifo de Disparo de pistola de Velasangre"] = {
1213584,
},
["Interpretación sagrada"] = {
1213974,
},
["Llantas de 22 pulgadas"] = {
1213620,
},
["Equipo de iniciación de explorador de profundidades"] = {
1213630,
1246296,
1269869,
1298425,
},
["Bolsa de sorpresas cosméticas de explorador de profundidades"] = {
1213632,
1246295,
1269871,
1316982,
},
["Flamenco decorativo"] = {
1213663,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Unidad de reciclaje de núcleos"] = {
1213757,
1213760,
1214704,
},
["Chisporrugidor"] = {
1213821,
},
["Escurribocado"] = {
1213831,
},
["Indumentaria: Panoplia de tejido de cera sin encender"] = {
1213839,
},
["Indumentaria: Caparazón micónico"] = {
1213840,
},
["Indumentaria: Cadenas del mar estigio"] = {
1213842,
},
["Indumentaria: Égida de estrellas ocultas"] = {
1213843,
},
["Arsenal: armamento de Santificación"] = {
1213858,
},
["Domador de copetés"] = {
1213903,
},
["Patarrodante panzallena"] = {
1213933,
},
["Himno de la llama"] = {
1213975,
},
["Transportando bomba de telaraña"] = {
1214026,
},
["Pillaje chamuscatormenta"] = {
1214033,
},
["Combinar poderes megameca"] = {
1214131,
},
["El diamante Jastor"] = {
1214161,
1214822,
},
["Bienes robados"] = {
1214202,
1214231,
},
["Libro del sacrodita"] = {
1214287,
},
["[DNT] Game Points"] = {
1214354,
},
["Indumentaria: Vestimentas de escriba de runas"] = {
1214435,
},
["Indumentaria: Atuendo de sanguiexplorador"] = {
1214436,
},
["Indumentaria: Atavío de despellejahidras"] = {
1214437,
},
["Indumentaria: Armadura de rompemareas"] = {
1214438,
},
["Indumentaria: Atuendo de prendelámparas intrépido"] = {
1214439,
},
["Indumentaria: Atuendo de caminante sagrado"] = {
1214441,
},
["Indumentaria: Ropa hogareña de playa paradisíaca"] = {
1214443,
},
["Indumentaria: Ropa bañada por el sol"] = {
1214444,
},
["Indumentaria: Atuendo de truhán oxidado"] = {
1214445,
},
["Indumentaria: Ropa hogareña de crucero de los Mares del Sur"] = {
1214446,
},
["Indumentaria: Ropas de plataforma saqueada"] = {
1214447,
},
["Indumentaria: Uniforme de embajador despertado"] = {
1214450,
},
["Indumentaria: Atuendo de grumete de Pantoque"] = {
1214488,
},
["Indumentaria: Atuendo de marinero birlado"] = {
1214489,
},
["Indumentaria: Atuendo manchado de salitre"] = {
1214490,
},
["Escritorio portátil"] = {
1214519,
},
["Bomba de bayazul de lujo"] = {
1214551,
1248417,
},
["Oleada de ostras omega"] = {
1214555,
1248415,
},
["Napalm de naranja definitivo"] = {
1214556,
1248410,
},
["Majadería de mangoro suprema"] = {
1214574,
1248416,
},
["Sabor original Kaja clásico"] = {
1214575,
1248409,
},
["Llave rúnica turbulenta"] = {
1214587,
},
["Llave rúnica ciclónica"] = {
1214588,
},
["Llave rúnica torrencial"] = {
1214589,
},
["Llave rúnica giratoria"] = {
1214592,
},
["Llave rúnica atronadora"] = {
1214593,
},
["Amplificador de mecanonúcleo"] = {
1214787,
},
["Atracacielos del ocaso"] = {
1214920,
},
["Maestro destructor 3000"] = {
1214939,
1214941,
},
["Desgarrador ur'zul"] = {
1214940,
},
["Cría de Sinestra"] = {
1214946,
},
["Quilen melenacobre"] = {
1214974,
},
["Conjunto de clase de mago Fuego 11.1 (2 piezas)"] = {
1215132,
},
["Conjunto de clase de mago de Escarcha 11.1 (2 piezas)"] = {
1215133,
},
["Conjunto de clase de mago Arcano 11.1 (2 piezas)"] = {
1215136,
},
["Palo de golf favorito de papá"] = {
1215238,
},
["Indumentaria: Vestimentas de la Arboleda Retorcida"] = {
1215252,
},
["Indumentaria: Placa de batalla de zelote Crepuscular"] = {
1215261,
},
["Indumentaria: Guisa de cazador Crepuscular"] = {
1215262,
},
["Indumentaria: Atavío de acólito Crepuscular"] = {
1215263,
},
["Indumentaria: Vestimentas de sacerdote de Karabor"] = {
1215307,
},
["Indumentaria: Atavío de artificiero de Shattrath"] = {
1215310,
},
["Indumentaria: Equipo de caza de acecharriscos de Gorgrond"] = {
1215311,
},
["Indumentaria: Placas guardianas de anacoreta Sombraluna"] = {
1215314,
},
["Mecaamiga Maya"] = {
1215317,
},
["Conjunto de clase de sacerdote Sagrado 11.1 (2 piezas)"] = {
1215319,
},
["Indumentaria: Guisa de acechainvasiones"] = {
1215340,
},
["Indumentaria: Equipamiento de ensalmador de batalla de la Costa Abrupta"] = {
1215342,
},
["Indumentaria: Vestimenta de cazador de dracos"] = {
1215343,
},
["Indumentaria: Equipo de batalla de guerrero Drekirjar"] = {
1215344,
},
["Regoblinizador atómico"] = {
1215362,
},
["Presentar latas frías"] = {
1215364,
},
["Entusiasta de la Kaja'Cola"] = {
1215373,
},
["Reserva especial Toquesol"] = {
1219518,
},
["Chasis de archivista"] = {
1215422,
},
["Cajón de suministros despertados"] = {
1215461,
},
["Fragmento de cámara relumbrante"] = {
1215470,
},
["Conjunto de clase de sacerdote Disciplina 11.1 (2 piezas)"] = {
1215500,
},
["Conjunto de clase de druida Restauración 11.1 (2 piezas)"] = {
1215502,
},
["Conjunto de clase de paladín Sagrado 11.1 (2 piezas)"] = {
1215533,
},
["Conjunto de clase de chamán Restauración 11.1 (2 piezas)"] = {
1215538,
},
["Conjunto de clase de monje Tejedor de niebla 11.1 (2 piezas)"] = {
1215543,
},
["Conjunto de clase de evocador Preservación 11.1 (2 piezas)"] = {
1215549,
},
["Fuegos artificiales a punto de explotar"] = {
1215564,
},
["¡Corta el cable!"] = {
1215566,
},
["Conjunto de clase de monje Tejedor de niebla 11.1 (4 piezas)"] = {
1215609,
},
["Conjunto de clase de evocador Preservación 11.1 (4 piezas)"] = {
1215610,
},
["Conjunto de clase de chamán Restauración 11.1 (4 piezas)"] = {
1215611,
},
["Conjunto de clase de paladín Sagrado 11.1 (4 piezas)"] = {
1215613,
},
["Conjunto de clase de druida Restauración 11.1 (4 piezas)"] = {
1215619,
},
["Conjunto de clase de sacerdote Disciplina 11.1 (4 piezas)"] = {
1215621,
},
["Conjunto de clase de sacerdote Sagrado 11.1 (4 piezas)"] = {
1215623,
},
["Conjunto de clase de mago Arcano 11.1 (4 piezas)"] = {
1215624,
},
["Conjunto de clase de mago de Escarcha 11.1 (4 piezas)"] = {
1215629,
},
["Conjunto de clase de mago Fuego 11.1 (4 piezas)"] = {
1215632,
},
["Conjunto de clase de cazador Puntería 11.1 (2 piezas)"] = {
1215633,
},
["Conjunto de clase de cazador Bestias 11.1 (2 piezas)"] = {
1215634,
},
["Conjunto de clase de cazador Bestias 11.1 (4 piezas)"] = {
1215644,
},
["Conjunto de clase de cazador Puntería 11.1 (4 piezas)"] = {
1215645,
},
["Conjunto de clase de chamán Elemental 11.1 (2 piezas)"] = {
1215675,
},
["Conjunto de clase de chamán Elemental 11.1 (4 piezas)"] = {
1215676,
},
["Conjunto de clase de brujo Aflicción 11.1 (2 piezas)"] = {
1215678,
},
["Conjunto de clase de brujo Demonología 11.1 (2 piezas)"] = {
1215679,
},
["Conjunto de clase de brujo Destrucción 11.1 (2 piezas)"] = {
1215680,
},
["Conjunto de clase de brujo Destrucción 11.1 (4 piezas)"] = {
1215681,
},
["Conjunto de clase de brujo Demonología 11.1 (4 piezas)"] = {
1215682,
},
["Conjunto de clase de brujo Aflicción 11.1 (4 piezas)"] = {
1215683,
},
["Conjunto de clase de evocador Devastación 11.1 (2 piezas)"] = {
1215687,
},
["Conjunto de clase de evocador Aumento 11.1 (2 piezas)"] = {
1215689,
},
["Conjunto de clase de evocador Aumento 11.1 (4 piezas)"] = {
1215691,
},
["Conjunto de clase de evocador Devastación 11.1 (4 piezas)"] = {
1215692,
},
["Conjunto de clase de druida Equilibrio 11.1 (2 piezas)"] = {
1215695,
},
["Conjunto de clase de druida Equilibrio 11.1 (4 piezas)"] = {
1215698,
},
["Conjunto de clase de sacerdote Sombra 11.1 (2 piezas)"] = {
1215702,
},
["Conjunto de clase de sacerdote Sombra 11.1 (4 piezas)"] = {
1215703,
},
["Conjunto de clase de paladín Reprensión 11.1 (2 piezas)"] = {
1215707,
},
["Conjunto de clase de paladín Reprensión 11.1 (4 piezas)"] = {
1215709,
},
["Conjunto de clase de chamán Mejora 11.1 (2 piezas)"] = {
1215710,
},
["Conjunto de clase de chamán Mejora 11.1 (4 piezas)"] = {
1215712,
},
["Conjunto de clase de guerrero Armas 11.1 (2 piezas)"] = {
1215713,
},
["Conjunto de clase de guerrero Furia 11.1 (2 piezas)"] = {
1215714,
},
["Conjunto de clase de guerrero Furia 11.1 (4 piezas)"] = {
1215715,
},
["Conjunto de clase de guerrero Armas 11.1 (4 piezas)"] = {
1215716,
},
["Conjunto de clase de monje Viajero del viento 11.1 (2 piezas)"] = {
1215717,
},
["Conjunto de clase de monje Viajero del viento 11.1 (4 piezas)"] = {
1215718,
},
["Conjunto de clase de pícaro Asesinato 11.1 (2 piezas)"] = {
1215719,
},
["Conjunto de clase de pícaro Forajido 11.1 (2 piezas)"] = {
1215720,
},
["Conjunto de clase de pícaro Sutileza 11.1 (2 piezas)"] = {
1215721,
},
["Conjunto de clase de pícaro Sutileza 11.1 (4 piezas)"] = {
1215722,
},
["Conjunto de clase de pícaro Asesinato 11.1 (4 piezas)"] = {
1215724,
},
["Conjunto de clase de pícaro Forajido 11.1 (4 piezas)"] = {
1215725,
},
["Conjunto de clase de caballero de la Muerte Profano 11.1 (2 piezas)"] = {
1215726,
},
["Conjunto de clase de caballero de la Muerte Escarcha 11.1 (2 piezas)"] = {
1215727,
},
["Conjunto de clase de caballero de la Muerte Profano 11.1 (4 piezas)"] = {
1215728,
},
["Conjunto de clase de caballero de la Muerte Escarcha 11.1 (4 piezas)"] = {
1215729,
},
["Conjunto de clase de cazador Supervivencia 11.1 (2 piezas)"] = {
1215730,
},
["Conjunto de clase de cazador de demonios Devastación 11.1 (2 piezas)"] = {
1215731,
},
["Sacrificio necesario"] = {
1215732,
},
["Conjunto de clase de druida Feral 11.1 (2 piezas)"] = {
1215734,
},
["Conjunto de clase de druida Feral 11.1 (4 piezas)"] = {
1215735,
},
["Conjunto de clase de druida Guardián 11.1 (2 piezas)"] = {
1215986,
},
["Conjunto de clase de paladín Protección 11.1 (2 piezas)"] = {
1215987,
},
["Conjunto de clase de druida Guardián 11.1 (4 piezas)"] = {
1215988,
},
["Conjunto de clase de paladín Protección 11.1 (4 piezas)"] = {
1215989,
},
["Conjunto de clase de cazador de demonios Venganza 11.1 (2 piezas)"] = {
1215990,
},
["Conjunto de clase de cazador de demonios Venganza 11.1 (4 piezas)"] = {
1215991,
},
["Conjunto de clase de caballero de la Muerte Sangre 11.1 (2 piezas)"] = {
1215992,
},
["Conjunto de clase de caballero de la Muerte Sangre 11.1 (4 piezas)"] = {
1215993,
},
["Conjunto de clase de guerrero Protección 11.1 (2 piezas)"] = {
1215994,
},
["Conjunto de clase de guerrero Protección 11.1 (4 piezas)"] = {
1215995,
},
["Conjunto de clase de monje Maestro cervecero 11.1 (2 piezas)"] = {
1215996,
},
["Conjunto de clase de monje Maestro cervecero 11.1 (4 piezas)"] = {
1215997,
},
["Conjunto de clase de cazador Supervivencia 11.1 (4 piezas)"] = {
1216064,
},
["Adornos de la mariposa perlescente"] = {
1216097,
},
["Sombrero de fuegos artificiales"] = {
1216099,
},
["Bombilla muy brillante"] = {
1216112,
},
["Adornos de la mariposa primaveral"] = {
1216148,
},
["Adornos de la monarca de sangre"] = {
1216150,
},
["Adornos de la mariposa de medianoche"] = {
1216152,
},
["Mejunje impotente"] = {
1216158,
},
["Colocar detonador detonado"] = {
1216162,
},
["Dados resistentes"] = {
1216185,
},
["Eco de N'Zoth"] = {
1216207,
1216213,
1216214,
},
["Artefactos desvalijados"] = {
1216235,
},
["Flamenco flotante de distracción"] = {
1216285,
},
["Libro vergonzoso"] = {
1216398,
},
["Dragón nimbo combado de sha"] = {
1216422,
},
["Tigre de montar combado de sha"] = {
1216430,
},
["Juego de té combado de sha"] = {
1216435,
},
["Aplicar refuerzo para armadura cargado"] = {
1216517,
1216518,
1216519,
},
["Refuerzo para armadura cargado"] = {
1216520,
},
["Halcón de fuego real llameante"] = {
1216542,
},
["Dicha"] = {
1216564,
},
["Toxina colmillorrata"] = {
1216603,
1216605,
},
["Bebida energética sospechosa"] = {
1216625,
},
["Montar campamento"] = {
1216648,
1217505,
1278769,
},
["Voltio abisal"] = {
1216712,
1216773,
},
["Sorpresa de la caja de botín de Landro"] = {
1216746,
},
["Reloj quemador"] = {
1216749,
},
["Reloj quemador grande"] = {
1216761,
},
["Una nueva mano de pintura"] = {
1216778,
1216779,
1216780,
1216782,
},
["Dardo marcador"] = {
1216851,
},
["Residuo de aceite siniestro"] = {
1216916,
},
["Add Decor 496 To Storage"] = {
1216931,
},
["Energía etérea"] = {
1217091,
},
["Grímpola de Leyenda Preciada"] = {
1217166,
},
["Add Decor 495 To Storage"] = {
1217177,
},
["Add Decor 497 To Storage"] = {
1217178,
},
["Añadir silla de madera recia"] = {
1217181,
},
["Lista de la T.C.E.H.T."] = {
1217214,
1219241,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1217225,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 1"] = {
1217226,
},
["Tanque triturador carmesí"] = {
1217235,
},
["Yegua perdida de la Feria Enloquecedora"] = {
1217340,
},
["Destrero de la Luna Negra vivaz"] = {
1217341,
},
["Destrero de la Luna Negra violeta"] = {
1217342,
},
["Destrero de la Luna Negra de las nieves"] = {
1217343,
},
["Línea directa de matones de Zee"] = {
1217356,
1217829,
},
["Atuendo embarrado de morador del bosque"] = {
1217517,
},
["Atuendo de mariposa de morador del bosque"] = {
1217591,
},
["Atuendo floreciente de morador del bosque"] = {
1217592,
},
["Atuendo enraizado de morador del bosque"] = {
1217593,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["La gran G"] = {
1217760,
},
["Suplemento de combustible goblin experimental"] = {
1217891,
},
["Añadir alfombra de lana circular"] = {
1217904,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["Pistola escondida"] = {
1217961,
},
["Corredor libre Nieblabrillante"] = {
1217965,
},
["Mariposa perlescente"] = {
1217994,
},
["Mariposa de rubí"] = {
1218012,
},
["Mariposa primaveral"] = {
1218013,
},
["Mensajero de la Corte de la Noche"] = {
1218014,
},
["Arcón de grumete"] = {
1218030,
},
["Caracol esmeralda"] = {
1218069,
},
["Indumentaria: Conjunto de máscaras carnavalescas"] = {
1218079,
},
["Añadir afijo de piedra angular: Trato de Xal'atath: Púlsar"] = {
1218110,
},
["Estandarte del Cártel Bonvapor"] = {
1218160,
},
["Estandarte del Cártel Aguasnegras"] = {
1218161,
},
["Estandarte de Ventura y Cía."] = {
1218162,
},
["Add Decor 373 To Storage"] = {
1218165,
},
["Add Decor 374 To Storage"] = {
1218166,
},
["Añadir candelabro de hierro forjado para tres velas"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Añadir lámpara de suelo de hierro forjado"] = {
1218169,
},
["Add Decor 388 To Storage"] = {
1218170,
},
["Add Decor 389 To Storage"] = {
1218171,
},
["Add Decor 390 To Storage"] = {
1218172,
},
["Grifo marcado por el Vacío"] = {
1218229,
},
["Desplegar desguazameca"] = {
1218259,
},
["Cerebro de insecto"] = {
1218293,
},
["Delicatessen de Tragonublo de crecimiento"] = {
1218297,
},
["Delicatessen de Tragonublo de reducción"] = {
1218300,
},
["Prototipo de anunciante automático"] = {
1218301,
},
["Semental forjado en el Vacío"] = {
1218305,
},
["Madre del grupo marcada por el Vacío"] = {
1218306,
},
["Jinete del viento marcado por el Vacío"] = {
1218307,
},
["Modelo de prueba de electrocupuntura"] = {
1218310,
},
["Delicatessen de Tragonublo fresca"] = {
1218311,
},
["Gusano de sombra de Ny'alotha"] = {
1218314,
},
["Corrupción de los Aspectos"] = {
1218316,
},
["Pantera de cristal del Vacío"] = {
1218317,
1226650,
},
["Indumentaria: Capa de potencial infinito"] = {
1218357,
},
["Ojo de caos"] = {
1218378,
},
["Loro marcado por el Vacío"] = {
1218379,
},
["Escórpido marcado por el Vacío"] = {
1218381,
},
["Cría de zancaalta marcada por el Vacío"] = {
1218383,
},
["Add Decor 521 To Storage"] = {
1218384,
},
["[DNT] Diluted Potion of Celerity [Do Not Use]"] = {
1218387,
},
["Celeridad misteriosa"] = {
1218388,
},
["[DNT] Concentrated Potion of Celerity [Do Not Use]"] = {
1218389,
},
["Marcado como presa"] = {
1218405,
},
["Lanzando hoja de sierra"] = {
1218412,
},
["Sopa de almejas de Minahonda auténtica"] = {
1218414,
},
["Barcaza de pesca personal"] = {
1218420,
},
["Escaparate de bolsillo"] = {
1218435,
},
["Sonrisa de hierro de goblin robótico"] = {
1218442,
},
["[DNT] Diluted Potion of Swiftstrike [Do Not Use]"] = {
1218453,
},
["Golpeveloz misterioso"] = {
1218454,
},
["[DNT] Concentrated Potion of Swiftstrike [Do Not Use]"] = {
1218456,
},
["[DNT] Diluted Potion of Tenacity [Do Not Use]"] = {
1218496,
},
["Tenacidad misteriosa"] = {
1218497,
},
["[DNT] Concentrated Potion of Tenacity [Do Not Use]"] = {
1218498,
},
["[DNT] Diluted Potion of Revivification [Do Not Use]"] = {
1218501,
},
["[DNT] Concentrated Potion of Revivification [Do Not Use]"] = {
1218503,
},
["Almeja de Minahonda"] = {
1218567,
},
["Sangritas"] = {
1218698,
},
["No pares de explotar"] = {
1218712,
},
["Marcapasos de seforio improvisado"] = {
1218714,
},
["Respiraderos de llama de K.U.-J.O."] = {
1218716,
1219410,
},
["Indumentaria: Atavío de los Muertos Elegidos"] = {
1218718,
1218719,
1218720,
1218721,
},
["Indumentaria: Atuendo de los Muertos Elegidos"] = {
1218722,
1218723,
1218724,
1218725,
},
["Indumentaria: Cadenas de los Muertos Elegidos"] = {
1218726,
1218727,
1218728,
1218729,
},
["Indumentaria: Placas funerarias de los Muertos Elegidos"] = {
1218730,
1218731,
1218732,
1218733,
},
["Indumentaria: Atavío del conocimiento perpetuo"] = {
1218739,
1218740,
1218741,
1218742,
},
["Indumentaria: Vestimentas de purificador"] = {
1218743,
1218744,
1218745,
1218746,
},
["Indumentaria: Legado de Azj'Aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Indumentaria: Vestimentas de la segunda visión"] = {
1218751,
1218752,
1218753,
1218754,
},
["Indumentaria: Atuendo del celador astral"] = {
1218755,
1218756,
1218757,
1218758,
},
["Indumentaria: Vestimentas de disonancia envuelta"] = {
1218759,
1218760,
1218761,
1218762,
},
["Indumentaria: Equipo de batalla de la hoja funesta"] = {
1218763,
1218764,
1218765,
1218766,
},
["Indumentaria: Equipo de batalla Garra de Águila"] = {
1218767,
1218768,
1218769,
1218770,
},
["Indumentaria: Atavío de elementos encadenados"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Indumentaria: Placa de batalla de vermis aterradora"] = {
1218776,
1218777,
1218778,
1218779,
},
["Indumentaria: Placa de batalla del Alto Señor"] = {
1218780,
1218781,
1218782,
1218783,
},
["Indumentaria: Placa de guerra del aspecto obsidiana"] = {
1218784,
1218785,
1218786,
1218787,
},
["Indumentaria: Atavío de la tempestad Arcana"] = {
1218788,
1218789,
1218790,
1218791,
},
["Indumentaria: Vestimentas de absolución ciega"] = {
1218792,
1218793,
1218794,
1218795,
},
["Indumentaria: Vestiduras diabólicas"] = {
1218796,
1218797,
1218798,
1218799,
},
["Indumentaria: Armadura de ruina demoníaca"] = {
1218800,
1218801,
1218802,
1218803,
},
["Indumentaria: Vestiduras de corazón tormentoso"] = {
1218804,
1218805,
1218806,
1218807,
},
["Indumentaria: Equipo de batalla de Xuen"] = {
1218808,
1218809,
1218810,
1218811,
},
["Indumentaria: Armadura de destripador voraz"] = {
1218812,
1218813,
1218814,
1218815,
},
["Indumentaria: Armadura de acechador salvaje"] = {
1218816,
1218817,
1218818,
1218819,
},
["Indumentaria: Regalia del Rompecielos"] = {
1218820,
1218821,
1218822,
1218823,
},
["Indumentaria: Armamento del guardián de tumbas"] = {
1218824,
1218825,
1218826,
1218827,
},
["Indumentaria: Armadura del Iluminado radiante"] = {
1218828,
1218829,
1218830,
1218831,
},
["Indumentaria: Armadura de acometida titánica"] = {
1218832,
1218833,
1218834,
1218835,
},
["Indumentaria: Atavío vincularrunas"] = {
1218836,
1218837,
1218838,
1218839,
},
["Indumentaria: Vestiduras de serafín dorado"] = {
1218840,
1218841,
1218842,
1218843,
},
["Indumentaria: Atavío de inquisidor macabro"] = {
1218844,
1218845,
1218846,
1218847,
},
["Indumentaria: Vestimentas de segador vil"] = {
1218848,
1218849,
1218850,
1218851,
},
["Indumentaria: Equipo de batalla de Manto de Oso"] = {
1218852,
1218853,
1218854,
1218855,
},
["Indumentaria: Equipo de batalla de Chi-Ji"] = {
1218856,
1218857,
1218858,
1218859,
},
["Indumentaria: Atavío del gallardo malandrín"] = {
1218860,
1218861,
1218862,
1218863,
},
["Indumentaria: Apariencia de acechador de serpientes"] = {
1218864,
1218865,
1218866,
1218867,
},
["Indumentaria: Atuendo de espíritus venerados"] = {
1218868,
1218869,
1218870,
1218871,
},
["Indumentaria: Armadura de Rastro del Pavor"] = {
1218872,
1218873,
1218874,
1218875,
},
["Indumentaria: Placa de batalla de la vanguardia de la Luz"] = {
1218876,
1218877,
1218878,
1218879,
},
["Indumentaria: Equipo de batalla de gigante"] = {
1218880,
1218881,
1218882,
1218883,
},
["Indumentaria: Vestimentas de tejido inmundo"] = {
1218884,
},
["Indumentaria: Equipo de batalla de maligno abisal"] = {
1218885,
},
["Indumentaria: Malla de escamas ered'ruin"] = {
1218886,
},
["Indumentaria: Armadura de placas de Xoroth"] = {
1218887,
},
["Indumentaria: Vestimentas de chamuscado por el maná"] = {
1218888,
},
["Indumentaria: Paño de terror de bruja de mar"] = {
1218889,
},
["Indumentaria: Togas Puestaluna"] = {
1218890,
},
["Indumentaria: Equipo de batalla del acechador de pellejo aterrador"] = {
1218891,
},
["Indumentaria: Abrigo de pellejo nocturno"] = {
1218892,
},
["Indumentaria: Pellejo óseo del Valle Ámbar"] = {
1218893,
},
["Indumentaria: Cadenas del abrazo de la Pesadilla"] = {
1218894,
},
["Indumentaria: Cadenas de Helheim"] = {
1218895,
},
["Indumentaria: Ataduras de vigía de la oscuridad"] = {
1218896,
},
["Indumentaria: Blindaje plateado de Suramar"] = {
1218897,
},
["Indumentaria: Metal de buzo de Jandvik"] = {
1218898,
},
["Indumentaria: Armadura de placas de sol de defensor de las líneas Ley"] = {
1218899,
},
["Indumentaria: Vestimenta de almas prestadas"] = {
1218900,
},
["Indumentaria: Vestimentas de juramento sanguino"] = {
1218901,
},
["Indumentaria: Vestiduras de noche eterna"] = {
1218902,
},
["Indumentaria: Ataduras de carne hambrienta"] = {
1218903,
},
["Indumentaria: Pellejos sedientos"] = {
1218904,
},
["Indumentaria: Apariencia del acechador nocturno"] = {
1218905,
},
["Indumentaria: Armadura de los elegidos del padre del cielo"] = {
1218906,
},
["Indumentaria: Malla de acero córvido"] = {
1218907,
},
["Indumentaria: Malla de escamas de noche devoradora"] = {
1218908,
},
["Indumentaria: Placa de valor forjada con honor"] = {
1218909,
},
["Indumentaria: Placa de batalla forjada con sangre"] = {
1218910,
},
["Indumentaria: Placas viles de forja nocturna"] = {
1218911,
},
["Indumentaria: Togas inscritas con sueños verdeantes"] = {
1218912,
},
["Indumentaria: Togas inscritas con sueños llameantes"] = {
1218913,
},
["Indumentaria: Vestimentas de vigía de los sueños"] = {
1218914,
},
["Indumentaria: Vestimentas de buscasueños"] = {
1218915,
},
["Indumentaria: Togas de runa de la noche"] = {
1218916,
},
["Indumentaria: Togas de runa de la tierra"] = {
1218917,
},
["Indumentaria: Togas de runa del cielo"] = {
1218918,
},
["Indumentaria: Guardacicatrices dorado de destripador"] = {
1218919,
},
["Indumentaria: Guardacicatrices plateado de destripador"] = {
1218920,
},
["Indumentaria: Equipo de batalla manchado de sangrevil"] = {
1218921,
},
["Indumentaria: Atuendo de batalla de asaltamares"] = {
1218922,
},
["Indumentaria: Atuendo de batalla de asaltaclaros"] = {
1218923,
},
["Indumentaria: Brigantina aérea"] = {
1218926,
},
["Indumentaria: Brigantina marina"] = {
1218928,
},
["Indumentaria: Escamas de batalla de jarl"] = {
1218929,
},
["Indumentaria: Vestimenta de cazador de dracos esmeralda"] = {
1218930,
},
["Indumentaria: Vestimenta de cazador de dracos rubí"] = {
1218931,
},
["Indumentaria: Escamas marcadas por la vileza"] = {
1218932,
},
["Indumentaria: Malla de runas nacidas del Sol"] = {
1218933,
},
["Indumentaria: Dragontina de cumbre alta"] = {
1218934,
},
["Indumentaria: Dragontina de Bosquensueño"] = {
1218935,
},
["Indumentaria: Dragontina de rompesuelos"] = {
1218936,
},
["Indumentaria: Dragontina de igneogusano"] = {
1218937,
},
["Indumentaria: Cuernos de batalla de jarl"] = {
1218939,
},
["Indumentaria: Arnés de guerra de campeón de las tormentas"] = {
1218940,
},
["Indumentaria: Arnés de guerra de Val'kyr"] = {
1218941,
},
["Indumentaria: Placas guardianas esmeralda de defensor del Sueño"] = {
1218942,
},
["Indumentaria: Placa alada del campeón de Valhalas"] = {
1218943,
},
["Indumentaria: Armadura de ruina demoníaca de Argus"] = {
1218944,
},
["Indumentaria: Pellejos estigios"] = {
1218945,
},
["Indumentaria: Vestimentas de sacrificio de Eredath"] = {
1218946,
},
["Indumentaria: Placa de batalla dorada de guardia antoran"] = {
1218947,
},
["Indumentaria: Legado de los forjados por la Luz - Oro Sagrado"] = {
1218949,
},
["Indumentaria: Legado de los forjados por la Luz - Hologemático"] = {
1218950,
},
["Indumentaria: Legado de los forjados por la Luz - Venganza carmesí"] = {
1218951,
},
["Indumentaria: Legado de los shal'dorei - Rojo de los viñedos"] = {
1218952,
},
["Indumentaria: Atavío del hablarrunas de Hrydshal"] = {
1218953,
},
["Indumentaria: Vestiduras del Valle Medialuna"] = {
1218954,
},
["Indumentaria: Togas reales tintas"] = {
1218955,
},
["Indumentaria: Atavío de erudito de las líneas Ley"] = {
1218956,
},
["Indumentaria: Pellejos de Monte Alto"] = {
1218957,
},
["Indumentaria: Cueros de Haustvelt"] = {
1218958,
},
["Indumentaria: Vestimentas de pellejo de sable"] = {
1218959,
},
["Indumentaria: Vestimenta de merodeador de Llothien"] = {
1218960,
},
["Indumentaria: Equipo de batalla de espina aterradora"] = {
1218961,
},
["Indumentaria: Escamas de eternidad recordada"] = {
1218962,
},
["Indumentaria: Armadura laminada de Natormento"] = {
1218963,
},
["Indumentaria: Escamas fluviales de Monte Alto"] = {
1218964,
},
["Indumentaria: Guardia ósea de Cumbretrueno"] = {
1218965,
},
["Indumentaria: Ribeteado de graduado de Nar'thalas"] = {
1218966,
},
["Indumentaria: Placa de batalla de Kal'delar"] = {
1218967,
},
["Indumentaria: Atavío funerario vrykul"] = {
1218968,
},
["Indumentaria: Armadura de tela de cantafatalidades"] = {
1218969,
},
["Indumentaria: Armadura de cuero de vigilante de Arinor"] = {
1218970,
},
["Indumentaria: Armadura de malla de discípulo de Oronaar"] = {
1218971,
},
["Indumentaria: Armadura de placas de guardia del Pretorio"] = {
1218972,
},
["Indumentaria: Atavío de sacerdocio quebrado"] = {
1218973,
},
["Indumentaria: Cueros de plaga lunar"] = {
1218974,
},
["Indumentaria: Equipo de batalla de rompesantuarios"] = {
1218975,
},
["Indumentaria: Placas de guerra de fragmento lunar"] = {
1218976,
},
["Indumentaria: Sedas estigias"] = {
1218977,
},
["Indumentaria: Placa de batalla garothi"] = {
1218978,
},
["Barronato"] = {
1219102,
},
["Gorro de chispazos de Gigachispa"] = {
1219103,
},
["Helicóptero sanitario de Fundisombras"] = {
1220488,
1220605,
},
["Azote de los Aspectos"] = {
1219265,
},
["Último recurso del basureador"] = {
1219294,
1219296,
},
["Añadir chimenea tallada en piedra ornamental"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Patasuave desaliñado"] = {
1219626,
},
["Trago \"ignífugo\""] = {
1219656,
},
["Refresco \"antidescargas\""] = {
1219665,
},
["Cabra de montar negra moteada"] = {
1219705,
},
["Añadir muro estrecho interior de Orgrimmar"] = {
1220524,
},
["Añadir umbral interior de Orgrimmar"] = {
1220525,
},
["Añadir muro interior de Orgrimmar"] = {
1220526,
},
["Añadir pilar interior redondo de Orgrimmar"] = {
1220575,
},
["Añadir pilar interior cuadrado de Orgrimmar"] = {
1220576,
},
["Añadir pilar interior de Ventormenta"] = {
1220599,
},
["Añadir muro estrecho interior de Ventormenta"] = {
1220600,
},
["Añadir muro interior de Ventormenta"] = {
1220601,
},
["Añadir umbral interior de Ventormenta"] = {
1220603,
},
["Lata de amperios"] = {
1220620,
},
["Botella de invisibilidad"] = {
1220621,
},
["11.1.5 Repeatable Event - Dastardly Duos - Potion - Goblet"] = {
1220629,
},
["Escaneo de identidad"] = {
1220638,
},
["Add Decor 533 To Storage"] = {
1220719,
},
["Add Decor 534 To Storage"] = {
1220721,
},
["Add Decor 535 To Storage"] = {
1220724,
},
["Add Decor 536 To Storage"] = {
1220725,
},
["Piedra de hogar explosiva"] = {
1220729,
},
["Revivificación misteriosa"] = {
1220736,
},
["Torq para llevar"] = {
1220759,
},
["Flarendo para llevar"] = {
1220768,
},
["Tasa del buscador"] = {
1220833,
1220837,
1220838,
1220839,
},
["Cangrebum"] = {
1220834,
},
["Reorientador de tuberías de El Gallagio"] = {
1220840,
},
["Conflagración misteriosa"] = {
1220872,
},
["Descarga sistémica misteriosa"] = {
1220895,
},
["Add Decor 562 To Storage"] = {
1220986,
},
["Piedrabum de apostador de El Gallagio"] = {
1220989,
},
["Ligado a la Escarcha misterioso"] = {
1220992,
},
["Fragmentos de temblor misteriosos"] = {
1221007,
},
["Add Decor 64 To Storage"] = {
1221019,
},
["Add Decor 61 To Storage"] = {
1221020,
},
["Add Decor 63 To Storage"] = {
1221021,
},
["Add Decor 65 To Storage"] = {
1221022,
},
["Barniz preciado de conquistador"] = {
1221088,
},
["Laca preciada de conquistador"] = {
1221091,
},
["K'arroc esplendoroso"] = {
1221132,
},
["Fango ritual resonante"] = {
1221145,
},
["Prototipo de A.S.M.R."] = {
1221155,
},
["Oleada de sabiduría misteriosa"] = {
1221184,
},
["Equipo de seguridad de Zo'kita"] = {
1221202,
},
["Mención honorífica de los Hilos Cortados"] = {
1221237,
1238127,
1259728,
},
["Indumentaria: El más listo del pueblo"] = {
1221358,
},
["Cajón de suministros de Minahonda"] = {
1221382,
},
["Voy a tener suerte"] = {
1221429,
1243749,
},
["Indumentaria: El más espabilado del pueblo"] = {
1221443,
},
["Indumentaria: El más apañado del pueblo"] = {
1221444,
},
["Indumentaria: El más duro del pueblo"] = {
1221445,
},
["Lanza de aguja de Luz"] = {
1221696,
1221748,
},
["Tanque triturador de emprendimiento"] = {
1221694,
},
["Atuendo del mapache de los bosques"] = {
1222040,
},
["Atuendo de los bosques del lobo gris"] = {
1222041,
},
["Atuendo del zorro presto"] = {
1222043,
},
["Atuendo del zorro de Gilneas"] = {
1222045,
},
["Parapente a cohete reacondicionado"] = {
1222357,
},
["NUEVA patata caliente goblin"] = {
1222637,
},
["Postura de combate desarmado"] = {
1222727,
},
["Postura de combate armado"] = {
1222733,
},
["Postura de combate mágico"] = {
1222740,
},
["Postura de combate de presa"] = {
1222744,
},
["Contador de puntuación"] = {
1222751,
},
["Quitar punto"] = {
1222754,
},
["Añadir punto"] = {
1222757,
},
["Perrito caliente desechable"] = {
1222833,
},
["Parrilla de un solo uso"] = {
1222834,
},
["Hamburguesa desechable"] = {
1222835,
},
["Cajón de Minahonda"] = {
1222837,
},
["Jarra de cóctel de piña coleccionable"] = {
1222839,
},
["Pedido a medio comer"] = {
1222840,
},
["Corcho cohete de edición limitada"] = {
1222880,
},
["Corcho cáliz de bebida artesanal"] = {
1222884,
},
["Corcho Wellington orgánico"] = {
1222888,
},
["Tesoro marino"] = {
1227082,
},
["Sueños de Freya"] = {
1222954,
},
["Vertigicohetes de Mimiron"] = {
1222955,
},
["Pascal, el perrito maravilla"] = {
1222968,
},
["Visualizador óptico armonizado con las alimañas"] = {
1222969,
},
["Indumentaria: Colección de Cerveza de Trueno"] = {
1223019,
},
["Tarjeta de fidelización de El Gallagio"] = {
1223041,
},
["Terror del páramo"] = {
1223187,
},
["Terror nocturno"] = {
1223191,
},
["Plantar semilla de medianoche"] = {
1223244,
},
["Ofrecer arma"] = {
1223258,
},
["Tratado sobre la sabiduría del consejo"] = {
1223471,
},
["Revientafrancotiradores \"inofensivo\" XL"] = {
1223510,
},
["Piedra vil"] = {
1223534,
},
["Contaminante de cristalvacío"] = {
1223542,
},
["Agente vinculante"] = {
1223543,
},
["Matraz de premonición"] = {
1223544,
},
["Ofrenda de seda"] = {
1223545,
},
["Marca de maldición anhelante"] = {
1223546,
},
["Cuadro exquisito"] = {
1223555,
},
["Daga de infarto"] = {
1223563,
},
["Huevo de vermivil"] = {
1223569,
},
["Diente de skrog"] = {
1223600,
},
["Invocaciones de la Luz"] = {
1227749,
},
["Llamamiento"] = {
1223627,
},
["Escrito sacralizado del abad"] = {
1223886,
},
["Escrito sacralizado del zelote"] = {
1223899,
},
["Escrito sacralizado del cruzado"] = {
1223902,
},
["Escrito sacralizado del clérigo"] = {
1223904,
},
["Dando agua a la serpiente sedienta"] = {
1223969,
},
["Indumentaria: Placas de atracador de la chatarra"] = {
1224030,
},
["Indumentaria: Armamento de explonato"] = {
1224035,
},
["Indumentaria: Equipamiento nitroso"] = {
1224038,
},
["Indumentaria: Arnés de inyector nocivo"] = {
1224040,
},
["Arsenal: armamento de Minahonda"] = {
1224041,
},
["Flotamaná de explorador de profundidades"] = {
1224048,
},
["Glifo de la estrige"] = {
1234336,
1234338,
},
["Indumentaria: Colección de Cerveza de Trueno combada de sha"] = {
1224080,
},
["Piedra de afilar refulgente"] = {
1224328,
1224331,
},
["Contrapeso refulgente"] = {
1224332,
1224333,
},
["Piedra de amolar refulgente"] = {
1224334,
1224335,
},
["Martillo de reparaciones refulgente"] = {
1224338,
},
["Calmando a las serpientes perturbadas"] = {
1224356,
},
["Corte de la hoja maldita"] = {
1224456,
},
["Temblor sombrío"] = {
1224457,
},
["Égida de acechador sombrío"] = {
1224459,
},
["Uno de los devotos"] = {
1234212,
},
["Tock, el can mecanizado"] = {
1224569,
},
["Plantar semilla resistente resplandeciente"] = {
1224738,
},
["Plantar semilla resistente primigenia"] = {
1224758,
},
["Plantar semilla resistente silvestre"] = {
1224759,
},
["Collar del devoto"] = {
1224775,
},
["Bendición de Faol"] = {
1224826,
},
["Fragmento tocado por el Vacío"] = {
1224856,
1224917,
},
["Sigilo rompealmas"] = {
1224870,
},
["Receptáculo de ministro de Arathor"] = {
1224902,
},
["Runa de Devastación crepuscular inferior"] = {
1225074,
},
["Extracto maléfico"] = {
1225126,
},
["Extracto sobre invocaciones oscuras"] = {
1225232,
},
["Extracto sobre rituales de sacrificio"] = {
1225233,
},
["Extracto sobre muerte profética"] = {
1225234,
},
["Equipo de batalla de Llama fría"] = {
1225236,
},
["Atuendo de esmeralda lavanato"] = {
1225238,
},
["Placa de batalla lavanata"] = {
1225239,
},
["Atuendo de citrino lavanato"] = {
1225242,
},
["Sabio de distorsión"] = {
1235207,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Abrir estatuto del vecindario"] = {
1225512,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["Energía de flor de Luz"] = {
1225830,
},
["Add Decor 669 To Storage"] = {
1225837,
},
["Add Decor 670 To Storage"] = {
1225838,
},
["Add Decor 671 To Storage"] = {
1225839,
},
["Add Decor 672 To Storage"] = {
1225840,
},
["Poción de invulnerabilidad"] = {
1225843,
},
["Runa de Vacío resonante superior"] = {
1225873,
},
["Cebo de Canción Eterna majestuoso"] = {
1226226,
},
["Cebo de Zul'Aman majestuoso"] = {
1226227,
},
["Cebo de Harandar majestuoso"] = {
1226228,
},
["Cebo de la Tormenta del Vacío majestuoso"] = {
1226229,
},
["Cebo de gran bestia"] = {
1226230,
},
["Reloj Arcano"] = {
1226081,
},
["Cronocorsario"] = {
1226144,
},
["Cebo de loa de la suerte"] = {
1226157,
1237964,
},
["Resguardo de pescador Amani"] = {
1226159,
1237919,
},
["Cebo de cazador de sangre"] = {
1235486,
1237974,
},
["Cebo de pulpo ominoso"] = {
1226161,
1237965,
},
["Mezcla quel'dorei"] = {
1259657,
},
["Festín floreciente"] = {
1259656,
},
["Celebración de Harandar"] = {
1259658,
},
["Té de hojargenta"] = {
1226194,
},
["Battle for Azeroth Timewalking Marker"] = {
1226276,
},
["Devorador enclenque"] = {
1226298,
},
["Thrrrdgl"] = {
1226305,
},
["Mención de la Orden de Ascuas"] = {
1226352,
},
["Mención del Almirantazgo de la Casa Valiente"] = {
1226353,
},
["Mención del Despertar de la Tormenta"] = {
1226356,
},
["Mención de la Séptima Legión"] = {
1226361,
},
["Mención de los ankoan Hojamarea"] = {
1226379,
},
["Mención de la Expedición de Talanji"] = {
1226390,
},
["Mención de los Voldunai"] = {
1226391,
},
["Mención de los Defensores del Honor"] = {
1226392,
},
["Mención del Imperio Zandalari"] = {
1226399,
},
["Mención de los Desencadenados"] = {
1226400,
},
["Mención de los Campeones de Azeroth"] = {
1226403,
},
["Mención de los Buscadores Tortolianos"] = {
1226405,
},
["Mención de la Resistencia de Pernoóxido"] = {
1226410,
},
["Ada la Dulcérrima"] = {
1226412,
},
["Mención del Acuerdo de Uldum"] = {
1226419,
},
["Lince imperial radiante"] = {
1226421,
},
["Añadir cajón de almacenamiento bendecido por la luna"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Añadir biombo Cenarion"] = {
1226472,
},
["Añadir cama lujosa de Val'sharah"] = {
1226473,
},
["Añadir alfombra rectangular Cenarion"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Añadir escritorio kaldorei"] = {
1226476,
},
["Erizo de la cosecha primaveral"] = {
1226511,
},
["Errante del bosque encantado"] = {
1226531,
},
["Erizo de la cosecha invernal"] = {
1226532,
},
["Erizo de la cosecha otoñal"] = {
1226533,
},
["Anulación Arcana"] = {
1226724,
},
["Nuclimera de Llama fría"] = {
1226740,
},
["Weechi"] = {
1226743,
},
["Escrito sacralizado"] = {
1226749,
},
["Gran cuervo del profeta"] = {
1226760,
},
["Partir astilla de madera de Luz"] = {
1226825,
},
["Nuclimera vilnata"] = {
1226851,
},
["Nuclimera de magma"] = {
1226855,
},
["Nuclimera lavanata"] = {
1226856,
},
["Add Decor 714 To Storage"] = {
1226892,
},
["Add Decor 715 To Storage"] = {
1226893,
},
["Add Decor 716 To Storage"] = {
1226894,
},
["Add Decor 717 To Storage"] = {
1226895,
},
["Add Decor 718 To Storage"] = {
1226896,
},
["Add Decor 719 To Storage"] = {
1226897,
},
["Añadir telescopio del Relicario"] = {
1226898,
},
["Señor Mans"] = {
1226942,
},
["Gran cuervo del archimago"] = {
1226983,
},
["Estandarte despiadado"] = {
1227030,
},
["Podio de ganador"] = {
1227063,
},
["Malabola picante"] = {
1227066,
},
["Tyrannotortus"] = {
1227076,
},
["Add Decor 721 To Storage"] = {
1227129,
},
["Add Decor 722 To Storage"] = {
1227130,
},
["Add Decor 723 To Storage"] = {
1227131,
},
["Add Decor 724 To Storage"] = {
1227132,
},
["Add Decor 725 To Storage"] = {
1227133,
},
["Cebo del Vacío"] = {
1227158,
},
["Añadir candelabro de hierro forjado"] = {
1227187,
},
["Heraldo de Sa'bak"] = {
1227192,
},
["Runa de Estrellas del infinito superiores"] = {
1227206,
},
["Bendecido por Sa'bak"] = {
1227251,
},
["Runa de Herida sangrante superior"] = {
1227288,
},
["Runa de Apéndice retorcido superior"] = {
1227294,
},
["Runa del Ritual del Vacío superior"] = {
1227311,
},
["Estandarte de la Radiancia de la Llama"] = {
1227383,
},
["Invocar huérfano de Khaz Algar"] = {
1227498,
},
["Tentáculo cuestionable"] = {
1227612,
},
["Disipador de sombras"] = {
1227652,
},
["Add Decor 744 To Storage"] = {
1227716,
},
["Reforjar máscara del némesis"] = {
1227781,
},
["Añadir jarra de madera"] = {
1227826,
},
["Añadir bandeja de queso y mina de Dorn"] = {
1227834,
},
["Añadir escrito sobre nihilismo crepuscular abierto"] = {
1227842,
},
["Añadir escrito sobre nihilismo crepuscular"] = {
1227844,
},
["Añadir sillón de amor iluminado del Incontinental"] = {
1227997,
},
["Añadir sillón del Incontinental bien iluminado"] = {
1227998,
},
["Cuerno de guerra rúnico"] = {
1228128,
},
["Campana de repicar incesante antigua"] = {
1228183,
},
["Campana de repicar interminable maldita"] = {
1228200,
},
["Indumentaria: Atuendo de portaespíritus"] = {
1228299,
},
["Indumentaria: Atuendo de portaalmas"] = {
1228320,
},
["Indumentaria: Atuendo de runa del espíritu"] = {
1228323,
},
["Indumentaria: Atuendo de runa del alma"] = {
1228326,
},
["Arsenal: colección tocada por los espíritus"] = {
1228332,
},
["Arsenal: colección tocada por el alma"] = {
1228334,
},
["Fibra energizante pura"] = {
1228338,
},
["Fibra precisa pura"] = {
1228342,
},
["Fibra de destreza pura"] = {
1228343,
},
["Fibra cronomántica pura"] = {
1228344,
},
["Lince marcado por el Vacío"] = {
1228865,
},
["Forro de seda de fuego solar"] = {
1228960,
1241711,
},
["Forro de tejido Arcano"] = {
1228961,
1283697,
},
["Mono de alquimia de artesano elegante"] = {
1228962,
},
["Gorro de cocina de artesano elegante"] = {
1228963,
},
["Sombrero de encantamiento de artesano elegante"] = {
1228964,
},
["Sombrero de pesca de artesano elegante"] = {
1228965,
},
["Sombrero de herboristería de artesano elegante"] = {
1228966,
},
["Toga de sastrería de artesano elegante"] = {
1228967,
},
["Hilo de hechizo de seda de fuego solar"] = {
1228974,
1229437,
1229442,
},
["Hilo de hechizo de tejido Arcano"] = {
1228975,
1229453,
1229454,
},
["Hilo de hechizo de lino brillante"] = {
1229456,
1229457,
},
["Fajín de fuego solar"] = {
1228987,
1241503,
},
["Cordón de tejido Arcano"] = {
1228988,
1241529,
},
["Braciles de tela de competidor thalassiano"] = {
1228989,
},
["Capa de tela de competidor thalassiano"] = {
1228990,
},
["Guantes de tela de competidor thalassiano"] = {
1228991,
},
["Caperuza de tela de competidor thalassiano"] = {
1228992,
},
["Leotardos de tela de competidor thalassiano"] = {
1228993,
},
["Fajín de tela de competidor thalassiano"] = {
1228994,
},
["Hombreras de tela de competidor thalassiano"] = {
1228995,
},
["Botines de tela de competidor thalassiano"] = {
1228996,
},
["Guerrera de tela de competidor thalassiano"] = {
1228997,
},
["Cortinas de Lunargenta"] = {
1229000,
},
["Alfombra de Telogrus exuberante"] = {
1229001,
},
["Cojín de salón de Lunargenta lujoso"] = {
1229002,
},
["Cama de felpa de Lunargenta"] = {
1229003,
},
["Añadir alfombra redonda de los Renegados"] = {
1229067,
},
["Murciélago vil guardia de sangre"] = {
1229264,
},
["Murciélago vil cazasangre"] = {
1229276,
},
["Murciélago vil resucitado"] = {
1229278,
},
["Murciélago vil pesteceniza"] = {
1229283,
},
["Murciélago vil olvidado"] = {
1229286,
},
["Murciélago vil desdichado"] = {
1229288,
},
["Lince mensajero"] = {
1229295,
},
["Cachito"] = {
1229381,
},
["Bocadito"] = {
1229382,
},
["Espada de competidor thalassiano"] = {
1229630,
},
["Espada magna de competidor thalassiano"] = {
1229631,
},
["Pincho de competidor thalassiano"] = {
1229632,
},
["Machacador de competidor thalassiano"] = {
1229633,
},
["Baluarte de competidor thalassiano"] = {
1229634,
},
["Máxima de competidor thalassiano"] = {
1229635,
},
["Cuchillo de competidor thalassiano"] = {
1229636,
},
["Piqueta de competidor thalassiano"] = {
1229637,
},
["Guardabrazos de placas de competidor thalassiano"] = {
1229638,
},
["Guardarrenes de placas de competidor thalassiano"] = {
1229639,
},
["Espaldares de placas de competidor thalassiano"] = {
1229640,
},
["Yelmo de placas de competidor thalassiano"] = {
1229641,
},
["Guanteletes de placas de competidor thalassiano"] = {
1229642,
},
["Escarpes de placas de competidor thalassiano"] = {
1229643,
},
["Grebas de placas de competidor thalassiano"] = {
1229644,
},
["Coraza de placas de competidor thalassiano"] = {
1229645,
},
["Despedida de magister"] = {
1229647,
},
["Hoja de guerra de Caballero de sangre"] = {
1229648,
},
["Garra forjada con flores"] = {
1229649,
},
["Cuchillo de ritual de magister"] = {
1229650,
},
["Espada de maná de magister"] = {
1229651,
},
["Piedad de Caballero de sangre"] = {
1229652,
},
["Ímpetu de Caballero de sangre"] = {
1229653,
},
["Cuchilla de magister"] = {
1229654,
},
["Gran hacha forjada con flores"] = {
1229655,
},
["Rueda de llama del Vacío"] = {
1229679,
},
["Asiento de pellejo de jabalí de mortocicleta"] = {
1229680,
},
["Manillares de guadaña y calavera"] = {
1229682,
},
["Cristal de Vacío latente"] = {
1229690,
},
["Motor de cuatro cilindros forjado en el Vacío"] = {
1229691,
},
["Sistema de escape de mortocicleta"] = {
1229702,
},
["Gafas de tela de competidor thalassiano"] = {
1229908,
},
["Óptica de cuero de competidor thalassiano"] = {
1229909,
},
["Visor de malla de competidor thalassiano"] = {
1229910,
},
["Guarda de placas de competidor thalassiano"] = {
1229911,
},
["Esposas de tela de competidor thalassiano"] = {
1229912,
},
["Muñequeras de cuero de competidor thalassiano"] = {
1229913,
},
["Eslabones de malla de competidor thalassiano"] = {
1229914,
},
["Ataduras de placas de competidor thalassiano"] = {
1229915,
},
["Llavero de la suerte"] = {
1246298,
1246299,
},
["Cebos explosivos de tobillo cinéticos"] = {
1246302,
1246308,
},
["CH1T0N, cachorro despreocupado"] = {
1259648,
},
["B1P, Carbonizador de Almas"] = {
1246309,
},
["Enlace de alma de emergencia"] = {
1259644,
1259646,
},
["Misiva thalassiana de destreza"] = {
1230043,
},
["Misiva thalassiana de percepción"] = {
1230044,
},
["Misiva thalassiana de sutileza"] = {
1230045,
},
["Misiva thalassiana de velocidad de fabricación"] = {
1230046,
},
["Misiva thalassiana de multifabricación"] = {
1230047,
},
["Misiva thalassiana de ingenio"] = {
1230048,
},
["Misiva thalassiana de inventiva"] = {
1230049,
},
["Runa vantus: Radiante"] = {
1276340,
1276471,
},
["Contrato: La Corte de Lunargenta"] = {
1230051,
1241690,
1241691,
},
["Contrato: La Tribu Amani"] = {
1230052,
1241981,
1241984,
},
["Contrato: Los Hara'ti"] = {
1230053,
1241982,
1241985,
},
["Contrato: La Singularidad"] = {
1230054,
1241983,
1241986,
},
["Lámpara de competidor thalassiano"] = {
1230064,
},
["Bastón de competidor thalassiano"] = {
1230065,
},
["Pilar de competidor thalassiano"] = {
1230066,
},
["Emblema de competidor thalassiano"] = {
1230067,
},
["Insignia de prontitud de competidor thalassiano"] = {
1230068,
},
["Medallón de competidor thalassiano"] = {
1230069,
},
["Da la talla: Más trastos que nadie"] = {
1230131,
},
["Da la talla: Racha de supervivencia más larga"] = {
1230133,
},
["Da la talla: Mayor tiempo en el punto de mira"] = {
1230134,
},
["Da la talla: Mayor cantidad de metros recorridos"] = {
1230135,
},
["Da la talla: Qué de trastos"] = {
1230136,
},
["Da la talla: Racha de supervivencia actual"] = {
1230138,
},
["Da la talla: Tiempo en el punto de mira"] = {
1230139,
},
["Da la talla: Metros recorridos en el último encuentro"] = {
1230140,
},
["Grilletes de alma de observador"] = {
1230281,
1230285,
1231065,
},
["Diamante de Canción Eterna poderoso"] = {
1230470,
},
["Diamante de Canción Eterna telúrico"] = {
1230471,
},
["Diamante de Canción Eterna estoico"] = {
1230472,
},
["Diamante de Canción Eterna indescifrable"] = {
1230473,
},
["Iris de enfoque prismático"] = {
1230477,
1251906,
},
["Bandolera de gemas estabilizadora"] = {
1230478,
1251905,
},
["Sortija de adorador de loa"] = {
1230479,
1251904,
},
["Sello de bendiciones de Azeroth"] = {
1230487,
1251902,
},
["Torque de fénix thalassiano"] = {
1230488,
1251815,
},
["Cristal de encantador sin'dorei"] = {
1230495,
},
["Lentes de aumento de joyero sin'dorei"] = {
1230496,
},
["Lupa para mano derecha mejorada"] = {
1230497,
},
["Anteojos de escriba sin'dorei"] = {
1230498,
},
["Cáliz de monologuista"] = {
1235258,
},
["Heliotropo decidido"] = {
1230500,
},
["Heliotropo cognitivo"] = {
1230501,
},
["Heliotropo imperecedero"] = {
1230502,
},
["Sello de competidor thalassiano"] = {
1230503,
},
["Amuleto de competidor thalassiano"] = {
1230504,
},
["Mordisquillos"] = {
1230550,
},
["Faltriquera de blasones etéreos con runas"] = {
1230660,
},
["Bolsa de blasones etéreos tallados"] = {
1230662,
},
["Faltriquera de blasones etéreos desgastados"] = {
1230663,
},
["Cúmulo glorioso de blasones etéreos dorados"] = {
1230665,
},
["Mochila de celebración de blasones etéreos con runas"] = {
1230667,
},
["Bolsa triunfante de blasones etéreos tallados"] = {
1230668,
},
["Add [DNT] Test Standing Lamp to storage"] = {
1230677,
},
["Add [DNT] Test Folk Plain Door to storage"] = {
1230678,
},
["Add [DNT] Test Rugged Fireplace to storage"] = {
1230679,
},
["Add [DNT] Test Folk Small Chandelier to storage"] = {
1230680,
},
["Add [DNT] Test Folk Large Chandelier to storage"] = {
1230681,
},
["Pies de flota del Frontal de la Muerte"] = {
1230766,
1237362,
},
["Empalizada de caballero comandante"] = {
1230767,
1237608,
},
["Anzuelo del Frontal de la Muerte"] = {
1230768,
1250529,
},
["Martillo de herrería forjado por el sol"] = {
1230769,
},
["Preservación de luz"] = {
1235568,
},
["Poción de temeridad"] = {
1230859,
1236994,
},
["Jarabe de abandono rampante"] = {
1236998,
},
["Poción de sueños devorados"] = {
1239479,
},
["Poción de fanatismo"] = {
1238443,
},
["Extracto Amani"] = {
1230864,
1263074,
},
["Poción de maná imbuida de Luz"] = {
1236648,
},
["Poción de sanación de Lunargenta"] = {
1234768,
},
["Potencial de luz"] = {
1236616,
},
["Ampolla de sutileza haranir"] = {
1236767,
},
["Ampolla de inventiva haranir"] = {
1239755,
},
["Ampolla de percepción haranir"] = {
1230873,
1236763,
},
["Frasco de resistencia thalassiana"] = {
1235057,
},
["Frasco de los Magistri"] = {
1235108,
},
["Frasco de los Caballeros de sangre"] = {
1235110,
},
["Frasco del Sol Devastado"] = {
1235111,
},
["Frasco sañoso de honor thalassiano"] = {
1230883,
1239355,
},
["Piedra de alquimista de magister"] = {
1280591,
},
["Añadir barril de Elodar"] = {
1230952,
},
["Añadir cajón de Argus"] = {
1230953,
},
["Añadir alfombra rectangular de Lordaeron"] = {
1230972,
},
["Añadir blandón con pinchos de los Renegados"] = {
1230976,
},
["Añadir blandón con pinchos de los Renegados grande"] = {
1230977,
},
["Ofrecer juguete artesanal"] = {
1231045,
},
["Cebo de engullestrellas enroscado"] = {
1231090,
},
["Batería k'areshi agotada"] = {
1231099,
1231107,
},
["Zarpapresta"] = {
1231110,
},
["Sudario de maná velado"] = {
1231217,
},
["Resguardo de maná velado"] = {
1231220,
},
["Cámara SELFI confiscada"] = {
1231357,
},
["Añadir silla acolchada elegante"] = {
1231527,
},
["Añadir taburete de pie acolchado elegante"] = {
1231528,
},
["Añadir cómoda de madera elegante"] = {
1231531,
},
["Añadir mesilla elegante pequeña"] = {
1231532,
},
["Añadir expositor de armas ornamental"] = {
1231533,
},
["Añadir barril élfico elegante"] = {
1231534,
},
["Añadir cajón de madera élfico abierto"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["¡Mirad!"] = {
1269949,
},
["Jardín de arena reshii en miniatura"] = {
1231665,
},
["Indumentaria: Envolturas de hablarrunas"] = {
1231729,
},
["Indumentaria: Envolturas de Natormento"] = {
1231730,
},
["Indumentaria: Manteos de cazador de la Legión"] = {
1231731,
},
["Indumentaria: Capas del Combatiente perdido"] = {
1231732,
},
["Indumentaria: Capas del Gladiador perdido"] = {
1231733,
},
["Indumentaria: Sudarios de Azj'Aqir"] = {
1231734,
},
["Indumentaria: Mantones de pelaje druídicos"] = {
1231735,
},
["Indumentaria: Sudarios de las vermis de la muerte perdidas"] = {
1231736,
},
["Indumentaria: Capas del batallador vil"] = {
1231737,
},
["Indumentaria: Capas del Gladiador de piel de hierro"] = {
1231738,
},
["Indumentaria: Capas de conocimiento sedoso"] = {
1231739,
},
["Indumentaria: Capas sedosas de categoría de Dalaran"] = {
1231740,
},
["Indumentaria: Mantones de noche devoradora"] = {
1231741,
},
["Indumentaria: Mantones de galas eredar"] = {
1231742,
},
["Indumentaria: Capas de ruina demoníaca de Argus"] = {
1231743,
},
["Indumentaria: Capas de guardia antoran"] = {
1231744,
},
["Indumentaria: Manteos de batalla eredar"] = {
1231745,
},
["Indumentaria: Capas de las Montañas Verdes"] = {
1231746,
},
["Piedra angular fragmentada"] = {
1231856,
},
["Añadir alfombra de salón de Ventormenta"] = {
1231895,
},
["Arsenal: conjunto de armas de guardia de Ventormenta para niños"] = {
1231936,
},
["Arsenal: conjunto de armas de guardia de Orgrimmar para niños"] = {
1231938,
},
["Xy'bucha desvinculada"] = {
1231999,
},
["Cinta favorita de Mascador"] = {
1232024,
},
["Atuendo de borrasca reforzada"] = {
1232072,
},
["Atuendo de niebla ceñida"] = {
1232075,
},
["Atuendo de días lluviosos"] = {
1232081,
},
["Atuendo impermeable"] = {
1232085,
},
["Bufas del primer sátiro"] = {
1232194,
},
["Importaciones Mercasombra"] = {
1232229,
},
["Represalia temporal"] = {
1234418,
1234419,
1234420,
1234421,
},
["Indumentaria: Chándal de medianoche"] = {
1232362,
},
["Indumentaria: Chándal azur"] = {
1232368,
},
["Indumentaria: Chándal sepia"] = {
1232370,
},
["Indumentaria: Chándal verdeante"] = {
1232371,
},
["Indumentaria: Chándal nebuloso"] = {
1232372,
},
["Indumentaria: Chándal profundo"] = {
1232373,
},
["Indumentaria: Chándal de camuflaje"] = {
1232374,
},
["Indumentaria: Chándal ladrillo"] = {
1232375,
},
["Indumentaria: Chándal alegre"] = {
1232439,
},
["Indumentaria: Chándal desteñido"] = {
1232440,
},
["Indumentaria: Chándal zanahoria"] = {
1232441,
},
["Indumentaria: Chándal rosado"] = {
1232443,
},
["Indumentaria: Chándal ciruela"] = {
1232444,
},
["Indumentaria: Chándal carmesí"] = {
1232445,
},
["Indumentaria: Chándal violeta"] = {
1232446,
},
["Indumentaria: Chándal acuático"] = {
1232447,
},
["Indumentaria: Chándal nevado"] = {
1232448,
},
["Indumentaria: Chándal soleado"] = {
1232449,
},
["Recuerdo de época"] = {
1232494,
1232497,
1232499,
1232502,
1232504,
1233308,
1233309,
1233310,
1233311,
1233312,
1233313,
1233314,
1233315,
1233316,
1233317,
1233318,
1233322,
1233323,
1233324,
1233325,
1233326,
1233327,
1233328,
1233329,
1233330,
1233331,
1233332,
1233333,
1233334,
1233335,
1233336,
1233337,
},
["Colocando el globo aerostático de festival"] = {
1232535,
},
["Esquife marino azur"] = {
1232666,
},
["Seda viviente de Loom'ithar"] = {
1232719,
1232721,
},
["Orden del rey-nexo"] = {
1232776,
},
["Forja ritual de Araz"] = {
1232797,
1232802,
},
["[DNT] Loot Bronze Simulacrum"] = {
1232939,
},
["Purificación de banda guerrera"] = {
1232960,
1232961,
},
["Transportando tuercas y tornillos"] = {
1233115,
},
["Iluminante entrópico"] = {
1233132,
},
["Contenedor enraizado"] = {
1233133,
},
["Incensario de humo solar"] = {
1233135,
},
["Piedra de falla"] = {
1233136,
},
["Conservantes haranir"] = {
1233137,
},
["Fuente de la Aguja de Lunargenta"] = {
1233138,
},
["Grímpola de Leyenda Astral"] = {
1233142,
},
["Runa de Devastación crepuscular superior"] = {
1233223,
},
["Depósito de Información Segura Contenida y Organizada"] = {
1233262,
1233515,
1236137,
1236138,
},
["Runa de Vacío resonante inferior"] = {
1233355,
},
["Runa de Estrellas del infinito inferiores"] = {
1233375,
},
["Núcleo Arcano erradicador"] = {
1233384,
},
["Runa de Herida sangrante inferior"] = {
1233385,
},
["Runa de Apéndice retorcido inferior"] = {
1233392,
},
["Runa del Ritual del Vacío inferior"] = {
1233394,
},
["K'arroc umbrío"] = {
1233511,
},
["Alapresta k'arroc"] = {
1233516,
},
["K'arroc de lavanda"] = {
1233518,
},
["Crear equipo esencial"] = {
1233528,
},
["Escarchahuesos"] = {
1233542,
},
["Trepador del Vacío de rubí"] = {
1233546,
},
["Trepador del Vacío ácido"] = {
1233547,
},
["Prisma abisal implacable"] = {
1233553,
1233556,
},
["Agapito Azulito"] = {
1233559,
},
["Lomopizarra curioso"] = {
1233561,
},
["Arco etéreo en fase"] = {
1235082,
},
["[DNT] Equip Artifact"] = {
1233913,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
},
["Cascada carmesí de Lana'thel"] = {
1233925,
},
["Añadir alfombra de piel de oso de Loch Modan"] = {
1234094,
},
["Añadir banco de madera recia"] = {
1234097,
},
["Desvelar ilusión"] = {
1248257,
},
["[DNT] Artifact Weapon"] = {
1263415,
},
["Entereza de los Monte Alto"] = {
1234286,
1234433,
1234434,
1234435,
},
["Dracohalcón alavacío"] = {
1234303,
},
["Dracohalcón alaluz"] = {
1234305,
},
["¡Soy mis cicatrices!"] = {
1234358,
1234359,
1234360,
1234361,
},
["Toque de malicia"] = {
1234363,
1234364,
1234365,
1234366,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234411,
},
["Almas de los graznidos"] = {
1234428,
1234429,
1234430,
1234431,
},
["Puerta etérea vinculada al maná"] = {
1234526,
},
["Devoraestrellas desvinculado"] = {
1234573,
},
["Alesperanza"] = {
1234588,
},
["Plumaldición"] = {
1234591,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bench01.m2 - DUPLICATE do not use"] = {
1234604,
},
["Añadir expositor de armas ornamental de pie"] = {
1234621,
},
["Añadir silla haranir recia"] = {
1234623,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Chair01_SitMedium.m2"] = {
1234624,
},
["Añadir alfombra roja de Dazar'alor"] = {
1234634,
},
["[DNT] [AUTOGEN] Add Decor 1171 To Storage"] = {
1234637,
},
["Añadir farol con gemas de Canción Eterna"] = {
1234639,
},
["Añadir alfombra azul de Dazar'alor"] = {
1234646,
},
["Añadir expositor de armas Zandalari"] = {
1234663,
},
["Pilón de defensa de los etéreos"] = {
1238119,
},
["Fragmentos de cristal reshii"] = {
1234687,
},
["Pugna de ren'dorei"] = {
1234710,
},
["Antena astral"] = {
1234714,
},
["Trepador del Vacío sañoso"] = {
1234820,
1234821,
},
["Ixthal el Observadorín"] = {
1234822,
},
["Destrero escalofriante de alma en pena"] = {
1234859,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Fountain01.m2 - DUPLICATE do not use"] = {
1234882,
},
["Aumento de los etéreos"] = {
1234969,
},
["Grrloc grandioso"] = {
1234971,
},
["Núcleo de Vacío diamantino"] = {
1234996,
},
["1237974"] = {
1235169,
},
["Añadir alfombra élfica circular"] = {
1235196,
},
["Añadir alfombra élfica rectangular"] = {
1235197,
},
["Abrazo de vinculador de almas"] = {
1235218,
1235425,
},
["Filamento de anomalía"] = {
1235221,
1235485,
},
["Marca de ira incesante"] = {
1235225,
},
["Paquete de aventurero sorpresa de Khaz Algar"] = {
1235243,
},
["Indumentaria: Atuendo profético de gran maestro"] = {
1235265,
},
["Alaridos de un cielo olvidado"] = {
1235272,
},
["Indumentaria: Atuendo profundo de gran maestro"] = {
1235277,
},
["Indumentaria: Atuendo real de gran maestro"] = {
1235280,
},
["Indumentaria: Atuendo de humo de gran maestro"] = {
1235282,
},
["Añadir rueda hidráulica tauren"] = {
1235288,
},
["Floración de acuario"] = {
1235333,
},
["Sigilo de la caza cósmica"] = {
1235360,
},
["Latigazo místico de Naazindhri"] = {
1235387,
},
["Muñeco de nieve jubiloso"] = {
1235401,
},
["Gracia reshii"] = {
1235409,
1254904,
1254905,
1254906,
},
["Añadir mesa rectangular de Minahonda"] = {
1235431,
},
["Añadir escritorio ostentoso de jefe de cártel"] = {
1235440,
},
["Añadir alfombra de piel de zhebra"] = {
1235446,
1310965,
},
["Añadir cofre de madera reforzado"] = {
1235453,
},
["Añadir alfombra tejida tauren"] = {
1235454,
},
["Añadir alfombra del Alto de los Ancestros"] = {
1235455,
},
["Añadir cortinas de Lunargenta atadas a la izquierda"] = {
1235456,
},
["Añadir cortinas de Lunargenta atadas a la derecha"] = {
1235457,
},
["Fruslería de floración"] = {
1235484,
},
["Núcleo del Devoratodo"] = {
1235500,
},
["Águila Monte Alto nevada"] = {
1235513,
},
["Añadir molino de viento tauren"] = {
1235521,
},
["Proyector pérfido"] = {
1235557,
1244636,
},
["Indumentaria: Colección emplumada del archimago"] = {
1235693,
},
["Indumentaria: Colección emplumada del profeta"] = {
1235696,
},
["Añadir canapé acolchado elegante"] = {
1235725,
},
["Tablero profético de gran maestro"] = {
1235756,
},
["Tablero profundo de gran maestro"] = {
1235763,
},
["Pilón etérico"] = {
1235780,
},
["Tablero real de gran maestro"] = {
1235803,
},
["Tablero de humo de gran maestro"] = {
1235806,
},
["Destrero grotesco de los Renegados"] = {
1235817,
},
["Destrero de alma en pena gemebunda"] = {
1235819,
},
["Trotador maldito por la fe"] = {
1235820,
},
["[DNT] - Destroy Item & remove auras - Pretzel Bag"] = {
1235863,
1240503,
},
["Mage Spellslinger 11.2 Class Set 2pc"] = {
1235959,
},
["Mage Sunfury 11.2 Class Set 2pc"] = {
1235962,
},
["Mage Frostfire 11.2 Class Set 2pc"] = {
1235963,
},
["Mage Spellslinger 11.2 Class Set 4pc"] = {
1235964,
},
["Mage Sunfury 11.2 Class Set 4pc"] = {
1235965,
},
["Mage Frostfire 11.2 Class Set 4pc"] = {
1235966,
},
["Contrato: El Fideicomiso de K'aresh"] = {
1235985,
1235987,
1235988,
1236170,
},
["Encantar torso: Marca de Nalorakk"] = {
1236054,
},
["Encantar yelmo: Maleficio de parasitismo"] = {
1236055,
},
["Encantar yelmo: Maleficio de parasitismo potenciado"] = {
1236056,
},
["Encantar botas: Destreza de lince"] = {
1236057,
},
["Encantar anillo: Maestría Amani"] = {
1236058,
},
["Encantar anillo: Ojos del águila"] = {
1236059,
},
["Encantar anillo: Maestría de Zul'jin"] = {
1236060,
},
["Encantar hombros: Vuelo del águila"] = {
1236061,
},
["Encantar hombros: Presteza de Akil'zon"] = {
1236062,
},
["Encantar herramienta: Percepción Amani"] = {
1236063,
},
["Encantar herramienta: Ingenio Amani"] = {
1236064,
},
["Encantar arma: Fuerza de Halazzi"] = {
1236065,
},
["Encantar arma: Precisión de Jan'alai"] = {
1236066,
},
["Encantar arma: Ira de rabioso"] = {
1236067,
},
["Encantar torso: Marca del celador de raíces"] = {
1236068,
},
["Encantar torso: Marca del alma-mundo"] = {
1236069,
},
["Encantar yelmo: Bendición de velocidad"] = {
1236070,
},
["Encantar yelmo: Bendición de velocidad potenciada"] = {
1236071,
},
["Encantar botas: Raíces de Shaladrassil"] = {
1236072,
},
["Encantar anillo: Cólera de la Naturaleza"] = {
1236073,
},
["Encantar anillo: Furia de la Naturaleza"] = {
1236074,
},
["Encantar hombros: Gracia de la Naturaleza"] = {
1236075,
},
["Encantar hombros: Gracia de Amirdrassil"] = {
1236076,
},
["Encantar herramienta: Sutileza haranir"] = {
1236077,
},
["Encantar herramienta: Multifabricación haranir"] = {
1236078,
},
["Encantar arma: Cuna del alma-mundo"] = {
1236079,
},
["Encantar arma: Égida del alma-mundo"] = {
1236080,
},
["Encantar arma: Tenacidad del alma-mundo"] = {
1236081,
},
["Encantar torso: Marca del magister"] = {
1236082,
},
["Encantar yelmo: Runa de evasión"] = {
1236083,
},
["Encantar yelmo: Runa de evasión potenciada"] = {
1236084,
},
["Encantar botas: Cacería de errante"] = {
1236085,
},
["Encantar anillo: Celeridad thalassiana"] = {
1236086,
},
["Encantar anillo: Versatilidad thalassiana"] = {
1236087,
},
["Encantar anillo: Prontitud de Lunargenta"] = {
1236088,
},
["Encantar anillo: Tenacidad de Lunargenta"] = {
1236089,
},
["Encantar hombros: Recuperación thalassiana"] = {
1236090,
},
["Encantar hombros: Alivio de Lunargenta"] = {
1236091,
},
["Encantar herramienta: Destreza sin'dorei"] = {
1236092,
},
["Encantar herramienta: Inventiva ren'dorei"] = {
1236093,
},
["Encantar arma: Llamas de los sin'dorei"] = {
1236094,
},
["Encantar arma: Agudeza de los ren'dorei"] = {
1236095,
},
["Encantar arma: Maestría Arcana"] = {
1236097,
},
["Adorno ilusorio: Luz floreciente"] = {
1236098,
1291455,
1291459,
},
["Adorno ilusorio: Abrazo de la Naturaleza"] = {
1236099,
1291464,
1291466,
},
["Adorno ilusorio: Tocado por el Vacío"] = {
1236100,
1291460,
1291465,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Rowboat01.m2"] = {
1236248,
},
["Añadir mesa elegante rectangular"] = {
1236249,
},
["Death Knight Deathbringer 11.2 Class Set 2pc"] = {
1236253,
},
["Death Knight Deathbringer 11.2 Class Set 4pc"] = {
1236254,
},
["Death Knight San'layn 11.2 Class Set 2pc"] = {
1236259,
},
["Death Knight San'layn 11.2 Class Set 4pc"] = {
1236260,
},
["Dragón nimbo erudito de Shaohao"] = {
1236262,
},
["Indumentaria: Atuendo de contrabandista de los Gobernalle"] = {
1236309,
},
["Ver siguiente aventura"] = {
1258142,
},
["Druid Druid of the Claw 11.2 Class Set 4pc"] = {
1236330,
},
["Druid Druid of the Claw 11.2 Class Set 2pc"] = {
1236331,
},
["Druid Elune's Chosen 11.2 Class Set 2pc"] = {
1236332,
},
["Druid Elune's Chosen 11.2 Class Set 4pc"] = {
1236333,
},
["Druid Keeper of the Grove 11.2 Class Set 2pc"] = {
1236334,
},
["Druid Keeper of the Grove 11.2 Class Set 4pc"] = {
1236336,
},
["Druid Wildstalker 11.2 Class Set 2pc"] = {
1236337,
},
["Druid Wildstalker 11.2 Class Set 4pc"] = {
1236338,
},
["Death Knight Rider of the Apocalypse 11.2 Class Set 2pc"] = {
1236355,
},
["Death Knight Rider of the Apocalypse 11.2 Class Set 4pc"] = {
1236356,
},
["Demon Hunter Aldrachi Reaver 11.2 Class Set 2pc"] = {
1236358,
},
["Demon Hunter Aldrachi Reaver 11.2 Class Set 4pc"] = {
1236360,
},
["Demon Hunter Fel-Scarred 11.2 Class Set 2pc"] = {
1236361,
},
["Demon Hunter Fel-Scarred 11.2 Class Set 4pc"] = {
1236362,
},
["Evoker Flameshaper 11.2 Class Set 2pc"] = {
1236364,
},
["Evoker Flameshaper 11.2 Class Set 4pc"] = {
1236365,
},
["Evoker Scalecommander 11.2 Class Set 2pc"] = {
1236366,
},
["Evoker Scalecommander 11.2 Class Set 4pc"] = {
1236367,
},
["Evoker Chronowarden 11.2 Class Set 2pc"] = {
1236368,
},
["Evoker Chronowarden 11.2 Class Set 4pc"] = {
1236369,
},
["Hunter Dark Ranger 11.2 Class Set 2pc"] = {
1236370,
},
["Hunter Dark Ranger 11.2 Class Set 4pc"] = {
1236371,
},
["Hunter Pack Leader 11.2 Class Set 2pc"] = {
1236372,
},
["Hunter Pack Leader 11.2 Class Set 4pc"] = {
1236373,
},
["Hunter Sentinel 11.2 Class Set 2pc"] = {
1236374,
},
["Hunter Sentinel 11.2 Class Set 4pc"] = {
1236375,
},
["Monk Master of Harmony 11.2 Class Set 2pc"] = {
1236377,
},
["Monk Master of Harmony 11.2 Class Set 4pc"] = {
1236378,
},
["Monk Shado-Pan 11.2 Class Set 2pc"] = {
1236379,
},
["Monk Shado-Pan 11.2 Class Set 4pc"] = {
1236380,
},
["Monk Conduit of the Celestials 11.2 Class Set 2pc"] = {
1236381,
},
["Monk Conduit of the Celestials 11.2 Class Set 4pc"] = {
1236382,
},
["Paladin Herald of the Sun 11.2 Class Set 2pc"] = {
1236383,
},
["Paladin Herald of the Sun 11.2 Class Set 4pc"] = {
1236384,
},
["Paladin Lightsmith 11.2 Class Set 2pc"] = {
1236389,
},
["Paladin Lightsmith 11.2 Class Set 4pc"] = {
1236390,
},
["Paladin Templar 11.2 Class Set 2pc"] = {
1236391,
},
["Paladin Templar 11.2 Class Set 4pc"] = {
1236392,
},
["Priest Oracle 11.2 Class Set 2pc"] = {
1236394,
},
["Priest Oracle 11.2 Class Set 4pc"] = {
1236395,
},
["Priest Voidweaver 11.2 Class Set 2pc"] = {
1236396,
},
["Priest Voidweaver 11.2 Class Set 4pc"] = {
1236397,
},
["Priest Archon 11.2 Class Set 2pc"] = {
1236398,
},
["Priest Archon 11.2 Class Set 4pc"] = {
1236399,
},
["Rogue Deathstalker 11.2 Class Set 2pc"] = {
1236400,
},
["Rogue Deathstalker 11.2 Class Set 4pc"] = {
1236401,
},
["Rogue Fatebound 11.2 Class Set 2pc"] = {
1236402,
},
["Rogue Fatebound 11.2 Class Set 4pc"] = {
1236403,
},
["Rogue Trickster 11.2 Class Set 2pc"] = {
1236404,
},
["Rogue Trickster 11.2 Class Set 4pc"] = {
1236405,
},
["Shaman Farseer 11.2 Class Set 2pc"] = {
1236406,
},
["Shaman Farseer 11.2 Class Set 4pc"] = {
1236407,
},
["Shaman Stormbringer 11.2 Class Set 2pc"] = {
1236408,
},
["Shaman Stormbringer 11.2 Class Set 4pc"] = {
1236409,
},
["Shaman Totemic 11.2 Class Set 2pc"] = {
1236410,
},
["Shaman Totemic 11.2 Class Set 4pc"] = {
1236411,
},
["Warlock Hellcaller 11.2 Class Set 2pc"] = {
1236413,
},
["Warlock Hellcaller 11.2 Class Set 4pc"] = {
1236414,
},
["Warlock Soul Harvester 11.2 Class Set 2pc"] = {
1236415,
},
["Warlock Soul Harvester 11.2 Class Set 4pc"] = {
1236416,
},
["Warlock Diabolist 11.2 Class Set 2pc"] = {
1236417,
},
["Warlock Diabolist 11.2 Class Set 4pc"] = {
1236418,
},
["Warrior Colossus 11.2 Class Set 2pc"] = {
1236419,
},
["Warrior Colossus 11.2 Class Set 4pc"] = {
1236420,
},
["Warrior Mountain Thane 11.2 Class Set 2pc"] = {
1236421,
},
["Warrior Mountain Thane 11.2 Class Set 4pc"] = {
1236422,
},
["Warrior Slayer 11.2 Class Set 2pc"] = {
1236423,
},
["Warrior Slayer 11.2 Class Set 4pc"] = {
1236424,
},
["Encantamiento alegre - Haranir"] = {
1236464,
},
["Vara de torio deslumbrante con runas"] = {
1236488,
},
["Aceite de fénix thalassiano"] = {
1237006,
1237008,
},
["Aceite del alba"] = {
1237001,
1237002,
},
["Filo encantado de contrabandista"] = {
1236493,
1237003,
1237004,
},
["Añadir mesa almendra elegante"] = {
1236505,
},
["Envuelto en el Vacío"] = {
1236551,
},
["Poción de rejuvenecimiento básica"] = {
1236590,
},
["D3SP-0-J4-D0-R mini"] = {
1236623,
},
["Reliquia de liberación"] = {
1236645,
},
["Indumentaria: Atuendo de contrabandista Velasangre"] = {
1236651,
},
["Indumentaria: Colección escalofriante de alma en pena"] = {
1236660,
},
["Indumentaria: Colección grotesca de los Renegados"] = {
1236661,
},
["Indumentaria: Colección de alma en pena gemebunda"] = {
1236662,
},
["Indumentaria: Vestimentas malditas por la fe"] = {
1236663,
},
["Indumentaria: Atuendo de pescador Aguaserena"] = {
1236676,
},
["Potenciado con núcleo"] = {
1272071,
},
["Indumentaria: Atuendo de navegación de la flota dorada"] = {
1236826,
},
["Tarjeta de memoria de Depósito de Información Segura Contenida y Organizada"] = {
1236836,
},
["Añadir cerca orca"] = {
1236854,
},
["Añadir mesa de arquitecto de Muro de Hielo"] = {
1236855,
},
["Añadir mesa de planes de señor de la guerra orco"] = {
1236856,
},
["Añadir banco de trabajo Grito de Guerra"] = {
1236857,
},
["Añadir barril con franjas orco"] = {
1236858,
},
["Añadir barril de vino"] = {
1236859,
},
["Añadir cajón de transporte de madera"] = {
1236860,
},
["Añadir juguetes de trotador de joven"] = {
1236861,
},
["Añadir taburete de leñador orco"] = {
1236862,
},
["Añadir taburete con franjas Lobo Gélido"] = {
1236863,
},
["Añadir catre de descanso orco"] = {
1236864,
},
["Añadir cubo de trabajo de peón"] = {
1236865,
},
["Añadir plancha de cocinero de Zuldazar"] = {
1236866,
},
["Añadir estante de muro Zandalari"] = {
1236867,
},
["Indumentaria: Ropa de mercader de El Zócalo"] = {
1236868,
},
["Runa vantus: Forja de Maná Omega"] = {
1236886,
1236887,
1236888,
1236908,
},
["Prole de halcón zancudo"] = {
1236986,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench01.m2"] = {
1237018,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_GrindingWheel01.m2"] = {
1237019,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_GrindingWheel02.m2"] = {
1237020,
},
["Añadir receptáculo del osario aullante"] = {
1237022,
},
["Añadir polterurna mística de Griftah"] = {
1237023,
},
["Añadir urna Amani olvidada"] = {
1237024,
},
["Añadir urna ritual Amani rota"] = {
1237025,
},
["Añadir urna trol purificada"] = {
1237028,
},
["Añadir urna funeraria Amani agrietada"] = {
1237029,
},
["Añadir urna ritual Amani estropeada"] = {
1237030,
},
["Añadir urna ritual Amani destrozada"] = {
1237031,
},
["Establecer mapa de piedra angular: Ecodomo Al'dani"] = {
1237145,
},
["Añadir afijo de piedra angular: Arenas del tiempo"] = {
1237331,
},
["Zorrito de K'aresh - Naranja"] = {
1237372,
},
["Colaespina veridiano"] = {
1237377,
},
["Colaespina chatarrero"] = {
1237379,
},
["Deflectores de caminante del Frontal"] = {
1237486,
},
["Seguro de caminante del Frontal"] = {
1237487,
},
["Mandiletes veloces de caminante del Frontal"] = {
1237488,
},
["Hebra de tejido de maleficio"] = {
1237489,
},
["Botas de cuero de competidor thalassiano"] = {
1237490,
},
["Pechera de cuero de competidor thalassiano"] = {
1237491,
},
["Guantes de cuero de competidor thalassiano"] = {
1237492,
},
["Máscara de cuero de competidor thalassiano"] = {
1237493,
},
["Calzas de cuero de competidor thalassiano"] = {
1237494,
},
["Hombreras de cuero de competidor thalassiano"] = {
1237495,
},
["Cinturón de cuero de competidor thalassiano"] = {
1237496,
},
["Cubremuñecas de cuero de competidor thalassiano"] = {
1237497,
},
["Envolturas raigales del Árbol del Mundo"] = {
1237498,
},
["Mandiletes de general forestal"] = {
1237515,
},
["Braciles lanzahachas"] = {
1237516,
},
["Placas troncales de cuidador del mundo"] = {
1237517,
},
["Zapatillas raigales de cuidador del mundo"] = {
1237518,
},
["Cinto cortical de cuidador del mundo"] = {
1237519,
},
["Guerrera de anillas de competidor thalassiano"] = {
1237520,
},
["Apisonadoras de anillas de competidor thalassiano"] = {
1237521,
},
["Mandiletes de anillas de competidor thalassiano"] = {
1237522,
},
["Capucha de anillas de competidor thalassiano"] = {
1237523,
},
["Leotardos de anillas de competidor thalassiano"] = {
1237524,
},
["Cubrehombros de anillas de competidor thalassiano"] = {
1237525,
},
["Faja de anillas de competidor thalassiano"] = {
1237526,
},
["Puños de anillas de competidor thalassiano"] = {
1237527,
},
["Jubón escamado de explorador"] = {
1237528,
},
["Refuerzo para armadura de cazador del bosque"] = {
1237544,
},
["Tambores tocados por el Vacío"] = {
1243972,
},
["Sombrero de alquimista sin'dorei"] = {
1237549,
},
["Gorro para mezclas de alquimista thalassiano"] = {
1237550,
},
["Protector de maestro de forja sin'dorei"] = {
1237552,
},
["Atavío de doblahierro thalassiano"] = {
1237553,
},
["Guantes de ingeniero sin'dorei"] = {
1237555,
},
["Guanteletes de maestro de la chatarra thalassiano"] = {
1237556,
},
["Mochila de herborista sin'dorei"] = {
1237558,
},
["Cuna de cuidahierbas thalassiano"] = {
1237559,
},
["Protector de joyero sin'dorei"] = {
1237561,
},
["Gran protector de moldeagemas thalassiano"] = {
1237562,
},
["Guardapolvo de moldeacueros sin'dorei"] = {
1237564,
},
["Atavío de moldeapieles thalassiano"] = {
1237565,
},
["Mochila de cazador sin'dorei"] = {
1237567,
},
["Bolsa de trabajo de buscador de lo salvaje thalassiano"] = {
1237568,
},
["Cimera de cazador de Canción Eterna"] = {
1237570,
},
["Gorro de zancudo de buscador de lo salvaje thalassiano"] = {
1237571,
},
["Talismán de pangolín bendito"] = {
1237577,
1259060,
},
["Atadura de esporas primigenia"] = {
1237578,
1244276,
},
["Banda de la Devoración"] = {
1244238,
},
["Victoria etérica"] = {
1237584,
},
["Sable de la noche luniscente"] = {
1237631,
},
["Añadir expositor de pared recio"] = {
1237678,
},
["Añadir chimenea recia"] = {
1237679,
},
["Añadir taburete tosco"] = {
1237680,
},
["Añadir candelabro de cadena de hierro"] = {
1237681,
},
["Añadir puerta con refuerzos de hierro"] = {
1237682,
},
["Añadir glorieta con colmillos"] = {
1237683,
},
["Añadir chimenea Nocheterna"] = {
1237684,
},
["Collect [DNT] Small String of Schmancy Goblin Lights - DO NOT USE - duplicate"] = {
1237692,
},
["Añadir reloj de sol de Lunargenta"] = {
1237693,
},
["Crinbrava de marfil"] = {
1237703,
},
["Banda del alma destrozada"] = {
1237777,
},
["Añadir mesa de dibujo de escriba orco"] = {
1237782,
},
["Añadir cojín de asiento morado de Suramar pequeño"] = {
1237783,
},
["Añadir alfombra circular gilneana"] = {
1237784,
},
["Añadir cojín de pintor de Lunargenta"] = {
1237785,
},
["Añadir cojín de asiento de Lunargenta pequeño"] = {
1237786,
},
["Añadir cojín de asiento triangular de Lunargenta"] = {
1237788,
},
["Añadir cojín de asiento circular de Lunargenta"] = {
1237789,
},
["Añadir rollo de almohada de Lunargenta"] = {
1237790,
},
["Añadir cortinas de cuero con nudo a la izquierda"] = {
1237791,
},
["Añadir cortinas de cuero cerradas"] = {
1237792,
},
["Añadir cenefa de cuero"] = {
1237793,
},
["Añadir cortinas populares abiertas con nudo"] = {
1237794,
},
["Añadir cortinas populares cerradas"] = {
1237795,
},
["Añadir cenefa popular duradera"] = {
1237796,
},
["Añadir banco de madera para descansar"] = {
1237797,
},
["Añadir fuente imbuida de Luz"] = {
1237798,
},
["Añadir fila minúscula de luces goblins ostentosas"] = {
1237799,
},
["Añadir fila pequeña de luces goblins ostentosas"] = {
1237800,
},
["Añadir fila colgante de luces goblins ostentosas"] = {
1237801,
},
["Añadir fila muy larga de luces goblins ostentosas"] = {
1237802,
},
["Añadir fila larga de luces goblins ostentosas"] = {
1237803,
},
["Añadir cojín de asiento cian de Suramar"] = {
1237809,
},
["Añadir cojín de asiento morado de Suramar"] = {
1237810,
},
["Añadir cojín de asiento rojo de Suramar pequeño"] = {
1237811,
},
["Añadir carro de vendedor ambulante de Mechasur"] = {
1237895,
},
["Añadir almohada de sacerdote de Sethraliss"] = {
1237896,
},
["Añadir almohada para el cuello de Sethrak"] = {
1237897,
},
["Añadir mesa élfica circular"] = {
1237898,
},
["Añadir cortina de pared elegante"] = {
1237899,
},
["Añadir ventana floral élfica"] = {
1237900,
},
["Añadir mesa de madera de Luz majestuosa"] = {
1237901,
},
["Brannmutador etérico"] = {
1237944,
},
["Indumentaria: Atavío de viento de ascuas"] = {
1237957,
},
["Indumentaria: Armadura de acechador temporal"] = {
1237958,
},
["Indumentaria: Armadura de la Protectora"] = {
1237959,
},
["Indumentaria: Armadura de Corzocelada"] = {
1237960,
},
["Indumentaria: Armadura de tormento"] = {
1237961,
},
["Indumentaria: Armadura de forja siniestra"] = {
1237962,
},
["Indumentaria: Equipo de batalla con filo de verdugo"] = {
1237966,
},
["Indumentaria: Vestiduras de llamas infernales"] = {
1237967,
},
["Indumentaria: Armadura azotallamas"] = {
1237968,
},
["Indumentaria: Armadura cercenasombras"] = {
1237969,
},
["Indumentaria: Vestimentas de resplandor abrasador"] = {
1237970,
},
["Indumentaria: Armadura de vindicador de sangre"] = {
1237972,
},
["Indumentaria: Equipo de batalla tocado por la muerte"] = {
1237973,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_Pillar.wmo - DO NOT USE - duplicate"] = {
1237995,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1237996,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1237997,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_L_Arch.wmo - DO NOT USE - duplicate"] = {
1237998,
},
["Collect [DNT] Silvermoon Round Interior Pillar - DO NOT USE - duplicate"] = {
1238004,
},
["Collect [DNT] Silvermoon Interior Wall - DO NOT USE - duplicate"] = {
1238007,
},
["Collect [DNT] Silvermoon Interior Narrow Wall - DO NOT USE - duplicate"] = {
1238008,
},
["Poción de sanación vigorizante"] = {
1238009,
1238010,
},
["Abrasamiento de hoja de hechizo"] = {
1238016,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Añadir cabeza de la madre de linaje"] = {
1238162,
},
["Evento de obtener/despojar"] = {
1238174,
1238179,
1238184,
1238192,
1238195,
1238196,
1238199,
1238248,
},
["Eco de Xal'atath, Daga del Imperio Negro"] = {
1238260,
},
["Horrorcito aterrador"] = {
1238270,
},
["Vigía imparcial"] = {
1238271,
},
["Terror de penumbra"] = {
1238272,
},
["Rhay'Dahr"] = {
1238273,
},
["Observador, bebé (azul) - sin icono"] = {
1238274,
},
["Vigía Gaz'Kreth Jr."] = {
1238275,
},
["Ácaro succionador Xanthous"] = {
1238282,
},
["Jimmy"] = {
1238283,
},
["Ácaro succionador cian"] = {
1238284,
},
["Gusanillo virulento"] = {
1238328,
},
["Gusano, cósmico - Alimaña (roja)"] = {
1238329,
},
["Palek'ti, la Boca de la Nada"] = {
1238330,
},
["Gusanillo fulgurante"] = {
1238331,
},
["Rayita cósmica grácil"] = {
1238332,
},
["Sao'rhon"] = {
1238334,
},
["Rayita cósmica inquisitiva"] = {
1238335,
},
["Robaocaso"] = {
1238336,
},
["Don Pataslargas"] = {
1238337,
},
["Heka'tamos, Portador de la Discordia"] = {
1238338,
},
["Añadir estantería de Val'sharah"] = {
1238339,
},
["Añadir estantería de Val'sharah pequeña"] = {
1238340,
},
["Bichejo de cobre"] = {
1238341,
},
["Añadir mesa de chef kaldorei"] = {
1238342,
},
["Añadir palangana kaldorei"] = {
1238343,
},
["Añadir bebidas de El Zócalo"] = {
1238345,
},
["Bichejo cerúleo"] = {
1238346,
},
["Añadir cojín cosido redondo"] = {
1238347,
},
["Añadir rollo de almohada cosido"] = {
1238348,
},
["Añadir ventana de madera con remaches de hierro"] = {
1238349,
},
["Añadir cojín de asiento encantador"] = {
1238350,
},
["Añadir cojín de asiento encantador a cuadros"] = {
1238351,
},
["Añadir horno de Tótem del Trueno"] = {
1238352,
},
["Añadir chimenea del viejo Sal"] = {
1238353,
},
["Añadir pergamino enrollado"] = {
1238355,
},
["Añadir cuadro \"Aspectos en las nubes\""] = {
1238364,
},
["Añadir cuadro \"La casa de la cascada\""] = {
1238371,
},
["Añadir estantería de Lunargenta pequeña"] = {
1238372,
},
["Añadir expositor sin'dorei"] = {
1238374,
1285933,
},
["Añadir estantería de biblioteca de Lunargenta"] = {
1238375,
},
["Añadir candelabros de los elfos de sangre"] = {
1238377,
},
["Añadir silla de madera de Lunargenta"] = {
1238378,
},
["Añadir cajón de almacenamiento del Relicario"] = {
1238379,
},
["Añadir alfombra rectangular sin'dorei"] = {
1238380,
},
["Añadir alfombra larga sin'dorei"] = {
1238381,
},
["Añadir alfombra circular sin'dorei"] = {
1238382,
},
["Añadir mesa circular de Lunargenta"] = {
1238385,
},
["Añadir mesa de Lunargenta larga"] = {
1238388,
},
["Añadir réplica de máquina topo Hierro Negro"] = {
1238389,
},
["Añadir árbol del Festival de Invierno"] = {
1238390,
},
["Añadir colección de escrituras arathi"] = {
1238391,
},
["Añadir cáliz con joyas de custodio del consejo"] = {
1238393,
},
["Añadir literatura de Dornogal"] = {
1238394,
},
["Añadir literatura de Taelloch"] = {
1238395,
},
["Añadir literatura de Gundargaz"] = {
1238396,
},
["Añadir campanillas violetas silvestres"] = {
1238397,
},
["Añadir campanillas violetas estiradas"] = {
1238398,
},
["Añadir campanillas violetas arqueadas"] = {
1238399,
},
["Añadir lechuga algariana"] = {
1238400,
},
["Añadir ruleta de la S.U.E.R.T.E. de El Gallagio"] = {
1238401,
},
["Añadir cohete sin propulsión a cohete"] = {
1238402,
},
["[DNT] [AUTOGEN] Collect Relaxing Goblin Beach Chair with Cup Gripper - DO NOT USE - new asset"] = {
1238403,
},
["Añadir asiento puf de Minahonda"] = {
1238404,
},
["Añadir cama acogedora de cuatro tubos"] = {
1238405,
},
["Añadir estantería de Minahonda"] = {
1238406,
},
["Añadir flamenco \"elegante\" de jardín"] = {
1238407,
},
["Añadir bañera oxidada con retales"] = {
1238408,
},
["Añadir paraguas goblin reforzado"] = {
1238409,
},
["Añadir estante de muro de Minahonda"] = {
1238410,
},
["Añadir banco atornillado oxidado"] = {
1238411,
},
["Añadir silla con resortes de Minahonda"] = {
1238412,
},
["Añadir mesa redonda de Minahonda"] = {
1238413,
},
["Añadir barril de Fuegoscoria"] = {
1238414,
},
["Añadir fila de luces goblins ostentosas al almacenamiento"] = {
1238415,
},
["Collect [DNT] Spring-Powered Pointer - DO NOT USE - new asset coming"] = {
1238416,
},
["Añadir cerca de Minahonda"] = {
1238417,
},
["Añadir poste de cerca de Minahonda"] = {
1238418,
},
["Añadir poste de luz muy fiable de Minahonda"] = {
1238419,
},
["Añadir barril de almacenamiento con placas oxidadas"] = {
1238420,
},
["Añadir cajón de almacenamiento con placas oxidadas"] = {
1238422,
},
["Añadir cofre de almacenamiento con ruedas trituradoras"] = {
1238423,
},
["Añadir fuente con propulsión a cohete"] = {
1238424,
},
["Añadir puesto del mercado de Minahonda"] = {
1238425,
},
["Añadir surtido de depredador kaheti"] = {
1238426,
},
["Añadir hiedra reptante de esquina"] = {
1238427,
},
["Añadir arbusto de boj pequeño"] = {
1238428,
},
["Añadir montoncito de margaritas"] = {
1238429,
},
["Añadir candelabros encantados de los elfos de sangre"] = {
1238430,
},
["Añadir cuadro \"El borde de Val'sharah\""] = {
1238431,
},
["Añadir escrito sobre intrigas de Lunargenta"] = {
1238432,
},
["Añadir caja de madera de Forjatiniebla"] = {
1238433,
},
["Añadir cesta de mimbre"] = {
1238434,
},
["Añadir cesta de mimbre vacía"] = {
1238435,
},
["Añadir cama de madera recia"] = {
1238437,
},
["[DNT] [AUTOGEN] Collect Schmancy Goblin String Lights - DO NOT USE"] = {
1238470,
},
["[DNT] [AUTOGEN] Collect Chair for Testing Decor Limits - do not use"] = {
1238471,
},
["[DNT] [AUTOGEN] Collect Chair - do not use"] = {
1238472,
},
["Añadir ataúd de madera recia"] = {
1238473,
},
["Añadir ataúd de madera abierto"] = {
1238475,
},
["Añadir tapa de ataúd de madera"] = {
1238476,
},
["Añadir puerta interior de madera recia"] = {
1238477,
},
["Añadir ventana de Villadorada"] = {
1238478,
},
["Añadir percha de grifo"] = {
1238479,
},
["Añadir bandeja de fruta pequeña"] = {
1238480,
},
["Añadir fuente tallada en piedra grande"] = {
1238481,
},
["Añadir fuente tallada en piedra pequeña"] = {
1238482,
},
["Collect [DNT] Stormwind Interior Pillar - DO NOT USE"] = {
1238483,
},
["Collect [DNT] Stormwind Interior Wall - DO NOT USE"] = {
1238484,
},
["Collect [DNT] Stormwind Interior Doorway - DO NOT USE"] = {
1238485,
},
["Collect [DNT] Stormwind Interior Narrow Wall - DO NOT USE"] = {
1238486,
},
["Añadir puesto del mercado de Ventormenta vacío"] = {
1238487,
},
["Añadir puesto de vendedor de legumbres de Ventormenta"] = {
1238489,
},
["Añadir puesto de vendedor de productos de Ventormenta"] = {
1238490,
},
["Añadir puesto de mercader de especias de Ventormenta"] = {
1238491,
},
["Añadir regalo de Gilneas"] = {
1238492,
},
["Añadir muro de estantería discreto"] = {
1238493,
},
["Añadir laurel encantador"] = {
1238494,
},
["Añadir mesa de madera cubierta"] = {
1238496,
},
["Collect [DNT] Sturdy Wooden Table - DO NOT USE"] = {
1238497,
},
["Añadir mesa de madera recia"] = {
1238498,
},
["Añadir estantería de madera recia"] = {
1238500,
},
["Añadir estantería de madera recia alta"] = {
1238501,
},
["Añadir tienda abierta recia"] = {
1238503,
},
["Añadir tienda de refugio recia"] = {
1238504,
},
["Añadir carro techado recio"] = {
1238505,
},
["Añadir carro abierto recio"] = {
1238506,
},
["Añadir carro cubierto recio"] = {
1238507,
},
["Añadir cuadro \"Salida del sol sobre el cañón\""] = {
1238508,
},
["Añadir estante de madera recia"] = {
1238509,
},
["Añadir pozo bien construido"] = {
1238510,
},
["Añadir carretilla de madera recia"] = {
1238511,
},
["Collect [DNT] Sturdy Wooden Interior Pillar - DO NOT USE"] = {
1238512,
},
["[DNT] [AUTOGEN] Collect Plain Interior Wall - DO NOT USE"] = {
1238513,
},
["Collect {DNT] Plain Interior Doorway - DO NOT USE"] = {
1238514,
},
["[DNT] [AUTOGEN] Collect Plain Interior Narrow Wall - DO NOT USE"] = {
1238515,
},
["Añadir pilar interior de madera recia"] = {
1238516,
},
["Añadir muro interior sencillo"] = {
1238517,
},
["Añadir umbral interior sencillo"] = {
1238519,
},
["Añadir muro estrecho interior sencillo"] = {
1238520,
},
["Añadir cómoda de Suramar"] = {
1238521,
},
["Añadir escritorio de estudio sin'dorei"] = {
1238522,
},
["Añadir chimenea con colmillos"] = {
1238523,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Interior Wall - DO NOT USE"] = {
1238524,
},
["Añadir telarañas del techo"] = {
1238525,
},
["Añadir tienda de telarañas"] = {
1238526,
},
["Añadir telarañas colgantes pequeñas"] = {
1238527,
},
["Añadir telarañas colgantes grandes"] = {
1238528,
},
["Añadir pilar de telarañas"] = {
1238529,
},
["Añadir tambor Monte Alto grande"] = {
1238530,
},
["Añadir cerca de cuero tauren"] = {
1238531,
},
["Añadir poste de cerca tauren"] = {
1238532,
},
["Añadir olla de sopa tauren"] = {
1238533,
},
["Añadir maíz blanqueado y seco"] = {
1238534,
},
["Añadir estantería abandonada"] = {
1238535,
},
["Añadir farol de nave oscura"] = {
1238539,
},
["Añadir tambor ritual Zandalari"] = {
1238542,
},
["Añadir aplique Zandalari"] = {
1238543,
},
["Añadir lámpara de cráneo de fuego Zandalari"] = {
1238544,
},
["Añadir cerca de Zuldazar"] = {
1238545,
},
["Añadir poste de cerca de Zuldazar"] = {
1238546,
},
["Añadir Akunda del Tapiz"] = {
1238547,
},
["Añadir tapiz Zanchuli"] = {
1238548,
},
["[DNT] [AUTOGEN] Collect Partition Doorway (WMO) - DO NOT USE"] = {
1238549,
},
["[DNT] [AUTOGEN] Collect Partition Pillar (WMO) - DO NOT USE"] = {
1238550,
},
["Añadir cama de Karabor"] = {
1238551,
},
["Añadir estantería draénica"] = {
1238552,
},
["Añadir topiaria esférica draénica"] = {
1238553,
},
["Añadir cofre de almacenamiento draénico"] = {
1238556,
},
["Añadir luz colgante de draenetista"] = {
1238557,
},
["Añadir blandón Hierro Negro"] = {
1238558,
},
["Añadir tienda de expedición Hierro Negro"] = {
1238559,
},
["Añadir bandeja de humano hambriento"] = {
1238560,
},
["Añadir tempestad de libro de la Guardia de Tirisfal"] = {
1238561,
},
["Añadir banco de madera orco"] = {
1238562,
},
["Añadir olla de Draenor"] = {
1238563,
},
["Añadir litera Roca Negra"] = {
1238564,
},
["Añadir caja fuerte Roca Negra"] = {
1238565,
},
["Añadir aplique de Orgrimmar"] = {
1238566,
},
["Añadir emblema de batalla de la Horda"] = {
1238567,
},
["Añadir expositor de armas Roca Negra"] = {
1238568,
},
["Añadir armamento forjado por los orcos"] = {
1238569,
},
["Añadir estantería Lobo Gélido"] = {
1238570,
},
["Añadir blandón de señales de Durotar"] = {
1238571,
},
["Añadir blandón colgante de Durotar"] = {
1238573,
},
["Añadir poste de cerca orco"] = {
1238574,
},
["Añadir reposapiés Grito de Guerra"] = {
1238575,
},
["Añadir mesa redonda Lobo Gélido"] = {
1238576,
},
["Añadir estufa comunitaria orca"] = {
1238577,
},
["Añadir tablón de hachas-dardo Lobo Gélido"] = {
1238578,
},
["Añadir cuadro \"El archimago caído\""] = {
1238579,
},
["Añadir cuadro \"El estudio final\""] = {
1238580,
},
["Añadir cuadro \"Noche en la Hacienda Enjoyada\""] = {
1238582,
},
["Añadir silla élfica de respaldo alto antigua"] = {
1238585,
},
["Añadir tótem de los Monte Alto"] = {
1238586,
},
["Añadir blandón de Tótem del Trueno"] = {
1238587,
},
["Añadir canoa de Toro de Piedra"] = {
1238589,
},
["Añadir cesta fluvial blanqueada"] = {
1238590,
},
["Añadir tambor Monte Alto pequeño"] = {
1238591,
},
["Collect [DNT] Tauren Hanging Brazier - DO NOT USE - new asset"] = {
1238592,
},
["Añadir blandón de guerrero bravo"] = {
1238593,
},
["Añadir red de Recodo del Río"] = {
1238594,
},
["Añadir jarra de Recodo del Río"] = {
1238595,
},
["Añadir cofre de almacenamiento tauren"] = {
1238596,
},
["Añadir cofre de almacenamiento Cuerno del Cielo"] = {
1238597,
},
["Añadir molino de viento vertical tauren"] = {
1238598,
},
["Añadir estandarte de la Reina Alma en Pena"] = {
1238599,
},
["Añadir barril con franjas de Lordaeron"] = {
1238600,
},
["Añadir bote de añublo inerte"] = {
1238601,
},
["Añadir silla de madera de Tirisfal"] = {
1238602,
},
["Añadir silla con pinchos de los Renegados"] = {
1238603,
},
["Añadir cajón con franjas de Lordaeron"] = {
1238604,
},
["Añadir cajón con franjas de Lordaeron abierto"] = {
1238605,
},
["Añadir farol de Lordaeron"] = {
1238606,
},
["Añadir farol colgante de Lordaeron"] = {
1238608,
},
["Añadir farol Fuegoañublo"] = {
1238609,
},
["Añadir farol colgante Fuegoañublo"] = {
1238610,
},
["Añadir mesa tachonada de los Renegados"] = {
1238612,
},
["Añadir mesa de planes de guerra de los Renegados"] = {
1238613,
},
["Añadir mesa larga de los Renegados"] = {
1238614,
},
["Añadir tienda de guerra de los Renegados grande"] = {
1238615,
},
["Añadir tienda de guerra de los Renegados pequeña"] = {
1238616,
},
["Añadir aplique de Lordaeron"] = {
1238618,
},
["Añadir aplique Fuegoañublo"] = {
1238619,
},
["Añadir antorcha de Lordaeron"] = {
1238620,
},
["Añadir antorcha Fuegoañublo"] = {
1238621,
},
["Añadir cofre con pinchos de Entrañas"] = {
1238622,
},
["Añadir expositor de armas con pinchos de Lordaeron"] = {
1238624,
},
["Añadir bandeja de langosta al estilo de Boralus"] = {
1238625,
},
["Añadir cama Zandalari dorada"] = {
1238627,
},
["Añadir banco de trol cansado"] = {
1238628,
},
["Añadir estantería de Gonk"] = {
1238629,
},
["Añadir calesa Zandalari"] = {
1238631,
},
["Añadir taburete de Zuldazar"] = {
1238632,
},
["Añadir forja de Dazar'alor"] = {
1238633,
},
["Añadir gong dorado de Bwonsamdi"] = {
1238634,
},
["Collect [DNT] Zuldazar Cook's Griddle - DO NOT USE"] = {
1238635,
1250577,
},
["Añadir ídolo de Rezan, loa de los reyes"] = {
1238637,
},
["Añadir ídolo de Pa'ku, maestra de los vientos"] = {
1238639,
},
["Añadir tienda de mercado de Dazar'alor"] = {
1238641,
},
["Añadir máscara pequeña de Bwonsamdi, loa de las tumbas"] = {
1238643,
},
["Añadir altar de loa dorado"] = {
1238645,
},
["Collect [DNT] Zandalari Wall Shelf - DO NOT USE"] = {
1238646,
},
["Añadir mesa Zandalari dorada"] = {
1238647,
},
["Añadir tienda de Dazar'alor roja"] = {
1238649,
},
["Añadir escrito venthyr sobre pecados imperdonables"] = {
1238650,
},
["Añadir ataúd de Rémol"] = {
1238651,
},
["Añadir tapa de ataúd de Rémol"] = {
1238652,
},
["Añadir cerca de Lordaeron"] = {
1238653,
},
["Añadir poste de cerca de Lordaeron"] = {
1238654,
},
["[DNT] [AUTOGEN] Collect Green Book of Runes - DO NOT USE"] = {
1238655,
},
["Añadir silla de madera tachonada"] = {
1238657,
},
["Añadir mesa de cocina pandaren"] = {
1238658,
},
["Añadir muro de piedra pandaren"] = {
1238659,
},
["Añadir taburete cuna pandaren"] = {
1238661,
},
["Añadir mesa cuadrada pandaren"] = {
1238662,
},
["Añadir mesa de madera pandaren"] = {
1238663,
},
["Añadir cama de madera gilneana"] = {
1238664,
},
["Añadir banco gilneano"] = {
1238665,
},
["Añadir caldera gilneana"] = {
1238666,
},
["Añadir gallinero de huargen"] = {
1238667,
},
["[DNT] [AUTOGEN] Collect Gilnean Problem Solver - Do Not Use - Updated Asset Available"] = {
1238668,
},
["Añadir barrica de celebración gilneana"] = {
1238669,
},
["Añadir lámpara de piedra Zandalari"] = {
1238670,
},
["Añadir mascara majestuosa de Bwonsamdi, loa de las tumbas"] = {
1238671,
},
["Basilisco de escoria"] = {
1238729,
},
["Añadir silla de Orgrimmar"] = {
1238730,
},
["Añadir blandón tosco"] = {
1238731,
},
["Añadir blandón elevado de Muro de Hielo"] = {
1238752,
},
["Añadir carretilla haranir recia"] = {
1238753,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_Handcart02.m2"] = {
1238754,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_GreatVault02.m2"] = {
1238755,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_RowBoat_Oar01.m2"] = {
1238756,
},
["Añadir tocador elegante encantado"] = {
1238757,
},
["Cosechador náufrago"] = {
1238913,
},
["Botón rojo pequeño"] = {
1238914,
},
["Colega de nieve diminuto"] = {
1238915,
},
["Añadir mesilla de noche de Orgrimmar"] = {
1238933,
},
["Añadir cofre de madera duradero"] = {
1238935,
},
["Añadir sillón encantador ancho"] = {
1238936,
},
["Añadir alacena con refuerzos de hierro"] = {
1238937,
},
["Añadir chimenea del Refugio Alblanco"] = {
1238938,
},
["Añadir piedra lunar Tejesueños con runas"] = {
1238948,
},
["Añadir escritorio de madera de trabajador"] = {
1238949,
},
["[DNT] [AUTOGEN] Collect Cornerstone 02 - DO NOT USE"] = {
1238950,
},
["Añadir cama con colmillos de Orgrimmar"] = {
1239012,
},
["Añadir espejo de pie con refuerzos de hierro"] = {
1239013,
},
["Añadir ventana de Suramar ensombrecida"] = {
1239014,
},
["Añadir ventana de Suramar elaborada"] = {
1239015,
},
["Añadir ventana ocre octagonal"] = {
1239016,
},
["Añadir ventana ocre del lagar"] = {
1239017,
},
["Añadir ventana ocre ornamental"] = {
1239018,
},
["[DNT] [AUTOGEN] Collect Cornerstone 01 - DO NOT USE"] = {
1239019,
},
["Aprender juguete: Eco de Xal'atath, Daga del Imperio Negro"] = {
1239072,
},
["Trasladador de la Guardia de las Sombras"] = {
1239107,
},
["Marea de luz del Vacío"] = {
1239138,
},
["Mini Daz'ti"] = {
1239142,
},
["Añadir muro interior de Bel'ameth"] = {
1239159,
},
["Añadir pilar interior redondo de Bel'ameth"] = {
1239160,
},
["Añadir umbral interior de Bel'ameth"] = {
1239161,
},
["Añadir muro estrecho interior de Bel'ameth"] = {
1239162,
},
["Bola de nieve rodante"] = {
1239176,
},
["Añadir pilar interior redondo de Lunargenta"] = {
1239185,
},
["Añadir muro estrecho interior de Lunargenta"] = {
1239192,
},
["Añadir muro interior de Lunargenta"] = {
1239193,
},
["Lanzar elixir"] = {
1239306,
},
["Añadir forja de Muro de Hielo"] = {
1239337,
},
["Añadir blandón de señales ancestral"] = {
1239338,
},
["Añadir resuelveproblemas gilneano"] = {
1239339,
},
["Añadir pérgola de noble gilneano"] = {
1239340,
},
["Añadir pérgola de rosas arqueada"] = {
1239342,
},
["Añadir muro de piedra gilneano"] = {
1239343,
},
["Añadir farol humeante de Arroyo Braden"] = {
1239402,
},
["Añadir pozo de espino de Arroyo Braden"] = {
1239404,
},
["Añadir mercancías gilneanas"] = {
1239430,
},
["Añadir tienda de expedición de Mechasur"] = {
1239431,
},
["Collect [DNT] Smoke Sconce - DO NOT USE - new asset"] = {
1239432,
},
["Añadir baño de lobito"] = {
1239433,
},
["Añadir mesa de madera gilneana"] = {
1239434,
},
["Añadir estante de muro gilneano"] = {
1239435,
},
["Añadir mecedora gilneana"] = {
1239436,
},
["Añadir cerca de madera envejecida"] = {
1239437,
},
["Añadir banco de Bel'ameth"] = {
1239438,
},
["[DNT] [AUTOGEN] Collect Ornamental Kaldorei Glaive - DO NOT USE - new asset coming"] = {
1239439,
},
["Añadir blandón de templo élfico"] = {
1239440,
},
["Semblante real"] = {
1239480,
},
["Añadir umbral interior de Lunargenta"] = {
1239527,
},
["Añadir lámpara de filigrana lunar"] = {
1239613,
},
["Añadir glorieta de madera"] = {
1239614,
},
["Añadir fuente tallada en piedra"] = {
1239615,
},
["Añadir círculo de adoquines de Elwynn"] = {
1239616,
},
["Añadir adoquín de Elwynn"] = {
1239617,
},
["Añadir pareja de adoquines de Elwynn"] = {
1239618,
},
["Añadir montoncillo de adoquines de Elwynn"] = {
1239619,
},
["Añadir mesa de bar de madera tallada"] = {
1239623,
},
["Añadir escritorio de burócrata de Orgrimmar"] = {
1239679,
},
["Añadir chimenea de los Sabiomar"] = {
1239680,
},
["Cristal de memoria k'areshi"] = {
1239717,
},
["Añadir cama de plumas de Shala'nir"] = {
1239813,
},
["Añadir cerca de piedra kaldorei"] = {
1239814,
},
["Añadir poste de cerca de piedra kaldorei"] = {
1239815,
},
["Añadir asiento acolchado kaldorei"] = {
1239816,
},
["Añadir mesa redonda élfica"] = {
1239817,
},
["Añadir estante de muro kaldorei"] = {
1239818,
},
["Añadir tesoro escondido kaldorei"] = {
1239819,
},
["Añadir barril de Bel'ameth"] = {
1239820,
},
["Añadir poste de luz de media luna"] = {
1239827,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Dije de inteligencia"] = {
1239890,
},
["Gran dije de adepto"] = {
1239905,
},
["Gran dije de la serpiente"] = {
1239911,
},
["Dije de destreza"] = {
1239914,
},
["Dije de fuerza"] = {
1239916,
},
["Dije pequeño de inercia"] = {
1239918,
},
["Dije pequeño de vida"] = {
1239923,
},
["Dije de prontitud"] = {
1239929,
},
["Dije de competencia"] = {
1239931,
},
["Dije de salvajismo"] = {
1239933,
},
["Dije de adaptabilidad"] = {
1239936,
},
["Gran dije del murciélago"] = {
1239938,
},
["Gran dije de la mangosta"] = {
1239941,
},
["Jabalí vil Colmimuerte desguarnecido"] = {
1240003,
},
["Preparar caldera de frascos de Midnight"] = {
1240019,
1240195,
},
["Potencial infinito"] = {
1250078,
1250110,
},
["Añadir pérgola arathi cubierta de vegetación"] = {
1240035,
},
["Añadir fuente corrompida por el Vacío"] = {
1240036,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_TeleportPad01.m2"] = {
1240037,
},
["Añadir enfoque del sagrario de Lunargenta"] = {
1240038,
},
["Santuario bendecido por el mar"] = {
1240082,
},
["Globo de cervecero"] = {
1240088,
},
["Mención de los Rajani"] = {
1240103,
},
["Piedra de hogar exprés del jefe de correos"] = {
1240219,
},
["Preparar caldera de pociones de Midnight"] = {
1240225,
1240267,
},
["Añadir ventana de Fuerte Sabio"] = {
1240268,
},
["Añadir farol azur flotante"] = {
1240269,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01.m2"] = {
1240270,
1262128,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02.m2"] = {
1240271,
1262129,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternFloating01_Off.m2 - DO NOT USE - no off lights"] = {
1240272,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_RootPortal01.m2"] = {
1240274,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier02.m2"] = {
1240275,
},
["Añadir vela sin'dorei purificada"] = {
1240276,
},
["Añadir candelabro ornamental de Lunargenta"] = {
1240277,
},
["Añadir farol flotante purificado"] = {
1240278,
},
["Añadir cojín de asiento naranja de Suramar"] = {
1240354,
},
["Añadir cojín de asiento rojo de Suramar"] = {
1240355,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03.m2"] = {
1240384,
1262130,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging01_Off.m2 - DO NOT USE - no off lights"] = {
1240385,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging02_Off.m2 - DO NOT USE - no off lights"] = {
1240386,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging03_Off.m2 - DO NOT USE - no off lights"] = {
1240387,
},
["Aguja bendecida por el trueno"] = {
1240408,
},
["Collect [DNT] Silvermoon Small Platform - WMO - DO NOT USE"] = {
1240417,
},
["Collect [DNT] Silvermoon Large Platform - WMO - DO NOT USE"] = {
1240438,
},
["Collect [DNT] Silvermoon Round Platform - WMO - DO NOT USE"] = {
1240439,
},
["Collect [DNT] Silvermoon Beam Platform - WMO - DO NOT USE"] = {
1240442,
},
["Collect [DNT] Silvermoon Angled Platform - WMO - DO NOT USE"] = {
1240443,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Beam Platform - WMO - DO NOT USE"] = {
1240444,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Round Platform - WMO - DO NOT USE"] = {
1240445,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Large Platform - WMO - DO NOT USE"] = {
1240446,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Small Platform - WMO - DO NOT USE"] = {
1240448,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Angled Platform - WMO - DO NOT USE"] = {
1240449,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Beam Platform - WMO - DO NOT USE"] = {
1240450,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Round Platform - WMO - DO NOT USE"] = {
1240451,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Large Platform - WMO - DO NOT USE"] = {
1240452,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Small Platform - WMO - DO NOT USE"] = {
1240453,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Angled Platform - WMO - DO NOT USE"] = {
1240454,
},
["Collect [DNT] Stormwind Beam Platform - WMO - DO NOT USE"] = {
1240455,
},
["Collect [DNT] Stormwind Round Platform - WMO - DO NOT USE"] = {
1240456,
},
["Collect [DNT] Stormwind Large Platform - WMO - DO NOT USE"] = {
1240457,
},
["Collect [DNT] Stormwind Small Platform - WMO - DO NOT USE"] = {
1240458,
},
["Collect [DNT] Stormwind Angled Platform - WMO - DO NOT USE"] = {
1240459,
},
["Añadir silla de respaldo alto de Orgrimmar"] = {
1240463,
},
["Añadir expositor de madera con refuerzos de hierro"] = {
1240464,
},
["Añadir alfombra de cuero cosido"] = {
1240465,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["Añadir fila de luces goblins ostentosas"] = {
1240580,
},
["Crolusco perlescente"] = {
1240632,
},
["Aguja Arcana de tejedor de maná"] = {
1240700,
},
["Añadir mesa de madera de Bel'ameth"] = {
1240743,
},
["[DNT] [AUTOGEN] Collect Amirdrassil Stool - DO NOT USE - new asset"] = {
1240744,
},
["Añadir tienda de artesano de Bel'ameth"] = {
1240746,
},
["Añadir tienda de Bel'ameth pequeña"] = {
1240787,
},
["Añadir taburete de madera pequeño"] = {
1240788,
},
["Añadir mesa de madera cubierta grande"] = {
1240789,
},
["Añadir mesilla de noche de madera pequeña"] = {
1240790,
},
["Añadir cajón de madera tallado"] = {
1240791,
},
["Añadir expositor de armas recio"] = {
1240792,
},
["Añadir portavelas de madera pequeño"] = {
1240793,
},
["Añadir mesa de madera recia grande"] = {
1240794,
},
["Añadir escrito enano con adornos"] = {
1240795,
},
["Añadir cajón de madera tallado abierto"] = {
1240796,
},
["Añadir aplique de filigrana lunar"] = {
1240797,
},
["Añadir aplique de Forjatiniebla"] = {
1240798,
},
["[DNT] [AUTOGEN] Collect Ornate Ironforge Bench - DO NOT USE - new asset coming"] = {
1240888,
},
["[DNT] [AUTOGEN] Collect Pyrewood Glass Bottle - DO NOT USE - duplicate"] = {
1240889,
},
["Engullidor trasladado"] = {
1241070,
},
["Último almuerzo de Sthaarbs"] = {
1241076,
},
["Añadir poste de luz con brotes"] = {
1241181,
},
["Añadir banco corto de Orgrimmar"] = {
1241183,
},
["Añadir cajón con refuerzos de hierro"] = {
1241184,
},
["Añadir mesa de madera tratada contra el desgaste"] = {
1241185,
},
["Añadir banco de madera con franjas de cuero"] = {
1241186,
},
["Añadir fila de luces de Boralus"] = {
1241202,
},
["Añadir banco cubierto por un pellejo acogedor"] = {
1241203,
},
["Añadir estantería de Orgrimmar grande"] = {
1241204,
},
["Añadir alfombra de cuero pequeña"] = {
1241205,
},
["Collect [DNT] Spiky Banded Barrel - DO NOT USE - duplicate"] = {
1241206,
},
["Ensamblaje OC91"] = {
1241263,
},
["Activar cápsula de energía"] = {
1241314,
},
["Añadir barril con franjas y pinchos"] = {
1241323,
},
["Añadir plataforma de Ventormenta con vigas"] = {
1241365,
},
["Añadir plataforma de Ventormenta redonda"] = {
1241383,
},
["Añadir plataforma de Ventormenta grande"] = {
1241384,
},
["Añadir plataforma de Ventormenta pequeña"] = {
1241385,
},
["Añadir plataforma de Ventormenta en ángulo"] = {
1241386,
},
["Añadir plataforma de Lunargenta con vigas"] = {
1241387,
},
["Añadir plataforma de Lunargenta grande"] = {
1241388,
},
["Añadir plataforma de Lunargenta pequeña"] = {
1241389,
},
["Añadir plataforma de Lunargenta en ángulo"] = {
1241390,
},
["Añadir plataforma de Lunargenta redonda"] = {
1241391,
},
["Añadir plataforma de Bel'ameth"] = {
1241392,
},
["Añadir plataforma de Bel'ameth grande"] = {
1241393,
},
["Añadir plataforma de Bel'ameth pequeña"] = {
1241394,
},
["Añadir plataforma de Bel'ameth en ángulo"] = {
1241395,
},
["Añadir plataforma de Bel'ameth redonda"] = {
1241396,
},
["Añadir plataforma de Orgrimmar con vigas"] = {
1241397,
},
["Añadir plataforma de Orgrimmar redonda"] = {
1241398,
},
["Añadir plataforma de Orgrimmar grande"] = {
1241399,
},
["Añadir plataforma de Orgrimmar pequeña"] = {
1241400,
},
["Añadir plataforma de Orgrimmar en ángulo"] = {
1241401,
},
["Destrero de Inarius"] = {
1241429,
},
["Instrucción estratégica de la Hoja Crepuscular"] = {
1249102,
},
["Pergamino de resistencia"] = {
1249543,
},
["Indumentaria: Vestiduras carmesíes de Lana'thel"] = {
1241657,
},
["Narigudo vil cepaóxido"] = {
1241750,
},
["Narigudo vil dienteocaso"] = {
1241756,
},
["Narigudo vil pelóxido"] = {
1241760,
},
["Narigudo vil desaliñacuerno"] = {
1241763,
},
["Dali"] = {
1241794,
},
["Ídolo de piedra maldito"] = {
1241801,
1242326,
},
["12.0 Delves - DevouringHost01 - All - Destroy Items (Hufton)"] = {
1241815,
},
["Llevando un arma de asta"] = {
1243148,
},
["Llevando un proyectil de balista"] = {
1241928,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Gourd01.m2"] = {
1242052,
},
["Añadir calabacinos de Harandar vaciados"] = {
1242053,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingGourds02.m2"] = {
1242054,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingGourds03.m2"] = {
1242055,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_BottleGourd01.m2"] = {
1242056,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_BottleGourd02.m2"] = {
1242057,
},
["Añadir calabacino de agua de manantial tapado"] = {
1242058,
},
["Añadir expositor de hierbas haranir"] = {
1242059,
},
["Añadir muela de Forjatiniebla"] = {
1242063,
},
["Añadir sierra de mesa Hierro Negro"] = {
1242064,
},
["Añadir estantería de Forjaz"] = {
1242065,
},
["Añadir estantería de Forjaz pequeña"] = {
1242066,
},
["Añadir poste de luz Roca Negra"] = {
1242067,
},
["Añadir rotonda imbuida de Luz"] = {
1242068,
},
["Añadir cuenco de pigmento haranir rojizo"] = {
1242079,
},
["Añadir cuenco de pigmento haranir empapado"] = {
1242080,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl03.m2"] = {
1242081,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl04.m2"] = {
1242082,
},
["Añadir estantería de Kharanos"] = {
1242104,
},
["Añadir asiento de Forjaz robado"] = {
1242105,
},
["Añadir farol colgante de Thelsamar"] = {
1242106,
},
["Añadir mesa de madera de Forjaz"] = {
1242107,
},
["Añadir mesa Pico Tormenta cuadrada"] = {
1242108,
},
["Añadir mesa redonda enana"] = {
1242109,
},
["Añadir mesa ornamental de Forjaz"] = {
1242110,
},
["Añadir pozo Martillo Salvaje en ruinas"] = {
1242111,
},
["Añadir fuente Martillo Salvaje cubierta de maleza"] = {
1242112,
},
["Añadir candelabro Hierro Negro"] = {
1242117,
},
["Llevando ayuda"] = {
1242168,
},
["Consigue una cortina elegante con nudo a la derecha"] = {
1242176,
},
["Ladrón de té pelajesombra"] = {
1242265,
},
["Alavacío real"] = {
1242272,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Mortar01.m2"] = {
1242296,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PigmentGourd01.m2"] = {
1242297,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PigmentGourd02.m2"] = {
1242298,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Bowl01.m2"] = {
1242299,
},
["Añadir cristal cargado de éter grandioso"] = {
1242300,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Crystal02_Floating.m2"] = {
1242301,
},
["Añadir cristal cargado de éter ambiental"] = {
1242302,
},
["Añadir caja de H.E.R.R.A.M.I.E.N.T.A.S. gnómica"] = {
1242327,
},
["Añadir guardián automatizado de Gnomeregan"] = {
1242328,
},
["Añadir trincagnomos industrial retirado"] = {
1242329,
},
["Añadir poste de luz gnómico mecánico"] = {
1242330,
},
["Añadir equipo de recuperación redundante"] = {
1242331,
},
["Añadir foco colgante de Mecandria"] = {
1242332,
},
["Añadir distribuidor de sustento de mecagnomos"] = {
1242333,
},
["Añadir megabobina Tesla gnómica"] = {
1242334,
},
["Añadir bobina Tesla gnómica"] = {
1242335,
},
["Añadir candelabro de Forjaz"] = {
1242336,
},
["Añadir emblema de acero de Forjaz"] = {
1242337,
},
["Añadir poste de cerca de Forjaz"] = {
1242338,
},
["Añadir cerca de Forjaz"] = {
1242339,
},
["Aumento atiborrado de almas de almas"] = {
1242347,
},
["Añadir lámpara de aviso de emergencia pequeña"] = {
1242361,
},
["Añadir lámpara de aviso de emergencia"] = {
1242362,
},
["Añadir lámpara de luz ocular de Mecandria"] = {
1242363,
},
["Añadir sol artificial en miniatura de Mecandria"] = {
1242364,
},
["Añadir lanzallamas de seguridad gnómico"] = {
1242365,
},
["Añadir sillón encantador"] = {
1242366,
},
["Añadir engranaje de H.O.G.A.R. grande"] = {
1242367,
},
["Lentes de precisión de ojo de mago"] = {
1242461,
},
["Lente cristalina de escriba thalassiano"] = {
1242462,
},
["Examinadoras de texto impecables"] = {
1242463,
},
["Prisma rúnico thalassiano armonizado"] = {
1242464,
},
["Piedra de hogar cósmica"] = {
1242509,
},
["Añadir estantería de Orgrimmar corta"] = {
1242811,
},
["Añadir pérgola de madera recia"] = {
1242813,
},
["Cenizas de Belo'ren"] = {
1242904,
},
["Mecatraje forjado por la Luz"] = {
1243003,
},
["Añadir poste de cerca gnómico"] = {
1243031,
},
["Añadir cerca gnómica"] = {
1243032,
},
["Añadir cajón de movimiento perpetuo"] = {
1243033,
},
["Añadir barril de tallos sellado con pernos"] = {
1243034,
},
["Añadir barril de tallos autosellante"] = {
1243035,
},
["Añadir cajón mecánico pequeño"] = {
1243036,
},
["Añadir silla de tornillos"] = {
1243037,
},
["Añadir engranaje de H.O.G.A.R. pequeño"] = {
1243038,
},
["Añadir montón de engranajes gnómicos"] = {
1243039,
},
["Añadir recalibrador atómico desactivado"] = {
1243040,
},
["Añadir mecacofre de mecalmacenamiento"] = {
1243041,
},
["Añadir expositor de armamento de Mecandria"] = {
1243042,
},
["Añadir mesa de maleficios duradera"] = {
1243043,
},
["Añadir mesa larga forrada de cuero"] = {
1243044,
},
["Añadir cómoda abierta de Orgrimmar"] = {
1243045,
},
["Añadir espejo de pie del Ventajo"] = {
1243046,
},
["Añadir fuente del Ventajo"] = {
1243047,
},
["Añadir mesa de pícnic de maderero"] = {
1243048,
},
["Añadir mesa duradera larga"] = {
1243049,
},
["Añadir mesa de bar del Ventajo"] = {
1243050,
},
["Añadir barril con franjas y pinchos abierto"] = {
1243051,
},
["Añadir cajón con refuerzos de hierro abierto"] = {
1243052,
},
["Garra de distorsión incorpórea"] = {
1243118,
},
["Zo'ya"] = {
1243337,
},
["Buceador impávido"] = {
1243343,
},
["Añadir estandarte del Distrito de los Enanos"] = {
1243353,
},
["Añadir saco de dormir compacto grúmel"] = {
1243354,
},
["Añadir portavelas con colmillos"] = {
1243355,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_Basket01.m2"] = {
1243357,
1262125,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_HangingBasket01.m2"] = {
1243358,
1262126,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Stool01.m2"] = {
1243359,
},
["Añadir telón élfico grandioso"] = {
1243360,
},
["Añadir decantador de vino del Frontal de la Muerte"] = {
1243361,
},
["Añadir vinosol thalassiano autoservible"] = {
1243362,
},
["Golpe de lanza de distorsión"] = {
1243411,
},
["Añadir cama a vapor gnómica"] = {
1243422,
},
["Añadir mesa de piñones gnómica"] = {
1243423,
},
["Añadir mesa de piñones dobles"] = {
1243424,
},
["Añadir plato de fideos con menta y caramelo"] = {
1243425,
},
["Añadir taza de té de dracthyr elegante"] = {
1243426,
},
["Añadir tarro de miel de ceniza decorativa"] = {
1243427,
},
["Añadir barra de mina cortada de Dorn"] = {
1243428,
},
["Añadir ladrillo de hospitalidad terráneo parecido al queso"] = {
1243429,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Food_CheeseBoard01.m2 - DO NOT USE - duplicate"] = {
1243430,
},
["Añadir rollo de almohada elegante"] = {
1243431,
},
["Sombrilince crepuscular"] = {
1243582,
},
["Sobrestante forjado en el Vacío"] = {
1243589,
},
["Sombrilince fiero"] = {
1243593,
},
["Sombrilince acecharraíces"] = {
1243597,
},
["Sombrilince de marfil"] = {
1243598,
},
["Añadir saco de dormir grúmel"] = {
1243650,
},
["Añadir silla de madera recia alta"] = {
1243651,
},
["Bolsa triunfante de blasones del alba de campeón"] = {
1243680,
},
["Mochila de celebración de blasones del alba de héroe"] = {
1243682,
},
["Cúmulo glorioso de blasones del alba de mito"] = {
1243683,
},
["Faltriquera de blasones del alba de veterano"] = {
1243685,
},
["Bolsa de blasones del alba de campeón"] = {
1243686,
},
["Mochila de blasones del alba de héroe"] = {
1243687,
},
["Canalizar Luz"] = {
1252131,
},
["Poción de arcanista"] = {
1266554,
1329662,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging01_Off_blue.m2 - DO NOT USE - no off li"] = {
1243756,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging02_Off_blue.m2 - DO NOT USE - no off li"] = {
1243757,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging03_Off_blue.m2 - DO NOT USE - no off li"] = {
1243758,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_blue.m2"] = {
1243759,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_blue.m2"] = {
1243760,
},
["Añadir blandón de maná colgante"] = {
1243761,
},
["Small Test Memento"] = {
1243778,
},
["Parapodia de Azhiccar"] = {
1243818,
},
["Fervor de batalla"] = {
1243871,
},
["Llamada de general forestal"] = {
1243876,
},
["Tejido de maleficio necrótico"] = {
1243883,
},
["Poder de Azeroth"] = {
1243903,
},
["Large Test Memento"] = {
1243906,
},
["Añadir zona de champiñones de Zangar"] = {
1243930,
},
["Añadir banco de madera arqueado"] = {
1243932,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Spool01.m2"] = {
1243934,
},
["Mojando la pluma"] = {
1243971,
},
["Aplicar refuerzo para armadura de cazador del bosque"] = {
1243975,
1243976,
},
["Aplicar refuerzo para armadura de explorador thalassiano"] = {
1243977,
1243978,
},
["Aplicar refuerzo para armadura de Caballero de sangre"] = {
1243979,
1243980,
},
["Pluma de escritor inspirado"] = {
1243994,
},
["Materiales del Frontal de la Muerte"] = {
1259297,
},
["Cosechador retorcido de la Guardia de las Sombras"] = {
1244007,
1246544,
},
["Puerta abisal caótica"] = {
1244008,
1246837,
},
["Cajón de suministros k'areshi"] = {
1244013,
},
["Destino tejido"] = {
1244029,
},
["Cajón de suministros de los Especuladores"] = {
1244065,
},
["Consola de enclave"] = {
1244076,
},
["Puesto de los etéreos"] = {
1244085,
},
["Gafas k'areshi ultracalibradas"] = {
1244099,
},
["Añadir prensa de kafa"] = {
1244104,
},
["Senda oculta del acechador de fase"] = {
1244113,
},
["Añadir escrito sobre astucia de Forjatiniebla"] = {
1244117,
},
["Añadir escrito sobre sabiduría pandaren"] = {
1244118,
},
["Añadir escrito sobre fe draenei"] = {
1244119,
},
["Añadir notas de trabajo de escriba"] = {
1244120,
},
["Añadir cuadro \"Despensa acogedora\""] = {
1244121,
},
["Añadir cuadro \"Fruta del Arcan'dor\""] = {
1244122,
},
["Añadir cuadro \"Alzando la vista\""] = {
1244123,
},
["Añadir cuadro \"Conjuración saludable\""] = {
1244124,
},
["Añadir cuadro \"Los nenúfares\""] = {
1244125,
},
["Añadir cuadro \"Pasos rotos\""] = {
1244126,
},
["Añadir cuadro \"A través del portal\""] = {
1244127,
},
["Añadir cuadro \"Soles sonrientes\""] = {
1244128,
},
["Añadir cuadro \"La perspectiva de los Shu'halo\""] = {
1244129,
},
["Añadir cuadro \"El augurio del Sabiomar\""] = {
1244130,
},
["Añadir cuadro \"El destino de toda vida\""] = {
1244131,
},
["Añadir escrito sobre resistencia de los Renegados"] = {
1244132,
},
["Añadir cuadro \"Té y pecado\""] = {
1244133,
},
["Añadir cuadro \"Venganza de la Luz\""] = {
1244134,
},
["Añadir escrito sobre la dedicación del dragón abierto"] = {
1244135,
},
["Añadir escrito sobre el dragón perdido"] = {
1244136,
},
["Añadir escrito sobre perspicacia del Relicario"] = {
1244137,
},
["Añadir registros de escriba kaheti"] = {
1244138,
},
["Añadir escrito sobre directivas de los terráneos"] = {
1244139,
},
["Añadir banco cubierto por un pellejo ancho"] = {
1244140,
},
["Añadir espejo de pared del Ventajo"] = {
1244141,
},
["Añadir abrevadero de granjero"] = {
1244142,
},
["Añadir abrevadero recio lleno de paja"] = {
1244143,
},
["Añadir banco de piedra tallada"] = {
1244144,
},
["[DNT] [AUTOGEN] Collect Plush Cushioned Chair - DO NOT USE - new asset coming"] = {
1244145,
},
["Añadir blandón recio"] = {
1244146,
},
["Añadir farola del Punto de la Fundadora"] = {
1244147,
},
["Añadir poste de luz del Punto de la Fundadora"] = {
1244148,
},
["Añadir abrevadero recio"] = {
1244149,
},
["Collect [DNT] Unlit Tusked Sconce - DO NOT USE"] = {
1244150,
},
["Añadir aplique colgante con colmillos"] = {
1244151,
},
["Añadir barril con franjas y cuernos"] = {
1244152,
},
["Añadir barril con franjas y cuernos abierto"] = {
1244153,
},
["Añadir banco largo de Orgrimmar"] = {
1244154,
},
["Añadir cajón con franjas rudimentario"] = {
1244155,
},
["Añadir cajón con franjas rudimentario abierto"] = {
1244156,
},
["Sincronizando poder infinito"] = {
1244172,
},
["Apariencia del buceador de fase"] = {
1244178,
},
["Indumentaria: Traje de baño ajustado del Vacío"] = {
1244197,
},
["Chispa de luz estelar fracturada"] = {
1244210,
},
["Elekk salpicado por el trueno"] = {
1244247,
},
["Elekk abrasado por las cenizas"] = {
1244259,
},
["Elekk devastado por el Vacío"] = {
1244260,
},
["Elekk forjado por la Legión"] = {
1244261,
},
["Invocar monumento de jade"] = {
1244268,
},
["Arsenal: armamento etéreo"] = {
1244280,
},
["Añadir mesa de madera cubierta pequeña"] = {
1244372,
},
["Añadir mesa de madera recia pequeña"] = {
1244373,
},
["Recuerdo de época resonante"] = {
1244387,
},
["Recuerdo de época perfeccionada"] = {
1244388,
},
["Ojo de cristal de cazador de esencia"] = {
1244402,
},
["Célula de éter forjada con maná"] = {
1244405,
},
["Gasa de éter simbiótica"] = {
1244406,
},
["Engullidor de esencia incorpóreo"] = {
1244410,
1247205,
},
["Duende de maná retorcido"] = {
1244417,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool01.m2"] = {
1244422,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Spoon01.m2"] = {
1244423,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Barricade01.m2"] = {
1244424,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Barricade01_Destroyed.m2"] = {
1244425,
},
["Añadir jardinera fúngica magistral"] = {
1244426,
},
["Añadir tarro fúngico sellado"] = {
1244427,
},
["Añadir tarro fúngico abierto"] = {
1244428,
},
["Añadir cojín de asiento elegante"] = {
1244429,
},
["Indumentaria: Atuendo azur de jinete vil"] = {
1244438,
},
["Indumentaria: Atuendo del vilciclista fanático"] = {
1244440,
},
["Indumentaria: Atuendo de fuego infernal de atracavil"] = {
1244442,
},
["Indumentaria: Atuendo Arcano de atracavil"] = {
1244445,
},
["Añadir montón de empanadillas mushan"] = {
1244573,
},
["Añadir silla de Orgrimmar pequeña"] = {
1244574,
},
["Añadir bandeja de kebab de draco"] = {
1244575,
},
["Añadir bandeja de bestia fluvial asada"] = {
1244576,
},
["Añadir bandeja de frutaflor de Valdrakken"] = {
1244577,
},
["Añadir bandeja de costillas de brúfalo"] = {
1244579,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool02.m2"] = {
1244580,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_KnickKnacks01.m2"] = {
1244581,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_KnickKnacks02.m2"] = {
1244582,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Bowl01.m2"] = {
1244583,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Bowl02.m2"] = {
1244584,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Spear01.m2"] = {
1244585,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Shield01.m2"] = {
1244586,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_BlowGun01.m2"] = {
1244587,
},
["Añadir maceta de Harandar rústica"] = {
1244588,
},
["Añadir pudriñón luminoso"] = {
1244589,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Brazier01_Unlit.m2"] = {
1244590,
},
["Esporas prometedoras"] = {
1244614,
},
["Añadir puerta tallada elegante"] = {
1244954,
},
["Añadir pérgola de vides de madera élfica"] = {
1244955,
},
["Añadir blandón de señales pandaren"] = {
1245016,
},
["Añadir atril de erudito pandaren"] = {
1245017,
},
["Añadir estantería de erudito pandaren"] = {
1245019,
},
["Añadir quemador de incienso del Templo de Jade"] = {
1245020,
},
["Añadir puerta de los apexis"] = {
1245021,
},
["Añadir pedestal de Dalaran"] = {
1245023,
},
["Añadir blandón titánico de MADRE"] = {
1245024,
},
["Añadir ojo capturado a N'Zoth"] = {
1245026,
},
["Añadir estantería de eremita"] = {
1245027,
},
["Añadir despensa pandaren"] = {
1245028,
},
["Caza"] = {
1245050,
1245054,
1253219,
},
["Odio fracturamentes"] = {
1245148,
1246378,
},
["Destrero escalofriante del Jinete decapitado"] = {
1245197,
},
["Destrero macabro del Jinete decapitado"] = {
1245198,
},
["Destrero ardiente del Jinete decapitado"] = {
1245202,
},
["Destrero santificado del Jinete decapitado"] = {
1245205,
},
["Añadir puerta Faucedraco de hierro"] = {
1245211,
},
["Añadir poste de piedra pandaren"] = {
1245212,
},
["Añadir poste de luz de piedra pandaren"] = {
1245213,
},
["Añadir cometa de la Grulla Roja"] = {
1245214,
},
["Añadir farolillos de papel colgantes"] = {
1245215,
},
["Añadir farol colgante de la suerte"] = {
1245216,
},
["Añadir olla de El Alcor"] = {
1245217,
},
["Añadir pozo Zarpa'don"] = {
1245218,
},
["Añadir banco de viajero afortunado"] = {
1245220,
},
["Añadir fuente de dragón del Templo de Jade"] = {
1245221,
},
["Añadir barrica de Cerveza de Trueno"] = {
1245222,
},
["Añadir alfombra de meandro pandaren"] = {
1245223,
},
["[DNT] [AUTOGEN] Collect Kun-Lai Lacquered Rickshaw - do not use - new asset"] = {
1245224,
},
["Añadir pedestal de Kotmogu"] = {
1245225,
},
["Añadir orbe de poder de Kotmogu"] = {
1245226,
},
["Añadir carromato de empanadillas intemporal"] = {
1245227,
},
["[DNT] [AUTOGEN] Collect Hanging Paper Lanterns - do not use - duplicate"] = {
1245228,
},
["Añadir bandera de duelos de la Alianza"] = {
1245229,
},
["Añadir bandera de duelos de la Horda"] = {
1245230,
},
["Añadir bandera de los Centinelas Ala de Plata"] = {
1245231,
},
["Añadir bandera de los Escoltas Grito de Guerra"] = {
1245232,
},
["[DNT] [AUTOGEN] Collect Kyrian Spirit Healer - DO NOT USE - NPC tech not ready yet"] = {
1245233,
},
["Añadir vagoneta de Reptaterra"] = {
1245234,
},
["Añadir cristal de Cargahonda"] = {
1245235,
},
["Añadir cañón de distorsión k'areshi desactivado"] = {
1245236,
},
["Añadir chimenea pandaren"] = {
1245237,
},
["Añadir bandera de duelos de contendiente"] = {
1245253,
},
["Añadir estandarte de campo de batalla de la Alianza"] = {
1245254,
},
["Añadir estandarte de la Alianza reforzado"] = {
1245255,
},
["Añadir estandarte de campo de batalla de la Horda"] = {
1245256,
},
["Añadir estandarte de la Horda reforzado"] = {
1245257,
},
["Añadir estandarte de campo de batalla no disputado"] = {
1245258,
},
["Añadir bandera del campo de batalla de Tormenta Abisal"] = {
1245259,
},
["Añadir potenciación de rabioso"] = {
1245260,
},
["Añadir cristal morado enigmático"] = {
1245261,
},
["Añadir potenciación de sanador"] = {
1245262,
},
["Añadir potenciación de asaltante"] = {
1245263,
},
["Añadir cama de sabio pandaren"] = {
1245264,
},
["Añadir potenciación de guardián"] = {
1245265,
},
["Añadir potenciación caótica"] = {
1245266,
},
["Añadir potenciación misteriosa"] = {
1245267,
},
["Añadir poste de luz de la Marisma de Zangar"] = {
1245268,
},
["Añadir pequeña zona de champiñones de Zangar"] = {
1245269,
},
["Añadir estante de Zangar recio"] = {
1245270,
},
["Añadir árbol de la Marisma de Zangar naranja"] = {
1245272,
},
["Añadir cuenco de champiñón de Zangar resplandeciente"] = {
1245273,
},
["Añadir taza de champiñón de Zangar resplandeciente"] = {
1245274,
},
["Añadir árbol de la Marisma de Zangar azul"] = {
1245275,
},
["Añadir árbol de la Marisma de Zangar verde"] = {
1245276,
},
["Añadir árbol de la Marisma de Zangar morado"] = {
1245277,
},
["Añadir árbol de la Marisma de Zangar marchito"] = {
1245278,
},
["Añadir árbol de la Marisma de Zangar marchito resplandeciente"] = {
1245279,
},
["Añadir champiñón de Zangar palpitante"] = {
1245281,
},
["[DNT] [AUTOGEN] Collect Orange Spore Light - endeavor canceled (inside only)"] = {
1245282,
},
["[DNT] [AUTOGEN] Collect Spore Light - endeavor canceled (inside only)"] = {
1245283,
},
["Añadir estandarte marcado por el Vacío galáctico"] = {
1245285,
},
["Grifo de Norteron adornado"] = {
1245357,
},
["Grifo de nidal de alto chamán"] = {
1245358,
},
["Grifo de las tierras altas de plumas de ceniza"] = {
1245359,
},
["Guía del cielo alascuas"] = {
1245361,
},
["Brizancada malhumorado"] = {
1245370,
},
["Piedra del Vacío k'areshi"] = {
1245440,
},
["Volador del Vacío escarlata"] = {
1245517,
},
["Recuerdo cristalizado"] = {
1251835,
1251838,
1251839,
1251841,
1251842,
1251843,
1251844,
1251846,
1251848,
1251850,
},
["Añadir puesto de mercader Nocheterna"] = {
1245601,
},
["Añadir coto de lujo de Suramar"] = {
1245603,
},
["Aurochs astral"] = {
1245604,
},
["Añadir biblioteca de Suramar"] = {
1245605,
},
["Añadir banco Nocheterna"] = {
1245606,
},
["Añadir mostrador de vino de arco"] = {
1245607,
},
["Pigmentos del viento"] = {
1245621,
},
["Añadir cajón lacado pandaren"] = {
1245655,
},
["Añadir tienda del Pico Serenidad"] = {
1245656,
},
["Añadir campana ceremonial de Shaohao"] = {
1245657,
},
["Esporas bomba"] = {
1245662,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Pillow01_Destroyed.m2"] = {
1245802,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_BeanBag01_Destroyed.m2"] = {
1245803,
},
["Indumentaria: Colección escalofriante del Jinete"] = {
1245880,
},
["Añadir farol Nocheterna"] = {
1245894,
},
["Añadir poste de cerca de Suramar"] = {
1245895,
},
["Añadir aplique de Suramar"] = {
1245896,
},
["Añadir asiento shal'dorei"] = {
1245897,
},
["Añadir alfombra tradicional shal'dorei grande"] = {
1245898,
},
["Añadir mesa ornamental de Suramar"] = {
1245899,
},
["Añadir mesa ornamental de Suramar cubierta"] = {
1245900,
},
["Añadir mesa cuadrada de Suramar"] = {
1245901,
},
["Añadir mesa cuadrada de Suramar cubierta"] = {
1245902,
},
["Añadir mesa de Suramar cubierta pequeña"] = {
1245903,
},
["Añadir mesa de joyero Nocheterna"] = {
1245904,
},
["Añadir alfombra tradicional shal'dorei"] = {
1245905,
},
["Añadir alfombra circular shal'dorei"] = {
1245906,
},
["Añadir estante de muro Nocheterna"] = {
1245907,
},
["Añadir cerca de Suramar"] = {
1245908,
},
["Añadir celda de contención de Suramar"] = {
1245909,
},
["Añadir farola de Suramar"] = {
1245910,
},
["Añadir cajón de almacenamiento de Suramar"] = {
1245912,
},
["Bandeja de queso y mina de Dorn"] = {
1245993,
},
["Indumentaria: Colección macabra del Jinete"] = {
1246036,
},
["Indumentaria: Colección ardiente del Jinete"] = {
1246039,
},
["Indumentaria: Colección santificada del Jinete"] = {
1246041,
},
["Añadir ventana de Suramar"] = {
1246069,
},
["Añadir tienda abierta shal'dorei"] = {
1246070,
},
["Añadir cabeza de dragón esquelético de Disparo certero"] = {
1246075,
},
["Valor humeante"] = {
1246166,
},
["Añadir muñeco-diana pandaren"] = {
1246181,
},
["Añadir jarra tradicional de la Fiesta de la Cerveza"] = {
1246265,
},
["Añadir muñeco-diana venthyr"] = {
1246266,
},
["Añadir mesa de piedra dracónica"] = {
1246267,
},
["Añadir mesa de piedra pentagonal"] = {
1246268,
},
["Añadir aplique de Valdrakken"] = {
1246269,
},
["Añadir barril con franjas de Valdrakken"] = {
1246270,
},
["Añadir cajón de almacenamiento de Valdrakken"] = {
1246271,
},
["Añadir cajón de almacenamiento de Valdrakken largo"] = {
1246272,
},
["Añadir cerca de Valdrakken"] = {
1246273,
},
["Añadir poste de cerca de Valdrakken"] = {
1246274,
},
["Añadir jarrón verdeante de Valdrakken"] = {
1246275,
},
["Añadir fuente de jardín de Valdrakken"] = {
1246276,
},
["Añadir telescopio de Thaldraszus"] = {
1246277,
},
["Añadir cama nido dracónica"] = {
1246278,
},
["Collect [DNT] Valdrakken Bookcase - DO NOT USE - newer asset in place"] = {
1246279,
},
["Añadir candelabro de Valdrakken"] = {
1246280,
},
["Añadir escritos de dracthyr estudioso"] = {
1246281,
},
["Añadir literatura del Vuelo Azul"] = {
1246282,
},
["Añadir literatura del Vuelo Verde"] = {
1246283,
},
["Añadir literatura del Vuelo Rojo"] = {
1246284,
},
["Añadir alfombra circular dracónica"] = {
1246285,
},
["Añadir bandido manco no letal"] = {
1246286,
},
["Poción de sabio"] = {
1246679,
},
["[DNT] [AUTOGEN] Collect DuelingFlag_HousingProp.m2 - DO NOT USE - tester asset"] = {
1246287,
},
["Añadir el gran tesoro"] = {
1246288,
},
["Añadir portal a la condenación"] = {
1246289,
},
["M3DDY de bolsillo"] = {
1246312,
},
["Invocar a Meddy"] = {
1246335,
},
["Arsenal: armamento desgastado del Martillo Crepuscular"] = {
1246619,
},
["Frasco sanador"] = {
1246659,
},
["Poción de energía"] = {
1319562,
},
["Medir corrupción"] = {
1246762,
},
["Añadir mesa de almacenamiento del Ventajo"] = {
1246777,
},
["Volador del Vacío azur"] = {
1246781,
},
["Vestiduras de caminaluz"] = {
1246785,
},
["Lira sin'dorei enjoyada"] = {
1246891,
},
["Estatua de los Altonato esplendoroso"] = {
1246892,
},
["Réplica de mural haranir"] = {
1246893,
},
["Reloj de arena sin'dorei brillante"] = {
1246894,
},
["Pico sin'dorei animado"] = {
1246902,
},
["Depósito postal ren'dorei"] = {
1246903,
},
["Martillo sin'dorei animado"] = {
1246906,
},
["Tomo de magias thalassianas hechizado"] = {
1246907,
},
["Hoguera de llamarraíz"] = {
1246908,
},
["Vinosol thalassiano autoservible"] = {
1246909,
},
["Almohada de Lunargenta chic"] = {
1246919,
},
["Indumentaria: Colección ceremonial de los Barbabronce"] = {
1246924,
},
["Indumentaria: Colección ceremonial del Portavoz"] = {
1246928,
},
["Alforja de zancavacío"] = {
1246929,
},
["Cama con dosel haranir"] = {
1246939,
},
["Mesa haranir sencilla"] = {
1246940,
},
["Alfombra haranir cosida"] = {
1246941,
},
["Silla haranir recia"] = {
1246942,
},
["Almohada de cuero haranir acolchada"] = {
1246943,
},
["Indumentaria: Colección ceremonial de los Martillo Salvaje"] = {
1246946,
},
["Indumentaria: Colección ceremonial de los Hierro Negro"] = {
1246951,
},
["Esencia umbría"] = {
1246966,
},
["Añadir baúl de Ventormenta"] = {
1246969,
},
["Añadir mesa de madera de Ventormenta grande"] = {
1246970,
},
["Añadir banco de madera de Ventormenta"] = {
1246971,
},
["Añadir taburete de madera de Ventormenta"] = {
1246972,
},
["Añadir mesa de madera de Ventormenta"] = {
1246973,
},
["Añadir peñasco redondeado por arriba"] = {
1246974,
},
["Añadir peñasco plano"] = {
1246975,
},
["Añadir peñasco cimacolina"] = {
1246976,
},
["Añadir letrero del Punto de la Fundadora"] = {
1247068,
},
["Añadir guja kaldorei ornamental"] = {
1247069,
},
["Añadir refinería de kafa grúmel"] = {
1247070,
1262463,
},
["Añadir tienda grúmel"] = {
1247071,
},
["Añadir montón de jarras de kafa"] = {
1247072,
},
["Añadir leche en polvo para kafa"] = {
1247073,
1262469,
},
["Añadir letrero del Salón Juego de Manos"] = {
1247074,
1262470,
},
["Añadir mesa de kafa de Dalaran"] = {
1247075,
1262474,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue02.m2"] = {
1247076,
},
["Pilón de estasis"] = {
1247083,
},
["Don del tecnomántico"] = {
1247093,
},
["Tambor de lazos renovados"] = {
1247311,
},
["Añadir puesto de barricas de Ventormenta"] = {
1247323,
},
["Añadir cesta tejida de los Páramos de Poniente"] = {
1247324,
},
["Añadir glorieta de Ventormenta"] = {
1247325,
},
["Añadir pérgola y cuenca de Ventormenta"] = {
1247326,
},
["Añadir pérgola arqueada de Ventormenta"] = {
1247327,
},
["Añadir letrina de madera"] = {
1247328,
},
["Añadir estante de escriba kaldorei"] = {
1247329,
},
["Añadir hoguera para cocinar"] = {
1247331,
},
["Añadir palmera suculenta del Ventajo"] = {
1247332,
},
["Añadir cactus luchador del Ventajo"] = {
1247333,
},
["Añadir planta rodadora del Ventajo"] = {
1247334,
},
["Añadir palmera del Ventajo"] = {
1247335,
},
["Añadir arbusto de arándanos de Nagrand"] = {
1247336,
},
["Añadir arbusto de hosta de Los Baldíos"] = {
1247337,
},
["Añadir árbol lanzardiente de Azshara"] = {
1247338,
},
["Añadir zona de hierba resistente del Ventajo"] = {
1247339,
},
["Añadir cactus de Durotar en flor"] = {
1247340,
},
["Añadir acacia del Ventajo"] = {
1247341,
},
["Añadir pincelblanco de Elwynn"] = {
1247342,
},
["Añadir goblárbol del Ventajo"] = {
1247343,
},
["Añadir flores de aster del anochecer"] = {
1247344,
},
["Añadir pincel rosa del Ventajo"] = {
1247345,
},
["Añadir rosumbría"] = {
1247346,
},
["Añadir arbusto de baya ocaso"] = {
1247347,
},
["Añadir pincelsombra del Bosque del Ocaso"] = {
1247348,
},
["Añadir hiedra reptante de celosía"] = {
1247349,
},
["Añadir matorral de sicomoro del Bosque del Ocaso"] = {
1247350,
},
["Añadir florecimiento espiritual"] = {
1247351,
},
["Añadir rosa gilneana"] = {
1247352,
},
["Añadir arbusto de amanecer de Lunargenta"] = {
1247353,
},
["Añadir zona de hierba floreciente del Punto de la Fundadora"] = {
1247354,
},
["Añadir pila de hojas otoñales"] = {
1247355,
},
["Añadir castaño joven"] = {
1247356,
},
["Añadir pincelflama del Ventajo"] = {
1247357,
},
["Añadir piedra conmemorativa dracónica"] = {
1247358,
},
["Añadir espejo majestuoso de dragón"] = {
1247359,
},
["Añadir taburete de piedra de Valdrakken"] = {
1247360,
},
["Añadir trono dorado de Valdrakken"] = {
1247361,
},
["Añadir juego de té de dracthyr elegante"] = {
1247362,
},
["Añadir cofre de tesoro de dragón"] = {
1247363,
},
["Añadir tienda de mercado de Valdrakken"] = {
1247364,
},
["Añadir cajón de madera élfico"] = {
1247365,
},
["Añadir banco de trabajo de Ventormenta"] = {
1247389,
},
["Añadir escritorio de escriba de Villanorte"] = {
1247390,
},
["Añadir tienda de joyero"] = {
1247391,
},
["Añadir caseta de perro de madera"] = {
1247392,
},
["Añadir cama de soldado de la Alianza"] = {
1247393,
},
["Añadir carromato de vendedor ambulante de Ventormenta"] = {
1247394,
},
["Valor agostador"] = {
1247422,
},
["Golpe crítico renovado"] = {
1247568,
},
["Celeridad renovada"] = {
1247569,
},
["Maestría renovada"] = {
1247570,
},
["Versatilidad renovada"] = {
1247571,
},
["[DNT] Freedom"] = {
1247603,
},
["Regalo de Shadra"] = {
1247624,
},
["Estrella en un tarro"] = {
1247681,
},
["Añadir tumbona playera relajante goblin con soporte para la taza"] = {
1247660,
},
["Añadir taburete de Amirdrassil"] = {
1247661,
},
["Bombardero de la Fiesta de la Cerveza"] = {
1247662,
},
["Añadir estante élfico con encanto"] = {
1247666,
},
["Trampa de traslación artesanal"] = {
1247687,
},
["Indumentaria: Armadura de placas de capitán marcado por el Vacío"] = {
1247748,
},
["Indumentaria: Equipo de batalla de asediador marcado por el Vacío"] = {
1247749,
},
["Indumentaria: Atuendo de hoja marcada por el Vacío"] = {
1247750,
},
["Indumentaria: Envolturas de vidente marcado por el Vacío"] = {
1247751,
},
["Indumentaria: Fardo de capas etéreas"] = {
1247772,
},
["Indumentaria: Alijo de lazos k'areshi"] = {
1247776,
},
["Indumentaria: Alijo de fajín de los etéreos"] = {
1247779,
},
["Añadir cerca de Elwynn"] = {
1247780,
},
["Añadir poste de cerca de Elwynn"] = {
1247781,
},
["Añadir carromato de comida de Villadorada"] = {
1247782,
},
["Añadir portavelas de errante de ciudad"] = {
1247783,
},
["Añadir barril de Villanorte"] = {
1247784,
},
["Añadir cajón de almacenamiento de madera"] = {
1247785,
},
["Añadir mesa de dibujo de arquitecto"] = {
1247786,
},
["Añadir expositor de armas de Ventormenta"] = {
1247787,
},
["Añadir zona de hierba de Elwynn"] = {
1247788,
},
["Añadir extensión de hierba de Elwynn"] = {
1247789,
},
["[DNT] [AUTOGEN] Collect Rugged Brazier - DO NOT USE - neighborhood use only"] = {
1247790,
},
["Collect [DNT] Standing Rugged Brazier - DO NOT USE - neighborhood use only"] = {
1247791,
},
["[DNT] [AUTOGEN] Collect Rugged Fire Pit - DO NOT USE - neighborhood use only"] = {
1247792,
},
["Añadir trofeo de colmipala de Nesingwary"] = {
1247793,
},
["Añadir trofeo de alce de Nesingwary"] = {
1247794,
},
["Añadir rotonda corrompida por el Vacío"] = {
1247795,
},
["Añadir silla de madera tosca"] = {
1247796,
},
["Añadir zona de hierba pequeña de Elwynn"] = {
1247797,
},
["Añadir arqueta de dragón nimbo dorado"] = {
1248037,
},
["Añadir expositor de armas de los Cinco Albores"] = {
1248039,
},
["Añadir Santuario de los Cinco Albores del Pez Humeante"] = {
1248040,
},
["Añadir carromato de estofado Zarpa Férrea"] = {
1248041,
},
["Añadir farol de hierro con caperuza"] = {
1248042,
},
["Añadir poste de luz de Ventormenta"] = {
1248043,
},
["Añadir réplica de altar de sangrevil"] = {
1248044,
},
["[DNT] [AUTOGEN] Collect Dreadscar Battle Planning Map - do not use - new asset"] = {
1248045,
},
["Añadir mesa de planes de los Cinco Albores"] = {
1248046,
},
["Añadir estandarte de la Cosecha Oscura"] = {
1248047,
},
["Galas de corsario velosalobre"] = {
1248104,
},
["Esqueje deformado por el abismo"] = {
1248307,
},
["Extraer fibra"] = {
1248106,
},
["Añadir gong de monasterio"] = {
1248166,
},
["Añadir estantería de Cicatriz del Terror"] = {
1248167,
},
["Añadir estrado Cicatriz del Terror"] = {
1248168,
},
["Añadir máscara tiki furiosa"] = {
1248176,
},
["Añadir máscara vudú misteriosa"] = {
1248177,
},
["Añadir máscara Amani tocada por los espíritus"] = {
1248178,
},
["Añadir mesa del Vacío Cósmico"] = {
1248179,
},
["Añadir estatua de los Altonato esplendorosa"] = {
1248180,
},
["Indumentaria: Mantones alados de centinela hueco"] = {
1248215,
},
["Indumentaria: Coberturas viles salvajes de sabueso calcinado"] = {
1248220,
},
["Indumentaria: Plumas del águila madre"] = {
1248221,
},
["Indumentaria: Capas rúnicas inmaculadas de tejehechizos"] = {
1248223,
},
["Indumentaria: Sudarios de heraldo de medianoche"] = {
1248224,
},
["Indumentaria: Genialidad efímera de augur"] = {
1248225,
},
["Indumentaria: Brisa de tormentas caídas"] = {
1248226,
},
["Indumentaria: Capas doradas del batallón luciente"] = {
1248228,
},
["Indumentaria: Recuerdos de una estrella moribunda"] = {
1248230,
},
["Indumentaria: Manteos del eclipse súbito"] = {
1248231,
},
["Indumentaria: Chales de furia canalizada"] = {
1248232,
},
["Indumentaria: Locura omnisciente de inquisidor"] = {
1248233,
},
["Indumentaria: Manteos de arma viviente"] = {
1248234,
},
["Vestiduras de zancavacío"] = {
1248235,
},
["Añadir blandón colgante tauren"] = {
1248238,
},
["Crestacuerno Kalu'ak"] = {
1248309,
},
["Indumentaria: Vestiduras de vidente desvinculado"] = {
1248310,
},
["Indumentaria: Atuendo de espadachín desvinculado"] = {
1248311,
},
["Indumentaria: Equipamiento de asediador desvinculado"] = {
1248312,
},
["Indumentaria: Armadura de placas completa de capitán desvinculado"] = {
1248313,
},
["Añadir planetario de la Cosecha Oscura"] = {
1248330,
},
["Añadir aplique humeante"] = {
1248448,
},
["Pergamino del Templo de Zin-Malor"] = {
1248495,
},
["Hacer señal a Astre"] = {
1248496,
},
["Bolsa sin fondo de entropía"] = {
1248507,
},
["Título de la celebración bronce: Entusiasta de Khaz Algar"] = {
1248520,
},
["Tonel ren'dorei recio"] = {
1248619,
},
["Banco de bronce para descansar"] = {
1248620,
},
["Escrito tocado por el Vacío flotante"] = {
1248621,
},
["Estante hogareño sin'dorei"] = {
1248622,
},
["Pluma de compositor animada"] = {
1248623,
},
["Pergamino sin'dorei abierto"] = {
1248624,
},
["Libro de Canción Eterna dorado"] = {
1248625,
},
["Pluma de fénix sin'dorei"] = {
1248626,
},
["Estantes de muro hogareños"] = {
1248627,
},
["Pergamino colgante salvaje"] = {
1248628,
},
["Letrero de Harandar"] = {
1248630,
},
["Estantería altísima magnífica"] = {
1248631,
},
["Montar ornato"] = {
1248651,
},
["Equipo fantasmal"] = {
1263310,
},
["Montón de cronoconsultas"] = {
1248769,
},
["Astilla del Vacío"] = {
1248973,
},
["Indumentaria: Atuendo desgastado de cultor Crepuscular"] = {
1248993,
},
["Varita de proporciones diminutas"] = {
1248999,
},
["Añadir réplica de forja maldita de los Nathrezim"] = {
1249083,
},
["Añadir réplica de la Forja de Odyn"] = {
1249084,
},
["Añadir reposagujas Illidari"] = {
1249085,
},
["Añadir blandón del Bastión Celestial"] = {
1249086,
},
["Añadir mesa de guerra del Bastión Celestial"] = {
1249087,
},
["Añadir estandarte Illidari"] = {
1249088,
},
["Añadir centinela de cráneos Illidari"] = {
1249089,
},
["Añadir estandarte Valarjar"] = {
1249090,
},
["Añadir barrica de celebración Valarjar"] = {
1249091,
},
["Añadir muro de escudos Valarjar"] = {
1249092,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Pergamino de poderío"] = {
1249178,
},
["Añadir mapa de exploración del Martillo Vil"] = {
1249218,
},
["Añadir incensario de valedor"] = {
1249225,
},
["Añadir expositor de armas dracthyr"] = {
1249226,
},
["Añadir alfombra elegante de evocador"] = {
1249227,
},
["Añadir estandarte de ópalo de potenciador"] = {
1249228,
},
["Añadir mesa de artesano dracónico"] = {
1249229,
},
["Añadir nidal de los Jinetes del Viento"] = {
1249231,
},
["Añadir expositor de lanzas del Bastión Celestial"] = {
1249232,
},
["Añadir espejo de pie élfico"] = {
1249242,
},
["Añadir estatua sin'dorei reverente"] = {
1249243,
},
["Dundun"] = {
1249256,
1298951,
},
["Añadir réplica del Escrito de secretos viles"] = {
1249367,
},
["Trato: Cártel Zo"] = {
1249462,
1249463,
},
["Trato: Cártel Ba"] = {
1249465,
1249466,
},
["Trato: Cártel Om"] = {
1249467,
1249468,
},
["Encantamiento alegre - Etéreo"] = {
1249469,
},
["Transmutador del cártel"] = {
1249473,
},
["Pergamino de elementos"] = {
1249538,
},
["Pergamino de fluidez"] = {
1249541,
},
["Indumentaria: La colección de invierno de noble"] = {
1249608,
},
["Indumentaria: La colección de invierno de navegante"] = {
1249611,
},
["Indumentaria: La colección de invierno de Drustvar"] = {
1249614,
},
["Indumentaria: Colección de invierno tocada por el Vacío"] = {
1249622,
},
["Añadir saco de suministros Amani"] = {
1249653,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool03.m2"] = {
1249654,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Storage_Barrel01.m2"] = {
1249655,
},
["Añadir barril fungárico"] = {
1249656,
},
["Añadir cartel del Punto de la Fundadora"] = {
1249842,
},
["Añadir señal de navegación del Punto de la Fundadora"] = {
1249843,
},
["Añadir blandón de devastador"] = {
1249844,
},
["Vackpack [DNT]"] = {
1249861,
},
["Indumentaria: Atuendo forestal de aldeano"] = {
1250083,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01.m2"] = {
1250086,
},
["Añadir bienvenida dorada sin'dorei"] = {
1250092,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01_Unlit.m2"] = {
1250093,
},
["Indumentaria: Atuendo costero de aldeano"] = {
1250109,
},
["Indumentaria: Atuendo rural de aldeano"] = {
1250112,
},
["Indumentaria: Atuendo urbano de aldeano"] = {
1250113,
},
["Añadir taburete de pie de madera pequeño"] = {
1250219,
},
["Añadir expositor de armas con colmillos"] = {
1250220,
},
["Añadir bañera de Orgrimmar vacía"] = {
1250221,
},
["Añadir placa de piedra con runas"] = {
1250222,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Send Event (Hufton)"] = {
1250281,
},
["Crestacuerno a prueba de ballenas"] = {
1250285,
},
["Crestacuerno zancatémpanos"] = {
1250287,
},
["Crestacuerno vadearriscos"] = {
1250288,
},
["Añadir expositor de armas del Refugio Alblanco"] = {
1250326,
},
["Añadir réplica del Tomo de los ancianos"] = {
1250327,
},
["Añadir mapa de planes de la Espada de Ébano"] = {
1250328,
},
["Añadir escrito de la Espada de Ébano"] = {
1250329,
},
["Añadir mesa de trabajo de Acherus"] = {
1250330,
},
["Añadir expositor de armas de la Espada de Ébano"] = {
1250332,
},
["Añadir cuadro \"Eterna dicha del otoño\""] = {
1250343,
},
["Añadir cuadro \"Corazón de Quel'Thalas\""] = {
1250344,
},
["Añadir cuadro \"Ciudadela del Vacío interminable\""] = {
1250345,
},
["Añadir cuadro \"Baluarte del bosque\""] = {
1250346,
},
["Añadir cuadro \"Sotosilva verdeante\""] = {
1250347,
},
["Añadir réplica de la forja de almas de Acherus"] = {
1250348,
},
["Añadir estandarte de la Espada de Ébano"] = {
1250349,
1256817,
},
["Añadir réplica del Altar de la Cacería Eterna"] = {
1250352,
},
["Añadir galería de arquero de la Senda Oculta"] = {
1250353,
},
["Añadir réplica de Historias de la caza"] = {
1250354,
},
["Añadir estandarte de la Senda Oculta"] = {
1250355,
},
["Cría de ampollino"] = {
1250360,
},
["Reptaseda"] = {
1250361,
},
["Sapo lóbrego"] = {
1250362,
},
["Pangolitín"] = {
1250363,
},
["Cría de dracohalcón verde"] = {
1250365,
},
["Esporiélago azur"] = {
1250366,
},
["Sanguijuela morada de los pantanos"] = {
1250367,
1267222,
},
["Sanguijuela verde de los pantanos"] = {
1250368,
},
["Cría de chasquelagarto negra"] = {
1250369,
},
["Renacuatata canela"] = {
1250371,
},
["Reptarboledas canela"] = {
1250373,
},
["Volantón akil"] = {
1250374,
},
["Añadir vela de la Guardia de Tirisfal"] = {
1250389,
},
["Añadir mapa de guerra de la Guardia de Tirisfal"] = {
1250390,
},
["Añadir blandón de la Guardia de Tirisfal"] = {
1250391,
},
["Añadir estandarte Tejesueños"] = {
1250392,
},
["Añadir esqueje de la Semilla de los Tiempos"] = {
1250393,
},
["Ur'zul vinculado a la bilis"] = {
1250481,
},
["Ur'zul espantoso"] = {
1250482,
},
["Ola de calor de alascuas"] = {
1250508,
},
["Núcleo de aguja de Luz"] = {
1250527,
},
["Frasco de corredor de fletes"] = {
1250533,
},
["Eco de la maldición perpetua"] = {
1250541,
},
["Sigilo de perforamentes"] = {
1250546,
},
["Mandato de ejecución del Vacío"] = {
1250557,
},
["Garfio torcido de Trancón"] = {
1254193,
1255379,
},
["Estandarte de guerra de Kroluk"] = {
1250563,
},
["Último rugido de Xathuux"] = {
1250564,
},
["Ira de Nalorakk"] = {
1250567,
},
["Añadir réplica del Altar de los antiguos reyes"] = {
1250570,
},
["Añadir estandarte de la Mano de Plata"] = {
1250571,
},
["Añadir alfombra de pasillo del Sagrario de la Luz"] = {
1250572,
},
["Añadir réplica del Tratado de los Antiguos Reyes"] = {
1250573,
},
["Añadir candelabros del Sagrario de la Luz"] = {
1250574,
},
["Añadir tributo a los caídos de la Mano de Plata"] = {
1250575,
},
["Añadir expositor de armas de la Mano de Plata"] = {
1250576,
},
["Lomopizarra perdido en fase"] = {
1250578,
},
["Añadir estandarte de la Guardia de Tirisfal"] = {
1250579,
},
["Semilla de la naturaleza devoradora"] = {
1250580,
1259351,
},
["Marca de la Luz"] = {
1250582,
},
["Replicador de gelatina"] = {
1250584,
},
["Llama vinculante"] = {
1250587,
1283373,
},
["Reserva de escarcha permanente"] = {
1250588,
},
["Plaga reptadora"] = {
1250589,
},
["Medicina micólica"] = {
1250591,
},
["Añadir lápida del Punto de la Fundadora"] = {
1250592,
},
["Añadir lápida del Punto de la Fundadora pequeña"] = {
1250593,
},
["Añadir lápida del Punto de la Fundadora alta"] = {
1250594,
},
["Añadir lápida del Punto de la Fundadora grande"] = {
1250595,
},
["Susurro del ánima del ocaso"] = {
1250596,
},
["Corazón de viento"] = {
1250599,
},
["Ojo del Vacío ahogado"] = {
1250601,
},
["Receptáculo de almas"] = {
1250602,
},
["Pimpollo del albarraíz"] = {
1250604,
},
["Añadir pozo del Vacío del Cónclave de la Luz Abisal"] = {
1250677,
},
["Añadir pedestal del Cónclave"] = {
1250678,
},
["Añadir pozo de Luz de la Luz Abisal"] = {
1250679,
},
["Añadir altar conjurado del guardián"] = {
1250680,
},
["Añadir escrito del corrupto"] = {
1250681,
},
["Reserva de vino de arco de lady Marilin"] = {
1257884,
},
["Papeo imperecedero"] = {
1250721,
},
["Injertado con sombras"] = {
1250729,
},
["Injertado con Luz"] = {
1250731,
},
["Draco Thorignir"] = {
1250740,
},
["Abrazo de la noche"] = {
1250761,
},
["Añadir trono de señor vrykul"] = {
1250856,
},
["Añadir comunicador holográfico de la Legión"] = {
1250858,
},
["Añadir cadena colgante de acero vil"] = {
1250859,
},
["Añadir antorcha vil de la Legión"] = {
1250860,
},
["Añadir pozo de corrupción"] = {
1250861,
},
["Añadir blandón vil de la Legión"] = {
1250862,
},
["Añadir afijo de piedra angular: Ocaso del Infinito"] = {
1250864,
},
["Añadir afijo de piedra angular: Líneas temporales manifestadas"] = {
1250865,
},
["Añadir afijo de piedra angular: Reflejos del crepúsculo"] = {
1250866,
},
["Piedra de hogar de asaltante temporal"] = {
1250878,
},
["Basilisco de piedra Ley"] = {
1250879,
},
["Basilisco de pizarra vil"] = {
1250880,
},
["Basilisco de aguamarina"] = {
1250881,
},
["Terracechador Illidari"] = {
1250882,
},
["Acechador maculado Illidari"] = {
1250884,
},
["Cuernoviejo de las Tierras Altas"] = {
1250886,
},
["Indumentaria: Guardahombros del vidente del páramo"] = {
1250890,
},
["Indumentaria: Manteos antiguos de los reshii"] = {
1250891,
},
["Lanzamiento de panfleto"] = {
1250893,
},
["Añadir cadena vertical de acero vil"] = {
1251031,
},
["Añadir tenedor prohibido"] = {
1251048,
1262486,
},
["Añadir aparato de tortura de la Legión"] = {
1251177,
},
["Añadir antorcha vil de señor Eredar"] = {
1251178,
},
["Añadir tapiz de cuero con colmillos"] = {
1251179,
},
["Añadir pelambre de estandarte del Ventajo"] = {
1251180,
},
["Añadir altar de las llamas corruptas"] = {
1251181,
},
["Añadir yunque de forjametales dracónico"] = {
1251182,
},
["Añadir réplica del martillo de Grathardormu"] = {
1251184,
},
["Añadir regadera de jardinero"] = {
1251185,
1262485,
},
["Añadir atril de subastador dracónico"] = {
1251186,
1262487,
},
["Añadir grímpola de Depositario Obsidiana"] = {
1251187,
1262488,
},
["Añadir grímpola de Garfa Oscura"] = {
1251188,
},
["Añadir pierna de carnero asada"] = {
1251189,
1262489,
},
["Añadir carro de comerciante dracónico al almacenamiento"] = {
1251190,
},
["Añadir balanza de artesano"] = {
1251191,
},
["Añadir cristal de aprendizaje del Nido Bélico"] = {
1251192,
1262491,
},
["Añadir aparato de alascuadrón antiguo"] = {
1251193,
},
["Águila Monte Alto de copa de árbol"] = {
1251255,
},
["Sable de maná de escarcha Ley"] = {
1251257,
},
["Añadir afijo de piedra angular: Reforzada tiránica"] = {
1251259,
},
["Sable de maná de la Fuente de la Noche"] = {
1251264,
},
["Sable de maná de baya de arco"] = {
1251265,
},
["Raya de maná marcada por la vileza"] = {
1251279,
},
["Raya de maná sangrediente"] = {
1251281,
},
["Raya de maná albina"] = {
1251283,
},
["Raya de maná luminosa"] = {
1251284,
},
["Trotador crepuscular"] = {
1251295,
},
["Trotasoles dorado"] = {
1251297,
},
["Trotador turquesa"] = {
1251298,
},
["Pesadilla penumbra oscura"] = {
1251300,
},
["Corcel óseo del triunfo"] = {
1251305,
},
["Corcel óseo del derramamiento de sangre"] = {
1251307,
},
["Corcel óseo de la peste"] = {
1251309,
},
["Corcel óseo del olvido"] = {
1251311,
},
["Añadir biombo de Lunargenta"] = {
1251353,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Screen02.m2"] = {
1251354,
},
["Añadir biombo de madera de Luz carmesí"] = {
1251355,
},
["Talbuk de sable cuernolargo"] = {
1251396,
},
["Vagarruinas granate"] = {
1251397,
},
["Talbuk uñalúgubre cuernolargo"] = {
1251398,
},
["Talbuk de Argus cuernolargo"] = {
1251399,
},
["Talbuk de berilo cuernolargo"] = {
1251400,
},
["Plumasol Amani"] = {
1251433,
},
["Añadir armario de boticario Descoronado"] = {
1251442,
},
["Añadir suministros de boticario Descoronado"] = {
1251443,
},
["Añadir estandarte de los Descoronados"] = {
1251444,
},
["Añadir mesa de planes de los Descoronados"] = {
1251445,
},
["Añadir réplica del Crisol de los Descoronados"] = {
1251446,
},
["Añadir copia robada del libro de sangre"] = {
1251447,
},
["Añadir estandarte del Cónclave de la Luz Abisal"] = {
1251449,
},
["Añadir réplica del Altar de Luz y Sombra"] = {
1251450,
},
["Añadir réplica de Palabra del Cónclave"] = {
1251451,
},
["Añadir pergamino del Cónclave"] = {
1251452,
},
["Añadir pérgola de jardín exuberante"] = {
1251453,
},
["Añadir huevo hongoso colorido"] = {
1251454,
},
["Añadir huevo con puntos colorido"] = {
1251455,
},
["Añadir huevo a rayas colorido"] = {
1251456,
},
["Añadir luz de techo de flor primaveral"] = {
1251457,
},
["Añadir estante de flor primaveral"] = {
1251458,
},
["Energía del sol"] = {
1251504,
},
["Naloki"] = {
1251593,
},
["Añadir columna de cristal carmesí"] = {
1251604,
},
["Añadir núcleo de cristal carmesí"] = {
1251605,
},
["Añadir fragmento de cristal carmesí"] = {
1251606,
},
["Clamavientos Amani"] = {
1251630,
},
["Indumentaria: Colección forestal de aldeano"] = {
1251631,
},
["Indumentaria: Colección costera de aldeano"] = {
1251633,
},
["Indumentaria: Colección rural de aldeano"] = {
1251635,
},
["Indumentaria: Colección urbana de aldeano"] = {
1251636,
},
["Añadir forja de artesano dracónico"] = {
1251637,
},
["Añadir mesa de bar del Ventajo pequeña"] = {
1251638,
},
["Añadir altar elemental de la Vorágine"] = {
1251639,
},
["Añadir réplica de Palabras de viento y tierra"] = {
1251640,
},
["Añadir pedestal de la sabiduría de la Vorágine"] = {
1251641,
},
["Añadir pelajes de clarividente"] = {
1251642,
},
["Añadir estandarte de la Vorágine"] = {
1251643,
},
["Succionar seda"] = {
1251647,
},
["Añadir aplique colgante con cuernos"] = {
1251656,
},
["Glugluteador de las Tierras Altas"] = {
1251680,
},
["Pavo estrafalario"] = {
1251685,
},
["Pavo de guerra berenjena"] = {
1251689,
},
["Pavo preciado"] = {
1251690,
},
["Planearboledas caescarcha"] = {
1251697,
},
["Vermis de maná morada"] = {
1251746,
},
["Planearboledas hojaceniza"] = {
1251762,
},
["Planearboledas ramapenumbra"] = {
1251764,
},
["Planearboledas talloflor"] = {
1251765,
},
["Vermis de maná azul"] = {
1251770,
},
["Vermis de maná colérica"] = {
1251771,
},
["Vermis de maná del Vacío"] = {
1251782,
},
["Guion de la Compañía de la Luz"] = {
1251817,
},
["Corazón de hambre ancestral"] = {
1251822,
},
["Corriente ascendente de Akil'zon"] = {
1251827,
},
["Añadir trozos de madera pintada"] = {
1251879,
},
["Añadir montón de trozos de madera pintada"] = {
1251880,
},
["Añadir arco Cenarion"] = {
1251881,
},
["Añadir mapa de exploración del Anillo de la Tierra"] = {
1251882,
},
["Añadir campanillas de viento de la Vorágine"] = {
1251884,
},
["Indumentaria: Armadura de tela de belicista forjado"] = {
1251895,
},
["Indumentaria: Armadura de cuero de belicista forjado"] = {
1251896,
},
["Indumentaria: Armadura de malla de belicista forjado"] = {
1251897,
},
["Indumentaria: Armadura de placas de belicista forjado"] = {
1251898,
},
["Arsenal: armas de belicista forjado"] = {
1251899,
},
["Añadir mochila de viaje de Bel'ameth"] = {
1251901,
},
["Barrera de piedra del Vacío"] = {
1251903,
},
["Esmerrrgl"] = {
1251934,
},
["Hacer un brindis"] = {
1251943,
},
["Matriz protectora de piedra del Vacío"] = {
1251983,
},
["Indumentaria: Armadura de tela de belicista preciado"] = {
1252052,
},
["Indumentaria: Armadura de cuero de belicista preciado"] = {
1252055,
},
["Indumentaria: Armadura de malla de belicista preciado"] = {
1252056,
},
["Indumentaria: Armadura de placas de belicista preciado"] = {
1252057,
},
["Arsenal: armas de belicista preciado"] = {
1252059,
},
["Indumentaria: Armadura de tela de belicista astral"] = {
1252066,
},
["Indumentaria: Armadura de cuero de belicista astral"] = {
1252068,
},
["Indumentaria: Armadura de malla de belicista astral"] = {
1252069,
},
["Indumentaria: Armadura de placas de belicista astral"] = {
1252070,
},
["Arsenal: armas de belicista astral"] = {
1252071,
},
["Indumentaria: Equipo de batalla cubierto por la marea"] = {
1252090,
},
["Marca de consunción"] = {
1252114,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Clicador de mascota mágico"] = {
1252228,
},
["Añadir choza abierta de Sombraluna"] = {
1252380,
},
["Añadir poste de cerca draénico"] = {
1252381,
},
["Añadir sofá sin respaldo draénico"] = {
1252382,
},
["Añadir carro de madera pandaren"] = {
1252384,
1262462,
},
["Añadir jarra para kafa de comandante"] = {
1252385,
1262467,
},
["Añadir jarra para kafa de cerámica"] = {
1252386,
},
["Añadir molinillo para kafa de Dalaran"] = {
1252387,
1262471,
},
["Añadir tienda Embaari bordada"] = {
1252395,
},
["Añadir mesa de madera draénica"] = {
1252396,
},
["Añadir mesa cuadrada draénica"] = {
1252397,
},
["Añadir invernadero de Sombraluna"] = {
1252398,
},
["Añadir estante de muro de madera draénico"] = {
1252399,
},
["Añadir expositor de armamento de Elodar"] = {
1252400,
},
["Añadir telescopio de ojoestelar draenei"] = {
1252401,
},
["Añadir farol de draenetista"] = {
1252402,
},
["Añadir mosaico \"Esperanza del atardecer"] = {
1252403,
},
["Añadir fuente de Karabor pequeña"] = {
1252441,
},
["Añadir barril bendecido por la luna"] = {
1252442,
},
["Añadir cuenco draénico"] = {
1252443,
},
["Pirodraco azur"] = {
1252638,
},
["Añadir sillón reclinable de Telredor"] = {
1252639,
},
["Añadir parrilla de cocina del Ventajo"] = {
1252640,
},
["Añadir alfombra circular de Argus"] = {
1252647,
},
["Añadir pérgola de granjero draenei"] = {
1252648,
},
["Añadir cerca draénica"] = {
1252649,
},
["Añadir emblema de la bendición del naaru"] = {
1252651,
},
["Añadir aplique de draenetista"] = {
1252652,
},
["Añadir lámpara de draenetista majestuosa"] = {
1252653,
},
["Escrito de instrucción de combate"] = {
1252671,
1253373,
},
["Emisor cósmico ilegal"] = {
1252831,
},
["Aspiradora biológica"] = {
1252797,
},
["Fardo hasta los topes de recompensas"] = {
1252822,
},
["Añadir mapa de mando de Luz Abisal"] = {
1252835,
},
["Añadir soporte de armas con colmillos"] = {
1252836,
},
["Añadir pérgola de Orgrimmar dentada"] = {
1252839,
},
["Añadir banco cubierto por un pellejo"] = {
1252840,
},
["Aprender mascotas argenta"] = {
1252847,
},
["Añadir forja draénica"] = {
1252870,
},
["Añadir poste de luz de draenetista"] = {
1252915,
},
["Añadir fuente de Karabor grande"] = {
1252916,
},
["Añadir fila de luces de draenetista"] = {
1252917,
},
["Cajón de reliquias vacío"] = {
1253042,
},
["Registrando cajón"] = {
1253043,
},
["Añadir mirada de centinela Alaluna"] = {
1253095,
},
["Añadir fuente vil"] = {
1253096,
},
["Zarpa de saptor marchito"] = {
1253110,
},
["Ídolo perdido de los hash'ey"] = {
1253111,
},
["Huacrapuco nemoroso"] = {
1253112,
},
["Tratado de segador del Vacío"] = {
1253113,
},
["Fisura del Vacío en colapso eterno"] = {
1253114,
},
["Urna de caos sellado"] = {
1253115,
},
["Don de Luz"] = {
1253116,
},
["Cáliz consagrado"] = {
1253117,
1259988,
},
["Cáliz profanado"] = {
1253118,
},
["Orden de reprensor sagrado"] = {
1253119,
},
["Recuerdo de cruzado glorioso"] = {
1253120,
},
["Dispositivo liberador de esporas"] = {
1253121,
},
["Grisgrís de confianza"] = {
1253122,
},
["Trotador castaño"] = {
1253129,
},
["Trotador de azufre"] = {
1253130,
},
["Dispositivo explosivo inestable"] = {
1253133,
},
["Añadir adorno de prueba"] = {
1253273,
},
["Tinto de Elrendar de Areyn"] = {
1257863,
},
["Rosa risueña de Sheri"] = {
1257892,
},
["Infusión Arcana de Limien"] = {
1257887,
},
["Imitación de Khadgar de Kryenna"] = {
1258410,
},
["Jarabe de oscumelón de Landraelanis"] = {
1257885,
},
["Visión de caminanubes de garza"] = {
1256593,
},
["Esencia de mariposa de Nara"] = {
1257889,
},
["Merlot danzante de Ocaso Marchito"] = {
1257888,
},
["Blanco velofulgor de Vehn"] = {
1257893,
},
["Sable del abismo"] = {
1253357,
},
["Dualidad del tormento"] = {
1253358,
},
["Florete radiante"] = {
1253359,
},
["Guardapelo de maná inestable"] = {
1253360,
},
["Asunto sanguino de Quarelestra"] = {
1257891,
},
["Sosteniendo una sapotata"] = {
1253466,
},
["Añadir bandeja de festín de Canción Eterna"] = {
1253494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_LargePlatter02.m2"] = {
1253495,
},
["Añadir bandeja de postres de Canción Eterna"] = {
1253496,
},
["Añadir uvas de Bruma Dorada"] = {
1253498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Meat01.m2"] = {
1253499,
},
["Añadir tarta de bayas suntuosa"] = {
1253500,
},
["[DNT] [AUTOGEN] Collect Elegant Silvermoon Dessert Tray - DO NOT USE - duplicate"] = {
1253501,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Cheese01.m2"] = {
1253502,
},
["Sello bendecido"] = {
1253547,
},
["Raíz del mundo captaluz"] = {
1253549,
},
["Bastón recortado nulificado"] = {
1253550,
1253551,
},
["Añadir estandarte fungárico"] = {
1253684,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Banner02.m2"] = {
1253685,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel_Fel_01.m2"] = {
1253687,
},
["Añadir estante de muro cubierto por un pellejo"] = {
1253706,
},
["Añadir candelabro con colmillos"] = {
1253713,
},
["Añadir aplique con colmillos"] = {
1253714,
},
["Añadir alfombra de pelambre de lobo"] = {
1253715,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table01.m2"] = {
1253716,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01.m2"] = {
1253717,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02.m2"] = {
1253718,
},
["Añadir saco fungárico"] = {
1253719,
},
["Añadir candelabro élfico elegante"] = {
1253720,
},
["Añadir candelabro dorado de Lunargenta"] = {
1253721,
},
["Añadir diván alado sin'dorei"] = {
1253829,
},
["Añadir macetero de madera"] = {
1253894,
},
["Añadir jardinera de madera"] = {
1253895,
},
["Añadir cerca del Punto de la Fundadora"] = {
1253896,
},
["Añadir cerca del Punto de la Fundadora larga"] = {
1253897,
},
["Añadir carretilla del Ventajo"] = {
1253898,
},
["Añadir banco de Forjaz ornamental"] = {
1253922,
},
["Alapétalo brillante"] = {
1253924,
},
["Alapétalo vibrante"] = {
1253927,
},
["Planeaesporas cerúleo"] = {
1253929,
},
["Planeaesporas rubicundo"] = {
1253938,
},
["Añadir barril de Boralus"] = {
1254099,
},
["Añadir estantería de los Sabiomar"] = {
1254100,
},
["Añadir escritorio de madera cubierto"] = {
1254101,
},
["Añadir escritorio de madera recia"] = {
1254102,
},
["Añadir saco abierto de granos de kafa tostados"] = {
1254104,
1262468,
},
["Añadir saco cerrado de granos de kafa tostados"] = {
1254105,
},
["Añadir cafetera expreso de Dalaran"] = {
1254106,
},
["Añadir jarra trol purificada"] = {
1254107,
},
["Añadir matraz de cuerno Amani"] = {
1254108,
},
["Añadir taza de cuerno Amani"] = {
1254109,
},
["Añadir pérgola fúngica"] = {
1254110,
},
["Dentelladitas"] = {
1254162,
},
["Saul el Resbaladizo"] = {
1254201,
},
["Maya Pescadora"] = {
1254207,
},
["Keith Palito de Pescado"] = {
1254208,
},
["Eva Festiva"] = {
1254212,
},
["Bob abrigadito"] = {
1254213,
},
["Cristal de corazón vil inestable"] = {
1254339,
1266821,
},
["Sapotata embrujado"] = {
1254376,
},
["Compañero de celador volantón"] = {
1254381,
},
["Añadir silla tapizada de almirantazgo"] = {
1254602,
},
["Añadir cerca de Boralus"] = {
1254603,
},
["Añadir poste de cerca de Boralus"] = {
1254604,
},
["Añadir cajón de transporte de los Valiente"] = {
1254605,
},
["Añadir mesa de Cascohogar pequeña"] = {
1254606,
},
["Añadir mesa de Cascohogar grande"] = {
1254607,
},
["Añadir candelabro de almirante"] = {
1254608,
},
["Añadir cómoda de Cascohogar"] = {
1254609,
},
["Añadir estantería de casco de proa"] = {
1254610,
},
["Añadir gallinero de Brennadam"] = {
1254611,
},
["Añadir farol de cobre de almirantazgo"] = {
1254612,
},
["Añadir picadora de Brennadam"] = {
1254613,
},
["Añadir bomba de agua de Canto Tormenta"] = {
1254614,
},
["Añadir estufa de Canto Tormenta"] = {
1254615,
},
["Añadir emblema de Tiragarde"] = {
1254616,
},
["Añadir estante de Boralus"] = {
1254617,
},
["Añadir estantes dobles de los Sabiomar"] = {
1254618,
},
["Añadir cama de almirante"] = {
1254619,
},
["Añadir silla de Cascohogar"] = {
1254620,
},
["Añadir candelabro bajo de almirante"] = {
1254621,
},
["Añadir tienda de mercado de Boralus verde"] = {
1254623,
},
["Bendición radiante"] = {
1254624,
},
["Añadir antorcha enmarcada del Punto de la Fundadora"] = {
1254625,
},
["Añadir cerca del Punto de la Fundadora vieja y larga"] = {
1254626,
},
["Añadir cerca del Punto de la Fundadora vieja"] = {
1254627,
},
["Añadir poste de cerca del Punto de la Fundadora"] = {
1254628,
},
["Añadir poste de cerca del Punto de la Fundadora vieja"] = {
1254629,
},
["Añadir rueda hidráulica del Punto de la Fundadora"] = {
1254630,
},
["Añadir cerca del Punto de la Fundadora rota"] = {
1254632,
},
["Añadir cerca del Punto de la Fundadora rota y vieja"] = {
1254633,
},
["Añadir silla acolchada"] = {
1254636,
},
["Encendedor de núcleo solar"] = {
1254638,
1257989,
},
["Añadir cuenco fúngico de jardín exuberante"] = {
1254639,
},
["Prisma de llamarada solar"] = {
1254640,
},
["Glóbulo putrefacto"] = {
1254641,
1257925,
},
["[DNT] Kill Credit - Item Purchased"] = {
1254734,
},
["Fragmento de llave de arca"] = {
1254774,
},
["Oyente de brillo corazón"] = {
1254822,
},
["Añadir pozo de Canto Tormenta de cobre"] = {
1254844,
},
["Añadir arqueta de Tiragarde"] = {
1254846,
},
["Añadir mantón verde de los Valiente"] = {
1254847,
},
["Añadir aplique de los Sabiomar de cobre"] = {
1254848,
},
["Sorpresa de suministros de expedición científica k'areshi"] = {
1254850,
},
["Añadir cortinas de cuero con nudo a la derecha"] = {
1254852,
},
["Establecer mapa de piedra angular: Aguja Brisaveloz"] = {
1254855,
},
["Añadir puerta principal del Punto de la Fundadora"] = {
1254859,
},
["Añadir cuadro \"El alto exarca\""] = {
1254913,
},
["Añadir cuadro \"La forestal del Vacío\""] = {
1254914,
},
["Añadir cuadro \"La Presagista\""] = {
1254915,
},
["Añadir cuadro \"El Redentor\""] = {
1254916,
},
["Prototipo de pantera mecánica Mk. 0"] = {
1255159,
},
["Prototipo de pantera de acero Mk. 0"] = {
1255179,
},
["Añadir cofre de almacenamiento demoníaco"] = {
1255212,
},
["Añadir campana marinera de Boralus"] = {
1255213,
},
["Añadir alfombra enmarcada de Dornogal"] = {
1255214,
},
["Añadir encimera de Piedraluz"] = {
1255215,
},
["Añadir sillón reclinable de los Manantiales del Peñascal"] = {
1255216,
},
["Añadir tina de los Manantiales del Peñascal"] = {
1255217,
},
["Draco abisal de chispa estelar"] = {
1255246,
},
["Establecer mapa de piedra angular: Cavernas de Maisara"] = {
1255252,
},
["Destructor de estirpe vil rencorvil"] = {
1255264,
},
["Esencia vinculada a Aln"] = {
1255277,
},
["Maraña de vides dinámicas"] = {
1255278,
},
["Establecer mapa de piedra angular: Foso de Saron"] = {
1255365,
},
["Establecer mapa de piedra angular: Punto de Nexo: Xenas"] = {
1255396,
},
["Ponche abrutado de sanación de camorrista"] = {
1255411,
},
["Establecer mapa de piedra angular: Bancal del Magister"] = {
1255430,
},
["Murciélago rencorvil de asesino"] = {
1255431,
},
["Tónico de lucha de fuerza de camorrista"] = {
1255432,
},
["Tónico de lucha de agilidad de camorrista"] = {
1255439,
},
["Tónico de lucha de intelecto de camorrista"] = {
1255440,
},
["Añadir antorcha de pie del Punto de la Fundadora"] = {
1255442,
},
["Añadir maceta con franjas del Ventajo"] = {
1255443,
},
["Añadir trono grabado terráneo"] = {
1255445,
},
["Añadir banco del Foldefrey"] = {
1255446,
},
["Añadir estantería de Dornogal"] = {
1255447,
},
["Añadir plataforma de descanso de Villatrueno"] = {
1255448,
},
["Forma de alarrencor de druida vil"] = {
1255451,
},
["Lobohalcón rencorvil"] = {
1255456,
},
["Disco rencorvil de archimago"] = {
1255463,
},
["Compañero de gran maestro rencorvil"] = {
1255467,
},
["Destrero de los altos señores rencorvil"] = {
1255471,
},
["Buscador rencorvil de los sumos sacerdotes"] = {
1255475,
},
["Presagio rencorvil de los Hojas de las Sombras"] = {
1255477,
},
["Tempestad rencorvil de los clarividentes"] = {
1255478,
},
["Corcel nefasto de los Señores abisales rencorvil"] = {
1255480,
},
["Vermis de guerra rencorvil"] = {
1255482,
},
["Añadir farol inclinado"] = {
1255490,
},
["Añadir asiento del Foldefrey"] = {
1255491,
},
["Añadir mesa del Foldefrey"] = {
1255492,
},
["Añadir blandón de Dornogal"] = {
1255493,
},
["Añadir farol colgante de Dornogal"] = {
1255494,
},
["Añadir aplique colgante de Dornogal"] = {
1255495,
},
["Añadir poste de luz de centinela de la Vía del Núcleo"] = {
1255496,
},
["Añadir estante de muro de cadena terránea"] = {
1255714,
},
["Añadir tienda de almacenamiento de la Avanzada del Descenso"] = {
1255715,
},
["Añadir cerca algariana"] = {
1255716,
},
["Añadir poste de cerca algariano"] = {
1255717,
},
["Añadir fuente del Foldefrey"] = {
1255718,
},
["Añadir contenedores de mercado de las Tierras de la Forja"] = {
1255719,
},
["Añadir cajón de almacenamiento terráneo"] = {
1255720,
},
["Añadir cofre de almacenamiento del lagar"] = {
1255721,
},
["Añadir diana de contendiente terráneo"] = {
1255722,
},
["Añadir réplica de cápsula de estasis de máquina del despertar"] = {
1255723,
},
["Añadir barrica grande de Gundargaz"] = {
1255724,
},
["Añadir barril de almacenamiento del lagar"] = {
1255725,
},
["Añadir rosas gilneanas secas"] = {
1255726,
},
["Añadir parra de escalada de Hyjal"] = {
1255727,
1262464,
},
["Añadir pergamino de ritual Zandalari antiguo"] = {
1255728,
1262465,
},
["Añadir fragmento de pilón"] = {
1255729,
1262472,
},
["Añadir lámpara de filigrana lunar inactiva"] = {
1255730,
},
["Añadir ancla ornamental de la casa Valiente"] = {
1255731,
1262476,
},
["Añadir cama con dosel élfica elegante"] = {
1255732,
},
["Añadir cofre élfico con gemas"] = {
1255733,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01_Unlit.m2"] = {
1255734,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02_Unlit.m2"] = {
1255735,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Special_TargetDummy01.m2"] = {
1255736,
},
["Guadaña del Aniquilador rencorvil"] = {
1255777,
},
["Llave de la Arcantina"] = {
1255801,
1258081,
},
["Piedrasol radiante"] = {
1255804,
},
["Hojas corruptas del Rey Caído"] = {
1255831,
},
["Añadir tienda del Relicario"] = {
1255873,
},
["[DNT] [AUTOGEN] Collect Horde Warlord's Throne - DO NOT USE - new asset here"] = {
1255874,
},
["Añadir trono de señor de la guerra de la Horda"] = {
1255876,
},
["Añadir puerta principal de Bel'ameth"] = {
1255877,
},
["Añadir acuario de celebrante lunar"] = {
1255878,
},
["Añadir hoguera hueca de Tirisfal"] = {
1255900,
},
["Añadir vela Fuegoañublo"] = {
1255901,
},
["Añadir réplica de cápsula de taladro de los Yermos Ruinosos"] = {
1255902,
},
["Añadir candelabros de Gundargaz"] = {
1255903,
},
["Añadir cuna de celebrante lunar"] = {
1255904,
},
["Añadir rollo de almohada ancho de celebrante lunar"] = {
1255905,
},
["Añadir rollo de almohada de celebrante lunar"] = {
1255906,
},
["Añadir biombo de celebrante lunar"] = {
1255907,
},
["Guadaña del Aniquilador"] = {
1255968,
1255977,
},
["Añadir espejo ornamental de celebrante lunar"] = {
1255991,
},
["Añadir estuche de celebrante lunar"] = {
1255992,
},
["Añadir bote de bambú de celebrante lunar"] = {
1255993,
},
["Añadir bandeja de té de celebrante lunar"] = {
1255994,
},
["Añadir taza de té de celebrante lunar"] = {
1255995,
},
["Añadir tetera de celebrante lunar"] = {
1255996,
},
["Añadir juego de té de celebrante lunar"] = {
1255997,
},
["Añadir jarrón con rama de arce de celebrante lunar"] = {
1255998,
},
["Falcón Sigilo Máximo 90 con teleobjetivo"] = {
1256057,
1269952,
},
["Indumentaria: Atavío rencorvil de comandante Sargerei"] = {
1256063,
},
["Indumentaria: Atavío vinculado a la Luz de comandante Sargerei"] = {
1256064,
},
["Indumentaria: Atavío infernoforjado de comandante Sargerei"] = {
1256065,
},
["Indumentaria: Atavío marcado por el Vacío de comandante Sargerei"] = {
1256066,
},
["Ilusión: Trizavil"] = {
1256110,
},
["Indumentaria: Municiones de cazador Mareskorn"] = {
1256149,
},
["Indumentaria: Carcajes de Brisaveloz"] = {
1256152,
},
["Arsenal: armas del caballero de forja vil"] = {
1256156,
},
["Indumentaria: Mantos de la Fuente de la Noche"] = {
1256159,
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
["Añadir hacha rudimentaria purificada"] = {
1256290,
},
["Añadir mesa de piedraprofunda venerada"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Pixiu propicio"] = {
1256380,
},
["El huevo eterno"] = {
1256391,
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
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_Pillar.wmo - DO NOT USE - unfinished"] = {
1256411,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L.wmo - DO NOT USE - unfinished"] = {
1256412,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_S.wmo - DO NOT USE - unfinished"] = {
1256414,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L_Arch.wmo - DO NOT USE - unfinished"] = {
1256416,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1256418,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1256420,
},
["Añadir banco cubierto elegante"] = {
1256430,
},
["Añadir banco tallado elegante"] = {
1256432,
},
["Añadir estantería élfica grandiosa"] = {
1256434,
},
["Añadir réplica de la Esperanza del Cielo"] = {
1256436,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Decor_HangingBanner03.m2"] = {
1256438,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 - DUPLICATE do not use"] = {
1256440,
},
["Añadir cortinas de Lunargenta atadas"] = {
1256442,
},
["Añadir fuente de Velorraíz"] = {
1256444,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 - DUPLICATE do not use"] = {
1256447,
},
["Añadir tapa de sarcófago Amani desenterrado"] = {
1256448,
},
["Añadir estante de muro haranir envuelto en cuero"] = {
1256450,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2"] = {
1256452,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2"] = {
1256454,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2"] = {
1256456,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2"] = {
1256459,
},
["Añadir vaina de esporas rutaani"] = {
1256461,
},
["Añadir sarcófago maldito por un ritual"] = {
1256463,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2"] = {
1256465,
},
["Añadir base de sarcófago Amani desenterrado"] = {
1256467,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2"] = {
1256469,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2"] = {
1256471,
},
["Añadir silla acolchada elegante pequeña"] = {
1256473,
},
["Añadir lápida sin'dorei magistral"] = {
1256475,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Añadir piedra de honor sin'dorei"] = {
1256479,
},
["Añadir piedra de honor de diamante"] = {
1256482,
},
["Añadir escritorio élfico elegante"] = {
1256484,
},
["Añadir estantería élfica tallada"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Añadir banco élfico grandioso"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Añadir silla bordada Furiasolar"] = {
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
["Añadir contenedor enraizado"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Añadir letrero de Harandar"] = {
1256502,
},
["Bombona usada de buzo profundo"] = {
1256521,
},
["Shadowlands Timewalking Marker"] = {
1256534,
},
["Añadir cofre thalassiano"] = {
1256587,
},
["Añadir pipa de agua de Astalor"] = {
1256588,
},
["Añadir botella de exposición de vino tinto Quel'Lithien 590"] = {
1256589,
},
["Añadir dispositivo de dictado de la Academia Thalassiana"] = {
1256590,
},
["Añadir expositor de vino sin'dorei"] = {
1256591,
},
["Añadir ropero de Villadorada"] = {
1256595,
},
["Añadir tienda abierta de Iskaara"] = {
1256596,
},
["Añadir yunque de herrero de Iskaara"] = {
1256597,
},
["Añadir olla de Iskaara"] = {
1256598,
},
["Añadir lámpara de peces colgante de Iskaara"] = {
1256599,
},
["Añadir farol colgante de Iskaara"] = {
1256600,
},
["Añadir farol de pie de Iskaara"] = {
1256601,
},
["Añadir quemador de incienso para meditar colmillarr"] = {
1256602,
},
["Añadir cesta para cangrejos colmillarr"] = {
1256603,
},
["Añadir mesa de trabajo de Iskaara adornada con pieles"] = {
1256604,
},
["Añadir buzón en bolsa colmillarr"] = {
1256605,
},
["Añadir tetera de Iskaara con aletas"] = {
1256606,
},
["Añadir tabla de embutidos de Iskaara"] = {
1256607,
},
["Añadir olla de sopa legendaria del Gran Kinook"] = {
1256608,
},
["Añadir arco de Iskaara"] = {
1256609,
},
["Añadir lanza orca cicatrícea"] = {
1256610,
},
["Añadir alfombra de pellejo de uñagrieta"] = {
1256611,
},
["Añadir Historia de los jefes de guerra viejo"] = {
1256612,
},
["Añadir tapiz vulpera arenoso"] = {
1256613,
},
["Añadir aplique de mariposas de jardín exuberante"] = {
1256614,
},
["Añadir guirnalda de flor primaveral"] = {
1256615,
},
["Arsenal: espadas Mo'arg"] = {
1256620,
},
["Arsenal: guadañas de hueso"] = {
1256623,
},
["Arsenal: mazas de inmortal"] = {
1256624,
},
["Arsenal: mazas de cuerno Mo'arg"] = {
1256625,
},
["Arsenal: gemas de los draenei forjados por la Luz"] = {
1256626,
},
["Cazador de fase cobalto"] = {
1256677,
},
["Roca imperecedera"] = {
1256686,
},
["Vestigio rezumante del Dios Inconcebible"] = {
1256790,
},
["Indumentaria: Armadura de batalla del Corruptor de Mundos"] = {
1256805,
},
["Añadir armario de madera corto"] = {
1256806,
},
["Añadir estufa de carbón"] = {
1256807,
},
["Añadir palangana de madera recia"] = {
1256808,
},
["Añadir bañera de madera recia"] = {
1256809,
},
["Indumentaria: Armadura de batalla de lanzador vil ferviente"] = {
1256810,
},
["Añadir tienda de exposición artesanal"] = {
1256818,
},
["Añadir vaso de cristal de Canción Eterna"] = {
1256819,
},
["Añadir vino tinto Quel'Lithien 590"] = {
1256820,
},
["Añadir cuadro \"Lunargenta en verano\""] = {
1256821,
},
["Añadir cuadro \"El último día del semestre\""] = {
1256822,
},
["Añadir cuadro \"Un puente sobre aguas tranquilas\""] = {
1256823,
},
["Añadir cuadro \"Retrato familiar\""] = {
1256824,
},
["Añadir cuadro sin marco \"Almuerzo y libro\""] = {
1256825,
},
["Añadir cuadro \"Canción Eterna en flor\""] = {
1256826,
},
["Añadir cuadro \"La fuerza de la naturaleza\""] = {
1256827,
},
["Añadir cuadro sin marco \"Protectores del río\""] = {
1256828,
},
["Añadir cuadro sin marco \"Aislamiento\""] = {
1256829,
},
["Añadir cuadro sin marco \"Los protectores caídos\""] = {
1256830,
},
["Añadir cuadro sin marco \"Canción Eterna otoñal\""] = {
1256831,
},
["Añadir cuadro sin marco \"Reclamación\""] = {
1256832,
},
["Añadir cuadro \"Almuerzo y libro\""] = {
1256833,
},
["Añadir cuadro \"Canción Eterna otoñal\""] = {
1256834,
},
["Añadir cuadro \"Aislamiento\""] = {
1256835,
},
["Añadir cuadro \"Reclamación\""] = {
1256836,
},
["Añadir cuadro \"La Luz florece\""] = {
1256837,
},
["Añadir cuadro \"Los protectores caídos\""] = {
1256838,
},
["Añadir cuadro \"Protectores del río\""] = {
1256839,
},
["Bombona probada en lo profundo"] = {
1256868,
},
["Bombona de respiración de Nalorakk"] = {
1256869,
},
["Juntas reforzadas"] = {
1256871,
},
["Grasa de lo profundo"] = {
1256872,
},
["Aletas de zanja de Pahk"] = {
1256873,
},
["Mirada del Alnvidente"] = {
1256896,
},
["Carroña calamitosa"] = {
1257058,
},
["Vástago de fragmento estelar"] = {
1257069,
},
["Añadir estandarte vulpera arenoso"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Añadir martillo rudimentario purificado"] = {
1257073,
},
["Añadir lienzo en blanco"] = {
1257074,
},
["Añadir cuadro sin marco \"La Luz florece\""] = {
1257075,
},
["Añadir cajón de madera recia abierto"] = {
1257077,
},
["Carroña convaleciente"] = {
1257081,
},
["Insignia de las Islas Abruptas"] = {
1257179,
},
["Canvas Vendor Unlock [DNT]"] = {
1257276,
},
["Añadir caballete de artesano sin'dorei"] = {
1257513,
},
["Recuerdo de los desafíos de época"] = {
1257555,
1282312,
},
["Barniz astral de conquistador"] = {
1257668,
},
["Laca astral de conquistador"] = {
1257669,
},
["Añadir cama con colmillos de Orgrimmar pequeña"] = {
1257688,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Añadir puerta entramada con raíces"] = {
1257691,
},
["KC: Eagle Feather Collected (DNT)"] = {
1257719,
},
["Réplica del Exodar"] = {
1257742,
},
["Desfile de Lunargenta"] = {
1259659,
},
["Añadir martillo de herrero del Ventajo"] = {
1257929,
},
["Añadir piqueta de minero del Ventajo"] = {
1257930,
},
["Añadir sierra de mano de ebanista del Ventajo"] = {
1257931,
},
["Añadir cincel de artesano del Ventajo"] = {
1257932,
},
["Añadir pala de peón del Ventajo"] = {
1257933,
},
["Añadir válvula de vapor de prueba triple"] = {
1257951,
},
["Añadir planos de científico loco"] = {
1257952,
},
["Añadir cableado eléctrico de seguridad"] = {
1257953,
},
["Añadir consola de control de Mecandria"] = {
1257954,
},
["Añadir palanca pegajosa"] = {
1257955,
},
["Añadir palanca turbo pro de doble acción"] = {
1257956,
},
["Añadir medidor mecánico"] = {
1257957,
},
["Añadir medidor mecánico dual"] = {
1257958,
},
["Añadir pistones vivaces"] = {
1257959,
},
["Añadir correa de transmisión recia"] = {
1257960,
},
["Añadir farol brillazul"] = {
1257961,
},
["Añadir dispositivo mecánico Z-205"] = {
1257962,
},
["Añadir piñón de máquina bien engrasado"] = {
1257963,
},
["Añadir acople eléctrico improvisado"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Añadir estación de carga en miniatura"] = {
1257966,
},
["Añadir dispositivo de almacenamiento y mantenimiento galvánico"] = {
1257967,
},
["Añadir silla colgante de flor primaveral"] = {
1257968,
},
["[DNT] [AUTOGEN] Collect Sandy Vulpera Banner - do not use - duplicate"] = {
1258211,
},
["Añadir mesa cuadrada del Ventajo pequeña"] = {
1258212,
},
["Añadir calavera codiciada de campeón ogro"] = {
1258213,
},
["[DNT] Count Loot"] = {
1258271,
},
["Letanía de cólera ciega a la Luz"] = {
1258275,
},
["Baliza de cólera ciega a la Luz"] = {
1258283,
},
["Añadir hacha de maderero del Ventajo"] = {
1258421,
},
["Impregnador de Vacío volátil"] = {
1258535,
},
["Celestial Pezuña Trueno"] = {
1258573,
},
["Celestial dorado por la tormenta"] = {
1258574,
},
["Indumentaria: Equipo de batalla de guardia superior del Triunvirato"] = {
1258612,
},
["Indumentaria: Ropas del conservatorio olvidado"] = {
1258614,
},
["Indumentaria: Atavío de buscador de la Luz de Eredath"] = {
1258617,
},
["Mención de la Corte de los Cosechadores"] = {
1258627,
},
["Mención de la Cacería Salvaje"] = {
1258629,
},
["Mención del Ejército Inmortal"] = {
1258631,
},
["Mención de los Ascendidos"] = {
1258633,
},
["Mención de Ve'nari"] = {
1258634,
},
["Mención de los Declarados"] = {
1258635,
},
["Mención de la Corte de la Noche"] = {
1258636,
},
["Mención de la Corte de Ascuas"] = {
1258637,
},
["Mención de los Maestros de costura"] = {
1258642,
},
["Añadir biombo mecánico ineficaz"] = {
1258643,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging02_NonAnimated.m2"] = {
1258644,
1262492,
},
["Mención de Marasmius"] = {
1258645,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_BBQRoaster01.m2"] = {
1258646,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Plate01.m2"] = {
1258647,
},
["Mención del Avance de la Muerte"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Añadir cuadro \"Farol de Canción Eterna"] = {
1258651,
},
["Mención del Códice de los Archivistas"] = {
1258652,
},
["Mención de los Iluminados"] = {
1258653,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01_Void.m2"] = {
1258654,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04_Void.m2"] = {
1258655,
},
["Luz del crescendo cósmico"] = {
1258672,
},
["Té de flor fantasma con fruta solar"] = {
1258850,
},
["Asistente de correos"] = {
1258852,
},
["Añadir ventana entramada con raíces"] = {
1258864,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas01.m2"] = {
1258871,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas04.m2"] = {
1258875,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_EnergyFocus01.m2"] = {
1258896,
},
["Añadir glorieta del Ventajo grande"] = {
1258902,
},
["Taeshalach"] = {
1258970,
},
["Picoastroso"] = {
1258975,
},
["Arsenal: lanzas de Odyn"] = {
1258983,
},
["Envolturas de locura cósmica"] = {
1259103,
1259153,
},
["Añadir lámpara colgante de mecánico de Minahonda"] = {
1259136,
},
["Añadir aplique de callejón de Minahonda"] = {
1259137,
},
["Añadir barril de Lunargenta"] = {
1259138,
},
["Añadir manzano de Elwynn"] = {
1259139,
},
["Añadir manzano del Punto de la Fundadora"] = {
1259161,
},
["Añadir señal con resorte"] = {
1259162,
},
["Añadir fuente ancestral de Zul'Aman"] = {
1259163,
},
["Añadir pozo de agua Amani"] = {
1259164,
},
["Añadir lámpara de mesa elegante"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Añadir aro trol purificado"] = {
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
["Añadir torre Tesla gnómica"] = {
1259251,
},
["Añadir bolsa con broche lunar"] = {
1259252,
},
["Añadir lámpara de mesa del Incontinental"] = {
1259253,
},
["Mirada final de Vaelgor"] = {
1259293,
},
["Añadir candelabro de hierro del Ventajo"] = {
1259312,
},
["Cinta del Peregrino"] = {
1259314,
},
["Añadir candelabro de hierro bajo del Ventajo"] = {
1259315,
},
["Añadir pérgola de Orgrimmar dentada pequeña"] = {
1259316,
},
["Añadir canoa de las Costas del Ventajo"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Añadir urna antigua purificada"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Indumentaria: Atavío de pluma de fuego"] = {
1259428,
},
["Indumentaria: Alas de duende dardo"] = {
1259430,
},
["Indumentaria: Observador celestial"] = {
1259468,
},
["Trampa rearmada"] = {
1259472,
1259706,
},
["Colección: alas del despertar"] = {
1259474,
},
["Colección: cascarabolsas de bebé múrloc"] = {
1259484,
},
["Sombra del réquiem empíreo"] = {
1259518,
},
["Añadir guantes de camorrista de campeón"] = {
1259617,
},
["Frenesí de flora"] = {
1259660,
},
["Caballo de arenero"] = {
1259687,
},
["Añadir silla con gemas de Lunargenta"] = {
1259841,
},
["Añadir banco de Lunargenta"] = {
1259843,
},
["Añadir poste de cerca de Lunargenta"] = {
1259844,
},
["Añadir catre sin'dorei"] = {
1259847,
},
["Añadir puerta principal de las Costas del Ventajo"] = {
1259849,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["Gato saludador de la fortuna"] = {
1259999,
},
["Poliedro pentáureo del profesor"] = {
1260050,
},
["Añadir aplique dracónico"] = {
1260067,
},
["Añadir horno de Valdrakken"] = {
1260068,
},
["Añadir cuenco de escriba dracónico"] = {
1260069,
},
["Añadir grimorio de los cinco Vuelos"] = {
1260070,
},
["Añadir cerca de Lunargenta"] = {
1260071,
},
["Añadir puerta principal de Lunargenta"] = {
1260072,
},
["Añadir cajón de almacenamiento con placas oxidadas abierto"] = {
1260218,
},
["Añadir restos de comida a domicilio de Minahonda"] = {
1260219,
},
["Añadir colmillo de pie del Ventajo"] = {
1260220,
},
["Añadir cama de piedra de Kharanos"] = {
1260221,
},
["Añadir poste de luz Forjatiniebla"] = {
1260222,
},
["Añadir ropero enano ornamental"] = {
1260241,
},
["Ídolo de dardorrana fétida"] = {
1260244,
},
["Polvo embellecedor para tontos de Griftah"] = {
1260254,
},
["Insignia iridiscente de capitán forestal"] = {
1260265,
},
["Disparo trucado golpeplata"] = {
1260266,
},
["Añadir estofado qalashi"] = {
1260274,
},
["Añadir incensario de humo solar"] = {
1260275,
},
["Añadir silla de rellano del Ventajo"] = {
1260276,
},
["Añadir colgante trol purificado"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Reptador de arboleda incólume"] = {
1260354,
},
["Eco de Aln'sharan"] = {
1260356,
},
["Añadir silla de piedra Forjatiniebla"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Añadir blandón de señales de Reposo Alado"] = {
1260363,
},
["Añadir lámpara colgante de Valdrakken"] = {
1260364,
},
["Añadir poste de luz de Valdrakken"] = {
1260365,
},
["Añadir caldera colgante de Valdrakken"] = {
1260366,
},
["Visión de la nada"] = {
1260459,
},
["Semilla rutaani verdeante"] = {
1260483,
},
["Pluma radiante"] = {
1260592,
1265806,
},
["Aterraescama salpicada de penumbra"] = {
1260627,
1260633,
},
["Añadir forja de Ventormenta"] = {
1260651,
},
["Añadir archivo conjurado de la Guardia de Tirisfal"] = {
1260652,
},
["Añadir tienda Illidari"] = {
1260653,
},
["Añadir réplica del martillo de Khaz'goroth"] = {
1260654,
},
["Añadir vela grande de la Legión"] = {
1260655,
},
["Añadir vela pequeña de la Legión"] = {
1260656,
},
["Añadir réplica de La Crónica de los Tiempos"] = {
1260657,
},
["Añadir fuente cortante del Arcan'dor"] = {
1260659,
},
["Añadir fuente de la Aguja de la Noche"] = {
1260660,
},
["Añadir fuente de jardín de magistrix"] = {
1260661,
},
["Añadir muñeco de entrenamiento de Lunargenta"] = {
1260663,
},
["Añadir amuleto trol purificado"] = {
1260664,
},
["Añadir cubo horádrico de Santuario"] = {
1260747,
},
["Arco de competidor thalassiano"] = {
1260760,
},
["Adorno de administrador"] = {
1260784,
},
["Marca de dragador miserable"] = {
1260864,
},
["Añadir poste de luz de humo"] = {
1260891,
},
["Añadir cajón con franjas gilneano"] = {
1260897,
},
["Añadir mesa gilneana pequeña"] = {
1260901,
},
["Añadir réplica del Escrito sobre artilugios malditos"] = {
1260903,
},
["Añadir laminador de joyero tauren"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Añadir candelabro de guerra Zandalari"] = {
1260915,
},
["Añadir tapiz pentagonal de Valdrakken"] = {
1260926,
},
["Añadir expositor de herramientas de artesano Amani"] = {
1260927,
},
["Añadir caldera de caldo de corazón hash'ey"] = {
1260928,
},
["Añadir espetón de lancero Amani"] = {
1260929,
},
["Añadir caldera Amani vacía"] = {
1260930,
},
["Añadir ídolo tallado de Nalorakk, loa de la guerra"] = {
1260931,
},
["Añadir estandarte de la Tribu Amani"] = {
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
["Añadir ídolo tallado de Jan'alai, loa del fuego"] = {
1260978,
},
["Añadir caldera hirviente Amani"] = {
1260979,
},
["Barril de vino"] = {
1260985,
},
["Forja de Muro de Hielo"] = {
1260987,
},
["Expositor de armas Roca Negra"] = {
1260988,
},
["Blandón de señales ancestral"] = {
1260990,
},
["Fila de luces de draenetista"] = {
1261008,
},
["Telescopio de ojoestelar draenei"] = {
1261025,
},
["Mesa de arquitecto de Muro de Hielo"] = {
1261027,
},
["Blandón elevado de Muro de Hielo"] = {
1261032,
},
["Cajón de transporte de madera"] = {
1261045,
},
["Barril con franjas orco"] = {
1261066,
},
["Cuenco draénico"] = {
1261071,
},
["Aplique de draenetista"] = {
1261075,
},
["Litera Roca Negra"] = {
1261081,
},
["Añadir estandarte de los exiliados bronce"] = {
1261084,
},
["Añadir yunque de herrero draenei"] = {
1261085,
},
["Añadir holoestrado draenei"] = {
1261086,
},
["Añadir holosenda draenei"] = {
1261087,
},
["Añadir forja de cristal draenei"] = {
1261088,
},
["Añadir yunque rúnico de Dalaran"] = {
1261089,
},
["Añadir poción negra tapada"] = {
1261090,
},
["Añadir horqueta gilneana"] = {
1261091,
},
["Añadir matraz de alquimista pandaren"] = {
1261092,
},
["Añadir caldera sangrevil orca"] = {
1261093,
},
["Añadir poza de visión estrellada"] = {
1261094,
},
["Añadir lámpara embotellada de Boralus"] = {
1261096,
},
["Añadir envío de botellas Zandalari"] = {
1261097,
},
["Añadir poza de meditación de aspirante"] = {
1261098,
},
["Añadir cáliz con joyas venthyr"] = {
1261099,
},
["Añadir bellota de ánima protegida por un velo"] = {
1261100,
},
["Añadir velas de pecamigrasa"] = {
1261101,
},
["Añadir botella con elixir de dragón"] = {
1261102,
},
["Añadir tapiz de los cinco Vuelos"] = {
1261103,
},
["Catre de descanso orco"] = {
1261122,
},
["Rayatormenta aumentada"] = {
1261155,
},
["Añadir consola estelar de los Aldor"] = {
1261194,
},
["Añadir marca del ojo de los magos"] = {
1261195,
},
["Añadir bote de fuego crepuscular"] = {
1261196,
},
["Añadir lámpara de mesa pandaren"] = {
1261197,
},
["Añadir blandón mogu intenso"] = {
1261198,
},
["Añadir botella de ánimas venthyr"] = {
1261199,
},
["Añadir pozo cubierto del Ventajo"] = {
1261200,
},
["Añadir mesa de trabajo de boticario"] = {
1261201,
},
["Añadir portal de correos de Estampilla"] = {
1261204,
},
["Añadir matraz de alquimista nerubiano"] = {
1261205,
},
["Alfombra circular de Argus"] = {
1261231,
},
["Cama de Karabor"] = {
1261232,
},
["Dracohalcón ígneo"] = {
1261291,
},
["Dracohalcón peridoto"] = {
1261293,
},
["Dracohalcón umbrío"] = {
1261296,
},
["Dracohalcón carmesí"] = {
1261298,
},
["Dracohalcón cobalto"] = {
1261302,
},
["Garfafilada Amani"] = {
1261316,
},
["Halcón zancudo de Lunargenta carmesí"] = {
1261322,
},
["Halcón zancudo cerúleo"] = {
1261323,
},
["Lacerante brutocaso"] = {
1261332,
},
["Defensor de Tormentarion contenido"] = {
1261334,
},
["Soberbia del buscapresas"] = {
1261336,
},
["Ira del buscapresas"] = {
1261337,
},
["Pesadilla de buscapresas"] = {
1261338,
},
["Excavador Amani bendito"] = {
1261348,
},
["Giganto Manis"] = {
1261349,
},
["Pango Secacorteza"] = {
1261351,
},
["Oso Amani bendito"] = {
1261357,
},
["Oso de guerra ancestral"] = {
1261360,
},
["Madre osa de guerra Secacorteza"] = {
1261362,
},
["Oso de maleficios Amani"] = {
1261369,
},
["Destrero escarlata abandonado"] = {
1261391,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Añadir icono de cristal naaru"] = {
1261465,
},
["Añadir Historia del penúltimo Rey Exánime"] = {
1261467,
},
["Añadir blandón de Elune grande"] = {
1261468,
},
["Añadir corazón oscuro drenado de Galakrond"] = {
1261469,
},
["Añadir pergamino sobre la caída de K'aresh"] = {
1261470,
},
["Añadir escrito del superviviente"] = {
1261473,
},
["Añadir pareja de adoquines de pizarra"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Añadir foco de energía de Lunargenta"] = {
1261488,
},
["Puntillas de tela de competidor thalassiano"] = {
1261490,
},
["Sandalias de cuero de competidor thalassiano"] = {
1261491,
},
["Calzado de malla de competidor thalassiano"] = {
1261492,
},
["Machacadoras de placas de competidor thalassiano"] = {
1261493,
},
["Añadir adoquín de pizarra"] = {
1261506,
},
["Añadir ventana de madera con refuerzos de hierro"] = {
1261507,
},
["Añadir camino de adoquines de pizarra"] = {
1261508,
},
["Añadir trío de adoquines de pizarra"] = {
1261510,
},
["Añadir peldaño de Suramar"] = {
1261511,
},
["Añadir antorcha de guerra Zandalari"] = {
1261513,
},
["Añadir escondrijo de comida del Refugio Alblanco"] = {
1261514,
},
["Añadir réplica de la Saga de los Valarjar"] = {
1261515,
},
["Añadir marco de narrador tauren"] = {
1261516,
},
["Añadir cuadro \"Retrato de artista como joven goblin\""] = {
1261517,
},
["Añadir blandón de guerra Zandalari"] = {
1261518,
},
["Añadir marco de peletero de Monte Alto"] = {
1261523,
},
["Añadir estandarte Cuerno del Cielo"] = {
1261524,
},
["Añadir tapiz \"Unidad de espinas\""] = {
1261527,
},
["Añadir lámpara de lava de la Vorágine"] = {
1261528,
},
["Añadir botella de cristal de Piroleña"] = {
1261529,
},
["Añadir expositor de pesca de la Bahía de Baradin"] = {
1261533,
},
["Añadir lámpara de humo"] = {
1261537,
},
["Añadir lámpara de humo de pie"] = {
1261538,
},
["Añadir barril gilneano tapado"] = {
1261539,
},
["Añadir aplique ornamental sin'dorei"] = {
1261542,
},
["Añadir forja de artesano sin'dorei"] = {
1261544,
},
["Añadir fuente de la Aguja de Lunargenta"] = {
1261545,
},
["Añadir candelabro con joyas de Lunargenta"] = {
1261547,
},
["Añadir silla dorada Furiasolar"] = {
1261548,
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
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas03.m2"] = {
1261557,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas02.m2"] = {
1261561,
},
["Águila plumavil embrujada"] = {
1261576,
},
["Triturazarpa voraz"] = {
1261579,
},
["Triturazarpa insaciable"] = {
1261583,
},
["Triturazarpa merodeador"] = {
1261584,
},
["Triturazarpa frenético"] = {
1261585,
},
["Chasquelagarto sañoso"] = {
1261629,
1261648,
},
["Salvajizo de bronce"] = {
1261668,
},
["Aquilon de bronce"] = {
1261671,
},
["Carboncito"] = {
1261676,
},
["Moscadáver de bronce"] = {
1261677,
},
["Alatumba de bronce"] = {
1261681,
},
["[DNT] Infinite Knowledge"] = {
1270148,
},
["Cenicita"] = {
1261687,
},
["Indumentaria: Conquistador agostador"] = {
1261729,
},
["Añadir anuncio \"Lo que siempre has necesitado\""] = {
1261767,
},
["Añadir conjunto de peldaños de Suramar"] = {
1261768,
},
["Núcleo de la nada desentrañado"] = {
1261831,
},
["Núcleo de la nada corrupto"] = {
1261832,
},
["Núcleo de la nada fanático"] = {
1261837,
},
["Núcleo de la nada hambriento"] = {
1261838,
},
["Flor de falla"] = {
1261839,
},
["Añadir molino de viento gilneano pequeño"] = {
1261850,
},
["Añadir diván acolchado elegante"] = {
1261851,
},
["Añadir barril élfico elegante abierto"] = {
1261852,
},
["Añadir mesa curva elegante"] = {
1261853,
},
["Añadir tótem aterrador de la tribu Avalancha"] = {
1261857,
},
["Añadir poción verde gilneana"] = {
1261858,
},
["Añadir buzón gilneano"] = {
1261859,
},
["Añadir mapa gilneano"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Ojohalcón de errante"] = {
1262341,
1262344,
},
["Ojolince de contrabandista"] = {
1262297,
1262300,
},
["Balarrápidas envenenadas"] = {
1262057,
1262110,
},
["Balaexplosivas equilibradas"] = {
1262121,
1262123,
},
["B0P, conservador de bums"] = {
1261968,
},
["Añadir cometa de flecha Cuerno del Cielo"] = {
1261949,
},
["Añadir cometa de flecha colgante"] = {
1261950,
},
["Añadir cometa de águila Cuerno del Cielo"] = {
1261951,
},
["Añadir estandarte Tótem Sangriento"] = {
1261952,
},
["Añadir alfombrilla del Campamento Narache"] = {
1261953,
},
["M0LL1, anomalía atómica"] = {
1261971,
},
["Piedra de hogar de la Luz"] = {
1261979,
},
["Caldera sangrevil orca"] = {
1262011,
},
["Llenar faltriquera de arena"] = {
1262119,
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
["Añadir mosaico crepuscular de escamas"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Chispa de radiancia"] = {
1270579,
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
["Añadir horno de reciclaje de Gnomeregan"] = {
1262482,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ChargingStation02.m2"] = {
1262483,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_JunkyardDoor01.m2"] = {
1262484,
},
["Añadir carro de artesano dracónico"] = {
1262490,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_Off.m2"] = {
1262495,
},
["Indumentaria: Atuendo de medianoche de hechicero"] = {
1262572,
},
["Indumentaria: Atuendo azur de hechicero"] = {
1262576,
},
["Indumentaria: Atuendo sepia de hechicero"] = {
1262584,
},
["Indumentaria: Atuendo verdeante de hechicero"] = {
1262585,
},
["Indumentaria: Atuendo nebuloso de hechicero"] = {
1262591,
},
["Indumentaria: Atuendo profundo de hechicero"] = {
1262592,
},
["Indumentaria: Atuendo de camuflaje de hechicero"] = {
1262613,
},
["Indumentaria: Atuendo ladrillo de hechicero"] = {
1262615,
},
["Indumentaria: Atuendo vivaz de hechicero"] = {
1262639,
},
["Indumentaria: Atuendo descolorido de hechicero"] = {
1262640,
},
["Indumentaria: Atuendo zanahoria de hechicero"] = {
1262641,
},
["Indumentaria: Atuendo rosado de hechicero"] = {
1262642,
},
["Indumentaria: Vestiduras ciruela de hechicero"] = {
1262644,
},
["Indumentaria: Atuendo de danzarraíces hara'ti"] = {
1262677,
},
["Indumentaria: Vestimenta de celador de raíces hara'ti"] = {
1262685,
},
["Indumentaria: Indumentaria de explorador hara'ti"] = {
1262689,
},
["Indumentaria: Armadura de guardián hara'ti"] = {
1262693,
},
["Indumentaria: Vestiduras carmesíes de hechicero"] = {
1262725,
},
["Indumentaria: Vestiduras violetas de hechicero"] = {
1262728,
},
["Indumentaria: Vestiduras acuáticas de hechicero"] = {
1262729,
},
["Indumentaria: Vestiduras nevadas de hechicero"] = {
1262730,
},
["Indumentaria: Vestiduras soleadas de hechicero"] = {
1262732,
},
["Prole esmeralda"] = {
1262832,
},
["Aguja de espiral dorada"] = {
1262837,
},
["Draco sangriento de Gladiador galáctico"] = {
1262840,
},
["Pilar de espiral de trueno azur"] = {
1262850,
},
["Poción de sanación potente"] = {
1262857,
},
["Añadir poste de encuadre de Nazjatar"] = {
1262867,
},
["Añadir anémonas espirituales"] = {
1262868,
},
["Añadir bandeja para postres elegante de Lunargenta"] = {
1262869,
},
["Añadir bandeja para fiestas de Canción Eterna"] = {
1262870,
},
["Añadir estantería de eremita vacía"] = {
1262871,
},
["Añadir bañera de Orgrimmar"] = {
1262872,
},
["Esencia de carroña"] = {
1262873,
},
["Cadenas Mk. 11"] = {
1262886,
},
["Cuchillo de peletería forjado por el sol"] = {
1262899,
},
["Cuchillo de desuello forjado por el sol"] = {
1262905,
},
["Indumentaria: Atavío corrupto del cruzado"] = {
1262915,
},
["Piqueta forjada por el sol"] = {
1262919,
},
["Do, hijo de Fi'lo"] = {
1262925,
},
["Añadir estandarte de los Mag'har de Terrallende"] = {
1262944,
},
["Añadir espantapájaros arakkoa de señuelo"] = {
1262945,
},
["Añadir tótem del Rey Garra"] = {
1262946,
},
["Añadir pedestal con holoproyector draenei"] = {
1262947,
},
["Añadir cápsula criogénica del Castillo de la Tempestad"] = {
1262948,
},
["Añadir telar de tejedor draenei"] = {
1262949,
},
["Añadir transmisor draenei"] = {
1262950,
},
["Añadir letrero de cristal"] = {
1262951,
},
["Añadir mesa redonda draenei dorada"] = {
1262952,
},
["Añadir estantería de los Aldor"] = {
1262953,
},
["Añadir aplique de Shattrath"] = {
1262954,
},
["Añadir poste de luz de Shattrath"] = {
1262955,
},
["Añadir gran mantón de los exiliados"] = {
1262956,
},
["Añadir banco de Dalaran plateado"] = {
1262957,
},
["Añadir poste de Dalaran"] = {
1262958,
},
["Añadir buzón en bolsa wolvar"] = {
1262960,
},
["Añadir estandarte de Dalaran dorado"] = {
1262963,
},
["Añadir estantería de erudito de Dalaran"] = {
1262964,
},
["Añadir candelabro solar del Kirin Tor"] = {
1262965,
},
["Añadir cajón del Kirin Tor"] = {
1262966,
},
["Añadir cartel callejero de Dalaran"] = {
1262968,
},
["Añadir mesa de cristal del Kirin Tor"] = {
1262969,
},
["Añadir orbe de sangre San'layn"] = {
1262970,
},
["Añadir bote de Peste de Corona de Hielo"] = {
1262971,
},
["Añadir equipo de alquimista pandaren"] = {
1262976,
},
["Añadir banco de Halaa"] = {
1262977,
},
["Añadir taladro de relámpagos mogu reconstruido"] = {
1262979,
},
["Añadir barril de madera a la deriva"] = {
1262991,
},
["Añadir cabaña de madera a la deriva múrloc"] = {
1262992,
},
["Añadir montón de madera a la deriva"] = {
1262993,
},
["Añadir confalón Conchascama"] = {
1262994,
},
["Añadir campanillas de viento de múrloc"] = {
1262995,
},
["Añadir estantes expositores de Dalaran"] = {
1263006,
},
["Añadir pilón detector de errores fallido"] = {
1263007,
},
["Añadir martillo automático de Dalaran"] = {
1263008,
},
["Añadir surtido de joyero de Suramar"] = {
1263009,
},
["Añadir bolsa de escamas de los nagas"] = {
1263010,
},
["Añadir premio eterno de Azshara"] = {
1263011,
},
["Añadir blandón de Azshara"] = {
1263012,
},
["Añadir silla de alma aspirante"] = {
1263013,
},
["Añadir poste de luz de Ardenweald"] = {
1263014,
},
["Añadir cajón maldraxxi"] = {
1263015,
},
["Añadir escrito sobre rituales maldraxxi"] = {
1263016,
},
["Añadir barril de ánima kyriano"] = {
1263017,
},
["Añadir santuario de la hoya de las sílfides nocturnas"] = {
1263018,
},
["Añadir mesa de maleficios de los Especuladores"] = {
1263019,
},
["Añadir cestas colgantes de Ardenweald"] = {
1263020,
},
["Añadir cajón de almacenamiento de Revendreth grande"] = {
1263021,
},
["Añadir alfombra de cuero cosido de margrave"] = {
1263022,
},
["Añadir estantería del Cártel Ta"] = {
1263025,
},
["Añadir cajón de captura del Cártel Xy"] = {
1263029,
},
["Indumentaria: Atavío crepuscular del cruzado"] = {
1263030,
},
["Añadir fuente titánica de Tyrhold"] = {
1263035,
},
["Añadir silla de cavador kóbold"] = {
1263037,
},
["Añadir trío de velas de kóbold"] = {
1263038,
},
["Añadir carro kóbold"] = {
1263039,
},
["Añadir toldo de madera adornado con velas"] = {
1263040,
},
["Añadir expositor de velas de maestro de la cera"] = {
1263042,
},
["Indumentaria: Atavío vengativo del cruzado"] = {
1263043,
},
["Añadir tótem de Cima del Trueno"] = {
1263085,
},
["Añadir ídolo tallado de Halazzi, loa de la caza"] = {
1263088,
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
["Añadir estatua gnomesca de jardín exuberante"] = {
1263112,
},
["Añadir estandarte de horizonte del Kirin Tor"] = {
1263122,
},
["Añadir jaula colgante de acero vil"] = {
1263123,
},
["Añadir expositor de pescador del Ventajo escaso"] = {
1263124,
},
["Añadir tendedero gilneano"] = {
1263125,
},
["Añadir red de pesca de pandaren"] = {
1263126,
},
["Añadir elekk de peluche muy querido"] = {
1263127,
},
["Añadir cometa de águila Cuerno del Cielo voladora"] = {
1263128,
},
["Añadir plataforma de teletransporte k'areshi"] = {
1263132,
},
["Añadir expositor de pescador del Ventajo"] = {
1263133,
},
["Indumentaria: Atavío piadoso del cruzado"] = {
1263140,
},
["Añadir blandón naakroano"] = {
1263150,
},
["Añadir pilón de recolección de la Guardia de las Sombras"] = {
1263151,
},
["Añadir portal del Protectorado K'areshi"] = {
1263152,
},
["Añadir sifón de energía de la Guardia de las Sombras"] = {
1263153,
},
["Indumentaria: Lana de wendigo"] = {
1263286,
},
["Elekk de peluche muy querido"] = {
1263360,
},
["Merodeador pieltitilo cielozarpa"] = {
1263369,
},
["Alacortada engendro oscuro"] = {
1263384,
},
["Lupino carmesí"] = {
1263387,
},
["Añadir dije sencillo de hueso atado"] = {
1263452,
},
["Añadir dije tribal de marca de viento"] = {
1263453,
},
["Añadir dije de soñador Amani"] = {
1263454,
},
["Añadir dije de cuerda con huesos"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Añadir anillo trol purificado"] = {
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
["Añadir piña Amani ardiente"] = {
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
["Añadir raptor de peluche muy querido"] = {
1263485,
},
["Añadir estandarte de diplomático Furiarena"] = {
1263486,
},
["Añadir tótem de los Sabiomar"] = {
1263487,
},
["Añadir vara de encantador Drust"] = {
1263488,
},
["Añadir cojín enrollado de aspirante kyriano"] = {
1263489,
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
["Añadir barrica de madera reforzada"] = {
1263497,
},
["Añadir barrica de madera reforzada abierta"] = {
1263498,
},
["Añadir silla fúngica de jardín exuberante"] = {
1263499,
},
["Añadir ventana de flor primaveral"] = {
1263500,
},
["Añadir glorieta de flor primaveral"] = {
1263501,
},
["Añadir cama de madera refinada"] = {
1263502,
},
["Halcón zancudo espectral"] = {
1263635,
},
["Semilla de esperanza radiante"] = {
1263644,
1285918,
},
["Indumentaria: Legado de la Isla Errante"] = {
1263665,
1263719,
},
["Añadir manzano otoñal de Elwynn"] = {
1263736,
},
["Añadir manzano otoñal del Punto de la Fundadora"] = {
1263737,
},
["Escoba de Lunargenta"] = {
1263739,
},
["Añadir remo de río del Ventajo"] = {
1263792,
},
["Añadir alfombra cosida adornada con colmillos"] = {
1263793,
},
["Añadir alfombra cosida pequeña"] = {
1263794,
},
["Añadir segmento de tubería de los etéreos"] = {
1263795,
},
["Añadir segmento de tubería de los etéreos en ángulo"] = {
1263796,
},
["Añadir segmento de tubería de los etéreos largo"] = {
1263797,
},
["Añadir segmento de tubería de los etéreos acodado"] = {
1263798,
},
["Añadir bañera de madera vacía"] = {
1263799,
},
["Indumentaria: Tejido mágico carbón elaborado"] = {
1263852,
},
["Indumentaria: Tejido mágico lavanda elaborado"] = {
1263854,
},
["Indumentaria: Tejido mágico rubí elaborado"] = {
1263856,
},
["Indumentaria: Tejido mágico dorado elaborado"] = {
1263857,
},
["Dardo de luna"] = {
1263911,
},
["Tiritaraña"] = {
1263916,
},
["Añadir colgante glorioso de Rukhmar"] = {
1263925,
},
["Añadir Escritos de Reshad el Desterrado"] = {
1263926,
},
["Añadir pergamino del Adepto"] = {
1263927,
},
["Añadir herramientas de alquimia de los arakkoa"] = {
1263928,
},
["Añadir mesa circular del Trecho Celestial"] = {
1263929,
},
["Añadir estante de biblioteca de los altos arakkoa"] = {
1263930,
},
["Añadir estante de alquimista de los altos arakkoa"] = {
1263931,
},
["Añadir estante de los altos arakkoa"] = {
1263932,
},
["Añadir estatua \"Gloria creciente de Rukhmar\""] = {
1263933,
},
["Añadir ojo incorrupto de Terokk"] = {
1263936,
},
["Celo del Vacío portátil"] = {
1263966,
},
["Añadir ventana de Cascohogar"] = {
1263973,
},
["Añadir segmento de tubería de los etéreos acodado expuesto"] = {
1263974,
},
["Añadir segmento de tubería de los etéreos largo expuesto"] = {
1263975,
},
["Indumentaria: Vestiduras plateadas de guardia del sur"] = {
1264004,
},
["Indumentaria: Vestiduras doradas de guardia del sur"] = {
1264009,
},
["Indumentaria: Vestiduras cobrizas de guardia del sur"] = {
1264011,
},
["Indumentaria: Vestiduras de hierro de guardia del sur"] = {
1264013,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Añadir banco de madera acolchado"] = {
1264021,
},
["Añadir cajón de madera recia"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["Cauterizar toxinas"] = {
1264030,
},
["Añadir segmento de tubería de los etéreos de intersección expuesto"] = {
1264045,
},
["Añadir segmento de tubería de los etéreos acodado reforzado"] = {
1264046,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Shelf01.m2"] = {
1264049,
},
["Mención de la Expedición Dragontina"] = {
1264120,
},
["Mención de los Centauros Maruuk"] = {
1264121,
},
["Mención del Colmillarr de Iskaara"] = {
1264122,
},
["Mención del Acuerdo de Valdrakken"] = {
1264123,
},
["Mención de los Niffen de Loamm"] = {
1264125,
},
["Mención de los Celadores Oníricos"] = {
1264127,
},
["Engendro de Vyranoth"] = {
1264184,
},
["Añadir segmento de tubería de los etéreos en ángulo expuesto"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Añadir Fuente fúngica de jardín exuberante"] = {
1264199,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01_Unlit.m2"] = {
1264200,
},
["Percival"] = {
1264236,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_StoneAltar01.m2"] = {
1264245,
},
["Paracaídas de saltador de setas"] = {
1264273,
},
["Indumentaria: Atavío elegante de caballero de sangre"] = {
1264348,
},
["Indumentaria: Atavío elegante del Refugio"] = {
1264350,
},
["Añadir bebedero de colega canino"] = {
1264368,
},
["Añadir cama y manta de colega canino"] = {
1264369,
},
["Añadir cama de colega canino"] = {
1264370,
},
["Añadir alfombra de pelambre de lobo del Odio"] = {
1264380,
},
["Añadir cofre de demonio mayor"] = {
1264381,
},
["Añadir juego de ajedrez de Santuario"] = {
1264382,
},
["Añadir tablero de ajedrez de Santuario"] = {
1264383,
},
["Añadir alfil negro de ajedrez de Santuario"] = {
1264384,
},
["Añadir torre negra de ajedrez de Santuario"] = {
1264385,
},
["Añadir reina negra de ajedrez de Santuario"] = {
1264386,
},
["Añadir peón negro de ajedrez de Santuario"] = {
1264387,
},
["Añadir caballo negro de ajedrez de Santuario"] = {
1264388,
},
["Añadir rey negro de ajedrez de Santuario"] = {
1264389,
},
["Añadir alfil blanco de ajedrez de Santuario"] = {
1264390,
},
["Añadir torre blanca de ajedrez de Santuario"] = {
1264391,
},
["Añadir reina blanca de ajedrez de Santuario"] = {
1264392,
},
["Añadir peón blanco de ajedrez de Santuario"] = {
1264393,
},
["Añadir caballo blanco de ajedrez de Santuario"] = {
1264394,
},
["Añadir rey blanco de ajedrez de Santuario"] = {
1264395,
},
["Añadir naba de boxeo de la Hermandad de camorristas"] = {
1264396,
},
["Arsenal: Armas de los hara'ti"] = {
1264403,
},
["Indumentaria: Atavío elegante de magister"] = {
1264409,
},
["Indumentaria: Atavío elegante birlado"] = {
1264412,
},
["Indumentaria: Atavío elegante de errante"] = {
1264414,
},
["Indumentaria: Ajuar de dignatario errante"] = {
1264420,
},
["Indumentaria: Ajuar de dignatario magister"] = {
1264421,
},
["Indumentaria: Ajuar de dignatario caballero de sangre"] = {
1264422,
},
["Indumentaria: Ajuar de dignatario del Refugio"] = {
1264423,
},
["Indumentaria: Ajuar de dignatario birlado"] = {
1264424,
},
["Indumentaria: Atuendo de famosillo birlado"] = {
1264428,
},
["Indumentaria: Atuendo de famosillo caballero de sangre"] = {
1264430,
},
["Indumentaria: Atuendo de famosillo magister"] = {
1264432,
},
["Indumentaria: Atuendo de famosillo errante"] = {
1264433,
},
["Indumentaria: Atuendo de famosillo del Refugio"] = {
1264435,
},
["Poción de acción libre teñida de Vacío"] = {
1264446,
},
["Añadir armazón de caseta de colega canino"] = {
1264448,
},
["Añadir techo de caseta de colega canino de Elwynn"] = {
1264449,
},
["Remate fotográfico"] = {
1264476,
},
["Atenuarrayos para la cabeza"] = {
1264523,
},
["Capacete golpearrocas"] = {
1264524,
},
["Asistente para rocas potente"] = {
1264525,
},
["Tijeretones sin'dorei con autoafilado"] = {
1264526,
},
["Caña de devanador sin'dorei"] = {
1264527,
},
["Apretadores de gigagema"] = {
1264528,
},
["Multiherramienta de turbochatarrero v9"] = {
1264529,
},
["Escalera"] = {
1264534,
},
["Vara de mezclado de alquimista dorada"] = {
1264550,
},
["Rodillo de chef sin'dorei dorado"] = {
1264551,
},
["Cálamo sin'dorei dorado"] = {
1264552,
},
["Añadir cristal cargado de éter ambiental al almacenamiento"] = {
1264573,
},
["Polluelo de dracohalcón"] = {
1264611,
},
["Bruno el Bronco"] = {
1264621,
},
["Corcel colérico"] = {
1264643,
},
["Caja de herramientas de herrero forjada por el sol"] = {
1264644,
},
["Herramientas de peletería forjadas por el sol"] = {
1264645,
},
["Juego de agujas forjado por el sol"] = {
1264646,
},
["Guadaña forjada por el sol"] = {
1264651,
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
["Poción de fase del Vacío"] = {
1264689,
},
["Sabrosín"] = {
1264733,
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
},
["Death Knight Unholy 12.0 Class Set 2pc"] = {
1264803,
},
["Death Knight Unholy 12.0 Class Set 4pc"] = {
1264804,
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
["Añadir saco de papel marrón"] = {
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
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy02.m2"] = {
1264956,
},
["Merodeador pieltitilo nievezarpa"] = {
1264988,
},
["Añadir cueros del Ventajo enrollados"] = {
1265031,
},
["Añadir cuerdas colgantes bajas del Ventajo"] = {
1265032,
},
["Añadir cuerdas colgantes con nudos del Ventajo"] = {
1265033,
},
["Añadir cuerdas colgantes con colmillos del Ventajo"] = {
1265034,
},
["Añadir cuerdas colgantes sencillas del Ventajo"] = {
1265035,
},
["Añadir cuerdas colgantes adornadas del Ventajo"] = {
1265036,
},
["Añadir cuerdas colgantes ligeramente adornadas del Ventajo"] = {
1265037,
},
["Rama de esencia boyante"] = {
1265127,
},
["Cuerno cinéreo del guardián caído"] = {
1265309,
},
["Escudo del árbol guardián"] = {
1265336,
1282103,
},
["Lanzando maleficio"] = {
1265382,
},
["Pequeño buscapresas"] = {
1265397,
},
["Lanzar fragmento de piedra de juramento"] = {
1265476,
},
["Consejo ingenioso"] = {
1265528,
},
["Añadir rostro de Akil'zon, loa de la victoria"] = {
1265622,
},
["Halcón zancudo luciente"] = {
1265784,
},
["Halcón zancudo esmeralda"] = {
1265785,
},
["Llave maestra thalassiana"] = {
1265786,
1265906,
},
["Pluma umbría"] = {
1265805,
1265809,
},
["Memoria distorsionada"] = {
1265969,
},
["Tótem vudú revitalizante"] = {
1265990,
},
["Colocar núcleo de vermivil"] = {
1266040,
},
["Estrella, el Dragón de la Suerte"] = {
1266115,
},
["Gomi la Vermis Brillante"] = {
1266148,
},
["Añadir estantería de Valdrakken"] = {
1266209,
},
["Draco sangriento de Gladiador venenoso"] = {
1266211,
},
["Bastón de mago falsificado"] = {
1266234,
},
["Tortuga de batalla carmesí salvaje"] = {
1266248,
},
["Guja celestial"] = {
1266257,
},
["Chirriando"] = {
1266305,
},
["Añadir montón de heno de granjero del Ventajo grande"] = {
1266426,
},
["Añadir montón de heno de granjero del Ventajo"] = {
1266427,
},
["Añadir montón de heno de granjero del Ventajo pequeño"] = {
1266428,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Añadir rostro de Nalorakk, loa de la guerra"] = {
1266440,
},
["Añadir rostro de Halazzi, loa de la caza"] = {
1266441,
},
["Añadir rostro de Jan'alai, loa del fuego"] = {
1266442,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_BLACKSMITH_FORGE03.m2 - DUPLICATE do not use"] = {
1266443,
},
["Ojo de medianoche"] = {
1266505,
},
["Don de la vista extraña"] = {
1266536,
},
["Bandeja de humano hambriento"] = {
1266560,
},
["Alafilada nubífero"] = {
1266579,
},
["Añadir blandón de Elune"] = {
1266581,
},
["Añadir jaula de coleccionista de cártel"] = {
1266582,
},
["Añadir estantes de camarero arathi"] = {
1266583,
},
["Añadir réplica del Tratado sobre los muertos"] = {
1266585,
},
["Linda la Afortunada"] = {
1266590,
},
["Lacerante sanguino"] = {
1266700,
},
["Rayatormenta ligada al Vacío"] = {
1266702,
},
["Rayatormenta de laboratorio"] = {
1266703,
},
["Añadir montón de tesorroña kóbold"] = {
1266725,
},
["Añadir tablilla rúnica maldraxxi"] = {
1266726,
},
["Añadir montón de basura goblicánico"] = {
1266727,
},
["Añadir pincel rojo del Ventajo"] = {
1266728,
},
["Añadir zona de hierba seca del Ventajo"] = {
1266729,
},
["Ayudante botánico Hojita"] = {
1266770,
},
["Añadir felpudo de la Alianza"] = {
1266832,
},
["Añadir felpudo de la Horda"] = {
1266833,
},
["Esporiélago perturbado"] = {
1266834,
},
["Añadir puesto del mercado de los Descoronados"] = {
1266882,
},
["Añadir réplica en miniatura del Portal Oscuro"] = {
1266894,
},
["Bendición de posibilidades"] = {
1266962,
1279742,
},
["Bendición de poder"] = {
1266972,
1279740,
},
["Bendición de potencia"] = {
1266974,
1272321,
1279746,
},
["Remanente de llama de las Sombras"] = {
1266976,
},
["Bendición de templanza"] = {
1266977,
1279741,
},
["Lacerante tenebroso"] = {
1266980,
},
["Pseudoconcha arbórea"] = {
1266993,
},
["Pseudoconcha de repollo"] = {
1266997,
},
["Pseudoconcha lavanda"] = {
1267002,
},
["Pseudoconcha acentuada"] = {
1267004,
},
["Indumentaria: Equipo de batalla de celador de la tierra"] = {
1267011,
},
["Bendición de vitalidad"] = {
1267036,
1279745,
1279748,
},
["Bendición de entereza"] = {
1267038,
1279744,
},
["Arsenal: llave de pillaje perdida"] = {
1267040,
},
["Bendición carmesí"] = {
1272710,
},
["Arsenal: llave de pillaje encontrada"] = {
1267043,
},
["Oleada de zelote"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Bendición de centinela"] = {
1272713,
},
["Indumentaria: Druida de la Llama de las Sombras"] = {
1267056,
},
["Lagartito burbujeante"] = {
1267090,
},
["Aliento de Jan'alai"] = {
1281693,
1288219,
1308728,
},
["Espormiliano"] = {
1267219,
},
["Añadir candelabro de cristal draenei"] = {
1267636,
},
["Añadir alfombra cósmica ornamental"] = {
1268653,
},
["Añadir alfombra de Telogrus exuberante"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Añadir piedra de falla"] = {
1268656,
},
["Añadir iluminante entrópico"] = {
1268657,
},
["Añadir conservantes haranir"] = {
1268658,
},
["Bendición velada"] = {
1272711,
},
["Esporielete"] = {
1268686,
},
["Ominus Domanus"] = {
1268687,
},
["Mordisqueos"] = {
1268690,
},
["Kreepah'zoyd"] = {
1268693,
},
["Torrentero"] = {
1268696,
},
["Ziorg'pharon"] = {
1268698,
},
["Conejito embrujado"] = {
1268704,
},
["Estrella perdida"] = {
1268718,
},
["Mono de kóbold luz de vela rosa"] = {
1268750,
},
["Mono de kóbold luz de vela azul"] = {
1268755,
},
["Mono de kóbold luz de vela marrón"] = {
1268756,
},
["Mono de kóbold luz de vela canela"] = {
1268764,
},
["Champiñón saltarín"] = {
1268773,
},
["Trituraolas goblin fantástico"] = {
1268809,
},
["Indumentaria: Galas de erudito dracónico prístinas"] = {
1268831,
},
["Indumentaria: Atuendo de ensueño invernal"] = {
1268835,
},
["Añadir alfombra de pelaje sin'dorei estampada"] = {
1268842,
},
["Añadir escoba embrujada"] = {
1268843,
},
["Añadir yunque dorado de Lunargenta"] = {
1268844,
},
["Añadir martillo de fabricación magistral"] = {
1268845,
},
["Añadir armilla luzhogar"] = {
1280666,
},
["Añadir reloj de arena sin'dorei brillante"] = {
1268847,
},
["Añadir fuente de agua reluciente"] = {
1268848,
},
["Añadir cuelgacortinas ornamental de Lunargenta"] = {
1268849,
},
["Añadir cuelgacortinas dorado de Lunargenta"] = {
1268850,
},
["Añadir pico sin'dorei animado"] = {
1268851,
},
["Añadir martillo sin'dorei animado"] = {
1268852,
},
["Añadir yunque ren'dorei"] = {
1268853,
},
["Añadir armilla ren'dorei tenebrosa"] = {
1268855,
},
["Añadir tintero del Vacío oscuro"] = {
1268856,
},
["Añadir cenicero del Vacío Cósmico"] = {
1268857,
},
["Añadir escrito tocado por el Vacío flotante"] = {
1268858,
},
["Añadir ojoestelar ren'dorei"] = {
1268859,
},
["Añadir mesa de elfos del Vacío"] = {
1268860,
},
["Añadir mesa redonda de los elfos del Vacío"] = {
1268861,
},
["Añadir depósito postal ren'dorei"] = {
1268862,
},
["Añadir arpa de fénix brillante"] = {
1268863,
},
["Añadir tomo de magias thalassianas hechizado"] = {
1268864,
},
["Añadir lira sin'dorei enjoyada"] = {
1268865,
},
["Añadir tetera cósmica"] = {
1268866,
},
["Añadir cáliz cósmico"] = {
1268867,
},
["Indumentaria: Espaldares de Tajoescama"] = {
1268883,
},
["Gólem Arcano de explorador de profundidades"] = {
1268919,
},
["Defensor Arcano de Lunargenta"] = {
1268924,
},
["Guardián Arcano élfico"] = {
1268926,
},
["Ensamblaje de Arcanovacío"] = {
1268949,
},
["Indumentaria: Guardahombros de piedragón"] = {
1268990,
},
["Bolsa sin fondo de cadenas de Canto del Vacío"] = {
1269001,
},
["Añadir mesa haranir sencilla"] = {
1269008,
},
["Añadir hoguera de llamarraíz"] = {
1269009,
},
["Añadir cojín de salón de Lunargenta lujoso"] = {
1269010,
},
["Añadir cama de felpa de Lunargenta"] = {
1269011,
},
["Añadir almohada de Lunargenta chic"] = {
1269012,
},
["Añadir estante hogareño sin'dorei"] = {
1269013,
},
["Añadir estantes de muro hogareños"] = {
1269014,
},
["Añadir libro de Canción Eterna dorado"] = {
1269015,
},
["Añadir pergamino sin'dorei abierto"] = {
1269016,
},
["Añadir cortinas de Lunargenta"] = {
1269018,
},
["Añadir alfombra haranir cosida"] = {
1269019,
},
["Añadir pergamino colgante salvaje"] = {
1269020,
},
["Añadir orbe de distorsión ren'dorei"] = {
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
["Añadir forja de energía humeante"] = {
1269025,
},
["Añadir trono de los elfos del Vacío"] = {
1269026,
},
["Añadir taburete de elfo del Vacío"] = {
1269027,
},
["Añadir farol flotante de los elfos del Vacío"] = {
1269028,
},
["Añadir pedestal de ritual arremolinado"] = {
1269029,
},
["Añadir alforja de zancavacío"] = {
1269030,
},
["Añadir tonel ren'dorei recio"] = {
1269031,
},
["Añadir réplica de mural haranir"] = {
1269032,
},
["Añadir piedra rúnica de Harandar"] = {
1269033,
},
["Añadir pluma de fénix sin'dorei"] = {
1269034,
},
["Añadir pluma de compositor animada"] = {
1269035,
},
["Añadir armazón de fabricación ren'dorei"] = {
1269036,
},
["Añadir proyector del Vacío ren'dorei"] = {
1269037,
},
["Añadir réplica de la forja de la Montaña Rugidora"] = {
1269043,
},
["Kit de \"forestal Arcano\""] = {
1269046,
},
["Añadir habitación"] = {
1269117,
},
["Añadir estilo de muro"] = {
1269124,
},
["Añadir material de muro"] = {
1269149,
},
["Gastehorrórpodo"] = {
1269181,
},
["Añadir lámpara flotante kyriana"] = {
1269200,
},
["Añadir Guía completa sobre envolturas k'areshi, vol. 11"] = {
1269201,
},
["Añadir proyector de holocristal k'areshi"] = {
1269202,
},
["Añadir quemador de incienso k'areshi"] = {
1269203,
},
["Añadir balanza de juramentos"] = {
1269204,
},
["Añadir componente exterior"] = {
1269237,
},
["Chascaparra sañosa"] = {
1269273,
},
["Chascaparra feroz"] = {
1269277,
},
["Chascaparra ensangrentada"] = {
1269279,
},
["Chascaparra salvaje"] = {
1269280,
},
["Kit de \"Salto disipador\""] = {
1269320,
},
["Kit de \"Veloz"] = {
1269321,
},
["Kit de \"Campo de invalidación\""] = {
1269324,
},
["Kit de \"Camino de falla\""] = {
1269326,
},
["Kit de \"Centinela de relojería\""] = {
1269328,
},
["Kit de \"Sigilo\""] = {
1269331,
},
["Mandrágora gruñona"] = {
1269346,
},
["Mandrágora rolliza"] = {
1269350,
},
["Mandrágora adormilada"] = {
1269356,
},
["Mandrágora chirriante"] = {
1269358,
},
["Gortham"] = {
1269361,
},
["Interrogatorio nigromántico"] = {
1269407,
},
["Añadir lámpara de Telogrus pequeña"] = {
1269419,
},
["Añadir banco de bronce para descansar"] = {
1269420,
},
["Fresado ingenioso"] = {
1269426,
},
["Colector de multifabricación"] = {
1269427,
},
["Identidad ingeniosa"] = {
1269429,
},
["Cuaderno de artesano"] = {
1269450,
},
["Manualidad útil de mentor"] = {
1269451,
},
["Estrella dorada del Consorcio de Artesanía"] = {
1269452,
},
["Sedal floreciente varado"] = {
1269453,
},
["Sedal floreciente débil"] = {
1269454,
},
["Sedal floreciente de pescador"] = {
1269455,
},
["Sedal brillante varado"] = {
1269458,
},
["Sedal brillante débil"] = {
1269459,
},
["Sedal brillante de pescador"] = {
1269460,
},
["Sedal majestuoso de pescador de medianoche"] = {
1269472,
1269474,
},
["Agua azul y cielo azul"] = {
1269487,
},
["Cerca orca"] = {
1269500,
},
["Poste de cerca orco"] = {
1269501,
},
["Miniestrellópodo"] = {
1269535,
},
["Mejora de \"Metamorfosis mayor\""] = {
1269541,
},
["Mejora de \"Hacer señuelo"] = {
1269542,
},
["Mejora de \"Pulso excentromágico"] = {
1269543,
},
["Hipovelocidad X6000"] = {
1269556,
},
["Añadir postebrillo del Consorcio"] = {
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
["Añadir yunque de Harandar"] = {
1269570,
},
["Añadir pipa de agua de Tazavesh"] = {
1269571,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy01.m2"] = {
1269576,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy03.m2"] = {
1269578,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy06.m2"] = {
1269595,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy08.m2"] = {
1269598,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy10.m2"] = {
1269599,
},
["Añadir estandarte de la Vanguardia ajado"] = {
1269607,
},
["Esculpiendo"] = {
1269612,
1269618,
1269620,
1269621,
1269622,
1306484,
1306485,
},
["Añadir silla de madera tallada"] = {
1269615,
},
["Rufus"] = {
1269627,
},
["Añadir grímpola haranir"] = {
1269681,
},
["Añadir resguardo de los Shul'ka"] = {
1269683,
},
["Añadir zona de hierba de la Cuenca Bosquebruma"] = {
1269684,
},
["Añadir extensión de hierba de la Cuenca Bosquebruma"] = {
1269685,
},
["Añadir zona de hierba del Punto de la Fundadora"] = {
1269686,
},
["Añadir extensión de hierba del Punto de la Fundadora"] = {
1269687,
},
["Añadir prensa de vino recia"] = {
1269689,
},
["Añadir barricada de camorrista"] = {
1269690,
},
["Añadir blandón místico del maestro oscuro"] = {
1269691,
},
["Añadir bobina de cuerda retorcida"] = {
1269693,
},
["Añadir red de pesca de Ventajo"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Añadir estantería altísima magnífica"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Añadir flor del alba colgante"] = {
1269698,
},
["Añadir réplica del resguardo de Wey'nan"] = {
1269699,
},
["Añadir cama reclinada haranir"] = {
1269700,
},
["Añadir lámpara de floración de Harandar"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Añadir réplica de la Raíz del Mundo"] = {
1269703,
},
["Añadir poste de luz de raizdeluz"] = {
1269704,
},
["Añadir barril de energía del Consorcio"] = {
1269705,
},
["Añadir barril de energía del Consorcio vacío"] = {
1269706,
},
["Añadir recolector de energía del Consorcio"] = {
1269708,
},
["Añadir cajón de energía del Consorcio"] = {
1269709,
},
["Añadir cajón de energía del Consorcio vacío"] = {
1269710,
},
["Añadir estandarte de energía del Consorcio"] = {
1269711,
},
["Añadir poste de luz ren'dorei"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Añadir león de peluche muy querido"] = {
1269715,
},
["Añadir lobo de peluche muy querido"] = {
1269716,
},
["Luma"] = {
1269889,
},
["Tablón podrido"] = {
1269898,
},
["Añadir aplique de parrabrillo de Harandar"] = {
1269938,
},
["Añadir poste de luz de parrabrillo de Harandar"] = {
1269943,
},
["Añadir farol de parrabrillo de Harandar"] = {
1269944,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["Añadir expositor de armas de Lunargenta"] = {
1269951,
},
["Añadir alfombra larga de Lunargenta carmesí"] = {
1269953,
},
["Añadir alfombra ciruela de Canción Eterna"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Añadir taza de Canción Eterna dorada"] = {
1269963,
},
["Añadir cojín cómodo de errante"] = {
1269964,
},
["Pincel de creador de mitos"] = {
1269965,
},
["Añadir ropero de madera de Luz dorado"] = {
1269968,
},
["Añadir cortinas azul cielo y doradas"] = {
1269974,
},
["Añadir macetero flotante delicado"] = {
1269989,
},
["Añadir espejo soleado"] = {
1270008,
},
["Indumentaria: Armadura de tela de aspirante galáctico"] = {
1270075,
},
["Indumentaria: Armadura de cuero de aspirante galáctico"] = {
1270090,
},
["Indumentaria: Armadura de malla de aspirante galáctico"] = {
1270091,
},
["Indumentaria: Armadura de placas de aspirante galáctico"] = {
1270092,
},
["Arsenal: armas de aspirante galáctico"] = {
1270100,
},
["Indumentaria: Armadura de tela de belicista galáctico"] = {
1270109,
},
["Indumentaria: Armadura de cuero de belicista galáctico"] = {
1270110,
},
["Indumentaria: Armadura de malla de belicista galáctico"] = {
1270111,
},
["Indumentaria: Armadura de placas de belicista galáctico"] = {
1270112,
},
["Arsenal: armas de belicista galáctico"] = {
1270113,
},
["Añadir mesa de madera de Luz grandiosa"] = {
1270129,
},
["Añadir mesa de madera de Luz ornamental"] = {
1270130,
},
["Añadir estante de magister"] = {
1270131,
},
["Añadir estantes de bibelots de Lunargenta"] = {
1270132,
},
["Añadir estante de aguja flotante"] = {
1270133,
},
["Añadir biblioteca giratoria sin'dorei"] = {
1270134,
},
["Añadir archivos de Lunargenta giratorios"] = {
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
["Añadir mesa larga de la Lluvia Ilícita"] = {
1270139,
},
["Añadir mrgluche adorable canela"] = {
1270140,
},
["Añadir cajón de los elfos del Vacío recio"] = {
1270141,
},
["Añadir mrgluche adorable de espuma marina"] = {
1270142,
},
["Añadir mrgluche adorable azafrán"] = {
1270143,
},
["Añadir mrgluche adorable salvia"] = {
1270144,
},
["Fuente enigmática"] = {
1270149,
},
["Célula de maná volátil reutilizada"] = {
1270337,
},
["Añadir árbol de flor primaveral"] = {
1270358,
},
["Añadir estanque con árbol de flor primaveral"] = {
1270359,
},
["Añadir mrgluche adorable lavanda"] = {
1270360,
},
["Añadir mrgluche adorable rosa"] = {
1270361,
},
["Añadir mrgluche adorable dorado"] = {
1270362,
},
["Añadir mrgluche adorable lima"] = {
1270363,
},
["Añadir mrgluche adorable naranja"] = {
1270364,
},
["Añadir mrgluche adorable cerúleo"] = {
1270365,
},
["Añadir mrgluche adorable azul Alianza"] = {
1270366,
},
["Añadir mrgluche adorable rojo Horda"] = {
1270367,
},
["Añadir mrgluche adorable morado"] = {
1270368,
},
["Añadir mrgluche adorable verde"] = {
1270369,
},
["Añadir mrgluche adorable rojo"] = {
1270370,
},
["Añadir mrgluche adorable azul"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Añadir caldera burbujeante haranir"] = {
1270377,
},
["Añadir cajón de almacenamiento Amani"] = {
1270378,
},
["Añadir cajón de mimbre Amani"] = {
1270380,
},
["Añadir cesta Amani sencilla"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Añadir cesta Amani de cuerda"] = {
1270383,
},
["Añadir cesta de ofrendas Amani deshilachada"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Añadir botella de líquido misterioso con corcho"] = {
1270445,
},
["Traje de múrloc de repuesto"] = {
1270517,
},
["Colcha voladora cómoda mullida"] = {
1270520,
},
["Colcha voladora cómoda áspera"] = {
1270521,
},
["Colcha voladora cómoda de Bel'ameth"] = {
1270522,
},
["Colcha voladora cómoda de Lunargenta"] = {
1270523,
},
["Willie"] = {
1270553,
},
["Envoltorio de Naaru"] = {
1270583,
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
["Añadir baúl de los elfos del Vacío recio"] = {
1270629,
},
["Desviador de desbordamiento"] = {
1270634,
},
["Indumentaria: Atuendo expansivo"] = {
1270653,
},
["Indumentaria: Ropa osteolaminar"] = {
1270664,
},
["Indumentaria: Musgoatuendo de anciano"] = {
1270669,
},
["Indumentaria: Armadura de espinas rampante"] = {
1270670,
},
["Arsenal: armamento de la Tierra Enraizada"] = {
1270671,
},
["Cloroceronte vivaz"] = {
1270673,
},
["Cloroceronte intenso"] = {
1270675,
},
["Añadir teja de techador del Ventajo"] = {
1270683,
},
["Añadir montón de tejas de techador del Ventajo"] = {
1270684,
},
["Añadir montón de heno diminuto"] = {
1270685,
},
["Añadir grúa del Ventajo"] = {
1270686,
},
["Añadir yunque Amani"] = {
1270720,
},
["Añadir banco de trabajo de maestro de forja Amani"] = {
1270721,
1306490,
},
["Abriendo alijo del Grajero"] = {
1270733,
},
["Correa sagrada para mascotas"] = {
1270734,
},
["Añadir forja Amani"] = {
1270747,
},
["Añadir calavera ritual Amani incrustada de esmeraldas"] = {
1270748,
},
["Añadir calavera aojadora cambiatamaños de Griftah"] = {
1270749,
},
["Añadir espejo popular purificado"] = {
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
["Añadir alfombra de mascota querida"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Añadir pérgola de madera recia pequeña"] = {
1270758,
},
["Vinculajoyas radiante"] = {
1270804,
},
["Piedra de hogar de buscapresas"] = {
1270814,
},
["Añadir habitación circular diurna"] = {
1290139,
},
["Proyector de sentimientos Mk. 7"] = {
1270879,
},
["Fardo de blasones del alba de aventurero"] = {
1270905,
},
["Bolsa venerable de blasones del alba de veterano"] = {
1270910,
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
["Añadir cofre fúngico"] = {
1271024,
},
["Añadir arca pródiga de explorador de profundidades"] = {
1271025,
},
["Añadir tabernáculo Crepuscular"] = {
1271026,
},
["Añadir letrero de tienda de alquimista de Midnight"] = {
1271028,
},
["Añadir letrero de tienda de herrero de Midnight"] = {
1271029,
},
["Añadir letrero de tienda de cocinero de Midnight"] = {
1271030,
},
["Añadir letrero de tienda de encantador de Midnight"] = {
1271031,
},
["Añadir letrero de tienda de ingeniero de Midnight"] = {
1271032,
},
["Añadir letrero de tienda de pescador de Midnight"] = {
1271033,
},
["Añadir letrero de tienda de herborista de Midnight"] = {
1271034,
},
["Añadir letrero de tienda de escriba de Midnight"] = {
1271035,
},
["Añadir letrero de tienda de joyero de Midnight"] = {
1271036,
},
["Añadir letrero de tienda de peletero de Midnight"] = {
1271037,
},
["Añadir botín de celador del núcleo"] = {
1271038,
},
["Añadir relicario envuelto en raíces"] = {
1271039,
},
["Cadena de Canto del Vacío eterna"] = {
1271211,
},
["Añadir alfombra redonda Cenarion"] = {
1271214,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador galáctico"] = {
1271215,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador galáctico"] = {
1271216,
},
["Indumentaria: Armadura de druida de Gladiador galáctico"] = {
1271217,
},
["Indumentaria: Armadura de evocador de Gladiador galáctico"] = {
1271218,
},
["Indumentaria: Armadura de cazador de Gladiador galáctico"] = {
1271220,
},
["Añadir felpudo de piedra doméstica"] = {
1271224,
},
["Indumentaria: Armadura de mago de Gladiador galáctico"] = {
1271227,
},
["Indumentaria: Armadura de monje de Gladiador galáctico"] = {
1271230,
},
["Indumentaria: Armadura de paladín de Gladiador galáctico"] = {
1271232,
},
["Indumentaria: Armadura de sacerdote de Gladiador galáctico"] = {
1271235,
},
["Indumentaria: Armadura de pícaro de Gladiador galáctico"] = {
1271239,
},
["Indumentaria: Armadura de chamán de Gladiador galáctico"] = {
1271241,
},
["Indumentaria: Armadura de brujo de Gladiador galáctico"] = {
1271243,
},
["Indumentaria: Armadura de guerrero de Gladiador galáctico"] = {
1271244,
},
["Arsenal: armas de Gladiador galáctico"] = {
1271245,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador galáctico de élite"] = {
1271246,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador galáctico de élite"] = {
1271247,
},
["Indumentaria: Armadura de druida de Gladiador galáctico de élite"] = {
1271248,
},
["Indumentaria: Armadura de evocador de Gladiador galáctico de élite"] = {
1271249,
},
["Indumentaria: Armadura de cazador de Gladiador galáctico de élite"] = {
1271250,
},
["Indumentaria: Armadura de mago de Gladiador galáctico de élite"] = {
1271251,
},
["Indumentaria: Armadura de monje de Gladiador galáctico de élite"] = {
1271252,
},
["Indumentaria: Armadura de paladín de Gladiador galáctico de élite"] = {
1271253,
},
["Indumentaria: Armadura de sacerdote de Gladiador galáctico de élite"] = {
1271254,
},
["Indumentaria: Armadura de pícaro de Gladiador galáctico de élite"] = {
1271255,
},
["Indumentaria: Armadura de chamán de Gladiador galáctico de élite"] = {
1271256,
},
["Indumentaria: Armadura de brujo de Gladiador galáctico de élite"] = {
1271257,
},
["Indumentaria: Armadura de guerrero de Gladiador galáctico de élite"] = {
1271258,
},
["Arsenal: armas de Gladiador galáctico de élite"] = {
1271259,
},
["Añadir arca kaldorei ancestral"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Añadir letrero de tienda de minero de Midnight"] = {
1271270,
},
["Añadir letrero de tienda de desollador de Midnight"] = {
1271271,
},
["Añadir letrero de tienda de sastre de Midnight"] = {
1271272,
},
["Añadir caja fuerte Amani"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Añadir tabla de embutidos de Harandar"] = {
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
["Reliquias de Atal'Aman"] = {
1271291,
},
["Añadir huevo de fénix bendecido"] = {
1271354,
},
["Baliza abundante"] = {
1271425,
},
["Añadir mapa de planes de batalla Cicatriz del Terror"] = {
1271486,
},
["Añadir almohada haranir firme"] = {
1271488,
},
["Añadir almohada de cuero haranir acolchada"] = {
1271489,
},
["Añadir manta haranir cálida"] = {
1271490,
},
["Añadir fallampiñón iridiscente siniestro"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Añadir tarro de almacenamiento sin'dorei"] = {
1271493,
},
["Añadir taburete de bloque de madera"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Añadir asador de buzo profundo"] = {
1271496,
},
["Añadir hamaca de bosque de Zul'Aman"] = {
1271497,
},
["Añadir barricada marcada por el Vacío galáctica"] = {
1271498,
},
["Añadir estante de Zul'Aman de tres niveles"] = {
1271499,
},
["Añadir marco de trofeo Amani"] = {
1271500,
},
["Añadir trofeo animal de pared Amani"] = {
1271501,
},
["Añadir reposaarmas de Zul'Aman"] = {
1271502,
},
["Añadir forja cubierta de musgo"] = {
1271503,
},
["Añadir llamada de On'ohia"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Añadir flecha silbadora haranir"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Añadir poste de vigilia dorado"] = {
1271509,
},
["Añadir farol de llama santificada"] = {
1271510,
},
["Añadir montículo de musgo de flor de Luz"] = {
1271512,
},
["Añadir comedero para pájaros rutaani"] = {
1271515,
},
["Añadir bañera para pájaros rutaani"] = {
1271516,
},
["Añadir pedestal para pájaros rutaani"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Añadir tótem ritual Amani"] = {
1271519,
},
["Halcón saeta vil"] = {
1271549,
},
["Añadir techo de caseta de colega canino de Durotar"] = {
1271555,
},
["Añadir techo de caseta de colega canino de Canción Eterna"] = {
1271556,
},
["Añadir techo de caseta de colega canino de Cañada Umbría"] = {
1271558,
},
["Añadir cofre de hielo portátil recio"] = {
1271559,
},
["Añadir botella alta de líquido misterioso con corcho"] = {
1271560,
},
["Añadir botella pequeña de líquido misterioso con corcho"] = {
1271561,
},
["Añadir regalo de Gilneas conservado"] = {
1271562,
},
["Añadir jaula dorada de pájaro azul"] = {
1271563,
},
["Añadir juego de aro y tablero"] = {
1271564,
},
["Seta roja sinconcierto"] = {
1271680,
},
["Vermis de maná desvinculada"] = {
1271698,
},
["Añadir mesa de comedor Amani"] = {
1271716,
},
["Añadir blandón colgante Amani"] = {
1271717,
},
["Añadir antorcha de caminante Amani"] = {
1271718,
},
["Añadir altar de ritual Amani"] = {
1271719,
},
["Añadir quemador de incienso Amani"] = {
1271720,
},
["Añadir tambor de guerra de los Amani"] = {
1271721,
},
["Añadir rostro de piedra Amani colosal"] = {
1271722,
},
["Añadir blandón de luz del Vacío"] = {
1271723,
},
["Añadir muñeco de entrenamiento del Vacío Cósmico"] = {
1271724,
},
["Añadir consola de control domanaar"] = {
1271726,
},
["Añadir cristal de invocación del Vacío Cósmico"] = {
1271727,
},
["Añadir barrica cósmica"] = {
1271728,
},
["Añadir cajón del Vacío Cósmico"] = {
1271730,
},
["Añadir alijo del Vacío Cósmico"] = {
1271731,
},
["Añadir orbe gravitacional del Vacío Cósmico"] = {
1271732,
},
["Añadir orbe del Vacío Cósmico"] = {
1271733,
},
["Añadir orbe de comandante galáctico"] = {
1271734,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Añadir calesa lacada de Kun-Lai"] = {
1271782,
},
["Añadir ídolo tallado de Akil'zon, loa de la victoria"] = {
1271784,
},
["Añadir estandarte cósmico ornamental"] = {
1271785,
},
["Añadir bañera élfica elegante"] = {
1271786,
},
["Añadir bañera élfica elegante vacía"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Añadir biombo pandaren dorado"] = {
1271810,
},
["Razeshi C."] = {
1271843,
},
["Espora de hogar de micomante"] = {
1299014,
},
["Añadir Visor Zapmaster 3000"] = {
1271900,
},
["Toque santificado"] = {
1271918,
},
["Añadir felpudo naturalmente elegante"] = {
1271935,
},
["Añadir jarrón con flores adornado sencillo"] = {
1271936,
},
["Victoria por dominación"] = {
1271973,
},
["Invocar vendedor de las profundidades"] = {
1271978,
},
["Voldy"] = {
1271988,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Añadir buzón de Tótem del Trueno"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Añadir tapiz Amani tejecielo"] = {
1272042,
},
["Añadir tapiz Amani verdevid"] = {
1272043,
},
["Añadir tapiz Amani pieltierra"] = {
1272044,
},
["Añadir antorcha de los elfos del Vacío"] = {
1272045,
},
["Añadir hoguera del Vacío Cósmico"] = {
1272046,
},
["Añadir tapiz Amani azul"] = {
1272047,
},
["Añadir tapiz Amani verde"] = {
1272048,
},
["Añadir tapiz Amani marrón"] = {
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
["Añadir celda de detención ligada al Vacío"] = {
1272054,
},
["Añadir fauces del Vacío caóticas"] = {
1272055,
},
["Añadir cajón de almacenamiento domanaar abierto"] = {
1272056,
},
["Añadir cajón de almacenamiento domanaar con franjas"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Añadir cristal del tormento de imperador"] = {
1272060,
},
["Añadir huevo de tritesta voltaico"] = {
1272061,
},
["Añadir motor ritual de la Hueste de la Devoración"] = {
1272063,
},
["Añadir barricada de los elfos del Vacío recia"] = {
1272087,
},
["Añadir barril de los elfos del Vacío"] = {
1272088,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Base01.m2"] = {
1272089,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Bomb01.m2"] = {
1272090,
},
["Crisol de energías erráticas"] = {
1272091,
},
["Bendición de velocidad"] = {
1272148,
1279743,
1279747,
},
["Faltriquera de marga de luz del Vacío de explorador de profundidades"] = {
1272164,
},
["Prole de alascuas"] = {
1272165,
},
["Añadir banco de pizarra Amani"] = {
1272177,
},
["Bandera de la victoria galáctica"] = {
1272178,
},
["Añadir expositor de armas de los elfos del Vacío"] = {
1272186,
},
["Añadir baúl de los elfos del Vacío recio abierto"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Añadir bolsa de viajero cósmico"] = {
1272191,
},
["Añadir tienda con agujas ren'dorei"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Sujetando a Perrón"] = {
1280563,
},
["Desangustiar"] = {
1272270,
},
["Ritual cósmico"] = {
1272307,
},
["Bendición de celo"] = {
1272350,
},
["Añadir puerta de la cloaca de Dalaran"] = {
1272373,
},
["Añadir alfombra enrollada de escarabajo"] = {
1272374,
},
["Añadir estandarte anillado de aspirante"] = {
1272375,
},
["Añadir estante de muro de Valdrakken"] = {
1272377,
},
["Añadir mrgluche adorable turquesa"] = {
1272391,
},
["Añadir mrgluche adorable marrón"] = {
1272392,
},
["Añadir mrgluche adorable de lino"] = {
1272393,
},
["Añadir mrgluche adorable sanguino"] = {
1272394,
},
["Añadir mrgluche adorable azul chicle"] = {
1272396,
},
["Añadir mrgluche adorable violeta"] = {
1272397,
},
["Añadir mrgluche adorable verde oliva"] = {
1272398,
},
["Añadir mrgluche adorable ciruela"] = {
1272399,
},
["Añadir mrgluche adorable mandarina"] = {
1272400,
},
["Añadir mrgluche adorable zafiro"] = {
1272401,
},
["Añadir mrgluche adorable trébol"] = {
1272402,
},
["Añadir mrgluche adorable melocotón"] = {
1272403,
},
["Añadir ventana de jardín exuberante"] = {
1272404,
},
["Loriga de ultradón"] = {
1272460,
},
["Señal de paquete interdimensional"] = {
1272463,
},
["Campana cósmica"] = {
1272482,
},
["Añadir vial sin'dorei vidriado"] = {
1272499,
},
["Añadir antorcha del Consejo de la Sombra"] = {
1272500,
},
["Añadir engranaje polivalente de tamaño ajustable"] = {
1272501,
},
["Añadir artilugio de defensa doméstica"] = {
1272502,
},
["Añadir bolsa de alga estranguladora"] = {
1272504,
},
["Añadir aplique de sol de Dalaran"] = {
1272505,
},
["Añadir alegre pared de trenes de Jugarreta"] = {
1272506,
},
["Añadir silla de montar de repuesto gilneana"] = {
1272507,
},
["Añadir estandarte del Corazón del Bosque"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Añadir cuna de llamas de Zul'Aman"] = {
1272511,
},
["Añadir blandón de tumba embrujada"] = {
1272512,
},
["Añadir maleficio de resguardo Amani"] = {
1272513,
},
["Añadir canoa de pesca Amani"] = {
1272514,
},
["Añadir remo Amani desgastado"] = {
1272515,
},
["Añadir saco de dormir de los elfos del Vacío"] = {
1272516,
},
["Añadir expositor de bibelots auspicioso"] = {
1272517,
},
["Añadir mesa de maestro calígrafo auspiciosa"] = {
1272518,
},
["Añadir árbol de la fortuna auspicioso"] = {
1272519,
},
["Añadir linterna de carpa dorada auspiciosa"] = {
1272520,
},
["Añadir león imperial auspicioso"] = {
1272521,
},
["Brannvisión 3000"] = {
1272576,
},
["Agitador de angustia de Astalor"] = {
1272690,
1272693,
},
["Pruebas del cazador de florafauna"] = {
1272785,
},
["Añadir brebaje de alquimista de los arakkoa"] = {
1272805,
},
["Añadir botella de alquimista de los arakkoa"] = {
1272806,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["Parpadita"] = {
1272852,
},
["Añadir mesa subterránea decorada"] = {
1272869,
},
["Añadir puesto de trueque de Loamm"] = {
1272870,
},
["Añadir cuenco de Loamm de cerámica"] = {
1272871,
},
["Añadir velas de Zaralek"] = {
1272872,
},
["Añadir arco de Loamm"] = {
1272873,
},
["Añadir tarro de los Niffen viscoso"] = {
1272874,
},
["Añadir carro caracol de Zaralek"] = {
1272875,
},
["Añadir incienso de olor fuerte"] = {
1272876,
},
["Añadir mesa subterránea poco decorada"] = {
1272877,
},
["Añadir olla en carretilla de Loamm"] = {
1272878,
},
["Añadir cubo de maestro fogonero"] = {
1272879,
},
["Flor Ley telúrica"] = {
1272939,
},
["Añadir juego de mesa \"Hol'da\""] = {
1273056,
},
["Guardapelo de lince de la suerte"] = {
1273106,
},
["Indumentaria: Vestimentas carmesíes de cortesano"] = {
1273109,
},
["Kai"] = {
1273131,
},
["Añadir portal de traslado del Consorcio desactivado"] = {
1273136,
},
["Añadir comida de los Niffen suculenta"] = {
1273137,
},
["Añadir poste de blandón de Zul'Aman"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Mota de sol resplandeciente"] = {
1273357,
},
["Piedra de hogar de celador del núcleo"] = {
1273401,
},
["Añadir estatua de orgullo de los Errantes"] = {
1274824,
},
["Añadir holocruce draenei"] = {
1275561,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WaterWell01.M2"] = {
1275562,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["Arsenal: Hoja Crepuscular"] = {
1275718,
},
["Añadir toldo Amani reforzado"] = {
1275754,
},
["Añadir mrgluche adorable tomate"] = {
1275763,
},
["Añadir mrgluche adorable limón"] = {
1275764,
},
["Añadir mrgluche adorable algodón de azúcar"] = {
1275765,
},
["Añadir mrgluche adorable menta"] = {
1275766,
},
["Añadir mrgluche adorable magenta"] = {
1275767,
},
["Añadir mrgluche adorable atardecer"] = {
1275768,
},
["Añadir mrgluche adorable malva"] = {
1275769,
},
["Añadir mrgluche adorable perla"] = {
1275771,
},
["Añadir mrgluche adorable carbón"] = {
1275773,
},
["Añadir mrgluche adorable ónice"] = {
1275774,
},
["Añadir mrgluche adorable brillante"] = {
1275775,
},
["Añadir mrgluche adorable enebro"] = {
1275776,
},
["Indumentaria: Vestimentas viridianas de cortesano"] = {
1275879,
},
["Indumentaria: Vestimentas azures de cortesano"] = {
1275881,
},
["Indumentaria: Vestimentas umbrías de cortesano"] = {
1275882,
},
["Indumentaria: Vestimentas lucientes de cortesano"] = {
1275883,
},
["Indumentaria: Prendas carmesíes de augur"] = {
1275884,
},
["Indumentaria: Prendas viridianas de augur"] = {
1275892,
},
["Indumentaria: Prendas azures de augur"] = {
1275893,
},
["Indumentaria: Prendas umbrías de augur"] = {
1275894,
},
["Indumentaria: Prendas lucientes de augur"] = {
1275896,
},
["Yunque dorado de Lunargenta"] = {
1276108,
},
["Cuelgacortinas ornamental de Lunargenta"] = {
1276109,
},
["Cuelgacortinas dorado de Lunargenta"] = {
1276110,
},
["Yunque ren'dorei"] = {
1276111,
},
["Martillo de fabricación magistral"] = {
1276112,
},
["Añadir terreno de Loamm"] = {
1276120,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Añadir mrgluche adorable albahaca"] = {
1276128,
},
["Añadir mrgluche adorable del Vacío"] = {
1276129,
},
["Añadir mrgluche adorable vil"] = {
1276130,
},
["Añadir mrgluche adorable espectral"] = {
1276131,
},
["Añadir mrgluche adorable esmeralda"] = {
1276132,
},
["Añadir mrgluche adorable metálico"] = {
1276133,
},
["Añadir mrgluche adorable verdeante"] = {
1276134,
},
["Añadir mrgluche adorable cobalto"] = {
1276135,
},
["Añadir mrgluche adorable cian"] = {
1276136,
},
["Añadir mrgluche adorable ocre"] = {
1276137,
},
["Añadir peldaño de flor primaveral"] = {
1276140,
},
["Añadir biombo de flor primaveral"] = {
1276141,
},
["Añadir peldaño doble de flor primaveral"] = {
1276142,
},
["Añadir peldaño triple de flor primaveral"] = {
1276143,
},
["Añadir conjunto de peldaños de flor primaveral"] = {
1276144,
},
["Combinar las piezas"] = {
1276160,
},
["Princesa Matanza"] = {
1276430,
},
["Añadir estatua de gloria de los Errantes"] = {
1276489,
},
["Añadir mesa de almacenamiento elegante"] = {
1276634,
},
["Añadir palangana élfica elegante"] = {
1276636,
},
["Anu'shalla, Guía de la Sombra"] = {
1276650,
},
["Fibra de agonía viviente"] = {
1276678,
},
["Añadir efigie de magister de buscapresas"] = {
1276749,
},
["Añadir efigie de manitas de buscapresas"] = {
1276751,
},
["Añadir efigie de etéreo de buscapresas"] = {
1276753,
},
["Añadir efigie de aniquilador de buscapresas"] = {
1276754,
},
["Añadir efigie de Amani de buscapresas"] = {
1276755,
},
["Añadir efigie de rutaani de buscapresas"] = {
1276756,
},
["Añadir efigie de vindicador de buscapresas"] = {
1276757,
},
["Añadir efigie de cónsul de buscapresas"] = {
1276758,
},
["Añadir efigie de verdugo de buscapresas"] = {
1276760,
},
["Añadir efigie de caballero andante de buscapresas"] = {
1276761,
},
["Añadir efigie de infeliz de buscapresas"] = {
1276763,
},
["Añadir efigie de hablaespinas de buscapresas"] = {
1276765,
},
["Añadir efigie crepuscular de buscapresas"] = {
1276766,
},
["Añadir busto de magister de buscapresas"] = {
1276768,
},
["Añadir busto de manitas de buscapresas"] = {
1276769,
},
["Añadir busto de etéreo de buscapresas"] = {
1276772,
},
["Añadir busto de aniquilador de buscapresas"] = {
1276773,
},
["Añadir busto de Amani de buscapresas"] = {
1276774,
},
["Añadir busto de rutaani de buscapresas"] = {
1276775,
},
["Añadir busto de vindicador de buscapresas"] = {
1276776,
},
["Añadir busto de cónsul de buscapresas"] = {
1276777,
},
["Añadir busto de verdugo de buscapresas"] = {
1276778,
},
["Añadir busto de caballero andante de buscapresas"] = {
1276779,
},
["Añadir busto de infeliz de buscapresas"] = {
1276780,
},
["Añadir busto de hablaespinas de buscapresas"] = {
1276783,
},
["Añadir busto crepuscular de buscapresas"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Red de los bajíos"] = {
1277090,
},
["Red de hilo triple"] = {
1277091,
},
["Abrir el alijo"] = {
1277169,
},
["Añadir cama con dosel haranir"] = {
1277171,
},
["Añadir cerca de parras fungárica"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Añadir pedestal de buscapresas"] = {
1277174,
},
["Añadir pedestal ornamental de buscapresas"] = {
1277175,
},
["Añadir efigie de ren'dorei de buscapresas"] = {
1277176,
},
["Añadir efigie de errante de buscapresas"] = {
1277177,
},
["Añadir busto de ren'dorei de buscapresas"] = {
1277178,
},
["Añadir busto de errante de buscapresas"] = {
1277179,
},
["Colección de ajedrez de Santuario"] = {
1277191,
},
["Reubicatrón inestable de Mecandria"] = {
1277282,
},
["Combinar páginas de sonetos"] = {
1277307,
},
["Añadir candelabro de bol alto del Ventajo"] = {
1277392,
},
["Añadir candelabro de bol del Ventajo"] = {
1277393,
},
["Añadir candelabro de bol bajo del Ventajo"] = {
1277394,
},
["Restaurando páginas"] = {
1277423,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table01.m2"] = {
1277437,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table03.m2"] = {
1277439,
},
["Añadir trofeo áureo de vencedor de Marcha a Quel'Danas"] = {
1277440,
},
["Añadir trofeo áureo de vencedor de la Falla Onírica"] = {
1277441,
},
["Añadir trofeo áureo de vencedor de la Aguja del Vacío"] = {
1277442,
},
["Añadir diván acojinado elegante"] = {
1277650,
},
["[DNT] Looted Boar - Transform CDI"] = {
1277668,
},
["Añadir juego de té de flor primaveral"] = {
1277669,
},
["Añadir mesa de flor primaveral"] = {
1277670,
},
["Añadir mesa fúngica de jardín exuberante"] = {
1277671,
},
["Añadir silla de madera auspiciosa"] = {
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
["Succionador abisal"] = {
1277679,
},
["No es una piedra, no"] = {
1277697,
},
["Lata que pide a gritos una patada"] = {
1277701,
},
["Piedra ambigua"] = {
1277702,
},
["Es un tesoro para otros"] = {
1277705,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Añadir glorieta dorada de Lunargenta"] = {
1277766,
},
["Añadir seto de jardín exuberante"] = {
1277810,
},
["Añadir maceta fúngica de jardín exuberante"] = {
1277811,
},
["Añadir picnic fúngico de jardín exuberante"] = {
1277812,
},
["Añadir farol de flor primaveral"] = {
1277813,
},
["Añadir jardín de la tranquilidad de flor primaveral"] = {
1277814,
},
["Añadir estanque de flor primaveral"] = {
1277815,
},
["Añadir dosel de volutador de almas"] = {
1277817,
},
["Añadir toldo de piel de serpiente plano"] = {
1277818,
1306508,
},
["Indumentaria: Armadura refinada de buscapresas"] = {
1277891,
},
["Indumentaria: Armadura elegante de buscapresas"] = {
1277892,
},
["Indumentaria: Armadura tosca de buscapresas"] = {
1277893,
},
["Indumentaria: Armadura pulida de buscapresas"] = {
1277894,
},
["Añadir farol colgante de taberna corto"] = {
1277985,
},
["Añadir macizo vegetal grande de la Marisma Colmisal"] = {
1277986,
},
["Añadir macizo vegetal grande de cactus del Ventajo"] = {
1277987,
},
["Añadir macizo vegetal grande de flores del Ventajo"] = {
1277988,
},
["Añadir macizo vegetal grande del Botín de Tótem de Runa"] = {
1277989,
},
["Añadir macizo vegetal grande de las Tierras Altas de Espinarrisco"] = {
1277990,
},
["Añadir macizo vegetal grande de las Orillas Periféricas"] = {
1277991,
},
["Añadir macizo vegetal grande del Punto de la Fundadora"] = {
1277994,
},
["Añadir macizo vegetal grande de la Cuenca Bosquebruma"] = {
1277995,
},
["Añadir macizo vegetal grande de Robles Dorados"] = {
1277996,
},
["Añadir macizo vegetal grande de la Cresta Cofiapétrea"] = {
1277997,
},
["Añadir esquina de camino de adoquines de granito"] = {
1277998,
},
["Añadir arco de camino de adoquines de granito"] = {
1277999,
},
["Añadir farol colgante de taberna"] = {
1278013,
},
["Añadir farol colgante de taberna largo"] = {
1278014,
},
["Añadir altar de los Shul'ka"] = {
1278045,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Crate02_Open.M2"] = {
1278050,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Rug03.M2"] = {
1278051,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Zandalari_Mask_01.M2"] = {
1278082,
},
["Método de viaje abundante de Dundun"] = {
1278093,
},
["Lanzar aperitivos espectrales"] = {
1278220,
},
["Añadir camino largo de adoquines de granito"] = {
1278237,
},
["Añadir camino de adoquines de granito"] = {
1278238,
},
["Añadir trofeo resplandeciente de vencedor de Marcha a Quel'Danas"] = {
1278755,
},
["Añadir trofeo resplandeciente de vencedor de la Falla Onírica"] = {
1278756,
},
["Añadir trofeo resplandeciente de vencedor de la Aguja del Vacío"] = {
1278757,
},
["Indumentaria: Vestimentas de buzo profundo"] = {
1278883,
},
["Indumentaria: Vestiduras abundantes"] = {
1278884,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["Desfile de Lunargenta copioso"] = {
1278895,
},
["Festín floreciente copioso"] = {
1278909,
},
["Mezcla quel'dorei copiosa"] = {
1278915,
},
["Celebración de Harandar copiosa"] = {
1278929,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Añadir ojo de Acherus"] = {
1278997,
},
["Añadir expositor de cirios del crisol"] = {
1278998,
},
["Añadir muñeco de entrenamiento Amani"] = {
1278999,
},
["Mono de alquimia thalassiano"] = {
1279123,
},
["Gorro de chef thalassiano"] = {
1279124,
},
["Toca de encantador thalassiano"] = {
1279125,
},
["Capucha de herborista thalassiano"] = {
1279128,
},
["Hilos de sastre thalassiano"] = {
1279129,
},
["[DNT] Hookshot"] = {
1279217,
},
["Añadir estufa élfica ornamental"] = {
1279319,
},
["Centinela de forja de piedra"] = {
1279352,
},
["Añadir candelabro de llamazul Amani"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Añadir mesa cósmica ornamental"] = {
1279376,
},
["Añadir parrilla de hoguera del Ventajo"] = {
1279377,
},
["Añadir fardo de heno del Punto de la Fundadora"] = {
1279378,
},
["Añadir linterna de luz de vela de hierro"] = {
1279396,
},
["Alimentar al Vacío"] = {
1279511,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Añadir pozo de agua élfico elegante"] = {
1279661,
},
["Añadir establo de jardín exuberante"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Añadir vela popular purificada"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Añadir tótem territorial Amani"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Añadir saco de dormir de los elfos del Vacío abierto"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Añadir cerca dorada de explorador luminoso"] = {
1279674,
},
["Hidratando"] = {
1280336,
},
["KC: Scroll Collected (DNT)"] = {
1279808,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_Spear01.m2"] = {
1279815,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_Barracks_WoodBenchSmall.M2"] = {
1279816,
},
["Cataplasma desintoxicante"] = {
1279975,
},
["Pegamento para llave de arca"] = {
1280020,
},
["Pergamino trol de giro arcoíris"] = {
1280169,
},
["Añadir espejo élfico purificado"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["Añadir estandarte los Cinco Albores"] = {
1280311,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Añadir monolito ritual de Ula'tek"] = {
1280314,
},
["Añadir enfoque de erudita ponzoñosa"] = {
1280315,
},
["Test Item [DNT] - Apply Poison - DISPEL TYPE"] = {
1280385,
},
["Test Item [DNT] - If X is poisoned"] = {
1280395,
},
["Test Item [DNT] - While X is poisoned"] = {
1280398,
},
["Test Item [DNT] - When X is poisoned - DISPEL TYPE and Label Script"] = {
1280402,
},
["Test Item [DNT] - Apply Poison - Label"] = {
1280403,
},
["Test Item [DNT] - Dispelling a poison from X - DISPEL TYPE"] = {
1280416,
},
["Test Item [DNT] - Dispelling a poison from X - Label"] = {
1280417,
},
["Test Item [DNT] - When X has poison dispelled"] = {
1280421,
},
["Proyector gnomático"] = {
1280448,
},
["Aprender Buscar madera"] = {
1280456,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain02.M2"] = {
1280493,
},
["Añadir vela kaldorei purificada"] = {
1280494,
},
["Jarra de taberna"] = {
1280595,
},
["Taza sencilla"] = {
1280627,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Barniz galáctico de conquistador"] = {
1280759,
},
["Laca galáctica de conquistador"] = {
1280764,
},
["Añadir hebras de heno sueltas"] = {
1280848,
},
["Cáliz sofisticado"] = {
1280849,
},
["Pichel pesado"] = {
1280850,
},
["Bandeja de bambú"] = {
1280851,
},
["Queso decorativo"] = {
1280855,
},
["Escrito de historiador"] = {
1280865,
},
["Añadir trofeo argénteo de vencedor de la Falla Onírica"] = {
1280916,
},
["Añadir trofeo argénteo de vencedor de Marcha a Quel'Danas"] = {
1280917,
},
["Bendición de vigor"] = {
1280923,
1280924,
1280925,
},
["Manual de entrenamiento de los Caballeros de sangre"] = {
1280929,
},
["Tratado de escudero de la Mano de Plata"] = {
1280930,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
},
["Jarra imperial"] = {
1280950,
},
["Taza tosca"] = {
1281013,
},
["Prole de aladía"] = {
1281048,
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
["Pichel de beber"] = {
1281320,
},
["Añadir hebras de heno dispersas"] = {
1281321,
},
["Añadir hebras de heno ventosas"] = {
1281322,
},
["Añadir hebras de heno pisoteadas"] = {
1281323,
},
["Añadir farol del Punto de la Fundadora con soporte"] = {
1281324,
},
["Añadir farol de taberna montado"] = {
1281325,
},
["Receptáculo oxidado"] = {
1281328,
},
["Adorno ilusorio conjurado: Luz floreciente"] = {
1281332,
},
["Adorno ilusorio conjurado: Abrazo de la Naturaleza"] = {
1281333,
},
["Adorno ilusorio conjurado: Tocado por el Vacío"] = {
1281334,
},
["Códice sin fin de Luz floreciente"] = {
1281342,
},
["Códice sin fin de Gracia de la Naturaleza"] = {
1281348,
},
["Códice sin fin del tocado por el Vacío"] = {
1281349,
},
["Añadir códice sin fin de Luz floreciente"] = {
1281355,
},
["Añadir códice sin fin de Gracia de la Naturaleza"] = {
1281356,
},
["Añadir códice sin fin del tocado por el Vacío"] = {
1281357,
},
["Añadir trofeo argénteo de vencedor de la Aguja del Vacío"] = {
1281392,
},
["Vaso para sorbos"] = {
1281452,
},
["Ceñiduras de luz del Vacío"] = {
1281581,
},
["Tabla de quesos"] = {
1281667,
},
["Baliza encendida"] = {
1281673,
1281674,
},
["Ceniza de Jan'alai"] = {
1281691,
},
["Rosquilla horneada en exceso"] = {
1281702,
},
["Banco animado"] = {
1282018,
},
["Collar de Fulgencio"] = {
1282029,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["Destrero ferroso gilneano"] = {
1282268,
},
["Rocín de viajero de Molino Ámbar"] = {
1282274,
},
["Rocín de rebelde de Piroleña"] = {
1282275,
},
["Rocín de leal gilneano"] = {
1282276,
},
["Estudio"] = {
1282284,
1282300,
1282301,
1282302,
1282303,
1282304,
1282305,
1282306,
1282307,
1282308,
1282309,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Indumentaria: Conjunto urbano de leal gilneano"] = {
1282420,
},
["Indumentaria: Conjunto urbano de leal de Piedra Ígnea"] = {
1282421,
},
["Indumentaria: Conjunto urbano de rebelde de Piroleña"] = {
1282424,
},
["Indumentaria: Atuendo de viajero de Molino Ámbar"] = {
1282426,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Trellis02.M2"] = {
1282432,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallRack02.M2"] = {
1282433,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Summon"] = {
1282444,
},
["Añadir lámpara estilo Tiffin sin'dorei"] = {
1282449,
},
["Baburbóreo de espalda floreciente"] = {
1282450,
},
["Baburbóreo de espalda de ámbar"] = {
1282453,
},
["Abremochas de núcleo eterno"] = {
1282455,
},
["PIUM x3"] = {
1282456,
},
["Rifle de competidor thalassiano"] = {
1282457,
},
["Abeja aniquiladora"] = {
1282471,
},
["Piedra de grava"] = {
1282581,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Añadir alfombra de jardín exuberante"] = {
1282788,
},
["Pergamino de reflexión"] = {
1282789,
},
["Akiki"] = {
1282832,
},
["Resguardo de polvo de Aln fugaz"] = {
1282888,
},
["Halcón zancudo corrompido por el Vacío"] = {
1282936,
},
["Lanzar glándula de descargatripa"] = {
1282990,
},
["Indumentaria: Guardia azul de caminasol"] = {
1283002,
},
["Descarga de maleficio"] = {
1283079,
},
["Zan"] = {
1283105,
},
["Fragmento de Luz fragmentado"] = {
1283377,
},
["Reliquia de cripta desconcertante"] = {
1283380,
},
["Indumentaria: Atuendo de batalla pintado de Correocaso"] = {
1283382,
},
["Corredores arcoíris"] = {
1283386,
},
["Blindaje de pango"] = {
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
["Añadir diván de los Manantiales del Peñascal"] = {
1283501,
},
["Bálsamo de saptor"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Indumentaria: Atuendo de batalla pintado de Portasol"] = {
1283515,
},
["Indumentaria: Atuendo de batalla pintado de Cazador del Alba"] = {
1283673,
},
["Pergamino de búsqueda"] = {
1283790,
},
["Alazoth buscaoscuridades"] = {
1283837,
},
["Alazoth buscaprofundidades"] = {
1283838,
},
["[PH] Giant Eagle Sunwalker Mount Blue"] = {
1283906,
},
["Roc de sol pintado por el ocaso"] = {
1283908,
},
["Roc de sol pintado por las llamas"] = {
1283910,
},
["[PH] Giant Eagle Sunwalker Mount White"] = {
1283911,
},
["Indumentaria: Tótem azul de caminasol"] = {
1283969,
},
["Indumentaria: Tótem oscuro de caminasol"] = {
1283980,
},
["Indumentaria: Tótem dorado de caminasol"] = {
1283985,
},
["Indumentaria: Tótem blanco de caminasol"] = {
1283986,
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
["Añadir lámpara élfica purificada"] = {
1284117,
},
["Teñido por el Vacío"] = {
1284260,
},
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
},
["Arsenal: armas de rompedracos"] = {
1284566,
},
["Arsenal: armas de florinferno"] = {
1284569,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["Cataclismo cenizo dorado"] = {
1284640,
},
["Lobo de montar combado de sha"] = {
1284679,
},
["Micelio de señor de las esporas"] = {
1284696,
},
["Zarpahollín"] = {
1284800,
},
["Planeaesporas luminoso"] = {
1284973,
},
["Combinar esporadillos deliciosos"] = {
1284976,
},
["Caracol espinoso puntiagudo"] = {
1284999,
},
["Añadir aguja ritual de la Devoración"] = {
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
["Añadir expositor \"No se permiten armas\" del camarero Bob"] = {
1285118,
},
["Aro floreciente de clamaesporas"] = {
1285138,
},
["Esporazón de Pudrelodo"] = {
1285139,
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
["Velo de domanaar"] = {
1294419,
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
["Añadir cesta de merienda auspiciosa"] = {
1285734,
},
["Añadir expositor de alimentos auspicioso"] = {
1285735,
},
["Cámara Pinomática"] = {
1285766,
},
["Añadir olla tapada sin'dorei"] = {
1285829,
},
["Añadir olla abierta sin'dorei"] = {
1285830,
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
["Búho combado de sha"] = {
1285897,
},
["Sorpresa de la caja de botín dorada de Landro"] = {
1286271,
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
["Fondoncillo"] = {
1286634,
},
["Manalino sobrecargado"] = {
1287339,
},
["Bocadragón tocado por el Vacío"] = {
1287357,
},
["Lince corrompido por el Vacío"] = {
1287359,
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
["Agarre de gancho de luz"] = {
1287466,
},
["Mini Kruul"] = {
1287493,
},
["Furiostraza"] = {
1287534,
},
["Parásito envenenado"] = {
1287537,
},
["Indumentaria: Atuendo ornamentado de sire"] = {
1287542,
},
["Palo de pantano con nudos"] = {
1287583,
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
["Lagartito otoñal"] = {
1287603,
},
["Cría de dracohalcón rescatada"] = {
1287849,
},
["Alevín de rompementes imbuido de Vacío"] = {
1287856,
},
["Desterrar Crepúsculo"] = {
1287974,
},
["Descifrando espíritu"] = {
1288068,
},
["Forro de piel de serpiente"] = {
1288335,
1296550,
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
["Indumentaria: Tejido de pétalos soleado"] = {
1288433,
},
["Indumentaria: Tejido de pétalos escarlata"] = {
1288438,
},
["Indumentaria: Tejido de pétalos rosáceo"] = {
1288441,
},
["Indumentaria: Tejido de pétalos azur"] = {
1288444,
},
["Artefacto robado"] = {
1288723,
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
["Añadir relicario serpentino abierto"] = {
1288745,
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
["Monóculo presurizado"] = {
1288771,
},
["Ascualín"] = {
1288774,
},
["Añadir obelisco Crepuscular"] = {
1288843,
},
["Combinar astilla del Vacío galáctica"] = {
1288884,
},
["Matriz del Vacío galáctica"] = {
1288889,
},
["Añadir nidada de Ula'tek"] = {
1288966,
},
["Formar llave"] = {
1289036,
},
["[DNT] Major Attack Completed Aura"] = {
1289083,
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
["Añadir huevo de Ula'tek"] = {
1289113,
},
["Añadir nidada de Ula'tek destruida"] = {
1289118,
},
["Don de Ula'tek"] = {
1291581,
},
["Añadir afijo de piedra angular: Guía de Lindormi"] = {
1289155,
},
["Recompensa de guardián de la Luz"] = {
1289221,
},
["Remanente de Hakkar"] = {
1289281,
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
["Estridador espantoso del sire"] = {
1289296,
},
["Título: Voluntario"] = {
1289351,
},
["Título: Ciudadano Solidario"] = {
1289357,
},
["Añadir accesorio de hogar: Base de casa del árbol de jardín exuberante"] = {
1289358,
},
["Añadir accesorio de hogar: Puerta de casa del árbol de jardín exuberante"] = {
1291538,
},
["Añadir accesorio de hogar: Tejado de casa del árbol de jardín exuberante"] = {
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
["Título: Modelo Atemporal"] = {
1289370,
},
["Título: Hermano Mayor"] = {
1289371,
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
["Botín de los rituales"] = {
1289518,
1289829,
1289830,
1289831,
1289832,
1289833,
},
["Añadir tentáculo venenoso"] = {
1289634,
},
["Añadir barricada de vilmarca rezumante"] = {
1289635,
},
["Jardín"] = {
1289667,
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
["Añadir escrito de reyes"] = {
1289826,
},
["Lamento de Velen"] = {
1290000,
},
["Tintinear"] = {
1290269,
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
["Añadir casa del árbol de jardín exuberante"] = {
1290352,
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
["Runa vantus: Mareas"] = {
1290561,
1303164,
1303166,
},
["Esterilla para siestas"] = {
1290644,
},
["Indumentaria: Atuendo de dragón azur de Varian"] = {
1290952,
},
["Estandarte ilustre de campeón umbrío"] = {
1290957,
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
["Arnés de lince con cuerda"] = {
1291046,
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
["Panda primaveral"] = {
1291315,
},
["Vagapolilla parpadeo solar"] = {
1291367,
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
["Alma corrosiva"] = {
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
},
["Fauces de ofidio"] = {
1291580,
},
["Alteración corrosiva"] = {
1291585,
},
["Prole de hipogrifo combado de sha"] = {
1291667,
},
["Aleación odiosa"] = {
1291682,
},
["Piedra ritual de cazador"] = {
1291683,
1297382,
},
["Ojo de culebra enroscada"] = {
1291687,
1297384,
},
["Amolita pulida"] = {
1291690,
1296982,
},
["Colmillo adornado"] = {
1291691,
1296870,
},
["Encantar arma - Ritual del hash'ey"] = {
1291694,
},
["Ojo corrosivo"] = {
1291701,
},
["Escama corrosiva"] = {
1291702,
},
["Ala corrosiva"] = {
1291705,
},
["Yugo viperino"] = {
1291723,
},
["Nube mefítica"] = {
1291724,
},
["Mirada de gorgoneion"] = {
1291725,
},
["Añadir escritorio flotante de los elfos del Vacío"] = {
1291783,
},
["Añadir papiro rúnico"] = {
1291799,
},
["Añadir tintero del Vacío"] = {
1291804,
},
["Añadir vela de llama del Vacío"] = {
1291871,
},
["Añadir escritorio de escriba de los elfos del Vacío"] = {
1291875,
},
["Recipiente ritual de volutador de almas"] = {
1291885,
1291894,
},
["Corazón corrosivo"] = {
1292056,
},
["Núcleo hirviente de guardián"] = {
1292065,
},
["Vial de limonada intrépida"] = {
1292077,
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
["Cohete extremo de Aguasnegras"] = {
1292102,
},
["Cola corrosiva"] = {
1292114,
},
["Plumaje lítico"] = {
1292159,
},
["Pústula corrosiva"] = {
1292230,
},
["Ciclo de uróboros"] = {
1292247,
},
["Recoger orbe de ánima condensada"] = {
1292255,
},
["Bolsa sin fondo de Gebbo"] = {
1292291,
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
["Vagapolilla erupción solar"] = {
1292356,
},
["Indumentaria: Munición de lanzador"] = {
1292477,
},
["[DNT] Template - Studying"] = {
1292586,
},
["Espíritu de Tok'jara"] = {
1292668,
},
["Concha antiveneno"] = {
1292846,
},
["Invocar alaespíritu"] = {
1292852,
},
["Lluvia de sssacrificios de Ula'tek"] = {
1293322,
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
["Oscur'atath"] = {
1293301,
},
["Nudo de sierpes temblorosas"] = {
1293304,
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
},
["Conej'ath"] = {
1293456,
},
["Ka'bubb"] = {
1293499,
},
["[DNT] Fused Vitality"] = {
1293502,
},
["[DNT] Spawn Event"] = {
1293570,
},
["Agua purificadora de Shaja"] = {
1293937,
},
["Caja de botín de sha"] = {
1294060,
},
["Resguardo de veneno"] = {
1294093,
},
["Vástago del Nexo"] = {
1294114,
},
["Arañuelo cantaespina"] = {
1294115,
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
["Cangrejo emperador"] = {
1294141,
},
["Cachorro de Kun-Lai"] = {
1294162,
},
["Elixir serenador"] = {
1294170,
},
["Chispa de las mareas"] = {
1294209,
},
["Mota de investigación del Omnium"] = {
1294322,
},
["Injerto de médula quiral"] = {
1294323,
},
["Óculo buscapulsos"] = {
1294326,
},
["Silbato óseo de ofidio"] = {
1296883,
1306743,
},
["Veneno desgarraespíritu"] = {
1297051,
1297145,
},
["Efigie de fiel de Ula'tek"] = {
1294329,
},
["Transfusión toxiferoz"] = {
1294333,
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
["Surcaestrellas de vaciomante"] = {
1294648,
},
["Ensamblaje nulo Forjabisal"] = {
1294663,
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
["Viento inquebrantable del rey"] = {
1294744,
1295275,
},
["Maldición de la herida"] = {
1294746,
1294747,
},
["Águila ratonera de las Tierras Inhóspitas"] = {
1294767,
},
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
},
["Erradicador de infestaciones de Ruma"] = {
1294901,
},
["Piedra marina de clamaolas"] = {
1295058,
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
["Vial abyecto de veneno volátil"] = {
1295179,
},
["Añadir tumbona costera"] = {
1295210,
},
["Colmillo de malicia umbría"] = {
1295219,
},
["Venda etérea"] = {
1295239,
},
["Vapor inyectado de escarcha"] = {
1295333,
},
["Vapor de devoravacíos"] = {
1295336,
},
["Vapor de esporas fúngicas"] = {
1295335,
},
["Vapor rompeataduras"] = {
1295332,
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
["Proyector de barrera de maná"] = {
1295337,
},
["Amplificador de ola de choque"] = {
1295338,
},
["Resguardo de conchas de contramaestre"] = {
1295323,
1295328,
},
["Enjambre de engullidores torrencial"] = {
1295423,
},
["Estrella marina dorada"] = {
1295425,
},
["Motor de engranajes Mk XII"] = {
1295443,
},
["Sangrevil resistente"] = {
1295445,
},
["Aguijón de kláxido de escarcha"] = {
1295447,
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
["Rencor sanguino de Vashnik"] = {
1295553,
},
["Ferocidad de Sszorak"] = {
1295617,
1307356,
},
["Perla de regocijo"] = {
1295623,
},
["Ídolo del nexo aullante"] = {
1295643,
},
["Correteador aqir"] = {
1295644,
},
["Alatracador aqir"] = {
1295663,
},
["Antídoto sobrenatural"] = {
1295775,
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
["Glándula infinita de Vexhul"] = {
1295832,
1295833,
},
["Añadir glorieta tiki costera"] = {
1295867,
},
["Añadir fosa de fuego costera"] = {
1295878,
},
["Ídolo de fatalidad de señor aojador"] = {
1295884,
},
["Fatalidad de señor aojador"] = {
1295885,
},
["Resguardo multiusos de Tokka"] = {
1295922,
1305149,
},
["Elemental de veneno"] = {
1295938,
},
["Maldición de los aqir"] = {
1296034,
},
["Ilusión: Voluta de veneno"] = {
1296158,
},
["Libro de cuentos de Vínculo de las Sombras"] = {
1296315,
},
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["Plato de pez globo"] = {
1296418,
},
["Pinchos agridulces"] = {
1296419,
},
["Salpicadura ponzoñosa falsa"] = {
1296429,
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
["Añadir Meloditrón 6000"] = {
1296531,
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
["Ritmo sostenido"] = {
1296624,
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
["Jabalí de flor de Luz sañoso"] = {
1296670,
1296672,
},
["Escoba de mechabruja otoñal"] = {
1296724,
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
["Tanque triturador de gran fiabilidad"] = {
1296756,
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
["Canalizadora pulida de madera de Luz"] = {
1296874,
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
["Añadir aplique de volutador de almas"] = {
1297066,
},
["Añadir caldero de Ula'tek"] = {
1297069,
},
["Retuertillo corrosivo"] = {
1297094,
},
["Colmillo de veneno volátil"] = {
1297098,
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
["Heladus Maximus"] = {
1297417,
},
["Silento"] = {
1297418,
},
["Engullidor torturado"] = {
1297427,
},
["R0CKY"] = {
1297523,
1297585,
},
["DU5TY"] = {
1297638,
},
["4ND4N D-00"] = {
1297647,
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
["Guardaprismas de cazapresas"] = {
1297702,
},
["Rompefallas de cazapresas"] = {
1297704,
},
["Vinculajoyas de miasma"] = {
1309820,
},
["Corazón voraz de Ula'tek"] = {
1297760,
1297761,
},
["Caldera viviente Aterracorazón"] = {
1297808,
},
["Fuente de ira venenosa"] = {
1297908,
1297911,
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
["Invocar Profundibot 8002"] = {
1298054,
},
["Jan'thrazet, el Colmillo del Alma"] = {
1298085,
},
["Victoria corrosiva"] = {
1298433,
},
["Roc pintado del Festival del Sol"] = {
1298439,
},
["Indumentaria: Tótems de llamas del Festival del Sol"] = {
1298441,
},
["Añadir simulacro del Omnium del Caminante del Sol"] = {
1298527,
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
["Emético de Dezi"] = {
1298659,
},
["Aplastaalmas corroído"] = {
1298808,
},
["[DNT] Delete Item"] = {
1298918,
},
["Estante de trofeos de cazapresas"] = {
1299034,
},
["Añadir Pepe"] = {
1299046,
},
["Colmillo de veneno vibrante"] = {
1299089,
},
["Añadir cuadra otoñal de Páramos de Poniente"] = {
1299150,
},
["Añadir cuadra primaveral de Páramos de Poniente"] = {
1299151,
},
["¡Mata por mí!"] = {
1299193,
},
["Snek'zali"] = {
1299255,
},
["Añadir cocina de Ventormenta"] = {
1299265,
},
["Colocar pelota"] = {
1299336,
},
["Tabardo de la Alianza temporal"] = {
1299384,
},
["Tabardo de la Horda temporal"] = {
1299385,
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
["Arsenal: armamento forjado por la Luz"] = {
1299505,
},
["Baliza de hogar velada por la Luz"] = {
1299513,
},
["Baliza de regreso velada por la Luz"] = {
1299515,
1299516,
1299517,
},
["Lector de runas velado por la Luz"] = {
1299518,
},
["Matriz de rastreo de tecnomántico"] = {
1299519,
},
["Añadir consola forjada por la Luz de gran artificiero"] = {
1299662,
},
["Añadir rompedor de asedio forjado por la Luz sin poder"] = {
1299665,
},
["Añadir vela de adoración Amani"] = {
1299718,
},
["Añadir velas de ritual Amani"] = {
1299720,
},
["Ilusión: Lirio solar estival"] = {
1299923,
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
["Bebida alcohólica sin alcohol"] = {
1300021,
},
["Añadir barricada de Maruukai ancha"] = {
1300051,
},
["Pergamino de aliento profundo"] = {
1300058,
},
["Pergamino de pez vela"] = {
1300069,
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
["Pergamino de recuerdo salado"] = {
1300536,
1300538,
1300540,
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
["Indumentaria: Atuendo del fénix albafuego"] = {
1300978,
},
["Recoger posadero del fénix albafuego"] = {
1300983,
},
["Aliento de ruina"] = {
1301074,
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
["Arsenal: armamentos de los loa"] = {
1301243,
},
["Enjambrista corrupto"] = {
1301331,
},
["Alafilada aqir"] = {
1301393,
},
["Ídolo de Ula'tek"] = {
1301489,
},
["Añadir nido de ave acogedor"] = {
1301617,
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
["Cenizas umbrías"] = {
1301775,
},
["Alazarza ululante"] = {
1301817,
},
["Aprender libro"] = {
1301850,
},
["Familiar embrujador"] = {
1301935,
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
["Añadir expositor de armas vilmarca"] = {
1302004,
},
["Familiar del archimago"] = {
1302008,
},
["Miauxxramas"] = {
1302084,
},
["Miau'Thuzad"] = {
1302088,
},
["Miaukahen"] = {
1302094,
},
["Miaubisath"] = {
1302095,
},
["Añadir relicario serpentino sellado"] = {
1302103,
},
["Vela hechizada"] = {
1302216,
},
["Bálsamo de moscas"] = {
1302221,
},
["Mucosidad virulenta"] = {
1302577,
},
["Veneno maldito"] = {
1302580,
},
["Géiser de miasma"] = {
1302600,
},
["Plaga de corrosión"] = {
1302602,
},
["Cebo de cabeza de serpiente de Ula'tek"] = {
1302819,
1302820,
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
["Espada maldita de Jaktu"] = {
1303056,
},
["Contrato: Fuerzas de Zul'jarra"] = {
1303144,
1303146,
1303151,
},
["Máscara Amani antigua"] = {
1303320,
},
["Añadir espada de juguete de Arathor"] = {
1303363,
},
["Añadir velas colgantes de kóbold"] = {
1303370,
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
["Mudar piel"] = {
1303586,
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
["Pez de tres ojos"] = {
1303722,
},
["Pato de relojería clásico"] = {
1304105,
},
["Pato de relojería acuático"] = {
1304106,
},
["Arsenal: Armamento perdido de buscapresas"] = {
1304280,
},
["Añadir ataúd de auxiliar real"] = {
1304312,
},
["Arsenal: armamento perdido de cazapresas"] = {
1304394,
},
["Atrayendo a Colmillañublo"] = {
1304469,
},
["Remanente de voluta de almas"] = {
1304581,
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
["Adorno inquietante"] = {
1304752,
},
["Llamar al pez de tres ojos"] = {
1304786,
},
["Estrella dorada enganchable"] = {
1305146,
},
["R0CKY portátil"] = {
1305148,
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
["Indumentaria: Atuendo de asesino de Ravenholdt"] = {
1305221,
},
["Indumentaria: Atuendo de asesino Sombraespina"] = {
1305229,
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
["Arsenal: armas de belicista venenoso"] = {
1305272,
},
["Brincador"] = {
1305392,
},
["Añadir blandón Crepuscular"] = {
1305401,
},
["Añadir farol colgante de la Cervecería del Trueno"] = {
1305414,
},
["Añadir jarra dracthyr purificada"] = {
1305431,
},
["Añadir taza goblin purificada"] = {
1305436,
},
["Grrloc gigante"] = {
1305612,
},
["Colección: máscara mogu"] = {
1305708,
},
["Colección: máscara de bruja"] = {
1305719,
},
["Colección: máscara de tol'vir"] = {
1305740,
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
1305830,
1305837,
1305838,
},
["Añadir criadero de huevos siseantes"] = {
1305879,
},
["Recuerdo olvidado"] = {
1305951,
},
["Indumentaria: Indumentaria de mechabruja invernal"] = {
1305953,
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
["Indumentaria: Indumentaria de mechabruja escarlata"] = {
1306013,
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
["Colmiculebra"] = {
1306197,
},
["Añadir pilar del altar acolmillado"] = {
1306276,
},
["Indumentaria: Vestiduras de dracohalcón maldito por el veneno"] = {
1306321,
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
["Añadir pergamino tortoliano perdido"] = {
1306457,
},
["Añadir pino de Zul'Aman"] = {
1306493,
},
["Añadir expositor de maestro de forja Amani"] = {
1306559,
},
["Añadir ganchomóvil Amani enrollado"] = {
1306566,
},
["Añadir lámpara de campo de eterluminiscencia"] = {
1306570,
},
["Añadir lapislázuli Amani penetrante"] = {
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
1306587,
},
["Añadir Moby montado"] = {
1306589,
},
["Añadir sábanas enrolladas"] = {
1306511,
},
["Añadir bolsa con cuerdas tortoliana"] = {
1306595,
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
["Combinar fragmentos de máscara trol de maleficios"] = {
1306733,
},
["Añadir mural \"Invocación de Ula'tek\""] = {
1306738,
},
["Añadir taza de té k'areshi"] = {
1306767,
},
["Añadir cáliz de piedra draenei"] = {
1306771,
},
["Añadir mural \"Ira de la encadenada\""] = {
1306832,
},
["Añadir mural \"El despertar del hambre\""] = {
1306839,
},
["Poción de regreso venenoso"] = {
1307435,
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
["Piedraveneno insidiosa"] = {
1307442,
},
["Campana con plumas"] = {
1307581,
1307582,
},
["Añadir trofeo de cazador aqir"] = {
1307620,
},
["Purificador latente"] = {
1307640,
1307641,
},
["Funda para hacha afilada"] = {
1307781,
},
["Citronín"] = {
1307843,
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
1307923,
},
["Libro de cuentos"] = {
1307925,
},
["Celeridad maldita por el veneno"] = {
1307928,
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
["Esquirla de fragmento de las Sombras"] = {
1308559,
},
["Poción de no-muerte líquida"] = {
1308593,
},
["Distintivo maldito de los Volutadores de Almas"] = {
1308693,
},
["Coles fantasmales"] = {
1308717,
},
["Cerveza del más allá"] = {
1308734,
},
["Cebo inquietante"] = {
1308829,
1310061,
},
["Faltriquera corroída de inframonedas de explorador de profundidades"] = {
1308957,
},
["Añadir vela de color peculiar"] = {
1309097,
},
["Engarce de joyero venenoso"] = {
1309139,
},
["Coleguilla"] = {
1309175,
},
["Risilla de calavera"] = {
1309188,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Book_Troll_03.M2"] = {
1309301,
},
["Escoba de mechabruja invernal"] = {
1309340,
},
["Fragmento de escudo de portador de la Luz"] = {
1309434,
1309441,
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
["Mochila de blasones de bruma de héroe ligada a la banda guerrera"] = {
1309600,
},
["Mochila de blasones de bruma de veterano ligada a la banda guerrera"] = {
1309609,
},
["Añadir mural \"Mirada maldita de Ula'tek\""] = {
1309657,
},
["Añadir barricada de defensor venenosa"] = {
1309683,
},
["Justicia de la Luz"] = {
1309762,
},
["Victoria bendecida"] = {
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
["Rito de la llama de Jan'alai"] = {
1309844,
},
["Sigilo del eclipse inminente"] = {
1309868,
},
["Añadir recuerdos cautivadores del mar"] = {
1309929,
},
["Añadir estuche de pergaminos tortoliano protegido"] = {
1309942,
},
["Añadir primer borrador de buscador"] = {
1309948,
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
["Piedra de hogar de la colmena"] = {
1310234,
},
["Hoja de fénix luminiscente"] = {
1310252,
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
["Barniz venenoso de conquistador"] = {
1310575,
},
["Laca venenosa de conquistador"] = {
1310578,
},
["Arsenal: armas de los siete del equipo de exploración"] = {
1310620,
},
["Piedra de hogar de madera maldita"] = {
1310840,
},
["Añadir tomo de Uldaman antiguo"] = {
1311069,
},
["Añadir estatua de Uldaman rota"] = {
1311071,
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
["Collect a Bunch of Rooms"] = {
1311707,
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
["Añadir pergamino de pared ritual ominoso"] = {
1311878,
},
["Piedra de hogar de tejesombras"] = {
1311934,
},
["Añadir alijo corrosivo"] = {
1311944,
},
["Añadir Historia del primer jefe de guerra"] = {
1311970,
},
["Añadir atrapasueños imbuido de ánima"] = {
1312186,
},
["Añadir pilón forjado por la Luz escudado"] = {
1312254,
},
["Añadir holoescudo forjado por la Luz decorativo"] = {
1312748,
},
["Añadir vela sencilla de Halloween"] = {
1312906,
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
["Añadir sombrero de bruja con hebilla"] = {
1312990,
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
["Añadir efigie Aterracorazón amenazante"] = {
1313216,
},
["Triturador tallado en piedra"] = {
1313280,
},
["Saltasueños otoñal"] = {
1313284,
},
["Vigía del bosque Zarpa Sombría"] = {
1313363,
},
["Añadir Pepe espantapájaros"] = {
1313383,
},
["Añadir cabeza del Jinete decapitado horrorosa"] = {
1313385,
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
["Puñado de golosinas"] = {
1313454,
},
["Añadir seta de ánima de las sílfides"] = {
1313595,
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
["Añadir fachada de cuadra otoñal de los Páramos de Poniente"] = {
1313651,
},
["Añadir fachada de cuadra primaveral de los Páramos de Poniente"] = {
1313655,
},
["Añadir ventana nocturna antigua de Arroyo de la Luna"] = {
1313663,
},
["Zancudo fúngico portaesporas"] = {
1313788,
},
["J'imothy"] = {
1313813,
},
["Presteza de Akil'zon"] = {
1313862,
},
["Ferocidad de Nalorakk"] = {
1313875,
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
["Añadir farol de muro de ánima de las sílfides"] = {
1314361,
},
["Sudario de Halazzi"] = {
1314367,
},
["Golpes de halcón"] = {
1314402,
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
["Indumentaria: Atuendo legendario de Rexxar"] = {
1314712,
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
["Armamento loa"] = {
1314756,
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
["Indumentaria: Apariencia de la criatura caminante del hielo"] = {
1314839,
},
["Indumentaria: Apariencia de la criatura de ascuas"] = {
1314840,
},
["Indumentaria: Apariencia de la criatura aparecido de la escarcha"] = {
1314841,
},
["Manifestación maldita"] = {
1315041,
},
["Pielférrea osuna"] = {
1315082,
},
["Ojo de lince"] = {
1315084,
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
["Tratado de la matriarca"] = {
1315208,
},
["Alas de la matriarca"] = {
1315209,
},
["Añadir suelo del bosque del Vergel Eterno"] = {
1315337,
},
["Zyg'ee"] = {
1315373,
},
["Cubo de manzanas de Halloween"] = {
1315433,
},
["Sombrero de bruja arácnida"] = {
1315440,
},
["Añadir piraña importada misteriosa"] = {
1315492,
},
["Añadir estatua de Orgullo de Ventormenta"] = {
1315529,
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
["Nutrión de peluche muy querido"] = {
1315719,
},
["Nutrióóóón de peluche muy querido"] = {
1315728,
},
["Múrloc de peluche muy querido"] = {
1315766,
},
["Añadir cuadro \"Gnoma Lisa\""] = {
1315776,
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
["Transformación del compañero de Rexxar"] = {
1316093,
},
["Moneda de reabastecimiento de Valdrakken"] = {
1316100,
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
["Añadir charco de lava de obsidiana"] = {
1316298,
},
["Añadir tótem estridente de los Aletaviento"] = {
1316532,
},
["Añadir cirilusiones de Ayada"] = {
1316562,
},
["Añadir poza del juicio de los celadores"] = {
1316572,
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
["Añadir gran araña de luces de Dalaran"] = {
1317203,
},
["Añadir paquete prémium con franqueo pagado"] = {
1317210,
},
["Armamento loa venerado"] = {
1317337,
},
["Añadir runa de fuego vil del clan Sombraluna"] = {
1317453,
},
["Añadir runa de estrella oscura del clan Sombraluna"] = {
1317455,
},
["Añadir poste de luz de la Ciudadela Crepuscular"] = {
1317495,
},
["Añadir círculo de runas de cazador de magos azur"] = {
1317510,
},
["Ascensión maldita por el veneno"] = {
1317582,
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
["Trozo de alma heroico"] = {
1318437,
},
["Recoger mansión embrujada de Mareasombría"] = {
1318594,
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
["Indumentaria: Colección de manto colorido del viajero"] = {
1319448,
},
["Indumentaria: Galería de máscaras de bruja de la espesura maldita"] = {
1319449,
},
["Indumentaria: Sombreros literarios de noble"] = {
1319450,
},
["Llave Amani arcaica"] = {
1319902,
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
["Vale de la Singularidad"] = {
1320729,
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
["Pluma desvanecedora de Kinduru"] = {
1320854,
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
["Lanzar lazo"] = {
1320966,
},
["Colega de nieve pequeñín"] = {
1320982,
},
["Mecacaramelo con propulsión de pino de Hiberrrgl"] = {
1321944,
},
["Añadir ornamento de medianoche"] = {
1322033,
},
["Añadir cama de cabaña acogedora"] = {
1322035,
},
["Añadir jarra de cabaña acogedora"] = {
1322105,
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
["Añadir fila de luces blancas de cabaña acogedora"] = {
1322726,
},
["Añadir fila de luces azules de cabaña acogedora"] = {
1322728,
},
["Markeet del Infinito"] = {
1323203,
},
["Añadir escalera de caracol invertida de madera"] = {
1323264,
},
["Añadir cortina elegante con nudo a la izquierda"] = {
1323279,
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
["Añadir réplica de ancestro de piedra"] = {
1324053,
},
["Añadir estatua de carnero Ammun'ari"] = {
1324065,
},
["Añadir estatua de halcón Rajh'ari"] = {
1324067,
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
["Añadir luz de cera Aterracorazón"] = {
1324706,
},
["Añadir atrapamaleficios Aterracorazón"] = {
1324709,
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
["Añadir caja de regalo negra y dorada"] = {
1324893,
},
["Añadir lazo púrpura para regalo"] = {
1324901,
},
["Añadir muérdago del Festival de Invierno"] = {
1324907,
},
["Indumentaria: kit de cazador Vagayermo"] = {
1325206,
},
["Raptor esquelético reanimado"] = {
1325226,
},
["Poción de barrera"] = {
1326214,
},
["Añadir vela festiva roja"] = {
1326321,
},
["Indumentaria: Chándal en rojo y verde Grinch"] = {
1326630,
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
["Añadir Pepe Plumagrande"] = {
1326956,
},
["Tomo diminuto encantado"] = {
1327156,
},
["Oleada de sabiduría histórica"] = {
1327239,
},
["Añadir madriguera de cabaña helada"] = {
1328437,
},
["Añadir madriguera de cabaña acogedora"] = {
1328439,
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
["Añadir figurilla de Renegado de papel"] = {
1309251,
},
["Añadir figurilla de humano de papel"] = {
1309253,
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
["Palanquín del sire"] = {
1266982,
},
["Indumentaria: Ropa para exteriores de aventurero veterano"] = {
1306128,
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
["Collect Coffer Chomper [DEPRECATED]"] = {
1315800,
},
["Añadir cofre sospechoso"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
