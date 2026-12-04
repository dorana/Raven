local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Ornato de abrasacielos"] = {
413517,
},
["Fuerza de Menethil"] = {
413518,
},
["Arúspice de almas"] = {
413519,
},
["Pastando a medianoche"] = {
413520,
},
["Colmillo de sastrón"] = {
413521,
},
["Llanto de la viuda"] = {
413522,
},
["Hoja de sombra"] = {
413523,
},
["Edicto del cruzado redimido"] = {
413524,
},
["Crear un gancho de agarre"] = {
413666,
},
["Guardar gancho de agarre"] = {
413668,
},
["Fragmento paracausal de senescal"] = {
413711,
418896,
},
["Distribuir equipo"] = {
413724,
},
["Persuasor nerubiano"] = {
413738,
},
["Hoja de poderío profano"] = {
413739,
},
["Hacha de hueso hendido"] = {
413740,
},
["El eructador de la plaga"] = {
413741,
},
["Brazales de venganza"] = {
413742,
},
["Gema de los nerubianos"] = {
413743,
},
["El sueño final"] = {
413744,
},
["Caja torácica de ensamblaje enchapado"] = {
413745,
},
["Hoja del serafín caído"] = {
413746,
},
["Ataduras del alma recolectada"] = {
413747,
},
["Corazón frígido preservado"] = {
413748,
},
["El rostro de la fatalidad"] = {
413749,
},
["Presagista de la muerte"] = {
413750,
},
["Mirada helada de vermis de escarcha"] = {
413751,
},
["Mirada frígida de vermis de escarcha"] = {
413752,
},
["Alba de muerte"] = {
413753,
},
["Vestido necrótico"] = {
413754,
},
["Guanteletes de los implacables"] = {
413755,
},
["Botas de desplazamiento"] = {
413756,
},
["Apuesta de la muerte"] = {
413757,
},
["Cinturón del mentor"] = {
413758,
},
["Servobrazo reemplazado"] = {
413759,
},
["Lenguados perdidos de Lucien"] = {
413761,
},
["Sudario de magia prohibida"] = {
413788,
},
["Grano apestado"] = {
413824,
},
["Pterrordáctilo escarlata"] = {
413825,
},
["Grifo de puerto"] = {
413827,
},
["Revelar pergamino antiguo"] = {
413869,
413906,
},
["Identificar casco"] = {
413876,
},
["Identificar sobrehombros"] = {
413877,
},
["Identificar pechera"] = {
413878,
},
["Identificar brazales"] = {
413879,
},
["Identificar guanteletes"] = {
413880,
},
["Identificar cinturón"] = {
413881,
},
["Identificar leotardos"] = {
413882,
},
["Identificar botas"] = {
413883,
},
["Manto glacial peculiar"] = {
413903,
},
["Extraer esencia perdida en el tiempo"] = {
413920,
},
["Profanar con ropa maldita"] = {
414097,
},
["Profanar con cuero lánguido"] = {
414098,
},
["Profanar con escamas de la plaga"] = {
414099,
},
["Profanar con metal no-muerto"] = {
414100,
},
["Gorro de pensamiento engañoso"] = {
414103,
},
["Purificar casco"] = {
414105,
},
["Purificar sobrehombros"] = {
414106,
},
["Purificar pechera"] = {
414107,
},
["Purificar brazales"] = {
414108,
},
["Purificar guanteletes"] = {
414109,
},
["Purificar cinturón"] = {
414110,
},
["Purificar leotardos"] = {
414111,
},
["Purificar botas"] = {
414112,
},
["Pinzas raizoscuras"] = {
414250,
},
["Lobo de guerra blanco"] = {
414316,
},
["Grifo negro voraz"] = {
414323,
},
["Albatros dedos de oro"] = {
414324,
418938,
},
["Dragón tormenta vil"] = {
414326,
418941,
},
["Sabueso de azufre"] = {
414327,
},
["Gigante perfeccionado"] = {
414328,
418890,
},
["Vencedor de la Plaga"] = {
414334,
},
["Ídolo de Ohn'ahra"] = {
414338,
},
["Rusziona"] = {
414377,
},
["Piedra de vuelo de eco de tormenta"] = {
414380,
},
["Belastrasza"] = {
414428,
},
["Kazulín"] = {
414533,
},
["Metronógrafo de Melly"] = {
414551,
},
["Ropa maldita"] = {
414564,
},
["Cuero lánguido"] = {
414565,
},
["Escamas de la plaga"] = {
414566,
},
["Metal no-muerto"] = {
414567,
},
["Chanclos pateacubos"] = {
414590,
},
["Fragmento paracausal de Sulfuras"] = {
414856,
418894,
},
["Fragmento paracausal de Val'anyr"] = {
414872,
418892,
},
["Fragmento paracausal de Martillo Maldito"] = {
414928,
418898,
},
["Princesa Vorquistrasza"] = {
414934,
},
["Golpes de guerra"] = {
414936,
},
["Adorno ilusorio: Sueños"] = {
414946,
},
["Zhusadormu"] = {
414962,
},
["Fragmento paracausal de Azzinoth"] = {
414968,
418899,
},
["Zalethgos"] = {
414973,
},
["Emblema de ensueño de vástago encantado"] = {
414985,
},
["Enjambrista real"] = {
414986,
},
["Emblema de ensueño de vermis encantado"] = {
414988,
},
["Emblema de ensueño de Aspecto encantado"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Fragmento paracausal de Agonía de Escarcha"] = {
415006,
418897,
},
["Muerte encarnada"] = {
415130,
},
["Gafas de sol doradas periódicas"] = {
415163,
},
["Metronógrafo++ de Melly"] = {
415175,
},
["Ritual de encantador"] = {
415213,
},
["Fragmento paracausal de Aletatrueno, la hoja húmeda del Buscaolas"] = {
415284,
418893,
},
["Vestimentas de ensalmadora de la falla"] = {
415497,
},
["Poción de sanación del caminasueños"] = {
415569,
415628,
},
["Destino encapsulado"] = {
421662,
},
["Destino encapsulado superior"] = {
415613,
},
["Como estaba previsto"] = {
415646,
},
["Poción de sueños fulminantes"] = {
423414,
},
["Armadura ceremonial de Valhalas"] = {
415811,
},
["Camisote de disciplina"] = {
415814,
},
["Prendas del Vivificador"] = {
415823,
},
["Prendas decorosas"] = {
415824,
},
["Regalo del lobo de guerra blanco"] = {
415887,
},
["Té de flores de paz relajante"] = {
416001,
},
["Devoción de ensueño"] = {
416047,
},
["Regalo del grifo negro voraz"] = {
416104,
},
["Bandeja de fiesta portátil"] = {
416145,
416149,
},
["Piedra de alma de Lord Pesadilla"] = {
416229,
},
["Grimorio del diablillo de fuego infernal"] = {
416330,
},
["Grimorio del diablillo vil tocado por el Vacío"] = {
416336,
},
["Grimorio del diablillo vil tramposo"] = {
416339,
},
["Grimorio del diablillo maligno"] = {
416344,
},
["Grimorio del diablillo de fuego oscuro"] = {
416352,
},
["Grimorio del diablillo de escarcha vil"] = {
416360,
},
["Grimorio del diablillo de fuego aterrador"] = {
416364,
},
["Grimorio del diablillo abismado"] = {
416366,
},
["Grimorio del diablillo llamarada infernal"] = {
416368,
},
["Corazón onírico llameante"] = {
416560,
},
["Corazón onírico cinéreo"] = {
416561,
},
["Corazón onírico ardiente"] = {
416562,
},
["Corazón onírico atormentado"] = {
416563,
},
["Corazón onírico exuberante"] = {
416565,
},
["Hoja corta intrépida"] = {
416682,
},
["Hoja corta valerosa"] = {
416683,
},
["Nexo aterramagos"] = {
416684,
},
["Pistola de fuego ahumada"] = {
416685,
},
["Vigía de tormenta"] = {
416686,
},
["Guardián sagrado"] = {
416687,
},
["Rebanador de icor"] = {
416688,
},
["Cachiporrazo calapetra"] = {
416689,
},
["Guía de errante"] = {
416690,
},
["Purificador reformado"] = {
416691,
},
["Sombrero de cuero santificado"] = {
416692,
},
["Colocar antorcha de cosecha"] = {
416791,
},
["Armonía del Sueño"] = {
416877,
426871,
426931,
426932,
426933,
},
["Fyr'alath, la Desgarrasueños"] = {
417000,
420248,
},
["Escamapétrea profética"] = {
417050,
417356,
},
["Ira de Fyr'alath"] = {
417131,
},
["Uñagrieta ancestral"] = {
417245,
},
["Reloj de arena acelerado"] = {
417449,
},
["Astutín"] = {
417464,
},
["Semilla onírica gigante"] = {
425848,
},
["Ritual del manáfago faucevacío"] = {
417510,
},
["Grimorio de manáfago xorothiano"] = {
417529,
},
["Estratagema de ladrón temporal"] = {
417534,
417545,
},
["Grimorio de manáfago antoriano"] = {
417546,
},
["Grimorio de fauces viles voraces"] = {
417547,
},
["Estandarte de Abrasar de los Aspectos"] = {
417591,
},
["Reloj de arena de un minuto"] = {
417592,
},
["Celada cuántica"] = {
417639,
},
["Semilla onírica pequeña"] = {
425872,
},
["Semilla onírica rebosante"] = {
425871,
},
["Uniendo las piezas"] = {
417775,
},
["Jinete de la tormenta algariano"] = {
417888,
},
["Piedra de tyr resonante"] = {
417939,
417959,
},
["Sobrehombros cuánticos"] = {
417963,
},
["Guantes cuánticos"] = {
417964,
},
["Pechera cuántica"] = {
417965,
},
["Piernas cuánticas"] = {
417966,
},
["Espada cuántica"] = {
1286293,
},
["Maza cuántica"] = {
1286292,
},
["Hacha cuántica"] = {
1286291,
},
["Espada magna cuántica"] = {
1286290,
},
["Gran hacha cuántica"] = {
1286289,
},
["Gran martillo cuántico"] = {
1286288,
},
["Bastón cuántico"] = {
1286287,
},
["Arma de asta cuántica"] = {
1286277,
},
["Arco cuántico"] = {
1286286,
},
["Ballesta cuántica"] = {
1286285,
},
["Arma de fuego cuántica"] = {
1286284,
},
["Cuchillo cuántico"] = {
1286283,
},
["Nudillos cuánticos"] = {
1286282,
},
["Gujas de guerra cuánticas"] = {
417988,
1286281,
},
["Varita cuántica"] = {
1286280,
},
["Enfoque cuántico"] = {
1286279,
},
["Escudo cuántico"] = {
1286278,
},
["Cría de espinocuerno"] = {
418029,
},
["Gill'dan"] = {
418036,
},
["Cáspita"] = {
418038,
},
["Escombroso"] = {
418039,
},
["Robot asesino 9000"] = {
418041,
},
["Cría de guerra de obsidiana"] = {
418045,
},
["N'Rubí"] = {
418050,
},
["Espejo del futuro fracturado"] = {
418527,
},
["Pattie"] = {
418078,
},
["Tobias"] = {
418079,
},
["Bala de cañón kultirano"] = {
418088,
},
["Placa del Vengador de la Luz"] = {
418179,
},
["Armamentos del Vengador de la Luz"] = {
418181,
},
["Secretos del Culto sin nombre"] = {
418182,
},
["Hojas de ónice de sangre"] = {
418183,
},
["Vermis arbóreo auspicioso"] = {
418286,
},
["Polvo soñador"] = {
418336,
},
["Cerebrito"] = {
418357,
},
["Conducto glauco"] = {
418410,
418579,
},
["Crear tablilla"] = {
418446,
},
["Mazo relojero"] = {
418448,
},
["Traición dentada"] = {
418454,
},
["Teletransportando hacia El Vindicaar."] = {
418549,
},
["19.º aniversario de WoW"] = {
418563,
},
["Riendas cuánticas"] = {
418593,
},
["Usando los lentes de sol de Pedgi"] = {
418826,
},
["Capacete de belicista"] = {
418848,
},
["Toga de belicista"] = {
418849,
},
["Destripador de belicista"] = {
418850,
},
["Quijotes de belicista"] = {
418859,
},
["Musleras de belicista"] = {
418860,
},
["Leotardos de belicista"] = {
418861,
},
["Cimera de belicista"] = {
418866,
},
["Gran yelmo de belicista"] = {
418867,
},
["Malla de anillas de belicista"] = {
418871,
},
["Borgoñota de belicista"] = {
418872,
},
["Coraza de belicista"] = {
418874,
},
["Pacificador de Valhalas"] = {
418876,
},
["Apuntacorazones de Valhalas"] = {
418877,
},
["Tabardo utópico"] = {
418878,
},
["Lápida alzada"] = {
418879,
},
["Brazo de horror desconocido"] = {
418880,
},
["Reloj de arena titánico"] = {
418881,
},
["Hoja corta de vigía de los titanes"] = {
418882,
},
["Correa de sabueso de azufre"] = {
418883,
},
["Escudo del subyugador"] = {
418884,
},
["Sistema de cierre forrado de acero"] = {
418885,
},
["Parásito serrado"] = {
418886,
},
["Riendas de vencedor vinculado a la Plaga"] = {
418887,
},
["Riendas del grifo negro voraz"] = {
418888,
},
["Espaldares del Señor del Fuego"] = {
418891,
421695,
421697,
421698,
421699,
421706,
421707,
421708,
421710,
421711,
421712,
421714,
421715,
421716,
421717,
421718,
421719,
421720,
421721,
421722,
421723,
421724,
421725,
421726,
421728,
421729,
421731,
421732,
421733,
421734,
421736,
421737,
421738,
421739,
},
["Fragmento paracausal de Shalamayne"] = {
418895,
},
["Cañón de mano revolucionado"] = {
418900,
},
["Balista del norte"] = {
418903,
},
["Rebanador de jingoísta"] = {
418906,
},
["Toga de jingoísta"] = {
418907,
},
["Quijotes de jingoísta"] = {
418916,
},
["Musleras de jingoísta"] = {
418917,
},
["Leotardos de jingoísta"] = {
418918,
},
["Caperuza de jingoísta"] = {
418922,
},
["Cimera de jingoísta"] = {
418923,
},
["Gran yelmo de jingoísta"] = {
418924,
},
["Loriga de jingoísta"] = {
418925,
},
["Borgoñota de jingoísta"] = {
418929,
},
["Coraza de jingoísta"] = {
418930,
},
["Cuerno del lobo de guerra blanco"] = {
418934,
},
["Mazo herético"] = {
418935,
},
["Rebanador de corazón"] = {
418936,
},
["Mano del Orden"] = {
418937,
},
["Separador repleto de vileza"] = {
418942,
},
["Arma de asta imbuida de energía vil"] = {
418943,
},
["Conjunto: Armadura ceremonial de Valhalas"] = {
418944,
},
["Conjunto: Prendas del Vivificador"] = {
418945,
},
["Conjunto: Camisote de disciplina"] = {
418946,
},
["Conjunto: Prendas decorosas"] = {
418947,
},
["Regulador de proyección de energía"] = {
418948,
},
["Cuchillo de poder energético"] = {
418949,
},
["Machacador de huesos demoníaco"] = {
418951,
},
["Herramienta de supresión de defectos"] = {
421659,
},
["Espada maldita de la Plaga"] = {
418953,
},
["Zarpas acuciantes"] = {
418954,
},
["Maza suprema marcada"] = {
418956,
},
["Gran hacha del vendaval óseo"] = {
418957,
},
["Gran arco contagiado"] = {
418958,
},
["Grímpola de corredor bronce"] = {
419002,
},
["Amuleto enjoyado de Combatiente glauco"] = {
419004,
},
["Sello enjoyado de Combatiente glauco"] = {
419005,
},
["Máscara resistente de Combatiente glauco"] = {
419006,
},
["Pechera resistente de Combatiente glauco"] = {
419007,
},
["Calzas resistentes de Combatiente glauco"] = {
419008,
},
["Hombreras resistentes de Combatiente glauco"] = {
419009,
},
["Guantes resistentes de Combatiente glauco"] = {
419010,
},
["Botas resistentes de Combatiente glauco"] = {
419011,
},
["Cubremuñecas resistentes de Combatiente glauco"] = {
419012,
},
["Cinturón resistente de Combatiente glauco"] = {
419013,
},
["Capucha adamantina de Combatiente glauco"] = {
419014,
},
["Malla de anillas adamantina de Combatiente glauco"] = {
419015,
},
["Leotardos adamantinos de Combatiente glauco"] = {
419016,
},
["Cubrehombros adamantinos de Combatiente glauco"] = {
419017,
},
["Guanteletes adamantinos de Combatiente glauco"] = {
419018,
},
["Botines adamantinos de Combatiente glauco"] = {
419019,
},
["Puños adamantinos de Combatiente glauco"] = {
419020,
},
["Faja adamantina de Combatiente glauco"] = {
419021,
},
["Capa de tela salvaje de Combatiente glauco"] = {
419022,
},
["Túnica de tela salvaje de Combatiente glauco"] = {
419023,
},
["Botines de tela salvaje de Combatiente glauco"] = {
419024,
},
["Guantes de tela salvaje de Combatiente glauco"] = {
419025,
},
["Caperuza de tela salvaje de Combatiente glauco"] = {
419026,
},
["Leotardos de tela salvaje de Combatiente glauco"] = {
419027,
},
["Hombreras de tela salvaje de Combatiente glauco"] = {
419028,
},
["Fajín de tela salvaje de Combatiente glauco"] = {
419029,
},
["Braciles de tela salvaje de Combatiente glauco"] = {
419030,
},
["Guardabrazos de draconio de Combatiente glauco"] = {
419031,
},
["Coraza de draconio de Combatiente glauco"] = {
419032,
},
["Guanteletes de draconio de Combatiente glauco"] = {
419033,
},
["Grebas de draconio de Combatiente glauco"] = {
419034,
},
["Yelmo de draconio de Combatiente glauco"] = {
419035,
},
["Espaldares de draconio de Combatiente glauco"] = {
419036,
},
["Escarpes de draconio de Combatiente glauco"] = {
419037,
},
["Guardarrenes de draconio de Combatiente glauco"] = {
419038,
},
["Medallón de Combatiente glauco"] = {
419039,
},
["Insignia de prontitud de Combatiente glauco"] = {
419040,
},
["Emblema de Combatiente glauco"] = {
419041,
},
["Gafas de tela de Combatiente glauco"] = {
419042,
},
["Gafas de cuero de Combatiente glauco"] = {
419043,
},
["Gafas de malla de Combatiente glauco"] = {
419044,
},
["Gafas de placas de Combatiente glauco"] = {
419045,
},
["Crear Chispa de sueños"] = {
419168,
},
["Sedas del Culto sin nombre"] = {
419178,
},
["Uniforme de ónice de sangre"] = {
419220,
},
["Arcana de gran erudito"] = {
419249,
},
["Desgarro de jefa de guerra"] = {
419261,
},
["Luz de león"] = {
419267,
},
["Cronoestasis"] = {
419271,
},
["Golpe de tiempo"] = {
419290,
},
["Aullavísceras, poderío del jefe de guerra"] = {
419341,
},
["Escoba espectral de Eve"] = {
419345,
},
["Talismán del Cuidador del Sueño"] = {
419368,
420740,
},
["Dominio infinito"] = {
419421,
},
["Arbos"] = {
419467,
},
["Enredo purificador"] = {
419528,
},
["Consume Infinitea [DNT]"] = {
419543,
},
["Metronógrafo+++ de Melly"] = {
419549,
},
["Grrloc gigantesco"] = {
419567,
},
["Sortija inquebrantable"] = {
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
["Conjunto: Atavío de acólito infinito"] = {
419820,
},
["Fogata prendida"] = {
419822,
},
["Fragancias de las esporas"] = {
420046,
},
["Medalla de conquista"] = {
471864,
},
["Flor titilante"] = {
420085,
},
["Enfriamundos azur"] = {
420097,
},
["[DNT] Secrets - Toast - Found Clue"] = {
420213,
},
["[DNT] Secret Complete"] = {
420215,
},
["Reflejo de humildad"] = {
420343,
},
["Vestimenta de renacimiento de Ashamane"] = {
420359,
},
["Bendiciones de renacimiento de Ashamane"] = {
420361,
},
["Exoesqueleto de saronita con telarañas"] = {
420362,
},
["Armamento de saronita con telarañas"] = {
420365,
},
["Llamas del Blasfemo de Nathreza"] = {
420366,
},
["Gujas del Blasfemo de Nathreza"] = {
420367,
},
["Aspecto del Vigía poseído"] = {
420368,
},
["Arsenal del Vigía poseído"] = {
420369,
},
["Joyas de la llamada seductora"] = {
420370,
},
["Instrumentos de la llamada seductora"] = {
420371,
},
["Trofeos del campeón salvaje"] = {
420372,
},
["Agresión del campeón salvaje"] = {
420373,
},
["Piedra de hogar terránea del cavafosas"] = {
420418,
},
["Atavío de magíster de batalla"] = {
420520,
},
["Encantamiento de magíster de batalla"] = {
420521,
},
["Tótem druídico"] = {
420578,
},
["Escamas del acaparador de plata"] = {
420596,
},
["Tesoro del acaparador de plata"] = {
420597,
},
["Camuflaje del guerrero zancacuernos"] = {
420598,
},
["Preferencia del guerrero zancacuernos"] = {
420599,
},
["Inminencia del ejecutor de Krag'wa"] = {
420600,
},
["Herramientas del ejecutor de Krag'wa"] = {
420601,
},
["Colocar las notas de Eadward"] = {
420649,
},
["[DNT]  Prologue Skip Prompt"] = {
420655,
},
["Borrascosa"] = {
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
["Trazando el circuito"] = {
421225,
},
["Llave titánica de Tyr"] = {
421255,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Pequeño Maggz"] = {
421516,
},
["Sombrero de brebajeje"] = {
421645,
},
["Conjunto: Adorno de protector kaldorei"] = {
421666,
},
["Grifo tormenta balancín"] = {
421692,
},
["Arsenal: Alijo de armas cósmicas"] = {
421823,
},
["Regadera encantada"] = {
421843,
},
["Cristal de enfoque titánico"] = {
421889,
},
["Llave del bloque titánico"] = {
421891,
},
["Cubo de energía titánica"] = {
421892,
},
["Condensador titánico grande"] = {
421894,
},
["Don de la venganza osuna"] = {
421990,
},
["Poniendo sombrero sigilosamente"] = {
422008,
},
["Iniciador de teletransporte"] = {
422059,
},
["Sorbete de aguardiente libre de azúcar"] = {
422075,
},
["Esqueje abrasador"] = {
422081,
422083,
},
["Belor'relos, el clamasol"] = {
422141,
},
["Vorágine solar"] = {
422146,
},
["Piedra de hogar de la llama"] = {
422284,
},
["Bandolera de filos retorcidos"] = {
422297,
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
["Conjunto: Ropajes de Campeón de los Renegados"] = {
422437,
},
["Rama del anciano atormentado"] = {
422440,
},
["Raíces del anciano atormentado"] = {
422441,
},
["Marca de sello cataclísmica"] = {
422479,
},
["Armaduronte glauco"] = {
422486,
},
["Conjunto: Hologafas calibradas cromáticamente"] = {
422554,
},
["Conjunto: Matasombras bio-óptico calibrado cromáticamente"] = {
422556,
},
["Conjunto: Armadura de retina calibrada cromáticamente"] = {
422557,
},
["Conjunto: Cañones craneales calibrados cromáticamente"] = {
422579,
},
["Conjunto: Anteojos ectoplásmicos calibrados cromáticamente"] = {
422580,
},
["Corazón colérico corrompido"] = {
422652,
},
["Conjunto: Ropajes de jinete de la tormenta"] = {
422666,
},
["Conjunto: Ropajes de jinete de la tormenta atronador"] = {
422722,
},
["Combinar restos de elementales"] = {
422739,
},
["Druid Feral 10.2 Class Set 2pc"] = {
422747,
},
["Druid Feral 10.2 Class Set 4pc"] = {
422748,
},
["Ira de la llama de las sombras"] = {
422750,
},
["Champiñón sano"] = {
422840,
},
["Champiñón de maestría"] = {
422842,
},
["Champiñón de celeridad"] = {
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
["Distintivo esmeralda de la amistad de Pip"] = {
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
["Evoker Devastation 10.2 Class Set 2pc"] = {
422870,
},
["Evoker Devastation 10.2 Class Set 4pc"] = {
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
["Hunter Marksmanship 10.2 Class Set 2pc"] = {
431168,
},
["Hunter Marksmanship 10.2 Class Set 4pc"] = {
431172,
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
["Huso deshilvanador de Nymue"] = {
422953,
422956,
},
["Frozenheart's Wrath - 1 [DNT]"] = {
422973,
},
["Cenizas del alma férvida"] = {
423021,
},
["Conjunto: Vestiduras de Amirdrassil"] = {
423067,
},
["Cristal resplandeciente"] = {
423074,
},
["Augurio de la llama primigenia"] = {
423124,
},
["Cristal de dispersión despojado"] = {
423404,
},
["Orbe restaurado."] = {
423408,
},
["Flor de Amirdrassil"] = {
423418,
},
["Leves susurros de sueños"] = {
423532,
},
["Susurros de sueños perceptibles"] = {
423537,
},
["Poción de Caminar sobre el agua inestable"] = {
423637,
},
["Pepe festivo"] = {
423674,
},
["Oleada onírica a medio recordar"] = {
423721,
},
["Receptor de oleada"] = {
423764,
},
["Conocimiento de los portales del tiempo"] = {
423860,
471543,
1229052,
1258529,
},
["Defensores de oleada amistosa"] = {
423865,
},
["Venado onírico florido"] = {
423871,
},
["Venado onírico Toquesol"] = {
423873,
},
["Invocar guardiana de la primavera"] = {
423875,
},
["Invocar baluarte del invierno"] = {
423876,
},
["Venado onírico reavivado"] = {
423877,
},
["Marca de Q'onzu"] = {
423878,
},
["Guardiana de la primavera"] = {
423880,
},
["Venado onírico lunar"] = {
423891,
},
["Baluarte del invierno"] = {
423902,
},
["Flores de sueño danzante"] = {
423905,
},
["Piedra favorita de Moragh"] = {
423920,
},
["Pluma glauca de Ori"] = {
423921,
},
["Colmillo de la garranocturna enloquecida"] = {
423925,
},
["Runa del Umbracrin"] = {
423926,
},
["Pizca de magia onírica"] = {
423927,
},
["Comparte la frondasueño raída"] = {
423947,
},
["Vinculasombras"] = {
423972,
},
["Señor del Fuego con vínculo rúnico"] = {
424009,
},
["Estandarte de celebración escalofriante"] = {
424022,
},
["Empuñadura de brilloesporas simbióticas"] = {
424024,
429135,
},
["Semilla onírica atemporal"] = {
424029,
},
["Cadena de delicias"] = {
424051,
},
["Sudario de somnobúho"] = {
424056,
},
["Kris ardiente de Fystia"] = {
424073,
},
["Aeronave de Mimiron"] = {
424082,
},
["Fusión de aeronave"] = {
424084,
},
["Conjunto: Cargas temporales"] = {
424097,
},
["Raíz de fuego"] = {
424105,
},
["Lanza de las fieras"] = {
424213,
},
["Aplicar jugo de fruta"] = {
424219,
},
["Establecer mapa de piedra angular: Trono de las Mareas"] = {
424249,
},
["Capa cálida de Henri"] = {
424297,
},
["Llama de las sombras hambrienta"] = {
424320,
},
["Orden desatada"] = {
424385,
},
["Garra clamaespinas"] = {
424406,
425177,
},
["Sableonírico del anochecer sombrío"] = {
424474,
},
["Sableonírico nocturno invernal"] = {
424476,
},
["Sableonírico soleado diurno"] = {
424479,
},
["Sableonírico del florecimiento matutino"] = {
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
["Draco de Gladiador dracónico"] = {
424539,
},
["Atuendo formal del capitán del cielo"] = {
424542,
},
["Atuendo de mascarada del capitán del cielo"] = {
424544,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Bakar con púas de pelaje marrón"] = {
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
["Atadura de lazorraíz"] = {
424845,
},
["Comesueños"] = {
424846,
},
["Frondasueño restaurada"] = {
425023,
},
["Pluma feérica de Q'onzu"] = {
425126,
},
["Devolver elemento determinado"] = {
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
["Draco fantástico exuberante"] = {
425338,
},
["¡Bombomba!"] = {
425347,
},
["Control remoto de T.O.B.I."] = {
425399,
428367,
430206,
430227,
},
["Dracorreptante de Gladiador glauco"] = {
425416,
},
["Sargento Pam"] = {
425454,
},
["Semilla de crecimiento rápido"] = {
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
["¡Que estallen las bombombas!"] = {
425641,
},
["Cuna de la naturaleza"] = {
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
["Dracorreptante sinuoso: Barbilla peluda"] = {
425958,
},
["Draco ala abisal de gruta: Mandíbula con púas"] = {
425959,
},
["Draco ala abisal de gruta: Barba de tentáculos"] = {
425961,
},
["Grímpola de leyenda glauca"] = {
425994,
},
["Potenciar efimeria resonante"] = {
425996,
},
["Ensueño"] = {
426037,
},
["Azuloo"] = {
426060,
},
["Marca del somnobúho durmiente"] = {
426075,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Establecer mapa de piedra angular: El Alba del Infinito: Caída de Galakrond"] = {
426122,
},
["Establecer mapa de piedra angular: El Alba del Infinito: El Ascenso de Murozond"] = {
426123,
},
["Escarabajo sueñonato"] = {
426137,
},
["Pezuña onírica"] = {
426148,
},
["Hiedra"] = {
426156,
},
["Memo"] = {
426168,
},
["Crear collar de plumas de somnobúho"] = {
426169,
},
["Crear marca del somnobúho durmiente"] = {
426172,
},
["Siestu"] = {
426187,
},
["Dormi"] = {
426193,
},
["Chi-Ji, la Grulla Roja"] = {
437072,
437108,
},
["Delirios de grandeza de Fulguron"] = {
426288,
},
["Kal'andu"] = {
426319,
},
["Pluma de la amistad"] = {
426328,
},
["Yelmo onírico floreciente"] = {
426332,
426386,
},
["Marca del Umbracrin"] = {
426335,
},
["Semillo"] = {
426343,
},
["Marca del sableonírico ojoagudo"] = {
426354,
},
["Polvezco"] = {
426355,
},
["Somnolino"] = {
426357,
},
["Antorcha de cueva de Attica"] = {
443037,
},
["Calcetines festivos"] = {
426377,
},
["Marca del sableonírico siempreverde"] = {
426426,
},
["Vínculo glauco"] = {
426434,
426552,
},
["Marca del garfaonírico azabache"] = {
426439,
},
["[DNT] Conversation Trigger"] = {
426440,
428754,
428755,
428756,
1227057,
},
["Marca de la matriarca garfaonírica"] = {
426455,
},
["Marca del garfaonírico pujante"] = {
426457,
},
["Escama del bagre prismático"] = {
426459,
},
["Marca del oso erizado glauco"] = {
426460,
},
["Muestra de pelaje de oso erizado polinizado"] = {
426462,
},
["Marca del garraumbría margoso"] = {
426465,
},
["Marca del garraumbría nevado"] = {
426473,
},
["Marca del venado onírico exuberante"] = {
426475,
},
["Marca del venado onírico áurico"] = {
426476,
427956,
},
["Marca del venado onírico humeante"] = {
426477,
},
["Pluma de somnobúho llameante"] = {
426478,
},
["Marca del oso rúnico hibernante"] = {
426483,
},
["Garra bendecida por la luna"] = {
426485,
},
["Napias"] = {
426539,
},
["Elmer"] = {
426540,
},
["Pícea"] = {
426544,
},
["Enebro"] = {
426545,
},
["Hologema sobrante"] = {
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
["Cartera de emblemas de ensueño de draco reluciente"] = {
426882,
},
["Nidada resplandeciente de emblemas de ensueño de vermis"] = {
426937,
},
["Buqué de emblemas de ensueño de Aspecto viridescente"] = {
426939,
},
["Garfaonírico ola primaveral"] = {
426955,
},
["Cartera de emblemas de ensueño de draco"] = {
426966,
},
["Garfaonírico ocre"] = {
427041,
},
["Garfaonírico suaviníveo"] = {
427043,
},
["Dormilón"] = {
427044,
},
["Tótem de viento de Roska"] = {
427046,
},
["Oportunista"] = {
427054,
},
["Ankh de reencarnación"] = {
427064,
443858,
},
["Abrazo de Fyr'alath"] = {
427075,
},
["Ronk"] = {
427104,
},
["Vinculasueños, Telar del gran ciclo"] = {
427110,
},
["Red de los sueños"] = {
427113,
},
["Xena, la bagre extravagante"] = {
427125,
},
["Conjunto: Ropa de abrigo de dragón verde elegante"] = {
427129,
},
["Esencia de pez lunar"] = {
427130,
},
["Esencia de pez solar"] = {
427134,
},
["Canalizar luz"] = {
1252131,
},
["Piedra de alquimista algari"] = {
427185,
432421,
},
["Alusín"] = {
427222,
},
["Infinigarfa"] = {
427224,
},
["Pastador estelar"] = {
427226,
},
["Tótem de tierra de Roska"] = {
427228,
},
["Tallasueños cruel"] = {
427265,
},
["Collar uroboreal"] = {
427267,
},
["Cama de hojas improvisada"] = {
427288,
},
["Mitzy"] = {
427289,
},
["Conjunto: Ajuar de zelote escarlata"] = {
427383,
},
["Faltriquera de emblemas de ensueño de vástago"] = {
427431,
},
["Bálsamo de enfriamiento adaptable"] = {
427434,
},
["Lumipelaje carmesí"] = {
427435,
},
["Nidada de emblemas de ensueño de vermis"] = {
427476,
},
["Magmítico"] = {
427546,
},
["Fantasía alada"] = {
427549,
},
["Tótem de fuego de Roska"] = {
427611,
428525,
},
["Alara'shinu"] = {
427676,
},
["Pequeño Wrathion"] = {
427682,
},
["Salatrance"] = {
427724,
},
["Recuerdo despojado"] = {
427731,
},
["Manarraya buscacorazones"] = {
427777,
},
["Ojos solo para ti"] = {
427779,
},
["Invocar modulador de simulación de citas"] = {
427782,
},
["Combinación de viales"] = {
427813,
},
["Luz de luna fusionada"] = {
427844,
},
["Yelmo despojado"] = {
427849,
},
["Creadiabluras de Baya Lunar"] = {
427939,
},
["Talismán de Kevo ya Siti"] = {
427968,
},
["Bengala centinela"] = {
427993,
},
["Escarabajo de cobre enjoyado"] = {
428005,
},
["Incógnitro, la motocicleta indescifravil"] = {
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
["Marca del garfaonírico boreal"] = {
428045,
},
["Marca del garfaonírico auroreal"] = {
428050,
},
["Escarabajo real dorado"] = {
428060,
},
["Escarabajo de zafiro enjoyado"] = {
428062,
},
["Escarabajo de jade enjoyado"] = {
428065,
},
["Igniciclomotor forjado en odio"] = {
428067,
},
["Mortecicleta de pirovacío"] = {
428068,
},
["Conjunto: Carga de justicia implacable"] = {
428081,
},
["Conjunto: Kit de rastreador vagayermos"] = {
428119,
},
["[DNT] Bomb Credit"] = {
428127,
},
["Omnitormenta"] = {
428181,
},
["Conjunto: Armadura de placas de destrozadracos"] = {
428218,
},
["Conjunto: Armadura de placas de guardiaescamas"] = {
428222,
},
["Conjunto: Armadura de malla de destrozadracos"] = {
428234,
},
["Conjunto: Armadura de malla de guardiaescamas"] = {
428236,
},
["Conjunto: Armadura de cuero de destrozadracos"] = {
428240,
},
["Conjunto: Armadura de cuero de guardiaescamas"] = {
428246,
},
["Conjunto: Armadura de tela de destrozadracos"] = {
428247,
},
["Conjunto: Armadura de tela de guardiaescamas"] = {
428248,
},
["[DNT] Big Relax Kill Credit"] = {
428251,
},
["Arsenal: Martillo con púas de destrozadracos"] = {
428262,
},
["Arsenal: Garrote de destrozadracos"] = {
428260,
},
["Arsenal: Cuchillo de destrozadracos"] = {
428264,
},
["Arsenal: Guja de guerra de destrozadracos"] = {
428265,
},
["Arsenal: Hacha de destrozadracos"] = {
428270,
},
["Arsenal: Escudo de destrozadracos"] = {
428272,
},
["Arsenal: Arma de asta de destrozadracos"] = {
428274,
},
["Arsenal: Espada magna de destrozadracos"] = {
428275,
},
["Arsenal: Báculo de destrozadracos"] = {
428277,
},
["Arsenal: Arma secundaria de destrozadracos"] = {
428286,
},
["Arsenal: Varita de destrozadracos"] = {
428287,
},
["Arsenal: Arma de fuego de destrozadracos"] = {
428289,
},
["Arsenal: Arma de fuego de guardiaescamas"] = {
428301,
},
["Arsenal: Varita de guardiaescamas"] = {
428302,
},
["Arsenal: Arma secundaria de guardiaescamas"] = {
428305,
},
["Arsenal: Báculo de guardiaescamas"] = {
428306,
},
["Arsenal: Espada magna de Guardiaescamas"] = {
428308,
},
["Arsenal: Arma de asta de guardiaescamas"] = {
428311,
},
["Arsenal: Escudo de guardiaescamas"] = {
428313,
},
["Arsenal: Hacha de guardiaescamas"] = {
428315,
},
["Arsenal: Guja de guerra de guardiaescamas"] = {
428318,
},
["Arsenal: Daga de guardiaescamas"] = {
428319,
},
["Arsenal: Maza de guardiaescamas"] = {
428321,
},
["Arsenal: Garrote de guardiaescamas"] = {
428322,
},
["Arsenal: Espada corta de guardiaescamas"] = {
428323,
},
["Vela robada"] = {
428379,
453791,
},
["Venda de cronoaventurero"] = {
428448,
},
["Arsenal: Martillos de tormenta de jinete de la tormenta"] = {
428460,
},
["Rosa del romance"] = {
428495,
},
["Pluma de la luna de humo rojo"] = {
428622,
},
["Quemadura"] = {
428661,
},
["Revelar los augurios"] = {
428667,
},
["Arsenal: Hojas del templo de los susurros"] = {
428681,
},
["Arrojar fruta del letargo"] = {
428702,
},
["Conjunto: Legado de los draenei"] = {
428734,
},
["Ceniza de compañerismo"] = {
428736,
},
["Cuentas de rezo divino"] = {
428768,
},
["Caparazón de escarabajo"] = {
428788,
},
["Gigantificador"] = {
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
["Atrapahechizos"] = {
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
["Runa de vinculación lóbrega"] = {
429136,
},
["Vitela sapiencial concentrada"] = {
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
["Esporas de celeridad"] = {
429225,
},
["Escudo de maestro manitas"] = {
429230,
436466,
},
["Sangre de genesaurio coagulada"] = {
429244,
},
["Radiestesia acuática"] = {
429257,
},
["Defensa de Xeri'tac"] = {
429267,
},
["Ventaja de arcanista"] = {
429270,
436459,
},
["Destrozo"] = {
433080,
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
["Conjunto: Legado de los Lanza Negra"] = {
429468,
},
["Gancho para calabacín"] = {
429561,
},
["Zapatos robados"] = {
429656,
},
["Crear Chispa del despertar"] = {
429921,
},
["Amuleto enjoyado de Combatiente dracónico"] = {
430055,
},
["Sello enjoyado de Combatiente dracónico"] = {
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
["Capucha adamantina de Combatiente dracónico"] = {
430065,
},
["Malla de anillas adamantina de Combatiente dracónico"] = {
430066,
},
["Leotardos adamantinos de Combatiente dracónico"] = {
430067,
},
["Cubrehombros adamantinos de Combatiente dracónico"] = {
430068,
},
["Guanteletes adamantinos de Combatiente dracónico"] = {
430069,
},
["Botines adamantinos de Combatiente dracónico"] = {
430070,
},
["Puños adamantinos de Combatiente dracónico"] = {
430071,
},
["Faja adamantina de Combatiente dracónico"] = {
430072,
},
["Capa de tela salvaje de Combatiente dracónico"] = {
430073,
},
["Túnica de tela salvaje de Combatiente dracónico"] = {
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
["Kit robado"] = {
430190,
},
["Merodeador gilneano"] = {
430225,
},
["Recuerdos de Gilneas"] = {
430265,
},
["Elección de abismo"] = {
430308,
},
["Instrucciones de reparación"] = {
430351,
},
["Barca del amor elegante"] = {
430488,
},
["Grímpola de leyenda dracónica"] = {
430508,
},
["Muestra la luz"] = {
430551,
},
["Poción de sanación algari"] = {
431416,
},
["Poción de maná algari"] = {
431418,
},
["Delicia de morador de cuevas"] = {
431419,
},
["Suero de alma durmiente"] = {
431422,
},
["Jarabe de revelaciones impactantes"] = {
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
["Frasco de agresividad templada"] = {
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
["Frasco sañoso de licores clásicos"] = {
430607,
432403,
},
["Frasco sañoso de honor"] = {
430608,
432430,
},
["Frasco sañoso de bola de demolición"] = {
430611,
432452,
},
["Frasco de salvación"] = {
432473,
},
["Ampolla de ingenio concentrado"] = {
432306,
},
["Ampolla de veramira"] = {
432265,
},
["Ampolla de ambidextrismo mejorado"] = {
432304,
},
["Ampolla de temporadas generosas"] = {
432286,
},
["Cuerno clamaabismos"] = {
430760,
},
["Lontarifle de Auebry"] = {
460610,
},
["Artilugio de Exgi"] = {
430801,
},
["Invocar tablero de juego"] = {
430884,
},
["Arrojar pupila de vidrio"] = {
430921,
},
["Create Item and Kill Credit [DNT]"] = {
431009,
},
["Barretechos"] = {
431013,
},
["Jugar carta salvaje"] = {
431019,
},
["Lanzar estallidos lumínicos rosas"] = {
431058,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Mención dracónica"] = {
431284,
},
["Conjunto: Atavío de ruina sombría de señor del terror"] = {
431325,
},
["Conjunto: Atavío de ruina venenosa de señor del terror"] = {
431326,
},
["Conjunto: Ropajes de bruja del amor"] = {
431329,
},
["Conjunto: Ropajes de bruja del cielo"] = {
431330,
},
["Conjunto: Ropajes de bruja del crepúsculo"] = {
431331,
},
["Zorro amistorro"] = {
431357,
},
["Zorro surcacielos"] = {
431359,
},
["Merodeador del cielo crepuscular"] = {
431360,
},
["Caminando con cautela"] = {
431424,
},
["Amarre de lince"] = {
431465,
},
["Esfera de maná"] = {
431501,
432730,
432737,
432744,
},
["Frasco robado"] = {
431553,
},
["Posibilidad infinita"] = {
431709,
},
["Capa de potencial infinito"] = {
431760,
},
["Nidada de emblemas del despertar de vermis"] = {
431789,
},
["Cesta letárgica de emblemas del despertar de Aspecto"] = {
431857,
},
["Cartera inquieta de emblemas del despertar de draco"] = {
431859,
},
["Nidada vivaz de emblemas del despertar de vermis"] = {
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
["Arsenal: Espadas cielonatas Quel'Serrar"] = {
432347,
},
["Skip to Last Scenario Step"] = {
432350,
},
["Terror incendiario"] = {
432438,
433360,
},
["Alfombra voladora noble"] = {
432455,
},
["Combinando mitades de llaves"] = {
432471,
},
["Serge"] = {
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
437726,
},
["Frasco sañoso de furia manifestada"] = {
432497,
},
["Abrojos explosivos"] = {
432541,
432759,
432762,
432764,
},
["Fundirse en las sombras"] = {
432547,
432765,
432766,
432767,
},
["Pavo real azur majestuoso"] = {
432558,
},
["Pavo real solar brillante"] = {
432562,
},
["Pavo real crepuscular estelar"] = {
432564,
},
["Forma feérica"] = {
432594,
432768,
432769,
432770,
},
["Zancacuernos escamarcilla"] = {
432610,
},
["Nelle"] = {
432844,
},
["Preparar caldero para frascos algari"] = {
432877,
432878,
432879,
},
["Fortunata"] = {
432888,
},
["Grimorio del observador antiguo"] = {
432954,
},
["Algo anda mal"] = {
433648,
},
["Grimorio del tirano vil"] = {
433076,
},
["Grimorio del tirano irasanguina"] = {
433077,
},
["Grimorio del tirano brutovil"] = {
433081,
},
["Grimorio del tirano infracamino"] = {
433083,
},
["Patito adorable"] = {
433085,
},
["Abejatriz"] = {
433098,
},
["Pescado podrido"] = {
433650,
},
["Mena despojada"] = {
433179,
},
["Carta de Hearthstone: Cruzada escarlata"] = {
433197,
},
["Carta de Hearthstone: Palabra de las sombras: Ruina"] = {
433202,
},
["Tortuga de batalla azul salvaje"] = {
433281,
},
["Preparar caldero para pociones algari"] = {
433292,
433293,
433294,
},
["Carta de Hearthstone: Yeti de Viento gélido"] = {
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
["Carta de Hearthstone: Gólem arcano"] = {
433303,
},
["Carta de Hearthstone: Anciano del conocimiento"] = {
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
["Carta de Hearthstone: Misiles arcanos"] = {
433309,
},
["Carta de Hearthstone: Deflagración arcana"] = {
433310,
},
["Carta de Hearthstone: Disparo arcano"] = {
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
["Carta de Hearthstone: Baila, insecto"] = {
433317,
},
["Conjunto: Colección lavanda de juerguista primaveral"] = {
433352,
},
["Grimorio del observador devastado"] = {
433451,
},
["Grimorio del observador fanático"] = {
433452,
},
["Grimorio del observador atiborrado de maná"] = {
433456,
},
["Grimorio del observador temible"] = {
433467,
},
["Grimorio del observador plagado"] = {
433468,
},
["Grimorio del observador susurrante"] = {
433469,
},
["Decor Item Test"] = {
433476,
},
["Antorcha recogida"] = {
433500,
436338,
440810,
},
["Grimorio de la mirada oscura xorothiana"] = {
433532,
},
["Grimorio de la mirada oscura eredathiana"] = {
433533,
},
["Grimorio de la mirada oscura abisal"] = {
433534,
},
["Grimorio de la mirada oscura fundefallas"] = {
433535,
},
["Carta de Hearthstone: Cairne Pezuña de Sangre"] = {
433543,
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
["Hilo de robo de vida"] = {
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
["Conjunto: Vestimentas lavanda de juerguista primaveral"] = {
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
["Cartera de emblemas del despertar de draco"] = {
433790,
},
["Reese"] = {
433791,
},
["Faltriquera de emblemas del despertar de vástago"] = {
433800,
},
["Hap'he"] = {
433802,
},
["TEMP [DNT]"] = {
1217174,
},
["Conjunto: Conjunto de la general forestal oscura"] = {
433822,
},
["[DNT] Get Thread"] = {
433916,
},
["Un cáliz de dragón diminuto"] = {
433944,
},
["Aplicando cataplasma"] = {
433951,
434045,
},
["Sombrero de expedicionario diminuto"] = {
433972,
},
["Unas orejeras diminutas"] = {
433975,
},
["Carta de Hearthstone: Mano de protección"] = {
434088,
},
["Tiempo embotellado"] = {
434134,
},
["Bocadillos para loro"] = {
434146,
},
["Órdenes de trabajo"] = {
434156,
},
["Antiguo dulce dracónido"] = {
434173,
},
["Muñeco de nieve extraño"] = {
434228,
},
["Armaduronte infinito"] = {
434462,
},
["Garfaonírico sañoso"] = {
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
["Romper."] = {
434651,
},
["Bomba de fuego antifúngica"] = {
434736,
},
["TBD Earthen DPS Trinket effect"] = {
434764,
},
["Brincos"] = {
434792,
},
["Bomba estelar"] = {
434880,
435030,
435032,
435034,
},
["Test Item A"] = {
434886,
434891,
},
["Test Item B"] = {
434887,
434893,
},
["Sombrero desinsectador"] = {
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
["Mogu disparaneblina"] = {
435082,
},
["Surfista celestial"] = {
435084,
},
["Corcel del viento elegante"] = {
435103,
},
["Corcel del viento del bosque"] = {
435107,
},
["Corcel del viento de tormenta matutina"] = {
435108,
},
["Surfeaviento emplumado"] = {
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
["Grulla de montar rosa"] = {
435127,
},
["Grulla de montar pálida"] = {
435128,
},
["Cabra de montar nevada"] = {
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
["Gigante de cobalto"] = {
435149,
},
["Gigante férreo vil"] = {
435150,
},
["Tigre de montar del Shadopan púrpura"] = {
435153,
},
["Mushan surcarríos"] = {
435160,
},
["Bestia mushan cueropálido"] = {
435161,
},
["Luz cristalizada"] = {
435228,
},
["Blasfemita perspicaz"] = {
435230,
},
["Liberar vientofrey"] = {
435273,
435773,
},
["Flecha escarchada"] = {
435276,
435288,
435290,
435295,
},
["Conjunto: Carga resplandeciente de justicia implacable"] = {
435299,
},
["Conjunto: Carga lunar de justicia implacable"] = {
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
["Lentes de enfoque elemental"] = {
435331,
},
["Piedra nula prismática"] = {
435332,
435992,
},
["Luz estelar atrapada"] = {
435333,
460521,
},
["Engaste de joyero magnífico"] = {
435334,
438737,
},
["Plantar semilla de Khaz Algar"] = {
435343,
},
["Lupas extravagantes"] = {
435372,
},
["Cristal de encantador"] = {
435374,
},
["Inspector de fuente de forjador"] = {
435376,
},
["Especificaciones de novelista"] = {
435378,
},
["Vinculación de la vinculación"] = {
435382,
},
["Guardapelo con gema fracturada"] = {
435383,
},
["Arganeo de Competidor algari"] = {
435386,
},
["Amuleto de Competidor algari"] = {
435387,
},
["Piedra de recuerdos"] = {
435389,
435792,
},
["Embellecimiento del iris"] = {
435391,
435608,
},
["Blasfemia cúbica"] = {
435392,
},
["Flauta de fungi fraterno"] = {
435479,
},
["Tejedor de cadenas de seda"] = {
435482,
},
["Suero de placer ilimitado"] = {
438592,
},
["Poción: Beso de la muerte"] = {
435493,
},
["Cuchillo ritual de vinculación sombría"] = {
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
["Cadenas del cazador"] = {
436031,
436211,
436229,
436240,
},
["Vincular la vinculación de la vinculación"] = {
436085,
},
["Bendición de la vinculación"] = {
436132,
},
["Pico trizamugre"] = {
436133,
},
["Vial de feromonas agresivas"] = {
436176,
},
["Caballa canalla"] = {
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
["Test Item C"] = {
436651,
},
["Cebo de arañuelos"] = {
436717,
},
["Gemas fracturadas"] = {
436869,
},
["Play Convo [DNT]"] = {
468254,
},
["Tormenta vital"] = {
437014,
437016,
},
["[DNT] Portal to the Windward Isle"] = {
437035,
},
["Mero cegasombra"] = {
437097,
},
["Andanada de Pata de Barril"] = {
437110,
},
["Loro pirata"] = {
437162,
},
["Gallinero"] = {
437263,
},
["Elementos mutables"] = {
437495,
438489,
},
["Glamrok"] = {
437601,
},
["Bengala de señalización de Cristalia"] = {
437628,
},
["Explosivos recogidos"] = {
437759,
},
["Cofre de batalla"] = {
437770,
},
["Desbloquear disfraz de pato negro"] = {
437903,
},
["Desbloquear disfraz de pato pardo"] = {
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
["Un pequeño tricornio emplumado"] = {
438055,
},
["Granada de esencia"] = {
438274,
},
["Brebaje de salud"] = {
438407,
},
["Félix"] = {
438543,
},
["Señal de advertencia salobre"] = {
438546,
},
["Empuñadura de cronoaventurero"] = {
438570,
},
["Hologema draénica"] = {
438606,
},
["Balandra antitormentas"] = {
438619,
},
["Conjunto: Armadura deteriorada de Gladiador"] = {
438746,
},
["Conjunto: Armadura maltrecha de Gladiador"] = {
438747,
},
["Cuerno de declaración"] = {
438753,
},
["Puñali"] = {
438775,
},
["[DNT] Push Socket Gem Tutorial"] = {
438882,
},
["[DNT] Socket Gem Tutorial Credit"] = {
438884,
},
["Leotardos de tela de Competidor algari"] = {
438889,
},
["Hombreras de tela de Competidor algari"] = {
438890,
},
["Botines de tela de Competidor algari"] = {
438891,
},
["Braciles de tela de Competidor algari"] = {
438892,
},
["Caperuza de tela de Competidor algari"] = {
438893,
},
["Guantes de tela de Competidor algari"] = {
438894,
},
["Túnica de tela de Competidor algari"] = {
438895,
},
["Fajín de tela de Competidor algari"] = {
438896,
},
["Capa de tela de Competidor algari"] = {
438897,
},
["Botas de cuero de Competidor algari"] = {
438898,
},
["Pechera de cuero de Competidor algari"] = {
438899,
},
["Máscara de cuero de Competidor algari"] = {
438900,
},
["Hombreras de cuero de Competidor algari"] = {
438901,
},
["Cinturón de cuero de Competidor algari"] = {
438902,
},
["Calzas de cuero de Competidor algari"] = {
438903,
},
["Guantes de cuero de Competidor algari"] = {
438904,
},
["Cubremuñecas de cuero de Competidor algari"] = {
438905,
},
["Botines de anillas de Competidor algari"] = {
438906,
},
["Malla de anillas de Competidor algari"] = {
438907,
},
["Capucha de anillas de Competidor algari"] = {
438908,
},
["Cubrehombros de anillas de Competidor algari"] = {
438909,
},
["Faja de anillas de Competidor algari"] = {
438910,
},
["Leotardos de anillas de Competidor algari"] = {
438911,
},
["Guanteletes de anillas de Competidor algari"] = {
438912,
},
["Puños de anillas de Competidor algari"] = {
438913,
},
["Coraza de placas de Competidor algari"] = {
438914,
},
["Escarpes de placas de Competidor algari"] = {
438915,
},
["Guanteletes de placas de Competidor algari"] = {
438916,
},
["Yelmo de placas de Competidor algari"] = {
438917,
},
["Grebas de placas de Competidor algari"] = {
438918,
},
["Espaldares de placas de Competidor algari"] = {
438919,
},
["Guardarrenes de placas de Competidor algari"] = {
438920,
},
["Guardabrazos de placas de Competidor algari"] = {
438921,
},
["Gafas de tela de Competidor algari"] = {
438922,
},
["Gafas de cuero de Competidor algari"] = {
438923,
},
["Gafas de malla de Competidor algari"] = {
438924,
},
["Gafas de placas de Competidor algari"] = {
438925,
},
["Brazales de tela de Competidor algari"] = {
438926,
},
["Brazales de cuero de Competidor algari"] = {
438927,
},
["Brazales de malla de Competidor algari"] = {
438928,
},
["Brazales de placas de Competidor algari"] = {
438929,
},
["[DNT] Push Scrapping Tutorial"] = {
438978,
},
["Kill Credit: Improved Poultice Acquired [DNT]"] = {
439011,
},
["Ala pétrea del despertar"] = {
439058,
},
["Ala rubí del despertar"] = {
439060,
},
["Convocar fuerzas"] = {
439137,
},
["Salvajezno viajero"] = {
439138,
},
["Reloj de arena fugaz"] = {
439228,
},
["Petrobronce acelerado"] = {
439229,
},
["Cronógrafo desacelerado"] = {
439230,
},
["Hiperesfera efimerial"] = {
439231,
},
["Hebratemporal sincrónica"] = {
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
["Conjunto: Ropaje de bucanero intrépido"] = {
439634,
},
["Vela de sangre negra"] = {
439819,
},
["Calabacín A recogido"] = {
439833,
441446,
},
["Calabacín B recogido"] = {
439839,
},
["Calabacín C recogido"] = {
439844,
},
["Bota vieja recogida"] = {
439855,
},
["Invocación de perforacuevas de dos cabezas"] = {
439898,
},
["Invocación de Sondeo"] = {
439994,
},
["Motor fantástico"] = {
440003,
},
["Cepillo para el pelo polvoriento"] = {
440009,
},
["Cartera grande de emblemas de ensueño de draco"] = {
440088,
},
["Faltriquera grande de emblemas del despertar de vástago"] = {
440103,
},
["Una bota vieja"] = {
440230,
},
["Carretilla"] = {
440244,
},
["Retama"] = {
440245,
},
["Pergamino de intelecto intemporal"] = {
440354,
},
["Pergamino de entereza intemporal"] = {
440355,
},
["Pergamino de lo salvaje intemporal"] = {
440361,
},
["Pergamino de grito de batalla intemporal"] = {
440364,
},
["Devorador de almas de Zovaal"] = {
440444,
},
["Escama del despertar"] = {
440537,
440572,
},
["Completar misión de seguimiento"] = {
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
["Pergamino de caos intemporal"] = {
440851,
},
["Pergamino de poder místico intemporal"] = {
440852,
},
["Plegaria de desesperación purgada"] = {
440853,
},
["Plegaria de duda purgada"] = {
440854,
},
["Plegaria de miedo purgado"] = {
440855,
},
["Ponme en el agua"] = {
440905,
},
["Conjunto: Placas del Vengador sagrado"] = {
440944,
},
["Conjunto: Sedas del culto abisal"] = {
440946,
},
["Conjunto: Uniforme de ónice ígneo"] = {
440947,
},
["Conjunto: Vestimenta de renacimiento de Ela'lothen"] = {
440948,
},
["Conjunto: Llamas del blasfemo aldrachi"] = {
440949,
},
["Conjunto: Aspecto de vigía Shadopan"] = {
440950,
},
["Conjunto: Joyas de llamado de la tentación"] = {
440952,
},
["Conjunto: Trofeos de campeón fanático"] = {
440953,
},
["Conjunto: Exoesqueleto almaforjado atrapado por la red"] = {
440954,
},
["Conjunto: Atavío de magíster sin'dorei"] = {
440955,
},
["Conjunto: Escamas del acumulador de oro"] = {
440956,
},
["Conjunto: Camuflaje del cazador graznaterror"] = {
440957,
},
["Conjunto: Inminencia del discípulo de Krag'wa"] = {
440958,
},
["Arsenal: Armamentos del vengador sagrado"] = {
440959,
},
["Arsenal: Secretos del culto abisal"] = {
440961,
},
["Arsenal: Hojas de ónice ígneo"] = {
440962,
},
["Arsenal: Bendiciones de renacimiento"] = {
440963,
},
["Arsenal: Gujas del blasfemo aldrachi"] = {
440964,
},
["Arsenal: Arsenal de vigía shadopan"] = {
440965,
},
["Arsenal: Instrumentos de llamado de la tentación"] = {
440966,
},
["Arsenal: Hostilidad de campeón fanático"] = {
440967,
},
["Arsenal: Armamento de almaforjado atrapado por la red"] = {
440968,
},
["Arsenal: Encantamiento de magíster sin'dorei"] = {
440969,
},
["Arsenal: Tesoro del acaparador de oro"] = {
440970,
},
["Arsenal: Preferencia del cazador graznaterror"] = {
440971,
},
["Arsenal: Herramientas de discípulo de Krag'wa"] = {
440973,
},
["Vela derretida"] = {
445484,
456363,
},
["Ofensiva: Flecha escarchada"] = {
440983,
},
["Feromonas nerubianas"] = {
441023,
},
["Botella recogida"] = {
441031,
},
["Tambores intemporales"] = {
441076,
},
["Vial de cronoaventurero"] = {
441079,
},
["Jarabe de poder de cronoaventurero"] = {
441108,
},
["Jarabe de salud de cronoaventurero"] = {
441109,
},
["Comida para draco"] = {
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
["Frenesí justo"] = {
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
["Modo aracnofobia"] = {
441437,
},
["Mejillón sabroso"] = {
441443,
},
["Saco de especias"] = {
441444,
},
["Agarre de arma bendecida"] = {
443743,
},
["Banda de armadura retorcida"] = {
443902,
},
["Tirón de telaraña"] = {
450901,
},
["Control de Remy"] = {
441563,
},
["Zarparrío recordado"] = {
441643,
},
["Granada de feromonas"] = {
441663,
},
["Trampa de rana petrocalma"] = {
441756,
},
["Pterrordáctilo ámbar"] = {
441794,
},
["Sombrero duro"] = {
441807,
},
["Silla de playa colorida"] = {
441839,
},
["Ojo del despertar"] = {
441871,
},
["Frasco de chispinsectos"] = {
442106,
},
["Ofensiva: Rompetierras"] = {
441970,
},
["Ofensiva: Remolino de fuego"] = {
441971,
},
["Ofensiva: Escudo sagrado"] = {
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
["Ofensiva: Bomba estelar"] = {
441976,
},
["Ofensiva: Caballa canalla"] = {
441978,
},
["Utilidad: Abrojos explosivos"] = {
441979,
},
["Utilidad: Fundirse en las sombras"] = {
441980,
},
["Utilidad: Forma feérica"] = {
441982,
},
["Utilidad: Cadenas del cazador"] = {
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
["Utilidad: Trampa de acero"] = {
441995,
},
["Utilidad: Tormenta de viento"] = {
441996,
},
["Objeto: Tiempo embotellado"] = {
442057,
},
["Objeto: Tonel volado"] = {
442070,
},
["Objeto: Gallinero"] = {
442071,
},
["Objeto: Lanzador de gravedad gnómico"] = {
442072,
},
["Objeto: Cohetes de pegamento goblin"] = {
442073,
},
["Objeto: Andanada de Pata de Barril"] = {
442074,
},
["Objeto: Meca-jarly"] = {
442075,
},
["Objeto: Bocadillos para loro"] = {
442076,
},
["Objeto: Cofre alterado"] = {
442080,
},
["Objeto: Bomba de humo"] = {
442081,
},
["Objeto: Balandra antitormentas"] = {
442082,
},
["Objeto: Muñeco de nieve extraño"] = {
442083,
},
["Objeto: La emboscada"] = {
442085,
},
["Fragmento recogido"] = {
442093,
},
["Extracción elemental"] = {
442171,
},
["Jeringa de contaminador"] = {
442205,
},
["Red reactiva"] = {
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
["Traje de meca de la Bóveda de Piedra"] = {
442358,
},
["Baluarte del relámpago"] = {
442371,
442404,
442407,
442411,
442413,
},
["Escrito dracónico del despertar"] = {
442401,
},
["Mecha de fuego salvaje"] = {
442429,
},
["Arconte de la tormenta"] = {
442445,
442816,
442819,
442840,
442862,
},
["Caja de pateables"] = {
442444,
},
["Cebo de pez arcoíris especular"] = {
451523,
},
["Cebo de lobina de río serena"] = {
451525,
},
["Cebo de lucio dórnico"] = {
451526,
},
["Cebo de pez martillo de Arathor"] = {
451527,
},
["Cebo de buscapescadores atroz"] = {
451528,
},
["Cebo para criatura esquiva"] = {
442680,
},
["Aroma de cebo de bestias"] = {
442807,
},
["Cebo de bestia suprema"] = {
460482,
},
["Espíritu de fuego vengativo"] = {
442701,
},
["Conjunto: Conocimiento de educador cardenal"] = {
442753,
},
["Conjunto: Conocimiento de educador lila"] = {
442754,
},
["Conjunto: Conocimiento de educador frondoso"] = {
442755,
},
["Conjunto: Conocimiento de educador de cobalto"] = {
442756,
},
["Conjunto: Conocimiento de educador de medianoche"] = {
442757,
},
["Conjunto: Ropa cotidiana arenosa"] = {
442758,
},
["Conjunto: Ropa cotidiana bermellón"] = {
442759,
},
["Conjunto: Ropa cotidiana terrenal"] = {
442760,
},
["Conjunto: Ropa cotidiana umbría"] = {
442761,
},
["Conjunto: Ropa cotidiana gris pardo"] = {
442762,
},
["Conjunto: Elegancia de parroquiano bermellón"] = {
442763,
},
["Conjunto: Elegancia de parroquiano real"] = {
442764,
},
["Conjunto: Elegancia de parroquiano glauco"] = {
442765,
},
["Conjunto: Elegancia de parroquiano celestial"] = {
442766,
},
["Conjunto: Elegancia de parroquiano de la corte"] = {
442767,
},
["Conjunto: Abalorios de vendedor ambulante versátil"] = {
442768,
},
["Conjunto: Abalorios de vendedor ambulante arcano"] = {
442769,
},
["Conjunto: Abalorios de vendedor ambulante curioso"] = {
442770,
},
["Conjunto: Abalorios de vendedor ambulante peculiar"] = {
442771,
},
["Conjunto: Abalorios de vendedor ambulante velado"] = {
442772,
},
["Conjunto: Uniforme caqui de trabajador tenaz"] = {
442773,
},
["Conjunto: Uniforme ocre de trabajador tenaz"] = {
442774,
},
["Conjunto: Uniforme borgoña de trabajador tenaz"] = {
442775,
},
["Conjunto: Uniforme beige de trabajador tenaz"] = {
442776,
},
["Conjunto: Uniforme azul marino de trabajador tenaz"] = {
442777,
},
["Conjunto: Talento de artesano formado"] = {
442778,
},
["Conjunto: Talento de artesano tejido"] = {
442779,
},
["Conjunto: Talento de artesano conjurado"] = {
442780,
},
["Conjunto: Talento de artesano manchado"] = {
442781,
},
["Conjunto: Talento de artesano tiznado"] = {
442782,
},
["Conjunto: Orientación de cartógrafo azafrán"] = {
442783,
},
["Conjunto: Orientación de cartógrafo oceánico"] = {
442784,
},
["Conjunto: Orientación de cartógrafo carmesí"] = {
442785,
},
["Conjunto: Orientación de cartógrafo profundo"] = {
442786,
},
["Conjunto: Orientación de cartógrafo musgoso"] = {
442787,
},
["Emblema de terráneo estimado"] = {
442792,
},
["Ofensiva: Arconte de la tormenta"] = {
442809,
},
["Plantar semilla de Khaz Algar cristalina"] = {
442854,
},
["Plantar semilla de Khaz Algar irradiada"] = {
442888,
},
["Plantar semilla de Khaz Algar esporafundida"] = {
442889,
},
["Establecer mapa de piedra angular: Priorato de la Llama Sagrada"] = {
442933,
},
["Establecer mapa de piedra angular: El Corvento"] = {
442934,
},
["Establecer mapa de piedra angular: La Bóveda de Piedra"] = {
442935,
},
["Establecer mapa de piedra angular: Ciudad de los Hilos"] = {
442936,
},
["Establecer mapa de piedra angular: Ara-Kara, Ciudad de los Ecos"] = {
442938,
},
["Establecer mapa de piedra angular: Grieta Llama Oscura"] = {
442939,
},
["Establecer mapa de piedra angular: El Rompealbas"] = {
442940,
},
["Establecer mapa de piedra angular: Hidromielería Cinérea"] = {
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
["Mandato de la Reina Loca"] = {
443128,
},
["Desbloquear ayudante podrido"] = {
443153,
},
["Desbloquear yeti de globo de nieve"] = {
443161,
},
["Desbloquear muñeco de nieve diminuto"] = {
443164,
},
["Desbloquear bebé grinch"] = {
443165,
},
["Ungüento gelatinoso"] = {
443241,
},
["Elixir turbio"] = {
443242,
},
["Poción maloliente"] = {
443243,
},
["Pluma cargada de corventoso"] = {
460469,
},
["Tejesinos"] = {
443568,
1240695,
},
["Sigilo de la concordancia algari"] = {
443378,
},
["Núcleo skardyn entrópico"] = {
443380,
},
["Jarra de hidromiel cinéreo"] = {
446648,
},
["Aguja sinotejida"] = {
443384,
},
["Zumbador de miel voraz"] = {
448904,
},
["Locus de poder"] = {
443417,
443426,
},
["Materializador de cerveza sinérgico"] = {
443393,
},
["Esquirla de Skarmorak"] = {
443407,
443409,
},
["Lanzador engránaran"] = {
443411,
},
["Sinfonía del desguazador cantor"] = {
443414,
},
["Crecimiento del portavoz mayor"] = {
443415,
462035,
},
["Plegaria de furia purgada"] = {
443455,
},
["Plegaria de orgullo purgado"] = {
443456,
},
["Plegaria de odio purgado"] = {
443457,
},
["Plegaria de violencia purgada"] = {
443483,
},
["Establecer mapa de piedra angular: Grim Batol"] = {
443501,
},
["Llamaeterna 7000"] = {
443513,
},
["Silbato de conductor de velas"] = {
443525,
},
["Cera grabada con llamarakon"] = {
443527,
},
["Buril del Rey Vela"] = {
443529,
462044,
},
["Remanente de oscuridad"] = {
443530,
},
["Luz reforzada"] = {
443531,
},
["Tomo de devoción de la Luz"] = {
443533,
443535,
},
["Cristal luminoso llameante"] = {
443536,
450916,
},
["Piedra del pacto del Vacío"] = {
443537,
},
["Cristal de potenciamiento de Anub'ikkaj"] = {
443538,
},
["Campanada de Mereldar"] = {
450561,
450641,
},
["Sacocría ara-kara"] = {
443541,
},
["Módulo refractor de agresión"] = {
443544,
},
["Glándula de Enjambre implacable"] = {
443545,
},
["Edicto del cosechador"] = {
451055,
},
["Oración opresiva"] = {
443552,
},
["Instrumentos de colmillos gemelos"] = {
443556,
450044,
},
["Coaglam viscoso"] = {
443557,
},
["Membrana coagulada"] = {
443558,
},
["Creación con cirros"] = {
443559,
},
["Farol vinculado a la piedra"] = {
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
["Brasa unificadora"] = {
443735,
},
["Chispa de Beledar"] = {
443736,
},
["Llama ritual"] = {
443737,
},
["Oleada suprarrenal"] = {
443762,
},
["Tejevientos"] = {
443770,
443787,
},
["Nutrición de Freya"] = {
443814,
},
["Cubremuñecas de plumas de cuervo"] = {
443949,
},
["Garfas de trueno turbador"] = {
443950,
},
["Hebilla de abeja laboriosa"] = {
443958,
},
["Voladoras de pelo reforzadas"] = {
443960,
},
["Brigada sagrada"] = {
450964,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
444025,
},
["Suministrar suero antiparalizante"] = {
451574,
},
["Contrato de la parca del Vacío"] = {
444067,
},
["Avambrazos de oscuridad profunda"] = {
444068,
},
["Broche de oleada suprarrenal"] = {
444070,
},
["Botas de pesca de la Llama unificadora"] = {
444071,
},
["Mandiletes santificados de portantorchas"] = {
444073,
},
["Refuerzo para armadura lazotormenta"] = {
444102,
},
["Refuerzo para armadura del defensor"] = {
444103,
},
["Sombrero del alquimista nerubiano"] = {
444106,
},
["Mandil de maestro de forja terráneo"] = {
444108,
},
["Guanteletes del amo de la chatarra cargado"] = {
444111,
},
["Mochila de herbalista lazopétreo"] = {
444113,
},
["Cobertor de joyero terráneo"] = {
444115,
},
["Guardapolvo de peletero arathi"] = {
444117,
},
["Mochila de buscacueros"] = {
447888,
456864,
},
["Mochila de rastreador profundo"] = {
444119,
},
["Gorro de rastreador profundo"] = {
444121,
},
["Tambores atronadores"] = {
444257,
},
["Espíritu incansable"] = {
444136,
444137,
},
["Hoja de distorsión de la parca del Vacío"] = {
444135,
},
["Runa vantus: Palacio Nerub-ar"] = {
458642,
458674,
458694,
},
["Vara mezcladora de alquimista paciente"] = {
444207,
},
["Rodillo con inscripciones"] = {
444209,
},
["Contrato: La Asamblea de las Minas"] = {
444217,
454934,
454935,
454936,
},
["Contrato: Arathi de Cristalia"] = {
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
["Misiva algari de ingenio"] = {
444229,
},
["Misiva algari de inventiva"] = {
444230,
},
["Misiva algari de fabricación múltiple"] = {
444231,
},
["Misiva algari de velocidad de fabricación"] = {
444232,
},
["Misiva algari de delicadeza"] = {
444233,
},
["Misiva algari de percepción"] = {
444234,
},
["Misiva algari de destreza"] = {
444235,
},
["Quelíceros de behemetoh repugnante"] = {
444258,
},
["Veneno digestivo"] = {
444264,
},
["Brújula de la familia Barbabronce"] = {
444265,
444266,
},
["Coágulo creciente"] = {
444271,
444282,
},
["Arma de fuego de farolero"] = {
444274,
},
["Jeringa truculenta"] = {
444276,
452839,
},
["Moldeado"] = {
444278,
},
["Autoridad del señor de enjambre"] = {
444292,
},
["Medallón de Competidor algari"] = {
444336,
},
["Insignia de prontitud de Competidor algari"] = {
444337,
},
["Emblema de Competidor algari"] = {
444338,
},
["Órgano corrosivo de aterracielos"] = {
444488,
},
["Marca de ácido"] = {
444489,
},
["Atrapador de zánganos de miel"] = {
444491,
},
["Resguardo de salvación"] = {
444621,
445055,
},
["Combinar ofrendas"] = {
444691,
},
["Invocar muerte"] = {
444700,
},
["Cerca burbujeante"] = {
444755,
},
["Miracielo susurrante"] = {
456158,
},
["Pez martillo de Arathor"] = {
456584,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Precipicio de locura"] = {
444977,
444982,
},
["Red de maestro espía"] = {
444958,
444959,
},
["Huevo mercúrico de Ovi'nax"] = {
445066,
},
["El especial de sushi"] = {
457302,
},
["Riqueza de Beledar"] = {
445108,
},
["Despedida de emperatriz"] = {
445109,
},
["Vianda de juglar"] = {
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
["Guiso completo"] = {
445115,
455960,
},
["Manjar marino"] = {
457301,
},
["Carga de demolición arathi"] = {
445165,
},
["Arsenal sin fin de Sikran"] = {
445203,
447970,
},
["Ráfaga de bellotas viles"] = {
445245,
},
["Furia de jinete de la tormenta"] = {
445317,
},
["Aceite de gracia de Beledar"] = {
451925,
451926,
451927,
},
["Celeridad radiante"] = {
445320,
},
["Fuerza juramentada"] = {
445321,
},
["Intelecto del consejo"] = {
445322,
},
["Caña de piedra nula con runas"] = {
445323,
},
["Canto de restitución blindada"] = {
445325,
},
["Adorno ilusorio: Cristal"] = {
445327,
},
["Delicadeza algari"] = {
445328,
},
["Canto de velocidad blindada"] = {
445330,
},
["Autoridad de aire"] = {
445331,
},
["Radiancia cristalina"] = {
445333,
},
["Canto de evasión blindada"] = {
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
["Aceite de maná algari"] = {
451869,
451873,
451874,
},
["Autoridad de poder radiante"] = {
445339,
},
["Versatilidad destellante"] = {
445340,
},
["Autoridad de las profundidades"] = {
445341,
},
["Susurro de evasión de seda"] = {
445344,
},
["Aceite de toxinas de las profundidades"] = {
445346,
451882,
451901,
451902,
},
["Emblema de la Emisaria rúnico encantado"] = {
445347,
},
["Susurro de restitución de seda"] = {
445348,
},
["Versatilidad radiante"] = {
445349,
},
["Tenacidad de los juramentados"] = {
445351,
},
["Agilidad de jinete de la tormenta"] = {
445353,
},
["Emblema de la Emisaria dorado bajo encantamiento"] = {
445354,
},
["Golpe crítico destellante"] = {
445358,
},
["Maestría maldita"] = {
445359,
},
["Adorno ilusorio: Runas"] = {
445360,
},
["Destreza algari"] = {
445364,
},
["Marcha del explorador"] = {
445368,
},
["Susurro de velocidad de seda"] = {
445373,
},
["Susurro de restitución blindada"] = {
445374,
},
["Maestría radiante"] = {
445375,
},
["Susurro de velocidad blindada"] = {
445376,
},
["Ingenio algari"] = {
445378,
},
["Sagacidad del consejo"] = {
445379,
},
["Percepción algari"] = {
445380,
},
["Maestría destellante"] = {
445381,
},
["Glamur jubiloso - Terráneo"] = {
445382,
},
["Versatilidad maldita"] = {
445383,
},
["Celeridad destellante"] = {
445384,
455488,
},
["Arte lazopétreo"] = {
445385,
},
["Canto de gracia alada"] = {
445386,
},
["Golpe crítico radiante"] = {
445387,
},
["Celeridad maldita"] = {
445388,
},
["Canto de rapidez excavadora"] = {
445389,
},
["Susurro de evasión blindada"] = {
445392,
},
["Canto de colmillos absorbentes"] = {
445393,
},
["Golpe crítico maldito"] = {
445394,
},
["Marcha del defensor"] = {
445396,
},
["Inventiva algari"] = {
445398,
},
["Emblema de la Emisaria deteriorado bajo encantamiento"] = {
445399,
},
["Adorno ilusorio: Radiancia"] = {
445401,
},
["Autoridad de determinación ardiente"] = {
445403,
},
["Néctar de cenizas"] = {
445479,
456574,
},
["Energía para el día"] = {
445480,
456575,
},
["Batido rocoso"] = {
445482,
456413,
},
["Bocadillo dulce pegajoso"] = {
445483,
456577,
},
["Arácnido funesto"] = {
445488,
},
["Brincamusgo"] = {
445493,
},
["Barril de demolición arathi"] = {
445516,
},
["Defensas modificadas"] = {
445549,
},
["Incubación suspendida"] = {
445560,
},
["Forja de hechizos aberrante"] = {
445593,
445619,
},
["Tiberius"] = {
445823,
},
["Frijol"] = {
445824,
},
["Vainilla"] = {
445826,
},
["Argos"] = {
445828,
},
["Expositor de cañón de agua eXtremo"] = {
445938,
},
["Antorcha chisporroteante"] = {
445981,
},
["Arsenal: Martillos de tormenta oscuros de jinete de la tormenta"] = {
445983,
},
["Arsenal: Martillos de tormenta de bronce de jinete de la tormenta"] = {
445990,
},
["Experiencia adicional"] = {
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
["Arsenal: Martillos de tormenta de plata de jinete de la tormenta"] = {
445992,
},
["Alebrilla sacralizada"] = {
446004,
},
["Ilusión: Corrupción del sha"] = {
446009,
1251395,
},
["Fénix augusto"] = {
446017,
},
["Serpiente del emperador astral"] = {
446022,
},
["Cartera triunfante de emblemas de la Emisaria tallados"] = {
446023,
},
["Ranchi"] = {
446024,
},
["Oop'lajax"] = {
446027,
},
["Saltarín pantanosombrío"] = {
446031,
},
["Sostener martillo de tormenta"] = {
446033,
},
["Paquete de celebración de emblemas de la Emisaria rúnicos"] = {
446038,
},
["Conjunto glorioso de emblemas de la Emisaria dorados"] = {
446045,
},
["Tejedor"] = {
446046,
},
["Anub'Rekyute"] = {
446047,
},
["Picamordisco"] = {
446049,
},
["Dirigible de surcabismos"] = {
446052,
},
["Transmutágeno retorcido"] = {
446059,
},
["Garrapata de sangre frenética"] = {
446119,
},
["Unitardo de múrloc mimoaletas verde"] = {
446137,
},
["Unitardo de múrloc mimoaletas púrpura"] = {
446151,
},
["Transmisor traicionero"] = {
446209,
},
["Cartera de emblemas de la Emisaria tallados"] = {
446346,
},
["Trizaolas genial de Kezan"] = {
446352,
},
["Pelusa"] = {
446435,
},
["Brinqui brinqui"] = {
446438,
},
["Flecos"] = {
446440,
},
["Brincarito gargantarroja"] = {
446452,
},
["Saltarín"] = {
446463,
},
["Serpenteante"] = {
446464,
},
["Andante"] = {
446465,
},
["Mascahuesitos"] = {
446493,
},
["Esporuelo violeta"] = {
446498,
},
["Esporuelo esmeralda"] = {
446501,
},
["Ponzoñala"] = {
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
["Faltriquera de emblemas de la Emisaria deteriorados"] = {
446686,
},
["Paquete de emblemas de la Emisaria rúnicos"] = {
446691,
},
["Mechacera"] = {
446734,
},
["Caracolava"] = {
446750,
},
["Lentón de las profundidades"] = {
446755,
},
["Troglorrana"] = {
446768,
},
["Laringe del orador opresivo"] = {
446787,
},
["Saltarín rayaduro"] = {
446791,
},
["Musguita Rosy"] = {
446798,
},
["Margo"] = {
446801,
},
["Hilador rak-ush"] = {
446820,
},
["Reliquia amorfa"] = {
472120,
},
["Brazales de alba cálida"] = {
457629,
},
["Brazales de puesta del sol fría"] = {
455524,
},
["Sombrero de artesano jardinero"] = {
446970,
},
["Gorro de artesano pescador"] = {
446971,
},
["Sombrero de artesano encantador"] = {
446972,
},
["Toga de alquimista artesano"] = {
446973,
},
["Gorro de chef artesano"] = {
446974,
},
["Sobre de preparador de brebajes"] = {
446982,
},
["Cartera de ignición"] = {
446983,
455663,
},
["Bolsa de trabajo de moldeacueros"] = {
446984,
455979,
},
["Mensajero “infinitamente” mágico"] = {
446985,
456873,
},
["Caja de herramientas de prodigio"] = {
446986,
},
["Mochila de la Luna Negra"] = {
446987,
455664,
},
["Cartera de semillas de jardinero"] = {
446988,
456164,
},
["Escarcela de excavador"] = {
446989,
},
["Bolso de joyero"] = {
446990,
},
["Revestimiento de hiloalba"] = {
446991,
457665,
},
["Revestimiento de hilonocta"] = {
446992,
457677,
},
["Hilo de hechizo de urditela"] = {
457624,
457625,
457626,
},
["Hilo de hechizo anochecido"] = {
457621,
457622,
457623,
},
["Hilo de hechizo amanecido"] = {
457618,
457619,
457620,
},
["Venda de urditela"] = {
462166,
},
["Creciñuelo cultinocta"] = {
447009,
},
["Brotañublo"] = {
447012,
},
["Chester"] = {
447016,
},
["Conjunto: Ropa de playa tropical negra"] = {
447027,
},
["Conjunto: Tropical azul"] = {
447028,
},
["Conjunto: Tropical rosa"] = {
447029,
},
["Conjunto: Ropa de playa tropical soleada"] = {
447030,
},
["Cenizabeja abrasadora"] = {
447057,
},
["NOT USED ANYMORE"] = {
447092,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Abeja de hidromiel planeadora"] = {
447151,
},
["[PH] Firebee Mount (White Skin, White Saddle)"] = {
447156,
},
["Cenizabeja iracunda"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Brillácaro ancestral"] = {
447173,
},
["Brillácaro cian"] = {
447176,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Enjambróptero aguamarina"] = {
447185,
},
["Enjambróptero anidado"] = {
447189,
},
["Enjambróptero ensombrecido"] = {
447190,
},
["Cazacielos enjambróptero"] = {
447195,
},
["Alunira"] = {
447213,
},
["[PH] Gryphon_Air_Mount (White Skin, Gold Saddle)"] = {
447214,
},
["Poción detonante de velocidad"] = {
453040,
},
["Poción detonante de recuperación"] = {
453162,
},
["Poción detonante de poder"] = {
453205,
},
["Dispositivo para redirigir la culpa"] = {
454450,
},
["Caja de fusibles complicada"] = {
454455,
},
["Faltriquera de granadas de bolsillo"] = {
453503,
},
["Faro de redistribución de energía"] = {
455147,
},
["Botón rojo irresistible"] = {
453949,
},
["Pilón de pausa"] = {
452993,
},
["Robot de reparación algari 11O"] = {
453942,
},
["Cápsula de escape defectuosa"] = {
452311,
},
["Cámara sin rollo"] = {
455023,
},
["Aporreador masivo 2-30"] = {
448186,
},
["Azotador celestial sañoso"] = {
447405,
449325,
},
["Trituraolas goblin perlada"] = {
447413,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
},
["Rastro de flores de cerezo"] = {
447446,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Conjunto: Traje de baño tropical negro"] = {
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
["Sincronizar gema de artilugio"] = {
447560,
},
["Baluarte del Buey Negro"] = {
447592,
447594,
},
["Polvo de huevo de primera"] = {
447869,
},
["Todo-en-un-pincho"] = {
447870,
},
["Sorbo de proteína"] = {
447871,
456576,
},
["Revuelto esponjoso"] = {
447872,
},
["Galletas de amiguito"] = {
447874,
},
["Especialidad de Azj-Kahet"] = {
447875,
456578,
},
["Delicia de pez demonio"] = {
447876,
},
["Magra"] = {
447900,
},
["Sir Sombrío Mrrgglton Júnior"] = {
447902,
},
["Petrodestrero de arcilla"] = {
447933,
},
["Carnerolito de arenisca"] = {
447934,
},
["[PH] CaveBorerWormMount (Blue Skin, Purple Saddle)"] = {
447938,
},
["[PH] CaveBorerWormMount (Forest Skin, Blue Saddle)"] = {
447956,
},
["Gnatorreptador feroz"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Experiencia de jugador"] = {
448095,
},
["Conjunto: Traje de baño de alborada tropical"] = {
448120,
},
["Conjunto: Traje de baño tropical rosa"] = {
448121,
},
["Conjunto: Traje de baño tropical soleado"] = {
448123,
},
["Generar agujero de gusano"] = {
448126,
1247149,
},
["Unidad de defensa mecánica 1-11"] = {
448188,
},
["[PH] Firebee Mount (Blue Variant)"] = {
448265,
},
["Arsenal: Armamentos de fuego vil ardientes"] = {
448277,
},
["Reorganizar notas"] = {
448280,
448282,
},
["Marrlok"] = {
448355,
},
["Cartera de semillas natormento"] = {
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
["Infrarreptador de legado"] = {
448685,
},
["Infrarreptador de la corte real"] = {
448689,
},
["Limpiar suciedad"] = {
448727,
},
["Conjunto: Traje de buceador azul"] = {
448781,
},
["Conjunto: Traje de buceador de profundidades extremas"] = {
448782,
},
["Conjunto: Traje de buceador verde"] = {
448784,
},
["Conjunto: Traje de buceador cobre"] = {
448785,
},
["Montura de pez dios antiguo azul"] = {
448845,
},
["El vigilante entre las olas"] = {
448849,
},
["Kah, leyenda de las profundidades"] = {
448850,
},
["Behemoth corrupto sondaluz"] = {
448851,
},
["Baba salina atomizada"] = {
448856,
},
["Vacilación oscura"] = {
448934,
},
["Sombrero confiable"] = {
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
["Recolección de magia"] = {
448991,
},
["Reparaciones urgentes"] = {
449036,
},
["Trishi"] = {
449046,
},
["Arsenal: Espadas marenatas Quel'Serrar"] = {
449103,
},
["Arsenal: Espadas fuegonatas Quel'Serrar"] = {
449104,
},
["Sable de guerra Kor'kron"] = {
449126,
},
["Sable de guerra Roca Negra"] = {
449132,
},
["Lobo de guerra centinela"] = {
449140,
},
["Defensor del Santuario de Goldrinn"] = {
449141,
},
["Lobo de guerra kaldorei"] = {
449142,
},
["Interpretar"] = {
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
["Gracia de la Máquina"] = {
449163,
},
["Establecer nivel de piedra angular: 2"] = {
449168,
1289311,
},
["Establecer nivel de piedra angular: 6"] = {
449171,
},
["Worgli, el Temeroso"] = {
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
["Forja interna"] = {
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
["Viejo topo Rufus"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["Lito"] = {
449264,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Rinolodo carmesí"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Lulú"] = {
449280,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Sigilo de Rasganorte desgastado"] = {
449284,
},
["Pequeño Manny"] = {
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
["Perforador de piel rosada"] = {
449369,
},
["Cuerno de guerra de recluta"] = {
449406,
},
["Talismán de la bestia de las profundidades"] = {
449410,
},
["Carnerolito de pizarra"] = {
449415,
},
["Carnerolito de cueroébano"] = {
449416,
},
["Carnerolito de esquisto"] = {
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
["Snif"] = {
449475,
},
["Guacamole"] = {
449477,
},
["Racimo de místico fungálido"] = {
449504,
},
["Brasaguijón de los Bosques Cinéreos"] = {
449511,
},
["Brasaguijón cenizamiel"] = {
449513,
},
["Anzuelo sangriento de cazador de las profundidades"] = {
449541,
},
["Cría de zarpa lanuda"] = {
449550,
},
["Dardo nerubiano venenoso"] = {
449563,
},
["Conjunto: Cuelgacapas de Aspirante insepulto"] = {
449577,
},
["Conjunto: Cuelgacapas de Gladiador insepulto"] = {
449588,
},
["Combinación de recuerdos"] = {
449621,
449623,
449628,
},
["Dragonizo volador del emperador astral"] = {
449626,
},
["Infusión de recuerdos"] = {
449639,
},
["Invocar caja de herramientas"] = {
449718,
},
["Caparapincho ojos de rubí"] = {
449807,
},
["Caparazón bélico rak-ush"] = {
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
["Espada maléfica cargada"] = {
450235,
},
["Hacha de runas cargada"] = {
450236,
},
["Aplastacaras cargado"] = {
450237,
},
["Mandoble cargado"] = {
450238,
},
["Alabarda cargada"] = {
450239,
},
["Triturador cargado"] = {
450240,
},
["Invocador cargado"] = {
450241,
},
["Rebanador cargado"] = {
450242,
},
["Pasos santificados"] = {
450245,
455211,
},
["Baluarte de Beledar"] = {
450246,
},
["Estilete de succión"] = {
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
["Conjunto de agujas de artesano"] = {
450278,
},
["Cuchillo de artesano peletero"] = {
450279,
},
["Juego de herramientas de artesano peletero"] = {
450280,
},
["Martillo reparador forjado en el Núcleo"] = {
455531,
},
["Llave maestra forjada en el Núcleo"] = {
450292,
455532,
},
["Anélido susurrante"] = {
450402,
},
["Arsenal: Garrote de flor infernal"] = {
450472,
},
["Arsenal: Martillo de flor infernal"] = {
450474,
},
["Arsenal: Cuchillo de flor infernal"] = {
450475,
},
["Arsenal: Varita de flor infernal"] = {
450476,
},
["Arsenal: Arma de asta de flor infernal"] = {
450477,
},
["Arsenal: Escudo de flor infernal"] = {
450478,
},
["Arsenal: Bastón de flor infernal"] = {
450479,
},
["Arsenal: Arco de flor infernal"] = {
450481,
},
["Arsenal: Guja de guerra de flor infernal"] = {
450482,
},
["Arsenal: Espada de flor infernal"] = {
450484,
},
["Arsenal: Espada magna de flor infernal"] = {
450485,
},
["Arsenal: Hacha de flor infernal"] = {
450486,
},
["Arsenal: Rama de flor infernal"] = {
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
["Velotormenta succionante"] = {
450843,
},
["Sello del Priorato"] = {
450877,
},
["Agarre de algas"] = {
450906,
},
["Tornado de arena"] = {
450907,
},
["Establecer habilidades de todas las profesiones en 100"] = {
450951,
1260024,
},
["Lo mejor de Janky"] = {
450959,
},
["Vela de expectochispas"] = {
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
["Cuchilla del cielo reentrenada"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Cuchilla del cielo ascendiente"] = {
451491,
},
["Disfraz de mascota"] = {
451708,
},
["Distintivo de vuelo de jinete de la tormenta"] = {
451742,
451750,
},
["Aplicar refuerzo para armadura de lazotormenta"] = {
451821,
451824,
451825,
},
["Aplicar refuerzo para armadura del defensor"] = {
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
["Guía de cangrejos"] = {
451876,
},
["Diario de pesca - Aprender - Registro"] = {
451969,
},
["Jarabe potente de Kreeg"] = {
451981,
},
["Devastador de práctica"] = {
451985,
},
["Listón"] = {
452010,
},
["Marcador de cronoviaje de Classic"] = {
454925,
},
["Recuerdo de mí mismo"] = {
452114,
},
["Lápida nerubiana"] = {
452143,
},
["Leche infundida con miel y fuego"] = {
452172,
},
["Bolsa de hongos enojados"] = {
452191,
},
["Truendo"] = {
452223,
},
["Hacha de defensor de tormentas"] = {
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
["Iris de obsidiana"] = {
452483,
},
["Margarita tocada por el tiempo"] = {
452484,
},
["Carrete de hilo eterno"] = {
457985,
},
["Hipogrifo Plumavieja"] = {
452643,
},
["Oso de caza Amani"] = {
452645,
},
["Invocar proyector portátil de posibilidades de profesión"] = {
452647,
},
["Brumina"] = {
452706,
},
["Crujidos"] = {
452711,
},
["Apoyo de pasohierro"] = {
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
["Eco de Rompemiedos"] = {
452867,
452872,
},
["Cámara S.E.L.F.I.E. revolucionada"] = {
452869,
},
["Taladro de entregas terráneo"] = {
452870,
452929,
},
["Piedra de salud demoníaca"] = {
452930,
},
["Apoyo de trotaengranajes"] = {
452992,
},
["Tortuga de cloaca de Dalaran"] = {
453076,
},
["Armonización de Beledar"] = {
453156,
},
["Antorcha de espeleólogo de cueva"] = {
453163,
},
["Cetro positivo"] = {
453193,
},
["Mención de la Hermandad del Torio"] = {
453215,
},
["Mención de la tribu Zandalar"] = {
453217,
},
["Mención de los Rapiñadores"] = {
453218,
},
["Mención de la Liga de Arathor"] = {
453219,
},
["Mención de El Alba Argenta"] = {
453220,
},
["Mención del Bastión Fauces de Madera"] = {
453221,
},
["Mención de los Instructores de sableinvernales"] = {
453223,
},
["Mención de los Instructores de Ravasaurios"] = {
453225,
},
["Mención del clan Lobo Gélido"] = {
453226,
},
["Mención de la Guardia Pico Tormenta"] = {
453227,
},
["Mención de los Señores del Agua de Hydraxis"] = {
453228,
},
["Mención de la Escolta Grito de Guerra"] = {
453229,
},
["Mención de los Centinelas Ala de Plata"] = {
453230,
},
["Mención del Linaje de Nozdormu"] = {
453231,
},
["Tortuga de batalla de ébano salvaje"] = {
453255,
},
["Mini Flamino"] = {
453266,
},
["Restablece el tiempo de reutilización de la alquimia."] = {
453274,
},
["Trozo inmenso de zafiro"] = {
453304,
},
["El prisma pentáureo del profesor"] = {
453313,
},
["Setas de azúcar"] = {
453324,
},
["Holograma de Rosadín"] = {
453419,
},
["Cubierto de lava"] = {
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
["Monk Brewmaster 11.0 Class Set 2pc"] = {
453623,
},
["Monk Brewmaster 11.0 Class Set 4pc"] = {
453624,
},
["Monk Windwalker 11.0 Class Set 4pc"] = {
453625,
},
["Monk Windwalker 11.0 Class Set 2pc"] = {
453626,
},
["Monk Mistweaver 11.0 Class Set 4pc"] = {
453627,
},
["Monk Mistweaver 11.0 Class Set 2pc"] = {
453628,
},
["Death Knight Blood 11.0 Class Set 2pc"] = {
453629,
},
["Death Knight Blood 11.0 Class Set 4pc"] = {
453630,
},
["Death Knight Frost 11.0 Class Set 4pc"] = {
453631,
},
["Death Knight Unholy 11.0 Class Set 4pc"] = {
453632,
},
["Death Knight Unholy 11.0 Class Set 2pc"] = {
453633,
},
["Death Knight Frost 11.0 Class Set 2pc"] = {
453634,
},
["Warrior Arms 11.0 Class Set 2pc"] = {
453636,
},
["Warrior Arms 11.0 Class Set 4pc"] = {
453637,
},
["Warrior Fury 11.0 Class Set 4pc"] = {
453638,
},
["Warrior Fury 11.0 Class Set 2pc"] = {
453639,
},
["Warrior Protection 11.0 Class Set 2pc"] = {
453640,
},
["Warrior Protection 11.0 Class Set 4pc"] = {
453641,
},
["Warlock Affliction 11.0 Class Set 4pc"] = {
453642,
},
["Warlock Affliction 11.0 Class Set 2pc"] = {
453643,
},
["Warlock Demonology 11.0 Class Set 2pc"] = {
453644,
},
["Warlock Demonology 11.0 Class Set 4pc"] = {
453645,
},
["Warlock Destruction 11.0 Class Set 4pc"] = {
453646,
},
["Warlock Destruction 11.0 Class Set 2pc"] = {
453647,
},
["Hunter Marksmanship 11.0 Class Set 2pc"] = {
453648,
},
["Hunter Marksmanship 11.0 Class Set 4pc"] = {
453650,
},
["Hunter Beast Mastery 11.0 Class Set 4pc"] = {
453651,
},
["Hunter Survival 11.0 Class Set 2pc"] = {
453652,
},
["Hunter Survival 11.0 Class Set 4pc"] = {
453653,
},
["Hunter Beast Mastery 11.0 Class Set 2pc"] = {
453654,
},
["Paladin Retribution 11.0 Class Set 2pc"] = {
453655,
},
["Paladin Retribution 11.0 Class Set 4pc"] = {
453656,
},
["Paladin Protection 11.0 Class Set 2pc"] = {
453657,
},
["Paladin Holy 11.0 Class Set 2pc"] = {
453658,
},
["Paladin Holy 11.0 Class Set 4pc"] = {
453659,
},
["Paladin Protection 11.0 Class Set 4pc"] = {
453662,
},
["Druid Guardian 11.0 Class Set 4pc"] = {
453664,
},
["Druid Guardian 11.0 Class Set 2pc"] = {
453665,
},
["Druid Balance 11.0 Class Set 2pc"] = {
453666,
},
["Druid Balance 11.0 Class Set 4pc"] = {
453667,
},
["Druid Restoration 11.0 Class Set 4pc"] = {
453668,
},
["Druid Restoration 11.0 Class Set 2pc"] = {
453669,
},
["Druid Feral 11.0 Class Set 2pc"] = {
453670,
},
["Evoker Augmentation 11.0 Class Set 4pc"] = {
453671,
},
["Evoker Augmentation 11.0 Class Set 2pc"] = {
453672,
},
["Evoker Preservation 11.0 Class Set 2pc"] = {
453673,
},
["Evoker Preservation 11.0 Class Set 4pc"] = {
453674,
},
["Evoker Devastation 11.0 Class Set 4pc"] = {
453675,
},
["Evoker Devastation 11.0 Class Set 2pc"] = {
453676,
},
["Priest Holy 11.0 Class Set 2pc"] = {
453677,
},
["Priest Holy 11.0 Class Set 4pc"] = {
453678,
},
["Priest Discipline 11.0 Class Set 4pc"] = {
453679,
},
["Priest Discipline 11.0 Class Set 2pc"] = {
453680,
},
["Priest Shadow 11.0 Class Set 2pc"] = {
453681,
},
["Priest Shadow 11.0 Class Set 4pc"] = {
453682,
},
["Shaman Elemental 11.0 Class Set 2pc"] = {
453684,
},
["Shaman Elemental 11.0 Class Set 4pc"] = {
453685,
},
["Shaman Restoration 11.0 Class Set 2pc"] = {
453705,
},
["Shaman Restoration 11.0 Class Set 4pc"] = {
453706,
},
["Demon Hunter Vengeance 11.0 Class Set 2pc"] = {
453707,
},
["Shaman Enhancement 11.0 Class Set 4pc"] = {
453708,
},
["Demon Hunter Vengeance 11.0 Class Set 4pc"] = {
453710,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
454616,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
454626,
},
["Rogue Assassination 11.0 Class Set 2pc"] = {
453713,
},
["Rogue Assassination 11.0 Class Set 4pc"] = {
453714,
},
["Rogue Outlaw 11.0 Class Set 2pc"] = {
453715,
},
["Rogue Subtlety 11.0 Class Set 2pc"] = {
453716,
},
["Rogue Subtlety 11.0 Class Set 4pc"] = {
453717,
},
["Rogue Outlaw 11.0 Class Set 4pc"] = {
453718,
},
["Mage Frost 11.0 Class Set 2pc"] = {
453719,
},
["Mage Frost 11.0 Class Set 4pc"] = {
453720,
},
["Mage Fire 11.0 Class Set 4pc"] = {
453721,
},
["Mage Fire 11.0 Class Set 2pc"] = {
453722,
},
["Mage Arcane 11.0 Class Set 2pc"] = {
453723,
},
["Mage Arcane 11.0 Class Set 4pc"] = {
453724,
},
["Ignición permaardiente"] = {
453734,
},
["Perro fiel"] = {
453741,
},
["Equipo de velas rápidas de Mechaveloz"] = {
453759,
},
["Componente de caos oculto"] = {
453813,
},
["Tembleques"] = {
453913,
},
["Cofre de galas reales"] = {
453922,
},
["Cobrizo"] = {
453923,
},
["Traje del Rey Esqueleto"] = {
453930,
},
["Conjunto del Señor dorado"] = {
453961,
},
["Conjunto de aristócrata sanguinario"] = {
453966,
},
["Dosificar con poción"] = {
453985,
},
["Refrigerio abundante"] = {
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
["Tubería de plomero terráneo"] = {
454291,
},
["Silbato para felinos enormes"] = {
454320,
},
["Talismán de la Llama"] = {
454349,
},
["Restablecer el tiempo de reutilización de ingeniería"] = {
454387,
},
["Piqueta maldita"] = {
454396,
461368,
},
["Crear pieza para las manos"] = {
469459,
},
["Crear pieza para cabeza"] = {
469458,
},
["Crear pieza de cintura"] = {
469455,
},
["Crear muñequeras"] = {
469454,
},
["La cartera cortada"] = {
455548,
},
["Ronroneante astroungido"] = {
454682,
},
["Bolsa de oro tintineante"] = {
454738,
1282128,
},
["Potenciación mental"] = {
454798,
},
["Soporte de llama chisporroteante"] = {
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
["Rueca de vándalo de telarañas"] = {
454947,
},
["Piqueta de competidor algari"] = {
454997,
},
["Daga de Competidor algari"] = {
454998,
},
["Cetro de Competidor algari"] = {
454999,
},
["Escudo de Competidor algari"] = {
455000,
},
["Hacha de Competidor algari"] = {
455001,
},
["Pincho de Competidor algari"] = {
455002,
},
["Espada magna de Competidor algari"] = {
455003,
},
["Espada de Competidor algari"] = {
455004,
},
["Rifle de Competidor algari"] = {
455005,
},
["Farol de Competidor algari"] = {
455006,
},
["Pilar de Competidor algari"] = {
455007,
},
["Bastón de Competidor algari"] = {
455008,
},
["Iniciar trabajo"] = {
460922,
1224372,
},
["Sorbo mental"] = {
455184,
},
["Aglomerar"] = {
455256,
},
["Regalo de llama pura"] = {
455272,
},
["Ensamblaje antiguo"] = {
455291,
},
["Simbiosis"] = {
455392,
463232,
463610,
},
["Vela menguante de espeleólogo"] = {
455419,
},
["Músculo exquisitamente eviscerado"] = {
455424,
},
["Cebo kobismal engañoso"] = {
455426,
},
["Insignia de Arathor brillante"] = {
455432,
},
["Confidente de vela"] = {
455435,
},
["Núcleo de poder inestable"] = {
455436,
},
["Marca de luz de succión"] = {
455446,
},
["Truco veloz de caminata con mechas de mechaveloz"] = {
455451,
},
["Emblema de hilasombras kaheti"] = {
455452,
455467,
},
["Vela temible maloliente"] = {
455472,
},
["Colmillo removible"] = {
455484,
},
["Colección de libros arathi"] = {
455494,
},
["Incensario resplandor dorado"] = {
455500,
},
["Hongo brillabrilla"] = {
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
["Interdicción de cosechadora"] = {
455819,
},
["Tejesedal algari"] = {
455829,
},
["Clamatormentas voltaico"] = {
455887,
},
["Naipe de la Luna Negra crujiente"] = {
456068,
},
["Traducción de polimorfia: nerubiano"] = {
456122,
},
["Hilo de buscador algari"] = {
456126,
},
["Hilo de pescador algari"] = {
456127,
},
["Carnada hábil"] = {
456156,
1303623,
},
["Cebo sangriento"] = {
456157,
458864,
},
["Maldición de pez demonio"] = {
456216,
},
["Arrojar pez demonio"] = {
456408,
},
["Vial vil de bilis kaheti"] = {
456431,
},
["Huevo moteado de ácido"] = {
456501,
},
["Huevo distorsionado"] = {
456502,
},
["Huevo chirriante"] = {
456503,
},
["Huevo vil"] = {
456504,
},
["Delicia de píleo"] = {
456572,
},
["Carnada perceptiva"] = {
456586,
1303624,
},
["Cebo real"] = {
456587,
},
["Tesoro de pez costra"] = {
456592,
},
["Bendición branquiáurica"] = {
456596,
},
["Visión etérea"] = {
456739,
},
["Grímpola de leyenda forjada"] = {
456798,
},
["Bandera de victoria forjada"] = {
457156,
},
["Bocadillos ácidos abundantes"] = {
457401,
},
["Filete con glaseado de jengibre abundante"] = {
457402,
},
["Viejo lobo de mar abundante"] = {
457403,
},
["Pastelito de Aleta Profunda abundante"] = {
457404,
},
["Sopa dulce y picante abundante"] = {
457405,
},
["Pescado con papas abundante"] = {
457406,
},
["Mariscos a la sal abundantes"] = {
457407,
},
["Solomillos marinados abundantes"] = {
457408,
},
["Rostizado a la miel abundante"] = {
457409,
},
["Pimientos de cueva rellenos abundantes"] = {
457410,
},
["Delicia de pescador abundante"] = {
457411,
},
["Palillos de costillas abundantes"] = {
457412,
},
["Carne con papas abundante"] = {
457413,
},
["Albóndigas agridulces abundantes"] = {
457414,
},
["Cecina crepuscular tierna abundante"] = {
457415,
},
["Manjar marino abundante"] = {
457416,
},
["Risotto de micobrote abundante"] = {
457417,
},
["Comida abundante de nivel 1"] = {
457418,
},
["Comida abundante de nivel 2"] = {
457419,
},
["Conjunto: Galas radiantes de amo del saqueo"] = {
457435,
},
["Comida abundante de nivel 4.2"] = {
457482,
},
["Maestro de manada de las Colinas Pardas"] = {
457485,
},
["Guiso completo abundante"] = {
457487,
},
["Alas de pena destrozada"] = {
457489,
},
["Frasco de pepinillos"] = {
457509,
},
["Palitos de pescado ardientes abundantes"] = {
457528,
},
["Revelación arcaica"] = {
457577,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Crocolisco dorado de amo del saqueo"] = {
457650,
},
["Crocolisco radiante de Pata de Barril"] = {
457654,
},
["Crocolisco de medianoche de amo del saqueo"] = {
457656,
},
["Crocolisco maltrecho de amo del saqueo"] = {
457659,
},
["Insignia de zelote sureki"] = {
457683,
},
["Claudius"] = {
457689,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Vial de traslación casero"] = {
457733,
},
["Saco de enjambre intranquilo"] = {
457737,
},
["Bomba de fusión elemental"] = {
457757,
},
["Suministros de batalla desplegables"] = {
457800,
},
["Sello del Pacto envenenado"] = {
457815,
457918,
},
["Aguja de conducción eólica desplegable"] = {
457916,
},
["Estación de recuperación desplegable"] = {
457926,
},
["Carrete menor de hilo eterno"] = {
457983,
},
["Carrete inferior de hilo eterno"] = {
457984,
},
["Carrete superior de hilo eterno"] = {
457986,
},
["Elixir de Tragonublo semilujoso"] = {
458049,
},
["Feromonas del cuadrado de seda"] = {
458132,
},
["Feroescape"] = {
458140,
},
["Influencia del Visir"] = {
458146,
},
["Cataplasma de polimorfia"] = {
458155,
},
["Fachada de la Tejedora"] = {
458164,
},
["Telaraña exfoliante del Venenoso Dahn"] = {
458171,
},
["Introspección del general"] = {
458174,
},
["Pericia del general"] = {
458175,
},
["Feromona de la reina"] = {
458178,
},
["Mapa de rumor: Espionaje"] = {
458179,
},
["Correa para mascotas de telaraña"] = {
458182,
},
["Mapa del tesoro: Alijo de orfaraña"] = {
458186,
},
["Mapa de rumor: Recompensas"] = {
458187,
},
["Mapa del tesoro: Monumento olvidado"] = {
458188,
},
["Mapa de rumor: Perturbación"] = {
458189,
},
["Mapa del tesoro: Excavación kaheti"] = {
458190,
},
["Mecrataje de diamante"] = {
458335,
},
["¡A cortar!"] = {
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
["Reencuadernación"] = {
458507,
},
["Piedra catalizadora nerubiana luminosa"] = {
458517,
},
["Faltriquera de componentes de surcabismos"] = {
458612,
},
["Faltriquera de cristales de resonancia de surcabismos"] = {
458613,
},
["Faltriquera de oro de surcabismos"] = {
458614,
},
["Codificador sónico"] = {
458645,
},
["Disfraz de Ventura y Cía."] = {
458737,
},
["Preparar lujo de Tragonublo"] = {
458811,
},
["Elixir de Tragonublo interminable"] = {
458812,
},
["Marca de competición"] = {
458859,
},
["Mochila cohete de bolsillo"] = {
458865,
},
["Herramienta potenciada garraférrea"] = {
458929,
458930,
458931,
},
["Arma afilada garraférrea"] = {
458932,
458933,
458934,
},
["Arma pesada garraférrea"] = {
458935,
458936,
458937,
},
["Conjunto: Gólem de la cosecha andrajoso"] = {
458981,
},
["Conjunto: Gólem de la cosecha con remiendos"] = {
459021,
},
["Conjunto: Gólem de la cosecha mugriento"] = {
459081,
},
["Conjunto: Gólem de la cosecha maltrecho"] = {
459082,
},
["Agregar afijo de piedra angular: Concentrado"] = {
459174,
},
["Agregar afijo de piedra angular: Espinoso"] = {
459175,
},
["Agregar afijo de piedra angular: Temerario"] = {
459176,
},
["Agregar afijo de piedra angular: Armonizado"] = {
459177,
},
["Tejegemas nerubiano"] = {
459187,
},
["Mano de Reshkigaal"] = {
459193,
},
["Blindaje de cera reforzada"] = {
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
["Gancho automático Pantoque"] = {
459577,
},
["Cenizas doradas de Al'ar"] = {
459784,
},
["Añadir página"] = {
459857,
},
["Rompenucas G-99"] = {
460013,
},
["Grímpola de leyenda desatada"] = {
460082,
},
["Grímpola de estratega desatado"] = {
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
["Críacera de luz"] = {
460239,
},
["Looted Priceless Pumpkin (DNT)"] = {
460309,
},
["Examinar prototipo"] = {
460969,
},
["Lente de enfoque elemental"] = {
461177,
},
["Distorsión temporal potenciada"] = {
461202,
},
["Conjunto: Vestiduras de némesis eternas"] = {
461365,
},
["Conjunto: Armadura de sentencia eterna"] = {
461366,
},
["Conjunto: Armadura colmillo de sangre eterna"] = {
461367,
},
["Conjunto: Equipo de batalla de cólera eterno"] = {
461369,
},
["Conjunto: Equipo de batalla de acólito augusto eterno"] = {
461370,
},
["Conjunto: Armadura eterna del Guardián de la Tierra"] = {
461371,
},
["Conjunto: Armadura eterna de acechadragón"] = {
461372,
},
["Conjunto: Armadura de las diez tormentas eternas"] = {
461374,
},
["Conjunto: Vestimentas de trascendencia eternas"] = {
461375,
},
["Conjunto: Atavío viento abisal eterno"] = {
461376,
},
["Conjunto: Armadura de Tempestira eterna"] = {
461377,
},
["Conjunto: Armadura eterna de acechador abisal"] = {
461378,
},
["Conjunto: Armadura eterna de jinete pálido"] = {
461379,
},
["Panfleto anti-Gallywix"] = {
461431,
},
["Objeto comprado"] = {
461462,
},
["La oración de Nola"] = {
461481,
},
["¡Encogido!"] = {
461800,
},
["Ofrecer lujo de Tragonublo"] = {
461823,
},
["Vara de piedra nula rúnica"] = {
462040,
},
["Roca feliz"] = {
462052,
},
["Vela de chispa solar"] = {
462056,
},
["Vela quemainsectos"] = {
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
["Semblante terrible"] = {
462158,
},
["Roca embarrada"] = {
462169,
},
["Mejor amigo"] = {
462172,
},
["Especial de sushi abundante"] = {
462211,
},
["Festín del día divino abundante"] = {
462212,
},
["Festín de la mascarada de medianoche abundante"] = {
462213,
},
["Aro de Cyrce"] = {
462342,
},
["Magma viviente"] = {
469762,
},
["Poción para comprender a las ratas"] = {
462407,
},
["Cofre de suministros de rata de sentina"] = {
462442,
},
["Citrino de reina de la guerra rugiente"] = {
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
["Citrino bárdico de viejo lobo de mar"] = {
462531,
},
["Citrino de boca de tormenta"] = {
462532,
},
["Citrino rúnico de vientocantor"] = {
462534,
},
["Citrino rúnico de morafosas"] = {
462535,
},
["Citrino rúnico de portador de tormentas"] = {
462536,
},
["Citrino de sobrestante submarino"] = {
462538,
},
["Citrino de marinero de borrascas"] = {
462539,
},
["Citrino crepitante de señor del trueno"] = {
462540,
},
["Anteojos aracnófilos"] = {
462576,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["Llamar a Mechita"] = {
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
["Gizmo, el Puro"] = {
462942,
},
["Grrloc titánico"] = {
463025,
},
["Parrlok"] = {
463079,
},
["Tempestad de llamas frías"] = {
463133,
},
["Gomi"] = {
463148,
},
["Entusiasbot 9000"] = {
463242,
},
["Relajabot 9000"] = {
463251,
},
["Vitalidad probable"] = {
463329,
},
["Hilo cortado de la maestra espía"] = {
463493,
},
["Hilo cortado del señor de la cripta"] = {
463497,
},
["Hilo cortado del ejecutor"] = {
463498,
},
["Resucitador de rocas"] = {
1216891,
},
["Piedra de hogar del hilo notorio"] = {
463481,
},
["Mesa de profesión de la Guarida de la Tejedora"] = {
463510,
},
["Mapa de rumores"] = {
463513,
},
["Paquete del mapa de rumores"] = {
463514,
},
["Mapa de tesoros de pacto"] = {
463516,
},
["Paquete del mapa de tesoros"] = {
463517,
},
["<DNT> Flag Tracking Quest"] = {
463559,
},
["[DNT] Flag"] = {
1269781,
1282290,
},
["Gafas con ojos estrellados"] = {
463749,
},
["Liberar vapor"] = {
463949,
},
["[DNT][DNT] Rep with Meerah"] = {
464067,
464070,
464071,
},
["Reliquia de conexiones cristalinas"] = {
464106,
},
["Arsenal: Emblemas del reino"] = {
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
["Potenciar aro de Cyrce"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Branq'el"] = {
464808,
},
["Gallyficha pulida"] = {
464833,
},
["Gallyficha oxidada"] = {
464834,
},
["Gallyficha dorada"] = {
464835,
},
["Gallyficha engrasada"] = {
464836,
},
["Gallyficha sangrienta"] = {
464837,
},
["DNT Fishing Lure Dummy"] = {
464862,
},
["Ampliador neural"] = {
464886,
},
["Cámara de documentador"] = {
465005,
468060,
474056,
1221223,
},
["Pacto de Xal'atath: Devorar"] = {
465051,
},
["Arrojar dispositivo reductor"] = {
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
["Arsenal: Emblemas dorados del reino"] = {
465518,
},
["Título de la celebración bronce: Excursionista de Colinas Pardas"] = {
465629,
},
["Título de la celebración bronce: Sobreviviente de Tierras de la Peste"] = {
465630,
},
["Brillo de Blizzard"] = {
465642,
},
["Globos de aniversario"] = {
465643,
},
["Globo celeste"] = {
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
["Test Ring"] = {
465714,
},
["Disfraz de \"Cann-Saron\""] = {
465854,
},
["Llama del animador arathi"] = {
465887,
},
["Gruñidora blindada carmesí"] = {
465999,
},
["Compactadente mechaoscura"] = {
466000,
},
["Aplastahuesos Aguasnegras"] = {
466001,
},
["Gruñidora blindada violeta"] = {
466002,
},
["Fogorrex, el Furioso"] = {
466011,
},
["Cohetoide fallido"] = {
466012,
},
["Cohete de entrega ocre"] = {
466013,
},
["Benefactor Bonvapor"] = {
466014,
},
["El especial de Birlatope"] = {
466016,
},
["Investigador de innovaciones"] = {
466017,
},
["Machacadora mechaoscura"] = {
466018,
},
["Trituradora de Aguasnegras Deluxe Mk 2"] = {
466019,
},
["C.H.A.T.A.R.R.A.dora goblin personalizada"] = {
466020,
},
["Trituradora goblin violeta"] = {
466021,
},
["Coordinaventuras"] = {
466022,
},
["Defensor de dispositivos"] = {
466023,
},
["Protobombardero Pantoque"] = {
466024,
},
["Manipulador de márgenes"] = {
466025,
},
["Máquina voladora goblin recuperada de archimegamillonario"] = {
466026,
},
["Ojoespía mechaoscura"] = {
466027,
},
["Máquina voladora verde mezquino"] = {
466028,
},
["Goblinave de surcabismos"] = {
466133,
},
["Murciélago vil de Gladiador premiado"] = {
466144,
},
["Anguila eléctrica feroz"] = {
466145,
466146,
},
["Vuduzul"] = {
466179,
},
["Pequelíptico"] = {
466575,
},
["Pequeño Kaz"] = {
466576,
},
["Silbato para mecánicos de Vexie"] = {
466646,
},
["Robomecánico Engranix"] = {
466652,
},
["Campo de chatarra 9001"] = {
466671,
},
["Casa de cartas"] = {
466680,
466681,
},
["Traje antibombas cromocombustible"] = {
466693,
466810,
},
["Cargar eco"] = {
466700,
},
["Conjunto: Protector de cabeza medianoche de merodeador"] = {
466766,
},
["Conjunto: Protector de cabeza azur de merodeador"] = {
466775,
},
["Conjunto: Protector de cabeza sepia de merodeador"] = {
466776,
},
["Conjunto: Protector de cabeza gramíneo de merodeador"] = {
466777,
},
["Conjunto: Protector de cabeza nuboso de merodeador"] = {
466778,
},
["Conjunto: Protector de cabeza profundo de merodeador"] = {
466779,
},
["Conjunto: Protector de cabeza camuflado de merodeador"] = {
466781,
},
["Conjunto: Protector de cabeza terracota de merodeador"] = {
466782,
},
["Conjunto: Protector de cabeza vivaz de merodeador"] = {
466783,
},
["Conjunto: Protector de cabeza descolorido de merodeador"] = {
466784,
},
["Conjunto: Protector de cabeza helado de merodeador"] = {
466785,
},
["Conjunto: Protector de cabeza rosa de merodeador"] = {
466786,
},
["Conjunto: Protector de cabeza zanahoria de merodeador"] = {
466787,
},
["Conjunto: Protector de cabeza rosado de merodeador"] = {
466789,
},
["Conjunto: Protector de cabeza ciruela de merodeador"] = {
466790,
},
["Conjunto: Protector de cabeza carmesí de merodeador"] = {
466791,
},
["Conjunto: Protector de cabeza violeta de merodeador"] = {
466792,
},
["Conjunto: Protector de cabeza acuático de merodeador"] = {
466793,
},
["Conjunto: Protector de cabeza nevado de merodeador"] = {
466796,
},
["Conjunto: Protector de cabeza soleado de merodeador"] = {
466797,
},
["Grifo caosforjado"] = {
466811,
},
["Hipogrifo caosforjado"] = {
466812,
},
["Alatemible caosforjado"] = {
466838,
},
["Jinete del viento caosforjado"] = {
466845,
},
["Agregar afijo de piedra angular: Pacto de Xal'atath: Ascendiente"] = {
466873,
},
["Agregar afijo de piedra angular: Pacto de Xal'atath: Unida al Vacío"] = {
466874,
},
["Agregar afijo de piedra angular: Pacto de Xal'atath: Olvido"] = {
466875,
},
["Agregar afijo de piedra angular: Pacto de Xal'atath: Devorar"] = {
466876,
},
["Agregar afijo de piedra angular: Astucia de Xal'atath"] = {
466877,
},
["Agregar afijo de piedra angular: Riesgo de contendiente"] = {
466879,
},
["Teletransportador de emergencia"] = {
466946,
},
["Launch Quest [DNT] NOT USED"] = {
466996,
},
["C4Z4B0T1N3S"] = {
468187,
},
["Título de la celebración bronce: Entusiasta de Classic"] = {
467151,
},
["Título de la celebración bronce: Entusiasta de Terrallende"] = {
467152,
},
["Título de la celebración bronce: Entusiasta de Rasganorte"] = {
467153,
},
["Título de la celebración bronce: Entusiasta de Cataclysm"] = {
467154,
},
["Título de la celebración bronce: Entusiasta de Pandaria"] = {
467155,
},
["Título de la celebración bronce: Entusiasta de Draenor"] = {
467156,
},
["Título de la celebración bronce: Entusiasta de las Islas Quebradas"] = {
467157,
},
["Título de la celebración bronce: Entusiasta de Zandalar"] = {
467158,
},
["Título de la celebración bronce: Entusiasta de Kul Tiras"] = {
467159,
},
["Título de la celebración bronce: Entusiasta de las Tierras de las Sombras"] = {
467160,
},
["Título de la celebración bronce: Entusiasta de las Islas Dragón"] = {
467161,
},
["Señor Reparador"] = {
467250,
},
["Victoria explosiva"] = {
467285,
},
["Mochivoladora experimental"] = {
469820,
},
["¡Usar el invento!"] = {
467300,
},
["Rastreo de señal"] = {
467406,
},
["Invocar Abism-O-bot 7001"] = {
467470,
},
["Señor Acechamil"] = {
467469,
467485,
},
["Redoblar"] = {
467635,
},
["Conjunto: Armadura de tela de Aspirante carmesí"] = {
467668,
},
["Conjunto: Armadura de cuero de Aspirante carmesí"] = {
467669,
},
["Conjunto: Armadura de malla de Aspirante carmesí"] = {
467670,
},
["Conjunto: Armadura de placas de Aspirante carmesí"] = {
467671,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador carmesí"] = {
467672,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador carmesí"] = {
467673,
},
["Conjunto: Armadura para druidas de Gladiador carmesí"] = {
467674,
},
["Conjunto: Armadura para evocadores de Gladiador carmesí"] = {
467675,
},
["Conjunto: Armadura para cazadores de Gladiador carmesí"] = {
467676,
},
["Conjunto: Armadura para magos de Gladiador carmesí"] = {
467677,
},
["Conjunto: Armadura para monjes de Gladiador carmesí"] = {
467678,
},
["Conjunto: Armadura para paladines de Gladiador carmesí"] = {
467679,
},
["Conjunto: Armadura para sacerdotes de Gladiador carmesí"] = {
467680,
},
["Conjunto: Armadura para pícaros de Gladiador carmesí"] = {
467681,
},
["Conjunto: Armadura para chamanes de Gladiador carmesí"] = {
467682,
},
["Conjunto: Armadura para brujos de Gladiador carmesí"] = {
467683,
},
["Conjunto: Armadura para guerreros de Gladiador carmesí"] = {
467684,
},
["Conjunto de élite: Armadura para caballeros de la muerte de Gladiador carmesí"] = {
467685,
},
["Conjunto de élite: Armadura para cazadores de demonios de Gladiador carmesí"] = {
467686,
},
["Conjunto de élite: Armadura para druidas de Gladiador carmesí"] = {
467687,
},
["Conjunto de élite: Armadura para evocadores de Gladiador carmesí"] = {
467688,
},
["Conjunto de élite: Armadura para cazadores de Gladiador carmesí"] = {
467689,
},
["Conjunto de élite: Armadura para magos de Gladiador carmesí"] = {
467690,
},
["Conjunto de élite: Armadura para monjes de Gladiador carmesí"] = {
467691,
},
["Conjunto de élite: Armadura para paladines de Gladiador carmesí"] = {
467692,
},
["Conjunto de élite: Armadura para sacerdotes de Gladiador carmesí"] = {
467693,
},
["Conjunto de élite: Armadura para pícaros de Gladiador carmesí"] = {
467694,
},
["Conjunto de élite: Armadura para chamanes de Gladiador carmesí"] = {
467695,
},
["Conjunto de élite: Armadura para brujos de Gladiador carmesí"] = {
467696,
},
["Conjunto de élite: Armadura para guerreros de Gladiador carmesí"] = {
467697,
},
["Arsenal: Armas de Aspirante carmesí"] = {
467698,
},
["Arsenal: Armas de Gladiador carmesí"] = {
467699,
},
["Arsenal de élite: Armas de Gladiador carmesí"] = {
467700,
},
["Centro de atención"] = {
467730,
},
["Farol de vrykul indomable"] = {
467767,
},
["Nudillos fundidos del capo"] = {
467774,
},
["Establecer mapa de piedra angular: Operación: Compuerta"] = {
467808,
},
["Conjunto: Armadura de tela de Aspirante obsidiana"] = {
467943,
},
["Conjunto: Armadura de cuero de Aspirante obsidiana"] = {
467944,
},
["Conjunto: Armadura de anillas de Aspirante obsidiana"] = {
467945,
},
["Conjunto: Armadura de placas de Aspirante obsidiana"] = {
467946,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador obsidiana"] = {
467947,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador obsidiana"] = {
467948,
},
["Conjunto: Armadura para druidas de Gladiador obsidiana"] = {
467949,
},
["Conjunto: Armadura para evocadores de Gladiador obsidiana"] = {
467950,
},
["Conjunto: Armadura para cazadores de Gladiador obsidiana"] = {
467951,
},
["Conjunto: Armadura para magos de Gladiador obsidiana"] = {
467952,
},
["Conjunto: Armadura para monjes de Gladiador obsidiana"] = {
467953,
},
["Conjunto: Armadura para paladines de Gladiador obsidiana"] = {
467954,
},
["Conjunto: Armadura para sacerdotes de Gladiador obsidiana"] = {
467955,
},
["Conjunto: Armadura para pícaros de Gladiador obsidiana"] = {
467956,
},
["Conjunto: Armadura para chamanes de Gladiador obsidiana"] = {
467957,
},
["Conjunto: Armadura para brujos de Gladiador obsidiana"] = {
467958,
},
["Conjunto: Armadura para guerreros de Gladiador obsidiana"] = {
467959,
},
["Conjunto de élite: Armadura para caballeros de la muerte de Gladiador obsidiana"] = {
467960,
},
["Conjunto de élite: Armadura para cazadores de demonios de Gladiador obsidiana"] = {
467961,
},
["Conjunto de élite: Armadura para druidas de Gladiador obsidiana"] = {
467962,
},
["Conjunto de élite: Armadura para evocadores de Gladiador obsidiana"] = {
467963,
},
["Conjunto de élite: Armadura para cazadores de Gladiador obsidiana"] = {
467964,
},
["Conjunto de élite: Armadura para magos de Gladiador obsidiana"] = {
467965,
},
["Conjunto de élite: Armadura para monjes de Gladiador obsidiana"] = {
467966,
},
["Conjunto de élite: Armadura para paladines de Gladiador obsidiana"] = {
467967,
},
["Conjunto de élite: Armadura para sacerdotes de Gladiador obsidiana"] = {
467968,
},
["Conjunto de élite: Armadura para pícaros de Gladiador obsidiana"] = {
467969,
},
["Conjunto de élite: Armadura para chamanes de Gladiador obsidiana"] = {
467970,
},
["Conjunto de élite: Armadura para brujos de Gladiador obsidiana"] = {
467971,
},
["Conjunto de élite: Armadura para guerreros de Gladiador obsidiana"] = {
467972,
},
["Arsenal: Armas de Gladiador obsidiana"] = {
467973,
467974,
},
["Disfraz de gángster de Minahonda"] = {
467987,
},
["Arsenal de élite: Armas de Gladiador obsidiana"] = {
468006,
},
["Misil con correa para la espalda"] = {
468016,
},
["Runa lazotormenta de invocarrunas"] = {
468033,
},
["Orbe del dominaolas mareaoscura"] = {
468034,
},
["Cráneo pirata maldito"] = {
468035,
},
["Cartera triunfante de emblemas de Minahonda tallados"] = {
468040,
},
["Paquete de celebración de emblemas de Minahonda rúnicos"] = {
468045,
},
["Arpeo goblin"] = {
468063,
},
["Magnetomeca de Chatamaestro"] = {
468068,
},
["Conjunto: Armadura de tela de Aspirante glauco"] = {
468085,
},
["Conjunto: Armadura de cuero de Aspirante glauco"] = {
468086,
},
["Conjunto: Armadura de malla de Aspirante glauco"] = {
468087,
},
["Conjunto: Armadura de placas de Aspirante glauco"] = {
468088,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador glauco"] = {
468089,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador glauco"] = {
468090,
},
["Conjunto: Armadura para druidas de Gladiador glauco"] = {
468091,
},
["Conjunto: Armadura para evocadores de Gladiador glauco"] = {
468092,
},
["Conjunto: Armadura para cazadores de Gladiador glauco"] = {
468093,
},
["Conjunto: Armadura para magos de Gladiador glauco"] = {
468094,
},
["Conjunto: Armadura para monjes de Gladiador glauco"] = {
468095,
},
["Conjunto: Armadura para paladines de Gladiador glauco"] = {
468096,
},
["Conjunto: Armadura para sacerdotes de Gladiador glauco"] = {
468097,
},
["Conjunto: Armadura para pícaros de Gladiador glauco"] = {
468098,
},
["Conjunto: Armadura para chamanes de Gladiador glauco"] = {
468099,
},
["Conjunto: Armadura para brujos de Gladiador glauco"] = {
468100,
},
["Conjunto: Armadura para guerreros de Gladiador glauco"] = {
468101,
},
["Conjunto de élite: Armadura para caballeros de la muerte de Gladiador glauco"] = {
468102,
},
["Conjunto de élite: Armadura para cazadores de demonios de Gladiador glauco"] = {
468103,
},
["Conjunto de élite: Armadura para druidas de Gladiador glauco"] = {
468104,
},
["Conjunto de élite: Armadura para evocadores de Gladiador glauco"] = {
468105,
},
["Conjunto de élite: Armadura para cazadores de Gladiador glauco"] = {
468106,
},
["Conjunto de élite: Armadura para magos de Gladiador glauco"] = {
468107,
},
["Conjunto de élite: Armadura para monjes de Gladiador glauco"] = {
468108,
},
["Conjunto de élite: Armadura para paladines de Gladiador glauco"] = {
468109,
},
["Conjunto de élite: Armadura para sacerdotes de Gladiador glauco"] = {
468110,
},
["Conjunto de élite: Armadura para pícaros de Gladiador glauco"] = {
468111,
},
["Conjunto de élite: Armadura para chamanes de Gladiador glauco"] = {
468112,
},
["Conjunto de élite: Armadura para brujos de Gladiador glauco"] = {
468113,
},
["Conjunto de élite: Armadura para guerreros de Gladiador glauco"] = {
468114,
},
["Arsenal: Armas de Gladiador glauco"] = {
468115,
468116,
},
["Arsenal de élite: Armas de Gladiador glauco"] = {
468117,
},
["Faltriquera de emblemas de Minahonda deteriorados"] = {
468148,
},
["Cartera de emblemas de Minahonda tallados"] = {
468151,
},
["Paquete de emblemas de Minahonda rúnicos"] = {
468153,
},
["Conjunto glorioso de emblemas de Minahonda dorados"] = {
468158,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Reven"] = {
468186,
},
["Víbora del cielo leñosa"] = {
468205,
},
["Viborita del cielo leñosa"] = {
468228,
},
["Silla de patio cómoda"] = {
468291,
},
["Succionador de Karazhan"] = {
468338,
},
["Alfombra de tejido de hechizos voladora"] = {
468353,
},
["Ignición astral"] = {
468717,
},
["Abrir cofre de objetos perdidos"] = {
468732,
},
["Cuerno de Sentencia"] = {
468739,
},
["Ahuyentar sombras"] = {
468827,
},
["Bola maravillosa"] = {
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
["Crear pieza para piernas"] = {
469457,
},
["Estandarte templado de los algari"] = {
469612,
},
["Estandarte premiado de los algari"] = {
469613,
},
["Estandarte desligado de los algari"] = {
469614,
},
["Estandarte de los algari de [Temporada]"] = {
469615,
},
["Estandarte prestigioso de campeón forjado"] = {
469616,
},
["Estandarte prestigioso de campeón premiado"] = {
469617,
},
["Estandarte prestigioso de campeón astral"] = {
469618,
},
["Estandarte prestigioso de campeón de [Temporada]"] = {
469619,
},
["Regar planta"] = {
469643,
},
["Conjunto: Atavío de Vinculahechizos de Gelidar"] = {
469657,
},
["Placa de batalla de rabioso de Jotunheim"] = {
469658,
},
["Placa de batalla de libramorte Ymirjar"] = {
469659,
},
["Conjunto: Kit de explorador Brunnhildar"] = {
469660,
},
["Conjunto: Ajuar de acechador Drakkari"] = {
469661,
},
["Conjunto: Vestimentas de brujo Sombraluna"] = {
469663,
},
["Conjunto: Vestiduras de sacerdote Auchenai"] = {
469664,
},
["Conjunto: Vestiduras de anacoreta Telhamant"] = {
469665,
},
["Conjunto: Equipo de batalla de místico Puño de Roca"] = {
469666,
},
["Conjunto: Equipo de batalla de ensalmador Cenarion"] = {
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
["Caja de engranajes de gólem"] = {
469915,
},
["Runa de llamamiento de Drog'rel"] = {
469922,
},
["Ferromazo fundido"] = {
469933,
},
["Báculo de sabiduría orientador"] = {
469936,
},
["Punta flamígera"] = {
469951,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["Gran botón rojo de Torq"] = {
470042,
470286,
},
["Dejar la tormenta"] = {
470530,
},
["Daga abrasadora"] = {
470634,
},
["Lujo máximo de Tragonublo"] = {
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
["Glifo de familiar arcano"] = {
470970,
},
["Estabilizador de biodomo"] = {
470993,
},
["Piloto de Fogorrex"] = {
471057,
471142,
},
["Control de rugemotores"] = {
471058,
471059,
},
["Lo mejor de lo mejor"] = {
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
["Megaimán de Chatamaestro"] = {
471211,
471212,
},
["Entrega de botellas del Gallagio"] = {
471213,
471214,
},
["Mochivoladora de piloto de pruebas"] = {
471383,
},
["Fulgurejo"] = {
471479,
},
["Ascensión enérgica"] = {
471528,
},
["Zumbeja puntual"] = {
471538,
},
["Energizante de Rob"] = {
471548,
},
["Thrayir, Ojos de la sirena"] = {
471562,
},
["Radio beat"] = {
471567,
},
["Disfraz de negociante"] = {
471610,
},
["Ataque combinado"] = {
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
["Garfagarfio"] = {
471696,
},
["Regalo portentoso"] = {
471751,
},
["Conjunto: Armadura de tela de Aspirante forjado"] = {
471764,
},
["Conjunto: Armadura de cuero de Aspirante forjado"] = {
471765,
},
["Conjunto: Armadura de malla de Aspirante forjado"] = {
471766,
},
["Conjunto: Armadura de placas de Aspirante forjado"] = {
471767,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador forjado"] = {
471768,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador forjado"] = {
471769,
},
["Conjunto: Armadura para druidas de Gladiador forjado"] = {
471770,
},
["Conjunto: Armadura para evocadores de Gladiador forjado"] = {
471771,
},
["Conjunto: Armadura para cazadores de Gladiador forjado"] = {
471772,
},
["Conjunto: Armadura para magos de Gladiador forjado"] = {
471773,
},
["Conjunto: Armadura para monjes de Gladiador forjado"] = {
471774,
},
["Conjunto: Armadura para paladines de Gladiador forjado"] = {
471775,
},
["Conjunto: Armadura para sacerdotes de Gladiador forjado"] = {
471776,
},
["Conjunto: Armadura para pícaros de Gladiador forjado"] = {
471777,
},
["Conjunto: Armadura para chamanes de Gladiador forjado"] = {
471778,
},
["Conjunto: Armadura para brujos de Gladiador forjado"] = {
471779,
},
["Conjunto: Armadura para guerreros de Gladiador forjado"] = {
471780,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador forjado de élite"] = {
471781,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador forjado de élite"] = {
471782,
},
["Conjunto: Armadura para druidas de Gladiador forjado de élite"] = {
471783,
},
["Conjunto: Armadura para evocadores de Gladiador forjado de élite"] = {
471784,
},
["Conjunto: Armadura para cazadores de Gladiador forjado de élite"] = {
471785,
},
["Conjunto: Armadura para magos de Gladiador forjado de élite"] = {
471786,
},
["Conjunto: Armadura para monjes de Gladiador forjado de élite"] = {
471787,
},
["Conjunto: Armadura para paladines de Gladiador forjado de élite"] = {
471788,
},
["Conjunto: Armadura para sacerdotes de Gladiador forjado de élite"] = {
471789,
},
["Conjunto: Armadura para pícaros de Gladiador forjado de élite"] = {
471790,
},
["Conjunto: Armadura para chamanes de Gladiador forjado de élite"] = {
471791,
},
["Conjunto: Armadura para brujos de Gladiador forjado de élite"] = {
471792,
},
["Conjunto: Armadura para guerreros de Gladiador forjado de élite"] = {
471793,
},
["Conjunto: Armadura de tela de Aspirante premiado"] = {
471794,
},
["Conjunto: Armadura de cuero de Aspirante premiado"] = {
471795,
},
["Conjunto: Armadura de malla de Aspirante premiado"] = {
471796,
},
["Parloro"] = {
471798,
},
["Conjunto: Armadura de placas de Aspirante premiado"] = {
471812,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador premiado"] = {
471813,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador premiado"] = {
471814,
},
["Conjunto: Armadura para druidas de Gladiador premiado"] = {
471815,
},
["Conjunto: Armadura para evocadores de Gladiador premiado"] = {
471816,
},
["Conjunto: Armadura para cazadores de Gladiador premiado"] = {
471817,
},
["Conjunto: Armadura para magos de Gladiador premiado"] = {
471818,
},
["Conjunto: Armadura para monjes de Gladiador premiado"] = {
471819,
},
["Conjunto: Armadura para paladines de Gladiador premiado"] = {
471820,
},
["Conjunto: Armadura para sacerdotes de Gladiador premiado"] = {
471821,
},
["Conjunto: Armadura para pícaros de Gladiador premiado"] = {
471822,
},
["Conjunto: Armadura para chamanes de Gladiador premiado"] = {
471823,
},
["Conjunto: Armadura para brujos de Gladiador premiado"] = {
471824,
},
["Conjunto: Armadura para guerreros de Gladiador premiado"] = {
471825,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador premiado de élite"] = {
471826,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador premiado de élite"] = {
471827,
},
["Conjunto: Armadura para druidas de Gladiador premiado de élite"] = {
471828,
},
["Conjunto: Armadura para evocadores de Gladiador premiado de élite"] = {
471829,
},
["Conjunto: Armadura para cazadores de Gladiador premiado de élite"] = {
471830,
},
["Conjunto: Armadura para magos de Gladiador premiado de élite"] = {
471831,
},
["Conjunto: Armadura para monjes de Gladiador premiado de élite"] = {
471832,
},
["Conjunto: Armadura para paladines de Gladiador premiado de élite"] = {
471833,
},
["Conjunto: Armadura para sacerdotes de Gladiador premiado de élite"] = {
471834,
},
["Conjunto: Armadura para pícaros de Gladiador premiado de élite"] = {
471835,
},
["Conjunto: Armadura para chamanes de Gladiador premiado de élite"] = {
471836,
},
["Conjunto: Armadura para brujos de Gladiador premiado de élite"] = {
471837,
},
["Conjunto: Armadura para guerreros de Gladiador premiado de élite"] = {
471838,
},
["Rata de laboratorio"] = {
471895,
},
["Masticón"] = {
471899,
},
["Gafas"] = {
471900,
},
["Andrajín"] = {
471901,
},
["Risitas"] = {
471903,
},
["Mimilón"] = {
471904,
},
["Chucho"] = {
471907,
},
["Puñomisil"] = {
471918,
},
["Muevebarriles de Aguasnegras"] = {
471920,
},
["Empresario de Ventura"] = {
471921,
},
["Sr. ABISMAL"] = {
471922,
},
["Zapador de uso personal"] = {
471923,
},
["Lacayo Bonvapor"] = {
471924,
},
["Portachatarra Pantoque"] = {
471925,
},
["Mini Fogorrex"] = {
471933,
},
["Megamecagorila"] = {
471935,
},
["Mecasaurio carmesí"] = {
471939,
},
["Profesor Puñetazos"] = {
471940,
},
["Mecataltuza"] = {
471941,
},
["Mecasaurio rompeolas"] = {
471942,
},
["Mecasaurio veridiano"] = {
471944,
},
["Mini Torq"] = {
471945,
},
["Polluelo de hierro"] = {
471946,
},
["Conjunto: Armadura de tela de Aspirante astral"] = {
471959,
},
["Conjunto: Armadura de cuero de Aspirante astral"] = {
471960,
},
["Conjunto: Armadura de malla de Aspirante astral"] = {
471961,
},
["Conjunto: Armadura de placas de Aspirante astral"] = {
471962,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador astral"] = {
471963,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador astral"] = {
471964,
},
["Conjunto: Armadura para druidas de Gladiador astral"] = {
471965,
},
["Conjunto: Armadura para evocadores de Gladiador astral"] = {
471966,
},
["Conjunto: Armadura para cazadores de Gladiador astral"] = {
471967,
},
["Conjunto: Armadura para magos de Gladiador astral"] = {
471968,
},
["Conjunto: Armadura para monjes de Gladiador astral"] = {
471969,
},
["Conjunto: Armadura para paladines de Gladiador astral"] = {
471970,
},
["Conjunto: Armadura para sacerdotes de Gladiador astral"] = {
471971,
},
["Conjunto: Armadura para pícaros de Gladiador astral"] = {
471972,
},
["Conjunto: Armadura para chamanes de Gladiador astral"] = {
471973,
},
["Conjunto: Armadura para brujos de Gladiador astral"] = {
471974,
},
["Conjunto: Armadura para guerreros de Gladiador astral"] = {
471975,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador astral de élite"] = {
471976,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador astral de élite"] = {
471977,
},
["Conjunto: Armadura para druidas de Gladiador astral de élite"] = {
471978,
},
["Conjunto: Armadura para evocadores de Gladiador astral de élite"] = {
471979,
},
["Conjunto: Armadura para cazadores de Gladiador astral de élite"] = {
471980,
},
["Conjunto: Armadura para magos de Gladiador astral de élite"] = {
471981,
},
["Conjunto: Armadura para monjes de Gladiador astral de élite"] = {
471982,
},
["Conjunto: Armadura para paladines de Gladiador astral de élite"] = {
471983,
},
["Conjunto: Armadura para sacerdotes de Gladiador astral de élite"] = {
471984,
},
["Conjunto: Armadura para pícaros de Gladiador astral de élite"] = {
471985,
},
["Conjunto: Armadura para chamanes de Gladiador astral de élite"] = {
471986,
},
["Conjunto: Armadura para brujos de Gladiador astral de élite"] = {
471987,
},
["Conjunto: Armadura para guerreros de Gladiador astral de élite"] = {
471988,
},
["Arsenal: Armas de Aspirante forjado"] = {
472010,
},
["Arsenal: Armas de Gladiador forjado"] = {
472011,
},
["Arsenal: Armas de Gladiador forjado de élite"] = {
472012,
},
["Arsenal: Armas de Aspirante premiado"] = {
472013,
},
["Arsenal: Armas de Gladiador premiado"] = {
472014,
},
["Arsenal: Armas de Gladiador premiado de élite"] = {
472015,
},
["Reserva de Minahonda"] = {
472017,
},
["Arsenal: Armas de Aspirante astral"] = {
472021,
},
["Arsenal: Armas de Gladiador astral"] = {
472022,
},
["Arsenal: Armas de Gladiador astral de élite"] = {
472023,
},
["Chau Sangre"] = {
1219478,
},
["Turbodrenador 5000"] = {
472125,
},
["Murciélago vil de Gladiador astral"] = {
472157,
},
["Manchitas"] = {
472194,
},
["Módulo de reubicación"] = {
1217281,
},
["Lanzador lunar"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Rosa viva"] = {
472439,
},
["Conjunto: Sobrehombros profundamente sentimentales"] = {
472477,
},
["Escoba de bruja del amor"] = {
472479,
},
["Escoba de Lunargenta"] = {
472487,
1263739,
},
["Escoba de bruja del crepúsculo"] = {
472488,
},
["Escoba de bruja del cielo"] = {
472489,
},
["Contratación"] = {
472491,
472612,
472613,
472614,
},
["Conjunto: Sobrehombros sentimentales de bruja del cielo"] = {
472509,
},
["Conjunto: Sobrehombros sentimentales de bruja del crepúsculo"] = {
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
["Reinaldo"] = {
472536,
},
["Instalar"] = {
472615,
472616,
472617,
472618,
472619,
472620,
},
["¡Plof!"] = {
1215906,
},
["Inspección de S3GUR1D4D"] = {
472737,
},
["Oda a la Rompeolas"] = {
472752,
},
["Cortar insecto en trozos"] = {
472756,
},
["Contenedor de viscosidad de alta rentabilidad"] = {
472770,
},
["Cajón de viscosidad de mediana rentabilidad"] = {
472772,
},
["Caja de viscosidad de baja rentabilidad"] = {
472773,
},
["Utilidad: Grieta del Vacío"] = {
472869,
},
["Guante G.R.A.V."] = {
472908,
},
["¡Ardeee!"] = {
472989,
},
["Conjunto: Vestimentas de los cielos brillantes"] = {
473025,
},
["Conjunto: Vestimentas de los cielos radiantes"] = {
473026,
},
["Limpia cadáveres"] = {
473069,
},
["[DNT] Blocker"] = {
1247021,
},
["Sabueso de roca Mica"] = {
473127,
},
["Trizaolas antigua de Soweezi"] = {
473137,
},
["Roca embotellada"] = {
473163,
},
["Trizaolas goblin de bronce"] = {
473188,
},
["Errante Liu"] = {
473300,
},
["Dispersor de feromonas"] = {
473353,
474034,
},
["Reconfiguración al lanzamiento de hechizos"] = {
473400,
},
["Reconfiguración al combate cuerpo a cuerpo"] = {
473401,
},
["G.O.L.E.M Jr."] = {
473407,
},
["Jugo de trote"] = {
473434,
},
["Hedor de putribranquias"] = {
473468,
},
["Pila de basura de Jani"] = {
473472,
},
["Nulobomba"] = {
473548,
},
["Meeksi pelocrespo"] = {
473739,
},
["Meeksi patasuave"] = {
473741,
},
["Meeksi patarrodante"] = {
473743,
},
["Meeksi peluchái"] = {
473744,
},
["Meeksi robabrebaje"] = {
473745,
},
["Ropajes de relojería cobalto"] = {
473777,
},
["Ropajes de relojería dorados"] = {
473778,
},
["Ropajes de relojería verdes"] = {
473779,
},
["Ropajes de relojería violeta"] = {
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
["Guau-guau a cuerda"] = {
473942,
},
["Ladrador a cuerda"] = {
473945,
},
["\"Patito amigo\""] = {
473953,
},
["Kaja'Cola eXtrema"] = {
473977,
},
["Megalata de Kaja'Cola eXtrema"] = {
473978,
},
["Multipaquete de Kaja'Cola"] = {
473980,
},
["Boca de dragón prismático"] = {
474086,
},
["Alijo de suministros de Cristalia"] = {
474100,
},
["Bocadillo para boca de dragón verde azulado"] = {
474103,
},
["Bocadillo para boca de dragón lodoso"] = {
474106,
},
["Bocadillo para boca de dragón entintado"] = {
474108,
},
["Bocadillo para boca de dragón estofado en Kaja'Cola"] = {
474109,
},
["Bocadillo para boca de dragón imbuido de la tormenta"] = {
474110,
},
["Bocadillo para boca de dragón real"] = {
474111,
},
["Bocadillo para boca de dragón carmesí"] = {
474112,
},
["Bocadillo para boca de dragón arenoso"] = {
474113,
},
["Invocar a Plumaval"] = {
474121,
474650,
474651,
474652,
},
["Disfraz de surcabismos"] = {
474420,
},
["Ropajes del Festival Lunar"] = {
474638,
},
["Ropajes del Festival Lunar - Rosa"] = {
474639,
},
["Ropajes del Festival Lunar - Púrpura"] = {
474640,
},
["Ropajes del Festival Lunar - Verde azulado"] = {
474641,
},
["Utilidad: Invocar a Plumaval"] = {
474653,
},
["Desbloquear gruñoncito"] = {
474688,
},
["Dr. Sanatarra"] = {
1213303,
1213431,
},
["Códice del Archivista"] = {
1213428,
},
["Lente de casa de la risa"] = {
1213432,
1214603,
},
["Granada pegoblinosa"] = {
1213437,
1214609,
},
["Glifo de disparo de pistola crepuscular"] = {
1213512,
1213581,
},
["Glifo de disparo de pistola dorado"] = {
1213514,
1213582,
},
["Glifo de disparo de pistola de almirante"] = {
1213515,
1213583,
},
["Glifo de disparo de pistola Aspafresno"] = {
1213517,
1213561,
},
["Dispensador de bombalones automático"] = {
1234022,
},
["Glifo de disparo de pistola Velasangre"] = {
1213584,
},
["Interpretación sagrada"] = {
1213974,
},
["Neumáticos 22H"] = {
1213620,
},
["Equipo inicial de surcabismos"] = {
1213630,
1246296,
1269869,
1298425,
},
["Bolsa sorpresa decorativa de surcabismos"] = {
1213632,
1246295,
1269871,
1316982,
},
["Flamenco de jardín decorativo"] = {
1213663,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Unidad de reciclaje principal"] = {
1213757,
1213760,
1214704,
},
["Rugechasquido"] = {
1213821,
},
["Escarabites"] = {
1213831,
},
["Conjunto: Panoplia de ceratejido sin prender"] = {
1213839,
},
["Conjunto: Caparazón micónico"] = {
1213840,
},
["Conjunto: Cadenas del mar estigio"] = {
1213842,
},
["Conjunto: Égida de estrellas ocultas"] = {
1213843,
},
["Arsenal: Armamento de Cristalia"] = {
1213858,
},
["Domador de pelucháis"] = {
1213903,
},
["Patarrodante panzallena"] = {
1213933,
},
["Himno de la Llama"] = {
1213975,
},
["Llevando bomba de telaraña"] = {
1214026,
},
["Tesoro pirata chamuscado por la tormenta"] = {
1214033,
},
["Combinar megamecapoderes"] = {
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
["Registro de sacredito"] = {
1214287,
},
["[DNT] Game Points"] = {
1214354,
},
["Conjunto: Vestimentas de escriba de runas"] = {
1214435,
},
["Conjunto: Traje de explorador sanguíneo"] = {
1214436,
},
["Conjunto: Atavío desuellahidras"] = {
1214437,
},
["Conjunto: Armadura rompemareas"] = {
1214438,
},
["Conjunto: Ropajes de farolero aventurero"] = {
1214439,
},
["Conjunto: Ropajes de caminante sagrado"] = {
1214441,
},
["Conjunto: Prendas de ocio de playa paradisíaca"] = {
1214443,
},
["Conjunto: Ropas asoleadas"] = {
1214444,
},
["Conjunto: Traje de brutón oxidado"] = {
1214445,
},
["Conjunto: Prendas de ocio para pasear en los Mares del Sur"] = {
1214446,
},
["Conjunto: Prendas de atuendo salvaje"] = {
1214447,
},
["Conjunto: Uniforme de embajador despierto"] = {
1214450,
},
["Conjunto: Atuendo de friegasentina"] = {
1214488,
},
["Conjunto: Atuendo de marinero robado"] = {
1214489,
},
["Conjunto: Atuendo manchado de sal"] = {
1214490,
},
["Escritorio de bolsillo"] = {
1214519,
},
["Explosión arándana deluxe"] = {
1214551,
1248417,
},
["Estallido de ostras omega"] = {
1214555,
1248415,
},
["Apocalipsis naranja definitivo"] = {
1214556,
1248410,
},
["Locura mangoro suprema"] = {
1214574,
1248416,
},
["Sabor original clásico de Kaja"] = {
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
["Llave rúnica de torbellino"] = {
1214592,
},
["Llave rúnica atronadora"] = {
1214593,
},
["Amplificador de mecanonúcleo"] = {
1214787,
},
["Equipamiento de cohete a biocombustible"] = {
1214882,
},
["Atracacielos del ocaso"] = {
1214920,
},
["Maxidestructor3000"] = {
1214939,
1214941,
},
["Desgarrador ur'zul"] = {
1214940,
},
["Cría de Sinestra"] = {
1214946,
},
["Quilen de melena cobriza"] = {
1214974,
},
["Mage Fire 11.1 Class Set 2pc"] = {
1215132,
},
["Mage Frost 11.1 Class Set 2pc"] = {
1215133,
},
["Mage Arcane 11.1 Class Set 2pc"] = {
1215136,
},
["Putter preciado de papá"] = {
1215238,
},
["Conjunto: Vestimentas de la arboleda retorcida"] = {
1215252,
},
["Conjunto: Placa de batalla de zelote crepuscular"] = {
1215261,
},
["Conjunto: Aspecto de cazador crepuscular"] = {
1215262,
},
["Conjunto: Atavío de acólito crepuscular"] = {
1215263,
},
["Conjunto: Vestimentas de sacerdote de Karabor"] = {
1215307,
},
["Conjunto: Atavío de artificiero de Shattrath"] = {
1215310,
},
["Conjunto: Equipo de cacería de acecharriscos de Gorgrond"] = {
1215311,
},
["Conjunto: Placa de guardia de anacoreta de Sombraluna"] = {
1215314,
},
["Mecamiga Maya"] = {
1215317,
},
["Priest Holy 11.1 Class Set 2pc"] = {
1215319,
},
["Conjunto: Aspecto de acechador invasor"] = {
1215340,
},
["Conjunto: Equipo de ensalmador de batalla de la Costa Quebrada"] = {
1215342,
},
["Conjunto: Equipo de cazador de dracos"] = {
1215343,
},
["Conjunto: Equipo de batalla de guerrero drekirjar"] = {
1215344,
},
["Regoblinizador atómico"] = {
1215362,
},
["Latas frías disponibles"] = {
1215364,
},
["Amante de la Kaja'Cola"] = {
1215373,
},
["Reserva especial Toquesol"] = {
1219518,
},
["Chasis de archivista"] = {
1215422,
},
["Cajón de suministros despierto"] = {
1215461,
},
["Fragmento de bóveda brillante"] = {
1215470,
},
["Sortija de Cyrce"] = {
1215495,
},
["Priest Discipline 11.1 Class Set 2pc"] = {
1215500,
},
["Druid Restoration 11.1 Class Set 2pc"] = {
1215502,
},
["Paladin Holy 11.1 Class Set 2pc"] = {
1215533,
},
["Shaman Restoration 11.1 Class Set 2pc"] = {
1215538,
},
["Monk Mistweaver 11.1 Class Set 2pc"] = {
1215543,
},
["Evoker Preservation 11.1 Class Set 2pc"] = {
1215549,
},
["Fuegos artificiales de explosión inminente"] = {
1215564,
},
["¡Corta el cable!"] = {
1215566,
},
["Monk Mistweaver 11.1 Class Set 4pc"] = {
1215609,
},
["Evoker Preservation 11.1 Class Set 4pc"] = {
1215610,
},
["Shaman Restoration 11.1 Class Set 4pc"] = {
1215611,
},
["Paladin Holy 11.1 Class Set 4pc"] = {
1215613,
},
["Druid Restoration 11.1 Class Set 4pc"] = {
1215619,
},
["Priest Discipline 11.1 Class Set 4pc"] = {
1215621,
},
["Priest Holy 11.1 Class Set 4pc"] = {
1215623,
},
["Mage Arcane 11.1 Class Set 4pc"] = {
1215624,
},
["Mage Frost 11.1 Class Set 4pc"] = {
1215629,
},
["Mage Fire 11.1 Class Set 4pc"] = {
1215632,
},
["Hunter Marksmanship 11.1 Class Set 2pc"] = {
1215633,
},
["Hunter Beast Mastery 11.1 Class Set 2pc"] = {
1215634,
},
["Hunter Beast Mastery 11.1 Class Set 4pc"] = {
1215644,
},
["Hunter Marksmanship 11.1 Class Set 4pc"] = {
1215645,
},
["Shaman Elemental 11.1 Class Set 2pc"] = {
1215675,
},
["Shaman Elemental 11.1 Class Set 4pc"] = {
1215676,
},
["Warlock Affliction 11.1 Class Set 2pc"] = {
1215678,
},
["Warlock Demonology 11.1 Class Set 2pc"] = {
1215679,
},
["Warlock Destruction 11.1 Class Set 2pc"] = {
1215680,
},
["Warlock Destruction 11.1 Class Set 4pc"] = {
1215681,
},
["Warlock Demonology 11.1 Class Set 4pc"] = {
1215682,
},
["Warlock Affliction 11.1 Class Set 4pc"] = {
1215683,
},
["Evoker Devastation 11.1 Class Set 2pc"] = {
1215687,
},
["Evoker Augmentation 11.1 Class Set 2pc"] = {
1215689,
},
["Evoker Augmentation 11.1 Class Set 4pc"] = {
1215691,
},
["Evoker Devastation 11.1 Class Set 4pc"] = {
1215692,
},
["Druid Balance 11.1 Class Set 2pc"] = {
1215695,
},
["Druid Balance 11.1 Class Set 4pc"] = {
1215698,
},
["Priest Shadow 11.1 Class Set 2pc"] = {
1215702,
},
["Priest Shadow 11.1 Class Set 4pc"] = {
1215703,
},
["Paladin Retribution 11.1 Class Set 2pc"] = {
1215707,
},
["Paladin Retribution 11.1 Class Set 4pc"] = {
1215709,
},
["Shaman Enhancement 11.1 Class Set 2pc"] = {
1215710,
},
["Shaman Enhancement 11.1 Class Set 4pc"] = {
1215712,
},
["Warrior Arms 11.1 Class Set 2pc"] = {
1215713,
},
["Warrior Fury 11.1 Class Set 2pc"] = {
1215714,
},
["Warrior Fury 11.1 Class Set 4pc"] = {
1215715,
},
["Warrior Arms 11.1 Class Set 4pc"] = {
1215716,
},
["Monk Windwalker 11.1 Class Set 2pc"] = {
1215717,
},
["Monk Windwalker 11.1 Class Set 4pc"] = {
1215718,
},
["Rogue Assassination 11.1 Class Set 2pc"] = {
1215719,
},
["Rogue Outlaw 11.1 Class Set 2pc"] = {
1215720,
},
["Rogue Subtlety 11.1 Class Set 2pc"] = {
1215721,
},
["Rogue Subtlety 11.1 Class Set 4pc"] = {
1215722,
},
["Rogue Assassination 11.1 Class Set 4pc"] = {
1215724,
},
["Rogue Outlaw 11.1 Class Set 4pc"] = {
1215725,
},
["Death Knight Unholy 11.1 Class Set 2pc"] = {
1215726,
},
["Death Knight Frost 11.1 Class Set 2pc"] = {
1215727,
},
["Death Knight Unholy 11.1 Class Set 4pc"] = {
1215728,
},
["Death Knight Frost 11.1 Class Set 4pc"] = {
1215729,
},
["Hunter Survival 11.1 Class Set 2pc"] = {
1215730,
},
["Demon Hunter Havoc 11.1 Class Set 2pc"] = {
1215731,
},
["Sacrificio necesario"] = {
1215732,
},
["Druid Feral 11.1 Class Set 2pc"] = {
1215734,
},
["Druid Feral 11.1 Class Set 4pc"] = {
1215735,
},
["Druid Guardian 11.1 Class Set 2pc"] = {
1215986,
},
["Paladin Protection 11.1 Class Set 2pc"] = {
1215987,
},
["Druid Guardian 11.1 Class Set 4pc"] = {
1215988,
},
["Paladin Protection 11.1 Class Set 4pc"] = {
1215989,
},
["Demon Hunter Vengeance 11.1 Class Set 2pc"] = {
1215990,
},
["Demon Hunter Vengeance 11.1 Class Set 4pc"] = {
1215991,
},
["Death Knight Blood 11.1 Class Set 2pc"] = {
1215992,
},
["Death Knight Blood 11.1 Class Set 4pc"] = {
1215993,
},
["Warrior Protection 11.1 Class Set 2pc"] = {
1215994,
},
["Warrior Protection 11.1 Class Set 4pc"] = {
1215995,
},
["Monk Brewmaster 11.1 Class Set 2pc"] = {
1215996,
},
["Monk Brewmaster 11.1 Class Set 4pc"] = {
1215997,
},
["Hunter Survival 11.1 Class Set 4pc"] = {
1216064,
},
["Ornamentos de la mariposa perlescente"] = {
1216097,
},
["Sombrero de fuegos artificiales"] = {
1216099,
},
["Lamparita particularmente brillante"] = {
1216112,
},
["Ornamentos de la mariposa primaveral"] = {
1216148,
},
["Ornamentos de la monarca sangrienta"] = {
1216150,
},
["Ornamentos de la mariposa de medianoche"] = {
1216152,
},
["Mejunje impotente"] = {
1216158,
},
["Colocar desatascador explotado"] = {
1216162,
},
["Dado resistente"] = {
1216185,
},
["Eco de N'Zoth"] = {
1216207,
1216213,
1216214,
},
["Artefactos saqueados"] = {
1216235,
},
["Flotador de flamenco distractor"] = {
1216285,
},
["Libro vergonzoso"] = {
1216398,
},
["Dragón nimbo transmutado por el sha"] = {
1216422,
},
["Tigre de montar transmutado por el sha"] = {
1216430,
},
["Juego de té transmutado por el sha"] = {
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
["Halcón de fuego real ardiente"] = {
1216542,
},
["Júbilo"] = {
1216564,
},
["Toxina de colmirrata"] = {
1216603,
1216605,
},
["Bebida energizante sospechosa"] = {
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
["Reloj descartable"] = {
1216749,
},
["GRAN reloj ardiente"] = {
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
["Residuo de aceite ominoso"] = {
1216916,
},
["Add Decor 496 To Storage"] = {
1216931,
},
["Energía etérea"] = {
1217091,
},
["Grímpola de leyenda premiada"] = {
1217166,
},
["Add Decor 495 To Storage"] = {
1217177,
},
["Add Decor 497 To Storage"] = {
1217178,
},
["Recoger silla de madera sólida"] = {
1217181,
},
["Lista de T.A.R.E.A.S."] = {
1217214,
1219241,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1217225,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 1"] = {
1217226,
},
["Tanque triturador goblin"] = {
1217235,
},
["Yegua perdida de la feria enloquecida"] = {
1217340,
},
["Destrero de Luna Negra vivaz"] = {
1217341,
},
["Destrero de Luna Negra violeta"] = {
1217342,
},
["Destrero de Luna Negra níveo"] = {
1217343,
},
["Línea directa de matones de On"] = {
1217356,
1217829,
},
["Atuendo enlodado de morador del bosque"] = {
1217517,
},
["Atuendo mariposa de morador del bosque"] = {
1217591,
},
["Atuendo florecido de morador del bosque"] = {
1217592,
},
["Atuendo enraizado de morador del bosque"] = {
1217593,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["El Gran G"] = {
1217760,
},
["Suplemento Goblinade experimental"] = {
1217891,
},
["Recoger alfombra de lana circular"] = {
1217904,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["Pistola oculta"] = {
1217961,
},
["Corredor libre brillobruma"] = {
1217965,
},
["Mariposa perlescente"] = {
1217994,
},
["Mariposa rubí"] = {
1218012,
},
["Mariposa primaveral"] = {
1218013,
},
["Mensajero de la Corte de la Noche"] = {
1218014,
},
["Caja de seguridad de bisoño"] = {
1218030,
},
["Caracol esmeralda"] = {
1218069,
},
["Conjunto: Kit de máscaras al reverso"] = {
1218079,
},
["Agregar afijo de piedra angular: Pacto de Xal'atath: Púlsar"] = {
1218110,
},
["Estandarte del cártel Pantoque"] = {
1218159,
},
["Estandarte del cártel Bonvapor"] = {
1218160,
},
["Estandarte del cártel Aguasnegras"] = {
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
["Recoger candelabro de hierro forjado con tres velas"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Recoger lámpara de piso de hierro forjado"] = {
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
["Desplegar mecachatarrero"] = {
1218259,
},
["Infestación mental"] = {
1218293,
},
["Agrandante selecto de Tragonublo"] = {
1218297,
},
["Achicante selecto de Tragonublo"] = {
1218300,
},
["Prototipo de autoanunciante"] = {
1218301,
},
["Semental forjado por el Vacío"] = {
1218305,
},
["Madre de manada marcada por el Vacío"] = {
1218306,
},
["Jinete del viento marcado por el Vacío"] = {
1218307,
},
["Modelo de prueba de electropunción"] = {
1218310,
},
["FRESCO selecto de Tragonublo"] = {
1218311,
},
["Gusano sombrío ny'alothano"] = {
1218314,
},
["Corrupción de los Aspectos"] = {
1218316,
},
["Pantera de cristal del Vacío"] = {
1218317,
1226650,
},
["Conjunto: Capa de potencial infinito"] = {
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
["Polluelo de zancaalta marcado por el Vacío"] = {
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
["Hoja de sierra arrojadiza"] = {
1218412,
},
["Sopa de almejas de Minahonda auténtica"] = {
1218414,
},
["Barcaza de pesca personal"] = {
1218420,
},
["Tienda en una caja"] = {
1218435,
},
["Sonrisa de hierro de goblimáquina"] = {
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
["Nunca dejes de explotar"] = {
1218712,
},
["Marcapasos de seforio improvisado"] = {
1218714,
},
["Respiraderos de llamas de K.U.-J.O."] = {
1218716,
1219410,
},
["Conjunto: Atavío del Muerto Elegido"] = {
1218718,
1218719,
1218720,
1218721,
},
["Conjunto: Traje del Muerto Elegido"] = {
1218722,
1218723,
1218724,
1218725,
},
["Conjunto: Cadenas del Muerto Elegido"] = {
1218726,
1218727,
1218728,
1218729,
},
["Conjunto: Placa funeraria del Muerto Elegido"] = {
1218730,
1218731,
1218732,
1218733,
},
["Conjunto: Vestimenta de sabiduría eterna"] = {
1218739,
1218740,
1218741,
1218742,
},
["Conjunto: Vestimentas del Purificador"] = {
1218743,
1218744,
1218745,
1218746,
},
["Conjunto: Legado de Azj'Aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Conjunto: Uniforme de clarividencia"] = {
1218751,
1218752,
1218753,
1218754,
},
["Conjunto: Atuendo del Guardia astral"] = {
1218755,
1218756,
1218757,
1218758,
},
["Conjunto: Uniformes de la disonancia envuelta"] = {
1218759,
1218760,
1218761,
1218762,
},
["Conjunto: Equipo de batalla de espada apocalíptica"] = {
1218763,
1218764,
1218765,
1218766,
},
["Conjunto: Equipo de batalla de Garra de Águila"] = {
1218767,
1218768,
1218769,
1218770,
},
["Conjunto: Atavío de elementos encadenados"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Conjunto: Placa de batalla de vermis terrorífico"] = {
1218776,
1218777,
1218778,
1218779,
},
["Conjunto: Placa de batalla del Señor supremo"] = {
1218780,
1218781,
1218782,
1218783,
},
["Conjunto: Placa de guerra del aspecto de obsidiana"] = {
1218784,
1218785,
1218786,
1218787,
},
["Conjunto: Atavío de la tempestad arcana"] = {
1218788,
1218789,
1218790,
1218791,
},
["Conjunto: Vestimentas de absolución ciega"] = {
1218792,
1218793,
1218794,
1218795,
},
["Conjunto: Vestiduras diabólicas"] = {
1218796,
1218797,
1218798,
1218799,
},
["Conjunto: Armadura de demonicidio"] = {
1218800,
1218801,
1218802,
1218803,
},
["Conjunto: Vestiduras cuoretormenta"] = {
1218804,
1218805,
1218806,
1218807,
},
["Conjunto: Equipo de batalla de Xuen"] = {
1218808,
1218809,
1218810,
1218811,
},
["Conjunto: Armadura del destripador dentado"] = {
1218812,
1218813,
1218814,
1218815,
},
["Conjunto: Armadura acechafieras"] = {
1218816,
1218817,
1218818,
1218819,
},
["Conjunto: Atavío del Rompecielos"] = {
1218820,
1218821,
1218822,
1218823,
},
["Conjunto: Armamentos del guardián de la tumba"] = {
1218824,
1218825,
1218826,
1218827,
},
["Conjunto: Armadura del iluminado radiante"] = {
1218828,
1218829,
1218830,
1218831,
},
["Conjunto: Armadura de acometida titánica"] = {
1218832,
1218833,
1218834,
1218835,
},
["Conjunto: Atavío con vínculo rúnico"] = {
1218836,
1218837,
1218838,
1218839,
},
["Conjunto: Vestiduras del serafín dorado"] = {
1218840,
1218841,
1218842,
1218843,
},
["Conjunto: Atavío de inquisidor siniestro"] = {
1218844,
1218845,
1218846,
1218847,
},
["Conjunto: Vestimentas segaviles"] = {
1218848,
1218849,
1218850,
1218851,
},
["Conjunto: Equipo de batalla de Manto de Oso"] = {
1218852,
1218853,
1218854,
1218855,
},
["Conjunto: Equipo de batalla de Chi-Ji"] = {
1218856,
1218857,
1218858,
1218859,
},
["Conjunto: Atavío del ladronzuelo presto"] = {
1218860,
1218861,
1218862,
1218863,
},
["Conjunto: Aspecto de acechaserpientes"] = {
1218864,
1218865,
1218866,
1218867,
},
["Conjunto: Atuendo de espíritus venerados"] = {
1218868,
1218869,
1218870,
1218871,
},
["Conjunto: Armadura de Medrana"] = {
1218872,
1218873,
1218874,
1218875,
},
["Conjunto: Placa de batalla de vanguardia de la Luz"] = {
1218876,
1218877,
1218878,
1218879,
},
["Conjunto: Equipo de batalla de gigante"] = {
1218880,
1218881,
1218882,
1218883,
},
["Conjunto: Vestimentas de costura vil"] = {
1218884,
},
["Conjunto: Equipo de batalla de maligno abisal"] = {
1218885,
},
["Conjunto: Malla de escamas de ered'ruin"] = {
1218886,
},
["Conjunto: Armadura de placas xorothiana"] = {
1218887,
},
["Conjunto: Vestimentas de los manachamuscados"] = {
1218888,
},
["Conjunto: Telas de terror de bruja de mar"] = {
1218889,
},
["Conjunto: Prendas puestaluna"] = {
1218890,
},
["Conjunto: Equipo de batalla de acechador pielterrible"] = {
1218891,
},
["Conjunto: Abrigo de noctimarea"] = {
1218892,
},
["Conjunto: Cuero óseo del Valle Ámbar"] = {
1218893,
},
["Conjunto: Cadenas de abrazo de la pesadilla"] = {
1218894,
},
["Conjunto: Cadenas de Helheim"] = {
1218895,
},
["Conjunto: Ataduras de vigía oscuro"] = {
1218896,
},
["Conjunto: Placas de plata de Suramar"] = {
1218897,
},
["Conjunto: Metal de explorador de Jandvik"] = {
1218898,
},
["Conjunto: Armadura de placas solares de defensor de línea ley"] = {
1218899,
},
["Conjunto: Vestiduras de almas prestadas"] = {
1218900,
},
["Conjunto: Vestimentas de juramento sanguino"] = {
1218901,
},
["Conjunto: Vestiduras de la eterna noche"] = {
1218902,
},
["Conjunto: Ataduras de carne hambrienta"] = {
1218903,
},
["Conjunto: Pellejos sedientos"] = {
1218904,
},
["Conjunto: Disfraz de acechador nocturno"] = {
1218905,
},
["Conjunto: Armadura del elegido del Padre Cielo"] = {
1218906,
},
["Conjunto: Malla corviacero"] = {
1218907,
},
["Conjunto: Malla de escamas de la noche devoradora"] = {
1218908,
},
["Conjunto: Placa de valor forjada en el honor"] = {
1218909,
},
["Conjunto: Placa de batalla forjada con sangre"] = {
1218910,
},
["Conjunto: Placa vil noctiforjada"] = {
1218911,
},
["Conjunto: Prendas con inscripciones oníricas glaucas"] = {
1218912,
},
["Conjunto: Prendas con inscripciones oníricas abrasadoras"] = {
1218913,
},
["Conjunto: Vestimentas de vigía de los sueños"] = {
1218914,
},
["Conjunto: Vestimentas de buscasueños"] = {
1218915,
},
["Conjunto: Prendas noctirruna"] = {
1218916,
},
["Conjunto: Prendas terraruna"] = {
1218917,
},
["Conjunto: Prendas cielorruna"] = {
1218918,
},
["Conjunto: Protectores de cicatrices dorados de asesino"] = {
1218919,
},
["Conjunto: Protectores de cicatrices plateados de asesino"] = {
1218920,
},
["Conjunto: Equipo de batalla vilensangrentado"] = {
1218921,
},
["Conjunto: Atuendo de batalla de invasor de mares"] = {
1218922,
},
["Conjunto: Atuendo de batalla de invasor de claros"] = {
1218923,
},
["Conjunto: Brigandina cielonato"] = {
1218926,
},
["Conjunto: Brigandina marenato"] = {
1218928,
},
["Conjunto: Escamas de batalla de Jarl"] = {
1218929,
},
["Conjunto: Equipo de cazador de dracos esmeralda"] = {
1218930,
},
["Conjunto: Equipo de cazador de dracos rubí"] = {
1218931,
},
["Conjunto: Escamas marcadas por la vileza"] = {
1218932,
},
["Conjunto: Runimallas nacidas del sol"] = {
1218933,
},
["Conjunto: Dragontina de cumbre alta"] = {
1218934,
},
["Conjunto: Dragontina de la foresta onírica"] = {
1218935,
},
["Conjunto: Dragontina rompetierra"] = {
1218936,
},
["Conjunto: Dragontina de pirodragón"] = {
1218937,
},
["Conjunto: Cuernos de batalla de Jarl"] = {
1218939,
},
["Conjunto: Arnés de guerra de campeón de la tormenta"] = {
1218940,
},
["Conjunto: Arnés de guerra de val'kyr"] = {
1218941,
},
["Conjunto: Placas de guardia esmeralda de defensor del sueño"] = {
1218942,
},
["Conjunto: Placas aladas del campeón de Valhalas"] = {
1218943,
},
["Conjunto: Armadura de aterrademonios argusiana"] = {
1218944,
},
["Conjunto: Cueros estigianos"] = {
1218945,
},
["Conjunto: Vestimentas de sacrificio eredathiano"] = {
1218946,
},
["Conjunto: Placa de batalla dorada de guardia antoriano"] = {
1218947,
},
["Conjunto: Legado de los Templeluz - Oro sagrado"] = {
1218949,
},
["Conjunto: Legado de los Templeluz - Hologemas"] = {
1218950,
},
["Conjunto: Legado de los Templeluz - Venganza carmesí"] = {
1218951,
},
["Conjunto: Legado de los shal'dorei - Rojo viñedo"] = {
1218952,
},
["Conjunto: Atavío de hablarrunas de Hrydshal"] = {
1218953,
},
["Conjunto: Vestiduras del Valle Creciente"] = {
1218954,
},
["Conjunto: Togas reales vino oscuro"] = {
1218955,
},
["Conjunto: Atavío de erudito de línea ley"] = {
1218956,
},
["Conjunto: Pieles de Altamontaña"] = {
1218957,
},
["Conjunto: Cueros Haustvelt"] = {
1218958,
},
["Conjunto: Vestimentas de cuero de marta cibelina"] = {
1218959,
},
["Conjunto: Equipo de Merodeador Llothien"] = {
1218960,
},
["Conjunto: Equipo de batalla de espinas pavorosas"] = {
1218961,
},
["Conjunto: Escamas de eternidad recordada"] = {
1218962,
},
["Conjunto: Armadura de láminas natormento"] = {
1218963,
},
["Conjunto: Escamas de río de Altamontaña"] = {
1218964,
},
["Conjunto: Guardahuesos de Picotrueno"] = {
1218965,
},
["Conjunto: Atuendo de graduado de Nar'thalas"] = {
1218966,
},
["Conjunto: Placa de batalla de Kal'delar"] = {
1218967,
},
["Conjunto: Atavío funerario vrykul"] = {
1218968,
},
["Conjunto: Armadura de tela ariafatal"] = {
1218969,
},
["Conjunto: Armadura de cuero del guardián de Arinor"] = {
1218970,
},
["Conjunto: Armadura de malla del discípulo de Oronaar"] = {
1218971,
},
["Conjunto: Armadura de placas del guardia del pretorio"] = {
1218972,
},
["Conjunto: Atavío del sacerdote quebrado"] = {
1218973,
},
["Conjunto: Cuero pestelunar"] = {
1218974,
},
["Conjunto: Equipo de batalla del destructor de santuarios"] = {
1218975,
},
["Conjunto: Placa de guerra quiebralunar"] = {
1218976,
},
["Conjunto: Sedas estigianas"] = {
1218977,
},
["Conjunto: Placa de batalla garothi"] = {
1218978,
},
["Barronato"] = {
1219102,
},
["Electrocaja de Gigazap"] = {
1219103,
},
["Medicóptero mechaoscura"] = {
1220488,
1220605,
},
["Azote de los Aspectos"] = {
1219265,
},
["Último recurso de residuomante"] = {
1219294,
1219296,
},
["Recoger chimenea de piedra ornamentada"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Patasuave cinéreo"] = {
1219626,
},
["Ponche \"antifuego\""] = {
1219656,
},
["Refresco \"antitemblores\""] = {
1219665,
},
["Cabra de montar negra moteada"] = {
1219705,
},
["Recoger pared estrecha interior de Orgrimmar"] = {
1220524,
},
["Recoger puerta interior de Orgrimmar"] = {
1220525,
},
["Recoger pared interior de Orgrimmar"] = {
1220526,
},
["Recoger pilar interior redondo de Orgrimmar"] = {
1220575,
},
["Recoger pilar interior cuadrado de Orgrimmar"] = {
1220576,
},
["Instalación"] = {
1220584,
1220586,
1220588,
1220591,
},
["Recoger pilar interior de Ventormenta"] = {
1220599,
},
["Recoger pared estrecha interior de Ventormenta"] = {
1220600,
},
["Recoger pared interior de Ventormenta"] = {
1220601,
},
["Recoger puerta interior de Ventormenta"] = {
1220603,
},
["Lata de impulsos"] = {
1220620,
},
["Botella de invisibilidad"] = {
1220621,
},
["Vial sanador"] = {
1220625,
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
["Revitalización misteriosa"] = {
1220736,
},
["Torq portátil"] = {
1220759,
},
["Fogorrex portátil"] = {
1220768,
},
["Tarifa de buscador"] = {
1220833,
1220837,
1220838,
1220839,
},
["Cangrebum"] = {
1220834,
},
["Redireccionador de tuberías del Gallagio"] = {
1220840,
},
["Conflagración misteriosa"] = {
1220872,
},
["Choque del sistema misterioso"] = {
1220895,
},
["Add Decor 562 To Storage"] = {
1220986,
},
["Piedra bum de gran jugador del Gallagio"] = {
1220989,
},
["Escarchina misteriosa"] = {
1220992,
},
["Tembloresquirlas misteriosas"] = {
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
["K'arroc resplandeciente"] = {
1221132,
},
["Lodo ritual espiralado"] = {
1221145,
},
["Prototipo A.S.M.R."] = {
1221155,
},
["Oleada de sabiduría misteriosa"] = {
1221184,
},
["Equipo de seguridad de Zo'kita"] = {
1221202,
},
["Mención de Los Hilos Cortados"] = {
1221237,
1238127,
1259728,
},
["Conjunto: El más listo del condado"] = {
1221358,
},
["Cajón de suministros de Minahonda"] = {
1221382,
},
["Sensación suertuda"] = {
1221429,
1243749,
},
["Conjunto: El más astuto del condado"] = {
1221443,
},
["Conjunto: El más habilidoso del condado"] = {
1221444,
},
["Conjunto: El más rudo del condado"] = {
1221445,
},
["Lanza espiraluz"] = {
1221696,
1221748,
},
["Tanque triturador dinámico"] = {
1221694,
},
["Cámara de catalogador"] = {
1221728,
},
["Atuendo del mapache forestal"] = {
1222040,
},
["Atuendo forestal del lobo gris"] = {
1222041,
},
["Atuendo del zorro veloz"] = {
1222043,
},
["Atuendo del zorro de Gilneas"] = {
1222045,
},
["Cohete planeador renovado"] = {
1222357,
},
["NUEVA patata caliente goblin"] = {
1222637,
},
["Postura de combate desarmada"] = {
1222727,
},
["Postura de combate armada"] = {
1222733,
},
["Postura de combate mágica"] = {
1222740,
},
["Postura de combate de llaves"] = {
1222744,
},
["Tanteador"] = {
1222751,
},
["Quitar punto"] = {
1222754,
},
["Sumar punto"] = {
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
["Taza coleccionable de piñatini"] = {
1222839,
},
["Comida para llevar a medio comer"] = {
1222840,
},
["Corcho cohete de edición limitada"] = {
1222880,
},
["Corcho de cáliz de bebida artesanal"] = {
1222884,
},
["Corcho Wellington de origen orgánico"] = {
1222888,
},
["Botín del mar"] = {
1227082,
},
["Sueños de Freya"] = {
1222954,
},
["Zumcohetes de Mimiron"] = {
1222955,
},
["Pascal, el Cachorro maravilla"] = {
1222968,
},
["Visualizador óptico sintonizado con alimañas"] = {
1222969,
},
["Conjunto: Colección de Cerveza de Trueno"] = {
1223019,
},
["Tarjeta de recompensas por fidelidad del Gallagio"] = {
1223041,
},
["Terror del páramo"] = {
1223187,
},
["Terror de la noche"] = {
1223191,
},
["Plantar semilla de Midnight"] = {
1223244,
},
["Ofrecer arma"] = {
1223258,
},
["Tratado de la sabiduría del Concejo"] = {
1223471,
},
["Revelador de francotiradores \"inofensivo\" XL"] = {
1223510,
},
["Piedramácula"] = {
1223534,
},
["Contaminante de vaciocristal"] = {
1223542,
},
["Agente vinculante"] = {
1223543,
},
["Vaso de precipitado ominoso"] = {
1223544,
},
["Ofrenda de seda"] = {
1223545,
},
["Marca maldita del anhelo"] = {
1223546,
},
["Cuadro exquisito"] = {
1223555,
},
["Daga paracorazones"] = {
1223563,
},
["Huevo de vermis vil"] = {
1223569,
},
["Diente de skrog"] = {
1223600,
},
["Tomo sacralizado del abad"] = {
1223886,
},
["Tomo sacralizado del zelote"] = {
1223899,
},
["Tomo sacralizado del cruzado"] = {
1223902,
},
["Tomo sacralizado del clérigo"] = {
1223904,
},
["Devoto"] = {
1223952,
},
["Rociar serpiente sedienta"] = {
1223969,
},
["Conjunto: Placas de atrachatarra"] = {
1224030,
},
["Conjunto: Armamento natoexplosivo"] = {
1224035,
},
["Conjunto: Selección nitrada"] = {
1224038,
},
["Conjunto: Arnés de inyección nociva"] = {
1224040,
},
["Arsenal: Armamento de Minahonda"] = {
1224041,
},
["Deslizador de maná de surcabismos"] = {
1224048,
},
["Glifo del strix"] = {
1234336,
1234338,
},
["Conjunto: Colección transmutada por el sha de Cerveza de Trueno"] = {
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
["Filopiedra refulgente"] = {
1224334,
1224335,
},
["Martillo de reparación refulgente"] = {
1224338,
},
["Tranquilizar serpientes agitadas"] = {
1224356,
},
["Corte del armamaldita"] = {
1224456,
},
["Terremoto de las sombras"] = {
1224457,
},
["Égida del caminante de sombras"] = {
1224459,
},
["Uno de los devotos"] = {
1234212,
},
["Tictac, el Perrolex"] = {
1224569,
},
["Plantar semilla resistente brillante"] = {
1224738,
},
["Plantar semilla resistente primigenia"] = {
1224758,
},
["Plantar semilla resistente salvaje"] = {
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
["Sigilo de rompealmas"] = {
1224870,
},
["Receptáculo de ministro de Arathor"] = {
1224902,
},
["Runa de Devastación crepuscular inferior"] = {
1225074,
},
["Fragmento maléfico"] = {
1225126,
},
["Fragmento de invocaciones oscuras"] = {
1225232,
},
["Fragmento de rituales de sacrificio"] = {
1225233,
},
["Fragmento de la muerte profética"] = {
1225234,
},
["Equipo de batalla llama fría"] = {
1225236,
},
["Atuendo esmeralda natolava"] = {
1225238,
},
["Placa de batalla natolava"] = {
1225239,
},
["Atuendo citrino natolava"] = {
1225242,
},
["Sabio de transposición"] = {
1235207,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Abrir estatuto de vecindario"] = {
1225512,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["Energía floraluz"] = {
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
["Runa del Vacío resonante superior"] = {
1225873,
},
["Cebo majestuoso de Canción Eterna"] = {
1226226,
},
["Cebo majestuoso de Zul'Aman"] = {
1226227,
},
["Cebo majestuoso de Harandar"] = {
1226228,
},
["Cebo majestuoso de Tormenta del Vacío"] = {
1226229,
},
["Cebo de gran bestia"] = {
1226230,
},
["Reloj arcano"] = {
1226081,
},
["Cronocorsario"] = {
1226144,
},
["Cebo de loa de la suerte"] = {
1226157,
1237964,
},
["Resguardo de pescador amani"] = {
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
["Té de hojargenta"] = {
1226194,
},
["Cormera llama fría"] = {
1226740,
},
["Battle for Azeroth Timewalking Marker"] = {
1226276,
},
["Cría devoradora"] = {
1226298,
},
["Thrrrdgl"] = {
1226305,
},
["Mención de la Orden de las Ascuas"] = {
1226352,
},
["Mención del Almirantazgo Valiente"] = {
1226353,
},
["Mención de Estela de la Tormenta"] = {
1226356,
},
["Mención de La Séptima Legión"] = {
1226361,
},
["Mención de los Ankoanos Cuchilla marina"] = {
1226379,
},
["Mención de la Expedición de Talanji"] = {
1226390,
},
["Mención de los Voldunai"] = {
1226391,
},
["Mención de los Honorables"] = {
1226392,
},
["Mención del Imperio zandalari"] = {
1226399,
},
["Mención de los Desencadenados"] = {
1226400,
},
["Mención de los Campeones de Azeroth"] = {
1226403,
},
["Mención de los Buscadores tortollanos"] = {
1226405,
},
["Mención de la Resistencia de Pernoxidado"] = {
1226410,
},
["Ada, la más dulce"] = {
1226412,
},
["Mención del Acuerdo de Uldum"] = {
1226419,
},
["Lince imperial radiante"] = {
1226421,
},
["Recoger cajón de almacenamiento bendecido por la luna"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Recoger biombo de privacidad de Cenarion"] = {
1226472,
},
["Recoger cama de Val'sharah de lujo"] = {
1226473,
},
["Recoger alfombra rectangular de Cenarion"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Recoger escritorio kaldorei"] = {
1226476,
},
["Segaerizo primaveral"] = {
1226511,
},
["Errante del bosque encantado"] = {
1226531,
},
["Segaerizo invernal"] = {
1226532,
},
["Segaerizo otoñal"] = {
1226533,
},
["Anulación arcana"] = {
1226724,
},
["Weechi"] = {
1226743,
},
["Tomo sacralizado"] = {
1226749,
},
["Gran cuervo del profeta"] = {
1226760,
},
["Partir astilla de luximadera"] = {
1226825,
},
["Nuclimera vilnato"] = {
1226851,
},
["Nuclimera fundida"] = {
1226855,
},
["Nuclimera natolava"] = {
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
["Recoger telescopio relicario"] = {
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
["Podio de ganadores"] = {
1227063,
},
["Malbóndiga"] = {
1227066,
},
["Tortirano"] = {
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
["Recoger candelabro de hierro forjado"] = {
1227187,
},
["Heraldo de Sa'bak"] = {
1227192,
},
["Runa de Estrellas infinitas superiores"] = {
1227206,
},
["Bendecido de Sa'bak"] = {
1227251,
},
["Runa de Herida sangrante superior"] = {
1227288,
},
["Runa de la extremidad retorcida superior"] = {
1227294,
},
["Runa de Ritual del Vacío superior"] = {
1227311,
},
["Estandarte del Fulgor de la Llama"] = {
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
["Invocación de la Luz"] = {
1227749,
},
["Reforjar máscara de némesis"] = {
1227781,
},
["Recoger jarra de madera"] = {
1227826,
},
["Recoger bandeja de minas y queso de Dornic"] = {
1227834,
},
["Recoger tomo de nihilismo crepuscular abierto"] = {
1227842,
},
["Recoger tomo de nihilismo crepuscular"] = {
1227844,
},
["Recoger sofá de dos plazas del Incontinental bien iluminado"] = {
1227997,
},
["Recoger sillón del Incontinental bien iluminado"] = {
1227998,
},
["Cuerno de guerra rúnico"] = {
1228128,
},
["Campana antigua de tañidos incesantes"] = {
1228183,
},
["Campana maldita de tañidos interminables"] = {
1228200,
},
["Conjunto: Atuendo de portaespíritus"] = {
1228299,
},
["Conjunto: Atuendo de portaalmas"] = {
1228320,
},
["Conjunto: Atuendo de espirirruna"] = {
1228323,
},
["Conjunto: Atuendo de runalma"] = {
1228326,
},
["Arsenal: Colección tocada por los espíritus"] = {
1228332,
},
["Arsenal: Colección tocada por las almas"] = {
1228334,
},
["Fibra energizante pura"] = {
1228338,
},
["Fibra precisa pura"] = {
1228342,
},
["Fibra diestra pura"] = {
1228343,
},
["Fibra cronomántica pura"] = {
1228344,
},
["Lince marcado por el Vacío"] = {
1228865,
},
["Revestimiento de seda de fuego solar"] = {
1228960,
1241711,
},
["Revestimiento de tejido arcano"] = {
1228961,
1283697,
},
["Overol de alquimia de artesano elegante"] = {
1228962,
},
["Gorro de cocinero de artesano elegante"] = {
1228963,
},
["Gorro encantador de artesano elegante"] = {
1228964,
},
["Gorro de pesca de artesano elegante"] = {
1228965,
},
["Gorro de herboristería de artesano elegante"] = {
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
["Hilo de hechizo de tejido arcano"] = {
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
["Cordón de tejido arcano"] = {
1228988,
1241529,
},
["Braciles de tela de Competidor thalassiano"] = {
1228989,
},
["Capa de tela de Competidor thalassiano"] = {
1228990,
},
["Guantes de tela de Competidor thalassiano"] = {
1228991,
},
["Caperuza de tela de Competidor thalassiano"] = {
1228992,
},
["Leotardos de tela de Competidor thalassiano"] = {
1228993,
},
["Fajín de tela de Competidor thalassiano"] = {
1228994,
},
["Hombreras de tela de Competidor thalassiano"] = {
1228995,
},
["Botines de tela de Competidor thalassiano"] = {
1228996,
},
["Túnica de tela de Competidor thalassiano"] = {
1228997,
},
["Cortinas de Lunargenta"] = {
1229000,
},
["Alfombra de Telogrus frondosa"] = {
1229001,
},
["Cojín del salón de Lunargenta lujoso"] = {
1229002,
},
["Cama de Lunargenta de peluche"] = {
1229003,
},
["Recoger alfombra redonda renegada"] = {
1229067,
},
["Murciélago vil guardasangre"] = {
1229264,
},
["Murciélago vil cazador de sangre"] = {
1229276,
},
["Murciélago vil resucitado"] = {
1229278,
},
["Murciélago vil pesteniza"] = {
1229283,
},
["Murciélago vil olvidado"] = {
1229286,
},
["Murciélago vil maldito"] = {
1229288,
},
["Lince mensajero"] = {
1229295,
},
["Pequeñín"] = {
1229381,
},
["Espada de Competidor thalassiano"] = {
1229630,
},
["Espada magna de Competidor thalassiano"] = {
1229631,
},
["Ensartador de Competidor thalassiano"] = {
1229632,
},
["Machacador de Competidor thalassiano"] = {
1229633,
},
["Baluarte de Competidor thalassiano"] = {
1229634,
},
["Máxima de Competidor thalassiano"] = {
1229635,
},
["Cuchillo de Competidor thalassiano"] = {
1229636,
},
["Piqueta de Competidor thalassiano"] = {
1229637,
},
["Guardabrazos de placas de Competidor thalassiano"] = {
1229638,
},
["Guardarrenes de placas de Competidor thalassiano"] = {
1229639,
},
["Espaldares de placas de Competidor thalassiano"] = {
1229640,
},
["Yelmo de placas de Competidor thalassiano"] = {
1229641,
},
["Guanteletes de placas de Competidor thalassiano"] = {
1229642,
},
["Escarpes de placas de Competidor thalassiano"] = {
1229643,
},
["Grebas de placas de Competidor thalassiano"] = {
1229644,
},
["Coraza de placas de Competidor thalassiano"] = {
1229645,
},
["Despedida de magíster"] = {
1229647,
},
["Guja de guerra de caballero de sangre"] = {
1229648,
},
["Garra forjaflor"] = {
1229649,
},
["Cuchillo ritual de magíster"] = {
1229650,
},
["Espada de maná de magíster"] = {
1229651,
},
["Piedad de caballero de sangre"] = {
1229652,
},
["Ímpetu de caballero de sangre"] = {
1229653,
},
["Cuchilla de magíster"] = {
1229654,
},
["Gran hacha forjaflor"] = {
1229655,
},
["Ruedas de llamas del Vacío"] = {
1229679,
},
["Asiento de mortecicleta de piel de jabalí"] = {
1229680,
},
["Manubrios de guadaña calavera"] = {
1229682,
},
["Cristal del Vacío pulsante"] = {
1229690,
},
["Motor de cuatro cilindros en línea forjado por el Vacío"] = {
1229691,
},
["Sistema de escape de mortecicleta"] = {
1229702,
},
["Gafas de tela de Competidor thalassiano"] = {
1229908,
},
["Ópticas de cuero de Competidor thalassiano"] = {
1229909,
},
["Visor de malla de Competidor thalassiano"] = {
1229910,
},
["Guardia de placas de Competidor thalassiano"] = {
1229911,
},
["Puños de tela de Competidor thalassiano"] = {
1229912,
},
["Braciles de cuero de Competidor thalassiano"] = {
1229913,
},
["Ligas de malla de Competidor thalassiano"] = {
1229914,
},
["Ataduras de placas de Competidor thalassiano"] = {
1229915,
},
["Llavero de la suerte"] = {
1246298,
1246299,
},
["Propulsores cinéticos para tobillos"] = {
1246302,
1246308,
},
["5HU5H, cachorro despreocupado"] = {
1259648,
},
["B1P, Agostador de Almas"] = {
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
["Misiva thalassiana de delicadeza"] = {
1230045,
},
["Misiva thalassiana de velocidad de fabricación"] = {
1230046,
},
["Misiva thalassiana de fabricación múltiple"] = {
1230047,
},
["Misiva thalassiana de inventiva"] = {
1230048,
},
["Misiva thalassiana de ingenio"] = {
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
["Contrato: La tribu Amani"] = {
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
["Lámpara de Competidor thalassiano"] = {
1230064,
},
["Bastón de Competidor thalassiano"] = {
1230065,
},
["Pilar de Competidor thalassiano"] = {
1230066,
},
["Emblema de Competidor thalassiano"] = {
1230067,
},
["Insignia de prontitud de Competidor thalassiano"] = {
1230068,
},
["Medallón de Competidor thalassiano"] = {
1230069,
},
["Obtén medición: Más peleador"] = {
1230131,
},
["Obtén medición: Mayor racha de supervivencia"] = {
1230133,
},
["Obtén medición: Mayor tiempo en el centro de atención"] = {
1230134,
},
["Obtén medición: Mayor cantidad de metros recorridos"] = {
1230135,
},
["Obtén medición: Peleador"] = {
1230136,
},
["Obtén medición: Racha de supervivencia actual"] = {
1230138,
},
["Obtén medición: Tiempo en el centro de atención"] = {
1230139,
},
["Obtén medición: Metros recorridos en la última partida"] = {
1230140,
},
["Grilletes del alma del observador"] = {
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
["Bandolera de gemas de estabilización"] = {
1230478,
1251905,
},
["Sortija de adorador de loa"] = {
1230479,
1251904,
},
["Sello de bendiciones azerothianas"] = {
1230487,
1251902,
},
["Torques de fénix thalassiano"] = {
1230488,
1251815,
},
["Cristal de encantador sin'dorei"] = {
1230495,
},
["Lupas de joyero sin'dorei"] = {
1230496,
},
["Lupa para diestros mejorada"] = {
1230497,
},
["Gafas de escriba sin'dorei"] = {
1230498,
},
["Cáliz del monologuista"] = {
1235258,
},
["Heliotropo decidido"] = {
1230500,
},
["Heliotropo cognitivo"] = {
1230501,
},
["Heliotropo duradero"] = {
1230502,
},
["Arganeo de Competidor thalassiano"] = {
1230503,
},
["Amuleto de Competidor thalassiano"] = {
1230504,
},
["Niblet"] = {
1230550,
},
["Paquete de emblemas etéreos rúnicos"] = {
1230660,
},
["Cartera de emblemas etéreos tallados"] = {
1230662,
},
["Bolsa de emblemas etéreos deteriorados"] = {
1230663,
},
["Conjunto glorioso de emblemas etéreos dorados"] = {
1230665,
},
["Paquete de celebración de emblemas etéreos rúnicos"] = {
1230667,
},
["Cartera triunfante de emblemas etéreos tallados"] = {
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
["Pies veloces del Frontal"] = {
1230766,
1237362,
},
["Palizada del caballero comandante"] = {
1230767,
1237608,
},
["Anzuelo del Frontal"] = {
1230768,
1250529,
},
["Martillo de herrero forjado con sol"] = {
1230769,
},
["Preservación de luz"] = {
1235568,
},
["Poción de temeridad"] = {
1230859,
1236994,
},
["Jarabe de abandono desenfrenado"] = {
1236998,
},
["Poción de sueños devorados"] = {
1239479,
},
["Poción de fanatismo"] = {
1238443,
},
["Extracto amani"] = {
1230864,
1263074,
},
["Poción de maná fundiluz"] = {
1236648,
},
["Poción de salud de Lunargenta"] = {
1234768,
},
["Ampolla de delicadeza haranir"] = {
1236767,
},
["Ampolla de ingenio haranir"] = {
1239755,
},
["Ampolla de percepción haranir"] = {
1230873,
1236763,
},
["Frasco de resistencia thalassiana"] = {
1235057,
},
["Frasco de los Magísteres"] = {
1235108,
},
["Frasco de los Caballeros de sangre"] = {
1235110,
},
["Frasco del Sol Devastado"] = {
1235111,
},
["Frasco thalassiano sañoso de honor"] = {
1230883,
1239355,
},
["Piedra de alquimista de magíster"] = {
1280591,
},
["Recoger barril de Elodor"] = {
1230952,
},
["Recoger cajón argusiano"] = {
1230953,
},
["Recoger alfombra rectangular de Lordaeron"] = {
1230972,
},
["Recoger brasero con pinchos renegado"] = {
1230976,
},
["Recoger brasero con pinchos renegado grande"] = {
1230977,
},
["Ofrecer juguete hecho a mano"] = {
1231045,
},
["Cebo de devoraestrellas enrollado"] = {
1231090,
},
["Batería k'areshi descargada"] = {
1231099,
1231107,
},
["Zarpaveloz"] = {
1231110,
},
["Sudario de maná velado"] = {
1231217,
},
["Resguardo de maná velado"] = {
1231220,
},
["Cámara S.E.L.F.I.E. apropiada"] = {
1231357,
},
["Recoger silla acolchada elegante"] = {
1231527,
},
["Recoger apoyapiés acolchado elegante"] = {
1231528,
},
["Recoger cómoda de madera elegante"] = {
1231531,
},
["Recoger rinconera pequeña elegante"] = {
1231532,
},
["Recoger expositor de armas ornamentado"] = {
1231533,
},
["Recoger barril élfico elegante"] = {
1231534,
},
["Recoger cajón de madera élfico abierto"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["¡Contemplen!"] = {
1269949,
},
["Jardín de arena miniatura reshi"] = {
1231665,
},
["Conjunto: Sobrevestes de hablarrunas"] = {
1231729,
},
["Conjunto: Envolturas natormento"] = {
1231730,
},
["Conjunto: Esclavinas de cazador de la Legión"] = {
1231731,
},
["Conjunto: Capas del combatiente perdido"] = {
1231732,
},
["Conjunto: Capas del gladiador perdido"] = {
1231733,
},
["Conjunto: Sudarios de Azj'Aqir"] = {
1231734,
},
["Conjunto: Mantones de pelaje druídico"] = {
1231735,
},
["Conjunto: Sudarios de los mortavermis perdidos"] = {
1231736,
},
["Conjunto: Capas del luchador vil"] = {
1231737,
},
["Conjunto: Capas del gladiador piel de hierro"] = {
1231738,
},
["Conjunto: Capas de conocimiento sedoso"] = {
1231739,
},
["Conjunto: Capas de la seda más delicada de Dalaran"] = {
1231740,
},
["Conjunto: Mantones de noche devoradora"] = {
1231741,
},
["Conjunto: Mantones de galas de eredar"] = {
1231742,
},
["Conjunto: Capas de aterrademonios argusianas"] = {
1231743,
},
["Conjunto: Capas del guardia antoriano"] = {
1231744,
},
["Conjunto: Esclavinas de batalla eredar"] = {
1231745,
},
["Conjunto: Capas de las montañas verdes"] = {
1231746,
},
["Piedra angular fragmentada"] = {
1231856,
},
["Recoger alfombra de salón de Ventormenta"] = {
1231895,
},
["Arsenal: Conjunto de armas de guardia de Ventormenta para niños"] = {
1231936,
},
["Arsenal: Conjunto de armas de guardia de Orgrimmar para niños"] = {
1231938,
},
["Xy'bucha desatada"] = {
1231999,
},
["Cinta favorita de Chowdar"] = {
1232024,
},
["Ropajes antiborrasca"] = {
1232072,
},
["Ropajes antiniebla"] = {
1232075,
},
["Ropajes de día lluvioso"] = {
1232081,
},
["Ropajes impermeables"] = {
1232085,
},
["Bufas del primer sátiro"] = {
1232194,
},
["Importación Umbramercado"] = {
1232229,
},
["Represalia temporal"] = {
1234418,
1234419,
1234420,
1234421,
},
["Conjunto: Equipo deportivo de medianoche"] = {
1232362,
},
["Conjunto: Equipo deportivo azur"] = {
1232368,
},
["Conjunto: Equipo deportivo sepia"] = {
1232370,
},
["Conjunto: Equipo deportivo grasoso"] = {
1232371,
},
["Conjunto: Equipo deportivo nuboso"] = {
1232372,
},
["Conjunto: Equipo deportivo profundo"] = {
1232373,
},
["Conjunto: Equipo deportivo camuflado"] = {
1232374,
},
["Conjunto: Equipo deportivo terracota"] = {
1232375,
},
["Conjunto: Equipo deportivo colorido"] = {
1232439,
},
["Conjunto: Equipo deportivo desgastado"] = {
1232440,
},
["Conjunto: Equipo deportivo zanahoria"] = {
1232441,
},
["Conjunto: Equipo deportivo rosado"] = {
1232443,
},
["Conjunto: Equipo deportivo ciruela"] = {
1232444,
},
["Conjunto: Equipo deportivo carmesí"] = {
1232445,
},
["Conjunto: Equipo deportivo violeta"] = {
1232446,
},
["Conjunto: Equipo deportivo acuático"] = {
1232447,
},
["Conjunto: Equipo deportivo nevado"] = {
1232448,
},
["Conjunto: Equipo deportivo soleado"] = {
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
["Colocar globo aerostático del festival"] = {
1232535,
},
["Esquife del mar azur"] = {
1232666,
},
["Égida arcana"] = {
1234424,
1234425,
1234426,
},
["Seda viviente de Tel'arión"] = {
1232719,
1232721,
},
["Orden del Rey del Nexo"] = {
1232776,
},
["Forja ritual de Araz"] = {
1232797,
1232802,
},
["[DNT] Loot Bronze Simulacrum"] = {
1232939,
},
["Purificación de tropa"] = {
1232960,
1232961,
},
["Llevando tuercas y tornillos"] = {
1233115,
},
["Iluminante entrópico"] = {
1233132,
},
["Tanque raizatado"] = {
1233133,
},
["Incensario humosol"] = {
1233135,
},
["Piedra de falla"] = {
1233136,
},
["Agentes de preservación haranir"] = {
1233137,
},
["Fuente de torre de Lunargenta"] = {
1233138,
},
["Grímpola de leyenda astral"] = {
1233142,
},
["Runa de Devastación crepuscular superior"] = {
1233223,
},
["Dispositivo de Información Segura, Contenida y Organizada"] = {
1233262,
1233515,
1236137,
1236138,
},
["Runa del Vacío resonante inferior"] = {
1233355,
},
["Runa de Estrellas infinitas inferiores"] = {
1233375,
},
["Arcanonúcleo erradicador"] = {
1233384,
},
["Runa de Herida sangrante inferior"] = {
1233385,
},
["Runa de la extremidad retorcida inferior"] = {
1233392,
},
["Runa de Ritual del Vacío inferior"] = {
1233394,
},
["K'arroc umbrío"] = {
1233511,
},
["Alapresta k'arroc"] = {
1233516,
},
["K'arroc lavanda"] = {
1233518,
},
["Crear equipo esencial"] = {
1233528,
},
["El Hielahuesos"] = {
1233542,
},
["Trepador del Vacío rubí"] = {
1233546,
},
["Trepador del Vacío acídico"] = {
1233547,
},
["Prisma abisal implacable"] = {
1233553,
1233556,
},
["Azulón"] = {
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
["Recoger alfombra de piel de oso de Loch Modan"] = {
1234094,
},
["Recoger banco de madera sólido"] = {
1234097,
},
["Descubrir ilusión"] = {
1248257,
},
["[DNT] Artifact Weapon"] = {
1263415,
},
["Entereza de Altamontaña"] = {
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
["Magias volátiles"] = {
1234413,
1234414,
1234415,
1234416,
},
["Almas del graznido"] = {
1234428,
1234429,
1234430,
1234431,
},
["Puerta etérea ligada al maná"] = {
1234526,
},
["Comestrellas desligado"] = {
1234573,
},
["Alafé"] = {
1234588,
},
["Plumipenumbra"] = {
1234591,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bench01.m2 - DUPLICATE do not use"] = {
1234604,
},
["Recoger expositor de armas de pie ornamentado"] = {
1234621,
},
["Recoger silla haranir sólida"] = {
1234623,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Chair01_SitMedium.m2"] = {
1234624,
},
["Recoger alfombra de Dazar'alor roja"] = {
1234634,
},
["[DNT] [AUTOGEN] Add Decor 1171 To Storage"] = {
1234637,
},
["Recoger farol de Canción Eterna con gemas"] = {
1234639,
},
["Recoger alfombra de Dazar'alor azul"] = {
1234646,
},
["Recoger expositor de armas zandalari"] = {
1234663,
},
["Pilar de defensa etéreo"] = {
1238119,
},
["Fragmentos de cristal reshii"] = {
1234687,
},
["Pugna ren'dorei"] = {
1234710,
},
["Antena astral"] = {
1234714,
},
["Trepador del Vacío sañoso"] = {
1234820,
1234821,
},
["Ixthal, el Observizno"] = {
1234822,
},
["Destrero escalofriante de alma en pena"] = {
1234859,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Fountain01.m2 - DUPLICATE do not use"] = {
1234882,
},
["Aumento etéreo"] = {
1234969,
},
["Grrloc grandioso"] = {
1234971,
},
["Núcleo del Vacío diamantino"] = {
1234996,
},
["1237974"] = {
1235169,
},
["Recoger alfombra circular de piso élfica"] = {
1235196,
},
["Recoger alfombra rectangular de piso élfica"] = {
1235197,
},
["Abrazo de la vinculadora de almas"] = {
1235218,
1235425,
},
["Filamento anómalo"] = {
1235221,
1235485,
},
["Marca de ira incesante"] = {
1235225,
},
["Sorpresa del paquete de Aventurero de Khaz Algar"] = {
1235243,
},
["Conjunto: Atuendo profético de gran maestro"] = {
1235265,
},
["Gritos de un cielo olvidado"] = {
1235272,
},
["Conjunto: Ropajes profundos de gran maestro"] = {
1235277,
},
["Conjunto: Ropajes reales de gran maestro"] = {
1235280,
},
["Conjunto: Ropajes humeantes de gran maestro"] = {
1235282,
},
["Recoger molino de agua tauren"] = {
1235288,
},
["Flor acuario"] = {
1235333,
},
["Sigilo de la cacería cósmica"] = {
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
["Recoger mesa rectangular de Minahonda"] = {
1235431,
},
["Recoger escritorio elegante de líder de cártel"] = {
1235440,
},
["Recoger alfombra con patrón de zhevra"] = {
1235446,
},
["Recoger cofre de madera reforzado"] = {
1235453,
},
["Recoger alfombra de Cima del Trueno tauren"] = {
1235454,
},
["Recoger alfombra del Alto de los Ancestros"] = {
1235455,
},
["Recoger cortinas de Lunargenta corridas a la izquierda"] = {
1235456,
},
["Recoger cortinas de Lunargenta corridas a la derecha"] = {
1235457,
},
["Adorno florecido"] = {
1235484,
},
["Núcleo devoratodo"] = {
1235500,
},
["Águila de Altamontaña nevada"] = {
1235513,
},
["Recoger molino tauren"] = {
1235521,
},
["Fauces del Vacío"] = {
1235531,
},
["Proyector pérfido"] = {
1235557,
1244636,
},
["Conjunto: Colección de plumas del archimago"] = {
1235693,
},
["Conjunto: Colección de plumas del profeta"] = {
1235696,
},
["Recoger diván acolchado elegante"] = {
1235725,
},
["Tablero profético de gran maestro"] = {
1235756,
},
["Tablero profundo de gran maestro"] = {
1235763,
},
["Pilar etéreo"] = {
1235780,
},
["Injerto sombrío"] = {
1250729,
},
["Tablero real de gran maestro"] = {
1235803,
},
["Tablero humeante de gran maestro"] = {
1235806,
},
["Destrero grotesco de Renegado"] = {
1235817,
},
["Destrero de alma en pena gemebunda"] = {
1235819,
},
["Corcel maculafé"] = {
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
["Contrato: Fundación de K'aresh"] = {
1235985,
1235987,
1235988,
1236170,
},
["Encantar pechera: Marca de Nalorakk"] = {
1236054,
},
["Encantar yelmo: Maleficio chupasangre"] = {
1236055,
},
["Encantar yelmo: Maleficio chupasangre potenciado"] = {
1236056,
},
["Encantar botas: Destreza de lince"] = {
1236057,
},
["Encantar anillo: Maestría amani"] = {
1236058,
},
["Encantar anillo: Ojos del águila"] = {
1236059,
},
["Encantar anillo: Maestría de Zul'jin"] = {
1236060,
},
["Encantar sobrehombros: Vuelo del águila"] = {
1236061,
},
["Encantar sobrehombros: Presteza de Akil'zon"] = {
1236062,
},
["Encantar herramienta: Percepción amani"] = {
1236063,
},
["Encantar herramienta - Inventiva amani"] = {
1236064,
},
["Encantar arma: Fuerza de Halazzi"] = {
1236065,
},
["Encantar arma: Precisión de Jan'alai"] = {
1236066,
},
["Encantar arma: Ira del rabioso"] = {
1236067,
},
["Encantar pechera: Marca del guardarraíces"] = {
1236068,
},
["Encantar pechera: Marca del alma del mundo"] = {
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
["Encantar anillo: Ira de la naturaleza"] = {
1236073,
},
["Encantar anillo: Furia de la naturaleza"] = {
1236074,
},
["Encantar sobrehombros: Gracia de la Naturaleza"] = {
1236075,
},
["Encantar sobrehombros: Gracia de Amirdrassil"] = {
1236076,
},
["Encantar herramienta: Delicadeza haranir"] = {
1236077,
},
["Encantar herramienta: Fabricación múltiple haranir"] = {
1236078,
},
["Encantar arma: Cuna del alma del mundo"] = {
1236079,
},
["Encantar arma: Égida del alma del mundo"] = {
1236080,
},
["Encantar arma: Tenacidad del alma del mundo"] = {
1236081,
},
["Encantar pechera: Marca del magíster"] = {
1236082,
},
["Encantar yelmo: Runa de evasión"] = {
1236083,
},
["Encantar yelmo: Runa de evasión potenciada"] = {
1236084,
},
["Encantar botas: Cacería del errante"] = {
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
["Encantar sobrehombros: Recuperación thalassiana"] = {
1236090,
},
["Encantar sobrehombros: Curación de Lunargenta"] = {
1236091,
},
["Encantar herramienta: Destreza sin'dorei"] = {
1236092,
},
["Encantar herramienta: Ingenio ren'dorei"] = {
1236093,
},
["Encantar arma: Llamas de los sin'dorei"] = {
1236094,
},
["Encantar arma: Agudeza de los ren'dorei"] = {
1236095,
},
["Encantar arma: Maestría arcana"] = {
1236097,
},
["Adorno ilusorio - Luz floreciente"] = {
1236098,
},
["Adorno ilusorio - Abrazo de la naturaleza"] = {
1236099,
},
["Adorno ilusorio - Tocado por el Vacío"] = {
1236100,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Rowboat01.m2"] = {
1236248,
},
["Recoger mesa rectangular elegante"] = {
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
["Dragón sabio de Shaohao"] = {
1236262,
},
["Conjunto: Ropajes de contrabandista de Aspafresno"] = {
1236309,
},
["Ver próxima aventura"] = {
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
["Sortilegio jubiloso - Haranir"] = {
1236464,
},
["Vara de torio deslumbrante rúnica"] = {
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
["Recoger mesa almendrada elegante"] = {
1236505,
},
["Sumido en el Vacío"] = {
1236551,
},
["Poción de rejuvenecimiento básica"] = {
1236590,
},
["Potencial de la Luz"] = {
1236616,
},
["Mini C4Z4B0T1N3S"] = {
1236623,
},
["Reliquia de liberación"] = {
1236645,
},
["Conjunto: Ropajes de contrabandista Velasangre"] = {
1236651,
},
["Conjunto: Colección escalofriante de alma en pena"] = {
1236660,
},
["Conjunto: Colección grotesca de Renegado"] = {
1236661,
},
["Conjunto: Colección de alma en pena gemebunda"] = {
1236662,
},
["Conjunto: Vestimentas maculafé"] = {
1236663,
},
["Conjunto: Atuendo de pescador de Aguaserena"] = {
1236676,
},
["Núcleo potenciado"] = {
1272071,
},
["Adorno ilusorio: Luz floreciente"] = {
1291455,
1291459,
},
["Adorno ilusorio: Abrazo de la naturaleza"] = {
1291464,
1291466,
},
["Adorno ilusorio: Tocado por el Vacío"] = {
1291460,
1291465,
},
["Conjunto: Atuendo náutico de la Flota Dorada"] = {
1236826,
},
["Tarjeta de memoria del Depósito de Información Segura, Contenida y Organizada"] = {
1236836,
},
["Recoger cerca orca"] = {
1236854,
},
["Recoger mesa de arquitecto de Muro de Escarcha"] = {
1236855,
},
["Recoger mesa de planificación orca de señor de la guerra"] = {
1236856,
},
["Recoger Banco de trabajo Grito de Guerra"] = {
1236857,
},
["Recoger barril con anillos orco"] = {
1236858,
},
["Recoger barril de vino"] = {
1236859,
},
["Recoger cajón de embalaje de madera"] = {
1236860,
},
["Recoger corceles de juguete de joven"] = {
1236861,
},
["Recoger taburete de leñador orco"] = {
1236862,
},
["Recoger taburete rayado Lobo Gélido"] = {
1236863,
},
["Recoger catre orco"] = {
1236864,
},
["Recoger cubo de trabajo de peón"] = {
1236865,
},
["Recoger plancha de cocinero de Zuldazar"] = {
1236866,
},
["Recoger estante de pared zandalari"] = {
1236867,
},
["Conjunto: Ropa del mercader del Zócalo"] = {
1236868,
},
["Runa vantus: Forja de Maná Omega"] = {
1236886,
1236887,
1236888,
1236908,
},
["Cría de halcón zancudo"] = {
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
["Recoger receptáculo del osario aullante"] = {
1237022,
},
["Recoger polterurna mística de Griftah"] = {
1237023,
},
["Recoger urna amani olvidada"] = {
1237024,
},
["Recoger urna de ritual amani rota"] = {
1237025,
},
["Recoger urna trol purificada"] = {
1237028,
},
["Recoger urna funeraria amani agrietada"] = {
1237029,
},
["Recoger urna de ritual amani arruinada"] = {
1237030,
},
["Recoger urna de ritual amani destrozada"] = {
1237031,
},
["Establecer mapa de piedra angular: Ecodomo Al'dani"] = {
1237145,
},
["Agregar afijo de piedra angular: Arenas del tiempo"] = {
1237331,
},
["Baby Karesh Fox - Orange"] = {
1237372,
},
["Colaespinas veridiano"] = {
1237377,
},
["Colaespinas peleador"] = {
1237379,
},
["Deflectores de patibulario"] = {
1237486,
},
["Seguro de patibulario"] = {
1237487,
},
["Mandiletes ágiles de patibulario"] = {
1237488,
},
["Hilo malditejido"] = {
1237489,
},
["Botas de cuero de Competidor thalassiano"] = {
1237490,
},
["Pechera de cuero de Competidor thalassiano"] = {
1237491,
},
["Guantes de cuero de Competidor thalassiano"] = {
1237492,
},
["Máscara de cuero de Competidor thalassiano"] = {
1237493,
},
["Calzas de cuero de Competidor thalassiano"] = {
1237494,
},
["Hombreras de cuero de Competidor thalassiano"] = {
1237495,
},
["Cinturón de cuero de Competidor thalassiano"] = {
1237496,
},
["Cubremuñecas de cuero de Competidor thalassiano"] = {
1237497,
},
["Cubrerraíces del Árbol del Mundo"] = {
1237498,
},
["Mandiletes de general forestal"] = {
1237515,
},
["Braciles lanzahachas"] = {
1237516,
},
["Placa para tronco de cuidador del mundo"] = {
1237517,
},
["Zapatillas para raíces de cuidador del mundo"] = {
1237518,
},
["Broche para corteza de cuidador del mundo"] = {
1237519,
},
["Túnica de anillas de Competidor thalassiano"] = {
1237520,
},
["Apisonadoras de anillas de Competidor thalassiano"] = {
1237521,
},
["Mandiletes de anillas de Competidor thalassiano"] = {
1237522,
},
["Capucha de anillas de Competidor thalassiano"] = {
1237523,
},
["Leotardos de anillas de Competidor thalassiano"] = {
1237524,
},
["Cubrehombros de anillas de Competidor thalassiano"] = {
1237525,
},
["Faja de anillas de Competidor thalassiano"] = {
1237526,
},
["Puños de anillas de Competidor thalassiano"] = {
1237527,
},
["Jubón escamado de explorador"] = {
1237528,
},
["Refuerzo para armadura de cazador del bosque"] = {
1237544,
},
["Sombrero de alquimista sin'dorei"] = {
1237549,
},
["Gorro mezclador de alquimista thalassiano"] = {
1237550,
},
["Casquete de maestro de forja sin'dorei"] = {
1237552,
},
["Atavío de controlahierro thalassiano"] = {
1237553,
},
["Guantes de ingeniero sin'dorei"] = {
1237555,
},
["Guanteletes de desguazador thalassiano"] = {
1237556,
},
["Mochila de herborista sin'dorei"] = {
1237558,
},
["Cesta de herbolario thalassiano"] = {
1237559,
},
["Cobertor de joyero sin'dorei"] = {
1237561,
},
["Gran cobertor de lapidario thalassiano"] = {
1237562,
},
["Guardapolvo de artesano de cuero sin'dorei"] = {
1237564,
},
["Atavío de artesano de pellejos thalassiano"] = {
1237565,
},
["Paquete de cazador sin'dorei"] = {
1237567,
},
["Bolsa de trabajo de buscaforesta thalassiano"] = {
1237568,
},
["Cimera de cazador de Canción Eterna"] = {
1237570,
},
["Gorro de caminata de buscaforesta thalassiano"] = {
1237571,
},
["Amuleto de pango bendecido"] = {
1237577,
1259060,
},
["Lazo de esporas primigenias"] = {
1237578,
1244276,
},
["Banda devoradora"] = {
1244238,
},
["Victoria etérica"] = {
1237584,
},
["Sable de la noche selénico"] = {
1237631,
},
["Recoger estante de pared sólido"] = {
1237678,
},
["Recoger chimenea sólida"] = {
1237679,
},
["Recoger taburete rústico"] = {
1237680,
},
["Recoger candelabro de cadenas de hierro"] = {
1237681,
},
["Recoger puerta reforzada con hierro"] = {
1237682,
},
["Recoger glorieta con colmillos"] = {
1237683,
},
["Recoger chimenea natonocturna"] = {
1237684,
},
["Collect [DNT] Small String of Schmancy Goblin Lights - DO NOT USE - duplicate"] = {
1237692,
},
["Recoger reloj de sol de Lunargenta"] = {
1237693,
},
["Crinferoz de marfil"] = {
1237703,
},
["Sortija del alma destrozada"] = {
1237777,
},
["Recoger mesa de dibujo de escriba orca"] = {
1237782,
},
["Recoger cojín de Suramar púrpura pequeño"] = {
1237783,
},
["Recoger alfombra circular gilneana"] = {
1237784,
},
["Recoger cojín de pintor de Lunargenta"] = {
1237785,
},
["Recoger cojín de Lunargenta pequeño"] = {
1237786,
},
["Recoger cojín de Lunargenta triangular"] = {
1237788,
},
["Recoger cojín de Lunargenta circular"] = {
1237789,
},
["Recoger almohada cilíndrica de Lunargenta"] = {
1237790,
},
["Recoger cortinas de cuero atadas a la izquierda"] = {
1237791,
},
["Recoger cortinas de cuero cerradas"] = {
1237792,
},
["Recoger cenefa de cuero"] = {
1237793,
},
["Recoger cortinas campestres abiertas"] = {
1237794,
},
["Recoger cortinas campestres cerradas"] = {
1237795,
},
["Recoger cenefa campestre resistente"] = {
1237796,
},
["Recoger banco de madera cómodo"] = {
1237797,
},
["Recoger fuente imbuida de luz"] = {
1237798,
},
["Recoger guirnalda diminuta de luces goblin elegantes"] = {
1237799,
},
["Recoger guirnalda pequeña de luces goblin elegantes"] = {
1237800,
},
["Recoger guirnalda colgante de luces goblin elegantes"] = {
1237801,
},
["Recoger guirnalda muy larga de luces goblin elegantes"] = {
1237802,
},
["Recoger guirnalda larga de luces goblin elegantes"] = {
1237803,
},
["Recoger cojín de Suramar verde azulado"] = {
1237809,
},
["Recoger cojín de Suramar púrpura"] = {
1237810,
},
["Recoger cojín de Suramar rojo pequeño"] = {
1237811,
},
["Recoger carreta de vendedor ambulante de Mechasur"] = {
1237895,
},
["Recoger almohada de sacerdote de Sethraliss"] = {
1237896,
},
["Recoger almohada cilíndrica sethrak"] = {
1237897,
},
["Recoger mesa circular élfica"] = {
1237898,
},
["Recoger cortina de pared elegante"] = {
1237899,
},
["Recoger ventana floral élfica"] = {
1237900,
},
["Recoger mesa de luximadera majestuosa"] = {
1237901,
},
["Brannmorfo etérico"] = {
1237944,
},
["Conjunto: Atavío de viento cinéreo"] = {
1237957,
},
["Conjunto: Armadura de cronoacecho"] = {
1237958,
},
["Conjunto: Armadura de la Protectora"] = {
1237959,
},
["Conjunto: Armadura de Corzocelada"] = {
1237960,
},
["Conjunto: Armadura de tormento"] = {
1237961,
},
["Conjunto: Armadura forjasiniestra"] = {
1237962,
},
["Conjunto: Equipo de batalla afilado del verdugo"] = {
1237966,
},
["Conjunto: Atuendo de fuego infernal"] = {
1237967,
},
["Conjunto: Armadura de latigazo de llamas"] = {
1237968,
},
["Conjunto: Armadura de matasombras"] = {
1237969,
},
["Conjunto: Vestimentas de radiancia abrasadora"] = {
1237970,
},
["Conjunto: Armadura del vindicador sangriento"] = {
1237972,
},
["Conjunto: Equipo de batalla ungido por la muerte"] = {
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
["Hoja de hechizo abrasadora"] = {
1238016,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Recoger cabeza de la madre del linaje"] = {
1238162,
},
["Evento de recolección/despojo"] = {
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
["Horrorezno del pavor"] = {
1238270,
},
["Vigía imparcial"] = {
1238271,
},
["Terror penumbral"] = {
1238272,
},
["Rhay'Dahr"] = {
1238273,
},
["Observador, bebé (azul) - sin ícono"] = {
1238274,
},
["Vigía Gaz'Kreth Jr."] = {
1238275,
},
["Succionácaro xanto"] = {
1238282,
},
["Jimmy"] = {
1238283,
},
["Succionácaro celeste"] = {
1238284,
},
["Lentilombriz mordaz"] = {
1238328,
},
["Worm, Cosmic - Critter (Red)"] = {
1238329,
},
["Palek'ti, la Boca de la inexistencia"] = {
1238330,
},
["Lentilombriz resplandeciente"] = {
1238331,
},
["Cría de raya cósmica grácil"] = {
1238332,
},
["Sao'rhon"] = {
1238334,
},
["Cría de raya cósmica inquisitiva"] = {
1238335,
},
["Ocasoladrón"] = {
1238336,
},
["Sr. Pataslargas"] = {
1238337,
},
["Heka'Tarnos, Heraldo de la discordia"] = {
1238338,
},
["Recoger biblioteca de Val'sharah"] = {
1238339,
},
["Recoger biblioteca de Val'sharah pequeña"] = {
1238340,
},
["Chinche cobriza"] = {
1238341,
},
["Recoger mesa de chef kaldorei"] = {
1238342,
},
["Recoger palangana kaldorei"] = {
1238343,
},
["Recoger bebidas de Zócalo"] = {
1238345,
},
["Chinche cerúlea"] = {
1238346,
},
["Recoger cojín cosido redondo"] = {
1238347,
},
["Recoger almohada cilíndrica cosida"] = {
1238348,
},
["Recoger ventana de madera con remaches de hierro"] = {
1238349,
},
["Recoger cojín encantador"] = {
1238350,
},
["Recoger cojín encantador a cuadros"] = {
1238351,
},
["Recoger fogón de Tótem del Trueno"] = {
1238352,
},
["Recoger chimenea de viejo lobo de mar"] = {
1238353,
},
["Recoger pergamino enrollado"] = {
1238355,
},
["Agregar cuadro \"Aspectos en las nubes\""] = {
1238364,
},
["Agregar cuadro \"Cascadas hogareñas\""] = {
1238371,
},
["Recoger biblioteca de Lunargenta pequeña"] = {
1238372,
},
["Recoger vitrina sin'dorei"] = {
1238374,
1285933,
},
["Recoger estantería de biblioteca de Lunargenta"] = {
1238375,
},
["Recoger candelabro de elfo de sangre"] = {
1238377,
},
["Recoger silla de madera de Lunargenta"] = {
1238378,
},
["Recoger cajón de almacenamiento relicario"] = {
1238379,
},
["Recoger alfombra sin'dorei rectangular"] = {
1238380,
},
["Recoger alfombra sin'dorei larga"] = {
1238381,
},
["Recoger alfombra sin'dorei circular"] = {
1238382,
},
["Recoger mesa de Lunargenta circular"] = {
1238385,
},
["Recoger mesa de Lunargenta larga"] = {
1238388,
},
["Recoger réplica de máquina topo Hierro Negro"] = {
1238389,
},
["Recoger árbol del Festival de Invierno"] = {
1238390,
},
["Recoger colección de escrituras arathi"] = {
1238391,
},
["Recoger cáliz con joyas del consejo"] = {
1238393,
},
["Recoger literatura de Dornogal"] = {
1238394,
},
["Recoger literatura de Taelloch"] = {
1238395,
},
["Recoger literatura de Gundargaz"] = {
1238396,
},
["Recoger campanillas violetas silvestres"] = {
1238397,
},
["Recoger campanillas violetas crecidas"] = {
1238398,
},
["Recoger campanillas violetas en arco"] = {
1238399,
},
["Recoger planta de lechuga algari"] = {
1238400,
},
["Recoger ruleta de S.U.E.R.T.E. del Gallagio"] = {
1238401,
},
["Recoger cohete sin propulsión"] = {
1238402,
},
["[DNT] [AUTOGEN] Collect Relaxing Goblin Beach Chair with Cup Gripper - DO NOT USE - new asset"] = {
1238403,
},
["Recoger sillón puf de Minahonda"] = {
1238404,
},
["Recoger cama de cuatro tubos cómoda"] = {
1238405,
},
["Recoger biblioteca de Minahonda"] = {
1238406,
},
["Recoger flamenco de patio \"elegante\""] = {
1238407,
},
["Recoger bañera de retazos oxidada"] = {
1238408,
},
["Recoger sombrilla goblin reforzada"] = {
1238409,
},
["Recoger estante de pared de Minahonda"] = {
1238410,
},
["Recoger banco atornillado oxidado"] = {
1238411,
},
["Recoger silla de Minahonda propulsada por resortes"] = {
1238412,
},
["Recoger mesa redonda de Minahonda"] = {
1238413,
},
["Recoger barril de quema de basura"] = {
1238414,
},
["Almacenar guirnalda de luces goblin elegantes"] = {
1238415,
},
["Collect [DNT] Spring-Powered Pointer - DO NOT USE - new asset coming"] = {
1238416,
},
["Recoger cerca de Minahonda"] = {
1238417,
},
["Recoger poste de cerca de Minahonda"] = {
1238418,
},
["Recoger farola de Minahonda muy confiable"] = {
1238419,
},
["Recoger barril de almacenamiento con placas oxidadas"] = {
1238420,
},
["Recoger cajón de almacenamiento con placas oxidadas"] = {
1238422,
},
["Recoger cofre de almacenamiento de rueda trituradora"] = {
1238423,
},
["Recoger fuente potenciada con cohetes"] = {
1238424,
},
["Recoger puesto de mercado de Minahonda"] = {
1238425,
},
["Recoger surtido de depredador kaheti"] = {
1238426,
},
["Recoger hiedra de rincón acechante"] = {
1238427,
},
["Recoger arbusto boj pequeño"] = {
1238428,
},
["Recoger ramo de amapolas pequeño"] = {
1238429,
},
["Recoger candelabro de elfo de sangre encantado"] = {
1238430,
},
["Agregar cuadro \"Límites de Val'sharah\""] = {
1238431,
},
["Recoger tomo de intriga de Lunargenta"] = {
1238432,
},
["Recoger caja de madera de Forjatiniebla"] = {
1238433,
},
["Recoger cesta de mimbre"] = {
1238434,
},
["Recoger cesta de mimbre vacía"] = {
1238435,
},
["Recoger cama de madera sólida"] = {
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
["Recoger ataúd de madera sólido"] = {
1238473,
},
["Recoger ataúd de madera abierto"] = {
1238475,
},
["Recoger tapa de ataúd de madera"] = {
1238476,
},
["Recoger puerta interior de madera sólida"] = {
1238477,
},
["Recoger ventana de Villadorada"] = {
1238478,
},
["Recoger percha de grifo"] = {
1238479,
},
["Recoger bandeja de frutas pequeña"] = {
1238480,
},
["Recoger fuente de piedra grande"] = {
1238481,
},
["Recoger fuente de piedra pequeña"] = {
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
["Recoger puesto de mercado de Ventormenta vacío"] = {
1238487,
},
["Recoger puesto de vendedor de frijoles de Ventormenta"] = {
1238489,
},
["Recoger puesto de vendedor de productos de Ventormenta"] = {
1238490,
},
["Recoger puesto de mercader de especias de Ventormenta"] = {
1238491,
},
["Recoger regalo de Gilneas"] = {
1238492,
},
["Recoger pared de biblioteca secreta"] = {
1238493,
},
["Recoger árbol de laurel encantador"] = {
1238494,
},
["Recoger mesa de madera cubierta"] = {
1238496,
},
["Collect [DNT] Sturdy Wooden Table - DO NOT USE"] = {
1238497,
},
["Recoger mesa de madera sólida"] = {
1238498,
},
["Recoger biblioteca de madera sólida"] = {
1238500,
},
["Recoger biblioteca de madera sólida alta"] = {
1238501,
},
["Recoger tienda sólida para la intemperie"] = {
1238503,
},
["Recoger tienda de refugio sólida"] = {
1238504,
},
["Recoger carreta con techo sólida"] = {
1238505,
},
["Recoger carreta descubierta sólida"] = {
1238506,
},
["Recoger carreta cubierta sólida"] = {
1238507,
},
["Agregar cuadro \"Cañón del amanecer\""] = {
1238508,
},
["Recoger estante de madera sólido"] = {
1238509,
},
["Recoger pozo de construcción sólida"] = {
1238510,
},
["Recoger carretilla de madera sólida"] = {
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
["Recoger pilar interior de madera sólido"] = {
1238516,
},
["Recoger pared interior simple"] = {
1238517,
},
["Recoger puerta interior simple"] = {
1238519,
},
["Recoger pared estrecha interior simple"] = {
1238520,
},
["Recoger cómoda de Suramar"] = {
1238521,
},
["Recoger escritorio sin'dorei para estudiar"] = {
1238522,
},
["Recoger chimenea con colmillos"] = {
1238523,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Interior Wall - DO NOT USE"] = {
1238524,
},
["Recoger telaraña de techo"] = {
1238525,
},
["Recoger telaraña con forma de tienda"] = {
1238526,
},
["Recoger telaraña colgante pequeña"] = {
1238527,
},
["Recoger telaraña colgante grande"] = {
1238528,
},
["Recoger telaraña de pilar"] = {
1238529,
},
["Recoger tambor de Altamontaña grande"] = {
1238530,
},
["Recoger cerca de cuero tauren"] = {
1238531,
},
["Recoger poste de cerca tauren"] = {
1238532,
},
["Recoger olla de sopa tauren"] = {
1238533,
},
["Recoger maíz blanqueado seco"] = {
1238534,
},
["Recoger biblioteca abandonada"] = {
1238535,
},
["Recoger farol de nave oscura"] = {
1238539,
},
["Recoger tambor ritual zandalari"] = {
1238542,
},
["Recoger aplique zandalari"] = {
1238543,
},
["Recoger lámpara de fuego craneal zandalari"] = {
1238544,
},
["Recoger cerca de Zuldazar"] = {
1238545,
},
["Recoger poste de cerca de Zuldazar"] = {
1238546,
},
["Recoger Akunda el Tapiz"] = {
1238547,
},
["Recoger tapiz zanchuli"] = {
1238548,
},
["[DNT] [AUTOGEN] Collect Partition Doorway (WMO) - DO NOT USE"] = {
1238549,
},
["[DNT] [AUTOGEN] Collect Partition Pillar (WMO) - DO NOT USE"] = {
1238550,
},
["Recoger cama de Karabor"] = {
1238551,
},
["Recoger biblioteca draénica"] = {
1238552,
},
["Recoger topiaria esférica draénica"] = {
1238553,
},
["Recoger cofre de almacenamiento draénico"] = {
1238556,
},
["Recoger luz draenetista colgante"] = {
1238557,
},
["Recoger brasero Hierro Negro"] = {
1238558,
},
["Recoger tienda de expedición Hierro Negro"] = {
1238559,
},
["Recoger bandeja de humano hambriento"] = {
1238560,
},
["Recoger libro de Tirisgarde \"Tempestad\""] = {
1238561,
},
["Recoger banco de madera orco"] = {
1238562,
},
["Recoger olla de Draenor"] = {
1238563,
},
["Recoger litera Roca Negra"] = {
1238564,
},
["Recoger caja fuerte Roca Negra"] = {
1238565,
},
["Recoger aplique de Orgrimmar"] = {
1238566,
},
["Recoger emblema de batalla de la Horda"] = {
1238567,
},
["Recoger expositor de armas Roca Negra"] = {
1238568,
},
["Recoger armamento forjado por orcos"] = {
1238569,
},
["Recoger biblioteca Lobo Gélido"] = {
1238570,
},
["Recoger brasero de señal de Durotar"] = {
1238571,
},
["Recoger brasero colgante de Durotar"] = {
1238573,
},
["Recoger poste de cerca orco"] = {
1238574,
},
["Recoger reposapiés Grito de Guerra"] = {
1238575,
},
["Recoger mesa redonda Lobo Gélido"] = {
1238576,
},
["Recoger estufa comunal orca"] = {
1238577,
},
["Recoger tablero de dardos hacha Lobo Gélido"] = {
1238578,
},
["Agregar cuadro \"El archimago caído\""] = {
1238579,
},
["Agregar cuadro \"El estudio final\""] = {
1238580,
},
["Agregar cuadro \"Una noche en el Dominio Enjoyado\""] = {
1238582,
},
["Recoger silla de respaldo alto élfica antigua"] = {
1238585,
},
["Recoger tótem de Altamontaña"] = {
1238586,
},
["Recoger brasero de Tótem del Trueno"] = {
1238587,
},
["Recoger canoa de Toro de Piedra"] = {
1238589,
},
["Recoger cesta de río blanqueada"] = {
1238590,
},
["Recoger tambor de Altamontaña pequeño"] = {
1238591,
},
["Collect [DNT] Tauren Hanging Brazier - DO NOT USE - new asset"] = {
1238592,
},
["Recoger brasero de adalid"] = {
1238593,
},
["Recoger red de Cuenca del Río"] = {
1238594,
},
["Recoger tarro de Cuenca del Río"] = {
1238595,
},
["Recoger cofre de almacenamiento tauren"] = {
1238596,
},
["Recoger cofre de almacenamiento Cuerno del Cielo"] = {
1238597,
},
["Recoger molino vertical tauren"] = {
1238598,
},
["Recoger estandarte de la Reina alma en pena"] = {
1238599,
},
["Recoger barril con anillos de Lordaeron"] = {
1238600,
},
["Recoger bote de añublo inerte"] = {
1238601,
},
["Recoger silla de madera de Tirisfal"] = {
1238602,
},
["Recoger silla con pinchos renegada"] = {
1238603,
},
["Recoger cajón rayado de Lordaeron"] = {
1238604,
},
["Recoger cajón rayado de Lordaeron abierto"] = {
1238605,
},
["Recoger farol de Lordaeron"] = {
1238606,
},
["Recoger farol colgante de Lordaeron"] = {
1238608,
},
["Recoger farol de fuego maldito"] = {
1238609,
},
["Recoger farol colgante de fuego maldito"] = {
1238610,
},
["Recoger mesa con tachuelas renegada"] = {
1238612,
},
["Recoger mesa de planificación de guerra renegada"] = {
1238613,
},
["Recoger mesa larga renegada"] = {
1238614,
},
["Recoger tienda de guerra renegada grande"] = {
1238615,
},
["Recoger tienda de guerra renegada pequeña"] = {
1238616,
},
["Recoger aplique de Lordaeron"] = {
1238618,
},
["Recoger aplique de fuego maldito"] = {
1238619,
},
["Recoger antorcha de Lordaeron"] = {
1238620,
},
["Recoger antorcha de fuego maldito"] = {
1238621,
},
["Recoger cofre con pinchos de Entrañas"] = {
1238622,
},
["Recoger expositor de armas con pinchos de Lordaeron"] = {
1238624,
},
["Recoger bandeja de langostas al estilo de Boralus"] = {
1238625,
},
["Recoger cama zandalari dorada"] = {
1238627,
},
["Recoger banco de trol cansado"] = {
1238628,
},
["Recoger biblioteca de Gonk"] = {
1238629,
},
["Recoger palanquín zandalari"] = {
1238631,
},
["Recoger taburete de Zuldazar"] = {
1238632,
},
["Recoger forja de Dazar'alor"] = {
1238633,
},
["Recoger gong dorado de Bwonsamdi"] = {
1238634,
},
["Collect [DNT] Zuldazar Cook's Griddle - DO NOT USE"] = {
1238635,
1250577,
},
["Recoger ídolo de Rezan, loa de reyes"] = {
1238637,
},
["Recoger ídolo de Pa'ku, maestra de los vientos"] = {
1238639,
},
["Recoger tienda de mercado de Dazar'alor"] = {
1238641,
},
["Recoger máscara pequeña de Bwonsamdi, loa de las tumbas"] = {
1238643,
},
["Recoger altar de loa dorado"] = {
1238645,
},
["Collect [DNT] Zandalari Wall Shelf - DO NOT USE"] = {
1238646,
},
["Recoger mesa zandalari dorada"] = {
1238647,
},
["Recoger tienda de Dazar'alor roja"] = {
1238649,
},
["Recoger tomo venthyriano de pecados imperdonables"] = {
1238650,
},
["Recoger ataúd de Rémol"] = {
1238651,
},
["Recoger tapa de ataúd de Rémol"] = {
1238652,
},
["Recoger cerca de Lordaeron"] = {
1238653,
},
["Recoger poste de cerca de Lordaeron"] = {
1238654,
},
["[DNT] [AUTOGEN] Collect Green Book of Runes - DO NOT USE"] = {
1238655,
},
["Recoger silla de madera con tachuelas"] = {
1238657,
},
["Recoger mesa de cocina pandaren"] = {
1238658,
},
["Recoger pared de piedra pandaren"] = {
1238659,
},
["Recoger taburete de cuna pandaren"] = {
1238661,
},
["Recoger mesa pandaren cuadrada"] = {
1238662,
},
["Recoger mesa de madera pandaren"] = {
1238663,
},
["Recoger cama de madera gilneana"] = {
1238664,
},
["Recoger banco gilneano"] = {
1238665,
},
["Recoger caldero gilneano"] = {
1238666,
},
["Recoger gallinero huargen"] = {
1238667,
},
["[DNT] [AUTOGEN] Collect Gilnean Problem Solver - Do Not Use - Updated Asset Available"] = {
1238668,
},
["Recoger barril de celebración gilneano"] = {
1238669,
},
["Recoger lámpara zandalari de piedra"] = {
1238670,
},
["Recoger máscara grande de Bwonsamdi, loa de las tumbas"] = {
1238671,
},
["Basilisco de escoria"] = {
1238729,
},
["Recoger silla de Orgrimmar"] = {
1238730,
},
["Recoger brasero rústico"] = {
1238731,
},
["Recoger brasero elevado de Muro de Escarcha"] = {
1238752,
},
["Recoger carrito haranir sólido"] = {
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
["Recoger tocador encantado elegante"] = {
1238757,
},
["Cosechadora de restos"] = {
1238913,
},
["Botón rojo pequeño"] = {
1238914,
},
["Compañero níveo diminuto"] = {
1238915,
},
["Recoger mesa de noche de Orgrimmar"] = {
1238933,
},
["Recoger cofre de madera resistente"] = {
1238935,
},
["Recoger sillón encantador amplio"] = {
1238936,
},
["Recoger alacena reforzada con hierro"] = {
1238937,
},
["Recoger chimenea de Recinto del Disparo Certero"] = {
1238938,
},
["Recoger piedra lunar de tejesueños rúnica"] = {
1238948,
},
["Recoger escritorio de madera de trabajador"] = {
1238949,
},
["[DNT] [AUTOGEN] Collect Cornerstone 02 - DO NOT USE"] = {
1238950,
},
["Recoger cama con colmillos de Orgrimmar"] = {
1239012,
},
["Recoger espejo de pie reforzado con hierro"] = {
1239013,
},
["Recoger ventana opaca de Suramar"] = {
1239014,
},
["Recoger ventana de Suramar elaborada"] = {
1239015,
},
["Recoger ventana ocre octagonal"] = {
1239016,
},
["Recoger ventana ocre de hidromielería"] = {
1239017,
},
["Recoger ventana ocre ornamentada"] = {
1239018,
},
["[DNT] [AUTOGEN] Collect Cornerstone 01 - DO NOT USE"] = {
1239019,
},
["Aprender juguete: Eco de Xal'atath, Daga del Imperio Negro"] = {
1239072,
},
["Traslocador de la Guardia de las Sombras"] = {
1239107,
},
["Oleada vacioluz"] = {
1239138,
},
["Pequeño Daz'ti"] = {
1239142,
},
["Recoger pared interior de Bel'ameth"] = {
1239159,
},
["Recoger pilar interior redondo de Bel'ameth"] = {
1239160,
},
["Recoger puerta interior de Bel'ameth"] = {
1239161,
},
["Recoger pared estrecha interior de Bel'ameth"] = {
1239162,
},
["Bola de nieve rodante"] = {
1239176,
},
["Recoger pilar interior redondo de Lunargenta"] = {
1239185,
},
["Recoger pared estrecha interior de Lunargenta"] = {
1239192,
},
["Recoger pared interior de Lunargenta"] = {
1239193,
},
["Lanzar elixir"] = {
1239306,
},
["Recoger forja de Muro de Escarcha"] = {
1239337,
},
["Recoger brasero de señal ancestral"] = {
1239338,
},
["Recoger solucionador de problemas gilneano"] = {
1239339,
},
["Recoger enrejado de noble gilneano"] = {
1239340,
},
["Recoger enrejado rosa en arco"] = {
1239342,
},
["Recoger pared de piedra gilneana"] = {
1239343,
},
["Recoger farol de humo de Bradensbrook"] = {
1239402,
},
["Recoger pozo espinoso de Bradensbrook"] = {
1239404,
},
["Recoger cepo gilneano"] = {
1239430,
},
["Recoger tienda de expedición de Mechasur"] = {
1239431,
},
["Collect [DNT] Smoke Sconce - DO NOT USE - new asset"] = {
1239432,
},
["Recoger baño de lobitos"] = {
1239433,
},
["Recoger mesa de madera gilneana"] = {
1239434,
},
["Recoger estante de pared gilneano"] = {
1239435,
},
["Recoger mecedora gilneana"] = {
1239436,
},
["Recoger cerca de madera en declive"] = {
1239437,
},
["Recoger banco de Bel'ameth"] = {
1239438,
},
["[DNT] [AUTOGEN] Collect Ornamental Kaldorei Glaive - DO NOT USE - new asset coming"] = {
1239439,
},
["Recoger brasero de templo élfico"] = {
1239440,
},
["Faz real"] = {
1239480,
},
["Recoger puerta interior de Lunargenta"] = {
1239527,
},
["Recoger lámpara lunar de filigrana"] = {
1239613,
},
["Recoger glorieta de madera"] = {
1239614,
},
["Recoger fuente de piedra"] = {
1239615,
},
["Recoger adoquín redondo de Elwynn"] = {
1239616,
},
["Recoger adoquín de Elwynn"] = {
1239617,
},
["Recoger par de adoquines de Elwynn"] = {
1239618,
},
["Recoger conjunto de adoquines de Elwynn"] = {
1239619,
},
["Recoger mesa de bar de madera tallada"] = {
1239623,
},
["Recoger escritorio de burócrata de Orgrimmar"] = {
1239679,
},
["Recoger chimenea de maresabio"] = {
1239680,
},
["Cristal de recuerdos k'areshi"] = {
1239717,
},
["Recoger cama de plumas de Shala'nir"] = {
1239813,
},
["Recoger cerca de piedra kaldorei"] = {
1239814,
},
["Recoger poste de cerca de piedra kaldorei"] = {
1239815,
},
["Recoger asiento acolchado kaldorei"] = {
1239816,
},
["Recoger mesa redonda élfica"] = {
1239817,
},
["Recoger estante de pared kaldorei"] = {
1239818,
},
["Recoger tesoro kaldorei"] = {
1239819,
},
["Recoger barril de Bel'ameth"] = {
1239820,
},
["Recoger farola de luna creciente"] = {
1239827,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Talismán de destreza"] = {
1239931,
},
["Talismán de salvajismo"] = {
1239933,
},
["Talismán de adaptabilidad"] = {
1239936,
},
["Gran talismán de murciélago"] = {
1239938,
},
["Gran talismán de mangosta"] = {
1239941,
},
["Jabalí vil Colmillo de la muerte desguarnecido"] = {
1240003,
},
["Preparar caldero para frascos de Midnight"] = {
1240019,
1240195,
},
["Potencial infinito"] = {
1250078,
1250110,
},
["Recoger enrejado arathi sobrecrecido"] = {
1240035,
},
["Recoger fuente corrompida por el Vacío"] = {
1240036,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_TeleportPad01.m2"] = {
1240037,
},
["Recoger enfoque de sagrario de Lunargenta"] = {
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
["Piedra de hogar de Jefe de C.A.R.T.A. exprés"] = {
1240219,
},
["Preparar caldero para pociones de Midnight"] = {
1240225,
1240267,
},
["Recoger ventana de Fortesabio"] = {
1240268,
},
["Recoger farol azur flotante"] = {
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
["Recoger vela sin'dorei purificada"] = {
1240276,
},
["Recoger candelabro ornamentado de Lunargenta"] = {
1240277,
},
["Recoger farol flotante purificado"] = {
1240278,
},
["Recoger cojín de Suramar naranja"] = {
1240354,
},
["Recoger cojín de Suramar rojo"] = {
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
["Espira bendecida por el relámpago"] = {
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
["Recoger silla de Orgrimmar con respaldo alto"] = {
1240463,
},
["Recoger estante de madera reforzado con hierro"] = {
1240464,
},
["Recoger alfombra de cuero cosida"] = {
1240465,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["Recoger guirnalda de luces goblin elegantes"] = {
1240580,
},
["Krolusco perlescente"] = {
1240632,
},
["Aguja arcana de sastre de maná"] = {
1240700,
},
["Recoger mesa de madera de Bel'ameth"] = {
1240743,
},
["[DNT] [AUTOGEN] Collect Amirdrassil Stool - DO NOT USE - new asset"] = {
1240744,
},
["Recoger tienda de fabricante de Bel'ameth"] = {
1240746,
},
["Recoger tienda pequeña de Bel'ameth"] = {
1240787,
},
["Recoger taburete de madera pequeño"] = {
1240788,
},
["Recoger mesa de madera cubierta grande"] = {
1240789,
},
["Recoger mesa de noche de madera pequeña"] = {
1240790,
},
["Recoger cajón de madera tallado"] = {
1240791,
},
["Recoger expositor de armas sólido"] = {
1240792,
},
["Recoger portavelas de madera"] = {
1240793,
},
["Recoger mesa de madera sólida grande"] = {
1240794,
},
["Recoger tomo enano ornamentado"] = {
1240795,
},
["Recoger cajón de madera tallado abierto"] = {
1240796,
},
["Recoger aplique lunar de filigrana"] = {
1240797,
},
["Recoger aplique de Forjatiniebla"] = {
1240798,
},
["[DNT] [AUTOGEN] Collect Ornate Ironforge Bench - DO NOT USE - new asset coming"] = {
1240888,
},
["[DNT] [AUTOGEN] Collect Pyrewood Glass Bottle - DO NOT USE - duplicate"] = {
1240889,
},
["Atiborrador transportado"] = {
1241070,
},
["Último almuerzo de Sthaarbs"] = {
1241076,
},
["Recoger farola en brote"] = {
1241181,
},
["Recoger banco corto de Orgrimmar"] = {
1241183,
},
["Recoger cajón reforzado con hierro"] = {
1241184,
},
["Recoger mesa de madera resistente al clima"] = {
1241185,
},
["Recoger banco de madera revestido de cuero"] = {
1241186,
},
["Recoger guirnalda de luces de Boralus"] = {
1241202,
},
["Recoger banco de cuero acogedor"] = {
1241203,
},
["Recoger biblioteca grande de Orgrimmar"] = {
1241204,
},
["Recoger alfombra de cuero pequeña"] = {
1241205,
},
["Collect [DNT] Spiky Banded Barrel - DO NOT USE - duplicate"] = {
1241206,
},
["Cuadriga OC91"] = {
1241263,
},
["Cápsula de energía devorada"] = {
1241314,
},
["Recoger barril con anillos pinchudo"] = {
1241323,
},
["Recoger plataforma de vigas de Ventormenta"] = {
1241365,
},
["Recoger plataforma redonda de Ventormenta"] = {
1241383,
},
["Recoger plataforma grande de Ventormenta"] = {
1241384,
},
["Recoger plataforma pequeña de Ventormenta"] = {
1241385,
},
["Recoger plataforma en ángulo de Ventormenta"] = {
1241386,
},
["Recoger plataforma de vigas de Lunargenta"] = {
1241387,
},
["Recoger plataforma grande de Lunargenta"] = {
1241388,
},
["Recoger plataforma pequeña de Lunargenta"] = {
1241389,
},
["Recoger plataforma en ángulo de Lunargenta"] = {
1241390,
},
["Recoger plataforma redonda de Lunargenta"] = {
1241391,
},
["Recoger plataforma de vigas de Bel'ameth"] = {
1241392,
},
["Recoger plataforma grande de Bel'ameth"] = {
1241393,
},
["Recoger plataforma pequeña de Bel'ameth"] = {
1241394,
},
["Recoger plataforma en ángulo de Bel'ameth"] = {
1241395,
},
["Recoger plataforma redonda de Bel'ameth"] = {
1241396,
},
["Recoger plataforma de vigas de Orgrimmar"] = {
1241397,
},
["Recoger plataforma redonda de Orgrimmar"] = {
1241398,
},
["Recoger plataforma grande de Orgrimmar"] = {
1241399,
},
["Recoger plataforma pequeña de Orgrimmar"] = {
1241400,
},
["Recoger plataforma en ángulo de Orgrimmar"] = {
1241401,
},
["Destrero de Inarius"] = {
1241429,
},
["Entrenamiento estratégico de la Daga Crepuscular"] = {
1249102,
},
["Pergamino de resistencia"] = {
1249543,
},
["Conjunto: Costura carmesí de Lana'thel"] = {
1241657,
},
["Hocicote vil oxitallo"] = {
1241750,
},
["Hocicote vil crepusculino"] = {
1241756,
},
["Hocicote vil pelorrancio"] = {
1241760,
},
["Hocicote vil cuernosucio"] = {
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
["Llevando una saeta de balista"] = {
1241928,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Gourd01.m2"] = {
1242052,
},
["Recoger calabazas huecas de Harandar"] = {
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
["Recoger calabacino de agua de manantial con tapón"] = {
1242058,
},
["Recoger estante de hierbas haranir"] = {
1242059,
},
["Recoger rueda para moler de Forjatiniebla"] = {
1242063,
},
["Recoger sierra de mesa de los Hierro Negro"] = {
1242064,
},
["Recoger biblioteca de Forjaz"] = {
1242065,
},
["Recoger biblioteca pequeña de Forjaz"] = {
1242066,
},
["Recoger farola de Roca Negra"] = {
1242067,
},
["Recoger rotonda imbuida de luz"] = {
1242068,
},
["Recoger cuenco de pigmentos haranir rojizo"] = {
1242079,
},
["Recoger cuenco de pigmentos haranir anegado"] = {
1242080,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl03.m2"] = {
1242081,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl04.m2"] = {
1242082,
},
["Recoger biblioteca de Kharanos"] = {
1242104,
},
["Recoger asiento de Forjaz robado"] = {
1242105,
},
["Recoger farol colgante de Thelsamar"] = {
1242106,
},
["Recoger mesa de madera de Forjaz"] = {
1242107,
},
["Recoger mesa cuadrada de Pico Tormenta"] = {
1242108,
},
["Recoger mesa enana redonda"] = {
1242109,
},
["Recoger mesa ornamentada de Forjaz"] = {
1242110,
},
["Recoger pozo Martillo Salvaje deteriorado"] = {
1242111,
},
["Recoger fuente Martillo Salvaje sobrecrecida"] = {
1242112,
},
["Recoger candelabro de los Hierro Negro"] = {
1242117,
},
["Llevando auxilio"] = {
1242168,
},
["Recoger cortina elegante recogida del lado derecho"] = {
1242176,
},
["Pielsombría robabrebaje"] = {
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
["Recoger cristal etercargado grande"] = {
1242300,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Crystal02_Floating.m2"] = {
1242301,
},
["Recoger cristal ambiental etercargado"] = {
1242302,
},
["Disfraz de cultista crepuscular"] = {
1242307,
},
["Recoger H.E.R.R.A.M.I.E.N.T.A.S. gnómicas"] = {
1242327,
},
["Recoger guardia gnomo autómata"] = {
1242328,
},
["Recoger pescagnomos industrial discontinuado"] = {
1242329,
},
["Recoger farola mecánica gnómica"] = {
1242330,
},
["Recoger plataforma de reclamación redundante"] = {
1242331,
},
["Recoger reflector colgante de Mecalópolis"] = {
1242332,
},
["Recoger distribuidor de sustento mecagnomo"] = {
1242333,
},
["Recoger megabobina de Tesla gnómica"] = {
1242334,
},
["Recoger bobina de Tesla gnómica"] = {
1242335,
},
["Recoger candelabro de Forjaz"] = {
1242336,
},
["Recoger emblema de acero de Forjaz"] = {
1242337,
},
["Recoger poste de cerca de Forjaz"] = {
1242338,
},
["Recoger cerca de Forjaz"] = {
1242339,
},
["Aumento atiborrado de almas"] = {
1242347,
},
["Recoger lámpara de emergencia pequeña"] = {
1242361,
},
["Recoger lámpara de emergencia"] = {
1242362,
},
["Recoger lámpara de ojoluz de Mecalópolis"] = {
1242363,
},
["Recoger miniatura de sol artificial de Mecalópolis"] = {
1242364,
},
["Recoger lanzallamas de seguridad gnómica"] = {
1242365,
},
["Recoger sillón encantador"] = {
1242366,
},
["Recoger engranaje de C.A.S.A. grande"] = {
1242367,
},
["Lupas de precisión Ojo de mago"] = {
1242461,
},
["Lente cristalino de escriba thalassiano"] = {
1242462,
},
["Escrutinadores de texto impecables"] = {
1242463,
},
["Prisma rúnico thalassiano armonizado"] = {
1242464,
},
["Piedra de hogar cósmica"] = {
1242509,
},
["Recoger biblioteca baja de Orgrimmar"] = {
1242811,
},
["Recoger enrejado de madera sólido"] = {
1242813,
},
["Cenizas de Belo'ren"] = {
1242904,
},
["Mecatraje forjado con Luz"] = {
1243003,
},
["Recoger poste de cerca gnómico"] = {
1243031,
},
["Recoger cerca gnómica"] = {
1243032,
},
["Recoger cajón de movimiento perpetuo"] = {
1243033,
},
["Recoger barrilraíz atornillado"] = {
1243034,
},
["Recoger barrilraíz de autocierre"] = {
1243035,
},
["Recoger cajón mecánico pequeño"] = {
1243036,
},
["Recoger silla de tuercas"] = {
1243037,
},
["Recoger engranaje de C.A.S.A. pequeño"] = {
1243038,
},
["Recoger pila de engranajes gnómicos"] = {
1243039,
},
["Recoger recalibrador atómico desactivado "] = {
1243040,
},
["Recoger mecacofre de mecaalmacenamiento"] = {
1243041,
},
["Recoger expositor de armamento de Mecalópolis"] = {
1243042,
},
["Recoger hexamesa resistente"] = {
1243043,
},
["Recoger mesa larga revestida de cuero"] = {
1243044,
},
["Recoger cómoda de Orgrimmar abierta"] = {
1243045,
},
["Recoger espejo de pie del Ventajo"] = {
1243046,
},
["Recoger fuente del Ventajo"] = {
1243047,
},
["Recoger mesa de picnic de leñador"] = {
1243048,
},
["Recoger mesa larga resistente"] = {
1243049,
},
["Recoger mesa de bar del Ventajo"] = {
1243050,
},
["Recoger barril con anillos pinchudo abierto"] = {
1243051,
},
["Recoger cajón reforzado con hierro abierto"] = {
1243052,
},
["Distorsiogarra incorpórea"] = {
1243118,
},
["Zo'ya"] = {
1243337,
},
["Fasemiauta"] = {
1243343,
},
["Recoger estandarte del Distrito de los Enanos"] = {
1243353,
},
["Recoger bolsa de dormir grúmel"] = {
1243354,
},
["Recoger candelero con colmillos"] = {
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
["Recoger gran cortina de pared élfica"] = {
1243360,
},
["Recoger decantador de vino del Frontal de la Muerte"] = {
1243361,
},
["Recoger vinosolar thalassiano de autoservicio"] = {
1243362,
},
["Golpe de lanza distorsionada"] = {
1243411,
},
["Recoger cama de vapor gnómica"] = {
1243422,
},
["Recoger mesa con piñones gnómica"] = {
1243423,
},
["Recoger mesa de doble pilón"] = {
1243424,
},
["Recoger plato de fideos con menta y caramelo"] = {
1243425,
},
["Recoger taza de té de dracthyr elegante"] = {
1243426,
},
["Recoger frasco de cenizamiel decorativo"] = {
1243427,
},
["Recoger hogaza mineral cortada dórnica"] = {
1243428,
},
["Recoger ladrillo símil queso de hospitalidad terránea"] = {
1243429,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Food_CheeseBoard01.m2 - DO NOT USE - duplicate"] = {
1243430,
},
["Recoger almohada cilíndrica elegante"] = {
1243431,
},
["Sombrolince del ocaso"] = {
1243582,
},
["Sobrestante forjado en el Vacío"] = {
1243589,
},
["Sombrolince feroz"] = {
1243593,
},
["Sombrolince acecharraíces"] = {
1243597,
},
["Sombrolince de marfil"] = {
1243598,
},
["Recoger saco de dormir grúmel"] = {
1243650,
},
["Recoger silla de madera sólida alta"] = {
1243651,
},
["Cartera triunfante de crestalboradas de campeón"] = {
1243680,
},
["Paquete de celebración de crestalboradas de héroe"] = {
1243682,
},
["Conjunto glorioso de crestalboradas míticas"] = {
1243683,
},
["Faltriquera de crestalboradas de veterano."] = {
1243685,
},
["Cartera de crestalboradas de campeón"] = {
1243686,
},
["Paquete de crestalboradas de héroe"] = {
1243687,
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
["Recoger brasero de maná colgante"] = {
1243761,
},
["Small Test Memento"] = {
1243778,
},
["Parapodio azhiccarano"] = {
1243818,
},
["Llamado de general forestal"] = {
1243876,
},
["Tejido maléfico necrótico"] = {
1243883,
},
["Poder azerothiano"] = {
1243903,
},
["Large Test Memento"] = {
1243906,
},
["Recoger cultivo de hongos de Zangar"] = {
1243930,
},
["Recoger banco de madera arqueado"] = {
1243932,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Spool01.m2"] = {
1243934,
},
["Mojar la pluma"] = {
1243971,
},
["Tambores tocados por el vacío"] = {
1243972,
},
["Aplicar refuerzo para armadura de cazador del bosque"] = {
1243975,
1243976,
},
["Aplicar refuerzo para armadura de explorador thalassiano"] = {
1243977,
1243978,
},
["Aplicar refuerzo para armadura de caballero de sangre"] = {
1243979,
1243980,
},
["Pluma de escritor inspirada"] = {
1243994,
},
["Materiales del Frontal de la Muerte"] = {
1259297,
},
["Cosechadora retorcida de la Guardia de las Sombras"] = {
1244007,
1246544,
},
["Chaotic Nethergate"] = {
1244008,
},
["Cajón de suministros k'areshi"] = {
1244013,
},
["Destino tejido"] = {
1244029,
},
["Cajón de suministros de negociante"] = {
1244065,
},
["Consola locus"] = {
1244076,
},
["Puesto etéreo"] = {
1244085,
},
["Gafas k'areshi superlujosas"] = {
1244099,
},
["Recoger prensa de kafa"] = {
1244104,
},
["Senda oculta de acechador invisible"] = {
1244113,
},
["Recoger tomo de astucia de Forjatiniebla"] = {
1244117,
},
["Recoger tomo de sabiduría pandaren"] = {
1244118,
},
["Recoger tomo de fe draenei"] = {
1244119,
},
["Recoger notas de trabajo del escriba"] = {
1244120,
},
["Agregar cuadro \"Despensa acogedora\""] = {
1244121,
},
["Agregar cuadro \"Fruta de los Arcan'dor\""] = {
1244122,
},
["Agregar cuadro \"Ojos al cielo\""] = {
1244123,
},
["Agregar cuadro \"Conjuración saludable\""] = {
1244124,
},
["Agregar cuadro \"Los lirios\""] = {
1244125,
},
["Agregar cuadro \"Escalones rotos\""] = {
1244126,
},
["Agregar cuadro \"A través del portal\""] = {
1244127,
},
["Agregar cuadro \"Soles sonrientes\""] = {
1244128,
},
["Agregar cuadro \"Perspectiva shu'halo\""] = {
1244129,
},
["Agregar cuadro \"Presagio de maresabio\""] = {
1244130,
},
["Agregar cuadro \"El destino de toda vida\""] = {
1244131,
},
["Recoger tomo de temple de los Renegados"] = {
1244132,
},
["Agregar cuadro \"Té y pecado\""] = {
1244133,
},
["Agregar cuadro \"Venganza de la Luz\""] = {
1244134,
},
["Recoger tomo abierto de la dedicación del dragón"] = {
1244135,
},
["Recoger tomo del dragón perdido"] = {
1244136,
},
["Recoger tomo de creencias del relicario"] = {
1244137,
},
["Recoger registros del escriba kaheti"] = {
1244138,
},
["Recoger tomo de directivas terráneas"] = {
1244139,
},
["Recoger banco de cuero ancho"] = {
1244140,
},
["Recoger espejo de pared del Ventajo"] = {
1244141,
},
["Recoger abrevadero de agua de agricultor"] = {
1244142,
},
["Recoger comedero sólido lleno de heno"] = {
1244143,
},
["Recoger banco de piedra tallado"] = {
1244144,
},
["[DNT] [AUTOGEN] Collect Plush Cushioned Chair - DO NOT USE - new asset coming"] = {
1244145,
},
["Recoger brasero resistente"] = {
1244146,
},
["Recoger poste de luz de Punto del Fundador"] = {
1244147,
},
["Recoger farola de Punto del Fundador"] = {
1244148,
},
["Recoger comedero sólido"] = {
1244149,
},
["Collect [DNT] Unlit Tusked Sconce - DO NOT USE"] = {
1244150,
},
["Recoger aplique colgante con colmillos"] = {
1244151,
},
["Recoger barril con anillos astado"] = {
1244152,
},
["Recoger barril con anillos astado abierto"] = {
1244153,
},
["Recoger banco largo de Orgrimmar"] = {
1244154,
},
["Recoger cajón rayado burdo"] = {
1244155,
},
["Recoger cajón rayado burdo abierto"] = {
1244156,
},
["Sincronización de poder infinito"] = {
1244172,
},
["Aspecto de fasenauta"] = {
1244178,
},
["Atuendo: Traje de baño ligado al Vacío"] = {
1244197,
},
["Chispa de luz estelar fracturada"] = {
1244210,
},
["Elekk con crestas de trueno"] = {
1244247,
},
["Elekk chamuscado por cenizas"] = {
1244259,
},
["Elekk arrasado por el Vacío"] = {
1244260,
},
["Elekk forjado por la Legión"] = {
1244261,
},
["Invocar monumento de jade"] = {
1244268,
},
["Arsenal: Armamento etéreo"] = {
1244280,
},
["Recoger mesa de madera cubierta pequeña"] = {
1244372,
},
["Recoger mesa de madera sólida pequeña"] = {
1244373,
},
["Recuerdo de época resonante"] = {
1244387,
},
["Recuerdo de época perfeccionado"] = {
1244388,
},
["Catalejo de cazador de esencia"] = {
1244402,
},
["Célula etérea forjada con maná"] = {
1244405,
},
["Symbiotic Ethergauze"] = {
1244406,
},
["Incorporeal Essence-Gorger"] = {
1244410,
},
["Twisted Mana Sprite"] = {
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
["Recoger maceta en fila fúngica magnífica"] = {
1244426,
},
["Recoger jarro fúngico sellado"] = {
1244427,
},
["Recoger jarro fúngico abierto"] = {
1244428,
},
["Recoger cojín elegante"] = {
1244429,
},
["Conjunto: Atuendo azur de jinete vil"] = {
1244438,
},
["Conjunto: Atuendo a la moda del motociclista vil fanático"] = {
1244440,
},
["Conjunto: Atuendo de fuego infernal de atracador vil"] = {
1244442,
},
["Conjunto: Atuendo arcano de atracador vil"] = {
1244445,
},
["Recoger pila de dumplings de mushan"] = {
1244573,
},
["Recoger silla de Orgrimmar pequeña"] = {
1244574,
},
["Recoger bandeja con kebab de draco"] = {
1244575,
},
["Recoger bandeja con bestia de río asada"] = {
1244576,
},
["Recoger bandeja con fruta floral de Valdrakken"] = {
1244577,
},
["Recoger bandeja con costillas de brúfalo"] = {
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
["Recoger maceta rústica de Harandar"] = {
1244588,
},
["Recoger putreseta luminosa"] = {
1244589,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Brazier01_Unlit.m2"] = {
1244590,
},
["Esporas prometedoras"] = {
1244614,
},
["Recoger puerta tallada elegante"] = {
1244954,
},
["Recoger enrejado de vides élfico"] = {
1244955,
},
["Recoger brasero de señal pandaren"] = {
1245016,
},
["Recoger atril de erudito pandaren"] = {
1245017,
},
["Recoger biblioteca de erudito pandaren"] = {
1245019,
},
["Recoger quemador de incienso del Templo de Jade"] = {
1245020,
},
["Recoger puerta de ápices"] = {
1245021,
},
["Recoger pedestal de Dalaran"] = {
1245023,
},
["Recoger brasero titánico de MADRE"] = {
1245024,
},
["Recoger ojo capturado de N'Zoth"] = {
1245026,
},
["Recoger biblioteca de eremita"] = {
1245027,
},
["Recoger despensa pandaren"] = {
1245028,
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
["Destrero sagrado del Jinete decapitado"] = {
1245205,
},
["Recoger puerta Faucedraco de hierro"] = {
1245211,
},
["Recoger poste de piedra pandaren"] = {
1245212,
},
["Recoger farola de piedra pandaren"] = {
1245213,
},
["Recoger cometa de la Grulla Roja"] = {
1245214,
},
["Recoger faroles de papel colgantes"] = {
1245215,
},
["Recoger farol colgante de la suerte"] = {
1245216,
},
["Recoger olla de El Alcor"] = {
1245217,
},
["Recoger pozo de Zarpa'don"] = {
1245218,
},
["Recoger banco de viajero de la suerte"] = {
1245220,
},
["Recoger fuente de dragón del Templo de Jade"] = {
1245221,
},
["Recoger barril de brebaje de Cerveza de Trueno"] = {
1245222,
},
["Recoger alfombra de meandro pandaren"] = {
1245223,
},
["[DNT] [AUTOGEN] Collect Kun-Lai Lacquered Rickshaw - do not use - new asset"] = {
1245224,
},
["Recoger pedestal de Kotmogu"] = {
1245225,
},
["Recoger orbe de poder de Kotmogu"] = {
1245226,
},
["Recoger carreta de dumplings intemporal"] = {
1245227,
},
["[DNT] [AUTOGEN] Collect Hanging Paper Lanterns - do not use - duplicate"] = {
1245228,
},
["Recoger bandera de duelo de la Alianza"] = {
1245229,
},
["Recoger bandera de duelo de la Horda"] = {
1245230,
},
["Recoger bandera de centinelas Ala de Plata"] = {
1245231,
},
["Recoger bandera de escoltas Grito de Guerra"] = {
1245232,
},
["[DNT] [AUTOGEN] Collect Kyrian Spirit Healer - DO NOT USE - NPC tech not ready yet"] = {
1245233,
},
["Recoger vagón de Minas Repterráneas"] = {
1245234,
},
["Recoger cristal de Infrabundancia"] = {
1245235,
},
["Recoger cañón distorsionado k'areshi desactivado"] = {
1245236,
},
["Recoger chimenea pandaren"] = {
1245237,
},
["Recoger bandera de duelo de contendiente"] = {
1245253,
},
["Recoger estandarte de campo de batalla de la Alianza"] = {
1245254,
},
["Recoger estandarte de la Alianza fortificado"] = {
1245255,
},
["Recoger estandarte de campo de batalla de la Horda"] = {
1245256,
},
["Recoger estandarte de la Horda fortificado"] = {
1245257,
},
["Recoger estandarte de campo de batalla sin disputar"] = {
1245258,
},
["Recoger bandera de campo de batalla de la Tormenta Abisal"] = {
1245259,
},
["Recoger potenciación de rabioso"] = {
1245260,
},
["Recoger cristal púrpura enigmático"] = {
1245261,
},
["Recoger potenciación de sanador"] = {
1245262,
},
["Recoger potenciación de corredor"] = {
1245263,
},
["Recoger cama de pandaren sabio"] = {
1245264,
},
["Recoger potenciación de guardián"] = {
1245265,
},
["Recoger potenciación caótica"] = {
1245266,
},
["Recoger potenciación misteriosa"] = {
1245267,
},
["Recoger farola de la Marisma de Zangar"] = {
1245268,
},
["Recoger pequeño cultivo de hongos de Zangar"] = {
1245269,
},
["Recoger estante robusto de Zangar"] = {
1245270,
},
["Recoger árbol naranja de la Marisma de Zangar"] = {
1245272,
},
["Recoger cuenco resplandeciente de hongos de Zangar"] = {
1245273,
},
["Recoger taza resplandeciente de hongos de Zangar"] = {
1245274,
},
["Recoger árbol azul de la Marisma de Zangar"] = {
1245275,
},
["Recoger árbol verde de la Marisma de Zangar"] = {
1245276,
},
["Recoger árbol púrpura de la Marisma de Zangar"] = {
1245277,
},
["Recoger árbol marchito de la Marisma de Zangar"] = {
1245278,
},
["Recoger árbol marchito de la Marisma de Zangar resplandeciente"] = {
1245279,
},
["Recoger hongo de Zangar pulsante"] = {
1245281,
},
["[DNT] [AUTOGEN] Collect Orange Spore Light - endeavor canceled (inside only)"] = {
1245282,
},
["[DNT] [AUTOGEN] Collect Spore Light - endeavor canceled (inside only)"] = {
1245283,
},
["Recoger estandarte marcado por el Vacío galáctico"] = {
1245285,
},
["Grifo norteño adornado"] = {
1245357,
},
["Grifo nidal de alto chamán"] = {
1245358,
},
["Grifo de las Tierras Altas ceniplumas"] = {
1245359,
},
["Guía celestial alascuas"] = {
1245361,
},
["Zancabrisa irascible"] = {
1245370,
},
["Piedra del Vacío k'areshi"] = {
1245440,
},
["Volador escarlata del Vacío"] = {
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
["Recoger puesto de mercader natonocturno"] = {
1245601,
},
["Recoger camarote de Suramar de lujo"] = {
1245603,
},
["Uros astrales"] = {
1245604,
},
["Recoger biblioteca de Suramar"] = {
1245605,
},
["Recoger banco natonocturno"] = {
1245606,
},
["Recoger barra de arcavino"] = {
1245607,
},
["Pigmentos del viento"] = {
1245621,
},
["Recoger cajón laqueado pandaren"] = {
1245655,
},
["Recoger tienda de Cumbre Serenidad"] = {
1245656,
},
["Recoger campana ceremonial de Shaohao"] = {
1245657,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Pillow01_Destroyed.m2"] = {
1245802,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_BeanBag01_Destroyed.m2"] = {
1245803,
},
["Conjunto: Colección escalofriante del Jinete"] = {
1245880,
},
["Recoger farol natonocturno"] = {
1245894,
},
["Recoger poste de cerca de Suramar"] = {
1245895,
},
["Recoger aplique de Suramar"] = {
1245896,
},
["Recoger asiento shal'dorei"] = {
1245897,
},
["Recoger alfombra shal'dorei grande tradicional"] = {
1245898,
},
["Recoger mesa de Suramar ornamentada"] = {
1245899,
},
["Recoger mesa de Suramar ornamentada con mantel"] = {
1245900,
},
["Recoger mesa de Suramar cuadrada"] = {
1245901,
},
["Recoger mesa de Suramar cuadrada con mantel"] = {
1245902,
},
["Recoger mesa de Suramar pequeña con mantel"] = {
1245903,
},
["Recoger mesa de joyero natonocturna"] = {
1245904,
},
["Recoger alfombra shal'dorei tradicional"] = {
1245905,
},
["Recoger alfombra circular shal'dorei"] = {
1245906,
},
["Recoger estante de pared natonocturno"] = {
1245907,
},
["Recoger cerca de Suramar"] = {
1245908,
},
["Recoger celda de contención de Suramar"] = {
1245909,
},
["Recoger poste de luz de Suramar"] = {
1245910,
},
["Recoger cajón de almacenamiento de Suramar"] = {
1245912,
},
["Bandeja de minas y queso de Dornic"] = {
1245993,
},
["Conjunto: Colección macabra del Jinete"] = {
1246036,
},
["Conjunto: Colección ardiente del Jinete"] = {
1246039,
},
["Conjunto: Colección sagrada del Jinete"] = {
1246041,
},
["Recoger ventana de Suramar"] = {
1246069,
},
["Recoger tienda abierta shal'dorei"] = {
1246070,
},
["Recoger cabeza de dragón esquelético de disparo certero"] = {
1246075,
},
["Valor ardiente"] = {
1246166,
},
["Recoger muñeco de práctica pandaren"] = {
1246181,
},
["Recoger jarra de la Fiesta de la Cerveza tradicional"] = {
1246265,
},
["Recoger muñeco de práctica de venthyr"] = {
1246266,
},
["Recoger mesa de piedra dracónica"] = {
1246267,
},
["Recoger mesa de piedra pentagonal"] = {
1246268,
},
["Recoger aplique de Valdrakken"] = {
1246269,
},
["Recoger barril con anillos de Valdrakken"] = {
1246270,
},
["Recoger cajón de almacenamiento de Valdrakken"] = {
1246271,
},
["Recoger cajón de almacenamiento de Valdrakken largo"] = {
1246272,
},
["Recoger cerca de Valdrakken"] = {
1246273,
},
["Recoger poste de cerca de Valdrakken"] = {
1246274,
},
["Recoger jarrón de Valdrakken glauco"] = {
1246275,
},
["Recoger fuente de jardín de Valdrakken"] = {
1246276,
},
["Recoger telescopio de Thaldraszus"] = {
1246277,
},
["Recoger cama de nido dracónico"] = {
1246278,
},
["Collect [DNT] Valdrakken Bookcase - DO NOT USE - newer asset in place"] = {
1246279,
},
["Recoger candelabro de Valdrakken"] = {
1246280,
},
["Recoger tomos de dracthyr estudioso"] = {
1246281,
},
["Recoger literatura del Vuelo Azul"] = {
1246282,
},
["Recoger literatura del Vuelo Verde"] = {
1246283,
},
["Recoger literatura del Vuelo Rojo"] = {
1246284,
},
["Recoger alfombra circular dracónica"] = {
1246285,
},
["Recoger bandido manco no letal"] = {
1246286,
},
["[DNT] [AUTOGEN] Collect DuelingFlag_HousingProp.m2 - DO NOT USE - tester asset"] = {
1246287,
},
["Recoger el gran botín"] = {
1246288,
},
["Recoger portal a la Condenación"] = {
1246289,
},
["M3ddy de bolsillo"] = {
1246312,
},
["Invocar a Meddy"] = {
1246335,
},
["Arsenal: Armamento de Martillo Crepuscular desgastado"] = {
1246619,
},
["Puertabisal caótica"] = {
1246837,
},
["Frasco de sanación"] = {
1246659,
},
["Poción de sabio"] = {
1246679,
},
["Poción de energía"] = {
1319562,
},
["Medir corrupción"] = {
1246762,
},
["Recoger mueble de guardado del Ventajo"] = {
1246777,
},
["Volador azur del Vacío"] = {
1246781,
},
["Vestiduras de zancaluces"] = {
1246785,
},
["Lira sin'dorei enjoyada"] = {
1246891,
},
["Estatua altonata resplandeciente"] = {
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
["Repositorio de envíos ren'dorei"] = {
1246903,
},
["Martillo sin'dorei animado"] = {
1246906,
},
["Tomo vinculahechizos de magias thalassianas"] = {
1246907,
},
["Fogata llamarraíz"] = {
1246908,
},
["Vinosolar thalassiano de autoservicio"] = {
1246909,
},
["Almohada de Lunargenta chic"] = {
1246919,
},
["Conjunto: Colección ceremonial de Barbabronce"] = {
1246924,
},
["Conjunto: Colección ceremonial del Portavoz"] = {
1246928,
},
["Alforja de zancavacío"] = {
1246929,
},
["Cama con dosel haranir"] = {
1246939,
},
["Mesa haranir simple"] = {
1246940,
},
["Alfombra haranir cosida"] = {
1246941,
},
["Silla haranir sólida"] = {
1246942,
},
["Almohada de cuero haranir mullida"] = {
1246943,
},
["Conjunto: Colección ceremonial de Martillo Salvaje"] = {
1246946,
},
["Conjunto: Colección ceremonial de Hierro Negro"] = {
1246951,
},
["Esencia umbría"] = {
1246966,
},
["Recoger baúl de Ventormenta"] = {
1246969,
},
["Recoger mesa de madera grande de Ventormenta"] = {
1246970,
},
["Recoger banco de madera de Ventormenta"] = {
1246971,
},
["Recoger taburete de madera de Ventormenta"] = {
1246972,
},
["Recoger mesa de madera de Ventormenta"] = {
1246973,
},
["Recoger roca de superficie redonda"] = {
1246974,
},
["Recoger roca chata"] = {
1246975,
},
["Recoger roca de Cima de la Colina"] = {
1246976,
},
["Recoger letrero de Punto del Fundador"] = {
1247068,
},
["Recoger guja kaldorei ornamental"] = {
1247069,
},
["Recoger refinería de kafa grúmel"] = {
1247070,
1262463,
},
["Recoger tienda grúmel"] = {
1247071,
},
["Recoger pila de tazas de kafa"] = {
1247072,
},
["Recoger leche kafa"] = {
1247073,
1262469,
},
["Recoger cartel del Salón Juego de Manos"] = {
1247074,
1262470,
},
["Recoger mesa kafa de Dalaran"] = {
1247075,
1262474,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue02.m2"] = {
1247076,
},
["Pilón de estasis"] = {
1247083,
},
["Sumido en sombras"] = {
1247091,
},
["Regalo de tecnomante"] = {
1247093,
},
["Devoraesencias incorpóreo"] = {
1247205,
},
["Experiencia del jugador"] = {
1261502,
},
["Saciar"] = {
1247244,
},
["Tambor de vínculos renovados"] = {
1247311,
},
["Recoger puesto de barriles de Ventormenta"] = {
1247323,
},
["Recoger cesta tejida de Páramos de Poniente"] = {
1247324,
},
["Recoger glorieta de Ventormenta"] = {
1247325,
},
["Recoger enrejado y fuente de Ventormenta"] = {
1247326,
},
["Recoger enrejado arqueado de Ventormenta"] = {
1247327,
},
["Recoger letrina de madera"] = {
1247328,
},
["Recoger estante de escriba kaldorei"] = {
1247329,
},
["Recoger hoguera para barbacoa"] = {
1247331,
},
["Recoger palmera suculenta del Ventajo"] = {
1247332,
},
["Recoger cactus peleón del Ventajo"] = {
1247333,
},
["Recoger planta rodadora del Ventajo"] = {
1247334,
},
["Recoger palmera del Ventajo"] = {
1247335,
},
["Recoger arbusto de arándanos de Nagrand"] = {
1247336,
},
["Recoger arbusto de hosta de Los Baldíos"] = {
1247337,
},
["Recoger árbol lanzardiente de Azshara"] = {
1247338,
},
["Recoger parche de césped del Ventajo robusto"] = {
1247339,
},
["Recoger cactus de Durotar en flor"] = {
1247340,
},
["Recoger árbol de acacia del Ventajo"] = {
1247341,
},
["Recoger aloysia de Elwynn"] = {
1247342,
},
["Recoger gobárbol del Ventajo"] = {
1247343,
},
["Recoger flores aster del atardecer"] = {
1247344,
},
["Recoger brocha rosa del Ventajo"] = {
1247345,
},
["Recoger penumbrosa"] = {
1247346,
},
["Recoger arbusto de crepuscubayas"] = {
1247347,
},
["Recoger sombrarbusto del Bosque del Ocaso"] = {
1247348,
},
["Recoger enrejado con hiedra trepadora"] = {
1247349,
},
["Recoger arbusto de sicómoro del Bosque del Ocaso"] = {
1247350,
},
["Recoger flor de Brote de espíritu"] = {
1247351,
},
["Recoger rosa gilneana rosa"] = {
1247352,
},
["Recoger arbusto de amanecer de Lunargenta"] = {
1247353,
},
["Recoger parche de césped floreciente de Punto del Fundador"] = {
1247354,
},
["Recoger montón de hojas otoñales"] = {
1247355,
},
["Recoger castaño joven"] = {
1247356,
},
["Recoger pirobrocha del Ventajo"] = {
1247357,
},
["Recoger piedra conmemorativa dracónica"] = {
1247358,
},
["Recoger gran espejo de dragón"] = {
1247359,
},
["Recoger taburete de madera de Valdrakken"] = {
1247360,
},
["Recoger trono dorado de Valdrakken"] = {
1247361,
},
["Recoger juego de té elegante de dracthyr"] = {
1247362,
},
["Recoger cofre de Tesoro del Dragón"] = {
1247363,
},
["Recoger tienda de mercado de Valdrakken"] = {
1247364,
},
["Recoger cajón de madera élfico"] = {
1247365,
},
["Recoger banco de trabajo de Ventormenta"] = {
1247389,
},
["Recoger escritorio de escriba de Villanorte"] = {
1247390,
},
["Recoger tienda de joyero"] = {
1247391,
},
["Recoger caseta de perro de madera"] = {
1247392,
},
["Recoger cama de soldado de la Alianza"] = {
1247393,
},
["Recoger carrito de vendedor ambulante de Ventormenta"] = {
1247394,
},
["Valor abrasador"] = {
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
["Don de Shadra"] = {
1247624,
},
["Estrella en frasco"] = {
1247681,
},
["Recoger silla de playa goblin relajante con sujetador de vaso"] = {
1247660,
},
["Recoger taburete de Amirdrassil"] = {
1247661,
},
["Bombardero de la Fiesta de la Cerveza"] = {
1247662,
},
["Recoger estante élfico encantador"] = {
1247666,
},
["Trampa de traslación artesanal"] = {
1247687,
},
["Conjunto: Placa de capitán marcado por el Vacío"] = {
1247748,
},
["Conjunto: Equipo de batalla de asediador marcado por el Vacío"] = {
1247749,
},
["Conjunto: Ropajes de hoja marcada por el Vacío"] = {
1247750,
},
["Conjunto: Envolturas de vidente marcado por el Vacío"] = {
1247751,
},
["Conjunto: Montón de capas etéreas"] = {
1247772,
},
["Conjunto: Alijo de cintas k'areshi"] = {
1247776,
},
["Conjunto: Alijo de fajín etéreo"] = {
1247779,
},
["Recoger cerca de Elwynn"] = {
1247780,
},
["Recoger poste de cerca de Elwynn"] = {
1247781,
},
["Recoger carro de comida de Villadorada"] = {
1247782,
},
["Recoger candelero de errante urbano"] = {
1247783,
},
["Recoger barril de Villanorte"] = {
1247784,
},
["Recoger cajón de almacenamiento de madera"] = {
1247785,
},
["Recoger mesa de dibujo de arquitecto"] = {
1247786,
},
["Recoger expositor de armas de Ventormenta"] = {
1247787,
},
["Recoger parche de césped de Elwynn"] = {
1247788,
},
["Recoger plancha de césped de Elwynn"] = {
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
["Recoger cabeza de colmipala montada de Nesingwary"] = {
1247793,
},
["Recoger cabeza de alce montada de Nesingwary"] = {
1247794,
},
["Recoger rotonda corrompida por el Vacío"] = {
1247795,
},
["Recoger silla de madera áspera"] = {
1247796,
},
["Recoger parche de césped pequeño de Elwynn"] = {
1247797,
},
["Recoger cofre del tesoro de dragón nimbo dorado"] = {
1248037,
},
["Recoger expositor de armas de los Cinco Albores"] = {
1248039,
},
["Recoger santuario de los Cinco Albores del Pez Humeante"] = {
1248040,
},
["Recoger carrito de estofado Zarpa Férrea"] = {
1248041,
},
["Recoger farol de hierro oculto"] = {
1248042,
},
["Recoger farola de Ventormenta"] = {
1248043,
},
["Recoger réplica del Altar de Sangre vil"] = {
1248044,
},
["[DNT] [AUTOGEN] Collect Dreadscar Battle Planning Map - do not use - new asset"] = {
1248045,
},
["Recoger mesa de planificación de los Cinco Albores"] = {
1248046,
},
["Recoger estandarte de Cosecha Oscura"] = {
1248047,
},
["Ropa de gala de corsario salobenque"] = {
1248104,
},
["Esqueje deformado por el vacío"] = {
1248307,
},
["Extracción de fibra"] = {
1248106,
},
["Recoger gong de monasterio"] = {
1248166,
},
["Recoger biblioteca de Cicatriz Aterradora"] = {
1248167,
},
["Recoger estrado de Cicatriz Aterradora"] = {
1248168,
},
["Recoger máscara tiki furiosa"] = {
1248176,
},
["Recoger máscara vudú misteriosa"] = {
1248177,
},
["Recoger máscara amani tocada por los espíritus"] = {
1248178,
},
["Recoger mesa del Vacío cósmico"] = {
1248179,
},
["Recoger estatua altonata resplandeciente"] = {
1248180,
},
["Conjunto: Mantón alado de centinela vacuo"] = {
1248215,
},
["Conjunto: Capa vil sañosa de sabueso calcinado"] = {
1248220,
},
["Conjunto: Plumas de la madre águila"] = {
1248221,
},
["Conjunto: Capas rúnicas inmaculadas de tejehechizos"] = {
1248223,
},
["Conjunto: Sudarios del heraldo de medianoche"] = {
1248224,
},
["Conjunto: Luminosidad efímera de augur"] = {
1248225,
},
["Conjunto: Brisa de tormentas caídas"] = {
1248226,
},
["Conjunto: Capas doradas del batallón luminoso"] = {
1248228,
},
["Conjunto: Recuerdos de una estrella moribunda"] = {
1248230,
},
["Conjunto: Esclavinas del eclipse súbito"] = {
1248231,
},
["Conjunto: Chales de furia canalizada"] = {
1248232,
},
["Conjunto: Demencia omnividente del inquisidor"] = {
1248233,
},
["Conjunto: Capas del arma viviente"] = {
1248234,
},
["Vestiduras de zancavacío"] = {
1248235,
},
["Recoger brasero colgante tauren"] = {
1248238,
},
["Crestacuerno kalu'ak"] = {
1248309,
},
["Conjunto: Vestimenta de vidente desatado"] = {
1248310,
},
["Conjunto: Atuendo de hoja desatada"] = {
1248311,
},
["Conjunto: Equipo de asediador desatado"] = {
1248312,
},
["Conjunto: Placa completa de capitán desatado"] = {
1248313,
},
["Recoger planetario de Cosecha Oscura"] = {
1248330,
},
["Recoger candelero de humo"] = {
1248448,
},
["Pergamino del Templo de Zin-Malor"] = {
1248495,
},
["Dar señal a Astre"] = {
1248496,
},
["Bolsa sin fondo de entropía"] = {
1248507,
},
["Título de la celebración bronce: Entusiasta de Khaz Algar"] = {
1248520,
},
["Tonel ren'dorei sólido"] = {
1248619,
},
["Banco de bronce cómodo"] = {
1248620,
},
["Tomo flotante tocado por el Vacío"] = {
1248621,
},
["Estante sin'dorei casero"] = {
1248622,
},
["Pluma de compositor vivaz"] = {
1248623,
},
["Pergamino sin'dorei abierto"] = {
1248624,
},
["Libro dorado de Canción Eterna"] = {
1248625,
},
["Pluma de fénix sin'dorei"] = {
1248626,
},
["Estantes de pared caseros"] = {
1248627,
},
["Pergamino colgante salvaje"] = {
1248628,
},
["Letrero de Harandar"] = {
1248630,
},
["Biblioteca alta y magnífica"] = {
1248631,
},
["Ensamblar ornato"] = {
1248651,
},
["Equipo fantasmal"] = {
1263310,
},
["Pila de cronoconsultas"] = {
1248769,
},
["Astilla del Vacío"] = {
1248973,
},
["Conjunto: Ropajes de cultista crepuscular muy desgastados"] = {
1248993,
},
["Varita de proporciones diminutas"] = {
1248999,
},
["Recoger réplica de la Forja maldita de los Nathrezim"] = {
1249083,
},
["Recoger réplica de la Forja de Odyn"] = {
1249084,
},
["Recoger posagujas illidari"] = {
1249085,
},
["Recoger brasero de Bastión del Cielo"] = {
1249086,
},
["Recoger mesa de guerra de Bastión del Cielo"] = {
1249087,
},
["Recoger estandarte illidari"] = {
1249088,
},
["Recoger centinela calavera illidari"] = {
1249089,
},
["Recoger estandarte valarjar"] = {
1249090,
},
["Recoger barril de celebración valarjar"] = {
1249091,
},
["Recoger escudo de pared valarjar"] = {
1249092,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Pergamino de poderío"] = {
1249178,
},
["Recoger mapa de exploración del Martillo Vil"] = {
1249218,
},
["Recoger incensario de preservador"] = {
1249225,
},
["Recoger expositor de armas dracthyr"] = {
1249226,
},
["Recoger alfombra elegante de evocador"] = {
1249227,
},
["Recoger estandarte ópalo de aumentador"] = {
1249228,
},
["Recoger mesa de fabricante dracónico"] = {
1249229,
},
["Recoger nidal de los Jinetes del Viento"] = {
1249231,
},
["Recoger expositor de lanzas del Bastión del Cielo"] = {
1249232,
},
["Recoger espejo de pie élfico"] = {
1249242,
},
["Recoger estatua sin'dorei reverente"] = {
1249243,
},
["Dundun"] = {
1249256,
1298951,
},
["Recoger réplica del Escrito de secretos viles"] = {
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
["Sortilegio jubiloso - Etéreo"] = {
1249469,
},
["Transmorfador de cártel"] = {
1249473,
},
["Pergamino de elementos"] = {
1249538,
},
["Pergamino de fluidez"] = {
1249541,
},
["Conjunto: Colección de invierno de noble"] = {
1249608,
},
["Conjunto: Colección de invierno de navegante"] = {
1249611,
},
["Conjunto: Colección de invierno de Drustvar"] = {
1249614,
},
["Conjunto: Colección de invierno tocada por el Vacío"] = {
1249622,
},
["Recoger saco de suministros amani"] = {
1249653,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool03.m2"] = {
1249654,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Storage_Barrel01.m2"] = {
1249655,
},
["Recoger barril fungálido"] = {
1249656,
},
["Recoger cartel de calle de Punto del Fundador"] = {
1249842,
},
["Recoger cartel de navegación de Punto del Fundador"] = {
1249843,
},
["Recoger brasero de devastador"] = {
1249844,
},
["Vackpack [DNT]"] = {
1249861,
},
["Conjunto: Atuendo forestal de aldeano"] = {
1250083,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01.m2"] = {
1250086,
},
["Recoger bienvenida dorada sin'dorei"] = {
1250092,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01_Unlit.m2"] = {
1250093,
},
["Conjunto: Atuendo costero de aldeano"] = {
1250109,
},
["Conjunto: Atuendo campestre de aldeano"] = {
1250112,
},
["Conjunto: Atuendo urbano de aldeano"] = {
1250113,
},
["Recoger apoyapiés de madera pequeño"] = {
1250219,
},
["Recoger expositor de armas con colmillos"] = {
1250220,
},
["Recoger bañera de Orgrimmar vacía"] = {
1250221,
},
["Recoger letrero de piedra con runas"] = {
1250222,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Send Event (Hufton)"] = {
1250281,
},
["Crestacuerno antiballenas"] = {
1250285,
},
["Crestacuerno zancatémpanos"] = {
1250287,
},
["Crestacuerno pisarriscos"] = {
1250288,
},
["Recoger expositor de armas del Recinto del Disparo Certero"] = {
1250326,
},
["Recoger réplica del Tomo de los ancianos"] = {
1250327,
},
["Recoger mapa de planificación de la Espada de Ébano"] = {
1250328,
},
["Recoger tomo de la Espada de Ébano"] = {
1250329,
},
["Recoger mesa de trabajo de Acherus"] = {
1250330,
},
["Recoger expositor de armas de la Espada de Ébano"] = {
1250332,
},
["Agregar cuadro \"Dicha otoñal eterna\""] = {
1250343,
},
["Agregar cuadro \"Corazón de Quel'Thalas\""] = {
1250344,
},
["Agregar cuadro \"Ciudadela de Vacío interminable\""] = {
1250345,
},
["Agregar cuadro \"Baluarte forestal\""] = {
1250346,
},
["Agregar cuadro \"La infranaturaleza glauca\""] = {
1250347,
},
["Recoger réplica de la Forja de almas de Acherus"] = {
1250348,
},
["Recoger estandarte de la Espada de Ébano"] = {
1250349,
1256817,
},
["Recoger réplica del Altar de la Caza Eterna"] = {
1250352,
},
["Recoger galería de arquero de la Senda oculta"] = {
1250353,
},
["Recoger réplica de Relatos de la caza"] = {
1250354,
},
["Recoger estandarte de la Senda oculta"] = {
1250355,
},
["Alimallaguina"] = {
1250360,
},
["Reptasedas"] = {
1250361,
},
["Sapenumbroso"] = {
1250362,
},
["Pangolil"] = {
1250363,
},
["Dracohalcón bebé verde"] = {
1250365,
},
["Esporiélago azur"] = {
1250366,
},
["Sanguijuela de pantano púrpura"] = {
1250367,
1267222,
},
["Sanguijuela de pantano verde"] = {
1250368,
},
["Lagarto mordedor bebé negro"] = {
1250369,
},
["Papacuajo tostado"] = {
1250371,
},
["Zancarboleda tostado"] = {
1250373,
},
["Volantón akil"] = {
1250374,
},
["Recoger vela de Tirisgarde"] = {
1250389,
},
["Recoger mapa de guerra de Tirisgarde"] = {
1250390,
},
["Recoger brasero de Tirisgarde"] = {
1250391,
},
["Recoger estandarte de los Tejesueños"] = {
1250392,
},
["Recoger recorte de la Semilla de los tiempos"] = {
1250393,
},
["Ur'zul de bilis"] = {
1250481,
},
["Ur'zul fantasmal"] = {
1250482,
},
["Ola de calor alascuas"] = {
1250508,
},
["Núcleo espiraluz"] = {
1250527,
},
["Frasco de correcargamentos"] = {
1250533,
},
["Eco de la maldición ineludible"] = {
1250541,
},
["Sigilo de perforamentes"] = {
1250546,
},
["Mandato de ejecución del Vacío"] = {
1250557,
},
["Gancho torcido de Remache"] = {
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
["Recoger réplica del Altar de los antiguos reyes"] = {
1250570,
},
["Recoger estandarte de la Mano de Plata"] = {
1250571,
},
["Recoger alfombra de pasillo del Santuario de la Luz"] = {
1250572,
},
["Recoger réplica del Tratado de los antiguos reyes"] = {
1250573,
},
["Recoger candelabro del Santuario de la Luz"] = {
1250574,
},
["Recoger tributo a los caídos de la Mano de Plata"] = {
1250575,
},
["Recoger expositor de armas de la Mano de Plata"] = {
1250576,
},
["Lomopizarra perdido entre fases"] = {
1250578,
},
["Recoger estandarte de Tirisgarde"] = {
1250579,
},
["Semilla de la naturaleza devoradora"] = {
1250580,
1259351,
},
["Replicador de gelatina"] = {
1250584,
},
["Llama vinculante"] = {
1250587,
1283373,
},
["Reserva de permaescarcha"] = {
1250588,
},
["Plaga reptante"] = {
1250589,
},
["Medicina micólica"] = {
1250591,
},
["Recoger lápida de Punto del Fundador"] = {
1250592,
},
["Recoger lápida de Punto del Fundador pequeña"] = {
1250593,
},
["Recoger lápida de Punto del Fundador alta"] = {
1250594,
},
["Recoger lápida de Punto del Fundador grande"] = {
1250595,
},
["Susurro de la crepusculánima"] = {
1250596,
},
["Corazón de viento"] = {
1250599,
},
["Ojo del Vacío asfixiante"] = {
1250601,
},
["Receptáculo de almas"] = {
1250602,
},
["Retoño del albarraíz"] = {
1250604,
},
["Recoger pozo del Vacío del Cónclave de Luz Abisal"] = {
1250677,
},
["Recoger pedestal del cónclave"] = {
1250678,
},
["Recoger pozo de Luz Abisal"] = {
1250679,
},
["Recoger altar del guardián conjurado"] = {
1250680,
},
["Recoger tomo del corrupto"] = {
1250681,
},
["Reserva de arcavino de Lady Marilin"] = {
1257884,
},
["Tentempié eterno"] = {
1250721,
},
["Injerto de Luz"] = {
1250731,
},
["Draco thorignir"] = {
1250740,
},
["Abrazo de la noche"] = {
1250761,
},
["Recoger trono de señor vrykul"] = {
1250856,
},
["Recoger holocomunicador de la Legión"] = {
1250858,
},
["Recoger cadena colgante de acero vil"] = {
1250859,
},
["Recoger antorcha vil de la Legión"] = {
1250860,
},
["Recoger foso de corrupción"] = {
1250861,
},
["Recoger brasero vil de la Legión"] = {
1250862,
},
["Agregar afijo de piedra angular: Ocaso del infinito"] = {
1250864,
},
["Agregar afijo de piedra angular: Portales del tiempo manifestados"] = {
1250865,
},
["Agregar afijo de piedra angular: Reflejos crepusculares"] = {
1250866,
},
["Piedra de hogar de cronoaventurero"] = {
1250878,
},
["Basilisco piedra ley"] = {
1250879,
},
["Basilisco de laja vil"] = {
1250880,
},
["Basilisco aguamarina"] = {
1250881,
},
["Acechador nefasto illidari"] = {
1250882,
},
["Acechador de añublo illidari"] = {
1250884,
},
["Vetecuerno de las Tierras Altas"] = {
1250886,
},
["Conjunto: Guardahombros del vidente trotapáramos"] = {
1250890,
},
["Conjunto: Capas antiguas de los reshii"] = {
1250891,
},
["Lanzamiento de volante"] = {
1250893,
},
["Recoger cadena vertical de acero vil"] = {
1251031,
},
["Recoger trinche prohibido"] = {
1251048,
1262486,
},
["Recoger cama de tortura de la Legión"] = {
1251177,
},
["Recoger antorcha vil de señor eredar"] = {
1251178,
},
["Recoger tapiz de cuero con colmillos"] = {
1251179,
},
["Recoger estandarte de cuero del Ventajo"] = {
1251180,
},
["Recoger altar de las llamas corruptas"] = {
1251181,
},
["Recoger yunque dracónico de formametales"] = {
1251182,
},
["Recoger réplica de martillo de Grathardormu"] = {
1251184,
},
["Recoger regadera de jardinería"] = {
1251185,
1262485,
},
["Recoger atril de subastador dracónico"] = {
1251186,
1262487,
},
["Recoger grímpola de depositario obsidiana"] = {
1251187,
1262488,
},
["Recoger grímpola garfa oscura"] = {
1251188,
},
["Recoger pata de carnero asada"] = {
1251189,
1262489,
},
["Recoger carrito de comerciante draconiano"] = {
1251190,
1262490,
},
["Recoger balanza de medición de artesano"] = {
1251191,
},
["Recoger cristal de enseñanza del Nidal de Guerra"] = {
1251192,
1262491,
},
["Recoger dispositivo antiguo de weyrn"] = {
1251193,
},
["Águila de Altamontaña copárbol"] = {
1251255,
},
["Sable de maná leygélido"] = {
1251257,
},
["Agregar afijo de piedra angular: Fortificación tiránica"] = {
1251259,
},
["Sable de maná de la Fuente de la Noche"] = {
1251264,
},
["Sable de maná de arcabaya"] = {
1251265,
},
["Manarraya cicatrizvil"] = {
1251279,
},
["Manarraya dientesangre"] = {
1251281,
},
["Manarraya albina"] = {
1251283,
},
["Manarraya luminosa"] = {
1251284,
},
["Corcel del crepúsculo"] = {
1251295,
},
["Trotasol dorado"] = {
1251297,
},
["Corcel turquesa"] = {
1251298,
},
["Pesadilla pesadumbría"] = {
1251300,
},
["Corcel óseo del triunfo"] = {
1251305,
},
["Corcel óseo de masacre"] = {
1251307,
},
["Corcel óseo de plaga"] = {
1251309,
},
["Corcel óseo del olvido"] = {
1251311,
},
["Recoger biombo de privacidad de Lunargenta"] = {
1251353,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Screen02.m2"] = {
1251354,
},
["Recoger biombo de privacidad de luximadera carmesí"] = {
1251355,
},
["Talbuk azabache cuernolargo"] = {
1251396,
},
["Zancarruinas granate"] = {
1251397,
},
["Talbuk pezuñaumbría cuernolargo"] = {
1251398,
},
["Talbuk argusiano cuernolargo"] = {
1251399,
},
["Talbuk berilo cuernolargo"] = {
1251400,
},
["Plumasol amani"] = {
1251433,
},
["Recoger armario de boticario de los Descoronados"] = {
1251442,
},
["Recoger suministros de boticario de los Descoronados"] = {
1251443,
},
["Recoger estandarte de los Descoronados"] = {
1251444,
},
["Recoger mesa de planificación de los Descoronados"] = {
1251445,
},
["Recoger réplica de crisol de los Descoronados"] = {
1251446,
},
["Recoger copia robada de Registro de sangre"] = {
1251447,
},
["Recoger estandarte del Cónclave de Luz Abisal"] = {
1251449,
},
["Recoger réplica de Altar de luz y sombra"] = {
1251450,
},
["Recoger réplica de Palabra del Cónclave"] = {
1251451,
},
["Recoger pergamino del Cónclave"] = {
1251452,
},
["Recoger enrejado de jardín frondoso"] = {
1251453,
},
["Recoger huevo fúngico colorido"] = {
1251454,
},
["Recoger huevo a lunares colorido"] = {
1251455,
},
["Recoger huevo a rayas colorido"] = {
1251456,
},
["Recoger luz de techo de flores de primavera"] = {
1251457,
},
["Recoger estante de flores de primavera"] = {
1251458,
},
["Energía del sol"] = {
1251504,
},
["Naloki"] = {
1251593,
},
["Recoger columna de cristal carmesí"] = {
1251604,
},
["Recoger núcleo de cristal carmesí"] = {
1251605,
},
["Recoger fragmento de cristal carmesí"] = {
1251606,
},
["Clamavientos amani"] = {
1251630,
},
["Conjunto: Colección forestal de aldeano"] = {
1251631,
},
["Conjunto: Colección costera de aldeano"] = {
1251633,
},
["Conjunto: Colección campestre de aldeano"] = {
1251635,
},
["Conjunto: Colección urbana de aldeano"] = {
1251636,
},
["Recoger forja de fabricante dracónico"] = {
1251637,
},
["Recoger mesa de bar del Ventajo pequeña"] = {
1251638,
},
["Recoger altar elemental de la Vorágine"] = {
1251639,
},
["Recoger réplica de Palabras de viento y tierra"] = {
1251640,
},
["Recoger pedestal de sabiduría de la Vorágine"] = {
1251641,
},
["Recoger pieles de clarividente"] = {
1251642,
},
["Recoger estandarte de la Vorágine"] = {
1251643,
},
["Extraer seda"] = {
1251647,
},
["Recoger aplique colgante con cuernos"] = {
1251656,
},
["Engullidor de Tierras Altas"] = {
1251680,
},
["Pavo peculiar"] = {
1251685,
},
["Pavo de guerra morado"] = {
1251689,
},
["Pavo preciado"] = {
1251690,
},
["Planeabosques escarchizo"] = {
1251697,
},
["Vermis de maná púrpura"] = {
1251746,
},
["Planeabosques penachocinéreo"] = {
1251762,
},
["Planeabosques tallosombrío"] = {
1251764,
},
["Planeabosques ramaflor"] = {
1251765,
},
["Vermis de maná azul"] = {
1251770,
},
["Vermis de maná colérico"] = {
1251771,
},
["Vermis de maná del Vacío"] = {
1251782,
},
["Guion de la compañía de la Luz"] = {
1251817,
},
["Corazón de hambre ancestral"] = {
1251822,
},
["Corriente de Akil'zon"] = {
1251827,
},
["Recoger restos de madera pintada"] = {
1251879,
},
["Recoger montón de restos de madera pintada"] = {
1251880,
},
["Recoger arco Cenarion"] = {
1251881,
},
["Recoger mapa de exploración del Anillo de la Tierra"] = {
1251882,
},
["Recoger campanas de la Vorágine"] = {
1251884,
},
["Conjunto: Armadura de tela de Belicista forjado"] = {
1251895,
},
["Conjunto: Armadura de cuero de Belicista forjado"] = {
1251896,
},
["Conjunto: Armadura de malla de Belicista forjado"] = {
1251897,
},
["Conjunto: Armadura de placas de Belicista forjado"] = {
1251898,
},
["Arsenal: Armas de Belicista forjado"] = {
1251899,
},
["Recoger bolsa de viaje de Bel'ameth"] = {
1251901,
},
["Barrera de piedra del Vacío"] = {
1251903,
},
["Emerrrgl"] = {
1251934,
},
["Brindar"] = {
1251943,
},
["Arreglo protector de piedra del Vacío"] = {
1251983,
},
["Conjunto: Armadura de tela de Belicista premiado"] = {
1252052,
},
["Conjunto: Armadura de cuero de Belicista premiado"] = {
1252055,
},
["Conjunto: Armadura de malla de Belicista premiado"] = {
1252056,
},
["Conjunto: Armadura de placas de Belicista premiado"] = {
1252057,
},
["Arsenal: Armas de Belicista premiado"] = {
1252059,
},
["Conjunto: Armadura de tela de Belicista astral"] = {
1252066,
},
["Conjunto: Armadura de cuero de Belicista astral"] = {
1252068,
},
["Conjunto: Armadura de malla de Belicista astral"] = {
1252069,
},
["Conjunto: Armadura de placas de Belicista astral"] = {
1252070,
},
["Arsenal: Armas de Belicista astral"] = {
1252071,
},
["Conjunto: Equipo de batalla de rocío marítimo"] = {
1252090,
},
["Marca de consumo"] = {
1252114,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Adiestrador de mascotas mágico"] = {
1252228,
},
["Recoger cobertizo de exteriores sombraluna"] = {
1252380,
},
["Recoger poste de cerca draénico"] = {
1252381,
},
["Recoger otomana draénica"] = {
1252382,
},
["Recoger carro de madera pandaren"] = {
1252384,
},
["Recoger taza de kafa del comandante"] = {
1252385,
1262467,
},
["Recoger taza de kafa de cerámica"] = {
1252386,
},
["Recoger molinillo de kafa de Dalaran"] = {
1252387,
1262471,
},
["Recoger tienda embaari bordada"] = {
1252395,
},
["Recoger mesa de madera draénica"] = {
1252396,
},
["Recoger mesa draénica cuadrada"] = {
1252397,
},
["Recoger invernadero sombraluna"] = {
1252398,
},
["Recoger estante de pared de madera draénico"] = {
1252399,
},
["Recoger expositor de armamento elodor"] = {
1252400,
},
["Recoger telescopio de astrónomo draenei"] = {
1252401,
},
["Recoger farol draenetista"] = {
1252402,
},
["Recoger mosaico \"Esperanza del alba\""] = {
1252403,
},
["Recoger fuente de Karabor pequeña"] = {
1252441,
},
["Recoger barril bendecido por la luna"] = {
1252442,
},
["Recoger fuente draénica"] = {
1252443,
},
["Fuego de draco azur"] = {
1252638,
},
["Recoger tumbona de Telredor"] = {
1252639,
},
["Recoger parrilla de Ventajo"] = {
1252640,
},
["Recoger alfombra circular argusiana"] = {
1252647,
},
["Recoger enrejado de granjero draenei"] = {
1252648,
},
["Recoger cerca draénica"] = {
1252649,
},
["Recoger emblema de bendición de los naaru"] = {
1252651,
},
["Recoger aplique draenetista"] = {
1252652,
},
["Recoger lámpara grande draenetista"] = {
1252653,
},
["Tomo de instrucción de combate"] = {
1252671,
1253373,
},
["Emisor cósmico ilegal"] = {
1252831,
},
["Aspiradora biológica"] = {
1252797,
},
["Paquete rebosante de botín"] = {
1252822,
},
["Recoger mapa del comando de Luz Abisal"] = {
1252835,
},
["Recoger mostrador de armas con colmillos"] = {
1252836,
},
["Recoger enrejado dentado de Orgrimmar"] = {
1252839,
},
["Recoger banco de cuero"] = {
1252840,
},
["Aprender mascotas argentas"] = {
1252847,
},
["Recoger forja draénica"] = {
1252870,
},
["Recoger farola draenetista"] = {
1252915,
},
["Recoger fuente de Karabor grande"] = {
1252916,
},
["Recoger guirnalda de luces draenetista"] = {
1252917,
},
["Cajón de reliquias vacío"] = {
1253042,
},
["Recoger mirada de Centinela Alaluna"] = {
1253095,
},
["Recoger fuente vil"] = {
1253096,
},
["Pata de saptor marchita"] = {
1253110,
},
["Ídolo perdido de los hash'ey"] = {
1253111,
},
["Wakrapuku silvano"] = {
1253112,
},
["Tratado de la parca del Vacío"] = {
1253113,
},
["Fisura del Vacío de eterno colapso"] = {
1253114,
},
["Urna de caos sellada"] = {
1253115,
},
["Ofrenda de luz"] = {
1253116,
},
["Cáliz consagrado"] = {
1253117,
1259988,
},
["Cáliz profanado"] = {
1253118,
},
["Orden de castigador sagrado"] = {
1253119,
},
["Recuerdo de cruzado glorioso"] = {
1253120,
},
["Dispositivo liberador de esporas"] = {
1253121,
},
["Gris-gris de seguridad"] = {
1253122,
},
["Corcel castaño"] = {
1253129,
},
["Corcel de azufre"] = {
1253130,
},
["Dispositivo explosivo inestable"] = {
1253133,
},
["Recoger decoración de prueba"] = {
1253273,
},
["Vino tinto de Elrendar de Areyn"] = {
1257863,
},
["Rosa risueña de Sheri"] = {
1257892,
},
["Infusión arcana de Limien"] = {
1257887,
},
["Imitación de Khadgar de Kryenna"] = {
1258410,
},
["Jarabe de melón de Landraelanis"] = {
1257885,
},
["Visión flotanubes de Heron"] = {
1256593,
},
["Esencia de mariposa de Nara"] = {
1257889,
},
["Merlot danzarín de Ocaso Marchito"] = {
1257888,
},
["Vino blanco velofulgente de Vehn"] = {
1257893,
},
["Sable abisal"] = {
1253357,
},
["Dualidad del tormento"] = {
1253358,
},
["Relicario de maná inestable"] = {
1253360,
},
["Cuestión de sangre de Quarelestra"] = {
1257891,
},
["Cargando un papasapo"] = {
1253466,
},
["Recoger bandeja de fiesta de Canción Eterna"] = {
1253494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_LargePlatter02.m2"] = {
1253495,
},
["Recoger bandeja de postre de Canción Eterna"] = {
1253496,
},
["Recoger uvas de Bruma Dorada"] = {
1253498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Meat01.m2"] = {
1253499,
},
["Recoger tarta de bayas suntuosa"] = {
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
["Brazo justiciero de la Luz"] = {
1253549,
},
["Lanza larga nulificada"] = {
1253550,
1253551,
},
["Recoger estandarte fungálido"] = {
1253684,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Banner02.m2"] = {
1253685,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel_Fel_01.m2"] = {
1253687,
},
["Recoger estante de pared con cuero"] = {
1253706,
},
["Recoger candelabro con colmillos"] = {
1253713,
},
["Recoger aplique con colmillos"] = {
1253714,
},
["Recoger alfombra de piel de lobo"] = {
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
["Recoger saco fungálido"] = {
1253719,
},
["Recoger candelabro élfico elegante"] = {
1253720,
},
["Recoger candelabro de Lunargenta dorado"] = {
1253721,
},
["Recoger chaise-longue alada sin'dorei"] = {
1253829,
},
["Recoger maceta de madera"] = {
1253894,
},
["Recoger hilera de macetas de madera"] = {
1253895,
},
["Recoger cerca de Punto del Fundador"] = {
1253896,
},
["Recoger cerca de Punto del Fundador extensa"] = {
1253897,
},
["Recoger carretilla del Ventajo"] = {
1253898,
},
["Recoger banco de Forjaz ornamentado"] = {
1253922,
},
["Alapétalo brillante"] = {
1253924,
},
["Alapétalo vibrante"] = {
1253927,
},
["Flotaesporas cerúleo"] = {
1253929,
},
["Flotaesporas rojizo"] = {
1253938,
},
["Recoger barril de Boralus"] = {
1254099,
},
["Recoger biblioteca de maresabio"] = {
1254100,
},
["Recoger escritorio de madera cubierto"] = {
1254101,
},
["Recoger escritorio de madera sólido"] = {
1254102,
},
["Recoger saco abierto de kafa tostado"] = {
1254104,
},
["Recoger saco sellado de kafa tostado"] = {
1254105,
},
["Recoger máquina de espresso de Dalaran"] = {
1254106,
},
["Recoger jarro trol purificado"] = {
1254107,
},
["Recoger vaso de cuerno amani"] = {
1254108,
},
["Recoger taza de cuerno amani"] = {
1254109,
},
["Recoger pérgola fúngica"] = {
1254110,
},
["Minimasca"] = {
1254162,
},
["Saúl resbaladizo"] = {
1254201,
},
["May pescadera"] = {
1254207,
},
["Keith paletas de pescado"] = {
1254208,
},
["Eve festiva"] = {
1254212,
},
["Bob abrigado"] = {
1254213,
},
["Cristal de corazón vil inestable"] = {
1254339,
1266821,
},
["Papasapo maldito"] = {
1254376,
},
["Compañero de celador nidífugo"] = {
1254381,
},
["Orbe de reabastecimiento"] = {
1254752,
},
["Recoger silla tapizada del almirantazgo"] = {
1254602,
},
["Recoger cerca de Boralus"] = {
1254603,
},
["Recoger poste de cerca de Boralus"] = {
1254604,
},
["Recoger cajón de embalaje Valiente"] = {
1254605,
},
["Recoger mesa pequeña de Mar y Madera"] = {
1254606,
},
["Recoger mesa grande de Mar y Madera"] = {
1254607,
},
["Recoger candelabro de almirante"] = {
1254608,
},
["Recoger cómoda de Mar y Madera"] = {
1254609,
},
["Recoger biblioteca de cascoproa"] = {
1254610,
},
["Recoger gallinero de Presabrenna"] = {
1254611,
},
["Recoger farol de cobre del almirantazgo"] = {
1254612,
},
["Recoger picadora de Presabrenna"] = {
1254613,
},
["Recoger bomba de agua de Canto Tormenta"] = {
1254614,
},
["Recoger estufa de Canto Tormenta"] = {
1254615,
},
["Recoger emblema de Tiragarde"] = {
1254616,
},
["Recoger estantería de Boralus"] = {
1254617,
},
["Recoger estantería doble de maresabio"] = {
1254618,
},
["Recoger cama del almirante"] = {
1254619,
},
["Recoger silla de Mar y Madera"] = {
1254620,
},
["Recoger candelabro colgante del almirante"] = {
1254621,
},
["Recoger tienda de mercado verde de Boralus"] = {
1254623,
},
["Bendición radiante"] = {
1254624,
},
["Recoger antorcha enmarcada de Punto del Fundador"] = {
1254625,
},
["Recoger cerca de Punto del Fundador extensa y antigua"] = {
1254626,
},
["Recoger cerca de Punto del Fundador antigua"] = {
1254627,
},
["Recoger poste de cerca de Punto del Fundador"] = {
1254628,
},
["Recoger poste de cerca de Punto del Fundador antiguo"] = {
1254629,
},
["Recoger molino de agua de Punto del Fundador"] = {
1254630,
},
["Recoger cerca de Punto del Fundador rota"] = {
1254632,
},
["Recoger cerca de Punto del Fundador antigua y rota"] = {
1254633,
},
["Recoger silla acolchada de felpa"] = {
1254636,
},
["Encendido de núcleo solar"] = {
1254638,
1257989,
},
["Recoger cuenco fúngico de jardín frondoso"] = {
1254639,
},
["Prisma de erupción solar"] = {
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
["Oyente cuorebrillo"] = {
1254822,
},
["Recoger pozo cobrizo de Canto Tormenta"] = {
1254844,
},
["Recoger cofre del tesoro de Tiragarde"] = {
1254846,
},
["Recoger cortina verde Valiente"] = {
1254847,
},
["Recoger aplique cobrizo de maresabio"] = {
1254848,
},
["Sorpresa de suministros de la expedición científica k'areshi"] = {
1254850,
},
["Recoger cortinas de cuero recogidas del lado derecho"] = {
1254852,
},
["Establecer mapa de piedra angular: Aguja Brisaveloz"] = {
1254855,
},
["Recoger entrada principal de Punto del Fundador"] = {
1254859,
},
["Agregar cuadro \"El alto exarca\""] = {
1254913,
},
["Agregar cuadro \"La forestal del Vacío\""] = {
1254914,
},
["Agregar cuadro \"La Emisaria\""] = {
1254915,
},
["Agregar cuadro \"El Redentor\""] = {
1254916,
},
["Prototipo mecánico Pantera MK-0"] = {
1255159,
},
["Prototipo de acero Pantera MK-0"] = {
1255179,
},
["Recoger cofre de almacenamiento demoníaco"] = {
1255212,
},
["Recoger campana de navegación de Boralus"] = {
1255213,
},
["Recoger alfombra enmarcada de Dornogal"] = {
1255214,
},
["Recoger mesada de Rocalumbre"] = {
1255215,
},
["Recoger tumbona de Manantiales Peñascosos"] = {
1255216,
},
["Recoger jacuzzi de Manantiales Peñascosos"] = {
1255217,
},
["Draco abisal de chispa estelar"] = {
1255246,
},
["Establecer mapa de piedra angular: Cavernas de Maisara"] = {
1255252,
},
["Vencedor vilretama vildesdén"] = {
1255264,
},
["Esencia vinculada con Aln"] = {
1255277,
},
["Maraña de vides vibrantes"] = {
1255278,
},
["Establecer mapa de piedra angular: Foso de Saron"] = {
1255365,
},
["Establecer mapa de piedra angular: Punto del Nexo Xenas"] = {
1255396,
},
["Puñetazo salvaje sanador de luchador"] = {
1255411,
},
["Establecer mapa de piedra angular: Bancal del Magister"] = {
1255430,
},
["Aullador vildesdén del destripador"] = {
1255431,
},
["Tónico de combate para la fuerza de luchador"] = {
1255432,
},
["Tónico de combate para la agilidad de luchador"] = {
1255439,
},
["Tónico de combate para el intelecto de luchador"] = {
1255440,
},
["Recoger antorcha de pie de Punto del Fundador"] = {
1255442,
},
["Recoger maceta con bandas del Ventajo"] = {
1255443,
},
["Recoger trono con grabado terráneo"] = {
1255445,
},
["Recoger banco de Bosques de Freya"] = {
1255446,
},
["Recoger biblioteca de Dornogal"] = {
1255447,
},
["Recoger plataforma de descanso de Comarca de los Carneros"] = {
1255448,
},
["Forma aladesdénica de druida vil"] = {
1255451,
},
["Lobohalcón vildesdén"] = {
1255456,
},
["Disco vildesdén del archimago"] = {
1255463,
},
["Compañero del gran maestro vildesdén"] = {
1255467,
},
["Destrero del alto señor vildesdén"] = {
1255471,
},
["Buscador vildesdén del sumo sacerdote"] = {
1255475,
},
["Presagio vildesdén de la hoja oculta"] = {
1255477,
},
["Tempestad vildesdén del clarividente"] = {
1255478,
},
["Corcel nefasto del señor abisal vildesdén"] = {
1255480,
},
["Vermis de guerra vildesdén"] = {
1255482,
},
["Recoger farol del Salto"] = {
1255490,
},
["Recoger asiento de Bosques de Freya"] = {
1255491,
},
["Recoger mesa de Bosques de Freya"] = {
1255492,
},
["Recoger brasero de Dornogal"] = {
1255493,
},
["Recoger farol colgante de Dornogal"] = {
1255494,
},
["Recoger aplique colgante de Dornogal"] = {
1255495,
},
["Recoger farola centinela de Paso Horadado"] = {
1255496,
},
["Recoger estante de pared con cadenas terráneo"] = {
1255714,
},
["Recoger tienda de almacenamiento del Salto"] = {
1255715,
},
["Recoger cerca algari"] = {
1255716,
},
["Recoger poste de cerca algari"] = {
1255717,
},
["Recoger fuente de Bosques de Freya"] = {
1255718,
},
["Recoger canastas del mercado de las Tierras Forjadoras"] = {
1255719,
},
["Recoger cajón de almacenamiento terráneo"] = {
1255720,
},
["Recoger cofre de almacenamiento de hidromielería"] = {
1255721,
},
["Recoger blanco de contrincante terráneo"] = {
1255722,
},
["Recoger réplica de célula de estasis de la Máquina del Despertar"] = {
1255723,
},
["Recoger gran barril de Gundargaz"] = {
1255724,
},
["Recoger barril de depósito de hidromielería"] = {
1255725,
},
["Recoger rosas gilneanas secas"] = {
1255726,
},
["Recoger vid trepadora de Hyjal"] = {
1255727,
1262464,
},
["Recoger pergamino de ritual zandalari antiguo"] = {
1255728,
1262465,
},
["Recoger fragmento de pilar"] = {
1255729,
1262472,
},
["Recoger lámpara lunar de filigrana inactiva"] = {
1255730,
},
["Recoger ancla Valiente ornamental"] = {
1255731,
1262476,
},
["Recoger cama con dosel élfica elegante"] = {
1255732,
},
["Recoger cofre élfico enjoyado"] = {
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
["Guadaña vildesdén del Asolador"] = {
1255777,
},
["Llave de la Arcantina"] = {
1255801,
1258081,
},
["Piedrasol radiante"] = {
1255804,
},
["Hojas corrompidas del Rey Caído"] = {
1255831,
},
["Recoger tienda del relicario"] = {
1255873,
},
["[DNT] [AUTOGEN] Collect Horde Warlord's Throne - DO NOT USE - new asset here"] = {
1255874,
},
["Recoger trono de señor de la guerra de la Horda"] = {
1255876,
},
["Recoger entrada principal de Bel'ameth"] = {
1255877,
},
["Recoger acuario de celebrante lunar"] = {
1255878,
},
["Recoger fogata de valle de Tirisfal"] = {
1255900,
},
["Recoger vela de fuego maldito"] = {
1255901,
},
["Recoger réplica de taladro de los Páramos Rugientes"] = {
1255902,
},
["Recoger candelabro de Gundargaz"] = {
1255903,
},
["Recoger cuna de celebrante lunar"] = {
1255904,
},
["Recoger almohada cilíndrica amplia de celebrante lunar"] = {
1255905,
},
["Recoger almohada cilíndrica de celebrante lunar"] = {
1255906,
},
["Recoger biombo de privacidad de celebrante lunar"] = {
1255907,
},
["Guadaña del Asolador"] = {
1255968,
1255977,
},
["Recoger tocador ornamentado de celebrante lunar"] = {
1255991,
},
["Recoger neceser de maquillaje de celebrante lunar"] = {
1255992,
},
["Recoger contenedor de bambú de celebrante lunar"] = {
1255993,
},
["Recoger bandeja de té de celebrante lunar"] = {
1255994,
},
["Recoger taza de té de celebrante lunar"] = {
1255995,
},
["Recoger tetera de celebrante lunar"] = {
1255996,
},
["Recoger juego de té de celebrante lunar"] = {
1255997,
},
["Recoger jarrón con rama de arce de celebrante lunar"] = {
1255998,
},
["Sigilo falcónido de máximo acercamiento 90"] = {
1256057,
1269952,
},
["Conjunto: Atavío vildesdén de comandante sargerei"] = {
1256063,
},
["Conjunto: Atavío lazoluz de comandante sargerei"] = {
1256064,
},
["Conjunto: Atavío infernoforjado de comandante sargerei"] = {
1256065,
},
["Conjunto: Atavío vaciodañado de comandante sargerei"] = {
1256066,
},
["Ilusión: Vil destrucción"] = {
1256110,
},
["Conjunto: Municiones de cazador Marvilis"] = {
1256149,
},
["Conjunto: Carcajes Brisaveloz"] = {
1256152,
},
["Arsenal: Armas del caballero de forja vil"] = {
1256156,
},
["Conjunto: Mantos de la Fuente de la Noche"] = {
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
["Recoger hacha rudimentaria purificada"] = {
1256290,
},
["Recoger mesa piedraprofunda venerada"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Pixiu auspicioso"] = {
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
["Recoger banco cubierto elegante"] = {
1256430,
},
["Recoger banco tallado elegante"] = {
1256432,
},
["Recoger gran biblioteca élfica"] = {
1256434,
},
["Recoger réplica de Esperanza del cielo"] = {
1256436,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Decor_HangingBanner03.m2"] = {
1256438,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 - DUPLICATE do not use"] = {
1256440,
},
["Recoger cortinas de Lunargenta abiertas"] = {
1256442,
},
["Recoger fuente de Rutavelo"] = {
1256444,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 - DUPLICATE do not use"] = {
1256447,
},
["Recoger tapa de sarcófago amani desenterrada"] = {
1256448,
},
["Recoger estante de pared haranir forrado de cuero"] = {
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
["Recoger vaina de esporas rutaani"] = {
1256461,
},
["Recoger sarcófago de ritual maldito"] = {
1256463,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2"] = {
1256465,
},
["Recoger base de sarcófago amani desenterrada"] = {
1256467,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2"] = {
1256469,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2"] = {
1256471,
},
["Recoger silla acolchada elegante pequeña"] = {
1256473,
},
["Recoger lápida sin'dorei magistral"] = {
1256475,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Recoger piedra de honor sin'dorei"] = {
1256479,
},
["Recoger piedra de honor de diamante"] = {
1256482,
},
["Recoger escritorio élfico elegante"] = {
1256484,
},
["Recoger biblioteca tallada élfica"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Recoger gran banco élfico"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Recoger silla de Furia del Sol bordada"] = {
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
["Recoger tanque raizatado"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Recoger letrero de Harandar"] = {
1256502,
},
["Tanque usado de sumergidor"] = {
1256521,
},
["Shadowlands Timewalking Marker"] = {
1256534,
},
["Recoger cofre thalassiano"] = {
1256587,
},
["Recoger narguile de Astalor"] = {
1256588,
},
["Recoger botella de exhibición de tinto de Quel'Lithien de 590"] = {
1256589,
},
["Recoger dispositivo de dictado académico thalassiano"] = {
1256590,
},
["Recoger vitrina de vinos sin'dorei"] = {
1256591,
},
["Recoger guardarropas de Villadorada"] = {
1256595,
},
["Recoger tienda abierta iskaareña"] = {
1256596,
},
["Recoger yunque de herrero iskaareño"] = {
1256597,
},
["Recoger olla iskaareña"] = {
1256598,
},
["Recoger lámpara de pez colgante iskaareña"] = {
1256599,
},
["Recoger farol colgante iskaareño"] = {
1256600,
},
["Recoger farol de pie iskaareño"] = {
1256601,
},
["Recoger quemador de incienso para meditación colmillarr"] = {
1256602,
},
["Recoger cesta de cangrejero colmillarr"] = {
1256603,
},
["Recoger mesa de trabajo con piel iskaareña"] = {
1256604,
},
["Recoger bolsa postal colmillarr"] = {
1256605,
},
["Recoger tetera con aletas iskaareña"] = {
1256606,
},
["Recoger tabla de charcutería iskaareña"] = {
1256607,
},
["Recoger olla de sopa legendaria del Gran Kinook"] = {
1256608,
},
["Recoger arco de Iskaara"] = {
1256609,
},
["Recoger lanza orca desgarrada"] = {
1256610,
},
["Recoger alfombra de cuero de uñagrieta"] = {
1256611,
},
["Recoger historia desgastada de los jefes de guerra"] = {
1256612,
},
["Recoger tapiz vulpera arenoso"] = {
1256613,
},
["Recoger aplique de mariposa de jardín frondoso"] = {
1256614,
},
["Recoger corona de flores de primavera"] = {
1256615,
},
["Arsenal: Espadas mo'arg"] = {
1256620,
},
["Arsenal: Guadañas óseas"] = {
1256623,
},
["Arsenal: Mazas inmortales"] = {
1256624,
},
["Arsenal: Cuernomazas mo'arg"] = {
1256625,
},
["Arsenal: Gemas de los draenei templeluz"] = {
1256626,
},
["Cazador de fase de cobalto"] = {
1256677,
},
["Roca eterna"] = {
1256686,
},
["Vestigio supurante del Dios Jamás Soñado"] = {
1256790,
},
["Conjunto: Armadura de batalla de profanador de mundos"] = {
1256805,
},
["Recoger armario de madera bajo"] = {
1256806,
},
["Recoger anafe de carbón"] = {
1256807,
},
["Recoger palangana de madera sólida"] = {
1256808,
},
["Recoger bañera de madera sólida"] = {
1256809,
},
["Conjunto: Armadura de batalla de viltiradores fanáticos"] = {
1256810,
},
["Recoger tienda de exhibición artesanal"] = {
1256818,
},
["Recoger vaso de cristal de Canción Eterna"] = {
1256819,
},
["Recoger tinto de Quel'Lithien de 590"] = {
1256820,
},
["Agregar cuadro \"Lunargenta en verano\""] = {
1256821,
},
["Agregar cuadro \"El último día del semestre\""] = {
1256822,
},
["Agregar cuadro \"Un puente sobre aguas calmas\""] = {
1256823,
},
["Agregar cuadro \"Retrato familiar\""] = {
1256824,
},
["Agregar cuadro sin marco \"Desayuno y un libro\""] = {
1256825,
},
["Agregar cuadro \"Canción Eterna en flor\""] = {
1256826,
},
["Agregar cuadro \"Fuerza de la naturaleza\""] = {
1256827,
},
["Agregar cuadro sin marco \"Protectores del río\""] = {
1256828,
},
["Agregar cuadro sin marco \"Aislamiento\""] = {
1256829,
},
["Agregar cuadro sin marco \"Los protectores caídos\""] = {
1256830,
},
["Agregar cuadro sin marco \"Canción Eterna otoñal\""] = {
1256831,
},
["Agregar cuadro sin marco \"Reclamación\""] = {
1256832,
},
["Agregar cuadro \"Desayuno y un libro\""] = {
1256833,
},
["Agregar cuadro \"Canción Eterna otoñal\""] = {
1256834,
},
["Agregar cuadro \"Aislamiento\""] = {
1256835,
},
["Agregar cuadro \"Reclamación\""] = {
1256836,
},
["Agregar cuadro \"La Luz florece\""] = {
1256837,
},
["Agregar cuadro \"Los protectores caídos\""] = {
1256838,
},
["Agregar cuadro \"Protectores del río\""] = {
1256839,
},
["Tanque apto para profundidades"] = {
1256868,
},
["Tanque de aliento de Nalorakk"] = {
1256869,
},
["Uniones reforzadas"] = {
1256871,
},
["Grasa de las profundidades"] = {
1256872,
},
["Aletas de trinchera de Pahk"] = {
1256873,
},
["Visión del vidente de Aln"] = {
1256896,
},
["Ave carroñera calamitosa"] = {
1257058,
},
["Vástago de fragmento estelar"] = {
1257069,
},
["Recoger estandarte vulpera arenoso"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Recoger martillo rudimentario purificado"] = {
1257073,
},
["Recoger lienzo nuevo"] = {
1257074,
},
["Agregar cuadro sin marco \"La Luz florece\""] = {
1257075,
},
["Recoger cajón de madera sólido abierto"] = {
1257077,
},
["Ave carroñera convaleciente"] = {
1257081,
},
["Insignia de las Islas Quebradas"] = {
1257179,
},
["Canvas Vendor Unlock [DNT]"] = {
1257276,
},
["Recoger caballete de artesano sin'dorei"] = {
1257513,
},
["Recuerdo de desafíos de época"] = {
1257555,
1282312,
},
["Barniz astral de Conquistador"] = {
1257668,
},
["Laca astral de Conquistador"] = {
1257669,
},
["Recoger cama con colmillos pequeña de Orgrimmar"] = {
1257688,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Recoger puerta tejida con raíces"] = {
1257691,
},
["KC: Eagle Feather Collected (DNT)"] = {
1257719,
},
["Réplica de El Exodar"] = {
1257742,
},
["Desfile de Lunargenta"] = {
1259659,
},
["Recoger martillo de herrero del Ventajo"] = {
1257929,
},
["Recoger piqueta de minero del Ventajo"] = {
1257930,
},
["Recoger sierra de mano de ebanista del Ventajo"] = {
1257931,
},
["Recoger cincel de artesano del Ventajo"] = {
1257932,
},
["Recoger pala de peón del Ventajo"] = {
1257933,
},
["Recoger válvula de vapor de verificación triple"] = {
1257951,
},
["Recoger planos de ciencia demencial"] = {
1257952,
},
["Recoger cableado eléctrico de seguridad"] = {
1257953,
},
["Recoger consola de control de Mecalópolis"] = {
1257954,
},
["Recoger palanca pegajosa"] = {
1257955,
},
["Recoger palanca profesional turbo de doble acción"] = {
1257956,
},
["Recoger medidor mecánico"] = {
1257957,
},
["Recoger medidor mecánico dual"] = {
1257958,
},
["Recoger pistones vivaces"] = {
1257959,
},
["Recoger correa serpentina robusta"] = {
1257960,
},
["Recoger farol de brillo azul"] = {
1257961,
},
["Recoger dispositivo mecánico Z-205"] = {
1257962,
},
["Recoger engranaje de máquina bien aceitado"] = {
1257963,
},
["Recoger acoplador eléctrico improvisado"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Recoger estación de carga miniatura"] = {
1257966,
},
["Recoger dispositivo de mantenimiento y almacenamiento galvánico"] = {
1257967,
},
["Recoger silla colgante de flores de primavera"] = {
1257968,
},
["[DNT] [AUTOGEN] Collect Sandy Vulpera Banner - do not use - duplicate"] = {
1258211,
},
["Recoger mesa cuadrada pequeña del Ventajo"] = {
1258212,
},
["Recoge calavera premio de campeón ogro"] = {
1258213,
},
["[DNT] Count Loot"] = {
1258271,
},
["Letanía de cólera cegada por la luz"] = {
1258275,
},
["Faro de cólera cegada por la luz"] = {
1258283,
},
["Recoger hacha de maderero del Ventajo"] = {
1258421,
},
["Infusor de Vacío volátil"] = {
1258535,
},
["Celestial Pezuña Trueno"] = {
1258573,
},
["Celestial tormentáureo"] = {
1258574,
},
["Tormenta amenazante"] = {
1258768,
1258769,
1258770,
1258771,
},
["Conjunto: Equipo de batalla de guardia superior del Triunvirato"] = {
1258612,
},
["Conjunto: Ropa del conservatorio olvidado"] = {
1258614,
},
["Conjunto: Atavío de buscador de Luz de Eredath"] = {
1258617,
},
["Mención de la Corte de Cosechadores"] = {
1258627,
},
["Mención de los Cazadores salvajes"] = {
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
["Mención de la Corte de Brasas"] = {
1258637,
},
["Mención de los Maestros de puntadas"] = {
1258642,
},
["Recoger biombo de privacidad mecánico ineficaz"] = {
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
["Mención de Avanzada de la Muerte"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Recoger cuadro \"Farol de Canción Eterna"] = {
1258651,
},
["Mención del Códice del Archivista"] = {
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
["Luz de crescendo cósmico"] = {
1258672,
},
["Té de florespectral con fruta del sol"] = {
1258850,
},
["Asistente de C.A.R.T.A."] = {
1258852,
},
["Recoger ventana tejida con raíces"] = {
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
["Recoger glorieta grande del Ventajo"] = {
1258902,
},
["Taeshalach"] = {
1258970,
},
["Picofiero"] = {
1258975,
},
["Arsenal: Lanzas de Odyn"] = {
1258983,
},
["Vendas de locura cósmica"] = {
1259103,
1259153,
},
["Recoger lámpara colgante de mecánico de Minahonda"] = {
1259136,
},
["Recoger aplique de callejón de Minahonda"] = {
1259137,
},
["Recoger barril de Lunargenta"] = {
1259138,
},
["Recoger manzano de Elwynn"] = {
1259139,
},
["Recoger manzano de Punto del Fundador"] = {
1259161,
},
["Recoger indicador propulsado por resorte"] = {
1259162,
},
["Recoger fuente ancestral de Zul'Aman"] = {
1259163,
},
["Recoger pozo de agua amani"] = {
1259164,
},
["Recoger lámpara de mesa elegante"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Recoger aro trol purificado"] = {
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
["Recoger torre Tesla gnómica"] = {
1259251,
},
["Recoger bolsón con broche de luna"] = {
1259252,
},
["Recoger lámpara de mesa del Incontinental"] = {
1259253,
},
["Mirada final de Vaelgor"] = {
1259293,
},
["Recoger candelabro de hierro del Ventajo"] = {
1259312,
},
["Cinta del Caminante intersticial"] = {
1259314,
},
["Recoger candelabro de hierro colgante del Ventajo"] = {
1259315,
},
["Recoger enrejado dentado pequeño de Orgrimmar"] = {
1259316,
},
["Recoger canoa de Costas del Ventajo"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Recoger urna ancestral purificada"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Conjunto: Atavío plumaígnea"] = {
1259428,
},
["Conjunto: Alas de duende dardo"] = {
1259430,
},
["Conjunto: Observador celestial"] = {
1259468,
},
["Trampa rearmada"] = {
1259472,
1259706,
},
["Colección: Alas del despertar"] = {
1259474,
},
["Colección: Mochila de cascarones de múrlocs bebés"] = {
1259484,
},
["Sombra del réquiem empíreo"] = {
1259518,
},
["Recoger guantes de luchador campeón"] = {
1259617,
},
["Celebración de Harandar desbordante"] = {
1259658,
},
["Frenesí floral"] = {
1259660,
},
["Caballo balancín"] = {
1259687,
},
["Recoger silla con gemas de Lunargenta"] = {
1259841,
},
["Recoger banco de Lunargenta"] = {
1259843,
},
["Recoger poste de cerca de Lunargenta"] = {
1259844,
},
["Recoger dormidor sin'dorei"] = {
1259847,
},
["Recoger entrada principal de Costas del Ventajo"] = {
1259849,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["Gato de la fortuna"] = {
1259999,
},
["El poliedro pentáureo del profesor"] = {
1260050,
},
["Recoger aplique dracónico"] = {
1260067,
},
["Recoger horno de Valdrakken"] = {
1260068,
},
["Recoger fuente de escriba dracónico"] = {
1260069,
},
["Recoger grimorio de los cinco Vuelos"] = {
1260070,
},
["Recoger cerca de Lunargenta"] = {
1260071,
},
["Recoger entrada principal de Lunargenta"] = {
1260072,
},
["Recoger cajón de almacenamiento con placas oxidadas abierto"] = {
1260218,
},
["Recoger sobras de comida para llevar de Minahonda"] = {
1260219,
},
["Recoger colmillo de pie del Ventajo"] = {
1260220,
},
["Recoger cama de piedra de Kharanos"] = {
1260221,
},
["Recoger farola de Forjatiniebla"] = {
1260222,
},
["Recoger guardarropas enano ornamentado"] = {
1260241,
},
["Ídolo fétido de rana flecha"] = {
1260244,
},
["Polvo a prueba de tontos de Griftah para ornamentar"] = {
1260254,
},
["Insignia iridiscente de capitán forestal"] = {
1260265,
},
["Disparo con truco golpeargento"] = {
1260266,
},
["Recoger goulash qalashi"] = {
1260274,
},
["Recoger incensario humosol"] = {
1260275,
},
["Recoger silla de porche del Ventajo"] = {
1260276,
},
["Recoger colgante trol purificado"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Reptador de arboledas incólume"] = {
1260354,
},
["Eco de Aln'sharan"] = {
1260356,
},
["Recoger silla de piedra de Forjatiniebla"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Recoger brasero de señal de Reposo Alado"] = {
1260363,
},
["Recoger lámpara colgante de Valdrakken"] = {
1260364,
},
["Recoger farola de Valdrakken"] = {
1260365,
},
["Recoger caldero colgante de Valdrakken"] = {
1260366,
},
["Amplivisión"] = {
1260459,
},
["Semilla rutaani glauca"] = {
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
["Recoger forja de Ventormenta"] = {
1260651,
},
["Recoger archivo conjurado del Tirisgarde"] = {
1260652,
},
["Recoger tienda illidari"] = {
1260653,
},
["Recoger réplica del Martillo de Khaz'goroth"] = {
1260654,
},
["Recoger vela grande de la Legión"] = {
1260655,
},
["Recoger vela pequeña de la Legión"] = {
1260656,
},
["Recoger réplica de La crónica de las eras"] = {
1260657,
},
["Recoger fuente de alta presión del arcan'dor"] = {
1260659,
},
["Recoger fuente de la Aguja de la noche"] = {
1260660,
},
["Recoger fuente de jardín de magistrix"] = {
1260661,
},
["Recoger muñeco de entrenamiento de Lunargenta"] = {
1260663,
},
["Recoger amuleto trol purificado"] = {
1260664,
},
["Recoger cubo horádrico de Santuario"] = {
1260747,
},
["Arco de Competidor thalassiano"] = {
1260760,
},
["Baratija de auxiliar"] = {
1260784,
},
["Marca de dragador miserable"] = {
1260864,
},
["Recoger farola de humo"] = {
1260891,
},
["Recoger cajón rayado gilneano"] = {
1260897,
},
["Recoger mesa gilneana pequeña"] = {
1260901,
},
["Recoger réplica del Tomo de implementos infestados"] = {
1260903,
},
["Recoger rodillo de joyero tauren"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Recoger candelabro de guerra zandalari"] = {
1260915,
},
["Recoger tapiz pentagonal de Valdrakken"] = {
1260926,
},
["Recoger estante de herramientas de fabricante amani"] = {
1260927,
},
["Recoger caldero de caldo de corazón hash'ey"] = {
1260928,
},
["Recoger asador de tiralanzas amani"] = {
1260929,
},
["Recoger caldero amani vacío"] = {
1260930,
},
["Recoger ídolo tallado de Nalorakk, loa de la guerra"] = {
1260931,
},
["Recoger estandarte de la tribu amani"] = {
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
["Recoger ídolo tallado de Jan'alai, loa del fuego"] = {
1260978,
},
["Recoger caldero amani hirviendo"] = {
1260979,
},
["Barril de vino"] = {
1260985,
},
["Forja de Muro de Escarcha"] = {
1260987,
},
["Expositor de armas Roca Negra"] = {
1260988,
},
["Brasero de señal ancestral"] = {
1260990,
},
["Guirnalda de luces draenetista"] = {
1261008,
},
["Telescopio de astrónomo draenei"] = {
1261025,
},
["Mesa de arquitecto de Muro de Escarcha"] = {
1261027,
},
["Brasero elevado de Muro de Escarcha"] = {
1261032,
},
["Cajón de embalaje de madera"] = {
1261045,
},
["Barril con anillos orco"] = {
1261066,
},
["Fuente draénica"] = {
1261071,
},
["Aplique draenetista"] = {
1261075,
},
["Litera Roca Negra"] = {
1261081,
},
["Recoger estandarte de bronce del exiliado"] = {
1261084,
},
["Recoger yunque de herrero draenei"] = {
1261085,
},
["Recoger holoestrado draenei"] = {
1261086,
},
["Recoger holocamino draenei"] = {
1261087,
},
["Recoger forja de cristal draenei"] = {
1261088,
},
["Recoger yunque rúnico de Dalaran"] = {
1261089,
},
["Recoger poción negra con tapón"] = {
1261090,
},
["Recoger horqueta gilneana"] = {
1261091,
},
["Recoger retorta de alquimista pandaren"] = {
1261092,
},
["Recoger caldera de sangre vil orca"] = {
1261093,
},
["Recoger estanque de adivinación estrellado"] = {
1261094,
},
["Recoger lámpara de botella de Boralus"] = {
1261096,
},
["Recoger cargamento de botellas zandalari"] = {
1261097,
},
["Recoger estanque de meditación de aspirante"] = {
1261098,
},
["Recoger cáliz venthyriano con joyas"] = {
1261099,
},
["Recoger bellota de ánima asegurada con velo"] = {
1261100,
},
["Recoger velas de sebo pecaminoso"] = {
1261101,
},
["Recoger botella de elíxir de dragón"] = {
1261102,
},
["Recoger tapiz de los cinco Vuelos"] = {
1261103,
},
["Catre orco"] = {
1261122,
},
["Rayatormenta aumentada"] = {
1261155,
},
["Recoger consola estelar de los Aldor"] = {
1261194,
},
["Recoger marca del ojo de los magos"] = {
1261195,
},
["Recoger lata de fuego crepuscular"] = {
1261196,
},
["Recoger lámpara de mesa pandaren"] = {
1261197,
},
["Recoger blandón mogu intenso"] = {
1261198,
},
["Recoger botella de ánima venthyriana"] = {
1261199,
},
["Recoger pozo tapado del Ventajo"] = {
1261200,
},
["Recoger mesa de trabajo de boticario"] = {
1261201,
},
["Recoger portal postal de Estampisilbato"] = {
1261204,
},
["Recoger retorta de alquimista nerubiano"] = {
1261205,
},
["Alfombra circular argusiana"] = {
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
["Garfafilada amani"] = {
1261316,
},
["Halcón zancudo de Lunargenta carmesí"] = {
1261322,
},
["Halcón zancudo cerúleo"] = {
1261323,
},
["Torturador brutocaso"] = {
1261332,
},
["Defensor de Tormentarion contenido"] = {
1261334,
},
["Arrogancia de buscapresa"] = {
1261336,
},
["Cólera de buscapresa"] = {
1261337,
},
["Pesadilla de buscapresa"] = {
1261338,
},
["Perforador amani bendito"] = {
1261348,
},
["Giganto Manis"] = {
1261349,
},
["Pango secacorteza"] = {
1261351,
},
["Oso bendecido por los amani"] = {
1261357,
},
["Oso de guerra ancestral"] = {
1261360,
},
["Mamá osa de guerra secacorteza"] = {
1261362,
},
["Oso aojador amani"] = {
1261369,
},
["Destrero escarlata del sacrificio"] = {
1261391,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Recoger ícono de cristal de naaru"] = {
1261465,
},
["Recoger relato del penúltimo Rey Exánime"] = {
1261467,
},
["Recoger brasero de Elune grande"] = {
1261468,
},
["Recoger corazón oscuro drenado de Galakrond"] = {
1261469,
},
["Recoger pergamino de la caída de K'aresh"] = {
1261470,
},
["Recoger tomo del sobreviviente"] = {
1261473,
},
["Recoger par de adoquines de losa"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Recoger enfoque de energía de Lunargenta"] = {
1261488,
},
["Puntas de tela de Competidor thalassiano"] = {
1261490,
},
["Deslizadores de cuero de Competidor thalassiano"] = {
1261491,
},
["Calzado eslabonado de malla de Competidor thalassiano"] = {
1261492,
},
["Inmersores de placas de Competidor thalassiano"] = {
1261493,
},
["Recoger adoquín de losa"] = {
1261506,
},
["Recoger ventana de madera reforzada con hierro"] = {
1261507,
},
["Recoger camino de adoquines de losa"] = {
1261508,
},
["Recoger trío de adoquines de losa"] = {
1261510,
},
["Recoger piedra de sendero de Suramar"] = {
1261511,
},
["Recoger antorcha de guerra zandalari"] = {
1261513,
},
["Recoger rincón de alimentos del Recinto del Disparo Certero"] = {
1261514,
},
["Recoger réplica de Saga de los Valarjar"] = {
1261515,
},
["Recoger marco de narrador tauren"] = {
1261516,
},
["Agregar cuadro \"Retrato de la artista como una joven goblin\""] = {
1261517,
},
["Recoger brasero de guerra zandalari"] = {
1261518,
},
["Recoger marco de curtidor de Altamontaña"] = {
1261523,
},
["Recoger estandarte Cuerno del Cielo"] = {
1261524,
},
["Recoger tapiz \"Unidad de las espinas\""] = {
1261527,
},
["Recoger lámpara de lava de la Vorágine"] = {
1261528,
},
["Recoger botella de vidrio de piroleña"] = {
1261529,
},
["Recoger expositor de pesca de Bahía de Baradin"] = {
1261533,
},
["Recoger lámpara de humo"] = {
1261537,
},
["Recoger lámpara de humo de pie"] = {
1261538,
},
["Recoger barril gilneano con tapa"] = {
1261539,
},
["Recoger aplique sin'dorei ornamentado"] = {
1261542,
},
["Recoger forja de fabricante sin'dorei"] = {
1261544,
},
["Recoger fuente de torre de Lunargenta"] = {
1261545,
},
["Recoger candelabro de Lunargenta enjoyado"] = {
1261547,
},
["Recoger silla Furia del Sol dorada"] = {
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
["Trizagarras devorador"] = {
1261579,
},
["Trizagarras insaciable"] = {
1261583,
},
["Trizagarras merodeador"] = {
1261584,
},
["Trizagarras frenético"] = {
1261585,
},
["Lagarto mordedor sañoso"] = {
1261629,
1261648,
},
["Salvajezno de bronce"] = {
1261668,
},
["Aquilón de bronce"] = {
1261671,
},
["Pequeño Carbonito"] = {
1261676,
},
["Mosca cadavérica de bronce"] = {
1261677,
},
["Alatumba de bronce"] = {
1261681,
},
["[DNT] Infinite Knowledge"] = {
1270148,
},
["Pequeña Cenicita"] = {
1261687,
},
["Conjunto: Conquistador sofocante"] = {
1261729,
},
["Recoger publicidad \"Esa cosa que siempre necesitaste\""] = {
1261767,
},
["Recoger piedras de sendero de Suramar"] = {
1261768,
},
["Nulinúcleo deshilvanado"] = {
1261831,
},
["Nulinúcleo corrupto"] = {
1261832,
},
["Nulinúcleo fanático"] = {
1261837,
},
["Nulinúcleo hambriento"] = {
1261838,
},
["Flor de la falla"] = {
1261839,
},
["Recoger molino gilneano pequeño"] = {
1261850,
},
["Recoger chaise-longue acolchada elegante"] = {
1261851,
},
["Recoger barril élfico elegante abierto"] = {
1261852,
},
["Recoger mesa curvada elegante"] = {
1261853,
},
["Recoger tótem ahuyentador de la tribu Avalancha"] = {
1261857,
},
["Recoger poción verde gilneana"] = {
1261858,
},
["Recoger buzón gilneano"] = {
1261859,
},
["Recoger mapa gilneano"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Ojo de halcón de errante"] = {
1262341,
1262344,
},
["Ojo de lince de contrabandista"] = {
1262297,
1262300,
},
["Prestodisparos envenenados"] = {
1262057,
1262110,
},
["Bombabalas pesadas"] = {
1262121,
1262123,
},
["B0P, curador de bums"] = {
1261968,
},
["Recoger cometa de flecha Cuerno del Cielo"] = {
1261949,
},
["Recoger cometa de flecha colgante"] = {
1261950,
},
["Recoger cometa de águila Cuerno del Cielo"] = {
1261951,
},
["Recoger estandarte Tótem de Sangre"] = {
1261952,
},
["Recoger alfombra del Campamento Narache"] = {
1261953,
},
["M0LL1, anomalía atómica"] = {
1261971,
},
["Piedra de hogar de invocaluz"] = {
1261979,
},
["Caldero de sangre vil orco"] = {
1262011,
},
["Llenar bolsa con arena"] = {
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
["Recoger mosaico crepuscular escamado"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Chispa de resplandor"] = {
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
["Almacenar carro de madera pandaren"] = {
1262462,
},
["Recoger saco abierto de kafa rostizado"] = {
1262468,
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
["Recoger Ecohorno de Gnomeregan"] = {
1262482,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ChargingStation02.m2"] = {
1262483,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_JunkyardDoor01.m2"] = {
1262484,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_Off.m2"] = {
1262495,
},
["Conjunto: Atuendo de medianoche de hechicero"] = {
1262572,
},
["Conjunto: Atuendo azur de hechicero"] = {
1262576,
},
["Conjunto: Atuendo sepia de hechicero"] = {
1262584,
},
["Conjunto: Atuendo gramíneo de hechicero"] = {
1262585,
},
["Conjunto: Atuendo nuboso de hechicero"] = {
1262591,
},
["Conjunto: Atuendo profundo de hechicero"] = {
1262592,
},
["Conjunto: Atuendo camuflado de hechicero"] = {
1262613,
},
["Conjunto: Atuendo terracota de hechicero"] = {
1262615,
},
["Conjunto: Atuendo vivaz de hechicero"] = {
1262639,
},
["Conjunto: Atuendo descolorido de hechicero"] = {
1262640,
},
["Conjunto: Atuendo zanahoria de hechicero"] = {
1262641,
},
["Conjunto: Atuendo rosado de hechicero"] = {
1262642,
},
["Conjunto: Vestiduras ciruela de hechicero"] = {
1262644,
},
["Conjunto: Atuendo de danzarraíces hara'ti"] = {
1262677,
},
["Conjunto: Ropa de guardarraíces hara'ti"] = {
1262685,
},
["Conjunto: Indumentaria de explorador hara'ti"] = {
1262689,
},
["Conjunto: Armadura de guardián hara'ti"] = {
1262693,
},
["Conjunto: Vestiduras carmesí de hechicero"] = {
1262725,
},
["Conjunto: Vestiduras violetas de hechicero"] = {
1262728,
},
["Conjunto: Vestiduras acuáticas de hechicero"] = {
1262729,
},
["Conjunto: Vestiduras nevadas de hechicero"] = {
1262730,
},
["Conjunto: Vestiduras soleadas de hechicero"] = {
1262732,
},
["Cría esmeralda"] = {
1262832,
},
["Espira retorcida dorada"] = {
1262837,
},
["Dracosangre de Gladiador galáctico"] = {
1262840,
},
["Pilar retorcido de trueno azur"] = {
1262850,
},
["Poción de sanación potente"] = {
1262857,
},
["Recoger poste de marco de Nazjatar"] = {
1262867,
},
["Recoger anémonas espirituales"] = {
1262868,
},
["Recoger bandeja para postres elegante de Lunargenta"] = {
1262869,
},
["Bandeja de fiesta de Canción Eterna"] = {
1262870,
},
["Recoger biblioteca de eremita vacía"] = {
1262871,
},
["Recoger bañera de Orgrimmar"] = {
1262872,
},
["Esencia carroñera"] = {
1262873,
},
["Rugemotores Mk. 11"] = {
1262886,
},
["Cuchillo de peletero forjado con sol"] = {
1262899,
},
["Cuchillo para desollar forjado con sol"] = {
1262905,
},
["Conjunto: Atavío corrupto del cruzado"] = {
1262915,
},
["Piqueta forjada con sol"] = {
1262919,
},
["Do, hijo de Fi'lo"] = {
1262925,
},
["Recoger estandarte mag'har de Terrallende"] = {
1262944,
},
["Recoger espantapájaros señuelo arakkoa"] = {
1262945,
},
["Recoger tótem del Rey Garra"] = {
1262946,
},
["Recoger pedestal de holoproyección draenei"] = {
1262947,
},
["Recoger criocápsula del Castillo de la Tempestad"] = {
1262948,
},
["Recoger telar de tejedor draenei"] = {
1262949,
},
["Recoger transmisor draenei"] = {
1262950,
},
["Recoger letrero de cristal"] = {
1262951,
},
["Recoger mesa redonda draenei dorada"] = {
1262952,
},
["Recoger biblioteca de los Aldor"] = {
1262953,
},
["Recoger aplique de Shattrath"] = {
1262954,
},
["Recoger farola de Shattrath"] = {
1262955,
},
["Recoger gran estandarte de los exiliados"] = {
1262956,
},
["Recoger banco de Dalaran plateado"] = {
1262957,
},
["Recoger poste de Dalaran"] = {
1262958,
},
["Recoger bolsa postal de wolvar"] = {
1262960,
},
["Recoger estandarte de Dalaran dorado"] = {
1262963,
},
["Recoger biblioteca de erudito de Dalaran"] = {
1262964,
},
["Recoger candelabro solar del Kirin Tor"] = {
1262965,
},
["Recoger cajón del Kirin Tor"] = {
1262966,
},
["Recoger cartel de calle de Dalaran"] = {
1262968,
},
["Recoger mesa de vidrio del Kirin Tor"] = {
1262969,
},
["Recoger orbe de sangre san'layn"] = {
1262970,
},
["Recoger lata de peste de Corona de Hielo"] = {
1262971,
},
["Recoger equipo de alquimista pandaren"] = {
1262976,
},
["Recoger banco de Halaa"] = {
1262977,
},
["Recoger taladro de relámpagos mogu reconstruido"] = {
1262979,
},
["Recoger barril de madera a la deriva"] = {
1262991,
},
["Recoger choza de madera a la deriva de múrloc"] = {
1262992,
},
["Recoger montón de basura de madera a la deriva"] = {
1262993,
},
["Recoger estandarte caparaescama"] = {
1262994,
},
["Recoger campanilla de viento de múrloc"] = {
1262995,
},
["Recoger estantes de exhibición de Dalaran"] = {
1263006,
},
["Recoger pilón detector de errores fallido"] = {
1263007,
},
["Recoger martillo automático de Dalaran"] = {
1263008,
},
["Recoger surtido de joyero de Suramar"] = {
1263009,
},
["Recoger bolsa escamada naga"] = {
1263010,
},
["Recoger premio eterno de Azshara"] = {
1263011,
},
["Recoger brasero de Azshara"] = {
1263012,
},
["Recoger silla de alma aspirante"] = {
1263013,
},
["Recoger farola de Ardenweald"] = {
1263014,
},
["Recoger cajón maldraxxi"] = {
1263015,
},
["Recoger tomo de rituales maldraxxi"] = {
1263016,
},
["Recoger barril de ánima kyriano"] = {
1263017,
},
["Recoger santuario de noctifeéricos vacío"] = {
1263018,
},
["Recoger hexamesa de negociante"] = {
1263019,
},
["Recoger cestas colgantes de Ardenweald"] = {
1263020,
},
["Recoger cajón de almacenamiento de Revendreth grande"] = {
1263021,
},
["Recoger alfombra de cuero cosida de margrave"] = {
1263022,
},
["Recoger biblioteca del cártel Ta"] = {
1263025,
},
["Recoger cajón de captura del cártel Xy"] = {
1263029,
},
["Conjunto: Atavío crepuscular del cruzado"] = {
1263030,
},
["Recoger fuente de Fuerte Tyr titánica"] = {
1263035,
},
["Recoger silla de cavador kóbold"] = {
1263037,
},
["Recoger trío de velas kóbold"] = {
1263038,
},
["Recoger carreta kóbold"] = {
1263039,
},
["Recoger toldo de madera adornado con velas"] = {
1263040,
},
["Recoger expositor de velas de maestro de la cera"] = {
1263042,
},
["Conjunto: Atavío vengativo del cruzado"] = {
1263043,
},
["Recoger tótem de Cima del Trueno"] = {
1263085,
},
["Recoger ídolo tallado de Halazzi, loa de la caza"] = {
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
["Recoger estatua gnómica de jardín frondoso"] = {
1263112,
},
["Recoger estandarte de horizonte del Kirin Tor"] = {
1263122,
},
["Recoger jaula colgante de acero vil"] = {
1263123,
},
["Recoger estante de pescador de Ventajo amplio"] = {
1263124,
},
["Recoger tendedero gilneano"] = {
1263125,
},
["Recoger red de pesca pandaren"] = {
1263126,
},
["Recoger peluche de elekk amado"] = {
1263127,
},
["Recoger cometa de águila Cuerno del Cielo voladora"] = {
1263128,
},
["Recoger plataforma de teletransporte k'areshi"] = {
1263132,
},
["Recoger estante de pescador de Ventajo"] = {
1263133,
},
["Conjunto: Atavío devoto del cruzado"] = {
1263140,
},
["Recoger brasero naakroano"] = {
1263150,
},
["Recoger pilar de recolección de la Guardia de las Sombras"] = {
1263151,
},
["Recoger portal del Protectorado k'areshi"] = {
1263152,
},
["Recoger succionador de energía de la Guardia de las Sombras"] = {
1263153,
},
["Conjunto: Wendigo lanudo"] = {
1263286,
},
["Peluche de elekk amado"] = {
1263360,
},
["Merodeador lumipelaje celespata"] = {
1263369,
},
["Alaflagelada oscurantino"] = {
1263384,
},
["Lupino carmesí"] = {
1263387,
},
["Recoger talismán simple atado con hueso"] = {
1263452,
},
["Recoger talismán tribal marca del viento"] = {
1263453,
},
["Recoger talismán del soñador amani"] = {
1263454,
},
["Recoger talismán de cuerda y hueso"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Recoger anillo trol purificado"] = {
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
["Recoger piña amani en llamas"] = {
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
["Recoger peluche de raptor amado"] = {
1263485,
},
["Recoger estandarte de diplomático furiarena"] = {
1263486,
},
["Recoger tótem de maresabio"] = {
1263487,
},
["Recoger vara de encantador drust"] = {
1263488,
},
["Recoger cojín cilíndrico de aspirante kyrian"] = {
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
["Recoger barril de madera reforzado"] = {
1263497,
},
["Recoger barril de madera reforzado vacío"] = {
1263498,
},
["Recoger silla fúngica de jardín frondoso"] = {
1263499,
},
["Recoger ventana de flores de primavera"] = {
1263500,
},
["Recoger glorieta de flores de primavera"] = {
1263501,
},
["Recoger cama de madera refinada"] = {
1263502,
},
["Halcón zancudo espectral"] = {
1263635,
},
["Semilla de esperanza radiante"] = {
1263644,
1285918,
},
["Conjunto: Legado de la Isla Errante"] = {
1263665,
1263719,
},
["Recoger manzano otoñal de Elwynn"] = {
1263736,
},
["Recoger manzano otoñal de Punto del Fundador"] = {
1263737,
},
["Recoger remo de río de Ventajo"] = {
1263792,
},
["Recoger alfombra cosida adornada con colmillos"] = {
1263793,
},
["Recoger alfombra cosida pequeña"] = {
1263794,
},
["Recoger tramo de tubería etéreo"] = {
1263795,
},
["Recoger tramo de tubería etéreo en ángulo"] = {
1263796,
},
["Recoger tramo de tubería etéreo extenso"] = {
1263797,
},
["Recoger tramo de tubería etéreo de rincón"] = {
1263798,
},
["Recoger bañera de madera vacía"] = {
1263799,
},
["Conjunto: Tejido mágico de carbón elaborado"] = {
1263852,
},
["Conjunto: Tejido mágico de lavanda elaborado"] = {
1263854,
},
["Conjunto: Tejido mágico de rubí elaborado"] = {
1263856,
},
["Conjunto: Tejido mágico dorado elaborado"] = {
1263857,
},
["Dardero selénico"] = {
1263911,
},
["Reptahielo"] = {
1263916,
},
["Recoger colgante glorioso de Rukhmar"] = {
1263925,
},
["Recoger escritos de Reshad, el desterrado"] = {
1263926,
},
["Recoger pergamino de los partidarios"] = {
1263927,
},
["Recoger instrumentos de alquimia arakkoa"] = {
1263928,
},
["Recoger mesa circular del Trecho Celestial"] = {
1263929,
},
["Recoger estante de biblioteca arakkoa alto"] = {
1263930,
},
["Recoger estante de alquimista arakkoa alto"] = {
1263931,
},
["Recoger estante arakkoa alto"] = {
1263932,
},
["Recoger estatua \"Gloria creciente de Rukhmar\""] = {
1263933,
},
["Recoger ojo incorrupto de Terokk"] = {
1263936,
},
["Celo del Vacío portátil"] = {
1263966,
},
["Recoger ventana de Mar y Madera"] = {
1263973,
},
["Recoger tramo de tubería etéreo de rincón expuesto"] = {
1263974,
},
["Recoger tramo de tubería etéreo grande expuesto"] = {
1263975,
},
["Conjunto: Vestiduras de plata de guardia austral"] = {
1264004,
},
["Conjunto: Vestiduras de oro de guardia austral"] = {
1264009,
},
["Conjunto: Vestiduras de cobre de guardia austral"] = {
1264011,
},
["Conjunto: Vestiduras de hierro de guardia austral"] = {
1264013,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Recoger banco de madera acolchado"] = {
1264021,
},
["Recoger cajón de madera sólido"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["Cauterizar toxinas"] = {
1264030,
},
["Recoger tramo de tubería etéreo en cruz expuesto"] = {
1264045,
},
["Recoger tramo de tubería etéreo de rincón reforzado"] = {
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
["Mención de los Colmillarr de Iskaara"] = {
1264122,
},
["Mención del Acuerdo de Valdrakken"] = {
1264123,
},
["Mención de los Olfatopos de Loamm"] = {
1264125,
},
["Mención de los Celadores Oníricos"] = {
1264127,
},
["Engendro de Vyranoth"] = {
1264184,
},
["Recoger tramo de tubería etéreo en ángulo expuesto"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Recoger fuente fúngica de jardín frondoso"] = {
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
["Paracaídas de saltahongos"] = {
1264273,
},
["Conjunto: Atavío elegante de caballero de sangre"] = {
1264348,
},
["Conjunto: Atavío elegante del Refugio"] = {
1264350,
},
["Recoger plato de agua para amigo de cuatro patas"] = {
1264368,
},
["Recoger cama y manta para amigo de cuatro patas"] = {
1264369,
},
["Recoger cama para amigo de cuatro patas"] = {
1264370,
},
["Recoger alfombra de piel de lobo del Odio"] = {
1264380,
},
["Recoger cofre del Mal Primigenio"] = {
1264381,
},
["Recoger partida de ajedrez de Santuario"] = {
1264382,
},
["Recoger tablero de ajedrez de Santuario"] = {
1264383,
},
["Recoger alfil oscuro de ajedrez de Santuario"] = {
1264384,
},
["Recoger torre oscura de ajedrez de Santuario"] = {
1264385,
},
["Recoger reina oscura de ajedrez de Santuario"] = {
1264386,
},
["Recoger peón oscuro de ajedrez de Santuario"] = {
1264387,
},
["Recoger caballo oscuro de ajedrez de Santuario"] = {
1264388,
},
["Recoger rey oscuro de ajedrez de Santuario"] = {
1264389,
},
["Recoger alfil luminoso de ajedrez de Santuario"] = {
1264390,
},
["Recoger torre luminosa de ajedrez de Santuario"] = {
1264391,
},
["Recoger reina luminosa de ajedrez de Santuario"] = {
1264392,
},
["Recoger peón luminoso de ajedrez de Santuario"] = {
1264393,
},
["Recoger caballo luminoso de ajedrez de Santuario"] = {
1264394,
},
["Recoger rey luminoso de ajedrez de Santuario"] = {
1264395,
},
["Recoger bolsa de boxeo del Gremio de luchadores"] = {
1264396,
},
["Arsenal: Armas de los hara'ti"] = {
1264403,
},
["Conjunto: Atavío elegante de magíster"] = {
1264409,
},
["Conjunto: Atavío elegante robado"] = {
1264412,
},
["Conjunto: Atavío elegante de errante"] = {
1264414,
},
["Conjunto: Ajuar de dignatario errante"] = {
1264420,
},
["Conjunto: Ajuar de dignatario magíster"] = {
1264421,
},
["Conjunto: Ajuar de dignatario caballero de sangre"] = {
1264422,
},
["Conjunto: Ajuar de dignatario del Refugio"] = {
1264423,
},
["Conjunto: Ajuar de dignatario robado"] = {
1264424,
},
["Conjunto: Atuendo de aristócrata robado"] = {
1264428,
},
["Conjunto: Atuendo de aristócrata caballero de sangre"] = {
1264430,
},
["Conjunto: Atuendo de aristócrata magíster"] = {
1264432,
},
["Conjunto: Atuendo de aristócrata errante"] = {
1264433,
},
["Conjunto: Atuendo de aristócrata del Refugio"] = {
1264435,
},
["Poción de acción libre teñida de Vacío"] = {
1264446,
},
["Recoger marco de casita de perro para amigo de cuatro patas"] = {
1264448,
},
["Recoger techo de Elwynn de casita de perro para amigo de cuatro patas"] = {
1264449,
},
["Capturador de hazañas"] = {
1264476,
},
["Proyector de rayos montado en la cabeza"] = {
1264523,
},
["Casco antirrocas"] = {
1264524,
},
["Asistente de rocas de alta resistencia"] = {
1264525,
},
["Pincitas sin'dorei autoafilantes"] = {
1264526,
},
["Caña de carreteador sin'dorei"] = {
1264527,
},
["Pinzas de gigagema"] = {
1264528,
},
["Multiherramienta de turbochatarrero v9"] = {
1264529,
},
["Escalera"] = {
1264534,
},
["Vara mezcladora de alquimista dorada"] = {
1264550,
},
["Rodillo sin'dorei dorado"] = {
1264551,
},
["Pluma sin'dorei dorada"] = {
1264552,
},
["Almacenar cristal ambiental etercargado"] = {
1264573,
},
["Dracohalcón rimbombante"] = {
1264611,
},
["Bruno, el camorrista"] = {
1264621,
},
["Bronco balístico"] = {
1264643,
},
["Caja de herramientas de herrero forjada con sol"] = {
1264644,
},
["Juego de herramientas de peletero forjado con sol"] = {
1264645,
},
["Conjunto de agujas forjado con sol"] = {
1264646,
},
["Hoz forjada con sol"] = {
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
["Poción fásica del Vacío"] = {
1264689,
},
["Masqui"] = {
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
["Recoger saco de papel marrón"] = {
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
["Merodeador lumipelaje patanieve"] = {
1264988,
},
["Recoger cueros de Ventajo enrollados"] = {
1265031,
},
["Recoger cuerdas de Ventajo colgantes bajas"] = {
1265032,
},
["Recoger cuerdas de Ventajo colgantes anudadas"] = {
1265033,
},
["Recoger cuerdas de Ventajo colgantes con colmillos"] = {
1265034,
},
["Recoger cuerdas de Ventajo colgantes simples"] = {
1265035,
},
["Recoger cuerdas de Ventajo colgantes adornadas"] = {
1265036,
},
["Recoger cuerdas de Ventajo colgantes levemente adornadas"] = {
1265037,
},
["Rama de esencia próspera"] = {
1265127,
},
["Cuerno cinéreo del guardián caído"] = {
1265309,
},
["Escudo del árbol guardián"] = {
1265336,
1282103,
},
["Echar un maleficio"] = {
1265382,
},
["Buscapresas pequeño"] = {
1265397,
},
["Arrojar fragmento de piedra de juramento"] = {
1265476,
},
["Consejo ingenioso"] = {
1265528,
},
["Recoger semblante de Akil'zon, loa de la victoria"] = {
1265622,
},
["Halcón zancudo luciente"] = {
1265784,
},
["Halcón zancudo esmeralda"] = {
1265785,
},
["Llave esqueleto thalassiana"] = {
1265786,
1265906,
},
["Pluma umbría"] = {
1265805,
1265809,
},
["Recuerdo distorsionado"] = {
1265969,
},
["Tótem vudú revitalizante"] = {
1265990,
},
["Colocar núcleo de vermis vil"] = {
1266040,
},
["Astro, el Dragón afortunado"] = {
1266115,
},
["Gomi, el vermis brillante"] = {
1266148,
},
["Recoger biblioteca de Valdrakken"] = {
1266209,
},
["Dracosangre de Gladiador venenoso"] = {
1266211,
},
["Bastón de mago falso"] = {
1266234,
},
["Tortuga de batalla carmesí salvaje"] = {
1266248,
},
["Guja del cielo"] = {
1266257,
},
["Chillando"] = {
1266305,
},
["Recoger montón de heno de granjero de Ventajo grande"] = {
1266426,
},
["Recoger montón de heno de granjero de Ventajo"] = {
1266427,
},
["Recoger montón de heno de granjero de Ventajo pequeño"] = {
1266428,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Recoger semblante de Nalorakk, loa de la guerra"] = {
1266440,
},
["Recoger semblante de Halazzi, loa de la caza"] = {
1266441,
},
["Recoger semblante de Jan'alai, loa del fuego"] = {
1266442,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_BLACKSMITH_FORGE03.m2 - DUPLICATE do not use"] = {
1266443,
},
["Ojo de medianoche"] = {
1266505,
},
["Don de visión singular"] = {
1266536,
},
["Bandeja de humano hambriento"] = {
1266560,
},
["Alatajo natonube"] = {
1266579,
},
["Recoger brasero de Elune"] = {
1266581,
},
["Recoger jaula de coleccionista del cártel"] = {
1266582,
},
["Recoger estantes de cantinero arathi"] = {
1266583,
},
["Recoger réplica del Tratado de los Muertos"] = {
1266585,
},
["Linda, la afortunada"] = {
1266590,
},
["Torturador sanguíneo"] = {
1266700,
},
["Rayatormenta unida al Vacío"] = {
1266702,
},
["Rayatormenta de laboratorio"] = {
1266703,
},
["Recoger pila de tesoros kóbold"] = {
1266725,
},
["Recoger tablilla rúnica maldraxxi"] = {
1266726,
},
["Recoger montón de basura gobcánica"] = {
1266727,
},
["Recoger brocha roja del Ventajo"] = {
1266728,
},
["Recoger parche de césped del Ventajo seco"] = {
1266729,
},
["Ayudante de botánica Frondoso"] = {
1266770,
},
["Recoger tapete de la Alianza"] = {
1266832,
},
["Recoger tapete de la Horda"] = {
1266833,
},
["Esporiélago perturbado"] = {
1266834,
},
["Recoger puesto de mercado de los Descoronados"] = {
1266882,
},
["Recoger réplica en miniatura del Portal Oscuro"] = {
1266894,
},
["Bendición de posibilidades"] = {
1266962,
},
["Favor de poder"] = {
1266972,
1279740,
},
["Favor de potencia"] = {
1266974,
1279746,
},
["Restos de Llama de las Sombras"] = {
1266976,
},
["Favor de templanza"] = {
1266977,
1279741,
},
["Torturador tenebroso"] = {
1266980,
},
["Pseudocaparazón arbóreo"] = {
1266993,
},
["Pseudocaparazón repollo"] = {
1266997,
},
["Pseudocaparazón lavanda"] = {
1267002,
},
["Pseudocaparazón acentuado"] = {
1267004,
},
["Conjunto: Equipo de batalla de celador de la tierra"] = {
1267011,
},
["Bendición de vitalidad"] = {
1267036,
},
["Bendición de entereza"] = {
1267038,
},
["Arsenal: Llave de saqueo perdida"] = {
1267040,
},
["Bendición carmesí"] = {
1272710,
},
["Arsenal: Llave de saqueo encontrada"] = {
1267043,
},
["Impulso de fanático"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Bendición de centinela"] = {
1272713,
},
["Conjunto: Druida de la llama de las sombras"] = {
1267056,
},
["Boquilla burbujeante"] = {
1267090,
},
["Aliento de Jan'alai"] = {
1281693,
1288219,
1308728,
},
["Esporiliano"] = {
1267219,
},
["Recoger candelabro de cristal draenei"] = {
1267636,
},
["Recoger alfombra cósmica ornamentada"] = {
1268653,
},
["Recoger alfombra de Telogrus frondosa"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Recoger piedra de falla"] = {
1268656,
},
["Recoger iluminante entrópico"] = {
1268657,
},
["Recoger agentes de preservación haranir"] = {
1268658,
},
["Bendición velada"] = {
1272711,
},
["Espori"] = {
1268686,
},
["Dómanus ominoso"] = {
1268687,
},
["Mordisquín"] = {
1268690,
},
["Trepah'zoide"] = {
1268693,
},
["Blitzy"] = {
1268696,
},
["Ziorg'faron"] = {
1268698,
},
["Conejito embrujado"] = {
1268704,
},
["Estrella perdida"] = {
1268718,
},
["Unitardo de kóbold con luz de vela rosa"] = {
1268750,
},
["Unitardo de kóbold con luz de vela azul"] = {
1268755,
},
["Unitardo de kóbold con luz de vela marrón"] = {
1268756,
},
["Unitardo de kóbold con luz de vela canela"] = {
1268764,
},
["Champiñón rebotador"] = {
1268773,
},
["Trizaolas goblin fantástico"] = {
1268809,
},
["Conjunto: Galas de erudito dracónico prístino"] = {
1268831,
},
["Conjunto: Atuendo de sueño del invierno"] = {
1268835,
},
["Recoger alfombra de piel sin'dorei estampada"] = {
1268842,
},
["Recoger escoba embrujada"] = {
1268843,
},
["Recoger yunque de Lunargenta dorado"] = {
1268844,
},
["Recoger martillo de creador de obras maestras"] = {
1268845,
},
["Recoger hoguera armilar"] = {
1280666,
},
["Recoger reloj de arena sin'dorei brillante"] = {
1268847,
},
["Recoger fuente de agua resplandeciente"] = {
1268848,
},
["Recoger colgadura de Lunargenta ornamental"] = {
1268849,
},
["Recoger colgadura de Lunargenta dorada"] = {
1268850,
},
["Recoger pico sin'dorei animado"] = {
1268851,
},
["Recoger martillo sin'dorei animado"] = {
1268852,
},
["Recoger yunque ren'dorei"] = {
1268853,
},
["Recoger armilar ren'dorei tenebrosa"] = {
1268855,
},
["Recoger tintero del Vacío oscuro"] = {
1268856,
},
["Recoger depósito de cenizas del Vacío cósmico"] = {
1268857,
},
["Recoger tomo flotante tocado por el Vacío"] = {
1268858,
},
["Recoger miraastros ren'dorei"] = {
1268859,
},
["Recoger mesa de los elfos del Vacío"] = {
1268860,
},
["Recoger mesa redonda de los elfos del Vacío"] = {
1268861,
},
["Recoger repositorio de envíos ren'dorei"] = {
1268862,
},
["Recoger arpa de fénix brillante"] = {
1268863,
},
["Recoger tomo vinculahechizos de magias thalassianas"] = {
1268864,
},
["Recoger lira sin'dorei enjoyada"] = {
1268865,
},
["Recoger tetera cósmica"] = {
1268866,
},
["Recoger cáliz cósmico"] = {
1268867,
},
["Conjunto: Espaldares de Tajoescama"] = {
1268883,
},
["Gólem arcano de surcabismos"] = {
1268919,
},
["Defensor arcano de Lunargenta"] = {
1268924,
},
["Guardián arcano élfico"] = {
1268926,
},
["Ensamblaje arcanovacío"] = {
1268949,
},
["Conjunto: Guardahombros de piedragón"] = {
1268990,
},
["Bolsa sin fondo de cadenas cantovacío"] = {
1269001,
},
["Recoger mesa haranir simple"] = {
1269008,
},
["Recoger fogata llamarraíz"] = {
1269009,
},
["Recoger cojín del salón de Lunargenta lujoso"] = {
1269010,
},
["Recoger cama de Lunargenta de peluche"] = {
1269011,
},
["Recoger almohada de Lunargenta chic"] = {
1269012,
},
["Recoger estante sin'dorei casero"] = {
1269013,
},
["Recoger estantes de pared caseros"] = {
1269014,
},
["Recoger libro dorado de Canción Eterna"] = {
1269015,
},
["Recoger pergamino sin'dorei abierto"] = {
1269016,
},
["Recoger cortinas de Lunargenta"] = {
1269018,
},
["Recoger alfombra haranir cosida"] = {
1269019,
},
["Recoger pergamino colgante salvaje"] = {
1269020,
},
["Recoger orbe de distorsión ren'dorei"] = {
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
["Recoger forja de energía abrasadora"] = {
1269025,
},
["Recoger trono de los elfos del Vacío"] = {
1269026,
},
["Recoger taburete de los elfos del Vacío"] = {
1269027,
},
["Recoger farol flotante de los elfos del Vacío"] = {
1269028,
},
["Recoger pedestal de ritual arremolinado"] = {
1269029,
},
["Recoger alforja de zancavacío"] = {
1269030,
},
["Recoger tonel ren'dorei sólido"] = {
1269031,
},
["Recoger réplica de mural haranir"] = {
1269032,
},
["Recoger piedra rúnica de Harandar"] = {
1269033,
},
["Recoger pluma de fénix sin'dorei"] = {
1269034,
},
["Recoger pluma de compositor vivaz"] = {
1269035,
},
["Recoger marco de fabricación ren'dorei"] = {
1269036,
},
["Recoger proyector de Vacío ren'dorei"] = {
1269037,
},
["Recoger réplica de forja de la Montaña Rugiente"] = {
1269043,
},
["Kit \"Forestal arcano\""] = {
1269046,
},
["Recoger habitación RoomName"] = {
1269117,
},
["Recoger estilo de pared HouseTheme"] = {
1269124,
},
["Recoger material de pared RoomComponentTexture"] = {
1269149,
},
["Gasterópodo"] = {
1269181,
},
["Recoger lámpara flotante kyriana"] = {
1269200,
},
["Recoger guía completa de envolturas k'areshi, vol. 11"] = {
1269201,
},
["Recoger proyector de holocristal k'areshi"] = {
1269202,
},
["Recoger quemador de incienso k'areshi"] = {
1269203,
},
["Recoger escama de juramento"] = {
1269204,
},
["Recoger ExteriorComponent"] = {
1269237,
},
["Mordevid sañosa"] = {
1269273,
},
["Mordevid feroz"] = {
1269277,
},
["Mordevid sangrienta"] = {
1269279,
},
["Mordevid salvaje"] = {
1269280,
},
["Kit \"Salto disipador\""] = {
1269320,
},
["Kit \"Veloz"] = {
1269321,
},
["Kit \"Campo nulificador\""] = {
1269324,
},
["Kit \"Zancafallas\""] = {
1269326,
},
["Kit \"Centinela de relojería\""] = {
1269328,
},
["Kit \"Sigilo\""] = {
1269331,
},
["Mandrágora gruñona"] = {
1269346,
},
["Mandrágora rechoncha"] = {
1269350,
},
["Mandrágora adormilada"] = {
1269356,
},
["Mandrágora chillona"] = {
1269358,
},
["Gortham"] = {
1269361,
},
["Interrogatorio nigromántico"] = {
1269407,
},
["Habilidad en pesca"] = {
1269417,
},
["Recoger lámpara de Telogrus pequeña"] = {
1269419,
},
["Recoger banco de bronce cómodo"] = {
1269420,
},
["Enrutamiento inventivo"] = {
1269426,
},
["Colector de fabricación múltiple"] = {
1269427,
},
["Identidad ingeniosa"] = {
1269429,
},
["Registro de artesano"] = {
1269450,
},
["Manualidad útil de mentor"] = {
1269451,
},
["Estrella de oro de la Sociedad de Artesanos"] = {
1269452,
},
["Brotesedal hilado"] = {
1269453,
},
["Brotesedal débil"] = {
1269454,
},
["Brotesedal de pescador"] = {
1269455,
},
["Sedalumbrante hilado"] = {
1269458,
},
["Sedalumbrante débil"] = {
1269459,
},
["Sedalumbrante de pescador"] = {
1269460,
},
["Gran sedal de pescador de Midnight"] = {
1269472,
1269474,
},
["Agua azul, cielo azul"] = {
1269487,
},
["Cerca orca"] = {
1269500,
},
["Poste de cerca orco"] = {
1269501,
},
["Mini estrellópodo"] = {
1269535,
},
["Mejora \"Metamorfosis mayor\""] = {
1269541,
},
["Mejora \"Crear señuelo"] = {
1269542,
},
["Mejora \"Pulso excentrimágico"] = {
1269543,
},
["Hipoveloz X6000"] = {
1269556,
},
["Recoger poste brillante del consorcio"] = {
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
["Recoger yunque de Harandar"] = {
1269570,
},
["Recoger narguile tazaveshi"] = {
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
["Recoger estandarte de la Vanguardia andrajoso"] = {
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
["Recoger silla de madera tallada"] = {
1269615,
},
["Rufus"] = {
1269627,
},
["Recoger grímpola haranir"] = {
1269681,
},
["Recoger resguardo del shul'ka"] = {
1269683,
},
["Recoger parche de hierba de Cuenca Xilobruma"] = {
1269684,
},
["Recoger plancha de hierba de Cuenca Xilobruma"] = {
1269685,
},
["Recoger parche de hierba de Punto del Fundador"] = {
1269686,
},
["Recoger plancha de hierba de Punto del Fundador"] = {
1269687,
},
["Recoger prensa de vino sólida"] = {
1269689,
},
["Recoger barricada de camorrista"] = {
1269690,
},
["Recoger brasero místico de maestro oscuro"] = {
1269691,
},
["Recoger rollo de cuerda retorcido"] = {
1269693,
},
["Recoger red de pesca del Ventajo"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Recoger biblioteca alta y magnífica"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Recoger flor del alba colgante"] = {
1269698,
},
["Recoger réplica de Resguardo de Wey'nan"] = {
1269699,
},
["Recoger cama reclinada haranir"] = {
1269700,
},
["Recoger farol floreciente de Harandar"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Recoger réplica de la raíz del mundo"] = {
1269703,
},
["Recoger farola lumirraíz"] = {
1269704,
},
["Recoger barril de energía del consorcio"] = {
1269705,
},
["Recoger barril de energía del consorcio vacío"] = {
1269706,
},
["Recoger recolector de energía del consorcio"] = {
1269708,
},
["Recoger cajón de energía del consorcio"] = {
1269709,
},
["Recoger cajón de energía del consorcio vacío"] = {
1269710,
},
["Recoger estandarte de energía del consorcio"] = {
1269711,
},
["Recoger poste de luz ren'dorei"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Recoger peluche de león amado"] = {
1269715,
},
["Recoger peluche de lobo amado"] = {
1269716,
},
["Luma"] = {
1269889,
},
["Plancha podrida"] = {
1269898,
},
["Recoger aplique vidbrillo de Harandar"] = {
1269938,
},
["Recoger farola vidbrillo de Harandar"] = {
1269943,
},
["Recoger farol vidbrillo de Harandar"] = {
1269944,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["Recoger expositor de armas de Lunargenta"] = {
1269951,
},
["Recoger camino de Lunargenta carmesí"] = {
1269953,
},
["Recoger alfombrilla de Canción Eterna ciruela"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Recoger copa dorada de Canción Eterna"] = {
1269963,
},
["Recoger cojín cómodo de Errante"] = {
1269964,
},
["Cepillo de creador de mitos"] = {
1269965,
},
["Recoger guardarropas de luximadera dorado"] = {
1269968,
},
["Recoger cortinado azul cielo dorado"] = {
1269974,
},
["Recoger maceta flotante delicada"] = {
1269989,
},
["Recoger espejo iluminado por el sol"] = {
1270008,
},
["Conjunto: Armadura de tela de Aspirante galáctico"] = {
1270075,
},
["Conjunto: Armadura de cuero de Aspirante galáctico"] = {
1270090,
},
["Conjunto: Armadura de malla de Aspirante galáctico"] = {
1270091,
},
["Conjunto: Armadura de placas de Aspirante galáctico"] = {
1270092,
},
["Arsenal: Armas de Aspirante galáctico"] = {
1270100,
},
["Conjunto: Armadura de tela de Belicista galáctico"] = {
1270109,
},
["Conjunto: Armadura de cuero de Belicista galáctico"] = {
1270110,
},
["Conjunto: Armadura de malla de Belicista galáctico"] = {
1270111,
},
["Conjunto: Armadura de placas de Belicista galáctico"] = {
1270112,
},
["Arsenal: Armas de Belicista galáctico"] = {
1270113,
},
["Recoger gran mesa de luximadera"] = {
1270129,
},
["Recoger mesa de luximadera ornamentada"] = {
1270130,
},
["Recoger estante de magíster"] = {
1270131,
},
["Recoger estantes de curiosidades de Lunargenta"] = {
1270132,
},
["Recoger estante de pináculo flotante"] = {
1270133,
},
["Recoger biblioteca giratoria sin'dorei"] = {
1270134,
},
["Recoger archivos de Lunargenta giratorios"] = {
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
["Recoger mesa larga ilícita"] = {
1270139,
},
["Recoger grrgle canela suavecito"] = {
1270140,
},
["Recoger cajón de los elfos del Vacío sólido"] = {
1270141,
},
["Recoger grrgle espuma de mar suavecito"] = {
1270142,
},
["Recoger grrgle azafrán suavecito"] = {
1270143,
},
["Recoger grrgle salvia suavecito"] = {
1270144,
},
["Fuente enigmática"] = {
1270149,
},
["Celda de maná volátil modificada"] = {
1270337,
},
["Recoger árbol de flores de primavera"] = {
1270358,
},
["Recoger estanque de árbol de flores de primavera"] = {
1270359,
},
["Recoger grrgle lavanda suavecito"] = {
1270360,
},
["Recoger grrgle rosa suavecito"] = {
1270361,
},
["Recoger grrgle de color oro suavecito"] = {
1270362,
},
["Recoger grrgle lima suavecito"] = {
1270363,
},
["Recoger grrgle naranja suavecito"] = {
1270364,
},
["Recoger grrgle cerúleo suavecito"] = {
1270365,
},
["Recoger grrgle azul Alianza suavecito"] = {
1270366,
},
["Recoger grrgle rojo Horda suavecito"] = {
1270367,
},
["Recoger grrgle púrpura suavecito"] = {
1270368,
},
["Recoger grrgle verde suavecito"] = {
1270369,
},
["Recoger grrgle rojo suavecito"] = {
1270370,
},
["Recoger grrgle azul suavecito"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Recoger caldero haranir burbujeante"] = {
1270377,
},
["Recoger cajón de almacenamiento amani"] = {
1270378,
},
["Recoger cajón de mimbre amani"] = {
1270380,
},
["Recoger cesta amani simple"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Recoger cesta amani con cuerda"] = {
1270383,
},
["Recoger canasta de ofrendas amani desgastada"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Recoger botella encorchada de misterio líquido"] = {
1270445,
},
["Traje de múrloc de repuesto"] = {
1270517,
},
["Edredón volador cómodo y suave"] = {
1270520,
},
["Edredón volador cómodo y áspero"] = {
1270521,
},
["Edredón volador cómodo de Bel'ameth"] = {
1270522,
},
["Edredón volador cómodo de Lunargenta"] = {
1270523,
},
["Willie"] = {
1270553,
},
["Protección de naaru"] = {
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
["Recoger baúl de los elfos del Vacío sólido"] = {
1270629,
},
["Desviador rebosante"] = {
1270634,
},
["Conjunto: Atuendo proliferante"] = {
1270653,
},
["Conjunto: Ropa oseorrevestida"] = {
1270664,
},
["Conjunto: Traje de musgo anciano"] = {
1270669,
},
["Conjunto: Armadura de espinas desenfrenada"] = {
1270670,
},
["Arsenal: Armamentos de las Tierraíces"] = {
1270671,
},
["Cloroceronte vivaz"] = {
1270673,
},
["Cloroceronte vívido"] = {
1270675,
},
["Recoger teja de techador del Ventajo"] = {
1270683,
},
["Recoger pila de tejas de techador del Ventajo"] = {
1270684,
},
["Recoger montón de heno pequeño"] = {
1270685,
},
["Recoger grúa de construcción del Ventajo"] = {
1270686,
},
["Recoger yunque amani"] = {
1270720,
},
["Recoger banco de trabajo de maestro de forja amani"] = {
1270721,
1306490,
},
["Abriendo alijo del Corvento"] = {
1270733,
},
["Correa para mascotas sagrada"] = {
1270734,
},
["Recoger forja amani"] = {
1270747,
},
["Recoger cráneo ritual amani con esmeraldas incrustadas"] = {
1270748,
},
["Recoger calavera aojadora cambiatamaño de Griftah"] = {
1270749,
},
["Recoger espejo campestre purificado"] = {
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
["Recoger alfombra de mascota preciada"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Recoger enrejado de madera sólido pequeño"] = {
1270758,
},
["Incrustajoyas radiante"] = {
1270804,
},
["Piedra de hogar de buscapresa"] = {
1270814,
},
["Recoger habitación circular diurna"] = {
1290139,
},
["Detector de sentimientos Mk. 7"] = {
1270879,
},
["Paquete de crestalboradas de aventurero"] = {
1270905,
},
["Cartera venerable de crestalboradas de veterano"] = {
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
["Recoger cofre fúngico"] = {
1271024,
},
["Recoger arca abundante de surcabismos"] = {
1271025,
},
["Recoger tabernáculo crepuscular"] = {
1271026,
},
["Recoger letrero de tienda de alquimista de Midnight"] = {
1271028,
},
["Recoger letrero de tienda de herrero de Midnight"] = {
1271029,
},
["Recoger letrero de tienda de cocinero de Midnight"] = {
1271030,
},
["Recoger letrero de tienda de encantador de Midnight"] = {
1271031,
},
["Recoger letrero de tienda de ingeniero de Midnight"] = {
1271032,
},
["Recoger letrero de tienda de pescador de Midnight"] = {
1271033,
},
["Recoger letrero de tienda de herborista de Midnight"] = {
1271034,
},
["Recoger letrero de tienda de escriba de Midnight"] = {
1271035,
},
["Recoger letrero de tienda de joyero de Midnight"] = {
1271036,
},
["Recoger letrero de tienda de peletero de Midnight"] = {
1271037,
},
["Recoger botín de guardanúcleos"] = {
1271038,
},
["Recoger relicario envuelto en raíces"] = {
1271039,
},
["Cadena cantovacío eterna"] = {
1271211,
},
["Recoger alfombra redonda de Cenarion"] = {
1271214,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador galáctico"] = {
1271215,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador galáctico"] = {
1271216,
},
["Conjunto: Armadura para druidas de Gladiador galáctico"] = {
1271217,
},
["Conjunto: Armadura para evocadores de Gladiador galáctico"] = {
1271218,
},
["Conjunto: Armadura para cazadores de Gladiador galáctico"] = {
1271220,
},
["Recoger tapete de bienvenida"] = {
1271224,
},
["Conjunto: Armadura para magos de Gladiador galáctico"] = {
1271227,
},
["Conjunto: Armadura para monje de Gladiador galáctico"] = {
1271230,
},
["Conjunto: Armadura para paladines de Gladiador galáctico"] = {
1271232,
},
["Conjunto: Armadura para sacerdotes de Gladiador galáctico"] = {
1271235,
},
["Conjunto: Armadura para pícaros de Gladiador galáctico"] = {
1271239,
},
["Conjunto: Armadura para chamanes de Gladiador galáctico"] = {
1271241,
},
["Conjunto: Armadura para brujos de Gladiador galáctico"] = {
1271243,
},
["Conjunto: Armadura para guerreros de Gladiador galáctico"] = {
1271244,
},
["Arsenal: Armas de Gladiador galáctico"] = {
1271245,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador galáctico de élite"] = {
1271246,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador galáctico de élite"] = {
1271247,
},
["Conjunto: Armadura para druidas de Gladiador galáctico de élite"] = {
1271248,
},
["Conjunto: Armadura para evocadores de Gladiador galáctico de élite"] = {
1271249,
},
["Conjunto: Armadura para cazadores de Gladiador galáctico de élite"] = {
1271250,
},
["Conjunto: Armadura para magos de Gladiador galáctico de élite"] = {
1271251,
},
["Conjunto: Armadura para monjes de Gladiador galáctico de élite"] = {
1271252,
},
["Conjunto: Armadura para paladines de Gladiador galáctico de élite"] = {
1271253,
},
["Conjunto: Armadura para sacerdotes de Gladiador galáctico de élite"] = {
1271254,
},
["Conjunto: Armadura para pícaros de Gladiador galáctico de élite"] = {
1271255,
},
["Conjunto: Armadura para chamanes de Gladiador galáctico de élite"] = {
1271256,
},
["Conjunto: Armadura para brujos de Gladiador galáctico de élite"] = {
1271257,
},
["Conjunto: Armadura para guerreros de Gladiador galáctico de élite"] = {
1271258,
},
["Arsenal: Armas de Gladiador galáctico de élite"] = {
1271259,
},
["Recoger cofre kaldorei ancestral"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Recoger letrero de tienda de minero de Midnight"] = {
1271270,
},
["Recoger letrero de tienda de desollador de Midnight"] = {
1271271,
},
["Recoger letrero de tienda de sastre de Midnight"] = {
1271272,
},
["Recoger caja fuerte amani"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Recoger tabla de charcutería de Harandar"] = {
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
["Recoger huevo de fénix bendito"] = {
1271354,
},
["Faro abundante"] = {
1271425,
},
["Recoger mapa de planificación de batalla de Cicatriz Aterradora"] = {
1271486,
},
["Recoger almohada haranir firme"] = {
1271488,
},
["Recoger almohada de cuero haranir mullida"] = {
1271489,
},
["Recoger manta cálida haranir"] = {
1271490,
},
["Recoger fungifalla iridiscente espeluznante"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Recoger jarro de almacenamiento sin'dorei"] = {
1271493,
},
["Recoger taburete de bloque de madera"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Recoger asador para cocinar de sumergidor"] = {
1271496,
},
["Recoger hamaca del bosque de Zul'Aman"] = {
1271497,
},
["Recoger barricada marcada por el Vacío galáctica"] = {
1271498,
},
["Recoger estantería de tres niveles de Zul'Aman"] = {
1271499,
},
["Recoger marco de trofeo amani"] = {
1271500,
},
["Recoger trofeo de animal amani de pared"] = {
1271501,
},
["Recoger soporte de armamento de Zul'Aman"] = {
1271502,
},
["Recoger forja floreciente"] = {
1271503,
},
["Recoger llamado de On'ohia"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Recoger flecha silbante haranir"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Recoger poste de vigilia dorado"] = {
1271509,
},
["Recoger farol de llama santificada"] = {
1271510,
},
["Recoger montículo de musgo de floraluz"] = {
1271512,
},
["Recoger comedero de aves rutaani"] = {
1271515,
},
["Recoger baño de aves rutaani"] = {
1271516,
},
["Recoger posadero de aves rutaani"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Recoger tótem ritual amani"] = {
1271519,
},
["Espirhalcón vil"] = {
1271549,
},
["Recoger techo de Durotar de casita de perro para amigo de cuatro patas"] = {
1271555,
},
["Recoger techo de Canción Eterna de casita de perro para amigo de cuatro patas"] = {
1271556,
},
["Recoger techo de Cañada Umbría de casita de perro para amigo de cuatro patas"] = {
1271558,
},
["Recoger cofre de hielo portátil sólido"] = {
1271559,
},
["Recoger botella alta encorchada de misterio líquido"] = {
1271560,
},
["Recoger botella corta encorchada de misterio líquido"] = {
1271561,
},
["Recoger regalo preservado de Gilneas"] = {
1271562,
},
["Recoger jaula dorada de azulejo"] = {
1271563,
},
["Recoger juego de tablero y aro"] = {
1271564,
},
["Hongorrojo rabiaseta"] = {
1271680,
},
["Vermis de maná desligado"] = {
1271698,
},
["Recoger mesa de comedor amani"] = {
1271716,
},
["Recoger brasero colgante amani"] = {
1271717,
},
["Recoger antorcha de caminante amani"] = {
1271718,
},
["Recoger altar de ritual amani"] = {
1271719,
},
["Recoger quemador de incienso amani"] = {
1271720,
},
["Recoger tambor de guerra amani"] = {
1271721,
},
["Recoger rostro de piedra amani colosal"] = {
1271722,
},
["Recoger brasero vacioluz"] = {
1271723,
},
["Recoger muñeco de entrenamiento del Vacío cósmico"] = {
1271724,
},
["Recoger consola de control domanaar"] = {
1271726,
},
["Recoger cristal de invocación del Vacío cósmico"] = {
1271727,
},
["Recoger barril cósmico"] = {
1271728,
},
["Recoger cajón del Vacío cósmico"] = {
1271730,
},
["Recoger alijo del Vacío cósmico"] = {
1271731,
},
["Recoger orbe gravitacional del Vacío cósmico"] = {
1271732,
},
["Recoger orbe del Vacío cósmico"] = {
1271733,
},
["Recoger orbe de Comandante galáctico"] = {
1271734,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Recoger palanquín laqueado de Kun-Lai"] = {
1271782,
},
["Recoger ídolo tallado de Akil'zon, loa de la victoria"] = {
1271784,
},
["Recoger estandarte cósmico ornamentado"] = {
1271785,
},
["Recoger bañera élfica elegante"] = {
1271786,
},
["Recoger bañera élfica elegante vacía"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Recoger biombo de privacidad pandaren dorado"] = {
1271810,
},
["Razeshi I."] = {
1271843,
},
["Espora de hogar de micomante"] = {
1299014,
},
["Recoger visor del Maestro del ataque 3000"] = {
1271900,
},
["Toque santificado"] = {
1271918,
},
["Recoger tapete naturalmente elegante"] = {
1271935,
},
["Recoger jarrón y flores sencillamente adornados"] = {
1271936,
},
["Victoria dominante"] = {
1271973,
},
["Invocar vendedor de abismo"] = {
1271978,
},
["Vacilín"] = {
1271988,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Recoger buzón de Tótem del Trueno"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Recoger tapiz tejecielo amani"] = {
1272042,
},
["Recoger tapiz de enredadera verde amani"] = {
1272043,
},
["Recoger tapiz de cuero terrestre amani"] = {
1272044,
},
["Recoger antorcha de los elfos del Vacío"] = {
1272045,
},
["Recoger fogata del Vacío cósmico"] = {
1272046,
},
["Recoger tapiz amani azul"] = {
1272047,
},
["Recoger tapiz amani verde"] = {
1272048,
},
["Recoger tapiz amani marrón"] = {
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
["Recoger celda de retención del unido al Vacío"] = {
1272054,
},
["Recoger fauces del Vacío caótico"] = {
1272055,
},
["Recoger cajón de almacenamiento domanaar abierto"] = {
1272056,
},
["Recoger cajón de almacenamiento domanaar atado"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Recoger cristal de tormento del Imperator"] = {
1272060,
},
["Recoger huevo de tritesta voltaico"] = {
1272061,
},
["Recoger motor del ritual de la Hueste Devoradora"] = {
1272063,
},
["Recoger barricada de los elfos del Vacío sólida"] = {
1272087,
},
["Recoger barril de los elfos del Vacío"] = {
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
["Favor de velocidad"] = {
1272148,
1279743,
1279747,
},
["Faltriquera de marga vacioluz de surcabismos"] = {
1272164,
},
["Cría de alascuas"] = {
1272165,
},
["Recoger banco de losa amani"] = {
1272177,
},
["Bandera de victoria galáctica"] = {
1272178,
},
["Recoger expositor de armas de elfos del Vacío"] = {
1272186,
},
["Recoger baúl de los elfos del Vacío sólido abierto"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Recoger bolsón del viajero cósmico"] = {
1272191,
},
["Recoger tienda puntiaguda ren'dorei"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Sosteniendo a Rayito"] = {
1280563,
},
["Exangustiar"] = {
1272270,
},
["Bendición de potencia"] = {
1272321,
},
["Ritual cósmico"] = {
1272307,
},
["Bendición de fanatismo"] = {
1272350,
},
["Recoger puerta de cloacas de Dalaran"] = {
1272373,
},
["Recoger alfombra de escarabajo enrollada"] = {
1272374,
},
["Recoger estandarte listón de aspirante"] = {
1272375,
},
["Recoger estante de pared de Valdrakken"] = {
1272377,
},
["Recoger grrgle verdemar suavecito"] = {
1272391,
},
["Recoger grrgle marrón suavecito"] = {
1272392,
},
["Recoger grrgle rubio suavecito"] = {
1272393,
},
["Recoger grrgle sanguino suavecito"] = {
1272394,
},
["Recoger grrgle chicle suavecito"] = {
1272396,
},
["Recoger grrgle violeta suavecito"] = {
1272397,
},
["Recoger grrgle oliva suavecito"] = {
1272398,
},
["Recoger grrgle ciruela suavecito"] = {
1272399,
},
["Recoger grrgle mandarina suavecito"] = {
1272400,
},
["Recoger grrgle zafiro suavecito"] = {
1272401,
},
["Recoger grrgle trébol suavecito"] = {
1272402,
},
["Recoger grrgle durazno suavecito"] = {
1272403,
},
["Recoger ventana de jardín frondoso"] = {
1272404,
},
["Loriga de ultradonte"] = {
1272460,
},
["Señal de parcela interdimensional"] = {
1272463,
},
["Campana cósmica"] = {
1272482,
},
["Recoger vial sin'dorei esmaltado"] = {
1272499,
},
["Recoger antorcha del Consejo de la Sombra"] = {
1272500,
},
["Recoger engranaje multiusos redimensionable"] = {
1272501,
},
["Recoger dispositivo de defensa hogareño"] = {
1272502,
},
["Recoger bolsa de alga estranguladora"] = {
1272504,
},
["Recoger aplique solar de Dalaran"] = {
1272505,
},
["Recoger muro de trenes de juguete de Jugarreta"] = {
1272506,
},
["Recoger silla de montar de repuesto gilneana"] = {
1272507,
},
["Recoger estandarte de Corazón del Bosque"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Recoger cuna de llama de Zul'Aman"] = {
1272511,
},
["Recoger brasero de tumba embrujado"] = {
1272512,
},
["Recoger maleficio protector amani"] = {
1272513,
},
["Recoger canoa pesquera amani"] = {
1272514,
},
["Recoger remo amani usado"] = {
1272515,
},
["Recoger saco de dormir de los elfos del Vacío"] = {
1272516,
},
["Recoger expositor de curiosidades auspicioso"] = {
1272517,
},
["Recoger escritorio de maestro calígrafo auspicioso"] = {
1272518,
},
["Recoger árbol de la fortuna auspicioso"] = {
1272519,
},
["Recoger farol de carpa dorada auspicioso"] = {
1272520,
},
["Recoger león imperial auspicioso"] = {
1272521,
},
["Brann-O-Visión 3000"] = {
1272576,
},
["Agitador de angustia de Astalor"] = {
1272690,
1272693,
},
["Colgadura de Lunargenta dorada"] = {
1276110,
},
["Pruebas de cazador de florafaunos"] = {
1272785,
},
["Recoger brebaje de alquimista arakkoa"] = {
1272805,
},
["Recoger botella de alquimista arakkoa"] = {
1272806,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["Recoger mesa subterránea decorada"] = {
1272869,
},
["Recoger puesto de regateo de Loamm"] = {
1272870,
},
["Recoger cuenco de Loamm de cerámica"] = {
1272871,
},
["Recoger velas de Zaralek"] = {
1272872,
},
["Recoger arco de Loamm"] = {
1272873,
},
["Recoger frasco olfatopo viscoso"] = {
1272874,
},
["Recoger carreta para caracoles de Zaralek"] = {
1272875,
},
["Recoger incienso con olor fuerte"] = {
1272876,
},
["Recoger mesa subterránea sin decorar"] = {
1272877,
},
["Recoger vasija con ruedas de Loamm"] = {
1272878,
},
["Recoger cubo de maestro fogonero"] = {
1272879,
},
["Florley telúrica"] = {
1272939,
},
["Recoger juego de mesa \"Hol'da\""] = {
1273056,
},
["Guardapelo de lince de la suerte"] = {
1273106,
},
["Conjunto: Vestimentas carmesí de cortesano"] = {
1273109,
},
["Kai"] = {
1273131,
},
["Recoger portal de traslado del consorcio desactivado"] = {
1273136,
},
["Recoger vianda de olfatopos abundante"] = {
1273137,
},
["Recoger soporte de brasero de Zul'Aman"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Mota de sol resplandeciente"] = {
1273357,
},
["Piedra de hogar de guardanúcleos"] = {
1273401,
},
["Recoger estatua de orgullo de los Errantes"] = {
1274824,
},
["Recoger holocruce draenei"] = {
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
["Recoger marquesina amani fortificada"] = {
1275754,
},
["Recoger grrgle tomate suavecito"] = {
1275763,
},
["Recoger grrgle limón suavecito"] = {
1275764,
},
["Recoger grrgle algodón de azúcar suavecito"] = {
1275765,
},
["Recoger grrgle menta suavecito"] = {
1275766,
},
["Recoger grrgle magenta suavecito"] = {
1275767,
},
["Recoger grrgle ocaso suavecito"] = {
1275768,
},
["Recoger grrgle malva suavecito"] = {
1275769,
},
["Recoger grrgle perla suavecito"] = {
1275771,
},
["Recoger grrgle carbón suavecito"] = {
1275773,
},
["Recoger grrgle ónice suavecito"] = {
1275774,
},
["Recoger grrgle brillante suavecito"] = {
1275775,
},
["Recoger grrgle enebro suavecito"] = {
1275776,
},
["Conjunto: Vestimentas veridianas de cortesano"] = {
1275879,
},
["Conjunto: Vestimentas azures de cortesano"] = {
1275881,
},
["Conjunto: Vestimentas umbrías de cortesano"] = {
1275882,
},
["Conjunto: Vestimentas lucientes de cortesano"] = {
1275883,
},
["Conjunto: Prendas carmesí de augurio"] = {
1275884,
},
["Conjunto: Prendas veridianas de augurio"] = {
1275892,
},
["Conjunto: Prendas azures de augurio"] = {
1275893,
},
["Conjunto: Prendas umbrías de augurio"] = {
1275894,
},
["Conjunto: Prendas lucientes de augurio"] = {
1275896,
},
["Yunque de Lunargenta dorado"] = {
1276108,
},
["Colgadura de Lunargenta ornamental"] = {
1276109,
},
["Yunque ren'dorei"] = {
1276111,
},
["Martillo de creador de obras maestras"] = {
1276112,
},
["Recoger tierra margosa"] = {
1276120,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Recoger grrgle albahaca suavecito"] = {
1276128,
},
["Recoger grrgle del Vacío suavecito"] = {
1276129,
},
["Recoger grrgle vil suavecito"] = {
1276130,
},
["Recoger grrgle espectral suavecito"] = {
1276131,
},
["Recoger grrgle esmeralda suavecito"] = {
1276132,
},
["Recoger grrgle metálico suavecito"] = {
1276133,
},
["Recoger grrgle verde glauco suavecito"] = {
1276134,
},
["Recoger grrgle cobalto suavecito"] = {
1276135,
},
["Recoger grrgle verde azulado suavecito"] = {
1276136,
},
["Recoger grrgle ocre suavecito"] = {
1276137,
},
["Recoger escalón de flores de primavera"] = {
1276140,
},
["Recoger biombo de privacidad de flores de primavera"] = {
1276141,
},
["Recoger par de escalones de flores de primavera"] = {
1276142,
},
["Recoger trío de escalones de flores de primavera"] = {
1276143,
},
["Recoger colección de escalones de flores de primavera"] = {
1276144,
},
["Combina las piezas"] = {
1276160,
},
["Princesa Masacre"] = {
1276430,
},
["Recoger estatua de gloria de los Errantes"] = {
1276489,
},
["Recoger mueble de guardado elegante"] = {
1276634,
},
["Recoger palangana élfica elegante"] = {
1276636,
},
["Anu'shalla, Guía de la Sombra"] = {
1276650,
},
["Fibra de agonía viviente"] = {
1276678,
},
["Recoger efigie de magíster de buscapresa"] = {
1276749,
},
["Recoger efigie abalorio de buscapresa"] = {
1276751,
},
["Recoger efigie etérea de buscapresa"] = {
1276753,
},
["Recoger efigie de rompedor de buscapresa"] = {
1276754,
},
["Recoger efigie amani de buscapresa"] = {
1276755,
},
["Recoger efigie rutaani de buscapresa"] = {
1276756,
},
["Recoger efigie de vindicador de buscapresa"] = {
1276757,
},
["Recoger efigie de cónsul de buscapresa"] = {
1276758,
},
["Recoger efigie de verdugo de buscapresa"] = {
1276760,
},
["Recoger efigie de caballero errante de buscapresa"] = {
1276761,
},
["Recoger efigie desdichada de buscapresa"] = {
1276763,
},
["Recoger efigie de orador de espinas de buscapresa"] = {
1276765,
},
["Recoger efigie crepuscular de buscapresa"] = {
1276766,
},
["Recoger busto de magíster de buscapresa"] = {
1276768,
},
["Recoger busto abalorio de buscapresa"] = {
1276769,
},
["Recoger busto etéreo de buscapresa"] = {
1276772,
},
["Recoger busto de rompedor de buscapresa"] = {
1276773,
},
["Recoger busto amani de buscapresa"] = {
1276774,
},
["Recoger busto rutaani de buscapresa"] = {
1276775,
},
["Recoger busto de vindicador de buscapresa"] = {
1276776,
},
["Recoger busto de cónsul de buscapresa"] = {
1276777,
},
["Recoger busto de verdugo de buscapresa"] = {
1276778,
},
["Recoger busto de caballero errante de buscapresa"] = {
1276779,
},
["Recoger busto desdichado de buscapresa"] = {
1276780,
},
["Recoger busto de orador de espinas de buscapresa"] = {
1276783,
},
["Recoger busto crepuscular de buscapresa"] = {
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
["Recoger cama con dosel haranir"] = {
1277171,
},
["Recoger cerca de vid fungálida"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Recoger plinto de buscapresa"] = {
1277174,
},
["Recoger plinto ornamentado de buscapresa"] = {
1277175,
},
["Recoger efigie ren'dorei de buscapresa"] = {
1277176,
},
["Recoger efigie de Errante de buscapresa"] = {
1277177,
},
["Recoger busto ren'dorei de buscapresa"] = {
1277178,
},
["Recoger busto de Errante de buscapresa"] = {
1277179,
},
["Colección de ajedrez de Santuario"] = {
1277191,
},
["Relocalizatrón de Mecalópolis inestable"] = {
1277282,
},
["Combinar página de sonetos"] = {
1277307,
},
["Recoger candelabro de cuenco elevado del Ventajo"] = {
1277392,
},
["Recoger candelabro de cuenco del Ventajo"] = {
1277393,
},
["Recoger candelabro de cuenco colgante del Ventajo"] = {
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
["Recoger trofeo áureo de vencedor de Marcha sobre Quel'Danas"] = {
1277440,
},
["Recoger trofeo resplandeciente de vencedor de la Onirifalla"] = {
1277441,
1278756,
},
["Recoger trofeo áureo de vencedor de la Aguja del Vacío"] = {
1277442,
},
["Recoger chaise-longue con almohadones elegante"] = {
1277650,
},
["[DNT] Looted Boar - Transform CDI"] = {
1277668,
},
["Recoger juego de té de flores de primavera"] = {
1277669,
},
["Recoger mesa de flores de primavera"] = {
1277670,
},
["Recoger mesa fúngica de jardín frondoso"] = {
1277671,
},
["Recoger silla de madera auspiciosa"] = {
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
["Definitivamente no es una roca"] = {
1277697,
},
["Patada a la lata"] = {
1277701,
},
["Roca ambigua"] = {
1277702,
},
["Tesoro de otro"] = {
1277705,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Recoger glorieta de Lunargenta dorada"] = {
1277766,
},
["Recoger cercado de jardín frondoso"] = {
1277810,
},
["Recoger maceta fúngica de jardín frondoso"] = {
1277811,
},
["Recoger pícnic fúngico de jardín frondoso"] = {
1277812,
},
["Recoger farol de flores de primavera"] = {
1277813,
},
["Recoger jardín de la tranquilidad de flores de primavera"] = {
1277814,
},
["Recoger estanque de flores de primavera"] = {
1277815,
},
["Recoger dosel de enrollaalmas"] = {
1277817,
},
["Recoger toldo de piel de serpiente plano"] = {
1277818,
1306508,
},
["Conjunto: Armadura refinada de buscapresa"] = {
1277891,
},
["Conjunto: Armadura delicada de buscapresa"] = {
1277892,
},
["Conjunto: Armadura rústica de buscapresa"] = {
1277893,
},
["Conjunto: Armadura pulida de buscapresa"] = {
1277894,
},
["Recoger faroles de taberna colgantes pequeños"] = {
1277985,
},
["Recoger cúmulo de jardín grande de Bajíos Colmisalobre"] = {
1277986,
},
["Recoger cúmulo de jardín grande de cactus del Ventajo"] = {
1277987,
},
["Recoger cúmulo de jardín grande de flores del Ventajo"] = {
1277988,
},
["Recoger cúmulo de jardín grande de Generosidad de Tótem de Runa"] = {
1277989,
},
["Recoger cúmulo de jardín grande de Tierras Altas Riscoespina"] = {
1277990,
},
["Recoger cúmulo de jardín grande de Bancos Exteriores"] = {
1277991,
},
["Recoger cúmulo de jardín grande de Punto del Fundador"] = {
1277994,
},
["Recoger cúmulo de jardín grande de Cuenca Xilobruma"] = {
1277995,
},
["Recoger cúmulo de jardín grande de Robles Dorados"] = {
1277996,
},
["Recoger cúmulo de jardín grande de Cresta Velopétreo"] = {
1277997,
},
["Recoger esquina de camino de adoquines de granito"] = {
1277998,
},
["Recoger arco de camino de adoquines de granito"] = {
1277999,
},
["Recoger faroles de taberna colgantes"] = {
1278013,
},
["Recoger faroles de taberna colgantes grandes"] = {
1278014,
},
["Recoger altar del shul'ka"] = {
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
["Método de viaje de abundancia de Dundun"] = {
1278093,
},
["Arrojar bocadillos espectrales"] = {
1278220,
},
["Recoger camino largo de adoquines de granito"] = {
1278237,
},
["Recoger camino de adoquines de granito"] = {
1278238,
},
["Recoger trofeo resplandeciente de vencedor de Marcha sobre Quel'Danas"] = {
1278755,
},
["Recoger trofeo resplandeciente de vencedor de la Aguja del Vacío"] = {
1278757,
},
["Conjunto: Vestimentas de sumergidor"] = {
1278883,
},
["Conjunto: Vestiduras abundantes"] = {
1278884,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["Desfile de Lunargenta abundante"] = {
1278895,
},
["Festín floreciente abundante"] = {
1278909,
},
["Mezcla quel'dorei abundante"] = {
1278915,
},
["Celebración de Harandar profusa"] = {
1278929,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Recoger ojo de Acherus"] = {
1278997,
},
["Recoger estante de crisoles votivos"] = {
1278998,
},
["Recoger muñeco de entrenamiento amani"] = {
1278999,
},
["Overol de alquimia thalassiano"] = {
1279123,
},
["Sombrero de chef thalassiano"] = {
1279124,
},
["Capota de encantador thalassiano"] = {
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
["Recoger estufa élfica ornamentada"] = {
1279319,
},
["Centinela petraforjado"] = {
1279352,
},
["Recoger candelabro de llama azul amani"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Recoger mesa cósmica ornamentada"] = {
1279376,
},
["Recoger parrilla de fogata del Ventajo"] = {
1279377,
},
["Recoger fardo de heno de Punto del Fundador"] = {
1279378,
},
["Recoger farol de vela férreo"] = {
1279396,
},
["Alimenta el Vacío"] = {
1279511,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Recoger pozo élfico elegante"] = {
1279661,
},
["Recoger establo de jardín frondoso"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Recoger vela campestre purificada"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Recoger tótem territorial amani"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Recoger saco de dormir abierto de los elfos del Vacío"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Recoger cerca dorada de explorador luminante"] = {
1279674,
},
["Favor de posibilidades"] = {
1279742,
},
["Favor de entereza"] = {
1279744,
},
["Favor de vitalidad"] = {
1279745,
1279748,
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
["Pergamino trol de rueda arcoíris"] = {
1280169,
},
["Recoger espejo élfico purificado"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["Recoger estandarte de los Cinco Albores"] = {
1280311,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Recoger monolito ritual de Ula'tek"] = {
1280314,
},
["Recoger canalizador de erudito de venenos"] = {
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
["Recoger vela kaldorei purificada"] = {
1280494,
},
["Jarra de taberna"] = {
1280595,
},
["Taza simple"] = {
1280627,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Barniz galáctico de Conquistador"] = {
1280759,
},
["Laca galáctica de Conquistador"] = {
1280764,
},
["Recoger manojos de heno sueltos"] = {
1280848,
},
["Cáliz sofisticado"] = {
1280849,
},
["Jarra pesada"] = {
1280850,
},
["Bandeja de bambú"] = {
1280851,
},
["Pan rancio"] = {
1280854,
},
["Queso decorativo"] = {
1280855,
},
["Tomo de historiador"] = {
1280865,
},
["Recoger trofeo argénteo de vencedor de la Onirifalla"] = {
1280916,
},
["Recoger trofeo argénteo del vencedor de Marcha sobre Quel'Danas"] = {
1280917,
},
["Favor de vigor"] = {
1280923,
1280924,
1280925,
},
["Manual de entrenamiento de los Caballeros de sangre"] = {
1280929,
},
["Tratado del escudero de la Mano de Plata"] = {
1280930,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
},
["Jarra imperial"] = {
1280950,
},
["Taza rústica"] = {
1281013,
},
["Cría de aladía"] = {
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
["Jarra pesada para beber"] = {
1281320,
},
["Recoger manojos de heno dispersos"] = {
1281321,
},
["Recoger manojos de heno arrastrados por el viento"] = {
1281322,
},
["Recoger manojos de heno pisoteados"] = {
1281323,
},
["Recoger farol de Punto del Fundador montado"] = {
1281324,
},
["Recoger farol de taberna montado"] = {
1281325,
},
["Receptáculo oxidado"] = {
1281328,
},
["Adorno ilusorio conjurado: Luz floreciente"] = {
1281332,
},
["Adorno ilusorio conjurado: Abrazo de la naturaleza"] = {
1281333,
},
["Adorno ilusorio conjurado: Tocado por el Vacío"] = {
1281334,
},
["Códice interminable de luz floreciente"] = {
1281342,
},
["Códice interminable de gracia de la naturaleza"] = {
1281348,
},
["Códice interminable de toque del Vacío"] = {
1281349,
},
["Recoger códice interminable de luz floreciente"] = {
1281355,
},
["Recoger códice interminable de gracia de la naturaleza"] = {
1281356,
},
["Recoger códice interminable de toque del Vacío"] = {
1281357,
},
["Recoger trofeo argénteo de vencedor de la Aguja del Vacío"] = {
1281392,
},
["Vaso para cócteles"] = {
1281452,
},
["Ataduras de vacioluz"] = {
1281581,
},
["Tabla de quesos"] = {
1281667,
},
["Faro encendido"] = {
1281673,
1281674,
},
["Cenizas de Jan'alai"] = {
1281691,
},
["Dona cocida en exceso"] = {
1281702,
},
["Banco animado"] = {
1282018,
},
["Collar de Blinky"] = {
1282029,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["Destrero de hierro gilneano"] = {
1282268,
},
["Caballo de servicio de viajante de Molino Ámbar"] = {
1282274,
},
["Caballo de servicio de rebelde de Piroleña"] = {
1282275,
},
["Caballo de servicio de partidario de Gilneas"] = {
1282276,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Conjunto: Ropa casual de partidario de Gilneas"] = {
1282420,
},
["Conjunto: Ropa casual de partidario de Piedra Ígnea"] = {
1282421,
},
["Conjunto: Ropa casual de rebelde de Piroleña"] = {
1282424,
},
["Conjunto: Atuendo de viajante de Molino Ámbar"] = {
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
["Recoger farol de estilo Tiffin sin'dorei"] = {
1282449,
},
["Ramandril lomoflor"] = {
1282450,
},
["Ramandril lomodorado"] = {
1282453,
},
["Golpeador de domo sempinúcleo"] = {
1282455,
},
["P.G. x3"] = {
1282456,
},
["Rifle de competidor thalassiano"] = {
1282457,
},
["Abeja destructora"] = {
1282471,
},
["Piedra de balasto"] = {
1282581,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Recoger alfombra de jardín frondoso"] = {
1282788,
},
["Pergamino de reflejo"] = {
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
["Lanzar glándula de voltitripas"] = {
1282990,
},
["Conjunto: Guardia de caminasol azul"] = {
1283002,
},
["Descarga aojadora"] = {
1283079,
},
["Zan"] = {
1283105,
},
["Fragmento de luz quebrada"] = {
1283377,
},
["Reliquia de cripta enigmática"] = {
1283380,
},
["Conjunto: Atuendo de batalla pintado de trotaocasos"] = {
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
["Recoger diván de Manantiales Peñascosos"] = {
1283501,
},
["Bálsamo de plantor"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Conjunto: Atuendo de batalla pintado de librasoles"] = {
1283515,
},
["Conjunto: Atuendo de batalla pintado de cazador del alba"] = {
1283673,
},
["Pergamino de búsqueda"] = {
1283790,
},
["Buscasombras alazoth"] = {
1283837,
},
["Buscaprofundo alazoth"] = {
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
["Conjunto: Tótem de caminasol azul"] = {
1283969,
},
["Conjunto: Tótem de caminasol oscuro"] = {
1283980,
},
["Conjunto: Tótem de caminasol dorado"] = {
1283985,
},
["Conjunto: Tótem de caminasol blanco"] = {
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
["Recoger lámpara brillante élfica purificada"] = {
1284117,
},
["Impregnado por el Vacío"] = {
1284260,
},
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
},
["Arsenal: Armas de destrozadracos"] = {
1284566,
},
["Arsenal: Armas de flor infernal"] = {
1284569,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["Cataclismo cenizo dorado"] = {
1284640,
},
["Lobo de montar transmutado por el sha"] = {
1284679,
},
["Micelio del señor de esporas"] = {
1284696,
},
["Patahollín"] = {
1284800,
},
["Flotaesporas luminoso"] = {
1284973,
},
["Combinar esporadillos deliciosos"] = {
1284976,
},
["Puacaracol puntiagudo"] = {
1284999,
},
["Recoger aguja de ritual devorador"] = {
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
["Recoger estante de \"No se permiten armas\" del cantinero Bob"] = {
1285118,
},
["Anillo florecido de clamaesporas"] = {
1285138,
},
["Cuorespora de Cienagadumbre"] = {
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
["Recoger brote de palmera de Zuldazar"] = {
1285511,
},
["Recoge palmera madura de Zuldazar"] = {
1285512,
},
["Recoge palmera en crecimiento de Zuldazar"] = {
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
["Recoger cesta de picnic auspiciosa"] = {
1285734,
},
["Recoger canasto de comida auspicioso"] = {
1285735,
},
["Cámara pin-o-mática"] = {
1285766,
},
["Recoger olla tapada sin'dorei"] = {
1285829,
},
["Recoger olla abierta sin'dorei"] = {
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
["Recoger tapa de olla sin'dorei"] = {
1285875,
},
["Recoger púa de llamaserpientes"] = {
1285876,
},
["Búho transmutado por el sha"] = {
1285897,
},
["Sorpresa de la caja de botín dorada de Landro"] = {
1286271,
},
["Recoger bolsa colmiampolla cosida"] = {
1286526,
},
["Recoger faltriquera de cuerescamas cosida"] = {
1286527,
},
["Conjunto: Vestiduras escama oscura de Azshara"] = {
1286531,
},
["Conjunto: Vestiduras escama profunda de Azshara"] = {
1286532,
},
["Paquete de niebloemblemas de aventurero"] = {
1286592,
},
["Cartera de niebloemblemas de campeón"] = {
1286602,
},
["Paquete de niebloemblemas de héroe"] = {
1286604,
},
["Faltriquera de niebloemblemas de veterano"] = {
1286605,
},
["Águila maldecida corrompida por el Vacío"] = {
1286606,
},
["Aguilucho marcado por el Vacío"] = {
1286610,
},
["Cartera triunfante de niebloemblemas de campeón"] = {
1286611,
},
["Paquete de celebración de niebloemblemas de héroe"] = {
1286612,
},
["Conjunto glorioso de niebloemblemas míticos"] = {
1286613,
},
["Cartera venerable de niebloemblemas de veterano"] = {
1286614,
},
["Bodoque"] = {
1286634,
},
["Vermizno sobrecargado"] = {
1287339,
},
["Boca de dragón tocado por el Vacío"] = {
1287357,
},
["Lince corrompido por el Vacío"] = {
1287359,
},
["Boca de dragón bañado en el Vacío"] = {
1287374,
},
["Cría tocada por el Vacío"] = {
1287376,
},
["Cachorro de lince tocado por el Vacío"] = {
1287380,
},
["Lazo gancholuz"] = {
1287466,
},
["Pequeño Kruul"] = {
1287493,
},
["Furiostraza"] = {
1287534,
},
["Parásito envenenado"] = {
1287537,
},
["Conjunto: Atuendo ornamentado del sir"] = {
1287542,
},
["Palo de pantano nudoso"] = {
1287583,
},
["Retorcezno cáustico"] = {
1287592,
},
["Deslizador ictérico"] = {
1287593,
},
["Kapara noctipelaje"] = {
1287594,
},
["Comeserpientes brilloso"] = {
1287598,
},
["Croarrana firme"] = {
1287599,
},
["Engendro maldito"] = {
1287600,
},
["Boquilla otoñal"] = {
1287603,
},
["Cría de dracohalcón rescatado"] = {
1287849,
},
["Alevín rompementes imbuido por el Vacío"] = {
1287856,
},
["Desterrar el crepúsculo"] = {
1287974,
},
["Destierro espiritual"] = {
1288068,
},
["Revestimiento de piel de serpiente"] = {
1288335,
1296550,
},
["Capibara retozante"] = {
1288378,
},
["Capi"] = {
1288380,
},
["Cachorro de lince curioso"] = {
1288381,
},
["Conjunto: Tejido de pétalos soleado"] = {
1288433,
},
["Conjunto: Tejido de pétalos escarlata"] = {
1288438,
},
["Conjunto: Tejido de pétalos rosa"] = {
1288441,
},
["Conjunto: Tejido de pétalos azur"] = {
1288444,
},
["Artefacto robado"] = {
1288723,
},
["Recoger obelisco oscuro"] = {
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
["Recoger columpio de jardín sin'dorei"] = {
1288729,
},
["Recoger collar venenojade"] = {
1288742,
},
["Recoger talismán emplumado de Ula'tek"] = {
1288743,
},
["Recoger relicario serpentino abierto"] = {
1288745,
},
["Carnada para aletín"] = {
1288763,
},
["Cebo de plecoaleta"] = {
1288766,
},
["Carne de sondeafondos"] = {
1288768,
},
["Gafas presurizadas"] = {
1288771,
},
["Brasalina"] = {
1288774,
},
["Recoger obelisco crepuscular"] = {
1288843,
},
["Combinar tajavacío galáctico"] = {
1288884,
},
["Matriz del Vacío galáctico"] = {
1288889,
},
["Recoger nidada de Ula'tek"] = {
1288966,
},
["Combinar llave"] = {
1289036,
},
["[DNT] Major Attack Completed Aura"] = {
1289083,
},
["Conjunto: Justiciero honrado"] = {
1289099,
},
["Conjunto: Forajido vigiasangre"] = {
1289100,
},
["Conjunto: Forajido de la Guardia Umbría"] = {
1289101,
},
["Conjunto: Justiciero de las Tierras Inhóspitas"] = {
1289104,
},
["Conjunto: Forajido de medianoche"] = {
1289108,
},
["Recoger huevo de Ula'tek"] = {
1289113,
},
["Recoger nidada de Ula'tek destruida"] = {
1289118,
},
["Don de Ula'tek"] = {
1291581,
},
["Agregar afijo de piedra angular: Guía de Lindormi"] = {
1289155,
},
["Recompensa de guardián de la luz"] = {
1289221,
},
["Resto de Hakkar"] = {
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
["Ícono de Mot'amra"] = {
1289287,
},
["El estridador fantasmal del sir"] = {
1289296,
},
["Título: Voluntario"] = {
1289351,
},
["Título: Civil responsable"] = {
1289357,
},
["Recoger elemento fijo de viviendas: base de casa del árbol de jardín frondoso"] = {
1289358,
},
["Recoger elemento fijo de viviendas: puerta de casa del árbol de jardín frondoso"] = {
1291538,
},
["Recoger elemento fijo de viviendas: techo de casa del árbol de jardín frondoso"] = {
1291539,
},
["Título: El pilar del reino"] = {
1289362,
},
["Título: El filántropo"] = {
1289363,
},
["Título: El imperecedero"] = {
1289364,
},
["Título: Alfa mundial"] = {
1289365,
},
["Título: Top diez jóvenes de Azeroth"] = {
1289367,
},
["Título: Modelo de la era"] = {
1289370,
},
["Título: Gran hermano"] = {
1289371,
},
["Reconocimiento en los sitios de ritual"] = {
1289514,
1292799,
1292800,
},
["Galardones de campo"] = {
1289516,
1298536,
1298537,
},
["Botín de ritual"] = {
1289518,
1289829,
1289830,
1289831,
1289832,
1289833,
},
["Recoger zarcillo venenoso"] = {
1289634,
},
["Recoger barricada heridavil supurante"] = {
1289635,
},
["Jardín"] = {
1289667,
},
["Poción de sanación de Lunargenta concentrada"] = {
1289744,
1295247,
},
["Lustre líquido"] = {
1289745,
1295132,
},
["Panacea atractiva"] = {
1289746,
1295015,
},
["Establecer mapa de piedra angular: Altar de Colmillos"] = {
1289791,
},
["Establecer mapa de piedra angular: El Frontal de la Muerte"] = {
1289792,
},
["Establecer mapa de piedra angular: Arena Rajavacío"] = {
1289793,
},
["Establecer mapa de piedra angular: Guarida de Nalorakk"] = {
1289794,
},
["Establecer mapa de piedra angular: El Valle Enceguecedor"] = {
1289795,
},
["Recoger Escrito de reyes"] = {
1289826,
},
["Lamento de Velen"] = {
1290000,
},
["Cascabel"] = {
1290269,
},
["Recoger olla tauren purificada"] = {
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
["Recoger antorcha de hierro del vigía"] = {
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
["Recoger olla terránea purificada"] = {
1290297,
},
["Recoger casa del árbol de jardín frondoso"] = {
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
["Tapete para siesta"] = {
1290644,
},
["Conjunto: Atuendo de dragón azur de Varian"] = {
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
["Recoger bol glauco auspicioso"] = {
1291006,
},
["Recoger león de piedra auspicioso"] = {
1291007,
},
["Recoger orquestrión de expiación resonante"] = {
1291008,
},
["Recoger trono de almas subyugadas"] = {
1291009,
},
["Recoger jarro de luciérnagas costero"] = {
1291010,
},
["Recoger alfombra de lana cuadrada"] = {
1291011,
},
["Recoger piedra de ritual de Ula'tek"] = {
1291012,
},
["Recoger pira venenosa"] = {
1291013,
},
["Recoger cuerdas lazoveneno"] = {
1291014,
},
["Arnés de cuerda para linces"] = {
1291046,
},
["Recoger montón de madera pequeño"] = {
1291114,
},
["Recoger caja de herramientas de madera vacía"] = {
1291115,
},
["Recoger cuenco de arcafruta de Suramar"] = {
1291116,
},
["Recoger ópalo decorativo de Dornogal pequeño"] = {
1291117,
},
["Recoger ópalo decorativo de Dornogal"] = {
1291118,
},
["Recoger ópalo decorativo de Dornogal grande"] = {
1291119,
},
["Panda primaveral"] = {
1291315,
},
["Polilla de parpadeo solar"] = {
1291367,
},
["Recoger casa de árbol de flores de primavera"] = {
1291534,
},
["Recoger elemento fijo de viviendas: base de casa del árbol de flores de primavera"] = {
1291535,
},
["Recolectar elemento fijo de viviendas: puerta de casa del árbol de flores de primavera"] = {
1291536,
},
["Recoger elemento fijo de viviendas: techo de casa del árbol de flores de primavera"] = {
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
["Prole de hipogrifo transmutada por el sha"] = {
1291667,
},
["Aleación odiosa"] = {
1291682,
},
["Piedra de ritual de caza"] = {
1291683,
1297382,
},
["Ojo de serpiente enrollada"] = {
1291687,
1297384,
},
["Amolito pulido"] = {
1291690,
1296982,
},
["Colmillo adornado"] = {
1291691,
1296870,
},
["Encantar arma: Rito de los hash'ey"] = {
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
["Mirada de gorgona"] = {
1291725,
},
["Recoger escritorio flotante de elfos del Vacío"] = {
1291783,
},
["Recoger papiro rúnico"] = {
1291799,
},
["Recoger tintero del Vacío"] = {
1291804,
},
["Recoger vela de llama del Vacío"] = {
1291871,
},
["Recoger escritorio de escriba de elfos del Vacío"] = {
1291875,
},
["Receptáculo de ritual enrollaalmas"] = {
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
["Recoger colección de velas kóbold"] = {
1292079,
},
["Recoger cristal del Exodar grande"] = {
1292080,
},
["Recoger farol de la Cervecería del Trueno"] = {
1292081,
},
["Cohete pirotécnico X-TREMO de Aguasnegras"] = {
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
["Cohete pirotécnico X-TREMO de Pantoque"] = {
1292344,
},
["Pink Rocket Mount [PH]"] = {
1292345,
},
["Polilla de erupción solar"] = {
1292356,
},
["Conjunto: Municiones de lanzador"] = {
1292477,
},
["[DNT] Template - Studying"] = {
1292586,
},
["Espíritu de Tok'jara"] = {
1292668,
},
["Coraza contraveneno"] = {
1292846,
},
["Invocar alaespíritu"] = {
1292852,
},
["Lluvia de sssacrificio de Ula'tek"] = {
1293322,
},
["Paquete de crestalboradas de héroe ligado a la tropa"] = {
1293136,
},
["Paquete de crestalboradas de campeón ligado a la tropa"] = {
1293139,
1309602,
},
["Paquete de crestalboradas de veterano ligado a la tropa"] = {
1293143,
},
["Murk'atath"] = {
1293301,
},
["Nudo de serpientes retorcidas"] = {
1293304,
},
["Petrocolmillo enrollado"] = {
1293311,
1295491,
},
["Veneno potenciador"] = {
1293316,
},
["Estandarte de guerra amani andrajoso"] = {
1293326,
1295725,
},
["Xal'iebre"] = {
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
["Agua de limpieza de Shaja"] = {
1293937,
},
["Caja de botín de sha"] = {
1294060,
},
["Resguardo de veneno"] = {
1294093,
},
["Vástago de El Nexo"] = {
1294114,
},
["Quelípedo cantaespín"] = {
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
["Rata peloescarcha"] = {
1294132,
},
["Remolino diminuto"] = {
1294133,
},
["Ojo arcano"] = {
1294137,
},
["Cangrejo emperador"] = {
1294141,
},
["Cachorro de Kun-Lai"] = {
1294162,
},
["Elíxir de sobriedad"] = {
1294170,
},
["Chispa de mareas"] = {
1294209,
},
["Mota de omnindagación"] = {
1294322,
},
["Injerto medular quiral"] = {
1294323,
},
["Óculo del buscador de pulsos"] = {
1294326,
},
["Silbato de hueso de ofidio"] = {
1296883,
1306743,
},
["Veneno desgarraespíritus"] = {
1297051,
1297145,
},
["Efigie de fiel de Ula'Tek"] = {
1294329,
},
["Transfusión toxífera"] = {
1294333,
},
["Recoger santuario de Akil'zon, loa de la victoria"] = {
1294349,
},
["Recoger plinto decorativo amani"] = {
1294364,
},
["Recoger marcador de camino amani"] = {
1294367,
},
["Recoger alfombra de trol de bosque tejida"] = {
1294369,
},
["Recoger tablilla de romance tórrido"] = {
1294371,
},
["Recoger puntal de construcción amani"] = {
1294373,
},
["Recoger cerca de trol de bosque"] = {
1294375,
},
["Recoger poste de cerca de trol de bosque"] = {
1294378,
},
["Recoger ponchera de médico brujo"] = {
1294388,
},
["Recoger santuario de Nalorakk, loa de la guerra"] = {
1294396,
},
["Recoger santuario de Jan'alai, loa del fuego"] = {
1294400,
},
["Recoger santuario de Halazzi, loa de la caza"] = {
1294403,
},
["Tallador estelar del vaciomante"] = {
1294648,
},
["Mecarmazón forjabisal"] = {
1294663,
},
["Recoger habitación de la sala de exhibición de Lunargenta"] = {
1294698,
},
["Recoger habitación de la sala de estudio pequeño de Lunargenta"] = {
1294699,
},
["Recoger habitación de la armería de Lunargenta"] = {
1294700,
},
["Recoger habitación de la sala de estudio amplio de Lunargenta"] = {
1294701,
},
["Recoger habitación del gran salón de Ventormenta"] = {
1294702,
},
["Recoger habitación de la sala de exhibición de Ventormenta"] = {
1294704,
},
["Recoger habitación de la armería de Ventormenta"] = {
1294705,
},
["Recoger habitación de la sala de reuniones de Bel'ameth"] = {
1294706,
},
["Recoger habitación de la sala del teatro de Bel'ameth"] = {
1294707,
},
["Recoger habitación de la sala del templo de Bel'ameth"] = {
1294708,
},
["Recoger habitación acogedora de Bel'ameth"] = {
1294709,
},
["Recoger habitación de la sala del consejo de Orgrimmar"] = {
1294712,
},
["Recoger habitación del teatro de Orgrimmar"] = {
1294713,
},
["Recoger habitación de la sala del foso de piedra de Orgrimmar"] = {
1294715,
},
["Recoger habitación de la sala de exhibición de Orgrimmar"] = {
1294717,
},
["Viento implacable del rey"] = {
1294744,
1295275,
},
["Maldición de la herida"] = {
1294746,
1294747,
},
["Águila ratonera de Tierras Inhóspitas"] = {
1294767,
},
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
},
["Erradicador de infestación de Ruma"] = {
1294901,
},
["Piedra marina de clamaolas"] = {
1295058,
},
["Recoger Prestigioso orbe de Azeroth"] = {
1295137,
},
["Recoger Orgullo de la Horda enmarcado"] = {
1295142,
},
["Recoger Orgullo de la Alianza enmarcado"] = {
1295145,
},
["Vial vil de veneno volátil"] = {
1295179,
},
["Recoger reposera costera"] = {
1295210,
},
["Colmillo de malicia umbría"] = {
1295219,
},
["Venda etérea"] = {
1295239,
},
["Vapor inyectado con escarcha"] = {
1295333,
},
["Vapor del Hambriento del Vacío"] = {
1295336,
},
["Vapor de esporas fúngicas"] = {
1295335,
},
["Vapor rompeataduras"] = {
1295332,
},
["Recoger árbol frondoso tiki costero"] = {
1295280,
},
["Recoger fuente en cascada costera"] = {
1295282,
},
["Recoger portilla de las profundidades costera"] = {
1295284,
},
["Proyector de barrera de maná"] = {
1295337,
},
["Amplificador de ola de choque"] = {
1295338,
},
["Caparazón protector de contramaestre"] = {
1295323,
1295328,
},
["Enjambre de atiborradores torrencial"] = {
1295423,
},
["Estrella de mar dorada"] = {
1295425,
},
["Transmisión Mk XII"] = {
1295443,
},
["Sangre vil resiliente"] = {
1295445,
},
["Aguijón de kláxido escarchado"] = {
1295447,
},
["Revestimiento de fango"] = {
1295513,
},
["Recoge parrilla de carbón costera"] = {
1295514,
},
["Recoger puesto de mercado tiki costero"] = {
1295516,
},
["Recoger silla acolchada costera"] = {
1295518,
},
["Recoger farol colgante costero"] = {
1295520,
},
["Recoger sombrilla de paja costera"] = {
1295522,
},
["Recoger tabla de surf pintada costera"] = {
1295524,
},
["Recoger tótem tiki múrloc costero"] = {
1295526,
},
["Cornucopia amani"] = {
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
["Perla de júbilo"] = {
1295623,
},
["Ídolo del nexo aullante"] = {
1295643,
},
["Hundidor aqir"] = {
1295644,
},
["Alatracador aqir"] = {
1295663,
},
["Antídoto preternatural"] = {
1295775,
},
["Congregación de los loa"] = {
1295776,
1296433,
},
["Festín del conocimiento"] = {
1295777,
1296434,
},
["Chuletas al veneno"] = {
1295783,
},
["Glándula de fluido infinito de Vexhul"] = {
1295832,
1295833,
},
["Recoger glorieta tiki costera"] = {
1295867,
},
["Recoger fogón costero"] = {
1295878,
},
["Ídolo condenatorio de señor aojador"] = {
1295884,
},
["Condena del señor aojador"] = {
1295885,
},
["Multiresguardo de Tokka"] = {
1295922,
},
["Elemental de ponzoña"] = {
1295938,
},
["Maldición de los aqir"] = {
1296034,
},
["Ilusión: Espiral venenosa"] = {
1296158,
},
["Libro de cuentos vinculasombras"] = {
1296315,
},
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["Plato de pez globo"] = {
1296418,
},
["Brochetas agridulces"] = {
1296419,
},
["Salpicadura venenosa artificial"] = {
1296429,
},
["Banco de trabajo de maestro de forja amani"] = {
1296495,
},
["Lanza decorativa de maestro de forja amani"] = {
1296496,
},
["Estante de maestro de forja amani"] = {
1296497,
},
["Máscara de maleficio aguda"] = {
1296498,
},
["Máscara tiki furiosa"] = {
1296499,
},
["Pez de pozo del Vacío encantado"] = {
1296500,
},
["Disparo de anzuelo enrollado amani"] = {
1296501,
},
["Barco dentro de una botella Valiente"] = {
1296502,
},
["Farol de campo de eterlumo"] = {
1296503,
},
["Abalorio de felino feroz"] = {
1296504,
},
["Mural \"Mirada maldita de Ula'tek\""] = {
1296505,
},
["Tablilla amani cincelada"] = {
1296506,
},
["Toldo de piel de serpiente plano"] = {
1296509,
},
["Exhibidor de piel de serpiente estirada"] = {
1296510,
},
["Ballena embalsamada"] = {
1296511,
},
["Saco de dormir de la Daga Crepuscular"] = {
1296512,
},
["Saco con bandolera tortollano"] = {
1296514,
},
["Recoger Melotrón 6000"] = {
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
["Ritmo inquebrantable"] = {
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
["Hunter Survival 12.1 Class Set 4pc"] = {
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
["Jabalí floraluz despiadado"] = {
1296670,
1296672,
},
["Jinete de mechabruja otoñal"] = {
1296724,
},
["Caminamuerte cerúleo"] = {
1296731,
},
["Mutilador de luximadera afilado"] = {
1296732,
},
["Traje de meca amatista"] = {
1296734,
},
["Tanque triturador apuesta segura"] = {
1296756,
},
["Tanque triturador renta garantizada"] = {
1296758,
},
["Tanque triturador buen rendimiento"] = {
1296759,
},
["Tanque triturador especulador"] = {
1296760,
},
["Canalizador de luximadera pulido"] = {
1296874,
},
["Jinete de mechabruja musgosa"] = {
1296985,
},
["Jinete de mechabruja de luz lunar"] = {
1296986,
},
["Jinete de mechabruja escarlata"] = {
1296987,
},
["Jinete de mechabruja ruborizada"] = {
1296988,
},
["Jinete de mechabruja carmín"] = {
1296989,
},
["Recoger aplique de enrollaalmas"] = {
1297066,
},
["Recoger caldero de Ula'tek"] = {
1297069,
},
["Retorcezno corrosivo"] = {
1297094,
},
["Venolmillo volátil"] = {
1297098,
},
["Serpiente venenosa (púrpura)"] = {
1297216,
},
["Venolmillo cáustico"] = {
1297217,
},
["Venolmillo carmesí"] = {
1297220,
},
["Serpiente venenosa (blanca)"] = {
1297223,
},
["Venolmillo aurífero"] = {
1297224,
},
["Trituraalmas apófico"] = {
1297404,
},
["Benigno del cielo primitivo"] = {
1297405,
},
["Atracador malefillama"] = {
1297407,
},
["Furia de cazapresa"] = {
1297408,
},
["Gélidus Máximus"] = {
1297417,
},
["Silento"] = {
1297418,
},
["Atiborrador torturado"] = {
1297427,
},
["R0CKY"] = {
1297523,
1297585,
},
["P0LV0R13NTO"] = {
1297638,
},
["G-00"] = {
1297647,
},
["Peridoto amani opalescente"] = {
1297679,
},
["Lapislázuli amani penetrante"] = {
1297680,
},
["Granate amani furioso"] = {
1297681,
},
["Guarda prisma de cazapresa"] = {
1297702,
},
["Rompegrietas de cazapresa"] = {
1297704,
},
["Incrustajoyas miasmático"] = {
1309820,
},
["Corazón voraz de Ula'tek"] = {
1297760,
1297761,
},
["Caldero de Hiel de corazón viviente"] = {
1297808,
},
["Fuente de ira venenosa"] = {
1297908,
1297911,
},
["Recoger piña ardiente de Zul'Aman"] = {
1298012,
},
["Recoger brote de palmera de pantano de Zul'Aman"] = {
1298014,
},
["Recoger pangorraíz reptadora de Zul'Aman"] = {
1298016,
},
["Zatha'tek, Aliento de corrupción"] = {
1298023,
},
["Recoger nidada nutrida de huevos de linaje"] = {
1298034,
},
["Recoger grupo de huevos de linaje nutridos"] = {
1298036,
},
["Recoger huevos de linaje nutridos"] = {
1298038,
},
["Recoger nidada inerte de huevos de linaje"] = {
1298040,
},
["Recoger huevo de linaje inerte"] = {
1298042,
},
["Recoger grupo de huevos de linaje inertes"] = {
1298048,
},
["Invocar Abism-O-bot 8002"] = {
1298054,
},
["Jan'thrazet, el Colmillo Espiritual"] = {
1298085,
},
["Victoria corrosiva"] = {
1298433,
},
["Roc pintado del Festival del Sol"] = {
1298439,
},
["Conjunto: Tótems de llamas del Festival del Sol"] = {
1298441,
},
["Recoger simulación del Omnium Caminante del Sol"] = {
1298527,
},
["Botines raros"] = {
1298538,
1298540,
1298542,
},
["Objetos saqueados"] = {
1298543,
},
["Emético de Dezi"] = {
1298659,
},
["Trituraalmas corroído"] = {
1298808,
},
["[DNT] Delete Item"] = {
1298918,
},
["Base de trofeos de cazapresa"] = {
1299034,
},
["Recoger a Pepe"] = {
1299046,
},
["Venolmillo vibrante"] = {
1299089,
},
["Recoger habitación de la granja de Páramos de Poniente otoñal"] = {
1299150,
},
["Recoger habitación de la granja de Páramos de Poniente primaveral"] = {
1299151,
},
["¡Mata por mí!"] = {
1299193,
},
["Venenek'zali"] = {
1299255,
},
["Recoger habitación de la cocina de Ventormenta"] = {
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
["Recoger antorcha de rotación de Griftah"] = {
1299420,
},
["Recoger plataforma de transporte veloluz"] = {
1299424,
},
["Recoger estandarte de guerra de soldado luminante"] = {
1299426,
},
["Recoger barricada dorada de defensor luminante"] = {
1299429,
},
["Arsenal: Armamentos templeluz"] = {
1299505,
},
["Faro de hoguera veloluz"] = {
1299513,
},
["Faro de regreso veloluz"] = {
1299515,
1299516,
1299517,
},
["Lector de runas veloluz"] = {
1299518,
},
["Matriz de adivinación de tecnomante"] = {
1299519,
},
["Recoger consola de los templeluz de gran artificiero"] = {
1299662,
},
["Recoger rompedor de asedio templeluz sin energía"] = {
1299665,
},
["Recoger vela de adoración amani"] = {
1299718,
},
["Recoger velas de ritual amani"] = {
1299720,
},
["Ilusión: Flor de sol de verano"] = {
1299923,
},
["Colmicielo de topacio"] = {
1299961,
},
["Colmicielo de lomo violeta"] = {
1299963,
},
["Colmicielo esmeralda"] = {
1299965,
},
["Alcohol sin alcohol"] = {
1300021,
},
["Recoger barricada maruukai ancha"] = {
1300051,
},
["Pergamino de Aliento profundo"] = {
1300058,
},
["Pergamino del pez vela"] = {
1300069,
},
["Recoger barricada maruukai"] = {
1300266,
},
["Recoger barricada maruukai estrecha"] = {
1300268,
},
["Recoger pelota favorita de bakar"] = {
1300270,
},
["Recoger mesa de madera maruukai"] = {
1300272,
},
["Recoger mesa de festín maruukai"] = {
1300274,
},
["Recoger estufa de chef maruukai"] = {
1300277,
},
["Recoger alfombra para siestas de bakar"] = {
1300279,
},
["Recoger alfombra de khanam ornamentada"] = {
1300281,
},
["Recoger alfombra de khanam ornamentada grande"] = {
1300283,
},
["Recoger cesta de almacenamiento maruukai"] = {
1300285,
},
["Recoger cesta de almacenamiento maruukai abierta"] = {
1300287,
},
["Recoger aperitivo de bakar"] = {
1300289,
},
["Recoger cena de bakar"] = {
1300291,
},
["Recoger bandeja de agua y comida para mascotas"] = {
1300293,
},
["Pergamino de recuerdo salado"] = {
1300536,
1300538,
1300540,
},
["La nidada retorcida"] = {
1300776,
},
["Volutador venenoso"] = {
1300777,
},
["Horror enrollado índigo"] = {
1300778,
},
["Contortio rubí"] = {
1300779,
},
["Conjunto: Atuendo del fénix albafuego"] = {
1300978,
},
["Obtener percha del fénix albafuego"] = {
1300983,
},
["Aliento de la peste"] = {
1301070,
},
["Aliento de la ruina"] = {
1301074,
},
["Conjunto: Vestimentas de elegido de Jan'alai"] = {
1301099,
},
["Conjunto: Equipo de batalla de elegido de Halazzi"] = {
1301100,
},
["Conjunto: Malla de anillas de elegido de Akil'zon"] = {
1301101,
},
["Conjunto: Placa de guerra de elegido de Nalorakk"] = {
1301102,
},
["Arsenal: Armamentos de los loa"] = {
1301243,
},
["Enjambrista corrupto"] = {
1301331,
},
["Alatajo aqir"] = {
1301393,
},
["Ídolo de Ula'tek"] = {
1301489,
},
["Recoger nido de pájaros acogedor"] = {
1301617,
},
["Recoger incubadora de dracohalcón de Lunargenta"] = {
1301691,
},
["Recoger jaula de mascota de Páramos de Poniente"] = {
1301698,
},
["Recoger jaula de mascota del Cruce"] = {
1301700,
},
["Recoger jaula de mascota rudimentaria"] = {
1301704,
},
["Recoger acuario de mascotas de Breanni"] = {
1301723,
},
["Recoger nenúfar de floraluz acogedor"] = {
1301725,
},
["Recoger plinto de acompañante leal"] = {
1301730,
},
["Cenizas umbrías"] = {
1301775,
},
["Alazarza impaciente"] = {
1301817,
},
["Aprender libro"] = {
1301850,
},
["Familiar encantador"] = {
1301935,
},
["Recoger urna de cuerescamas envuelta"] = {
1301939,
},
["Recoger urna heridavil rota"] = {
1301942,
},
["Recoger urna colmiampolla encantada"] = {
1301944,
},
["Recoger expositor de armas heridavil"] = {
1302004,
},
["Familiar de archimago"] = {
1302008,
},
["Gatiramas"] = {
1302084,
},
["Gati'Thuzad"] = {
1302088,
},
["Miaukahen"] = {
1302094,
},
["Gatubisath"] = {
1302095,
},
["Recoger relicario serpentino sellado"] = {
1302103,
},
["Vela de maleficio"] = {
1302216,
},
["Bálsamo de moscas"] = {
1302221,
},
["Moco virulento"] = {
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
["Recoger tienda tortollana tradicional"] = {
1302899,
},
["Recoger tubo de pergamino tortollano antiguo"] = {
1302901,
},
["Recoger letrero tortollano azul"] = {
1302903,
},
["Recoger montón de algas amarillentas"] = {
1302905,
},
["Recoger expositor de pesca rústico"] = {
1302907,
},
["Recoger algas amarillentas colgantes"] = {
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
["Máscara amani ancestral"] = {
1303320,
},
["Recoger espada de juguete de Arathor"] = {
1303363,
},
["Recoger velas colgantes de kóbold"] = {
1303370,
},
["Cornucopia amani abundante"] = {
1303407,
},
["Congregación de los loa abundante"] = {
1303408,
},
["Festín del conocimiento abundante"] = {
1303409,
},
["Muda de piel"] = {
1303586,
},
["Conjunto: Armadura pulida de cazapresa"] = {
1303606,
},
["Conjunto: Armadura rústica de cazapresa"] = {
1303607,
},
["Conjunto: Armadura delicada de cazapresa"] = {
1303608,
},
["Conjunto: Armadura refinada de cazapresa"] = {
1303609,
},
["Recoger tapa de cajón de Lunargenta sólido"] = {
1303636,
},
["Recoger candelabro sin'dorei misterioso"] = {
1303639,
},
["Recoger brújula de Lunargenta dorada"] = {
1303642,
},
["Recoger cajón de Lunargenta sólido"] = {
1303645,
},
["Recoger jarro sin'dorei tallado en piedra"] = {
1303654,
},
["Recoger cartera sin'dorei adornada"] = {
1303657,
},
["Recoger escudo decorativo de caballero de sangre"] = {
1303660,
},
["Recoger trampa de red con ganchos"] = {
1303663,
},
["Pez de tres ojos"] = {
1303722,
},
["Patito de relojería clásico"] = {
1304105,
},
["Patito de relojería acuático"] = {
1304106,
},
["Arsenal: Armamentos perdidos de buscapresa"] = {
1304280,
},
["Recoger ataúd de asistente real"] = {
1304312,
},
["Arsenal: Armamentos perdidos de cazapresa"] = {
1304394,
},
["Cebo de colmimarchito"] = {
1304469,
},
["Remanente enrollaalmas"] = {
1304581,
},
["Perla cerúlea"] = {
1304657,
},
["Perla pecaminosa"] = {
1304663,
},
["Perla ámbar"] = {
1304665,
},
["Perla atada a la maldición"] = {
1304667,
},
["Perla contagiada"] = {
1304670,
},
["Retícula corrosiva"] = {
1304693,
},
["Recoger efigie escamada de cazapresa"] = {
1304700,
},
["Recoger efigie colmilluda de cazapresa"] = {
1304706,
},
["Recoger busto colmilludo de cazapresa"] = {
1304708,
},
["Recoger efigie de terror de cazapresa"] = {
1304711,
},
["Recoger busto escamado de cazapresa"] = {
1304713,
},
["Recoger busto de terror de cazapresa"] = {
1304715,
},
["Baratija espeluznante"] = {
1304752,
},
["Invocar pez de tres ojos"] = {
1304786,
},
["Broche de estrella de oro"] = {
1305146,
},
["R0CKY para llevar"] = {
1305148,
},
["Multirresguardo de Tokka"] = {
1305149,
},
["Bendición enrollada"] = {
1305166,
},
["Prof Gear Venom Bonus (DNT)"] = {
1305168,
},
["Malefiscama pálido"] = {
1305199,
},
["Imitahojas crestado de brasas"] = {
1305204,
},
["Imitahojas crestado aguamarina"] = {
1305206,
},
["Imitahojas crestado verde"] = {
1305207,
},
["Imitahojas crestado violeta"] = {
1305209,
},
["Conjunto: Atuendo de asesino de Ravenholdt"] = {
1305221,
},
["Conjunto: Atuendo de asesino de sombraespinosa"] = {
1305229,
},
["Conjunto: Atuendo de asesino colmillo de sangre"] = {
1305231,
},
["Conjunto: Atuendo de asesino de luz lunar"] = {
1305232,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador venenoso de élite"] = {
1305235,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador venenoso de élite"] = {
1305236,
},
["Conjunto: Armadura para druidas de Gladiador venenoso de élite"] = {
1305237,
},
["Conjunto: Armadura para evocadores de Gladiador venenoso de élite"] = {
1305238,
},
["Conjunto: Armadura para cazadores de Gladiador venenoso de élite"] = {
1305239,
},
["Conjunto: Armadura para magos de Gladiador venenoso de élite"] = {
1305240,
},
["Conjunto: Armadura para monjes de Gladiador venenoso de élite"] = {
1305241,
},
["Conjunto: Armadura para paladines de Gladiador venenoso de élite"] = {
1305242,
},
["Conjunto: Armadura para sacerdotes de Gladiador venenoso de élite"] = {
1305243,
},
["Conjunto: Armadura para pícaros de Gladiador venenoso de élite"] = {
1305244,
},
["Conjunto: Armadura para chamanes de Gladiador venenoso de élite"] = {
1305245,
},
["Conjunto: Armadura para brujos de Gladiador venenoso de élite"] = {
1305246,
},
["Conjunto: Armadura para guerreros de Gladiador venenoso de élite"] = {
1305247,
},
["Arsenal: Armas de Gladiador venenoso de élite"] = {
1305248,
},
["Conjunto: Armadura de tela de Hostigador venenoso"] = {
1305249,
},
["Conjunto: Armadura de cuero de Hostigador venenoso"] = {
1305250,
},
["Conjunto: Armadura de malla de Hostigador venenoso"] = {
1305251,
},
["Conjunto: Armadura de placas de Hostigador venenoso"] = {
1305252,
},
["Arsenal: Armas de Aspirante venenoso"] = {
1305253,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador venenoso"] = {
1305254,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador venenoso"] = {
1305255,
},
["Conjunto: Armadura para druidas de Gladiador venenoso"] = {
1305256,
},
["Conjunto: Armadura para evocadores de Gladiador venenoso"] = {
1305257,
},
["Conjunto: Armadura para cazadores de Gladiador venenoso"] = {
1305258,
},
["Conjunto: Armadura para magos de Gladiador venenoso"] = {
1305259,
},
["Conjunto: Armadura para monjes de Gladiador venenoso"] = {
1305260,
},
["Conjunto: Armadura para paladines de Gladiador venenoso"] = {
1305261,
},
["Conjunto: Armadura para sacerdotes de Gladiador venenoso"] = {
1305262,
},
["Conjunto: Armadura para pícaros de Gladiador venenoso"] = {
1305263,
},
["Conjunto: Armadura para chamanes de Gladiador venenoso"] = {
1305264,
},
["Conjunto: Armadura para brujos de Gladiador venenoso"] = {
1305265,
},
["Conjunto: Armadura para guerreros de Gladiador venenoso"] = {
1305266,
},
["Arsenal: Armas de Gladiador venenoso"] = {
1305267,
},
["Arsenal: Armas de Belicista venenoso"] = {
1305272,
},
["Brincarín"] = {
1305392,
},
["Recoger brasero crepuscular"] = {
1305401,
},
["Recoger farol colgante del Trueno"] = {
1305414,
},
["Recoger jarra dracthyr purificada"] = {
1305431,
},
["Recoger taza goblin purificada"] = {
1305436,
},
["Grrloc gigante"] = {
1305612,
},
["Colección: Máscara mogu"] = {
1305708,
},
["Colección: Máscara de bruja"] = {
1305719,
},
["Colección: Máscara tol'vir"] = {
1305740,
},
["Colección: Máscara de abominación"] = {
1305743,
},
["Colección: Máscara de sha"] = {
1305746,
},
["Colección: Máscara de antárbol"] = {
1305747,
},
["Conjunto: Panoplia de surcapiras"] = {
1305755,
},
["Conjunto: Arnés de acechanieblas"] = {
1305756,
},
["Conjunto: Equipo de batalla de montavendavales"] = {
1305757,
},
["Conjunto: Placa de guerra de portajuramentos"] = {
1305758,
},
["Arsenal: Armas amani"] = {
1305759,
},
["Resguardo del Desenrollado"] = {
1305830,
1305837,
1305838,
},
["Recoger criadero de huevos siseantes"] = {
1305879,
},
["Recuerdo olvidado"] = {
1305951,
},
["Conjunto: Conjunto de mechabruja invernal"] = {
1305953,
},
["Conjunto: Conjunto de mechabruja musgosa"] = {
1306002,
},
["Recoger símbolo de Halazzi, loa de la caza"] = {
1306005,
},
["Conjunto: Conjunto de mechabruja de luz lunar"] = {
1306009,
},
["Conjunto: Conjunto de mechabruja escarlata"] = {
1306013,
},
["Conjunto: Conjunto de mechabruja otoñal"] = {
1306025,
},
["Recoger asteroideo apretado"] = {
1306027,
},
["Recoger vela de ritual de enrollaalmas"] = {
1306029,
},
["Recoger buzón de expedicionarios perdidos"] = {
1306032,
},
["Recoger fuente con colmillos venenosos"] = {
1306036,
},
["Recoger trofeo áureo del Abismo Venenoso"] = {
1306039,
},
["Recoger trofeo argénteo del Abismo Venenoso"] = {
1306041,
},
["Recoger trofeo resplandeciente del Abismo Venenoso"] = {
1306043,
},
["Recoger pilar de la Isla Serpenteante"] = {
1306045,
},
["Conjunto: Conjunto de mechabruja ruborizada"] = {
1306050,
},
["Reptocolmillo"] = {
1306197,
},
["Recoger pilar del altar colmilludo"] = {
1306276,
},
["Conjunto: Vestiduras de dracohalcón toximaldito"] = {
1306321,
},
["Conjunto: Atuendo de lince toximaldito"] = {
1306354,
},
["Conjunto: Escamas de águila toximaldita"] = {
1306355,
},
["Conjunto: Guardia de oso toximaldito"] = {
1306358,
},
["Recoger pergamino tortollano perdido"] = {
1306457,
},
["Recoger pino de Zul'Aman"] = {
1306493,
},
["Recoger estante de maestro de forja amani"] = {
1306559,
},
["Recoger disparo de anzuelo enrollado amani"] = {
1306566,
},
["Recoger farol de campo de eterlumo"] = {
1306570,
},
["Recoger lapislázuli amani penetrante"] = {
1306574,
},
["Recoger mural amani grabado"] = {
1306505,
},
["Recoger tablilla amani tallada"] = {
1306506,
1309662,
},
["Recoger granate amani furioso"] = {
1306507,
1309668,
},
["Recoger exhibidor de piel de serpiente estirada"] = {
1306587,
},
["Recoger ballena embalsamada"] = {
1306589,
},
["Recoger ropa de cama enrollada"] = {
1306511,
},
["Recoger saco con bandolera tortollano"] = {
1306595,
},
["Recoger lanza decorativa de maestro de forja amani"] = {
1306554,
},
["Recoger salpicadura venenosa artificial"] = {
1306557,
},
["Recoger máscara de maleficio aguda"] = {
1306561,
},
["Recoger pez de pozo del Vacío encantado"] = {
1306564,
},
["Recoger barco dentro de una botella Valiente"] = {
1306568,
},
["Recoger saco de dormir de la Daga Crepuscular"] = {
1306591,
},
["Recoger peridoto amani opalescente"] = {
1306598,
},
["Arsenal: Armas toximalditas"] = {
1306601,
},
["Ula'took"] = {
1306694,
},
["Tintura de viajero tortollano"] = {
1306702,
},
["Cofre de viajero tortollano"] = {
1306703,
},
["Fuego de cocina compacto"] = {
1306704,
},
["Olla caliente de medio caparazón"] = {
1306705,
},
["Recuerdos antiguos del mar"] = {
1306706,
},
["Baratija de vidrio marino"] = {
1306707,
},
["Farol de vidrio marino"] = {
1306708,
},
["Expositor tortollano vacío"] = {
1306709,
},
["Expositor tortollano de boticario"] = {
1306710,
},
["Expositor tortollano de mampostero"] = {
1306711,
},
["Expositor tortollano de coleccionista"] = {
1306712,
},
["Saco de cuero de foca"] = {
1306713,
},
["Cartera de cuero de foca"] = {
1306714,
},
["Carpa de lona tortollana"] = {
1306715,
},
["Combinar fragmentos de máscara trol maléfica"] = {
1306733,
},
["Recoger mural \"Invocación de Ula'tek\""] = {
1306738,
},
["Recoger taza de té k'areshi"] = {
1306767,
},
["Recoger cáliz de roca draenei"] = {
1306771,
},
["Recoger mural \"Ira de la encadenada\""] = {
1306832,
},
["Recoger mural \"El hambre despierta\""] = {
1306839,
},
["Poción de retorno venenoso"] = {
1307435,
},
["Establecer campamento de Lunargenta"] = {
1306929,
},
["Recuerda el pasado de Lunargenta"] = {
1306938,
},
["Estandarte ilustre de campeón venenoso"] = {
1306978,
},
["Recoger calavera de enrollaalmas"] = {
1307311,
},
["Recoger mandíbula de enrollaalmas"] = {
1307313,
},
["Recoger altar de corrosión"] = {
1307326,
},
["Claqui"] = {
1307328,
},
["Piedra de veneno insidioso"] = {
1307442,
},
["Campana emplumada"] = {
1307581,
1307582,
},
["Recoger trofeo de cazador de aqir"] = {
1307620,
},
["Purificador latente"] = {
1307640,
1307641,
},
["Funda para hacha afilada"] = {
1307781,
},
["Animada"] = {
1307843,
},
["Recoger baldosa de madera pequeña"] = {
1307851,
},
["Recoger baldosa de madera grande"] = {
1307853,
},
["Recoger baldosa de madera triangular pequeña"] = {
1307855,
},
["Recoger baldosa de madera triangular grande"] = {
1307857,
},
["Recoger columna de madera redonda alta"] = {
1307859,
},
["Recoger columna de madera redonda baja"] = {
1307861,
},
["Recoger columna de madera cuadrada baja"] = {
1307863,
},
["Recoger columna de madera cuadrada alta"] = {
1307865,
},
["Recoger azulejo de madera pequeño"] = {
1307867,
},
["Recoger azulejo de madera grande"] = {
1307869,
},
["Recoger escalera de madera amplia"] = {
1307871,
},
["Recoger escaleras de madera espiraladas"] = {
1307873,
1323264,
},
["Rana dardo venenoso"] = {
1307875,
},
["Caldero a vela de las Madrigueras"] = {
1307900,
},
["Cavadera kóbold"] = {
1307901,
},
["Brebaje del caldero"] = {
1307902,
},
["Sentadora kóbold"] = {
1307903,
},
["Luz alta iluminadora"] = {
1307904,
},
["Vela de las Madrigueras pequeña"] = {
1307905,
},
["Golpe crítico de Maldición de veneno"] = {
1307906,
},
["Vela de las Madrigueras mediana"] = {
1307907,
},
["Vela de las Madrigueras grande"] = {
1307908,
},
["Vela de las Madrigueras entriplicada grande"] = {
1307909,
},
["Vela enjaulada"] = {
1307911,
},
["Tesoro kóbold caliente"] = {
1307912,
},
["Kabaña de kóbold audaz"] = {
1307913,
},
["Cajón kóbold acogedor"] = {
1307914,
},
["Cuerda mechalarga"] = {
1307917,
},
["Cuerda mechalarga caída"] = {
1307918,
},
["Cuerda mechalarga colgante"] = {
1307920,
},
["Maestría maldita por el veneno"] = {
1307923,
},
["Libro de la hora del cuento"] = {
1307925,
},
["Celeridad maldita por el veneno"] = {
1307928,
},
["Recoger carpa de lona tortollana"] = {
1307947,
},
["Recoger cartera de erudito tortollano"] = {
1307950,
},
["Recoger saco de cuero de foca"] = {
1307953,
},
["Recoger expositor tortollano de coleccionista"] = {
1307955,
},
["Recoger expositor tortollano de mampostero"] = {
1307957,
},
["Recoger expositor tortollano de boticario"] = {
1307960,
},
["Recoger expositor tortollano vacío"] = {
1307963,
},
["Recoger farol de vidrio marino"] = {
1307965,
},
["Recoger baratija de vidrio marino"] = {
1307968,
},
["Recoger recuerdos antiguos del mar"] = {
1307970,
},
["Recoger olla caliente de medio caparazón"] = {
1307972,
},
["Recoger fuego de cocina compacto"] = {
1307974,
},
["Recoger cofre de viajero tortollano"] = {
1307976,
},
["Recoger tintura de viajero tortollano"] = {
1307978,
},
["Recoger caldero a vela de las Madrigueras"] = {
1307980,
},
["Recoger cavadera kóbold"] = {
1307982,
},
["Recoger sentadora kóbold"] = {
1307984,
},
["Recoger luz alta iluminadora"] = {
1307986,
},
["Recoger vela de las Madrigueras pequeña"] = {
1307988,
},
["Recoger vela de las Madrigueras mediana"] = {
1307990,
},
["Recoger vela de las Madrigueras grande"] = {
1307992,
},
["Recoger vela de las Madrigueras entriplicada grande"] = {
1307994,
},
["Recoger vela enjaulada"] = {
1307996,
},
["Recoger tesoro kóbold caliente"] = {
1307998,
},
["Recoger kabaña de kóbold audaz"] = {
1308000,
},
["Recoger cajón kóbold acogedor"] = {
1308002,
},
["Recoger cuerda mechalarga"] = {
1308004,
},
["Recoger cuerda mechalarga caída"] = {
1308006,
},
["Recoger cuerda mechalarga colgante"] = {
1308008,
},
["Recoger cajón de la Fiesta de la Cerveza"] = {
1308292,
},
["Recoger estandarte de la Fiesta de la Cerveza tradicional"] = {
1308294,
},
["Recoger cerca de la Fiesta de la Cerveza"] = {
1308296,
},
["Recoger poste de cerca de la Fiesta de la Cerveza"] = {
1308298,
},
["Recoger corona colgante de la Fiesta de la Cerveza"] = {
1308300,
},
["Esquirla de fragmento sombrío"] = {
1308559,
},
["Poción de ultratumba líquida"] = {
1308593,
},
["Insignia maldita de los enrollaalmas"] = {
1308693,
},
["Brotes espirituales"] = {
1308717,
},
["Cerveza de ultratumba"] = {
1308734,
},
["Cebo perturbador"] = {
1308829,
},
["Faltriquera corroída de inframonedas de surcabismos"] = {
1308957,
},
["Recoger vela colorida"] = {
1309097,
},
["Engaste de joyero venenoso"] = {
1309139,
},
["Chiquitín"] = {
1309175,
},
["Risita de calavera"] = {
1309188,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Book_Troll_03.M2"] = {
1309301,
},
["Jinete de mechabruja invernal"] = {
1309340,
},
["Fragmento de escudo de portador de la Luz"] = {
1309434,
1309441,
},
["Recoger edredón de Arroyo de la Luna enmarcado"] = {
1309460,
},
["Recoger cesta floral de Granja Jansen"] = {
1309464,
},
["Recoger mecedora de Colina del Centinela"] = {
1309466,
1309492,
},
["Recoger juguera de Huerto Demont"] = {
1309469,
},
["Recoger farol de cosecha de Páramos de Poniente"] = {
1309473,
},
["Recoger silla de montar de Establos Maxwell"] = {
1309475,
},
["Recoger tractor Llave Dinamométrica"] = {
1309477,
},
["Recoger alfombra tejida de otoñal de Saldean"] = {
1309479,
},
["Recoger trío de calabazas de Granja Cejade"] = {
1309481,
},
["Recoger fila de maíz de Granja Molsen"] = {
1309484,
},
["Recoger hiedra insidiosa de Antiguo Arroyo de la Luna"] = {
1309486,
},
["Recoger cobertizo de granjero de Páramos de Poniente"] = {
1309489,
},
["Recoger ventana diurna de Antiguo Arroyo de la Luna"] = {
1309494,
},
["Paquete de niebloemblemas de héroe ligado a la tropa"] = {
1309600,
},
["Paquete de niebloemblemas de veterano ligado a la tropa"] = {
1309609,
},
["Recoger mural \"Mirada maldita de Ula'tek\""] = {
1309657,
},
["Recoger barricada de defensor venenosa"] = {
1309683,
},
["Justicia de la Luz"] = {
1309762,
},
["Victoria bendita"] = {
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
["Rito de llama de Jan'alai"] = {
1309844,
},
["Sigilo del eclipse inminente"] = {
1309868,
},
["Recoger recuerdos cautivadores del mar"] = {
1309929,
},
["Recoger tubo de pergamino tortollano protegido"] = {
1309942,
},
["Recoger primer borrador de buscador"] = {
1309948,
},
["Cebo espeluznante"] = {
1310061,
},
["Invocar al enjambre"] = {
1310082,
},
["Conjunto: Atuendo sombrío de cazador de brujas"] = {
1310182,
},
["Conjunto: Atuendo forestal de cazador de brujas"] = {
1310187,
},
["Conjunto: Atuendo ensangrentado de cazador de brujas"] = {
1310188,
},
["Conjunto: Atuendo de marfil de cazador de brujas"] = {
1310192,
},
["Recoger tapete de BlizzCon"] = {
1310204,
},
["Piedra de hogar del nacido en enjambre"] = {
1310234,
},
["Espada fénix luminiscente"] = {
1310252,
},
["Conjunto: Uniforme de chef ejecutivo"] = {
1310399,
},
["Recoger sello de Kith'ix"] = {
1310400,
},
["Zarcillo de horror retorcido"] = {
1310404,
1310446,
},
["Conjunto: Uniforme de asistente de chef"] = {
1310405,
},
["Conjunto: Uniforme de chef parrillero"] = {
1310406,
},
["Conjunto: Uniforme de chef pastelero"] = {
1310409,
},
["Conjunto: Uniforme de chef de salsas"] = {
1310410,
},
["Conjunto: Uniforme de chef principal"] = {
1310411,
},
["Barniz venenoso de conquistador"] = {
1310575,
},
["Laca venenosa de conquistador"] = {
1310578,
},
["Arsenal: Armas del Equipo Siete Exploradores"] = {
1310620,
},
["Piedra de hogar de madera maldita"] = {
1310840,
},
["Recoger alfombra de piel de zhevra"] = {
1310965,
},
["Recoger tomo de Uldaman antiguo"] = {
1311069,
},
["Recoger estatua de Uldaman rota"] = {
1311071,
},
["Conjunto: Equipo de cabeza negro de narrador"] = {
1311548,
},
["Conjunto: Equipo de cabeza oscuro de narrador"] = {
1311549,
},
["Conjunto: Equipo de cabeza verde de narrador"] = {
1311550,
},
["Conjunto: Equipo de cabeza carmesí de narrador"] = {
1311552,
},
["Conjunto: Equipo de cabeza azul de narrador"] = {
1311553,
},
["Conjunto: Equipo de cabeza marrón de narrador"] = {
1311554,
},
["Conjunto: Equipo de cabeza blanco de narrador"] = {
1311555,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Recoger hilo veneno"] = {
1311824,
},
["Recoger glóbulo venenoso"] = {
1311828,
},
["Recoger hongo de Atal'Utek acre"] = {
1311831,
},
["Recoger hiedra de Atal'Utek"] = {
1311833,
},
["Recoger pergamino de pared de ritual inquietante"] = {
1311878,
},
["Piedra de hogar de hilasombras"] = {
1311934,
},
["Recoger alijo corrosivo"] = {
1311944,
},
["Recoger historia del primer Jefe de Guerra"] = {
1311970,
},
["Recoger atrapasueños infundido con ánima"] = {
1312186,
},
["Recoger pilón templeluz escudado"] = {
1312254,
},
["Recoger pantalla holográfica templeluz decorativa"] = {
1312748,
},
["Recoger vela de Halloween simple"] = {
1312906,
},
["Recoger vela de Halloween encantada"] = {
1312941,
},
["Recoger vela Hiel de corazón"] = {
1312944,
},
["Recoger espantapájaros espeluznante"] = {
1312952,
},
["Recoger calabaza iluminada con velas sonriente"] = {
1312960,
},
["Recoger calabaza sonriente apagada"] = {
1312978,
},
["Recoger sombrero de bruja con hebillas"] = {
1312990,
},
["Recoger cráneo iluminado potenciado eternamente"] = {
1313001,
},
["Recoger marcas de ritual de Hiel de corazón"] = {
1313004,
},
["Recoger estandarte de Hiel de corazón resplandeciente"] = {
1313006,
},
["Recoger atrapamuertes Hiel de corazón elaborado"] = {
1313008,
},
["Recoger atrapamuertes Hiel de corazón"] = {
1313011,
},
["Recoger estandarte templeluz colgante"] = {
1313036,
},
["Recoger torre holográfica templeluz"] = {
1313038,
},
["Recoger barricada holográfica templeluz"] = {
1313040,
},
["Recoger parapeto holográfico templeluz"] = {
1313042,
},
["Recoger escudo holográfico templeluz"] = {
1313045,
},
["Recoger altar de piedra dorado"] = {
1313048,
},
["Recoger forjaluz resplandeciente"] = {
1313050,
},
["Recoger farol de argunita colgante"] = {
1313052,
},
["Recoger aplique de argunita"] = {
1313054,
},
["Recoger lámpara de argunita de pie"] = {
1313056,
},
["Recoger banco de trabajo de artesano de Eredath"] = {
1313058,
},
["Recoger almacenamiento de cristal de argunita"] = {
1313060,
},
["Recoger suministros de argunita en bruto"] = {
1313062,
},
["Recoger suministros de argunita tallada"] = {
1313064,
},
["Recoger lata templeluz resplandeciente"] = {
1313066,
},
["Recoger piedra de molienda templeluz resplandeciente"] = {
1313068,
},
["Recoger faro de regreso templeluz"] = {
1313070,
},
["Recoger consola de control templeluz"] = {
1313073,
},
["Recoger réplica de la Corona del Triunvirato"] = {
1313075,
},
["Recoger cristal de argunita dorado"] = {
1313077,
},
["Recoger cristal de argunita celadón"] = {
1313079,
},
["Recoger cristal de argunita amatista"] = {
1313081,
},
["Recoger mosaico de empírium reforzado"] = {
1313083,
},
["Recoger rollo de tejido de luz decorativo"] = {
1313085,
},
["Recoger anillo de maná solar"] = {
1313087,
},
["Recoger estandarte templeluz ceremonial"] = {
1313089,
},
["Recoger mesa de trabajo de Eredath"] = {
1313091,
},
["Recoger sombrero de bruja con arañas"] = {
1313159,
},
["Recoger cubo de manzanas"] = {
1313172,
},
["Recoger calabaza gritona iluminada con velas"] = {
1313175,
},
["Recoger calabaza de ogro iluminada con velas"] = {
1313177,
},
["Recoger cubo lleno de caramelos"] = {
1313179,
},
["Recoger calabaza gritona apagada"] = {
1313181,
},
["Recoger calabaza de ogro apagada"] = {
1313184,
},
["Recoger marcas de ritual de Hiel de corazón elaboradas"] = {
1313186,
},
["Recoger santuario de Hiel de corazón ominoso"] = {
1313188,
},
["Recoger círculo de piedra de Hiel de corazón"] = {
1313190,
},
["Recoger estandarte de Hiel de corazón"] = {
1313192,
},
["Recoger efigie de Hiel de corazón amenazante"] = {
1313216,
},
["Machacador tallado en piedra"] = {
1313280,
},
["Saltonírico otoñal"] = {
1313284,
},
["Vigía de los bosques Garra sombría"] = {
1313363,
},
["Recoger Pepe espantapájaros"] = {
1313383,
},
["Recoger cabeza espeluznante de El Jinete decapitado"] = {
1313385,
},
["Conjunto: Atuendo de contrabandista de Drustvar"] = {
1313434,
},
["Conjunto: Atuendo de contrabandista Marunido"] = {
1313435,
},
["Conjunto: Atuendo de contrabandista del muelle"] = {
1313436,
},
["Conjunto: Atavío de vigía de la aldea"] = {
1313437,
},
["Puñado de golosinas"] = {
1313454,
},
["Recoger hongo de ánima feérico"] = {
1313595,
},
["Conjunto: Jubón otoñal del Proveedor"] = {
1313607,
},
["Conjunto: Atuendo formal del Proveedor"] = {
1313608,
},
["Conjunto: Jubón azul marino del Proveedor"] = {
1313609,
},
["Conjunto: Jubón roble del Proveedor"] = {
1313610,
},
["Conjunto: Jubón gris azulado del Proveedor"] = {
1313611,
},
["Conjunto: Jubón borravino del Proveedor"] = {
1313612,
},
["Recoger fachada de la granja de Páramos de Poniente otoñal"] = {
1313651,
},
["Recoger fachada de la granja de Páramos de Poniente primaveral"] = {
1313655,
},
["Recoger ventana nocturna de Antiguo Arroyo de la Luna"] = {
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
["Rastreador leal de destripador"] = {
1314164,
},
["Bollomotor de motocrós caliente 4000"] = {
1314165,
},
["Bollomotor de motocrós caliente 4200"] = {
1314166,
},
["Bollomotor de motocrós caliente 4400"] = {
1314168,
},
["Bollomotor de motocrós caliente 4600"] = {
1314169,
},
["Mensajero de inquisidor"] = {
1314175,
},
["Aterraplaneador cinéreo"] = {
1314189,
},
["Recoger zarzas nathrianas crecidas"] = {
1314217,
},
["Recoger zarzas nathrianas bifurcadas"] = {
1314219,
},
["Recoger raíz de zarza nathriana grande"] = {
1314221,
},
["Recoger raíz de zarza nathriana pequeña"] = {
1314223,
},
["Recoger zarza nathriana frondosa"] = {
1314225,
},
["Recoger cercado de zarzas nathrianas"] = {
1314227,
},
["Recoger pino solitario de Bosque del Flagelo"] = {
1314229,
},
["Recoger topiaria esférica nathriana"] = {
1314231,
},
["Recoger roble manchapecado nathriano"] = {
1314233,
},
["Recoger arbusto manchapecado nathriano"] = {
1314235,
},
["Recoger zarparbusto nathriano quemado por el brillo"] = {
1314237,
},
["Recoger raíz nathriana quemada por el brillo"] = {
1314239,
},
["Recoger arbusto de hiedras manchapecado nathriano"] = {
1314241,
},
["Recoger arbusto pegapecados de Pantano del Fin"] = {
1314243,
},
["Recoger floración de ánima de Pantano del Fin"] = {
1314245,
},
["Recoger pudrecasco fúngico nathriano"] = {
1314247,
},
["Recoger rosa pálida nathriana"] = {
1314249,
},
["Recoger hojarbusto nathriano grande"] = {
1314251,
},
["Recoger crecimiento nathriano de raíces de rubí"] = {
1314253,
},
["Recoger lámpara de muro de ánima feérico"] = {
1314361,
},
["Sudario de Halazzi"] = {
1314367,
},
["Golpe de halcón"] = {
1314402,
},
["Recoger sombrarbusto de Sombraluna pequeño"] = {
1314477,
},
["Recoger arbusto de Valuun sobrecrecido"] = {
1314479,
},
["Recoger hojaescama del Barrizal Frondoso"] = {
1314481,
},
["Recoger borraja madura"] = {
1314483,
},
["Recoger árbol de haya de Embaari"] = {
1314485,
},
["Recoger sauce de Sombraluna pálido"] = {
1314487,
},
["Recoger grupo de flores del Pantano Nocturno"] = {
1314490,
},
["Recoger cercado de Karabor curvo"] = {
1314492,
},
["Recoger cercado de Karabor elaborado"] = {
1314494,
},
["Recoger cercado de Karabor"] = {
1314496,
},
["Recoger flores de lirio de las sombras"] = {
1314498,
},
["Recoger vaina brillante de penumbra"] = {
1314500,
},
["Recoger árbol de haya de Karabor"] = {
1314502,
},
["Recoger sauce de Sombraluna verdeante"] = {
1314504,
},
["Recoger árbol de haya de Caída de la Luna"] = {
1314506,
},
["Agregar"] = {
1314571,
1314982,
},
["Recoger yunque potenciado con ánima"] = {
1314605,
},
["Recoger sigilo de los noctifeéricos restaurado"] = {
1314607,
},
["Recoger flor de farol feérica"] = {
1314610,
},
["Recoger arbusto de arboleda celestial"] = {
1314612,
},
["Recoger estandarte de guerra vulpera"] = {
1314614,
},
["Recoger frondasueño celestial floreciente"] = {
1314616,
},
["Recoger mesa ramalunar feérica"] = {
1314618,
},
["Recoger viñalunar resplandeciente pequeña"] = {
1314620,
},
["Recoger caravana vulpera de madera"] = {
1314622,
},
["Recoger barricada improvisada de nómada dañada"] = {
1314624,
},
["Recoger montón de hojas de arboleda salvaje"] = {
1314626,
},
["Recoger capullo ramalunar feérico"] = {
1314628,
},
["Recoger helecho de arboleda salvaje frondoso"] = {
1314630,
},
["Recoger calabacino de agua transposicionado de nómada"] = {
1314632,
},
["Recoger farol de acero de nómada"] = {
1314634,
},
["Recoger parrilla de fogata de nómada"] = {
1314636,
},
["Recoger trebejos para servir de nómada"] = {
1314638,
},
["Recoger cojín vulpera rojo largo"] = {
1314640,
},
["Recoger buzón vulpera"] = {
1314642,
},
["Recoger cojín redondo de nómada"] = {
1314644,
},
["Recoger pergamino ramalunar feérico"] = {
1314646,
},
["Recoger forja de acero de nómada"] = {
1314648,
},
["Recoger barricada improvisada de nómada fortalecida"] = {
1314650,
},
["Recoger mortero y majadero de nómada"] = {
1314652,
},
["Recoger cuenco para servir cubierto de nómada"] = {
1314654,
},
["Recoger cuenco para servir de nómada"] = {
1314656,
},
["Recoger jarro de piedra de nómada"] = {
1314658,
},
["Recoger juego de cuencos de nómada"] = {
1314660,
},
["Recoger barricada improvisada de nómada reforzada"] = {
1314662,
},
["Recoger percha de águila ratonera vacía"] = {
1314664,
},
["Recoger pergamino vulpera cerrado"] = {
1314666,
},
["Recoger farola de madera de nómada"] = {
1314668,
},
["Recoger calabacino de agua gastado de nómada"] = {
1314670,
},
["Recoger calabacino de agua de nómada"] = {
1314672,
},
["Recoger mesa de madera de nómada"] = {
1314674,
},
["Recoger urna de piedra de nómada"] = {
1314676,
},
["Recoger juego de refrigerios de nómada"] = {
1314678,
},
["Recoger cojín vulpera azul"] = {
1314680,
},
["Recoger cojín vulpera negro"] = {
1314682,
},
["Recoger pimpollo semillaestrella"] = {
1314684,
},
["Recoger semilla silvestre inerte"] = {
1314686,
},
["Recoger caravana vulpera ornamentada"] = {
1314688,
},
["Recoger semilla silvestre colgante"] = {
1314690,
},
["Conjunto: Atuendo mítico de Rexxar"] = {
1314712,
},
["Caminante bendecido por los loa"] = {
1314715,
},
["Recoger yunque de herrero de caravana"] = {
1314719,
},
["Recoger puerta ramalunar feérica"] = {
1314725,
},
["Recoger árbol de arboleda salvaje reclinado"] = {
1314730,
},
["Recoger hiedra de arboleda salvaje colgante"] = {
1314732,
},
["Recoger ramalunar celestial frondosa"] = {
1314734,
},
["Recoger orquídea celestial reclinada"] = {
1314736,
},
["Recoger círculo de hongo de ánima feérico"] = {
1314738,
},
["Armamento de los loa"] = {
1314756,
},
["Recoger tomo del mar"] = {
1314786,
},
["Recoger origen de la Mano de plata"] = {
1314796,
},
["Recoger una breve historia de los titanes"] = {
1314801,
},
["Conjunto: Aspecto del ente del habitante del bosque"] = {
1314836,
},
["Conjunto: Aspecto del ente del caminante del hielo"] = {
1314839,
},
["Conjunto: Aspecto del ente con ascuas"] = {
1314840,
},
["Conjunto: Aspecto del ente de la aparición de escarcha"] = {
1314841,
},
["Manifestación bajo maleficio"] = {
1315041,
},
["Pielférrea de osuno"] = {
1315082,
},
["Ojo de lince"] = {
1315084,
},
["Recoger cúmulo de tréboles de Nagrand"] = {
1315126,
},
["Recoger trigo silvestre de Nagrand"] = {
1315128,
},
["Recoger árbol centinela joven"] = {
1315131,
},
["Recoger árbol centinela Gran Magullador"] = {
1315133,
},
["Recoger árbol centinela errante"] = {
1315135,
},
["Recoger roble de fantasmadera maduro"] = {
1315137,
},
["Recoger tocón de roble de fantasmadera"] = {
1315139,
},
["Recoger raíz del árbol centinela"] = {
1315141,
},
["Recoger árbol centinela de Riscopétreo"] = {
1315143,
},
["Recoger lirio de Kalandrios"] = {
1315145,
},
["Recoger planta de vainas de Aborius"] = {
1315147,
},
["Recoger roca musgosa de Gordawg"] = {
1315149,
},
["Recoger hiedra corazón de Nagrand"] = {
1315151,
},
["Recoger árbol centinela de Son Celeste"] = {
1315153,
},
["Recoger parche de césped de Incineratus"] = {
1315155,
},
["Tratado de la matriarca"] = {
1315208,
},
["Alas de la matriarca"] = {
1315209,
},
["Recoger suelo boscoso del Sempibrote"] = {
1315337,
},
["Zyg'ee"] = {
1315373,
},
["Sombrero de bruja con arañas"] = {
1315440,
},
["Recoger piraña importada misteriosa"] = {
1315492,
},
["Recoger estatua \"Orgullo de Ventormenta\""] = {
1315529,
},
["Recoger peluche de múrloc amado"] = {
1315668,
},
["Recoger peluche de nutruk amado"] = {
1315670,
},
["Recoger peluche de nutruuuuuuk amado"] = {
1315672,
},
["Recoger peluche de patito suertudo de Lillistrasza"] = {
1315674,
},
["Recoger muñeca de peluche amada"] = {
1315676,
},
["Peluche de patito suertudo de Lillistrasza"] = {
1315691,
},
["Peluche de nutruk amado"] = {
1315719,
},
["Peluche de nutruuuuuuk amado"] = {
1315728,
},
["Peluche múrloc amado"] = {
1315766,
},
["Recoger cuadro \"La Goblin Lisa\""] = {
1315776,
},
["Recoger parrilla a fuego abierto amani"] = {
1315975,
},
["Recoger vela de maleficio amani"] = {
1315977,
},
["Recoger mural amani antiguo"] = {
1315979,
},
["Recoger aplique amani corroído"] = {
1315982,
},
["Recoger canoa amani con colmillos"] = {
1315984,
},
["Recoger botella de licor de Boralus"] = {
1316040,
},
["Transformación del compañero de Rexxar"] = {
1316093,
},
["Moneda de reabastecimiento de Valdrakken"] = {
1316100,
},
["Recoger placa conmemorativa kyriana"] = {
1316161,
1316245,
},
["Recoger hiedra carmesí arqueada"] = {
1316163,
},
["Recoger raíz carmesí retorcida"] = {
1316165,
},
["Recoger cúmulo fluochampiñón de Drustvar"] = {
1316167,
},
["Recoger tocón de roble carmesí corto"] = {
1316169,
},
["Recoger tumulera marchitada"] = {
1316171,
},
["Recoger repiseta de Drustvar"] = {
1316173,
},
["Recoger pino nevado del Alto"] = {
1316175,
},
["Recoger brujelecho frondoso de Drustvar"] = {
1316177,
},
["Recoger roble carmesí marchitado"] = {
1316179,
},
["Recoger roble carmesí alto"] = {
1316181,
},
["Recoger roble escarlata de Drustvar"] = {
1316183,
},
["Recoger arbusto espinoso escarlata de Drustvar"] = {
1316185,
},
["Recoger tocón de roble corto de Drustvar"] = {
1316187,
},
["Recoger parche de hojas de Drustvar"] = {
1316189,
},
["Recoger montón de hojas de Drustvar"] = {
1316191,
},
["Recoger barril de huesomadera abierto"] = {
1316193,
},
["Recoger púa maldraxxi osificada"] = {
1316195,
},
["Recoger silla de huesomadera con respaldo alto"] = {
1316197,
},
["Recoger cristal de ánima maldraxxi"] = {
1316199,
},
["Recoger dispositivo de escudos maldraxxi"] = {
1316201,
},
["Recoger cráneo de bestia con cuernos maldraxxi"] = {
1316203,
},
["Recoger biblioteca de exánime levitante"] = {
1316205,
},
["Recoger pergamino de exánime suspendido en el aire"] = {
1316207,
},
["Recoger loto elíseo frondoso"] = {
1316209,
},
["Recoger loto del amor elíseo"] = {
1316211,
},
["Recoger florreina elísea glauca"] = {
1316213,
},
["Recoger florestanque elísea escasa"] = {
1316215,
},
["Recoger plumacielo elísea ventobarrido"] = {
1316217,
},
["Recoger arbusto elíseo ventobarrido"] = {
1316219,
},
["Recoger hiedra florida elísea colgante"] = {
1316221,
},
["Recoger arbusto de campanilla elísea exuberante"] = {
1316223,
},
["Recoger campanilla elísea"] = {
1316225,
},
["Recoger lirio elíseo frondoso"] = {
1316227,
},
["Recoger sauce elíseo ventobarrido"] = {
1316229,
},
["Recoger florespiral elísea ventobarrida"] = {
1316231,
},
["Recoger lirio de agua elíseo radiante"] = {
1316233,
},
["Recoger césped elíseo ventobarrido"] = {
1316235,
},
["Recoger frondacielo elíseo"] = {
1316237,
},
["Recoger horno kyriano potenciado con ánima"] = {
1316239,
},
["Recoger mantones estrechos kyrianos"] = {
1316241,
},
["Recoger efigie de auxiliar kyriano"] = {
1316243,
},
["Recoger relicario rúnico kyriano"] = {
1316247,
},
["Recoger estandarte ceremonial kyriano"] = {
1316249,
},
["Recoger plataforma de vidrio ornamentada kyriana"] = {
1316251,
},
["Recoger expositor de alquimia venthyriano"] = {
1316253,
},
["Recoger frasco de ánima de confesor"] = {
1316255,
},
["Recoger biblioteca arqueada de Caída del Pecado"] = {
1316257,
},
["Recoger horca de pecador"] = {
1316259,
},
["Recoger prisión de los Pecadores de Revendreth"] = {
1316261,
},
["Recoger ventana nathriana"] = {
1316263,
},
["Recoger cerca venthyriana"] = {
1316265,
},
["Recoger poste de cerca venthyriana"] = {
1316267,
},
["Recoger mesa de comedor de Caída del Pecado"] = {
1316269,
},
["Recoger ventana pequeña de Amparo Umbrío"] = {
1316271,
},
["Recoger estanque de lava obsidiano"] = {
1316298,
},
["Recoger tótem chillón ventoaleta"] = {
1316532,
},
["Recoger dulcilusiones de Ayada"] = {
1316562,
},
["Recoger Charco de Sentencia de las Celadoras"] = {
1316572,
},
["Recoger mortero y majadero de investigador de ónice"] = {
1316633,
},
["Recoger cajones de suministros de la Liga de Expedicionarios"] = {
1316635,
},
["Recoger globo terráqueo de la Liga de Expedicionarios"] = {
1316637,
},
["Recoger lente de inspección de la Liga de Expedicionarios"] = {
1316639,
},
["Recoger cuerda enrollada de la Liga de Expedicionarios"] = {
1316641,
},
["Recoger cantimplora de la Liga de Expedicionarios"] = {
1316643,
},
["Recoger abanico de cartas de goblins reunidos"] = {
1316645,
},
["Recoger baraja de goblins reunidos"] = {
1316648,
},
["Recoger juego de dados de goblins y grúmel"] = {
1316650,
},
["Recoger dado de cuatro caras de goblins y grúmel"] = {
1316652,
},
["Recoger cubo de suministros de cártel vacío"] = {
1316654,
},
["Recoger cartel de escudo de Minahonda iluminado"] = {
1316656,
},
["Recoger farol de vela de Suramar levitante"] = {
1316658,
},
["Recoger maceta arcoluz de Suramar"] = {
1316660,
},
["Recoger bandeja de festín de Suramar"] = {
1316662,
},
["Recoger tablero de investigación de arcanista."] = {
1316664,
},
["Recoger estatua de tenacidad de la Arboleda de los Sueños"] = {
1316666,
},
["Recoger estatua de ferocidad de la Arboleda de los Sueños"] = {
1316668,
},
["Recoger estatua de equilibrio de la Arboleda de los Sueños"] = {
1316670,
},
["Recoger estatua de recrecimiento de la Arboleda de los Sueños"] = {
1316672,
},
["Recoger aplique de kraken de Canto Tormenta"] = {
1316674,
},
["Recoger candelabro grande de Dalaran"] = {
1317203,
},
["Recoger paquete de calidad prefranqueado"] = {
1317210,
},
["Armamento de los loa venerado"] = {
1317337,
},
["Recoger runa de fuego vil del clan Sombraluna"] = {
1317453,
},
["Recoger runa de estrella de la oscuridad del clan Sombraluna"] = {
1317455,
},
["Recoger farol de la Ciudadela Crepuscular"] = {
1317495,
},
["Recoger círculo de runas azur de cazador de magos"] = {
1317510,
},
["Ascensión maldita por el veneno"] = {
1317582,
},
["Recoger cofre del tesoro clásico"] = {
1317682,
},
["Recoger fuente zen de Pandaria"] = {
1317689,
},
["Recoger mesa de trabajo encantada de Ayada"] = {
1317701,
},
["Recoger arco ritual de Embaari"] = {
1317707,
},
["Fragmento de alma heroica"] = {
1318437,
},
["Recoger mansión olasiniestra vivaz"] = {
1318594,
},
["Conjunto: Atuendo común de terciopelo de viajero"] = {
1319346,
},
["Conjunto: Atuendo común de carbón de viajero"] = {
1319347,
},
["Conjunto: Atuendo común de lino de aldeano"] = {
1319349,
},
["Conjunto: Atuendo común de lana de aldeano"] = {
1319350,
},
["Conjunto: Colección de manto colorido de viajero"] = {
1319448,
},
["Conjunto: Galería de máscaras de la bruja del bosque maldita"] = {
1319449,
},
["Conjunto: Sombrero literario de noble"] = {
1319450,
},
["Llave amani arcaica"] = {
1319902,
},
["Recoger planta carnívora de Zuldazar"] = {
1320032,
},
["Recoger planta trampera de Zuldazar"] = {
1320034,
},
["Recoger palmera de abanico bendecida por los loa"] = {
1320036,
},
["Recoger capullo floreciente de Zuldazar"] = {
1320038,
},
["Recoger vid de emboscada de Zuldazar"] = {
1320040,
},
["Recoger hiedra estandarte de Zuldazar"] = {
1320042,
},
["Recoger vidraíz de Zuldazar en espiral"] = {
1320044,
},
["Recoger vidraíz enredadora de Zuldazar"] = {
1320046,
},
["Recoger musgo de muro zanchuli"] = {
1320048,
},
["Recoger palmera de Zuldazar en flor"] = {
1320053,
},
["Recoger palmera de Pa'ku"] = {
1320055,
},
["Recoger florblasón de Zuldazar"] = {
1320057,
},
["Recoger árbol coronaespina de Zuldazar"] = {
1320059,
},
["Recoger surtido de flortérrea de Zuldazar"] = {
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
["Estegodón selvático rugiente"] = {
1320802,
},
["Estegodón primigenio atronador"] = {
1320803,
},
["Pluma inspiradora de Kinduru"] = {
1320854,
},
["Bump"] = {
1320926,
},
["Lump"] = {
1320950,
},
["Grump"] = {
1320954,
},
["Frump"] = {
1320959,
},
["Arrojar lazo"] = {
1320966,
},
["Compañero níveo pequeño"] = {
1320982,
},
["Artilugio caña de caramelo potenciado con pino de Inverrrgl"] = {
1321944,
},
["Recoger el ornamento de Midnight"] = {
1322033,
},
["Recoger cama de cabaña acogedora"] = {
1322035,
},
["Recoger jarra de cabaña acogedora"] = {
1322105,
},
["Recoger chimenea de cabaña acogedora"] = {
1322118,
},
["Recoger cama para mascotas de cabaña acogedora"] = {
1322121,
},
["Recoger sofá de cabaña acogedora"] = {
1322123,
},
["Recoger media de cabaña acogedora"] = {
1322125,
},
["Recoger guirnalda de luces amarillas de cabaña acogedora"] = {
1322127,
},
["Recoger cortina de cabaña acogedora"] = {
1322129,
},
["Recoger jacuzzi de escarcha invernal"] = {
1322132,
},
["Recoger trono de escarcha invernal"] = {
1322134,
},
["Recoger carámbano pequeño de escarcha invernal"] = {
1322136,
},
["Recoger carámbano grande de escarcha invernal"] = {
1322138,
},
["Recoger trozo de carámbano de escarcha invernal"] = {
1322141,
},
["Recoger muñeco de nieve de escarcha invernal"] = {
1322144,
},
["Recoger árbol nevado de escarcha invernal"] = {
1322146,
},
["Recoger ventana diurna de cabaña acogedora"] = {
1322148,
},
["Recoger ventana nocturna de cabaña acogedora"] = {
1322150,
},
["Recoger guirnalda de luces blancas de cabaña acogedora"] = {
1322726,
},
["Recoger guirnalda de luces azules de cabaña acogedora"] = {
1322728,
},
["Perico del infinito"] = {
1323203,
},
["Recoger cortina elegante recogida del lado izquierdo"] = {
1323279,
},
["Recoger cañón de la Cruzada Escarlata"] = {
1324010,
},
["Recoger escudo de cruzado Escarlata"] = {
1324012,
},
["Recoger tienda de mando de la Cruzada Argenta"] = {
1324018,
},
["Recoger estandarte de la Cruzada Escarlata"] = {
1324023,
},
["Recoger altar de catedral escarlata"] = {
1324025,
},
["Recoger yunque tallado colmillarr"] = {
1324027,
},
["Recoger tienda de campo de la Cruzada Argenta"] = {
1324029,
},
["Recoger pilas de la biblioteca de Karazhan"] = {
1324032,
},
["Recoger decorado de Romulo y Julianne"] = {
1324037,
},
["Recoger decorado de Caperucita Roja"] = {
1324039,
},
["Recoger decorado de la travesía de Dorothee"] = {
1324044,
},
["Recoger réplica de anciano de piedra"] = {
1324053,
},
["Recoger estatua de carnero ammun'ari"] = {
1324065,
},
["Recoger estatua de halcón rajh'ari"] = {
1324067,
},
["Recoger estatua de chacal anub'ari"] = {
1324095,
},
["Recoger fuente de la pirámide de Ramkahen"] = {
1324104,
},
["Recoger fuente de pescador Aleta de Nácar"] = {
1324111,
},
["Recoger fuente de loto jinyu"] = {
1324113,
},
["Recoger buzón jinyu"] = {
1324115,
},
["Recoger farol burbujeante Aleta de Nácar"] = {
1324119,
},
["Recoger cofre del tesoro azsh'ari"] = {
1324133,
},
["Recoger cuna de huevo de dragón de Valdrakken"] = {
1324141,
},
["Recoger huevo de dragón bronce decorativo"] = {
1324146,
},
["Recoger huevo de dragón negro decorativo"] = {
1324151,
},
["Recoger huevo de dragón verde decorativo"] = {
1324153,
},
["Recoger huevo de dragón rojo decorativo"] = {
1324155,
},
["Recoger huevo de dragón azul decorativo"] = {
1324157,
},
["Recoger fuente para servir del Palacio Eterno"] = {
1324159,
},
["Recoger pilar de biblioteca del Palacio Eterno"] = {
1324161,
},
["Recoger farola tallocoral nazjatari"] = {
1324163,
},
["Recoger muñeco de entrenamiento de aspirante kyrian"] = {
1324167,
},
["Recoger arco de necroseñor maldraxxi"] = {
1324170,
},
["Recoger fuente rúnica noctifeérica"] = {
1324172,
},
["Recoger farol venthyr infundido con ánima"] = {
1324174,
},
["Recoger arco con pasarela de Valdrakken"] = {
1324178,
},
["Recoger arco de cristal de Jardines de la Unidad"] = {
1324182,
},
["Recoger aplique de luz marina"] = {
1324377,
},
["Recoger cicatriz maléfica Hiel de corazón"] = {
1324519,
},
["Recoger marcador rúnico tallado por los drust"] = {
1324521,
},
["Recoger pilar con runas tallado por los drust"] = {
1324523,
},
["Recoger efigie de mimbre Hiel de corazón"] = {
1324525,
},
["Recoger mascarón de cobre izquierdo de maresabio"] = {
1324527,
},
["Recoger mascarón de cobre derecho de maresabio"] = {
1324529,
},
["Recoger marcas con maleficios Hiel de corazón"] = {
1324532,
},
["Recoger grabados con maleficios Hiel de corazón"] = {
1324534,
},
["Recoger anillo con piedra rúnica Hiel de corazón"] = {
1324536,
},
["Recoger luz de vela Hiel de corazón"] = {
1324706,
},
["Recoger atrapamaleficios Hiel de corazón"] = {
1324709,
},
["Collect Gift Bow"] = {
1324804,
},
["Recoger guirnalda de luces del Festival de Invierno"] = {
1324808,
},
["Recoger guirnalda larga de luces del Festival de Invierno"] = {
1324813,
},
["Recoger obsequio del Festival de Invierno grande y blanco"] = {
1324817,
},
["Recoger media del Festival de Invierno cosida"] = {
1324823,
},
["Recoger bastón de caramelo pequeño"] = {
1324828,
},
["Recoger obsequio del Festival de Invierno pequeño y verde"] = {
1324831,
},
["Recoger obsequio del Festival de Invierno grande y rojo"] = {
1324833,
},
["Recoger obsequio envuelto rojo y dorado"] = {
1324835,
},
["Recoger obsequio del Festival de Invierno pequeño y rojo"] = {
1324839,
},
["Recoger obsequio envuelto pequeño y verde"] = {
1324843,
},
["Recoger cortinas de teatro del almirante"] = {
1324845,
},
["Recoger cortinas de teatro gloriosas"] = {
1324847,
},
["Recoger cortinas de teatro majestuosas"] = {
1324849,
},
["Recoger cortinas de teatro improvisadas"] = {
1324851,
},
["Recoger cortinas de teatro ligeras"] = {
1324853,
},
["Recoger cortinas de teatro del estudiante"] = {
1324855,
},
["Recoger cortinas de teatro tradicionales"] = {
1324857,
},
["Recoger cortinas de teatro a rayas"] = {
1324859,
},
["Recoger cortinas de teatro arruinadas"] = {
1324861,
},
["Recoger cortinas de teatro raídas"] = {
1324863,
},
["Recoger poste con soga con colores de bastón de caramelo"] = {
1324866,
},
["Recoger línea de cuerdas con colores de bastón de caramelo"] = {
1324872,
},
["Recoger media del Festival de Invierno a rayas"] = {
1324874,
},
["Recoger trineo invernal ornamentado"] = {
1324880,
},
["Recoger corona del Festival de Invierno"] = {
1324882,
},
["Recoger obsequio envuelto dorado y negro"] = {
1324885,
},
["Recoger caja de regalos dorada y negra"] = {
1324893,
},
["Recoger lazo de obsequio púrpura"] = {
1324901,
},
["Recoger muérdago del Festival de Invierno"] = {
1324907,
},
["Conjunto: Kit de cazador vagayermos"] = {
1325206,
},
["Raptor esquelético reanimado"] = {
1325226,
},
["Poción de barrera"] = {
1326214,
},
["Recoger vela festiva roja"] = {
1326321,
},
["Conjunto: Equipo deportivo rojo y verde Grinch"] = {
1326630,
},
["Recoger espejo maldito del narrador"] = {
1326829,
},
["Recoger espejo del narrador"] = {
1326834,
},
["Recoger espejo sobrenatural"] = {
1326838,
},
["Recoger espejo sanguino"] = {
1326842,
},
["Recoger espejo embrujado"] = {
1326844,
},
["Recoger espejo feérico"] = {
1326846,
},
["Recoger Pepe Plumamagna"] = {
1326956,
},
["Tomo pequeño embrujado"] = {
1327156,
},
["Oleada de sabiduría narrativa"] = {
1327239,
},
["Recoger madriguera cabaña gélida"] = {
1328437,
},
["Recoger madriguera cabaña acogedora"] = {
1328439,
},
["Recoger puesto de avanzada templeluz de Ventormenta"] = {
1329323,
},
["Conjunto: Armadura de plata brutal"] = {
1329374,
},
["Conjunto: Armadura de oro brutal"] = {
1329391,
},
["Conjunto: Armadura de hierro brutal"] = {
1329413,
},
["Conjunto: Armadura de acero brutal"] = {
1329423,
},
["Recoger figurilla renegada de madera"] = {
1309251,
},
["Recoger figurilla humana de madera"] = {
1309253,
},
["Collect Full_Layout_HalloweenManor_Prefab_L01 room"] = {
1316945,
},
["Recoger mesa majestuosa olasiniestra"] = {
1317615,
},
["Recoger mesa auxiliar olasiniestra"] = {
1317618,
},
["Recoger silla del comedor olasiniestra"] = {
1317620,
},
["Recoger sillón olasiniestra"] = {
1317626,
},
["Recoger alfombra pequeña olasiniestra"] = {
1317628,
},
["Recoger alfombra olasiniestra"] = {
1317630,
},
["Recoger mesita de café olasiniestra"] = {
1317632,
},
["Recoger piano de cola olasiniestra"] = {
1317634,
},
["Recoger tentáculo olasiniestra"] = {
1317640,
},
["Recoger ancla olasiniestra"] = {
1317642,
},
["Recoger velas encantadas olasiniestras"] = {
1317644,
},
["Recoger candelabro olasiniestra"] = {
1317646,
1317653,
},
["Recoger aplique olasiniestra"] = {
1317650,
},
["Recoger biblioteca olasiniestra"] = {
1317655,
},
["Recoger escotilla olasiniestra"] = {
1317657,
},
["Recoger vela encantada grande olasiniestra"] = {
1317660,
},
["Recoger vela encantada olasiniestra"] = {
1317665,
},
["Recoger vela encantada pequeña olasiniestra"] = {
1317668,
},
["Recoger ventana olasiniestra nocturna"] = {
1318784,
},
["Recoger ventana olasiniestra diurna"] = {
1318786,
},
["Recoger pozo de viento"] = {
1282233,
},
["Recoger campanas de creador de vientos"] = {
1282234,
},
["Recoger estandarte shen'dorei"] = {
1282235,
},
["Recoger cortina azul céfirus"] = {
1282236,
},
["Recoger cojín shen'dorei hecho a mano"] = {
1283496,
},
["Cangrejo ermitaño colmillarr"] = {
1293028,
},
["Runa de aumento juramareas"] = {
1295329,
},
["El palanquín del sir"] = {
1266982,
},
["Conjunto: Ropa para el exterior de aventurero veterano"] = {
1306128,
},
["Tienda para pesca en el hielo colmillarr"] = {
1295126,
},
["Rosi"] = {
1297823,
},
["Lady escarlata"] = {
1267077,
},
["Contemplaojos"] = {
1315275,
},
["Delta"] = {
1295658,
},
["Espirhalcón sombrío"] = {
1299156,
},
["Conjunto: Atuendo de magíster shen'dorei"] = {
1289402,
},
["Conjunto: Atuendo de pacificador shen'dorei"] = {
1289407,
},
["Conjunto: Atuendo de vidente del cielo shen'dorei"] = {
1289417,
},
["Conjunto: Atuendo de zelote al'aketh"] = {
1289419,
},
["Acompañante leal de aventurero veterano"] = {
1309376,
},
["Malicia negra"] = {
1311627,
},
["Pozo de viento shen'dorei"] = {
1309196,
},
["Recoger foso de fuego colmillarr"] = {
1309118,
},
["Recoger parrilla colgante colmillarr"] = {
1309123,
},
["Recoger expositor de equipo de pesca colmillarr"] = {
1309127,
},
["Garrahonrada cerúlea"] = {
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
["Recoger cofre sospechoso"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
