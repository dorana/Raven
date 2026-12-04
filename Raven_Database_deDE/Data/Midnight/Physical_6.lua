local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Eifersüchtige Besessenheit"] = {
356614,
},
["Beutel mit Klingenbruchstücken"] = {
356620,
},
["Conversation: No Quiz [DNT]"] = {
356623,
},
["Betray Ve'nari Immediately [DNT]"] = {
356627,
},
["Betray Ve'nari Eventually  [DNT]"] = {
356629,
},
["Loyal to Ve'nari [DNT]"] = {
356630,
},
["Air Blade beschwören"] = {
356631,
},
["Blitznitro"] = {
356635,
},
["Destroy Pylon [DNT]"] = {
356636,
},
["500 Stygia"] = {
356637,
},
["KO-Streuminenleger"] = {
356639,
356644,
356645,
},
["Vil'thras beschwören"] = {
356643,
},
["[DNT] Gate"] = {
356648,
},
["Moving [DNT]"] = {
356655,
1229289,
1250773,
},
["Refraktiver Schild"] = {
356662,
},
["Refraktiert"] = {
356669,
},
["Zovaals dunkle Karaffe"] = {
356676,
},
["Animaverkostung"] = {
356677,
},
["[DNT] Trade"] = {
356678,
},
["Querschlägerraketen"] = {
356679,
},
["Dekantierte Kriegshymne"] = {
356687,
},
["Dritter Atem"] = {
356689,
},
["[DNT] Eligible To Trade"] = {
356691,
},
["Geschäftiger Händler"] = {
356694,
},
["Complete Steps (DNT)"] = {
356698,
356782,
356861,
356872,
356906,
},
["Königreich der Wildnis"] = {
356707,
358250,
},
["Fragwürdige Schlundpilze"] = {
356709,
356715,
356754,
},
["Can I Leave Yet [DNT]"] = {
356710,
356725,
356728,
},
["Gemurmel von Ner'zhul"] = {
356713,
},
["Querschlägerraketenschaden"] = {
356718,
},
["Being Ambushed [DNT]"] = {
356724,
356726,
356729,
},
["Höllschreis Bürde"] = {
356731,
357045,
},
["VK-Plasmagewehre"] = {
356735,
},
["VK-Plasmagewehrschaden"] = {
356737,
},
["Narrenwette"] = {
356740,
356779,
},
["Kuhls Ersatzfedora"] = {
356742,
},
["Bezaubernder kleiner Hut"] = {
356743,
},
["Mount Speed Mod: Dragon Companion Speed Tier 1"] = {
356747,
},
["Mount Speed Mod: Dragon Companion Speed Tier 2"] = {
356748,
},
["Mount Speed Mod: Dragon Companion Speed Tier 3"] = {
356749,
},
["Waffe anpassen"] = {
356752,
356753,
},
["Qualerschaffungszauber für letzten Boss"] = {
356755,
},
["[DNT] Carry Stuff"] = {
356756,
367297,
},
["BFs Glitschglibber"] = {
356757,
357457,
},
["[DND] Oil Slicked"] = {
356761,
},
["[DNT] Carry Food Stuffs"] = {
356762,
},
["[DNT] Serve Food"] = {
356765,
},
["Schlundgebundenes Bollwerk"] = {
356804,
356805,
356807,
},
["Kutsche reparieren"] = {
356771,
},
["Schwingender Ring"] = {
356772,
356856,
},
["Faekontakt"] = {
356773,
356774,
},
["Gewonnene Wette"] = {
356778,
},
["[DND] Cosmetic - Spin Out"] = {
356787,
},
["Portal von Tazavesh"] = {
356792,
356793,
},
["Malganis Update Credit [DNT]"] = {
356797,
},
["Verlorene Wette"] = {
356799,
},
["Play Scene [DNT]"] = {
356800,
377238,
377398,
377400,
377430,
400708,
401051,
405187,
406111,
406135,
406136,
406137,
412521,
413102,
416080,
421280,
421869,
424453,
425148,
426326,
428069,
433274,
433529,
434123,
435400,
436050,
440712,
449893,
449902,
449903,
449904,
449905,
459822,
460653,
461334,
461458,
462923,
462925,
462927,
462928,
462943,
462944,
463952,
464238,
466558,
468611,
468678,
469170,
470980,
1215041,
1216396,
1217229,
1217687,
1217809,
1217814,
1218361,
1223136,
1224206,
1224986,
1225169,
1225874,
1232563,
1235138,
1239998,
1256095,
1264208,
1266499,
1271917,
1280214,
1281599,
},
["Grab Bunny [DNT]"] = {
356806,
},
["Verheerungsrufer"] = {
356809,
462076,
1256943,
1286123,
},
["Bewahrungsrufer"] = {
356810,
462078,
1256944,
},
["Frustrierte Trennung"] = {
356812,
},
["Rufer - Anfängliche Passivfähigkeit"] = {
356816,
},
["Bärenklauenmine"] = {
356821,
},
["Bärenklauenminenschaden"] = {
356823,
},
["[DNT] Arm VFX Right"] = {
356830,
},
["[DNT] Arm VFX Left"] = {
356832,
},
["[DNT] Summon Tauralus"] = {
356833,
356834,
},
["[DNT] Cancel Tauralus"] = {
356836,
},
["[DNT] Ping Tauralus"] = {
356837,
},
["Rausch der Schlacht"] = {
356838,
},
["[DNT] Area Trigger Visual"] = {
356839,
356841,
361642,
400938,
410817,
418411,
436813,
437459,
468793,
1239457,
1245548,
1251662,
1265514,
1269262,
1292134,
1293492,
1294196,
1302980,
1308782,
1312074,
},
["Maw Spirit (DNT)"] = {
356840,
},
["[DNT] Blood Stains"] = {
356842,
1232653,
},
["Explosive Schlundsphären"] = {
356853,
},
["Phylactery Revives Kel'Thuzad Cosmetic"] = {
356859,
356876,
356879,
},
["Abrockmusik"] = {
356860,
},
["North Side  Rename Spawn Spell"] = {
356864,
},
["Krachender Tod"] = {
356869,
},
["[DNT] Serve Drink"] = {
356866,
473534,
1226651,
},
["Runen der Herrschaft"] = {
356873,
},
["Play Movie and Despawn Summons"] = {
356874,
},
["Herz der Fae"] = {
356881,
},
["[DNT] Poorly Forged Security Credentials"] = {
356878,
},
["Flug genommen"] = {
356883,
},
["[DNT] Ghostly Appearance"] = {
356889,
},
["[DNT] RTC Maldraxxus"] = {
356891,
},
["Erschaffung des Siegels der Venthyr"] = {
356895,
},
["[DNT] Passable Forged Security Credentials"] = {
356899,
},
["initial Khaliiq RP done [DNT]"] = {
356909,
},
["Aufsichtskette"] = {
356932,
357691,
},
["Relikt abgeben"] = {
356931,
356935,
356937,
},
["Aus der Tiefe auftauchen"] = {
356945,
356946,
},
["Maw Lieutenant A Interaction Marker Dummy [DNT]"] = {
356947,
},
["Maw Lieutenant B Interaction Marker Dummy [DNT]"] = {
356948,
},
["Maw Lieutenant C Interaction Marker Dummy [DNT]"] = {
356949,
},
["Maw Lieutenant D Interaction Marker Dummy [DNT]"] = {
356950,
},
["Qual entfesseln"] = {
356951,
},
["Immerwährende Qual"] = {
356953,
},
["Schlundschemenritual"] = {
356956,
},
["Reliquiarsforschung"] = {
356960,
},
["Verbündete Tiere"] = {
356962,
},
["Schlundgebundener Zorn"] = {
356965,
},
["Andersweltlicher Zorn"] = {
356970,
},
["[DNT] Party Aura"] = {
356983,
},
["Zornerfüllter Sturm"] = {
356987,
},
["Kletterausrüstung"] = {
356998,
},
["[DNT] Customs Entrance Teleport"] = {
357004,
},
["Zorn verschlingen"] = {
357011,
357017,
},
["Anhaltende Erschütterung"] = {
357018,
357021,
357025,
},
["Lichtsplitterrückzug"] = {
357200,
357201,
},
["[DNT] Aura Update Interact"] = {
357022,
},
["[DNT] Ping The Gang"] = {
357024,
},
["[DNT] Ping: Main Console"] = {
357026,
},
["Hyperlichtbombe"] = {
357029,
},
["Jump to End Point [DNT]"] = {
357048,
},
["Herzerwärmend"] = {
357078,
},
["Schreie entfesseln"] = {
357090,
},
["Fleisch spalten"] = {
357091,
357239,
},
["[DNT] Kill Credit: Situation"] = {
357092,
},
["[DNT] Bear Credit"] = {
357093,
},
["Cosmetic - Carry Barrel"] = {
357099,
},
["Cosmetic - Carry Box"] = {
357100,
},
["Agonieernte"] = {
357125,
357127,
},
["Gefängniswärterketten"] = {
357128,
},
["Gabe des Monstrums"] = {
357141,
},
["Detecting (DNT)"] = {
357151,
},
["[DNT] Kill Credit: Tea Shenanigans Done"] = {
357156,
},
["Wü-Tee-nd"] = {
357158,
},
["[DNT] You Did It"] = {
357164,
},
["Ermächtigte Salve"] = {
357172,
357173,
357177,
},
["Odyn Wants Everyone Silent (DNT)"] = {
357175,
},
["[DNT] Ping Bear"] = {
357176,
},
["Energize (Fills in 70s) [DNT]"] = {
357178,
},
["Cancel Odyn Wants Everyone Silent (DNT)"] = {
357180,
},
["Doppeltechnik"] = {
357189,
1245677,
},
["Sternenverwundbarkeit"] = {
357700,
},
["Theotars Verkoster"] = {
357191,
},
["Marauder beschwören"] = {
357193,
},
["Cancel Auras for Quest on Abort  (DNT)"] = {
357195,
},
["Theotar Gossip (JDA)"] = {
357202,
},
["Empowered Flight (Forced)"] = {
357215,
},
["Chronolichtverstärker"] = {
357229,
},
["Pulsar Visual"] = {
357241,
},
["Steinhauerin beschwören"] = {
357244,
},
["Uther beschwören"] = {
357246,
366486,
},
["Mondbeere beschwören"] = {
357250,
},
["Paktverbündete versammeln"] = {
357251,
372041,
372042,
372043,
},
["Seele trinken"] = {
357270,
},
["[PH] Test Vehicle Summon"] = {
357264,
},
["[DND] Summon - Vehicle - A Triangle Car"] = {
357265,
},
["Drachenschwanzrundumtritt"] = {
357266,
},
["Zovaals Höllenfeuer"] = {
357269,
357273,
},
["Pulsar verschwinden lassen"] = {
357277,
},
["Todeskühle"] = {
357282,
357283,
450331,
},
["Energieschlitzen"] = {
357281,
1231759,
},
["[DNT] Ping Little Bear"] = {
357285,
},
["Geist von Ka-Sha"] = {
357318,
357326,
357335,
},
["Hitzetransfer"] = {
357294,
357297,
357303,
357304,
},
["[DNT] Test Spell"] = {
357296,
415647,
1294922,
},
["Isolierte Beute"] = {
357300,
357305,
357323,
388113,
},
["Nachtgleve"] = {
357320,
357322,
357529,
357671,
},
["Seelenflammenstrom"] = {
357327,
357328,
357329,
},
["Parhelionstrahlen"] = {
357336,
},
["[[DND] Summon Tracking Missile 1"] = {
357338,
},
["[DND] Summon Tracking Missile 2"] = {
357339,
},
["[DND] Summon Tracking Missile 3"] = {
357342,
},
["Flammen des Schicksals"] = {
357350,
357351,
357352,
},
["[DND] Summon Tracking Missile 1a - Area Trigger"] = {
357344,
},
["Parhelionstrahl"] = {
357346,
},
["Käfig des Kerkermeisters"] = {
357358,
},
["Feuriger Dreschflegel"] = {
357359,
357360,
357361,
},
["Phase: Hide Korthia Intro Players [DNT]"] = {
357368,
},
["[DND] Tracking Missile Damage Dummy Signal"] = {
357372,
},
["Urteil der Verbannung"] = {
357374,
357376,
357378,
357380,
357411,
},
["[DND] Target Lock"] = {
357375,
},
["Luxuszelle des Kerkermeisters"] = {
357383,
},
["Geheimnisse erschließen"] = {
357382,
},
["Flammende Schmiedesplitter"] = {
357389,
357390,
},
["Erstes Treffen mit Tal-Galan"] = {
357393,
},
["Entsetzliche Explosion"] = {
357394,
357397,
},
["Graf Denathrius' Überraschung!"] = {
357401,
},
["Disharmonischer Gesang"] = {
357404,
447521,
},
["Dirt Devil beschwören"] = {
357405,
},
["Battle Trak beschwören"] = {
357406,
},
["Havac beschwören"] = {
357407,
},
["Evolvierte Schlundpilze"] = {
357410,
},
["Stop Scaring [DNT]"] = {
357412,
},
["Start Scaring [DNT]"] = {
357413,
},
["Flammengeschmiedete Glut"] = {
357417,
},
["Ping Theotar: Summon [DNT]"] = {
357420,
},
["Ping Theotar: Desummon [DNT]"] = {
357421,
},
["Vision beschwören"] = {
357424,
},
["Vision auflösen"] = {
357425,
},
["Saaten des Feuers"] = {
357429,
357430,
},
["Ansteckendes Solo"] = {
357436,
1244563,
},
["Erste Feder des Provosten"] = {
357666,
},
["Hohle Wurzeln"] = {
357441,
357449,
},
["Hungernde Wurzeln"] = {
357442,
357443,
},
["[DNT] Artifact Creation"] = {
357444,
357456,
},
["So'leah Death Effects [DNT]"] = {
357446,
},
["Durch Glibber ins Schleudern geraten"] = {
357458,
},
["Minischattenreich"] = {
357460,
357463,
357470,
357474,
357475,
357476,
357477,
},
["Vollgefressen!"] = {
357461,
408747,
408750,
408751,
},
["Theotars immerwährendes Festmahl"] = {
357462,
},
["Verlangsamendes Feld"] = {
357464,
},
["Tal-Galans Gang"] = {
357465,
},
["KO-Streumine scharf"] = {
357466,
},
["KO-Streuminenschaden"] = {
357467,
},
["Ewig schlemmend"] = {
357469,
},
["[DND] KO Scatterpack Trigger"] = {
357471,
},
["Sternenreliktrequisite"] = {
357472,
},
["[DNT] Artifact Collection"] = {
357473,
},
["Schemenstaub"] = {
357478,
},
["[DNT] Sax"] = {
357484,
},
["Musikalische Fixierung"] = {
357485,
357572,
},
["Covenants Arrive (DNT)"] = {
357492,
},
["Anhaltende Paralyse"] = {
357495,
},
["Schutz der Schildwache"] = {
357502,
357504,
},
["Knochenfrostknall"] = {
357507,
},
["Trommelwirbel"] = {
357513,
357517,
412750,
},
["Knochenfrostgrab"] = {
357515,
358256,
358258,
358269,
},
["Seelenwandeln"] = {
357516,
},
["Anziehungskraft der Leere"] = {
357518,
},
["[DNT] Sticks"] = {
357519,
},
["[DNT] Guitar"] = {
357523,
},
["Legende der Animaquelle"] = {
357528,
358935,
358936,
358937,
358939,
},
["[DNT] Player Pings Emeni"] = {
357530,
},
["Verdammnisschwarm"] = {
357535,
357536,
357539,
357561,
},
["[DNT] Disassemble"] = {
357537,
},
["Kleine Monstrosität beschwören"] = {
357538,
},
["Maldraxxisches Relikt"] = {
357545,
},
["Kyrianisches Relikt"] = {
357548,
},
["Relikt der Wilden Jagd"] = {
357552,
},
["Relikt der Ernter"] = {
357562,
},
["Nächste Farbe"] = {
357563,
},
["Flammende Stulpen"] = {
357566,
},
["[DNT] Owl Visage"] = {
357568,
},
["[DNT] Emeni Clone Ping"] = {
357570,
},
["Stygisches Lauffeuer"] = {
357573,
357576,
357578,
},
["[DNT] Teleport to Font of Fealty"] = {
357579,
},
["Meisterschaft des Champions"] = {
357582,
},
["Brutalität des Champions"] = {
357584,
},
["Augen von Elune"] = {
357586,
},
["Elunes Urteil"] = {
357587,
},
["Schlummernde Waffen"] = {
357592,
357593,
357594,
},
["Vorherige Farbe"] = {
357599,
},
["Auswählen und beschwören"] = {
357600,
},
["Freiliegende Fäden des Schicksals"] = {
357602,
357611,
357612,
357613,
357614,
357615,
},
["Standhafter Belagerungsbrecher"] = {
357607,
},
["[DNT] Emeni Done Ping"] = {
357606,
},
["Schlundnebel"] = {
357622,
},
["Summon Test Bot"] = {
357624,
357625,
},
["Todeskälteausstoß"] = {
357631,
},
["[DNT] Hammering State"] = {
357637,
},
["Lichtparameter: Adamantgewölbe"] = {
357642,
},
["Uther Clone Active"] = {
357645,
},
["Uther Clone Despawned"] = {
357647,
},
["Jaina Clone Active"] = {
357648,
},
["Jaina Clone Despawned"] = {
357649,
},
["Nächstes Modell"] = {
357654,
},
["Vorheriges Modell"] = {
357655,
},
["Kristallsplitter schleudern"] = {
357658,
357659,
},
["Maintain: Dragon 1 [DNT]"] = {
357660,
},
["Summon: Dragon 1 [DNT]"] = {
357661,
},
["Bolvar Clone Active"] = {
357662,
},
["Bolvar Clone Despawned"] = {
357663,
},
["Kristallines Fleisch"] = {
357664,
357665,
},
["Glaskanone"] = {
357668,
372260,
390428,
},
["Pilz halten"] = {
357676,
},
["[DNT] Ping Lightning"] = {
357690,
},
["Executioner's Idle [DNT]"] = {
357694,
},
["Falling Boulder [DNT]"] = {
357695,
},
["Soulcage [DNT]"] = {
357696,
},
["[DNT] Spike Ball Death"] = {
357698,
359093,
359095,
365538,
},
["Channeling [DNT]"] = {
357699,
},
["[DNT] Spike Ball Precast Swirl"] = {
357702,
},
["Vulkanische Eruption"] = {
371789,
},
["[DNT] Spike Ball Teleport"] = {
357709,
},
["Kaskadierendes Grauen"] = {
357711,
},
["[DNT] Devourers Swarm"] = {
357713,
},
["[DNT] Anima Explosion"] = {
357717,
},
["[DNT] Intermission Cleanup"] = {
357718,
1218291,
},
["Blasphemie"] = {
364239,
},
["Letzter Schrei"] = {
359494,
},
["[DNT] Heat Gain"] = {
357737,
},
["Maw Power (Start at 15)  [DNT]"] = {
357744,
},
["[DND] RRR Set My Color"] = {
357746,
},
["Minigruezugzerstörer"] = {
357752,
},
["Siegel der Kyrianer"] = {
357753,
359839,
},
["[DNT] Al'dalil Exit with Bow"] = {
357756,
},
["Siegel der Venthyr"] = {
357767,
359818,
},
["Speed Talents Quests Clear"] = {
357770,
},
["Siegel der Nekrolords"] = {
357771,
359838,
},
["Siegel der Nachtfae"] = {
357772,
359828,
},
["[DND] Customizer - summon consoles"] = {
357774,
},
["Zerbrochener Spiegel"] = {
357778,
},
["Gromitschrei"] = {
357787,
},
["[DNT] Aldalil Arrives"] = {
357789,
},
["Speed Talent 1 Quest Flag"] = {
357790,
},
["Speed Talent 2 Quest Flag"] = {
357791,
},
["Speed Talent 3 Quest Flag"] = {
357792,
},
["Duration Talent Quest 1 Flag"] = {
357793,
},
["Duration Talent Quest 2 Flag"] = {
357794,
},
["Duration Talent Quest 3 Flag"] = {
357795,
},
["Duration Talent Quest Unlimited Flag"] = {
357796,
},
["Feuer von oben"] = {
357797,
359031,
},
["[DNT] Bounce Check"] = {
357800,
357801,
357802,
357803,
357804,
357805,
357806,
357807,
357808,
357809,
357909,
},
["Regenerativer Fungus"] = {
357814,
},
["Horn des Jägersmanns"] = {
357817,
357818,
},
["Anhänger des Märtyrers"] = {
357820,
358855,
},
["Märtyrertod"] = {
357821,
},
["Boss Spawn Battleroar - SOUND ONLY [DNT]"] = {
357822,
},
["Aufgeheizt"] = {
357823,
},
["Märtyrertod erlitten"] = {
357824,
},
["Phiole der Verzweiflung"] = {
357825,
357826,
},
["Hammer des Richturteils"] = {
357829,
357830,
},
["Hammer des Richturteils: Vertagung"] = {
357831,
},
["Worte der Reinheit"] = {
357833,
},
["Handbuch des unhöflichen Umgangs"] = {
357834,
},
["Unhöfliche Unterbrechung"] = {
357835,
},
["Tragbarer Futtertrog"] = {
357842,
},
["Siegel sammeln"] = {
357846,
},
["Stabilisierender Diamantalembik"] = {
357847,
},
["Signet des Anstachelns"] = {
357848,
},
["Anstachelnder Mut"] = {
357850,
},
["Diener tot"] = {
357851,
358114,
},
["Anstachelnd"] = {
357852,
},
["[DNT] I'ma Let You Finish But--"] = {
357854,
},
["Ermächtigung aktivieren"] = {
357857,
357861,
357868,
357874,
358804,
},
["Plündert mich!"] = {
357858,
},
["Tobende Streitaxt"] = {
357864,
357866,
357867,
},
["Seelenfäulestrom"] = {
357872,
357880,
},
["Seelenfäuleexplosion"] = {
357873,
357875,
357877,
357878,
357879,
},
["Siegel beschafft"] = {
357884,
},
["Kondensierte Animasphäre"] = {
357888,
},
["Podest des blanken Hochmuts"] = {
357894,
},
["Air: Summon Toy [DNT]"] = {
357893,
},
["Bröckelndes Bollwerk"] = {
357897,
357898,
},
["Zephyrs Halt"] = {
357899,
},
["Adaptives Rüstungsfragment"] = {
357902,
357972,
357973,
},
["Hat [dnt]"] = {
357904,
429583,
},
["Play RTC: Maw Escape Helya (DNT)"] = {
357906,
},
["[DNT] Password Remind"] = {
357910,
},
["Earth: Summon Toy [DNT]"] = {
357911,
},
["Irdene Bindung"] = {
357912,
357916,
},
["[DNT] Test Effect 1"] = {
357913,
357917,
},
["Stygisches Toben"] = {
357915,
},
["Schatzschnüfflergromit"] = {
357922,
357923,
357942,
357962,
357968,
357982,
359009,
359010,
},
["Hüpfende Raserei"] = {
357926,
357933,
},
["Fortschritt der Archivare"] = {
357930,
},
["Archivarskodex"] = {
357935,
},
["Erschaffungszauber"] = {
357937,
},
["Stygischer Regen"] = {
357950,
},
["Thrall Clone Active"] = {
357947,
},
["Thrall Clone Despawned"] = {
357948,
},
["Magierbannschutz"] = {
357955,
357956,
},
["Magierbann"] = {
357957,
},
["Water: Summon Toy [DNT]"] = {
357958,
},
["Water: Summon Toy (Summon) [DNT]"] = {
357960,
},
["Schlüpfrige Strömung"] = {
357965,
357974,
},
["Heimsuchende Ketten"] = {
357975,
358601,
},
["[DND] Test Vehicle - Summon Clone"] = {
357976,
},
["Schlüpfriger Wellenreiter"] = {
357978,
357989,
357997,
},
["Verschmelzende Energie"] = {
357981,
},
["Teleport to Odyn's Hall (DNT)"] = {
357999,
},
["[DNT] Cosmetic Smoke Pillar"] = {
358001,
},
["Entfesselter Seelensturm"] = {
358005,
358006,
},
["Fire: Summon Toy [DNT]"] = {
358010,
},
["Fokussierungsprisma"] = {
358016,
358019,
358022,
358036,
358141,
358142,
358143,
358145,
358150,
358151,
358152,
358153,
358156,
358157,
358158,
358159,
358163,
358166,
358172,
358173,
358174,
358175,
358176,
358177,
},
["[DND] Summon - Vehicle - B Muscle Car"] = {
358021,
},
["[DND] Summon - Vehicle - C Bug Car"] = {
358025,
},
["[DND] Summon - Vehicle - D Tank Car"] = {
358027,
},
["[DND] Summon - Vehicle - E Hover Car"] = {
358028,
},
["Schlundessenz"] = {
358031,
358032,
},
["Makelloses Schicksal"] = {
358035,
358037,
},
["Schlammlinge gerinnen"] = {
358040,
358043,
358044,
358045,
},
["[DNT] Fe'tajid Interact"] = {
358046,
},
["Reliktbrecher"] = {
358047,
358054,
},
["Schlundgebundenes Bombardement"] = {
358066,
},
["Siegel der Nachtfae beschwören"] = {
358071,
},
["Verfolgung des Schinders"] = {
358073,
358074,
358076,
358078,
},
["Siegel der Nekrolords beschwören"] = {
358077,
},
["Siegel der Kyrianer beschwören"] = {
358080,
},
["Siegel zeigen"] = {
358081,
},
["Siegel der Venthyr beschwören"] = {
358083,
},
["Player Running Back to Try Again (DNT)"] = {
358087,
},
["Foliant der winzigen Sünden"] = {
358309,
360416,
360423,
360431,
360433,
360446,
360556,
360558,
},
["Symphonie des Elends"] = {
358096,
358097,
},
["[DNT] Bounty Escapes"] = {
358099,
},
["Siegel beschafft (Ende der Kanalisierung)"] = {
358100,
},
["Graunebel"] = {
358104,
},
["Vorkaischuss"] = {
358115,
},
["Progenitorschmiede"] = {
358128,
358132,
358133,
359692,
359693,
362389,
},
["[DNT] Cage up"] = {
358129,
},
["Surfing [DNT]"] = {
358137,
},
["Surfing: Tuskarr [DNT]"] = {
358138,
},
["Fokussierungsprisma fallen lassen"] = {
358139,
},
["Tal-Galan and Ve'nari RP Heard"] = {
358146,
},
["RP Chat Bubble on Tal-Galan"] = {
358148,
},
["Interact (Summon Surfboard) [DNT]"] = {
358149,
},
["Kael'thas and Accuser RP Heard"] = {
358161,
},
["RP Chat Bubble on Kael'thas"] = {
358162,
},
["Teleport to Danica After Fight (DNT)"] = {
358169,
},
["Klingen der Banshee"] = {
358182,
},
["[DNT] Missile Visuals to Guardians"] = {
358186,
358187,
},
["Verbleibendes Phantasma"] = {
358193,
358194,
358195,
},
["Brennende Sense"] = {
358196,
},
["Sengende Sense"] = {
358197,
},
["Schwarze Hitze"] = {
358198,
},
["[DNT] Vent Precast Visual"] = {
358200,
},
["[DNT] Vents Controller Aura"] = {
358201,
},
["Meister des Blasebalgs"] = {
358203,
},
["Schlundgeschmiedete Waffe"] = {
358206,
358207,
358217,
358218,
358221,
358222,
},
["Schlundgeschmiedete Hellebarde"] = {
358208,
358209,
358210,
},
["Schlundgeschmiedete Klinge"] = {
358211,
358212,
},
["[DNT] Auto-Attack Replacement"] = {
358213,
},
["[DNT] Blue Smoke"] = {
358233,
426453,
},
["[DNT] Smoke"] = {
358237,
},
["Knorkes Wellenreiterbrett"] = {
358244,
},
["Firims Kernanzapfer"] = {
358248,
358275,
359562,
359681,
359682,
359683,
360523,
360534,
360540,
360559,
360563,
363366,
363375,
363381,
363389,
363391,
363395,
363397,
363401,
365584,
366760,
366764,
},
["Interact (Summon Restless Wave) [DNT]"] = {
358249,
},
["Adamant Vaults Bonus Toast"] = {
358253,
},
["Use Attack Fist 1H Off"] = {
358257,
},
["Gleichgewicht wiederfinden"] = {
358263,
},
["Stand anpassen"] = {
358266,
},
["Geflüster der Ewiglebenden"] = {
358277,
},
["Zusammensetzen"] = {
358278,
405896,
1272104,
},
["Ruhelose Wellen"] = {
358280,
},
["See Reward [DNT]"] = {
358282,
},
["Reward Received [DNT]"] = {
358283,
},
["[DNT] Sound Success"] = {
358287,
358288,
358289,
358290,
358291,
420233,
420391,
},
["[DNT] Sound Fail"] = {
358292,
358293,
358294,
358295,
358296,
},
["Energieerschöpfung"] = {
358301,
},
["Ping Ve'nari To Move (DNT)"] = {
358304,
},
["Accelerando!"] = {
358311,
359019,
},
["\"Geliehene\" Macht"] = {
358320,
},
["Play IGC Scene [DNT]"] = {
358324,
},
["Vortex des Leidens"] = {
358333,
358337,
},
["Left Arena of Glory (DNT)"] = {
358335,
},
["Cosmetic - ReadySpellDirected Breakable (Water)"] = {
358340,
},
["[DNT] Capture Visual Drab Gromit"] = {
358341,
},
["Brutale Stacheln"] = {
358360,
},
["Störschrei"] = {
358344,
384365,
384367,
},
["[DNT] Strength to Weakness Abandon"] = {
358346,
},
["Überwältigendes Schmettern"] = {
358348,
},
["Bildnis der Qual"] = {
358358,
358359,
358361,
},
["Wirbelnde Geißel"] = {
358373,
358615,
358649,
},
["[DNT] Heirmir Teleport"] = {
358377,
},
["Cancel Aura - Movie"] = {
358378,
},
["channel beam visual [dnt]"] = {
358381,
},
["Ability Callout Enter Phase Start 01"] = {
358383,
},
["Summon Death Gate - Sound Only"] = {
358387,
},
["Ability Callout Enter Phase Start 02"] = {
358389,
},
["Ability Callout Enter Phase Start 03"] = {
358391,
},
["Ability Callout Phase End 01"] = {
358392,
},
["Ability Callout Phase End 02"] = {
358393,
},
["Ability Callout Phase End 03"] = {
358394,
},
["Zerschmetternde Hufe"] = {
358396,
},
["Despawn Swagsnout Gromit (DNT)"] = {
358397,
},
["Seltsame Vision"] = {
358399,
},
["Ability Callout Phylactery Destroyed 01"] = {
358400,
},
["[DNT]Imposter Clean Up"] = {
358401,
},
["Fishing (Cosmetic)"] = {
358402,
},
["Ability Callout Phylactery Destroyed 02"] = {
358405,
},
["Ability Callout Dark Evocation 01"] = {
358406,
358513,
},
["Ability Callout Dark Evocation 02"] = {
358407,
358559,
},
["Ability Callout Demolish 01"] = {
358408,
},
["Ability Callout Demolish 02"] = {
358409,
},
["Channel: Lava (CustomSpell03) [DNT]"] = {
358413,
},
["Powerup: Summon Lava Orb [DNT]"] = {
358414,
},
["Powerup: Drop Lava Orb [DNT]"] = {
358415,
},
["Slowing Field"] = {
358416,
},
["Channel: Lava Orb (Can Move) [DNT]"] = {
358417,
378432,
},
["Channel: Lava to Target (Orb) [DNT]"] = {
358418,
},
["Channel: Lava Orb (From Ground) [DNT]"] = {
358419,
},
["Ability Callout Frost Blast 01"] = {
358420,
},
["Ability Callout Frost Blast 02"] = {
358421,
},
["Channel: Sleep Zzz (With Aggro Change) - Head"] = {
358422,
},
["Mystisches Wasser trinken"] = {
358432,
},
["Gefallene Reiter"] = {
358446,
},
["Seelengeschmiedeter Glutsturm"] = {
358454,
},
["Gefallener Reiter"] = {
358456,
358467,
},
["Ability Callout Glacial Wrath 01"] = {
358457,
},
["Ability Callout Glacial Wrath 02"] = {
358458,
},
["9.1 - Torghast Raid - Encounter - Tarragrue - SOUND ONLY [DNT]"] = {
358469,
},
["9.1 - Torghast Raid - Encounter - Eye - SOUND ONLY [DNT]"] = {
358470,
},
["9.1 - Torghast Raid - Encounter - The Nine - SOUND ONLY [DNT]"] = {
358471,
},
["9.1 - Torghast Raid - Encounter - Garrosh Dormazain - SOUND ONLY [DNT]"] = {
358472,
},
["9.1 - Torghast Raid - Encounter - Fatescribe - SOUND ONLY [DNT]"] = {
358473,
},
["9.1 - Torghast Raid - Encounter - Ner'zhul - SOUND ONLY [DNT]"] = {
358474,
},
["9.1 - Torghast Raid - Encounter - Painsmith - SOUND ONLY [DNT]"] = {
358476,
},
["9.1 - Torghast Raid - Encounter - Kel'Thuzad - SOUND ONLY [DNT]"] = {
358478,
},
["Schreckliche Woge"] = {
358483,
},
["9.1 - Torghast Raid - RP - SOUND ONLY [DNT]"] = {
358487,
},
["9.1 - Torghast Raid - Trash - SOUND ONLY [DNT]"] = {
358489,
},
["9.1 - Torghast Raid - MiniBoss - SOUND ONLY [DNT]"] = {
358490,
},
["9.1 - Torghast Tower - MiniBoss - SOUND ONLY [DNT]"] = {
358491,
},
["9.1 - Torghast Tower - RP - SOUND ONLY [DNT]"] = {
358492,
},
["9.1 - Torghast Tower - Trash - SOUND ONLY [DNT]"] = {
358493,
359213,
},
["[DNT] The Fatescribe Revealed RTC"] = {
358500,
},
["Ability Callout Howling Blizzard 01"] = {
358502,
},
["Ability Callout Howling Blizzard 02"] = {
358503,
},
["Ability Callout Oblivion's Echo 01"] = {
358507,
},
["Ability Callout Oblivion's Echo 02"] = {
358508,
},
["[DNT] Summon Taxi"] = {
358509,
358639,
446629,
},
["[DNT] Create Greater Phial"] = {
358512,
},
["Ability Callout Onslaught of the Damned 01"] = {
358514,
},
["Ability Callout Onslaught of the Damned 02"] = {
358515,
},
["Explodierendes Licht"] = {
358529,
358531,
358533,
358536,
358537,
},
["Tapfere Lanzen"] = {
358530,
358799,
},
["Jaina Conversation Post-RTC"] = {
358542,
},
["Erhöhte Reliktbeute"] = {
358545,
361848,
361850,
},
["Kill Credit: Compass Examined"] = {
358547,
},
["Aufzug"] = {
358551,
},
["[DNT] Summon Pari"] = {
358554,
},
["Mi Obet"] = {
358555,
364807,
364809,
364810,
364817,
},
["[DNT] Dock Introductions"] = {
358557,
},
["Harsche Unterweisung"] = {
358564,
358566,
358568,
358570,
358572,
},
["Sicherheitsscan"] = {
358563,
358599,
},
["Täuschender Doppelgänger"] = {
358576,
},
["Sturm des Auflösers"] = {
358584,
},
["[DNT] Dominated"] = {
358591,
},
["Blitzende Klinge"] = {
358593,
358594,
358595,
420002,
420003,
420004,
},
["[DNT] Kleia Title Change"] = {
358597,
},
["Animaentladung"] = {
358603,
358606,
},
["Reset Ritual on Quest Abandon [DNT]"] = {
358605,
},
["Hallende Schreie"] = {
358614,
},
["Zehrende Bürde"] = {
358636,
},
["Schwebendes Gebräu"] = {
358643,
},
["Ausverkauft"] = {
358647,
358650,
},
["[DNT] Nadjia Clone Ping"] = {
358651,
},
["Peiniger besiegt"] = {
358652,
},
["[TEMP] Flight"] = {
358658,
},
["[DNT] Placeholder"] = {
358659,
},
["Tormentor Defeated Complete Quest"] = {
358664,
},
["[DNT] Generic Spell"] = {
358676,
358677,
358678,
359460,
359461,
359485,
359735,
359736,
367539,
367540,
367541,
367542,
367543,
367544,
367545,
367546,
367547,
367548,
1288183,
1288898,
},
["Sühne des Gefallenen Königs"] = {
358683,
},
["Seelendunkelheit"] = {
358690,
358692,
},
["Seelenwut"] = {
358691,
358693,
},
["Schattennähren"] = {
358698,
359262,
359264,
359266,
},
["Schneller Biss"] = {
358725,
},
["[DNT] De-level Keystone"] = {
358754,
360058,
418452,
},
["Channel: Earth Orb (From Ground) [DNT]"] = {
358757,
},
["Zerschmetterte Bestimmung"] = {
388116,
},
["Wütender Wirbelwind"] = {
358762,
358763,
},
["Schäumender Hunger"] = {
358764,
358765,
},
["[DNT] VO Area Trigger"] = {
358768,
},
["Bindungen des Elends"] = {
358773,
358774,
358775,
358776,
358777,
},
["[DNT] Target Check"] = {
358778,
358779,
358781,
358880,
358881,
451806,
},
["Bindung des Elends"] = {
358780,
358782,
},
["[DNT] Set Keystone Map: The Necrotic Wake"] = {
358790,
},
["Check for Players - 60 Yards"] = {
358792,
358824,
},
["Orkus beschwören"] = {
358793,
358795,
},
["Xira die Hinterlistige"] = {
358796,
358797,
358798,
},
["[DNT] Set Keystone Map: Plaguefall"] = {
358808,
},
["[DNT] Set Keystone Map: Mists of Tirna Scithe"] = {
358809,
},
["[DNT] Set Keystone Map: Halls of Atonement"] = {
358810,
},
["[DNT] Set Keystone Map: Spires of Ascension"] = {
358811,
},
["[DNT] Set Keystone Map: Theater of Pain"] = {
358812,
},
["[DNT] Set Keystone Map: De Other Side"] = {
358813,
},
["[DNT] Set Keystone Map: Sanguine Depths"] = {
358814,
},
["[DNT] Create Rack Area Trigger"] = {
358818,
},
["Quests markieren"] = {
358819,
394351,
412645,
423727,
423729,
427527,
1214772,
1270177,
1301616,
1301623,
1301627,
1309884,
1311819,
},
["Cosmetic - Hearts Zzz"] = {
358826,
},
["[DNT] Eye Death"] = {
358838,
},
["[DNT] Ping Heart"] = {
358846,
},
["[DNT] Anvil Visual Stuff"] = {
358849,
359363,
},
["Anhänger: Ben Howell"] = {
358850,
},
["Der Rundblick des Auges"] = {
358866,
},
["Gurki"] = {
358882,
},
["Oswald"] = {
358883,
},
["Sassafras"] = {
358884,
},
["Goblin"] = {
358885,
},
["Waffel"] = {
358887,
},
["Pfannkuchen"] = {
358888,
},
["Unvollkommenes Allheilmittel"] = {
358889,
358890,
358891,
},
["Trank der Unsichtbarkeit"] = {
358900,
463362,
},
["Phiole mit Nurgashs Blut"] = {
358901,
},
["[DNT] Generic Door Collision Safety"] = {
358902,
},
["Die Geschichte von Maldraxxus"] = {
358903,
},
["Denathrius' privates Tagebuch"] = {
358904,
},
["Ballen mit kyrianischem Hellgarn"] = {
358906,
},
["Teller mit reifen Purianfrüchten"] = {
358907,
},
["Kleias besonderer Kuchen"] = {
358908,
},
["Dämonenschädel"] = {
358909,
},
["Knochen von Mortanis"] = {
358910,
},
["Jadebrocken"] = {
358911,
},
["Auge von Valinor"] = {
358912,
},
["Vulperaflöte"] = {
358913,
},
["Harfe von Marasmius"] = {
358914,
},
["Aromatische Gewürze"] = {
358915,
},
["Myzas Spezialgewürz"] = {
358916,
},
["Ausbalanciertes Schwert"] = {
358917,
},
["Perfekte Replik von Remornia"] = {
358918,
},
["[DNT] Hammer"] = {
358923,
359060,
359061,
1314195,
},
["[DNT] Encounter Success Sound/Music"] = {
358924,
},
["[DNT] Encounter Fail Sound/Music"] = {
358925,
},
["JZB Test - AT - Level 01"] = {
358932,
},
["[DNT] Scene 11 - Conversation"] = {
358942,
},
["JZB Test - AT - Re-direct"] = {
358946,
},
["Zurück in den Staub"] = {
358948,
},
["JZB Test - AT - Level 02"] = {
358949,
},
["JZB Test - AT - Level 03"] = {
358950,
},
["JZB Test - AT - Self Damage"] = {
358955,
},
["JZB Test - AT - Self Damage Trigger"] = {
358956,
},
["Hide [DNT]"] = {
358957,
363702,
395374,
},
["Ewige Folter"] = {
358963,
},
["[DNT] OOC Visual"] = {
358984,
},
["[DPT] Unsichtbarkeitsprüfung"] = {
358987,
},
["JZB Test - AT - Level 04"] = {
359000,
},
["JZB Test - AT - Level 05"] = {
359001,
},
["JZB Test - AT - Player Damage"] = {
359008,
},
["[DNT] Raid Warning"] = {
359021,
359022,
359023,
359024,
},
["Kosmetischer Mittlerenergieschild"] = {
359026,
},
["Drachenbegleiter springt hoch"] = {
359029,
},
["Firims Motivator"] = {
359047,
359055,
359088,
363057,
363064,
363069,
},
["Bodenausbruch"] = {
359041,
1242556,
1242587,
1242588,
},
["JZB Test - Area Trigger Ricochet Object"] = {
359043,
},
["Motiviertes Automa"] = {
359044,
363085,
},
["Kill Credit - POI (+ Conversation) [DNT]"] = {
359048,
},
["Q01 Conversation"] = {
359049,
375714,
},
["JZB Test - Area Trigger Ricochet - Visual Hit"] = {
359050,
},
["Test Aura - Purple Flame"] = {
359052,
},
["Test Aura - Purple Flame (No Icon)"] = {
359054,
},
["Gefüllt"] = {
359057,
359071,
359725,
},
["Geschosse abbrechen"] = {
359059,
},
["Ewigkeitswoge"] = {
431251,
},
["Kontrollierte Automahülle"] = {
359074,
359075,
359737,
359738,
359739,
359740,
},
["Smoke Bomb [DNT]"] = {
359080,
},
["Zeichen der Legion"] = {
359082,
},
["[DND] RRR Set My Name - Car A"] = {
359083,
},
["[DND] RRR Set My Name - Car B"] = {
359084,
},
["[DND] RRR Set My Name - Car C"] = {
359085,
},
["[DND] RRR Set My Name - Car D"] = {
359086,
},
["[DND] RRR Set My Name - Car E"] = {
359087,
},
["[PH] Worm Boss Phase"] = {
359094,
},
["Gefallener Ansturm"] = {
359096,
},
["[DNT] Credit: Nu-arak"] = {
359097,
},
["[DNT] Activate GCD"] = {
359115,
391221,
},
["Broker Carry Crate Aura"] = {
359120,
},
["[DNT] Kill Credit to Player Only"] = {
359121,
359814,
360359,
440036,
443567,
443797,
443798,
},
["Al'firim"] = {
359125,
},
["Saezurah"] = {
359126,
},
["[DNT] Ping: Automa Console"] = {
359127,
},
["[DNT] Ping: Pari Defended"] = {
359130,
},
["[DNT] Credit: Main Console"] = {
359131,
},
["Kill Credit: Q5 Visit [DNT]"] = {
359133,
},
["Open Window: Black Dragon - Assault Tent [DNT]"] = {
359136,
},
["Contribute: Writ of Construction (1) [DNT]"] = {
359137,
},
["Kosmische Gruften 1"] = {
359139,
},
["Kosmische Gruften"] = {
359140,
359141,
359268,
},
["Need: Resource 1 [DNT]"] = {
359142,
},
["Kosmische Gruften 2"] = {
359143,
},
["Ping Add"] = {
359145,
},
["[DNT] Credit: Pari Defended"] = {
359146,
},
["Bestiariumsphase"] = {
359148,
},
["Nicht autorisiert"] = {
359149,
},
["[PH] Test: Summon"] = {
359153,
359157,
359161,
359162,
359200,
},
["Seelenleck"] = {
359154,
},
["Choice: Black Dragon - Assault Forge [DNT]"] = {
359155,
},
["Choice: Black Dragon - Assault Barricade [DNT]"] = {
359160,
},
["Objective: Ritual [DNT]"] = {
359165,
},
["Blockadenbrecherschild"] = {
359166,
},
["Wilde Welle"] = {
359179,
},
["Summon: Baron Flaka [DNT]"] = {
359186,
},
["Contribute: Tempered Djaradin Steel (5) [DNT]"] = {
359207,
},
["Angriff auf die Drachenfluchfestung"] = {
359214,
},
["Reihenquälung"] = {
359215,
},
["Lavabelagerung"] = {
359216,
359217,
},
["Obsidiangranaten"] = {
359218,
},
["Belagerungsschmied Thrasix"] = {
359219,
},
["Obsidiansprengstoff"] = {
359220,
359221,
},
["Bolstering Visual [DNT]"] = {
359223,
359224,
},
["Open Window: Explorer- Climbing Gear (Dirt) [DNT]"] = {
359225,
},
["Looted Chest [DNT]"] = {
359227,
367344,
},
["Neugieriger Kristallschnüffler"] = {
365064,
},
["Dunkler Vombata"] = {
365065,
},
["Geschmückter Vombata"] = {
365068,
},
["Lanze"] = {
359233,
359257,
361324,
365281,
368951,
374859,
},
["Magmakönig Darjonic"] = {
359234,
},
["Rückgewinnungsform"] = {
359235,
360859,
362610,
419938,
},
["Verlagerungsform"] = {
359236,
361557,
368950,
},
["Open Window: Blue Dragon - Teleport [DNT]"] = {
359239,
},
["Konstruktionsprisma"] = {
359240,
},
["Gefäßstrahl"] = {
359245,
359254,
},
["Späherteleportationsnetzwerk"] = {
359246,
},
["Aufgedeckt abbrechen"] = {
359255,
359256,
},
["[DNT] Proto Avian Periodic Bird Call - Sound Only"] = {
359259,
},
["Fokussierte Desintegration"] = {
359270,
1282110,
},
["Kosmische Gruften 4"] = {
359267,
},
["[DNT] Generic - Wind Channel Omni"] = {
359272,
},
["[DNT] Generic - Wind Missile with Precast"] = {
359273,
},
["[DNT] Generic - Wind Missile with Precast, Drunken"] = {
359274,
},
["Gemarterter Zerethhirsch"] = {
365042,
},
["Todesläufer"] = {
365045,
},
["Genesispartikel"] = {
359281,
},
["[DNT] Kill Credit: Scryer"] = {
359283,
},
["Protoformgitter manifestieren"] = {
359314,
},
["Central Circle Area Trigger Test"] = {
359331,
},
["Pillar Hole Area Trigger Test"] = {
359332,
},
["Leerer Steinsuppenkessel"] = {
359340,
364567,
364608,
},
["Konstruktionsfenster: Steinsuppenkessel"] = {
359335,
},
["Dekonstruktion"] = {
360246,
},
["Contribute Ingredients - Stone Soup (DNT)"] = {
359342,
359924,
359925,
359927,
},
["Rekonstitutionsfeld"] = {
359343,
},
["[DND] Dance Crew A - Represent!"] = {
359344,
},
["[DND] Dance Crowd Cheer"] = {
359345,
},
["[DNT] Kodah Conversation"] = {
359351,
},
["[DND] Dance Crew B - Represent!"] = {
359352,
},
["[DND] Dance Crew C - Represent!"] = {
359353,
},
["[DNT] Sound Test - LotP Spell Attachment"] = {
359358,
},
["Deckenstrahl"] = {
359360,
},
["Bronzeflügelvespid"] = {
365047,
},
["Credit - Animaflow Used  [DNT]"] = {
359365,
},
["Summ"] = {
365048,
},
["Geschmiedeter Tückenflügler"] = {
365049,
},
["[DNT] Send Big Jellyfish Rise Event"] = {
359370,
},
["[DNT] Progenitor Hologram"] = {
359371,
360293,
},
["Schlundadaptierter Raptora"] = {
365051,
},
["Raptorasturzflieger"] = {
365052,
},
["Bronzener Helicid"] = {
365073,
},
["Gescheiterter Flitzopodenprototyp"] = {
365074,
},
["Scharlachroter Helicid"] = {
365076,
},
["[DNT] CastReagentSpell"] = {
359382,
},
["Schlundgebundene Barriere"] = {
359386,
},
["[DND] Kill Credit: Easy Pass"] = {
359388,
},
["[DND] Kill Credit: Easy Victory"] = {
359389,
},
["[DND] Kill Credit: Medium Pass"] = {
359390,
},
["[DND] Kill Credit: Medium Victory"] = {
359391,
},
["[DND] Kill Credit: Hard Pass"] = {
359392,
},
["[DND] Kill Credit: Hard Victory"] = {
359393,
},
["[DND] Kill Credit: Fail"] = {
359394,
},
["Genesiskrabbler"] = {
365055,
},
["Tarachnidenkriecher"] = {
365056,
},
["Unergründlicher Krabbler"] = {
365057,
},
["Göttlicher Kuss von Ohn'ahra"] = {
395644,
},
["[DNT] Summon Ambusher"] = {
359411,
396863,
397619,
405873,
1255841,
1256128,
1256220,
1267174,
},
["Goldplattenbufonid"] = {
365058,
},
["Pelagos"] = {
359416,
359417,
365838,
365839,
},
["Aura to check for grouped interact(DNT)"] = {
359418,
},
["[DND] Automa Core"] = {
359419,
},
["Eindämmungsfalle"] = {
359446,
359447,
359451,
359452,
360395,
360396,
360615,
365811,
368774,
1218998,
1219003,
1219029,
1219031,
},
["Automakern"] = {
359427,
359982,
359983,
},
["[DNT] Ping Clones 2"] = {
359443,
},
["TEST [DNT]"] = {
359444,
},
["credit [DNT]"] = {
359448,
359449,
},
["Vezzeran Teleport [DNT]"] = {
359450,
},
["Forschungsdaten gesammelt"] = {
359456,
},
["[DNT] Sorceress MC Immunity"] = {
359457,
},
["Tanzmaschine"] = {
359466,
359468,
},
["Play IGC: Anduin"] = {
359476,
359477,
367159,
},
["Herrschaftskern"] = {
359480,
359481,
359483,
359484,
361110,
},
["[DNT] Generic Primus Image Shader"] = {
359482,
},
["Fugalisches Protoschloss"] = {
359488,
366046,
366108,
},
["Massenmahlung - Erste Blume"] = {
359490,
},
["Massensondierung von Progenium"] = {
359492,
},
["[DNT] Test Sound Progenitor Nova"] = {
359497,
},
["[DNT] Test Sound Progenitor Big Cone"] = {
359498,
},
["[DNT] Wave Event Cover"] = {
359501,
},
["[DNT] Ping Actors"] = {
359504,
359628,
412749,
},
["[DNT] Broker Flare Area Trigger"] = {
359506,
},
["[DNT] Ping Taelia"] = {
359508,
},
["Anima Cell Spawn Cover [DNT]"] = {
359509,
},
["Helm der Herrschaft"] = {
359513,
359591,
359691,
363749,
},
["[DNT] Fight Me"] = {
359516,
},
["[DNT] Ping Darion"] = {
359519,
361406,
361408,
},
["Ziel anpingen"] = {
359527,
359697,
363153,
444293,
},
["[DNT] Accept Quest Conversation"] = {
359529,
},
["Schöpfungskatalysator"] = {
359534,
368843,
368966,
368967,
368968,
},
["Schöpfungskatalysator 1"] = {
359535,
},
["Schöpfungskatalysator 2"] = {
359536,
},
["Abschreckendes Schmettern"] = {
359538,
},
["[DNT-TEST] Leg Day"] = {
359540,
},
["[DNT-TEST] Temporary Death Screen Effect"] = {
359541,
},
["[DNT-TEST] Time To Save Friends!"] = {
359542,
},
["Auswendig lernen"] = {
359543,
362082,
362095,
362098,
362101,
367488,
},
["Erfülltes Bollwerk"] = {
359544,
359547,
359567,
},
["[DNT] First Fragment"] = {
359563,
359564,
359583,
},
["[DNT] Second Fragment"] = {
359568,
359569,
359586,
},
["[DNT] Third Fragment"] = {
359570,
359572,
359588,
},
["Späherkarte - Torghastauswahl abgeschlossen"] = {
359574,
},
["[DNT] Cancel All Fragments"] = {
359576,
},
["[DNT] Cancel First Fragment"] = {
359577,
},
["[DNT] Cancel Second Fragment"] = {
359578,
},
["[DNT] Cancel Third Fragment"] = {
359579,
},
["Schlundsprung nach Torghast"] = {
359581,
359582,
},
["JDP - Test - Enchants"] = {
359584,
},
["Eingabe"] = {
359585,
},
["Blutiges Picken"] = {
359587,
366075,
},
["[DNT] Ping Librarian"] = {
359589,
359598,
},
["Deresolution"] = {
359590,
359610,
359687,
359694,
360375,
364345,
364391,
},
["[DNT] Ping Clones in Site Vo"] = {
359594,
},
["[DNT] Add Helm Aura"] = {
359595,
},
["[DNT] Award Kill Credit"] = {
359597,
371645,
405856,
407132,
407140,
407673,
414622,
419847,
421803,
422395,
423524,
465495,
468507,
1213281,
1213775,
1213800,
1225829,
},
["Teleport nach Oribos"] = {
359602,
},
["[DNT] Cancel Helm Override"] = {
359603,
},
["Kill Credit: Destroy Rubble 1 [DNT]"] = {
359611,
},
["Kill Credit: Destroy Rubble 2 [DNT]"] = {
359613,
},
["Ping Worker Automa [DNT]"] = {
359614,
},
["Kill Credit: Destroy Rubble 3 [DNT]"] = {
359615,
},
["[DNT] Progenitor Barrier"] = {
359616,
},
["[DNT] Ping Bolvar"] = {
359619,
359646,
},
["Verdorrender Hieb"] = {
359629,
361415,
361435,
},
["Wissenskonsole"] = {
359636,
},
["[DNT] Summon Bolvar's Memories"] = {
359645,
364702,
364704,
364705,
364706,
364710,
364711,
},
["[DNT] Rana Frightened"] = {
359652,
},
["[DNT] Reforge the Helm"] = {
359654,
},
["Aegis der Sturmfresserin"] = {
359655,
369431,
},
["Ve'nish Flee at Max Level (DNT)"] = {
359656,
},
["Mal des Handwerkers IV"] = {
359661,
359662,
359663,
359664,
359665,
359666,
},
["Mal des Handwerkers der Ersten"] = {
359669,
359670,
359671,
359672,
359673,
359674,
},
["[DNT] Pick Up Package"] = {
359676,
369124,
},
["Ausrüstungszauber"] = {
359678,
359719,
360131,
},
["Schildverstärkungsset"] = {
359679,
},
["Kill Credit: Q5 Door [DNT]"] = {
359695,
},
["Geschädigt"] = {
359696,
364440,
},
["Rudiment der Ewigen"] = {
359700,
359701,
359702,
359703,
},
["Progenityper"] = {
359705,
},
["{DNT} Cancel Shield Repair Aura"] = {
359707,
},
["[DNT] First Complex"] = {
359709,
},
["Beschwören: Schlundgebundener Riese"] = {
359711,
359712,
},
["Door Shield [DNT]"] = {
359718,
},
["Lichtsplitterstrahl"] = {
360977,
360990,
361298,
364317,
367144,
},
["[DNT] Cancel Helm of Domination"] = {
359721,
},
["[DNT] Cancel Summoned Giant"] = {
359722,
},
["[DNT] Ping Summoned Giant"] = {
359723,
},
["Auf Kbato reiten"] = {
359730,
},
["Verlangsamendes Stampfen"] = {
359733,
},
["Kraterexplosion"] = {
360010,
},
["Zertrümmerndes Schmettern"] = {
359743,
},
["Schallender Angriff"] = {
359749,
359750,
360064,
},
["Quest Launch - Ch 6 Breadcrumb Quest Name TBD [DNT] - DEPRECATED"] = {
359753,
},
["Periodic Push - Breadcrumb Name TBD (DNT)"] = {
359754,
},
["[DNT] Damage Reduction"] = {
359757,
359759,
},
["[DNT] Kill Credit to Player"] = {
359758,
},
["Steingeborenen platzieren"] = {
359762,
},
["Kbato-Kai"] = {
359763,
},
["Pocopocs Skarabid"] = {
359766,
},
["[DNT] The Prince's Carriage - Clean Up"] = {
359767,
},
["Push Quest 2 [DNT]"] = {
359769,
},
["Gefräßiges Eingraben"] = {
359770,
359777,
364893,
366399,
},
["Bestienlabyrinthjagd"] = {
359772,
},
["[DNT] Ping Wave Controller"] = {
359773,
365507,
},
["[DNT] Ongoing Wave"] = {
359774,
365508,
366169,
407180,
},
["[DNT] Wave 2 Complete"] = {
359775,
365512,
473500,
},
["[DNT] Wave 4 Complete"] = {
359776,
365514,
473516,
},
["Ephemerastaub"] = {
360104,
},
["[DNT] The Nathrezim - Mal'Ganis Fight Trigger"] = {
359780,
},
["[DNT] Warning Aura B"] = {
359782,
},
["[DNT] Ping Wave Controller- Wave Complete"] = {
359783,
},
["[DNT] Mal'Ganis Defeat - Force Cast"] = {
359784,
},
["[DNT] Warning Aura A"] = {
359787,
},
["Hydraulik, mittel auf niedrig"] = {
359788,
},
["Hydraulik, niedrig auf mittel"] = {
359789,
},
["Hydraulik, mittel auf hoch"] = {
359790,
},
["Aufgeladener Kern"] = {
359792,
359800,
359803,
360027,
},
["Hydraulik, hoch auf mittel"] = {
359795,
},
["Hydraulik, niedrig auf hoch"] = {
359796,
},
["Quest Launch - Ch 7 Breadcrumb Quest  \"Our Only Hope\" (MDE)"] = {
359798,
},
["Periodic Push - Breadcrumb Name \"Our Only Hope\""] = {
359799,
},
["Hydraulik, hoch auf niedrig"] = {
359802,
},
["[DNT] Second Complex"] = {
359806,
},
["[DNT] Third Complex"] = {
359807,
},
["[DNT] Dust Aura Trigger"] = {
359808,
},
["Bedrohliche Aura"] = {
359815,
364874,
},
["Traumflug"] = {
362362,
},
["Progenitorgewächs"] = {
359822,
362574,
364363,
},
["Selbst auflösen"] = {
359825,
359827,
359840,
359864,
359865,
359885,
359887,
360401,
360402,
360546,
},
["Progenitor Bot Area Trigger - Damage"] = {
359830,
},
["Pocopocs Tarachnid"] = {
359831,
},
["9.2 Kugel tragen"] = {
359832,
},
["Progenitorbot verlassen (Teleport)"] = {
359833,
},
["Progenitorbot verlassen (kein Teleport)"] = {
359834,
},
["Builder Charge [DNT]"] = {
359835,
},
["Pocopocs Helicid"] = {
359836,
},
["Credit - Fractal Formation A Examined  [DNT]"] = {
359837,
},
["9.2 Kugel benutzen"] = {
359841,
},
["[DND] Summon Guardian"] = {
359848,
},
["Alle Säulen oben"] = {
359849,
},
["Cosmetic - State Dead (Animation Kit) JIRO"] = {
359850,
},
["Improvisierte Waffe"] = {
359851,
359852,
},
["Alle Säulen mittig"] = {
359853,
},
["Alle Säulen unten"] = {
359854,
},
["\"Waffen\"wurf"] = {
359859,
359860,
},
["Pocopocs Vombata"] = {
359866,
},
["Kosmischer Heiltrank"] = {
359870,
},
["Fegende Schwünge"] = {
359871,
359873,
364144,
},
["Pocopocs Geomentar"] = {
359878,
},
["Bot werfen"] = {
359880,
359886,
},
["9.2 Bot tragen"] = {
359884,
},
["Vantusrune: Verteidigungssystem der Progenitoren"] = {
359892,
359893,
},
["Säulenkollision"] = {
359899,
359900,
369387,
369388,
},
["Wurmlochkiefer"] = {
359908,
359913,
},
["Anima Cell A Summon [DNT]"] = {
359912,
},
["Anima Cell B Summon [DNT]"] = {
359914,
},
["Anima Cell C Summon [DNT]"] = {
359915,
},
["Anima Cell D Summon [DNT]"] = {
359916,
},
["Kill Credit: Q6 Console 1 [DNT]"] = {
359918,
},
["Kill Credit: Q6 Console 2 [DNT]"] = {
359919,
},
["Kill Credit: Q6 Console 3 [DNT]"] = {
359920,
},
["Kill Credit: Q6 Console 4 [DNT]"] = {
359921,
},
["Kill Credit: Q6 Console 5 [DNT]"] = {
359922,
},
["Emeni anpingen"] = {
359926,
},
["In Area"] = {
359928,
},
["Wissenskodex ausgeben"] = {
359931,
},
["Schub"] = {
359933,
384262,
436028,
455670,
464125,
464127,
464128,
464129,
464130,
464131,
464132,
464133,
464134,
464135,
471755,
1215073,
1215074,
1215078,
},
["[PH] Color Picker"] = {
359935,
},
["Hühnerseele"] = {
359938,
359939,
},
["Refraktionsmantel"] = {
359942,
},
["Automazorn"] = {
359948,
},
["Beschwören: Annelid"] = {
359952,
},
["Mampfer"] = {
359953,
},
["[DNT] Damage Self"] = {
359954,
},
["``[DNT] Damage"] = {
359955,
},
["[DNT] Ping Wave Controller - Quest Accept"] = {
359957,
},
["Lechzende Klauen"] = {
359960,
359964,
362714,
366549,
366550,
366553,
},
["Geöffnete Adern"] = {
359963,
366551,
},
["Otterseele"] = {
359968,
},
["Katzenseele"] = {
359974,
},
["Rissschlund"] = {
359975,
},
["Dismiss Core Bot (DNT)"] = {
359984,
},
["Ephemerer Einschlag"] = {
359985,
359986,
360023,
360024,
360029,
360094,
360129,
360130,
},
["Protoformkaskade"] = {
359987,
364652,
368853,
},
["Gemampft"] = {
359991,
},
["Beschwören: Staubwirbel"] = {
359993,
359994,
},
["[PH] Override Spells"] = {
360002,
},
["Eindämmungslager"] = {
360005,
360011,
360368,
360383,
360387,
},
["Wolke der Fäulnis"] = {
360017,
360181,
360189,
360386,
368033,
368063,
},
["Magisch regulierter Automakern"] = {
360073,
360074,
},
["Bekannter Himmel"] = {
360009,
366646,
},
["Kosmisches Protogewebe"] = {
360045,
},
["Infusion: Leichenläuterung"] = {
360065,
360942,
360943,
},
["Gewählte Identität"] = {
360022,
384590,
403617,
1253989,
1253991,
1253992,
},
["Saezurah anpingen"] = {
360026,
},
["Den Schatz der Verräter aufspüren"] = {
360030,
},
["Staubwirbel"] = {
360031,
},
["Beschwörung abbrechen: Staubwirbel"] = {
360032,
360034,
},
["[DNT] Ping Summoned Bunny"] = {
360035,
},
["Pelagos anpingen"] = {
360036,
},
["Beschützer beschwören"] = {
360039,
360040,
366546,
},
["Hetzer beschwören"] = {
360041,
360042,
},
["Heiler beschwören"] = {
360043,
360044,
},
["Explosives Wachstum"] = {
360049,
364344,
364347,
},
["Throw Explosive [DEPRECATED]"] = {
360051,
360052,
},
["Gefesselter Bolzen"] = {
360059,
365353,
1243573,
},
["[DNT] Ping Kyrian"] = {
360060,
},
["[DNT] Cancel All the Things"] = {
360061,
361281,
},
["[DND] Core as Vehicle Mount - Passenger Visual"] = {
360062,
},
["Pocopocrollen"] = {
360063,
362038,
365521,
},
["Schlundberührt"] = {
361471,
364982,
},
["Biting Cold [DNT]"] = {
360068,
},
["Carnage [DNT]"] = {
360071,
},
["Pocopoc beschwören"] = {
360078,
362639,
},
["[DNT] Tank Combo"] = {
360079,
406221,
},
["[DNT] Dust Bunny Summoned Text"] = {
360085,
},
["Kalibrierungen der Auslöschung"] = {
360087,
360091,
360116,
360309,
360310,
},
["Warpkrankheit"] = {
360098,
},
["Gefäß"] = {
360100,
},
["Mysteriöser Kern"] = {
360103,
},
["Automakern freigeben"] = {
360105,
},
["Ephemerer Riss"] = {
360113,
},
["Zurückgewinnen"] = {
360115,
360965,
361580,
364966,
365970,
365973,
365974,
368684,
368691,
368692,
412642,
},
["Unterbrechung: Maschine der Auslöschung A"] = {
360117,
},
["[DNT] Grant Keystone (Timeworn)"] = {
360118,
1255960,
},
["[DND] [Gossip] Catch a Ride"] = {
360119,
},
["Heiler wählen"] = {
360120,
},
["Hetzer wählen"] = {
360121,
},
["Beschützer wählen"] = {
360122,
},
["Gequältes Banner des Opportunen"] = {
360124,
},
["School Absorb Test"] = {
360128,
},
["[DND] Mountable Automa Core"] = {
360132,
},
["Toccatianisches Protoschloss"] = {
360133,
},
["Unterbrechung: Maschine der Auslöschung B"] = {
360136,
},
["Unterbrechung: Maschine der Auslöschung C"] = {
360137,
},
["Last der Schöpfung"] = {
360138,
},
["Unterbrechung: Maschine der Auslöschung D"] = {
360139,
},
["Unterbrechung: Maschine der Auslöschung E"] = {
360140,
},
["Unterbrechung: Maschine der Auslöschung F"] = {
360141,
},
["Erzwungenes Opfer"] = {
360147,
},
["Bürde der Schöpfung"] = {
360144,
},
["Schreckensbersten"] = {
360212,
366474,
},
["Verkommene Zugangsaura"] = {
360152,
},
["Chest Unlocked"] = {
360153,
364401,
365290,
370679,
},
["Windfalle"] = {
360156,
1266491,
},
["Instabiles Partikel"] = {
362601,
362622,
362623,
362932,
366027,
366708,
366714,
},
["Dichteumkehr"] = {
360424,
},
["Geteilte Resolution"] = {
360256,
},
["Kosmische Überladung"] = {
1239578,
1239579,
},
["Glissandisches Protoschloss"] = {
360196,
360197,
365273,
},
["Unlock"] = {
360198,
364397,
364411,
},
["Spitze der Schöpfung"] = {
360201,
360203,
360224,
},
["Gestalt auflösen"] = {
360210,
360211,
360217,
360219,
360220,
360221,
360222,
360225,
360226,
360230,
360805,
360938,
360939,
360940,
360941,
361518,
},
["Modellieren"] = {
360227,
362005,
366628,
},
["Kosmischer Blitz"] = {
470222,
},
["Sprung der Winterkönigin"] = {
360231,
},
["Geteilte Resolution abgeschlossen"] = {
360236,
},
["Beklemmende Träume"] = {
360262,
},
["Sprung des Primus"] = {
360243,
360550,
370047,
},
["Sprung der Archon"] = {
360245,
360544,
370048,
},
["Automarückstoß"] = {
360247,
},
["[DND] Stats Increased"] = {
360248,
364142,
},
["[DND] Stats Increased 1"] = {
360251,
},
["[DND] Stats Increased 2"] = {
360252,
},
["[DND] Stats Increased 3"] = {
360253,
},
["Interior Locus Formulation Visual (DNT)"] = {
360254,
},
["Teleport to Platform 0 (DNT)"] = {
360255,
364014,
},
["Konfluxpylon"] = {
360266,
360278,
360297,
},
["[DNT] Defective"] = {
360267,
},
["Automaüberladung"] = {
360268,
},
["Kanalisierte Auslöschung"] = {
360270,
360271,
360272,
},
["Rune der Verdammnis"] = {
360279,
360336,
},
["[DNT] AIcast Summon Ambusher"] = {
360285,
},
["Teleport to Vessel Chamber (DNT)"] = {
360290,
},
["Credit - Vessel Obtained [DNT]"] = {
360291,
},
["[DNT] Sequence Started"] = {
360296,
},
["Teleport to Firim's Cave [DNT]"] = {
360298,
},
["Set Floor Layout P1"] = {
360301,
},
["Talentbaum zurücksetzen"] = {
360305,
},
["Phase 3 Setup"] = {
360311,
},
["[DNT] Unending Hunger Trigger Check"] = {
360314,
360315,
},
["Verschlingeressenzstein"] = {
360984,
},
["Sequenzbeginn"] = {
360321,
360341,
360343,
360344,
360345,
360346,
360347,
},
["Kosmische Ermächtigung"] = {
360322,
361490,
},
["[DNT] Visible Invisibility Aura"] = {
360331,
},
["Mount Speed Mod: Legendary Flying/Underwater Mount"] = {
360339,
},
["Klebriger Schleim"] = {
362897,
},
["Beschwörung aufrechterhalten: Nadjia Nebelklinge"] = {
360342,
},
["Wiederverwerterflut"] = {
360349,
360352,
360510,
},
["Visual Effect"] = {
360350,
375645,
},
["Osseinritual"] = {
360354,
},
["Energiekonversion"] = {
366687,
},
["Hereinteleportieren"] = {
360358,
385074,
},
["Türabweiser"] = {
360363,
},
["Lochlicht"] = {
360364,
},
["[DNT] Site Vo Lock Visual"] = {
360369,
},
["Beherrscht"] = {
360371,
360659,
361333,
364912,
},
["Unheilige Abstimmung"] = {
360373,
360379,
364540,
364541,
367290,
367874,
369078,
},
["WIDGET WORKSHOP Dummy Aura - (ADC)"] = {
360385,
},
["Mount Speed Mod: Epic Flying/Underwater Mount"] = {
360388,
},
["Mount Speed Mod: Standard Flying/Underwater Mount"] = {
360390,
},
["[DNT] Summon Al'dalil"] = {
360392,
},
["[DNT] Summon Al'dalil and Rana"] = {
360393,
},
["[DNT] Summon Rana"] = {
360394,
},
["Fallender Tod"] = {
360406,
},
["Kernauswurf"] = {
360410,
360413,
},
["Infiltration des Schreckens"] = {
360417,
366490,
},
["[DNT] Skolex Beauty Stuff"] = {
360422,
},
["Unheiliger Boden"] = {
374271,
},
["Privatführung"] = {
360426,
360434,
360435,
},
["Vombata beschwören"] = {
360427,
},
["Kill Credit: Q4 Wave Start [DNT]"] = {
360436,
},
["Q4 Wave Start Backup [DNT]"] = {
360437,
},
["Q4 Wave 1 Conversation [DNT]"] = {
360438,
},
["Q4 Wave 2 Conversation [DNT]"] = {
360439,
},
["Q4 Wave 3 Conversation [DNT]"] = {
360440,
},
["Q4 Wave 4 Conversation [DNT]"] = {
360441,
},
["Kill Credit: Q4 Wave Complete [DNT]"] = {
360442,
},
["10.0 Dragon Companion - Racing Minigame - Race Start Gate"] = {
360443,
},
["Mortismurmel"] = {
360454,
360477,
360488,
},
["Jani respektieren"] = {
360455,
},
["Sauridenseele"] = {
360456,
},
["Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360460,
},
["CANCEL - Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360461,
},
["Instabilen Kern fallen lassen"] = {
360462,
},
["Instabilen Kern werfen"] = {
360465,
360469,
367630,
},
["Gesundheitsverfolgung für Azeroth"] = {
360467,
},
["[DNT] Combo Breaker"] = {
360474,
},
["[DNT] Permanent Feign Death (NO Stun, Untrackable, Immune) - Conditioned Anim Visual"] = {
360487,
},
["Azeroths Sichtbarkeit auslösen"] = {
360507,
},
["Protomaschenstacheln"] = {
360509,
},
["Plötzliche Enthüllung"] = {
360513,
},
["[DNT] Abort Conversation"] = {
360519,
360642,
},
["Q4: Kill Credit Backup [DNT]"] = {
360520,
},
["Aura Test (DNT)"] = {
360522,
},
["Q4 Wave End Conversation [DNT]"] = {
360526,
},
["Kosmisches Wasser"] = {
360527,
},
["Melee Replacement Aura"] = {
360533,
},
["Haustecken des Kerkermeisters"] = {
360535,
},
["Stygischer Schutz"] = {
360536,
},
["Mal der schimmernden Ardenmotte"] = {
360545,
360554,
},
["Mal des Nachtschwingenraben"] = {
360548,
},
["Horn des Ruins"] = {
360551,
360557,
},
["[DNT] Start Quest 03 Accept Convo"] = {
360552,
},
["Test Spell [DNT]"] = {
360553,
387726,
},
["[DNT] AIcast Start Q03 Accept Convo"] = {
360555,
},
["Zo'off"] = {
360567,
},
["Verdorrender Griff"] = {
360568,
360570,
360576,
},
["Destabilisierte Gestalt"] = {
360573,
},
["Prägen"] = {
360574,
360575,
},
["Feld der Austrocknung"] = {
360586,
360588,
360621,
360624,
360626,
},
["Spectral Feline"] = {
360592,
},
["[DNT] Injured Wombat Conditioned Anim Visual"] = {
360594,
},
["Fragmentierte Materie"] = {
360595,
},
["[DNT] Cancel SQ03 Convos"] = {
360605,
},
["Höllisches Portal"] = {
360607,
},
["Kosmetische Gegenstände aus Legionsinvasionen"] = {
360611,
},
["Firims Schmiedeanzapfer"] = {
360614,
},
["Wache stehen"] = {
360616,
},
["Strategem der Überrestortung"] = {
360617,
366766,
},
["Details einschneiden"] = {
360619,
},
["Waffe des Primus"] = {
360620,
},
["Immortal Commander Periodic"] = {
360622,
},
["Vorgefertigte Wache"] = {
360623,
360651,
360658,
360840,
360846,
360848,
360849,
360870,
360871,
},
["[DNT] Pick Up & Carry Orb"] = {
360627,
},
["Todesberührung des Runenmetzes"] = {
360687,
366893,
},
["Immortal Commander Summon Demons"] = {
360637,
},
["[DNT-TEST] Happy Balloon Day!"] = {
360639,
},
["[DNT] Summon Mount Set Training"] = {
360641,
},
["Rekonfigurieren"] = {
360649,
360650,
360887,
},
["Späherkarte - Schlachtfeldauswahl abgeschlossen"] = {
360652,
},
["Szene: Stolz"] = {
360653,
},
["Punktabwehrdrohne"] = {
360654,
360655,
360682,
},
["Flüchtige Materie"] = {
360656,
360657,
360683,
365315,
368381,
},
["Threads of Fate: Battlegrounds Quest [DNT]"] = {
360660,
},
["Tollkühne Herrschaft"] = {
360661,
360675,
360681,
},
["Kill Credit: Glittering Nest Material"] = {
360663,
},
["Kill Credit: Forgotten Feather"] = {
360664,
},
["Kill Credit: Lost Memento"] = {
360665,
},
["Kill Credit: Dislodged Nest"] = {
360666,
},
["Kill Credit: Anima Laden Egg"] = {
360667,
},
["Kill Credit: Spectral Bound Chest"] = {
360668,
},
["Kill Credit: Displaced Relic"] = {
360669,
},
["Kill Credit: Jeweled Heart of Ezekiel"] = {
360670,
},
["Kill Credit: Infested Vestige"] = {
360671,
},
["Kill Credit: Offering Box"] = {
360672,
},
["Versengende Erinnerungen"] = {
360673,
360679,
},
["Stiefel des Schleimomantenlehrlings"] = {
360685,
},
["Einfluss der Herrschaft"] = {
360689,
},
["Schlundpferdtritt"] = {
360692,
},
["Immun gegen Bezauberung"] = {
360695,
},
["Schutz der Archon"] = {
360699,
},
["[DNT] Void Zone - Player Control Aura"] = {
360701,
},
["Vier Stapel von 'Todesriss'"] = {
360714,
},
["Instabile Infusion"] = {
360719,
360740,
},
["Stirnklatscher"] = {
360726,
389942,
389943,
},
["Hand erschaffen"] = {
360729,
360774,
},
["[DNT] Receive Lure"] = {
360745,
},
["[DNT] Receive Lure no Mats"] = {
360746,
},
["Von Kbato absteigen"] = {
360747,
},
["Aurelidenköder"] = {
360750,
368790,
369848,
369849,
},
["[DNT] Ping Conversation"] = {
360756,
360757,
},
["Schwerelose Seele"] = {
360758,
},
["Drei Stapel von 'Todesriss'"] = {
360761,
},
["Zwei Stapel von 'Todesriss'"] = {
360762,
},
["Ein Stapel von 'Todesriss'"] = {
360763,
},
["[DNT] Conversation Delay"] = {
360768,
360769,
366851,
378923,
443806,
},
["Todesströmungsnova"] = {
360770,
},
["[DNT] RTC"] = {
360772,
361956,
362439,
399691,
},
["Firims Portal"] = {
360777,
362325,
362369,
},
["Cast Visual"] = {
360779,
},
["Demütigender Schlag"] = {
360780,
},
["Progenitor Power [DNT]"] = {
360781,
},
["Bloodthorn Infection [DNT]"] = {
360782,
360987,
360989,
},
["Progenitor Power Bar Empty [DNT]"] = {
360783,
},
["Cancel Aura Stacks - Progenitor Power (DNT)"] = {
360784,
},
["Cancel Aura Stacks - Progenitor Power - 20 (DNT)"] = {
360785,
},
["Kill Credit: Sigil Stone"] = {
360786,
},
["Add Aura Stacks - Progenitor Power (DNT)"] = {
360787,
},
["Add Aura Stacks - Progenitor Power + 5 (DNT)"] = {
360788,
},
["Kosmische Instabilität"] = {
360790,
365989,
},
["Ruf des Aufstiegs"] = {
360791,
360792,
360793,
360794,
360795,
360796,
360797,
360798,
362277,
},
["Flug zur Verdammnisfestung"] = {
360802,
360807,
},
["Flug nach Desmotaeron"] = {
360803,
360809,
},
["Akquisitionsautoma manifestieren"] = {
360813,
360815,
},
["Synthetisieren"] = {
360814,
363032,
363033,
363068,
363130,
363305,
363564,
369789,
},
["Veredlungsautoma manifestieren"] = {
360816,
360817,
360818,
},
["Unsterblichen Kommandanten beschwören"] = {
360820,
},
["Beacon Lockout Aura A"] = {
360822,
},
["Summon Koh Shira [DNT]"] = {
360825,
},
["Cancel Dancing Shoes [DNT]"] = {
360833,
},
["Summon the Koh Jiro [DNT]"] = {
360834,
},
["Summon Koh Riva [DNT]"] = {
360836,
},
["Summon Koh Tissa [DNT]"] = {
360837,
},
["Complete: Event (Perk) [DNT]"] = {
360839,
},
["Kill Credit: Perk 19 Toast [DNT]"] = {
360841,
},
["Kill Credit: Perk 17 Toast [DNT]"] = {
360844,
},
["Schutz der Bastion"] = {
361067,
361299,
},
["Kampfraserei"] = {
360857,
},
["Phase Slide"] = {
360865,
},
["Slide"] = {
360866,
},
["Protoformgitter requirieren"] = {
360867,
},
["Requiriert"] = {
360869,
},
["Bevorstehende Zerstörung"] = {
370781,
426725,
459537,
},
["Materialreduzierung"] = {
360878,
},
["Uralte Verteidigung"] = {
360879,
},
["Kranz der Schöpfung"] = {
360891,
},
["Gebrochene Explosion"] = {
360906,
},
["Schreckenslordverkleidung"] = {
360911,
},
["Geborgtes Crescendium"] = {
360916,
365387,
365390,
365397,
365404,
365414,
},
["I Can Drain This Animate [DNT]"] = {
360925,
},
["Leuchtende Motte"] = {
360937,
},
["Aura mit 7 goldenen Runen"] = {
360946,
},
["Tollkühner Angriff"] = {
360947,
360948,
},
["Pakt des Wildtiers"] = {
360955,
},
["Erschütterndes Bombardement"] = {
360956,
360959,
360960,
361018,
364289,
367882,
},
["Spitze des Speers"] = {
360966,
360972,
378957,
389881,
459690,
1221386,
},
["Reliktsuche"] = {
360976,
},
["Q9 Conversation [DNT]"] = {
360997,
},
["Welle der Desintegration"] = {
361000,
},
["Obstentferner"] = {
361005,
361006,
361007,
361008,
361009,
361046,
},
["Lobbyteleport"] = {
361013,
},
["Mit Obst bedeckt"] = {
361014,
},
["Hartlichthinterhalt"] = {
361023,
},
["Diebesklinge"] = {
361024,
},
["Hartlichtattentat"] = {
361042,
363124,
},
["Blutiger Schnitt"] = {
361049,
},
["Cosmetic - Progenitor Beam Channel (DNT)"] = {
361050,
},
["Progenitorenergieexplosion"] = {
361051,
},
["Game Over!"] = {
361054,
},
["Salamander beschwören"] = {
373955,
},
["Beschleunigte Nemakröte reiten"] = {
361072,
361173,
},
["Hohes Hüpfen"] = {
361073,
},
["Nacktschnecke beschwören"] = {
412330,
},
["Weitsprung"] = {
361080,
},
["Riss analysieren"] = {
361081,
},
["Herunterplatschen"] = {
361082,
},
["Froschfall"] = {
361084,
361086,
},
["Erinnerung: Freier Wille 01"] = {
361089,
},
["Erinnerung: Freier Wille 02"] = {
361092,
},
["Erinnerung: Freier Wille 03"] = {
361093,
},
["Reset ALL Covenant Redemption History"] = {
361094,
},
["Ermächtigter Konfluxpylon"] = {
361097,
361099,
361100,
361122,
},
["Klebrige Zunge"] = {
361159,
},
["Credit - Progenitor Power Bar Filled  [DNT]"] = {
361130,
},
["Erinnerung: Freier Wille"] = {
361133,
361134,
361674,
364767,
365302,
},
["Rollenstart, Rollenende"] = {
361153,
},
["[DNT] KC: Channel Rift"] = {
361154,
},
["[DNT] Accept Quest QID64778"] = {
361161,
},
["Transportmittel"] = {
361163,
377171,
383367,
383743,
401639,
441276,
462520,
1237910,
},
["Beholder Commander Periodic"] = {
361166,
},
["Beholder Commander Summon Demons"] = {
361167,
},
["Anims: FlyStrafing"] = {
361177,
},
["Not Enough Energy"] = {
361182,
},
["Mal'Ganis"] = {
361185,
},
["Kin'tessa"] = {
361186,
},
["[DNT] Flying Bot Friend for Jiro"] = {
361194,
},
["Ermächtigte Wiederverwerterflut"] = {
361196,
361197,
361198,
},
["Kosmische Besänftigung"] = {
361199,
},
["Neuausrichtung"] = {
361200,
368493,
382129,
},
["[DNT] Hello Darkness"] = {
361202,
361203,
363663,
},
["Übergreifende Herrschaft"] = {
361210,
},
["Ruf der Zerstückelten"] = {
361218,
},
["Schmerzhaftes Packen"] = {
361221,
},
["Zum Schmelztiegel reisen"] = {
361222,
},
["Unterstützung des Ardenwalds"] = {
361224,
},
["Wiederkehr"] = {
1225694,
},
["Hände hoch"] = {
361230,
},
["Bestrafermine"] = {
361231,
361232,
361236,
361257,
367998,
368001,
368002,
368004,
},
["Stulpe werfen"] = {
361233,
},
["Automa Core Summoned by Oracle (DNT)"] = {
361240,
},
["Sturzflug überschreiben"] = {
361247,
},
["[DNT] In the Grotto"] = {
361255,
},
["Unterstützung von Maldraxxus"] = {
361256,
},
["Unterstützung der Bastion"] = {
361258,
},
["Bestraferminenrückstoß"] = {
361260,
368013,
},
["Angelportal"] = {
361265,
361267,
361269,
361328,
},
["Auf Animawyrm aufsitzen"] = {
361272,
},
["[DNT] Add All Fragments"] = {
361275,
},
["Festsetzende Salve"] = {
361277,
361278,
362347,
362354,
},
["[DNT] Kill Credit: Librarian in Place"] = {
361279,
},
["Sprung von Denathrius"] = {
361283,
},
["Wasserfallbegossen"] = {
361285,
},
["Simssprung von Denathrius"] = {
361290,
370051,
},
["Finaler Ausbruch"] = {
361292,
},
["Simssprung der Winterkönigin"] = {
361296,
370050,
},
["Consulted with Firim [DNT]"] = {
361297,
},
["Wilde Stampede"] = {
361302,
361303,
361304,
361305,
366914,
366915,
367337,
367340,
367397,
367399,
},
["Netz der Verhüllung"] = {
361306,
361307,
361308,
},
["Spider Commander Periodic"] = {
361314,
},
["Spider Commander Summon Demons"] = {
361315,
},
["Legionskommandanten beschwören"] = {
361319,
},
["Spinnenkommandanten beschwören"] = {
361321,
},
["Betrachterkommandanten beschwören"] = {
361323,
},
["Receive Sylvanas (DNT)"] = {
361331,
},
["Vorbereiten"] = {
361332,
399076,
405326,
1287236,
},
["Beschworener Kern"] = {
361336,
361420,
},
["Zerstörungskern"] = {
361338,
361719,
},
["[DND] Create Cypher Anima Cell"] = {
361340,
},
["[DNT] Axolotl Color Transform"] = {
361345,
},
["[DND] Create Cypher Anima Cell - Aura"] = {
361346,
},
["[DND] Create Cypher Anima Cell Maintain Summon"] = {
361347,
},
["Jailer Test Pylon Spell"] = {
361349,
},
["Kern verschwinden lassen"] = {
361352,
},
["[DNT] Hulk Damaged"] = {
361354,
361355,
},
["Perzeptialisch"] = {
366353,
367172,
367262,
},
["Rigidialisch"] = {
366352,
367171,
367261,
},
["Ambitionalisch"] = {
366355,
367096,
367260,
},
["[DNT] Generic - Centaur - Falconeer Aura"] = {
361360,
},
["Auslöschungsbogen"] = {
361363,
361366,
361403,
361513,
},
["[DNT] Buff Console Locked - A"] = {
361369,
},
["Abschreckungsschlag"] = {
361387,
},
["Cosmetic - Progenitor Spawn Missile (DNT)"] = {
361388,
},
["[DNT] Buff Console Locked - B"] = {
361391,
},
["Heiliger Sturmangriff"] = {
361395,
361402,
361407,
361413,
1229246,
1229247,
},
["Spiegelbild von Mal'Ganis"] = {
361397,
},
["[DNT] Summon Darion's Memories"] = {
361412,
361414,
364716,
364717,
364718,
364720,
364721,
},
["[DNT] Fire Infused"] = {
361422,
},
["Schöpfung"] = {
361424,
},
["[DNT] Blood Infused"] = {
361432,
},
["Credit - Fractal Formation B Examined  [DNT]"] = {
361436,
},
["Credit - Fractal Formation C Examined  [DNT]"] = {
361437,
},
["Blutgeschosse"] = {
361438,
},
["Play RTC: Oracle Vision (DNT)"] = {
361440,
},
["[DNT] Repository Entrance"] = {
361446,
},
["Schöpfung rückgängig machen"] = {
361448,
},
["Teleport In Front of Target [DNT]"] = {
361449,
},
["Massenreambiguisierung"] = {
361455,
},
["Magic Fractal Channel to Oracle Bunny (DNT)"] = {
361457,
},
["Kollabierender Quasar"] = {
361461,
},
["[DNT] Summon Anduin's Memories"] = {
361464,
361465,
361472,
361496,
364725,
364726,
364728,
364729,
364730,
},
["[DNT] Ping Anduin"] = {
361466,
361467,
361645,
361649,
},
["Schnellzauber"] = {
361470,
362040,
},
["[DNT] Cancel Anduin's Memories"] = {
361473,
},
["Suche nach Spielercharakteren"] = {
361476,
},
["Automabeschützer beschwören"] = {
361477,
361478,
361480,
361482,
361483,
361484,
},
["[DNT] Enable Toss Shard Extra Button"] = {
361491,
},
["Schlundstahlsplitter werfen"] = {
361493,
365737,
365741,
365753,
365755,
365757,
365782,
365787,
365792,
},
["Kraft des Geistes"] = {
361502,
},
["Zum Gottköniginszenario teleportieren"] = {
361503,
},
["Teleport - Wirbelnder Nether"] = {
361504,
},
["Teleport - Höhle der Wichtelmutter"] = {
361506,
},
["[DNT] Set Keystone Map: Neltharion's Lair"] = {
361521,
},
["[DNT] Set Keystone Map: Court of Stars"] = {
361522,
},
["[DNT] Set Keystone Map: Darkheart Thicket"] = {
361523,
},
["[DNT] Set Keystone Map: Vault of the Wardens"] = {
361524,
},
["[DNT] Set Keystone Map: Black Rook Hold"] = {
361525,
},
["[DNT] Set Keystone Map: Eye of Azshara"] = {
361526,
},
["Ingämischer Einschlag"] = {
361531,
},
["Automamarker"] = {
361532,
361561,
},
["Massendeambiguisierung"] = {
361539,
},
["Schnecke beschwören"] = {
367438,
},
["Zielrelikt"] = {
361542,
},
["Hydraulik, niedrig auf sehr hoch"] = {
361546,
},
["[DND] Pocopoc Sad"] = {
361554,
},
["Hydraulik, sehr hoch auf niedrig"] = {
361555,
},
["Beißende Spucke"] = {
362853,
},
["Automamarker - Ping"] = {
361558,
},
["Kosmischer Kern"] = {
361559,
362770,
},
["Schlundblitz"] = {
361563,
361564,
366180,
},
["[DNT] Die in Frost"] = {
361565,
},
["Hydraulik, mittel auf sehr hoch"] = {
361574,
},
["Wirbelnder Ansturm"] = {
361584,
376359,
442180,
447981,
1225962,
1227921,
},
["[DND] Override Spell - Wombat Ability Rank 00"] = {
361585,
},
["Linker Schub"] = {
361586,
},
["[DND] Pocopoc is sad"] = {
361590,
},
["Pocopocenergie"] = {
361591,
},
["Rechter Schub"] = {
361592,
},
["Dichteausrichtung"] = {
361594,
},
["Matrix aufladen"] = {
361599,
},
["Seismische Ladung"] = {
361602,
368669,
},
["[DNT] Grid Test"] = {
361603,
369736,
369737,
},
["Hydrolics XHigh to Medium"] = {
361605,
},
["Hydraulik, hoch auf sehr hoch"] = {
361606,
},
["Hydraulik, sehr hoch auf hoch"] = {
361611,
},
["Lich kosmetisch"] = {
361615,
},
["Unausweichliche Herrschaft"] = {
361624,
361644,
361653,
},
["Ambystidenglibber"] = {
361627,
},
["Schlundstahlsplitter tragen"] = {
361631,
},
["[DNT] Ambystan Goop Impact"] = {
361634,
},
["Phil Test Spell"] = {
361639,
},
["[DNT] Maw Infused"] = {
361640,
},
["Reservoirentzug"] = {
361643,
},
["[DNT] Wave Event Area Visual"] = {
361646,
},
["[DNT] Summon Mawbound Monstrosity"] = {
361648,
},
["Entzogene Barriere"] = {
361651,
},
["[DNT] KCtP: Metal Fragment Thrown"] = {
361655,
},
["[DNT] Blocking Invader"] = {
361659,
},
["[DNT] Progress Event"] = {
361662,
361665,
},
["Kodah verteidigen"] = {
361663,
},
["Pylon in Verwendung"] = {
361664,
},
["Pylonenbeweger außerhalb des Kampfs"] = {
361666,
},
["Clone Target (DNT)"] = {
361668,
},
["[DNT] Axolotl Step Damage Aura"] = {
361670,
},
["Mortismurmelstaub"] = {
361673,
},
["Erdbrechergeschosse"] = {
361675,
361676,
362009,
362011,
365285,
369880,
369881,
},
["[DNT] Carrying Mawmetal Shard A (Flag)"] = {
361679,
},
["[DNT] Carrying Mawmetal Shard B (Flag)"] = {
361680,
},
["Calamity State Visual"] = {
361685,
},
["Calamity Cast Visual"] = {
361686,
361687,
},
["Kraftschritt"] = {
361691,
361692,
361694,
},
["[DNT] Creature Color Transform - Kill Credit"] = {
361701,
},
["[DNT] Toad Color Transform"] = {
361706,
},
["Automa konvertieren"] = {
361708,
},
["Euer Ruf eilt Euch voraus"] = {
361711,
},
["[DNT] Wombat Color Transform"] = {
361713,
},
["[DNT] Stag Color Transform"] = {
361714,
},
["Contrails Test"] = {
361720,
},
["Glyphe 'Wildpilz'"] = {
361721,
362412,
},
["Katastrophensplitter"] = {
361723,
},
["[DNT] E'rnee Tiny Shrink Aura"] = {
361726,
},
["[DNT] Destination Marker"] = {
361729,
},
["Kill Credit: Toad"] = {
361731,
},
["Kill Credit: Wombat"] = {
361732,
},
["Kill Credit: Stag"] = {
361733,
},
["[DNT] Portal Effect"] = {
361737,
},
["Splitter platzieren"] = {
361747,
361812,
361823,
361826,
1228273,
},
["Desintegrationskranz"] = {
361750,
361752,
362418,
362805,
363198,
363199,
363200,
363890,
367450,
},
["Freund eines Freundes: Baronin Vashj"] = {
361758,
},
["Harmonische Zwiesprache"] = {
361759,
361763,
},
["Freund eines Freundes: Lady Mondbeere"] = {
361764,
},
["Freund eines Freundes: Mikanikos"] = {
361765,
},
["Freund eines Freundes: Die Gräfin"] = {
361766,
},
["Freund eines Freundes: Alexandros Mograine"] = {
361767,
},
["Freund eines Freundes: Jagdhauptmann Korayn"] = {
361768,
},
["Freund eines Freundes: Polemarch Adrestes"] = {
361769,
},
["Freund eines Freundes: Rendel und Knüppelfratze"] = {
361770,
},
["Freund eines Freundes: Choofa"] = {
361771,
},
["Freund eines Freundes: Grufthüter Kassir"] = {
361772,
},
["Freund eines Freundes: Dromanin Aliothe"] = {
361773,
},
["[DNT] Prompt Glyph A"] = {
361774,
},
["Freund eines Freundes: Großmeister Vole"] = {
361775,
},
["Freund eines Freundes: Kleia und Pelagos"] = {
361776,
},
["[DNT] Prompt Glyph B"] = {
361777,
},
["Freund eines Freundes: Seuchenerfinder Marileth"] = {
361778,
},
["Freund eines Freundes: Sika"] = {
361779,
},
["Freund eines Freundes: Steinkopf"] = {
361780,
},
["Pocopoc Controlled (DNT)"] = {
361781,
},
["Das wird ein Fest!"] = {
361790,
},
["Der ultimative Festherold"] = {
361792,
},
["[DNT] E'rnee Avg Aura"] = {
361793,
},
["[DNT] E'rnee Big Aura"] = {
361794,
},
["Confirmation: Missing Guest RSVPs [DNT]"] = {
361795,
},
["Cover: Queue + Check if Missing Guests [DNT]"] = {
361796,
},
["Vessel Ping Pocopoc (DNT)"] = {
361797,
},
["Start Vision Quest (DNT)"] = {
361798,
},
["Fractal Channel Orb Bunny to Popopoc (DNT)"] = {
361799,
},
["Segen der Nachtfae"] = {
361801,
},
["Segen der Bastion"] = {
361804,
},
["Eifer des Venthyr"] = {
361807,
},
["Macht des Nekrolords"] = {
361810,
},
["Gabe der Creatii"] = {
364879,
},
["Kosmischer Ausstoß"] = {
361838,
},
["[DNT] Crown of Wills"] = {
361837,
},
["[DNT] Assign Prompts"] = {
361840,
},
["Herrschaft widerstehen"] = {
361841,
},
["Channel from Pylon Bunny to Pocopoc (DNT)"] = {
361842,
},
["Beschwörung aufrechterhalten: Älteste Ara"] = {
361843,
},
["[DNT] Resist Domination Trigger"] = {
361844,
361845,
},
["[DNT] 1st Prompt"] = {
361846,
},
["[DNT] Aura Clean Up"] = {
361847,
},
["[DNT] Play Glyph A"] = {
361849,
},
["Älteste Ara beschwören"] = {
361851,
},
["Kosmisches Beben"] = {
361853,
363994,
363996,
},
["Protoformschmiede"] = {
361856,
},
["[DNT] Shard FX"] = {
361858,
},
["[DNT] Spawn Random Wave"] = {
361859,
},
["[DNT] Inoculated"] = {
361865,
},
["Stechender Schutz"] = {
363819,
363821,
},
["Channel Pocopoc to Big Orbs (DNT)"] = {
361878,
},
["Nekromantische Macht abbrechen"] = {
361883,
},
["Vierfingerstrahl"] = {
361893,
},
["Q4 Wave 3 Death Conversation [DNT]"] = {
361887,
},
["[DNT] Waterfall Magic Impact"] = {
361892,
},
["Schlüsselsteinfragment ergreifen"] = {
361899,
},
["Schlüsselsteinfragment tragen"] = {
361900,
},
["[DNT] Progenitor Dissolve"] = {
361902,
},
["Schatten manifestieren"] = {
361915,
364996,
},
["Zerschmettertes Prisma"] = {
368363,
368527,
368908,
},
["Aufmerksamer Pocopoc"] = {
361926,
361927,
361968,
361969,
},
["Wasserbehälter tragen"] = {
361919,
365331,
365432,
},
["Mit Wasser besprenkeln"] = {
361921,
365330,
365433,
},
["Ephemere Ladung"] = {
361922,
361939,
362314,
362315,
},
["Weggeschnappt"] = {
361932,
},
["Rollende Transformation"] = {
361936,
361942,
362868,
363786,
363808,
},
["Beherrschter Pylon"] = {
361944,
361994,
},
["Vollständige Gestalt"] = {
361945,
},
["[DNT] Temp Raid Warning"] = {
361946,
},
["Cosmetic - Offhand Keystone"] = {
361947,
},
["Sprache: Verbal I"] = {
361948,
361961,
},
["[DNT] Scene - Ch7"] = {
361954,
},
["[DNT] Trigger Water Effects"] = {
361958,
365329,
365434,
},
["[DNT] Cancel Waterfall Aura"] = {
361959,
},
["Giftzone"] = {
361960,
361962,
},
["Incredible!"] = {
361963,
},
["Erfüllte Schläge"] = {
361965,
406305,
406311,
406494,
407300,
},
["[DND] Cooldown"] = {
361971,
},
["[DNT] Carrying Mawmetal Shard C (Flag)"] = {
361972,
},
["[DNT] Carrying Mawmetal Shard D (Flag)"] = {
361973,
},
["[DNT] Awakening Participation"] = {
361977,
},
["Diener erwecken"] = {
361978,
},
["[DNT] Awakening Ritual Position"] = {
361980,
},
["[DNT] Ritual Effect"] = {
361982,
},
["Angriffscombo"] = {
361983,
},
["Fahrzeug"] = {
361984,
361985,
363315,
369094,
392590,
401565,
},
["Hymne der Ewigen"] = {
361988,
},
["Pylon Dissolve out"] = {
361995,
},
["Pylon Dissolve In"] = {
361997,
},
["Automaspitzhacke"] = {
361998,
},
["Sprache: Metrundisch"] = {
362000,
},
["Bauarbeiten"] = {
362001,
362002,
},
["Erfüllte Verwundbarkeit"] = {
362008,
},
["Ende der Ewigkeit"] = {
362012,
363542,
363543,
365725,
},
["Blasphemy Success Visual"] = {
362014,
},
["Blutvorhang"] = {
362021,
},
["[DNT] Ping: Approach comment"] = {
362017,
362026,
362029,
362032,
1225488,
},
["Unerbittliche Herrschaft"] = {
362024,
362028,
362030,
364250,
364288,
364292,
367851,
},
["[DNT] AIcast Conversation"] = {
362033,
},
["Test cone attack :)"] = {
362034,
},
["Sessile Creature - Player Tester"] = {
362035,
362037,
},
["[DND] Power Bar - Mount"] = {
362036,
},
["[DND] Cancel Pet Upgrades"] = {
362041,
},
["[DNT] Progenitor Heal Cosmetic"] = {
362044,
},
["[DNT] Despawn Ritual Clones"] = {
362045,
},
["Bollwerk des Willens"] = {
362053,
},
["[DNT] Progenitor Visuals"] = {
362061,
},
["Auswendig gelernt"] = {
362062,
362094,
362097,
362100,
},
["Jiro verstehen"] = {
362063,
},
["[DNT] Cancel Memorize"] = {
362065,
},
["Sprache - Metrundisch"] = {
362066,
},
["Sprache: Glyphisch 1"] = {
362067,
},
["Language - Glyphic 1"] = {
362068,
},
["Language - Glyphic 2"] = {
362069,
},
["Language - Interface 1"] = {
362070,
},
["Language - Interface 2"] = {
362071,
},
["Understand Jiro - Text Aura |L291-Title test|l"] = {
362072,
},
["Phantasma gewähren"] = {
362073,
},
["Beim Wirken verlangsamt"] = {
362087,
},
["[DNT] Maw Visuals"] = {
362090,
},
["Unwillige Vereinigung"] = {
362092,
362280,
},
["[DNT] Progenitor Dissolve Out"] = {
362102,
},
["Schlüsselsteine sichtbar"] = {
362104,
},
["[DNT] Push RP Event"] = {
362105,
367304,
},
["Portalstupser"] = {
362106,
362107,
},
["Portal Ping (DNT)"] = {
362108,
},
["Portalverfolger"] = {
362109,
},
["Add Aura Stacks - Progenitor Power + 3 (DNT)"] = {
362111,
},
["Ephemere Fragmente"] = {
362118,
},
["Explodierende Leichen"] = {
362123,
362127,
362128,
},
["Bebende Schritte"] = {
362129,
362130,
362131,
369883,
393397,
},
["Animazuflucht"] = {
364869,
364897,
},
["Verderbte Stöße"] = {
362136,
362184,
364190,
},
["Verderbte Wunde"] = {
362137,
362138,
},
["Verwundender Speer"] = {
362139,
362150,
362188,
},
["Stachelstollen"] = {
362141,
},
["Unbestrittene Autorität"] = {
362159,
364024,
364025,
364028,
},
["Helfende Hand"] = {
362148,
413237,
},
["Phalanx der Aufgestiegenen"] = {
362149,
},
["[DNT] Corpse Catcher Marker"] = {
362153,
},
["Sperrfeuer des Zweifels"] = {
362156,
},
["Freundschaftssystem"] = {
362167,
},
["Ausstoßschmettern"] = {
362168,
362175,
},
["Initial Monk"] = {
362170,
},
["Jebs Monokel"] = {
362176,
},
["Kreide des unermüdlichen Griffs"] = {
362185,
},
["[DNT] Ping Orb"] = {
362187,
362199,
},
["Automatischer Greifhaken"] = {
362191,
},
["Unerbittliches Elend"] = {
362192,
},
["Durchgebrochen"] = {
362200,
},
["[DNT] Cancel Orbs"] = {
362203,
},
["Die Singularität"] = {
363634,
},
["Vomhops!"] = {
362209,
362210,
362215,
},
["Quests der Phase 8 von Kapitel 4 beginnen"] = {
362223,
},
["Aura von Jaina beschwören"] = {
362225,
},
["Aura von Thrall beschwören"] = {
362226,
},
["Derwischian beschwören"] = {
362229,
362230,
369730,
},
["Tethalash beschwören"] = {
362259,
362260,
},
["Nethalan beschwören"] = {
362262,
362263,
},
["Chiffren, Woche 8"] = {
362290,
},
["Chiffren, Woche 1"] = {
362295,
},
["Chiffren, Woche 2"] = {
362296,
},
["Chiffren, Woche 3"] = {
362299,
},
["Chiffren, Woche 4"] = {
362300,
},
["Chiffren, Woche 5"] = {
362301,
},
["[DNT] Summon Overgrowth"] = {
362303,
},
["Chiffren, Woche 6"] = {
362304,
},
["Chiffren, Woche 7"] = {
362305,
},
["Barriere deaktivieren - Osten"] = {
362306,
},
["JDP - Test - ScreenEffect"] = {
362311,
},
["[DNT] Enable Energize Orb Extra Button"] = {
362322,
},
["Kugel ermächtigen"] = {
362323,
},
["[DNT] KCtP: Orb Energized"] = {
362330,
},
["Geofusionierte Stärke"] = {
362333,
},
["Splitter des Zweifels"] = {
362339,
},
["Geometalltotem"] = {
362338,
},
["Unterdrückungsverbindung"] = {
362341,
},
["Mod Scale 100%"] = {
362346,
},
["Festsetzende Waffe"] = {
362353,
},
["[DNT] Energized Orb A VFX"] = {
362356,
},
["[DNT] Energized Orb B VFX"] = {
362360,
},
["[DNT] Energized Orb C VFX"] = {
362364,
},
["[DNT] Energized Orb D VFX"] = {
362365,
},
["Plünderobjekte entfernen"] = {
362366,
},
["Regen der Verzweiflung"] = {
362391,
362392,
362393,
362395,
362396,
},
["Firims Mittlerportal"] = {
362398,
362443,
362446,
},
["Spiegelbild der verlorenen Seele"] = {
362402,
},
["Seelenenergie"] = {
362404,
},
["Königsgram hungert"] = {
362406,
},
["Martyrium"] = {
362422,
363893,
},
["[DNT] Poco Scanning"] = {
362423,
},
["Seelensplitter zurückgewinnen"] = {
362424,
},
["Soul Shard Area Trigger"] = {
362425,
},
["Abgestimmt"] = {
362426,
372195,
1246718,
},
["Materiezerfall"] = {
362430,
362440,
364881,
366805,
},
["Talente"] = {
362431,
},
["[DNT] Spells Equipped Counter - Offensive"] = {
362442,
},
["Übertragen"] = {
362450,
},
["Ping - Eye"] = {
362451,
},
["[DNT] Voice Glyph A"] = {
362452,
},
["Orbs Absorbed (DNT)"] = {
362454,
},
["Stärkungszauber (Flächeneffekt)"] = {
362455,
362571,
362756,
362758,
},
["[DNT] Voice Glyph B"] = {
362457,
},
["[DNT] Voice Glyph C"] = {
362458,
},
["[DNT] Voice Glyph D"] = {
362459,
},
["[DNT] Voice Glyph E"] = {
362460,
},
["[DNT] Voice Glyph F"] = {
362461,
},
["[DNT] Fallen Automa"] = {
362463,
},
["[DNT] Channel Domination"] = {
362464,
362465,
363390,
},
["[DNT] Domination Shaping"] = {
362466,
},
["Mirror Image Spawn (Ignore Phase Shift)"] = {
362473,
},
["Mirror Image (Ignore Phase Shift)"] = {
362474,
},
["Zum Gefäß zurückkehren"] = {
362476,
},
["Ermächtigte Bestrafermine"] = {
362488,
362489,
},
["Shade Phase Spawn Visual Cosmetics"] = {
362490,
},
["Flinkfeder beschwören"] = {
362491,
},
["Shade Weather Cosmetics"] = {
362493,
},
["Zeremonie zur Erschaffung des Schemens"] = {
362496,
362497,
362500,
},
["Flight (DNT)"] = {
362503,
362520,
362523,
},
["Griff der Herrschaft"] = {
362505,
369125,
},
["[DNT] Player Left Circle"] = {
362508,
},
["Cancel Fleet-Featherve"] = {
362509,
},
["[DNT] Enemy Entered Circle"] = {
362511,
},
["Lore Console - Buff - Area Trigger Visual"] = {
362512,
},
["Zerstörung (Anstiegsaura)"] = {
362513,
},
["Kodah überwältigt"] = {
362517,
},
["[DNT] Remove Feared"] = {
362526,
},
["[DNT] Exit ZM"] = {
362527,
},
["Barriere deaktivieren - Westen"] = {
362528,
},
["Barriere deaktivieren - Süden"] = {
362529,
},
["[DNT] Death Aura"] = {
362531,
},
["Primus Arrangement Locus Visual (DNT)"] = {
362533,
},
["Primus Arrangement Locus Gained - Player [DNT]"] = {
362536,
},
["Krav'rel to Azure Archives (DNT)"] = {
362544,
},
["Azure Archives to Camp Antonidas  (DNT)"] = {
362553,
},
["Fortschreitende Macht"] = {
362560,
},
["\"We are Leaving\" Exit Trigger"] = {
362561,
},
["[DNT] Attuning"] = {
362563,
362564,
},
["[DNT] Fallen Mawsworn"] = {
362575,
},
["Bombing Run (DNT)"] = {
362577,
},
["Cosmetic - Stand, 0%"] = {
362578,
},
["[DNT] Progenitor Defense Orb"] = {
362580,
},
["[DNT] Progenitor Defense Bolt"] = {
362583,
},
["[DNT] Opening Portal"] = {
362588,
},
["Kalthraz Fortress to Azure Archives (DNT)"] = {
362589,
},
["Echos von Stratholme"] = {
362593,
362609,
362764,
362765,
362767,
364034,
364036,
364037,
364072,
},
["Pocopocs Geschwindigkeitserhöhung"] = {
362600,
},
["Schöpfungskatalysator benutzen"] = {
362606,
},
["Interior Locus Formation Gained - Player [DNT]"] = {
362607,
},
["Locusverschiebung"] = {
362608,
362642,
362648,
362676,
362677,
362678,
362679,
362680,
363385,
363474,
363507,
364413,
366839,
367289,
},
["Vorreiterspurt"] = {
362611,
363693,
368178,
},
["Ephemere Annäherungsmine"] = {
362619,
362959,
},
["Weltboss"] = {
362621,
372891,
372892,
372893,
372894,
372895,
372896,
},
["Partikel manifestieren"] = {
362624,
},
["Wahre Aura"] = {
362627,
364872,
364875,
},
["Kalecgos fliegt vorbei"] = {
362630,
},
["[DNT] Nesting Hawks Participation Aura"] = {
362632,
},
["[DNT] KC: Grant Talk Credit Exile"] = {
362635,
},
["[DNT] KC: Periodically Trigger KC"] = {
362636,
},
["Gefräßigkeit"] = {
362637,
},
["Gestohlenes Relikt"] = {
362638,
},
["Teleport to Platform 1 (DNT)"] = {
362641,
},
["Teleport to Platform 2 (DNT)"] = {
362645,
},
["Secundus Arrangement Locus Gained - Player [DNT]"] = {
362646,
},
["Secundus Arrangement Locus Visual (DNT)"] = {
362647,
},
["Kosmisches Leck"] = {
362650,
},
["Kosmische Energie absorbieren"] = {
362651,
},
["Vorsatz"] = {
362652,
},
["Leporiden werfen"] = {
362655,
},
["[DNT] Grab Bunny"] = {
362656,
},
["[DNT] Exile Name Change"] = {
362658,
},
["Ausrichtungsverschiebung"] = {
362659,
},
["[DNT] Energizing Aura"] = {
362660,
},
["Teleport to Platform 3 (DNT)"] = {
362662,
},
["Teleport to Platform 4 (DNT)"] = {
362663,
},
["Teleport to Platform 5 (DNT)"] = {
362664,
},
["Teleport to Platform 6 (DNT)"] = {
362665,
},
["Teleport to Starting Chamber (DNT)"] = {
362666,
},
["Tertius Arrangement Locus Gained - Player [DNT]"] = {
362667,
},
["Quartus Arrangement Locus Gained - Player [DNT]"] = {
362668,
},
["Quintus Arrangement Locus Gained - Player [DNT]"] = {
362669,
},
["Ultimus Arrangement Locus Gained - Player [DNT]"] = {
362670,
},
["Tertius Arrangement Locus Visual (DNT)"] = {
362671,
},
["[DNT] Flag Tracking Quest - Exile Name Change"] = {
362672,
},
["Quartus Arrangement Locus Visual (DNT)"] = {
362673,
},
["Quintus Arrangement Locus Visual (DNT)"] = {
362674,
},
["Ultimus Arrangement Locus Visual (DNT)"] = {
362675,
},
["Add Aura Stacks - Progenitor Power + 12 (DNT)"] = {
362687,
},
["Wurmlochfragmente"] = {
362693,
},
["Interdimensionales Wurmloch"] = {
364669,
},
["Fungusephemera"] = {
362694,
},
["Ephemeres Tempo"] = {
362695,
},
["Summon Summon Energy Orb [DNT]"] = {
362696,
},
["Missile: Summon Cosmic Energy Orb [DNT]"] = {
362697,
},
["Ping Orb [DNT]"] = {
362703,
},
["Add Aura Stacks - Progenitor Power + 1 (AOE) (DNT)"] = {
362704,
},
["[DND] Cancel Pet Upgrades - Mount"] = {
362707,
},
["Aggressive Koroutinen"] = {
362708,
365520,
},
["Zuschauen"] = {
362709,
},
["Bogenfeger"] = {
362710,
},
["[DND] Cancel Pet Upgrades - Aggressive Coroutines"] = {
362713,
},
["Schleudergang"] = {
362715,
362716,
},
["[DNT] Phase: Exile Not Battling Devourers"] = {
362718,
},
["Ghost Visual Cosmetics"] = {
362719,
368977,
369016,
370833,
1310452,
},
["Beim Vorherigen zuschauen"] = {
362720,
},
["Beim Nächsten zuschauen"] = {
362722,
},
["Area Trigger: Cosmic Leak [DNT]"] = {
362724,
366265,
},
["Kollidierende Energien"] = {
362726,
},
["Aura des sicheren Fallens"] = {
362728,
},
["[PH] Reset Pet Upgrades - Action Set Trigger"] = {
362729,
},
["Interdimensionales Wurmloch B nach A"] = {
362735,
363603,
},
["[DNT] Hungry Hawk Active Aura"] = {
362736,
},
["[DNT] Ping Wasps"] = {
362737,
},
["Pre-Prod Scene (DNT)"] = {
362742,
},
["[DNT] Ping: Pause Position"] = {
362745,
},
["Kanalisierungsfehlschlag"] = {
362747,
},
["Kosmischer Elementar"] = {
362748,
},
["Regenerative Suspension"] = {
362751,
},
["Azurathel im Sturmrisskrater sehen"] = {
362752,
},
["Injured (DNT)"] = {
362755,
},
["Hastige Einsicht"] = {
362757,
},
["Interdimensionales Wurmloch A nach B"] = {
362761,
363600,
},
["Soul Despawn Visual"] = {
362766,
413980,
},
["Irrsinnige Entschlossenheit"] = {
362780,
},
["Sprache: Verbal 2"] = {
362785,
362786,
},
["Kolossalen Aureliden besiegt"] = {
362787,
362788,
},
["Interact (Summon Pocopoc) [DNT]"] = {
362789,
},
["Sprache: Glyphisch 2"] = {
362790,
},
["Sprache: Schnittstelle 1"] = {
362791,
},
["Sprache: Schnittstelle 2"] = {
362792,
},
["Zentraler Strahl"] = {
362794,
},
["[DNT] Sand Disturbance"] = {
362796,
},
["Kosmische Strahlung"] = {
1228367,
1232894,
1237776,
1260766,
1260777,
1260779,
1260781,
1260786,
1260814,
},
["Schlundschlag"] = {
362804,
362807,
363486,
363519,
},
["Maw Blast Periodic (DNT)"] = {
362808,
},
["Poco-Präzisionsschuss"] = {
362809,
363384,
365198,
},
["Versteckter Schlüssel"] = {
362810,
362813,
362816,
},
["Poco-Strahl"] = {
362811,
},
["Set Vignette Record Script Data (DNT)"] = {
362814,
},
["Credit - Ingress Phase Placed [DNT]"] = {
362815,
},
["Set Vignette Record (DNT)"] = {
362817,
},
["Poco-Bumm!"] = {
362818,
},
["Stumm"] = {
362820,
},
["Poco-Schutz"] = {
362821,
},
["Channel from Player to Door Bunny (DNT)"] = {
362822,
},
["Freigeschaltet 01"] = {
362823,
},
["Freigeschaltet 02"] = {
362824,
},
["Freigeschaltet 03"] = {
362825,
},
["Aura 01 [DNT]"] = {
362826,
},
["Aura 02 [DNT]"] = {
362827,
},
["Aura 03 [DNT]"] = {
362828,
},
["Teleport to Out of Vessel Chamber (DNT)"] = {
362829,
},
["Channel from Pocopoc to Vessel (DNT)"] = {
362830,
},
["Pocopoc Activates Vessel [DNT]"] = {
362831,
},
["Cancel Aura Stacks - Progenitor Power - 99 (DNT)"] = {
362832,
},
["Zerbrechende Rissschläge"] = {
362846,
363631,
},
["Visual: Cosmic Leak [DNT]"] = {
362845,
},
["PvP Stats - Spec Stat Template - All Specs (Mage Tower Edition)"] = {
362847,
},
["Pocopoc Preview [DNT]"] = {
362848,
},
["Hyperlichtfunkennova"] = {
363718,
363719,
370026,
},
["[DND] Override Spell - Spider Ability Rank 00"] = {
362852,
},
["[DNT] Ping: Comment"] = {
362854,
362856,
},
["Ambience Return (DNT)"] = {
362855,
},
["Echos von Andorhal"] = {
362863,
362864,
363025,
363026,
},
["[DNT] Progenitor Energy Zap"] = {
362866,
},
["Exit (Fail) [DNT]"] = {
362869,
},
["[DNT] Ping Birds"] = {
362871,
384728,
432665,
1225002,
1236698,
},
["[DNT] Unstable Progenitor Energy"] = {
362872,
},
["Temporalkomprimierung"] = {
362874,
362877,
},
["Can Have Elder Ara Guardian Outside Provis Esper [DNT]"] = {
362875,
},
["Ping Elder Ara Guardian [DNT]"] = {
362886,
},
["Oracle Missile (DNT)"] = {
362889,
},
["[DND] Override Spell - snail Ability Rank 00"] = {
362896,
},
["Portal des Primus"] = {
362901,
},
["Open Catalyst Wards Door [DNT]"] = {
362902,
},
["Reist zum Ring der Schicksale"] = {
362903,
},
["Energieprüfung für Kurator (100)"] = {
362906,
},
["Energieleiste des Kurators"] = {
362907,
},
["Hyperlichtkurator, kosmetisch"] = {
362908,
364027,
},
["Animawyrm abbrechen"] = {
362925,
},
["Alle Beschwörungen verschwinden lassen"] = {
362926,
},
["Despawn All Summons [DNT]"] = {
362927,
},
["Start RTC: Boss Arrives [DNT]"] = {
362929,
},
["End RTC: Boss Arrives [DNT]"] = {
362930,
},
["Pocopocs Flucht"] = {
362933,
362954,
},
["Hyperlichtkuratoren"] = {
362937,
362949,
363252,
363576,
363595,
},
["[DND] Override Spell - Beetle Ability Rank 00"] = {
362938,
},
["Dornenstachel"] = {
1247746,
},
["Is On Peak [DNT]"] = {
362950,
},
["[DND] Override Spell - Elemental Ability Rank 00"] = {
362953,
},
["[DNT] Carry Orb through Barrier"] = {
362958,
},
["Regeneration des Unendlichen"] = {
362961,
},
["[DNT] Ping local Enemies"] = {
362964,
1232604,
1233421,
},
["Kosmische Kugel tragen"] = {
362966,
},
["Blocker: Can Get Credit [DNT]"] = {
362967,
},
["Turn-In Orb [DNT]"] = {
362968,
363007,
},
["Trigger Scene"] = {
362972,
362981,
},
["Wyrmverfolgung"] = {
362974,
},
["Pelagosverfolgung"] = {
362975,
},
["Meisterschaft: Riesentöter"] = {
362980,
},
["Zerschmettern des Unendlichen"] = {
362984,
},
["Erholsames Licht"] = {
362990,
362991,
},
["[DND] Power Bar  - Aura - Supportive Coroutine"] = {
362996,
},
["Summon Orb [DNT]"] = {
367251,
},
["[DND] Cancel Pet Upgrades - Supportive Coroutine"] = {
362998,
},
["Oracle Missile To Ground (DNT)"] = {
362999,
},
["Ping Corpses [DNT]"] = {
363001,
},
["Oracle Awakens (DNT)"] = {
363002,
},
["Paralyseimmunität"] = {
363003,
},
["[DNT] Delay for Immunity"] = {
363004,
},
["Kill Credit: Done!"] = {
363008,
},
["Progenitortrank trinken"] = {
363010,
},
["Dropping Stuff [DNT]"] = {
363012,
},
["Unendlicher Überschuss"] = {
363013,
},
["Relikt nähern"] = {
363014,
},
["Wasps Everywhere [DNT]"] = {
363015,
},
["Ground Opens Up [DNT]"] = {
363016,
},
["Progenitor Drip [DNT]"] = {
363017,
},
["Nekrotische Klauen"] = {
363019,
363020,
364329,
365437,
365438,
},
["Zu Königsgram zurückkehren"] = {
363022,
},
["Zeremonie zum Verschwinden des Schattens"] = {
363023,
},
["Relikt dechiffrieren"] = {
363034,
363139,
363258,
363575,
363594,
363961,
365577,
367711,
},
["Tethos Summon [DNT]"] = {
363035,
},
["Ephemerer Eifer"] = {
363036,
363101,
},
["Schlüsselstein herstellen"] = {
363038,
},
["Trigger Next Phase"] = {
363039,
443486,
},
["Gebräu der Gefallenen"] = {
363041,
},
["Schöpfungskatalysator-Minispiel, Verfolgungsaura"] = {
363043,
},
["Schlüsselstein herstellen fehlgeschlagen"] = {
363050,
},
["Kachel A drücken"] = {
363051,
},
["Kachel B drücken"] = {
363052,
},
["Kachel C drücken"] = {
363053,
},
["Kachel D drücken"] = {
363054,
},
["Kachel E drücken"] = {
363055,
},
["Kachel F drücken"] = {
363056,
},
["Trigger Remove Tile A"] = {
363059,
},
["Trigger Remove Tile B"] = {
363060,
},
["Trigger Remove Tile C"] = {
363061,
},
["Trigger Remove Tile D"] = {
363062,
},
["Trigger Remove Tile E"] = {
363063,
},
["Trigger Remove Tile F"] = {
363065,
},
["Einen Stapel der Verfolgungsaura des Schöpfungskatalysator-Minispiels entfernen"] = {
363067,
},
["Drücken"] = {
363070,
367027,
367030,
367031,
367032,
1309457,
},
["[DNT] AIcast Start Q4 Convo"] = {
363072,
},
["Mobilitätskonter"] = {
363074,
},
["Defensivkonter"] = {
363076,
},
["[DNT] Spells Equipped Counter - Utility"] = {
363078,
},
["[DNT] Dragonsmeet to Emerald Gardens"] = {
363083,
},
["Kosmische Verschiebung"] = {
363090,
},
["Scorxia reiten"] = {
363089,
},
["Sieg über Spielercharakter"] = {
363091,
},
["Scorxia beschwören"] = {
363097,
},
["Rückblende: Gegenangriff"] = {
363098,
},
["Nascence Attendant Ride (DNT)"] = {
363102,
363103,
},
["Luftschiff"] = {
363104,
431964,
431965,
436030,
436114,
446187,
449772,
449790,
449791,
450457,
453376,
453849,
454344,
455589,
},
["Nascence Attendant Ride Cancel (DNT)"] = {
363105,
},
["Supernova der Genesis"] = {
363112,
},
["Kbato"] = {
363113,
363918,
},
["Urzeitlicher Ausstoß"] = {
363119,
},
["Verschlingerspalt"] = {
363122,
},
["Vernichtet"] = {
363131,
364945,
},
["Phase 1 abgeschlossen"] = {
363137,
},
["Die Todesschneise"] = {
363138,
363140,
363180,
363187,
363188,
363189,
363190,
363192,
363193,
363196,
},
["Energieprüfung für Xy'mox (100)"] = {
363141,
},
["Relikt nähern 1"] = {
363142,
},
["Leichte Verschiebung"] = {
363143,
},
["Mittlere Verschiebung"] = {
363144,
},
["Schwere Verschiebung"] = {
363145,
},
["Sturmrisskrater, Rückblende"] = {
363146,
},
["Flegelangriffstest"] = {
363147,
},
["Progenitorkugel beschwören"] = {
363149,
363150,
},
["Checking Orb [DNT]"] = {
363151,
},
["Checking Orb (Return) [DNT]"] = {
363156,
},
["Cosmic Energy Visual (DNT)"] = {
363157,
},
["Ride Orb Interaction (DNT)"] = {
363160,
},
["Ejected from Progenitor Orb (DNT)"] = {
363161,
},
["Ride Progenitor Orb 2 (DNT)"] = {
363162,
},
["[DNT] Apply Customization"] = {
363163,
},
["Sphärensprung 1"] = {
363166,
},
["Mechanismus der Auslöschung"] = {
363174,
},
["Ruf der Auslöschung"] = {
363175,
},
["Schlundschemen erscheinen"] = {
363176,
},
["Rächer (ermächtigt)"] = {
363181,
},
["Aasaura"] = {
363184,
},
["Klaustrophobisch (ermächtigt)"] = {
363185,
},
["Ansteigender Schaden durch 'Schrei der Verdammten'"] = {
363197,
},
["Verstärkt: Verdammnisleitungen (ermächtigt)"] = {
363206,
},
["Verstärkung (ermächtigt)"] = {
363208,
},
["Gehärtet (ermächtigt)"] = {
363212,
},
["Verstärkt: Anhänger von Klontzas (ermächtigt)"] = {
363215,
},
["Abriegeln (ermächtigt)"] = {
363218,
},
["Wütend (ermächtigt)"] = {
363219,
},
["Set Floor Layout Intermission"] = {
363221,
},
["Verstärkt: Reflektierend (ermächtigt)"] = {
363224,
},
["Übernatürliche Macht (ermächtigt)"] = {
363226,
},
["Thanatophobie (ermächtigt)"] = {
363227,
},
["Entsetzliche Schatten"] = {
363232,
},
["[DNT] Set Values"] = {
363234,
},
["Finten und Fallen (ermächtigt)"] = {
363237,
},
["Unnatürliche Magie (ermächtigt)"] = {
363238,
},
["Unnatürliche Stärke (ermächtigt)"] = {
363240,
},
["Verstärkt: Unaufhaltsam (ermächtigt)"] = {
363244,
},
["Unaufhaltsam (ermächtigt)"] = {
363247,
},
["Instabile Verdammnis (ermächtigt)"] = {
363248,
},
["Vombatabeutel"] = {
363255,
},
["Saezurah beschwören"] = {
363260,
363261,
},
["Firim beschwören"] = {
363262,
363263,
},
["Broken Shore Scene [DNT]"] = {
363268,
},
["Zeitteleport zur Verheerten Küste"] = {
363271,
},
["Zeitteleport zum Temporalen Konflux"] = {
363277,
},
["Zeitteleport nach Azmerloth"] = {
363280,
},
["Fehlstart"] = {
363282,
},
["Verderbnis bannen"] = {
363283,
363284,
},
["[DNT] Low Progenitor Energy"] = {
363286,
},
["Channel Pocopoc to Nascence Attendant Vehicle (DNT)"] = {
363288,
},
["Attendant Vehicle Found - Ping Pocopoc (DNT)"] = {
363289,
},
["Im Kreis"] = {
363290,
},
["On 1st Platform (DNT)"] = {
363291,
},
["Cancel On Third Platform (DNT)"] = {
363292,
},
["Felsschmetterer"] = {
363293,
363294,
},
["Ping Rubble - Locus Shift  (DNT)"] = {
363295,
},
["Zeitteleport zu den Gnollkriegen"] = {
363296,
},
["Konstellar"] = {
363298,
363629,
365277,
365282,
365286,
365552,
367273,
},
["Ewigkeitsantrieb"] = {
363300,
363340,
363407,
363954,
368046,
368540,
368542,
368965,
},
["[DNT] Remove Aura"] = {
363308,
1222870,
1293796,
},
["[DNT] Cancel Summons and Debuffs"] = {
363309,
},
["Summon"] = {
363313,
},
["Roped Bird [DNT]"] = {
363314,
},
["Credit - Ingress Fragment 1 Acquired  [DNT]"] = {
363317,
},
["Credit - Ingress Fragment 2 Acquired  [DNT]"] = {
363318,
},
["Credit - Ingress Fragment 3 Acquired  [DNT]"] = {
363319,
},
["[DNT] Console 1 - Cypher No Longer Detected - Reopen Console"] = {
363320,
},
["Ping Rubble - Transport Symbol  (DNT)"] = {
363321,
},
["Ping Rubble - Ingress Phrase  (DNT)"] = {
363322,
},
["Chiffre aktiv"] = {
363326,
},
["Automatische Wiederherstellung"] = {
363430,
364311,
},
["Eiserner Griff"] = {
363332,
370718,
},
["Kreatur"] = {
363335,
},
["Gabe von Azeroth"] = {
363338,
},
["[DNT] Console 2 - Cypher No Longer Detected - Reopen Console"] = {
363342,
},
["Piekfeiner Pocopoc"] = {
363346,
},
["Auslöser für Gabe von Azeroth"] = {
363354,
},
["Protoformfehlausrichtung"] = {
363356,
},
["Protoformbauplan erzeugen"] = {
363357,
},
["Herausforderung abgeschlossen"] = {
363360,
363361,
363362,
363363,
363364,
363365,
363367,
363368,
363369,
363370,
363371,
363372,
},
["Nest anpingen"] = {
363373,
363383,
},
["Sauger"] = {
441488,
},
["Wächterpassagier"] = {
363376,
364273,
},
["[DNT] High Progenitor Energy"] = {
363378,
},
["Temporalbeschleunigung"] = {
363379,
383418,
396195,
396204,
417581,
1230571,
},
["Protolebensbauplan erschaffen"] = {
363382,
},
["Verteidigungsmodus"] = {
363392,
},
["Bauplan konvertieren"] = {
363393,
},
["Ramm-bazamba"] = {
363394,
},
["Disharmonisches Schmettern"] = {
363396,
},
["[DNT] Teleporter"] = {
363398,
},
["Progenitorschmieden"] = {
363404,
},
["Arktischer Angriff"] = {
456230,
},
["Vorreiterringe"] = {
363412,
364393,
364394,
364395,
364465,
365467,
365593,
365603,
365607,
},
["Genesisringe"] = {
363418,
363419,
363520,
363662,
364385,
365468,
365606,
365609,
365610,
365618,
365619,
365711,
366754,
368892,
},
["Fraktalhülle"] = {
364229,
368671,
},
["Fraktalenergie"] = {
363415,
},
["[DNT] Death Ping Boss"] = {
363417,
376731,
},
["[DNT] I Know Console 1 is Deactivated"] = {
363421,
},
["[DNT] I Know Wall Is Active"] = {
363422,
},
["[DNT] I Know Console 2 is Deactivated"] = {
363424,
},
["Eine einfache Aufgabe"] = {
363425,
},
["Brennende Kerze"] = {
363426,
},
["Ausgelöschte Kerze"] = {
363427,
},
["Ephemerastrahl"] = {
363431,
363516,
},
["Checking Golden Orb [DNT]"] = {
363432,
},
["Temporalinterferenz"] = {
363434,
},
["Vespiden beschwören"] = {
363436,
},
["Checking Golden Orb (Return) [DNT]"] = {
363437,
},
["Pochut"] = {
363442,
},
["Allgemeiner Auslöser 22"] = {
363443,
},
["Trigger Backup Stage Test"] = {
363444,
},
["Poc Test"] = {
363445,
},
["Zeitteleport zum Krieg der Sandstürme"] = {
363446,
},
["Mit Wespen bedeckt"] = {
363450,
363452,
363454,
363459,
363461,
},
["Protolebensschmiede"] = {
363451,
},
["Zeitteleport zu den Trollkriegen"] = {
363453,
},
["Zeitteleport zur Pandarenrevolution"] = {
363455,
},
["Zeitteleport zum Schwarzen Imperium"] = {
363458,
413931,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["Kleiner Kern"] = {
363467,
363468,
},
["Lebendiger Schatten"] = {
1221230,
},
["Beherrschter Kern"] = {
363476,
363551,
363553,
},
["Resonator des Gladiators"] = {
363489,
370037,
},
["Zügel greifen"] = {
363482,
363487,
363488,
363511,
366652,
368703,
368704,
},
["Elite des Kartells"] = {
363485,
},
["Sichel des Löwen"] = {
363830,
},
["Feuriger Rausch"] = {
383634,
},
["Anordnung des Internus Locus"] = {
363509,
},
["Instabile Materie"] = {
363517,
365278,
366160,
368492,
},
["Verfluchte Schöpfung"] = {
363525,
},
["Hassschmettern"] = {
363536,
},
["Alle Pylonen auf beherrscht stellen"] = {
363528,
},
["[DNT] Spike Ball Area Trigger"] = {
363529,
},
["Geplättet"] = {
363530,
441011,
},
["Protoformstrahlen"] = {
363537,
},
["Ermächtigtes Bollwerk"] = {
363540,
363541,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian"] = {
363546,
369273,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 2"] = {
363547,
369272,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 3"] = {
363548,
369271,
},
["[DND] Ability 2 Aura"] = {
363549,
},
["Konsole 1 aktiviert"] = {
363550,
},
["Konsole 2 aktiviert"] = {
363552,
},
["Konsole 3 aktiviert"] = {
363554,
},
["Konsole 4 aktiviert"] = {
363555,
},
["Konsolen ausschalten"] = {
363556,
},
["[DNT] Pretend Dead (Emerge Anim)"] = {
363559,
},
["Erntezeit"] = {
363885,
363887,
364173,
367954,
},
["Abwehren"] = {
363567,
1239027,
},
["Troll"] = {
363568,
},
["[DND] Guardian Driver Enter"] = {
363570,
369491,
},
["[DNT] Blocked Chest Visual"] = {
363571,
367553,
},
["Dechiffrierer des Kartells Xy"] = {
363573,
363596,
365428,
},
["Jailer Moves Out Troops (DNT)"] = {
363577,
},
["[DND] Ability 3 Aura"] = {
363579,
},
["Disharmonische Rückkopplung"] = {
363580,
},
["Wir gehen"] = {
363583,
363585,
},
["Progenitorteleporter"] = {
363584,
},
["Notbarriere"] = {
363586,
},
["Endloser Runenwalzer"] = {
364197,
366008,
},
["Erbitterter Zweikampf"] = {
364668,
},
["Tornadoauslöser"] = {
364234,
364235,
364238,
364556,
},
["Instabile Antimaterie"] = {
363593,
365279,
},
["Konsole aktiviert"] = {
363605,
},
["Open Window: Explorer- Zip Line [DNT]"] = {
363606,
},
["Kosmisches Partikel"] = {
363612,
364337,
364338,
364564,
364566,
364586,
364599,
369695,
},
["[DNT] Initialize Customization"] = {
363614,
},
["Construction Done [DNT]"] = {
363615,
},
["[DNT] Random Glyph A"] = {
363616,
},
["Kern erschaffen - Klein"] = {
363618,
363623,
365233,
},
["Seilrutschenstrahl"] = {
363619,
},
["[DNT] Ping Vfx Bunny"] = {
363620,
},
["[DNT] Cancel Random Glyph Aura"] = {
363621,
},
["[DNT] Random Glyph B"] = {
363624,
},
["[DNT] Random Glyph C"] = {
363625,
},
["[DNT] Random Glyph D"] = {
363626,
},
["[DNT] Random Glyph E"] = {
363627,
},
["[DNT] Random Glyph F"] = {
363628,
},
["Gestalt annehmen"] = {
363635,
363636,
363637,
363993,
366936,
},
["Uralter Translokator"] = {
363638,
},
["Großer Kern"] = {
363640,
363649,
},
["Verriegelungsaura von 'Rissschlag'"] = {
363641,
},
["Konfiguration aktualisieren"] = {
363642,
},
["Kern erschaffen - Groß"] = {
363645,
363647,
},
["Jailer's Attack on Zerith Mortis (DNT)"] = {
363654,
},
["Kern erschaffen - Instabil"] = {
363657,
363659,
367200,
},
["[DNT] Automa Nudged"] = {
363661,
},
["Mordrausch"] = {
1222698,
},
["Interact (Summon Zip Line Bunny) [DNT]"] = {
363670,
},
["Feuerherz"] = {
460942,
},
["Arkane Klarheit"] = {
363683,
363685,
},
["Schleimschlag"] = {
363686,
363764,
464285,
464336,
},
["Trägt Schatz"] = {
363697,
387070,
387082,
},
["Drop Treasure [DNT]"] = {
363700,
},
["Geduldiger Bufonid"] = {
365061,
},
["Hüpferprototyp"] = {
365062,
},
["Fallen gelassener Schatz"] = {
363705,
},
["Rostroter Bufonid"] = {
365063,
},
["Gequälte Schöpfung"] = {
363707,
363711,
363714,
},
["Plötzlicher Sturm"] = {
363716,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["Qualschleife"] = {
363726,
},
["Verbundene Essenz"] = {
363728,
365337,
365339,
},
["Kosmische Inbrunst"] = {
363739,
363741,
},
["Modify PE Timer [DNT]"] = {
363742,
},
["Beschworener Sturmling"] = {
363750,
373546,
},
["Modify PE Progress [DNT]"] = {
363751,
},
["Channel: Lightning Storm [DNT]"] = {
363756,
386112,
419615,
},
["Channel: Water Orb [DNT]"] = {
363761,
},
["[DNT] Teleport Corpses"] = {
363762,
363763,
365863,
},
["Unterströmungen"] = {
363768,
363769,
363770,
},
["Wilde Böen"] = {
363775,
363778,
},
["[DNT] Ongoing Boss"] = {
363776,
},
["[DNT] Ping Wave Controller Boss"] = {
363777,
},
["Primalist Amplifier - Storm"] = {
363781,
},
["Versklaven des Sturms"] = {
363785,
},
["Sturmgeschoss"] = {
363787,
},
["Interaktion mit Pocopoc"] = {
363790,
},
["Area Trigger: Tornado [DNT]"] = {
363791,
},
["Befehl: Zerstörung"] = {
363797,
},
["[DNT] Elder Ara Missile"] = {
363798,
363807,
},
["[DNT] Reforging RP"] = {
363801,
},
["Swimming"] = {
363815,
},
["Pralle Wurzel"] = {
363816,
365553,
372552,
},
["Strahl der prallen Wurzel"] = {
363822,
},
["Portalstein öffnen"] = {
363824,
363825,
367326,
},
["[DNT] Kill Credit: Open Ancient Waystone"] = {
363826,
},
["[DNT] Ping Rare"] = {
363828,
},
["Gräber verschwinden lassen"] = {
363841,
},
["Artefakt tragen"] = {
363845,
411075,
411077,
},
["Player Tester [DNT]"] = {
363846,
363847,
},
["Despawn Demons [DNT]"] = {
363848,
},
["Demon Tester [DNT]"] = {
363849,
363850,
},
["Invasion!"] = {
363851,
363852,
363853,
363854,
363855,
363856,
},
["Firim Stand [DNT]"] = {
363857,
},
["Visual: Shaper Interacting with Orb [DNT]"] = {
363860,
},
["Ephemere Wolke"] = {
363861,
},
["Cancel - Carry Orb (DNT)"] = {
363864,
},
["Anordnung des Primus Locus"] = {
363867,
},
["Extrahiert"] = {
363868,
},
["Ausgräber beschwören"] = {
363874,
363875,
},
["Skripteffekt"] = {
363876,
},
["Automagräber"] = {
363877,
363878,
},
["Offensiven analysieren"] = {
363888,
},
["Analysiert"] = {
363891,
},
["Archetyp der Entdeckung"] = {
363894,
},
["Bolvar beschwören"] = {
363901,
363902,
363903,
363904,
},
["Gemischtes Einzel"] = {
363905,
363908,
369691,
392133,
392794,
392795,
392796,
},
["Druckaufbau"] = {
363917,
366769,
},
["Firimtransportmittel rufen"] = {
363914,
},
["Urzeitliche Macht"] = {
1272937,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
},
["Vergangenes Ich"] = {
363940,
371803,
371869,
419430,
470785,
471109,
},
["[PH] Pocopoc Zone Ability Skill"] = {
363942,
},
["[DNT] Orb of Transference"] = {
363946,
},
["Unsterbliche Technik"] = {
364676,
},
["Avatar der Zerstörung"] = {
456975,
1245089,
},
["Sphärensprung 2"] = {
363956,
},
["Sphärensprung 3"] = {
363957,
},
["Relikt nähern 2"] = {
363959,
},
["Relikt nähern 3"] = {
363960,
},
["Kristallaegis"] = {
363962,
},
["Kristalliner Schutz"] = {
363963,
},
["Terraforming"] = {
364048,
},
["Falltür öffnen"] = {
363969,
374055,
374056,
},
["Falltür schließen"] = {
363978,
},
["SmokeTest - DO NOT TOUCH - Area Trigger Mastery Aura"] = {
363987,
},
["Cosmic Aura [DNT]"] = {
363988,
},
["Ebyssian beschwören"] = {
363990,
363991,
364223,
364224,
377919,
377943,
},
["Stellagosa abbrechen"] = {
363992,
},
["Wutausbruch"] = {
364010,
364641,
422964,
422970,
},
["'Lochlicht' abbrechen"] = {
364003,
},
["Rot sehen"] = {
364006,
386486,
},
["Hyperlichtverstärkungen"] = {
364008,
364016,
364046,
364976,
},
["[DND] Upgrades - Talent - Cooldown reduction 2"] = {
364011,
369457,
},
["[DND] Upgrades - Talent - Cooldown reduction 3"] = {
364012,
369458,
},
["Gießereiverschiebung"] = {
364013,
},
["Channel: Earth Spikes [DNT]"] = {
364022,
375412,
419617,
},
["Channel: Lava Ball [DNT]"] = {
364026,
},
["Verwundete Seele"] = {
364029,
},
["Channel: Fire Pillar [DNT]"] = {
364032,
376295,
},
["Hyperlichtaufstieg"] = {
364039,
},
["Aliothe"] = {
364042,
},
["[DNT] Stay Awhile RP"] = {
364053,
381277,
385931,
},
["Ephemere Rückstände"] = {
364059,
},
["[DNT] First Conversation"] = {
364065,
},
["[DNT] Third Conversation"] = {
364066,
},
["[DNT] Second Conversation"] = {
364070,
},
["Degenerieren"] = {
369668,
},
["Kosmetisch - Status Tot (Animationsset)"] = {
364075,
},
["Channel Temporal Orb [DNT]"] = {
364076,
364077,
370362,
},
["Glutdresch beschwören"] = {
364078,
364079,
},
["[DNT] On Approach Conversation"] = {
364080,
},
["Fordragons anpingen"] = {
364083,
},
["Mächtiges Distelteekonzentrat"] = {
364085,
},
["Geist des trügerischen Ziels"] = {
364088,
},
["Dravens Stampfen"] = {
364091,
368211,
},
["Fußlappen des Ausweichens"] = {
364097,
},
["Channel: Carry Supplies (Sack01/02 + Crate01/02) [DNT]"] = {
364100,
},
["Channel: Carry Sack (Sack01/02) [DNT]"] = {
364102,
},
["Channel: Carry Crate (Crate01/02) [DNT]"] = {
364103,
364352,
366378,
},
["Drucken"] = {
364109,
364110,
},
["Druckerauslöser"] = {
364112,
364113,
},
["Channel: Water [DNT]"] = {
364115,
},
["Channel: Storm [DNT]"] = {
364116,
},
["Channel: Lava [DNT]"] = {
364117,
},
["Channel: Fire [DNT]"] = {
364118,
1298177,
},
["Channel: Earth [DNT]"] = {
364119,
407938,
},
["Lords des Schreckens"] = {
364120,
364123,
},
["Channel: Earth to Target [DNT]"] = {
364121,
},
["Channel: Fire to Target [DNT]"] = {
364122,
421149,
},
["Channel: Lava to Target [DNT]"] = {
364124,
372714,
376855,
392906,
392967,
436627,
452570,
},
["Channel: Storm to Target [DNT]"] = {
364126,
},
["Channel: Water to Target [DNT]"] = {
364127,
371654,
},
["Channel: Water from Target [DNT]"] = {
364128,
},
["Channel: Storm from Target [DNT]"] = {
364129,
},
["Channel: Lava from Target [DNT]"] = {
364130,
},
["Channel: Fire from Target [DNT]"] = {
364131,
},
["Channel: Earth from Target [DNT]"] = {
364132,
},
["Channel: Eat From Bowl [DNT]"] = {
364135,
},
["[DNT] Geyser Bunny Spawn"] = {
364136,
},
["Cosmetic - Eat/Drink (Trigger Emote) (ANIM KIT)"] = {
364137,
},
["Channel: Eat From Bowl (SitGround) [DNT]"] = {
364139,
},
["Channel: Eat From Bowl (SitChairHigh) [DNT]"] = {
364140,
},
["Genesispartikel finden"] = {
364141,
364143,
},
["Channel: Drink Bottle [DNT]"] = {
364145,
},
["Channel: Drink Bottle (SitGround) [DNT]"] = {
364146,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 2"] = {
364148,
},
["Channel: Drink Bottle (SitChairHigh) [DNT]"] = {
364149,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 3"] = {
364150,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 4"] = {
364151,
},
["Channel: Show-Off (Fire) [DNT]"] = {
364153,
1237854,
},
["Partikel katalysieren"] = {
364154,
},
["Todesruhe"] = {
364157,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 1"] = {
364158,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 1"] = {
364160,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 1"] = {
364166,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 2"] = {
364168,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 3"] = {
364169,
},
["Instabiles Genesispartikel"] = {
364170,
},
["Channel: Show-Off (Lava) [DNT]"] = {
364172,
},
["Channel: Show-Off (Earth) [DNT]"] = {
364177,
},
["Channel: Show-Off (Storm) [DNT]"] = {
364179,
376174,
},
["Channel: Show-Off (Water) [DNT]"] = {
364188,
},
["[DNT] Door FX"] = {
364192,
369738,
369742,
369743,
411652,
},
["Klein Ko"] = {
364195,
375910,
384679,
},
["Film abspielen"] = {
364196,
381709,
408936,
408987,
408988,
408989,
408991,
408993,
408994,
449530,
449531,
453777,
453779,
464991,
465250,
466106,
1214016,
1214017,
1214019,
1217772,
1217774,
1217778,
1225198,
1231650,
1240685,
1253711,
1253712,
1279524,
1279738,
1279761,
1282014,
1282414,
1282866,
1301058,
1301490,
1310042,
1310043,
1310044,
1314052,
1322552,
1322555,
1322572,
1322638,
},
["Channel: Read Scroll [DNT]"] = {
364199,
},
["Channel: Read Scroll (SitGround) [DNT]"] = {
364200,
1277280,
},
["Channel: Read Scroll (SitChairHigh) [DNT]"] = {
364201,
},
["Ping Self and Summons 1 [DNT]"] = {
364202,
},
["Channel: Scroll Ritual (Water) [DNT]"] = {
364203,
},
["Hereinbrechende Wurzeln"] = {
364210,
364215,
},
["[DNT] Teleport Inside Storeroom (Quest)"] = {
364211,
},
["Channel: Scroll Ritual (Earth) [DNT]"] = {
364218,
},
["Dekonstruktionsstoß"] = {
364219,
},
["Channel: Scroll Ritual (Fire) [DNT]"] = {
364220,
419618,
},
["Channel: Scroll Ritual (Lava) [DNT]"] = {
364221,
},
["Channel: Scroll Ritual (Storm) [DNT]"] = {
364222,
},
["Ebyssian abbrechen"] = {
364225,
},
["Stärke der Herde"] = {
364230,
364232,
364233,
},
["Ewiges Grab"] = {
364243,
364246,
},
["Dunkler Eifer"] = {
1231804,
},
["[DNT] Hold Basket"] = {
364258,
370796,
},
["On the Fly OnAbandon"] = {
364264,
377607,
},
["Wachsende Welle"] = {
364269,
364272,
364280,
364281,
364284,
},
["[DNT] Teleport Inside Storeroom"] = {
364274,
},
["[DNT] Transference"] = {
364275,
364279,
},
["Fleischfressende Wucherung"] = {
364276,
},
["[DNT] Teleport Outside Storeroom"] = {
364278,
},
["[DNT] Oracle Dodecahedron VFX"] = {
364287,
},
["Neugeschmiedete Natur"] = {
364290,
364313,
364314,
364315,
364326,
364327,
},
["[DNT] Teleport Tahli"] = {
364293,
364294,
},
["[DNT] Inside Cradle"] = {
364295,
},
["[DNT] Inside Hallway"] = {
364296,
},
["Ephemere Barriere"] = {
364312,
365036,
366151,
368809,
},
["Überwältigende Essenz"] = {
364318,
},
["Kosmischer Abstrom"] = {
364323,
},
["Channel: Carry Barrel (Barrel01) [DNT]"] = {
364324,
},
["Erweiterte Rekombobulierung"] = {
364328,
},
["[DNT] Hold Torch"] = {
364346,
},
["Bevorstehender Ruin"] = {
364348,
387158,
},
["Ritual des Ruins"] = {
364349,
387156,
387157,
},
["Sichere Blase"] = {
364351,
},
["Segen von Graal"] = {
364353,
},
["Lihuvim"] = {
364357,
367147,
367148,
369554,
370106,
},
["[DNT] Devourer Boss Transform"] = {
364360,
},
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["Sprießender Auswuchs"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
},
["Glimmercane Outside Untamed Verdure [DNT]"] = {
364377,
},
["Glimmerstöckchen beschwören"] = {
364378,
},
["Beschwörung aufrechterhalten: Glimmerstöckchen"] = {
364379,
},
["Gravitationszusammenbruch"] = {
364386,
364419,
364420,
},
["Channel: Carry Egg (Random color) [DNT]"] = {
364398,
},
["Channel: Carry Dragon Crystal Focus [DNT]"] = {
364400,
},
["Channel: Carry Egg (Black 01) [DNT]"] = {
364402,
},
["Channel: Carry Egg (Blue 01) [DNT]"] = {
364403,
},
["[DNT] Start Puzzle"] = {
364404,
364410,
364412,
},
["Channel: Carry Egg (Bronze 01) [DNT]"] = {
364405,
},
["Channel: Carry Egg (Green 01) [DNT]"] = {
364406,
},
["Channel: Carry Egg (Red 01) [DNT]"] = {
364407,
},
["Mal des Kartells"] = {
364426,
366183,
},
["Wissen"] = {
1264999,
1265003,
1265614,
1265615,
1265616,
1265617,
1265618,
1265619,
1265620,
1265621,
1265713,
1265714,
1265715,
},
["Hyperlichtleuchten"] = {
364429,
},
["Ping Self and Summons 2 [DNT]"] = {
364430,
},
["Ping Self and Summons 3 [DNT]"] = {
364431,
},
["Ping Self and Summons 4 [DNT]"] = {
364434,
},
["Ping Self and Summons 5 [DNT]"] = {
364435,
},
["Set Floor Layout P2"] = {
364441,
},
["Selbstentwaffnung (2 Sek.)"] = {
364450,
},
["Zovaals vielseitige Verpflegung"] = {
364474,
364479,
364484,
},
["Teleport: Kosmisches Zentrum"] = {
365982,
},
["[DNT] Summon Mi"] = {
364486,
},
["Ausgleich"] = {
364489,
},
["[DNT] Third Quest Started"] = {
364498,
},
["[DNT] Second Quest Started"] = {
364499,
},
["[DNT] Cancel Third Quest Aura"] = {
364500,
},
["[DNT] Cancel Second Quest Aura"] = {
364501,
},
["[DNT] First Quest Started"] = {
364505,
},
["[DNT] Cancel First Quest Aura"] = {
364506,
},
["Fenster öffnen: Handwerksbereich von Vikthrus"] = {
364510,
},
["Blutgelage"] = {
364520,
364530,
364923,
},
["Emote erschaffen"] = {
364513,
},
["Auf Transportmittel aufsteigen"] = {
364515,
},
["Zovaals vielseitige Verpflegung x2"] = {
364516,
},
["Zovaals vielseitige Verpflegung x3"] = {
364517,
},
["Zovaals vielseitige Verpflegung x4"] = {
364518,
},
["Jiro-Strahl"] = {
364519,
},
["Bauplanreintegration: Ambystidenflitzer"] = {
364524,
},
["Zerrütten"] = {
364525,
364582,
364583,
1252047,
1252054,
},
["[DNT] Despawn Will Farming"] = {
364526,
},
["Ambystidenflitzer"] = {
364527,
},
["Suppe essen"] = {
364529,
382945,
388735,
412688,
412715,
424589,
1277452,
},
["[DNT] Memory Chamber"] = {
364532,
368991,
},
["[DNT] AICast: Despawn Personal Phase"] = {
364533,
},
["Choice: Set Enchanting State (DNT)"] = {
364534,
},
["[DNT] Submerged"] = {
364536,
368267,
374065,
464951,
1230360,
1251658,
1265926,
},
["[DNT] Broker Vanish"] = {
364537,
},
["Einsicht des Scharfschützen"] = {
364538,
},
["Einsicht des Scharfschützen x2"] = {
364542,
},
["Einsicht des Scharfschützen x3"] = {
364543,
},
["Einsicht des Scharfschützen x4"] = {
364545,
},
["Archetyp der Metamorphose"] = {
364549,
},
["[DNT] Summon Wind Eagle"] = {
364550,
},
["Archetyp des Überlebens"] = {
364551,
},
["Failed (DNT)"] = {
364552,
},
["[DNT] Cancel Memory Chamber"] = {
364560,
},
["Mittelgroßer Kern"] = {
364561,
364619,
},
["Kern erschaffen - Mittel"] = {
364562,
364565,
365254,
},
["Archetyp der Bewegung"] = {
364568,
},
["Archetyp der Befriedigung"] = {
364570,
},
["Archetyp der Animation"] = {
364571,
},
["Archetyp des Fokus"] = {
364572,
},
["Archetyp der Erneuerung"] = {
364573,
},
["Stasisfallensperre"] = {
364574,
364575,
},
["Archetyp der Multiplizität"] = {
364576,
364677,
},
["Archetyp der Wachsamkeit"] = {
364578,
},
["Archetyp der Gerissenheit"] = {
364580,
},
["Archetyp des Räubertums"] = {
364581,
},
["Archetyp des Gleichmuts"] = {
364584,
},
["Archetyp der Arglist"] = {
364585,
},
["Channel: Lava (ChannelCastOmni) [DNT]"] = {
364588,
376861,
},
["Beschwören: Seelenverbindung"] = {
364589,
},
["Reverse Cast Ride Seat 1 (SUMMON RIDE ME)"] = {
364590,
},
["[DNT] Set Keystone Map: Tazavesh: Streets"] = {
364594,
},
["[DNT] Set Keystone Map: Tazavesh: Gambit"] = {
364595,
},
["[DNT] Light Infused"] = {
364596,
},
["[DNT] On Accept"] = {
364602,
1270442,
},
["Vereinter Angriff"] = {
364603,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 1"] = {
364605,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 2"] = {
364606,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 3"] = {
364607,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 1"] = {
364609,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 2"] = {
364610,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 3"] = {
364611,
},
["Von Transportmittel absteigen"] = {
364612,
},
["Echo der Zerstörung"] = {
364615,
},
["Szene auslösen"] = {
364618,
364969,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 1"] = {
364620,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 2"] = {
364621,
},
["Finales Verschlingen"] = {
364622,
364627,
},
["Matrix zerreißen"] = {
364623,
},
["Arkanerfülltes Schmuckstück"] = {
364624,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 1"] = {
364625,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 2"] = {
364626,
},
["Herde alarmieren"] = {
364628,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 3"] = {
364629,
},
["Infernal Core"] = {
364630,
364638,
},
["[DNT] Primus Cast"] = {
364631,
},
["Verzauberter Stab"] = {
364632,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 1"] = {
364633,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 2"] = {
364634,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 3"] = {
364636,
},
["Wachsender Hass"] = {
364647,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 1"] = {
364651,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 2"] = {
364653,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq  - Rank 3"] = {
364654,
},
["[DNT] Librarian Quest Started"] = {
364655,
},
["[DNT] Completed Librarian Quest"] = {
364656,
},
["Portal zur Zuflucht"] = {
364657,
},
["Teach Taxi Node - Resonant Peaks (DNT)"] = {
364659,
},
["Derwischian"] = {
364661,
364662,
},
["Verlängerte Infusion"] = {
364663,
},
["Wilder Skarabid"] = {
364665,
},
["Channel: Lava Pool [DNT]"] = {
364671,
376070,
},
["Lavakugel"] = {
427365,
},
["Channel: Earth (CustomSpell03) [DNT]"] = {
364673,
},
["Channel: Earth (ChannelCastOmni) [DNT]"] = {
364674,
},
["Nahender Tod"] = {
364675,
},
["Multihuhn"] = {
364679,
},
["Channel: Earth Orb (Can Move) [DNT]"] = {
364680,
},
["Channel: Earth Pool [DNT]"] = {
364682,
},
["Aggressiver Puttrid"] = {
364687,
},
["Stabilisierter Geomentar"] = {
364688,
},
["Omnipotenzialkern"] = {
364689,
},
["Resonantes Echo"] = {
364690,
466505,
},
["Protoprickler"] = {
364691,
},
["Flinker Schattenfall"] = {
364692,
},
["Erdkugel"] = {
374084,
},
["Schreckensmeduse"] = {
364695,
},
["Mikrolicid"] = {
364697,
},
["Schnecki"] = {
364698,
},
["Plageviperid"] = {
364699,
},
["Wühlender Vombata"] = {
364700,
},
["Hoppelnder Leporid"] = {
364703,
},
["[DNT] Holding Orb"] = {
364708,
},
["Bauplanreintegration: Wilder Skarabid"] = {
364732,
},
["Pflanzlich induzierte Raserei"] = {
364737,
},
["Bauplanreintegration: Multihuhn"] = {
364744,
},
["Bauplanreintegration: Aggressiver Puttrid"] = {
364745,
},
["Bauplanreintegration: Stabilisierter Geomentar"] = {
364746,
},
["Bauplanreintegration: Omnipotenzialkern"] = {
364747,
},
["Bauplanreintegration: Resonantes Echo"] = {
364749,
},
["Bauplanreintegration: Protoprickler"] = {
364753,
},
["Bauplanreintegration: Schreckensmeduse"] = {
364756,
},
["Bauplanreintegration: Hoppelnder Leporid"] = {
364757,
},
["Bauplanreintegration: Mikrolicid"] = {
364759,
},
["Bauplanreintegration: Schnecki"] = {
364760,
},
["Azurathel"] = {
364761,
364762,
},
["Bauplanreintegration: Plageviperid"] = {
364763,
},
["Bauplanreintegration: Wühlender Vombata"] = {
364764,
},
["Wolfsjagd"] = {
364769,
364886,
},
["[DNT] Pick Up & Carry Orb In Front"] = {
364771,
},
["Progenitor Rune 1 Widget Icon Spell (ADC)"] = {
364772,
},
["Progenitor Rune 4 Widget Icon Spell (ADC)"] = {
364775,
},
["Progenitor Rune 8 Widget Icon Spell (ADC)"] = {
364776,
},
["Corpse Catcher Resonant Peaks [DNT]"] = {
364783,
},
["Abreise"] = {
364788,
386403,
},
["Cancel Aura Stacks - Progenitor Power - 30 (DNT)"] = {
364789,
},
["Force Learn Taxi Nodes from Area  [DNT]"] = {
364790,
},
["Treasure 1 Locus Gained - Player [DNT]"] = {
364793,
},
["Treasure 2  Locus Gained - Player [DNT]"] = {
364794,
},
["Treasure 3  Locus Gained - Player [DNT]"] = {
364795,
},
["Treasure 4  Locus Gained - Player [DNT]"] = {
364796,
},
["Treasure 5  Locus Gained - Player [DNT]"] = {
364797,
},
["Progenitor Rune 3 Widget Icon Spell (DNT)"] = {
364798,
},
["Progenitor Rune 2 Widget Icon Spell (DNT)"] = {
364799,
},
["Progenitor Rune 5 Widget Icon Spell (DNT)"] = {
364800,
},
["Progenitor Rune 6 Widget Icon Spell (DNT)"] = {
364801,
},
["Progenitor Rune 7 Widget Icon Spell (DNT)"] = {
364802,
},
["Progenitor Rune 9 Widget Icon Spell (DNT)"] = {
364803,
},
["Progenitor Rune 10 Widget Icon Spell (DNT)"] = {
364804,
},
["Progenitor Rune 11 Widget Icon Spell (DNT)"] = {
364805,
},
["Progenitor Rune 12 Widget Icon Spell (DNT)"] = {
364806,
},
["Essenzbarriere"] = {
364811,
},
["Kosmischer Schutz"] = {
364822,
},
["Schläge der Verbannung"] = {
364830,
},
["Interessiert"] = {
364831,
368051,
},
["Sündhafte Projektion"] = {
364866,
},
["Gebrochener Kern"] = {
364843,
},
["Abwerfen"] = {
364846,
368801,
368804,
368887,
369119,
},
["Dismiss Real Core Bot (DNT)"] = {
364862,
},
["Westlicher Poco-Ping"] = {
364887,
},
["Channel: Lightning to Target PRECAST TEST [DNT]"] = {
364894,
},
["[DND] Cypher Currency - Aura Regen - MAIN"] = {
364896,
},
["[DNT] Skolex Beauty Stuff 2"] = {
364898,
},
["[DND] Cypher Currency - Cancel Aura Stacks"] = {
364901,
},
["Südwestlicher Poco-Ping"] = {
364903,
},
["Precast Beam"] = {
364907,
},
["Südlicher Poco-Ping"] = {
364909,
},
["Auf Erster Jiro reiten"] = {
364947,
},
["Greifhakenstrahl"] = {
364950,
364951,
364953,
364954,
},
["[DNT] AIcast Attuning"] = {
364958,
},
["Rückblende: Freier Wille 03"] = {
364964,
},
["[DNT] AIcast AiCast Attuning"] = {
364965,
},
["Geretteter Jiro"] = {
364968,
},
["Dekonstruktor"] = {
365491,
},
["[DNT] Boss Emote - Jiro Will Not Leave"] = {
364973,
},
["Sturmwall"] = {
388807,
388808,
},
["[DNT] Mine Visuals"] = {
364980,
},
["[DND] Pocopoc Energy"] = {
364981,
},
["Reverse Cast Ride Seat 2"] = {
364983,
},
["Ping zum Prüfen zusätzlicher Gegner"] = {
364989,
364990,
},
["Energieform"] = {
364991,
365004,
465379,
471555,
1214803,
1214817,
1214894,
1214895,
1214913,
1215306,
},
["Test <DNT>"] = {
365003,
},
["Tückischer Stern"] = {
365017,
365992,
366674,
},
["Ephemere Supernova"] = {
365018,
},
["Lähmender Schleim"] = {
365225,
},
["Armee der Täuscher"] = {
365022,
365025,
365026,
},
["Chefkoch Pocopoc"] = {
365023,
},
["Wieder Pelagos"] = {
365027,
365028,
},
["Ad Astra"] = {
365031,
365032,
367776,
367777,
},
["Düstere Reflexionen"] = {
365121,
365451,
},
["Kommandierendes Stampfen"] = {
365053,
},
["[DNT] Start KalirConvo"] = {
365054,
},
["Blendender Sturm"] = {
365060,
},
["Quests der Phase 8 von Kapitel 4 abschließen"] = {
365066,
},
["Weitreichende Katastrophe"] = {
365067,
365152,
365154,
365156,
},
["[DNT] Taelia Stand"] = {
365069,
},
["Rückblende: Freier Wille 02"] = {
365075,
},
["[DNT] Backup Award Kill Credit"] = {
365081,
365111,
},
["Bauplanreintegration: Blasser majestätischer Cervid"] = {
365082,
},
["Bauplanreintegration: Gemarterter Zerethhirsch"] = {
365084,
},
["Bauplanreintegration: Todesläufer"] = {
365085,
},
["Bauplanreintegration: Vespidenflatterer"] = {
365086,
},
["Bauplanreintegration: Bronzeflügelvespid"] = {
365087,
},
["Bauplanreintegration: Summ"] = {
365088,
},
["Bauplanreintegration: Geschmiedeter Tückenflügler"] = {
365089,
},
["Bauplanreintegration: Wüstenschwingenjäger"] = {
365090,
},
["Bauplanreintegration: Schlundadaptierter Raptora"] = {
365091,
},
["Bauplanreintegration: Raptorasturzflieger"] = {
365092,
},
["Bauplanreintegration: Genesiskrabbler"] = {
365093,
},
["Bauplanreintegration: Tarachnidenkriecher"] = {
365094,
},
["Bauplanreintegration: Unergründlicher Krabbler"] = {
365095,
},
["Bauplanreintegration: Goldplattenbufonid"] = {
365096,
},
["Bauplanreintegration: Geduldiger Bufonid"] = {
365098,
},
["Bauplanreintegration: Hüpferprototyp"] = {
365099,
},
["Bauplanreintegration: Rostroter Bufonid"] = {
365101,
},
["Bauplanreintegration: Neugieriger Kristallschnüffler"] = {
365102,
},
["Bauplanreintegration: Dunkler Vombata"] = {
365103,
},
["Bauplanreintegration: Geschmückter Vombata"] = {
365104,
},
["Bauplanreintegration: Serenade"] = {
365105,
},
["Bauplanreintegration: Bronzener Helicid"] = {
365106,
},
["Try To Say Something [DNT]"] = {
365107,
368929,
},
["Bauplanreintegration: Gescheiterter Flitzopodenprototyp"] = {
365108,
},
["Bauplanreintegration: Scharlachroter Helicid"] = {
365109,
},
["Ephemeres Partikel"] = {
368672,
368673,
368674,
368676,
368814,
368815,
369168,
},
["Dazzled Screen Effect (DNT)"] = {
365124,
},
["Dazzled Screen Effect Escalation (DNT)"] = {
365125,
},
["[DNT] Unequip Vambraces"] = {
365130,
},
["[DNT] Equip Long Vambraces"] = {
365131,
470806,
},
["[DNT] Equip Diamond Vambraces"] = {
365132,
},
["[DNT] Unequip Face Decoration"] = {
365133,
},
["[DNT] Equip Face Decoration"] = {
365134,
},
["[DNT] Unequip Core Shield"] = {
365135,
},
["[DNT] Equip Core Shield"] = {
365136,
},
["[DNT] Unequip Core Upgrade"] = {
365137,
},
["[DNT] Equip Core Upgrade"] = {
365138,
},
["Need: Resource 2 [DNT]"] = {
365139,
},
["Need: Resource 3 [DNT]"] = {
365140,
},
["Need: Resource 4 [DNT]"] = {
365141,
},
["Need: Resource 5 [DNT]"] = {
365142,
},
["Need: Resource 6 [DNT]"] = {
365143,
},
["Need: Resource 7 [DNT]"] = {
365145,
},
["Need: Resource 8 [DNT]"] = {
365146,
},
["Verkrüppelnder Schleim"] = {
365165,
},
["Check: Construction Done [DNT]"] = {
365160,
},
["Construction Table Aura [DNT]"] = {
365163,
},
["Kosmisches Schmettern"] = {
365171,
},
["Besudelte Barriere"] = {
365633,
},
["Schützende Schläge"] = {
365176,
},
["[DNT] E'rnee Transform"] = {
365178,
365179,
},
["Neltharions Befehl"] = {
365186,
365498,
},
["Klinge der Sturmfresserin"] = {
365413,
391975,
},
["Quest Accept [DNT]"] = {
365195,
367962,
368981,
465760,
1225495,
1298493,
},
["Inversionsprisma"] = {
365200,
365266,
},
["Ping Self and Summons 6 [DNT]"] = {
365203,
},
["Ping Self and Summons 7 [DNT]"] = {
365204,
},
["Pfad des Anbeginns"] = {
365205,
},
["Energy 01 Scene (DNT)"] = {
365206,
},
["Energy 02 Scene (DNT)"] = {
365208,
},
["Admiral Pocopoc"] = {
365211,
},
["Cancel Aura by Label - Dazzled (DNT)"] = {
365213,
},
["Schwächender Kopfstoß"] = {
365215,
},
["Anduins Hoffnung"] = {
365218,
},
["Geteilte Pein"] = {
365223,
},
["Breaking the Oathmaker Conversation"] = {
365231,
},
["RTC: Freier Wille"] = {
365232,
},
["Ping Self and Summons 8 [DNT]"] = {
365234,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 2"] = {
365238,
},
["[DNT] Check for Players"] = {
365244,
464192,
1309573,
},
["Automa-Ping"] = {
365245,
},
["Kern"] = {
365247,
},
["[DNT] Backup Kill Credit"] = {
365248,
1291106,
},
["Kosmisches Erwachen"] = {
365249,
365250,
},
["Guard Visuals"] = {
365253,
},
["[DNT] Hold Carpet Roll"] = {
365256,
},
["RTC: Free Will Credit"] = {
365259,
},
["Verbesserte Smaragdblüte"] = {
365262,
},
["Virulente Sporen"] = {
365267,
},
["Demütigende Schläge"] = {
365269,
365271,
365272,
366931,
},
["Wilde Arglist"] = {
365274,
},
["Corpse Catcher Resonant Peaks - Interiors [DNT]"] = {
365275,
},
["Inneres des Teleporters"] = {
365276,
},
["Erdrückendes Prisma"] = {
365294,
},
["[DNT] Throw Water"] = {
365296,
},
["Eliminieren"] = {
1256709,
1257648,
},
["Eliminierungsprotokoll"] = {
365299,
365301,
410764,
449155,
449157,
},
["[DNT] Ping Oracle"] = {
365303,
},
["Phasenwunde"] = {
365309,
},
["[DNT] Skip to Stormheim"] = {
365312,
},
["Kosmetischer Verschlingerriss"] = {
365313,
},
["[DNT] Return to Docks"] = {
365314,
370085,
},
["Intro für Zereth Mortis überspringen"] = {
365316,
},
["Rebel Leadership Back flag (Dragonspawn) [DNT]"] = {
365319,
},
["Rebel Leadership Back flag (Drakonid) [DNT]"] = {
365322,
},
["E'rnee beschwören"] = {
365323,
365326,
365357,
365358,
365366,
},
["Global - Copy Me - Teleport to Transport Safe Loc"] = {
365327,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 1"] = {
365332,
},
["Ketten der Pein (Anstiegsaura)"] = {
365333,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 2"] = {
365335,
},
["IGC: Raszageth the Storm-Eater"] = {
365341,
369205,
},
["Pocopoc aufladen"] = {
365351,
},
["Inkubuspakt"] = {
365355,
},
["Sukkubuspakt"] = {
365360,
},
["Hüpf!"] = {
365365,
365367,
365375,
367214,
367215,
427254,
427255,
},
["Quälendes Echo"] = {
365368,
},
["Zorn der Sturmfresserin"] = {
365374,
378755,
},
["Skalierungsprotokoll"] = {
365376,
},
["Check if 65330 and 65337 completed to auto complete 64889  (DNT)"] = {
365380,
},
["[DNT] E'rnee Scatter"] = {
365388,
365398,
365407,
365408,
365410,
},
["Aktiver Resonanzwächter"] = {
365391,
},
["[DND] Upgrades - Talent - Glyphic 2 - Crystalized Buff - Rank 1"] = {
365392,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 3"] = {
365393,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 3"] = {
365394,
},
["[DNT] Area Pulse"] = {
365395,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 1"] = {
365402,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 2"] = {
365403,
},
["[DNT] KC: Grant Meet Credit"] = {
365405,
},
["Totale Herrschaft"] = {
365418,
365444,
},
["Inkarnation der Qual"] = {
365419,
},
["Ephemerer Ausstoß"] = {
365422,
},
["Unterirdisches Beben"] = {
365424,
365440,
365442,
365574,
},
["Vitalität aufzehren"] = {
365446,
},
["[DNT] Ping E'rnee"] = {
365427,
},
["Test Gathered  Item 01"] = {
365430,
},
["Permanentes Totstellen (Entsättigen, Schlundeffekt)"] = {
365443,
},
["Fire Tile Success Visual"] = {
365448,
},
["Harmonisierte Ephemera"] = {
365455,
},
["Harmonisierungsstein für Ephemera"] = {
365456,
},
["Welle des Hasses"] = {
365458,
365744,
366142,
366143,
366144,
},
["Kill Credit: Water Filled"] = {
365460,
},
["Sturmwiedergänger erscheint"] = {
365461,
},
["[DNT] Channel on Orb"] = {
365462,
},
["Innerer Hass"] = {
365466,
},
["Chiffren, Woche 9"] = {
365471,
},
["Umbralumarmung"] = {
393760,
393763,
},
["[DNT] Inside Haven"] = {
365479,
},
["Raszageth gegen Ebyssian"] = {
365480,
376452,
},
["[DND] Language - Interface 2"] = {
365481,
},
["Trigger Tile Success Visual"] = {
365482,
365486,
365487,
365488,
365489,
365490,
},
["Mühen"] = {
365483,
},
["Builder Almost Revives [DNT]"] = {
365484,
},
["Passagierkäfig"] = {
365485,
},
["NoSight [DNT]"] = {
365492,
365493,
},
["Alerted Automa: Searchlight Visual [DNT]"] = {
365494,
},
["Erinnerung: Neltharions letzter Befehl"] = {
365496,
},
["Memory: Neltharion's Final Command (Abandon)"] = {
365497,
},
["Freien Willen einfordern"] = {
365500,
},
["Freien Willen erreicht"] = {
365501,
},
["Der letzte Befehl"] = {
365502,
},
["Summon Neltharion's Command Stalker"] = {
365503,
},
["Neltharions Befehl beobachtet"] = {
365505,
},
["[DNT] Ongoing Wave Event"] = {
365509,
},
["[DNT] Ping Controller - Wave 1 Complete"] = {
365510,
407166,
},
["[DNT] Wave 1 Complete"] = {
365511,
366167,
473488,
},
["[DNT] Wave 3 Complete"] = {
365513,
366168,
473510,
},
["Kill Credit: Wave End [DNT]"] = {
365515,
},
["[DNT] Ping Controller - Wave 2 Complete"] = {
365516,
407167,
},
["[DNT] Ping Controller - Wave 3 Complete"] = {
365517,
407168,
},
["[DNT] Ping Controller - Wave 4 Complete"] = {
365518,
407169,
},
["Unterstützungskoroutinen"] = {
365519,
},
["Osmosiatisch"] = {
366358,
367092,
367259,
},
["Resonanter klebriger Schleim"] = {
365523,
},
["Flexialisch"] = {
366364,
367084,
367258,
},
["Fokialisch"] = {
366359,
367094,
367257,
},
["Velozialisch"] = {
366361,
367081,
367256,
},
["Summon Ch1 Ending [DNT]"] = {
365529,
},
["Menge beschwören"] = {
365530,
365532,
365533,
365534,
365535,
365536,
365537,
},
["Cancel Ch1 Ending [DNT]"] = {
365531,
},
["Obskurialisch"] = {
366351,
367099,
367255,
},
["Potenzialisch"] = {
366360,
367098,
367254,
},
["Konstialisch"] = {
366363,
367085,
367263,
},
["Heiliatisch"] = {
366356,
367095,
367266,
},
["Toxialisch"] = {
366580,
367086,
367271,
},
["Deflektialisch"] = {
365968,
367091,
},
["Absorbialisch"] = {
366362,
367083,
},
["Reflektialisch"] = {
366584,
367089,
},
["Extraktialisch"] = {
366354,
367097,
367267,
},
["Fortialisch"] = {
366583,
367088,
367270,
},
["Robustialisch"] = {
366137,
366585,
367090,
367272,
},
["Relialisch"] = {
366357,
367093,
367173,
},
["Effektialisch"] = {
366582,
367087,
367269,
},
["PTR - set up for 9.2"] = {
365555,
},
["Wurzelziehen abgeschlossen"] = {
365556,
},
["Mortisregen"] = {
365558,
365561,
365562,
365565,
365698,
},
["Unterhaltung ergreifen"] = {
365567,
},
["Erzwungener Schlaghagel"] = {
365569,
},
["Command - Context Text 1"] = {
365573,
},
["Erweckt"] = {
365575,
375476,
},
["Neltharion's Command - Re-issue"] = {
365578,
365579,
},
["Entgiften"] = {
1284133,
},
["Eine gravierte Einladung"] = {
365587,
365588,
},
["Kern erschaffen - Erfolg - Erschöpftes Automa"] = {
365590,
},
["RTC: Escape the Forbidden Reach"] = {
365601,
372132,
},
["Heiliatische Strahlung"] = {
365602,
},
["Mythisch - Ping zum Prüfen zusätzlicher Gegner"] = {
365604,
365605,
365611,
365612,
365620,
365621,
},
["Reliktkollaps"] = {
365732,
},
["Stärkende Woge"] = {
365616,
},
["[DNT] Beam Visual"] = {
365625,
},
["Kosmische Barriere"] = {
365626,
1246917,
},
["Zone des Schutzes"] = {
365627,
365629,
},
["Lost Soul Debug"] = {
365630,
},
["Reiseleitung!"] = {
365635,
},
["Automahologramm: Erhalt"] = {
365642,
},
["Automahologramm: Laser"] = {
365643,
369437,
},
["Automahologramm: Regelmäßiger Schlachtzugsschaden"] = {
365644,
},
["Bauplan materialisieren"] = {
365649,
365665,
365675,
365676,
365678,
365679,
365690,
365691,
365692,
},
["Welle 02, Teleport 01"] = {
365668,
},
["Welle 02, Teleport 02"] = {
365669,
},
["Welle 02, Teleport 03"] = {
365670,
},
["Welle 03, Teleport 01"] = {
365671,
},
["Welle 03, Teleport 02"] = {
365672,
},
["Welle 03, Teleport 03"] = {
365673,
},
["Welle 03, Teleport 04"] = {
365674,
},
["Schmiedekunst der Dracheninseln"] = {
365677,
365699,
},
["Aufseher, kosmetisch"] = {
365684,
},
["Entweihtes Schmettern"] = {
365685,
},
["Aufseher des Kartells"] = {
365687,
365689,
365694,
365695,
365696,
365697,
},
["Beherrschtes Lochlicht"] = {
365702,
},
["Zonenauren, Phasenverschiebung und Geschützt aktualisieren"] = {
365706,
},
["Forschergleiter"] = {
365710,
},
["Reflexionsbollwerk"] = {
365714,
365715,
366803,
},
["Corpse Use Test (DNT)"] = {
365716,
365718,
},
["[DND] Anim Kit Test"] = {
365724,
},
["[DNT] Carrying Mawmetal Shard E (Flag)"] = {
365726,
},
["FX Test Prop"] = {
365727,
},
["Urzeitliche geschmolzene Legierung"] = {
365735,
},
["Alle Falltüren schließen"] = {
365736,
},
["[DNT] Enable Toss Shard B Extra Button"] = {
365738,
},
["[DNT] Enable Toss Shard E Extra Button"] = {
365742,
},
["Linke Körperrüstung, kosmetisch"] = {
365746,
},
["Pirat Pocopoc"] = {
365747,
},
["Veilwalking [DNT]"] = {
365748,
},
["Veil Gateway Open Credit [DNT]"] = {
365749,
},
["Teleport Visual [DNT]"] = {
365750,
},
["Uralter Ausstoß"] = {
365751,
},
["[DNT] Enable Toss Shard A Extra Button"] = {
365754,
},
["[DNT] Enable Toss Shard C Extra Button"] = {
365756,
},
["[DNT] Enable Toss Shard D Extra Button"] = {
365758,
},
["Abenteuerlustiger Pocopoc"] = {
365759,
},
["Start [DNT]"] = {
365760,
407772,
445148,
},
["Seltsames Artefakt"] = {
365761,
},
["[DNT] Shard E Successfully Tossed"] = {
365764,
},
["[DNT] Ping Bunny for Shard E"] = {
365765,
},
["Seltsame Harmonie"] = {
365768,
},
["[DNT] Ping Bunny for Shard D"] = {
365769,
},
["[DNT] Shard D Successfully Tossed"] = {
365770,
},
["Konstrukte beschwören"] = {
365776,
},
["[DNT] Ping Bunny for Shard B"] = {
365772,
},
["[DNT] Shard B Successfully Tossed"] = {
365773,
},
["[DNT] Ping Bunny for Shard C"] = {
365774,
},
["[DNT] Shard C Successfully Tossed"] = {
365775,
},
["[DNT] Ping Bunny for Shard A"] = {
365777,
},
["[DNT] Shard A Successfully Tossed"] = {
365778,
},
["[DNT] Carrying Mawmetal Shard F (Flag)"] = {
365780,
},
["[DNT] Ping Bunny for Shard F"] = {
365781,
},
["[DNT] Enable Toss Shard F Extra Button"] = {
365783,
},
["[DNT] Shard F Successfully Tossed"] = {
365784,
},
["[DNT] Carrying Mawmetal Shard G (Flag)"] = {
365785,
},
["[DNT] Ping Bunny for Shard G"] = {
365786,
},
["[DNT] Enable Toss Shard G Extra Button"] = {
365788,
},
["[DNT] Shard G Successfully Tossed"] = {
365789,
},
["[DNT] Carrying Mawmetal Shard H (Flag)"] = {
365790,
},
["[DNT] Ping Bunny for Shard H"] = {
365791,
},
["[DNT] Enable Toss Shard H Extra Button"] = {
365793,
},
["[DNT] Shard H Successfully Tossed"] = {
365794,
},
["Käfig der Erleuchteten"] = {
365804,
365808,
365812,
365836,
365843,
365845,
},
["Summon Attacker (DNT)"] = {
365807,
365856,
365899,
365913,
},
["Hübsche Menschenverkleidung"] = {
365809,
},
["Erleuchtete Wache"] = {
365814,
365815,
365817,
365818,
},
["Fragment der Hoffnung"] = {
365816,
366480,
},
["Checking Spawns (DNT)"] = {
365819,
365822,
},
["Unbarmherziger Knüttel"] = {
365825,
},
["Zerstörerische Prozedur"] = {
365831,
},
["[DND] Enhancement: Deflection"] = {
365832,
},
["[DNT] Maw Channel Directed"] = {
365837,
},
["Einweisung abgeschlossen"] = {
365842,
366043,
366113,
},
["[DNT] Kill Credit - Screechflight Nest Interact"] = {
365844,
},
["Rückgewinnung"] = {
415364,
},
["Waffen produzieren"] = {
365855,
},
["Einweisung"] = {
365861,
365862,
365864,
365865,
365867,
365963,
365964,
365965,
365967,
366044,
366045,
366047,
366048,
366049,
366050,
366051,
366052,
366053,
366054,
366109,
366110,
366112,
367693,
367695,
},
["Dolphin Swimming [DNT]"] = {
365868,
396299,
},
["Dolphin Jump [DNT]"] = {
365869,
396300,
},
["[DNT] Debug Do Not Trigger P2"] = {
365874,
},
["[DNT] Debug Do Not Trigger P3"] = {
365875,
},
["Veil Gateway Open to Mechagon Credit [DNT]"] = {
365878,
},
["Verworfene Schöpfungen"] = {
365883,
},
["Generic - Earthquake Camera Shake (Small) - 4 sec - Only Seen By Caster"] = {
365885,
},
["Schlundausstoß"] = {
365888,
},
["Automakämpfer beschwören"] = {
365892,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["Waffen formen"] = {
365911,
},
["Schlundgebundener Ausbruch"] = {
365918,
},
["Realität formen"] = {
365929,
365930,
365957,
},
["[DNT] Flight Orb Visual"] = {
365922,
},
["[DNT] Cancel Carrying Aura"] = {
365927,
365940,
365947,
},
["[DNT] Cancel All Auras"] = {
365931,
365951,
},
["Meisterschaft über die Lüfte"] = {
365933,
},
["Geraubte Macht"] = {
365934,
},
["FX Test Instant"] = {
365936,
},
["Rubinglut"] = {
365937,
},
["Rope Coil in Hand [DNT]"] = {
365959,
},
["Ephemerer Ausbruch"] = {
368675,
},
["Despawn Clone [DNT]"] = {
365979,
367382,
},
["Automariesenteleport"] = {
365980,
},
["Augmentieren"] = {
365981,
},
["All Ch 6 Symbols Found [DNT]"] = {
365988,
},
["aura debug"] = {
366000,
},
["Neuerschaffen"] = {
366001,
369181,
369182,
369189,
369190,
369191,
},
["Teleport to Camber Alcove (DNT)"] = {
366002,
},
["Teleport to Repertory Alcove (DNT)"] = {
366003,
},
["Teleport to Rondure Alcove (DNT)"] = {
366004,
},
["Teleport to Dormant Alcove (DNT)"] = {
366005,
},
["Teleport to Fulgor Alcove (DNT)"] = {
366006,
},
["Teleport to Inner Chamber - Treasure Access (DNT)"] = {
366007,
},
["Ephemerer Regen"] = {
366009,
366010,
366011,
},
["Erlösungspartikel"] = {
366012,
},
["Ephemerer Tropfen"] = {
366015,
},
["Ephemere Maschine"] = {
366016,
},
["Tyrannei"] = {
366017,
366018,
366019,
366022,
376888,
},
["Mal der Tyrannei"] = {
366020,
},
["Letzte Barriere"] = {
366021,
368936,
},
["Verschlüsselt"] = {
366028,
366029,
366032,
366037,
366038,
366039,
366040,
366065,
366124,
366126,
366128,
366576,
},
["Hervorschnellender Biss"] = {
366031,
},
["[DNT] Vo Door Kill Credit"] = {
366033,
},
["Grabbing Jeb [DNT]"] = {
366034,
366036,
},
["Jebs Ausrüstung"] = {
366041,
},
["[DNT] Senses Sync Maintain"] = {
366055,
},
["Retter des Mausoleums"] = {
366059,
},
["Flüchtige Rückstände"] = {
366058,
366090,
},
["Vollständige Rekonstruktion"] = {
366062,
368917,
},
["Überschallwinde"] = {
366066,
366067,
},
["[DNT] Kill Credit - Bluefeather Hatchling Plucked"] = {
366068,
},
["Undurchsichtiger Staub"] = {
366074,
366076,
},
["Klammernder Sturzflug"] = {
366077,
367323,
},
["[DNT] Crowd Scene in Oribos"] = {
366079,
},
["Purify (Channel)"] = {
366080,
},
["Umklammert"] = {
366082,
},
["RP Scene 010 Convo"] = {
366083,
},
["Böser Pocopoc"] = {
366084,
},
["Robustialische Fehlfunktion"] = {
366085,
},
["Ewige Sicht"] = {
366089,
},
["Manastorm's Ego Credit [DNT]"] = {
366098,
},
["Manastorm's Reaction - Lay it on Thick [DNT]"] = {
366099,
},
["Manastorm's Reaction - Vague [DNT]"] = {
366100,
},
["Manastorm's Reaction - Too Awesome Not to be Me [DNT]"] = {
366101,
},
["Steinstaubfäuste"] = {
366116,
366118,
366119,
366120,
},
["Entschlüsselt"] = {
368070,
},
["Fragment von Vy"] = {
366123,
},
["Fragment von Wo"] = {
366125,
},
["Fragment von Urh"] = {
366127,
},
["Fortialische Fehlfunktion"] = {
366129,
},
["Wachstumsleuchten"] = {
366135,
},
["Verschlinger erscheint"] = {
366138,
},
["Dunkler Zauberschutz"] = {
366139,
},
["Cancel Spells (DNT)"] = {
366140,
},
["Chiffre entfesseln"] = {
366141,
},
["Naszenzgreifhaken"] = {
366149,
},
["[DND] Create Cypher Anima Cell Maintain Summon Crystalized"] = {
366154,
},
["Umkehrung"] = {
396011,
},
["Friedlicher Pocopoc"] = {
366157,
},
["Eingeprägte Schutzmaßnahmen"] = {
366159,
366229,
},
["Ausbrechendes Schlitzen"] = {
366187,
},
["Ermächtigtes Tempo"] = {
366192,
},
["Tachyonüberfall"] = {
366196,
366197,
366198,
366200,
},
["Relikte plündern"] = {
366201,
},
["[DNT] Hand Over Flowers"] = {
366205,
1216091,
},
["Translocator - Spell Visual [DNT]"] = {
366207,
368262,
},
["Farbe ändern"] = {
366212,
376203,
},
["Duplikat zerstampfen"] = {
366216,
},
["[DNT] Duplicate Squish"] = {
366218,
},
["[DNT] Crowd Scene in Crucible"] = {
366219,
},
["Sayaad beschwören"] = {
474381,
},
["[DNT] Visual"] = {
366225,
366226,
369081,
369084,
420029,
420976,
425044,
463339,
463706,
465861,
1214241,
1233679,
1250945,
1269325,
1269333,
1301379,
1307625,
},
["[DNT] Ping Pocopoc"] = {
366230,
},
["Purify (Cast)"] = {
366235,
},
["[DNT] Kill Credit: Chromatic Rosid"] = {
366237,
},
["Vanished (DNT)"] = {
366238,
},
["Lederverarbeitung der Dracheninseln"] = {
366239,
366249,
},
["Juwelierskunst der Dracheninseln"] = {
366240,
366250,
},
["Inschriftenkunde der Dracheninseln"] = {
366241,
366251,
},
["Kräuterkunde der Dracheninseln"] = {
366242,
},
["Angeln auf den Dracheninseln"] = {
366243,
366253,
},
["Ingenieurskunst der Dracheninseln"] = {
366244,
366254,
},
["Verzauberkunst der Dracheninseln"] = {
366245,
366255,
},
["Kochkunst der Dracheninseln"] = {
366246,
366256,
},
["Alchemie der Dracheninseln"] = {
366248,
366261,
},
["Schneiderei der Dracheninseln"] = {
366258,
366262,
},
["Kürschnerei der Dracheninseln"] = {
366263,
},
["Bergbau der Dracheninseln"] = {
366264,
},
["Channel: Earth from Target (Orb) [DNT]"] = {
366266,
},
["Rune des Zwangs"] = {
366268,
366284,
},
["Spoken to Visage (DNT)"] = {
366271,
},
["Arbeitet schneller!"] = {
366272,
},
["Channel: Earth to Target (Orb) [DNT]"] = {
366273,
},
["Channel: Lava from Target (Orb) [DNT]"] = {
366276,
},
["Sicherheitsprotokoll"] = {
366278,
},
["Kamera des Katalogisierers"] = {
366290,
372817,
385025,
385635,
386070,
386504,
400043,
403115,
404936,
406238,
420670,
420716,
420896,
444009,
448448,
1221734,
1248154,
},
["Katalogisieren"] = {
366294,
372815,
381284,
406246,
407888,
1221738,
},
["Kraftwurf"] = {
366296,
},
["Bonus Aura (Accepts Override Points)"] = {
366306,
},
["Jonglieren"] = {
366308,
366313,
366338,
366679,
366683,
},
["Blocker Aura [DNT]"] = {
366317,
394127,
396899,
398016,
399951,
407414,
428533,
450684,
450686,
450687,
450688,
450689,
450690,
463955,
1224357,
1224376,
1248111,
1308837,
1311116,
},
["Pakt stärken - Sukkubus"] = {
366323,
},
["Kern jonglieren"] = {
366324,
},
["Pakt stärken - Inkubus"] = {
366325,
},
["Verschlingerportal beschwören"] = {
366331,
},
["Visuals (DNT)"] = {
366332,
},
["Highlight Aura [DNT]"] = {
366340,
398017,
407894,
1279196,
},
["Portal Proximity - Close [DNT]"] = {
366341,
},
["Summon: Raft [DNT]"] = {
366343,
385027,
385643,
386079,
386500,
387195,
387340,
387346,
387354,
404931,
420663,
420893,
432362,
432365,
447166,
448401,
449615,
449616,
465499,
465502,
1249944,
1265429,
1289996,
},
["Portal Proximity - Medium [DNT]"] = {
366344,
},
["Portal Proximity - Far [DNT]"] = {
366345,
},
["Cancel Bonus Aura [DNT]"] = {
366346,
},
["Buff: Pull Lava Orb From Target (+Damage) (10s) [DNT]"] = {
366347,
},
["Portal Located - Cancel Auras [DNT]"] = {
366348,
},
["Spoken to Ve'nari (DNT)"] = {
366350,
},
["Protoformsynthese (Reittier)"] = {
366367,
},
["Protoformsynthese (Kampfhaustier)"] = {
366368,
},
["[DNT] Energy Gain"] = {
366370,
387752,
390842,
422982,
440604,
445998,
1217172,
1224576,
1224577,
1225231,
1225235,
1235415,
1235416,
1236167,
1236168,
1243830,
1243831,
1247528,
1247529,
1289859,
1289860,
1289864,
1289869,
1311536,
1315205,
},
["Channel: Carry Barrel [DNT]"] = {
366371,
},
["Weltenzermalmer"] = {
366372,
366374,
},
["Mysterious Aura (DNT)"] = {
366373,
},
["Channel: Carry Bone Wrap [DNT]"] = {
366375,
},
["Channel: Carry Bag(01/02) [DNT]"] = {
366376,
},
["Channel: Carry Cooking Pot [DNT]"] = {
366380,
},
["Channel: Carry Incense [DNT]"] = {
366382,
},
["Can Have Glow and Behold Tracker Aura [DNT]"] = {
366383,
},
["Stachelhalsband des Inkubus erschaffen"] = {
366384,
},
["Channel: Carry Bone Bin [DNT]"] = {
366385,
},
["[DNT] Kill Credit: Sphere"] = {
366388,
},
["Kosmischer Ausbruch"] = {
366389,
},
["Kosmische Explosion"] = {
366390,
},
["Sengende Ablation"] = {
366394,
},
["[DNT] Broke Rock 1"] = {
366395,
},
["[DNT] Broke Rock 2"] = {
366396,
},
["Stachelhalsband des Sukkubus erschaffen"] = {
366398,
},
["Blut von Azeroth"] = {
366401,
366404,
},
["Wogendes Azerit"] = {
366410,
},
["Fusionsstrahl"] = {
366415,
},
["Kosmische Energie"] = {
366411,
451704,
},
["Lähmender Auswurf"] = {
366412,
366425,
},
["Lokrische Esper"] = {
366416,
366417,
366426,
366427,
},
["Beschwören: Runenhirschkonstrukt"] = {
366420,
366421,
368484,
368485,
},
["Energie umverteilen"] = {
366422,
366424,
366431,
366432,
366433,
368854,
368855,
368856,
368857,
},
["[DNT] Jiro Repair Tool"] = {
366429,
},
["Genesisspindel"] = {
369786,
},
["Schreckenseinhüllung"] = {
366437,
366521,
},
["[DND] Enhancement: Avoidance"] = {
366440,
},
["Einhüllender Schrecken"] = {
366476,
},
["[DND] Enhancement: Robustness"] = {
366442,
},
["[DND] Enhancement: Rigidity"] = {
366443,
},
["[DND] Enhancement: Critical Strike"] = {
366444,
},
["[DND] Enhancement: Toxicity"] = {
366445,
},
["[DND] Enhancement: Fault-Tolerance"] = {
366446,
},
["Threat"] = {
366447,
},
["[DND] Enhancement: Absorption"] = {
366450,
},
["[DND] Enhancement: Efficiency"] = {
366451,
},
["[DND] Enhancement: Extraction"] = {
366452,
},
["[DND] Enhancement: Haste"] = {
366453,
},
["[DND] Enhancement: Leech"] = {
366454,
},
["[DND] Enhancement: Maintainability"] = {
366455,
},
["[DND] Enhancement: Mastery"] = {
366456,
},
["[DND] Enhancement: Power"] = {
366457,
},
["[DND] Enhancement: Reflection"] = {
366458,
},
["[DND] Enhancement: Reliability"] = {
366459,
},
["[DND] Enhancement: Speed"] = {
366461,
},
["[DND] Enhancement: Stamina"] = {
366462,
},
["[DND] Enhancement: Versatility"] = {
366463,
},
["Zentaur der Makuur"] = {
366465,
},
["Azeroths Armageddon auslösen"] = {
366468,
},
["Beschwörung abbrechen: Magisches Runenhirschkonstrukt"] = {
366473,
},
["Absprung!"] = {
366479,
},
["[DNT] Give Repair Tool, Get Hammer"] = {
366488,
},
["[DNT] Cancel Rock Auras"] = {
366494,
},
["Skarabäus zerquetscht!"] = {
366495,
366496,
},
["Uther"] = {
366497,
},
["Große Enthüllung"] = {
366518,
366565,
},
["[DND] Create Cypher Anima Cell - Crystalized"] = {
366543,
},
["[DNT] Inside Guardian Area"] = {
366544,
},
["Schilde"] = {
366548,
},
["Himmelsscheinwerfer"] = {
366552,
},
["Anfänglicher Schub"] = {
366557,
},
["Schwärmender Rückzug"] = {
366559,
367410,
},
["Uralte Nova"] = {
366564,
366610,
366655,
},
["Highmountain History credit [DNT]"] = {
366589,
},
["Dormant Chamber Treasure 01 [DNT]"] = {
366592,
},
["Dormant Chamber Treasure 02 [DNT]"] = {
366594,
},
["Dormant Chamber Treasure 03 [DNT]"] = {
366595,
},
["Dormant Chamber Treasure 04 [DNT]"] = {
366596,
},
["Dormant Chamber Treasure 05 [DNT]"] = {
366597,
},
["Dormant Chamber Treasure 06 [DNT]"] = {
366598,
},
["Dormant Chamber Treasure 07 [DNT]"] = {
366599,
},
["Ephemera extrahieren"] = {
366612,
366615,
366616,
366618,
},
["Teleport: Wurm 1"] = {
366613,
},
["Teleport: Wurm 2"] = {
366622,
},
["[DNT] Reset Fight Heartbeat"] = {
366623,
366624,
},
["RTC: Dracthyr Intro - Alliance"] = {
366638,
},
["[DNT] Cancel Summon Poco"] = {
366644,
},
["RP Chat Bubble on Vereesa"] = {
366648,
},
["Windrunners RP Heard"] = {
366650,
},
["Astralpartikel"] = {
366651,
},
["Teleport zum Hauptwurm"] = {
366654,
},
["Vorgefertigter Assistent"] = {
368207,
368208,
368210,
},
["Progenitor Rune 3 Widget Icon Spell - Undiscovered (DNT)"] = {
366658,
},
["Progenitor Rune 1 Widget Icon Spell - Undiscovered (ADC)"] = {
366659,
},
["Progenitor Rune 8 Widget Icon Spell - Undiscovered (ADC)"] = {
366660,
},
["Progenitor Rune 10 Widget Icon Spell - Undiscovered (DNT)"] = {
366661,
},
["Progenitor Rune 4 Widget Icon Spell - Undiscovered (ADC)"] = {
366662,
},
["Progenitor Rune 9 Widget Icon Spell - Undiscovered (DNT)"] = {
366663,
},
["Progenitor Rune 12 Widget Icon Spell - Undiscovered (DNT)"] = {
366664,
},
["Auf aurische Reserven zugreifen"] = {
366667,
},
["Tragbares Animareservoir beschaffen"] = {
366668,
},
["Codierte Währung erzeugen"] = {
366669,
},
["Genesispotenzen wiederherstellen"] = {
366670,
},
["Hilfskomponenten mischen"] = {
366671,
},
["Kampfhilfsmittel synthetisieren"] = {
366672,
},
["Einschlag der unberechenbaren Kugel"] = {
366673,
},
["Ring abbrechen"] = {
366675,
},
["Bauplan bereitstellen"] = {
366676,
},
["Weltenknacker"] = {
366677,
366678,
},
["Penguin Soul"] = {
366680,
},
["[DNT] Ping Pocopoc Treasure"] = {
366688,
},
["Play Movie [DNT]"] = {
366690,
},
["Pocopocs Aurelid"] = {
366702,
},
["Cosmetic - State Dead - Conditioned Vis"] = {
366705,
},
["Area Searched - Sound Only"] = {
366707,
},
["Pocobold"] = {
366711,
},
["A Fel Path Through Time: On Aura Removed Start Quest"] = {
366721,
},
["[DNT] Chest Mount Jelly"] = {
366722,
},
["Grabendes Gemetzel"] = {
366724,
366726,
366727,
366733,
},
["[DNT] Ping Chest"] = {
366728,
},
["Übersprungsausstoß"] = {
366729,
366730,
},
["[DNT] Architect's Barrier"] = {
366732,
},
["Pepepec"] = {
366734,
},
["Flug in Zereth Mortis"] = {
366736,
},
["Azurathel befreien"] = {
366737,
},
["[DNT] Dimensional Falls Cave"] = {
366740,
},
["Gemeinsame Sache - Horde"] = {
366741,
},
["Gemeinsame Sache - Allianz"] = {
366742,
},
["Leuchtender Mechanismus"] = {
366743,
},
["[DNT] Jiro Channel Visual"] = {
366751,
},
["Entrissene Geheimnisse"] = {
366757,
366884,
},
["[DNT] Pet Creature"] = {
366762,
},
["Seele rekonstituieren"] = {
366767,
366768,
},
["[DNT]Cancel Pet Creature"] = {
366770,
},
["Azurathel verlassen"] = {
366771,
},
["Seelenamalgamierung"] = {
366773,
},
["Verschlungenes Azerit"] = {
366778,
369794,
},
["Besudeltes Azerit"] = {
366781,
},
["Hydraulik, hoch auf mittel (Zerstörung)"] = {
366785,
},
["[DNT] RP Chat Bubble on Taelia"] = {
366795,
},
["[DNT] Taelia/Bolvar RP Heard"] = {
366796,
},
["Ermächtigender Strahl"] = {
366797,
366804,
366964,
},
["Cypher Console Interact [DNT]"] = {
366811,
},
["Vorwärtsschub"] = {
366820,
372608,
376743,
386449,
1227914,
},
["Radioaktiver Kern"] = {
366822,
},
["Beschwörungsmuster"] = {
366828,
366829,
366830,
366832,
366922,
},
["Arkaner Schlüssel"] = {
366834,
},
["Teleportationssperre"] = {
366835,
366836,
366837,
366838,
},
["Cervidenbeherrschung"] = {
366843,
366844,
},
["Quelle der Manipulation"] = {
366845,
},
["Domination Word: Pain Lockout"] = {
366850,
},
["Throw Fruit: Target Selector [DNT]"] = {
366852,
},
["Schelmisch"] = {
366853,
396070,
},
["[DNT] Screechflight Totem Channeling"] = {
366854,
367225,
},
["Bee Soul"] = {
366857,
},
["[DNT] Start Wave 1 Ping"] = {
366862,
},
["[DNT] Wave Event Reset Ping"] = {
366863,
},
["Ping Merl"] = {
366864,
},
["[DNT] Start Wave 2 Ping"] = {
366865,
},
["Automa zerstören"] = {
366868,
366968,
},
["[DNT] Start Wave 3 Ping"] = {
366870,
},
["[DNT] Start Wave 4 Ping"] = {
366871,
},
["[DNT] Start Wave 5 Ping"] = {
366873,
},
["Phase zurücksetzen"] = {
366874,
369827,
},
["[DNT] Orb Charging"] = {
366875,
},
["Hübscher majestätischer Pocopoc"] = {
366877,
},
["3D-Drucker-Gebietsauslöser"] = {
366878,
},
["[DNT] Orb Charged Explosion"] = {
366879,
},
["3D-Drucker verderbt"] = {
366880,
},
["[DNT] Ping Wave Controller- Wave 1 Complete"] = {
366885,
},
["[DNT] Ping Wave Controller- Wave Complete 2"] = {
366887,
},
["[DNT] Ping Wave Controller- Wave 3 Complete"] = {
366888,
},
["[DNT] Ping Wave Controller- Wave 4 Complete"] = {
366889,
},
["Kämpfer erschaffen"] = {
366892,
},
["Exit [DNT]"] = {
366906,
448424,
},
["Prototyp der Absolution (Energieleiste)"] = {
366911,
},
["Pick Up Orb [DNT]"] = {
366912,
},
["Hilfe verschwinden lassen"] = {
366913,
},
["Synergie"] = {
366919,
366920,
366921,
},
["Permanentes Totstellen (Schlafen)"] = {
366923,
},
["Goldener Scheinwerfer"] = {
366924,
},
["Anduin- und Graumähne-RP gehört"] = {
366925,
},
["Ätherischer Scheinwerfer"] = {
366927,
},
["RP-Sprechblase über Graumähne"] = {
366928,
},
["Ein ganzer Haufen Angellöcher"] = {
366929,
},
["Hortdeckstein"] = {
366930,
},
["Lor'themar- und Graumähne-RP gehört"] = {
366932,
},
["RP-Sprechblase über Lor'themar"] = {
366934,
},
["Anstrengungen in Zereth Mortis"] = {
366935,
},
["Xy'raths Apparatur"] = {
366937,
},
["Xy'raths Mehrzwecknetz"] = {
366939,
366942,
366944,
},
["Blick in die Ferne"] = {
366948,
472213,
},
["Lor'themar- und Baine-RP gehört"] = {
366952,
},
["RP-Sprechblase über Baine"] = {
366954,
},
["Weltzerschmetterer"] = {
366955,
367050,
367051,
},
["Verständnis des Altesischen freischalten"] = {
366957,
},
["Pelagos- und Kleia-RP gehört"] = {
366958,
},
["RP-Sprechblase über Pelagos"] = {
366959,
},
["RP-Sprechblase über Tal-Inara"] = {
366961,
},
["Secundus Locus offenbart"] = {
366963,
},
["Automa erschaffen"] = {
366965,
},
["Xy'raths Rauchbombe"] = {
366972,
},
["Builder Charge 2 [DNT]"] = {
366974,
},
["Gravid Repose Locus Used - Player [DNT]"] = {
366977,
},
["Quest UI Helper [DNT]"] = {
366981,
},
["Is Above Ground Level [DNT]"] = {
366982,
},
["[DNT] Wave Event Reset Controller Ping"] = {
366984,
},
["Portal nach Zereth Mortis"] = {
366985,
366986,
366987,
366988,
366989,
366990,
366991,
},
["Is in Inner Chamber [DNT]"] = {
366993,
},
["[DNT] Pet Safety Trigger"] = {
366998,
367012,
367023,
},
["Credit - Ausgabe"] = {
367005,
},
["Darion- und Bolvar-RP gehört"] = {
367008,
},
["RP-Sprechblase über Bolvar"] = {
367011,
370859,
},
["[DNT] Clones Up"] = {
367018,
},
["[DNT] Cancel Clones Up"] = {
367019,
},
["[DNT] Pet Exclusion Aura"] = {
367022,
},
["Schlundfeuer auf Automa, kosmetisch"] = {
367024,
367025,
},
["Xy'raths geöffnete Truhe"] = {
367026,
},
["Teleporter Tile Visual [DNT]"] = {
367028,
367033,
367034,
367035,
},
["Hübsche Blumenkrone"] = {
367029,
},
["Xy'raths Ersatzkostüm"] = {
453927,
},
["Schlundlaserteleport"] = {
367038,
367039,
367040,
367044,
367045,
367046,
},
["Automalaserteleport"] = {
367041,
367042,
367043,
367047,
367048,
367049,
},
["Rote Delikatesse"] = {
367057,
},
["Enlightened Pondering"] = {
367056,
},
["Arkanbarriere passieren"] = {
367072,
},
["[DNT] Around Genesis Fields"] = {
367074,
},
["Primitive Schlinge"] = {
367076,
},
["Phasenbarriere"] = {
367078,
},
["Seismische Beben"] = {
367079,
367082,
367949,
368744,
368907,
368985,
368987,
369248,
},
["Change Grip Aura Stacks (Current Target) [DNT]"] = {
367101,
},
["Change Grip Aura Stacks (Self) [DNT]"] = {
367102,
388158,
389428,
},
["[DNT] Senses Sync Area Limit"] = {
367103,
},
["[DNT] Destroy All Eggs!"] = {
367116,
},
["[DNT] Carrying Eggs"] = {
367118,
},
["Vantusrune: Skolex, der unersättliche Räuber"] = {
367120,
367121,
},
["Vantusrune: Dausegne, das gefallene Orakel"] = {
367125,
367126,
},
["Vantusrune: Prototypenpantheon"] = {
367127,
367128,
},
["Vantusrune: Lihuvim, der oberste Architekt"] = {
367129,
367130,
},
["Vantusrune: Halondrus der Rückgewinner"] = {
367131,
367132,
},
["Vantusrune: Anduin Wrynn"] = {
367133,
367134,
},
["Vantusrune: Lords des Schreckens"] = {
367135,
367136,
},
["[DNT] Scale Up"] = {
367138,
},
["Vantusrune: Rygelon"] = {
367139,
367140,
},
["Hazard Blocker Check [DNT]"] = {
367141,
387557,
388157,
389427,
391540,
397497,
},
["Vantusrune: Zovaal, der Kerkermeister"] = {
367142,
367143,
},
["Zufällig fallende Trümmer"] = {
367146,
},
["[DNT] Summon Treasure"] = {
367149,
367396,
367452,
1284711,
},
["[DNT] Full Scale"] = {
367153,
},
["Weisung des Windes: Donnerechse"] = {
367154,
},
["[DNT] Pollen Visual"] = {
367160,
},
["NSC Uralten Translokator teleportieren, kosmetisch"] = {
367164,
},
["RTC: Dragons!"] = {
367168,
375007,
},
["Naszenten Diener besiegt"] = {
367169,
},
["RP Scene 0025 Convo"] = {
367174,
369309,
369310,
},
["Construction Site Duration [DNT]"] = {
367182,
},
["RP Scene 0031 Convo"] = {
367183,
},
["RP Scene 0032 Convo"] = {
367184,
369057,
},
["Entweder Szene 031 oder 032 abspielen"] = {
367185,
},
["JZB Test Mount"] = {
367190,
},
["Progenitorbollwerk"] = {
367193,
367194,
},
["Gebietsauslöser: Falltür"] = {
367195,
},
["Visual: Taunt [DNT]"] = {
367196,
},
["Falltüraura"] = {
367197,
},
["Instabiles Progenitorrelikt"] = {
367199,
},
["Musikkreis der Jiro"] = {
367203,
367204,
367205,
367207,
367208,
367209,
367210,
},
["Verderbende Stöße"] = {
367212,
},
["Mi pingen"] = {
367213,
367219,
},
["Fa pingen"] = {
367216,
},
["So pingen"] = {
367218,
},
["Instabile Ephemera"] = {
367221,
},
["Das Licht ertragen"] = {
367223,
},
["Gellende Folter"] = {
367228,
},
["Läuternde Strahlung"] = {
367229,
},
["Wächterstärkung pingen"] = {
367232,
},
["Add Aura Stacks - Progenitor Power + 90 (DNT)"] = {
367233,
},
["Channel: Look Through Right Eye [DNT]"] = {
367234,
},
["Aura: Dirt Climber's Gear [DNT]"] = {
367235,
371800,
},
["Tragbares Tränkepaket"] = {
367237,
},
["Summon [DNT]"] = {
367239,
367525,
401028,
425158,
463221,
1214061,
1234854,
1269359,
1279085,
},
["Set Floor Layout P3"] = {
367240,
},
["Elegie der Ewigen"] = {
369438,
369439,
369544,
},
["Der zerbrochene Zauberschutz"] = {
367247,
},
["Ping Creatures [DNT]"] = {
367249,
},
["Viridianrampenlicht"] = {
367250,
},
["Winzige Prüfung"] = {
367252,
},
["Riesige Prüfung"] = {
367253,
},
["Gewaltiges Progenitorrelikt"] = {
367274,
},
["Lähmende Ephemera"] = {
367276,
},
["Verderbtes Progenitorrelikt"] = {
367277,
},
["Schwächende Ephemera"] = {
367279,
},
["P2-Gesundheitsauslöser"] = {
367280,
367282,
},
["P3-Gesundheitsauslöser"] = {
367281,
367287,
},
["Alles Blut von Azeroth löschen"] = {
367284,
},
["[DNT] Place Eggs Visual"] = {
367291,
},
["Sheep Soul"] = {
367295,
},
["Bat Soul"] = {
367296,
},
["Beisteuern: Jagdvorratskiste"] = {
367300,
},
["Ebenenjagdvorräte"] = {
367301,
},
["Quest Complete: Climb (Dirt) (JDA)"] = {
367302,
},
["Overload Cache"] = {
367305,
367334,
367335,
},
["Play Movie: [ARF] Anduin Raid Finale"] = {
367306,
},
["Einfallsreichtum des Architekten"] = {
368937,
},
["Play Movie Jailer Raid Finale"] = {
367308,
},
["Play RTC/Movie: [JPS] Jailer Raid Intro"] = {
367309,
},
["Schimmerndes Bombardement"] = {
367310,
367312,
367313,
},
["[DNT] Abandon - Questgiver Returns"] = {
367311,
},
["Prototypenerstellung für Gastropoden"] = {
367315,
},
["Wilder Wedler"] = {
367317,
367338,
},
["Überladener Stachel"] = {
367318,
},
["Abgeleckt"] = {
367322,
367339,
},
["Ringe, kosmetisch"] = {
367324,
},
["Kritische Brillanz"] = {
367327,
},
["Hausfriedensbruch"] = {
367329,
1245416,
1245436,
1245761,
},
["Singekreis"] = {
367331,
},
["Positives Lernergebnis"] = {
367332,
367425,
},
["Taschenprotoschmiede"] = {
368723,
368726,
},
["Adaptive Subroutinen"] = {
367342,
367343,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 3"] = {
367348,
},
["Erfolgskugel"] = {
367359,
},
["Kill Credit: Archives Rescued"] = {
367360,
},
["Climb: Progression Aura [DNT]"] = {
367362,
},
["Reforging"] = {
367365,
367366,
367367,
},
["[DNT] Nest Hit Ground Validate"] = {
367368,
},
["[DNT] Summon Bees"] = {
367373,
},
["Ride Orb (DNT)"] = {
367378,
},
["Wilde Wedler"] = {
367385,
},
["Glyphe 'Spektrallupin'"] = {
367387,
},
["Glyphe 'Spektralvulpin'"] = {
367391,
},
["Rune der Verdammnis - Erfolg, visuell"] = {
367401,
},
["Is On Summit [DNT]"] = {
367402,
},
["Negatives Lernergebnis"] = {
367403,
367423,
},
["Erfolgssammlung"] = {
367404,
},
["Sodiumverbrennungen"] = {
367406,
},
["[DNT] Boss Emote - Controller Siphoning Power"] = {
367417,
},
["Channel: Push Water Current [DNT]"] = {
367419,
377530,
},
["Klone pingen"] = {
367420,
369420,
369425,
369426,
369428,
369429,
},
["Ritual der Herrschaft"] = {
367432,
367437,
},
["[DNT] Kicked the Hornet's Nest"] = {
367434,
},
["[DNT] Set to Has Kicked Record"] = {
367435,
},
["[DNT] Cancel Kicked the Hornet's Nest"] = {
367436,
},
["Gespräch - Suramar - Inkubus"] = {
367439,
},
["[DNT] Complete Tracking Quest"] = {
367441,
376589,
376590,
376591,
376594,
376649,
376651,
376652,
376653,
376654,
384716,
392156,
392588,
396185,
398639,
398644,
398648,
398662,
398670,
398674,
399758,
400048,
408118,
408135,
408329,
420057,
426353,
443002,
1225776,
},
["[DNT] Summon Nest"] = {
367442,
},
["Gespräch - Azsuna - Inkubus"] = {
367443,
},
["Gespräch - Hochberg - Inkubus"] = {
367444,
},
["Gespräch - Sturmheim - Inkubus"] = {
367445,
},
["Gespräch - Val'sharah - Inkubus"] = {
367448,
},
["Minimieren"] = {
367453,
367497,
},
["Wespenei"] = {
367454,
},
["Meisterhafte Brillanz"] = {
367455,
},
["Minimierter Pocopoc"] = {
367456,
},
["Vielseitige Brillanz"] = {
367457,
},
["Temporeiche Brillanz"] = {
367458,
},
["Zerquetschtes Ei"] = {
367459,
},
["Schlüpfende Wespe"] = {
367460,
},
["Minimieren abbrechen"] = {
367461,
},
["[DNT] Nest Summon Gone Tracker"] = {
367462,
},
["[DNT] Summon Devourers"] = {
367463,
},
["Kopf"] = {
367466,
419700,
419711,
419735,
419756,
420019,
420041,
420043,
420045,
},
["Zahl"] = {
367467,
},
["Diffusionsutensil des Beschützers"] = {
367471,
},
["Pocopocenergieleiste"] = {
367474,
367475,
},
["Re"] = {
367477,
},
["[DNT] Do"] = {
367478,
},
["[DNT] Re"] = {
367479,
},
["[DNT] Mi"] = {
367480,
},
["[DNT] Fa"] = {
367482,
},
["[DNT] Sparkle  Rune"] = {
367483,
},
["Boshaftes Klauenzerfleischen"] = {
367484,
367485,
384150,
},
["La"] = {
367487,
},
["Mi"] = {
367490,
},
["Ti"] = {
367491,
},
["Do"] = {
367492,
},
["Fa"] = {
367493,
},
["Blitzschlagrute der Shikaar"] = {
367498,
},
["Silbenerinnerung"] = {
367499,
},
["Abscheuliches Gackern"] = {
367500,
400386,
1214680,
},
["[DNT] Locks Visual"] = {
367501,
},
["Hyperlichtstoß"] = {
367508,
},
["Begrenzter Vorrat"] = {
367513,
},
["Waren inspizieren"] = {
367514,
},
["Tränkestapel entfernen"] = {
367515,
},
["Ping Creatures 2 [DNT]"] = {
367520,
},
["Knochenbolzen"] = {
367521,
382621,
472072,
},
["Unerträgliche Macht"] = {
367523,
},
["Mittler erscheint"] = {
367524,
368400,
471194,
},
["Dezimierergeschoss"] = {
367527,
},
["Umgeleiteter Lebensschild"] = {
367530,
368383,
368903,
},
["Großer Rissentzug"] = {
367532,
},
["Skolexauftauchen"] = {
367533,
},
["Rissentzug"] = {
367534,
},
["Krabbler, kosmetisch"] = {
367535,
},
["Extraktoraktivierung"] = {
367536,
},
["Schlundgebundene zerstören"] = {
367537,
367538,
367654,
},
["[DNT] Cancel all Rune Auras"] = {
367550,
},
["[DNT] Complete Puzzle Tracking Quest"] = {
367552,
},
["Optimale Kerntemperatur"] = {
367555,
},
["Dragonhawk Soul"] = {
367558,
},
["Elekk Soul"] = {
367559,
},
["Tallstrider Soul"] = {
367560,
},
["Pig Soul"] = {
367562,
},
["[DNT] Screechflight Beam Channeling"] = {
367564,
},
["Unter Feuer"] = {
367570,
},
["Genesisbollwerk"] = {
367573,
},
["Kämpfer entdeckt Spielercharakter"] = {
367580,
367581,
},
["Atmosphärischer Verfall"] = {
367584,
},
["Drakoniumschlagring"] = {
367595,
},
["Drakoniumlangdolch"] = {
367596,
},
["Drakoniumstilett"] = {
367597,
},
["Drakoniumgroßstreitkolben"] = {
367598,
},
["Drakoniumschwert"] = {
367599,
},
["Drakoniumaxt"] = {
367600,
},
["Plattenarmschienen des Forschers"] = {
367609,
},
["Plattenstiefel des Forschers"] = {
367610,
},
["Expertenschnallengürtel des Forschers"] = {
367611,
},
["Verbündetenhandgelenksschützer der Kameradschaft"] = {
395965,
396174,
},
["Wutentbrannte Kriegsstiefel der Ungesühntheit"] = {
371841,
},
["Schild des Herdfeuers"] = {
372032,
},
["Spiegelaura"] = {
367626,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
},
["Flinkfeder löschen"] = {
367639,
367640,
},
["Trigger P1 A Broadcast [DNT]"] = {
367641,
},
["Manifestation beherrschen"] = {
367642,
},
["Trigger P1 B Broadcast [DNT]"] = {
367644,
},
["Trigger P2 A Broadcast [DNT]"] = {
367645,
},
["Trigger P2 B Broadcast [DNT]"] = {
367646,
},
["Trigger P3 A Broadcast [DNT]"] = {
367647,
},
["Trigger P3 B Broadcast [DNT]"] = {
367648,
},
["Trigger P3 C Broadcast [DNT]"] = {
367649,
},
["Trigger P3 D Broadcast [DNT]"] = {
367650,
},
["Zähigkeit des Überlebenden"] = {
367651,
},
["[DNT] Pylon Activation Credit"] = {
367653,
},
["Das Licht anziehen"] = {
367658,
},
["Visual: Disappear [DNT]"] = {
367667,
},
["Visual: Time Ending [DNT]"] = {
367668,
},
["Muster manifestieren"] = {
367669,
},
["Herzgebundener Lupin"] = {
367704,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["Kopfstoß des Vombatas"] = {
367687,
367689,
},
["Gesundheitsüberwachung für Azeroth"] = {
367683,
},
["Gesundheitsauslöser für Azeroth"] = {
367685,
},
["[DNT] Afterlife Core Spawn"] = {
367690,
367691,
},
["Bauplanreintegration: Herzgebundener Lupin"] = {
367703,
},
["Tiegel"] = {
367706,
},
["Frostfeuerlegierung"] = {
367712,
},
["Key"] = {
367715,
},
["Schlitzer des Lupins"] = {
367726,
},
["Schwarzfelsgeschirr anwenden"] = {
367725,
367727,
},
["Anhänger von Todesschwinge: Reaktion erzwingen"] = {
367730,
},
["[DNT] Teleport Out of Vessel Chamber"] = {
367731,
},
["Weisheit des Raptoras"] = {
367734,
},
["Hum A [DNT]"] = {
367736,
},
["Hum B [DNT]"] = {
367737,
},
["Hum C [DNT]"] = {
367738,
},
["Blindenseidenäffchen"] = {
367743,
},
["Open Window: Explorers - Cataloger's Camp [DNT]"] = {
367744,
},
["Camera: UI Widget + Progression [DNT]"] = {
367745,
448447,
},
["Film"] = {
367749,
},
["[DNT] Invis"] = {
367757,
},
["[DNT] See Ball"] = {
367758,
},
["Kosmischer Flügelschlag"] = {
367761,
367762,
},
["[DNT] Create Item"] = {
367766,
418601,
418764,
418765,
418766,
422645,
422650,
422657,
422658,
422660,
422661,
422662,
422664,
451915,
1221554,
1284749,
},
["[DNT] Destroy Item"] = {
367767,
397517,
413098,
432328,
433267,
462975,
},
["Spiegelbild erschaffen (Phasenverschiebung ignorieren, Geistererscheinung)"] = {
367772,
},
["Verlorene Seele abbrechen"] = {
367774,
},
["Kosmische Formationen"] = {
367779,
367780,
367781,
},
["Hidden Cooldown for Glimmer of Satisfaction [DNT]"] = {
367782,
},
["Award Glimmer of Satisfaction [DNT]"] = {
367783,
},
["Neuen Film einsetzen"] = {
367786,
},
["Shoo Pest [NYI]"] = {
367789,
},
["[DNT] Armored Dog Dissolve In"] = {
367790,
},
["Fototronikapparataufwertung"] = {
367791,
},
["Schnellzugfilmholster"] = {
367793,
},
["Glücksstein"] = {
367794,
},
["[DNT] Summon: Aethas"] = {
367806,
367845,
367856,
},
["[DNT] Ping Summons - SE"] = {
367809,
367810,
367812,
},
["[DNT] Maintain Summons: Aethas - SE"] = {
367811,
},
["Under Construction - Preview Visual (JDA)"] = {
367814,
},
["[DNT] Cancel Summons"] = {
368876,
368882,
407722,
414736,
414737,
414738,
},
["RP Scene 009 Trash Event Started Convo"] = {
367817,
},
["[DNT] Ping Ward - SE"] = {
367818,
},
["Generic Interact Gold Alpha"] = {
367820,
},
["[DNT] Activating Ward"] = {
367821,
},
["[DNT] Summon: Rommath"] = {
367822,
367846,
367857,
},
["[DNT] Maintain Summons: Rommath - SE"] = {
367823,
},
["RP Scene 009 Trash Event Ended Convo"] = {
367825,
},
["Rat, Müllraum freigemacht"] = {
367827,
367828,
},
["Waterfall Splash [DNT]"] = {
367833,
385692,
385821,
385826,
386155,
391697,
391702,
391703,
391704,
391706,
},
["Elder Ara Leaves ZM [DNT]"] = {
367834,
},
["Halondrus"] = {
367837,
},
["Visual: Reading [DNT]"] = {
367839,
407662,
1221514,
1251894,
},
["[DNT] Ping Summons - SW"] = {
367842,
367843,
367844,
},
["[DNT] Maintain Summons: Rommath - SW"] = {
367847,
},
["[DNT] Maintain Summons: Aethas - SW"] = {
367848,
},
["[DNT] Ping Ward - SW"] = {
367850,
},
["[DNT] Ping Summons - N"] = {
367853,
367854,
367855,
},
["[DNT] Maintain Summons: Rommath - N"] = {
367858,
},
["[DNT] Maintain Summons: Aethas - N"] = {
367859,
},
["Stabilisierter Elementar"] = {
367861,
},
["[DNT] Ping Ward - N"] = {
367862,
},
["[DNT] On Abandon"] = {
373028,
374652,
396912,
1241510,
1241890,
1242099,
1244612,
1281380,
},
["Optionales Reagenz von Zereth Mortis"] = {
367878,
},
["[DNT] Side 10 - Pt 1 - Ping Wave Controller"] = {
367899,
},
["Himmlische Infusion"] = {
1241059,
},
["Restabilized Area (DNT)"] = {
367908,
},
["Resonante Wut"] = {
367910,
},
["Resonantes Gespinst"] = {
367911,
},
["Resonanter Panzer"] = {
367912,
},
["Resonanter Schleim"] = {
367913,
},
["Resonantes Nachwachsen"] = {
367914,
},
["Verfall beschwören"] = {
367919,
367920,
},
["Grimmige Finsternis"] = {
368645,
369294,
},
["Verzweiflung des Überrests"] = {
368690,
},
["Verdrehtes Richturteil"] = {
369046,
369067,
369071,
369097,
369163,
369165,
369183,
},
["[DNT] Frisson Fight"] = {
367956,
},
["Bewahrung"] = {
367959,
},
["Verheerung"] = {
367960,
},
["[DNT] Trigger Berserk"] = {
367964,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["Wundersamer Sand"] = {
367972,
},
["Sicherheitsmaßnahmen überbrücken"] = {
367982,
},
["Sicherheitsüberbrückung"] = {
367984,
},
["[DNT] On Complete Cover"] = {
367997,
368181,
},
["[DNT] Place Unpowered Keystone Sound"] = {
368008,
},
["Einführung des Kerkermeisters, Quest abschließen"] = {
368009,
},
["Finale des Kerkermeisters, Quest abschließen"] = {
368010,
},
["Anduins Finale, Quest abschließen"] = {
368011,
},
["Lache aufgeblähter Fäulnis"] = {
368014,
},
["Bestraferminenniederschlag"] = {
368017,
},
["Summon Vombata"] = {
368018,
368073,
},
["Kinetische Resonanz"] = {
368024,
368062,
},
["Zerschlagende Resonanz"] = {
368061,
368441,
},
["Pocopoc Ride Vehicle"] = {
368026,
},
["Despawn Summoned Vehicle"] = {
368028,
},
["Hüpfender Bufonid"] = {
368030,
},
["Relikt Vy"] = {
368040,
},
["[DNT] Ping Console"] = {
368041,
},
["Brutsäcke"] = {
368042,
368043,
368044,
},
["Infizierte Pusteln"] = {
368045,
},
["Kosmisches Netz"] = {
368047,
},
["Relikt Wo"] = {
368049,
},
["Relikt Urh"] = {
368053,
},
["[DNT] Console A"] = {
368055,
},
["[DNT] Console B"] = {
368056,
},
["[DNT] Console C"] = {
368057,
},
["[DNT] Console D"] = {
368058,
},
["[DNT] Console E"] = {
368059,
},
["Automa konstruieren"] = {
368064,
368160,
},
["Vy-Automa konstruieren"] = {
368065,
},
["Urh-Automa konstruieren"] = {
368066,
},
["Wo-Automa konstruieren"] = {
368067,
},
["Firims Probenbehälter"] = {
368068,
},
["Bewahrung oder Verheerung"] = {
368072,
},
["Ermüdendes Brüllen"] = {
368085,
},
["Firim Versuchsobjektbehälter"] = {
368086,
368088,
368107,
368108,
368109,
368110,
368111,
368112,
368113,
368114,
368116,
368118,
},
["Play RTC: Traitors! [DNT]"] = {
368102,
},
["Play RTC: Firing Squad [DNT]"] = {
368119,
},
["Kill Credit / Teleport for Firing Squad [DNT]"] = {
368120,
},
["[DNT] Orb Visual"] = {
368122,
386913,
389589,
1233624,
},
["Quest Complete: Camera (JDA)"] = {
368123,
},
["Kill Credit / Teleport for Exploding Through [DNT]"] = {
368131,
},
["[DNT] Ping Wave Controller - W1 Start Ping"] = {
368132,
},
["Play RTC: Exploding Through [DNT]"] = {
368133,
},
["Beschwörung aufrechterhalten: Die verlorenen Wikinger: Wikinger beschwören"] = {
368135,
},
["[DNT] Ping Wave Controller - Side 10 - Wave Reset Ping"] = {
368137,
},
["[DNT] Side 10 - Pt 2 - Ping Wave Controller"] = {
368138,
},
["Bogenaura"] = {
368139,
},
["[DNT] Ping Wave Controller - W2 Start Ping"] = {
368140,
},
["[DNT] Beetle Enhancement"] = {
368141,
},
["[DNT] Side 10 - Pt 3 - Ping Wave Controller"] = {
368142,
},
["[DNT] Ping Wave Controller - W3 Start Ping"] = {
368143,
},
["[DNT] Ongoing Wave Aura"] = {
368144,
},
["Play RTC: Schnottz So Fast [DNT]"] = {
368148,
},
["Play RTC: Tailgunner! [DNT]"] = {
368150,
},
["[DNT] Ping Wave Controller - W3 Complete Ping"] = {
368151,
},
["[DNT] Reset Teleport"] = {
368152,
},
["Tailgunner! Plane Section [DNT]"] = {
368154,
},
["Klebriges Toxin"] = {
368191,
},
["[DNT] Finish Line"] = {
368164,
},
["[DNT] Summon Chest Cover"] = {
368165,
406424,
},
["Geladenes Sperrfeuer"] = {
368166,
368167,
368168,
},
["Abwehrdrohne"] = {
368170,
},
["Trank untersuchen"] = {
368173,
},
["Verteidigungsfeger"] = {
368177,
},
["[DNT] Racing Bell"] = {
368179,
},
["[DNT] Conditioned Vis"] = {
368185,
},
["Play RTC: Fall of Neferset City [DNT]"] = {
368189,
},
["Teleport for Fall of Neferset City [DNT]"] = {
368190,
},
["Play RTC: Harrison Jones and the Temple of Uldum [DNT]"] = {
368201,
},
["Teleport for Harrison Jones and the Temple of Uldum [DNT]"] = {
368202,
},
["Fehlende Rüstung"] = {
368204,
},
["Ei zerschlagen!"] = {
368214,
},
["[DNT] Goodbye"] = {
368217,
},
["Entstellte Weltenfresser töten"] = {
368222,
368227,
},
["Ensemble: Birkenwickel aus dem Alptraum des Erzdruiden"] = {
1218925,
},
["Relikte beschwören"] = {
368237,
368628,
369305,
},
["Locked"] = {
368242,
},
["Zerschmetterte Trümmer"] = {
368246,
368247,
369803,
},
["[DNT] Ceremony"] = {
368252,
368266,
375610,
},
["[DNT] Cancel Ceremony"] = {
368254,
},
["Turbogangkern"] = {
368255,
},
["Ewigkeitsturbogang"] = {
368257,
368529,
369266,
},
["Krone hinzufügen"] = {
368258,
},
["Kreatur anpingen"] = {
368260,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["Gnollmonarchen beschwören und aufrechterhalten, nicht auf Reittier"] = {
368274,
},
["Verbindende Heilungen"] = {
368275,
},
["Handvoll mysteriöser Früchte"] = {
368281,
368284,
368290,
368291,
368300,
368302,
},
["Gnollmonarchen beschwören, nicht auf Reittier"] = {
368279,
},
["Entweihungsbarriere"] = {
368282,
},
["Toxische Falle"] = {
368286,
368287,
368296,
},
["Unterhaltung mit Schuppenkommandantin Viridia"] = {
368293,
},
["Aufgeladener Wächter"] = {
368295,
},
["Gnollmonarchen beschwören, auf Reittier"] = {
368303,
},
["Gnollmonarchen beschwören und aufrechterhalten, auf Reittier"] = {
368304,
},
["EIPLOSION aktivieren"] = {
368309,
368311,
368795,
},
["[DNT] Cancel Q5 Convos"] = {
368310,
},
["[DNT] Mark Complete"] = {
368313,
430502,
},
["To'no ist in der Nähe"] = {
368317,
},
["To'no beschwören"] = {
368318,
},
["Vine-Choked Protector Ping (DNT)"] = {
368319,
},
["Leichte Säurepfütze"] = {
368321,
},
["Liednoten"] = {
368323,
},
["Reitschleim beschwören und aufrechterhalten"] = {
368330,
},
["Reitschleim beschwören"] = {
368331,
},
["Anduin Achievement Spawn Cosmetics"] = {
368333,
},
["Schmerzhafte Erinnerung"] = {
368335,
},
["[DNT] Wombat Enhancement"] = {
368336,
},
["[DNT] Snail Enhancement"] = {
368337,
},
["[DNT] Elemental Enhancement"] = {
368338,
},
["[DNT] Spider Enhancement"] = {
368339,
},
["Von Gespinst umschlungen"] = {
368340,
},
["Geomentarnachwachsen"] = {
368342,
},
["Gefahren aufspüren"] = {
368344,
368345,
},
["Omegaglyphen"] = {
368346,
},
["Omegaglyphe"] = {
368347,
368348,
368349,
368352,
368353,
368354,
368358,
},
["Omegadetonation"] = {
368355,
368357,
368359,
368360,
},
["Set Floor Layout Open"] = {
368367,
},
["[DNT] Inside Decloaker Area"] = {
368369,
},
["[DNT] Grunt Glitch"] = {
368372,
},
["Einhüllender Hunger"] = {
368373,
},
["Elementerfüllt"] = {
368380,
400655,
400656,
},
["[DNT] Ability 00 - Periodic"] = {
368382,
373142,
375432,
375537,
377784,
378045,
378135,
378931,
},
["P2-Gesundheitsauslöser abbrechen"] = {
368384,
},
["P3-Gesundheitsauslöser abbrechen"] = {
368385,
},
["Quellenritualbeginn"] = {
368390,
},
["Quellenritualende"] = {
368391,
},
["Durchbohrende Stöße"] = {
368402,
},
["[DND] Spawn Visual State 00"] = {
368404,
373134,
374962,
375498,
},
["Letzte Augenblicke"] = {
368410,
},
["Honigwurf"] = {
368411,
},
["Fleischwurf"] = {
368414,
384415,
384416,
},
["Stoffwurf"] = {
368417,
},
["[DNT] Proc On Combat"] = {
368419,
373136,
374981,
375534,
377775,
378044,
378133,
378930,
},
["Protofleischwurf"] = {
368421,
},
["Kuchenwurf"] = {
368422,
},
["Melonenwurf"] = {
368425,
},
["[DND] Area Trigger Visual"] = {
368426,
373132,
373890,
},
["[DNT] Turn Valve Sound"] = {
368427,
},
["Ressourcen wiederherstellen"] = {
368436,
368438,
},
["Kosmische Gezeiten"] = {
368440,
368446,
368447,
368448,
368449,
},
["Rituelle Infusion"] = {
368442,
},
["Wächterbollwerk"] = {
368457,
368458,
},
["Wächterangriff"] = {
368459,
},
["Q4 Start RP Conversation [DNT]"] = {
368479,
},
["[DNT] Proc On Death"] = {
368480,
373175,
374977,
375524,
377777,
378050,
378138,
378936,
},
["Kosmetisch - Kanalisierung"] = {
368481,
},
["[DNT] Proc On Death Effect"] = {
368482,
373176,
374983,
375527,
376416,
376423,
376424,
376425,
377792,
378052,
378140,
378942,
},
["Jaina zerstört die Vorhut"] = {
368490,
},
["Einlagern"] = {
368498,
},
["Raptoraruf"] = {
368502,
368504,
},
["Monarch beschwört Reitschleim"] = {
368975,
},
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["Wut des Ersten"] = {
368511,
},
["Stachelwirbel"] = {
368522,
},
["Arbeiterinnen rufen"] = {
368528,
},
["Thrall zerstört die Vorhut"] = {
368533,
},
["Sylvanas zerstört die Vorhut"] = {
368534,
},
["Uther zerstört die Vorhut"] = {
368536,
},
["Bolvar zerstört die Vorhut"] = {
368538,
},
["Reitschleim entlassen"] = {
368554,
},
["[DNT] Unleashed"] = {
368555,
},
["Generic RP Spell"] = {
368556,
368762,
369082,
369083,
369095,
369096,
369206,
369209,
369211,
369213,
369246,
369249,
369250,
369251,
369311,
369312,
369447,
369450,
369676,
369678,
369692,
},
["Chiffre gewähren"] = {
368557,
368558,
},
["Dunkles Bombardement"] = {
368568,
},
["Spielercharakter und Monarchen auf Fahrzeug platzieren"] = {
368571,
},
["Verschlingende Helix"] = {
368572,
368608,
368617,
},
["[DNT] Complete Teleport"] = {
368574,
},
["Generic Trash Ability"] = {
368576,
},
["[DNT] Changed Color"] = {
368577,
368578,
368579,
},
["Reitschleimquest aufgeben"] = {
368581,
},
["Duft der Seelen"] = {
368585,
368725,
},
["[DNT] Kick Ready"] = {
368586,
368594,
},
["Tollwütiger Verschlingerbiss"] = {
368587,
},
["[DNT] Hold Tight Ready"] = {
368595,
},
["[DNT] Command Ready"] = {
368596,
},
["[DNT] Pull the Reins Ready"] = {
368597,
},
["[DNT] Reins Ready"] = {
368598,
},
["Schlundgebundener Unterbrecher"] = {
368600,
},
["Huschender Knabberer"] = {
368602,
},
["[DNT] Side 10 - Matriarch Lure Convo Over"] = {
368603,
},
["Mittlere Säurepfütze"] = {
368604,
},
["Schwere Säurepfütze"] = {
368605,
},
["[DNT] Side 10 - Abandon Event"] = {
368609,
},
["Owen Debug"] = {
368611,
},
["[DND] Ride Vehicle Immunities"] = {
368618,
},
["Anmut der Ersten"] = {
368622,
},
["[DNT] Kill Credit: Incense Placed"] = {
368625,
},
["[DNT] Tracking Aura"] = {
368629,
374423,
},
["[DNT] Burning Incense"] = {
368630,
},
["Schockerscheinung"] = {
368631,
},
["Die erste Rune"] = {
368635,
},
["Die zweite Rune"] = {
368636,
},
["Die dritte Rune"] = {
368637,
},
["Die vierte Rune"] = {
368638,
368639,
},
["Die letzte Rune"] = {
368641,
368642,
},
["Gnollmonarchen zum Abgeben schicken"] = {
368680,
},
["Ephemera"] = {
368682,
368683,
369502,
},
["Gabe des göttlichen Befehls"] = {
369185,
},
["Gabe der geernteten Hoffnung"] = {
368695,
368701,
},
["Gabe des sicheren Siegs"] = {
369186,
369187,
369188,
},
["Gabe des Untergangs"] = {
369196,
},
["[DNT] Cover Events"] = {
368719,
1293821,
1298529,
1302349,
1312660,
},
["[DNT] Loot Yugosa's Horn Signet"] = {
368721,
},
["[DNT] Congress Begun"] = {
368728,
},
["[DNT] Cancel Congress"] = {
368729,
369494,
},
["[DNT] Congress Continued"] = {
368733,
},
["Brodelnder Zorn"] = {
1270547,
},
["Harmonische Ausrichtung"] = {
368738,
},
["Melodische Ausrichtung"] = {
368740,
},
["Eindämmungsbehältnis"] = {
368749,
368870,
},
["Cornered Credit"] = {
368761,
},
["[DNT] Quest Started"] = {
368769,
368770,
422462,
},
["[DNT] Cancel All Summons"] = {
368773,
407545,
},
["OMS [DNT]"] = {
368778,
},
["Nichtantritt"] = {
368798,
462609,
1311694,
},
["[DNT] Block Test Phys/Melee"] = {
368799,
},
["Speakeasy Exclusion Aura"] = {
368803,
},
["Cancel Summon: Magical Runestag Construct (taxi)"] = {
368805,
},
["[DNT] Clear Auras on Transition"] = {
368817,
},
["Kollabierendes Partikel"] = {
368818,
368819,
},
["Mailroom / Market RP Visibility Aura [DNT]"] = {
368825,
},
["[DNT] DC Formed"] = {
368829,
369243,
369244,
},
["Schwere Flügelschläge"] = {
368838,
},
["Rast"] = {
368841,
},
["Befreiungsprotokoll"] = {
368846,
},
["Waffe, kosmetisch"] = {
368851,
},
["Ping Children"] = {
368852,
},
["Dialogue - Decay Warning"] = {
368862,
},
["[DNT] Shield of Faith"] = {
368864,
},
["[DNT] Cancel Choking Gas"] = {
368869,
},
["Reine Probe sammeln"] = {
368874,
368875,
},
["[DNT] Periodic Drop"] = {
368888,
},
["Hüllentransformation"] = {
368895,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["[DNT] On Final Boss"] = {
368902,
},
["Stampferladung"] = {
368906,
},
["[DNT] Tuskarr Wear Glasses"] = {
368916,
},
["Set Floor Layout P2 [DNT]"] = {
368919,
},
["Altered Form [DNT]"] = {
368922,
},
["Opening Trapdoor Warning [DNT]"] = {
368923,
},
["Boss Despawn Aura [DNT]"] = {
368926,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath"] = {
368927,
},
["Schattenfeuersbrunst"] = {
368930,
368931,
},
["Gnollhinterhaltseffekt"] = {
368935,
},
["Energetisierung durch 'Endloser Runenwalzer'"] = {
368938,
},
["Das Siegel brechen"] = {
368944,
368945,
368946,
368947,
368949,
},
["[DNT] Pickup Area Trigger"] = {
368953,
},
["Erdbrecherladung"] = {
368955,
},
["Unstete Ladungen"] = {
368957,
},
["Ladungsdetonation"] = {
370131,
},
["Ladungskontakt"] = {
368961,
},
["Allgemeine Fahrzeugaura, Sitzplatz 1"] = {
368971,
},
["Monarch sitzt auf"] = {
368974,
},
["Willensstärke abbrechen"] = {
368978,
},
["Spielercharakter zwingen, das Fahrzeug zu verlassen"] = {
368979,
},
["Anduins Fortschrittsaura"] = {
368992,
},
["Anduins Fortschrittsauslöser"] = {
368993,
},
["Steuerung"] = {
368997,
368998,
370238,
372551,
372763,
372764,
373019,
373021,
1215880,
1255297,
},
["Ayasanth beschwören"] = {
369007,
},
["Alluss beschwören"] = {
369009,
369010,
},
["Fisch gesammelt"] = {
369014,
},
["Festmahl beiwohnen"] = {
369015,
},
["[DNT] Splash"] = {
369021,
369023,
369024,
375860,
392952,
},
["Hitzemotor"] = {
369026,
},
["[DNT] Absorb"] = {
369030,
},
["Geheiligte Barriere"] = {
369031,
},
["Mahlzeit der Tuskarr"] = {
369032,
},
["Seitenboss"] = {
369037,
},
["[TBD] Shield Removal"] = {
369040,
},
["[DNT] Ping Alluss"] = {
369047,
369126,
},
["Sucherflamme"] = {
369048,
369049,
369053,
},
["Stein schleudern"] = {
369055,
394948,
},
["Sengender Knall"] = {
369061,
369062,
},
["Dialogue - Decay Okay Now"] = {
369065,
},
["[DNT] Despawn Walk of Faith"] = {
369085,
},
["[DNT] Walk of Faith"] = {
369086,
369469,
},
["[DNT] Collect Pure Sample"] = {
369092,
},
["Set Health (Random 40%-60%)"] = {
369109,
},
["Fledermausreiter rufen"] = {
369111,
369112,
},
["[DNT] Called"] = {
369113,
},
["Kosmetisch - Ziel"] = {
369127,
},
["Winde des Schicksals"] = {
369130,
369139,
369155,
},
["Aura Test [DNT]"] = {
369136,
},
["Convo Starter [DNT]"] = {
373622,
},
["Irdenes Bollwerk"] = {
407097,
407098,
},
["Geheimnisvolle Stimme"] = {
369152,
369153,
369154,
},
["Getränk"] = {
1291951,
1291952,
1291953,
1291954,
1291955,
1300125,
},
["[DNT] Final"] = {
369172,
},
["[DNT] Teleport Check"] = {
369173,
375100,
417265,
434234,
437209,
457449,
1231794,
1282068,
},
["[DNT] Flight Over"] = {
369174,
375219,
},
["Hüter verwandeln"] = {
369179,
},
["Debug banner"] = {
369192,
},
["Dragonflight (Temp)"] = {
369195,
},
["Zeitteleport in die Zukunft der Primalisten"] = {
369203,
},
["Planetenknackerstrahl"] = {
369208,
369210,
370132,
},
["Azeroth Starter Aura (DNT)"] = {
369231,
},
["Demoralisierendes Heulen"] = {
369232,
369750,
},
["Rain - Light"] = {
369237,
},
["Todeswut"] = {
369241,
},
["Broker City Intro RP Conversation [DNT]"] = {
369252,
},
["Belagerungsarmbrustschütze"] = {
369257,
369261,
369265,
369267,
369269,
},
["Besudeltes Relikt"] = {
369258,
},
["Armbrustmunition tragen"] = {
369262,
409375,
},
["Renown Level Up"] = {
369270,
},
["Anlegen der Gnolllanze erzwingen"] = {
369274,
},
["[TEST] Summon Test Vehicle Pt. 1"] = {
369275,
},
["[TEST] Summon Test Vehicle Pt. 2"] = {
369276,
},
["Essenz des Erwachens"] = {
369302,
},
["Wicked Star"] = {
369280,
},
["[DNT] Bronze Dragon Return Home START Aura"] = {
369281,
},
["Summon Bronze Dragon Spell U.I."] = {
369283,
},
["Bronzedrachen beschwören, zurücksetzen"] = {
369284,
},
["Bronze Dragon End Aura - Return Home START Aura"] = {
369290,
},
["Gnollhinterhalt, Teil 2"] = {
369295,
},
["Obsidianschemenschwinge"] = {
369296,
},
["Reitet auf mir"] = {
369313,
369314,
},
["Anduin Progression Aura"] = {
369317,
369885,
},
["Summon Bronze Dragon, Reset Auras"] = {
369319,
},
["Schaf klonen"] = {
369320,
382471,
},
["Obsidianflamme"] = {
369332,
},
["Schafabgrenzung"] = {
369333,
383172,
},
["Anims: MountFlight Anims = Run"] = {
369334,
},
["Zerklüftendes Schmettern"] = {
369335,
388310,
392364,
392365,
1259111,
1259112,
1259115,
},
["Zeitsicherheitsblase"] = {
369342,
},
["Größtenteils eingefroren"] = {
369343,
},
["Ping Sheep for Finish"] = {
369344,
},
["[DNT] Temporal Destabilizing Beam"] = {
369345,
383521,
},
["Fass beschwören und aufrechterhalten"] = {
369355,
},
["Fass freigeben"] = {
369356,
},
["[DNT] Ghostly Effect"] = {
369357,
},
["Guten Jungen beschwören"] = {
369360,
373763,
},
["Zeitziehen abgeschlossen"] = {
369361,
373315,
},
["Aus Zeitblase ziehen"] = {
369362,
},
["Urzeitlicher Blitz"] = {
1218118,
},
["In Stein gefangen"] = {
369366,
441779,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["Zeitblase verlassen"] = {
369369,
},
["Anhaltender Schleier des Verbannten"] = {
369380,
},
["JAG Test Spell"] = {
369384,
},
["Channel: Work With Hammer [DNT]"] = {
369391,
376714,
},
["Winde von Ohn'ahra"] = {
369392,
1215021,
},
["Orkaninkarnation"] = {
369394,
},
["Channel: Lava Ball (With Pool) [DNT]"] = {
369395,
},
["Irdener Schutz"] = {
375273,
375276,
},
["Last der Verantwortung"] = {
369402,
},
["Schatzkarte: Ebenen von Ohn'ahra"] = {
379035,
},
["[DNT] LOS Plane"] = {
369413,
},
["Jägerhort"] = {
369414,
},
["Zeitverlangsamungskristalle"] = {
369436,
},
["Kampfverbunden"] = {
369452,
369453,
369454,
},
["Low Health Warning for Living Flame [DNT]"] = {
369460,
369461,
},
["[DNT] Water Spout"] = {
369462,
1213440,
},
["[DNT] Kill Credit - Tart Purchased"] = {
369467,
},
["[DNT] Conversation Start Spell"] = {
369468,
1293594,
1293666,
1293667,
1293668,
1293669,
},
["Erde formen"] = {
369470,
369471,
},
["[DNT] Display Aura Spell - Wish Luck"] = {
369472,
},
["List des Gerölls"] = {
369473,
},
["[DNT] Non Display Aura Spell"] = {
369474,
},
["[DNT] Combo Spell - Kill Credit Sootscale + Talk to Nora"] = {
369475,
},
["Andante Taxi, Reset"] = {
369479,
},
["Andante Taxi, Reset - No Teleport"] = {
369482,
},
["[DNT] Left Walk of Faith"] = {
369485,
},
["Gegenritual, Stufendesintegration"] = {
369486,
},
["Drachen desintegrieren"] = {
369487,
},
["Summon Andante Taxi Pt. 2"] = {
369489,
},
["Summon Andante Taxi Pt. 1"] = {
369490,
},
["Absitzen und alle Gestaltwandlungen abbrechen"] = {
369493,
1246763,
1271314,
},
["Feueratemsinfusion"] = {
369495,
},
["Schwarzschuppen"] = {
369498,
},
["Cosmetic - Chef's Hat visual for Tuskarr"] = {
369507,
},
["Rettungsfallschirm des Kletterers"] = {
369509,
},
["Channel: Wind to Target [DNT]"] = {
369510,
374236,
374239,
374307,
385946,
426126,
},
["Karawanengesundheit"] = {
369513,
369522,
},
["Schwarzdrachen beschwören"] = {
369515,
369669,
},
["Runenkontrolle"] = {
369517,
369518,
},
["Lavarüstung"] = {
369523,
},
["Zuschnappen lassen"] = {
369524,
},
["Climber's Emergency Parachute [DNT]"] = {
369527,
},
["Transferieren"] = {
369539,
397846,
},
["Energy Form"] = {
369540,
},
["[DNT] Totem Visuals"] = {
369542,
},
["Magie modifizieren"] = {
369545,
},
["Sparring Aura: Attack1H/CombatAbility1HBig01 [DNT]"] = {
369547,
},
["Kochmütze hinzufügen"] = {
369551,
},
["Schwarzkrallenmarkierung"] = {
369552,
369553,
369559,
},
["Sparring Aura: Attack1H [DNT]"] = {
369555,
369588,
1242739,
},
["Spottszene mit Kurog Grimmtotem"] = {
369556,
},
["Schwarzkrallenassassine"] = {
369557,
},
["Cancel Beckon Trigger Conversation"] = {
369558,
},
["Conversation Aura: Talk/Question/Flex/Salute [DNT]"] = {
369560,
},
["Ritual im Sturmrisskrater sehen"] = {
369561,
},
["CombatAbility1HBig01>CombatWound [DNT]"] = {
369562,
},
["Talk>Talk [DNT]"] = {
369566,
370694,
392943,
396217,
434092,
449083,
1236769,
},
["Summon Andante Flying Vehicle Pt. 2"] = {
369567,
},
["Summon Andante Flying Vehicle Pt. 1"] = {
369568,
},
["Andante Flying Vehicle, Reset"] = {
369569,
},
["Andante Flying Vehicle, Reset - No Teleport"] = {
369570,
},
["Schwerer Pfeil"] = {
369572,
369573,
369582,
455242,
},
["Bereit zum Werfen"] = {
369578,
369836,
},
["Summon Temporal Mote Pt 2"] = {
369579,
},
["Summon Temporal Mote Pt 1"] = {
369580,
},
["Question>Yes [DNT]"] = {
369583,
434098,
457707,
},
["Question>No [DNT]"] = {
369584,
434101,
457710,
},
["Flex>Cheer [DNT]"] = {
369585,
},
["Salute>Salute [DNT]"] = {
369586,
},
["Roar>Applaud [DNT]"] = {
369587,
},
["Attack2H>CombatWound"] = {
369589,
},
["Sparring Aura: Attack2H [DNT]"] = {
369590,
},
["Summon Giant Temporal Mote Pt 2"] = {
369591,
},
["Summon Giant Temporal Mote Pt 1"] = {
369592,
},
["[DNT] Tuskarr Kid Fishing"] = {
369593,
},
["Conversation Aura: Talk/Point/Roar/Salute/Cheer [DNT]"] = {
369596,
},
["Verteidigendes Bollwerk"] = {
369597,
369601,
369603,
},
["Roar>Roar [DNT]"] = {
369598,
449085,
},
["Point>Talk [DNT]"] = {
369599,
434095,
449086,
},
["Cheer>Cheer [DNT]"] = {
369600,
434102,
},
["[DNT] Murloc Time Mote Ping"] = {
369604,
},
["Conversation Aura: Talk/Point/Question/Showoff(FIRE) [DNT]"] = {
369612,
},
["Showoff(Fire)>Applaud [DNT]"] = {
369613,
1300545,
},
["Totem des Bebens"] = {
369615,
369618,
369700,
382302,
382306,
},
["BVID"] = {
369616,
},
["Große Zeitexplosion"] = {
369621,
},
["Giant Temporal Mote Loot"] = {
369624,
},
["Talk>Talk (Nearest Friendly Humanoid) [DNT]"] = {
369627,
},
["Verwundete Wache"] = {
369629,
},
["Channel: Show-Off (Air) [DNT]"] = {
369633,
},
["Channel: Show-Off (Ice) [DNT]"] = {
369635,
},
["Showoff(Air)>Applaud [DNT]"] = {
369636,
},
["Conversation Aura: Talk/Point/Question/Showoff(AIR) [DNT]"] = {
369637,
},
["Showoff(Earth)>Applaud [DNT]"] = {
369638,
},
["Conversation Aura: Talk/Point/Question/Showoff(EARTH) [DNT]"] = {
369639,
385957,
},
["Showoff(Ice)>Applaud [DNT]"] = {
369640,
},
["Conversation Aura: Talk/Point/Question/Showoff(ICE) [DNT]"] = {
369641,
},
["Showoff(Lava)>Applaud [DNT]"] = {
369642,
},
["Conversation Aura: Talk/Point/Question/Showoff(LAVA) [DNT]"] = {
369643,
},
["Showoff(Lightning)>Applaud [DNT]"] = {
369644,
},
["Conversation Aura: Talk/Point/Question/Showoff(STORM) [DNT]"] = {
369645,
},
["Showoff(Water)>Applaud [DNT]"] = {
369646,
},
["Conversation Aura: Talk/Point/Question/Showoff(WATER) [DNT]"] = {
369647,
},
["Abprallender Schild"] = {
369677,
},
["Geschmolzene Spur"] = {
369685,
369688,
369710,
385261,
400957,
400958,
456626,
458790,
},
["Channel: Hold Oar [DNT]"] = {
369689,
},
["[DNT] Jormungar carrying Beaver"] = {
369693,
},
["[DNT] Ping Prey"] = {
369698,
},
["[DNT] Ride Jormungar"] = {
369699,
},
["Schaffurcht"] = {
369701,
369702,
370096,
},
["Question>Exclamation [DNT]"] = {
457712,
},
["Talk>Exclamation [DNT]"] = {
457713,
},
["Conversation Aura: Talk/Question/Exclamation [DNT]"] = {
369706,
457704,
},
["Arcane Image: Furbolg [DNT]"] = {
369711,
},
["[DNT] Jormungar Eating"] = {
369718,
},
["Vorspulen"] = {
369720,
375521,
409039,
409040,
409837,
435474,
},
["Zaras lebende Flamme"] = {
369721,
},
["Chronokristallextrahierung"] = {
369722,
},
["Read Floating Reliquary Book [DNT]"] = {
369726,
},
["Dracthyr-Einloggen"] = {
369728,
},
["Dracthyr-Einloggen: Unsichtbarkeit"] = {
369729,
},
["Derwischian aufrechterhalten"] = {
369731,
},
["Generic Ping 01"] = {
369732,
},
["Maintain Dervishian Clean Up"] = {
369734,
},
["Objekt aktivieren - Öffnen"] = {
369739,
},
["Objekt aktivieren - Schließen"] = {
369741,
},
["Awaken, Dracthyr OnQuestAbandon"] = {
369744,
},
["Augen schützen"] = {
369745,
370622,
},
["Erneute Stasisinfusion"] = {
369752,
369800,
},
["Kristall platzieren"] = {
369755,
369798,
371553,
1216952,
},
["Teleport to Docks (2s Delay) [DNT]"] = {
369757,
385033,
385649,
386085,
386503,
387209,
387419,
407765,
420682,
421181,
447159,
449633,
449635,
465550,
465553,
1249977,
1290056,
},
["The War Creche - Upper Floor"] = {
369772,
},
["Kriegsgesang"] = {
369780,
},
["[DNT] Laura Training Timeline"] = {
369778,
},
["Obsidianschmiede"] = {
371235,
},
["Obsidianschwurstein"] = {
370043,
378834,
},
["Ping - Boss Victims"] = {
369793,
369795,
},
["Vorräte plündern"] = {
369796,
372166,
},
["Stasisverlust"] = {
369801,
},
["Channel: Arcane (MagReadySpellCast) [DNT]"] = {
369812,
},
["Vielseitiges Langnetz"] = {
369816,
},
["Warnung: Gleiten"] = {
369820,
},
["Steinlingschwarm beschwören"] = {
369829,
},
["Von Schwarzdrachen getragen"] = {
369832,
369833,
369837,
376334,
376335,
},
["Channel: Frost [DNT]"] = {
369834,
},
["Vorräte zurückbringen"] = {
369838,
},
["Channel: Frost to Target [DNT]"] = {
369839,
},
["Channel: Frost from Target [DNT]"] = {
369840,
},
["Lost Soul Tracker [DNT]"] = {
369843,
},
["Die Flammen nähren"] = {
369846,
405874,
},
["Feueratem abgeschlossen"] = {
369847,
},
["Channel: Scroll Ritual (Frost) [DNT]"] = {
369850,
},
["Heiler gesucht"] = {
369851,
},
["PvP-Rauferei-Quest"] = {
369856,
369857,
},
["Channel: Blizzard [DNT]"] = {
369858,
},
["Donnerpaket"] = {
369859,
},
["Drachenbootüberfall!"] = {
369861,
375076,
375092,
375208,
375313,
375322,
375887,
375924,
396216,
},
["Angry Outburst - anim kit [DNT]"] = {
369862,
},
["Mount Speed Mod: Epic Ground/Underwater Mount"] = {
369869,
},
["Befouled Barrier Success [DNT]"] = {
369871,
},
["Mount Speed Mod: Standard Ground/Underwater Mount"] = {
369872,
},
["Stoßzahnausleger tragen"] = {
369874,
},
["Koordinierter Stoß"] = {
369875,
},
["Shiverweb Queen Death [DNT]"] = {
369886,
},
["[DNT] Tusk Outriggers on Ground"] = {
369888,
},
["Sichtbarkeit 1"] = {
369895,
},
["Anbringen"] = {
369899,
369915,
},
["Lavafalle"] = {
369946,
},
["Portal: Silbermond"] = {
438381,
1224058,
},
["[DNT] Placed Tusk Outriggers"] = {
369905,
},
["Kraftnexus"] = {
369908,
},
["Natürliche Konvergenz"] = {
369913,
},
["[DNT] Open Dog Cage"] = {
369918,
},
["\"Erwacht, Dracthyr\" starten"] = {
369919,
},
["Beschleunigtes Wachstum"] = {
369920,
},
["Grungir Escapes [DNT]"] = {
369926,
},
["Einstürzender Felsbrocken"] = {
369927,
400303,
401005,
1295202,
1298313,
},
["[DNT] Cypher Guardian Send Event Despawn Wall"] = {
369929,
369934,
},
["[DNT] Cypher Guardian Ensure Cyphers Exist"] = {
369930,
369933,
},
["Exposed Core"] = {
369931,
},
["[DNT] Have Goop"] = {
369937,
369940,
},
["Überwuchertes Stampfen"] = {
369951,
},
["Visual Cleanup"] = {
369952,
419558,
},
["[DNT] Ghostly Awakening"] = {
369955,
},
["Halsband zurückholen"] = {
369967,
370760,
},
["Im Rennen"] = {
369968,
},
["Cosmetic - Reciting a Spell - Arcane"] = {
369969,
},
["[DND] No Costume"] = {
369970,
},
["Rune of Compulsion [DNT]"] = {
369975,
369976,
369979,
370535,
},
["Zwergenwut"] = {
369993,
369994,
369995,
375069,
381962,
},
["Rennen vorbei"] = {
369996,
370253,
370254,
370255,
370713,
371205,
371590,
},
["Kohle werfen"] = {
1257945,
1257946,
1282650,
1282651,
},
["Begleiter der Shikaar"] = {
370006,
},
["Rennen zurücksetzen"] = {
471915,
},
["Al'dalils Gunst"] = {
370015,
370016,
},
["Lapisagos getötet"] = {
370020,
370022,
},
["[DNT] Ancestor RP Kill Credit"] = {
370029,
},
["Kreischerschwarmtoxin"] = {
370035,
},
["Bücherstapel tragen"] = {
370041,
1271439,
},
["Lapisagos-Intro"] = {
370046,
370064,
},
["Stun"] = {
370052,
},
["[DNT] FF3300 Part - Bolts"] = {
370061,
},
["Aura: Carried by Proto-Whelps [DNT]"] = {
370063,
},
["[DNT] Challenge Blacktalon"] = {
370065,
},
["Lost Soul Grace Period Aura [DNT]"] = {
370068,
},
["\"Lapisagoz\" OnAbandon"] = {
370069,
},
["Lapisagoz Dead Phase"] = {
370070,
},
["Ballsportler"] = {
370095,
},
["Anker neu positionieren"] = {
370103,
370107,
},
["Kodethi beschwören"] = {
370111,
},
["Kodethi aufrechterhalten"] = {
370112,
},
["[DNT] Summon Ice Spiders!"] = {
370119,
},
["[DND] JZB Aura Cancel Test"] = {
370120,
},
["[DNT] Screechflight Harpy Egg Carry (With Hands)"] = {
370123,
},
["Remove Stick"] = {
370125,
},
["Alexstrasza"] = {
370126,
},
["[DNT] Red Fur Backpack"] = {
370127,
},
["Bleicher Schild"] = {
370136,
},
["Windbeschuss"] = {
370140,
391299,
391300,
391301,
},
["Federn ausrupfen"] = {
388594,
},
["Uralter Stein"] = {
370152,
},
["Dampfspucker beschwören"] = {
370155,
},
["[DND] Refresh Max Energy"] = {
370157,
},
["Anduin Cleanup [DNT]"] = {
370158,
},
["Cancel Blasphemy [DNT]"] = {
370161,
},
["[DNT] Spirit of Water"] = {
370163,
},
["[DNT] Wind Spirit Visual"] = {
370164,
},
["\"Ei\" werfen"] = {
370167,
},
["[DNT] Screechflight Saucier - Send Event"] = {
370174,
},
["[DNT] Ruriq carrying Blessing"] = {
370177,
},
["[DNT] Toss the Egg - Aura"] = {
370178,
},
["[DNT] Summon Gorloc Historian"] = {
370184,
},
["Column Collision (DNT)"] = {
370186,
},
["Retreat to Mid"] = {
370193,
},
["[DNT] Death Rage"] = {
370194,
},
["[DNT] Throw Screechflight Necklace"] = {
370196,
},
["[DNT] Kill Credit - Screechflight Pendant Active"] = {
370197,
},
["Windwelle"] = {
370198,
},
["[DNT] Re-Cast On Player - Screechflight Cursewive Disguise"] = {
370203,
},
["Knochen platzieren"] = {
370206,
370227,
374798,
},
["[DNT] Cancel Client Scene"] = {
370215,
377818,
377855,
377976,
},
["Combat Detector{DNT}"] = {
370220,
370221,
},
["Cosmetic Race Flag Overhead"] = {
370243,
370394,
},
["Missglückter Trank"] = {
370245,
370365,
371207,
371216,
371222,
},
["RP Scene 0001 Convo"] = {
370258,
471741,
471750,
},
["Ping - Comment"] = {
370261,
375278,
},
["Brauche Heilung"] = {
370264,
370265,
},
["Sindragosa Appears Cosmetic"] = {
370267,
},
["[DND] Cancel Zoom"] = {
370280,
},
["DND Aura Test"] = {
370284,
},
["[DNT] Screechflight Harpy Egg Carry (With Feet)"] = {
370285,
},
["Kill Credit + Conversation Test"] = {
370286,
},
["Kreischerschwarmfessel"] = {
370302,
},
["Kollabierende Armee"] = {
370305,
370328,
370416,
370461,
370502,
386247,
386248,
386266,
},
["Flammenarmee"] = {
370307,
},
["[DNT] Death Prevention"] = {
370313,
},
["[RTC] Flashes"] = {
370314,
370315,
370317,
},
["Training Conversation"] = {
370316,
},
["[DNT]Gazebo Junk Spell Visual Effect"] = {
370319,
},
["Vexagos' besserer Übungszauber"] = {
370321,
},
["Fire Breath Training Phase"] = {
370323,
},
["Fürst Blattingtons Unterstützung"] = {
370324,
},
["Vexagos' supergeheimer Zauber"] = {
370325,
},
["Murloctanz"] = {
370327,
},
["Drachenschuppenexpedition"] = {
370340,
},
["Glutthal trifft ein"] = {
370345,
370350,
},
["[DNT] Screechflight Butcher Swing"] = {
370351,
},
["Rune of Compulsion Lockout{DNT}"] = {
370358,
},
["Smaragdgrüner Traum"] = {
370368,
371268,
371269,
373032,
375232,
},
["[DNT] Cancel Emerald Dream"] = {
370369,
371271,
375601,
},
["Cosmetic - Guard Torch Aura"] = {
370373,
},
["Beruhigender Trank"] = {
370374,
370405,
371247,
371248,
371249,
},
["[DNT] Hold Tuskarr Child"] = {
370379,
},
["Most NPCs Dead - Give Kill Credit"] = {
370381,
},
["Packender Sturzflug"] = {
370388,
383870,
},
["Line Spacer"] = {
370392,
},
["Stille Wache abspielen"] = {
370393,
},
["Anmeldung zum Rennen"] = {
370396,
372229,
386210,
386327,
},
["Rennleiter"] = {
370398,
372243,
386207,
386330,
},
["Tückischer Sternenschutz"] = {
370400,
},
["Khadgar transformieren"] = {
370401,
},
["[DNT] Start"] = {
370402,
374102,
374165,
375025,
375598,
400220,
407338,
413817,
414081,
414083,
414085,
414088,
416803,
416805,
418105,
422828,
424864,
},
["[DNT] Play"] = {
370403,
383478,
456451,
456452,
456580,
456581,
457882,
463599,
1215212,
1215847,
1215931,
1223328,
1225462,
1233278,
1241923,
1241924,
1266736,
1271954,
1271957,
1271962,
},
["Blasphemy Grace Period Aura [DNT]"] = {
370407,
},
["Channel: Hold Camera [DNT]"] = {
370411,
},
["Channel: Hold Camera (Track Target)  [DNT]"] = {
370413,
400339,
412877,
},
["Geschwindigkeit festlegen"] = {
370414,
},
["[DNT] Kill Credit: Cast a Spell"] = {
370422,
},
["Ihr habt den Hund gestreichelt"] = {
370428,
},
["RP-Sprechblase über Jaina"] = {
370429,
},
["Ellas Streichelzähler"] = {
370430,
},
["Collapsing Army Trigger"] = {
370432,
397578,
},
["Startet"] = {
370441,
},
["Sagt etwas!"] = {
370442,
},
["Aura of Training"] = {
370447,
},
["Aura of Aura Invisibility"] = {
370449,
},
["[DNT] Kill Credit: Cast a Spell and Conversation"] = {
370450,
},
["Phiole der aufgeladenen Isolation"] = {
371385,
},
["Säule"] = {
370470,
371053,
371154,
},
["Schatz ausgraben"] = {
370471,
},
["Magisches Schlossknacken"] = {
370474,
},
["[DNT] Bluefeather Egg Vehicle, Reset"] = {
370484,
},
["[DNT] Enormous Bluefeather \"Egg\", Spawn Vehicle"] = {
370485,
},
["[DNT] Enormous Bluefeather \"Egg\", Vehicle UI"] = {
370489,
},
["[DNT]Kill Credit Spell - Lord Basilton - Apply Aura"] = {
370491,
},
["Portal nach Valdrakken"] = {
370499,
393589,
393590,
429321,
},
["Ellam Ping"] = {
370500,
},
["[DNT] Killed by Frost"] = {
370503,
384070,
},
["Blasenhelm"] = {
370506,
},
["Sabellian"] = {
370509,
},
["Arkanes Schlossknacken"] = {
370542,
370680,
370681,
},
["[DNT]Remove Lord Basilton's Aura"] = {
370549,
},
["Zeitdruck"] = {
408783,
408784,
408787,
408795,
},
["Quest abgeben"] = {
370565,
},
["[DNT] Side 10 - Pt 4 - Ping Wave Controller"] = {
370566,
},
["Verstärkte Erde"] = {
370567,
},
["Lebendiger Erdschutz"] = {
370574,
},
["Elementarpräsenz"] = {
370584,
},
["Elunes Günstling"] = {
370586,
},
["Spawn Thorny Trapper"] = {
370587,
},
["Dornenfallensteller erscheinen lassen"] = {
370593,
370782,
371326,
},
["Tötungsreihenfolge"] = {
370597,
},
["[DNT] Guardians On Dummy Aura"] = {
370599,
},
["[DNT] Cancel Aura - Guardians On Dummy Aura"] = {
370600,
},
["Ei in Topf fallen lassen"] = {
370601,
},
["Channel: Carry Crate on Shoulder (Explorer 01/02) [DNT]"] = {
370606,
},
["Channel: Carry Barrel (Explorer 01) [DNT]"] = {
370611,
},
["Read Magical Tome(01) [DNT]"] = {
370614,
},
["Arcane Image Illusion Effect [DNT]"] = {
370617,
},
["Cancel Remorseless Winter [DNT]"] = {
370619,
},
["Position"] = {
370621,
},
["Elementarkohäsion"] = {
370623,
370624,
370625,
370629,
370632,
370643,
},
["Dornenbolzen"] = {
370635,
},
["Loderndes Brandmal"] = {
370658,
370659,
373053,
422589,
},
["Wutentbrannter Spiegel"] = {
370644,
},
["[DNT] Test Spell - Positioner Documentation"] = {
370651,
},
["Magical Excavation(01) [DNT]"] = {
370655,
},
["Schmutzausbruch"] = {
370664,
377493,
},
["Tränkekessel der Macht"] = {
371513,
371518,
371520,
},
["10.0 Alchemy Recipe Template (DNT)"] = {
370669,
},
["Aufräumaura"] = {
370670,
},
["Tränkekessel der ultimativen Macht"] = {
371588,
371608,
371613,
},
["Kessel der Pooka"] = {
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
},
["Start erzwingen"] = {
370688,
},
["Admin"] = {
370689,
},
["Nahrung der Matriarchin manipulieren"] = {
370691,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
370693,
},
["Bändigt einen Otter"] = {
370698,
},
["Question>Cry [DNT]"] = {
370699,
},
["Magical Showoff(01) [DNT]"] = {
370702,
},
["Weises Räucherwerk"] = {
371241,
},
["Herrliches Räucherwerk"] = {
371463,
371499,
},
["Feuriges Räucherwerk"] = {
371496,
},
["Glorreiche Einsicht"] = {
375166,
376699,
376700,
382381,
391202,
391781,
391782,
},
["Otter Ping Self"] = {
370736,
370737,
370769,
},
["Gezackter Stoß"] = {
370742,
441294,
},
["Gemischressourcen zurückgewinnen"] = {
370748,
},
["Sezieren..."] = {
370752,
372484,
},
["Whelp Cosmetic"] = {
370756,
},
["Channel: Green [DNT]"] = {
370758,
},
["[DNT] Release the Hounds Kill Credit"] = {
370762,
},
["Statische Ermächtigung"] = {
370772,
},
["Mobile Ermächtigung"] = {
370773,
},
["Channel: Wind [DNT]"] = {
370774,
},
["Wind Missile to Target [DNT]"] = {
370775,
},
["[DNT] Kill Credit - Side 10 - Spawn Matriarch"] = {
370776,
},
["[DNT] Kill Credit - Side 10 - Sauce Egg"] = {
370777,
},
["Channel: Wind Missile to Target [DNT]"] = {
370779,
},
["Phönixtreiber"] = {
370784,
},
["[DNT] Mirror Image Cast Visual"] = {
370786,
},
["Schimmernder Fokus"] = {
370792,
},
["[DNT] Apply Override Shimmering Focus"] = {
370793,
},
["[DNT] Toss the Egg - To Player"] = {
370795,
},
["[DNT] Chef Self Knockback"] = {
370797,
},
["Injured Cub - AIcast [DNT]"] = {
370799,
},
["Truhe plündern"] = {
370800,
370883,
},
["Griff stärken"] = {
370801,
},
["[DNT] Hold Logs"] = {
370802,
},
["Geschenk der Königin abspielen"] = {
370805,
},
["Talk>Laugh [DNT]"] = {
370824,
371814,
},
["Laugh>Laugh [DNT]"] = {
370825,
},
["Death Plane Safety Aura (DNT)"] = {
370826,
},
["Roar>Cower [DNT]"] = {
370827,
},
["Conversation Aura: Talk/Laugh/Roar/Cower [DNT]"] = {
370828,
},
["Packende Lohe"] = {
370837,
},
["Otter beschwören"] = {
370838,
},
["Machtzuwachs"] = {
370839,
},
["Empath"] = {
376138,
},
["Kosmetisch - Kiste tragen"] = {
370841,
},
["Dominanz des Spruchwirkers"] = {
370845,
},
["Dissecting Conversation [DNT]"] = {
370846,
},
["Cosmetic Death Animation (DNT) (OJF)"] = {
370847,
},
["Shiris Lieferung"] = {
370848,
},
["Cosmetic - Stun (2s)  No swirl above head"] = {
370849,
},
["Column Collision Ejector (DNT)"] = {
370850,
},
["Mats Test Open Object"] = {
370855,
},
["Mats Test Close Object"] = {
370856,
},
["Heartbeat Test For All Enemies Killed"] = {
370857,
},
["Otterbeschwörung abbrechen"] = {
370860,
},
["Arkansättigung"] = {
370861,
},
["[DNT] Gorloc Stolen Supplies - 1 box"] = {
370865,
},
["Spawn Chains [DNT]"] = {
370866,
},
["Irisieren"] = {
370867,
},
["RP Scene 0001 Transform"] = {
370875,
},
["Schlüssel verbrauchen"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["Glutlodern"] = {
370887,
},
["Zwillingswächter"] = {
370888,
370889,
},
["[DNT] Gorloc Stolen Supplies - 3 Boxes"] = {
370894,
374235,
},
["Vernarbte Lungen"] = {
370895,
},
["[DNT] Gorloc Stolen Supplies - Pick One"] = {
370899,
},
["[DNT] Empty Cast"] = {
370900,
},
["Cosmetic - Fish"] = {
370907,
370974,
},
["Grob gebundener Elementar entkommt"] = {
370918,
},
["[DNT] Abandon Quest - Destroy Item, Cancel Auras"] = {
370932,
},
["[DNT] Unused Tyrannikus Fight Animation"] = {
370945,
},
["Plant transform [DNT]"] = {
370959,
},
["[PH] Teleport to Seat of the Aspects"] = {
370972,
},
["Portal zum Azurblauen Gebirge"] = {
370975,
},
["Gnollverkleidung"] = {
370981,
371170,
371320,
},
["[DNT] Gorloc Shells - On Back"] = {
370983,
},
["Drachenrenngeschwindigkeit"] = {
370985,
370986,
370987,
370988,
370989,
370990,
371188,
371189,
371190,
371191,
371192,
371193,
},
["Dragonspawn Cast While Moving, Bronze [DNT]"] = {
370995,
},
["RONQ - Test - ScreenEffect"] = {
370996,
},
["Hit By Banana [DNT]"] = {
370997,
},
["Maddis Gewehr"] = {
371000,
},
["Kürzliche Katastrophe"] = {
433066,
},
["Angeln beginnen"] = {
371004,
},
["Fragmentierende Splitter"] = {
371005,
},
["Test Nova"] = {
371012,
},
["[DNT] Summon Gnoll Scent Cloud"] = {
371014,
},
["Imposante Präsenz"] = {
371016,
},
["Einbruch der Schatten"] = {
371023,
},
["Obsidianthron"] = {
371026,
376397,
},
["Smaragdblüteninfusion"] = {
371027,
},
["Kill Credit + Convo Start [DNT]"] = {
371030,
},
["Schrecken der Lüfte"] = {
371032,
},
["[DNT]Sand Pile Spell Effect"] = {
371035,
},
["Gerichtete Aggression"] = {
371038,
},
["Rankenziehen abgeschlossen"] = {
371040,
},
["Toxingegenmittel"] = {
375865,
400751,
},
["Eisspinne"] = {
371066,
},
["[DNT] Harleen Taxi, Reset"] = {
371067,
},
["[DNT] Summon Harleen's Taxi Pt. 1"] = {
371069,
371155,
},
["[DNT] Summon Harleen's Taxi Pt. 2"] = {
371071,
},
["Complete Rustpine Stage 2 Quests"] = {
371073,
},
["Hornsignet einsammeln"] = {
371074,
371089,
375867,
375869,
401002,
401021,
401064,
401066,
},
["Cave Exit Conversation"] = {
371080,
},
["Hohnzirpers Autogleiter"] = {
371083,
},
["Spawn Muck Elemental [DNT]"] = {
371086,
},
["Obsidianzitadelle"] = {
371094,
372607,
},
["[DNT] Harleen Taxi, Eject"] = {
371099,
},
["Ei in Eintopf tauchen"] = {
371111,
371284,
},
["[DNT] Pesca's Protection - Summon"] = {
371117,
},
["[DNT] Forcecast Summon 1"] = {
371118,
},
["Schild verfügbar"] = {
371126,
},
["Ranken beschwören"] = {
371129,
},
["Flag Tracking"] = {
371135,
371136,
371137,
371138,
401095,
404835,
404836,
455912,
456273,
456673,
456675,
456676,
457198,
457199,
457200,
457201,
457202,
457203,
457204,
457205,
457206,
457207,
457208,
457209,
457210,
457211,
457212,
457213,
457215,
457216,
457217,
457218,
457219,
457220,
457221,
457222,
457223,
457224,
457225,
457226,
457227,
457228,
457229,
457230,
457231,
457232,
457233,
457234,
457235,
457237,
457238,
457239,
457240,
457241,
457242,
457243,
457244,
457245,
457246,
457247,
457248,
457249,
457250,
457251,
457252,
457253,
457254,
457255,
473920,
473930,
473931,
473932,
},
["Kirin Tor verschwinden"] = {
371142,
},
["Whirling Updraft [DNT]"] = {
371143,
442491,
},
["Speer der Tuskarr"] = {
371144,
},
["Begin Rustpine Stage 2 Quests"] = {
371145,
},
["Vine Aura"] = {
371153,
},
["[DNT] Summon Harleen's Taxi Down Pt. 2 - Summon Taxi"] = {
371156,
},
["Tocken"] = {
371157,
},
["[DNT] Kill Credit 100yd"] = {
371162,
},
["Training - Kill Credit Spell"] = {
371165,
},
["Channel: Sleep Zzz (With Aggro Change) - Head (Scale 4,  Down 1)"] = {
371171,
},
["[DNT] Tseg's Tenacity - Summon"] = {
371174,
},
["[DNT] Ping Summon Dog"] = {
371175,
},
["[DNT] - Zephyr's Zeal - Summon"] = {
371177,
},
["Zephyrs Zorn"] = {
371178,
},
["Nebls Nähe"] = {
371179,
},
["[DNT] Fogl's Friendship - Summon"] = {
371180,
},
["[DNT] Elaichi's Exaltation - Summon"] = {
371181,
},
["Elaichis Elan"] = {
371182,
},
["Flamme des Kommandanten"] = {
371185,
},
["Whirling Updraft Visual [DNT]"] = {
371195,
},
["Irdene Säule verschwindet"] = {
371198,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["Rekonfigurationsemitter"] = {
372629,
},
["[DNT] Transfer"] = {
371227,
371229,
},
["Acht Beine des Zorns"] = {
371230,
372497,
374406,
},
["Präsenz des Räubers"] = {
371238,
381901,
412583,
},
["Furcht vor dem Räuber"] = {
371240,
381900,
412582,
},
["Klemmbrett"] = {
371242,
453737,
467400,
},
["Schafsbock rammen"] = {
371244,
},
["Tyler's Placeholder Aura (DNT)"] = {
371246,
},
["[DNT] Harpy - Side 10 - Abandon Spell"] = {
371252,
},
["[DNT] Glider Down - Aura"] = {
371256,
},
["Erneuernder Atem"] = {
371257,
},
["Corrupting Rage (OLD DNT)"] = {
371259,
},
["Mechanoiden Boss töten"] = {
371261,
},
["Start Training Conversation"] = {
371263,
},
["Cancel Aura, self [DNT]"] = {
371265,
},
["Crystal King (DND)"] = {
371266,
372574,
372589,
},
["Cast Training Aura"] = {
371267,
},
["Waren der Küstenzopfs"] = {
371281,
},
["Azure Archives Force Reaction (DNT)"] = {
371288,
380484,
},
["Plündern..."] = {
371292,
},
["Namensüberschreibung für repariertes Konstrukt"] = {
371293,
},
["Namensüberschreibung für befriedetes Konstrukt"] = {
371294,
},
["Toluijin beschwören"] = {
371295,
371296,
},
["Drakoniumnadelsatz"] = {
371302,
},
["Drakoniumkürschnermesser"] = {
371304,
},
["Training - Conversation Spell"] = {
371307,
},
["[DNT] Scarab Missile"] = {
371308,
},
["Drakoniumspitzhacke"] = {
371309,
},
["Ersteller, Rennüberprüfung"] = {
371310,
},
["[DNT] Scarab Missile 3"] = {
371311,
},
["Hook Despawn (DNT)"] = {
371316,
},
["Enigma Arena VO Cooldown Aura"] = {
371330,
},
["Drakoniumledermesser"] = {
371338,
},
["Training - Aura Spell"] = {
371342,
},
["Drakoniumsichel"] = {
371343,
},
["Drakoniumschmiedehammer"] = {
371344,
},
["Training - Not Displayed Aura Spell"] = {
371345,
},
["Training - Kill Credit Conversation Spell"] = {
371346,
},
["Rüstungsstacheln"] = {
378994,
},
["Drakoniumlederwerkzeuge"] = {
371360,
},
["Arkane Illusion: Gnoll"] = {
371363,
392964,
},
["Drakoniumschmiedewerkzeugkasten"] = {
371364,
},
["Beschwichtigte Elementare"] = {
371382,
},
["[DNT] Gorloc Shells - Blowing Conch"] = {
371389,
},
["Serevitreparaturhammer"] = {
371395,
},
["Can Hook (DNT)"] = {
371397,
},
["[DNT]Lord Basilton Summon"] = {
371400,
},
["Ambosius der Amboss"] = {
371402,
},
["[DNT]Lord Basilton Guardian"] = {
371404,
},
["[DNT] Cancel Screechflight Disguise"] = {
371408,
396083,
},
["[DNT]Remove Basilton Summon Aura"] = {
371409,
},
["[DNT] Taxi Engine Flame VFX"] = {
371411,
},
["[DNT] Matriarch Summoned - Aura"] = {
371414,
},
["Sprung verhindern"] = {
371418,
},
["Flamme des Lebensspenders"] = {
371426,
371445,
},
["Kürbishut"] = {
371429,
},
["Segen des Bollwerks"] = {
371432,
371437,
},
["Is On Upper Level [DNT]"] = {
371434,
},
["In einer Blase!"] = {
371436,
374347,
},
["Außer Puste!"] = {
371440,
371460,
},
["Libellenleckerli"] = {
371442,
},
["Ping Hornswog"] = {
371443,
},
["COSMETIC - Generic - Golden Torch Fire - (DNT)"] = {
371455,
},
["[DNT] Dismount Aura"] = {
371456,
1300396,
},
["Wässrige Regeneration"] = {
371462,
},
["Tuskarr Whaler (DND)"] = {
371464,
},
["[DNT] Abandon Quest - Side 10 - Destroy Item, Cancel Auras"] = {
371468,
},
["[DND] Attempt Survey"] = {
371478,
},
["Wasserkristall beschwören"] = {
371486,
},
["Betäubende Kälte"] = {
389434,
396088,
397494,
397495,
397496,
},
["Listig"] = {
371492,
405756,
1238098,
},
["[DNT] House of Plagues"] = {
371503,
},
["Gefordert!"] = {
371505,
},
["Rankenverschlungene Truhe beschwören"] = {
371506,
},
["Tracker"] = {
371508,
373807,
},
["Remove Vine Aura Stack"] = {
371516,
},
["Ball verschießen"] = {
371517,
},
["Klinge des versengten Verteidigers"] = {
371522,
371523,
371530,
371531,
371532,
371533,
},
["Tränkekessel der ultimativen Macht herstellen"] = {
371535,
371606,
371611,
},
["[DNT] Safety Trigger"] = {
371536,
},
["[DNT] Safety Aura"] = {
371538,
},
["Fäulniswurf"] = {
371539,
},
["Knuffig und knuddelig!"] = {
371543,
},
["Carrying Lionfish [DNT]"] = {
371545,
},
["Getränketablett tragen"] = {
371549,
386130,
1269901,
},
["Staubblitz"] = {
371551,
},
["Herstellungsfenster: Tränkekessel der ultimativen Macht"] = {
371554,
371607,
371612,
},
["Eine Sternschnuppe gefangen!"] = {
371557,
372165,
},
["Heilschwingenrettung"] = {
371568,
},
["Streitkräfte der Primalisten"] = {
371572,
371573,
371577,
371580,
},
["[DNT] Spell"] = {
371575,
411850,
411851,
411853,
411854,
411855,
411856,
412540,
412566,
412602,
414536,
1301235,
},
["Ball mit Stacheln versetzen"] = {
371586,
},
["Ball mit Stacheln versetzen, Aura"] = {
371589,
},
["Geist anrufen"] = {
371592,
},
["[DNT] Summon Brena's Totem"] = {
371990,
},
["Atmosphärische Stürme"] = {
371596,
},
["Freedom Charge [DNT]"] = {
371598,
},
["Rankentruhe aufschließen"] = {
371600,
},
["Reaktionsauslöser für Arena der Enigmen"] = {
371601,
},
["Reaktionsauslöser für Arena der Enigmen - niedrige Gesundheit"] = {
371602,
},
["Despawn Vine Locked Chest Bunny"] = {
371619,
},
["High Society Duck [DNT]"] = {
371620,
},
["luke test (DNT)"] = {
371623,
},
["Leitfähiges Zeichen"] = {
371634,
375331,
376807,
391600,
392759,
395281,
395295,
397487,
},
["Channel: Decay to Target [DNT]"] = {
371632,
},
["ForceCast Summon"] = {
371639,
},
["[DNT] Ping Tuskarr"] = {
371642,
383985,
395354,
},
["Duckling Ping [DNT]"] = {
371643,
},
["Drakothystgeschärfte Waffe"] = {
371647,
371649,
},
["10.0 Azure Span - Ruins of Karnthar - Quest - Dummy Aura (YGR)"] = {
371648,
},
["Hingerichtet"] = {
371652,
},
["[DNT] Dragonwhelp Wear Glasses"] = {
371657,
},
["[DNT] Briefing"] = {
371660,
},
["[DNT] Forcecast Summon 2"] = {
371662,
},
["[DNT] Forcecast Summon 3"] = {
371663,
},
["[DNT] Forcecast Summon 5"] = {
371664,
},
["Sit on Belloc's Head [DNT]"] = {
371665,
},
["[DNT] Forcecast Summon 4"] = {
371667,
},
["Private Conversation [DNT]"] = {
371668,
372330,
398281,
405778,
405780,
406931,
1253619,
1254263,
1256698,
1256917,
},
["[DNT] Summon Tuskarr 1"] = {
371673,
},
["Wear Belloc's Hat [DNT]"] = {
371683,
},
["Banane geben"] = {
371685,
371686,
371687,
},
["Leyszepter"] = {
371690,
371691,
},
["Tasche durchsuchen"] = {
371692,
456671,
},
["Bag Throw (DNT)"] = {
371693,
},
["Despawn Walls [DNT]"] = {
371694,
},
["Tail Lockout [DNT]"] = {
371695,
},
["Imbuing (DNT)"] = {
371698,
371699,
},
["Schwebinfusion"] = {
371704,
371705,
},
["Geheiligter"] = {
371780,
},
["[DNT] Convo 1"] = {
371719,
},
["Hold Bucket"] = {
371721,
},
["AttackUnarmed>CombatWound [DNT]"] = {
371730,
373360,
391584,
},
["Sparring Aura: AttackUnarmed [DNT]"] = {
371732,
371733,
428003,
1262214,
},
["[DNT] Cancel Aura - Supply Crate"] = {
371739,
},
["Schwerelos"] = {
371741,
371820,
371821,
383088,
394854,
1223722,
},
["[DNT] Summon Tuskarr 2"] = {
371743,
},
["[DNT] Summon Tuskarr 3"] = {
371744,
},
["[DNT] Summon Tuskarr 4"] = {
371745,
},
["[DNT] Summon Tuskarr 5"] = {
371746,
},
["Ranseur aufheben"] = {
371748,
},
["Ping Water Collector"] = {
371750,
},
["[DNT]Watery Essence"] = {
371752,
},
["Teufelserfüllte Adern"] = {
371755,
},
["Entropisches Herz"] = {
371758,
},
["[DNT] Boss Ward Periodic"] = {
371760,
},
["Swapping"] = {
371765,
371809,
},
["Testing..."] = {
371766,
},
["Conversation Start [DNT]"] = {
371769,
},
["Urzeitlicher Blizzard"] = {
373059,
378751,
391593,
},
["Aura: Scenario Area [DNT]"] = {
371782,
},
["Send Area Trigger Event [DNT]"] = {
371785,
},
["[DNT] AIcast Dummy Interact"] = {
371810,
},
["[DNT] Ability 01 - Periodic"] = {
371813,
373143,
375434,
375538,
377786,
378046,
378136,
378932,
},
["Conversation Aura: Talk/Question/Flex/Laugh [DNT]"] = {
371815,
},
["Begin Azure Span Ch 2 Stage 2 Quests"] = {
371822,
},
["[DNT] Ability 02 - Periodic"] = {
371825,
373144,
375437,
375539,
377787,
378048,
378137,
378933,
},
["Kreislauf des Lebens"] = {
371832,
371871,
371877,
381745,
388973,
},
["Splitter der Entropie"] = {
371833,
},
["Play Ambient Scene: Alexstrasza + Raszageth Fight [DNT]"] = {
371835,
},
["Channel: Decay from Ground [DNT]"] = {
371837,
},
["Zitterlanzen"] = {
371860,
371864,
},
["[DNT] Holding Food - Fish Burger"] = {
371861,
},
["Ambitious Underboss Name Override + Banner [DNT]"] = {
371863,
},
["Kontrollverlust entfernen"] = {
371870,
},
["Namensüberschreibung für opportunistischen Pirscher"] = {
371873,
},
["Namensüberschreibung für durchtriebenen Schamanen"] = {
371874,
},
["Wutentbrannte Rache"] = {
371876,
371911,
},
["Despawn summoned units [DNT]"] = {
387697,
},
["Summon Reclaimer"] = {
371895,
},
["Flammengebundener Schlag"] = {
371896,
},
["Arkane Echos"] = {
371897,
},
["Display [DNT]"] = {
371898,
},
["Gebundener Flammenelementar"] = {
371899,
},
["Kennt Euren Feind: Protodrachen"] = {
371902,
},
["Cancel Know Your Enemy: Proto-Dragons (DND)"] = {
371903,
},
["[DND] Elusive Gnome Found"] = {
371904,
},
["Channel: MEGA Decay to Target [DNT]"] = {
371906,
},
["[DND] Dragonbane Keep Vista"] = {
371907,
},
["In Scenario Area Trigger [DNT]"] = {
371912,
},
["Verschwören"] = {
371931,
},
["Ping Mags"] = {
371935,
371937,
371941,
371943,
372925,
372927,
372947,
372949,
},
["Alvi Initial Approach Trigger"] = {
371940,
},
["Display Aura Test"] = {
371945,
},
["Gewehr"] = {
371950,
},
["Sichern und Laden: Treiber"] = {
371953,
},
["[DNT] Side - Gorloc Village - Final Quest Effects"] = {
371954,
},
["Steingeschoss"] = {
372802,
},
["Lebende Zündschnur"] = {
403561,
403562,
},
["Brennende Kette"] = {
371966,
374451,
},
["Schleimwellen"] = {
371967,
371973,
372028,
372039,
},
["Wurfzielverzögerung"] = {
371969,
},
["Totem ermächtigen"] = {
371980,
371997,
1300085,
1300086,
},
["Abwehrender Ausbruch"] = {
371983,
371987,
371988,
372157,
373409,
373410,
},
["[DNT] Living Bomb Failure Warning"] = {
371985,
},
["[DNT] Bomb Exclusion Aura"] = {
371994,
},
["Restriction Aura"] = {
371998,
},
["The Waking Shores Aura [DNT]"] = {
372001,
},
["Dragon Isles Aura [DNT]"] = {
372002,
1251205,
},
["Beruhigende Düfte"] = {
372003,
372025,
},
["Traum manifestieren"] = {
372006,
427327,
},
["Nature Dissolve Out"] = {
372007,
},
["[DNT] AIcast Placing"] = {
372017,
},
["Summon Vine Locked Chest Invisible Bunny"] = {
372021,
},
["Artefakt für die Drachenschuppenexpedition"] = {
372022,
},
["Artefakte für die Drachenschuppenexpedition"] = {
372023,
},
["Riecht gut"] = {
372026,
},
["In Spinnweben eingesponnen"] = {
372044,
374104,
374503,
},
["Stahlbeschuss"] = {
372047,
372794,
},
["Tyrannisierendes Brüllen"] = {
372048,
406971,
},
["Cooking sparkle smoke effect between hands [DNT]"] = {
372049,
},
["Arena der Enigmen"] = {
372050,
372069,
},
["Eisatem"] = {
372051,
372228,
372230,
372765,
372830,
},
["Verschlossene Steintruhe beschwören"] = {
372054,
},
["Rock Aura"] = {
372062,
},
["Beständiges Abbild A"] = {
372066,
},
["Steintruhe aufschließen"] = {
372070,
},
["Remove Rock  Aura Stack"] = {
372071,
},
["Despawn Rock Locked Chest Bunny"] = {
372072,
},
["Beständiges Abbild B"] = {
372073,
},
["Beständiges Abbild C"] = {
372075,
},
["Beständiges Abbild D"] = {
372076,
},
["Expeditionsauftrag angenommen"] = {
372078,
372095,
},
["Lodernder Ansturm"] = {
372796,
372797,
373114,
384430,
384445,
385393,
1305363,
1310157,
1310160,
},
["Pfütze reinigen"] = {
372096,
},
["Gegenstand erstellen: Auftrag"] = {
372097,
},
["Nach Sturmwind"] = {
372098,
},
["Ihr seid ein strahlender Stern!"] = {
372099,
},
["[DNT] Kill Credit - Tracking Quest - Bolor Collar"] = {
372100,
},
["Arkanes Wesen beschwören"] = {
372101,
},
["[DNT] Kill Credit - Tracking Quest - Zaya Collar"] = {
372102,
},
["Auftrag abgebrochen"] = {
372103,
},
["Tutaqan starts conversation [DNT]"] = {
372104,
},
["Fehler"] = {
372105,
384454,
384456,
388981,
398070,
399229,
410706,
432915,
432916,
432917,
434310,
442295,
448914,
453005,
458961,
458975,
1291688,
1321882,
1321892,
},
["[DNT] Scenario Border"] = {
372116,
374179,
383775,
388295,
418995,
419875,
420572,
420822,
1227394,
1233928,
1233939,
1234741,
1238842,
1240348,
1285924,
},
["Steinziele aktivieren"] = {
372117,
},
["Steinziele deaktivieren"] = {
372118,
},
["Nach Orgrimmar"] = {
372131,
},
["Chieftain RP Convo Start [DNT]"] = {
372145,
},
["Complete Azure Span Ch 2 Stage 2 Quests"] = {
372146,
},
["Verheerender Speer"] = {
372147,
374711,
},
["Tutaqan talk about stones [DNT]"] = {
372150,
},
["Elementare Konvergenz"] = {
372153,
375438,
},
["[DNT] Time Travelling"] = {
372154,
372159,
},
["[DNT] Lightning Rod"] = {
372156,
},
["Begin Azure Span Ch 2 Stage 3 Quests"] = {
372164,
},
["[DND] Scenario Area Trigger - XXX"] = {
372168,
398037,
398038,
398039,
398040,
},
["Heureka!"] = {
372169,
424603,
},
["Start: Boat Boarding RP [DNT]"] = {
372171,
372172,
372175,
383046,
383047,
383048,
},
["Start: Boat Landing  RP [DNT]"] = {
372173,
372174,
372176,
383049,
},
["Stepping Stone"] = {
372177,
},
["Arcane Stepping Stone"] = {
372179,
},
["Arcane Detonation (DNT)"] = {
372181,
},
["Arkanaugen"] = {
372192,
},
["Spiegelbild verschwindet"] = {
372193,
},
["Oathstone (DNT)"] = {
372194,
},
["Ping - Sentry"] = {
372196,
},
["Rüsselschmettern"] = {
372197,
},
["1. Shrine Restoration, strong blue green effects and impact [DNT]"] = {
372206,
},
["[DNT] Drakonid Wearing Half-Glasses"] = {
372207,
},
["Eine Sternschnuppe gefangen 2"] = {
372214,
},
["Obsidianplatte"] = {
372221,
},
["Drachenknochenaxt"] = {
372224,
372225,
},
["[DNT] Ch 4 - End Phase Aura"] = {
372227,
},
["Glutthal beschwören"] = {
372231,
372232,
373473,
373478,
397637,
397659,
398669,
},
["Energieschlaufe"] = {
372233,
372234,
},
["Steine inaktiv"] = {
372236,
},
["Fisch einsammeln"] = {
372237,
},
["Spinnlinge rufen"] = {
372238,
372242,
372770,
372975,
372976,
372978,
},
["Steine aktiv"] = {
372240,
},
["Players Won - Summon Questgiver"] = {
372244,
},
["Summon Fishing Net [DNT]"] = {
372249,
},
["Fischernetz werfen"] = {
372250,
},
["Mantel und Degen"] = {
372254,
372256,
},
["[DNT] Play Scene"] = {
372258,
372974,
373110,
382008,
398452,
403082,
417211,
417444,
418190,
418841,
419046,
419070,
421502,
428782,
428804,
428813,
430768,
432559,
432810,
432822,
432824,
432832,
432836,
432863,
432865,
433221,
434209,
436064,
440300,
440481,
440523,
441773,
445183,
446155,
458621,
459233,
459656,
460109,
460241,
460445,
460550,
461442,
462055,
463552,
463624,
463625,
463728,
463752,
464189,
464191,
464194,
464397,
464716,
465549,
465858,
465864,
470346,
474306,
1214651,
1214652,
1223645,
1224062,
1224076,
1225764,
1226296,
1226899,
1226988,
1227098,
1227168,
1227172,
1227579,
1227608,
1227673,
1227790,
1230696,
1230945,
1231226,
1231658,
1231758,
1231986,
1232084,
1232945,
1233646,
1233805,
1239284,
1239290,
1243681,
1243719,
1243734,
1247535,
1257180,
1261505,
1279974,
1283847,
1285757,
1285776,
1295037,
1296321,
},
["Gourmetnovizenmütze"] = {
372259,
},
["Mark durchbohren"] = {
372262,
372266,
},
["Schnabulis Gourmetmütze"] = {
372263,
},
["[DNT/Unused] Barrier Argument"] = {
372264,
},
["Schlachtplan prüfen"] = {
372265,
372271,
372292,
},
["Permanent Feign Death (Electrocuted)"] = {
372269,
},
["Dragging Tuskarr (DNT)"] = {
372277,
372278,
},
["[DNT] Arrived"] = {
372285,
},
["Replizierende Essenz"] = {
372294,
372321,
372324,
372325,
372327,
372421,
},
["Feuersbrunstbatterie"] = {
372296,
},
["Zitadelle ausspähen"] = {
372300,
},
["[DNT]Kill Credit"] = {
372304,
},
["[DNT] Flex Anim"] = {
372318,
},
["[DND] Trigger Mini-Boss Spawn 01"] = {
372320,
},
["Spawn Djaradin Troops [DNT]"] = {
372326,
372328,
},
["Belagert"] = {
372337,
},
["Pause if Enemies Near [DNT]"] = {
372338,
},
["[DND] Summon Mini-Boss Air 01"] = {
372340,
},
["[DNT] On Death Effect"] = {
372342,
374896,
375095,
375799,
},
["[DNT] Aura Displayed"] = {
372344,
},
["Trapped in Fishing Net [DNT]"] = {
372347,
},
["[DNT] Aura Not Displayed"] = {
372348,
401587,
401590,
401592,
401593,
401618,
401622,
401623,
401624,
},
["Scharfschützengewehr"] = {
372352,
},
["Üben"] = {
372353,
408413,
},
["Drachentaxi zum Gipfel"] = {
372356,
382961,
},
["Wachsende Glut"] = {
372360,
},
["Prügelfels"] = {
372361,
},
["Geprügelt"] = {
372365,
},
["Cosmetic Aura: Periodic Decay Missiles Create Puddles [DNT]"] = {
372367,
},
["[DNT] Enable Basic Ranged Attack"] = {
372379,
},
["[DNT] Enable Signature Attack"] = {
372380,
},
["[DNT] Enable Tank Hit"] = {
372382,
},
["[DNT] Enable Secondary Attack"] = {
372386,
},
["Drachentaxi zum Boden"] = {
372388,
},
["[DNT] Soak Training"] = {
372396,
},
["Turnierbanner"] = {
401182,
401184,
},
["Schneller Rückzug"] = {
401025,
},
["Massendesintegration"] = {
372415,
401653,
401676,
402606,
411049,
411348,
411355,
},
["Von Zera begleitet"] = {
372444,
372446,
},
["Testing Scene"] = {
372447,
},
["[DNT] Summon Bronze Temple Crystal"] = {
372451,
},
["[DNT] AC Testing - tuning test mctest face"] = {
372453,
},
["[DNT] Dragon Crystal Reverse Missile - East"] = {
372455,
},
["Erfülltes Magma"] = {
372472,
},
["Channel: Play Harp (Nightborne Female) [DNT]"] = {
372465,
},
["Mags beschwören"] = {
372467,
372468,
},
["Scharlachrote Anpassung"] = {
372469,
372470,
},
["Channel: Look at Map [DNT]"] = {
372471,
},
["[DNT] Time Pull Complete - East"] = {
372475,
},
["Temporaler Destabilisierungsstrahl"] = {
372477,
382253,
383513,
},
["[DNT] Sonava's Conversation Ender"] = {
372479,
},
["[DNT] Kill Credit: Windyfin Corpse"] = {
372480,
},
["JustSpawned"] = {
372482,
},
["Kill Credit: Dissect Soggymaw [DNT]"] = {
372483,
},
["[DNT] RP Kill Credit"] = {
372493,
456907,
},
["Channel: Look Through Spyglass (Nightborne Male) [DNT]"] = {
372498,
},
["Bronzekristall tragen"] = {
372500,
},
["Mampf"] = {
372502,
392007,
1270771,
},
["Drachenkristallabsetzgeschoss - Siaszerathel"] = {
372504,
},
["Ursocs Zorn"] = {
372505,
377210,
},
["[DNT] Ping Beleaguered Explorers"] = {
372506,
},
["Hand materials to Kuliqa [DNT]"] = {
372509,
},
["Kuliqa makes weapons [DNT]"] = {
372513,
},
["Zera rufen"] = {
372518,
},
["Zera freigeben"] = {
372520,
372521,
},
["Herr über die Zeit"] = {
372527,
},
["Abscheuliches Lachen"] = {
372529,
},
["Rubinspeer"] = {
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["Spitze des Eises"] = {
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["Versengende Feuersalve"] = {
373084,
373089,
},
["Dragon Crystal Dropoff Missile - Andantenormu"] = {
372547,
},
["Blutrünstiges Heulen"] = {
372553,
},
["Giftfalle"] = {
372558,
372562,
432152,
432153,
448543,
},
["Bindender Speer"] = {
372561,
372583,
372605,
373540,
373541,
383774,
395540,
},
["Kühner Hinterhalt"] = {
372566,
372570,
},
["[DNT] Lathos zapped"] = {
372569,
},
["Elementerfüllter Raketenhelm"] = {
372576,
},
["Wissen erschließen"] = {
372578,
},
["Ryneas Sturmschild"] = {
372579,
},
["Uralte Lehren"] = {
372580,
373662,
388023,
},
["Tuskarrspeerstoß"] = {
372582,
},
["Vergessenes Ritual"] = {
372584,
},
["Überlebensausrüstung, Zukunft der Primalisten"] = {
372586,
},
["Teleport Underwater (DNT)"] = {
372588,
},
["Verfrühtes Erwecken"] = {
372603,
},
["Dragonflight"] = {
372604,
},
["Drachenruhe"] = {
372606,
395116,
},
["Aufstieg gen Himmel"] = {
372610,
376744,
386451,
1227916,
},
["Stasis rufen"] = {
372613,
},
["Zeit zum Trampolinhüpfen!"] = {
372614,
},
["Verwundbares Fleisch"] = {
372618,
},
["Welpen schlüpfen lassen"] = {
372619,
373159,
},
["Empfindlich"] = {
372620,
373808,
},
["Resonanzkugel"] = {
382071,
},
["Chaotische Essenz"] = {
372625,
372626,
372627,
372628,
372640,
385020,
},
["[DND] Create Node Proximity Trigger"] = {
372643,
},
["[DND] Player Approaches"] = {
372644,
},
["+1 Portalenergie gewähren"] = {
372645,
},
["Uraltes Portal ermächtigen"] = {
372646,
},
["[DNT] Client A - Obsidian Citadel"] = {
372649,
372651,
},
["Conversation Aura: Talk [DNT]"] = {
372653,
439280,
1236768,
},
["Possible Future You [DNT]"] = {
372654,
372655,
372658,
},
["[DNT] Beam on Eternus Bubble"] = {
372659,
373163,
376610,
},
["Ladungsköder"] = {
390571,
390588,
390589,
390596,
390602,
},
["Crystal Shatter [DNS]"] = {
372668,
372669,
372671,
},
["Bolzenwerfer der Djaradin"] = {
372670,
},
["Verderbnisinfusion"] = {
372674,
372711,
396101,
},
["[DNT] Phase Out"] = {
372675,
397545,
},
["[DNT] Plains Hunting Party"] = {
372679,
},
["Szene mit Khadgar"] = {
372681,
},
["Kalte Klauen"] = {
372683,
373803,
},
["Urzeitliche Infusion"] = {
372693,
405453,
},
["Ausgrabungsschlag"] = {
372710,
},
["[DNT] Condition check trigger convo delay"] = {
372699,
},
["[DNT] Tyrannikus Fight Animation"] = {
372708,
},
["Start: Boat Landing RP [DNT]"] = {
372712,
383050,
383051,
383052,
},
["Furbolg Smash (DNT)"] = {
372715,
},
["Uralter Dynamo"] = {
372716,
},
["Irdene Splitter"] = {
372718,
415489,
},
["Dragonscale Basecamp Waygate Recharging [DND]"] = {
372721,
},
["Node 5 Waygate Recharging"] = {
372722,
},
["Node 6 Waygate Recharging"] = {
372723,
},
["Unlearn Reset Cooldown [DND]"] = {
372724,
},
["Channel: Carry Crate (Reliquary 01) [DNT]"] = {
372729,
},
["Toxic Phial Tracking Aura (DNT)"] = {
372734,
},
["Channel: Carry Barrel (Reliquary 01) [DNT]"] = {
372737,
},
["Channel: Carry Jar (Reliquary 02) [DNT]"] = {
372738,
},
["Channel: Carry Bookstack (Reliquary 03) [DNT]"] = {
372740,
},
["Channel: Carry Reliquary Supplies (Crate,Barrel,Jar,Books) [DNT]"] = {
372741,
},
["Eisschild"] = {
1292220,
},
["Fleisch vernichten"] = {
372745,
},
["Luftangriffsziel"] = {
372746,
406109,
},
["Teleport To Safe Loc [DNT]"] = {
372748,
},
["[DNT] Client B - Obsidian Citadel"] = {
372753,
372754,
},
["Post RTC Conversation [DNT]"] = {
372755,
},
["Gnoll Ambush Conversation"] = {
372767,
},
["Ausrichten"] = {
372769,
377620,
377636,
440749,
440753,
440755,
440756,
1232100,
1232101,
1232102,
1232132,
},
["Drachenreiterenergie"] = {
372771,
372773,
},
["Teleport To Boat Loc [DNT]"] = {
372772,
},
["Training - Spell Visual (YGR)"] = {
372774,
},
["[DNT] Arcane Door"] = {
372776,
},
["Combat Phase Enabler [DNT]"] = {
372779,
},
["Dunkelmondkartenset: Ysera"] = {
372780,
372786,
},
["Ausgerüsteter Gegenstand Begleiterverfolger"] = {
372785,
},
["Resonierende Scheibe"] = {
372788,
},
["Uktulut Backwater - Force Reaction 1 [DNT]"] = {
372790,
},
["Knockback Big [DNT]"] = {
372792,
},
["Den Luftraum säubern"] = {
372805,
386563,
386566,
386715,
386716,
414451,
414502,
414528,
414852,
414983,
417213,
},
["Ipko tragen"] = {
372806,
},
["Fütterung abbrechen"] = {
372807,
386567,
386718,
},
["Eiskalter Splitter"] = {
372808,
},
["Drop Ipko [DNT]"] = {
372813,
},
["Ipko fallen gelassen"] = {
372816,
},
["Gifttautoxin"] = {
372823,
},
["Schlammbarriere"] = {
372828,
},
["Erfrischende Mischung"] = {
372829,
},
["Ipko Not Returned [DNT]"] = {
372833,
},
["Architektonische Stabilisierung"] = {
372841,
},
["Frostatemarachnid"] = {
372842,
372843,
373336,
},
["Kältesturm"] = {
1311543,
1312761,
},
["Szene: Verlassen des Lagers Antonidas"] = {
372852,
},
["Sengende Hiebe"] = {
372858,
372859,
},
["Ritual der Lohenbindung"] = {
372864,
372865,
},
["Azurkristall aufladen"] = {
372866,
},
["Fleeing! [DNT]"] = {
372890,
372942,
},
["Wingrest Embassy Waygate Recharging [DND]"] = {
372903,
},
["Rubinaffinität"] = {
372904,
},
["Emerald Gardens Waygate Recharging [DND]"] = {
372905,
},
["Portal der Brackenfellrandgebiete lädt sich wieder auf"] = {
372906,
},
["Torghast Template [DNT]"] = {
372907,
},
["Rubinaffinität x2"] = {
372909,
},
["Rubinaffinität x3"] = {
372910,
},
["Smaragdaffinität"] = {
372911,
},
["Smaragdaffinität x2"] = {
372912,
},
["Smaragdaffinität x3"] = {
372913,
},
["Azuraffinität"] = {
372914,
},
["Azuraffinität x2"] = {
372915,
},
["Azuraffinität x3"] = {
372916,
},
["Obsidianaffinität"] = {
372917,
},
["Obsidianaffinität x2"] = {
372918,
},
["Obsidianaffinität x3"] = {
372919,
},
["Bronzeaffinität"] = {
372920,
},
["Bronzeaffinität x2"] = {
372921,
},
["Bronzeaffinität x3"] = {
372922,
},
["Sättigende Nahrung"] = {
372923,
},
["Vermächtnis der Weisheit"] = {
372929,
404408,
},
["(Cosmetic) Blacksmithing"] = {
372930,
372931,
},
["Vermächtnis des Wissens"] = {
372932,
},
["Vermächtnis der Macht"] = {
372933,
},
["Node 7 Waygate Recharging"] = {
372934,
},
["Abgenutzte Diamantschuppe"] = {
372935,
},
["Belebter Ruß"] = {
372936,
372937,
},
["Krallengezeichnete Aegis"] = {
372938,
},
["Pulsierende Eierschale"] = {
372939,
},
["Brüllen in der Flasche"] = {
372940,
373020,
},
["Neue Kräftigung"] = {
1266740,
1266743,
},
["Energiegeladene Membran"] = {
372946,
},
["Kolossaler Reißzahn"] = {
372948,
},
["Sengende Kohlen"] = {
372950,
},
["Zeitblasenstrahl"] = {
372952,
},
["Unerbittliches Wachstum"] = {
372953,
},
["Feuriger Schmelztiegel"] = {
372954,
372956,
},
["Antiker Schwurstein"] = {
372958,
},
["Channel: Kirin Tor Falling Debris [DNT]"] = {
372962,
},
["Falling Debris Arcane Bubble [DNS]"] = {
372964,
},
["Hidden (DNT)"] = {
372967,
372968,
},
["Fire Cannon (DNT)"] = {
372977,
372982,
},
["Feuer ermächtigen"] = {
372979,
},
["[DNT] Procession Kill Credit"] = {
372981,
},
["[DNT]Lord Basilton Summon in Hay"] = {
372987,
},
["Falling Debris Arcane Area [DNS]"] = {
372992,
},
["Schneller Spektraldrache"] = {
372995,
},
["Chieftain Takes Ipko [DNT]"] = {
373000,
},
["Abandon Ipko [DNT]"] = {
373001,
},
["Spektraler Sprössling"] = {
373005,
373008,
},
["End RTC: Proto-Dragon Arrival [DNT]"] = {
373006,
},
["Start RTC: Proto-Dragon Arrival [DNT]"] = {
373007,
},
["Szene: Hügel mit großem Baum verlassen"] = {
373009,
},
["Elemental Attack [DNT]"] = {
373012,
407716,
},
["[DNT] Release the Hounds Kill Credit Collars"] = {
373013,
},
["Szene: Fischeraußenposten verlassen"] = {
373014,
},
["Peitscher beschwören"] = {
373024,
373936,
383062,
},
["Träumt"] = {
373030,
421216,
427287,
1262428,
},
["Schlammplatschen"] = {
373034,
},
["Welpen erwecken"] = {
374754,
375490,
385632,
1305839,
},
["Alexstraszas Verwandlung"] = {
373039,
373044,
373246,
373247,
373306,
373337,
},
["[DNT] Titan Barrier Visual"] = {
373040,
},
["Cancel Ipko Dropped [DNT]"] = {
373045,
},
["[DNT] Time Beam Ping"] = {
373047,
},
["[DNT] Timelings Spawn"] = {
373062,
},
["Seil heruntertreten"] = {
373064,
},
["Seil verschwinden lassen"] = {
373070,
},
["Summon Scavengers [DNT]"] = {
373073,
},
["Angriff bereit"] = {
373076,
374326,
},
["Play RTC: Raszageth Entrance [DNT]"] = {
373078,
},
["Summon Timeless Causality - East"] = {
373081,
},
["Library of Alexstrasza Quest KC [DNT]"] = {
373082,
373992,
373993,
373994,
373995,
373996,
},
["Dragonflight Prologue Uldaman Quest Launch"] = {
373083,
},
["Veränderliche Treue"] = {
373086,
},
["Summon Timeless Causality - West"] = {
373090,
},
["Play RTC: Raszageth Retreat [DNT]"] = {
373094,
},
["[DNT] Client C - Obsidian Bulwark"] = {
373095,
373096,
},
["Play RTC: Wrathion Argument [DNT]"] = {
373098,
},
["[DNT] Apply Auras"] = {
373101,
},
["[DNT] Client D - Obsidian Bulwark"] = {
373106,
373107,
},
["Kopfgeld: Kritischer Trefferwert"] = {
373108,
},
["[DNT]Fire Elemental Steam Effect"] = {
373109,
},
["Schlackekrallen"] = {
373111,
},
["Kopfgeld: Tempo"] = {
373113,
},
["Kopfgeld: Meisterschaft"] = {
373116,
},
["I.R.R.E.S.T.-Ereignis"] = {
373120,
},
["Kopfgeld: Vielseitigkeit"] = {
373121,
},
["[DNT]Fire Elemental Beam Cosmetic"] = {
373126,
},
["Schwarzschuppenflehen"] = {
373135,
373138,
},
["Wildlife Name Override [DNT]"] = {
373145,
373146,
373147,
373148,
373149,
373150,
373691,
},
["Raszageth Ambience (DNT)"] = {
373151,
},
["[DNT] Storm POI Visual"] = {
373157,
397393,
},
["[DNT] Wind Lift Visual"] = {
373158,
},
["Elemente absorbieren"] = {
373161,
},
["Elementarabsorption"] = {
373164,
373166,
373167,
373168,
373169,
373170,
1247253,
},
["Cosmetic Transform: Titan Watcher Maiden [DNT]"] = {
373165,
},
["Released (DNT)"] = {
373174,
383680,
},
["Strenge Disziplin"] = {
373183,
},
["Sandovren befreit, Gespräch"] = {
373182,
},
["[DNT] Lathos sacrifice"] = {
373186,
},
["[DNT] Activate Cage One"] = {
373205,
},
["Regel 1"] = {
373207,
},
["[DNT] Change Gnoll Name"] = {
373209,
},
["Kill Credit: Primalist Portal"] = {
373211,
397433,
397434,
397435,
},
["Heimtückischer Zorn"] = {
373213,
},
["Regel 2"] = {
373214,
},
["[DNT] Tell Gnoll to go Aggro"] = {
373215,
},
["[DNT] Crystals Empower Player Staff"] = {
373216,
},
["Blutige Lehren"] = {
373218,
},
["[DNT] Activate Cage Two"] = {
373219,
},
["[DNT] Crystals Empower Player Staff - Bunny React"] = {
373220,
},
["Verwünschung"] = {
453087,
},
["Zunderhund 1 beschwören"] = {
373222,
373224,
},
["[DNT] Gnoll says Probably"] = {
373225,
},
["Alvi Cave Approach Trigger - Nori Poisoned"] = {
373237,
},
["Regel 3"] = {
373238,
},
["Regel 4"] = {
373240,
},
["Regel 5"] = {
373241,
},
["Regel 6"] = {
373242,
},
["Regel 7"] = {
373243,
},
["Antwort auf eine Frage"] = {
373244,
},
["Strahl auf Eternusblase"] = {
373252,
373254,
},
["Zeitkristall auslaugen"] = {
373261,
},
["Schicksalhaftes Potenzial"] = {
374653,
374654,
},
["Schicksalhafte Bestimmung"] = {
374656,
374657,
},
["Arcane Barrage (DNT)"] = {
373282,
},
["Kal Fly In (DNT)"] = {
373283,
},
["Kalec Assault (DNT)"] = {
373284,
},
["Dragons Reunited (DNT)"] = {
373285,
},
["Kal and Khadgar Leave (DNT)"] = {
373286,
},
["Recharge Waygate [DND]"] = {
373292,
},
["Barriere beschwören"] = {
373294,
},
["Group Leaves (DNT)"] = {
373296,
},
["Oathstone Claimed (DNT)"] = {
373297,
},
["Departure Visual [DND]"] = {
373298,
},
["Caddy Leaves (DNT)"] = {
373302,
},
["Cancel 66671 (DNT)"] = {
373303,
},
["Wachstum bannen"] = {
373307,
373363,
373398,
374009,
406262,
},
["End Caster's Encounter If No Living Players [DNT]"] = {
373308,
373309,
},
["Whelp Eating [DNT]"] = {
373311,
},
["Channel: Whelp Eating [DNT]"] = {
373312,
},
["Burst! [DNT]"] = {
373313,
384742,
},
["[DNT] Time Bubble Beam"] = {
373314,
395221,
},
["Fixate Lockout"] = {
373321,
},
["[DNT] Q04 - Abandon Event"] = {
373322,
},
["Spawn Whelp [DNT]"] = {
373333,
},
["Egg Reset [DNT]"] = {
373335,
},
["Conversation Aura: Talk/Roar/Laugh/Threaten [DNT]"] = {
373345,
376376,
},
["[DND] Focus Test"] = {
373346,
373350,
},
["Talk>React2 [DNT]"] = {
373352,
},
["Threaten>React1 [DNT]"] = {
373353,
},
["Wachstum bannen, Version 2"] = {
373354,
},
["Wurzel ziehen"] = {
373356,
373365,
373402,
454568,
},
["Gorloc Wind Cast [DNT]"] = {
373357,
},
["DragonSpit>Dodge (Proto-Dragon Fire) [DNT]"] = {
373361,
},
["Sparring Aura: AttackUnarmed/DragonSpit [DNT]"] = {
373362,
},
["Channel: Perch [DNT]"] = {
373366,
},
["I.R.R.E.R. zerstören"] = {
373367,
},
["[DNT]Air Elemental Spawn on Sand Piles"] = {
373368,
},
["[DNT]Trigger Bloodfeaster Spawn"] = {
373369,
},
["Falling Death (Stun, Untrackable, Immune)"] = {
373374,
},
["Der urzeitliche Weg"] = {
373378,
},
["Lüge der Aspekte"] = {
373379,
},
["Gabe der Inkarnationen"] = {
373382,
},
["Laterne von Karkut"] = {
373385,
},
["Macht des Raureifs"] = {
373389,
},
["Disoriented [Unused/DNT/Not WAI]"] = {
373390,
},
["KCtP: Totem Placed [DNT]"] = {
373393,
},
["Boss 4 besiegt"] = {
373396,
},
["Zeitabsorption"] = {
373401,
},
["Gespinstausbruch"] = {
373403,
373405,
373407,
373408,
374017,
390800,
390802,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
373404,
},
["Fallschreiter beschwören"] = {
373411,
373412,
374979,
374980,
},
["Whirling Updraft Alternate [DNT]"] = {
373413,
},
["Dragonriding: AdvFlyRight [DNT]"] = {
373414,
373956,
390948,
},
["Fallschreiter beschwören, zurücksetzen"] = {
373421,
},
["Dragonriding: AdvFlyRoll (+AdvFlyRollEnd) [DNT]"] = {
373422,
},
["Tutaqan confirm ritual start [DNT]"] = {
373423,
},
["Fesselspeer"] = {
373424,
373433,
373652,
374476,
374479,
375057,
389160,
389161,
389164,
389166,
396424,
396672,
},
["Wegweiser"] = {
373425,
373815,
},
["[DNT] Ruriq Ride Boat"] = {
373430,
},
["Can Have Guardian at Fishing Outpost [DNT]"] = {
373431,
},
["Ipko lantern removed [DNT]"] = {
373432,
},
["Beschwörung aufrechterhalten: Norukk"] = {
373434,
},
["Norukk beschwören"] = {
373436,
},
["Kirin Tor Mail Boxes Aura Cosmetic (DND)"] = {
373437,
},
["Ruriq beschwören"] = {
373439,
373440,
},
["Hit By Mail [DNT]"] = {
373443,
384039,
},
["Post werfen"] = {
373444,
1285576,
},
["Elementarer Schutz"] = {
373448,
381650,
},
["Kill Credit: Ipko ritual [DNT]"] = {
373449,
},
["Segen der Erneuerung"] = {
373455,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash"] = {
373459,
},
["Verstärkung der Primalisten herbeirufen"] = {
373460,
},
["Assassinin der Splitterflammen erschaffen"] = {
373461,
},
["Summon Edress"] = {
373472,
},
["Archivarin Edress beschwören"] = {
373476,
},
["(DNT) RIVER RAPIDS RIDE: Override Spells"] = {
373480,
},
["Opulente Offensive"] = {
373485,
373486,
},
["Stellt Post zu!"] = {
373488,
},
["Auf den Scheiterhaufen mit mir!"] = {
373489,
},
["[DND] Scenario Area Trigger - Tirisfall"] = {
373491,
},
["[DND] Scenario Area Trigger - Un'Goro"] = {
373492,
},
["Conversation Launcher [DNT]"] = {
373496,
373522,
373525,
376401,
376402,
376403,
376404,
376405,
376406,
},
["Signal an Majordomus Selistra"] = {
373501,
373566,
373567,
373568,
373865,
},
["Kill Credit: Corpses Examined [DNT]"] = {
373510,
},
["[DNT] Heart over Head Cast"] = {
373511,
},
["Portal nach Mechagon"] = {
373517,
1269628,
},
["Carrying Bronze Egg [DNT]"] = {
373518,
},
["Carrying Ruby Egg [DNT]"] = {
373519,
},
["Carrying Green Egg [DNT]"] = {
373520,
},
["Saat des immer brennenden Feuers"] = {
373538,
373539,
373624,
373625,
373870,
375481,
387510,
},
["[DNT] Centaur Sign Language"] = {
373524,
374376,
425789,
425791,
425818,
426252,
},
["Klingenwinde"] = {
373526,
384099,
385484,
385644,
386872,
389266,
},
["Belebter Kammerbeschützer"] = {
373530,
373533,
373536,
},
["Belebter Verteidiger"] = {
373531,
},
["Spawn Hunting Tracking Area Trigger"] = {
373534,
},
["Bronzestrahl auf Portal"] = {
373542,
},
["[DNT/UNUSED] Receive Air Key"] = {
373543,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash FISH"] = {
373548,
},
["[DNT] Rymek's Disc"] = {
373550,
},
["Sendrax' Wacht"] = {
373579,
},
["Maintain Summon: Sendrax [DNT]"] = {
373580,
},
["Drakonisches Abbild beschwören"] = {
373582,
373658,
},
["Tutaqan responds to help [DNT]"] = {
373584,
},
["Winde der Inseln"] = {
373586,
373596,
378392,
},
["Garnisonssignet erhalten"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["Siechende Infektion"] = {
373595,
396303,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash BIG"] = {
373598,
},
["Küstenschnapper beschwören"] = {
373599,
},
["Auftrag erledigt"] = {
373601,
},
["Aschenscherbenformation"] = {
373603,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Spray"] = {
373605,
},
["Kill Credit Egg [DNT]"] = {
373609,
},
["Kill Credit Egg 2 [DNT]"] = {
373610,
},
["Kill Credit Egg 3 [DNT]"] = {
373611,
},
["Kill Credit Egg 4 [DNT]"] = {
373612,
},
["Carrying Blue Egg [DNT]"] = {
373613,
},
["Territorialer Ottuk"] = {
373615,
373616,
},
["Vorstoß!"] = {
373617,
},
["Belebte Aschenscherbe"] = {
373619,
},
["[DNT] Ping Dryad"] = {
373620,
},
["Be-ei-ndruckende Sorgfalt"] = {
373623,
},
["[DNT] Destroy Seeds"] = {
373626,
373673,
},
["[DNT] Seed Credit"] = {
373627,
},
["Langdolchstich"] = {
373632,
373789,
373792,
},
["Misericordia"] = {
373633,
},
["Magmawerfer der Djaradin"] = {
373635,
},
["[DNT] Area Damage"] = {
373639,
},
["[DNT] Allied Murloc - Parachute Down"] = {
373640,
},
["Friedlicher Ottuk"] = {
373641,
373642,
},
["Urzeitliche Lavaleitung"] = {
373643,
376703,
},
["Pflichtbewusster Ottuk"] = {
373644,
373645,
},
["Summon Tracks Periodic Aura"] = {
373648,
},
["Fußspur beschwören"] = {
373649,
},
["Stormsunder Crater Offensive Phase"] = {
373651,
},
["[DND] Storm Marker - Air - Prop Visual"] = {
373655,
},
["Decaying (DNT)"] = {
373656,
373669,
},
["Alle Fußspuren verschwinden lassen"] = {
373657,
},
["Jagdziel zuwenden"] = {
373663,
},
["[DNT] Ping Titan Watcher Interior"] = {
373666,
397786,
},
["Cancel Ottuk auras [DNT]"] = {
373668,
},
["[DNT] Test - Upside Down Static Creature"] = {
373675,
},
["Teleport zum Lager Antonidas"] = {
373676,
},
["[DNT]Water Elemental Beam Cosmetic"] = {
373682,
412042,
},
["Ping Battlefield Conditions [DNT]"] = {
373683,
373684,
},
["Calling the Hunting Party - Alert [DNT]"] = {
373685,
},
["[DNT] Test - Upside Down Basilisk"] = {
373689,
464088,
},
["Weggeblasen!"] = {
373690,
},
["[DNT]9.2.5 Season 4 - Boss Tracking Aura"] = {
373701,
},
["Murloc You - 2"] = {
373706,
373708,
},
["Murloc-Ich"] = {
373707,
373709,
},
["Calling the Hunting Party - Quest Launch [DNT]"] = {
373711,
},
["Für die Jagd gerüstet"] = {
373712,
373987,
},
["Summende Geode"] = {
373713,
373714,
373715,
373716,
373717,
},
["Hunt Target Health Tracker Aura"] = {
373720,
},
["Holding Hunting Horn [DNT]"] = {
373721,
},
["Murlocversion als Wächter aufheben"] = {
373723,
},
["Fluchmal des Lichdrachen"] = {
373726,
373728,
373730,
},
["[DNT] Sefin - Murloc Cosmetic"] = {
373731,
},
["Drachenstoß"] = {
373733,
373735,
},
["Begleiter überschreiben"] = {
373736,
},
["Spear Impact [DND]"] = {
373738,
},
["Channel: Decay Missiles (DNT)"] = {
373741,
373743,
},
["Boshafter Welpling"] = {
373748,
},
["Dragonriding: Anim Replacements [DNT]"] = {
373750,
},
["Phase: Blacktalons Stealthed"] = {
373752,
},
["Dragonriding: AdvFlyFlapUp (One-Shot) [DNT]"] = {
373757,
},
["DNT] RIVER RAPIDS RIDE VFX: Fish Caught Splash"] = {
373759,
},
["Leerentest"] = {
373764,
400885,
},
["Zeitblase"] = {
373773,
},
["Chronostabilisierung"] = {
373775,
},
["Carrying Dolphin [DNT]"] = {
373776,
},
["Felsgefängnis"] = {
373777,
},
["[DNT] Time Bubble Broken"] = {
373778,
},
["Start Event: Ride to Life Pools [DNT]"] = {
373779,
},
["Weakening Poison"] = {
373784,
},
["Light Handle [DND]"] = {
373787,
},
["Drachentaxi zum Schlachtfeld"] = {
373788,
},
["Langdolch einsetzbar!"] = {
373790,
},
["Common Handle [DND]"] = {
373791,
},
["Don't Shoot Me [DNT]"] = {
373794,
},
["Spuren finden beschwören"] = {
373795,
},
["Szene abspielen: Treffen der Allianz"] = {
373796,
},
["Szene abspielen: Treffen der Horde"] = {
373797,
},
["Fährtenleser zwei"] = {
373806,
},
["Köder beschwören"] = {
373811,
},
["Lure Summon Area Trigger"] = {
373816,
},
["Gestörte Arbeit"] = {
373819,
385102,
},
["[DNT] Murloc You (H) - Idle Summon"] = {
373821,
},
["Himmlisches Raster"] = {
373822,
373836,
},
["[DNT] Murloc You (H) - Idle Summon - 2"] = {
373825,
},
["[DNT] Murloc You - Idle Summon - 4"] = {
373828,
},
["Conversation on Approach"] = {
373829,
},
["[DNT] Murloc You (A) - Idle Summon - 2"] = {
373830,
},
["[DNT] Murloc You (A) - Idle Summon"] = {
373831,
},
["Signal Flare [DNT]"] = {
373832,
},
["Szene: Küstenfeldexperiment der Gorloc"] = {
373837,
},
["Create Fire Pylon Area Trigger [DNT]"] = {
373838,
},
["Summon Familiar Point 1"] = {
373839,
},
["Himmlische Illusion"] = {
373840,
373903,
},
["Summon Naleidea's Familiar Aura"] = {
373842,
},
["Create Large Scenario Kill Credit Area Trigger"] = {
373843,
},
["Tyrs Bürde"] = {
373846,
},
["[DND] Elementally Imbued Vision"] = {
373850,
377737,
},
["[DNT] Teleport to Gleamlet"] = {
373853,
},
["Amella Carrying Red Egg [DNT]"] = {
373860,
},
["[DND] Create Area Trigger - Chilling Winds"] = {
373863,
},
["Kill Credit Egg 5 [DNT]"] = {
373864,
},
["Zeitgeladen"] = {
373866,
374309,
386355,
},
["[DNT] Boss Health"] = {
373867,
},
["Beute von Tyrs Urteil"] = {
373871,
},
["Tyrs Wachsamkeit"] = {
373874,
373900,
374225,
},
["Cosmetic - Chains (Base -> Chest, Thinner, Straight)"] = {
373875,
},
["Tyrs Urteil"] = {
373876,
373885,
374223,
},
["Wurfsachen der Murlocs"] = {
373877,
373878,
373879,
373880,
373881,
373882,
373883,
373884,
},
["[DNT] Ward"] = {
373888,
},
["[DND] Create Area Trigger - Dustcloud"] = {
373891,
},
["[DNT] Earth Props"] = {
373892,
},
["[PH] Swipe"] = {
373894,
},
["[DNT] Ping Scaleguard"] = {
373901,
},
["Gefrorener Pfad"] = {
373904,
},
["[DNT] Finduin's Armor"] = {
373911,
},
["[DNT] Gillvanas Shoots Bow - Missile"] = {
373916,
415632,
},
["Rennen beendet"] = {
373922,
373951,
},
["Erbarmungslose Schläge"] = {
373923,
},
["Ausbreitende Unterkühlung"] = {
373930,
},
["Heftiger Frost"] = {
373931,
373934,
},
["Irdenes Zerbröckeln"] = {
373935,
},
["Tyrs Segen"] = {
374085,
},
["Kill Credit für Hinterhalt 1"] = {
373938,
},
["Verrottungsexplosion"] = {
373940,
},
["Totem des Fäulnisbruchs"] = {
373942,
373950,
},
["Sparring Aura: Attack1H - Faster [DNT]"] = {
373948,
1216540,
1245047,
1284957,
},
["[DNT] Missile: Summon Time Motes"] = {
373949,
},
["[DNT] Summon Time Mote"] = {
373952,
},
["[DND] Warded"] = {
373953,
},
["Salamander erschaffen"] = {
373954,
},
["[DNT] Pick Up Time Mote"] = {
373957,
},
["[DNT] Time Mote Power Bar Empty"] = {
373958,
},
["Dragonriding: AdvFlyForwardGlide [DNT]"] = {
373959,
},
["Verfallende Stärke"] = {
373960,
373961,
387106,
396161,
},
["[DNT] Add Aura Stacks - Time Power (AOE +1)"] = {
373962,
},
["[DNT] Add Aura Stacks - Time Power (1)"] = {
373963,
},
["[DNT] Time Power"] = {
373965,
},
["Sturmberührter Brüffelch"] = {
373967,
},
["Misericordiastich"] = {
373978,
},
["Ahnentalisman der Anmut"] = {
373979,
},
["Kopfgeldbezahlung"] = {
373983,
373984,
},
["Schildhandlangdolch"] = {
373986,
},
["Drachenvorlagentransformation"] = {
373989,
373990,
373991,
374003,
374004,
},
["[DNT] Fire Energy Controller"] = {
373997,
},
["[DNT] Earth Energy Controller"] = {
373998,
},
["[DNT] Frost Energy Controller"] = {
373999,
},
["[DNT] Storm Energy Controller"] = {
374001,
},
["Credit [ DNT]"] = {
374006,
},
["Sabelliantransformation"] = {
374007,
374008,
374012,
374014,
374832,
398961,
398962,
405253,
},
["[DNT] Summon Spider"] = {
374010,
1285151,
1295184,
},
["Tiefgrüne Explosion"] = {
391198,
},
["Sengendes Gemetzel"] = {
374024,
376972,
376973,
392149,
},
["Convo"] = {
374026,
396504,
396506,
396507,
396511,
396512,
396513,
396515,
396517,
396518,
396519,
396521,
396522,
396523,
396524,
396525,
396526,
396527,
396565,
396566,
407832,
407835,
407929,
407931,
407940,
407944,
407948,
407950,
407952,
407953,
407954,
407956,
407959,
407960,
407962,
407963,
407966,
407967,
407968,
407969,
425066,
425068,
425069,
425070,
425071,
425072,
425074,
425075,
425079,
425080,
425081,
425082,
429549,
429550,
429551,
429552,
445683,
445684,
445685,
445686,
445687,
445688,
445689,
445690,
445691,
445725,
445728,
445729,
445730,
445732,
445735,
445737,
445738,
445739,
445747,
445750,
445752,
445753,
445755,
445756,
445758,
445759,
445760,
445761,
445782,
445783,
1241537,
1241538,
1241541,
1241551,
1241554,
1241558,
1241766,
1241782,
1241789,
1241868,
1241870,
1241876,
1241879,
1241881,
1241882,
1241893,
1242529,
1242531,
1242581,
1266131,
1266132,
1266135,
1266137,
1266162,
1266166,
1266167,
1266171,
1266176,
1266995,
1266998,
1268688,
1268689,
1268695,
1277753,
},
["[DNT] Spawn Proto Whelp"] = {
374027,
},
["KCtP: Items Investigated [DNT]"] = {
374028,
},
["Irdene Energie"] = {
374033,
397198,
397199,
},
["Meteoräxte"] = {
374036,
374038,
},
["Meteoraxt"] = {
374039,
374041,
375214,
},
["Nozdormutransformation"] = {
374040,
374042,
374044,
374046,
},
["[DNT] Scout 1 Kill Credit + Conversation"] = {
374047,
},
["[DNT] Scout 2 Kill Credit + Conversation"] = {
374051,
},
["Chromietransformation"] = {
374053,
374058,
374061,
},
["Jagdplatz zuwenden"] = {
374054,
},
["[DNT] Summon Drake"] = {
374060,
439703,
1256012,
},
["[DNT] Add Aura Stacks - Time Power (10)"] = {
374077,
},
["Winde von Godoloto"] = {
374081,
},
["Generic - Quest Credit on Heal Proc 01 - Trigger Spell Aura"] = {
374083,
},
["[DNT] Deploy Instrument"] = {
374086,
},
["[DNT] Summon Instrument 1 - Enchanted Pickaxe"] = {
374089,
},
["Hanging [DNT]"] = {
374094,
},
["Dead Centaur Investigated [DNT]"] = {
374099,
},
["Sendrax Tanks Beam [DNT]"] = {
374101,
},
["Book Toss [DNT]"] = {
374105,
},
["Yseratransformation"] = {
374106,
374110,
374113,
374114,
},
["Channel: SitChairMed + Read (Reliquary) [DNT]"] = {
374107,
},
["[DNT] Abandon Quest 66006"] = {
374108,
},
["Macht von Thassarian"] = {
374111,
},
["Theramustransformation"] = {
374115,
374116,
374120,
374121,
},
["[DNT] Accept RP"] = {
374119,
374529,
},
["Channel: Inspect Artifact (Dragon Tablet) [DNT]"] = {
374127,
},
["Channel: Hold Compass + TalkQuestion (Reliquary) [DNT]"] = {
374128,
},
["Beute von Tyrs Wachsamkeit"] = {
374130,
},
["Beute von Tyrs Bürde"] = {
374131,
},
["Zerbrechen beabsichtigt"] = {
374134,
387464,
},
["Wachsamer Beobachter"] = {
374139,
},
["Large Fire Area - Cosmetic"] = {
374141,
},
["Channel: Hold Compass + TalkQuestion (Explorer) [DNT]"] = {
374148,
},
["Channel: Read Floating Book (Reliquary) [DNT]"] = {
374151,
413975,
},
["Channel: Read Floating Book (Dragon) [DNT]"] = {
374153,
},
["Energieerfülltes Ei tragen"] = {
374160,
},
["Leylinienspross"] = {
374161,
},
["Channel: Drink Bottle (Reliquary) [DNT]"] = {
374168,
},
["Channel: Hold Lantern (Reliquary) (Undead Female Only) [DNT]"] = {
374171,
},
["Drop Infused Egg [DNT]"] = {
374177,
},
["Pfanne auf dem Kopf"] = {
374190,
},
["Fishing (Tuskarr Pole + Highmountain Bobber) [DNT]"] = {
374191,
},
["Wurfspeerstich"] = {
374193,
},
["Energieerfülltes Ei fallen gelassen"] = {
374195,
},
["Dragonriding: CustomSpell01 [DNT]"] = {
374198,
},
["Fly Kite (To Target) [DNT]"] = {
374199,
},
["Fly Kite (SitGround)(To Target) [DNT]"] = {
374205,
},
["Gorloc Water Cast [DNT]"] = {
374208,
},
["Channel: Hold Jewelry Box(Dragon) + TalkQuestion [DNT]"] = {
374209,
},
["Channel: Hold Duck Plushie + TalkQuestion [DNT] (Large Races not WAI)"] = {
374210,
},
["Channel: Make Explosive Duck [DNT]"] = {
374211,
},
["[DNT] Bronze Cast Omni"] = {
374212,
375514,
441567,
},
["Channel: Hold Duck Plushie (Explosive) + TalkQuestion [DNT]"] = {
374213,
},
["Murglrnflamme"] = {
374222,
387886,
},
["[DNT] Build boat  Kill Credit"] = {
374226,
},
["[DND] Create Area Trigger - Freezing Rain"] = {
374230,
},
["Flammenstein"] = {
374232,
},
["Dragonriding: AdvFlyDownStart to AdvFlyDown (5s Max) [DNT]"] = {
374234,
},
["Channel: Wind from Target  [DNT]"] = {
374242,
},
["Cosmetic - Invisibility - Naleidea Clone 1 Ready1H Breakable (Out of Combat)"] = {
374252,
374665,
},
["Unsichtbarkeit abbrechen: Naleidea 1"] = {
374253,
},
["Spielereignis senden"] = {
374254,
},
["Summon Familiar Point 2"] = {
374256,
374674,
374814,
},
["Summon Familiar Point 3"] = {
374257,
374679,
374820,
},
["DNT] Hazard Tornado Water Splash"] = {
374260,
},
["Unheilige Bindung"] = {
374261,
},
["Unheiliger Schwung"] = {
374265,
},
["Goldfieber"] = {
374270,
},
["DNT] Hazard Tornado Wind Burst"] = {
374276,
},
["Verbesserter Todesstoß"] = {
374277,
378769,
},
["Unsichtbarkeit abbrechen: Naleidea 2"] = {
374280,
},
["Unsichtbarkeit abbrechen: Naleidea 3"] = {
374281,
},
["[DNT] Ping Ward Bunny"] = {
374282,
},
["[DNT] Create Ward (Quest)"] = {
374285,
},
["Herstellen: Geläuterte Fäulnis"] = {
374287,
},
["Geläuterte Fäulnis"] = {
374288,
374291,
},
["Der Ruf"] = {
374289,
392206,
},
["Verbrannt!"] = {
374294,
},
["[DNT] Time Restored"] = {
374296,
},
["[DNT] Time Punch"] = {
374297,
},
["Conversation Starter"] = {
374298,
374415,
},
["Channel: Sleep Zzz (With Aggro Change) - Submerged (Scale 2, Up 2)"] = {
374310,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 2)"] = {
374312,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 3, Up 3)"] = {
374313,
},
["Channel: Sleep (With Aggro Change) [DNT]"] = {
374314,
374315,
474367,
1217139,
1217140,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 4, Up 3)"] = {
374316,
},
["Channel: Sleep (With Aggro Change) - WHELP [DNT]"] = {
374317,
},
["Eidschuppensicht"] = {
374318,
},
["Channel: Hold Blacksmith Hammer [DNT]"] = {
374319,
},
["[DNT] Baine Blrrgfin Outfit"] = {
374328,
},
["[DNT] Kill Credit: Shikaar Provisions"] = {
374330,
},
["[DNT] Druid Transform Visual"] = {
374333,
},
["Consortium Scene Credit [DNT]"] = {
374336,
},
["Energieschub des Magmahauers"] = {
374338,
},
["Summon Bubbled Duckling [DNT]"] = {
374340,
374344,
},
["Übermannen"] = {
374346,
},
["Flaming Missile [DNT]"] = {
374351,
},
["Bank Scene Credit [DNT]"] = {
374353,
},
["Erhitzte Schwünge"] = {
374355,
374395,
374517,
374533,
374534,
374535,
375291,
375306,
377822,
377858,
},
["Ed Test"] = {
374356,
},
["Inn Scene Credit [DNT]"] = {
374357,
},
["Leyliniensprosse"] = {
374360,
374362,
374364,
},
["Unberechenbare Mutation"] = {
374372,
376212,
376278,
},
["Trigger Earth Mound - Boulder"] = {
374369,
},
["Hazard Whirling Updraft Visual [DNT]"] = {
374374,
},
["Starke Böe"] = {
374378,
},
["Elementare Bande"] = {
374379,
374380,
},
["Assimilierung"] = {
374383,
1300618,
1300686,
1300698,
},
["Weltuntergang"] = {
375054,
},
["Elementarstampfer"] = {
374393,
382792,
},
["[DNT] Add to Scenario"] = {
374668,
},
["Cosmetic - Invisibility - Naleidea Clone 2 Ready1H Breakable (Out of Combat)"] = {
374394,
374675,
},
["Cosmetic - Invisibility - Naleidea Clone 3 Ready1H Breakable (Out of Combat)"] = {
374396,
374681,
},
["...und plötzlich Schafe!"] = {
374402,
384017,
},
["Arkaner Sprung"] = {
374403,
460312,
460322,
460323,
1286675,
},
["Trigger Earth Mound - Launch Salvo"] = {
374409,
},
["Magmatentakel"] = {
374410,
},
["Brockeneinschlagsbereich anzeigen"] = {
374411,
},
["Froststeingewölbe, beim Annehmen"] = {
374413,
390962,
391016,
},
["[DNT] Ping Hourglass"] = {
374416,
},
["Felsbrocken!"] = {
374418,
394778,
},
["Launch Boulder (At me!)"] = {
374419,
},
["Summon Boulder Bunny"] = {
374420,
},
["[DNT] Close Rift A"] = {
374422,
},
["Außer Puste"] = {
374425,
},
["10.0 Jewelcrafting - Recipe Template (DNT)"] = {
374436,
},
["Kugel des Ursteins prüfen"] = {
374524,
},
["Fesselkette"] = {
374482,
374487,
441399,
},
["Schreibsand"] = {
423468,
423470,
445841,
445850,
},
["Götze der Lebensbinderin"] = {
376837,
},
["Götze des Spruchwirkers"] = {
376836,
},
["Götze der Träumerin"] = {
376835,
},
["Götze des Erdwächters"] = {
376666,
},
["Ringgebundenes Stundenglas"] = {
376308,
},
["Start: Boat Approach RP [DNT]"] = {
374513,
374515,
383044,
383045,
},
["Kill Credit: Shrub Pruned [DNT]"] = {
374520,
},
["[DNT] Channel the Earth Key Cancel"] = {
374527,
},
["[DNT] Cancel All Channeled Spells"] = {
374560,
},
["Explosives Brandmal"] = {
374567,
},
["Neu entzünden"] = {
374573,
},
["Runenmeisterschaft"] = {
374574,
374585,
},
["Spell Effect - Thunderstorm - Cosmetic"] = {
374576,
},
["Ausweichendes Flattern"] = {
374578,
},
["Small Fire Area - Cosmetic"] = {
374580,
},
["Macht der Schmiede"] = {
374586,
374594,
374634,
374635,
374714,
374723,
},
["Kräftig ziehen"] = {
374599,
1263586,
},
["[DNT]Titan Keeper 2 Stun"] = {
374602,
},
["[DNT]Remove Keeper 2 Aura"] = {
374603,
},
["Permanent Feign Death (Burning)"] = {
374605,
},
["Channel: Fire Pillar (Small) [DNT]"] = {
374611,
421221,
},
["Sturmbruch"] = {
374621,
374622,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["Sondieren der Dracheninseln"] = {
374627,
},
["[DNT] Cross Over"] = {
374630,
},
["[DNT] Cancel All Convos"] = {
374636,
377968,
386442,
394610,
396426,
444813,
449243,
473049,
1233410,
1234089,
1238139,
1282239,
1282242,
1293566,
},
["Feuerverwandlung"] = {
374645,
},
["Eisverwandlung"] = {
374646,
},
["Erdverwandlung"] = {
374648,
},
["Sturmverwandlung"] = {
374649,
},
["Mikrostachelsalve"] = {
374650,
},
["Kuriosität des roten Drachenschwarms"] = {
374660,
},
["Kuriosität des bronzenen Drachenschwarms"] = {
374661,
},
["Kuriosität des grünen Drachenschwarms"] = {
374662,
},
["Kuriosität des blauen Drachenschwarms"] = {
374663,
},
["Summon Familiar Point 1 Q4"] = {
374664,
},
["Kuriosität des schwarzen Drachenschwarms"] = {
374666,
},
["Sturmkraftvernichtung"] = {
374667,
381915,
381918,
},
["Freies Bienenvolk!"] = {
374670,
374671,
},
["Near the Lake [DNT]"] = {
374672,
},
["Feuer aufladen"] = {
374673,
403670,
406716,
},
["Zorig sieht den Speer"] = {
374676,
},
["Cancel Bee Release Aura [DNT]"] = {
374677,
},
["Ultimative Auswahl"] = {
374680,
},
["Kill Credit: Wheel [DNT]"] = {
374682,
},
["Kill Credit: Weeds 01 [DNT]"] = {
374683,
},
["Kill Credit: Banner [DNT]"] = {
374684,
},
["Kill Credit: Fallen Leaves [DNT]"] = {
374685,
},
["Kill Credit: Repair Wagon [DNT]"] = {
374686,
},
["Seismischer Riss"] = {
374687,
374689,
374693,
374694,
374696,
375453,
381638,
381639,
},
["Vorstoß zum Froststeingewölbe"] = {
374688,
},
["Froststeingewölbe, beim Aufgeben"] = {
374690,
},
["Schattenzuflucht zum Uralten Zweig, Taxi nach unten"] = {
374692,
},
["Uralter Zweig zur Schattenzuflucht, Taxi nach oben"] = {
374695,
},
["Time Buddies! [DNT]"] = {
374697,
374698,
374700,
374827,
374828,
397067,
397068,
397070,
397072,
400056,
},
["Aronus reiten"] = {
374701,
},
["Von Aronus absteigen"] = {
374702,
},
["Nope! [DNT]"] = {
374703,
},
["Feuriger Fokus"] = {
374704,
375055,
375056,
375558,
384019,
384047,
396332,
396445,
},
["Dragonriding: AdvFlyFlapUp [DNT]"] = {
374708,
},
["[DNT] Clear Fiery Focus"] = {
374712,
},
["Verbesserter Herzstoß"] = {
374717,
},
["Verschlingendes Stampfen"] = {
374720,
374727,
374729,
},
["Blutverstärkung"] = {
374721,
},
["On Abandon Cleanup [DNT]"] = {
374725,
},
["Geschwindigkeitsschub verhindern"] = {
374726,
},
["RTC: Ins Drachenhorn stoßen"] = {
374728,
},
["Segen der Sturmfresserin"] = {
374730,
382091,
},
["Vernichtungsnetz"] = {
374732,
},
["Verstärkte Knochen"] = {
374737,
},
["Breites Netz auswerfen"] = {
374738,
},
["Hunting Party 001 Aura"] = {
374740,
},
["Channel: Wind Orb (From Ground) [DNT]"] = {
374744,
},
["Fertile Soil Ping [DNT]"] = {
374746,
},
["Beharrlichkeit der Schwarzen Klinge"] = {
374747,
374748,
},
["On Fail, Reset Player [DNT]"] = {
374750,
},
["[DNT] Fish Caught Aura"] = {
374752,
390889,
},
["Bronze Beam on Soil [DNT]"] = {
374757,
},
["Summon Soil Bunny [DNT]"] = {
374760,
},
["Beaver Setup [DNT]"] = {
374764,
},
["Teleport to Black Wagon Flight [DNT]"] = {
374766,
},
["Watering Soil Bunny [DNT]"] = {
374768,
},
["Channel: Wind Pillar/Tornado [DNT]"] = {
374770,
},
["Soil Bunny Becomes Plant [DNT]"] = {
374771,
420570,
},
["Sturmgegner energetisieren"] = {
374780,
},
["Eisgegner energetisieren"] = {
374781,
},
["Erdgegner energetisieren"] = {
374782,
},
["10.0 Jewelcrafting Equipped Gem Tracker (DNT)"] = {
374783,
},
["Soil Bunny Growth [DNT]"] = {
374784,
},
["Soil Bunny Grows [DNT]"] = {
374785,
},
["[DNT] Flying Deathing - Wings"] = {
374786,
},
["Red Dragonflight WQ Complete [DNT]"] = {
374787,
},
["[DNT] Ordered Conversation Script"] = {
374791,
1255279,
1287022,
},
["First Anchor Conversation"] = {
374793,
},
["Second Anchor Conversation"] = {
374794,
},
["Third Anchor Conversation"] = {
374795,
},
["Jagdbonusziele erlauben"] = {
374800,
},
["Kill Credit - Seeds Planted [DNT]"] = {
374801,
},
["Summon Familiar Point 1 Q5"] = {
374802,
},
["[DNT] Aggro Tarasek"] = {
374804,
},
["Greift mich an!"] = {
374805,
},
["[DNT] Start Gleamlet Story"] = {
374807,
},
["[DNT] Start Gleamfisher Story"] = {
374808,
},
["Zeitvortex"] = {
374811,
374822,
374836,
374837,
},
["[DNT] Kill Credit - Locus Found"] = {
374815,
},
["Windbombardement"] = {
374824,
374829,
374831,
},
["Vaeros Carrying Whelp [DNT]"] = {
374830,
},
["Geoscannerfehlfunktion"] = {
374833,
},
["[DNT] Send Conditioned Event"] = {
374834,
392373,
392379,
},
["Gezähmten Geier beschwören"] = {
374835,
400575,
},
["[DNT] RIVER RAPIDS RIDE: Boat Animation"] = {
374848,
},
["Summon Vulture [DNT]"] = {
374851,
},
["[DNT] Grove Defense Conversation"] = {
374857,
},
["[DNT]Titan Lightball Deactivated Aura"] = {
374858,
},
["Spielercharakter zurücksetzen"] = {
374866,
},
["Ride with Gerithus Cover Spell [DNT]"] = {
374867,
385319,
},
["Gerithus beschwören"] = {
374869,
385318,
},
["Biberdammsteuerungseinsatz erzwingen"] = {
374870,
},
["Skip Race Quest [dnt]"] = {
374871,
374904,
374905,
374910,
},
["[DND] Summon Mini-Boss Water 01"] = {
374877,
},
["[DND] Summon Mini-Boss Earth 01"] = {
374878,
},
["[DND] Summon Mini-Boss Fire 01"] = {
374879,
},
["[DND] Summon Mini-Boss Branching"] = {
374880,
},
["Bibergeschoss"] = {
374882,
},
["Merithra beschwören"] = {
374891,
},
["Unterbrechung 01"] = {
374897,
},
["[DNT] AI Cast"] = {
374899,
403885,
403892,
403901,
403904,
404704,
422991,
450367,
474495,
1235046,
},
["[DNT]Reactivate Titan Lightball"] = {
374903,
},
["[DNT] Kill Credit: Totem Placed"] = {
374919,
},
["[DNT] Return Artifact"] = {
374920,
},
["Harpunenziehen"] = {
374924,
1263604,
},
["Flammenwand"] = {
413891,
413892,
413893,
413894,
},
["Länge des Harpunenseils"] = {
374928,
1263677,
},
["Lodernde Inkarnation"] = {
374929,
374930,
374931,
},
["Lodernde Inkarnation, Ausschluss"] = {
374932,
},
["Gefrorene Inkarnation"] = {
374933,
374934,
374935,
},
["Gefrorene Inkarnation, Ausschluss"] = {
374936,
},
["Tektonische Inkarnation"] = {
374937,
374938,
374939,
},
["Tektonische Inkarnation, Ausschluss"] = {
374940,
},
["Donnernde Inkarnation"] = {
374941,
374942,
374943,
},
["Donnernde Inkarnation, Ausschluss"] = {
374944,
},
["Urgewinn"] = {
374945,
395009,
},
["Zusätzliche Gegner in der Unterbrechung besiegt"] = {
374946,
374947,
},
["In die Mitte bewegen"] = {
374948,
423676,
1227640,
1227963,
},
["Unterbrechung 02"] = {
374949,
},
["[DNT] Summon Scaleguard"] = {
374950,
397745,
},
["Fisch wehrt sich"] = {
374952,
},
["Egg Wagon Encounter 01 Completed [DNT]"] = {
374955,
},
["Egg Wagon Encounter 02 Completed [DNT]"] = {
374956,
},
["Sabellians Schild"] = {
374958,
},
["Prismatische Projektion"] = {
374959,
},
["Channel: Wind to Target (Orb) [DNT]"] = {
374960,
},
["[DNT] Dummy Dest Select"] = {
374964,
408076,
},
["Channel: Wind Orb Move to Target [DNT]"] = {
374965,
},
["Fisch flitzt davon"] = {
374967,
386349,
},
["[DNT] Periodic Summon Attackers"] = {
374972,
374973,
374974,
374976,
},
["Hunting Party 001 Phase Aura"] = {
374975,
},
["Atem des Todes"] = {
374982,
375309,
375435,
375468,
375756,
386928,
469063,
},
["[DNT] Ohn'ahra Ritual"] = {
374984,
374987,
374988,
374995,
374996,
},
["Channel: Wind to Target (Chest to Chest) [DNT]"] = {
374985,
},
["Bronzenes Zeitschloss"] = {
375012,
},
["Reise gerade beendet"] = {
374991,
},
["[DNT] Q2ABC Accept Conversation"] = {
374992,
429800,
},
["Zorn der Schmiede"] = {
376089,
376090,
376157,
},
["Impaled Furbolg Visual (DNT)"] = {
374997,
},
["[DNT] Trigger Seshteng Clone"] = {
374999,
},
["Auslöser für 'Arkaner Foliant'"] = {
375000,
},
["Arcane Protector Knockback [DNT]"] = {
375004,
},
["[DNT] Hold Fish Bag"] = {
375006,
},
["[DNT] Energy Controller"] = {
375013,
376225,
387658,
420044,
421449,
436590,
442516,
471505,
474349,
1217202,
1219441,
1225414,
1239034,
1246122,
1257203,
1257511,
1257527,
1290425,
},
["Channel: Earthquake Punch [DNT]"] = {
375014,
},
["Pfad des Blitzes"] = {
375016,
375018,
375020,
379050,
},
["Erdbebenschlag"] = {
375017,
},
["Jeweler's Specs T2 Test"] = {
375023,
},
["Permanent Feign Death (Impaled)"] = {
375026,
},
["Summon: Egg Wagon [DNT]"] = {
375028,
},
["Channel: Earthquake Tremors [DNT]"] = {
375029,
},
["[DNT] Absorbing Boon"] = {
375030,
},
["Summon Random Gem (DNT)"] = {
375031,
},
["Kurogs Angriff"] = {
375032,
},
["Wageneskorte"] = {
375034,
},
["[DNT] Imbu Headdress"] = {
375037,
},
["Make Sabellian Guardian Cast Shield [DNT]"] = {
375038,
},
["Dragon Shovel Long [DNT]"] = {
375039,
},
["Make Sabellian Guardian Stop Shield [DNT]"] = {
375040,
},
["Dragonspawn Herbalism Straw Hat [DNT]"] = {
375042,
381260,
},
["End Event [DNT]"] = {
375062,
392062,
},
["Magmawurf"] = {
375064,
375068,
384250,
},
["Tuskarr Carry Wood [DNT]"] = {
375070,
},
["[DNT]Water Elemental Beam"] = {
375073,
},
["Zentaurenjagd: Kleiner Fortschritt"] = {
375077,
},
["Gewölbebarrierenschlüssel"] = {
375078,
},
["[DNT]Water Elemental Area Trigger Visuals"] = {
375081,
},
["Spinnling"] = {
375083,
452226,
},
["Drachenwut"] = {
375087,
},
["Iggy"] = {
408961,
},
["Cosmetic - Love - Mini Heart"] = {
375093,
1304236,
},
["Sehne zerreißen"] = {
375094,
},
["Knochengefertigte Armbrust"] = {
375102,
},
["Lederstiefel des Pioniers"] = {
375103,
},
["Lederhandgelenksschützer des Pioniers"] = {
375104,
},
["Ledertunika des Pioniers"] = {
375105,
},
["Schuppenstiefel des Wegbereiters"] = {
375106,
},
["Schuppenarmschienen des Wegbereiters"] = {
375107,
},
["Schuppenweste des Wegbereiters"] = {
375108,
},
["Lebensgebundener Brustharnisch"] = {
375109,
},
["Lebensgebundene Stiefel"] = {
375110,
},
["Lebensgebundene Handschuhe"] = {
375111,
},
["Lebensgebundene Kappe"] = {
375112,
},
["Lebensgebundene Beinkleider"] = {
375113,
},
["Lebensgebundene Schulterpolster"] = {
375114,
},
["Lebensgebundener Gürtel"] = {
375115,
},
["Lebensgebundene Bindungen"] = {
375116,
},
["Flammenberührter Kettenpanzer"] = {
375117,
},
["Flammenberührte Treter"] = {
375118,
},
["Flammenberührte Handschützer"] = {
375119,
},
["Flammenberührter Helm"] = {
375120,
},
["Flammenberührte Beinschützer"] = {
375121,
},
["Flammenberührte Schiftung"] = {
375122,
},
["Flammenberührte Kette"] = {
375123,
},
["Flammenberührte Manschetten"] = {
375124,
},
["Bogen der Drachenjäger"] = {
375125,
},
["Fangzahnverzierungen"] = {
375159,
},
["Giftiger Rüstungsflicken"] = {
375160,
},
["Verstärktes Aufwertungsset"] = {
375164,
},
["Ledergebundene Trommeln"] = {
375168,
},
["Steinkrustenbalg"] = {
375173,
},
["Morastschlickbalg"] = {
375174,
},
["Erdschimmerschuppen"] = {
375178,
},
["Frostbissschuppen"] = {
375179,
},
["Blumenkorb"] = {
375181,
},
["Solider Rucksack"] = {
375182,
},
["Kürschnerkappe"] = {
375183,
},
["Deckung des Juweliers"] = {
375184,
},
["Schützende Handschuhe"] = {
375185,
},
["Unverwüstlicher Kittel"] = {
375186,
},
["Schmiedeschürze"] = {
375187,
},
["Alchemistenhut"] = {
375188,
},
["Lodergugel"] = {
375197,
},
["Welkwurzfoliant"] = {
375199,
},
["[DNT] Fish Storytime Choice"] = {
375203,
},
["[DNT]Transform Water Elementals"] = {
375206,
},
["Elemental Stomp - Jump Land"] = {
375207,
382806,
},
["Schutz vor Magmawurf"] = {
375210,
},
["[DNT]Water Walk Draenor Water Elementals"] = {
375217,
},
["Angriff der Nokhud"] = {
375221,
},
["Send Event Credit Large"] = {
375225,
},
["[DNT] Close Rift"] = {
375239,
},
["Kauf-o-Mat Mk. VI"] = {
375246,
},
["Essenz des Verfalls"] = {
375259,
},
["Flamme materialisieren"] = {
375265,
},
["Rüstung von Rubinschreinwächtern polieren"] = {
375269,
},
["Send Event - Bait"] = {
375271,
},
["Polished! [DNT]"] = {
375277,
425224,
},
["Sengendes Kanonenfeuer"] = {
375279,
375280,
375281,
375282,
375283,
},
["Verirrtes Lamm töten"] = {
375284,
},
["[DNT]Water Elemental Beam Aura Cancel"] = {
375288,
},
["[DNT] Summon Deep Wyrm"] = {
375294,
},
["Erfüllter Stoß"] = {
375296,
375363,
},
["Tresorkette des Erdwächters"] = {
375300,
375301,
375304,
375305,
376895,
393152,
},
["[DNT] Ping RP"] = {
375308,
375862,
},
["Fishing (Mechagon Pole + Azsuna Bobber) [DNT]"] = {
375314,
},
["[DNT] On Abandon, Reset"] = {
375315,
375334,
1220792,
},
["[DNT] Burst!"] = {
375325,
},
["Tresor des Erdwächters"] = {
375326,
393221,
393252,
},
["Tektonischer Atem"] = {
376677,
},
["[DNT] Empty Energy"] = {
375328,
},
["Zeitverlorenes Entchen"] = {
375336,
},
["[DNT] Ping Rymek"] = {
375340,
},
["[DNT] Kill the Wind"] = {
375354,
},
["[DNT] Generic Sound Squisher - Creature Crusher"] = {
375362,
},
["[DNT] Generic Sound Squisher - Waterfall Silencer"] = {
375364,
},
["Erneute Genesis"] = {
375365,
383191,
},
["[DNT] Instant Transform"] = {
375367,
},
["Cosmetic - Invisibility - Naleidea Clone 4 Ready1H Breakable (Out of Combat)"] = {
375368,
},
["Move On [DNT]"] = {
375371,
},
["Donnerrune"] = {
375373,
},
["Krank vor Heimweh"] = {
375374,
},
["Runen aktivieren"] = {
375375,
},
["Kohlequalm"] = {
375380,
},
["Kill credit: Ch 03 - 06 -  Funeral Offering"] = {
375382,
},
["[DNT] Ping Murloc"] = {
375383,
},
["Zerschmetternde Welle"] = {
375385,
},
["[DNT] Hourglass Beam"] = {
375386,
},
["Schieferspeer"] = {
375387,
},
["Schneien lassen"] = {
375391,
},
["Pulling Weeds [DNT]"] = {
375392,
415162,
453418,
1270896,
},
["Herz des immer brennenden Feuers"] = {
375393,
},
["Fabelhaft inaktiv"] = {
375394,
},
["Funken des immer brennenden Feuers"] = {
375396,
},
["Eiliges Wiederbewaffnen"] = {
375398,
},
["Draufgänger"] = {
375399,
},
["[DNT] - Invisible Suicide - Part 1"] = {
375400,
},
["Wütendes Toben"] = {
375403,
},
["Look for Things [DNT]"] = {
375404,
},
["[DNT] - Invisible Suicide - Part 2"] = {
375405,
},
["Obsidianbollwerk"] = {
375406,
},
["Verteidigung vorbereiten"] = {
375407,
},
["[DNT] Summon Ysera"] = {
375410,
},
["Wasserwirbel"] = {
375414,
},
["10.0 Thaldraszus - Main - Ch05 - Race - Speed bump LARGER - KRB"] = {
375415,
},
["Erdrune"] = {
375418,
},
["Feuerrune"] = {
375419,
},
["Holzschnitzer"] = {
375420,
},
["Frostrune"] = {
375421,
},
["[DNT] Spawn Lasher"] = {
375425,
},
["Atem des Lebens"] = {
375427,
375523,
375743,
386927,
},
["Shiv Pleiteplan beschwören"] = {
375440,
375442,
},
["Umhauender Feger"] = {
375443,
},
["Wimsy Radtratscher beschwören"] = {
375454,
375456,
},
["zOld - [PH] White Woodpecker (REUSE)"] = {
375464,
},
["Sansoks Opfergabe"] = {
375466,
},
["Opfergabe der Khanam Matra"] = {
375470,
},
["Tigaris Opfergabe"] = {
375472,
},
["Somnius"] = {
375496,
},
["Sturmling herbeirufen"] = {
375504,
},
["[DND] Create Area Trigger - Fire in the skies"] = {
375505,
},
["Gebrüll des Freudentaumels"] = {
375507,
375508,
},
["Dösi beschwören"] = {
375512,
376779,
},
["Cranky Schraubenrätsler beschwören"] = {
375513,
376026,
},
["Maddoc Nähnadel beschwören"] = {
375515,
375516,
},
["Verlängerter Flug"] = {
375517,
},
["Kill Credit: Weeds 02 [DNT]"] = {
375518,
},
["Kill Credit: Weeds 03 [DNT]"] = {
375519,
},
["Angeborene Magie"] = {
375520,
},
["[DNT] Ping Dragons"] = {
375526,
},
["Gebirgsschmied"] = {
375528,
},
["[DNT]Primalist Water Sphere FX"] = {
375530,
},
["Speed 1 [DNT]"] = {
375533,
},
["[DNT] Channel: Water to Target"] = {
375540,
},
["Angeborene Widerstandsfähigkeit"] = {
375544,
387227,
},
["Speed 2 [DNT]"] = {
375545,
},
["Speed 3 [DNT]"] = {
375546,
},
["Speed 4 [DNT]"] = {
375548,
},
["[DNT]Bunny Dummy Cave Aura"] = {
375552,
},
["Impaled by Djaradin Spear [DNT]"] = {
375563,
},
["Glitschig!"] = {
375572,
},
["Zephyrschmettern"] = {
375580,
376099,
376106,
376107,
376109,
376111,
376114,
389790,
390136,
},
["Ewiges Portal"] = {
375584,
375588,
1233091,
1233092,
1256360,
},
["Dragonriding: AdvFlyLeft [DNT]"] = {
375586,
},
["Launisches Wachstum"] = {
375606,
},
["Schwerer Blizzard"] = {
375599,
375621,
376671,
},
["Pallibrius"] = {
375600,
},
["Gefrorener Fokus"] = {
375617,
},
["Egg Wagon Dies [DNT]"] = {
375623,
},
["Gain Egg Wagon Death Area Trigger [DNT]"] = {
375624,
},
["Flammenkugeln"] = {
410542,
429875,
},
["[PH] Orb Spell"] = {
375635,
375640,
375641,
},
["Egg Wagon Death Ping [DNT]"] = {
375639,
},
["[PH] Brown Flowered Porcupine"] = {
375644,
},
["Schwebende Sande"] = {
375646,
},
["Wilder Ausbruch"] = {
375647,
375652,
},
["Ermächtigende Sande"] = {
375648,
375651,
},
["Wandernde Sande"] = {
375655,
375657,
375664,
},
["Flying Creatures: FlySitGroundDown  [DNT]"] = {
375658,
},
["On Start [DNT]"] = {
375661,
395850,
},
["Egg Wagon Death Insurance Ping [DNT]"] = {
375662,
},
["Dragonriding: Settle (One-Shot) [DNT]"] = {
375663,
},
["[DNT] Ezrigeth Personal Phase"] = {
375665,
},
["Dragonriding : FlyToGroundSettle [DNT]"] = {
375666,
},
["Gnoll 01 Hit [DNT]"] = {
375667,
},
["Gnoll 02 Hit [DNT]"] = {
375668,
},
["[DND] Create Area Trigger - Turret"] = {
375669,
},
["Gnoll 03 Hit [DNT]"] = {
375673,
},
["Sneaky Phial Duration Enforcer (DNT)"] = {
375674,
},
["[DNT] Cancel Personal Phase"] = {
375675,
},
["Familiar entsenden"] = {
375676,
},
["On Ready[DNT]"] = {
375677,
},
["Remove all Debuffs [DNT]"] = {
375678,
},
["Read Magical Tome(01) (ChannelDirected) [DNT]"] = {
375679,
},
["Krug mit Gewürzen anwenden"] = {
375680,
375681,
375723,
},
["Explorers Wagon Loaded with Dragon Crate [DNT]"] = {
375682,
},
["Starker Sturm"] = {
375683,
388650,
},
["Generic Cast Bronze Magic[DNT]"] = {
375688,
434527,
},
["Event Conversation"] = {
375692,
375693,
375741,
375745,
376916,
376919,
376985,
376986,
},
["[DNT] Lukh visibility"] = {
375695,
},
["Player Condition Test Aura [DNT]"] = {
375696,
},
["Kurog beschwört den Sturm"] = {
375704,
},
["Schwerer Hieb"] = {
375719,
387083,
1231049,
},
["Battlefield - While Running In [DNT]"] = {
375720,
},
["Azuressenzexplosion"] = {
375721,
},
["Wütender Wirbelsturm"] = {
375730,
376176,
},
["Tierhäute aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
375731,
},
["Stasisritual"] = {
375732,
375738,
},
["Windgesegneter Speer"] = {
375734,
},
["[DNT] Create Healing Trigger"] = {
375735,
},
["[DNT] Create Debuff Trigger"] = {
375737,
},
["[DNT] Breath of Life"] = {
375744,
},
["[DNT] Summon Healing Bunny"] = {
375746,
},
["(Cosmetic) Might of the Forge"] = {
375747,
375755,
},
["Kesseldämpfe"] = {
375753,
391427,
},
["Mammutfalle"] = {
375754,
375803,
},
["[DNT] Summon Debuff Bunny"] = {
375758,
},
["Gnollholzhammer"] = {
375759,
},
["[DNT] Breath of Death"] = {
375760,
},
["[DNT] Periodic Breath of Life"] = {
375761,
},
["[DNT] Periodic Breath of Death"] = {
375762,
},
["Tierhäute aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
375763,
},
["Korb mit Gewürzen anwenden"] = {
375764,
375765,
375766,
},
["Kessel mit Gewürzen anwenden"] = {
375769,
375771,
375774,
},
["Köder für Schuppenbauchmakrelen"] = {
375773,
},
["[DNT] Strafe Test"] = {
375775,
},
["Köder für Tausendbisspiranhas"] = {
375782,
},
["Köder für temporale Drachenköpfe"] = {
375786,
},
["Köder für himmelblaue Stachelfische"] = {
375787,
},
["Conversation: Left A [DNT]"] = {
375788,
},
["Conversation: Left B [DNT]"] = {
375790,
},
["Despawn Summons - quest abandon spell [DNT]"] = {
375791,
},
["Sandessenz"] = {
375793,
},
["Animosität"] = {
375797,
},
["Conversation: Right [DNT]"] = {
375800,
},
["Channel: Carry Raw Meat [DNT]"] = {
375804,
408191,
},
["Cosmetic Timer Overhead"] = {
375807,
},
["Channel: Carry Cooked Meat [DNT]"] = {
375808,
424013,
},
["Channel: Carry Dead Drakonid [DNT]"] = {
375811,
},
["[DNT] Summon tuskarr Warrior"] = {
375814,
},
["Drachkinbedrohung"] = {
375815,
},
["[DNT] Summon Tuskarr Warrior"] = {
375816,
},
["Verwundete tragen"] = {
375817,
},
["[DNT] Channel: Water Orb"] = {
375818,
},
["Conversation: Wrathion Leaves [DNT]"] = {
375822,
},
["Bruthüterin"] = {
375823,
376733,
376995,
398953,
398975,
398976,
399976,
399977,
399978,
399989,
399992,
399994,
399995,
399996,
399997,
399998,
399999,
400001,
400002,
400003,
400005,
400041,
400042,
400044,
400045,
400211,
400212,
400213,
400214,
400216,
400545,
},
["Djaradin Execute [DNT]"] = {
375826,
},
["Ausbrechende Entstehung"] = {
375830,
375847,
375848,
375850,
375851,
},
["Großstab der Bruthüterin"] = {
380178,
380488,
},
["Carry Black Dragon Eggs [DNT]"] = {
375833,
},
["Execute Flavor Trigger [DNT]"] = {
375836,
},
["[DNT]Mara Channel"] = {
375849,
},
["Channel: Carry Dragon Crystal [DNT]"] = {
375853,
},
["[DNT] Throw Chakram"] = {
375854,
},
["[DNT] Conjure Sun Orb"] = {
375856,
},
["Channel: Throw Dragon Crystal [DNT]"] = {
375857,
},
["Kill Credit: Weapons [DNT]"] = {
375859,
},
["[DNT] Channel: Earth (ChannelCastOmni)"] = {
375861,
},
["Start RP [DNT]"] = {
375866,
399050,
403718,
418768,
422482,
422496,
423893,
},
["Tödliche Steinklauen"] = {
375870,
378783,
380180,
},
["[DNT] Generic Sound Squisher - Wind Silencer"] = {
375880,
},
["Banner platzieren (wirken)"] = {
375885,
},
["[DNT] Throw Meat"] = {
375895,
375897,
},
["[DNT]Cancel Mara's Beam"] = {
375896,
},
["Szenario-GUID verlassen"] = {
375906,
},
["Schatzkarte: Thaldraszus"] = {
387040,
},
["Mit Klein Ko reiten"] = {
375921,
},
["Removing Egg [DNT]"] = {
375925,
},
["Verborgenes Schrumpfen"] = {
375930,
412585,
412586,
},
["Abgefüllte Pheromone"] = {
383128,
},
["[DNT] Channel Water: Pylon"] = {
375940,
},
["Channel: Lava Beam [DNT]"] = {
375941,
},
["Umsturz"] = {
375943,
},
["Stoßangriff"] = {
375944,
375945,
},
["Eiszeitliche Woge"] = {
395426,
454668,
},
["Lava Trail [DNT]"] = {
375960,
},
["Vignette: Säbelzahn"] = {
375966,
},
["Vignette: Hornschreiter"] = {
375980,
},
["[DNT]Visual"] = {
375987,
1264324,
},
["Treffsicherer Hieb"] = {
375988,
},
["Merithra rufen"] = {
375992,
376006,
376011,
},
["Verzauberte Saat"] = {
375993,
376004,
376005,
376007,
376010,
376012,
},
["Geringes Verängstigen"] = {
375997,
375998,
},
["Schwache Raserei"] = {
375999,
376000,
},
["[DNT] Kill Credit (Eager)"] = {
376001,
},
["Begleiter wiederbeleben"] = {
376002,
},
["Schnelles Ausbrüten"] = {
376592,
376599,
380181,
},
["[DNT] Boss Ward - Apply Max Stacks"] = {
376017,
},
["Khanam Matra beschwören"] = {
376018,
376019,
376294,
390809,
390811,
},
["End RTC: Ruby Oathstone [DNT]"] = {
376021,
},
["Start RTC: Raszageth Arrival [DNT]"] = {
376022,
},
["Start RTC: Ruby Oathstone [DNT]"] = {
376023,
},
["Itchy Funkwackel beschwören"] = {
376025,
376028,
},
["Himmelsreiten"] = {
376027,
406095,
415581,
445964,
459188,
1227904,
},
["Avatar des Sturms"] = {
376030,
376033,
437134,
},
["Belikas Bericht"] = {
376040,
},
["\"Motiviert\""] = {
376051,
},
["[DNT]Water Elemental Channel"] = {
376057,
},
["Herbeigezauberter Windteufel"] = {
376064,
},
["Raven Transform [DNT]"] = {
376065,
},
["Channel: Red Dragon Magic (ChannelCastOmni) [DNT]"] = {
376071,
},
["[DNT] Kill Credit: Frogs Released"] = {
376072,
},
["Speer des Champions"] = {
376079,
376080,
376081,
376083,
376084,
1261759,
1271980,
1271981,
1271982,
1298908,
1298909,
1298910,
1298915,
1298917,
},
["Kettenspeer des Champions"] = {
376085,
},
["Prisma neigen"] = {
376092,
},
["Tomuls Bericht"] = {
376093,
},
["Raszageths Ruin"] = {
376094,
376095,
},
["Seshtengs Bericht"] = {
376096,
386067,
},
["Convergent Prism - Beam Visual (Red) (DNT)"] = {
376100,
},
["Life Pools Landing Timeline Scene [DNT]"] = {
376108,
},
["Attack2HL>CombatWound/Parry2HL"] = {
376110,
},
["Sparring Aura: Attack2HL (Wound/Parry)[DNT]"] = {
376112,
},
["Odem des Windes"] = {
376115,
465539,
1216765,
1217137,
},
["Cosmetic - Storm State and Name Override [DNT]"] = {
376116,
},
["Kampf bis 90% Gesundheit ignorieren"] = {
376119,
},
["Bollwerkrückschlag"] = {
376123,
},
["End RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376130,
},
["Start RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376131,
},
["Hornschreiterregeneration"] = {
376132,
},
["Life Pools Landing Timeline Scene End [DNT]"] = {
376135,
},
["Summon Laser Stalker (DNT)"] = {
376136,
},
["Ping Eagle [DNT]"] = {
376139,
},
["Verzauberte Werkzeuge beschwören"] = {
376142,
},
["Talk>Salute [DNT]"] = {
376143,
},
["[DNT] Summon decay ooze"] = {
376145,
},
["Talk>Cheer [DNT]"] = {
376146,
},
["Conversation Aura: Talk/Salute/Cheer/Laugh [DNT]"] = {
376147,
},
["Klarheit im Geist"] = {
376150,
},
["Packmulipfeife"] = {
376152,
},
["Prisma drehen"] = {
376155,
},
["Channel: Centaur Dig [DNT]"] = {
376161,
},
["Höllenhundgraben"] = {
376162,
},
["Instinktives Arkana"] = {
376164,
},
["Knockback Self 20-50"] = {
376165,
384077,
1213574,
},
["Drakonisches Vermächtnis"] = {
376166,
},
["Schießt auf mich!"] = {
376167,
},
["Experimentelle Brühe werfen"] = {
376169,
},
["Prisma ein- und ausschalten"] = {
376172,
},
["Ewigkeitszone"] = {
376177,
376271,
376273,
376350,
},
["Convergent Prism - Beam Visual (Green) (DNT)"] = {
376178,
},
["Lebenskraftheiler"] = {
376179,
},
["Convergent Prism - Beam Visual (Blue) (DNT)"] = {
376180,
},
["Odem des Windes beschwören"] = {
376181,
},
["Urzeitaffinität"] = {
377329,
},
["Ausbreitender Verfall"] = {
376190,
},
["Verfallsverwandlung"] = {
376191,
376201,
},
["Zeitstrom zurückspulen"] = {
376197,
376205,
376211,
},
["Gerade zur rechten Zeit"] = {
376204,
},
["Gefahr verzögern"] = {
376207,
1239574,
},
["Drachenseele anketten"] = {
376215,
},
["Merithras Bericht"] = {
376216,
},
["Schattenhafter Geistererscheinungszustand, blau, mit Fesseln"] = {
376217,
},
["Dampfblitzsalve"] = {
376230,
},
["Dreadlord Transform Visual"] = {
376219,
},
["Camp Nowhere Quest Aura [DND]"] = {
376220,
},
["Verfallen"] = {
376227,
},
["Kriegsgleven von Azzinoth"] = {
376228,
381618,
},
["Seelenenergie spüren"] = {
376229,
},
["Fäulnisfontäne"] = {
376231,
},
["Camp Antonidas Quest Aura [DND]"] = {
376232,
},
["Iskaara Quest Aura [DND]"] = {
376234,
},
["Ronin's Shield Quest Aura [DND]"] = {
376235,
},
["Resonanzsphäre"] = {
376236,
},
["Nozdormus Lehren"] = {
376237,
},
["Schonfrist"] = {
376239,
},
["Zeitlose Magie"] = {
376240,
},
["ReverseCast: Challenge BlackTalon"] = {
376243,
},
["Water Elemental Spell>Dodge [DNT]"] = {
376244,
},
["Sparring Aura: AttackUnarmed/Water Elemental Spell [DNT]"] = {
376245,
},
["Runenbeherrschung"] = {
376251,
},
["[DNT] Spar"] = {
376253,
376254,
},
["[DNT/Unused] AI Cast Flowery"] = {
376261,
},
["[DNT] Kill Credit (Froggy)"] = {
376262,
},
["[DNT]Leave Area, play RTC1"] = {
376265,
},
["Grabender Schlag"] = {
376266,
376272,
376274,
457455,
457458,
457461,
},
["Timeport to Temporal Conflux from race/Black Empire end [DNT]"] = {
376269,
},
["[DNT] Kill Credit (Caring)"] = {
376270,
},
["Channel: Water from Target, Steam on target [DNT]"] = {
376275,
},
["Spitzenjäger"] = {
376281,
376283,
385742,
},
["Tüchtigkeitsbeweis"] = {
376282,
376284,
},
["Herausforderungshorn"] = {
376286,
},
["Taivan beschwören"] = {
376288,
381939,
381940,
387164,
387825,
387885,
388910,
388934,
389361,
389362,
397181,
397200,
397203,
},
["Summon Storm Elemental [DNT]"] = {
376289,
},
["Furcht vor dem Vortex"] = {
376290,
},
["Unaufhaltsamer Vortex"] = {
376291,
},
["[DNT]Podlings Throwing Things"] = {
376297,
},
["Exclamation>Laugh [DNT]"] = {
376298,
},
["Exclamation>No [DNT]"] = {
376299,
},
["Exclamation>Yes [DNT]"] = {
376301,
383206,
},
["Conversation Aura: Talk/Point/Question/Exclaim [DNT]"] = {
376303,
459737,
},
["Channel: Water, swirl on target  [DNT]"] = {
376305,
},
["[DNT] Summon Eagle"] = {
376314,
},
["Fulminante Ladung"] = {
377893,
},
["Zauberbuch reiten"] = {
376316,
376320,
},
["Feuertor"] = {
376317,
},
["Zauberbuch kontrollieren"] = {
376318,
},
["Handelspostenquest starten - Einweisung und monatlich"] = {
376322,
},
["Sulfuras, Hand von Ragnaros"] = {
376328,
376409,
376414,
376420,
376428,
},
["Kill Credit: Fly to Obsidian Bulwark [DNT]"] = {
376338,
},
["Channel: Frost Breath to Target [DNT]"] = {
376340,
421625,
},
["Despawn Guardians [DNT]"] = {
376341,
397395,
},
["Maintain Scenario (Power Struggle)"] = {
376342,
},
["Jagdfähigkeiten der Shikaar erlernen"] = {
376344,
},
["RTC: Aktivierung des Schwursteins"] = {
376352,
},
["Channel: Chain of Ice, Self [DNT]"] = {
376353,
},
["Kosmetischer Blitzstrahl"] = {
376358,
},
["Fireflies [DNT]"] = {
376360,
},
["Dragonspawn Red Flower Crown [DNT]"] = {
376364,
},
["Dragonspawn Glasses  [DNT]"] = {
376365,
},
["[DNT] Quest Shader"] = {
376371,
},
["Eindösen"] = {
376372,
},
["Summon Brackenhide Romp Questgivers (DNT)"] = {
376373,
376477,
376479,
376480,
},
["Arlins Todesmarkierung"] = {
376374,
},
["[DNT] Kill Credit + Fade"] = {
376375,
},
["Stand (Var 0 Only, LUltra Low Prio) [DNT]"] = {
376377,
},
["Channel: Arcane Chaos [DNT]"] = {
376378,
},
["Arcane Chaos [DNT]"] = {
376379,
},
["Kriegsdrang"] = {
376380,
},
["Tiered Medallion Setting - Upgrade"] = {
376382,
376383,
376384,
376408,
376410,
376411,
376412,
376413,
},
["Time Punch Cover [DNT]"] = {
376386,
},
["[DNT] Ward Remove Stack"] = {
376387,
},
["[DNT] OOC Heal"] = {
376388,
376390,
376391,
},
["Schneller Läufer"] = {
376393,
},
["[DNT] Ward Remove Proc Aura"] = {
376394,
},
["[DNT] Q2AB Completed Conversation"] = {
376395,
},
["Windtor"] = {
376396,
},
["[DNT] Q2AB Accept Conversation"] = {
376398,
},
["Arcane Blast (DNT)"] = {
376415,
376419,
},
["Hornswog Name Override [DNT]"] = {
376417,
},
["Time Punch [DNT]"] = {
376421,
376427,
376433,
376454,
376455,
376460,
376461,
376464,
376465,
376485,
376486,
377121,
377188,
377193,
377200,
377202,
377207,
377208,
377212,
377213,
377215,
377216,
377224,
377225,
377232,
377235,
377240,
377241,
377248,
377249,
377285,
377286,
377287,
377288,
377289,
377290,
377291,
377292,
377293,
377294,
377296,
377297,
377298,
377299,
377300,
377301,
377302,
377303,
377304,
377306,
377307,
386409,
388052,
388216,
389468,
389469,
389471,
394116,
394122,
394124,
394128,
394672,
394674,
394696,
394697,
394793,
394796,
394908,
394909,
395447,
395728,
395735,
},
["Einhüllende Erde"] = {
376430,
},
["Fleisch auflösen"] = {
376431,
},
["Emulsifying Wave"] = {
376432,
},
["Cosmetic - Attack 1H [DNT]"] = {
376436,
},
["Foliantansturm"] = {
376439,
},
["[DNT] Clans of the Plains - Quest Launch"] = {
376440,
},
["Drakonische Klinge"] = {
376441,
},
["Open Garrision Tree [DNT]"] = {
376476,
},
["Tiered Medallion Setting - No More Upgrades"] = {
376447,
},
["Raszageth gegen Ebyssian, Aufräumen"] = {
376459,
},
["[DNT]Podlings Riding Vorquin"] = {
376466,
},
["Verwundeter Jäger"] = {
376468,
},
["Fäulnisritual"] = {
376474,
422538,
423198,
436844,
},
["Wilder Ritt mit dem Majordomus"] = {
376478,
},
["[DNT] Kill Credit: Khansguard Akato"] = {
376481,
},
["[DNT] Play RTC: MOK - Meeting of Khans"] = {
376482,
},
["[DNT]Fire Elementals Throwing Things"] = {
376483,
},
["Besudeltes Ritual"] = {
376488,
},
["Glowy [DNT]"] = {
376489,
377508,
},
["Scare Ducks [DNT]"] = {
376490,
},
["Kapuze der dringlichen Zeit"] = {
393825,
},
["Wutentbrannte Bindung der Gestik"] = {
387134,
},
["Wutentbrannte Beinwickel der Wahrscheinlichkeit"] = {
387334,
},
["Azurgewobene Robe"] = {
376500,
},
["Azurgewobener Mantel"] = {
376502,
},
["Chronostoffhandschuhe"] = {
376503,
},
["Chronostoffgamaschen"] = {
376504,
},
["Geschneiderter Umhang des Inspektors"] = {
376506,
},
["Stoffrobe des Inspektors"] = {
376507,
},
["Stofftreter des Inspektors"] = {
376508,
},
["Stoffbänder des Inspektors"] = {
376509,
},
["Schillernder Wildstoffschal"] = {
376510,
},
["Schillerndes Wildstoffgewand"] = {
376511,
},
["Schillernde Wildstoffpantoffeln"] = {
376512,
},
["Schillernde Wildstoffhandlappen"] = {
376513,
},
["Schillernde Wildstoffkopfbedeckung"] = {
376514,
},
["Schillernde Wildstoffhosen"] = {
376515,
},
["Schillernde Wildstoffschulterstacheln"] = {
376516,
},
["Schillernder Wildstoffgürtel"] = {
376517,
},
["Schillernde Wildstoffgelenkbänder"] = {
376518,
},
["Wildstofftasche"] = {
376528,
},
["Wildstoffverband"] = {
376530,
},
["Raues Poliertuch"] = {
376533,
},
["Lodernder Stickereifaden"] = {
376535,
},
["Schillernder Zauberfaden"] = {
376538,
},
["Temporaler Zauberfaden"] = {
387302,
387303,
387306,
},
["Blaues Seidenfutter"] = {
387339,
396377,
},
["Bronzierte Griffwickel"] = {
388069,
},
["Wildstoffalchemistenrobe"] = {
376543,
},
["Wildstoffschneiderumhang"] = {
376545,
},
["Schneidereigewänder aus Drachenstoff"] = {
376546,
},
["Wildstoffkochmütze"] = {
376547,
},
["Wildstoffverzaubererhut"] = {
376549,
},
["Wildstoffanglermütze"] = {
376551,
},
["Wildstoffgärtnerhut"] = {
376553,
},
["Wildstoffballen"] = {
376555,
},
["Azurgewobener Ballen"] = {
376556,
},
["Chronostoffballen"] = {
376557,
},
["Schillernder Wildstoffballen"] = {
376558,
},
["Einfach genähte Reagenzientasche"] = {
376560,
},
["Auftrennen der Dracheninseln"] = {
376562,
},
["Marktzelt"] = {
376569,
},
["Dragonriding: AdvFlyFlap (One-Shot) [DNT]"] = {
376572,
},
["Dragonriding: AdvFlySlowFall [DNT]"] = {
376573,
},
["Ebyssians Zubeißen"] = {
376576,
},
["Kantiger Endlosdiamant"] = {
377219,
377470,
377471,
377472,
},
["Ego übersteigern"] = {
376583,
376584,
},
["Retreat to Back"] = {
376586,
},
["Retreat to Escape"] = {
376587,
},
["[DNT] Summon Bronze Temple Crystal - No Timeling"] = {
376588,
},
["Start RTC: Alexstrasza Raszageth Fight [DNT]"] = {
376595,
},
["[DNT] Allow Power Crystal Re-Summon"] = {
376596,
},
["Jagdbonusziele aktivieren"] = {
376597,
},
["[DNT] Ch 4 - Q03 - Despawn Chunks"] = {
376598,
},
["Verpuffter Stolz"] = {
376601,
},
["Zum Dienst melden"] = {
376603,
},
["Maintain Amella Outside Wingrest Embassy [DNT]"] = {
376606,
},
["Force Fly Anim Tier In Combat Aura"] = {
376608,
},
["Leder aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376611,
440937,
},
["Leder aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376612,
440938,
},
["Schuppen aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376613,
},
["Schuppen aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376614,
},
["Der dritte Behüter"] = {
376616,
},
["Start Conversation: Talking Heads 1 [DNT]"] = {
376625,
414498,
},
["Start Conversation: Talking Heads 2 [DNT]"] = {
376626,
415378,
},
["Start Conversation: Talking Heads 3 [DNT]"] = {
376627,
415380,
},
["Killed 3 Shamans Convo (DNT)"] = {
376631,
},
["Arkaner Geisterstrahl"] = {
376632,
376633,
377568,
388587,
388592,
},
["Eisenspeer"] = {
376634,
376644,
376660,
376686,
376812,
},
["Sturmimmunität"] = {
376639,
},
["Channel: Carry Rack Spear [DNT]"] = {
376641,
},
["Gabe der Aspekte"] = {
376643,
},
["Goblinverkleidung"] = {
376646,
},
["Summon Lunker (cap)"] = {
376647,
},
["[DNT] Summon Horse"] = {
376650,
},
["Hall of Aspects Attacker Ping 1"] = {
376667,
},
["Conversation 02 [DNT]"] = {
376672,
},
["Conversation 03 [DNT]"] = {
376673,
},
["Conversation 04 [DNT]"] = {
376674,
},
["Wissen der Zeitwanderer"] = {
376675,
376682,
383034,
385625,
},
["Temporalexplosion"] = {
384652,
},
["Raszageths Sturm"] = {
376680,
},
["Eisenstampede"] = {
376683,
376684,
376685,
376687,
376688,
376761,
},
["Primalisteninfusion"] = {
376690,
},
["Aegis der Zeit"] = {
376691,
376693,
},
["Sendrax: Run Away [DNT]"] = {
376692,
},
["Any Book Collected [DNT]"] = {
376694,
},
["In der Zeit feststecken"] = {
376696,
},
["Conversation: Lava Pylon Warning [DNT]"] = {
376701,
},
["Sendrax is Tanking [DNT]"] = {
376702,
},
["Dead [DNT]"] = {
376704,
},
["Knisternder Schild"] = {
376705,
376724,
},
["Cancel Egg Aura + Despawn Egg [DNT]"] = {
376707,
},
["Xius [DNT]"] = {
376709,
},
["Akxall [DNT]"] = {
376710,
},
["Zahkrana [DNT]"] = {
376711,
},
["Mother Elion [DNT]"] = {
376712,
},
["Bring Majordomo in [DNT]"] = {
376713,
},
["Channel: Sharpen Sword [DNT]"] = {
376715,
},
["Arcane Shield (DNT)"] = {
376740,
377774,
377778,
377799,
},
["[DNT] Card script"] = {
376741,
},
["Cancel: Invis [DNT]"] = {
376745,
400653,
},
["Spawn In Visuals (From Point) [DNT]"] = {
376746,
},
["Periodic Blasts (DNT)"] = {
376748,
},
["Make Invis [DNT]"] = {
376749,
},
["Sturmkraftangriff"] = {
376758,
},
["Zauberstab der Negation"] = {
376762,
},
["Balken"] = {
376763,
},
["Anfängertraining"] = {
376764,
},
["Channel: Lavastorm [DNT]"] = {
376765,
},
["Holding Offering - Right Hand (DNT)"] = {
376775,
},
["Grundlagen des Himmelsreitens"] = {
376777,
441143,
},
["Durchwühlen"] = {
376778,
},
["Magmaschild"] = {
376780,
},
["Autolevel up to 65 (DNT)"] = {
376782,
},
["Antlitzgestalt"] = {
376785,
376787,
379034,
382916,
},
["[DNT] Sit Ground Channel"] = {
376790,
},
["Schatzberg"] = {
376791,
},
["Cosmetic - Sleep Zzz Breakable (Djaradin)"] = {
376792,
},
["Opfergabe werfen"] = {
376793,
},
["Ball erschaffen"] = {
376794,
376795,
1270603,
},
["Carrying Argali  [DNT]"] = {
376796,
},
["OnLunkerr Handler (Harpooned!)"] = {
376798,
},
["Channel: Lava (ChannelCastDirected) [DNT]"] = {
376804,
},
["Horn der großen Jagd"] = {
376806,
376810,
},
["Drake Ping (DNT)"] = {
376813,
377872,
378320,
},
["Summon Toddy (Aspects)"] = {
376816,
},
["Ping Toddy Entry (Aspects)"] = {
376820,
},
["Ping Toddy Starts Event"] = {
376821,
},
["Von Opfergabe getroffen"] = {
376824,
},
["[DND] Summon Ice Block Test"] = {
376826,
},
["[DNT] Stage Two Visuals"] = {
376828,
},
["Burning [DNT]"] = {
376838,
1236495,
},
["[DNT] Ch 4 - Q01 - Chromie Area Trigger"] = {
376853,
},
["[DNT] Tell Gnoll 2 to go Aggro"] = {
376854,
},
["Nozdormus Ankunft"] = {
376856,
376979,
},
["Abandon and Reset Personal Phase [DNT]"] = {
376859,
},
["Instabile Salve"] = {
377003,
},
["Statischer Speer"] = {
376864,
376865,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["Konzentration des Adlers"] = {
376870,
},
["Rubinessenzexplosion"] = {
376872,
},
["Schatz entfernen"] = {
376883,
},
["Ping - Earth Warden's Vault"] = {
376886,
398084,
},
["Knisternder Umsturz"] = {
376892,
376894,
},
["[DND] Fire Beam"] = {
376917,
},
["Elementarschloss"] = {
376923,
},
["Truhe aufschließen"] = {
376925,
},
["Opfergaben platzieren"] = {
376927,
},
["[DNT]Periodic Trigger for Basilton"] = {
376928,
},
["[DNT]Send Event for Basilton Squeaking"] = {
376929,
},
["Magischen Gegenstand finden"] = {
376936,
},
["Fackel tragen"] = {
376940,
408464,
439821,
1263972,
},
["Fackel erschaffen"] = {
376941,
376945,
},
["Ping Toddy - Security System Delay"] = {
376946,
},
["Deliver Report [DNT]"] = {
376950,
},
["Weapon Spawner"] = {
376951,
},
["Ping Toddy Console 5 Complete"] = {
376952,
},
["Anschwellende Fluten"] = {
376954,
376959,
376991,
376994,
1312843,
},
["Karte erstellen: Hohes Blätterdach"] = {
376957,
},
["Hinterhältiger Schneeball"] = {
376958,
377028,
},
["Conversation Aura: Talk/Roar/Cower/Laugh [DNT]"] = {
376960,
},
["Lapisagos's Essence - Cosmetic on Spawn - ML"] = {
376964,
},
["Fäulnisstoß"] = {
376967,
},
["Cosmetic - Spell Hands [DNT]"] = {
376969,
},
["Lapisagos's Essence - Cosmetic on Death - ML"] = {
376970,
},
["[DNT] Root Burst"] = {
376976,
},
["Nozdormu spricht"] = {
376983,
376984,
},
["Validate Legacy Achievement (DND)"] = {
376987,
},
["Poa Stops Listening (DND)"] = {
376988,
},
["Verify Molten Core Story (DND)"] = {
376989,
},
["Segelinfusion"] = {
376990,
377758,
},
["Environmental Hazard: Lightning Storm [DNT]"] = {
376992,
},
["Magisches Marschieren"] = {
376993,
},
["Erfahrenes Kriegsross"] = {
376996,
},
["Wildes Picken"] = {
376997,
},
["Channel: Bronze Beam to Target [DNT]"] = {
376998,
},
["Test Script Aura (DNT)"] = {
377000,
},
["[DNT] Condition check trigger convo - roots pulled"] = {
377007,
},
["Siegel des Templers"] = {
377016,
1263252,
},
["[DNT] Tracking Cleanup"] = {
377019,
392562,
},
["Summon Toddy (Samples)"] = {
377020,
},
["Ping Toddy Entry (Samples)"] = {
377021,
},
["Gehärtetes Gold"] = {
377022,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["Tödliches Aufspießen"] = {
377033,
377040,
},
["10.0 Dungeon - Azure Vaults - Boss 2 - Draconic Illusion Rune 03 Visual"] = {
377037,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 04 Boss Visual"] = {
377039,
},
["Summon Battleground Buff (DNT)"] = {
377041,
},
["Begründung"] = {
377043,
},
["Gnollus verschwindibus"] = {
377044,
377051,
},
["Channel: Storm Directed [DNT]"] = {
377045,
},
["Edelsteinwurf"] = {
377046,
377050,
},
["[DNT]Lasher Submerge/Emerge/Attack/Submerge Cosmetic"] = {
377052,
},
["Resonierende Vernichtung"] = {
380151,
380152,
380153,
},
["Gravitonabschuss"] = {
377058,
},
["Kraftgabe"] = {
377060,
377061,
377062,
},
["Primalist Attack (DNT)"] = {
377064,
},
["Inhaltsskalierung freischalten"] = {
377069,
397017,
434024,
434025,
1234839,
1234840,
},
["Ping Toddy Starts Samples Event"] = {
377070,
},
["Eiskalter Scharfrichter"] = {
377073,
377074,
},
["Kaltblütige Wut"] = {
377083,
},
["Rausch der Vitalität"] = {
377086,
},
["Holding a Shoe [DNT]"] = {
377089,
},
["Schnelligkeit des Horizontschreiters"] = {
377090,
377143,
393983,
},
["Im Windtunnel"] = {
377091,
},
["Belebende Eiskälte"] = {
377092,
},
["Im Wirbelsturm"] = {
377094,
},
["[DNT] Hold Ballista Arrow"] = {
377095,
},
["Essenzschlag"] = {
377096,
},
["Anti-Summon Yoink [DNT]"] = {
377097,
},
["Euphorisierende Explosion"] = {
377100,
377102,
},
["Fischzug"] = {
377104,
},
["Osoria beschwören"] = {
377107,
377108,
},
["Ping Osoria"] = {
377109,
},
["Fire Goal Throw Visuals"] = {
377113,
},
["Elementare Unterwerfung"] = {
377118,
377157,
377158,
377160,
},
["Wind Goal Throw Visuals"] = {
377119,
},
["Fisch erhält Mana"] = {
377122,
},
["Drachenritt"] = {
377168,
},
["Damage Taken Reduced by 97% [DNT]"] = {
377133,
},
["Hall of Samples Attacker Ping"] = {
377136,
},
["Osoria bewegen"] = {
377139,
},
["Bronzekristall auslaugen"] = {
377141,
},
["[DNT] Bronze Precast Visual"] = {
377144,
424716,
},
["Vorstoß des Horizontschreiters"] = {
377145,
377146,
},
["Start Event - Quest 66258 [DNT]"] = {
377147,
},
["Ping Naleidea Entry (Samples)"] = {
377148,
},
["Summon Naleidea (Samples)"] = {
377149,
},
["Rückkopplung!"] = {
377150,
},
["Titanische Überlegung"] = {
377152,
377726,
},
["Klauenkonter"] = {
377154,
377230,
},
["[DNT] Toss Book"] = {
377156,
1271053,
1271054,
1271070,
1271071,
},
["Khadgar Air Defense (DNT)"] = {
377342,
},
["Blaster Visual (DNT)"] = {
377162,
},
["[DNT/Unused] Ceremony: Name Override (Flowery)"] = {
377181,
},
["Ball spielen!"] = {
377182,
},
["Osoriawurf"] = {
377189,
},
["Andauernde Stärke"] = {
377190,
377192,
377195,
},
["[DNT] Toss Cupcake"] = {
377191,
},
["Ping Toddy Delayed Conversation"] = {
377197,
},
["[DNT] Toss Staff"] = {
377198,
},
["Drakonid Tank Eyepatch [DNT]"] = {
377199,
},
["Der Drachenbrennofen"] = {
377201,
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
},
["Schneeschuhsprint"] = {
377217,
377218,
377236,
377246,
},
["[DNT] Summon Book"] = {
377221,
},
["Gefrorenes Reich"] = {
377226,
},
["Hornswog Eating Sunglasses [DNT]"] = {
377227,
},
["Hornswog Wearing Sunglasses [DNT]"] = {
377231,
},
["Nervenkitzel der Lüfte"] = {
377234,
383366,
1227961,
},
["Hilfe des Frostwelpen"] = {
377250,
},
["[DND] Air Beam"] = {
377247,
},
["Zeit verlangsamt"] = {
377267,
},
["Knocked Off Cliff - 1 [DNT]"] = {
377271,
},
["Throw Offering at Ground (DNT)"] = {
377273,
},
["Captain Drine Event [DNT]"] = {
377276,
},
["Ohn'ahra Captured Visual Effects [DNT]"] = {
377282,
},
["Yanikks Stärke"] = {
377295,
},
["Yanikks Geschicklichkeit"] = {
377305,
},
["Forget Tale of Yanikk (DND)"] = {
377308,
},
["Init Yanikk's Stat (DND)"] = {
377311,
},
["Skill Check Stat One (DND)"] = {
377312,
},
["Clear Skill Check Flag (DND)"] = {
377313,
},
["Skill Check Stat Two (DND)"] = {
377314,
},
["Skill Check Stat Three (DND)"] = {
377315,
},
["Steingriff"] = {
377320,
},
["Knocked Off Cliff - 2 [DNT]"] = {
377330,
},
["Create Chieftain Offering (DNT)"] = {
377332,
},
["Sassa tragen"] = {
377333,
377350,
},
["Spannung des Harpunenseils"] = {
377334,
1263582,
},
["Knocked Off Cliff - 3 [DNT]"] = {
377336,
},
["[DND] Earth Beam"] = {
377337,
},
["Khadgar Warning (DNT)"] = {
377339,
378071,
},
["Sturmböenexplosion"] = {
377340,
377343,
},
["Ping Hyena (DNT)"] = {
377345,
},
["Drachenexplosion"] = {
377346,
},
["Götze von C'Thun"] = {
377349,
377355,
377357,
},
["Durchdringendes Unterkühlen"] = {
377351,
377359,
},
["Nach Hause schicken"] = {
377374,
1236659,
1237589,
1299512,
},
["Andauerndes Unterkühlen"] = {
377376,
},
["Dragonspawn: Sit Talk>Talk [DNT]"] = {
377377,
},
["Sit Talk>Laugh [DNT]"] = {
377379,
},
["Sit Question>Yes [DNT]"] = {
377382,
},
["Opfergabe im Mund"] = {
377391,
},
["[DNT] Play RTC: Centaur Caravan 1"] = {
377393,
},
["Sit Talk>No [DNT]"] = {
377396,
},
["Conversation Aura: Sitting Talk/Yes/No [DNT]"] = {
377397,
},
["Belebte Asche"] = {
377399,
},
["Diamantkrabbe"] = {
377401,
},
["Bronzenes Zeitschloss freischalten"] = {
377404,
},
["Ansturmszene der Primalisten"] = {
377408,
},
["Echtsilberkrabbe"] = {
377410,
},
["Commune with Ohn'ahra [DNT]"] = {
377412,
404925,
},
["Dichter Rauch"] = {
377413,
},
["Ascheexplosion"] = {
377415,
},
["[DNT] Play RTC: Centaur Caravan 2"] = {
377416,
},
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["Fürchterliches Knurren"] = {
377421,
},
["Tutaqan Conditional Transform [DNT]"] = {
377428,
},
["[DNT] Play RTC: Centaur Caravan 3"] = {
377429,
},
["credit [dnt]"] = {
377431,
382645,
382646,
382647,
382649,
386610,
396603,
445894,
445895,
445896,
},
["Qipi Conditional Transform [DNT]"] = {
377433,
},
["Ping Summons  - Romp Done and Parked (DNT)"] = {
377434,
},
["Ping Summons  - Everyone in Position (DNT)"] = {
377437,
},
["Aufwerten"] = {
377439,
377647,
377649,
377651,
377652,
388386,
391005,
391013,
391015,
401423,
402993,
403239,
403240,
403241,
403279,
403325,
403753,
406250,
410840,
410842,
411637,
411641,
411642,
412882,
412894,
412988,
413396,
413397,
417931,
422028,
422034,
422060,
422064,
422065,
422106,
430161,
430163,
430165,
430166,
430167,
430169,
430566,
430735,
430736,
430741,
430810,
430858,
431792,
433679,
440567,
441874,
441875,
441876,
441878,
441880,
442451,
443227,
443228,
443229,
443230,
445891,
452016,
459244,
459245,
459255,
459272,
459278,
460277,
464036,
464123,
464228,
464230,
464234,
464236,
470063,
470065,
470066,
470067,
470107,
1221089,
1221090,
1221094,
1221104,
1224384,
1224599,
1224605,
1224640,
1225288,
1225290,
1233514,
1247097,
1247104,
1247116,
1247132,
1247133,
1257670,
1257671,
1257678,
1257679,
1269527,
1269528,
1269529,
1269530,
1269531,
1271356,
1271360,
1271365,
1271368,
1271370,
1280766,
1280767,
1280768,
1280770,
1282785,
1282786,
1297712,
1297713,
1297714,
1297715,
1297716,
1298569,
1306138,
1306139,
1306140,
1306141,
1309287,
1309289,
1309819,
1309821,
1309822,
1310580,
1310581,
1310585,
1310586,
1311021,
},
["Luft-Crescendo"] = {
377441,
377555,
377556,
377558,
377569,
377767,
},
["Fruchtbedeckt"] = {
377442,
},
["Drachenfrucht werfen"] = {
377443,
},
["Trigger Throw Dragonfruit [DNT]"] = {
377446,
},
["Flammendekoration"] = {
397331,
397335,
397347,
397348,
397349,
397350,
397351,
397352,
397353,
},
["Rasselnder Rubin"] = {
382095,
382096,
},
["Elementarhaltung: Erde"] = {
377458,
},
["Manische Trauerfackel"] = {
382256,
382257,
396434,
},
["Verzweifelte Herbeirufung"] = {
382417,
395715,
},
["Augenkratzer"] = {
377478,
},
["Sturmverderbnis"] = {
377480,
377487,
400367,
400368,
},
["Kodethi/Dervishian Intro Conversation"] = {
377481,
},
["Winde der Inseln freischalten"] = {
377485,
378099,
},
["Zeitklinge"] = {
377486,
},
["Enmrgl"] = {
377502,
},
["Traumprojektion"] = {
377543,
},
["Tracking Quest für Jagdtrupp 001 zurücksetzen"] = {
377517,
},
["Speerwurf der Shikaar"] = {
377518,
},
["Brennende Verfolgung"] = {
377521,
377522,
1253511,
},
["Dicke Felle"] = {
377525,
},
["Harpoon Victory Pull Visual"] = {
377533,
1263587,
},
["[DNT] Rallied to Victory"] = {
377534,
},
["Steuerung für Meisteraura"] = {
377536,
},
["Todesfäulnis"] = {
377537,
377540,
},
["Rote Magieinfusion"] = {
377544,
},
["Feuerkontrolle"] = {
377545,
},
["Sturmkontrolle"] = {
377548,
},
["Eiskontrolle"] = {
377549,
},
["Erdkontrolle"] = {
377550,
},
["Visage Combat Tracker [DNT]"] = {
377553,
},
["Zeitausbruch"] = {
377565,
},
["Schießbudengefährt"] = {
377564,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cheer [DNT]"] = {
377567,
},
["[DND] Water Beam"] = {
377575,
},
["Collect Chieftain Offering (DNT)"] = {
377576,
},
["Eitrige Echos"] = {
377580,
},
["Siegerkrone"] = {
377581,
377797,
401572,
},
["Auffüllende Wunden"] = {
377585,
},
["Ghulraserei"] = {
377587,
377588,
377589,
},
["Morbidität"] = {
377592,
},
["Ancient Hint Convo (DNT)"] = {
377601,
},
["Drachenreißen"] = {
377609,
},
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["Berserker: Unkontrollierte Aggression"] = {
377623,
},
["Blutsaugender Stoß"] = {
377629,
},
["Ping Toddy Ch2Q1 Accept"] = {
377630,
},
["[DNT] Decay Infection Kill Credit"] = {
377631,
},
["Ping Toddy Ch2Q1 Staff Received"] = {
377632,
},
["Wind Cast - generic, hands, 1.5 second cast [DNT]"] = {
377635,
},
["Lächerlich luxuriöser Glücksring"] = {
377639,
},
["Disintegration Halo TEST"] = {
377643,
},
["Spieltest"] = {
377644,
388389,
388914,
404579,
427286,
},
["Unberechenbare Emanationen"] = {
377648,
},
["Kriegsfürstin Sargha energetisieren"] = {
377650,
},
["Battle Roar>Dodge [DNT]"] = {
377653,
},
["Sparring Aura: AttackUnarmed/Battle Roar [DNT]"] = {
377654,
},
["Herzzerreißen"] = {
377655,
377656,
},
["[DNT] Guidance Visuals"] = {
377657,
378844,
},
["Elektrifizierte Kiefer"] = {
377658,
393898,
},
["Titan Door Beam 1"] = {
377664,
},
["Rekursive Zeitwege"] = {
377665,
},
["Holding Offering - Left Hand (DNT)"] = {
377666,
},
["[DNT] Gnoll Holding Meet/Channeling Emote"] = {
377667,
},
["[DNT] Nova Visual"] = {
377672,
439029,
},
["Time Mote Visual [DNT]"] = {
377673,
},
["Cosmetic - Stuck in a Trap"] = {
377681,
},
["Tafeln lesen"] = {
377687,
},
["Wiederverwertete Kriechermine"] = {
377689,
377701,
},
["Vollgas ohne Bremsen"] = {
377696,
},
["Wind Cast - generic, hands, 8 sec cast [DNT]"] = {
377706,
},
["Wirbelnder Ansturm freischalten"] = {
377709,
},
["Channel: Earth Pool + Throw Orbs - Missile [DNT]"] = {
377716,
},
["Channel: Earth Pool + Throw Orbs [DNT]"] = {
377717,
},
["Antike Ausdauer"] = {
377723,
},
["Systemverwundbarkeit"] = {
377724,
},
["[DNT] Tuskarr Hold Ladle"] = {
377725,
},
["DEPRECATE - Boy Are My Wings Tired [DNT]"] = {
377730,
},
["Zungenschnalzen"] = {
377731,
},
["Spawn Hidden Creature - Event 001"] = {
377733,
},
["[DNT] Funeral Boat Base Visual"] = {
377734,
},
["[DNT] Funeral Boat Visuals"] = {
377735,
},
["[DNT] Funeral Boat QUEST Visual"] = {
377736,
},
["Recently Judged (DNT)"] = {
377740,
},
["Schlicklinge, erhebt Euch!"] = {
377747,
378121,
},
["Centaur Hunt Hidden Creature Area Trigger 001"] = {
377748,
},
["Manipulierter Schlickling"] = {
377750,
},
["Convergent Prism - Beam Visual (Yellow) (DNT)"] = {
377751,
},
["Schuppenkommandant Sandovren, Abgang"] = {
377753,
},
["Convergent Prism - Beam Visual (Orange) (DNT)"] = {
377754,
},
["Convergent Prism - Beam Visual (Purple) (DNT)"] = {
377756,
},
["Flackernde Eruption"] = {
377759,
},
["Stasisblaseneinfrierfalle"] = {
377764,
},
["Schuppenkommandantin Viridia, Abgang"] = {
377768,
},
["[DEPRECATED] Kill Credit: Key [DNT]"] = {
377773,
},
["Berserker: Beharrlichkeit"] = {
377779,
},
["Skelettbrüche"] = {
377780,
},
["Verwirrendes Problem"] = {
377782,
},
["Wilde Strauchfrucht verfüttern"] = {
377783,
377899,
},
["Remove Aura [DNT]"] = {
377785,
377788,
},
["Spielercharakterstärkung bannen"] = {
377790,
},
["Spielercharakterstärkung"] = {
377794,
},
["Bezauberung anpingen"] = {
377795,
397271,
},
["Natürliche Erholung"] = {
377796,
},
["Kürzlich gefüttert"] = {
377800,
},
["Knockdown + Event (DNT)"] = {
377803,
},
["[DNT] AI Cast: 10Z1-WQ09"] = {
377815,
},
["Von der Erde verschlungen"] = {
377820,
377821,
},
["Crack Open Ice Hole [DND]"] = {
377833,
},
["Naleidea-Interaktions-Ping"] = {
377834,
},
["Segen des Großen Meeres"] = {
377836,
378997,
},
["Wurmlockimpuls"] = {
377841,
},
["Sand Trap Appearance [DNT]"] = {
377843,
},
["Dracthyr Reaction Aura [DNT]"] = {
377845,
},
["Channel: Sleep Zzz Breakable (With Aggro Change"] = {
377846,
},
["Dracthyr Reaction Ping [DNT]"] = {
377848,
},
["Gefangene Ente"] = {
377851,
},
["Instabile Zeit"] = {
377853,
389002,
},
["Kehlenspalter"] = {
377854,
},
["Timeport [DNT]"] = {
377856,
},
["Infektiöse Spucke"] = {
377857,
377859,
},
["Interact (Summon Zip Line Bunny)"] = {
377863,
},
["Defense Lattice Appearance [DNT]"] = {
377866,
},
["Gulchak beschwören"] = {
377870,
377871,
},
["Sequenzschlitzer"] = {
377876,
},
["Cosmetic - Ancient of War plus Whelps [DNT]"] = {
377878,
},
["Can Place Net [DNT]"] = {
377882,
},
["Netz vorbereiten..."] = {
377883,
},
["Net Timer Aura [DNT]"] = {
377884,
387086,
387097,
},
["Junk Lootable [DNT]"] = {
377890,
386903,
387085,
387101,
},
["Net Looted [DNT]"] = {
377891,
386902,
387092,
387102,
},
["Recraft Test"] = {
377898,
},
["[DNT] Fire Wave"] = {
377901,
},
["Summon Tuskarr Ghost Vendor (DNT)"] = {
377902,
},
["Lähmende Kiefer"] = {
377908,
},
["Eindringlinge vertreiben"] = {
473383,
},
["Spawn Hidden Creature - Event 002"] = {
377914,
},
["Herz in der Flasche"] = {
377915,
377978,
377981,
377982,
377983,
377984,
377985,
377986,
377987,
377988,
377989,
381803,
381804,
381805,
381806,
381807,
381808,
381809,
381810,
381811,
381812,
381813,
},
["Gefrierkegel"] = {
377917,
},
["Centaur Hunt Hidden Creature Area Trigger 002"] = {
377918,
},
["Drachenreitschüler"] = {
377921,
},
["Jenseits der Unendlichkeit"] = {
377922,
},
["Biberjunges tragen"] = {
377935,
},
["Dynamisches Strecken"] = {
377938,
396756,
},
["Erholsame Reisen"] = {
377939,
396758,
},
["Sehnsucht nach dem Himmel"] = {
377940,
396760,
456123,
},
["Searching Through Bag (DNT)"] = {
377942,
377944,
456665,
456668,
},
["Puzzle Boundaries [DNT]"] = {
377946,
},
["Play Aggro Audio [DNT]"] = {
377958,
},
["Gulchak Move to Location Ping"] = {
377959,
},
["Nervenkitzeljäger"] = {
377964,
456087,
},
["Blutwahn"] = {
377965,
},
["In der Höhe zu Haus"] = {
377967,
},
["In die Tiefe..."] = {
377971,
},
["Aman'thul Chest Shield [DNT]"] = {
377972,
},
["Biberjunges ablegen"] = {
377973,
},
["Anomalous Mote Glow [DNT]"] = {
377974,
},
["Biberjunges entfernen"] = {
377979,
},
["Eifer des Magierjägers"] = {
377980,
378065,
},
["Verletztes Junges ablegen"] = {
377992,
},
["Verfolgungsquest"] = {
377997,
435105,
473042,
1281070,
},
["Tödliche Winde"] = {
378003,
378103,
},
["Großmut"] = {
378006,
378008,
378009,
},
["Rallied to Victory (DNT)"] = {
378013,
},
["Giftinjektion"] = {
378014,
393949,
},
["Klaffende Raserei"] = {
378020,
378024,
378029,
393981,
454472,
},
["Vollgepackter Köcher"] = {
378023,
},
["Arkaner Abkürzung"] = {
378025,
},
["Arkaner Trittstein"] = {
378026,
},
["Azure Archives Flight Button - East (DNT)"] = {
378031,
},
["Oliver on the Shoulder [DNT]"] = {
378042,
},
["Nozdormu Orb Hold [DNT]"] = {
378049,
},
["Newsh Test"] = {
378051,
},
["Wyrm Ping (DNT)"] = {
378059,
},
["Summon Detector (DNT)"] = {
378068,
378069,
},
["Family Reunion (DNT)"] = {
378070,
},
["Khadgar Rescue (DNT)"] = {
378072,
378073,
},
["Ursturm"] = {
378083,
386914,
417812,
},
["[DNT] Wind Elevator Visual"] = {
378086,
},
["Erhebende Winde"] = {
378087,
378088,
389035,
389044,
389045,
389046,
396013,
},
["Erdrückende Atmosphäre"] = {
378095,
385803,
385864,
386346,
},
["Kill Credit - Passion Q2/3 [DNT]"] = {
378096,
},
["Kill Credit - Passion Q3 [DNT]"] = {
378098,
},
["Newsh Test Two"] = {
378109,
},
["Frostiger Sprung"] = {
378112,
},
["Kisten tragender Tarasek"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["Falsches Gleiten"] = {
378147,
},
["Check Supplying the Consortium Already Complete [DNT]"] = {
378148,
},
["Granitpanzer"] = {
378149,
},
["Gestohlener Raketensprung"] = {
383614,
383653,
383654,
383657,
383658,
},
["Getreide verstreuen"] = {
378194,
},
["Making a Gift Bonus Reward Q2 [DNT]"] = {
378195,
},
["Goldene Stunde"] = {
378196,
},
["Zum Schlachten markiert"] = {
378197,
378208,
378229,
378230,
378235,
},
["Immerwährender Winter"] = {
378198,
},
["Summon Toddy (Main Entry)"] = {
378200,
},
["Summon Naleidea (Main Entry)"] = {
378201,
},
["Ping Toddy Entry (Main)"] = {
378203,
},
["Ping Naleidea Entry (Main)"] = {
378204,
},
["Scharfe Stacheln"] = {
378205,
},
["Goldrausch"] = {
1225876,
},
["Tötungshiebe"] = {
378207,
389448,
1250476,
},
["Ausbildungsexperte"] = {
378209,
},
["Jägerbeute"] = {
378210,
378215,
468219,
1220815,
},
["Goldtropfen"] = {
378214,
378220,
378234,
378982,
},
["Follower Dismiss Ping [DNT]"] = {
378216,
},
["Toxifiziert"] = {
378218,
},
["Ton"] = {
378219,
},
["Ch2Q1-Stab erhalten"] = {
378224,
},
["Hilfe des Ältestengeistes"] = {
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["Dathea autoattack SpellVisualKit"] = {
378231,
},
["Basrans Hartnäckigkeit"] = {
378238,
},
["Summon Stephanie Turner [DNT]"] = {
378239,
},
["Tuskarr Fishing [DNT]"] = {
378240,
},
["Carry Sack [DNT]"] = {
378242,
399672,
},
["Kobrasinne"] = {
378244,
},
["Erneut versuchen"] = {
378247,
378248,
378251,
378395,
378396,
378398,
381458,
381487,
381488,
},
["Ping Naleidea Entry (Aspects)"] = {
378249,
},
["Summon Naleidea (Aspects)"] = {
378250,
},
["Protodrachen locken"] = {
378254,
378303,
378304,
378305,
},
["Boshafter Blick"] = {
378262,
421974,
},
["Making a Gift Bonus Reward Q3 [DNT]"] = {
378264,
},
["Raszageth Dissolve Aura"] = {
378267,
},
["[DNT] Magma Ball Invis Aura"] = {
378276,
},
["[DNT] Fire Wave Visuals"] = {
378284,
},
["Join Demon Creator's Spawn Group [DNT]"] = {
378288,
},
["Hunting Party 002 Aura"] = {
378289,
},
["Hunting Party 003 Aura"] = {
378290,
},
["Hunting Party 004 Aura"] = {
378291,
},
["Hunting Party 005 Aura"] = {
378292,
},
["Hunting Party 006 Aura"] = {
378293,
},
["Hunting Party 007 Aura"] = {
378294,
},
["Hunting Party 008 Aura"] = {
378295,
},
["Hunting Party 009 Aura"] = {
378296,
},
["Hunting Party 010 Aura"] = {
378297,
},
["Hunting Party 011 Aura"] = {
378298,
},
["Hunting Party 012 Aura"] = {
378299,
},
["Klebriger Schlecker"] = {
378307,
378309,
381908,
},
["[DNT] Summon Magma Rock"] = {
378313,
378389,
},
["Drachenreiterinitiative"] = {
378409,
388673,
389959,
396957,
},
["Dritter Behüter"] = {
378431,
},
["Unbeschwerter Flug"] = {
378437,
},
["Geißelnde Flamme"] = {
378438,
},
["Titanentorstrahl 2"] = {
378439,
},
["Riesigen Oschi beschwören"] = {
378440,
388965,
},
["Obsidianeifer"] = {
378444,
},
["Eject (DNT)"] = {
378447,
468719,
},
["Frakturierter Frost"] = {
378448,
},
["Facility Unlocked Credit"] = {
378450,
},
["Zerreißende Erde"] = {
378454,
455255,
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["Neutralisierende Hülle"] = {
383610,
383618,
},
["[DNT] Eruption - Targetting"] = {
378598,
},
["Schwerer Schneesturm"] = {
378746,
},
["Drakonisches Ritual"] = {
378734,
},
["Hinrichtungsbefehl"] = {
378740,
},
["Lavahai"] = {
378741,
391133,
},
["Summon Illusion Draconic Ritual [DNT]"] = {
378742,
378763,
},
["Zugreifen"] = {
378744,
},
["Kobrastich"] = {
378750,
392296,
},
["Ping Toddy - Hall of Aspects Quest Complete"] = {
378752,
},
["Ferren Marcus' Eifer"] = {
378762,
},
["Tödliche Genauigkeit"] = {
378765,
},
["Konzentriertes Zielen"] = {
378767,
391685,
},
["Schnelles Laden"] = {
378771,
378772,
385646,
1272136,
},
["Überflutung"] = {
378776,
378777,
},
["Protodrachen bändigen"] = {
395340,
},
["Fieberhaftes Schlitzen"] = {
378780,
378781,
},
["Catch - Wait"] = {
378802,
},
["Catch - Hold"] = {
378806,
},
["Schattenläufer"] = {
378807,
},
["Glutspurt"] = {
378811,
},
["Elementarverkleidung"] = {
378814,
378887,
},
["Catch - Search"] = {
378817,
},
["Catch - Throwing"] = {
378822,
},
["Catch - Impact"] = {
378823,
},
["Explosives Gemisch"] = {
378824,
378827,
},
["Elementarblick"] = {
378830,
},
["Magie abtrennen"] = {
378832,
},
["Smaragdpräsenz"] = {
378837,
},
["Segen des Infernos"] = {
378841,
},
["Konzentrierte Feindseligkeit"] = {
378845,
},
["Kältedurst"] = {
378848,
},
["Arkansalve"] = {
1272965,
},
["Kriegshort verlassen"] = {
378852,
},
["Frosteinbruch"] = {
378901,
378906,
},
["Scharfschütze"] = {
378907,
},
["Leichte Munition"] = {
378913,
},
["Zephyrwächter beschwören"] = {
378926,
},
["Schneller Wurf"] = {
378940,
},
["Geschärfte Waffen"] = {
378948,
},
["Taktischer Vorteil"] = {
378951,
1261051,
1261185,
},
["Speerfokus"] = {
378953,
},
["Verfehlt!"] = {
378954,
391407,
1263851,
},
["Tödlicher Gefährte"] = {
378955,
},
["Generic - Quest Credit on Heal Proc 03 - Remove Aura"] = {
378960,
},
["Energiegeladener Verbündeter"] = {
378961,
},
["Tödliches Duo"] = {
378962,
397568,
},
["Ohn'ahras Windstöße"] = {
378967,
388367,
},
["NPC Self Cast Channel:Setting the Defence Quest [DNS]"] = {
378969,
},
["Taumeln in der Luft"] = {
378970,
},
["Generic - Quest Credit on Heal Proc 00 - Aura Applicator"] = {
378972,
},
["Dracthyr Starting Experience - Stormwind Gate Scene [DNT]"] = {
378975,
},
["Hauptkonsolenbarriere"] = {
378976,
},
["Splash [DNT]"] = {
378980,
418089,
},
["Final Conversation Credit"] = {
378981,
},
["Final Conversation Credit Delay"] = {
378985,
},
["Lycaras Lehren"] = {
378988,
378989,
378990,
378991,
378992,
},
["Wut der Matriarchin"] = {
378993,
},
["Tödlicher Ansturm"] = {
378995,
},
["Totschläger"] = {
379005,
394119,
},
["Arkane Blase um Konsole"] = {
379016,
},
["Create Spicy Centaur Recipe (DNT)"] = {
379030,
},
["Drachenbrut zaubert an Konsole"] = {
379031,
},
["Boshaftes Heulen"] = {
379033,
404898,
},
["Visage Form Override Aura [DNT]"] = {
379037,
},
["Arkaner Manipulator kanalisiert auf Konsole"] = {
379038,
},
["Vertrauen in das Licht"] = {
379041,
379043,
},
["Schröpfendes Schlitzen"] = {
379044,
},
["Eiskalte Barriere"] = {
379052,
381591,
},
["Siegelermächtigung"] = {
379256,
},
["[DNT] Create Tuesday Item - Tea Leaves"] = {
379377,
},
["Beschleunigte Anrufung"] = {
379391,
},
["[DNT] Create Thursday Item"] = {
379392,
},
["[DNT] Create Sunday Item + Summon"] = {
379393,
},
["Launische Anomalie der Ruinen von Karnthar"] = {
379398,
},
["Watcher Log Interact Credit"] = {
379400,
},
["Lava werfen"] = {
379406,
379408,
381329,
394970,
394971,
394972,
},
["Verfallender Nebel"] = {
379409,
},
["Instabilen Infusor beschwören"] = {
379412,
396000,
},
["Gossip conversation [DNT]"] = {
381390,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
},
["Summon Toddy"] = {
379421,
},
["Erweckte Präsenz"] = {
379423,
},
["Anomalie der Ruinen von Karnthar"] = {
379424,
},
["Schützender Luftstrom"] = {
379494,
381675,
385538,
},
["Knochenspeer von Uktulut"] = {
379720,
},
["Summon Illusion Ritual [DNT]"] = {
379757,
},
["Cancel Tuskarr Spear Aura [DNT]"] = {
379787,
},
["Gnoll Daggers in Tuskarr Visual (DNT)"] = {
379890,
},
["[DNT] Fish Interact - Ping 1"] = {
379984,
},
["Starkes Gift"] = {
1311516,
1311521,
},
["[DNT] Channel Floating Scroll"] = {
379988,
},
["Hall of Aspects Attacker Ping 2"] = {
379989,
},
["Hall of Aspects Attacker Ping 3"] = {
379990,
},
["Hall of Aspects Attacker Ping 4"] = {
379991,
},
["Hall of Aspects Attacker Ping 5"] = {
379992,
},
["Hall of Aspects Ping Construct"] = {
379997,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Dead)"] = {
379998,
},
["Verbleibende Windstöße"] = {
380016,
385346,
},
["Toddy in der Halle der Aspekte"] = {
380149,
},
["Blue Dragon Battle (DNT)"] = {
380150,
},
["Kill Credit: Dummy Destroyed [DNT]"] = {
380155,
},
["Schlachtzugsverfall abbrechen"] = {
380156,
},
["Training Dummy Aura A [DNT]"] = {
380157,
},
["Training Dummy Aura B [DNT]"] = {
380158,
},
["Area Trigger: Staff [DNT]"] = {
380159,
},
["Training Dummy Aura D [DNT]"] = {
380160,
},
["Summon Lunker (Lava)"] = {
380169,
},
["Entschlossenheit des Kreuzfahrers"] = {
380188,
},
["Schlemmender Wyrm"] = {
380482,
},
["Channel: Cook Gorloc Eggs (Goblin Male) [DNT]"] = {
380751,
},
["FX Test Breath Channel [DNT]"] = {
380774,
},
["[DNT] Ping Baby"] = {
381236,
},
["Klaps"] = {
381237,
},
["MAD WITH TREASURE!!!"] = {
381239,
},
["[DNT] MAD WITH TREASURE!!! - Periodic"] = {
381245,
},
["[DNT] Necromancer Cosmetic Aura"] = {
381247,
},
["Elektrische Schuppen"] = {
389202,
1251538,
},
["[DND] Call for Boss"] = {
381252,
},
["Erweckte Erde"] = {
397779,
},
["I'm a Template Character"] = {
381259,
},
["Ansturmzielort 001"] = {
381261,
},
["Ansturmzielort 000"] = {
381263,
},
["Ansturmzielort 002"] = {
381265,
},
["Ansturmzielort 003"] = {
381267,
},
["Ansturmzielort 004"] = {
381268,
},
["Ansturmzielort 005"] = {
381269,
},
["RP Chat Bubble on Merithra"] = {
381279,
},
["Kid Alert (DNT)"] = {
381283,
},
["Summon Kid"] = {
381287,
},
["Pillar of Light"] = {
381291,
},
["Crab Shackle Chain Beam [DNT]"] = {
381295,
},
["Channel: Hold Lantern (Explorers, Uldaman) (Kul Tiran Female Only) [DNT]"] = {
381296,
},
["Oshigol Slap Aura"] = {
381297,
},
["[DNT] Carrying"] = {
381299,
},
["Ungezügelte Energie"] = {
381302,
384406,
397367,
1293616,
},
["Rückstoß durch Riesenschlag"] = {
381303,
},
["[DND] JZB Test Spell Channel"] = {
381309,
},
["[DNT] Channel: Read Floating Book (Dragon)"] = {
381314,
},
["[DND] JZB Test Spell Application Tracker"] = {
381316,
},
["Gnollzelt aufbauen"] = {
381318,
398162,
398308,
},
["Suchstrahl FUNKTIONIERENDE KANALISIERUNG"] = {
381324,
},
["Weapons in Mammoth Visual (DNT)"] = {
381325,
},
["[DNT] Teleport to Seat of the Aspects"] = {
381326,
},
["Einsatz von 'Zuschlagen' erzwingen"] = {
381327,
},
["[DND] Locked Out"] = {
381330,
},
["Remove lantern aura [DNT]"] = {
381336,
},
["[DNT] Channel Arcane"] = {
381337,
},
["Channel: A.F Kay Eat Cupcake [DNT]"] = {
381338,
},
["Schwelgende Schimmerflügel fangen"] = {
381339,
},
["Schimmerflügelnetz"] = {
381340,
},
["Zaubernder kanalisiert auf Konsole"] = {
381341,
},
["Lathosschockstrahl"] = {
381342,
},
["Hinter der Maske"] = {
381343,
},
["Summon Ice Fishing Pool [DND]"] = {
381348,
},
["[DNT] Pushing Wind - Audio RTPC Aura"] = {
381350,
},
["[DNT] Pushing Wind - Cancel Audio Aura"] = {
381351,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene [DNT]"] = {
381355,
},
["Cancel Aura (DNT)"] = {
381374,
456482,
456672,
456888,
456949,
463809,
1239737,
},
["Training Dummy Aura C [DNT]"] = {
381409,
},
["Scannen"] = {
411566,
438513,
1243306,
},
["Vorrat an drakonischen Delikatessen"] = {
383141,
},
["Scanner Beam SPELL TRIGGER"] = {
381421,
},
["Generic Target Visual [DNT]"] = {
444832,
458405,
1262684,
},
["Breath Fire [DNT]"] = {
381425,
},
["Pillar of Flame Effect [DNT]"] = {
381428,
},
["Aufteilen"] = {
381430,
},
["Start Quest (DNT)"] = {
381433,
381443,
},
["Debug - Print Caster and Target [DND]"] = {
381434,
},
["Chieftain holding Ipko [DNT]"] = {
381435,
},
["[DNT] Teleport to Tyrhold"] = {
381445,
},
["Fishing (Chen Stormstout Pole + Ducky Bobber) [DNT]"] = {
381448,
},
["Aura: Zen Flight [DNT]"] = {
381449,
381456,
},
["Dragonspawn Cast While Moving, Blue [DNT]"] = {
381450,
},
["Grundlagen des Segelns"] = {
381451,
},
["[DNT] Monday Item - Send Event"] = {
381452,
},
["10.0 Explorers - Ch1Q3 - No Quest to Give - Ping Naleidea to Leave"] = {
381457,
},
["Create Yusa's Hearty Stew Recipe (DNT)"] = {
381459,
},
["Dragonspawn Pink Sunlasses  [DNT]"] = {
381465,
},
["Personal Spotlight [DNT]"] = {
381467,
},
["Fohlen packen"] = {
381468,
},
["[DNT] Create Monday Item"] = {
381469,
},
["Hextricktotem"] = {
381470,
},
["Explodierendes Speerfragment"] = {
381586,
},
["[DNT] Ultimate Cover"] = {
381477,
},
["Dracthyr Reaction to Flight Ping [DNT]"] = {
381478,
},
["Dracthyr Reaction to Fire Breathing Ping [DNT]"] = {
381479,
},
["[DNT] Create Thursday Item - Summon Fish - 2"] = {
381480,
},
["[DNT] Create Thursday Item w/ Summon Spell"] = {
381481,
},
["Herabstufen"] = {
381490,
381491,
381492,
381493,
388387,
443223,
443224,
443225,
443226,
445892,
},
["Weckendes Gebrüll"] = {
381497,
381507,
381511,
},
["[DNT] Get Scale"] = {
381498,
},
["Playtest Teleport to Waking Shores"] = {
383007,
},
["Sämtliches Drachenreiten verlernen"] = {
381500,
},
["Drachenreiten lernen"] = {
381506,
381569,
381571,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["Schwere Einschläge"] = {
381535,
381548,
},
["[DNT] Passive Arcane Pedestal Visual"] = {
381541,
},
["[DNT] Create Sunday Item - Summon Toad"] = {
381546,
},
["[DNT] Create Sunday Item"] = {
381551,
},
["Stick in Mouth (DNT)"] = {
381554,
},
["Temporäres Elementargefäß"] = {
381555,
381581,
381715,
381767,
},
["Fokussierte Winde"] = {
381556,
},
["Verderbten Windadler beschwören"] = {
381557,
},
["Quest-Credit für 'Temporäres Elementargefäß'"] = {
381561,
},
["Trüffel sammeln"] = {
381563,
},
["[DNT] Enable Marked for Butchery"] = {
381565,
},
["[DNT] Enable Gash Frenzy"] = {
381566,
},
["[DNT] Enable Bladestorm"] = {
381567,
},
["[DNT] Enable Greater Healing Rapids"] = {
381568,
},
["Erodieren"] = {
381570,
},
["[DNT] 10FX Fire Beam -> STATE_OMNI"] = {
381572,
},
["[DNT] Passive Arcane Energy Visual"] = {
381573,
},
["Magie zerfetzen"] = {
381582,
},
["Kyrakka"] = {
381589,
382478,
382479,
382480,
382520,
382521,
382677,
398294,
398295,
398299,
},
["[DNT] Enable Ult"] = {
381594,
},
["Infernospucke"] = {
1309548,
},
["Plünderobjekte verschwinden lassen"] = {
381612,
},
["Kriegsgleve der Illidari"] = {
381616,
},
["Vielseitigkeit des Diebes"] = {
381619,
},
["Verbesserter Hinterhalt"] = {
381620,
},
["Sparfuchs"] = {
381621,
},
["Wurfpräzision"] = {
381629,
},
["Verbessertes Erdrosseln"] = {
381632,
392401,
392403,
},
["[DNT] In Training Area"] = {
381633,
},
["Heimtückische Gifte"] = {
381634,
},
["Irdenes Ritual"] = {
381635,
386923,
},
["[DNT] Backup Renewed Proto-Drake"] = {
381636,
},
["Tödliche Dosis"] = {
381640,
},
["Mage Portal"] = {
381642,
},
["Inneres Strahlen"] = {
381644,
386405,
},
["Chaotischer Zustand"] = {
381645,
},
["[DND] Elemental Artifact"] = {
381646,
381762,
},
["[DND] Elemental Artifact Turn In"] = {
381648,
381717,
},
["Himmelhochobservatorium"] = {
381651,
},
["Elementarrune"] = {
381656,
},
["Temporalentschleunigung"] = {
381660,
382801,
383726,
396211,
1230569,
},
["Cosmetic - Holding a Log"] = {
381661,
},
["Gleißender Sturm"] = {
381663,
},
["Verstärkendes Gift"] = {
381664,
},
["Cosmetic - Holding a Large Stick"] = {
381665,
},
["Fokussierte Einsicht"] = {
381666,
},
["[DND] Elemental Artifact Interact"] = {
381671,
381763,
396926,
396931,
},
["Mit dem Strom"] = {
381678,
},
["Instabile Energie tragen"] = {
381680,
},
["Beute erlegen"] = {
381681,
},
["Umdrehen"] = {
381682,
},
["Überquellende Lebenskraft"] = {
381684,
381689,
},
["Lebendiger Wirbel"] = {
381701,
384331,
396075,
},
["Instabile Windstöße"] = {
381688,
381980,
388557,
398331,
398335,
},
["Orkanverteidigung"] = {
381690,
},
["Die Kraft ist überwältigend!"] = {
381691,
},
["Stabilisierte Arkanenergie"] = {
381695,
383491,
},
["Event Timer [DNT]"] = {
381696,
},
["10.0 Explorers - Ch1Q4 - Ping Naleidea to Leave"] = {
381697,
},
["Erde-zu-Feuer-Sprungplattformstrahl"] = {
381702,
},
["10.0 Explorers - Ch1Q5 - Ping Naleidea to Leave"] = {
381703,
},
["Cosmetic - Sleep Zzz - Very Small Zs"] = {
381710,
},
["Flunkerchen erschrecken"] = {
381711,
},
["Flunkerchen rauswerfen"] = {
381713,
},
["Traurige Regenwolke"] = {
381714,
},
["Toller Hut"] = {
381719,
},
["Temporary Elemental Vessel Quest Credit"] = {
381718,
},
["[DNT] Vision of the Past"] = {
381722,
389172,
403792,
403960,
408613,
},
["Loot Supplies - No Spawn (DNT)"] = {
381723,
},
["[DNT] Summon Rift - 1a - Timelings"] = {
381728,
},
["[DNT] Summon Rift - 1b - Timeling + Quillboar"] = {
381730,
},
["[DNT] Summon Rift - 3a - Corgi"] = {
381733,
},
["[DNT] Summon Rift - 2a - Raptor"] = {
381739,
},
["[DNT] Summon Rift - 4a - Murloc"] = {
381744,
},
["Urzeitliche Bindung"] = {
1279819,
},
["Schätze von Neltharus"] = {
381954,
381955,
381956,
381957,
},
["Seelenstärke der Kalu'ak"] = {
381769,
},
["Fluxschmelze"] = {
381776,
381777,
},
["Flammen des Feuerlords"] = {
381784,
},
["Weiter hinaus"] = {
381787,
},
["Erdgeschoss"] = {
381791,
},
["Feuer-zu-Erde-Sprungangriff"] = {
381792,
},
["Immunitäten der Titanensprungplattform"] = {
381793,
},
["Immunitäten der Titanensprungplattform entfernen"] = {
381794,
},
["Visualisierung der Titanensprungplattform"] = {
381795,
},
["Erde-zu-Feuer-Sprungangriff"] = {
381796,
},
["Rezept der Zoldycks"] = {
381798,
},
["Drachengehärtete Klingen"] = {
381801,
},
["Willkürliches Gemetzel"] = {
381802,
385747,
385754,
},
["[DNT] Dragon Glyph"] = {
381814,
},
["Totem des Verfalls"] = {
382066,
},
["Raszageth Debug - Kill Elementals"] = {
381829,
},
["[DNT] Summon Rift - 2b - Raptor + Timeling"] = {
381831,
},
["[DNT] Summon Rift - 3b - Timelings + Corgi"] = {
381832,
},
["[DNT] Summon Rift - 4b - Timelings + Murloc"] = {
381833,
},
["Plötzliche Stärke"] = {
381836,
},
["Erddetonation"] = {
381837,
},
["[DND] Quest Tracking Data Storage"] = {
381841,
},
["Ice Burrow [DNT]"] = {
381842,
},
["Naleideas Flucht anpingen"] = {
381844,
},
["Unverfroren"] = {
381845,
386270,
},
["Aus der Hüfte"] = {
381846,
},
["[DNT] Wiggly Plant Pully Thing Pull Complete"] = {
381851,
},
["Unterwegs..."] = {
381853,
381854,
381855,
385795,
385796,
385797,
385798,
385799,
385800,
},
["Ehrendryade"] = {
381859,
},
["[DNT]Summon Whelpling"] = {
381861,
381904,
381905,
381906,
381907,
},
["[DNT] Pulling Wiggly Plant Pully Thing - Beam"] = {
381869,
},
["Kultivierung des Himmelsreiters"] = {
381870,
},
["Jagd des Himmelsreiters"] = {
381871,
},
["Zweiter Sitz"] = {
381873,
},
["[DND] Stolen Supplies Target"] = {
381875,
},
["[DNT] Talk to Thomas - Wonders of the World"] = {
381876,
},
["Kampfausdauer"] = {
381877,
},
["Geschickte Manöver"] = {
381878,
},
["[DND] Reclaimed Supplies"] = {
381880,
},
["[DNT] NPC Beam - 2 - UI Override Button"] = {
381886,
},
["[DNT] NPC Beam - 1 - Area Trigger"] = {
381889,
},
["[DNT] Photography Mode - Anim 1"] = {
381890,
},
["[DNT] Photography Mode"] = {
381891,
},
["Ruined Wagon [DNT]"] = {
381896,
},
["Blaster Ping (DNT)"] = {
381897,
},
["Glücklich!"] = {
381899,
},
["[DNT] Rira Energy Controller"] = {
381910,
},
["Prevent Kick (DNT)"] = {
381917,
},
["Holding Umbrella [DNT]"] = {
381919,
},
["Mote Disappears [DNT]"] = {
381920,
381963,
},
["Ouroboros"] = {
381921,
387350,
},
["Temporalkonstrukteur"] = {
381922,
},
["Schockdrosselnder Seeleninhalierer"] = {
403879,
},
["Create Air Soul (DNT)"] = {
381925,
},
["Create Earth Soul (DNT)"] = {
381926,
},
["Create Fire Soul (DNT)"] = {
381927,
},
["Create Frost Soul (DNT)"] = {
381928,
},
["Magmakammer"] = {
381932,
381933,
},
["Blitzender Einschlag"] = {
381936,
},
["[DNT] Ping Celormu 1"] = {
381942,
},
["[DNT] Ping Celormu 2"] = {
381943,
},
["[DNT] Ping Celormu 3"] = {
381944,
},
["Leykrank"] = {
381947,
385973,
},
["[DNT] NPC Beam - 3 - Cancel Auras"] = {
381948,
},
["[DNT] TEST Pose Anim Kits"] = {
381961,
},
["[DNT] Teleport to Titan Door"] = {
381970,
},
["Defeated [DNT]"] = {
381972,
},
["Channel: Sandstorm [DNT]"] = {
381975,
},
["Perched Sideways on Tree (DNT)"] = {
381976,
},
["Manifest Evil Presence"] = {
381977,
},
["[DNT] Dragonspawn Casting - Crate Hold"] = {
381979,
384599,
},
["[DNT] Path Marker"] = {
381981,
383148,
388096,
398923,
},
["In Range of Dragonspawn Yelling [DNT]"] = {
381983,
},
["Präzise Stiche"] = {
381985,
},
["Alchemical Breakthrough Bonus Potions (DNT)"] = {
381986,
},
["Alchemical Breakthrough Bonus Phials (DNT)"] = {
381987,
},
["Pfeilschneller Schlitzer"] = {
381988,
},
["Großer Wurf"] = {
381989,
},
["Talentierte Tötung"] = {
381990,
},
["10.0 Explorers - Ch1Q3 - Naleidea Offers Next Steps and then Leaves"] = {
381992,
},
["10.0 Explorers - Ch1Q4 - Naleidea Offers Next Steps and then Leaves"] = {
381994,
},
["10.0 Explorers - Ch1Q5 - Naleidea Offers Next Steps and then Leaves"] = {
381995,
},
["Reunion Scene (DNT)"] = {
381997,
},
["Otter Water Jump (DNT)"] = {
381999,
},
["Versengendes Schnappen"] = {
382002,
},
["Quaking Cavern [DNT]"] = {
382004,
},
["Cave In [DNT]"] = {
382006,
},
["Abandon Q66729 (DNT)"] = {
382014,
},
["Streicheln..."] = {
382016,
},
["Schleierberührt"] = {
382017,
},
["Gezeitenüberschuss"] = {
382018,
},
["Verbesserte Waffe der Flammenzunge"] = {
382027,
382028,
},
["Wassertotemmeisterschaft"] = {
382030,
},
["Rannan verbessert die I.R.R.E."] = {
382031,
},
["Echokammer"] = {
382032,
},
["Wogende Schilde"] = {
382033,
},
["S.P.A.M."] = {
382034,
},
["Summon Tinnak [DND]"] = {
382037,
},
["Wogende Elemente"] = {
382042,
382043,
},
["Anhaltende Wellen"] = {
382046,
},
["Quest Controls [DNT]"] = {
382057,
},
["Vorfall in Uldaman"] = {
382059,
},
["Luftverteidigung"] = {
382060,
},
["Befehl: Suchen"] = {
382061,
382070,
382077,
382121,
384982,
},
["Summon: Survey Disc [DNT]"] = {
382063,
},
["Croaker Name Override [DNT]"] = {
382064,
},
["Flunkfass rauswerfen"] = {
382065,
},
["Raufendes Flunkerchen"] = {
382068,
},
["Läutende Energien"] = {
382074,
},
["Summende Energien"] = {
382075,
},
["Singende Energien"] = {
382076,
},
["Erdzeichen der Inkarnation"] = {
382078,
},
["Frostzeichen der Inkarnation"] = {
382079,
},
["Feuerzeichen der Inkarnation"] = {
382080,
},
["Von Erde inspiriert"] = {
382081,
},
["Von Frost inspiriert"] = {
382082,
},
["Von Flamme inspiriert"] = {
382083,
},
["Eidschwörer der Primalisten"] = {
382085,
},
["Elektrifizierte Schocks"] = {
382086,
382089,
},
["Improve Harpoon Rope [DND]"] = {
382088,
},
["Alchemistisch inspiriert"] = {
382093,
},
["Erschütternde Kraft"] = {
382094,
},
["Zorn des Sturms"] = {
382098,
396006,
},
["Weeding [DNT, UNUSED]"] = {
382099,
},
["Eitriger Splitter"] = {
385838,
},
["Geysirschleuder"] = {
382115,
},
["Götze des reinen Verfalls"] = {
388606,
},
["[DNT] The Duck's Hat"] = {
382117,
},
["Aufwiegelndes Signollfeuer"] = {
395874,
395875,
},
["Köder für scheue Kreaturen"] = {
383132,
442652,
},
["Rückstoß abbrechen"] = {
382138,
},
["Egg Sparkles [DNT]"] = {
382158,
},
["Jagdtrupp beschwören"] = {
382163,
382164,
},
["[DNT] Pose"] = {
382165,
},
["[DND] Reclaimed Supplies Credit"] = {
382166,
},
["Partyflunk"] = {
382170,
},
["Schafe treiben"] = {
382176,
},
["Arkanes Zermalmen"] = {
1230093,
},
["Kleintierfestmahl erschaffen"] = {
382180,
},
["Drohende Düsternis"] = {
382182,
},
["Behandelt"] = {
1261058,
},
["Macht suchen"] = {
382188,
},
["Gefräßigen Wind beschwören"] = {
382189,
},
["Verbündete suchen"] = {
382190,
},
["Verbesserte urzeitliche Welle"] = {
382191,
},
["Gefahr suchen"] = {
382192,
},
["Untersuchungsscheibe"] = {
382193,
},
["Wolfsaffinität der Ahnen"] = {
382197,
},
["Jump: Dragonriders (JDA)"] = {
382199,
},
["Start RTC: Dragonriders [DNT]"] = {
382200,
},
["Totemische Konzentration"] = {
382201,
1249675,
},
["Jump Down (JDA)"] = {
382203,
},
["Jump: Djaradin (JDA)"] = {
382204,
},
["Jump: Primalists (JDA)"] = {
382205,
},
["Start RTC: Djaradin [DNT]"] = {
382206,
},
["Start RTC: Primalists [DNT]"] = {
382207,
},
["Clear CDs [DNT]"] = {
382210,
382211,
},
["~Summon Plague Ejector - Aura - Cancel"] = {
382213,
},
["Winde von Al'Akir"] = {
382215,
382216,
},
["Breites Stampfen"] = {
382233,
},
["Tödlichkeit"] = {
382238,
1259922,
},
["Kaltblütiger Killer"] = {
382245,
},
["Brennendes Buch"] = {
382248,
},
["[DNT] Crystal Beam - East - 2 - UI Override Button"] = {
382254,
},
["[DND] Winter Veil Tree Area Trigger"] = {
382255,
},
["Arkanes Entstauben"] = {
382259,
},
["Behände Beinarbeit"] = {
382260,
},
["Dummy aura - argali clone applies aura that is despawn timer, 10 sec [DNT]"] = {
382263,
},
["Temporaler Diebstahl"] = {
382279,
},
["Vehementer Ansturm"] = {
382265,
382267,
382274,
382276,
382277,
382278,
},
["Protodrachen bändigen, Regeneration"] = {
382271,
},
["[DNT] Console Activate"] = {
382273,
},
["[DNT] Spark Waiting"] = {
382283,
},
["[DNT] Flag Achievement Tracking Quest"] = {
382284,
},
["[DNT] Summon Trilvarus"] = {
382285,
},
["Flagge platzieren"] = {
382287,
388269,
1275626,
},
["Kartografenflagge"] = {
382288,
},
["Geistesgegenwärtig"] = {
382297,
},
["[DNT] Ritual Olias Rivershaw"] = {
382304,
},
["Arkanokristallisiert"] = {
382963,
},
["Erwachen der Ahnen"] = {
382309,
},
["Fisher Photo Eligibility [DNT]"] = {
382313,
382314,
},
["Verbesserte Waffe der Lebensgeister"] = {
382315,
},
["Urzeitliche Dekonstruktionsladung"] = {
386507,
},
["Geschossschleudertrieb"] = {
385939,
385942,
386127,
386136,
},
["Hochleistungsthermoscanner"] = {
386156,
386157,
386158,
386159,
},
["R.E.T.T.E.R."] = {
385817,
385819,
385820,
394109,
394114,
},
["Kreatureinäscherungskanister"] = {
386768,
386771,
386776,
386790,
386792,
},
["L.O.C.K.V.O.G.E.L."] = {
386273,
386313,
},
["Raumkrümmende Haftgranate"] = {
384535,
384536,
384537,
386551,
},
["Gravitationsverschieber"] = {
384496,
384501,
384516,
384519,
},
["Diverse Sicherungen"] = {
382345,
},
["Magazin mit heilenden Pfeilgeschossen"] = {
385347,
},
["Gravitationsverschieber mit Zielhilfe"] = {
386584,
386587,
386589,
},
["Endloser Nadelhaufen"] = {
386324,
386365,
386367,
},
["Schrott durchwühlen"] = {
382374,
},
["Handvoll Serevitbolzen"] = {
382375,
},
["Schockfederspule"] = {
382376,
},
["Dauerbrennersprengpulver"] = {
382377,
},
["Eingefettete Zahnräder"] = {
382378,
},
["Bogenlichtkondensator"] = {
382379,
},
["Verstärktes Maschinenchassis"] = {
382380,
},
["Gyroskopisches Kaleidoskop"] = {
385765,
385860,
385885,
385886,
385891,
385892,
},
["Conversation Aura: Talk/Point/Roarr [DNT]"] = {
382409,
},
["Black Dragon Ghost Cosmetic [DNT]"] = {
382420,
},
["Rubinharpune"] = {
382429,
},
["Heiligung"] = {
432977,
433671,
},
["[DND] Tool Visual"] = {
382432,
},
["Fäulnisrufendes Totem"] = {
382435,
},
["Porcupine Hide Emote [DNT]"] = {
382438,
},
["Fäulnisruf"] = {
382444,
},
["[DNT] Launch Boulder"] = {
382451,
},
["[DNT] Warn Flyer"] = {
382453,
},
["[DNT] Tuskarr Kite Master"] = {
382456,
},
["[DNT] Olias Finish Ritual"] = {
382457,
},
["[DNT] Hit by Rock"] = {
382464,
},
["Werkzeug mit Energie versorgen"] = {
382465,
},
["Eins mit den Inseln"] = {
382466,
},
["[DNT] Summon Spark"] = {
382467,
},
["[DNT] Spark Maintain"] = {
382468,
},
["[DNT] Investigate Spark"] = {
382469,
},
["Schaf läuft weg"] = {
382470,
383566,
},
["Axebeak Holding Fruit [DNT]"] = {
382472,
},
["[DNT] Luna Periodic Test"] = {
382473,
},
["10.0 Quest - Plains - Toy - Rock of Appreciation - Summon - Feast of Appreciation - Feast"] = {
382475,
},
["Lebender Fluss"] = {
382482,
},
["[DNT] Cancel Follow"] = {
382485,
382491,
},
["[DNT] Pandaren Kite Master"] = {
382486,
},
["Cosmetic: Wind Vortex [DNT]"] = {
382487,
385937,
},
["Foliant von Antonidas"] = {
382490,
},
["Foliant von Rhonin"] = {
382493,
},
["Channel: Earth to Multiple Targets [DNT]"] = {
382494,
},
["Cosmetic: Earth State [DNT]"] = {
382495,
},
["Anomalieerkennung, Version I"] = {
382498,
382499,
},
["Target Objects [DNT]"] = {
382500,
},
["Mechanismusumgehung"] = {
382501,
382502,
},
["Finstere Mischung"] = {
382504,
},
["Toddy's Torch [DNT]"] = {
382510,
},
["Schattenhaftes Ende"] = {
382511,
},
["Verbessertes Schwäche finden"] = {
382512,
},
["Spurlos"] = {
382513,
},
["Furiose Schläge"] = {
382529,
390354,
},
["[DNT] Scaps Pot Stuck on Head"] = {
382531,
},
["Vehicle Defense (DNT)"] = {
382535,
},
["[DNT] Ooze Explosion"] = {
382540,
},
["Primalist Death [DNT]"] = {
382544,
421410,
},
["Tharohn kanalisiert auf Konsole"] = {
382546,
},
["Mit Energie versorgtes Werkzeug"] = {
382547,
},
["[DNT] Charged Focus"] = {
382548,
},
["Heilender Schmerz"] = {
382549,
382551,
},
["Verstreichende Jahreszeiten"] = {
382550,
},
["Verbesserte Eisenborke"] = {
382552,
},
["Wutsturm"] = {
382555,
382556,
},
["Vorübergehend befriedet"] = {
382557,
},
["Egg Wagon Post Summon Ping [DNT]"] = {
382560,
},
["Sad Kits [DNT]"] = {
382562,
},
["Käfersturm"] = {
382570,
382572,
},
["Segen von Tyr"] = {
382573,
382578,
},
["Wimpernschlagschuss"] = {
382598,
384287,
},
["Kürschnern"] = {
382602,
1224824,
1252077,
1252078,
1257708,
1257712,
1258233,
1258234,
1282286,
},
["Summons Wind Eagles (DNT)"] = {
382603,
},
["Geistberührt"] = {
382605,
},
["Camera Use Silence [DNT]"] = {
382608,
},
["[DNT] Conversation Ping"] = {
382610,
393409,
422472,
427571,
448289,
465441,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 1)"] = {
382619,
},
["[DNT] Ping Boat 1"] = {
382626,
},
["[DNT] Dropping Bronze Crystal"] = {
382629,
},
["Start Flowers Conversation [DNT]"] = {
382631,
},
["Start Seeds Conversation [DNT]"] = {
382633,
},
["Start Fruit Conversation [DNT]"] = {
382636,
},
["[DNT] Chance to Start Conversation"] = {
382641,
},
["Kill Credit: Deaddrop Dropped [DNT]"] = {
382643,
},
["Wirbelnder Gewittersturm"] = {
1250024,
},
["Cosmetic - Bear Swipe (DNT)"] = {
382659,
},
["Channel: Hold Dragon Tablet (+Broom) [DNT]"] = {
382660,
},
["Channel: Control Magical Tools (Arcane) [DNT]"] = {
382661,
},
["[DNT] Spark Transition"] = {
382664,
},
["Lightning Beam (DNT)"] = {
382665,
},
["Arcane Beam (DNT)"] = {
382666,
},
["Raszageths Geschoss"] = {
382668,
},
["Raszageth Ping (DNT)"] = {
382669,
},
["Windstoßpfeil"] = {
386023,
386035,
392151,
},
["Storm Sphere (DNT)"] = {
382672,
382675,
},
["Storm Target Ping (DNT)"] = {
382674,
},
["Rubinwelpen beschwören"] = {
382680,
382681,
},
["[DNT] Tuskarr kid wearing gnoll backpack"] = {
382689,
},
["[DNT] Trainee Spawn RP"] = {
382690,
},
["Set Health 33%, Stop Regen - Self [DNT]"] = {
382691,
1224455,
},
["[DNT] Gnoll Kid Wear Glasses"] = {
382693,
},
["Bollwerkschmettern"] = {
382696,
},
["World RP Complete"] = {
382697,
382698,
383099,
393794,
394086,
394089,
},
["End of RTC: Raszageth [DNT]"] = {
382699,
},
["World RP Restriction Aura"] = {
382703,
},
["World RP Cancel Aura"] = {
382706,
},
["Kartenset: Abklingzeit aktiv"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["[DNT] Call for help"] = {
382722,
},
["Drachenfruchtenergie"] = {
382733,
},
["Luftwache"] = {
382734,
},
["Verstärkung durch Zorig"] = {
382736,
},
["Defensivreflexe"] = {
382741,
},
["Überrumpeln"] = {
382742,
385907,
430035,
},
["[DNT] Start Conversation 2"] = {
382743,
},
["[DNT] Chance to Start Conversation 2"] = {
382744,
},
["DNT Sanity Check Voracious Hunger"] = {
382745,
},
["Verbesserte Main Gauche"] = {
382746,
},
["Schmieriges Peitschen"] = {
382749,
},
["Manasüchtig"] = {
382750,
},
["[DNT] Anti-Air in Range"] = {
382751,
401267,
},
["Dunkelmondkartenset: Allgemeine Abklingzeit aktiv"] = {
382752,
},
["Temporal Attunement [DNT]"] = {
382754,
382770,
},
["Zorig beschwören"] = {
382757,
},
["Conversation Aura: Talk Only [DNT]"] = {
382759,
},
["Conversation Amongst Everyone!"] = {
382760,
},
["Netz auswerfen"] = {
382762,
},
["Zerschmetternde Kraft"] = {
382764,
},
["Töten und reden!"] = {
382769,
},
["Tot, aber verliebt!"] = {
382771,
},
["[DNT] Door Beam - 1 - Area Trigger"] = {
382772,
},
["[DNT] Door Beam - 2 - UI Override Button"] = {
382773,
},
["[DNT] Anti-Air Marker"] = {
382774,
},
["Create Fabric Scrap Conversation 1 [DNT]"] = {
382775,
},
["Schützender Nebel"] = {
382777,
412972,
},
["Brennende Rinde"] = {
382778,
},
["Create Conversation [DNT]"] = {
382779,
383968,
409806,
410062,
410064,
410187,
467309,
467310,
1270647,
1306926,
},
["[DNT] Cancel Zorig Summons"] = {
382781,
},
["Transform: Visage -> Dragon (Red) [DNT]"] = {
382784,
382785,
},
["Verfallklauen"] = {
382787,
},
["Tötet sie mit Liebe!"] = {
382789,
},
["Arkane Kanalisierung des Arkanpflegers"] = {
382793,
},
["Ruhlose Bande"] = {
382794,
394801,
},
["Scene: Dragons Arrival [DNT]"] = {
382797,
},
["Welkende Ansteckung"] = {
382798,
},
["Akkumulierte Abschirmung"] = {
382800,
},
["Signal Flare (Red Dragon) [DNT]"] = {
382804,
},
["Wrathion & Ebyssian 01"] = {
382815,
},
["Wrathion & Ebyssian 02"] = {
382816,
},
["Summon Lillistrazsa [DNT]"] = {
382818,
382819,
},
["Windgesegnet"] = {
382821,
},
["Temporale Hast"] = {
382824,
382826,
384360,
},
["Tyrholdleitung"] = {
382825,
},
["Glücksente eskortieren"] = {
382828,
},
["Summon Lunker (BIGGER Lava)"] = {
382831,
},
["Cosmetic - Breath Bubbles (Bigger)"] = {
382834,
},
["Feuer-Ass"] = {
382835,
},
["Metzeln"] = {
382836,
1300243,
1300244,
},
["Feuer-Zwei"] = {
382837,
},
["Feuer-Drei"] = {
382838,
},
["Feuer-Vier"] = {
382839,
},
["Feuer-Fünf"] = {
382840,
},
["Feuer-Sechs"] = {
382841,
},
["Feuer-Sieben"] = {
382842,
},
["Feuer-Acht"] = {
382843,
},
["Frost-Ass"] = {
382844,
},
["Frost-Zwei"] = {
382845,
},
["Frost-Drei"] = {
382846,
},
["Frost-Vier"] = {
382847,
},
["Frost-Fünf"] = {
382848,
},
["Frost-Sechs"] = {
382849,
},
["Frost-Sieben"] = {
382850,
},
["Frost-Acht"] = {
382851,
},
["Erd-Ass"] = {
382852,
},
["Erd-Zwei"] = {
382853,
},
["Erd-Drei"] = {
382854,
},
["Erd-Vier"] = {
382855,
},
["Erd-Fünf"] = {
382856,
},
["Erd-Sechs"] = {
382857,
},
["Erd-Sieben"] = {
382858,
},
["Erd-Acht"] = {
382859,
},
["Luft-Ass"] = {
382860,
},
["Luft-Zwei"] = {
382861,
},
["Luft-Drei"] = {
382862,
},
["Luft-Vier"] = {
382863,
},
["Luft-Fünf"] = {
382864,
},
["Luft-Sechs"] = {
382865,
},
["Luft-Sieben"] = {
382866,
},
["Luft-Acht"] = {
382867,
},
["Erdspalter"] = {
382868,
382870,
384960,
385193,
385339,
388095,
392115,
395904,
1217562,
1217563,
1217584,
1217603,
1299145,
},
["Cannon Sphere (DNT)"] = {
382869,
},
["Arkankanone"] = {
382871,
},
["Unlock Chest Object [DNT]"] = {
382873,
398607,
405385,
},
["[DNT] Generic Pick a Spell by Random Luck"] = {
382874,
},
["Set Health 5%, Stop Regen - Self [DNT]"] = {
382875,
},
["Temporalversetzt"] = {
382879,
},
["Stück Kuchen"] = {
382882,
},
["Verfall entziehen"] = {
382887,
},
["Erfreut!"] = {
382885,
},
["Transform: Dragon -> Visage (Red) [DNT]"] = {
382892,
382893,
},
["Einhandwaffenspezialisierung"] = {
382895,
},
["Zweihandwaffenspezialisierung"] = {
382896,
},
["Transform: Visage -> Dragon (Blue) [DNT]"] = {
382898,
382901,
},
["Steria Knock Down [DNT]"] = {
382899,
},
["Beidhändigkeitsspezialisierung"] = {
382900,
},
["[DNT] Start Conversation 3"] = {
382902,
},
["[DNT] Chance to Start Conversation 3"] = {
382903,
},
["Transform: Visage -> Dragon (Black) [DNT]"] = {
382905,
382917,
},
["Water Elemental Visual [DNT]"] = {
382906,
},
["[DNT] Kill Credit - Sundered Flame Clue Found"] = {
382907,
},
["Gebäude erbauen"] = {
382911,
},
["Defense Cleanup (DNT)"] = {
382914,
},
["Transform: Visage -> Dragon (Green) [DNT]"] = {
382918,
382919,
},
["Transform: Visage -> Dragon (Bronze) [DNT]"] = {
382920,
382921,
},
["Einschränkungsaura"] = {
382922,
385758,
},
["Transform: Visage -> Dragon (Generic) [DNT]"] = {
382923,
382924,
},
["Transform: Dragon -> Visage (Blue) [DNT]"] = {
382926,
382927,
},
["Transform: Dragon -> Visage (Black) [DNT]"] = {
382928,
382929,
406061,
406062,
},
["Transform: Dragon -> Visage (Green) [DNT]"] = {
382930,
382931,
},
["Transform: Dragon -> Visage (Bronze) [DNT]"] = {
382933,
382934,
},
["Set Health 50%, Stop Regen - Self [DNT]"] = {
382935,
},
["Transform: Dragon -> Visage (Generic) [DNT]"] = {
382936,
382937,
},
["Lehren der Anpassung"] = {
382938,
},
["[DNT] Follow Me"] = {
382942,
},
["Gewandt und erfahren"] = {
382944,
383295,
389308,
},
["Abwehr der Ahnen"] = {
382947,
},
["Durchschlagende Herausforderung"] = {
382948,
},
["[DNT] Sound - Force Anim Fidget Test"] = {
382951,
},
["Kill Credit: Majordomo [DNT]"] = {
382952,
},
["Conversation Aura: Talk/Point [DNT]"] = {
382955,
},
["Fishing KID"] = {
382962,
},
["Test Spell - Trigger"] = {
382964,
},
["Sondieren von Kul Tiras und Zandalar"] = {
382973,
},
["Sondieren von Legion"] = {
382975,
},
["Sondieren von Pandaria"] = {
382977,
},
["Sondieren des Kataklysmus"] = {
382978,
},
["Sondieren von Nordend"] = {
382979,
},
["Sondieren der Scherbenwelt"] = {
382980,
},
["Mahlen der Dracheninseln"] = {
382981,
},
["Mahlen der Schattenlande"] = {
382982,
},
["Channel: Earth Pool + Throw Gems [DNT]"] = {
382983,
},
["Mahlen von Kul Tiras und Zandalar"] = {
382984,
},
["Mahlen von Legion"] = {
382986,
},
["Mahlen von Draenor"] = {
382987,
},
["Mahlen von Pandaria"] = {
382988,
},
["Mahlen des Kataklysmus"] = {
382989,
},
["Mahlen von Nordend"] = {
382990,
},
["Mahlen der Scherbenwelt"] = {
382991,
},
["Channel: Earth Pool + Throw Gems - Missile [DNT]"] = {
382992,
},
["Klassisches Mahlen"] = {
382994,
},
["Klassisches Sondieren"] = {
382995,
},
["Exclusion Aura [dnt]"] = {
382999,
383000,
383001,
},
["Exclusion Aura Cancel [dnt]"] = {
383002,
383003,
383004,
},
["Kill Credit: Infirmary Firmed [DNT]"] = {
383006,
},
["Elementare Umkreisung"] = {
383010,
},
["Schöpfungskern"] = {
383012,
},
["Beruhigende Winde"] = {
383020,
395129,
},
["Channel: Bronze Beam to Target (From Base to Base) [DNT]"] = {
383021,
},
["Zeitsturz"] = {
383022,
},
["Spin! [DNT]"] = {
383023,
},
["time trouble [DNT]"] = {
383024,
},
["Warning: Sendrax Despawned [DNT]"] = {
383028,
},
["Lethanak's Sword [DNT]"] = {
383035,
},
["Ping: Convo 2 [DNT]"] = {
383036,
},
["Ping: Convo 3 [DNT]"] = {
383037,
},
["Strange Whispers [DNT]"] = {
383038,
383042,
},
["Seltsames Flüstern"] = {
383039,
},
["Whispers [DNT]"] = {
383040,
383041,
394996,
394997,
394998,
394999,
},
["Konstruktionsfenster: Wachsender Vorrat an drakonischen Delikatessen"] = {
383064,
},
["Aura: Jeb's Climbing Gear [DNT]"] = {
383066,
},
["Tobendes Geschwister"] = {
383067,
},
["Geschwisterliche Solidarität"] = {
383068,
},
["Play RTC: Alexstrasza Meet [DNT]"] = {
383074,
},
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["Barbarentraining"] = {
383082,
},
["Gefängnis zerstören"] = {
383083,
},
["[DND] Quest Complete"] = {
383085,
},
["Köder für Querflossen-Flügelrossfische"] = {
383090,
},
["[DND] Summon Mover"] = {
383091,
},
["Arkaner Schutz"] = {
383092,
},
["Köder für Inselfinnenschwertfische"] = {
383094,
},
["[DNT] Decay Beam"] = {
383100,
387882,
1315973,
1315999,
},
["[DNT] Decay Channeler"] = {
383109,
},
["Contribute Ingredients - Hoard of Draconic Delicacies (DNT)"] = {
383110,
383111,
383114,
383117,
383118,
383119,
383120,
383122,
383123,
383125,
383126,
383127,
},
["[DNT] RP Ping"] = {
383112,
383134,
383140,
433484,
},
["Schröpfendes Ritual"] = {
383113,
},
["Erschütternde Stöße"] = {
383115,
383116,
383124,
},
["[DNT] Honorary Dryad"] = {
383131,
},
["Geschwinder Flug"] = {
383137,
383437,
383438,
397214,
421983,
},
["Channel: Hold Molten Ore in Tongs [DNT]"] = {
383142,
},
["Vorrat an drakonischen Delikatessen fertiggestellt"] = {
383146,
},
["Verfallsinfusion"] = {
383147,
383156,
383161,
},
["Verbesserte weitreichende Stöße"] = {
383155,
},
["[DNT] Despawn Clones - 2"] = {
383157,
},
["Gesponnenes Gefängnis"] = {
383158,
383752,
},
["Hereinbrechender Tsunami"] = {
383218,
387598,
},
["[DND] Area Trigger Triggered Spell"] = {
383167,
},
["Azurverstärkung"] = {
383168,
},
["Attack1H>Death [DNT]"] = {
383170,
383176,
},
["Salute>SitGround Cycle [DNT]"] = {
383175,
},
["Shout>CustomSpell01 [DNT]"] = {
383179,
},
["ReadyUnarmed>ReadyUnarmed [DNT]"] = {
383180,
},
["Bow>Sleep Cycle [DNT]"] = {
383181,
},
["In Richtung Freiheit graben"] = {
383183,
},
["Conversation Aura: Centaur with Dog [DNT]"] = {
383184,
},
["Mystische Erleuchtung"] = {
383186,
383189,
383190,
384258,
384293,
387721,
387722,
387725,
387727,
},
["Yeti Sitting [DNT]"] = {
383187,
},
["Aufgeladene Sohlen"] = {
383201,
},
["Conversation Aura: Talk/Exclamation [DNT]"] = {
383207,
},
["Dummy Aura - For Sound - Apply Aura [DNT]"] = {
383209,
1222416,
},
["Channel: Read Floating Book (Dragon) (RedFX) [DNT]"] = {
383210,
},
["Dummy Aura - For Sound - Cancel Aura [DNT]"] = {
383211,
},
["Bedauerlich satt"] = {
383212,
},
["Khadgar Beam (DNT)"] = {
383214,
},
["Channel: Hold Planter [DNT]"] = {
383215,
},
["Berauschende Hiebe"] = {
383219,
383226,
391960,
391962,
},
["Churnbelly Tea Vomit Effect (DNT)"] = {
383220,
383221,
},
["Schnelle Gerechtigkeit"] = {
383228,
},
["Schneckenexplosion"] = {
383229,
},
["[DND] Mover Periodic and Visual"] = {
383230,
},
["[DNT] AIcast Throw Rock"] = {
383234,
383239,
383246,
},
["See Time Capsule [DNT]"] = {
383244,
},
["Temporalenergie kanalisieren"] = {
383245,
},
["Conversation Aura: Talk/Roar/Laugh [DNT]"] = {
383247,
},
["[DNT] Summon Bronze Crystal Chunks - 4a"] = {
383248,
},
["Roar>Laugh [DNT]"] = {
383250,
},
["[DNT] Summon Bronze Crystal Chunks - 2a"] = {
383251,
},
["[DNT] Summon Bronze Crystal Chunks - 1"] = {
383252,
},
["[DNT] Weapon Rack Selector"] = {
383253,
},
["[DNT] In Gauntlet"] = {
383255,
},
["Gut bewaffnet"] = {
383257,
},
["[DNT] Summon Bronze Crystal Chunks - 2b"] = {
383258,
},
["Schneller Kreuzfahrer"] = {
383259,
},
["[DNT] Summon Bronze Crystal Chunks - 2c"] = {
383260,
},
["Klinge der Verurteilung"] = {
383263,
},
["Bakar beschwören"] = {
383265,
383266,
396382,
396385,
},
["Dragon Riding: AdvFlyRoll [DNT]"] = {
383267,
},
["Tuskarrdingi"] = {
383279,
},
["[DNT] Gauntlet Controller Aura"] = {
383273,
},
["Ohuna beschwören"] = {
383277,
383278,
388720,
388763,
},
["Unerkannte Gelegenheit"] = {
383281,
},
["Roten Drachen beschwören"] = {
383285,
},
["Brut des Blutes"] = {
383287,
385703,
385704,
1265406,
},
["[DNT] Summon Sled"] = {
383288,
383289,
392313,
404692,
404702,
466136,
},
["Sensenschwünge"] = {
383293,
},
["Schlitten beschwören, zurücksetzen"] = {
383294,
},
["Kritisches Denken"] = {
383297,
389306,
392776,
},
["Geschmolzenes Brandmal"] = {
421597,
421606,
},
["Floßwellen"] = {
383299,
},
["Verbesserte Waffe des Mahlstroms"] = {
383303,
},
["Create Time Capsule [DNT]"] = {
383306,
},
["Verstärkte Bewaffnung"] = {
383308,
},
["Obsidiantruhe"] = {
383309,
},
["[DNT] Kid Ride Sled (with you)"] = {
383318,
},
["Kecker Drachenreiter: Reiter"] = {
383319,
},
["Kind beschwören"] = {
383320,
},
["[DND] Summon Visual"] = {
383321,
},
["Tollkühner Drachenreiter: Reiter"] = {
383326,
},
["Auf Transportmittel"] = {
383330,
},
["Innere Anmut"] = {
383334,
383335,
},
["Triumphale Tapferkeit"] = {
383338,
},
["Verwegener Drachenreiter: Reiter"] = {
383348,
},
["Dragon Riding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
383349,
},
["Unerschöpfliche Energie"] = {
383352,
},
["[DNT] Kill Credit - Wounded Soldier Healed"] = {
383355,
},
["[DNT] Giant Despawn"] = {
383357,
},
["Aufladungen für Himmelsreiten"] = {
383359,
},
["Smaragdwelpen beschwören"] = {
383364,
383370,
},
["Azurwelpen beschwören"] = {
383365,
383372,
},
["Ausstiegsüberschreibung"] = {
383368,
},
["Schneeball werfen!"] = {
383369,
},
["Gyrokoptersteuerung"] = {
383371,
386969,
},
["Time Portal [DNT]"] = {
383373,
383393,
383400,
383413,
},
["Gulasch der Qalashi"] = {
383374,
383376,
383403,
},
["Klon"] = {
383375,
1243495,
},
["Böses Selbst"] = {
383377,
383398,
383408,
383589,
},
["Küste des Erwachens"] = {
383382,
455269,
},
["Verrottende Woge"] = {
383385,
383390,
},
["Azurblaues Gebirge"] = {
383386,
455268,
},
["Spürt das Brennen"] = {
383391,
383395,
},
["[DNT] Centaur Hyped"] = {
383402,
},
["Celebration [DNT]"] = {
383411,
469971,
},
["Exposition - Area Trigger [DNT]"] = {
383417,
},
["Ureiselementar"] = {
383422,
},
["Dracthyr Wings Close [DNT]"] = {
383425,
},
["Magisches Schnappen"] = {
383426,
},
["Kristallsammlerverbindung"] = {
383431,
},
["Versiegelnde Flammen"] = {
383432,
383433,
383435,
},
["R.A.D. Kill bunny"] = {
383436,
},
["Stumpfe Gewalt"] = {
383442,
},
["Welpentraining"] = {
383450,
383453,
383475,
383483,
},
["Dragonriding: AdvFlyFlapBig [DNT]"] = {
383464,
},
["R.A.D.D.E.R. Kill bunny"] = {
383467,
},
["Belebender Furor"] = {
383468,
385174,
},
["Statische Fesseln"] = {
383477,
},
["Wildtrüffel"] = {
383480,
383487,
},
["Böses zerschmettern"] = {
383488,
},
["[DNT] Ping Dragon"] = {
383494,
},
["[DNT] Dragon Crystal Reverse Missile - West"] = {
383495,
},
["Ermächtigter Sturm"] = {
383496,
387191,
391713,
},
["Böses zerschmettert"] = {
383497,
},
["Reaction Minigame (DNT)"] = {
383500,
383505,
398934,
},
["[DNT] Set Health 50%, Stop Regen - Self"] = {
383506,
},
["Taste 01"] = {
383507,
},
["Taste 02"] = {
383508,
},
["Taste 03"] = {
383509,
},
["[DNT] Time Pull Complete - West"] = {
383514,
},
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
},
["Zwitscherrune"] = {
385581,
385582,
385583,
396142,
396143,
396144,
},
["Antler Strike Tree (DNT)"] = {
383537,
},
["Dracthyr Wings Close R ONLY [DNT]"] = {
383553,
},
["Dracthyr Wings Close L ONLY [DNT]"] = {
383559,
},
["[DNT] Push Loot"] = {
383568,
463299,
464882,
469280,
473302,
473498,
473499,
473501,
473717,
1242700,
},
["Vertrag: Handwerkerkonsortium"] = {
454928,
454929,
454930,
},
["Fishing Pool - VFX [DNT]"] = {
383594,
},
["Federlos"] = {
383598,
},
["Umgebender Sturm"] = {
383600,
383601,
},
["Verbessertes Versengen"] = {
383608,
},
["Hastige Hiebe"] = {
383605,
},
["Scheues altes Panzerdon beschwören"] = {
383607,
},
["[DNT]Titan Ward Orb Reactivation Impact"] = {
383609,
},
["WIRBEL REISSEN"] = {
383612,
},
["Scheuen Reifklauenbären beschwören"] = {
383615,
},
["Scheuen alten Slyvern beschwören"] = {
383617,
},
["[DNT] Override Security"] = {
383619,
},
["Scheuen alten Felszahn beschwören"] = {
383620,
},
["Scheue Sturmechse beschwören"] = {
383621,
},
["Scheuen Alphasalamanther beschwören"] = {
383622,
},
["Shiverweb Queen Cosmetic [DNT]"] = {
383623,
},
["Scheuen Magmammutbullen beschwören"] = {
383624,
},
["Duck Alarm [DNT]"] = {
383625,
},
["Scheuen Slyvern beschwören"] = {
383626,
},
["Scheuen Ottuk beschwören"] = {
383627,
},
["Scheuen Steinstarrer beschwören"] = {
383628,
},
["Scheuen Bullen beschwören"] = {
383629,
},
["Scheuen Kristallrücken beschwören"] = {
383630,
},
["Scheuen Hornschreiter beschwören"] = {
383631,
},
["Scheuen Ohuna beschwören"] = {
383632,
},
["Scheuen wilden Bakar beschwören"] = {
383633,
},
["Scheuen Felszahn beschwören"] = {
383635,
},
["Duck Feathers [DNT]"] = {
383636,
},
["Channel: Water Spout [DNT]"] = {
383638,
},
["Scheuen Schnappdrachen beschwören"] = {
383639,
},
["Scheuen Feuerschreckenswind beschwören"] = {
383640,
},
["Scheues Magmammut beschwören"] = {
383641,
},
["Scheuen Lavaphönix beschwören"] = {
383642,
},
["Scheue Donnerechse beschwören"] = {
383643,
},
["Scheuen Protodrachen beschwören"] = {
383644,
},
["Scheuen Vorquin beschwören"] = {
383645,
},
["Scheuen Salamanther beschwören"] = {
383646,
},
["Scheuen Alphaprotodrachen beschwören"] = {
383647,
},
["Serevit aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383649,
},
["Geschmolzene Armee"] = {
383651,
383656,
385831,
},
["Gezügelte Flammen"] = {
383659,
},
["Verbesserte arkane Geschosse"] = {
383661,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting"] = {
383664,
},
["Explosive Brandstiftung"] = {
383665,
},
["Holding Bottles [DNT]"] = {
383667,
},
["[DND] Area Trigger Tripped Impact"] = {
383672,
},
["[DND] Area Trigger Low Display"] = {
383674,
},
["Cosmetic - Cancel -  Reading Book, Dragon Tome, No frills, Sitting"] = {
383678,
},
["Granitatem"] = {
383683,
383688,
},
["Kriegsohuna beschwören"] = {
383690,
},
["Verbesserter Blackout-Tritt"] = {
383695,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting, 20 seconds [DNT]"] = {
383699,
},
["Fatalität"] = {
383703,
},
["Fatales Mal"] = {
383704,
383706,
},
["[DNT] Set Health 75-85%, Stop Regen - Self"] = {
383708,
},
["Eingepfercht"] = {
383717,
403256,
},
["Gefallen"] = {
383718,
},
["[DNT] Kill Credit - Night Elf Healed"] = {
383723,
},
["[DNT] Temporal Deceleration - NPC - 1"] = {
383727,
},
["[DNT] Archmage Cleary Area Trigger"] = {
383732,
},
["Ein Weilchen bleiben"] = {
383734,
383737,
383740,
400903,
404338,
436178,
1258030,
1258037,
1258063,
1277479,
1277521,
1287332,
1287334,
1287635,
1323978,
},
["Artillerie bereit"] = {
383738,
386095,
},
["Schildkrötenexplosion"] = {
383742,
},
["[DNT] Temporal Deceleration - Crystal - 1"] = {
383744,
},
["Staffelei des Künstlers"] = {
383746,
384125,
384544,
385178,
},
["Kurier des Handwerkerkonsortiums beschwören"] = {
383747,
},
["[DNT]Investigate Wards Kill Credit"] = {
383755,
},
["Wirbelwinde"] = {
383756,
},
["Stapelverringerung für 'Wirbelwinde'"] = {
383758,
},
["Bittere Immunität"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["S.E.L.F.I.E."] = {
383771,
},
["Algeth'ar Puzzle Box Trigger"] = {
383777,
},
["[DNT] Dispel Rowdy in small radius"] = {
383778,
},
["Slyvernjungtier streicheln"] = {
383779,
},
["[DNT] Focusing"] = {
383784,
},
["Serevit aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383792,
},
["Drakonium aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383793,
},
["Taivan befehligen"] = {
383794,
},
["Drakonium aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383795,
},
["Khaz'goriterz aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383796,
},
["Khaz'goriterz aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383797,
},
["Lohengebundene Barriere"] = {
1308636,
},
["[DNT] Kill Credit - Crowd Healed"] = {
383806,
},
["Channel: Tinker Titan Orb Seated [DNT]"] = {
383807,
},
["[DNT] Rift Channel"] = {
383808,
},
["Create Conversation - Peppers [DNT]"] = {
383809,
},
["Traumwandeln"] = {
383816,
414271,
428102,
},
["Der Weg zum Überleben?"] = {
383818,
},
["[DNT] Sentry Visuals"] = {
383822,
},
["Den Klan zusammenrufen"] = {
383823,
383824,
},
["In Fishing Hole: River [DNT]"] = {
383826,
},
["Tier 1 Lootable [DNT]"] = {
383827,
386900,
387087,
387100,
},
["Tier 2 Lootable [DNT]"] = {
383828,
386899,
387088,
387099,
},
["Net Cooldown Aura [DNT]"] = {
383829,
386898,
387089,
387098,
},
["Possess Yanikkutte [DND]"] = {
383830,
},
["Transform: Yanikkutte [DND]"] = {
383831,
},
["Possess Korave [DND]"] = {
383834,
},
["Transform: Korave [DND]"] = {
383835,
},
["Beschleunigte Wiederherstellung"] = {
408416,
},
["Taivans Abkühlung"] = {
383847,
},
["Rasender Wutanfall"] = {
383848,
},
["Verbessertes Toben"] = {
383856,
},
["Kräftigendes Niederstrecken"] = {
383857,
383859,
385472,
},
["Hyperthermie"] = {
383860,
},
["Ursprüngliche Gesundheit"] = {
383861,
},
["Tröpfchen beschwören"] = {
383864,
},
["Allumfassendes Urteil"] = {
383876,
403064,
},
["Erbrochenes beschwören"] = {
383878,
},
["Taivan das Hüten befehlen"] = {
383879,
},
["Taivan das Stellen befehlen"] = {
383881,
386972,
},
["Furor des Sonnenkönigs"] = {
383883,
},
["Wütende Waffen"] = {
383889,
388049,
},
["[DNT] Dragonspawn Holding Paper"] = {
383914,
},
["Wilde Rachfeder"] = {
387800,
389407,
},
["Create Nightborne Wine [DNT]"] = {
383924,
383933,
383938,
383943,
383946,
},
["Merithras Wacht zur Schattenzuflucht - Taxi nach unten"] = {
383930,
},
["Schmiede des Erdwächters"] = {
383932,
},
["Schattenzuflucht nach Merithras Wacht, nach oben"] = {
383937,
},
["Heilende Fackel"] = {
383939,
},
["[DNT] Activate All Buildings"] = {
383942,
},
["[DNT] Dragonspawn Painting"] = {
383945,
383973,
},
["Quest End Scene (DNT)"] = {
383947,
},
["Lunedane zur Schattenzuflucht - Taxi nach oben"] = {
383948,
},
["Schattenzuflucht nach Lunedane - Taxi nach unten"] = {
383949,
},
["Ausrüstung der Drachenspiele"] = {
386708,
386709,
386711,
386712,
386713,
},
["Erschütterndes Heulen"] = {
383953,
385479,
385636,
},
["Privates Gespräch"] = {
383961,
383962,
383963,
},
["[DNT] Conversation: Brawl"] = {
383964,
},
["Kriechender Brand"] = {
383967,
},
["Hufhieb"] = {
383976,
},
["Scheuen alten Drachen beschwören"] = {
383987,
},
["Scheuen alten Kaltpelz beschwören"] = {
383988,
},
["Quest starten: Einschränkungsaura"] = {
383990,
},
["Projektion von Tyr beschwören"] = {
383998,
},
["[DNT] Sandy Death"] = {
383999,
384000,
},
["Summon Peppers [DNT]"] = {
384008,
},
["Rohe Zandalichilis"] = {
390482,
},
["Dracthyr Wings Close R ONLY Seated [DNT]"] = {
384010,
},
["Create Charred Peppers [DNT]"] = {
384011,
},
["Fisch aufstocken"] = {
384012,
386887,
},
["Szene: Rennen gegen Gegner"] = {
384013,
},
["Channel: Tinker Titan Orb [DNT]"] = {
384023,
},
["Wildfeders Wasserspritzer"] = {
384025,
},
["Feuersturz"] = {
384033,
384035,
384038,
406689,
},
["Fischrakete"] = {
384034,
},
["Wirken erzwingen: Fischrakete"] = {
384040,
},
["Stratege"] = {
384041,
},
["Teilchenbeschleuniger 2000"] = {
384061,
384735,
385021,
},
["Kernfragmentierung"] = {
384054,
384096,
},
["[DNT] Kill Credit: Get Raw Peppers"] = {
384055,
},
["Zandalari Male Hold Peppers [DNT]"] = {
384059,
},
["Erleuchtete Gedanken"] = {
384060,
},
["Schnelligkeit des Raptors"] = {
384062,
384084,
385469,
},
["Beständige Inbrunst"] = {
384063,
},
["Zermalmender Quarz"] = {
384065,
},
["Fokussierte Lebenskraft"] = {
384067,
},
["Undurchdringlicher Wall"] = {
384072,
},
["Windadlerbegleiter beschwören - Stallmeister"] = {
384075,
},
["Kristallschmettern"] = {
391302,
1251532,
},
["Titanischer Wurf"] = {
384090,
},
["Ansturmzielkreatur"] = {
384093,
},
["Translocation Book Cosmetic"] = {
384094,
},
["Alarmgeschütz 2000"] = {
384119,
384122,
},
["Berserkerschrei"] = {
384100,
384102,
},
["Arkanbarriere unterbrochen"] = {
384101,
},
["[DNT] Reset Counter"] = {
384103,
},
["[DNT] Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
384105,
},
["Schildenergie"] = {
384108,
},
["Abrisswurf"] = {
384110,
394354,
},
["[DNT] Attack"] = {
384123,
384188,
384189,
429624,
1253695,
1253701,
1266152,
1266155,
1266156,
1266164,
1266189,
1287921,
},
["Bis an die Zähne gewappnet"] = {
384124,
},
["[DNT] Detect Scorchling"] = {
384127,
},
["[DNT] Timeline: Primalist RP"] = {
384133,
},
["Interagieren (abgerichtetes Magmammut beschwören)"] = {
384137,
},
["[DNT] Despawn Clones - 1"] = {
384142,
},
["Überquellender Mahlstrom"] = {
384143,
384669,
},
["Fokussierter Mahlstrom"] = {
384146,
},
["Phase Blocker For Walk Back to Original Position [DNT]"] = {
384147,
},
["Wütender Mahlstrom"] = {
384149,
},
["Klone verschwinden lassen"] = {
384155,
425859,
448260,
458807,
464572,
472757,
1230703,
},
["Mentorschaft der Shikaar: Tempo"] = {
384156,
},
["Mentorschaft der Shikaar: Kritischer Trefferwert"] = {
384159,
},
["Wille des Scharfrichters"] = {
384162,
384173,
406937,
406940,
},
["Create Conversation - Spawn Crabs [DNT]"] = {
384164,
},
["Gunst der Ebenen"] = {
384165,
},
["Scene Transition (DNT)"] = {
384167,
},
["Mentorschaft der Shikaar: Vielseitigkeit"] = {
384168,
},
["Mentorschaft der Shikaar: Meisterschaft"] = {
384169,
},
["[DNT]Refti Run Away"] = {
384170,
},
["Gegenstand erstellen: Dämpfe"] = {
384171,
},
["Holding Cooked Meat [DNT]"] = {
384175,
},
["[DNT] Channel Arcane Beam"] = {
384180,
384439,
389643,
},
["Peppers Name Override [DNT]"] = {
384181,
},
["Läuternde Lüfte"] = {
384182,
384281,
384282,
384285,
385440,
},
["[DNT] Channel Staff"] = {
384190,
},
["Vantusrune: Eranog"] = {
384192,
384195,
384200,
384201,
384202,
384203,
},
["Fertigkeit der Shikaarjägerin"] = {
384193,
},
["Glutblitz"] = {
434360,
434362,
434363,
},
["Channel: Read Floating Book (Dragon) (BronzeFX) [DNT]"] = {
384196,
409191,
},
["Ping Dracthyr (DNT)"] = {
384204,
},
["Vantusrune: Terros"] = {
384205,
384206,
384207,
384208,
384209,
384210,
},
["Vantusrune: Der Primalistenrat"] = {
384211,
384212,
384213,
384215,
384216,
},
["Vantusrune: Amirdrassil"] = {
384214,
425358,
},
["Vantusrune: Sennarth, der kalte Atem"] = {
384217,
384218,
384219,
384220,
384221,
384222,
},
["Vantusrune: Dathea, die Aufgestiegene"] = {
384224,
384225,
384226,
384227,
384228,
384229,
},
["Vantusrune: Bruthüterin Diurna"] = {
384230,
384231,
384232,
384233,
384234,
384235,
},
["Vantusrune: Kurog Grimmtotem"] = {
384236,
384237,
384238,
384239,
384240,
384241,
},
["Vantusrune: Raszageth"] = {
384242,
384243,
384244,
384245,
384246,
384247,
},
["10.0 Sound Effect Aura 1 - Strangle - Vehicle Test"] = {
384254,
},
["Talente ändern"] = {
384255,
},
["Magmatopf"] = {
384256,
},
["Kernfragment greifen"] = {
384259,
},
["Schubknopf aktivieren"] = {
384263,
},
["Geerdete Schaltkreise"] = {
384266,
395598,
395599,
395600,
},
["Zurück zur Statue teleportieren"] = {
384274,
400326,
},
["[DNT] Cancel Emerald Grief"] = {
384275,
},
["Kaskadierende Macht"] = {
384276,
},
["Kernfragment"] = {
384278,
},
["[DNT] Dead - Resurrect Aura"] = {
384283,
434445,
},
["[DNT] Arcane Stack Aura"] = {
384288,
},
["Vorräte abliefern"] = {
384297,
384328,
384402,
},
["Zen-Ansturm"] = {
384299,
384301,
384387,
384429,
384504,
384570,
},
["Barfs Hinterhalt"] = {
384302,
384325,
386168,
},
["Mini Pet Heart [DNT]"] = {
384303,
},
["[DNT] Rejuvenation"] = {
384322,
},
["Schnecke rollen"] = {
384323,
384407,
},
["Projection Activates (Cosmetic)"] = {
384324,
385785,
},
["[DNT]Water Elemental Channel Titan Temple"] = {
384326,
},
["Fische an Land, Instakill"] = {
384330,
},
["No NPC Damage Below Override Points% - Test (ERR)"] = {
384335,
},
["OnLunkerr Handler (Harpooned Cosmetic!)"] = {
384339,
},
["Witness Rellen [DNT]"] = {
384342,
384563,
384589,
},
["[DNT]Water  Elementals Throwing Things"] = {
384344,
},
["[DNT] Cauldron Vis"] = {
384345,
},
["Elementarwaffen"] = {
384355,
408390,
},
["[DNT] Time-Crazed"] = {
384381,
},
["Mini-Missgeschick"] = {
384384,
},
["Eisiger Hieb"] = {
384385,
},
["Aura Required [DNT]"] = {
384386,
392824,
446633,
},
["Beobachtet Rellen"] = {
384389,
384564,
384588,
},
["Bogenlichtstromstoß"] = {
384393,
},
["Batterie entfernen"] = {
384394,
384399,
},
["Cancel - Aura Required [DNT]"] = {
384395,
},
["[DNT] Crafting a card"] = {
384398,
},
["Urzeitlicher Mahlstrom"] = {
384405,
},
["Attack2H>CombatWound [DNT]"] = {
384408,
},
["Sparring-Aura: Angriff2H/1H/Wunde/Ausweichen"] = {
384409,
},
["Eat Cooked Meat [DNT]"] = {
384410,
384432,
1217200,
},
["Statikzuwachs"] = {
384411,
384437,
},
["Kill Credit: Energy Captured"] = {
384413,
},
["[DNT] Dismount"] = {
384417,
400324,
434864,
},
["Gegenstand erstellen: Energiegeladene Flasche"] = {
384420,
},
["Wirbelwindwein"] = {
384435,
},
["Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
384436,
},
["[DNT] Cauldron Vis - Cleansed"] = {
384440,
},
["Thorims Anrufung"] = {
384444,
1219461,
},
["Abstammung des Hexendoktors"] = {
384447,
},
["Stehen und angeln"] = {
384458,
},
["Geschichte von Tapionnuq erneut durchleben"] = {
384480,
},
["[DNT] Periodic WS Check"] = {
384482,
386917,
388030,
},
["Majordomus Selistra"] = {
384483,
},
["Cosmetic Spear Stack"] = {
384484,
384488,
},
["Kaugummischuhe"] = {
384485,
},
["Khanenkampf"] = {
384497,
},
["Just JumpCharged"] = {
384500,
},
["[DNT] Ghost Disappear"] = {
384502,
},
["[DNT] Ping Celormu 4"] = {
384505,
418285,
},
["[DNT] Ballista Checked"] = {
384506,
},
["Goldwolke"] = {
384509,
},
["Hold Bucket [DNT]"] = {
384513,
},
["Quest Accept: Cover [DNT]"] = {
384517,
437058,
},
["[DNT] Backup Teleport Item"] = {
384521,
443279,
},
["Segen von Ohn'ahra"] = {
384522,
},
["Titanenfaust"] = {
384524,
},
["Erklärt Euch"] = {
384525,
384526,
384527,
},
["Segen des Behüters"] = {
384560,
},
["Kuscheln"] = {
384533,
397575,
},
["Kilpi füttern"] = {
384538,
},
["Poolpony tragen"] = {
384540,
},
["Kilpi beschwören"] = {
384541,
},
["[DNT] Become Teera"] = {
384542,
},
["Flauschiges Fell"] = {
384543,
},
["Rückstoß durch Ziegenkopfstoß"] = {
384545,
},
["Wirken erzwingen: Ziegenkopfstoß"] = {
384546,
},
["Meeresfrüchte für Kilpi"] = {
384549,
},
["[DNT] Maintain Summon Teera Vehicle"] = {
384551,
},
["Bonuskonfiguration zum Drachenreiten erstellen"] = {
384557,
},
["[DND] Banner Planted Credit"] = {
384559,
},
["Selbstfütterung"] = {
384561,
},
["[DNT] Forge Inspection"] = {
384562,
},
["Vielseitigkeit des Drachenverwüsters"] = {
384565,
},
["[DNT]Sit Ground and Cheer"] = {
384567,
},
["[DNT]Cancel Bottle Drinking Aura"] = {
384572,
},
["Channel: Look Through Spyglass (Undead Female) [DNT]"] = {
384573,
},
["Seeungeheuer beschwören"] = {
384574,
},
["Periodic Damage - Generic [DNT]"] = {
384576,
},
["[DNT] Near the Dim Forge"] = {
384578,
},
["Tödliche Windstöße"] = {
384650,
384654,
},
["Dummy ping [DNT]"] = {
384582,
384593,
386358,
401259,
},
["Unumstößliche Entschlossenheit"] = {
384583,
384986,
},
["Greet Kilpi [DND]"] = {
384586,
},
["Hammer der Djaradin"] = {
384587,
},
["[DND] Summon Planted Banner"] = {
384592,
},
["Blut der Khanswache"] = {
384598,
384605,
},
["Antimagische Bombe"] = {
384595,
384596,
},
["Ready [DNT]"] = {
384600,
},
["[DNT]Earth Elemental Channel Titan Temple"] = {
384602,
},
["Channel: Carry Explorers Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
384603,
},
["Schnecke tragen"] = {
384606,
},
["Tier 1 Rank Testing (DNT)"] = {
384609,
},
["Conversation: Wrathion Getting Ready [DNT]"] = {
384610,
},
["Verzierte Drachenstatue"] = {
384618,
},
["Temporaler Rückschlag"] = {
384617,
},
["Channel: Water Spout and Earth Spikes [DNT]"] = {
384619,
},
["Quakende Attacke"] = {
384621,
},
["Welpling streicheln"] = {
384627,
},
["Alphas Befehl"] = {
384629,
},
["Ruf der Herrin"] = {
384633,
384638,
},
["Geschwindigkeitsbereich durch 'Trampelnde Hufe'"] = {
384639,
},
["Nebel des Verfalls"] = {
384659,
},
["Lähmende Kraft"] = {
384660,
384677,
},
["Granyths robuste Schuppe"] = {
434270,
},
["Berserker: Raserei"] = {
384668,
},
["[DNT] Cosmetic - Sleep Zzz"] = {
384670,
1236801,
1236823,
},
["Berserker: Dschungelpirscher"] = {
384671,
},
["Grassierende Fäulnis"] = {
384672,
},
["Belongings Acquired [DNT]"] = {
384676,
},
["Totem Acquired [DNT]"] = {
384681,
},
["Drakoniumvorkommen"] = {
384688,
},
["Geschmolzenes Drakoniumvorkommen"] = {
384690,
},
["Serevitvorkommen"] = {
384692,
},
["Reiches Drakoniumvorkommen"] = {
384693,
},
["Schmiedekunstspezialisierung erlernt"] = {
384695,
},
["Kristallines Brüllen"] = {
384697,
},
["Alchemiespezialisierung erlernt"] = {
384700,
},
["Verzauberkunstspezialisierung erlernt"] = {
384701,
},
["Ingenieurskunstspezialisierung erlernt"] = {
384702,
},
["Kräuterkundespezialisierung erlernt"] = {
384703,
},
["Juwelierskunstspezialisierung erlernt"] = {
384705,
},
["Kürschnereispezialisierung erlernt"] = {
384708,
},
["Schneidereispezialisierung erlernt"] = {
384709,
},
["[DNT] Check Summon Artisan's Courier"] = {
384712,
},
["[DNT] Summon Lava Snail"] = {
384714,
440027,
},
["Mit Federn bedeckt"] = {
384715,
384920,
386950,
399338,
399340,
399341,
},
["[DNT] Summon Magma Pot"] = {
384718,
},
["[DNT] Summon Hammer"] = {
384719,
},
["Sturmgegner beschwören"] = {
384727,
384729,
},
["Ungewöhnlich, benennt mich um"] = {
384731,
},
["Gewöhnlich, benennt mich um"] = {
384732,
},
["Episch, benennt mich um"] = {
384733,
},
["Smoky poof - Self [DNT]"] = {
384734,
},
["[DNT] Ping Boss"] = {
384737,
412759,
},
["Kraftvoller Wind"] = {
384744,
},
["Vorwärtsschubdüsen"] = {
384745,
},
["Donnerufer beschwören"] = {
384757,
},
["Fokussierte Stöße"] = {
384760,
},
["[DNT] Mirror Image"] = {
384762,
427424,
1217313,
},
["Weggeworfenes Spielzeug tragen"] = {
384769,
},
["Weggeworfenes Spielzeug fallenlassen"] = {
384770,
},
["Wild Arcana Summon (DNT)"] = {
384771,
384772,
},
["Bei Tod: Zufallseffekt von 'Wilde Magie'"] = {
384774,
},
["Kesselforscher"] = {
384785,
384786,
384788,
},
["Dunkelmondkarten sammeln"] = {
384787,
},
["Rasiermesserscharfe Pfeilsplitter"] = {
384790,
385638,
388998,
},
["Gekonnter Beschuss"] = {
384791,
388909,
400456,
},
["Death - instant - self [DNT]"] = {
384793,
},
["Überraschungsseidenraupe"] = {
384794,
},
["Vermeidung des Jägers"] = {
384799,
},
["Trommel reparieren"] = {
384800,
384814,
},
["Resonanzschlüssel"] = {
384802,
},
["[DNT] Ping Soldier to Attack"] = {
384805,
},
["Siegel der Wohltätigkeit"] = {
384815,
},
["[DNT] Humming Crystal 01"] = {
384811,
},
["[DNT] Humming Crystal 02"] = {
384812,
},
["[DNT] Humming Crystal 03"] = {
384813,
},
["Mit dem Essen spielen"] = {
384816,
},
["Lasst mit Euch spielen"] = {
384817,
},
["Zusammenhänge erkennen"] = {
384818,
},
["Slime Chest [DNT]"] = {
384819,
},
["Darkmoon Card Credit"] = {
384822,
},
["Barmherzigkeit des Himmelsreiters"] = {
384824,
388376,
},
["Hyänen rufen"] = {
384827,
384929,
385435,
394536,
394540,
},
["[DND] Crystal Visual"] = {
384833,
},
["Cosmetic Flavor[DNT]"] = {
384835,
1234759,
},
["[DNT] Aura - Rocket Base"] = {
384836,
},
["Spawn Chest [DNT]"] = {
384844,
384846,
390291,
397073,
397074,
401404,
},
["[DNT]Slimed Cub Effect"] = {
384845,
},
["Fischklatscher!"] = {
384853,
384854,
},
["[DND] Enchanted"] = {
384856,
},
["[DNT] Curious Glyph. Remove Item and Cancel Aura (MJS)"] = {
384857,
},
["Kugelbeschuss"] = {
384858,
384859,
384860,
},
["Totem der Sturmwoge"] = {
384881,
384888,
386427,
},
["Sturmwogenblitz"] = {
384883,
},
["Overcharged Tesla Coil Active [DND]"] = {
384884,
},
["Stromdraht durchschneiden"] = {
384885,
384886,
384887,
},
["Totem aufstellen"] = {
384889,
400932,
408697,
},
["Täuschend echte Überbrückungskabel"] = {
447366,
},
["Galoppschuss"] = {
384896,
384898,
384900,
},
["Siegel der Gnade"] = {
384897,
},
["Knochenbolzensalve"] = {
384899,
},
["Create Book [DNT]"] = {
384912,
404486,
},
["Nesingwary Conversation Trigger [DNT]"] = {
384915,
},
["Ersticken I"] = {
384923,
},
["Ersticken II"] = {
384925,
},
["Fyrakk gefangen"] = {
384928,
},
["[DND] Banner Target"] = {
384932,
},
["Fallschreiter beschwören, Selbst zurücksetzen"] = {
384937,
},
["Gekontert"] = {
384938,
391956,
},
["Ersticken II aufheben"] = {
384939,
},
["Slime Spawn Aura (Dummy)"] = {
384950,
},
["Slime Spawn Aura Remove Stack (Dummy)"] = {
384951,
},
["Drachentaxi zum Thron"] = {
384954,
392402,
},
["Grünen Drachen beschwören"] = {
384955,
},
["[DNT] Crates Visual"] = {
384956,
},
["Miasmasamen"] = {
384957,
395247,
395249,
},
["[DNT] Attach Rope to Hornswog"] = {
384959,
},
["Federn zerzausen"] = {
384967,
},
["Rückstoß durch 'Federn zerzausen'"] = {
384968,
},
["Donnernde Worte"] = {
384969,
},
["Duftendes Fleisch"] = {
384970,
},
["[DNT] Trigger Ruriq to Despawn"] = {
384983,
},
["Conversation Cleanup [DNT]"] = {
384985,
},
["Bronzenen Drachen beschwören"] = {
384990,
},
["Gute Suppe"] = {
384998,
},
["Entschlossenheit geprüft"] = {
385002,
},
["Mit Erde erfüllt"] = {
385004,
},
["Near Garden Water [DNT]"] = {
385018,
},
["Mechanische Geschwindigkeit"] = {
385030,
},
["Azurermächtigung"] = {
385035,
},
["Aura Barrier (DNT)"] = {
385040,
},
["Cosmetic [DNT]"] = {
385050,
418267,
472254,
472256,
1215839,
1239429,
},
["Permanent Feign Death (Cosmetic Only, Sleep Anim) [DNT]"] = {
385057,
},
["Odyns Zorn, Schildhand"] = {
385061,
},
["Frost-zu-Erde-Sprungangriff"] = {
385066,
},
["Erde-zu-Frost-Sprungangriff"] = {
385067,
},
["Welpling behandeln"] = {
385070,
},
["Friedlichen Tag aufrechterhalten"] = {
385087,
},
["Arkaner Bildmodus"] = {
385089,
},
["Friedlicher Tag"] = {
385091,
452656,
},
["Tuskarrtotem beschwören - nur Ton"] = {
385094,
397396,
},
["Arkanes S.E.L.F.I.E."] = {
385095,
},
["Windstoßkugel"] = {
385096,
},
["Donnernde Nachbeben"] = {
385099,
},
["[DNT] Lava Beam"] = {
385101,
396755,
},
["Gerät treten"] = {
385105,
},
["Schwarzen Drachen beschwören"] = {
385107,
},
["Bebende Spitze"] = {
385109,
385124,
385158,
395242,
},
["Eagle Carrying Duckling [DNT]"] = {
385110,
},
["Teufelssturm aufrechterhalten"] = {
385112,
},
["Toluiqi beschwören"] = {
385113,
385114,
},
["Seidene Überraschung"] = {
385116,
},
["[DNT] Ping Image"] = {
385117,
},
["[DNT] Proc Combat Ping Image"] = {
385118,
},
["Gespiegeltes Bild"] = {
385119,
},
["Arkanluft"] = {
385121,
},
["Ruhiger Wirbelsturm"] = {
385123,
},
["Ruhigen Wirbelsturm aufrechterhalten"] = {
385128,
},
["Siegel der Ordnung"] = {
385129,
},
["Arcane Air Area Trigger (DNT)"] = {
385132,
},
["Eiskrone aufrechterhalten"] = {
385136,
},
["Schieferatem"] = {
385137,
},
["Uralter Drachenwebrahmen"] = {
385139,
385150,
},
["Schneeballwurf"] = {
385143,
},
["Bebende Spitzen"] = {
385147,
},
["Brennenden Himmel aufrechterhalten"] = {
385152,
},
["Wirbelnden Nether aufrechterhalten"] = {
385162,
},
["Ewiger Frost"] = {
385167,
},
["[DNT] Summon Warden"] = {
385175,
},
["Ancient Dragonweave Loom Credit"] = {
385180,
},
["Überwältigendes Quaken"] = {
385181,
385187,
},
["Teeservice tragen"] = {
385184,
1232522,
},
["Schneeballrückstoß"] = {
385195,
},
["Noch nicht implementiert"] = {
385196,
},
["Materialliste für die Bummthyrrakete"] = {
385201,
},
["Geflüster der Tiefe"] = {
456595,
},
["Flüstern des Schicksals"] = {
1224823,
},
["[DNT] Trigger Lava Beam"] = {
385224,
385287,
385288,
},
["Lava Spray [DNT]"] = {
385226,
},
["[DNT] Rising Tempest Spawn"] = {
385227,
},
["[DNT] Kill Credit: Brawl Complete"] = {
385230,
},
["[DNT] Kill Credit (Flowery 2)"] = {
385231,
},
["On Death Effect (Cosmetic)"] = {
385232,
},
["[DNT] Always Sheathed"] = {
385235,
},
["[DNT] Respawn Geode"] = {
385236,
},
["Initialstoß der rauschenden Winde"] = {
385237,
},
["Flugpunkt: Die Obsidianzitadelle"] = {
385238,
},
["placeholder"] = {
385240,
},
["[DNT] Summon Wraith"] = {
385241,
},
["[DNT] Teleport FROM Seat of the Aspects"] = {
385242,
},
["Tafel tragen"] = {
385244,
406947,
},
["Fixieren des knisternden Vortex"] = {
385245,
},
["[DNT] Despawn Geode"] = {
385259,
},
["Geladener Angriff"] = {
385263,
},
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["Betäubung durch Luft-Crescendo"] = {
385269,
},
["[DNT] Respawn Counter"] = {
385271,
},
["[DNT] Kill Credit (Flowery)"] = {
385272,
},
["Podiumschiffre"] = {
385274,
},
["Explosives Fass tragen"] = {
385289,
},
["Magischer Schneeschlitten"] = {
385298,
},
["Item Purchase Credit [DNT]"] = {
385299,
},
["Gezahnte Falle"] = {
385302,
385303,
},
["Ausrüstung umfertigen"] = {
385304,
389190,
389191,
389192,
389193,
389194,
389195,
389196,
425136,
425137,
425138,
425139,
425140,
425142,
425143,
434019,
471040,
471041,
471042,
471043,
471044,
471045,
471046,
471047,
},
["Create Fabric Scrap Conversation 2 [DNT]"] = {
385306,
},
["Create Fabric Scrap Conversation 3 [DNT]"] = {
385307,
},
["Expeditionszelt der Drachenschuppenexpedition aufschlagen"] = {
385333,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["Arkane Verstohlenheit"] = {
385335,
},
["Nachtisch herbeizaubern"] = {
385337,
},
["Arkane Furcht"] = {
385341,
},
["Arkanes Stampfen"] = {
385344,
},
["[DNT] Hearthstone Bind Reporting"] = {
385345,
},
["Heilendes Pfeilgeschoss"] = {
385350,
},
["Crystal Titan Ping"] = {
385357,
},
["Zur Quelle hinabsteigen"] = {
385362,
},
["Make Gem [DNT]"] = {
385364,
385381,
},
["Portal des Warpwirkers"] = {
385365,
385366,
385367,
},
["Segen überschreiben"] = {
385369,
},
["[DNT] Disappear"] = {
385374,
},
["Sendrax Smash [DNT]"] = {
385376,
},
["Projection Visual (Cosmetic)"] = {
385378,
},
["Arkane Stasis"] = {
385379,
388852,
393315,
393441,
393448,
403586,
460162,
1244365,
1251164,
},
["Knockback Small [DNT]"] = {
385385,
},
["Späherin Tomul beschwören"] = {
385388,
},
["Beinschlag"] = {
385390,
},
["Temporale Aufhänger"] = {
385397,
},
["[DNT] Chance to Hiccup"] = {
385398,
},
["Khanswache 1 beschwören"] = {
385400,
},
["Göttliches Streben"] = {
385416,
},
["[DNT] Alter Time Poof Visual"] = {
385418,
},
["Verteidigungskugel bauen"] = {
385419,
},
["Raserei des Brechers"] = {
385699,
},
["Siegel des Eifers"] = {
385425,
},
["[DNT] Defense Orb Creation"] = {
385428,
},
["Arkane Gesundheit"] = {
385429,
},
["Arkangolemangriff"] = {
385431,
},
["Arkane Meisterschaft"] = {
385441,
1236712,
1236721,
1241729,
},
["Arkanes Glück"] = {
385444,
},
["Ihr seid für die Schmiedekunst bestimmt!"] = {
385448,
385454,
},
["Siegel der Macht"] = {
385450,
},
["Ihr seid für die Alchemie bestimmt!"] = {
385452,
385453,
},
["Ihr seid für die Verzauberkunst bestimmt!"] = {
385455,
385458,
},
["Explodierende Karte"] = {
385456,
385651,
},
["Sword Rested on Shoulder [DNT]"] = {
385457,
},
["Ihr seid für die Ingenieurskunst bestimmt!"] = {
385459,
385592,
},
["Ihr seid für die Kräuterkunde bestimmt!"] = {
385460,
385599,
},
["Storm Punch [DNT]"] = {
385461,
},
["Ihr seid für die Inschriftenkunde bestimmt!"] = {
385465,
385596,
},
["Ping Warpcaster Delandra"] = {
385466,
},
["Manawyrm beschwören"] = {
385467,
},
["Springer betreten"] = {
385468,
},
["[DNT] Maintain Summons - Murloc Hopper"] = {
385470,
},
["Warpwirkerin Delandra beschwören"] = {
385471,
},
["Quest Cleanup"] = {
385474,
386068,
396705,
431759,
},
["Wird vernünftig..."] = {
385477,
},
["Schattenzuflucht nach Lunedane - Taxi nach unten [PERSÖNLICH]"] = {
385480,
},
["Auf Waffe ausruhen"] = {
385485,
},
["[DNT] Summon - Murloc Hopper"] = {
385487,
},
["[DNT] Quest Complete: Send Event"] = {
385488,
},
["Der wütende Gewittersturm"] = {
385490,
},
["Herbeigezauberten Drachenwelpenkuchen werfen"] = {
385491,
},
["Kobaltaufholen"] = {
385494,
},
["Sturmbombardierer beschwören"] = {
385495,
},
["Tyr's Shield (Area Trigger)"] = {
385496,
},
["Drink Potion [DNT]"] = {
385497,
1251318,
1252032,
1304122,
},
["Tyr's Shield (Visual)"] = {
385498,
},
["Wächterfeuer"] = {
385501,
385517,
385524,
},
["[DNT] Timeline: Balakar Mystic"] = {
385502,
},
["[DNT] Maruuk War Stomp AI Aura"] = {
385521,
},
["Dracthyr Reaction Ping Orgrimmar [DNT]"] = {
385522,
},
["Dracthyr Reaction Aura Orgrimmar [DNT]"] = {
385523,
},
["Fishing (Nat Pagle Pole + Murloc  Bobber) [DNT]"] = {
385529,
},
["Trampelnde Hufe"] = {
385533,
392908,
},
["Celormus Hilfe"] = {
385534,
385535,
},
["Flammender Beschuss"] = {
1305865,
1310625,
},
["Tapionnuq Cuddles Kilpi [DND]"] = {
385550,
},
["Channel: Lava Ball (With Pool) (VISUAL HIGHER UP) [DNT]"] = {
385552,
},
["[DNT] Centaur Spirits Ultimate AI Aura"] = {
385554,
},
["Übärwältigen"] = {
385556,
385557,
385877,
385878,
},
["[DNT] Cancel Centaur Ultimate AI Aura"] = {
385562,
},
["In Raszageths Nähe"] = {
385565,
},
["[DNT] Teera Repelling Wind AI Aura"] = {
385566,
},
["Titanengefängnisse"] = {
385570,
},
["Verbessertes Überwältigen"] = {
385571,
},
["Verbesserter tödlicher Stoß"] = {
385573,
},
["Orkanschwinge"] = {
471565,
},
["Uralte Kugel"] = {
385781,
},
["Ihr seid für die Juwelierskunst bestimmt!"] = {
385586,
385593,
},
["Ihr seid für die Lederverarbeitung bestimmt!"] = {
385587,
385594,
},
["Ihr seid für den Bergbau bestimmt!"] = {
385588,
385595,
},
["Ihr seid für die Kürschnerei bestimmt!"] = {
385589,
385597,
},
["Ihr seid für die Schneiderei bestimmt!"] = {
385590,
385598,
},
["Berufslehrling"] = {
385614,
},
["20% Gesundheit"] = {
385617,
419973,
},
["Primalisten beschwören"] = {
385618,
385630,
},
["[DNT] A Gift for Miguel - Clean Up"] = {
385622,
385623,
},
["Eat a Marmoset [DNT]"] = {
385624,
},
["Auren der Entschlossenen"] = {
385633,
},
["PvP Flare Gun (DNT)"] = {
385637,
385642,
385647,
385653,
},
["Auren der schnellen Vergeltung"] = {
385639,
},
["Enemy Projection Visual (Cosmetic)"] = {
385640,
},
["[DNT/Unused] Present Jar"] = {
385654,
},
["Drachen schläft"] = {
385656,
},
["Threat Ping"] = {
385661,
},
["Ohn'ahras Anmut"] = {
385665,
},
["[DNT/Unused] Present Dagger"] = {
385694,
},
["Traumrausch"] = {
385696,
390148,
},
["[DNT/Unused] Present Watering Can"] = {
385705,
},
["Intensive Konzentration"] = {
385709,
},
["Sturmecho"] = {
385714,
},
["[DNT] Ping - Deathwing Dead"] = {
385715,
},
["Knockback Area Trigger Aura"] = {
385717,
},
["Skrupelloser Marodeur"] = {
385718,
470068,
470070,
},
["Vollgestopfte Taschen"] = {
385720,
},
["Snack beschwören"] = {
385721,
385730,
},
["Stiller Sturm"] = {
385722,
385727,
},
["Barrikade des Glaubens"] = {
385724,
385726,
},
["Force Cast Elemental Boss Kill"] = {
385729,
},
["Elemental Boss Kill Aura"] = {
385731,
},
["Kill Random Target"] = {
385733,
},
["Koordinierte Tötung"] = {
385739,
389879,
},
["[DNT] Flight Over - Murloc Hopper"] = {
385741,
},
["Wütend vor Hunger"] = {
385743,
1253981,
},
["[DNT] Cancel Summons - Murloc Hopper"] = {
385746,
},
["Always Malfunction (DNT)"] = {
385749,
},
["[DNT] Teleport Check - Murloc Hopper"] = {
385750,
},
["[DNT] Cancel Everything - Murloc Hopper"] = {
385751,
},
["Herbeigezaubertes Eberleckerli werfen"] = {
385760,
},
["Furious Dragon Ping Djaradin"] = {
385780,
},
["Tisch umwerfen"] = {
385782,
385790,
},
["Verfilztes Fell"] = {
385786,
385787,
},
["[DNT] Permanent Feign Death"] = {
385788,
},
["Scalecracker Bonus Objective [DNT]"] = {
385791,
},
["Channel: FlySitGround [DNT]"] = {
385801,
},
["Jagdbogen"] = {
391194,
391213,
391214,
391216,
391994,
},
["Heftiger Wirbelwind"] = {
385805,
388046,
},
["Nach Valdrakken teleportieren"] = {
385808,
408574,
408746,
},
["Alpharaserei"] = {
385810,
},
["Krankheit und Leid"] = {
385815,
},
["Verfallsexplosion"] = {
423687,
},
["Override Energy Display"] = {
385829,
},
["Send Event: Summon Mana Wyrm"] = {
385837,
},
["Captain Exposition Flavor [DNT]"] = {
385839,
},
["Arkaner Mut"] = {
385841,
},
["Arkaner Ausgleich"] = {
385844,
385845,
385846,
385847,
397091,
},
["Fisch freilassen"] = {
385852,
392828,
},
["Fisch abwerfen"] = {
385853,
},
["Extra Button [DNT]"] = {
385854,
},
["[DNT] Professions Onboarding Skip"] = {
385855,
},
["Fischbolzen"] = {
385859,
385861,
386167,
386339,
386557,
},
["Toxische Kugelsplosion"] = {
385862,
},
["Alarmierter Sturmschmied"] = {
385863,
385866,
385873,
},
["Arkane Kugelsplosion"] = {
385865,
},
["Schlammige Blase"] = {
385867,
},
["Angriff der Azmurlocs"] = {
385869,
385870,
},
["[DNT] Azmurloc Charge Called"] = {
385872,
},
["[DNT] Summon Azmurloc - 3a"] = {
385874,
},
["[DNT] Summon Azmurloc - 3b"] = {
385875,
},
["[DNT] Summon Azmurloc - 3c"] = {
385876,
},
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["Strauch-Dieb"] = {
385882,
},
["Wartung"] = {
460116,
465953,
},
["Spitz wie hart"] = {
385888,
385890,
},
["Aufgebrachter Initiand"] = {
385894,
385895,
385896,
},
["Irdene Verheerung"] = {
385898,
385913,
},
["Kill Credit: Injured Whelp Interact"] = {
385900,
},
["[DNT] Summon Companions"] = {
385901,
},
["Kristallkrankheit"] = {
433768,
433786,
},
["[DNT] Ready2HL Arms only"] = {
385904,
},
["Baumharz"] = {
385908,
385932,
},
["Regenguss aufrechterhalten"] = {
385910,
429197,
},
["Schneesturm aufrechterhalten"] = {
385915,
},
["Tektonisches Stampfen"] = {
397219,
},
["Ich und mein anderes Ich"] = {
385917,
},
["Grow and Image (DNT)"] = {
385918,
},
["Tanzwunder"] = {
385919,
385921,
},
["Alarmierter Goliath"] = {
385920,
385922,
385927,
},
["[DNT] Murloc Pilot Attire"] = {
385924,
},
["Sandsturm aufrechterhalten"] = {
385926,
},
["Ascheregen aufrechterhalten"] = {
385929,
},
["Fishing (Chief Telemancer Oculeth + Portal) [DNT]"] = {
385933,
},
["[DNT] RP Chat Bubble"] = {
385934,
424930,
424932,
424933,
424934,
424935,
435271,
436403,
441339,
443296,
443849,
445182,
446157,
450122,
463787,
469216,
469217,
469218,
469219,
1223636,
1226496,
1226902,
1226992,
1227101,
1227169,
1231780,
1231985,
1232092,
1232455,
1232602,
1232656,
1232658,
1232977,
1233294,
1233648,
1233696,
1233816,
1238955,
1239291,
1243688,
1243730,
1243750,
1247302,
1249978,
1250017,
1250018,
1250030,
1250245,
1260895,
1260920,
1260924,
1260925,
1277478,
1277481,
1278075,
1278077,
1278080,
1278801,
1278988,
1279620,
1289318,
1295012,
},
["[DNT] Injured Kneeling"] = {
385935,
},
["[DNT] Apply Aura"] = {
385936,
388208,
433980,
439485,
440453,
},
["Reisen durch das Portal"] = {
385938,
386435,
392960,
},
["Projectile Propulsion Pinion Windup (DNT)"] = {
385943,
},
["Spawn Chest Missile [DNT]"] = {
385944,
},
["Pfefferhammer"] = {
385945,
},
["Bannende Barriere"] = {
385955,
},
["Portal zum Eingang des Azurblauen Gewölbes"] = {
385961,
},
["Cosmetic - SitGround and WAGuard03 Breakable"] = {
385962,
},
["Cosmetic - Kneel and Channel - Green"] = {
385964,
},
["[DND] Telemantic Fishing"] = {
385967,
},
["Infusion: Frost"] = {
385972,
},
["Leyinfiziert"] = {
385975,
},
["Donnervortex"] = {
385980,
385986,
},
["Infusion: Erde"] = {
385982,
},
["Infusion: Verfall"] = {
385984,
},
["Infusion: Titanisch"] = {
385985,
},
["Arkana ausstoßen"] = {
385987,
386177,
390321,
390324,
390486,
390489,
390499,
390501,
390505,
390509,
390525,
390527,
390564,
390566,
405266,
405268,
},
["Phasenübergang"] = {
385989,
441425,
1235601,
},
["[DNT]Strunraan's Tempest"] = {
385991,
387742,
},
["Geschwindigkeitsbonus durch trampelnde Hufe"] = {
385992,
},
["Enthüllungsokular"] = {
385993,
},
["Offenbarendes Drachenauge"] = {
385994,
},
["Khanswache 2 beschwören"] = {
386004,
},
["Khanswache 3 beschwören"] = {
386005,
},
["Trigger Self and Summons + Phase Shift"] = {
386006,
},
["Gorlocwellenreiterbrett"] = {
386010,
386048,
},
["Schildspezialisierung"] = {
386011,
},
["Gewaltsame Zerstreuung"] = {
386019,
386021,
},
["Instabile Sturmböe"] = {
386022,
},
["Ausdauernde Verteidigung"] = {
386027,
},
["Vorsicht, Einschlag!"] = {
386029,
386030,
},
["Haiverkleidung"] = {
386032,
},
["Hai!!"] = {
386036,
},
["Cancel Quest Auras [DNT]"] = {
386038,
},
["Angelt"] = {
386043,
},
["Kill Credit: Otter [DNT]"] = {
386044,
},
["Phase Disqualifier"] = {
386047,
},
["Masseninfusion"] = {
386050,
},
["Combat Phase 2 Aura"] = {
386052,
},
["[DNT] Summon Bronze Crystal Chunks - 4b"] = {
386055,
},
["S.A.V.I.O.R. Sass (DNT)"] = {
386062,
},
["[DNT] Maruuk Frightful Roar AI Aura"] = {
386064,
},
["Stachel ausreißen"] = {
386066,
},
["Ping Summons to Despawn"] = {
386069,
},
["Verbesserter Schildansturm"] = {
386073,
},
["Channel: Storm to Targets [DNT]"] = {
386074,
},
["Storm Stunned [DNT]"] = {
386080,
},
["[DNT] Validate on Boat"] = {
386083,
},
["[DNT] Ballistae Kill Credit"] = {
386086,
},
["Drachenwelpenkuchen"] = {
386089,
},
["Wachsende Energie"] = {
386090,
},
["[DNT] Teera Stop Jumping AI Aura"] = {
386091,
},
["Knallentchen anheben"] = {
386094,
},
["Scheuen wilden Titanenreißer beschwören"] = {
386098,
},
["Scheue Gewitterechse beschwören"] = {
386099,
},
["Summon Expanding Bunny"] = {
386100,
},
["Mal der Harpyie"] = {
386103,
},
["Tyrs verlorener Foliant"] = {
386104,
},
["Mod Scale +25% [DNT]"] = {
386109,
},
["Scheuen Tiefseesalamanther beschwören"] = {
386114,
},
["Stab der Prähistorie"] = {
386115,
},
["Restrained - Radza (DNT)"] = {
386117,
},
["Saboteur beschwören"] = {
386119,
386125,
386126,
386320,
386747,
386748,
394943,
},
["Sparring Aura: DragonSpit (from Victim) [DNT]"] = {
386140,
},
["Proto-whelp Torment Rabbit [DNT]"] = {
386142,
},
["Scheuen Protohimmelsschrecken beschwören"] = {
386143,
},
["Create Letter [DNT]"] = {
386145,
449299,
},
["Massenhaft Essen herbeizaubern"] = {
386146,
},
["Verschlungene Energie"] = {
386148,
},
["Scheuen Felsläufervorquin beschwören"] = {
386151,
},
["Die Runen lesen"] = {
386161,
386169,
386171,
386189,
386190,
},
["Arkana übertragen"] = {
386162,
},
["Scheue gedeihende Stachelblüte beschwören"] = {
386166,
},
["Geist unterwerfen"] = {
386170,
},
["Manabomben"] = {
386173,
},
["Ausbildung der Annihilan"] = {
386174,
386176,
},
["Override Area"] = {
386183,
},
["[DNT]Dapper"] = {
386184,
387454,
424711,
},
["Dämonisches Wissen"] = {
386185,
},
["[DNT] Tell Summoner to Shoot Bird"] = {
386186,
},
["Gefäß öffnen"] = {
386193,
},
["Nesingwarys Schnellfeuer"] = {
386197,
},
["Teuflisch und stählern"] = {
386200,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
},
["Höhlenstein"] = {
386215,
},
["[DNT] Answer Correct"] = {
386218,
},
["Machtüberschreibung"] = {
386220,
387592,
389103,
},
["Tormented [DNT]"] = {
386221,
},
["Blitzknüppel"] = {
386227,
},
["Urextraktion: Feuer"] = {
386230,
},
["Crossing Fate - Quest Launch [DNT]"] = {
386231,
},
["Donnerndes Gebrüll - TEST"] = {
386235,
},
["2h Combat Ready - Quest Vis (DNT)"] = {
386236,
},
["It's Just A Coin, What Could it Cost? - Quest Launch [DNT]"] = {
386241,
},
["Panzer putzen"] = {
386249,
},
["Befreiter Höhlenstein"] = {
386250,
},
["Ausbildung der Shikaar"] = {
386257,
},
["Seelenverbrennung"] = {
386265,
},
["Gesalzene Fischreste"] = {
386278,
},
["Titanischer Zorn"] = {
386272,
397870,
},
["[DNT] Summon Honey Plum"] = {
386281,
386314,
},
["Kit Auras Removed [DNT]"] = {
386282,
},
["Katalysieren"] = {
386283,
399241,
},
["Macht des Champions"] = {
386284,
386286,
},
["Slyvern Kit Jump [DNT]"] = {
386288,
},
["[DNT] Releasing"] = {
386290,
},
["Segen von Merithra"] = {
386304,
386326,
},
["Explosive Barriere"] = {
386312,
},
["Katzenhafte Neugier"] = {
386318,
395172,
},
["[DNT] Cancel Blessing of Merithra"] = {
386321,
},
["\"Gezielter\" Schuss"] = {
386325,
},
["Bollwerk des Champions"] = {
386328,
},
["Sandillusion"] = {
386334,
},
["Hit Self With Fruit [DNT]"] = {
386343,
},
["Onyxvermächtnis"] = {
386348,
},
["Polymorphic Encyclopedia Cosmetic"] = {
386362,
393779,
},
["Channel: Read Floating Book (Dragon) Inherits Effects [DNT]"] = {
386369,
},
["Arkane Illusion"] = {
386372,
},
["4. Kraftauswahl für wildes Arkana"] = {
386373,
},
["Entladung!"] = {
386374,
},
["Welle reiten"] = {
386382,
},
["Portal irgendwohin!"] = {
386384,
448127,
1247405,
},
["Portal zur Küste des Erwachens"] = {
386385,
393331,
393335,
},
["Portal zu den Ebenen von Ohn'ahra"] = {
386386,
},
["Portal in das Azurblaue Gebirge"] = {
386387,
400477,
474465,
},
["Portal nach Thaldraszus"] = {
386388,
},
["Portal in die aktive Region"] = {
386390,
},
["Tod der Sandillusion"] = {
386391,
},
["Fishing (Mysterious Fisher Pole + Default  Bobber) [DNT]"] = {
386392,
},
["Augen des Inquisitors"] = {
386393,
386396,
},
["Kampferprobter Veteran"] = {
386394,
386397,
456447,
457965,
457966,
},
["Gegenstand zerstören: Energiegeladenes Arkanagefäß"] = {
386395,
},
["Dragonwhelp Carry Dragonfruit [DNT]"] = {
386406,
},
["Dragonwhelp Wear Hat: Explorer's League [DNT]"] = {
386407,
},
["Pfefferschmelz"] = {
386412,
},
["Scharfer Fisch"] = {
386420,
},
["Ausgesuchter Tang"] = {
386421,
},
["Fettklumpen"] = {
386422,
},
["Nappas berühmter Tee"] = {
386423,
},
["Kochend heiße Orcamilch"] = {
386424,
},
["Ancheevies"] = {
386425,
},
["Winziger Leviathanknochen"] = {
386426,
},
["[DNT] Teera Energize"] = {
386428,
},
["[DNT] Maruuk Energize"] = {
386429,
},
["Laichsaison"] = {
386430,
},
["[DNT] Centaur Spirits Max Energy Aura"] = {
386431,
},
["Granythfähigkeitsauswahl"] = {
386432,
},
["Windspielaura"] = {
386433,
},
["Ballistenverfolgung"] = {
386434,
},
["Gemeinschaftliches Festmahl"] = {
386441,
},
["Strömendes Magma"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
},
["Wyrmlochgeneratorteleport"] = {
386453,
},
["Honigpflaumen tragen"] = {
386458,
},
["[DNT] Spawn Honey Plum Randomly Nearby"] = {
386472,
},
["Urzeitlicher Sog"] = {
386474,
387622,
396484,
408686,
},
["Gewaltiger Wutausbruch"] = {
386477,
386478,
},
["Festkrallen"] = {
386480,
386483,
},
["Stich in den Finger!"] = {
386481,
},
["KC: Destroy Totem Placed [DNT]"] = {
386484,
},
["Uralte Portale"] = {
386485,
},
["Medizin verabreichen"] = {
386489,
},
["Arkane Funken"] = {
386492,
},
["Arkaner Glückstreffer"] = {
386494,
},
["Mit der Balliste zielen"] = {
386496,
},
["Großer Kinook"] = {
386505,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["Kritisches Arkana"] = {
386513,
},
["Arkane Verzehrung"] = {
386515,
},
["[DNT] Interrupt Immunity"] = {
386517,
},
["[DNT] Ch 4 - Combat Phase Aura Negate"] = {
386519,
},
["[DNT] EAB Add"] = {
386524,
},
["[DNT] Change Companion Color"] = {
386529,
},
["Drachentöterlanze"] = {
386530,
386538,
},
["[DNT] EAB Area Trigger"] = {
386531,
},
["[DNT] Frost Shield"] = {
386550,
},
["[DNT] Summon Teera Vehicle"] = {
386552,
},
["Steinaura"] = {
386554,
},
["Sturmaufstieg"] = {
386558,
},
["Taivan reiten"] = {
386560,
},
["Stab des verwitterten Forschers - Tempo"] = {
386570,
},
["Harpunenknopf anwenden"] = {
386573,
},
["Arkane Essenz auswählen"] = {
386574,
},
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
},
["Harpunenknopf entfernen"] = {
386580,
},
["[DNT] Get out of the Pot"] = {
386590,
386591,
386938,
},
["[DNT] Teera Exit Vehicle Spell"] = {
386592,
},
["Aschefederamulett"] = {
386605,
},
["10% Gesundheit"] = {
386604,
},
["Verzweifelter Pakt"] = {
386619,
},
["Aschefeder"] = {
386622,
450813,
},
["Cosmetic: Slow Fly (20%) [DNT]"] = {
386626,
},
["Challenge Defender [DNT]"] = {
386629,
},
["Totem der Läuterung beschwören"] = {
386636,
},
["Keep Totem Handy [DND]"] = {
386637,
412503,
},
["Leiche geläutert"] = {
386639,
},
["Turning the Wheel - Quest Launch [DNT]"] = {
386641,
},
["Fate's Finale - Quest Launch [DNT]"] = {
386642,
},
["Großes Verbannen"] = {
386651,
},
["Bollwerk des rechtschaffenen Zorns"] = {
386652,
386653,
},
["Finsteres Abkommen"] = {
386659,
},
["Ausbrechender Riss"] = {
439021,
},
["Fahrzeugaura einsammeln"] = {
386663,
},
["Sekret der Teufel"] = {
386664,
},
["[DNT]Centaur Spirits Fight Area Visual"] = {
386668,
},
["Atmosphärische Woge"] = {
386669,
386673,
386706,
},
["Polarität aufrechterhalten"] = {
386674,
},
["Fishing (Abu'Gar Pole + Boat Bobber) [DNT]"] = {
386676,
},
["Positiv aufgeladen"] = {
386677,
406900,
440370,
},
["Negativ aufgeladen"] = {
386679,
406901,
440390,
440391,
},
["Magnet aktivieren"] = {
386681,
},
["[DNT]Lord Basilton Summon Zone Aura Version"] = {
386683,
},
["[DNT]Lord Basilton Guardian Zone Aura Version"] = {
386684,
},
["Häufiger Spender"] = {
386686,
},
["Einigkeit der Shikaar"] = {
386687,
},
["Pakt der Unersättlichkeit"] = {
386689,
},
["[DNT] Trade Duck for Orchestrion"] = {
386695,
},
["Urzeitliche Anrufung"] = {
396480,
396491,
396498,
396505,
},
["Fischkopf"] = {
386717,
386764,
},
["Aufgeböfft"] = {
386725,
},
["[DNT] 10FX Ice Beam -> STATE_OMNI"] = {
386727,
},
["Böff füttern"] = {
386728,
},
["Snacks für Böff"] = {
386729,
},
["Wounded Centaur [DNT]"] = {
386736,
},
["Hypereinschlag"] = {
386737,
},
["Aura des Otterjungen"] = {
386740,
},
["[DNT] Summon Rift - 5a - Arakkoa"] = {
386742,
},
["Fischfleisch"] = {
386750,
386767,
},
["[DNT] Summon Rift - 1c - Quillboar"] = {
386751,
},
["[DNT] Summon Rift - 5b - Arakkoa + Timeling"] = {
386753,
},
["Gefrierende Kälte"] = {
386763,
},
["Splitterfellgrobianbegleiter"] = {
386772,
},
["[DNT] Spawn Kazoo Orchestrion"] = {
386779,
},
["Dehydrierten Ottuk tragen"] = {
386780,
},
["Detonierender Kristall"] = {
386783,
},
["Dehydriertes Ottukjunges absetzen"] = {
386784,
386788,
},
["Vor Angst erstarrt"] = {
386785,
},
["Hydriertes Ottukjunges absetzen"] = {
386789,
},
["B.S.T."] = {
386793,
},
["Channel: Carry Explorers League Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
386797,
},
["Versteckte Kreatur erschaffen - Ereignis 001"] = {
386803,
},
["50% Gesundheit"] = {
386804,
},
["Übertakteter Nitrobooster"] = {
386806,
},
["Im freien Fall"] = {
386819,
},
["Begleitet Zorig"] = {
386822,
},
["Energiegeladene Barrieren"] = {
386827,
386828,
},
["Event [DNT]"] = {
386829,
386830,
},
["[DNT]Assisting"] = {
386832,
},
["Channel: Hammer Molten Ore in Tongs (DWARF MALE) [DNT]"] = {
386834,
},
["Widderherausforderung"] = {
386846,
},
["Net Placed Controller [DNT]"] = {
386847,
},
["[DNT] Talking Head Conversation 1"] = {
386851,
},
["[DNT] Talking Head Conversation 2"] = {
386852,
},
["[DNT] Talking Head Conversation 3"] = {
386853,
},
["[DNT] Talking Head Conversation 4"] = {
386854,
},
["[DNT] Talking Head Conversation 5"] = {
386856,
},
["[DNT] Talking Head Conversation 6"] = {
386857,
},
["Versteckte Kreatur erschaffen - Ereignis 002"] = {
386862,
},
["Work on Molten Ore (Dwarf Male) [DNT]"] = {
386863,
386926,
386935,
386939,
419565,
1217587,
},
["Brutaler Begleiter"] = {
386870,
},
["[DNT] Necromancy Cosmetic Aura"] = {
386871,
386882,
},
["Passiver Energiegewinn"] = {
386873,
387593,
},
["Eisrückengroppe"] = {
386893,
},
["Grungel"] = {
386894,
},
["Keulenfisch"] = {
386895,
},
["Lakkamukkrötenfisch"] = {
386896,
},
["Zusätzliches Netz freischalten"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["Ja, Küchenchef!"] = {
386907,
386908,
},
["Stein treten"] = {
386909,
},
["Totems der Sturmwoge"] = {
386915,
},
["Wütender Blitzschlag"] = {
386918,
386919,
},
["Quälende Verderbnis"] = {
386922,
},
["Channel: Work on Molten Ore (Dwarf Male) [DNT]"] = {
386924,
},
["[DNT] Play Kazoo Song"] = {
386925,
},
["Rührt die Suppe um"] = {
386933,
386934,
},
["Entblocken"] = {
386936,
},
["[DNT] Bakar Pet"] = {
386944,
},
["Durchbohren abbrechen"] = {
386952,
},
["Entensprung"] = {
386955,
387030,
},
["Heiliger Kreuzfahrer"] = {
386967,
403665,
},
["Taivan befehligen abbrechen"] = {
386970,
},
["[DNT] Impact"] = {
386983,
1321838,
},
["Cosmetic - Holding a Tiny Stick"] = {
386987,
},
["Dampfdruck!"] = {
386989,
387451,
},
["Wasserdruck!"] = {
386990,
387507,
},
["Toxischer Dampf"] = {
1284563,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["Pakt der Wichtelmutter"] = {
387541,
},
["Cosmetic - Throw Stick [DNT]"] = {
387007,
},
["Spielercharaktersuchimpuls"] = {
387010,
414911,
417451,
430364,
461768,
1216234,
},
["[DNT] Area Trigger - Flavor Conversation Template"] = {
387015,
},
["Dunkle Ernte"] = {
387016,
387018,
1270426,
},
["Zentaur ziehen"] = {
387020,
},
["Zentaurenzugstrahl"] = {
387031,
},
["[DNT] Awakened"] = {
387033,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Flight Master"] = {
387034,
},
["Zorn der Nokhud"] = {
387039,
389947,
},
["Flammendes Flackern"] = {
387044,
},
["Fohlen tragen"] = {
387053,
},
["Krabben knabbern"] = {
387054,
},
["Mob Channel[DNT]"] = {
387055,
},
["Fohlen fallen lassen"] = {
387057,
},
["Beutel voller zorniger Winde"] = {
387094,
387117,
},
["Unterstützende Führung"] = {
387069,
},
["Strenge Führung"] = {
387074,
},
["Führung"] = {
387076,
},
["Plan des Großhexenmeisters"] = {
387084,
},
["Verbesserter Feuerbrand"] = {
387093,
},
["Bitterpanzereinsiedler zerstampfen"] = {
387104,
},
["Bitterpanzereinsiedleraura"] = {
387105,
},
["[DNT] Supplies Destroyed"] = {
387107,
1272250,
},
["Pilot beschwören"] = {
387114,
},
["Pechente beschwören"] = {
387115,
},
["Winzing beschwören"] = {
387116,
},
["Gespräch beginnen, 1A und 1B abgeschlossen"] = {
387119,
408249,
},
["Gespräch beginnen, 1A und 1B angenommen"] = {
387120,
},
["Beschworene Barriere"] = {
387122,
},
["[DNT] Instakill Rider"] = {
387126,
},
["[DNT] Teera Weapon Visual"] = {
387128,
},
["[DNT] Maruuk Weapon Visual"] = {
387129,
},
["Lanzentrupp beschwören"] = {
387131,
387132,
387133,
},
["Schweren Balken bewegen"] = {
387137,
},
["Schwere Trümmer bewegen abbrechen"] = {
387138,
},
["Balken bewegen"] = {
387139,
},
["Entfesselte Zeit"] = {
387142,
},
["Zu Asche verbrennen"] = {
387153,
446663,
},
["Tobendes Dämonenfeuer"] = {
387166,
},
["Segen der Pakte"] = {
387617,
},
["Diabolische Glut"] = {
387173,
},
["Steamy [DNT]"] = {
387175,
},
["Erschöpften Flunker absetzen"] = {
387182,
},
["Flunker rollen"] = {
387183,
},
["[DNT] Bone Piles Visual"] = {
387190,
},
["Windschnitzerei"] = {
387193,
387194,
},
["Zorn des Scharfrichters"] = {
1265570,
1265575,
},
["[DNT] Brazier Visual"] = {
387197,
},
["Grandioser Segen"] = {
387198,
},
["Strunraans Sturm"] = {
387199,
},
["Funke der Unbändigkeit"] = {
387201,
},
["Starkes Erwecken"] = {
387202,
},
["[DNT] Self Heal 100%"] = {
387203,
1224515,
},
["Mondschein beschwören"] = {
387204,
},
["Reißender Schnabel"] = {
387205,
},
["Abstrich machen"] = {
387206,
387562,
389052,
},
["[DNT] Necro Ash Visual"] = {
387213,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Inn - Expedition Trio"] = {
387214,
},
["[DNT] Hidden Damage Reduction"] = {
387215,
},
["Bronzebeschleunigung"] = {
387222,
},
["Urtümliche Stärke"] = {
387225,
},
["Traumblitz"] = {
419520,
419521,
425290,
425291,
},
["Anmutiger Gang"] = {
387240,
},
["Apply Visual Until Canceled"] = {
387242,
},
["Mrgl Grgl"] = {
387243,
},
["Unterworfen"] = {
387244,
},
["Anmutiger Abgang"] = {
387254,
387256,
},
["Eis brechen..."] = {
387258,
},
["Natürliche Waffen"] = {
387267,
},
["Vermächtnis von Kaltarra"] = {
387270,
},
["Tauren Female - Holding Duck [DNT]"] = {
387272,
},
["Throw Infused Egg [DNT]"] = {
387274,
},
["Personifiziertes Chaos"] = {
387275,
},
["Knopf zum Schnur einholen betätigen"] = {
387292,
1263606,
},
["Elementarkern werfen"] = {
387309,
},
["Höchste Konzentration"] = {
387336,
},
["Umwerfender Schlag"] = {
387341,
387344,
},
["Tektonischer Stachel"] = {
387343,
},
["Turn-In Ping Summons [DNT]"] = {
387358,
},
["Fleisch für die Suppe"] = {
387361,
387367,
387370,
},
["[DNT] Meat Explosion"] = {
387364,
387365,
404312,
},
["Der Grimmzug"] = {
387368,
387369,
},
["[DNT] Gravelord Safety Area Visual"] = {
387372,
},
["[DNT] Maruuk RP Visual"] = {
387374,
},
["Serevitharpunenspitze"] = {
387375,
},
["[DNT] Teera RP Visual"] = {
387376,
},
["Marktzelt aufbauen"] = {
387382,
398327,
398328,
},
["[DNT] Gracus' Children"] = {
387389,
},
["Autolevel up to 68 (DNT)"] = {
387404,
},
["Hungry Whelp Reverse Cast Ride Vehicle"] = {
387405,
},
["Ausbrechende Erde"] = {
387410,
395057,
},
["[DNT] Sewing Hat"] = {
387415,
},
["Buff Clearer [DNT]"] = {
387421,
},
["Geister erwecken"] = {
387428,
387438,
},
["Entweihendes Brüllen"] = {
387429,
},
["Teuflischer Bund"] = {
387432,
387437,
},
["Stürzendes Wasser"] = {
387442,
},
["[DNT] Ping Soldiers to Final Locations"] = {
387443,
},
["[DND] Balloon Control"] = {
387444,
},
["[DNT]Falling Water - Targeting"] = {
387446,
},
["An Geschichte erinnern"] = {
387448,
387449,
387453,
387498,
},
["[DNT] Summon Falling Water"] = {
387450,
387470,
},
["Große scharfe Zähne"] = {
387473,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["Antorisches Arsenal"] = {
1250921,
1251000,
},
["Verteidigungsprotokoll"] = {
387497,
1279669,
},
["Gedärme ziehen"] = {
387500,
416159,
},
["Gedärmziehstrahl"] = {
387503,
416160,
},
["Fisch für die Suppe"] = {
387511,
387514,
387515,
387516,
387517,
387518,
},
["Fleischregen"] = {
387513,
},
["[DNT] Otter on Head"] = {
387519,
},
["Schritt nach Sleath"] = {
387520,
},
["Zum Buch zurückkehren"] = {
387523,
392557,
},
["Spell [DNT]"] = {
387527,
388493,
399723,
399724,
399725,
399726,
401511,
463930,
1223232,
1223245,
1225379,
1225663,
1226510,
1226513,
1226514,
1226522,
1226523,
1226524,
1226526,
1226540,
1226629,
1226631,
},
["Bathoras makes potion [DNT]"] = {
387531,
},
["Bathoras holding potion [DNT]"] = {
387532,
},
["Kolgar holding gem [DNT]"] = {
387533,
391418,
},
["[DNT]Summon Meat"] = {
387536,
416188,
},
["Territorial"] = {
387554,
473066,
473096,
473110,
},
["Waterbolt: Target Selector [DNT]"] = {
387555,
},
["Erfüllte Tropfen"] = {
388619,
},
["Schnitzer der Qalashi"] = {
387572,
},
["Mit Goblingyrokopter fliegen"] = {
387575,
387577,
},
["Give Earned Week 1 Credit"] = {
387586,
},
["Dummy ping - pings shrine invis bunny to start precast vfx [DNT]"] = {
387591,
},
["Verstärkter Eisenbaumharpunengriff"] = {
387594,
},
["Nekrotische Eruption"] = {
387612,
474085,
474152,
1216242,
},
["Ehrfurcht erwecken"] = {
387631,
},
["Besiegeltes Urteil"] = {
387640,
387643,
},
["[DNT] Tuskarr Rescue Event - 001"] = {
387649,
},
["[DNT] Tuskarr Rescue Event - 002"] = {
387650,
},
["[DNT] Tuskarr Rescue Event - 003"] = {
387651,
},
["Wahnsinnige Magieüberladung"] = {
387653,
},
["[DNT] Tuskarr Rescue Event - 004"] = {
387663,
},
["Permanent Feign Death ( Large Dark Blood Pool, no anim)"] = {
387665,
},
["Kitten Time Bubble [DNT]"] = {
387666,
},
["[DNT] Cancel Caravan 1"] = {
387676,
393080,
},
["Drachenreiterjagd"] = {
387678,
388339,
},
["Notizen zur Schmiergranate mit Zielhilfe studieren"] = {
387679,
},
["Misdirection [DNT]"] = {
387682,
},
["[DNT] Blubberwall's Fury"] = {
387687,
},
["[DNT] Blubberwall's Charge"] = {
387688,
},
["Notizen zur urzeitlichen Dekonstruktionsladung mit Zielhilfe studieren"] = {
387689,
},
["Notizen zum Gravitationsverschieber mit Zielhilfe studieren"] = {
387692,
},
["Elektromagnetblitz 2000"] = {
388054,
},
["Flagge"] = {
387695,
},
["Kneel [DNT]"] = {
387700,
},
["Say To Player [DNT]"] = {
387701,
387702,
390476,
},
["Centaur Use Sitting [DNT]"] = {
387704,
},
["[DNT] Cancel Caravan 2"] = {
387705,
393081,
},
["[DNT] Cancel Caravan 3"] = {
387706,
393082,
},
["Aus Drachenbecher trinken"] = {
387707,
},
["Tyrs Zorn"] = {
387714,
387858,
},
["[DNT] Treemouth defeated"] = {
387709,
},
["Schnitzer tragen"] = {
387710,
},
["[DNT] Gutshot defeated"] = {
387712,
},
["[DNT] Three bosses defeated"] = {
387713,
},
["Das wird wehtun"] = {
387718,
},
["Blasen"] = {
387724,
387731,
411145,
411168,
411169,
421484,
452485,
463209,
463233,
},
["Ping Duckling Summons Universal (This One Works) [DNT]"] = {
387733,
},
["Reverse Cast Ride Seat 1 - Rescue Centaur 1"] = {
387735,
},
["Eagle VFX [DNT]"] = {
387741,
},
["Taivan rufen"] = {
387744,
},
["Lava Emerge [DNT]"] = {
387747,
},
["[DNT] Cause a Hearth Cast"] = {
387751,
},
["Kill Credit: Historical Event"] = {
387753,
},
["Tranwalls Wut"] = {
387754,
387756,
},
["[DNT] Player Catch Fire - Area Trigger"] = {
387757,
},
["Combat Phase 1 Aura"] = {
387771,
},
["[DNT] I Am Beam"] = {
387772,
},
["Artefaktlokalisierer aktivieren"] = {
387773,
},
["[DND] Jump Credit"] = {
387774,
},
["[DNT] Talk to Freshscale: Random Response"] = {
387776,
},
["Gebietendes Licht"] = {
387781,
},
["Whirlpool Visual Spell [DNT]"] = {
387785,
},
["Regenerative Magie"] = {
387787,
},
["Irrende Seiten"] = {
387789,
387799,
},
["Platsch!"] = {
417718,
1298522,
1298523,
1304370,
},
["Zeitmanipulation"] = {
387807,
},
["Timing Aura [DNT]"] = {
387816,
387817,
387818,
387819,
387820,
},
["Zerreißendes Schlitzen"] = {
387826,
},
["Knochentalisman aus fliegenden Fischen"] = {
387827,
},
["Fischernetz von Iskaara"] = {
387828,
},
["Energiesteuerung der Maruuk"] = {
387830,
},
["Harpune von Iskaara"] = {
387831,
},
["Eisaxt von Iskaara"] = {
387832,
},
["Poliertes Basaltarmband"] = {
387833,
},
["Barrier Cosmetic"] = {
387834,
},
["Barrier Cosmetic Small"] = {
387835,
},
["Eisenbaumharpunengriff"] = {
387836,
},
["[DNT] Cancel Centaur Spirits Max Energy Aura"] = {
387837,
},
["Targeting Test [DNT]"] = {
387840,
},
["[DNT] Azmerloth Teleport - Out of Bounds"] = {
387841,
},
["Sturm verdichten"] = {
387849,
387857,
},
["Channel: Commune with Elements [DNT]"] = {
387853,
},
["Schicksalsbarriere"] = {
387854,
387855,
},
["Jungtier ziehen"] = {
387860,
},
["Störender Impuls"] = {
387862,
},
["Ausrüstung tragen"] = {
387871,
},
["Cosmetic - Beaver Kit Holding a Log [DNT]"] = {
387872,
},
["Ausrüstung fallen lassen"] = {
387873,
},
["Ausrüstung abgeben"] = {
387875,
},
["Teufelshäscher-Rückstoß"] = {
387883,
},
["Heilerin Selbekh beschwören"] = {
387884,
},
["[DNT] Dismount Gerithus"] = {
387887,
},
["Häschertritt"] = {
387888,
},
["Taktiken der Jagdführerin"] = {
387889,
387890,
},
["Gracus' Kinder"] = {
387892,
},
["Ingot Leaves - Condition Check [DNT]"] = {
387901,
},
["Consume Primal Deconstruction Charge Q2 On Fail (DNT)"] = {
387908,
},
["Astraler Wirbelwind"] = {
387910,
1270331,
1270340,
},
["[DNT]Warding Console Activation"] = {
387925,
},
["[DNT] Nokhud Force Reaction"] = {
387926,
},
["Verweilende Erleuchtung"] = {
387927,
},
["Artifact Fragments (DNT)"] = {
387929,
},
["Schicksalspartikel"] = {
387936,
},
["[DNT] Check for Quest"] = {
387938,
},
["Überschreibungszauber"] = {
387939,
},
["Überschreibungszauber mit verzögertem Einsatz"] = {
387940,
},
["Umgeleitete Essenz"] = {
387943,
387982,
387997,
388029,
388198,
388202,
397431,
},
["Bären werfen"] = {
387944,
},
["[PH] Wind Proto-Drake"] = {
387948,
},
["Himmlischer Schild"] = {
387955,
},
["Bärengeschoss werfen"] = {
387963,
},
["[DNT] Tuskarr Support"] = {
387964,
},
["Waterwhirl [DNT]"] = {
387967,
},
["[DND] Area Trigger Med Display"] = {
387968,
},
["[DND] Area Trigger High Display"] = {
387969,
},
["Himmlische Vorahnung"] = {
387970,
},
["Fahrzeugleiter aktivieren"] = {
387978,
},
["Junges tragen"] = {
387980,
},
["Jump to Center [DNT]"] = {
387981,
},
["Illumination"] = {
414378,
},
["Unendliches Licht"] = {
394709,
},
["Nahrung"] = {
388003,
},
["Metzelnde Schläge"] = {
388004,
393931,
},
["Taivanfahrzeug abbrechen"] = {
388021,
},
["Einziger Überlebender"] = {
388039,
},
["Natürliches Durchhaltevermögen"] = {
388042,
},
["[DNT] Waiting for High Five"] = {
388050,
},
["Time Punch: Force Normal [DNT]"] = {
388051,
395734,
},
["Wächterschutz"] = {
388057,
393777,
},
["Azurgewobenes Gewand"] = {
388061,
388064,
},
["Lauf, Knallentchen, lauf!"] = {
388062,
},
["Gewölberune"] = {
388063,
388065,
},
["[DNT] Hold Cauldron"] = {
388066,
},
["[DNT] Hold Meat"] = {
388071,
388073,
},
["Ring Out Bubble"] = {
388078,
388087,
388120,
},
["Jump to Platform [DNT]"] = {
388082,
},
["[DNT] Centaur Spirits RP Visual"] = {
388093,
},
["Zerstörerischer Wind"] = {
388101,
},
["[DNT] Out of Bounds - Safe"] = {
388102,
},
["Ritual der Entweihung"] = {
388104,
389029,
395680,
},
["[DNT] Gravelord Area Trigger"] = {
388105,
},
["Initiative"] = {
388108,
391215,
1261044,
1261108,
},
["Teufelsfeuerherz"] = {
388109,
},
["Elende Niederlage"] = {
388110,
391369,
},
["Mit allen Mitteln"] = {
388114,
394486,
395020,
395039,
395040,
395041,
395042,
},
["[DNT] Charge to Random Nearby Loc"] = {
388117,
},
["Den Feind kennen"] = {
388118,
},
["Blick des Himmelsschauers"] = {
388119,
388142,
},
["[DNT] OnAccept Line - 1 - Ping Hopper"] = {
388143,
},
["Heard: Story 1 [DNT]"] = {
388144,
},
["Heard: Story 2 [DNT]"] = {
388145,
},
["Heard: Story 3 [DNT]"] = {
388146,
},
["Heard: Story 4 [DNT]"] = {
388147,
},
["Heard: Story 5 [DNT]"] = {
388148,
},
["Heard: Story 6 [DNT]"] = {
388149,
},
["Schlüpfriger Fels"] = {
388153,
389426,
396087,
},
["Slippery Rock: Target Selector [DNT]"] = {
388154,
},
["Unlock Next Story [DNT]"] = {
388155,
},
["Slippery Rock: Lose Grip [DNT]"] = {
388156,
},
["[DNT] Speak Line - 2 - Ping Pilot"] = {
388160,
},
["Tarjins nächste Geschichte"] = {
388161,
},
["Oschi beschwören - Flunk'ranka"] = {
388162,
},
["[DNT] Hold SOUP"] = {
388164,
},
["Relikt der Zentauren der Maruuk"] = {
388165,
388169,
},
["Artefakt der Drachenschuppenexpedition"] = {
388166,
388170,
},
["Artefakt der Tuskarr von Iskaara"] = {
388167,
388171,
},
["Relikt des Valdrakkenabkommens"] = {
388168,
388172,
},
["Drachenreiten freigeschaltet"] = {
388174,
},
["[DNT] OnSummon Line - Ping Pilot"] = {
388176,
413831,
413833,
},
["[DNT] Test Floating Accuracy"] = {
388178,
},
["Kammerexplosion"] = {
388180,
},
["Kristallrücken ziehen"] = {
388181,
},
["Splitterschild"] = {
388185,
},
["[DNT] Summon Pet Musken - Stablemaster"] = {
388186,
},
["Drachenreittalente lernen"] = {
388187,
},
["Bergskarabäus treten"] = {
388188,
},
["[DNT] Kid Eat SOUP"] = {
388190,
},
["Jadefeuerstampfen"] = {
1268808,
},
["Stay Awhile Available [DNT]"] = {
388209,
},
["[DNT] Decay Missile Visual"] = {
388210,
},
["Gabe der Erhabenen"] = {
388212,
},
["Elementarerzvorkommen überladen"] = {
388213,
},
["Gebüsch der Verborgenheit"] = {
401524,
},
["Äxte tragen"] = {
388217,
},
["Beruhigende Verschmelzung"] = {
388218,
388219,
},
["Käferverfolgungsaura"] = {
388221,
},
["Summon Emberthal [DNT]"] = {
388226,
388227,
403554,
407450,
},
["Vexamus energetisieren"] = {
388230,
},
["Verschleiß"] = {
388231,
},
["Tablet 1 Ghosts Killed Ping Summons [DNT]"] = {
388232,
},
["Gyrokopterexplosion"] = {
388233,
},
["Dummy Copy 01"] = {
388234,
},
["Dummy Copy 02"] = {
388236,
},
["Glücklich und gesund"] = {
388237,
},
["Drachenkopfaal"] = {
388240,
},
["Geräucherte Meeresschlange"] = {
388241,
},
["Verdauungsstörungen..."] = {
388244,
},
["Schlepper der Tarasek erschaffen"] = {
388246,
},
["Fragment in der Hand"] = {
388247,
},
["Gezackte Serevitharpunenspitze"] = {
388249,
},
["Seerankenharpunenseil"] = {
388250,
},
["Geflochtenes Seerankenharpunenseil"] = {
388251,
},
["Drakoniumnetzgewichte"] = {
388252,
},
["Dichte Drakoniumnetzgewichte"] = {
388253,
},
["Imbuknoten"] = {
388254,
},
["Doppelter Imbuknoten"] = {
388255,
},
["[DNT] Whelp Sauna"] = {
388256,
},
["Torheit des Fischers"] = {
395743,
395746,
395749,
395757,
395762,
395795,
395800,
395897,
395927,
},
["Lastschlitten von Iskaara"] = {
388263,
},
["Magische Truhen der Dracheninseln"] = {
388264,
},
["Vergrabene Schätze und die Spuren, die sie hinterlassen"] = {
388265,
},
["Send Event - Bellocq"] = {
388266,
},
["Magisch gebundene Nachricht"] = {
388270,
},
["Nefarians Bollwerk"] = {
388271,
},
["Späherpacks der verschollenen Expedition"] = {
388272,
},
["Extraktion: Erwecktes Feuer"] = {
388274,
},
["Katalogisierungsexpeditionen"] = {
388276,
},
["Unerschrockener Forscher"] = {
388278,
},
["Extraktion: Erweckter Frost"] = {
388280,
},
["Extraktion: Erweckte Erde"] = {
388281,
},
["Extraktion: Erweckte Luft"] = {
388282,
},
["Barren beschwören"] = {
388286,
388287,
},
["Test - Burning Chain"] = {
388289,
},
["[DND] Attempted to Reclaim Supplies"] = {
388298,
},
["Wildes Reißen"] = {
388301,
},
["Relikte der Titanen"] = {
388303,
},
["OnLunkerr Handler (Harpooned!) (Pacify)"] = {
388307,
},
["Tablet 3 Ghost Killed Ping Summons [DNT]"] = {
388311,
},
["Tablet 3 Ping Summons [DNT]"] = {
388312,
},
["Kalec Glowy [DNT]"] = {
388313,
},
["Taivan ist in Bewegung"] = {
388315,
},
["Kalecgos' Hilfe"] = {
388320,
394760,
396403,
},
["Gebrochene Säulen"] = {
388333,
},
["Beschwört Kalecgos' Spiegelbild"] = {
388322,
},
["Keep Leather Ball Handy [DND]"] = {
388325,
},
["Taivan hat angehalten"] = {
388326,
397183,
397201,
},
["Discard Ball [DND]"] = {
388327,
},
["Drachenreiterkultivierung"] = {
388330,
388338,
},
["Geruch der duftenden Pflanze"] = {
388331,
},
["Overload - Hardened (DNT)"] = {
388394,
388554,
},
["Cosmetic Taxi Path Stalker"] = {
388344,
},
["Oschi beschwören - Seereel"] = {
388351,
389394,
},
["Oschi beschwören - Moth'go"] = {
388352,
389396,
},
["[DND] Temporary Elemental Vessel Turn In at AT"] = {
388372,
388419,
},
["Entsetzliches Kreischen"] = {
388374,
400057,
433728,
},
["Drachenreiterbarmherzigkeit"] = {
388380,
},
["Unter schwerem Balken eingeklemmt"] = {
388395,
},
["[DNT] Dead Marker"] = {
388397,
388422,
388423,
},
["[DNT] Remove Pinned by Heavy Beam"] = {
388404,
388405,
388406,
},
["In den Topf springen"] = {
388417,
},
["Verstoßen"] = {
388486,
388507,
388515,
388522,
388526,
388527,
},
["Iskaarasuppe"] = {
388434,
388441,
388442,
388443,
388444,
388445,
},
["Flammenwerferfackel"] = {
433433,
433707,
473036,
},
["Reapply Carrying Kit Aura and Stealth [DNT]"] = {
388466,
},
["Charred (DNT)"] = {
388470,
},
["Spark Banish - Visual Only"] = {
388476,
},
["Shaman 1 Kill Credit (DNT)"] = {
388482,
},
["Shaman 2 Kill Credit (DNT)"] = {
388483,
},
["Shaman 3 Kill Credit (DNT)"] = {
388484,
},
["Eichelernter"] = {
388487,
},
["Verängstigter Drachenschuppenforscher"] = {
388489,
},
["Drachenschuppenforscher retten"] = {
388490,
},
["Mitreiten"] = {
388501,
388588,
388598,
388599,
388600,
388602,
390106,
390107,
390108,
390109,
390110,
417771,
422785,
422797,
423827,
423828,
423829,
427487,
427490,
427495,
427496,
428018,
428020,
428079,
428080,
440734,
440744,
440751,
440752,
440773,
440774,
456820,
456869,
474226,
474227,
},
["Ausufernde Heilung"] = {
388508,
},
["Tee der Fülle"] = {
388517,
},
["Tee des Gleichmuts"] = {
393460,
},
["Brechende Falle"] = {
388521,
},
["Dragons! [DNT]"] = {
388530,
396892,
},
["Send Event, 3A and 3B Accepted"] = {
388531,
},
["Kolgar holding drink [DNT]"] = {
388533,
},
["Player holding drink [DNT]"] = {
388534,
},
["Flunkergesang"] = {
388538,
},
["Riesiges Brüllen"] = {
388542,
},
["Borkenbrecher"] = {
388544,
},
["Lubbins bandagieren"] = {
388553,
},
["Einfacher Schuss"] = {
388556,
},
["Foliant der instabilen Macht"] = {
433915,
433954,
433956,
433957,
433958,
434233,
},
["[DNT] Player Vehicle Summon"] = {
388561,
},
["Ansammelnder Nebel"] = {
388564,
388566,
},
["Fohlenübungsbogen"] = {
388565,
},
["Verästeln"] = {
388567,
388622,
388623,
388624,
388625,
388626,
388630,
},
["Overload - Molten (DNT)"] = {
388570,
},
["Losreißen (Netz)"] = {
388574,
},
["Fleischgeschosse"] = {
388575,
388584,
388971,
389273,
},
["[DNT] Push Quest - Siege on Dragonbane Keep"] = {
388576,
},
["Arcane Subterfuge [DNT]"] = {
388579,
},
["Klauenklemme"] = {
388585,
},
["Arcane Escape [DNT]"] = {
388586,
},
["Gnoll Back Banner [DNT]"] = {
388589,
},
["Friedliche Heilung"] = {
388593,
},
["Bindungseis"] = {
388595,
388757,
388769,
389953,
389954,
389960,
},
["[PH] Skill Increase"] = {
388597,
},
["Nachhallendes Echo"] = {
388604,
},
["MINI Projection Activates (Cosmetic)"] = {
388612,
},
["Gegner anpingen"] = {
388613,
388614,
},
["Unujaak water bubble [DNT]"] = {
388617,
},
["Fahrzeug zuweisen"] = {
388627,
},
["Passagierüberschreibung"] = {
388632,
},
["Instabiler Strom"] = {
388646,
388647,
388692,
389582,
},
["Erbrochener Flunkschatzbeutel"] = {
388639,
},
["Recognize Iskaaran Fishing Net [DND]"] = {
388641,
},
["Delayed Cast Recognize Iskaaran Fishing Net [DND]"] = {
388642,
},
["Instabiler Setzling"] = {
388654,
},
["Cosmetic - SitChairMed (Lower Body Anim Kit) - Breakable [DNT]"] = {
388655,
},
["Bereit zum Schmieden"] = {
388658,
},
["Beruhigende Präsenz"] = {
388664,
424526,
424530,
1234549,
},
["Channel: Sharpen Sword (T3) [DNT]"] = {
388666,
},
["Dicke Luft"] = {
388671,
},
["Initiative des Himmelsreiters"] = {
388672,
},
["Wildheit von Xuen"] = {
388674,
},
["Murloc"] = {
388675,
388678,
1291227,
1291228,
1291229,
1291230,
1292324,
},
["First bee warning [DNT]"] = {
388677,
},
["Flüchtige Nebel"] = {
388681,
},
["Feuerbereit"] = {
388687,
},
["Großes Mrgrglhjorn"] = {
388689,
396965,
396968,
},
["Anfeuern"] = {
388690,
},
["Hidden Key [DNT]"] = {
388693,
388995,
388999,
},
["Dragon Chair Object Activation [DNT]"] = {
388697,
},
["Rasendes Wegputzen"] = {
388698,
388708,
388714,
},
["Ping Duckling Summons (This One Works) [DNT]"] = {
388700,
390141,
390143,
390146,
},
["Arkane Übertragung"] = {
388704,
},
["[DNT] Remove Quest Item"] = {
388705,
389528,
},
["Pelzbündel tragen"] = {
388709,
},
["Verzaubernder Blitz"] = {
388715,
},
["Water Vortex [DNT]"] = {
388718,
},
["[PH] Perception Increase"] = {
388723,
},
["Fish jump to net [DNT]"] = {
388725,
},
["[PH] Finesse Increase"] = {
388726,
},
["Feuerspurbereiter"] = {
388729,
388733,
},
["Gorlocs \"Leckerli\""] = {
388730,
},
["[DNT] Cosmetic Phase Aura - Drakonid"] = {
388732,
},
["[DNT] Brazier Necro Flame"] = {
388734,
},
["[DNT] Cosmetic Phase Aura - Djaradin"] = {
388736,
},
["[DNT] Brazier Soul Flame"] = {
388738,
},
["Uralte Konkordanz"] = {
388740,
389391,
},
["[DNT] I Am Pelt Bundle"] = {
388742,
},
["Arkane Trägheit"] = {
388746,
388753,
388864,
},
["Kill Credit: Destroy Half Arch 1 [DNT]"] = {
388748,
},
["Kill Credit: Destroy Bone Pile [DNT]"] = {
388749,
},
["Kill Credit: Destroy Dragon Rubble [DNT]"] = {
388751,
},
["Kill Credit: Destroy Dragon Table 1 [DNT]"] = {
388752,
},
["[DNT] Escape Rope"] = {
388756,
},
["[DNT] Post Tyrhold Aura"] = {
388761,
},
["Zangengriff"] = {
388764,
1270432,
},
["Kill Credit: Destroy Half Arch 1a [DNT]"] = {
388765,
},
["Ohuna reiten"] = {
388766,
},
["Kill Credit: Destroy Dragon Table 2a [DNT]"] = {
388768,
},
["Kill Credit: Destroy Dragon Brazier [DNT]"] = {
388771,
},
["Krabbenlos"] = {
388774,
},
["[DNT] Granyth Energy"] = {
388776,
},
["[DNT] Granyth Energize (Fills in 27s)"] = {
388778,
},
["Weg des Kranichs"] = {
388779,
},
["Murlocgestalt"] = {
388780,
413808,
},
["Disarm Aura [DNT]"] = {
388783,
},
["Weapon Visual Kolgar [DNT]"] = {
388784,
},
["Weapon Visual Duroz [DNT]"] = {
388785,
},
["Quest Abbrechen: Klettern (Dreck) (JDA)"] = {
388787,
},
["Schlummernder Peitscher"] = {
388789,
},
["Dok Charlys dringende Nachricht"] = {
388790,
},
["Maintain Aura: Doc Nanners [DNT]"] = {
388791,
},
["Despawn Instantly [DNT]"] = {
388792,
391010,
391355,
391364,
410665,
425520,
1279793,
},
["Kill Credit: Healed Whelp Interact"] = {
388793,
},
["Run Away [DNT]"] = {
388794,
391007,
391354,
391362,
410547,
425514,
1279782,
},
["Beladen mit Pelzbündel"] = {
388795,
},
["Drakonisches Rezept in der Flasche"] = {
388800,
},
["Altes Rezept in der Flasche"] = {
388802,
},
["Überglücklich"] = {
388805,
},
["Anmut des Kranichs"] = {
388811,
},
["Geschwinde Stärkung"] = {
388813,
},
["Eisenhüllengebräu"] = {
388814,
},
["Arkane Vergrößerung"] = {
388818,
},
["Arkane Komprimierung"] = {
388819,
},
["Kraftvakuum"] = {
388821,
},
["Cosmetic - Baby Turtle Sitting on a Log [DNT]"] = {
388823,
},
["Channel: Watering Plants [DNT]"] = {
388824,
425256,
},
["Fähigkeitsausruf: Arkane Eruption"] = {
388826,
},
["Erleuchtetes Potenzial"] = {
388828,
},
["Explosive Elemente"] = {
388829,
},
["Furor des Kampfes"] = {
388830,
},
["Osoria spricht"] = {
388831,
},
["Verbrühende Flammen"] = {
388832,
},
["Fähigkeitsausruf: Kristallines Brüllen"] = {
388834,
388836,
388837,
},
["Trauerndes Klagen"] = {
388835,
},
["[DNT] Summon Flame Sentry"] = {
388838,
},
["Fähigkeitsausruf: Entfesselte Zerstörung"] = {
388839,
},
["Fähigkeitsausruf: Spielercharaktertod"] = {
388840,
388842,
},
["Weitreichender Wirbel"] = {
388846,
},
["Schnelldiffusion"] = {
388847,
},
["Kranichvortex"] = {
388848,
},
["Arkaner Arrest"] = {
388851,
},
["Berührung des Tigers"] = {
388856,
},
["Infusorsprungansturm"] = {
388859,
},
["RP Skip [DNT]"] = {
388861,
390125,
397821,
419704,
422749,
437087,
1287709,
},
["Ketten der Mrgrlung"] = {
388869,
},
["[DNT] Decay Gnoll Creature Death"] = {
388871,
},
["Verbesserte Entgiftung"] = {
388874,
},
["Kill Credit: Coneflower [DNT]"] = {
388890,
},
["Kill Credit: Shallowlily [DNT]"] = {
388891,
},
["Arkane Stasis abbrechen"] = {
388893,
},
["Bürsten"] = {
388896,
1249545,
1249546,
1254957,
},
["Feuerprobe von Nokhudon VO Abklingzeitaura"] = {
388904,
},
["Launen des Schicksals"] = {
388905,
},
["Zertrennendes Schlitzen"] = {
388911,
388912,
},
["Push Potion [DNT]"] = {
388915,
},
["Eishülle"] = {
390306,
},
["Arkanen Arrest abbrechen"] = {
388919,
},
["Duroz Axe Stalker Appearance [DNT]"] = {
388921,
},
["Valdrakkenabkommen"] = {
388922,
},
["Gestohlene Totems"] = {
388926,
},
["Negasprung"] = {
388928,
388936,
},
["[DNT] Summon Riding Bakar"] = {
388932,
388938,
388989,
388990,
388992,
388994,
391838,
391839,
391841,
},
["Damage Taken Reduced by 90% [DNT]"] = {
388937,
},
["Heimtückischer Hinterhalt"] = {
388942,
388982,
388984,
},
["Weyrnruh, erstes Mal"] = {
388943,
},
["Belagerung der Drachenfluchfestung"] = {
388945,
},
["Drachenreitenweltquests"] = {
388947,
},
["Push Vessel [DNT]"] = {
388950,
},
["Unkontrollierte Energie"] = {
388951,
},
["Bonusvorräte I"] = {
388955,
},
["Questreihe: Valdrakken, Questreihe 1"] = {
388956,
},
["Gemeinschaftliche Festmahle"] = {
388961,
},
["Fauliges Zubeißen"] = {
388962,
},
["Sagen des Champions der Tuskarr"] = {
388964,
},
["Questreihe: Valdrakken, Questreihe 2"] = {
388967,
},
["Angellöcher"] = {
388968,
},
["Nokhudon Proving Grounds Reaction Trigger - Low Health"] = {
388969,
},
["Nokhudon Proving Grounds Reaction Trigger"] = {
388970,
},
["Bonusvorräte II"] = {
388972,
},
["Ruf nach der Familie"] = {
388974,
420776,
424701,
424787,
},
["Verbündeter der Drachen"] = {
388978,
},
["Titanenberührte Teleportation"] = {
388983,
390398,
},
["Fischtruhen"] = {
388985,
},
["Hit By \"Treat\" [DNT]"] = {
388986,
},
["Weapon Visual Duroz- Hand [DNT]"] = {
388987,
},
["Sturmblockade"] = {
388991,
389015,
},
["Alia Scene (DNT)"] = {
388993,
389004,
},
["[DNT] Throw Ingots"] = {
389000,
},
["[DNT] Throw Ingot"] = {
389003,
},
["Irideus' Energiekern"] = {
389005,
398052,
},
["Credit: Attune the Power Core"] = {
389008,
},
["[DNT] Ping Angry Swog"] = {
389009,
},
["Kill Credit: Shallowlily Spawn [DNT]"] = {
389010,
},
["Odyns Zornmodifikator"] = {
389014,
},
["Wellenlängendissonanz"] = {
389016,
},
["Rückkehr nach Maruukai"] = {
389017,
},
["Day Blocker Aura [DNT]"] = {
389018,
},
["Kugelkanonade"] = {
389019,
389020,
468880,
471419,
471574,
},
["von Iskaara"] = {
389021,
},
["Sagen der Champions der Dracheninseln"] = {
389024,
},
["Dual Weapon Visual Kolgar [DNT]"] = {
389025,
},
["Toxisch"] = {
425526,
},
["Geodenstücke beschwören"] = {
389042,
389043,
},
["Boshafter Sprung"] = {
389054,
389055,
},
["Titanenberührtes Portal"] = {
389057,
389127,
390400,
},
["[DNT] Summon Scale"] = {
389060,
},
["Helfende Bänder"] = {
389061,
},
["Kolgar Axe Stalker Appearance [DNT]"] = {
389062,
},
["Kern bei 20% - Unterhaltung beginnen"] = {
389063,
},
["Kern bei 60% - Unterhaltung beginnen"] = {
389064,
},
["Kern bei 100% - Unterhaltung beginnen"] = {
389065,
},
["Zugknopf aktivieren"] = {
389066,
},
["Zieht!"] = {
389067,
453597,
},
["Zieht! (Abschluss)"] = {
389069,
},
["Kolgar Drink Beer [DNT]"] = {
389070,
},
["Trigger Summons and Cancel Hunting Party"] = {
389071,
},
["Eine Sammlung meiner Selbst"] = {
389087,
389091,
389115,
},
["Feuerhologrammaufzeichnung"] = {
389073,
},
["Zombifiziert"] = {
413830,
},
["Chose Ale [DNT]"] = {
389076,
},
["Chose Wine [DNT]"] = {
389077,
},
["Chose Tea [DNT]"] = {
389078,
},
["Chose Fruity [DNT]"] = {
389079,
},
["Münzexplosion"] = {
389083,
389111,
},
["Ein letzter Trunk"] = {
389084,
389085,
},
["Bakarbiss"] = {
389086,
},
["Drachenreiterset"] = {
389088,
},
["Eishologrammaufzeichnung"] = {
389089,
},
["Unerträglicher Geruch"] = {
389107,
},
["Helfender Bänderruck"] = {
389093,
},
["Windhologrammaufzeichnung"] = {
389094,
},
["Erdhologrammaufzeichnung"] = {
389095,
},
["Kite Fall [DNT]"] = {
389100,
},
["Energiekernknopf aktivieren"] = {
389105,
},
["Kite Rope - Tuskarr [DNT]"] = {
389108,
},
["Zahn"] = {
389112,
},
["Klingenschluchtsegen"] = {
389114,
},
["[DNT] End Story Ping"] = {
389121,
},
["Geschoren"] = {
389122,
},
["Energiekern einlegen"] = {
389124,
},
["Hornschreiterlasso"] = {
389130,
394296,
},
["Souls Freed Scene (DNT)"] = {
389132,
},
["[DNT] End Story Ping - Scary"] = {
389137,
},
["Primalistengefängnis"] = {
389142,
389156,
},
["Fishing Net In Bounds [DNT]"] = {
389141,
},
["[DNT]Accelerated Aging"] = {
389147,
389299,
389309,
},
["Butterfly Visual [DNT]"] = {
389155,
},
["Gletschersturm"] = {
389158,
389159,
},
["Zeitlose Sicht"] = {
389165,
389169,
},
["Crab Visual [DNT]"] = {
389167,
},
["Sättigende Moschushirschspeise"] = {
389174,
},
["Igittigitt"] = {
389177,
},
["Unberechenbare Flammen"] = {
389182,
},
["First Rune Touched (DNT)"] = {
389185,
},
["Rune Drawing (DNT)"] = {
389186,
},
["Kill Credit: Burden Console [DNT]"] = {
389189,
},
["Kill Credit: Vigilance Console [DNT]"] = {
389197,
},
["Kill Credit: Judgment Console [DNT]"] = {
389198,
},
["[DNT] Transform"] = {
389206,
389207,
389208,
444613,
454707,
1300401,
},
["Gefrorener Portalstein"] = {
389209,
},
["Frostkoloss beschwören"] = {
389210,
389211,
389212,
},
["Springende Flamme"] = {
389213,
},
["Conjured Goods [DNT]"] = {
389215,
},
["Conjured Goods Stolen Area Trigger [DNT]"] = {
389216,
},
["[DNT] Bleeding Out"] = {
389217,
},
["Conjured Goods Stolen Proc [DNT]"] = {
389218,
},
["Eindämmungsvorrichtung"] = {
389219,
},
["[DNT]Plant a Flower"] = {
389222,
389224,
389225,
389226,
389227,
389228,
389230,
389231,
},
["Conjured Goods Stolen Proc Event [DNT]"] = {
389223,
},
["Blume pflanzen"] = {
389232,
389238,
},
["[DNT] Flower Planted"] = {
389237,
},
["[DNT] Sabellian Rep Turn-In"] = {
389241,
389256,
},
["Arcane Mana [DNT]"] = {
389340,
},
["Gezackte Blüten"] = {
389251,
389253,
},
["[DNT] Wrathion Rep Turn-In"] = {
389254,
389305,
},
["Wand geschmolzen - Gespräch beginnen"] = {
389259,
},
["[DNT]Give Fang Flap Fire Achievement"] = {
389265,
},
["IGC: Raszageth die Sturmfresserin (Wiederholung)"] = {
389281,
},
["[DNT] Incense Bowl"] = {
389282,
},
["Spielzeugente werfen"] = {
389283,
389288,
},
["Leerenberührter Schrecken"] = {
389310,
},
["Nullschlag"] = {
426796,
426797,
426835,
1254900,
1254927,
1266971,
},
["[DNT] Yuma Stopped Walking"] = {
389315,
},
["[DNT] Teleport to Random Dragon Isles Location"] = {
389316,
389332,
389333,
389335,
389336,
389337,
389338,
389339,
389341,
389342,
389344,
389345,
389346,
389347,
389349,
389350,
389352,
389354,
389355,
390226,
},
["Ping Emberthal Summon Tablet 1 [DNT]"] = {
389318,
},
["Ping Emberthal Summon Tablet 2 [DNT]"] = {
389320,
},
["Ping Emberthal Summon Tablet 3 [DNT]"] = {
389321,
},
["Flackernde Regression"] = {
389322,
401465,
},
["[DNT] Sound - Activate Test Sound Aura"] = {
389326,
},
["RP Scene Leymor Approach Convo"] = {
389330,
},
["Zauberereignisschub von 'Assassinen beschwören'"] = {
389348,
},
["RP Scene Leymor Defeat Convo"] = {
389351,
},
["[DNT] Teleport Target"] = {
389356,
},
["RP Scene Azureblade Defeat Convo"] = {
389365,
},
["RP Scene Books of Translocation Convo"] = {
389369,
},
["RP Scene Telash Defeat Convo"] = {
389370,
},
["RP Scene Umbrelskul Defeat Convo"] = {
389371,
},
["[DNT] I Am Sheep or Taivan"] = {
389373,
},
["RP Scene Wild Magic Convo"] = {
389374,
},
["Experiment des 3. Jahres Raute 302 Komma 5"] = {
389375,
},
["[DNT] Summon Pickup"] = {
389377,
},
["RP Scene Telash Greywing Approach Convo"] = {
389379,
},
["RP Scene Umbreskul Approach Convo"] = {
389380,
},
["Mit Harpune verfehlt"] = {
389381,
},
["RP Scene Azureblade Approach Convo"] = {
389382,
},
["[DNT] Kill Credit - Yak Milk Pudding Purchased"] = {
389383,
},
["Im'bunatas Segen"] = {
389385,
},
["Emberthal Fire Channel [DNT]"] = {
389386,
},
["Magisches Energiefeld"] = {
389388,
},
["Im'bunatas Zorn"] = {
389392,
389408,
395060,
},
["Geldschlacht!"] = {
389393,
},
["Auf Geld stehen"] = {
389399,
},
["Anmutiges Ausweichen"] = {
389624,
389625,
389626,
},
["Regenerativer Lebensraub"] = {
389984,
389995,
389998,
},
["Schnelle Heimkehr"] = {
390001,
390002,
390004,
},
["Titanversetztes Drakoniumvorkommen"] = {
389406,
},
["Urdrakoniumvorkommen"] = {
389409,
},
["Wachsende Kristalle"] = {
389411,
},
["Gehärtetes Drakoniumvorkommen"] = {
389413,
},
["Spider Ambient Scene (DNT)"] = {
389415,
},
["Bewegungsbeschleunigung"] = {
390112,
390113,
390114,
},
["Reserve der Intelligenz"] = {
390116,
390117,
390119,
},
["Anhaltende Stärke"] = {
390120,
390121,
390122,
},
["Wutentbranntes Drakoniumvorkommen"] = {
389420,
},
["Examine Explosives Clue (DNT)"] = {
389421,
},
["Yu'lons Segen"] = {
389422,
},
["Funken der Genialität erzeugen"] = {
389432,
},
["Ice Visual [DNT]"] = {
389436,
},
["[DNT] Test - Wolf Mask"] = {
389440,
},
["Neuer Kern installiert"] = {
389445,
},
["Warnradius"] = {
389447,
},
["RP Scene Telash Defeat Teleport"] = {
389451,
},
["RP Scene Umbreskul Defeated Teleport"] = {
389452,
},
["Eismacht [DNT]"] = {
389453,
389454,
},
["[DNT] Teleporter to Academy - Area Trigger Visual"] = {
389455,
},
["Turmteleport"] = {
389456,
},
["Von magischer Energie umgeben"] = {
389457,
},
["Drakoniumflöz"] = {
389458,
},
["Geschmolzenes Serevitvorkommen"] = {
389459,
},
["Reiches Serevitvorkommen"] = {
389460,
},
["Titanenberührtes Serevitvorkommen"] = {
389461,
},
["Urserevitvorkommen"] = {
389462,
},
["Gehärtetes Serevitvorkommen"] = {
389463,
},
["Wutentbranntes Serevitvorkommen"] = {
389464,
},
["Serevitflöz"] = {
389465,
},
["Steamy Romance Novel Signing [DNT]"] = {
389470,
},
["Scharfes Flunkgift"] = {
389472,
},
["Eisiger Schwall"] = {
389477,
},
["Brise des Ebenenläufers"] = {
390098,
390099,
390100,
},
["Sicherheit des Reiters"] = {
390102,
390103,
390104,
},
["Tor des sengenden Feuers"] = {
389481,
},
["Tor der rauschenden Winde"] = {
389483,
},
["RP Scene Telash Defeated Teleport"] = {
389491,
},
["Funke der Ursprünglichen"] = {
390529,
390579,
},
["Mentale Zerrüttung"] = {
389499,
},
["Schwurbrosche des roten Drachenschwarms"] = {
389501,
},
["Bakarbegleiter"] = {
396532,
396648,
},
["Zerfetzendes Schlitzen"] = {
389505,
},
["Arkanes Flattern"] = {
389509,
},
["Umgeben von Magie"] = {
389510,
},
["Schwurbrosche des bronzenen Drachenschwarms"] = {
389512,
},
["Schwurbrosche des schwarzen Drachenschwarms"] = {
389516,
},
["Schwerer Hüpfer"] = {
389517,
389524,
389529,
},
["Schwurbrosche des blauen Drachenschwarms"] = {
389521,
},
["Steinerner Schwinger"] = {
389526,
},
["Robuste Schuppen"] = {
389527,
389535,
396590,
},
["Schuppenschlag"] = {
389533,
434069,
},
["Schwurbrosche des grünen Drachenschwarms"] = {
389536,
},
["Brennende Schrift"] = {
390164,
390165,
390167,
390168,
396768,
},
["Kill Credit: Makko Journal Page"] = {
389538,
},
["Irdene Schrift"] = {
390170,
390172,
390183,
390190,
396784,
},
["Weise Verfügung"] = {
390215,
390216,
390217,
390219,
396791,
},
["Gefrorene Schrift"] = {
390242,
390243,
390244,
390246,
396816,
},
["Wehende Schrift"] = {
390247,
390248,
390249,
390251,
396818,
},
["Brennende Hingabe"] = {
390340,
390341,
390342,
396822,
},
["Irdene Hingabe"] = {
390345,
390346,
390347,
390348,
396824,
},
["Weise Hingabe"] = {
390222,
390224,
390227,
390229,
396811,
},
["Gefrorene Hingabe"] = {
390351,
390352,
390353,
396826,
},
["RTC: PAA (DNT)"] = {
389554,
},
["Wehende Hingabe"] = {
390357,
390358,
390359,
390360,
396848,
},
["[DNT] Shell basket"] = {
389565,
421372,
},
["Oschi beschwören - Schnupperwind"] = {
389566,
},
["Harter Hieb"] = {
389567,
},
["Oschi beschwören - Skald"] = {
389568,
},
["[DNT] Bazuals schleudernder Rückstoß"] = {
389569,
},
["Hütet sie doch selbst!"] = {
389571,
389573,
},
["Nah am Herzen"] = {
389574,
389684,
},
["Großzügiger Guss"] = {
389575,
389685,
},
["Profaner Handel"] = {
394747,
},
["Nicht unterkriegen lassen"] = {
389577,
390239,
1271484,
},
["Nachhallende Fäuste"] = {
389578,
},
["Rettet sie alle"] = {
389579,
},
["Hütet Sie doch selbst abbrechen"] = {
389580,
},
["[DNT]Goblin Wine Visuals"] = {
389585,
},
["Dämonische Abhärtung"] = {
1266307,
},
["[DNT] Orb Visual 2"] = {
389591,
},
["[DNT] Orb Visual 3"] = {
389593,
},
["[DNT] Yuma Turns Settogosa in to a Welp"] = {
389595,
},
["Kill Credit: Stone Fragment"] = {
389596,
},
["[DNT] Stubborn Ram Zone"] = {
389598,
},
["Kill Credit: Stone Fragment from HORNSWOG"] = {
389607,
},
["Hilfe von oben"] = {
389610,
},
["Kleine Freunde"] = {
389611,
},
["Skyboxmeister"] = {
389622,
},
["Mentorschaft der Shikaar"] = {
389628,
},
["Heiße Suppe"] = {
389635,
390128,
},
["[DNT] Drakonid Wearing Fancy Sunglasses"] = {
389639,
},
["Summon Bubbled Duckling 2 [DNT]"] = {
389646,
389647,
},
["Mit Blut bedeckt"] = {
389649,
395774,
},
["Meistertreiber"] = {
389654,
424558,
},
["Summon Bubbled Duckling 3 [DNT]"] = {
389656,
389657,
},
["Summon Bubbled Duckling 4 [DNT]"] = {
389658,
389661,
},
["Schlangenbiss"] = {
389660,
},
["Summon Bubbled Duckling 5 [DNT]"] = {
389662,
389663,
},
["Verderbte Geschosse"] = {
389665,
389666,
},
["[DNT]Tina's Little Top Hat"] = {
389670,
},
["Verblichene Freunde"] = {
389672,
},
["Umklammernder Griff"] = {
389679,
},
["Teleport Taken Ping Summons [DNT]"] = {
389680,
},
["Loc 2 Net 1 Controller Aura [DNT]"] = {
389689,
},
["Fischernetz auslegen [DNT]"] = {
389690,
},
["Collect Fishing Net [DNT]"] = {
389691,
},
["Verlängerte Zeichen"] = {
389697,
},
["Geschmolzenes Vorkommen überladen"] = {
389700,
},
["Gehärtetes Vorkommen überladen"] = {
389701,
},
["Ursprüngliches Vorkommen überladen"] = {
389702,
},
["Titanenvorkommen überladen"] = {
389703,
},
["Wutentbranntes Vorkommen überladen"] = {
389704,
},
["Ketten des Zorns"] = {
389715,
},
["Crystallized Horror Spell [DNT]"] = {
389719,
},
["Verkalkte Stacheln"] = {
389720,
391171,
},
["Verlängerte Stacheln"] = {
389721,
},
["Teufelsfeuerfaust"] = {
389724,
1265751,
1265759,
},
["Cosmetic - SitHigh and Drink Breakable (10.0 Explorers Tankard)"] = {
389730,
},
["Kristallentferner"] = {
389731,
389735,
389739,
389740,
389742,
408430,
408432,
408433,
408436,
408437,
461178,
},
["Flammender Niedergang"] = {
389732,
},
["Lied des Lebens"] = {
389733,
393290,
393291,
393292,
393293,
},
["RTC: RTE (DNT)"] = {
389736,
},
["Kill Credit: Watcher Log Create Item Only"] = {
389738,
},
["[DNT] Flag Quest"] = {
436533,
441562,
449004,
453050,
464288,
464289,
464675,
1252743,
1319262,
1319263,
1319264,
1319265,
1319266,
1319267,
1319268,
1326537,
},
["Starker Waffenarm"] = {
389757,
400198,
400803,
},
["Portal zu Boss 02 des Azurblauen Gewölbes"] = {
389770,
},
["Cosmetic Aura: Lasso [DNT]"] = {
389771,
1270783,
},
["[DNT] Dissolve"] = {
419119,
1314282,
},
["Portal zu Boss 03 des Azurblauen Gewölbes"] = {
389773,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["Gedünsteter Hai"] = {
389780,
},
["Illusorische Verzierung: Feuer"] = {
389782,
393457,
},
["Stockfinster"] = {
389783,
},
["[DNT] Flying Aura"] = {
389784,
},
["Abkürzungsportal"] = {
389786,
},
["Die Schwachen ausbeuten"] = {
389806,
},
["Privatveranstaltung"] = {
389795,
392679,
392680,
},
["Präzise Zeichen"] = {
389799,
389828,
},
["Start Timer [DNT]"] = {
389800,
401483,
},
["Weises Amalgam"] = {
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
},
["Räuberische Instinkte"] = {
389808,
},
["Pyroklastischer Ausstoß"] = {
389814,
},
["Runenstein tragen"] = {
389821,
403563,
},
["Uldaman: Push Dungeon Quest [DNT]"] = {
389822,
},
["[DNT] Hands on Hips!"] = {
389832,
},
["Cosmetic Aura: Watering Can [DNT]"] = {
389833,
394839,
},
["10.0 Dragonriding - Lithragosa Enable Passengers"] = {
389834,
},
["10.0 Dragonriding - Lithragosa Disable Passengers"] = {
389836,
},
["Kill Credit: Tuskarr Incense [DNT]"] = {
389837,
},
["Kill Credit: Fish Offering [DNT]"] = {
389838,
},
["[DNT] Dragonspawn Holding Paper - Breakable"] = {
389852,
},
["Facility Escape Door Close [DNT]"] = {
389857,
},
["Raining [DNT]"] = {
389862,
},
["Baby's Gore Burst [DNT]"] = {
389863,
},
["Ipko Spirit [DNT]"] = {
389864,
},
["Sperrfeuer des Windläufers"] = {
389866,
},
["Bombardier"] = {
389880,
459859,
},
["Gezackte Schüsse"] = {
389882,
},
["Schwebende Rune"] = {
389883,
389884,
389885,
},
["Fire Burst (DNT)"] = {
389888,
389891,
389892,
389893,
389894,
},
["Lava Orb Summon (DNT)"] = {
389889,
},
["Blockierter Flunker"] = {
389895,
},
["Broken Fishing Pole Stalker Appearance [DNT]"] = {
389897,
},
["Arkane Konvergenz"] = {
389898,
1232413,
1232414,
1232415,
1232590,
1232596,
1232598,
1232645,
},
["Titanengefängnis entladen"] = {
389925,
},
["Orb Visual Updater [DNT]"] = {
389939,
},
["[DNT] Clap Ping"] = {
389940,
},
["Oschi beschwören (zukünftiges Festmahl, gedünstet)"] = {
389941,
},
["[DNT] Shock Water"] = {
389944,
},
["Recovering Lost Luggage [DNT]"] = {
389945,
},
["Illusion Despawn Visual [DNT]"] = {
389955,
},
["Oschi beschwören (Krabbe)"] = {
389961,
},
["[DNT] Fetter"] = {
389974,
},
["Massenentfachung"] = {
389981,
},
["[DNT] Ambush Event Conclusion"] = {
389983,
},
["[DNT] Grounding Spear"] = {
389989,
389993,
390494,
},
["[DNT] Summon Magic Broom"] = {
389990,
},
["Wissen und Macht"] = {
389991,
},
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["Jähzorn abscheren"] = {
389997,
},
["Motorrad"] = {
390000,
},
["Qual des Berserkers"] = {
390123,
},
["Szepter des Spektakels: Feuer"] = {
390149,
391196,
},
["Uraltes Portal: Rusza'thar-Vorstoß"] = {
390126,
},
["Qual des Titanen"] = {
390135,
},
["Qual des Klingenmeisters"] = {
390138,
},
["Qual des Kriegsfürsten"] = {
390140,
},
["Rastloser Jäger"] = {
390142,
390212,
},
["Vulkanischer Schmetterschlag"] = {
390151,
},
["Konvergenzexplosion"] = {
390153,
390214,
},
["Ergötzende Stöße"] = {
390162,
},
["Seuchenmeisterschaft"] = {
390166,
},
["Lager Antonidas: Khadgar trifft Glutthal und Grauschwinge"] = {
390174,
},
["[DNT] Ping Mushroom"] = {
390199,
},
["Spielercharaktere schützen [DNT]"] = {
390201,
},
["[DNT] Shrinking"] = {
390206,
},
["Wilder Sprint"] = {
390207,
390355,
390496,
390502,
390531,
390537,
390593,
391739,
},
["Gewölberune aktivieren [DNT]"] = {
390209,
},
["Arkane Beschwörungen"] = {
390233,
},
["Szepter des Spektakels: Frost"] = {
390273,
391197,
},
["Eingeweideexplosion"] = {
390236,
},
["Pilz setzen"] = {
390237,
},
["Inaktive Gewölberune [DNT]"] = {
390238,
},
["Adlertraining"] = {
390250,
},
["[DNT] Zorig goes home"] = {
390254,
},
["Trigger Explosives (DNT)"] = {
390257,
392616,
},
["Kommandant der Toten"] = {
390264,
},
["Rennzeiten im Drachenreiten"] = {
390261,
390429,
},
["Shocking Cosmetic"] = {
390265,
390266,
},
["Verbessertes Segeln"] = {
390280,
390356,
390877,
390878,
392564,
},
["Rastet mit Eurem Adler"] = {
390281,
},
["Bubbled Duckling Weekly Blocker [DNT]"] = {
390284,
},
["Wassererscheinung"] = {
390293,
441746,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Schedule Mail [DNT]"] = {
390307,
},
["Eisige Geysire"] = {
390323,
},
["Bird Intro Conversation"] = {
390325,
},
["Kurbelknallblaster"] = {
390349,
},
["[DNT] Apply Override"] = {
390369,
390477,
390729,
390733,
390737,
390741,
},
["Stabilisierendes Arkana"] = {
390372,
390728,
390732,
390736,
390740,
},
["Glas schütteln"] = {
390374,
390478,
390503,
390726,
390727,
390730,
390734,
390738,
390742,
441961,
},
["Placeholder Talent"] = {
390376,
},
["Segelverstärker autorisiert"] = {
390379,
},
["[DNT] Titan Holographic Memory"] = {
390383,
397542,
},
["Uraltes Kugelfragment"] = {
390384,
},
["Cancel Drink Auras [DNT]"] = {
390387,
},
["Elementarverbindung"] = {
390388,
390393,
1262845,
},
["Elementarkraut überladen"] = {
390392,
},
["Water Funnel [DNT]"] = {
390394,
},
["Portalenergie"] = {
390396,
},
["Blitzende Barriere"] = {
390397,
},
["Channel: Elemental Beam [DNT]"] = {
390402,
},
["10.0 Explorers - Ch1Q6 - NPCs Move for Ch2"] = {
390405,
},
["Verbindung bannen"] = {
390409,
},
["Kontrollierter Verfall"] = {
390418,
},
["Dezimierender Hagel"] = {
390422,
390424,
390425,
390432,
390433,
394466,
394468,
394469,
394471,
394472,
},
["Eisige Blütenblätter"] = {
390423,
},
["10.0. Blues flying to Thladrazsuz (YGR) [DNT]"] = {
390426,
},
["Quests des Nebligen Tals der Phase 2 beginnen"] = {
390445,
},
["Neuer Freund"] = {
390446,
397178,
},
["Halle der Aspekte, Quest annehmen, Ping"] = {
390447,
},
["Aktivierung abgeschlossen"] = {
390448,
},
["Spray Water [DNT]"] = {
390452,
1219703,
},
["Titanischer Schild"] = {
390454,
},
["Conversation: Zeppelin Master [DNT]"] = {
390455,
},
["Holding Crab [DNT]"] = {
390456,
},
["Titanische Geschwindigkeit"] = {
390457,
},
["Stromschwinger"] = {
390517,
},
["Gletscherklauen"] = {
390470,
},
["Mal der Arktis"] = {
390472,
},
["Add Vigor [DNT]"] = {
390475,
},
["Schneller Spurt"] = {
390481,
390485,
391738,
392592,
392629,
},
["Uraltes Portal: Himmelhochobservatorium"] = {
390491,
},
["Kobaltschub"] = {
390493,
},
["Venderthvan Name Override [DNT]"] = {
390495,
},
["Uraltes Portal: Vakthros"] = {
390498,
},
["Uraltes Portal: Algeth'era"] = {
390504,
},
["[DNT] Entrance RP Convo"] = {
390510,
},
["Aufbrechende Erde"] = {
390511,
390514,
412366,
412372,
412394,
420476,
420477,
},
["Azurblaues Erheben"] = {
390516,
390618,
390621,
},
["Kill Credit: Watcher Log Collected + Create Item ALT"] = {
390519,
},
["[DNT] Hold Nezzie"] = {
390520,
},
["Uraltes Portal: Grenze des Äons"] = {
390522,
},
["'Vorwärtsschub'-Highlight"] = {
390550,
},
["'Aufstieg gen Himmel'-Highlight"] = {
390555,
},
["[DNT] Tremors - Targeting"] = {
390556,
},
["Flussfontäne"] = {
391737,
},
["Pet Saver Area Trigger"] = {
390562,
},
["Speer tragen"] = {
390574,
},
["Paladin Hotfix Test A"] = {
390575,
390629,
},
["Paladin Hotfix Test B"] = {
390576,
390630,
},
["Goblintretmine"] = {
398142,
401274,
401275,
},
["Furorion-Test verlassen"] = {
390582,
},
["Holzschneider"] = {
390583,
391736,
},
["Speer ausrüsten"] = {
390585,
},
["[DNT] Humanoid Holding Paper"] = {
390594,
},
["Netzkokon"] = {
390609,
390791,
},
["Overload - Decay (DNT)"] = {
390611,
},
["Knochenraserei"] = {
390613,
390624,
390805,
390819,
390836,
},
["Handlungsaufruf"] = {
390623,
},
["Ottukzähmung"] = {
390631,
},
["Verbessertes Läutern"] = {
390632,
},
["Gewährt +1 Währung: Ruhmstufe 8"] = {
390634,
},
["Regen der Zerstörung"] = {
1297093,
1297102,
1297104,
1297105,
1297107,
},
["Glutthal und Telash von den Azurarchiven treffen Sindragosa"] = {
390637,
},
["Azurblaue Fraktion"] = {
390640,
},
["Monolithfaust"] = {
390644,
396317,
},
["Gewährt +1 Währung: Ruhmstufe 10"] = {
390645,
},
["Remove Pepper Override Spell [DNT]"] = {
390648,
},
["Gewährt +1 Währung: Ruhmstufe 13"] = {
390656,
},
["Unstable Crystal (DNT)"] = {
390657,
},
["Gewährt +1 Währung: Ruhmstufe 15"] = {
390658,
},
["Gewährt +1 Währung: Ruhmstufe 17"] = {
390659,
},
["In Fishing Hole: Roaring Dragonsprings [DNT]"] = {
390662,
},
["In Fishing Hole: Tyrhold [DNT]"] = {
390663,
},
["In Fishing Hole: Burning Ascent [DNT]"] = {
390664,
},
["Gewährt +1 Währung: Ruhmstufe 20"] = {
390665,
},
["Grant +1 Currency: Renown 23"] = {
390666,
},
["Verbessertes Verblassen"] = {
390670,
},
["Blase außerhalb des Rings"] = {
390671,
},
["Tektonische Jagd"] = {
390680,
390681,
390801,
394430,
394431,
394434,
},
["Glänzender Schüler"] = {
390684,
},
["Schmerzhafte Strafe"] = {
390686,
},
["Loc 2 Net 2 Controller Aura [DNT]"] = {
390694,
},
["Loc 3 Net 1 Controller Aura [DNT]"] = {
390695,
},
["Loc 3 Net 2 Controller Aura [DNT]"] = {
390698,
},
["Loc 4 Net 1 Controller Aura [DNT]"] = {
390699,
},
["Loc 4 Net 2 Controller Aura [DNT]"] = {
390700,
},
["Loc 5 Net 1 Controller Aura [DNT]"] = {
390701,
},
["Loc 5 Net 2 Controller Aura [DNT]"] = {
390702,
},
["Zwielichtgleichgewicht"] = {
390705,
390706,
390707,
},
["Zusätzliches Netz - Tosende Drachenquellen"] = {
390723,
},
["Overload - Frigid (DNT)"] = {
390751,
390754,
390768,
390769,
},
["Mammutstampfen"] = {
390766,
},
["Gesegnete Erholung"] = {
390767,
},
["Leerenbeschwörung"] = {
390770,
391218,
1234124,
1237761,
},
["Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390773,
},
["[DNT] Teleport to Camp Aylaag A"] = {
390774,
},
["[DNT] Teleport to Camp Aylaag B"] = {
390775,
},
["[DNT] Teleport to Camp Aylaag C"] = {
390776,
},
["Sindragosa und Telash von den Azurarchiven streiten sich"] = {
390779,
},
["Urschildkrötenpanzer"] = {
390785,
},
["Oschi beschwören - Ureisbär"] = {
390789,
},
["10.0 Unique - Azure Span - Tuskarr - Triggered - Elite - Ice Bear (PN)"] = {
390793,
},
["Cancel Aura - Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390795,
},
["[DNT] Summon Spiderlings"] = {
390797,
390803,
456121,
463812,
},
["Questgegenstand zerstören: Ruhmstufe 8"] = {
390799,
},
["Gerammt"] = {
390804,
},
["Questgegenstand zerstören: Ruhmstufe 10"] = {
390807,
},
["Flüchtiges Flammenblut"] = {
390808,
},
["Questgegenstand zerstören: Ruhmstufe 13"] = {
390810,
},
["Questgegenstand zerstören: Ruhmstufe 15"] = {
390812,
},
["Questgegenstand zerstören: Ruhmstufe 17"] = {
390813,
},
["Questgegenstand zerstören: Ruhmstufe 20"] = {
390814,
},
["Destroy Quest Item: Renown 23"] = {
390815,
},
["Anim Replace [DNT]"] = {
390816,
1239425,
},
["Create Imitation Crab [DNT]"] = {
390820,
},
["Mächtiges Anspringen"] = {
390821,
390822,
391733,
},
["Runenverzierte Drakoniumrute"] = {
390823,
},
["Overload - Windswept (DNT)"] = {
390841,
390843,
},
["Runenverzierte Khaz'goritrute"] = {
390825,
},
["Sühneopfer"] = {
390832,
},
["Urtümliches Verwunden"] = {
390834,
391734,
},
["Khadgars Entzauberungsrute"] = {
390855,
},
["Kräftigende Sporen"] = {
390856,
415252,
415375,
415377,
415383,
},
["[DNT] Drake Grotto WQ - 1 - Kill Credit"] = {
390857,
},
["Oschi beschwören - Urwasserelementar"] = {
390858,
},
["Event Ping [DNT]"] = {
390859,
},
["Erhoben"] = {
390860,
},
["Flügelwirbel"] = {
390861,
466820,
},
["Dance! [DNT]"] = {
390870,
390871,
390901,
},
["Verdorbene Greifer"] = {
390940,
},
["Wassergleiter von Iskaara"] = {
390876,
},
["Heilender Chor"] = {
390881,
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["Schmiedefeger"] = {
390892,
},
["Detonationssamen"] = {
390912,
390915,
},
["Üble Salve"] = {
390922,
390924,
},
["Zunderhund 2 beschwören"] = {
390928,
390931,
},
["Zunderhund 3 beschwören"] = {
390929,
},
["Orkanklauen"] = {
390930,
},
["Rutschiger Speichel"] = {
391740,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
},
["[DNT] Watergliders - Override Button"] = {
390937,
},
["Unruhe"] = {
390938,
},
["Oschi beschwören (Zukünftiges Festmahl)"] = {
390939,
},
["Elektrischer Kataklysmus"] = {
390943,
390958,
390959,
390960,
390963,
390965,
391036,
},
["[DNT] Carefree Drakerider Rider"] = {
390945,
},
["Frozen Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
390946,
},
["Strahlstrom"] = {
390949,
390956,
390995,
391000,
391001,
405103,
462817,
462820,
},
["Dragonriding: Reset [DNT]"] = {
390950,
},
["Spritzendes Magma"] = {
390952,
390953,
390969,
},
["[DNT] Cancel Spells - Eclipse Lake WQ 02"] = {
390966,
},
["Hungrige Raserei"] = {
390968,
},
["Break Chains (DNT)"] = {
390973,
},
["Urzeitliche Beschwörung"] = {
390986,
},
["Reticle [DNT]"] = {
390976,
},
["[DNT] Cancel Net - Eclipse Lake WQ 02"] = {
390985,
},
["Erschütterte Erde"] = {
474551,
},
["Stimme der Harmonie"] = {
390994,
},
["RTC [DAO] Dracthyr Arrive at Orgrimmar [DNT]"] = {
390998,
},
["RTC [DAS] - Dracthyr Arrive at Stormwind [DNT]"] = {
390999,
},
["Verrottelchen beschwören"] = {
391002,
391003,
},
["Dämonenerschaffer fixieren"] = {
391004,
444706,
},
["Sterbensunwillig"] = {
391006,
},
["Dringende Nachricht des Herolds"] = {
391008,
},
["Maintain Aura: Herald Flaps [DNT]"] = {
391009,
},
["Korsar"] = {
391012,
},
["Eisiger Strom"] = {
391020,
},
["Einigermaßen stabilisiertes Arkana"] = {
391025,
},
["Arkanakugel"] = {
391024,
},
["Urtümliche Klauen"] = {
391037,
393617,
},
["Konvergierende Atmosphäre"] = {
391040,
},
["Channel: Earth Orb [DNT]"] = {
391041,
},
["Schreckliche Blutung"] = {
391045,
},
["Pistole"] = {
391046,
391819,
},
["Fetzige Tuskarrfischparty"] = {
391052,
391059,
391060,
391061,
391062,
391063,
391064,
391065,
},
["Furioser Furor"] = {
391078,
},
["Tierzähmer"] = {
391080,
391349,
401913,
401924,
},
["Fragmented Memory Missile [DNT]"] = {
391087,
},
["Kräuter aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
391088,
438811,
},
["Kräuter aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
391089,
438812,
},
["Großer Spritzer"] = {
391091,
391629,
414626,
},
["Schadensauswahl"] = {
391096,
418124,
},
["Durchbohrendes Aufspießen"] = {
391098,
391788,
},
["Dunkle Predigt"] = {
1301145,
1301155,
},
["Auswahl vermeiden"] = {
391100,
},
["Schneeball stoßen"] = {
391103,
},
["Axt nehmen"] = {
391105,
},
["Grässliche Präsenz"] = {
1288624,
},
["Cancel Axe [DNT]"] = {
391108,
},
["Duroz Axe Stalker Appearance 2 [DNT]"] = {
391111,
},
["Durchdringende Winde"] = {
391113,
391114,
391116,
391741,
},
["Schutz der gefallen Drachen"] = {
391117,
},
["[DNT] Snowball Size"] = {
391119,
},
["Stechende Schatten"] = {
1316791,
1316802,
1316803,
1316804,
},
["Conversation Aura: Talk/Cheer/Laugh [DNT]"] = {
391126,
},
["Conversation Aura: Talk/Laugh [DNT]"] = {
391127,
},
["[DNT] Area Aura - Drake Grotto"] = {
391131,
},
["Fish Bolts Away (cosmetic)"] = {
391135,
},
["Schulterschmettern"] = {
391136,
391143,
436652,
},
["[DNT] Centaur Chef's Hat"] = {
391139,
},
["Fish Bolts Away (cosmetic, lava)"] = {
391141,
},
["Paragon der Zeloten"] = {
391142,
},
["[DNT] Dryad Waiter"] = {
391145,
},
["[DNT] Destroy Snowball"] = {
391146,
391342,
},
["Obsidianeigelege"] = {
391155,
395437,
},
["[DNT] Free Guard - Ping"] = {
391153,
},
["Obsidianwelpe"] = {
391162,
391163,
391164,
391167,
391168,
391169,
391317,
391332,
395439,
},
["Bisquius Visual [DNT]"] = {
391170,
},
["Berserker: Herz des Löwen"] = {
391174,
},
["Cosmetic - Hold Meat"] = {
391175,
},
["Verzauberter Krümmrindenzauberstab"] = {
391176,
},
["Fackel des urtümlichen Erwachens"] = {
391179,
},
["Landing RTC Blocker Aura [DNT]"] = {
391181,
},
["[DNT] Area Painting Aura - Rebellious Cliffs"] = {
391183,
},
["Landing RTC Blocker Aura Cancel [DNT]"] = {
391184,
},
["Extrakt der urzeitlichen Beschwörung"] = {
391185,
},
["Umrühren"] = {
391187,
391188,
391190,
},
["Welpenflamme"] = {
391193,
395315,
411735,
},
["Obsidianeiverwandlung"] = {
391199,
391201,
},
["Seismische Risse"] = {
391204,
391206,
391217,
467066,
},
["Obsidianwelpen anpingen"] = {
391210,
391211,
391212,
},
["[DNT] Storms - Not Valid For Storms"] = {
391219,
},
["Abstimmen mit Wasserfall"] = {
391222,
},
["Seated (Med Chair) Talk>Talk [DNT]"] = {
391224,
},
["Conversation Aura: Seated Talk/Exclamation [DNT]"] = {
391225,
},
["Begin Ritual Position [DNT]"] = {
391227,
},
["Wahnsinnserweckende Berührung"] = {
391228,
},
["Exclamation>Yes (Seated Med Chair) [DNT]"] = {
391229,
},
["Tarjins Wut"] = {
391231,
},
["Göttlicher Dienst"] = {
391233,
},
["Gerät für begrenzte Unsterblichkeit"] = {
391239,
},
["Begrenzte Unsterblichkeit"] = {
391241,
397013,
},
["Vorratsbeladen"] = {
391245,
},
["Find Supply Laden Humanoids (DNT)"] = {
391248,
},
["Roll For Supply Laden (DNT)"] = {
391249,
391250,
391258,
391259,
},
["Maschine von Tyr elektrifiziert"] = {
391252,
},
["Find Supply Laden Beasts  (DNT)"] = {
391256,
},
["Throw Orb [DNT]"] = {
391262,
},
["Ice Hole Freezing [DND]"] = {
391263,
},
["Verletzt, 30%"] = {
391266,
},
["Erdpein"] = {
391268,
},
["Trainierte Reflexe"] = {
391271,
1271964,
},
["Eisiges Sturmgewitter"] = {
391272,
391376,
},
["Beschleunigte Klinge"] = {
391275,
},
["Generic - Scale NPC by 70%"] = {
391276,
},
["[DNT] Snowman!"] = {
391277,
},
["Dracthyr Starting Experience - Stormwind Gate Scene Cancel [DNT]"] = {
391278,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene Cancel [DNT]"] = {
391279,
},
["Rutschgefahr"] = {
391287,
},
["Schmerz des Todes"] = {
391288,
},
["Merithras Opfergabe"] = {
391289,
},
["Von Welpen angesengt"] = {
391292,
391533,
411734,
},
["Katharsis"] = {
391297,
391314,
},
["Cathan in der Nähe erschaffen"] = {
391307,
},
["Brise aufbauen"] = {
391311,
},
["Gewebt und zugenäht"] = {
391312,
},
["Sturztaucher"] = {
391313,
391707,
391725,
},
["Nokhudon Proving Grounds VO Cooldown Aura Player Death"] = {
391325,
},
["Seismische Salve"] = {
391326,
391328,
391329,
391333,
391856,
391858,
391859,
},
["Teleport zum Primalistenangriff auf das Lager Antonidas"] = {
391335,
},
["Machterfüllte Erneuerung"] = {
391339,
},
["Obsidianwelpen rufen"] = {
391340,
},
["Gewaltiger Windstoß"] = {
391341,
},
["[DNT] Snowball Periodic Scale"] = {
391344,
},
["Der Felsbrocken"] = {
391350,
391666,
391670,
391678,
391684,
391742,
},
["Zerreißen und zerfetzen"] = {
391347,
468633,
1214614,
1231388,
1240436,
1287650,
},
["Rückstoßziel der seitlichen Plattform"] = {
391351,
},
["Wasserfallsegen empfangen abbrechen"] = {
391352,
},
["Umgehauen"] = {
391353,
431283,
},
["Botschaft von den Maruuk"] = {
391357,
},
["Maintain Aura: Hunting Bird [DNT]"] = {
391358,
},
["Botschaft von Iskaara"] = {
391365,
},
["Maintain Aura: Rowie [DNT]"] = {
391366,
},
["Rasche Erholung"] = {
391368,
},
["Camouflage Visual"] = {
391372,
},
["Knopf zum Erstellen des Funkens aktivieren"] = {
391373,
},
["[DNT] Conditioned Shiny Visual"] = {
391375,
391377,
391379,
},
["Verzweifelte Zeiten"] = {
391381,
},
["Gehärtete Sohlen"] = {
391383,
},
["Magmascheiterhaufen"] = {
391384,
},
["Weapon Visual Kolgar 2 [DNT]"] = {
391394,
},
["Unberechenbares Teufelsherz"] = {
391397,
},
["Blutunterlaufen"] = {
391398,
},
["Woge des Wahnsinns"] = {
391399,
},
["Gedankenschinden: Wahnsinn"] = {
391401,
},
["Kolgar Conditional Transform [DNT]"] = {
391405,
},
["Hochblume"] = {
391406,
},
["Jadefeuerharmonie"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
},
["Üppige Hochblume"] = {
391415,
},
["[DNT] Salute!"] = {
391416,
1316701,
},
["Ozeanwelle"] = {
391417,
391744,
461784,
},
["Windgepeitschte Hochblume"] = {
391431,
},
["Steinbrich"] = {
391441,
},
["Wrath of the Sea[DNT]"] = {
391573,
},
["Krümmrinde"] = {
391447,
},
["Pick Renown Quest Giver Maintain Aura [DNT]"] = {
391448,
},
["Beschworene Karte"] = {
391451,
},
["Gaumenreiniger"] = {
391453,
},
["Wrath of the Sea [DNT]"] = {
391455,
391456,
391462,
391464,
391465,
391466,
391467,
391468,
391469,
391478,
391483,
391484,
391486,
391487,
391490,
391494,
391569,
},
["Lavaermächtigung"] = {
391457,
},
["Blutroter Boden"] = {
391458,
391459,
},
["Eisige Hochblume"] = {
391460,
},
["Leicht eisiger Kristall"] = {
391461,
},
["Zertrümmernder Schlag"] = {
391470,
},
["Reinigende Sporen"] = {
391577,
414883,
414884,
},
["Tavios Herstellung von Angelausrüstung"] = {
391473,
},
["Area Trigger Death Count TEST"] = {
391474,
},
["Obsidian einatmen"] = {
391482,
},
["Cancel Maintain Auras [DNT]"] = {
391485,
1279784,
},
["Obsidian Inhale Trigger"] = {
391489,
},
["Unverwüstliches Schmettern"] = {
391491,
},
["Verrottete Hochblume"] = {
391492,
},
["Titanenberührte Hochblume"] = {
391496,
},
["Welpenexplosion"] = {
391497,
411736,
},
["Wutentbrannte Hochblume"] = {
391498,
},
["Wutentbranntes Steinbrich"] = {
391499,
},
["Verrottetes Steinbrich"] = {
391500,
},
["Eisiges Steinbrich"] = {
391501,
},
["Üppiges Steinbrich"] = {
391502,
},
["Titanenberührtes Steinbrich"] = {
391503,
},
["Windgepeitschtes Steinbrich"] = {
391504,
},
["Wutentbrannter Blasenmohn"] = {
391505,
},
["Wutentbrannte Krümmrinde"] = {
391506,
},
["Verrotteter Blasenmohn"] = {
391507,
},
["Verrottete Krümmrinde"] = {
391508,
},
["Eisiger Blasenmohn"] = {
391509,
},
["Eisige Krümmrinde"] = {
391510,
},
["Üppiger Blasenmohn"] = {
391511,
},
["Üppige Krümmrinde"] = {
391512,
},
["Titanenberührter Blasenmohn"] = {
391513,
},
["Titanenberührte Krümmrinde"] = {
391514,
},
["Windgepeitschter Blasenmohn"] = {
391515,
},
["Windgepeitschte Krümmrinde"] = {
391516,
},
["Jagender Gepard"] = {
391522,
391575,
},
["Fliehender Gepard"] = {
391523,
391579,
391580,
},
["Annoying Protowhelp: Target Selector [DNT]"] = {
391524,
},
["Nerviger Protowelpe"] = {
391526,
},
["Überragende Camouflage"] = {
391529,
},
["Fire Breath: Target Selector [DNT]"] = {
391530,
417199,
},
["In Hand schneiden"] = {
391531,
},
["Hinterhaltdeckung"] = {
391532,
},
["Falle zurücksetzen"] = {
391536,
},
["Ashamanes Führung"] = {
391548,
421440,
1244546,
},
["Gifteruption"] = {
391539,
391611,
},
["[DNT] [IGC] Return to the Seat of the Aspects"] = {
391543,
},
["Marsch der Dunkelheit"] = {
391546,
391547,
},
["Titanenberührtes Kraut überladen"] = {
391557,
},
["Wutentbranntes Kraut überladen"] = {
391558,
},
["Windgepeitschtes Kraut überladen"] = {
391560,
},
["Eisiges Kraut überladen"] = {
391562,
},
["Fishing (Tuskarr Pole + Giant Bobber) [DNT]"] = {
391563,
},
["Verfallenes Kraut überladen"] = {
391564,
},
["Heimtückische Unterkühlung"] = {
391566,
391568,
},
["Ahnungslos"] = {
391567,
},
["Düsterer Schutz"] = {
391571,
},
["Drakonische Tinktur"] = {
391574,
391662,
},
["Verringerte Aggro-Aura"] = {
391576,
},
["[DNT] RP Combat aura - periodic"] = {
391583,
},
["Eis verschwinden lassen"] = {
391587,
},
["Lit [DNT]"] = {
391588,
},
["Zitroniger Silberblatttee"] = {
411178,
},
["Schlüpfendes Rubinei"] = {
391597,
391604,
391606,
391607,
394417,
394418,
394419,
394421,
394422,
},
["[DNT] Start PT Chest Scenario"] = {
391598,
},
["[DNT] Spawn PT Lootable Chest"] = {
391601,
},
["Billiges Zentaurenkostüm"] = {
391608,
},
["Druidischer Traumsalat"] = {
412533,
},
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["KC: Campfire [DNT]"] = {
391630,
},
["Venriks Ziegenmilch"] = {
412535,
},
["[DNT] Dust Kick-up Passenger"] = {
391636,
},
["[DNT] Cancel Dust Kick-up Passenger"] = {
391638,
},
["Bedrohung für alle Spieler"] = {
391639,
},
["[DNT] Start PT Timer"] = {
391640,
},
["Frostbite's KC: Campfire Catch Up Aura [DNT]"] = {
391644,
},
["Mit Roquefortkäse gefüllte Paprika"] = {
412536,
},
["Channel: Red Magic [DNT]"] = {
391646,
},
["Channel: Red Magic Enchant [DNT]"] = {
391647,
},
["Kugelwerfer"] = {
391648,
},
["Haftbomben"] = {
391650,
404439,
404442,
1262384,
},
["Direktschuss"] = {
391651,
},
["Uraltes Portal: Schattenzuflucht"] = {
391652,
},
["Pikanter Pomfruchtkuchen"] = {
412537,
},
["Channel: Red Magic - Moving [DNT]"] = {
391654,
},
["Drakonische Tinktur nehmen"] = {
391658,
},
["Channel: Carry Bookstack [DNT]"] = {
391661,
391663,
},
["[DNT] Squish Bug"] = {
391665,
},
["Drakonische Tinktur werfen"] = {
391667,
},
["Verdorbene Vorräte"] = {
391672,
391674,
1234233,
1234730,
1234738,
1234843,
},
["Won't Light Until RP Is Done [DNT]"] = {
391675,
},
["Destroy Foci (DNT)"] = {
391676,
},
["Drakonische Mutation"] = {
391677,
},
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["Obsidianmacht"] = {
391681,
},
["Eating Fish [DNT]"] = {
391687,
},
["1 Portalenergie entfernen"] = {
391692,
},
["Feine Taladorkäseplatte"] = {
412534,
},
["Zulaufreiniger"] = {
391694,
391699,
},
["[DNT] Self Healing Aura"] = {
391698,
},
["Doppelklauenkrallenhieb"] = {
391700,
},
["Fire Wall Protection (DNT)"] = {
391701,
},
["Gryphon Goggles & Engineering Gear [DNT]"] = {
391708,
},
["Hearthstone-Karte halten"] = {
391712,
},
["Channel: Look Through Spyglass (Gnome Female) [DNT]"] = {
391721,
},
["Geringfügig eisiger Kristall"] = {
391728,
},
["Einigermaßen eisiger Kristall"] = {
391729,
},
["Sehr eisiger Kristall"] = {
391730,
},
["Taifunschlag"] = {
391732,
400355,
},
["Kill Credit: Watcher Log Collected + Create Item - OG"] = {
391745,
},
["Kill Credit: Watcher Log Collected Credit Only"] = {
391746,
},
["Magmapanzer"] = {
391765,
},
["Die Dracheneruption"] = {
391769,
391770,
391771,
391772,
392540,
},
["Das Auge kocht mit"] = {
391775,
},
["Schrank der endlosen Umhänge"] = {
391777,
392003,
},
["Furorions Kleiderschrank"] = {
391780,
},
["Wunden aufreißen"] = {
391785,
391786,
},
["[DNT] Fish Food"] = {
391787,
},
["Dragonwhelp Wear Hat: Witch [DNT]"] = {
391797,
},
["Szepter des Spektakels: Luft"] = {
391806,
393353,
},
["Szepter des Spektakels: Erde"] = {
391807,
393369,
},
["Szepter des Spektakels: Ordnung"] = {
391808,
393373,
},
["Illusorische Verzierung: Frost"] = {
393410,
},
["Illusorische Verzierung: Luft"] = {
393415,
},
["Illusorische Verzierung: Erde"] = {
393422,
},
["Illusorische Verzierung: Ordnung"] = {
393440,
},
["Xing-Ho, Atem von Yu'lon"] = {
391843,
},
["Jing-Kang, Güte von Chi-Ji"] = {
391857,
},
["Sehnenreißen"] = {
391871,
},
["Zähigkeit des Tigers"] = {
391872,
391873,
391874,
},
["Hastiger Schwung"] = {
391875,
391876,
},
["Cancel (DNT)"] = {
391884,
391887,
391902,
397390,
397404,
468722,
1214900,
1266304,
},
["Stalag-macht"] = {
391899,
391905,
391917,
391920,
391921,
391922,
391923,
391924,
391925,
391927,
391928,
391929,
391930,
391931,
391932,
391933,
391935,
391936,
391937,
391938,
391941,
391942,
391943,
391945,
},
["Fist Weapon Visual - Drakonid Breaker [DNT]"] = {
391901,
},
["[DNT] Shrink"] = {
391904,
},
["Kichernder Ansturm"] = {
391913,
391919,
},
["Elementarer Hinterhalt"] = {
391914,
},
["Auf magische Weise magischer Feenschild"] = {
391952,
},
["Auf magische Weise magische Feengeschwindigkeit"] = {
391954,
},
["Wasserfalle werfen"] = {
391963,
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
},
["Stärke des Löwen"] = {
391972,
},
["Pipfunkes Windschild der Protektion"] = {
391973,
},
["Pipspark's Wind Shield of Protection Dummy"] = {
391976,
},
["Carry Rock [DNT]"] = {
391981,
},
["Portal der Primalisten beschwören"] = {
391984,
},
["Dragon Isles All Creatures Spawn Spell (DNT)"] = {
391986,
391987,
},
["Sturmgeladen"] = {
391989,
394572,
394581,
439476,
},
["Konzentrierte Aufladung"] = {
394582,
},
["Umschlingende Bolas"] = {
391999,
},
["Wohlgenährtes Entchen"] = {
392001,
392004,
392005,
392157,
},
["Belohnung für Questreihe: Abgefüllte Essenz"] = {
392002,
},
["Schroffis Ansturm"] = {
392009,
},
["Überraschungsziege"] = {
392010,
392064,
},
["Golemschmettern"] = {
392013,
442924,
442928,
452009,
1239731,
},
["Seismische Verfolgung"] = {
392014,
392015,
392016,
},
["Feuerwetter"] = {
392018,
},
["Siedepunkt"] = {
1265790,
1265968,
1265982,
},
["Sitzender Djaradin"] = {
392024,
},
["[DNT] Aggro VO Check"] = {
392026,
},
["Energieanzeige überschreiben"] = {
392029,
},
["Kochender Schwall"] = {
392033,
392043,
},
["Kondensierter Windstoß"] = {
392034,
392048,
392049,
},
["Angehaucht"] = {
392036,
},
["Zerschmetterte Kugel schleppen"] = {
392039,
392040,
},
["Geist befreien"] = {
392042,
},
["Eiswetter"] = {
392045,
},
["Sturmwetter"] = {
392050,
},
["[Raszageth Debug] Titanengefängnisse um 10% entladen"] = {
392047,
},
["Erdwetter"] = {
392056,
},
["Drachenkampf"] = {
392057,
},
["Wind - centaur flavor [DNT]"] = {
392112,
},
["Gong-Lu, Stärke von Xuen"] = {
392069,
},
["Gefallenen Geist anpingen"] = {
392070,
},
["Willkommensblumen"] = {
392071,
},
["[DNT] Ping Softpaw"] = {
392076,
},
["[DNT] Generic Sound Squisher - Object Obliterator"] = {
392077,
1294001,
},
["Eisig"] = {
392078,
},
["[DNT]Energy Display Override Aura"] = {
392081,
},
["Instabile arkane Zelle"] = {
392100,
},
["Questreihe: Klettern"] = {
392092,
},
["Questline: Katalogisieren"] = {
392095,
},
["Eisengeschmiedeter Zertrümmerer"] = {
392098,
397432,
397442,
397443,
397444,
},
["Fürsorgliche Ruhe"] = {
392099,
392101,
392103,
},
["Tosende Sande"] = {
392113,
},
["Wearing Hot Springs Lei [DNT]"] = {
392109,
},
["[DNT] Summon Snowman Base"] = {
392114,
},
["Verkleidung ablegen"] = {
392120,
},
["[DNT] Achievement Credit - Earth"] = {
392121,
},
["[DNT] Match Size"] = {
392122,
},
["Stark gewürzte Keule"] = {
412531,
},
["Umarmung des Traums"] = {
392124,
392146,
},
["Teleportationsbuch"] = {
392130,
392139,
},
["Garstiger Biss"] = {
392131,
},
["Wearing a Mud mask [DNT]"] = {
392134,
},
["[DNT] Achievement Credit - Air"] = {
392140,
},
["[DNT] Achievement Credit - Fire"] = {
392142,
},
["[DNT] Achievement Credit - Water"] = {
392143,
},
["[DNT]Gazebo Junk Kill Credit Spell"] = {
392144,
},
["[DNT] Despawn Aura"] = {
1295344,
},
["Abenteurerentchen"] = {
392158,
392246,
},
["Azurstein der Macht"] = {
392164,
392165,
},
["Immerblüte"] = {
392167,
1244286,
1244315,
1244331,
1244470,
},
["Rose des Tals"] = {
392170,
},
["DNT - Dragonscale Expedition - Rank 02 Unlock Quest"] = {
392172,
},
["DNT - Dragonscale Expedition - Rank 03 Unlock Quest"] = {
392173,
},
["DNT - Dragonscale Expedition - Rank 04 Unlock Quest"] = {
392174,
},
["DNT - Dragonscale Expedition - Rank 05 Unlock Quest"] = {
392175,
},
["DNT - Dragonscale Expedition - Rank 07 Unlock Quest"] = {
392176,
},
["DNT - Dragonscale Expedition - Rank 09 Unlock Quest"] = {
392177,
392178,
},
["DNT - Dragonscale Expedition - Rank 11 Unlock Quest"] = {
392179,
},
["DNT - Dragonscale Expedition - Rank 13 Unlock Quest"] = {
392180,
396930,
},
["DNT - Dragonscale Expedition - Rank 14 Unlock Quest"] = {
392181,
},
["DNT - Dragonscale Expedition - Rank 15 Unlock Quest"] = {
392182,
},
["DNT - Dragonscale Expedition - Rank 16 Unlock Quest"] = {
392183,
},
["DNT - Dragonscale Expedition - Rank 17 Unlock Quest"] = {
392184,
},
["DNT - Dragonscale Expedition - Rank 19 Unlock Quest"] = {
392185,
},
["DNT - Dragonscale Expedition - Rank 20 Unlock Quest"] = {
392186,
},
["DNT - Dragonscale Expedition - Rank 21 Unlock Quest"] = {
392187,
},
["DNT - Dragonscale Expedition - Rank 22 Unlock Quest"] = {
392188,
},
["DNT - Dragonscale Expedition - Rank 24 Unlock Quest"] = {
392189,
396932,
},
["DNT - Dragonscale Expedition - Rank 25 Unlock Quest"] = {
392190,
},
["Sarghas Talisman"] = {
392200,
392209,
},
["Windfeger"] = {
392207,
},
["[DNT] Get Bone"] = {
392211,
392212,
},
["[DNT] Teleport Visuals"] = {
392213,
},
["Trainingsparcours von Nokhudon"] = {
392215,
},
["Gabe des Greifen"] = {
392216,
},
["Urtümliches Stampfen"] = {
392222,
},
["[DNT] Fishing Rod Kill Credit"] = {
392231,
},
["[DNT] Carry Sack"] = {
392234,
},
["[DNT] Dracthyr Painting"] = {
392238,
},
["[DNT] Wave Plush"] = {
392242,
},
["Ruhiger Badgleiter"] = {
392245,
393800,
},
["[DNT] Get Plush"] = {
392249,
392251,
392252,
},
["Entzogen"] = {
392253,
},
["Harmonisches Blühen"] = {
392256,
},
["Seismische Stiefel"] = {
392258,
},
["Caught in Water Trap [DNT]"] = {
392259,
392266,
},
["TESTZAUBER"] = {
392261,
},
["Jäger gegen Wildheit"] = {
392271,
},
["Mächtiger Dreh"] = {
392273,
392278,
},
["Bester Freund des Jägers"] = {
392275,
},
["Oschisuche abbrechen"] = {
392276,
},
["Brut hüten"] = {
392277,
392292,
},
["Schlängeln"] = {
392282,
392291,
},
["Oschi gefunden!"] = {
392286,
},
["Unterschwelliges Wachstum"] = {
392301,
},
["Üppige Erde"] = {
392315,
},
["Water Trap Visual [DNT]"] = {
392316,
},
["Flussbad"] = {
392321,
392596,
},
["Kataklysmischer Entzug"] = {
392324,
},
["Üppiges Grün"] = {
392325,
},
["Hornkeil"] = {
392330,
392332,
},
["Water Beam [DNT]"] = {
392333,
},
["Gewaltiger Prankenhieb"] = {
392338,
392341,
},
["Kataklysmischer Schlag"] = {
392340,
392376,
},
["[DNT] Read Book"] = {
392344,
},
["[DNT] Get Book"] = {
392345,
},
["Questline Sinfall Completer [DNT]"] = {
392346,
},
["Lavaschleuder"] = {
392347,
},
["[DNT] Have Book"] = {
392348,
},
["Dracthyr Wearing Sunglasses [DNT]"] = {
392350,
},
["Grimmiger Sturm"] = {
392352,
},
["[DNT] Paige Test appearance"] = {
392353,
},
["Kill Credit: Dragonriding [DNT]"] = {
392354,
},
["Mechanzug"] = {
392357,
392361,
},
["Kill Credit: Spear [DNT]"] = {
392358,
},
["[DNT] Subscribed to Hyena Facts"] = {
392363,
},
["Storyteller Available [DNT]"] = {
392367,
},
["Heard: Sendrax Story [DNT]"] = {
392368,
},
["[DNT] Drakonid Magic Painting"] = {
392371,
},
["[DNT] Create Item - The Black Locus"] = {
392374,
},
["[DNT] Dracthyr Initial Login (Template Only)"] = {
392377,
},
["Anziehender Einschlag"] = {
392383,
392385,
392386,
392387,
},
["Fatales Gemisch"] = {
392384,
},
["Feuerschlund"] = {
392394,
},
["Plündern von Stoffen der Dracheninseln"] = {
392396,
},
["Windversiegelte Manakapsel"] = {
392421,
},
["Käferstoß"] = {
392411,
392412,
},
["Käferansturm"] = {
392413,
392414,
392416,
},
["Eisige Stapel"] = {
392417,
},
["Siegel lösen"] = {
392418,
},
["Haab helfen"] = {
392422,
392429,
},
["Erde erwecken"] = {
403209,
},
["[DNT] Shield Equipped"] = {
392437,
},
["Entchen"] = {
392439,
392441,
},
["Lederkürschnerei"] = {
392440,
},
["Widderwut"] = {
392442,
},
["Combo"] = {
392443,
392444,
392446,
392447,
395026,
},
["Schuppenkürschnerei"] = {
392445,
},
["Gebietsschmettern"] = {
392449,
},
["Wütender Kopfstoß"] = {
392455,
392458,
},
["Zirp"] = {
392456,
},
["Wütender Sprint"] = {
392459,
392460,
392461,
392462,
392464,
},
["[DNT] Fear Self"] = {
392463,
},
["Scharren"] = {
392466,
},
["[DNT] Growlbossify Success"] = {
392468,
},
["Köder vorbereiten"] = {
392470,
},
["Erdinfusion"] = {
407679,
407693,
},
["Setting Bait Catch-Up [DNT]"] = {
392477,
392478,
392479,
},
["Kombo"] = {
392483,
},
["[DNT] Bow of Sartaq visual"] = {
392485,
},
["Geisteransturm"] = {
392492,
392497,
392512,
1288300,
},
["[DNT] Summon Bread"] = {
392494,
},
["[DNT] Throw Bread"] = {
392495,
},
["[DNT] Achievement Credit - Nesingwary 001"] = {
392501,
},
["Gefüttertes Entchen"] = {
392504,
},
["Boot auf dem Wasser - Prüfung"] = {
392506,
},
["Todessprecher"] = {
392507,
},
["[DNT] Entrance Convo"] = {
392515,
},
["[DNT] Full Absorb Storm Damage"] = {
392516,
},
["Vollgefressenes Entchen"] = {
392517,
},
["[DNT]Grimrail Assault Skip Protection"] = {
392518,
},
["Tee schlürfen"] = {
392520,
392702,
1270881,
},
["Dracheneruption beschwören"] = {
392521,
},
["Decharge Essence [DNT]"] = {
392523,
},
["Flunkerchens Sprungangriff"] = {
392525,
},
["[DNT] Climbing Gear"] = {
392527,
392544,
392546,
392547,
392548,
392549,
392550,
392552,
392553,
392554,
392555,
392556,
405310,
405311,
405312,
405314,
420308,
420309,
420310,
420311,
446316,
448181,
453610,
457661,
1255543,
1255544,
1289612,
},
["Erfolgezähler"] = {
392528,
},
["[DNT] Spear of Tolui visual"] = {
392532,
},
["Helping A Haab Cancel [DNT]"] = {
392534,
},
["[DNT] Shikzar Talked To"] = {
392535,
},
["Traurig und wütend"] = {
392538,
},
["[DNT] Find Bread (Quest)"] = {
392558,
},
["Streckenstart"] = {
392559,
},
["Count Harpooners (DNT)"] = {
392560,
},
["Wirbelnde Zerstörung"] = {
392561,
392563,
392565,
},
["[DNT] War Axe of Berke visual"] = {
392567,
},
["Geschmolzenes Blut"] = {
410643,
1306111,
},
["Steinbrechersprung"] = {
392579,
392582,
392583,
402899,
},
["[DNT] Lean with Tuskarr LAdle"] = {
392580,
},
["[DNT] Achievement Credit - Hunt Steps"] = {
392581,
},
["Essenzdetektor"] = {
392584,
},
["[DNT] Kill Credit: Chest Event"] = {
392585,
},
["[DNT] Cobalt Assembly Achievement Tracker"] = {
392587,
},
["[DND] Great Shot"] = {
392591,
},
["[DNT] Achievement Credit - Complete Grand Hunt"] = {
392593,
400426,
},
["Nach Iskaara segeln"] = {
392595,
},
["Umgehungscode einfügen"] = {
392598,
},
["[DND] Legendary Shot"] = {
392600,
392602,
392605,
392606,
392607,
392608,
392609,
},
["Cosmetic Fire Nova with Battle Roar (DNT)"] = {
392610,
},
["[DNT] Stop Looping Anim Kit"] = {
392611,
},
["Dragonspawn Channel Omni 50%, Blue [DNT]"] = {
392617,
407862,
},
["Hors d'oeuvres genießen"] = {
392618,
423222,
},
["Obstteller genießen"] = {
392619,
423218,
},
["Wein schlürfen"] = {
392620,
},
["Transport Duration [DNT]"] = {
392623,
392771,
393980,
395100,
397102,
},
["[DNT]Cancel Achievement Auras"] = {
392628,
},
["Greeter Flowers Off [DNT]"] = {
392630,
},
["Greeter Flowers On [DNT]"] = {
392632,
},
["Auf die Abgewetzte Drachenschuppe warten"] = {
392634,
},
["[DNT] Dragonspawn Cooking"] = {
392637,
},
["Wearing Hot Springs Sunglasses [DNT]"] = {
392639,
},
["Echt schick!"] = {
392643,
},
["Cosmetic Aura: Wind Swirl [DNT]"] = {
392644,
},
["Cosmetic Aura: Earth Swirl [DNT]"] = {
392645,
},
["Targeting Dummy [DNT]"] = {
392646,
},
["Inschriftenkundespezialisierung erlernt"] = {
392652,
},
["Lederverarbeitungsspezialisierung erlernt"] = {
392654,
},
["Bergbauspezialisierung erlernt"] = {
392655,
},
["Verheerender Hüpfer"] = {
392660,
},
["Trophäenmaske der Djaradin"] = {
392661,
},
["Hoffnungsdrachen steigen lassen"] = {
392674,
392696,
392711,
392713,
392715,
392716,
392717,
392719,
392720,
392722,
},
["Eisvortex"] = {
392682,
},
["Kite Rope [DNT]"] = {
392683,
},
["[DNT]Breath of Life AI Aura"] = {
392689,
},
["Cracktooth's Trophies [DNT]"] = {
392691,
},
["Stacheleberstolz"] = {
392692,
},
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["Leerer Seelenkäfig"] = {
392697,
},
["[DNT] Frost Tomb Warning Aura"] = {
392705,
392723,
},
["Unique Creature Ping - 2 (DNT)"] = {
392706,
},
["[DNT] Dragonspawn Taking Notes"] = {
392710,
},
["Blaseneffekt"] = {
392725,
},
["Schlafrebentee"] = {
392726,
},
["Blasenmohntee"] = {
392727,
},
["Reißendes Schlitzen"] = {
392734,
404945,
1272689,
1272726,
},
["Love Heart - Generic, Low [DNT]"] = {
392748,
},
["[DNT] Training Course Tracking"] = {
392751,
392753,
392756,
392853,
},
["Startschub"] = {
392752,
392886,
401659,
},
["Totem des Verfalls beschwören"] = {
392755,
},
["Sturmgewitteratem"] = {
1293154,
1293155,
1293167,
},
["Widdersprung"] = {
392762,
392764,
392765,
392766,
},
["Cancel Aura and Update Phase Shift"] = {
392769,
},
["Auf die Draufgängerische Drachenschuppe warten"] = {
392770,
},
["Cover: Gossip Option [DNT]"] = {
392775,
392805,
392809,
392813,
},
["Grausame Schläge"] = {
392777,
},
["Wutschäumender Berserker"] = {
392792,
392793,
},
["Unique Creature Ping - 3 (DNT)"] = {
392798,
},
["Hornswalds helfender Helm"] = {
392799,
},
["Unique Creature Ping - 4 (DNT)"] = {
392801,
},
["Ortsgebundene Sturmfresserin"] = {
392802,
},
["Störende Ziege"] = {
392806,
392874,
},
["Disruptive Goat: Target Selector [DNT]"] = {
392807,
},
["Unique Creature Area Trigger (DNT)"] = {
392811,
},
["[DNT] Create Timed Item"] = {
392814,
},
["[DNT] Destroy Timed Item"] = {
392815,
},
["Unique Creature - Aura (DNT)"] = {
392818,
},
["Harpunenziehen, Lava"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["Super-Panzerkhanbande"] = {
392827,
},
["Interact  (Summon Trained Magamammoth )"] = {
392830,
392831,
392834,
},
["Schlammbad"] = {
392833,
392836,
},
["[DNT] Toy Spell Visual"] = {
392837,
},
["[DNT] Block Test Phys/Ranged"] = {
392839,
},
["[DNT] Block Test Phys/Magic"] = {
392840,
},
["Hungriges Zubeißen"] = {
392841,
392855,
},
["[DNT] Block Test Phys+Fire/Magic"] = {
392842,
},
["[DNT] Block Test Phys+Fire/Ranged"] = {
392843,
},
["[DNT] Block Test Phys+Fire/Melee"] = {
392844,
},
["[DNT] Block Test Phsyical/Magic - No Defense"] = {
392849,
},
["[DNT] QA Test +5% Block Chance"] = {
392851,
},
["Tödlicher Ausfall"] = {
392854,
},
["Oschi beschwören (Eiskrabbe)"] = {
392861,
},
["[DNT] Cancel Conversation 1"] = {
392865,
},
["Höllisches Blöken"] = {
392867,
},
["[DNT]Pull Centaur Interrupted"] = {
392872,
},
["Disruptive Goat Trigger [DNT]"] = {
392873,
},
["Pyrotechnics, Fire [DNT]"] = {
392875,
},
["[DND] Elemental Air Storm"] = {
392878,
},
["[DND] Elemental Earth Storm"] = {
392879,
},
["[DND] Elemental Fire Storm"] = {
392880,
},
["[DND] Elemental Water Storm"] = {
392881,
},
["Pyrotechnics, Storm [DNT]"] = {
392882,
},
["Bar Gossip Suppression [DNT]"] = {
392887,
},
["Channel: Blue Beam to Target [DNT]"] = {
392890,
},
["Genießt ein erfrischendes Getränk"] = {
392894,
},
["[DNT] Kul Tiras Tankard Cosmetic"] = {
392895,
},
["Verhärteter Berg"] = {
392896,
397185,
},
["Cosmetic Water Chain Restraint - Right (DNT)"] = {
392897,
},
["Cosmetic Water Chain Restraint - Left (DNT)"] = {
392898,
},
["Unbändige Umleitung"] = {
392900,
},
["Channel: Spell Practice - Blue [DNT]"] = {
392901,
},
["[DNT]Stun Boss"] = {
392905,
408906,
},
["Ausgeburt des Berges"] = {
392909,
},
["Umfassende Zurückweisung"] = {
392910,
},
["Unbeirrbarer Geist"] = {
392911,
},
["Lightning Shield Bunny [DNT]"] = {
392912,
},
["Goblin Trap Appearance [DNT]"] = {
392913,
},
["Himmlische Einsicht"] = {
392914,
},
["Doppeltes Temperament"] = {
392927,
},
["Tirions Hingabe"] = {
392928,
414720,
415299,
},
["Fire Storm Trigger (DNT)"] = {
392929,
},
["[DNT] OOB Visual"] = {
392930,
397750,
},
["Wilder Ritt"] = {
392932,
392933,
392934,
},
["Verehrung"] = {
392938,
414411,
},
["Conversation Aura: Talk Only - upper body [DNT]"] = {
392942,
396209,
},
["Salz werfen"] = {
392946,
392947,
},
["[DNT] Ping Slurpo to Spawn"] = {
392948,
},
["[DNT] Toss Salt"] = {
392949,
},
["Grenzenlose Erlösung"] = {
392951,
},
["Unbeugsamer Tritt"] = {
392957,
},
["Inspirierende Infusionen"] = {
392961,
},
["Zauberblock"] = {
392966,
},
["[DNT] Timed Aura"] = {
392968,
},
["Hold Bowl of Meat [DNT]"] = {
392969,
},
["[DNT] Timed Aura - Check"] = {
392976,
},
["[DNT] Standing in Fishing Spot"] = {
392980,
},
["Himmelweit"] = {
392991,
393048,
},
["Stille Lava"] = {
392992,
},
["Jadeweg"] = {
392994,
},
["Gezeitenrausch"] = {
393006,
393013,
393023,
393025,
393026,
},
["Meisterschaft: Astralanrufung"] = {
393014,
},
["[DNT] Council Aggro 1"] = {
393016,
},
["[DNT] Council Aggro 2"] = {
393017,
},
["[DNT] Council Aggro 3"] = {
393018,
},
["Verbesserte Handauflegung"] = {
393027,
},
["Wuterfüllte Würfe"] = {
393029,
},
["Verbesserter heiliger Schild"] = {
393030,
},
["Tee der unbeschwerten Flamme"] = {
393034,
},
["Kraft aus der Widrigkeit"] = {
393038,
393071,
},
["Himmelsberührung"] = {
393047,
405044,
},
["Himmelsberührungserschöpfung"] = {
393050,
},
["Tausendbisspiranha"] = {
393059,
},
["Himmelblauer Stachelfisch"] = {
393060,
},
["Querflossen-Flügelrossfisch"] = {
393061,
},
["Temporaler Drachenkopf"] = {
393062,
},
["Schuppenbauchmakrele"] = {
393063,
},
["Inselfinnenschwertfisch"] = {
393064,
},
["Schimmernder Schatz"] = {
393065,
},
["Raureifflossenthunfisch"] = {
393066,
},
["Magmadrescher"] = {
393067,
},
["Prismatischer Springer"] = {
393068,
},
["[DNT] Ride Minecart Ready"] = {
393069,
},
["New Class Order"] = {
393070,
},
["Misaligned [DNT]"] = {
393077,
393078,
},
["[DNT] Caravan 1 Kill Credit"] = {
393084,
},
["[DNT] Caravan 2 Kill Credit"] = {
393085,
},
["[DNT] Caravan 3 Kill Credit"] = {
393086,
},
["Complete Ley Line Crystal Cave Puzzle [DNT]"] = {
393090,
},
["[DNT] Drake Grotto WQ - 2 - Visual"] = {
393091,
},
["Twister Visual DNT"] = {
393092,
},
["Flex>Applaud[DNT]"] = {
393093,
},
["Leylinienneuausrichtung"] = {
393094,
},
["Kiss>Kiss[DNT]"] = {
393095,
},
["Conversation Aura: Talk/Question/Flex/Laugh/Kiss [DNT]"] = {
393096,
},
["[DNT] Opening Aggro - Kadros - PAH"] = {
393097,
},
["Verbotene Technik"] = {
393098,
393099,
},
["[DNT] Opening Aggro - Embar - PAH"] = {
393100,
},
["[DNT] Opening Aggro - Opalfang - PAH"] = {
393101,
},
["[DNT] Opening Aggro - Dathea - PAH"] = {
393102,
},
["Aligned [DNT]"] = {
393103,
},
["[DNT] Failure - Kadros - PAH"] = {
393104,
},
["[DNT] Failure - Embar - PAH"] = {
393106,
},
["[DNT] Failure - Opalfang - PAH"] = {
393109,
},
["[DNT] Failure - Dathea - PAH"] = {
393110,
},
["[DNT] Gender Swap"] = {
393111,
},
["Draenei Male Jewel Aura [DNT]"] = {
393113,
},
["Verbesserter unermüdlicher Verteidiger"] = {
393114,
},
["OnLunkerr Handler (Harpooned!) (threat reduction)"] = {
393119,
407575,
},
["Umherstreifender Zyklon"] = {
393204,
},
["[DNT] Expedition Backpack"] = {
393146,
},
["Centaur Sign Language: Continue On>No [DNT]"] = {
393147,
},
["Centaur Sign Language: Quest Accept>Quest Turn In [DNT]"] = {
393150,
},
["Sturmkranz"] = {
393151,
},
["Centaur Sign Language: Give Order>Salute [DNT]"] = {
393164,
},
["Centaur Sign Language: Present>AttackBow/Shout [DNT]"] = {
393165,
},
["Conversation Aura: Centaur Sign Language [DNT]"] = {
393166,
},
["DNT - Knowledge Purchase - Valdrakken Accord"] = {
393200,
},
["DNT - Knowledge Purchase - Dragonscale Expedition"] = {
393201,
},
["DNT - Knowledge Purchase - Iskaara Tuskarr"] = {
393202,
},
["DNT - Knowledge Purchase - Maruuk Centaur"] = {
393203,
},
["Harpunenstrahltest"] = {
393205,
},
["Elementarerschöpfung"] = {
393208,
},
["Ohunaei tragen"] = {
393210,
},
["Quests des Nebligen Tals der Phase 7AB beginnen"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["Ei abliefern"] = {
393220,
},
["Jubelt alle!"] = {
393223,
},
["[DNT] Drakonid Lifting"] = {
393247,
393257,
393260,
396871,
396878,
},
["Üblen Gefährten erwecken"] = {
393250,
},
["Lehrling von Iskaara"] = {
393254,
393255,
},
["Lehrling anweisen"] = {
393261,
},
["[DNT] Dracthyr Visage F Painting"] = {
393264,
},
["Felsatem"] = {
408622,
413993,
413996,
414001,
414007,
414009,
},
["Happy Hornswog [DNT]"] = {
393269,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 3"] = {
393272,
},
["[DNT] Worldstate Event periodic"] = {
393275,
},
["[DNT] Instruct Apprentice - Override Button"] = {
393281,
},
["[DNT] Eclipse Lake - WQ 01 - Accept"] = {
393284,
},
["[DNT] Eclipse Lake - WQ 01 - Abandon/Complete"] = {
393286,
},
["Khadins Weisheit"] = {
393294,
},
["Eisgeschmiedeter Beherrscher"] = {
393295,
},
["Wimmern"] = {
393301,
},
["Flammenpein"] = {
393312,
},
["Flammengeschmiedeter Vernichter"] = {
393314,
},
["[DNT]Arctic Slam AI Aura"] = {
393316,
},
["Eier gesammelt"] = {
393317,
},
["Spineshell [DNT]"] = {
393318,
},
["Skullshell [DNT]"] = {
393319,
},
["Crustosteo's Skull Helmet [DNT]"] = {
393320,
},
["Ohunainkubation"] = {
393322,
},
["[DNT] Tuskarr Apprentice Collecting"] = {
393323,
},
["Ansturm der Nokhud"] = {
393324,
393325,
},
["Despawn Missiles (DNT)"] = {
393329,
},
["Unnachgiebige Aggressivität"] = {
393334,
393348,
393358,
393407,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 4"] = {
393338,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 5"] = {
393342,
},
["Streckendebug"] = {
393343,
},
["Im Szenariobereich"] = {
393349,
},
["[DNT] Jump to Pedestal"] = {
393354,
},
["Ruhiger Geist"] = {
393357,
},
["[DNT] Aura: In Area Trigger"] = {
393360,
397328,
397344,
},
["Erdzersetzender Atem"] = {
393367,
},
["Destabilisierungsprotokoll"] = {
393368,
},
["Cenarius' Führung"] = {
393371,
393381,
393418,
},
["Nahrhaft satt"] = {
393372,
},
["Kill Credit: Rostrum [DNT]"] = {
393376,
},
["Checking If Player is on Rostrum: Periodic [DNT]"] = {
393377,
},
["Checking If Player is on Rostrum [DNT]"] = {
393378,
},
["[DNT] Get on the Pedestal or so help me"] = {
393383,
},
["Tracking Quest for Naming Whelp 01"] = {
393388,
},
["Tracking Quest for Naming Whelp 02"] = {
393389,
},
["Tracking Quest for Naming Whelp 03"] = {
393391,
},
["Tracking Quest for Naming Whelp 04"] = {
393392,
},
["Tracking Quest for Naming Whelp 05"] = {
393393,
},
["Cancel Convo [DNT]"] = {
393401,
408236,
408352,
408353,
408354,
408360,
408361,
408455,
409078,
409082,
409084,
409097,
409098,
409100,
409101,
409103,
409104,
409105,
409106,
409107,
409108,
409113,
409114,
409115,
420032,
424380,
425504,
429383,
429388,
432191,
432193,
432195,
432197,
432207,
432208,
432209,
432210,
432211,
432212,
432213,
432214,
432215,
444289,
445534,
449399,
1217822,
1217824,
1217830,
1220585,
1221664,
1222998,
1255840,
1255911,
1320961,
1320962,
1326848,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT]"] = {
393402,
422473,
},
["Drakoniumverteidiger"] = {
393404,
},
["Bebendes Schmettern"] = {
393406,
393419,
393420,
393436,
393437,
393472,
456942,
},
["Windsprung"] = {
393412,
},
["Windtanz"] = {
393413,
},
["Drakoniumgroßaxt"] = {
393416,
},
["[DNT] Ping Crystalspine Winner"] = {
393424,
},
["Blitzende Klauen"] = {
393427,
},
["[DNT] Ping Crystalspine Winner's pet"] = {
393428,
},
["Crow's Nest [DNT]"] = {
393445,
393473,
},
["On Rugged Dragonscale [DNT]"] = {
393447,
},
["Als Ausguck melden"] = {
393450,
393474,
},
["Sturmgeschmiedeter Räuber"] = {
393459,
},
["Disarm (visual)"] = {
393461,
},
["Rennzeitbekanntgabe"] = {
393462,
393529,
},
["Barbarische Vergeltung"] = {
393465,
},
["Don't Fight Me [DNT]"] = {
393466,
},
["Plattwalzen"] = {
393476,
393478,
1266275,
1266286,
},
["On Defiant Dragonscale [DNT]"] = {
393479,
},
["Tötungsbereich"] = {
393480,
459919,
1232952,
},
["Falle umkehren"] = {
393508,
},
["[DNT] Whelpling Conditional Name Override"] = {
393509,
393664,
393732,
393736,
393737,
},
["Geschmolzener Guss"] = {
393510,
393526,
},
["Vorgetäuschte Instabilität"] = {
393515,
393516,
},
["Event if Q03a/b Both Done [DNT]"] = {
393517,
394039,
},
["Sengendes Stampfen"] = {
393521,
393522,
393524,
393525,
},
["Fäulnisfalle"] = {
393527,
393545,
},
["Channel: Carry Bookstack Upper [DNT]"] = {
393530,
},
["Eiskalte Atmosphäre"] = {
393531,
},
["[DNT] Scalewatch Caverns - WQ 01 - Kill Credit"] = {
393534,
},
["Pfad aus Feuer"] = {
393537,
393539,
393546,
393548,
393567,
},
["Lavawurf"] = {
393538,
393540,
393542,
393543,
393554,
410641,
},
["10.0 Sound"] = {
393541,
},
["Windstoßhieb"] = {
393547,
},
["Spielercharaktere suchen"] = {
393555,
393558,
},
["Kettenblitzatem"] = {
393556,
393564,
},
["Aschenscherbenentzünder"] = {
393573,
393576,
},
["Meisterhammer"] = {
393853,
396958,
},
["Hornhieb"] = {
393584,
},
["Händlergegenstände verschwinden lassen"] = {
393591,
},
["Verkäufer"] = {
393594,
1218097,
1262247,
},
["Fragmentierten Energiekern beschwören"] = {
393600,
},
["Speer des Berges"] = {
393615,
393616,
393619,
},
["Explosive Verbrennung"] = {
1247522,
},
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["Todesritterklassenset, Unheilig, 4 Teile"] = {
394896,
},
["Hervorstechende Eruption"] = {
393667,
393669,
393671,
393676,
393680,
393694,
},
["Zerbrochenes Fragment"] = {
1236704,
1236713,
},
["Kriegerklassenset, Waffen, 4 Teile"] = {
393706,
},
["Herzdurchbohrer"] = {
393718,
},
["Sturmsturzflug"] = {
393772,
393773,
},
["Kampfgeheul"] = {
393731,
},
["Dracthyr: Azure Strike [DNT]"] = {
393733,
},
["Sengender Hammer"] = {
393735,
393739,
},
["Ping Fish [DNT]"] = {
393738,
},
["Dracthyr: Pyre (Impact) [DNT]"] = {
393740,
},
["Dracthyr: Pyre [DNT]"] = {
393741,
},
["Blüte der Trägheit"] = {
393744,
393750,
},
["Dracthyr: (TimeSpiral>ObsidianScales) [DNT]"] = {
393745,
},
["Sparring Aura: AzureStrike/Pyre/TimeSpiral/ObsidianScales [DNT]"] = {
393746,
},
["Ausgeburten des Berges"] = {
393748,
},
["Fully Repair (DNT)"] = {
393757,
396604,
},
["Event if Expansion Live [DNT]"] = {
393770,
},
["Abenteuermodus"] = {
393788,
},
["Tüftelei: Bogenlichtvitalkorrektoren"] = {
393796,
},
["Verteidigungssysteme aktiviert"] = {
393798,
},
["[DNT] Coulisa Flavor - Entrance"] = {
393805,
},
["Erdkaskade"] = {
393806,
},
["Water Spout (DNT)"] = {
393814,
},
["Kurzschlussschaltkreise"] = {
393815,
},
["Gehärtete Splitter"] = {
393817,
},
["Hornschwung"] = {
393820,
},
["Putting on Hot Springs Sunglasses [DNT]"] = {
393821,
},
["Innerer Konflikt"] = {
393822,
},
["Bogenlichtvitalkorrektoren aufladen"] = {
393829,
},
["Geschmolzener Schlitzer"] = {
393842,
},
["Schwingenreißer der Qalashi"] = {
394390,
},
["Zorn von Ashkaz"] = {
393840,
393841,
},
["[DNT] Area Trigger - Flavor Conversation A"] = {
393844,
393845,
},
["[DNT] Area Trigger - Flavor Conversation B"] = {
393846,
393847,
},
["[DNT] Area Trigger - Flavor Conversation C"] = {
393848,
393849,
},
["[DNT] Area Trigger - Flavor Conversation D"] = {
393850,
393851,
},
["[DNT] Blind Visual"] = {
393852,
},
["Titanensprungplattform deaktiviert"] = {
393854,
},
["Schildwachen rufen"] = {
393855,
393946,
393947,
},
["Water Elemental Stomp (DNT)"] = {
393857,
},
["Water Elemental Stomp - Jump Land (DNT)"] = {
393858,
},
["[DNT]Liang Test"] = {
393860,
},
["Titanensprungplattform - Erde zu Feuer"] = {
393863,
},
["Zahnfalle"] = {
393864,
393865,
393867,
},
["Kugel der Obsidianschuppe"] = {
393893,
393896,
},
["[DNT] Ruby Gardener - Cosmetic"] = {
393871,
394107,
394397,
},
["Pick Renown Breadcrumb Quest Giver [DNT]"] = {
393872,
},
["Through the Nether (DNT)"] = {
393873,
},
["Zentaurenprozession der Smaragdgrünen Insel"] = {
393874,
},
["Summon Reverse Polymorphic Rune [DNT]"] = {
393875,
},
["Schmetterndes Stampfen"] = {
393876,
},
["[DNT] Ruby Gardener - Digging Action"] = {
393877,
393878,
},
["Flammenfeger"] = {
393880,
393881,
},
["Titanensprungplattform - Feuer zu Erde"] = {
393883,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["Entflammte Verzweiflung"] = {
393886,
},
["Titanensprungplattform - Erde zu Frost"] = {
393887,
},
["Titanensprungplattform - Frost zu Erde"] = {
393889,
},
["Kartenschaden umkehren"] = {
393891,
},
["Portal zu Boss 01 des Azurblauen Gewölbes"] = {
393902,
},
["[DNT] All Whelpling Conditional Name Override"] = {
393904,
},
["Titanische Fragmentierung"] = {
393909,
393911,
},
["Create Item [DNT]"] = {
393913,
459395,
461907,
464517,
464948,
468983,
469254,
471461,
471462,
471464,
471466,
1214510,
1219069,
1219109,
1235536,
1236297,
1236567,
1240487,
1240489,
1262031,
},
["[DNT]Molten Slash AI Aura"] = {
393916,
},
["Kriegsbefehle"] = {
393933,
},
["Sternweber"] = {
393940,
},
["Sterne ins Wanken bringen"] = {
393954,
},
["Schwindendes Zwielicht"] = {
393956,
393957,
},
["[DNT] Drakonid Sitting/Reading - Left Hand"] = {
393975,
},
["Slyvern Mount Bought [DNT]"] = {
393976,
},
["Sandlos"] = {
393978,
},
["[DNT]Stealth"] = {
393986,
393990,
393996,
394105,
},
["[DNT] Hold Bomb"] = {
393992,
},
["Umleitung"] = {
393999,
},
["Standestracht für Lederpracht"] = {
394001,
},
["Ein Funken Wahnsinn"] = {
394003,
},
["[DNT] Delayed Conditional Name"] = {
394004,
394020,
},
["Kultivierte Kleidung"] = {
394005,
},
["Grubengewänder"] = {
394006,
},
["Ein professionelles Modell"] = {
394007,
},
["Bezaubernde Bekleidung"] = {
394008,
},
["Kleider machen Beute"] = {
394009,
1303610,
},
["Todschick"] = {
394011,
},
["Gleiterfahrzeug"] = {
394012,
},
["Schmucke Schutzkleidung"] = {
394015,
},
["Künstlerklamotten"] = {
394016,
},
["Verbesserte Schattentechniken"] = {
394023,
},
["[DNT] Throw Bomb"] = {
394024,
},
["[DNT] Drop Bomb"] = {
394025,
},
["Nach hinten ziehen"] = {
394034,
},
["Spaß entdeckt"] = {
394040,
394042,
},
["[DNT] Scalewatch Caverns - WQ 01 - Give Key"] = {
394051,
},
["DNT - Iskaara Tuskarr - Rank 02 Unlock Quest"] = {
394052,
},
["Fährtenlesen auf den Dracheninseln"] = {
394053,
394077,
},
["Segen des Wasserfalls"] = {
394054,
},
["Entschlossenheit des Frontkämpfers"] = {
394056,
},
["DNT - Iskaara Tuskarr - Rank 15 Unlock Quest"] = {
394057,
},
["Anatomiekenntnisse"] = {
394059,
},
["Bienenstich"] = {
394060,
},
["Bewohner des Traums"] = {
394065,
},
["DNT - Valdrakken Accord - Rank 02 Unlock Quest"] = {
394071,
},
["[DNT] Garden Flavor - B"] = {
394075,
},
["Trefferstopp"] = {
394078,
394857,
395063,
397824,
},
["[DNT] Flappucino Aura"] = {
394091,
},
["Auf die Alte Beyfir warten"] = {
394092,
},
["Staub im Wind"] = {
394093,
},
["[DNT] Garden Flavor"] = {
394096,
},
["[DNT] Garden Flavor - A"] = {
394097,
},
["[DNT] Garden Flavor - C"] = {
394098,
},
["[DNT] Garden Flavor - D"] = {
394100,
},
["Fliegender Ansturm"] = {
394368,
394687,
},
["[DNT] Flappuccino Spell Aura"] = {
394117,
},
["Event (DNT)"] = {
394118,
396057,
},
["Carrying Flowers [DNT]"] = {
394134,
},
["Holding Jar [DNT]"] = {
394135,
},
["Schmiedeausbruch"] = {
394141,
},
["Heard [DNT]"] = {
394143,
394145,
394146,
394147,
394148,
394149,
},
["[DNT] Blazebound"] = {
394151,
},
["Felsfäuste"] = {
394157,
394158,
},
["Zone akzeptiert"] = {
394163,
},
["[DNT] Gelikyr Kids Flavor Convos"] = {
394169,
},
["Schwachpunkte treffen"] = {
394173,
},
["Azurweben"] = {
394176,
394177,
394178,
},
["[DNT] Pick Hooves"] = {
394179,
},
["Zeitweben"] = {
394180,
394181,
394182,
},
["Heimathort Hell"] = {
394184,
394185,
394196,
},
["Runenverzierte Serevitrute"] = {
394189,
},
["Pescas Patrouille"] = {
394202,
},
["Segenswiederherstellung des Wasserfalls"] = {
394204,
},
["Tsegs Zähigkeit"] = {
394205,
},
["[DNT] Pickaxe Attack 1h Snow Poof"] = {
394206,
},
["Transmutation"] = {
394207,
},
["Zauber für selbstverbreitenden Setzling"] = {
394231,
394236,
394247,
394248,
394249,
394250,
394251,
394252,
},
["Grausame Inspiration"] = {
394215,
},
["[DNT] Gelikyr Flavor - Self Ping"] = {
394241,
},
["Anbieten"] = {
394242,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 01"] = {
394245,
},
["Grausame Offenbarung"] = {
394253,
},
["Kobaltkehlenschlitzer"] = {
394258,
394259,
},
["Krabbenfalle werfen"] = {
394261,
394266,
394270,
},
["Zorn des Weltenbrechers"] = {
394268,
},
["Boshaftes Spalten"] = {
394263,
394264,
394265,
},
["[DNT] Ensnaring Trap"] = {
394271,
},
["Golemstand"] = {
394274,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 02"] = {
394279,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 03"] = {
394281,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 04"] = {
394282,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 05"] = {
394283,
},
["Wasserspieß"] = {
394288,
},
["Für Dgrlrggrth markiert"] = {
394291,
},
["Bubbled [DNT]"] = {
394297,
406721,
},
["Tödliche Befehlsgewalt"] = {
394298,
},
["Instabile Flamme"] = {
394302,
},
["Erinnerung an einen gequälten Marschall"] = {
394304,
394305,
},
["Unbewegliches Objekt"] = {
394307,
},
["Schneller Tod"] = {
394309,
},
["Anstiften"] = {
394311,
},
["Geheimes Strategem"] = {
394320,
},
["Verschlagenes Strategem"] = {
394321,
},
["Schwaches Leuchten"] = {
394335,
},
["Salzstachel"] = {
394336,
},
["Raureifklaue"] = {
394355,
},
["[DNT] Alvin the Anvil is, in fact, an Anvil"] = {
394363,
394364,
},
["Das Ziel finden"] = {
394366,
},
["Das Ziel treffen"] = {
394371,
},
["[DNT] Eating Dragonfruit"] = {
394372,
},
["Modisch wie eh und je!"] = {
394379,
},
["Fokussiertes Zielen"] = {
394384,
},
["Zeldis Sunglasses stolen [DNT]"] = {
394387,
},
["Animalischer Angriffswirbel"] = {
394388,
},
["[DNT] Taivan has Stopped Self Version"] = {
394389,
},
["[DNT] Hold Watering Can"] = {
394396,
},
["Grenzenloses Potenzial"] = {
394402,
},
["Sekundäre Passagierüberschreibung"] = {
394407,
},
["Loslassen"] = {
394408,
},
["Sternenzeug sammeln"] = {
394412,
},
["Hungernde Wut"] = {
394413,
1221133,
},
["Den Kosmos berühren"] = {
394414,
394451,
450356,
450360,
},
["Gewässert!"] = {
394424,
},
["Flamme stabilisieren"] = {
394427,
394482,
},
["Wilde Wut der Nokhud"] = {
394429,
},
["[DNT] Ping Gerithus"] = {
394445,
},
["Barriere der Bruthüterin"] = {
394456,
},
["Drachenglyphenresonanz"] = {
394458,
394515,
394517,
394518,
394521,
394522,
394523,
394526,
394529,
394537,
394538,
394539,
394541,
394542,
394543,
394545,
394546,
394547,
394548,
394551,
394553,
394554,
394555,
394556,
394557,
394592,
394594,
394600,
394601,
394605,
394611,
394612,
394626,
394627,
394629,
394630,
394631,
394632,
394633,
394634,
394635,
394636,
394637,
394638,
394650,
394655,
394656,
394657,
403266,
403310,
403312,
403314,
403316,
403322,
403324,
403328,
404998,
405023,
405026,
405027,
405031,
405033,
405034,
405037,
425984,
425985,
425987,
425988,
425989,
425990,
425991,
425993,
},
["Von Frost und Feuer inspiriert"] = {
394460,
},
["Von Feuer und Erde inspiriert"] = {
394461,
},
["Von Frost und Erde inspiriert"] = {
394462,
},
["Life Pools Landing Timeline Scene Cancel [DNT]"] = {
394481,
},
["Review Box Used [DNT]"] = {
394484,
},
["Bellender Windstoß"] = {
454948,
},
["Nicht das Boot, nach dem Ihr sucht"] = {
394490,
394491,
},
["Eruptionsstampfen"] = {
394508,
1221383,
},
["Vulkanische Verwerfung"] = {
394496,
394499,
394502,
394503,
},
["Zeitkrümmer"] = {
394544,
},
["Leuchtende Kraft"] = {
394550,
},
["Energisches Lebensblut"] = {
394559,
394570,
},
["Heftiges Brüllen"] = {
394563,
},
["Kritisches Wachstum"] = {
394565,
},
["Quellendes Lebensblut"] = {
394571,
},
["Frostiger Furor"] = {
394573,
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
},
["Cool bleiben"] = {
394588,
394590,
394596,
},
["Berserkerbeschuss"] = {
394604,
394606,
},
["Lichtweben"] = {
394609,
},
["Sunglasses stolen slime pulse [DNT]"] = {
394613,
},
["Zeldis Ooze found [DNT]"] = {
394617,
},
["Wendelring der vergangenen Zeit"] = {
394621,
},
["Schild der Absolution"] = {
394624,
},
["Schneller Ansturm"] = {
394639,
},
["Gnadenloses Aufspießen"] = {
394647,
},
["Verwesungsfontäne"] = {
394654,
},
["Seismische Steigerung"] = {
394651,
},
["Bauchrumoritis"] = {
394658,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["Schleime ausstoßen"] = {
394663,
394690,
},
["Lichtfunke"] = {
394667,
},
["Force: Teleport to Docks [DNT]"] = {
394671,
394742,
398440,
},
["Mahlstrom der Elemente"] = {
394677,
},
["[DNT] Inside The Tower"] = {
394678,
},
["Chaosmahlstrom"] = {
394679,
},
["Geschmolzene Welle"] = {
449689,
},
["Storm Announcement [DNT]"] = {
394695,
},
["Merithras Segen"] = {
1256577,
1256579,
1256682,
1256689,
},
["Verbündeter des Lichts"] = {
394714,
394715,
},
["Transportmittel verlassen"] = {
394722,
1283279,
1304679,
},
["Abwehrendes Licht"] = {
394727,
},
["Gebetsfokus"] = {
394729,
},
["Totemische Inspiration"] = {
394733,
},
["Erf"] = {
394736,
},
["Raszageth Convo (DNT)"] = {
394740,
},
["Showdown (DNT)"] = {
394741,
},
["Messy Eating [DNT]"] = {
394744,
},
["Kurzer Ausflug"] = {
394754,
},
["Keine Aufsitzaura"] = {
394761,
400539,
},
["Flüssiger Stoß"] = {
394762,
},
["Rückhandstreich"] = {
394763,
},
["[DNT] Move Boss to Cosmetic Phase"] = {
394772,
},
["Kultivieren"] = {
394774,
394798,
395015,
},
["Lodernder Meteor"] = {
394776,
},
["Rhythmus des Braumeisters"] = {
394797,
},
["Sengendes Brüllen"] = {
396610,
408620,
},
["[DNT] Cancel Primalist RP"] = {
394830,
},
["Zwo, eins, Risiko!"] = {
394831,
},
["Glyphenbenachrichtigung"] = {
394835,
},
["Kill Credit: Hunt Complete"] = {
394836,
},
["Instabile Erde"] = {
394847,
426920,
},
["Septische Wunden"] = {
394845,
},
["Maddened By Storm [DNT]"] = {
394850,
},
["Kill Credit: Dragonbane Keep Complete"] = {
394851,
},
["Begegnungssiegbonus"] = {
394852,
395044,
395046,
395047,
395048,
},
["Instabiler Sturm"] = {
394866,
396821,
},
["Bronzener Sturzflug"] = {
394861,
},
["Frost stabilisieren"] = {
394870,
394874,
},
["Kill Credit: Feast Complete"] = {
394877,
},
["Erde stabilisieren"] = {
394878,
394880,
},
["Boshafte Konsequenz"] = {
394879,
},
["Sturm stabilisieren"] = {
394881,
394883,
},
["Kalendormu anpingen"] = {
394882,
394945,
},
["Brechender Ansturm"] = {
394887,
394891,
394897,
394901,
394905,
394907,
394911,
},
["Brutaler Opportunist"] = {
394888,
},
["Obsidianzitadelle überspringen"] = {
394889,
},
["Phase: NEVER [DNT]"] = {
394892,
},
["Flammenknüppel"] = {
394893,
},
["Geschliffene Klingen"] = {
394894,
},
["Donnernde Dampfwalze"] = {
394895,
394900,
},
["Brennender Schmetterschlag"] = {
415408,
},
["Old Gods! [DNT]"] = {
394913,
},
["Reserve Shard: Transport (Horde) [DNT]"] = {
394915,
},
["[DNT] Searing Meat"] = {
394916,
},
["Reserve Shard: Transport (Alliance) [DNT]"] = {
394919,
},
["Licht der Schöpfung"] = {
395998,
},
["Nemesis des Himmels"] = {
397118,
397119,
397478,
},
["Doppeltanz"] = {
394930,
},
["Eye of the Storm VFX"] = {
394939,
},
["[DNT] Homeward Hound Vehicle Safety"] = {
394955,
},
["Dracthyr Stylish Hat [DNT]"] = {
394957,
},
["Gebrechliche Seelen"] = {
394958,
},
["[DNT] Earth Dissolve In"] = {
394960,
413400,
},
["[DNT] Frost Dissolve In"] = {
394962,
},
["Dunkle Träumereien"] = {
394963,
},
["Wuchtige Stalaktiten"] = {
394989,
},
["Leichtgewichtige Klinge"] = {
394983,
},
["Piercing Whispers [DNT]"] = {
394990,
},
["Observing Whispers [DNT]"] = {
394991,
},
["Maddening Whispers [DNT]"] = {
394992,
},
["Berührung des Eises"] = {
394994,
},
["[DNT] Update Player Phase/Auras After 14 Sec"] = {
395000,
},
["[DNT] Transport: Create Area Trigger"] = {
395002,
},
["Meisterhafter Abschluss"] = {
395003,
},
["Explodierende Energie"] = {
395006,
},
["[DNT] Bud Check"] = {
395011,
},
["Pieken"] = {
395021,
417930,
},
["Sturminfusion"] = {
1258889,
},
["[DNT] Flying Aggro Trigger"] = {
395030,
},
["[DNT] Flyer Enters Combat - Land Near Target"] = {
395031,
452248,
},
["[DNT] Scene 02 - Conversation"] = {
395033,
},
["[DNT] Ready Dragon"] = {
395034,
},
["[DNT] Not Ready"] = {
395036,
},
["[DNT] Force to Summon Dragon"] = {
395038,
},
["Eiszapfengebräu versprühen"] = {
395050,
},
["Keep Icicle Brew Handy [DND]"] = {
395051,
},
["Channel: Earth to Target (Stunned) (Between Hands) [DNT]"] = {
395053,
},
["Geschmolzenes Feuer"] = {
395054,
},
["[DNT] Conversation Aura"] = {
395055,
1303305,
},
["Obsidianblind"] = {
395058,
},
["Erdverbindung"] = {
395061,
},
["[DNT] Granyth Energy Drain"] = {
395070,
},
["conversation test [DNT]"] = {
395071,
},
["Ewig"] = {
401218,
404159,
404163,
404377,
404390,
404398,
404399,
404401,
404412,
404414,
404416,
404567,
405653,
407257,
408021,
410510,
410815,
412028,
412335,
412336,
415478,
416276,
416277,
416960,
421685,
427924,
},
["[DNT] Tuskarr Holding Lantern"] = {
395075,
},
["Schildstacheln"] = {
395076,
395077,
},
["Geschmolzenes Gewölle"] = {
395080,
395082,
395084,
395094,
},
["[DNT]Corrupt Soul"] = {
395083,
},
["[DNT] Khadgar Ready State"] = {
395089,
},
["Welpling"] = {
395095,
},
["Auf Verlorenen Arvillo warten"] = {
395098,
},
["Sohlensturm"] = {
395103,
395104,
395105,
395106,
395107,
},
["Bewachen"] = {
395111,
},
["Lavaschnabel"] = {
395112,
},
["Can Have Fallingwater Blessing Outside Misty Vale [DNT]"] = {
395120,
},
["Dampfexplosion"] = {
395122,
},
["DNT - Iskaara Tuskarr - Rank 03 Unlock Quest"] = {
395138,
},
["DNT - Iskaara Tuskarr - Rank 04 Unlock Quest"] = {
395139,
397062,
},
["DNT - Iskaara Tuskarr - Rank 06 Unlock Quest"] = {
395140,
},
["DNT - Iskaara Tuskarr - Rank 07 Unlock Quest"] = {
395141,
},
["DNT - Iskaara Tuskarr - Rank 09 Unlock Quest"] = {
395142,
},
["DNT - Iskaara Tuskarr - Rank 10 Unlock Quest"] = {
395143,
},
["DNT - Iskaara Tuskarr - Rank 11 Unlock Quest"] = {
395144,
397064,
},
["DNT - Iskaara Tuskarr - Rank 12 Unlock Quest"] = {
395145,
},
["DNT - Iskaara Tuskarr - Rank 13 Unlock Quest"] = {
395146,
},
["DNT - Iskaara Tuskarr - Rank 16 Unlock Quest"] = {
395147,
},
["Schwarzmacht"] = {
411349,
},
["Makelloser Flunkschatzbeutel"] = {
395155,
},
["Schwerer Flunkschatzbeutel"] = {
395156,
},
["Unerwarteter Hieb!"] = {
395161,
},
["Protobeben"] = {
395165,
},
["Cancel Pulling Weeds [DNT]"] = {
395170,
},
["Wearing Several Hot Springs Lei [DNT]"] = {
395171,
},
["Brennendes Zwicken"] = {
395173,
},
["Display Campaign (DNT)"] = {
395176,
},
["Ruhmstufe bei der Drachenschuppenexpedition"] = {
395181,
},
["Waghalsigkeit"] = {
395183,
396749,
},
["Gewitterausbruch"] = {
395203,
395204,
},
["Ruhmstufe beim Valdrakkenabkommen"] = {
395209,
},
["Tollkühne Blutung"] = {
395212,
},
["[DNT] Trapped Warden Cosmetic"] = {
395218,
},
["In Upper Seat of the Aspects [DNT]"] = {
395219,
},
["Verkäufer erschaffen"] = {
395223,
},
["[DNT] Kill Credit: Watched SotA IGC"] = {
395229,
},
["Tuskarr Weapon Ready [DNT]"] = {
395230,
},
["[DNT] Colossal Causality - Death Cosmetic"] = {
395232,
},
["[DNT] Bloodelf hurt"] = {
395233,
1257109,
},
["Tiefgrüner Blitz"] = {
395244,
},
["Check Threat List for Wranglers [DNT]"] = {
395251,
},
["Macht der Luft"] = {
395264,
},
["Schillerndes Erz"] = {
395269,
},
["Sturmintensität"] = {
395272,
395341,
},
["Traumblüte"] = {
395275,
425249,
425468,
425469,
425470,
425596,
425793,
425962,
425963,
425964,
426161,
426334,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["Kurioser Balg"] = {
395282,
},
["Portaleffekt: Valdrakken"] = {
395287,
},
["Explorers Wagon Light Load [DNT]"] = {
395294,
},
["Azurkatastrophe"] = {
395302,
395309,
395310,
395312,
395314,
395334,
395337,
395338,
395339,
},
["Fishing [DNT]"] = {
395305,
397439,
},
["[DNT] Water Channel"] = {
395307,
},
["Area Trigger: Turn In (Circle + Arrow) [DNT]"] = {
395308,
451468,
466549,
1256034,
1259642,
},
["[DNT] RP Bed Jump"] = {
395320,
},
["Remove Visible Aura [DNT]"] = {
395344,
},
["Sprengfallen"] = {
395346,
395347,
395361,
},
["Fragmentiertes Wesen"] = {
395351,
},
["Channel: Show-Off (Multiple Elements) [DNT]"] = {
395357,
},
["Ruhmstufe bei den Zentauren der Maruuk"] = {
395358,
},
["Tuskarr befreit"] = {
395360,
},
["Gesalzene Wunden"] = {
395362,
395364,
},
["[DNT] Drop Toy"] = {
395365,
},
["Wiederholungsverteidiger"] = {
395368,
395370,
},
["Boss Emote to Wranglers [DNT]"] = {
395371,
},
["Beschützt Finn"] = {
395373,
},
["Urstampede"] = {
395378,
397086,
},
["Wirbelnde Verdammnis"] = {
395385,
395386,
395387,
},
["Vorzauber für Atem"] = {
395403,
},
["[DNT] Destroyer Death Ping"] = {
395405,
},
["Iridikron gefangen"] = {
395409,
},
["[DNT] Destroyer Spawn Ping"] = {
395410,
},
["Vyranoth gefangen"] = {
395411,
},
["Jadefeuerbrand"] = {
395413,
395414,
},
["Kontaktmedizin"] = {
395416,
395428,
},
["Verbesserter Adrenalinrausch"] = {
395422,
395424,
},
["Schwerer Mammutdiebstahl"] = {
405751,
405752,
405759,
},
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["Kanonenfischstiefel"] = {
395436,
},
["Kanonenfischstiefelexplosion"] = {
395438,
},
["[DNT] Gunfish Boots - Override Button"] = {
395441,
},
["[DNT] Obtain Primal Bear Cub"] = {
395443,
},
["Seelenzeichen"] = {
395446,
},
["Abfänger"] = {
395452,
1300582,
},
["DNT - Dragonscale Expedition - Rank 06 Unlock Quest"] = {
395455,
},
["DNT - Dragonscale Expedition - Rank 08 Unlock Quest"] = {
395456,
},
["Quest Highlight Control [DNT]"] = {
395462,
},
["Aufwindstoß"] = {
395464,
},
["Unerbittliche Winde"] = {
395491,
},
["Wilde Blitze"] = {
474019,
},
["Zerstückler"] = {
395499,
},
["[DNT] Back to the Seat of the Aspects"] = {
395502,
},
["Zeitblitz"] = {
395506,
},
["Sturmfresserin"] = {
395887,
395889,
},
["Lebendiges Inferno"] = {
395553,
},
["[DNT] Cosmetic Spawn State"] = {
395566,
},
["[DNT] Generic - 10s Fear"] = {
395582,
},
["Ruhmstufe bei den Tuskarr von Iskaara"] = {
395584,
},
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["Mopperkreischen"] = {
395606,
},
["Flammengeschützt"] = {
395610,
},
["Blaufederverbündeter"] = {
395622,
395623,
},
["Schnecke vergrößern"] = {
395626,
395632,
},
["[DNT] Send Event: Personal Clones"] = {
395631,
},
["[DNT] Card - Self (YGR)"] = {
395633,
},
["Horrific Conjuration [DNT]"] = {
395634,
},
["Scene [dnt]"] = {
395635,
},
["[DNT]Hunting Party - Zone 2 - Aura - Timer"] = {
395636,
},
["[DNT]Hunting Party - Zone 3 - Aura - Timer"] = {
395637,
},
["[DNT]Hunting Party - Zone 4 - Aura - Timer"] = {
395638,
},
["Schreckliche Beschwörung"] = {
395643,
395645,
},
["Ball fallen lassen"] = {
395657,
},
["[DNT] Spawn State"] = {
395664,
},
["[DNT] Active State"] = {
395672,
430425,
},
["Dummy Aura Spawn [DNT]"] = {
395673,
398822,
399936,
},
["Bereit für die Schlacht"] = {
395675,
},
["Testing [DNT]"] = {
395682,
400609,
},
["Irdenen Kern beleben"] = {
395684,
},
["Erschrockenes Zubeißen"] = {
395695,
},
["Zermahlen der Dracheninseln"] = {
395696,
},
["Schimmernder Schuppenbalg"] = {
395700,
},
["Dichter Balg"] = {
395706,
},
["Uraszendenz"] = {
395707,
395783,
},
["Münze einwerfen"] = {
395716,
},
["Schattenlande ausgewählt"] = {
395719,
397733,
},
["Spielzeug platzieren 01 T1"] = {
395720,
},
["Spielzeug - bei Erscheinung"] = {
395723,
},
["Preis erhalten - Spielzeug 01"] = {
395726,
},
["Teleport: Alteractal"] = {
395727,
},
["Anim Replacement Set"] = {
395732,
},
["Explorer Cat Hat [DNT]"] = {
395738,
},
["Fisch in Eisloch fallen lassen"] = {
395782,
},
["In Fishing Hole: Over Water [DNT]"] = {
395785,
},
["Rubinlebensbecken"] = {
395786,
},
["[DNT]RP Player Range Check Area Trigger"] = {
395788,
},
["Schlauchartiges Wellenreiterbrett"] = {
395789,
},
["Teleport: Burg Frostwolf"] = {
395790,
},
["Knorriges Wellenreiterbrett"] = {
395791,
},
["Thralls Ruhestein"] = {
398099,
},
["Beraubt!"] = {
395794,
395858,
},
["Channel: Hold Surfboard Overhead (Kid) [DNT]"] = {
395801,
},
["Spielerwahl beginnen"] = {
395806,
419532,
},
["Bewährte Kapuze des Inspektors"] = {
395807,
},
["Channel: Hold Surfboard On Side [DNT]"] = {
395808,
},
["Bewährte Kordel des Inspektors"] = {
395809,
},
["Bewährte Handschuhe des Inspektors"] = {
395813,
},
["Bewährte Hosen des Inspektors"] = {
395814,
},
["Bewährte Schulterstücke des Inspektors"] = {
395815,
},
["Unsterbliche Wut"] = {
395819,
},
["[DNT] Contribution Made (10)"] = {
395823,
},
["Gezackte Schnitte"] = {
395824,
395832,
},
["Bei Interaktion mit Spielzeug (Limit)"] = {
395825,
},
["Freischalten"] = {
395826,
1251085,
1251086,
1251087,
1251088,
},
["Trennendes Aufspießen"] = {
395827,
},
["Ohn'ahras Kuss"] = {
395830,
},
["Gekräftigte Kappe des Wegbereiters"] = {
395839,
},
["Channel: Surfboard On Back [DNT]"] = {
395840,
},
["Wilde Waffenschwünge"] = {
395841,
395842,
1315567,
1315568,
},
["Gekräftigter Kettengürtel des Wegbereiters"] = {
395844,
},
["Gekräftigter Handschutz des Wegbereiters"] = {
395845,
},
["Gekräftigte Beinschützer des Wegbereiters"] = {
395847,
},
["Gekräftigte Stacheln des Wegbereiters"] = {
395851,
},
["Steinsturz"] = {
395854,
395856,
395857,
423912,
423915,
423916,
},
["Schleimiges Peitschen"] = {
395855,
},
["Erprobter Gürtel des Pioniers"] = {
395863,
},
["Erprobte Gugel des Pioniers"] = {
395864,
},
["Erprobte Handschuhe des Pioniers"] = {
395865,
},
["Erprobte Gamaschen des Pioniers"] = {
395867,
},
["Erprobte Schulterpolster des Pioniers"] = {
395868,
},
["Wakeboarding Rope [DNT]"] = {
395876,
},
["[DNT] Spirit of Thunder Ridge Wisp Visual"] = {
395877,
},
["Expertenstulpen des Forschers"] = {
395879,
},
["Expertenschiftung des Forschers"] = {
395880,
},
["Expertenbeinschützer des Forschers"] = {
395881,
},
["Expertenhelm des Forschers"] = {
395883,
},
["Plattenbrustschutz des Forschers"] = {
395886,
},
["[DNT] Hornswog Chorus Event Timer - Sound Only"] = {
395891,
},
["Ausbrechender Felsboden"] = {
395896,
398067,
},
["Fester Stand"] = {
395900,
},
["[DNT] Restrict Player Targeting"] = {
395901,
},
["Eiskalter Schritt"] = {
395902,
395903,
},
["Erwachende Luft"] = {
395932,
},
["Auto-Grant Talent [DNT]"] = {
395933,
395945,
},
["Nekrotisches Totem beschwören"] = {
395934,
},
["Fegendes Zerfleischen"] = {
395942,
},
["Überwältigende Aura"] = {
395944,
},
["Schwärende Explosion"] = {
395947,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
},
["Erwachende Erde"] = {
395960,
},
["[DNT] Cancel All Private Conversations"] = {
395966,
},
["Stahlschredder"] = {
395967,
},
["Brüchiges Eis"] = {
395969,
395970,
},
["Edge Highlight (Yellow) + Transparency [DNT]"] = {
395973,
},
["Schneeblendbrille tragen"] = {
395978,
},
["[DNT] Kill Credit - Harleen Cued"] = {
395979,
},
["Überhitzte Waffen"] = {
395982,
},
["Kulinarisches Karacho"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["Waffen der sengenden Flamme"] = {
395989,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["Heimtückisches Picken"] = {
396007,
456147,
},
["Tränen des Schmerzes"] = {
396009,
},
["Abfallender Wind"] = {
396015,
},
["Geschmolzene Stacheln"] = {
396022,
},
["Geschmolzener Stachel"] = {
396024,
396025,
396026,
396028,
},
["Geschmolzene Risse"] = {
396030,
},
["Großer Flammenriss"] = {
396094,
396099,
},
["Unerschütterliche Verteidigung"] = {
396041,
1227345,
1240833,
},
["Unzertrennliche Geschwister"] = {
396043,
},
["[DNT] Untargetable VFX"] = {
396048,
},
["[DNT] Play Movie - Dragonflight IKE"] = {
396049,
1240582,
},
["Schildkrötenköder"] = {
396053,
396095,
},
["Erwachendes Feuer"] = {
396055,
},
["Totem der Wasserfokussierung"] = {
396059,
},
["Totem der Wasserfokussierung - Deaktivieren"] = {
396060,
},
["Totem der allgemeinen Fokussierung - Deaktiviert"] = {
396064,
},
["Machterfülltes Totem"] = {
396066,
},
["Irdene Stacheln"] = {
396069,
},
["[DNT] Abandon Quest - Cancel Conversation"] = {
396080,
},
["Kaja'Cola-Trägereinheit"] = {
396086,
396427,
466391,
471916,
471919,
471954,
},
["Wilder Satz"] = {
396089,
396091,
396093,
1267650,
1267754,
1267894,
1269914,
1269915,
},
["[DNT] Conversation - Avethyra"] = {
396090,
},
["Kaja'Colaverteiler"] = {
396096,
},
["Kaja'Cola-Verteiler"] = {
396097,
},
["Kaja'Cola: Sprinten"] = {
396100,
},
["Kaja'Cola: Schaden"] = {
396103,
},
["Kaja'Cola: Verteidigung"] = {
396104,
},
["Update Phase Shift and Zone Auras (Demon Creator)"] = {
396110,
},
["Scheuen Vorquin gesichtet"] = {
396118,
},
["S.I.C.H.E.R.U.N.G.S.-Duplikator 76C"] = {
396119,
401312,
},
["[DNT] Generic Sound Squisher - RTC Audio Annihilator"] = {
396120,
},
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["Selbstwärmende Rationen"] = {
396404,
},
["Summon Predator (DND)"] = {
396134,
},
["Bananenabwehrgerät"] = {
396135,
},
["Gefährliche Gedanken"] = {
396136,
396137,
396138,
},
["Künstlerische Inspiration"] = {
396140,
},
["Meisterwerk abschließen"] = {
396141,
},
["Gefühl der Überlegenheit"] = {
396154,
},
["[DNT] Clear Beaver Dam"] = {
396160,
},
["Khaz'gorit"] = {
396162,
},
["Dragon Isles Blacksmithing Knowledge (DNT)"] = {
396163,
},
["Spirit Totem Cosmetic Effect [DNT]"] = {
396165,
},
["Elementargeladener Stein"] = {
396169,
},
["Aufgeladene Pollen"] = {
396171,
},
["Gut gefälscht ist halb gewonnen"] = {
396210,
},
["Gesättigter Knochen"] = {
396173,
},
["Totmannschalter"] = {
396181,
466313,
466520,
},
["Rubinfestlich vollgestopft"] = {
396184,
},
["Verstärkungsrufer"] = {
396186,
462074,
1256942,
},
["Temporaltasche"] = {
396190,
},
["Temporalverschiebung"] = {
396194,
},
["Ingenieurskunstaufwertung"] = {
396199,
},
["[DNT] Ruby Food Check"] = {
396202,
},
["Interessanter Goldhaufen"] = {
396213,
396214,
396215,
},
["[DNT] Beaver Stuck Tracker"] = {
396221,
},
["Entgleiten"] = {
396224,
},
["Anwesenheitskontrolle"] = {
396225,
},
["[DNT] Beaver Stuck Tracker - Set Five Stacks"] = {
396227,
},
["[DNT] Beaver Stuck Tracker - Remove One Stack"] = {
396229,
},
["Slip Away Land (DNT)"] = {
396237,
},
["Erde"] = {
405656,
405657,
},
["Forscherbanner"] = {
408319,
409870,
},
["Tödliches Leid"] = {
396266,
},
["Tödliches Steinschmettern"] = {
396267,
396269,
396271,
},
["DNT - Iskaara Tuskarr - Rank 17 Unlock Quest"] = {
396270,
},
["DNT - Iskaara Tuskarr - Rank 18 Unlock Quest"] = {
396272,
},
["DNT - Iskaara Tuskarr - Rank 19 Unlock Quest"] = {
396273,
},
["DNT - Iskaara Tuskarr - Rank 21 Unlock Quest"] = {
396274,
},
["DNT - Iskaara Tuskarr - Rank 23 Unlock Quest"] = {
396276,
},
["[DNT] Cancel Ruby Aura"] = {
396277,
},
["DNT - Iskaara Tuskarr - Rank 24 Unlock Quest"] = {
396279,
},
["Fish Out of Water (DNT)"] = {
396280,
},
["DNT - Iskaara Tuskarr - Rank 25 Unlock Quest"] = {
396281,
},
["DNT - Iskaara Tuskarr - Rank 27 Unlock Quest"] = {
396283,
},
["DNT - Iskaara Tuskarr - Rank 28 Unlock Quest"] = {
396285,
},
["DNT - Iskaara Tuskarr - Rank 29 Unlock Quest"] = {
396293,
},
["DNT - Iskaara Tuskarr - Rank 30 Unlock Quest"] = {
396294,
},
["Maintain Aura: Squire Torrick [DNT]"] = {
396295,
},
["Geheime Nachricht"] = {
396296,
},
["Dragons Reunited Fade (DNT)"] = {
396297,
},
["Need Sparks of Life [DNT]"] = {
396298,
},
["Schießpulverbombe"] = {
396307,
},
["Ensemble der Löwenwache"] = {
396309,
},
["[DNT] Trigger Conversation + Ping Summon"] = {
396312,
1256082,
},
["Verfall verbreiten"] = {
396314,
},
["Bolasalve"] = {
396316,
},
["[DNT] Under Lion's Pride"] = {
396321,
},
["[DNT] Teleport to Outside Titan Facility"] = {
396324,
},
["Frostbestattung"] = {
396326,
396327,
396329,
396331,
396374,
},
["Periodic Test [DNT]"] = {
396334,
},
["Taschenfabrik"] = {
396336,
396337,
1214986,
1214993,
1216210,
1216258,
1216259,
1216351,
1216547,
1216548,
1216549,
1216550,
},
["Tödliches Zubeißen"] = {
396353,
},
["[DNT] Has Turtle Bait"] = {
396354,
},
["Azurbann"] = {
396356,
396373,
},
["Blendendes Schlitzen"] = {
396360,
},
["Samenbombe"] = {
396362,
},
["Toxischer Strahl"] = {
1306854,
1306855,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["Eiszeitliche Zerstörung"] = {
399653,
},
["Gesammelte Samen"] = {
396371,
},
["Herbeigerufene Macht"] = {
396375,
},
["[DNT]Root Creature for Seed Bomb"] = {
396378,
},
["Bakarköder"] = {
396383,
396387,
},
["Gehärtete Kristalle"] = {
396384,
},
["Eiszeitliches Schmettern"] = {
396388,
},
["Eiszeitlicher Hagel"] = {
396393,
},
["Rustling Bush (DNT)"] = {
396397,
396433,
396636,
396655,
},
["Eisiger Blizzard"] = {
396400,
396401,
},
["[DNT] Scene 07 - Conversation"] = {
396405,
396408,
},
["Schlüpfrige Geschwindigkeit"] = {
396407,
},
["Dolphins [DNT]"] = {
396413,
},
["Portal zum Jadewald"] = {
396416,
},
["Highlight (DNT)"] = {
396419,
396420,
396422,
406537,
412016,
445543,
445592,
445595,
},
["Diener rekrutieren"] = {
396436,
},
["Rutschtechnologie"] = {
396437,
},
["[DNT] Test: Area Trigger Print"] = {
396440,
},
["Riesiger Forscherhut"] = {
396443,
396444,
},
["Ellbogenfreiheitseinschränker"] = {
396446,
},
["Voraxian visits a boat [DNT]"] = {
396448,
},
["Flashy Rocks Aura"] = {
396449,
},
["Schmetterlingslaterne"] = {
396450,
},
["[DNT] Butterfly Lantern"] = {
396453,
396456,
396458,
},
["[DNT] Major Storms Cooldown Timer"] = {
396459,
},
["Whelp Sitting on Head [DNT]"] = {
396461,
},
["DNT - Valdrakken Accord - Rank 03 Unlock Quest"] = {
396465,
},
["Aufgetaute verjüngende Quelle"] = {
396466,
396472,
},
["Barrierenbruch"] = {
396469,
},
["DNT - Valdrakken Accord - Rank 05 Unlock Quest"] = {
396470,
},
["Stop Kal Highlight (DNT)"] = {
396471,
},
["Stop Dispel Highlight (DNT)"] = {
396473,
},
["Getränk auswählen"] = {
396482,
},
["DNT - Valdrakken Accord - Rank 06 Unlock Quest"] = {
396490,
},
["DNT - Valdrakken Accord - Rank 07 Unlock Quest"] = {
396497,
},
["Highlight Check (DNT)"] = {
396499,
},
["Hutwurf"] = {
396500,
421669,
},
["Steingeborene Rune"] = {
396501,
},
["Dragonriding Debug Glyph Test [DNT]"] = {
396516,
},
["Speer werfen!"] = {
396528,
396531,
396838,
396841,
396842,
},
["Elektrische Stolperdrähte"] = {
396529,
396530,
396535,
396541,
396548,
},
["[DNT] Throw Spear!"] = {
396533,
396534,
396843,
},
["Tanzt, tanzt bis zum Tod"] = {
396539,
},
["Kalte Schultern"] = {
396540,
},
["[DNT] Near Raven Hill Mansion"] = {
396542,
},
["Ipko Ghost Transform [DNT]"] = {
396547,
},
["[DNT] Send Event: Play ARTC"] = {
396554,
},
["Kriegsbanner des Zorns"] = {
396594,
397186,
},
["Donnernder Himmel"] = {
396559,
},
["[DND] Quest Flag"] = {
396561,
},
["[DNT] Molten Boulder"] = {
396564,
},
["Dragons Reunited Cancel Fade (DNT)"] = {
396567,
},
["Seilruck!"] = {
396569,
396570,
396572,
396574,
},
["DNT - Valdrakken Accord - Rank 09 Unlock Quest"] = {
396573,
},
["Arcane Ice [DNT]"] = {
396576,
},
["Horn des Eifers"] = {
396577,
396579,
396584,
396585,
396586,
396587,
},
["[DNT] Crystallized Steelshard Cosmetic Desaturate"] = {
396583,
},
["Kafa schlürfen"] = {
396589,
},
["Träumen mit Wistera"] = {
396593,
},
["Betäubender Frost"] = {
396595,
},
["DNT - Valdrakken Accord - Rank 10 Unlock Quest"] = {
396598,
},
["[DNT]Leave Area, play RTC2"] = {
396602,
},
["Kreischendes Geblöke"] = {
396605,
},
["Accountfreischaltung: Garnisonstalente"] = {
396612,
},
["Zersplitternder Biss"] = {
396613,
},
["Hold Fish (DNT)"] = {
396619,
397009,
},
["Sturmriss"] = {
396801,
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["Tasche nützlicher Waren durchsuchen"] = {
456660,
456663,
},
["DNT - Valdrakken Accord - Rank 12 Unlock Quest"] = {
396628,
},
["Fauliges Schnappen"] = {
396629,
},
["DNT - Valdrakken Accord - Rank 13 Unlock Quest"] = {
396630,
},
["DNT - Valdrakken Accord - Rank 17 Unlock Quest"] = {
396632,
},
["Oschi beschwören (Eiskrabbe) - Eisfischen"] = {
396633,
},
["Rustling Bush [DNT]"] = {
396634,
396662,
},
["DNT - Valdrakken Accord - Rank 18 Unlock Quest"] = {
396635,
},
["Blutrünstiges Anspringen"] = {
396637,
396639,
411809,
427173,
427175,
427182,
},
["DNT - Valdrakken Accord - Rank 19 Unlock Quest"] = {
396638,
},
["Flunkerchen herbeirufen"] = {
396642,
},
["[DNT] Timeless Sight"] = {
396644,
},
["Wilder Instinkt"] = {
396645,
},
["Smaragdgrüne Schläfrigkeit"] = {
396647,
},
["[DNT]Ice Bomb Area Trigger Spell Visual"] = {
396652,
},
["Scharf gemacht"] = {
1294731,
},
["DNT - Valdrakken Accord - Rank 20 Unlock Quest"] = {
396656,
},
["DNT - Valdrakken Accord - Rank 15 Unlock Quest"] = {
396657,
},
["DNT - Valdrakken Accord - Rank 21 Unlock Quest"] = {
396663,
},
["DNT - Valdrakken Accord - Rank 23 Unlock Quest"] = {
396664,
},
["Bei Nässe glitschig"] = {
396666,
396668,
},
["Viele Hearthstone-Karten halten"] = {
396669,
},
["[DNT] Tuskarr Wear Bling Glasses"] = {
396670,
},
["DNT - Valdrakken Accord - Rank 25 Unlock Quest"] = {
396673,
},
["Aufreißendes Schlitzen"] = {
396674,
404907,
},
["Blutende Verwundung"] = {
396675,
},
["[DNT] ] Chargath Teleport"] = {
396677,
},
["Finaler Windstoß"] = {
396691,
396929,
},
["Verlorener Arvillo"] = {
396683,
},
["Flinker Käfersturm"] = {
396684,
396685,
},
["Unklarer Flug"] = {
396690,
},
["DNT - Valdrakken Accord - Rank 27 Unlock Quest"] = {
396692,
},
["Fire Infusion [DNT]"] = {
396694,
},
["Erdbrechende Hiebe"] = {
396695,
396696,
396697,
},
["DNT - Valdrakken Accord - Rank 28 Unlock Quest"] = {
396701,
},
["DNT - Valdrakken Accord - Rank 29 Unlock Quest"] = {
396702,
},
["Fass anbieten"] = {
396994,
397736,
397739,
},
["DNT - Valdrakken Accord - Rank 30 Unlock Quest"] = {
396704,
},
["[DNT]Volcano Spawn"] = {
396707,
},
["Gletscherklaue"] = {
396708,
},
["[DNT]Random Arcane Effect Trigger Spell"] = {
396711,
},
["Splitterborke"] = {
396716,
},
["Flag Quest [DNT]"] = {
396726,
466227,
466228,
466229,
466230,
},
["Gewölbelauerer"] = {
396728,
396730,
396732,
},
["Wasserläufer von Iskaara"] = {
396729,
},
["Schatzraum"] = {
396731,
398173,
408073,
1318775,
},
["[DNT] Waterwalkers - Override Button"] = {
396733,
},
["Kolossaler Sprung"] = {
396739,
396740,
},
["Doppelkneifer"] = {
396742,
456211,
},
["Taivan Test [DNT]"] = {
396744,
},
["Einblicke in einen Traum"] = {
396753,
400736,
},
["Replay Conversation [DNT]"] = {
396754,
},
["Zeitverschoben"] = {
396757,
415303,
},
["Dream Manifest [DNT]"] = {
396763,
},
["Wasserläufer tragen"] = {
396764,
},
["Ikarischer Flug"] = {
396765,
396772,
},
["Wassergleiter tragen"] = {
396766,
},
["Clear Tracking"] = {
396773,
397589,
397591,
397614,
},
["Irdene Brutalität"] = {
396775,
},
["Entfernungsset des Tüftlers"] = {
396777,
},
["Unterbrechbar, stehendes Schrubben (läuft tatsächlich in einer Schlaufe)"] = {
396778,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["Windstoßraureif"] = {
396788,
396789,
396792,
396794,
},
["Arkaner Scheinwerfer"] = {
396799,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
},
["Ohrenzerreißendes Gebrüll"] = {
396805,
1271755,
},
["Brutales Aufspießen"] = {
396807,
},
["Arkanes Schwebebrett"] = {
396808,
},
["Persönliche Unsichtbarkeit"] = {
396809,
},
["Rasante Geschwindigkeit"] = {
396813,
},
["Gefrorene Offensive"] = {
396814,
1227501,
1227503,
1227518,
},
["Gefrierender Schleim"] = {
396823,
},
["[DNT] Quest Accept: Start Conversation"] = {
396831,
1227203,
},
["[DNT]Open Arcane Tome"] = {
396833,
},
["[DNT] Summon Cecilia"] = {
396839,
396840,
},
["[DNT] Despawn Tomul Clone"] = {
396845,
},
["[DNT] Chasing the Wind backup Convo Started"] = {
396847,
},
["Wissen extrahieren"] = {
396849,
},
["[DNT] Inside Raven Hill Mansion"] = {
396851,
},
["Azureblade Leash Trigger"] = {
396855,
},
["Heiße Gase"] = {
396858,
},
["Seismischer Stachel"] = {
396859,
},
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["Himmelblauer Erbsenblütentee"] = {
396867,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["[DNT]Water Bubble Reduction"] = {
396880,
},
["Small Fire (Cosmetic) (Medium)"] = {
396885,
},
["Suppress Transforms [DNT]"] = {
396886,
},
["Leichname teleportieren"] = {
396893,
},
["Zerbrechliche Waffen"] = {
396897,
},
["Cancel Blocker Aura [DNT]"] = {
396900,
1308845,
},
["Accountfreischaltung: Garnisonstalentverwalter"] = {
396901,
},
["Soup Scene [DNT]"] = {
396902,
},
["Odyns Gunst"] = {
396909,
},
["Frost Infusion [DNT]"] = {
396913,
},
["Earth Infusion [DNT]"] = {
396914,
},
["Air Infusion [DNT]"] = {
396915,
},
["Water Infusion [DNT]"] = {
396916,
},
["Fracturing Charge"] = {
396922,
},
["Zurückgelassene Jagdausrüstung"] = {
396923,
},
["Verheißungsvolle Winde"] = {
396927,
},
["Bakar rufen!"] = {
396928,
},
["[DNT] Ping Cecilia - Raven Hill"] = {
396933,
},
["[DNT] Bakar Companion"] = {
396935,
},
["War Mode: Get Bloody Token [DNT]"] = {
396945,
},
["Bloody Token [DNT]"] = {
396948,
},
["Enormous Explorer's Hat [DNT]"] = {
396961,
},
["Phiole"] = {
396962,
431969,
},
["[DNT] In Bounds"] = {
396967,
400398,
},
["Abschreckungsschuss"] = {
396974,
},
["[DNT] In Bounds Heartbeat"] = {
396970,
396973,
},
["Geteilte Mahlzeit"] = {
396972,
},
["Summon invis bunny [DNT]"] = {
396978,
},
["Skyboxmeister des Ereignisses"] = {
396980,
},
["[DNT] Storm Cloud"] = {
396982,
},
["[DNT]10.0 Dungeon - Centaur - Story - Drop PC Combat"] = {
396985,
},
["Cave Whelp Conversation  Suppression [DNT]"] = {
396988,
},
["Wave Boss Spawn Ping for Event Start Backup [DNT]"] = {
396992,
397000,
},
["DNT - Valdrakken Accord - Rank 26 Unlock Quest"] = {
396996,
},
["Kill Credit: Lithragosa [DNT]"] = {
396998,
},
["Kill Credit: Celormu [DNT]"] = {
396999,
},
["Steinlingbegleiter"] = {
397001,
397002,
},
["Netz werfen!"] = {
397003,
397024,
},
["Despawn Summon [DNT]"] = {
397006,
},
["[DNT] Disable InGameNav Test"] = {
397015,
},
["White Out [DNT]"] = {
397016,
},
["Empowering Updraft Visual [DNT]"] = {
397020,
},
["Ping Generic (DNT)"] = {
397025,
},
["[DNT] Throw Net!"] = {
397026,
},
["Winddruck"] = {
397027,
},
["Hyäne beschwören"] = {
397030,
397031,
465385,
},
["Hyänenfutter werfen"] = {
397032,
397033,
},
["DNT - Iskaara Tuskarr - Rank 26 Unlock Quest"] = {
397034,
},
["[DNT] Summon Vanessa"] = {
397044,
397046,
},
["[DND] Alliance Firework"] = {
397047,
},
["[DND] The Storms Fury"] = {
397049,
},
["Crafting Order Vendor Controller"] = {
397053,
},
["[DNT] Freed the Tuskarr"] = {
397054,
},
["Rubinrooibostee"] = {
397055,
},
["Berngerstentee"] = {
397056,
},
["Spawn Ping Backup [DNT]"] = {
397057,
},
["Spell Ping Backup [DNT]"] = {
397058,
},
["Blattgrüntee"] = {
397060,
},
["Schwarzer Kaffee"] = {
397061,
},
["DNT - Iskaara Tuskarr - Rank 05 Unlock Quest"] = {
397063,
},
["Complete (DNT)"] = {
397079,
397080,
397081,
397082,
397083,
397084,
397397,
446127,
},
["Durchbohrendes Horn"] = {
397092,
397094,
},
["Zum Kobaltkonvent teleportieren"] = {
397097,
},
["Zur Kobaltbibliothek teleportieren"] = {
397098,
},
["Auf den Jungen Belvo warten"] = {
397101,
},
["Aegis des Verteidigers"] = {
397103,
},
["RP Scene Sundered Flame Intro"] = {
397106,
},
["RP Scene Ransacking the Vault"] = {
397107,
},
["Urzeitliche Verwüstung"] = {
397112,
},
["[DNT] Flugpunkte lehren"] = {
397116,
},
["Trunk der Tarasek"] = {
397120,
},
["Kreischerschwarmgebräu"] = {
397121,
},
["Schmackhafte Frucht"] = {
397122,
},
["[DNT] Boulder Roll"] = {
397136,
},
["Azureblade Player Check [DNT]"] = {
397148,
397152,
},
["[DNT] Despawn Boulder"] = {
397149,
},
["[DNT] T2 Power Two"] = {
397150,
},
["[DNT] Boulder Distance Check"] = {
397153,
},
["Cosmetic Ice Chunks [DNT]"] = {
397154,
},
["[DNT] Boulder Vehicle Aura Area Trigger (OJF)"] = {
397159,
},
["[DNT] Boulder Explosion Aura Area Trigger"] = {
397160,
},
["Schmutz im Auge"] = {
397161,
},
["[DNT] T3 Power Two"] = {
397164,
},
["Teach Taxi Node"] = {
397165,
397166,
397167,
397168,
397169,
397170,
397171,
397172,
},
["Spawn Viz [DNT]"] = {
397173,
397211,
398470,
406241,
406242,
411416,
411603,
411609,
},
["[DND] Horde Firework"] = {
397176,
},
["Flag Weekly Tracking Quest [DNT]"] = {
397184,
},
["Water 2.0 Test 000"] = {
397196,
},
["[DNT] Static Discharge"] = {
397197,
},
["Clear Sonic Vulnerability (DNT)"] = {
397212,
},
["[DNT] Storm Bolt"] = {
397218,
},
["Macht des Feuers"] = {
397220,
},
["Macht des Wassers"] = {
397222,
},
["Spawn Area Trigger [DNT]"] = {
397263,
},
["[DNT] Major Storm Weather"] = {
397282,
},
["[DNT] T3 Power One"] = {
397283,
},
["[DNT] T3 Power Three"] = {
397284,
},
["[DNT] T2 Power One"] = {
397285,
},
["[DNT] T2 Power Three"] = {
397286,
},
["[DNT] T1 Power One"] = {
397287,
},
["[DNT] T1 Power Two"] = {
397288,
},
["[DNT] T1 Power Three"] = {
397289,
},
["Grollen"] = {
397330,
397332,
397333,
397339,
397340,
397467,
},
["[DNT] Life Infusion"] = {
397355,
},
["[DNT] Nature Infusion"] = {
397357,
},
["Start Race: Short Duration [DNT]"] = {
397360,
},
["Upward Draft"] = {
397362,
397365,
},
["Draft"] = {
397372,
397373,
},
["[DNT] Clear Empower Cooldown"] = {
397374,
},
["Blickt das Ziel in meine Richtung"] = {
397375,
},
["PvP-Versorgungsabwurf geöffnet - Allianz hat gewonnen"] = {
397377,
440545,
},
["PvP-Versorgungsabwurf geöffnet - Horde hat gewonnen"] = {
397378,
440547,
},
["Die Seglerschenke"] = {
397388,
},
["[DNT] Penalty Countdown"] = {
397389,
},
["Spawn FX [DNT]"] = {
397408,
},
["Dead FX [DNT]"] = {
397409,
},
["[DND] Mount Spawn Check"] = {
397415,
},
["Exit Vehicle [DNT]"] = {
397416,
},
["Khadgar Arrival [DNT]"] = {
397417,
},
["Fall Down [DNT]"] = {
397418,
},
["Windessenz"] = {
397421,
},
["[DND] Mount Despawn Check"] = {
397426,
},
["Flammenessenz"] = {
397428,
},
["Erdessenz"] = {
397429,
},
["Wasseressenz"] = {
397430,
},
["[DNT] Despawn Gust"] = {
397436,
},
["Post Climbing [DNT]"] = {
397437,
},
["[DNT] Kill Credit: In Primalist Future"] = {
397438,
},
["Eisberührt"] = {
397441,
},
["Luftmanifestation"] = {
397445,
},
["Wassermanifestation"] = {
397446,
},
["Erdmanifestation"] = {
397447,
},
["Feuermanifestation"] = {
397448,
},
["[DNT] Eagle Healing Spell"] = {
397460,
397469,
},
["[DNT] Clessington Cast Nova"] = {
397452,
},
["Defias Westfall Force Reaction (DNT)"] = {
397453,
},
["Drachenfeuereinfluss"] = {
397454,
398311,
},
["(DNT) - Generic - Water Walk - No Visual"] = {
397459,
},
["[DNT] Summon Fire Lt"] = {
397472,
},
["[DNT] Summon Frost Lt"] = {
397473,
},
["[DNT] Storm Clickable Small"] = {
397484,
},
["[DNT] Wind Buff Aura"] = {
397485,
},
["Geschmolzene Berechnung"] = {
397507,
},
["Geschmolzene Verwüstung"] = {
397509,
406868,
408588,
},
["[DNT] Kagni Energy Controller"] = {
397512,
412097,
},
["[DNT] Ride Ignara"] = {
397513,
412201,
412734,
412736,
},
["Verzweifelter Feuerbrand"] = {
397514,
409359,
},
["Verheerendes Spalten"] = {
397515,
397534,
408109,
408967,
},
["Hasserfüllter Kühler"] = {
397518,
397519,
397520,
397531,
},
["Gehässiger Gleichmut"] = {
397525,
400314,
},
["Channel: Fire Missiles 2. [DNT]"] = {
397529,
},
["Channel: Fire Missiles [DNT]"] = {
397530,
},
["Grundausrüstung"] = {
397536,
},
["Höhlengeröll"] = {
397537,
400450,
406452,
406522,
407927,
408107,
},
["Aegis der Elemente"] = {
397538,
397539,
397540,
397541,
},
["Channel: Frost Missiles 2. [DNT]"] = {
397543,
},
["Channel: Frost Missiles [DNT]"] = {
397544,
},
["Uralter Schlamm"] = {
397547,
397548,
397552,
},
["Disabled [T1] [DNT]"] = {
397549,
},
["Disabled [T2] [DNT]"] = {
397550,
},
["Disabled [T3] [DNT]"] = {
397551,
},
["[DNT]Liang Test Spell 2"] = {
397555,
},
["[DNT]Cancel Aura Spell for Basilton"] = {
397561,
},
["[DNT]Kill Order"] = {
397572,
},
["Soldaten beschwören"] = {
397584,
397585,
},
["Channel: Frost Orb [DNT]"] = {
397588,
},
["Channel: Flame Thrower [DNT]"] = {
397590,
},
["Channel: Multiple Elements - Fire + Frost Orbs [DNT]"] = {
397594,
},
["Combat Phase [DNT]"] = {
397595,
414527,
463854,
466851,
},
["[DNT] Vexamus Voiceline Aura"] = {
397597,
},
["[DNT] Vancleef's Elixir of Speed"] = {
397606,
},
["Van Cleefs eiliges Elixier"] = {
397607,
},
["[DNT] Good Students' Reward Chest"] = {
397615,
},
["Gestörte Knochen"] = {
397616,
397617,
},
["Legendäre Intensität"] = {
397618,
},
["[DNT] Player Pet Battle Storm Aura"] = {
397699,
},
["[DNT] Scene 08B - Conversation"] = {
397703,
},
["[DNT] Storm Fodder Beaten"] = {
397706,
},
["[DNT] Treant Freeze"] = {
397707,
},
["Himmlisches Transokular"] = {
398838,
398854,
},
["[DNT]Summon Servant"] = {
397724,
},
["Wort eines würdigen Verbündeten"] = {
397734,
},
["[PH] Leave Tirisfal"] = {
397737,
412542,
},
["[PH] Finish Tirisfal"] = {
397738,
},
["[DNT] Give Kill Credit - TEMP"] = {
397742,
},
["Epische Intensität"] = {
397748,
},
["Seltene Intensität"] = {
397749,
},
["Incense [DNT]"] = {
397751,
},
["[DNT] Hide Pet Boss"] = {
397756,
},
["[DNT] Storm Recharging Aura"] = {
397757,
},
["[DNT] Wratheye RP Missiles"] = {
397758,
397759,
397763,
},
["Hallender Felsbrocken"] = {
397772,
397773,
397774,
},
["Fixate On Laser (DNT)"] = {
397776,
},
["[DNT]Quick Shot"] = {
397778,
397847,
},
["Verderbter Geysir"] = {
397791,
397792,
397800,
},
["[DNT] Tainted Waters"] = {
397794,
},
["Cancel [DNT]"] = {
397805,
},
["Befehl: Aggression"] = {
397807,
401347,
401349,
401352,
},
["[DNT] Dragonwhelp Wear Glasses 2"] = {
397808,
},
["Event Pre Start [DNT]"] = {
397816,
},
["[DNT] Hit Flash"] = {
397817,
},
["Contribute: Thumper Part (1) [DNT]"] = {
397818,
},
["Contribute: Dragon Isles Supplies (20) [DNT]"] = {
397819,
},
["Open Window: Explorer- Seismic Survey Site [DNT]"] = {
397820,
},
["[DNT] Cosmetic Building Effects"] = {
397831,
},
["Ursoc ersuchen"] = {
397832,
},
["[DNT] Coalescing Storm"] = {
397833,
},
["Rustpine Cone Visibility Aura [DNT]"] = {
397834,
},
["[DNT] Raging Burst"] = {
397838,
},
["[DNT] Crosswinds"] = {
397842,
397852,
},
["[DNT] Jin'yu 2.0 Player Tester"] = {
397849,
397850,
},
["Azurblaues Gebirge Kap. 1 abgeschlossen"] = {
397851,
1291047,
},
["[DNT] Aerial Buffet"] = {
397854,
},
["[DNT] Zephyr Slam"] = {
397868,
},
["Event Start Conversation [DNT]"] = {
397873,
},
["Eisige Kaskade"] = {
397893,
398216,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["Wogender Regenguss"] = {
397880,
},
["Key Visual"] = {
397884,
},
["Tritt der untergehenden Sonne"] = {
397904,
},
["Clear Disabled (DNT)"] = {
397906,
},
["3 portals convo blocker [DNT]"] = {
397909,
},
["Portal Reactivated convo blocker [DNT]"] = {
397915,
},
["Boss convo blocker [DNT]"] = {
397920,
},
["Technoseher"] = {
414539,
},
["Kuriose Kuriositätenbrille"] = {
398014,
417727,
},
["Analyse"] = {
398015,
438802,
},
["VFX - questgiver npc summons portal [DNT]"] = {
398028,
},
["Rustpine Cone Area Trigger Aura [DNT]"] = {
398029,
},
["Rustpine Cone Kill Credit Giver [DNT]"] = {
398030,
},
["Just In Time [DNT]"] = {
398035,
},
["Furbolg wearing Flowers [DNT]"] = {
398043,
},
["Furbolg wearing Glasses [DNT]"] = {
398046,
},
["[PH] Maintain Summons Vehicle Tyr"] = {
398047,
},
["[DNT] - Summon Vehicle Tyr"] = {
398050,
},
["Furbolg wearing Hat [DNT]"] = {
398051,
398053,
},
["Sprengstrahl"] = {
398055,
},
["Talk to player [DNT]"] = {
398056,
},
["Talk to Player [DNT]"] = {
398057,
},
["[DNT] Frostwolf Fight Engaged"] = {
398059,
},
["Verstärkung: Sturm und Flamme"] = {
398065,
},
["Verstärkung: Erde und Eis"] = {
398076,
},
["[DNT] Remove Frostwolf Buffs"] = {
398080,
},
["Kalte Hitzequelle"] = {
398083,
},
["Rausrollen"] = {
398085,
405950,
},
["Rolling Out Speed Tier 1 (DNT)"] = {
398087,
},
["Rolling Out Speed Tier 2 (DNT)"] = {
398088,
},
["Rolling Out Speed Tier 3 (DNT)"] = {
398089,
398122,
},
["Hitzequelle - Aktiviert"] = {
398090,
},
["Aktivierungsaufforderung"] = {
398091,
},
["Information"] = {
398108,
},
["[DNT] Test Object"] = {
398114,
},
["Zauber beenden"] = {
398119,
},
["Call Aethas [DNT]"] = {
398124,
},
["Trading Post Customer 4 [DNT]"] = {
398127,
},
["Call Gob Squad [DNT]"] = {
398136,
},
["Call Mankrik [DNT]"] = {
398137,
},
["Call Skeletal Trolls [DNT]"] = {
398138,
},
["Call Gamon [DNT]"] = {
398139,
},
["Gestufte Medaillonfassung - Aufwertung"] = {
398143,
398144,
411615,
411616,
411617,
412206,
412208,
412280,
412281,
427273,
427274,
427275,
427277,
427278,
427279,
427280,
453986,
453987,
453993,
453994,
453995,
},
["Gepeinigter Schrei"] = {
398152,
398153,
},
["Winterpelzfurbolggestalt"] = {
398155,
398157,
398158,
},
["[DNT] Drakefire Torrent"] = {
398156,
},
["Arkanspur"] = {
398161,
398171,
398172,
398174,
398177,
1303858,
},
["Leitet Dionaessa an"] = {
398167,
},
["[DNT]The Raging Tempest Player Check"] = {
398175,
398176,
},
["Ursol ersuchen"] = {
398178,
},
["Call Pascal [DNT]"] = {
398179,
},
["Call Max [DNT]"] = {
398180,
},
["Call Sully [DNT]"] = {
398181,
},
["Call Cleardawn [DNT]"] = {
398182,
},
["Call Flynn [DNT]"] = {
398183,
},
["Tacha"] = {
398184,
398185,
},
["Barrierenbersten"] = {
398186,
},
["Zerschmetterndes urzeitliches Partikel"] = {
398188,
},
["Stimme des Meisters"] = {
398193,
},
["Jeb"] = {
398194,
398195,
},
["[DNT] Move sand"] = {
398201,
},
["Teleport arrive visual [DNT]"] = {
398202,
},
["Invisibility aura - cosmetic [DNT]"] = {
398203,
407029,
410893,
448307,
450165,
1256760,
},
["[DNT] Void Hover"] = {
398207,
},
["[DNT] Whelp - Black"] = {
398210,
},
["[DNT] Whelp Energy Power Bar"] = {
398214,
},
["Summon Convo NPC [DNT]"] = {
398215,
398272,
448295,
470832,
470837,
1282603,
},
["Windreiter rufen"] = {
398217,
},
["[DNT] Whelp Energy Cache"] = {
398218,
},
["[DNT] Whelp Energy Charging"] = {
398219,
},
["[DNT] Fire One Ability One"] = {
398220,
},
["[DNT] Whelp Energy Ground Recharge"] = {
398221,
},
["[DNT] Whelp Daycare - Whelp Racing - Black - Launch (OJF)"] = {
398222,
},
["[DNT] Hide Crafting Equipment"] = {
398224,
398242,
},
["Teleport out visual [DNT]"] = {
398226,
},
["[DNT] Discovered"] = {
398227,
398229,
398550,
},
["Windreiter reiten"] = {
398230,
},
["Spielzeug platzieren 01 T2"] = {
398231,
},
["Spielzeug platzieren 01 T3"] = {
398232,
},
["[DNT] Hide Gathering Equipment"] = {
398237,
398243,
},
["[DNT] Hide Fishing Equipment"] = {
398239,
398244,
},
["[DNT] Summon Kids' Wind Rider"] = {
398240,
},
["Spielzeug platzieren 03 T1"] = {
398245,
},
["Spielzeug platzieren 02 T1"] = {
398246,
},
["[DNT] Fae Sign R Discovered"] = {
398247,
},
["Spielzeug platzieren 02 T2"] = {
398248,
},
["Spielzeug platzieren 02 T3"] = {
398249,
},
["Verteidiger der Winterpelze"] = {
398252,
},
["Rasendes Schmettern des Winterpelzverteidigers"] = {
398254,
},
["Handwerk"] = {
398268,
},
["[DNT] Remove Inert"] = {
398269,
},
["In Richtung des nächsten Spielzeugs blicken"] = {
398270,
},
["Hieb des Winterpelzverteidigers"] = {
398271,
},
["Vorherrschaft des Winters"] = {
398319,
},
["[DNT] Travard Channel Silver Scale"] = {
398277,
},
["[DNT] Koranos Channel Silver Scale"] = {
398278,
},
["[DNT] Cancel Wind Rider Aura"] = {
398279,
},
["Windwärtsschritte"] = {
398283,
},
["Furbolg Option 1 [DNT]"] = {
398286,
398904,
},
["Furbolg Option 2 [DNT]"] = {
398287,
398907,
},
["Furbolg Option 3 [DNT]"] = {
398288,
398908,
},
["Furbolg Option 4 [DNT]"] = {
398289,
398910,
},
["[DNT] Ping Yzinia"] = {
398291,
},
["Segen der Winterpelze"] = {
398293,
410507,
},
["Furbolg Max Rep RP Event [DNT]"] = {
398305,
},
["[DNT] Drakefire Influence"] = {
398307,
},
["Tobender Windlord"] = {
398310,
398312,
398313,
},
["Furbolg Language 1st Pass Info Dump [DNT]"] = {
398314,
398315,
398316,
},
["[DNT] Kill Credit + Create Item"] = {
398318,
},
["[DNT] To Tomb of Tyr"] = {
398330,
},
["Expeditionszelt der Drachenschuppenexpedition aufbauen"] = {
398332,
398333,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["Bestochen!"] = {
398343,
},
["Focusing Aura [DNT]"] = {
398348,
},
["Versteinernder Biss"] = {
398373,
},
["[DNT] Drakefire Control"] = {
398381,
},
["Gehörnter Sturmangriff"] = {
398394,
398553,
},
["Ride Wind of the Isles Kill Credit Giver [DNT]"] = {
398402,
},
["[DNT]Shatter Soul"] = {
398433,
398442,
},
["Arkane Schritte"] = {
398446,
431517,
},
["[DNT] Amulet RP Kill Credit"] = {
398454,
},
["Alex and Kal Arrive (DNT)"] = {
398455,
},
["Geröllausstoß"] = {
398464,
398465,
398467,
},
["[DNT] Clear Raszageth Auras on Players"] = {
398466,
},
["Departing (DNT)"] = {
398472,
},
["Laterne tragen"] = {
398476,
408660,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["Überwältigende Präsenz"] = {
398486,
398511,
398518,
},
["Felsnadel"] = {
398497,
456851,
1246773,
},
["Spitzer Zahn"] = {
398501,
449941,
},
["[DNT] Aura 1/2"] = {
398506,
},
["[DNT] Summon Rusziona"] = {
398510,
},
["[DNT] Summon Lasztak"] = {
398513,
398514,
},
["Teleport zu den Azurarchiven"] = {
398517,
399738,
399773,
407248,
407311,
410950,
},
["[DNT] Aura 2/3"] = {
398519,
},
["Animierter Staub"] = {
398523,
},
["[DNT] Kill Credit: Bluebill Waddler"] = {
398524,
398525,
},
["[DNT] Aura 3/FIN"] = {
398529,
},
["Zerquetschungsaura"] = {
398548,
},
["[DNT] Ping Birds G02"] = {
398549,
400547,
},
["Sent Event [DNT]"] = {
398663,
},
["Gabe des Donnergrats"] = {
398555,
},
["[DNT] Conversation 1"] = {
398556,
},
["Cosmetic - Alpha State 1% (SMART)"] = {
398557,
},
["Dummy Aura [DNT]"] = {
398561,
406942,
422267,
433392,
1217889,
1232520,
1232663,
1236304,
1236305,
1307678,
},
["Remove Dummy Aura [DNT]"] = {
398562,
},
["Angreifender Elementar"] = {
398563,
398566,
398571,
398587,
},
["Weltuntergangsmaschine werfen"] = {
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["Portal zum Kristallsangwald"] = {
398588,
},
["Schildkröte tragen"] = {
398597,
},
["Abort Conversation [DNT]"] = {
398600,
399051,
400582,
403725,
406146,
422483,
422497,
423894,
424494,
438289,
452573,
454464,
467500,
468222,
469024,
469158,
474459,
1213651,
1213956,
1216900,
1219107,
1269178,
1269345,
1270107,
1300465,
1300472,
},
["[DNT] Sprout Trees"] = {
398601,
},
["[DNT] Trees Planted"] = {
398602,
},
["Complete Zone 01 Choice (DNT)"] = {
398605,
},
["Schattenflammenschlacke"] = {
398611,
398613,
398614,
398797,
},
["[DNT] Spirit of Thunder Ridge Eye Visual"] = {
398615,
},
["[DNT] Raszageth Berserk Timer"] = {
398616,
},
["Stasis aufheben"] = {
398619,
398621,
398622,
399716,
},
["FX Testing - Enchant Visual - Sarah King [DNT]"] = {
398623,
},
["[DNT] Generic Wildlife Trigger"] = {
398624,
},
["[DNT] Generic Wildlife Area Trigger"] = {
398626,
},
["Erschrocken!"] = {
398627,
},
["Luftkanalisierung"] = {
398628,
398748,
},
["Mod Phase Shift [DNT]"] = {
398633,
443801,
1302318,
},
["Gekonnter Explosivschuss"] = {
1217929,
},
["[DnT] destroy amulet"] = {
398638,
},
["[DNT] Spawn Onyxia Visual"] = {
398641,
},
["Buch erschaffen"] = {
398645,
},
["Signet einsammeln"] = {
398661,
},
["[DND] Frozen Imbued Vision"] = {
398675,
},
["Rescue Research [DNT]"] = {
398680,
},
["ImmunePC"] = {
398697,
},
["[DNT] Ball Lightning"] = {
398701,
},
["[DNT] Encounter - Despawn unit if the summoner leaves combat (alive)"] = {
398702,
},
["Kampfeshungrige Waffen"] = {
398704,
},
["Kampfeshungrige Waffe"] = {
398705,
},
["Bogengerät"] = {
398774,
},
["Uralte Balliste"] = {
398717,
},
["Heilsames Gebräu"] = {
398719,
398720,
},
["[DNT] Client Scene: Ambush SAM"] = {
398723,
},
["[DNT] Placeholder Broadcast: Finale"] = {
398724,
},
["[DNT] Give Kill Credit - Air"] = {
398725,
},
["[DNT] Give Kill Credit - Earth"] = {
398726,
},
["[DNT] Give Kill Credit - Fire"] = {
398727,
},
["[DNT] Give Kill Credit - Water"] = {
398728,
},
["[DNT] Summon Near Spike L"] = {
398731,
},
["[DNT] Summon Near Spike R"] = {
398732,
},
["[DNT] Summon Far Spike L"] = {
398743,
},
["[DNT] Summon Far Spike R"] = {
398744,
},
["Bei Interaktion Spielzeug 01 T1"] = {
398745,
},
["Ehre der Löwenwache"] = {
398746,
398747,
},
["[DNT] Spotlight"] = {
398752,
1297888,
1297889,
1297890,
1318364,
1318365,
1318366,
1318445,
1318446,
1318447,
1318566,
1318567,
1318568,
1318579,
1318580,
1318581,
1323051,
1326881,
1326882,
1326883,
},
["onInteract Toy 01 T2"] = {
398761,
},
["onInteract Toy 01 T3"] = {
398762,
},
["onInteract Toy 02 T1"] = {
398764,
},
["onInteract Toy 02 T2"] = {
398765,
},
["onInteract Toy 02 T3"] = {
398767,
},
["Lagerfeuer bauen"] = {
398770,
},
["Untersuchungsziel anpingen"] = {
398775,
},
["Push Actionset [DNT]"] = {
398778,
},
["Dragonspawn Glasses [DNT]"] = {
398781,
},
["Cancel All Drakefire Influence (DNT)"] = {
398783,
},
["Champion der Orcs"] = {
398785,
},
["[DNT] Inside Northshire Abbey"] = {
398802,
},
["Malerisches Antlitz"] = {
398819,
},
["Boss Is Active [DNT]"] = {
398820,
},
["Boss Is Inactive [DNT]"] = {
398821,
},
["Untersuchungsziel anpingen, Test"] = {
398823,
},
["[DNT] Karranisha Kill Credit"] = {
398824,
},
["[DNT] Raszageth Safe Fall"] = {
398825,
},
["Ente werfen"] = {
398827,
},
["[DNT] Beast Tracks Visual"] = {
398828,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Water"] = {
398831,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Air"] = {
398832,
},
["[DNT] Duck Toss"] = {
398833,
},
["Toys All Over [DNT]"] = {
398835,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Fire"] = {
398836,
},
["[DNT] Terrified Peon Kill Credit"] = {
398837,
},
["[DNT] Forbidden Reach Level Up Finished - Wrapper"] = {
398839,
},
["Bratentenschmaus herstellen"] = {
398840,
398841,
},
["[DNT] Injured Youth Kill Credit"] = {
398844,
},
["[DNT] Ping Rusziona"] = {
398846,
398847,
},
["Traurige Überraschung"] = {
398848,
},
["[DNT] Bag of Cactus Apples Visual"] = {
398850,
},
["Elementarerfüllt"] = {
398852,
},
["[DNT] Beast Tracks Kill Credit"] = {
398853,
},
["[DNT] Send Event <Points> On Removed"] = {
398855,
},
["Axe Acquired [DNT]"] = {
398859,
},
["[Raszageth Debug] Titanengefängnisse um 1% entladen"] = {
398863,
},
["Beschwören: Protodrache"] = {
398864,
398865,
399002,
399003,
399011,
399012,
399026,
399027,
},
["[DNT] Summon Zalethgos"] = {
398867,
},
["[DNT] Push Loot - Water Storm Essence"] = {
398877,
},
["[DNT] Push Loot - Fire Storm Essence"] = {
398878,
},
["[DNT] Push Loot - Air Storm Essence"] = {
398879,
},
["[DNT] Push Loot - Earth Storm Essence"] = {
398880,
},
["Necklace Acquired [DNT]"] = {
398881,
438568,
},
["Finden"] = {
398884,
398914,
398922,
399036,
399037,
399039,
400111,
400112,
400113,
400200,
400201,
400203,
400207,
400208,
400209,
},
["Beschwörung abbrechen: Protodrache"] = {
398885,
},
["Dignified Masquerade [DNT]"] = {
398886,
398905,
398913,
},
["[DNT] Start Conditioned Event - Wave 1"] = {
398888,
},
["Headdress Acquired [DNT]"] = {
398889,
},
["[DNT] Start Conditioned Event - Wave 2"] = {
398890,
},
["[DNT] Start Conditioned Event - Wave 3"] = {
398893,
},
["Portal zur Verbotenen Insel"] = {
398894,
1258181,
},
["[DNT] Dragonwhelp Wear Sunglasses"] = {
398896,
},
["[DNT] Dragonwhelp Wear Glasses 3"] = {
398898,
},
["[DNT] Dragonwhelp Wear Glasses 4"] = {
398899,
},
["Zusätzlicher Stoß"] = {
398900,
398959,
},
["[DNT] Kill Credit: Try on Glasses"] = {
398903,
},
["Erste Münze erhalten"] = {
398906,
},
["Strassbesetzte Sonnenbrille tragen"] = {
398909,
},
["Magmasprenger"] = {
398912,
398915,
410555,
},
["Blutbemalung"] = {
398917,
},
["[DNT] Blood Pool Visual"] = {
398918,
},
["Der Zerstörung von Theramore zusehen"] = {
398925,
},
["Dunkelblaue Sonnenbrille tragen"] = {
398927,
},
["Bezaubernde Brille tragen"] = {
398928,
},
["[DNT] Timing Aura"] = {
398929,
398935,
},
["Astralkäfig"] = {
398930,
},
["Arkane Schöpfung"] = {
398931,
},
["Hover Disk (DNT)"] = {
398937,
},
["Channel: Arcane to Target [DNT]"] = {
398942,
399016,
399718,
},
["Fyrakks Zorn"] = {
398943,
},
["[DNT] Condition Check"] = {
398960,
417299,
},
["[DNT] Wallclimb"] = {
398964,
406218,
406261,
},
["[DNT] Summon Zhusadormu"] = {
398966,
},
["[DNT] Vault"] = {
398968,
409234,
},
["Arkane Bindungen"] = {
398970,
1255224,
},
["[DNT] Summon Lt. 1"] = {
398971,
},
["[DNT] Summon Lt. 2"] = {
398973,
},
["[DNT] Summon Lt. 3"] = {
398974,
},
["Barrier (DNT)"] = {
398982,
},
["Initiate Spec Traits On Spec Swap [DNT]"] = {
398986,
},
["[DNT] Summon Posidriss"] = {
398992,
},
["[DNT] Summon Belastrasza"] = {
398994,
},
["[DNT] Cancel Chomp"] = {
398996,
},
["Cosmetic Aura: Book Creature [DNT]"] = {
398999,
},
["[DNT] Ducky"] = {
399005,
},
["[DNT] Cushion"] = {
399006,
407325,
},
["Teleport zum Verhüllten Ossuarium"] = {
399008,
},
["Phasen und Zonenauras aktualisieren"] = {
399009,
},
["Phase aktualisieren - 10s Verzögerung"] = {
399010,
},
["Nagaritual"] = {
399018,
},
["Zusätzliches Netz - Flussmündung"] = {
399019,
},
["Zusätzliches Netz - Grimmhauers Angelloch"] = {
399020,
},
["Zusätzliches Netz - Tyrhold"] = {
399021,
},
["Zusätzliches Netz - Sengender Stieg"] = {
399022,
},
["Schattenzunder"] = {
399031,
},
["Durchdringungslager: Glutwind"] = {
399032,
},
["Kokoskrabbencurry"] = {
399034,
},
["Scharfes gebratenes Talbuksteak"] = {
399035,
},
["Gegrillter Südstromlachs"] = {
399038,
},
["Festmahl für die Ahnen"] = {
399040,
},
["Remove Aura-Learn Special Recipes - Cooking Orc Heritage"] = {
399043,
},
["Begleiterspielzeug - Apportierball - Hat Gummifisch"] = {
399048,
},
["Begleiterspielzeug - Apportierball - Aktionsauslöser ändern"] = {
399049,
},
["In Fishing Hole: Dragonskull Island [DNT]"] = {
399058,
},
["Loc 6 Net 1 Controller Aura [DNT]"] = {
399060,
},
["Krabbe schnappen"] = {
399066,
436972,
436982,
},
["[DNT] Totem Visual"] = {
399070,
},
["Darting Sting Protection (DNT)"] = {
399072,
},
["[DNT] Warm Dragonfruit Pie"] = {
399074,
399075,
},
["[DNT] Lava Orb Visual"] = {
399078,
408449,
},
["Panzerbruch"] = {
399079,
399080,
},
["[DNT] Catch Fish"] = {
399227,
},
["[DNT] Summon Blue  Dracthyr"] = {
399757,
},
["[DNT] Cosmetic Elemental Binding Water Chain Restraint - Rebel Dragonkin"] = {
399231,
},
["Place Toy 03 T2"] = {
399233,
},
["Place Toy 03 T3"] = {
399234,
},
["onInteract Toy 03 T1"] = {
399237,
},
["onInteract Toy 03 T2"] = {
399238,
},
["onInteract Toy 03 T3"] = {
399239,
},
["Cosmetic Aura: Subdued Book Creature [DNT]"] = {
399243,
},
["[DNT] Get Token"] = {
399244,
399302,
399307,
399313,
},
["[DNT] Summon Lt. 4"] = {
399245,
},
["Place Toy 04 T1"] = {
399246,
},
["Place Toy 04 T2"] = {
399248,
},
["Place Toy 04 T3"] = {
399249,
},
["Place Toy 05 T1"] = {
399250,
},
["Place Toy 05 T2"] = {
399251,
},
["Place Toy 05 T3"] = {
399252,
},
["Place Toy 06 T1"] = {
399253,
},
["Place Toy 06 T2"] = {
399254,
},
["Place Toy 06 T3"] = {
399255,
},
["[DNT] Potion Heal Impact"] = {
399256,
},
["Place Toy 07 T1"] = {
399257,
},
["Place Toy 07 T2"] = {
399258,
},
["Place Toy 07 T3"] = {
399259,
},
["[DNT] Summon Lt. 5"] = {
399271,
},
["[DNT] Transition to Feast"] = {
399272,
},
["[DNT] Transition to Feast 2"] = {
399274,
},
["onInteract Toy 04 T1"] = {
399275,
},
["onInteract Toy 04 T2"] = {
399276,
},
["onInteract Toy 04 T3"] = {
399277,
},
["onInteract Toy 05 T1"] = {
399278,
},
["onInteract Toy 05 T2"] = {
399279,
},
["onInteract Toy 05 T3"] = {
399281,
},
["onInteract Toy 06 T1"] = {
399282,
},
["onInteract Toy 06 T2"] = {
399283,
},
["onInteract Toy 06 T3"] = {
399284,
},
["onInteract Toy 07 T1"] = {
399285,
},
["onInteract Toy 07 T2"] = {
399286,
},
["onInteract Toy 07 T3"] = {
399287,
},
["Geruchsspur 1"] = {
399288,
},
["[DNT] Cleansed Refti"] = {
399290,
},
["Wahrheitshüter"] = {
1268904,
},
["Scent Trail 1 area trigger"] = {
399297,
},
["[DNT] Conversation - Saurfang Message - Durak"] = {
399298,
},
["Heilersignal"] = {
399320,
399784,
404990,
},
["Hotspot Visual 1"] = {
399301,
},
["[DNT] Conversation - Saurfang Message - Thrall"] = {
399303,
},
["[DNT] Conversation - Saurfang Message - Eitrigg"] = {
399305,
},
["[DNT] Get Treasure"] = {
399309,
},
["[DNT] Pick Fight Ping"] = {
399315,
},
["[DNT] Remove Guest of Honor & Booterang"] = {
399317,
},
["Dracthyrheiler"] = {
399321,
399789,
},
["Create Mushroom Sample [DNT]"] = {
399323,
},
["Capture Aura [DNT]"] = {
399326,
},
["Pollenpotenzial!"] = {
399327,
},
["Pollen Aura [DNT]"] = {
399328,
},
["Cancel Phase [DNT]"] = {
399329,
},
["Complete Zone 02 Choice (DNT)"] = {
399330,
},
["Complete Zone 03 Choice (DNT)"] = {
399331,
},
["Complete Zone 04 Choice (DNT)"] = {
399332,
},
["Complete Zone 05 Choice (DNT)"] = {
399333,
},
["Pollen Ping [DNT]"] = {
399334,
},
["Schmetterkombination"] = {
399335,
399336,
399343,
},
["Etwas Stinkendes"] = {
399337,
},
["Grabt!"] = {
399339,
},
["Heimtückische Einsicht"] = {
399342,
},
["Maintain Summon - Kalecgos [DNT]"] = {
399345,
399350,
399490,
},
["Schneckenlasso"] = {
399347,
},
["[DNT]Summon Slime Object"] = {
399348,
},
["[DNT] To Tyrhold"] = {
399351,
},
["Explosive Fischsuppe"] = {
399489,
},
["Saza Option 1 [DNT]"] = {
399492,
},
["[DNT] Get Keg"] = {
399493,
},
["[DNT] Delete Items"] = {
399495,
},
["[DNT] Complete Clan Tracking Quest"] = {
399498,
},
["Wasserwurf"] = {
399513,
399682,
399683,
399686,
399698,
399703,
},
["Quest Backup"] = {
399651,
},
["[DNT] Mid-quest Clan Removal"] = {
399652,
},
["Alles voller Farbe!"] = {
399654,
},
["Körperliche Schockwelle"] = {
399655,
},
["Deftige Grollhufrippchen"] = {
399657,
},
["Consume Pollen [DNT]"] = {
399659,
},
["Gegrilltes Talbuksteak"] = {
399661,
},
["Bee Pollen Accept Aura [DNT]"] = {
399665,
},
["Oasenflusskrebsschwänze"] = {
399667,
},
["Chimaerokkoteletts mit Käse"] = {
399669,
},
["Ebenenschreiterkeulen"] = {
399670,
},
["Gerösteter Eber"] = {
399671,
},
["Morqutgleiter"] = {
399675,
},
["Abgefülltes Magma"] = {
399687,
399688,
},
["[DNT]Slime Trail"] = {
399694,
},
["Fischfutter werfen"] = {
399700,
},
["Olie werden"] = {
399696,
},
["Piekfeines malerisches Antlitz"] = {
399705,
},
["[DNT] Conversation - Q0 Accept"] = {
399706,
},
["Abstimmung der Zauberverschworenen"] = {
399707,
},
["Arkaner Mahlstrom"] = {
399719,
},
["Fehlgeschlagene Elementarbindung"] = {
399720,
},
["[DNT] Summon Healing Wing"] = {
399727,
399728,
},
["Tradition des Löwen"] = {
399752,
},
["Tradition Draenors"] = {
399753,
},
["Timeline Scene  (DNT)"] = {
399733,
399751,
399775,
400046,
403847,
},
["Event if LQ07 Q01/02 Both Accepted [DNT]"] = {
399736,
},
["Teleport in die Archive"] = {
399740,
},
["[DNT] Summon Tank Wing"] = {
399741,
399742,
},
["(DNT) Rolie Molie Olie: Override Spells"] = {
399747,
},
["[DNT] Summon Red Dracthyr"] = {
399754,
399755,
},
["[DNT] Summon Blue Dracthyr"] = {
399756,
},
["Begleitet von Alexstrasza."] = {
399760,
},
["Schneckensprung!"] = {
399761,
},
["Zurückgehalten"] = {
399763,
1297785,
},
["Vulkanblüte"] = {
399765,
},
["Get Brew Ingredients Herbs [DNT]"] = {
399766,
},
["Get Brew Ingredients Lichen [DNT]"] = {
399767,
},
["Get Brew Ingredients Meat [DNT]"] = {
399768,
},
["[DNT] Fire Enchant Visual"] = {
399769,
},
["Schneckenpfütze beschwören"] = {
399771,
},
["Schleimpfütze beschwören"] = {
399772,
399776,
},
["Irritiert"] = {
399777,
441848,
442034,
},
["Event if LQ07 Q01/02 Both Completed [DNT]"] = {
399778,
},
["[DNT] Boss Channel Knockback"] = {
399788,
},
["Portal Capture [DNT]"] = {
399934,
401332,
401333,
401334,
401682,
401686,
401694,
},
["Ride Vehicle - Break on Combat"] = {
399939,
},
["[DNT] Ping All Summons"] = {
399945,
},
["Interact Alpha [DNT]"] = {
399946,
},
["Totemflammen"] = {
399947,
},
["Captured Event [DNT]"] = {
399952,
},
["flag credits [dnt]"] = {
399964,
},
["Fischkorb"] = {
399970,
400013,
410942,
},
["[DNT] First Rebel Conversation"] = {
399971,
},
["[DNT] Second Rebel Conversation"] = {
399972,
},
["[DNT] Third Rebel Conversation"] = {
399973,
},
["[DNT] Fourth Rebel Conversation"] = {
399974,
},
["[DNT] Fifth Rebel Conversation"] = {
399975,
},
["[DNT] Vehicle tells Climber to Abandon"] = {
399982,
},
["Flammenruferritual"] = {
399987,
},
["Summon Slime Game Object (DNT)"] = {
399988,
},
["[DNT] Complete Clean-up"] = {
399993,
},
["Von Fisch betäubt"] = {
400007,
},
["Ursol's Wisdom [DNT]"] = {
400008,
},
["Schneller graben"] = {
400020,
},
["Tiefer graben"] = {
400025,
},
["Senegos Goodbye (DNT)"] = {
400047,
},
["Winterbräukostprobe"] = {
400049,
},
["Bee Aggro Ping [DNT]"] = {
400051,
439529,
},
["Schleier des Stolzes"] = {
400053,
},
["Kosmische Schnelligkeit"] = {
400059,
},
["Federkiele sammeln"] = {
400061,
},
["Channel: Arcane to Target AoE [DNT]"] = {
400064,
},
["[DNT] Skull Cosmetic Aura"] = {
400072,
},
["Wütende Klingen"] = {
400073,
400206,
},
["[DNT] Ping Whelp"] = {
400074,
},
["[DNT] Kill Credit: Habitat pieces"] = {
400075,
400309,
},
["[DNT] Hozen Pirate Cosmetic Aura"] = {
400076,
},
["Diplomatisches Ergebnis"] = {
400087,
},
["(DNT) Rolie Molie Olie: Cancel Everything"] = {
400088,
},
["Shaohaos Lektionen"] = {
400089,
},
["Lektion des Zweifels"] = {
400097,
},
["Bereich von Geruchsspur 1 füllen"] = {
400098,
},
["Lektion der Verzweiflung"] = {
400100,
400116,
400117,
},
["Lektion der Angst"] = {
400103,
},
["Lektion des Zorns"] = {
400106,
},
["Diplomatie erfolgreich: Möglicher Frieden"] = {
400107,
},
["Diplomatie scheitert: Kampf bis zum bitteren Ende"] = {
400108,
},
["[DNT] Emote - Meditate Mists"] = {
400109,
},
["Für die Schwarmlosen"] = {
400110,
},
["Teleport to Theramore and kill credit [DNT]"] = {
400114,
},
["Elementarer Wutanfall"] = {
400120,
},
["Wut der Schnecken!"] = {
400121,
},
["10.0.5 - Generic - Storm - Weapon Enchant - High"] = {
400122,
},
["[DNT] Silverpine"] = {
400123,
},
["Waldwanderung"] = {
400129,
},
["Myrrit absetzen"] = {
400130,
},
["Schnüffeln"] = {
400131,
411068,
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
["Myrrit tragen"] = {
400133,
},
["Flügelschredder"] = {
400135,
400138,
400144,
400159,
400161,
},
["[DNT] Storm Clickable Medium - Water"] = {
400136,
},
["Niffenfreund"] = {
400137,
},
["[DNT] Cleanup Action: Despawn Clones"] = {
400147,
},
["[DNT] Storm Clickable Medium - Fire"] = {
400148,
},
["[DNT] Storm Clickable Medium - Earth"] = {
400149,
},
["[DNT] Storm Clickable Medium - Air"] = {
400150,
},
["[DNT] Dig - Activate Objects"] = {
400156,
},
["Wildes Plündern"] = {
400157,
400162,
400164,
400172,
400173,
400230,
400234,
400436,
400940,
400942,
400945,
},
["Give Rep [DNT]"] = {
400166,
},
["[DNT] Summon Treasure Chest (LQM)"] = {
400168,
},
["[DNT] Collect Debris Kill Credit"] = {
400175,
},
["[DNT] Place Niffen"] = {
400176,
},
["[DNT] Follow - Summon"] = {
400182,
},
["Mit Rupert umherstreifen"] = {
400189,
400302,
},
["[DNT] Push Keys"] = {
400195,
},
["[DNT] Drop Totem"] = {
400199,
},
["Überwältigender Abschluss"] = {
400205,
},
["Ursoc's Strength [DNT]"] = {
400217,
},
["Eiserne Dornen"] = {
400222,
400223,
},
["Any Artifact Collected [DNT]"] = {
400229,
},
["Create Orb Artifact [DNT]"] = {
400235,
},
["[DNT] Ebyssian Guardian"] = {
400236,
400238,
400503,
400504,
400780,
400782,
400907,
400910,
400988,
400989,
401036,
401037,
401062,
401063,
},
["Create Titan Artifact [DNT]"] = {
400237,
},
["Mit Rupert wieder umherstreifen"] = {
400242,
401251,
409023,
409079,
409080,
409081,
},
["Plätten"] = {
400254,
},
["ClearAllDebuffs"] = {
400259,
},
["Drakonisches Unterdrückungspulver"] = {
400336,
},
["Frost Channel with small blue fireballs [DNT]"] = {
400285,
},
["Dozentaurs unendliche Weisheit"] = {
400287,
},
["Zeit für Prügel"] = {
400289,
},
["Wasserschlange einsammeln"] = {
400293,
},
["[DNT] Collect Watersnake"] = {
400294,
},
["Mod Speed Flight Bonus - Increase [DNT]"] = {
400297,
},
["A Room without a View [DNT]"] = {
400298,
},
["Knochenbumerang"] = {
400300,
400348,
400349,
400350,
400354,
403173,
403174,
403175,
403176,
403177,
403178,
},
["Mit Rupert umherstreifen: Ankunft"] = {
400304,
},
["Sprache: Furbolg"] = {
400307,
},
["Sicht des Drachentöters"] = {
400308,
408167,
408173,
},
["RP Party Timeline Scene [DNT]"] = {
400311,
417311,
},
["Kristallstimmgabel"] = {
400312,
},
["Beutel funkelnder Gewürze"] = {
400319,
},
["Verstärkter Schwingungsstein"] = {
400323,
},
["Scheue quakende Krabbe"] = {
400325,
},
["Leuchtendes Kristalllesezeichen"] = {
400327,
},
["Verstärktes makelloses Leder"] = {
400328,
},
["Orcisches Gebräu"] = {
400329,
},
["Erweckte Lawine"] = {
400330,
400333,
400342,
},
["Stachelfallen"] = {
400334,
400335,
400344,
},
["[DNT] Djaradin Elder Energy Controller"] = {
400341,
},
["10.1 Ch.2 - Kill Credit Conversation - opening conversation"] = {
400343,
},
["Eigenschaftenbaum öffnen"] = {
400345,
400346,
400365,
400366,
},
["Eigenschaftenkonfiguration erstellen"] = {
400347,
413203,
413218,
467301,
1213236,
1224708,
1248638,
1248719,
1248722,
1298481,
},
["Inaktiver Lebensblütensamen"] = {
400351,
},
["Teleport to Winterspring and kill credit [DNT]"] = {
400352,
},
["Arkane Bannrune"] = {
400353,
},
["Schwelenden Hund beschwören"] = {
400356,
432691,
},
["Uralter zeremonieller Dreizack"] = {
400357,
},
["Knochenschmettern"] = {
400358,
400362,
400371,
},
["Gnomischer Sprachkasten"] = {
400359,
},
["Despawn Stormlings"] = {
400361,
},
["Amalgamiertes Kraftband"] = {
400364,
},
["Schneeballtest"] = {
400369,
},
["Schutz des Steins"] = {
400372,
400373,
400374,
400375,
400376,
400378,
400443,
},
["Schutz des Sturms"] = {
400380,
},
["Positionsversetzer"] = {
400383,
400384,
400419,
400425,
400434,
},
["Bekämpft mich!"] = {
400385,
426561,
},
["Rasiermesserscharfer Tierknochen"] = {
400388,
},
["[DNT] Raszageth - Corpse Transfer to Earth Platform"] = {
400389,
},
["Traditioneller Morqutdrachen"] = {
400391,
},
["Voraxians Bollwerk"] = {
400396,
},
["[DNT] Shaw Vanessa Stay awhile"] = {
400404,
},
["[DNT] Chat Bubble"] = {
400406,
435993,
435995,
443188,
470449,
1225777,
},
["Verwüstungseruption"] = {
400411,
},
["[DNT] Ping Vanessa"] = {
400408,
},
["[DNT] Shaw Vanessa Stay awhile START PING"] = {
400410,
400412,
400415,
},
["[DNT] Surigosa - Visage Transform"] = {
400414,
},
["Voraxians wachsames Auge"] = {
400416,
400423,
405024,
},
["[DNT] Wallclimb VFX"] = {
400418,
},
["[DNT] Growth Area"] = {
400421,
},
["Positionsversetzung"] = {
400424,
408285,
},
["Höllenstrahl"] = {
400430,
400431,
402547,
},
["Drachenreiterrennen"] = {
400433,
},
["Wild Scavenging Aura [DNT]"] = {
400437,
},
["Wasserwaffe"] = {
400438,
},
["Experimentelles Portal"] = {
400448,
400451,
},
["[DNT] Call Climbers Center"] = {
400452,
409325,
},
["Schneeballtransportmitteltest"] = {
400457,
400458,
},
["Jähzorn der Winde"] = {
400460,
},
["Titanischer Jähzorn"] = {
400462,
},
["Zuschauen beenden"] = {
400464,
},
["Gegenstandsgürtelverzauberung: Ellbogenfreiheit"] = {
400465,
},
["Scharfe Suppenbombe"] = {
400466,
},
["Durak beschwören"] = {
400469,
400470,
},
["[DNT] Out of Bounds"] = {
400471,
1279405,
1282447,
1286574,
},
["Taktisches Nachladen"] = {
400472,
473522,
1301406,
},
["Elemental Empowerment [DNT]"] = {
400479,
},
["Steinzerschmetterndes Spalten"] = {
400481,
400482,
},
["[NYI] Start With Gold"] = {
400485,
},
["Geschmolzener Ofen"] = {
462950,
462971,
},
["Ruf des Drachentöters"] = {
400492,
},
["Gleiter reiten"] = {
400494,
400496,
},
["[DNT] Ride Taxi Drake"] = {
400495,
},
["[DNT] Sabellian Guardian"] = {
400505,
400506,
400779,
400781,
400909,
400912,
401038,
401040,
},
["[DNT] Windburst Missiles"] = {
400507,
400508,
400509,
400510,
},
["Wither Will"] = {
400511,
},
["Unglaubliche Hitze"] = {
400512,
400514,
404372,
},
["Maintain Summon - Sindragosa [DNT]"] = {
400520,
400521,
400522,
},
["Schreiten der Winde"] = {
400523,
},
["Kartenüberschreibung"] = {
400526,
400527,
},
["Spitzenreiter bei Siegen"] = {
400530,
},
["Fluss des Waldes"] = {
470581,
},
["[DNT] Ping Birds G03"] = {
400532,
400548,
},
["Wilde Synthese"] = {
400533,
422381,
},
["[DNT] Cutscene"] = {
400535,
467533,
467535,
},
["[DNT] Play Movie"] = {
400536,
427377,
1243091,
},
["Reinigender Trank"] = {
400538,
},
["[DNT] Ping Birds G01"] = {
400546,
427902,
},
["Drachenrüstung"] = {
400549,
},
["Expeditionsnotizen der Splitterflammen"] = {
400550,
},
["Summon Vile Spirits Visual Periodic [DNT]"] = {
400556,
},
["Permanent Feign Death ( Small Dark Blood Pool, no anim)"] = {
400557,
442423,
442425,
442426,
},
["Eon Dummy [DNT]"] = {
400564,
},
["Selbstwurzelung mit Verzögerung"] = {
400566,
410982,
},
["Event Trigger [DNT]"] = {
400570,
},
["Incense Burner Interacted [DNT]"] = {
400581,
},
["Ritual VFX [DNT]"] = {
400590,
},
["[DNT] Elemental Summons in Area Trigger"] = {
400591,
},
["[DNT] Sawing"] = {
400595,
},
["[DNT] Map Marker"] = {
400596,
},
["[DNT] Teleport Race 001"] = {
400599,
},
["[DNT] Teleport Race 002"] = {
400600,
},
["[DNT] Teleport Race 003"] = {
400601,
},
["[DNT] Teleport Race 004"] = {
400602,
},
["[DNT] Teleport Race 005"] = {
400604,
},
["Dragonwhelp Carry Cheese [DNT]"] = {
400617,
},
["[DNT]Room Center Area Trigger"] = {
400627,
},
["[DNT]Room Conduit 1 Area Trigger"] = {
400628,
},
["Geist des Ochsen"] = {
400629,
},
["Schwurstein anzapfen"] = {
410245,
},
["[DNT] Get Ingredients"] = {
400648,
},
["Spawn In Visual [DNT]"] = {
400652,
},
["Grant 375 Artisan's Consortium Rep (DNT)"] = {
400654,
},
["Grant 125 Artisan's Consortium Rep (DNT)"] = {
400658,
},
["Grant 250 Artisan's Consortium Rep (DNT)"] = {
400660,
},
["Grant 500 Artisan's Consortium Rep (DNT)"] = {
400661,
},
["Schiftung erschaffen"] = {
1270705,
},
["[DNT] Tied"] = {
400677,
},
["Regen der Verheerung"] = {
400685,
},
["[DNT]Missing Incense Ghost Aura"] = {
400694,
},
["Gepfefferter Kugelfisch"] = {
400695,
400701,
},
["Schattenentflammt"] = {
400697,
400753,
407867,
},
["[DNT] VanCleef's Elixir of Speed"] = {
400699,
},
["In Shaws Nähe in Westfall"] = {
400702,
},
["[DNT] Storm's Fury Event Completion"] = {
400704,
},
["[DNT] Mark of Wind"] = {
400706,
},
["[DNT] Mark of Lightning"] = {
400707,
},
["Schneewolke"] = {
400716,
},
["KI-Bedarf: Freunde angreifen"] = {
400717,
},
["(DNT) Teleport to Zaralek Cavern"] = {
400718,
},
["(DNT) Falling"] = {
400720,
},
["[DNT] Fire Orb + Rocks Spinning"] = {
400738,
},
["Schnecken einfangen"] = {
400739,
},
["[DNT]Cancel Snail Lasso Override Aura"] = {
400740,
},
["[DNT] WQ Suppression"] = {
400742,
},
["[DNT] Begin Blubberwall's Charge!"] = {
400749,
400754,
},
["Schuhsturm"] = {
400757,
404851,
404890,
404891,
404892,
404894,
},
["Schuhmerang aufheben"] = {
400759,
},
["[DNT] Send Blue Crystal"] = {
400760,
},
["KCtP: Skip Funeral [DNT]"] = {
400765,
},
["KCtP: Lighting Pyre 1 [DNT]"] = {
400766,
},
["KCtP: Speak to Baine [DNT]"] = {
400767,
},
["Belebte Reichtümer"] = {
400770,
400771,
400772,
},
["Unvergänglicher Schwur"] = {
400773,
},
["[DNT]Room Conduit 2 Area Trigger"] = {
400774,
},
["[DNT]Room Conduit 3 Area Trigger"] = {
400775,
},
["[DNT]Room Conduit 4 Area Trigger"] = {
400776,
},
["Präziser Arterienschnitt"] = {
400783,
},
["Keep Funeral Active [DNT]"] = {
400784,
1281585,
},
["Aberrus Eingang RP Gespräch Szene 1"] = {
400785,
},
["[DNT] Spawn Spirits Event"] = {
400786,
400787,
},
["[DNT] Conversation - Ancestor Spirits"] = {
400791,
},
["Erschienene Geister"] = {
400792,
},
["KI-Zauber: Kalecgos öffnet ein Portal"] = {
400794,
},
["Unvollendeter Steingolem"] = {
400797,
400798,
400799,
},
["Portal zur Zaralekhöhle"] = {
400802,
411122,
},
["Forsche Schritte"] = {
400804,
},
["Funeral Pyre Fire VFX [DNT]"] = {
400817,
},
["Entropische Störung"] = {
400818,
400819,
400824,
},
["[DNT] Summon Toxic Watersnakes"] = {
400821,
},
["Totemwurf"] = {
400823,
},
["Drachengestalt von Voraxian"] = {
400825,
},
["Kerne werfen"] = {
400826,
400827,
},
["KCtP: Lighting Pyre 2 [DNT]"] = {
400830,
},
["[DNT] Totem Activated"] = {
400831,
},
["Kosmetischer Wurf"] = {
400832,
},
["KCtP: Lighting Pyre 3 [DNT]"] = {
400833,
},
["KCtP: Lighting Pyre 4 [DNT]"] = {
400834,
},
["[DNT] Emberthal Scouts Kill Credit"] = {
400837,
},
["Flammenruferstrahl"] = {
400850,
},
["Full [DNT]"] = {
400851,
},
["Ebyssian helfen"] = {
400855,
400856,
400861,
},
["Bunny Cosmetic [DNT]"] = {
400862,
},
["Ebyssian Visual [DNT]"] = {
400863,
},
["Nebenquests"] = {
400865,
},
["Heftiges Niesen"] = {
400866,
400939,
400944,
400952,
},
["[NYI] Rerroller"] = {
400867,
},
["Gerätschaftenmeister"] = {
400868,
},
["[NYI] Resurrection Health Increase"] = {
400870,
},
["[DNT] Near Pringly"] = {
400871,
},
["Wasserschlangen freilassen"] = {
400872,
400873,
},
["[NYI] Potion Cooldown Reduction"] = {
400874,
},
["Azurschutz"] = {
400875,
},
["Brechender Biss"] = {
400877,
},
["[NYI] Offensive Spell Slot"] = {
400880,
},
["[NYI] Utility Spell Slot"] = {
400881,
},
["Aggressivität entflammen"] = {
400883,
400936,
},
["[DNT] Living Bomb"] = {
400888,
},
["Totems des Scharfsehers"] = {
400890,
},
["Kraftstrotzend"] = {
400893,
},
["Blase anheben"] = {
400895,
},
["Schwebende Blasen"] = {
400898,
},
["Verweilende Blase"] = {
400900,
447024,
},
["[DNT] Whelp Race Clean Up"] = {
400904,
},
["Ich kriege dich schon noch!"] = {
400911,
400914,
},
["[DNT] Return To Daycare"] = {
400917,
},
["Glückliche Einsicht"] = {
400919,
},
["Signet des Schatzjägers"] = {
400923,
},
["Blutrünstiger Gladiator"] = {
400924,
},
["Mechanischer Verstand"] = {
400925,
},
["Arsenalaufwertung"] = {
400927,
},
["Abklingender Schatten"] = {
400930,
},
["Strahlung entziehen"] = {
400937,
},
["Zackenschlitzen"] = {
400941,
},
["Aufspießende Greifkette"] = {
406558,
},
["[DNT] Titan Radiation"] = {
400967,
},
["Attack [DNT]"] = {
400973,
400983,
406769,
409172,
409189,
},
["Entzogene Energie"] = {
400985,
},
["Höllenstahlpanzerung"] = {
411919,
411922,
},
["Elementarprojektion beschwören"] = {
400987,
},
["Rennen beenden"] = {
400997,
1285882,
},
["Spear [DNT]"] = {
400998,
},
["[DNT] Whelp Race Complete"] = {
401000,
},
["Verzerrtes Geheimnis"] = {
401003,
},
["[DNT] Whelp Race Fireworks"] = {
401008,
},
["[DNT] World - Generic Camera Pan - With UI"] = {
401009,
},
["[DNT] Elemental Projection Visual Effects"] = {
401011,
},
["Welle 3"] = {
401016,
},
["Verhängnisvoller Stoß"] = {
401022,
401998,
406222,
410848,
412277,
},
["Changing Anims [DNT]"] = {
401023,
},
["Geheilte Bande"] = {
401026,
},
["Heilende Bande"] = {
401027,
},
["Baines Gerechtigkeit"] = {
401029,
413972,
},
["Help [DNT]"] = {
401031,
},
["Hastige Schüsse"] = {
401033,
1277571,
},
["Wundersame Erholung"] = {
401043,
440674,
459151,
},
["Feier!"] = {
401050,
},
["Fire Stalker Visual - Small [DNT]"] = {
401052,
414769,
},
["Teleport to Questgiver [DNT]"] = {
401053,
},
["Fire Stalker Visual - Medium [DNT]"] = {
401054,
414772,
},
["Fire Stalker Visual - Large [DNT]"] = {
401055,
},
["[DNT] Minor Energy Visual"] = {
401056,
},
["[DNT] Major Energy Visual"] = {
401057,
},
["Geringe Energie"] = {
401058,
},
["Erhebliche Energie"] = {
401059,
},
["Auge des Spähers"] = {
401060,
},
["Faustkämpfer"] = {
401061,
},
["Ping Guardian [DNT]"] = {
401070,
},
["Ebyssian Mana [DNT]"] = {
401073,
},
["Annäherungsalarm-o-Bot 3000"] = {
401075,
},
["Cancel Guardian [DNT]"] = {
401076,
1214071,
},
["Erkennung"] = {
401077,
1261946,
},
["Bedrohung erkannt"] = {
401078,
},
["Wasserwächter"] = {
401081,
401082,
401083,
},
["Steinzersetzer"] = {
401094,
401196,
},
["Schattenflammenvortex"] = {
401096,
},
["Finsteres Geflüster"] = {
402765,
403588,
410827,
},
["Sturmüberladung"] = {
1249380,
},
["Phönixansturm"] = {
401108,
407681,
},
["[DNT] Kat Test Spell"] = {
401111,
},
["[DNT] Progress Selector"] = {
401114,
401221,
},
["[DNT] Summon Murlocs"] = {
401115,
},
["Kill Credit: Major Pylon"] = {
401117,
},
["Schleimer beschwören"] = {
1275699,
},
["Lodernder Speer"] = {
401400,
401401,
401407,
401452,
405686,
405835,
405849,
409749,
427294,
427318,
427321,
},
["[DNT] Snail Mount Speed 1"] = {
401120,
1279235,
},
["[DNT] Summon Enemies Objective 2"] = {
401121,
},
["Wilder Klingensturm"] = {
401123,
401336,
401337,
},
["Eifernde Hinrichtung"] = {
401124,
},
["Verderbte Tiere"] = {
401125,
},
["Wilder Verrat"] = {
401126,
},
["Verzweifelter Schrei"] = {
401127,
1290984,
},
["Wilder Griff"] = {
401128,
},
["Totem des Schattenelementars"] = {
401129,
},
["Geister, Wasser und Verfall"] = {
401132,
404788,
404808,
404814,
409121,
},
["Chaostanz"] = {
401134,
405284,
405285,
},
["Wilder Atem"] = {
404430,
},
["[DNT] Snail Mount Speed 2"] = {
401137,
1279237,
},
["[DNT] Snail Mount Speed 3"] = {
401138,
1279238,
},
["[DNT] Snail Mount Speed 4"] = {
401139,
1279239,
},
["[DNT] Summon Snakes"] = {
401141,
},
["Aktives Portal"] = {
401144,
},
["Ein Weilchen bleiben und Gespräch beginnen"] = {
401146,
},
["Erstickende Erde"] = {
401147,
401156,
401160,
401175,
403289,
406861,
},
["[DNT] - Summon Big Fish"] = {
401151,
},
["Schildhand des bronzenen LT-Drakoniden"] = {
401157,
},
["Titanenmatrix beschwören"] = {
401158,
},
["[DNT] Snail Yeah"] = {
401159,
},
["Toxinsperrfeuer"] = {
1273011,
},
["Schuppenkommandant Sarkareth"] = {
401164,
},
["Bekannte Gesichter"] = {
401172,
405279,
407504,
419340,
419364,
},
["[DNT] Elemental Snakes Check"] = {
401174,
},
["Blaues Licht"] = {
401177,
1282436,
},
["Leerenmarkiert"] = {
401179,
401180,
},
["Rashoks geschmolzenes Herz"] = {
402314,
426908,
},
["Geschmolzenes Strahlen"] = {
409898,
},
["Cancel Quaking on Self"] = {
401188,
},
["Fyrakkereignis: Ebenen von Ohn'ahra"] = {
401189,
401225,
},
["Leerenwächter"] = {
401190,
},
["Zornwindvortex"] = {
401191,
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["Drachenfeuerbombenspender"] = {
401201,
401208,
},
["Stachelpanzerschale"] = {
401209,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["Kristallene Reflexion"] = {
401212,
},
["Leere zwischen den Sternen"] = {
410667,
},
["Anomaler Schrott"] = {
401220,
},
["Überkomplizierte Donnerbüchse"] = {
401222,
},
["[DNT] Objective 1"] = {
401224,
},
["Zorneskraft von Fyrakk"] = {
401234,
403034,
405227,
405231,
},
["Anomale Beweglichkeit"] = {
401230,
},
["[DNT] Cameo Event Credit"] = {
401231,
},
["Kauf-o-Mat"] = {
401235,
},
["Goldener Schlamm"] = {
401240,
},
["Keine Ahnung"] = {
401247,
},
["Titanischer Schlag"] = {
401248,
410240,
417339,
},
["Conversation: Ch05 Q02 Start [DNT]"] = {
401252,
},
["Donnerndes Banner der Aspekte"] = {
401262,
},
["Schwerer Knüppel"] = {
401258,
408873,
},
["Felsbremse"] = {
401260,
},
["Irdener Wille"] = {
401261,
},
["Experimentelle Formel"] = {
401265,
},
["Blitz erscheint"] = {
401266,
},
["Ebyssian Transform: Visage to Dragon [DNT]"] = {
401269,
401276,
},
["Eintopf mit Würmern und Knollen"] = {
401270,
},
["Schnelligkeit der Winterpelze"] = {
401271,
},
["Stärke der Brut"] = {
401272,
},
["Quest Accepted [DNT]"] = {
401273,
404037,
444314,
},
["Zum Absitzen gezwungen"] = {
401278,
},
["Erodierte Zeitlinie"] = {
401282,
},
["[DNT] Barrier Visual"] = {
401283,
},
["[DNT] Start Conditioned Event - Wave 4"] = {
401284,
},
["Welle 4"] = {
401285,
},
["Ermächtigte Flamme"] = {
401287,
401288,
401290,
},
["Zeitlose Essenz"] = {
401291,
401298,
401302,
},
["Ebyssian Transform: Dragon -> Visage [DNT]"] = {
401294,
401295,
},
["Combobrecher!"] = {
401307,
},
["Konterheilung"] = {
401310,
401311,
},
["Höllenstahlgemetzel"] = {
401328,
401331,
401335,
},
["Zurückbringen"] = {
401317,
},
["Balliste übernehmen"] = {
401320,
},
["Cosmetic - Fish hits water Splash"] = {
401323,
},
["Viperlinge ausbrüten"] = {
401341,
},
["Einäschernder Schlund"] = {
401348,
401522,
404846,
},
["Ballista Destroy Self [DNT]"] = {
401351,
},
["Epochenbergung"] = {
411821,
},
["Experimentelles Drachenpack"] = {
401367,
},
["Dem Drachenschuppenteam anschließen"] = {
401371,
401372,
},
["Tiefe Klauen"] = {
401370,
},
["Geröstete Nüsse"] = {
401376,
},
["Balliste abfeuern"] = {
401379,
1227901,
},
["Lodernder Fokus"] = {
401381,
},
["[DNT] Forbidden Memoire"] = {
401387,
},
["Fyrakk Approaching [DNT]"] = {
401388,
},
["Water [DNT]"] = {
401389,
401429,
401433,
401436,
},
["Earth [DNT]"] = {
401396,
401424,
401434,
401437,
},
["Roboterleuchten"] = {
401402,
401406,
},
["Kill Credit: Djaradin Barricade [DNT]"] = {
401408,
},
["Portal KC Ping [DNT]"] = {
401415,
},
["Air [DNT]"] = {
401416,
401430,
401435,
401438,
},
["Sandstampfen"] = {
401421,
},
["Spieler verbergen"] = {
401426,
},
["[DNT]Conduit Energy WS Check"] = {
401439,
},
["Kill Credit: Djaradin Supplies [DNT]"] = {
401442,
},
["Pylongesundheit: Gering"] = {
401446,
},
["Obsidian Sentry Timing Aura"] = {
401453,
},
["Obsidianwachengeschütz"] = {
401454,
},
["Entstellte Erde"] = {
401456,
401796,
402902,
407731,
},
["Kill Credit: Extinguish Fire [DNT]"] = {
401457,
406797,
},
["Fire [DNT]"] = {
401458,
405593,
409330,
442441,
},
["Feuerwehr"] = {
401461,
406809,
},
["Schnellkonter"] = {
401464,
},
["Kreischender Flug"] = {
401469,
},
["Phiole der Flammen"] = {
401471,
},
["Pylongesundheit: Hoch"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["Schneckenfängernetz"] = {
401486,
},
["Isolation"] = {
401493,
},
["[DNT] Cannot use Sacrifice"] = {
401494,
},
["Ratte"] = {
401497,
},
["Hartnäckiger Verteidiger"] = {
401498,
},
["Versengende Bombe"] = {
401527,
401531,
401598,
401603,
402165,
402171,
},
["Schwaches Licht"] = {
401503,
},
["Schattenflammenrisse"] = {
408743,
409223,
},
["Glitzernde chromatische Kugel"] = {
405620,
},
["Kill Credit: Primalist Portal [DNT]"] = {
401514,
},
["Rubinresonanz"] = {
401516,
},
["Bronzeresonanz"] = {
401518,
},
["Azurresonanz"] = {
401519,
},
["Smaragdresonanz"] = {
401521,
},
["Kill Credit if LQ07 Q05 Artifacts have been checked [DNT]"] = {
401529,
},
["Fire Shield [DNT]"] = {
401530,
},
["Tauscht Stehen gegen Schlafen"] = {
401535,
},
["Vollkommen sichere Rakete"] = {
401537,
401564,
407854,
408778,
},
["Todesschwingeverwandlung"] = {
401539,
},
["Im Schnee eingegraben"] = {
401540,
},
["[DNT] Abandon Quest - Let the Healing Begin"] = {
401542,
},
["Relikte eines vergangenen Reichs"] = {
401546,
},
["[DNT] Return to Book"] = {
401548,
},
["Überlebenspaket"] = {
401557,
},
["Zähler für getötete Kreaturen"] = {
401569,
},
["Zähler für getötete Controller"] = {
401571,
},
["Matschstinkerduft"] = {
401577,
},
["Wachsamer Geist"] = {
401584,
},
["Drakonische Vitalität"] = {
401614,
403267,
404576,
404577,
404637,
404638,
},
["Ersetzt mich"] = {
401626,
},
["Forschungsband"] = {
401637,
401782,
401783,
401784,
401786,
},
["Zeitfallen"] = {
401665,
401666,
405920,
405923,
406180,
406479,
406481,
407666,
},
["Zeitstasis"] = {
402618,
417544,
},
["Aufstiegsflattern"] = {
401671,
},
["Kohlenpfanne des Wahnsinns"] = {
401692,
},
["Fassrolle"] = {
401677,
},
["Glyphe 'Ausgewählte Gleve'"] = {
401756,
},
["Glyphe 'Gewuchtete Waffe'"] = {
401773,
},
["Dämonenschöpferbrut"] = {
401781,
},
["Nach oben schweben"] = {
401795,
1293119,
},
["Verderbender Schatten"] = {
401854,
406729,
},
["Glimmerwoge"] = {
401811,
401822,
},
["Vulkanischer Schild"] = {
401858,
401867,
402066,
},
["Gesplitterter Fels"] = {
401873,
},
["Montierbarer Stahlbeschlag"] = {
401887,
},
["Terrorklauen"] = {
404743,
404744,
406597,
},
["Wie ein Uhrwerk"] = {
401909,
},
["Begleiter"] = {
401935,
453809,
},
["Verlorener Freund"] = {
401938,
},
["Elastischer Schleim"] = {
401983,
401985,
402295,
407165,
},
["Ekelhafte Lotion"] = {
401989,
},
["Zauberaufwertung"] = {
402060,
},
["Befehl: Schutz"] = {
402086,
402088,
402089,
402095,
},
["Gebiet entdeckt"] = {
402110,
},
["Hallender Spalt"] = {
402117,
402127,
403288,
411369,
},
["Öliges Experiment"] = {
402153,
},
["Obsidianstrom"] = {
402170,
402225,
},
["Strahl der Pein"] = {
402187,
402191,
402219,
402253,
402260,
402299,
407150,
407218,
409256,
411925,
},
["[DNT] Cancel Cooking UI Aura"] = {
402199,
},
["Golderznugget"] = {
402202,
},
["Wogender Schleim"] = {
402209,
402212,
},
["Obsidianresonanz"] = {
402221,
},
["Urne des Wissens"] = {
402240,
402244,
},
["Geschmolzene Narbe"] = {
402421,
407517,
},
["Höllenstahlfragment"] = {
404419,
404420,
404555,
404587,
404588,
404589,
404591,
407491,
407493,
},
["Verteidigen!"] = {
402482,
},
["Neue Welle"] = {
402504,
402530,
},
["Sieg beanspruchen"] = {
402509,
},
["Welle"] = {
402534,
},
["[DNT] The Remains of Tyr - Ping Aggro"] = {
402535,
},
["Schneckenpost tragen"] = {
402557,
},
["[DNT] - Exit Scenario on Delay"] = {
402559,
},
["Aufgeladener Reif"] = {
402584,
402595,
},
["Blaue Schmuckstücke der Hakkari darbieten"] = {
402586,
},
["[DNT] Cancel Snail Mail"] = {
402587,
},
["Gelbe Schmuckstücke der Hakkari darbieten"] = {
402588,
},
["Grüne Schmuckstücke der Hakkari darbieten"] = {
402590,
},
["Rote Schmuckstücke der Hakkari darbieten"] = {
402591,
},
["(DNT) Play Scene"] = {
402593,
},
["Phiole der sporengebundenen Essenz"] = {
402636,
},
["Schwebende Funken"] = {
402736,
402745,
},
["Verbrennende Schläge"] = {
402748,
},
["Brutaler Gegenschlag"] = {
402766,
402767,
},
["Rasende Stöße"] = {
402775,
402776,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["Zertrümmernder Stachel"] = {
402800,
402805,
402807,
},
["Gesandtenaufgaben der Drachenschuppenexpedition freischalten"] = {
402873,
},
["Gesandtenaufgaben der Tuskarr von Iskaara freischalten"] = {
402874,
},
["Gesandtenaufgaben der Zentauren der Maruuk freischalten"] = {
402875,
},
["Gesandtenaufgaben des Valdrakkenabkommens freischalten"] = {
402876,
},
["Rune 02 aktiviert"] = {
402878,
},
["Rune 01 aktiviert"] = {
402879,
},
["Rune 04 aktiviert"] = {
402880,
},
["Rune 03 aktiviert"] = {
402882,
},
["Glühende Aufruhr"] = {
402910,
},
["Steinwächter"] = {
402889,
},
["Spielobjekt, Despawn-Effekt"] = {
402892,
469129,
470621,
},
["Feurige Flut"] = {
402894,
},
["Aus Gewölbe teleportieren"] = {
402895,
},
["Feuriges Niedrigwasser"] = {
402896,
},
["Feuriger Furor"] = {
402897,
},
["Feurige Ebbe"] = {
402898,
},
["Feuriges Hochwasser"] = {
402903,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 1 (JSS)"] = {
402923,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 2 (JSS)"] = {
402924,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 3 (JSS)"] = {
402925,
},
["[DNT] 10.1 UG - Ch01 - D1 - Sabellian Found (JSS)"] = {
402933,
},
["Entropischer Teufelsstein"] = {
402934,
},
["Unbeugsamer Erdstein"] = {
402935,
403336,
},
["Glänzender Obsidianstein"] = {
402936,
404941,
},
["Schimmernder Eisenstein"] = {
402938,
403376,
405001,
},
["Unergründlicher Pastellstein"] = {
402955,
405257,
},
["Q06b - Quest Push"] = {
402960,
},
["[DNT] Play Onyxia RTC"] = {
402962,
},
["Sturmkatalysator"] = {
402963,
402965,
402967,
402970,
1291654,
1291677,
},
["Geweihte Platten"] = {
402964,
},
["[DNT] Emberthal Guardian Despawn"] = {
402978,
},
["[DNT] 10.1 UG - Ch01 - D1 - Reach Wrathion (JSS)"] = {
402980,
},
["Self-Delete [DNT]"] = {
402982,
},
["Geschmolzener Speichel"] = {
407023,
},
["[DNT] End Quest"] = {
402990,
402991,
},
["[DNT] Dismount Windrider"] = {
403001,
},
["Zaqalieintopf"] = {
403007,
},
["Gesegneter Champion"] = {
403010,
},
["Kristallfokus"] = {
406518,
},
["Vergessene Forschung"] = {
403013,
403014,
403015,
},
["Honigpelz beschwören"] = {
403019,
403022,
403058,
407457,
},
["Test Rock Wall Phase"] = {
403023,
},
["Brennender Kreuzzug"] = {
403026,
405289,
},
["Ausbrechender Schild"] = {
403027,
403028,
},
["Bukaniersseil"] = {
403031,
403035,
403037,
468799,
},
["Energieerfüllter Speer"] = {
403048,
403051,
403056,
},
["Brynnsahce hilft aus!"] = {
403050,
403053,
403060,
403062,
407263,
},
["[DNT] Listening to Conversation"] = {
403052,
},
["Sich der Verderbnis hingeben"] = {
405484,
406562,
409453,
},
["Package Dropped - Kill Credit"] = {
403065,
},
["Drachengestalt von Ebyssian"] = {
403068,
},
["Erfüllender Hammer"] = {
403079,
403080,
},
["[DNT] Summon Sprouting Trees"] = {
403083,
403085,
403086,
},
["[DNT] Clessington Encounter RP Kill Credit"] = {
403084,
},
["[DNT] 10.1 Ch 1 - Temp IGC"] = {
403089,
},
["[DNT] 10.1 - Ch 01 - IGC Ended"] = {
403091,
},
["Flugstopp"] = {
403092,
403216,
403596,
},
["Flugerholung"] = {
403093,
},
["Despawn Clones [DNT]"] = {
403104,
423101,
},
["[DND] Summon Vehicle"] = {
403114,
},
["[DNT] 10.1 UG - Ch01 - A2 - Speak with the Aspects"] = {
403119,
},
["Scheues Goldriesenwildschaf beschwören"] = {
403121,
},
["Scheuen rasender Bernpelz beschwören"] = {
403122,
},
["Scheues Riesenwildschaf beschwören"] = {
403123,
},
["Scheues altes Riesenwildschaf beschwören"] = {
403125,
},
["(DNT) Teleport to Dragon Nests"] = {
403129,
412077,
},
["[DND] Notify Player of Envoy Cooldown"] = {
403130,
},
["Heftiges Schmettern"] = {
403179,
},
["Water Phase Failure [DNT]"] = {
403180,
},
["Schneckeneimer"] = {
403181,
},
["(DNT) Cancel Aura, End Client Scene"] = {
403182,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01"] = {
403183,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01 (2.00)"] = {
403184,
},
["[DNT] Create Clan Banner"] = {
403185,
},
["[DNT] Clear Clan and Set Frostwolf"] = {
403186,
},
["[DNT] Clear Clan and Set Warsong"] = {
403187,
},
["[DNT] Clear Clan and Set Blackrock"] = {
403188,
},
["[DNT] Clear Clan and Set Dragonmaw"] = {
403189,
},
["[DNT] Clear Clan and Set Bleeding Hollow"] = {
403190,
},
["[DNT] Clear Clan and Set Shattered Hand"] = {
403191,
},
["[DNT] Tar Pit"] = {
403198,
},
["Transform - Invisible [DNT] TO DEPRECATE"] = {
403204,
},
["Übergreifende Lava"] = {
403206,
},
["Drakonische Einstimmungen"] = {
403208,
},
["Kern erodieren"] = {
403210,
},
["[DNT] Currency - DISABLED"] = {
403211,
},
["Bonuswährung"] = {
403220,
},
["[DNT] Remove Guest of Honor & Booterang & Fade Back"] = {
403226,
},
["[DNT] Transition to Feast Self"] = {
403227,
},
["Unbekannte Energie kanalisieren"] = {
403234,
403236,
403237,
403238,
},
["Lavaermächtigt"] = {
403235,
},
["Abandon [DNT]"] = {
403242,
1232271,
1257083,
1284467,
1301773,
},
["Flacher Kristall"] = {
403260,
403261,
403262,
403263,
},
["Beschwört Elementar"] = {
403268,
},
["[DNT] Summoning Elementals"] = {
403269,
},
["[DNT] Cover Spell"] = {
403271,
404828,
452184,
465430,
468729,
1225856,
},
["Brynnsahce Hold [DNT]"] = {
403274,
},
["[DNT] 10.1 - Ch 01 - C1 - A - Start Boss RP"] = {
403278,
},
["Scenario Transition - 1 - Teleport"] = {
403280,
},
["[DNT] Summon Stone"] = {
403281,
},
["Felsbrocken tragen"] = {
403282,
406609,
407983,
408279,
409394,
433678,
433702,
433703,
433704,
433705,
433706,
},
["[DNT] Check Pet"] = {
403286,
403935,
411669,
411670,
411671,
411672,
411673,
411674,
411675,
411676,
411677,
411678,
411680,
411681,
411682,
},
["[DNT] Summon Fissure"] = {
403290,
},
["[DNT] Cancel Aura Nest Time"] = {
403291,
421870,
},
["[DNT] 10.1 UG - Ch01 - S1 - Battle RP Start"] = {
403293,
407137,
},
["Summon Monster [DNT]"] = {
424697,
424703,
1240255,
},
["Welplingswappen wiederherstellen"] = {
403297,
},
["Losannahme"] = {
403298,
},
["Entropisches Magma"] = {
403311,
},
["Schattenflammenwappen des Drachen wiederherstellen"] = {
403313,
},
["Schattenflammenwappen des Wyrms wiederherstellen"] = {
403315,
},
["Schattenflammenwappen des Aspekts wiederherstellen"] = {
403318,
},
["Chaotischer Rauch"] = {
403321,
},
["[DNT] 10.1 UG - Ch01 - C3 - C - Grand Fire Portal Destroyed"] = {
403330,
},
["S1 - Step Completed - Kill Credit"] = {
403331,
},
["[DNT] 10.1 UG - Ch01 - C4 - A - Earth Pylon Destroyed"] = {
403334,
},
["[DNT] 10.1 UG - Ch01 - C4 - B - Fire Pylon Destroyed"] = {
403335,
},
["[DNT] 10.1 - Ch 01 - C5 - A - Start Boss Fight RP"] = {
403337,
},
["Aberrus Eingang RP Gespräch Szene 2"] = {
403340,
},
["[DNT] Inside Northshire Abbey (for barrier vis)"] = {
403341,
},
["Play RTC: Sarkareth [DNT]"] = {
403342,
},
["[DNT] Snail Speed!"] = {
403346,
},
["Leerenklauen"] = {
403358,
403360,
408448,
411236,
411242,
},
["Dragon transform swirly, blue [DNT]"] = {
403370,
},
["[DNT] Update Phases and Despawn Clones"] = {
403375,
},
["Vorherrschaftsruf"] = {
403380,
408485,
},
["Leidensruf"] = {
403386,
},
["Bandagen, Bandagen, Bandagen"] = {
403390,
},
["[DNT] Get Flower"] = {
403394,
},
["Arioks Prügeln"] = {
403395,
},
["Basisch!"] = {
403402,
403410,
411805,
},
["Zerstreuter Teleport"] = {
403406,
},
["Aberrus Eingang RP Gespräch Szene 3"] = {
403409,
},
["Supertolle Kraft"] = {
403414,
},
["[DNT] All Terrain Snail Area Trigger"] = {
403420,
},
["Pirate Time [DNT]"] = {
403438,
},
["[DNT]Elimination Protocol"] = {
403440,
},
["[DNT] Ping Snail"] = {
403444,
},
["[DNT] Quest Push - D1"] = {
403447,
},
["Experimenteller Schlick"] = {
403449,
},
["Tratsch"] = {
403451,
},
["Katastrophale Eruption"] = {
411841,
},
["[DNT] Heritage Ceremony"] = {
403454,
403648,
},
["Kristallen entkommen"] = {
403455,
403457,
403458,
404194,
411793,
412522,
},
["Verdichtende Leere"] = {
409403,
},
["[DNT] Snail Up"] = {
403461,
},
["[DNT] Ping Emberthal 1"] = {
403463,
},
["[DNT] Ping Emberthal 2"] = {
403465,
},
["[DNT] Ping Emberthal 3"] = {
403466,
},
["[DNT] Ping Emberthal 4"] = {
403468,
},
["Erkenntnis von Nasz'uro"] = {
403508,
411298,
},
["Honigpelz' Meisterschnüffeln"] = {
403482,
403485,
},
["Astrale Formation"] = {
403484,
403490,
403493,
403496,
403510,
403527,
403623,
406974,
},
["Aura: Use Grinding Wheel [DNT]"] = {
403494,
},
["Urteil der Gerechtigkeit"] = {
403495,
},
["Kosmischer Aufstieg"] = {
403505,
403766,
403769,
403800,
403807,
403822,
},
["Eifer des Zeloten"] = {
403509,
403512,
},
["Vernichtende Ewigkeit"] = {
403513,
403618,
403626,
404205,
405591,
406538,
},
["Seilrutschen-Unsichtbarkeit"] = {
403514,
},
["Umarmung des Nichts"] = {
403525,
403526,
},
["Terminierung"] = {
403535,
403810,
},
["Sengendes Schmettern"] = {
406162,
406164,
406186,
406273,
408684,
408691,
411377,
},
["Siphon [DNT]"] = {
403544,
406458,
},
["Drachenzorn, Tarecgosas letzte Ruhe"] = {
403552,
},
["Azurrast"] = {
403553,
},
["Ritual beginnen"] = {
405072,
405146,
405198,
405199,
406429,
408144,
408157,
408379,
412311,
},
["Maintain Summon: Emberthal [DNT]"] = {
403557,
407448,
},
["Aura: Emberthal in Trigger [DNT]"] = {
403558,
},
["Flammenelementare"] = {
403565,
},
["Pyrische Freisetzung"] = {
403566,
},
["Höllenfeuerwände"] = {
403571,
403574,
},
["[DNT] Return to Aberrus"] = {
403582,
},
["Spawn Tracking Test - Despawn Summons (ICR)"] = {
403590,
},
["Aufziehazshara beschwören"] = {
403615,
},
["Konstruktionsfenster: Drakonischer Phiolenkessel"] = {
403616,
},
["[DNT] Kalecgos Casting"] = {
403639,
},
["Create Phial of Tepid Versatility Q1 (DNT)"] = {
403640,
},
["Create Phial of the Eye in the Storm Q1 (DNT)"] = {
403641,
},
["Create Phial of Still Air Q1 (DNT)"] = {
403642,
},
["Create Phial of Icy Preservation Q1 (DNT)"] = {
403643,
},
["Create Iced Phial of Corrupting Rage Q1 (DNT)"] = {
403645,
},
["Wounded Tauren [DNT]"] = {
403646,
},
["[DNT] Scenario Transition - Temp RTC"] = {
403647,
},
["Scenario Transition - 3 - Credit"] = {
403649,
},
["Create Phial of Charged Isolation Q1 (DNT)"] = {
403651,
},
["[DNT] Ceremony Flag Tracking Quest"] = {
403652,
},
["Sprache: Winterpelze"] = {
403660,
404600,
},
["Wissen: Winterpelze"] = {
403661,
},
["[DNT] Cancel Heritage Ceremony"] = {
403663,
},
["Überwältigendes Stampfen"] = {
403671,
405105,
410199,
},
["Create Phial of Static Empowerment Q1 (DNT)"] = {
403672,
},
["Create Phial of Glacial Fury Q1 (DNT)"] = {
403673,
},
["Materiewirbler"] = {
403676,
403691,
404076,
},
["Schnelligkeit des Lichts"] = {
403698,
},
["Player Choice: Envoy Quests [DNT]"] = {
403700,
},
["Choose Dragonscale Expedition [DND]"] = {
403701,
},
["Choose Iskaara Tuskarr [DND]"] = {
403702,
},
["Choose Maruuk Centaur [DND]"] = {
403703,
},
["Choose Valdrakken Accord [DND]"] = {
403704,
},
["Sarkareth"] = {
403707,
408480,
410521,
410522,
410527,
412548,
412558,
},
["[DNT] Start Public or Private Conversation 1"] = {
403708,
},
["Rasendes Bombardement"] = {
403710,
403722,
405422,
405425,
405482,
405483,
405485,
405486,
405497,
},
["Die Scharlachrote Königin"] = {
403712,
},
["[DNT] My Conversation 1 was public!"] = {
403715,
},
["[DNT] CANCEL:  My Conversation 1 was public!"] = {
403716,
},
["Sabellians Unterstützung"] = {
403717,
403719,
403720,
},
["[DNT] Start Public or Private Conversation 2"] = {
403721,
},
["Schutz des schwarzen Schwarms"] = {
403726,
},
["Ernte links"] = {
403731,
405228,
},
["Die Herrin der Träume"] = {
403732,
},
["Furorions Stärke"] = {
403735,
403736,
403738,
},
["Entzündendes Brüllen"] = {
404975,
409853,
409854,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Destroyed"] = {
403742,
},
["KCtP: Brave 1 Saved [DNT]"] = {
403744,
},
["Feuriger Meteor"] = {
407253,
},
["Erdpylon zerstören"] = {
403750,
403764,
},
["Spielzeug zerstören"] = {
403751,
},
["Erdherz tragen"] = {
403754,
},
["Spielzeuggeschoss zerstören"] = {
403757,
},
["Feuerpylon zerstören"] = {
403759,
403763,
},
["KCtP: Brave 2 Saved [DNT]"] = {
403761,
},
["Feuerherz tragen"] = {
403762,
},
["Der Zeitlose"] = {
403773,
},
["Säuredämpfe"] = {
403776,
},
["Basendämpfe"] = {
403780,
},
["Entflammte Feder"] = {
403786,
},
["Heimtückischer Hieb"] = {
403790,
},
["Ernte rechts"] = {
403794,
405230,
},
["Step 1D - Ending Conversation"] = {
403797,
},
["Step 2C - Ending Conversation - Boss"] = {
403798,
},
["KCtP: Brave 3 Saved [DNT]"] = {
403799,
},
["Step 3A - Fire Key Conversation"] = {
403802,
},
["Step 3C - Fire Portalkeeper Slain Conversation"] = {
403803,
},
["[DNT] Mining Boss Spawn Spell"] = {
403804,
},
["[PH] Conflagration"] = {
403806,
},
["Step 3B - Earth Key Acquired Conversation"] = {
403809,
},
["Geht forschen!"] = {
403811,
},
["Step 4 - First Pylon Destroyed Conversation"] = {
403812,
},
["Packt zusammen!"] = {
403813,
},
["Step 4C - Barrier Down Conversation"] = {
403817,
},
["Klinge der Bestrafung"] = {
403826,
},
["Step 5A - Boss Arena Entered Conversation"] = {
403829,
},
["Entzogene Macht"] = {
403838,
1259230,
},
["[DNT] 10.1 UG - Ch01 - C4 - C1 - Pylons Destroyed"] = {
403849,
},
["[DNT] Fishing Boss Spawn Spell"] = {
403854,
},
["Kill Credit: Ch05 Q05 End [DNT]"] = {
403865,
},
["Neu auswürfeln"] = {
403867,
1288210,
1300040,
},
["Alternative Energieanzeige"] = {
403875,
},
["Leicht zu erschrecken"] = {
403878,
403880,
403881,
411983,
},
["[DNT] Call Climbers at all Locations"] = {
403882,
},
["Taivan zur Rettung"] = {
403886,
403887,
403888,
},
["[DNT] Lap Marker Kill Credit"] = {
403889,
},
["Toxische Diffusion"] = {
403893,
},
["Mehr Probleme!"] = {
403891,
403897,
403902,
404153,
},
["[DNT] Track Markers"] = {
403896,
},
["Realität zerreißen"] = {
403903,
403964,
407936,
472704,
472854,
472860,
472864,
},
["(DNT) Play RTC"] = {
403909,
442339,
},
["[DNT] Enchanting Boss Spawn Spell"] = {
403911,
},
["Temporale Erinnerungen absorbieren"] = {
403913,
},
["Goldader abbauen"] = {
403914,
404003,
},
["[DNT] Arcane Missile Spawn"] = {
403915,
},
["Skip Scene (DNT)"] = {
403917,
},
["Erinnerung vermitteln"] = {
403923,
},
["Titan Vault Personal Phase 1"] = {
403928,
},
["Tiefer Fokus"] = {
403949,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["Hammer und Amboss"] = {
403955,
},
["Powering Shield [DNT]"] = {
403957,
},
["Goldgräber"] = {
403958,
},
["Erdrune halten"] = {
403961,
403969,
403972,
403980,
},
["Erwachen der Eisenfluträuber"] = {
403966,
403967,
},
["Zorn des Inquisitors"] = {
403975,
403976,
},
["Verstandessplitter"] = {
403979,
403983,
403984,
403987,
403997,
},
["Galvanic Focus [DNT]"] = {
403985,
},
["[DNT] Summon Wrathion (Inside Aberrus)"] = {
403982,
},
["[DNT] Summon Sabellian (Inside Aberrus)"] = {
403986,
},
["[DNT] Wrathion"] = {
403991,
},
["[DNT] Sabellian"] = {
403994,
},
["Shield [DNT]"] = {
403995,
},
["Lagerfeueressen"] = {
403996,
},
["Step 1C - Portal Destroy Clue Conversation"] = {
403998,
},
["Bottichbrecher"] = {
403999,
404006,
404025,
404031,
404032,
409184,
413030,
413088,
413255,
413256,
},
["[DNT] Tailoring Boss Spawn Spell"] = {
404001,
},
["Step 1C - Portal Destroy Clue Conversation Cancel"] = {
404005,
},
["[DNT] Summon Scared Whelp"] = {
404009,
},
["(DNT) Start Conversation (Ignax)"] = {
404011,
1223257,
},
["Check Artifacts [DNT]"] = {
404013,
},
["Rettende Flut"] = {
404019,
404072,
},
["Feuerrune halten"] = {
404026,
404028,
404029,
404030,
},
["Yellow Beam [DNT]"] = {
404034,
},
["Schattenhafte Auslöschung"] = {
404068,
},
["Green Beam [DNT]"] = {
404041,
},
["Start Niffen Cave Dive Tutorial [DNT]"] = {
404044,
},
["Gesegnete Hämmer"] = {
404047,
404139,
404140,
410640,
},
["Portalhüter Cindra töten"] = {
404049,
},
["[DNT] Spear Throw Random Location"] = {
404050,
},
["Feuerschlüssel halten"] = {
404052,
404053,
404054,
},
["(DNT) Bomb Countdown"] = {
404058,
},
["Splitter des Feuerportalhüters halten"] = {
404061,
404339,
},
["Erdschlüssel halten"] = {
404064,
404065,
404066,
},
["Portalhüterin Bouldani töten"] = {
404067,
},
["(DNT) Kill Credit - Djaradin Ballista Destroyed"] = {
404069,
},
["[DNT] Skinning Boss Spawn Spell"] = {
404071,
},
["[DNT] Drakonid Vat Spawn Slimes Ping"] = {
404073,
},
["Aufgebrochener Bottich"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
},
["Fehlgeschlagenes Experiment erschaffen"] = {
404084,
404085,
},
["[DNT] End Scenario Transition - Kill Credit"] = {
404086,
},
["[DNT] Scenario Transition - Teleport"] = {
404087,
411845,
412587,
418541,
418542,
},
["Q05 - End Scenario RTC"] = {
404088,
407538,
411844,
412426,
412616,
},
["Tausendbisspiranhakragen"] = {
404113,
},
["Oschihäppchen"] = {
404114,
},
["Skroglebertran"] = {
404115,
},
["Norukks \"Allzweck\"-Fischpulver"] = {
404116,
},
["Fermentierte Makrelenpaste"] = {
404117,
},
["Tiefenkalmarentinte"] = {
404118,
},
["Inselkrabbendörrfleisch"] = {
404119,
},
["Barschauge"] = {
404120,
},
["7-Gewürze-Brüffelch"] = {
404121,
},
["Drachenflammenriesenwildschaf"] = {
404122,
},
["Dreifach gegrillte Mammutrippchen"] = {
404123,
},
["\"Vulkan\"-Ente"] = {
404124,
},
["Grünbeere"] = {
404125,
},
["Frische Drachenfrucht"] = {
404126,
},
["Saftige Strauchfrucht"] = {
404127,
},
["Getrocknetes Kaltbisspfeilblatt"] = {
404128,
},
["Exquisite Ohn'ahra-Kartoffel"] = {
404129,
},
["Blätterteig"] = {
404130,
},
["Dunkles Thaldraszuskakaopulver"] = {
404131,
},
["Vierkäsemischung"] = {
404132,
},
["Verpflegung: Skorpid Surprise"] = {
404133,
},
["Verpflegung: Muschelsuppe à la Lorenhall"] = {
404134,
},
["Verpflegung: Westfalleintopf"] = {
404135,
},
["Verpflegung: Drachenodemchili"] = {
404136,
},
["Kühle Schatten"] = {
404137,
},
["Speer entfernt"] = {
404145,
},
["[DNT] Rescue Aura Stack - Remove Single"] = {
404146,
},
["[DNT] Rescue Aura Stack"] = {
404147,
404150,
404151,
404174,
404175,
},
["[DNT] Rescue Obstacle Removed - Triple"] = {
404148,
},
["[DNT] Rescue Aura Stack - Rescued"] = {
404149,
},
["[DNT] Rescue Aura Stack - Remove Double"] = {
404155,
},
["[DNT] Rescue Aura Stack - Remove Triple"] = {
404156,
},
["Artefakt ermächtigen"] = {
404158,
404254,
},
["Void Missile (DNT)"] = {
404160,
},
["Step 2 complete (DNT)"] = {
404162,
},
["[DNT] Remove Object"] = {
404165,
},
["Wagen entfernt"] = {
404166,
405094,
},
["[DNT] Rescue Obstacle Removed - Double"] = {
404168,
},
["Leerenverschwinden"] = {
404169,
},
["[DNT] Rescue Obstacle Removed - Single"] = {
404170,
},
["Leerenauflösung in"] = {
404172,
1236915,
1237943,
},
["Wagon Removed - No Stack Removal"] = {
404177,
},
["10.1 - Ch01 - B1 - Abandon Spell, Resets"] = {
404180,
},
["Black Dragon Missile (DNT)"] = {
404181,
},
["[DNT] 10.1 UG - Ch01 - B1 - Rescued Centaur"] = {
404182,
},
["Bodenkratzer"] = {
404183,
404184,
405280,
},
["Earth Beam [DNT]"] = {
404185,
409699,
},
["Lava Beam [DNT]"] = {
404187,
409701,
},
["Trotz dem Schicksal"] = {
404195,
404197,
404240,
},
["[DNT] Inscription Boss Spawn Spell"] = {
404198,
},
["B-B-Bomben?! In meinem Rucksack?!"] = {
404201,
},
["[DNT] Herbalism Boss Spawn Spell"] = {
404202,
},
["Arkaner Greifhaken"] = {
404204,
},
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["Leerenfraktur"] = {
404246,
410648,
410650,
410698,
410700,
410701,
410703,
410704,
1296447,
1296455,
1296456,
},
["Befehlendes Richturteil"] = {
404222,
},
["Neltharions Aufzeichnung"] = {
404225,
404228,
404230,
},
["Pose (DNT)"] = {
404227,
},
["Cancel Pose (DNT)"] = {
404229,
},
["Elemental Start-up [DNT]"] = {
404234,
},
["[DNT] Crash Site"] = {
404236,
},
["Step 4 complete (DNT)"] = {
404242,
},
["Segen des Landes"] = {
404243,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Teleport"] = {
404244,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Temp RTC"] = {
404245,
},
["Powering Shield 2 [DNT]"] = {
404247,
},
["[DNT] Engineering Boss Cosmetic Aura"] = {
404250,
},
["Herunterziehen"] = {
404256,
404257,
},
["Paket abgeworfen"] = {
404261,
404262,
404263,
404264,
407259,
407260,
407261,
407262,
409024,
},
["[DNT] Engineering Boss Spawn Spell"] = {
404268,
},
["Junges auf Rücken"] = {
404278,
},
["Cosmetic - Stun (no Head Swirl) Self"] = {
404281,
},
["Squishable [DNT]"] = {
404285,
404287,
},
["[DNT] Kill Credit - Tell Ebyssian What Happened"] = {
404286,
},
["Wearing Goggles [DNT]"] = {
404289,
},
["E1 - Tell Ebyssian What Really Happened - Kill Credit"] = {
404290,
},
["[DNT] Alchemy Boss Spawn Spell"] = {
404291,
},
["Ertränktes Geflüster"] = {
404294,
404305,
},
["Hineingreifen"] = {
404295,
404649,
1253198,
},
["Technik der Ewigen Hand"] = {
404296,
410239,
},
["Auflösender Schleim"] = {
404299,
404664,
},
["Sabotageanfällig"] = {
404302,
404304,
},
["Göttlicher Richter"] = {
404306,
406975,
406983,
},
["[DNT] Cooking Boss Spawn Spell"] = {
404309,
},
["Fleisch entfernen"] = {
404314,
},
["[DNT] Jewelcrafting Boss Spawn Spell"] = {
404321,
},
["[DNT] Wall Crash"] = {
404323,
},
["Despawn Summons [DNT]"] = {
404324,
},
["S1 - Battle RP Starts, Companions Conversation"] = {
404325,
},
["Erdrune werfen"] = {
404326,
},
["Feuerrune werfen"] = {
404327,
},
["Erdsplitter halten"] = {
404328,
404329,
404330,
},
["Step 1D - Ending Conversation - Boss"] = {
404331,
},
["Step 2A - Pylon Clue Conversation"] = {
404332,
},
["Feuersplitter halten"] = {
404333,
404334,
404335,
},
["(DNT) Explosion and Knockback"] = {
404336,
},
["(DNT) Explosion Trigger 01"] = {
404340,
},
["Splitter des Erdportalhüters halten"] = {
404341,
404342,
},
["Abandon RP Conversation [DNT]"] = {
404343,
405758,
},
["(DNT) Explosion 02, Kill Credit"] = {
404355,
},
["(DNT) Explosion Trigger 02"] = {
404356,
},
["Geleitetes Gebet"] = {
404357,
},
["Edelstein ergreifen"] = {
404359,
404362,
404397,
404699,
404700,
406938,
406939,
},
["Heranwackeln"] = {
404360,
},
["Zu weit weg"] = {
404361,
},
["Benutzeroberfläche für Schleimzauber"] = {
404370,
404698,
},
["(DNT) Explosion 03, Kill Credit"] = {
404374,
},
["(DNT) Explosion 04, Kill Credit"] = {
404375,
},
["(DNT) Explosion 05, Kill Credit"] = {
404376,
},
["(DNT) Explosion Trigger 03"] = {
404378,
},
["(DNT) Explosion Trigger 04"] = {
404379,
},
["(DNT) Explosion Trigger 05"] = {
404380,
},
["Helfer der Zaqali"] = {
404382,
408567,
410207,
411767,
412818,
412820,
},
["Trostlose Blüte"] = {
404384,
404405,
404417,
},
["(DNT) Cancel Aura - B-b-bombs! In My Backpack?!"] = {
404386,
},
["Costumer"] = {
404387,
},
["Harpune der Jäger"] = {
404389,
},
["Free Kidnapped Niffen [DNT]"] = {
404391,
},
["Wiedergängerblut"] = {
404407,
404424,
404783,
404784,
404793,
407488,
408132,
408133,
},
["S1 - Start/Player Load In Conversation"] = {
404410,
},
["Investigate Rubble [DNT]"] = {
404413,
},
["Zufällige Zauber"] = {
404421,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Down - Bouldani Ping"] = {
404434,
},
["Licht der Gerechtigkeit"] = {
404436,
},
["[DNT] Teleport to Lower Platform"] = {
404438,
},
["Schleim verlassen"] = {
404441,
404447,
},
["[DNT] 10.1 UG - Ch01 - C2 - B - Grand Fire Portal Down - Cimbra Ping"] = {
404444,
},
["Säulenwiederherstellung"] = {
404446,
407747,
},
["Geruchsverkleidung"] = {
404450,
404495,
},
["[DNT] Starter Pirate Gear"] = {
404455,
},
["Abyssischer Atem"] = {
404474,
},
["Shrink into Vial [DNT]"] = {
404457,
404484,
},
["Kissen der Fragen"] = {
404460,
404462,
},
["S1 - Discuss The Plan Conversation"] = {
404463,
},
["Flugstil: Himmelsreiten"] = {
404464,
},
["Provozierendes Brüllen"] = {
404467,
423120,
},
["Flugstil: Statisch"] = {
404468,
},
["Flugstil wechseln"] = {
404471,
436854,
459987,
459988,
460002,
460003,
},
["Gegnerische Feldforscher"] = {
404475,
},
["Spawn Ghosts [DNT]"] = {
404476,
404625,
},
["Step 1C - Grand Earth Portal Destroy Clue Conversation Cancel"] = {
404478,
},
["[DNT] Cancel Summon Water Elemental Aura"] = {
404485,
},
["Drop Crystal [DNT]"] = {
404497,
},
["Saphirrunenschloss"] = {
404498,
},
["Drop Crystal Aura [DNT]"] = {
404500,
},
["Leere Erinnerung"] = {
404689,
},
["Nullflimmern"] = {
404691,
},
["Abbild entfernen"] = {
404510,
411047,
},
["Zorn des Hochlords"] = {
404512,
},
["Drop Rock  - Knockback  [DNT]"] = {
404524,
},
["Drop Rock [DNT]"] = {
404525,
},
["[DNT] Ground Shake"] = {
404527,
},
["[DNT] Carry basket"] = {
404531,
},
["[DNT] Tyr Silver Hand"] = {
404532,
},
["Ausbrechende Falle"] = {
404537,
404765,
},
["[DNT] Throw Crystal"] = {
404535,
},
["[DNT] Ping Rebel"] = {
404538,
},
["Hallende Wasser"] = {
404539,
},
["Kreuzfahrerschläge"] = {
408385,
},
["Elementarüberladung"] = {
404546,
},
["[DNT] Overcharged Squirrel Explosion"] = {
404549,
},
["Höllenstahlfragmente"] = {
404553,
404593,
404595,
},
["Schneeball rollen"] = {
404554,
1240712,
},
["Tracking Quest to Send Mailer [DNT]"] = {
404556,
},
["Musikalisches Runenschloss"] = {
404559,
407945,
},
["Schiffeversenker"] = {
404562,
},
["Recipe Rat Escape Attempt (DNT)"] = {
404569,
404571,
404599,
407367,
407368,
407370,
},
["Create Jerky [DNT]"] = {
404580,
},
["Barrierenrückschlag"] = {
404585,
},
["[DNT] Snowball Animation Controller Aura"] = {
404590,
},
["[DNT] Snowball Animation - Freeze"] = {
404596,
},
["[DNT] Snowball Animation - Rotate"] = {
404597,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT]"] = {
404598,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT]"] = {
404602,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT]"] = {
404608,
},
["[DNT] Specimen Tank Breakout Spawns"] = {
404609,
},
["Rezeptrattenausrüstung"] = {
404614,
},
["Undurchdringlicher Stein"] = {
404615,
404631,
},
["Spawn Guard [DNT]"] = {
404623,
},
["Schneidender Wirbelsturm"] = {
404626,
404630,
},
["Windelementar"] = {
404628,
},
["Schattenflamme aufladen"] = {
404632,
406719,
},
["[DNT] Wrathion Jump"] = {
404635,
},
["Elementarenergie entziehen"] = {
404642,
},
["Überschallschlag"] = {
404648,
404659,
404665,
404678,
},
["Hart Backbord"] = {
404654,
404675,
},
["[DNT] Cancel Pull Aura"] = {
404656,
},
["[DNT] Sabellian Jump"] = {
404668,
},
["Effervestas Rauchbombe"] = {
404671,
},
["Schwalbe packen"] = {
404674,
},
["Durchgang"] = {
404677,
404679,
404685,
},
["[DNT] Ride Serpent Drake"] = {
404682,
},
["Quest Hand in [DNT]"] = {
404684,
},
["[DNT] Cheat to Phase 2"] = {
404686,
},
["[DNT] Kid hold sled"] = {
404693,
},
["(DNT) Start Conversation (To Dragon Nests)"] = {
404701,
},
["Rücklauf"] = {
404711,
},
["[DNT] Void Cosmetics"] = {
404714,
},
["Ebyssian Cleanup - Wrathion [DNT]"] = {
404716,
},
["[DNT] Rage Cosmetics"] = {
404718,
},
["[DNT] Squirrel Missile"] = {
404719,
},
["Ebyssian Cleanup - Sabellian [DNT]"] = {
404720,
},
["Beschworene Flamme"] = {
404723,
},
["Knockback + 1 sec stun Self  [DNT]"] = {
404725,
},
["Azurstöße"] = {
404726,
},
["Dracthyr Bully Name Override [DNT]"] = {
404729,
},
["[DND] Forbidden Racing: Reach North Complete Credit"] = {
404730,
},
["Plötzlicher Aufwind"] = {
404737,
405215,
406025,
407255,
407256,
},
["Kataklysmus zermahlen"] = {
404740,
},
["AUTSCH!"] = {
404742,
},
["Instrument der Vergeltung"] = {
404752,
},
["Shimmermaw Trigger [DNT]"] = {
404761,
},
["Destroy [DNT]"] = {
404763,
413132,
},
["Giergetriebene Motivation"] = {
404764,
404802,
404804,
412656,
412657,
412658,
412660,
1242381,
1242382,
1242383,
1242384,
1242386,
},
["Feuer von Furorion"] = {
404766,
404767,
},
["Leerer Schlag"] = {
404769,
},
["Schnellkurs"] = {
404770,
404772,
404773,
404774,
404777,
404781,
404795,
},
["[DNT] Summon Flying Squirrel"] = {
404775,
},
["Vollstreckersturm"] = {
404778,
404782,
404785,
405428,
},
["Fyrakk nähert sich"] = {
404790,
421621,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["[DNT] Invis Tyr"] = {
404810,
},
["Seemannslied des Schreckens"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["Flüssig wie Wasser"] = {
404915,
},
["[DNT]Trigger Queen to Walk"] = {
404823,
},
["[DNT] Root Self Cancel (Sabellian)"] = {
404832,
},
["Gather Evidence [DNT]"] = {
404842,
},
["Windwiderstand"] = {
404853,
},
["Schaden verstärkt Geschwindigkeitsaura"] = {
404856,
},
["Sporenhirte"] = {
405727,
405728,
405729,
},
["Belligerent Dracthyr Ping [DNT]"] = {
404860,
},
["Schuhsturmschuhmerang"] = {
404862,
404888,
404893,
404895,
},
["[DNT] Updraft Trigger"] = {
404887,
},
["[DNT] Paint Pool"] = {
404918,
},
["Geysirsalve"] = {
404919,
404924,
404934,
},
["Kapitänspflichten"] = {
404922,
},
["Captain's Duty [DNT]"] = {
404926,
},
["Captain's Lament [DNT]"] = {
404927,
},
["Kapitänsrage"] = {
404932,
},
["Aufwärts streben"] = {
404933,
},
["Amethystrunenschloss"] = {
404937,
},
["[DNT]Conduit Stalker Visual Aura"] = {
404944,
},
["Zusätzliche Talentauswahl"] = {
404946,
},
["Verheerendes Verwunden"] = {
404947,
404951,
404978,
404979,
404980,
404981,
404982,
},
["Lavaebene"] = {
404950,
},
["Leitenden Forscher Sytorian beschwören"] = {
404952,
},
["[DNT] Root Self Cancel (Wrathion)"] = {
404956,
},
["Beben bei allen Spielercharakteren beenden"] = {
404964,
},
["[DNT] Salute Cancel (Talonstalker Kavia)"] = {
404965,
},
["[DNT] Throw Rock Vehicle"] = {
404968,
},
["Infusorsplitter werfen"] = {
404970,
},
["[DNT] Infuser Shard Impact"] = {
404971,
},
["Burst [DNT]"] = {
404974,
},
["[DNT] Cancel Rock Vehicle Aura"] = {
404976,
},
["Totem aktivieren"] = {
404989,
404991,
404992,
404993,
},
["Captain's Demise [DNT]"] = {
404994,
404997,
404999,
},
["Step 2A1 - Destroy Fire Portal Clue Conversation"] = {
405000,
},
["Step 2B - Grand Fire Portal Destroy Clue Conversation"] = {
405002,
},
["Schleimsauger 2000"] = {
405006,
405032,
405038,
405054,
405104,
405190,
405200,
405217,
},
["Voraxian beschwören"] = {
405007,
},
["Drachen herausziehen"] = {
405015,
},
["[DNT] Pull Kite Beam"] = {
405017,
},
["[DNT] Shaman Elemental Totem Vis"] = {
405021,
},
["Channel: Shadowlava [DNT]"] = {
405028,
},
["[DNT] Kite Explode"] = {
405035,
},
["[DNT] Kite Missile - 001"] = {
405039,
},
["Lodernder Aufstieg"] = {
405040,
405041,
},
["Instabile Essenz"] = {
405042,
405063,
407452,
408559,
412045,
413550,
1232578,
1292506,
},
["[DNT] Kite Missile - 002"] = {
405045,
},
["[DNT] Kite Missile - 003"] = {
405046,
},
["[DNT] Kite Missile - 004"] = {
405047,
},
["[DNT] Summon Wood Piece"] = {
405051,
},
["Aberrus Eingang RP Gespräch Szene 5"] = {
405052,
},
["Test Spell - DJT"] = {
405053,
},
["Aberrus Eingang RP Gespräch Szene 6"] = {
405060,
},
["Area Trigger: Player Placement [DNT]"] = {
405071,
},
["Umhüllung der Schattenflamme"] = {
405764,
405765,
405766,
},
["Verfaulender Hut"] = {
405081,
},
["Schwelende Wut"] = {
406144,
},
["[DNT] Play Scene - Raid Finale"] = {
405106,
412925,
},
["Glück des Beschwörers"] = {
405107,
405149,
405150,
405151,
405152,
405153,
405154,
405155,
405156,
405157,
405158,
405159,
405160,
405161,
405170,
405172,
405173,
405174,
405175,
405176,
405178,
405179,
405180,
405181,
405182,
405183,
},
["Krustenverhexung"] = {
406675,
},
["Metamorphes Serevitvorkommen"] = {
405120,
},
["Metamorphes Drakoniumvorkommen"] = {
405121,
},
["Flackernde Hochblume"] = {
405123,
},
["Flackernder Blasenmohn"] = {
405124,
},
["Flackerndes Steinbrich"] = {
405126,
},
["Flackernde Krümmrinde"] = {
405127,
},
["Metamorphes Vorkommen überladen"] = {
405131,
405140,
},
["Flackerndes Kraut überladen"] = {
405134,
},
["Kriegshundsinne"] = {
405136,
},
["Generic Aura"] = {
405139,
423908,
423909,
424991,
426791,
426792,
426794,
1226686,
1226687,
1226688,
1227008,
1227015,
},
["[DNT] Summon Chilled Squirrel"] = {
405145,
},
["Test Spell 1 [DNT]"] = {
405162,
415420,
1223653,
1231365,
},
["[DNT] Cosmetic State Dead"] = {
405186,
449719,
},
["[DNT] Play Scene - The Choosing"] = {
405188,
},
["[DNT] Portal Effect: Seat of the Aspects"] = {
405192,
},
["[DNT] Unstable Eruption"] = {
405195,
},
["[DNT] Credit: Portal taken to the Seat of the Aspects"] = {
405196,
},
["Zunehmendes Summen"] = {
405197,
},
["Kugel aktiviert"] = {
405201,
405202,
},
["Plüschbär"] = {
405204,
},
["Splitterschock"] = {
405207,
405213,
405214,
},
["[DNT] Mouse on Head"] = {
405208,
},
["[DNT] Intruders Become Aggressive (BRS)"] = {
405224,
},
["[DNT]Banish Nevroll"] = {
405234,
},
["Sytorian Death [DNT]"] = {
405239,
},
["Teleport to Reorient Player [DNT]"] = {
405254,
},
["Uraltes Portal: Die Verbotene Insel"] = {
405260,
},
["Gunst der Drachenschuppen"] = {
405261,
},
["Cancel Envoy Rep Buffs [DND]"] = {
405262,
},
["Gunst von Iskaara"] = {
405263,
},
["Gunst von Maruukai"] = {
405264,
},
["Gunst von Valdrakken"] = {
405265,
},
["Kill Credit: Shadowflame Spark [DNT]"] = {
405270,
},
["Angeln am widerwärtigen Bottich"] = {
405274,
},
["Arkaner Spalter"] = {
405281,
405341,
},
["Schnipp, schnipp!"] = {
405288,
},
["Widerwärtigen Bottich beschwören"] = {
405301,
},
["Patroclosa Dutiful Ping [DNT]"] = {
405302,
},
["s"] = {
405304,
},
["Erima schließt sich dem Gespräch an"] = {
405308,
},
["Phase: Not in Combat [DNT]"] = {
405309,
1218437,
},
["Totemermächtigung"] = {
405313,
},
["Squishable Aura [DNT]"] = {
405318,
},
["Passagiere 1 und 2 anpingen"] = {
405323,
},
["Dunkle Kunstfertigkeit"] = {
405327,
},
["Münzen gießen"] = {
405328,
},
["Unheilvolle Saat"] = {
405330,
},
["Bebendes Gebrüll"] = {
405332,
405336,
405349,
},
["Hold Shield [DNT]"] = {
405338,
},
["Tauren Name Change [DNT]"] = {
405339,
},
["Aggressive Felsviper"] = {
405342,
405344,
},
["Centaur Name Change [DNT]"] = {
405343,
},
["Smaragdgrüne Infusion"] = {
405352,
},
["Drop Shield [DNT]"] = {
405354,
},
["Scout Ping [DNT]"] = {
405357,
},
["Fliegt hoch!"] = {
405358,
},
["Lanceable [DNT]"] = {
405369,
405370,
1218595,
1218596,
1264504,
1264507,
},
["Arcane Appearance (DNT)"] = {
405373,
},
["Quests markieren und Kampagne überspringen"] = {
405374,
},
["[DNT] Ground Shadow Aura"] = {
405376,
},
["Kette senkt sich"] = {
405377,
405379,
405380,
405384,
405386,
405387,
405399,
405400,
405401,
405402,
405403,
405404,
},
["Teleport zur Verbotenen Insel"] = {
405381,
},
["Patroclosa Guilty Ping [DNT]"] = {
405382,
},
["Schattenflammenkontamination"] = {
406780,
},
["Unstillbare Wut"] = {
405407,
438041,
},
["Grünes Leuchten"] = {
405408,
},
["[DNT] Mushroom Visual"] = {
405411,
414597,
},
["Totem der Wasserfontäne"] = {
405417,
405647,
406756,
406759,
},
["Wasserdüse"] = {
405419,
},
["Blutrote Infusion"] = {
405421,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["Düstere Feuersbrunst"] = {
407293,
},
["Taktische Zerstörung"] = {
405438,
406202,
406205,
406354,
406356,
406361,
406457,
406512,
406678,
413378,
},
["Portalteleport"] = {
405442,
405443,
405445,
406803,
406808,
406810,
407306,
407307,
407308,
},
["Temporalinfusion"] = {
405446,
},
["Prismatische Infusion"] = {
405451,
},
["Steininfusion"] = {
405455,
},
["Drachenfeuerfallen"] = {
405459,
405466,
405731,
405736,
406539,
406704,
406709,
409480,
411188,
417223,
417225,
},
["Sprung 2"] = {
405463,
},
["Sprung 3"] = {
405464,
},
["Sprung 4"] = {
405465,
},
["Luft schnappen"] = {
405467,
},
["Im Kampf gefangen"] = {
405468,
},
["Steinwurmschlüpfling"] = {
405469,
},
["Rockworm Hatchling: Target Selector [DNT]"] = {
405472,
},
["Gauntlet Checker [DNT]"] = {
405475,
},
["Acid Spit: Target Selector [DNT]"] = {
405476,
},
["Rubinlicht"] = {
405477,
},
["[DNT] Ambergrease Visual"] = {
405479,
},
["Hilfe des grünen Drachenschwarms"] = {
405495,
},
["Rubinroter Drachenschwarm"] = {
405487,
},
["[DNT]Deactivate All Dragonfire Traps"] = {
405488,
},
["Flüchtige Galle"] = {
405492,
405586,
405600,
410019,
},
["[DNT] Disintegrate"] = {
405494,
},
["Obsidianlicht"] = {
405496,
},
["Schwarzer Drachenschwarm"] = {
405498,
},
["Rosie wählen"] = {
405506,
},
["Glibbi wählen"] = {
405523,
},
["Gregg wählen"] = {
405529,
},
["Monk Windwalker 10.1 Class Set 4pc"] = {
405544,
},
["Kriegerklassenset 10.1, Waffen, 4 Teile"] = {
410191,
},
["Rosie beschwören"] = {
405583,
405584,
},
["Gregg beschwören"] = {
405587,
405588,
},
["Glibbi beschwören"] = {
405589,
405590,
},
["Teile bergen"] = {
405592,
408136,
},
["Tiefgrünes Licht"] = {
405594,
},
["Magmaüberschuss"] = {
405595,
405596,
405676,
405678,
405679,
405689,
405690,
},
["Grüner Drachenschwarm"] = {
405598,
},
["Azurblaues Licht"] = {
405604,
},
["[DNT] Start Taxi Path"] = {
405605,
},
["Azurblauer Drachenschwarm"] = {
405606,
},
["Richter, Geschworener und Henker"] = {
405607,
406157,
453433,
1253175,
},
["Geringe Smaragdresonanz"] = {
405608,
},
["Bronzelicht"] = {
405609,
},
["Bronzener Drachenschwarm"] = {
405610,
},
["Geringe Azurresonanz"] = {
405611,
},
["Geringe Bronzeresonanz"] = {
405612,
},
["Geringe Rubinresonanz"] = {
405613,
},
["Münzziel"] = {
405614,
},
["Geringe Obsidianresonanz"] = {
405615,
},
["Ignaras Zorn"] = {
406585,
},
["Black Dragonflight Cover [DNT]"] = {
405624,
},
["Himmelskreischer"] = {
405625,
},
["Eierkorb"] = {
405628,
},
["Himmelskreischer einsetzen"] = {
405629,
},
["Rückkopplungsschleife"] = {
405633,
1270061,
1270062,
1270064,
},
["Illusorische Verzierung: Sporen"] = {
405658,
},
["Quests markieren und Kampagne überspringen – Ein gespaltener Hort"] = {
405662,
},
["Teleport zur Verbotenen Insel (Morqutdorf)"] = {
405664,
},
["ICR - Feuerkanalisierung"] = {
405666,
},
["Unnachgiebiger Hass"] = {
405670,
405681,
405685,
},
["Befehl: Eruption"] = {
405693,
405694,
},
["Nach Spielern suchen - 100 Meter - Überprüft Kanal"] = {
405700,
},
["Wirbelnde Schattenflamme"] = {
405709,
},
["Objekt in der Nähe"] = {
405703,
405725,
},
["[DNT] Kill Credit: Nest Pieces"] = {
405706,
405710,
405711,
405712,
405713,
},
["Geschenk von To'no"] = {
405714,
},
["Löschpulver halten"] = {
405715,
},
["Löschpulver werfen"] = {
405716,
},
["Gefäß mit Steinchen"] = {
405718,
},
["Stinkbombe der Niffen"] = {
405719,
405749,
405762,
},
["Hat Feuer gefangen!"] = {
405720,
},
["Urzeitlichen Stein brechen"] = {
405721,
405774,
405777,
405906,
408818,
},
["Grundlagen des Gürteltierrollers"] = {
405722,
},
["Vorwärtsbeschleunigung"] = {
408096,
408661,
},
["Triebwerksheulen"] = {
405726,
},
["Silberne Schmuckstücke der Hakkari anbieten"] = {
405730,
},
["Goldene Schmuckstücke der Hakkari anbieten"] = {
405732,
},
["Bronzefarbene Schmuckstücke der Hakkari anbieten"] = {
405733,
},
["Cannon Spawns [DNT]"] = {
405735,
405740,
405741,
405742,
405743,
405744,
405745,
},
["Lila Schmuckstücke der Hakkari anbieten"] = {
405738,
},
["Orangefarbene Schmuckstücke der Hakkari anbieten"] = {
405739,
},
["[DNT] Alexstrasza Advice Script"] = {
405753,
},
["Rollender Schub"] = {
405754,
},
["Impulsiver Satz"] = {
405755,
407755,
},
["Bananenbreitseite"] = {
405760,
405769,
405770,
406480,
406564,
406565,
406569,
406571,
406572,
406576,
406577,
406578,
406579,
406580,
406582,
406611,
406612,
406613,
406614,
406615,
406616,
406617,
406618,
406620,
406621,
406622,
406623,
406624,
406625,
406626,
406627,
406628,
406629,
406630,
406631,
406632,
406633,
},
["Carrying Body [DNT]"] = {
405782,
},
["Abwerfen!"] = {
405784,
},
["4 Feuer"] = {
405786,
},
["3 Feuer"] = {
405787,
},
["2 Feuer"] = {
405788,
},
["Stinkig!"] = {
405789,
},
["Blue Dragonflight Cover [DNT]"] = {
405792,
},
["1 Feuer"] = {
405793,
},
["Bronze Dragonflight Cover [DNT]"] = {
405794,
},
["Green Dragonflight Cover [DNT]"] = {
405796,
},
["Summon Boarders [DNT]"] = {
405797,
},
["Chest Cover [DNT]"] = {
405800,
},
["Urzeitlichen Stein herausziehen"] = {
405805,
406002,
},
["Kaboom! (DNT)"] = {
405806,
},
["Shaohaos Lektion - Zorn"] = {
405807,
},
["Shaohaos Lektion - Zweifel"] = {
405808,
},
["Shaohaos Lektion - Angst"] = {
405809,
},
["Shaohaos Lektion - Verzweiflung"] = {
405810,
},
["[DNT] Disperse Shadowflame"] = {
405811,
405895,
},
["Golems beleben"] = {
405812,
405816,
405877,
405878,
408194,
},
["Sayges dunkles Schicksal"] = {
405815,
},
["[DNT] Ring Visual"] = {
405818,
},
["Aufgeladenes Schlitzen"] = {
405824,
1236348,
},
["[DNT] Whelp - Bronze"] = {
405836,
},
["[DNT] Whelp - Blue"] = {
405837,
},
["[DNT] Whelp - Green"] = {
405838,
},
["[DNT] Whelp - Red"] = {
405839,
},
["[DNT] Totem Despawn"] = {
405841,
413722,
},
["Gefäß mit Steinchen beschwören"] = {
405842,
411946,
411968,
411970,
411971,
},
["Krug beschwören"] = {
405843,
},
["[DNT] Whelp Daycare - Whelp Racing - Bronze - Launch (OJF)"] = {
405844,
},
["[DNT] Whelp Daycare - Whelp Racing - Blue - Launch (OJF)"] = {
405845,
},
["[DNT] Whelp Daycare - Whelp Racing - Green - Launch (OJF)"] = {
405846,
},
["[DNT] Whelp Daycare - Whelp Racing - Red - Launch (OJF)"] = {
405848,
},
["Geschenkmarke"] = {
405853,
},
["[DNT] Has Thrown Jar of Gravel Recently"] = {
405855,
},
["Komplimente machen"] = {
405857,
},
["Give Need to Self + Emote [DNT]"] = {
405859,
406107,
},
["Egg Basket WD"] = {
405864,
},
["Egg Basket VD"] = {
405865,
},
["Egg Basket PD"] = {
405866,
},
["Wasser abwerfen"] = {
405872,
},
["[DNT] Periodic Summon"] = {
405875,
},
["Jump Aura [DNT]"] = {
405880,
405881,
},
["Partie verlassen"] = {
405882,
},
["Drachenfeuerfalle aktivieren"] = {
405883,
405884,
405891,
405912,
406130,
411125,
},
["Rolling Out End Callout (DNT)"] = {
405897,
},
["Agrul beschwören"] = {
405898,
405899,
407152,
407153,
408819,
408820,
},
["Persii"] = {
405901,
},
["[DNT] Summon Area Denial"] = {
405903,
},
["[DNT] Periodic Summon Area Denial"] = {
405904,
},
["Windblick"] = {
405907,
},
["Rooted (DNT)"] = {
405910,
},
["Siechende Verwundbarkeit"] = {
405914,
413597,
},
["Create Phial of Elemental Chaos Q1 (DNT)"] = {
405916,
},
["Chronotasche"] = {
405924,
405927,
},
["[DNT]Golem Dissolve In"] = {
405928,
},
["[DNT] Smelly Location Visual"] = {
405932,
},
["Create Sheridon Hastle Effects  [DNT]"] = {
405935,
},
["Socrethars List"] = {
405936,
},
["Kollabierte Schatten"] = {
405939,
},
["Brodelnder Sturzflug"] = {
405961,
406059,
},
["Temporales Abscheren"] = {
405944,
},
["Schutze unterbrechen"] = {
405949,
},
["Technik der Sargerei"] = {
405955,
},
["Drachenfeuerfalle entschärfen"] = {
405956,
},
["Flame Trail [DNT]"] = {
405958,
},
["Voraussicht der Ahnen"] = {
405960,
},
["Schmutzatem"] = {
405962,
},
["[DNT] Rare Announce"] = {
405964,
405973,
405975,
405978,
405979,
405980,
405981,
405982,
405983,
405984,
405985,
405986,
405987,
405988,
405989,
405990,
},
["Abandon (DNT)"] = {
405966,
406117,
406181,
408456,
409336,
409407,
457960,
1290778,
},
["Geflügelter Sprung"] = {
405967,
},
["Schuppenblocken"] = {
405969,
},
["Trümmerwurf"] = {
405976,
},
["[DNT] Unearthed Smelly Visual"] = {
405977,
406037,
406039,
406040,
406048,
407626,
},
["[DNT] Carrying Sack"] = {
405991,
465013,
},
["Create Charged Phial of Alacrity Q1 (DNT)"] = {
406003,
},
["Create Phial of Tepid Versatility Q2 (DNT)"] = {
406004,
},
["Create Phial of the Eye in the Storm Q2 (DNT)"] = {
406005,
},
["Create Phial of Still Air Q2 (DNT)"] = {
406006,
},
["Create Phial of Icy Preservation Q2 (DNT)"] = {
406007,
},
["Create Iced Phial of Corrupting Rage Q2 (DNT)"] = {
406008,
},
["Create Phial of Charged Isolation Q2 (DNT)"] = {
406009,
},
["Create Phial of Static Empowerment Q2 (DNT)"] = {
406010,
},
["Create Phial of Glacial Fury Q2 (DNT)"] = {
406011,
},
["Create Phial of Elemental Chaos Q2 (DNT)"] = {
406012,
},
["Create Charged Phial of Alacrity Q2 (DNT)"] = {
406013,
},
["Create Phial of Tepid Versatility Q3 (DNT)"] = {
406014,
},
["Create Phial of the Eye in the Storm Q3 (DNT)"] = {
406015,
},
["Create Phial of Still Air Q3 (DNT)"] = {
406016,
},
["Create Phial of Icy Preservation Q3 (DNT)"] = {
406017,
},
["Create Iced Phial of Corrupting Rage Q3 (DNT)"] = {
406018,
},
["Create Phial of Charged Isolation Q3 (DNT)"] = {
406019,
},
["Create Phial of Static Empowerment Q3 (DNT)"] = {
406020,
},
["Create Phial of Glacial Fury Q3 (DNT)"] = {
406021,
},
["Create Phial of Elemental Chaos Q3 (DNT)"] = {
406022,
},
["Create Charged Phial of Alacrity Q3 (DNT)"] = {
406023,
},
["Air Rune [DNT]"] = {
406028,
},
["Rune Lock Aura Clear All [DNT]"] = {
406030,
406063,
},
["Urzeitliches Juweliersset"] = {
406032,
},
["[DNT] Shell"] = {
406033,
},
["Urzeitlicher Amboss"] = {
406034,
},
["Felsbrocken zerschmettern"] = {
406036,
406038,
},
["[DNT] Activate"] = {
406042,
},
["[DNT] Trigger VFX"] = {
406044,
406060,
},
["Earth Rune [DNT]"] = {
406045,
},
["Fire Rune [DNT]"] = {
406046,
},
["Water Rune [DNT]"] = {
406047,
},
["Angreifender Felswurm"] = {
406049,
},
["[DNT] Fire Storm Boss Cosmetic Idle"] = {
406050,
},
["[DNT] Wind Gust"] = {
406051,
},
["[DNT] Smelly Location Agrul Ping"] = {
406052,
},
["Stinkendes Ding beschwören"] = {
406053,
},
["Wounded [DNT]"] = {
406056,
410173,
},
["[DNT] Totem Summon"] = {
406070,
},
["[DNT] Summon Weekly (ZCS)"] = {
406071,
},
["[DNT] Summon Bogg (ZCS)"] = {
406072,
},
["Dig Complete - ALL [DNT]"] = {
406075,
},
["Gefunden im All"] = {
406076,
1288240,
},
["Grundlagen des Himmelskreischers"] = {
406079,
},
["Schneller Aufstieg"] = {
406080,
},
["Position halten"] = {
406081,
},
["Gleiterflügel aufspannen"] = {
406082,
},
["[DNT] Launch Quest: Heritage Armors"] = {
406085,
},
["Wolf zügeln"] = {
406087,
406088,
406090,
406096,
413257,
},
["Air Marker [DNT]"] = {
406089,
},
["Earth Marker [DNT]"] = {
406091,
},
["Fire Marker [DNT]"] = {
406092,
},
["Water Marker [DNT]"] = {
406093,
},
["Federkiel ermächtigen"] = {
406094,
},
["Rune Lock Aura Set Up [DNT]"] = {
406097,
},
["Ping für Agrul zum Zielort bewegen"] = {
406103,
},
["Hier graben!"] = {
406104,
},
["Hilfreicher Drogbar"] = {
406105,
},
["Azuregos Arrives (DNT)"] = {
406115,
},
["[DNT] Tracking Quest: Human Heritage"] = {
406118,
},
["[DNT] Tracking Quest: Orc Heritage"] = {
406119,
},
["[DNT] Tracking Quest: Goblin Heritage"] = {
406121,
},
["[DNT] Tracking Quest: Worgen Heritage"] = {
406122,
},
["[DNT] Tracking Quest: Tauren Heritage"] = {
406123,
},
["Dampfend"] = {
406124,
},
["[DNT] Tracking Quest: Gnome Heritage"] = {
406126,
},
["[DNT] Tracking Quest: Blood Elf Heritage"] = {
406127,
},
["[DNT] Tracking Quest: Dwarf Heritage"] = {
406128,
},
["Schreckliche Illusion"] = {
406133,
},
["[DNT] Loot Specialist Spawn Visual"] = {
406134,
},
["Feuer kanalisieren"] = {
406138,
},
["Gestohlene Beute!"] = {
406142,
473536,
},
["Untersucht Beute"] = {
406143,
},
["Schattenlavaschlag"] = {
406332,
},
["KC: Papers 1 [DNT]"] = {
406148,
},
["KC: Papers 2 [DNT]"] = {
406149,
},
["KC: Papers 3 [DNT]"] = {
406150,
},
["Verdammnisflammen"] = {
406151,
406322,
},
["Herz des Kreuzfahrers"] = {
406154,
},
["Lehren des Lichts"] = {
406156,
},
["Göttliche Hilfstruppe"] = {
406158,
},
["Lavavortex"] = {
406160,
},
["Drachenschuppenkatalogisierungskamera"] = {
406174,
406175,
406176,
},
["Zeithieb"] = {
406183,
},
["[DNT] Talking Head Conversation Step 1"] = {
406184,
},
["Schattenflammenschutz"] = {
406201,
},
["[DNT] Air Storm Boss Cosmetic Idle"] = {
406203,
},
["[DNT] Talking Head Conversation Step 2"] = {
406204,
406216,
},
["[DNT] Talking Head Conversation Step 20"] = {
406211,
},
["Heilender Ausbruch"] = {
406217,
},
["Scene Over [DNT]"] = {
406223,
406239,
406245,
},
["[DNT] Water Storm Boss Cosmetic Idle"] = {
406230,
},
["Bone Attachment Aura [DNT]"] = {
406232,
},
["[DNT] Scenario Abandon"] = {
406235,
},
["[DNT] Abandon HAO Q01 Clean-up"] = {
406236,
},
["S1 - Battle RP Starts, Boss Conversation"] = {
406249,
},
["Evidence Marker [DNT]"] = {
406256,
},
["[DNT] Whelp Tag Aura"] = {
406270,
},
["[DNT] Tag Perimeter"] = {
406271,
},
["Welplingsflucht"] = {
406274,
406602,
},
["[DNT] Summon Obsidian Hatchling"] = {
406277,
},
["Auf Weltbeuteobjekt klicken"] = {
406278,
},
["[DNT] Feeding"] = {
406281,
407333,
407334,
407335,
407336,
},
["Traumeruption"] = {
406282,
418095,
418113,
418114,
433832,
},
["Charged Whirl [DNT]"] = {
406285,
406339,
},
["[DNT] Endless Recompense"] = {
406290,
},
["[DNT] Lose/Gain Clothes Sound"] = {
406292,
},
["Turnierwertung erhalten"] = {
406293,
},
["Create Circle [DNT]"] = {
406296,
},
["Drachenfeuerenergie"] = {
406309,
},
["Fruchtige Dracthyrdelikatesse"] = {
406312,
410188,
},
["[DNT] Djaradin Elder Energy Color Override"] = {
406316,
},
["Kross gebraten"] = {
406319,
406821,
},
["[DNT]Djaradin Elder Energy Power Up Visual"] = {
406320,
},
["Portal Detonation [DNT]"] = {
406323,
406340,
},
["[DNT] Cancel Terrified!"] = {
406325,
},
["Portal 01 Scene [DNT]"] = {
406327,
406462,
},
["Portal 02 Scene [DNT]"] = {
406328,
406463,
},
["Portal 03 Scene [DNT]"] = {
406329,
406464,
},
["Ancestor Ghost Visual"] = {
406331,
},
["Q04 - Asche auf Feuer"] = {
406335,
412518,
},
["[DNT] Earth Storm Boss Cosmetic Idle"] = {
406337,
},
["[DNT] Summon Azure Hatchling"] = {
406341,
},
["[DNT] DEBUG - Break Chain"] = {
406353,
},
["Totem Missiles [DNT]"] = {
406355,
406379,
},
["[DNT] DEBUG - Ignara Flight Paths"] = {
406371,
},
["Meisterschaft: Zeitwanderer"] = {
406380,
},
["Core Beams [DNT]"] = {
406386,
},
["[DNT] Summon Emerald Hatchling"] = {
406387,
},
["[DNT] Summon Bronze Hatchling"] = {
406388,
},
["[DNT] Summon Ruby Hatchling"] = {
406389,
},
["Driftbeweglichkeit"] = {
406392,
},
["[DNT] Elemental Projection Despawn Visual"] = {
406394,
},
["[DNT] Helped Moth"] = {
406403,
},
["Olfaktorische Verteidigung"] = {
406404,
406405,
406406,
406407,
},
["[DNT] Choose Fire"] = {
406409,
},
["[DNT] Choose Air"] = {
406410,
},
["[DNT] Choose Earth"] = {
406411,
},
["[DNT] Choose Water"] = {
406412,
},
["Partikel der Auslöschung"] = {
406416,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["Erbe von Haus Windläufer"] = {
406425,
406449,
},
["Zermalmender Einschlag"] = {
406431,
406806,
},
["[DNT] Balloon Ride End"] = {
406437,
},
["Räuchersteakrationen"] = {
406450,
},
["Remove Meat Aura [DNT]"] = {
406451,
},
["Rommens außergewöhnliches Festmahl"] = {
406453,
},
["Remove Feast Aura [DNT]"] = {
406456,
},
["Eindringlinge entfernen"] = {
406467,
406848,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["Sonne des schwarzen Lochs"] = {
406472,
406473,
406474,
406475,
406482,
406486,
406503,
406654,
406658,
406665,
406668,
406672,
406673,
411679,
},
["Scharlachrote Rüstung"] = {
406476,
},
["Verheerende Sprünge"] = {
406478,
406493,
406499,
406500,
},
["Set Health 50%, No Regen - Self [DNT]"] = {
406483,
},
["Ermutigender Freund"] = {
406485,
406542,
},
["Liebevoller Freund"] = {
406487,
406496,
406553,
},
["Wütender Freund"] = {
406488,
406584,
},
["Feinschmeckerfreund"] = {
406489,
406548,
},
["Bananenbomber"] = {
406495,
},
["[DNT] Summoned Hozen Pirate Cosmetic Aura"] = {
406501,
},
["Handy Stalactite [DND]"] = {
406502,
407481,
},
["10.1 Campaign -  Ch2 - Q1 - Kill Credit - Kickoff conversation"] = {
406505,
},
["Arkane Vereinigung"] = {
406510,
},
["Schmeckt Blei!"] = {
406513,
},
["[DNT] Have Stolen"] = {
406515,
},
["Schreckensrisse"] = {
406516,
407196,
407198,
407199,
407200,
},
["Schreckensriss"] = {
406517,
406525,
407046,
411926,
},
["[DNT] Wave Event Area Trigger Aura"] = {
406520,
447069,
464151,
1288039,
1288148,
1288352,
1288426,
1295801,
1295802,
},
["[DND] Riding Sled"] = {
406521,
},
["Azurangriff"] = {
406529,
},
["Essenz der Zeit"] = {
406533,
},
["Azurermächtigt"] = {
406534,
},
["Höhlengeröllwurf"] = {
406535,
},
["S4 - Abgeschlossen"] = {
406536,
},
["[DNT] I'm on a Boat"] = {
406540,
425827,
426006,
},
["[DNT] Ping Boat"] = {
406546,
425828,
1216440,
},
["[DNT]Pipe Beams"] = {
406551,
},
["[DNT] Disembark"] = {
406552,
425831,
426002,
},
["Timeline Scene [DNT]"] = {
406563,
419135,
},
["Dragon Breath [DNT]"] = {
406574,
406575,
},
["Brennendes Miasma"] = {
406587,
},
["Ignara rufen (Norden)"] = {
406590,
},
["Ignara rufen"] = {
406591,
},
["Ruinöses Schmelzen"] = {
408070,
},
["Türschaden"] = {
406595,
},
["FX Testing - Aura State - Max A"] = {
406596,
},
["Azurregeneration"] = {
406598,
},
["Schutz des Erdwächters"] = {
410728,
410729,
410730,
},
["[DNT] Bronze Tag Perimeter"] = {
406603,
},
["Uralte Erinnerungen der Schmiedekunst"] = {
406604,
407191,
},
["Feindselige Flugzone"] = {
406608,
},
["Prahltafeln der Djaradin"] = {
406635,
406711,
406726,
},
["[DNT] Power Drain Visual"] = {
406619,
},
["[DNT] P2 Exit"] = {
406636,
},
["[DNT] Have Disguise"] = {
406638,
},
["Leidensquell"] = {
406640,
},
["[DNT] Remove Disguise"] = {
406645,
442321,
},
["Templerstöße"] = {
406646,
406648,
406656,
406693,
408275,
1266331,
},
["[DNT] Give Disguise"] = {
406649,
},
["Uukwut"] = {
406652,
406666,
},
["[DNT] Ping Footsoldier"] = {
406655,
},
["Abprallender Pyroklast"] = {
406659,
},
["Die Dicke"] = {
406681,
406691,
},
["10.1 - Professions - Blacksmithing - Legendary - Unlearn Crafter Legendary Recipe"] = {
406684,
},
["Reset Phase [DNT]"] = {
406700,
408527,
408701,
408874,
408877,
408879,
408880,
408882,
408884,
408890,
408892,
408895,
408896,
408898,
424837,
425854,
441499,
1217098,
},
["Check for Players - 100 Yards"] = {
406702,
406703,
},
["Construct (DNT)"] = {
406707,
},
["Bediensteten beschwören"] = {
406708,
},
["Spawn Boss [DNT]"] = {
406710,
},
["Die Siegerin"] = {
406713,
},
["Abenteurer beschwören"] = {
406733,
},
["Aus dem All"] = {
406734,
407521,
411215,
1234552,
1234553,
1248181,
1255271,
1304198,
1304199,
},
["Drachenseele enthüllen"] = {
406737,
},
["[DNT] Sequenced Conversation"] = {
406738,
1292423,
1294950,
},
["[DNT] Arcane Teleport"] = {
406739,
},
["[DNT] First Taunt"] = {
406740,
},
["[DNT] Second Taunt"] = {
406741,
},
["[DNT] Third Taunt"] = {
406742,
},
["[DNT] Despawn Djaradin Elder World Bosses"] = {
406751,
},
["Magmakugel"] = {
406757,
408517,
412161,
},
["Bestie beschwören"] = {
406758,
406760,
},
["[DNT] Arcane Barrier"] = {
406763,
408695,
},
["Open Window: Cave Dive Root [DNT]"] = {
406773,
},
["Fliegender Geistertritt"] = {
406774,
406775,
406776,
},
["Wachsende Aggressivität"] = {
406778,
},
["[DNT] Arcane Spheres"] = {
406781,
1217230,
},
["Erdprimalist kanalisiert"] = {
406786,
412167,
412590,
412605,
},
["Eierkorb SD"] = {
406787,
},
["Epilogue Scene (DNT)"] = {
406790,
},
["Uralte Erinnerungen"] = {
406791,
},
["Etwas trainiert"] = {
406796,
},
["Fokus des Raubtiers"] = {
406798,
406802,
448691,
448698,
},
["Larry-Test"] = {
406805,
},
["Ziemlich trainiert"] = {
406812,
},
["Extrem trainiert"] = {
406816,
411222,
},
["Geschmolzene Gezeiten"] = {
406817,
406818,
406819,
406820,
406822,
},
["EOB Blocker"] = {
406825,
},
["Rückkehr"] = {
406826,
406827,
406828,
411584,
},
["S2 - Wrathion/Sabellian Banter A"] = {
406829,
},
["S3 - Wrathion/Sabellian Banter B"] = {
406830,
},
["S3 - Wrathion/Sabellian Banter C"] = {
406831,
},
["S4 - Wrathion/Sabellian Banter D"] = {
406832,
},
["Rächender Zorn"] = {
406835,
1241958,
},
["Handy Hook [DND]"] = {
406836,
407114,
408010,
},
["Zeichen eines Champions"] = {
406837,
},
["Feuerprimalist kanalisiert"] = {
406838,
412175,
412211,
412584,
},
["Wrathion Swoop - Kill Credit"] = {
406839,
},
["Handhold Mark [DND]"] = {
406841,
},
["[DND] Check Nearby Handhold Marks"] = {
406842,
},
["[DND] Remember Handhold Mark"] = {
406843,
406845,
406846,
},
["[DND] Forget Handhold Marks"] = {
406844,
},
["Negative Rückkopplung"] = {
406847,
410917,
410918,
},
["Schlachtfeld"] = {
406850,
406959,
406960,
415217,
415218,
415219,
415220,
417859,
420733,
},
["Durchdringungslager WQ Gespräch 02"] = {
406853,
},
["Durchdringungslager WQ Gespräch 03"] = {
406855,
},
["[DNT] Smell Choices Active"] = {
406856,
},
["[DNT] Cancel Phase Aura"] = {
406857,
},
["Passagier 4 anpingen"] = {
406867,
},
["[DNT] Sniff - No Targets"] = {
406877,
},
["Entflammende Präsenz"] = {
406879,
406885,
},
["[DNT] Summon Kelp Elemental"] = {
406880,
},
["[DNT] Summon Lasher"] = {
406881,
417629,
},
["[DNT] Summon Mechanical"] = {
406882,
},
["[DNT] Summon Badger"] = {
406883,
},
["[DNT] Summon Sulfur Worm"] = {
406884,
},
["Jadefeuerakkord"] = {
406888,
},
["Wilde Wogen"] = {
406890,
},
["[DNT] Close to Smell"] = {
406892,
},
["[DNT] Close to Smell 2"] = {
406893,
},
["Self-Kill [DNT]"] = {
406894,
472284,
},
["Regeneratives Chitin"] = {
406907,
},
["[DNT] Rune Effect"] = {
406912,
},
["Event if LQ07 Q03b/04 Both Accepted [DNT]"] = {
406913,
},
["Entzünden!"] = {
406914,
},
["[DNT] Kill Credit: Clue"] = {
406932,
},
["[DNT] Paint Pool Green"] = {
406948,
},
["Rot angemalt"] = {
406950,
},
["[DNT] Paint Pool Red"] = {
406952,
},
["[DND] Envoy Task Timer"] = {
406955,
},
["[DND] Envoy Task Timer Visible"] = {
406956,
},
["Zeitwege"] = {
406958,
406961,
409965,
410085,
412730,
413071,
413163,
413164,
413186,
413197,
413201,
413325,
413392,
413642,
414383,
415787,
415804,
415806,
415808,
417407,
417470,
417471,
417483,
417502,
417865,
419943,
420020,
420738,
420773,
421079,
424299,
454826,
},
["Flüchtigen Elementartrank der ultimativen Macht herstellen"] = {
406966,
406967,
406968,
},
["Armbrustfeuer"] = {
406969,
406976,
411711,
411712,
411871,
},
["[DNT] Coalescing Soul"] = {
406987,
},
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["Sternschnuppengeschoss"] = {
407003,
},
["Automatisierte Verteidigungskugel beschwören"] = {
407004,
},
["Polaritätsbombe mit Zielhilfe"] = {
407006,
},
["Energischer Windstoß"] = {
407009,
},
["Verbotene Flunder"] = {
407018,
},
["Kill Credit to Tap List [DNT]"] = {
407021,
},
["[DNT] Play Scene - UEP"] = {
407022,
413090,
},
["Lodernder Feuersturm"] = {
407219,
},
["Klebrige Teerbombe"] = {
407028,
407031,
407032,
407033,
},
["Wut der Zaqali"] = {
407030,
},
["Ambra beschwören"] = {
407034,
},
["In der Leere verborgen"] = {
407036,
410200,
},
["Von der Realität berührt"] = {
407037,
411518,
},
["(DNT) Scouting Scope"] = {
407038,
},
["Schatten ermächtigen"] = {
407039,
},
["Kauterisierendes Gebet"] = {
407041,
},
["Knatzel abschießen"] = {
407045,
},
["[DNT] Summon Smelly Bag"] = {
407052,
414398,
},
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["Ehrfürchtige Flammen"] = {
407060,
407061,
},
["Zutat halten"] = {
407064,
1276069,
},
["Lichtrausch"] = {
407065,
407067,
1263800,
1263801,
1263802,
1263804,
},
["Strahlen der Pein"] = {
407068,
407069,
},
["Q04 - Inspect Broken Spear - Kill Credit"] = {
407070,
},
["Q04 - Inspect Pile of Ashes - Kill Credit"] = {
407071,
},
["Q04 - Help Bury Centaur - Kill Credit"] = {
407072,
},
["Tracking Quest [DNT]"] = {
407075,
407076,
407078,
407079,
407083,
407084,
441842,
441843,
465734,
},
["Tapferen Shikaar begraben"] = {
407081,
},
["Erinnerungen eines Schmieds"] = {
407082,
},
["Karitativer Cheddar"] = {
407515,
},
["Hinterhaltstart 001"] = {
407091,
},
["Hinterhaltende 001"] = {
407094,
},
["(DNT) Carrying Crate"] = {
407103,
},
["[DNT] Summon Rock Worm"] = {
407104,
},
["[DNT] Runestone"] = {
407113,
},
["Shadowflame RP bolt [DNT]"] = {
407115,
},
["[DND] Sheathe Grappling Hook"] = {
407117,
},
["[DND] Grappling Hook Visual"] = {
407118,
},
["[DND] Launch Grappling Hook"] = {
407119,
},
["Drachengeschmiedete Rüstung"] = {
407127,
},
["Drop Sword [DNT]"] = {
407128,
},
["Drop Helmet [DNT]"] = {
407133,
},
["S1 - Battle RP Set Up - Credit"] = {
407135,
},
["Drop Breastplate [DNT]"] = {
407136,
},
["[DNT] RTC - TSC"] = {
407138,
},
["Drop Shoulder [DNT]"] = {
407139,
},
["Drop Gloves [DNT]"] = {
407141,
},
["Drachengeschmiedete Waffen"] = {
407143,
},
["Vorwitziges Bernpelzjunges"] = {
407145,
},
["[DNT] Tracking Quest Check"] = {
407151,
},
["[DNT] Test Sound VO with Stereo Sweetener"] = {
407155,
},
["[DND] Special Handhold"] = {
407158,
},
["Seuchenrückgewinnung"] = {
407159,
},
["Rauschende Finsternis"] = {
407160,
410984,
},
["Makellos verdichteter Dracothyst"] = {
407161,
},
["Hinterhaltstart 002"] = {
407162,
},
["Stinkblase werfen"] = {
407163,
407190,
407349,
407352,
407423,
407425,
407435,
407438,
},
["Hinterhaltende 002"] = {
407164,
},
["Inspirierter Ordnungsrekalibrator"] = {
407170,
},
["10.1 - Professions - Engineering - Legendary - Unlearn Crafter Legendary Recipe"] = {
407171,
},
["[DNT] Ping Wave Controller (Start)"] = {
407172,
},
["Teleport zum Kristallsangwald"] = {
407175,
},
["Erinnerung eines Juwelenschleifers"] = {
407178,
},
["Erinnerung eines Ingenieurs"] = {
407179,
},
["Stinkblase fangen"] = {
407183,
407350,
407424,
407436,
},
["Taukappe werfen"] = {
407184,
},
["Kill Credit Backup [DNT]"] = {
407185,
},
["Kill Credit: Wave Start [DNT]"] = {
407188,
},
["Uralte Erinnerungen der Juwelierskunst"] = {
407194,
},
["Uralte Erinnerungen der Ingenieurskunst"] = {
407195,
},
["Kerzenhalter"] = {
407206,
},
["[DNT] Mushrooms in Box Visual"] = {
407209,
},
["Griff der Kralle"] = {
407211,
407212,
407230,
},
["[DNT] Total Progress"] = {
407224,
},
["[DNT] 1 Current Bounces"] = {
407225,
},
["[DNT] Carrying Black Egg"] = {
407227,
},
["[DNT] Cancel Carrying Black Egg"] = {
407228,
},
["[DNT] Award Credit"] = {
407229,
},
["[DNT] Carrying Obsidian Hatchling"] = {
407231,
},
["[DNT] Cancel Carrying Black Egg + Summon"] = {
407232,
},
["Teleport nach Theramore"] = {
407233,
},
["Verdächtige Sporen"] = {
407237,
407240,
407241,
},
["[DNT] Bunny Periodic Backup Check"] = {
407238,
},
["[DNT] Client Scene: EEE"] = {
407239,
},
["Gunst der Aspekte"] = {
407243,
},
["Bananenwirbel"] = {
407250,
1240350,
},
["Kill Credit: Wave Complete [DNT]"] = {
407252,
},
["[DNT] Carrying Red Egg"] = {
407266,
},
["[DNT] Cancel Carrying Red Egg"] = {
407267,
},
["[DNT] Carrying Ruby Hatchling"] = {
407268,
},
["Event if LQ07 Q06 Ready to Turn in [DNT]"] = {
407269,
},
["[DNT] Cancel Carrying Red Egg + Summon"] = {
407270,
},
["[DNT] Carrying Bronze Egg"] = {
407271,
},
["[DNT] Carrying Green Egg"] = {
407272,
},
["[DNT] Carrying Blue Egg"] = {
407273,
},
["[DNT] Cancel Carrying Bronze Egg"] = {
407274,
},
["Befreundet mit Beutebucht"] = {
407275,
},
["[DNT] Cancel Carrying Green Egg"] = {
407276,
},
["[DNT] Cancel Carrying Blue Egg"] = {
407277,
},
["[DNT] Carrying Bronze Hatchling"] = {
407278,
},
["[DNT] Carrying Emerald Hatchling"] = {
407279,
},
["[DNT] Carrying Azure Hatchling"] = {
407280,
},
["[DNT] Cancel Carrying Bronze Egg + Summon"] = {
407281,
},
["[DNT] Cancel Carrying Green Egg + Summon"] = {
407282,
},
["[DNT] Cancel Carrying Blue Egg + Summon"] = {
407283,
},
["[DNT] Garrison: Fix-Up Script"] = {
407286,
},
["Wilder Dolchfächer"] = {
407289,
},
["Wrathion Walkaway - Kill Credit"] = {
407291,
},
["Leave Vehicle Ping Summons [DNT]"] = {
407301,
},
["Cosmetic - Void Elemental Spawn [DNT]"] = {
407305,
},
["Zaralekleuchtklette"] = {
407319,
},
["[DNT] Pressure Plate Activated"] = {
407322,
},
["Zaralekleuchtstaub"] = {
407326,
},
["[DNT] Push Loot Key"] = {
407342,
409017,
},
["[DNT] Fenris Isle"] = {
407344,
},
["[DNT] 2 Current Bounces"] = {
407353,
},
["Babymagmaklaue zertreten"] = {
407355,
},
["Babymagmaklauenaura"] = {
407356,
},
["Stasis [DNT]"] = {
407358,
},
["[DNT] Update"] = {
407360,
407727,
418111,
421584,
},
["S2 - Erdportal 1 - Öffnen"] = {
407361,
},
["S3 - Feuerportal 1 - Öffnen"] = {
407362,
},
["S3 - Feuerportal 2 - Öffnen"] = {
407363,
},
["Unberechenbarer Überrest"] = {
407364,
},
["S3 - Feuerportal 3 - Öffnen"] = {
407365,
},
["[DNT] Debug Nelth Phase"] = {
407374,
},
["Kill Credit: Shield 1 [DNT]"] = {
407375,
},
["Unterhaltung mit Voraxian"] = {
407376,
407384,
407386,
407387,
},
["Kill Credit: Shield 2 [DNT]"] = {
407377,
},
["Sturmritt"] = {
407378,
},
["Waldläufer beschwören"] = {
407380,
407383,
},
["Flammenritt"] = {
407381,
},
["Ende des Kosh'harg"] = {
407382,
},
["Erdritt"] = {
407385,
},
["Destroy Quest Item: Renown 11 (Forbidden Reach)"] = {
407388,
},
["Cataloger's Camera [DNT]"] = {
407392,
},
["[DNT] Kite Piece Invis"] = {
407394,
},
["[DNT]Trigger Cinnam to Walk"] = {
407397,
},
["Reinigungsritual"] = {
407402,
408171,
},
["[DNT] Slow 60%"] = {
407403,
},
["[DNT] 3 Current Bounces"] = {
407427,
},
["[DNT] 4 Current Bounces"] = {
407439,
},
["Left [DNT]"] = {
407443,
},
["Center [DNT]"] = {
407444,
},
["Right [DNT]"] = {
407445,
},
["Honeypelt Hold Out Bait - Cosmetic"] = {
407447,
},
["Remove Visual [DNT]"] = {
407449,
},
["Herben Köder nehmen"] = {
407451,
},
["[DNT] Award Credit 2"] = {
407454,
},
["[DNT] Ping Emberthal 5"] = {
407456,
},
["Q07a - Relic Name Override"] = {
407458,
},
["Q07a - Relic 1 - Kill Credit"] = {
407459,
},
["Q07a - Relic 2 - Kill Credit"] = {
407460,
},
["Q07a - Relic 3 - Kill Credit"] = {
407461,
},
["Water Wieldin' Inhibit [DNT]"] = {
407462,
},
["(DNT) Breadcrumb Blocker"] = {
407463,
},
["Titan Vault Personal Phase 2"] = {
407473,
},
["Despawn Personal Phase 2"] = {
407474,
},
["[DND] Fade To Black and Teleport to Caldera"] = {
407482,
},
["Vernichtender Rucksack"] = {
407483,
407695,
},
["Perky Amberfur Pup: Target Selector [DNT]"] = {
407484,
},
["Obnoxious Assault [DNT]"] = {
407485,
},
["[DNT] Unlock"] = {
407489,
410846,
463756,
},
["Welpenangriff"] = {
407490,
},
["[DNT] Lock Chest"] = {
407494,
},
["[DNT] Complete Tutorial"] = {
407495,
},
["[DNT] Periodic Say Random"] = {
407498,
},
["Gefallenen Shikaar begraben"] = {
407500,
},
["Disruption [DNT]"] = {
407506,
},
["Merkwürdige Erzprobe tragen"] = {
407510,
411213,
411214,
},
["Complete and Reset [DNT]"] = {
407513,
},
["Teil ablegen"] = {
407518,
407520,
407525,
407526,
},
["Titanenteil tragen"] = {
407519,
411176,
},
["Fokus des Feuerrufers"] = {
407524,
407536,
},
["Gleiter aufspannen"] = {
407527,
},
["Q05 - Finish Scenario - Kill Credit"] = {
407532,
},
["Party's Over [ DNT]"] = {
407533,
},
["Scenario Transition - 2 - RTC"] = {
407534,
},
["[DNT] Mushrooms in Box Visual 1"] = {
407541,
},
["[DNT] Mushrooms in Box Visual 2"] = {
407557,
},
["[DNT] Mushrooms in Box Visual 3"] = {
407558,
},
["[DNT] Mushrooms in Box Visual 4"] = {
407559,
},
["[DNT] Mushrooms in Box Visual 5"] = {
407560,
},
["[DNT] Mushrooms in Box Visual 6"] = {
407561,
},
["Astralflimmern"] = {
407562,
407564,
},
["Ermächtigte Rivalität"] = {
407563,
407567,
},
["[DNT] Mushrooms in Box Visual 7"] = {
407565,
},
["[DNT] Fenris Keep"] = {
407574,
},
["Local to 0 [DNT]"] = {
407578,
},
["Lilians Schattensprung"] = {
407583,
},
["Lilians Todesgriff"] = {
407584,
},
["Belagerungsarmbrust"] = {
407585,
412340,
412341,
412342,
412343,
},
["Kauernde Flammen"] = {
407589,
},
["[DNT]Scent Trail 1 Area Fill"] = {
407598,
},
["Magmageschmiedetes Gerüst"] = {
407600,
},
["Finish Niffen Cave Dive Tutorial [DNT]"] = {
407603,
},
["Pressure Plate Niffen Cave Dive Tutorial Kill Credit [DNT]"] = {
407604,
},
["Schattenkonvergenz"] = {
407605,
},
["Schäumende Lava"] = {
407606,
407607,
407622,
407629,
411825,
},
["Heimtückische Übertragung"] = {
413454,
413468,
415108,
415121,
415139,
},
["Freiflug"] = {
407638,
},
["[DNT] Drummer Cosmetic Aura"] = {
407639,
},
["Zorn von Djaruun"] = {
407641,
},
["[DNT] Despawn Boss Time"] = {
407645,
1279736,
1280887,
},
["[DNT] Boss Time"] = {
407646,
1279732,
},
["Spore vermehren"] = {
407659,
},
["[DNT] Myrrit Vehicle Test"] = {
407660,
},
["Phase 1 Detector"] = {
407661,
},
["Wassertreten verboten"] = {
407663,
407710,
407712,
407721,
},
["Phase 2 Detector"] = {
407664,
},
["Earth Circle [DNT]"] = {
407671,
},
["Fire Circle [DNT]"] = {
407672,
},
["[DNT] Maintain Placed Myrrit"] = {
407674,
},
["Permanentes Totstellen (Blutlache und Fliegen)"] = {
407677,
},
["Lavainfusion"] = {
407678,
407692,
428473,
},
["[DNT] Sniff Highlight"] = {
407683,
},
["[DNT] Cancel Sniff Highlight"] = {
407685,
},
["Wave 1 Complete [DNT]"] = {
407686,
},
["(DNT) Player's a Friendly"] = {
407687,
},
["(DNT) Cosmetic Ready2H"] = {
407688,
},
["Wave 2 Complete [DNT]"] = {
407689,
},
["Wave 3 Complete [DNT]"] = {
407690,
},
["Wave 4 Complete [DNT]"] = {
407691,
},
["Channeling Fire [DNT]"] = {
407694,
},
["Channeling Earth [DNT]"] = {
407696,
},
["Teilweise beschworen"] = {
407702,
},
["Erstarrte Hülle"] = {
407704,
407768,
407770,
},
["Durch Aberrus abgeschirmt"] = {
407707,
},
["[DNT]Aurantia Guardian Summon"] = {
407709,
},
["[DNT]Aurantia Guardian Maintain Aura"] = {
407711,
},
["Säulensplitter tragen"] = {
407723,
408200,
408289,
},
["Earth Incomplete [DNT]"] = {
407724,
},
["Fire Incomplete [DNT]"] = {
407725,
},
["[DNT]Aurantia Pre Guardian Conversation"] = {
407726,
},
["Gespaltener Schatten"] = {
407842,
},
["Säulensplittersturz"] = {
407729,
408292,
},
["Altarsteinsturz"] = {
407730,
408189,
},
["Djaradinboss auswählen"] = {
407732,
},
["Geruchssicht"] = {
407740,
415024,
},
["[DNT] Flag Niffen Cave Account Tracking"] = {
407744,
},
["talk to olaf credit [ DNT]"] = {
407746,
},
["Wave End Generate Event [DNT]"] = {
407748,
},
["Kristalle ablecken"] = {
407749,
},
["Vakan zum Aufladen auswählen"] = {
407752,
},
["[DNT] Start rando convo"] = {
407753,
},
["Gholna zum Aufladen auswählen"] = {
407759,
},
["Baleog Found credit [ DNT]"] = {
407761,
},
["Baleog Poked credit [DNT]"] = {
407762,
},
["Furor der Kaldera"] = {
407763,
},
["Feeding [DNT]"] = {
407764,
},
["Shadowflame RP bolt dummy aura [DNT]"] = {
407766,
413600,
},
["Finish [DNT]"] = {
407769,
},
["(DNT) Fire Ballista A"] = {
407781,
},
["Fyrakks lachender Kopf"] = {
407785,
},
["Zauberwall"] = {
407789,
},
["Schatten spalten"] = {
407790,
407793,
},
["Lodernder Wutanfall"] = {
407795,
407879,
411843,
},
["(DNT) Fire Ballista B"] = {
407807,
},
["(DNT) Fire Ballista C"] = {
407809,
},
["(DNT) Fire Ballista D"] = {
407810,
},
["Schüler von Alexstrasza"] = {
407814,
},
["Gebt freie Bahn!"] = {
407827,
},
["Q06a - Spot 1 All Clear"] = {
407828,
},
["Q06a - Spot 2 All Clear"] = {
407829,
},
["Q06a - Spot 1 - Mob Ping"] = {
407833,
},
["Q06a - Spot 2 - Mob Ping"] = {
407834,
},
["(DNT) Start Conversation (Ebyssian Start)"] = {
407843,
},
["Wake up! [ DNT]"] = {
407844,
},
["Neu widmen"] = {
407846,
},
["[DNT] Instant Cooldowns"] = {
407849,
},
["Inspiriert!"] = {
407850,
427578,
1264976,
},
["Channel: Carry Beastling [DNT]"] = {
407859,
},
["Zukunftsplanung"] = {
407866,
420358,
},
["Anachronismus"] = {
407869,
},
["Picture Taken [ DNT]"] = {
407872,
},
["talk to Eric credit [ DNT]"] = {
407875,
},
["Eric Found credit [ DNT]"] = {
407877,
},
["Tracker Aura [DNT]"] = {
407882,
},
["Success Ping + KC [DNT]"] = {
407883,
},
["Sound [DNT]"] = {
407885,
407889,
407934,
},
["Erics Kamera"] = {
407887,
},
["Drogbarfelsen"] = {
407896,
},
["[DNT]Effie Clues Kill Credit"] = {
407898,
},
["Drogbarsteine"] = {
407904,
407907,
},
["[DEP]"] = {
407905,
},
["Zustellung!"] = {
407908,
407910,
},
["[DNT]Cancel Aurantia Guardian"] = {
407909,
},
["Macht der Drogbar"] = {
407913,
407914,
},
["Koboldchaos"] = {
407916,
},
["Schwarze Zerstörung"] = {
408270,
408420,
},
["Whelpling Shadowflame Crest Fragment Acquisition Kill Credit [DNT]"] = {
407922,
},
["Ebbe"] = {
429045,
1242662,
},
["[DNT] Kiln Tempering"] = {
407928,
},
["Annuna"] = {
414181,
},
["(DNT) Kill Credit - Dragon Nests Cage Opened"] = {
407941,
},
["Schattenflammenraketen"] = {
408011,
},
["Trankleiste"] = {
407970,
407971,
},
["Durchströmte Materialien"] = {
407974,
},
["[DNT] Key in Mouth Visual"] = {
407976,
},
["Aufgeschreckter Krolusk"] = {
407987,
},
["Aufgeschreckte Staubmotte"] = {
407997,
},
["Verstörte Schieferschwinge"] = {
407998,
},
["Statue Check [DNT]"] = {
407999,
},
["Kontaminierte Splitter"] = {
408000,
},
["Kontaminierte Kiesel"] = {
408001,
},
["Tektonischer Lokus"] = {
408002,
},
["Dynamische Verschiebung"] = {
408004,
},
["Burning Eyes [DNT]"] = {
408012,
},
["Burning Breath [DNT]"] = {
408016,
},
["[DNT]Final Aurantia Move Spell"] = {
408033,
},
["[DNT] Talking Head Conversation Step 2b"] = {
408037,
},
["[DNT] Talking Head Conversation Step 11"] = {
408040,
},
["[DNT] Talking Head Conversation Step 13"] = {
408041,
},
["Kürzlich gemolken"] = {
408045,
},
["Q07b - Köder platziert"] = {
408053,
},
["Herben Köder platzieren"] = {
408056,
},
["Q07b - Boss' Credit Catch Up"] = {
408057,
},
["Fixate [DNT]"] = {
408058,
},
["[DNT] Complete Treasure Mouse 1"] = {
408059,
},
["Arbeitender Djaradin"] = {
408060,
408159,
408178,
408179,
},
["[DNT] Update Interactions"] = {
421238,
421270,
421500,
421730,
421742,
421743,
421786,
421802,
421822,
421824,
421874,
421895,
422317,
423589,
424244,
424245,
424246,
458742,
1320809,
},
["[DNT] Complete Treasure Mouse 2"] = {
408065,
},
["[DNT] Complete Treasure Mouse 3"] = {
408068,
},
["[DNT] Complete Treasure Mouse 4"] = {
408069,
},
["[DNT] Burrow Highlight"] = {
408074,
},
["[DNT] Cancel Burrow Highlight"] = {
408075,
},
["[DNT] Place Highlight"] = {
408077,
},
["[DNT] Cancel Place Highlight"] = {
408078,
},
["Burner Interact Blocked [DNT]"] = {
408082,
},
["Kistenschlüssel nehmen"] = {
408086,
},
["Entkräftende Worte"] = {
408087,
},
["Entkräftende Krankheit"] = {
408089,
},
["Entkräftender Schwarm"] = {
408090,
},
["[DNT] Apply Area Trigger"] = {
408098,
408174,
408369,
408841,
409068,
409102,
409117,
409120,
409123,
409133,
409135,
409138,
409140,
409142,
409143,
409144,
409145,
409150,
409151,
409153,
409154,
418434,
418546,
420590,
424977,
432668,
436804,
437225,
},
["Testritual beginnen"] = {
408099,
},
["Rollen-Aura"] = {
408101,
},
["Aberrus Eingang RP Gespräch Szene 7"] = {
408111,
},
["Aberrus Eingang RP Gespräch Szene 8"] = {
408112,
},
["Aberrus Eingang RP Gespräch Szene 9"] = {
408113,
},
["[DNT] Inside Bubble Limiter"] = {
408114,
},
["Play Incense Music [DNT]"] = {
408115,
},
["Aberrus Eingang RP Gespräch Szene 10"] = {
408116,
},
["Chaotische Gerechtigkeit"] = {
408123,
},
["Cancel Fixate [DNT]"] = {
408125,
},
["Chaotisches Arkana"] = {
408126,
},
["Chaotische Drachenwut"] = {
408127,
},
["Chaotischer Jähzorn"] = {
408128,
},
["Gerissener Schleier"] = {
410822,
},
["[DNT]Aura for POI Blob Condition A Bitter Pill to Swallow"] = {
408137,
},
["[DNT]Cancel Dead Swallow Aura"] = {
408138,
},
["Muckis anzeigen"] = {
408143,
},
["[DNT] Crystal Visual"] = {
408145,
466156,
},
["[DNT] Revert Tutorial status"] = {
408148,
},
["Aberrus Eingang RP Gespräch Szene 11"] = {
408152,
},
["Aberrus Eingang RP Gespräch Szene 13"] = {
408154,
},
["07b - final credit"] = {
408155,
408156,
},
["Aberrus Eingang RP Gespräch Szene 14"] = {
408162,
},
["Aberrus Eingang RP Gespräch Szene 15"] = {
408164,
},
["Aberrus Eingang RP Gespräch Szene 16"] = {
408166,
},
["[DNT] Snail Mount Speed 100"] = {
408168,
},
["Aberrus Eingang RP Gespräch Szene 17"] = {
408170,
},
["Existenzielle Krise"] = {
408172,
},
["[DNT] Fight Credit"] = {
408175,
},
["[DNT] Cataloging Run Starting Point"] = {
408176,
},
["Schwefelblase"] = {
408180,
},
["Q06a - Stop Spot 3 Conversation"] = {
408181,
},
["Konvergente Eruption"] = {
408182,
408193,
408215,
408219,
408225,
},
["Helpful Elemental - Summon [DNT]"] = {
408185,
417372,
417996,
422453,
},
["Helpful Elemental - Maintain[DNT]"] = {
408186,
417373,
417997,
422454,
},
["Aufgewühlte Kiesel"] = {
408187,
},
["Widerstandsfähigen Stein tragen"] = {
408188,
408192,
408300,
408301,
},
["Verärgerter Elementar"] = {
408195,
408196,
408197,
},
["Altarwiederherstellung"] = {
408198,
},
["Ping Clones [DNT]"] = {
408199,
},
["Aberrus Eingang RP Gespräch Szene 18"] = {
408205,
},
["Aberrus Eingang RP Gespräch Szene 19"] = {
408206,
},
["Aberrus Eingang RP Gespräch Szene 20"] = {
408207,
},
["Aberrus Eingang RP Gespräch Szene 21"] = {
408208,
},
["Aberrus Eingang RP Gespräch Szene 22"] = {
408209,
},
["Aberrus Eingang RP Gespräch Szene 23"] = {
408210,
},
["Aberrus Eingang RP Gespräch Szene 25"] = {
408211,
},
["Aberrus Eingang RP Gespräch Szene 26"] = {
408212,
},
["Aberrus Eingang RP Gespräch Szene 27"] = {
408213,
},
["Aberrus Eingang RP Gespräch Szene 28"] = {
408214,
},
["Regelmäßigen Schaden entfernen"] = {
408217,
416134,
416136,
416675,
416706,
},
["[DNT] Test Sound Infinite Dragon Channel Beam"] = {
408235,
},
["[DNT] Totem Visual 2"] = {
408238,
},
["[DNT] Test Sound Infinite Dragon Channel Omni"] = {
408243,
},
["Portal Cosmetic (5 sec duration)"] = {
408244,
},
["Tyrannische Dämonen"] = {
408256,
},
["Salverun"] = {
411721,
411722,
},
["Tyrannische Elemente"] = {
408259,
},
["Tyrannische Technik"] = {
408260,
},
["Tyrannische Wildtiere"] = {
408262,
},
["Essenzzerstörung"] = {
408268,
},
["[DNT] Blue Crystal Visual"] = {
408274,
},
["Guardian Transition [DNT]"] = {
408280,
408286,
408295,
408348,
408349,
408350,
408351,
408362,
408363,
408364,
408365,
413213,
413215,
413217,
413234,
413235,
419313,
419314,
419316,
424239,
424240,
424242,
},
["[DNT] Water Bubble Channel Omni"] = {
408287,
},
["Überschattete Gürtelschnalle"] = {
409669,
409671,
409672,
},
["[DNT] Spawn Cosmetic Aura"] = {
408293,
439188,
},
["Rühren..."] = {
408294,
},
["Burning Ice Water Visual"] = {
408315,
},
["Sporenerfüllte Kampfbandagen"] = {
408316,
},
["Wallender Sporenmantel"] = {
410233,
},
["[DNT] Yellow Crystal Visual"] = {
408320,
},
["Geheiligte Zeitlinie"] = {
408321,
},
["[DNT] Send Yellow Crystal"] = {
408322,
},
["Überschatteter Einschlagsrundschild"] = {
410227,
},
["Schlafenszeit"] = {
408327,
1271308,
},
["Ping Passenger 2 [DNT]"] = {
408331,
},
["[DNT] Yellow Beam"] = {
408333,
},
["[DNT] Blue Beam"] = {
408334,
},
["[DNT] Encasing Crystal Shatter"] = {
408338,
},
["Schatten des Raubtiers"] = {
408340,
},
["Kann-rollen-Aura"] = {
408346,
},
["Vampirstärke"] = {
408356,
},
["[DNT] Marron sent home"] = {
408357,
},
["[DNT] Web Attachment"] = {
408366,
},
["Höllisches Herz"] = {
408367,
408372,
408373,
},
["Geruchsverkleidung verzögert"] = {
408374,
},
["Unheilsbringer"] = {
408377,
},
["Fire Cone Previs"] = {
408378,
},
["Bereit für Ritual"] = {
408380,
},
["Kristallbedeckt"] = {
408381,
},
["Ritualgeschoss"] = {
408382,
},
["Chronoport"] = {
408401,
408402,
408405,
408406,
413860,
},
["[DNT] Summon Grummle Packer"] = {
408404,
},
["[DNT] Delay"] = {
408407,
421642,
1296187,
},
["Glutstein platzieren"] = {
408410,
},
["Arkane Beschleunigung"] = {
408415,
},
["Schreininstandsetzung"] = {
408417,
},
["Alert Security [DNT]"] = {
408418,
},
["Wind der Natur"] = {
408421,
},
["Glitzerwolke"] = {
408445,
408463,
},
["Heiltotem von Iskaara"] = {
408450,
},
["Glitzer!"] = {
408460,
},
["[DNT] Glimmerfish Trigger Area"] = {
408465,
412007,
412008,
},
["Enttarnter Räuber"] = {
408468,
411344,
},
["Traumzustand"] = {
408471,
},
["[DNT] Summon Yak Hide Stitcher"] = {
408489,
},
["Jump Forward [DNT]"] = {
408497,
},
["Mrrrglisches Sprltrrrn"] = {
408499,
408502,
},
["[DNT] Summon Grummle Tanner"] = {
408500,
},
["Hebelwirkung"] = {
408503,
},
["Goldmines Totem"] = {
408512,
465080,
465101,
465182,
},
["[DNT] Water Float"] = {
408520,
},
["Unbezähmbarer Wächter"] = {
408522,
},
["Anrufung des Wassers"] = {
408526,
},
["Patroclosa Ending Ping [DNT]"] = {
408529,
},
["[DNT]General Trigger Periodic"] = {
408545,
},
["Hartnäckiges Gedeihen"] = {
408546,
},
["Steinling polieren"] = {
408547,
408564,
408565,
},
["Take Item (DNT)"] = {
408548,
408549,
420900,
420902,
420903,
},
["[DNT] Unstable Essence"] = {
408560,
},
["[DNT] Teleport for Vault failsafe"] = {
408561,
},
["Fleisch tragen"] = {
408563,
},
["[DNT]Stun"] = {
408566,
},
["[DNT] Add Vehicle"] = {
408569,
},
["Blühende Infusion"] = {
408571,
429433,
429438,
429474,
},
["Sonnenwendfreudenfeuer"] = {
408573,
},
["Rettungsring"] = {
408580,
408814,
413395,
},
["Herausforderungspunkte"] = {
408590,
},
["Step 4 Combat Critical  (DNT)"] = {
408594,
},
["Time of Day (DNT)"] = {
408597,
},
["10.1 Underground - Campaign - Ch 6 - Wrathion Seated COSMETIC (SMART)"] = {
408606,
},
["Tiefenlichtglobus"] = {
408984,
},
["Unbeständiger Kristallsplitter"] = {
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
},
["Herausforderungsteilnehmer"] = {
408615,
},
["10.1 Underground - Campaign - Ch 6 - Sabellian Seated COSMETIC (SMART)"] = {
408617,
},
["[DNT] Spawn Credit Trigger"] = {
408618,
411999,
},
["Frakturierter Kristallrückenfederkiel"] = {
408903,
},
["Winde des Lebens"] = {
408626,
},
["Water Nova [DNT]"] = {
408628,
},
["[DNT] Whelp Dash"] = {
408629,
408759,
},
["Drachengeschmiedeter Magmaglücksbringer"] = {
409096,
},
["Smaragdzurückhaltung"] = {
408632,
},
["Zeitrisse"] = {
408633,
},
["Zum Reservoir zurückkehren"] = {
408634,
},
["Kann-Schub-geben-Aura"] = {
408642,
},
["Der Schlichter"] = {
408645,
},
["(DNT) Stun, No Casting, No Fall Dmg"] = {
408646,
1312169,
},
["Steingewicht heben"] = {
408656,
},
["Q06a - Spot 3 - Despawn Clones"] = {
408657,
},
["Kann-driften-Aura"] = {
408658,
},
["Ride Aura Seat 1 - For Wrathion"] = {
408662,
},
["Verkohlende Glut"] = {
453338,
},
["Ride Aura Seat 1 - For Sabellian"] = {
408666,
},
["[DNT] Flag Remaining NPE Tutorial Complete"] = {
408669,
},
["Q07b - Start, Spawn Bait"] = {
408672,
},
["Eiserne Wache"] = {
408676,
},
["Drop Chest [DNT]"] = {
408679,
},
["Minor Find - Bunny Visual [DNT]"] = {
408704,
},
["[DNT] Barrier"] = {
408705,
1314278,
1314279,
},
["[DNT] Channel to Artifact Bunny"] = {
408706,
},
["Fire Missiles to Shadowflame Vial [DNT]"] = {
408707,
408708,
},
["[DNT] Points Full Ping"] = {
408709,
411989,
},
["Brulstampfer"] = {
408710,
},
["[DNT] Open Treasure Chest"] = {
408722,
408733,
},
["Q07b - Placed Bait Invis Aura"] = {
408723,
},
["[DNT] Test Sound Shadowflame Channel Omni"] = {
408724,
},
["[DNT] Test Sound Shadowflame Channel Beam"] = {
408726,
},
["[DNT] Test Sound Shadowlava Channel Beam"] = {
408727,
},
["[DNT] Test Sound Shadowlava Channel Omni"] = {
408729,
},
["Papier sammeln"] = {
408735,
},
["Brodelnder Jähzorn"] = {
408737,
408757,
},
["Warum springt Ihr hier runter?"] = {
408739,
408741,
},
["Paradoxon"] = {
408742,
413564,
414916,
},
["Archäologieassistent"] = {
408745,
415914,
417676,
422161,
422694,
},
["Update Phases / Zone Auras - Nearby Units"] = {
408748,
},
["Mrrglruf des Mrrrrgls"] = {
408749,
},
["Brodelndes Potenzial"] = {
408754,
},
["Blutroter Flug"] = {
408760,
},
["Rubinerschöpfung"] = {
408761,
},
["Vulkantotem"] = {
1228141,
1228162,
1230340,
},
["Inspirierender Blitz"] = {
408770,
408773,
},
["Höhlenskorpione"] = {
408771,
408803,
408810,
},
["Zündungsrausch"] = {
408775,
},
["Beobachtung beenden"] = {
408780,
},
["Q09/Q10 - Exit Clones - Event"] = {
408781,
},
["Scareloc Viz Aura [DNT]"] = {
408792,
},
["Schneckensnacks"] = {
408794,
},
["[DNT] Sarkareth's Oathbinder"] = {
408796,
},
["Schneckenstopfen!"] = {
408797,
415048,
},
["[DNT] Channel to Totem"] = {
408812,
},
["Tunneling Rockborer [DNT]"] = {
408823,
408826,
},
["Rikscha fahren"] = {
408827,
},
["[DNT] Near Spores"] = {
408829,
},
["Wühlendes Schmettern"] = {
408830,
},
["[DNT] Summon Glowspore"] = {
408837,
},
["Neblies Mananebel"] = {
408842,
},
["Kosmetisch, RP"] = {
408843,
},
["[DNT] Summon Drums"] = {
408844,
},
["[DNT] Spore Loc Kill Credit"] = {
408845,
},
["Q11 - Zauber abbrechen"] = {
408846,
},
["Pilzpollen"] = {
408847,
408848,
},
["Ping Controller DONT USE ME"] = {
408849,
},
["Create Artifact Loot [DNT]"] = {
408852,
433090,
433091,
},
["Absoluter Glaube"] = {
408853,
},
["Create Red Herring loot [DNT]"] = {
408854,
},
["Shadow Missiles to Shadowflame Vial [DNT]"] = {
408859,
408860,
},
["Fire to Shadowflame Vial Missiles [DNT]"] = {
408861,
408862,
408863,
},
["Shadow to Shadowflame Vial Missiles [DNT]"] = {
408864,
408865,
408866,
},
["Kollationsstation"] = {
408867,
408868,
408943,
},
["Scannen..."] = {
408869,
},
["Voraxian Ping (DNT)"] = {
408870,
},
["[DNT] Aberrus - Sound Reducer - Sconce/Tank Volume Reduction"] = {
408871,
},
["Aufputschender Schub"] = {
408872,
},
["Weltquests der Zaralekhöhle"] = {
408876,
},
["Gewebeprobe"] = {
408886,
},
["Felswurf"] = {
408888,
424328,
465337,
465338,
},
["Sterilisierung"] = {
408900,
},
["[DNT] Drums Visual"] = {
408902,
},
["[DNT] Cast Summon Drums"] = {
408905,
},
["Mister Schattens Kutsche fahren"] = {
408907,
409565,
},
["[DNT] Hold Potion"] = {
408908,
},
["[DNT] Excavation All Cooldown"] = {
408909,
},
["Alter Magmaköder"] = {
408912,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["Wildbalgtrommeln schlagen"] = {
408918,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["[DNT] Reverse Cast Ride Seat 1 - Wrathion"] = {
408925,
},
["Verderbte Flammen"] = {
470226,
},
["[DNT] Random Event Cooldown"] = {
408935,
},
["Garrams gemessene Schnelligkeit"] = {
408938,
},
["[DNT] Reverse Cast Ride Seat 1 - Sabellian"] = {
408941,
},
["Scan abgeschlossen"] = {
408942,
},
["Scan Me [DNT]"] = {
408951,
},
["[DNT] Push Loot: Hearthstone"] = {
408952,
},
["[DNT] Hold Raw Gems"] = {
408954,
},
["Calm Gumm"] = {
408958,
},
["Kerze nehmen"] = {
408963,
408965,
425110,
428568,
},
["Fanillys wunderschöne Inspiration"] = {
408964,
},
["Sabellian Ch2 bridge to Ch3 Event"] = {
408968,
},
["Q09 - Market Event"] = {
408974,
},
["Q09 - Market Crystal Drop"] = {
408978,
408979,
408982,
},
["Q09 - Market - Kill Credit"] = {
408981,
},
["Tiefenlichtharmonie"] = {
408983,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 1 [DNT]"] = {
408986,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 2 [DNT]"] = {
408990,
},
["Q09 - Myrrit - Kill Credit"] = {
408997,
409424,
409430,
409431,
},
["[DNT] Summon Rock Viper"] = {
408998,
},
["Q09 - Boxers - Fight Offer Ping"] = {
409008,
},
["[DNT] Holding Shovel"] = {
409015,
},
["Erdbebenausgrabung"] = {
409019,
},
["Rambling with Rupert - WQ [DNT]"] = {
409020,
409021,
},
["Niffenauftauchen"] = {
409029,
},
["Niffenabtauchen"] = {
409031,
},
["[DNT]Worldstate checker"] = {
409033,
},
["Gefahr erschnüffeln"] = {
409035,
},
["Versetzungsblitz"] = {
409036,
409037,
410737,
},
["Threat Ping [DNT]"] = {
409043,
1283315,
},
["Q06a - Abandon Cancels"] = {
409046,
},
["[DNT] Reset Myrrit to Entrance"] = {
409047,
},
["[DNT] RP"] = {
409048,
},
["Furorion retten"] = {
409049,
},
["Q06a - Rescue Wrathion"] = {
409050,
},
["Transportmittelaura"] = {
409052,
},
["[DNT] Pick Up Object"] = {
409053,
409055,
409061,
409118,
409695,
411998,
},
["Trank der Heilung"] = {
409065,
},
["[DNT] Invisibility Channel"] = {
409072,
},
["[DNT] Whelp - Race - Black - Start - 001"] = {
409083,
},
["[DNT] Hold Up Shovel"] = {
409085,
},
["Warme Dankbarkeit des Flammenmeisters"] = {
409087,
},
["Q06a - Skip Ending RP"] = {
409088,
},
["Meisterschaft: Hand des Lichts"] = {
409089,
},
["Kristalline Beschwörungen"] = {
409110,
},
["Q07a - Conditional POI Aura - Relic 3"] = {
409111,
},
["Q07a - Conditional POI Aura - Relic 1"] = {
409112,
},
["Kill Credit: Objective Complete - AoE [DNT]"] = {
409116,
},
["[DNT] Summon Muster"] = {
409122,
},
["[DNT] Cast Summon Muster"] = {
409124,
},
["Play Scene PH [DNT]"] = {
409130,
409131,
409162,
409178,
409180,
409182,
409208,
},
["[DNT] Holding Cloth"] = {
409132,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT] - PH"] = {
409134,
},
["Rossmars würdevoller Großmut"] = {
409136,
},
["Q06a - Player Opening Invis"] = {
409137,
},
["Wilde Pestilenz"] = {
409139,
},
["[DNT] Cancel Stun"] = {
409141,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT] - PH"] = {
409146,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT] - PH"] = {
409148,
},
["[DNT]Golem Clickable"] = {
409156,
},
["Q05 - Abandon Spell"] = {
409159,
413700,
},
["Schüchtis Leckerlis"] = {
409167,
409176,
409181,
},
["Tricksis Leckerlis"] = {
409168,
409203,
409204,
},
["Niffen Diggin' Mits [DNT]"] = {
409169,
},
["Brulees Leckerlis"] = {
409171,
409200,
409201,
},
["Roggys Leckerlis"] = {
409173,
409206,
409207,
},
["[DNT] Kill Credit Ping"] = {
409179,
464738,
465359,
},
["Anim [DNT]"] = {
409186,
409202,
445170,
1216065,
1216103,
1216106,
1247561,
1279945,
1279947,
},
["Elementarturbogang"] = {
409190,
},
["Totem - Periodic Energize Demon Creator [DNT]"] = {
409192,
},
["Q06a - Cancel Invis Phase"] = {
409194,
},
["Riverbed - Major Find - Clear All + Despawn [DNT]"] = {
409195,
},
["Q06a - Player Opening Invis Aura"] = {
409197,
},
["Cosmetic - Stealth [DNT]"] = {
409199,
},
["Cosmetic - Conversation [DNT]"] = {
409205,
},
["Schnecke anpingen"] = {
409209,
409344,
409376,
409380,
},
["Q06 - Accept Spell"] = {
409210,
409211,
409212,
},
["Uralte Erinnerungen gewähren"] = {
412255,
},
["[DNT] Room Screen Effect"] = {
409219,
409220,
409221,
},
["[DNT]Conduit Stalker Top Visual Aura"] = {
409222,
},
["Zurückerobertes Handschuhchassis"] = {
409224,
},
["Ch04 - Everyone Go [DNT]"] = {
409225,
},
["Cosmetic - Defender Spawn [DNT]"] = {
409227,
},
["Shalasars Führung - Kugeln"] = {
409229,
},
["Quest festlegen"] = {
409236,
1234872,
},
["[DNT] Near Deephollow Lake"] = {
409237,
},
["Kopf bergen"] = {
409244,
414972,
414980,
414981,
},
["Kopf fallen lassen"] = {
409245,
},
["[DNT] Lifting"] = {
409246,
},
["Generic Blocker Aura [DNT]"] = {
409247,
460442,
464327,
},
["[DNT] Cave C Safety"] = {
409248,
409252,
},
["Head Respawn Trigger[DNT]"] = {
409253,
},
["Scareloc Quest Aura [DNT]"] = {
409254,
},
["[DNT] First Trip to Races"] = {
409255,
},
["Magmaklauenköder"] = {
409257,
409296,
},
["Personal Detection Area Trigger [DNT]"] = {
409262,
},
["Sphäre bergen"] = {
409264,
},
["Forscher unter Feuer"] = {
409284,
},
["Spray Tutorial [DNT]"] = {
409289,
},
["[DNT] Cursed"] = {
409290,
},
["Elan wiederherstellen"] = {
409295,
409302,
},
["Gewichtheben"] = {
409298,
409389,
431718,
},
["Aberrus Eingang RP Gespräch Szene 12"] = {
409300,
},
["Sphäre fallen lassen"] = {
409301,
},
["Sphere Respawn Trigger[DNT]"] = {
409303,
},
["[DNT] Zaralek Cavern - Ambience Controller for Loamm"] = {
409305,
},
["Q09 - Start Drogboxer Sparring"] = {
409310,
},
["Start Excavation Ping (DNT)"] = {
409312,
435221,
435226,
},
["[DNT] Channel to Major Find"] = {
409314,
},
["Stop Excavation Ping (DNT)"] = {
409316,
},
["Beobachtungsmodus"] = {
409319,
},
["Arm fallen lassen"] = {
409321,
},
["Arm bergen"] = {
409322,
},
["Arm Respawn Trigger[DNT]"] = {
409323,
},
["[DNT] Smelly Location Agrul Dig"] = {
409327,
},
["Naturerfüllt"] = {
409332,
409334,
409384,
},
["Arkanerfüllt"] = {
409338,
409339,
410678,
472965,
},
["Schattenerfüllt"] = {
409340,
409341,
410653,
},
["Heiligerfüllt"] = {
409342,
409343,
410680,
},
["Scareloc Spawn Viz [DNT]"] = {
409345,
},
["Hartnäckigkeit des Tiefenschinders"] = {
409347,
},
["[DNT] Buzzing Orbs charge"] = {
409357,
},
["In the Attunement Location [DNT]"] = {
409360,
},
["10.1.5 Warlock Expansion - Darkmoon Faire Teleport [DNT]"] = {
409366,
},
["Wiederhergestellt"] = {
409369,
423447,
},
["Bereit für Schweiß"] = {
409370,
},
["Grenzüberprüfung"] = {
409371,
409586,
409588,
},
["Erde zerrütten"] = {
409415,
},
["Schatten und Flamme"] = {
409385,
1221695,
1221698,
1222390,
},
["Shadow Power [DNT]"] = {
409399,
},
["Flame Power [DNT]"] = {
409400,
},
["Fiery Meteor Timer [DNT]"] = {
409401,
},
["Coalescing Void Timer [DNT]"] = {
409402,
},
["Package Dropped"] = {
409409,
409481,
},
["Zuckerkieselinduzierte Raserei!"] = {
409410,
},
["Searching Through Myrrit Treasure (DNT)"] = {
409419,
409421,
409426,
},
["Schatz untersuchen"] = {
409420,
409422,
409427,
},
["Searching Through Bag - Crystal Drop (DNT)"] = {
409425,
},
["Der stille Stern"] = {
409600,
410762,
},
["Die Stimme ruft"] = {
409442,
},
["Stimme des stillen Sterns"] = {
409443,
411780,
},
["Inside Tank [DNT]"] = {
409446,
},
["Macht jenseits aller Vorstellungskraft"] = {
409447,
},
["Übernahme aus dem Jenseits"] = {
409449,
},
["[DNT] Spellvis for Staff"] = {
409452,
},
["Leave Area Reset [DNT]"] = {
409454,
},
["Q09 - Boxers - Cancel Conversation"] = {
409458,
},
["Q09 - Classroom - Cancel Conversation"] = {
409460,
},
["Q09 - Market - Cancel Conversation"] = {
409461,
},
["Verstärkte Verteidigung"] = {
409462,
},
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["Drachenhelme"] = {
409471,
},
["Befallene Seele"] = {
409489,
},
["Zorn von Fyrakk"] = {
409486,
409498,
410090,
410091,
410092,
},
["Inspirierte Worte"] = {
409479,
},
["Vergiftete Schneiden"] = {
409587,
},
["Convo [DNT]"] = {
447147,
447163,
},
["Einsammeln..."] = {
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
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
},
["[DNT] Spellvis for Ruby Observer"] = {
409497,
},
["[DNT] Spellvis for Hood"] = {
409500,
},
["[DNT] Spellvis for Shoulders"] = {
409506,
},
["[DNT] Aura: Combat Phase"] = {
409508,
409556,
},
["Kerze platzieren"] = {
409509,
409548,
1289934,
},
["Chopper benutzen"] = {
409511,
409795,
},
["Zugang zum Reliquiar"] = {
409513,
},
["[DNT]Incense Herbs Aura"] = {
409514,
},
["Schrecklocteile tragen"] = {
409518,
},
["Zugang"] = {
409522,
},
["[DNT]Incense Herbs"] = {
409523,
},
["Assemble Scareloc [DNT]"] = {
409536,
},
["Place Me (DNT)"] = {
409546,
},
["Schimmernde Schuppentrommeln"] = {
409555,
},
["Balgummantelte Trommeln"] = {
409557,
},
["Schmetternder Ansturm"] = {
409558,
414075,
1234888,
1234889,
1234890,
1234917,
1234924,
},
["Boulder Visual"] = {
409577,
},
["Vorabladung von Schlossabbruch"] = {
409591,
},
["Feuerelementarstrahl"] = {
409594,
410331,
410339,
410343,
},
["Bröckelnde Fassade"] = {
409595,
409596,
},
["Teleport: Azmerloth"] = {
409609,
},
["Teleport: Tyrholdreservoir"] = {
409610,
},
["Vantusrune: Echo von Neltharion"] = {
409617,
409618,
411490,
411491,
411536,
411537,
},
["Vantusrune: Kazzara, die Höllengeschmiedete"] = {
409619,
409620,
411469,
411470,
411471,
411507,
411513,
},
["Vantusrune: Schattenflammenelementar"] = {
409621,
409622,
411476,
411477,
411514,
411515,
},
["Vantusrune: Die vergessenen Experimente"] = {
409623,
409624,
411478,
411479,
411516,
411517,
},
["Vantusrune: Invasion der Zaqali"] = {
409625,
409626,
411480,
411481,
411523,
411526,
},
["Vantusrune: Rashok"] = {
409627,
409628,
411483,
411485,
411527,
411528,
},
["[DNT] World Generic Dismount Pulse"] = {
409631,
},
["Vantusrune: Der aufmerksame Verwalter Zskarn"] = {
409637,
409638,
411486,
411487,
411530,
411532,
},
["Vantusrune: Magmorax"] = {
409639,
409640,
411488,
411489,
411534,
411535,
},
["Vantusrune: Schuppenkommandant Sarkareth"] = {
409641,
409644,
411492,
411493,
411538,
411539,
},
["Expeditionsvergütung"] = {
409646,
},
["Braut..."] = {
409650,
438979,
},
["Verfolger für Abstimmungsgegenstände"] = {
409653,
},
["Piekser für Abstimmungsgegenstände"] = {
409655,
409656,
},
["Smelly Disturbed Dirt [DNT]"] = {
409657,
},
["Attune Item Ping (DNT)"] = {
409661,
409662,
409663,
},
["Sehermodus"] = {
409668,
431142,
},
["Brüllen des schwarzen Drachen"] = {
409670,
409673,
409674,
},
["Feuer verzaubern"] = {
409683,
},
["Schattenfrost"] = {
409685,
},
["Frost verzaubern"] = {
409686,
},
["Essenz der Schatten"] = {
409688,
},
["Schatten verzaubern"] = {
409690,
},
["Geduldiger Taktiker"] = {
409729,
},
["Geschmolzene Ermächtigung"] = {
409696,
},
["[DNT]Incense Crystals"] = {
409700,
},
["[DNT]Incense Crystals Aura"] = {
409702,
},
["Schreckensfeueratem"] = {
409704,
},
["Aggro-Ping"] = {
409705,
433867,
433893,
1287216,
},
["Wurf!"] = {
409707,
},
["Fire Cast [DNT]"] = {
409709,
},
["Researchers Under Fire Tier 4 Weekly Reward Tracker"] = {
409710,
},
["Earth Cast [DNT]"] = {
409712,
},
["Researchers Under Fire Tier 3 Weekly Reward Tracker"] = {
409714,
},
["Researchers Under Fire Tier 2 Weekly Reward Tracker"] = {
409715,
},
["Researchers Under Fire Tier 1 Weekly Reward Tracker"] = {
409716,
},
["Q09 - End Drogboxer Sparring"] = {
409717,
},
["[DNT] Spell Fizzle"] = {
409718,
},
["Aggro-Aura"] = {
409719,
},
["[DNT] Enchant Hat"] = {
409720,
},
["Zauberformel der Freiheit"] = {
409721,
},
["Zaubersicherheit des Staubhändlers"] = {
409723,
},
["Scheuen Tiefenschinder beschwören"] = {
409726,
},
["Scheue Steinklaue beschwören"] = {
409727,
},
["Scheuen Kristallschuppensteinspalter beschwören"] = {
409728,
},
["Scheue Viper beschwören"] = {
409730,
409740,
},
["[DNT] Defender Aura"] = {
409732,
},
["Scheuen Lavazahn beschwören"] = {
409733,
},
["Scheue Magmakobra beschwören"] = {
409734,
},
["Glutthalverteidiger"] = {
412541,
},
["Scheuen Tiefschreiter beschwören"] = {
409736,
},
["Scheuen kolossalen Tiefschreiter beschwören"] = {
409739,
},
["Scheuen Schieferfang beschwören"] = {
409741,
},
["Scheuen Schwefelschreiter beschwören"] = {
409742,
},
["Scheuen kolossalen Schwefelschreiter beschwören"] = {
409743,
},
["Rasende Attacke"] = {
409756,
},
["Zerschmetternder Angriff"] = {
409757,
},
["Frachtkopter benutzen"] = {
409764,
409770,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["Gletscherhärten"] = {
409772,
},
["[DNT] Throw Seeds"] = {
409773,
},
["[DNT] Book Visual"] = {
409777,
},
["[DNT] Hold Magnifying Glass"] = {
409790,
},
["Vulkanische Stärke"] = {
409833,
},
["Verwichtelte Instinkte"] = {
409835,
},
["Draconic Phial Cauldron Tracker (DNT)"] = {
409840,
409871,
},
["Drop Potion (DNT)"] = {
409841,
},
["Drop Fire Candle (DNT)"] = {
409844,
},
["Drop Rock (DNT)"] = {
409845,
},
["Lodernde Splitter"] = {
409848,
},
["Reißendes Stampfen"] = {
409885,
},
["[DNT] Smell-o-vision"] = {
409886,
},
["[DNT] Teleport for Vault failsafe 2"] = {
409887,
},
["Scridorsas müffelnder Einfallsreichtum"] = {
409888,
},
["Essenzsammeln"] = {
409896,
},
["Spielercharakter"] = {
409897,
417800,
},
["Buff 1 [DNT]"] = {
409901,
},
["Buff 2 [DNT]"] = {
409902,
},
["Buff 3 [DNT]"] = {
409903,
},
["Dingerfänger"] = {
409912,
409926,
434664,
},
["Medizinisches Verbandsset - Erste Hilfe"] = {
409915,
},
["Betäubender Angriff"] = {
409921,
},
["Dimensionale Durchbohrung"] = {
409927,
409937,
411224,
},
["[DNT] Burrow and Teleport"] = {
409948,
},
["Push Loot [DNT]"] = {
409950,
421100,
421108,
421113,
421114,
421116,
421117,
425764,
1217832,
1231802,
1249048,
1265413,
1269188,
},
["[DNT] Neltharion Stats"] = {
409970,
},
["Reise nach Tal'gurub"] = {
409982,
409985,
409986,
413838,
},
["Symbolischer Sieg"] = {
409987,
457062,
457167,
},
["Player Abandon"] = {
409989,
440972,
1269063,
},
["Flag Hat Negotiation Step 1 Complete [DNT]"] = {
409991,
},
["[DNT] Holding Fishing Rod"] = {
409995,
},
["[DNT] Practice Cast"] = {
409997,
},
["[DNT] Successful Cast"] = {
409998,
},
["[DNT] Burrow and Teleport 2"] = {
410000,
},
["Scrybbils wunderbare Wanderlust"] = {
410017,
},
["Urtümliche Fraktur"] = {
410018,
},
["Natürliche Schnelligkeit"] = {
410022,
},
["Umbrazauberformel"] = {
410024,
},
["Aufhebung"] = {
410031,
},
["Energy [DNT]"] = {
410066,
},
["Aiding the Accord - Cave - Quest Complete [DNT]"] = {
410067,
},
["Aiding the Accord - Suffusion - Quest Complete [DNT]"] = {
410068,
},
["Aiding the Accord - Researchers - Quest Complete [DNT]"] = {
410069,
},
["Schattenflammenenergie"] = {
410073,
},
["Seelenfangvitalität"] = {
410082,
},
["Vakuumdissonanz"] = {
410088,
},
["Getränkedrogbar"] = {
410128,
},
["Tom"] = {
410130,
},
["Geworfener Becher"] = {
410133,
},
["Phiarys feuriger Eintopf"] = {
410135,
},
["Zerschmetternder Vorstoß"] = {
410138,
411639,
411703,
},
["[DNT] Eat Stew"] = {
410141,
},
["[DNT] Horseman Cackle"] = {
410143,
410146,
},
["Rescue credit [DNT]"] = {
410149,
},
["[DNT] Control Aura"] = {
410150,
},
["Flag Player can see Hat in Vendor [DNT]"] = {
410152,
},
["Schattenflammengeist"] = {
410153,
410159,
},
["10.1 Zaralek - Glimmerogg - Drogbar - Carry Torch (MDE)"] = {
410154,
},
["[DNT] Capture Mode"] = {
410155,
},
["Flag Hat Negotiation Step 2 Complete [DNT]"] = {
410157,
},
["Flag Hat Negotiation Step 3 Complete [DNT]"] = {
410158,
},
["[DNT] Hold Grub"] = {
410160,
},
["[DNT] Throw Cage - Default"] = {
410161,
},
["[DNT] Myrrit Ride Vehicle"] = {
410162,
410171,
},
["[DNT] Hold Snail"] = {
410164,
},
["[DNT] Myrrit Guardian"] = {
410165,
},
["[DNT] Quit Throw Mode"] = {
410166,
},
["[DNT] Hold Root"] = {
410168,
},
["[DNT] Hot Head"] = {
410170,
},
["Geschmolzenes Ritual"] = {
411205,
},
["Drohender Einsturz"] = {
410179,
410375,
410376,
410377,
410379,
410380,
410382,
410383,
410385,
410386,
410388,
410389,
410390,
410391,
410392,
410393,
410395,
410396,
410397,
410398,
410399,
410400,
410401,
410402,
410403,
410404,
410405,
},
["[DNT] Myrrit Interact"] = {
410180,
},
["Allowed in Caves [DNT]"] = {
410181,
},
["Höhlenflucht"] = {
410184,
},
["Eject Player [DNT]"] = {
410185,
},
["Seltsamer Zylinder"] = {
410186,
410192,
},
["Flugquest starten"] = {
410194,
},
["Flugquest der Horde starten"] = {
410195,
},
["Flugquest der Allianz starten"] = {
410196,
},
["[DNT] Oathbinder"] = {
410197,
},
["Eiselementarstrahl"] = {
410198,
410337,
410340,
410341,
},
["Erdelementarstrahl"] = {
410203,
410329,
410330,
410336,
},
["Luftelementarstrahl"] = {
410204,
410335,
410338,
410342,
},
["Teilnutzungsgutscheine für Glimmerogg"] = {
410206,
},
["[DNT] Cudgel Screenshake"] = {
410208,
},
["Death Plane [DNT]"] = {
410210,
410212,
411009,
411010,
424149,
424151,
},
["[DNT] Wallclimb Indicator Visual"] = {
410213,
410237,
},
["Myrrits Buddelkumpel"] = {
410214,
},
["Burrow with Player [DNT]"] = {
410215,
},
["Irdene Hartnäckigkeit"] = {
410218,
},
["Shadowflame Power [DNT]"] = {
410221,
},
["Gloom Conflagration Timer [DNT]"] = {
410222,
},
["[DNT] Test Spell for Area Fill"] = {
410224,
},
["Überschatteter Feuerbrand"] = {
410226,
},
["Einschlagsrundschild aus Höllenstahl"] = {
410229,
455213,
},
["Ponzos Creme"] = {
410242,
410281,
},
["Strahlende Barriere"] = {
410249,
},
["Gefährliches Schicksal"] = {
410253,
},
["Schwer heben"] = {
410257,
},
["Oberanführer"] = {
410260,
1281364,
1281365,
},
["Qualvolle Erfrischung"] = {
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["Klammernde Leere"] = {
410270,
1257597,
1257599,
1257602,
1257604,
},
["Drogbarhelfer beschwören"] = {
410273,
410274,
410282,
410283,
},
["Qualvolle Schmerzen"] = {
410276,
468483,
},
["Fleischbrocken"] = {
410279,
410286,
1257616,
1257720,
},
["Schnüffelmaus"] = {
410280,
},
["Bei den Hörnern"] = {
410284,
},
["Abreißen"] = {
410285,
410287,
1213707,
1213785,
1257617,
1257724,
1257913,
1289689,
},
["Klickende Schere"] = {
465735,
},
["Trägt Ketten"] = {
410299,
},
["Alphakanalisierung"] = {
410300,
410826,
},
["Blutgeschmiedete Rüstung"] = {
410301,
410305,
},
["Kristallfracht"] = {
410306,
},
["[DNT] Personal Aura Test"] = {
410312,
},
["[DNT] Submerge"] = {
410313,
},
["[DNT] Personal Aura A"] = {
410317,
},
["Rage"] = {
410319,
},
["Zauberschützer"] = {
410320,
},
["Klebriger Glitzerschuppenklumpen"] = {
410323,
},
["Klebrige Glitzerschuppe"] = {
410324,
},
["Murlocbaby tragen"] = {
410325,
410378,
410384,
410744,
410796,
},
["[DNT] Personal Aura B"] = {
410326,
},
["Zeitlinienbeschleunigung"] = {
414600,
},
["Murlocbaby werfen"] = {
410328,
410381,
410387,
410746,
410794,
410797,
410799,
},
["Tiefensabber"] = {
410333,
},
["Muckis"] = {
410345,
},
["Brennender Knüppel"] = {
410351,
410353,
},
["Zeit dehnen"] = {
413924,
},
["Wilde Einstimmung"] = {
410354,
410406,
},
["[DNT] Personal Trainer Visual"] = {
410363,
},
["[DNT] Unearth Tablet"] = {
410366,
410367,
410368,
},
["Summon Shards [DNT]"] = {
410372,
},
["Scale Block Self Ping [DNT]"] = {
410419,
},
["Remove 1 Stack: Progress + Reaction (Ping Clones+Summon) [DNT]"] = {
410420,
},
["Ruhebereich"] = {
410499,
},
["Despawn All Personal Phases [DNT]"] = {
410505,
},
["Katastrophales Schmettern"] = {
410506,
410516,
410535,
410540,
},
["In Personal Phase (Waiting for Clean Up) [DNT]"] = {
410512,
},
["[DNT] Time Traps Stalker - Manage Despawn Aura"] = {
410514,
},
["Feuerzauberstab"] = {
410519,
},
["Mumm"] = {
410531,
410532,
410964,
466377,
466385,
},
["Fallende Glut"] = {
410537,
410538,
421329,
},
["Kazzara-Intro"] = {
410541,
},
["[DNT] P2 Energize"] = {
410545,
410619,
410628,
410656,
},
["[DNT] Follow - Summon - Puzzle 1"] = {
410548,
},
["[DNT] Myrrit Guardian - Puzzle 1"] = {
410549,
},
["[DNT] Follow - Summon - Puzzle 2"] = {
410550,
},
["[DNT] Follow - Summon - Puzzle 3"] = {
410551,
},
["[DNT] Myrrit Guardian - Puzzle 4"] = {
410552,
},
["[DNT] Follow - Summon - Puzzle 4"] = {
410553,
},
["[DNT] Myrrit Guardian - Puzzle 27"] = {
410554,
},
["[DNT] Myrrit Guardian - Puzzle 3"] = {
410556,
},
["[DNT] Follow - Summon - Puzzle 5"] = {
410557,
},
["[DNT] Myrrit Guardian - Puzzle 5"] = {
410558,
},
["[DNT] Follow - Summon - Puzzle 6"] = {
410560,
},
["[DNT] Myrrit Guardian - Puzzle 6"] = {
410561,
},
["[DNT] Follow - Summon - Puzzle 7"] = {
410562,
},
["[DNT] Myrrit Guardian - Puzzle 7"] = {
410563,
},
["[DNT] Follow - Summon - Puzzle 8"] = {
410564,
},
["[DNT] Follow - Summon - Puzzle 9"] = {
410565,
},
["[DNT] Follow - Summon - Puzzle 10"] = {
410566,
},
["[DNT] Follow - Summon - Puzzle 11"] = {
410567,
},
["[DNT] Follow - Summon - Puzzle 12"] = {
410568,
},
["[DNT] Follow - Summon - Puzzle 13"] = {
410569,
},
["[DNT] Follow - Summon - Puzzle 14"] = {
410570,
},
["[DNT] Follow - Summon - Puzzle 15"] = {
410571,
},
["[DNT] Follow - Summon - Puzzle 16"] = {
410572,
},
["[DNT] Follow - Summon - Puzzle 17"] = {
410573,
},
["[DNT] Follow - Summon - Puzzle 18"] = {
410574,
},
["[DNT] Follow - Summon - Puzzle 19"] = {
410575,
},
["[DNT] Follow - Summon - Puzzle 20"] = {
410576,
},
["[DNT] Follow - Summon - Puzzle 21"] = {
410577,
},
["[DNT] Follow - Summon - Puzzle 22"] = {
410578,
},
["[DNT] Follow - Summon - Puzzle 23"] = {
410579,
},
["[DNT] Follow - Summon - Puzzle 24"] = {
410580,
},
["[DNT] Follow - Summon - Puzzle 25"] = {
410581,
},
["[DNT] Follow - Summon - Puzzle 26"] = {
410582,
},
["[DNT] Follow - Summon - Puzzle 27"] = {
410583,
},
["[DNT] Follow - Summon - Puzzle 28"] = {
410584,
},
["[DNT] Myrrit Guardian - Puzzle 8"] = {
410585,
},
["[DNT] Myrrit Guardian - Puzzle 9"] = {
410586,
},
["[DNT] Myrrit Guardian - Puzzle 10"] = {
410587,
},
["[DNT] Myrrit Guardian - Puzzle 11"] = {
410588,
},
["[DNT] Myrrit Guardian - Puzzle 12"] = {
410589,
},
["[DNT] Myrrit Guardian - Puzzle 13"] = {
410590,
},
["[DNT] Myrrit Guardian - Puzzle 14"] = {
410591,
},
["[DNT] Myrrit Guardian - Puzzle 15"] = {
410592,
},
["[DNT] Myrrit Guardian - Puzzle 16"] = {
410593,
},
["[DNT] Myrrit Guardian - Puzzle 17"] = {
410594,
},
["[DNT] Myrrit Guardian - Puzzle 18"] = {
410595,
},
["[DNT] Myrrit Guardian - Puzzle 19"] = {
410596,
},
["[DNT] Myrrit Guardian - Puzzle 20"] = {
410597,
},
["[DNT] Myrrit Guardian - Puzzle 21"] = {
410599,
},
["[DNT] Myrrit Guardian - Puzzle 23"] = {
410600,
},
["[DNT] Myrrit Guardian - Puzzle 22"] = {
410601,
},
["[DNT] Myrrit Guardian - Puzzle 24"] = {
410602,
},
["[DNT] Myrrit Guardian - Puzzle 25"] = {
410603,
},
["[DNT] Myrrit Guardian - Puzzle 26"] = {
410604,
},
["[DNT] Myrrit Guardian - Puzzle 2"] = {
410605,
},
["[DNT] Myrrit Guardian - Puzzle 28"] = {
410606,
},
["Essenzgefäß"] = {
410607,
410649,
410660,
410661,
413973,
414513,
414514,
414515,
414895,
414896,
415421,
415422,
},
["Markierung für Basendämpfe"] = {
410612,
},
["Markierung für Säuredämpfe"] = {
410613,
},
["[DNT]Soul Rip"] = {
410614,
410617,
410618,
},
["Send Myrrit prompt [DNT]"] = {
410620,
},
["Essenz von Galakrond"] = {
410622,
410624,
},
["[DNT] P2 Energy Color"] = {
410623,
},
["Zeitfraktur"] = {
410635,
},
["Drachenreitzauber auf Aktionsleiste legen"] = {
410637,
},
["Strahlende Vorsehung"] = {
410638,
},
["Send prompt success [DNT]"] = {
410645,
},
["Send wrong prompt [DNT]"] = {
410646,
},
["So viel Glitzer!"] = {
410652,
},
["[DNT] P1 Energy Controller"] = {
410663,
},
["[DNT] P3 Energy Controller"] = {
410666,
},
["Ihr habt Post!"] = {
410669,
},
["Maintain Aura: Newsy [DNT]"] = {
410670,
},
["[DNT] P1 Energy Color"] = {
410672,
},
["Sturmweber"] = {
410673,
},
["Gefäßstörung"] = {
410682,
},
["Symbiotische Blüte"] = {
410685,
},
["Leben verlängern"] = {
410687,
},
["Zerschmetterte Leitung"] = {
410889,
},
["Brennende Erwartung"] = {
410692,
},
["Warrior Arms 10.1 Class Set 4pc"] = {
410694,
},
["Umbral Detonation Lockout [DNT]"] = {
410695,
},
["Blistering Twilight Lockout [DNT]"] = {
410696,
},
["Zeitstromanomalie beschwören"] = {
410702,
},
["Generic - Cancel Private Conversations"] = {
410707,
},
["Light Powered Right [DNT]"] = {
410716,
},
["Black Dragon Ready Spell Cosmetic"] = {
410723,
},
["Markierung des zu Eskortierenden"] = {
410727,
},
["Betakanalisierung"] = {
410733,
410824,
},
["Murloc angreifen"] = {
410735,
},
["Light Powered Left [DNT]"] = {
410736,
},
["Markierungen zurücksetzen"] = {
410739,
},
["Summon Dark 01 [DNT]"] = {
410745,
},
["[DNT] Parachute"] = {
410763,
},
["Summon Dark 02 [DNT]"] = {
410765,
},
["Summon Dark elementals [DNT]"] = {
410766,
},
["Summon Light [DNT]"] = {
410768,
},
["Alle zurücksetzen"] = {
410772,
},
["Powered [DNT]"] = {
410778,
410779,
},
["[DNT] Wagon Area Trigger"] = {
410780,
},
["Murlocbaby tragen erzwingen"] = {
410785,
410798,
},
["[DNT] Ignore Terrain Phase"] = {
410786,
},
["Geomantie"] = {
410787,
},
["Süßlicher Geruch"] = {
410788,
},
["Beben der Erde"] = {
411152,
},
["Murloczielmarkierung"] = {
410795,
},
["Chaotischer Gestank"] = {
410800,
},
["[DNT] Garrison Defender Aura"] = {
410802,
},
["Egg Visual"] = {
410810,
},
["Riesenei schleifen"] = {
410811,
410818,
},
["Omegakanalisierung"] = {
410825,
},
["Progress Tracker [DNT]"] = {
410828,
},
["Beta Progress [DNT]"] = {
410830,
},
["Cancel Beta Progress [DNT]"] = {
410831,
},
["[DNT] Root and convo"] = {
410832,
},
["Omega Progress [DNT]"] = {
410834,
},
["Cancel Omega Progress [DNT]"] = {
410835,
},
["Pylon Progress [DNT]"] = {
410839,
},
["[DNT] Barrier Disabled"] = {
410844,
},
["[DNT] Credit: Onyx Laboratory Upper Platform Reached"] = {
410845,
},
["[DNT] Lock"] = {
410847,
410850,
},
["[DNT] Spell Visual"] = {
410849,
427322,
427338,
427491,
427577,
427647,
1216458,
},
["Guardian Protection [DNT]"] = {
410851,
},
["Eibewegung"] = {
410852,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["Versetzender Stoß"] = {
410875,
},
["Ebyssian Transform: Dragon -> Visage - NO ROAR VERSION [DNT]"] = {
410877,
},
["[DNT] Left Aura"] = {
410882,
},
["[DNT] Cancel Left"] = {
410884,
},
["[DNT] Right Aura"] = {
410885,
},
["[DNT] Cancel Right"] = {
410886,
},
["Event End [DNT]"] = {
410887,
},
["[DNT] Push Slime loot"] = {
410888,
446277,
},
["[DNT] Garrison Entrance"] = {
410892,
},
["[DNT] Snail Slime Visual"] = {
410897,
},
["[DNT] Speed Increase"] = {
410898,
410899,
},
["Send Correct prompt D [DNT]"] = {
410902,
},
["Ewigenkugel"] = {
417403,
},
["Zeitversetzter Soldat"] = {
410911,
},
["[DNT] Geyser"] = {
410916,
410938,
},
["Fischhaufen"] = {
410919,
},
["Igitt, dieser Gestank"] = {
410930,
410932,
},
["Ätherisches Blinzeln"] = {
410939,
410941,
},
["Madame Schattens Seelenstein"] = {
410940,
411286,
413964,
413965,
},
["[DNT]Golem Dragonfire Power"] = {
410945,
},
["[DNT]Golem Power Bar Color"] = {
410946,
},
["Madame Schattens Grimoire"] = {
410952,
},
["Vulkanisches Herz"] = {
410968,
413294,
},
["[DNT] Dirt Mound"] = {
410954,
},
["Newsy Balloon [DNT]"] = {
410956,
},
["[DNT] Grimoire Kill Credit"] = {
410959,
},
["Eulkintotem testen"] = {
410961,
},
["10.1.5 Warlock Expansion - Madam Shadow Teleport [DNT]"] = {
410963,
},
["Vulkanischer Herzschlag"] = {
410966,
},
["Irritated Visual"] = {
410967,
},
["[DNT] Return Smelly"] = {
410983,
},
["[DNT] Wrathion Bones Flying - Cosmetic"] = {
410985,
},
["[DNT] Q08 - Despawn Clone"] = {
410987,
},
["Aberrus Eingang RP Gespräch Szene 4"] = {
410990,
},
["Wolkenprinz VFX"] = {
410991,
},
["Windauflösung VFX"] = {
410992,
},
["Turbulente Böe VFX"] = {
410993,
},
["Wolkenwall"] = {
411000,
},
["Himmelssturzstern"] = {
411016,
},
["Zeitversetzung"] = {
416205,
419648,
},
["[DNT] Tür"] = {
411026,
411027,
411033,
411042,
411086,
411147,
},
["[DNT] - VFX"] = {
411029,
},
["[DNT] Lösung überprüfen"] = {
411031,
},
["[DNT] Check GUIDS"] = {
411035,
},
["Durchdringungslager: Gefrierbrand"] = {
411039,
},
["[DNT] Sprachimmunität"] = {
411040,
},
["Gewichtiges Gold"] = {
411045,
},
["Portal nach Uldum"] = {
411046,
},
["Portal zum Ödland"] = {
411048,
},
["Portal zum Tiragardesund"] = {
411052,
462565,
},
["Luftschleusentest - Abbrechen/Entladen"] = {
411053,
},
["Luftschleusentest - Nachladen"] = {
411054,
},
["Luftschleusentest - Transferieren"] = {
411056,
},
["[DNT] Süßlicher Geruch"] = {
411058,
},
["Portal nach Nazmir"] = {
411059,
},
["Viz Aura [DNT]"] = {
411061,
411175,
411202,
411206,
411208,
},
["[DNT] Chaotischer Gestank"] = {
411062,
},
["[DNT] Beschwören"] = {
411063,
},
["[DNT] Vergrabene Reichtümer beschwören"] = {
411064,
},
["[DNT] Überwältigender Gestank"] = {
411066,
},
["[DNT] Bell Toll - Ping"] = {
411072,
},
["Auren abbrechen [DNT]"] = {
411074,
411358,
411699,
},
["Teleport: Azeleid"] = {
411080,
},
["Einführungsaura von Phase 2"] = {
411082,
},
["[DNT] Bell Toll - Aura"] = {
411084,
412565,
},
["[DNT] Bell Toll - Audio"] = {
411085,
412567,
},
["Richtig schweres Artefakt"] = {
411087,
411088,
},
["DNT - Valdrakken Accord - Rank 26 - Winding Slitherdrake Armor Fixup"] = {
411090,
},
["Murlocbaby, Hüterheilung"] = {
411095,
},
["Artefakt fallenlassen"] = {
411096,
},
["Priesterklassenset 10.1, Heilig, 2 Teile"] = {
411097,
},
["Sturmgeiststöße"] = {
411098,
1250725,
},
["[DNT] Warnings"] = {
411099,
416228,
417363,
418428,
},
["Artefaktsplitter"] = {
411101,
},
["Complete Ch 5 and Delay for Ch 6 (DNT)"] = {
411104,
},
["[DNT]Aurantia Ping 1"] = {
411105,
},
["[DNT]Aurantia Ping 2"] = {
411106,
},
["[DNT]Aurantia Ping 3"] = {
411107,
},
["Muttersprache"] = {
411108,
},
["[DNT] Schwebender Prototyp"] = {
411109,
},
["Duftbombe"] = {
411112,
},
["Trainieren"] = {
411113,
},
["Phase: Schutz bei Feuer [DNT]"] = {
411121,
},
["Phase: KEIN Schutz bei Feuer [DNT]"] = {
411123,
},
["Durchdringungslager abgeschlossen"] = {
411135,
},
["[DNT] Summon Sovenir Bag (MDE)"] = {
411142,
},
["Golderuption"] = {
411161,
},
["[DNT] Truhe beschwören"] = {
411166,
411704,
411728,
},
["Blitzgeätzter Schlüssel"] = {
411170,
411171,
411181,
411200,
411204,
411228,
411229,
411232,
411233,
411234,
411235,
411259,
411261,
411262,
411264,
411265,
411277,
411278,
411382,
411384,
411390,
411391,
411392,
},
["[DNT] Elementarbindung"] = {
411172,
411494,
},
["[DNT] Skelethyr beschwören"] = {
411180,
},
["Teilablage"] = {
411185,
411190,
411192,
411193,
},
["Cancel Viz Aura [DNT]"] = {
411197,
411207,
411209,
},
["Raidon streicheln"] = {
411198,
},
["[DNT] Ethereal"] = {
411201,
462758,
},
["Ignaras Flamme"] = {
411230,
},
["[DNT]Snail Go Home Aura"] = {
411244,
},
["Summon Elementals[DNT]"] = {
411245,
},
["Maintain  Elementals[DNT]"] = {
411246,
},
["Q06 - Zauber annehmen"] = {
411247,
411248,
},
["Heimteam"] = {
411250,
},
["Auswärtsteam"] = {
411252,
},
["[DNT] Q06a - Despawn Clone"] = {
411255,
},
["Winde des Refugiums"] = {
411256,
},
["[DNT]Geruchssichtaura abbrechen"] = {
411257,
},
["[DNT] Greift mich an"] = {
411258,
},
["Djaradingeist beschwören"] = {
411260,
},
["[DNT] Flaggenaura entfernen"] = {
411268,
},
["[DNT] Neltharion Holo Recording"] = {
411271,
},
["[DNT] Warning"] = {
411273,
1247808,
},
["Ebyssians Verwandlung: Antlitz zu Drache [DNT]"] = {
411274,
},
["Ebyssians Verwandlung"] = {
411275,
},
["[DNT]Cancel Aurantia Guardian Delay"] = {
411276,
},
["Kleintierlasso"] = {
411283,
411285,
411296,
411301,
411960,
},
["[DNT] Angreifbares Ziel"] = {
411287,
},
["Launisches Lüftchen"] = {
411292,
},
["[DNT] Launisches Lüftchen"] = {
411294,
},
["Laute und wütende Fledermaus"] = {
411304,
},
["Steinernes Auswürgen"] = {
411310,
411313,
411321,
411324,
411328,
},
["[DNT] Random Events"] = {
411350,
416234,
417367,
418500,
421183,
},
["Freigelegter Bolzen"] = {
411351,
},
["Niffentunnelbau"] = {
411356,
412369,
},
["Klammerpilz"] = {
411357,
411403,
},
["Neustart"] = {
411360,
},
["[DNT] Klammerpilz"] = {
411361,
411362,
411363,
},
["[DNT] Summon Bolt 001"] = {
411365,
},
["Alle privaten Gespräche abbrechen [DNT]"] = {
411366,
},
["Magmorax füttern"] = {
411368,
},
["Djaradingeisterduo beschwören - A"] = {
411373,
},
["[DNT] Vision der Vergangenheit"] = {
411387,
},
["Abbild von Neltharion"] = {
411388,
411389,
},
["Umschlingender Tang"] = {
411394,
},
["Blubberndes Magma"] = {
411395,
},
["Teufelskristallermächtigt"] = {
411398,
411456,
},
["Spektraler Schlag"] = {
411404,
},
["Blubbernder Beschuss"] = {
411596,
411597,
411604,
},
["Teufelskristall fallen lassen"] = {
411410,
411420,
},
["[DNT] Shady Individual Kill Credit"] = {
411411,
},
["Herrn Sonnenblumes Tee"] = {
411412,
456854,
},
["Unauffälliger Kristall"] = {
411413,
411414,
412593,
412597,
},
["[DNT] Shadow Cosmetic"] = {
411415,
},
["Mr. Sunflower Reaction conversation [DNT]"] = {
411418,
},
["Behältnis"] = {
411422,
},
["Enter Delves (DNT)"] = {
411423,
},
["Djaradingeisterduo beschwören - B"] = {
411425,
},
["Geisterurne der Djaradin"] = {
411427,
},
["Scan befehligen"] = {
411428,
},
["Zeitgewebe"] = {
411429,
411433,
411434,
},
["Schneckenglibber"] = {
411431,
},
["Ziel scannen [DNT]"] = {
411435,
},
["Brutale Fleischwunden"] = {
411437,
},
["[DNT] Slam Screenshake"] = {
411440,
},
["[DNT] Summon Bolt 002"] = {
411441,
},
["[DNT] Summon Bolt 003"] = {
411442,
},
["[DNT] Summon Bolt 004"] = {
411443,
},
["[DNT] Summon Bolt 005"] = {
411444,
},
["[DNT] Summon Bolt 006"] = {
411446,
},
["Ritual of Summoning - Summon Portal [DNT]"] = {
411447,
415241,
},
["[DNT] Peeved Despawn Bolts Ping"] = {
411450,
},
["Kosmetisch - Notizen machen, Drogbar"] = {
411451,
},
["Schneckengeschwindigkeit"] = {
411454,
411564,
},
["[DNT] Exposed Bolt Despawn"] = {
411455,
},
["Schleimige Schritte"] = {
411459,
},
["Schleim aus Azmerloth"] = {
411460,
},
["Angriffe von Fyrakk: Rauch vorladen"] = {
411463,
},
["Schneckenkrankheit"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Scannen des Ziels abbrechen [DNT]"] = {
411475,
},
["Freigelegten Bolzen ziehen"] = {
411495,
},
["Kopter vorbereiten"] = {
411497,
467448,
1298055,
1320593,
},
["[DNT] Pull Exposed Bolt Beam"] = {
411498,
},
["Feuerflieger"] = {
411502,
},
["[DNT]Goldzaubereffekt"] = {
411506,
},
["[DNT] Auslöser zum Beschwören des stinkenden Dings"] = {
411522,
},
["[DNT] Q07a - RP Finished Aura"] = {
411524,
},
["[DNT] Exit"] = {
411525,
448798,
},
["Tonaura"] = {
411529,
1246509,
},
["Verjüngender Kreis"] = {
411541,
411544,
414599,
},
["[DNT] Q07xa - On Accept"] = {
411543,
},
["Zeitteleport nach Lordaeron"] = {
411545,
},
["[DNT] Druckplatte ein"] = {
411546,
},
["[DNT] Druckplatte aus"] = {
411548,
},
["Channel Interrupt Proxy [DNT]"] = {
411549,
},
["Erfolgreiche Expedition"] = {
411552,
},
["[DNT] Drogbarhanteln"] = {
411554,
},
["Zeitteleport zur Grenze des Äons"] = {
411555,
},
["[DNT] Exposed Bolt 001 Removed Ping"] = {
411557,
},
["[DNT] Exposed Bolt 002 Removed Ping"] = {
411558,
},
["[DNT] Exposed Bolt 003 Removed Ping"] = {
411559,
},
["[DNT] Exposed Bolt 004 Removed Ping"] = {
411560,
},
["[DNT] Exposed Bolt 005 Removed Ping"] = {
411561,
},
["[DNT] Exposed Bolt 006 Removed Ping"] = {
411562,
},
["[DNT] Schatztruhe öffnen"] = {
411563,
},
["Teufelskristallwurf"] = {
411570,
},
["Magmosnax"] = {
411573,
},
["Altar of Storms Teleport [DNT]"] = {
411574,
},
["Verschneckt"] = {
411581,
},
["Maulwurfdekka 3000"] = {
411588,
411589,
},
["Kürzlich gescannt"] = {
411592,
},
["Licht beschwören [DNT]"] = {
411595,
},
["[DNT] Kagni Visuals"] = {
411599,
},
["Beta Despawn [DNT]"] = {
411611,
},
["[DNT] Anvil Visual"] = {
411612,
},
["Elementareinschlag"] = {
411618,
},
["[DNT] Credit: Eingang zum Endbossraum erreicht"] = {
411620,
},
["[DNT] Q08 - Wagon Entrance Scene"] = {
411621,
},
["[DNT] Q08 - Wagon Entrance Scene - Abandon"] = {
411627,
},
["Frostkugel [DNT]"] = {
411645,
},
["Feuerkugel [DNT]"] = {
411646,
},
["Feuerabstimmung"] = {
411650,
},
["[DNT] Candle Visual"] = {
411651,
},
["Seated (Ground) Talk>Talk [DNT]"] = {
411654,
},
["Conversation Aura: Seated Talk - Niffen [DNT]"] = {
411655,
},
["Gewichtige Argumente"] = {
411658,
411667,
},
["Baa'lial"] = {
411660,
},
["Tyrannisierende Arroganz"] = {
411661,
},
["Flame intro bolt [DNT]"] = {
411664,
},
["[DNT] Scrolls Visual"] = {
411668,
},
["[DNT] Experiment Visual"] = {
411683,
},
["Federkiel beschwören"] = {
411685,
},
["Frost abbrechen [DNT]"] = {
411686,
},
["Feuer abbrechen [DNT]"] = {
411687,
},
["[DNT] Shortcut Switch FX"] = {
411689,
},
["[DNT] Djrumming"] = {
411690,
},
["Aufgabenfortschritt"] = {
411691,
},
["[DNT] Kristallwurm beschwören"] = {
411694,
},
["Löschender Frost"] = {
411696,
411702,
411768,
},
["Auftauende Flamme"] = {
411698,
411705,
},
["Sabbernder Biss"] = {
411700,
},
["Salverun formen"] = {
412013,
},
["Umbralbeschwörungsformel"] = {
411708,
},
["Urzeitliche Sinne"] = {
411710,
},
["[DNT] RP Conduit Visual Aura"] = {
411723,
},
["Obsidianbeschichtung"] = {
411725,
},
["[DNT] Summon Hearthstone Card"] = {
411726,
},
["Fragmente kombinieren"] = {
411838,
},
["[DNT] Falle beschwören"] = {
411731,
},
["[DNT] Entwaffnen"] = {
411741,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["Elementiumsplitter"] = {
411748,
411749,
},
["[DNT] Trash Worldstate Check"] = {
411751,
},
["Flame Intro Explosion [DNT]"] = {
411752,
},
["Priester der Lüfte VFX"] = {
411753,
},
["[DNT]Kill Trash"] = {
411757,
411758,
},
["Flame Intro Bolt Aura [DNT]"] = {
411759,
414810,
},
["Shadow intro bolt [DNT]"] = {
411760,
},
["Shadow Intro Bolt Aura [DNT]"] = {
411761,
414811,
},
["Shadow Intro Explosion [DNT]"] = {
411762,
},
["Visual: Wrathion Reading [DNT]"] = {
411766,
},
["[DNT] Wrathion Tome - Gives To Player"] = {
411771,
},
["Lavaball verlassen"] = {
411776,
},
["[DNT] Q02 - Despawn Clone"] = {
411779,
},
["Seelenstein im Kopf"] = {
411783,
},
["Geentert!"] = {
411786,
411790,
},
["Testbeschwörung"] = {
411788,
},
["[DNT] Cancel Invis"] = {
411789,
},
["Flammender Ring der Protzigkeit"] = {
411826,
},
["[DNT] Pylon Knockback"] = {
411796,
},
["[DNT] Honeypelt Throws Bait"] = {
411797,
},
["Partikel von Nasz'uro"] = {
412624,
412637,
},
["Voraxians umhüllende Schuppen"] = {
411801,
},
["Spielercharakterprüfung"] = {
411806,
1310091,
1310093,
},
["Fyrakks Raserei"] = {
411807,
411810,
},
["[DNT] Neltharion Hologram Replay"] = {
411815,
},
["[DNT] Q07a - Sabellian Ping"] = {
411816,
},
["10.1 Fyrakk Assaults - Fyrakk is Approaching - Player Visual (ZTO)"] = {
411818,
},
["Transition to Mutated Drakonid Zskarn VO"] = {
411819,
},
["Transition to Dracthyr Zskarn VO"] = {
411820,
},
["[DNT] Q07xa - Clear Aura"] = {
411822,
},
["[DNT] Interact: Instigator Aura"] = {
411823,
},
["Ladungen neutralisieren"] = {
411828,
411829,
},
["Höhlenkiesel"] = {
411834,
411835,
411836,
411840,
411870,
},
["Feuriger Ruin"] = {
411839,
},
["[DNT] Swimming in Lava"] = {
411857,
},
["HI"] = {
411863,
},
["See 1 [DNT]"] = {
411864,
},
["See 2 [DNT]"] = {
411865,
412319,
},
["See 3 [DNT]"] = {
411866,
},
["See 0 [DNT]"] = {
411867,
},
["Map Hint [DNT]"] = {
411868,
},
["[DNT] Aberrus - Rashok - Sound Boost - Test"] = {
411869,
},
["Schattenkanister"] = {
411902,
411903,
},
["Flammenkanister"] = {
411906,
411909,
},
["Grand Vizier Ertan VFX"] = {
411915,
},
["Schreckensfeueremission"] = {
411918,
},
["Zerschmetterter Höllenstahl"] = {
411921,
},
["Bohrkiefer"] = {
411923,
411924,
},
["Kosmisches Anheben"] = {
411927,
412599,
412600,
},
["Wurzelbeeren-Wundertrank"] = {
411931,
},
["Feldverzweiflungsmagnet"] = {
411933,
},
["Magnetische Motilität"] = {
411934,
},
["Belebende Sande"] = {
411935,
},
["[DNT] Pylon Ping"] = {
411936,
},
["[DNT] Pylon Explosion"] = {
411939,
413792,
},
["[DNT] Robot Explosion"] = {
411941,
},
["<DNT> Main Console"] = {
411943,
},
["<DNT> Ore Processors"] = {
411945,
},
["Jahrtausendhilfe"] = {
411949,
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["Schuppen gesammelt"] = {
411984,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Cosmetic Visual [DNT]"] = {
421433,
},
["Tempobeschleunigter Nahkampf"] = {
412011,
412017,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
},
["[DNT] Test Sound VO Mono with Stereo Sweetener"] = {
412026,
},
["Light Trigger - Player"] = {
412037,
},
["Der Schatzgoblin erscheint!"] = {
412038,
},
["Lavaansturm"] = {
412047,
423406,
},
["Light Maintain Aura - Player"] = {
412048,
},
["Zeitreißen"] = {
412065,
},
["[DNT]Deactivate Dragonfire Traps Aura"] = {
412070,
},
["DNT Treasure Goblin Portal"] = {
412076,
},
["[DNT] Deep Breath"] = {
412082,
412085,
},
["[DNT] Evil Chromie Trash Gun Robot Spawn - Add Gun"] = {
412086,
},
["Läuterungssphäre"] = {
412089,
},
["Kreatur zerstampfen"] = {
412094,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["Seismografische Untersuchung"] = {
412105,
412119,
},
["Magnetischer Widerstand"] = {
412106,
},
["[DNT] Player Cast Robot Magnet Aura - Exit"] = {
412108,
},
["Herumbummeln"] = {
412112,
412654,
},
["Kugel des Nachsinnens"] = {
418418,
418435,
},
["Abschirmend"] = {
412133,
412134,
412146,
412147,
412148,
412149,
},
["Temporalstoß"] = {
412135,
412136,
412137,
412138,
},
["Cosmetic RP"] = {
412141,
412142,
412143,
412144,
412145,
412203,
412204,
412243,
412481,
412696,
412728,
412883,
},
["Tiefgreifende Wurzeln"] = {
412151,
412155,
412157,
412162,
412163,
412173,
},
["Schattige Dunkelheit"] = {
412152,
412154,
},
["Unmarred Lasher Visual"] = {
412153,
},
["Dunkelheit aufheben"] = {
412158,
},
["Erleuchtete Abhärtung"] = {
412168,
},
["Unablässiges Knabbern"] = {
412172,
},
["Geschmolzene Abwehr"] = {
412176,
},
["Kieselwürgen"] = {
412186,
412187,
412213,
},
["Elektrogeladener Gigaschlag"] = {
412200,
},
["Verhüllender Sandsturm"] = {
412212,
412215,
412238,
412242,
412244,
412708,
412709,
},
["Felsen platzieren"] = {
412216,
},
["Emberthal Ch2 Singed  on accept Event"] = {
412217,
},
["Dunkler Vorteil"] = {
412222,
},
["Heilung des verletzten Hüters"] = {
412229,
},
["Kistenlauf"] = {
412241,
},
["Arkane Deplatzierung"] = {
412252,
412275,
412276,
},
["Verweilendes Licht"] = {
412265,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["Dunkelflammensturm"] = {
412288,
412620,
},
["[DNT] Alt Faction You"] = {
412291,
412292,
412295,
},
["[DNT] Alt Faction Tabard"] = {
412297,
},
["Kreaturenköder kürzlich hier platziert"] = {
412299,
},
["Dunkelflammenfederkiele"] = {
412313,
412332,
},
["Tollpatsch"] = {
412323,
},
["[DNT]Zskarn Achievement Tracker"] = {
412327,
},
["Persönlicher Lichtgegenstand (5 Aufladungen)"] = {
412347,
},
["Ermächtigtes Temporalgespinst"] = {
412359,
421447,
},
["[DNT] Death Transformation"] = {
412357,
},
["[DNT] Madam Shadow's Soulstone NPC Cast"] = {
412358,
},
["Verkalkender Ausbruch"] = {
412361,
},
["Attikas Licht"] = {
412363,
426361,
},
["Staubumhüllung"] = {
412371,
},
["Erdfragment"] = {
412373,
412377,
412379,
},
["Schwindelerregende Sande"] = {
412378,
},
["[DNT]Curse Kill Credit"] = {
412380,
},
["Lichtwurf"] = {
412381,
412382,
},
["[DNT] Molten Vortex"] = {
412407,
},
["Draufhauen und weghauen"] = {
412408,
},
["Gastronomische Alchemie"] = {
412414,
},
["Kristalline Radula"] = {
412420,
},
["Gastronomische Entleerung"] = {
412436,
},
["Breitensprung"] = {
412441,
412444,
412446,
412460,
412463,
},
["DNT Countdown Timer"] = {
412445,
430559,
1238959,
1240032,
1320111,
},
["Schindende Klauen"] = {
412448,
412449,
},
["[DNT] Thomas Finds Stone Conversation"] = {
412451,
},
["Tarnen"] = {
412454,
},
["Auferstanden"] = {
412468,
},
["[DNT] Cover Death Transformation"] = {
412472,
},
["Kryomantenhut"] = {
412484,
},
["Pyromantenhut"] = {
412487,
},
["Bauchfisch"] = {
412489,
},
["Erzmagierhut"] = {
412491,
},
["Arm-ageddon"] = {
412492,
412493,
412494,
},
["Stählerne Beine"] = {
412495,
412496,
},
["Aura: Zimtduft"] = {
412512,
},
["[DNT] Summon Legion You"] = {
412515,
},
["Aura: Unmerklicher Duft"] = {
412517,
},
["[DNT] Cancel Legion You Aura"] = {
412520,
},
["Gewinner - Impuls"] = {
412523,
},
["Gewinner - Pose"] = {
412561,
421062,
},
["Gewinner - Pose b"] = {
412568,
},
["[DNT]Conduit Stalker Inactive Visual Aura"] = {
412575,
},
["[DNT] Kill Credit: Suzannah Soulstone"] = {
412576,
},
["[DNT] Thomas Reunites With Suzannah"] = {
412577,
},
["[DNT]Conduit Stalker Active Visual Aura"] = {
412578,
},
["(DNT) Travel Instantly to Valdrakken"] = {
412579,
},
["[DNT] Cultist Stuns Thomas"] = {
412588,
414012,
},
["[DNT] Kill Credit: Gina Soulstone"] = {
412594,
},
["[DNT] Kill Credit: Joel Soulstone"] = {
412596,
},
["Druidenhut"] = {
412606,
},
["[DNT] Headless Horseman Spawn Cosmetic"] = {
412608,
},
["[DNT] Complete Quest Cancels"] = {
412615,
},
["[DNT] Shadowflame Tank Broken"] = {
412617,
},
["Schwarzschritt"] = {
412618,
},
["Dummy - Interact Spell on Creature Record [DNT]"] = {
412619,
},
["Schattenflammenfontäne"] = {
412622,
412628,
},
["Splitterflammenbanner"] = {
412626,
412631,
412633,
},
["[DNT] Laura's Test Spell"] = {
412630,
},
["Light Maintain Aura - Small"] = {
412634,
442506,
},
["Strahlendes Überbleibsel beisteuern"] = {
412635,
412638,
415780,
416073,
416074,
416100,
416859,
426045,
426083,
426092,
426119,
426128,
426135,
426139,
426163,
426164,
431254,
431260,
431261,
431262,
431947,
432019,
432020,
433208,
433209,
433210,
433321,
436872,
436873,
436877,
436912,
436914,
436915,
436916,
442524,
},
["Größenanpassung"] = {
412639,
442504,
},
["Light Trigger - Small"] = {
412640,
442563,
},
["Light Maintain Aura - Large"] = {
412646,
442514,
},
["Light Maintain Aura - Biggest"] = {
412647,
442515,
},
["Light Trigger - Large"] = {
412649,
442582,
},
["Light Trigger - Biggest"] = {
412650,
442586,
},
["[DNT] Legion You Gear"] = {
412659,
},
["[DNT] Flame Additive"] = {
412663,
},
["[DNT] Shadow Additive"] = {
412664,
},
["Gold nehmen"] = {
412665,
},
["Light Maintain Aura - Medium"] = {
412666,
442509,
},
["Light Trigger - Medium"] = {
412667,
442574,
},
["Kleines Zwicken"] = {
412669,
},
["[DNT] Base Sword visual"] = {
412670,
},
["Schnelles Zwicken"] = {
412672,
412674,
},
["[DNT] Sword Transform Trigger"] = {
412676,
},
["Aurastapel"] = {
412677,
442519,
},
["Großes Zwicken"] = {
412678,
},
["Shandris Guardian [DNT]"] = {
412679,
412682,
412752,
412753,
},
["Stapeltimer"] = {
412680,
442548,
},
["Stapelentferner"] = {
412681,
442549,
},
["Salma Saldean Breadbasket Guild Name Override [DNT]"] = {
412683,
},
["Farmer Saldean Breadbasket Guild Name Override [DNT]"] = {
412684,
},
["Schwert beschwören"] = {
412690,
},
["Fire Visual [DNT]"] = {
412691,
413261,
414776,
433755,
473693,
1218518,
},
["Nahe genug"] = {
412701,
},
["Nahe genug abbrechen"] = {
412702,
},
["Zeigt mir Eure Stärke"] = {
412716,
417080,
},
["[DND] Quest Credit Check"] = {
412717,
},
["Schleier der Schildwache"] = {
412731,
412766,
412804,
},
["Unbeugsames Reich"] = {
412733,
},
["Area Visual [DNT]"] = {
412739,
412743,
414060,
414061,
},
["Visible Test Aura [DNT]"] = {
412742,
},
["X.X Hunter - Pet Model Test - Test Spell - SJC"] = {
412744,
},
["Point Visual [DNT]"] = {
412745,
},
["Lichtaufladungsentferner"] = {
412746,
},
["Bindendes Licht"] = {
415223,
},
["Lichtaufladungen"] = {
412748,
},
["Zeitverlorenes Junges tragen"] = {
412760,
},
["[DNT] Spider Tank Death Explosion"] = {
412764,
},
["[DNT] AICast: Pings"] = {
412765,
},
["Anachronistischer Verfall"] = {
412768,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["Verderbte Herrschaft"] = {
412772,
412794,
},
["Trommelsolo"] = {
412775,
412778,
412781,
},
["Schärfere Klauen"] = {
412795,
},
["Schnellere Reflexe"] = {
412796,
},
["Größeres Gehirn"] = {
412799,
},
["Gelenkigere Gliedmaßen"] = {
412801,
},
["Dickere Haut"] = {
412802,
},
["[DNT] Set Daily Flag for WDC"] = {
412807,
},
["[DNT] Summon Guardian: Maiev Shadowsong"] = {
412808,
412809,
},
["Zustellen"] = {
412811,
},
["[DNT] Pre-RP Transform"] = {
412812,
},
["[DNT] RP Transform"] = {
412813,
},
["Die Menge bezaubern"] = {
412819,
},
["[DNT] On Platform"] = {
412821,
},
["Größere Muskeln"] = {
412828,
},
["Flauschigeres Fell"] = {
412829,
},
["Stärkere Glutei maximi"] = {
412832,
412847,
412848,
417637,
417638,
},
["Schärferer Blick"] = {
412833,
},
["Kräftigeres Herz"] = {
412834,
},
["Versengende Offenbarung"] = {
412837,
412838,
412927,
},
["Fans zuwinken"] = {
412844,
417109,
},
["Ulderothmutagenkugel"] = {
412846,
},
["Peter der Leisetreter!"] = {
412853,
412854,
},
["Warteschlange für die Hungrigen Gewölbe"] = {
412855,
},
["Warteschlange für das Reliquiarium der Opulenz"] = {
412856,
},
["Warteschlange für Blut aus Stein"] = {
412857,
},
["Warteschlange für eine Audienz mit der Arroganz"] = {
412858,
},
["Warteschlange für die Frontkämpfer des Kerkermeisters"] = {
412859,
},
["Warteschlange für die Dunkle Bastille"] = {
412860,
},
["Warteschlange für die Fesseln des Schicksals"] = {
412861,
},
["Warteschlange für die Abrechnung"] = {
412862,
},
["Warteschlange für den Grundstein der Schöpfung"] = {
412863,
},
["Warteschlange für die Ephemeren Ebenen"] = {
412864,
},
["Warteschlange für den Griff der Herrschaft"] = {
412865,
},
["Warteschlange für den Großen Entwurf"] = {
412866,
},
["Ritual [DNT]"] = {
412870,
},
["Umbral Detonation Achievement Aura [DNT]"] = {
412871,
},
["Fallender Fels"] = {
412873,
412874,
},
["Fiery Meteor Achievement Aura [DNT]"] = {
412878,
},
["[DNT]Unstable Embers"] = {
413110,
},
["Brandheiße Eruption"] = {
412895,
412901,
412903,
412905,
1241114,
1241116,
1241118,
1241121,
},
["[DNT] Excavator Drill Emote"] = {
412896,
},
["Blistering Twilight Achievement Aura [DNT]"] = {
412899,
},
["Lichtaufladung hinzugefügt (1 Aufladung hinzufügen) T.2 (MDE)"] = {
412904,
},
["[DNT] Kill Credit: Cultist Appears"] = {
412908,
},
["Zauber der Intelligenz"] = {
1239887,
},
["Kelch analysieren"] = {
412910,
},
["Light Charging Missile (Visual) Pt1.  (MDE)"] = {
412911,
},
["[DNT] Q01 - Relic Visual"] = {
412913,
},
["[DNT] Evil Chromie - Track Player Clones Spawned"] = {
412915,
},
["Blacktalon Battleshout [DNT]"] = {
412917,
},
["Spawn Shadowflame Remnant [DNT]"] = {
412918,
},
["[DNT] Arcane Familiar - Visual"] = {
412919,
},
["Fesselnder Griff"] = {
412920,
412924,
},
["[DNT] Research Familiar - Split Up"] = {
412921,
412926,
412931,
},
["[DNT] Timeport to Feralas"] = {
412923,
},
["[DNT] Timeport to Everywhere Inn"] = {
412929,
419247,
419449,
},
["Summon Shadowflame Remnant [DNT]"] = {
412932,
},
["Randvoll mit Wissen"] = {
412934,
420397,
420398,
},
["[DNT] Spider Tank Electric Emote"] = {
412940,
},
["Loa wearing Mask [DNT]"] = {
412942,
421522,
},
["Umgebung untersuchen"] = {
412945,
412946,
414779,
414780,
415502,
415503,
415782,
415783,
415885,
415886,
415978,
415980,
416292,
416293,
416306,
416307,
416442,
416443,
416444,
416445,
416657,
416658,
416659,
416660,
418377,
418378,
418379,
418380,
418702,
418703,
418704,
418705,
421568,
421569,
421572,
421577,
},
["Hinweis erhalten"] = {
412948,
412959,
412962,
413034,
413238,
413953,
413954,
415551,
415553,
415585,
415589,
415594,
415891,
415892,
415895,
415907,
415909,
416294,
416296,
416298,
416299,
416300,
416354,
416355,
416356,
416357,
416358,
416627,
416628,
416629,
416630,
416631,
418369,
418370,
418371,
418372,
418373,
418695,
418696,
418697,
418698,
418700,
421550,
421551,
421565,
421566,
421567,
},
["Shadowflame Remnant Spawn Achievement Aura [DNT]"] = {
412978,
},
["Zeitteleport zum Tempel der Ordnung"] = {
412980,
},
["Fire Specimen Vial Transform [DNT]"] = {
412981,
},
["Shadow Specimen Vial Transform [DNT]"] = {
412982,
},
["Shadowflame Specimen Vial Transform [DNT]"] = {
412983,
},
["Rogue Waves Precast VFX"] = {
412984,
412985,
},
["Zeitteleport nach Tyrhold"] = {
412986,
413908,
418278,
},
["[DNT]Jump"] = {
412987,
413782,
413784,
},
["Leichenseuche"] = {
412989,
},
["[DNT] Zombie Explosion"] = {
412992,
},
["Light Trigger - Small +"] = {
412993,
442565,
},
["Light Maintain Aura - Small+"] = {
412994,
442508,
},
["[DNT] Zombie Aura"] = {
412996,
},
["Heilung absorbieren"] = {
412998,
},
["Light Maintain Aura - Biggest +"] = {
413006,
442518,
},
["Light Trigger - Biggest +"] = {
413007,
442593,
},
["Chronoabscheren"] = {
413013,
},
["[DNT] Kill Credit: First Soulstone"] = {
413016,
},
["Light Trigger - Medium +"] = {
413017,
442579,
},
["Light Maintain Aura - Medium +"] = {
413018,
442512,
},
["[DNT] Nerubian Caster Channel Emote"] = {
413022,
},
["Kleiderpuppenzauber"] = {
413036,
413038,
},
["Flamme vereinen"] = {
413037,
413040,
},
["[DNT] Ghoul Random Leap"] = {
413035,
},
["[DNT] Ghoul Leap"] = {
413039,
},
["[DNT] Ghoul Kill and Eat"] = {
413042,
},
["Schreckensgriff"] = {
413046,
},
["[DNT] ARTC - CAN"] = {
413048,
},
["[DNT] Timeport to Tiragarde Sound"] = {
413053,
},
["[DNT] Achievement Tracker"] = {
413056,
413077,
},
["Boralushutverkleidung"] = {
413057,
},
["[DNT] Cancel Hat Disguise Aura"] = {
413058,
},
["Pfeife der Schildwache"] = {
413062,
413063,
413092,
},
["[DNT] Djaruun Area Trigger"] = {
413067,
},
["[DNT]Golem Drain Spell"] = {
413069,
},
["Cancel Looping AI Action"] = {
413081,
},
["[DNT] Jump to End Location"] = {
413087,
},
["[DNT] Dragon Isles - Sound Squisher - Wind Silencer"] = {
413101,
},
["Leerenmacht"] = {
413106,
},
["[DNT] Trigger Despawn"] = {
413108,
},
["Zeitfalle!"] = {
413112,
},
["Die Zeit läuft ab!"] = {
413115,
},
["Magmanacktschnecke"] = {
413119,
},
["Belagerungsmammut"] = {
413121,
},
["Bolzenwerfer der Zaqali"] = {
413122,
},
["Felsschnecke"] = {
413125,
},
["Höhlenkäfer"] = {
413126,
},
["Wirbelnder Dolch"] = {
413127,
413131,
413136,
},
["Glutmaus"] = {
413128,
},
["Verdammnisauswurf"] = {
413130,
413137,
413138,
},
["Brandheißes Brüllen"] = {
467176,
},
["Schattenlavaschwung"] = {
413135,
},
["Wirbelsturmschildfragment"] = {
413157,
413159,
},
["[DNT] Kill Scarlet Cultist"] = {
413160,
},
["[DNT] Create Family Soulstones"] = {
413161,
},
["In den Wolken verirrt"] = {
413165,
413166,
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["Temporalsalve"] = {
413177,
413193,
413195,
413196,
413202,
413220,
},
["[DNT] RTC - TGA"] = {
413180,
},
["[DNT] FREEDOM"] = {
413181,
},
["[DNT] Cancel Stuff"] = {
413183,
},
["Mount Hippogryph [DNT]"] = {
413185,
},
["[DNT] Hunter Killer Ping - Player Collision"] = {
413198,
},
["[DNT] Temporal Conflux"] = {
413200,
},
["[DNT] Black Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413204,
},
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["Beschwören: Schattenblinder Spinnling"] = {
413207,
413216,
},
["[DNT] Cancel Temporal Conflux"] = {
413210,
},
["Zeitlich berührt"] = {
413211,
},
["Temporalgespinst aufladen"] = {
413212,
413225,
413233,
},
["[DNT]Thadrion Vat Break Periodic"] = {
413214,
},
["Normale Chromie"] = {
413221,
},
["[DNT] Red Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413226,
},
["[DNT] Bronze Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413227,
},
["[DNT] Blue Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413228,
},
["[DNT] Green Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413229,
},
["Max. Stapel"] = {
413239,
},
["Herold beschwören"] = {
413240,
},
["Position eingenommen"] = {
413241,
413398,
413437,
415442,
415473,
415486,
415511,
415540,
},
["Auren uralter Erinnerungen entfernen"] = {
413244,
},
["[DNT] Rotpaw event"] = {
413245,
},
["Zeitteleport zur Halle der Schatten"] = {
413250,
},
["Himmelssturzsturm"] = {
413262,
},
["Himmelssturznova"] = {
413263,
},
["Elektrisch"] = {
413270,
413327,
},
["Geißelsteine"] = {
413285,
},
["Fallböe"] = {
413460,
413462,
},
["[DNT] Vat Break Explosion"] = {
413298,
413299,
413309,
413314,
},
["Winde ändern"] = {
413313,
},
["[DNT] Jump Into Rift"] = {
413318,
},
["[DND] On Quest"] = {
413320,
},
["[DND] On Quest Cancel"] = {
413321,
},
["Harter Neustart"] = {
413322,
},
["[DNT] Stun Aura"] = {
413333,
},
["Flamme des Wundenversorgers"] = {
413334,
},
["Schattenflammenmeteor"] = {
413340,
413341,
413345,
413346,
},
["[DNT] Land In Rift"] = {
413344,
},
["Heil-Ping"] = {
413347,
},
["Lavaauswurf"] = {
413351,
413360,
413379,
},
["[DNT] Summon Prototype"] = {
413354,
},
["[DNT] Whirlwind Aura"] = {
413355,
},
["Cancel Order Hall Bypass [DNT]"] = {
413356,
},
["[DNT] Summon Poodad"] = {
413358,
},
["Raszageth, Spielercharakterverfolger"] = {
413368,
413369,
},
["Send Event  [DNT]"] = {
413370,
461293,
},
["Salutiert!"] = {
413371,
417120,
},
["Auf Kommando weinen"] = {
413372,
417122,
},
["Mit Gebrüll!"] = {
413373,
417126,
},
["Lacht doch mal!"] = {
413374,
417127,
},
["Tanzt!"] = {
413375,
417128,
},
["[DNT]Tactical Destruction"] = {
413377,
},
["Face Player Area Trigger  [DNT]"] = {
413383,
},
["Erdungsfeld überladen"] = {
413465,
},
["Intermission Missiles to Shadowflame Vial [DNT]"] = {
413391,
},
["Klarblick"] = {
413394,
},
["Zeitteleport nach Dalaran"] = {
413401,
},
["[DNT] Power Stack Test + Credit Tracker (Minor Finds)"] = {
413408,
},
["Drachenreiter von Azeroth"] = {
413409,
},
["Glyphe 'Shath'Yar'"] = {
413413,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["Anstecknadel ermächtigen"] = {
413424,
},
["Kräuselnde Schlachthymne"] = {
413426,
},
["Endlosschleife"] = {
413436,
},
["3. Ruferspezialisierung beginnen"] = {
413441,
413484,
},
["Schlaftrunkener Ausstoß"] = {
426851,
},
["Drachenmalaufdeckung"] = {
413452,
},
["Verzögerung für 'Ausläufer des Sturms'"] = {
413455,
},
["Zeitteleport nach Dun Algaz"] = {
413459,
},
["Valunei beschützt"] = {
413461,
},
["Stapel"] = {
413478,
442521,
},
["[DNT] Make it Bearable"] = {
413480,
},
["Lebensspleißung"] = {
413481,
420898,
420915,
420920,
423360,
423370,
423455,
423456,
425120,
425214,
},
["Flamme angreifen"] = {
413485,
},
["[DNT] Hot Potato Vehicle Aura"] = {
413526,
},
["Überladene Schrottgranate"] = {
413530,
},
["[DNT] Check Unstable Essence Casts"] = {
413541,
},
["[DNT] Timeport to Naxxramas"] = {
413549,
},
["[DNT]  Check Unstable Essence Casts"] = {
413551,
},
["Stürmischer Wutanfall"] = {
413552,
413592,
},
["Überladene Schrottgranate werfen"] = {
413553,
},
["[DNT] Demonic Eyes"] = {
413554,
413598,
413793,
},
["Ziel in Kampf verwickeln"] = {
413556,
},
["Hängende Mutter Esthra"] = {
413558,
},
["[DNT] Summon Grenade"] = {
413559,
421109,
},
["Bot-KI-Folgenanzeige"] = {
413569,
422131,
422354,
422355,
422356,
422357,
422358,
422359,
422360,
422361,
422362,
423677,
423678,
423679,
424126,
424127,
424129,
424130,
424131,
424133,
424134,
424135,
424533,
424561,
427219,
427220,
427221,
427257,
427562,
429401,
433117,
447082,
454720,
460984,
463694,
1232482,
1241150,
1243920,
1243927,
1244327,
1249713,
1268838,
},
["Create Note [DNT]"] = {
413571,
},
["[DNT] Throw Potato At Rift"] = {
413574,
419786,
},
["[DNT] Throw Potato Select Target"] = {
413575,
},
["Quest Giver [DNT]"] = {
413576,
},
["[DNT] Threatening Roar"] = {
413578,
},
["Hängende große Spinne"] = {
413581,
},
["Chromatischer Ausbruch"] = {
413767,
413768,
413776,
},
["Grüne Matrix"] = {
418423,
420563,
423316,
423318,
424842,
425292,
425295,
425296,
426759,
426760,
426761,
427127,
},
["Über den Schwurstein nachdenken"] = {
413595,
},
["[DNT] Heat Wave"] = {
413599,
},
["Mehr Wasser"] = {
413601,
413707,
},
["Wasser stoppen"] = {
413602,
},
["[DNT] Disarm"] = {
413609,
420662,
420675,
},
["Seiten zurückbringen"] = {
413625,
},
["Glutthal"] = {
413645,
413646,
},
["[DNT] Extra Action Blocker Aura"] = {
413647,
},
["[DNT] Hot Potato Time Rift Aura"] = {
413649,
},
["[DNT] Time Rift Ping"] = {
413650,
},
["[DNT] Time Rift Impact"] = {
413653,
},
["Time Rift Screen Effect"] = {
413656,
},
["Chromiestasis"] = {
413657,
414262,
},
["Time Rift Spawn FX"] = {
413661,
417614,
417615,
},
["Time Rift Spawn FX (Large)"] = {
413662,
},
["Time Rift Spawn FX (Extra Large)"] = {
413663,
},
["Time Rift Spawn FX (Huge)"] = {
413665,
},
["Augmentation Evoker NPC Booster"] = {
413669,
},
["[DNT] Capacitor Charge"] = {
413675,
},
["[DNT] Control Panel Stacks Up"] = {
413678,
},
["[DNT] Capacitor Ping On"] = {
413680,
},
["[DNT] Capacitor Ping Off"] = {
413681,
},
["Auf Kondensator einprügeln"] = {
413682,
},
["Create Smelly Cheese  [DNT]"] = {
413691,
},
["[DNT] Control Panel Stacks Down"] = {
413696,
},
["In der Zeit gefangen!"] = {
413699,
413705,
413706,
417136,
},
["Spielzeuge werfen"] = {
413703,
413704,
414056,
},
["Widget Icons - Fire [DNT]"] = {
413708,
},
["[DNT]  Summon Rotpaw"] = {
413709,
},
["Parakausales Fragment des Seschenal"] = {
413710,
414838,
},
["[DNT] Hadwin Reacts to  Rotpaw Death"] = {
413713,
},
["[DNT] Update Phase Shift"] = {
413714,
},
["[DNT] Shades of Scarlet Guardian"] = {
413718,
},
["[DNT] Shades  of Scarlet Guardian"] = {
413719,
},
["[DNT] Kill Credit: Speak to Fearful Crusader"] = {
413721,
},
["[DNT] Gear Distributed"] = {
413723,
},
["[DNT] Kill Credit: Crusader Fades Away"] = {
413725,
},
["[DNT] Kill Credit: Speak to Dathrohan"] = {
413726,
},
["[DNT] Kill Credit: Dathrohan Fades Away"] = {
413727,
},
["[DNT] Travard goes to HQ"] = {
413728,
},
["[DNT] Kill Credit: Speak to Suzannah"] = {
413729,
},
["[DNT] Kill Credit: Suzannah Fades Away"] = {
413730,
},
["Induktion bezeugt"] = {
413731,
},
["[DNT]Lava Wave"] = {
413732,
},
["Schraubenschlüssel fallen lassen"] = {
413734,
},
["[DNT] Controller Aura"] = {
413762,
},
["Tankbedrohungsmodifikator"] = {
413765,
},
["Allgemein defensiv, passiv - Platte"] = {
413766,
463152,
1223210,
1226381,
},
["Chromie treffen"] = {
413770,
},
["Portal erschaffen: Tempel der Ordnung"] = {
413773,
},
["Portal erschaffen: Galakronds Ruhestätte"] = {
413774,
},
["Portal erschaffen: Schwarzes Imperium"] = {
413775,
},
["[DNT] Kill Credit: Talthis and Valunei Through Portal"] = {
413789,
},
["[DNT] Charged Aura"] = {
413790,
},
["[DNT] Pylon Explosion Ping"] = {
413791,
},
["[DNT] Kill Credit: Thomas Turn-In Ready"] = {
413794,
},
["[DNT] RTC - MRC"] = {
413795,
},
["[DNT] Kill Credit: Hadwin and Nolaki Through Portal"] = {
413796,
},
["[DNT] Kill Credit: Travard Through Portal"] = {
413799,
},
["[DNT] Terrified Shade Conversation 01"] = {
413801,
},
["[DNT] Terrified Shade Conversation 02"] = {
413802,
},
["Terrorhaigestalt"] = {
413805,
},
["Terrorbiss"] = {
413806,
413807,
},
["[DNT] Whisper to Player"] = {
413812,
},
["[DNT] Terrified Shade Conversation 03"] = {
413820,
},
["[DNT] Mad Shade Conversation 01"] = {
413821,
},
["[DNT] Berserk Energy"] = {
413822,
},
["[DNT] Antlered Skull"] = {
413823,
},
["(DNT) Channel: Void Ray"] = {
413826,
},
["Korn sammeln"] = {
413828,
},
["Kriecherschmettern"] = {
417532,
},
["Flammen-Umwandlung"] = {
417840,
},
["Carrying Papers [DNT]"] = {
413842,
},
["Cancel Conversations [DNT]"] = {
413844,
1249955,
1282925,
1282927,
1282929,
1282938,
},
["Fire Conversation 01 [DNT]"] = {
413845,
},
["[DNT] Zul - Area Trigger"] = {
413846,
},
["Time Signature - Start Coffee Conversation [DNT]"] = {
413847,
},
["Position bedroht"] = {
413855,
415441,
415471,
415487,
415538,
},
["Time Signature - Start Five-Eon Energy Conversation [DNT]"] = {
413856,
},
["Time Signature - Start Eonized Latte Conversation [DNT]"] = {
413857,
},
["[DNT] Start Escape"] = {
413858,
},
["Morchiestatus"] = {
413859,
},
["Öllache aufwischen"] = {
413862,
},
["Time Displaced Titanic Device 001 [DNT]"] = {
413863,
},
["Time Displaced Titanic Device 002 [DNT]"] = {
413864,
},
["Time Displaced Titanic Device 003 [DNT]"] = {
413865,
},
["[DNT] Oil Puddle - Control Aura"] = {
413866,
},
["[DNT] Summon Oil Creature"] = {
413867,
},
["[DNT] Oman Teleport Wrapper"] = {
413868,
},
["(DNT) Eyes of N'zoth"] = {
413870,
},
["KI-Regeneration/Krit"] = {
413873,
420130,
420181,
430779,
458019,
472912,
1232713,
},
["Toxischer Regen"] = {
413875,
413885,
413887,
413947,
1300710,
1300711,
1300712,
1300713,
1307316,
1307317,
1307318,
},
["Gruppenanführer"] = {
413899,
},
["Leuchtfeueraktivierung"] = {
413901,
},
["Belebter Erntebot"] = {
413907,
},
["Tapferer Kopfstoß"] = {
413909,
},
["Partywichtel"] = {
413912,
},
["Teleport to Current Target [DNT]"] = {
413915,
},
["[DND] Camera Flash"] = {
413916,
},
["Conversation Aura: Talk/Point/Question/Yes/No/ [DNT]"] = {
413917,
},
["Tapferkeit gewähren"] = {
413918,
},
["Killed Fel Illidan [DNT]"] = {
413921,
414246,
},
["Party Hat[DNT]"] = {
413926,
},
["[DND] On Quest Complete"] = {
413929,
},
["[DNT] Kick Bot"] = {
413933,
},
["Steinzerschmetterbeschuss"] = {
413943,
},
["Minor Find - Excavation Area Trigger [DNT]"] = {
413945,
},
["[DNT] Jaina Wand"] = {
413946,
},
["[DNT] Clue Spot - Spawn Spell"] = {
413948,
415550,
415890,
416295,
416359,
416632,
418368,
418701,
421549,
},
["Mechanisch aktiv"] = {
413951,
},
["Zu Tode gelangweilt"] = {
413958,
},
["Sanft pieken"] = {
413960,
},
["Burning Shader [DNT]"] = {
413963,
},
["Cancel Bunny Visual [DNT]"] = {
413974,
},
["[DNT] Kill Credit: First Black Empire Conversation"] = {
413985,
},
["Eye of Kilrogg Aura Cancel [DNT]"] = {
413988,
},
["Transaktionen zu beiderseitigem Vorteil"] = {
413989,
},
["Peitscherziehen abgeschlossen"] = {
413990,
},
["[DNT] Dummy Aura - Combat Phase"] = {
413998,
},
["Time Rift Opens [DNT]"] = {
414002,
},
["[DNT] Kill Credit: Valunei & Iriska Black Empire Conversation"] = {
414006,
},
["[DNT] Magnifying Glass Visual"] = {
414008,
},
["Saftigen Hinweis erhalten"] = {
414021,
414023,
414027,
414034,
415600,
415601,
415602,
415607,
415912,
415913,
415915,
415916,
416312,
416313,
416314,
416315,
416475,
416477,
416478,
416480,
416668,
416669,
416671,
416672,
418393,
418394,
418395,
418396,
418706,
418707,
418708,
418709,
421553,
421555,
421589,
421590,
},
["Sorgenkaffee"] = {
414024,
},
["Altar of Storms Teleport Return [DNT]"] = {
414025,
},
["Welle der Erde"] = {
414035,
},
["Furorion werfen"] = {
414043,
414054,
},
["Furorion als Welpen halten"] = {
414045,
},
["(DNT) Darkmoon Faire - Madam Shadow's Stagecoach (MA)"] = {
414048,
},
["Hinweis untersuchen"] = {
414051,
414733,
414735,
415788,
415981,
416305,
416348,
416622,
418362,
418712,
418713,
418714,
430539,
430541,
430903,
430904,
430925,
430926,
430937,
430938,
430945,
430946,
1284819,
},
["[DNT] Kill Credit: Iriska Illusion Dispelled"] = {
414063,
},
["Glorreiche Dämmerung"] = {
414065,
461246,
},
["Temporalabsenz"] = {
414069,
419450,
},
["[DNT] Valunei vs Iriska"] = {
414072,
},
["Desecrate Cloth Item (DNT)"] = {
414089,
},
["Desecrate Leather Item (DNT)"] = {
414092,
},
["Desecrate Mail Item (DNT)"] = {
414093,
},
["Desecrate Plate Item (DNT)"] = {
414094,
},
["Fungushaufen"] = {
414101,
},
["Pilzmasse"] = {
414102,
},
["[DNT] Dowsing - Concord Observatory"] = {
414104,
},
["Checkpoint 1 [DNT]"] = {
414115,
},
["Checkpoint 2 [DNT]"] = {
414116,
},
["Checkpoint 3 [DNT]"] = {
414117,
},
["Checkpoint 4 [DNT]"] = {
414118,
},
["Überfließendes Licht"] = {
414127,
461244,
},
["Hinweishappen erhalten"] = {
414128,
414129,
414130,
414331,
415775,
415776,
415777,
415972,
415974,
415976,
416301,
416302,
416303,
416343,
416345,
416346,
416623,
416624,
416625,
418363,
418364,
418365,
418690,
418691,
418692,
421561,
421563,
421564,
},
["Tanz des Windes"] = {
414132,
432180,
432181,
},
["Adamanthia, Freisetzung"] = {
414134,
414137,
},
["Grabendes Erdgeschoss"] = {
414135,
},
["Funkelndes Strahlen"] = {
414139,
461245,
1241805,
},
["[DNT] TRAIN IF NEEDED"] = {
414142,
},
["Erdrückende Schatten"] = {
422811,
431293,
431294,
},
["Sturmschnappen"] = {
414145,
417048,
417335,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Alliance (NJS)"] = {
414146,
},
["[DNT] Flamethrower Turret Control Aura"] = {
414147,
},
["Parasidiuswurzel"] = {
414148,
},
["[DNT] Lava Beam Main Aura Caster - Direction+"] = {
414149,
},
["[DNT] Flame Jet Periodic Aura"] = {
414150,
},
["[DNT] Rotate+"] = {
414151,
},
["[DNT] Flame Jet Area Trigger"] = {
414153,
},
["Time Rift Death FX"] = {
414156,
},
["Furorion als Welpen werfen"] = {
414157,
},
["[DNT] Flame Jet Area Trigger - Rotated 90"] = {
414159,
},
["[DNT] Flame Jet Periodic Aura - Rotated 90"] = {
414160,
},
["[DNT] Flamethrower Explosion"] = {
414163,
},
["[DNT] Rotate-"] = {
414165,
},
["[DNT] Lava Beam Main Aura Caster - Direction-"] = {
414166,
},
["Zorn der Inkarnation"] = {
414167,
414171,
414172,
414174,
},
["Time Rift Despawn FX"] = {
414168,
},
["Tagesanbruch"] = {
414176,
},
["Kataklysmische Auslöschung"] = {
414285,
},
["Aufsteigender Traumsprung"] = {
414194,
418560,
421783,
422114,
},
["Geladene Batterie fallen lassen"] = {
414201,
},
["Spawn Titan Disc [DNT]"] = {
414202,
414209,
},
["Licht der aufgehenden Sonne"] = {
414204,
461250,
1277651,
},
["Sammlerschützer"] = {
414210,
},
["[DNT] Destroy Creature"] = {
414215,
},
["[DNT] Explode - Missile"] = {
414218,
},
["Schattenwurzelgreifer"] = {
414219,
},
["Destroy Whistle [DNT]"] = {
414220,
},
["Spawn Mechanized Item [DNT]"] = {
414221,
414222,
},
["[DNT] Explode - Transform"] = {
414224,
},
["[DNT] Summon Bolts"] = {
414225,
},
["[DNT]Cancel Black Whelp Intro Conversation"] = {
414227,
},
["Ebyssian Dummy Nuke"] = {
414229,
},
["Teleport zum Auge von Ysera"] = {
414231,
414233,
414236,
},
["Aschenträume"] = {
414235,
414239,
414244,
414248,
},
["[DNT] Q03 - Small Clue Line Ping"] = {
414237,
},
["[DNT] Q03 - Clue Line Ping"] = {
414240,
},
["Blizzard [DNT]"] = {
414247,
},
["Grappling Hook [DNT]"] = {
414251,
},
["Spawn Murloc alexstrasza [DNT]"] = {
414252,
},
["Downbeat Data - Spawn Time-Sick Creature"] = {
414258,
},
["Zeitteleport nach Tanaris"] = {
414260,
},
["Zeitteleport von Tanaris"] = {
414261,
},
["Chromiestasis entfernen"] = {
414263,
},
["Aschenträumer"] = {
414264,
},
["[DNT] Periodic Fire the Missiles"] = {
414265,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Horde (NJS)"] = {
414270,
},
["[PH] Calibrate Thinking Hat"] = {
414272,
415588,
},
["[DNT] Tint Aura - Blue"] = {
414274,
},
["[DNT] Thomas Ghostly Cosmetic"] = {
414275,
},
["Treibende Flammen"] = {
414279,
414282,
414284,
},
["10.0.7 Intro / 10.1.0 Intro Quest Launch"] = {
414287,
},
["[DNT] Grasp Family Clones"] = {
414295,
},
["Rock Transformation [DNT]"] = {
414296,
},
["Strahlend"] = {
414308,
414309,
1226805,
1226806,
},
["Beschworener Rémy-Ernter - Fahrzeug verlassen"] = {
414313,
},
["Notfallbombenüberschreibungsstock"] = {
414314,
},
["Insektengriller"] = {
414317,
},
["Götze auf Kopf"] = {
414320,
},
["Götzenausrichtung"] = {
414322,
},
["[DNT] Create Quest Item"] = {
414325,
},
["Rémy-Sprung"] = {
414335,
414344,
},
["Getränkte Klingen"] = {
414336,
414339,
},
["Götze von Ohn'ahra"] = {
459700,
},
["Notfallbombenüberschreibungsstock fallen lassen"] = {
414341,
},
["Interagieren (mit Jetpack zum Deck der Himmelsfeuer fliegen)"] = {
414345,
},
["Interagieren (mit Jetpack zum Deck des Hordenschiffs fliegen)"] = {
414348,
},
["[DNT] Quest Credit"] = {
414352,
},
["Rémy-Sprunglandung"] = {
414354,
},
["[DNT] Doomsday Device - Control Aura"] = {
414355,
},
["Schwert-Messerhaltung"] = {
414357,
},
["[DNT] Doomsday Device Expoision Aura"] = {
414358,
},
["Elementar anheben"] = {
414359,
},
["ShowOff(Shadow)>Applaud [DNT]"] = {
414360,
},
["Conversation Aura: Talk/Question/Exclaim/ShowOff(Shadow) [DNT]"] = {
414361,
},
["[DNT] Lightning Orb Attack"] = {
414362,
},
["[DNT] Lightning Orb Aura"] = {
414364,
},
["[DNT] Summon Raygun"] = {
414366,
},
["Qualen sammeln"] = {
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
},
["Oman Letter Quest Push [DNT]"] = {
414384,
},
["Verderbter Greif"] = {
414386,
},
["Fernsteuerung"] = {
414394,
459652,
},
["[DNT] Timeport to Val'sharah"] = {
414395,
},
["Cosmetic Aura: Book Creature [DNT] - Fade Out"] = {
414402,
414404,
},
["[DNT] Dowsing - Dragonskull Cave"] = {
414405,
},
["[DNT] Slow Up Jump Test"] = {
414413,
414418,
414432,
414441,
424672,
424676,
424681,
425185,
},
["Interact with Jetpack [DNT]"] = {
414414,
},
["Greifhakenkürbis"] = {
414415,
414417,
},
["Blubberblasen-Blasrohr"] = {
414419,
414636,
},
["[DNT] Slow Up Jump Test - fall to ground"] = {
414421,
424677,
425186,
},
["Off the Page Despawn Visual"] = {
414423,
414517,
},
["[DNT] Spellvis for Pitted Blade"] = {
414429,
},
["Feurige Rechtschaffenheit"] = {
414443,
414450,
},
["[DNT] Summon Hostile Elemental"] = {
414453,
415415,
417203,
419317,
427703,
},
["Gezackte Kiemen"] = {
414466,
},
["Abreibungsausgabefläche"] = {
414473,
},
["Splitterflammenschmuggelware"] = {
414474,
},
["Feuerschmerz-Anzeigemodus"] = {
414475,
},
["[DNT] Firehurts Display Mode - Summon"] = {
414484,
},
["Killed HvA Varian [DNT]"] = {
414487,
},
["[DNT] Soulstone Cosmetic"] = {
414490,
414495,
},
["Verstörende Präsenz"] = {
414505,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["Mal von Fyr'alath"] = {
422805,
},
["Steinbrecherbeschuss"] = {
414604,
414605,
414656,
416717,
416720,
},
["Schmerzvolles Brüllen"] = {
414544,
414545,
},
["[DNT] Tracking Quest: Forsaken Heritage"] = {
414546,
},
["[DNT] Tracking Quest: Night Elf Heritage"] = {
414550,
},
["Lodernde Beschwörungen"] = {
414558,
414561,
},
["Adamanthia - Nachspiel"] = {
414563,
416033,
},
["Adamanthia, Aufräumen"] = {
414568,
},
["Artifact Transformation [DNT]"] = {
414571,
415390,
417155,
417977,
419255,
427414,
427497,
428183,
428441,
},
["Lavaball"] = {
414586,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["Schwingenschmelzende Flammen"] = {
414603,
414608,
},
["Abklingzeitrate"] = {
414611,
},
["Schlachtflagge"] = {
414612,
},
["Iggy kennenlernen"] = {
414631,
},
["Völlig mit Dreck bedeckt"] = {
414633,
415022,
},
["Ziemlich mit Dreck bedeckt"] = {
414637,
415101,
},
["Catcher 1 [DNT]"] = {
414638,
414639,
447436,
1255576,
1255578,
},
["Generic Ride Aura Seat 1 - 1000 yard range"] = {
414640,
},
["Kaum mit Dreck bedeckt"] = {
414641,
415103,
},
["Generic Ride Aura Seat 2 - 1000 yard range"] = {
414643,
},
["Generic Ride Aura Seat 3 - 1000 yard range"] = {
414645,
},
["Generic Ride Aura Seat 4 - 1000 yard range"] = {
414646,
},
["Empowering [DNT]"] = {
414648,
414649,
},
["Fischiges Schmettern"] = {
414665,
},
["Gefundene Vorräte"] = {
414667,
414682,
},
["[DNT] Tint Aura - Frozen - Blue"] = {
414672,
},
["Riesenkürbis beschwören"] = {
414674,
414676,
429477,
429478,
},
["Score Area Trigger"] = {
414675,
},
["[DNT] Area Trigger Enter Spell - Summon Clone"] = {
414681,
},
["Riesenkürbisseil"] = {
414685,
},
["[DNT] Player Clone"] = {
414688,
1261929,
1261930,
},
["[DNT] Player Clone - Reverse Cast"] = {
414690,
},
["[DNT] Frozen Time Rift Spawn - No Missile"] = {
414699,
},
["Zahn-und-Bolzen-Meter"] = {
414701,
},
["Gesegneter Fokus"] = {
414708,
},
["Killed Black Empire Boss [DNT]"] = {
414709,
},
["[DNT] Clone Summoned"] = {
414710,
},
["[DNT] Ping Lysander and Arko'narin in Stormwind"] = {
414712,
},
["Traumsprungzephire"] = {
414731,
},
["Pilzsprungplattform"] = {
414744,
414745,
414746,
414781,
414797,
414997,
416776,
1269267,
1282870,
1282872,
},
["[DNT] 20% Ping"] = {
414749,
},
["[DNT] 40% Ping"] = {
414750,
},
["[DNT] 60% Ping"] = {
414752,
},
["[DNT] 80% Ping"] = {
414753,
},
["Schlackenschmettern"] = {
414758,
},
["[DNT] Player Clone - Dracthyr"] = {
414759,
},
["Stark mit Dreck bedeckt"] = {
414767,
415088,
},
["Höllenbestien rufen"] = {
414768,
},
["Durchdringende Qual"] = {
414834,
},
["[DNT] Research Familiar - Transfer Info"] = {
414788,
414790,
},
["Nacht"] = {
414789,
417680,
},
["Geschmolzener Schlacknamit"] = {
414793,
414794,
},
["Channel [DNT]"] = {
414798,
472042,
},
["Elemental Energize Ping - Minor Finds [DNT]"] = {
414804,
},
["Elemental De-Energize Ping - Minor Finds [DNT]"] = {
414805,
},
["[DNT] Channel to Minor Find"] = {
414807,
},
["[DNT] Summon Collider"] = {
414821,
414822,
416764,
},
["Transform: Visage -> Dragon (Vyranoth) [DNT]"] = {
414833,
414835,
419533,
419534,
},
["[DNT] Quest Launch"] = {
414840,
},
["Transform: Visage -> Dragon (Fyrakk) [DNT]"] = {
414845,
414846,
},
["[DNT] Suffusion Camp Complete"] = {
414847,
},
["Fackelaura"] = {
414848,
424115,
},
["Finalwährung"] = {
414849,
416275,
},
["Namen verbergen"] = {
414853,
},
["Parakausales Fragment von Sulfuras"] = {
414857,
414858,
},
["Effekt"] = {
414859,
},
["Gripsi beschwören"] = {
414861,
},
["Pilzsprung"] = {
414862,
422351,
},
["Boffins Following Player [DNT]"] = {
414863,
},
["Torch Aura (beam)"] = {
414868,
},
["Versteckter Peitscher"] = {
414871,
},
["Torch Aura (Energized)"] = {
414876,
},
["Evoker Augmentation 10.1 Class Set 2pc"] = {
414877,
},
["Evoker Augmentation 10.1 Class Set 4pc"] = {
414878,
},
["Darkmoon Faire Teleport - Phineas [DNT]"] = {
414879,
},
["Wählender"] = {
414880,
},
["Fyrakks sengender Blick"] = {
414885,
},
["[DNT] Ruska Ping - Artifact Found"] = {
414886,
},
["[DNT] Ruska Ping - Monster Found"] = {
414889,
},
["[DNT] Ruska Ping - Rock Found"] = {
414890,
},
["BIG Bunny Visual [DNT]"] = {
414894,
},
["[DNT] Ruska Ping - Unique Find Unearthed"] = {
414897,
},
["[DNT] Q07b - Despawn Clone"] = {
414927,
},
["Q03 - Abandon"] = {
414930,
},
["Conversation - Ironus Quest 01"] = {
414931,
},
["Dreckstoß"] = {
414933,
1263871,
},
["Prinzessin Vorquistrasza"] = {
416679,
},
["Kriegsschläge"] = {
414951,
},
["Aus Flammen geboren"] = {
1219307,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["Illusorische Verzierung: Träume"] = {
414947,
},
["[PH] Torch Area Trigger (locked object)"] = {
414948,
},
["Torch Aura (beam) Locked Object"] = {
414954,
},
["[DNT] Niffen Wagon - Full, Meat"] = {
414956,
},
["[DNT] Hologram Aura"] = {
414958,
1225831,
1259857,
},
["[DNT] Travard Returns"] = {
414960,
},
["[DNT] Summon Hologram"] = {
414961,
},
["[DNT] Hologram Rotation"] = {
414963,
},
["[DNT] Ping Hologram Projector"] = {
414964,
},
["Pilzzart"] = {
414965,
414987,
415298,
415366,
},
["Zeitverschobene Welle"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["Versengende Wurzeln"] = {
417660,
417662,
417663,
418654,
422614,
},
["Zeitverschobene unsichtbare Welle"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["Durchtränkende Kugel"] = {
414998,
414999,
415000,
415017,
415145,
417269,
},
["Rankenmarsch"] = {
415009,
415011,
415047,
},
["Schwerthaltung"] = {
415020,
},
["[DNT]Aurantia Summon Zone Aura Version"] = {
415026,
},
["[DNT]Aurantia Maintain Guardian Zone Aura Version"] = {
415027,
},
["[DNT]Ping Aurantia for Guardian"] = {
415030,
},
["Major Find Excavation Area Trigger [DNT]"] = {
415031,
416223,
417370,
},
["Vollgestopft!"] = {
415032,
},
["Kalte Erholung"] = {
415035,
},
["Furcht um Euer Leben"] = {
415036,
415038,
},
["Eternus Explained [DNT]"] = {
415039,
},
["Elemental Energize Ping [DNT}"] = {
415053,
},
["Kill Credit Timer [DNT]"] = {
415056,
415418,
417196,
417236,
417247,
420970,
427574,
430663,
472257,
},
["[DNT]Incense Brew Accept Aura"] = {
415060,
},
["[DNT]Cancel Incense Brew Aura"] = {
415061,
},
["[DNT]Cancel Incense Herbs Aura"] = {
415064,
},
["[DNT]Cancel Incense Crystals Aura"] = {
415065,
},
["[DNT]Cancel All Incense Auras"] = {
415067,
},
["[DNT]Incense Slime Mix In Kill Credit"] = {
415074,
},
["Ausgrabung begonnen!"] = {
415075,
},
["Axthaltung"] = {
415090,
},
["Messerhaltung"] = {
415094,
},
["Zeit weiterlaufen lassen"] = {
415095,
417816,
418758,
},
["Leicht mit Dreck bedeckt"] = {
415102,
},
["Riverbed - Despawn De-Energize Objects [DNT]"] = {
415107,
},
["[DNT] Back En-masse"] = {
415110,
},
["[DNT] Valunei Hammer of Wrath Event"] = {
415111,
},
["Inkarnation des Todes"] = {
415245,
},
["Frost sammeln"] = {
415136,
},
["[DNT] Torch Unlock"] = {
415137,
},
["Junges Vorquin beruhigen"] = {
415141,
},
["Time Signature - Q4/Q5 Complete Ping [DNT]"] = {
415146,
},
["Mondkin-Chaos"] = {
415147,
415151,
},
["[DNT] Moonkin Summon 1"] = {
415148,
},
["Flatterlibelle einfangen"] = {
415149,
},
["Flunkerbaby fangen"] = {
415152,
},
["Portal zur Exoramas"] = {
415164,
},
["Schutze stabilisieren"] = {
415166,
},
["Buch \"borgen\""] = {
415167,
},
["Step 04 Weeds [DNT]"] = {
415171,
},
["Aufwachen!"] = {
415174,
415177,
},
["Create Melly's Metronographer++ item [DNT]"] = {
415178,
},
["Untod befehligen"] = {
415180,
},
["Spawn Mantid Item [DNT]"] = {
415181,
415183,
},
["Mondkinsprung"] = {
415185,
415186,
},
["Urtümlicher Tsunami"] = {
415187,
},
["Mondsturz"] = {
415188,
},
["Welle beschwören"] = {
415191,
},
["Mondmüde"] = {
415192,
},
["Killed Scourge Boss [DNT]"] = {
415194,
},
["Eye of Kilrogg Aura Cance - Selfl [DNT]"] = {
415198,
},
["Unkrautziehen abgeschlossen"] = {
415202,
},
["[DNT] Send Event: To Wisp"] = {
415203,
},
["[DNT] Tracking Quest"] = {
415206,
436735,
436766,
436768,
436777,
436778,
438930,
466959,
1232626,
},
["Endlos verwobene Fäden"] = {
415207,
418220,
418491,
420889,
},
["Lebensfäden"] = {
415208,
420890,
423094,
423357,
425746,
425772,
425773,
425778,
425781,
427136,
427139,
427140,
427141,
427186,
427741,
427870,
},
["[DNT] Tracking Quest: Reset Quests"] = {
415210,
},
["[DNT] Ping Spell: Q03 Conversation"] = {
415211,
},
["Traumsprungherzblume"] = {
415216,
415224,
415225,
415239,
},
["Ruferklassenset 10.0, Verstärkung, 4 Teile"] = {
415221,
},
["Ruferklassenset 10.0, Verstärkung, 2 Teile"] = {
415222,
},
["Abfallkanonenkugel"] = {
415234,
415235,
},
["Wellenzähler"] = {
415238,
},
["Portal anpingen"] = {
415248,
},
["Bomb Lobber Visual"] = {
415255,
},
["Ewigflammenschild"] = {
415256,
},
["Shrapnel Spreader Visual"] = {
415258,
},
["[DNT] Test Inebriation (Movement Only)"] = {
415261,
},
["Tückisches Gelächter"] = {
418135,
},
["Versammelnde Flammen"] = {
415263,
415265,
415278,
},
["Flamethrower Visual"] = {
415271,
},
["Sniper Rifle Visual"] = {
415273,
},
["Traumsprungwinterschlaf"] = {
415275,
415277,
},
["Chaingun Visual"] = {
415276,
},
["[DNT] Despawn Phase"] = {
415283,
},
["Parakausales Fragment von Donnerflosse, Feuchtklinge des Gezeitensuchers"] = {
415410,
},
["Vine Visual [DNT]"] = {
415285,
},
["[DNT] Send Event: Conversation at Jaedenar"] = {
415286,
},
["Bomb Visual"] = {
415291,
},
["Eruption [DNT]"] = {
415293,
},
["Feuersaat verteilen"] = {
415294,
415296,
415302,
},
["Hitzkopf"] = {
415295,
415313,
415316,
415318,
415330,
416342,
},
["Umschlingender Sprössling"] = {
415307,
},
["Urteil"] = {
1313480,
},
["Brennende Verschmelzung"] = {
415310,
},
["[DNT] Dowsing - Igira's Watch"] = {
415317,
},
["Summon Murloc You [DNT]"] = {
415321,
415323,
},
["Murloc-Ich beschwören"] = {
415322,
415324,
},
["Kill Credit: Larodar [DNT]"] = {
415328,
},
["Intervall"] = {
415347,
415348,
415350,
415351,
415353,
},
["Ausgelaugte Träume"] = {
415349,
},
["Summon (DNT)"] = {
415376,
418277,
461206,
1307514,
},
["Death Ping [DNT]"] = {
415379,
},
["Start Conversation: Talking Heads 4 [DNT]"] = {
415381,
},
["Start Conversation: Talking Heads 5 [DNT]"] = {
415382,
},
["Start Conversation: Talking Heads 8 [DNT]"] = {
415384,
},
["Start Conversation: Talking Heads 7 [DNT]"] = {
415385,
},
["Start Conversation: Talking Heads 6 [DNT]"] = {
415386,
},
["Start Conversation: Talking Heads 9 [DNT]"] = {
415387,
},
["Start Conversation: Talking Heads End [DNT]"] = {
415389,
},
["Mehr Beben"] = {
415393,
415394,
},
["Beben beenden"] = {
415396,
415397,
},
["Tower - Clear All + Despawn [DNT]"] = {
415400,
},
["Minor Find Excavation Area Triggers [DNT]"] = {
415402,
417198,
422665,
},
["Fungussturm"] = {
415404,
415406,
425293,
},
["Güte"] = {
415416,
},
["History Viewed [DNT]"] = {
415417,
417249,
},
["Traumpfad der Flamme"] = {
415419,
},
["Milbe beschwören (SHY)"] = {
415432,
},
["Arkane Kanalisierung mit Portal"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
},
["Schwere Kanonenkugeln tragen"] = {
415461,
},
["Zurückspulen!"] = {
415468,
},
["Bunny Visual + Area Trigger [DNT]"] = {
415476,
417152,
417972,
422633,
},
["Step 06 Mulch [DNT]"] = {
415477,
},
["Essenzverschlinger"] = {
415479,
415673,
415676,
},
["Despawn De-Energize Objects [DNT]"] = {
415485,
},
["Verblassen des Zeitrissportals"] = {
415490,
},
["Pilzansturm"] = {
415491,
415492,
415493,
415494,
415496,
},
["Bombe zerstören"] = {
415500,
415501,
},
["Medaillen"] = {
415504,
415655,
419953,
466687,
},
["[DNT] Kill Credit: Nolaki Freed"] = {
415505,
},
["Fungussprung"] = {
415508,
415509,
415510,
},
["[DNT] Tree Defender Aura"] = {
415514,
415542,
},
["Traumsprunganleitung"] = {
415520,
415615,
415627,
415840,
415841,
420429,
420432,
420433,
420434,
420435,
420436,
420437,
420438,
420439,
420440,
},
["Wellenlimit"] = {
415526,
},
["[DNT] Tree Defender"] = {
415527,
},
["[DNT] EAB Spot Rewind"] = {
415528,
},
["[DNT] Tree Defender 2"] = {
415534,
},
["Weidenmann der Schatten"] = {
415536,
415547,
},
["Rennzeiten: Rubinlebensschrein-Schleife"] = {
415541,
},
["Superblüte – Fahrzeug fahren"] = {
415546,
},
["Portal Visual [DNT]"] = {
415548,
},
["Aschebombe"] = {
415555,
415556,
415557,
415559,
},
["Wolfsherz"] = {
415558,
},
["[DNT] Wickerman of Shadows Cosmetic"] = {
415563,
},
["Arrow Visual [DNT]"] = {
415565,
415572,
},
["Silber"] = {
415566,
},
["[DNT] Summon Guardian: Lysander Starshade"] = {
415573,
415583,
418649,
418650,
},
["[DNT] Summon Guardian: Arko'narin Starshade"] = {
415574,
415580,
},
["Weidenmann der Wahnvorstellungen"] = {
415575,
415577,
},
["[DNT] Wickerman of Delusions Cosmetic"] = {
415578,
},
["[DNT] Skull of Guldan Aura"] = {
415579,
},
["Mit Stein Zwiesprache halten"] = {
415582,
},
["Binding Visual [DNT]"] = {
415584,
415586,
},
["Umsicht der Wächterin"] = {
415592,
},
["[DNT] Small Clue Line Ping"] = {
415595,
415910,
416309,
416460,
416661,
418376,
},
["Eingeschlossenes Schicksal"] = {
415603,
},
["[DNT] Medium Clue Line Ping"] = {
415608,
415917,
416310,
416470,
416662,
418375,
},
["Weidenmann der Dornen"] = {
415611,
415612,
},
["Großes eingeschlossenes Schicksal"] = {
415621,
415622,
417275,
417276,
},
["[DNT] Wickerman of Thorns Cosmetic"] = {
415618,
},
["Activate Murloc Heroes [DNT]"] = {
415619,
},
["[DNT] Spellvis for Djaradin Spear"] = {
415620,
},
["Weidenmann der Funken"] = {
415629,
415630,
},
["[DNT] Wicker man of Embers Cosmetic"] = {
415631,
},
["[DNT] Felemental Boss Aura"] = {
415634,
},
["Rennzeiten: Wildreservat-Slalom"] = {
415638,
},
["Rennzeiten: Glutstrom-Flug"] = {
415639,
},
["Rennzeiten: Flusslauf des Hohen Blätterdachs"] = {
415640,
},
["Rennzeiten: Uktuluter Küstenachter"] = {
415641,
},
["Rennzeiten: Schwingenrastkreisel"] = {
415642,
},
["Rennzeiten: Blitzfrost-Überflug"] = {
415643,
},
["Rennzeiten: Wildreservat-Parcours"] = {
415644,
},
["Wie es vorhergesehen war"] = {
416874,
},
["Rennzeiten: Sonnentüpfelhainstrecke"] = {
415650,
},
["Rennzeiten: Moor-Durchflug"] = {
415652,
},
["Rennzeiten: Schluchtflusslauf"] = {
415653,
},
["Rennzeiten: Smaragdgartenaufstieg"] = {
415654,
},
["Rennzeiten: Maruukaispurt"] = {
415656,
},
["Rennzeiten: Spurt zum Spiegel des Himmels"] = {
415657,
},
["Rennzeiten: Stromschnellenstrecke"] = {
415658,
},
["Rennzeiten: Sprint des Azurblauen Gebirges"] = {
415659,
},
["Rennzeiten: Slalom des Azurblauen Gebirges"] = {
415660,
},
["Rennzeiten: Vakthrosaufstieg"] = {
415661,
},
["Rennzeiten: Iskaara-Tour"] = {
415662,
},
["Rennzeiten: Frostland-Überflug"] = {
415663,
},
["Rennzeiten: Archivring"] = {
415664,
},
["Rennzeiten: Flug des Wallenden Walds"] = {
415665,
},
["Rennzeiten: Tyrhold-Tournee"] = {
415666,
},
["Rennzeiten: Klippenrundstrecke"] = {
415668,
},
["Rennzeiten: Akademieaufstieg"] = {
415669,
},
["Rennzeiten: Gartenpromenade"] = {
415670,
},
["Rennzeiten: Kreuz und quer durch die Höhlen"] = {
415671,
},
["Waffenständer der Bluthorde"] = {
415686,
415687,
415688,
},
["Waffenständer der großen, glorreichen Allianz"] = {
415689,
415690,
415691,
},
["Riesenbombe ziehen"] = {
415694,
415695,
},
["Bombenbewegung"] = {
415696,
},
["Blutmine"] = {
415698,
415700,
415701,
},
["Undurchdringlicher Schild des Lichts"] = {
415721,
415722,
},
["Reinklatschen"] = {
415753,
},
["[DNT] Listener"] = {
415772,
},
["[DNT] Large Clue Line Ping"] = {
415779,
415977,
416311,
416471,
416663,
418374,
},
["Kriegsgefangenenketten"] = {
415784,
415785,
},
["Rennzeiten: Sturmrisskrater-Rundflug"] = {
415789,
},
["Rennzeiten: Morqutaufstieg"] = {
415790,
},
["Rennzeiten: Nistklufttour"] = {
415791,
},
["Rennzeiten: Südinselroute"] = {
415792,
},
["Rennzeiten: Kalderakurven"] = {
415793,
},
["Rennzeiten: Verbotene-Insel-Eile"] = {
415794,
},
["Rennzeiten: Kristallkreisel"] = {
415795,
},
["Rennzeiten: Kalderarundflug"] = {
415796,
},
["Rennzeiten: Schwefelhast"] = {
415797,
},
["Rennzeiten: Schimmerslalom"] = {
415798,
},
["Rennzeiten: Loamm-Jagd"] = {
415799,
},
["Rennzeiten: Schwefelsprint"] = {
415800,
},
["[DNT] Arcane Familiar - Split Up"] = {
415802,
415807,
415809,
415855,
415856,
415857,
416472,
416473,
416474,
416664,
416665,
416667,
418382,
418391,
418392,
418686,
418687,
418688,
},
["Trank der schwindenden Träume"] = {
415810,
},
["Erschaffungszauber für Wachoffizier"] = {
415825,
444462,
},
["Triangulation"] = {
415826,
},
["Traumschritt"] = {
415827,
},
["[DNT] Horseman Aura A"] = {
415830,
},
["[DNT] Horseman Aura B"] = {
415831,
},
["[DNT] Horseman Aura C"] = {
415832,
},
["[DNT] Horseman Aura D"] = {
415833,
},
["[DNT] Horseman Aura E"] = {
415834,
},
["[DNT] Horseman Unique Auras"] = {
415844,
},
["Heiliges Armageddon"] = {
415847,
},
["Bitte sehr!"] = {
415849,
416105,
},
["Schlummern"] = {
415854,
},
["Glutfluch"] = {
415858,
415861,
415862,
415923,
415925,
415941,
415944,
415955,
415956,
415958,
415960,
415984,
415985,
415987,
415990,
416019,
416021,
416022,
416024,
416164,
416165,
416167,
416168,
416172,
416173,
416175,
416177,
416178,
416179,
416180,
416181,
},
["[DNT] Earth Site Marker Aura"] = {
415859,
},
["[DNT] Water Site Marker Aura"] = {
415860,
},
["Asynchronität"] = {
415863,
418619,
},
["Rennzeiten: Teufelstour"] = {
415866,
},
["Rennzeiten: Winterwanderung"] = {
415867,
},
["Rennzeiten: Nordrassilspirale"] = {
415868,
},
["Rennzeiten: Hyjalheißfuß"] = {
415869,
},
["Rennzeiten: Raketenbahnritt"] = {
415870,
},
["Rennzeiten: Eschentalecke"] = {
415871,
},
["Rennzeiten: Durotardurchquerung"] = {
415872,
},
["Rennzeiten: Webergewebe"] = {
415873,
},
["Rennzeiten: Desolacedrift"] = {
415874,
},
["Rennzeiten: Großer Schluchtsturzflug"] = {
415875,
},
["Rennzeiten: Rasierklingenrondell"] = {
415876,
},
["Rennzeiten: Faden der Tausend Nadeln"] = {
415877,
},
["Rennzeiten: Feralasschuttstreifzug"] = {
415878,
},
["Rennzeiten: Ausmaß von Ahn'Qiraj"] = {
415879,
},
["Rennzeiten: Uldumumkreis"] = {
415880,
},
["Rennzeiten: Kraterkreisel von Un'Goro"] = {
415881,
},
["[DNT] Banshee Queen Aura"] = {
415882,
},
["Remove 1 Out of Sync Stack [DNT]"] = {
415888,
},
["[DNT] Dragon Isles - Sound Enabler- WAR Machine"] = {
415889,
},
["Bombenwerfer"] = {
415893,
415894,
415951,
416725,
},
["Schrapnellverteiler"] = {
415896,
416476,
416726,
417227,
},
["(DNT) Shadow Channelling"] = {
415897,
},
["Schienengewehr"] = {
415900,
},
["Kurbelknall"] = {
415902,
415903,
415904,
415905,
416564,
416730,
},
["[DNT]Whelp: Sleep Zzz (small)"] = {
415911,
},
["Verbesserte Massenunsichtbarkeit"] = {
415945,
},
["[DNT] Credit Event"] = {
415950,
},
["Time Slime Prime Combat Start Conversation [DNT]"] = {
415952,
},
["Fallender Stein"] = {
415963,
416023,
416060,
416174,
},
["Zahn-und-Bolzen-Meter: Fertigkeitsleiste anwenden"] = {
415964,
},
["[PH] Cogs  Area Trigger"] = {
415965,
},
["Schaumige Gebräue"] = {
415967,
415968,
1220448,
1220492,
1220502,
1220503,
},
["Valdrakkenblasen abbrechen"] = {
415969,
},
["Ruferwarnungen"] = {
415970,
416016,
416025,
416026,
416107,
416110,
},
["[DNT] Spellvis for Tuskarr Scaling Knife"] = {
415979,
},
["[DNT] Spellvis for Kebab"] = {
415982,
},
["[DNT] Kill Credit: Fel Portal Closed"] = {
416018,
},
["Lysander signalisieren"] = {
416036,
},
["Träumende Hingabe"] = {
416120,
416122,
416123,
416127,
},
["Verrottende Lache"] = {
416067,
},
["Phase Blocker [DNT]"] = {
416078,
},
["BIG Bunny Visual + Area Trigger [DNT]"] = {
416088,
418597,
418677,
},
["Öl ins Feuer"] = {
416094,
1262017,
1262035,
},
["[DNT] On the Move"] = {
416097,
417853,
434979,
441721,
441774,
444457,
447896,
},
["[DNT] Cancel On the Move"] = {
416098,
417854,
},
["Traumsprungtraumfall"] = {
416101,
},
["(DNT) Channel: Amber"] = {
416109,
},
["[DNT] Centaur Site Marker Aura"] = {
416119,
},
["Zeitwege herbeirufen"] = {
416121,
416130,
},
["Event Push [DNT]"] = {
416126,
424112,
424118,
425744,
425776,
427232,
427903,
428899,
429041,
430911,
431155,
431237,
431369,
431930,
432848,
434667,
436959,
437170,
454639,
455204,
458394,
458451,
458837,
458862,
459354,
459701,
460481,
461469,
464214,
464436,
468155,
470144,
472274,
472586,
472857,
472967,
473404,
474403,
1214045,
1222198,
1222200,
1223045,
1223208,
1223737,
1223849,
1224820,
1224846,
1225289,
1225821,
1227970,
1230625,
1252011,
1256669,
1261450,
1264647,
1265975,
1266771,
1266959,
1267224,
1269174,
1270950,
1286811,
},
["RTC 1st Pass [DNT]"] = {
416129,
},
["(DNT) Summon Klaxxi Warriors"] = {
416131,
},
["Teufelswurzrankenziehen"] = {
416138,
},
["Ernter - Sprechen"] = {
416140,
},
["Seuchenbelastung"] = {
416142,
},
["Red Eyes [DNT]"] = {
416146,
},
["[DNT] Bloodfeast Aura"] = {
416147,
},
["Ewigen Hüter beschwören"] = {
416148,
416152,
420049,
420058,
},
["[DNT] Clue Spot, Jackpot"] = {
416161,
416163,
416169,
416176,
416193,
417001,
},
["(DNT) Amber Pool"] = {
416171,
},
["Dämonisches Können"] = {
416183,
},
["[DNT] Meat Missiles"] = {
416187,
},
["Beute deaktivieren"] = {
416190,
},
["Monstrositätenklumpen tragen"] = {
416191,
},
["Unbarmherzigkeit"] = {
416192,
1266328,
},
["[DNT] Infinite Summoner Enter Combat Lockout"] = {
416195,
},
["[DNT] Encounter: In Lower Floor Area Trigger"] = {
416202,
},
["[DNT] Test Mounting in Combat"] = {
416203,
},
["[DNT]Cancel Red Whelp Intro Conversation"] = {
416204,
},
["In den Riss werfen"] = {
416208,
},
["[DNT] Meat Rift Impact"] = {
416211,
},
["Mit unhöflichen Kritzeleien bedeckt"] = {
416214,
},
["Eine Weile bleiben"] = {
416217,
449068,
},
["[DNT] Send Event: Conversation in Shadow Hold's Lower Floor"] = {
416218,
},
["Lord Schattenfluchs Seelenstein"] = {
416219,
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["Zwergenmedizin"] = {
419775,
421373,
449197,
458119,
460909,
},
["[DNT] Bloody Rift Explosion"] = {
416226,
},
["Temporalprojektion"] = {
416231,
},
["Robuster Stein"] = {
416233,
},
["Tower - Major Find - Clear All + Despawn [DNT]"] = {
416235,
},
["Würgende Dunkelheit"] = {
416236,
},
["Den Lauf der Geschichte beobachten"] = {
416240,
},
["[DNT]Cancel Bronze Whelp Intro Conversation"] = {
416243,
},
["Ping De-Energize Creature [DNT]"] = {
416248,
},
["De-Energize Stomp Aura [DNT]"] = {
416249,
},
["[DNT] Create Item: Waking Lotus"] = {
416253,
},
["[DNT] Dormant Temporal Rift"] = {
416260,
},
["RAF2"] = {
416269,
},
["Ehre der Verlassenen"] = {
416270,
},
["[DNT] RP Aura"] = {
416279,
435549,
},
["[DNT] Elemental Familiar - Split Up"] = {
416286,
416289,
416291,
},
["Unheilvoller Einschlag"] = {
416341,
},
["[DNT] Book Storm"] = {
416353,
},
["Akolyth der Schattenflamme"] = {
416361,
},
["[DNT] Book Aura"] = {
416362,
},
["[DNT]Cancel Blue Whelp Intro Conversation"] = {
416363,
},
["[DNT]Cancel Green Whelp Intro Conversation"] = {
416365,
},
["[DNT] Book Storm Area Trigger FX"] = {
416367,
},
["Blendender Frost"] = {
416369,
},
["Vorschlaghammerschaufel"] = {
416370,
},
["De-Energize Self [DNT]"] = {
416371,
},
["[DNT] Delusion Curse Visual"] = {
416479,
},
["Entfesseltes Inferno"] = {
416506,
},
["[DNT] Delusion Clone Mirror"] = {
416555,
},
["Railgun"] = {
416556,
416728,
417243,
},
["[DNT] Area Trigger Ping"] = {
416559,
},
["[DNT] Ride Book Vehicle"] = {
416566,
},
["Seiten ausreißen"] = {
416592,
420230,
},
["Xavius' Schachzug"] = {
416615,
},
["Schreckenswind beschwören"] = {
416616,
},
["[DNT] Nest Interact"] = {
416617,
},
["Verdammnisblüte"] = {
416621,
},
["Pausiert"] = {
416633,
420108,
424193,
424437,
},
["[DNT] Despawn Bunny"] = {
416666,
},
["[DNT] Delusions AT Cosmetic Despawn"] = {
416670,
416674,
416677,
416680,
416698,
416700,
416702,
416703,
416704,
416705,
},
["[DNT] Book Destroyed"] = {
416673,
},
["Prinzessin Vorquistrasza erlernen"] = {
416678,
},
["Annuna erlernen"] = {
416693,
},
["Pallibrius erlernen"] = {
416695,
},
["Somnius erlernen"] = {
416696,
},
["Identifizierter Gegenstand"] = {
416697,
},
["[DNT] Test Required Mount Capability Flags"] = {
416707,
},
["[DNT] Ping: Start Ceremony"] = {
416711,
},
["[DNT] Play Scene: Facial Marking Runes"] = {
416712,
},
["Flamme intensivieren"] = {
416714,
},
["Explosionszone"] = {
416719,
451755,
},
["[DNT] Slain"] = {
416723,
},
["Waffe der Bluthorde"] = {
416731,
},
["Waffe der großen, glorreichen Allianz"] = {
416732,
},
["[DNT] Facial Marking: Conversation Start"] = {
416733,
},
["[DNT] Facial Marking: Completed"] = {
416734,
},
["[DNT] Facial Marking: Cancel Scene"] = {
416735,
},
["Teleport: Ulderoth"] = {
416736,
},
["Teleport: Azewut"] = {
416737,
},
["Teleport: Azq'roth"] = {
416738,
},
["Teleport: Die Kriegslande"] = {
416739,
},
["Teleport: A.Z.E.R.O.T.H."] = {
416740,
},
["Schlingenwurf"] = {
416750,
},
["[DNT] Test Sound Titan Channel Omni"] = {
416756,
442996,
},
["[DNT] Ice Block Aura"] = {
416762,
},
["[DNT] Ghostly Cosmetic"] = {
416779,
423645,
},
["[DNT] Kick Ice Block Extra Action Aura"] = {
416781,
},
["[DNT] Infinite Summoner - Cosmetic Channel - Out of Combat"] = {
416783,
},
["Gefrorenes Herz treten"] = {
416784,
},
["[DNT] Trigger Spot"] = {
416786,
},
["Aufgewärmt"] = {
416787,
},
["Erntefackel aufstellen"] = {
416794,
},
["Speer zurückgebracht"] = {
416795,
416823,
416824,
},
["Überschüssige Erntefackel"] = {
416796,
},
["[DNT] Face Crystal"] = {
416797,
},
["[DNT] Ice Block Enters Portal"] = {
416801,
},
["[DNT] Fightin' Greens"] = {
416802,
419586,
421864,
},
["[DNT] Into the Portal"] = {
416808,
},
["Pterrordaxschlag"] = {
416810,
},
["Gegenstände entfernen: Teufelskiefernzapfen"] = {
416815,
},
["Höllische Dezimierung"] = {
416817,
},
["Verwüsterexplosion"] = {
416819,
},
["[DNT] Ice Block Eject All Passengers"] = {
416821,
},
["[DNT] Exit Ice Block"] = {
416822,
},
["Mondfinsternis"] = {
1233272,
},
["Chaosbrandmal - Kopie"] = {
416829,
416830,
},
["Formbare Monstrosität"] = {
416831,
},
["[DNT] Ride Frost Giant"] = {
416832,
},
["[DNT] Despawn Ping"] = {
416835,
429035,
433965,
1232525,
},
["10.1 Loamm Niffen Alt Rep Buff Quick Change [DNT]"] = {
416836,
417362,
},
["Rennzeiten: Gilneasgambit"] = {
416839,
},
["Rennzeiten: Luftspaß von Loch Modan"] = {
416840,
},
["Rennzeiten: Sengslalom"] = {
416841,
},
["Rennzeiten: Schattenschrecken"] = {
416842,
},
["Rennzeiten: Totenwindtour"] = {
416843,
},
["Rennzeiten: Elwynnetappe"] = {
416844,
},
["Rennzeiten: Gurubashigala"] = {
416846,
},
["Rennzeiten: Eisenschmiedeerkundung"] = {
416847,
},
["Rennzeiten: Funke der Verwüsteten Lande"] = {
416848,
},
["Rennzeiten: Pestländerprüfung"] = {
416849,
},
["Rennzeiten: Beutebuchtgeballer"] = {
416850,
},
["Rennzeiten: Luntenbrand-Rundenstunt"] = {
416851,
},
["Rennzeiten: Krazzwerke-Kaos"] = {
416852,
},
["Rennzeiten: Rotkammrally"] = {
416853,
},
["[DNT] Frost Giant Dissolve"] = {
416854,
},
["Schattenfluch"] = {
416856,
416864,
416865,
416987,
416988,
417019,
417020,
417224,
417228,
417233,
},
["Queststart"] = {
416858,
426093,
426129,
426140,
426165,
432022,
433233,
436876,
},
["[DNT] Shadow Fire Cosmetic"] = {
416860,
},
["Götzensitz - Ziele erfassen"] = {
416866,
},
["Inspiration der Lichtschmiede"] = {
416872,
416873,
},
["[PH] Interact with Idol Objective"] = {
416878,
},
["[DNT] Active Temporal Rift"] = {
416883,
},
["[DNT] Through the Rift"] = {
416884,
416885,
},
["[DNT] Open Rift"] = {
416886,
},
["Zeitwege reparieren"] = {
416959,
},
["Gebändigte Val'kyr"] = {
416961,
},
["Ungeborene Val'kyr fallen lassen"] = {
416985,
},
["Val'kyrwurf"] = {
416986,
},
["[DNT] Summon Unborn"] = {
416989,
},
["[DNT] Grasp of Shadow Cosmetic"] = {
416992,
},
["[DNT] Rift Impact"] = {
416995,
},
["[DNT] Tracking Quest - Small"] = {
417005,
},
["[DNT] Tracking Quest - Medium"] = {
417006,
},
["[DNT] Tracking Quest - Large"] = {
417007,
},
["[DNT] On Death"] = {
417008,
},
["[DNT] Q03 - Medium Clue Line Ping"] = {
417009,
},
["[DNT] Q03 - Large Clue Line Ping"] = {
417010,
},
["Informationen transmutieren"] = {
417012,
433811,
},
["10.1.5 Secrets - Idol - 00"] = {
417015,
},
["Bar Tab Covered [DNT]"] = {
417021,
},
["[DNT] Frozen Shackles"] = {
417022,
417031,
417032,
},
["Zutatenspiel – Aktiv"] = {
417034,
},
["KI-Flächenzauber"] = {
417035,
448180,
453175,
472214,
1226424,
1308539,
1308565,
1308573,
1308744,
1308760,
1308761,
1312043,
1315320,
1315321,
1315397,
1315398,
1315400,
1315403,
1315416,
1315452,
1315461,
1315476,
1315597,
1315603,
1315606,
1315608,
1315610,
1315613,
1315616,
1315617,
1315621,
1315624,
1315625,
1315679,
1315729,
1315734,
1316519,
1316787,
1317572,
1320647,
},
["Zutatenspiel aktiv – Abbrechen"] = {
417036,
},
["Zutaten-Questgeber beschwören"] = {
417037,
417070,
},
["[DNT] Bolvar Exit Vehicle"] = {
417038,
},
["[DNT] Sentinel React"] = {
417047,
},
["Prophetische Steinschuppe"] = {
417139,
},
["Energieerfülltes Stundenglas"] = {
417140,
},
["Mondbestrahlte Gewänder"] = {
417130,
},
["Wut von Fyr'alath"] = {
417132,
420564,
},
["Stundenglas ergreifen"] = {
417133,
},
["Zutat D hinzufügen"] = {
417143,
},
["Trockenblasen"] = {
417150,
417151,
},
["Zutat C hinzufügen"] = {
417163,
},
["Zutat B hinzufügen"] = {
417167,
},
["Zutat A hinzufügen"] = {
417168,
},
["Fortschrittsverfolger"] = {
417172,
456003,
1257904,
},
["Tiered Medallion Setting - Upgrade (DNT)"] = {
417175,
417176,
417177,
417178,
417179,
},
["Mehr Wind"] = {
417180,
417181,
},
["Vorbei"] = {
417182,
},
["Einen Stapel entfernen"] = {
417183,
1257919,
},
["Trigger Stalker D"] = {
417186,
},
["Ingredient A,B,C,D Visuals"] = {
417187,
1287750,
},
["Trigger Stalker C"] = {
417188,
},
["Trigger Stalker B"] = {
417189,
},
["Trigger Stalker A"] = {
417190,
},
["Priester, Basis"] = {
417191,
},
["Wind beenden"] = {
417193,
417194,
},
["Rewind Viewed [DNT]"] = {
417195,
},
["Minor Finds - Clear All Auras [DNT]"] = {
417197,
},
["Blistering Shalewing: Target Selector [DNT]"] = {
417200,
},
["Kasten der manipulierten Realität"] = {
417205,
},
["Kasten der instabilen Realität"] = {
417207,
},
["Kasten der kollabierten Realität"] = {
417208,
},
["[DNT] Banshee Aura"] = {
417209,
},
["[DNT] Summon Vereesa"] = {
417216,
},
["[DNT] Vereesa Spawn"] = {
417217,
},
["(DNT) Void Prison Breaking"] = {
417219,
},
["Base Spawn Enemy Death"] = {
417221,
},
["Despawn and Scene Cleanup [DNT]"] = {
417222,
},
["[DNT] Shadows Curse Visual"] = {
417232,
},
["Den Lauf der Ereignisse beobachten"] = {
417235,
},
["Fisch von Grrl'dan"] = {
417237,
417241,
},
["Spawn Scourge Item [DNT]"] = {
417238,
417239,
},
["Glyphe 'Lord Schattenfluchs Seelenstein' erschaffen"] = {
417240,
},
["Killed Death Knight You [DNT]"] = {
417244,
},
["Grillen und Chillen"] = {
417246,
},
["Ein fischiger Handel"] = {
417250,
},
["Frucht beschwören"] = {
417253,
417287,
417289,
417291,
422215,
422216,
},
["[DNT] Clearing the Skies Credit"] = {
417261,
},
["Eternus treffen"] = {
417268,
},
["[DNT] Dowsing - Academy Tutorial"] = {
417270,
},
["[DNT] Spellvis for Nirobin's Specs"] = {
417271,
},
["Rolle der flüssigen Gestalt"] = {
417273,
417277,
},
["Phylakterium des Zeloten"] = {
417274,
},
["[DNT] Travard flies to Brackenhide"] = {
417279,
},
["[DNT] Sky Time"] = {
417281,
},
["[DNT] Lich Aura"] = {
417284,
},
["[DNT] Marithos Chains"] = {
417286,
},
["[DNT] Kill Credit: Travard Eternus Chromie"] = {
417295,
},
["Die Geschichte beobachten... erneut"] = {
417296,
},
["[DNT] Flower Wave"] = {
417298,
417588,
},
["Val'kyr rufen"] = {
417303,
417333,
},
["[DNT] Dowsing - Tutorial - Zenata Specs Scene"] = {
417306,
},
["Zeit pausieren"] = {
417309,
419298,
},
["[DNT] Revive Ping"] = {
417317,
},
["Academy Tutorial Scene Complete [DNT]"] = {
417318,
},
["Ruhm der Allianz"] = {
417320,
417321,
417322,
417337,
},
["[DNT] Destroy Channel"] = {
417323,
},
["[DNT] Carrying Marithos"] = {
417328,
},
["[DNT] Damage Phylactery"] = {
417334,
},
["[DNT] Phylactery Destroyed"] = {
417340,
},
["Erbebende Erde 2"] = {
417344,
},
["Waking Dream Visual"] = {
417351,
},
["Abgetrennter Geist"] = {
417616,
},
["Gerangel"] = {
417358,
},
["Unvergleichlich"] = {
417360,
},
["Cliffside - Major Find - Clear All + Despawn [DNT]"] = {
417369,
},
["Schamane, Basis"] = {
417374,
},
["[DNT] Air Site Marker Aura"] = {
417375,
},
["[DNT] Niffen Site Marker Aura"] = {
417376,
},
["[DNT] Dragonkin Site Marker Aura"] = {
417377,
},
["[DNT] Despawn EVERYTHING ping"] = {
417379,
434898,
434912,
},
["Textaufforderung"] = {
417380,
},
["Druide, Basis"] = {
417382,
},
["Paladin, Basis"] = {
417383,
},
["Schattenhafter Wurf"] = {
417386,
417496,
},
["Ermächtigte Anstecknadel der Argentumdämmerung"] = {
417391,
},
["Cosmetic - Reading Book"] = {
417397,
425593,
435565,
441838,
448184,
450339,
1214683,
},
["[DNT] Cancel Scene"] = {
422946,
},
["Cosmetic - Sleep Zzz Breakable (Dead Anim)"] = {
417399,
},
["Aura 'Stürmischer Wutanfall' aktivieren"] = {
417405,
},
["Giving Farewell [DNT]"] = {
417408,
},
["Schreckloc"] = {
417417,
417418,
},
["Schleimpfütze aus Azmerloth"] = {
417420,
417421,
},
["[DNT] Dream Teleport"] = {
417422,
421619,
},
["Evolutionärer Brunnen"] = {
417423,
},
["[DNT] Peace Phase"] = {
417424,
421497,
},
["Läuterungsschmiede"] = {
417426,
417427,
},
["Fyr'alaths Biss"] = {
417431,
417446,
},
["Große Teufelswurzranke ziehen"] = {
417435,
},
["Dornige Überraschung"] = {
417436,
417889,
417896,
417897,
417898,
417900,
417901,
417905,
417907,
417908,
417910,
417922,
},
["Storm Snatch Target Aura Cancel [DNT]"] = {
417442,
},
["Fyr'alaths Mal"] = {
417457,
},
["Beschleunigende Sanduhr"] = {
417452,
417458,
},
["Traumreißen"] = {
419161,
420644,
},
["Wrathion Invites to Valdrakken [DNT]"] = {
417459,
},
["Indicator [DNT]"] = {
417465,
},
["Indicator Visible [DNT]"] = {
417466,
},
["Loszkeleths Unterstützung"] = {
417469,
},
["Eisige Ermächtigung"] = {
417487,
417488,
},
["Benebelnder Aufprall"] = {
417490,
},
["Kryopathie"] = {
417491,
},
["Eiskälteeinbruch"] = {
417493,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
},
["Erde untersuchen"] = {
417504,
417506,
422714,
422716,
422725,
422727,
422728,
422729,
422730,
422731,
422754,
422755,
422756,
422757,
422758,
422760,
422762,
422763,
422764,
422765,
422766,
422767,
422768,
422769,
422770,
422771,
422772,
422773,
422774,
422775,
422777,
422780,
422781,
423157,
423158,
423982,
423983,
424287,
424288,
},
["Zu Staub"] = {
417507,
},
["Gigantische Traumsaat"] = {
417508,
417526,
417550,
417867,
},
["Skardyn"] = {
417509,
},
["To Dust (DNT)"] = {
417515,
},
["Checkpoint 5 Signpost [DNT]"] = {
417519,
},
["Visionen von N'Zoth"] = {
417520,
},
["Dragonskull Island - Abereth Betrayal Scene [DNT]"] = {
417523,
},
["Abereth Betrayal Scene Complete [DNT]"] = {
417525,
},
["Clone Check [DNT]"] = {
417528,
419542,
444038,
444041,
1216724,
1216726,
},
["Trigger 1 [DNT]"] = {
417530,
419547,
},
["Trigger 2 [DNT]"] = {
417531,
419548,
},
["Retreat (Visual Only)"] = {
417533,
},
["Spinne zerquetscht!"] = {
417535,
417536,
},
["Spinne zerquetscht - Abbrechen"] = {
417538,
},
["[DNT] Ground Check"] = {
417541,
},
["(DNT) Aqir Egg Breaking"] = {
417542,
},
["Protodrache der Reiter von Azeroth"] = {
417548,
},
["[DNT] Flame Beam"] = {
417551,
421127,
},
["Velocidrache der Reiter von Azeroth"] = {
417552,
},
["Wilddrache der Reiter von Azeroth"] = {
417554,
},
["Kriecherdrache der Reiter von Azeroth"] = {
417556,
},
["Kill Credit: Solve the Mystery"] = {
417558,
418438,
},
["Fire on Eye of Ysera [DNT]"] = {
417559,
},
["Reittier auswählen"] = {
417560,
417563,
417564,
417565,
417566,
431051,
431052,
},
["Eligibility Check [DNT]"] = {
417562,
},
["Frostige Füße"] = {
417568,
},
["Teufelsgrrbllubbblrrr"] = {
417570,
},
["Gründrachenbrut-Kanalisierung bei Feuerangriff"] = {
417572,
},
["Credit Aura [DNT]"] = {
417576,
},
["Kill Credit: Larodar (Aura) [DNT]"] = {
417580,
},
["10.1.5 Secrets - Day 1 - Tutorial - Create Mystery Box"] = {
417584,
},
["Rutsch, platsch und zack"] = {
417586,
},
["Schleier der Zeitversetzung"] = {
417593,
419566,
},
["Drakonidengreifhaken"] = {
417594,
417597,
},
["Dreamseed Sapling - Unused"] = {
417599,
417601,
},
["Tap List - Reward World Text [DNT]"] = {
417603,
428149,
428201,
429764,
},
["Überzeugt Primalisten..."] = {
417607,
},
["Kelch zurückgebracht"] = {
417608,
},
["Bs-s-s-sei du selbst!"] = {
417609,
},
["[DNT] FX Test Spell"] = {
417613,
},
["Ein-Minuten-Glas"] = {
417618,
},
["Eindringender Bewuchs"] = {
417622,
},
["Jagd auf die Allianz"] = {
417635,
},
["Jagd auf die Horde"] = {
417636,
},
["Kleine Traumsaat"] = {
417642,
417643,
417644,
417886,
},
["Pralle Traumsaat"] = {
417645,
417646,
417647,
417885,
},
["Feurige Naturgewalt"] = {
417652,
417653,
417654,
422611,
426522,
},
["Time Rift Boss Visual"] = {
417655,
417657,
417658,
417659,
417661,
417669,
},
["Cosmetic - Dream Disperse [DNT]"] = {
417656,
},
["Flammender Treant"] = {
417666,
},
["Verkohlter Treant"] = {
417667,
1288354,
},
["Wiederhergestellter Treant"] = {
417668,
},
["Massives Tentakel"] = {
417671,
},
["Menü Episch A"] = {
417672,
},
["Brachialer Bling"] = {
417675,
},
["Organischer Diskombobulator"] = {
417678,
},
["[DNT] Send Start Event"] = {
417679,
1263630,
},
["[DNT] Transform Cards"] = {
417681,
},
["Aberrus betreten"] = {
417682,
},
["[DNT] Hearthstone Card Pile"] = {
417690,
},
["Aberrus verlassen"] = {
417693,
},
["Omans Beschwörungsteleport"] = {
417695,
417696,
},
["Ihr wisst nicht, wer Euch wartet"] = {
417701,
417721,
},
["[DNT]DOES NOT WORK Closing Portal"] = {
417707,
},
["Grant Kill Credit"] = {
417708,
},
["Ein bedachter und herzlicher Handel"] = {
417709,
},
["Macht kanalisieren"] = {
417711,
429116,
},
["Anwachsendes Licht und hereinbrechende Nacht"] = {
417712,
},
["Anwachsendes Licht und hereinbrechende Nacht - Tag"] = {
417714,
},
["Anwachsendes Licht und hereinbrechende Nacht - Nacht"] = {
417715,
},
["Mount, Flying - Proto-Dragon, fire [DNT]"] = {
417720,
},
["Kristallokularlinsen"] = {
417722,
},
["Technoseherbalken"] = {
417728,
},
["Automatische Anpassung läuft..."] = {
417729,
},
["Bernpistole 2000, zum Patent angemeldet"] = {
417732,
},
["Gigantische Traumsaat beisteuern"] = {
417734,
},
["Rechnung beglichen"] = {
417739,
},
["Smaragdgrüne Tautropfen beisteuern"] = {
417746,
422824,
},
["Fegender Wind"] = {
417748,
},
["Verstecken A"] = {
417756,
},
["Entfleischifizierer 3000"] = {
417763,
417765,
417767,
417770,
},
["[DNT]Vapor Lord Power Bar Color"] = {
417766,
},
["Brille entfernen"] = {
417768,
417844,
},
["[DNT]Dreadstalker Power Bar"] = {
417769,
},
["Zeitretter"] = {
417776,
417842,
418093,
418176,
419928,
420114,
},
["Strandbasis"] = {
417779,
},
["Sehr großer Magnet"] = {
417781,
417813,
},
["Hämmernde Furchtdefinition"] = {
417782,
},
["[DNT]Druid Portal Kill Credit"] = {
417783,
},
["Erde pingen – Klein"] = {
417787,
},
["Erde pingen – Groß"] = {
417788,
},
["Agonie ernten"] = {
417791,
},
["Unter 20% Gesundheit"] = {
417801,
},
["Verstecken B"] = {
417810,
},
["Verstecken C"] = {
417811,
},
["Temporaltrickserin"] = {
417814,
},
["Item Push - Sundered Shackles Key [DNT]"] = {
417817,
},
["Verstecken A abbrechen"] = {
417818,
},
["Verstecken B abbrechen"] = {
417819,
},
["Verstecken C abbrechen"] = {
417820,
},
["Verstecken D"] = {
417821,
},
["Verstecken E"] = {
417822,
},
["Verstecken F"] = {
417823,
},
["Verstecken G"] = {
417824,
},
["Verstecken H"] = {
417825,
},
["Verstecken I"] = {
417826,
},
["Verstecken J"] = {
417827,
},
["Verstecken D abbrechen"] = {
417828,
},
["Verstecken E abbrechen"] = {
417829,
},
["Verstecken F abbrechen"] = {
417830,
},
["Verstecken G abbrechen"] = {
417831,
},
["Verstecken H abbrechen"] = {
417832,
},
["Verstecken I abbrechen"] = {
417833,
},
["Zurückspulen gestört"] = {
417834,
},
["Verstecken J abbrechen"] = {
417835,
},
["Furorions Gefolge"] = {
417837,
417841,
},
["Strandanker"] = {
417839,
},
["Pollenbedeckt"] = {
417846,
},
["Pollen übertragen"] = {
417847,
},
["Tiefer Traum"] = {
417861,
},
["Aiding the Accord - Time Rifts - Quest Complete [DNT]"] = {
417862,
},
["Kiste aktiv"] = {
417863,
},
["(DNT) Darkness"] = {
417864,
},
["Spontane Überwucherung"] = {
417873,
},
["Aufräumen A"] = {
417874,
},
["Rinne"] = {
417876,
417895,
459316,
},
["Time Bubble Visual [DNT]"] = {
417878,
},
["Dämonische Wichtel"] = {
417884,
},
["Zwei-Minuten-Glas"] = {
417902,
},
["Fünf-Minuten-Glas"] = {
417903,
},
["Gunst von Tyrs Wache"] = {
417904,
},
["Zehn-Minuten-Glas"] = {
417906,
},
["Dreißig-Minuten-Glas"] = {
417909,
},
["Sechzig-Minuten-Glas"] = {
417912,
},
["[DNT] Fel Corruption Title"] = {
417913,
},
["[DNT] Faction Traitor Title"] = {
417914,
},
["(DNT) Activate Beacon"] = {
417916,
},
["(DNT) Beacon Light, Dispell Darkness"] = {
417918,
},
["Traumsaat aktiv"] = {
417921,
},
["(DNT) Light"] = {
417923,
},
["Ordnungserfüllter Schlag"] = {
417932,
417933,
},
["Aufräumen B"] = {
417935,
},
["Blutroter Tod"] = {
417937,
},
["Zorn der Tapferkeit"] = {
417938,
418568,
418569,
418570,
418571,
418572,
},
["Widerhallender Tyrstein"] = {
418115,
418127,
418268,
418291,
},
["Gladiatorenansturm"] = {
417940,
417941,
},
["Gerithus channel on fire attack [DNT]"] = {
417942,
},
["[DNT] Change Bear Name"] = {
417943,
},
["In der Nähe einer Blume"] = {
417946,
},
["Aufräumen C"] = {
417947,
},
["10.0.7 - promo - WAR Machine - TOY - Dissolve In"] = {
417951,
},
["Lavaerfüllt"] = {
417958,
},
["Hitze stoppen"] = {
417980,
417981,
422656,
422659,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
},
["Sanfte Hitze"] = {
417992,
417993,
},
["Tutorial - Clear All + Despawn [DNT]"] = {
417995,
},
["[DNT] Fire Site Marker Aura"] = {
417998,
},
["[DNT] Tutorial Site Marker Aura"] = {
417999,
437993,
},
["Begutachtungsbeschaffungen"] = {
418013,
},
["Eine Rückgabe"] = {
418014,
},
["Verderbnis des Aschenbringers"] = {
418024,
},
["Dornhornjungtier"] = {
418955,
},
["Schildwachenruf"] = {
418031,
},
["Kill Credit: Grapple Used [DNT]"] = {
418035,
},
["Grrl'dan"] = {
418939,
},
["Gruselblick"] = {
418931,
},
["Verdammnissteinchen"] = {
418950,
},
["Killbot 9000"] = {
418905,
},
["Menü Selten A"] = {
418042,
},
["Menü Gewöhnlich A"] = {
418043,
},
["Obsidiankriegswelpe"] = {
418902,
},
["FÜR DIE HORDE!"] = {
418046,
},
["FÜR DIE ALLIANZ!"] = {
418047,
},
["N'Rubi"] = {
418904,
},
["Gewöhnlicher Anzieher"] = {
418052,
},
["Epischer Anzieher"] = {
418053,
},
["Seltener Anzieher"] = {
418055,
},
["Menü Selten B"] = {
418064,
},
["Menü Episch B"] = {
418066,
},
["Menü Gewöhnlich B"] = {
418067,
},
["Menü Selten C"] = {
418068,
},
["Abpausbild"] = {
418069,
},
["Menü Episch C"] = {
418070,
},
["Kampfsinne"] = {
418071,
419609,
419611,
},
["Menü Gewöhnlich C"] = {
418072,
},
["Spiegel der gebrochenen Morgen"] = {
418773,
418774,
418775,
418776,
},
["Placeholder: Damage Debuff [DNT]"] = {
418077,
},
["10.1.7 Prologue / 10.2.0 Intro Quest Launch"] = {
418090,
},
["Träume werfen"] = {
418096,
},
["Traumfängerkraft"] = {
418097,
},
["Zerkleinert"] = {
418099,
},
["Traumsammler"] = {
418100,
},
["Mächtiges Mana"] = {
418101,
},
["Temporales Schlupfloch"] = {
418148,
},
["Beitrag"] = {
418104,
418175,
418214,
418215,
418300,
},
["Nathanos Portal [DNT]"] = {
418106,
},
["Tank-Schadensauswahl"] = {
418116,
},
["Schubwährung"] = {
418117,
418118,
},
["Current Target - Reward World Text [DNT]"] = {
418130,
},
["Ruhm der Allianz!"] = {
418137,
418152,
},
["Große Auswahl"] = {
418141,
},
["Die Macht gebührt mir"] = {
418145,
},
["Self - Reward World Text [DNT]"] = {
418146,
429425,
429840,
430259,
430268,
1235310,
1235474,
1240299,
1240515,
},
["Sägeblattsturm"] = {
418159,
418160,
418162,
418171,
},
["Minor Find Tutorial Energize Area Trigger [DNT]"] = {
418165,
},
["Lebenswoger"] = {
418166,
},
["Lebenswoge"] = {
418167,
418247,
},
["Minor Find Tutorial De-Energize Area Triggers [DNT]"] = {
418168,
},
["[DNT] Area Trigger: In Traitor's Rest"] = {
418170,
434914,
},
["Tutorial - Used Energize Ability [DNT]"] = {
418172,
},
["Tutorial - Used De-Energize Ability [DNT]"] = {
418173,
},
["[DNT] AA Collection - Surveying Relic 01; Riverbed"] = {
418174,
},
["[DNT] AA Collection - Dowsing Relic 01; Observatory"] = {
418177,
},
["Torch Area Trigger"] = {
418186,
423240,
423241,
423242,
423243,
423244,
423245,
423254,
423255,
423272,
423421,
423443,
423449,
423453,
423966,
1215465,
},
["[DNT] Kill Credit: Apply Heat"] = {
418196,
},
["[DNT] Kill Credit: Stop Heat"] = {
418197,
},
["Minor Find Tutorial Excavating Only Area Trigger [DNT]"] = {
418198,
},
["Versinkt in einen Traum"] = {
418203,
},
["Summon Dream Creature 1 [DNT]"] = {
418205,
},
["Force Cast Summon [DNT]"] = {
418206,
},
["Summon Dream Creature 2 [DNT]"] = {
418207,
},
["Catcher 2 [DNT]"] = {
418219,
418221,
447434,
},
["[DNT] Green Channel"] = {
418223,
},
["Combat Ready [DNT]"] = {
418224,
},
["Schutz des Weidenmanns"] = {
418228,
418230,
},
["[DNT] Controller: Area Trigger 01"] = {
418239,
},
["[DNT] Controller: Area Trigger 02"] = {
418242,
},
["[DNT] Controller: Ping from Area Trigger 01"] = {
418248,
},
["Rain Bubble Jump [DNT]"] = {
418255,
},
["We're Walking! [DNT]"] = {
418260,
418349,
},
["Wartet auf Fichtenkrone"] = {
418270,
},
["Erntestachel"] = {
419769,
419809,
419811,
419812,
},
["Superblüte"] = {
430459,
},
["Override Aura DNT"] = {
418273,
466756,
467107,
467116,
},
["Für Qualen markiert"] = {
418274,
418290,
},
["Zeitschloss zerschmettern"] = {
418276,
},
["Kill Credit: Time Lock DNT"] = {
418279,
},
["[DNT] Create Skip"] = {
418281,
},
["[DNT] Campaign Skip Check"] = {
418282,
},
["Dowsing - Igira's Watch - Trader Scene [DNT]"] = {
418293,
},
["Step 03 Focus [DNT]"] = {
418299,
},
["Summon Geology Textbook [DNT]"] = {
418301,
},
["Maintain Summoned Geology Textbook [DNT]"] = {
418303,
},
["Igira's Watch Scene Complete [DNT]"] = {
418305,
},
["Erinnerung an Garrosh Höllschrei"] = {
418306,
},
["Bestellung fertig!"] = {
418317,
442077,
442078,
1219198,
},
["Chronogeschmiedeter Hammer"] = {
418340,
},
["Menü Episch D"] = {
418341,
},
["Cancel: Dream [DNT]"] = {
418342,
},
["[DNT] Fade Back"] = {
418343,
},
["[DNT] Transition to Party"] = {
418344,
},
["Traumsprung"] = {
418351,
},
["Menü Episch E"] = {
418352,
},
["Menü Selten D"] = {
418353,
},
["Menü Selten E"] = {
418354,
},
["Menü Gewöhnlich D"] = {
418355,
},
["Menü Gewöhnlich E"] = {
418356,
},
["Gripsi"] = {
418416,
},
["Kampfvorteil ausnutzen"] = {
418359,
418361,
},
["Beschwört den Regen"] = {
418399,
},
["Summon Rain [DNT]"] = {
418400,
},
["Aufräumen D"] = {
418401,
},
["Segen der Feuerlande"] = {
418402,
418403,
423050,
423052,
},
["Cancel: Rain [DNT]"] = {
418404,
},
["Blasenspritzer"] = {
418405,
419086,
419130,
},
["[DNT] Override Bubble Button"] = {
418407,
},
["[DNT] Final conversation complete"] = {
418994,
},
["When Revenge Burns Green - Blocker Aura [DNT]"] = {
418413,
},
["Licht anvisieren"] = {
418419,
},
["[DNT]Calamitous Strike"] = {
418421,
},
["Gibt Notiz"] = {
418422,
419099,
},
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["Aufräumen E"] = {
418432,
},
["Ermächtigter Teufelssturm"] = {
418453,
418455,
1279575,
},
["Begutachten"] = {
418456,
},
["Traumernährung"] = {
418478,
418482,
},
["Klumpen fallen lassen"] = {
418479,
},
["Leichter Niesel"] = {
418499,
},
["Bibliotheksfeuer"] = {
418502,
},
["Tutorial - Major Find - Clear All + Despawn [DNT]"] = {
418504,
},
["Assign Kill Credit to Player Target ONLY - Points 0 [DNT]"] = {
418512,
},
["Götzengesichtsziel"] = {
418517,
465853,
},
["[DNT] Start Scene"] = {
418519,
1223954,
1233371,
1281513,
},
["Brandheiße Splitter"] = {
418522,
},
["Chaossprung"] = {
418526,
418528,
},
["[DNT]Make Druids Attack Player"] = {
418529,
},
["[DNT] Summon Unborn - Own Dest"] = {
418530,
},
["Eingeweide zerschmettern"] = {
418532,
429346,
430482,
},
["Explosive Rinde"] = {
418534,
418535,
418536,
418537,
431579,
},
["Tutorial - Major Find Area Trigger [DNT]"] = {
418551,
},
["Teleport to Krokuun [DNT]"] = {
418552,
419594,
},
["Tutorial - Excavation Started For Real Ping [DNT]"] = {
418556,
},
["Barrel Ride [DNT]"] = {
418567,
419264,
422468,
1219006,
1219008,
1219710,
1219718,
},
["Zeit halbieren"] = {
418573,
418577,
},
["Zeit vierteln"] = {
418580,
418581,
},
["Sandspalten"] = {
418588,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["Zeitschleim"] = {
418602,
418603,
},
["Hilfreiche Irrwische"] = {
427364,
},
["Illusory Scroll of Youth - gossip adds to player bag [DNT]"] = {
418606,
},
["Summon Disturbed Earth [DNT]"] = {
418612,
},
["Maintain Disturbed Earth [DNT]"] = {
418613,
},
["Backup Vindicaar Teleport [DNT]"] = {
418618,
},
["[DNT] Rotpaw Engaged Credit"] = {
418620,
},
["Fanatische Hingabe"] = {
418621,
},
["Mandibelschlaghagel"] = {
418622,
418623,
},
["Aufräumen F"] = {
418626,
},
["Menü Episch F"] = {
418627,
},
["Menü Gewöhnlich F"] = {
418628,
},
["Menü Selten F"] = {
418629,
},
["Traumsprungdonnersprung"] = {
418630,
418631,
418633,
418638,
},
["Zauberwirken abbrechen"] = {
418643,
},
["Risskrankheit"] = {
418644,
1252908,
},
["Traumsprungzornblüte"] = {
418652,
},
["Wiederhergestellte Dornenbarriere"] = {
418653,
},
["Verkohlte Dornenranken"] = {
418655,
},
["Traumsprungelstern"] = {
418656,
},
["Versengende Dornenranken"] = {
418657,
},
["Soulstone CD Clear [DNT]"] = {
418678,
},
["[DNT] Departed Camp Credit"] = {
418679,
},
["Grenzwert"] = {
430839,
430861,
430932,
431133,
431134,
431138,
431139,
431144,
},
["Traumsprunghelfer"] = {
418694,
418699,
},
["R'owch reiten"] = {
418715,
},
["Unpause [DNT]"] = {
418721,
},
["Combat Phase - Enter [DNT]"] = {
418722,
432506,
1227660,
},
["Unpause Timer [DNT]"] = {
418723,
},
["Aufräumen G"] = {
418724,
},
["Combat Phase - Cancel [DNT]"] = {
418725,
432507,
1227661,
},
["Pause Timer [DNT]"] = {
418726,
},
["Menü Gewöhnlich G"] = {
418727,
},
["Menü Selten G"] = {
418729,
},
["Menü Episch G"] = {
418730,
},
["Arzaal Guardian [DNT]"] = {
418731,
418732,
426049,
},
["Fragmentierender Strahl"] = {
418733,
},
["Sperre A"] = {
418741,
},
["Sperre B"] = {
418742,
},
["Sperre C"] = {
418743,
},
["Traumsprunglehren"] = {
418744,
},
["Sperre D"] = {
418745,
},
["Sperre E"] = {
418746,
},
["Sperre F"] = {
418747,
},
["Sperre G"] = {
418748,
},
["Sperre H"] = {
418749,
},
["Sperre I"] = {
418750,
},
["Sperre J"] = {
418752,
},
["Mächtiges Schlaflied"] = {
418754,
418756,
418759,
424613,
424682,
424683,
},
["Verwandlungsblocker"] = {
418760,
},
["Traumsprunggrünwandler"] = {
418769,
418770,
418777,
418786,
419077,
},
["[DNT] Summon T0 - Aura"] = {
418771,
},
["Aufräumen H"] = {
418780,
},
["Aufräumen I"] = {
418781,
},
["Aufräumen J"] = {
418782,
},
["Menü Selten H"] = {
418785,
},
["Menü Gewöhnlich H"] = {
418789,
},
["Klingenwurf"] = {
418790,
418791,
418792,
},
["Menü Episch H"] = {
418799,
},
["Private Conversation and Send Event [DNT]"] = {
418809,
},
["Traumsprungeinzelgänger"] = {
418810,
},
["[DNT] Play Whelp Racing Client Scene"] = {
418811,
},
["Unabhängig"] = {
418813,
418814,
418834,
418838,
},
["Zeitverlorenes Artefakt"] = {
418815,
419114,
419188,
419189,
419190,
},
["[DNT] Teleport Race 001 - Repeatable"] = {
418817,
},
["[DNT] Teleport Race 002 - Repeatable"] = {
418818,
},
["[DNT] Teleport Race 003 - Repeatable"] = {
418819,
},
["[DNT] Teleport Race 004 - Repeatable"] = {
418820,
},
["[DNT] Teleport Race 005 - Repeatable"] = {
418821,
},
["[DNT] Delay Race Quit Teleport"] = {
418823,
},
["[DNT] Spellvis for Destroyed Spear"] = {
418825,
},
["Menü Selten I"] = {
418839,
},
["Traumsprungrudeljäger"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
},
["Plattenausstattungstasche des Kriegstreibers"] = {
418851,
},
["Plattenausrüstungstasche des Kriegstreibers"] = {
418852,
},
["Plattenrüstungstasche des Kriegstreibers"] = {
418853,
},
["Kriegstreiberpantalons"] = {
418854,
},
["Kettenausstattungstasche des Kriegstreibers"] = {
418855,
},
["Kettenausrüstungstasche des Kriegstreibers"] = {
418856,
},
["Kettenrüstungstasche des Kriegstreibers"] = {
418858,
},
["Lederanzugstasche des Kriegstreibers"] = {
418862,
},
["Lederausstattungstasche des Kriegstreibers"] = {
418863,
},
["Lederausrüstungstasche des Kriegstreibers"] = {
418864,
},
["Lederrüstungstasche des Kriegstreibers"] = {
418865,
},
["Stoffausstattungstasche des Kriegstreibers"] = {
418868,
},
["Stoffausrüstungstasche des Kriegstreibers"] = {
418869,
},
["Stoffrüstungstasche des Kriegstreibers"] = {
418870,
},
["Menü Episch I"] = {
418873,
},
["Wappenrock der siegreichen Geißel"] = {
418875,
},
["Seuchenberührter Stab"] = {
418889,
},
["Ordnungsgeladene Mechklinge"] = {
418901,
},
["Plattenausstattungstasche des Chauvinisten"] = {
418908,
},
["Plattenausrüstungstasche des Chauvinisten"] = {
418909,
},
["Plattenrüstungstasche des Chauvinisten"] = {
418910,
},
["Pantalons des Chauvinisten"] = {
418911,
},
["Kettenanzugstasche des Chauvinisten"] = {
418912,
},
["Kettenausstattungstasche des Chauvinisten"] = {
418913,
},
["Kettenausrüstungstasche des Chauvinisten"] = {
418914,
},
["Kettenrüstungstasche des Chauvinisten"] = {
418915,
},
["Lederausstattungstasche des Chauvinisten"] = {
418919,
},
["Lederausrüstungstasche des Chauvinisten"] = {
418920,
},
["Lederrüstungstasche des Chauvinisten"] = {
418921,
},
["Stoffausstattungstasche des Chauvinisten"] = {
418926,
},
["Stoffausrüstungstasche des Chauvinisten"] = {
418927,
},
["Stoffrüstungstasche des Chauvinisten"] = {
418928,
},
["Sein fokussierter Blick"] = {
418932,
},
["Höllische Rute"] = {
418933,
},
["Defektes Tilgungswerkzeug"] = {
418952,
},
["Menü Gewöhnlich I"] = {
418963,
},
["Time-Soaked Aura [DNT]"] = {
418964,
},
["Zeitverlorenes Artefakt fallen lassen"] = {
418965,
},
["Gruppenmentalität"] = {
418966,
418970,
},
["[DNT]Cancel All Whelp Daycare Fetch Finale Convos"] = {
418968,
},
["[DNT] Kill Credit - Delay"] = {
418971,
},
["Menü Selten J"] = {
418979,
},
["Menü Episch J"] = {
418982,
},
["Quest - Downbeat Data - Abandon or Complete [DNT]"] = {
418983,
},
["Menü Gewöhnlich J"] = {
418984,
},
["Schnelle Verfolgung"] = {
418986,
},
["Ping Owlbear Cub [DNT]"] = {
418987,
},
["Fluch der Weidenmänner"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["Sandschild"] = {
418999,
},
["Fel Magic [DNT]"] = {
419049,
},
["Geschmolzenes Toxin"] = {
419054,
},
["Lord Schattenfluch Oman Ping"] = {
419055,
},
["Fel Empowered [DNT]"] = {
419064,
},
["[DNT] To Headquarters"] = {
419065,
},
["Fel Channel Large [DNT]"] = {
419067,
},
["Cosmetic - Spit Water"] = {
419074,
},
["Dekret der Haupteinheit"] = {
419075,
},
["Traumsprungverteidiger"] = {
419079,
419081,
419092,
419147,
419148,
419149,
419151,
},
["[DNT] - Area Trigger Spell"] = {
419083,
1219597,
1219720,
},
["Pose abbrechen"] = {
419085,
},
["Temporales Verschlingen"] = {
419087,
},
["[DNT] Grow Missile"] = {
419088,
},
["[DNT] Grow Aura"] = {
419090,
},
["Boss Cosmetic [DNT]"] = {
419093,
},
["Crystal Visual [DNT]"] = {
419096,
419366,
443807,
},
["Gewinner - Pose c"] = {
419098,
},
["Winner - Pose 1h"] = {
419101,
},
["[DNT] Kill Credit: Lord Hel'nurath Slain"] = {
419108,
},
["Engelhaftes Crescendo"] = {
419110,
},
["[DNT] RTC: Cinematic Canceled or Completed"] = {
419111,
},
["[DNT] Kill Credit: Lysander Protected"] = {
419112,
},
["Play Scene TBB [DNT]"] = {
419120,
},
["Flammenfall"] = {
440473,
},
["Brew Barrel Cosmetic [DNT]"] = {
419131,
},
["Rolling Barrel Cosmetic [DNT]"] = {
419133,
},
["Kontrahierender Zeitweg"] = {
419136,
},
["[DNT] Kill Credit: Portal Closed"] = {
419137,
},
["[DNT] Exit Boss Instance Aura"] = {
419138,
},
["Glorious Vanguard - Sound Only"] = {
419139,
},
["Cancel Hammer [DNT]"] = {
419141,
},
["[DNT] Generic Sound Squisher - NPC Combat Reducer"] = {
419143,
},
["Charge Visual [DNT]"] = {
419145,
},
["10.1.5 Secrets - Idol Secret 1 - Complete Spell"] = {
419146,
},
["Area Trigger Circle Visual [DNT]"] = {
419152,
},
["Trigger RTC [DNT]"] = {
419154,
419455,
431174,
432339,
1226884,
1227758,
1227940,
1227947,
1236509,
1255628,
},
["[DNT] Kill Credit: Moonwell Visited"] = {
419156,
},
["Mahnender Schrei"] = {
419157,
},
["[DNT] Teleport: To Moonwell"] = {
419159,
},
["Funken der Träume erzeugen"] = {
429179,
},
["Ember Visual [DNT]"] = {
419170,
},
["[DNT] Quantum Teleport: Location 002"] = {
419171,
},
["[DNT] Quantum Teleport: Location 003"] = {
419172,
},
["Spawn Visual [DNT]"] = {
419175,
464206,
464302,
473217,
474074,
1232171,
1244053,
1251518,
},
["Despawn Visual [DNT]"] = {
419176,
},
["[DNT] Quantum Teleport: Location 001"] = {
419177,
},
["Tapfere Inspiration"] = {
419179,
},
["[DNT] Quantum Teleport: Location 004"] = {
419180,
},
["Schmelze"] = {
423480,
431131,
1217954,
},
["[DNT] Summon T2 - Aura"] = {
419192,
},
["Play Scene TTT [DNT]"] = {
419193,
},
["Traumsprungirrwische"] = {
419195,
},
["Zeigt es mir"] = {
419197,
},
["Irrwischläufer"] = {
419198,
419222,
},
["Play Scene TPT [DNT]"] = {
419200,
},
["(DNT) Cancel Red Dragon Egg Carrying Aura (MA)"] = {
419208,
},
["[DNT] Fel Corrupted Champion Name"] = {
419213,
},
["Öffnet die Welpenkrippe"] = {
419215,
},
["[DNT] Fel Corrupted You"] = {
419218,
},
["Seelenstein zerstören"] = {
419219,
419642,
419653,
419656,
419905,
420287,
420322,
420323,
},
["Send Start Event [DNT]"] = {
419224,
},
["[DNT] No Laughing Matter Guardian - Suzannah"] = {
419225,
419226,
},
["Send Complete Event [DNT]"] = {
419227,
},
["Pause beenden!"] = {
419228,
419319,
},
["[DNT] EAB Spot Unpause"] = {
419233,
419318,
},
["Analysemodus"] = {
419234,
423560,
},
["Traumsprungwildwuchs"] = {
419236,
},
["Throw Forge Ember [DNT]"] = {
419238,
},
["Träumende Winde"] = {
419239,
},
["Teufelsdresche"] = {
419241,
},
["Archive von Azeroth"] = {
419242,
},
["Ironus Reforges [DNT]"] = {
419243,
},
["Fish Guardian [DNT]"] = {
419245,
},
["Mutiger Karpfen"] = {
419246,
},
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["Mutige Blase"] = {
419253,
419948,
419951,
},
["Yseras Schutz"] = {
419256,
},
["Hold Up Sword [DNT]"] = {
419257,
},
["Ysera's Ward - effect on invis bunny in temple [DNT]"] = {
419258,
},
["Ysera's Ward - effect on invis bunny in temple - FLOAT [DNT]"] = {
419260,
},
["Wunde des Kriegshäuptlings"] = {
419262,
},
["Rewinding Time [DNT]"] = {
419269,
},
["[DNT] Screen Effect: Blackout"] = {
419270,
},
["Time Charge [DNT]"] = {
419276,
},
["Missile Trail [DNT]"] = {
419286,
},
["[DNT] Suzannah Confronts Cultist"] = {
419291,
},
["Plant Seeds [DNT]"] = {
419293,
},
["Feuerbohrer aktiv"] = {
419295,
419296,
},
["[DNT] Marking: Timeline Warning"] = {
419310,
},
["[DNT] Marking: Change Display"] = {
419312,
},
["[DNT] Soulstone One Cooldown"] = {
419641,
},
["10.1.5 Secrets - Thinking Cap Tutorial - Complete Spell"] = {
419320,
},
["10.1.5 Secrets - Thinking Cap Secret 1 - Complete Spell"] = {
419321,
},
["10.1.5 Secrets - Torch Tutorial - Complete Spell"] = {
419322,
},
["10.1.5 Secrets - Torch Secret 1 - Complete Spell"] = {
419323,
},
["10.1.5 Secrets - Idol Tutorial - Complete Spell"] = {
419324,
},
["Liste erhalten"] = {
419325,
},
["Bollwerk der Unordnung"] = {
419337,
419338,
},
["Name Override [DNT]"] = {
419353,
429841,
1223559,
1260578,
1263646,
1263650,
1297864,
1297868,
1299259,
1299260,
1299261,
1299262,
},
["Höllisches Zerschmettern"] = {
419509,
},
["Treant Spawn Spell [DNT]"] = {
419359,
},
["[DNT]Ping Buri to Walk Away"] = {
419361,
},
["Teleport Out [DNT]"] = {
419365,
443334,
},
["[DNT]Make Portal Give Credit"] = {
419369,
},
["Drachenreitenziel"] = {
419371,
1235384,
},
["Ping Treant [DNT]"] = {
419372,
},
["[DNT]Vyranoth Appear FX"] = {
419377,
},
["Ping Gardener [DNT]"] = {
419382,
},
["[DNT] Player: Portal to Stormwind"] = {
419384,
},
["Luftüberlegenheit"] = {
419385,
},
["[DNT] Aerial Supremacy Credit"] = {
419387,
},
["[DNT] Sky Battle Time"] = {
419389,
432310,
},
["Green Dragon Breath at Treant [DNT]"] = {
419392,
},
["Cast Grow at Treant [DNT]"] = {
419395,
},
["Verstecken K"] = {
419397,
},
["Verstecken L"] = {
419398,
},
["Verstecken M"] = {
419399,
},
["Verstecken N"] = {
419400,
},
["Verstecken O"] = {
419401,
},
["Verstecken P"] = {
419402,
},
["Verstecken Q"] = {
419403,
},
["Verstecken R"] = {
419404,
},
["Verstecken S"] = {
419406,
},
["Verstecken T"] = {
419407,
},
["Verstecken K abbrechen"] = {
419408,
},
["Die Hitze der Schlacht"] = {
419413,
419471,
},
["Place Crystal [DNT]"] = {
419414,
},
["Cast on Ember [DNT]"] = {
419415,
},
["[DNT]Kill Credit Vyranoth Appear"] = {
419418,
},
["Plant Seeds - Firehawk Intercept [DNT]"] = {
419426,
},
["Feuriger Gegenschlag"] = {
419429,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["Magmaquell"] = {
419436,
},
["[DNT]Buri Flies Away to RTC"] = {
419438,
},
["Move Crystal [DNT]"] = {
419443,
},
["Fackelröstung"] = {
419452,
},
["Odyn konfrontieren"] = {
419454,
419887,
},
["Trigger Spell and Cancel Auras, conditioned [DNT]"] = {
419456,
424358,
},
["Fleischnekrose"] = {
419457,
419465,
419468,
419469,
},
["Traumsprungvereinigung"] = {
419459,
430264,
},
["Option 1 [DNT]"] = {
419463,
},
["Option 2 [DNT]"] = {
419464,
},
["Option 3 [DNT]"] = {
419466,
},
["Dämonischer Gegenschlag"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["Bollwerk der Natur"] = {
420953,
},
["[DNT] Play Scene 02"] = {
419495,
},
["[DNT] Play Scene 03"] = {
419497,
},
["Ping Gardener - Firehawk Version [DNT]"] = {
419501,
},
["SL-Einführung"] = {
419518,
},
["DF-Einführung"] = {
419519,
},
["[DNT] Done"] = {
419522,
444463,
},
["Reinigendes Gewirr"] = {
419537,
419538,
419559,
419561,
},
["Traumsprungdornenmantel"] = {
419530,
419535,
419563,
},
["[DNT]Vyranoth Breadcrumb Exit"] = {
419531,
},
["Geschmack der Teewigkeit"] = {
419536,
},
["[DNT]Ping Vyranoth to Appear"] = {
419541,
},
["[DNT]Trash the Camp Kill Credit Spell Game Object"] = {
419545,
},
["Create Melly's Metronographer+++ item [DNT]"] = {
419551,
},
["[DNT]Boss Battle Ping Vyranoth Leave"] = {
419553,
},
["[DNT]Flame Prison Kill Credit"] = {
419556,
},
["Remove Melly's Metronographer+++ item [DNT]"] = {
419557,
},
["Kätzchen!"] = {
419560,
419562,
},
["Smithing Aura [DNT]"] = {
419564,
1214770,
},
["Anzeige hinzufügen"] = {
419568,
419592,
427149,
},
["Bartender Blob visual aura [DNT]"] = {
419570,
},
["Feldflasche"] = {
419583,
419662,
419698,
419699,
419819,
},
["[DNT] Research Familiar - Missile Test"] = {
419585,
},
["Conversation Trigger"] = {
419593,
},
["[DNT] Summon Whelp"] = {
419597,
419605,
419613,
419620,
419622,
},
["[DNT] Maintain Summon Whelp"] = {
419598,
419606,
419614,
419621,
419623,
},
["Öffnet Portal"] = {
419600,
},
["Vulkan beschwören"] = {
419601,
},
["Stulpen des Berserkers"] = {
419607,
},
["[DNT] Generic: Blocker Aura"] = {
419608,
1226264,
},
["[DNT] Generic: Blocker Aura Cancel"] = {
419610,
},
["[DNT]Friendly Check for Betrayal"] = {
419619,
},
["[DNT] Show Energy UI"] = {
419628,
},
["[DNT] Fire + Smoke Ground Pattern - Cosmetic Channel"] = {
419635,
},
["[DNT]Ping Suzska Return to Buri"] = {
419644,
},
["[DNT]Remove Peace Phase Aura"] = {
419645,
},
["Leerenstrahlkanalisierung"] = {
419646,
},
["Kill Credit - Small [DNT]"] = {
419650,
433414,
},
["Kill Credit - Big [DNT]"] = {
419651,
},
["Das alte Scharlachrote Kloster"] = {
419654,
},
["[DNT] Soulstone Three  Cooldown"] = {
419655,
},
["Der Scharlachrote Schlüssel"] = {
419657,
},
["Funkenunwetter"] = {
419668,
},
["90er-Deckung"] = {
419674,
419701,
419706,
419707,
419708,
419842,
419861,
420180,
},
["[DNT] Inside Light"] = {
419676,
},
["Fantastische Mannequins"] = {
419682,
419683,
},
["Schockwellenbombe"] = {
419686,
419689,
419690,
419692,
419694,
1256550,
1256551,
1256552,
1256554,
},
["Attune Teleporter [DNT]"] = {
419687,
},
["[DNT] Gear Checker"] = {
419691,
},
["Ausrüstung"] = {
419696,
419717,
},
["Vyanothtransformation"] = {
419703,
419705,
},
["Vyranothverwandlung"] = {
419712,
419713,
},
["Blongobombe beschwören"] = {
419714,
419721,
},
["Überlegene Position"] = {
419715,
465420,
1256574,
},
["Ensemble: Ergänzendes Gewand des Champions der Verlassenen"] = {
419716,
},
["Scene Cleanup [DNT]"] = {
419718,
},
["Unpause and Cleanup [DNT]"] = {
419719,
},
["Zeitteleport zur Nachtfestung"] = {
419720,
},
["Verlasst das Nachtfestung-Szenario"] = {
419725,
},
["Default Stance"] = {
419729,
},
["Gefiederliches Spiel"] = {
419730,
1257208,
1257777,
},
["Schließt das Nachtfestung-Szenario ab"] = {
419733,
},
["Amulett der San'layn"] = {
419738,
},
["Mythische Banane"] = {
419741,
419831,
},
["Dampfwolke"] = {
419821,
},
["[DNT] Cosmetic Visuals"] = {
419745,
1257186,
},
["Beeilt Euch"] = {
419748,
},
["Dimensionale Anomalie"] = {
419751,
419993,
419994,
419999,
420192,
},
["Eingestimmte Munition"] = {
419755,
},
["Pingt Nuo"] = {
419757,
},
["Schulterstücke"] = {
419762,
419764,
419766,
419767,
420063,
420064,
420065,
420066,
},
["Schalenbarriere"] = {
419763,
},
["[DNT] Soulstone Focus Cosmetic"] = {
419765,
},
["Brust"] = {
419778,
419781,
419783,
419784,
420068,
420069,
420070,
420071,
},
["[DNT] Buff 1 - Add 10"] = {
419779,
},
["[DNT] Buff 1 - Add 50"] = {
419780,
},
["[DNT] Buff 1 - Add 100"] = {
419782,
},
["[DNT] Kill Cultist Cosmetic"] = {
419785,
},
["Rote Kugeln"] = {
419788,
},
["[DNT]Big Banana Missile"] = {
419799,
419801,
419814,
},
["Mark Elemental with Frost [DNT]"] = {
419802,
},
["Passformprüfung!"] = {
419806,
420177,
},
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["Ensemble: Ornat des ewigen Akolythen"] = {
421485,
421486,
421487,
},
["Ping Vyranoth [DNT]"] = {
419825,
},
["Vyranoth Breath at Elemental [DNT]"] = {
419827,
},
["Vyranoth Ping Elemental [DNT]"] = {
419828,
},
["[DNT] Give 1 Stack"] = {
419837,
},
["[DNT] Give 15 Stacks"] = {
419838,
},
["Bronzekugeln"] = {
419850,
},
["Energieerfüllter Schuss: Basis"] = {
419853,
},
["[DNT] Moon Pool"] = {
419854,
},
["Getränk schlürfen"] = {
419855,
},
["Teleportbombe"] = {
419862,
419864,
},
["Schaufel reparieren"] = {
419869,
},
["Blitzspurt"] = {
419870,
461590,
},
["Bronzeechoaura"] = {
419878,
},
["Energieerfüllter Schuss"] = {
419883,
},
["[DNT] Smoldering Bulb Visual"] = {
419884,
},
["Ausrüstungsschmelzbombe"] = {
419885,
419901,
},
["[DNT] Extingiushed Bulb Visual"] = {
419886,
},
["Bananenschalen"] = {
419893,
419896,
419898,
},
["Bananenschale"] = {
419899,
},
["[DNT] Update Interactions - Bulb"] = {
419904,
},
["Zurückkehrender Spielercharakter"] = {
419907,
},
["Drehen!"] = {
419908,
419927,
},
["[DNT] Summon Rocks"] = {
419909,
419910,
419915,
},
["Brockenfragment tragen"] = {
419914,
},
["Zurückkehrender Spielercharakter (Kurzzeitig)"] = {
419916,
},
["Brockenfragment werfen"] = {
419918,
},
["Der Sturm"] = {
419923,
419924,
1256649,
1256650,
},
["[DNT] Destroy Soulstone"] = {
419922,
},
["Aktion unterbrechen"] = {
419925,
},
["[DNT] Time Rift Body Catcher Perimeter Area Trigger Visual"] = {
419932,
},
["[DNT] Chronoforged Hammer Ironus"] = {
419933,
},
["Auf nach Tyrhold"] = {
419937,
},
["[DNT] Despawn Boulders"] = {
419939,
},
["Quak!"] = {
419940,
420409,
424323,
1257209,
1302099,
},
["Schwingenschlitzen"] = {
419952,
},
["Buch sortieren"] = {
419958,
419961,
419963,
419968,
},
["Frozen [DNT]"] = {
419965,
},
["Versorgungsabwurf"] = {
419981,
419987,
419990,
420011,
420012,
420111,
1256643,
1256644,
1256645,
1256646,
1256647,
1256671,
},
["Diskobombe"] = {
419992,
419995,
419996,
1256658,
1256660,
1256661,
},
["Glibberigkeit"] = {
420001,
},
["Abtrünniger Plünderer"] = {
420008,
},
["Kill Credit for Optional Item Use [DNT] - UNUSED"] = {
420014,
},
["Trinkkrug"] = {
420017,
420018,
1256656,
1256657,
},
["[DNT] Time Rifts Complete Cooldown Aura"] = {
420021,
},
["Vierfachrakete"] = {
420023,
420024,
420025,
1256652,
1256653,
1256654,
},
["Ich habe einen Eimer"] = {
420026,
},
["[DNT] Begin Scenario"] = {
420031,
},
["Bananenschlag"] = {
420033,
},
["Junges verschlingen"] = {
420035,
420060,
},
["Fyr'alath ausrüsten"] = {
420036,
},
["Sylvanschredder"] = {
420038,
},
["Zorn des Quaken"] = {
420039,
420093,
1257207,
1257212,
},
["Füllt den Eimer"] = {
420048,
},
["Salbe des Cenarius"] = {
420050,
},
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["Medaille der Eroberung"] = {
420078,
432160,
455075,
471865,
1263647,
1317434,
},
["Blutgesättigt"] = {
420079,
},
["Checkpoint 2 Aura [DNT]"] = {
420080,
},
["Checkpoint 3 Aura [DNT]"] = {
420081,
},
["Checkpoint 4 Aura [DNT]"] = {
420082,
},
["Animation ersetzen"] = {
420089,
},
["Zeitverlorenes Ich finden"] = {
420098,
},
["Halbgeformter Traum"] = {
420105,
},
["Kleidung werfen!"] = {
420116,
420172,
420173,
},
["Wissen verbreiten"] = {
420118,
420325,
420327,
},
["Neu-Glupps"] = {
420175,
},
["[DNT] Chest Cosmetic"] = {
420126,
},
["[DNT]Ping Vyranoth to leave Defector Camp"] = {
420127,
},
["Gießt die Pflanze"] = {
420134,
420151,
420153,
},
["Mittagessen liefern"] = {
420135,
420140,
435801,
},
["Nur ein Stein"] = {
420137,
},
["Liefert das Mittagessen!"] = {
420139,
420272,
},
["Archäologisch signifikanter Stein"] = {
420143,
},
["Fragmente gesammelt"] = {
420155,
},
["DNT]Remove Override Spel Aura Barrier"] = {
420156,
},
["Pirscher verwandeln"] = {
420160,
},
["[DNT]Vapor Lord Power Bar"] = {
420161,
},
["Wogende Welle"] = {
420163,
420270,
},
["Throw Rock [DNT]"] = {
420168,
},
["[DNT] Finns Pistole"] = {
420178,
},
["Instabile Erfindung"] = {
420185,
420186,
},
["Parasitoid"] = {
420188,
420190,
},
["Feindselig"] = {
420193,
},
["[DNT] Hallowed Darkness Cosmetic"] = {
420194,
},
["[DNT] Interaktionen aktualisieren"] = {
420198,
420208,
420209,
},
["[DNT] Despawn"] = {
420199,
1216640,
1224565,
1259807,
1267042,
},
["[DNT] Spawn Script"] = {
420200,
},
["Parasitoidentstehung"] = {
420201,
},
["Countdown beschwören"] = {
420204,
},
["[DNT] Hallow - Phase Check - Foci One"] = {
420214,
},
["[DNT] Secret Complete"] = {
470796,
471715,
},
["[DNT] Ungeborene beschwören"] = {
420227,
},
["[DNT] Fleisch beschwören"] = {
420228,
},
["Sternfragmente"] = {
424945,
},
["Kerze"] = {
420243,
420246,
420408,
426082,
426824,
428620,
428626,
431086,
431090,
431094,
431096,
431097,
431098,
431108,
431110,
431219,
431221,
431223,
431225,
431227,
431229,
431231,
431233,
},
["Kerzenschein"] = {
420250,
420256,
420296,
420316,
422807,
424714,
426125,
426866,
1217779,
},
["Ernte der Schreie"] = {
420251,
},
["Mittagessen"] = {
420255,
},
["Mittagessen abgeschlossen"] = {
420261,
},
["Leere Schüsseln"] = {
420264,
},
["Throw Food [DNT]"] = {
420265,
420278,
},
["Unnatürliches Schlüpfen"] = {
420569,
},
["Leere Schüsseln abgeben"] = {
420268,
424547,
},
["Wiederhergestellter Tyr"] = {
420269,
},
["[TAC]"] = {
420271,
},
["[DNT] Cancel Auras/Summons"] = {
420273,
},
["Schamanenpassiv"] = {
420276,
},
["[DNT] Bee Haw"] = {
420280,
420909,
},
["Birkenranken reiten"] = {
420294,
},
["Schneidende Böen"] = {
420292,
},
["[DNT] Otter Familiar - Split Up"] = {
420302,
420303,
420304,
},
["Conversation Arrival Delay [DNT]"] = {
420317,
},
["Push conversation [DNT]"] = {
420318,
430690,
1256796,
1262275,
1262276,
1284611,
1284612,
},
["[DNT] Hallow - Phase Check - Foci Three"] = {
420319,
},
["Dünger verteilen"] = {
420324,
420328,
},
["Tropfende Glut"] = {
420326,
420331,
},
["[DNT] Plant Jokes - Set 1 - Random"] = {
420333,
},
["Regelmäßiger Gegner-Respawn"] = {
420338,
},
["[DNT] Tossing pineshrew"] = {
420341,
},
["[DNT] Summon Pineshrew"] = {
420344,
},
["[DNT] Kill Credit Impact"] = {
420345,
},
["Der Geist des Bronzebart"] = {
420349,
},
["[DNT] Kill Cultist"] = {
420354,
},
["Brennende Schieferschwinge"] = {
420356,
},
["[DNT] Summon Daughter"] = {
420364,
420523,
},
["Korrosive Rückgewinnung"] = {
420374,
420376,
421361,
},
["Blackened Bulb Visual"] = {
420375,
},
["Eichelsalve"] = {
420377,
},
["Placeholder Advert"] = {
420383,
},
["[DNT] Hide World Effect"] = {
420384,
},
["[DNT] Summon Timeway Bunny"] = {
420386,
},
["[DNT] Timeway Bunny Time Tracker"] = {
420387,
},
["Eisball"] = {
420388,
420390,
420392,
420393,
420414,
420423,
},
["Raging Inferno Max A FX Test"] = {
420394,
},
["[DNT] Spreading Knowledge - Cancel"] = {
420396,
420400,
},
["[EZF]"] = {
420402,
},
["Sengschweifsturz"] = {
420410,
420411,
420412,
420421,
420424,
420425,
421356,
421359,
421684,
},
["Max A Fx Test Raging Inferno Halp"] = {
420416,
},
["Birkenborsten"] = {
420441,
426403,
},
["Gletscherhagel"] = {
420442,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
},
["Fallender Eiszapfen"] = {
420468,
},
["Dornenschmettern"] = {
420475,
420827,
422347,
422367,
422369,
},
["Unaussprechlicher Fluch"] = {
420488,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
},
["Gnadenlosen erschaffen"] = {
420494,
},
["Verteidigung der Druiden"] = {
420496,
},
["Urtumstampfen"] = {
420500,
},
["In einer Blase"] = {
420503,
424675,
430912,
1306837,
1307022,
},
["Area Trigger Visual [DNT]"] = {
420505,
453107,
},
["Lodernde Lohe"] = {
420509,
459938,
},
["Grün ist die Hoffnung"] = {
420511,
},
["Verteidigendes Urtum"] = {
420513,
},
["[DNT]Cancel Going Green"] = {
420515,
},
["Attacker Ping [DNT]"] = {
420516,
},
["Kampfringzuflucht"] = {
420518,
},
["Kampfringangreifer-Ping"] = {
420519,
442634,
467623,
1227591,
},
["[DNT] Maintain Summon Daughter"] = {
420522,
423542,
},
["Treue Peitsche"] = {
420530,
421285,
450443,
},
["Knorrenwurzel angreifen"] = {
420534,
},
["Sengende Verfolgung"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["Infloreszenz"] = {
422615,
422819,
428112,
429087,
429127,
429150,
430525,
},
["Wolkenlied angreifen"] = {
420559,
},
["Ahnenstamm angreifen"] = {
420560,
},
["[DNT] Override Button"] = {
420562,
431694,
433685,
436795,
454571,
455217,
455372,
1235488,
1240538,
},
["[DNT] Collect Essence"] = {
420565,
},
["[DNT] Give 100 Stacks"] = {
420566,
},
["[DNT] Growth Beam on Soil"] = {
420567,
},
["[DNT] Shield Break"] = {
420568,
},
["Ja'serah aufladen"] = {
420573,
},
["Ja'serahs Startenergie"] = {
420574,
461582,
},
["Verdammniskultivierung"] = {
420580,
421013,
421090,
422366,
422370,
426623,
426652,
427005,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Create Area Trigger"] = {
420582,
},
["Ziel des Druidentotems"] = {
420587,
},
["Entzugsgeschoss des Druidentotems"] = {
420591,
424761,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["Entropische Blindheit"] = {
420615,
},
["Läuternde Salbe"] = {
421380,
434854,
434855,
452552,
},
["Smaragdziehen"] = {
420617,
425413,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Play Scene"] = {
420621,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Scene Complete (SMART)"] = {
420622,
},
["Schuppenstreitross"] = {
420624,
},
["Menü Selten K"] = {
420627,
},
["Menü Episch K"] = {
420628,
},
["Menü Gewöhnlich K"] = {
420629,
},
["K aufräumen"] = {
420631,
432379,
},
["[DNT] Time Rift Boss Kill Credit to Taplist"] = {
420632,
420635,
},
["[DNT] Time Rift Boss Kill Credit Cast Self"] = {
420633,
420634,
420636,
420637,
420638,
420639,
420640,
},
["'L verstecken' abbrechen"] = {
420641,
},
["L sperren"] = {
420642,
},
["K sperren"] = {
420643,
},
["Firehawk Breath [DNT]"] = {
420647,
},
["Schurkentrank"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
},
["Trigger Treasure check"] = {
420658,
},
["Unheimliche Formen"] = {
420677,
426011,
},
["Giftige Blüte"] = {
422130,
426402,
},
["Kontinuum"] = {
420672,
420846,
420849,
421473,
422413,
425337,
428465,
428786,
428929,
428936,
},
["Tornadowinde"] = {
420680,
},
["Spitzhacke wuchten"] = {
420695,
421037,
421042,
421043,
421046,
},
["Entromorph"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["Tiefen verlassen"] = {
420703,
420706,
},
["[DNT] Conversation: Cancel All"] = {
420705,
},
["[DNT] 10.2.0 Mount Unlock - Stage 2 -> Stage 3 Tracking Quest Timer (SMART)"] = {
420707,
},
["[DNT] 10.2.0 Mount Unlock - Stage 3->4 Tracking Quest Timer"] = {
420717,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Scene Watch Complete"] = {
420720,
},
["[DNT] Teleport Near Horseman"] = {
420723,
420730,
},
["Feuer dem Schatten zu Hilfe, Schatten dem Feuer zu Hilfe"] = {
420724,
},
["Unendliche Folter"] = {
420726,
},
["Schotlingspeer"] = {
420727,
422631,
},
["Zehrende Flammen"] = {
420731,
},
["Unauslöschlicher Scheiterhaufen"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["Instabile Ladung"] = {
464978,
},
["[DNT] Thomas Spawn-In Visual"] = {
420741,
},
["Zutatenquestgeber beschwören"] = {
420743,
420745,
433985,
433986,
444245,
444246,
469016,
1230669,
1230670,
1246613,
1246615,
1287491,
1287492,
},
["Summon Shandris"] = {
420747,
420748,
},
["[DNT] Summon Pet"] = {
420756,
427049,
427164,
427166,
},
["L aufräumen"] = {
420757,
432381,
},
["Menü Gewöhnlich L"] = {
420763,
},
["Menü Episch L"] = {
420764,
},
["Menü Selten L"] = {
420765,
},
["Tiefeneingang"] = {
420779,
},
["Tiefenankunft"] = {
420780,
},
["Schleudernder Schlag"] = {
420797,
},
["Scenario Ready Prompt (DNT)"] = {
420800,
420801,
},
["Delves Arrival Debug"] = {
420809,
},
["Macht zurückgewinnen"] = {
420812,
},
["Todesschwinges Einfluss"] = {
420821,
},
["Konstruktionsfenster: Eadweards Notizen platzieren"] = {
420824,
},
["Schwärmende Verbündete"] = {
420826,
420837,
420838,
420842,
420852,
},
["Baumfaustschlag"] = {
420828,
424937,
},
["Schlängelnde Flammen"] = {
420833,
421207,
421264,
421269,
421284,
421286,
421441,
421443,
422105,
423148,
424342,
424361,
424362,
424363,
424364,
},
["[DNT] Push Ash's Recipe Book to Player"] = {
420835,
},
["Change Creature Display [DNT]"] = {
420839,
466139,
},
["Feendrachen erschaffen"] = {
420841,
},
["[DNT] Despawn Events"] = {
420844,
},
["Ungehörige Verschiebung"] = {
447485,
447545,
456836,
},
["Schlummereule rufen"] = {
420851,
},
["Alexstrasza rufen"] = {
420864,
},
["Extra Action Button [DNT]"] = {
420865,
438579,
468747,
1246108,
1264206,
1265525,
1266484,
1279229,
1286481,
},
["Alexstrasza Dragon Breath [DNT]"] = {
420869,
},
["Play Scene FBB [DNT]"] = {
420870,
},
["Cleanup After Cutscene FBB [DNT]"] = {
420871,
},
["Treantdeckung"] = {
420874,
},
["Summon Lilian"] = {
420880,
420887,
421845,
421846,
},
["Benebelter Hieb"] = {
420895,
},
["[DNT] Hide Suzannah and Thomas"] = {
420897,
},
["[DNT] Whelp Racing Tracking Aura"] = {
420905,
},
["Viridianregen"] = {
420907,
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["Pulverisierender Ausbruch"] = {
420925,
422752,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["Flut der Feuerlande"] = {
420930,
420933,
420934,
421047,
421049,
421142,
422096,
},
["Wachsbrocken"] = {
420932,
},
["[DNT] Nymue Effects"] = {
420936,
},
["Unerbittliches Sperrfeuer"] = {
420937,
421189,
421190,
},
["[DNT] Cancel Summon Daughter"] = {
420943,
423541,
},
["Schwellendes Gewächs"] = {
420977,
423858,
424481,
424598,
429829,
429891,
429981,
429983,
430099,
430102,
430284,
},
["[DNT] Spawn Fearful Shade"] = {
420972,
420973,
},
["[DNT] Hallow - Phase Check - Fearful Crusader"] = {
420974,
},
["[DNT] Wisp Visibility"] = {
420980,
},
["In Tunnel [DNT]"] = {
420981,
},
["[DNT] Spawn Deception Shade"] = {
420982,
420983,
},
["[DNT] Hallow - Phase Check - Dathrohan"] = {
420984,
},
["[DNT] Spawn Guilt Shade"] = {
420985,
420987,
},
["[DNT] Hallow - Phase Check - Suzannah"] = {
420986,
},
["[DNT] 10.2 Legendary - Push Quest Starter"] = {
420991,
},
["[DNT] Summon Snaggle 1"] = {
420992,
},
["Ping Bunny [DNT]"] = {
420995,
422399,
424386,
},
["Konstruktionsfenster: Eadweards Notizen, Fortsetzung"] = {
420996,
420997,
421034,
421362,
421363,
421422,
421709,
},
["Exit Scenario [DNT]"] = {
420999,
427334,
},
["Flames [DNT]"] = {
421000,
421002,
421004,
},
["Flag Breadcrumb [DNT]"] = {
421003,
},
["Launischer Wutanfall"] = {
421902,
},
["Entmächtigt"] = {
421009,
1228290,
},
["Peinigende Klauen"] = {
421020,
421021,
421022,
},
["[DNT] Smoldering Bulb Cosmetic Visual"] = {
421025,
},
["Eimerstoß"] = {
421028,
},
["Lied des Drachen"] = {
421029,
421031,
421236,
421252,
421261,
423036,
426956,
427097,
427098,
},
["Eimer gefüllt"] = {
421033,
},
["Naturstrahl kanalisieren"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["Splitternde Kohle"] = {
421045,
421350,
426287,
},
["[DNT] Summon Podling"] = {
421056,
},
["BCT Fire [DNT]"] = {
421066,
},
["[DNT] Kill Credit: Alexstrasza Nozdormu and Tyr"] = {
421074,
},
["[DNT] Summon Snaggle 2"] = {
421075,
},
["[DNT] Summon Snaggle 3"] = {
421076,
},
["[DNT] Dryad Daughter Spawn"] = {
421077,
},
["[DNT] Picked"] = {
421083,
421086,
421087,
},
["Titanenscheibe beschwören"] = {
421101,
},
["[DNT] Kill Credit: Depart for HQ"] = {
421102,
},
["Drew Test Trigger"] = {
421105,
421106,
},
["Artefaktbergung der Eredar"] = {
421107,
},
["[DNT] Kill Credit: Speak to Tyr"] = {
421111,
421313,
},
["Ping Elemental for VO [DNT]"] = {
421112,
},
["Figurine Color (DNT)"] = {
421128,
},
["[DNT] Channeling"] = {
421131,
421143,
421171,
},
["Zufallseffekt (Angriff)"] = {
421133,
},
["[DND] Proc (Kill)"] = {
421134,
},
["[DND] Transmurked"] = {
421135,
},
["[DND] Proc Kill VFX"] = {
421137,
},
["Transmurkifiziert"] = {
421158,
425176,
},
["[DNT] Kill Credit: Speak to Travard"] = {
421160,
},
["[DND] Face 01"] = {
421161,
},
["[DND] Face 02"] = {
421165,
},
["[DND] Eye 01"] = {
421167,
},
["Menü Selten M"] = {
421168,
},
["Menü Episch M"] = {
421169,
},
["Menü Gewöhnlich M"] = {
421170,
},
["[DND] Eye 02"] = {
421172,
},
["[DND] Head 01"] = {
421174,
},
["Verwucherter Blasenmohn"] = {
421176,
},
["[DND] Accessory Selector"] = {
421178,
},
["Trockenzauber"] = {
421182,
},
["M aufräumen"] = {
421186,
432382,
},
["M sperren"] = {
421187,
},
["'M verstecken' abbrechen"] = {
421193,
},
["[DND] Head 02"] = {
421196,
},
["[DND] Head 03"] = {
421199,
},
["[DND] Head 04"] = {
421200,
},
["[DND] Head 05"] = {
421201,
},
["[DND] Head 06"] = {
421202,
},
["[DND] Head 07"] = {
421203,
},
["[DND] Head 08"] = {
421208,
},
["[DND] Head 09"] = {
421209,
},
["[DNT] Surging Bloom"] = {
421210,
},
["[DND] Head 10"] = {
421211,
},
["[DND] Head 11"] = {
421212,
},
["[DND] Head 12"] = {
421214,
},
["[DND] Head 13"] = {
421215,
},
["[DNT] Summon Clone"] = {
421217,
427302,
429720,
448595,
},
["[DNT] RC Mirror"] = {
421219,
427308,
429719,
448596,
1243498,
},
["Backup Krokuun Teleport [DNT]"] = {
421220,
},
["[DNT] Bubble Target Aura"] = {
421222,
},
["Fiery Ancient - Test Create Root"] = {
421223,
},
["Verwucherte Hochblume"] = {
421224,
},
["Verwuchertes Steinbrich"] = {
421226,
},
["Verwucherte Krümmrinde"] = {
421227,
},
["Rennring"] = {
421230,
},
["Valunei Letter Quest Push [DNT]"] = {
421231,
},
["Hilfspaket platzieren"] = {
421234,
},
["Streckenreiter"] = {
421235,
},
["Streckensignalgeber"] = {
421240,
},
["[DND] Head 14"] = {
421243,
},
["Lebendes Serevitvorkommen"] = {
421244,
},
["[DND] Head 15"] = {
421246,
},
["Lebendes Drakoniumvorkommen"] = {
421247,
},
["[DND] Back 01"] = {
421253,
},
["[DND] Back 02"] = {
421257,
},
["[DND] Back 03"] = {
421258,
},
["[DND] Eye 06"] = {
421259,
},
["[DNT]Clues Kill Credit"] = {
421263,
},
["[DND] Eye 07"] = {
421265,
},
["[DND] Eye 08"] = {
421266,
},
["[DND] Back 04"] = {
421267,
},
["[DND] Back 05"] = {
421272,
},
["[DND] Back 06"] = {
421273,
},
["Dunkelflammenspitzhacke"] = {
422648,
},
["[DND] Eye 12"] = {
421275,
},
["Suche nach brennendem Boden einstellen"] = {
421278,
},
["[DND] Eye 13"] = {
421287,
},
["[DND] Eye 14"] = {
421288,
},
["Cancel Scene [DNT]"] = {
421290,
1221431,
1266121,
},
["Scene Credit [DNT]"] = {
421291,
426324,
433275,
433527,
440711,
460652,
463951,
471032,
1224984,
1266498,
},
["Fesselndes Dickicht"] = {
421337,
},
["[DND] Face 03"] = {
421293,
},
["[DND] Face 04"] = {
421294,
},
["[DND] Face 05"] = {
421296,
},
["[DND] Face 06"] = {
421297,
},
["[DND] Face 07"] = {
421301,
},
["[DND] Face 08"] = {
421307,
},
["[DND] Face 09"] = {
421308,
},
["Excavate Dragon Bones [DNT]"] = {
421309,
},
["Qualmende Pyrolyse"] = {
421318,
},
["Aschene Erde"] = {
421319,
421320,
421834,
423690,
423691,
},
["Schmetterling"] = {
421321,
},
["Ascheruf"] = {
421325,
421950,
421951,
422461,
},
["Linke Seite"] = {
421330,
},
["Rechte Seite"] = {
421331,
},
["Waffenerweckung"] = {
421340,
421341,
},
["Brandmal der Verdammnis"] = {
421343,
421429,
422048,
427969,
},
["Channeling Fire Missiles - Pylon 1 [ DNT]"] = {
421345,
},
["Destroy Communicator [DNT]"] = {
421349,
421353,
},
["[DNT] Check for Dragon"] = {
421358,
},
["Zeitgefangene Dekoration"] = {
421364,
},
["Channeling Fire Missiles - Pylon 2 [ DNT]"] = {
421365,
},
["Channeling Fire Missiles - Master [ DNT]"] = {
421366,
},
["Relikt von Uldum"] = {
421376,
461281,
464802,
},
["Dreißig Meter Seil"] = {
421378,
423419,
},
["Channeling Fire Missiles - Pylon 3 [ DNT]"] = {
421379,
},
["Branns episches Ei"] = {
421382,
432647,
432648,
433907,
},
["Wasserstoß"] = {
421383,
},
["Affenleine"] = {
421387,
433402,
463413,
},
["Notvorräte"] = {
421395,
432514,
432515,
433622,
433991,
464136,
},
["Gryphadins Kampfharnisch"] = {
421397,
433428,
},
["Wasserblasen"] = {
421411,
},
["Primalist Attack [DNT]"] = {
421413,
},
["Obst sammeln"] = {
421414,
},
["Primalist Pyremancer Attack [DNT]"] = {
421417,
421418,
},
["Fel Beam [DNT]"] = {
421435,
},
["Bereit2h"] = {
421444,
},
["Fel Smoke [DNT]"] = {
421445,
},
["Mylunes Segen"] = {
421446,
},
["Lohengebrandmarkt"] = {
421454,
},
["Erinnerung an Yseras Ende"] = {
421457,
},
["Erinnerung an die Zurückweisung des Geschenks"] = {
421458,
},
["Erinnerung an das Reich der Qual"] = {
421459,
},
["Erinnerung an Bwonsamdis Abmachung"] = {
421460,
},
["In Asche eingeschlossen"] = {
426739,
426743,
426746,
426777,
426781,
427529,
427530,
427531,
427535,
427536,
427538,
427539,
427541,
427542,
427543,
},
["Erinnerung an Revendreth"] = {
421464,
},
["Erinnerung an den Ardenwald"] = {
421465,
},
["Erinnerung an Raszageth und Alexstrasza"] = {
421466,
},
["Erinnerung an die Geheimnisse der Insel"] = {
421468,
},
["Channeling Fire Missiles - Generic Pylon [ DNT]"] = {
421471,
},
["Barrierenblüte"] = {
421474,
429762,
},
["Chance zur Beschwörung"] = {
421481,
421578,
},
["Aufgewühltes Phantom"] = {
421482,
433033,
},
["[DNT] Quest Complete: Send Letter"] = {
421483,
},
["[DNT]RTC Kill Credit"] = {
421503,
465548,
},
["Am Seil ziehen"] = {
421505,
421507,
421514,
421517,
421518,
421537,
421538,
},
["Seil anbringen"] = {
421509,
421523,
421524,
421529,
421530,
421531,
421533,
},
["Seil A ziehen abbrechen"] = {
421511,
},
["An Seil A ziehen"] = {
421512,
},
["[DNT] Triflesnatcher's Bounty"] = {
421519,
421559,
421574,
421620,
},
["An Seil B ziehen"] = {
421520,
},
["Seilziehen abbrechen"] = {
421521,
},
["Schwelender Boden"] = {
421527,
},
["[DNT] Kill Credit: Area Trigger Entered"] = {
421534,
},
["[DNT] Kill Credit: RTC Viewed"] = {
421536,
},
["An Seil C ziehen"] = {
421542,
},
["An Seil D ziehen"] = {
421546,
},
["An Seil E ziehen"] = {
421547,
},
["An Seil F ziehen"] = {
421548,
},
["[DNT] Area Trigger: Stand Here"] = {
421552,
},
["Geronnene Träume"] = {
421562,
},
["Portal der Primalisten"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["On Proc - Trigger Emote by SD0"] = {
421595,
},
["Phiole mit Mondbrunnenwasser"] = {
421601,
422283,
422299,
422315,
},
["Hitze der Schlacht - Teilnahme"] = {
421604,
},
["Hitze der Schlacht - Sieg"] = {
421605,
},
["Vulkanisches Gewölle"] = {
421614,
421615,
421616,
421847,
421848,
421849,
},
["Dochtzündlerbeschuss"] = {
421631,
422759,
},
["Kräutersammeln...?"] = {
421632,
421818,
422040,
422042,
422043,
422044,
422045,
422046,
},
["[DNT]Frost Ground State"] = {
421634,
},
["Kalimdorpokal"] = {
421640,
},
["Glutnarbes Mal"] = {
421643,
},
["Verfluchtes Wachs"] = {
422079,
422087,
422088,
},
["Hut - WD"] = {
421649,
},
["Hut - VD"] = {
421650,
},
["Hut - PD"] = {
421651,
},
["Hut - KD"] = {
421652,
},
["Starkwind"] = {
421654,
},
["Gewaltige Turbulenz"] = {
421655,
},
["Tribut des Gesandten"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["Köderkerze"] = {
421664,
421842,
421844,
422162,
422163,
423039,
},
["Felsenbrecher"] = {
421665,
422245,
422246,
},
["Archäologensonnenhut"] = {
421670,
421673,
},
["Schlangenfuror"] = {
421672,
1285834,
1297367,
1301161,
1305620,
1305621,
1305624,
1305680,
},
["Brennendes Rückgrat"] = {
421675,
},
["Scheibe platzieren"] = {
421677,
},
["Traumsprungformen"] = {
421679,
},
["Konstruktionsfenster: Portable Partyplatte"] = {
421681,
},
["[DNT] Dummy Nuke"] = {
421682,
458682,
},
["[DNT] World Quest Unlock"] = {
421687,
},
["[DNT] \"The Voice of Thunder\" Backup Credit"] = {
421690,
},
["Koordinationsgeist"] = {
421691,
},
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["Schlangenzorn"] = {
421703,
},
["Smaragdrat"] = {
421713,
421748,
},
["Amirdrassil brennt"] = {
421741,
429872,
},
["Scheibe analysieren"] = {
421750,
},
["[DNT] Adamanthia Defeated"] = {
421751,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel Analysis"] = {
421768,
},
["Dummy Ping [DNT]"] = {
421769,
433147,
433235,
464855,
465287,
465351,
466682,
1224568,
1227141,
1246716,
1256740,
1281435,
},
["Kürzlich Pflege erhalten"] = {
421771,
},
["Glitzerspeien"] = {
421777,
},
["Mit dem Loa"] = {
421781,
},
["Sprache: Irden"] = {
421782,
},
["Hastige Fauna"] = {
421784,
},
["Schattenflammenunterwerfung"] = {
425257,
},
["Sicherer Boden"] = {
421791,
},
["[DNT] Combat: In Combat"] = {
421804,
},
["Reisen mit Lukou"] = {
421812,
431852,
432568,
432642,
432643,
432829,
432830,
432831,
432835,
447265,
447457,
},
["[DNT]Defector Camp Ping Vyranoth and Buri"] = {
421813,
},
["Wasserwelle"] = {
421814,
},
["Überhitzt!"] = {
421819,
},
["Gesträuch"] = {
421837,
421877,
},
["Anschwellende Blüte"] = {
421838,
},
["Entwurzelte Agonie"] = {
421840,
425083,
},
["Galoppierender Sturmangriff"] = {
421851,
421852,
},
["[DNT] Flame Teleport"] = {
421853,
},
["Hitze der Schlacht - Team Violett"] = {
421854,
},
["Hitze der Schlacht - Team Gold"] = {
421855,
},
["[Test] Beschworenen Wächter freigeben"] = {
421856,
},
["Entfachte Essenz"] = {
421858,
421859,
},
["Nach Bambala reisen"] = {
421861,
},
["[DNT]Buri and Vyranoth End of Convo Trigger"] = {
421866,
},
["Overgrown Bubble Poppy Visual"] = {
421868,
},
["Hitze der Schlacht - Startmechanik"] = {
421872,
},
["Kobolde zu den Waffen"] = {
421875,
425348,
425349,
425350,
425352,
425354,
425355,
425356,
},
["Nightmare [DNT]"] = {
421878,
},
["Cancel Cast on Rider [DNT]"] = {
421880,
},
["Crystal Spawns [DNT]"] = {
421881,
},
["Crystal Despawns [DNT]"] = {
421882,
},
["Smaragdgrüner Windstoß"] = {
421884,
426511,
},
["Blubbernde Federn"] = {
421888,
421893,
421897,
},
["Hand Fel [DNT]"] = {
421890,
},
["Flammende Pestilenz"] = {
421898,
421956,
421962,
425366,
425506,
427163,
429982,
},
["Nach Zul'Gurub reisen"] = {
421900,
},
["[DNT]Wake Furbolg"] = {
421905,
},
["Auslöschender Windstoß"] = {
421910,
422407,
422480,
423080,
429113,
},
["Verweilende Blasen"] = {
421911,
427707,
461106,
},
["Overgrown Hochenblume Visual"] = {
421917,
},
["Overgrown Saxifrage Visual"] = {
421918,
},
["Overgrown Writhebark Visual"] = {
421919,
},
["Sehr authentisches Merithrakostüm"] = {
421920,
},
["Crystal Trail [DNT]"] = {
421921,
},
["Cancel Convos [DNT]"] = {
421926,
471037,
1221792,
},
["Zu den Echoinseln reisen"] = {
421927,
},
["Sengende Feder"] = {
421928,
424053,
424138,
},
["Schattenflammenkugeln"] = {
421937,
430417,
},
["Kondensierte Schattenflamme"] = {
421940,
425485,
429931,
429933,
431975,
},
["[DNT]Create Edge"] = {
421945,
},
["[DNT]Create Flame Walls"] = {
421946,
},
["Aiding the Accord - Dreamsurge - Quest Complete [DNT]"] = {
421947,
},
["Drachen anpingen"] = {
421949,
},
["Dunkelflamme!"] = {
425956,
425960,
426008,
},
["[DNT] Druid Energy Controller"] = {
421955,
},
["Yvelyn beschwören"] = {
421959,
421963,
},
["[DNT] Forcecast Resolve"] = {
421964,
},
["Ride Mole Cosmetic Aura"] = {
421966,
},
["[DNT] Aura Removed"] = {
421967,
},
["Ätzender Spritzer"] = {
421975,
},
["Besudelte Blüte"] = {
421981,
},
["Schlag der Natur"] = {
421982,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["Geschenk der Bärenrache"] = {
434257,
},
["Kill Credit: Plushy Lasher"] = {
421991,
},
["Vergeltung des Bären"] = {
421996,
},
["[DNT] Conversation Start Spell (RRN)"] = {
421997,
1270431,
1284753,
1284754,
},
["Avatar der Asche"] = {
421998,
},
["Gebräumeter"] = {
421999,
},
["Erinnerung an die Schlacht um Shattrath"] = {
422001,
},
["UNUSED Dummy Ping to Bunny [DNT]"] = {
422002,
},
["[DNT] Olivia Test Scenario - Join Scenario"] = {
422003,
},
["Erinnerung an Thralls Konfrontation mit Garrosh"] = {
422004,
},
["Erinnerung an das Finale der Verheerten Küste (Allianz)"] = {
422005,
},
["Erinnerung an das Finale der Verheerten Küste (Horde)"] = {
422006,
},
["Erinnerung an das Antorusfinale"] = {
422007,
},
["[DNT] Olivia Test Scenario - Exit Scenario"] = {
422009,
},
["Erinnerung an den Schrecken der Dunkelküste"] = {
422010,
},
["Erinnerung an die Abrechnung"] = {
422011,
},
["Erinnerung an Visionen von N'Zoth"] = {
422014,
},
["Zorn des Urctos"] = {
422016,
434251,
},
["Waxbeard/Mole Copy Damage Aura [DNT]"] = {
422019,
426098,
},
["Geister der Kaldorei"] = {
422024,
422029,
422032,
428366,
431392,
431394,
431886,
},
["Innerer Zorn"] = {
422033,
},
["Aura anwenden: Kiste tragen"] = {
422035,
},
["Gepeinigter Traumgeist"] = {
422036,
},
["Schattenflammenspalten"] = {
424791,
429753,
},
["[DNT]Finish Lethka Vyranoth RP"] = {
422041,
},
["Aura anwenden: Kiste tragen (nicht angezeigt)"] = {
422047,
},
["[DNT]Night elf transform"] = {
422049,
},
["[DNT] Conversation Start Spell and Give Kill Credit(RRN)"] = {
422050,
},
["Schattenstacheln"] = {
422466,
},
["Volcoross"] = {
422056,
},
["Chaosbringer"] = {
422057,
},
["[DNT] Summon Dream"] = {
422058,
},
["Last der Weberin"] = {
422066,
},
["Yvelynverwandlung"] = {
422068,
422069,
},
["[DNT] Aura: Block Interaction"] = {
422073,
},
["[DNT] Aura: Cancel Block Interaction"] = {
422082,
},
["[DNT] Council of Dreams"] = {
422089,
422099,
422100,
},
["Gewalttätige Flora"] = {
422102,
422136,
423856,
423864,
424477,
424936,
424940,
},
["Schlangentiegel"] = {
422104,
424102,
},
["Summon Nightmare [DNT]"] = {
422107,
},
["Vom Alptraum verfolgt"] = {
422108,
422109,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["Flammenschub"] = {
470177,
},
["[DNT] Missile: Player Ping"] = {
422118,
},
["[DNT] enbiggen"] = {
422121,
},
["Von Mueh'zala verflucht"] = {
422124,
},
["Pfadhelfer"] = {
422126,
},
["[DNT] Mod Phase Shift"] = {
422127,
453045,
464644,
},
["Romuul Working [DNT]"] = {
422128,
},
["Living Serevite Visual"] = {
422129,
},
["[DNT] Spriggan Reveal"] = {
422132,
},
["Bergbau...?"] = {
422133,
422134,
422153,
422154,
423210,
},
["Elementar rekrutieren"] = {
422145,
422236,
},
["Blasebalg reparieren"] = {
422148,
},
["[DND] Proc Kill Summon"] = {
422149,
},
["[DNT] Private Conversation"] = {
422151,
422214,
422239,
422240,
459564,
459807,
460028,
},
["[DND] Clean Up"] = {
422155,
},
["Living Draconium Visual"] = {
422160,
},
["Zutat ablegen"] = {
422164,
422431,
422434,
},
["[ph] Activate Lashers"] = {
422165,
425061,
},
["[DND] Player was killed proc"] = {
422166,
},
["Verschwindet"] = {
422168,
},
["Samenkorn des Lebens"] = {
426389,
426394,
426399,
},
["Assistant Archaeologist Name Override [DNT]"] = {
422180,
},
["Saat greifen"] = {
422181,
422456,
426543,
},
["Überwältigt von Verantwortung!"] = {
422182,
},
["Step 3: Spawn Elites [DNT]"] = {
422186,
429290,
429292,
},
["[DNT] Boss Emote - Rain Bubble"] = {
422196,
},
["Talthonei Aschengeflüster"] = {
422213,
422217,
},
["Celebrant Reaction [DNT]"] = {
422223,
},
["Requisiten - Brille"] = {
422224,
},
["[DNT] Movement"] = {
422225,
423832,
},
["Waffenform"] = {
422226,
},
["Welle der Schattenflamme"] = {
422227,
422228,
422229,
},
["Kristallines Schmettern"] = {
422233,
},
["Kill Credit: Forging 3"] = {
422235,
},
["Kill Credit: Forging 2"] = {
422237,
},
["Kill Credit: Forging 1"] = {
422238,
},
["Meißelschnitt"] = {
422241,
},
["Staubige rote Kügelchen hinzufügen"] = {
422248,
422252,
},
["Experimentelles Teleportal"] = {
422251,
422253,
},
["Feurigen Flux hinzufügen"] = {
422254,
422255,
},
["Cosmetic - Holding Relic"] = {
422256,
},
["[DND] Player got a kill"] = {
422257,
},
["[DNT] Completion: Lysander Leaves"] = {
422259,
},
["[DNT] Don't Tread on Me"] = {
422262,
},
["Schattenflammeneinschlag"] = {
422264,
},
["Brennende Wurzeln"] = {
422320,
422322,
},
["[DNT] Area Trigger: Eligible for Conversation"] = {
422286,
},
["[DNT] Cancel Shadows Curse Visual"] = {
422292,
},
["Verwuchertes Kraut überladen"] = {
422293,
},
["Klumpenfahrzeug - Reiten"] = {
422296,
},
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["Verärgerter Traumgeist"] = {
422301,
},
["Orangenwurzel halten"] = {
422304,
},
["Klumpenfahrzeug - Reiten erzwingen"] = {
422307,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["Lodernder Pilz"] = {
424576,
424577,
},
["Erdens Führung"] = {
423317,
},
["Lydiaras Führung"] = {
424303,
},
["Shalasars Führung"] = {
424317,
},
["Auren des Meisterkunsthandwerkers beseitigen"] = {
422329,
},
["Erdens Leuchtsporengriff"] = {
422330,
},
["Erdens Führung - Entfernen"] = {
422335,
},
["Shalasars Führung - Entfernen"] = {
422336,
},
["Lydiaras Bindungsrune"] = {
422337,
},
["Shalasars weises Pergament"] = {
422338,
},
["Lydiaras Führung - Entfernen"] = {
422340,
},
["[DNT] Conversation: Start 001"] = {
422341,
},
["[DNT] Conversation: Start 002"] = {
422342,
},
["[DNT] Conversation: Start 003"] = {
422343,
},
["[DNT] Conversation: Start 004"] = {
422344,
},
["[DNT] Conversation: Start 005"] = {
422345,
},
["[DNT] Conversation: Start 006"] = {
422346,
},
["Furorsturm"] = {
422352,
},
["Scorched [DNT]"] = {
422363,
422364,
},
["Feendrache"] = {
422374,
},
["Mal von Vyranoth"] = {
422377,
},
["Sporenspurt"] = {
422379,
},
["[DNT] Fearful Shade Conversation"] = {
422383,
},
["Cancel Stealth [DNT]"] = {
422384,
},
["[DNT] Deception Shade Conversation"] = {
422385,
},
["[DNT] Guilt Shade Conversation"] = {
422386,
},
["Aschewurzeln"] = {
422389,
422451,
422452,
422459,
},
["Erstickende Dunkelheit"] = {
1286954,
1286955,
1286958,
1300247,
1302949,
1303392,
1310730,
},
["Flamme verderben"] = {
422420,
},
["[DNT]Cancel Mark of Vyranoth"] = {
422422,
},
["Wildes Grünzeug halten"] = {
422423,
},
["Rubinschuppenmelone halten"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["Wurzeln des gepeinigten Urtums"] = {
425515,
425551,
425643,
425644,
425645,
},
["Dummy Aura - rare elite greedy gessie is active [DNT]"] = {
422442,
},
["Botanische Raserei"] = {
422443,
422445,
422448,
},
["Aschetreant"] = {
422450,
},
["[DNT]Instant Kill adds"] = {
422455,
},
["Herz von Amirdrassil"] = {
422457,
425227,
425228,
425229,
425230,
426254,
426292,
429375,
},
["Traumsprungbeitrag"] = {
422460,
},
["[DNT] Dream Channel"] = {
422463,
},
["[DNT] Conversation: Heard Spawn Conversation"] = {
422467,
},
["[DNT] Wall of Flame"] = {
422474,
},
["Arznei brauen"] = {
422476,
},
["[DNT]Instant Kill adds self"] = {
422489,
},
["[DNT] Override Display"] = {
422490,
422492,
422493,
},
["Feuriger Urahne"] = {
422491,
422494,
},
["10.1.5 Secrets - Influencer - Toast - Hinweis gefunden"] = {
422506,
},
["10.1.5 Secrets - Influencer - Feuerwerk"] = {
422507,
},
["[DNT]Dummy Nuke"] = {
422508,
},
["Machterfüllte Feder"] = {
425646,
427651,
},
["10.1.5 Secrets - Influencer - Feuerwerkbereich"] = {
422511,
},
["10.1.5 Secrets - Influencer - Kamera"] = {
422512,
},
["10.1.5 Secrets - Influencer - Kameraschwenk"] = {
422513,
},
["10.1.5 Secrets - Influencer - Camera Pan Force Cast"] = {
422514,
},
["10.1.5 Secrets - Influencer - Camera Pan2"] = {
422515,
},
["Pulsierender Kern"] = {
422517,
},
["Großer Feuersturm"] = {
422518,
422520,
},
["Die Großdrachen"] = {
422521,
430433,
430435,
430436,
430437,
430438,
430439,
430440,
430953,
},
["Prozentuale Erhöhung des durch 'Vermeidung' erlittenen Schadens"] = {
422544,
},
["[DNT] Boom"] = {
422545,
},
["Zeichnung"] = {
422546,
},
["Fäulnisfeld"] = {
453506,
},
["[DNT] Override Name: Warden Commander"] = {
422551,
},
["[DNT] Override Name: Warden Initiate"] = {
422552,
},
["[DNT] Override Name: Novice Darnassian Mage"] = {
422553,
},
["Sky Change [DNT]"] = {
422555,
},
["Quest: Reagenz beschleunigen"] = {
422561,
422674,
},
["Fresser der Toten"] = {
422564,
422628,
457535,
457536,
457537,
},
["Quest starten - Eine weitergereichte Fackel"] = {
422569,
},
["Phase: Guards NOT During Fire [DNT]"] = {
422571,
422575,
},
["[DNT] Scorching Slash"] = {
422576,
},
["Saat der Formgebung"] = {
422582,
426699,
427653,
},
["[DNT] Conversation: Start A2/S2"] = {
422592,
},
["<DNT>"] = {
422602,
463086,
463129,
463131,
463132,
463136,
463138,
463140,
463156,
463157,
463158,
463613,
464398,
466902,
467852,
468121,
468123,
471523,
1223527,
1223574,
1223672,
1224014,
1224354,
1224511,
1224561,
1225186,
1225601,
1245538,
1270924,
1271483,
1298995,
1302978,
1306863,
1306864,
1307209,
1308842,
1308847,
1309257,
1309368,
1309893,
1309895,
1309896,
},
["Regen beschwören"] = {
422616,
},
["[DNT] Shadow Hold: Conversation 001"] = {
422618,
},
["Zurückgebracht"] = {
422622,
422623,
},
["[DNT] Shadow Hold: Conversation 002"] = {
422625,
},
["[DNT] Shadow Hold: Conversation 003"] = {
422626,
},
["[DNT] Shadow Hold: Conversation 004"] = {
422627,
},
["[DNT] Shadow Hold: Conversation 005"] = {
422629,
},
["[DNT] Shadow Hold: Conversation 006"] = {
422630,
},
["Summon Cloud [DNT]"] = {
422636,
},
["[DNT] Abandon: Interrupt Conversation"] = {
422646,
},
["Versengendes Schlitzen"] = {
422649,
},
["Mehr Hitze"] = {
422653,
422654,
},
["Quest: Reagenz verzaubern beschleunigen"] = {
422675,
},
["Dummy Close Spell"] = {
422676,
},
["Versengten Symbionten aufladen"] = {
422677,
422678,
},
["[DNT] Override Weapon"] = {
422679,
},
["Grobe Waffen"] = {
422682,
425555,
425565,
443694,
},
["Schläfriger Nebel"] = {
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["Lavageysire"] = {
422742,
},
["Kugel der Macht übertragen"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
},
["Release [DNT]"] = {
422705,
},
["Geläuterter Traumgeist"] = {
422706,
425521,
},
["[DNT]Liang Test Spell 3"] = {
422712,
},
["Traumgeist freilassen"] = {
422713,
},
["Kombinationsangriff"] = {
422735,
422745,
422782,
422801,
422804,
422814,
422816,
422817,
},
["Zum Ort teleportieren"] = {
422736,
423053,
},
["Flucht aller Kobolde erzwingen"] = {
422738,
},
["Power Collector - Area Trigger"] = {
422740,
},
["Instakill Rider [DNT]"] = {
422741,
},
["Sammlerzähler für Kugeln der Macht"] = {
422743,
},
["[DNT] Olivia Test Scenario - Contribution Tracker"] = {
422744,
},
["Schwelende Raserei"] = {
422751,
},
["[DNT] Olivia Test Scenario Aura - Corpse Catcher Teleport"] = {
422753,
},
["[DNT] Immunity"] = {
422761,
425063,
1240065,
1249664,
},
["Lebendes Vorkommen überladen"] = {
422809,
},
["Zusammengestellte Notizen"] = {
422818,
},
["Push Shard [DNT]"] = {
422822,
},
["[DNT]Dismount"] = {
422827,
},
["Spreading Fire [ DNT]"] = {
422833,
},
["[DNT] Target Guardian"] = {
422834,
422888,
},
["(DNT) Kill Credit - Cave Scuttler"] = {
422835,
},
["Apokalyptisches Brüllen"] = {
422837,
},
["Legendäres Muster erlernen - Lederverarbeitung"] = {
422838,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
},
["Gegenstandsstufe"] = {
422844,
},
["[DNT] KC: Felflame Brazier"] = {
422845,
},
["Barrier Channel: Fire Missiles 2. [DNT]"] = {
422846,
},
["Barrier Channel: Fire Missiles [DNT]"] = {
422847,
},
["Fire Missiles [DNT]"] = {
422848,
422931,
},
["[DNT]Fire Missiles 1"] = {
422849,
},
["Death Knight Frost 10.2 Class Set 4pc"] = {
424350,
},
["Hunter Marksmanship 10.2 Class Set 2pc"] = {
422876,
},
["Hunter Marksmanship 10.2 Class Set 4pc"] = {
422877,
},
["Lodernde Haine"] = {
422929,
423824,
424090,
424092,
424302,
},
["[DNT]Fire Missiles 3"] = {
422930,
},
["[DNT] Fire Missiles 2"] = {
422933,
},
["Warme Deckenpartikel"] = {
422934,
},
["Ewiger Feuersturm"] = {
422935,
423706,
423707,
423708,
423751,
425524,
425525,
432420,
},
["Kill Credit: Orb"] = {
422936,
422967,
},
["Nach Tyrhold teleportieren"] = {
422937,
},
["Schmiede zurücksetzen"] = {
422942,
},
["Saat von Amirdrassil"] = {
422944,
423601,
423700,
423702,
423709,
429858,
429861,
429862,
430293,
430427,
},
["Surge Countdown Timer [DNT]"] = {
422947,
},
["Barrier Channel: Flame Thrower [DNT]"] = {
422951,
},
["DNT TRAINING Apply Aura"] = {
422958,
},
["Baron Braunspyß' Aufladen"] = {
422963,
},
["Rune der Frequenz"] = {
422968,
},
["[DNT]Ping Buri and Suzska Fly"] = {
422971,
},
["Lernkumpel"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["Kugel von Rathmus"] = {
422986,
},
["[DNT] Minor Find: Instigator Aura"] = {
422989,
},
["[DNT] Quest: Nethus Defeated"] = {
422990,
},
["[DNT] Creature Actions: Invisibility Trigger"] = {
422995,
},
["Shout>Laugh [DNT]"] = {
423006,
},
["Shout>Shout [DNT]"] = {
423007,
},
["Conversation Aura: Talk/Laugh/Shout [DNT]"] = {
423009,
},
["Schild des Züchtigers"] = {
446645,
},
["Erfolgreiche Superblüte"] = {
423020,
},
["Asche der Glutseele"] = {
426906,
426911,
427958,
},
["Menü Episch N"] = {
423022,
},
["Menü Selten N"] = {
423023,
},
["Menü Gewöhnlich N"] = {
423024,
},
["Menü Episch O"] = {
423025,
},
["Menü Selten O"] = {
423026,
},
["Menü Gewöhnlich O"] = {
423027,
},
["Traumsaat"] = {
423029,
425856,
429182,
429183,
},
["Menü Episch P"] = {
423030,
},
["Menü Selten P"] = {
423031,
},
["Menü Gewöhnlich P"] = {
423032,
},
["Zauberfeuerzusammenfluss"] = {
423033,
423035,
423038,
423040,
423041,
423042,
423045,
423059,
423084,
423085,
},
["Blick des Hüters"] = {
423034,
},
["[DNT] Minibloom"] = {
423043,
431270,
},
["Teufelsflamme beschwören"] = {
423048,
},
["Teufelsflammeninfusion"] = {
423049,
},
["Pfad des Blutes"] = {
423054,
},
["[DNT]Barrier Magic Fly Ping"] = {
423056,
},
["[DNT] Area Trigger: Spell Visual"] = {
423057,
423600,
435014,
},
["Heilungsbarriere"] = {
423058,
},
["[DNT] Shaking Pineshrew"] = {
423060,
},
["Pinienmaus schütteln"] = {
423061,
},
["Hammer der Reinheit"] = {
423072,
446587,
458281,
458283,
458284,
},
["Passenger Aura [DNT]"] = {
423065,
425015,
426356,
438990,
440416,
443948,
448077,
453290,
457041,
459832,
460639,
461249,
1255186,
},
["Schimmernder Kristall"] = {
446749,
},
["Macht stehlen"] = {
423077,
},
["Dummy Aura for imbuement [DNT]"] = {
423083,
},
["[DNT] - Area Trigger Spell - Obstacle Effect - Stand"] = {
423090,
},
["Maulwurfziel anvisieren"] = {
423095,
423096,
},
["10.1.5 Secrets - Influencer - Lightning Thief Spawn in"] = {
423098,
},
["Entzündendes Inferno"] = {
423099,
423109,
423627,
423745,
429106,
443812,
},
["Lauffeuerexplosion"] = {
423102,
423104,
423125,
},
["Boshafter Schwung"] = {
423108,
423110,
},
["Kataklysmuskiefer"] = {
423117,
423118,
424156,
424159,
},
["Merithra"] = {
423126,
431679,
},
["[DNT] RP: Cancel Summon"] = {
423137,
423138,
423139,
},
["Regelmäßige Prüfung auf Spielgefährten"] = {
423141,
},
["Phase Change"] = {
423146,
},
["'N verstecken' abbrechen"] = {
423153,
},
["N sperren"] = {
423154,
},
["Sperren"] = {
423155,
423275,
423276,
423289,
423290,
423291,
423292,
423293,
423295,
423296,
},
["Macht umgeleitet"] = {
423156,
423162,
423163,
423165,
},
["Celebrant Reaction - Warning [DNT]"] = {
423167,
},
["Cancel: Sprucecrown Walking Auras [DNT]"] = {
423169,
},
["Wandernde Auren"] = {
423170,
},
["Dieb anlocken"] = {
423171,
},
["Lightning Thief - Area Trigger and Aura"] = {
423172,
},
["Gesammelte Kräuter"] = {
423173,
423182,
423183,
423184,
},
["Ungeschick mit Kugel der Macht"] = {
423180,
},
["Spielgefährtenaura"] = {
423181,
},
["Bittsteller suchen"] = {
423185,
},
["N aufräumen"] = {
423188,
432383,
432384,
},
["O aufräumen"] = {
423189,
432387,
},
["P aufräumen"] = {
423190,
432385,
},
["Leere zerstreut"] = {
423196,
},
["Zerstreuende Leere"] = {
423197,
423221,
423230,
},
["Auto-Adjuster Highlight - 2. Highlighting [DNT]"] = {
423201,
},
["[DNT] Seeker Mode Highlight"] = {
423202,
},
["Gerithus channel - post imbuement [DNT]"] = {
423203,
},
["Cancel Auto-Adjuster Highlight [DNT]"] = {
423204,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Seeker Mode Highlight"] = {
423205,
},
["[DNT] Remove Goggles Highlight"] = {
423206,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Remove Goggles Highlight"] = {
423207,
},
["Gesammeltes Erz"] = {
423209,
},
["O sperren"] = {
423215,
},
["'O verstecken' abbrechen"] = {
423216,
},
["(DNT) Power Orb (generic)"] = {
423219,
},
["P sperren"] = {
423223,
},
["'P verstecken' abbrechen"] = {
423224,
},
["Tiefgrüner Traumbrecher"] = {
423234,
423250,
428764,
428769,
430379,
430381,
430382,
430384,
},
["[DNT] Trigger Every Curse"] = {
423235,
},
["[DNT] Remove Every Curse"] = {
423236,
},
["Observation Mode Highlight [DNT]"] = {
423238,
},
["Cancel Observation Mode Highlight [DNT]"] = {
423239,
},
["Zerschmetterter Panzer"] = {
423246,
},
["[DNT] Cancel All Harmful Auras"] = {
423247,
},
["Massive Kugel der Macht übertragen"] = {
423248,
},
["Massive Kugel der Macht"] = {
423249,
},
["Flammende Verschmelzung"] = {
423270,
},
["Brodelnde Lohe"] = {
423267,
423268,
423269,
423286,
},
["Torch Aura (coming out of combat)"] = {
423271,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny"] = {
423273,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny Area"] = {
423297,
},
["Bärengeistwächter"] = {
423306,
423315,
},
["Legendäre Technik erlernen - Inschriftenkunde"] = {
423313,
},
["Legendäre Formel erlernen - Verzauberkunst"] = {
423314,
},
["Beständige Aura"] = {
423320,
},
["Alchemie von Khaz Algar"] = {
423321,
423322,
},
["10.1.5 Secrets - Influencer -Firework Area Trigger  Bunny - pn"] = {
423325,
},
["The War Within - Skalierungsaura"] = {
423329,
1221149,
},
["Instant Shield [DNT]"] = {
423331,
},
["Schmiedekunst von Khaz Algar"] = {
423332,
423344,
},
["Kochkunst von Khaz Algar"] = {
423333,
423345,
},
["Verzauberkunst von Khaz Algar"] = {
423334,
423346,
},
["Ingenieurskunst von Khaz Algar"] = {
423335,
423347,
},
["Angeln von Khaz Algar"] = {
423336,
423348,
},
["Inschriftenkunde von Khaz Algar"] = {
423338,
423350,
},
["Juwelierskunst von Khaz Algar"] = {
423339,
423351,
},
["Lederverarbeitung von Khaz Algar"] = {
423340,
423352,
},
["Bergbau von Khaz Algar"] = {
423341,
423353,
},
["Kürschnerei von Khaz Algar"] = {
423342,
423354,
},
["Schneiderei von Khaz Algar"] = {
423343,
423355,
},
["Kräuterkunde von Khaz Algar"] = {
423349,
},
["Time-Stuck Cosmetic Effect"] = {
423358,
},
["Klone verschwinden lassen und Unterhaltungen abbrechen"] = {
423372,
428395,
440741,
458805,
467129,
1314579,
},
["Zerstreuungskristall"] = {
423385,
},
["[DNT]Cancel Heal Barrier Aura"] = {
423388,
},
["Ermächtigtes Erzvorkommen überladen"] = {
423394,
},
["Ermächtigtes Kraut überladen"] = {
423395,
},
["[DNT] Area Trigger Warning"] = {
423398,
},
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["Gezeitenlohe"] = {
423407,
423476,
423897,
423898,
423899,
423900,
},
["Umschlag"] = {
423412,
},
["Brennender Wirbelwind"] = {
423417,
423423,
},
["Enigmamentar"] = {
423425,
},
["[DNT] Despawn Player Clones"] = {
423426,
},
["[DNT] Despawn Area Triggers"] = {
423430,
435579,
},
["Chiharmonie"] = {
448392,
448554,
457013,
457110,
},
["Beruhigender Schlummer"] = {
423469,
},
["Brennende Transformation"] = {
429335,
},
["Gerösteter Geißbock"] = {
423483,
},
["Concord Observatory - Attune Scene [DNT]"] = {
423486,
},
["Concord Observatory - Attune Scene COMPLETE [DNT]"] = {
423487,
},
["[DNT] Horseman Skybox"] = {
423493,
},
["Wachsprügel"] = {
423498,
},
["Eadweards Notizen"] = {
423499,
},
["Wildprügel"] = {
423501,
427955,
},
["[DNT] Relic Liftoff"] = {
423502,
},
["Finale Flammen"] = {
423503,
},
["Gepanzerter algarischer Sturmreiter (Schwarz und Rot)"] = {
423504,
},
["[DNT]Vyranoth Ping Cinder Summit"] = {
423505,
},
["Gepanzerter algarischer Sturmreiter (Gold und Blau)"] = {
423506,
},
["Gepanzerter algarischer Sturmreiter (Silber und Gelb)"] = {
423507,
},
["Gepanzerter algarischer Sturmreiter (Bronze und Violett)"] = {
423508,
},
["Ernennung zum Ehrenhistoriker"] = {
423513,
},
["[DNT] Iskaara Tuskar Spirit - Chef Aura"] = {
423515,
},
["Brennende Lunte"] = {
423517,
},
["Große Stummelklaue heben"] = {
423518,
},
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["Elementarermächtigt!"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["Instabiler Sturz"] = {
429907,
443838,
},
["DNT Blob Vehicle - Riding"] = {
423540,
},
["Launische Böe"] = {
423548,
},
["Verlangsamter Sprung im PvP"] = {
423554,
424642,
},
["[DNT]Ping Vyranoth and Protos to Fly Away - Final"] = {
423555,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["Schattenhafter Umhang"] = {
423566,
},
["Blocker Trigger"] = {
423567,
},
["Dämonische Raserei"] = {
423576,
},
["Spuren hinterlassen"] = {
423578,
423581,
},
["[DNT] Abandon Quest: Teleport to Top of Shadow Hold"] = {
423594,
},
["[DNT] Area Trigger: Maiev Point At Me"] = {
423595,
423681,
},
["[DNT] Guardian: Teleport to Demon Creator"] = {
423597,
},
["Lodernde Saat"] = {
423598,
},
["[DNT] Seed of Amirdrassil - Pickup Trigger"] = {
423599,
},
["[DNT] Teleport: Back to Safety"] = {
423603,
423604,
},
["Ende des Durchlaufs"] = {
423609,
},
["Suppe tragen"] = {
423616,
},
["Teufelsblitz beschwören"] = {
423620,
},
["Suppe verteilen"] = {
423622,
424586,
424591,
},
["Leisten-Widget für Drachenreiterenergie"] = {
423624,
},
["[DNT/UNUSED] Kill Credit"] = {
423625,
},
["Summon Firehawk Strafe [DNT]"] = {
423630,
},
["Instabiler Wasserwandelntrank"] = {
472467,
472470,
},
["Festtagspepe"] = {
423638,
423641,
423698,
},
["Cosmetic Aura: Denizens 1 [DNT]"] = {
423644,
},
["Anmutige Arglist"] = {
423647,
},
["Explosiver Ausstieg"] = {
423648,
423650,
423651,
},
["Strahlendes Überbleibsel"] = {
423652,
430843,
431966,
433279,
},
["Smaragdraserei"] = {
423657,
},
["Ping Flamethrower Target [DNT]"] = {
423658,
},
["Große Smaragdraserei"] = {
423659,
},
["Enorme Smaragdraserei"] = {
423660,
},
["Stiller Schleier"] = {
423662,
},
["Zertrümmernder Einschlag"] = {
423663,
},
["Ignore"] = {
423666,
},
["[DNT] Area Trigger: Controller Spell"] = {
423667,
1226223,
1226224,
},
["On Fire [DNT]"] = {
423671,
},
["Minor Finds - Artifact Transformation Controller [DNT]"] = {
423672,
},
["Minor Finds - Kill Credit Controller [DNT]"] = {
423673,
},
["[DNT] Reveal Hr'qoth"] = {
423675,
},
["Leichtfuß"] = {
423683,
474441,
},
["[DNT] Local Event"] = {
423684,
},
["[DNT] AHHHH"] = {
423696,
},
["Traumlast"] = {
423697,
425323,
},
["Blühende Qual"] = {
423699,
},
["Verbesserte Mixtur"] = {
423701,
},
["Light Maintain Aura - Kyron Warstone"] = {
423723,
},
["Light Trigger - Lamplighter"] = {
423724,
},
["Todesqual"] = {
423726,
423760,
1240364,
},
["Segen von Athianne"] = {
423735,
423742,
423744,
},
["Axt schmieden"] = {
423736,
452017,
},
["[DNT]Barrier Primalist Random Fire Missiles"] = {
423740,
},
["Spawn Spell - Artifact Bunny 1[DNT]"] = {
423743,
427027,
427194,
},
["Dornsprecherdolch erschaffen"] = {
423747,
423748,
423749,
},
["Proximity Discovery - Highlight Aura [DNT]"] = {
423750,
},
["[DNT] Discovered 50%"] = {
423752,
},
["Zerstreuungsschlag"] = {
423753,
423768,
},
["[DNT] Discovered 33%"] = {
423756,
},
["Brechende Hiebe"] = {
423766,
},
["Namen überschreiben"] = {
423767,
423769,
423776,
},
["Phase Shift Normal"] = {
423770,
},
["Sterbt endlich"] = {
423777,
},
["Portable Party Platter Desserts (DNT)"] = {
423780,
},
["[DNT] Arena Phase Shift Normal"] = {
423782,
},
["[DNT]Suzska Water Missile to Random Target"] = {
423791,
},
["Tyrs Gunst"] = {
423792,
},
["Ausgang"] = {
423793,
424700,
428108,
459439,
460683,
461052,
469212,
470340,
470341,
1252447,
},
["[DNT]Periodic Trigger - Suzska Water Missiles"] = {
423794,
},
["Feierausstattung"] = {
423797,
},
["[DNT]Buri Wind Missile to Random Target"] = {
423799,
},
["[DNT]Periodic Trigger - Buri Wind Missiles"] = {
423800,
},
["Hirsch beschwören"] = {
423806,
},
["[DNT]Center Visual"] = {
423810,
},
["Netzbruch"] = {
423816,
440399,
440426,
460426,
},
["Cosmetic - WAGuard03 Breakable"] = {
423818,
},
["[DNT] Nightmare"] = {
423823,
},
["[DNT] Nymue RP Approach"] = {
423855,
},
["Jump Dash Keybound Override"] = {
423859,
},
["Wissen der Zeitwege"] = {
1269517,
},
["Meister der Zeitwege"] = {
423861,
471544,
1229050,
1258528,
1269518,
},
["Set Health 80%, No Regen - Self [DNT]"] = {
423866,
},
["Cleanup After Cutscene TTT [DNT]"] = {
423872,
},
["Mal von Q'onzu"] = {
423895,
},
["Ansteckender Wirbel"] = {
423879,
},
["Overload Test Deposit"] = {
423882,
},
["Ihr werdet müde..."] = {
423887,
423889,
431391,
},
["[DNT] Gotcha!"] = {
423892,
423922,
},
["Kleines Licht"] = {
423901,
},
["Großer Sprung (Front, groß)"] = {
423911,
},
["_QID76398 Accept Spell [DNT]"] = {
423913,
},
["Cancel Maintain Summon [DNT]"] = {
423914,
425163,
428801,
444465,
},
["Reißzahn der rasenden Nachtkralle"] = {
423923,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["Wachspfütze"] = {
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["Weberkleber"] = {
423940,
},
["Großer Sprung (Front, groß, Sonstiges)"] = {
423943,
},
["Großer Sprung (Front, groß, Bereich)"] = {
423944,
},
["[DNT] Remove Auras"] = {
423946,
},
["[DNT] Deputize Player - Leatherworking"] = {
423948,
423962,
},
["Feuerwerk reiten"] = {
423949,
423955,
424049,
},
["Großer Sprung (Front, gerade)"] = {
423950,
},
["Großer Sprung (Front, Fehlzündung)"] = {
423952,
},
["[DNT] Deputize Player - Enchanting"] = {
423961,
423977,
},
["Zwielichteinsiedler"] = {
423963,
},
["Kill Credit for Gnarlroot [DNT]"] = {
423964,
},
["Ausgefranstes Traumlaub"] = {
423965,
},
["Cosmetic - Void Lightning"] = {
423968,
423969,
},
["<DNT> Hat"] = {
423970,
423971,
},
["Schattenbund"] = {
424931,
424946,
424947,
},
["Straffe Schattenbindung"] = {
423973,
423974,
},
["Lodernde Schattenflamme"] = {
423975,
},
["Shalasars Notizen teilen"] = {
423976,
},
["Lernkumpel: Leuchtende Ascheflocke"] = {
423978,
},
["Q aufräumen"] = {
423984,
432386,
},
["Q sperren"] = {
423987,
},
["'Q verstecken' abbrechen"] = {
423988,
},
["Menü Episch Q"] = {
423989,
},
["Menü Selten Q"] = {
423990,
},
["Menü Gewöhnlich Q"] = {
423991,
},
["Traumausstoß"] = {
423993,
428480,
},
["[DNT] Infectious Whirl, Other"] = {
423996,
},
["Sporogenese"] = {
424002,
},
["Sporenerschaffung"] = {
424005,
424008,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["In der Nähe eines Rennrings"] = {
424018,
},
["Frostiges Feierbanner"] = {
424023,
},
["Symbiotischer Leuchtsporengriff"] = {
425065,
427446,
},
["[DNT] Sparkle Ring Visual"] = {
424025,
},
["Reittierverwalter"] = {
424026,
},
["Reitflug-Verfolgungsstatus"] = {
424027,
},
["Zeitlose Traumsaat"] = {
424031,
424042,
},
["Kugel der Macht werfen"] = {
424032,
},
["Massive Kugel der Macht werfen"] = {
424033,
},
["<DNT> Health"] = {
424038,
424040,
},
["Hinterlistige Oberhand"] = {
424044,
},
["Feuerstrahlkanalisierung"] = {
424046,
427970,
427988,
},
["[DNT] Poly Lockout"] = {
424048,
},
["Schleier der Schlummereule"] = {
424408,
},
["Hinterlistige Oberhand (Zerhäckseln)"] = {
424066,
},
["Menütutorial"] = {
424068,
424098,
424099,
},
["Flammengezeichnet"] = {
424074,
},
["Hinterlistige Oberhand (Klingenwirbel)"] = {
424080,
},
["Hinterlistige Oberhand (Adrenalinrausch)"] = {
424081,
},
["DNT Mimiron's Booster Part"] = {
424085,
},
["Punkte% Gesundheit"] = {
424088,
},
["DNT Lightning Thief Despawn Visual"] = {
424093,
},
["Gegner finden"] = {
424096,
},
["Befreiung aus der Finsternis"] = {
424100,
},
["10.1.5 Secrets - Toast - Found Clue"] = {
424103,
424232,
},
["Beschleunigte Elanregeneration"] = {
424104,
},
["Location Marker Visibility Aura [DNT]"] = {
424109,
},
["Cancel Location Marker Visibility Aura [DNT]"] = {
424114,
},
["[DNT] Rooted"] = {
424116,
424121,
},
["Keine verbleibenden Gegner"] = {
424117,
},
["Nexus Point - BLUE ARROW and HEXAGON Marker [DNT]"] = {
424119,
},
["Lichtzombie beschwören"] = {
424122,
425021,
},
["Erinnerung an Ursoc"] = {
424123,
424125,
424273,
424475,
},
["WoW Remix: Mists of Pandaria"] = {
424143,
},
["Fyrakkproklamationen"] = {
424150,
},
["Smaragdtrance"] = {
424155,
424402,
},
["Erinnerung an L'ghorek"] = {
424157,
424158,
424231,
},
["Rasante Schläge"] = {
424161,
},
["Eiskalte Wut"] = {
424165,
},
["Minenlore der Irdenen fahren"] = {
424166,
424383,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["Uralter Einschlag"] = {
424176,
},
["Restraining Ancient - Right Hand [DNT]"] = {
424188,
1286051,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 2 [DNT]"] = {
424200,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 2 [DNT]"] = {
424204,
},
["NOODLING NOT FINAL - Summon Monster Bunny 1 [DNT]"] = {
424206,
},
["NOODLING NOT FINAL - Maintain Monster Bunny 1 [DNT]"] = {
424207,
},
["Segen von L'ghorek"] = {
424215,
424216,
},
["Verbrennender Zorn"] = {
424218,
424222,
},
["Kauterisierte Explosion"] = {
424255,
},
["Ensemble: Zeitliche Lasten (B)"] = {
424247,
},
["[DNT] Trigger Despawn - Cultist and Self"] = {
424257,
},
["Shadowflame Corpse Fire [DNT]"] = {
424262,
},
["Restraining Ancient - Left Hand [DNT]"] = {
424263,
1286049,
},
["Restraining Ancient - Chest Back [DNT]"] = {
424264,
1286047,
},
["Restraining Ancient - Chest Front [DNT]"] = {
424265,
1286048,
},
["Restraining Ancient - Breath [DNT]"] = {
424266,
1286046,
},
["Restraining Ancient - Mammoth [DNT]"] = {
424267,
1286045,
},
["[DEBUG] Noxious Blossoms"] = {
424268,
},
["Freier Fall"] = {
424277,
},
["PvP Rune Feather Visual (New)"] = {
424279,
},
["Traumkrallenrettung"] = {
424281,
},
["[DNT] Summon Sabertooth"] = {
424282,
},
["Passive"] = {
424283,
},
["[DNT] Ballista Handles"] = {
424286,
},
["Vorsehung"] = {
424293,
},
["Balliste schieben"] = {
424294,
},
["[DNT] Push the Ballista - +1 Stack"] = {
424295,
},
["[DNT] Push the Ballista - -1 Stack"] = {
424296,
},
["[DNT] Plant Poems - Set 1 - Random"] = {
424300,
},
["[DNT] Client Scene: Dracthyr Reconciliations Capper"] = {
424304,
},
["[DNT] Opening"] = {
424305,
427979,
427982,
},
["[DNT] Ancient Freed"] = {
424306,
},
["Despawn Cleanup [DNT]"] = {
424311,
426907,
},
["Friendly Fire Protection Aura [DNT]"] = {
424312,
},
["Explosive Flamme"] = {
469604,
},
["Schicksalsweber"] = {
424325,
443374,
1219422,
},
["Throw Wax [DNT]"] = {
424330,
},
["Arkane Artillerie"] = {
424624,
},
["Rostige Minenlore"] = {
424333,
424335,
},
["Arkane Batterie"] = {
1218253,
1218256,
},
["Kill Credit for Elderbranch [DNT]"] = {
424337,
},
["Sack mit Krallenleckerlis"] = {
424341,
},
["Kill Credit for Cloudsong [DNT]"] = {
424349,
},
["[DNT] Freeze Thomas Guardian"] = {
424351,
},
["Schreckensfeuerbeschuss"] = {
426108,
},
["[DNT] Clear Warden Aura"] = {
424356,
},
["[DNT] Spawn Area Trigger"] = {
424360,
441639,
456069,
},
["Kill Credit for Shadebough [DNT]"] = {
424365,
},
["BattleRoar>Cower [DNT]"] = {
424374,
},
["Sparring Aura: BattleRoar [DNT]"] = {
424375,
},
["Einfrierender Fluss"] = {
424384,
},
["Unbändige Ordnung"] = {
424388,
},
["Wachsausbruchseruption"] = {
424387,
424389,
424393,
424422,
},
["Shadebough Knockback [DNT]"] = {
424390,
},
["Wandernde Flammen"] = {
424391,
424396,
424398,
424415,
424416,
424418,
430285,
430286,
430287,
471953,
471957,
471992,
},
["[DNT] Conifera's Fishing Pole"] = {
424404,
},
["Unbändige Ordnung(Anderes, Langsam)"] = {
424409,
},
["Unbändige Ordnung(Anderes, Mittel)"] = {
424412,
},
["Unbändige Ordnung(Anderes, Schnell)"] = {
424413,
},
["Unbändige Ordnung(Fangen)"] = {
424417,
},
["Hervorschnellender Schlag"] = {
424423,
424425,
424426,
},
["[DND] Proc Kill response from followers"] = {
424427,
},
["[DNT]Aura for Vyranoth Phasing"] = {
424434,
},
["[DNT]Cancel aura for Vyranoth Phasing"] = {
424435,
},
["[DNT] Aura"] = {
424441,
463190,
463755,
},
["Explosives Artefakt"] = {
424444,
433283,
435478,
},
["[DNT]Suzska Fly to Buri Event Spell"] = {
424452,
},
["Glutsturm"] = {
454744,
},
["Flunkerhorn"] = {
424465,
426751,
426752,
426753,
},
["Bewundererhinterhalt"] = {
424478,
},
["[DNT] Q03 Disconnect Protection - Horseman Returns"] = {
424473,
},
["<DNT> Power Essence"] = {
424488,
424831,
},
["Kill Credit for Air Defense Pylon 1 [DNT]"] = {
424500,
},
["Kill Credit for Air Defense Pylon 2 [DNT]"] = {
424501,
},
["Kill Credit for Air Defense Pylon 3 [DNT]"] = {
424502,
},
["[DNT] Whirlpool"] = {
424503,
},
["[DNT] Water Trail"] = {
424514,
},
["[DNT] Disconnect Test - Conversation"] = {
424515,
},
["Laichbecken"] = {
424522,
424523,
1258343,
1258384,
1258393,
1258396,
},
["Erwachen des Gesandten"] = {
424524,
},
["Rasender Flunker"] = {
424528,
424585,
},
["Hochblumenlieferungen"] = {
424529,
},
["Verhindert statische Aufladung"] = {
424531,
},
["Ungewöhnliche Kräuterlieferungen"] = {
424538,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
},
["Dream Bolt - Impact [DNT]"] = {
424549,
},
["Ausdünstender Antrieb"] = {
424551,
424560,
},
["Gestankgewalt"] = {
424552,
},
["Explosive Eichel"] = {
424565,
425245,
},
["Eichel werfen"] = {
424566,
425246,
},
["Korb mit explosiven Eicheln"] = {
424568,
425247,
},
["Feuriges Wachstum"] = {
426207,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["[DNT] Wall"] = {
424604,
},
["Taivan"] = {
457317,
},
["Blubberblasenblasrohr"] = {
424612,
424636,
},
["Matrix verbinden"] = {
424620,
424623,
},
["Ataanya Welding [DNT]"] = {
424633,
},
["[PH] Torch Area Trigger"] = {
424639,
},
["Spawn Spell - Artifact Bunny 2 [DNT]"] = {
424651,
427199,
},
["[DNT]Akritai Kagan Power Bar Color"] = {
424652,
},
["[DNT]Akritai Kagan Energy"] = {
424653,
},
["[DNT]Amira Devrim Energy"] = {
424656,
},
["[DNT]Tarkan Dogu Energy"] = {
424657,
},
["[DNT]Elina Eser Energy"] = {
424658,
},
["[DNT]Amira Devrim Power Bar Color"] = {
424659,
},
["[DNT]Tarkan Dogu Power Bar Color"] = {
424660,
},
["[DNT]Elina Eser Power Bar Color"] = {
424661,
},
["[DNT] Racing Flourish"] = {
424667,
},
["Held von Lord Andestrasz"] = {
424668,
},
["Champion von Lord Andestrasz"] = {
424669,
},
["[DNT] Tracing Flourish"] = {
424670,
},
["Geplatzte Blase"] = {
424673,
},
["Wilder Überschuss"] = {
424687,
424822,
424835,
},
["Frucht untersuchen"] = {
424691,
424693,
},
["Serevitlieferungen"] = {
424694,
},
["Drakoniumlieferungen"] = {
424695,
},
["Geist besänftigen"] = {
424702,
},
["Boshafte Stiche"] = {
424704,
424710,
},
["Mal von D'ore"] = {
424717,
},
["Skardynbrut"] = {
424723,
424725,
424758,
424866,
448154,
},
["Betäubter Wurzelpfleger"] = {
424729,
},
["Fruchtsaft extrahieren"] = {
424730,
},
["Kohlenpfanne der Auchenai"] = {
424731,
424733,
},
["Balglieferungen"] = {
424736,
},
["[DNT] Summon Daughter BACKUP"] = {
424740,
},
["Schlachtfeldkommandant"] = {
424742,
424840,
},
["Candles Lit [DNT]"] = {
424745,
424747,
},
["Large Candle 1 [DNT]"] = {
424751,
},
["Medium Candle 1 [DNT]"] = {
424753,
},
["Small Candle 1 [DNT]"] = {
424754,
},
["Riddle A Correct [DNT]"] = {
424763,
},
["Riddle A Wrong [DNT]"] = {
424764,
},
["Large Candle 2 [DNT]"] = {
424768,
},
["Large Candle 3 [DNT]"] = {
424769,
},
["Kerzenerhelltes Refugium"] = {
424772,
},
["Medium Candle 2 [DNT]"] = {
424774,
},
["Medium Candle 3 [DNT]"] = {
424776,
},
["Medium Candle 4 [DNT]"] = {
424778,
},
["Small Candle 2 [DNT]"] = {
424780,
},
["Small Candle 3 [DNT]"] = {
424782,
},
["Grant Kill Credit: Riddle (any) [DNT]"] = {
424784,
},
["An Ziel befestigen"] = {
424786,
1252094,
},
["Stachelpflaume"] = {
424792,
},
["Lichtbrechender Strahl"] = {
424795,
452738,
464888,
},
["Angesengte Hirschkuh"] = {
424796,
},
["Instabile Aufblähung"] = {
424801,
},
["Stofflieferungen"] = {
424810,
},
["Wachs tragen"] = {
424814,
},
["Kollision bei hoher Geschwindigkeit"] = {
424815,
424817,
424818,
424821,
},
["Wachs werfen"] = {
424816,
450330,
},
["Nahrungslieferungen"] = {
424823,
},
["Brandfeder"] = {
424826,
},
["Peinigende Erinnerungen"] = {
424833,
},
["Spawn Bosses [DNT]"] = {
424834,
},
["Cosmetic Aura: Dragons 1 [DNT]"] = {
424839,
},
["Haltespulenbindung"] = {
424917,
},
["Kolossale Erhabenheit"] = {
424852,
},
["Hastig gestapelte Vorräte"] = {
424858,
424859,
424860,
424873,
424874,
424875,
424880,
424894,
},
["Riddle B Correct [DNT]"] = {
424861,
},
["Riddle B Wrong [DNT]"] = {
424862,
},
["Minor Finds - Monster Transformation Controller [DNT]"] = {
424865,
},
["Minor Finds - Rock Transformation Controller [DNT]"] = {
424867,
},
["Riddle C Correct [DNT]"] = {
424868,
},
["[DNT] AI Cast Cover"] = {
424869,
424878,
424928,
425761,
},
["Riddle C Wrong [DNT]"] = {
424870,
},
["Luftiges Traumgrün"] = {
424871,
},
["Khaz'goritlieferungen"] = {
424876,
},
["Dreifach gewürzte Schnecke"] = {
424877,
},
["Erdzerschmetterer"] = {
448218,
448220,
},
["Tierhautlieferungen"] = {
424881,
},
["Cart Ride Dummy Aura [DNT]"] = {
424882,
428805,
428806,
428807,
428815,
},
["Rankenspeer"] = {
424890,
424891,
424897,
424944,
424950,
424954,
},
["Spawn Spell - Monster Bunny 1 [DNT]"] = {
424898,
427032,
427205,
},
["Inselfinnenschwertfischlieferung"] = {
424899,
},
["Spawn Spell - Monster Bunny 2 [DNT]"] = {
424900,
427034,
427207,
},
["Strikte Haltespule"] = {
424902,
},
["Instabiler Stachel"] = {
424903,
424908,
424909,
448195,
452161,
},
["Geliebt"] = {
424912,
1236669,
},
["Spawn Spell - Rock Bunny [DNT]"] = {
424914,
427036,
427213,
},
["Riddle D Correct [DNT]"] = {
424915,
},
["Riddle E Correct [DNT]"] = {
424922,
},
["Riddle F Correct [DNT]"] = {
424923,
},
["Riddle G Correct [DNT]"] = {
424926,
},
["Herzhafte Suppe"] = {
424927,
},
["Riddle H Correct [DNT]"] = {
424929,
},
["Cosmetic Aura: FISH [DNT]"] = {
424938,
},
["Obst fallen lassen"] = {
424942,
424943,
},
["Ride Taxi [DNT]"] = {
424952,
426358,
438989,
457039,
457082,
460642,
461247,
},
["Wind der Unweisheit"] = {
424974,
},
["Traumtaktiken"] = {
424975,
},
["Merithras Schutz"] = {
424985,
},
["Umgeben von Flammen"] = {
424986,
},
["Keine"] = {
424987,
},
["[DNT]Mellek Energy"] = {
424995,
},
["[DNT]Mellek Power Bar Color"] = {
424996,
},
["Suche nach Traumsaat einstellen"] = {
425000,
},
["[DNT]Summon Light Zombie Ping"] = {
425019,
},
["Wiederhergestelltes Traumlaub"] = {
425024,
},
["Suche nach Verbündeten"] = {
425036,
},
["Verschlungener Schlag"] = {
425038,
426147,
426154,
},
["faerie knock up [DNT]"] = {
425041,
},
["Velens Zuflucht"] = {
425046,
},
["Schlafliedenthusiast"] = {
425051,
},
["[DNT] Join the Fight!"] = {
425053,
425058,
},
["[DNT] Plant Jokes - Set 2 - Random"] = {
425056,
},
["[DNT] Plant Poems - Set 2 - Random"] = {
425057,
},
["[DNT] Dummy Hit"] = {
425059,
},
["[DNT] 10.2.0 Mount Unlock - All Stages - 120 Hours"] = {
425064,
},
["Wachs herstellen"] = {
425076,
425331,
428231,
443864,
443869,
},
["Wachs"] = {
425084,
},
["Cosmetic Aura: TREE  [DNT]"] = {
425086,
},
["Von Q'onzu getragen"] = {
425087,
},
["Grant Kill Credit: Skip Riddles [DNT]"] = {
425097,
},
["[DNT] Send Event for Vyranoth to Fly"] = {
425104,
425105,
},
["Obstwurf"] = {
425115,
},
["Meine Kerze!"] = {
425116,
438654,
},
["Saatsperrfeuer"] = {
425117,
425118,
},
["Wachsbrut"] = {
425123,
443872,
},
["Kürzlich wiederverwertet"] = {
425128,
},
["Abbild des Eindringlings"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
},
["Test WS Replacement"] = {
425150,
},
["Elektrisierendes Brüllen"] = {
425152,
},
["Maintain Summons [DNT]"] = {
425157,
463219,
},
["Dummy Ping - Done [DNT]"] = {
425159,
},
["Trigger Spell, Controller [DNT]"] = {
425160,
},
["Sky Battle Time [DNT]"] = {
425161,
},
["Dummy Aura, validates client scene [DNT]"] = {
425162,
},
["Ping to cancel summoned dragon mount [DNT]"] = {
425164,
},
["Grant Kill Credit: Q'onzu Rumor [DNT]"] = {
425167,
},
["Abandon Spell - Cancel Aura [DNT]"] = {
425174,
434631,
436283,
436572,
1219042,
1220397,
},
["Eigenteleportation"] = {
425175,
},
["[DNT ]Moonkin Jump Cancel All"] = {
425192,
},
["Der beste Webrahmen"] = {
425196,
},
["Velen Guardian [DNT]"] = {
425199,
425201,
},
["Hatuun Guardian [DNT]"] = {
425202,
425203,
},
["Destroy First Crystal [DNT]"] = {
425208,
},
["Destroy Crystal [DNT]"] = {
425221,
425286,
425287,
425320,
425322,
},
["Cover [DNT]"] = {
425222,
425223,
1229006,
1229009,
1229010,
1229011,
1229012,
1251422,
1295931,
},
["Erweckte Stabilität"] = {
425240,
425244,
426924,
426927,
426928,
},
["Instabiles Feuer"] = {
425241,
},
["Portal zum Smaragdgrünen Traum"] = {
425242,
},
["Schlummereule"] = {
425250,
},
["Fel Effects [DNT]"] = {
425278,
},
["Axt-Messerhaltung"] = {
425282,
},
["Axt-Schwerthaltung"] = {
425283,
},
["Kerze herstellen"] = {
425288,
425289,
},
["Pilzplosion"] = {
425318,
1241213,
},
["Kerzensaft"] = {
425324,
425328,
428230,
443870,
},
["Fyr'alaths Flamme"] = {
428961,
430442,
431300,
431301,
},
["Wurzeln von Amirdrassil"] = {
425346,
432427,
432428,
},
["Traumteam"] = {
425360,
425361,
425362,
425389,
},
["Treant erschaffen"] = {
425369,
},
["[DNT] Sleepy Sheep Kill Credit"] = {
425371,
},
["[DNT] Make player eligible for superbloom"] = {
425375,
},
["[DNT] Rambleshire Conversation Starter"] = {
425377,
},
["[DNT] Overheated"] = {
425378,
427558,
},
["[DNT] Give players stuff for Seed Planting"] = {
425383,
},
["Auslöschender Atemzug"] = {
425459,
},
["Traumdornen"] = {
425402,
},
["Guardian Despawn Ping [DNT]"] = {
425404,
425405,
},
["Wolfsgeistwächter"] = {
425406,
425408,
},
["[DNT] Channel to De-Energize Object"] = {
425409,
},
["[DNT] Teleport to superbloom"] = {
425411,
},
["Harzbeschichtung"] = {
425420,
},
["Panthergeistwächter"] = {
425426,
425427,
},
["Geflügelter Geistwächter"] = {
425432,
425434,
},
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["Lodernde Dornen"] = {
426203,
426206,
},
["Bedürftig"] = {
425471,
},
["Dunkelglut"] = {
425484,
},
["Stark parfümiert"] = {
425488,
},
["[DNT] Reveal Yourself!"] = {
425490,
},
["[DNT] Go away!"] = {
425491,
},
["Höllenbestienschlund"] = {
425492,
},
["Entengestalt"] = {
425493,
},
["In die Ecke gedrängte Aggression"] = {
425495,
425496,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Idle Ping [DNT]"] = {
425511,
},
["Leidenschaft"] = {
425517,
},
["Errettung des Lichts"] = {
425518,
431562,
433674,
433732,
},
["[DNT] Spawn a Smelly"] = {
425523,
},
["Wirbelnder Feuersturm"] = {
425527,
429707,
},
["Traumerschöpfung"] = {
425531,
},
["Melsysras dringende Nachricht"] = {
425532,
},
["Feuriger Biss"] = {
425534,
},
["[DNT] Clean-up"] = {
425535,
},
["Maulwurfraserei"] = {
425536,
},
["Erholung des Winds"] = {
425537,
425663,
},
["Schnelles Kratzen"] = {
425539,
},
["Maintain Aura: Melsysra [DNT]"] = {
425542,
},
["[DNT] Recently Smelled"] = {
425543,
},
["Protective Ward [DNT]"] = {
425545,
},
["Angegriffen"] = {
425546,
},
["[DNT] Spawn first clue"] = {
425558,
},
["[DNT] Spawn second clue"] = {
425559,
},
["[DNT] Spawn third clue"] = {
425560,
},
["Katastrophales Knabbern"] = {
425561,
427929,
},
["[DNT] Ultimate Solve Warning"] = {
425566,
},
["Leuchtbombe"] = {
425592,
},
["Nährende Präsenz"] = {
425707,
425849,
425850,
425851,
},
["[DNT] Summon Ice Patch"] = {
425583,
},
["[DNT] Cosmetic - Runebear Wear Glasses"] = {
425599,
},
["Left Beam [DNT]"] = {
425605,
},
["Cosmetic Aura: STINK [DNT]"] = {
425608,
},
["Cosmetic Aura: STINK 2 [DNT]"] = {
425613,
},
["[DNT] Sansok Greeting - Welcome"] = {
425620,
},
["[DNT] Sansok Greeting - Can you help?"] = {
425622,
},
["[DNT] Sansok Greeting - Thank you"] = {
425623,
},
["[DNT] Summon Spriggan"] = {
425625,
428328,
},
["[DNT] Their Moss Our Gain Kill Credit"] = {
425640,
},
["[DNT] Get Bombs"] = {
425642,
},
["Gefallene Feder"] = {
425655,
427652,
429592,
},
["PvP Rune Stealth Visual (New)"] = {
425661,
},
["PvP Rune Cooldown Visual (New)"] = {
425662,
},
["Totem bereit!"] = {
425665,
},
["Roskas Totem beschwören"] = {
425667,
},
["Right Beam [DNT]"] = {
425670,
},
["Runes [DNT]"] = {
425675,
},
["Scheue Umbraklaue beschwören"] = {
425678,
},
["Scheue Eisenschnabelumbraklaue beschwören"] = {
425679,
},
["Scheue Traumkralle beschwören"] = {
425680,
},
["Scheuen Borstenpetz beschwören"] = {
425682,
},
["Scheuen Dornenhautborstenpetz beschwören"] = {
425683,
},
["Scheuen Traumsäbler beschwören"] = {
425684,
},
["Scheuen Hainhirsch beschwören"] = {
425687,
},
["Scheuen Mondfangtraumsäbler beschwören"] = {
425688,
},
["Scheuen Schnellhufhainhirsch beschwören"] = {
425689,
},
["[DNT] Look Normal"] = {
425696,
},
["Ereignisverfolger"] = {
425700,
465907,
465911,
465912,
465913,
465914,
465915,
465916,
465918,
465919,
465920,
465921,
465922,
465923,
465924,
465925,
465926,
465927,
465928,
465929,
465930,
465931,
465932,
465933,
465934,
465935,
465936,
465937,
},
["Aufsteigende Manie"] = {
425709,
},
["Spawn Crystals [DNT]"] = {
425731,
},
["Sehr müde"] = {
425739,
},
["Schillernde eingelegte Drachenfrucht"] = {
425763,
},
["Cancel Rider Cast [DNT]"] = {
425766,
},
["[DNT] Mass Cancel WAT"] = {
425767,
},
["De-Energize Object Clone Ping [DNT]"] = {
425768,
},
["Gealterte Weisheit"] = {
425770,
},
["[DNT] Caerheart 02 Phasing"] = {
425784,
},
["[DNT] Caerheart 02 Phasing Undo"] = {
425785,
},
["Speichershader"] = {
425788,
},
["Scheues blühendes Stachelfell beschwören"] = {
425792,
},
["Scheuen tiefgrünen Hainwächter beschwören"] = {
425799,
},
["Umhüllendes Inferno"] = {
425822,
},
["[DNT] Caerheart 04 Phasing"] = {
425802,
},
["[DNT] Caerheart 04 Phasing Undo"] = {
425803,
},
["[DNT] Received Tracing Instructions"] = {
425811,
},
["[DNT] Received Racing Instructions"] = {
425812,
},
["Summon Dark Entity [DNT]"] = {
425814,
},
["Flammendes Harz"] = {
425819,
425820,
},
["Dunkelheit naht"] = {
425825,
},
["Zornige Schläge"] = {
425830,
},
["Transmurkifikationsbasis"] = {
425837,
},
["Glühende Essenz"] = {
430170,
},
["Bootsfahrt - Ausblenden"] = {
425840,
425981,
},
["[DND] Magical Murloc Monument"] = {
425843,
},
["Murkmorphiert"] = {
425846,
},
["Wave Phase [DNT]"] = {
425852,
},
["Spawn Wave 1 [DNT]"] = {
425855,
},
["Flag Account Tracking Quest"] = {
425878,
},
["Suchendes Inferno"] = {
425880,
425884,
425885,
426010,
426067,
426074,
426144,
426146,
428892,
},
["Entfachendes Gewächs"] = {
425888,
425889,
425890,
428636,
430020,
},
["Vantusrune: Knorrenwurzel"] = {
425896,
425905,
425917,
425925,
425934,
425943,
},
["Vantusrune: Igira die Grausame"] = {
425897,
425906,
425918,
425926,
425935,
425944,
},
["Vantusrune: Volcoross"] = {
425898,
425907,
425919,
425927,
425936,
425945,
},
["Vantusrune: Rat der Träume"] = {
425899,
425908,
425920,
425928,
425937,
425946,
},
["Vantusrune: Larodar"] = {
425900,
425909,
425921,
425929,
},
["Vantusrune: Tindral Raschweise"] = {
425901,
425912,
425923,
425932,
425941,
425948,
},
["Vantusrune: Glimmeron"] = {
425902,
425911,
425931,
425940,
425950,
425951,
},
["Vantusrune: Fyrakk der Lodernde"] = {
425903,
425913,
425924,
425933,
425942,
425949,
},
["Vantusrune: Nymue"] = {
425904,
425910,
425922,
425930,
},
["Vantusrune: Larodar, Bewahrer der Flamme"] = {
425938,
425947,
},
["Vantusrune: Nymue, Weberin des Kreises"] = {
425939,
},
["[DNT] Reverse cast ring visual"] = {
425952,
},
["Gerettetes Jungtier"] = {
425953,
428261,
},
["Buch der Stärkung"] = {
425968,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["Friedensblumenschlummer"] = {
426001,
},
["Cleansed Dream Spirit"] = {
426009,
},
["Rennzeiten: Ysera-Einladungsturnier"] = {
426026,
},
["Rennzeiten: Qualmende Querele"] = {
426027,
},
["Rennzeiten: Grünliche Gaudi"] = {
426028,
},
["Rennzeiten: Uferumkehr"] = {
426029,
},
["Rennzeiten: Baumkronenbagatelle"] = {
426030,
},
["Rennzeiten: Smaragdspaziergang"] = {
426031,
},
["[DNT] VS Mode Start"] = {
426041,
},
["[DNT] VS Mode Client Scene Aura"] = {
426046,
},
["Validation Aura [DNT]"] = {
426050,
440074,
465043,
1226626,
1231187,
},
["Kill Credit Send [DNT]"] = {
426051,
428132,
428133,
428134,
428135,
429156,
},
["Kill Credit Send Offering Choice [DNT]"] = {
426052,
},
["[DNT] Combat Threat Reset"] = {
426054,
426055,
},
["Nicht sie selbst"] = {
426057,
},
["Velen Beam [DNT]"] = {
426058,
},
["Hatuun Beam [DNT]"] = {
426059,
},
["Sir Waxbeard/Mole Copy Damage Aura [DNT]"] = {
426073,
},
["Aiding the Accord - Superbloom - Quest Complete [DNT]"] = {
426077,
},
["Aiding the Accord - Emerald Bounty - Quest Complete [DNT]"] = {
426078,
},
["[DNT] VS Mode Vehicle Interact"] = {
426081,
},
["[DNT] VS Mode Vehicle Controller Aura"] = {
426089,
},
["[DNT] Sleepy Sheep Renaming"] = {
426095,
},
["[DNT] VS Mode Vehicle Target Channel"] = {
426099,
},
["(DNT) Cargo - Crystal"] = {
426105,
},
["[DNT] Force Face Camera Creature"] = {
426112,
},
["Klinge zurückrufen"] = {
426113,
},
["Verdrehte Klinge"] = {
426253,
},
["Dämonisch Manisch"] = {
426115,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
},
["Druid of the Flame - Flamethrower"] = {
426134,
},
["[DNT] Rambleshire Basilisk Sleep"] = {
426138,
},
["[DNT] Periodic Attack Aura Cone"] = {
426142,
},
["[DNT] Face Dest Top Down"] = {
426151,
},
["Chaotische Explosion"] = {
1223238,
},
["[DNT ]Play Conversation"] = {
426177,
},
["Vorsichtiges Pflücken von Federn"] = {
426183,
},
["Statue Shrine Visual"] = {
426204,
},
["Kürzlich wiederbelebt"] = {
426208,
465627,
},
["Lebensfluss"] = {
426211,
},
["Wolf Treasure Stalker [DNT]"] = {
426216,
},
["[DNT] Abort"] = {
426220,
},
["Velen Stone [DNT]"] = {
426222,
},
["Hatuun Stone [DNT]"] = {
426224,
},
["Romuul Stone [DNT]"] = {
426226,
},
["Ataanya Stone [DNT]"] = {
426227,
},
["Arzaal Stone [DNT]"] = {
426228,
},
["Boros Stone [DNT]"] = {
426229,
},
["Nobundo Stone [DNT]"] = {
426230,
},
["Ishanah Stone [DNT]"] = {
426231,
},
["Naielle Stone [DNT]"] = {
426234,
},
["Akama Stone [DNT]"] = {
426238,
},
["Lodernde Vereinigung"] = {
426242,
426256,
},
["[DNT] Beckon Trigger"] = {
426248,
},
["Stone Credit [DNT]"] = {
426255,
},
["Pyroverprügeln"] = {
426259,
426260,
},
["Unablässige Flamme"] = {
426261,
440625,
},
["Larodars feurige Träumereien"] = {
426262,
},
["Kürzlich gepflückt"] = {
426272,
},
["Einhändiger Schwitzkasten"] = {
426275,
426277,
426278,
426619,
440490,
443781,
448026,
},
["Finale Wunde"] = {
426284,
},
["Flaming Tether [DNT]"] = {
426296,
},
["Strong-arm [DNT]"] = {
426299,
426300,
426635,
},
["Träumende Quintessenz"] = {
426312,
},
["Erholsame Dornenranken"] = {
426321,
},
["Kräftigende Dornenranken"] = {
426322,
},
["Aktive Rune"] = {
426323,
426330,
},
["Party Visible [DNT]"] = {
426333,
},
["Löschen!"] = {
426337,
426342,
},
["[DNT] Gossip Ping"] = {
426340,
},
["Tindrons Vogelvorstellung"] = {
426341,
},
["Kontrollierte Explosion"] = {
426344,
},
["Atticas Höhlenfackel"] = {
426360,
},
["TEST - Totem mit schneller KI-Abklingzeitrate"] = {
426363,
},
["Kalte Dunkelheit"] = {
426365,
},
["[dnt] spawn visuals"] = {
426367,
},
["Schwarzfeuerspalt"] = {
426368,
426369,
426370,
426371,
426374,
},
["Festliche Socken"] = {
426379,
},
["[DNT] Toxic Visual"] = {
426383,
},
["Schützende Wurzeln"] = {
426385,
},
["Versengender Stacheldorn"] = {
427160,
},
["Schlummernder Traum"] = {
426388,
426603,
},
["Gedeihender Traum"] = {
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["Feurige Metamorphose"] = {
426398,
},
["Dornenexplosion"] = {
426405,
},
["Steinsalve"] = {
426417,
},
["[DNT]Empowered Feather Visual"] = {
426413,
432367,
},
["Sootsnout Target [DNT]"] = {
426418,
426419,
},
["Angeben"] = {
426423,
426479,
449231,
},
["In den Traum projizieren"] = {
426425,
426430,
427282,
427284,
429712,
429722,
},
["Traumportal"] = {
426427,
426428,
426529,
426530,
428959,
429343,
429849,
430411,
430412,
},
["Auf brennenden Schwingen"] = {
426432,
426480,
426481,
},
["Tiefgrüne Leine"] = {
426468,
},
["[DNT] Rambleshire Durzan Interaction"] = {
426435,
},
["Koboldleutnant, Schadensverringerung durch Leutnant"] = {
426436,
},
["Cosmetic - Fire (with Sound) - Small"] = {
426437,
},
["Verbesserte Massenbannung"] = {
426438,
},
["[DNT] Conversation Trigger"] = {
428396,
428640,
},
["Q'onzu Cave Name Override [DNT]"] = {
426471,
},
["[DNT] Tracking Quest: Draenei Heritage"] = {
426497,
},
["Knorrige Wurzeln"] = {
426514,
463433,
},
["[DNT] Tracking Quest: Troll Heritage"] = {
426505,
},
["DNT - Valdrakken Accord - Rank 26 - Netherdrake and Whimsydrake Armor Fixup"] = {
426509,
},
["DNT - Loamm Niffen - Rank 19 - Netherdrake and Whimsydrake Helm Fixup"] = {
426510,
},
["[DNT] Beckon Ping"] = {
426518,
},
["Feuergeisttest"] = {
426528,
},
["Feuergespräch"] = {
426531,
426533,
426538,
429067,
429083,
429496,
},
["Peitscher erschaffen"] = {
426532,
},
["[DNT] Show Gossip Ping"] = {
426542,
},
["Teleport to Q'onzu [DNT]"] = {
426546,
},
["[DNT] Music Aura"] = {
426550,
},
["Vernichtende Flamme"] = {
426553,
},
["Warnsignale"] = {
426555,
},
["Gratisprobe!"] = {
426556,
},
["Glutbräumet"] = {
426557,
426558,
},
["Gift>Cheer [DNT]"] = {
426559,
},
["Conversation Aura: Talk/Question/Gift [DNT]"] = {
426560,
},
["Vergängliche Bande"] = {
426563,
},
["Leine finden"] = {
426573,
},
["Geschmolzene Aufladung"] = {
426578,
},
["Betäubendes Geheimnis"] = {
426588,
},
["Schattenkunst"] = {
426594,
},
["[DNT] Heart Fireworks"] = {
426610,
},
["[DNT]Fire Beam Area Trigger Check"] = {
426615,
},
["Kriechersturmangriff"] = {
426618,
428291,
},
["Ersatzholostein"] = {
426621,
426622,
},
["Dankbarkeit des Setzlings"] = {
426631,
},
["Starkarm"] = {
426628,
426632,
},
["[DNT] Face Dest Client Cast Spell Aura"] = {
426634,
},
["Romantischer Ausflug"] = {
426636,
},
["Spannender Ausflug"] = {
426637,
},
["Entspannender Ausflug"] = {
426638,
},
["Qualmender Treantsetzling"] = {
426642,
427177,
},
["Säuresperrfeuer"] = {
432393,
432394,
},
["Ausflug in die Grizzlyhügel"] = {
426654,
},
["Hilfreicher Irrwisch"] = {
426658,
},
["Klingenkiefer"] = {
426659,
426660,
},
["[DNT] Flower Cleanup"] = {
426661,
},
["[DNT] Flower Random Encounters"] = {
426665,
},
["Kältesträhne"] = {
426666,
427272,
},
["[DNT] Summon Norana Morninglight"] = {
426671,
},
["Elektrische Kiefer"] = {
426673,
426675,
},
["Rinde von Amirdrassil"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
},
["Lebendigkeit"] = {
426702,
},
["[DNT] Bee Flower"] = {
426704,
},
["[DNT] Lasher Flower"] = {
426705,
},
["[DNT] Critter Flower"] = {
426706,
},
["Neugieriges Kleintier"] = {
426709,
427314,
},
["Das war keine Blume!"] = {
426711,
},
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["Traumwächteremblem"] = {
427623,
428982,
},
["[DNT] Fiery Ancient Achievement Stalker - Spawn Cosmetics"] = {
426744,
},
["[DNT] Fiery Ancient Achievement Stalker - Area Trigger"] = {
426749,
},
["[DNT] Fiery Ancient Achievement Stalker - On Fire Aura"] = {
426750,
},
["[DNT] Despawn Sprucecrown and Clarelle"] = {
426755,
},
["Dungeonunterstützung"] = {
426756,
},
["Geliehene Kamera"] = {
426769,
},
["Foto schießen"] = {
426772,
1283401,
},
["Naz'jar Tempest Witch Cosmetics"] = {
426774,
},
["Replizierende Sporen"] = {
426809,
},
["Gabe des Urctos"] = {
426810,
432329,
},
["Schattenflammenverderbnis"] = {
426815,
},
["PH.Melee spell"] = {
426818,
},
["Ringelschlangengötze"] = {
427056,
},
["Heilsturzsense"] = {
426838,
426839,
429417,
429419,
432470,
},
["Kalte Fusion"] = {
426846,
},
["Luftschleuse"] = {
426853,
460685,
462053,
1246744,
},
["Ausflug nach Nagrand"] = {
426859,
},
["Void earth elemental Cosmetic"] = {
426862,
},
["Flammenstreuerzersetzung"] = {
426864,
426867,
426870,
},
["Superrausch"] = {
426875,
426876,
},
["Greenstone Stalactite (DNT)"] = {
426877,
},
["Wachsträger"] = {
426879,
426885,
},
["[DNT] Gift Delivery"] = {
426881,
},
["Bonk!"] = {
426883,
432135,
456823,
1233209,
},
["Ausflug nach Feralas"] = {
426886,
},
["Lichtfresser"] = {
426887,
},
["Zerreißender Stoß"] = {
426890,
},
["Hält eine Kerze"] = {
426892,
426896,
},
["Mord"] = {
426895,
},
["[DNT] Clone Despawn"] = {
426903,
427614,
445253,
1237034,
1245147,
1266352,
},
["[DNT] Durzan Stun"] = {
426904,
},
["[DNT] Durzan Fed"] = {
426909,
},
["Brief halten"] = {
426915,
},
["Instabile Luft"] = {
426921,
},
["Buch der Gefallen halten"] = {
426922,
},
["Fischflocken"] = {
426934,
428109,
},
["[DNT] Summon Nae'dra"] = {
426935,
},
["Wachsstück"] = {
426941,
},
["Auffischen"] = {
426948,
},
["Keep Battlefield Active [DNT]"] = {
426949,
},
["Im geheimen Tunnel"] = {
426954,
},
["Transform: Invisible Stalker + ImmunePC/NPC"] = {
426957,
},
["Gedächtnissteine auflösen"] = {
426959,
426960,
431426,
},
["Traumpartikel beschwören"] = {
426961,
},
["Von Feuer verschlungen"] = {
426962,
426963,
429777,
429778,
429779,
429780,
429783,
429784,
},
["Glutfall"] = {
1281526,
},
["Weinfass tragen"] = {
427003,
},
["[DNT] Sword Trigger"] = {
427004,
},
["Welpen führen"] = {
427006,
1283549,
1283550,
1310790,
1310791,
},
["[DNT] Cosmetic - Intermission FX"] = {
427008,
427019,
},
["[DNT] Puppy Trigger"] = {
427009,
},
["[DNT] Rum Trigger"] = {
427013,
},
["Pips Befehl"] = {
427016,
},
["[DNT] Polymorph Bomb Blocker"] = {
427018,
},
["Traumbarriere"] = {
427021,
},
["Spawn Spell - Artifact Bunny 2[DNT]"] = {
427029,
},
["[DNT] Despawn Puppy"] = {
427039,
},
["Roskas Windtotem"] = {
427048,
},
["Yvelyn"] = {
427050,
427051,
427827,
427839,
427845,
},
["Opportunist"] = {
427055,
436462,
444774,
456120,
},
["[DNT] Ping Current Target"] = {
427060,
},
["Ankh der Reinkarnation"] = {
427071,
},
["[DNT]Dream Ephemera Infusion Kill Credit"] = {
427077,
},
["Knisternder Quarz"] = {
427079,
},
["[DNT]Player Lost Dream Infusion"] = {
427083,
},
["[DNT] Fungarian Mind Rot"] = {
427085,
},
["Blue Bandana [DNT]"] = {
427105,
},
["Red Bandana [DNT]"] = {
427107,
},
["Purple Bandana [DNT]"] = {
427108,
},
["Seltene Edelsteinlieferungen"] = {
427109,
},
["Diamantlieferungen"] = {
427111,
},
["Orange Bandana [DNT]"] = {
427115,
},
["[DNT] Nymue Energy Controller"] = {
427122,
},
["Xena, der wunderliche Schnurrwels"] = {
427126,
},
["Verbindung wird hergestellt..."] = {
427132,
427133,
430366,
},
["Eingestimmter Angler"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["Die Finsternis"] = {
427155,
427156,
473435,
},
["Gestaltwandel: Säbelzahn"] = {
427159,
},
["Essenzspleißung"] = {
427206,
},
["Gestaltwandel: Ohuna"] = {
427162,
},
["Licht kanalisieren"] = {
427167,
1243706,
1243714,
1243718,
1243724,
1243735,
1252160,
},
["Gestaltwandel: Schnapper"] = {
427169,
},
["L1 Credit [DNT]"] = {
427171,
},
["Fungusinfiziert"] = {
427172,
442197,
454199,
},
["Wilde Experimente"] = {
427174,
},
["Crystal Beams [DNT]"] = {
427178,
},
["Rush'kah mit Mojo anreichern"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["Windende Eruption"] = {
427201,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["Kräftige Winde"] = {
427202,
},
["Energie auf 50% setzen"] = {
427210,
},
["Gebräue neutralisieren"] = {
427214,
},
["Traumfesseln"] = {
427215,
},
["Roskas Erdtotem"] = {
427229,
},
["[DNT] Seeking Inferno"] = {
427233,
},
["Cosmetic - Run, 500%"] = {
427236,
},
["10.2 Dream Wardens Alt Rep Buff Quick Change [DNT]"] = {
427237,
427240,
},
["Tod durch Ertrinken (dann Erfrieren) ersetzen"] = {
427239,
},
["[DNT] Intermission Teleport"] = {
427243,
427244,
},
["Inhalt des Essenswagens"] = {
427248,
430343,
},
["Commune Visual [DNT]"] = {
427249,
},
["[DNT] Durzan Go Away"] = {
427250,
},
["[DNT] Despawn Self"] = {
427251,
1223937,
},
["[DNT] Failure Teleport"] = {
427253,
},
["Arena"] = {
427256,
},
["[DNT] Intermission Precast Periodic"] = {
427261,
},
["Zwillingsflamme"] = {
427271,
427276,
1265979,
},
["[DNT] Durzan Guardian"] = {
427281,
},
["[DNT] Durzan Guardian Aura"] = {
427291,
},
["[DNT] Spellvis for Garden Shears"] = {
427295,
},
["Heilelixier"] = {
427296,
467281,
},
["Flammenwoge"] = {
427544,
427547,
},
["[DNT] Platform Area Trigger Creation"] = {
427301,
434637,
434638,
},
["Sprigganvision"] = {
427303,
},
["[DNT] Conversation Visible"] = {
427320,
},
["Aufgeladenes Bombardement"] = {
427325,
},
["Jäger der Gilgoblins"] = {
427326,
},
["Ein Pilz will's"] = {
427328,
},
["Blitz zähmen"] = {
427337,
1257319,
},
["Spirit Return [DNT]"] = {
427340,
430941,
},
["Projizierter Traum"] = {
427349,
},
["Ignorieren"] = {
427355,
436736,
442611,
465239,
},
["Für ein Bild posieren"] = {
427375,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["Vielplatzpilz"] = {
427381,
},
["Nicht lächeln"] = {
427385,
},
["Seiten"] = {
427387,
},
["[DNT] Spellvis for Drakonid Cup"] = {
427388,
},
["[DNT] Spellvis for Drakonid Jar 01"] = {
427389,
},
["[DNT] Spellvis for Drakonid Bowl 01"] = {
427390,
},
["[DNT] Spellvis for Drafting Compass 01"] = {
427391,
},
["[DNT] Spellvis for Drakonid Fork"] = {
427392,
},
["[DNT] Spellvis for Drakonid Goblet 01"] = {
427393,
},
["Spawn Spell - Repeatable - Artifact Bunny 1[DNT]"] = {
427394,
427481,
427501,
},
["Spawn Spell - Repeatable - Artifact Bunny 2 [DNT]"] = {
427395,
427502,
},
["Spawn Spell - Repeatable - Monster Bunny 2 [DNT]"] = {
427398,
427488,
427504,
},
["Spawn Spell - Repeatable - Monster Bunny 1 [DNT]"] = {
427399,
427486,
},
["Spawn Spell - Repeatable - Rock Bunny [DNT]"] = {
427400,
427489,
427505,
},
["[DNT] Sunny Skies"] = {
427401,
},
["Knisterndes Zerschmettern"] = {
427402,
},
["[DNT] Respect"] = {
427405,
},
["[DNT] Fight Aura"] = {
427408,
},
["[DNT] Vernon Kill Credit"] = {
427409,
},
["[DNT] Has Sword"] = {
427410,
},
["[DNT] Flower Gift Kill Credit"] = {
427412,
},
["Leidenschaftliche Konkurrenz"] = {
427413,
},
["Auslöschende Winde"] = {
427415,
427416,
428997,
},
["[DNT] Dump Gifts"] = {
427418,
},
["Futterjagd"] = {
427428,
427454,
427457,
},
["Memory Credit [DNT]"] = {
427436,
},
["Major Finds - Artifact Transformation Controller [DNT]"] = {
427438,
},
["Spawn Spell - Repeatable - Unique Find Bunny [DNT]"] = {
427440,
427499,
428184,
},
["Major Finds - Kill Credit Controller [DNT]"] = {
427443,
},
["Führung des Lichts"] = {
427445,
},
["Geronnener Schlamm"] = {
427451,
427452,
427674,
},
["Spawn Spell - Repeatable - Artifact Bunny 2[DNT]"] = {
427485,
},
["[DNT] Fury"] = {
427492,
},
["[DNT] Making Flower Crown"] = {
427493,
},
["Spawn Spell - Repeatable -  Monster Bunny 1 [DNT]"] = {
427503,
},
["Giftiger Ansturm"] = {
427510,
427511,
428477,
428478,
449545,
449546,
},
["[DNT] Conversation Debug"] = {
427520,
},
["Selbstliebe"] = {
427521,
},
["[DNT] Challenge to Duel"] = {
427523,
430121,
},
["[DNT] Matley Kill Credit"] = {
427524,
},
["[DNT] Choice: Challenge"] = {
427532,
},
["[DNT] Choice: Treats"] = {
427533,
},
["[DNT] Choice: Rest"] = {
427534,
},
["[DNT] Spellvis for Duck Carving 01"] = {
427537,
},
["[DNT] Spellvis for Magnifying Glass 01"] = {
427540,
},
["Loaschatten"] = {
427548,
},
["[DNT] Check Self Care Credit"] = {
427550,
},
["[DNT]Area Aura"] = {
427551,
},
["Schwere Landung"] = {
427554,
1313317,
1313319,
},
["[DNT] Sparkles"] = {
427561,
430983,
},
["Ausflug an den See"] = {
427568,
},
["Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
427570,
448288,
},
["Ritual starten"] = {
427572,
},
["Prüfungsritual der Loa"] = {
427573,
},
["Ritual Done [DNT]"] = {
427575,
},
["[DNT] Training Dummy Credit Aura"] = {
427582,
},
["Unerschütterlicher Zorn"] = {
427591,
},
["Hervorbrechender Schutt"] = {
427588,
427593,
427594,
427595,
},
["WAShovelLoop Channel"] = {
427598,
},
["Mount Mana Ray [DNT]"] = {
427600,
},
["Traumteam versammeln"] = {
427604,
427605,
427606,
427607,
},
["Faction Override [DNT]"] = {
427608,
},
["Phiole gefüllt"] = {
427610,
427615,
427617,
427618,
427619,
427620,
},
["Roskas Feuertotem"] = {
427613,
428523,
428541,
},
["[DNT] Flower Crown"] = {
427624,
},
["Schreckliches Zerfetzen"] = {
427635,
446779,
},
["Taxi Follower [DNT]"] = {
427636,
},
["Gorillamuckis"] = {
427638,
427666,
},
["Trägheit"] = {
427640,
427641,
1215159,
},
["Urzeitlicher Schlag"] = {
427656,
427657,
427658,
427659,
427660,
},
["Wegtreten"] = {
427667,
427669,
427671,
466665,
1214096,
1214120,
1214122,
1218370,
1293466,
1293469,
},
["[DNT] Durzan Stun Aura"] = {
427673,
},
["[DNT] Relaxation Zone"] = {
427675,
},
["[DNT] Cancel Relax"] = {
427677,
},
["[DNT] Relax Kill Credit"] = {
427680,
428423,
},
["Superbloom: Flag Fruit Quests [DNT]"] = {
427685,
},
["[DNT] Generate Steamy Romance Novel"] = {
427689,
},
["[DNT] Generate Lore Book"] = {
427691,
},
["[DNT] Portal Aura"] = {
427695,
},
["Spawn Spell - Tutorial - Artifact Bunny 1[DNT]"] = {
427698,
},
["[DNT] Thunderstorm"] = {
427699,
},
["Ich habe Blumen gefangen!"] = {
427701,
},
["Speiender Geysir"] = {
427702,
466823,
},
["Spawn Spell - Tutorial - Monster Bunny [DNT]"] = {
427704,
},
["Health Drain (DNT)"] = {
427705,
1217575,
},
["Loaned Dragonriding Mount [DNT]"] = {
427716,
428350,
428352,
428353,
428354,
428355,
428365,
428440,
},
["[DNT] Aggro Spriggans"] = {
427720,
},
["Spawn Spell - Tutorial - Rock Bunny [DNT]"] = {
427723,
},
["Start Convo [DNT]"] = {
427730,
428560,
428701,
436862,
436917,
436920,
},
["Fallenlassen-Ziel"] = {
427732,
},
["Fel Visual [DNT]"] = {
427734,
1253165,
},
["Distance Tracker [DNT]"] = {
427749,
435344,
435426,
435427,
438612,
1215177,
},
["Woge des Winters"] = {
427761,
427763,
},
["Ein Feuer im Inneren"] = {
427775,
427918,
1224451,
},
["Paradetanz"] = {
427776,
427901,
},
["[DNT] Heart Visuals"] = {
427778,
428645,
},
["Shoot Fire at Air Target [DNT]"] = {
427786,
},
["[DNT] Casting Rebirth"] = {
427787,
},
["[DNT] Donate 1"] = {
427788,
},
["[DNT] Donate 2"] = {
427789,
},
["[DNT] Donate 3"] = {
427790,
},
["[DNT] Donate 4"] = {
427791,
},
["Chaossprint"] = {
427793,
428160,
428393,
},
["Der Tod kann warten"] = {
427794,
},
["Zorn des Traums"] = {
427795,
},
["Unvorstellbar seltene Eberleber von makelloser Perfektion"] = {
427797,
427801,
},
["[DNT] Ringing Bell"] = {
427799,
},
["[DNT] Group Cheer"] = {
427806,
},
["[DNT] Defeated RP VO"] = {
427809,
},
["[DNT] Smolderon + Fyrakk Defeated RP Conversation"] = {
427811,
},
["[DNT] Donate 4 - Tracker"] = {
427814,
},
["[DNT] Donate 3 - Tracker"] = {
427815,
},
["[DNT] Donate 2 - Tracker"] = {
427816,
},
["[DNT] World State Script"] = {
427818,
},
["[DNT] Create Item - Generic"] = {
427819,
},
["[DNT] Visible Aura"] = {
427820,
},
["Flammende Verkleidung"] = {
427821,
},
["[DNT] Spellvis for Painter's Palette 01"] = {
427822,
},
["Entropische Abrechnung"] = {
427823,
427828,
427852,
},
["Sargeritsplitter"] = {
427824,
},
["[DNT] Smell Visual"] = {
427829,
},
["[DNT] Send O.D.I.E."] = {
427830,
},
["Crystal Ping [DNT]"] = {
427831,
427832,
427833,
427834,
427835,
},
["Immunitätsermächtigung"] = {
427836,
},
["Zahnradbumerang"] = {
427841,
427864,
427889,
},
["[DNT] Reset Kill Count"] = {
427838,
},
["Reaktive Sporen"] = {
427842,
},
["[DNT] Boar Liver Scenario Marker"] = {
427843,
},
["[DNT] Reveal Clues"] = {
427847,
},
["[DNT] Technoscrying - WQ"] = {
427850,
},
["Crystal Visible [DNT]"] = {
427855,
},
["Ungezügelte Leere"] = {
427865,
},
["Entblößte Leere"] = {
427872,
},
["[DNT] Stitches Scenario Marker"] = {
427874,
},
["Crystal Credit [DNT]"] = {
427881,
},
["Schmiede anfachen"] = {
427894,
},
["Glutblitzsturm"] = {
427920,
427921,
439640,
},
["[DNT] Pumpkin Scenario Marker"] = {
427923,
},
["Kopien von Pip"] = {
427925,
427926,
427927,
},
["Crystal Location [DNT]"] = {
427935,
},
["Item 1 - Apply/Maintain Aura"] = {
427936,
},
["10.2.5 AA Dowsing - Item 1 - 2. Summon"] = {
427937,
},
["Item 2 - Apply/Maintain Aura"] = {
427941,
},
["10.2.5 AA Dowsing - Item 2 - 2. Summon"] = {
427942,
},
["Item 3 - Apply/Maintain Aura"] = {
427943,
},
["10.2.5 AA Dowsing - Item 3 - 2. Summon"] = {
427944,
},
["Erstes Licht"] = {
427946,
},
["Luzides Miasma"] = {
427949,
},
["Current Target RP Point [DNT]"] = {
427953,
},
["[DNT] Aura - Disable Autoattack"] = {
427959,
},
["[DNT] Prototype - Attack 01"] = {
427961,
},
["Reveal Felspreaders [DNT]"] = {
427965,
},
["Detektivarbeit mit Schnappbolz"] = {
427966,
427967,
430204,
430205,
},
["Flunkerer beschwören"] = {
427972,
427973,
},
["Infusion Unlock Tracking Quest [DNT]"] = {
427978,
},
["[DNT] Hogger Scenario Marker"] = {
427981,
},
["[DNT] Prototype - Attack Generic"] = {
427990,
},
["Wachpostenleuchtfeuer"] = {
433949,
},
["Zischende Flunkerer"] = {
427995,
},
["Kiefer"] = {
427996,
},
["[DNT] Hakkar Scenario Marker"] = {
427997,
},
["[DNT] Prototype - Attack 02"] = {
427998,
},
["Brunnen"] = {
428001,
},
["Halle des Erwachens betreten"] = {
428002,
459284,
},
["Romuul rufen"] = {
428007,
428008,
431236,
},
["Flunkermarsch"] = {
428015,
428016,
},
["Halle des Erwachens verlassen"] = {
428017,
},
["Wut des Traums"] = {
428055,
},
["Please Clap [DNT]"] = {
428040,
},
["Generator Teleports [DNT]"] = {
428044,
},
["Flunkerchampion"] = {
428049,
},
["Überwältigendes Brüllen"] = {
428066,
},
["Leerenfeuertodesrad"] = {
1231057,
},
["Erscheinen/Verschwinden"] = {
428070,
},
["Gewitterschläge"] = {
428071,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["Gletscherfusion"] = {
428083,
},
["[DNT] Southshore vs Tarren Mill Scenario Marker"] = {
428085,
},
["Murlocsprungangriff"] = {
428087,
428107,
},
["Heritage Troll 1st Pass Info Dump [DNT]"] = {
428091,
428093,
},
["Traumwappen des Welpen"] = {
428095,
},
["[DNT] Fish 1 Ridden"] = {
428098,
},
["[DNT] Guardian: Scenario Summon"] = {
428099,
},
["Ziehen..."] = {
428101,
428123,
},
["[DNT] Fish 2 Ridden"] = {
428104,
},
["[DNT] Fish 3 Ridden"] = {
428105,
},
["[DNT] Fish 4 Ridden"] = {
428106,
},
["Nae'draleckerli"] = {
428110,
},
["Wasserpfütze"] = {
428114,
},
["Self - Reward World Text [DNT] + Cooldown"] = {
428115,
},
["Unbegrenzter Wachs"] = {
428117,
},
["[DNT] Prototype - Minus Attack"] = {
428118,
},
["Lavakanone"] = {
449167,
},
["Glorreiche Ehrenmedaille"] = {
428121,
432165,
},
["Feenlinse"] = {
428124,
},
["[DNT] Spellvis for Dragon Sign Placard 01"] = {
428129,
},
["[DNT] Prototype - Attack 03"] = {
428136,
},
["Raumkompression"] = {
428207,
},
["[DNT] Summon Faerie Dragon"] = {
428141,
},
["[DNT]Dragon Green Cast Hand Low"] = {
428145,
},
["Kollision bei niedriger Geschwindigkeit"] = {
428147,
428152,
428156,
428157,
428159,
428163,
},
["Aufrührende Rune der Schattenbindung"] = {
428153,
},
["[DNT] Test Conversation"] = {
434615,
434617,
434618,
434619,
434620,
434621,
434623,
434813,
434815,
434816,
434817,
434818,
434819,
434821,
434822,
463983,
464222,
},
["[DNT] Prototype - Enemy Spell 01"] = {
428158,
},
["[DNT] Cinder Q'onzu Transformation"] = {
428162,
},
["[DNT] Guardian: Dagran Thaurissan II"] = {
428164,
428165,
},
["[DNT] Guardian: Magni Bronzebeard"] = {
428166,
428167,
},
["[DNT] Scalding Mornbrew Scenario Marker"] = {
428176,
},
["Wachsender Befall"] = {
428177,
},
["Instabile Affinität"] = {
428179,
},
["Kochend heißes Morgengebräu"] = {
428180,
429916,
455019,
},
["Omnisturm"] = {
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["Spinnenausbruch"] = {
428186,
},
["Auflösungssand"] = {
428188,
428191,
436523,
436524,
1232807,
1232808,
},
["Mueh'zalas Symbol"] = {
428189,
},
["Mueh'zala's Icon [Remove] [DNT]"] = {
428192,
},
["[DNT] Q'onzu Revert Transformation"] = {
428193,
},
["Zügel von Anu'relos, Wegweisung der Flamme"] = {
428195,
},
["Kochend heißes Wurfgebräu"] = {
428196,
},
["Verschrottungslied"] = {
428202,
428204,
428212,
428213,
428242,
428670,
430016,
430017,
},
["Arachnide Auslöschung"] = {
428203,
},
["Sporenabbild"] = {
428205,
428206,
},
["[DNT] Reset"] = {
428210,
460431,
461729,
463600,
1266955,
},
["[DNT] Durzan Go Away Test"] = {
428211,
},
["[DNT] Prototype - Ability 2"] = {
428214,
428250,
},
["Lilian folgt"] = {
428216,
},
["[DNT] Summon Daughter Validate"] = {
428220,
},
["Kerzenrefugium"] = {
428225,
},
["Narben des Leids"] = {
428232,
},
["Abluftschächte"] = {
428239,
429467,
445541,
471583,
},
["Dämonenbalg"] = {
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
["Arsenal: Stachelhammer des Drachenverwüsters"] = {
428259,
},
["Hinterlistige Taktricks"] = {
428268,
429138,
442334,
},
["Gewobene Resonanz"] = {
428273,
},
["Samenpflanzen mit abnehmender Wirkung zurücksetzen"] = {
428280,
},
["Skardyn beschwören"] = {
428281,
453049,
},
["Selbst - Samenpflanzen mit abnehmender Wirkung zurücksetzen"] = {
428282,
},
["Tutorial - Started Q02 [DNT]"] = {
428284,
},
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
},
["Aufbau optimieren"] = {
428292,
},
["Dreizackwirbel"] = {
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
["Lepragnome beschwören"] = {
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
["Tintenboss beschwören"] = {
428346,
428347,
428348,
428349,
428356,
428357,
428590,
},
["Teuflische Herbeirufung"] = {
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
["Fokussierter Sturm"] = {
428375,
},
["Wegtreten!"] = {
428378,
428386,
428418,
430631,
430632,
443826,
454564,
460648,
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
["Prepare to Trigger FBB [DNT]"] = {
428390,
},
["Generic - Cannot Follow Player"] = {
428391,
},
["Boshafte Rekonstitution"] = {
428394,
},
["Tintensalve"] = {
428399,
428401,
428406,
428407,
},
["Channel: Ancient Channel Green Magic [DNT]"] = {
428408,
},
["Schatz beschwören"] = {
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
["Zeit zum Zuschlagen!"] = {
428412,
},
["Zischkick"] = {
428413,
428414,
},
["Vision der Auchenai"] = {
428417,
430922,
},
["[DNT] Research - Site 02 - Aura"] = {
428419,
},
["Fisch verliebt"] = {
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
["Luzide Verwundbarkeit"] = {
428479,
},
["Euphorisierende Hinrichtung"] = {
428486,
428487,
428488,
},
["Chaotischer Gemütszustand"] = {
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
["Loderndes Crescendo"] = {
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
["Diabolisches Ritual"] = {
428514,
},
["Gespaltene Seelen"] = {
428517,
},
["Geheimnisse des Zirkels"] = {
428518,
},
["Shadow Aura (DNT)"] = {
428529,
},
["Cleanup After Cutscene TPT [DNT]"] = {
428534,
},
["Kampfprüfer"] = {
428539,
437423,
1249144,
},
["Harmonisieren"] = {
456491,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
},
["Bebensinn"] = {
428546,
428551,
429264,
429276,
431696,
},
["Schrottwürfel"] = {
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
["Erleuchtete Zeichen"] = {
428557,
428595,
},
["Tiki Mask Visual"] = {
428559,
},
["Festmahl starten"] = {
428562,
},
["Jagd starten"] = {
428573,
},
["Belagerung starten"] = {
428574,
},
["Wöchentliche Quest starten"] = {
428575,
},
["Gewölbe starten"] = {
428576,
},
["Forscher starten"] = {
428578,
},
["Schnüffelsuchen starten"] = {
428579,
},
["Durchdringung starten"] = {
428580,
},
["Zeitriss starten"] = {
428581,
},
["Traumsprung starten"] = {
428582,
},
["Superblüte starten"] = {
428583,
},
["Smaragdfülle starten"] = {
428584,
},
["[DNT] Green Hills Scenario Marker"] = {
428585,
},
["Fel Spreader Decal [DNT]"] = {
428586,
},
["Echo von Nihilam"] = {
428587,
},
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["Attack2H>CombatWound - interruptable"] = {
428593,
},
["Flut des Unrats"] = {
428594,
428617,
428619,
428632,
},
["Startbehelf"] = {
428599,
},
["Der Weg der Gleve"] = {
428607,
428608,
},
["[DNT] Hold Camera"] = {
428614,
471546,
},
["Eindringender Bewuchsstrahl"] = {
428624,
},
["Stormrider Ping <DNT>"] = {
428630,
},
["[DNT] Giant Robo Rust"] = {
428635,
},
["Rush'kah tragen"] = {
428638,
448177,
},
["Getröstet"] = {
428643,
},
["Hallen des Erwachens verlassen"] = {
428649,
},
["Schokorausch"] = {
428653,
},
["Cancel All Holding Ingredient Auras [DNT]"] = {
428662,
},
["[DNT]Cosmetic Salute"] = {
428664,
},
["Läuternder Flux"] = {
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
["Luftblase"] = {
430239,
465541,
1306514,
1306516,
},
["Ruf der Maschine"] = {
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
["Unkrautring"] = {
428725,
},
["Objective 2- Step 3 Event [DNT]"] = {
428727,
},
["Unkrautringangreifer-Ping"] = {
428729,
},
["Harmonie des Hains"] = {
428731,
428735,
428737,
},
["Ensemble: Erbe der Draenei"] = {
1270287,
},
["Ensemble: Zusätzliche Marken von Telhamat"] = {
428742,
},
["Ensemble: Zusätzliche Marken des verlorenen Embaari"] = {
428744,
},
["Ensemble: Beständigkeit des Tempels von Telhamat"] = {
428745,
},
["Flammenabkömmling"] = {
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
["Reittierblockade"] = {
428760,
},
["Federbombe"] = {
428766,
},
["\"Unterstützt das Abkommen\" akzeptiert"] = {
428772,
},
["Uninteractible Dummy Spell"] = {
428777,
428778,
},
["Geretteter Welpe"] = {
428781,
},
["Archäologiebedarf"] = {
428790,
},
["Cancel Carrying Supplies [DNT]"] = {
428798,
},
["[DNT]Forge Cosmetic Missile"] = {
428800,
},
["Keine Zeit zu verlieren"] = {
440681,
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
["Tanzende Traumkrallen"] = {
428814,
428883,
},
["Generic Hint"] = {
428821,
},
["Tiefgrüne Eruption"] = {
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
["Lüftung aktivieren"] = {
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
["Splittersturm"] = {
428884,
443783,
},
["Artefaktzustellung für Zenata!"] = {
428891,
},
["Steinbrecherschlag"] = {
428894,
},
["Aschene Verwüstung"] = {
428896,
},
["Forsaken Attack [DNT]"] = {
428897,
},
["Sprießender Traumfund"] = {
428903,
},
["Knospender Traumfund"] = {
428905,
},
["Blühender Traumfund"] = {
428906,
},
["Eingetauschte Seite"] = {
428910,
},
["Seelengeätzte Kreise"] = {
428911,
},
["[DNT] Apply Costume"] = {
428923,
471666,
},
["Umklammernde Tentakel"] = {
428926,
428939,
428942,
},
["Sammelauktion"] = {
428928,
428978,
428981,
},
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["Defektes Sicherheitsseil"] = {
428947,
},
["Prächtiges Erblühen"] = {
428948,
428949,
},
["Zenata Delivery Conversationn [DNT]"] = {
428950,
},
["Waxbeard Kill Taunt [DNT]"] = {
428953,
},
["Dunkelflammenschemen"] = {
428954,
430441,
},
["[DNT] Sprucecrown Beam"] = {
428955,
},
["Geschmolzener Handschuh"] = {
428962,
428963,
},
["Schattenhandschuh"] = {
428965,
428966,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 0.75, Up 0.2) - Pets"] = {
428975,
},
["[DNT] Force Walk"] = {
428976,
},
["Boshaftes Dickicht"] = {
428987,
428992,
},
["Elemental Death [DNT]"] = {
428990,
},
["Seite erbeuten"] = {
429004,
},
["Präsenz der Veränderung"] = {
429015,
},
["Kerzendispersion"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
},
["Portal zum Zentrallager"] = {
429034,
},
["Sturmhageltotem"] = {
429036,
429037,
},
["Stun Visuals - Cloudsong [DNT]"] = {
429042,
},
["Tapferes Entchen"] = {
429053,
},
["Wildes Entchen"] = {
429055,
},
["Endmilbe"] = {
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
["Konzentriertes Blattwerk"] = {
429062,
},
["Leyhirsch"] = {
429064,
},
["Frustration abbauen"] = {
429066,
},
["Fol'yajunges"] = {
429068,
},
["Nektarknabberer"] = {
429070,
},
["Geschmolzene Steinbarriere"] = {
429071,
},
["Annihilans Gebrüll"] = {
429072,
},
["Scharlachschnecke"] = {
429073,
},
["Flickpanzer"] = {
429074,
},
["[DNT] Threat Assignment"] = {
429076,
},
["Stun Visuals - Gnarlroot [DNT]"] = {
429080,
},
["Aura von Mueh'zala"] = {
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
["Hauptzonen-Szenariosteuerung"] = {
429102,
445299,
450755,
},
["Hauptzonen-Szenario, Vorstoßen"] = {
429104,
445296,
450753,
},
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["Hauptzonen-Szenario, Abschaltung"] = {
429112,
445298,
450751,
},
["Höllische Lebenskraft"] = {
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
["Höllisches Bollwerk"] = {
429130,
},
["Konzentriertes weises Pergament"] = {
429239,
},
["Glyphe des Lunarchamäleons"] = {
429140,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["Wyrmzungenhändler beschwören"] = {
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
["Romantischer Sonnenuntergang"] = {
429190,
},
["Romantischen Sonnenuntergang aufrechterhalten"] = {
429191,
},
["Glühwürmchen um Mitternacht"] = {
429192,
},
["[DNT] Ram Brother Butting"] = {
429193,
},
["Glühwürmchen um Mitternacht aufrechterhalten"] = {
429194,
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
["Champion der Gleve"] = {
429211,
},
["[DNT] Sound Smoketest Beam"] = {
429220,
},
["Schild des Tüftlermeisters"] = {
429231,
429232,
},
["Unbändige Ordnung(Anderes, Selbst)"] = {
429235,
},
["Urgenese"] = {
429246,
},
["Found Special Rock [DNT]"] = {
429253,
},
["Wasserwünschelrutengehen"] = {
429648,
429649,
429650,
},
["[DNT] Local Stories Quest Unlock"] = {
429258,
},
["Wasseranreicherung"] = {
429262,
},
["Hilfeeeee!!!"] = {
429266,
},
["Xeri'tacs Verteidigung"] = {
429268,
429594,
429595,
},
["[DNT] Portal Active"] = {
429269,
},
["Uralter Rückstrom"] = {
429272,
},
["Portal nach Vashj'ir"] = {
429274,
},
["Gemetzelt"] = {
429277,
},
["Dichter Boden"] = {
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
["Artefaktzustellung für Roska!"] = {
429291,
},
["Artefaktzustellung für Nirobin!"] = {
429293,
},
["Nirobin Delivery Conversation [DNT]"] = {
429294,
},
["Mut des einsamen Wolfs"] = {
429296,
},
["Roska Delivery Conversation [DNT]"] = {
429299,
},
["Portal nach Drustvar"] = {
429302,
},
["Portal zu den Zeitwegen"] = {
429322,
},
["Lederverarbeitungsauren entfernen"] = {
429331,
},
["Zauberauren entfernen"] = {
429333,
},
["Inschriftenauren entfernen"] = {
429334,
},
["Ausweichen und Parieren entfernen"] = {
429342,
},
["Gilgoblin Cosmetics"] = {
429345,
},
["Return to Default Cosmetic"] = {
429362,
},
["Schlecht ausgerüstete Erinnerungen"] = {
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
["Ausdehnung"] = {
1296976,
},
["Inspiration des Hains"] = {
429402,
},
["[DNT] Defias Bandanas++"] = {
429403,
},
["Axtbumerang"] = {
429411,
429413,
},
["Anhaltende Verzauberungen"] = {
429420,
},
["Einsicht des einsamen Wolfs"] = {
429424,
},
["Totem der Erderuption"] = {
429427,
},
["Not Used"] = {
455992,
},
["Suche nach Wissen!"] = {
429461,
},
["[DNT] Defias Bandanas Quest Activate"] = {
429463,
},
["[DNT] Any Quest Completed"] = {
429466,
},
["Alptraumstich"] = {
429476,
},
["Kürbishaken"] = {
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
["Steine wegstoßen"] = {
429488,
},
["Kürbis gezogen"] = {
429489,
},
["Schutthaufen"] = {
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
["Schattensaure Milbe beschwören"] = {
429517,
429518,
},
["Mondanrufung"] = {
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
["Zensurausrüstung"] = {
452897,
},
["[DNT] Love Letter"] = {
429554,
},
["Leitstein energetisieren"] = {
429555,
},
["Stampfestiefel"] = {
429558,
},
["Gear Area Trigger"] = {
429562,
429564,
429574,
},
["Oranger Gegner!"] = {
429569,
429885,
},
["[DNT] Gold Dust Quest Activate"] = {
429571,
},
["[DNT] Love Letters Quest Activate"] = {
429572,
},
["Heftiger Schwung"] = {
429576,
},
["10.7 - promo - WAR Machine - Foil Heal up"] = {
429577,
},
["Abgründige Herrschaft"] = {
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
["Bedrohlicher Webrahmen"] = {
429615,
429681,
429682,
429684,
429986,
},
["Verhexungstotem"] = {
429622,
},
["Kolossale Macht"] = {
429634,
440989,
},
["Dominanz des Kolosses"] = {
429636,
},
["Kampfkunstexperte"] = {
429638,
},
["Knochenerschütterer"] = {
429639,
458480,
},
["Kriegsglück"] = {
429641,
},
["Narbiger Muskelberg"] = {
429642,
},
["Volldampf"] = {
429643,
1285572,
},
["Mit dem Schmerz vertraut"] = {
429644,
},
["Gewalt führt zu Gewalt"] = {
429645,
},
["Kräftige Lungen"] = {
429646,
},
["Geübte Stöße"] = {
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
["Kerzenflamme"] = {
429670,
429675,
429706,
448919,
},
["[DNT] Near a City Guard"] = {
429689,
},
["Kalter Kaffee"] = {
429691,
},
["[DNT] Marker Aura - Searing Gorge"] = {
429693,
},
["Theaterereignis"] = {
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
["Formende Flammen"] = {
429710,
},
["Hauptzonen-Szenario-Prä-Event-Boss + Werbung"] = {
429715,
445297,
450750,
},
["Koboldsprung"] = {
429717,
429718,
429727,
},
["Träumen"] = {
429721,
},
["Leerenprügel"] = {
1264581,
1271976,
1272295,
},
["[DNT] Void Zone Creature Init"] = {
429738,
},
["Rémy"] = {
429739,
451914,
},
["Aufgeladener Kristall"] = {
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
["Erdbeschuss"] = {
429776,
},
["[DNT] Summon ODIE"] = {
429786,
},
["[DNT] Trade District Aura"] = {
429789,
},
["Messingkeile"] = {
429799,
},
["Brax' Messingschlagring"] = {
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
["Käfer reiten"] = {
429816,
},
["[DNT]Egg Sac Spell Visual"] = {
429833,
},
["Wirken erzwingen: Beschwören"] = {
429850,
429851,
},
["Erinnerungen an Teldrassil"] = {
429873,
},
["Geist von Teldrassil"] = {
429874,
431585,
},
["Schattenkugeln"] = {
429876,
},
["Windige Böe"] = {
429877,
429879,
},
["Runter damit"] = {
429878,
},
["Luftrefugium"] = {
429880,
430280,
443868,
443871,
452743,
452746,
},
["Atembare Luft"] = {
429881,
},
["Manatrank werfen"] = {
429882,
429883,
},
["Forschung beginnen"] = {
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
["Berührung von Rancora"] = {
429893,
},
["[DNT] Mythic Feather Dest Visual"] = {
429897,
},
["Düsternis von Nathreza"] = {
429899,
},
["[DNT] Ramulost Rumors Kill Credit Kiespuch"] = {
429901,
},
["Grausamkeit von Kerxan"] = {
429902,
},
["Flammengebunden"] = {
452413,
},
["Dagran Credit [DNT]"] = {
429904,
},
["[DNT] Angry Chicken - Auto Attack"] = {
429909,
},
["Soulstone Visual [DNT]"] = {
429912,
},
["[DNT]Player Cast View Egg Sacs"] = {
429914,
},
["Höllenmaschine"] = {
429917,
},
["[DNT] Witherbark Raptor - Auto Attack"] = {
429918,
},
["[DNT] Target Point"] = {
429922,
},
["Zu viel Koffein"] = {
429924,
},
["Trogglok!"] = {
429925,
},
["Trüffel ernten"] = {
429927,
},
["Gegengift werfen"] = {
429935,
429938,
},
["Erwecktes Wappen des verzauberten Wyrms"] = {
429945,
},
["Erwecktes Wappen des verzauberten Aspekts"] = {
429947,
},
["Erwecktes Wappen des verzauberten Welpen"] = {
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
["[DNT]Make Beetle Animkit"] = {
429978,
},
["Grab, Käfer, grab!"] = {
429979,
},
["Wilde Geschosse"] = {
429992,
429993,
},
["Rätselhafte Entität"] = {
429994,
},
["Schlummernder Druide"] = {
429995,
},
["Flammender Schrott"] = {
430000,
462373,
462376,
},
["Wasserverhexung"] = {
430001,
430634,
452528,
1242668,
},
["Relic Cosmetic [DNT]"] = {
430015,
},
["Tintenfischziehen abgeschlossen"] = {
430022,
},
["Schaufeln für Eadweard!"] = {
430028,
},
["Bücher für Eadweard!"] = {
430033,
},
["Speerfisch"] = {
430036,
430037,
430039,
},
["Sengende Schreie"] = {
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
["[DNT] Tod"] = {
430106,
430158,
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
["Durchnässtes Reparaturset"] = {
430115,
},
["Ferngesteuerte Fahrt"] = {
430118,
433180,
436009,
446117,
1286576,
},
["Anti-Kobyss-Kanone"] = {
430119,
430137,
430162,
430176,
},
["[DNT] Challenge to Duel 2"] = {
430122,
},
["Alternativer Sitz"] = {
430123,
},
["[DNT] Teleport to Golem Factory"] = {
430124,
},
["Entropieschild"] = {
430125,
450628,
},
["Zielschock"] = {
430129,
430147,
},
["[DNT] Make Durzan Exhausted"] = {
430130,
},
["[DNT] Make Durzan Unexhausted"] = {
430132,
},
["8.0 Holz tragen"] = {
430135,
},
["Reservekanone"] = {
430138,
},
["Blizzcon 2023 Footage Phase (DTM)"] = {
430143,
},
["[DNT]Verirrter Welpe 1 RP Linienaura"] = {
430144,
},
["[DNT] Void Zone Pirate Captain Visuals"] = {
430151,
},
["[DNT]Verirrter Welpe 2 RP Linienaura"] = {
430152,
},
["[DNT]Verirrter Welpe 3 RP Linienaura"] = {
430153,
},
["[DNT]Verirrter Welpe 4 RP Linienaura"] = {
430154,
},
["[DNT]Verirrter Welpe 5 RP Linienaura"] = {
430155,
},
["[DNT]Verirrter Welpe 6 RP Linienaura"] = {
430156,
},
["Conversation Aura: Talk/Point/Cheer [DNT]"] = {
430159,
},
["[DNT] Phasenstart-Teleport"] = {
430187,
},
["Betreuter Stufenaufstieg der Kriegsmeute"] = {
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
["Lore kapern"] = {
430207,
},
["Eroberungspunkt zur Lorensteuerung - Einheit Ost"] = {
430211,
},
["Transportaura"] = {
430214,
},
["Eroberungspunkt zur Lorensteuerung - Einheit West"] = {
430216,
},
["[DNT] Zustandsüberprüfung"] = {
430223,
},
["Bubbles (DNT)"] = {
430235,
},
["[DNT] Kasten erschaffen"] = {
430237,
},
["Eifrige Läuterung"] = {
430249,
430270,
430545,
},
["Großzügig"] = {
430253,
462453,
462939,
462940,
470387,
1239024,
1246779,
1279394,
},
["Leere befehlen"] = {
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
["Gefrorenes Auftauchen"] = {
430274,
},
["Heiler der Arathi"] = {
430281,
},
["Ensemble: Gilnearische Adligentracht"] = {
430283,
},
["[DNT] Death"] = {
430290,
1219173,
1330019,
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
["Thaumaturgie"] = {
430315,
},
["Tiefen"] = {
430317,
1221194,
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
["Rémy beschwören"] = {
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
["Runen für Eadweard!"] = {
430344,
},
["Sorgfältige Experimente"] = {
430345,
},
["Stomp Bugs - Damage Spell [DNT]"] = {
430349,
1246469,
1288327,
},
["Book Bug Stomp Aura [DNT]"] = {
430350,
},
["Reparaturanweisungen"] = {
430765,
},
["Honey Collected [DNT]"] = {
430359,
},
["Klammern"] = {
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
["Knochen abbürsten"] = {
430361,
},
["Charged Crystal [DNT]"] = {
430365,
},
["[DNT] Bedrohlicher Webrahmen"] = {
430367,
},
["[DNT] Impending Loom"] = {
430368,
430369,
430370,
430371,
430372,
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
["Teleportieren..."] = {
430447,
430448,
},
["[DNT] Pirate Jump - Air Override Aura"] = {
430460,
},
["Runes Appear [DNT]"] = {
430461,
},
["Strahlende Trümmer"] = {
430462,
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
["Item Level"] = {
430470,
},
["Flammengetriebene Bosheit"] = {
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
["Exquisites Liebesboot"] = {
430487,
430489,
},
["Lodestone Interact [DNT]"] = {
430490,
},
["Windläufers Schutz"] = {
430498,
430500,
431428,
431429,
},
["Schattenflammenerbrechen"] = {
430503,
430507,
431253,
},
["[DNT] ARTC - KAD"] = {
430505,
1248119,
},
["Das Licht zeigen"] = {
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
["Kurzlebige Flora"] = {
430533,
},
["[DNT] To Telogrus"] = {
430536,
},
["KC: Minenausrüstung"] = {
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
["Weggefegt"] = {
430555,
},
["10.2.5 HSAnn - Whizbang Portal"] = {
430556,
},
["Wurbelflitz der Wundersame erscheint!"] = {
430557,
},
["Lampe zeigen"] = {
430558,
},
["KK: Tor geöffnet"] = {
430561,
},
["Ping - Rekrutierung"] = {
430564,
},
["Valeir Stahlschuss beschwören"] = {
430567,
430568,
},
["[DNT] In Normal Phase"] = {
430569,
},
["Draenit tragen"] = {
430572,
430578,
},
["[DNT] Surging Growth"] = {
430575,
},
["Draenite Credit [DNT]"] = {
430577,
},
["Cancel Auras [DNT]"] = {
430579,
437001,
441024,
443350,
461973,
464935,
472798,
1225017,
1235099,
1240478,
1243001,
},
["Algarischer Heiltrank"] = {
430590,
},
["Algarischer Manatrank"] = {
430591,
},
["Höhlenbewohnerschmaus"] = {
430592,
},
["Schlummerseelenserum"] = {
430593,
},
["Fassbier der stillen Schritte"] = {
430594,
},
["Fassbier der schockierenden Offenbarungen"] = {
430595,
},
["Groteske Phiole"] = {
430596,
},
["Trank des felsenfesten Fokus"] = {
430597,
},
["Fronttrank"] = {
430598,
},
["Gemäßigter Trank"] = {
430599,
},
["Trank des wiedergeborenen Geparden"] = {
430600,
},
["Fläschchen gemäßigter Aggression"] = {
430601,
},
["Fläschchen gemäßigter Schnelligkeit"] = {
430602,
},
["Fläschchen gemäßigter Vielseitigkeit"] = {
430603,
},
["Fläschchen gemäßigter Meisterschaft"] = {
430604,
},
["Fläschchen des alchemistischen Chaos"] = {
430605,
},
["Truhe entschärfen"] = {
430609,
},
["Fläschchen rettender Barmherzigkeit"] = {
430612,
},
["Phiole der geballten Genialität"] = {
430614,
},
["Phiole des klaren Blicks"] = {
430615,
},
["Phiole der verbesserten Beidhändigkeit"] = {
430616,
},
["Phiole der reichhaltigen Jahreszeiten"] = {
430617,
},
["Quecksilbersegen"] = {
430618,
},
["Quecksilberstürme"] = {
430619,
},
["Flüchtiges Gespinst"] = {
430620,
},
["Wechselhafter Stein"] = {
430621,
},
["Ominöser Ruf"] = {
430622,
},
["Ominöse Düsternis"] = {
430623,
},
["Schimmerpracht"] = {
430624,
},
["Scene Placeholder"] = {
430625,
},
["Kerzenhände"] = {
430629,
},
["Lebenskrafterzeugung"] = {
430633,
},
["Bewahrt"] = {
430635,
},
["Gaeret Velhan beschwören"] = {
430637,
430639,
},
["Lallie Feuerharnisch beschwören"] = {
430640,
430641,
},
["[DNT] Take Gift"] = {
430642,
},
["Anub'azals Pheromone"] = {
430649,
440812,
},
["Eiswindyeti erscheint!"] = {
430653,
432249,
},
["Dr. Bumm erscheint!"] = {
430654,
432251,
},
["Käpt'n Glubschauge erscheint!"] = {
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
["Zeichen der erweckten Stürme"] = {
430666,
},
["Zeichen der erweckten Glut"] = {
430668,
},
["Zeichen der erweckten Träume"] = {
430669,
},
["[DNT] Clone clear"] = {
430670,
},
["Kawummbot erscheint!"] = {
430675,
430691,
430693,
},
["Soul Ritual [DNT]"] = {
430680,
},
["Soul Ritual Beam [DNT]"] = {
430688,
},
["Major Finds - Clear All Auras [DNT]"] = {
430689,
},
["Allumfassende Entropie"] = {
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
["Schattenhingabe"] = {
430704,
451569,
},
["Cliffside Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430705,
},
["Tower Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430706,
},
["Finstere Jagdhunde"] = {
430707,
},
["Riverbed Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430708,
},
["Rauchschleier"] = {
430709,
},
["Taxi Visual [DNT]"] = {
430710,
},
["Finstere Ketten"] = {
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
["Portal: Gala der Geschenke...?"] = {
430728,
430729,
1216696,
1216697,
},
["[DNT] Attention Trigger"] = {
430730,
},
["Rizzi redet noch"] = {
430731,
},
["Sie redet immer noch"] = {
430732,
},
["Wie lange kann das noch so weitergehen?"] = {
430733,
},
["Endlich!"] = {
430734,
},
["Verkleidung: Kobold"] = {
430737,
430738,
431011,
431012,
431023,
},
["Rücklauf von Boss 2"] = {
430739,
},
["Rücklauf von Boss 2, Teleport"] = {
430740,
},
["[DNT] Pirate Double Jump - Knockback Dest"] = {
430743,
},
["Rücklauf von Boss 3"] = {
430744,
},
["Rücklauf von Boss 3, Teleport"] = {
430745,
},
["Einen Moment..."] = {
430746,
448350,
},
["Kawummbotprüfung"] = {
430749,
},
["Abgrundblase"] = {
430750,
430761,
1289603,
},
["Kawummbotgenerator"] = {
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
["Auebrys Fernbüchse"] = {
430770,
430772,
430775,
430778,
},
["Chapel Phase"] = {
430774,
},
["Essenz"] = {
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
["Exgis Gizmo"] = {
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
["Entropische Trägheit"] = {
430799,
},
["Ping: Interact 6 - Slate [DNT]"] = {
430800,
},
["Egzis Gizmo"] = {
430802,
},
["Kerzen-Ping"] = {
430804,
},
["[DNT] Pirate Jump - Jump Fall Override Aura"] = {
430807,
},
["Anziehende Schatten"] = {
430834,
},
["Loa Ritual Bwonsamdi [DNT]"] = {
430813,
},
["Es wird finster hier drin"] = {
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
["Wasserrohr"] = {
430826,
430838,
},
["Wasserfass"] = {
430827,
},
["[DNT] Arcane Pop & Dissolve Effect"] = {
430829,
},
["Weberlist"] = {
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
["Ermächtigtes Segeln"] = {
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
["Wolkenkrähe füttern"] = {
430862,
},
["[DNT] Gurnot Guardian Aura"] = {
430863,
},
["[DNT] Pirate Double Jump - Face Vehicle Air Tracker Aura"] = {
430869,
},
["Tiefentest"] = {
430885,
1223297,
1224507,
1250727,
1265893,
},
["Anderer Tisch in der Nähe"] = {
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
["Wachsabsorption"] = {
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
["Permanentes Totstellen (betäubt, nicht aufspürbar, immun, WADead04 Wiederholung bei 0%)"] = {
430916,
},
["Glaspupille werfen"] = {
430924,
},
["Gemeinschaftskarte spielen"] = {
430923,
},
["Beschleunigter Start"] = {
430935,
},
["Velhan beschwören"] = {
430956,
},
["Verstärkung durch Velhan"] = {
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
["Nervenkitzel der Wildnis"] = {
430966,
},
["Seltene Karte spielen"] = {
430968,
},
["Epische Karte spielen"] = {
430969,
},
["Legendäre Karte spielen"] = {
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
["Bett machen"] = {
430976,
},
["Krabblerhilfe"] = {
430977,
430978,
},
["Erinnerungspampe"] = {
430980,
},
["[DNT] Evil Smashed"] = {
430986,
},
["[DNT] Despawn bugs"] = {
430987,
},
["Aufschütteln"] = {
430988,
},
["Assassinenaura"] = {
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
["Ping - Rückzug!"] = {
431016,
},
["10.2.5 HSAnn - HS Minion  - Transform - Grover Tender"] = {
431020,
},
["Cosmetic Aura: Crown"] = {
431021,
},
["Brinthe beschwören"] = {
431024,
431025,
432314,
432315,
},
["Moira beschwören"] = {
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
["Frostfeuermeisterschaft"] = {
431038,
},
["Frostmeisterschaft"] = {
431039,
},
["Feuermeisterschaft"] = {
431040,
},
["Netherschwingendrache der Reiter von Azeroth"] = {
431049,
},
["Launendrache der Reiter von Azeroth"] = {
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
["Frostfeueraffinität"] = {
431064,
},
["Durchdrungener Schutz"] = {
431066,
},
["Elementaraffinität"] = {
431067,
},
["Wechselhafte Grade"] = {
431068,
},
["Wirrnetzüberreste"] = {
431070,
455520,
},
["Spielfigur 1 beschwören"] = {
431080,
},
["Isothermischer Kern"] = {
431095,
},
["Flamme und Frost"] = {
431105,
431112,
},
["Maintain Summon - Moira [DNT]"] = {
431113,
431114,
431115,
},
["Thermale Konditionierung"] = {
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
["Poltergeistkiefer"] = {
431141,
},
["Cancel Summon - Moira and Dagran [DNT]"] = {
431143,
},
["Schlitzerwechsel"] = {
431149,
},
["Wächserne Kopie"] = {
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
["Trittwechsel"] = {
431161,
},
["Frostfeuerinfusion"] = {
431166,
},
["Spielfigur 2 beschwören"] = {
431170,
},
["Frostfeuerermächtigung"] = {
431176,
431177,
},
["Blitzeisbrand"] = {
431178,
},
["Wachsstatue"] = {
431179,
454203,
},
["Summon Elemental [DNT]"] = {
431185,
},
["Steam - Cosmetic - All Versions"] = {
431188,
},
["Extremtemperaturen"] = {
431189,
431190,
},
["Aktuelles Fahrzeug verlassen und Zielfahrzeug verwenden"] = {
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
["Leerenleuchtrakete"] = {
431240,
431241,
431249,
431259,
434210,
},
["Candle Convo Ping 4 - All Out"] = {
431242,
},
["Verkleidungshinweis"] = {
431243,
},
["Convo-Ping - Wachsraum betreten"] = {
431244,
},
["Convo-Ping - Wachsimus gestorben"] = {
431245,
},
["Convo-Ping - Thronsaal betreten"] = {
431246,
},
["Convo-Ping - Tropfbert gestorben"] = {
431247,
},
["Convo-Ping - Krone im Besitz"] = {
431248,
},
["Kanonenfeuer!"] = {
431255,
},
["Questabschließer"] = {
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
["Bodenwelle - Abbremsen"] = {
431276,
},
["Zurückgestoßen"] = {
431278,
465855,
465857,
},
["[DNT]Periodic Aura - Barn Dust Missiles"] = {
431279,
},
["Kriegsmeutenkarte für überall gleichzeitig"] = {
431280,
},
["Brennendes Leuchtfeuer"] = {
431700,
},
["Kerzenkampf"] = {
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
["Wissensbombe"] = {
431318,
431321,
431343,
431344,
431361,
},
["Schattenkohlenpfanne"] = {
431319,
},
["Hacke inspizieren"] = {
431334,
},
["Gefrorene Betäubung"] = {
431336,
},
["Teufelskohlenpfanne"] = {
431338,
},
["Flammenkohlenpfanne"] = {
431339,
},
["[DNT] To Eredath"] = {
431342,
1310415,
},
["Feuerereignis"] = {
431345,
},
["Kluft des Tishataan"] = {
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
["Chance tragen"] = {
431370,
},
["Aufgerolltes Seil"] = {
431371,
},
["Lampe untersuchen"] = {
431374,
},
["Wachständer"] = {
431378,
},
["Tasche untersuchen"] = {
431379,
},
["Gebietsprüfung"] = {
431385,
431387,
448641,
},
["Taxisprung"] = {
431400,
431403,
},
["Hoch!"] = {
431401,
455336,
},
["Wille der Morgendämmerung"] = {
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
["Überreste wiederbeleben"] = {
431420,
431421,
},
["Luchsleine"] = {
431430,
},
["Runic Circle [DNT]"] = {
431431,
},
["Zeremonielles Draeneigewand"] = {
431434,
},
["Schnurrmeister beschwören"] = {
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
["Eifrige Rechtschaffenheit"] = {
431463,
},
["Wache des Templers"] = {
431464,
431469,
},
["Schattenhüpfer beschwören"] = {
431471,
431472,
},
["Hidden Aura [DNT]"] = {
431475,
},
["Zunderkasten werfen"] = {
431485,
},
["Dämmerturmlicht"] = {
431486,
441966,
},
["Geisterhaft, kosmetisch"] = {
431487,
1263251,
},
["[DNT] 11.0 Z1 - Theater - Award Participation (RPS)"] = {
431490,
469235,
},
["Besudeltes Schlitzen"] = {
431491,
},
["Illusorischer Köder"] = {
431495,
431521,
431528,
445131,
445135,
445136,
463312,
463313,
},
["Fahrzeug anpingen, um Illusion zu wirken"] = {
431499,
445128,
},
["Manasphäre"] = {
440975,
},
["Entstehende Erinnerung"] = {
431503,
431506,
431509,
},
["Seltsame Dämpfe"] = {
431504,
},
["Erinnerung erleben"] = {
431505,
431507,
431508,
},
["Kobyssköder für Alphakreatur"] = {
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
["Seltsamer Behälter"] = {
431530,
431545,
},
["Himmelsbeben"] = {
431533,
431536,
},
["[DNT] Holding Flowers"] = {
431535,
},
["Präzise Macht"] = {
431548,
},
["Schreie der Erlösung"] = {
431550,
},
["Zornige Herabkunft"] = {
431551,
},
["Drangsalieren"] = {
431554,
431555,
431558,
431561,
440022,
440023,
440026,
},
["Zerschmetterte Hüfte"] = {
431569,
},
["An Fleisch laben"] = {
431571,
442794,
},
["Cordycepsverkalkung"] = {
431578,
},
["Visual: Impaled Human"] = {
431580,
},
["Unterhaltungsstart"] = {
431590,
},
["Archive von Azeroth: Grabungen am Flussbett, Observatorium der Eintracht und Verlorenen Athenäum"] = {
431591,
},
["Archive von Azeroth: Grabung am Sitz des Schwingenfürsten, Verbotene Insel"] = {
431592,
},
["Archive von Azeroth: Grabung auf der Drachenschädelinsel, Verbotene Insel"] = {
431593,
},
["Archive von Azeroth: Grabung an Igiras Wacht, Zaralekhöhle"] = {
431594,
},
["Archive von Azeroth: Grabung am Blick von Neltharion, Zaralekhöhle"] = {
431595,
},
["Wagen schieben"] = {
431596,
459047,
459048,
},
["Strahlendes Überbleibsel zertrümmern"] = {
431597,
431598,
},
["Gefährten beschwören"] = {
431599,
},
["Dynamit!"] = {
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
["Grant Kill Credit: Interact 5 - Slate [DNT]"] = {
431642,
},
["Herdstein"] = {
431644,
},
["Grant Kill Credit: Interact 6 - Slate [DNT]"] = {
431646,
},
["Grant Kill Credit: Knock on Door E [DNT]"] = {
431661,
},
["Kanalisierung: Dunkle Wassermagie auf Ziel"] = {
431665,
452280,
},
["Wandklettern"] = {
431667,
435425,
1226763,
},
["Void Zone - Loot Chest - Kill Credit and Object Tracker"] = {
431671,
},
["Zischgesang"] = {
431674,
},
["Hirschpanzerpheromone"] = {
431682,
},
["Gleiterpheromon"] = {
431686,
},
["Höhere Berufung"] = {
431687,
},
["Grimmwebenfesseln"] = {
431697,
},
["[DNT] Challenge Arathi Recruit"] = {
431701,
},
["ReverseCast: Rekrut der Arathi herausfordern"] = {
431703,
},
["Überbrücken"] = {
431710,
431712,
431797,
},
["Seidener Klingendraht"] = {
431714,
},
["Schicksalsfaden"] = {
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
["Beschworene Kriechermine"] = {
431719,
},
["[DNT] Theater - Carver (RPS)"] = {
431728,
},
["[DNT] Theater - Cancel Carver (RPS)"] = {
431729,
},
["Hochheiliger Kreuzzug"] = {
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
["Rekrutieren..."] = {
431739,
},
["Behauen"] = {
431762,
1279711,
1309606,
},
["Grant Kill Credit: Investigate Cry for Help [DNT]"] = {
431763,
},
["RTC abspielen: Magni beschützt Dagran"] = {
431764,
1267075,
},
["Netzkanalisierung"] = {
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
["Waffe - Nathans Test"] = {
431782,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["Rennzeiten: Höllenfeuerhatz"] = {
431798,
},
["Rennzeiten: Echsenkesseleskapade"] = {
431799,
},
["Rennzeiten: Schergratschererei"] = {
431800,
},
["Rennzeiten: Telaartrauma"] = {
431801,
},
["Rennzeiten: Messerdornhöhenhast"] = {
431802,
},
["Rennzeiten: Auchindoundreh"] = {
431803,
},
["Rennzeiten: Feger der Festung der Stürme"] = {
431804,
},
["Rennzeiten: Shattrathsegelei"] = {
431805,
},
["Rennzeiten: Schattenmondsprint"] = {
431806,
},
["Rennzeiten: Biokuppelbahn"] = {
431807,
},
["Rennzeiten: Totschlägertransit"] = {
431808,
},
["Rennzeiten: Skettissause"] = {
431809,
},
["Rennzeiten: Teufelsgrubentumult"] = {
431810,
},
["Update Player Phase/Auras and Tracking Quest [DNT]"] = {
431814,
},
["Lehnen"] = {
431815,
1286439,
},
["Oger der Felsfäuste erscheint!"] = {
431817,
432250,
},
["Schläger erscheint"] = {
431818,
},
["Ausführen"] = {
431819,
},
["Lampenanzünderboot beschwören"] = {
431822,
431823,
444969,
444971,
447507,
447509,
447511,
},
["Lebhafte Tasche mit Traumwappen des Wyrms"] = {
431825,
},
["Ernterteil"] = {
431828,
431830,
431837,
},
["Lampenanzünderboot beschwören, zurücksetzen"] = {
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
["Weg finden"] = {
431844,
},
["Würze geben"] = {
431847,
},
["[DNT] EAB Spot Transport"] = {
431850,
432641,
432826,
432833,
447263,
},
["Hauptsteuerungsrad"] = {
431855,
},
["Unvorhersehbare Maulwurfmaschine"] = {
431860,
},
["Unveränderlich"] = {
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
["Unerschütterlich"] = {
431870,
1239581,
1307145,
},
["Faerin beschwören"] = {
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
["Wacker und herzlich"] = {
431881,
},
["Standhaft"] = {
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
["Kleine Schlüsselflamme"] = {
431892,
436047,
436048,
},
["Glutbräu tragen"] = {
431895,
437165,
},
["Rüpelschrei"] = {
431896,
431897,
452418,
},
["Glutbräu werfen"] = {
431902,
431906,
434573,
},
["Aufgestiegenenaufdeckung"] = {
431920,
},
["[DNT] Barrel Explosion - On Hit"] = {
431923,
},
["Entwachsen"] = {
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
["Einwebender Rückzug"] = {
431934,
431935,
},
["Segen des Lampenanzünders"] = {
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
["Rüpelhafte Gäste"] = {
431948,
1256706,
},
["Drohnen rufen"] = {
431960,
449072,
458271,
},
["Fliegendes Wachs"] = {
431968,
431997,
432000,
},
["Fläschchen"] = {
431970,
},
["[DNT] Win BULL-E"] = {
431976,
},
["[DNT] Win Barrels o' Fun"] = {
431977,
},
["Minenlorenaufspürer"] = {
431978,
},
["Phase Out"] = {
431979,
},
["Umgebungsbereich-Ping"] = {
431983,
},
["Schwarzblut"] = {
431985,
432003,
432009,
432011,
432032,
433656,
433658,
433660,
433665,
445961,
448137,
448139,
448140,
448141,
451003,
451023,
451042,
451836,
459768,
459769,
474143,
474194,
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
["Umgebungsbereich-Ping (2)"] = {
432010,
},
["Panzersplitter"] = {
432026,
},
["Brutaler Reißzahn"] = {
432028,
},
["Schlitzende Bedrohung"] = {
432035,
432036,
},
["Kerzenerhellte Besserung"] = {
432038,
},
["Rennzeiten: Halunkeneck-Heuler"] = {
432043,
},
["Rennzeiten: Dolchbucht-Durchrasen"] = {
432044,
},
["Rennzeiten: Schwarzwassersprudeln"] = {
432045,
},
["Rennzeiten: Zul'Drak-Zephir"] = {
432046,
},
["Rennzeiten: Schaulauf der Schöpfer"] = {
432047,
},
["Rennzeiten: Kristallsangkrise"] = {
432048,
},
["Rennzeiten: Drachenödendrachenflug"] = {
432049,
},
["Rennzeiten: Zitadellenzugabe"] = {
432050,
},
["Rennzeiten: Sholazarraserei"] = {
432051,
},
["Rennzeiten: Geothermischer Galopp"] = {
432052,
},
["Faerin - Erschaffungsaura"] = {
432053,
},
["Rennzeiten: Gundrak-Überholspur"] = {
432054,
},
["Rennzeiten: Kaltarraaufstieg"] = {
432055,
},
["[DNT] Void Zone - Creature Control - Aura - Rare Tracker"] = {
432057,
},
["Kontaminationsglibber"] = {
432074,
},
["[DNT] Whizbang Kill Credit"] = {
432081,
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
["Kosmische Singularität"] = {
447504,
},
["Tückisches Spalten"] = {
432220,
},
["Grundgestein werfen"] = {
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
["Event if Ch3 Q05a/b Both Accepted [DNT]"] = {
432169,
},
["Truppen befehligen"] = {
432173,
},
["Mark Target (DNT)"] = {
432174,
432175,
},
["Carrying A Box [DNT]"] = {
432176,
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
["Lodernder Rülpser"] = {
432203,
},
["Geordneter Gartenbau"] = {
432204,
},
["[DNT] Pick Up Loot Animation"] = {
432221,
},
["[DNT] Standing Still With Cane"] = {
432224,
},
["[DNT] Killed a Lynchpin"] = {
432230,
},
["Gedenkstättenpfleger befreien"] = {
432244,
},
["Brann rufen"] = {
432245,
433122,
440350,
440351,
},
["Auf einem Wagen"] = {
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
["Besonders aufmerksam"] = {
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
["Eisensang verletzt"] = {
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
["Kohlenbeckenping"] = {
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
["Riesiges Überbleibsel"] = {
432359,
432361,
432621,
432622,
443119,
443120,
443178,
},
["A aufräumen"] = {
432370,
},
["B aufräumen"] = {
432371,
},
["C aufräumen"] = {
432372,
},
["D aufräumen"] = {
432373,
},
["E aufräumen"] = {
432374,
},
["F aufräumen"] = {
432375,
},
["G aufräumen"] = {
432376,
},
["H aufräumen"] = {
432377,
},
["I aufräumen"] = {
432378,
},
["J aufräumen"] = {
432380,
},
["Brennende Kohlenpfanne"] = {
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
["Sperrender Biss"] = {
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
["Netzpeitsche"] = {
432414,
},
["Verräterischer Hieb"] = {
432416,
},
["[DNT] Life Beam"] = {
432418,
},
["Fatales Fläschchen"] = {
432429,
},
["Schmerzliches Spalten"] = {
432432,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2 - Rare Elite"] = {
432436,
},
["Entflammender Schrecken"] = {
1249422,
},
["Nerubereier"] = {
432451,
459303,
},
["[DNT] Remove a Poster"] = {
432453,
},
["Abrisskugel"] = {
432457,
1213845,
1213848,
},
["Juckendes Wasser"] = {
432458,
},
["Brutaler Rächer"] = {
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
["Rettende Barmherzigkeit"] = {
432475,
},
["[DNT] Read Message"] = {
432476,
},
["[DNT] Create Message"] = {
432477,
},
["'Heilige Bewaffnung' überschreiben"] = {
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
["Sengende Axt"] = {
432493,
432751,
432753,
432755,
},
["Entenverkleidung"] = {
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
["In die Ferne reiten"] = {
432503,
},
["Pflanze richten"] = {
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
["Explosive Krähenfüße"] = {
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
["Feuerstein und Zunder"] = {
432561,
1272120,
},
["Manifestierter Jähzorn"] = {
432563,
},
["Unterwasserbarriere"] = {
432566,
432570,
},
["Keine Aufgaben"] = {
432567,
432683,
},
["[DNT] Return"] = {
432572,
},
["Abgeklungene Wut"] = {
432574,
},
["Warteraum"] = {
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
["Niffen reiten"] = {
432590,
432591,
},
["Kanonenfutter"] = {
432593,
},
["Feengestalt"] = {
448906,
},
["Dig Visual: Urn (Sm)"] = {
432599,
},
["[DNT] Kill Credit - Golden Egg"] = {
432604,
},
["Endloser Zorn"] = {
432615,
},
["Riesiges Überbleibsel beisteuern"] = {
432623,
432632,
},
["Unangefochtene Dominanz"] = {
432626,
432629,
},
["Urteilsfähige Himmel"] = {
432630,
},
["Außerhalb des Kampfes"] = {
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
["Scharfmaul beschwören"] = {
432670,
},
["Cosmetic Transform [DNT]"] = {
432672,
437483,
438307,
438314,
},
["Beute stehlen"] = {
432673,
},
["Rückzug graben"] = {
432678,
},
["Überreste plündern"] = {
432684,
432780,
},
["Sarge, regelmäßig"] = {
432803,
},
["Übungszauber - Unterhaltung beginnen"] = {
432809,
},
["Visual: Faerin Channeled shield"] = {
432819,
},
["Hinweis auf Haihinterhalt"] = {
432820,
432823,
432853,
},
["Fürchtet nicht das Böse"] = {
1265541,
},
["Götze des finalen Willens"] = {
432842,
458053,
459028,
459029,
459033,
459034,
459038,
459039,
},
["Ping: Foreman's office found [DNT]"] = {
432849,
},
["Übungszauber - Sichtbare Aura"] = {
432850,
},
["Übungszauber - Unsichtbare Aura"] = {
432851,
},
["Übungszauber - Doppeleffekte"] = {
432852,
},
["Blumen werfen"] = {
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
["Bollwerk der Schwachen"] = {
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
["Schwarzblutkugel"] = {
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
["Konstruktionsfenster: Algarischer Fläschchenkessel"] = {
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
["Zähe Dunkelheit"] = {
441222,
},
["Tiefenliedresonanz"] = {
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
["Verletzten Irdenen retten"] = {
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
["Algarischer Fläschchenkessel"] = {
432962,
},
["Algarischer Trankkessel"] = {
432963,
},
["Alarmierender Schrei"] = {
432967,
},
["Phasenvorstoß"] = {
435403,
446819,
},
["Prayer Visual [DNT]"] = {
432970,
},
["Gunked! [DNT]"] = {
432986,
},
["Unerbittliches Streitross"] = {
432990,
},
["Band der Gemeinschaft"] = {
432992,
},
["Optimiertes Relikt"] = {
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
["Extraktionsschlag"] = {
433002,
},
["Folgeangriff"] = {
433003,
},
["[DNT]End Fight"] = {
433004,
433005,
467189,
467190,
},
["Segen der Schmiede"] = {
434255,
},
["Portal zum Hyjal"] = {
433018,
},
["Teleport zur Dunkelküste"] = {
433020,
},
["Portal zur Dunkelküste"] = {
433023,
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
["Portal nach Bel'ameth"] = {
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
["Trügerischer Schritt"] = {
433040,
444915,
},
["Fahle Illusion"] = {
433041,
444928,
},
["Nekrotisches Ende"] = {
433054,
433057,
445252,
},
["Rucksack voller Steinbrocken"] = {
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
["Hearthstone-Sieg"] = {
433071,
},
["Fishing (Blue Fishing Pole + Suramar Bobber) [DNT]"] = {
433073,
},
["Hearthstone-Niederlage"] = {
433074,
},
["Fishing (Bamboo Fishing Pole + Valsharah Bobber) [DNT]"] = {
433075,
},
["Formulierter Mut"] = {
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
["Janis Segen"] = {
433109,
},
["Wiederbelebungspunkt"] = {
433110,
1248809,
},
["Auge klicken"] = {
433112,
433488,
433490,
433492,
433495,
433498,
},
["Träger der Flamme"] = {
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
["Minor Finds - Artifact Loot Controller [DNT]"] = {
433125,
},
["10.2.5 HSAnn - HS Minion  - Transform - Scarlet Crusader"] = {
433127,
},
["Waffen kopieren"] = {
433128,
1264619,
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
["Ausreden lassen"] = {
433132,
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
["Nicht sammelbare Karte spielen"] = {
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
["Portal zur Mondfederfeste"] = {
433173,
},
["Heiliger Flammenwerfer"] = {
433176,
},
["Späher untersuchen"] = {
433181,
},
["Tranküberschuss"] = {
433187,
},
["Fläschchenüberschuss"] = {
433188,
},
["10.2.5 HSAnn - HS Minion  - Transform - Cairne Bloodhoof"] = {
433192,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baine Bloodhoof"] = {
433193,
},
["Nachtflut"] = {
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
["Gefährlicher Strahl"] = {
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
["Unsichtbare Aura"] = {
433229,
},
["Phiolenüberschuss"] = {
433230,
},
["Conversation/Kill Credit"] = {
433231,
},
["Stalaktitenschmetterer"] = {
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
["Nachtklaue beschwören"] = {
433243,
433247,
},
["Minenlorenexplosion"] = {
433245,
},
["[DNT] Scenario Aura"] = {
433250,
},
["Explosion Timer [DNT]"] = {
433258,
433259,
},
["Wille der Maschine"] = {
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
["Erzwurf"] = {
433285,
453857,
},
["Spider Kill Credit [DNT]"] = {
433289,
},
["Nebb and Snubjaw Conversation [DNT]"] = {
433291,
},
["Konstruktionsfenster: Algarischer Trankkessel"] = {
433295,
},
["Algari Potion Cauldron Tracker (DNT)"] = {
433296,
433297,
},
["Parasitischer Befall"] = {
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
["Rückkehr zum Dungeoneingang"] = {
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
["Wand aus Schwarmstacheln"] = {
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
["Edelstein extrahieren"] = {
433397,
436521,
1223467,
},
["[DNT] Tutorial Complete"] = {
433399,
},
["Krabblersturmangriff"] = {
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
["Netzmine"] = {
433409,
433419,
},
["Evakuiert"] = {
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
["Von der Sturmkrähe absitzen"] = {
433420,
434516,
},
["Nerubische Seidenballonmine - Lang"] = {
433423,
},
["Gryphadin beschwören"] = {
433424,
},
["Gespinst verblassen lassen - 2,5"] = {
433429,
433437,
},
["Gespinst - 2,5"] = {
433430,
},
["Leichenerschaffungsmarker"] = {
433431,
},
["Gespinst - 5"] = {
433435,
453926,
},
["[DNT] Alleria holding blade"] = {
433439,
},
["Gespinst - 10"] = {
433440,
453944,
},
["Gespinst verblassen lassen - 10"] = {
433441,
},
["Netzabschuss"] = {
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
["Neruber"] = {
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
["Phasenklingen"] = {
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
["Fluchtflieger besteigen"] = {
433496,
442291,
},
["Biss des Reißzahns"] = {
433509,
},
["Besatzungsmitglied wiederbeleben"] = {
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
["Elanvorrat"] = {
433547,
},
["Kristallisierung"] = {
453210,
},
["Ritus der Heiligung"] = {
433550,
},
["10.2.5 HSAnn - HS Minion  - Transform - Arcane Golem"] = {
433553,
},
["Goldenes Ei ziehen"] = {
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
["Bewegung des goldenen Eis"] = {
433563,
443467,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Grover Tender"] = {
433564,
},
["Nebb Follower Maintain Aura [DNT]"] = {
433566,
},
["Maulwurfmaschineneingang"] = {
433567,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Arcane Golem"] = {
433570,
},
["Ritus der Vereidigung"] = {
433584,
},
["10.2.5 HSAnn - HS Table - Table Turn Aura"] = {
433601,
},
["Flame Visual"] = {
433602,
},
["Wem die Stunde schlägt"] = {
433618,
},
["Maulwurfmaschine rufen"] = {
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
["Minenlore verlassen"] = {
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
["Erdberster"] = {
433712,
433714,
433715,
},
["Eins mit der Dunkelheit"] = {
433716,
},
["Aegis von Eisenschmiede"] = {
434904,
},
["Spinnweben durchschneiden"] = {
433727,
433756,
433836,
},
["[DNT] Eadweard Area"] = {
433735,
},
["Gnomisches Gravitationssprungbrett"] = {
433743,
433744,
433783,
433784,
433787,
433789,
433851,
},
["Endloser Schwarm"] = {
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
["Auferstandener Ehrgeiz des Verräters"] = {
433763,
},
["Gryphon Ride [DNT]"] = {
433764,
433767,
439842,
1312039,
1312041,
},
["Auge des Schwarms"] = {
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
["Packendes Schlitzen"] = {
433785,
},
["Immune to Prey [DNT]"] = {
433788,
},
["Unberechenbare Energie"] = {
433795,
433798,
},
["[DNT] Play Anduin Struggle RTC"] = {
433812,
},
["Niederlage!"] = {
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
["Augen der Schildwachen"] = {
433839,
},
["Körper untersuchen"] = {
433842,
},
["Riten der Flamme"] = {
433846,
},
["Riten des Blitzes"] = {
433847,
},
["Riten des Metalls"] = {
433848,
},
["Winkeltest"] = {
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
["Begleiterfähigkeit"] = {
433878,
},
["Schub!"] = {
433881,
},
["10.2.5 HSAnn - HS Spell  - Attack - Shadow Word: Ruin"] = {
433886,
},
["Vampirstoß"] = {
433899,
434422,
434674,
},
["10.2.5 HSAnn - HS Spell  - Attack - Pyroblast"] = {
433902,
},
["Katze heben"] = {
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
["Instabiler Beschuss"] = {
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
["Holzscheit"] = {
433948,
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
["Ausbuddeln!"] = {
433964,
},
["Arathibombe"] = {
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
["Kriechergift"] = {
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
["Worgenfluggestalt"] = {
434017,
},
["Algarisches Sondieren"] = {
434018,
},
["Algarisches Zermahlen"] = {
434020,
},
["RAF No AI Re-evaluate"] = {
434023,
},
["[DNT] Mechano-Hog Timer"] = {
434026,
},
["Weltquests & Abenteuermodus"] = {
434027,
1234841,
},
["[DNT] Player Tracker - Has Not Killed"] = {
434032,
},
["Blutgetränkter Boden"] = {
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
["Tiefenfähigkeit"] = {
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
["Flammenfalle"] = {
434048,
},
["Dunkelfeuerbeschuss"] = {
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
["Kanonenfahrzeug beschwören"] = {
434068,
},
["Large Site - Pull Weeds 1 - Talking Head"] = {
434074,
},
["Large Site - Pull Weeds 2 - Talking Head"] = {
434076,
},
["Düstere Rückwirkung"] = {
434078,
},
["[DNT] Awakening The Machine End/Teleport"] = {
434082,
},
["10.2.5 HSAnn - HS Minion - Buff - Hand of Protection"] = {
434086,
},
["Abgefüllte Zeit"] = {
434097,
434099,
434104,
434117,
},
["Conversation Aura - Sitting: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
434103,
},
["Sonnenschirm halten"] = {
434106,
},
["Käfer bändigen"] = {
434115,
},
["Gebändigter Käfer"] = {
434118,
},
["[DNT]Cancel Beetle Lasso"] = {
434121,
},
["[DNT]Wrangle Beetle Kill Credit"] = {
434124,
},
["Earthen Healing Pool VFX [DNT]"] = {
434142,
},
["Kummer bereiten"] = {
434143,
460049,
},
["Papageienleckerlis"] = {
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
["Gabe der San'layn"] = {
434152,
434153,
},
["Arbeitsaufträge"] = {
434158,
434161,
},
["Tiefsitzende Stärke"] = {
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
["Gesplitterter Zahn"] = {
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
["Umgebungsleere"] = {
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
["Pheromone anwenden"] = {
434225,
434232,
441431,
441850,
441852,
441853,
441857,
441955,
444978,
444980,
445014,
445199,
},
["Seltsamer Schneemann"] = {
434243,
434247,
},
["Blutbestie"] = {
434237,
439226,
460605,
},
["[DNT] Build the Set - Rock01"] = {
434241,
},
["Blutklumpen"] = {
434242,
439209,
439210,
},
["Das Blut ist Leben"] = {
434260,
},
["Kontrolle des Traumes"] = {
434249,
},
["Allerias dunkler Ansturm"] = {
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
["Pakt der San'layn"] = {
434261,
},
["[DNT]Complete Beetle Ranch Tracking Quests"] = {
434262,
},
["Blutaroma"] = {
434263,
},
["Rope Beam [DNT]"] = {
434265,
},
["Fokus wechseln"] = {
434266,
},
["Faerins Speerstoß"] = {
434277,
},
["10.2.5 HSAnn - HS Table - Stool - Sit at Stool"] = {
434278,
},
["Lunte halten"] = {
434279,
450651,
450652,
450653,
},
["Echo von Renilash"] = {
434281,
},
["Schatten werden"] = {
434283,
},
["[DNT]Ping Beetle Aura"] = {
434286,
},
["Katalog lesen"] = {
434292,
},
["Ballistenbeschuss"] = {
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
["Gastfreundschaft des Ostens"] = {
434303,
},
["[DNT]Scarab Lord Power Bar Color"] = {
434304,
},
["Territorialer Spinnling"] = {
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
["Tiefbeutekristall"] = {
434339,
},
["[DNT] Currency Reward"] = {
434340,
434341,
},
["Apply Poultice Poison Splash [DNT]"] = {
434349,
},
["Surekische Fesseln"] = {
441584,
442384,
442449,
442814,
},
["[DNT] CTF Turn In Circle Visual"] = {
434368,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
