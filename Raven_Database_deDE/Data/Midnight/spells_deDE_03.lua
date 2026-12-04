local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Headless Horseman Climax - Command, Body Tells Body to Move"] = {
43111,
},
["Zyklon beschwören"] = {
43112,
84537,
92348,
97649,
208037,
},
["Feuerwand"] = {
43113,
43114,
76223,
91328,
91329,
91337,
91397,
91398,
123961,
128517,
128518,
128540,
128541,
128542,
128543,
132661,
132662,
132663,
132664,
132665,
132666,
463487,
463488,
463489,
463490,
463492,
},
["Seuchenphiole"] = {
43115,
59122,
286260,
286263,
286267,
},
["Horseman's Whirlwind"] = {
43116,
},
["Wirbel des Reiters"] = {
43118,
},
["Federzyklon"] = {
43120,
97835,
},
["Sturm"] = {
43121,
136799,
136812,
136826,
156515,
156840,
156841,
196870,
196871,
286452,
286453,
396249,
396250,
396251,
1218182,
1218183,
},
["Operation: Skornful Wrath: Create Insignia"] = {
43122,
},
["Skorn Must Fall!: Create Token"] = {
43123,
},
["Raptorangriff"] = {
43128,
},
["Headless Horseman - Speaks"] = {
43129,
},
["Kriechende Ranken"] = {
43130,
},
["Haftende Ranken"] = {
43131,
},
["Giftexplosion"] = {
43132,
71791,
97516,
166066,
297477,
446700,
458814,
1221714,
},
["Spinnlinge ausbrüten"] = {
43134,
},
["Brodelnder Schlamm"] = {
43135,
427449,
427559,
},
["Test at Sea Taxi"] = {
43136,
},
["Zapp"] = {
43137,
49752,
140299,
},
["North Fleet Reservist Kill Credit"] = {
43138,
},
["Totstellen und Ertrinken"] = {
43141,
66419,
},
["Wandlung"] = {
43142,
43573,
44054,
},
["Halazziverwandlung"] = {
43143,
43145,
43271,
43272,
43293,
43311,
43615,
},
["Alle Eier ausbrüten"] = {
43144,
},
["Eyes of the Eagle: Send Event to Talonshrike"] = {
43146,
},
["Feather Visual"] = {
43147,
},
["Headless Horseman - Fire Size BIG"] = {
43148,
},
["Nekrolord: Lila Strahl"] = {
43151,
},
["Luchsansturm"] = {
43152,
43153,
120699,
},
["Fassbeschützer des Braufests"] = {
43156,
},
["Tillinghasts Seuchenkanister"] = {
43157,
},
["Luftgewehr vorhanden"] = {
43158,
},
["Seeleninfusion"] = {
43159,
167752,
167770,
171378,
234141,
317103,
317104,
325665,
329184,
339232,
339243,
339244,
339281,
345805,
345806,
345807,
348407,
348412,
348413,
348414,
348415,
},
["Green Eggs and Whelps: Summon Plagued Proto-Whelp"] = {
43160,
},
["Spirit Particles (green - Chest)"] = {
43161,
},
["Poison Elemental Impact Visual"] = {
43166,
},
["Brewfest Keg Keeper Redemption"] = {
43168,
},
["Gegenwart der Drachenschinder"] = {
43170,
43171,
},
["Tillinghasts verseuchtes Fleisch"] = {
43172,
},
["Draconis Gastritis: Kill Credit"] = {
43174,
},
["Draconis Gastritis: Script Effect to Master"] = {
43175,
},
["Magen verdorben"] = {
43176,
87352,
346115,
},
["Draconis Gastritis: Proto-Drake Vomit Effect"] = {
43177,
},
["Banner der Verlassenen aufstellen"] = {
43178,
},
["Headless Horseman - Burning (Cosmetic), Base"] = {
43184,
},
["Testhorn"] = {
43189,
},
["Olufs Käfig öffnen"] = {
43190,
},
["Ulf Credit"] = {
43191,
},
["Oric Credit"] = {
43192,
},
["Gunnar Credit"] = {
43193,
},
["Verrotten"] = {
43200,
43201,
139315,
159228,
163240,
163241,
203095,
203096,
203097,
203535,
203536,
381823,
388260,
},
["Strahlendes Licht"] = {
43202,
43203,
43235,
158589,
158611,
158612,
167167,
168967,
168968,
182104,
184909,
185003,
185013,
185100,
278365,
321136,
327510,
442168,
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
["Brewfest Keg Keeper Redemption (Force)"] = {
43206,
},
["Flammenwirbel"] = {
43208,
43213,
44090,
166085,
198607,
198608,
221634,
221659,
396856,
},
["Widderfleisch platzieren"] = {
43209,
},
["Luftgewehr"] = {
43210,
43211,
},
["Widderfleisch zusammenfügen"] = {
43214,
},
["Feuersäule"] = {
43216,
43218,
43541,
151601,
151602,
364041,
408611,
408614,
408616,
408619,
},
["Ares' Unsichtbarkeit"] = {
43221,
43222,
43229,
},
["Großer Segen der Könige"] = {
43223,
},
["Diener des Lichts"] = {
43227,
},
["Guided by the Oathbound QC"] = {
43228,
},
["Diener Aggro Aura"] = {
43230,
43231,
},
["Seuchenhundfährtenleser beschwören"] = {
43232,
},
["Bauwerk verbrennen"] = {
43233,
},
["Schleichenden Worg beschwören"] = {
43237,
},
["Gefangene Kreatur verschwinden lassen"] = {
43239,
},
["Mass Dispel - Cosmetic"] = {
43241,
},
["Glühendes Tempo"] = {
43242,
},
["Headless Horseman - Create Water Bucket, Barrel Splash"] = {
43244,
},
["Aufschreckendes Gebrüll"] = {
43249,
53048,
},
["Zul'Aman - Crate Burst"] = {
43255,
},
["Luchswirbel"] = {
43256,
43257,
43290,
97922,
},
["Cosmetic - Zul'Aman - Dust Cloud"] = {
43258,
},
["Brewfest  - Barker Bunny 1"] = {
43259,
},
["Brewfest  - Barker Bunny 2"] = {
43260,
},
["Brewfest  - Barker Bunny 3"] = {
43261,
},
["Brewfest  - Barker Bunny 4"] = {
43262,
},
["Ghulspott"] = {
43263,
},
["Regelmäßiger Spott"] = {
43264,
319545,
},
["Gjalerbron Warrior: Mount Speed 100%"] = {
43266,
},
["Steinriesen beschwören"] = {
43269,
},
["Steinriesen binden"] = {
43270,
},
["Vom Bär absteigen"] = {
43274,
},
["Winzige Bruchwitwen beschwören"] = {
43275,
},
["Dunkelklauenfledermaus beschwören"] = {
43276,
},
["Fangkrallenworg beschwören"] = {
43277,
},
["Runenmagier von Gjalerbron beschwören"] = {
43278,
},
["Schlafwächter von Gjalerbron beschwören"] = {
43279,
},
["Krieger von Gjalerbron beschwören"] = {
43280,
},
["Eitrigen Schrecken beschwören"] = {
43281,
},
["Berserker der Winterskorn beschwören"] = {
43282,
},
["Waldmann der Winterskorn beschwören"] = {
43283,
},
["Stammesangehörigen der Winterskorn beschwören"] = {
43284,
},
["Orakel der Winterskorn beschwören"] = {
43285,
},
["Gricks Knochensäge benutzen"] = {
43286,
},
["Rivenwood Captives: Player On Quest"] = {
43287,
},
["Rivenwood Captives: Player Not On Quest"] = {
43288,
},
["Befreiten Späher des Flüsternebels beschwören"] = {
43289,
},
["Flasche werfen"] = {
43291,
51661,
68552,
262164,
317675,
317676,
382038,
1215825,
1215826,
1215828,
1215829,
},
["Fallen Combatant Credit"] = {
43297,
},
["Treffer!"] = {
43300,
372312,
376311,
396323,
},
["Headless Horseman Climax - Heal Body"] = {
43306,
},
["Scare the Guano Out of Them!: Summon Darkclaw Guano"] = {
43307,
},
["Fischsuche"] = {
43308,
},
["Widderstufe - Neutral"] = {
43310,
},
["Elemental Prison (Cosmetic)"] = {
43312,
},
["Zielmarkierung"] = {
43313,
45723,
408452,
1234262,
1234302,
},
["Scare the Guano Out of Them!: Firecracker Visual"] = {
43314,
},
["Vrykulbeleidigung"] = {
43315,
},
["Windwarden Channeling"] = {
43320,
},
["Lachen eines Menschenkindes"] = {
43321,
},
["Malacrass' Verstärkung aktivieren"] = {
43322,
},
["Lachen eines Orckindes"] = {
43324,
},
["Olufs Harpune"] = {
43325,
48282,
},
["Uralte Glyphe fallenlassen"] = {
43326,
},
["Cosmetic - Stun"] = {
43328,
},
["Elementarseele beschwören"] = {
43329,
},
["Ziel für Seelenbeschwören"] = {
43331,
},
["Erschöpfter Widder"] = {
43332,
},
["Seuche schleudern"] = {
43333,
44005,
72205,
194430,
341775,
},
["Richturteil des Aufsehers der Val'kyr"] = {
43334,
},
["Lurielles Anhänger"] = {
43340,
49624,
},
["Fjord Sprite Redemption Credit"] = {
43341,
},
["Süßigkeitenschauer"] = {
43344,
},
["[DND] Brewfest - Quest - Speed Bunny Green"] = {
43345,
},
["[DND] Brewfest - Quest - Speed Bunny Yellow"] = {
43346,
},
["[DND] Brewfest - Quest - Speed Bunny Red"] = {
43347,
},
["Kopfstoß"] = {
43348,
73859,
80605,
81362,
81363,
117478,
117677,
123931,
128114,
131172,
144610,
147354,
147382,
147384,
152530,
158252,
158546,
161040,
169716,
176065,
185421,
194585,
194589,
194890,
201283,
201288,
222019,
226083,
235585,
235749,
245549,
261711,
261712,
264587,
264596,
267999,
272654,
298488,
300434,
305961,
306204,
330393,
340622,
389129,
454694,
1213352,
1245186,
1257915,
},
["Seele reinigen"] = {
43351,
},
["Verzauberter Eiskern"] = {
43354,
},
["Vertex Color Grey"] = {
43355,
77131,
},
["Wilder Prankenhieb"] = {
43357,
191153,
202045,
440143,
},
["Ruf des Wildtiers"] = {
43359,
},
["Zähmen"] = {
43361,
341841,
},
["Lineal"] = {
43363,
},
["The Cleansing: Shrine Cast"] = {
43365,
},
["Vrykul Custom Spell Animation"] = {
43366,
43367,
},
["Rope Beam"] = {
43368,
43785,
43834,
46674,
63413,
63605,
66206,
70153,
72664,
73113,
75221,
84167,
84168,
84171,
84172,
87490,
96190,
104884,
115048,
146113,
146126,
150725,
152312,
152315,
152316,
152317,
155760,
228846,
234103,
234112,
},
["Worgverkleidung"] = {
43369,
68347,
},
["Gorths Spott"] = {
43370,
},
["Bjorn Kill Credit"] = {
43371,
},
["Fläschchen füllen"] = {
43373,
43973,
},
["Blut mischen"] = {
43374,
43972,
},
["Vrykulblut mischen"] = {
43375,
},
["Fehlgeschlagene Mischung"] = {
43376,
43378,
43970,
},
["Erfolgreiche Mischung"] = {
43377,
},
["The Cleansing: Create Worg Disguise"] = {
43379,
},
["Mission: Pack Retrieval: Create Apothecary's Pack"] = {
43380,
},
["Seuchenspray"] = {
43381,
54495,
287815,
},
["Geistblitze"] = {
43382,
43383,
139004,
139005,
140288,
140289,
245384,
245385,
259128,
},
["Spray Credit"] = {
43384,
},
["Plagued Vrykul Dummy"] = {
43385,
},
["Peppis Spezialmix"] = {
43386,
},
["Nordbarbe beschwören"] = {
43387,
},
["Spion der Verlassenen beschwören"] = {
43389,
},
["Kaldemaarschnapper beschwören"] = {
43390,
},
["Monstrosität zusammenfügen"] = {
43392,
},
["Unsichtbarkeit des Ziels"] = {
43396,
45720,
},
["Unsichtbarkeit des Ziels entdecken"] = {
43398,
45725,
},
["Plagued Vrykul Force Credit"] = {
43399,
},
["Plagued Vrykul Explode Credit"] = {
43400,
},
["Cosmetic - Blood Explosion Green - Large"] = {
43401,
},
["Erzhammers Präzisionsbomben"] = {
43403,
},
["Mission: Plague This!: Orehammer's Precision Bombs Dummy"] = {
43404,
},
["Gossip NPC Appearance - Blood Elf Female, Hallow's End"] = {
43405,
},
["Gossip NPC Appearance - Blood Elf Male, Hallow's End"] = {
43406,
},
["Zerhacken"] = {
43410,
224667,
260716,
260717,
279003,
306389,
398911,
450830,
1232311,
1243821,
},
["Schießbude!"] = {
43411,
43469,
43470,
43471,
},
["Cosmetic - Explosive Charge w AOE Knockback"] = {
43418,
},
["Mission: Plague This!: Kill Credit"] = {
43419,
},
["Paralysiert"] = {
43437,
129553,
133309,
163568,
213443,
},
["Omen der Verdammnis"] = {
43439,
70721,
},
["Schießbudentraining erfolgreich"] = {
43445,
},
["Sprengfalleneffekt"] = {
43446,
80595,
128961,
},
["Schlangenfalle"] = {
43449,
43485,
45145,
57879,
80004,
80007,
128952,
128960,
},
["Brewfest - apple trap - friendly DND"] = {
43450,
},
["Kleines weißes Rauchsignal"] = {
43452,
},
["Runenzauberschutz"] = {
43453,
261266,
},
["Beinahe übermächtiger Schlag"] = {
43456,
},
["Energieball"] = {
43457,
137057,
137212,
},
["Geheimnisse von Wyrmskol"] = {
43458,
},
["Lumpenpuppe"] = {
43463,
},
["Cosmetic - White Smoke"] = {
43467,
94423,
122100,
},
["Geheimnisse von Niffelvar"] = {
43468,
},
["Schießbudenerfolg 'Einfach'"] = {
43472,
},
["Schießbuden erfolg 'Mittel'"] = {
43473,
},
["Schießbudenerfolg 'Schwierig'"] = {
43474,
},
["Tägliche Quest des Alteractals abschließen"] = {
43475,
69160,
69501,
},
["Tägliche Quest des Auge des Sturms abschließen"] = {
43477,
69156,
},
["Tägliche Quest in der Kriegshymnenschlucht beendet"] = {
43483,
69158,
69496,
69497,
69498,
},
["Tägliche Quest des Arathibeckens abschließen"] = {
43484,
},
["Krieger der Amani'shi beschwören"] = {
43486,
},
["Adler der Amani beschwören"] = {
43487,
},
["Zorn des Lichkönigs"] = {
43488,
50156,
},
["Griff des Lichkönigs"] = {
43489,
},
["Buch der Runen herstellen"] = {
43490,
},
["Brewfest - apple trap - Unfriendly DND"] = {
43492,
},
["Beständiger Talasit"] = {
43493,
},
["Nach Zul'Aman teleportieren"] = {
43495,
44985,
},
["Zum Zeppelinturm von Unterstadt teleportieren"] = {
43496,
},
["Nach Auberdine teleportieren"] = {
43497,
},
["Seele entziehen"] = {
43498,
43501,
108366,
108370,
150679,
150709,
150710,
152331,
200189,
200242,
228254,
228255,
228974,
319521,
319531,
319535,
346854,
405908,
473959,
473960,
473962,
474114,
474141,
474298,
1311653,
},
["BG Reinforcements - OnDeath Proc Aura"] = {
43504,
},
["Pestverseuchung"] = {
43505,
43506,
},
["Verderbte Magie"] = {
43507,
43508,
330913,
330920,
331001,
331058,
332140,
335509,
335511,
335536,
},
["Seuchenhund freigeben"] = {
43511,
},
["Ashlis Feuerball"] = {
43515,
43520,
43525,
},
["Kralle"] = {
43517,
},
["Rune der Dunkelheit herstellen"] = {
43521,
},
["Murdis' Kanalisierung"] = {
43531,
},
["Brewfest - Daily - Relay Race - Force - Summon Ram"] = {
43533,
},
["Arbeitstier"] = {
43534,
},
["Relay Race - Delivered Package - DND"] = {
43535,
},
["Spore des Erwachens"] = {
43539,
},
["Fangorn beschwören"] = {
43542,
},
["Eis werfen"] = {
43543,
56099,
1294649,
1294651,
1294653,
},
["Runenbeschriebene Kugel"] = {
43546,
},
["Schweres Kupferlangschwert"] = {
43549,
},
["Cosmetic - Zul'Aman - Jar Explosion"] = {
43552,
},
["Efeuwuchs beschwören"] = {
43554,
43555,
},
["Fluch des Grabmals"] = {
43556,
},
["Groll von Gjalerbron"] = {
43560,
},
["Maulwurfmaschine der Dunkeleisenzwerge beschwören"] = {
43561,
},
["Maulwurfmaschine"] = {
43563,
252654,
265225,
381847,
381852,
389798,
389835,
390156,
1223742,
},
["Captive Stone Giant Kill Credit"] = {
43564,
},
["Rune des Befehls"] = {
43565,
49859,
},
["Versklavten Giganten beschwören"] = {
43566,
},
["Trigger Giant Summon"] = {
43567,
},
["Froststoß"] = {
43568,
49143,
60951,
66047,
79895,
172742,
213793,
222026,
261211,
283527,
283528,
284226,
303409,
321633,
325464,
330736,
400515,
1305700,
1305762,
},
["Frost State"] = {
43570,
},
["Send Them Packing: On /Raise Emote Dummy to Player"] = {
43572,
},
["Vakuum"] = {
43589,
},
["Psychisches Wehklagen"] = {
43590,
420027,
420030,
},
["Kaltes Starren"] = {
43593,
43594,
43613,
},
["Windschlag"] = {
43620,
77500,
85480,
85483,
86193,
87923,
89972,
93106,
115356,
115357,
115418,
124966,
124981,
127947,
131534,
138698,
145375,
164888,
173906,
251333,
251335,
262117,
370141,
370144,
371565,
392318,
393804,
396802,
397329,
436180,
443345,
471594,
1223950,
1255922,
1255923,
1255925,
1255926,
},
["Statische Störung"] = {
43622,
44008,
61911,
61912,
63494,
63495,
64641,
359525,
1275864,
},
["Gossip NPC Appearance - Draenei Female, Hallow's End"] = {
43623,
},
["Gossip NPC Appearance - Draenei Male, Hallow's End"] = {
43625,
},
["Gossip NPC Appearance - Dwarf Female, Hallow's End"] = {
43626,
},
["Gossip NPC Appearance - Dwarf Male, Hallow's End"] = {
43627,
},
["Gossip NPC Appearance - Gnome Female, Hallow's End"] = {
43628,
},
["Gossip NPC Appearance - Gnome Male, Hallow's End"] = {
43629,
},
["Gossip NPC Appearance - Goblin Female, Hallow's End"] = {
43630,
},
["Gossip NPC Appearance - Goblin Male, Hallow's End"] = {
43631,
},
["Gossip NPC Appearance - Human Female, Hallow's End"] = {
43632,
},
["Gossip NPC Appearance - Human Male, Hallow's End"] = {
43633,
},
["Gossip NPC Appearance - Night Elf Female, Hallow's End"] = {
43634,
},
["Gossip NPC Appearance - Night Elf Male, Hallow's End"] = {
43635,
},
["Gossip NPC Appearance - Orc Female, Hallow's End"] = {
43636,
},
["Gossip NPC Appearance - Orc Male, Hallow's End"] = {
43637,
},
["Gossip NPC Appearance - Tauren Female, Hallow's End"] = {
43638,
},
["Gossip NPC Appearance - Tauren Male, Hallow's End"] = {
43639,
},
["Gossip NPC Appearance - Troll Female, Hallow's End"] = {
43640,
},
["Gossip NPC Appearance - Troll Male, Hallow's End"] = {
43641,
},
["Gossip NPC Appearance - Undead Female, Hallow's End"] = {
43642,
},
["Gossip NPC Appearance - Undead Male, Hallow's End"] = {
43643,
},
["Cosmetic - Spear Throw"] = {
43647,
},
["Elektrischer Sturm"] = {
43648,
43657,
44007,
137300,
137301,
162653,
162657,
162663,
212867,
212872,
212877,
212884,
212885,
384620,
384628,
384644,
394974,
1216443,
1216446,
1225207,
1262566,
1275868,
1286001,
},
["Seele schwächen"] = {
43650,
215936,
215938,
215940,
304164,
},
["Elektrischer Überladungsbogen"] = {
43652,
},
["Lichtbogen"] = {
43653,
43654,
43655,
43656,
43659,
},
["Elektrische Überladung"] = {
43658,
45336,
52341,
52492,
59038,
78999,
391967,
394890,
},
["Brewfest - Throw Keg - DND"] = {
43660,
},
["Brewfest - Throw Keg - Player - DND"] = {
43662,
},
["Brewfest - Daily - Relay Race - Player - Turn In - DND"] = {
43663,
},
["Unheiliges Brandmal"] = {
43664,
},
["Runen deaktivieren"] = {
43666,
235052,
278035,
402881,
},
["Holiday - Brewfest - Dark Iron - Get Region - Spawn"] = {
43668,
},
["Holiday - Brewfest - Dark Iron - Get Region - Is ORG"] = {
43669,
},
["Holiday - Brewfest - Dark Iron - Get Region - Is IF"] = {
43670,
},
["Fahrzeug benutzen"] = {
43671,
43695,
47020,
47084,
47761,
48754,
49242,
52391,
56687,
57053,
57346,
59119,
60682,
60683,
61421,
61791,
63112,
63151,
63221,
63313,
63314,
63315,
63316,
63344,
63345,
63827,
64138,
64387,
64388,
65403,
65928,
66245,
67373,
67390,
67830,
68372,
68503,
69063,
69284,
69342,
69692,
69747,
70429,
70510,
70640,
72764,
76546,
77419,
77901,
78360,
78667,
78739,
78749,
78752,
78759,
78760,
78762,
78764,
83910,
84361,
84436,
84495,
84499,
84896,
85380,
86826,
87088,
87171,
87338,
87716,
87749,
88066,
88360,
89397,
89731,
89743,
93970,
94654,
94996,
95727,
95733,
96160,
96209,
98297,
98360,
98509,
98691,
98750,
98843,
98853,
99099,
99372,
99421,
99444,
101905,
101906,
102717,
103030,
106287,
107049,
107123,
108699,
110257,
113336,
114046,
115019,
119940,
121302,
130210,
132618,
134145,
137253,
144706,
144707,
144781,
148764,
149494,
153154,
153749,
154608,
155700,
156336,
160488,
161567,
161571,
164848,
173372,
178671,
178677,
178807,
183363,
190262,
205064,
207433,
211025,
211702,
213173,
215636,
215637,
218009,
218573,
224773,
224979,
225192,
225451,
226759,
227140,
227274,
229435,
232721,
234082,
240676,
243683,
245830,
248547,
250616,
250637,
250673,
251347,
252149,
253291,
253301,
253312,
253313,
253314,
254301,
254304,
254333,
254334,
254379,
254381,
256857,
256881,
256929,
257799,
257816,
260342,
261371,
261381,
263610,
263670,
263671,
264320,
264321,
264323,
266183,
266204,
268394,
268757,
270231,
270272,
270273,
272858,
272962,
275076,
279440,
279949,
280294,
280945,
280946,
280947,
280948,
280949,
280950,
280951,
280952,
280953,
280954,
280955,
280956,
280957,
280958,
280959,
280961,
280962,
281058,
281059,
281314,
281587,
281691,
281700,
288633,
291544,
292243,
294743,
295571,
296747,
297724,
300024,
300820,
304227,
305367,
305386,
305389,
307416,
308606,
308607,
308608,
317119,
317591,
319571,
320832,
328161,
330654,
330992,
332636,
332758,
333644,
333706,
333968,
334764,
335272,
335880,
338482,
340663,
342518,
344851,
345273,
346805,
355241,
355869,
356815,
356880,
365854,
365902,
365910,
415801,
1270680,
},
["Automat für Adamantitpfeile"] = {
43676,
},
["Untätig"] = {
43680,
95784,
186596,
187959,
219003,
249642,
264052,
264304,
269088,
269457,
283153,
},
["Inaktiv"] = {
43681,
78726,
94028,
138089,
139352,
139752,
139767,
139769,
155233,
219004,
230013,
255700,
267775,
291256,
295540,
295557,
295558,
295559,
295560,
295561,
296741,
296742,
296743,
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
403954,
426987,
426988,
428042,
442224,
446123,
464696,
468790,
1235986,
1246379,
1246822,
1311953,
},
["Alpha Worg: On Quest Accept Force Cast"] = {
43682,
},
["Nicht-heroische Bildkanalisierung"] = {
43685,
},
["Quest - Dismiss Plaguehound"] = {
43687,
},
["Kriegsbär der Amani"] = {
43688,
55293,
},
["+20% Trefferchance"] = {
43689,
},
["Heroische Bildkanalisierung"] = {
43691,
49515,
49517,
49519,
49524,
49525,
},
["Runen vergleichen"] = {
43692,
},
["Image of Megalith Kill Credit"] = {
43693,
},
["Zähnchen"] = {
43697,
142995,
},
["Matschbrabbel"] = {
43698,
142993,
},
["Angelhutköder"] = {
43699,
128587,
},
["Blood Elf Boat"] = {
43700,
},
["Eisbootkontrolle"] = {
43701,
},
["Schnellboot reiten"] = {
43702,
},
["Links"] = {
43703,
334305,
334372,
},
["Mittig"] = {
43704,
},
["Rechts"] = {
43705,
334367,
334373,
},
["Schädelfischsuppe"] = {
43707,
},
["General Trigger 1"] = {
43709,
136195,
136683,
141482,
144752,
145317,
147025,
151307,
167447,
199762,
210121,
251024,
258187,
258227,
258269,
259212,
262782,
267341,
270162,
271545,
271974,
275436,
275804,
278868,
281179,
281180,
283306,
284657,
295143,
316761,
334264,
},
["Diabolische Heilung"] = {
43710,
},
["Headless Horseman - Start Fire Target Test (Guard)"] = {
43711,
},
["Mojowahnsinn"] = {
43712,
},
["Gehärtete Haut"] = {
43713,
71586,
388825,
465534,
1216757,
},
["Brewfest - Relay Race - Intro - Force - Player to throw- DND"] = {
43714,
},
["Headless Horseman - Start Fire (Guard)"] = {
43715,
},
["Ruf des Berserkers"] = {
43716,
},
["Wilde Entschlossenheit"] = {
43717,
},
["Kalirieintopf"] = {
43718,
},
["Lieferantenlehrling"] = {
43719,
},
["Trigger Brewfest Racing Ram - Relay Race - Intro"] = {
43720,
},
["Erleuchtet"] = {
43722,
287307,
321387,
321388,
321390,
358441,
1217242,
1236652,
1273512,
},
["Dämonenragout Surprise"] = {
43723,
43753,
},
["Spirituelle Suppe"] = {
43724,
},
["Elektrisiert"] = {
43730,
64930,
},
["Blitzschock"] = {
43731,
43733,
50900,
59852,
62017,
93278,
134958,
171727,
231532,
386031,
},
["Fluch der Amani entfernen"] = {
43732,
},
["Anmut des Mondes"] = {
43740,
},
["Superheißes Ragout"] = {
43746,
},
["Brewfest - Daily - Relay Race - Player - Increase Mount Duration - DND"] = {
43755,
},
["Glücksbringerkasten der Amani beschwören"] = {
43756,
43824,
43825,
43826,
43835,
},
["Sturmkoteletts"] = {
43758,
},
["Gebratene Blutflosse"] = {
43761,
},
["Feuriger Würztalbuk"] = {
43765,
},
["Steuerung für eine Flugmaschine"] = {
43767,
},
["Steuerungen für eine Flugmaschine"] = {
43768,
},
["Raketen"] = {
43769,
49688,
},
["Enterhaken"] = {
43770,
125623,
},
["Leckerli"] = {
43771,
46168,
142205,
354058,
},
["Kiblers Häppchen"] = {
43772,
},
["Goldsack beschwören"] = {
43774,
},
["Flug"] = {
43775,
47433,
48602,
49777,
50296,
50345,
52211,
54421,
54422,
55034,
57403,
59553,
60534,
61307,
61453,
106398,
133755,
140013,
152687,
161668,
161778,
162004,
162051,
168257,
189022,
190771,
193887,
193888,
224774,
226760,
235892,
251942,
286471,
286980,
313606,
315512,
315517,
315569,
344143,
355218,
359745,
360326,
369331,
369577,
382684,
382758,
382766,
398445,
441656,
441657,
441669,
441671,
441673,
441674,
1224111,
1224112,
1227888,
1243345,
1243421,
1285052,
},
["Sehr glücklich"] = {
43776,
},
["Kanalisierter Zauber"] = {
43778,
45220,
},
["Köstlicher Schokoladenkuchen"] = {
43779,
},
["Zum Transport des Meisters teleportieren"] = {
43781,
},
["Zauberdurchschlag 14"] = {
43782,
},
["Als Transport zum Meisters teleportieren"] = {
43784,
},
["Zum Transport des Zaubernden teleportieren"] = {
43786,
},
["Enterhaken verfehlt"] = {
43787,
43788,
},
["Enterhakenstrahl"] = {
43789,
},
["Sack Visual"] = {
43790,
92373,
},
["Enterhaken trifft"] = {
43791,
43792,
},
["Zum Transport des Ziels teleportieren"] = {
43794,
43795,
},
["Kill Credit: Deliver Sack"] = {
43796,
43806,
},
["Zum Ziel teleportieren"] = {
43797,
43798,
79383,
102818,
222356,
222956,
226068,
231020,
233097,
256734,
},
["Headless Horseman Climax - Body Leaves Combat"] = {
43805,
},
["Braufestfässchen"] = {
43808,
},
["Braufestbräu herstellen"] = {
43809,
100967,
},
["Frostwyrm"] = {
43810,
},
["LK Transform"] = {
43811,
},
["Warnung"] = {
43812,
48206,
48366,
48694,
49086,
50065,
103536,
185015,
235767,
239023,
265750,
288906,
288907,
289944,
289945,
305413,
306541,
306585,
313270,
326155,
332966,
333238,
337377,
370437,
370580,
371319,
371321,
402708,
1214676,
1238836,
1257667,
},
["Fahrzeugsteuerung reinigen"] = {
43813,
48205,
48367,
48706,
49087,
50068,
},
["Summon Target 1"] = {
43814,
},
["Summon Target 2"] = {
43815,
},
["Amulett des Blutvergießers"] = {
43816,
},
["Fokussierter Angriff"] = {
43817,
46392,
107850,
107851,
116525,
116990,
206891,
212625,
},
["Amulett des mächtigen Mojo"] = {
43818,
},
["Klarheit"] = {
43819,
127380,
129041,
129044,
129045,
129050,
129051,
129052,
129053,
129054,
129069,
129070,
137247,
137288,
137323,
137326,
137331,
276989,
349029,
1216178,
},
["Amulett des Hexendoktors"] = {
43820,
},
["Trollblut"] = {
43821,
},
["Amulett des tobenden Verteidigers"] = {
43822,
},
["Dicke Haut"] = {
43823,
71633,
71639,
142107,
282605,
320380,
},
["Frostgram"] = {
43827,
189001,
376213,
470122,
},
["Dynamite Bundle Visual"] = {
43828,
},
["Emote State Work (Sheathed)"] = {
43831,
},
["Skorn: Skorn Guardian Aura"] = {
43832,
},
["Gesundheit erhöhen"] = {
43833,
218194,
},
["Hammer der rechtschaffenen Macht"] = {
43846,
},
["Cosmetic - Snow Mist Pulse Channel"] = {
43863,
},
["Blue Floating Rune Bunny: Snow Mist Pulse"] = {
43865,
},
["Blue Floating Rune Bunny: Rune Aura"] = {
43866,
},
["Blue Floating Rune Bunny: Channel"] = {
43867,
},
["Blue Floating Rune Bunny: Summon Bunny 02"] = {
43868,
},
["Ihr seid ein Zombie!"] = {
43869,
322502,
},
["Scourge Mur'gul Camp: Purple Fire Force Shield"] = {
43870,
},
["Geißelnder Strahl"] = {
43872,
},
["Das Lachen des kopflosen Reiters"] = {
43873,
},
["Scourge Mur'gul Camp: Force Shield Arcane Purple x3"] = {
43874,
},
["Vom Widder absteigen"] = {
43876,
44358,
},
["Gravitationsverlust - Teleport"] = {
44218,
},
["Headless Horseman Climax - OnKill Proc"] = {
43877,
},
["Steuerung des geißelnden Kristalls"] = {
43878,
43882,
50133,
},
["Ramsteins schneller Arbeitswidder"] = {
43880,
},
["Headless Horseman - Horseman Laugh"] = {
43881,
},
["Leihrennwidder"] = {
43883,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 17"] = {
43884,
},
["Headless Horseman - Horseman Laugh, Maniacal"] = {
43885,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 9"] = {
43886,
},
["Steel Gate Relic Drop-Off Zone Buff"] = {
43889,
},
["Flying Machine Invisibility"] = {
43890,
},
["Drop-Off Periodic"] = {
43891,
},
["Steel Gate Drop Off Check"] = {
43892,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 8"] = {
43893,
},
["Headless Horseman - Horseman Laugh, Low Key"] = {
43894,
},
["Lydells Gift"] = {
43895,
},
["Braufestwidder"] = {
43899,
50870,
},
["Schneller Braufestwidder"] = {
43900,
},
["Headless Horseman Shade Visual"] = {
43904,
},
["Völlig besoffen"] = {
43905,
},
["Frosch im Hals"] = {
43906,
331533,
445769,
},
["Braufestfeiernder - Blutelf"] = {
43907,
},
["Braufestfeiernder - Draenei"] = {
43908,
},
["Braufestfeiernder - Zwerg"] = {
43909,
},
["Braufestfeiernder - Gnom"] = {
43910,
},
["Braufestfeiernder - Goblin"] = {
43911,
},
["Braufestfeiernder - Mensch"] = {
43912,
},
["Braufestfeiernder - Nachtelf"] = {
43913,
},
["Braufestfeiernder - Orc"] = {
43914,
},
["Braufestfeiernder - Tauren"] = {
43915,
},
["Braufestfeiernder - Troll"] = {
43916,
},
["Braufestfeiernder - Untoter"] = {
43917,
},
["Mojo pushen"] = {
43923,
},
["Cenarischer Kriegshippogryph"] = {
43927,
},
["Kauterisieren"] = {
43930,
60211,
86949,
87023,
99618,
105565,
105569,
106860,
106886,
106888,
106889,
108840,
109045,
147997,
160097,
174104,
175557,
175558,
175620,
175906,
179735,
284481,
374699,
423131,
1286444,
},
["Schlagwirbel"] = {
43935,
43936,
67233,
76729,
76730,
},
["Gebet der Seelenstärke"] = {
43939,
},
["Alteractal - Mine eingenommen"] = {
43941,
},
["Falle D des Marktschreiers des Braufests"] = {
43942,
},
["Falle E des Marktschreiers des Braufests"] = {
43943,
},
["You're a ...! (Effects1)"] = {
43945,
},
["Schnapp!"] = {
43949,
55743,
},
["Vollgeschleimt!"] = {
43950,
43953,
43954,
43963,
48318,
49870,
51230,
194440,
257707,
323158,
323160,
433068,
433647,
453243,
453254,
453426,
},
["Knochenmahler"] = {
43951,
43952,
377098,
377101,
377103,
},
["Frischer Barbenköder"] = {
43955,
},
["Wurzelaura"] = {
43956,
},
["Ihr seid infiziert!"] = {
43958,
},
["Brutwächter der Amani'shi beschwören"] = {
43962,
45340,
},
["Ihr seid ein...!"] = {
43964,
43966,
43967,
43968,
44305,
},
["Gefiederter Glücksbringer"] = {
43969,
},
["Infiziert!"] = {
43974,
48953,
332748,
344401,
},
["Sichtwechsel"] = {
43975,
43980,
},
["Harpunenkanone der Vrykul"] = {
43976,
43977,
44216,
44217,
},
["Steelfeather Quest Credit"] = {
43984,
},
["Feurige Harpune"] = {
43986,
43990,
44213,
44214,
49727,
49728,
49756,
},
["Tischlein deck dich"] = {
43987,
120053,
120054,
120055,
120056,
167145,
309495,
309497,
309499,
309500,
309501,
459085,
1284108,
},
["Aufbauhelfer des Braufests - Goblin"] = {
43992,
},
["Tod durch Voodoognome"] = {
43995,
98275,
138941,
},
["Feurige Lanze"] = {
43997,
43998,
44282,
44283,
},
["Headless Horseman - Maniacal Laugh, Maniacal, other, Delayed 17"] = {
44000,
},
["Erhöhter Zauberdurchschlag 35"] = {
44001,
},
["Harpunenkanone der Vrykul verwenden"] = {
44002,
},
["Braufestfeiernder - Goblin - Männlich"] = {
44003,
},
["Braufestfeiernder - Goblin - Weiblich"] = {
44004,
},
["Nachbrenner"] = {
44009,
49700,
148579,
271078,
271120,
277587,
277594,
277598,
285569,
},
["Sternschnuppenfänger"] = {
44010,
},
["Ball landet"] = {
44013,
},
["Ball springt"] = {
44014,
},
["Ball holen"] = {
44015,
},
["Kürbiskopf"] = {
44016,
344765,
1258787,
},
["Nordmeerreaktion"] = {
44017,
},
["Piratenverkleidung"] = {
44018,
},
["Ball besitzen"] = {
44021,
},
["Wurfverfolgung"] = {
44022,
},
["Kurzen Pass werfen"] = {
44023,
},
["Langer Pass"] = {
44024,
},
["Gezielter Wurf"] = {
44025,
},
["Gegner anvisieren beenden"] = {
44026,
},
["Langen Pass werfen"] = {
44027,
},
["Wurfziel"] = {
44028,
},
["Rückkehr ins Geisterreich"] = {
44035,
},
["Gewaltige Seelenstärke"] = {
44055,
55915,
55917,
67596,
84960,
92223,
99714,
99737,
102438,
105144,
126697,
137211,
144129,
},
["Hotfix Me 010"] = {
44056,
},
["Hotfix Me 001"] = {
44057,
},
["Hotfix Me 002"] = {
44058,
},
["Hotfix Me 003"] = {
44059,
},
["Player Farm - Tutorial Complete Criteria Fix"] = {
44060,
},
["Hotfix Me 005"] = {
44061,
},
["Hotfix Me 006"] = {
44062,
},
["Hotfix Me 007"] = {
44063,
},
["Hotfix Me 008"] = {
44064,
},
["Hotfix Me 009"] = {
44065,
},
["Relay Race - Has Portable Keg"] = {
44066,
},
["Lieferantenmarkierung"] = {
44067,
},
["Basislagermarkierung"] = {
44068,
},
["Lieferantenmarkierung anzeigen"] = {
44069,
},
["Basislagermarkierung anzeigen"] = {
44070,
},
["Teleport: Instanz von Zul'Aman"] = {
44080,
},
["Riss der Rückkehr"] = {
44082,
},
["X"] = {
44084,
},
["Y"] = {
44085,
},
["Z"] = {
44086,
},
["Karten-ID"] = {
44087,
},
["Teleport: Riss der Rückkehr setzen"] = {
44088,
},
["Portaleffekt: Eisenschmiede"] = {
44089,
},
["Harpune der Vrykul"] = {
44091,
44092,
44093,
44095,
44126,
44127,
44128,
44129,
},
["Braufestfeiernder - Betrunkener Zwerg"] = {
44094,
},
["Braufestfeiernder - Betrunkener Goblin"] = {
44096,
},
["Braufestgetränk"] = {
44107,
44109,
44110,
44111,
44112,
44113,
44114,
44115,
44116,
65363,
69560,
69561,
419309,
},
["Ziel der Schwester beschwören"] = {
44108,
},
["Allianzbanner platzieren"] = {
44117,
},
["Armschiene - Vorlage"] = {
44119,
},
["Arkanfäuste des Rächers"] = {
44120,
},
["Chakrenentzug"] = {
44121,
},
["Geringe kosmische Essenz"] = {
44122,
},
["Große kosmische Essenz"] = {
44123,
},
["Vorherrschaft der Allianz"] = {
44124,
},
["Totem des Erdelementars"] = {
44130,
73903,
},
["Kraft entziehen"] = {
44131,
44132,
52884,
54314,
54315,
55349,
57863,
59354,
59355,
79319,
186244,
186245,
218910,
272149,
272186,
272312,
272445,
299104,
299115,
360928,
376706,
376716,
376727,
389056,
389092,
389486,
389490,
454606,
1236189,
1236193,
1236215,
1241720,
1270267,
},
["Raketenstart"] = {
44137,
44138,
46187,
46188,
46567,
53305,
53306,
71590,
71591,
71786,
135240,
},
["Harpunensurfing"] = {
44140,
},
["Flaming State"] = {
44143,
},
["Harpune reiten"] = {
44145,
44149,
44162,
44165,
44215,
44247,
},
["Feuer"] = {
44146,
103795,
111995,
151467,
155860,
169011,
177849,
181568,
181569,
186242,
198744,
203648,
219835,
227600,
247451,
255781,
255782,
261845,
262993,
268332,
269441,
274548,
287493,
297914,
304483,
305353,
319497,
324283,
326774,
327922,
350641,
389118,
394527,
394531,
394532,
424439,
424440,
428597,
440928,
441018,
454734,
463244,
1216265,
1226014,
1226017,
1239503,
1247683,
1256136,
1306242,
},
["Flammende Reflexion"] = {
44147,
44148,
},
["Turbogetriebene Flugmaschine"] = {
44151,
44157,
},
["Steinriesen bezaubern"] = {
44152,
},
["Flugmaschine"] = {
44153,
44155,
401638,
415693,
415766,
},
["Pring Master"] = {
44156,
},
["Set Reflection ID"] = {
44160,
},
["Reflexionsspiegel beschwören"] = {
44161,
},
["Erfrischung"] = {
44166,
57070,
57085,
57096,
57098,
57101,
57106,
57110,
57138,
57285,
57287,
57289,
57292,
57324,
57326,
57328,
57331,
57333,
57335,
57338,
57341,
57343,
57344,
57354,
57355,
57357,
57359,
57362,
57364,
57366,
57370,
57372,
57398,
57669,
58067,
58467,
58477,
58503,
58648,
59227,
61828,
62351,
64354,
66622,
84353,
92726,
92738,
92798,
92801,
92804,
95197,
104261,
104263,
104266,
104284,
104285,
104286,
104287,
104288,
104289,
104290,
104291,
104292,
104293,
104294,
104295,
104296,
124238,
124239,
124240,
124241,
124242,
124243,
124244,
124245,
124246,
124247,
124248,
124249,
124250,
125073,
125074,
125103,
125105,
125107,
125109,
125114,
125116,
128701,
130359,
130360,
130361,
130362,
130363,
130364,
130365,
130366,
130367,
130368,
130369,
130370,
130371,
130372,
131829,
142273,
142281,
142287,
145266,
145267,
145300,
145301,
145302,
145303,
148720,
148727,
148744,
148745,
148747,
148749,
160506,
160723,
160725,
160727,
160777,
160794,
160828,
160830,
160840,
160846,
160865,
160867,
160869,
160872,
160877,
160879,
160880,
160881,
160884,
160887,
160890,
160894,
160896,
160898,
160901,
160903,
167152,
174061,
174072,
174073,
174074,
174075,
174303,
174304,
174305,
174306,
174307,
174665,
177934,
178654,
180751,
180752,
180753,
180754,
180755,
180756,
188536,
188841,
192006,
193397,
201213,
201329,
201331,
201333,
201335,
201349,
225607,
225608,
225609,
225610,
225611,
225613,
225614,
225615,
225616,
225617,
225619,
230058,
232419,
232493,
232494,
257409,
257411,
257414,
257417,
257419,
257421,
257423,
257425,
272818,
286124,
288073,
288076,
294361,
296197,
296200,
296201,
296453,
297042,
297043,
297044,
297045,
297050,
299529,
299932,
299933,
302119,
308431,
308435,
308475,
308489,
308505,
308507,
308510,
308515,
308521,
308526,
382218,
382221,
382222,
382223,
382224,
382225,
382226,
382227,
382228,
382229,
382237,
382239,
382240,
382241,
382242,
382243,
382250,
382252,
382312,
382421,
382422,
383202,
398453,
403012,
426000,
427522,
428639,
428654,
428657,
454087,
454093,
454095,
454149,
454495,
455318,
455368,
456405,
456409,
456968,
457136,
457282,
457286,
457287,
457288,
457289,
457290,
457291,
457292,
457293,
457294,
457295,
457296,
457297,
457298,
457299,
457300,
457303,
461815,
467270,
473166,
1217216,
1219187,
1227060,
1232068,
1232070,
1232246,
1232249,
1232250,
1232251,
1232252,
1232253,
1232256,
1232257,
1232481,
1232483,
1232484,
1232485,
1232486,
1232487,
1232488,
1232489,
1232901,
1232902,
1232903,
1232905,
1232906,
1232907,
1232908,
1232909,
1232910,
1232913,
1232914,
1232915,
1232916,
1232917,
1232919,
1232920,
1232921,
1232925,
1232926,
1232927,
1232928,
1259662,
1269305,
1280485,
1283374,
1305158,
},
["Ride Harpoon Visual"] = {
44167,
},
["Harpunenmal"] = {
44179,
},
["Kürbiskopf!"] = {
44185,
44212,
},
["Aussehen, gesamtes Braufest"] = {
44186,
},
["Harpunensalve"] = {
44187,
},
["Harpunenwurf"] = {
44188,
48283,
296770,
343058,
},
["Holiday Buff Template"] = {
44193,
},
["Rückzug der Maulwurfmaschine"] = {
44204,
44210,
},
["Seelenrelais des Gefangenen von Gjalerbron"] = {
44229,
},
["Große Kürbismaschine beschwören"] = {
44231,
},
["Flug entfernen"] = {
44232,
},
["Kraftrückkopplung"] = {
44233,
47109,
},
["Headless Horseman Climax - Head Visual (other)"] = {
44241,
},
["Große Kürbislaterne plündern"] = {
44242,
},
["Hat große Kürbislaterne als Beute"] = {
44245,
},
["Hat große Kürbislaterne geplündert"] = {
44246,
},
["Seilschwung"] = {
44248,
44249,
169310,
},
["Atmungsröhre"] = {
44250,
},
["Gravitationsverlust - Strahl"] = {
44251,
},
["Boje"] = {
44253,
208890,
281247,
},
["Headless Horseman - Summon Large Jack-o'-Lantern, Missile"] = {
44255,
},
["Atmungsschlauch"] = {
44258,
44270,
50002,
50003,
},
["Taucherhelmping"] = {
44259,
44260,
},
["Sleeping Giants: Awakening Rod Effect"] = {
44261,
},
["Reitgerte des Widderrennens herstellen"] = {
44262,
44371,
},
["Arkane Sphäre - passiv"] = {
44263,
105216,
},
["Arkane Sphäre"] = {
44264,
90698,
105217,
170352,
170354,
170355,
},
["Arkane Sphäre beschwören"] = {
44265,
90700,
105240,
},
["Hochexplosives Schaf"] = {
44276,
44279,
},
["Taxi zur Forscherliga"] = {
44280,
},
["Seil"] = {
44284,
72687,
167927,
167928,
171135,
171935,
208176,
247028,
248882,
250704,
252051,
255794,
259499,
272766,
278172,
285021,
285029,
285031,
301627,
301633,
324371,
406461,
421490,
421492,
464516,
1233231,
1256548,
1256572,
},
["Verbesserte Wucherwurzeln"] = {
44293,
},
["Verbesserte Schocks"] = {
44295,
},
["Verbesserter psychischer Schrei"] = {
44297,
196699,
},
["Verbessertes Schattenwort: Tod"] = {
44298,
},
["Verbessertes Totem der Erdung"] = {
44299,
},
["Verbesserter Kreuzfahrerstoß"] = {
44300,
383254,
},
["Reduced Blink GCD"] = {
44301,
},
["Reduced Spam Nuke Cast Time"] = {
44302,
},
["Hundeschlitten"] = {
44303,
},
["Hundeschlittenleine"] = {
44304,
44308,
},
["Hundeschlittenworg beschwören"] = {
44306,
},
["Pappschnee!"] = {
44307,
},
["Hundeschlitten steuern"] = {
44309,
},
["Quest - LAB - Generic Short Range Flavor Ping"] = {
44310,
},
["Head of the Horseman Invisible"] = {
44312,
},
["Verheerender Biss"] = {
44313,
},
["Teufelsexplosion"] = {
44314,
158260,
179623,
179662,
180432,
182290,
189075,
191101,
192342,
197222,
200600,
226018,
226491,
229330,
233542,
237742,
239580,
240120,
241295,
250268,
250899,
386609,
1216572,
1289665,
},
["Ihr vertragt den Alkohol nicht"] = {
44315,
},
["Netherdrache des Erbarmungslosen"] = {
44317,
44744,
},
["Manawut"] = {
44320,
44321,
204337,
},
["Pure Energie beschwören"] = {
44322,
46154,
46159,
},
["Falkenjagd"] = {
44323,
44325,
44327,
44407,
44408,
44412,
44419,
44420,
50019,
},
["Springen"] = {
44324,
47018,
64131,
66513,
71809,
71811,
72431,
81973,
81976,
81982,
82929,
86215,
86859,
101083,
101517,
101527,
101528,
101571,
102337,
107214,
109070,
116572,
143448,
143942,
143950,
143952,
148845,
148878,
148879,
148880,
148882,
148887,
149418,
149419,
154052,
164103,
168479,
178262,
198211,
203329,
203332,
213699,
213701,
214666,
218584,
219345,
219588,
220985,
226069,
229445,
238661,
238662,
246042,
248225,
260415,
262588,
262783,
267058,
267059,
267380,
268761,
268767,
268775,
268777,
281076,
285736,
296887,
296888,
297198,
297199,
297200,
297210,
341435,
341436,
347550,
370165,
370333,
372020,
386569,
392299,
392300,
397493,
397500,
399748,
430573,
431862,
433234,
457187,
1238166,
1238859,
1241151,
1243092,
1282099,
1290318,
1290320,
1310154,
1311657,
},
["Pure Energie, passiv"] = {
44326,
},
["Energierückführung"] = {
44328,
44335,
44339,
},
["Teufelskristall"] = {
44329,
44374,
179620,
180619,
180621,
180622,
180623,
181653,
184036,
186467,
186537,
188900,
229165,
229166,
229171,
229428,
230194,
234853,
},
["Excelsior sitzt"] = {
44330,
},
["Lockeres Gestein"] = {
44331,
},
["Braufestfeiernder - Zwerg - Männlich"] = {
44337,
},
["Braufestfeiernder - Zwerg - Weiblich"] = {
44338,
},
["Energieblitz"] = {
44342,
},
["Arcane State"] = {
44347,
},
["Random Rush Periodic"] = {
44350,
},
["Kyle Radue Taxi"] = {
44351,
},
["Teufelskristallanzeige"] = {
44355,
},
["Köcher der tausend Federn"] = {
44359,
},
["Aura der Reitgerte des Widderrennens"] = {
44360,
},
["Stellt Euch!"] = {
44361,
},
["Face StringID - Facing Bunny"] = {
44362,
},
["Steinfalken füttern"] = {
44363,
},
["Steinfalke"] = {
44364,
},
["Howling Fjord - Quest - Predator Dummy - LAB"] = {
44365,
},
["Howling Fjord - Quest - Predator Dummy Periodic"] = {
44366,
},
["Predator Pursuit Dummy"] = {
44367,
},
["Brewfest - Daily - Relay Race Accept - QUEST - DND"] = {
44368,
},
["Kleiner rosafarbener Dickhäuter"] = {
44369,
},
["Rosa Elekk rufen"] = {
44370,
},
["Aufbauhelfer des Braufests - Zwerg"] = {
44372,
},
["Welpling beeinflussen"] = {
44375,
},
["Leuchtsignal fallenlassen"] = {
44381,
},
["Kanonenschlag abfeuern"] = {
44382,
},
["Stormriese Warnaura"] = {
44385,
},
["Stormriese Warngeräusch"] = {
44386,
},
["Hinterhalt der Drachenschinder"] = {
44387,
},
["Feldreparaturbot 110G"] = {
44389,
44391,
},
["Feuerschussexplosion"] = {
44392,
},
["Energieeinwirkung"] = {
44406,
467068,
467098,
},
["Headless Horseman - Just Looted Water Barrel"] = {
44410,
},
["Würfelstrahl"] = {
44411,
},
["Blackout"] = {
44415,
46025,
86673,
86788,
86825,
91202,
109672,
118261,
134112,
213535,
240183,
286481,
287706,
319678,
319679,
},
["Blitzwolke"] = {
44417,
54921,
76097,
85721,
85731,
},
["Nahrung suchen"] = {
44422,
},
["Segeln"] = {
44423,
50024,
50325,
54170,
56712,
98027,
99321,
100957,
182423,
182436,
182461,
266954,
267153,
283677,
342977,
344995,
367961,
369536,
373646,
381322,
381437,
381553,
393513,
423066,
430747,
430833,
441313,
1259709,
},
["Flucht"] = {
44424,
144481,
144509,
174631,
227172,
234559,
244444,
246787,
279332,
320359,
373985,
397704,
399304,
400134,
423809,
428451,
428454,
428458,
432012,
1218691,
1248184,
1254830,
},
["Arkanbeschuss"] = {
44425,
49705,
49706,
50273,
50804,
56397,
58456,
59248,
59381,
63934,
64599,
64607,
65799,
74374,
76589,
81013,
87845,
90550,
91622,
93661,
105328,
133123,
140539,
145437,
146761,
159338,
159339,
163151,
166604,
166617,
170365,
178023,
178024,
178025,
178026,
180739,
183108,
189358,
194548,
199751,
203767,
209106,
210478,
215999,
216901,
216903,
216904,
216906,
224564,
226731,
227662,
228700,
232673,
241128,
241241,
263163,
263578,
270542,
272449,
279546,
289984,
289985,
289986,
289987,
289998,
290000,
290001,
290007,
291318,
295676,
304049,
321529,
337437,
377324,
377325,
377326,
387300,
419165,
450499,
450500,
472785,
473222,
473223,
473226,
473230,
1239671,
1250934,
1250935,
1250936,
1250952,
1284060,
1284061,
1284062,
1284063,
},
["Zombieexplosion!"] = {
44426,
56528,
322781,
},
["Mondfestrakete"] = {
44429,
44430,
},
["Würfelzustand"] = {
44432,
},
["Wischmopps und Eimer beschwören"] = {
44433,
},
["Würfelexplosion"] = {
44434,
},
["Swabbin' Soap: Drunken Northsea Pirate Throws Bottle"] = {
44435,
},
["Ei gesammelt"] = {
44437,
},
["Schaufelhauersuppe"] = {
44438,
},
["Pyroblast Clearcasting Driver"] = {
44448,
},
["Schmackhafter Rifffisch"] = {
44454,
},
["The Way to His Heart...: Character Script Effect Reverse Cast"] = {
44455,
},
["The Way to His Heart...: Summon Attracted Reef Bull"] = {
44456,
},
["Hozzer Feeds"] = {
44458,
},
["Wahre Liebe"] = {
44460,
228233,
},
["The Way to His Heart...: Cast Quest Complete on Master"] = {
44462,
},
["The Way to His Heart...: Quest Complete"] = {
44463,
},
["Eisenrunenkonstrukt"] = {
44464,
44465,
44502,
44553,
44554,
44564,
44565,
44602,
44603,
44685,
49984,
49985,
49986,
49988,
49989,
49990,
49991,
49992,
},
["Netherenergiewürfel beschwören"] = {
44466,
},
["Tauchererholungstrank"] = {
44467,
},
["Bodeneinschlag der Staubwolke"] = {
44468,
283149,
427193,
},
["Königin Angerboda: Seelenstrahl"] = {
44473,
},
["Magisches Dämpfungsfeld"] = {
44475,
456680,
},
["Siegel des Zorns"] = {
44480,
44481,
45095,
45096,
46030,
46031,
386901,
386905,
386911,
},
["Richturteil des Zorns"] = {
44482,
45337,
46033,
},
["Mächtige Gesundheit"] = {
44492,
},
["Raketensprung"] = {
44498,
44608,
44626,
44687,
48030,
69070,
142512,
143312,
177632,
177633,
185366,
257764,
326799,
326804,
408034,
465996,
1216202,
1221050,
},
["Iron Rune Construct Credit 01"] = {
44499,
},
["Holiday - Brewfest - Daily - Relay Race - Create Tickets - DND"] = {
44501,
},
["Getriebener Feuerball"] = {
44503,
},
["Getriebener Frostblitz"] = {
44504,
},
["Teufelsextrakt trinken"] = {
44505,
},
["Sammler"] = {
44506,
44507,
},
["Außergewöhnliche Vielseitigkeit"] = {
44510,
74231,
74237,
},
["Zauberart"] = {
44511,
},
["Dunkeleisenblöcke herstellen"] = {
44512,
},
["Großer Sturmangriff"] = {
44513,
44575,
60763,
},
["Wichtel der Sonnenklingen beschwören"] = {
44517,
48320,
},
["Teufelsrüstung"] = {
44520,
44977,
79954,
104938,
165735,
386124,
387846,
387847,
418611,
1257302,
},
["Vorbereitung"] = {
44521,
152271,
361996,
422072,
1277933,
},
["Eisbrecher"] = {
44524,
44525,
188258,
377105,
392950,
1285778,
},
["Hate Monster (Spar) (30 sec)"] = {
44526,
},
["Hate Monster (Spar Buddy) (30 sec)"] = {
44527,
},
["Große Seelenstärke"] = {
44528,
92172,
},
["Getriebener Stich"] = {
44533,
},
["Getriebener Schlag"] = {
44534,
},
["Teufelsblitzschlag"] = {
44536,
44537,
46048,
46049,
46478,
46479,
46480,
66528,
67888,
180262,
181266,
183271,
183272,
183273,
184436,
184439,
185127,
193738,
193739,
193740,
218338,
218940,
229121,
229122,
229359,
229360,
231526,
239953,
243233,
247439,
247442,
248700,
248769,
1214650,
},
["Alkohol der Dunkeleisenzwerge"] = {
44540,
},
["Wild"] = {
44541,
124004,
134165,
134166,
134167,
134168,
134184,
134185,
134213,
134215,
137750,
137751,
137752,
137753,
166917,
166918,
207872,
287224,
347840,
1243765,
1243948,
1287366,
},
["Adlersturzflug"] = {
44542,
44732,
97315,
219397,
390241,
390253,
390278,
},
["Eisige Finger"] = {
44544,
112965,
126084,
},
["Tödliche Umarmung"] = {
44547,
},
["Daten sammeln"] = {
44550,
44610,
359462,
},
["Collect Data Credit"] = {
44551,
44611,
},
["Außergewöhnliche Intelligenz"] = {
44555,
},
["Täuschen"] = {
44562,
44609,
},
["Bluff Quest Credit"] = {
44563,
44569,
},
["Teufelsenergie"] = {
44574,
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
["Lebensschutz"] = {
44576,
44578,
413443,
423459,
425794,
428983,
428984,
},
["Schwache Macht"] = {
44582,
},
["Große Vitalität"] = {
44584,
},
["Außergewöhnliche Rüstung"] = {
44588,
},
["Überragendes Ausweichen"] = {
44591,
74229,
},
["Außergewöhnliche Zaubermacht"] = {
44592,
44629,
},
["Geißelbann"] = {
44595,
1226491,
1239184,
1239197,
1239201,
1239205,
1259089,
},
["Gift injizieren"] = {
44599,
46046,
131067,
131068,
237254,
},
["Gift injiziert"] = {
44600,
46047,
},
["Brewfest - Relay Race - Intro - Assign Kill Credit"] = {
44601,
},
["Verzauberung des Zaubertempos"] = {
44604,
},
["Zaubertempo"] = {
44605,
},
["Große Zauberwucht"] = {
44612,
},
["Hagel"] = {
44614,
228354,
228596,
228671,
228672,
228673,
282229,
282230,
284858,
284860,
302399,
330447,
330448,
},
["Eiswandler"] = {
44615,
60623,
},
["Flugkontrolle"] = {
44617,
44618,
44619,
44620,
44641,
44642,
},
["Riesentöter"] = {
44621,
},
["Erstklassige Werte"] = {
44623,
44624,
114524,
},
["Waffenmeister"] = {
44625,
147367,
148114,
193536,
193537,
},
["+4 Alle Werte"] = {
44627,
},
["Große Unbändigkeit"] = {
44630,
},
["Außergewöhnliche Beweglichkeit"] = {
44633,
},
["Große Zaubermacht"] = {
44635,
62948,
},
["Ruf und Sprache"] = {
44643,
},
["Eisenrunenaura"] = {
44652,
44653,
},
["Elekk Dispersion Ray - Kill Credit"] = {
44654,
},
["Fliegendes Rentier"] = {
44655,
44824,
44825,
44827,
},
["Eisenzwergnachforschung"] = {
44656,
},
["Alle Geister auflösen"] = {
44659,
},
["KalecgosTransform into Kalec"] = {
44670,
},
["Camera Shake (No Sound)"] = {
44681,
136286,
136289,
},
["Delicate Sound of Thunder Credit"] = {
44682,
},
["Abheben"] = {
44686,
61516,
98737,
190236,
196617,
301177,
374763,
383363,
384752,
404191,
1227919,
},
["Systemversagen"] = {
44688,
44741,
88853,
381652,
},
["Relay Race Accept Hidden Debuff - DND"] = {
44689,
},
["Elektrische Überladung vorbereiten"] = {
44735,
},
["Raketensprungeffekt"] = {
44737,
},
["Headless Horseman Shade Duration (DND)"] = {
44738,
},
["Kaels Standarte platzieren"] = {
44740,
},
["Hallow's End Candy, Female (DND)"] = {
44742,
},
["Hallow's End Candy, Male (DND)"] = {
44743,
},
["Kristalltraktor"] = {
44749,
},
["Sichtbare Transformation (groß)"] = {
44750,
},
["Drachenschädeltest"] = {
44754,
},
["Schneeflocken"] = {
44755,
},
["Camera Shake - Med"] = {
44762,
},
["Handschuhverstärkung"] = {
44769,
44770,
},
["Vertex Color Yellow"] = {
44772,
284282,
},
["Vertex Dark Red"] = {
44773,
},
["Vertex Color Brown"] = {
44774,
},
["Superprotodrachen beschwören"] = {
44775,
},
["Todesblitzschlag"] = {
44776,
},
["Lautlos aber tödlich"] = {
44777,
},
["Isuldofs Gefängnis"] = {
44778,
},
["Korfs Aura"] = {
44784,
},
["Fengirs Aura"] = {
44785,
},
["Rodins Aura"] = {
44786,
},
["Rodin's Lightning Bolt (Head)"] = {
44787,
},
["Rodin's Lightning Bolt (Chest)"] = {
44788,
},
["Rodin's Lightning Bolt (L. Hand)"] = {
44789,
},
["Rodin's Lightning Bolt (Base)"] = {
44790,
},
["Rodin's Lightning Bolt (R. Hand)"] = {
44791,
},
["Ruf der Kvaldir"] = {
44792,
232346,
},
["Wechselhafter Himmelsfeuerdiamant"] = {
44794,
},
["+3% erhöhter kritischer Effekt"] = {
44797,
},
["Ball werfen"] = {
44798,
110557,
110558,
110559,
110576,
110577,
110579,
188393,
191266,
191274,
191278,
191317,
191429,
191430,
253418,
266135,
279690,
279691,
279693,
366940,
366950,
366951,
366953,
376310,
388323,
396322,
408121,
465265,
465274,
465277,
465301,
465306,
465308,
473390,
1276702,
1277120,
1277128,
},
["Dämonische Anzeige"] = {
44800,
},
["Spektrale Unsichtbarkeit"] = {
44801,
},
["General Trigger 7 Cone"] = {
44804,
},
["Wahnsinnige Wut"] = {
44806,
44807,
},
["Grüner Kristallstrahl"] = {
44808,
},
["Spektralreich"] = {
44811,
44845,
44852,
46021,
},
["Widder verzehren"] = {
44812,
},
["Das gefrorene Herz Isuldofs"] = {
44814,
},
["Kugel werfen"] = {
44817,
239284,
239286,
246809,
411359,
412257,
},
["Kugel fangen"] = {
44818,
},
["Hate Monster (Spar Buddy) (>30% Health)"] = {
44819,
},
["Hate Monster (Spar) (<30%)"] = {
44820,
},
["Ball prallt bei Spieler ab"] = {
44821,
},
["Sturmfuror"] = {
44826,
55461,
55462,
56277,
76232,
88132,
95723,
204450,
255740,
449100,
},
["Automatisches Wachsen"] = {
44834,
62559,
77354,
139217,
179049,
},
["Unterbrechung bei 'Zerfleddern'"] = {
44835,
},
["Taumeln"] = {
44848,
170942,
170947,
},
["Schneeballschlag"] = {
44849,
},
["Automatisches Wachsen + Temposchub"] = {
44850,
},
["Rasches Wachsen"] = {
44851,
},
["Phasenverschoben"] = {
44855,
118921,
293819,
304387,
1247038,
},
["Phasenvorrichtung von Bash'ir"] = {
44856,
},
["Schneeballgischt"] = {
44857,
},
["Teufelsblut kanalisieren"] = {
44864,
46319,
65427,
},
["Spektralschlag"] = {
44866,
44869,
46648,
246442,
},
["Spektrale Erschöpfung"] = {
44867,
},
["Meisterstahl des Seherportals"] = {
44868,
},
["Portaleffekt: Insel des Sonnenbrunnens"] = {
44870,
},
["Insel des Sonnenbrunnens, Manazelle zu Portalstrahl"] = {
44871,
},
["Erzwungener Zauber - Portaleffekt: Insel des Sonnenbrunnens"] = {
44876,
},
["Meister des lebendigen Leuchtfeuers"] = {
44877,
},
["Lebendiges Leuchtfeuer"] = {
44879,
44880,
},
["Felshetzer bezaubern"] = {
44881,
},
["Messerdornfelshetzer"] = {
44882,
},
["Einschließen"] = {
44883,
45063,
45661,
45662,
45665,
218142,
},
["Summon Felblaze Pre-visual"] = {
44885,
46350,
},
["Stab des Sturmfurors"] = {
44886,
},
["Regen"] = {
44933,
381489,
},
["Sunwell Portal Quests Flag"] = {
44934,
},
["Messerdornwurzel aufdecken"] = {
44935,
},
["Quest - Fel Siphon Dummy"] = {
44936,
},
["Teufelstrinker"] = {
44937,
1289901,
},
["Brockenangriff"] = {
44938,
44946,
44965,
44966,
58858,
},
["Kanonenangriff"] = {
44939,
45008,
45045,
52541,
},
["[DNT] Lovely Fireworks"] = {
44940,
},
["Messerdornwurzel beschwören"] = {
44941,
},
["Piratenflagge platzieren"] = {
44942,
},
["Quest - Living Flare - Unstable"] = {
44943,
},
["Teufelsflamme"] = {
44944,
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
["Schwindende Gestalt"] = {
44945,
},
["Quest - Living Flare - Credit"] = {
44947,
},
["Quest - Living Flare Detonator"] = {
44948,
},
["Wirbelwind (Schildhand)"] = {
44949,
199851,
347362,
385234,
},
["Grüne Winterkleidung"] = {
44950,
},
["Winterstiefel"] = {
44953,
},
["Rote Winterkleidung"] = {
44958,
},
["Seelenbinderstrahl"] = {
44963,
},
["Brockenangriffsfeuer"] = {
44967,
},
["Quest - Sunwell Daily - Crystal Ward Credit"] = {
44969,
},
["Schweres Knotenhautrüstungsset"] = {
44970,
},
["Tempo des legendären Bogens"] = {
44972,
},
["Kristallbarriere aktivieren"] = {
44981,
},
["Defekter Kondensator"] = {
44986,
},
["Kondensatorentladung"] = {
44993,
52494,
136668,
295168,
295169,
295170,
295182,
295183,
295225,
295226,
295228,
295229,
295396,
295397,
295398,
295399,
299102,
300606,
314684,
1215417,
},
["Selbstreparatur"] = {
44994,
64383,
},
["Wachposten konvertieren"] = {
44997,
},
["Selbstschaden"] = {
44998,
},
["Konvertierten Wachposten beschwören"] = {
44999,
},
["Reparatureffekt"] = {
45000,
},
["Konvertierter Wachposten"] = {
45005,
45009,
},
["Barrierenschlag"] = {
45012,
45076,
},
["Großer Kanonenangriff"] = {
45013,
},
["Kondensatorüberladung"] = {
45014,
},
["Festtagstrunk"] = {
45019,
45020,
},
["Heißer Apfelwein"] = {
45022,
},
["Teufelsverzehrung"] = {
45023,
222958,
223056,
223064,
},
["Stoß der Verderbnis"] = {
45029,
},
["Abgesandten durchbohren"] = {
45030,
},
["Fluch der unermesslichen Pein"] = {
45032,
45034,
45050,
45083,
45084,
45085,
},
["Abyssische Verwandlung"] = {
45033,
},
["Schneeflocken erstellen"] = {
45036,
},
["Teleporter der Legion"] = {
45038,
418557,
},
["Kampftrance"] = {
45040,
107960,
109717,
109719,
148561,
213857,
213858,
280748,
342139,
1262232,
1262233,
1279777,
},
["Kampfeinsicht"] = {
45041,
74002,
},
["Kreis der Macht"] = {
45042,
45043,
161333,
161547,
},
["Grenzenlose Macht"] = {
45044,
150210,
151255,
190922,
190923,
},
["Flammen der Verdammnis"] = {
45046,
},
["Trank des verrückten Alchemisten"] = {
45051,
45061,
},
["Verachtung"] = {
45053,
45354,
315710,
315715,
315718,
332585,
355236,
355238,
355240,
1232507,
},
["Schmerz steigern"] = {
45054,
},
["HolidayRobot Faction Override"] = {
45056,
},
["Ausweichmanöver"] = {
45057,
45058,
50240,
51946,
74160,
173302,
272471,
373549,
377067,
457533,
1251526,
},
["Gefäß der Naaru"] = {
45059,
45064,
},
["Teufelslohe, Anzeige"] = {
45068,
},
["Teufelslohe beschwören"] = {
45069,
},
["Sorlofs Beute"] = {
45070,
},
["Quest - Sunwell Daily - Dead Scar Bombing Run"] = {
45071,
},
["Arkane Aufladungen"] = {
45072,
},
["Winziger Sporensegler"] = {
45082,
},
["Offensive der Zerschmetterten Sonne, Auraeffekt"] = {
45086,
},
["Offensive der Zerschmetterten Sonne, Aura"] = {
45087,
},
["Abgesandter des Hasses"] = {
45088,
},
["Abgesandter der Verzweiflung"] = {
45089,
},
["Abgesandter der Furcht"] = {
45090,
},
["Faction, Spar"] = {
45091,
},
["Schirm für Verliebte"] = {
45093,
},
["Picknick für Verliebte"] = {
45094,
45102,
45123,
},
["Ranzen des Lederers"] = {
45100,
},
["Flammenpfeil"] = {
45101,
54381,
54897,
55417,
64439,
74944,
78834,
78836,
82708,
99058,
106972,
106973,
106979,
106992,
111700,
111717,
111761,
120512,
120524,
126304,
128913,
131241,
135650,
167230,
167699,
224682,
224683,
224684,
254374,
254734,
1225864,
1225865,
1226280,
1226281,
1226621,
},
["Feiertag - Liebe liegt in der Luft - Picknick für Verliebte Essen regelmäßig"] = {
45103,
},
["Tjosten"] = {
45105,
},
["Showdown: Goc Kill Credit"] = {
45106,
},
["Kugel der Murlockontrolle"] = {
45109,
},
["Grünkiemensklave befreit"] = {
45110,
},
["Quest - Sunwell Daily - Ship Bombing Run"] = {
45113,
},
["Feiertag - Liebe liegt in der Luft - Picknick für Verliebte Essenspartikel"] = {
45114,
},
["Quest - Sunwell Daily - Ship Bombing Run Bomb"] = {
45115,
},
["Tasche für alle Felle"] = {
45117,
},
["Feiertag - Liebe liegt in der Luft - Picknick für Verliebte bei Korb prüfen"] = {
45119,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Eat Visual"] = {
45120,
},
["Holiday - Love is in the Air - Romantic Picnic Drink Visual"] = {
45121,
},
["Auf der Suche nach Liebe"] = {
45124,
61738,
},
["Raketenhühnchen"] = {
45125,
45202,
45252,
45255,
},
["Papierdrachen"] = {
45127,
266210,
},
["Papierzeppelin werfen"] = {
45129,
65349,
65351,
65357,
},
["Throw Paper Airplane Impact, Zeppelin"] = {
45130,
65350,
},
["Papierflieger herstellen, Zeppelin"] = {
45131,
},
["Papierflugmaschine werfen"] = {
45133,
},
["Papierflieger werfen - Einschlag, Flugmaschine"] = {
45134,
},
["Papierflieger herstellen, Flugmaschine"] = {
45135,
},
["Papierflieger herstellen"] = {
45136,
},
["Waffe von Ata'mal reinigen"] = {
45149,
},
["[DNT] Firework"] = {
45152,
},
["Feuerwerk werfen"] = {
45153,
},
["Quest - Lose All Hit"] = {
45173,
},
["Goldenes Schwein"] = {
45174,
},
["Silbernes Schwein"] = {
45175,
},
["Von der Schippe gesprungen"] = {
45181,
},
["Angriff der Dämmerklingen"] = {
45187,
45188,
45189,
},
["Leylinienfeld untersuchen"] = {
45191,
},
["Drachenschnur"] = {
45192,
149049,
},
["Drachenfalken beschwören"] = {
45193,
270965,
270967,
270968,
},
["Kite - Lightning Strike Kite Aura"] = {
45197,
},
["Klont mich!"] = {
45204,
126240,
188600,
282453,
321748,
434650,
1223732,
},
["Schildhandwaffe kopieren"] = {
45205,
45206,
149319,
216225,
},
["Upper Deck - Kite - Lightning Periodic Aura"] = {
45207,
},
["Summon Lightning Bunny"] = {
45208,
},
[".Kite - Lightning Strike Player"] = {
45209,
},
["Trigger 000 (If Summoned Only)"] = {
45211,
},
["Brutallus' Todeswolke"] = {
45212,
},
["Lightning Stormcloud Visual"] = {
45213,
},
["Sonnenschmettern"] = {
45215,
},
["Ritual der Macht"] = {
45217,
45218,
1287153,
},
["Türstrahl"] = {
45221,
},
["Objekt von Zul'Aman"] = {
45222,
},
["Schlagen des Gongs"] = {
45225,
45226,
},
["Abyssischer Meteorabsturz"] = {
45227,
},
["Pyrogenik"] = {
45230,
76158,
76159,
216259,
218637,
248757,
387095,
387096,
},
["Fokussierter Wille"] = {
45242,
45243,
426401,
},
["Schattenklingen"] = {
45248,
121471,
245281,
245290,
246329,
246374,
253263,
253264,
253265,
255819,
255846,
255847,
255856,
255857,
255870,
255880,
255881,
255882,
255883,
255884,
255903,
255904,
255905,
255906,
255907,
257702,
258932,
273547,
279043,
1242678,
1242681,
1280918,
},
["Drachen - Himmel, Blitzschlag, Drachenaura"] = {
45251,
},
["Summon Sky Lightning Bunny"] = {
45253,
},
["Verwirrender Schlag"] = {
45256,
216246,
216247,
216270,
218262,
},
["Karazhan - Chess - Kill Chest Bunny"] = {
45259,
},
["Karazhan - Chess - Force Player to Kill Bunny"] = {
45260,
},
["Schattenbildanzeige"] = {
45263,
},
["Spalter Bmrglbrms Walteilung"] = {
45264,
},
["Static Disruption Visual"] = {
45265,
61914,
},
["Raketenbot"] = {
45266,
407464,
},
["Raketenbotfokus"] = {
45267,
407465,
},
["Des Königs leere Muschel"] = {
45274,
},
["Hat flammende Fackel"] = {
45275,
},
["Fackellandung"] = {
45277,
},
["König Mrgl-Mrgls Reserveanzug"] = {
45278,
},
["Winterfin Tadpole Cage Opened - Player Cast"] = {
45279,
444096,
},
["Give Torch (without missile)"] = {
45280,
},
["Blitzschlagüberladung"] = {
45284,
214816,
290405,
290406,
429711,
},
["Kettenblitzüberladung"] = {
45297,
218558,
290415,
290417,
429654,
},
["Borean Tundra - Valiance Keep Flavor - Queue Global Ping"] = {
45307,
},
["Hier verankern"] = {
45313,
178822,
1217871,
},
["Fackel - Fackel herstellen"] = {
45314,
},
["Surrender... Not!: Cancel Disguise Aura"] = {
45316,
},
["10% Haltbarkeitsschaden"] = {
45317,
},
["Nebel der Kualdir"] = {
45319,
},
["Ihr seid erneut infiziert!"] = {
45320,
},
["Vrykulartefakt zurückbringen"] = {
45323,
},
["Verständnis einflößen"] = {
45324,
},
["Bewegungsunfähig"] = {
45334,
135484,
203239,
213150,
394498,
430160,
431769,
1213157,
1250253,
},
["Schwere Panzerrüstung"] = {
45335,
},
["Inciter Trigger Threat Trigger"] = {
45339,
},
["Dunkle Flammenaura"] = {
45343,
47300,
},
["Winterfin Tadpole Cage Opened - Cage Cast"] = {
45344,
},
["Dunkle Flamme"] = {
45345,
},
["Berührung der Dunkelheit"] = {
45347,
},
["Berührung der Flamme"] = {
45348,
46080,
346121,
346216,
357392,
370176,
},
["Quest - Sunwell Daily - Ship Bombing Run Return"] = {
45353,
},
["Item - T7 Melee Trinket Base"] = {
45355,
},
["Inschriftenkunde"] = {
45357,
45358,
45359,
45360,
45361,
45363,
86008,
90441,
110417,
158748,
195115,
264494,
264495,
},
["Ermächtigen"] = {
45366,
47257,
79330,
152917,
153990,
158638,
159290,
168280,
190668,
222192,
222200,
222208,
234794,
234931,
247918,
255420,
255439,
335362,
372868,
372869,
372870,
372871,
372872,
372873,
372874,
385756,
407542,
420891,
465339,
469069,
1228296,
1232521,
1242518,
},
["Feuerspucken"] = {
45369,
376399,
390984,
392279,
410843,
410865,
410867,
410869,
},
["Lady Liadrin verwandeln"] = {
45372,
},
["Blutbeere"] = {
45373,
45374,
},
["Inschriftenlehrling"] = {
45375,
},
["Inschriftengeselle"] = {
45376,
},
["Inschriftenexperte"] = {
45377,
},
["Inschriftenfachmann"] = {
45378,
},
["Inschriftenmeister"] = {
45379,
},
["Großmeister der Inschriftenkunde"] = {
45380,
},
["Silberner Federkiel"] = {
45381,
},
["Rolle der Ausdauer"] = {
45382,
},
["Feuerspucken des Festes"] = {
45385,
},
["Demonic Vapor Spawn Trigger"] = {
45388,
},
["Dämonischer Dampfstrahl"] = {
45389,
},
["Ribbon Pole Dancer Check Aura"] = {
45390,
},
["Dämonischen Dampf beschwören"] = {
45391,
45392,
},
["Gesegnete Waffenbeschichtung"] = {
45395,
},
["Rechtschaffene Waffenbeschichtung"] = {
45397,
},
["Dämonischer Dampf"] = {
45399,
45402,
45410,
45411,
46931,
},
["Brennenden Toten beschwören"] = {
45400,
},
["Rechtschaffenheit"] = {
45401,
},
["Gesegnet"] = {
45403,
223220,
278680,
},
["Unter'm Fuß zerstampfen"] = {
45404,
},
["Ribbon Pole Dancer Check"] = {
45405,
},
["Holiday - Midsummer, Ribbon Pole Periodic Visual"] = {
45406,
},
["Reveler - Applause/Cheer"] = {
45407,
},
["Reveler Response - Applause/Cheer"] = {
45409,
},
["Seismische Messwerte ermitteln"] = {
45414,
},
["Brennender Toter passiv"] = {
45415,
},
["Heiße Sohlen"] = {
45416,
108843,
255718,
307055,
389178,
1263490,
},
["Sommerblütenregen"] = {
45417,
},
["Feuertanz"] = {
45418,
66212,
},
["Fangnetz der Nerub'ar"] = {
45419,
},
["Ribbon Pole Fire Spiral Visual"] = {
45421,
},
["Summon Ribbon Pole Fire Spiral Visual"] = {
45422,
},
["Kohlenpfanne der tanzenden Flammen beschwören"] = {
45423,
},
["Kohlenpfanne der tanzenden Flammen"] = {
45426,
},
["Kohlenpfannentanz"] = {
45427,
408393,
},
["Arkane Einsicht"] = {
45431,
293705,
},
["Schutz des Lichts"] = {
45432,
250893,
250895,
414382,
414397,
414399,
416799,
416806,
461243,
},
["Freudenfeuer ausstampfen"] = {
45437,
45443,
},
["Arkanes Gefängnis öffnen"] = {
45441,
46760,
},
["Seelenschinden"] = {
45442,
47106,
50319,
163165,
163238,
163239,
230367,
306225,
306228,
306311,
306315,
306319,
328414,
358079,
},
["Segen des Freudenfeuers"] = {
45444,
46366,
},
["Arkanen Gefangenen beschwören"] = {
45446,
45448,
},
["Player Force-Cast Summon Arcane Prisoner"] = {
45447,
},
["Arkanen Gefangenen retten"] = {
45449,
},
["Flagge des Kriegshymnenklans"] = {
45450,
168531,
},
["Cosmetic Hearthstone"] = {
45451,
75128,
83889,
101188,
},
["Arcane Prisoner Kill Credit"] = {
45456,
},
["Holiday - Midsummer, Stamp Out Bonfire, Quest Complete"] = {
45458,
},
["Feuerkanalisierung, Anzeige"] = {
45461,
},
["Mage Hunter Channel"] = {
45465,
},
["[PH] Holiday - Midsummer - Spike - Shake"] = {
45473,
},
["Zornfausts Fackel"] = {
45474,
},
["[PH] Holiday - Midsummer - Spike - Summon"] = {
45475,
},
["[PH] Holiday - Midsummer - Defense"] = {
45476,
},
["Erlösung des Lichts"] = {
45478,
},
["Zorn des Lichts"] = {
45479,
134768,
207946,
207947,
207948,
208011,
208039,
214858,
215795,
219016,
219017,
219070,
219088,
250281,
250282,
250283,
373178,
1256367,
1256368,
1256369,
1256370,
1256371,
},
["Stärke des Lichts"] = {
45480,
},
["Sonnenbrunnen Zaubererhalsschmuck ehrfürchtig"] = {
45481,
46569,
},
["Sunwell Exalted Melee Neck"] = {
45482,
},
["Sunwell Exalted Tank Neck"] = {
45483,
},
["Sunwell Exalted Healer Neck"] = {
45484,
},
["Passagier schnappen"] = {
45485,
61178,
98869,
139012,
139715,
177133,
178405,
193710,
},
["Nekrotischer Purpurstrahl"] = {
45491,
47848,
145872,
},
["Netzstrahl"] = {
45497,
66325,
69887,
69986,
210550,
441891,
451034,
453981,
457711,
464226,
},
["Explosion der Zephyriumtiefenladung"] = {
45502,
},
["Zephyriumtiefenladung platzieren"] = {
45503,
},
["Geist der Kaskala befreien"] = {
45504,
},
["Nerub'ar Sinkhole Credit (SW)"] = {
45505,
45506,
},
["Nerub'ar Sinkhole Credit (SE)"] = {
45507,
45508,
},
["Nerub'ar Sinkhole Credit (NW)"] = {
45509,
45510,
},
["Nerub'ar Sinkhole Credit (NE)"] = {
45511,
45512,
},
["Befreiter Krieger des Kriegshymnenklans"] = {
45514,
},
["Nerub'ar Web Random Unit"] = {
45515,
45516,
45534,
45535,
},
["Befehlsruf"] = {
45517,
78823,
79733,
80983,
82061,
165750,
225998,
277466,
1295671,
},
["Dispel Freed Soldier Debuff"] = {
45522,
},
["Freed Soldier Debuff"] = {
45523,
},
["Freed Warsong Mage"] = {
45526,
},
["Befreiter Schamane des Kriegshymnenklans"] = {
45527,
},
["Infektion der Nerub'ar"] = {
45530,
},
["Verzehrendes Grausen"] = {
45531,
},
["Befreiter Peon des Kriegshymnenklans"] = {
45532,
},
["Ahnenritual abschließen"] = {
45536,
},
["Cosmetic - Lightning Beam Channel"] = {
45537,
234430,
240106,
},
["Froststoffverband"] = {
45545,
},
["Schwerer Froststoffverband"] = {
45546,
},
["Deftiger Orcaeintopf"] = {
45547,
},
["Mammutmahl"] = {
45549,
},
["Schaufelhauersteak"] = {
45550,
},
["Wurmfrikadellen"] = {
45551,
},
["Gerösteter Worg"] = {
45552,
},
["Rhinowürstchen"] = {
45553,
},
["Großes Festmahl"] = {
45554,
57301,
57337,
},
["Megamammutmahl"] = {
45555,
},
["Zartes Schaufelhauersteak"] = {
45556,
},
["Würziger Wurmburger"] = {
45557,
},
["Sehr verbrannter Worg"] = {
45558,
},
["Große Rhinowurst"] = {
45559,
},
["Geräucherte Steinflosse"] = {
45560,
},
["Gegrillte Knochenschuppe"] = {
45561,
},
["Sautierte Grundel"] = {
45562,
},
["Gegrillte Groppe"] = {
45563,
},
["Geräucherter Lachs"] = {
45564,
},
["Pochierter Nesselfisch"] = {
45565,
},
["Eingelegter Hering"] = {
45566,
},
["Pochierte nordische Groppe"] = {
45567,
},
["Feuerkracherlachs"] = {
45568,
},
["Gebackener Mantarochen"] = {
45569,
},
["Steak vom imperialen Mantarochen"] = {
45570,
},
["Würziger blauer Nesselfisch"] = {
45571,
},
["Feuertotem der Magmut"] = {
45575,
},
["Cosmetic - New Fire Beam Channel (Mouth)"] = {
45576,
},
["Geisterfessel"] = {
45581,
105302,
105304,
},
["Nebel der Verderbnis"] = {
45582,
45714,
45717,
45726,
45782,
46411,
},
["Gnomische Granate werfen"] = {
45583,
},
["Beschießen"] = {
45585,
45633,
45635,
195462,
195465,
195467,
195486,
195491,
195495,
},
["Trigger Top Strafe"] = {
45586,
86139,
92751,
},
["Netzblitz"] = {
45587,
45588,
431459,
431552,
431645,
434786,
443427,
449251,
449568,
451113,
457183,
457447,
458226,
},
["Ith'rix' Knochenpanzer"] = {
45593,
},
["Impereans Urluft"] = {
45594,
},
["Boiling Point: Churn On Health Range"] = {
45596,
},
["Boiling Point: Simmer On Health Range"] = {
45597,
},
["Boiling Point: Churn Kill Credit"] = {
45598,
},
["Boiling Point: Simmer Kill Credit"] = {
45599,
},
["Ruf des Teppichs"] = {
45600,
45601,
},
["Teppich reiten"] = {
45602,
45603,
},
["Ruf des Teppichs abbrechen"] = {
45604,
},
["Vision of Air: Kill Credit"] = {
45605,
},
["Kaganishus Fetisch"] = {
45606,
},
["Auslöser für Kaganishus Fetisch"] = {
45607,
},
["Nekropolenstrahl"] = {
45609,
45612,
45613,
45615,
},
["Pollen"] = {
45610,
},
["Arkanketten"] = {
45611,
},
["Seuchenschleier"] = {
45614,
},
["Verhüllten Spieler entdecken"] = {
45617,
},
["Trigger Middle Strafe"] = {
45622,
86138,
},
["Trigger Bottom Strafe"] = {
45623,
86136,
92750,
},
["Arkanketten: Wirken"] = {
45625,
45632,
},
["Arkanketten: Angeketteten Magierjäger beschwören"] = {
45626,
},
["Temple A Credit"] = {
45627,
},
["Temple B Credit"] = {
45628,
},
["Temple C Credit"] = {
45629,
},
["Arkanketten: Kettenkanalisierung"] = {
45630,
},
["Cosmetic - Enslave Chains Self"] = {
45631,
},
["Neuralnadel"] = {
45634,
},
["Nebel der Kvaldir"] = {
45636,
50203,
54119,
68085,
228967,
231190,
233887,
240172,
},
["Meeresnebel"] = {
45637,
49907,
},
["Fackel jonglieren"] = {
45638,
},
["Seitschritt"] = {
45639,
},
["Visionen des Schattens"] = {
45640,
},
["Cosmetic - Create Engineering Item"] = {
45643,
},
["Fackel jonglieren (Fangen)"] = {
45644,
},
["Abduction: Quest Completion"] = {
45651,
},
["Totem der Weisen Aeire platzieren"] = {
45653,
},
["Kesselläuterung"] = {
45655,
},
["Cauldron Purification (Periodic)"] = {
45656,
},
["Dunkelheit der tausend Seelen"] = {
45657,
46605,
238999,
239112,
239129,
239216,
243949,
},
["Ruf des Nebels"] = {
45658,
66308,
209154,
},
["Seuchengeysir"] = {
45663,
},
["Blitzschlag der Legion"] = {
45664,
191472,
},
["Fackel, Leiche"] = {
45667,
},
["Pfiffis ultrafortschrittlicher prototypischer Verkürzungsblaster"] = {
45668,
51912,
},
["Juggle Torch (Catch, Quest)"] = {
45671,
},
["Geschrumpft"] = {
45672,
45675,
268131,
284168,
289574,
396234,
401074,
465157,
},
["Größer!"] = {
45673,
45674,
1289455,
},
["Juggle Torch (Quest, Missed)"] = {
45676,
},
["Gelb"] = {
45677,
45678,
243762,
261137,
},
["Verwandlung: Pfiffi Wackelspross"] = {
45683,
45684,
},
["Hah... : Magnataur On Death 2"] = {
45685,
},
["Hah... : Magnataur Kill Credit"] = {
45686,
},
["Juggle Torch (Quest, Missed, Explosion Visual)"] = {
45690,
},
["Hah... : Magnataur On Death 1"] = {
45691,
},
["Tuskarrfackel benutzen"] = {
45692,
},
["Fackeln gefangen"] = {
45693,
},
["Kapitän Rumseys Lagerbier"] = {
45694,
45695,
},
["Give Torch (without missile, Quest)"] = {
45696,
},
["Echtsilberangelschnur"] = {
45697,
},
["Flamme des Versagens"] = {
45699,
},
["Auferstehung des uralten Seemanns"] = {
45700,
},
["Neuralnadelstich"] = {
45702,
},
["Ruf des alten Seemanns"] = {
45703,
},
["Naked Caravan Guard - Master Transform"] = {
45713,
},
["Fackelwurfübung"] = {
45716,
46630,
},
["Fackelwurftraining erfolgreich"] = {
45719,
46651,
},
["Hat Übungsfackel"] = {
45722,
},
["Kohlenbecken getroffen!"] = {
45724,
},
["Display Blood Globe"] = {
45727,
},
["Bodenblüte beschwören"] = {
45728,
},
["Bodenblüte werfen"] = {
45729,
},
["Geschärfter Angelhaken"] = {
45731,
},
["Arkane Ketten: Kettenkanalisierung II"] = {
45735,
},
["Muhtoo sieht"] = {
45736,
},
["Feuerpfeil"] = {
45737,
45740,
45741,
},
["Abduction: Quest Complete (Force Cast)"] = {
45739,
},
["Kriegshymnenbanner aufstellen"] = {
45742,
},
["Kampfüberlegenheit"] = {
45743,
},
["It Was The Orcs, Honest!: Plant Banner Kill Credit"] = {
45744,
},
["Minikanone der Kriegshymnen"] = {
45745,
45747,
},
["Feuerpfeilexplosion"] = {
45746,
},
["Landmine der Kriegshymnen legen"] = {
45749,
45751,
45752,
45753,
45754,
45755,
45756,
45757,
},
["Landminenbarriere"] = {
45750,
},
["Kriegshymnenorcverkleidung"] = {
45759,
45760,
45762,
},
["Gewehrschuss"] = {
45761,
48623,
61353,
69509,
70092,
70095,
88580,
95522,
147990,
148309,
153974,
159085,
170121,
174412,
188164,
},
["Leerenzerschmettern"] = {
45765,
1246585,
1246731,
},
["Landminendetonation"] = {
45768,
},
["Strahlen des Sonnenbrunnens"] = {
45769,
},
["Seucheninfektion"] = {
45771,
46708,
186665,
},
["Cosmetic - Divine Shield Blue"] = {
45775,
},
["Salrands Strahl"] = {
45777,
},
["Teufelsfeuerspalt"] = {
45779,
},
["Beryllschilddetonator werfen."] = {
45780,
},
["Teufelsfeuerscheusal beschwören"] = {
45781,
46464,
174750,
},
["Finstere Spiegelung - Klon"] = {
45785,
},
["Ketten der Pein"] = {
45788,
332216,
332217,
332223,
332951,
365209,
365212,
365219,
365221,
365222,
366946,
366947,
369808,
},
["Beschwörungstestzauber"] = {
45789,
},
["Berylldetonator beschwören"] = {
45791,
},
["Fackel jonglieren (Sonstiges, langsam)"] = {
45792,
196714,
},
["Schiff rudern"] = {
45795,
},
["Beryllschildexplosion"] = {
45796,
},
["Orangefarbene Strahlung"] = {
45797,
45857,
},
["Custom 04 State"] = {
45798,
},
["Custom 05 State"] = {
45799,
},
["Custom 08 State"] = {
45800,
},
["Toter Soldat"] = {
45801,
},
["Entartung beschwören"] = {
45802,
235108,
},
["Custom Impact 06"] = {
45803,
},
["Custom Impact 07"] = {
45804,
},
["Entartung freilassen"] = {
45805,
45949,
},
["Fackel jonglieren (Sonstiges, mittel)"] = {
45806,
196716,
},
["Geißelkäfig öffnen"] = {
45807,
},
["Ketten von Har'koa"] = {
45808,
51577,
51579,
1261793,
1261794,
1261795,
},
["Salrands Schließkassette beschwören"] = {
45809,
},
["Cosmetic - Egg State"] = {
45814,
},
["Fackel jonglieren (Sonstiges, schnell)"] = {
45816,
196717,
},
["Plague Cauldron Beam"] = {
45820,
},
["Kriegsmeister der Eisbluttruppen"] = {
45822,
},
["Kriegsmeister der Turmstellung"] = {
45823,
},
["Westkriegsmeister der Frostwölfe"] = {
45824,
},
["Ring der blauen Flamme"] = {
45825,
},
["Ostkriegsmeister der Frostwölfe"] = {
45826,
},
["Marschall der Nordtruppen von Dun Baldar"] = {
45828,
},
["Marschall der Südtruppen von Dun Baldar"] = {
45829,
},
["Marschall der Steinbruchtruppen"] = {
45830,
},
["Marschall der Eisschwingentruppen"] = {
45831,
},
["Macht des blauen Drachenschwarms"] = {
45833,
224119,
},
["Hochmesas reinigende Samen"] = {
45834,
},
["Bixies Desinfektionspuder"] = {
45835,
},
["Blauen Drachen beschwören"] = {
45836,
384927,
},
["Stop the Plague/There's Something...: Kill Credit"] = {
45837,
},
["Immun gegen Drachen besitzen"] = {
45838,
},
["Vergeltung des blauen Drachenschwarms"] = {
45839,
},
["Ride Helmsman's Ship (Captain)"] = {
45841,
},
["Imprisoned Sorcerer (Quest Invis)"] = {
45842,
},
["Imprisoned Sorcerer (Detect Quest Invis)"] = {
45844,
},
["Frost Channelling"] = {
45846,
75427,
110492,
117435,
176071,
},
["Schild des Blauen"] = {
45848,
47314,
},
["Camera Shake - Tremor"] = {
45849,
69235,
155371,
},
["Ghoul Summons"] = {
45850,
45861,
},
["Cosmetic - Dragon's Breath"] = {
45852,
389126,
},
["Schlundloch untersuchen"] = {
45853,
},
["Gefangenen im Schlepptau"] = {
45854,
},
["Gasnova"] = {
45855,
},
["Atem: Tempo"] = {
45856,
49725,
},
["Atem: Revitalisieren"] = {
45860,
},
["Cosmetic - Incinerate to Random Target"] = {
45863,
},
["Seelengeschoss"] = {
45864,
72585,
182473,
182498,
260698,
260699,
264024,
306872,
329322,
352700,
357086,
426596,
1239732,
1247403,
1247404,
1294971,
1294972,
1311494,
1314108,
},
["Korrosion"] = {
45866,
70749,
70751,
202156,
313461,
406891,
406895,
406902,
406946,
407406,
407413,
407433,
407697,
407714,
407806,
419315,
419358,
434579,
439785,
},
["Talramas Soul Relay"] = {
45867,
},
["Periodic Random Lightning (20 yd, 1 sec)"] = {
45869,
386106,
},
["Arcane / Lightning Charge Power State"] = {
45870,
},
["Arcane / Lightning Charge Power State (0.1 scale)"] = {
45871,
},
["Reittier Hauptstatus"] = {
45873,
},
["Vom Reittier absteigen"] = {
45874,
},
["Kodo reiten"] = {
45875,
},
["Stampede"] = {
45876,
45901,
46384,
46385,
55218,
55219,
55220,
55221,
59823,
81022,
121818,
130201,
131538,
149957,
150912,
150914,
150917,
150948,
151357,
151358,
151359,
151361,
155247,
155248,
155416,
155531,
165622,
165625,
165631,
165635,
178875,
193923,
193924,
201430,
201591,
201594,
201610,
201631,
229696,
229697,
229698,
234053,
234060,
234488,
234490,
234491,
234496,
263587,
263590,
340416,
362410,
362411,
373347,
383825,
395217,
458365,
458368,
458377,
458384,
458387,
463578,
463579,
463580,
463582,
1250068,
1254944,
1258344,
1258345,
1262010,
1262064,
1262090,
1288472,
1288476,
1301392,
1301395,
},
["Kodo abliefern"] = {
45877,
},
["Wirklich böser Zwilling"] = {
45878,
},
["Bernsteinflöz zur Beryllspitze"] = {
45883,
},
["Brutallus' Todeswolke beschwören"] = {
45884,
},
["Flämmling"] = {
45887,
236884,
},
["Flämmlingfokus"] = {
45888,
},
["Flämmlingschlag"] = {
45889,
},
["Sengender Flämmling"] = {
45890,
},
["Finstere Spiegelung beschwören"] = {
45891,
},
["Finstere Spiegelung"] = {
45892,
},
["Finstere Spiegelung - Klasse"] = {
45893,
},
["Extra Damage Debuff"] = {
45899,
},
["Blutstoß"] = {
45902,
51285,
52374,
52377,
59130,
60945,
61696,
220890,
262683,
445791,
},
["Fackelzielauswahl"] = {
45907,
},
["Schild des Leidens"] = {
45908,
50329,
},
["Drachenfeuerball des Kriegsmagiers"] = {
45913,
},
["Seele zerreißen"] = {
45917,
45918,
82215,
82219,
82220,
82255,
330880,
},
["Getragene Flaggen entfernen"] = {
45919,
},
["Auf Getrys Quest"] = {
45924,
},
["Ahune - Summoning Rhyme Aura"] = {
45926,
},
["Freund beschwören"] = {
45927,
},
["Ahune - Summoning Rhyme Spell 1"] = {
45928,
},
["Ahune - Summoning Rhyme Spell 3"] = {
45929,
},
["Ahune - Summoning Rhyme Spell, make bonfire"] = {
45930,
},
["Gurgelboggels Schmuckstück öffnen"] = {
45932,
},
["Burbelgobbels Schmuckstück öffnen"] = {
45933,
},
["Finsteres Scheusal"] = {
45934,
45936,
45943,
45944,
},
["Cosmetic - Chain Lightning (Impact - Self only)"] = {
45935,
},
["Ahune - Summoning Visual 1"] = {
45937,
},
["Ahune - Summoning Visual 1.5"] = {
45938,
},
["Ahunes Beute beschwören"] = {
45939,
},
["Evanors Gefängnisketten"] = {
45940,
},
["Ahunes Beute beschwören, Geschoss"] = {
45941,
},
["Alluvius beschwören"] = {
45942,
},
["Ahune - Rutschiger Boden"] = {
45945,
},
["Ausgerutscht!"] = {
45946,
245008,
},
["Ausrutschen"] = {
45947,
110207,
134535,
142752,
},
["Ölfilm"] = {
45948,
50280,
52561,
467848,
},
["Diener 1 beschwören"] = {
45951,
},
["Diener 2 beschwören"] = {
45952,
},
["Diener 3 beschwören"] = {
45953,
},
["Ahunes Schild"] = {
45954,
},
["Begleiterdespawn Kontrollaura"] = {
45955,
},
["Der Allianz signalisieren"] = {
45956,
45958,
},
["Deserteur der Allianz begleiten"] = {
45957,
45961,
45981,
},
["Astralsturm"] = {
45959,
},
["Netherdampfblitz"] = {
45960,
},
["Blutsporenaura"] = {
45962,
},
["Deserteur der Allianz rufen"] = {
45963,
45975,
},
["Öffnung finden"] = {
45964,
},
["Geisterjägerstrahl"] = {
45967,
},
["Plane Spot Taken -> Potential Advance Message"] = {
45968,
},
["Plane Spot Available -> Potential Message"] = {
45969,
},
["Plane Check for Available"] = {
45970,
},
["Bodenraketen"] = {
45971,
74284,
131000,
},
["Bombenexplosion"] = {
45972,
65779,
69370,
166680,
273209,
275558,
},
["Flugmaschine des Stählernen Tores beschwören"] = {
45973,
},
["Portal öffnen"] = {
45976,
45977,
46811,
67864,
200596,
318897,
327154,
327625,
327626,
327627,
327628,
327629,
327630,
327631,
352404,
413969,
421205,
423825,
440131,
456358,
473417,
1239175,
1241170,
1247317,
1278761,
1293106,
},
["Leerenschildwache beschwören"] = {
45978,
45988,
},
["Elementarstrahl"] = {
45979,
},
["Fluchrekursive Transmaterieinjektion"] = {
45980,
},
["Summon Refugee Father"] = {
45982,
},
["Player Force Cast"] = {
45983,
46486,
},
["Warme Hände"] = {
45984,
},
["Flammende Berührung"] = {
45985,
},
["Sporenbraten"] = {
45986,
},
["Blutsporenschwäche"] = {
45987,
},
["Summon Void Sentinel Summoner Visual"] = {
45989,
},
["Öl sammeln"] = {
45990,
},
["Ölsammelbehälter beschwören"] = {
45991,
},
["Taxi - Amber Ledge to Beryl Point Platform"] = {
45992,
},
["Defendo Shot Beam"] = {
45993,
},
["Regelmäßiges Portal öffnen"] = {
45994,
},
["Blutsporenruin"] = {
45995,
45997,
46010,
},
["Dunkelheit"] = {
45996,
46268,
46269,
109413,
116575,
117701,
137382,
137393,
138682,
138683,
138684,
184674,
184682,
196718,
203130,
203131,
209426,
228383,
232006,
232007,
288557,
307807,
309906,
311657,
312160,
320420,
336254,
339511,
340334,
347403,
348426,
360163,
360167,
361628,
397309,
397310,
397311,
398130,
398131,
398132,
444413,
457443,
457504,
462021,
1271537,
1271605,
1271606,
1271649,
1271809,
1276793,
1277239,
1279379,
1279380,
},
["Regelmäßige Dunkelheit"] = {
45998,
},
["Vorrausgehender Effekt von Dunkelheit"] = {
45999,
},
["Finsteres Scheusal beschwören"] = {
46000,
46001,
46002,
46003,
46004,
46005,
46006,
264119,
474408,
1251778,
1251781,
},
["Dunkles Scheusal beschwören"] = {
46007,
46263,
},
["Negative Energie"] = {
46008,
46285,
46289,
230329,
},
["Regelmäßige negative Energie"] = {
46009,
46284,
},
["Oil Coat (small)"] = {
46011,
},
["Blutsporengift"] = {
46012,
},
["Lady Evanor beschwören"] = {
46013,
},
["Hochgeschleudert"] = {
46014,
412473,
430865,
},
["Schwarzer Strahl"] = {
46015,
46016,
72735,
},
["Schüttlo-Rüttlo beschwören"] = {
46017,
},
["Teleport: Spektralreich"] = {
46019,
},
["Teleport: Normales Reich"] = {
46020,
},
["Überlebenden von Kurbelzisch beschwören"] = {
46022,
},
["Der Ultraüberschallschrauber"] = {
46023,
},
["Robot Reprogrammed Kill Credit"] = {
46027,
},
["Player Force Cast - 55-D Collect-a-tron"] = {
46032,
},
["Umprogrammierten Samm-lo-Mat 55-D beschwören"] = {
46034,
},
["Berserker beschwören"] = {
46037,
46040,
83701,
},
["Furormagierin beschwören"] = {
46038,
46039,
},
["Blutelfen beschwören periodisch"] = {
46041,
},
["Blutelfen beschwören"] = {
46050,
},
["Fackelwurf (Landung)"] = {
46054,
},
["Erhöhter Zauberdurchschlag 43"] = {
46055,
},
["Player Force Cast - Defendo-tank 66D"] = {
46057,
},
["Umprogrammierten Beschützo-Panz 66D beschwören"] = {
46058,
},
["Erhöhter Zauberdurchschlag 40"] = {
46060,
},
["Player Force Cast - Scavenge-bot 004-A8"] = {
46062,
},
["Umprogrammierten Wühl-o-Bot 004-A8 beschwören"] = {
46063,
},
["Bernsteinflöz nach Kaltarra"] = {
46064,
},
["Player Force Cast - Scavenge-bot 005-B6"] = {
46065,
},
["Umprogrammierten Wühl-o-Bot 005-B6 beschwören"] = {
46066,
},
["Player Force Cast - Sentry Bot 57-K"] = {
46067,
},
["Umprogrammierten Späh-o-Bot 57-K beschwören"] = {
46068,
},
["Fackelwurftraining versagt"] = {
46070,
},
["Brut der Leere beschwören"] = {
46071,
},
["Wolfsköder platzieren"] = {
46072,
},
["Fackeln entfernen"] = {
46074,
46084,
},
["Wolfshaufen beschwören"] = {
46075,
},
["Archmage Evanor (Quest Invis)"] = {
46076,
},
["Schleier der Todeskultisten"] = {
46077,
},
["Rechtschaffene Vision"] = {
46078,
},
["Detect Archmage Evanor (Detect Quest Invis)"] = {
46079,
},
["Fackelfangtraining erfolgreich"] = {
46081,
46654,
},
["Juggle Torch (Catch, Quest Accepted)"] = {
46083,
},
["Fellimitat platzieren"] = {
46085,
},
["Periodischer Schattenpuls"] = {
46086,
},
["Schattenpuls"] = {
46087,
78649,
78650,
},
["Einzelgängerischen Flüchtling beschwören"] = {
46094,
},
["Zauberwut"] = {
46102,
},
["Midsummer - Ahune - Summon Minion, Lower"] = {
46103,
},
["Gefangen!"] = {
46104,
89318,
121970,
125822,
125824,
218191,
248883,
276755,
356336,
356340,
378456,
389570,
404192,
431950,
441928,
1214221,
1224385,
1226225,
1246301,
1246783,
1246979,
1248772,
1253155,
1263120,
1271084,
1287727,
},
["Fackelwurf (Schatten)"] = {
46105,
},
["Wunderheilbinokel XT68"] = {
46106,
},
["Gerechtomatbrille 3000"] = {
46107,
},
["Superheillinse 9000"] = {
46108,
},
["Mondmikroskopbrille"] = {
46109,
},
["Urgestimmte Brille"] = {
46110,
},
["Holobrille des Vernichters"] = {
46111,
},
["Blitzgeätzte Brille"] = {
46112,
},
["Volltrefferbrille v3.0"] = {
46113,
},
["Chaosprognosebrille"] = {
46114,
},
["Brille aus Hartkhorium"] = {
46115,
},
["Vieltotmacherbrille X44"] = {
46116,
},
["Torch Toss (Shadow), Fast"] = {
46117,
},
["Torch Toss (Shadow), Medium"] = {
46118,
},
["Segen der D.E.H.T.A."] = {
46119,
},
["Torch Toss (Shadow), Slow"] = {
46120,
},
["Torch Toss (Shadow), Self"] = {
46121,
},
["Ring der geschmiedeten Macht"] = {
46122,
},
["Ring des fließenden Lebens"] = {
46123,
},
["Band aus Hartkhorium"] = {
46124,
},
["Anhänger aus Sonnenfeuer"] = {
46125,
},
["Amulett des fließenden Lebens"] = {
46126,
},
["Halsreif aus Hartkhorium"] = {
46127,
},
["Sonnenfeuerhandlappen"] = {
46128,
},
["Hände des ewigen Lichts"] = {
46129,
},
["Sonnenfeuerrobe"] = {
46130,
},
["Robe des ewigen Lichts"] = {
46131,
},
["Lederhandschuhe der Sonne"] = {
46132,
},
["Pfeilmacherhandschuhe des Phönix"] = {
46133,
},
["Handschuhe der unsterblichen Dämmerung"] = {
46134,
},
["Sonnengetränkte Schuppenhandschuhe"] = {
46135,
},
["Lederbrustschutz der Sonne"] = {
46136,
},
["Umarmung des Phönix"] = {
46137,
},
["Knochenpanzer von Sonne und Schatten"] = {
46138,
},
["Sonnengetränkter Schuppenbrustschutz"] = {
46139,
},
["Sonnengesegnete Stulpen"] = {
46140,
},
["Kampffäuste aus Hartkhorium"] = {
46141,
},
["Sonnengesegnete Brustplatte"] = {
46142,
},
["Summon Minion Missile, Minion 2"] = {
46143,
},
["Kampfplatte aus Hartkhorium"] = {
46144,
},
["Kalte Ohrfeige"] = {
46145,
46198,
},
["[PH] Ahune  Spanky Hands"] = {
46146,
},
["Karen isst"] = {
46147,
},
["Energieblitz regelmäßig"] = {
46156,
},
["Zünder der D.E.H.T.A."] = {
46157,
46158,
},
["Piloteninsigne beschwören"] = {
46166,
},
["Planning for the Future: Create Snowfall Glade Pup Cover"] = {
46167,
},
["Abgestürzte Flugmaschine versenken"] = {
46171,
},
["Summon Visual"] = {
46172,
82452,
82954,
93318,
341718,
341729,
},
["Summon Minion Missile, Higher"] = {
46176,
},
["Alle Portale öffnen"] = {
46177,
},
["Transform Visual Missile"] = {
46178,
46208,
},
["Niederstoßen"] = {
46183,
79809,
79882,
87489,
89122,
101574,
362409,
},
["Unstable Living Flare Cosmetic"] = {
46196,
},
["X-51 Netherrakete"] = {
46197,
},
["X-51 Netherrakete X-TREM"] = {
46199,
},
["Mammoth Calf Credit"] = {
46200,
},
["Mammutfalle zerbrechen"] = {
46201,
},
["Goblinische Wettermaschine"] = {
46203,
},
["Transform Visual Missile Periodic"] = {
46205,
},
["Upper Deck - Reitrakete"] = {
46206,
},
["Entropius beschwören"] = {
46217,
},
["Brennende Zerstörung"] = {
46218,
47287,
},
["Tierblut"] = {
46221,
46222,
},
["Entropius Cosmetic Spawn"] = {
46223,
},
["TempSmite"] = {
46224,
},
["Cosmetic - Huge Explosion - Test"] = {
46225,
},
["Medaillon der Immunität"] = {
46227,
},
["Schwarzes Loch passiv"] = {
46228,
},
["Lodernde Höllenbestie beschwören"] = {
46229,
},
["Schwarzes Loch"] = {
46230,
46282,
62168,
62169,
64135,
138601,
138605,
169851,
172610,
183790,
186546,
186547,
229042,
229044,
371919,
371920,
371921,
419754,
419761,
419970,
419989,
420104,
420107,
420184,
1214719,
1222199,
1222274,
1222305,
1224400,
1230169,
1232987,
1233399,
1241228,
1246786,
1247807,
1262283,
1290082,
1296955,
1298741,
},
["Mammoth Calf Escort Credit"] = {
46231,
},
["Mammutwaises rufen"] = {
46232,
46233,
},
["Tierempathie"] = {
46234,
},
["Black Hole Visual 2"] = {
46235,
},
["Öffnung schließen"] = {
46236,
},
["Verwaistes Mammut davonschicken"] = {
46237,
},
["Singularität"] = {
46238,
171346,
171350,
171355,
186549,
1217454,
1217457,
},
["Töter der Teufelswache beschwören"] = {
46241,
},
["Black Hole Summon Visual"] = {
46242,
},
["Todesbringerin der Schattenschwerter beschwören"] = {
46245,
46246,
},
["Black Hole Summon Visual 2"] = {
46247,
},
["Wollmammutbullen reiten"] = {
46260,
},
["Periodische Zone der Leere"] = {
46262,
},
["Effekt der Zone der Leere"] = {
46264,
},
["Zone der Leere - visueller Ankündigungseffekt"] = {
46265,
},
["Mana verbrennen"] = {
46266,
46267,
},
["Oshu'gun Cloud Invisibility"] = {
46272,
},
["Spektrografische Multiphasenbrille"] = {
46273,
46808,
},
["Felshetzer reizen"] = {
46276,
},
["Schmerz bringen"] = {
46277,
46278,
336984,
},
["Multiphasenmessung vornehmen"] = {
46281,
},
["Razorthorn Pet Dismiss Heartbeat"] = {
46286,
},
["Teuflische Verteidigung"] = {
46287,
},
["Tentakelfeger"] = {
46290,
93708,
},
["Höllischer Atem"] = {
46292,
},
["Verhexen"] = {
46295,
51514,
53439,
66054,
76820,
82760,
89459,
93958,
97396,
126241,
133034,
134202,
168013,
173156,
178064,
190074,
192111,
196942,
197905,
210826,
210830,
210873,
211004,
211010,
211015,
211470,
215583,
219215,
219216,
219217,
219218,
219219,
247609,
260052,
262342,
262349,
262362,
269352,
269355,
269615,
270492,
271930,
274794,
277778,
277780,
277784,
277785,
278808,
278809,
290438,
309328,
309329,
313639,
332605,
336517,
343198,
361690,
1239172,
1256008,
1270766,
},
["K'irus Siegeshymne"] = {
46302,
},
["Wütende Vergeltung"] = {
46305,
},
["Splitter des Verdammnisfeuers erschaffen"] = {
46306,
},
["Scrying Orb Kill Credit"] = {
46307,
},
["Find Opening Impact Visual"] = {
46309,
},
["Kriegshellebarde fallenlassen"] = {
46310,
},
["NPC Juggle Torch (Catch)"] = {
46313,
},
["Ahune - Slippery Floor Ambient"] = {
46314,
1249156,
},
["Mammutansturm"] = {
46315,
},
["Donnerndes Brüllen"] = {
46316,
170625,
173585,
254872,
322093,
},
["Mammuttrampeln"] = {
46317,
55980,
457660,
},
["Captured Totem Credit Master"] = {
46318,
},
["Slippery Floor Ambient Periodic"] = {
46320,
},
["NPC Juggle Torch"] = {
46321,
102882,
102888,
},
["NPC Juggle Torch (Juggling)"] = {
46322,
},
["Captured Totem (Aux)"] = {
46323,
},
["NPC Juggle Torch (No Catch)"] = {
46325,
},
["NPC Juggle Torch II"] = {
46326,
},
["Captured Totem (Aux2)"] = {
46328,
},
["Sunwell Camera Bind Sight"] = {
46330,
},
["Trainer: Talente verlernen"] = {
46331,
},
["Flammenatem des Sonnenwendfestes"] = {
46332,
},
["Find Opening Beam End"] = {
46333,
},
["Nedar beschwören"] = {
46335,
},
["Beam Attack against Ahune"] = {
46336,
},
["Krabbenverkleidung"] = {
46337,
},
["Jenny beschwören"] = {
46338,
},
["Freudenfeuerverkleidung"] = {
46339,
},
["Getragene Kisten"] = {
46340,
},
["Find Opening Visual Trigger"] = {
46341,
},
["Kiste fallenlassen"] = {
46342,
},
["Zu den Höhlen der Zeit teleportieren"] = {
46343,
},
["Find Opening Visual Trigger (Channel)"] = {
46345,
},
["Unwiderstehlicher Köder"] = {
46346,
48580,
},
["Kreatur verlangsamen"] = {
46348,
},
["Gehärtetes Khorium verhütten"] = {
46353,
},
["Trigger Jenny Credit"] = {
46357,
},
["Give Jenny Credit"] = {
46358,
},
["Summon Ice Spear Bunny"] = {
46359,
},
["Eisspeerrückstoß"] = {
46360,
},
["Verstärktes Netz"] = {
46361,
},
["Give Emergency Kit"] = {
46362,
},
["Beam Attack against Ahune 2"] = {
46363,
},
["Anveenas Gefängnis"] = {
46367,
},
["Cenariushorn blasen"] = {
46368,
},
["Eisspeer beschwören"] = {
46369,
},
["Ice Spear Control Aura"] = {
46371,
},
["Ice Spear Target Picker"] = {
46372,
},
["Windsoul Totem Periodic"] = {
46373,
},
["Aura des Totems der Windseele"] = {
46374,
},
["Eine unschuldige Verkleidung: Quest beendet"] = {
46375,
},
["Luftseele"] = {
46376,
},
["Totem Kill Credit"] = {
46377,
},
["Windsoul Credt"] = {
46378,
},
["Totem der Windseele aufstellen"] = {
46379,
},
["Summon Minion Missile, Minion 3"] = {
46382,
},
["Cenarius Betäubung"] = {
46383,
},
["Karibubalg gerben"] = {
46387,
},
["Macht des östlichen Turms der Frostwölfe"] = {
46388,
},
["Macht der Frostwölfe"] = {
46389,
350607,
},
["Ehre der Sturmlanzen"] = {
46390,
46391,
},
["Brutaler Angriff"] = {
46393,
98507,
201139,
201141,
},
["Eisbombardement"] = {
46396,
},
["Eisbombarde"] = {
46397,
46398,
},
["Energietransfer"] = {
46399,
217933,
263336,
263349,
263350,
311264,
311265,
450631,
1236240,
1236243,
1236252,
},
["Dampfwaffe"] = {
46400,
},
["Cosmetic - Cannon Impact"] = {
46401,
78227,
},
["Ahune taucht wieder auf"] = {
46402,
},
["Spiegelnder Dämmerstein"] = {
46403,
},
["Kraftvoller Talasit"] = {
46405,
},
["Bitterer Schlag"] = {
46406,
46887,
60542,
},
["Minion 2 Beam, Self Root"] = {
46408,
},
["Anveena Energieentzug"] = {
46410,
},
["Ahune Selbstbetäubung"] = {
46416,
},
["Master the Storm: Storm Tempest On Health Range"] = {
46417,
},
["Master the Storm: Storm Tempest Kill Credit"] = {
46418,
},
["Cosmetic - Explosion"] = {
46419,
60081,
64079,
76841,
290828,
290829,
294893,
},
["Ereignis - ENDE"] = {
46420,
},
["Ereignis - Schamanen finden Öffnung"] = {
46421,
},
["Ereignis - Schamanen suchen Öffnung"] = {
46422,
},
["Verschneit"] = {
46423,
},
["Macht des Sturms"] = {
46424,
46432,
266162,
266479,
266480,
274824,
285247,
285434,
285435,
304889,
304890,
385793,
},
["Knurri"] = {
46425,
},
["Schnapp"] = {
46426,
},
["Weakness to Lightning: Quest Accept Force Cast"] = {
46429,
},
["Gesundheit abstimmen"] = {
46430,
59413,
},
["Rückstoß und Schnee"] = {
46433,
},
["Display Transport Globe"] = {
46439,
},
["Dunkler Blitz"] = {
46442,
49668,
59004,
170784,
},
["Weakness to Lightning: Kill Credit Direct to Player"] = {
46443,
},
["Weakness to Lightning: Cast on Master Script Effect"] = {
46444,
},
["Weakness to Lightning: Kill Credit from Pet"] = {
46445,
},
["Weakness to Lightning: Cancel Power of the Storm Aura"] = {
46446,
},
["Portaleffekt: Unteres Naxxanar"] = {
46447,
},
["Portal Effect: Upper Naxxanar"] = {
46448,
47277,
},
["Portal Effect: Temple City"] = {
46449,
},
["Portal: Unteres Naxxanar"] = {
46450,
},
["Portal: Oberes Naxxanar (Horde)"] = {
46451,
},
["Portal: Tempelstadt En'kilah"] = {
46452,
},
["Eishagelunterkühlung"] = {
46458,
46576,
},
["Mal der Assassine"] = {
46459,
143480,
145561,
},
["Hailstone Chill, Internal"] = {
46465,
},
["Teleportieren und verwandeln"] = {
46473,
},
["Anveenas Opferung"] = {
46474,
},
["Beschützer der Sonnenklingen aktivieren"] = {
46475,
},
["Beschützer der Sonnenklingen aktiviert"] = {
46476,
},
["Naxxanar Beam 1"] = {
46477,
},
["Krankheitspuffer"] = {
46481,
},
["Naxxanar Beam 2"] = {
46482,
},
["Ansteckende Krankheit"] = {
46483,
46484,
},
["Großmutters Seelenfänger"] = {
46485,
},
["Gnomenseele beschwören"] = {
46488,
},
["Naxxanar Beam 3"] = {
46521,
},
["Unterkühlende Explosion"] = {
46541,
},
["Unterkühlende Aura"] = {
46542,
46885,
236589,
236590,
373817,
395953,
},
["Wagen beschwören"] = {
46545,
116478,
116479,
170370,
286221,
},
["Interdimensionalen Refabrikator aktivieren"] = {
46547,
},
["Hinwegfegen"] = {
46548,
46566,
181305,
185780,
187165,
187167,
236367,
236368,
},
["Chill, Internal Shifter"] = {
46549,
},
["Weakness to Lightning: On Quest Complete"] = {
46550,
},
["Tötender Schuss"] = {
46557,
},
["Lichtgestalt"] = {
46565,
1241878,
1244536,
},
["Windpuffer"] = {
46568,
138764,
286540,
},
["[DND] Ribbon Pole Dancer XP"] = {
46570,
},
["Korn verbrennen"] = {
46574,
},
["Korn von Fernhain beschwören"] = {
46575,
},
["Verwundet"] = {
46577,
77619,
96691,
97424,
119812,
120151,
130763,
145350,
146635,
148128,
186049,
191483,
197704,
198115,
200536,
208619,
214528,
219413,
224111,
224547,
227009,
233061,
253801,
255521,
255800,
258141,
282382,
284887,
284888,
300342,
303714,
316842,
330726,
342271,
346304,
354060,
355453,
373659,
376708,
400221,
400363,
405388,
406717,
411116,
413064,
413065,
413066,
421805,
423371,
425050,
429895,
430252,
431433,
432546,
439663,
449762,
450011,
450014,
457023,
463181,
464179,
464180,
469737,
471685,
1213275,
1213280,
1225980,
1231078,
1232107,
1232120,
1237385,
1241225,
1254652,
1254653,
1254654,
1267027,
1277862,
1289046,
1300800,
1300807,
1301648,
1301650,
1303807,
},
["Todeskälte"] = {
46578,
46579,
46629,
46662,
204080,
204085,
233395,
},
["Cosmetic - Eat"] = {
46581,
394615,
},
["Cosmetic - Drink"] = {
46583,
70620,
},
["Beinahe tot"] = {
46586,
},
["Eisspeer"] = {
46588,
304235,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Heroische Contenance"] = {
46591,
},
["Unteroffizier von Ahune beschwören"] = {
46592,
},
["Wisp Flight Missile and Beam"] = {
46593,
},
["Summon Ice Stone Lieutenant, Trigger"] = {
46595,
},
["Ewiger Schild"] = {
46596,
},
["Ewiger Erdsturmdiamant"] = {
46597,
},
["Ride Vehicle Hardcoded"] = {
46598,
86319,
125095,
125684,
292280,
305112,
471444,
},
["Phönixküken"] = {
46599,
179160,
},
["Glimmendes Himmelsfeuermana"] = {
46600,
},
["Glimmender Himmelsfeuerdiamant"] = {
46601,
},
["Force Wisp Flight Missile"] = {
46603,
},
["Tillinghast's Plague Canister Dummy"] = {
46606,
},
["Drachenharpune"] = {
46607,
156973,
},
["Rotes Drachenblut"] = {
46620,
},
["Worg Taxi"] = {
46621,
},
["Ahunes Beute beschwören, heroisch"] = {
46622,
46623,
},
["Green Tendril Beam"] = {
46624,
},
["Flügelfeger"] = {
46625,
46626,
46627,
373725,
373734,
373737,
},
["Schneller weißer Falkenschreiter"] = {
46628,
},
["Worg reiten"] = {
46631,
},
["Eis brechen"] = {
46637,
46638,
47030,
204710,
},
["Player Dummy to Blue Drake"] = {
46641,
},
["5.000 Gold"] = {
46642,
},
["Frostsichel"] = {
46643,
207230,
283556,
372331,
1230930,
1230933,
1237388,
1237652,
},
["Begleiterloyalität- und -Glück maximieren"] = {
46649,
},
["Hintertür bei Brutallus öffnen"] = {
46650,
46652,
},
["Höllschreis Champion"] = {
46655,
46656,
},
["Evakuierter der Taunka'le"] = {
46657,
46658,
},
["Flüchtling rufen"] = {
46659,
46667,
},
["Fämmling gelöscht"] = {
46660,
},
["Riesiger Schneeball"] = {
46661,
},
["Zufallsaktion Flüchtling"] = {
46663,
46669,
},
["Cosmetic - Portal Beam"] = {
46664,
},
["Nexus Portal Beam"] = {
46665,
},
["Jippie!"] = {
46668,
98842,
467481,
},
["Transborea Monster"] = {
46670,
},
["Capture Trigger"] = {
46673,
},
["Überwältigt"] = {
46675,
75039,
144843,
144863,
150707,
314630,
429099,
445836,
451896,
1227181,
1240101,
1252645,
1252695,
1266468,
},
["Durch Transborea abgeschlossen"] = {
46676,
},
["Flüchtling erreicht Drachenöde"] = {
46677,
},
["Drake Vomit, Periodic"] = {
46678,
},
["Cosmetic - Low Poly Blue Fire"] = {
46679,
},
["Verkohlter Bärenkebab"] = {
46684,
},
["Borean Tundra - Quest - Thassarian Flay"] = {
46685,
},
["Gezähmten Sphärenjäger erschaffen"] = {
46686,
},
["Saftiger Bärenburger"] = {
46688,
},
["Flamme von Silbermond erschaffen"] = {
46689,
},
["Flamme der Exodar erschaffen"] = {
46690,
},
["Schlupfdrachling überwältigt"] = {
46691,
},
["Flüchtlingsdespawn"] = {
46692,
},
["Auren entziehen"] = {
46693,
84680,
},
["Seelenteilung"] = {
46695,
},
["Drake Turn-in"] = {
46696,
},
["Raketenstiefel Xtrem-Lite"] = {
46697,
},
["Benötigt keine Munition"] = {
46699,
},
["Zerbrechen"] = {
46700,
132414,
132415,
132416,
132417,
132418,
132419,
132420,
132421,
144229,
151482,
170648,
173533,
179579,
186538,
187068,
210028,
210989,
217073,
220045,
220046,
220047,
232182,
234177,
249518,
252320,
317649,
366402,
433080,
434651,
468979,
468989,
468991,
468995,
470973,
1262624,
},
["Drake Completion Ping"] = {
46702,
},
["Völlige Verbrennung"] = {
46703,
},
["Raelorasz Feuerball"] = {
46704,
},
["Zerstöre alle Drachen"] = {
46707,
},
["Hat alle Fackelquests abgeschlossen"] = {
46709,
},
["Flag setzen: Alle Quests zum Zurückbringen der Fackeln abgeschlossen"] = {
46711,
},
["Metalle transmutieren"] = {
46713,
},
["Elemente transmutieren"] = {
46714,
},
["Edelsteine transmutieren"] = {
46715,
},
["Sphärenjägerbegleiter"] = {
46716,
},
["Fledermausbegleiter"] = {
46717,
},
["Eberbegleiter"] = {
46718,
46758,
},
["Aasvogelbegleiter"] = {
46719,
},
["Katzenbegleiter"] = {
46720,
},
["Drachenfalkenbegleiter"] = {
46721,
},
["Netherrochenbegleiter"] = {
46722,
},
["Raubvogelbegleiter"] = {
46723,
},
["Raptorenbegleiter"] = {
46724,
67424,
67426,
},
["Felshetzerbegleiter"] = {
46725,
},
["Skorpidbegleiter"] = {
46726,
},
["Schlangenbegleiter"] = {
46727,
},
["Spinnenbegleiter"] = {
46728,
},
["Windnatternbegleiter"] = {
46729,
},
["Wolfsbegleiter"] = {
46730,
325767,
},
["Cosmetic - Punch"] = {
46731,
},
["Tapcheck"] = {
46732,
46733,
},
["Spank - Knock To"] = {
46734,
},
["Spank - Force Bunny To Knock You To"] = {
46735,
},
["Wunschwetter"] = {
46736,
46737,
46738,
46739,
46740,
},
["Fackel schleudern"] = {
46747,
},
["Teleportaura"] = {
46750,
},
["Borean Tundra - Quest - Transform to Valanar"] = {
46753,
},
["Fraktion - Selbsthass (10 Sek.)"] = {
46761,
},
["Arkanes Gefängnis schieben"] = {
46764,
},
["Cosmetic - Underwater Blood"] = {
46767,
},
["Schlafender Soldat"] = {
46769,
},
["Flüssiges Feuer der Elune"] = {
46770,
},
["Sengflamme"] = {
46771,
},
["Planning for the Future: Create Snowfall Glade Pup"] = {
46773,
},
["Figur - Himmelsschildkröte"] = {
46775,
},
["Figur - Khoriumeber"] = {
46776,
},
["Figur - Purpurschlange"] = {
46777,
},
["Figur - Schattensangpanther"] = {
46778,
},
["Figur - Gischtalbatros"] = {
46779,
},
["Himmelsschildkröte"] = {
46780,
},
["Khoriumeber"] = {
46782,
},
["Purpurschlange"] = {
46783,
},
["Schattensangpanther"] = {
46784,
},
["Gischtalbatros"] = {
46785,
48983,
},
["Ahunes Geisterverkleidung"] = {
46786,
},
["Blauer Kraftfokus"] = {
46789,
},
["Slay Loguhn: Quest Complete"] = {
46791,
},
["Slay Loguhn: Quest Completion Script"] = {
46792,
},
["Kraftfokus aktivieren"] = {
46793,
},
["Irdener Ring Allianz"] = {
46794,
},
["Irdener Ring Horde"] = {
46795,
},
["Blaues Flammenschild"] = {
46796,
},
["Quest - Borean Tundra - Set Explosives Cart"] = {
46797,
},
["Quest - Borean Tundra - Summon Explosives Cart"] = {
46798,
},
["Quest - Borean Tundra - Summon Explosives Cart - Fire"] = {
46799,
},
["Quest - Borean Tundra - Summon Scourge Burrower"] = {
46800,
},
["Portal von Shattrath öffnen"] = {
46801,
},
["Majestätischer Talasit"] = {
46803,
},
["Dunkles Feuerschild"] = {
46804,
},
["Madrigos Schwäche"] = {
46805,
},
["Madregos Transformation"] = {
46806,
},
["Ahunes Geist implodiert"] = {
46809,
},
["Frozen Core Gets Hit"] = {
46810,
},
["Taxi - Kaltarraklippe zum Transitusschild"] = {
46813,
},
["Kaltarra nach Transitus"] = {
46814,
},
["Brocken werfen"] = {
46815,
47005,
48431,
55811,
62245,
63484,
65966,
72768,
79671,
81632,
82394,
82546,
82547,
83946,
83947,
83948,
85589,
},
["Totem von Issliruk erschaffen"] = {
46816,
},
["Entropius rufen"] = {
46818,
},
["Entropius Körper"] = {
46819,
},
["Baum werfen"] = {
46820,
203400,
1276505,
},
["Flamme zu Licht"] = {
46821,
},
["Entflammen des Sonnenbrunnens!"] = {
46822,
71183,
},
["Madregos' Endaura"] = {
46823,
},
["Flame Warden Breadcrumb"] = {
46825,
},
["Flame Keeper Breadcrumb"] = {
46826,
},
["Großer Flammentänzer"] = {
46827,
},
["Kohlenpfannentanz, groß"] = {
46828,
},
["Ribbon Pole Firework and Flame Patch"] = {
46829,
},
["Ribbon Pole Firework Launcher Aura, Long"] = {
46830,
},
["Giftiges Mana"] = {
46831,
},
["Plötzliche Finsternis"] = {
46832,
},
["Zorn der Elune"] = {
46833,
202770,
202911,
202912,
202916,
202917,
211545,
211547,
241243,
281871,
365640,
373269,
394111,
},
["Restoration Regrowth Bonus"] = {
46834,
},
["Ribbon Pole Firework Launcher Aura"] = {
46835,
},
["Reiner Tod von Shattrath"] = {
46837,
46838,
},
["Blendendes Licht von Shattrath"] = {
46839,
46840,
},
["Flucht zur Insel von Quel'Danas"] = {
46841,
},
["Minion Despawner"] = {
46843,
},
["Ribbon Pole Firework"] = {
46847,
},
["Raelorasz' Leuchtfeuer"] = {
46849,
},
["Bonus für 'Heiliger Schock'"] = {
46851,
58000,
},
["Ribbon Pole Music"] = {
46852,
46896,
},
["Malygos in Kaltarra"] = {
46853,
},
["Teufelsfeuerportal"] = {
46875,
},
["Zum Apex teleportieren"] = {
46877,
46881,
},
["Summon Ice Spear Knockback Delayer"] = {
46878,
},
["Zum Sanktum der Hexe teleportieren"] = {
46879,
46883,
},
["Zum Sonnenbrunnenplateau teleportieren"] = {
46880,
46884,
},
["Ahunes Flasche beschwören"] = {
46888,
},
["Ahunes Sechserträger beschwören"] = {
46889,
},
["Error - Not While Mounted"] = {
46890,
},
["Ahunes Beute beschwören, Flaschen"] = {
46891,
},
["Ahunes Beute beschwören, heroisch, Flaschen"] = {
46892,
},
["Brockeneinschlag"] = {
46895,
47007,
80054,
139281,
},
["Drachenfeuerball"] = {
46900,
},
["Target Indicator (Cosmetic)"] = {
46901,
},
["Malygos Teleport"] = {
46902,
},
["Stamp Out Bonfire (Art Kit)"] = {
46903,
},
["Light Bonfire (Art Kit)"] = {
46904,
},
["Summon Collision Object"] = {
46905,
132606,
},
["Surge Needle Beam"] = {
46906,
},
["Teufelsportal"] = {
46907,
200599,
},
["Titanengriff"] = {
46917,
49152,
},
["Frostatem!"] = {
46926,
49886,
},
["Cosmetic - Tranquility"] = {
46928,
234571,
},
["Ruf des Flaschatauren"] = {
46929,
},
["Cosmetic - Arcane Force Shield (Blue)"] = {
46933,
},
["Cosmetic - Arcane Force Shield (Blue x2)"] = {
46934,
},
["Eisfischen"] = {
46935,
1294463,
377895,
},
["Check Flag Cap"] = {
46936,
46937,
},
["Blutgeifer"] = {
46940,
},
["OCW Silvermoon L70ETC Quest Complete NEW"] = {
46956,
},
["Cosmetic - Stun (Permanent)"] = {
46957,
54852,
68352,
68369,
1234700,
},
["Arcane Wyrm Beam"] = {
46960,
},
["Summon Ice Chest Bunny"] = {
46961,
},
["OCW Silvermoon L70ETC Dummy NEW"] = {
46962,
},
["Hemd werfen"] = {
46963,
69593,
},
["Kill Ice Chest Bunny"] = {
46964,
},
["Force Players to Kill Ice Chest Bunny"] = {
46965,
},
["Purple Banish State - Breath"] = {
46967,
},
["Ribbon Pole  Ground Flower"] = {
46969,
},
["OCW Silvermoon L70ETC On Quest Check"] = {
46970,
},
["Ribbon Pole  Ground Flower (Ring)"] = {
46971,
},
["Sommerflämmling beschwören"] = {
46972,
},
["OCW Silvermoon L70ETC Cheer"] = {
46974,
},
["Scheinwerfer"] = {
46975,
62165,
73292,
77589,
81431,
192463,
206309,
227148,
227927,
262517,
467730,
469446,
},
["Durch Schnee graben"] = {
46976,
46977,
},
["Quest - Borean Tundra - Dusk Taxi"] = {
46978,
},
["Untergetaucht bleiben"] = {
46981,
},
["Blitzkanonenschuss"] = {
46982,
},
["Cosmetic - Talk - Test"] = {
46990,
},
["Random Circumference Point Tree Trunk"] = {
46992,
},
["Random Circumference Point Tree Leaf"] = {
46993,
},
["Random Circumference Point Small Tree"] = {
46994,
},
["Quest - Tree Explosion FX Master"] = {
46995,
},
["Taunkaunsichtbarkeit"] = {
46996,
},
["Unsichtbarkeit der Taunka sehen"] = {
46997,
},
["Dragonblight Invisibility Master"] = {
46998,
},
["Dragonblight Invisibility Detect"] = {
46999,
},
["Giftige Dämpfe"] = {
47002,
110292,
110295,
142797,
162501,
162903,
176371,
176373,
176374,
270030,
},
["Brocken erschaffen"] = {
47003,
},
["Rote Feuerwerksrakete"] = {
47004,
},
["Boulder Toss Credit"] = {
47009,
},
["Blutschwur der Horde"] = {
47010,
},
["Force Cast Budd Summon"] = {
47011,
},
["Gabe der Riesen"] = {
47012,
},
["Budd beschwören"] = {
47013,
96605,
},
["Budds Aufmerksamkeitsspanne"] = {
47014,
},
["Verseuchter Rammstoß"] = {
47015,
47016,
},
["Taunkatransformation"] = {
47022,
47023,
47024,
},
["Aufmerksamkeitsspanne"] = {
47025,
},
["Budd Dummy 01"] = {
47027,
},
["Taunka gegenübertreten"] = {
47028,
},
["Taunka Einschwur"] = {
47029,
},
["Trolle fangen"] = {
47031,
},
["Budds Schleichen"] = {
47032,
},
["Verbündeter der Rotfänge"] = {
47033,
},
["Verbündeter der Frostpfoten"] = {
47034,
},
["Kaltgestellt"] = {
47035,
},
["Schneller Kriegselekk"] = {
47037,
},
["Tagebuch rekonstruieren"] = {
47039,
},
["Käfig zusammenbauen"] = {
47042,
},
["Flöte der Urtume"] = {
47043,
},
["Cosmetic - Confused State Visual (Big)"] = {
47044,
},
["Summon Bounty Hunter Cage"] = {
47045,
},
["Alchemistenstein des Wächters"] = {
47046,
},
["Alchemistenstein des Zauberers"] = {
47048,
},
["Alchemistenstein des Erlösers"] = {
47049,
},
["Alchemistenstein des Assassinen"] = {
47050,
},
["Kraftvoller Gischtsmaragd"] = {
47053,
},
["Beständiger Gischtsmaragd"] = {
47054,
},
["Tollkühner Pyrostein"] = {
47055,
},
["Spiegelndes Löwenauge"] = {
47056,
},
["Feurige Verführung"] = {
47057,
},
["Runenschlüsselstein"] = {
47058,
},
["Moonrest Highborne: Aggro Archer"] = {
47060,
},
["Prophezeiung der Runenplatten"] = {
47062,
47063,
47064,
},
["Feurige Verführung abbrechen"] = {
47065,
},
["Who Are They: Shadowy Initiate Kill Credit"] = {
47068,
},
["Who Are They: Shadowy Laborer Kill Credit"] = {
47069,
},
["Who Are They: Shadowy Advisor Kill Credit"] = {
47070,
},
["Blutschwur ersetzen"] = {
47093,
},
["Rifle the Bodies: Create Mage Hunter Personal Effects"] = {
47096,
},
["Teleporter der Sognadel"] = {
47097,
47324,
47325,
},
["Oacha'noas Zwang"] = {
47098,
},
["Jormungarbiss"] = {
47099,
56103,
},
["Sommerflämmling bekommt Rauchwerk"] = {
47104,
},
["Sommerflämmling Rauchwerk geben"] = {
47107,
},
["Energierückkopplung lösen"] = {
47108,
},
["Drakurus Bild beschwören"] = {
47110,
},
["Flämmling wächst"] = {
47114,
},
["Force Cast Summon Image of Drakuru"] = {
47117,
},
["Vergegenwärtigung von Drakuru"] = {
47118,
47150,
47317,
47406,
50440,
},
["Drakuru (Quest Invis)"] = {
47119,
},
["Funken von Ragnaros beschwören"] = {
47120,
},
["Strip Detect Drakuru"] = {
47122,
},
["Festflämmling beschwören"] = {
47123,
},
["Emotestatus: Schwimmen Rennen"] = {
47127,
},
["Glutwyrmkern"] = {
47128,
},
["Totemisches Leuchtfeuer"] = {
47129,
},
["Seismograph anwenden"] = {
47130,
},
["Leuchtfeuertotem"] = {
47131,
},
["Quest beendet"] = {
47134,
},
["Moonrest Highborne Beam to Arcanimus"] = {
47137,
},
["Keine Quest aber hat Fackelwurfaura"] = {
47143,
},
["[PH] Teleport: Valgarde -> Menethil"] = {
47144,
},
["[PH] Teleport to Theramore Dock"] = {
47145,
},
["[PH] Teleport: Stormwind -> Valiance Keep"] = {
47146,
},
["[PH] Teleport: Menethil -> Valgarde"] = {
47148,
},
["Script Cast Summon Image of Drakuru 02"] = {
47149,
},
["[PH] Teleport: Valiance Keep -> Stormwind"] = {
47151,
},
["[PH] Teleport: Valiance Keep -> Westguard"] = {
47152,
},
["[PH] Teleport: Westguard -> Valiance Keep"] = {
47153,
},
["Zerquetscht!"] = {
47154,
167348,
167357,
167847,
167862,
172129,
172130,
172131,
254876,
255828,
255833,
446139,
460430,
460643,
},
["[PH] Teleport: Durotar -> Warsong Hold"] = {
47155,
},
["[PH] Teleport: Warsong Hold -> Durotar"] = {
47156,
},
["[PH] Teleport: Vengeance Landing -> Warsong Hold"] = {
47157,
},
["[PH] Teleport: Warsong Hold -> Vengeance Landing"] = {
47158,
},
["Tu'u'gwars Köder"] = {
47159,
},
["[PH] Teleport: Tirisfal -> Vengeance Landing"] = {
47160,
},
["[PH] Teleport: Vengeance Landing -> Tirisfal"] = {
47161,
},
["[PH] Teleport: Unu'pe -> Moa'ki"] = {
47162,
},
["[PH] Teleport: Moa'ki -> Unu'pe"] = {
47163,
},
["[PH] Teleport: Moa'ki -> Kamagua"] = {
47164,
},
["[PH] Teleport: Kamagua -> Moa'ki"] = {
47165,
},
["Erntesammler konvertieren"] = {
47166,
},
["Konvertierten Sammler beschwören"] = {
47167,
},
["Force Prison (Blue)"] = {
47169,
},
["Leviroth aufspießen"] = {
47170,
},
["Brewfest - Dark Iron Attack - Assign Kill Credit"] = {
47171,
},
["Cosmetic - Underwater Blood (no sound)"] = {
47172,
},
["Brewfest - Dark Iron Attack - Intro -  Assign Kill Credit"] = {
47173,
},
["Eistroll infizieren"] = {
47176,
},
["Plague Effect Self"] = {
47178,
},
["Mr. Floppy wird Mittagessen"] = {
47184,
},
["Spirituelle Einsicht"] = {
47189,
},
["~[UNUSED]Toalu'u's Spiritual Incense~"] = {
47190,
},
["Ankokeln"] = {
47207,
},
["Burninate Kill Credit"] = {
47208,
},
["Nach Futter graben"] = {
47209,
47210,
47211,
},
["Welpen beschwören"] = {
47212,
91297,
93679,
211475,
296120,
},
["Wildschneehasen beschwören"] = {
47213,
},
["Ankokeleffekt"] = {
47214,
},
["Runeninfusion"] = {
47215,
48846,
},
["Durchbohrende Fänge"] = {
47216,
330391,
392053,
392054,
461850,
},
["Schäumende Wut"] = {
47217,
66759,
86872,
111405,
182666,
228174,
278143,
},
["Zum Teleport freigegeben"] = {
47219,
},
["Ribbon Pole Channel Trigger ERROR msg"] = {
47227,
},
["Übungsfallschirm von Kurbelzisch"] = {
47228,
},
["Macks dunklen Grog erschaffen"] = {
47244,
},
["Köttel"] = {
47254,
47255,
},
["Brennender Brief"] = {
47256,
},
["Gefängnis der Anub'ar"] = {
47272,
},
["Eisnebels Gefängnis"] = {
47273,
},
["Lurid beschwören"] = {
47276,
},
["Portaleffekt: Unteres Naxxanar (Allianz)"] = {
47278,
},
["Borean Tundra - Quest - Last Rites Credit"] = {
47279,
},
["Glänzendes Glas"] = {
47280,
},
["Oacha'noas Tsunami"] = {
47281,
},
["Qualmen"] = {
47285,
60935,
193209,
193210,
195188,
219589,
219594,
238150,
253018,
335099,
343642,
343646,
464538,
},
["Bier runterkippen"] = {
47290,
},
["Schwarzes Blut von Yogg-Saron sammeln"] = {
47291,
},
["Auge der Propheten erschaffen"] = {
47293,
},
["Draknidenspinnen beschwören"] = {
47302,
},
["Eindringling der Anub'ar beschwören"] = {
47303,
},
["Schlachtstandarte des Kriegshymnenklans"] = {
47304,
},
["Mächtige Sprengladung"] = {
47305,
47306,
},
["Strip Detect Drakuru 02"] = {
47308,
},
["Quest - Jormungar Explosion Summon Object"] = {
47309,
47924,
47925,
},
["Düsterbräus Entwaffnen"] = {
47310,
47407,
47409,
47411,
},
["Quest - Jormungar Explosion Spell Spawner"] = {
47311,
},
["Jormungarfleisch beschwören"] = {
47315,
},
["Script Cast Summon Image of Drakuru 03"] = {
47316,
},
["Verletztes Mammut beschwören"] = {
47318,
},
["Toss Boulder 2"] = {
47320,
},
["Dragonblight Test Spell 01"] = {
47321,
},
["Generic Dummy  - (10y) - LAB"] = {
47323,
},
["Gegenstand erschaffen - Übungsfallschirm von Kurbelzisch"] = {
47326,
},
["TAR Pedestal - Armor, Cloth & Leather"] = {
47327,
},
["Direkter Treffer!"] = {
47328,
},
["Runenzwang"] = {
47329,
},
["Giant Aura (Visual)"] = {
47330,
},
["Hat Bier der dunklen Schankmaid"] = {
47331,
},
["Toss Boulder 3"] = {
47332,
},
["Ersten Krug schicken"] = {
47333,
176346,
},
["Ley Line Beam (no cast kit)"] = {
47334,
},
["Cyclone Impact Visual (Blue)"] = {
47335,
},
["Bombereskorte von Kurbelzisch beschwören"] = {
47337,
},
["Fallschirm von Kurbelzisch Teleportziel"] = {
47338,
},
["Zweiten Krug schicken"] = {
47339,
},
["Betäubung der dunklen Schankmaid"] = {
47340,
},
["Zweiten Krug anfragen"] = {
47344,
},
["Bier der dunklen Schankmaid erschaffen"] = {
47345,
},
["Arkanes Feld"] = {
47346,
},
["TAR Pedestal - Accessories"] = {
47347,
},
["TAR Pedestal - Enchantments"] = {
47348,
},
["TAR Pedestal - Gems"] = {
47349,
},
["TAR Pedestal - General Goods"] = {
47350,
},
["TAR Pedestal - Armor, Mail & Plate"] = {
47351,
},
["TAR Pedestal - Glyph, Cloth & Leather"] = {
47352,
},
["TAR Pedestal - Glyph, Mail & Plate"] = {
47353,
},
["TAR Pedestal - Weapons"] = {
47354,
},
["TAR Pedestal - Arena Organizer"] = {
47355,
},
["TAR Pedestal - Beastmaster"] = {
47356,
},
["TAR Pedestal - Paymaster"] = {
47357,
},
["TAR Pedestal - Teleporter"] = {
47358,
},
["TAR Pedestal - Trainer, Druid"] = {
47359,
},
["TAR Pedestal - Trainer, Hunter"] = {
47360,
},
["TAR Pedestal - Trainer, Mage"] = {
47361,
},
["TAR Pedestal - Trainer, Paladin"] = {
47362,
},
["TAR Pedestal - Trainer, Priest"] = {
47363,
},
["TAR Pedestal - Trainer, Rogue"] = {
47364,
},
["TAR Pedestal - Trainer, Shaman"] = {
47365,
},
["TAR Pedestal - Trainer, Warlock"] = {
47366,
},
["TAR Pedestal - Trainer, Warrior"] = {
47367,
},
["TAR Pedestal - Fight Promoter"] = {
47368,
},
["Krugkontrollaura"] = {
47369,
},
["Krugziel"] = {
47370,
176341,
},
["Bier der dunklen Schankmaid"] = {
47371,
47376,
47377,
},
["Krugschaum"] = {
47372,
},
["Dusk Shaman Ritual State"] = {
47373,
},
["Steuerungsring des Leylinienfokus"] = {
47374,
},
["Düsterbräus Diener beschwören"] = {
47375,
},
["Ruhm der Vorfahren"] = {
47378,
},
["Eisnebels Segen"] = {
47379,
},
["Eisnebel Sprung"] = {
47380,
},
["Reagent Check (Frozen Mojo)"] = {
47381,
},
["Maulwurfmaschine von Thor Modan beschwören"] = {
47384,
47385,
},
["Reagent Check (Zim'Bo's Mojo)"] = {
47386,
},
["Angreifer der Eisenzwerge beschwören"] = {
47387,
},
["Reagent Check (Desperate Mojo)"] = {
47389,
},
["The Focus on the Beach: Ley Line Focus Bunny Beam"] = {
47390,
},
["Information über Leylinien"] = {
47391,
47473,
47636,
},
["The Focus on the Beach: Quest Complete"] = {
47392,
},
["The Focus on the Beach: Quest Completion Script"] = {
47393,
},
["Kuruns Segen"] = {
47394,
},
["Eisnebel Unsichtbarkeit"] = {
47395,
},
["Unsichtbarkeit der Eisnebel sehen"] = {
47396,
},
["Hülse beschwören"] = {
47400,
},
["Eisnebels Gefängnis öffnen"] = {
47402,
},
["Strip Detect Drakuru 03"] = {
47403,
},
["Thor Modan Mole Machine (Alt)"] = {
47404,
},
["Script Cast Summon Image of Drakuru 04"] = {
47405,
},
["Reagent Check (Sacred Mojo)"] = {
47408,
},
["Trigger Thor Modan Mole"] = {
47410,
},
["Gefängnis der Anub'ar aufschließen"] = {
47412,
},
["Summon Fizzcrank Bomber Flyby 01"] = {
47413,
},
["Summon Fizzcrank Bomber Flyby 02"] = {
47414,
},
["Gefrierender Atem"] = {
47415,
57477,
64640,
64649,
154524,
166636,
223084,
374112,
374166,
374169,
374170,
397048,
415054,
415055,
466560,
},
["Agmar Invisibility"] = {
47417,
},
["Agmars Unsichtbarkeit"] = {
47418,
},
["Atem des Frostwyrm"] = {
47420,
47421,
174092,
},
["Kriegsreiter der Kor'kron herbeirufen"] = {
47423,
},
["Schwadronskommandant der Kor'kron"] = {
47424,
},
["Frost Wyrm Hunter Visual"] = {
47428,
},
["Unverdaulich"] = {
47430,
},
["Jormungarbrut einfangen"] = {
47431,
},
["Rache des Minenarbeiters"] = {
47432,
},
["Der große Blaue"] = {
47434,
47438,
},
["Ätzenden Speichel abkratzen"] = {
47435,
},
["Ruin der Seuchenbestien"] = {
47441,
63507,
},
["Steckt im Fass!"] = {
47442,
51413,
},
["Verseuchtes Kreischen"] = {
47443,
47444,
},
["Kommt aus dem Fass"] = {
47445,
},
["Ätzender Speichel"] = {
47447,
47611,
242033,
256362,
276945,
276946,
294552,
294553,
308932,
1237245,
},
["Auferstandener Ghul Spawn"] = {
47448,
},
["Gefangene Jormungarbrut"] = {
47451,
},
["Ritualkanalisierung des Dämmerschamanen"] = {
47452,
},
["Kämpfer von Kurbelzisch beschwören"] = {
47453,
},
["Feldarztpack"] = {
47454,
},
["Stammesmitglied der Tuskarr beschwören"] = {
47455,
},
["Worgen Transform Spell"] = {
47456,
},
["Worgen Transform - Male"] = {
47457,
},
["Worgen Transform - Female"] = {
47458,
},
["Blue Force Shield State"] = {
47459,
},
["Pilot von Kurbelzisch steigt aus"] = {
47460,
},
["Rune-Weaver Channel"] = {
47463,
},
["Auferstandener Ghul Selbstbetäubung"] = {
47466,
},
["Steuerungsamulett des Leylinienfokus"] = {
47469,
},
["Atop the Woodlands: Ley Line Focus Bunny Beam"] = {
47472,
},
["Strangulieren"] = {
47476,
51131,
55314,
55334,
66018,
265639,
320601,
1306144,
},
["Nagen"] = {
47481,
91800,
116069,
260563,
263856,
295953,
346848,
},
["Zusammenkauern"] = {
47484,
83010,
91838,
},
["Mole Machine Port Schedule"] = {
47489,
},
["Siphon Life Visual"] = {
47503,
},
["Summon Mole Machine PoV Bunny"] = {
47512,
},
["Maulwurfmaschine beschwören"] = {
47514,
62899,
62919,
265404,
267935,
267936,
},
["Göttliche Aegis"] = {
47515,
47753,
},
["Maulwurfmaschine verstecken"] = {
47521,
},
["Mole Machine Port to Grim Guzzler"] = {
47523,
},
["Dämonen spüren"] = {
47524,
},
["Gedankenfrost"] = {
47528,
53550,
173047,
282151,
283490,
413672,
},
["Borke der Wanderer"] = {
47530,
},
["Camera Shake - Small"] = {
47533,
105196,
143583,
203288,
203289,
203746,
},
["Vor Angst erstarren"] = {
47534,
54196,
72321,
342900,
},
["Euphorie"] = {
47536,
1256849,
1256851,
1256853,
1257067,
1257068,
1257128,
1286687,
1286688,
},
["Sühne"] = {
47540,
47666,
47750,
47757,
47758,
54518,
54520,
66097,
66098,
69905,
69906,
71139,
163290,
163291,
165721,
171130,
171131,
172098,
172099,
175944,
176067,
176472,
176474,
186499,
186720,
186723,
186724,
196997,
196998,
197419,
198070,
222410,
222411,
222416,
234607,
234611,
241463,
241466,
262878,
262879,
270501,
279093,
279094,
279095,
279096,
279097,
279098,
281469,
284578,
284588,
284593,
284594,
284595,
284596,
286440,
286441,
286461,
315418,
315419,
331836,
346703,
1232567,
1232571,
},
["Macht ziehen"] = {
47542,
48508,
48627,
269116,
332372,
332373,
332376,
332387,
332388,
332403,
332432,
332433,
},
["Gefrorenes Gefängnis"] = {
47543,
47854,
287496,
},
["Utgarde Pinnacle Gauntlet Periodic"] = {
47546,
},
["Utgarde Pinnacle Gauntlet Effect"] = {
47547,
},
["Borke der Wanderer erschaffen"] = {
47550,
},
["Eiswolke"] = {
47563,
47574,
47579,
47593,
47594,
60020,
},
["Runenwaffe verstärken"] = {
47568,
89831,
172986,
317230,
392962,
392963,
1230959,
1231100,
},
["Strengthen the Ancients: On Interact Dummy to Woodlands Walker"] = {
47575,
},
["Dispersion"] = {
47585,
52770,
65544,
79811,
83078,
83087,
88097,
88098,
88100,
88101,
120044,
123610,
129042,
129043,
156868,
164444,
165766,
173206,
201250,
201251,
201257,
326890,
373016,
397275,
397276,
397278,
},
["Zu Eis erstarrt"] = {
47589,
47591,
76894,
78177,
79335,
127416,
134334,
136892,
143775,
143776,
143777,
159257,
159283,
159350,
185114,
185115,
185116,
206603,
207074,
276748,
285704,
285708,
287159,
287490,
288004,
289963,
289964,
290089,
290090,
314884,
372517,
373022,
373593,
373933,
374401,
389203,
391446,
397912,
458741,
1235682,
1255497,
1285777,
1287413,
1303635,
},
["Freezing Cloud Periodic (Left)"] = {
47590,
},
["Freezing Cloud Periodic (Right)"] = {
47592,
},
["Cosmetic - Tecahuna Spirit Beam"] = {
47601,
},
["Uralten König der Drakkari beschwören"] = {
47602,
},
["Gavrocks Runenbrecher"] = {
47604,
},
["Atop the Woodlands: Quest Complete"] = {
47614,
},
["Atop the Woodlands: Quest Completion Script"] = {
47615,
},
["Wildtierimpfung"] = {
47627,
47628,
},
["Tecahunas Giftspucken"] = {
47629,
},
["Steuerungstalisman des Leylinienfokus"] = {
47634,
},
["The End of the Line: Ley Line Focus Bunny Beam"] = {
47635,
},
["The End of the Line: Quest Complete"] = {
47637,
},
["The End of the Line: Quest Completion Script"] = {
47638,
},
["Spirit Particles (purple), super big"] = {
47651,
},
["Snowfall Elk Credit"] = {
47664,
},
["Arctic Grizzly Credit"] = {
47665,
},
["Gortok erwecken"] = {
47669,
47670,
},
["Mächtige Ausdauer"] = {
47672,
},
["Move Bind Sight"] = {
47673,
},
["Auf Kontrollkonsole zugreifen"] = {
47674,
},
["Kürzlich geimpft"] = {
47675,
},
["Maulwurfmaschine landet"] = {
47676,
},
["Jormungar Tunnel Passive"] = {
47677,
},
["Eisbohren"] = {
47678,
},
["Aggro Ancient Drakkari"] = {
47681,
},
["Rune Credit 1"] = {
47682,
},
["Rune Credit 2"] = {
47683,
},
["Rune Credit 3"] = {
47684,
},
["Rune Credit 4"] = {
47685,
},
["Chaotic Rift Visual"] = {
47686,
},
["Chaotic Rift Aura"] = {
47687,
47733,
},
["Chaotischer Energieschlag"] = {
47688,
},
["Summon Mole Machine Minion Summoner"] = {
47690,
},
["Summon Mole Machine Target Picker"] = {
47691,
},
["Arkangespenst beschwören"] = {
47692,
},
["Spawn - Blue Lightning"] = {
47693,
227547,
},
["Kristallketten"] = {
47698,
50997,
57050,
},
["Kristallborke"] = {
47699,
},
["Kristallfrost"] = {
47700,
},
["Gong schlagen"] = {
47701,
},
["Unheilige Verbindung"] = {
47702,
47703,
50254,
},
["Grand Magus Telestra (Arcane) Visual"] = {
47704,
},
["Grand Magus Telestra (Fire) Visual"] = {
47705,
},
["Grand Magus Telestra (Frost) Visual"] = {
47706,
},
["Summon Telestra Clone (Fire)"] = {
47707,
},
["Summon Telestra Clone (Arcane)"] = {
47708,
},
["Summon Telestra Clone (Frost)"] = {
47709,
},
["Summon Telestra Clones"] = {
47710,
},
["Telestra Clone Dies (Fire)"] = {
47711,
},
["Telestra Clone Dies (Frost)"] = {
47712,
},
["Telestra Clone Dies (Arcane)"] = {
47713,
},
["Telestra Spawns Back In"] = {
47714,
},
["Verzauberungsbeispiel"] = {
47715,
},
["Düsterbräuattacke"] = {
47718,
},
["Frostziehen"] = {
47722,
47724,
50239,
},
["Eisdorn"] = {
47729,
56937,
441380,
441382,
441383,
441385,
},
["Gong Effect"] = {
47730,
},
["Chaotic Rift Summon Aura"] = {
47732,
47742,
},
["Geladener chaotischer Energieschlag"] = {
47737,
},
["Tanz des Todesritters"] = {
47739,
},
["Schattenwelt"] = {
47740,
},
["Schattenkreatur"] = {
47741,
47749,
312318,
},
["Riss erschaffen"] = {
47743,
96959,
96964,
96970,
96971,
97320,
334697,
},
["Jin'arraks Wut"] = {
47744,
},
["Risse schließen"] = {
47745,
},
["Jin'arraks Fluch"] = {
47746,
},
["Risse aufladen"] = {
47747,
},
["Rissschild"] = {
47748,
},
["Blaupausenteile zusammenfügen"] = {
47752,
},
["Schilddisziplin"] = {
47755,
197045,
},
["Gravitationsbrunnen"] = {
47756,
47765,
79244,
79245,
79249,
79251,
79332,
79333,
83572,
83578,
89496,
92475,
95760,
132965,
175931,
175932,
186085,
225927,
225929,
225938,
246333,
246334,
246335,
246336,
246338,
246339,
249468,
395771,
396051,
396052,
396460,
396477,
396478,
1232394,
},
["Dunkeleisen Lichtaura, Blau"] = {
47759,
},
["Dunkeleisen Lichtaura, Rot"] = {
47760,
},
["Gravity Well Effect"] = {
47764,
},
["Cosmetic - Gan'Jo Spirit Beam"] = {
47767,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Würfeln"] = {
47770,
95214,
139519,
237270,
237273,
237274,
237275,
251841,
263629,
1216191,
1216196,
1216197,
1216198,
1216199,
1216200,
1259750,
1304225,
},
["Matron Event"] = {
47771,
},
["Headless Horseman - Quest Credit, 2"] = {
47775,
},
["Knöchelwerfen"] = {
47776,
},
["Schnee streuen"] = {
47778,
},
["Kriegshymnenfeste - Teleport nach oben"] = {
47783,
},
["Warsong Hold Teleport - Down to Ground Level"] = {
47785,
},
["Auszeichnung des Oberanführers"] = {
47786,
47787,
},
["Schutzgeist"] = {
47788,
48153,
97983,
122845,
289623,
289626,
1247928,
},
["Arkanfalle"] = {
47789,
47790,
1238301,
},
["Passagier werfen"] = {
47792,
62324,
195628,
},
["Kriegsgolem beschwören"] = {
47794,
},
["Kalte Läuterung"] = {
47795,
},
["War Golem Charge Credit"] = {
47797,
},
["Mumienüberreste beschwören"] = {
47798,
},
["Charge War Golem"] = {
47799,
},
["Passenger Proxy Test"] = {
47803,
},
["Überragende Wut"] = {
47806,
},
["Heilfokus"] = {
47807,
1247166,
},
["Landmine der Kriegshymnen"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["Fleischsäge"] = {
47849,
47909,
52054,
52055,
},
["Geißelstrahl"] = {
47850,
},
["Flugroute - Transitusschild zum Bernsteinflöz"] = {
47851,
},
["Flight Path - Transitus Shield to Warsong Hold"] = {
47852,
},
["Flugroute - Transitusschild nach Valiance Keep"] = {
47853,
},
["Großes Tempo"] = {
47898,
74220,
74239,
74256,
104407,
104416,
},
["Erstklassige Gesundheit"] = {
47900,
},
["Vitalität der Tuskarr"] = {
47901,
},
["Blut und Donner"] = {
47902,
128206,
128207,
128210,
384277,
},
["Außergewöhnliches Manaöl"] = {
47904,
},
["Aufgeladenen Kriegsgolem beschwören"] = {
47910,
},
["EMP"] = {
47911,
},
["You're a ...! (Parent)"] = {
47912,
},
["You're a...! (NPC)"] = {
47913,
55720,
55721,
55722,
55723,
55724,
55725,
55726,
55727,
},
["Zombiereiten"] = {
47914,
},
["Verpesteten Zombie erschaffen"] = {
47915,
},
["Benzin"] = {
47916,
},
["Belagerungspanzersteuerung"] = {
47917,
47963,
},
["Xinks Schredder rufen"] = {
47919,
},
["Xinks Schredder"] = {
47920,
},
["Sägeklingen verschießen"] = {
47921,
},
["Zornhammers Immunität"] = {
47922,
},
["Betäubt"] = {
47923,
65918,
78320,
154403,
164106,
167327,
178556,
204833,
206361,
211328,
220876,
238574,
262964,
280372,
285248,
311225,
311722,
315207,
316482,
322663,
338719,
347999,
365127,
365472,
372162,
375320,
377605,
378144,
385486,
406276,
421159,
442293,
444416,
448977,
451984,
461005,
463855,
469959,
473338,
1214201,
1215194,
1220897,
1222735,
1222894,
1234701,
1235707,
1236587,
1240079,
1245280,
1254899,
1256130,
1283974,
1287544,
1287582,
1288328,
1289584,
1291560,
1291583,
1293856,
1297796,
1298568,
1304390,
1306221,
},
["You're NOT a ...! (Player)"] = {
47926,
},
["[DND] Force Response - Salute (2. Emote)"] = {
47928,
},
["[DND] Force Response - Salute (1. Target)"] = {
47933,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Kraftkern zerstören"] = {
47935,
},
["Kristallstachel"] = {
47936,
47941,
47942,
47943,
47944,
47947,
47958,
57067,
57082,
57083,
57616,
195320,
201953,
201959,
221312,
394037,
},
["Klingendreh"] = {
47938,
416996,
416998,
417003,
429398,
1240684,
1240709,
},
["Holz sammeln"] = {
47939,
66795,
160906,
161011,
269331,
275164,
},
["Cosmetic - Acid Burn"] = {
47946,
241314,
},
["Kristallstachel beschwören"] = {
47954,
47955,
47956,
47957,
57077,
57078,
57080,
57081,
},
["Verletzten Soldaten retten"] = {
47962,
},
["Reparaturset für den Notfall"] = {
47966,
},
["Soldat gerettet"] = {
47967,
47968,
},
["Aufmotzen!"] = {
47969,
},
["Loguhns Blut"] = {
47970,
},
["The Liquid Fire of Elune: Blue Fire"] = {
47972,
},
["Bollwerk des Kriegsherrn"] = {
47975,
},
["Geißelwandlungsstrahl"] = {
47976,
},
["Zauberbesen"] = {
47977,
},
["Käfig von Dun Argol öffnen"] = {
47978,
},
["Passagiere zurückrufen"] = {
47980,
},
["Hippogryphentaxi nach Wintergarde"] = {
48013,
},
["Dämonischer Zirkel"] = {
48018,
60854,
62037,
104163,
149989,
227724,
227725,
227726,
227732,
237249,
268358,
1213640,
},
["Dämonischer Zirkel: Teleportieren"] = {
48020,
1213645,
1262866,
},
["Abstimmungskristall für Leylinien"] = {
48021,
},
["Seele freilassen"] = {
48022,
},
["Ross des kopflosen Reiters"] = {
48025,
},
["Schwarzer Kriegselekk"] = {
48027,
},
["Reclusive Runemaster Quest Complete"] = {
48028,
},
["Schankmaid Spotlight"] = {
48032,
},
["Schwarze Schankmaid Spotlight"] = {
48033,
},
["Struktur von Wintergarde zerstören"] = {
48034,
48035,
},
["Schankmaid beschwören"] = {
48041,
68270,
101286,
178422,
286577,
},
["Schwarze Schankmaid beschwören"] = {
48042,
68271,
101285,
286542,
286555,
},
["Orb Visual"] = {
48044,
},
["Kamera benutzen"] = {
48046,
},
["Iron Dwarf Snapshot Credit"] = {
48047,
},
["Kugelkanalisierung"] = {
48048,
},
["You're a ...! (Effects3)"] = {
48050,
},
["Opfergabe beseelen"] = {
48052,
},
["Fesseln"] = {
48053,
62646,
76484,
88797,
158208,
158210,
158212,
158213,
248627,
248690,
255898,
266319,
292910,
294160,
308228,
308229,
316081,
318024,
318192,
330877,
334533,
344207,
350491,
355138,
1250411,
},
["Gortokevent starten"] = {
48055,
},
["Kampfgeist: Teilnehmer"] = {
48056,
48163,
},
["Kampfgeist: Gewinner"] = {
48057,
48164,
},
["Kristallblüte"] = {
48058,
},
["Opfergabe darbieten"] = {
48059,
50564,
62629,
121172,
179799,
179800,
325839,
325842,
},
["Jin'arrak frisst"] = {
48060,
},
["Summon Offering Bunny"] = {
48061,
},
["Verkleidung als Eisenrunenaufseher"] = {
48064,
},
["Samenkapsel"] = {
48082,
96278,
1321047,
1321048,
1321049,
1321050,
1321055,
1321061,
1322984,
},
["Raven Priest Visual"] = {
48083,
},
["Intensive Kälte"] = {
48094,
48095,
},
["Kristallfeueratem"] = {
48096,
57091,
},
["Aufwärmen"] = {
48107,
56489,
158849,
173425,
195989,
201157,
369512,
423896,
},
["Kampfeshitze!"] = {
48108,
371924,
},
["Nature's Swiftness Cooldown Reduction (Shaman)"] = {
48109,
},
["Rolle der Intelligenz"] = {
48114,
},
["Rolle der Vielseitigkeit"] = {
48116,
},
["Rolle des Rückrufs"] = {
48129,
48248,
60320,
60321,
60322,
60323,
60324,
60325,
60326,
60327,
60328,
60329,
60330,
60331,
60332,
60333,
60334,
60335,
},
["Giftatem"] = {
48133,
59271,
63226,
63551,
144892,
454831,
454832,
470826,
470827,
1307204,
},
["Säuretropfen"] = {
48136,
59272,
183401,
183407,
183417,
202447,
202448,
1264443,
},
["Cannibalize Meat Visual"] = {
48141,
},
["Forgotten Aura"] = {
48143,
},
["Pläne der Dunkeleisenzwerge beschwören"] = {
48145,
},
["Horseman's Conflagration Sound Throttle"] = {
48148,
},
["Horseman's Conflagration Sound"] = {
48149,
},
["Bunny Immolation"] = {
48150,
},
["Rabenwächter"] = {
48154,
220982,
},
["Inneres Feuer"] = {
48168,
165720,
375577,
387017,
423539,
423543,
423547,
427346,
427347,
428916,
428932,
429091,
429103,
429158,
429159,
430189,
444608,
1240031,
},
["Heimsuchung"] = {
48181,
171788,
183357,
1238499,
1238607,
1238767,
1238768,
1238918,
1239196,
},
["Arugal Channel"] = {
48185,
},
["Brewmaiden Despawn Control Aura"] = {
48186,
},
["You're a...! (Player Test #2)"] = {
48187,
},
["Seuchenfläschchen"] = {
48188,
},
["You're a ...! (Player Test #2 possess me)"] = {
48192,
},
["Jin'arrak Kill Credit"] = {
48194,
},
["Smaragdpeitscher taucht auf"] = {
48195,
},
["Verseucht"] = {
48196,
101864,
178175,
192513,
203315,
215406,
250674,
250678,
268452,
268459,
269781,
289012,
290224,
323292,
341792,
341793,
343652,
386720,
400163,
1242597,
1271199,
},
["Rechtschaffenes Feuer"] = {
48198,
334936,
335481,
338556,
1227162,
1248715,
1307443,
1307446,
1307447,
1307449,
1316402,
1316403,
1316404,
1316405,
1320624,
1320642,
},
["Zombie finden"] = {
48199,
},
["Healer Aura"] = {
48200,
},
["Seuche verbreiten"] = {
48201,
},
["Arugal Hulk Out Channel"] = {
48202,
},
["Kodo abgeliefert"] = {
48203,
48204,
},
["Bitterbräu"] = {
48208,
68272,
110168,
118256,
},
["Seuchenbombe"] = {
48211,
48212,
69582,
71088,
83021,
83716,
266459,
266926,
266948,
266953,
267648,
277542,
277553,
289897,
289898,
328489,
328498,
328501,
332310,
332330,
341408,
357608,
},
["Dragonflayer Crone Fire"] = {
48213,
},
["Energieprobe nehmen"] = {
48218,
},
["Schurkenkartenset"] = {
48221,
48234,
48235,
48236,
48238,
92241,
},
["Verlassenen Gefangenen exekutieren"] = {
48227,
},
["Skelett ergreifen"] = {
48232,
48285,
},
["Schwertkartenset"] = {
48239,
48240,
48242,
48244,
92242,
},
["Flammenkugel"] = {
48246,
71714,
151058,
185519,
186841,
186843,
186845,
186848,
187159,
187160,
187162,
187164,
187883,
187884,
187885,
187886,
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
["Geheimnisvolles Tarotspiel"] = {
48247,
},
["Braufestbräu werfen"] = {
48249,
},
["Riskante Finte"] = {
48250,
},
["Prototypische Neuralnadel"] = {
48252,
},
["Prototype Neural Needle Impact"] = {
48254,
},
["Welkendes Gebrüll"] = {
48256,
59267,
},
["Flammen rufen"] = {
48258,
76325,
95855,
102153,
102156,
129566,
138607,
},
["Rune von Asvior"] = {
48262,
},
["Veteran des Dritten Krieges"] = {
48263,
316714,
},
["Rune von Ubbi"] = {
48264,
},
["Unaufhaltsamer Tod"] = {
48265,
124285,
245256,
311984,
343257,
441749,
441751,
441752,
},
["Ritualvorbereitung"] = {
48267,
192482,
459296,
},
["Behältnis voller Ratten"] = {
48268,
},
["Summon Ritual Channeler 1"] = {
48271,
},
["Let Them Not Rise!: Summon Rat"] = {
48272,
},
["Summon Ritual Channeler 2"] = {
48274,
},
["Summon Ritual Channeler 3"] = {
48275,
},
["Ritual des Schwertes"] = {
48276,
54148,
54159,
},
["Ritualstoß"] = {
48277,
48331,
59930,
},
["Wirbelndes Tempo"] = {
48279,
},
["Skelett werfen"] = {
48284,
},
["Schrecklicher Hieb"] = {
48286,
224701,
},
["Kraftvoller Biss"] = {
48287,
59840,
135340,
210575,
270595,
},
["Kolbenzerkrachen"] = {
48288,
50731,
},
["Reitgerte des Scharlachroten Ansturms"] = {
48290,
},
["Dunkler Streich"] = {
48292,
169621,
193211,
247157,
},
["Kette des Flammenbringers"] = {
48293,
},
["Dunkle Macht"] = {
48294,
48295,
59301,
59302,
111719,
136507,
180054,
180238,
185105,
185106,
187484,
193460,
193463,
193465,
193513,
252473,
299051,
299055,
299056,
299061,
330890,
},
["Seuchenverbreiter kontrollieren"] = {
48296,
},
["Zügel übergeben"] = {
48297,
49285,
},
["Fresh Remounts: Plague Spigot"] = {
48298,
},
["Fresh Remounts: Skeletal Warhorse Transform"] = {
48304,
},
["Gossip NPC Appearance - All, Spirit of Competition"] = {
48305,
},
["Geist wählen"] = {
48306,
},
["Channel Ymiron -> Spirit"] = {
48307,
},
["King Spirit 01 Visual"] = {
48308,
},
["Infektion heilen"] = {
48309,
263895,
334204,
},
["Transitus Shield Beam"] = {
48310,
},
["King Spirit 02 Visual"] = {
48311,
},
["King Spirit 03 Visual"] = {
48312,
},
["King Spirit 04 Visual"] = {
48313,
},
["Hyena Stalking Search Periodic"] = {
48314,
},
["Hyena Stalking Search Effect"] = {
48315,
},
["Channel Spirit -> Ymiron"] = {
48316,
},
["Alptraum"] = {
48319,
96670,
109955,
151174,
162802,
200180,
209769,
209911,
210314,
233168,
373391,
373394,
386648,
},
["Plumpsklo"] = {
48321,
48339,
48340,
},
["Unpässlich"] = {
48323,
53017,
},
["Indisponiert"] = {
48324,
48341,
},
["Grom'thar den Donnerbringer beschwören"] = {
48328,
},
["Bernsteinsamen erschaffen"] = {
48330,
},
["Affenstark!"] = {
48332,
48333,
},
["Turs Ketten"] = {
48334,
48398,
48399,
},
["Stöhnen"] = {
48343,
},
["Transitus Shield Beam Branch (L to R)"] = {
48344,
},
["Bomben des Belagerungsschmieds"] = {
48345,
},
["A Means to an End: Summon Levine Family Termite"] = {
48346,
},
["Bombard the Ballistae: FX Master"] = {
48347,
},
["Ausrufen"] = {
48348,
},
["Zeigen"] = {
48349,
57305,
66735,
187469,
233007,
356589,
387778,
391541,
422992,
},
["Bombard the Ballistae: Ballista Bow"] = {
48351,
},
["Bombard the Ballistae: Ballista Frame"] = {
48352,
},
["Bombard the Ballistae: Ballista Missile"] = {
48353,
},
["Bombard the Ballistae: Ballista Wheel"] = {
48354,
},
["Wintergarde Invisibility Type A"] = {
48355,
},
["See Wintergarde Invisibility"] = {
48356,
},
["Wintergarde Invisibility Type B"] = {
48357,
},
["See Wintergarde Invisibility Type B"] = {
48358,
},
["Tua'keas Atmungssack"] = {
48359,
},
["Schaden"] = {
48360,
250589,
326667,
332133,
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["Dorfbewohner retten"] = {
48363,
},
["Greifenkommandant von Wintergarde"] = {
48365,
},
["Baum des Lebens"] = {
48371,
53691,
180987,
193180,
282298,
282976,
},
["Stichwunde"] = {
48374,
70278,
81087,
175987,
184252,
191231,
222786,
},
["Transitus Shield Beam Branch (R to L)"] = {
48375,
},
["Nightmare Effect"] = {
48379,
},
["Geisterquelle"] = {
48380,
48381,
59320,
59321,
},
["Plumpsklo stöhnt"] = {
48382,
},
["Geisterbrunnenstrahl erschaffen"] = {
48385,
},
["Geisterquelle beschwören"] = {
48386,
},
["Transitus Shield Beam Impact Center"] = {
48387,
},
["Greifen von Wintergarde rufen"] = {
48388,
},
["Dorfbewohner absetzen"] = {
48397,
},
["Karotte am Stiel"] = {
48401,
48534,
48556,
},
["Krähentempo"] = {
48403,
},
["Wintergarde Gryphon Station Marker"] = {
48404,
},
["Kampfgeist"] = {
48406,
},
["Kampfesprit"] = {
48408,
},
["Runendetonation"] = {
48416,
48419,
55030,
55031,
62526,
62527,
},
["Strip Detect Drakuru 04"] = {
48417,
},
["Termiten der Levinefamilie"] = {
48427,
},
["Knochenbrocken werfen"] = {
48430,
},
["Schwelende Flammen"] = {
48454,
48460,
51255,
52077,
129727,
129730,
244476,
244477,
244497,
244504,
244505,
244517,
244518,
245184,
288924,
356472,
356845,
356846,
359514,
409320,
422604,
},
["Feuerwasser des Apothekers"] = {
48455,
},
["Schredderqualm"] = {
48456,
},
["Schredderfunken"] = {
48457,
},
["Shredder Sparks Periodic"] = {
48458,
},
["Shredder Aura"] = {
48471,
},
["Transform - Stabled Pet Appearance"] = {
48478,
},
["Grüne Fackel"] = {
48481,
},
["Infizierte Wunden"] = {
48484,
58180,
172733,
177144,
177335,
177336,
202214,
345208,
345209,
354571,
1259113,
},
["Onslaught Deckhand: Water Bucket"] = {
48490,
},
["Magischen Pfeil verschießen"] = {
48497,
48530,
},
["Transform - Valiance Keep Footman Spectator"] = {
48498,
},
["Finsternis (Sonne)"] = {
48517,
},
["Finsternis (Mond)"] = {
48518,
},
["Sinner's Folly Fire Bunny: Periodic Fire Aura"] = {
48522,
},
["Schredder führen"] = {
48533,
60944,
65765,
},
["Kurzschluss"] = {
48548,
51832,
52177,
61513,
65865,
257879,
266031,
266032,
266034,
267068,
267069,
277318,
277334,
277338,
291169,
299822,
300879,
301155,
301158,
361544,
397918,
430120,
474487,
474490,
474492,
1299991,
},
["Asche von Vordrassil"] = {
48549,
},
["Ursocs Geist beschwören"] = {
48550,
},
["Rachsüchtiger Sturmhammer"] = {
48551,
48552,
48553,
},
["Peitsche der Himmelsteiler"] = {
48555,
},
["Rückschlag"] = {
48558,
284516,
460386,
460388,
1234014,
1234027,
1234029,
},
["Shadowfury Visual"] = {
48582,
},
["Steinschlag"] = {
48583,
76185,
126218,
134364,
134365,
134475,
134476,
134539,
134849,
134915,
140431,
172722,
175162,
208294,
208295,
317877,
394800,
419846,
441798,
441799,
442092,
442102,
442103,
442116,
442166,
462947,
462948,
462949,
463890,
463892,
463893,
463896,
1219236,
},
["Beschwörer für Geist der Rache beschwören"] = {
48586,
48587,
48588,
48589,
},
["Zornige Geister"] = {
48590,
},
["Periodic Heal Full Health Self"] = {
48591,
},
["Rächenden Geist beschwören"] = {
48592,
48593,
},
["Flammenbringer beschwören"] = {
48595,
},
["Geist stirbt"] = {
48596,
},
["Ride Flamebringer Cue"] = {
48598,
},
["Rune der Bindung"] = {
48599,
48601,
},
["Ride Flamebringer"] = {
48600,
},
["Brandeisen des Hochexekutors"] = {
48603,
},
["Überdrehen"] = {
48604,
},
["Flamebringer Summon Cue"] = {
48606,
},
["Schredderauslieferung"] = {
48610,
},
["Geist von Dalronn beschwören"] = {
48612,
},
["Geist von Skarvald beschwören"] = {
48613,
},
["Torture the Torturer: High Executor's Branding Iron Impact"] = {
48614,
},
["Obsidianessenz"] = {
48616,
},
["Schredder verschwinden lassen"] = {
48617,
},
["Log Ride Alliance 01"] = {
48621,
},
["Alliance Log Ride 01 Begin"] = {
48622,
},
["Birth Dead Visual"] = {
48624,
},
["Seltsames Erz sammeln"] = {
48625,
},
["Summon Gauntlet Mobs Periodic"] = {
48630,
59275,
},
["Summon Ymirjar Warrior - W"] = {
48631,
48632,
},
["Summon Ymirjar Harpooner - W"] = {
48633,
},
["Summon Ymirjar Harpooner - E"] = {
48634,
},
["Summon Ymirjar Witch Doctor - W"] = {
48635,
},
["Summon Ymirjar Witch Doctor - E"] = {
48636,
},
["Launch Harpoon Trigger"] = {
48641,
},
["Harpune feuern"] = {
48642,
51368,
292968,
298490,
298493,
},
["Pet Toy - Fetch Ball - Change Action Trigger"] = {
48646,
},
["Magischer Spiegel der Banshee"] = {
48648,
48679,
},
["Pet Toy - Fetch Ball - Come Here"] = {
48649,
},
["Pet Toy - Fetch Ball - Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Ducals Pferd beschwören"] = {
48651,
},
["Ducal's Horse Trigger"] = {
48652,
},
["Horse Trigger - NPC"] = {
48653,
},
["The Perfect Dissemblance: Summon Priest's Footman"] = {
48654,
},
["The Perfect Dissemblance: Summon Player's Footman & Credit Credit"] = {
48655,
},
["Brandöl"] = {
48677,
48764,
125427,
125428,
126528,
132737,
262612,
278119,
295347,
417499,
417500,
464973,
},
["Auf Ducals Pferd aufsitzen"] = {
48678,
},
["Worgen von Silberwasser beschwören"] = {
48681,
},
["Escape from Silverbrook - Periodic Dummy"] = {
48682,
},
["Escape from Silverbrook Periodic"] = {
48683,
},
["Machterfüllen"] = {
48685,
48695,
},
["Blutiger Explosionsatem"] = {
48686,
56840,
},
["The Perfect Dissemblance: Quest Completion Script"] = {
48692,
},
["The Perfect Dissemblance: Quest Completion"] = {
48693,
},
["Kampfgeist beschwören"] = {
48704,
},
["Pet Toy - Fetch Ball - Has Ball"] = {
48708,
},
["Kampfesprit beschwören"] = {
48709,
},
["Befreiten Späher der Allianz beschwören"] = {
48710,
},
["Zerstörerische Barriere"] = {
48711,
},
["Stab des Zwangs"] = {
48712,
},
["Gezwungen"] = {
48714,
},
["Schwelendes Skelett beschwören"] = {
48715,
},
["Schwelendes Konstrukt beschwören"] = {
48718,
},
["Haustierleine"] = {
48722,
},
["The Denouncement: Commander Jordan Kill Credit"] = {
48723,
},
["The Denouncement: Commander Jordan On Death"] = {
48724,
},
["The Denouncement: Lead Cannoneer Zierhut Kill Credit"] = {
48725,
},
["The Denouncement: Lead Cannoneer Zierhut On Death"] = {
48726,
},
["The Denouncement: Blacksmith Goodman Kill Credit"] = {
48727,
},
["The Denouncement: Blacksmith Goodman On Death"] = {
48728,
},
["The Denouncement: Stable Master Mercer Kill Credit"] = {
48729,
},
["The Denouncement: Stable Master Mercer On Death"] = {
48730,
},
["Viertelblitz' Zielsuchroboter"] = {
48731,
},
["Minenexplosion"] = {
48732,
262348,
275096,
279826,
463740,
470687,
},
["Zerstörerischer Puls"] = {
48733,
},
["Zerstörerisches Sperrfeuer"] = {
48734,
},
["Destructive Ward Powerup"] = {
48735,
},
["Ersatzbot"] = {
48737,
},
["Nekromantische Rune auslöschen"] = {
48738,
},
["Ersthelfer der Winterflossen"] = {
48739,
},
["Dynamit platzieren"] = {
48740,
},
["Minenbombe von Wintergarde absetzen"] = {
48741,
},
["Minenexplosion von Wintergarde"] = {
48742,
},
["Upper Wintergarde Mine Credit"] = {
48744,
},
["Lower Wintergarde Mine Credit"] = {
48745,
},
["Obere Mine erschließen"] = {
48746,
},
["Untere Mine erschließen"] = {
48747,
},
["Bild absorbieren"] = {
48748,
},
["Alliance Log Ride Begin"] = {
48749,
},
["Abbild eines Nekrolythen der Brennenden Tiefen"] = {
48750,
},
["Log Ride Alliance 00"] = {
48751,
},
["Bärenangeln"] = {
48752,
224216,
245603,
},
["A Fall from Grace: Bell Rung Dummy Aura"] = {
48753,
},
["Teleport to Nexus Rings DND"] = {
48755,
},
["A Fall from Grace: Ring Kissed Dummy Aura"] = {
48756,
},
["A Fall from Grace: Summon High Abbot Landgren"] = {
48757,
},
["Summon Fishing Target"] = {
48758,
},
["A Fall from Grace: Bunny Force Cast"] = {
48759,
},
["Teleport to Coldarra DND"] = {
48760,
},
["Abbild eines Scharlachroten Rabenpriesters"] = {
48761,
48763,
},
["A Fall from Grace: Scarlet Raven Priest Image - Master"] = {
48762,
},
["A Fall from Grace: Quest Completion"] = {
48765,
},
["A Fall from Grace: Quest Completion Script"] = {
48769,
},
["Serinars Vision"] = {
48770,
},
["A Fall from Grace: Kill Credit"] = {
48771,
},
["Remove Serinar's Disguise and Sight"] = {
48772,
},
["A Fall from Grace: High Abbot Ride Vehicle"] = {
48773,
},
["A Fall from Grace: Quest Accept"] = {
48774,
},
["Heilungsstrahl"] = {
48775,
},
["Todesstreitross von Acherus"] = {
48778,
445194,
},
["Schredder starten"] = {
48779,
},
["Kleines Feuer"] = {
48780,
151561,
174148,
},
["Neltharion's Flame Fire Bunny: Periodic Fire Aura"] = {
48786,
},
["Neltharions Flamme"] = {
48790,
},
["Fern Feeder Missile"] = {
48791,
},
["Eisige Gegenwehr"] = {
48792,
58130,
58837,
66023,
292152,
},
["Fern Feeder Missile Effect"] = {
48793,
},
["Netz werfen"] = {
48794,
54997,
66474,
98618,
133308,
138436,
184433,
189459,
213977,
274502,
298559,
343565,
373484,
374860,
385850,
385851,
390883,
390888,
399228,
399933,
399935,
401380,
1258139,
},
["Fern Feeder Visual"] = {
48795,
},
["Wintergarde Invisibility Type C"] = {
48796,
},
["See Wintergarde Invisibility Type C"] = {
48797,
},
["Invisible Stalker Fern Feeder Missile"] = {
48798,
},
["Invisible Stalker Fern Feeder Missile Effect"] = {
48799,
},
["Runenverzierte Heiltrankeinspritzung"] = {
48807,
67489,
},
["Tod binden"] = {
48808,
},
["Leben binden"] = {
48809,
63082,
63559,
},
["Despawn Forgotten Soul"] = {
48811,
},
["Scharmützler erneuern"] = {
48812,
},
["Kill Credit"] = {
48813,
51111,
52030,
52039,
52220,
52224,
52228,
52253,
52346,
52590,
52675,
52680,
53101,
55960,
59591,
59876,
60040,
60042,
63566,
64096,
64506,
65184,
66028,
66788,
67776,
68331,
68663,
70010,
70582,
70584,
70615,
71012,
71451,
73118,
74898,
75081,
75385,
75515,
76131,
77422,
77550,
77572,
77683,
78014,
78108,
78282,
78304,
78513,
83996,
84187,
84196,
84203,
84345,
84565,
85362,
85363,
85364,
85366,
85595,
85946,
88127,
88241,
88266,
88270,
88617,
88618,
88817,
88818,
89096,
89179,
89193,
89324,
89407,
89563,
89576,
89694,
90430,
91122,
91883,
92273,
92274,
92312,
92327,
92344,
92439,
92611,
93062,
93107,
93694,
94439,
94534,
94671,
97409,
97663,
97929,
97938,
98157,
98436,
98548,
98824,
99065,
102384,
102469,
102725,
102732,
102772,
102786,
102932,
103449,
103746,
103810,
104326,
104902,
104983,
105189,
105675,
106032,
106033,
106482,
106703,
118567,
125462,
142678,
149127,
151734,
151840,
151843,
153416,
153806,
153983,
153984,
153988,
153989,
154332,
154371,
155384,
155820,
156146,
156223,
156285,
156517,
156534,
156544,
156630,
156672,
156684,
156701,
156702,
156762,
156836,
156851,
156903,
157468,
157469,
157470,
157471,
157934,
158610,
159732,
160075,
161430,
161431,
162528,
162885,
162886,
162990,
165211,
165238,
167803,
169852,
170979,
176096,
177209,
177210,
177274,
177717,
177718,
180316,
181016,
181256,
181385,
183970,
185154,
185427,
185711,
186259,
186261,
186485,
188445,
188662,
188731,
189528,
189529,
189530,
191680,
197329,
197423,
198244,
198514,
198548,
199643,
199679,
202320,
202322,
202412,
202525,
202529,
202684,
203758,
204252,
204327,
205512,
206723,
207800,
207893,
209825,
209918,
210017,
210019,
210020,
210520,
211567,
211635,
212771,
213381,
216244,
216406,
216535,
220483,
224658,
227454,
227853,
227855,
228175,
228357,
228873,
228885,
228897,
229085,
229113,
229484,
229551,
229648,
229825,
229972,
229973,
230365,
230380,
230675,
230863,
230864,
230865,
230972,
231247,
231373,
231800,
231906,
232615,
232779,
232888,
233082,
233083,
233084,
233085,
233086,
233088,
233121,
233123,
233156,
233330,
233456,
233483,
234088,
234198,
234215,
234218,
234306,
234520,
234614,
239394,
239488,
240221,
240233,
240240,
240601,
241218,
241230,
241279,
241336,
242120,
242158,
242986,
243063,
243334,
243344,
243370,
243371,
243381,
243636,
243684,
244023,
244077,
244175,
244178,
244179,
244308,
244391,
244500,
244516,
244999,
245007,
245431,
245720,
245823,
245838,
245945,
245989,
245999,
246000,
246113,
246221,
247001,
247276,
247516,
248137,
248153,
248159,
248620,
248629,
248644,
248954,
249809,
249914,
249975,
250748,
250749,
250750,
250835,
250836,
251072,
251138,
251157,
251158,
251198,
251277,
251299,
251442,
251443,
252371,
252579,
252593,
252931,
252933,
253043,
253075,
253195,
253311,
253641,
253758,
253848,
253957,
254005,
254006,
254007,
254102,
254546,
254547,
254548,
254549,
254550,
254836,
254982,
254983,
256110,
256114,
256115,
256117,
256118,
256147,
256307,
256559,
256603,
258664,
258667,
258809,
261205,
261822,
261979,
262597,
262680,
262871,
262881,
263145,
265185,
265186,
265715,
265959,
266028,
266076,
267079,
267370,
267371,
267372,
267839,
268676,
268677,
268678,
268679,
268680,
268681,
268682,
268683,
268684,
268890,
268891,
268892,
269122,
269647,
269952,
271252,
272132,
272170,
272628,
273314,
273572,
273791,
274617,
275608,
276937,
277202,
277380,
278651,
278790,
278835,
278836,
279299,
280088,
280089,
280533,
280534,
280777,
280794,
280808,
280960,
281134,
281341,
281873,
282666,
282780,
282923,
283515,
283817,
283913,
283948,
283950,
283951,
283969,
284153,
284154,
284191,
284220,
284843,
285741,
285770,
285844,
286189,
287040,
287041,
287454,
287781,
288352,
288358,
288811,
289476,
290189,
290684,
290773,
290831,
290847,
291319,
291493,
291567,
292584,
292816,
293971,
294041,
296371,
296622,
296664,
297246,
298059,
298706,
298994,
299236,
299282,
299444,
299620,
299695,
299701,
299930,
299931,
300097,
300099,
300114,
300202,
300622,
301194,
301195,
301936,
302374,
302446,
303869,
303889,
304684,
304864,
304903,
304973,
305021,
305686,
305706,
305744,
305762,
305765,
305823,
305855,
305856,
305890,
306298,
306400,
306935,
306976,
307203,
307304,
309037,
309557,
309782,
310114,
311039,
311970,
311973,
312015,
314808,
315046,
315211,
315853,
315854,
315868,
315903,
315969,
316015,
316017,
316699,
316962,
316963,
316965,
316966,
316967,
317148,
317193,
317194,
317584,
317585,
317586,
317682,
317835,
317836,
317942,
317981,
318447,
319099,
319185,
319194,
319599,
319926,
320023,
320157,
321172,
322060,
323046,
325459,
325634,
325636,
326277,
326279,
326280,
326560,
326582,
326665,
326666,
326742,
326743,
327151,
327695,
327841,
329735,
330088,
330090,
330091,
330851,
331593,
331595,
331596,
331597,
331797,
331853,
331854,
331855,
331856,
333017,
335490,
335678,
336520,
336596,
336597,
338445,
339823,
340009,
340065,
340066,
342089,
342090,
342091,
342092,
342095,
342096,
342097,
342098,
342115,
342164,
342295,
343767,
343930,
343951,
343989,
343990,
344040,
344054,
344056,
344082,
344083,
344084,
344086,
344102,
344103,
344104,
344106,
344152,
344173,
344175,
344176,
344184,
344185,
344186,
344188,
344189,
344190,
344191,
344192,
344193,
344194,
344195,
344196,
344197,
344198,
344199,
344200,
344534,
344539,
344540,
344541,
344542,
344547,
344554,
344573,
344891,
345205,
345206,
345216,
345435,
345437,
345584,
345585,
345586,
345588,
345590,
345591,
345592,
345593,
345677,
345679,
345712,
345728,
345738,
345761,
345868,
345878,
345879,
345880,
345881,
345882,
345884,
345900,
345973,
346124,
346362,
346372,
346373,
347365,
347558,
347567,
347568,
347570,
347571,
347584,
347627,
347866,
347867,
348067,
348280,
348440,
348491,
350545,
351984,
352189,
352738,
353542,
354415,
355177,
355188,
355803,
355808,
355817,
357679,
358737,
359007,
359440,
360564,
360749,
360773,
360974,
361507,
361534,
361537,
361578,
361617,
361619,
363005,
364457,
364597,
364598,
364600,
364601,
365906,
365917,
368717,
368727,
368730,
368833,
368836,
368877,
369381,
369383,
369825,
369867,
370334,
370395,
370809,
371819,
372346,
372507,
372673,
372678,
372709,
372732,
372744,
372804,
373653,
373654,
376307,
376309,
377134,
377769,
377975,
384166,
387271,
387345,
387351,
387353,
392816,
395611,
396618,
396725,
397369,
397533,
398262,
398920,
398921,
404143,
405456,
407093,
414290,
414294,
420802,
421525,
426338,
428380,
431604,
433217,
438574,
438575,
447067,
447081,
447110,
456372,
456373,
456374,
456375,
456376,
456377,
456378,
456380,
456381,
456383,
456384,
456385,
456386,
456387,
456388,
1214460,
1214462,
1214925,
1219013,
1219360,
1224907,
1225345,
1225767,
1227170,
1227609,
1228054,
1232985,
1233378,
1237706,
1240873,
1240880,
1241265,
1245684,
1245686,
1245703,
1249396,
1249485,
1249617,
1250310,
1259238,
1260043,
1267119,
1270270,
1280063,
1280922,
1285209,
1285212,
1287692,
1293378,
1295153,
},
["Die Schwelle des Todes sehen"] = {
48814,
},
["Düstergraselixier erschaffen"] = {
48828,
},
["Forgotten Peasant Credit"] = {
48829,
},
["Forgotten Rifleman Credit"] = {
48830,
},
["Forgotten Knight Credit"] = {
48831,
},
["Forgotten Captain Credit"] = {
48832,
},
["Infanteristen heilen"] = {
48845,
},
["Präzise Stöße"] = {
48847,
209492,
209493,
248195,
248579,
},
["Wilder Furor"] = {
48848,
144865,
324835,
324836,
327144,
327146,
},
["Fürchterliches Brüllen"] = {
48849,
59422,
143426,
380730,
1245765,
},
["Rachsüchtiger Biss"] = {
48850,
},
["Grabstoß"] = {
48851,
48852,
59079,
59080,
},
["Heilende Reinheit"] = {
48855,
},
["Multischlag"] = {
48856,
},
["High Commander Halford Wyrmbane: Westguard Keep to Wintergarde Keep Taxi"] = {
48862,
},
["Heilende Pracht"] = {
48863,
},
["Aura der Vergessenen"] = {
48864,
},
["Parfümierte Eleganz"] = {
48865,
},
["Oriks Lied"] = {
48866,
},
["Wahnsinniges Dreschen"] = {
48867,
},
["Schnelligkeit des Himmelsrufers"] = {
48868,
48874,
},
["Bambinas Rache"] = {
48869,
},
["Summon Draknid Spiders Trigger"] = {
48870,
},
["Zermalmender Hieb"] = {
48873,
},
["Mal der Bestie"] = {
48876,
48877,
59233,
59237,
},
["Durchbohrender Hieb"] = {
48878,
152266,
197991,
},
["Schlüssel für einen aufgemöbelten Schredder"] = {
48881,
},
["Geister erlöst"] = {
48882,
},
["Pyrozimtbällchen"] = {
48889,
},
["G.N.E.R.D.S."] = {
48890,
},
["Leichte grüne Minze"] = {
48891,
},
["Weiches Teufelstoffee"] = {
48892,
},
["Runed Giant Run Pulse"] = {
48903,
},
["Runed Giant Run Pulse Effect"] = {
48904,
},
["Wer sind sie"] = {
48917,
},
["Geist Wall Stand"] = {
48918,
},
["Geist Wall Jump"] = {
48919,
},
["Schrecklicher Biss"] = {
48920,
194184,
279362,
302475,
1214068,
},
["Geist Wall Walk"] = {
48930,
},
["Schnelles Zhevra"] = {
48954,
49322,
},
["'Werbt einen Freund'-Beschwörungseffekt"] = {
48955,
},
["Horde Log Ride 01 Begin"] = {
48960,
},
["Log Ride Horde 00"] = {
48961,
},
["Ember Bolt Periodic"] = {
48964,
},
["Ruf des Dämmerbringers"] = {
48966,
48967,
48968,
48969,
48970,
48971,
48973,
140453,
},
["Funkenblitz"] = {
48972,
451900,
470706,
},
["Leiche verbrennen"] = {
48974,
58515,
136711,
155377,
155379,
170933,
179801,
244037,
},
["Sägeklinge werfen"] = {
48984,
65786,
67212,
},
["Blendendes Lächeln"] = {
49007,
},
["Auslöschen"] = {
49020,
56061,
67725,
72360,
137747,
148785,
149312,
159335,
171715,
171716,
185173,
196316,
204042,
222024,
276113,
283520,
283521,
325461,
350733,
355352,
355357,
356292,
358619,
358622,
358640,
358965,
358966,
358982,
445507,
1215568,
1264082,
1264084,
1293553,
1293554,
1293555,
1293556,
1293557,
1293558,
1304424,
},
["Tollwütiges Maul"] = {
49021,
},
["trapdooropen"] = {
49022,
},
["Tanzende Runenwaffe"] = {
49028,
81256,
192566,
377671,
1237032,
1237128,
1264353,
},
["trapdoorclose"] = {
49030,
},
["Selbstzerstörungseffekt"] = {
49033,
},
["Lichritter"] = {
49039,
50397,
287081,
},
["Auswurf"] = {
49057,
182142,
},
["Angriff des Raketenbots"] = {
49058,
},
["Horde, Hate Monster (Spar Buddy) (>30% Health)"] = {
49059,
},
["Hallards Sermon"] = {
49061,
49062,
},
["Benzin entzünden"] = {
49063,
},
["Eisigen Ghul beschwören"] = {
49068,
},
["Rauchwolke beschwören"] = {
49079,
},
["Rubininferno"] = {
49080,
49426,
},
["Soldat abwerfen"] = {
49081,
},
["Ruby Inferno Strafe Spawn"] = {
49082,
},
["Ruby Inferno Strafe Effect"] = {
49083,
},
["Venture Straggler Credit"] = {
49093,
},
["Außerkörperliche Erfahrung"] = {
49097,
},
["Grizzly Hills - Quest - Arugal Teleport Back"] = {
49098,
},
["Faulige Trollleiche beschwören"] = {
49103,
},
["Titanische Leiche beschwören"] = {
49104,
},
["Auferstandenen Schattenzauberer beschwören"] = {
49105,
},
["Fahrzeug: Sprengkopfsicherung"] = {
49107,
},
["Gnom abladen"] = {
49109,
},
["Geißeldiskombobulator platzieren"] = {
49114,
},
["Gnomenüberladung"] = {
49117,
},
["Gnomenexplosion"] = {
49118,
},
["Feuerstrahl"] = {
49119,
170509,
184699,
246536,
419300,
420234,
421398,
423258,
423649,
423653,
423656,
428886,
1291473,
},
["Plague Wagon Credit"] = {
49122,
},
["Plague Wagon Kill Credit"] = {
49123,
},
["Test Quest Credit - Exit Vehicle Spell"] = {
49124,
},
["Troll infizieren"] = {
49125,
},
["Ghul erwecken"] = {
49126,
217050,
217069,
},
["Arugal Event Channel"] = {
49128,
},
["Arugal Rotation Channel"] = {
49129,
},
["Arugal Event Invisibility"] = {
49130,
},
["Out of Body Experience Quest Credit"] = {
49131,
},
["Ember Flame (Burning Corpse)"] = {
49132,
},
["Despawn Passengers 2, 3, 4"] = {
49133,
},
["Betäubungspfeil"] = {
49134,
137238,
286378,
465183,
468009,
474272,
1217095,
1292893,
1293370,
1293459,
1293461,
},
["Tatjana Ping"] = {
49135,
},
["Auf Tatjanas Pferd aufsitzen"] = {
49138,
},
["Tatjana's Horse Exit Spell"] = {
49159,
},
["Tatjana beschwören"] = {
49162,
},
["Beständige Instabilität"] = {
49163,
},
["Lycanthropie"] = {
49170,
},
["Starke Instabilität"] = {
49171,
},
["Wolfsgeist"] = {
49172,
49173,
49180,
},
["Auf raketengetriebenen Sprengkopf aufsitzen"] = {
49177,
},
["Kristallwirker beschwören"] = {
49179,
},
["Sprengkopfsicherung"] = {
49181,
},
["Heulende Böe"] = {
49184,
53536,
61061,
61066,
79896,
107116,
165740,
172750,
237680,
283498,
283501,
310386,
314864,
315937,
316800,
},
["Maschinenkanone der 7. Legion"] = {
49190,
49191,
},
["Rachsüchtiger Netherdrache"] = {
49193,
},
["Rubinpfeil"] = {
49197,
},
["Ruby Arrow Periodic"] = {
49199,
},
["Gargoyle beschwören"] = {
49206,
52602,
61777,
317250,
1242147,
},
["Defending Wyrmrest Temple: Summon Wyrmrest Defender"] = {
49207,
},
["Ember Flame Strafe Spawn"] = {
49209,
},
["Ember Flame Strafe Effect"] = {
49210,
},
["Funkenflamme"] = {
49211,
},
["Defending Wyrmrest Temple: Character Script Cast From Gossip"] = {
49213,
},
["Selbstzerstörung einleiten"] = {
49218,
},
["Äonenluft erschaffen"] = {
49234,
},
["Rubinschlag"] = {
49241,
},
["Äonenfeuer erschaffen"] = {
49244,
},
["Äonenwasser erschaffen"] = {
49245,
},
["Äonenschatten erschaffen"] = {
49246,
},
["Äonenleben erschaffen"] = {
49247,
},
["Äonenerde erschaffen"] = {
49248,
},
["Absitzen"] = {
49249,
162175,
162570,
164493,
165505,
175755,
215641,
226801,
316404,
371419,
377042,
442986,
443007,
443012,
473551,
1246642,
1258776,
1294988,
},
["Kobalt verhütten"] = {
49252,
},
["Reittier des Wyrmruhtempelverteidigers"] = {
49256,
},
["Allianzboot zum Torpedo"] = {
49257,
},
["Saronit verhütten"] = {
49258,
},
["Despawn Driver"] = {
49259,
},
["Passagier abladen"] = {
49261,
50077,
50078,
50079,
50080,
50081,
},
["Warhead Eject Kill Credit"] = {
49262,
},
["Blitztempo"] = {
49264,
57092,
66179,
101483,
116592,
126305,
},
["Wilde Karotte schwenken"] = {
49266,
},
["Mount Mustang Cue"] = {
49267,
},
["Hochlandmustang reiten"] = {
49282,
},
["Greifenpassagier von Wintergarde"] = {
49288,
},
["Krachbummflitzer beschwören"] = {
49289,
},
["Torpedoexplosion"] = {
49290,
},
["Rubinverderbnis"] = {
49292,
101732,
},
["Racer Slam"] = {
49293,
},
["Slam to ME"] = {
49294,
49298,
},
["Slam Hit"] = {
49296,
},
["Krachbummkollision"] = {
49297,
},
["Racer Slam, find Target"] = {
49299,
},
["Racer Slam Hit Destination"] = {
49302,
},
["Flug + Tempo"] = {
49303,
},
["Kalten Nekromanten beschwören"] = {
49304,
},
["Teleport to Boss 1 DND"] = {
49305,
},
["Volle Manaregeneration"] = {
49307,
},
["Utgarde Pinnacle Guantlet Reset Check"] = {
49308,
},
["Proximity Mine Visual"] = {
49310,
},
["Proximity Mine Pulse Visual"] = {
49311,
},
["Schaufelhauer zähmen"] = {
49312,
},
["Proximity Mine Area Aura"] = {
49313,
},
["Verteidiger von Wyrmruh gerufen"] = {
49314,
},
["Eiskanone"] = {
49315,
49316,
},
["Players Won - H - Summon Dark Iron Dwarf Plans"] = {
49318,
},
["Hochlandmustang erschrecken"] = {
49319,
},
["Remove Proximity Visual Aura"] = {
49320,
},
["Proximity Mine Explosion"] = {
49321,
},
["Highland Mustang Spooking Credit"] = {
49323,
},
["Racer Slam Hit (Timing Missile)"] = {
49324,
},
["Racer Slam, resolve"] = {
49325,
},
["Racer Slam, death scene: Driver"] = {
49326,
},
["Racer Slam, death scene: debris"] = {
49327,
},
["Racer Slam, death scene, Driver Over"] = {
49328,
},
["Summon Frigid Ghoul Attacker"] = {
49329,
},
["Minendetonation"] = {
49330,
},
["Warhead Seeking Mine"] = {
49332,
},
["Eisgefängnis"] = {
49333,
54894,
55045,
69708,
69769,
250898,
454786,
454787,
},
["Cannibalize Visual"] = {
49334,
},
["Wyrmrest Defender version 2: Transform into Dragon form"] = {
49335,
},
["Racer Slam, death scene: car flip"] = {
49336,
},
["Racer Slam, death scene: car flip Parent"] = {
49337,
},
["Racer Slam, death scene: car flip fire"] = {
49338,
},
["Horde Kill Credit Torpedo"] = {
49340,
},
["Frostatembeschuss"] = {
49343,
99745,
},
["Smaragddrachen rufen"] = {
49345,
},
["Smaragddrachensattel"] = {
49346,
},
["Pflanzt eine Rubineichel"] = {
49349,
},
["Steuerung für Krachbummflitzer"] = {
49352,
},
["Racer Slam, death scene: car flip Get Dest"] = {
49353,
},
["Perpetual Instability Proc"] = {
49355,
},
["Fleisch verwesen"] = {
49356,
320390,
327548,
327549,
327550,
327551,
},
["Reittiertransformation des Braufests"] = {
49357,
},
["Teleport: Steinard"] = {
49358,
},
["Teleport: Theramore"] = {
49359,
292018,
},
["Portal: Theramore"] = {
49360,
121858,
},
["Portal: Steinard"] = {
49361,
121856,
},
["Portaleffekt: Theramore"] = {
49362,
},
["Portaleffekt: Steinard"] = {
49363,
},
["Zur Erde zurückkehren"] = {
49364,
85390,
85454,
85456,
},
["Azurdrachenschrein destabilisieren"] = {
49367,
},
["Racer Slam, death scene, Summon Driver and Flames"] = {
49368,
},
["Wyrmrest Defender: Destabilize Azure Dragonshrine Effect"] = {
49370,
},
["Horde Boat to Torpedo"] = {
49372,
},
["Reitkodo des Braufests"] = {
49378,
},
["Großer Braufestkodo"] = {
49379,
},
["RC Car (Red) Look and Pacify"] = {
49384,
},
["Gutscheintausch für das Braufest"] = {
49387,
},
["Goblinsprengkopf"] = {
49389,
},
["Skeleton Invis"] = {
49399,
},
["Summon Player Skeleton"] = {
49400,
},
["Schneeball werfen"] = {
49404,
56753,
128173,
145361,
191476,
275631,
383353,
383354,
1235404,
},
["Invader Taunt Trigger"] = {
49405,
},
["Invader Taunt Effect"] = {
49406,
},
["Arkaner Machtstatus"] = {
49411,
},
["Generic Quest Invisibility 1"] = {
49414,
163465,
382756,
},
["Generic Quest Invisibility 2"] = {
49415,
},
["Generic Quest Invisibility Detection 1"] = {
49416,
},
["Generic Quest Invisibility Detection 2"] = {
49417,
},
["Ride Emerald Drake Que"] = {
49427,
},
["Hund kontrollieren"] = {
49428,
},
["Force Cast Control Dog"] = {
49429,
},
["Skeleton Summon Cue"] = {
49430,
},
["Skelett reiten"] = {
49433,
49434,
},
["Racer Slam, death: root and pacify"] = {
49439,
},
["Racer Slam, Slamming"] = {
49440,
},
["Flitzersiege"] = {
49444,
},
["Flitzersiege zurücksetzen"] = {
49446,
},
["Wolvarnetz"] = {
49453,
},
["Summon Invader A"] = {
49456,
},
["Summon Invader B"] = {
49457,
},
["Summon Invader C"] = {
49458,
},
["Ride Amber Drake Que"] = {
49459,
},
["Bernsteindrachensattel"] = {
49460,
},
["Bernsteindrachen herbeirufen"] = {
49461,
},
["Rubindrachen herbeirufen"] = {
49462,
},
["Ride Ruby Drake Que"] = {
49463,
},
["Rubindrachensattel"] = {
49464,
},
["Fahrplan der Maulwurfmaschine"] = {
49466,
},
["Düsterbräus Fernbedienung benutzen"] = {
49468,
},
["Summon Mole Machine Hearth PoV Bunny"] = {
49469,
},
["Kaffee trinken"] = {
49472,
1224602,
1224604,
},
["Mole Machine Hearth Aura Already Porting"] = {
49476,
},
["Mole Machine Port to Hearth"] = {
49493,
},
["Ausnüchtern"] = {
49494,
177784,
217236,
},
["Alliance Kill Credit Torpedo"] = {
49510,
},
["Gryphon Taxi to Stars' Rest"] = {
49511,
},
["RC Car (Any) Look, Vibration"] = {
49516,
},
["Fluch des Lebens"] = {
49527,
59972,
83562,
},
["Schattensalve"] = {
49528,
59973,
85482,
102992,
148515,
148516,
165418,
222939,
242469,
270930,
270931,
270932,
1305982,
1305983,
},
["Hereinbrechende Verdammnis"] = {
49530,
81340,
461135,
},
["Adleraugen"] = {
49546,
},
["Man Wintergarde Mini-gun"] = {
49547,
},
["Froststrahl"] = {
49549,
59211,
99490,
134313,
134315,
134316,
134318,
134319,
134984,
170520,
191555,
205021,
208141,
232279,
269748,
287437,
299748,
299801,
375401,
375573,
377112,
377114,
377115,
377116,
391825,
398874,
},
["Verletzten Soldaten herausrufen"] = {
49550,
},
["Mindless Ghoul Aggro"] = {
49552,
49553,
},
["Verletzten Soldaten beschwören"] = {
49554,
},
["Verletzten Soldaten aufheben"] = {
49556,
},
["Ping Rifleman"] = {
49557,
},
["Worgblutelixier"] = {
49559,
},
["Worgentransformation"] = {
49561,
81908,
84798,
189626,
199240,
199241,
199256,
204638,
249098,
304954,
},
["Himmelsklauenflaum"] = {
49566,
},
["Kreis des Lebens: Wird zur reinkarnierten Himmelsklaue"] = {
49581,
},
["Kommandant der Maschinenkanone"] = {
49584,
},
["Samen des Naturzorns"] = {
49587,
},
["Berührung des Lebens"] = {
49617,
},
["That Which Creates Can Also Destroy: Target Banish"] = {
49620,
},
["Enthusiasmus"] = {
49623,
},
["Leuchtsignal des Helden"] = {
49625,
},
["Trapper Force Reaction"] = {
49640,
},
["Greif des Ansturms"] = {
49641,
},
["Greifenzügel des Ansturms"] = {
49642,
},
["Wächterrune"] = {
49643,
},
["Wächterstoß"] = {
49644,
119843,
},
["Yogg-Sarons Präsenz"] = {
49646,
},
["Kluft beschwören"] = {
49648,
},
["Summon Fissure Effect"] = {
49649,
},
["Kluft"] = {
49656,
76785,
161596,
161597,
161598,
161600,
161605,
162404,
162406,
},
["Shadow Portal Visual"] = {
49666,
433713,
},
["Rissexplosion"] = {
49667,
83992,
},
["Schattengeist beschwören"] = {
49671,
135511,
},
["BOTM - Vendor - Transform -  Alliance"] = {
49672,
},
["BOTM - Vendor - Transform -  Horde"] = {
49673,
},
["Thel'zans Phylakterium"] = {
49674,
},
["Steinstampfen"] = {
49675,
306203,
338863,
},
["Ausgehschuhe"] = {
49677,
},
["Harpunenkette"] = {
49679,
49682,
49683,
49684,
},
["Wintergrasp Fighter Vehicle"] = {
49680,
},
["Wintergrasp Vehicle 2"] = {
49681,
},
["Mystery of the Infinite: Script Effect Player Cast Mirror Image"] = {
49686,
},
["Raketenbündel"] = {
49687,
},
["Frontkanone"] = {
49691,
49692,
49693,
},
["Thel'zans Phylakterium beschwören"] = {
49695,
},
["Infected (Visual Only) (Through Death)"] = {
49702,
},
["Instabiles Gift"] = {
49709,
},
["Shadowy Weapon Proc"] = {
49713,
},
["Dunkle Waffe"] = {
49715,
},
["Runenfaust"] = {
49717,
},
["Wintergrasp Vehicle (Bomber)"] = {
49719,
},
["Eisige Berührung"] = {
49723,
50349,
52372,
52378,
53549,
55313,
55331,
59011,
59131,
60952,
62147,
66021,
67718,
69916,
70589,
70591,
79897,
},
["Thel'zans Tor"] = {
49726,
},
["Runenschlag"] = {
49729,
52702,
53068,
59151,
64874,
64967,
204351,
469131,
},
["Brennnessel"] = {
49730,
},
["Projections and Plans: Kill Credit"] = {
49731,
},
["Schabentod"] = {
49732,
},
["Infected (Visual Only) (Small) (Through Death)"] = {
49733,
},
["Thel'zan Intro Beams"] = {
49734,
},
["Erschreckende Contenance"] = {
49735,
},
["Experimentelle Mixtur"] = {
49736,
327740,
327741,
},
["BOTM - Fire Brew - Belch Fire Visual"] = {
49737,
},
["Innere Verbrennung"] = {
49738,
266134,
266136,
457787,
457788,
457792,
},
["Brocken rufen"] = {
49742,
},
["Rubinblüten beschwören"] = {
49743,
49744,
49745,
57584,
},
["Summon Ruby Flower Spawner"] = {
49746,
},
["Experimentelle Mixtur erschaffen"] = {
49747,
},
["Stechender Schlag"] = {
49749,
},
["Honighauch"] = {
49750,
},
["Hammer der Rechtschaffenheit"] = {
49751,
},
["Rune der Zerstörung"] = {
49753,
49755,
52715,
56036,
56037,
126943,
126944,
126945,
172910,
172912,
175636,
175642,
204379,
204386,
360312,
360459,
360482,
362504,
},
["Beobachtet"] = {
49754,
304795,
335401,
463658,
},
["BOTM - Woodland Brew - Squirrel Love Aura"] = {
49757,
},
["Raketenbetriebene Goblingranate"] = {
49760,
49761,
49769,
311205,
},
["Instabilität der experimentellen Mixtur"] = {
49763,
},
["BOTM - Woodland Brew - Squirrel Hate"] = {
49764,
},
["Fordragons Entschlossenheit"] = {
49765,
},
["Langdistanzkamera"] = {
49770,
},
["Steuerung der Luftabwehrkanone"] = {
49771,
49797,
},
["Cower + Fear Visual"] = {
49774,
49775,
},
["Force Master to Autorun"] = {
49776,
},
["BOTM - Flowery Brew - Summon Flowers"] = {
49798,
},
["BOTM - Flowery Brew - Grow"] = {
49801,
},
["Diener von Thel'zan"] = {
49808,
49809,
},
["Mine"] = {
49811,
49815,
},
["Luftmine"] = {
49814,
},
["Strangulierender Nebel"] = {
49816,
67022,
},
["Zeligs Vision"] = {
49817,
},
["Blumenkind"] = {
49818,
},
["Frostgram im Eis eingeschlossen"] = {
49820,
},
["Aufgebläht"] = {
49822,
106549,
},
["BOTM - Bubble Brew - Summon Bubble"] = {
49823,
},
["Arthas' Geistanrufung"] = {
49824,
49825,
},
["BOTM - Bubble Brew - Bubble Pulse"] = {
49826,
},
["BOTM - Bubble Brew - Bubble Self Aura"] = {
49827,
},
["Herausbilden der Blase"] = {
49828,
},
["Frostmourne Cavern Quest Credit"] = {
49829,
},
["BOTM - Bubble Brew - Pop"] = {
49830,
},
["Schockladung"] = {
49836,
62493,
},
["BOTM - Bubble Brew - Pop Visual"] = {
49837,
},
["Annäherungsminen"] = {
49839,
63016,
63027,
65347,
},
["Schocklanze"] = {
49840,
92814,
219551,
247367,
251032,
},
["Störender Stoß"] = {
49841,
},
["Gestörter Geist"] = {
49842,
},
["Verhextes Blut der Vorfahren"] = {
49843,
},
["Benutzt Düsterbräus Fernbedienung"] = {
49844,
},
["Greif von Valgarde rufen"] = {
49845,
49848,
},
["Mole Machine Port to Grim Guzzler (Portal)"] = {
49846,
311220,
},
["Raketennachbrenner"] = {
49847,
79430,
142005,
142015,
142016,
142018,
165445,
},
["Tempotest"] = {
49851,
},
["Drängen"] = {
49857,
},
["Make Bunny Summon Mole Machine"] = {
49858,
},
["BOTM - Belch Brew - Belch Visual"] = {
49860,
},
["Gasartig"] = {
49864,
158357,
158358,
},
["BOTM - Vomit Brew - Vomit Visual"] = {
49867,
},
["Rune der Vergeltung"] = {
49871,
52628,
},
["Leviroth Self-Impale"] = {
49882,
},
["Mystery of the Infinite: Future You's Mirror Image Aura"] = {
49889,
},
["Stundenglas der Ewigkeit"] = {
49890,
60808,
},
["d"] = {
49891,
},
["Ziel erfassen"] = {
49897,
},
["Roboterarme aktivieren"] = {
49899,
},
["Ewigen Angreifer beschwören"] = {
49900,
},
["Ewigen Zerstörer beschwören"] = {
49901,
},
["Ewigen Chronomagus beschwören"] = {
49902,
},
["Summon Infinite Timerender"] = {
49905,
60887,
},
["Rosa Elekk"] = {
49908,
},
["Brandungswelle"] = {
49922,
78799,
79831,
234654,
257598,
257600,
381521,
},
["Mystery of the Infinite: Future You's Mirror Class Aura"] = {
49925,
},
["Mystery of the Infinite: Summon Future You"] = {
49931,
},
["Verhexung des Murlocs"] = {
49935,
},
["Mystery of the Infinite: Force Cast to Player of Summon Future You"] = {
49942,
},
["Strip Master's Aura"] = {
49944,
},
["Schneidlaser"] = {
49945,
49947,
49957,
73867,
73873,
146001,
167118,
167216,
},
["Tarngras"] = {
49946,
},
["BOTM - Jungle Brew - Jungle Madness Summon Aura"] = {
49949,
},
["BOTM - Jungle Brew - Jungle Madness Summon"] = {
49950,
},
["Kurzel beschwören"] = {
49952,
},
["BOTM - Jungle Brew - Jungle Madness Summon More"] = {
49954,
},
["Sengende Wunde"] = {
49956,
211756,
},
["Schamanen der Drakkari beschwören"] = {
49958,
},
["Wächter der Drakkari beschwören"] = {
49959,
},
["Zufälligen Drakkari beschwören"] = {
49960,
},
["Blinzelstoß"] = {
49961,
130393,
218326,
218333,
220930,
221128,
1284775,
},
["Dschungelwahnsinn!"] = {
49962,
},
["BOTM - Jungle Brew - Jungle Madness Music"] = {
49963,
},
["Astraler Seelenhändler"] = {
49964,
},
["BOTM - Jungle Brew - Jungle Madness Scared"] = {
49965,
},
["Zustoßen"] = {
49966,
62544,
64588,
66479,
68505,
130515,
226761,
269900,
279461,
323390,
325240,
414943,
453142,
},
["Eisenrunenkonstrukttaxi"] = {
49975,
49976,
},
["Kyle's Test Spell (Internal Only)"] = {
49977,
},
["Gefräßiger Krankheitserreger"] = {
49980,
49983,
},
["Portal Effect: Valgarde"] = {
49993,
},
["Portal Effect: Valiance Keep"] = {
49994,
},
["Portal Effect: Vengeance Landing"] = {
49995,
},
["Portal Effect: Warsong Hold"] = {
49996,
},
["Portal Effect: Shattrath Return"] = {
49997,
},
["Blutschwur"] = {
50001,
50141,
201340,
201342,
201374,
202351,
202352,
1248214,
},
["Lous Kanu"] = {
50004,
50005,
},
["Harpune der Drachenschinder"] = {
50006,
50007,
50337,
50338,
50339,
},
["BOTM - Jungle Brew - Jungle Invisibility Aura"] = {
50008,
},
["Schicke Sonnenbrille"] = {
50009,
},
["BOTM - Jungle Brew - Jungle Madness Vision Effect"] = {
50010,
},
["Harpune"] = {
50011,
108038,
125245,
147613,
147625,
186260,
190925,
190927,
209035,
212331,
212353,
232977,
232978,
232979,
235913,
271282,
271625,
288386,
288387,
324485,
324488,
324493,
348486,
361142,
374876,
377081,
386460,
468630,
468631,
468632,
468635,
1243587,
1243599,
1243603,
1243638,
1243644,
1243646,
1243711,
1263682,
1266476,
1266483,
1271760,
1271765,
1271775,
},
["Nozdormu"] = {
50012,
50013,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Nozdormu"] = {
50014,
},
["You're a ...! (NPC) Death Scene"] = {
50015,
},
["Handshake Kill Credit"] = {
50016,
},
["Mystery of the Infinite: Hourglass cast See Invis on Master"] = {
50020,
},
["Drakurus Elixier ersetzen"] = {
50021,
},
["Mystery of the Infinite: Future You's Despawn Timer"] = {
50022,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Farewell"] = {
50023,
},
["Seuchenfass"] = {
50025,
57606,
59284,
59761,
84804,
85147,
85846,
89463,
91689,
188508,
247425,
247426,
251816,
255844,
262206,
282902,
282903,
283636,
283638,
284897,
284898,
286726,
286732,
286733,
286736,
286741,
287558,
287720,
287721,
287724,
287733,
288521,
288523,
301557,
301562,
315070,
315072,
315073,
315074,
327178,
327179,
329142,
340439,
340675,
341564,
},
["Seuchenschleim"] = {
50026,
57607,
61858,
84802,
84803,
85145,
85146,
85844,
85845,
89461,
89462,
282904,
},
["Seele ziehen"] = {
50027,
},
["Greifentaxi zur Westwacht"] = {
50028,
},
["Mumie ablegen"] = {
50032,
},
["Scourged Troll Mummy Kill Credit"] = {
50035,
},
["Nexus Energy Cosmetic"] = {
50036,
51518,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Random"] = {
50037,
},
["Harrys Fähre"] = {
50038,
50039,
},
["Machterfüllende Schläge"] = {
50044,
50045,
59213,
59214,
},
["Knochen nagen"] = {
50046,
},
["Gebrochener Knochen"] = {
50047,
},
["BOTM - Jungle Brew - Jungle Gnome Vanish Aura"] = {
50048,
},
["Ethereal Pet Aura OnKill"] = {
50050,
},
["Ethereal Pet Aura"] = {
50051,
},
["Ethereal Pet onSummon"] = {
50052,
},
["Zentrifugenschild"] = {
50053,
},
["Flinke Füße"] = {
50054,
201198,
201201,
238088,
240777,
246330,
388809,
1261543,
},
["Ethereal Pet Aura Remove"] = {
50055,
},
["Trainierter Magen"] = {
50056,
},
["Mystery of the Infinite: Hourglass of Eternity Visual/Sound Aura"] = {
50057,
},
["Pet OnKill Steal Essence - Get Target"] = {
50059,
},
["Ethereal Pet OnKill Give Token (Missile)"] = {
50063,
},
["Orf nutzt Fortbewegungsmittel"] = {
50064,
},
["Kürbisschlag"] = {
50066,
},
["Ethereal Pet OnKill Give Token"] = {
50067,
},
["Wyrmrest Defender: Flight Aura"] = {
50069,
},
["Kürbissoldaten beschwören"] = {
50070,
177944,
},
["Summon Pumpkin Soldier Missile"] = {
50071,
177945,
},
["BOTM - Bubble Brew - Trigger Missile"] = {
50072,
},
["Wyrmrest Defender: Force Player to Ride Wyrmrest Defender"] = {
50073,
},
["Fleisch malmen"] = {
50075,
},
["Titanischer Kinnhaken"] = {
50084,
},
["Energiekopplung"] = {
50087,
50088,
352020,
352547,
},
["Zorn des Elends"] = {
50089,
59856,
},
["Berührung des Elends"] = {
50090,
},
["Eisstachel"] = {
50094,
54532,
57454,
69134,
69184,
76876,
141413,
},
["[DND] BOTM - Honey Brew - Rooted"] = {
50095,
},
["Ice Spike Trigger"] = {
50097,
},
["Entfesselt die Bestie!"] = {
50099,
},
["Ethereal Pet OnKill Steal Essence"] = {
50101,
},
["Ulfang: Force Cast Player Eyes of the Eagle"] = {
50102,
},
["Alpha Worg: Quest Completion Script"] = {
50103,
},
["Alpha Worg: Quest Complete"] = {
50104,
},
["Reißender Hurrikan"] = {
50105,
},
["Magie ziehen"] = {
50131,
50132,
58185,
100394,
100395,
},
["Teleport - Kaltarra, Transitusschild zum Bernsteinflöz"] = {
50135,
},
["Emerge Visual"] = {
50142,
274948,
},
["Rechtschaffene Läuterung"] = {
50146,
},
["Schutzsphäre"] = {
50161,
},
["Benzintank"] = {
50162,
},
["Rute der Erweckung"] = {
50165,
},
["Worgblut"] = {
50166,
},
["The Cleansing: Summon Your Inner Turmoil"] = {
50167,
},
["Schwimmflossenklatscher"] = {
50169,
},
["Rosa Elekkwächter beschwören"] = {
50180,
},
["Aura des arkanen Tempos"] = {
50182,
56827,
76591,
},
["Parading Pink Elekk Life Aura"] = {
50186,
},
["Wildes Dreschen"] = {
50188,
50189,
109199,
162133,
221298,
226935,
271401,
271492,
317499,
388535,
388552,
449298,
449321,
449451,
},
["Mycahs Botanikerbeutel"] = {
50194,
},
["Fäulnisberührung"] = {
50196,
50197,
194982,
},
["Magischer Brand"] = {
50198,
56860,
},
["Cosmetic - Right Hand Sparkle"] = {
50200,
},
["Spotlight (Small)"] = {
50201,
},
["Stahlkiefer"] = {
50204,
},
["Blut kochen"] = {
50205,
},
["Siedender Dampf"] = {
50206,
396877,
},
["Zephyr"] = {
50215,
50216,
84638,
84651,
85734,
85740,
89813,
124087,
124089,
142521,
142525,
142844,
142850,
240954,
374227,
},
["The Cleansing: Script Effect Player Cast Mirror Image"] = {
50217,
},
["The Cleansing: Your Inner Turmoil's Mirror Image Aura"] = {
50218,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 01"] = {
50219,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 02"] = {
50221,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Health 50%"] = {
50222,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Death"] = {
50223,
},
["Zombievision!"] = {
50224,
},
["Unsichtbarkeit der Drachenöde"] = {
50225,
50226,
},
["Random Aggro (Taunt)"] = {
50230,
50231,
92111,
92112,
},
["Sengende Rache"] = {
50232,
209287,
219548,
421987,
421992,
422000,
423301,
},
["Spotlight (Scaled to Creature)"] = {
50236,
},
["The Cleansing: Your Inner Turmoil's On Death Cast on Master"] = {
50238,
},
["Ausweichladungen"] = {
50241,
},
["1000001"] = {
50242,
},
["Sprache lehren"] = {
50243,
},
["Zwicker"] = {
50245,
},
["01001000"] = {
50246,
},
["Illidans Pfad"] = {
50247,
89733,
},
["Ausweichaura"] = {
50248,
},
["Flammen von Illidans Pfad"] = {
50249,
},
["Märtyrertum"] = {
50253,
},
["Vergifteter Speer"] = {
50255,
50258,
55521,
58967,
59331,
59334,
60988,
76516,
81249,
197959,
278178,
374221,
427376,
},
["Kochender Schlag"] = {
50257,
},
["Geschickte Finger"] = {
50261,
92680,
341311,
378427,
},
["Stürmischer Angriff"] = {
50262,
},
["Schnelligkeit des Seemanns"] = {
50263,
},
["Mmmrrrggglll demoralisieren"] = {
50267,
80522,
},
["Abfallöl"] = {
50269,
},
["Stabilisierte Magie"] = {
50275,
},
["Krug werfen"] = {
50276,
},
["Barreled Control Aura"] = {
50278,
},
["Schwarzer Sphärenjäger"] = {
50281,
},
["Relikt werfen"] = {
50282,
166145,
354616,
354620,
354637,
354694,
354695,
354701,
},
["Blendender Schwarm"] = {
50283,
50284,
},
["Azure Dragon: On Death Force Cast Wyrmrest Defender to Whisper to Controller - Random"] = {
50287,
},
["Argent Crusade, We Are Leaving!: Argent Soldier Quest Credit"] = {
50289,
},
["Fire Upon the Waters: Sail Burning Kill Credit"] = {
50290,
},
["Imperial Eagle Flight Target"] = {
50292,
},
["Klebriges Netz"] = {
50295,
246855,
446344,
446349,
446365,
},
["Brocken verfehlt"] = {
50298,
},
["Großmeister der Ersten Hilfe"] = {
50299,
},
["Großmeister der Kräuterkunde"] = {
50301,
},
["Scherbenregen"] = {
50302,
57051,
},
["Schweinepest"] = {
50303,
},
["Schlagtritt"] = {
50306,
50311,
},
["Kürschnereigroßmeister"] = {
50307,
},
["Bergbaugroßmeister"] = {
50309,
},
["Auftauchen der Maulwurfmaschine"] = {
50313,
},
["Diskokugel"] = {
50314,
50315,
124526,
473080,
},
["Diskokugel beschwören"] = {
50317,
},
["Flying Disc Demo"] = {
50320,
},
["Überlebensinstinkte"] = {
50322,
61336,
85842,
236156,
236157,
462449,
462472,
462647,
462655,
},
["Geschärfter Knochen"] = {
50323,
},
["Entziehendes Gift"] = {
50328,
174130,
},
["Harpunensteuerung der Vrykul"] = {
50331,
},
["Fluch des Narren"] = {
50332,
},
["Geißelhaken"] = {
50335,
71140,
326480,
},
["Alptraumberührung"] = {
50341,
},
["Golemblaupausen zusammenfügen"] = {
50342,
},
["Kommandant von Wyrmruh"] = {
50343,
},
["Traumkanalisierung"] = {
50344,
},
["Flammenfuror"] = {
50348,
50350,
50351,
50353,
50354,
50355,
50357,
101070,
163273,
},
["Seuche injizieren"] = {
50356,
},
["Grubenfalle"] = {
50360,
},
["Rüstungsfraß"] = {
50361,
137737,
139838,
139839,
139840,
140684,
140685,
140686,
162236,
162238,
174453,
283578,
283621,
283623,
385172,
},
["Felsschild"] = {
50363,
50364,
169372,
169373,
172038,
175058,
226236,
226237,
257567,
452546,
},
["Astrale Likörmutation"] = {
50368,
},
["Astraler Likör"] = {
50369,
},
["Dampfschlag"] = {
50375,
52531,
59141,
66203,
93655,
147863,
157971,
157974,
157975,
160431,
173169,
216194,
},
["Blutsporendunst"] = {
50380,
},
["Cosmetic - Stun (no anim)"] = {
50381,
},
["Uralte wecken"] = {
50382,
50383,
},
["Fleischkonstrukttest"] = {
50389,
50390,
},
["Psychose"] = {
50396,
63795,
65301,
},
["Riding Trainer Advertisement"] = {
50398,
},
["Riding Trainer Advertisement Effect"] = {
50399,
67109,
67110,
67111,
},
["Schneidendes Eis"] = {
50401,
51714,
189445,
189487,
189510,
211067,
232659,
232660,
232661,
281425,
},
["Knochen werfen"] = {
50403,
82625,
115082,
202104,
238552,
238553,
260136,
265241,
370598,
1229728,
1229729,
},
["Geschmiedeter Donner"] = {
50405,
},
["Hauerstoß"] = {
50410,
},
["Magnataurenansturm"] = {
50413,
52088,
52167,
52169,
},
["Todeszauber"] = {
50415,
331676,
331677,
},
["Frostbeißerwaffe"] = {
50416,
50484,
61165,
61166,
},
["Verdünnte astrale Essenz"] = {
50425,
},
["Bezwinger von Wyrmruh rufen"] = {
50426,
},
["Wasserelementarverbindung"] = {
50427,
},
["Bezwinger des Wyrmruhtempels"] = {
50428,
50429,
},
["Ghul verschlingen"] = {
50430,
50431,
50432,
50437,
},
["Wadenbiss"] = {
50433,
},
["Script Cast Summon Image of Drakuru 05"] = {
50439,
},
["Reagent Check (Survival Mojo)"] = {
50441,
},
["Crystal Spike Pre-visual"] = {
50442,
},
["Pflege"] = {
50443,
50464,
52554,
57765,
59991,
63242,
63556,
66066,
88753,
88754,
93332,
289022,
422090,
423612,
423618,
428004,
},
["Drakuru beschwören"] = {
50446,
},
["Thiassis Sturmblitz"] = {
50456,
},
["Antimagisches Feld"] = {
50461,
50462,
51052,
52893,
52894,
53636,
53637,
79907,
135233,
145629,
162624,
162625,
164065,
164225,
165775,
222791,
332829,
332831,
357030,
361629,
396883,
397303,
397304,
397305,
397306,
397307,
397308,
401390,
401391,
401392,
401393,
},
["Blackriver PvP Master"] = {
50467,
},
["Blackriver Kill Credit"] = {
50468,
},
["Rhythmus der Gefallenen"] = {
50470,
52579,
52621,
},
["Escape from Silverbrook Credit Master"] = {
50471,
},
["Antioks Sense"] = {
50472,
},
["Escape from Silverbrook Credit"] = {
50473,
},
["Menagerie beschwören"] = {
50476,
50495,
50496,
},
["Astrale Essenzsphäre"] = {
50477,
50478,
},
["Titan's Grip for Shield"] = {
50483,
},
["Create Disco Ball Visual Object"] = {
50487,
},
["Passagiere 1 & 2 absteigen"] = {
50491,
},
["Listening to Music CHECK"] = {
50492,
279071,
},
["Lauscht der Musik"] = {
50493,
},
["Tuch des Blitzschlags"] = {
50494,
},
["Schrei des Chaos"] = {
50497,
50513,
},
["Listening to Music (Parent)"] = {
50499,
},
["Rhinoansturm"] = {
50500,
},
["Fleischernte"] = {
50501,
},
["Rainspeaker Oracle State"] = {
50503,
},
["Gargoyle freigeben"] = {
50515,
},
["Schreckenskorsar"] = {
50517,
215841,
304062,
},
["Tiefenbaggerer"] = {
50520,
},
["Gorlocstampfen"] = {
50522,
},
["Paralysierender Schleim"] = {
50523,
51137,
277106,
277107,
},
["Feuerwerksperrfeuer"] = {
50530,
},
["Gossip NPC Appearance - All, Pirate Day"] = {
50531,
},
["Questgiver Loves Direbrew's Brew"] = {
50532,
},
["Drehattacke"] = {
50533,
},
["Machtübertragung"] = {
50534,
50535,
50537,
50572,
},
["Rülpser"] = {
50538,
88607,
88609,
},
["Cosmetic - Parachute Stuck"] = {
50544,
},
["The Focus on the Beach: Ley Line Focus Control Ring Effect"] = {
50546,
},
["Atop the Woodlands: Ley Line Focus Control Amulet Effect"] = {
50547,
},
["The End of the Line: Ley Line Focus Control Talisman Effect"] = {
50548,
},
["Carving Stone Visual"] = {
50549,
},
["Horde Questgiver Takes a drink"] = {
50551,
},
["Horde Questgiver Tries Dire Brew"] = {
50552,
},
["Stein meißeln"] = {
50554,
50562,
50563,
50568,
50569,
},
["Questgiver Finishes Drinking"] = {
50555,
},
["Wilhelm reiten"] = {
50556,
264036,
},
["Gryphon to Amberpine Lodge"] = {
50557,
},
["Greif zur Ammertannhütte"] = {
50559,
50629,
},
["Eroberungskriegsreiter beschwören"] = {
50560,
},
["Arkanes Spalten"] = {
50573,
225096,
252276,
372218,
372222,
},
["Eissplitter"] = {
50578,
55046,
61269,
62457,
65370,
69425,
92203,
93527,
93532,
93535,
93542,
93543,
166869,
169384,
198544,
258076,
285253,
290621,
298021,
298246,
336591,
336593,
336600,
336603,
336879,
336880,
336881,
348953,
375950,
376885,
},
["Gefrorene Sphäre"] = {
50579,
50580,
},
["Gefrorene Sphären beschwören"] = {
50583,
50584,
50586,
},
["Eisbrocken"] = {
50588,
52613,
54673,
102198,
102199,
102480,
105432,
105433,
107848,
166295,
166301,
386222,
386264,
389683,
389900,
391203,
406432,
406434,
1258099,
},
["Serifex den Häscher beschwören"] = {
50595,
},
["Spirit Particles (purple) + Dead"] = {
50596,
},
["Eisstalagmit"] = {
50597,
},
["Rolle der Intelligenz II"] = {
50598,
},
["Rolle der Intelligenz III"] = {
50599,
},
["Rolle der Intelligenz IV"] = {
50600,
},
["Rolle der Intelligenz V"] = {
50601,
},
["Rolle der Intelligenz VI"] = {
50602,
},
["Rolle der Intelligenz VII"] = {
50603,
},
["Rolle der Intelligenz VIII"] = {
50604,
},
["Rolle der Vielseitigkeit II"] = {
50605,
},
["Rolle der Vielseitigkeit III"] = {
50606,
},
["Rolle der Vielseitigkeit IV"] = {
50607,
},
["Rolle der Vielseitigkeit V"] = {
50608,
},
["Rolle der Vielseitigkeit VI"] = {
50609,
},
["Rolle der Vielseitigkeit VII"] = {
50610,
},
["Rolle der Vielseitigkeit VIII"] = {
50611,
},
["Rolle der Ausdauer II"] = {
50612,
},
["Rolle der Ausdauer III"] = {
50614,
},
["Rolle der Ausdauer IV"] = {
50616,
},
["Rolle der Ausdauer V"] = {
50617,
},
["Rolle der Ausdauer VI"] = {
50618,
},
["Rolle der Ausdauer VII"] = {
50619,
},
["Rolle der Ausdauer VIII"] = {
50620,
},
["Blitzkanalisierung"] = {
50626,
50639,
50640,
64768,
69149,
71043,
74742,
82872,
99410,
111828,
134995,
138911,
138912,
140573,
140839,
185633,
199682,
220594,
237593,
254369,
258205,
262995,
265515,
265673,
269382,
272175,
314987,
390777,
},
["Rhino reiten"] = {
50628,
},
["Alle Passagiere absetzen"] = {
50630,
63109,
68576,
99792,
104321,
104325,
104327,
104328,
104329,
104331,
140641,
158747,
},
["Dunkeleisenbrauer trinkt"] = {
50631,
},
["Verbindung zur Wasserebene"] = {
50632,
},
["Crusade Recruit Kill Credit"] = {
50633,
},
["Captain Rupert Kill Credit"] = {
50634,
},
["Gequältes Brüllen"] = {
50636,
},
["Manabrecher"] = {
50637,
50638,
203704,
},
["Haliskanjackett"] = {
50644,
},
["Haliskanpantalons"] = {
50647,
},
["Dark Iron Brewer is Sleeping"] = {
50650,
},
["Dark Iron Brewer is Swaggering"] = {
50651,
},
["Frostschnitt"] = {
50654,
50655,
},
["Cosmetic - Shadow Fissure"] = {
50657,
155854,
},
["Fokusstrahl"] = {
50658,
360155,
360323,
360873,
362870,
},
["Konversionsstrahl"] = {
50659,
54491,
69578,
69856,
},
["Schwindende Entschlossenheit"] = {
50661,
147207,
310562,
331440,
},
["Wiederbeleben"] = {
50662,
50769,
51918,
57090,
93799,
96484,
115178,
115870,
124546,
155213,
157202,
180463,
180709,
180713,
182744,
207565,
208344,
210602,
215336,
217702,
217703,
222128,
228171,
233372,
255436,
256158,
259531,
267423,
267466,
267471,
267474,
302508,
305117,
307183,
307214,
309731,
310682,
315075,
316657,
329353,
333033,
351245,
376869,
386076,
386258,
386269,
386317,
420661,
420678,
424968,
426422,
426874,
427947,
458698,
461537,
461540,
1250009,
1250193,
},
["Force Summon Kreuzfahrer Jonathan"] = {
50663,
},
["Kreuzfahrer Jonathan beschwören"] = {
50664,
},
["Ausbluten"] = {
50665,
50681,
50695,
51013,
136978,
136979,
136981,
137689,
137690,
137691,
137692,
137696,
167596,
222061,
341863,
425748,
1221097,
1300791,
1300792,
1300793,
1300795,
1300806,
1301035,
1301397,
1313778,
1313783,
1313789,
1315736,
1315737,
},
["Jonathan stirbt"] = {
50666,
},
["Kreuzfahrer verfällt"] = {
50667,
},
["Quest Credit"] = {
50669,
72934,
73906,
167577,
207140,
207224,
232612,
292030,
302671,
316857,
406300,
426034,
426094,
426130,
426149,
426166,
432018,
432023,
433196,
436874,
},
["Regelmäßige Aura"] = {
50670,
187687,
},
["Kill Credit Jonathan 01"] = {
50671,
},
["Der Demoralisierer"] = {
50672,
50674,
},
["Force Summon Crusader Lamoof"] = {
50673,
},
["Fleischklopfer"] = {
50676,
50677,
},
["Kreuzfahrer Lamoof beschwören"] = {
50678,
},
["Lamoof stirbt"] = {
50679,
},
["Jonathan Kill Credit"] = {
50680,
},
["Heiser"] = {
50682,
},
["Kill Credit Lamoof 01"] = {
50683,
},
["Lamoof Kill Credit"] = {
50684,
},
["Seuchenstoß"] = {
50688,
52373,
52379,
53694,
54469,
55255,
55321,
56361,
57599,
58839,
58843,
59133,
59985,
60186,
61109,
61600,
67724,
69912,
71924,
79902,
164063,
178277,
222465,
271139,
},
["Blutpräsenz"] = {
50689,
54476,
55212,
},
["Immobilisierungsfeld"] = {
50690,
},
["Force Summon Crusader Josephine"] = {
50691,
},
["Kreuzfahrerin Josephine beschwören"] = {
50692,
},
["Josephine stirbt"] = {
50693,
},
["Brauer wirft Krug"] = {
50696,
},
["Kill Credit Jospehine 01"] = {
50698,
},
["Josephine Kill Credit"] = {
50699,
},
["Mörtel werfen"] = {
50701,
},
["Blitzladung"] = {
50703,
62279,
62466,
91871,
91872,
93959,
121689,
123940,
123941,
136495,
138249,
253309,
256067,
356746,
381816,
381817,
},
["Verändertes Mojo"] = {
50706,
},
["Runenklinge auflösen"] = {
50707,
},
["Strip Aura Jonathan 01"] = {
50709,
},
["Strip Aura Jonanthan"] = {
50710,
},
["Strip Aura Josephine 01"] = {
50711,
},
["Strip Aura Josephine"] = {
50712,
},
["Unerbittlicher Ansturm"] = {
50713,
50714,
339151,
389977,
444780,
},
["Geladene Haut"] = {
50717,
50718,
59276,
59277,
},
["Schneeflocke beschwören"] = {
50719,
},
["Strip Aura Lamoof"] = {
50722,
},
["Strip Aura Lamoof 01"] = {
50723,
},
["Sparktouched Oracle State"] = {
50726,
},
["Mistwhisper Oracle State"] = {
50727,
},
["Frenzyheart Chicken: Invisibility"] = {
50734,
},
["Frenzyheart Chicken: See Invisibility"] = {
50735,
},
["Guerrero beschwören"] = {
50736,
},
["Medaillon der Drakkari erschaffen"] = {
50737,
},
["Don Carlos hutlose Verwandlung"] = {
50738,
},
["Rabenschwarm"] = {
50740,
223952,
232321,
232322,
},
["Schlammverschmelzung"] = {
50741,
50742,
},
["Eisenschlick beschwören"] = {
50747,
},
["Apfel zerquetschen"] = {
50749,
},
["Rabenheilung"] = {
50750,
223953,
},
["Ride to Post 01"] = {
50751,
},
["Sturm der Trauer"] = {
50752,
59772,
},
["Tranquility Visual"] = {
50753,
},
["Unstable Sphere Passive"] = {
50756,
},
["Unstable Sphere Pulse"] = {
50757,
},
["Unstable Sphere Timer"] = {
50758,
},
["Sphärendetonation"] = {
50759,
},
["Trauerschock"] = {
50760,
59726,
},
["Säule des Leids"] = {
50761,
59727,
},
["Magische Anziehung"] = {
50770,
51336,
},
["Lightning Arc State"] = {
50771,
},
["Summon Unholy Mount Visual"] = {
50772,
},
["Donnerndes Stampfen"] = {
50774,
56062,
59370,
60925,
68771,
80835,
86089,
118973,
121238,
121239,
131043,
139379,
173135,
195129,
222016,
240126,
241828,
271582,
276754,
286321,
287973,
289937,
303135,
336418,
369703,
392406,
396344,
396346,
396347,
455028,
},
["[ph] exploding barrel trigger"] = {
50775,
},
["Iron Sludge Spawn Visual"] = {
50777,
},
["Void Zone Visual"] = {
50778,
64469,
69422,
82397,
178673,
},
["Schicksalsrune der urtümlichen Energie"] = {
50781,
},
["Kerne energetisieren"] = {
50785,
54069,
56251,
59372,
61407,
62136,
},
["Eisenzwerg beschwören"] = {
50789,
50790,
50791,
50794,
56243,
59860,
},
["Eisentrogg beschwören"] = {
50792,
50793,
59859,
},
["Tor von Zul'Drak"] = {
50795,
},
["Zentrifuge"] = {
50798,
},
["Missgestalteten Schlamm beschwören"] = {
50801,
50802,
50803,
59858,
},
["Centrifuge Core Visual"] = {
50805,
},
["Murleberöl"] = {
50809,
},
["Nahe Einheiten heilen"] = {
50817,
},
["Serinars Flüstern"] = {
50818,
50820,
50821,
},
["Irdenen Zwerg beschwören"] = {
50824,
50825,
50826,
},
["Versteinernder Griff"] = {
50836,
},
["Blitzring"] = {
50840,
50841,
51849,
59848,
59849,
59861,
},
["Siedendes Blut"] = {
50842,
55974,
65658,
92025,
172676,
316634,
331962,
},
["Brockenwurf"] = {
50843,
52272,
59742,
75023,
139279,
139280,
150918,
166197,
166198,
166205,
166207,
167680,
167683,
167722,
176225,
177116,
177122,
186148,
190601,
226232,
257656,
257657,
257658,
258180,
258181,
258182,
269124,
269652,
275778,
275829,
276061,
341463,
355464,
355465,
358228,
358229,
358230,
388182,
388183,
388843,
399062,
399063,
420497,
420499,
420648,
426613,
428893,
440452,
450338,
450452,
468959,
468965,
468969,
468974,
470050,
470054,
1270550,
1270551,
1270552,
1270848,
1292233,
1305947,
1305948,
1305949,
},
["Blutspiegel"] = {
50844,
50845,
50846,
70445,
70450,
70451,
70821,
70837,
70838,
71510,
206977,
221847,
264603,
264609,
264704,
272385,
},
["Seitentritt"] = {
50854,
81001,
},
["Blue Sky PvP Master"] = {
50855,
},
["Blue Sky Kill Credit"] = {
50856,
},
["Venture Bay PvP Master"] = {
50857,
},
["Venture Bay Kill Credit"] = {
50858,
},
["Flug nach Sholazar"] = {
50859,
50860,
50861,
51038,
51071,
},
["Flight to Sholazar (Taxi)"] = {
50863,
},
["Stundenglas der Ewigkeit ist nah"] = {
50867,
},
["Braufestkodo"] = {
50869,
},
["Wildes Verwunden"] = {
50871,
126668,
263854,
},
["Berittener Ansturm"] = {
50876,
},
["Rocket (Always Misses)"] = {
50878,
},
["Blood Mirror (Target Picker)"] = {
50883,
},
["Rocket (Hits Target)"] = {
50892,
},
["Precious Elemental Fluids: Summon Water Rift"] = {
50893,
},
["Ratte von Zul'Drak"] = {
50894,
},
["Jormungarbeinrüstung"] = {
50901,
50964,
},
["Nerubische Beinrüstung"] = {
50902,
50966,
},
["Richturteil des Ansturms"] = {
50905,
},
["Siegel des Ansturms"] = {
50907,
50908,
},
["Blood Mirror (Transition Visual)"] = {
50910,
},
["Wyrmschuppenbeinrüstung"] = {
50913,
},
["Flug nach Wintergarde"] = {
50914,
},
["Grimmige Weihe"] = {
50915,
},
["Gluttonous Lurkers: Create Basilisk Crystals Cover"] = {
50918,
},
["Basiliskenkristalle erschaffen"] = {
50919,
},
["Blutsturzflug"] = {
50922,
},
["Dash Gash PreSpell"] = {
50923,
},
["Dash Gash ReturnToTank"] = {
50924,
},
["Gluttonous Lurkers: Create Zul'Drak Rat Cover"] = {
50926,
},
["Ratte von Zul'Drak erschaffen"] = {
50927,
},
["Gluttonous Lurkers: Summon Gorged Lurking Basilisk"] = {
50928,
},
["Tierschutz"] = {
50929,
},
["L70ETC Earthquake SMALLER"] = {
50934,
},
["Schweres boreanisches Leder"] = {
50936,
},
["Winterlicher Brustschutz"] = {
50938,
},
["Winterliche Beinlinge"] = {
50939,
},
["Winterliche Schulterpolster"] = {
50940,
},
["Winterliche Handschuhe"] = {
50941,
},
["Winterliche Stiefel"] = {
50942,
},
["Winterlicher Gürtel"] = {
50943,
},
["Arktischer Brustschutz"] = {
50944,
},
["Arktische Gamaschen"] = {
50945,
},
["Arktische Schulterpolster"] = {
50946,
},
["Arktische Handschuhe"] = {
50947,
},
["Arktische Stiefel"] = {
50948,
},
["Arktischer Gürtel"] = {
50949,
},
["Frostschuppenbrustschutz"] = {
50950,
},
["Frostschuppenbeinlinge"] = {
50951,
},
["Frostschuppenschultern"] = {
50952,
},
["Frostschuppenhandschuhe"] = {
50953,
},
["Frostschuppenstiefel"] = {
50954,
},
["Frostschuppengürtel"] = {
50955,
},
["Nerubischer Brustschutz"] = {
50956,
},
["Nerubische Beinschützer"] = {
50957,
},
["Nerubische Schultern"] = {
50958,
},
["Nerubische Handschuhe"] = {
50959,
},
["Nerubische Stiefel"] = {
50960,
},
["Nerubischer Gürtel"] = {
50961,
},
["Boreanisches Rüstungsset"] = {
50962,
},
["Schweres boreanisches Rüstungsset"] = {
50963,
},
["Frostbalgbeinrüstung"] = {
50965,
60581,
},
["Eisschuppenbeinrüstung"] = {
50967,
60582,
},
["Reisetasche des Trappers"] = {
50970,
},
["Mammutbergbautasche"] = {
50971,
},
["Silberpelzhut"] = {
50972,
55248,
},
["Nordkappe"] = {
50973,
55247,
},
["Anschmiegsame Waschbärmütze"] = {
50974,
55246,
},
["Der wilde Schütze"] = {
50975,
55245,
},
["Brennende Kehle"] = {
50976,
},
["Schwarzes Tor"] = {
50977,
52751,
53822,
57890,
57892,
57910,
57911,
57916,
57917,
175526,
175527,
175528,
175530,
175531,
175532,
175533,
187751,
187753,
190088,
200428,
203485,
203489,
220016,
222995,
225224,
293890,
293891,
316999,
317000,
317464,
324690,
324698,
324702,
324729,
326960,
331524,
334644,
334944,
358872,
},
["Kolossaler Stoß"] = {
50978,
151854,
220145,
},
["Verängstigtes Knöchelchen"] = {
50979,
},
["Kataklysmus"] = {
50980,
68707,
68953,
80133,
80134,
100761,
102111,
106523,
106527,
106538,
138564,
138565,
152108,
157745,
195815,
237883,
237889,
237933,
237935,
237936,
242943,
},
["Energieumwandlung"] = {
50982,
79729,
},
["Titanische Woge"] = {
50983,
},
["Ausgraben"] = {
50984,
105332,
176047,
255692,
255888,
263632,
267499,
267500,
277606,
291447,
294479,
315350,
332986,
372793,
373497,
403456,
408911,
411817,
413411,
413542,
421122,
421310,
432262,
432613,
432620,
441933,
457514,
457517,
457518,
457695,
457705,
457709,
457716,
457738,
457739,
457744,
457745,
457746,
457747,
457748,
457749,
457750,
457751,
457752,
457753,
457802,
464613,
464631,
467704,
},
["Sulfuronwasser"] = {
50986,
},
["Nach Sholazar teleportieren"] = {
50987,
},
["Böser Blick des Tribunals"] = {
50988,
59870,
},
["Blutgeistaura"] = {
50993,
},
["Haut verfestigen"] = {
50994,
},
["Erhöhte Blutpräsenz"] = {
50995,
},
["Blutgeist beschwören"] = {
50998,
51204,
181626,
},
["Dunkle Materie"] = {
51000,
51001,
51012,
59868,
65025,
248227,
254612,
255514,
255515,
318971,
318972,
318973,
318974,
319259,
1230978,
1230979,
1230988,
1230989,
1230999,
1231003,
1253616,
1256307,
1256308,
1269587,
1269588,
1269589,
},
["Azurfarbenen Ringhauptmann rufen"] = {
51002,
51006,
51007,
51008,
},
["Dunkle Materie beschwören"] = {
51003,
51004,
},
["Mahlen"] = {
51005,
169106,
210219,
295356,
301999,
302001,
302697,
302698,
302700,
302701,
302703,
302704,
},
["Seelenabwehr"] = {
51009,
51011,
},
["Düsterbräu"] = {
51010,
},
["Arkanstrahl beschwören"] = {
51014,
51017,
},
["Zufallszutat leicht"] = {
51015,
51134,
},
["Vampirblitz"] = {
51016,
},
["Knotwurz holen"] = {
51018,
},
["Arcane Beam Periodic"] = {
51019,
},
["Arcane Beam Spawn Trigger"] = {
51022,
},
["Finkelstein"] = {
51023,
},
["Arcane Beam Visual"] = {
51024,
},
["Zutat werfen"] = {
51025,
407047,
1276072,
},
["Bedeckung des Medaillons der Drakkari beschwören"] = {
51026,
},
["Luftüberwachung der Venture Co. beschwören"] = {
51036,
},
["Entflohenes Huhn einfangen"] = {
51037,
},
["Thassarian Fail Dummy"] = {
51039,
},
["Venture Co. Air Patrol Periodic (Kill Shot)"] = {
51043,
},
["Luftüberwachungsraketen der Venture Co."] = {
51044,
},
["Topfcheck"] = {
51046,
},
["Knotwurz geholt"] = {
51047,
},
["Nächste Zutat"] = {
51049,
},
["Dunklen Runenschattenzauberer beschwören"] = {
51050,
},
["Eisengolemhüter beschwören"] = {
51051,
},
["Magie verstärken"] = {
51054,
59371,
70408,
91624,
120828,
120845,
120846,
120847,
},
["Adler-Solei holen"] = {
51055,
},
["Adler-Solei geholt"] = {
51056,
},
["Getüpfeltes Guano holen"] = {
51057,
},
["Getüpfeltes Guano geholt"] = {
51058,
},
["Getrockneten Fledermausflügel holen"] = {
51059,
},
["Getrockneten Fledermausflügel geholt"] = {
51060,
},
["Skelettarmee"] = {
51061,
},
["Komisches Karussellstöffsche holen"] = {
51062,
},
["Komisches Karussellstöffsche geholt"] = {
51063,
},
["Pulverisierte Gargoylezähne holen"] = {
51064,
},
["Pulverisierte Gargoylezähne geholt"] = {
51065,
},
["Ninjalehre"] = {
51066,
},
["Schlammige Moormaden holen"] = {
51067,
},
["Schlammige Moormaden geholt"] = {
51068,
},
["Stacheliges Spinnenei holen"] = {
51069,
},
["Stacheliges Spinnenei geholt"] = {
51070,
},
["Haarigen Heringskopf holen"] = {
51072,
},
["Schattensperrfeuer"] = {
51074,
196659,
231443,
231444,
231445,
231447,
232675,
232739,
232740,
232741,
232742,
234452,
254261,
254262,
269056,
272388,
273359,
281190,
281191,
394237,
395758,
397672,
397673,
397674,
397675,
397676,
397677,
429631,
429651,
440202,
1213791,
1213792,
1213795,
1213804,
1316577,
1316578,
1316702,
1316703,
},
["Haariger Heringskopf geholt"] = {
51075,
},
["Flight to Sholazar (Trigger Warning)"] = {
51076,
},
["Stinkigen Piratenschweiß holen"] = {
51077,
},
["Stinkiger Piratenschweiß geholt"] = {
51078,
},
["Trinkwasser von der Eiskrone holen"] = {
51079,
},
["Trinkwasser von der Eiskrone geholt"] = {
51080,
},
["Wespenflügel holen"] = {
51081,
},
["Wespenflügel geholt"] = {
51082,
},
["Prismatisches Mojo holen"] = {
51083,
},
["Prismatisches Mojo geholt"] = {
51084,
},
["Raptorenklaue holen"] = {
51085,
},
["Raptorenklaue geholt"] = {
51086,
},
["Bernsteinsamen holen"] = {
51087,
},
["Bernsteinsamen geholt"] = {
51088,
},
["Brennendes Eis holen"] = {
51089,
},
["Brennendes Eis geholt"] = {
51090,
},
["Geschrumpfte Drachenklaue holen"] = {
51091,
},
["Geschrumpfte Drachenklaue geholt"] = {
51092,
},
["Gekühlten Schlangenschleim holen"] = {
51093,
},
["Gekühlter Schlangenschleim geholt"] = {
51094,
},
["Kristallisierte Wildschweinschnauze holen"] = {
51095,
},
["Kristallisierte Wildschweinschnauze geholt"] = {
51096,
},
["Zerstoßene Basiliskenkristalle holen"] = {
51097,
},
["Zerstoßene Basiliskenkristalle geholt"] = {
51098,
},
["Trollbann holen"] = {
51100,
},
["Trollbann geholt"] = {
51101,
},
["Gefrorenes Spinnensekret holen"] = {
51102,
},
["Frostbombe"] = {
51103,
64623,
64624,
64625,
64627,
69845,
69846,
70521,
76682,
266155,
266156,
266158,
314869,
314874,
386781,
386881,
386910,
390612,
390614,
1260171,
1260194,
},
["Gefrorenes Spinnensekret geholt"] = {
51104,
},
["Zufallszutat mittel"] = {
51105,
51154,
},
["Zufallszutat schwer"] = {
51107,
51157,
},
["Mächtige arkane Explosion"] = {
51110,
59377,
},
["Monte Muzzleshot's Invisibility (Mangal)"] = {
51113,
},
["Monte Muzzleshot's Invisibility (Camp)"] = {
51114,
},
["Detect Monte's Invis (Mangal)"] = {
51115,
},
["Detect Monte's Invis (Camp)"] = {
51116,
},
["Tinnitus"] = {
51120,
464518,
},
["Zeitbombe"] = {
51121,
59376,
65130,
176362,
176363,
176364,
176365,
176366,
176367,
177618,
206615,
206617,
206618,
212845,
294508,
1240097,
1240099,
},
["Heftiger Blitzeinschlag"] = {
51122,
},
["Tötungsmaschine"] = {
51124,
51128,
438833,
1250715,
},
["Sengender Blick"] = {
51125,
51136,
59866,
59867,
87659,
87660,
87661,
87662,
87663,
87665,
89001,
89002,
89013,
89208,
188513,
194312,
209254,
209255,
209263,
209268,
209278,
209282,
214415,
214419,
214421,
214422,
242711,
247320,
259133,
259136,
308945,
308962,
1282105,
1308818,
},
["Neue Schattengestalt"] = {
51126,
55086,
},
["Zeitbombendetonation"] = {
51132,
},
["Geißelnde Wiederbelebung"] = {
51139,
},
["Summon Searing Gaze Target"] = {
51146,
51147,
},
["Defeated Argent Footman: Summon Scourged Argent Footman"] = {
51148,
},
["Kojotengeist beschwören"] = {
51149,
},
["Kristallbruch"] = {
51150,
},
["Himmelszeltkristalle platzieren"] = {
51151,
},
["Kristalltritt"] = {
51156,
},
["Planarverschiebung"] = {
51162,
153623,
},
["Wirrgespinstwerfer"] = {
51165,
},
["Fierce Lightning Spawner"] = {
51169,
},
["Wütender Angriff"] = {
51170,
181516,
},
["Coyote Spirit Despawn"] = {
51171,
52173,
},
["Blitz zur Wolke"] = {
51172,
},
["A Tangled Skein: Encasing Webs - Effect"] = {
51173,
},
["Leywelpen beschwören"] = {
51175,
},
["Coyote Spirit Depawn Aura"] = {
51176,
},
["Goregek den Hartknöcheljäger beschwören"] = {
51186,
},
["Goregek beschwören"] = {
51187,
},
["Dajik den Wespenjäger beschwören"] = {
51188,
},
["Zepik den Gorlocjäger beschwören"] = {
51189,
},
["Lafoo beschwören"] = {
51190,
51198,
},
["Jaloot beschwören"] = {
51191,
51199,
},
["Moodle beschwören"] = {
51192,
51200,
},
["Cosmetic - Fire Force Shield (Red)"] = {
51193,
},
["Cosmetic - Low Poly Fire"] = {
51195,
56274,
57931,
},
["Dajik beschwören"] = {
51196,
},
["Zepik beschwören"] = {
51197,
},
["Cosmetic - Smoking Corpse"] = {
51201,
250883,
},
["Ghul zerstören"] = {
51202,
},
["Korrodierter Geist"] = {
51203,
1305004,
1310494,
},
["Summon Sanguine Spirit onKill"] = {
51205,
},
["Summon Sanguine Spirit (Missile Burst)"] = {
51208,
},
["Soo-rahms Räucherwerk benutzen"] = {
51210,
},
["Despawn Sanguine Spirits"] = {
51212,
},
["Weather Shrine Active Aura"] = {
51213,
},
["Despawn Sanguine Spirit (visual)"] = {
51214,
},
["Despawn Valgarde Prisoners"] = {
51215,
},
["Lehrling des Alchemisten"] = {
51216,
},
["Sklave von Goregek"] = {
51217,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Flug zum Außenposten der Forscherliga"] = {
51221,
},
["Taxi Path Flavor"] = {
51222,
80010,
},
["Raptor beschwören"] = {
51224,
},
["Increased Attack Power 30"] = {
51225,
},
["Withered Batwing Kill Credit"] = {
51226,
},
["Muddy Mire Maggot Kill Credit"] = {
51227,
},
["Amberseed Kill Credit"] = {
51228,
},
["Chilled Serpent Mucus Kill Credit"] = {
51229,
},
["Alchemist Finklestein Kill Credit"] = {
51232,
},
["Captain Grondel Kill Credit"] = {
51233,
},
["Frenzyheart Hill Aura"] = {
51234,
},
["Dan's Passenger 1 - Abandon"] = {
51238,
},
["Mistwhisper Refuge Aura"] = {
51239,
},
["ZP - Retch! (Bunny Aura)"] = {
51241,
},
["ZP - Retch! (Bunny)"] = {
51242,
},
["Banner platzieren"] = {
51247,
70511,
117788,
156222,
165613,
265924,
272019,
292178,
323154,
375846,
375886,
400489,
400491,
407453,
1218068,
1277187,
1277189,
},
["Banner des Argentumkreuzzugs beschwören"] = {
51249,
},
["Dan's Eject All Passengers"] = {
51254,
},
["Ketten des gefangenen Krokilisken"] = {
51256,
},
["Kontrollierten Krokilisken beschwören"] = {
51257,
51258,
},
["Grenzwarnung"] = {
51259,
51272,
56966,
1290514,
},
["Erhöhte Ausdauer 25"] = {
51263,
},
["Segen von Zim'Abwa"] = {
51265,
},
["Säule des Frosts"] = {
51271,
70702,
70704,
70715,
167171,
281214,
316849,
},
["Increased Crit 15"] = {
51273,
},
["Erhöhte Beweglichkeit 15"] = {
51274,
},
["Leiche einäschern"] = {
51276,
},
["Defeated Argent Footman KC"] = {
51279,
},
["Nebelrufer"] = {
51589,
1266811,
},
["Summon Sanguine Spirit (Short Missile Burst)"] = {
51280,
},
["Sanguine Spirit Pre-Aura"] = {
51282,
},
["Sanguine Spirit Pre-Aura2"] = {
51283,
},
["Feed Pet - Visual"] = {
51284,
},
["Diener von Freya beschwören"] = {
51286,
},
["Chaosblitz"] = {
51287,
69576,
77069,
79939,
116858,
135664,
138559,
156975,
161142,
163308,
164846,
170435,
170442,
170446,
178076,
183227,
183346,
185812,
186523,
186947,
189992,
192956,
193022,
196670,
205121,
211571,
213229,
215279,
215409,
216095,
230852,
235951,
243300,
295420,
394244,
394246,
418558,
434589,
474375,
1217169,
1240170,
1257298,
1275781,
},
["Kill Tribunal Add"] = {
51288,
51289,
},
["Seelendurst"] = {
51290,
51291,
51292,
179870,
},
["Anglergroßmeister"] = {
51293,
64484,
},
["Großmeisterkoch"] = {
51295,
},
["Schmiedekunstgroßmeister"] = {
51298,
},
["Großmeister der Lederverarbeitung"] = {
51301,
},
["Alchemiegroßmeister"] = {
51303,
},
["Ingenieursgroßmeister"] = {
51305,
},
["Standhafter Wille"] = {
51307,
373456,
},
["Schneidergroßmeister"] = {
51308,
},
["Juwelierskunstgroßmeister"] = {
51310,
},
["Großmeister der Verzauberkunst"] = {
51312,
},
["A Tangled Skein: Summon Broken Plague Sprayer"] = {
51314,
},
["Lepraberührung"] = {
51315,
},
["Lobotomisieren"] = {
51316,
163615,
},
["Riesigen Krokilisken beschwören"] = {
51317,
},
["Freya Dummy"] = {
51318,
},
["Sandfarnverkleidung"] = {
51319,
},
["Schamanen Vekjik beschwören"] = {
51321,
},
["Spinnweben"] = {
51322,
157317,
433853,
446550,
448567,
453477,
457781,
1266741,
},
["Verletzter Regensprecher Quest Countdown"] = {
51323,
},
["RJR schießen"] = {
51330,
},
["Apfel treffen"] = {
51331,
},
["Apfel verfehlen"] = {
51332,
},
["Nach Schatz graben"] = {
51333,
51405,
51407,
290857,
290892,
},
["Freya Trigger Dummy"] = {
51335,
},
["Injured Oracle Escort Start"] = {
51341,
},
["Summon Critter Test"] = {
51342,
},
["Razorpine's Fear Effect"] = {
51343,
},
["Razorpine's Fear Aura"] = {
51344,
},
["Uralte Kiste der Drakkari beschwören"] = {
51345,
},
["Rückschlag der Venture Co.!"] = {
51346,
51348,
51349,
51351,
51352,
51353,
51359,
51360,
},
["Sholazar Basin - Freya's Vines"] = {
51354,
},
["Harpunenabschuss"] = {
51355,
},
["Widerwärtiges Erbrochenes"] = {
51356,
54340,
},
["Spinne beschwören"] = {
51357,
149990,
183394,
200739,
309984,
1315902,
},
["Schlittenfahrt"] = {
51358,
},
["Holy Channeling"] = {
51361,
118247,
148466,
},
["Naturwelle"] = {
51365,
},
["Apfel verfehlen, Vogel treffen"] = {
51366,
},
["Pure Evil: Entangling Roots Visual"] = {
51367,
},
["Tickbird Signal to Fall"] = {
51369,
},
["Gespenst der Drakkari beschwören"] = {
51370,
},
["Apfel fällt zu Boden"] = {
51371,
},
["Lightning & Ice Channeling"] = {
51380,
},
["Granate werfen"] = {
51381,
62486,
62487,
108298,
114152,
131414,
131415,
156294,
156655,
174530,
181987,
197699,
197706,
255011,
255248,
279404,
279409,
},
["Forcecast Summon Huge Crocolisk"] = {
51382,
},
["Gefrorene Runenwaffe 2"] = {
51385,
},
["Gefrorene Runenwaffe 3"] = {
51386,
},
["Gefrorene Runenwaffe 4"] = {
51387,
},
["Gefrorene Runenwaffe 5"] = {
51388,
},
["Pure Evil: Saronite Knockback"] = {
51393,
},
["Decimate State"] = {
51394,
},
["Pure Evil: Korfax's Cleave"] = {
51396,
},
["Glänzenden Kristall ausgraben"] = {
51397,
},
["Schimmernde Rüstung ausgraben"] = {
51398,
},
["Leuchtenden Edelstein ausgraben"] = {
51400,
},
["Polierte Platte ausgraben"] = {
51401,
},
["Glitzernden Schatz ausgraben"] = {
51402,
},
["Kristallwirker verschwinden lassen"] = {
51403,
},
["Ritualkristallschlüssel"] = {
51404,
},
["Großer Kampfbär"] = {
51412,
},
["Venomous Breath Aura"] = {
51414,
},
["Digging for Treasure Ping"] = {
51420,
},
["Zerstörerischer Stoß"] = {
51430,
},
["Kraft entladen"] = {
51431,
},
["Hirnlosen Diener beschwören"] = {
51433,
51436,
},
["Segler beschwören"] = {
51435,
},
["Schwelende Knochen"] = {
51437,
51438,
246917,
246918,
289352,
289353,
},
["Glitzernden Hasen ausgraben"] = {
51441,
},
["Segen des glitzernden Hasen"] = {
51442,
},
["Schimmernden Käfer ausgraben"] = {
51443,
},
["Glitzernder Käfer"] = {
51444,
},
["Check in With Bixie: Fizzcrank Airstrip to Dens of Dying Taxi"] = {
51446,
},
["Forcecast Set Oracle Friendly"] = {
51447,
},
["Oracle Intro Quest Complete"] = {
51448,
},
["Runenverderbnis"] = {
51460,
51462,
},
["Eisiges Gesicht"] = {
51461,
53274,
53275,
},
["Furor der Wildherzen"] = {
51469,
59755,
59818,
59821,
},
["Eisenmacht"] = {
51484,
},
["Totem des Erdgriffs"] = {
51485,
},
["Haut der Erde"] = {
51489,
433823,
},
["Gewitter"] = {
51490,
52717,
53071,
55825,
57784,
59154,
60010,
71935,
77556,
79797,
80068,
204406,
204408,
205002,
221092,
222883,
227509,
228947,
238515,
252571,
252589,
252590,
252591,
266009,
266012,
266019,
266021,
266053,
266054,
266055,
270760,
281377,
371773,
372532,
385141,
385168,
385311,
397265,
397266,
397267,
1246513,
},
["Unerbittliche Schläge"] = {
51491,
59039,
},
["Eisenfaust"] = {
51494,
},
["Upper Deck - Bear Mount"] = {
51495,
},
["Meißelstrahl"] = {
51496,
59034,
75184,
},
["Brennende Lohe"] = {
51500,
58579,
86087,
122012,
131781,
206224,
228193,
228197,
228200,
247912,
288494,
427247,
},
["Clear Patrol Quests"] = {
51506,
},
["Steinling beschwören"] = {
51507,
},
["Party-G.R.A.N.A.T.E."] = {
51508,
51510,
},
["Clear Patrol Quests II"] = {
51509,
},
["Eisbrocken werfen"] = {
51511,
51590,
54539,
},
["Aegis von Neltharion"] = {
51512,
},
["Clear Troll Patrol Quests"] = {
51515,
},
["Death Knight Initiate Visual"] = {
51519,
},
["Death Knight Initiate (Male, Human)"] = {
51520,
},
["Death Knight Initiate (Female, Human)"] = {
51534,
},
["Death Knight Initiate (Male, Night Elf)"] = {
51535,
},
["Death Knight Initiate (Female, Night Elf)"] = {
51536,
},
["Death Knight Initiate (Female, Dwarf)"] = {
51537,
},
["Death Knight Initiate (Male, Dwarf)"] = {
51538,
},
["Death Knight Initiate (Male, Gnome)"] = {
51539,
},
["Death Knight Initiate (Female, Gnome)"] = {
51540,
},
["Death Knight Initiate (Male, Draenei)"] = {
51541,
},
["Death Knight Initiate (Female, Draenei)"] = {
51542,
},
["Death Knight Initiate (Male, Orc)"] = {
51543,
},
["Death Knight Initiate (Female, Orc)"] = {
51544,
},
["Death Knight Initiate (Female, Troll)"] = {
51545,
},
["Death Knight Initiate (Male, Troll)"] = {
51546,
},
["Death Knight Initiate (Male, Tauren)"] = {
51547,
},
["Death Knight Initiate (Female, Tauren)"] = {
51548,
},
["Death Knight Initiate (Male, Forsaken)"] = {
51549,
},
["Death Knight Initiate (Female, Forsaken)"] = {
51550,
},
["Death Knight Initiate (Male, Blood Elf)"] = {
51551,
},
["Death Knight Initiate (Female, Blood Elf)"] = {
51552,
},
["Fleisch mit Klauen ergreifen"] = {
51553,
},
["Flutwellen"] = {
51564,
53390,
211991,
231785,
412471,
},
["Dunkle Chitinwächterstiefel"] = {
51568,
},
["Dunkle arktische Gamaschen"] = {
51569,
},
["Dunkler arktischer Brustharnisch"] = {
51570,
},
["Arktische Handgelenksschützer"] = {
51571,
},
["Arktischer Helm"] = {
51572,
},
["Auf Patrouille"] = {
51573,
},
["Strip On Patrol Aura"] = {
51580,
},
["[DND] Creature Random Size (0 - 50)"] = {
51583,
},
["Eisstrom"] = {
51584,
209692,
},
["Urzeitliches Jungtier aufheben"] = {
51592,
51593,
},
["Urzeitliches Jungtier beschwören"] = {
51595,
},
["Cocooned: Player Not On Quest"] = {
51596,
},
["Verseuchten Gefangenen beschwören"] = {
51597,
},
["Cocooned: Player On Quest"] = {
51598,
},
["Gefangenen Fußsoldaten beschwören"] = {
51599,
},
["Hinterkopfschlag"] = {
51601,
80146,
91050,
127433,
163126,
217490,
220956,
244888,
249864,
316068,
338004,
342248,
},
["Rhunoks Ketten"] = {
51606,
51607,
},
["Statische Dämpfung"] = {
51612,
59033,
},
["Priest of Rhunok: Channel to Prophet"] = {
51616,
},
["Cosmetic - Arcane Force Shield (Yellow - Chest x1.25)"] = {
51619,
},
["Wütende Schatten"] = {
51622,
57854,
},
["Sholazar Guardian Heartbeat"] = {
51623,
},
["Goregeks Sklave"] = {
51624,
},
["Tödliche Mischung"] = {
51626,
197044,
},
["Vergiftender Schneid"] = {
51637,
},
["Elemental Rift: Air Rift Visual"] = {
51638,
},
["Rainspeaker Canopy Aura"] = {
51639,
},
["Taunt Flag Targeting"] = {
51640,
},
["Sparktouched Haven Aura"] = {
51641,
},
["Spearborn Encampment Aura"] = {
51642,
},
["Kartak's Hold Aura"] = {
51643,
},
["Mosswalker Village Aura"] = {
51644,
},
["Himmelszeltsäulenaura"] = {
51645,
},
["Gefrorene Erde beschwören"] = {
51648,
},
["Lifeblood Pillar Aura"] = {
51649,
},
["Bristlepine Den Aura"] = {
51650,
},
["Saphirschwarmaura"] = {
51651,
},
["River's Heart Aura"] = {
51652,
},
["Wächteraura der Wolvar"] = {
51653,
},
["Gorloc Guardian Aura"] = {
51654,
},
["BOTM - Create Empty Brew Bottle"] = {
51655,
},
["Mount Mammoth Cue"] = {
51656,
},
["Spottflagge"] = {
51657,
52605,
177735,
177736,
177740,
177741,
177760,
177761,
396061,
396063,
457161,
457165,
1272185,
1272188,
},
["Spaltzahnmammut reiten"] = {
51658,
},
["Geschirr anlegen"] = {
51659,
},
["Mammut übergeben"] = {
51660,
},
["Har'koa at the Altar of Har'koa: Invisibility"] = {
51666,
},
["In Stücke schneiden"] = {
51667,
197020,
},
["Bridle Channel"] = {
51670,
},
["Rammen"] = {
51678,
54107,
54109,
59730,
60206,
61757,
62308,
62345,
67441,
67796,
73740,
78372,
81888,
93492,
142665,
149417,
151686,
160147,
160193,
183922,
212981,
213805,
248780,
251723,
256228,
264254,
275568,
279800,
287099,
327098,
},
["Viehisches Stampfen"] = {
51681,
1231329,
},
["Mordlust"] = {
51690,
57840,
57841,
57842,
61851,
133009,
133010,
163287,
163288,
170687,
194364,
305356,
305359,
305360,
307207,
318541,
319107,
385813,
385814,
424556,
424562,
424564,
470786,
474478,
474483,
1235074,
1235097,
1235100,
1248011,
1248012,
1248032,
1248035,
1248065,
1248603,
1249937,
1259915,
1263280,
},
["BOTM - Empty Bottle Throw - Resolve"] = {
51694,
},
["BOTM - Empty Bottle Throw - Impact Creature"] = {
51695,
},
["BOTM - Empty Bottle Throw - Impact Ground"] = {
51697,
},
["Ehre unter Dieben"] = {
51699,
198031,
198032,
},
["Tor des Altars von Quetz'lun"] = {
51715,
},
["Netherrochenlarve"] = {
51716,
},
["Altar of Quetz'lun: Summon Material You"] = {
51717,
},
["Altar of Quetz'lun: Script Effect Player Cast Mirror Image"] = {
51718,
},
["Altar of Quetz'lun: Material You's Mirror Image Aura"] = {
51719,
},
["Herrschaft über Acherus"] = {
51721,
54055,
},
["Dolchfächer"] = {
51723,
63753,
65955,
67706,
69921,
79584,
79851,
82789,
96098,
97667,
107105,
128044,
133085,
142163,
145422,
148140,
150981,
150982,
156676,
164463,
165755,
173104,
177105,
177119,
178053,
183936,
221515,
226063,
234278,
242485,
267354,
267357,
272380,
273606,
283676,
285005,
286361,
294868,
315951,
326459,
427000,
455907,
458582,
458639,
458654,
464353,
1216641,
1216642,
1247747,
1249931,
1260640,
1260641,
1297429,
1302106,
1302584,
},
["Complete Tenris Mirkblood Quest (TRAP)"] = {
51728,
},
["Segen von Zim'Torga"] = {
51729,
51749,
},
["Shoot (Hemet Nesingwary)"] = {
51736,
},
["Runenklinge prägen"] = {
51737,
51762,
51769,
51770,
51771,
},
["Rotieren"] = {
51739,
51767,
328158,
328239,
330540,
},
["Brandfalleneffekt"] = {
51740,
},
["Suicide (No Log)"] = {
51744,
63417,
},
["Hemet Angriff signalisieren"] = {
51748,
},
["Schreie der Toten"] = {
51750,
193364,
214798,
214817,
},
["Stampfis stampfiger Stampfer"] = {
51752,
},
["Element-Tamer Dagoda: Frost Channel"] = {
51754,
},
["Auf Stampfi aufsitzen"] = {
51757,
},
["Feuerreflexion"] = {
51758,
},
["Stampfi beschwören und aufsitzen"] = {
51759,
},
["Regen der Dunkelheit"] = {
51761,
52149,
52152,
52171,
52180,
157772,
157773,
157780,
157785,
178517,
178518,
429046,
429047,
429049,
},
["Arkanreflexion"] = {
51766,
},
["Scourge Invasion Blood Vat Bunny"] = {
51773,
},
["Brewfest - Relay Race - Intro - Fail Quest"] = {
51778,
},
["Frostfeuerblitz"] = {
51779,
69869,
69984,
70616,
88079,
146762,
164313,
167677,
199219,
431044,
468655,
1295919,
1295925,
},
["Dunklen Runenbeschützer beschwören"] = {
51780,
},
["Wahnsinniger Wutanfall"] = {
51781,
51782,
},
["Statische Entladung"] = {
51783,
140472,
140474,
140475,
220227,
245745,
270610,
296518,
298675,
298682,
298683,
302384,
303366,
303367,
303370,
342243,
391717,
473983,
474174,
474179,
474189,
1218189,
1219504,
1251783,
},
["Spektralstoß"] = {
51786,
72198,
174540,
224175,
294514,
329466,
},
["Mystischer Blitz"] = {
51787,
337344,
},
["Verlorene Seele"] = {
51788,
184646,
195268,
213407,
304043,
333801,
362055,
362342,
362472,
365641,
365650,
365652,
367770,
415007,
},
["Brandfalle erschaffen"] = {
51790,
},
["Wolvar Location Ping"] = {
51791,
},
["Wolvar Location Periodic"] = {
51792,
},
["Gorloc Location Periodic"] = {
51793,
},
["Gorloc Location Ping"] = {
51794,
},
["Shadow Channelling (10 sec)"] = {
51795,
},
["Brewfest - Relay Race - Intro - Quest Complete"] = {
51798,
},
["Runenintelligenz"] = {
51799,
},
["Macht von Malygos"] = {
51800,
},
["Kristalliner Wuchs"] = {
51805,
},
["Kraftfluxus"] = {
51806,
1262719,
1262720,
},
["Arthas' Portal"] = {
51807,
},
["Furor der Blauen"] = {
51808,
},
["Brann Health Checker"] = {
51810,
},
["Complete Tenris Mirkblood Quest (ITEM)"] = {
51812,
},
["The Leaders at Jin'Alai: Summon the Treasure of Chulo the Mad"] = {
51813,
},
["The Leaders at Jin'Alai: Summon the Treasure of Gawanil"] = {
51814,
},
["The Leaders at Jin'Alai: Summon the Treasure of Kutube'sa"] = {
51815,
},
["Taifun"] = {
51817,
55087,
61391,
88074,
88075,
91341,
97636,
97637,
132469,
144205,
162631,
164337,
292155,
292156,
371793,
421636,
421647,
424373,
},
["Potenter Schock"] = {
51819,
61514,
},
["Remove Retainer Items"] = {
51822,
},
["Arthas' Geißeldrakuru"] = {
51825,
},
["Drakuru Transform"] = {
51834,
},
["Cosmetic - Channel Omni"] = {
51835,
405243,
424449,
},
["Bananas Fall to Ground"] = {
51836,
},
["Orange fällt zu Boden"] = {
51837,
},
["Papaya fällt zu Boden"] = {
51839,
},
["Despawn Fruit Tosser"] = {
51840,
},
["Seuchenbringer"] = {
51841,
191485,
332685,
332688,
352135,
352136,
390175,
390178,
},
["Chicken Location Ping"] = {
51843,
},
["Force Cast Fruit Drop Trigger"] = {
51844,
},
["Freyas Wall"] = {
51845,
62906,
62907,
62947,
},
["Verängstigtes Huhn"] = {
51846,
},
["Der Segen der Schankmaid"] = {
51847,
68269,
110167,
286589,
},
["Gestörter Kessel"] = {
51848,
},
["Vampirfledermäuschen"] = {
51851,
},
["Das Auge von Acherus"] = {
51852,
},
["Axt des Monsterjägers"] = {
51853,
},
["Todesblitz"] = {
51854,
51855,
220101,
264106,
289429,
324589,
330926,
340678,
340773,
340783,
341105,
344938,
361215,
387613,
430168,
440195,
453179,
1278893,
1278894,
},
["Siebenfache Vergeltung"] = {
51856,
},
["Frostspalten"] = {
51857,
79093,
79810,
152432,
155289,
159240,
},
["Lage einschätzen"] = {
51858,
51859,
},
["Breaking Through Jin'Alai: Summon Akil'zon"] = {
51861,
},
["Breaking Through Jin'Alai: Summon Zul'Aman Gods Master"] = {
51862,
},
["Breaking Through Jin'Alai: Quest Complete Force Cast"] = {
51863,
},
["Spieler beschwört Narsch"] = {
51864,
},
["Narsch beschwören"] = {
51865,
},
["Narsch treten"] = {
51866,
},
["Nass Say"] = {
51867,
},
["Nass Periodic Say"] = {
51868,
},
["Summon Nass Target Bunny"] = {
51869,
},
["Haarprobe sammeln"] = {
51870,
},
["Nass Kill Credit"] = {
51871,
},
["Haarprobe gesammelt"] = {
51872,
},
["Blutwurm"] = {
51873,
79893,
165763,
196361,
197509,
282186,
},
["Kalter Windstoß"] = {
51877,
191038,
},
["Eisschlitzer"] = {
51878,
},
["Fleisch korrodieren"] = {
51879,
55856,
57076,
72728,
347000,
},
["Geistläuterung"] = {
51886,
66056,
82341,
103550,
234893,
426213,
440012,
},
["Auge von Acherus zurückrufen"] = {
51887,
52694,
},
["Auge von Acherus beschwören"] = {
51888,
416753,
},
["Quest Accept Summon Nass"] = {
51889,
},
["Flug des Auges von Acherus"] = {
51890,
},
["But First My Offspring: Summon Released Offspring of Har'koa"] = {
51891,
},
["Eye of Acherus Visual"] = {
51892,
},
["Har'koas Schnurrhaar"] = {
51895,
},
["Kreischen der Banshee"] = {
51897,
75438,
},
["Ruf der Toten"] = {
51900,
195585,
195587,
195588,
195589,
202441,
202442,
267958,
267959,
346084,
357205,
},
["Traumpeitscher"] = {
51901,
78921,
249237,
},
["Chaos"] = {
51902,
51903,
70802,
308618,
350960,
387506,
394087,
},
["Ghule auf die Scharlachroten beschwören"] = {
51904,
54522,
},
["Death Knight Rune Weapon Scaling"] = {
51906,
},
["Hartknöchel erschießen"] = {
51907,
},
["Cosmetic - Shadowstep"] = {
51908,
127511,
137091,
1242215,
},
["Kickin' Nass and Takin' Manes: Quest Complete (Force Cast)"] = {
51909,
},
["Kickin' Nass: Quest Completion"] = {
51910,
},
["Unsterbliche Entschlossenheit"] = {
51915,
180718,
185561,
191239,
1257914,
},
["Undying Resolve (MAKE VISIBLE TO SUMMONER ONLY)"] = {
51916,
},
["Cosmetic Steam Blast"] = {
51920,
},
["Zerrissener Traum"] = {
51922,
51928,
},
["Eye of Acherus Flight (Boost)"] = {
51923,
},
["Korsarenkostüm"] = {
51926,
403606,
},
["Death_Decay Visual"] = {
51927,
},
["Bloody Explosion (Green)"] = {
51929,
},
["Scourge Troll Transform"] = {
51930,
},
["Orange werfen"] = {
51931,
102865,
115678,
121903,
},
["Banane werfen"] = {
51932,
110216,
110217,
110220,
110221,
130803,
263700,
271645,
370998,
370999,
371043,
374095,
393945,
},
["Papaya werfen"] = {
51933,
},
["Trigger Throw Orange"] = {
51934,
},
["Trigger Throw Bananas"] = {
51935,
},
["Trigger Throw Papaya"] = {
51936,
},
["Visual Flash"] = {
51939,
},
["Destillationsstufen abgeschlossen"] = {
51941,
},
["Destillation abgeschlossen"] = {
51943,
},
["Margarita Kill Credit"] = {
51949,
},
["Dunkeleisenglück"] = {
51952,
},
["Pfeifentabak der Dunkeleisen"] = {
51953,
},
["Hopfen & Malz"] = {
51954,
},
["Düsterer Säufer"] = {
51955,
},
["Ruf der Lebenswächterin"] = {
51957,
},
["Teleport: Zul'Farrak"] = {
51958,
},
["Hühnernetz"] = {
51959,
},
["Frostwyrmreittier"] = {
51960,
},
["Versteck für gefangene Hühner"] = {
51961,
},
["Dschungelpunsch anbieten"] = {
51962,
},
["Rauchwerk des Foltermeisters"] = {
51964,
},
["Geißelverkleidung"] = {
51966,
52191,
52192,
52842,
},
["Mojo des arktischen Bärengottes"] = {
51967,
},
["An End to the Suffering: Quest Accept/Gossip Option"] = {
51968,
},
["Geißelverkleidungsinstabilität"] = {
51971,
},
["Forge Credit"] = {
51973,
51974,
},
["Town Hall Credit"] = {
51976,
51977,
},
["Jormungarschleim"] = {
51978,
},
["Scharlachrote Festung"] = {
51979,
},
["Scarlet Hold Credit"] = {
51980,
},
["Chapel Credit"] = {
51981,
51982,
},
["Große Voraussicht"] = {
51985,
},
["Der Tod reit'"] = {
51986,
391817,
392096,
},
["Donner und Blitz"] = {
51995,
140177,
1288049,
1288074,
1288087,
1288092,
1288235,
1292518,
1314051,
},
["Verhüllen"] = {
52006,
195517,
195519,
},
["Astrales Mutagen"] = {
52009,
},
["Geißelverkleidung endet"] = {
52010,
},
["Erneuernder Strahl"] = {
52011,
},
["Beißen und Zähnefletschen"] = {
52021,
},
["Eisengestalt"] = {
52022,
},
["Schüssel beschwören"] = {
52023,
},
["Ghul anlocken"] = {
52037,
},
["Kill Credit Script Effect"] = {
52038,
68330,
78281,
78512,
},
["Freya Conversation Credit"] = {
52045,
},
["Segen von Zim'Rhuk"] = {
52051,
},
["Explosion Visual"] = {
52052,
71495,
},
["Zielsuchrakete"] = {
52053,
57922,
67192,
93480,
93482,
260811,
260813,
260815,
260829,
260835,
260836,
260837,
260838,
287575,
287576,
312108,
312109,
312126,
1227441,
1227442,
1228335,
},
["Von Sholazar nach Un'Goro teleportieren"] = {
52056,
},
["Vom Un'Goro nach Sholazar teleportieren"] = {
52057,
},
["Blitzfurcht"] = {
52061,
},
["Hochwerfen"] = {
52063,
171664,
},
["Throw Bomb Periodic Aura"] = {
52065,
},
["Der Ruf des Etymidian"] = {
52066,
52081,
52082,
},
["Aura der Regeneration"] = {
52067,
57056,
},
["Blightguard Trigger Remove Disguise"] = {
52068,
},
["Geißelwache entfernt Verkleidung"] = {
52069,
},
["Abenteuerlustigen Zwerg beschwören"] = {
52070,
},
["Mordende Wut"] = {
52071,
},
["Zwerg gibt Orange"] = {
52073,
},
["Zwerg gibt Bananen"] = {
52074,
},
["Etymidian Rider Immunity"] = {
52075,
},
["Zwerg gibt Papaya"] = {
52076,
},
["Trigger Spawn Dwarf"] = {
52078,
},
["Fierce Lightning Impact"] = {
52079,
},
["Knochen anbrechen"] = {
52080,
},
["Ahunaes Messer"] = {
52083,
52090,
},
["Drakuramas Teleport Script 01"] = {
52089,
},
["Drakuramas Teleport 01"] = {
52091,
},
["Temporäre elektrische Ladung"] = {
52092,
52097,
},
["Cosmetic Teleport Effect"] = {
52096,
199497,
},
["Aufladung"] = {
52098,
56458,
286612,
291068,
296266,
324397,
324398,
324402,
324403,
324581,
334634,
},
["Fährtenleser der Wildherzen beschwören"] = {
52100,
},
["Brennende Fäuste"] = {
52101,
76086,
175593,
272668,
272669,
},
["Gorloc schläft"] = {
52102,
},
["Laufanimation Verstohlenheit"] = {
52103,
},
["Brennender Schlag"] = {
52105,
},
["Beam Channel"] = {
52106,
},
["Regeln von Tausendwinter"] = {
52108,
},
["Holzscheite platzieren"] = {
52115,
},
["Pulsierende Splitter"] = {
52117,
52118,
},
["Jaloots Vehemenz"] = {
52119,
},
["Blutmade"] = {
52121,
249251,
},
["Blood Machine Beam"] = {
52122,
},
["Angriff der Himmelsverdunkler"] = {
52124,
52125,
52147,
},
["Maden anstacheln"] = {
52126,
249249,
},
["Gigantischer Schlag"] = {
52139,
},
["Ketten der Mooswandler"] = {
52140,
},
["Dunkelmond-Auge"] = {
52141,
132789,
},
["Mooswandleropfer beschwören"] = {
52142,
},
["Explosive Rune beschwören"] = {
52144,
249268,
},
["Explosive Rune"] = {
52145,
180370,
180375,
180377,
180383,
180385,
256924,
256926,
277625,
277626,
},
["Cosmetic - Love"] = {
52148,
62011,
111786,
129486,
372036,
},
["Fledermausnetz"] = {
52151,
},
["Befestigte Autokanone"] = {
52153,
},
["Glitzerzeug beschwören"] = {
52156,
},
["Mosswalker Quest Credit"] = {
52157,
},
["Mosswalker Self Ping"] = {
52159,
},
["Spuren berichtigen"] = {
52160,
},
["Gekgek's Say Trigger"] = {
52161,
},
["Gekgek's Say Periodic"] = {
52162,
},
["Falsche Spuren"] = {
52163,
},
["Scourge Invasion Blood Machine Beam, Vat"] = {
52164,
},
["Cosmetic - Stun Permanent (no anim)"] = {
52165,
},
["Blood Machine Bunny Dest Machine OnSpawn"] = {
52168,
},
["Mooswandleropfer verheeren"] = {
52170,
},
["Don Carlos' berühmter Hut"] = {
52172,
},
["Dechiffrieren"] = {
52175,
123542,
123545,
123602,
364892,
366214,
366215,
373854,
380552,
380553,
380554,
380555,
380556,
380558,
380559,
380560,
380561,
380562,
380563,
380564,
380565,
380566,
380567,
380568,
380569,
380570,
380571,
380572,
380573,
380574,
380575,
380576,
380577,
380578,
380579,
380580,
380581,
380582,
380583,
380584,
380585,
380586,
380587,
380588,
380589,
380590,
380591,
380592,
380593,
380594,
380595,
380596,
380597,
380598,
380599,
380600,
380601,
380602,
380603,
380604,
380605,
380606,
380607,
380608,
380609,
380610,
380611,
380612,
380613,
380614,
380615,
380683,
380684,
380686,
380687,
380688,
380689,
380690,
380691,
380692,
380693,
380694,
380695,
380696,
380697,
380698,
380699,
380700,
380701,
380702,
380703,
380704,
380705,
380706,
380707,
380708,
380709,
380710,
380711,
380712,
380713,
380714,
380715,
380716,
380718,
380719,
380720,
380721,
380722,
380723,
380724,
380725,
380726,
380727,
380728,
380729,
380731,
380732,
380733,
380734,
380735,
380736,
380737,
380738,
380739,
380740,
380741,
380742,
380743,
380744,
380745,
380746,
380747,
380748,
380749,
380750,
380752,
380943,
380944,
380945,
380946,
380947,
380948,
380949,
380950,
380951,
380952,
380953,
380954,
380955,
380956,
380957,
380958,
380959,
380960,
380961,
380962,
380963,
380964,
380965,
380966,
380967,
380968,
380969,
380970,
380971,
380972,
380973,
380974,
380975,
380976,
380977,
380978,
380979,
380980,
380981,
380982,
380983,
380984,
380985,
380986,
380987,
380988,
380989,
380990,
380991,
380992,
380993,
380994,
380995,
380996,
380997,
380998,
380999,
381000,
381001,
381002,
381003,
381004,
381005,
381176,
381177,
381178,
381179,
381180,
381181,
381182,
381183,
381184,
381185,
381186,
381187,
381188,
381189,
381190,
381191,
381192,
381193,
381194,
381195,
381196,
381197,
381198,
381199,
381200,
381201,
381202,
381203,
381204,
381205,
381206,
381207,
381208,
381209,
381210,
381211,
381212,
381213,
381214,
381215,
381216,
381217,
381218,
381219,
381220,
381221,
381222,
381223,
381224,
381225,
381226,
381227,
381228,
381229,
381233,
381234,
381235,
385631,
394780,
394789,
398365,
398368,
398369,
398371,
398372,
398374,
398375,
399865,
399866,
399867,
399868,
399869,
399870,
399871,
399872,
399873,
399874,
399875,
399876,
399877,
399878,
399879,
399880,
399881,
399882,
399883,
399884,
399885,
399886,
399887,
399888,
399889,
399890,
399891,
399892,
399893,
399894,
399895,
399896,
399897,
399898,
399899,
399900,
399901,
399902,
399903,
399904,
399905,
399906,
399907,
399908,
399909,
399910,
399911,
399912,
399913,
399914,
399915,
399916,
399917,
399918,
399919,
399920,
399921,
399922,
399924,
399925,
399926,
399927,
399928,
399929,
399930,
399931,
399932,
409482,
410722,
410775,
417096,
417097,
417098,
417099,
417100,
417101,
417102,
417103,
417104,
417105,
417106,
417107,
417108,
417110,
417111,
417112,
417113,
417114,
417115,
417116,
417117,
417118,
417119,
417461,
417877,
417879,
417880,
417882,
417883,
418518,
419941,
420460,
420708,
421623,
421628,
424532,
425647,
425815,
425817,
425835,
425844,
425845,
425862,
425863,
425865,
425866,
425868,
425869,
425870,
426085,
426087,
429005,
429027,
430348,
430506,
431005,
434849,
437075,
439420,
451741,
},
["Grab der Herzlosen"] = {
52182,
},
["Bindungen der Unterwerfung"] = {
52185,
},
["I Sense a Disturbance: Summon Har'koa's Kitten"] = {
52186,
},
["I Sense a Disturbance: Character Force Cast From Gossip"] = {
52187,
},
["I Sense a Disturbance: Abandon Vehicle"] = {
52189,
},
["Gargoylevehikel beschwören"] = {
52190,
},
["Force Cast Scourge Disguise"] = {
52193,
},
["Force Cast Summon Gargoyle"] = {
52194,
},
["Frostbrutbezwinger"] = {
52196,
53112,
},
["Rolle in der Brust"] = {
52198,
},
["Vic's Plane Dummy"] = {
52199,
},
["Vics Flugmaschine beschwören"] = {
52200,
},
["Gundamschuss"] = {
52201,
52202,
},
["Gargoyle Flight: Abandon Vehicle"] = {
52203,
},
["Passagier 3 auswerfen"] = {
52205,
64631,
},
["Eingesprungener Gesichtszermalmer"] = {
52206,
52631,
69504,
71164,
83008,
89566,
},
["Humanoiden verschlingen"] = {
52207,
52632,
53110,
53111,
69503,
71163,
83007,
},
["Rainspeaker Treasures: Invisibility"] = {
52213,
},
["Rainspeaker Treasures: See Invisibility"] = {
52214,
},
["Kartak and Sparktouched: Invisibility"] = {
52215,
},
["Kartak and Sparktouched: See Invisibility"] = {
52217,
},
["Vics Flugmaschine"] = {
52218,
},
["Der Atem von Har'koa"] = {
52219,
},
["Leere des Seelenbrunnens"] = {
52222,
},
["Quetschen"] = {
52223,
64123,
64125,
64126,
76026,
76038,
95463,
153269,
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
174923,
220601,
258058,
271831,
292794,
},
["Cosmetic - Infected Wounds"] = {
52225,
},
["Flugmaschine landen"] = {
52226,
56793,
},
["Seuchenkessel verdünnen"] = {
52227,
},
["Seucheninfiziert"] = {
52230,
},
["Cauldron Diluted Effect"] = {
52231,
},
["Alarmierte Seuchenwache beschwören"] = {
52232,
},
["Teleport Visual (Evil)"] = {
52233,
52235,
},
["Summon Pumpkin Burst Delay"] = {
52236,
},
["Zerschmetterndes Stampfen"] = {
52237,
59529,
80613,
126232,
131046,
139378,
142771,
157291,
157307,
157308,
157310,
157311,
166032,
182866,
182868,
211785,
218305,
224440,
224513,
228388,
232202,
232203,
254877,
269674,
275552,
319188,
322978,
329909,
343072,
372701,
395402,
395404,
395407,
417945,
445559,
1230619,
1230621,
1230634,
1231887,
1231890,
1231893,
1257502,
1264344,
},
["Drakuramas Teleport Script 02"] = {
52239,
},
["Drakuramas Teleport 02"] = {
52240,
},
["Dark Banish State"] = {
52241,
},
["Foundation for Revenge: Soul Font Void Channel"] = {
52242,
},
["Orange Radiation, Small"] = {
52243,
},
["Spuk betören"] = {
52244,
},
["Seuchenkristall sammeln"] = {
52245,
},
["Dan's Passenger 2 - Abandon"] = {
52246,
},
["Auf den Kristall zielen"] = {
52247,
},
["Kill Credit - Blighted Geist"] = {
52248,
},
["Quetz'luns Luftverhexung"] = {
52249,
},
["Quetz'luns Verhexung"] = {
52250,
},
["Quetz'luns Verhexungsstecken"] = {
52251,
},
["Kontrollkanalisierung"] = {
52252,
52389,
52487,
53102,
},
["Luft-Luft-Rakete"] = {
52254,
},
["Motor brennt"] = {
52255,
},
["Vic's Flying Machine Validate"] = {
52256,
},
["Geernteten Seuchenkristall beschwören"] = {
52258,
},
["Vic's Flying Machine Aggro Dummy"] = {
52259,
},
["Vic's Flying Machine Aggro Periodic"] = {
52260,
},
["Seuchenkristallfalle"] = {
52261,
},
["In die Ecke gedrängt und wütend!"] = {
52262,
},
["Gestohlenes Pferd"] = {
52263,
},
["Gestohlenes Pferd abgeben"] = {
52264,
},
["Repo"] = {
52265,
},
["Den dunklen Reiter rufen"] = {
52266,
},
["Despawn Horse"] = {
52267,
},
["Blitzexplosion"] = {
52269,
54916,
137233,
138196,
224128,
},
["Gewaltiges Krachen"] = {
52271,
168944,
168959,
168961,
279696,
279697,
},
["Gorloc fressen"] = {
52274,
},
["Schattenreich"] = {
52275,
52357,
52359,
52693,
260542,
441868,
1266188,
},
["Kartak beschwören"] = {
52276,
},
["Todesstreitross beschwören"] = {
52277,
52291,
52382,
},
["Quetz'luns Feuerverhexung"] = {
52278,
},
["Hell Hath a Fury: High Priestess Tua-Tua on Burn"] = {
52279,
},
["Entfesseltes Streitross"] = {
52280,
},
["Flamme des Sehers"] = {
52281,
},
["Brüllen des Kriegsherrn"] = {
52283,
},
["Quetz'luns Frostverhexung"] = {
52287,
},
["Dunklen Reiter von Acherus beschwören"] = {
52289,
},
["Elementarmeisterschaft"] = {
52290,
394670,
},
["Despawn Dark Rider of Acherus"] = {
52294,
},
["DK 1"] = {
52298,
52299,
52300,
52301,
52312,
},
["Hell Hath a Fury: High Priest Hawinni on Frozen"] = {
52303,
},
["Sputum gesammelt"] = {
52306,
},
["Hydrasputum"] = {
52307,
},
["Sputumprobe nehmen"] = {
52308,
},
["Kriegerwillen"] = {
52309,
},
["Todesstreitrossrennen starten"] = {
52313,
52360,
},
["Ladungen platzieren"] = {
52315,
},
["Verteidigen"] = {
52317,
62552,
62719,
64100,
64101,
66482,
142174,
142392,
236018,
254736,
254738,
260830,
269110,
415971,
415975,
427342,
427359,
},
["Holzfällerschlag"] = {
52318,
},
["Requiem des Reiters"] = {
52319,
},
["Hell Hath a Fury: Random Circumference Point Ice Chunk"] = {
52320,
},
["Beharrlichkeit der Götter"] = {
52321,
52323,
},
["Ladungen detonieren"] = {
52322,
},
["Explosion des Geißelwagens"] = {
52324,
},
["Explode Scourgewagon:Roller"] = {
52325,
},
["Schattenhaftes Anspringen"] = {
52327,
183742,
183758,
189187,
245738,
245741,
245742,
254143,
254144,
254151,
254585,
254586,
254587,
387673,
387680,
387693,
387698,
1234231,
1234232,
1234235,
},
["Formbarer Schlamm"] = {
52328,
},
["Explode Scourgewagon:Frame"] = {
52329,
},
["Explode Scourgewagon:Grill"] = {
52330,
},
["Explode Scourgewagon:Wheel"] = {
52332,
},
["Soo-holu beschwören"] = {
52333,
},
["Kruder Schlamm"] = {
52334,
},
["Geißelverkleidung fallenlassen"] = {
52335,
},
["DK 1 Trigger Missile"] = {
52336,
52337,
},
["Brocken schleudern"] = {
52338,
55818,
57618,
59464,
59733,
62306,
67440,
78371,
84562,
84662,
84769,
93763,
114906,
124993,
125000,
133008,
145569,
},
["Har'koas Geist"] = {
52340,
},
["Brodelndes Böses"] = {
52342,
},
["Krik'Thir Subboss Aggro Trigger"] = {
52343,
},
["Uraltes Böses"] = {
52345,
},
["Reiterfähigkeiten"] = {
52347,
},
["Rennen starten"] = {
52348,
293258,
344647,
},
["Übernehmen"] = {
52349,
52350,
333522,
},
["Quetz'luns Schutz"] = {
52351,
},
["Fleisch verschlingen"] = {
52352,
52467,
58758,
58762,
70393,
245101,
323696,
330586,
337943,
},
["Script Effect - Creature Capture GUID to Dot Variable"] = {
52353,
},
["Script Effect - Creature Attack GUID from Dot Variable"] = {
52354,
},
["Quest Complete Credit Credit"] = {
52355,
},
["Schnelle Pfoten"] = {
52358,
},
["Todesrennen beendet"] = {
52361,
},
["Ruf des Reiters"] = {
52362,
},
["Salanar rufen"] = {
52363,
},
["Verteidiger teleportieren"] = {
52364,
},
["Split Teleport (Horde) (Boat 1)"] = {
52365,
},
["Quetz'luns Ritual"] = {
52366,
},
["You Reap What You Sow: Quetz'lun's Ritual 02"] = {
52367,
},
["Sprengladungen detonieren"] = {
52369,
52371,
},
["Periodic Despawn Check"] = {
52370,
},
["Macht wiedererlangen"] = {
52381,
265578,
},
["Cosmetic - Periodic Cower Effect"] = {
52384,
},
["Cosmetic - Periodic Cower"] = {
52385,
},
["You Reap What You Sow: Ritual Bunny Channel"] = {
52388,
},
["Diener von Drakuru betören"] = {
52390,
},
["Wilder Wutanfall"] = {
52400,
1225210,
},
["Betäubende Macht"] = {
52402,
},
["Geschmolzenen Golem beschwören"] = {
52405,
},
["WotLK Prologue Light Beam"] = {
52407,
},
["Zephyriumexplosion"] = {
52408,
66676,
},
["Destructive Ward Kill Credit"] = {
52409,
},
["Zephyriumladung platzieren"] = {
52410,
54026,
468724,
468726,
},
["Darmuk Kill Credit Pulse"] = {
52412,
},
["Darmuk Kill Credit to Master"] = {
52413,
},
["Minenwagen ziehen"] = {
52414,
52465,
52595,
},
["Zephyrium tragen"] = {
52415,
52418,
66271,
},
["Minenwagen beschwören"] = {
52416,
141550,
141554,
},
["Zephyriumladung fallenlassen"] = {
52417,
},
["Abwehr"] = {
52419,
52420,
52879,
59181,
92614,
92615,
114274,
184778,
256711,
},
["Wyrmrest Defender: On Low Health Boss Emote to Controller - Random"] = {
52421,
},
["Zero Tolerance Heartbeat Script"] = {
52422,
},
["Kopftrauma"] = {
52425,
},
["Servant of Drakuru Heartbeat Periodic"] = {
52426,
},
["WotLK Prologue Light Beam, minor"] = {
52427,
},
["Force Unit to cast Light Beam, minor"] = {
52428,
},
["Verzerrter Geist"] = {
52430,
},
["Verzerrter Körper"] = {
52431,
},
["Brandstoß"] = {
52433,
59530,
},
["Scharlachrote Kanone"] = {
52435,
},
["Scharlachroter Kanonenangriff"] = {
52436,
},
["Huschenden Schwärmer beschwören"] = {
52438,
52439,
},
["Schwarm"] = {
52440,
56158,
56159,
56281,
157920,
157921,
157936,
214450,
214456,
225202,
310414,
446272,
1266549,
1266553,
},
["Abkühlen"] = {
52441,
52443,
101512,
179370,
179371,
219090,
374399,
398845,
453118,
},
["Kontrolle über eine Scharlachrote Kanone"] = {
52447,
},
["Summon Skittering Infector Periodic"] = {
52448,
},
["Huschenden Infizierer beschwören"] = {
52449,
52450,
},
["Ghule beschwören"] = {
52451,
52478,
70612,
102603,
102604,
102607,
306097,
},
["Breaking Through Jin'alai: Summon Jan'Alai"] = {
52452,
},
["Breaking Through Jin'Alai: Summon Halazzi"] = {
52453,
},
["Breaking Through Jin'Alai: Summon Nalorakk"] = {
52454,
},
["PvP Vehicle Health Regen Suppression"] = {
52455,
},
["Drak'aguuls Soldaten"] = {
52457,
},
["Drak'aguuls Befehle"] = {
52458,
},
["Ende der Runde"] = {
52459,
},
["Unaufhaltsamer Wutanfall"] = {
52461,
53172,
54356,
},
["Im Minenwagen verstecken"] = {
52462,
52463,
},
["Scharlachroten Minenarbeiter beschwören"] = {
52464,
},
["Drakkarifluch"] = {
52466,
},
["Gabe des Ernters"] = {
52479,
52481,
52482,
},
["Ghul explodieren"] = {
52480,
58825,
},
["Har'koa at Zim'Torga: Invisibility & Mod Scale"] = {
52483,
},
["Zim'Torga: See Har'koa at Zim'Torga Invisibility"] = {
52484,
},
["Altar of Har'koa: See Har'koa at the Altar of Har'koa Invisibility"] = {
52485,
},
["You Reap What You Sow: Quest Complete Force Cast"] = {
52486,
},
["Aufgeblähte Monstrosität betören"] = {
52488,
},
["You Reap What You Sow: Respawn Chain Bunnies"] = {
52489,
},
["Scarlet Miner Ghoul Transform"] = {
52490,
},
["Elementare Erleuchtung"] = {
52495,
},
["Flatulenz"] = {
52497,
59564,
},
["Scarlet Ghoul Counter"] = {
52500,
},
["Machterfüllte Aura des Mondkin"] = {
52503,
},
["Scarlet Miner Ghost Transform"] = {
52505,
},
["Wutprankes Präsenz"] = {
52507,
},
["Aufbrechende Nähte"] = {
52508,
52510,
52811,
54106,
59576,
59579,
59580,
},
["Tharon'jas Gabe"] = {
52509,
},
["Oracle Faction Tracking Quest"] = {
52511,
},
["Web Wrap - Kill Webs"] = {
52512,
},
["Gothik Ghoul Ping"] = {
52513,
52514,
},
["Wolvar Faction Tracking Quest"] = {
52515,
},
["Burst at the Seams:Bone"] = {
52516,
},
["Scarlet Ghoul Credit"] = {
52517,
},
["Summon Artruis Quest Complete"] = {
52518,
},
["Ghulplosion"] = {
52519,
52672,
53278,
53632,
58137,
},
["Explode Abomination:Meat"] = {
52520,
},
["Ghulzap"] = {
52521,
},
["Hämotoxin"] = {
52522,
52871,
58781,
58782,
354124,
1291471,
},
["Explode Abomination:Bloody Meat"] = {
52523,
},
["Blendende Netze"] = {
52524,
59365,
85826,
},
["Gallenschleim"] = {
52527,
58810,
245119,
},
["Split Teleport (Horde) (Boat 2)"] = {
52528,
},
["Schlickschlitteraal beschwören"] = {
52533,
},
["Fixate Trigger"] = {
52536,
74926,
1285906,
},
["Forceitem Goregek"] = {
52542,
},
["Forceitem Dajik"] = {
52544,
},
["Forceitem Zepik"] = {
52545,
},
["Initiate Kill Check"] = {
52546,
},
["Forceitem Lafoo"] = {
52547,
},
["Forceitem Jaloot"] = {
52548,
},
["Forceitem Moodle"] = {
52549,
},
["Wolvar schläft"] = {
52550,
},
["Machterfüllter Baum des Lebens"] = {
52553,
},
["Dispel Scarlet Ghoul Credit Counter"] = {
52555,
},
["Drostan beschwören"] = {
52556,
},
["Force Master to Cast Summon"] = {
52559,
},
["Blut des Alten Gottes beschwören"] = {
52560,
},
["Arthas' Zombiefänger"] = {
52562,
},
["Verderbnis des Alten Gottes"] = {
52564,
82361,
82363,
},
["Trollexplosion"] = {
52565,
252291,
},
["Kobaltbeinplatten"] = {
52567,
},
["Kobaltgürtel"] = {
52568,
},
["Kobaltstiefel"] = {
52569,
},
["Kobaltbrustharnisch"] = {
52570,
},
["Kobalthelm"] = {
52571,
},
["Kobaltschultern"] = {
52572,
},
["Drostan On Spawn"] = {
52573,
},
["Fuel for the Fire:Troll Explosion"] = {
52575,
},
["Elektromagnetischer Puls"] = {
52576,
54735,
54750,
467559,
1213380,
},
["Explode Troll:Meat"] = {
52578,
},
["Explode Troll:Bloody Meat"] = {
52580,
},
["Flesh Visual"] = {
52582,
},
["Einfluss des Alten Gottes"] = {
52583,
52584,
},
["Cue Drostan Response Set 1"] = {
52585,
},
["Assign Kill Credit to Master"] = {
52587,
64095,
},
["Skelettgreifenflucht"] = {
52588,
52589,
},
["Forcecast See Chicken Invis"] = {
52591,
},
["Fluch der Ermüdung"] = {
52592,
59368,
76094,
},
["Aufgeblähte Monstrosität Totstellen"] = {
52593,
},
["Forcecast See Treasure Invis"] = {
52594,
},
["Medaillon von Mam'toth"] = {
52596,
},
["Kapitel II"] = {
52597,
},
["Ebon Hold: Chapter II, Skybox"] = {
52598,
},
["Außerhalb der Umgrenzung"] = {
52599,
},
["Wütendes Mammut"] = {
52600,
},
["Enraged Mammoth: Trample Aura for On Death Kill Credit"] = {
52607,
},
["Laterne werfen"] = {
52608,
81764,
341689,
},
["Wildes Brüllen"] = {
52610,
62071,
285994,
285996,
285998,
290574,
290575,
456146,
1245492,
1245505,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 01"] = {
52614,
},
["Frosti"] = {
52615,
},
["Häuptling der Drakkari beschwören"] = {
52616,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 02"] = {
52617,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 03"] = {
52618,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Glow Visual"] = {
52619,
},
["Drakkari Chieftain Kill Credit"] = {
52620,
},
["Rune prägen"] = {
52622,
},
["Runenmacht"] = {
52623,
138214,
189096,
195191,
},
["Nachbrennen"] = {
52624,
59183,
279655,
},
["Schwert in der Brust"] = {
52625,
},
["Pfeil ins Gesicht"] = {
52627,
},
["Kampfrunen"] = {
52630,
},
["Leerenstoß"] = {
52633,
60590,
77475,
102598,
153320,
170111,
186128,
186129,
186130,
186292,
190224,
236992,
280056,
294638,
294639,
294640,
315919,
317695,
318525,
318532,
430157,
472271,
1226803,
1227052,
1231882,
1233814,
1239828,
1239829,
1240853,
1240854,
1245798,
1252952,
1252953,
1269172,
1269173,
1269183,
1269926,
1270066,
},
["Leerenschild"] = {
52634,
58813,
102599,
115236,
115240,
132711,
146789,
146790,
157425,
177268,
202455,
286310,
302322,
314035,
316785,
443254,
457969,
1213562,
1215567,
1220595,
1252511,
1253593,
1253828,
1265994,
1293007,
},
["See Acherus Invisibility"] = {
52637,
},
["Cowardly Peasant Trigger"] = {
52638,
},
["Kraft der Schmiede"] = {
52640,
},
["Federgetriebener Umhang"] = {
52641,
},
["Stumpfe Waffen"] = {
52642,
52643,
59143,
59144,
},
["Hexed Caches: Hex Master"] = {
52644,
},
["Frigid Breach Area Aura"] = {
52646,
},
["Verhexung der Pein"] = {
52647,
},
["Verhexung der Sprachen"] = {
52652,
},
["Tikizauberentferner"] = {
52655,
},
["Cosmetic - Stun Permanent (Freeze Anim)"] = {
52656,
},
["Temporalvortex"] = {
52657,
58816,
102600,
245089,
424144,
},
["Statische Überladung"] = {
52658,
52659,
53337,
76650,
92067,
92068,
135596,
136036,
191602,
},
["Arkane Welle"] = {
52660,
58817,
},
["Spark of Ionar Visual"] = {
52662,
},
["Random Lightning Visual"] = {
52663,
56327,
56914,
64785,
},
["Random Lightning Visual Effect"] = {
52664,
56328,
56915,
64784,
449847,
},
["Kranker Auswurf"] = {
52666,
58824,
},
["Spark of Ionar Visual Trigger"] = {
52667,
59833,
},
["Yaras Schwert"] = {
52668,
},
["Tikiderwischzeremonie"] = {
52669,
},
["Enchanted Tiki Dervish: Enchanted Tiki Dervish Glow Visual"] = {
52670,
},
["Bogenbrand"] = {
52671,
59834,
},
["Drek'Maz' Tiki"] = {
52673,
},
["Tiris magische Zauberformel"] = {
52674,
},
["Drakuramas Teleport Script 03"] = {
52676,
},
["Drakuramas Teleport 03"] = {
52677,
},
["Szepteraura des Teleporters"] = {
52678,
},
["Rote Strahlung"] = {
52679,
54189,
76013,
},
["Voltarus Blight Beam RH"] = {
52681,
},
["Honor Challenge: Summon Challenge Flag Object"] = {
52682,
},
["Scharlachroter Ghul"] = {
52683,
},
["Geißelgreif"] = {
52685,
},
["Voltarus Blight Beam LH"] = {
52686,
},
["Bombard the Ballistae: Knockback"] = {
52687,
},
["Voltarus Blight Beam 02"] = {
52688,
},
["Ghulsprung"] = {
52689,
52690,
},
["Reiter getötet"] = {
52692,
},
["Voodoopuppe"] = {
52695,
122151,
285402,
289948,
},
["Fesselnde Ketten"] = {
52696,
58823,
73447,
73448,
73449,
79589,
139647,
358323,
358330,
358331,
358332,
365857,
365897,
},
["Noths Spezialgebräu"] = {
52697,
},
["Rune von Tordon"] = {
52698,
},
["Rune schmelzen"] = {
52699,
},
["Blitzgeladen"] = {
52700,
52701,
52710,
64889,
64975,
140268,
198733,
198734,
202886,
202887,
1287980,
},
["Aufgeladenes Totem des Wachens"] = {
52703,
},
["Späherschock"] = {
52705,
},
["Seuchenkessel erschaffen"] = {
52706,
},
["See Noth Invisibility"] = {
52707,
},
["Fleisch stehlen"] = {
52708,
52709,
52711,
52712,
},
["Runenweben"] = {
52713,
},
["Belebende Rune"] = {
52714,
},
["Cue Drostan Response Set 2"] = {
52725,
},
["Cue Drostan Response Set 3"] = {
52726,
},
["Cue Drostan Response Set 4"] = {
52727,
},
["Cue Drostan Response Set 5"] = {
52728,
},
["Cue Drostan Response Set 6"] = {
52729,
},
["Cue Drostan Response Set 7"] = {
52730,
},
["Cue Drostan Response Set 8"] = {
52731,
},
["Cowardly Citizen Trigger"] = {
52732,
},
["Armschienen der gefangenen Seelen"] = {
52733,
},
["Dajiks Balance"] = {
52734,
52735,
},
["Verzauberungspergament"] = {
52739,
},
["Waffe werfen"] = {
52740,
59138,
59259,
135676,
135691,
135878,
138775,
138785,
138793,
138993,
138996,
138999,
139000,
158659,
158660,
158662,
166081,
1263448,
},
["Tinktur des Dunkelheilers"] = {
52741,
},
["Kopfklatscher"] = {
52743,
},
["Funken beschwören"] = {
52746,
237040,
237041,
237042,
237043,
237044,
245042,
245056,
245057,
},
["Riesiger Appetit"] = {
52748,
52749,
326054,
},
["Einschlagender Schuss"] = {
52754,
59148,
346832,
},
["Multischusseinschlag"] = {
52755,
59147,
},
["Drostans Angelstuhl beschwören"] = {
52757,
},
["Durchstechender Pfeil"] = {
52758,
113479,
113559,
113564,
},
["Bogenschweißung"] = {
52762,
52763,
59085,
59086,
59097,
217725,
413818,
},
["Gezackter Pfeil"] = {
52764,
},
["Zeitkrümmung"] = {
52766,
80353,
145534,
162128,
173106,
189359,
227665,
244645,
267575,
287925,
342242,
350249,
397571,
428941,
456662,
459065,
459070,
459074,
},
["Bürgermeister Quimby"] = {
52768,
},
["Verwundender Schlag"] = {
52771,
58830,
69651,
75571,
140049,
239811,
},
["Fluch der Strapazen"] = {
52772,
},
["Stahl erneuern"] = {
52774,
59160,
},
["Eskorte beschwören"] = {
52775,
243696,
1289982,
},
["Spark Despawn"] = {
52776,
},
["Überredender Schlag"] = {
52781,
},
["Zur Schwarzen Festung teleportieren"] = {
52782,
},
["Zu den Östlichen Pestländern teleportieren"] = {
52784,
},
["Interrogation Quest Credit"] = {
52794,
},
["Samenkapsel beschwören"] = {
52796,
},
["Befragung"] = {
52805,
52806,
},
["Glühender Zorn"] = {
52812,
60430,
77777,
96917,
103905,
141532,
141534,
388721,
388724,
457803,
458910,
},
["Arktische Winde"] = {
52814,
162319,
162320,
},
["Schlüssel des Kriegslords Zol'Maz"] = {
52815,
},
["Rampage: Akali Chain Anchor On Disturb"] = {
52816,
},
["Glyphe"] = {
52817,
},
["Seuche versprühen"] = {
52822,
},
["Blühende Dalaranblume"] = {
52828,
},
["Dalaran Flower Grow - Summon Flowers"] = {
52832,
},
["Rampage: Akali's Chains - Left Front Paw"] = {
52833,
},
["Rampage: Akali's Chains - Right Front Paw"] = {
52834,
},
["Rampage: Akali's Chains - Right Rear Paw"] = {
52837,
},
["Rampage: Akali's Chains - Left Rear Paw"] = {
52838,
},
["Eskortaura beschwören"] = {
52839,
},
["Rampage: Akali's Aura Counter"] = {
52841,
},
["Mondlichttinte"] = {
52843,
},
["Rampage: Rear Paw Invisible Stun Channel"] = {
52844,
},
["Brewfest Mount Transformation (Faction Swap)"] = {
52845,
},
["Zu Coren porten"] = {
52850,
},
["Escort Dummy 00"] = {
52851,
},
["Wolvarverbeugung"] = {
52853,
52854,
},
["Cosmetic - Low Poly Fire (with Sound)"] = {
52855,
71597,
},
["Rampage: Drain Power Effect"] = {
52860,
},
["Wind verschlingen"] = {
52862,
},
["Drakuru Betrayal Teleport"] = {
52863,
},
["Wasser verschlingen"] = {
52864,
},
["Combat Pulse"] = {
52865,
},
["Windschere"] = {
52870,
317258,
},
["Forceitem Xink's Shredder"] = {
52872,
},
["Offene Wunde"] = {
52873,
1266488,
},
["Orakelflip"] = {
52876,
52877,
},
["Gegenangriff"] = {
52881,
52883,
106522,
213386,
213389,
401296,
},
["Stachelfalle"] = {
52886,
52887,
189222,
189223,
324305,
324343,
331321,
331341,
331349,
331353,
400340,
},
["Durchdringender Stoß"] = {
52890,
91426,
},
["Lied von Wind und Wasser"] = {
52892,
},
["Zauberdämpfung"] = {
52896,
52898,
59176,
59177,
},
["Koltira Transform"] = {
52899,
},
["Donnerblitz"] = {
52905,
52906,
52907,
59167,
151153,
151154,
151160,
390449,
415901,
416557,
416729,
417210,
444407,
444418,
444420,
452335,
452445,
},
["Verärgerten Käfer ausgraben"] = {
52917,
},
["Antimagische Barriere"] = {
52918,
205725,
205727,
},
["Giftige Käfer zerquetschen"] = {
52920,
},
["Überspringender Blitz"] = {
52921,
52924,
105404,
107220,
107222,
107264,
107265,
111205,
111259,
115025,
115026,
115032,
115033,
136193,
136198,
136199,
136224,
136226,
138434,
138435,
138473,
139106,
185973,
191976,
191978,
195109,
218531,
218532,
227269,
227270,
229430,
303127,
459358,
1297778,
1297790,
1305810,
},
["Die Sühne des Inquisitors"] = {
52922,
52923,
},
["Valroths Pein"] = {
52926,
},
["Dig Up Disgruntled Bug Cover"] = {
52928,
},
["Valroths Überreste beschwören"] = {
52929,
},
["Rampage: Quest Complete Force Cast"] = {
52932,
},
["Rampage: Summon Zul'Aman Gods Master"] = {
52933,
},
["Rampage: Summon Akil'zon"] = {
52934,
},
["Rampage: Summon Halazzi"] = {
52935,
},
["Rampage: Summon Jan'alai"] = {
52936,
},
["Rampage: Summon Nalorakk"] = {
52937,
},
["Stechender Schleim"] = {
52938,
52939,
},
["Zeit zum Schlafen!"] = {
52940,
},
["Lied der Läuterung"] = {
52941,
},
["Pulsierende Schockwelle"] = {
52942,
52961,
59836,
59837,
},
["Blitzschlagwirbel"] = {
52943,
126522,
309666,
},
["See Chapel Invisibility"] = {
52950,
},
["Chapel Invisibility"] = {
52951,
},
["Cosmetic - Fire Force Shield Dark State"] = {
52952,
},
["Beschwörungsjuwel des Propheten von Akali"] = {
52956,
},
["Blitznova"] = {
52960,
56495,
56502,
57322,
59835,
64216,
65279,
77601,
84544,
136489,
136490,
140574,
140628,
160860,
160863,
220106,
235766,
235874,
270957,
278458,
358131,
},
["Sonnenstrahlwasser sammeln"] = {
52963,
},
["Funkenfuror"] = {
52964,
52965,
52966,
56322,
56323,
56324,
},
["Sonnenstrahlherzblut erschaffen"] = {
52967,
},
["Herzblutzorn"] = {
52968,
},
["Zerstreuung"] = {
52972,
},
["Heimtückisches Heulen"] = {
52974,
259913,
},
["Eisige Absorption"] = {
52979,
52980,
},
["Rejeks Schwert mit Blut benetzen"] = {
52981,
52992,
},
["Akalis Immunität"] = {
52982,
},
["Akalis Betäubung"] = {
52989,
},
["Duellflagge"] = {
52991,
88371,
192125,
275889,
303758,
1269623,
1277757,
},
["Akalis Ritual der Vernichtung"] = {
52993,
},
["Duellsieg"] = {
52994,
88372,
},
["Duell!"] = {
52996,
88369,
447171,
},
["Har'koas Zwang"] = {
53004,
},
["Glyphe 'Dornen'"] = {
53008,
},
["Convocation at Zol'Heb: Removef Akali's Stun"] = {
53010,
},
["Glyphe 'Wilde Belastbarkeit'"] = {
53013,
},
["Champion der Anub'ar beschwören"] = {
53014,
53064,
53090,
53826,
},
["Totenbeschwörer der Anub'ar beschwören"] = {
53015,
53066,
53092,
53827,
},
["Gruftbestie der Anub'ar beschwören"] = {
53016,
53065,
53091,
53828,
},
["Griff der Erde"] = {
53019,
56425,
},
["Horn der Fruchtbarkeit"] = {
53020,
},
["Har'koas Herauforderung"] = {
53029,
},
["Kreuzfahrerfallschirm"] = {
53031,
},
["Klauenwirbel"] = {
53032,
53033,
76490,
76491,
80365,
80367,
92796,
97776,
97777,
255211,
},
["Set Health Random"] = {
53034,
147532,
},
["Summon Anub'ar Champion Periodic"] = {
53035,
},
["Summon Anub'ar Necromancer Periodic"] = {
53036,
},
["Summon Anub'ar Crypt Fiend Periodic"] = {
53037,
},
["Didgeridoo des Nachsinnens"] = {
53038,
},
["Fallschirm benutzen"] = {
53039,
75741,
},
["Mixologie"] = {
53042,
},
["Stürmisches Brüllen"] = {
53047,
},
["Geladener Hagel"] = {
53049,
53051,
},
["Kungaloosh"] = {
53056,
53285,
},
["Kristalline Essenz"] = {
53058,
},
["Giftbenetzter Speer"] = {
53059,
54630,
59178,
390245,
413814,
458425,
1283001,
},
["Deckung"] = {
53061,
188058,
263060,
263063,
263275,
263276,
263278,
266213,
267048,
267144,
272144,
272564,
},
["Baum platzieren"] = {
53063,
},
["Wahre Macht des Sturms erschaffen"] = {
53067,
},
["Runenfokus"] = {
53069,
59153,
61579,
61596,
139497,
},
["Befehl des Worgen"] = {
53070,
},
["Worgenblut"] = {
53073,
53087,
53088,
53089,
},
["Stachelbombe"] = {
53074,
53075,
132712,
132715,
258257,
258258,
260148,
260149,
285275,
285276,
285285,
},
["Entzündliche Falle"] = {
53076,
53079,
334558,
334559,
334561,
334563,
},
["Schlingenfalle"] = {
53077,
53078,
383974,
383979,
383986,
384148,
385356,
385359,
391226,
396124,
},
["Verkleidung des Scharlachroten Kreuzzugs"] = {
53081,
53083,
},
["Mini-Tyrael"] = {
53082,
},
["Entzündliche Falle - Rückstoß"] = {
53084,
},
["Tyraels Schwertgriff erschaffen"] = {
53085,
},
["Echtsilberschuss"] = {
53093,
53193,
},
["Infizierter Worgenbiss"] = {
53094,
53174,
},
["Ruf des Worgen"] = {
53095,
},
["Quetz'luns Richturteil"] = {
53096,
},
["Portal: Acherus"] = {
53097,
},
["Portaleffekt: Acherus"] = {
53098,
53099,
},
["Escort Dummy 01"] = {
53100,
},
["Seuchenbluttroll kontrollieren"] = {
53103,
},
["Geißelspotlight"] = {
53104,
},
["Acherus Portal Dummy"] = {
53105,
},
["Champion Reaction Trigger"] = {
53106,
},
["Kapitel III"] = {
53107,
},
["Dusk Dummy"] = {
53108,
},
["Dusk Enter Dummy"] = {
53109,
},
["Gefrorener Todesblitz"] = {
53114,
53115,
55414,
},
["Fluggreifer"] = {
53116,
},
["Ballistenangriff"] = {
53117,
53118,
},
["Cosmetic Flame Dart"] = {
53119,
},
["Teleport: Dalaran - Nordend"] = {
53140,
},
["Portal Effect: Dalaran"] = {
53141,
},
["Portal: Dalaran - Nordend"] = {
53142,
121847,
},
["Cosmetic - Arcane Force Shield Dark State (x2.00)"] = {
53143,
},
["Sprengladung der Venture Co. werfen"] = {
53145,
},
["Ghulsabber geholt"] = {
53146,
},
["Monstrositäteninnereien geholt"] = {
53147,
},
["Seuchenkristall geholt"] = {
53149,
},
["Monstrositäteninnereien holen"] = {
53150,
},
["Ghulsabber holen"] = {
53153,
},
["Seuchenkristall holen"] = {
53158,
},
["Dancing Rune Weapon Visual"] = {
53160,
},
["Kopf des Sturmbetrachters beschwören"] = {
53162,
53171,
},
["Dessawn Retainer"] = {
53163,
},
["Helm des Sturmwächters"] = {
53166,
},
["Auf Rejek reiten"] = {
53170,
},
["Ruf der Frostbrut"] = {
53173,
},
["Türen einweben"] = {
53177,
},
["Seitentür einweben"] = {
53185,
},
["Aggro Sasha"] = {
53206,
},
["Schimärenschuss"] = {
53209,
53353,
80012,
171454,
171457,
204304,
342049,
344120,
344121,
},
["Apokalypse"] = {
53210,
53745,
99232,
183329,
183330,
193826,
193827,
193828,
193845,
202494,
202618,
202690,
214839,
220143,
256479,
275699,
316961,
343755,
343758,
1252004,
},
["Postapokalypse"] = {
53211,
53212,
},
["Vertex Color Pink"] = {
53213,
},
["Attentat"] = {
53214,
60045,
60046,
60047,
64063,
179792,
179796,
325395,
333406,
341586,
341587,
341859,
341861,
411073,
411083,
415616,
415617,
415637,
1222005,
1222007,
1248339,
1249943,
1302558,
},
["Gefrorener Griff"] = {
53218,
53219,
109295,
109296,
109305,
109307,
109317,
109318,
336445,
336469,
},
["Gewaltiger Sturm"] = {
53229,
53250,
},
["Durchschlagende Schüsse"] = {
53234,
},
["Instabile Energie"] = {
53235,
62217,
62451,
62454,
62865,
62922,
116994,
116997,
227529,
227532,
242894,
247644,
247645,
247646,
295579,
295587,
295613,
350455,
365229,
365255,
420275,
423572,
435813,
438583,
438751,
464980,
1243905,
1262535,
1262536,
},
["Plague Sprayer: Huge Explosion"] = {
53236,
},
["Sorgfältiges Zielen"] = {
53238,
63468,
260228,
393952,
},
["Tharon'jas Gabe lösen"] = {
53242,
},
["Unstable Energy Spawner"] = {
53247,
},
["Kräftigung"] = {
53253,
53397,
53398,
71881,
71882,
71883,
71884,
71885,
71886,
71887,
71888,
355139,
1253680,
1305080,
1305081,
1306090,
},
["Check Reset"] = {
53255,
},
["Saronitgranate"] = {
53261,
54466,
},
["Exotenzähmer"] = {
53270,
},
["Ruf des Meisters"] = {
53271,
54216,
62305,
272682,
357148,
387788,
387802,
387803,
1224810,
1241871,
},
["Explosiver Lockvogel"] = {
53273,
54359,
56463,
},
["Kristall des eisigen Griffs"] = {
53279,
},
["Unberechenbarer Sprengauslöser"] = {
53281,
},
["Kristall des schrecklichen Sturms"] = {
53286,
},
["Kristall der instabilen Energie"] = {
53287,
},
["Flug - Oneqwah zur Lichtbresche"] = {
53288,
53289,
},
["Kontaktgifte"] = {
53295,
53296,
},
["Flug - Westfall zur Lichtbresche"] = {
53310,
53311,
},
["Pet Skull Appearance"] = {
53315,
},
["Geisterhafter Schädel"] = {
53316,
},
["Erdrückende Netze"] = {
53322,
59347,
},
["Selbtschafen"] = {
53325,
},
["Wolfsköder werfen"] = {
53326,
},
["Land Flying Machine Credit"] = {
53328,
56794,
},
["Untote peinigen"] = {
53329,
},
["Knochen beleben"] = {
53334,
},
["Stormwind Harbor Flight - Peaceful"] = {
53335,
},
["Knochen animieren"] = {
53336,
78122,
78123,
90768,
90769,
466100,
},
["Rune des schneidenden Eises"] = {
53343,
332944,
},
["Rune des gefallenen Kreuzfahrers"] = {
53344,
},
["Pfeilangriff"] = {
53345,
53348,
53349,
},
["Frenzyheart Kill Indicator"] = {
53346,
},
["Frenzyheart Kill Credit"] = {
53347,
},
["Kühlender Nebel"] = {
53350,
},
["Tödlicher Schuss"] = {
53351,
79525,
79526,
173642,
184647,
221113,
221114,
317004,
319274,
320976,
348726,
435162,
435163,
1232550,
},
["Stärke der Wildherzen"] = {
53355,
53357,
},
["Etymidian Exit Dummy"] = {
53364,
},
["Unheilige Stärke"] = {
53365,
},
["Macht der Großen"] = {
53371,
53372,
},
["Donnerbräus Starkbier"] = {
53373,
},
["Geweihter Zorn"] = {
53376,
171648,
317866,
326731,
},
["Göttlicher Sturm"] = {
53385,
58127,
66006,
79970,
107107,
111338,
135404,
150674,
162641,
163888,
165744,
167993,
173087,
174333,
183897,
184043,
184857,
210369,
213843,
221720,
224239,
228256,
242701,
267345,
283588,
315943,
357849,
423593,
444705,
1235205,
1246765,
1250819,
1270856,
1272310,
1272311,
1272317,
1272332,
1272333,
1272334,
},
["GPS (Großdrachen-Positionierungs-System)"] = {
53389,
},
["Geheime Stärke der Wildherzen mixen"] = {
53392,
},
["Forceitem Thunderbrew's Hard Ale"] = {
53396,
},
["Säurewolke"] = {
53400,
59419,
86071,
244742,
321225,
321227,
462283,
},
["Flug - Zim'Torga zur Lichtbresche"] = {
53402,
53404,
},
["Chapter IV (Epilogue)"] = {
53405,
},
["Netz ergreifen"] = {
53406,
56640,
57731,
59106,
59420,
59421,
202462,
},
["Anchor Here New"] = {
53415,
},
["Polierten Kristall energetisieren"] = {
53416,
},
["Zu den Steinernen Hallen teleportieren"] = {
53422,
53423,
},
["Bärenpelz werfen"] = {
53425,
},
["Runenschmieden"] = {
53428,
53431,
53441,
347158,
},
["Bärenfalle"] = {
53432,
61385,
191031,
191033,
199333,
199337,
199340,
199341,
199343,
203493,
203494,
216143,
220075,
282843,
282845,
},
["Teleport: HdZ Stratholme, Phase 4"] = {
53435,
53436,
},
["Rückenbrecher"] = {
53437,
199541,
},
["Schrecken anstacheln"] = {
53438,
},
["Arkanitreißer"] = {
53440,
57361,
},
["WotLK Prologue Frozen Shade Visual"] = {
53444,
},
["WotLK Prologue Frozen Shade, Summon"] = {
53447,
},
["WotLK Prologue Frozen Shade, Face Player"] = {
53449,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["WotLK Prologue Frozen Shade Speech"] = {
53460,
},
["Mitternachtstinte"] = {
53462,
},
["Fleisch regenerieren"] = {
53463,
},
["Split Teleport (Alliance) (Boat 1)"] = {
53464,
},
["Split Teleport (Alliance) (Boat 2)"] = {
53465,
},
["Kessel umrühren"] = {
53466,
54510,
},
["Egelschwarm"] = {
53467,
53468,
59430,
59431,
66118,
66125,
66240,
276669,
276671,
450632,
450634,
450636,
450637,
},
["Set Oracle Faction Friendly"] = {
53475,
},
["Brüllen der Aufopferung"] = {
53480,
67481,
278454,
},
["Blut des Rhinozeros"] = {
53482,
280069,
},
["Set Wolvar Faction Honored"] = {
53487,
},
["Stur wie ein Ochse"] = {
53490,
63896,
200401,
},
["Forcecast Set Wolvar Honored"] = {
53492,
},
["Hervorschießende Flammen"] = {
53496,
},
["In die Ecke gedrängt"] = {
53497,
161128,
},
["Auftauchen"] = {
53500,
54850,
56508,
65982,
66947,
66949,
75410,
75764,
76485,
81948,
82185,
93319,
120458,
120475,
134451,
157782,
157825,
157826,
158789,
166712,
183438,
196939,
214028,
227366,
249364,
253997,
257301,
259565,
259812,
264053,
265322,
276688,
316310,
317529,
337265,
337580,
354607,
359996,
367238,
370421,
400141,
409109,
412219,
414870,
426967,
427765,
431366,
432920,
442532,
445720,
448025,
454219,
454897,
457690,
457692,
457694,
463895,
463904,
463918,
466859,
1216960,
1219377,
1219378,
1232783,
1242600,
1284557,
1284582,
1290810,
1299756,
1300646,
1306084,
},
["Flackernde Flammen"] = {
53504,
},
["Ashbringer VO"] = {
53510,
},
["Frozen Shade, Climax Spawn"] = {
53513,
},
["WotLK - Summon Frozen Shade, Climax"] = {
53518,
},
["Aaskäfer"] = {
53520,
53521,
431734,
461134,
},
["Eisige Knochen beschwören"] = {
53525,
},
["Ice Spike Spawn"] = {
53539,
},
["Flamme des Glaubens"] = {
53563,
53652,
88852,
177168,
177174,
214926,
295724,
295725,
1279302,
},
["Zehrende Kälte"] = {
53570,
61058,
79092,
},
["Lichtinfusion"] = {
53576,
54149,
234281,
235213,
235214,
240218,
241315,
242621,
250389,
251479,
253093,
253098,
253099,
356717,
458213,
1230304,
1258661,
1266837,
},
["Hammer der Rechtschaffenen"] = {
53595,
54423,
66867,
66903,
66904,
66905,
88263,
150627,
150628,
171922,
177896,
221647,
249690,
249691,
317854,
339091,
},
["Ungeziefer der Anub'ar beschwören"] = {
53599,
},
["Schild der Rechtschaffenen"] = {
53600,
132403,
264112,
290491,
415091,
420094,
1230795,
1251859,
1270616,
1270617,
},
["Hervorschießen"] = {
53602,
59349,
},
["Degeneration"] = {
53605,
107558,
},
["Das Licht der Morgendämmerung"] = {
53606,
53644,
53645,
53658,
},
["Auftragsmörder der Anub'ar beschwören"] = {
53609,
53610,
},
["Anub'ar Assasssin Visual Passive"] = {
53611,
},
["Summon Anub'ar Guardian Trigger"] = {
53613,
},
["Wächter der Anub'ar beschwören"] = {
53614,
},
["Giftmischer der Anub'ar beschwören"] = {
53615,
},
["Scourge Aggro Aura"] = {
53623,
53624,
},
["Hero Aggro Aura"] = {
53627,
53628,
},
["Unheilige Verseuchung"] = {
53640,
53641,
115989,
115994,
460448,
},
["Die Macht von Mograine"] = {
53642,
58361,
},
["Feuersaat"] = {
53649,
99026,
},
["Glaubensflamme"] = {
53651,
177173,
465402,
},
["Alexandros Mograine Spawn"] = {
53667,
},
["Poisoned Fangs Proc"] = {
53668,
53703,
},
["Vergiftete Fänge"] = {
53669,
53704,
},
["Seelenschmaus"] = {
53677,
53685,
71203,
197083,
205310,
205311,
255136,
346157,
},
["Schutz des Kräutersammlers"] = {
53678,
},
["Mograines Ansturm"] = {
53679,
53683,
},
["Zurechtweisung"] = {
53680,
96231,
134008,
173085,
250288,
277600,
283616,
420090,
451441,
},
["Garoks Kriegsgesang"] = {
53681,
},
["Grüner Tundragürtel"] = {
53686,
},
["Grüne Tundrakappe"] = {
53687,
},
["Grüne Tundrastiefel"] = {
53688,
},
["Grüne Tundraarmschienen"] = {
53689,
},
["Grüne Tundraschulterpolster"] = {
53690,
},
["Vic Dummy"] = {
53697,
},
["Heftige Winde"] = {
53699,
53700,
210934,
210942,
210975,
210976,
210977,
210978,
221800,
221802,
251069,
268664,
},
["Wiedergeburt des Aschenbringers"] = {
53702,
},
["Tirions Ansturm"] = {
53705,
53706,
},
["On Patrol Heartbeat Script"] = {
53707,
},
["Schatten beschwören"] = {
53708,
67005,
},
["Clear DAILY Patrol SUBQuests 00"] = {
53712,
},
["Clear DAILY Patrol SUBQuests 01"] = {
53713,
},
["Check Players"] = {
53714,
},
["Clear DAILY Patrol SUBQuests 02"] = {
53715,
},
["Clear DAILY Patrol SUBQuests 03"] = {
53716,
},
["Corpse Explosion Knockback"] = {
53730,
},
["Zornelixier"] = {
53746,
53841,
},
["Elixier der Vielseitigkeit"] = {
53747,
53847,
},
["Mächtige Stärke"] = {
53748,
74254,
},
["Elixier des Gurus"] = {
53749,
53848,
},
["Trank des wahnsinnigen Alchemisten"] = {
53750,
53895,
},
["Elixier der mächtigen Seelenstärke"] = {
53751,
53898,
},
["Geringes Fläschchen der Zähigkeit"] = {
53752,
53899,
},
["Alptraumhafter Schlummer"] = {
53753,
},
["Fläschchen des Frostwyrms"] = {
53755,
53901,
},
["Benommenheitsimmunität"] = {
53757,
},
["Fläschchen des Steinbluts"] = {
53758,
53902,
},
["Fläschchen der endlosen Wut"] = {
53760,
53903,
},
["Unzerstörbar"] = {
53762,
},
["Schattenportal öffnen"] = {
53765,
200603,
},
["Scourge Haunt Visual"] = {
53770,
},
["Transmutieren: Äonenleben zu Äonenschatten"] = {
53771,
},
["Scourge Haunt Visual, Face Player and give GUID"] = {
53772,
},
["Transmutieren: Äonenleben zu Äonenfeuer"] = {
53773,
},
["Transmutieren: Äonenfeuer zu Äonenwasser"] = {
53774,
},
["Transmutieren: Äonenfeuer zu Äonenleben"] = {
53775,
},
["Transmutieren: Äonenluft zu Äonenwasser"] = {
53776,
},
["Transmutieren: Äonenluft zu Äonenerde"] = {
53777,
},
["Transmutieren: Äonenschatten zu Äonenerde"] = {
53779,
},
["Transmutieren: Äonenschatten zu Äonenleben"] = {
53780,
},
["Transmutieren: Äonenerde zu Äonenluft"] = {
53781,
},
["Transmutieren: Äonenerde zu Äonenschatten"] = {
53782,
},
["Transmutieren: Äonenwasser zu Äonenluft"] = {
53783,
},
["Transmutieren: Äonenwasser zu Äonenfeuer"] = {
53784,
},
["Force player to Summon Scourge Haunt"] = {
53786,
},
["Trankübelkeit"] = {
53787,
96329,
},
["Drake Flag Visual"] = {
53797,
},
["Pygmäenöl"] = {
53805,
53806,
53808,
53812,
},
["Injured Oracle Quest Ready"] = {
53807,
},
["Bezauberten Halsreif schließen"] = {
53810,
},
["Forcecast Summon Shaman"] = {
53815,
},
["Lehren: Schwarzes Tor"] = {
53821,
58351,
317557,
},
["Flip to Light's Hope"] = {
53823,
},
["Trigger Response"] = {
53829,
},
["Klobiger Scharlachrubin"] = {
53830,
},
["Klobiger Blutstein"] = {
53831,
},
["Feingeschliffener Blutstein"] = {
53832,
},
["Runenverzierter Heiltrank"] = {
53836,
},
["Runenverzierter Manatrank"] = {
53837,
},
["Wiederauflebender Heiltrank"] = {
53838,
},
["Eisiger Manatrank"] = {
53839,
},
["Elixier der mächtigen Beweglichkeit"] = {
53840,
},
["Fragiler Sonnenkristall"] = {
53843,
},
["Scheinender Blutstein"] = {
53844,
},
["Glatter Sonnenkristall"] = {
53845,
},
["Glänzender Blutstein"] = {
53852,
},
["Massiver Chalzedon"] = {
53854,
},
["Spiegelnder Sonnenkristall"] = {
53856,
},
["Mystischer Sonnenkristall"] = {
53857,
},
["Stattlicher Schattenkristall"] = {
53859,
},
["Veränderlicher Schattenkristall"] = {
53860,
},
["Glitzernder Schattenkristall"] = {
53861,
},
["Geheimnisvoller Schattenkristall"] = {
53865,
},
["Schattenkristall des Verteidigers"] = {
53869,
},
["Gezackter Nephrit"] = {
53870,
},
["Schattenkristall des Wächters"] = {
53871,
},
["Gravierter Riesencitrin"] = {
53872,
},
["Geätzter Schattenkristall"] = {
53873,
},
["Riesencitrin des Champions"] = {
53874,
},
["Prunkvoller Riesencitrin"] = {
53875,
},
["Wilder Riesencitrin"] = {
53876,
},
["Tödlicher Riesencitrin"] = {
53877,
},
["Transparenter Riesencitrin"] = {
53879,
},
["Gewandter Riesencitrin"] = {
53880,
},
["Machtvoller Riesencitrin"] = {
53882,
},
["Verschleierter Schattenkristall"] = {
53883,
},
["Eigenwilliger Riesencitrin"] = {
53884,
},
["Tollkühner Riesencitrin"] = {
53885,
},
["Bruchfester Riesencitrin"] = {
53891,
},
["Akkurater Schattenkristall"] = {
53892,
},
["Resoluter Riesencitrin"] = {
53893,
},
["Zeitloser Schattenkristall"] = {
53894,
},
["Trank der Alpträume"] = {
53900,
},
["Kraftvoller Verjüngungstrank"] = {
53904,
},
["Unzerstörbarer Trank"] = {
53905,
},
["Geschickter Nephrit"] = {
53917,
},
["Majestätischer Nephrit"] = {
53918,
},
["Beständiger Nephrit"] = {
53919,
},
["Kraftvoller Nephrit"] = {
53920,
},
["Geläuterter Schattenkristall"] = {
53921,
},
["Nebliger Nephrit"] = {
53922,
},
["Blitzender Nephrit"] = {
53923,
},
["Trüber Nephrit"] = {
53924,
},
["Geladener Nephrit"] = {
53925,
},
["Strahlender Nephrit"] = {
53932,
},
["Zerschmetterter Nephrit"] = {
53933,
},
["Gediegener Chalzedon"] = {
53934,
},
["Mächtiger Arkanschutztrank"] = {
53936,
},
["Mächtiger Frostschutztrank"] = {
53937,
},
["Mächtiger Schattenschutztrank"] = {
53938,
},
["Mächtiger Feuerschutztrank"] = {
53939,
},
["Funkelnder Chalzedon"] = {
53941,
},
["Mächtiger Naturschutztrank"] = {
53942,
},
["Stürmischer Chalzedon"] = {
53943,
},
["Feingeschliffener Scharlachrubin"] = {
53945,
},
["Glänzender Scharlachrubin"] = {
53946,
},
["Fragiler Herbstglimmer"] = {
53948,
},
["Scheinender Scharlachrubin"] = {
53949,
},
["Präziser Scharlachrubin"] = {
53951,
},
["Gediegener Himmelssaphir"] = {
53952,
},
["Funkelnder Himmelssaphir"] = {
53954,
},
["Stürmischer Himmelssaphir"] = {
53955,
},
["Glatter Herbstglimmer"] = {
53957,
},
["Massiver Himmelssaphir"] = {
53958,
},
["Mystischer Herbstglimmer"] = {
53960,
},
["Spiegelnder Herbstglimmer"] = {
53961,
},
["Stattlicher Zwielichtopal"] = {
53962,
},
["Veränderlicher Zwielichtopal"] = {
53963,
},
["Zeitloser Zwielichtopal"] = {
53965,
},
["Geläuterter Zwielichtopal"] = {
53966,
},
["Geheimnisvoller Zwielichtopal"] = {
53968,
},
["Zwielichtopal des Verteidigers"] = {
53972,
},
["Zwielichtopal des Wächters"] = {
53974,
},
["Gravierter Monarchentopas"] = {
53975,
},
["Geätzter Zwielichtopal"] = {
53976,
},
["Monarchentopas des Champions"] = {
53977,
},
["Prunkvoller Monarchentopas"] = {
53978,
},
["Tödlicher Monarchentopas"] = {
53979,
53988,
},
["Glitzernder Zwielichtopal"] = {
53980,
},
["Transparenter Monarchentopas"] = {
53981,
},
["Machtvoller Monarchentopas"] = {
53984,
},
["Verschleierter Zwielichtopal"] = {
53985,
},
["Eigenwilliger Monarchentopas"] = {
53986,
},
["Tollkühner Monarchentopas"] = {
53987,
},
["Gewandter Monarchentopas"] = {
53991,
},
["Bruchfester Monarchentopas"] = {
53993,
},
["Akkurater Zwielichtopal"] = {
53994,
},
["Gezackter Waldsmaragd"] = {
53996,
},
["Geschickter Waldsmaragd"] = {
53997,
},
["Majestätischer Waldsmaragd"] = {
53998,
},
["Beständiger Waldsmaragd"] = {
54000,
},
["Kraftvoller Waldsmaragd"] = {
54001,
},
["Nebliger Waldsmaragd"] = {
54003,
},
["Trüber Waldsmaragd"] = {
54005,
},
["Blitzender Waldsmaragd"] = {
54009,
},
["Geladener Waldsmaragd"] = {
54011,
},
["Strahlender Waldsmaragd"] = {
54012,
},
["Zerschmetterter Waldsmaragd"] = {
54014,
},
["Set Oracle Faction Honored"] = {
54015,
},
["Forcecast Set Oracle Honored"] = {
54016,
},
["Präziser Blutstein"] = {
54017,
},
["Wilder Monarchentopas"] = {
54019,
},
["Transmutieren: Äonenmacht"] = {
54020,
},
["Resoluter Monarchentopas"] = {
54023,
},
["Geladener Wirbel"] = {
54025,
61581,
61583,
61584,
289980,
289981,
289983,
289988,
289989,
},
["Ebon Hold Spirit Healer Res"] = {
54027,
},
["Eindringling!"] = {
54028,
54029,
63986,
63987,
63990,
63991,
225512,
225574,
302835,
336498,
},
["Unsummon Scourge Haunt"] = {
54035,
},
["Verfluchtes Andenken werfen"] = {
54039,
},
["[PH] Dalaran Lamp Lighter"] = {
54040,
},
["Remove Haunted Memento"] = {
54041,
},
["Lampe erleuchten"] = {
54047,
60535,
},
["Schattenbiss"] = {
54049,
138750,
169883,
230237,
230238,
270599,
278732,
285239,
287974,
313929,
360861,
360874,
1217881,
1231356,
1231366,
1293101,
1296896,
},
["Locate Mistwhisper Quest Complete"] = {
54056,
},
["Locate Mosswalker Quest Complete"] = {
54057,
},
["You're a ...! (Effects4)"] = {
54059,
},
["Test - Get Attack Power"] = {
54060,
},
["Symbol des Monsterjägers"] = {
54063,
},
["Forcecast Remove Retainer Items"] = {
54068,
},
["Monster Slayer's Symbol Return"] = {
54070,
},
["Dolch des Monsterjägers"] = {
54071,
},
["Knockback Ball Passive"] = {
54072,
54075,
54077,
54078,
54079,
54080,
},
["Taxi to Stars' Rest Validate"] = {
54076,
},
["Heiliges Wasser des Monsterjägers"] = {
54086,
},
["Seuchenkristall werfen"] = {
54087,
},
["Verkleidung fallenlassen"] = {
54089,
},
["Monsterjägerausrüstung"] = {
54092,
},
["Mit einem Azurwelpling anfreunden"] = {
54101,
},
["Astrale Kugel beschwören"] = {
54102,
54137,
54138,
61337,
61338,
61339,
},
["Dalaran Alliance Guard Teleport Call"] = {
54108,
},
["Summon Target Visual"] = {
54111,
},
["Get the Key: Vaelen's Chains - Left Hand"] = {
54112,
},
["Herz des Phönix"] = {
54114,
55709,
},
["Seuchenkristallexplosion"] = {
54115,
},
["Mana niedrig"] = {
54116,
},
["Dalaran Alliance Guard Teleport Trap"] = {
54126,
},
["Dalaran Horde Guard Teleport Call"] = {
54128,
},
["Dalaran Horde Guard Teleport Trap"] = {
54129,
},
["Image of Arthas Visual Effect"] = {
54134,
},
["Machtvoller Stoß"] = {
54135,
},
["Seuchenblutinfusion"] = {
54136,
},
["Power Ball Visual"] = {
54139,
54141,
},
["Svala Transforming"] = {
54140,
54205,
},
["Arthas Transforming Svala"] = {
54142,
},
["Westfall Brigade Scout Size"] = {
54144,
},
["You're a ...! (Effects5)"] = {
54145,
},
["You're a ...! (Effects6)"] = {
54147,
},
["Kerl schlagen"] = {
54156,
54157,
},
["You're a ...! (Effects7)"] = {
54162,
},
["Heiligtum des Schöpfers"] = {
54166,
},
["Drag Mine Cart Check"] = {
54173,
},
["Anstacheln"] = {
54174,
54175,
186885,
209859,
250829,
},
["Zepiks Eifer"] = {
54176,
54177,
},
["Goregeks Belastbarkeit"] = {
54178,
54179,
},
["An End to the Suffering: Quest Completion Script"] = {
54182,
},
["An End to the Suffering: Quest Complete"] = {
54183,
},
["Schlitzende Klauen"] = {
54185,
91064,
131133,
431640,
454922,
},
["Aufziehraketenbot"] = {
54187,
},
["Lifeblood Dummy"] = {
54190,
},
["Lebensblutentzug"] = {
54191,
},
["Erdfuror"] = {
54193,
},
["Erdrache"] = {
54195,
},
["Kaltwetterflug"] = {
54197,
54198,
227026,
},
["Alptraumverletzlichkeit"] = {
54199,
},
["Arkanbeschusssalve"] = {
54202,
59483,
452438,
},
["Power Ball Damage Trigger"] = {
54207,
59476,
},
["Portalkristall werfen"] = {
54209,
},
["Fläschchen des reinen Mojo"] = {
54212,
54213,
},
["Im Angesicht des Lichkönigs"] = {
54215,
},
["Elixier der mächtigen Stärke"] = {
54218,
},
["Elixier des Schutzes"] = {
54220,
},
["Geschwindigkeitstrank"] = {
54221,
},
["Trank der wilden Magie"] = {
54222,
},
["Alchemistische Entdeckung"] = {
54225,
},
["Wasserschlag"] = {
54237,
59520,
77571,
148111,
172186,
195378,
241509,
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
["Duel Aura Check 01"] = {
54238,
},
["Eistatzen"] = {
54240,
60915,
},
["Genug"] = {
54245,
},
["Drakurus Tod"] = {
54248,
},
["Lavabrand"] = {
54249,
54251,
59470,
59594,
175294,
},
["Drakurus Schädel"] = {
54250,
},
["Spawn Drakuru's Skull"] = {
54253,
},
["Wasserkugel"] = {
54258,
54260,
54264,
54265,
54266,
54267,
54268,
118034,
171102,
171106,
225183,
228975,
228977,
},
["Verspritzen"] = {
54259,
297975,
297976,
297985,
297986,
298238,
298240,
298958,
},
["Argent Tome Book Spawn"] = {
54270,
},
["Death Grip Cooldown Reduction"] = {
54271,
},
["Increase Spell Dam Undead 100"] = {
54288,
},
["Undead Slayer 170"] = {
54289,
},
["Netz schleudern"] = {
54290,
59362,
77682,
86834,
248552,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Argentumritter beschwören (Allianz)"] = {
54296,
},
["WotLK Prologue Dual-plagued Brain, Summon"] = {
54298,
},
["WotLK Prologue Dual-plagued Brain Speech"] = {
54299,
},
["Kriegsbärenmatriarchin beschwören"] = {
54301,
56345,
},
["Argent Knight Despawn Control Aura"] = {
54302,
},
["Force Player Stance"] = {
54304,
},
["Schwelende Blätter"] = {
54305,
},
["Schützende Blase"] = {
54306,
},
["Argentumritter beschwören (Horde)"] = {
54307,
},
["Argentumritter beschwören"] = {
54308,
},
["Mal der Dunkelheit"] = {
54309,
54310,
59352,
59353,
},
["Gruftskarabäenschwarm"] = {
54313,
54317,
},
["Cosmetic Chains"] = {
54319,
54321,
54324,
54327,
54328,
54549,
65612,
68341,
71211,
73964,
75843,
75844,
76489,
77531,
88964,
103875,
103876,
103877,
111350,
141553,
141693,
141694,
141712,
147363,
214055,
214056,
230352,
303684,
372544,
372546,
},
["Unarmed Attack Visual"] = {
54325,
},
["Banner der Argentumdämmerung"] = {
54329,
54471,
190349,
},
["Ride TEST Skater"] = {
54335,
},
["Zuramat Add"] = {
54341,
54351,
},
["Zuramat Add 2"] = {
54342,
54358,
59747,
},
["Leerenverschoben"] = {
54343,
},
["Cosmetic 1h Attack"] = {
54350,
},
["Schießeisen S-Klasse"] = {
54353,
},
["Fernzünder"] = {
54360,
157267,
1296191,
},
["Leerenverschiebung"] = {
54361,
59743,
108968,
118594,
134977,
155524,
157036,
157037,
201382,
207714,
207716,
208438,
278998,
302884,
309492,
309493,
316662,
},
["Leerwachposten beschwören"] = {
54369,
},
["Sybil Force Reaction"] = {
54376,
},
["Grizzly Hills - Pit Fighting Spectator - Say"] = {
54377,
},
["Platzen"] = {
54379,
105219,
240443,
243237,
309703,
324210,
374569,
378055,
378057,
},
["Bogenschützengeschoss"] = {
54383,
},
["Mediumschuss"] = {
54384,
},
["Darmuks Wachsamkeit"] = {
54386,
},
["Level 1 Optic Link"] = {
54393,
},
["Level 2 Optic Link"] = {
54394,
},
["Level 3 Optic Link"] = {
54395,
},
["Optische Verbindung"] = {
54396,
84298,
},
["Tyraeltanz"] = {
54398,
},
["Wasserwall"] = {
54400,
301109,
301802,
396743,
},
["Landminenrückstoß"] = {
54402,
69725,
},
["Geißelstein"] = {
54403,
},
["Übungspfeil"] = {
54405,
},
["Archery Dummy"] = {
54407,
},
["From Their Corpses, Rise!: Summon Corrupted Scarlet Onslaught"] = {
54415,
},
["Strahl des Schmerzes"] = {
54416,
54438,
59523,
59525,
},
["Strahl des Leidens"] = {
54417,
54442,
59524,
},
["Argent Tome Bunny Spawn"] = {
54418,
},
["Argentumweisheit"] = {
54419,
},
["Greifen übergeben"] = {
54420,
},
["Blitzwirbel"] = {
54429,
61915,
61916,
63482,
63483,
461081,
461085,
},
["Sturmgeschmiedeter Strahl"] = {
54430,
},
["Sparksocket AA: Aggro Check"] = {
54432,
},
["Feindlicher Luftraum"] = {
54433,
},
["Sparksocket AA: Periodic Aura"] = {
54434,
},
["Random Circumference Point Feather Brown"] = {
54455,
},
["Random Circumference Point Feather Red"] = {
54456,
},
["Random Circumference Point Feather Blue"] = {
54457,
},
["Brunnhildarverkleidung"] = {
54461,
},
["Strahl des Konstrukteurs"] = {
54464,
},
["Springender Gesichtszermalmer"] = {
54468,
},
["Blut von Sseratus"] = {
54482,
},
["Lebenskraft von Sseratus"] = {
54483,
},
["Schlange der Drakkari beschwören"] = {
54484,
},
["Sprungangriff"] = {
54487,
56113,
61227,
64953,
84815,
154015,
154188,
164889,
172603,
172604,
172616,
1227547,
1255192,
},
["Argentumglorie"] = {
54492,
},
["Seuchenspray beschwören"] = {
54496,
},
["Geringe Rüstung"] = {
54497,
},
["Quest Invisibility 1"] = {
54500,
57744,
65050,
84346,
84762,
171514,
},
["See Quest Invisibility 1"] = {
54502,
57745,
65051,
},
["Quest Invisibility 2"] = {
54503,
65052,
},
["See Quest Invisibility 2"] = {
54504,
65053,
},
["Seuchenschild"] = {
54512,
},
["Protodrachenreittier beschwören"] = {
54513,
},
["Frostspitze"] = {
54514,
54515,
418940,
},
["Loken sitzt"] = {
54519,
},
["Umhüllung der Dunkelheit"] = {
54524,
54525,
59745,
59746,
220110,
220111,
220112,
220113,
275007,
330466,
330467,
339128,
},
["Qual"] = {
54526,
99253,
99254,
99255,
99256,
99258,
136885,
139550,
142934,
142942,
142983,
169900,
187553,
202443,
202446,
233103,
233104,
234406,
235020,
236548,
241858,
249155,
249156,
263037,
267427,
267430,
272890,
280943,
297912,
305907,
305912,
305916,
306197,
306208,
311332,
311368,
311369,
311383,
314026,
314075,
321048,
325121,
329305,
334282,
344908,
344911,
349873,
349893,
349974,
349976,
349977,
350071,
350072,
350073,
350217,
351194,
351580,
351581,
351582,
351583,
352158,
352209,
352631,
352655,
353023,
353087,
353800,
354488,
355909,
356571,
356573,
356576,
356599,
356605,
356695,
358435,
358452,
358524,
362401,
362415,
363710,
363724,
365182,
365183,
365184,
365185,
365436,
370071,
1245521,
1245522,
1245570,
1245574,
1245576,
1265650,
},
["Korrosiver Speichel"] = {
54527,
84297,
174628,
238666,
462231,
462232,
462233,
1240565,
1240566,
1240567,
1291405,
1291478,
1293292,
1293295,
1293979,
1294089,
1295097,
1295193,
},
["Verbesserte Landmine"] = {
54536,
},
["Landminennähewarnung"] = {
54538,
},
["Truhe des Scharlachroten Ansturms öffnen"] = {
54544,
},
["Sturmgeschmiedeten Räuber beschwören"] = {
54547,
},
["Vrykulbogenschuss"] = {
54548,
},
["Dreieckiger Kobaltschild"] = {
54550,
},
["Getemperter Saronitgürtel"] = {
54551,
},
["Getemperte Saronitstiefel"] = {
54552,
},
["Getemperte Saronitbrustplatte"] = {
54553,
},
["Getemperte Saronitbeinplatten"] = {
54554,
},
["Getemperter Saronithelm"] = {
54555,
},
["Getemperte Saronitschultern"] = {
54556,
},
["Saronitverteidiger"] = {
54557,
},
["Vrykul Bowshot Periodic Trigger"] = {
54558,
},
["Self-Immolation and Knockdown (Short)"] = {
54561,
},
["Whammy"] = {
54565,
},
["Flug zur Todesbresche"] = {
54567,
54568,
},
["Stance Check"] = {
54569,
54570,
54571,
},
["Minischwing beschwören lehren"] = {
54573,
},
["Flug zur Schwarzen Festung"] = {
54574,
54575,
},
["Forceitem U.D.E.D."] = {
54576,
},
["I.D.S.V. werfen"] = {
54577,
},
["Death Coil Cosmetic"] = {
54578,
},
["Gerinnen"] = {
54580,
446255,
},
["Mammoth Explosion Spell Spawner"] = {
54581,
},
["Plasma"] = {
54582,
54583,
},
["Instabiler Sprengstoff"] = {
54584,
425997,
425998,
425999,
},
["Runeforging Credit"] = {
54586,
},
["Lurker Spawn Trigger"] = {
54587,
},
["Wirbelnde Winde"] = {
54589,
77316,
77321,
77333,
83500,
88314,
128462,
132668,
139166,
139167,
139172,
158087,
160948,
165513,
167203,
201117,
201118,
296389,
328576,
359592,
391380,
414574,
},
["Schlangenstoß"] = {
54593,
54594,
106823,
128409,
270872,
398253,
1306761,
1306763,
},
["Formcheck"] = {
54595,
54596,
54597,
54598,
54599,
54600,
},
["Angeketteter Arbeiter"] = {
54602,
54610,
54612,
54613,
},
["Beweglichkeit der Schlange"] = {
54603,
},
["Hirnblitz: Teleport nach Gadgetzan"] = {
54605,
},
["Quetz'luns anhaltende Präsenz"] = {
54606,
},
["Jubling beschwören lehren"] = {
54611,
},
["Dampfgetriebener Auktionator"] = {
54614,
},
["WotLK - Pick up Victim"] = {
54618,
},
["Grimmlingflitzer beschwören lehren"] = {
54619,
},
["Teleport Crystal: Teleport to Dalaran AICast Script"] = {
54620,
},
["Schleudersitz"] = {
54621,
133037,
169031,
},
["WotLK - Get Picked Up"] = {
54622,
},
["Quest - Mammoth Explosion Summon Object"] = {
54623,
54627,
54628,
},
["WotLK - Pick Me Up!"] = {
54624,
},
["Mammutfleisch beschwören"] = {
54625,
},
["Worgwelpen beschwören lehren"] = {
54631,
},
["Klauen aus Eis"] = {
54632,
198364,
198365,
},
["Glimmerbetzjungtier beschwören lehren"] = {
54634,
},
["Phasenverschiebung: Angriff auf Garm"] = {
54635,
},
["Vrykul Random Shot"] = {
54645,
},
["WotLK - Frost Wyrm - Find Victim"] = {
54656,
},
["Unkörperlich"] = {
54657,
158943,
167012,
206566,
398205,
408801,
410500,
410501,
410503,
410705,
410708,
410709,
412127,
464370,
464749,
1219457,
1240080,
1259073,
1260502,
1302132,
},
["WotLK - Frost Wyrm - Drop Victim"] = {
54660,
},
["Crushing Victim"] = {
54662,
},
["Vrykul Bowshot Missed"] = {
54664,
},
["Pioniersprengladung"] = {
54666,
73457,
82867,
271437,
},
["Pionier... SPRENGLADUNG"] = {
54667,
},
["Seelengefängnis öffnen"] = {
54669,
341819,
},
["Transporter Spawn"] = {
54674,
},
["Präriehuhn beschwören lehren"] = {
54677,
},
["Brutale Kraft"] = {
54678,
1261046,
1261148,
},
["WotLK - Frost Wyrm - Get Dropped"] = {
54679,
},
["Monströser Biss"] = {
54680,
125096,
269349,
},
["Entflammt"] = {
54683,
163130,
188208,
279489,
279491,
279494,
279501,
279925,
375554,
386682,
1301418,
},
["Raketenaufprall"] = {
54685,
},
["WotLK - Frost Wyrm - Frost Blast"] = {
54686,
},
["Kalte Füße"] = {
54687,
91978,
91979,
385701,
385706,
1268671,
1268673,
},
["Wolpertinger beschwören lehren"] = {
54688,
},
["Froststurmatem"] = {
54689,
92380,
95725,
},
["Cosmetic - Immolation (Whole Body) 6 Sec"] = {
54690,
},
["WotLK - Frost Wyrm - Frost Blast Timer"] = {
54691,
},
["Vrykul Bowshot Missed Visual"] = {
54692,
},
["Garm Attacker Kill Credit"] = {
54693,
},
["Dummy Effect"] = {
54694,
139965,
},
["Item - Death Knight's Anguish Base"] = {
54695,
},
["Sickernde Blutung"] = {
54697,
388963,
},
["WotLK - Frost Wyrm - Shoot Wurm"] = {
54698,
},
["Zum Herzen von Acherus teleportieren"] = {
54699,
54700,
54742,
54744,
},
["WotLK - Frost Wyrm - Shoot Wurm Timer"] = {
54702,
},
["Mechanische Einheiten aufspüren"] = {
54705,
229533,
},
["Sonic Awareness (DND)"] = {
54707,
},
["MOLL-E"] = {
54710,
56472,
},
["Schrottboter"] = {
54711,
},
["Kobaltbombe"] = {
54712,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc"] = {
54713,
},
["Tödliche Stöße"] = {
54715,
54716,
59454,
59455,
60341,
418058,
418059,
418060,
418061,
},
["Snow Storm State"] = {
54717,
},
["WotLK - Frost Wyrm - Shoot Wurm Anim"] = {
54720,
},
["Zur Halle des Befehls teleportieren"] = {
54724,
54725,
54745,
54746,
},
["Geflügelter Greif der Schwarzen Klinge"] = {
54726,
54727,
54729,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters"] = {
54728,
},
["EMP-Generator"] = {
54736,
},
["Trigger Dust Cloud Impact"] = {
54737,
},
["Lichter Stern"] = {
54738,
54739,
},
["Dust Cloud Impact (Bigger)"] = {
54740,
},
["Glyphe 'Nachwachsen'"] = {
54743,
},
["Elektromagnetische Entladung"] = {
54751,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters Timer"] = {
54752,
},
["Weißer Eisbär"] = {
54753,
},
["Glyphe 'Zorn'"] = {
54756,
},
["Pyrorakete"] = {
54757,
},
["Eiszahn beschwören"] = {
54768,
150161,
},
["Knochensäge"] = {
54770,
54771,
163607,
163608,
233441,
233444,
234550,
248741,
335009,
345105,
345172,
345175,
},
["Electromagnetic Pulse (DND)"] = {
54773,
},
["Fahrzeug verlassen"] = {
54775,
110911,
112953,
169643,
213544,
218832,
219926,
219951,
219952,
250663,
252132,
252301,
253317,
254375,
264313,
266208,
267445,
270238,
270369,
301149,
302598,
305390,
319374,
325934,
332640,
338564,
344248,
369953,
370399,
372199,
1213659,
},
["Seuchenspritzer"] = {
54780,
56538,
313176,
1258469,
1258470,
1259116,
1259155,
1282147,
},
["Force Reaction Frost Vrykul"] = {
54784,
},
["Icefang Begin Pathing"] = {
54788,
},
["Bombengürtel"] = {
54793,
88250,
88352,
},
["Voodooflammen"] = {
54795,
},
["FLAMING Arrow Triggered Effect"] = {
54798,
},
["Frost Giant Kill Credit (Thru Vehicle)"] = {
54799,
},
["Frostworg Kill Credit (Thru Vehicle)"] = {
54804,
},
["Arcane Power Trigger"] = {
54806,
},
["Schallschild"] = {
54808,
55019,
125001,
},
["Glyphe 'Zerfetzen'"] = {
54818,
},
["Mojogetränkt"] = {
54819,
59461,
},
["Frost Giant Kill Credit 01"] = {
54822,
},
["Frostworg Kill Credit 01"] = {
54823,
},
["Glyphe 'Mondfeuer'"] = {
54829,
},
["Shartuul Kill Credit"] = {
54837,
},
["Geläuterter Geist"] = {
54838,
54839,
450805,
450820,
450867,
},
["Donnerkondensator"] = {
54841,
1262635,
},
["Donnerladung"] = {
54842,
},
["Röntgenbrille"] = {
54844,
},
["Glyphe 'Sternenfeuer'"] = {
54845,
},
["Mojosalve"] = {
54847,
54849,
59452,
59453,
},
["Beschwörung des Auftauchens"] = {
54851,
},
["Nitrobooster"] = {
54861,
55004,
55016,
133022,
142568,
289777,
},
["Verseuchtes Konstrukt beschwören"] = {
54862,
},
["Mal des Orcas"] = {
54872,
},
["Schlüssel zur Sengenden Schlucht erschaffen"] = {
54880,
},
["Schlüssel zur Arkatraz herstellen"] = {
54881,
},
["Schlüssel zur Schattenschmiede erschaffen"] = {
54882,
},
["Dietrich erschaffen"] = {
54883,
},
["Schlüssel der Zerschmetterten Hallen erschaffen"] = {
54884,
},
["Den Schlüssel des Meisters erschaffen"] = {
54885,
},
["Schlüssel für Spring-o-Mat 4000 erschaffen"] = {
54886,
},
["Das Auge des Haramad erschaffen"] = {
54887,
},
["Elemental Spawn Effect"] = {
54888,
},
["Instabile Sprengstoffdetonation"] = {
54892,
},
["Frost Giant Kill Credit (on Self)"] = {
54893,
},
["Frostworg Kill Credit (on Self)"] = {
54896,
},
["Flying (DND)"] = {
54898,
112884,
},
["Zurückstoßen 15"] = {
54899,
91593,
},
["Geschosse"] = {
54900,
54901,
183426,
231301,
324718,
328721,
328722,
328732,
328733,
},
["Mechanischer Anzug ZX-5103"] = {
54903,
},
["Sägeklinge"] = {
54904,
76764,
164603,
175005,
175006,
286302,
},
["Proto-Drake Ejection"] = {
54906,
},
["Eiszahn reiten"] = {
54908,
150177,
},
["WotLK - Frost Wyrm - Slow following Wyrm"] = {
54914,
},
["WotLK - Frost Wyrm - Slow following Wyrm Timer"] = {
54915,
},
["Stachelbewehrter Kobalthelm"] = {
54917,
},
["Stachelbewehrte Kobaltstiefel"] = {
54918,
},
["Luftiger Sprung"] = {
54932,
},
["Hyldnirharpune"] = {
54933,
},
["Stachelbewehrte Kobaltschultern"] = {
54941,
},
["Cosmetic Orange Cloud"] = {
54942,
},
["Stachelbewehrter Kobaltbrustharnisch"] = {
54944,
},
["Stachelbewehrte Kobaltstulpen"] = {
54945,
},
["Stachelbewehrter Kobaltgürtel"] = {
54946,
},
["Stachelbewehrte Kobaltbeinplatten"] = {
54947,
},
["Stachelbewehrte Kobaltarmschienen"] = {
54948,
},
["Gehörnter Kobalthelm"] = {
54949,
},
["Schnelle Flügel"] = {
54950,
296128,
},
["Spießen"] = {
54951,
104936,
105859,
},
["Erster Protodrache"] = {
54952,
},
["Aufspießender Ansturm"] = {
54956,
59827,
},
["Aufspießender Sturmangriff"] = {
54958,
265165,
265166,
},
["Terrorstampfen"] = {
54959,
},
["WotLK - Frost Wyrm - Drop Victim, Damage"] = {
54960,
},
["Rakete"] = {
54961,
150097,
160183,
166493,
166803,
171948,
195410,
195412,
231293,
286297,
302595,
},
["Tickende Bombe"] = {
54962,
61393,
64068,
104781,
175631,
},
["Kraftzelle des Teleporters"] = {
54963,
},
["Frosthund beschwören und aufsitzen"] = {
54964,
},
["Bolthorns Rune der Flammen"] = {
54965,
54966,
59617,
59618,
},
["WotLK City Attacks Ice Block"] = {
54967,
},
["Heilige Flamme"] = {
54968,
278655,
279434,
444548,
451604,
451605,
451606,
},
["Würger beschwören"] = {
54969,
270430,
},
["Wappenrock von Arathor erschaffen"] = {
54971,
},
["Wappenrock der Entweihten erschaffen"] = {
54973,
},
["Wappenrock der Blutritter erschaffen"] = {
54974,
},
["Wappenrock der Argentumdämmerung erschaffen"] = {
54975,
},
["Wappenrock der Hand erschaffen"] = {
54976,
},
["Grünen Trophäenwappenrock der Illidari erschaffen"] = {
54977,
},
["Verstärkte Kobaltschultern"] = {
54978,
},
["Verstärkter Kobalthelm"] = {
54979,
},
["Verstärkte Kobaltbeinplatten"] = {
54980,
},
["Verstärkter Kobaltbrustharnisch"] = {
54981,
},
["Lila Trophäenwappenrock der Illidari erschaffen"] = {
54982,
},
["Heart Beam Visual"] = {
54988,
},
["Ketten der Geißel"] = {
54990,
55009,
},
["Mir zuwenden"] = {
54991,
350231,
350559,
350560,
},
["Shartuul Kill Credit Script Effect"] = {
54992,
},
["Frosthound Periodic"] = {
54993,
},
["Sturmgeschmiedeten Verfolger beschwören"] = {
54994,
},
["Köstliches Bärenfilet"] = {
54995,
},
["Eisscherbe"] = {
54996,
},
["Wintergewandung"] = {
55000,
},
["Dehnbares Innenfutter"] = {
55002,
},
["Braufesttracht"] = {
55005,
},
["Wappenrock des Erfolgreichen erschaffen"] = {
55006,
},
["Wappenrock des Beschützers erschaffen"] = {
55008,
},
["Lok'liras Handel"] = {
55012,
72914,
},
["Saronitbeschützer"] = {
55013,
},
["Saronitbollwerk"] = {
55014,
},
["Getemperte Saronitstulpen"] = {
55015,
},
["Getemperte Saronitarmschienen"] = {
55017,
},
["Schallbewusstsein"] = {
55018,
},
["Piss off Enemy"] = {
55025,
},
["Frosthound Boss Emote"] = {
55026,
},
["Piss off Enemy Timer"] = {
55027,
},
["Befreiten Protodrachen beschwören"] = {
55028,
},
["Befreiten Protodrachen reiten"] = {
55029,
},
["Hyldsmeet Proto-Drake No Rider"] = {
55032,
},
["Despawn Hyldsmeet Proto-Drake"] = {
55033,
},
["Feuerlöscher"] = {
55035,
55037,
80209,
111961,
471345,
},
["Frosthound Boss Emote 2"] = {
55036,
},
["Brann kontaktieren"] = {
55038,
61122,
},
["Gnomischer Blitzgenerator"] = {
55039,
55069,
56469,
},
["Despawn Hyldsmeet Proto-Drake Master"] = {
55042,
},
["Hyldsmeet Proto-Drake No Rider Master"] = {
55043,
},
["Cold Hearted: Ice Shard Impact"] = {
55047,
},
["Gefangenen von Brunnhildar befreien"] = {
55048,
},
["Crush Victim, NPC (DND)"] = {
55051,
},
["Variansprung"] = {
55054,
55365,
55367,
},
["Glänzende Saronitbeinplatten"] = {
55055,
},
["Glänzende Saronitstulpen"] = {
55056,
},
["Glänzende Saronitstiefel"] = {
55057,
},
["Glänzende Saronitbrustplatte"] = {
55058,
},
["Persönlicher Gang"] = {
55059,
},
["Schiedsgericht"] = {
55063,
},
["Revenge for the Vargul: Summon Thane Illskar the Damned"] = {
55064,
},
["Einstürzender Turm"] = {
55065,
},
["Blumenmacht"] = {
55067,
1258018,
},
["Herr Fröstelich"] = {
55068,
},
["Shadow Cultist: Blue Smoke Beam"] = {
55070,
},
["Flammen speien"] = {
55071,
55072,
99996,
162904,
162905,
162911,
162912,
162925,
162939,
170452,
172574,
174791,
174792,
210859,
247573,
258216,
343002,
343003,
344726,
411157,
467519,
1250223,
1297026,
1305900,
1317598,
},
["Befreite von Brunnhildar beschwören"] = {
55073,
},
["Protodrachen reiten"] = {
55074,
},
["Ping Protodrachen"] = {
55075,
},
["Sonnenzielfernrohr"] = {
55076,
56470,
},
["Blutseuche"] = {
55078,
55264,
55322,
55973,
57601,
58840,
58844,
59984,
60950,
61111,
61601,
67722,
69911,
71923,
79901,
164327,
222466,
271140,
282129,
290539,
1235372,
},
["Giftnova"] = {
55081,
59842,
68989,
184380,
220267,
267273,
343038,
455892,
1254304,
1254305,
},
["Vogelsturzflug"] = {
55082,
},
["Fesseln lösen"] = {
55083,
102724,
171983,
182313,
291851,
335683,
},
["Fass voller Spaß"] = {
55084,
55088,
},
["Entfesselt"] = {
55085,
111772,
144832,
144836,
146173,
146174,
393884,
1217321,
1217616,
1217623,
1266318,
1313487,
},
["In Branns Flugmaschine einsteigen"] = {
55089,
56603,
290838,
},
["Slad'rans Umklammerung"] = {
55093,
},
["Frostfieber"] = {
55095,
67719,
67767,
69917,
195617,
195621,
283499,
292493,
314859,
1235371,
},
["Mojoraserei"] = {
55096,
55163,
},
["Phantom beschwören"] = {
55097,
55205,
102200,
},
["Schlangenumschlingung"] = {
55099,
55126,
55128,
},
["Betäubendes Brüllen"] = {
55100,
},
["Beben"] = {
55101,
72262,
75272,
75372,
81008,
83565,
85855,
87920,
87931,
99562,
99591,
99592,
125176,
153717,
153786,
153793,
153808,
175464,
175468,
175542,
175544,
175545,
175573,
175835,
175913,
179632,
193152,
193153,
193159,
193175,
199290,
199292,
207863,
215390,
215391,
221418,
221421,
228801,
241458,
256568,
256569,
261984,
265349,
286520,
286526,
286532,
286534,
286536,
286548,
286549,
287038,
291078,
297261,
297262,
315761,
334872,
334874,
362336,
369611,
369660,
369662,
369663,
369664,
369665,
369725,
376257,
376258,
376260,
390554,
391147,
398873,
411601,
415474,
415475,
455622,
456249,
456250,
470186,
1218266,
1218487,
},
["Entschlossenes Aufspießen"] = {
55102,
59444,
},
["Entschlossener Stich"] = {
55104,
},
["Betäubender Schrei"] = {
55106,
},
["Leuchtender Vorreiter"] = {
55115,
},
["Snake Wrap - Kill Snakes"] = {
55127,
},
["Datenstrom"] = {
55134,
},
["Herzsucherzielfernrohr"] = {
55135,
56478,
},
["Starte Versuch A"] = {
55137,
},
["Frost Blast Find Loc (DND)"] = {
55138,
},
["Brunnhildar Vorauswurf"] = {
55141,
},
["ProtoDrakeKill Credit"] = {
55143,
},
["Liberated Vrykul Kill Credit"] = {
55144,
},
["Liberated Kill Credit Script"] = {
55145,
},
["Dummy - LAB"] = {
55160,
55168,
},
["Daten gewinnen"] = {
55161,
},
["The Ocular: Transform"] = {
55162,
},
["Schneller spektraler Greif"] = {
55164,
1289395,
},
["Scheibenfragmente kombinieren"] = {
55165,
},
["Periodic Proto-Landing A"] = {
55167,
},
["Schneller fliegender Irrwisch"] = {
55173,
},
["Gewetzter Kobaltspalter"] = {
55174,
},
["Wilder Kobaltschlitzer"] = {
55177,
},
["Saronitattentäter"] = {
55179,
},
["Saronitmesser"] = {
55181,
},
["Grimmiger Saronithaustecken"] = {
55182,
},
["Korrodierte Saronitschneide"] = {
55183,
},
["Korrodierter Saronitverwunder"] = {
55184,
},
["Saronitwillensbrecher"] = {
55185,
},
["Brustplatte der Eroberung"] = {
55186,
},
["Beinplatten der Eroberung"] = {
55187,
},
["Rhinozerosansturm"] = {
55193,
},
["Geladene Scheibe"] = {
55197,
},
["Umhang der gequälten Himmel"] = {
55199,
},
["Stabile Kobaltschnellklinge"] = {
55200,
},
["Kobaltfleischklopfer"] = {
55201,
},
["Geschmiedetes Kobaltclaymore"] = {
55203,
},
["Gekerbte Kobaltkriegsaxt"] = {
55204,
},
["Tödlicher Saronitlangdolch"] = {
55206,
},
["Titanstahl verhütten"] = {
55208,
},
["Titan verhütten"] = {
55211,
},
["Bösartigkeit"] = {
55213,
55975,
115482,
147209,
147229,
},
["Lawine"] = {
55216,
69455,
74196,
74197,
164919,
164921,
164922,
164923,
165424,
183088,
183092,
183094,
183095,
183100,
207142,
207150,
219542,
219553,
219555,
219559,
219683,
219687,
219689,
219691,
237057,
237059,
237063,
237375,
237376,
257575,
257577,
257578,
258084,
258085,
258086,
258087,
285254,
287565,
287580,
287585,
288262,
288263,
288284,
288742,
375812,
375820,
375821,
386295,
419978,
419980,
419983,
419988,
420124,
},
["Unheilige Präsenz"] = {
55222,
},
["Zornklaue befreien"] = {
55223,
},
["Scan des Archivars"] = {
55224,
},
["Befreiten Gefangenen retten"] = {
55227,
},
["Periodic Proto-Landing B"] = {
55228,
},
["Starte Versuch B"] = {
55229,
},
["Periodic Proto-Landing C"] = {
55230,
},
["Starte Versuch C"] = {
55231,
},
["Vampirblut"] = {
55233,
105588,
},
["Flugtransition"] = {
55238,
},
["Überragende Ketten"] = {
55240,
},
["Towering Chains ME"] = {
55241,
},
["Protodrachenkettenkanal"] = {
55244,
},
["Wirbelndes Schlitzen"] = {
55249,
55250,
59824,
59825,
},
["Towering Horror Knockback, Self Stun"] = {
55251,
},
["Konstruktionsset: Schrottboter"] = {
55252,
55254,
},
["Force Cast Initial Proto-Drake"] = {
55253,
},
["3% kritische Heileffekterhöhung"] = {
55256,
},
["Despawn Bunny"] = {
55257,
},
["Harpyiensturzflug"] = {
55263,
},
["Tödliches Starren"] = {
55269,
196591,
237236,
},
["Belagerungsgeschoss"] = {
55274,
57533,
59392,
171605,
171606,
171641,
246826,
246837,
383745,
383956,
},
["2% maximales Mana"] = {
55275,
},
["Schubdüsen"] = {
55279,
55286,
84880,
150433,
315642,
316042,
},
["Drosseln"] = {
55280,
},
["Toy Plane Cable"] = {
55281,
},
["+1% Schildblockwert"] = {
55283,
},
["Belagerungsrammbock"] = {
55284,
},
["Autokill Falken"] = {
55287,
},
["It's All Fun and Games: The Ocular On Death"] = {
55288,
},
["It's All Fun and Games: The Ocular Kill Credit"] = {
55289,
},
["Eiskeule werfen"] = {
55290,
},
["Periodic Club Throw"] = {
55291,
},
["Vom Todesstreitross absitzen"] = {
55294,
},
["Keuleneinschlag"] = {
55295,
},
["Wein trinken"] = {
55296,
205641,
222930,
228114,
235276,
281705,
},
["Bindungen der Vergeltung"] = {
55298,
},
["Rechtschaffene Stulpen"] = {
55300,
},
["Einschüchternde Handschützer"] = {
55301,
},
["Helm des Befehls"] = {
55302,
139002,
139011,
139937,
139939,
139940,
139941,
},
["Einschüchternde Beinplatten"] = {
55303,
},
["Rechtschaffene Schienbeinschützer"] = {
55304,
},
["Wilde Saronitarmschienen"] = {
55305,
},
["Wilde Saronitschulterstücke"] = {
55306,
},
["Wilder Saronittaillenschutz"] = {
55307,
},
["Wilde Saronitlaufschuhe"] = {
55308,
},
["Wilde Saronitstulpen"] = {
55309,
},
["Wilde Saronitbeinplatten"] = {
55310,
},
["Wilde Saronithalsberge"] = {
55311,
},
["Wilder Saronitschädelschild"] = {
55312,
},
["Unstillbare Gier"] = {
55316,
338050,
338078,
342741,
343276,
361923,
361935,
361943,
361951,
},
["Brutaler Prankenhieb"] = {
55319,
55324,
56586,
1275810,
},
["Vom Rhinozeros absitzen"] = {
55325,
},
["+2% Mana"] = {
55337,
},
["Invigorating Earthsiege Health Regen"] = {
55341,
},
["+2% erhöhte Rüstung durch Gegenstände"] = {
55344,
},
["Reduce Spell Damage Taken by 2%"] = {
55345,
},
["Nephritfokuslinse"] = {
55346,
56205,
},
["Entzogene Kraft"] = {
55350,
57864,
71605,
71636,
74507,
179960,
218561,
218713,
218714,
218715,
368792,
368796,
1249041,
1249044,
},
["Lo'Gosh beschwören"] = {
55352,
},
["WotLK Prolgoue - Lo'Gosh Ghost Effect"] = {
55353,
},
["Fear Duration Reduced by 10%"] = {
55357,
},
["Stun Duration Reduced by 10%"] = {
55358,
},
["Glibbrigen Ghulsabber erschaffen"] = {
55363,
},
["Ghulsabberbedeckung erschaffen"] = {
55364,
},
["Silence Duration Reduced by 10%"] = {
55366,
},
["Stefan beschwören"] = {
55368,
},
["Titanstahlzerstörer"] = {
55369,
},
["Titanstahlknochenzermalmer"] = {
55370,
},
["Titanstahlwächter"] = {
55371,
},
["Stachelbewehrter Titanstahlhelm"] = {
55372,
},
["Getemperter Titanstahlhelm"] = {
55373,
},
["Glänzender Titanstahlhelm"] = {
55374,
},
["Stachelbewehrte Titanstahltreter"] = {
55375,
},
["Getemperte Titanstahltreter"] = {
55376,
},
["Glänzende Titanstahltreter"] = {
55377,
},
["Reduces Snare/Root Duration by 10%"] = {
55378,
},
["Polarlichtgeschwindigkeit"] = {
55379,
55380,
},
["Axtmeister der Frosterben beschwören"] = {
55383,
56116,
},
["Ummantelter Polarlichtdiamant"] = {
55384,
},
["Summon Persistence Waypoint 00"] = {
55385,
},
["Nimmermüder Polarlichtdiamant"] = {
55386,
},
["Einsamer Polarlichtdiamant"] = {
55387,
},
["Apathischer Polarlichtdiamant"] = {
55388,
},
["Wechselhafter Polarlichtdiamant"] = {
55389,
},
["Zerstörerischer Polarlichtdiamant"] = {
55390,
},
["Summon Persistence Waypoint 01"] = {
55391,
},
["Glimmender Polarlichtdiamant"] = {
55392,
},
["Rätselhafter Polarlichtdiamant"] = {
55393,
},
["Flüchtiger Polarlichtdiamant"] = {
55394,
},
["Donnernder Polarlichtdiamant"] = {
55395,
},
["Bemerkenswerter Erdringdiamant"] = {
55396,
},
["Stärkender Erdringdiamant"] = {
55397,
},
["Ewiger Erdringdiamant"] = {
55398,
},
["Mächtiger Erdringdiamant"] = {
55399,
},
["Unerbittlicher Erdringdiamant"] = {
55400,
},
["Strenger Erdringdiamant"] = {
55401,
},
["Hartnäckiger Erdringdiamant"] = {
55402,
},
["Energischer Erdringdiamant"] = {
55403,
},
["Kräftigender Erdringdiamant"] = {
55404,
},
["Flirrender Erdringdiamant"] = {
55405,
},
["Despawn Stefan"] = {
55406,
},
["Belebender Polarlichtdiamant"] = {
55407,
},
["Navarius CustomSpell01"] = {
55408,
},
["The Shadow Vault: Phase Shift II"] = {
55409,
},
["Clearquests"] = {
55410,
56518,
},
["Clearquest"] = {
55411,
55412,
55413,
107081,
},
["Auf Voltarus"] = {
55415,
},
["Leicht wie eine Feder"] = {
55416,
217228,
240980,
241538,
},
["Kill Credit Aura"] = {
55418,
88271,
},
["Vargulseuchenblitz"] = {
55419,
},
["Feuerwerk von Dalaran"] = {
55420,
243501,
},
["Gymers Wurf"] = {
55421,
},
["Chromie flüstert"] = {
55423,
60499,
60507,
60508,
},
["Gegriffen"] = {
55424,
98169,
205044,
217969,
1270656,
},
["Gymers Zerkrachen"] = {
55426,
55427,
},
["Gymers Brüllen"] = {
55429,
},
["Gymers Kumpel"] = {
55430,
},
["Gymer beschwören"] = {
55431,
},
["Blumen enden"] = {
55432,
},
["Blume beschwören"] = {
55433,
61818,
130647,
221909,
},
["Zul'Drak Invisibility Master (NPC)"] = {
55434,
},
["Zul'Drak Invisibility Master (PC)"] = {
55435,
},
["Ride Frostbite Primer"] = {
55457,
},
["Frostbiss reiten"] = {
55460,
},
["Dim Location Ping"] = {
55465,
},
["Dim Location Periodic"] = {
55466,
},
["Savage Hill Gnoll Ping"] = {
55468,
},
["Kill Credit Test"] = {
55469,
370263,
371939,
},
["Sprung!"] = {
55473,
194864,
194874,
194908,
194934,
194944,
194950,
207917,
207923,
207925,
207926,
436017,
436018,
436020,
436080,
440715,
440745,
440746,
},
["Cosmetic - Sleep Zzz"] = {
55474,
66111,
84186,
110165,
145953,
171172,
172852,
178450,
246849,
246865,
257448,
266099,
302892,
308936,
323771,
327881,
330271,
425026,
425028,
425359,
},
["Blumenflecken"] = {
55475,
130648,
},
["Frostbite Boss Emote"] = {
55476,
},
["Frostbite Boss Emote 2"] = {
55477,
},
["Increased Spell Penetration 9"] = {
55478,
},
["Gehorsam erzwingen"] = {
55479,
323138,
},
["Einstürzende Höhle"] = {
55486,
407708,
407734,
407735,
407738,
407739,
407776,
407777,
407897,
407899,
407900,
},
["Frost spucken"] = {
55510,
55511,
57833,
57834,
201493,
392482,
411159,
1262735,
1262739,
1277000,
},
["Ruf der Erde"] = {
55512,
60207,
89513,
172911,
175827,
175834,
178202,
299393,
},
["Gymers Griff"] = {
55516,
},
["Ghule zermalmen"] = {
55517,
55519,
},
["Ketten der Gehorsamkeit"] = {
55520,
},
["Sprengstoffbündel platzieren"] = {
55522,
},
["Eiskeule werfen 2"] = {
55524,
},
["Gymers Schloss sprengen"] = {
55525,
},
["Rhinozeros reiten"] = {
55526,
},
["Rhino Ride Effect"] = {
55527,
},
["Irdenen beschwören"] = {
55528,
465448,
465449,
466594,
466595,
},
["Gymers Schlossexplosion"] = {
55529,
},
["Feuerstuhl"] = {
55531,
58961,
59100,
60866,
433865,
433875,
},
["Edelsteinperfektion"] = {
55534,
55790,
},
["Froststoffnetz"] = {
55536,
55898,
},
["Heilende Winde"] = {
55549,
195380,
195381,
373660,
382214,
387966,
450559,
450560,
},
["Gezacktes Messer"] = {
55550,
},
["Bodenschmettern"] = {
55563,
155294,
295985,
295988,
335549,
},
["Erhöhte Vielseitigkeit 15"] = {
55564,
},
["Increase Spell Power 15"] = {
55565,
55595,
},
["Kraftvoller Schlag"] = {
55567,
58612,
127425,
},
["Summon Gymer (Force)"] = {
55568,
},
["Vargulexplosion"] = {
55569,
55571,
},
["Brann Signal to Self"] = {
55578,
},
["Trigger Brann Signal"] = {
55579,
},
["Manaverbindung"] = {
55580,
55581,
55582,
},
["WotLK - Frost Wyrm - Shoot Wurm, Rifle"] = {
55586,
},
["Tuskarr Turtle Rider CustomSpell01"] = {
55587,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc, Rifle"] = {
55588,
},
["Brann: Force player to speak 1"] = {
55589,
},
["Brann: Force player to speak 2"] = {
55590,
},
["Putzen"] = {
55592,
422372,
423225,
},
["Nekrotische Aura"] = {
55593,
199642,
201752,
201753,
214968,
228583,
305621,
},
["Increase Stamina 25"] = {
55596,
},
["Magie läutern"] = {
55598,
},
["Todesseuche"] = {
55604,
55645,
72864,
72865,
72867,
72879,
72929,
},
["Goblin Miner Escort Start"] = {
55611,
},
["Goblin Miner Quest Ready"] = {
55612,
},
["Goblin Miner Quest Complete"] = {
55616,
},
["Mojowelle"] = {
55626,
58993,
},
["Mojopfütze"] = {
55627,
58994,
59451,
459168,
},
["Oberleutnant"] = {
55629,
},
["Leuchtender Zauberfaden"] = {
55630,
56008,
},
["Glänzender Zauberfaden"] = {
55631,
56009,
},
["Azurblauer Zauberfaden"] = {
55632,
56010,
},
["Steinerner Körper"] = {
55633,
},
["Saphirfarbener Zauberfaden"] = {
55634,
56011,
},
["Gymer 50%"] = {
55639,
},
["Erbrechen"] = {
55643,
126126,
237600,
237601,
264177,
264184,
264185,
264188,
},
["Stampede!"] = {
55644,
174785,
174786,
472741,
1258338,
},
["Gymer 15%"] = {
55649,
},
["Federn"] = {
55652,
},
["Dust Cloud Impact (Bigger) Loop"] = {
55653,
},
["Ewige Gürtelschnalle"] = {
55655,
55656,
},
["Navarius Kill Credit"] = {
55660,
},
["Algar Kill Credit"] = {
55661,
},
["Thrym Kill Credit"] = {
55662,
},
["Cosmetic - Drunken Intoxication (Visual Only)"] = {
55664,
104186,
},
["Ergreifender Schrei"] = {
55676,
},
["Remove Collapsing Cave Aura"] = {
55693,
},
["Goblinteleporter: Zum K3"] = {
55695,
},
["Cosmetic - Sleep Zzz Breakable"] = {
55701,
78677,
96007,
106562,
120703,
131727,
133131,
140387,
159510,
159689,
185095,
261948,
265075,
273800,
281690,
371465,
381960,
382051,
432356,
1253974,
1301067,
1304131,
},
["Kobrastoß"] = {
55703,
59020,
61550,
},
["Verzauberte Erde durchgraben"] = {
55705,
},
["Sinistrer Schild"] = {
55706,
},
["Ferngesteuertes Flugzeug beschwören"] = {
55707,
},
["Storm Cloud Visual"] = {
55708,
},
["Geschwächtes Herz"] = {
55711,
},
["Gescripteten Adler beschwören"] = {
55712,
},
["Zerrissene Erde"] = {
55715,
55800,
61897,
250926,
407979,
407980,
407990,
},
["Victorious Challenger Dummy"] = {
55716,
},
["Umklammerung des Todes"] = {
55718,
111570,
111573,
1263756,
1263763,
1263764,
1263766,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (L)"] = {
55731,
},
["Unterkühlender Schuss"] = {
55735,
55736,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (R)"] = {
55738,
},
["Pet Toy - Pet Grooming Kit - Sparkle Breath"] = {
55739,
},
["Beschleunigt"] = {
55742,
96980,
97142,
206825,
385368,
},
["Feuerdienereintritt"] = {
55745,
},
["Argentumfuror"] = {
55747,
55748,
},
["Unterkühlender Schlag"] = {
55755,
55756,
378873,
},
["Erddienereintritt"] = {
55759,
},
["Wasserdienereintritt"] = {
55760,
},
["Luftdienereintritt"] = {
55761,
},
["Orinokos Sprung"] = {
55762,
55930,
},
["Tuskarrzerkracher"] = {
55763,
384530,
},
["Cosmetic - Boulder State"] = {
55766,
},
["Earthen - Boulder Rush"] = {
55770,
},
["Earthen - Boulder Rush (Charge)"] = {
55771,
},
["Earthen - Boulder Rush (Knockback)"] = {
55772,
},
["Horde Control Phase Shift"] = {
55773,
60028,
},
["Alliance Control Phase Shift"] = {
55774,
60027,
},
["Clearquests Aura"] = {
55778,
55781,
56517,
},
["Clearquest Aura"] = {
55779,
55780,
},
["Phase Shift 1: Foote Steppes"] = {
55782,
},
["Phase Shift 2: Foote Steppes"] = {
55783,
},
["Mammutiges Aufbocken"] = {
55785,
},
["Lehren"] = {
55787,
},
["Fallender Drache"] = {
55788,
},
["Falling Dragon Feign Death"] = {
55795,
},
["Get the Key: Vaelen's Chains - Right Hand"] = {
55796,
},
["Vulkanschlammpackung"] = {
55797,
},
["Heilung beendet"] = {
55804,
},
["Hilfe der Irdenen"] = {
55808,
},
["Trigger Aid of the Earthen"] = {
55809,
},
["Boss Light Fire Portal State"] = {
55810,
},
["Flammenharpune"] = {
55812,
},
["Eckbiss"] = {
55813,
},
["Eckspucken"] = {
55814,
},
["Eckspringen"] = {
55815,
55837,
},
["Eckberserker"] = {
55816,
},
["Eckrückstände"] = {
55817,
},
["Summon Iron Golem (Phase 1)"] = {
55819,
},
["Wächter beseitigen"] = {
55820,
},
["Massives Stampfen"] = {
55821,
55826,
71114,
122408,
139262,
164587,
175301,
216480,
253731,
277446,
282676,
286397,
288339,
288344,
298399,
306629,
355050,
373920,
373928,
455877,
1218117,
1290578,
},
["Summon Stormforged Warrior (Phase 1)"] = {
55822,
},
["Force Cast Dispose of Guardian"] = {
55823,
},
["Red Wyrmrest Warden Beam"] = {
55824,
},
["Jump Land"] = {
55832,
},
["Earthen Spawn Effect"] = {
55833,
},
["Kobaltarmschienen"] = {
55834,
},
["Kobaltstulpen"] = {
55835,
},
["Titanwaffenkette"] = {
55836,
55839,
},
["Green Wyrmrest Warden Beam"] = {
55838,
},
["Blue Wyrmrest Warden Beam"] = {
55840,
},
["Bronze Wyrmrest Warden Beam"] = {
55841,
},
["Trainingsattrappe"] = {
55842,
55843,
},
["End Fight, Garrosh"] = {
55844,
},
["Energiefunke"] = {
55845,
55849,
55852,
56152,
368429,
368430,
},
["Schattenleere"] = {
55847,
59014,
80999,
136094,
},
["Vortex"] = {
55853,
55873,
55883,
56105,
56237,
56256,
56263,
56264,
56265,
56266,
59666,
59668,
61068,
61071,
61072,
61073,
61074,
61075,
68446,
73040,
78972,
128078,
147304,
147305,
147308,
147321,
147515,
161035,
161038,
162432,
162548,
207868,
207871,
208550,
208551,
214183,
214184,
214185,
214239,
261832,
261833,
355901,
363524,
363610,
398870,
1282863,
1282877,
1282879,
1282894,
1284997,
1285008,
},
["Phase Shift 1: Frost Giants"] = {
55857,
},
["Phase Shift 2: Frost Giants"] = {
55858,
},
["Jormungar Spawn"] = {
55859,
},
["Schaufelhaueransturm"] = {
55860,
},
["Rotate 360 (Fast)"] = {
55861,
},
["Donnerklinge"] = {
55864,
55866,
},
["Katalysmus"] = {
55865,
},
["Stinkender Bart"] = {
55867,
},
["WotLK - Frost Wyrm - Frost Blast Frost Ground"] = {
55868,
},
["Kugel der Flamme"] = {
55872,
},
["Trigger Captive Mechagnome Signal"] = {
55874,
},
["Signal des gefangenen Mechagnoms"] = {
55875,
},
["Seuchenkontamination"] = {
55876,
},
["Vendor - Throw Sack (Open at Top)"] = {
55877,
},
["Vendor - Throw Sack (Closed)"] = {
55880,
},
["Kugel des Stürme"] = {
55882,
},
["Kugel der Blitze"] = {
55885,
},
["Kugel des Wassers"] = {
55888,
},
["Kugel des Frosts"] = {
55889,
253649,
253650,
253690,
253697,
288617,
288618,
288619,
288629,
288647,
288651,
},
["Vendor - Throw - Request - Sack (Closed)"] = {
55890,
},
["Flame Sphere Spawn Effect"] = {
55891,
},
["Vendor - Throw - Request - Sack (Open at Top)"] = {
55894,
},
["Flame Sphere Summon"] = {
55895,
59511,
59512,
},
["Froststoffballen"] = {
55899,
},
["Magieerfüllter Froststoffballen"] = {
55900,
},
["Dämmergewirkte Gamaschen"] = {
55901,
},
["Frostgewirkte Schultern"] = {
55902,
},
["Frostgewirkte Robe"] = {
55903,
},
["Frostgewirkte Handschuhe"] = {
55904,
},
["Frostgewirkte Stiefel"] = {
55906,
},
["Frostgewirkte Gugel"] = {
55907,
},
["Frostgewirkter Gürtel"] = {
55908,
},
["Mystische frostgewirkte Schultern"] = {
55910,
},
["Mystische frostgewirkte Robe"] = {
55911,
},
["Luftstoß"] = {
55912,
75079,
81181,
83492,
376851,
391093,
},
["Mystische frostgewirkte Gelenkbänder"] = {
55913,
},
["Dämmergewirkter Gürtel"] = {
55914,
},
["Magmawelle"] = {
55916,
83018,
166988,
200404,
200418,
209947,
217090,
345454,
358747,
373742,
373756,
373762,
373767,
400950,
462987,
462988,
463057,
463145,
},
["Dämmergewirkte Gugel"] = {
55919,
},
["Dämmergewirkte Gelenkbänder"] = {
55920,
},
["Dämmergewirkte Robe"] = {
55921,
},
["Dämmergewirkte Handschuhe"] = {
55922,
},
["Dämmergewirkte Schultern"] = {
55923,
},
["Dämmergewirkte Stiefel"] = {
55924,
},
["Schwarze dämmergewirkte Gamaschen"] = {
55925,
},
["Flame Sphere Periodic"] = {
55926,
59508,
},
["Sengstrahl"] = {
55927,
57748,
58938,
59509,
},
["Flame Sphere Visual"] = {
55928,
},
["Flammensphäre beschwören"] = {
55931,
},
["Vendor - Throw Sack - Received"] = {
55932,
},
["Say your line!"] = {
55933,
},
["Valkyrionfeuer"] = {
55934,
},
["Yell your line!"] = {
55935,
},
["Fischiger Geruch"] = {
55937,
457450,
457452,
},
["Hungrige Pinguine"] = {
55938,
},
["Clear your line!"] = {
55939,
},
["Schwarze dämmergewirkte Robe"] = {
55941,
},
["Kriegsadler beschwören"] = {
55942,
237603,
},
["Schwarze dämmergewirkte Gelenkbänder"] = {
55943,
},
["Spectator - Cheer Aura"] = {
55944,
},
["Spectator - Cheer Trigger"] = {
55945,
},
["Schnauzer beschwören"] = {
55946,
455029,
},
["Flame Sphere Death Effect"] = {
55947,
},
["Portal Visual (Closed)"] = {
55949,
},
["Auge ausstechen"] = {
55951,
55955,
82766,
83863,
86068,
90913,
115007,
116543,
117507,
120471,
183651,
183672,
185093,
258208,
},
["Phase Shift 3: Fjorn's Anvil"] = {
55952,
},
["Force Reaction Sons of Hodir"] = {
55953,
},
["Auf Snorri reiten"] = {
55957,
},
["Umarmung des Vampyrs"] = {
55959,
59513,
},
["Snorri führen"] = {
55962,
},
["Veranus Chain Channel"] = {
55963,
},
["Adlerflug"] = {
55971,
},
["Zauberabwehr"] = {
55976,
63077,
63089,
},
["Herzstoß"] = {
55978,
59783,
59790,
59792,
59816,
79885,
84182,
165760,
206930,
222418,
228645,
270133,
270151,
282134,
282611,
282613,
282618,
282625,
282629,
290534,
316575,
317090,
328287,
445504,
460501,
},
["Mammuttrompeten"] = {
55981,
},
["Mammutsturmangriff"] = {
55982,
390778,
390780,
391735,
392589,
394014,
},
["Zur Ruhe betten"] = {
55983,
},
["Geist eines Frostriesen beschwören"] = {
55986,
},
["Verschlingender Feuerball"] = {
55987,
55988,
},
["Spirit Particles (Corpse)"] = {
55989,
},
["Geist eines Frostzwerges beschwören"] = {
55991,
},
["Summon Frost Dwarf Spirit 01"] = {
55992,
},
["Rotes Holzfällerhemd"] = {
55993,
},
["Blaues Holzfällerhemd"] = {
55994,
},
["Gelbes Holzfällerhemd"] = {
55995,
},
["Grünes Holzfällerhemd"] = {
55996,
},
["Rotes Arbeiterhemd"] = {
55997,
},
["Blaues Arbeiterhemd"] = {
55998,
},
["Rustikales Arbeiterhemd"] = {
55999,
},
["Grünes Arbeiterhemd"] = {
56000,
},
["Mondgespinst"] = {
56001,
},
["Schwarztuch"] = {
56002,
},
["Zaubertuch"] = {
56003,
},
["Abgründige Tasche"] = {
56004,
},
["Eisige Tasche"] = {
56005,
},
["Mysteriöse Tasche"] = {
56006,
},
["Froststofftasche"] = {
56007,
},
["Umhang des Mondes"] = {
56014,
},
["Umhang der gefrorenen Geister"] = {
56015,
},
["Irrwischumhang"] = {
56016,
59817,
},
["Todesfrostumhang"] = {
56017,
59841,
},
["Hut der winterlichen Verdammnis"] = {
56018,
},
["Seidige Eissplitterstiefel"] = {
56019,
},
["Tiefgefrorene Kordel"] = {
56020,
},
["Frostmondhosen"] = {
56021,
},
["Lichtgesegnete Fäustlinge"] = {
56022,
},
["Auroraschuhe"] = {
56023,
},
["Mondgespinstrobe"] = {
56024,
},
["Mondgespinsthandschuhe"] = {
56025,
},
["Schwarztuchrobe"] = {
56026,
},
["Schwarztuchhandschuhe"] = {
56027,
},
["Zaubertuchrobe"] = {
56028,
},
["Zaubertuchhandschuhe"] = {
56029,
},
["Frostgewirkte Gamaschen"] = {
56030,
},
["Frostgewirkte Gelenkbänder"] = {
56031,
},
["Disziplinarrute"] = {
56033,
},
["Zauberfaden des Meisters"] = {
56034,
75154,
125496,
},
["Seuchenblitz"] = {
56038,
182148,
221285,
235255,
277812,
320120,
416747,
1262941,
1277184,
},
["Geweihter Zauberfaden"] = {
56039,
75155,
125497,
},
["Kristallisiertes Wasser"] = {
56040,
},
["Kristallisierte Erde"] = {
56041,
},
["Kristallisiertes Feuer"] = {
56042,
},
["Kristallisiertes Leben"] = {
56043,
},
["Kristallisierter Schatten"] = {
56044,
},
["Kristallisierte Luft"] = {
56045,
},
["Portalstrahl"] = {
56046,
160020,
192578,
194560,
},
["Random Portal"] = {
56047,
},
["Klobiges Drachenauge"] = {
56049,
},
["Summon Iron Warrior (Phase 1)"] = {
56050,
},
["Summon Iron Caster (Phase 1)"] = {
56051,
},
["Feingeschliffenes Drachenauge"] = {
56052,
},
["Glänzendes Drachenauge"] = {
56053,
},
["Fragiles Drachenauge"] = {
56055,
},
["Scheinendes Drachenauge"] = {
56056,
},
["Savage Ledge: See Instructor Hroegar's Invisibility"] = {
56057,
},
["Get the Key: Instructor Hroegar's Invisibility"] = {
56058,
},
["Spectator - Request Food Trigger"] = {
56059,
},
["Spectator - Request Food Aura"] = {
56060,
},
["Spectator - Force Say"] = {
56066,
63812,
63813,
},
["Roten Drachenkumpel beschwören"] = {
56070,
58846,
},
["Ride Red Dragon Buddy"] = {
56071,
56072,
},
["Schwelenden Schrott beschwören"] = {
56073,
},
["Sphere Visual"] = {
56075,
56102,
},
["Mystisches Drachenauge"] = {
56079,
},
["Nikita beschwören"] = {
56080,
},
["Präzises Drachenauge"] = {
56081,
},
["Billie beschwören"] = {
56082,
},
["Spiegelndes Drachenauge"] = {
56083,
},
["Massives Drachenauge"] = {
56084,
},
["Glattes Drachenauge"] = {
56085,
},
["Gediegenes Drachenauge"] = {
56086,
},
["Funkelndes Drachenauge"] = {
56087,
},
["Stürmisches Drachenauge"] = {
56088,
},
["Flammenhülle"] = {
56092,
61621,
125292,
},
["Cosmetic - Parachute"] = {
56093,
74401,
76403,
131372,
141430,
371726,
},
["Vendor - Bark Aura"] = {
56094,
},
["Vendor - Bark Trigger"] = {
56096,
},
["Schwebender Fall"] = {
56100,
56157,
60425,
255001,
},
["Gefrorenen Eisenschrott beschwören"] = {
56101,
},
["Worgbiss"] = {
56114,
},
["End Fight, Thrall is wounded"] = {
56115,
},
["End Fight, Thrall"] = {
56117,
},
["Qualmender Rauch"] = {
56118,
},
["Schwärmer beschwören"] = {
56119,
126652,
1231294,
1231320,
},
["Schwarmwächter beschwören"] = {
56120,
},
["Rubinhase"] = {
56121,
},
["Vendor - Throw Sack To Player (Open at Top)"] = {
56122,
},
["Vendor - Throw Sack To Player - Create Popcorn"] = {
56123,
},
["Vendor - Throw Sack To Player - Create Peanuts"] = {
56125,
},
["Vendor - Throw Sack To Player (Closed)"] = {
56127,
},
["Ale - Drink Tracker"] = {
56128,
},
["Cut Off"] = {
56129,
},
["Brutseuche"] = {
56130,
59467,
341959,
},
["Warbear Force Reaction"] = {
56132,
56351,
},
["Sacrifice Visual"] = {
56133,
},
["Aus dem Ei springen"] = {
56134,
},
["Frostnovaeffekt"] = {
56135,
79138,
},
["Verstauchter Knöchel"] = {
56138,
},
["Vendor - Throw Ale To Player - Create Ale"] = {
56139,
},
["Energiefunken beschwören"] = {
56140,
56142,
},
["Vendor - Throw Ale To Player - Throw"] = {
56141,
},
["Säurehaltiger Auswurf"] = {
56143,
275966,
291380,
},
["Vendor - Throw Ale To Player - Check"] = {
56144,
},
["Schmerzende Knochen"] = {
56147,
},
["Opferstrahl"] = {
56150,
},
["Wächteraura"] = {
56151,
56153,
66160,
},
["Begin Armor Test"] = {
56173,
},
["Zwielichtschlange"] = {
56184,
},
["Force Cast Begin Armor Test"] = {
56185,
},
["Saphireule"] = {
56186,
56187,
},
["Smaragdeber"] = {
56188,
},
["Kriegshorn erklingen lassen"] = {
56189,
282610,
},
["Gedunkelte Kristallfokuslinse"] = {
56190,
56206,
},
["Gedunkelte Nephritfokuslinse"] = {
56191,
56208,
},
["Käfig von Jotunheim öffnen"] = {
56192,
},
["Blutsteinband"] = {
56193,
},
["Sonnenfelsring"] = {
56194,
},
["Dolchanhänger aus Nephrit"] = {
56195,
},
["Blutsonnenhalskette"] = {
56196,
},
["Traumsiegel"] = {
56197,
},
["Teleport nach Gadgetzan"] = {
56198,
},
["Figur - Rubinhase"] = {
56199,
},
["Tobender Stier"] = {
56200,
},
["Figur - Zwielichtschlange"] = {
56201,
},
["Figur - Saphireule"] = {
56202,
},
["Figur - Smaragdeber"] = {
56203,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Human)"] = {
56207,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Night Elf)"] = {
56209,
},
["Szepter von Celebras erschaffen"] = {
56211,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Orc)"] = {
56212,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Troll)"] = {
56214,
},
["Gabe des Herolds"] = {
56219,
},
["Valdurans Kanalisierung"] = {
56220,
},
["Dunkler Befehl"] = {
56222,
75823,
172962,
222409,
327528,
355492,
},
["Netzseil"] = {
56223,
372137,
398274,
398895,
401024,
434868,
438871,
},
["Summon Repel Point"] = {
56225,
},
["Leichnam verwerten"] = {
56227,
},
["Feuergeschmiedete Augen erschaffen"] = {
56230,
},
["Titanstahlmesser"] = {
56234,
},
["Stück Schokoladenkuchen erschaffen"] = {
56236,
},
["Entsetzen"] = {
56244,
123036,
},
["Festlicher Schokoladenkuchen"] = {
56245,
},
["Glyphe 'Teufelswache'"] = {
56246,
57263,
},
["Vehicle Exit Dummy - LAB"] = {
56252,
},
["End Fight, Thrall recovers"] = {
56253,
},
["Stück Punschtorte erschaffen"] = {
56254,
},
["Punschtorte"] = {
56255,
},
["Stück Beerenkuchen erschaffen"] = {
56260,
},
["Großer Beerenkuchen"] = {
56261,
},
["AV Quest Invis Type A"] = {
56267,
56269,
},
["Wurmloch: Gadgetzan"] = {
56273,
},
["Bergfels' Bombe"] = {
56275,
},
["Proklamation lesen"] = {
56278,
},
["Saronitknüppel der Gerechtigkeit"] = {
56280,
},
["Teufelswache"] = {
56285,
},
["Thrall's Big Hit, Lightning Bolt"] = {
56287,
},
["Thrall's Big Hit, Lightning Bolt, Summon"] = {
56300,
},
["Hodir's Helm Bunny: Invisibility"] = {
56304,
},
["See Quest Invisibility 1 (Ice Spike Bunny)"] = {
56305,
},
["Gebrochener Schwur"] = {
56310,
},
["Teach Gadgetzan Wormhole"] = {
56311,
},
["Beam Visual"] = {
56312,
60342,
306326,
306331,
306332,
306333,
310554,
356005,
},
["Astralen Worg beschwören"] = {
56313,
},
["Seelenverwandtschaft"] = {
56315,
88680,
312946,
326434,
326967,
327097,
},
["Sparksocket AA: Positive Response"] = {
56320,
},
["Spitzel beschwören"] = {
56325,
},
["Say your line! Post Attack"] = {
56329,
},
["Eisens Bann"] = {
56330,
},
["Egg Open Visual"] = {
56335,
},
["Zur Plattform springen"] = {
56346,
56347,
431952,
454402,
},
["Eine Handvoll Kobaltbolzen"] = {
56349,
},
["Saronitbombe"] = {
56350,
61766,
},
["Sturmfaust"] = {
56352,
},
["Titanschildstachel"] = {
56353,
56355,
56357,
},
["Eisenwolleumhang"] = {
56356,
},
["Zersplitterndes Eis"] = {
56377,
},
["Scheibe beschwören"] = {
56378,
},
["Speerkettenstrahl"] = {
56379,
},
["Glyphe 'Kleintierverwandlung'"] = {
56382,
56986,
},
["Arkaner Schwung"] = {
56384,
232062,
232063,
},
["Bombe der Vergessenen Tiefen"] = {
56385,
},
["WMO Rebuild Test"] = {
56389,
},
["Increased Spell Penetration 24"] = {
56390,
},
["Increased Spell Penetration 26"] = {
56391,
},
["Increased Spell Penetration 34"] = {
56392,
},
["Sturmspitzenadler füttern"] = {
56393,
},
["Increased Spell Penetration 36"] = {
56394,
},
["Increased Spell Penetration 48"] = {
56395,
},
["Increased Spell Penetration 53"] = {
56396,
},
["Increased Spell Penetration 61"] = {
56398,
},
["Increased Spell Penetration 68"] = {
56399,
},
["Titanschildwall"] = {
56400,
},
["Aufsitzen verhindern"] = {
56401,
},
["Krachendes Schmettern"] = {
56402,
},
["Runenverzierte Manatrankeinspritzung"] = {
56403,
67490,
},
["Schreckendes Leuchtfeuer"] = {
56404,
},
["Nerubischer Netzwall"] = {
56406,
},
["Der Irdene Schwur"] = {
56409,
},
["Blinder Glaube"] = {
56410,
307411,
307419,
314416,
314418,
314437,
355893,
355894,
356070,
364828,
},
["Forcecast Summon Scripted Eagle"] = {
56411,
},
["Aus dem Schnee auftauchen"] = {
56418,
},
["Nerubisches Untertauchen"] = {
56422,
},
["Eingesponnenen Kreuzfahrer beschwören"] = {
56423,
},
["Arkane Bombe beschwören"] = {
56429,
176471,
},
["Arkane Überladung"] = {
56432,
56435,
56438,
88183,
88185,
90520,
110004,
138715,
138716,
221131,
221132,
222215,
222216,
388284,
388288,
388291,
404634,
404636,
404651,
404667,
404673,
409022,
470010,
470012,
470014,
470020,
470059,
1220497,
1220511,
1224432,
1238367,
1238369,
1238370,
1238446,
1238449,
1238450,
1238453,
1238454,
1238536,
1238537,
1238540,
1238541,
1238554,
1238555,
1241019,
1241022,
1241024,
1241030,
1241031,
1242237,
1242238,
1242241,
1242242,
},
["City Attacks Defender onSpawn"] = {
56433,
},
["Verteidiger des Hafens von Sturmwind werden"] = {
56434,
},
["Verteidiger des Hafens von Sturmwind beschwören"] = {
56437,
},
["Harbor Defender onDismount"] = {
56440,
},
["Request Stormwind Harbor Defender"] = {
56442,
},
["Stormwind Harbor Defender, Shield Bash"] = {
56447,
},
["Erhöhte Abhärtung 100"] = {
56449,
56450,
56509,
},
["Phase Me"] = {
56452,
},
["Gefrorenes Belagerungsgeschoss"] = {
56454,
57534,
57650,
57666,
57667,
},
["Spitzhammer"] = {
56459,
},
["Kobaltsplitterbombe"] = {
56460,
67769,
67890,
},
["Klingenhacke"] = {
56461,
},
["Gnomisches Armeemesser"] = {
56462,
},
["Überladener Kondensator"] = {
56464,
136667,
422368,
422380,
},
["Mechanische Schneebrille"] = {
56465,
61481,
61482,
61483,
},
["Überschallbooster"] = {
56466,
},
["Lärmmaschine"] = {
56467,
},
["Kiste voller Bomben"] = {
56468,
447374,
},
["Froststahlröhre"] = {
56471,
},
["Gnomische Röntgenbrille"] = {
56473,
},
["Einspritzerset: Heiltrank"] = {
56476,
},
["Einspritzerset: Manatrank"] = {
56477,
},
["Plattenverstärkte Gefechtsschrotflinte"] = {
56479,
},
["Gepanzerte Titanbrille"] = {
56480,
},
["Schwachstellenspektralisierer"] = {
56481,
},
["Geladene Titanbrille"] = {
56483,
},
["Visagenverflüssigungsbrille"] = {
56484,
},
["Der Furor des Sturms"] = {
56485,
},
["Grünsichtbrille"] = {
56486,
},
["Elektrofluktische Sichtverbesserer"] = {
56487,
},
["Globalthermische Pioniersprengladung"] = {
56488,
56514,
61765,
},
["Auf gezähmten Jormungar aufsitzen"] = {
56493,
},
["Glitzern des Helms"] = {
56494,
},
["Titanband des Einschlags"] = {
56496,
},
["Titanring des Erdwächters"] = {
56497,
},
["Titanring des Zauberschocks"] = {
56498,
},
["Titanhalsreif des Einschlags"] = {
56499,
},
["Titankette des Erdwächters"] = {
56500,
},
["Titanhalskette des Zauberschocks"] = {
56501,
},
["Helm Sparkle, Large"] = {
56507,
},
["Mobile Datenbank aktivieren"] = {
56510,
},
["Towers of Certain Doom: Tower Bunny Smoke Flare Effect"] = {
56511,
},
["Submerged State Aura"] = {
56512,
96725,
},
["Jormungarstoß"] = {
56513,
},
["Befreiten Kreuzfahrer beschwören"] = {
56515,
56516,
},
["Elixier des mächtigen Magierbluts"] = {
56519,
},
["Segen der Macht"] = {
56520,
79977,
93744,
133535,
165747,
329096,
},
["Segen der Weisheit"] = {
56521,
175365,
266502,
},
["Datenscan"] = {
56523,
},
["Segen der Könige"] = {
56525,
58054,
72043,
79968,
165713,
189928,
211283,
237400,
242740,
332083,
351292,
},
["Phase Shift (Iron Colossus Battle)"] = {
56526,
},
["Erhebliche Werte"] = {
56529,
},
["Verzauberte Perle"] = {
56530,
},
["Verzauberte Träne"] = {
56531,
},
["Temple of Invention Kill Credit"] = {
56532,
},
["Temple of Winter Kill Credit"] = {
56533,
},
["Temple of Life Kill Credit"] = {
56534,
},
["Temple of Order Kill Credit"] = {
56535,
},
["Force Cast Mount Tamed Jormungar"] = {
56537,
},
["Jokkum beschwören"] = {
56541,
},
["Wretched! IsIn Fog Checker"] = {
56543,
},
["Jokkum Kill Credit"] = {
56545,
},
["Verzierte Saronitarmschienen"] = {
56549,
},
["Verzierte Saronitschulterstücke"] = {
56550,
},
["Verzierter Saronittaillenschutz"] = {
56551,
},
["Verzierte Saronitlaufschuhe"] = {
56552,
},
["Verzierte Saronitstulpen"] = {
56553,
},
["Verzierte Saronitbeinplatten"] = {
56554,
},
["Verzierte Saronithalsberge"] = {
56555,
},
["Verzierter Saronitschädelschild"] = {
56556,
},
["Forcecast Phase Shift 2: Foote Steppes"] = {
56557,
},
["Flugmaschine beschwören"] = {
56558,
196793,
196794,
},
["Rufendes Jammern"] = {
56560,
322777,
},
["Bärenflanke abschneiden"] = {
56562,
},
["Depsawn Frostborn Axemaster"] = {
56563,
},
["Forcecast Summon Frostborn Axemaster"] = {
56564,
},
["Bear Flank Master"] = {
56565,
},
["Bärenflanke erschaffen"] = {
56566,
},
["Kühlender Atem"] = {
56567,
56568,
},
["Bear Flank Fail"] = {
56569,
},
["Schnellfeuerharpune"] = {
56570,
56578,
},
["Dunkle Aura"] = {
56572,
},
["Jorkuttar locken"] = {
56573,
},
["Schneebrille für klaren Blick"] = {
56574,
},
["Verwüster bauen"] = {
56575,
},
["Eier einer wilden Glucke"] = {
56576,
},
["Flanke beschwören"] = {
56577,
},
["Klebriges Gift"] = {
56580,
59108,
},
["See Brann Bronzebeard"] = {
56582,
},
["Kombinierte Toxine"] = {
56583,
56584,
},
["Energiereserve"] = {
56585,
},
["Kleintierverwandlung"] = {
56599,
},
["Jokkum reiten"] = {
56606,
},
["Flying Machine Dummy"] = {
56607,
},
["Herangewunken"] = {
56608,
335477,
},
["Player Cast Jokkum Summon"] = {
56609,
},
["Alliance Controls Factory Phase Shift"] = {
56617,
},
["Horde Controls Factory Phase Shift"] = {
56618,
},
["Lodernde Flammen"] = {
56620,
56647,
56657,
144677,
144678,
144679,
144680,
144681,
145254,
169741,
169742,
180252,
345457,
358749,
393781,
393782,
405355,
442186,
},
["Donnerkugel"] = {
56621,
56622,
},
["Verworrene Netze"] = {
56632,
217952,
217982,
217983,
},
["Zuverlässiger Schuss"] = {
56641,
65867,
77443,
80015,
128957,
131991,
132031,
153677,
177113,
190115,
294572,
295324,
295325,
414634,
},
["Dreifachhieb"] = {
56643,
56645,
279459,
},
["Machtvoller Pilz"] = {
56648,
},
["Veranus und Thorim beschwören"] = {
56649,
},
["Player Cast Veranus Summon"] = {
56650,
},
["Flying Machine Jump Trigger"] = {
56652,
},
["Flying Machine Jump Periodic"] = {
56655,
},
["Build Demolisher (Force)"] = {
56659,
},
["Reveal Krolmir"] = {
56660,
},
["Belagerungsmaschine bauen"] = {
56661,
61408,
},
["Build Siege Vehicle (Force)"] = {
56662,
61409,
},
["Katapult bauen"] = {
56663,
},
["Build Catapult (Force)"] = {
56664,
},
["Kampfjet bauen"] = {
56665,
},
["Build Fighter Jet (Force)"] = {
56666,
},
["Bomber bauen"] = {
56667,
},
["Build Bomber (Force)"] = {
56668,
},
["Schredder bauen"] = {
56669,
},
["Build Shredder (Force)"] = {
56670,
},
["Speer von Hodir"] = {
56671,
},
["Player Mount Wyrm"] = {
56672,
},
["Wyrm bekämpfen"] = {
56673,
60863,
},
["Brann Bronzebart beschwören"] = {
56675,
},
["Yorg Sturmherz beschwören"] = {
56676,
},
["Lokens Rückstoß"] = {
56677,
},
["Argentumhimmelsklaue befehligen"] = {
56678,
},
["Ruf der Argentumhimmelsklaue"] = {
56679,
56922,
},
["Bronzebeard Reunion 1"] = {
56680,
},
["Argentumchampion"] = {
56681,
57819,
},
["Flug der Argentumhimmelsklaue"] = {
56682,
},
["Gefangenen Kreuzfahrer ergreifen"] = {
56683,
},
["Gefangenen Kreuzfahrer absetzen"] = {
56684,
},
["CSA Dummy Effect 1"] = {
56685,
},
["Zeitunterbrechung"] = {
56686,
56691,
56693,
},
["Thorims Rückstoß"] = {
56688,
},
["Griff"] = {
56689,
74633,
249274,
249721,
249812,
249813,
253677,
253678,
253686,
253687,
255323,
255324,
255325,
255326,
400672,
403009,
},
["Speerstoß"] = {
56690,
120775,
153737,
185641,
269096,
294326,
294327,
},
["Kiefer des Todes"] = {
56692,
60864,
},
["Thorims Hammer"] = {
56695,
62911,
62912,
},
["Loken - Defeat Thorim"] = {
56696,
},
["Magni Bronzebart beschwören"] = {
56697,
199587,
},
["Nergeld kontrollieren"] = {
56699,
},
["Schattensichel"] = {
56701,
56702,
59103,
59104,
91769,
},
["Wyrm Kill Credit"] = {
56703,
},
["Klauen ausweichen"] = {
56704,
},
["Kiefer auseinanderdrücken"] = {
56706,
},
["Aura der verlorenen Hoffnung"] = {
56709,
56710,
61459,
61460,
},
["Bildkanalisierung"] = {
56711,
56713,
},
["Gesundheit rauben"] = {
56715,
59114,
},
["Eisige Winde"] = {
56716,
176207,
176215,
202062,
235224,
},
["Channel Visual"] = {
56717,
},
["CSA Dummy Effect 2"] = {
56718,
},
["CSA Dummy Effect 3"] = {
56719,
},
["CSA Dummy Effect 4"] = {
56720,
},
["CSA Dummy Effect 5"] = {
56721,
},
["Bronzebeard Reunion 2"] = {
56722,
},
["Bronzebeard Reunion 3"] = {
56723,
},
["Bronzebeard Reunion 4"] = {
56724,
},
["Bronzebeard Reunion 5"] = {
56725,
},
["Nerubische Netze"] = {
56726,
},
["Arngrims Zahn"] = {
56727,
},
["Augen im Dunklen"] = {
56728,
},
["Rasender Sprung"] = {
56729,
305966,
},
["Dunkler Gegenzauber"] = {
56730,
59111,
},
["Disembodied Jormungar Kill Credit"] = {
56731,
},
["Arngrim beschwören"] = {
56732,
},
["Forcecast Bronzebeard Reunion"] = {
56734,
},
["Ping Jormungar"] = {
56738,
},
["Power Mushroom Visual"] = {
56740,
},
["Poisonous Mushroom Visual"] = {
56741,
61566,
},
["Bronzebeard Reunion Complete"] = {
56742,
},
["Alkohol trinken"] = {
56745,
58952,
91292,
451982,
1304391,
},
["Ruf der Geißel"] = {
56749,
},
["Schnee sammeln"] = {
56750,
},
["Snorri wecken"] = {
56752,
},
["Kill Credit, Seething Revenant"] = {
56754,
},
["KC toTarget Master"] = {
56755,
},
["Im Stehen einschlafen"] = {
56756,
},
["Random Knut Sleep Spell"] = {
56757,
},
["Knut Sleep Periodic"] = {
56758,
},
["Snorri beißen"] = {
56759,
},
["Trigger Swiftspear Signal"] = {
56760,
},
["Schnellspeersignal"] = {
56761,
},
["Chieftain's Totem State"] = {
56762,
},
["Riss schließen"] = {
56763,
333605,
334380,
473028,
},
["Close Rift Periodic"] = {
56764,
},
["Totem des Häuptlings abstellen"] = {
56765,
},
["Wehklagende Winde"] = {
56766,
56767,
83066,
83089,
83094,
83566,
329526,
},
["Quest Invis Tier 1"] = {
56768,
56779,
},
["Rote Raserei"] = {
56769,
},
["Wailing Winds Beam"] = {
56770,
},
["See Invis Tier 1"] = {
56771,
56780,
},
["See Invis Tier 2"] = {
56772,
},
["See Invis Tier 3"] = {
56773,
},
["See Invis Tier 4"] = {
56774,
},
["Wretched, Infect."] = {
56781,
},
["Dun Nifflelem Area Aura Master"] = {
56782,
},
["Quest Invis Tier 4"] = {
56783,
},
["Verstörten Ahnen beschwören"] = {
56784,
},
["ZP - You're a ...! (NPC) Death Scene, Spawn-in"] = {
56787,
},
["Gestohlene Eier platzieren"] = {
56788,
},
["Harpune beschwören"] = {
56789,
295404,
},
["Harpune erschaffen"] = {
56790,
389030,
},
["Zak's Flying Machine Validate"] = {
56791,
},
["Zaks Flugmaschine"] = {
56792,
},
["Gezäumte Eisschlundmatriarchin"] = {
56795,
},
["Richtiger Zeitabschnitt"] = {
56796,
},
["Incorrect Time Period"] = {
56797,
},
["Aufdeckung"] = {
56814,
130315,
134637,
150428,
155182,
160080,
168805,
210108,
221846,
256977,
376345,
},
["To Icecrown Airship (A) - Summon Vehicle"] = {
56839,
},
["To Icecrown - Airship (A) - Aura - Approach"] = {
56852,
},
["Raketenfahrzeug beschwören"] = {
56859,
56899,
},
["Sturmhuf werden"] = {
56863,
},
["Emerge State"] = {
56864,
},
["To Icecrown - Airship (A) - Aura - Approach Trigger"] = {
56865,
},
["Säule des Blitzes"] = {
56868,
},
["Drop Horn of Elemental Fury"] = {
56890,
56892,
},
["Horn des Elementarfurors"] = {
56893,
},
["Wahrsagerin des Dunkelmond-Jahrmarkts beschwören"] = {
56894,
},
["Rhinozerosstoß"] = {
56896,
},
["Sturmruf"] = {
56897,
77345,
193755,
208621,
289593,
289594,
289595,
377167,
377183,
393079,
393083,
393087,
471706,
},
["Kraft des Lehrenhammers"] = {
56900,
},
["Sieg in Tausendwinter"] = {
56902,
},
["To Icecrown - Player (A) - Aura - Dismount"] = {
56904,
},
["To Icecrown - Player - Aura (A) - Dismount Trigger"] = {
56905,
},
["Scion of Storm Beam"] = {
56906,
},
["CSA Dummy Effect Self"] = {
56913,
},
["Pyropuffer"] = {
56916,
57557,
58903,
58907,
},
["To Icecrown Airship - Teleport to Airship (A)"] = {
56917,
},
["To Icecrown - Aura - Approach Response"] = {
56918,
},
["To Icecrown - Aura - Dismount Response"] = {
56921,
},
["Cancel Command Argent Skytalon"] = {
56923,
},
["Frostschlingen"] = {
56925,
},
["Thorim Story Kill Credit"] = {
56940,
},
["Die Abrechnung beobachten"] = {
56941,
},
["Glyphe 'Orca'"] = {
56948,
},
["Glyphe 'Sterne'"] = {
56965,
114301,
},
["Glyphe 'Leuchtender Vorreiter'"] = {
57032,
89401,
126666,
},
["Despawn Signal to Hemet"] = {
57042,
},
["Hyldsmeet Force Reaction"] = {
57048,
},
["Forcecast Summon Battle Eagle"] = {
57049,
},
["Mini"] = {
57055,
},
["Torvalds Abschreckung"] = {
57057,
},
["Arkanmagnetismus"] = {
57063,
},
["Landmine Knockback Achievement"] = {
57064,
},
["Cosmetic - Fire Beam Mammoth"] = {
57068,
},
["Cosmetic - Fire Beam Snake"] = {
57071,
},
["Cosmetic - Fire Beam Elemental"] = {
57072,
},
["Hinterhältiges Netz"] = {
57089,
},
["Landmine Knockback Achievement Aura"] = {
57099,
},
["Flammenschild"] = {
57108,
75563,
75926,
99687,
99691,
100060,
131666,
169665,
209109,
209592,
397387,
470643,
},
["Serpentine"] = {
57118,
},
["Explosion des Lebens"] = {
57143,
},
["Glyphe 'Spuk'"] = {
57209,
58640,
},
["Glyphe 'Widerwärtige Menagerie'"] = {
57224,
58642,
},
["Remove Mushroom Power"] = {
57283,
},
["Zerschmetterte Augen"] = {
57290,
},
["Fürstenkartenset"] = {
57310,
57311,
57312,
57313,
57314,
57315,
57316,
57317,
},
["Trigger Test"] = {
57323,
209108,
},
["Horn des Winters"] = {
57330,
79891,
165762,
224678,
362079,
1229709,
1230243,
},
["Dunkelmond-Karte: Grandeur"] = {
57345,
},
["Zurückholen"] = {
57347,
57380,
134070,
},
["Trägt eine RG-GG"] = {
57348,
296054,
},
["RG-GG fallenlassen"] = {
57349,
},
["Illusionäre Barriere"] = {
57350,
},
["Berserker!"] = {
57351,
60196,
},
["Dunkelmond-Karte: Tod"] = {
57352,
60203,
},
["Erbschafts-Erfahrungsbonus +10%"] = {
57353,
},
["Landminen"] = {
57375,
},
["Geißelung"] = {
57377,
227854,
323654,
337052,
345316,
345569,
349939,
384631,
394757,
394758,
440334,
1242604,
},
["Trägt eine ALM"] = {
57378,
},
["ALM fallenlassen"] = {
57379,
},
["Unvergänglicher Schmerz"] = {
57381,
},
["Argentumkanone"] = {
57382,
57385,
},
["Argentumkanonenangriff"] = {
57383,
57387,
57542,
},
["55-Meter-Blase"] = {
57384,
},
["Tierhappen"] = {
57388,
57435,
},
["Verzweifelter Schlag"] = {
57395,
213962,
265754,
271768,
},
["Fischmahl"] = {
57397,
57423,
57426,
},
["Transparent"] = {
57400,
},
["Protodrache von Njorndar"] = {
57401,
},
["Protodrache von Jotunheim"] = {
57402,
},
["Außerhalb von Jotunheim!"] = {
57404,
57611,
},
["Sturmwolke"] = {
57408,
57411,
62797,
65123,
65133,
83003,
83004,
92310,
135234,
135235,
136340,
136345,
136419,
136420,
136421,
136425,
137657,
137669,
139900,
139901,
213239,
213240,
414538,
414541,
414542,
414548,
1241131,
1241132,
1241133,
1241134,
},
["Last Line Fail"] = {
57409,
},
["Last Line Success"] = {
57410,
},
["Bombe der Abrechnung"] = {
57412,
57414,
},
["Unruhiger Traum"] = {
57413,
},
["Die Abrechnung"] = {
57415,
},
["Immun gegen Benommenheit"] = {
57416,
},
["To Icecrown Airship - Teleport to Airship (H)"] = {
57417,
},
["To Icecrown Airship (H) - Summon Vehicle"] = {
57418,
},
["To Icecrown - Player (H) - Aura - Dismount"] = {
57419,
},
["Icecrown - Player - Aura (H) - Dismount Trigger"] = {
57420,
},
["Nordischer Eintopf"] = {
57421,
57582,
},
["To Icecrown - Airship (H) - Aura - Approach Trigger"] = {
57422,
},
["To Icecrown - Airship (H) - Aura - Approach"] = {
57424,
},
["Transmutieren: Polarlichtdiamant"] = {
57425,
},
["Transmutieren: Erdringdiamant"] = {
57427,
},
["Statisches Feld beschwören"] = {
57431,
},
["Arkaner Puls"] = {
57432,
260364,
260369,
277500,
423607,
1241462,
1243460,
1295977,
},
["Würziger Brathering"] = {
57433,
},
["Rhinoziöses Wurmsteak"] = {
57434,
},
["Herzhaftes Rhinozeros"] = {
57436,
},
["Bombenschnapper"] = {
57437,
},
["Schwarzgebratenes Worgsteak"] = {
57438,
},
["Sepiasteak"] = {
57439,
},
["Gewürzte Mammutleckereien"] = {
57440,
},
["Geschwärzte Drachenflosse"] = {
57441,
},
["Drachenflossenfilet"] = {
57442,
},
["Fährtenlesersnacks"] = {
57443,
},
["Summon Main Mammoth Meat"] = {
57444,
},
["Cosmetic - Spike State"] = {
57446,
},
["Erfrierung"] = {
57455,
57456,
61572,
68246,
72004,
72120,
198120,
198121,
201957,
212647,
220107,
227592,
378756,
378760,
395797,
470208,
1248825,
1263716,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran"] = {
57460,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran Trigger"] = {
57461,
},
["Sapper Charge Periodic"] = {
57462,
},
["Tollen"] = {
57468,
},
["Vile Like Fire!: Spread the Fire"] = {
57469,
},
["Sapper Charge Trigger"] = {
57471,
},
["To Icecrown - Frost Wyrm - Attack"] = {
57474,
},
["To Icecrown - Frost Wyrm - Summon"] = {
57476,
},
["To Icecrown - Frost Wyrm - Attack Aura"] = {
57478,
},
["To Icecrown - Frost Wyrm - Attack Aura Trigger"] = {
57479,
},
["Kinetischer Strahl"] = {
57480,
},
["Sturmböe"] = {
57481,
57486,
57487,
57488,
181689,
182552,
182560,
382171,
383944,
383951,
},
["Die Nackte Bombe"] = {
57489,
},
["Bibliothekarsruhe"] = {
57490,
},
["Flammentsunami"] = {
57491,
60241,
76430,
},
["Flame Tsunami Damage Aura"] = {
57492,
76431,
},
["Flame Tsunami Visual"] = {
57494,
},
["Wahnsinn"] = {
57496,
57508,
57509,
57510,
57511,
57512,
82812,
95809,
139381,
139382,
175714,
175828,
175829,
175831,
188541,
190669,
194251,
201041,
255612,
305131,
305132,
305133,
305135,
305137,
305139,
311034,
312380,
312678,
324660,
397527,
466821,
472320,
472440,
472443,
472507,
472518,
472713,
472766,
1266768,
1269544,
},
["To Icecrown Airship - Frost Wyrm - Waiting to Summon - Aura"] = {
57498,
},
["Summon Twisted Visage (Phase 1)"] = {
57500,
},
["Summon Twisted Visage (Phase 2)"] = {
57501,
},
["Summon Twisted Visage (Phase 3)"] = {
57502,
},
["Summon Twisted Visage (Phase 4)"] = {
57503,
},
["Summon Twisted Visage (Phase 5)"] = {
57504,
},
["Summon Twisted Visage Spawn"] = {
57506,
59982,
},
["Summon Twisted Visage Spawn Effect"] = {
57507,
},
["Aus unruhigen Träumen erwachen"] = {
57515,
57517,
},
["Elender Zombieheiler"] = {
57523,
},
["Metanoia"] = {
57524,
},
["To Icecrown - Frost Wyrm - Retreat Aura"] = {
57525,
},
["Lurch! Immunity Effect"] = {
57526,
},
["To Icecrown - Frost Wyrm - Retreat Aura Trigger"] = {
57527,
},
["Nightmare Figment Mirror Image"] = {
57528,
},
["Nightmare Figment Mirror Image Forcecast"] = {
57530,
},
["Auge von Acherus"] = {
57532,
},
["Portal: Mondlichtung"] = {
57535,
},
["Forcecast Portal: Moonglade"] = {
57536,
},
["Abgetrennte Essenz"] = {
57537,
71906,
},
["Wahnsinnsschalter"] = {
57538,
},
["Portal: Return from Moonglade Effect"] = {
57539,
},
["Portal: Rückkehr von der Mondlichtung"] = {
57541,
},
["Cosmetic - SpecialUnarmed"] = {
57543,
370716,
},
["Großes Böses vertreiben"] = {
57546,
},
["Berührung der Val'kyr"] = {
57547,
57548,
67892,
288998,
289051,
},
["Tirion Aggro"] = {
57549,
57550,
},
["Twisted Visage Visual Passive"] = {
57551,
},
["Cosmetic - Channel Omni (Cast)"] = {
57552,
},
["Voltarus entkommen"] = {
57553,
},
["To Icecrown Airship - Teleport to Airship (A) Force Player to Cast"] = {
57554,
},
["Twisted Visage Death Visual"] = {
57555,
},
["To Icecrown Airship - Teleport to Airship (H) Force Player to Cast"] = {
57556,
},
["Wahnsinn entfernen"] = {
57558,
63122,
},
["Wirbelsturmaura"] = {
57560,
},
["Insanity Channel Visual"] = {
57561,
},
["Argent Vanguard Chapter II"] = {
57569,
},
["Schattenodem"] = {
57570,
59126,
80213,
92173,
122752,
},
["Lavastoß"] = {
57571,
57572,
57578,
57591,
57697,
74852,
74906,
76134,
76135,
76156,
76385,
80601,
81884,
82536,
98276,
98489,
98491,
126934,
},
["Argentumkanonier"] = {
57573,
},
["Turm zerstört"] = {
57575,
59136,
},
["Blitzinfusion"] = {
57580,
381935,
},
["Icecrown Airship - H - Attack - 03 Cannon Fire"] = {
57583,
},
["Gebäude reparieren"] = {
57586,
57592,
},
["Distanzwaffe stehlen"] = {
57587,
57590,
},
["Rubinblütenaura"] = {
57588,
},
["Copy Ranged Weapon"] = {
57593,
57594,
},
["Zerfleischen!"] = {
57596,
322775,
357860,
},
["Dahlias Tränen beschwören"] = {
57597,
},
["Cyclone Aura 2"] = {
57598,
58964,
},
["Den Kern starten"] = {
57608,
},
["Icecrown Airship - N - Attack - Target Smoking Aura"] = {
57613,
},
["Wasserschrecken besitzen"] = {
57615,
},
["Eisspitzengift"] = {
57617,
},
["Zwielichtverschiebung"] = {
57620,
57874,
61187,
61190,
75328,
85556,
86202,
86293,
86360,
88436,
89684,
92850,
93051,
93053,
93064,
106368,
106369,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire"] = {
57625,
},
["Portal Visual"] = {
57630,
57872,
79754,
82847,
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
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Evens"] = {
57632,
},
["Magma"] = {
57634,
81114,
81118,
97151,
98472,
99907,
101619,
101819,
108773,
152343,
1239177,
1241095,
1241096,
1241098,
1241099,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Odds"] = {
57637,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - All"] = {
57638,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Random"] = {
57639,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57642,
},
["Schüssel mit Äpfeln aus Dalaran erschaffen"] = {
57651,
},
["Schüssel mit Äpfeln aus Dalaran"] = {
57653,
},
["Portal: Moonglade Effect"] = {
57654,
},
["Totem des Ingrimms"] = {
57658,
63283,
204330,
208963,
208964,
460697,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single Start A"] = {
57659,
},
["The Art of Being a Water Terror: Mod Health Regen %"] = {
57664,
},
["Forcecast Portal: Return from Moonglade"] = {
57670,
},
["The Art of Being a Water Terror: Quest Complete Script Effect"] = {
57671,
},
["Schicksalsrune der schändlichen Absichten"] = {
57672,
},
["Argent Vanguard Chapter I"] = {
57673,
},
["Argent Vanguard Chapter III"] = {
57674,
},
["Argent Vanguard Chapter IV"] = {
57675,
},
["Emerald Acorn Effect"] = {
57678,
},
["Breath of Alexstrasza Effect"] = {
57679,
},
["Forcecast Breath of Alexstrasza"] = {
57680,
},
["Breath of Alexstrasza Flowers"] = {
57681,
},
["Chapter III Periodic Trigger"] = {
57682,
},
["Energieerfüllter Pilzhackbraten"] = {
57686,
},
["Teleportation Portal Visual"] = {
57687,
},
["Fokussierte Wut"] = {
57688,
57689,
207982,
},
["Jägertinte"] = {
57703,
},
["Löwentinte"] = {
57704,
},
["Morgensterntinte"] = {
57706,
},
["Jadefeuertinte"] = {
57707,
},
["Königstinte"] = {
57708,
},
["Firmamenttinte"] = {
57709,
},
["Feuertinte"] = {
57710,
},
["Perlmutttinte"] = {
57711,
},
["Himmelstinte"] = {
57712,
},
["Astraltinte"] = {
57713,
},
["Dunkelflammentinte"] = {
57714,
},
["Meerestinte"] = {
57715,
},
["Schneegestöbertinte"] = {
57716,
},
["Harpoon Loot Sparkles"] = {
57718,
},
["Sättigung"] = {
57724,
192423,
299863,
336650,
375330,
463981,
},
["Icecrown Airship - A - Attack - Alert Aura"] = {
57726,
},
["Schicksalsrune der flinken Füße"] = {
57727,
},
["Wein- und Käseplatte"] = {
57729,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire"] = {
57730,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - All"] = {
57732,
},
["Drakonisches Rasen"] = {
57733,
58942,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Random"] = {
57734,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Odds"] = {
57735,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Evens"] = {
57736,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57737,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single Start A"] = {
57738,
},
["Icecrown Airship - H - Attack - Alert Aura"] = {
57739,
},
["Vergeltende Wut"] = {
57742,
},
["A'dal beschwören"] = {
57746,
},
["Bridenbrads Geist beschwören"] = {
57747,
},
["Flame Orb Periodic"] = {
57750,
58937,
},
["Klammenkugel beschwören"] = {
57752,
},
["Flammenkugel herbeizaubern"] = {
57753,
},
["Heldenhafter Wurf"] = {
57755,
134967,
174529,
187895,
191523,
267801,
311696,
457977,
},
["Korb mit Senfwürstchen"] = {
57760,
},
["Hover (Anim Override)"] = {
57764,
},
["Gemüseeintopf"] = {
57768,
},
["Lichtstrahl"] = {
57772,
114382,
154150,
179147,
179171,
193476,
286147,
334360,
1224345,
1233876,
1287905,
},
["Summon Light Bunny"] = {
57773,
},
["M'ori beschwören"] = {
57782,
},
["K'uri beschwören"] = {
57786,
},
["Forcecast Bridenbrad Ascension"] = {
57787,
},
["Zwielichtkanalisierung"] = {
57797,
78198,
88113,
293044,
},
["Icecrown Airship - N - Attack - Target Knockback Pulse"] = {
57800,
},
["Aktivierung des Kontrollkristalls"] = {
57804,
},
["Weihwasser versprenkeln"] = {
57806,
},
["Befreite Kreuzfahrerseele"] = {
57808,
},
["Vrykul Drakerider Death"] = {
57809,
},
["Icecrown Airship - N - Attack - Target Fire Aura"] = {
57816,
},
["Hat Wappenrock"] = {
57818,
},
["Champion der Schwarzen Klinge"] = {
57820,
},
["Champion der Kirin Tor"] = {
57821,
138636,
},
["Champion des Wyrmruhtempels"] = {
57822,
},
["Icecrown Airship - N - Attack - Cannoneer - Work on Cannon"] = {
57824,
},
["Icecrown Airship - H - Attack - Forward Cannon Fire"] = {
57828,
},
["Gabe des Zwielichts"] = {
57835,
58766,
},
["Summoning Channel"] = {
57836,
},
["Sukkubustransformation"] = {
57837,
},
["Force Cast Summon Skeletal Constructor"] = {
57838,
},
["Skelettkonstrukteur beschwören"] = {
57839,
},
["Mojoverstärkter Feuerzauberschutz"] = {
57843,
},
["Dunkelwassermuschel"] = {
57844,
},
["Icecrown Airship - A - Attack - Cannon Ball Drop"] = {
57848,
},
["Altar zerstören"] = {
57852,
1251022,
},
["Stab des Meisterbeschwörers"] = {
57853,
},
["Zu den Hallen der Blitze teleportieren"] = {
57859,
57860,
},
["Rhunoks Brüllen"] = {
57861,
},
["Glyphe 'Kleinere Proportionen'"] = {
57870,
58301,
},
["Icecrown Airship - H - Attack - 02 Cannon Fire at Shield"] = {
57871,
},
["Sprungeffekt"] = {
57883,
},
["Through the Eye: Kill Credit to Master"] = {
57884,
},
["Through the Eye: Summon Image of a Shadow Cultist"] = {
57885,
},
["Defense System Spawn Effect"] = {
57886,
},
["Defense System Visual"] = {
57887,
},
["Through the Eye: Eye of the Lich King Gossip Force Cast"] = {
57888,
},
["Das Auge des Lichkönigs nutzen"] = {
57889,
},
["Through the Eye: Summon Image of Vardmadra"] = {
57891,
},
["Kleinere Proportionen"] = {
57894,
58188,
},
["Dummy Gate"] = {
57895,
},
["Portal: Tal der Echos"] = {
57896,
57897,
},
["Portal zum Tal der Echos"] = {
57899,
},
["Gift of the Naaru Visual"] = {
57901,
163439,
},
["Kriegshorn von Acherus"] = {
57906,
},
["Stoff beflecken"] = {
57908,
},
["Ghul beschwören"] = {
57913,
70617,
100894,
101198,
101200,
150736,
150739,
150740,
245067,
245168,
},
["Create Cloth AICast"] = {
57914,
},
["Stoff erschaffen"] = {
57915,
257992,
},
["Lehrenhammer abstimmen"] = {
57923,
57939,
},
["Ghost Visual"] = {
57932,
154755,
165094,
},
["Schurkenhandel"] = {
57934,
59628,
70804,
212059,
212155,
221630,
1224098,
},
["Qual des Zwielichts"] = {
57935,
57938,
57948,
57988,
58835,
58853,
},
["Essenz von Tausendwinter"] = {
57940,
58045,
},
["Erhöhter Schaden 1"] = {
57943,
},
["Erhöhter Schaden 3"] = {
57944,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Schaudern"] = {
57949,
57951,
57952,
59978,
59979,
},
["Icecrown Airship - N - Attack - 03b Cannon Explosion"] = {
57953,
},
["Glyphe 'Himmelsfeuer'"] = {
57954,
58316,
},
["Kugel des Todesblicks platzieren"] = {
57957,
},
["Planare Anomalien"] = {
57959,
57963,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Planar Anomaly Aggro"] = {
57971,
},
["Planarer Schlag"] = {
57976,
},
["Glyphe 'Schwingen der Vergeltung'"] = {
57979,
58312,
},
["Ketten der linken Hand"] = {
57980,
329760,
},
["Ketten der rechten Hand"] = {
57983,
329761,
},
["Glyphe 'Untote fesseln'"] = {
57986,
58320,
},
["Tod des Schattengeists"] = {
57989,
},
["Portal Periodic"] = {
58008,
201901,
},
["Portalkanalisierung"] = {
58012,
187028,
187029,
202268,
299303,
},
["Gesegnetes Banner platzieren"] = {
58013,
},
["Scourge Package Visual"] = {
58016,
58020,
58022,
58023,
69703,
443887,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - A - Attack - 02b Cannon Explosion, Shield"] = {
58024,
},
["Segen des Kreuzzugs"] = {
58026,
60597,
},
["Zwielichtwelpe beschwören"] = {
58035,
},
["Abscheuliches Spukseil"] = {
58036,
},
["Geschmeidigen Pirscher kontrollieren"] = {
58037,
},
["Türsiegel zerstören"] = {
58040,
202708,
},
["Treasure Sparkle"] = {
58042,
},
["Mannschaft beschwören"] = {
58046,
},
["Steinmetz beschwören"] = {
58047,
58048,
58049,
58050,
},
["Geißelpaket beschwören"] = {
58051,
69690,
443886,
},
["Knappen beschwören"] = {
58052,
},
["Forcecast Summon Rocket (Alliance)"] = {
58061,
},
["Forcecast Summon Rocket (Horde)"] = {
58062,
},
["Despawn Crew"] = {
58064,
},
["Dalaranmuschelsuppe"] = {
58065,
},
["Blutrotes Nephritamulett"] = {
58069,
},
["Zirkel beschwören"] = {
58071,
58072,
},
["Leuchtende Elfenbeinfigur"] = {
58073,
},
["Tückische Sonnenbrosche"] = {
58074,
},
["Aufwändige Knochenfigur"] = {
58075,
},
["Helles Rüstungsrelikt"] = {
58076,
},
["Veränderliche Sonnenkuriosität"] = {
58077,
},
["Kilroggs Gerissenheit"] = {
58081,
},
["Eye of Kilrogg (DND)"] = {
58083,
},
["Sieg am Kreuzfahrerturm"] = {
58084,
},
["Gezackte Splitter einschmelzen"] = {
58085,
},
["Glyphe 'Seelenbrunnen'"] = {
58094,
58341,
},
["Glyphe 'Klaffende Wunde'"] = {
58099,
58345,
},
["Spukkette"] = {
58103,
},
["Glyphe 'Mächtiger Sieg'"] = {
58104,
58347,
},
["Shadrons Macht"] = {
58105,
},
["Forcecast: Control Lithe Stalker"] = {
58106,
},
["Flickens Kette"] = {
58108,
},
["Crates Kill Credit"] = {
58109,
},
["Bedrohungspuls"] = {
58110,
58111,
58113,
58114,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["Wunderschöne Chalzedonhalskette"] = {
58115,
},
["Force Reaction: Scourge"] = {
58117,
},
["Flickens Rache"] = {
58118,
},
["Geist Control End"] = {
58119,
},
["Geist Control Start"] = {
58120,
},
["Summon Player Mirror"] = {
58122,
},
["Despawn Player Mirror"] = {
58123,
},
["Mal'Ganis Kill Credit"] = {
58124,
},
["Inschrift der hohen Disziplin"] = {
58126,
},
["Inschrift der Frostklinge"] = {
58128,
},
["Inschrift der Könige"] = {
58129,
},
["Glyphe 'Spektralwolf'"] = {
58135,
58332,
},
["Die Phase der Fleischwerke"] = {
58139,
},
["Kristallene Citrinhalskette"] = {
58141,
},
["Kristallenes Chalzedonamulett"] = {
58142,
},
["Erdschattenring"] = {
58143,
},
["Nephritring des Tötens"] = {
58144,
},
["Steinwachenband"] = {
58145,
},
["Schattenmachtring"] = {
58146,
},
["Ring der irdenen Macht"] = {
58147,
},
["Ring der scharlachroten Schatten"] = {
58148,
},
["Windfeuerband"] = {
58149,
},
["Ring der nordischen Tränen"] = {
58150,
},
["Geschmeidigen Pirscher unterwerfen"] = {
58151,
},
["Unheiliges Licht"] = {
58153,
},
["Hammer der Ungerechtigkeit"] = {
58154,
},
["Solarians Anmut"] = {
58157,
},
["Ursolchamäleon"] = {
58158,
},
["Jaggalmuschel"] = {
58160,
},
["Großmaulmuschel"] = {
58165,
},
["Wintergrasp PvP Drop - 5 Stack"] = {
58167,
},
["Dickschalenmuschel"] = {
58168,
},
["Wintergrasp PvP Drop - 6 Stack"] = {
58169,
},
["Kleine rankenfüßige Muschel"] = {
58172,
},
["Wintergrasp PvP Drop - 7 Stack"] = {
58174,
},
["Wintergrasp PvP Drop - 8 Stack"] = {
58175,
},
["Wintergrasp PvP Drop - 9 Stack"] = {
58176,
},
["Wintergrasp PvP Drop - 10 Stack"] = {
58177,
},
["CSA Dummy Effect (25 yards)"] = {
58178,
},
["Frostworg Kill Credit 02"] = {
58183,
},
["Frost Giant Kill Credit 02"] = {
58184,
},
["Übertragene Macht"] = {
58187,
58270,
},
["Geist Return Kill Credit"] = {
58190,
},
["Wappenrock des Meisters der Lehren erschaffen"] = {
58194,
},
["Malykriss Icy Lookout Pulse"] = {
58195,
},
["Malykriss Altar of Sacrifice Pulse"] = {
58196,
},
["Malykriss Runeworks Pulse"] = {
58197,
},
["Malykriss Blood Forge Pulse"] = {
58198,
},
["Eisenkette"] = {
58203,
},
["LK Intro VO"] = {
58204,
58205,
},
["Scourge Bomb Dragging Aura"] = {
58206,
},
["Lich King VO Blocker"] = {
58207,
},
["LichKingDK001"] = {
58208,
},
["LichKingDK002"] = {
58209,
},
["LichKingDK003"] = {
58210,
},
["LichKingDK004"] = {
58211,
},
["LichKingDK005"] = {
58212,
},
["LichKingDK006"] = {
58213,
},
["LichKingDK007"] = {
58214,
},
["LichKingDK008"] = {
58215,
},
["LichKingDK009"] = {
58216,
},
["LichKingDK010"] = {
58217,
},
["LichKingDK011"] = {
58218,
},
["LichKingDK012"] = {
58219,
},
["LichKingDK013"] = {
58220,
},
["LichKingDK014"] = {
58221,
},
["LichKingDK015"] = {
58222,
},
["LichKingDK016"] = {
58223,
},
["Wappenrock des Entdeckers erschaffen"] = {
58224,
},
["Scourge Bomb Trigger"] = {
58225,
},
["Scourge Bomb Aura"] = {
58226,
},
["Wappenrock der rohen Gewalt erschaffen"] = {
58230,
},
["Explodierende Monstrosität"] = {
58231,
},
["Schwingen der Vergeltung"] = {
58244,
140331,
},
["Himmelsfeuer"] = {
58247,
99069,
115995,
},
["Spektralwolf"] = {
58261,
92232,
160942,
173883,
173891,
174572,
},
["Gesammelte Magie"] = {
58268,
},
["Eishautsteinform"] = {
58269,
},
["Seelenbrunnen"] = {
58275,
154507,
154509,
154510,
167291,
167296,
167305,
308427,
335542,
337793,
1247178,
},
["Mächtiger Sieg"] = {
58281,
},
["Heben"] = {
58282,
81020,
82617,
83368,
83386,
85257,
91314,
162083,
211421,
280646,
287718,
386543,
419911,
424527,
445460,
1225014,
1233793,
1311785,
},
["Gargoyleexplosion"] = {
58285,
186068,
},
["Glyphe 'Ursolchamäleon'"] = {
58287,
107059,
},
["Schildstörung"] = {
58291,
},
["Icecrown Airship - H - Shield Caster Aura"] = {
58292,
},
["Flight - To Icecrown Airship (A) - Force Cast - Summon Vehicle"] = {
58349,
},
["To Icecrown Airship (N) - Force Response - Salute (1. Target)"] = {
58350,
},
["Flight - To Icecrown Airship (H) - Force Cast - Summon Vehicle"] = {
58352,
},
["Kapitel V"] = {
58354,
},
["Banshee's Revenge: Summon Lady Nightswood"] = {
58359,
},
["Kürzlich getötet"] = {
58371,
},
["Pat's Glyph Eraser"] = {
58401,
},
["Patchwerk Credit"] = {
58416,
},
["Portal nach Orgrimmar"] = {
58418,
58419,
59064,
60900,
60901,
60904,
332477,
349553,
370494,
393379,
1279697,
1282338,
},
["Portal nach Sturmwind"] = {
58420,
58421,
59065,
60898,
332489,
370479,
393380,
412891,
433013,
467278,
467279,
},
["Unerbittliche Stöße"] = {
58423,
98440,
},
["Amok"] = {
58426,
58427,
},
["Shandaral Visual State"] = {
58429,
},
["Schneefall Lager"] = {
58441,
},
["Luftiges Silberbräu"] = {
58442,
58443,
},
["Worgzahn Hafermehlstarkbier"] = {
58444,
58445,
},
["Drachenfeuer Chilibier"] = {
58446,
58447,
58454,
},
["Brutaler Stoß"] = {
58460,
88188,
107567,
176152,
},
["Gigantisches Festmahl"] = {
58465,
58466,
58527,
},
["Mehr als satt"] = {
58468,
},
["Arkane Ermächtigung"] = {
58469,
220094,
263941,
276741,
290532,
290579,
298375,
382554,
382558,
382591,
474407,
1254550,
},
["Taktisches Blinzeln"] = {
58470,
69584,
},
["Rolle der Beweglichkeit"] = {
58472,
},
["Rolle der Beweglichkeit II"] = {
58473,
},
["Kleines Festmahl"] = {
58474,
58475,
58528,
},
["Rolle der Beweglichkeit III"] = {
58476,
},
["Rolle der Beweglichkeit IV"] = {
58478,
},
["Beinah satt"] = {
58479,
},
["Rolle der Beweglichkeit V"] = {
58480,
},
["Rolle der Beweglichkeit VI"] = {
58481,
},
["Rolle der Beweglichkeit VII"] = {
58482,
},
["Rolle der Beweglichkeit VIII"] = {
58483,
},
["Rolle der Stärke"] = {
58484,
},
["Rolle der Stärke II"] = {
58485,
},
["Rolle der Stärke III"] = {
58486,
},
["Rolle der Stärke IV"] = {
58487,
},
["Rolle der Stärke V"] = {
58488,
},
["Rolle der Stärke VI"] = {
58489,
},
["Rolle der Stärke VII"] = {
58490,
},
["Rolle der Stärke VIII"] = {
58491,
},
["Wilder Titanring"] = {
58492,
},
["Irokesiert!"] = {
58493,
69285,
},
["Wintergrasp Defeat"] = {
58494,
},
["Traurig"] = {
58496,
125036,
125258,
226032,
},
["Schlägt Heb'Jins Trommel"] = {
58498,
},
["Glücklich"] = {
58499,
},
["Verärgert"] = {
58500,
118429,
118433,
123936,
131910,
156720,
160248,
},
["Eiserner Flachmann"] = {
58501,
},
["Verängstigt"] = {
58502,
221147,
276948,
290022,
294931,
294933,
389099,
432663,
466943,
466945,
1271282,
1271286,
},
["Peinigender Schlag"] = {
58504,
},
["Wildes Titanband"] = {
58507,
},
["Seitlicher Prankenhieb"] = {
58508,
},
["Rotten Apple Toss"] = {
58509,
},
["Magieverlangsamung"] = {
58510,
},
["Aroma des verfaulten Apfels"] = {
58511,
},
["Leckeres Törtchen"] = {
58512,
},
["Rotten Banana Toss"] = {
58513,
},
["Aroma einer verfaulten Banane"] = {
58514,
},
["Ahn'kahet Brazier Kill Credit"] = {
58518,
},
["Mammut von letzter Woche"] = {
58521,
},
["Ahn'kahet Brazier Effect"] = {
58522,
},
["Schlechte Muscheln"] = {
58523,
194983,
195040,
},
["Eidolonwächter kontrollieren"] = {
58524,
},
["Geisterhering"] = {
58525,
},
["Azurbindungen"] = {
58526,
},
["Rückkehr nach Sturmwind"] = {
58530,
58533,
},
["Tieffrieren"] = {
58534,
60511,
61224,
70380,
70381,
73986,
79130,
79465,
81429,
82107,
82140,
88000,
162614,
176278,
247680,
247683,
247684,
247685,
336977,
341936,
341937,
354629,
354631,
354635,
354638,
354639,
361158,
389492,
389587,
389762,
390258,
390322,
391026,
391035,
391068,
},
["Leiche einer Wache"] = {
58539,
},
["Eidolongefängnis"] = {
58540,
},
["Phasensprung"] = {
58541,
1242410,
1242414,
1242421,
1242432,
},
["Phasenwanderung"] = {
58543,
},
["Eiermarkierer"] = {
58547,
},
["Astral"] = {
58548,
163671,
},
["Rückkehr nach Orgrimmar"] = {
58551,
58552,
60699,
},
["Ehrenhaft"] = {
58553,
},
["Lok-Regar"] = {
58554,
},
["Große Ehre"] = {
58555,
58556,
58557,
},
["Lok-Narash!"] = {
58558,
460558,
},
["Lok'tar"] = {
58559,
},
["Lok'tar ogar!"] = {
58560,
},
["Stolzbrecher"] = {
58561,
},
["Hungernden Seuchenhund füttern"] = {
58562,
},
["Ruhelosen Aufklärer töten"] = {
58563,
},
["Feed Hungering Plaguehound Credit"] = {
58564,
},
["Mystischer Foliant"] = {
58565,
},
["Force Cast Summon Burning Skeleton"] = {
58566,
},
["Brennendes Skelett"] = {
58569,
},
["Angezogene Magie"] = {
58592,
},
["Skeleton Check"] = {
58593,
},
["Skeleton Check Master"] = {
58594,
},
["Monstrositätenexplosion"] = {
58596,
},
["Abom Credit"] = {
58599,
},
["Eingeschränkte Flugzone"] = {
58600,
83100,
91604,
},
["Remove Flight Auras"] = {
58601,
},
["Trigger Abom Credit to Master"] = {
58602,
},
["Selbstfesselung"] = {
58606,
},
["Brutaler Netherdrache"] = {
58615,
},
["Glyphe 'Eisketten'"] = {
58621,
},
["Zum Tausendwintersee teleportieren"] = {
58622,
58632,
58633,
58681,
59096,
},
["Verderbte Verjüngung"] = {
58624,
},
["Olakins Fackel"] = {
58641,
444035,
444036,
},
["Summon Void Sentry Ball"] = {
58650,
},
["Seuchenkristall verbannen"] = {
58658,
},
["Banish Scourge Crystal Trigger"] = {
58662,
},
["Shade Control End"] = {
58664,
},
["Forcecast: Control Eidolon Watcher"] = {
58665,
},
["Leyfluch"] = {
58667,
},
["Cyanigosas Verwandlung"] = {
58668,
},
["Feed Hungering Plaguehound Credit Trigger"] = {
58674,
},
["Felssplitter"] = {
58678,
58689,
58692,
58695,
58696,
58941,
60883,
60884,
86771,
393306,
458672,
458673,
},
["Hatch Eggs Effect"] = {
58685,
59190,
},
["Unkontrollierbare Energie"] = {
58688,
59281,
229571,
232687,
382630,
383685,
383687,
},
["Besessener Angriffsskelettgreif"] = {
58698,
},
["Spuk"] = {
58707,
219157,
219158,
219160,
},
["Shield Visual"] = {
58712,
94588,
198138,
},
["Widerwärtige Menagerie"] = {
58723,
},
["Geistige Immunität"] = {
58729,
95332,
},
["Permanent Feign Death (Freeze Jumpend)"] = {
58768,
},
["Einfach unglaublich"] = {
58783,
},
["Permanent Feign Death (Drowned Anim)"] = {
58806,
},
["Ghoul Aura"] = {
58812,
},
["Waisenkind läuft herum"] = {
58818,
},
["Beschwörung des Zwielichtwelpen von Sartharion"] = {
58826,
},
["Inherit Master's Threat List"] = {
58838,
},
["Plattformkanal zerstören"] = {
58842,
},
["Fluch des verdorbenen Fleisches"] = {
58845,
},
["Green Cultist Beam"] = {
58847,
},
["Kreuzfahrer Olakin reanimieren"] = {
58856,
},
["Icecrown Airship - A - Shield Caster Aura"] = {
58860,
},
["Phase Shift 2: Malykriss"] = {
58863,
},
["Phase Shift 1: Malykriss"] = {
58865,
},
["Phase Shift 2: Icecrown Citadel"] = {
58866,
},
["Geistersprung"] = {
58867,
195582,
385412,
385434,
385825,
},
["Endloser Manatrank"] = {
58868,
},
["Phase Shift 1: Weeping Quarry"] = {
58869,
},
["Endloser Heiltrank"] = {
58871,
},
["Geisterpfoten"] = {
58875,
58876,
441574,
441576,
441577,
441578,
},
["Geisterjagd"] = {
58877,
58879,
},
["Piss off Enemy, Far"] = {
58895,
},
["Piss off Enemy Timer, Far"] = {
58897,
},
["Tränen der Qual"] = {
58901,
58904,
},
["Echos der Vergangenheit"] = {
58902,
61623,
61624,
1263572,
},
["Angreiferschmettern"] = {
58905,
},
["Creature - Yogg-Saron Whisper"] = {
58906,
58908,
58909,
58910,
},
["Der verlorene Anführer"] = {
58911,
},
["Todessturm"] = {
58912,
},
["Seelenspalter"] = {
58913,
179406,
195574,
223630,
228477,
228478,
247410,
321021,
387502,
},
["Geschenk des Lichkönigs"] = {
58915,
58916,
},
["Diener aufzehren"] = {
58917,
58919,
},
["Post-Wrath Gate Invisibility Detect"] = {
58918,
},
["Horde Quest Aura"] = {
58922,
},
["Use Wrench"] = {
58925,
171989,
},
["Cosmetic - Custom 02 State (Self)"] = {
58930,
},
["Post-Wrath Gate Phase"] = {
58932,
},
["Hat das volle Sonnenwendset"] = {
58933,
},
["Despawn Dying NPC"] = {
58935,
},
["Darion Mograine beschwören"] = {
58939,
221764,
325165,
325166,
},
["Voodoocapoeira"] = {
58943,
},
["Hate Dummy"] = {
58945,
},
["Hassaura"] = {
58946,
},
["Morbidus reiten"] = {
58949,
},
["Titanring der Frostwache"] = {
58954,
},
["Alliance Quest Aura"] = {
58955,
},
["Anwesenheit des Meisters"] = {
58958,
},
["Despawn Dying Soldier"] = {
58959,
},
["Zerschmetternder Sprung"] = {
58960,
58963,
58974,
60894,
60895,
68506,
68507,
68508,
108474,
108479,
135003,
135005,
135006,
150745,
150746,
150751,
150818,
151270,
152176,
164817,
164818,
164819,
202910,
202934,
211953,
211957,
211964,
257662,
257679,
257688,
263043,
263046,
284719,
284725,
284730,
340305,
340310,
340311,
378222,
378223,
397897,
397898,
397903,
448863,
448864,
448865,
458676,
458677,
458679,
1266181,
1266183,
1279156,
1279158,
1306166,
1306168,
1306177,
1315571,
1315572,
},
["Adept der Todesritter beschwören"] = {
58962,
232724,
232725,
},
["Erstickende Wolke"] = {
58965,
61672,
204707,
204708,
458678,
459545,
},
["Assaulter Slam, Throw Axe Disarm"] = {
58976,
},
["Großer Blizzardbär"] = {
58983,
58997,
58999,
64992,
64993,
},
["Schattenmimik"] = {
58984,
59646,
59721,
59722,
62196,
62199,
101675,
133929,
135201,
185087,
277806,
280643,
},
["Chromie Transform"] = {
58986,
},
["Skeletal Footsoldier Kill Credit"] = {
58987,
},
["Skeletal Footsoldier Kill Credit Base"] = {
58988,
},
["Prodigal Leader Force Cast"] = {
58989,
},
["Explodierende Leiche"] = {
58995,
},
["Despawn Above Water (NYI)"] = {
58998,
},
["Kehlenreißer"] = {
59008,
118370,
},
["Attrappe zusammensetzen"] = {
59036,
},
["The Sum is Greater than the Parts: Nergeld's Freeze Anim"] = {
59037,
},
["Der auserwählte Champion"] = {
59041,
},
["Zerbrochene Phiole Zornelixier"] = {
59042,
},
["Die Dunkelste Nacht"] = {
59043,
},
["Cosmetic - Crystalsong Tree Beam"] = {
59044,
},
["Bomber fliegen"] = {
59050,
},
["Bomber onSpawn"] = {
59051,
},
["Raureif"] = {
59052,
59057,
69245,
69246,
312839,
415645,
422856,
1262754,
},
["Bombe starten"] = {
59059,
},
["Zusatzsitz"] = {
59060,
},
["Schild aufladen"] = {
59061,
},
["WGH Phase"] = {
59062,
},
["Zerbrochene Phiole Zaubermachtelixier"] = {
59066,
},
["Post-Wrathgate Invisibility Detect"] = {
59068,
},
["Cosmetic - Azure Manashaper Channel"] = {
59069,
},
["Zerbrochene Phiole Noggenfoggers Elixier"] = {
59070,
},
["Phase - Quest Zone-Specific 01"] = {
59073,
78321,
},
["Phase - Quest Zone-Specific 02"] = {
59074,
78318,
78644,
},
["Scourge Bomb Dragging Trigger"] = {
59075,
},
["Scourge Bomb Dragging Aura Offtime"] = {
59076,
},
["Scourge Bomb Explosion"] = {
59078,
},
["Destroy Platform Boom Visual"] = {
59084,
},
["Phase - Quest Zone-Specific 03"] = {
59087,
},
["Leckerli für glückliche Haustiere"] = {
59090,
},
["Geisterschwinge reiten"] = {
59091,
},
["Scourge Bomb Kill Credit"] = {
59098,
},
["Destroy Platform Event"] = {
59099,
},
["Manabiss"] = {
59105,
},
["Nuss"] = {
59110,
},
["Patches Credit"] = {
59115,
},
["Scourge Fight Kill Credit"] = {
59120,
},
["Scourge Fight Kill Credit Dummy"] = {
59121,
},
["Cosmetic - Stun + Immune Permanent (Freeze Anim)"] = {
59123,
},
["Kristalline Fesseln"] = {
59124,
},
["Glückstag"] = {
59125,
160454,
259792,
389402,
1221429,
1243749,
},
["Scourge Fight Kill Credit For Real"] = {
59129,
},
["Gargoyle Kill Credit"] = {
59132,
},
["Tower Damaged"] = {
59135,
},
["Gargoyle Kill Credit For Real"] = {
59137,
},
["Shadow Vault Assaulter Knockback, Self Stun"] = {
59145,
},
["Assaulter Throws at ME"] = {
59150,
},
["Icecrown Bomber, Far Sight"] = {
59184,
},
["Icecrown Bomber,Request Bind Sight"] = {
59185,
},
["Sitze wechseln"] = {
59186,
229451,
229454,
229455,
229456,
287125,
322449,
},
["Forcecast: See Quest Invis 1"] = {
59187,
82271,
},
["+1000 Angelfertigkeit"] = {
59188,
170052,
},
["Königlich"] = {
59191,
},
["Maschinenraum"] = {
59193,
},
["Bombenlader"] = {
59194,
},
["Luftabwehrgeschütz"] = {
59196,
146488,
147514,
276150,
276151,
276248,
451006,
451781,
},
["Damaged Building Reward"] = {
59201,
},
["Clever"] = {
59202,
},
["Intaktes Gebäude verteidigt"] = {
59203,
},
["Hungrige Essenz des Alten Gottes"] = {
59206,
},
["Wütend"] = {
59208,
100527,
114582,
142708,
155628,
155633,
161601,
165657,
169303,
173950,
208829,
225087,
241587,
241708,
247781,
247782,
266267,
294519,
296199,
310613,
312790,
321861,
324737,
332459,
332472,
342449,
354077,
354083,
354085,
354086,
358265,
363220,
363222,
363223,
374082,
381275,
406772,
1214623,
1214630,
1217803,
1258891,
1286056,
1292688,
1295511,
1301389,
1307104,
},
["Brennender Leichnam"] = {
59216,
151808,
155298,
166401,
},
["Macht des Berges"] = {
59224,
393041,
},
["Beendet es"] = {
59226,
},
["Force Cast:Finish It"] = {
59235,
},
["Riesige Kanalratte"] = {
59250,
},
["Infragrüner Schild"] = {
59288,
},
["Airship Shield Recently Hit"] = {
59290,
},
["Fake Soldier Freeze Anim"] = {
59292,
},
["Schnelles Fallen"] = {
59293,
},
["Fast Drop Script"] = {
59294,
},
["Schleudersitz betätigen!"] = {
59299,
74153,
75572,
},
["Frostwyrm beschwören"] = {
59303,
},
["Teleport: Turm der Violetten Zitadelle (oben) - Nordend"] = {
59314,
},
["Teleport: Turm der Violetten Zitadelle (unten) - Nordend"] = {
59316,
},
["Teleportiert"] = {
59317,
131263,
131265,
131277,
1243416,
},
["Grab Fake Soldier"] = {
59318,
},
["Frostwyrm reiten"] = {
59319,
},
["Sewer Teleport 01"] = {
59324,
},
["Forcecast Summon Assault Grypgon"] = {
59325,
},
["Fake Soldier Kill Credit"] = {
59329,
},
["Frostwyrm explodiert"] = {
59335,
},
["Synch Ship with Seats"] = {
59341,
},
["Damage Airship"] = {
59342,
},
["Unmut"] = {
59345,
},
["Shade Control End Script"] = {
59361,
},
["Geist Control End Script"] = {
59373,
},
["Manazerstörung"] = {
59374,
},
["Ping Explosion Bunny"] = {
59375,
},
["Knochenschrapnell"] = {
59378,
228833,
303678,
},
["Planare Verzerrung"] = {
59379,
59380,
},
["Höhlenexplosion"] = {
59383,
77417,
},
["Besitzzertifikat"] = {
59385,
59387,
},
["Plündern von Stoffen"] = {
59390,
59423,
},
["Unterdrückendes Feuer"] = {
59391,
61103,
},
["Frostborn Guardian Heartbeat"] = {
59393,
},
["Monstrositätenhaken"] = {
59395,
224806,
289570,
},
["Icecrown - Pit Fall"] = {
59396,
},
["Pit Fall Force Cast"] = {
59398,
},
["Sewer Teleport 02"] = {
59399,
},
["Sewer Teleport 03"] = {
59400,
},
["Sewer Teleport 04"] = {
59401,
},
["Kanalisierungsteleport"] = {
59402,
},
["Titandietrich"] = {
59403,
59406,
},
["Kobaltdietrich"] = {
59404,
59405,
},
["Schatten im Dunklen"] = {
59407,
59408,
},
["Damage Control"] = {
59411,
},
["Brann Flight Phase Marker"] = {
59412,
},
["Pulsierende Schockwellenaura"] = {
59414,
},
["Raptorruf"] = {
59416,
},
["Macht von Varimathras"] = {
59424,
},
["Glänzender Saronitgürtel"] = {
59436,
},
["Glänzende Saronitarmschienen"] = {
59438,
},
["Portal nach Unterstadt"] = {
59439,
59448,
60940,
60941,
},
["Glänzende Saronitschulterstücke"] = {
59440,
},
["Glänzender Saronithelm"] = {
59441,
},
["Saronitzauberklinge"] = {
59442,
},
["Bombenmunition"] = {
59443,
},
["Putress C_C_O"] = {
59447,
},
["Seuchenermächtigung"] = {
59449,
},
["Putress Tesla Aura"] = {
59456,
59457,
},
["Geschützmunition"] = {
59458,
},
["Seuchenfass werfen"] = {
59460,
327650,
327739,
},
["Monstrosität aufwecken"] = {
59462,
},
["Bande brechen"] = {
59463,
208171,
399658,
},
["Brutfuror"] = {
59465,
},
["Foliant der Dämmerung"] = {
59475,
},
["Buch des Überlebens"] = {
59478,
},
["Seltsames Tarot"] = {
59480,
},
["Necrotic Aura Warning"] = {
59481,
},
["Foliant der Könige"] = {
59484,
},
["Königlicher Almanach der Fluchtwege"] = {
59486,
},
["Arkanes Tarot"] = {
59487,
},
["Leitfaden für Feuerschlucker"] = {
59489,
},
["Buch der Sterne"] = {
59490,
},
["Schattenhaftes Tarot"] = {
59491,
},
["Sturmgebundener Foliant"] = {
59493,
},
["Handbuch der Wolken"] = {
59494,
},
["Höllenfeuerfoliant"] = {
59495,
},
["Buch der cleveren Tricks"] = {
59496,
},
["Eisengebundener Foliant"] = {
59497,
},
["Gesichter der Verdammnis"] = {
59498,
},
["Dunkelmond-Karte"] = {
59502,
},
["Mächtige Dunkelmond-Karte"] = {
59503,
},
["Dunkelmond-Karte des Nordens"] = {
59504,
},
["Heldenhafte Vorhut"] = {
59506,
60966,
},
["Kreischen der Hochgeborenen"] = {
59514,
70512,
101412,
},
["Spritzen"] = {
59516,
78542,
96124,
107030,
114066,
116004,
133825,
141357,
160802,
171394,
175310,
180070,
180136,
180137,
180138,
180215,
180216,
180217,
181091,
181092,
181093,
181202,
181203,
181204,
185692,
185693,
185694,
185695,
190021,
190022,
207667,
216118,
222475,
241393,
241394,
247834,
247838,
247839,
265326,
277407,
277448,
284215,
289540,
289541,
289543,
289544,
289545,
289546,
299792,
326672,
378979,
391230,
397886,
417843,
441256,
441259,
453100,
1220877,
1220881,
1258121,
1280427,
},
["Ignore Shadow/Nature School Absorb"] = {
59531,
},
["Abandon Passengers on Poly"] = {
59532,
},
["Naz'anak Screen Filter"] = {
59533,
},
["Heroic Vanguard Effect"] = {
59534,
60967,
},
["Transport Ship UD FX"] = {
59546,
},
["Whirlwind Visual"] = {
59551,
},
["Luftschiff beschwören"] = {
59552,
59780,
},
["Luftschiff anfragen"] = {
59554,
59781,
},
["Benommenheitsimmunität abbrechen"] = {
59556,
},
["Telluric Poultice Periodic Heal"] = {
59557,
},
["Summon Airship, Cooldown"] = {
59558,
},
["Cosmetic - Breath Bubbles"] = {
59562,
},
["Auf Bomber warten"] = {
59563,
59779,
},
["Wiedererweckte Monstrosität beschwören"] = {
59565,
},
["Azurblauer Drache"] = {
59567,
},
["Blaudrache"] = {
59568,
},
["Bronzedrache"] = {
59569,
246836,
},
["Rotdrache"] = {
59570,
},
["Zwielichtdrache"] = {
59571,
},
["Schwarzer Eisbär"] = {
59572,
},
["Brauner Eisbär"] = {
59573,
},
["Frostgrimmgürtel"] = {
59582,
},
["Frostgrimmarmschienen"] = {
59583,
},
["Frostgrimmschultern"] = {
59584,
},
["Frostgrimmstiefel"] = {
59585,
},
["Frostgrimmhandschuhe"] = {
59586,
},
["Frostgrimmrobe"] = {
59587,
},
["Frostgrimmgamaschen"] = {
59588,
},
["Frostgrimmgugel"] = {
59589,
},
["Assign Ghoul Kill Credit to Master"] = {
59590,
},
["In Gangzwingers Hüpfboter einsteigen"] = {
59592,
},
["Gangzwingers Hüpfboter"] = {
59593,
},
["Icecrown Bomber - Bindsight, Opening"] = {
59595,
},
["Luftabwehrrakete"] = {
59622,
59624,
60287,
61496,
62359,
62363,
64979,
88669,
92443,
459838,
},
["AA Shot Trigger Missile"] = {
59623,
62362,
},
["Schwarze Magie"] = {
59625,
59626,
59630,
},
["Gezeitenfuror"] = {
59629,
59631,
},
["Harpune werfen"] = {
59633,
76881,
99861,
195475,
197751,
209476,
294434,
354032,
354039,
},
["Schattenseitenelixier"] = {
59640,
59645,
59831,
59843,
},
["King of the Mountain: Horde Battle Standard State"] = {
59642,
},
["Schlachtstandarte der Horde setzen"] = {
59643,
},
["Pustelige Rückenmarksflüssigkeit herstellen"] = {
59648,
},
["Icecrown Bomber - Cloak Dome Bunny"] = {
59649,
},
["Schwarzdrache"] = {
59650,
},
["Infragrüne Sicht"] = {
59651,
61352,
},
["Inside Cloak Dome"] = {
59652,
},
["In Donnerbombes Hüpfboter einsteigen"] = {
59654,
},
["Seuche neutralisieren"] = {
59655,
},
["Donnerbombes Hüpfboter"] = {
59656,
},
["Argentumehre"] = {
59657,
},
["Argentumheldentum"] = {
59658,
},
["Neutralizing Dose Applied"] = {
59659,
},
["Inside Cloak Dome, Individual"] = {
59660,
},
["Icecrown Purple Beam"] = {
59661,
},
["Todesfrosterfüllung"] = {
59663,
},
["Außerhalb von Ymirheim!"] = {
59664,
},
["Vortex Spawn"] = {
59670,
},
["Geladene Rückstände"] = {
59675,
},
["Dunkle Rückstände"] = {
59676,
245799,
1233105,
},
["Alliance Ground Troop Kill Credit"] = {
59677,
},
["Tickende Zeitbombe"] = {
59686,
60227,
79726,
79727,
141600,
141601,
141602,
141604,
},
["Spawn See Inviso Bunny"] = {
59693,
},
["Unheilige Wut"] = {
59694,
69053,
},
["Cloak Dome NPCs Become Visible"] = {
59704,
},
["Cloak Dome Inviso Bunny Logic"] = {
59714,
},
["Cloak Dome Enter Trap"] = {
59718,
},
["Trennungsschmerz"] = {
59723,
},
["Runderneuerter Verwüster"] = {
59724,
},
["Retrieve Data Credit"] = {
59728,
},
["Ei korrumpieren"] = {
59729,
326910,
},
["+13 Angelfertigkeit"] = {
59731,
},
["Doppelte Geschwindigkeit"] = {
59737,
154616,
},
["Cloak Dome NPCs Become Visible Effect"] = {
59749,
},
["Bodenstachel"] = {
59750,
81361,
142481,
213509,
257192,
257193,
257195,
261673,
275822,
275823,
302277,
302278,
302281,
},
["Geißelwelpen beschwören"] = {
59751,
},
["Überlebenswille"] = {
59752,
137551,
188683,
295164,
295309,
295339,
295343,
295349,
295353,
299989,
299991,
312920,
312922,
},
["Runenwandlung"] = {
59754,
194679,
208339,
},
["Sylvanas' Lied"] = {
59756,
85874,
},
["Figur - Monarchenkrabbe"] = {
59757,
59759,
},
["Teleport: Friedhof der Feste"] = {
59760,
},
["Teleport: Versunkener Ring"] = {
59762,
},
["Teleport: Zerbrochener Tempel"] = {
59763,
},
["Horde Ground Troop Kill Credit"] = {
59764,
},
["Teleport: Landezone der Horde"] = {
59765,
},
["Teleport: Friedhof der Westfunkwerkstatt"] = {
59766,
},
["Teleport: Friedhof der Ostfunkwerkstatt"] = {
59767,
},
["Teleport: Landezone der Allianz"] = {
59769,
},
["Inschrift des Triumphs"] = {
59771,
},
["Inschrift der Vorherrschaft"] = {
59773,
},
["Orakelspektakel"] = {
59776,
},
["Arkanum des Triumphs"] = {
59777,
},
["Arkanum der Vorherrschaft"] = {
59778,
59784,
},
["Beschwörungssteineffekt"] = {
59782,
},
["Schwarzes Kriegsmammut"] = {
59785,
59788,
},
["Orakelwaschungen"] = {
59787,
59789,
},
["Wollmammut"] = {
59791,
59793,
},
["Eismammut"] = {
59797,
59799,
},
["Großes Eismammut"] = {
59802,
59804,
61469,
61470,
},
["Waschungen"] = {
59812,
59813,
96370,
},
["Waschung"] = {
59814,
59815,
},
["Trocken"] = {
59820,
89350,
},
["Hauklinge"] = {
59830,
182395,
},
["Verhakt"] = {
59832,
},
["Wirbelsturmfall"] = {
59838,
59892,
},
["Cloak Dome Bunny Visual"] = {
59862,
},
["Ehrenpunkte +25"] = {
59869,
},
["Summon PC Bunny"] = {
59871,
},
["Event Timer Buff"] = {
59872,
},
["Fluid Timer Buff"] = {
59873,
},
["Cauldron Event Failed"] = {
59874,
},
["Cauldron Event Complete"] = {
59875,
},
["Player Summon Bunny"] = {
59877,
},
["Unterdrückungsladung"] = {
59880,
},
["Speer starten"] = {
59894,
},
["Ruf der Luft"] = {
59898,
89630,
},
["Portaleffekt: Höhlen der Zeit"] = {
59901,
282905,
},
["Schnelle Hand der Gerechtigkeit"] = {
59906,
59913,
},
["Ebon Blade Marker Visual"] = {
59908,
},
["Diener beschwören"] = {
59910,
87366,
87367,
165583,
165584,
165585,
165587,
165589,
165591,
233734,
233776,
239505,
241445,
395674,
1277644,
1277691,
1277692,
1277754,
1277756,
1277770,
},
["Scharfes Auge der Bestie"] = {
59914,
59915,
},
["Hordentransport beschwören"] = {
59918,
},
["Ebon Blade Marker Periodic"] = {
59919,
},
["Summon Barricade A"] = {
59922,
},
["Summon Barricade B"] = {
59923,
},
["Summon Barricade C"] = {
59924,
},
["Barrikade konstruieren"] = {
59925,
372742,
},
["Boreanisches Leder"] = {
59926,
64661,
},
["Inschrift des Sturms"] = {
59927,
},
["Inschrift der Klippen"] = {
59928,
},
["Inschrift der Axt"] = {
59929,
},
["Inschrift des Turms"] = {
59932,
},
["Große Inschrift der Axt"] = {
59934,
},
["Fauligen Troll beschwören"] = {
59935,
59938,
59939,
59940,
59943,
},
["Große Inschrift der Klippen"] = {
59936,
},
["Große Inschrift des Sturms"] = {
59937,
},
["Große Inschrift des Turms"] = {
59941,
},
["Bannerträger der Geißel"] = {
59942,
},
["Arkanum der Frostseele"] = {
59944,
},
["Arkanum des Giftzauberschutzes"] = {
59945,
},
["Arkanum der flüchtigen Schatten"] = {
59946,
},
["Arkanum der Mondfinsternis"] = {
59947,
},
["Arkanum der Flammenseele"] = {
59948,
},
["Drachenfarbencheck"] = {
59949,
},
["Mind Trick: Chains - Left Hand"] = {
59951,
},
["Mind Trick: Chains - Right Hand"] = {
59952,
},
["Magierkartenset"] = {
59953,
59956,
59957,
59958,
59959,
92243,
},
["Arkanum der Qualen"] = {
59954,
},
["Arkanum des tapferen Beschützers"] = {
59955,
},
["Arkanum der glückseligen Besserung"] = {
59960,
},
["Roter Protodrache"] = {
59961,
},
["Dämonenkartenset"] = {
59962,
59964,
59966,
59967,
59968,
92244,
},
["Arkanum der brennenden Mysterien"] = {
59970,
},
["Schwarzer Protodrache"] = {
59976,
},
["Horde Air Dropoff Kill Credit"] = {
59977,
},
["Die Schulen der arkanen Magie - Beherrschung"] = {
59983,
},
["Blauer Protodrache"] = {
59996,
},
["Zeitverlorener Protodrache"] = {
60002,
},
["Verseuchter Protodrache"] = {
60021,
},
["Durchstechen klären"] = {
60022,
},
["Geißelbanneraura"] = {
60023,
},
["Violetter Protodrache"] = {
60024,
},
["Albinodrache"] = {
60025,
},
["Rauch"] = {
60034,
167729,
174149,
243049,
250356,
260159,
288373,
382436,
441247,
},
["Teleport - Dalaran nach Tausendwinter"] = {
60035,
},
["Rune der Verzerrung"] = {
60036,
},
["Assign Skeleton Kill Credit to Master"] = {
60039,
},
["Assign Geist Kill Credit to Master"] = {
60041,
},
["Cosmetic - Wintergrasp Victory Aura"] = {
60044,
},
["Ehrenmedaille des Ersten Krieges"] = {
60054,
194625,
},
["Seuchendurchdrungenen Ghul beschwören"] = {
60055,
},
["Tobenden Ghul beschwören"] = {
60056,
69817,
69818,
},
["Lebende Seuche beschwören"] = {
60058,
},
["Riesiger grüner Spritzer"] = {
60059,
},
["Kopf in den Wolken"] = {
60060,
},
["Zeitstrom"] = {
60061,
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
234786,
336636,
382268,
},
["Jetzt oder nie!"] = {
60063,
60064,
101291,
101292,
127923,
127924,
194626,
194627,
},
["Banner, Horde"] = {
60070,
},
["Zeitschock"] = {
60076,
377840,
},
["Vehicle-Turret Shared Health"] = {
60078,
},
["BGR-3 abfeuern"] = {
60079,
},
["Cosmetic - Explosion (Target)"] = {
60080,
},
["Geißeldämpfungsfeld"] = {
60082,
},
["Der Schattenschleier"] = {
60084,
},
["Spear Trigger"] = {
60088,
},
["Dämonenschlag"] = {
60094,
168985,
168986,
168987,
175891,
175892,
183199,
},
["Demonic Blast Trigger"] = {
60095,
},
["Gemieteten Greifen beschwören"] = {
60099,
},
["Pfeilpistole abfeuern"] = {
60100,
},
["Hall Blown Up"] = {
60101,
},
["Lavapeitsche"] = {
60103,
65974,
78146,
105792,
146475,
147093,
209914,
218170,
295574,
404426,
407055,
420285,
1249149,
},
["Griff der Dunkelheit"] = {
60104,
60105,
151313,
},
["Gewürzmischung 4711"] = {
60106,
},
["Geliehener Greif"] = {
60107,
64681,
64749,
},
["Kill Credit South"] = {
60111,
},
["Kill Credit Central"] = {
60112,
},
["Gepanzerter Braunbär"] = {
60114,
60116,
},
["Kill Credit North"] = {
60115,
},
["Kill Credit Northwest"] = {
60117,
},
["Schwarzer Kriegsbär"] = {
60118,
60119,
},
["Gemieteten Windreiter beschwören"] = {
60120,
},
["Uralter Fluch"] = {
60121,
314337,
314390,
315025,
315083,
316334,
316349,
316358,
316362,
},
["Junges Gemüse"] = {
60122,
},
["Hass senden"] = {
60124,
},
["Send Hate Aura"] = {
60125,
},
["Geliehene Greifenzügel herstellen"] = {
60126,
},
["Loaned Gryphon Reins Force Cast"] = {
60127,
},
["Geliehene Windreiterzügel herstellen"] = {
60128,
},
["Loaned Wind Rider Reins Force Cast"] = {
60129,
},
["Increased Plague Strike Crit"] = {
60130,
},
["Oblit/Scourge Strike Runic Power Up"] = {
60132,
},
["Icebound Duration Increase"] = {
60133,
},
["Scourge/Oblit Crit Up"] = {
60134,
},
["Verringerte Kosten für 'Blühendes Leben'"] = {
60135,
},
["Großes Karawanenmammut"] = {
60136,
60140,
},
["Heilverstärkung von 'Heilende Berührung'"] = {
60137,
},
["Insect Swarm Damage"] = {
60138,
},
["Wrath/Starfire Crit"] = {
60139,
},
["Rip Duration/Lacerate Damage"] = {
60141,
},
["Barkskin Duration Increase"] = {
60142,
},
["Item - Naxxramas T7 Hunter 2P Set Bonus"] = {
60143,
},
["Viper Attack Speed"] = {
60144,
},
["Mana Gem Trinket"] = {
60145,
},
["Crit Strike Damage Percent"] = {
60146,
},
["Holy Shock Crit Chance"] = {
60147,
},
["Holy Light Cost Reduction"] = {
60148,
},
["Hammer of Righteousness Boost"] = {
60149,
},
["Divine Protection Duration"] = {
60150,
},
["Banner, Side, Horde"] = {
60151,
},
["Divine Storm Damage"] = {
60152,
},
["Judgment Cooldown Reduction"] = {
60153,
},
["Prayer of Mending Bounce"] = {
60154,
},
["Heilkostenverringerung"] = {
60155,
},
["Mind Blast Cost Reduction"] = {
60156,
},
["Shadow Word Death Crit"] = {
60157,
},
["Banner, Alliance"] = {
60161,
},
["Increase Rupture Damage"] = {
60162,
},
["Cheaper Combo Moves"] = {
60163,
},
["Lightning Bolt Crit Mana Back"] = {
60164,
},
["Lava Burst Bonus Crit Damage"] = {
60165,
},
["Water Shield Boost"] = {
60166,
},
["Spirit Link Chain Heal Boost"] = {
60167,
},
["Blitzschlagschild - Boost"] = {
60168,
},
["Flurry Haste Speedup"] = {
60169,
},
["Corruption Triggers Crit"] = {
60170,
},
["Life Tap Bonus Spirit"] = {
60172,
},
["Shield Slam Damage Up"] = {
60173,
},
["Schadenserhöhung: Tödlicher Stoß und Blutdurst"] = {
60174,
},
["Shield Wall Duration"] = {
60175,
},
["Bleed Cost Reduction"] = {
60176,
},
["Blutgier"] = {
60177,
193001,
214458,
},
["Angreifer teleportieren"] = {
60178,
},
["Resolut"] = {
60180,
234793,
431868,
},
["Arkane Strömung"] = {
60181,
60204,
},
["Elementarfuror"] = {
60188,
172869,
343190,
},
["Banner, Side, Alliance"] = {
60189,
},
["Unsichtbarkeit sehen"] = {
60194,
60197,
},
["Glyphe 'Runenuntod'"] = {
60201,
},
["Ally Air Dropoff Kill Credit"] = {
60208,
},
["Silence Duration Reduction"] = {
60209,
},
["Griff der Geißel"] = {
60212,
60231,
},
["Allianztransport beschwören"] = {
60213,
},
["Siegel des Pantheons"] = {
60214,
},
["Lavanthors Talisman"] = {
60215,
},
["Samtige Essenz"] = {
60218,
60221,
},
["Portal: <Any>"] = {
60223,
},
["Legionsportale öffnen"] = {
60224,
60298,
},
["Toy - Race Car Speed Aura"] = {
60225,
60228,
60230,
60232,
60237,
60238,
},
["Grandeur"] = {
60235,
68130,
},
["Gargoylewegelagererschlag"] = {
60239,
},
["Dunkelmond-Karte: Illusion"] = {
60242,
},
["Blood Parrot Despawn"] = {
60243,
},
["Blood Parrot Despawn Aura"] = {
60244,
},
["Prismenkartenset"] = {
60245,
},
["Adligenkartenset"] = {
60255,
},
["Probe nehmen"] = {
60256,
89752,
187598,
187663,
302005,
},
["Rune des Rückstoßes"] = {
60258,
},
["Chaoskartenset"] = {
60265,
},
["Untodeskartenset"] = {
60276,
},
["Weltportal der Legion"] = {
60284,
},
["Portalkollaps"] = {
60285,
1226741,
1226742,
1226744,
1226786,
1226838,
1226861,
1226863,
1226866,
1226870,
},
["Kodex des Verteidigers"] = {
60286,
},
["Heckenschützenschuss"] = {
60288,
65951,
88570,
103621,
103866,
104024,
104384,
104682,
178634,
178640,
203155,
348320,
348321,
},
["Aura von Varimathras"] = {
60289,
},
["Volazj Whisper: Aggro"] = {
60291,
},
["Volazj Whisper: Insanity"] = {
60292,
},
["Volazj Whisper: Slay 01"] = {
60293,
},
["Volazj Whisper: Slay 02"] = {
60294,
},
["Volazj Whisper: Slay 03"] = {
60295,
},
["Volazj Whisper: Death 01"] = {
60296,
},
["Volazj Whisper: Death 02"] = {
60297,
},
["Schneidezahnfragment"] = {
60299,
},
["Meteoritenschleifstein"] = {
60301,
60302,
},
["Copy of Green Channeling"] = {
60303,
},
["Essenz kombinieren"] = {
60304,
381273,
},
["Drachenherz"] = {
60305,
},
["Überreste von Haldor"] = {
60306,
60307,
},
["Seelen kanalisieren"] = {
60309,
},
["Windende Masse werfen"] = {
60310,
},
["Dunkle Einsicht"] = {
60311,
},
["Furor der fünf Schwärme"] = {
60313,
60314,
},
["Northrend Non-Heroic Image Channel"] = {
60315,
},
["Northrend Heroic Image Channel"] = {
60316,
},
["Siegel von Edward dem Seltsamen"] = {
60317,
},
["Edwards Einsicht"] = {
60318,
},
["Mal des Norgannon"] = {
60319,
},
["Rolle des Rückrufs II"] = {
60336,
},
["Rolle des Rückrufs III"] = {
60337,
},
["Airship Shield Recently Hit, small"] = {
60339,
},
["Mächtige Verteidigung"] = {
60343,
},
["Mächtige Gedanken"] = {
60347,
},
["Transmutieren: Titan"] = {
60350,
},
["Mirror Image Forcecast"] = {
60351,
},
["Pilotenaktionen"] = {
60353,
},
["Elixier der Präzision"] = {
60354,
},
["Elixier der tödlichen Stöße"] = {
60355,
},
["Elixier der mächtigen Verteidigung"] = {
60356,
},
["Elixier der mächtigen Intelligenz"] = {
60357,
},
["Elixier des Rüstungsdurchschlags"] = {
60365,
},
["Elixier der Blitzgeschwindigkeit"] = {
60366,
},
["Elixier der mächtigen Gedanken"] = {
60367,
},
["Quecksilbriger Alchemistenstein"] = {
60396,
},
["Unzerstörbarer Alchemistenstein"] = {
60403,
},
["Mächtiger Alchemistenstein"] = {
60405,
},
["Korrumpierung der Zeit"] = {
60422,
60451,
},
["Chopper des Robogenieurs"] = {
60424,
60867,
61666,
61667,
114330,
},
["Geisterstatus"] = {
60426,
195299,
},
["Teleport Visual (Legion)"] = {
60427,
},
["Flüchtige Säure"] = {
60428,
325413,
325415,
325418,
426688,
447471,
},
["Ritual der Seelen"] = {
60429,
1292466,
1293196,
1293198,
},
["Grimmiger Tribut"] = {
60436,
60437,
},
["Blaues Flammenfeld"] = {
60438,
},
["Loathebs Schatten"] = {
60439,
},
["Banditeninsigne"] = {
60442,
60443,
},
["Verloren!"] = {
60444,
},
["Münzwurf"] = {
60450,
81273,
84309,
84766,
145552,
214726,
255523,
255639,
255640,
280148,
},
["Tirion Smashes Heart"] = {
60456,
},
["Auf einen Glückswurf!"] = {
60458,
60476,
},
["Aufstieg"] = {
60461,
161862,
205287,
205299,
205321,
218204,
232330,
295319,
321218,
321262,
334012,
341851,
361044,
361065,
385541,
385547,
389496,
451387,
451389,
455482,
457801,
457878,
457880,
459687,
},
["See Cloaked Alliance Peeps"] = {
60462,
},
["See Cloaked Horde Peeps"] = {
60463,
},
["Cloaked Alliance Peeps"] = {
60464,
},
["Cloaked Peeps Visual"] = {
60469,
},
["Foliant der arkanen Phänomene"] = {
60471,
},
["Schmiedeglut"] = {
60473,
60479,
351293,
351300,
383912,
},
["Ausgangsportal"] = {
60474,
339945,
422532,
422533,
},
["Mal des Kriegsgefangenen"] = {
60480,
},
["Verdeckter Hordeblick"] = {
60481,
},
["Pendel der Erdströme"] = {
60482,
60483,
},
["Illustration der Drachenseele"] = {
60485,
60486,
},
["Extrakt nekromantischer Macht"] = {
60487,
60488,
},
["Hordenbemalung"] = {
60489,
},
["Umarmung der Spinne"] = {
60490,
60492,
},
["Allianzbemalung"] = {
60491,
},
["Letzter Fluch"] = {
60493,
60494,
},
["Putress Kopf rollen lassen"] = {
60496,
61219,
},
["Putress' abgetrennter Kopf"] = {
60497,
60498,
},
["Agonie des gefallenen Kultisten"] = {
60504,
},
["Furor des gefallenen Kultisten"] = {
60505,
},
["Blut des gefallenen Kultisten"] = {
60506,
},
["Wrynns Stärke"] = {
60509,
60964,
73762,
73824,
73825,
73826,
73827,
73828,
},
["Seelenhüter"] = {
60510,
},
["Großer Massenteleport"] = {
60516,
61225,
61239,
82104,
87999,
243495,
243496,
},
["Talisman des Trollgottes"] = {
60517,
},
["Vom Troll berührt"] = {
60518,
},
["Lebensfunke"] = {
60519,
60520,
64210,
99262,
142676,
142694,
142695,
144876,
394552,
396306,
443176,
443177,
},
["Geflügelter Talisman"] = {
60521,
},
["Alexstrasza - Whisper"] = {
60522,
},
["Bombenschlag"] = {
60523,
},
["Majestätische Drachenstatuette"] = {
60524,
60525,
},
["Lebendige Eiskristalle"] = {
60526,
},
["Essenzfluss"] = {
60527,
},
["Rute des Entzugs"] = {
60528,
},
["Talisman der Vorsehung"] = {
60529,
60530,
},
["Dunkle Materie erschaffen"] = {
60531,
},
["Heart Explosion Effects"] = {
60532,
},
["Zupacken"] = {
60533,
259037,
},
["Furor des Lichkönigs"] = {
60536,
},
["Seele der Toten"] = {
60537,
60538,
},
["Erfolgsüberprüfung - Sapphiron"] = {
60539,
},
["Geketteter Griff"] = {
60540,
},
["Instakill Chosen Zealot"] = {
60541,
},
["Koltiras Rache"] = {
60545,
},
["Dunklen Boten beschwören"] = {
60561,
60563,
},
["Summoning Stone Force Cast"] = {
60578,
},
["Summon Bunny"] = {
60579,
153766,
158465,
159082,
247290,
295023,
344206,
},
["Verzaubert"] = {
60580,
163095,
214336,
303631,
303632,
1292195,
},
["Portal Effect: Shadow Vault Escape"] = {
60585,
},
["Rachsüchtiger Speerstoß"] = {
60586,
},
["Fataler Stoß"] = {
60587,
60881,
138334,
142990,
146254,
245706,
246660,
246671,
254578,
254579,
254581,
1259197,
1265090,
},
["Verderbende Seuche"] = {
60588,
},
["Recently Impaled Marker"] = {
60592,
},
["Recently Impaled Marker Clear"] = {
60594,
},
["Battle at Valhalas: Thane Banahogg's Leap Effect"] = {
60595,
},
["Low Health Trigger"] = {
60596,
},
["Brann Achivement FAIL!"] = {
60598,
},
["Frostschuppenarmschienen"] = {
60599,
},
["Frostschuppenhelm"] = {
60600,
},
["Dunkle Frostschuppengamaschen"] = {
60601,
},
["Arthas 1"] = {
60602,
},
["Passagier 1 auswerfen"] = {
60603,
64629,
105372,
125681,
130861,
},
["Dunkle Frostschuppenbrustplatte"] = {
60604,
},
["Drachenstampfer"] = {
60605,
201088,
},
["Winterliche Handgelenksschützer"] = {
60607,
},
["Winterlicher Helm"] = {
60608,
},
["Dunkle winterliche Gamaschen"] = {
60611,
},
["Dalaran - Sewer Arena - Team Green Death Aura"] = {
60612,
},
["Dunkler winterlicher Brustschutz"] = {
60613,
},
["Dalaran - Sewer Arena - Team Gold Death Aura"] = {
60614,
},
["Käferzerquetscher"] = {
60620,
},
["Große Potenz"] = {
60621,
},
["Nerubische Armschienen"] = {
60622,
},
["Nerubischer Helm"] = {
60624,
},
["Dalaran - Sewer Arena - Death Auras Maxed Out"] = {
60625,
},
["Nekrotischer Stoß"] = {
60626,
70659,
71951,
73975,
115803,
223829,
233408,
246248,
288927,
305073,
334805,
334806,
345132,
345133,
345135,
345136,
345137,
352848,
470602,
},
["Dunkle nerubische Gamaschen"] = {
60627,
},
["Dunkler nerubischer Brustharnisch"] = {
60629,
},
["Geschuppte Eiswandelschuhe"] = {
60630,
},
["Umhang der harschen Winde"] = {
60631,
},
["Umhang des Eisherren"] = {
60637,
},
["Rache des Zwielichts"] = {
60639,
},
["Haltbares Cape aus Neruberhaut"] = {
60640,
},
["Tasche der endlosen Fächer"] = {
60643,
},
["Klingenstoßbrustplatte"] = {
60649,
},
["Titansiegel von Dalaran"] = {
60650,
},
["Virulente Schiftung"] = {
60651,
},
["Adlerbannarmschienen"] = {
60652,
},
["Cancel Ride Vehicle Aura"] = {
60654,
},
["Nachtschockkapuze"] = {
60655,
},
["Nachtschockgurt"] = {
60658,
},
["Gamaschen der Eingeweidestöße"] = {
60660,
},
["Meerschaumstulpen"] = {
60665,
},
["Jormschuppenfußpolster"] = {
60666,
},
["Zermalmer"] = {
60668,
188235,
208762,
445861,
},
["Wildschuppenbrustplatte"] = {
60669,
},
["Reinhornschiftung"] = {
60671,
},
["Icecrown Bomber. Airship Shield, on self"] = {
60674,
},
["Seuchenbiss"] = {
60678,
90789,
182888,
197358,
236810,
319370,
},
["These zusammenstellen"] = {
60679,
60680,
60681,
},
["Faulschlag"] = {
60684,
},
["Massaker"] = {
60691,
156472,
156619,
175315,
175321,
206315,
281001,
320013,
320455,
320456,
323785,
330049,
330068,
330077,
330089,
330116,
330137,
330138,
330263,
333111,
336163,
336164,
339326,
},
["Gewaltige Werte"] = {
60692,
60694,
},
["Gesichtsmaske des Ausweiders"] = {
60697,
},
["Schulterpolster des Ausweiders"] = {
60702,
},
["Brustschutz des Ausweiders"] = {
60703,
},
["Bindungen des Ausweiders"] = {
60704,
},
["Stulpen des Ausweiders"] = {
60705,
},
["Taillenschutz des Ausweiders"] = {
60706,
},
["Überragende Potenz"] = {
60707,
},
["Rüstung verblassen"] = {
60708,
},
["MOTI, Redux: Past You's Whisper to Controller - Random"] = {
60709,
},
["Beinschützer des Ausweiders"] = {
60711,
},
["Treter des Ausweiders"] = {
60712,
},
["Visual: Grab On"] = {
60713,
},
["Mächtige Zaubermacht"] = {
60714,
},
["Unwetterkopfschutz"] = {
60715,
},
["Unwetterschiftung"] = {
60716,
},
["Unwetterbrustschutz"] = {
60718,
},
["Unwetterarmschienen"] = {
60720,
},
["Unwetterhandlappen"] = {
60721,
},
["Unwettergürtel"] = {
60723,
},
["Unwettergamaschen"] = {
60725,
},
["Unwetterstiefel"] = {
60727,
},
["Flinkpfeilhelm"] = {
60728,
},
["Flinkpfeilschulterschutz"] = {
60729,
},
["Flinkpfeilhalsberge"] = {
60730,
},
["Flinkpfeilarmschienen"] = {
60731,
},
["Flinkpfeilstulpen"] = {
60732,
},
["Flinkpfeilgürtel"] = {
60734,
},
["Flinkpfeilgamaschen"] = {
60735,
},
["Flinkpfeilstiefel"] = {
60737,
},
["Sturmbalgkrone"] = {
60743,
},
["Sturmbalgschultern"] = {
60746,
},
["Sturmbalghalsberge"] = {
60747,
},
["Sturmbalghandgelenksschützer"] = {
60748,
},
["Sturmbalghandschutz"] = {
60749,
},
["Sturmbalggürtel"] = {
60750,
},
["Sturmbalgbeinschützer"] = {
60751,
},
["Sturmbalgstampfer"] = {
60752,
},
["Send hate to unit"] = {
60753,
},
["Riesenmalmerbeinschützer"] = {
60754,
},
["Riesenmalmerarmschienen"] = {
60755,
},
["Brustplatte des Klagegeists"] = {
60756,
},
["Stiefel des Klagegeists"] = {
60757,
},
["Trollweberschiftung"] = {
60758,
},
["Trollwebergurt"] = {
60759,
},
["Erdspendende Beinschützer"] = {
60760,
},
["Erdspendende Stiefel"] = {
60761,
},
["Überragende Zaubermacht"] = {
60767,
},
["Sprung nach Süden"] = {
60783,
},
["Rescue Craft - Pick up Fallen Pilot"] = {
60784,
60817,
},
["Rettungsgefährt betreten"] = {
60785,
},
["MOTI, Redux: Force Cast to Player of Summon Past You"] = {
60790,
},
["MOTI, Redux: Summon Past You"] = {
60791,
},
["Sprung zurück"] = {
60793,
},
["Cloaked Peeps Visual Aura"] = {
60796,
},
["Affentempo"] = {
60798,
},
["Summon Rescue Craft, Alliance"] = {
60801,
},
["Mandibelschmettern"] = {
60802,
90908,
},
["Eject From Craft, Alliance"] = {
60805,
},
["MOTI, Redux: Past You's Whisper to Controller - Nozdormu"] = {
60807,
},
["Betretenes Rettungsgefährt"] = {
60809,
},
["Visual: Thrust Spear"] = {
60810,
},
["MOTI, Redux: Past You's Whisper to Controller - Farewell"] = {
60811,
},
["MOTI, Redux: Past You's Despawn Timer"] = {
60812,
},
["WGA Phase"] = {
60815,
},
["Eject Player From Craft"] = {
60816,
},
["Alumeths Überreste erschaffen"] = {
60820,
60822,
60823,
60824,
},
["Seelengebunden"] = {
60830,
270785,
337466,
337601,
1289798,
1289802,
1295456,
1309987,
1309995,
1312663,
1313196,
1313204,
},
["Alumeths Überreste"] = {
60831,
},
["Schleifritzelspielzeuggorilla"] = {
60832,
},
["Schattengeschoss"] = {
60833,
60835,
60848,
60849,
62659,
62660,
63277,
63721,
63722,
65269,
75902,
75903,
79056,
79117,
79118,
82755,
82756,
122744,
122753,
128203,
128205,
129132,
134251,
134260,
138862,
138863,
139312,
139351,
139353,
158819,
158821,
179524,
179525,
179527,
183164,
183165,
185046,
185047,
185048,
185059,
190817,
190819,
197783,
199915,
199916,
199917,
199918,
201120,
201121,
201920,
224177,
227383,
227384,
233217,
236445,
236790,
236792,
236806,
236807,
242633,
242635,
242636,
260306,
260308,
260310,
260311,
260313,
263108,
263109,
263110,
275410,
277233,
277235,
277540,
277545,
277584,
277585,
277586,
288894,
288896,
288897,
288898,
293776,
293777,
294220,
294221,
294224,
296972,
296974,
296975,
308466,
308467,
310124,
312682,
312683,
312684,
312687,
312688,
314754,
314755,
314759,
329606,
361441,
361987,
425364,
1240715,
1240716,
1240719,
1240728,
1240729,
1240731,
1256530,
1256533,
1259126,
},
["Ping Alumeth Summon Bunny"] = {
60834,
},
["Reset Alumeth Bunny"] = {
60836,
},
["Zuverlässiger Kupferflitzer"] = {
60838,
},
["Mystery of the Infinite: Hourglass of Eternity Dies"] = {
60839,
},
["Mystery of the Infinite: Hourglass of Eternity Dies - Quest Fails"] = {
60840,
},
["Rüstung schwächen"] = {
60842,
158686,
1214733,
},
["Summon Rescue Craft, Horde"] = {
60843,
},
["Eject From Craft, Horde"] = {
60844,
},
["Ätzphiole"] = {
60846,
313108,
},
["Airship Explodes Sequence"] = {
60852,
},
["Airship Explodes"] = {
60853,
},
["Airship Explodes, BIG"] = {
60855,
},
["Raketenturm TF-Xplosiv"] = {
60856,
},
["Drain Soul Visual"] = {
60857,
},
["Airship Explodes, HUGE"] = {
60860,
},
["Airship Explodes with fireball"] = {
60861,
},
["Fly State Visual"] = {
60865,
},
["Prügelstoß"] = {
60870,
76716,
},
["Nesingwary 4000"] = {
60874,
},
["Gezackter Stachel"] = {
60876,
138478,
},
["WGA Detect Invis"] = {
60877,
},
["WGA Invis"] = {
60878,
},
["Cosmetic Enchant Cast"] = {
60888,
},
["Flammenschuss"] = {
60890,
142449,
150278,
150279,
151630,
176796,
257144,
468128,
472750,
},
["Alchemistische Forschung Nordends"] = {
60893,
},
["Schildschmettern"] = {
60897,
60899,
62332,
62420,
151010,
155575,
158658,
203360,
204041,
204311,
204312,
204313,
204319,
241774,
345109,
345188,
345189,
1217857,
},
["Portal Effect: Naz'anak Exit"] = {
60905,
},
["[DND] Dalaran - Shop Keeper Greeting"] = {
60909,
60912,
60913,
60917,
61354,
},
["Wirbeln"] = {
60916,
66511,
67299,
67345,
143701,
143702,
162393,
163160,
184388,
184389,
384499,
384507,
},
["Beendeter Einsatz"] = {
60918,
},
["Felsregen"] = {
60919,
60923,
82738,
},
["Player Finished Sortie (DND)"] = {
60920,
},
["Generic Quest Invisibility 3"] = {
60921,
},
["Generic Quest Invisibility Detection 3"] = {
60922,
},
["Lichklatscher"] = {
60924,
72057,
},
["Necrotic Aura Pre Warning"] = {
60929,
},
["Qualmendes Banner"] = {
60938,
},
["Icecrown Airship - H - Attack - 02b Cannon Explosion, Shield"] = {
60942,
},
["WGA Invis Portal"] = {
60943,
},
["Sniper Shot Aura"] = {
60948,
},
["Cosmetic Fire Cast"] = {
60958,
},
["Absprung"] = {
60959,
},
["Quest Credit - Bombardment Infantry"] = {
60961,
},
["Turmkanone besetzen"] = {
60962,
},
["See Quest Brann Bronzebeard (TOI)"] = {
60963,
},
["Quest Credit to Player - Bombardment Infantry"] = {
60965,
},
["Fahrzeug von Tausendwinter fahren"] = {
60968,
},
["Fliegender Teppich"] = {
60969,
61451,
},
["Großartiger fliegender Teppich"] = {
60971,
61309,
},
["Quest Credit - Bombardment Captain"] = {
60972,
},
["Quest Credit to Player - Bombardment Captain"] = {
60973,
},
["Ominöse Wolke"] = {
60977,
60978,
60984,
},
["Quest Credit - Bombardment Gargoyle"] = {
60979,
},
["Quest Credit - Bombardment Frost Wyrm"] = {
60980,
},
["Quest Credit to Player - Bombardment Gargoyle"] = {
60981,
},
["Quest Credit to Player - Bombardment Frost Wyrm"] = {
60982,
},
["Helle Fackel"] = {
60983,
},
["Dunkler Blitzschlag"] = {
60985,
223939,
223944,
223946,
},
["Medaillon des Heldentums"] = {
60986,
},
["Ominöse Wolke beschwören"] = {
60987,
},
["Eiszeitliches Taillenband"] = {
60990,
},
["Eiszeitliche Robe"] = {
60993,
},
["Eiszeitliche Schuhe"] = {
60994,
},
["Polarweste"] = {
60996,
},
["Polarkordel"] = {
60997,
},
["Polarstiefel"] = {
60998,
},
["Eisiger Schuppenbrustschutz"] = {
60999,
},
["Eisiger Schuppengürtel"] = {
61000,
},
["Player Summon Bunny 01"] = {
61001,
},
["Eisige Schuppenstiefel"] = {
61002,
},
["Schlüssel der fokussierenden Iris"] = {
61003,
},
["Heroischer Schlüssel der fokussierenden Iris"] = {
61004,
},
["Summon PC Bunny 01"] = {
61007,
},
["Eisbannbrustschutz"] = {
61008,
},
["Eisbanngurt"] = {
61009,
},
["Eisbanntreter"] = {
61010,
},
["Verbesserte Aura der Brillanz"] = {
61011,
},
["Iris geöffnet"] = {
61012,
},
["Runenklinge verstärken"] = {
61015,
336894,
},
["Verstärkte Runenklinge"] = {
61016,
},
["Player Summon Bunny 02"] = {
61018,
},
["Flotter Kupferflitzer"] = {
61021,
},
["Schwerer Kupferflitzer"] = {
61022,
},
["Alexstrasza's Gift Visual"] = {
61023,
},
["Summon PC Bunny 02"] = {
61026,
},
["Icecrown Airship - H - Attack - Cannon Ball Drop"] = {
61027,
},
["Alexstrasza's Gift Beam"] = {
61028,
},
["Camera Shake - Tremor (Short)"] = {
61029,
},
["Spielzeugzugset"] = {
61031,
61551,
},
["Gereifter pikanter Dalarankäselaib"] = {
61033,
61034,
},
["Käserad Dalaranschweizer"] = {
61035,
},
["Dalaranschweizer erschaffen"] = {
61036,
},
["Frisches Dalaranbrot"] = {
61038,
},
["Scheibe frisches Dalaranbrot erschaffen"] = {
61039,
},
["Finger der Verdammten"] = {
61040,
},
["Brutale Faust"] = {
61041,
},
["Zerkracher der Sterblichen"] = {
61042,
},
["Sindragosas Erhebung"] = {
61043,
},
["Flasche Dalaranrotwein"] = {
61045,
},
["Glas Dalaranrotwein erschaffen"] = {
61046,
},
["Flasche Dalaranweißwein"] = {
61047,
},
["Glas Dalaranweißwein erschaffen"] = {
61048,
},
["Flasche gereifter Dalaranrotwein"] = {
61050,
},
["Glas gereifter Dalaranrotwein erschaffen"] = {
61051,
},
["Fass Dalaranweißwein"] = {
61052,
},
["Fass Dalaranrotwein"] = {
61053,
},
["Eye of Eternity Zone Aura"] = {
61054,
},
["Knochenspinnen beschwören"] = {
61055,
61056,
},
["Fass gereifter Dalaranrotwein"] = {
61057,
},
["Flasche Dalaranqualitätsrotwein"] = {
61063,
},
["Glas Dalaranqualitätsrotwein erschaffen"] = {
61064,
},
["Fass Dalaranqualitätsrotwein"] = {
61067,
},
["Eiterschwung"] = {
61080,
},
["Geister der Verdammten"] = {
61082,
126420,
},
["Arthas 1 Forcecast"] = {
61083,
},
["Tanzende Runenklinge beschwören"] = {
61086,
},
["Zombiehorde"] = {
61088,
61089,
61098,
61099,
},
["Feuer bekämpfen"] = {
61093,
},
["Seuchenschlag"] = {
61095,
73079,
78367,
194425,
},
["Inkarnation"] = {
61097,
61108,
117679,
412761,
421830,
421831,
431905,
},
["Bestätigte Abschüsse"] = {
61100,
},
["Durchstochenes Herz"] = {
61101,
},
["Mechanokick"] = {
61110,
65071,
133169,
},
["Pierced Heart Dummy"] = {
61113,
},
["Arthas Despawn"] = {
61114,
},
["Bauchklatscher"] = {
61115,
125384,
130677,
131089,
146450,
146458,
182728,
212878,
222239,
256500,
256502,
385531,
385691,
},
["Meisterinschrift der Axt"] = {
61117,
},
["Meisterinschrift der Klippen"] = {
61118,
},
["Meisterinschrift des Turms"] = {
61119,
},
["Meisterinschrift des Sturms"] = {
61120,
},
["Despawn Brann"] = {
61121,
},
["Seuchenatem"] = {
61125,
93050,
287537,
288482,
315077,
315081,
},
["Seuchenexplosion"] = {
61126,
88614,
183246,
183252,
236150,
287732,
327439,
1254552,
},
["Reported Kills"] = {
61127,
},
["Kultistenkutte"] = {
61131,
},
["Schwung"] = {
61133,
133753,
133754,
250706,
261515,
261518,
261519,
261522,
261523,
317986,
322331,
375541,
1290695,
1290696,
},
["Irres Zerhacken"] = {
61143,
},
["Funkenregen"] = {
61145,
61147,
61149,
61150,
61153,
},
["Summon Airship, Long"] = {
61151,
61152,
},
["Create Strand of the Ancients Mark of Honor (Loser)"] = {
61159,
},
["Create Strand of the Ancients Mark of Honor (WInner)"] = {
61160,
},
["Einhüllender Stoß"] = {
61162,
},
["Icefang Prep Aura"] = {
61169,
},
["Brennen"] = {
61171,
70087,
72839,
98950,
99029,
113822,
150642,
151794,
152603,
155408,
155441,
155442,
155444,
156604,
164380,
166668,
166670,
170511,
175594,
188045,
192433,
196223,
215663,
215706,
215707,
223134,
231910,
232399,
232573,
232637,
240191,
240262,
241094,
246460,
246462,
254388,
260032,
260048,
266963,
266964,
267053,
308614,
319403,
326783,
331295,
331303,
331310,
345459,
352590,
352885,
353452,
359643,
372459,
372713,
374971,
417857,
421580,
425458,
427637,
427639,
427648,
430019,
435609,
435620,
443528,
453487,
463914,
466676,
472326,
473532,
474115,
1226048,
1233307,
1233354,
1233382,
1262897,
},
["Feuer löschen"] = {
61172,
65224,
65229,
65354,
78369,
87250,
87269,
115882,
119443,
142023,
161761,
313232,
313464,
},
["Feuerlöschversuch"] = {
61173,
},
["Rutschen"] = {
61174,
191556,
191557,
214548,
214549,
214550,
230040,
230041,
230042,
230043,
283275,
301217,
301227,
301611,
301612,
},
["Bomber Killed"] = {
61176,
},
["Periodic Proto-Landing Z"] = {
61179,
},
["Begin Approach Z"] = {
61180,
},
["Seuchenüberladung"] = {
61181,
},
["Abstoßung"] = {
61182,
206860,
214022,
216682,
217808,
439527,
},
["Geschwindigkeitsschub - Permanent"] = {
61183,
},
["Gefrorener Biss"] = {
61185,
61186,
},
["Stun (Permanent)"] = {
61204,
74653,
157416,
},
["Cooldown: Creature Special 1 (7s)"] = {
61207,
},
["Fjorn's Anvil - Quest Invisibility 3"] = {
61208,
},
["Fjorn's Anvil - See Quest Invisibility 3"] = {
61209,
},
["Align Disk Aggro"] = {
61210,
},
["Eiskreischen"] = {
61211,
61881,
},
["Complete Strand of the Ancients Daily Quest"] = {
61213,
},
["Snorri Casts - See Quest Invisibility 3"] = {
61218,
},
["Snorri See Invis Delay"] = {
61226,
},
["Gepanzerter weißer Greif"] = {
61229,
},
["Gepanzerter blauer Windreiter"] = {
61230,
},
["Portal Opened Visual"] = {
61236,
},
["Himmelsklaue von Wyrmruh beschwören"] = {
61240,
},
["Wyrmrest Skytalon Ride Periodic"] = {
61244,
},
["Ritt auf einer Himmelsklaue von Wyrmruh"] = {
61245,
},
["Intravenöser Heiltrank"] = {
61247,
61263,
},
["Tenebrons Macht"] = {
61248,
},
["Strangulate Cooldown Reduction"] = {
61250,
},
["Vesperons Macht"] = {
61251,
},
["Schaden - Zerfleddern"] = {
61252,
},
["In einem Bomber"] = {
61253,
},
["Sartharions Wille"] = {
61254,
},
["Trap Cooldown Reduction"] = {
61255,
},
["Erhöhte Fokusregeneration"] = {
61256,
},
["Runic Power Back on Snare/Root"] = {
61257,
},
["Runenrückkehr"] = {
61258,
},
["Quest Credit to Player - War Machine"] = {
61259,
},
["Intravenöse Gesundheitsregeneration"] = {
61267,
},
["War Machine Explodes Sequence"] = {
61270,
},
["Arkanum des grausamen Gladiators"] = {
61271,
},
["Nemesis des Hochlords"] = {
61280,
},
["Flugbefehle"] = {
61281,
},
["Mission abgeschlossen"] = {
61282,
185907,
186143,
186169,
187300,
187316,
187317,
188386,
188490,
188753,
191660,
191692,
191693,
191694,
192238,
192689,
192692,
192693,
192697,
192698,
192700,
192704,
192707,
192712,
193689,
198172,
200877,
200968,
201168,
201170,
201281,
202733,
203855,
204549,
204553,
},
["World Generic Dismount/Cancel Shapeshift"] = {
61286,
105381,
},
["Scriptcast Drake-Summon"] = {
61287,
},
["Geborgter Besen"] = {
61289,
},
["[DND] Has a Borrowed Broom"] = {
61292,
},
["Grüner Protodrache"] = {
61294,
},
["[DND] Dalaran Intellect"] = {
61296,
},
["NPC Cloak"] = {
61297,
68604,
},
["Enttarnen"] = {
61298,
68608,
},
["Globale Abklingzeit"] = {
61304,
337502,
},
["Belobigungsabzeichen der Kirin Tor"] = {
61306,
},
["Belobigungsabzeichen des Wyrmruhpakts"] = {
61308,
},
["Belobigungsabzeichen des Argentumkreuzzugs"] = {
61311,
},
["Belobigungsabzeichen der Schwarzen Klinge"] = {
61312,
420223,
},
["Notfallraketenlader"] = {
61313,
},
["Quest Credit 8346"] = {
61314,
},
["Increased Lava Burst Strike"] = {
61318,
},
["Jokkum Scriptcast"] = {
61319,
},
["Generic Quest Invisibility Detection 1 ON TARGET"] = {
61320,
},
["Item - Holy Shock Increased Healing"] = {
61322,
},
["Shield of the Righteous Damage"] = {
61323,
},
["Increased Lava Burst"] = {
61325,
},
["Forcecast Brann Phase Removal"] = {
61327,
},
["Kampfkraft"] = {
61329,
},
["Riesiges Helmglitzern"] = {
61333,
},
["Extra Large Helm Sparkle"] = {
61334,
},
["Disenchant Visual"] = {
61335,
88962,
},
["Wildherzengebräu"] = {
61340,
},
["Inside Cloak Dome 2 (DND)"] = {
61342,
},
["Dominieren"] = {
61343,
133774,
351758,
387606,
395102,
396275,
},
["Dominiert"] = {
61344,
165225,
165230,
248597,
278985,
280840,
338300,
470350,
470814,
},
["Forcecast World Phase 2"] = {
61347,
},
["Madenhackerjunges"] = {
61348,
},
["Weißes Madenhackerjunges"] = {
61349,
},
["Protodrachenwelpe"] = {
61350,
},
["Kobrajunges"] = {
61351,
},
["Sometimes Heal on Your Crits"] = {
61356,
},
["Pengu"] = {
61357,
},
["Infra-green Vision, Visual Only (DND)"] = {
61358,
},
["Blitzteleport"] = {
61361,
},
["Immerfrostsplitter herstellen"] = {
61363,
},
["[DND] Smoke Trail"] = {
61364,
},
["Infra-green Turbine (DND)"] = {
61366,
},
["Waiting for Airship, Visual"] = {
61372,
},
["Bomber Granted (DND)"] = {
61373,
},
["Waiting for Airship, Horde, Self (DND)"] = {
61377,
},
["[DND] Dalaran - Book_Dwarf_01 Visual"] = {
61378,
},
["Geladenes Schmettern"] = {
61380,
209495,
224570,
297254,
297256,
297430,
400777,
405825,
408403,
},
["Ice Missile State"] = {
61392,
},
["See Hodir's Spear Primer"] = {
61395,
},
["[DND] Dalaran - Book Return"] = {
61397,
},
["Wear Winter Veil Hat, Green (DND)"] = {
61398,
},
["Wear Winter Veil Hat, Red (DND)"] = {
61399,
},
["Wear Winter Veil Hat, Red, Self (DND)"] = {
61400,
},
["Wear Winter Veil Hat, Green, Self (DND)"] = {
61401,
},
["[DND] Dalaran - Book_Human_01 Visual"] = {
61403,
},
["[DND] Dalaran - Book_Human_03 Visual"] = {
61404,
},
["[DND] Dalaran - Book_Human_04 Visual"] = {
61405,
},
["[DND] Dalaran - Book_Troll_02 Visual"] = {
61406,
},
["Fähigkeit lehren"] = {
61414,
},
["Schwarze Blütenkaskade"] = {
61415,
},
["Wächter töten"] = {
61416,
},
["Portaleffekt: Purpursalon"] = {
61419,
134619,
},
["Portaleffekt: Die Violette Zitadelle"] = {
61420,
},
["Verhüttung"] = {
61422,
88424,
312692,
332413,
1253079,
},
["Mammutritt"] = {
61423,
},
["Tundramammut des Reisenden"] = {
61424,
61425,
61447,
},
["Unendlicher Wille"] = {
61426,
},
["Unendliche Geschwindigkeit"] = {
61427,
247108,
247110,
},
["Unendliche Macht"] = {
61428,
139189,
342370,
},
["[DND] Dalaran - Pet Despawn"] = {
61430,
},
["[DND] Dalaran - No Pets Aura"] = {
61431,
},
["[DND] Dalaran - Pet Despawn Delay Aura"] = {
61432,
},
["Narschs Herzschlag"] = {
61438,
},
["Hakmud zum Gehen auffordern"] = {
61440,
},
["Gnimo zum Gehen auffordern"] = {
61441,
},
["Drix zum Gehen auffordern"] = {
61449,
},
["Mojodishu zum Gehen auffordern"] = {
61450,
},
["Zombie stirbt"] = {
61454,
},
["Evil Teleport Visual Only"] = {
61456,
100927,
},
["Familiar der Kirin Tor"] = {
61457,
61472,
61478,
61479,
61486,
},
["Saurfang Slow Down (DND)"] = {
61458,
},
["Großes schwarzes Kriegsmammut"] = {
61465,
61466,
61467,
},
["Diamantgeschliffenes Linsenzielfernrohr"] = {
61468,
61471,
},
["ZP - Effects - Dispel Mechanics (DND)"] = {
61473,
},
["Erhöhter Frostwiderstand 20"] = {
61477,
},
["Tatjanaattrappe"] = {
61484,
},
["Tirion's Gambit Event Credit"] = {
61487,
},
["Copy of Access Control Console"] = {
61488,
},
["Drakuru Despawn Blightblood"] = {
61492,
},
["[DND] First Aid"] = {
61493,
94355,
},
["I'm a Turret (DND)"] = {
61497,
},
["I'm a Shield (DND)"] = {
61498,
},
["I'm a Launcher (DND)"] = {
61499,
},
["Turbo Vehicle (DND)"] = {
61511,
},
["Jettison Passenger (DND)"] = {
61523,
},
["Pirscher teleportieren"] = {
61524,
61537,
},
["Summon Budd PET"] = {
61544,
},
["Force Cast Budd PET Summon"] = {
61545,
},
["Schraubenschlüsselstoß"] = {
61552,
},
["Schwingenzerkracher"] = {
61554,
},
["Kristalliner Greifer"] = {
61555,
},
["Greifen"] = {
61556,
64552,
122415,
217970,
234703,
234704,
242675,
242676,
246598,
251346,
258124,
258125,
268781,
342440,
342441,
342442,
342443,
346808,
374588,
436968,
446073,
446075,
468963,
468964,
1270563,
1270824,
1281793,
1296150,
},
["Kristallinen Greifer beschwören"] = {
61564,
},
["Geister der Verlorenen"] = {
61571,
},
["Allianzbanner"] = {
61573,
87214,
133808,
134107,
134136,
134147,
178686,
178691,
178692,
178693,
1246074,
},
["Hordenbanner"] = {
61574,
134131,
134141,
},
["Zornhammer"] = {
61575,
61576,
},
["Lightning Marker Visual"] = {
61585,
},
["Lightning Marker Visual Effect"] = {
61586,
},
["Lebende Seuche"] = {
61587,
},
["Lodernde Harpune"] = {
61588,
},
["Besudelte Seuche"] = {
61589,
},
["Dämonenseele"] = {
61595,
163073,
208195,
347765,
449614,
449801,
449811,
450510,
1238675,
1238676,
1239715,
},
["[DND] Throw Axe"] = {
61602,
},
["Harrys Flugmaschine"] = {
61604,
61605,
},
["Mal des Blutes"] = {
61606,
61607,
206940,
206945,
224044,
224057,
253553,
305822,
1284503,
1284505,
1284506,
},
["Qual des Zwielichts entfernen"] = {
61608,
},
["Bösartige Viper"] = {
61609,
},
["Auf der Anderen Seite"] = {
61611,
},
["Eure Leiche beschwören"] = {
61612,
},
["Gan'jos Auferstehung"] = {
61613,
},
["Tabitha beschwören"] = {
61615,
},
["Wadenbeißer beschwören"] = {
61616,
},
["Warmes Glühen"] = {
61617,
},
["Tentakel"] = {
61618,
61619,
197778,
201178,
201300,
269430,
277141,
285205,
306259,
405697,
405701,
405767,
405831,
407737,
407742,
407743,
1278771,
1290883,
1290885,
1290888,
1290889,
},
["Blutendes Herz"] = {
61620,
},
["Arthas 2"] = {
61622,
},
["Arthas 3"] = {
61625,
},
["Arthas 2 Forcecast"] = {
61626,
},
["Arthas 3 Forcecast"] = {
61627,
},
["Schiff mit Turm synchronisieren"] = {
61629,
},
["Increased Spell Power 26"] = {
61633,
},
["Teleport To Zone In"] = {
61637,
},
["Loaner Vehicle Speed"] = {
61646,
},
["[DND] Shoot Bow"] = {
61647,
},
["Aspekt des Chamäleons"] = {
61648,
210757,
},
["[DND] Dalaran Well Teleport Aura"] = {
61652,
},
["Riss verschwinden lassen"] = {
61665,
},
["Ruhm des Kreuzfahrers"] = {
61671,
},
["Z-Check"] = {
61678,
},
["Wütendes Starren"] = {
61695,
},
["Nobelgartenei klauen"] = {
61699,
},
["Ehrenpunkte +150"] = {
61700,
},
["Verdächtiges Herumschleichen"] = {
61704,
},
["Summon Noblegarden Bunny Waypoint"] = {
61706,
},
["Malmortis' Herzschlag"] = {
61707,
},
["Summon Noblegarden Bunny"] = {
61708,
},
["Summon Noblegarden Bunny Aura"] = {
61709,
},
["Summon Noblegarden Bunny Visual"] = {
61710,
},
["Summon Noblegarden Bunny Controller"] = {
61712,
},
["Summon Noblegarden Bunny Shimmer"] = {
61713,
},
["Hasenkostüm"] = {
61716,
},
["Blühender Zweig"] = {
61717,
},
["Nobelgartenei legen"] = {
61718,
},
["Nobelgartenfest Nobelgartenei legen Aura"] = {
61719,
},
["Kürzliche Meditation"] = {
61720,
},
["Nature Portal State"] = {
61722,
},
["Spring Rabbit Periodic"] = {
61723,
},
["Springender Frühlingshase"] = {
61724,
},
["Frühlingshase"] = {
61725,
},
["Wandernder Frühlingshase"] = {
61726,
},
["Summon Baby Bunny"] = {
61727,
},
["Verliebter Frühlingshase"] = {
61728,
},
["Threat Proc"] = {
61732,
61733,
94466,
94467,
},
["Nobelgartenhäschen"] = {
61734,
},
["Desillusioniert"] = {
61735,
},
["Summon Baby Bunny Flowers"] = {
61736,
},
["Illidan Kill Credit"] = {
61748,
},
["Illidan Kill Credit Master"] = {
61752,
},
["Jump Get Master's Loc"] = {
61753,
},
["Traumsplitter erschaffen"] = {
61755,
},
["Truthahn anlocken"] = {
61767,
},
["Truthahn fängt an zu brennen"] = {
61768,
},
["Truthahn verbrennt"] = {
61769,
},
["Summon Plump Turkey Bunny"] = {
61771,
},
["Summon Plump Turkey Bunny Aura"] = {
61772,
},
["Fetter Truthahn"] = {
61773,
},
["Reichweitenerhöhung von Richturteilen"] = {
61776,
},
["Sichelklauen"] = {
61778,
},
["Revenge for the Vargul: Challenge Issued Kill Credit"] = {
61779,
},
["Truthahnfedern"] = {
61781,
},
["An Truthahn laben"] = {
61784,
},
["An Moosbeeren laben"] = {
61785,
},
["An Süßkartoffeln laben"] = {
61786,
},
["An Kuchen laben"] = {
61787,
},
["An Gewürzbrotfüllung laben"] = {
61788,
},
["Eine Portion herumgehen lassen"] = {
61789,
},
["Skadis Teleport"] = {
61790,
},
["Servierer für Moosbeeren"] = {
61793,
},
["Servierer für Kuchen"] = {
61794,
},
["Servierer für Gewürzbrotfüllung"] = {
61795,
},
["Servierer für Truthahn"] = {
61796,
},
["Servierer für Süßkartoffeln"] = {
61797,
},
["Can Eat - Cranberries"] = {
61798,
},
["Can Eat - Pie"] = {
61799,
},
["Can Eat - Stuffing"] = {
61800,
},
["Can Eat - Turkey"] = {
61801,
},
["Can Eat - Sweet Potatoes"] = {
61802,
},
["PBTable onSpawn"] = {
61803,
},
["Eine Portion Moosbeeren"] = {
61804,
61833,
},
["Eine Portion Kuchen"] = {
61805,
61838,
},
["Eine Portion Gewürzbrotfüllung"] = {
61806,
61836,
},
["Eine Portion Truthahn"] = {
61807,
61835,
},
["Eine Portion Süßkartoffeln"] = {
61808,
61837,
},
["Eieiei!"] = {
61810,
},
["Fröstelich"] = {
61811,
},
["Dösen"] = {
61812,
61814,
385103,
},
["Mit Truthahn voll"] = {
61813,
},
["Junger Hüpfer!"] = {
61815,
},
["Hoppala"] = {
61817,
},
["Manaflausch!"] = {
61819,
61834,
},
["Bunt gefärbtes Ei"] = {
61820,
1216789,
},
["On Plate - Cranberries, Throw Visual"] = {
61821,
},
["On Plate - Turkey, Throw Visual"] = {
61822,
},
["On Plate - Stuffing, Throw Visual"] = {
61823,
},
["On Plate - Sweet Potatoes, Throw Visual"] = {
61824,
},
["On Plate - Pie, Throw Visual"] = {
61825,
},
["On Plate - Eat Visual"] = {
61826,
},
["Rifle the Bodies: Create Magehunter Personal Effects Cover"] = {
61832,
},
["Moosbeerportionen"] = {
61841,
},
["Truthahnportionen"] = {
61842,
},
["Gewürzbrotfüllungsportionen"] = {
61843,
},
["Süßkartoffelportionen"] = {
61844,
},
["Kuchenportionen"] = {
61845,
},
["Teilen macht Freude"] = {
61849,
388435,
388436,
388437,
388438,
388439,
388440,
},
["Pet Sit"] = {
61853,
61854,
},
["Blizzardbärenbaby"] = {
61855,
},
["Rote Haustierleine"] = {
61856,
},
["Apollos Leine"] = {
61857,
},
["Arena 1 Resil"] = {
61860,
61861,
},
["Luftgewehr schießen"] = {
61862,
61866,
61880,
65577,
67532,
67533,
},
["Erfolgsüberprüfung"] = {
61863,
72706,
72830,
72888,
99763,
101091,
139051,
139264,
389036,
392312,
451880,
1233487,
1276226,
1280939,
},
["Flammende Kugel"] = {
61864,
61865,
62697,
66878,
239253,
239254,
239256,
244856,
250723,
250746,
250754,
250760,
},
["[PH] Squirt Gun"] = {
61868,
},
["Klatschnass"] = {
61870,
84305,
},
["Purple New Instance Portal State"] = {
62170,
},
["Defend the Tree!: Summon Shade of Shadumbra"] = {
61872,
},
["Frühlingsromanze"] = {
61875,
},
["Blitzranken"] = {
61883,
61884,
61886,
61887,
63485,
63486,
76366,
76855,
},
["Überreste des Zwielichts"] = {
61885,
},
["Überwältigende Kraft"] = {
61888,
64637,
90551,
136913,
137553,
189540,
189541,
201464,
211836,
211848,
211851,
211856,
211857,
211858,
211859,
211860,
211865,
211866,
211868,
211869,
211934,
245404,
266180,
271705,
271711,
314826,
353242,
389011,
425017,
425018,
425022,
451024,
452225,
452333,
462813,
1228502,
1228506,
1228510,
1270330,
},
["Kernschmelze"] = {
61889,
68392,
98646,
98649,
105845,
105846,
136479,
277986,
352589,
363408,
363955,
364035,
364038,
365324,
365325,
366309,
366312,
466695,
466703,
466710,
},
["Hochspannung"] = {
61890,
61892,
63498,
63525,
63526,
260890,
338131,
378257,
378258,
461248,
461524,
461525,
1220977,
1220979,
1220985,
1269360,
},
["Spirit Particles (green - Base)"] = {
61894,
},
["Weichschalige Muschel"] = {
61898,
},
["Force Reaction 1"] = {
61899,
88235,
229930,
},
["Fusionsschlag"] = {
61903,
63493,
},
["Random Aggro Periodic (5 sec)"] = {
61906,
},
["Random Aggro Effect"] = {
61907,
},
["Random Aggro Periodic (10 sec)"] = {
61910,
},
["On Plate - Cranberries, Throw Visual, Bounce"] = {
61925,
},
["On Plate - Pie, Throw Visual, Bounce"] = {
61926,
},
["On Plate - Stuffing, Throw Visual, Bounce"] = {
61927,
},
["On Plate - Turkey, Throw Visual, Bounce"] = {
61928,
},
["On Plate - Sweet Potatoes, Throw Visual, Bounce"] = {
61929,
},
["Truthahnsicht"] = {
61931,
},
["Lightning Channel Pre-fight Visual"] = {
61942,
},
["Blitzeis beschwören"] = {
61970,
61989,
},
["Permanent Feign Death (Drowned + Stunned)"] = {
61971,
},
["Füllhorn benutzen"] = {
61972,
},
["Rune der Kraft"] = {
61973,
61974,
61975,
63513,
64320,
116011,
116014,
162112,
162113,
163299,
163301,
178775,
178776,
183158,
230249,
342130,
342172,
},
["isDead Check"] = {
61976,
},
["Elegantes Kleid"] = {
61980,
403604,
},
["Asteroid"] = {
61984,
61985,
},
["Kleines Rehkitz"] = {
61991,
},
["Improved Corruption and Immolate (Updated)"] = {
61992,
},
["Verbessertes Blinzeln"] = {
61995,
1244340,
},
["Blauer Drachenfalke"] = {
61996,
},
["Roter Drachenfalke"] = {
61997,
},
["Verbündeten erwecken"] = {
61999,
461621,
},
["Stinker Periodic"] = {
62000,
},
["Stinker Passive"] = {
62001,
},
["Verliebter Stinker"] = {
62002,
},
["Black Hole Spawn Visual"] = {
62003,
},
["Stinkers gebrochenes Herz"] = {
62004,
},
["Truthahnruf"] = {
62012,
},
["Cosmetic - Heartbroken"] = {
62013,
},
["Truthahnzähler"] = {
62014,
},
["[PH] Kill Counter Visual"] = {
62015,
},
["Kugel aufladen"] = {
62016,
},
["Beschwörungsrune"] = {
62019,
62020,
62273,
215189,
236460,
236461,
236468,
236469,
236705,
236773,
},
["[PH] Kill Counter Visual Max"] = {
62021,
},
["Tief atmen"] = {
62022,
282499,
290289,
339793,
339794,
},
["Knöchel knacken"] = {
62023,
},
["Strecken"] = {
62024,
},
["Test of Strength 4"] = {
62025,
},
["Test of Strength Building"] = {
62026,
},
["Test of Strength Channel"] = {
62027,
},
["Test of Strength End Prerequisite"] = {
62028,
},
["Lungen gefüllt!"] = {
62029,
},
["Versteinernder Atem"] = {
62030,
63980,
80942,
164913,
164914,
164949,
164950,
173175,
173176,
176470,
176473,
192269,
192270,
216065,
325030,
325031,
452926,
},
["Mit den Knöcheln geknackt"] = {
62031,
},
["Ausgestreckt"] = {
62032,
},
["Beißende Kälte"] = {
62038,
62039,
62188,
77760,
77763,
136917,
136991,
136992,
137579,
137580,
166057,
207072,
334678,
356666,
356667,
356668,
373678,
373679,
373681,
377056,
413330,
413331,
},
["Winzige grüne Stoffpuppe"] = {
62040,
},
["Feiertag - Nobelgartenfest Nobelgartenei beschwören Erfolg"] = {
62041,
},
["Midsummer - Ahune - DIES, Achievement"] = {
62043,
},
["Kürbiskuchen"] = {
62044,
66036,
},
["Langsam gerösteter Truthahn"] = {
62045,
66037,
},
["Ganzen Truthahn erschaffen"] = {
62047,
},
["Verdammnisfalke der Illidari"] = {
62048,
},
["Moosbeerenchutney"] = {
62049,
66035,
},
["Gewürzbrotfüllung"] = {
62050,
66038,
},
["Kandierte Süßkartoffel"] = {
62051,
66034,
},
["Lightning Elemental Passive"] = {
62052,
63492,
},
["Blitzgeschoss"] = {
62053,
63491,
83070,
88332,
88357,
94731,
138374,
145002,
191726,
191733,
195108,
196516,
197806,
197813,
198014,
198015,
198016,
210711,
212026,
270210,
271337,
279987,
288487,
390760,
395690,
398471,
450118,
},
["Brüchige Haut"] = {
62055,
},
["Steinerner Griff"] = {
62056,
62166,
63981,
63985,
64224,
64225,
64290,
64292,
84593,
},
["Runenschmettern"] = {
62057,
62058,
62465,
473207,
},
["Holiday Mount Aura"] = {
62059,
},
["Festliches Festtagsreittier"] = {
62061,
},
["Festtagsreittier zum Braufest"] = {
62062,
},
["Turmkontrolle"] = {
62064,
},
["Treues Muli beschwören"] = {
62067,
},
["Scare the Guano Out of Them!: Cast Spell 1 On Target's Master"] = {
62068,
},
["Test of Strength Result Anim"] = {
62072,
},
["Test of Strength Firework, small"] = {
62074,
},
["Test of Strength Firework, medium"] = {
62075,
},
["Packmuli"] = {
62076,
255379,
371978,
},
["Test of Strength Firework, large"] = {
62077,
},
["Armschienen des rasenden Zyklons"] = {
62081,
},
["Bunny Firework Aura, large"] = {
62082,
},
["Bunny Firework Aura, medium"] = {
62083,
},
["Bunny Firework Aura, small"] = {
62084,
},
["Test der Stärke"] = {
62085,
},
["Test of Strength, Channel Firework, large"] = {
62086,
},
["Des Spitzels List"] = {
62088,
},
["Schuhglanz"] = {
62089,
},
["Gesegnetes Kräuterbündel erschaffen"] = {
62090,
},
["Gesegnetes Kräuterbündel"] = {
62092,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 1"] = {
62094,
},
["Orakelspritzer"] = {
62103,
},
["To'kinis Blasrohr"] = {
62105,
},
["Tails Up: Summon Female Frost Leopard"] = {
62108,
},
["Tails Up: Aura"] = {
62109,
},
["Tails Up: Gender Master"] = {
62110,
},
["Süße Träume"] = {
62112,
356506,
356507,
356508,
1262372,
},
["Force Foul Bear Carcass Sample"] = {
62113,
},
["Fluss des Wissens"] = {
62114,
},
["Kraft der Titanen"] = {
62115,
},
["Tails Up: Summon Female Icepaw Bear"] = {
62116,
},
["Tails Up: Force Leopard Summon"] = {
62117,
},
["Tails Up: Force Bear Summon"] = {
62118,
},
["Hand der Abrechnung"] = {
62124,
210487,
221710,
247956,
420095,
},
["Horn des Elementarfurors erklingen lassen"] = {
62125,
},
["Force Cast Horn of Elemental Fury"] = {
62128,
},
["Sterne"] = {
62134,
},
["Teleport zum Inneren der Violetten Festung"] = {
62138,
62139,
},
["Captive Animal: Force Cast from Cage"] = {
62141,
},
["Tierkäfig öffnen"] = {
62143,
},
["Captive Animal: Dummy from Player"] = {
62144,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 2"] = {
62145,
},
["Unerschrockener Heldenmut"] = {
62146,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 3"] = {
62149,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 1"] = {
62150,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 2"] = {
62151,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 3"] = {
62152,
},
["Coaxing the Spirits: Taldan's spirit 1"] = {
62153,
},
["Coaxing the Spirits: Taldan's spirit 2"] = {
62154,
},
["Coaxing the Spirits: Taldan's spirit 3"] = {
62155,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 1"] = {
62156,
},
["Steinhautgargoyle"] = {
62157,
333118,
},
["Rune des Steinhautgargoyles"] = {
62158,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 2"] = {
62159,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 3"] = {
62160,
},
["Three Hammers to Break: Villain Aura"] = {
62164,
},
["Taxi nach Gallgrimm"] = {
62167,
},
["[DND] Darkmoon Cannon Target Area Aura A"] = {
62171,
},
["Wie aus der Kanone geschossen!"] = {
62172,
},
["Ins Schwarze!"] = {
62173,
},
["[DND] Darkmoon Cannon Target Area Aura B"] = {
62174,
},
["Guter Schuss!"] = {
62175,
},
["Windreißerstiefel"] = {
62176,
},
["Windreißergamaschen"] = {
62177,
},
["Darkmoon Cannon Target Area Aura C"] = {
62178,
},
["Schlechter Schuss!"] = {
62179,
},
["[DND] Landing Result!"] = {
62180,
},
["Frühlingsfrack"] = {
62181,
},
["Activate Lightning Orb Periodic"] = {
62184,
},
["Black Hole Trigger"] = {
62185,
1290069,
},
["Blitzkugel aufgeladen"] = {
62186,
62278,
},
["Getroffen!"] = {
62187,
},
["Schwarzes Loch beschwören"] = {
62189,
},
["Call Down the Thunder: Spirit Passenger Aura"] = {
62191,
},
["Cosmetic - Ribbon Trail State Visual"] = {
62192,
101511,
105561,
110643,
120522,
},
["Call Down the Thunder: Spirit Channel"] = {
62193,
},
["Call Down the Thunder: Spirit Explosion"] = {
62194,
},
["Call Down the Thunder: Vortex Bunny Whirlwind"] = {
62197,
},
["Titanbeschlag"] = {
62201,
62202,
},
["Instabiler Sonnenstrahl"] = {
62207,
62211,
62216,
62221,
62243,
62449,
62450,
62866,
62868,
62921,
64088,
},
["Photosynthese"] = {
62209,
274902,
278185,
278186,
278188,
},
["Namen spiegeln"] = {
62214,
143241,
143242,
283706,
378145,
389246,
},
["Manawogen"] = {
62215,
},
["Überspringender Blitz löschen"] = {
62222,
},
["Bunny Firework Aura, controller"] = {
62223,
},
["Vortexverbindung"] = {
62232,
},
["Instabiles Blitzgeschoss"] = {
62238,
},
["Hellblatts Fluxus"] = {
62239,
62251,
62252,
62262,
},
["Solarflimmern"] = {
62240,
62920,
64087,
},
["Paralytisches Feld"] = {
62241,
63540,
},
["Eisiges Prisma"] = {
62242,
},
["Kanonenkugel!"] = {
62244,
},
["Hellblatts Fluxus CD"] = {
62255,
},
["Titanenwache"] = {
62257,
},
["Cooldown: Creature Special 1 (2s)"] = {
62258,
},
["Brightleaf Flux CD 2"] = {
62260,
},
["[DND] Tonk Target Tracker"] = {
62264,
},
["Panzerzielsucher"] = {
62265,
62280,
},
["Trigger 3 Adds"] = {
62266,
},
["Rune des Todes"] = {
62269,
63490,
},
["Unzerstörbare Heilungsverstärker"] = {
62271,
},
["Raelorasz' Funken"] = {
62272,
},
["Eiserne Wurzeln"] = {
62275,
62282,
62283,
62284,
62438,
62439,
62861,
62862,
62929,
62930,
63598,
64229,
},
["Ummantelung des Blitzes"] = {
62276,
},
["Zielselbstzerstörung"] = {
62281,
},
["Dornenschwarm"] = {
62285,
62931,
63239,
63552,
64060,
64071,
64072,
64073,
},
["Teer"] = {
62286,
62287,
111731,
111732,
111733,
111734,
111735,
115613,
377695,
377703,
},
["Passiver Teer"] = {
62288,
},
["Call Down the Thunder: Spirit Channel Effect"] = {
62291,
},
["Kosmischer Schlag"] = {
62293,
62295,
62301,
62304,
62311,
64596,
64597,
64598,
138229,
138232,
252630,
252634,
364902,
366689,
},
["Spotlight (Red)"] = {
62296,
},
["Hodirs Furor"] = {
62297,
62533,
},
["Dummy Attack"] = {
62298,
},
["Cosmic Smash Visual State"] = {
62300,
},
["Ride Vehicle (Scales w/ Gear)"] = {
62309,
62455,
65030,
65031,
},
["Call Down the Thunder: Vortex Beam"] = {
62313,
},
["Cosmetic - Abolish Magic (visual only)"] = {
62314,
},
["Stachelpfeil"] = {
62318,
217200,
246152,
284228,
284253,
284254,
284255,
284257,
284258,
325234,
420474,
1282660,
1302769,
},
["Aura der Schnelligkeit"] = {
62320,
221741,
221744,
},
["Runischer Schlag"] = {
62322,
},
["Hakenwurf"] = {
62323,
355179,
355282,
355283,
472490,
},
["Unter die Gürtellinie"] = {
62326,
86740,
},
["Runenblitz"] = {
62327,
62445,
199770,
199823,
426541,
},
["Runische Besserung"] = {
62328,
62446,
},
["Hookshot Aura"] = {
62336,
},
["Versteinerte Rinde"] = {
62337,
62379,
62933,
164713,
},
["Runenbarriere"] = {
62338,
280010,
280132,
287976,
287978,
},
["Passagier geladen"] = {
62340,
},
["Schallspeer"] = {
62342,
80555,
},
["Fäuste aus Stein"] = {
62344,
162348,
162349,
456438,
},
["Volldampf voraus!"] = {
62346,
62355,
64871,
64872,
67797,
67798,
160194,
160195,
183923,
248783,
},
["Black Hole Target Visual"] = {
62348,
},
["Worgtatar"] = {
62350,
},
["Gebrochene Knochen"] = {
62354,
62356,
149537,
157354,
},
["Geschmolzen"] = {
62373,
62530,
62531,
252713,
288527,
1239191,
},
["Verfolgt"] = {
62374,
157256,
251840,
303524,
303526,
1293477,
1305858,
1305863,
1306257,
1306258,
1306274,
1306275,
},
["Rammbock"] = {
62376,
156643,
156646,
394312,
394313,
},
["Puppet Strings 1"] = {
62377,
},
["Puppet Strings 2"] = {
62378,
},
["Spröde"] = {
62382,
187714,
187716,
187793,
192517,
201523,
214964,
236422,
1244248,
1249705,
},
["Große Inschrift des Gladiators"] = {
62384,
},
["Hellblatts Essenz"] = {
62385,
62968,
65585,
65761,
},
["Steinrindes Essenz"] = {
62386,
65590,
},
["Eisenasts Essenz"] = {
62387,
62713,
65586,
},
["Teleportreichweite"] = {
62388,
},
["Blitzkugel beschwören"] = {
62391,
267356,
},
["Vernichtender Blitz"] = {
62392,
62393,
},
["Flammendüsen"] = {
62396,
63847,
144464,
148828,
148875,
167706,
173612,
173615,
177291,
179898,
191288,
280113,
460903,
460904,
460916,
},
["Aura of Celerity Visual"] = {
62398,
},
["Kern überladen"] = {
62399,
},
["Geschosssalve"] = {
62400,
62401,
77477,
224018,
276997,
276998,
276999,
277000,
284175,
303156,
1253007,
1253008,
1253009,
1253010,
},
["Sengende Flamme"] = {
62402,
76246,
76247,
77840,
77966,
77974,
77982,
78384,
78385,
262405,
442533,
442534,
455875,
},
["Explosiver Lockvogel 2.0"] = {
62405,
},
["Astrales Öl"] = {
62408,
62409,
},
["Elixier des Wasserwandelns"] = {
62410,
},
["Flammen schüren"] = {
62412,
135614,
151451,
151452,
151455,
151457,
174579,
174580,
178456,
329425,
329426,
383845,
383846,
393827,
402887,
402909,
402966,
426950,
429617,
444318,
},
["Zündkerzen reinigen"] = {
62416,
},
["Getriebe justieren"] = {
62419,
},
["Zündkerzen reinigen!"] = {
62422,
},
["Flammen schüren!"] = {
62423,
},
["Getriebe justieren!"] = {
62424,
},
["Druck auf Waffensystemen leiten"] = {
62425,
},
["Druck auf Räder leiten"] = {
62426,
},
["In Katapult geladen"] = {
62427,
},
["In Katapult laden"] = {
62428,
64414,
},
["Feuer absorbieren"] = {
62430,
76068,
81196,
},
["Motor starten"] = {
62432,
62472,
},
["Ingenieursanleitung für den Verwüster"] = {
62433,
},
["Hilfemodus verlassen"] = {
62434,
},
["Motoreneffizienz"] = {
62435,
},
["Verstärkte Eiserne Wurzeln"] = {
62440,
63601,
},
["Irdene Beinrüstung"] = {
62447,
62448,
},
["Frostis Halsband erschaffen"] = {
62456,
},
["Runenmachtbonus"] = {
62458,
},
["Runenmacht für 'Eisketten'"] = {
62459,
},
["Schneewehe"] = {
62463,
389794,
389823,
389831,
390171,
398721,
398722,
398734,
398735,
398736,
398737,
398738,
398739,
433364,
433365,
433373,
433374,
433375,
433376,
433377,
433378,
1234314,
1235841,
1266178,
1266193,
},
["Sichere Zone"] = {
62464,
65705,
88350,
},
["Ausgelaugt"] = {
62467,
89756,
146639,
225247,
233626,
246046,
247785,
248941,
253552,
287863,
289019,
291530,
293028,
294980,
302333,
319735,
321355,
321753,
322695,
323878,
324004,
324378,
324448,
325448,
327624,
327960,
329307,
338215,
352911,
360931,
429843,
1237046,
1238013,
1244463,
1268827,
1269141,
1271205,
},
["Betäubender Donner"] = {
62470,
},
["Erhöhte Geschwindigkeit"] = {
62471,
242523,
242527,
},
["Munition nachladen"] = {
62473,
},
["Systemabschaltung"] = {
62475,
},
["Gefrorene Schläge"] = {
62478,
62867,
63511,
63512,
64544,
64545,
},
["Kiste greifen"] = {
62479,
62482,
67387,
183458,
},
["Granaten"] = {
62480,
62481,
},
["Steinrindes Essenzkanalisierung"] = {
62483,
65589,
},
["Eisenasts Essenzkanalisierung"] = {
62484,
65588,
},
["Hellblatts Essenzkanalisierung"] = {
62485,
65587,
},
["Konstrukt aktivieren"] = {
62488,
63850,
},
["Blaues Pyrit"] = {
62489,
68605,
},
["Pyritfass werfen"] = {
62490,
},
["Schössling von Teldrassil"] = {
62491,
62498,
62499,
62504,
},
["Schockgranate"] = {
62492,
62645,
244722,
244729,
244737,
},
["Flüssiges Pyrit"] = {
62494,
62496,
},
["Greifbar"] = {
62495,
},
["Final Flame Quest Complete"] = {
62497,
},
["sdfds"] = {
62500,
},
["Kasten zerschmettern"] = {
62501,
},
["Schrein zerschmettern"] = {
62502,
65272,
},
["Harpune ansetzen"] = {
62503,
},
["Harpunenschuss"] = {
62505,
62509,
63524,
63657,
63658,
63659,
},
["Wildfeuerflasche"] = {
62506,
},
["Berührung der Vorherrschaft"] = {
62507,
62565,
},
["Welpe aus Dun Morogh"] = {
62508,
},
["Fledermäuschen aus Tirisfal"] = {
62510,
62545,
62547,
},
["Of Their Own Design: Bathran's Corpse Fire"] = {
62511,
},
["Force Moonstalker Hair"] = {
62512,
},
["Skorpion aus Durotar"] = {
62513,
62679,
},
["Alarmierender Aufziehroboter"] = {
62514,
},
["Force Moonstalker Hair Dummy"] = {
62515,
},
["Lamm aus Elwynn"] = {
62516,
62703,
62704,
},
["Elunes Ausstrahlung"] = {
62517,
},
["Elune's Presence Dummy"] = {
62518,
},
["Einstimmung auf die Natur"] = {
62519,
210590,
},
["Einstimmung auf die Natur - Stapelverringerung (25)"] = {
62521,
},
["Einstimmung auf die Natur - Stapelverringerung (2)"] = {
62524,
},
["Einstimmung auf die Natur - Stapelverringerung (10)"] = {
62525,
},
["Berührung von Eonar"] = {
62528,
62892,
},
["Griff des Konservators"] = {
62532,
},
["Harpoon Shot Dummy"] = {
62534,
},
["Froschkuss"] = {
62536,
},
["Froschliebe"] = {
62537,
},
["Healthy Spore Visual"] = {
62538,
},
["Passagier 2 auswerfen"] = {
62539,
},
["Ride Vehicle (Rope)"] = {
62540,
},
["Potente Pheromone"] = {
62541,
64321,
},
["Küken aus Mulgore"] = {
62542,
62585,
62586,
},
["Maiden of Ashwood Lake Transform"] = {
62550,
},
["Eschenbrand beschwören"] = {
62554,
},
["Strandkriecher"] = {
62561,
62587,
62588,
},
["Peitschling aus dem Am'mental"] = {
62562,
},
["Verzauberter Besen"] = {
62564,
62570,
62571,
384789,
1215346,
1218618,
1230097,
1246904,
},
["[DND] Scourge Minion Effect"] = {
62567,
},
["Geschenk der Lebensbinderin beschwören"] = {
62568,
},
["Geschenk der Lebensbinderin"] = {
62572,
64185,
256338,
256351,
257619,
261239,
467892,
},
["Lanze blockiert"] = {
62573,
},
["Warz-Ex Lippenbalsam"] = {
62574,
445525,
},
["Schildbrecher"] = {
62575,
62626,
64342,
64590,
64595,
64686,
65147,
66480,
68504,
125492,
125493,
125506,
125507,
372375,
372377,
},
["Lifebinder's Gift Visual"] = {
62579,
},
["Warzen!"] = {
62581,
},
["Healthy Spore Summon - NW"] = {
62582,
},
["Lebensbindende Heilung"] = {
62584,
},
["Furor der Natur"] = {
62589,
62590,
63570,
63571,
65455,
248083,
248521,
248522,
370695,
370701,
370704,
},
["Creature - Healthy Spore Summon (NE)"] = {
62591,
},
["Creature - Healthy Spore Summon (SE)"] = {
62592,
},
["Creature - Healthy Spore Summon (SW)"] = {
62593,
},
["Standarte des Champions von Sturmwind"] = {
62594,
62727,
62728,
},
["Standarte des Streiters von Sturmwind"] = {
62595,
},
["Standarte des Recken von Sturmwind"] = {
62596,
},
["Dryadenspeer"] = {
62599,
},
["Lanciert!"] = {
62607,
387155,
},
["Argentumknappe"] = {
62609,
258663,
},
["Stachel des Skorpions aus Durotar"] = {
62610,
},
["Summon Scripted Hippogryph"] = {
62616,
},
["Forcecast Summon Scripted Hippogryph"] = {
62617,
},
["Machtwort: Barriere"] = {
62618,
81782,
115725,
146810,
204756,
204760,
},
["Pheromone"] = {
62619,
122835,
123092,
123100,
123109,
123118,
123808,
128573,
129815,
129817,
130662,
357145,
357149,
},
["TAR Pedestal - Trainer, Death Knight"] = {
62621,
},
["TAR Pedestal - Runeforge"] = {
62622,
},
["Sonnenstrahl"] = {
62623,
62872,
64201,
78675,
78808,
81261,
97547,
122780,
122782,
122789,
129888,
129889,
129891,
165282,
165283,
165286,
177454,
295521,
295532,
295533,
300660,
300678,
300682,
311930,
313030,
420231,
420235,
421399,
421934,
421935,
421936,
422955,
422957,
1244290,
1255931,
1255932,
1255933,
1255934,
1264225,
1264226,
1264227,
},
["Vorräte der Splitterspeere verbrennen"] = {
62624,
},
["NPC Hit Buffs"] = {
62627,
},
["Selbstfurcht"] = {
62628,
68326,
},
["NPC - Fight Timer Expire Trigger"] = {
62638,
},
["Storm Lasher Visual"] = {
62639,
},
["Storm Lasher Visual 2"] = {
62640,
},
["Random Lightning Visual Arc Up v2.0"] = {
62641,
},
["Random Lightning Visual Arc Up Effect"] = {
62642,
},
["Keeper Active"] = {
62647,
},
["Blitzpeitsche"] = {
62648,
62939,
78460,
87762,
87765,
88963,
131788,
136845,
136846,
136850,
137499,
139771,
201097,
201099,
201100,
201101,
201308,
212014,
212015,
},
["Härte des Frosts"] = {
62650,
},
["Anstürmen ausweichen"] = {
62656,
},
["Tournament - Quest - Charge Dummy Hit"] = {
62658,
},
["Woge der Nacht"] = {
62662,
65768,
},
["Gehärtete Rinde"] = {
62663,
62664,
64190,
64191,
337656,
},
["Verletzlich!"] = {
62665,
62891,
},
["Alliance: See Scout Thaelrid's Invisibility"] = {
62667,
},
["Scout Thaelrid: Invisibility Quest Zone-Specific 1"] = {
62668,
},
["Widerstandskraft der Natur"] = {
62670,
},
["Schnelligkeit des Gedankens"] = {
62671,
},
["Tournament - Quest - Block Dummy Hit"] = {
62672,
},
["Tournament - Quest - Special Attack Dummy Hit"] = {
62673,
},
["Robopieps"] = {
62674,
62675,
62676,
},
["[DND] Scourge Lt. Aura"] = {
62677,
},
["Verbündete der Natur beschwören"] = {
62678,
62873,
65626,
},
["Flammenstrahlen"] = {
62680,
62681,
63472,
175576,
175577,
175579,
177554,
206710,
278115,
308939,
},
["Tiefenladungsdetonation"] = {
62682,
},
["Murloc Kill Credit"] = {
62683,
},
["Tiefenladung aktivieren"] = {
62684,
},
["Summon Wave - 1 Mob"] = {
62685,
},
["Summon Wave - 3 Mob"] = {
62686,
},
["Summon Wave Effect - 10 Mob"] = {
62687,
},
["Summon Wave - 10 Mob"] = {
62688,
},
["Murloc Aggro Pulse"] = {
62689,
},
["Bogenschuss eines Verteidigers von Mor'shan"] = {
62691,
},
["Aura der Verzweiflung"] = {
62692,
64848,
365235,
365636,
},
["Forcecast Bind Sight"] = {
62694,
},
["Bind Sight to Depth Charge"] = {
62695,
},
["Harpunenfeuer"] = {
62696,
},
["[DND] Mount force Master to End Duel"] = {
62698,
},
["Wolf des Waldes von Elwynn"] = {
62701,
},
["Furor des Sturms"] = {
62702,
75945,
},
["Automatische Reparatur"] = {
62705,
354668,
},
["Packen"] = {
62707,
62708,
62711,
62712,
63535,
151098,
151100,
153731,
153733,
153736,
153739,
181356,
185638,
185650,
188079,
188080,
367465,
387987,
387988,
387990,
387992,
1233208,
1280590,
1282839,
},
["Gegenangriff!"] = {
62709,
},
["Strong Guy Sundering Thrust Aura"] = {
62710,
},
["Red Evocation Vidual"] = {
62715,
},
["Schlackentopf"] = {
62717,
63477,
65720,
65722,
65723,
},
["White Banish State Large"] = {
62718,
},
["Green Banish State Large"] = {
62720,
},
["Tournament - Mounted Melee - GOSSIP - Initiate Combat"] = {
62722,
},
["Sieg im berittenen Kampf"] = {
62724,
62770,
62771,
62995,
62996,
63049,
63516,
63596,
},
["Tournament - Mounted Melee - MOUNT IS DEAD - End Combat"] = {
62726,
},
["Tiefenladung beschwören"] = {
62730,
},
["Gehärtet"] = {
62733,
67727,
67741,
82839,
155240,
169302,
169570,
179785,
192188,
353998,
354001,
354003,
363213,
363214,
1299650,
},
["Sturmwindbanner"] = {
62736,
},
["Eisenschmiedebanner"] = {
62737,
},
["Sen'jinbanner"] = {
62738,
},
["Darnassusbanner"] = {
62739,
},
["Exodarbanner"] = {
62740,
},
["Gnomereganbanner"] = {
62741,
},
["Orgrimmarbanner"] = {
62742,
},
["Unterstadtbanner"] = {
62743,
},
["Silbermondbanner"] = {
62744,
},
["Donnerfelsbanner"] = {
62745,
},
["Argentumgrunzling"] = {
62746,
258683,
258685,
},
["Stag Fire Wall"] = {
62756,
},
["Fokuskostenmodifikator für Grundangriffe"] = {
62762,
},
["Fluch des Eises brechen"] = {
62767,
},
["Sommerlichen Himmelswappenrock herstellen"] = {
62768,
},
["Sommerlichen Flammenwappenrock herstellen"] = {
62769,
},
["Gorats Geist beschwören"] = {
62772,
},
["Turnierstürmer beschwören"] = {
62774,
},
["Betäubender Wutanfall"] = {
62775,
62776,
},
["Wurfspeer werfen"] = {
62778,
77663,
311792,
364955,
373924,
},
["Turnierwidder beschwören"] = {
62779,
},
["Turnierroboschreiter beschwören"] = {
62780,
},
["Turnierelekk beschwören"] = {
62781,
},
["Turniernachtsäbler beschwören"] = {
62782,
},
["Turnierwolf beschwören"] = {
62783,
},
["Turnierraptor beschwören"] = {
62784,
},
["Turnierkodo beschwören"] = {
62785,
},
["Turnierfalkenschreiter beschwören"] = {
62786,
},
["Turnierschlachtross beschwören"] = {
62787,
},
["Force Tuft of Mottled Doe Hair"] = {
62788,
},
["Herz überladen"] = {
62789,
},
["Energiekugel"] = {
62790,
62826,
132809,
474308,
474396,
1213841,
1244531,
1270479,
1270481,
1270483,
},
["Gorats Bogenschuss"] = {
62792,
},
["Harpuniert"] = {
62794,
153701,
259821,
259823,
295171,
},
["Aus der Balance bringen"] = {
62798,
62799,
},
["Clear Spirit Quests"] = {
62802,
},
["Ritual Bond Quest Complete"] = {
62803,
},
["Truppenkommandant der Schildwachen"] = {
62805,
},
["Schnur einholen"] = {
62806,
},
["Sternenlicht"] = {
62807,
87854,
188038,
411017,
411018,
411019,
1238333,
},
["Bowshot Impact Flame Patch"] = {
62811,
},
["Val'anyr formen, den Hammer der Uralten Könige"] = {
62812,
},
["Schnur geben"] = {
62813,
},
["Summon Elendilad"] = {
62814,
},
["Elendilad Summon Script"] = {
62815,
},
["AI Cast Summon Elendilad"] = {
62816,
},
["Umhang des Cenarius"] = {
62817,
},
["Wärmendes Feuer"] = {
62819,
62821,
},
["Folterkäfig öffnen"] = {
62820,
},
["Wärmendes Feuer herbeizaubern"] = {
62823,
},
["Start Escort: Force Cast from Shatterspear Cage"] = {
62824,
},
["Start Escort: Dummy from Player"] = {
62825,
},
["Roboter wiederaufladen"] = {
62828,
62831,
62835,
},
["A Squad of Your Own: Summon Sentinels"] = {
62830,
},
["Schrottreparatur"] = {
62832,
},
["Kämpfender Fisch"] = {
62833,
},
["Bumm!"] = {
62834,
189724,
342729,
342764,
384377,
431263,
},
["Schlackenverstärkung"] = {
62836,
63536,
},
["Respect for the Fallen: Create Feero's Holy Hammer Cover"] = {
62837,
},
["Respect for the Fallen: Create Feero's Holy Hammer"] = {
62838,
},
["Respect for the Fallen: Create The Purifier's Prayer Book Cover"] = {
62839,
},
["Anstürmen kontern"] = {
62846,
64454,
},
["NPC Appearance - Valiant 02"] = {
62847,
},
["Lasher Revive Visual"] = {
62848,
},
["Lasher Water Revive Visual"] = {
62849,
},
["Blutinfusion"] = {
62850,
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
263021,
1293969,
1298484,
},
["Storm Lasher Revive Visual"] = {
62851,
},
["NPC Appearance - Champion 01"] = {
62852,
},
["Lanze ausgerüstet"] = {
62853,
},
["Holzfälleraxt"] = {
62854,
258430,
259001,
289744,
290150,
},
["Baum fällen"] = {
62855,
62990,
63995,
64605,
210574,
210586,
1233533,
1233534,
1233636,
},
["Sandkastentiger"] = {
62857,
107926,
135007,
135008,
135009,
},
["Dinah Dummy Spell"] = {
62858,
},
["Summon Possessed Nightsaber"] = {
62860,
64405,
64406,
64407,
65150,
65151,
66158,
},
["Respect for the Fallen: Warning Dummy Aura"] = {
62864,
},
["Lifebinder's Gift Summon"] = {
62869,
},
["Lifebinder's Gift Trigger Missile"] = {
62870,
},
["Berittenes Duell"] = {
62875,
},
["Flash Freeze Initial Aggro Hodir"] = {
62878,
62879,
},
["Strahlverbindung"] = {
62881,
},
["HÄMMERN!"] = {
62882,
62886,
62913,
},
["RÜCKHAND!"] = {
62883,
62887,
},
["PARIEREN!"] = {
62884,
},
["Brutusk reiten"] = {
62885,
62896,
},
["GEGENANGRIFF!"] = {
62888,
62889,
},
["Ride Brutusk Kill Credit"] = {
62890,
},
["Blauer Himmelsstrahl"] = {
62893,
63769,
},
["Roter Himmelsstrahl"] = {
62894,
63772,
},
["Grüner Himmelsstrahl"] = {
62895,
63771,
64117,
},
["Blitzender Himmelsstrahl"] = {
62897,
63773,
},
["Beam Target State"] = {
62898,
62914,
114581,
127658,
},
["Mimirons Inferno"] = {
62909,
62910,
},
["Summon Razorscale Dwarf"] = {
62916,
},
["Cosmetic - Entangling Roots Visual"] = {
62923,
262737,
334361,
},
["Eisenzwerghüter beschwören"] = {
62926,
},
["Prismatischer schwarzer Diamant"] = {
62941,
},
["Runenverstärkung"] = {
62942,
},
["Aufziehbarer Zugzerstörer"] = {
62943,
62949,
},
["Freya Summon Chest"] = {
62950,
62952,
62953,
62954,
62955,
62956,
62957,
62958,
},
["Brutusk Summon Aura"] = {
62966,
},
["Glyphe 'Sternensog'"] = {
62971,
},
["Auf der Hut!"] = {
62972,
},
["Schaumstoffschwertangriff"] = {
62973,
},
["Überschallhupe"] = {
62974,
184244,
377697,
},
["Blitzsäule"] = {
62976,
63238,
139185,
139187,
140118,
348609,
348610,
},
["Wächter beschwören"] = {
62978,
62979,
63031,
100545,
134677,
144973,
213210,
214687,
292402,
297331,
302473,
307988,
307989,
307990,
307992,
307994,
307996,
307998,
317522,
318879,
339631,
339641,
369948,
1287927,
1287940,
},
["Protect Caravan Quest Complete"] = {
62980,
},
["Uneingetauchtes Gebräu"] = {
62981,
},
["Tödlicher Blick"] = {
62983,
},
["Schaumstoffschwertständer"] = {
62985,
},
["Cosmetic Left Hand Chain"] = {
62988,
},
["Tournament - Mounted Melee - DISMOUNT sanctuary - End Combat"] = {
62989,
},
["Gepömpft!"] = {
62991,
},
["Cosmetic Right Hand Chain"] = {
62992,
},
["Erfüllen"] = {
62993,
234775,
236812,
236813,
315611,
315696,
326093,
359575,
359708,
373798,
417962,
1246956,
1251017,
1251416,
1256227,
1256228,
1264909,
1269187,
1288903,
},
["Schaumstoffschwertniederlage"] = {
62994,
},
["Plasmaeruption"] = {
62997,
64529,
64542,
},
["Geißelbetäubung"] = {
62999,
},
["Geißel niedertrampeln"] = {
63000,
63001,
},
["[DND] NPC Slow"] = {
63004,
},
["Herausforderer"] = {
63005,
241963,
241965,
},
["Aggregationspheromone"] = {
63006,
},
["Wächterpheromone"] = {
63007,
},
["Peon Dummy 00"] = {
63011,
},
["Freilassungspheromone"] = {
63012,
},
["Displace Roots"] = {
63013,
63017,
63019,
63044,
},
["Astranaar Bound: Character Force Cast From Gossip"] = {
63020,
},
["Nachtsäbler nach Astranaar reiten"] = {
63021,
},
["Astranaar Bound: Summon Avana's Nightsaber"] = {
63022,
},
["Gravitationsbombe"] = {
63024,
63025,
64233,
64234,
209869,
209870,
209871,
227738,
227739,
227741,
235061,
1224429,
},
["Summon Aspirant Test NPC"] = {
63026,
},
["Force Cast"] = {
63028,
63127,
63171,
63172,
63174,
63175,
112962,
153281,
153289,
153685,
153765,
154069,
154684,
154984,
155011,
155013,
155391,
155543,
155549,
155563,
155619,
155889,
156549,
156788,
157918,
159184,
161705,
161742,
161750,
161779,
162064,
164660,
164663,
164682,
164972,
164994,
165175,
165307,
165315,
165321,
165323,
165326,
165327,
167560,
169325,
181020,
181031,
181042,
182608,
182611,
200579,
202369,
202371,
},
["Bedrohliches Wallen"] = {
63030,
267309,
},
["Player On Tournament Mount"] = {
63034,
},
["Remove Mounted Aura"] = {
63035,
},
["Dunkle Salve"] = {
63038,
252372,
327675,
327683,
327692,
327693,
328033,
1241583,
},
["Target Cast Summon Wood"] = {
63040,
},
["Summon Wood"] = {
63043,
},
["Harpunenmörser"] = {
63045,
},
["Harpoon Mortar Effect"] = {
63046,
},
["Wächterpeitsche"] = {
63047,
63550,
},
["Cosmetic - Loot Sparkles"] = {
63048,
92376,
111640,
159992,
464044,
},
["Geistige Gesundheit"] = {
63050,
63786,
287740,
307831,
308997,
316295,
317324,
318335,
318336,
},
["Ashenvale Stalker Stealth"] = {
63051,
},
["Summon Ashenvale Stalker"] = {
63052,
},
["Quest Credit - Trigger - Aspirant"] = {
63053,
},
["Spawn Lorien"] = {
63054,
},
["Bestäuben"] = {
63059,
},
["Quest Credit - Trigger - 01"] = {
63060,
63597,
},
["Quest Credit - Trigger - 02"] = {
63061,
},
["Quest Credit - Trigger - 03"] = {
63062,
},
["Quest Credit - Trigger - 04"] = {
63063,
},
["Quest Credit - Trigger - 05"] = {
63064,
},
["Grab untersuchen"] = {
63070,
},
["Schlangenartefakt, Credit"] = {
63071,
},
["Sandal Artifact Credit"] = {
63073,
},
["Liberty Artifact Credit"] = {
63074,
},
["Tablet Artifact Credit"] = {
63075,
},
["Saronitdämpfe beschwören"] = {
63081,
},
["Avana's Nightsaber: Abandon Vehicle"] = {
63083,
},
["Ominous Cloud Visual"] = {
63084,
},
["Gebrochener Lebensbund"] = {
63085,
},
["Pfeile in Brust"] = {
63088,
},
["Saronite Fog Visual"] = {
63096,
},
["Luara's Nightsaber: Abandon Vehicle"] = {
63098,
},
["Astranaar Bound: Summon Luara's Nightsaber"] = {
63099,
},
["Riding Nightsaber to Maestra's Post"] = {
63100,
},
["Sentinel Luara: Character Force Cast From Gossip"] = {
63101,
},
["Spieler freischalten"] = {
63103,
63104,
63105,
},
["Army of the Dead (Spawn)"] = {
63107,
},
["Gorka Dummy 00"] = {
63110,
},
["Frostspeer"] = {
63111,
63562,
},
["Summon Iron Dwarves"] = {
63114,
63115,
63116,
63968,
63969,
63970,
},
["Frostbiss"] = {
63118,
63563,
152038,
152041,
152042,
372514,
404161,
1265400,
1265402,
},
["Blocken!"] = {
63119,
64192,
},
["Maloric betäuben"] = {
63124,
},
["Maloric suchen"] = {
63125,
63126,
},
["Schildstufe 1"] = {
63130,
},
["Schildstufe 2"] = {
63131,
},
["Schildstufe 3"] = {
63132,
},
["Aufladungen löschen"] = {
63133,
},
["Saras Segen"] = {
63134,
63745,
},
["Summon Iron Dwarf Watcher"] = {
63135,
},
["Umarmung des Winters"] = {
63136,
63564,
},
["Summon Valiant Test"] = {
63137,
63173,
},
["Saras Eifer"] = {
63138,
63747,
},
["Summon Champion Test"] = {
63144,
63176,
},
["Saronitanimus beschwören"] = {
63145,
},
["Incapacitate Maloric (Player)"] = {
63146,
},
["Saras Wut"] = {
63147,
63744,
},
["Gewalttätige Erde"] = {
63149,
63547,
172347,
},
["A Helping Hand: Abandon Vehicle"] = {
63153,
},
["Bodenriss"] = {
63154,
63157,
63548,
156932,
156933,
156934,
192522,
193238,
193355,
213214,
213217,
213219,
248583,
273439,
396467,
396474,
396488,
396489,
396495,
396496,
396503,
1235784,
1261412,
1261413,
1261416,
},
["Summon Gorka"] = {
63155,
},
["Ground Fissure Trigger"] = {
63159,
},
["A Helping Hand: Summon Palanaar's Elekk"] = {
63160,
},
["A Helping Hand: Character Force Cast From Gossip"] = {
63161,
},
["Summon Brutusk II"] = {
63162,
},
["Verzaubertes Zaumzeug anlegen"] = {
63163,
},
["Elekk nach Waldeslied reiten"] = {
63164,
},
["Meisterschaft der Schneiderei"] = {
63166,
},
["AI Cast Summon Gorka Brutusk"] = {
63168,
},
["Gelenke versteinern"] = {
63169,
63549,
},
["Target Casts Summon Gorka"] = {
63170,
},
["Schimärenbegleiter"] = {
63177,
},
["Kernhundbegleiter"] = {
63178,
},
["Teufelssaurierbegleiter"] = {
63179,
},
["Rhinozerosbegleiter"] = {
63180,
},
["Ausgeschalteter Ulduarteleport"] = {
63181,
63265,
},
["Titanstahlzauberklinge"] = {
63182,
},
["Silithidbegleiter"] = {
63183,
},
["Geisterbestienbegleiter"] = {
63184,
},
["Wurmbegleiter"] = {
63185,
},
["Gürtel der Titanen"] = {
63187,
},
["Plattenstiefel des Schlachtenlords"] = {
63188,
},
["Plattengurt der Rechtschaffenheit"] = {
63189,
},
["Treter des Schicksals"] = {
63190,
},
["Unzerstörbarer Plattengurt"] = {
63191,
},
["Stachelbewehrte Todesbringer"] = {
63192,
},
["TAR Pedestal - Lexicon of Power"] = {
63193,
63478,
},
["Gürtel der Drachen"] = {
63194,
},
["Stiefel aus lebendigen Schuppen"] = {
63195,
},
["Blauer Gürtel des Chaos"] = {
63196,
},
["Geerdete Stiefel"] = {
63197,
},
["Todesgewärmter Gürtel"] = {
63198,
},
["Schleicher der Stille"] = {
63199,
},
["Gürtel des arktischen Lebens"] = {
63200,
},
["Stiefel der winterlichen Ausdauer"] = {
63201,
},
["Brutusk reiten II"] = {
63202,
},
["Schärpe der uralten Kraft"] = {
63203,
},
["Schuhe des Zauberwerfers"] = {
63204,
},
["Kordel der weißen Dämmerung"] = {
63205,
},
["Schuhe des Retters"] = {
63206,
},
["Force Master Ride Brutusk 02"] = {
63207,
},
["Gorka Ritt"] = {
63208,
},
["Gorka Brutuskritt"] = {
63209,
},
["Scourge Damage Reduction"] = {
63214,
},
["Summon Campaign Charger"] = {
63215,
},
["Auf das Feldreittier aufsitzen"] = {
63216,
},
["Ross aus Sturmwind"] = {
63232,
},
["Nekroschock"] = {
63233,
},
["Zuverlässiges Streitross aus Sturmwind beschwören"] = {
63234,
},
["Verschlingende Flamme"] = {
63236,
63308,
64704,
64709,
64733,
64734,
448105,
},
["Eisenwurzeldornen"] = {
63240,
63553,
},
["Lebendiger Tsunami"] = {
63247,
63568,
},
["Tjosterfuror"] = {
63250,
},
["Ruhm des Tjosters"] = {
63251,
},
["Eisangellochexplosion"] = {
63255,
},
["Dynamitfischen"] = {
63257,
63496,
63497,
},
["Herausforderer entfernen"] = {
63258,
},
["NPC Clear Challenger"] = {
63260,
},
["NPC - Fight Timer"] = {
63261,
},
["Gorkas Bogenschuss"] = {
63262,
},
["Gorka Periodic"] = {
63263,
},
["Glyphe 'Verkleiden'"] = {
63268,
64260,
},
["P3Wx2-Lasersalve"] = {
63274,
63293,
63297,
63300,
64042,
66490,
},
["Mal der Gesichtslosen"] = {
63276,
63278,
440588,
},
["Assailant Periodic Bowshot"] = {
63281,
},
["Assailant Bowshot"] = {
63282,
},
["Brunnen der geistigen Gesundheit"] = {
63288,
64169,
64170,
},
["Freya"] = {
63292,
63294,
63295,
},
["Energie regenerieren"] = {
63299,
},
["Haken"] = {
63301,
140542,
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
["Grimmige Vergeltung"] = {
63305,
64039,
},
["Gorkas Mehrfachschuss"] = {
63306,
},
["Tragbarer Düsenantrieb"] = {
63307,
63341,
146572,
177614,
177615,
361245,
383331,
},
["Glyphe 'Blutige Verbannung'"] = {
63312,
64250,
},
["Murkimus der Gladiator"] = {
63318,
75936,
},
["Saronite Animus Formation Visual"] = {
63319,
},
["Saronitdämpfe"] = {
63322,
63323,
63337,
63338,
},
["Schweißen"] = {
63339,
63340,
295982,
295984,
},
["Focused Eyebeam Summon Trigger"] = {
63342,
},
["Focused Eyebeam Summon"] = {
63343,
},
["Fokussierter Augenstrahl"] = {
63346,
63368,
63369,
63976,
},
["Focused Eyebeam Periodic"] = {
63347,
63977,
},
["Focused Eyebeam Visual Trigger (Kologarn)"] = {
63348,
},
["Focused Eyebeam Visual"] = {
63352,
},
["Gerechtigkeit"] = {
63353,
181624,
181708,
181710,
181711,
},
["Überkopfkracher"] = {
63356,
64003,
79580,
88482,
90063,
},
["Staubige Explosion"] = {
63360,
84509,
85543,
88622,
108851,
115996,
152376,
155278,
184193,
277357,
},
["Scourge Boss 01 Victory"] = {
63361,
},
["Scourge Boss 02 Victory"] = {
63362,
},
["Scourge Boss 03 Victory"] = {
63363,
},
["Saronitbarriere"] = {
63364,
},
["Scourge Boss 01 Victory - Drop Object"] = {
63365,
},
["Scourge Boss 02 Victory - Drop Object"] = {
63366,
},
["Scourge Boss 03 Victory - Drop Object"] = {
63367,
},
["Schaumstoffschwert erschaffen"] = {
63380,
63384,
},
["Goblinmeißel"] = {
63381,
},
["Rapide Wucht"] = {
63382,
63387,
64019,
64531,
64532,
64840,
64841,
},
["Assailant Shot"] = {
63383,
},
["Steinblock sprengen"] = {
63385,
},
["Kleinen Steinblock beschwören"] = {
63386,
},
["Erhöhter körperlicher Schaden"] = {
63391,
},
["Steinbrocken werfen"] = {
63392,
},
["Gorka Kill Credit"] = {
63393,
},
["Standarte des Streiters von Gnomeregan"] = {
63394,
},
["Standarte des Recken von Gnomeregan"] = {
63395,
},
["Standarte des Champions von Gnomeregan"] = {
63396,
63442,
63452,
},
["Standarte des Streiters von Sen'jin"] = {
63397,
},
["Standarte des Recken von Sen'jin"] = {
63398,
},
["Standarte des Champions von Sen'jin"] = {
63399,
63446,
63448,
},
["Banner des Streiters von Silbermond"] = {
63401,
66358,
},
["Standarte des Recken von Silbermond"] = {
63402,
},
["Standarte des Champions von Silbermond"] = {
63403,
63438,
63455,
},
["Standarte des Streiters von Darnassus"] = {
63404,
},
["Standarte des Champions von Darnassus"] = {
63405,
63406,
63443,
63449,
},
["Cosmetic - Death & Decay (death knight visual only)"] = {
63407,
},
["Hinaufdrehen"] = {
63414,
},
["Vehikel beschädigt"] = {
63415,
},
["Copy Weapon"] = {
63416,
63418,
},
["Wahre Dunkelheit"] = {
63420,
},
["Standarte des Streiters der Exodar"] = {
63421,
},
["Standarte des Recken der Exodar"] = {
63422,
},
["Standarte des Champions der Exodar"] = {
63423,
63439,
63450,
},
["Gorka Ping Assailants"] = {
63424,
},
["Standarte des Streiters von Eisenschmiede"] = {
63425,
},
["Standarte des Recken von Eisenschmiede"] = {
63426,
},
["Standarte des Champions von Eisenschmiede"] = {
63427,
63440,
63453,
},
["Standarte des Streiters von Unterstadt"] = {
63428,
},
["Standarte des Recken von Unterstadt"] = {
63429,
},
["Standarte des Champions von Unterstadt"] = {
63430,
63441,
63451,
},
["Standarte des Streiters von Orgrimmar"] = {
63431,
},
["Standarte des Recken von Orgrimmar"] = {
63432,
},
["Standarte des Champions von Orgrimmar"] = {
63433,
63444,
63454,
},
["Standarte des Streiters von Donnerfels"] = {
63434,
},
["Standarte des Recken von Donnerfels"] = {
63435,
},
["Standarte des Champions von Donnerfels"] = {
63436,
63445,
63456,
},
["Pengoros Berührung"] = {
63459,
},
["Kämpferverfolgung"] = {
63462,
},
["Alliance Tournament Eligibility Flag"] = {
63463,
},
["Horde Tournament Eligibility Flag"] = {
63464,
},
["Alliance Tournament Eligibility Release"] = {
63465,
},
["Horde Tournament Eligibility Release"] = {
63466,
},
["Blutlache spawnen"] = {
63471,
303492,
},
["Standarte des Recken des Argentumkreuzzugs"] = {
63500,
},
["Standarte des Champions des Argentumkreuzzugs"] = {
63501,
},
["Throw Boulder, Low"] = {
63508,
},
["Splintertree Bowshot"] = {
63509,
},
["Quest Credit - Trigger - Valiant"] = {
63515,
},
["Schredder des Kriegshymnenklans"] = {
63517,
},
["Championflagge der Allianz platzieren"] = {
63518,
},
["Championflagge der Horde platzieren"] = {
63519,
},
["Schredderklinge des Kriegshymnenklans"] = {
63520,
},
["Splintertree Defender Bowshot"] = {
63522,
},
["Ashenvale Bowman Bowshot"] = {
63523,
},
["Aufgeladene Sphäre beschwören"] = {
63527,
},
["Sturmwelle"] = {
63533,
},
["Geladene Sphäre"] = {
63537,
},
["Explosives Shredding: Shredder Return Kill Credit"] = {
63555,
},
["Fel Fire Cosmetic"] = {
63558,
187743,
},
["Dunkle Transformation"] = {
63560,
70895,
70900,
180805,
325554,
344955,
1233448,
1235391,
1306626,
1306636,
1306637,
},
["Teufelsfeuer enziehen"] = {
63565,
},
["Einarmiger Überkopfkracher"] = {
63573,
64006,
},
["Seelenwehr"] = {
63574,
78500,
78501,
},
["Rauchfahne"] = {
63575,
263744,
},
["Chaotic Rift Aggro Effect"] = {
63576,
},
["Chaotic Rift Aggro Proc"] = {
63577,
},
["Knorres Zweig"] = {
63578,
},
["Gnarl's Bough Dummy"] = {
63579,
},
["Verwüstung"] = {
63583,
66800,
66801,
66802,
66803,
78868,
78875,
78891,
80240,
126631,
153267,
153273,
170964,
194831,
194835,
201093,
226414,
249425,
249429,
249430,
249453,
249455,
310323,
310324,
310325,
315906,
327982,
327992,
335174,
356926,
356927,
357941,
357949,
357952,
362427,
365033,
365034,
365035,
365740,
369932,
405850,
406357,
424345,
424347,
428522,
433885,
434635,
434636,
1226304,
1242195,
1242196,
1242198,
1242199,
1242206,
1242236,
1256004,
1259064,
1270946,
1270947,
1270948,
1270949,
1270951,
1270952,
1270953,
1270954,
},
["Sandbox Tiger Cheer"] = {
63599,
},
["Explosives Shredding: Horde Explosives Call for Help"] = {
63600,
},
["Dengeln!"] = {
63603,
},
["Starkes episches lila Hemd"] = {
63604,
},
["Standarte des Streiters des Argentumkreuzzugs"] = {
63606,
},
["Standarte des Streiters der Schwarzen Klinge"] = {
63607,
},
["Standarte des Recken der Schwarzen Klinge"] = {
63608,
},
["Standarte des Champions der Schwarzen Klinge"] = {
63609,
},
["Blitzschlagmal"] = {
63610,
63612,
63673,
63674,
},
["Rüstung verheeren"] = {
63615,
63616,
162930,
176721,
185197,
},
["Kriechende Schatten"] = {
63619,
63620,
},
["Zweite Talentspezialisierung erlernen"] = {
63624,
},
["Instakill Kologarn Arm"] = {
63628,
},
["Arm Dead Damage Kologarn"] = {
63629,
63979,
},
["Rachsüchtige Woge"] = {
63630,
},
["Geröll beschwören"] = {
63633,
63634,
68190,
},
["Raptor der Dunkelspeere"] = {
63635,
},
["Widder aus Eisenschmiede"] = {
63636,
},
["Darnassischer Nachtsäbler"] = {
63637,
},
["Roboschreiter aus Gnomeregan"] = {
63638,
},
["Elekk aus der Exodar"] = {
63639,
},
["Wolf aus Orgrimmar"] = {
63640,
},
["Kodo aus Donnerfels"] = {
63641,
},
["Falkenschreiter aus Silbermond"] = {
63642,
},
["Schlachtross der Verlassenen"] = {
63643,
},
["Zweite Talentspezialisierung"] = {
63644,
},
["Erste Talentspezialisierung"] = {
63645,
},
["Zur ersten Talentspezialisierung zurückkehren"] = {
63651,
},
["Arcane Explosion Visual (Massive)"] = {
63660,
},
["Summon Tournament Argent Charger"] = {
63663,
},
["Summon Tournament Deathcharger"] = {
63664,
},
["Focused Eyebeam Visual 2"] = {
63676,
},
["Earthliving Visual"] = {
63678,
},
["Lehren Talentspezialisierungsumschaltung erlernen"] = {
63680,
},
["Reine Erdgeister vereinen"] = {
63682,
},
["The Forest Heart: See Invisibility - Alliance"] = {
63683,
},
["The Forest Heart: See Invisibility - Horde"] = {
63684,
},
["Cosmetic - Seed of Corruption State"] = {
63686,
},
["Cosmetic - Pestilence State"] = {
63687,
},
["The Forest Heart: Invisibility - Alliance"] = {
63688,
},
["Plasmakugel"] = {
63689,
64535,
65647,
65648,
291835,
291915,
},
["NPC Juggle Ball"] = {
63692,
},
["NPC Juggle Ball (Catch)"] = {
63693,
},
["NPC Juggle Ball (Juggling)"] = {
63694,
},
["NPC Juggle Ball (No Catch)"] = {
63695,
},
["NPC Juggle Ball II"] = {
63696,
},
["Das Herz des Waldes sammeln"] = {
63697,
},
["Das Herz des Waldes läutern"] = {
63698,
},
["Mechanikerfähigkeiten verleihen"] = {
63699,
},
["Focused Eyebeam Summon 2"] = {
63701,
},
["Focused Eyebeam Visual Right Eye"] = {
63702,
},
["Leerenwelle"] = {
63703,
63705,
260474,
446086,
},
["Wichtelverkleidung"] = {
63704,
},
["Lernen, erste Talentspezialisierung zu aktivieren"] = {
63706,
},
["Lernen, sekundäre Talentspezialisierung zu aktivieren"] = {
63707,
},
["Leerenbestie beschwören"] = {
63708,
},
["Aggro Creator"] = {
63709,
92902,
},
["Leerenbarriere"] = {
63710,
76959,
170163,
245254,
263848,
286943,
448329,
473405,
1224644,
1225381,
1235807,
1236563,
1265996,
1286012,
1296423,
},
["Sturmkraft"] = {
63711,
65134,
115419,
115421,
127948,
127950,
128137,
261825,
263776,
263777,
263778,
263779,
274822,
274829,
284330,
376467,
376475,
376755,
376760,
376767,
383682,
404461,
404465,
451580,
451582,
451585,
1251369,
1276798,
1289059,
1289062,
1289065,
1289086,
1289090,
1292460,
1310712,
1310713,
1310714,
1310715,
1310716,
1310717,
1311803,
1315239,
1327777,
},
["Fetisch aus Sen'jin"] = {
63712,
},
["Steingebrüll"] = {
63716,
63720,
64004,
64005,
},
["Throw Boulder, Phase 2"] = {
63719,
},
["Selbst befrieden"] = {
63726,
109148,
},
["Schwache Präzision"] = {
63729,
},
["Elixier der schwachen Präzision"] = {
63732,
},
["Glücksfall"] = {
63733,
202530,
},
["Spinnenseidentuch"] = {
63742,
},
["Amulett des klaren Blicks"] = {
63743,
},
["Geringe Präzision"] = {
63746,
},
["Taschenlampe"] = {
63748,
},
["Blitzbogen"] = {
63749,
235762,
255586,
255773,
255810,
278465,
},
["Leistungsstarke Taschenlampe"] = {
63750,
},
["Hübsch"] = {
63751,
182311,
},
["Low Sanity Screen Effect"] = {
63752,
},
["Gedankenkontrollschutz"] = {
63759,
},
["Target Search A"] = {
63761,
},
["Target Search B"] = {
63762,
},
["Target Search C"] = {
63763,
},
["Target Search D"] = {
63764,
},
["Armfeger"] = {
63766,
63983,
},
["Bombenbot"] = {
63767,
63801,
63811,
},
["New Auberdine: See Quest Invis 1"] = {
63776,
},
["New Auberdine: See Quest Invis 2"] = {
63777,
},
["Mist's Edge: See Quest Invis 1"] = {
63780,
},
["Cliffspring Hollow: See Quest Invis 1"] = {
63781,
},
["Forest Heart Bunny Invis"] = {
63787,
},
["Shockwave Visual"] = {
63788,
},
["Summon Tournament Hawkstrider (Aspirant)"] = {
63791,
},
["Summon Tournament Steed (Aspirant)"] = {
63792,
},
["Mimirons Kopf"] = {
63796,
},
["Blut werfen"] = {
63797,
},
["Summon Iron Vrykul"] = {
63798,
},
["Spirit Particles (green) - 20 Seconds"] = {
63799,
},
["Gehirnverbindung"] = {
63802,
63803,
63804,
},
["Forest Heart Kill Credit"] = {
63810,
},
["Handstandarte des Argentumkreuzzugs"] = {
63814,
},
["Kullern"] = {
63818,
116345,
},
["Summon Scrap Bot"] = {
63819,
64398,
64426,
64427,
},
["Summon Scrap Bot Trigger"] = {
63820,
64425,
},
["Fallendes Geröll"] = {
63821,
64001,
1283351,
1283353,
1283355,
1283357,
1283360,
},
["New Auberdine: See Quest Invis 3"] = {
63822,
},
["Einladung zum Argentumturnier"] = {
63823,
},
["Argent Tournament Invitation (Effect)"] = {
63824,
},
["Spaltendes Zustoßen"] = {
63825,
},
["Sabberzahnfalle aufstellen"] = {
63828,
},
["Signalpulver werfen"] = {
63829,
},
["Geisteskrankheit"] = {
63830,
63881,
},
["Belobigungsabzeichen von Darnassus"] = {
63832,
},
["Belobigungsabzeichen der Exodar"] = {
63833,
},
["Belobigungsabzeichen von Gnomeregan"] = {
63834,
},
["Belobigungsabzeichen von Eisenschmiede"] = {
63835,
},
["Belobigungsabzeichen von Sturmwind"] = {
63836,
},
["Belobigungsabzeichen von Orgrimmar"] = {
63837,
},
["Belobigungsabzeichen von Sen'jin"] = {
63838,
},
["Belobigungsabzeichen von Silbermond"] = {
63839,
},
["Belobigungsabzeichen von Donnerfels"] = {
63840,
},
["Belobigungsabzeichen von Unterstadt"] = {
63841,
},
["Summon Vile Spray"] = {
63842,
},
["Script Cast Summon Vile Spray"] = {
63843,
},
["Argentumhippogryph"] = {
63844,
},
["Lanze erschaffen"] = {
63845,
63914,
63915,
63916,
63917,
63918,
63919,
63920,
63921,
63922,
63923,
63931,
64682,
},
["Arm des Gesetzes"] = {
63846,
},
["Freigelegtes Herz"] = {
63849,
},
["Heart Ride Vehicle Spell"] = {
63852,
},
["Ketten des Gesetzes"] = {
63861,
},
["Death Ray Warning Visual"] = {
63882,
},
["Death Ray Periodic"] = {
63883,
},
["Death Ray Damage Visual"] = {
63886,
},
["Death Ray Origin Visual"] = {
63893,
},
["Schattenhafte Barriere"] = {
63894,
64775,
373607,
},
["Phase 3 Transform"] = {
63895,
},
["Verkleiden"] = {
63899,
121308,
165703,
165708,
406607,
1244216,
1244219,
1256125,
1266604,
},
["Trample Aura Offtime"] = {
63909,
},
["Trample Aura"] = {
63910,
},
["Smaragdtasche"] = {
63924,
},
["Brazier Bunny Flare"] = {
63936,
},
["Verderbnis der Dunkelküste"] = {
63939,
63940,
},
["Summon Krokk"] = {
63942,
},
["Blutige Verbannung"] = {
63943,
},
["Force Cast Summon Krokk"] = {
63946,
},
["Heilung des Geschenks der Lebensbinderin"] = {
63947,
},
["Eisenbeschlagener Protodrache"] = {
63956,
},
["Stone Grip Enter Visual Spell"] = {
63962,
},
["Rostiger Protodrache"] = {
63963,
},
["Feuriger Ball"] = {
63964,
63971,
},
["NPC Appearance - Champion 02"] = {
63965,
},
["NPC Appearance - Valiant 03"] = {
63966,
},
["Abhärtung erhöht 50"] = {
63972,
},
["Ausdauer erhöht 75"] = {
63973,
},
["Steinnova"] = {
63978,
},
["Aggro auf Null"] = {
63984,
},
["Illusionsraum"] = {
63988,
},
["Zur Sturmwindillusion teleportieren"] = {
63989,
},
["Zur Hauptkammer teleportieren"] = {
63992,
},
["Cancel Illusion Room Aura"] = {
63993,
},
["Bowman Shot, Phase 2"] = {
63994,
},
["Mondwoge"] = {
63996,
},
["Zur Kammerillusion teleportieren"] = {
63997,
},
["Zur Eiskronenillusion teleportieren"] = {
63998,
},
["Quest Phase 1"] = {
64000,
65471,
},
["Stopping the Rituals: See Invisibility - Alliance"] = {
64007,
},
["Demon Duty: See Invisibility - Horde"] = {
64008,
},
["Stopping the Rituals: Invisibility - Alliance"] = {
64009,
},
["Unbeschreiblich"] = {
64010,
64013,
},
["Demon Duty: Invisibility - Horde"] = {
64011,
},
["Enthülltes Tentakel"] = {
64012,
},
["Teleport zum Basislager der Expedition"] = {
64014,
},
["Tentacle Void Zone"] = {
64017,
64384,
},
["Teleport zum Konservatorium"] = {
64024,
},
["Teleport zu den Hallen des Erfindungsreichtums"] = {
64025,
},
["Teleport zu den Hallen des Winters"] = {
64026,
},
["Teleport zum Abstieg in den Wahnsinn"] = {
64027,
},
["Teleport zur Kolossalen Schmiede"] = {
64028,
},
["Teleport zum Zerschmetterten Gang"] = {
64029,
},
["Teleport zur Vorkammer"] = {
64030,
186903,
},
["Teleport zum Schrottplatz"] = {
64031,
},
["Teleport zum Gestaltungsgelände"] = {
64032,
},
["Wütenden Eichengeist beschwören"] = {
64040,
},
["Moonsurge Knockback"] = {
64043,
},
["Gedankenschild"] = {
64045,
},
["Neumond"] = {
64046,
64047,
64048,
64049,
64052,
202767,
214842,
274281,
373253,
419393,
},
["Steinblockbeschwörer herstellen"] = {
64050,
},
["Rituale des Neumonds"] = {
64051,
},
["Zwielichtfoliant"] = {
64053,
},
["Muschelette Magnifique"] = {
64054,
64081,
},
["Summon Stone Thrower Bunny"] = {
64055,
},
["Wahnsinn hervorrufen"] = {
64059,
},
["NPC Clear Combatant"] = {
64065,
},
["Gesundheit angleichen"] = {
64066,
64069,
},
["Darkshore - DGK - Green Disease Visual"] = {
64070,
},
["Verfluchtes Erz werfen"] = {
64074,
},
["Summon Felfire Projectile Bunny"] = {
64075,
},
["[DND] Defend Aura (04 seconds)"] = {
64076,
},
["Reittier erfrischen"] = {
64077,
66483,
},
["Cosmetic - Fel Flame Patch 0.25"] = {
64078,
},
["Fel Fire Shot"] = {
64080,
},
["Emote State: Joust Ready"] = {
64082,
},
["Ping Demolisher"] = {
64083,
},
["Fel Missile Impact"] = {
64084,
},
["Cosmetic - Fel Flame Patch 2.0"] = {
64086,
},
["Fel Fire Pulse"] = {
64089,
},
["Teach River's Heart Taxi Path"] = {
64090,
},
["Fel Immolation - Phased Elves"] = {
64091,
},
["Phased Elf Suicide"] = {
64092,
},
["Main Hand Return Visual"] = {
64097,
},
["Fel Immolation - Phased Ancients"] = {
64099,
},
["Quest Credit - Trigger - Dummy - 01"] = {
64104,
},
["Assign Ancient Credit to Master"] = {
64105,
},
["Ancient Kill Credit"] = {
64106,
},
["Quest Credit - Trigger - Dummy - 02"] = {
64107,
},
["Fel Fire Flame Effect"] = {
64108,
},
["Fel Fire Periodic"] = {
64109,
},
["Fel Immolation Dummy - Phased Ancients"] = {
64110,
},
["Fel Fire Flame Effect, Huge"] = {
64111,
},
["Jeran Lockwood Credit"] = {
64113,
},
["Rugan Steelbelly Credit"] = {
64114,
},
["Valis Windchaser Credit"] = {
64115,
},
["Force Thistle Bear Fur"] = {
64116,
},
["Cancel Imp Disguise"] = {
64118,
},
["Torso Disabled"] = {
64120,
},
["Erhöhter Zauberdurchschlag 55"] = {
64121,
},
["Explosion des Schwarzen Lochs"] = {
64122,
65108,
},
["Erhöhter Zauberdurchschlag 59"] = {
64124,
},
["Körper und Geist"] = {
64129,
65081,
224098,
441470,
},
["Erhöhter Zauberdurchschlag 31"] = {
64130,
},
["Würgetentakel"] = {
64132,
64133,
},
["Schmettertentakel"] = {
64139,
315673,
315820,
315862,
},
["Upper Deck - Create Foam Sword"] = {
64142,
},
["Verderbertentakel"] = {
64143,
},
["Hervorbrechen"] = {
64144,
93534,
197207,
},
["Kraft schwächen"] = {
64145,
64148,
},
["Trocknendes Gift"] = {
64152,
},
["Schwarze Seuche"] = {
64153,
64155,
203592,
},
["Apathie"] = {
64156,
390668,
390669,
},
["Fluch der Verdammnis"] = {
64157,
69969,
70144,
75017,
169030,
223337,
223358,
229716,
265412,
1217973,
1258414,
1294782,
1294789,
},
["Unvergängliche Wache"] = {
64158,
},
["Machterfüllt"] = {
64161,
65294,
68255,
68266,
73574,
73772,
78776,
78973,
117230,
127395,
137969,
138947,
138948,
157421,
171660,
404983,
},
["Geschwächt"] = {
64162,
75573,
105442,
117847,
175004,
196651,
253400,
290556,
311732,
327925,
329759,
332177,
338070,
347167,
351605,
376834,
413470,
1241135,
1242619,
1242756,
1270852,
1278768,
1283065,
1283069,
1283070,
},
["Wahnsinniger Blick"] = {
64163,
64164,
64167,
64168,
},
["Death Animation"] = {
64165,
},
["Alles Leben auslöschen"] = {
64166,
109048,
},
["Titanischer Sturm"] = {
64171,
64172,
},
["Zerschmetterte Illusion"] = {
64173,
65238,
},
["Hodirs schützender Blick"] = {
64174,
},
["Despawn Drakes"] = {
64183,
},
["Zwischen den Fängen des Alten Gottes"] = {
64184,
},
["Sturmschild"] = {
64187,
88027,
93059,
93060,
136748,
166335,
166336,
372491,
372494,
386223,
386224,
386225,
386226,
411742,
411743,
411744,
438597,
438598,
1280292,
1280293,
},
["Halbe Heilung"] = {
64188,
},
["Destroy the Workbench 1"] = {
64194,
},
["Destroy the Workbench 2"] = {
64196,
},
["Smash the Workbench"] = {
64197,
},
["Trance des Hainhüters"] = {
64198,
},
["Riesige Dunkelwassermuschel"] = {
64202,
},
["Versuchen, Ziel im Nahkampf anzugreifen"] = {
64204,
},
["Versuchen, Ziel im Distanzkampf anzugreifen"] = {
64211,
},
["Versuchen, Ziel anzustürmen"] = {
64212,
},
["Überladener Schlag"] = {
64219,
},
["[DND] Defend Aura (08 seconds)"] = {
64220,
},
["[DND] Defend Aura (06 seconds)"] = {
64221,
},
["[DND] Defend Aura (07 seconds)"] = {
64222,
},
["[DND] Defend Aura (10 seconds)"] = {
64223,
},
["Statisch Aufgeladen"] = {
64227,
64236,
},
["Kadrak to Splintertree Prep"] = {
64231,
},
["Summon Brutusk III"] = {
64239,
},
["Summon Kadrak"] = {
64240,
},
["Quest Phase 2"] = {
64241,
64504,
80219,
},
["Remove Spirit Sight"] = {
64242,
},
["Kadrak Gossip Timer"] = {
64243,
},
["Withering Thicket: See Quest Invis 1"] = {
64245,
},
["Force Master Ride Brutusk 03"] = {
64264,
},
["Brutusk reiten III"] = {
64265,
},
["Hologram Freya Channel"] = {
64269,
},
["Kadrak reitet"] = {
64272,
},
["Kadrak reitet Brutusk"] = {
64293,
},
["Siechenden Ent rufen"] = {
64306,
},
["Buch der Glyphenbeherrschung"] = {
64323,
},
["Hologram Sif Channel"] = {
64324,
},
["Special Brutusk Bowshot"] = {
64325,
},
["Brutusk Bowshot"] = {
64326,
},
["Brutusk Chain Lightning"] = {
64327,
},
["Segen des Distelbären"] = {
64329,
},
["Bärenbegleiter"] = {
64330,
},
["Krabbenbegleiter"] = {
64331,
},
["Krokiliskenbegleiter"] = {
64332,
},
["Gorillabegleiter"] = {
64333,
},
["Mottenbegleiter"] = {
64334,
},
["Hyänenbegleiter"] = {
64335,
},
["Sporenseglerbegleiter"] = {
64336,
},
["Weitschreiterbegleiter"] = {
64337,
},
["Wespenbegleiter"] = {
64338,
},
["Schildkrötenbegleiter"] = {
64339,
},
["Segen des Mondpirschers"] = {
64340,
},
["Segen des Hirsches"] = {
64341,
192074,
},
["Gemeinsame Bemühungen"] = {
64347,
},
["Handpuls"] = {
64348,
64352,
64536,
64537,
},
["XS-001 Konstruktionsbot"] = {
64351,
},
["Schwarzes Gelee"] = {
64358,
},
["Rituelle Bindung"] = {
64359,
},
["Brain Hurt Visual"] = {
64361,
},
["Ritual Bond Cloud"] = {
64362,
},
["Phantomgeisterfisch"] = {
64366,
},
["Algalon Event Beam"] = {
64367,
},
["Stärke des Rudels"] = {
64369,
64381,
171114,
178149,
178150,
189715,
199184,
199186,
200922,
260057,
341222,
341223,
359768,
365338,
},
["Waffenstillstand"] = {
64373,
187825,
},
["Wildes Anspringen"] = {
64374,
64478,
64666,
64669,
71232,
196881,
196884,
202498,
202505,
215802,
1216996,
1217004,
1217010,
1217014,
1217021,
1253775,
1262328,
1263592,
1263594,
1265305,
1265306,
1265308,
},
["Fleisch reißen"] = {
64375,
64667,
100057,
102066,
171946,
175167,
177066,
296060,
1233453,
},
["Fasswurf"] = {
64376,
64377,
106847,
106848,
116886,
116887,
118275,
140391,
140392,
146213,
146214,
146217,
279954,
333354,
333356,
471139,
471141,
},
["Zerschmetternder Wurf"] = {
64380,
64382,
65940,
65941,
79883,
84817,
372399,
394352,
},
["Drehen"] = {
64385,
191917,
203928,
213331,
215012,
290247,
290267,
308596,
452007,
},
["Wächterschlag"] = {
64389,
64392,
64678,
64679,
},
["Despawn Black Hole"] = {
64391,
},
["Mimiron Sleep Visual"] = {
64393,
64394,
},
["Quantenstoß"] = {
64395,
64592,
},
["Wächterschwarm"] = {
64396,
},
["Schwärmenden Wächter beschwören"] = {
64397,
},
["Forcecast Summon Nightsaber"] = {
64403,
64408,
64409,
64410,
65152,
65153,
66159,
},
["Cooldown: Creature Special 2 (20s)"] = {
64404,
136951,
},
["Segen der Uralten Könige"] = {
64411,
186515,
},
["Phasenschlag"] = {
64412,
64417,
346480,
},
["Schutz der Uralten Könige"] = {
64413,
181075,
},
["Val'anyr Hammer of Ancient Kings - Equip Effect"] = {
64415,
},
["Teleport Portal Visual"] = {
64416,
},
["Phasenschlag Alpha"] = {
64421,
64428,
64434,
64435,
},
["Überschallschrei"] = {
64422,
64688,
136751,
151964,
152750,
258347,
266106,
344348,
},
["Fiery Ball - Special"] = {
64433,
},
["Magnetischer Kern"] = {
64436,
64444,
},
["Flame Arrow Aura"] = {
64437,
},
["Magnetic Core Effect"] = {
64438,
},
["Klingenbarrikade"] = {
64440,
64441,
64442,
442715,
},
["Urknall"] = {
64443,
64584,
222761,
},
["Remove Player from Phase"] = {
64445,
},
["Wilden Verteidiger aktivieren"] = {
64447,
64449,
},
["Activate Feral Defender Summon Trigger"] = {
64448,
},
["Summon Unleashed Dark Matter"] = {
64450,
},
["Wilde Essenz"] = {
64455,
},
["Feral Essence Application Removal"] = {
64456,
},
["Sickernde wilde Essenz"] = {
64457,
64458,
64459,
64675,
64676,
},
["Permanent Feign Death (No Anim) (Root)"] = {
64461,
},
["Drowned State"] = {
64462,
77564,
117509,
},
["Despawn Assault Bots"] = {
64463,
},
["Schattenleuchtfeuer"] = {
64465,
},
["Summon Void Zone Visual"] = {
64470,
},
["Generic Dummy (Self-Target)"] = {
64471,
},
["Stärke des Schöpfers"] = {
64473,
64474,
64475,
},
["Throw Brutusk Boulder"] = {
64477,
},
["Shadow Paws"] = {
64479,
},
["Despawn in Water"] = {
64480,
},
["Reduce Critical Strike Chance -100%"] = {
64481,
},
["Turm des Lebens"] = {
64482,
},
["Aufstieg in die Himmel"] = {
64487,
},
["Unphase Timer"] = {
64488,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
